#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LEAN_PATH="$PWD"
lean --version
lean -j1 -DwarningAsError=true -o WidthComparison.olean WidthComparison.lean
leanchecker -v WidthComparison
leanchecker --fresh -v WidthComparison
