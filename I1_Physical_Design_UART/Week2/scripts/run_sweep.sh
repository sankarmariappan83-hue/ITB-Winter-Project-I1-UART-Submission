#!/bin/bash

set -u
set -o pipefail

FLOW="$HOME/VLSI_Projects/OpenROAD-flow-scripts/flow"
WEEK2="$HOME/IITB_Winter_Project_I1/GitHub_Submission/I1_Physical_Design_UART/Week2"
BASE_SDC="$WEEK2/scripts/constraint_R01.sdc"
CSV="$WEEK2/sweep_execution.csv"

export PATH=/usr/bin:/bin
export YOSYS_EXE="$HOME/tools/oss-cad-suite/bin/yosys"
export OPENROAD_EXE="$HOME/Crucible/tools/openroad/26Q3-771-g7cfb2105c9/tool_bin/openroad"
export CRUCIBLE_ENV=uart-pd
export SETUP_REPAIR_PHASES=LEGACY
export SWAP_ARITH_OPERATORS=0
unset PYTHONHOME
unset PYTHONPATH

cd "$FLOW" || exit 1

if ! grep -q '^set clk_period' "$BASE_SDC"; then
    echo "ERROR: Clock-period setting not found in $BASE_SDC"
    exit 1
fi

echo "Run,Period_ns,Utilization_percent,Exit_code,Start,End" > "$CSV"

for period in 10 10 10 20 20 20 30 30 30 40 40 40
do
    :
done

runs=(
"R02 10 40"
"R03 10 50"
"R04 20 30"
"R05 20 40"
"R06 20 50"
"R07 30 30"
"R08 30 40"
"R09 30 50"
"R10 40 30"
"R11 40 40"
"R12 40 50"
)

for item in "${runs[@]}"; do
    read -r run period util <<< "$item"

    SDC="$WEEK2/scripts/constraint_${run}.sdc"
    LOG="$WEEK2/logs/${run}_make.log"

    sed -E "s/^set clk_period .*/set clk_period ${period}.0/" \
        "$BASE_SDC" > "$SDC"

    echo
    echo "======================================"
    echo "Starting $run: ${period} ns, ${util}% utilization"
    echo "======================================"

    start=$(date '+%Y-%m-%d %H:%M:%S')

    make \
        DESIGN_CONFIG=./designs/sky130hd/uart_physical/config.mk \
        WORK_HOME="$WEEK2/orfs_work" \
        FLOW_VARIANT="$run" \
        SDC_FILE="$SDC" \
        CORE_UTILIZATION="$util" \
        all 2>&1 | tee "$LOG"

    rc=${PIPESTATUS[0]}
    end=$(date '+%Y-%m-%d %H:%M:%S')

    echo "$run,$period,$util,$rc,$start,$end" >> "$CSV"

    if [ "$rc" -eq 0 ]; then
        echo "$run completed successfully."
    else
        echo "$run failed with exit code $rc. Continuing."
    fi
done

echo
echo "Sweep execution finished."
echo "Execution record: $CSV"
