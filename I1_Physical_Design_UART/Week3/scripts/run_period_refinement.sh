#!/bin/bash

set -u
set -o pipefail

ROOT="$HOME/IITB_Winter_Project_I1/GitHub_Submission/I1_Physical_Design_UART"
WEEK3="$ROOT/Week3"
FLOW="$HOME/VLSI_Projects/OpenROAD-flow-scripts/flow"
BASE_SDC="$ROOT/Week2/scripts/constraint_R01.sdc"
CSV="$WEEK3/refinement_execution.csv"

export PATH=/usr/bin:/bin
export YOSYS_EXE="$HOME/tools/oss-cad-suite/bin/yosys"
export OPENROAD_EXE="$HOME/Crucible/tools/openroad/26Q3-771-g7cfb2105c9/tool_bin/openroad"
export CRUCIBLE_ENV=uart-pd
export SETUP_REPAIR_PHASES=LEGACY
export SWAP_ARITH_OPERATORS=0
unset PYTHONHOME
unset PYTHONPATH

runs=(
"W3_REF01 2.4"
"W3_REF02 2.5"
"W3_REF03 2.6"
"W3_REF04 2.7"
)

if [[ "${CONFIRM_REFINEMENT:-NO}" != "YES" ]]; then
    echo "Safety check: no experiments started."
    echo "Review this script, then run with:"
    echo "CONFIRM_REFINEMENT=YES ./scripts/run_period_refinement.sh"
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

mkdir -p "$WEEK3/logs" "$WEEK3/reports" "$WEEK3/results"
cd "$FLOW" || exit 1

echo "Run,Period_ns,Utilization_percent,Exit_code,Start,End" > "$CSV"

for item in "${runs[@]}"; do
    read -r run period <<< "$item"

    SDC="$WEEK3/scripts/constraint_${run}.sdc"
    LOG="$WEEK3/logs/${run}_make.log"

    if [[ -d "$WEEK3/orfs_work/logs/sky130hd/uart/$run" ]]; then
        echo "ERROR: Existing run directory for $run. Stopping."
        exit 1
    fi

    sed -E "s/^set clk_period .*/set clk_period ${period}/" \
        "$BASE_SDC" > "$SDC"

    echo "Starting $run: ${period} ns, 45% utilization"
    start=$(date '+%Y-%m-%d %H:%M:%S %Z')

    make \
        DESIGN_CONFIG=./designs/sky130hd/uart_physical/config.mk \
        WORK_HOME="$WEEK3/orfs_work" \
        FLOW_VARIANT="$run" \
        SDC_FILE="$SDC" \
        CORE_UTILIZATION=45 \
        all 2>&1 | tee "$LOG"

    rc=${PIPESTATUS[0]}
    end=$(date '+%Y-%m-%d %H:%M:%S %Z')

    echo "$run,$period,45,$rc,$start,$end" >> "$CSV"
    echo "$run finished with exit code $rc"
done

echo "Refinement experiments completed."
echo "Execution record: $CSV"
