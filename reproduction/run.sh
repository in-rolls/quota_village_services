#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p reproduction/results
shasum -a 256 -c reproduction/sources.sha256
Rscript --vanilla reproduction/inventory.R
