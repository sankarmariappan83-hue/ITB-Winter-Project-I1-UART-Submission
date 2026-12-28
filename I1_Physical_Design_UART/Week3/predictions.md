# Week 3 — Pre-Experiment Predictions

**Prediction timestamp:** 2026-12-28 14:50:09 UTC
**Design:** UART
**Platform:** SKY130HD

These predictions are recorded before the Week 3 experiments.

## P1 — Minimum Passing Clock Period at 45% Utilization

**Prediction:** 3.20 ns.

**Accuracy target:** The measured minimum passing period should be within 10% of this prediction.

**Basis:** Week 2 final STA reports estimated minimum periods of 3.13 ns (R02) and 3.17 ns (R05). The 45% utilization point has not yet been measured.

## P2 — Cell Area Versus Clock Period

**Prediction:** Cell area will not change monotonically with clock period. At 45% utilization, I predict the area will remain within approximately 2% of 5,550 um^2 across the tested period range.

**Basis:** Week 2 results show relatively small area variation across the tested clock periods.

## P3 — Worst Setup-Path Module

**Prediction:** UART TX will contain the worst setup path.

**Expected path:** prescale input to a prescale register inside uart_tx_inst.

**Basis:** Week 2 R02 and R05 final timing reports identify paths from prescale[0] to uart_tx_inst.prescale_reg[11].

## P4 — Hold-Fixing Cell Insertion

**Prediction:** Yes. I predict that hold repair will insert additional delay cells/buffers at the tightest tested clock period.

**Verification required:** Compare cell counts before and after hold repair and inspect the hold-repair logs. A positive hold slack alone does not prove that cells were inserted.

---

## Baseline Evidence

- R02: 10 ns, 40% target utilization; final worst setup slack = +5.59 ns.
- R02: reported minimum period = 3.13 ns.
- R02: reported internal hold slack = +0.45 ns.
- R05: 20 ns, 40% target utilization; final worst setup slack = +13.65 ns.
- R05: reported minimum period = 3.17 ns.
- R05: reported internal hold slack = +0.45 ns.
- R02/R05 worst setup path module: uart_tx_inst.

**Note:** These are predictions, not measured Week 3 results. They must not be modified after the experiments to make them appear correct.
