#!/usr/bin/env bash
# build_nam.sh — emit m4l/NAM.maxpat, validate, assemble m4l/NAM.amxd.
#   --freeze  embed js/externals/images (like Max's Freeze Device button)
set -euo pipefail
cd "$(dirname "$0")"

python3 scripts/build_nam_maxpat.py m4l/NAM.maxpat
python3 scripts/validate_maxpat.py m4l/NAM.maxpat
if [ "${1:-}" = "--freeze" ]; then
    python3 scripts/freeze_amxd.py m4l/NAM.maxpat m4l/NAM.amxd
else
    python3 scripts/build_amxd.py m4l/NAM.maxpat m4l/NAM.amxd
fi
