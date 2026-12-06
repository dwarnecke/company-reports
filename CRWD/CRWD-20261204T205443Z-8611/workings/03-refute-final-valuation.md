# Refute final valuation

December 4, 2026. USD per legacy diluted CRWD Class A share. `03-refute-recompute.ps1 -Stage 3 -Export` regenerates corrected cash-flow schedules. `03-refute-check.ps1` reconstructs the rounded weighted result, changed-period schedule and JSON. Stage 0 regenerates model values; stages 1, 2, and 3 successively apply F1, F2, and F3. Figures exclude all outside valuations and consensus.

| Finding | Change | Incremental weighted effect per share |
|---|---|---:|
| F1 | Constrain federal carryforward utilization to residual federal tax | -$0.000869132 |
| F2 | Track prepayments and refinancing by vintage and use 366 days in P2 | -$0.000094603 |
| F3 | Also deduct the statutory Form 3800 floor from eligible federal tax before credits | -$0.001166290 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.45 | 74.81 |
| B | Federated Platforms | 0.25 | 43.29 |
| C | Postmerger Displacement | 0.05 | 11.16 |
| D | Independent Expansion | 0.20 | 35.47 |
| E | Standalone Displacement | 0.04 | 9.60 |
| F | Financial Restructuring | 0.01 | 0.00 |

Weighted $52.52 per share, derived from printed values $52.523000 before rounding, and from full-precision cash flows $52.521259162. F unfloored is -$1.21835073.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 92.06 | 62.39 | 71.71 | 61.48 |
| B | 53.07 | 36.29 | 41.03 | 30.77 |
| C | 12.55 | 10.11 | 9.94 | 4.35 |
| D | 43.05 | 30.01 | 33.93 | 28.22 |
| E | 10.82 | 8.67 | 8.55 | 3.41 |

Later calculations should use the stage-3 audit schedules, not the 02-model base results. The independent claims record was frozen before external valuation research. The explicit statutory credit minimum was confirmed as part of the final arithmetic recheck using IRS Form 3800 Part II, lines 11–17 (https://www.irs.gov/pub/irs-pdf/f3800.pdf).
