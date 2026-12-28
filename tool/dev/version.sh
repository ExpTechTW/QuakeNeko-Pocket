#!/usr/bin/env bash
# Prepare version metadata for local packaging without creating release tags.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/../.."

if [[ $# -gt 1 || ${1:-} == --help || ${1:-} == -h ]]; then
  printf 'Usage: ./version.sh [version[+build-number]]\nExample: ./version.sh 26.1.0+126000999\n'
  [[ $# -le 1 ]] && exit 0
  exit 2
fi

version="${1:-}"
if [[ -z $version ]]; then
  printf 'Version (for example 26.1 or 26.1.0+126000999): '
  IFS= read -r version || exit 1
fi

defaults="$(tool/release/version.sh --json)"
python3 - "$version" "$defaults" <<'PY'
import datetime
import json
import pathlib
import re
import sys

match = re.fullmatch(r'(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(?:\.(0|[1-9][0-9]*))?(?:\+([1-9][0-9]*))?', sys.argv[1])
if not match:
    sys.exit('Invalid version. Use major.minor[.patch][+build-number], without a v prefix.')
major, minor, patch, explicit_code = match.groups()
label = '.'.join(part for part in (major, minor, patch) if part is not None)
defaults = json.loads(sys.argv[2])
path = pathlib.Path('.local-version.json')
previous = json.loads(path.read_text()) if path.exists() else {}
code = int(explicit_code) if explicit_code else max(defaults['code'], int(previous.get('code', 0)) + 1)
if not 0 < code <= 2100000000:
    sys.exit('Build number must be between 1 and 2100000000 (Android limit).')
if any(int(part) > 9999 for part in (major, minor, patch or '0')):
    sys.exit('Version components must not exceed 9999 (iOS limit).')
pubspec = pathlib.Path('pubspec.yaml')
text = pubspec.read_text()
updated, count = re.subn(r'^version:.*$', f'version: {major}.{minor}.{patch or "0"}+{code}', text, flags=re.M)
if count != 1:
    sys.exit('Expected exactly one version field in pubspec.yaml; no files changed.')
metadata = dict(label=label, train=label, code=code,
                date=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).strftime('%y-%m-%d'))
path.write_text(json.dumps(metadata, indent=2) + '\n')
pubspec.write_text(updated)
print(f'Local version: {label} (build {code})')
PY
tool/release/build_info.sh --local
printf 'Ready. Build with tool/dev/build.sh {android|android-debug|bundle|ios}.\nNo commit, tag, build, or upload was performed.\n'
