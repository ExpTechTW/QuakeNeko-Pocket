#!/usr/bin/env bash
# The iOS app gets its plugins as Swift packages, and nothing from CocoaPods.
#
#     tool/check/swift_packages.sh
#
# A plugin that ships no Swift package does not stop a build. Flutter writes a
# Podfile back into `ios/`, adds the pods to the xcconfig files and goes on, so
# the project has two package managers again and nobody was told. This looks at
# both ends: the plugins `pubspec.lock` resolved to, and the project files.
#
# The Rust library is no plugin of iOS: `rust_builder/hook/build.dart` builds
# it. `flutter_rust_bridge_codegen integrate` would add a podspec for it again.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/../.."

fail=0
report() {
  printf '  \033[31m✗\033[0m %s\n' "$*" >&2
  fail=1
}

for file in ios/Podfile ios/Podfile.lock; do
  [[ ! -e $file ]] || report "$file is back: a plugin without a Swift package brings it"
done
while IFS= read -r file; do
  report "$file: this repository ships no podspec"
done < <(git ls-files --cached --others --exclude-standard '*.podspec')
project=(
  ios/Runner.xcodeproj/project.pbxproj
  ios/Runner.xcworkspace/contents.xcworkspacedata
  ios/Flutter/Debug.xcconfig
  ios/Flutter/Release.xcconfig
)
# -s would hide a file that moved, and with it what this looks for.
hits="$(grep -n 'Pods' "${project[@]}")" || (($? == 1)) || report 'cannot read the iOS project files'
[[ -z $hits ]] || while IFS= read -r hit; do report "$hit"; done <<<"$hits"
grep -q '^    enable-swift-package-manager: true$' pubspec.yaml ||
  report 'pubspec.yaml no longer turns Swift Package Manager on'

# `pub get` writes the list of plugins, with the place of each in the cache.
if [[ -f .flutter-plugins-dependencies ]]; then
  while IFS= read -r name; do
    report "$name has no Swift package: take a version or a fork that has one"
  done < <(
    python3 -I - <<'PY'
import json, pathlib

for plugin in json.load(open(".flutter-plugins-dependencies"))["plugins"]["ios"]:
    # Without native code there is nothing to package.
    if not plugin.get("native_build", True):
        continue
    name, root = plugin["name"], pathlib.Path(plugin["path"])
    if not any((root / where / name / "Package.swift").is_file() for where in ("ios", "darwin")):
        print(name)
PY
  )
else
  report 'no .flutter-plugins-dependencies: run tool/dev/deps.sh first'
fi

((fail)) && exit 1
echo "Swift packages OK — every iOS plugin has one, and there is no Podfile."
