# UART Physical Design - Week 2 Post-Sweep Analysis

## 1. Experiment Overview

A 12-run physical-design sweep was performed using the OpenROAD-flow-scripts (ORFS) flow and the sky130hd platform.

The sweep used four clock periods:
- 10 ns
- 20 ns
- 30 ns
- 40 ns

Each clock period was tested at three target core utilization settings:
- 30%
- 40%
- 50%

All 12 configurations completed successfully.

## 2. Timing Results

All 12 configurations reported:
- Total Negative Slack (TNS): 0.00
- Worst Negative Slack (WNS): 0.00
- Setup violation count: 0

The reported worst slack increased as the target clock period increased:
- 10 ns runs: approximately 5.59 to 5.60 ns
- 20 ns runs: approximately 13.60 to 13.65 ns
- 30 ns runs: approximately 21.58 to 21.59 ns
- 40 ns runs: approximately 29.60 to 29.63 ns

The reported minimum period ranged from 3.13 ns to 3.22 ns, while reported Fmax ranged from 311.03 MHz to 319.14 MHz.

## 3. Area Results

The reported cell area ranged from 5,458 um^2 to 5,669 um^2.

- Minimum cell area: R09, 5,458 um^2.
- Maximum cell area: R01, 5,669 um^2.

The final reported utilization values were approximately 37%, 48-49%, and 59% for the 30%, 40%, and 50% target settings, respectively. Both target and reported utilization are retained in the results CSV.

## 4. Routing Results

Global-route wirelength ranged from 19,382 um to 20,769 um.

The final detailed-routing log reported zero violations for all 12 configurations.

These are detailed-routing log results and should not be interpreted as an independent foundry signoff DRC result.

## 5. Comparison with Pre-Run Predictions

### Prediction 1: Longer clock periods would improve setup slack

Supported by the results. The reported worst slack increased as the target clock period increased from 10 ns to 40 ns.

### Prediction 2: Higher utilization could increase congestion

The results show that global-route wirelength varied across utilization settings, but did not increase consistently with utilization. Wirelength alone is not sufficient to establish congestion. A separate congestion metric would be needed for a definitive conclusion.

### Prediction 3: Shorter clock periods could increase dynamic power

Not evaluated conclusively. An activity-based power comparison was not available for all configurations. No power trend is claimed.

### Prediction 4: The 20 ns, 40% utilization configuration could provide a balanced result

R05 completed successfully with:
- Cell area: 5,545 um^2
- Final reported utilization: 48%
- Worst slack: 13.65 ns
- Fmax: 315.86 MHz
- Global-route wirelength: 19,844 um
- Final detailed-routing violations: 0

R05 is a reasonable balanced candidate among the tested configurations, although the preferred configuration ultimately depends on the design's timing and area requirements.

## 6. Conclusion

The UART physical-design sweep successfully completed all 12 configurations.

All configurations generated final GDS files, final timing reports, and detailed-routing logs. All reported zero setup violations and zero final detailed-routing violations.

The experiment demonstrates how clock period and target utilization affect physical-design metrics such as timing slack, cell area, and routing wirelength.

The consolidated measurements are available in results_summary.csv.

## 7. Prediction Evaluation Summary

| Prediction | Expected Result | Experimental Result | Evaluation |
|---|---|---|---|
| P1 | Longer clock periods improve timing slack | Slack increased from approximately 5.6 ns to 29.6 ns | Supported |
| P2 | Higher utilization may increase congestion | Wirelength varied without a consistent trend; zero detailed-routing violations | Partially evaluated |
| P3 | Shorter clock periods may increase dynamic power | Comparable activity-based power measurements unavailable | Inconclusive |
| P4 | Moderate utilization and relaxed timing provide a balanced result | R05 (20 ns, 40%) provides a reasonable balance | Reasonable candidate |

## 8. Experimental Limitations

1. Power measurements were not available for all configurations.
2. Global-route wirelength alone cannot establish routing congestion.
3. Detailed-routing violation counts do not replace independent foundry signoff DRC.
4. The results represent the tested Sky130HD UART implementation and should not be generalized to all designs.

