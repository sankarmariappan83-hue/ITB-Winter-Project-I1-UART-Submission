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
unset PYTHONHOME PYTHONPATH

runs=(
"W3_R07 3.2 35"
"W3_R08 3.2 45"
"W3_R09 3.2 55"
"W3_R10 3.4 35"
"W3_R11 3.4 45"
"W3_R12 3.4 55"
)

cd "$FLOW" || exit 1

for item in "${runs[@]}"; do
    read -r run period util <<< "$item"

    if grep -q "^${run}," "$CSV"; then
        echo "Skipping already recorded run: $run"
        continue
    fi

    SDC="$WEEK3/scripts/constraint_${run}.sdc"
    LOG="$WEEK3/logs/${run}_make.log"

    sed -E "s/^set clk_period .*/set clk_period ${period}/" \
        "$BASE_SDC" > "$SDC"

    echo "Starting $run: ${period} ns, ${util}% utilization"
    echo "===== RESUME $(date) =====" >> "$LOG"

    start=$(date '+%Y-%m-%d %H:%M:%S %Z')

    make \
        DESIGN_CONFIG=./designs/sky130hd/uart_physical/config.mk \
        WORK_HOME="$WEEK3/orfs_work" \
        FLOW_VARIANT="$run" \
        SDC_FILE="$SDC" \
        CORE_UTILIZATION="$util" \
        all 2>&1 | tee -a "$LOG"

    rc=${PIPESTATUS[0]}
    end=$(date '+%Y-%m-%d %H:%M:%S %Z')

    echo "$run,$period,$util,$rc,$start,$end" >> "$CSV"
    echo "$run completed with exit code $rc"

    if [[ "$rc" -ne 0 ]]; then
        echo "ERROR: Stopping after failed run $run."
        exit "$rc"
    fi
done

echo "Remaining Week 3 runs processed."
