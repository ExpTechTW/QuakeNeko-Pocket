#!/usr/bin/env bash
# A build, for the platform and the mode named first.
#
#     tool/dev/build.sh android      # APK  → build/app/outputs/flutter-apk/
#     tool/dev/build.sh android-debug   # debug-signed APK, installable over run.sh
#     tool/dev/build.sh android-profile # profile APK, for measuring
#     tool/dev/build.sh bundle       # AAB  → what Play actually takes
#     tool/dev/build.sh ios          # unsigned device build, for a local check
#     tool/dev/build.sh ios-sim      # unsigned iOS simulator build
#
# Any further arguments go to `flutter build` untouched. android.yml and ios.yml
# call this script too, so a build in CI and a local one run the same command.
#
# iOS is always `--no-codesign` here, so this script cannot create a
# certificate: the pinned SDK adds `-allowProvisioningUpdates` only when
# codesigning is on, and otherwise forces CODE_SIGNING_ALLOWED=NO.
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
cd "$(repo_root)"

target="${1:-}"
shift || true

# Apply the local package version to native metadata and the in-app label.
local_args=()
if [[ ${CI:-} != true && -f .local-version.json ]]; then
  version="$(tool/release/version.sh --local)"
  eval "$version"
  export QNP_LABEL QNP_TRAIN QNP_CODE QNP_DATE
  tool/release/build_info.sh --local
  local_args=(
    "--build-name=$QNP_TRAIN"
    "--build-number=$QNP_CODE"
  )
fi

# A debug-signed APK, for installing over a `tool/run.sh` build.
#
# Release and debug are signed with different keys, so `adb install -r` refuses
# to replace one with the other — and uninstalling to get around it takes the
# app's permissions, settings and databases with it. Without this an agent (or
# anyone iterating on native code) has to hand every build back to a human to
# install, which is exactly how three rounds of shader fixes reached nobody.
case "$target" in
  android)       pinned flutter build apk --release ${local_args[@]+"${local_args[@]}"} "$@" ;;
  android-debug) pinned flutter build apk --debug ${local_args[@]+"${local_args[@]}"} "$@" ;;
  android-profile) pinned flutter build apk --profile ${local_args[@]+"${local_args[@]}"} "$@" ;;
  bundle)  pinned flutter build appbundle --release ${local_args[@]+"${local_args[@]}"} "$@" ;;
  # No --release: `flutter build ios` is release by default, and hardcoding it
  # would fight the `--debug` the iOS smoke-test build passes.
  ios)     pinned flutter build ios --no-codesign ${local_args[@]+"${local_args[@]}"} "$@" ;;
  # Simulator binaries are not signed either. `--debug` matches the acceptance
  # build; `--no-codesign` is the same rule as the device build above.
  ios-sim) pinned flutter build ios --simulator --debug --no-codesign ${local_args[@]+"${local_args[@]}"} "$@" ;;
  *)
    printf 'usage: tool/dev/build.sh {android|android-debug|android-profile|bundle|ios|ios-sim} [flutter build args]\n' >&2
    exit 2
    ;;
esac
