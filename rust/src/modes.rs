// Upstream: apps/desktop/src-tauri/src/modes.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! Which engine a shell runs.
//!
//! The desktop also has headless check modes (smoke, realcheck, record,
//! eventcheck), chosen by environment variables, and overrides for its
//! browser bridge. A phone app is started with neither, so only the two
//! window modes are left, and the offline one the tests run on.

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum Mode {
    /// The live engine: it connects the saved sources and runs the monitor.
    Normal,
    /// The review desk: historical FDSN queries and local file imports,
    /// independent of the live automatic-monitoring stream.
    Manual,
    /// A test's engine: no source, no catalogue, no travel-time tables, the
    /// system clock. Nothing leaves the machine.
    #[cfg(test)]
    Smoke,
}
