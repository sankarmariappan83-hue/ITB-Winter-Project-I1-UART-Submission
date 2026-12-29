# Week 3 — Post-Sweep Analysis

## Experiment coverage

| Experiment group | Runs | Period range | Utilization range |
|---|---:|---:|---:|
| Main sweep | 12 | 2.80–3.40 ns | 35–55% |
| Refinement | 6 | 2.20–2.70 ns | 45–45% |
| Held-out | 1 | 3.10–3.10 ns | 50–50% |

## Overall results

- Total completed runs: 19.
- All runs have positive setup and hold slack.
- Setup and hold TNS are zero in every run.
- Setup and hold violation counts are zero in every run.
- Final detailed-route DRC error count is zero in every run.
- Final GDS exists for every run.
- Standard-cell area range: 5572.84–6625.10 um^2.

## Main sweep observations

The 12-run main sweep explored four clock periods (2.8, 3.0, 3.2, and 3.4 ns) at 35%, 45%, and 55% core utilization. All runs completed with positive setup and hold slack and zero final detailed-route DRC errors.

## Period refinement observations

Six refinement runs at 45% utilization tested 2.4, 2.5, 2.6, 2.7, 2.3, and 2.2 ns. The smallest tested passing point was 2.2 ns (W3_REF06), with setup slack +0.0210092 ns and area 6625.10 um^2. This is the smallest tested passing point, not a proven absolute timing limit.

## Held-out experiment

W3_HOLDOUT at 3.1 ns and 50% utilization passed all five pre-registered predictions. Its area was 5685.45 um^2, setup slack +0.248053 ns, hold slack +0.455976 ns, and final detailed-route DRC errors zero. See heldout_evaluation.md.

## Physical-design interpretation

The area results vary with clock constraints and utilization; tighter timing targets can require additional implementation resources. The 2.2 ns refinement point has the largest area in this dataset. The critical reg-to-reg setup path identified at W3_REF06 is in the UART receiver, from prescale_reg[17] to data_reg[7]; see critical_path_analysis.md.

The detailed-route DRC count is the ORFS routing-stage result after iterative repair. It should not be represented as independent foundry DRC/LVS signoff. Positive hold slack alone does not establish that hold-specific buffers were inserted.

## Reproducibility

- `results_summary.csv`: consolidated metrics for all 19 runs.
- `sweep_execution.csv`: main sweep execution record.
- `refinement_execution.csv`, `refinement_2p2_execution.csv`, and `refinement_2p3_execution.csv`: refinement execution records.
- `heldout_execution.csv`: held-out execution record.
- `scripts/`: sweep and refinement scripts and run-specific SDC files.
- `logs/`: ORFS make logs for the recorded runs.

The bulky generated `orfs_work/` directory is intentionally excluded from Git; final run metrics and execution logs are retained separately.
