# Independent replay and final checks

| ID | Original raw | Principal correction raw | Corrected raw | Corrected floored | Lower rate | Higher rate | No new borrowing | Hold pre-fade ratios |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | -7.762818 | -7.978749 | -7.995360 | 0.00 | 0.00 | 0.00 | 0.00 | 0.35 |
| B | 30.882716 | 30.711237 | 30.694626 | 30.69 | 44.25 | 21.39 | 0.00 | 0.00 |
| C | -22.331544 | -22.585863 | -22.500393 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| D | -8.527031 | -8.781631 | -8.798242 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| E | -4.0855 | -4.0855 | -4.1022 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |

F1 opening principal: B printed 30.88 to 30.71, weighted -0.034. F2 finite C NOL $0.047424 billion PV, weighted 0.000. F3 ATM fees B 30.71 to 30.69, weighted -0.004. The December 17 regulatory meeting was pending as of the valuation date. Duration is 10/20/10/10 years for A/B/C/D.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus | 5.263986 | -0.035210 | -0.075791 |
| 1 | Weighted model | 3.916763 | -0.037508 | -0.080739 |
| 1 | A | 4.226707 | -0.039666 | -0.085383 |
| 2 | Consensus | 10.247541 | 0.430681 | 0.927065 |
| 2 | Weighted model | 5.260558 | 0.083288 | 0.179281 |
| 2 | A | 5.730829 | 0.054636 | 0.117606 |

| Period | NI gap | Basis | Scale | Margin | Basis and margin combined |
|---|---:|---|---:|---|---:|
| 1 | 0.004456 | Not computable | -0.009734 | Not computable | 0.014191 |
| 2 | 0.376045 | Not computable | 0.043061 | Not computable | 0.332985 |

| ID | Name | Probability | Fair value |
|---|---|---:|---:|
| A | Competitive Buildout | 0.45 | 0.00 |
| B | Power Scarcity | 0.20 | 30.69 |
| C | In-House Inference | 0.15 | 0.00 |
| D | Campus Impairment | 0.15 | 0.00 |
| E | Creditor Restructuring | 0.05 | 0.00 |

Weighted from printed values 6.1380, rounded $6.14. Probabilities sum to 1.00. See the matched JSON and the separately generated changed annual schedules in this folder.
