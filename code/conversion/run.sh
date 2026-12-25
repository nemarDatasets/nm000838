#!/usr/bin/env bash
# Re-run the BIDS conversion of mendeley_y7c53h45jw from the source release (converter commit 92eb964162).
# usage: bash code/conversion/run.sh <folder of the downloaded source release> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at that folder instead of the campaign path
# (/path/to/project/fnirs500-20261103/data/mendeley/y7c53h45jw). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
SRC=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$(cd "$(dirname "$0")" && pwd)
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id mendeley_y7c53h45jw --source "$SRC" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/mendeley_y7c53h45jw.json" --commit 92eb964162
