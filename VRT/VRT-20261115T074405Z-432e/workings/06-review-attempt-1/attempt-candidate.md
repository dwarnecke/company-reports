# VRT — Final Review

No errors require correction. All six outcomes were independently rebuilt from the saved drivers because Refute’s R1 and R2 changes affected every valuation. Compare applied no changes.

The final probability-weighted value remains **$109.28 per share**.

## Applied-change verification

### R1 — gross debt principal

Vertiv’s September 30, 2026 Form 10-Q lists principal of:

`850.0 + 600.0 + 500.0 + 500.0 + 500.0 + 5.2 = $2,955.2 million`

and separately deducts $26.7 million of unamortized discount and issuance costs to reach the $2,928.5 million carrying amount. `[S]` The correction therefore remains supported. [Vertiv Form 10-Q, Note 6, lines 611–628](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), re-opened November 15, 2026 at approximately 03:04 CST.

This produces:

`L = 2,955.2 / (5,502.0 + 2,955.2 − 1,511.7) = 42.548413%`.

### R2 — pre-valuation cash generation

Vertiv’s Q3 release reports FY2026 adjusted-FCF guidance of $2,600–$2,800 million and 9M2026 adjusted FCF of $2,230.3 million. The latter is operating cash flow less physical capex and capitalized software. `[S]` [Vertiv, *Third Quarter 2026 Results*, guidance table and adjusted-FCF reconciliation](https://investors.vertiv.com/news/news-details/2026/Vertiv-Reports-Strong-Third-Quarter-2026-with-Net-Sales-Growth-of-61-Organic-Orders-Growth-over-100-and-Diluted-EPS-Growth-of-91-Adjusted-Diluted-EPS-Growth-of-78-Raises-Full-Year-2026-Guidance-Across-All-Key-Metrics/), lines 224–233 and 1344–1364, re-opened November 15, 2026 at approximately 03:04 CST.

The applied estimate reproduces:

`(($2,600 + $2,800) / 2 − $2,230.3) × 46/92 = $234.85 million`

or **$0.597968 per share**. `[D/J]` Corrected excess assets remain **$1,746.55 million**. The even-within-quarter allocation remains explicitly a judgment rather than reported November 15 cash.

## Sequential effects

| Outcome | Before R1 | After R1 | R1 effect | After R2/final | R2 effect |
|---|---:|---:|---:|---:|---:|
| O1 | $154.489499 | $154.551798 | +$0.062299 | $155.149766 | +$0.597968 |
| O2 | $105.936068 | $105.964734 | +$0.028666 | $106.562702 | +$0.597968 |
| O3 | $91.413085 | $91.446897 | +$0.033812 | $92.044865 | +$0.597968 |
| O4 | $60.994145 | $60.995321 | +$0.001176 | $61.593289 | +$0.597968 |
| O5 | $51.479026 | $51.471083 | −$0.007942 | $52.069051 | +$0.597968 |
| O6 | $41.359095 | $41.356780 | −$0.002315 | $41.954748 | +$0.597968 |
| **Weighted** | **$108.652709** | **$108.686113** | **+$0.033404** | **$109.284081** | **+$0.597968** |

## Schedule recomputation

Every schedule used:

- `r = 9.56%`
- 392.746774 million diluted shares
- 23.5% tax rate
- $2,955.2 million opening gross debt
- $6,945.5 million opening operating invested capital
- 42.548413% lender share
- $1,746.55 million corrected excess assets
- Period 1 beginning November 16, 2026
- Repeated-decimal period-10 discount factor of 2.49184048
- `TV = period-11 owner cash / (r − g)`

Owner cash was independently recalculated as net income attributable to common plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing.

All amounts below except per-share values are USD millions.

| Outcome | Period-1 revenue | Period-10 owner cash | Period-11 owner cash | Terminal value | PV explicit cash | PV terminal | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 17,570.938 | 5,004.595 | 5,154.496 | 85,057.691 | 25,053.535 | 34,134.485 | 60,934.570 | $155.149766 |
| O2 | 16,802.716 | 3,368.617 | 3,452.989 | 52,637.027 | 18,981.853 | 21,123.755 | 41,852.158 | $106.562702 |
| O3 | 13,985.903 | 3,191.282 | 3,267.780 | 49,813.724 | 14,413.038 | 19,990.736 | 36,150.324 | $92.044865 |
| O4 | 16,034.495 | 1,881.599 | 1,919.653 | 27,190.557 | 11,532.179 | 10,911.837 | 24,190.566 | $61.593289 |
| O5 | 15,650.384 | 1,798.483 | 1,826.820 | 24,164.281 | 9,006.039 | 9,697.363 | 20,449.952 | $52.069051 |
| O6 | 13,089.644 | 1,714.312 | 1,742.188 | 23,044.816 | 5,482.932 | 9,248.110 | 16,477.592 | $41.954748 |

The owner-cash identity, invested-capital roll and debt roll have zero residual in every period. No equity floor binds.

## Final consistency checks

- Probability sum: **1.000000000**.
- Every outcome has an ID, name, probability and per-share value.
- R1 and R2 appear in Refute’s change log with unchanged probabilities and sequential before/after values.
- Compare applied no discrepancy and made no outcome-table change.
- Weighted value from unrounded outcome values: **$109.28408059**.
- Weighted value from the displayed two-decimal values:

  `31%×155.15 + 38%×106.56 + 11%×92.04 + 8%×61.59 + 6%×52.07 + 6%×41.95 = $109.2821`, or **$109.28**.

- The final JSON parses successfully, contains six objects, has exactly `name`, `probability`, and `fair_value`, sums to 1.000000000, and matches the table.
- Reproducible review: [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/VRT/VRT-20261115T074405Z-432e/workings/06-review-final.ps1), SHA-256 `68BBB4DDF0C68A1AAE020C365E80422C96D1A7AED33129A19BE1034460C23711`.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Systems leader | 31% | $155.15 |
| O2 | Competitive parity | 38% | $106.56 |
| O3 | Power bottleneck | 11% | $92.04 |
| O4 | Buyer control | 8% | $61.59 |
| O5 | Demand reset | 6% | $52.07 |
| O6 | Execution fracture | 6% | $41.95 |

**Weighted fair value: $109.28 per share**

**Ledger:** No rows. The review found no calculation, transcription or formula error to fix and no new larger unsupported problem.

```json
[
  {"name": "Systems leader", "probability": 0.31, "fair_value": 155.15},
  {"name": "Competitive parity", "probability": 0.38, "fair_value": 106.56},
  {"name": "Power bottleneck", "probability": 0.11, "fair_value": 92.04},
  {"name": "Buyer control", "probability": 0.08, "fair_value": 61.59},
  {"name": "Demand reset", "probability": 0.06, "fair_value": 52.07},
  {"name": "Execution fracture", "probability": 0.06, "fair_value": 41.95}
]
```