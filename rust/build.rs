//! Finds the engine's resource files in the checkout cargo made of it.
//!
//! The desktop app bundles these files next to its binary (`bundle.resources`
//! in its `tauri.conf.json`) and hands the engine their directory. A phone
//! has no such directory, and the files belong to the locked revision, so
//! they are embedded here and written out on the first launch
//! (`src/resources.rs`). Keeping a copy in this repository would add 46 MB
//! that has to be replaced by hand on every bump.
//!
//! No stable interface tells a build script where a dependency's sources
//! are, and `cargo metadata` needs every platform's crates downloaded. The
//! checkout is therefore looked up where cargo keeps it:
//! `$CARGO_HOME/git/checkouts/<repo>-<hash>/<short rev>`. Set
//! `QNP_ENGINE_CHECKOUT` when the engine comes from somewhere else, such as a
//! `[patch]` to a local clone.

use std::env;
use std::fs;
use std::path::{Path, PathBuf};

/// The engine's name for each file and its place in the checkout, as in the
/// desktop's `bundle.resources`.
const RESOURCES: [(&str, &str); 4] = [
    ("gf_taiwan_reg.bin.zst", "assets/gf/gf_taiwan_reg.bin.zst"),
    (
        "fonts/NotoSansCJKtc-Regular-subset.otf",
        "assets/fonts/NotoSansCJKtc-Regular-subset.otf",
    ),
    ("fonts/mplus-2p-bold.ttf", "assets/fonts/mplus-2p-bold.ttf"),
    (
        "fonts/NotoSansTC-Black.ttf",
        "assets/fonts/NotoSansTC-Black.ttf",
    ),
];

fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    println!("cargo:rerun-if-changed=Cargo.toml");
    println!("cargo:rerun-if-env-changed=QNP_ENGINE_CHECKOUT");
    let checkout = match env::var_os("QNP_ENGINE_CHECKOUT") {
        Some(dir) => PathBuf::from(dir),
        None => cargo_checkout(&locked_rev()),
    };
    let mut list = String::from("&[\n");
    for (name, source) in RESOURCES {
        let file = checkout.join(source);
        assert!(file.is_file(), "missing {}", file.display());
        println!("cargo:rerun-if-changed={}", file.display());
        list.push_str(&format!("    ({name:?}, include_bytes!({file:?})),\n"));
    }
    list.push_str("]\n");
    let out = PathBuf::from(env::var_os("OUT_DIR").expect("OUT_DIR"));
    fs::write(out.join("engine_resources.rs"), list).expect("write engine_resources.rs");
    // For the tests that compare this crate with the desktop shell.
    println!("cargo:rustc-env=QNP_ENGINE_CHECKOUT={}", checkout.display());
}

/// The revision `Cargo.toml` locks `qn-engine` to.
fn locked_rev() -> String {
    let manifest = fs::read_to_string("Cargo.toml").expect("read Cargo.toml");
    manifest
        .lines()
        .find(|line| line.starts_with("qn-engine "))
        .and_then(|line| line.split("rev = \"").nth(1))
        .and_then(|rest| rest.split('"').next())
        .expect("Cargo.toml names a rev for qn-engine")
        .to_owned()
}

fn cargo_checkout(rev: &str) -> PathBuf {
    let home = env::var_os("CARGO_HOME")
        .map(PathBuf::from)
        .or_else(|| {
            let home = env::var_os("HOME").or_else(|| env::var_os("USERPROFILE"))?;
            Some(Path::new(&home).join(".cargo"))
        })
        .expect("CARGO_HOME or HOME");
    let checkouts = home.join("git").join("checkouts");
    subdirs(&checkouts)
        .iter()
        .filter(|repo| name(repo).starts_with("quakeneko-"))
        .flat_map(|repo| subdirs(repo))
        // The directory is the short hash, whose length git chooses.
        .find(|dir| rev.starts_with(name(dir)))
        .unwrap_or_else(|| {
            panic!(
                "no checkout of qn-engine {rev} under {}; set QNP_ENGINE_CHECKOUT",
                checkouts.display()
            )
        })
}

fn subdirs(dir: &Path) -> Vec<PathBuf> {
    fs::read_dir(dir)
        .into_iter()
        .flatten()
        .filter_map(|entry| Some(entry.ok()?.path()))
        .filter(|path| path.is_dir())
        .collect()
}

fn name(dir: &Path) -> &str {
    dir.file_name().and_then(|n| n.to_str()).unwrap_or_default()
}
