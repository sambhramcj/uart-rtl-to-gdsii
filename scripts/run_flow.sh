#!/usr/bin/env bash
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OL="${OPENLANE_ROOT:-$HOME/asic-projects/openlane1-flow}"
D="$OL/designs/uart"

mkdir -p "$D/src" "$REPO/build"
cp "$REPO"/rtl/*.v "$REPO/openlane/uart.sdc" "$D/src/"
cp "$REPO/openlane/config.json" "$REPO/openlane/pin_order.cfg" "$D/"

cd "$OL"
make quick_run QUICK_RUN_DESIGN=uart 2>&1 | tee "$REPO/build/openlane_run.log"
