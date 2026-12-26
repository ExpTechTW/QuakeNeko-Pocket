// Upstream: apps/desktop/src-tauri/src/commands/windows.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! The review desks.

use serde_json::Value;

use super::{Call, Reply, json};
use crate::review::EventRef;

/// Opens a new review desk (docs/UI_REDESIGN.md 3.2) and answers its label.
///
/// With `event` (an [`EventRef`]) the newest desk without unsaved changes is
/// handed the reference, as a `review` notice, and only without such a desk a
/// new one; a desk that is still opening gets it when it subscribes.
/// [`crate::hub::DESK_LIMIT`] is the answer when there are too many.
/// The desktop's `tab`, `t0` and `t1` only go into the new window's page
/// parameters. Here the app opens the page, so it has them already and they
/// are not read.
pub(super) fn open_manual_window(call: &Call) -> Result<Reply, String> {
    let event = match call.opt::<Value>("event")? {
        None => None,
        Some(raw) => Some(EventRef::parse(&raw)?),
    };
    json(call.hub.review(event.as_ref())?)
}
