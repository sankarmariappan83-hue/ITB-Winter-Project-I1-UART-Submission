#!/bin/bash

set -u
set -o pipefail

ROOT="$HOME/IITB_Winter_Project_I1/GitHub_Submission/I1_Physical_Design_UART"
WEEK3="$ROOT/Week3"
FLOW="$HOME/VLSI_Projects/OpenROAD-flow-scripts/flow"
BASE_SDC="$ROOT/Week2/scripts/constraint_R01.sdc"
CSV="$WEEK3/sweep_execution.csv"

export PATH=/usr/bin:/bin
export YOSYS_EXE="$HOME/tools/oss-cad-suite/bin/yosys"
export OPENROAD_EXE="$HOME/Crucible/tools/openroad/26Q3-771-g7cfb2105c9/tool_bin/openroad"
export CRUCIBLE_ENV=uart-pd
export SETUP_REPAIR_PHASES=LEGACY
export SWAP_ARITH_OPERATORS=0
unset PYTHONHOME
unset PYTHONPATH

runs=(
"W3_R01 2.8 35"
"W3_R02 2.8 45"
"W3_R03 2.8 55"
"W3_R04 3.0 35"
"W3_R05 3.0 45"
"W3_R06 3.0 55"
"W3_R07 3.2 35"
"W3_R08 3.2 45"
"W3_R09 3.2 55"
"W3_R10 3.4 35"
"W3_R11 3.4 45"
"W3_R12 3.4 55"
)

if [[ "${CONFIRM_WEEK3_RUN:-NO}" != "YES" ]]; then
    echo "Safety check: no experiments started."
    echo "After reviewing the script, run with:"
    echo "CONFIRM_WEEK3_RUN=YES ./scripts/run_week3_sweep.sh"
    exit 0
fi

if [[ -e "$CSV" ]]; then
    echo "ERROR: $CSV already exists. Refusing to overwrite."
    exit 1
fi

if [[ ! -f "$BASE_SDC" ]]; then
    echo "ERROR: Base SDC not found: $BASE_SDC"
    exit 1
fi

cd "$FLOW" || exit 1

echo "Run,Period_ns,Utilization_percent,Exit_code,Start,End" > "$CSV"

for item in "${runs[@]}"; do
    read -r run period util <<< "$item"

    SDC="$WEEK3/scripts/constraint_${run}.sdc"
    LOG="$WEEK3/logs/${run}_make.log"

    sed -E "s/^set clk_period .*/set clk_period ${period}/" \
        "$BASE_SDC" > "$SDC"

    echo "Starting $run: ${period} ns, ${util}% utilization"
    start=$(date '+%Y-%m-%d %H:%M:%S %Z')

    make \
        DESIGN_CONFIG=./designs/sky130hd/uart_physical/config.mk \
        WORK_HOME="$WEEK3/orfs_work" \
        FLOW_VARIANT="$run" \
        SDC_FILE="$SDC" \
        CORE_UTILIZATION="$util" \
        all 2>&1 | tee "$LOG"

    rc=${PIPESTATUS[0]}
    end=$(date '+%Y-%m-%d %H:%M:%S %Z')

    echo "$run,$period,$util,$rc,$start,$end" >> "$CSV"
    echo "$run finished with exit code $rc"
done

echo "Week 3 sweep finished."
echo "Execution record: $CSV"
