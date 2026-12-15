//! Golden QNFR frames for the Dart decoder.
//!
//! [`write_fixtures`] is ignored. It is a generator, not a check: it asks
//! `qn-engine` to encode a handful of frames and writes them to
//! `test/fixtures/qnfr/`. Run it with `tool/gen/qnfr_fixtures.sh`.
//! [`fixtures_are_valid_frames`] stays in the normal suite so a damaged
//! `.qnfr` fails `cargo test`.

use std::fs;
use std::path::{Path, PathBuf};

use qn_engine::{
    AxisTick, FrameMeta, FreqTick, GridMeta, HelicorderMeta, PickMark, RowMeta, SpanMeta, TickMeta,
    XyMeta, decode_frame, encode_frame,
};

const FIXTURES: &[&str] = &[
    "columns_basic",
    "polyline_basic",
    "spectrogram_payload",
    "spectrogram_reuse",
    "xy_basic",
    "helicorder_basic",
    "empty_rows",
];

fn fixture_dir() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../test/fixtures/qnfr")
}

fn row(label: &str, mode: &str, count: usize) -> RowMeta {
    RowMeta {
        label: label.to_owned(),
        rate: 20.0,
        y_min: -2.0,
        y_max: 2.0,
        latency_s: None,
        mode: mode.to_owned(),
        count,
        coverage: Vec::new(),
        picks: Vec::new(),
        arrivals: Vec::new(),
        grid: None,
        xy: None,
    }
}

fn meta(viewport: &str) -> FrameMeta {
    FrameMeta {
        viewport: viewport.to_owned(),
        now: 1_000.0,
        t0: 900.0,
        t1: 1_000.0,
        dt: 1.0,
        k0: 900,
        rows: Vec::new(),
        ticks: Vec::new(),
        helicorder: None,
    }
}

fn columns_basic() -> (FrameMeta, Vec<f32>) {
    let mut first = row("TW.NACB..BHZ", "columns", 2);
    first.latency_s = Some(1.5);
    first.coverage = vec![SpanMeta {
        state: "held".to_owned(),
        t0: 900.0,
        t1: 1_000.0,
    }];
    first.picks = vec![PickMark {
        phase: "P".to_owned(),
        time: 950.0,
        polarity: "up".to_owned(),
        weight: 1,
    }];

    let mut second = row("TW.NACB..BHN", "columns", 1);
    second.rate = 100.0;
    second.y_min = -4.0;
    second.y_max = 4.0;

    let mut frame = meta("columns");
    frame.rows = vec![first, second];
    frame.ticks = vec![
        TickMeta {
            t: 960.0,
            major: true,
            label: Some("00:16:00".to_owned()),
        },
        TickMeta {
            t: 930.0,
            major: false,
            label: None,
        },
    ];
    // Two (lo, hi) pairs, then one more pair.
    let samples = vec![1.0, 2.5, -3.0, 4.0, 0.5, -0.5];
    (frame, samples)
}

fn polyline_basic() -> (FrameMeta, Vec<f32>) {
    let mut line = row("TW.NACB..BHZ", "polyline", 3);
    line.latency_s = Some(0.5);
    line.coverage = vec![SpanMeta {
        state: "loading".to_owned(),
        t0: 100.0,
        t1: 110.0,
    }];
    let mut frame = meta("polyline");
    frame.now = 108.0;
    frame.t0 = 100.0;
    frame.t1 = 110.0;
    frame.dt = 0.5;
    frame.k0 = 200;
    frame.rows = vec![line];
    frame.ticks = vec![TickMeta {
        t: 105.0,
        major: true,
        label: Some("00:01:45".to_owned()),
    }];
    // (t - t0, value) pairs.
    let samples = vec![0.0, 0.5, 0.5, -1.0, 1.0, 1.5];
    (frame, samples)
}

fn spectrogram_payload() -> (FrameMeta, Vec<f32>) {
    let mut spec = row("TW.SSLB..BHZ", "spectrogram", 6);
    spec.rate = 40.0;
    spec.y_min = -80.0;
    spec.y_max = -10.0;
    spec.latency_s = Some(1.5);
    // `f_min` 0 and `f_nyq` absent are omitted on the wire. The expected JSON
    // still records the defaults the Dart decoder fills in.
    spec.grid = Some(GridMeta {
        k0: 8,
        dt: 0.25,
        cols: 4,
        bins: 3,
        f_min: 0.0,
        f_max: 24.0,
        f_nyq: None,
        db_min: -80.0,
        db_max: -10.0,
        has_payload: true,
        freq_ticks: vec![
            FreqTick {
                f: 6.0,
                label: "6".to_owned(),
            },
            FreqTick {
                f: 12.0,
                label: "12".to_owned(),
            },
            FreqTick {
                f: 24.0,
                label: "24".to_owned(),
            },
        ],
    });
    let mut frame = meta("spectro");
    frame.now = 20.0;
    frame.t0 = 10.0;
    frame.t1 = 20.0;
    frame.k0 = 100;
    frame.rows = vec![spec];
    // Four columns, three bins, bottom bin first.
    let samples = vec![
        -30.0, -20.0, -10.0, -28.0, -18.0, -8.0, -26.0, -16.0, -6.0, -24.0, -14.0, -4.0,
    ];
    (frame, samples)
}

fn spectrogram_reuse() -> (FrameMeta, Vec<f32>) {
    let mut spec = row("TW.SSLB..BHZ", "spectrogram", 0);
    spec.rate = 40.0;
    spec.y_min = -80.0;
    spec.y_max = -10.0;
    spec.grid = Some(GridMeta {
        k0: 8,
        dt: 0.25,
        cols: 4,
        bins: 3,
        f_min: 2.0,
        f_max: 24.0,
        f_nyq: Some(48.0),
        db_min: -80.0,
        db_max: -10.0,
        has_payload: false,
        freq_ticks: vec![FreqTick {
            f: 12.0,
            label: "12".to_owned(),
        }],
    });
    let mut frame = meta("spectro-reuse");
    frame.rows = vec![spec];
    (frame, Vec::new())
}

fn xy_basic() -> (FrameMeta, Vec<f32>) {
    let mut plot = row("TW.NACB..BHZ", "xy", 2);
    plot.rate = 40.0;
    plot.y_min = -40.0;
    plot.y_max = 0.0;
    plot.coverage = vec![SpanMeta {
        state: "held".to_owned(),
        t0: 0.0,
        t1: 10.0,
    }];
    plot.picks = vec![PickMark {
        phase: "P".to_owned(),
        time: 4.0,
        polarity: "up".to_owned(),
        weight: 1,
    }];
    plot.xy = Some(XyMeta {
        kind: "spectra".to_owned(),
        x_min: 1.0,
        x_max: 100.0,
        y_min: -40.0,
        y_max: 0.0,
        x_log: true,
        x_ticks: vec![AxisTick {
            v: 10.0,
            label: "10".to_owned(),
        }],
        y_ticks: vec![AxisTick {
            v: 0.0,
            label: "0".to_owned(),
        }],
        x_label: "axis.frequency_hz".to_owned(),
        y_label: "axis.power_db".to_owned(),
        missing: vec!["TW.NACB..BHE".to_owned()],
    });
    let mut frame = meta("xy");
    frame.now = 20.0;
    frame.t0 = 10.0;
    frame.t1 = 20.0;
    frame.k0 = 100;
    frame.rows = vec![plot];
    // Two (x, y) pairs.
    let samples = vec![1.0, 2.0, 3.0, 4.0];
    (frame, samples)
}

fn helicorder_basic() -> (FrameMeta, Vec<f32>) {
    let mut older = row("08:00", "columns", 2);
    older.y_min = -2.5;
    older.y_max = 2.5;
    older.coverage = vec![SpanMeta {
        state: "held".to_owned(),
        t0: 1_000.0,
        t1: 1_060.0,
    }];
    let mut newer = row("08:01", "columns", 2);
    newer.y_min = -2.5;
    newer.y_max = 2.5;
    newer.coverage = vec![SpanMeta {
        state: "awaiting".to_owned(),
        t0: 1_060.0,
        t1: 1_072.5,
    }];
    let mut frame = meta("helicorder");
    frame.now = 1_072.5;
    frame.t0 = 0.0;
    frame.t1 = 60.0;
    frame.dt = 0.5;
    frame.k0 = 0;
    frame.rows = vec![older, newer];
    frame.ticks = vec![TickMeta {
        t: 0.0,
        major: true,
        label: Some("0".to_owned()),
    }];
    frame.helicorder = Some(HelicorderMeta {
        line_s: 60.0,
        lines: vec![1_000.0, 1_060.0],
        now_line: Some(1),
        now_offset_s: Some(12.5),
        half: 2.5,
    });
    let samples = vec![0.5, 1.0, -0.5, 0.25, 1.5, 2.0, -1.0, 0.5];
    (frame, samples)
}

fn empty_rows() -> (FrameMeta, Vec<f32>) {
    let mut frame = meta("empty");
    frame.now = 500.0;
    frame.t0 = 400.0;
    frame.t1 = 500.0;
    frame.k0 = 0;
    (frame, Vec::new())
}

fn build(name: &str) -> (FrameMeta, Vec<f32>) {
    match name {
        "columns_basic" => columns_basic(),
        "polyline_basic" => polyline_basic(),
        "spectrogram_payload" => spectrogram_payload(),
        "spectrogram_reuse" => spectrogram_reuse(),
        "xy_basic" => xy_basic(),
        "helicorder_basic" => helicorder_basic(),
        "empty_rows" => empty_rows(),
        _ => panic!("unknown fixture {name}"),
    }
}

fn write_fixture(dir: &Path, name: &str, meta: &FrameMeta, samples: &[f32]) {
    let bytes = encode_frame(meta, samples).unwrap_or_else(|err| panic!("{name}: encode: {err}"));
    let (back, values) = decode_frame(&bytes).unwrap_or_else(|err| panic!("{name}: decode: {err}"));
    assert_eq!(back, *meta, "{name}");
    assert_eq!(values.as_slice(), samples, "{name}");
    let bin = dir.join(format!("{name}.qnfr"));
    fs::write(&bin, &bytes).unwrap_or_else(|err| panic!("write {}: {err}", bin.display()));
    let text = format!("{}\n", render(&frame_json(meta, samples)));
    let json = dir.join(format!("{name}.json"));
    fs::write(&json, text).unwrap_or_else(|err| panic!("write {}: {err}", json.display()));
}

/// Writes `test/fixtures/qnfr`. A generator: `tool/gen/qnfr_fixtures.sh` runs
/// it via `cargo test -- --ignored`. A normal `cargo test` does not.
#[test]
#[ignore = "generator; run tool/gen/qnfr_fixtures.sh"]
fn write_fixtures() {
    let dir = fixture_dir();
    fs::create_dir_all(&dir).unwrap_or_else(|err| panic!("{}: {err}", dir.display()));
    for name in FIXTURES {
        let (meta, samples) = build(name);
        write_fixture(&dir, name, &meta, &samples);
    }
}

#[test]
fn fixtures_are_valid_frames() {
    let dir = fixture_dir();
    assert!(
        dir.is_dir(),
        "missing {} — run tool/gen/qnfr_fixtures.sh",
        dir.display()
    );
    let mut found = Vec::new();
    let entries = fs::read_dir(&dir).unwrap_or_else(|err| panic!("{}: {err}", dir.display()));
    for entry in entries {
        let entry = entry.unwrap_or_else(|err| panic!("{err}"));
        let file_name = entry.file_name();
        let Some(name) = file_name.to_str() else {
            continue;
        };
        let Some(stem) = name.strip_suffix(".qnfr") else {
            continue;
        };
        let bytes = fs::read(entry.path()).unwrap_or_else(|err| panic!("{name}: {err}"));
        decode_frame(&bytes).unwrap_or_else(|err| panic!("{stem}: {err}"));
        let json = dir.join(format!("{stem}.json"));
        assert!(json.is_file(), "missing {}", json.display());
        found.push(stem.to_owned());
    }
    found.sort();
    let mut expect: Vec<String> = FIXTURES.iter().map(|name| (*name).to_owned()).collect();
    expect.sort();
    assert_eq!(found, expect);
}

enum Json {
    Null,
    Bool(bool),
    Int(i64),
    Float(f64),
    Str(String),
    Arr(Vec<Json>),
    Obj(Vec<(&'static str, Json)>),
}

macro_rules! obj {
    ($($key:ident: $value:expr),* $(,)?) => {
        Json::Obj(vec![$((stringify!($key), $value)),*])
    };
}

fn frame_json(meta: &FrameMeta, samples: &[f32]) -> Json {
    let slices = row_samples(&meta.rows, samples);
    let rows = meta
        .rows
        .iter()
        .zip(slices)
        .map(|(row, slice)| row_json(row, slice))
        .collect();
    obj! {
        viewport: Json::Str(meta.viewport.clone()),
        now: Json::Float(meta.now),
        t0: Json::Float(meta.t0),
        t1: Json::Float(meta.t1),
        dt: Json::Float(meta.dt),
        k0: Json::Int(meta.k0),
        rows: Json::Arr(rows),
        ticks: Json::Arr(meta.ticks.iter().map(tick_json).collect()),
        helicorder: meta
            .helicorder
            .as_ref()
            .map(helicorder_json)
            .unwrap_or(Json::Null),
    }
}

fn row_samples<'a>(rows: &[RowMeta], samples: &'a [f32]) -> Vec<&'a [f32]> {
    let mut cursor: usize = 0;
    let mut out = Vec::with_capacity(rows.len());
    for row in rows {
        let width = row.count.checked_mul(2).expect("row count");
        let end = cursor.checked_add(width).expect("sample cursor");
        assert!(end <= samples.len(), "row is wider than the payload");
        out.push(&samples[cursor..end]);
        cursor = end;
    }
    assert_eq!(cursor, samples.len(), "payload has samples with no row");
    out
}

fn row_json(row: &RowMeta, samples: &[f32]) -> Json {
    obj! {
        label: Json::Str(row.label.clone()),
        rate: Json::Float(row.rate),
        yMin: Json::Float(row.y_min),
        yMax: Json::Float(row.y_max),
        latencyS: opt_float(row.latency_s),
        mode: Json::Str(row.mode.clone()),
        count: index(row.count),
        coverage: Json::Arr(row.coverage.iter().map(coverage_json).collect()),
        picks: Json::Arr(row.picks.iter().map(pick_json).collect()),
        arrivals: arrivals_json(row),
        grid: row.grid.as_ref().map(grid_json).unwrap_or(Json::Null),
        xy: row.xy.as_ref().map(xy_json).unwrap_or(Json::Null),
        samples: floats(samples),
    }
}

fn coverage_json(span: &SpanMeta) -> Json {
    obj! {
        state: Json::Str(span.state.clone()),
        t0: Json::Float(span.t0),
        t1: Json::Float(span.t1),
    }
}

fn arrivals_json(row: &RowMeta) -> Json {
    // `ArrivalMark` is public in `frame` but not re-exported, so the field is
    // read here without naming the type.
    Json::Arr(
        row.arrivals
            .iter()
            .map(|arrival| {
                obj! {
                    phase: Json::Str(arrival.phase.clone()),
                    time: Json::Float(arrival.time),
                }
            })
            .collect(),
    )
}

fn pick_json(pick: &PickMark) -> Json {
    obj! {
        phase: Json::Str(pick.phase.clone()),
        time: Json::Float(pick.time),
        polarity: Json::Str(pick.polarity.clone()),
        weight: Json::Int(i64::from(pick.weight)),
    }
}

fn grid_json(grid: &GridMeta) -> Json {
    // Decoded view, not the wire object: omitted `f_min` is 0 and omitted
    // `f_nyq` is `f_max`.
    obj! {
        k0: Json::Int(grid.k0),
        dt: Json::Float(grid.dt),
        cols: Json::Int(i64::from(grid.cols)),
        bins: Json::Int(i64::from(grid.bins)),
        fMin: Json::Float(grid.f_min),
        fMax: Json::Float(grid.f_max),
        fNyq: Json::Float(grid.f_nyq.unwrap_or(grid.f_max)),
        dbMin: Json::Float(f64::from(grid.db_min)),
        dbMax: Json::Float(f64::from(grid.db_max)),
        hasPayload: Json::Bool(grid.has_payload),
        freqTicks: Json::Arr(grid.freq_ticks.iter().map(freq_json).collect()),
    }
}

fn freq_json(tick: &FreqTick) -> Json {
    obj! {
        f: Json::Float(tick.f),
        label: Json::Str(tick.label.clone()),
    }
}

fn xy_json(xy: &XyMeta) -> Json {
    obj! {
        kind: Json::Str(xy.kind.clone()),
        xMin: Json::Float(xy.x_min),
        xMax: Json::Float(xy.x_max),
        yMin: Json::Float(xy.y_min),
        yMax: Json::Float(xy.y_max),
        xLog: Json::Bool(xy.x_log),
        xTicks: Json::Arr(xy.x_ticks.iter().map(axis_json).collect()),
        yTicks: Json::Arr(xy.y_ticks.iter().map(axis_json).collect()),
        xLabel: Json::Str(xy.x_label.clone()),
        yLabel: Json::Str(xy.y_label.clone()),
        missing: Json::Arr(xy.missing.iter().cloned().map(Json::Str).collect()),
    }
}

fn axis_json(tick: &AxisTick) -> Json {
    obj! {
        v: Json::Float(tick.v),
        label: Json::Str(tick.label.clone()),
    }
}

fn tick_json(tick: &TickMeta) -> Json {
    obj! {
        t: Json::Float(tick.t),
        major: Json::Bool(tick.major),
        label: match &tick.label {
            Some(text) => Json::Str(text.clone()),
            None => Json::Null,
        },
    }
}

fn helicorder_json(heli: &HelicorderMeta) -> Json {
    obj! {
        lineS: Json::Float(heli.line_s),
        lines: Json::Arr(heli.lines.iter().copied().map(Json::Float).collect()),
        nowLine: opt_index(heli.now_line),
        nowOffsetS: opt_float(heli.now_offset_s),
        half: Json::Float(heli.half),
    }
}

fn floats(samples: &[f32]) -> Json {
    Json::Arr(
        samples
            .iter()
            .copied()
            .map(|sample| Json::Float(f64::from(sample)))
            .collect(),
    )
}

fn opt_float(value: Option<f64>) -> Json {
    match value {
        Some(number) => Json::Float(number),
        None => Json::Null,
    }
}

fn index(value: usize) -> Json {
    Json::Int(i64::try_from(value).expect("index fits i64"))
}

fn opt_index(value: Option<usize>) -> Json {
    match value {
        Some(number) => index(number),
        None => Json::Null,
    }
}

fn render(value: &Json) -> String {
    let mut out = String::new();
    write_json(&mut out, value, 0);
    out
}

fn write_json(out: &mut String, value: &Json, indent: usize) {
    match value {
        Json::Null => out.push_str("null"),
        Json::Bool(flag) => out.push_str(if *flag { "true" } else { "false" }),
        Json::Int(number) => out.push_str(&number.to_string()),
        Json::Float(number) => out.push_str(&format_num(*number)),
        Json::Str(text) => out.push_str(&format_string(text)),
        Json::Arr(items) if items.is_empty() => out.push_str("[]"),
        Json::Arr(items) => write_list(out, items, indent),
        Json::Obj(fields) if fields.is_empty() => out.push_str("{}"),
        Json::Obj(fields) => write_object(out, fields, indent),
    }
}

fn write_list(out: &mut String, items: &[Json], indent: usize) {
    out.push_str("[\n");
    for (index, item) in items.iter().enumerate() {
        pad(out, indent + 1);
        write_json(out, item, indent + 1);
        if index + 1 != items.len() {
            out.push(',');
        }
        out.push('\n');
    }
    pad(out, indent);
    out.push(']');
}

fn write_object(out: &mut String, fields: &[(&'static str, Json)], indent: usize) {
    out.push_str("{\n");
    for (index, (key, child)) in fields.iter().enumerate() {
        pad(out, indent + 1);
        out.push('"');
        out.push_str(key);
        out.push_str("\": ");
        write_json(out, child, indent + 1);
        if index + 1 != fields.len() {
            out.push(',');
        }
        out.push('\n');
    }
    pad(out, indent);
    out.push('}');
}

fn pad(out: &mut String, indent: usize) {
    for _ in 0..indent {
        out.push_str("  ");
    }
}

/// Shortest round-trip decimal. The Dart test parses it back and compares
/// with a small absolute tolerance.
fn format_num(value: f64) -> String {
    assert!(value.is_finite(), "non-finite json number");
    let text = format!("{value}");
    let parsed: f64 = text
        .parse()
        .unwrap_or_else(|_| panic!("{text} is not a number"));
    assert!(
        parsed.to_bits() == value.to_bits(),
        "{text} decoded to {parsed}, not {value}"
    );
    text
}

fn format_string(value: &str) -> String {
    let mut out = String::with_capacity(value.len() + 2);
    out.push('"');
    for c in value.chars() {
        match c {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\n' => out.push_str("\\n"),
            '\r' => out.push_str("\\r"),
            '\t' => out.push_str("\\t"),
            other if other.is_control() => {
                let code = u32::from(other);
                out.push_str(&format!("\\u{code:04x}"));
            }
            other => out.push(other),
        }
    }
    out.push('"');
    out
}
