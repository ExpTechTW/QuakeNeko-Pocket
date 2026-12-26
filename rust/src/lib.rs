//! The app's side of the QuakeNeko engine: a port of the desktop shell's hub
//! (`apps/desktop/src-tauri` there) without its windows, and the calls Dart
//! makes ([`api`]).
//!
//! A ported file starts with an `// Upstream:` line naming the file it comes
//! from and the revision it was last compared with. `tool/dev/upstream_drift.sh`
//! shows what changed there since. Comments that cite `docs/…` mean the
//! QuakeNeko repository's.

use std::sync::{Mutex, MutexGuard, PoisonError};

pub mod api;
mod calls;
mod commands;
mod frb_generated;
mod hub;
mod intents;
mod lifecycle;
mod logging;
mod modes;
mod notice;
mod resources;
mod review;
mod shell;
mod shell_ops;
mod startup;
mod version;

/// The lock, whatever a panicking thread left behind it: every value kept
/// under one stays usable half-way.
fn lock<T: ?Sized>(mutex: &Mutex<T>) -> MutexGuard<'_, T> {
    mutex.lock().unwrap_or_else(PoisonError::into_inner)
}

#[cfg(test)]
mod test_support {
    use std::path::PathBuf;
    use std::sync::atomic::{AtomicU64, Ordering};

    /// A fresh directory under the temporary directory.
    pub(crate) fn temp_dir(tag: &str) -> PathBuf {
        static SEQ: AtomicU64 = AtomicU64::new(0);
        let seq = SEQ.fetch_add(1, Ordering::Relaxed);
        let dir = std::env::temp_dir().join(format!("qnp-{tag}-{}-{seq}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).expect("temp dir");
        dir
    }
}
