// Upstream: apps/desktop/src-tauri/src/commands/responses.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! Channel analysis and the instrument response epochs in the settings store.

use std::path::PathBuf;

use qn_engine::{CalibrationMode, SharedState};

use super::{Call, Reply, json};

pub(super) fn analyze_channel(call: &Call) -> Result<Reply, String> {
    let calibration: Option<String> = call.opt("calibration")?;
    let mode = match calibration.as_deref() {
        Some("gdms") => CalibrationMode::Gdms,
        _ => CalibrationMode::Auto,
    };
    json(call.shell()?.analyze_channel(
        call.arg("nslc")?,
        call.opt("t0")?,
        call.opt("t1")?,
        mode,
    )?)
}

/// Every station's seismic intensity over `[t0, t1]`, for the map's 震度
/// mode. A request replaced by a newer one fails with `superseded`.
pub(super) fn intensity_map(call: &Call) -> Result<Reply, String> {
    json(
        call.shell()?
            .intensity_map(call.arg("t0")?, call.arg("t1")?)?,
    )
}

pub(super) fn inspect_channel(call: &Call) -> Result<Reply, String> {
    json(
        call.shell()?
            .inspect_channel(call.arg("nslc")?, call.opt("t0")?, call.opt("t1")?)?,
    )
}

// The response epochs live in the settings store (P15). Every write marks
// the `response_epochs` table; the `qn-shared` thread then publishes the
// `responses` notice into every window and sends `RefreshResponses` to every
// engine (docs/STATE.md R5, D18), so these commands notify nobody. The
// temporary epochs, kept in memory until the app ends, are a second store
// that thread hears the same way. Every command answers the summary of both
// ([`SharedState::responses_summary`]).

/// Runs `change` on the shared state, then reads the summary of both stores.
fn change_responses<T>(
    call: &Call,
    change: impl FnOnce(&SharedState) -> Result<T, String>,
) -> Result<Reply, String> {
    let shared = &call.hub.shared;
    change(shared)?;
    json(shared.responses_summary())
}

pub(super) fn get_responses_summary(call: &Call) -> Result<Reply, String> {
    json(call.hub.shared.responses_summary())
}

/// Splits picked paths into response files and everything else, from what
/// the files hold ([`qn_engine::classify_dropped_paths`]).
pub(super) fn classify_dropped_paths(call: &Call) -> Result<Reply, String> {
    let paths: Vec<PathBuf> = call.arg("paths")?;
    json(qn_engine::classify_dropped_paths(&paths))
}

pub(super) fn import_response_files(call: &Call) -> Result<Reply, String> {
    let paths: Vec<PathBuf> = call.arg("paths")?;
    change_responses(call, |shared| shared.responses.import_paths(&paths))
}

/// Imports files and folders as temporary epochs: in memory until the app
/// ends, never written to the response library. The summary's
/// `temporary_last_import` has the counts.
pub(super) fn import_temporary_response_files(call: &Call) -> Result<Reply, String> {
    let paths: Vec<PathBuf> = call.arg("paths")?;
    change_responses(call, |shared| {
        shared.temporary_responses.import_paths(&paths)
    })
}

pub(super) fn query_responses(call: &Call) -> Result<Reply, String> {
    let filter: String = call.opt("filter")?.unwrap_or_default();
    let limit = call.opt("limit")?.unwrap_or(100);
    json(call.hub.shared.responses.query(&filter, limit)?)
}

/// [`query_responses`] over the temporary epochs; every row says
/// `temporary`.
pub(super) fn query_temporary_responses(call: &Call) -> Result<Reply, String> {
    let filter: String = call.opt("filter")?.unwrap_or_default();
    let limit = call.opt("limit")?.unwrap_or(100);
    json(call.hub.shared.temporary_responses.query(&filter, limit)?)
}

/// The key of one epoch, as every command on one names it.
struct EpochKey {
    net: String,
    sta: String,
    loc: String,
    cha: String,
    start_ms: i64,
}

impl EpochKey {
    fn of(call: &Call) -> Result<Self, String> {
        Ok(Self {
            net: call.arg("net")?,
            sta: call.arg("sta")?,
            loc: call.arg("loc")?,
            cha: call.arg("cha")?,
            start_ms: call.arg("start_ms")?,
        })
    }
}

pub(super) fn delete_response_epoch(call: &Call) -> Result<Reply, String> {
    let k = EpochKey::of(call)?;
    change_responses(call, |shared| {
        shared
            .responses
            .delete_epoch(&k.net, &k.sta, &k.loc, &k.cha, k.start_ms)
    })
}

/// Removes one temporary epoch; no saved epoch is touched.
pub(super) fn delete_temporary_response_epoch(call: &Call) -> Result<Reply, String> {
    let k = EpochKey::of(call)?;
    change_responses(call, |shared| {
        shared
            .temporary_responses
            .delete_epoch(&k.net, &k.sta, &k.loc, &k.cha, k.start_ms)
    })
}

pub(super) fn clear_responses(call: &Call) -> Result<Reply, String> {
    change_responses(call, |shared| shared.responses.clear())
}

/// Removes every temporary epoch; no saved epoch is touched.
pub(super) fn clear_temporary_responses(call: &Call) -> Result<Reply, String> {
    change_responses(call, |shared| shared.temporary_responses.clear())
}

/// Saves one temporary epoch into the response library as an imported one
/// (the same key replaces), then removes it from the temporary epochs.
pub(super) fn save_temporary_response_epoch(call: &Call) -> Result<Reply, String> {
    let k = EpochKey::of(call)?;
    change_responses(call, |shared| {
        shared.temporary_responses.promote_epoch_into(
            &shared.responses,
            &k.net,
            &k.sta,
            &k.loc,
            &k.cha,
            k.start_ms,
        )
    })
}

/// Saves every temporary epoch into the response library.
pub(super) fn save_temporary_responses(call: &Call) -> Result<Reply, String> {
    change_responses(call, |shared| {
        shared
            .temporary_responses
            .promote_all_into(&shared.responses)
    })
}
