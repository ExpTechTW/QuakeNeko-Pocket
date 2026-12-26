# Engine fixtures

Copied from the desktop repository, `ExpTechTW/QuakeNeko`, at commit
`1848646`, so the Dart types are checked against the files the desktop's own
tests use. Do not edit them by hand: copy them again when the wire format
changes. Only `velocity_models.json` is not a plain copy.

| File | From | What it is |
|---|---|---|
| `frame_v1.bin` | `crates/qn-engine/tests/fixtures/` | The golden `QNFR` frame: one wave row |
| `frame_v1_kept.bin` | same | A helicorder frame whose first line is kept |
| `frame_v1_patch.bin` | same | A spectrogram row that sends only two of its four columns |
| `defaults-v1.json` | `crates/qn-engine/tests/fixtures/settings/` | Every settings section with the value of a new store |
| `xy-30m.bin` | `apps/desktop/e2e/fixtures/` | A recorded frame of `TW.NACB..BHZ`: a spectrum and a particle motion of 30 minutes |
| `velocity_models.json` | `assets/traveltime/catalog.toml` | The bundled travel-time models as JSON, reduced to what `config` notices carry |

The other recorded frames of `apps/desktop/e2e/fixtures/` (waves, helicorder,
spectrogram) are 230 KB to 400 KB each and are left out; the three golden
frames cover the same layouts.

Two folders beside this one are separate. `../qnfr/` holds frames that the Rust
crate of this repository writes, with `tool/gen/qnfr_fixtures.sh`.
`../viewport/` holds the JSON of a `ViewportSpec`, which the Dart and the Rust
tests both read.
