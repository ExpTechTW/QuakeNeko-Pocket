#!/usr/bin/env bash
# Frees disk on a GitHub-hosted Ubuntu runner before the Android debug link.
#
#     tool/internal/free_runner_disk.sh
#
# A debug build of qn-engine with full debuginfo fills the runner while
# linking libqnp_bridge.so. The directories below are preinstalled tools that
# build does not use. `/usr/local/lib/android` stays: the SDK and the NDK are
# there.
#
# Refuses unless `CI=true`. These paths are the runner image, and the same
# command on a laptop must not delete anything.
source "$(dirname "${BASH_SOURCE[0]}")/../dev/_lib.sh"
cd "$(repo_root)"

df -h /

if [[ ${CI:-} != true ]]; then
  echo "refusing: this deletes preinstalled runner tools and only runs when CI=true" >&2
  exit 1
fi

remove() {
  local path=$1
  if [[ $path == /usr/local/lib/android || $path == /usr/local/lib/android/* ]]; then
    echo "refusing to remove $path — the Android SDK and NDK live there" >&2
    exit 1
  fi
  if [[ -e $path ]]; then
    echo "removing $path"
    sudo rm -rf "$path"
  else
    echo "not present: $path"
  fi
}

remove /usr/share/dotnet
remove /opt/ghc
remove /usr/local/share/boost
remove /usr/local/lib/node_modules
if [[ -n ${AGENT_TOOLSDIRECTORY:-} ]]; then
  remove "$AGENT_TOOLSDIRECTORY/CodeQL"
fi

df -h /
