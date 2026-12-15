#!/usr/bin/env bash
# Regenerates the flutter_rust_bridge bindings from flutter_rust_bridge.yaml.
#
#     tool/dev/frb_codegen.sh
#
# The Dart output, the preamble and the Rust crate directory live in that
# file. A second run over an unchanged crate must not touch a byte — that is
# how tool/check.sh decides the committed bindings are current.
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
cd "$(repo_root)"

pinned flutter_rust_bridge_codegen generate "$@"
