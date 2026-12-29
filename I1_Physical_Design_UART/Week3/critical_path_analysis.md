# Week 3 — Critical Setup Path Analysis

## Analysis point
- Run: W3_REF06
- Clock period: 2.20 ns
- Core utilization: 45%
- Setup WNS: +0.0210092 ns
- Setup TNS: 0
- Setup violations: 0

## Worst reg-to-reg setup path
- Startpoint: uart_rx_inst.prescale_reg[17]
- Endpoint: uart_rx_inst.data_reg[7]
- Path group: core_clock
- Path type: max (setup)
- Data arrival time: approximately 2.26 ns
- Data required time: approximately 2.28 ns
- Slack: approximately +0.02 ns (rounded in the text report)

The path traverses combinational logic including NOR4, BUF4, AND4,
NAND3, OR4B, A21OI, and BUF12 cells before reaching the data register
enable logic.

## Interpretation
The critical reg-to-reg setup path is in the UART receiver, from the
prescale register to the data register. This differs from the original
prediction that identified a UART transmitter path.

The report also contains an output path from uart_rx_inst.busy_reg
to rx_busy, but that is not the worst reg-to-reg setup path discussed
above.

## Reproducibility
The detailed timing report is:
orfs_work/reports/sky130hd/uart/W3_REF06/6_finish.rpt

The report can be inspected for the max path and the reg-to-reg
checks. The JSON summary is:
orfs_work/logs/sky130hd/uart/W3_REF06/6_report.json
