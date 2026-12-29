# Week 3 — Prediction Scorecard

This scorecard compares the original predictions with measured Week 3
results. The original predictions file is retained unchanged.

| Prediction | Original prediction | Observation | Assessment |
|---|---|---|---|
| P1: Minimum passing period at 45% utilization | 3.20 ns | Smallest tested passing point was 2.20 ns (W3_REF06) | NOT ACCURATE |
| P2: Area behavior | Area would not be monotonic with period and would remain approximately within 2% of 5,550 um^2 | Main sweep area ranged from 5,572.84 to 5,849.36 um^2; refinement area ranged from 5,785.55 to 6,625.10 um^2 | PARTIALLY SUPPORTED: main-sweep area varied, but the approximate area band was exceeded, especially at tight periods |
| P3: Worst setup path | UART TX prescale input to uart_tx_inst.prescale_reg[11] | Worst reg-to-reg setup path was uart_rx_inst.prescale_reg[17] to uart_rx_inst.data_reg[7] | NOT ACCURATE |
| P4: Hold repair | Hold repair would add delay cells/buffers | CTS and global-route logs reported no hold violations; available aggregate timing-repair buffer count does not identify hold-specific insertion | NOT DEMONSTRATED |

## P1 interpretation
The 2.20 ns result is the smallest tested passing period at 45%
utilization, not proof of the absolute timing limit. W3_REF06 had
positive setup slack (+0.0210092 ns), zero setup TNS, and zero setup
violations.

## P2 interpretation
The main sweep and refinement data show that physical implementation
area depends on the selected constraints and implementation outcome.
The tightest tested refinement point, 2.20 ns, had an area of
6,625.10 um^2. The original approximate area prediction was therefore
not consistently accurate.

## P3 interpretation
The actual worst reg-to-reg setup path in W3_REF06 starts at
uart_rx_inst.prescale_reg[17] and ends at
uart_rx_inst.data_reg[7]. The original TX-path prediction was wrong.

## P4 interpretation
Positive hold slack demonstrates that reported hold timing is met;
it does not prove that hold buffers were inserted. The logs report
"No hold violations found" at CTS and global-route stages. Therefore,
the prediction of hold-specific buffer insertion cannot be confirmed.

## Held-out validation
The separate W3_HOLDOUT experiment passed all five pre-registered
predictions. See heldout_evaluation.md for its configuration and
measured results.
