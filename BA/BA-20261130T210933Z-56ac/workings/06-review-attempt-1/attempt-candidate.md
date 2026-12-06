# 06 Review · The Boeing Company (NYSE: BA)

The final probability-weighted fair value is **$125.90 per common share** as of **November 30, 2026**. Review restored the specified terminal formula for A, B and C. That correction adds **$3.18 per share** to the unrounded weighted value from Compare.

## Recompute and source checks

**R1 reproduced, then reversed.** I reran A–C from their operating and financing drivers, checked the November period ends, and recomputed owner cash flow, discounting and terminal reinvestment. The rate is **9.34%**, from the November 30 Treasury ten-year par yield of **4.93%** and the November 1 adjusted-payout equity risk premium of **4.41%**. The annual debt recurrence independently reproduced Refute and Compare’s values of **$146.51, $143.14 and $67.51**. That recurrence prices a separate interest path after period 11. The Model instruction specifies terminal value as **period-11 owner cash flow divided by \(r-g\)**, and period-11 owner cash already includes interest on opening debt. V1 removes the extra terminal adjustment and restores that formula. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Model terminal calculation](<C:/Users/Dylan/projects/company-reports/BA/BA-20261130T210933Z-56ac/workings/03-model-dcf.ps1:429>), [Refute interest calculation](<C:/Users/Dylan/projects/company-reports/BA/BA-20261130T210933Z-56ac/workings/04-refute-recompute.ps1:435>)

| Restored terminal schedule, USD billions | A | B | C |
|---|---:|---:|---:|
| Period-11 NOPAT | 14.087 | 15.165 | 7.851 |
| Period-11 net investment | 2.935 | 3.276 | 1.346 |
| Period-11 interest on opening debt | 3.132 | 3.187 | 3.411 |
| Period-11 owner cash flow | 11.309 | 12.301 | 5.058 |
| Terminal value at period 10 | 165.333 | 185.259 | 67.085 |
| Present value of terminal | 67.697 | 75.856 | 27.468 |
| Present value of periods 1–10 | 43.291 | 33.026 | 15.252 |

**R2 and C4 passed review.** For D, I rebuilt the November cash and balance-sheet roll from the filed September balances and the modeled October–November stub. Using Refute’s equal split of the working-capital release between inventory and advances, realizable assets were **$130.882 billion** against **$167.852 billion** in prior claims and costs. The two-year discounted residual was **−$37.29 per share** before the floor, giving **$0.00** of common recovery. Qantas’s own disclosures verify discussions with both manufacturers over roughly 20 widebody purchase rights and confirm that it began taking Airbus aircraft to replace domestic 737s. The verified opportunity supports C4 as an operating condition, with a **$0.00** valuation effect. [Boeing, September 2026 Form 10-Q, Statements of Financial Position, Note 7 and Capital Resources](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm), [Boeing, Q3 call, pp. 7–9](https://s2.q4cdn.com/661678649/files/doc_events/2026/Oct/27/Transcript.pdf), [Qantas, FY2026 results, International fleet renewal](https://news.qantas.com/media-releases/2026/qantas-group-delivers-strong-fy26-result), [Qantas, A321XLR fact sheet, p. 1](https://www.qantasnewsroom.com.au/wp-content/uploads/2025/08/280825_Qantas-A321XLR-Factsheet.pdf?pubDate=20250912#page=1)

Sources were reopened on November 30, 2026. The review script verified the R1 and C4 change logs, the **1.000000000** probability sum in 0.05 increments, and the exact JSON fields and values. The printed outcome rows give **$125.8985**, which rounds to **$125.90**. Finding effects use unrounded values. [Review calculations and validation](<C:/Users/Dylan/projects/company-reports/BA/BA-20261130T210933Z-56ac/workings/06-review-check.ps1>)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Commercial Recovery | 0.55 | $150.39 |
| B | Defense Reorientation | 0.20 | $147.85 |
| C | Fleet Displacement | 0.20 | $68.07 |
| D | Capital Restructuring | 0.05 | $0.00 |

**Weighted fair value** $125.90 per share

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute added a post-period-11 interest adjustment to the prescribed terminal formula, so Review restored period-11 owner cash flow divided by \(r-g\). [Model formula](<C:/Users/Dylan/projects/company-reports/BA/BA-20261130T210933Z-56ac/workings/03-model-dcf.ps1:429>), [Refute adjustment](<C:/Users/Dylan/projects/company-reports/BA/BA-20261130T210933Z-56ac/workings/04-refute-recompute.ps1:435>) | Confirmed, applied | +$3.18 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | A | 0.55 → 0.55 | $146.51 → $150.39 |
| V1 | B | 0.20 → 0.20 | $143.14 → $147.85 |
| V1 | C | 0.20 → 0.20 | $67.51 → $68.07 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $176.45 | $131.09 | $127.24 | $161.50 |
| B | $176.96 | $126.61 | $121.91 | $149.28 |
| C | $77.92 | $60.62 | $55.87 | $72.00 |

```json
[
  {"name": "Commercial Recovery", "probability": 0.55, "fair_value": 150.39},
  {"name": "Defense Reorientation", "probability": 0.20, "fair_value": 147.85},
  {"name": "Fleet Displacement", "probability": 0.20, "fair_value": 68.07},
  {"name": "Capital Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```