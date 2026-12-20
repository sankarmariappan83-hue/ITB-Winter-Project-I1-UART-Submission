# Week 2 – UART Physical Design Predictions

**Prediction commit timestamp:** 2026-12-20 18:37:06 IST
**Original Git commit:** 0dae656

**Project:** Physical Design of UART  
**Track:** I-1  
**Platform:** Sky130HD  
**Design:** UART  
**Experiment:** Clock Period and Core Utilization Sweep

## P1 – Clock Period vs Timing Performance

**Hypothesis:**

Increasing the clock period will generally improve timing slack.

**Technical Reasoning:**

A larger clock period provides more time for signals to propagate through combinational logic between sequential elements. This reduces timing pressure and can help eliminate setup timing violations.

**Expected Result:**

The 40 ns clock configurations are expected to demonstrate better setup timing slack compared with the 10 ns configurations.

## P2 – Core Utilization vs Area and Congestion

**Hypothesis:**

Increasing core utilization may increase placement density and routing congestion.

**Technical Reasoning:**

Higher core utilization packs standard cells more closely together. This reduces available placement space and can make routing more difficult.

**Expected Result:**

The 50% utilization configurations may experience more congestion compared with the 30% utilization configurations.

## P3 – Clock Period and Core Utilization vs Power

**Hypothesis:**

Clock period and core utilization can influence estimated power consumption.

**Technical Reasoning:**

Dynamic power depends on switching activity, capacitance, supply voltage and operating frequency. Physical implementation can also influence parasitic capacitance.

**Expected Result:**

Shorter clock periods may result in higher dynamic power due to increased operating frequency, assuming comparable switching activity and other conditions.

## P4 – Best Overall Physical Design Configuration

**Hypothesis:**

A moderate core utilization combined with a relaxed clock period may provide a good balance between timing, area, routing and power.

**Technical Reasoning:**

Moderate utilization provides placement flexibility, while a relaxed clock period reduces timing constraints.

**Expected Result:**

The 20 ns or 30 ns configurations with 40% core utilization may provide a reasonable overall physical-design balance.

## Post-Sweep Prediction Analysis

| Prediction | Actual Observation | Result |
|---|---|---|
| P1 | Reported worst slack increased from approximately 5.6 ns at 10 ns to 29.6 ns at 40 ns. | Supported |
| P2 | Global-route wirelength varied across utilization settings without a consistent increasing trend. | Partially evaluated |
| P3 | Comparable activity-based power measurements were unavailable, so no power trend could be confirmed. | Inconclusive |
| P4 | R05 (20 ns, 40% utilization) provided a reasonable balance of timing, area and routing metrics. | Reasonable candidate |

## Conclusion

The four pre-run predictions were compared against the results of all 12 physical-design configurations. P1 was supported, P2 was only partially evaluated, P3 remained inconclusive due to unavailable power measurements, and P4 identified R05 as a reasonable balanced candidate. Detailed observations and experimental limitations are documented in post_sweep_analysis.md.
