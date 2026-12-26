// Upstream: apps/desktop/src-tauri/src/commands/files.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! The share images and waveform file import.

use super::{Call, Reply, json};

pub(super) fn render_report_png(call: &Call) -> Result<Reply, String> {
    let theme: String = call.arg("theme")?;
    let png = call
        .shell()?
        .render_report_png(&theme, call.arg("tz_offset_secs")?)?;
    Ok(Reply::Bytes(png))
}

/// The intensity map's share image of `[t0, t1]` on `scale` (the
/// frontend's `IntensityScaleId`).
pub(super) fn render_intensity_png(call: &Call) -> Result<Reply, String> {
    let theme: String = call.arg("theme")?;
    let png = call.shell()?.render_intensity_png(
        &theme,
        call.arg("tz_offset_secs")?,
        call.arg("scale")?,
        call.arg("t0")?,
        call.arg("t1")?,
    )?;
    Ok(Reply::Bytes(png))
}

pub(super) fn import_mseed_paths(call: &Call) -> Result<Reply, String> {
    let append = call.opt("append")?.unwrap_or(false);
    json(
        call.hub
            .import_mseed_paths(&call.window, call.arg("paths")?, append)?,
    )
}
