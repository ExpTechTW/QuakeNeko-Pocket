#!/usr/bin/env bash
# The compiler cargokit builds with is the one mise.toml pins.
#
#     tool/check/rust_toolchain.sh
#
# Two copies of the version, and they have to be the same string:
#   - mise.toml tools.rust.version
#   - every `toolchain:` in rust/cargokit.yaml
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

# Files integrate overwrites. Each one has to mention the patch by name.
for patched in \
  rust_builder/cargokit/build_tool/lib/src/options.dart \
  rust_builder/cargokit/build_tool/lib/src/rustup.dart \
  rust_builder/cargokit/build_tool/lib/src/builder.dart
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
  exit 1
fi

echo "rust toolchain OK — cargokit builds with mise's rust ${parsed[0]}."
