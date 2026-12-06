# Berkshire Hathaway Inc. · BRK-B · Review

**The weighted fair value is $310.79 per NYSE Class B share as of November 30, 2026.** The prior stages displayed $310.78 by rounding the weighted sum of unrounded model values, **$310.784290139**. Multiplying the probabilities by the outcome values as printed gives **$310.785300000**, which rounds to **$310.79**. This is a reporting correction. Every outcome value, probability and cash-flow schedule is unchanged.

## Review checks

The independent PowerShell rebuild started from the operating drivers and reapplied R1–R4 in sequence. All nine values reproduced. The rebuild verified **1,440 annual schedule entries**, all **32** refute change-log entries and all **36** sensitivity values. The going-concern schedules balance, cash is discounted at annual period ends, and P11 net investment uses `(g / R) × P11 NOPAT`. Parent Financial Distress reproduces an unfloored **−$7.527316 per share** and a **$0.00** common recovery. The probabilities total exactly **1.00**, meet the weigh-stage increments, and match the parsed JSON. [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261130T210923Z-4837/workings/06-review-recompute.ps1)

I reopened the recorded sources on November 30, 2026. The **9.34%** discount rate reproduces from the **4.93%** Treasury 10-year par yield and the **4.41%** adjusted-payout implied equity premium. The September 10-Q cover and conversion terms reproduce **2,124,519,594 Class B-equivalent shares**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, NYU Stern, November 1 equity risk premium entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Berkshire Hathaway, September 2026 Form 10-Q, cover and Note 18](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf)

- **R1 and R2.** The filing supports **$4.7 billion** of combined remaining-2026 BNSF and BHE capex. The other Q4 amounts and the **0.05%** SBC rate are model inputs. Using the stated Q4 investment basis across the valuation cutoff and applying the existing SBC formula to the opening stub reproduce weighted effects of **−$0.0066** and **−$0.0123** per share. [Berkshire Hathaway, September 2026 Form 10-Q, pp. 4, 7 and 49](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [Stage 03 valuation formulas](C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261130T210923Z-4837/workings/03-model-valuation.ps1)
- **R3.** The filed Occidental and Berkadia distributions reproduce **$0.337333 billion** of annualized cash receipts and **$0.612667 billion** of modeled retained affiliate earnings in P1. Their treatment in owner cash flow reproduces the **−$1.5292** weighted effect. [Berkshire Hathaway, September 2026 Form 10-Q, Note 5, p. 11](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf#page=12)
- **R4.** The issuance, two identified refinancing uses and filed expenses reproduce the **$0.682224 billion** increase in opening debt and the **$0.144088 billion** January reserve, using the Bank of Japan midpoint of **¥159.625 per USD**. The corrected opening excess assets reproduce at **$118.034414 billion**, and the weighted effect is **+$0.1534** per share. [Berkshire Hathaway, November 19 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1067983/000119312526468549/d197844d8k.htm) · [Berkshire Hathaway, November 17 prospectus supplement, cover, Use of Proceeds and Underwriting](https://www.sec.gov/Archives/edgar/data/1067983/000119312526465047/d86634d424b5.htm) · [Bank of Japan, November 30 Foreign Exchange Rates, 17:00 JST row](https://www.boj.or.jp/en/statistics/market/forex/fxdaily/fxlist/fx261130.pdf#page=1)
- **R5.** The STB table confirms **9.79%** is the industry cost of capital and **10.91%** is BNSF’s 2025 regulatory ROI. The benchmark-label correction has zero valuation effect. Compare adopted no discrepancies. [Surface Transportation Board, EP 552 Railroad Revenue Adequacy, 2025 row and column headings](https://www.stb.gov/wp-content/uploads/Revenue-Adequacy-Chart-2025.pdf) · [Stage 05 Compare, Change log](C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261130T210923Z-4837/05-compare.md)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Selective Continuity | 0.35 | $317.75 |
| B | Acquisition Program | 0.15 | $322.07 |
| C | Contracted Power Buildout | 0.10 | $322.00 |
| D | Auto Cost Disadvantage | 0.10 | $304.16 |
| E | Reinsurance Capacity Loss | 0.05 | $295.95 |
| F | Rail Gateway Erosion | 0.10 | $305.25 |
| G | Utility Capital Restriction | 0.10 | $309.09 |
| H | Aerospace Supplier Substitution | 0.04 | $310.37 |
| I | Parent Financial Distress | 0.01 | $0.00 |

**Weighted fair value per Class B share · $310.79**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute and Compare displayed a $310.78 weighted total from unrounded inputs, while their printed outcome rows sum to $310.7853 and round to $310.79. [Stage 04 outcome table](C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261130T210923Z-4837/04-refute.md:97) · [Stage 05 outcome table](C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261130T210923Z-4837/05-compare.md:100) | Confirmed, applied | +$0.01 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---|---|---|---|

```json
[
  {"name": "Selective Continuity", "probability": 0.35, "fair_value": 317.75},
  {"name": "Acquisition Program", "probability": 0.15, "fair_value": 322.07},
  {"name": "Contracted Power Buildout", "probability": 0.10, "fair_value": 322.00},
  {"name": "Auto Cost Disadvantage", "probability": 0.10, "fair_value": 304.16},
  {"name": "Reinsurance Capacity Loss", "probability": 0.05, "fair_value": 295.95},
  {"name": "Rail Gateway Erosion", "probability": 0.10, "fair_value": 305.25},
  {"name": "Utility Capital Restriction", "probability": 0.10, "fair_value": 309.09},
  {"name": "Aerospace Supplier Substitution", "probability": 0.04, "fair_value": 310.37},
  {"name": "Parent Financial Distress", "probability": 0.01, "fair_value": 0.00}
]
```