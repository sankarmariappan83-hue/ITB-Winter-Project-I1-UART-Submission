# Week 2 – UART Physical Design Predictions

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

This section will be completed after executing all 12 physical-design runs.

| Prediction | Actual Observation | Result |
|---|---|---|
| P1 | To be measured | Pending |
| P2 | To be measured | Pending |
| P3 | To be measured | Pending |
| P4 | To be measured | Pending |

## Conclusion

The predictions will be compared against the measured physical-design results from all 12 configurations. Any differences between predicted and actual results will be explained using timing, area, power and routing reports.
