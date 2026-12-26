// Upstream: apps/desktop/src-tauri/src/commands/history.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! History queries: region probes, global station search and archive fetches.
//! The page names archives by source id; the engine resolves them from the
//! settings (docs/STATE.md P13).

use std::time::Duration;

use qn_core::Nslc;
use qn_engine::{
    HistorySourceCatalog, HistorySourceRequest, history_queries,
    probe_history_region as engine_probe_history_region,
};
use serde::Deserialize;

use super::{Call, Reply, json};

/// One `targets` entry of `fetch_history`: an archive by source id and the
/// channels picked from it.
#[derive(Deserialize)]
struct HistoryTargetInput {
    source_id: String,
    #[serde(default)]
    channels: Vec<String>,
}

/// The requests of `targets`; refused on the first channel that is not
/// `NET.STA.LOC.CHA`.
fn parse_history_targets(
    list: Vec<HistoryTargetInput>,
) -> Result<Vec<HistorySourceRequest>, String> {
    let mut out = Vec::with_capacity(list.len());
    for item in list {
        let mut channels = Vec::with_capacity(item.channels.len());
        for ch in item.channels {
            channels.push(Nslc::parse(&ch).ok_or_else(|| format!("invalid channel NSLC '{ch}'"))?);
        }
        out.push(HistorySourceRequest {
            source_id: item.source_id,
            channels,
        });
    }
    Ok(out)
}

pub(super) fn probe_history_region(call: &Call) -> Result<Reply, String> {
    let source_ids: Vec<String> = call.arg("source_ids")?;
    let sources = call
        .hub
        .shared
        .config
        .view()
        .map_err(|err| err.to_string())?
        .sources;
    let catalogs: Vec<HistorySourceCatalog> = engine_probe_history_region(
        &history_queries(&sources, &source_ids),
        call.arg("min_lat")?,
        call.arg("max_lat")?,
        call.arg("min_lon")?,
        call.arg("max_lon")?,
        call.arg("t0")?,
        call.arg("t1")?,
        Duration::from_secs(20),
    );
    json(catalogs)
}

pub(super) fn search_global_stations(call: &Call) -> Result<Reply, String> {
    let query: String = call.arg("query")?;
    let cap = call.opt("limit")?.unwrap_or(60).clamp(1, 200);
    json(qn_net::search_global_stations(&query, cap))
}

pub(super) fn fetch_history(call: &Call) -> Result<Reply, String> {
    let targets = parse_history_targets(call.arg("targets")?)?;
    json(
        call.hub
            .fetch_history(&call.window, call.arg("t0")?, call.arg("t1")?, targets)?,
    )
}
