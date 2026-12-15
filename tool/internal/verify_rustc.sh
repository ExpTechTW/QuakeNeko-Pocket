#!/usr/bin/env bash
# The bridge was compiled by the pinned compiler, not by rustup's `stable`.
#
#     tool/internal/verify_rustc.sh android <build-log> <apk>
#     tool/internal/verify_rustc.sh ios <build-log> <Runner.app>
#
# cargokit prints `rustup run 1.100.1 cargo build` because the vendored patch
# names the toolchain. The log has to contain that line. The binary has to
# agree: libstd's debug builds carry `rustc version 1.100.1`, and a release
# build that strips that sentence still carries the compiler's source path
# `/rustc/20ddd01716a87c0fcf06ae4752d85a4abc15bcdf/`, which is the commit that
# sentence names (1.100.1, 2026-11-25). Either one in the artifact is enough.
#
# The Android APK must also contain only `lib/arm64-v8a/`. The workflow asks
# the build for that one ABI; this is what notices if the flag was dropped.
source "$(dirname "${BASH_SOURCE[0]}")/../dev/_lib.sh"
cd "$(repo_root)"

version=1.100.1
# The commit printed beside `rustc version 1.100.1` in a debug build of this pin.
commit=20ddd01716a87c0fcf06ae4752d85a4abc15bcdf

if (($# != 3)); then
  printf 'usage: tool/internal/verify_rustc.sh {android|ios} <build-log> <apk-or-app>\n' >&2
  exit 2
fi

platform=$1
log=$2
artifact=$3

[[ -f $log ]] || {
  echo "no build log at $log" >&2
  exit 1
}
if ! grep -qF "rustup run $version cargo build" "$log"; then
  echo "the build log never ran \`rustup run $version cargo build\`" >&2
  echo "cargokit did not select the pinned toolchain" >&2
  exit 1
fi
if grep -qE 'rustup run (stable|beta|nightly) cargo build' "$log"; then
  echo "the build log also ran cargo through rustup's stable/beta/nightly channel" >&2
  exit 1
fi

python3 -I - "$platform" "$artifact" "$version" "$commit" <<'PY'
import pathlib, sys, zipfile

platform, artifact, version, commit = sys.argv[1:]
needle_version = f"rustc version {version}".encode()
needle_commit = f"/rustc/{commit}/".encode()

def has_identity(data: bytes) -> bool:
    return needle_version in data or needle_commit in data

if platform == "android":
    path = pathlib.Path(artifact)
    if not path.is_file():
        sys.exit(f"no APK at {artifact}")
    with zipfile.ZipFile(path) as apk:
        libs = [name for name in apk.namelist() if name.startswith("lib/") and name.endswith(".so")]
        abis = sorted({name.split("/")[1] for name in libs})
        if abis != ["arm64-v8a"]:
            sys.exit(f"APK native ABIs are {abis}, expected only arm64-v8a")
        bridge = "lib/arm64-v8a/libqnp_bridge.so"
        if bridge not in apk.namelist():
            sys.exit(f"APK has no {bridge}")
        data = apk.read(bridge)
    if not has_identity(data):
        sys.exit(f"{bridge} was not built by rustc {version}")
    print(f"arm64-v8a libqnp_bridge.so was built by rustc {version}")
elif platform == "ios":
    root = pathlib.Path(artifact)
    bridge = root / "Frameworks" / "qnp_bridge.framework" / "qnp_bridge"
    if not bridge.is_file():
        sys.exit(f"no {bridge}")
    if not has_identity(bridge.read_bytes()):
        sys.exit(f"{bridge} was not built by rustc {version}")
    print(f"{bridge} was built by rustc {version}")
else:
    sys.exit(f"unknown platform {platform}")
PY
