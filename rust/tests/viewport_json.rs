//! Dart viewport fixtures must deserialize as the engine's wire types.
//!
//! `test/fixtures/viewport/` is the JSON `ViewportRequest` and
//! `DataSourceConfig` emit. A fixture `qn-engine` cannot read fails here.

use qn_engine::{DataSourceConfig, RowKind, SourceProtocol, TimeWindow, ViewportSpec, WaveFilter};

fn near(actual: f64, expected: f64) {
    assert!((actual - expected).abs() < 1e-6, "{actual} != {expected}");
}

fn near_f32(actual: f32, expected: f32) {
    assert!((actual - expected).abs() < 1e-3, "{actual} != {expected}");
}

fn viewport(json: &str) -> ViewportSpec {
    serde_json::from_str(json).expect("ViewportSpec")
}

fn assert_rows(spec: &ViewportSpec, codes: &[&str]) {
    assert_eq!(spec.id, "main");
    assert_eq!(spec.rows.len(), codes.len());
    for (row, code) in spec.rows.iter().zip(codes) {
        assert_eq!(row.kind, RowKind::Wave);
        assert!(row.spectro_window_s.is_none());
        assert_eq!(row.nslc.to_string(), *code);
    }
    near_f32(spec.px_width, 900.0);
    assert_eq!(spec.display.utc_offset_secs, 28_800);
    near_f32(spec.display.axis_px_width, 450.0);
}

#[test]
fn live_single_is_a_viewport_spec() {
    let spec = viewport(include_str!(
        "../../test/fixtures/viewport/live_single.json"
    ));
    assert_rows(&spec, &["TW.KMNB..BHZ"]);
    match spec.window {
        TimeWindow::Live { span_s } => near(span_s, 60.0),
        TimeWindow::Fixed { .. } => panic!("expected a live window"),
    }
    assert!(matches!(spec.display.filter, WaveFilter::None));
}

#[test]
fn live_multi_bandpass_is_a_viewport_spec() {
    let spec = viewport(include_str!(
        "../../test/fixtures/viewport/live_multi_bandpass.json"
    ));
    assert_rows(&spec, &["TW.KMNB..BHZ", "IU.TATO.00.BHZ"]);
    match spec.window {
        TimeWindow::Live { span_s } => near(span_s, 60.0),
        TimeWindow::Fixed { .. } => panic!("expected a live window"),
    }
    match spec.display.filter {
        WaveFilter::Bandpass {
            low_hz,
            high_hz,
            order,
            zero_phase,
        } => {
            near(low_hz, 1.0);
            near(high_hz, 10.0);
            assert_eq!(order, 4);
            assert!(!zero_phase);
        }
        other => panic!("expected bandpass, got {other:?}"),
    }
}

#[test]
fn fixed_highpass_zero_phase_is_a_viewport_spec() {
    let spec = viewport(include_str!(
        "../../test/fixtures/viewport/fixed_highpass_zero_phase.json"
    ));
    assert_rows(&spec, &["TW.NACB..BHZ"]);
    match spec.window {
        TimeWindow::Fixed { t0, t1 } => {
            near(t0, 1_765_000_000.0);
            near(t1, 1_765_000_060.0);
        }
        TimeWindow::Live { .. } => panic!("expected a fixed window"),
    }
    match spec.display.filter {
        WaveFilter::Highpass {
            low_hz,
            order,
            zero_phase,
        } => {
            near(low_hz, 1.0);
            assert_eq!(order, 4);
            assert!(zero_phase);
        }
        other => panic!("expected highpass, got {other:?}"),
    }
}

#[test]
fn default_source_is_a_data_source_config() {
    let sources: Vec<DataSourceConfig> = serde_json::from_str(include_str!(
        "../../test/fixtures/viewport/default_source.json"
    ))
    .expect("Vec<DataSourceConfig>");
    assert_eq!(sources.len(), 1);
    let source = &sources[0];
    assert_eq!(source.id, "earthscope-tw");
    assert_eq!(source.name, "EarthScope");
    assert_eq!(source.protocol, SourceProtocol::Seedlink);
    assert!(source.enabled);
    assert_eq!(source.endpoint, "rtserve.earthscope.org:18000");
    assert_eq!(source.fdsn, "https://service.earthscope.org");
    assert!(!source.discover_taiwan);
    assert_eq!(source.filter, "");
    assert_eq!(source.poll_secs, 10);
    assert!(source.use_seedlink);
    assert!(!source.use_fdsn);
    let expected = [
        "TW.KMNB..BHZ",
        "TW.NACB..BHZ",
        "TW.SSLB..BHZ",
        "TW.TPUB..BHZ",
        "TW.TWGB..BHZ",
        "TW.YHNB..BHZ",
        "TW.YULB..BHZ",
        "IU.TATO.00.BHZ",
    ];
    assert_eq!(source.streams.len(), expected.len());
    for (nslc, code) in source.streams.iter().zip(expected) {
        assert_eq!(nslc.to_string(), code);
    }
}

#[test]
fn lowpass_omits_order_and_zero_phase() {
    let filter: WaveFilter =
        serde_json::from_str(r#"{"kind":"lowpass","high_hz":5}"#).expect("lowpass");
    match filter {
        WaveFilter::Lowpass {
            high_hz,
            order,
            zero_phase,
        } => {
            near(high_hz, 5.0);
            assert_eq!(order, 4);
            assert!(!zero_phase);
        }
        other => panic!("expected lowpass, got {other:?}"),
    }
}
