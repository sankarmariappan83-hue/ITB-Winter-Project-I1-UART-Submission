#!/bin/bash

set -u
set -o pipefail

ROOT="$HOME/IITB_Winter_Project_I1/GitHub_Submission/I1_Physical_Design_UART"
WEEK3="$ROOT/Week3"
FLOW="$HOME/VLSI_Projects/OpenROAD-flow-scripts/flow"
BASE_SDC="$ROOT/Week2/scripts/constraint_R01.sdc"

RUN="W3_HOLDOUT"
PERIOD="3.1"
UTIL="50"
CSV="$WEEK3/heldout_execution.csv"

export PATH=/usr/bin:/bin
export YOSYS_EXE="$HOME/tools/oss-cad-suite/bin/yosys"
export OPENROAD_EXE="$HOME/Crucible/tools/openroad/26Q3-771-g7cfb2105c9/tool_bin/openroad"
export CRUCIBLE_ENV=uart-pd
export SETUP_REPAIR_PHASES=LEGACY
export SWAP_ARITH_OPERATORS=0
unset PYTHONHOME PYTHONPATH

if [[ "${CONFIRM_HELDOUT:-NO}" != "YES" ]]; then
    echo "Safety check: no experiment started."
    echo "Run with CONFIRM_HELDOUT=YES"
    exit 0
fi

if [[ -e "$CSV" || -d "$WEEK3/orfs_work/logs/sky130hd/uart/$RUN" ]]; then
    echo "ERROR: Existing experiment record or run directory."
    exit 1
fi

if [[ ! -f "$BASE_SDC" ]]; then
    echo "ERROR: Base SDC missing."
    exit 1
fi

SDC="$WEEK3/scripts/constraint_${RUN}.sdc"
LOG="$WEEK3/logs/${RUN}_make.log"

sed -E "s/^set clk_period .*/set clk_period ${PERIOD}/" \
    "$BASE_SDC" > "$SDC"

mkdir -p "$WEEK3/logs"

cd "$FLOW" || exit 1

echo "Run,Period_ns,Utilization_percent,Exit_code,Start,End" > "$CSV"

start=$(date '+%Y-%m-%d %H:%M:%S %Z')

make \
    DESIGN_CONFIG=./designs/sky130hd/uart_physical/config.mk \
    WORK_HOME="$WEEK3/orfs_work" \
    FLOW_VARIANT="$RUN" \
    SDC_FILE="$SDC" \
    CORE_UTILIZATION="$UTIL" \
    all 2>&1 | tee "$LOG"

rc=${PIPESTATUS[0]}
end=$(date '+%Y-%m-%d %H:%M:%S %Z')

echo "$RUN,$PERIOD,$UTIL,$rc,$start,$end" >> "$CSV"

echo "$RUN finished with exit code $rc"
echo "Execution record: $CSV"

exit "$rc"
