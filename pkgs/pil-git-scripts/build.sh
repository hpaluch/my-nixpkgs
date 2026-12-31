#!/usr/bin/env bash
# build this package locally
set -xeuo pipefail
cd $(dirname $0)
nix-build
exit 0
