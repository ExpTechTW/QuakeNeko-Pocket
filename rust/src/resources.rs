//! The files the desktop app bundles beside its binary: the Green's
//! functions the moment tensor (`Mw*`) is solved with, and the fonts of the
//! report and intensity images. `build.rs` embeds the locked revision's.
//!
//! The engine reads them from a directory, so they are written to the cache
//! directory once.

use std::path::Path;
use std::{fs, io};

const FILES: &[(&str, &[u8])] = include!(concat!(env!("OUT_DIR"), "/engine_resources.rs"));

/// Writes the files under `cache` where they are missing or of another
/// size, and tells the engine where they are.
///
/// Without them the engine still runs: it leaves `Mw*` out and refuses the
/// images. A full disk is therefore a warning.
pub(crate) fn install(cache: &Path) {
    let dir = cache.join("resources");
    for (name, bytes) in FILES {
        let file = dir.join(name);
        if let Err(err) = write_if_changed(&file, bytes) {
            log::warn!("resources: cannot write {}: {err}", file.display());
        }
    }
    qn_engine::assets::register_resource_dir(dir);
}

/// The engine's own embedded assets are kept by size too: comparing 46 MB on
/// every launch would cost more than a revision that keeps a file's size to
/// the byte is worth.
fn write_if_changed(file: &Path, bytes: &[u8]) -> io::Result<()> {
    if fs::metadata(file).is_ok_and(|meta| meta.len() == bytes.len() as u64) {
        return Ok(());
    }
    if let Some(dir) = file.parent() {
        fs::create_dir_all(dir)?;
    }
    // Renamed into place, so a launch that is cut short leaves no half file
    // of a plausible name behind.
    let partial = file.with_extension("partial");
    fs::write(&partial, bytes)?;
    fs::rename(&partial, file)
}

#[cfg(test)]
mod tests {
    use super::*;

    use crate::test_support::temp_dir;

    #[test]
    fn the_embedded_files_are_written_once_and_repaired() {
        let cache = temp_dir("resources");
        let dir = cache.join("resources");
        for (name, bytes) in FILES {
            assert!(bytes.len() > 1_000_000, "{name} is not a stub");
            let file = dir.join(name);
            write_if_changed(&file, bytes).expect("write");
            assert_eq!(
                fs::metadata(&file).expect("written").len(),
                bytes.len() as u64
            );
        }
        let (name, bytes) = FILES[1];
        let file = dir.join(name);
        // A right-sized file is left alone, a damaged one replaced.
        fs::write(&file, vec![7u8; bytes.len()]).expect("overwrite");
        write_if_changed(&file, bytes).expect("kept");
        assert_eq!(fs::read(&file).expect("read")[0], 7);
        fs::write(&file, b"cut short").expect("truncate");
        write_if_changed(&file, bytes).expect("repaired");
        assert_eq!(fs::read(&file).expect("read"), bytes);
        let _ = fs::remove_dir_all(&cache);
    }
}
