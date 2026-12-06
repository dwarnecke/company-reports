# ADNT — Review

The corrected model passes the final review. Recomputing the two outcomes changed by Refute reproduces **$46.07 for O1** and **$20.38 for O2**. No valuation, outcome, or probability changes are required.

One disclosure error was fixed: Refute finding R1 said the timing correction blended interest rates and tax floors, but the calculation also blended **tax rates**. The schedules were already correct, so the fix has no valuation effect.

All amounts below are USD millions except per-share values.

## Recalculation basis

- Equity hurdle: **9.51% = 5.10% + 4.41% (derived)**. The sourced inputs remain the November 12, 2026 nominal 10-year par yield and November 1, 2026 trailing-12-month adjusted-payout implied ERP. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, Implied Equity Risk Premium data box, November 1 row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Diluted shares: **76.1 million (derived estimate)** from 74.8 million period-end shares plus 1.3 million incremental awards.
- Excess assets: **$86 million (derived using the model’s $800 million operating-cash judgment)**.
- Financing share: **54.9404344779% = $2,352 debt ÷ $4,281 operating invested capital (derived)**.
- Balance-sheet and share inputs were rechecked against Adient’s FY2026 results, Appendix pp. 2, 10 and 12. [Adient, FY2026 results](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm).
- Each period blends **322/365** of the applicable fiscal year and **43/365** of the next. Cash flow before the November 12, 2026 valuation date remains excluded; the September 30 balance sheet is carried forward because no intervening filed balance sheet exists.
- Owner cash flow equals net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing.
- Discount factors were rebuilt through repeated decimal multiplication by 1.0951.
- Primary sources were rechecked November 12, 2026 at 19:28 CST.

The reproducible calculation is [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261113T000649Z-ed10/workings/06-review-final.ps1), SHA-256 `C83CCAD584743F9710C221A556710BD7DE1603E1184B1CD3855074A5D7023658`.

## Changed schedule: O1 — Localized renewal

| Period | End date | Revenue | EBITDA | Net income | Net investment | Net borrowing | Owner cash | Present value | Closing debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 15,157.47 | 935.38 | 192.65 | 97.06 | 53.33 | 148.91 | 135.98 | 2,405.33 |
| 2 | 2028-11-12 | 15,586.74 | 1,018.34 | 256.66 | 87.34 | 47.98 | 217.30 | 181.20 | 2,453.31 |
| 3 | 2029-11-12 | 16,069.04 | 1,083.78 | 294.43 | 77.77 | 42.73 | 259.39 | 197.51 | 2,496.03 |
| 4 | 2030-11-12 | 16,542.87 | 1,140.41 | 327.72 | 72.19 | 39.66 | 295.19 | 205.25 | 2,535.69 |
| 5 | 2031-11-12 | 16,977.33 | 1,179.70 | 353.68 | 69.40 | 38.13 | 322.41 | 204.71 | 2,573.82 |
| 6 | 2032-11-12 | 17,350.48 | 1,212.65 | 372.73 | 69.82 | 38.36 | 341.27 | 197.87 | 2,612.18 |
| 7 | 2033-11-12 | 17,703.80 | 1,224.32 | 374.00 | 74.78 | 41.08 | 340.30 | 180.17 | 2,653.27 |
| 8 | 2034-11-12 | 18,027.77 | 1,236.82 | 372.80 | 79.75 | 43.82 | 336.86 | 162.86 | 2,697.08 |
| 9 | 2035-11-12 | 18,332.20 | 1,249.50 | 372.28 | 84.77 | 46.57 | 334.08 | 147.49 | 2,743.66 |
| 10 | 2036-11-12 | 18,619.22 | 1,257.72 | 368.78 | 89.82 | 49.35 | 328.31 | 132.36 | 2,793.00 |

Terminal growth is 1.5%. Terminal revenue is $18,898.51, D&A $396.87, capex $412.44, working-capital investment $18.90, other reinvestment $56.70, net investment $91.16, net borrowing $50.09, rebuilt net income $373.85, and owner cash $332.77.

| Component | Recomputed |
|---|---:|
| Explicit-period present value | $1,745.41 |
| Terminal value | 4,154.49 |
| Terminal-value present value | 1,674.87 |
| Excess assets | 86.00 |
| Equity value | 3,506.27 |
| Exact per-share value | 46.0745596609 |
| Refute/Compare value | **$46.07** |
| Review value | **$46.07** |

## Changed schedule: O2 — Managed stagnation

| Period | End date | Revenue | EBITDA | Net income | Net investment | Net borrowing | Owner cash | Present value | Closing debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 15,030.44 | 874.38 | 135.17 | 95.92 | 52.70 | 91.95 | 83.96 | 2,404.70 |
| 2 | 2028-11-12 | 15,084.81 | 889.62 | 147.55 | 81.18 | 44.60 | 110.97 | 92.53 | 2,449.30 |
| 3 | 2029-11-12 | 15,182.83 | 905.75 | 160.70 | 66.88 | 36.75 | 130.56 | 99.41 | 2,486.05 |
| 4 | 2030-11-12 | 15,305.91 | 925.60 | 169.91 | 55.36 | 30.41 | 144.96 | 100.80 | 2,516.46 |
| 5 | 2031-11-12 | 15,450.89 | 944.49 | 173.23 | 45.43 | 24.96 | 152.76 | 96.99 | 2,541.42 |
| 6 | 2032-11-12 | 15,604.37 | 951.87 | 172.58 | 39.01 | 21.43 | 155.00 | 89.87 | 2,562.85 |
| 7 | 2033-11-12 | 15,768.56 | 955.08 | 168.93 | 39.61 | 21.76 | 151.08 | 79.99 | 2,584.62 |
| 8 | 2034-11-12 | 15,940.08 | 955.78 | 163.47 | 41.63 | 22.87 | 144.71 | 69.96 | 2,607.49 |
| 9 | 2035-11-12 | 16,122.21 | 958.73 | 159.45 | 43.72 | 24.02 | 139.75 | 61.70 | 2,631.51 |
| 10 | 2036-11-12 | 16,313.64 | 959.43 | 153.64 | 46.07 | 25.31 | 132.88 | 53.57 | 2,656.82 |

Terminal growth is 1.0%. Terminal revenue is $16,476.78, D&A $362.49, capex $326.63, working-capital investment $16.48, other reinvestment $65.91, net investment $46.53, net borrowing $25.56, rebuilt net income $155.24, and owner cash $134.27.

| Component | Recomputed |
|---|---:|
| Explicit-period present value | $828.79 |
| Terminal value | 1,577.81 |
| Terminal-value present value | 636.09 |
| Excess assets | 86.00 |
| Equity value | 1,550.88 |
| Exact per-share value | 20.3794491005 |
| Refute/Compare value | **$20.38** |
| Review value | **$20.38** |

## Applied-finding and consistency checks

- **R1 reproduced:** blending all time-dependent inputs changes O1 from $46.09 to $46.11 and O2 from $20.36 to $20.38.
- **R2 reproduced:** independently rebuilding terminal net income changes O1 from $46.11 to $46.07 and leaves O2 at $20.38 after rounding.
- **R3 reproduced:** terminal NOPAT-based returns are 10.34%/10.19% for O1 and 8.83%/8.74% for O2, versus the 9.51% hurdle. This is a disclosure correction with no central valuation effect.
- **R4 reproduced:** the properly defined hold-pre-fade sensitivities are $52.02 for O1 and $23.39 for O2. Central values are unaffected.
- Compare adopted no outside discrepancy, so it introduced no outcome requiring another schedule.
- The final probabilities sum to exactly **1.00**.
- Using unrounded values, the weighted calculation is  
  `0.27 × 46.0745596609 + 0.48 × 20.3794491005 = 22.2222666767`, or **$22.22**.
- Using the displayed outcome values gives $22.2213, also **$22.22**.
- The JSON parses, contains four objects with exactly `name`, `probability`, and `fair_value`, and matches the outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Localized renewal | 27% | **$46.07** |
| O2 | Managed stagnation | 48% | **$20.38** |
| O3 | Customer squeeze | 22% | **$0.00** |
| O4 | Refinancing failure | 3% | **$0.00** |

**Weighted fair value: $22.22 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute ledger row R1 omitted **tax rate** from its description. The reproduced correction blends interest rate, tax rate and tax floor using the same 322/365 and 43/365 timing as the operating drivers. The prior schedules already performed all three blends; only the description was incomplete. | Confirmed | Yes; wording corrected | O1–O4 and weighted value **$0 exact** |

```json
[
  {"name": "Localized renewal", "probability": 0.27, "fair_value": 46.07},
  {"name": "Managed stagnation", "probability": 0.48, "fair_value": 20.38},
  {"name": "Customer squeeze", "probability": 0.22, "fair_value": 0.00},
  {"name": "Refinancing failure", "probability": 0.03, "fair_value": 0.00}
]
```