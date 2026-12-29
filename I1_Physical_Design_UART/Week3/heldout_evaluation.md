# Week 3 — Held-Out Experiment Evaluation

## Experiment
- Run ID: W3_HOLDOUT
- Prediction timestamp: 2026-12-29 08:12:03 UTC
- Execution: 2026-12-29 08:19:10–08:22:24 UTC
- Clock period: 3.1 ns
- Core utilization: 50%
- Platform: SKY130HD
- Flow exit code: 0

## Prediction versus actual result

| No. | Pre-registered prediction | Measured result | Verdict |
|---|---|---|---|
| 1 | Setup timing passes | Setup slack +0.248053 ns; TNS 0; violations 0 | PASS |
| 2 | Hold timing passes | Hold slack +0.455976 ns; TNS 0; violations 0 | PASS |
| 3 | Area between 5,500 and 6,000 um^2 | 5,685.45 um^2 | PASS |
| 4 | Final detailed-route DRC errors = 0 | 0 | PASS |
| 5 | Final GDS generated | 6_final.gds exists; 1,089,366 bytes | PASS |

## Routing observations
Detailed-route DRC errors by iteration:
- Iteration 0: 201
- Iteration 1: 95
- Iteration 2: 99
- Iteration 3: 2
- Iteration 4: 0

Final flow error count: 0.

KLayout reported that all LEF cells have matching GDS/OAS cells and that there are no orphan cells.

## Conclusion
All five pre-registered held-out predictions passed for this configuration.
This is evidence that the predictions generalized to this untested
period/utilization combination. It does not establish the absolute
minimum achievable clock period or constitute foundry signoff.

The original heldout_prediction.md is retained unchanged.
