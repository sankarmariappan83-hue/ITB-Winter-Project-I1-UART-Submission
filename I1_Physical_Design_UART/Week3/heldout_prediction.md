# Week 3 — Held-Out Experiment Prediction

**Prediction timestamp:** 2026-12-29 08:12:03 UTC

## Experiment configuration

- Run ID: W3_HOLDOUT
- Clock period: 3.1 ns
- Core utilization: 50%
- Platform: SKY130HD
- Design: UART

## Predictions (recorded before execution)

1. **Setup timing:** PASS. I predict positive setup slack, zero setup TNS, and zero setup violations.
2. **Hold timing:** PASS. I predict positive hold slack, zero hold TNS, and zero hold violations.
3. **Area:** I predict final standard-cell area between 5,500 and 6,000 um^2.
4. **Detailed routing:** I predict zero final detailed-route DRC errors after routing repair.
5. **Layout:** I predict successful generation of the final GDS file.

## Purpose

This is a held-out experiment at a clock period and utilization combination
not included in the original Week 3 12-run sweep or the 45% utilization
period-refinement experiments.

The predictions above are recorded before running W3_HOLDOUT.
Actual results will be compared against these predictions without
modifying this file.
