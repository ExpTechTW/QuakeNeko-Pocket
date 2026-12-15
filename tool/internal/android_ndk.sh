#!/usr/bin/env bash
# Installs the NDK Flutter's Gradle plugin asks for, when the SDK lacks it:
#
#     tool/internal/android_ndk.sh
#
# `android/app/build.gradle.kts` sets `ndkVersion = flutter.ndkVersion`. For
# the Flutter pin in mise.toml (3.50.3) that value is 28.2.13676358
# (`FlutterExtension.kt`). A directory that already contains `source.properties`
# is the installed NDK: this script leaves it alone and does not install,
# upgrade, or delete anything.
#
# The Android workflows call this before the build. The platform the app
# compiles against is Flutter's own default, which the runner image carries
# and AGP downloads when it does not, so there is no sibling of DPIP's
# `android_platform.sh` here.
source "$(dirname "${BASH_SOURCE[0]}")/../dev/_lib.sh"
cd "$(repo_root)"

ndk_version=28.2.13676358

sdk="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
if [[ -z $sdk ]]; then
  echo "ANDROID_HOME is not set — no Android SDK to install an NDK into" >&2
  exit 1
fi

if [[ -f $sdk/ndk/$ndk_version/source.properties ]]; then
  echo "NDK $ndk_version already installed at $sdk/ndk/$ndk_version"
  exit 0
fi

shopt -s nullglob
candidates=(
  "$sdk/cmdline-tools/latest/bin/sdkmanager"
  "$sdk/cmdline-tools/"*/bin/sdkmanager
)
shopt -u nullglob

sdkmanager=""
for candidate in "${candidates[@]}"; do
  if [[ -x $candidate ]]; then
    sdkmanager=$candidate
    break
  fi
done
if [[ -z $sdkmanager ]]; then
  echo "sdkmanager not found under $sdk/cmdline-tools — the runner image has no Android cmdline-tools" >&2
  exit 1
fi

step "Installing ndk;$ndk_version"
# `yes` answers a licence prompt, and is cut off by SIGPIPE when sdkmanager
# stops reading. `|| true` keeps that from failing the pipe.
{ yes || true; } | "$sdkmanager" --install "ndk;$ndk_version" >/dev/null

if [[ ! -f $sdk/ndk/$ndk_version/source.properties ]]; then
  echo "sdkmanager returned without installing $sdk/ndk/$ndk_version" >&2
  exit 1
fi
echo "NDK $ndk_version installed"
