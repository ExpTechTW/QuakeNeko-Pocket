#!/usr/bin/env bash
# The compiler cargokit builds with is the one mise.toml pins.
#
#     tool/check/rust_toolchain.sh
#
# Two copies of the version, and they have to be the same string:
#   - mise.toml tools.rust.version
#   - the `toolchain:` of every profile in rust/cargokit.yaml. A profile without
#     one builds with `stable`.
# Git dependencies are fetched with the git CLI. The repo-root
# `.cargo/config.toml` covers `tool/dev/rust_check.sh` (cargo walks up from
# the working directory). Cargokit cds away from that file, so each profile's
# `extra_flags` repeats `net.git-fetch-with-cli=true`.
# And the vendored cargokit copy has to still carry its `// QNP patch:`
# markers. `flutter_rust_bridge_codegen integrate` recopies that tree and
# would silently go back to `rustup run stable`.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/../.."

fail=0
report() {
  printf '  \033[31m✗\033[0m %s\n' "$*" >&2
  fail=1
}

parsed=()
while IFS= read -r line; do
  parsed+=("$line")
done < <(python3 - <<'PY'
import re, sys

def die(msg):
    print(msg, file=sys.stderr)
    sys.exit(2)

mise = open("mise.toml", encoding="utf-8").read()
block = re.search(r"(?m)^rust\s*=\s*\{([^}]*)\}", mise)
if block:
    ver = re.search(r'version\s*=\s*"([^"]+)"', block.group(1))
    if not ver:
        die("mise.toml rust table has no version")
    print(ver.group(1))
else:
    quoted = re.search(r'(?m)^rust\s*=\s*"([^"]+)"', mise)
    if not quoted:
        die("mise.toml has no rust pin")
    print(quoted.group(1))

try:
    cargokit = open("rust/cargokit.yaml", encoding="utf-8").read()
except OSError as e:
    die(f"rust/cargokit.yaml: {e}")
tools = re.findall(
    r"(?m)^[ \t]*toolchain:[ \t]*[\"']?([^\"'#\s]+)",
    cargokit,
)
if not tools:
    die("rust/cargokit.yaml has no toolchain")
for item in tools:
    print(item)
PY
)

if ((${#parsed[@]} < 2)); then
  report "could not read the rust pin (mise.toml and rust/cargokit.yaml)"
else
  mise_version="${parsed[0]}"
  if [[ -z $mise_version || $mise_version == stable || $mise_version == nightly || $mise_version == beta ]]; then
    report "mise.toml rust version must be an exact release, got '${mise_version:-empty}'"
  fi
  for toolchain in "${parsed[@]:1}"; do
    if [[ $toolchain != "$mise_version" ]]; then
      report "rust/cargokit.yaml toolchain '${toolchain}' != mise.toml rust ${mise_version}"
    fi
  done
fi

if ! python3 - <<'PY'
import re
import sys
from pathlib import Path

want = ["--config", "net.git-fetch-with-cli=true"]
text = Path("rust/cargokit.yaml").read_text(encoding="utf-8")
parts = re.split(r"(?m)^  (debug|release|profile):\s*$", text)
found = {}
items = iter(parts[1:])
for name, body in zip(items, items):
    found[name] = body

missing = [name for name in ("debug", "release", "profile") if name not in found]
if missing:
    print(
        "rust/cargokit.yaml missing profiles: " + ", ".join(missing),
        file=sys.stderr,
    )
    sys.exit(1)


def flags_of(body):
    flow = re.search(r"extra_flags:\s*\[([^\]]*)\]", body)
    if flow:
        return [a or b for a, b in re.findall(r'"([^"]*)"|\'([^\']*)\'', flow.group(1))]
    block = re.search(r"(?m)^    extra_flags:\s*$", body)
    if not block:
        return []
    flags = []
    for line in body[block.end() :].splitlines():
        if line.startswith("      - "):
            flags.append(line[8:].strip().strip("\"'"))
            continue
        if line.strip():
            break
    return flags


for name in ("debug", "release", "profile"):
    if not re.search(r"(?m)^    toolchain:[ \t]*[^#\s]", found[name]):
        print(
            f"rust/cargokit.yaml {name} has no toolchain, and would build with stable",
            file=sys.stderr,
        )
        sys.exit(1)
    got = flags_of(found[name])
    if got != want:
        print(
            f"rust/cargokit.yaml {name} extra_flags must be {want}, got {got}",
            file=sys.stderr,
        )
        sys.exit(1)

cfg_path = Path(".cargo/config.toml")
if not cfg_path.is_file():
    print(".cargo/config.toml is missing", file=sys.stderr)
    sys.exit(1)
cfg = cfg_path.read_text(encoding="utf-8")
if "[net]" not in cfg or not re.search(r"(?m)^git-fetch-with-cli\s*=\s*true\s*$", cfg):
    print(
        ".cargo/config.toml must set [net] git-fetch-with-cli = true",
        file=sys.stderr,
    )
    sys.exit(1)
PY
then
  fail=1
fi

# Files integrate overwrites. Each one has to mention the patch by name.
for patched in \
  rust_builder/cargokit/build_tool/lib/src/options.dart \
  rust_builder/cargokit/build_tool/lib/src/rustup.dart \
  rust_builder/cargokit/build_tool/lib/src/builder.dart \
  rust_builder/cargokit/gradle/plugin.gradle
do
  if [[ ! -f $patched ]]; then
    report "${patched} is missing — cargokit was not integrated"
    continue
  fi
  if ! grep -q '// QNP patch:' "$patched"; then
    report "${patched} has no \`// QNP patch:\` marker — integrate overwrote the toolchain pin"
  fi
done

if ((fail)); then
  printf '\nThe bridge builds with one Rust. mise.toml picks it; cargokit.yaml repeats it;\n' >&2
  printf 'the vendored cargokit copy is what actually passes it to rustup.\n' >&2
  printf 'Git dependencies use the git CLI: .cargo/config.toml, and extra_flags on every profile.\n' >&2
  exit 1
fi

echo "rust toolchain OK — cargokit builds with mise's rust ${parsed[0]}, git fetch via the git CLI."
