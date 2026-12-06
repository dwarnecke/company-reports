# Vertiv Holdings Co. · Review

**The final fair value is $138.58 per diluted Class A share as of November 30, 2026.** I corrected one refinancing day-count error in the final forecast year. It increases the unrounded weighted value by $0.000009812 per share. All four outcome values and the weighted value round to the same cents as in Compare.

## Recomputed valuation

I rebuilt the three going-concern outcomes from their operating drivers. Before the day-count fix, the rebuild produced $190.120650 for A, $100.278392 for B and $59.636456 for C, matching the values in Refute and Compare to the cent. D’s recovery calculation produced an unfloored value of −$9.157987 per share and a final common recovery of $0.00. I also reproduced all five of Refute’s before-and-after change-log entries. Compare adopted no valuation changes. [Review calculation script](C:/Users/Dylan/projects/company-reports/VRT/VRT-20261130T211345Z-2058/workings/06-review-recompute.ps1)

The rebuild ties September trailing sales, operating income and net income to $13,116.6 million, $2,641.7 million and $2,098.0 million. The December stub uses the $4,413.0 million Q4 sales guidance midpoint and $1,072.7 million of normalized Q4 operating income. The opening bridge yields $2,176.435 million of estimated excess assets. Every operating balance sheet balances within $0.000000001 million. Annual owner cash flow is discounted at period end using repeated decimal multiplication. The rate is exactly 9.34%, from the November 30 Treasury yield of 4.93% and Damodaran’s November 1 adjusted-payout premium of 4.41%. All external sources were retrieved November 30, 2026. [Vertiv, FY2025 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), [Vertiv, Q3 2026 Form 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), [Vertiv, Q3 2026 earnings release, guidance and reconciliations](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm), [U.S. Treasury, November 30 daily par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Applied findings checked

- **R1 · Earnout amounts.** The UIG agreement confirms that each tranche pays zero below 50% of target EBITDA and $287.5 million at the threshold, with a $575 million cap. B’s two $287.5 million payments and C’s two zero payments are the nearest eligible amounts to their prior assumptions. The weighted effect reproduces at **−$0.01** per share. [Vertiv, filed UIG merger agreement, §2.09(a)](https://www.sec.gov/Archives/edgar/data/1674101/000119312526379306/d472406dex21.htm)
- **R2 · Earnout timing.** The agreement allows up to 90 and 60 days for the respective statements, then 45 days for objections and up to five business days after final determination for payment. Moving the positive payments to periods 2 and 3 is supported as a middle-case judgment. Earlier settlement by written agreement is possible. The weighted effect reproduces at **+$0.09** per share. [Vertiv, filed UIG merger agreement, §2.09(b)–(d)](https://www.sec.gov/Archives/edgar/data/1674101/000119312526379306/d472406dex21.htm), [Vertiv, October 28, 2026 Form 8-K, Item 2.02](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/vrt-20261028.htm)
- **R3 · Terminal return.** Vertiv’s filings support the field-service barrier. The trailing service line accounts for 17.81% of sales and 19.87% of gross profit. Trane’s filed results reproduce a 27.08% historical book return on capital, with no measurement of the return or share of Vertiv’s new capital protected by field service. Using 9.34% for A’s terminal return reproduces the **−$3.39** weighted effect. Period-11 investment, calculated as \(g/R\) times NOPAT, is $2,373.8 million, $1,115.5 million and $621.3 million for A, B and C. [Vertiv, FY2025 Form 10-K, Item 1 and statement of earnings](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), [Vertiv, Q3 2026 Form 10-Q, statement of earnings](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), [Trane, FY2025 Form 10-K, Liquidity and Consolidated Statements of Earnings](https://www.sec.gov/Archives/edgar/data/1466258/000162828026005731/tt-20251231.htm)
- **R4 · Run-rate comparison.** Removing the CFO’s $100–150 million Q2 timing shift from reported Q3 sales and annualizing gives $16,651.2–$16,851.2 million. C’s recomputed first-period sales are $16,854.5 million. The comparison had zero valuation effect. [Vertiv, Q3 2026 earnings release, quarterly sales](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm), [Longbridge, Q3 2026 earnings call transcript, CFO response to Amit Mehrotra](https://longbridge.com/en/quote/VRC.US/news/303441936)

## Corrected period-10 schedule

The $600 million 4.850% notes mature March 15, 2036. Period 10 runs from November 30, 2035 to November 30, 2036 and includes February 29. The model and Refute divided the 260 days at the replacement rate by 365. I used 366, consistent with the model’s actual-day treatment of the 2028 refinancing. The correction flows through period-10 interest, tax, net income and owner cash flow. Figures below are USD millions. [Vertiv, Q3 2026 Form 10-Q, Note 6, Senior Notes](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm)

| ID | Interest expense | Tax expense | Net income | Owner cash flow | Present value of owner cash flow |
|---|---:|---:|---:|---:|---:|
| A | 507.053 | 2,421.982 | 7,463.659 | 6,990.544 | 2,862.334 |
| B | 466.208 | 1,205.796 | 3,713.782 | 3,310.609 | 1,355.555 |
| C | 266.154 | 753.234 | 2,321.191 | 2,165.837 | 886.819 |

The four probabilities are all on the 0.05 grid and sum to exactly 1.00. Multiplying the printed values by their probabilities gives $138.582, which rounds to $138.58. The final JSON parsed as a bare array with exactly the three requested fields per outcome and matched the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Service Advantage | 0.55 | $190.12 |
| B | Open Sourcing | 0.25 | $100.28 |
| C | Investment Reset | 0.15 | $59.64 |
| D | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value is $138.58 per share.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The period-10 interest formulas in Model and Refute used a 365-day denominator to prorate the March 15, 2036 refinancing within a 366-day forecast year. [Vertiv, Q3 2026 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm) | Confirmed, applied | +$0.00 |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| V1 | A | 0.55 → 0.55 | $190.12 → $190.12 |
| V1 | B | 0.25 → 0.25 | $100.28 → $100.28 |
| V1 | C | 0.15 → 0.15 | $59.64 → $59.64 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $222.44 | $165.72 | $164.57 | $198.57 |
| B | $115.62 | $88.57 | $87.02 | $123.23 |
| C | $68.79 | $52.63 | $53.31 | $54.36 |

```json
[
  {"name": "Service Advantage", "probability": 0.55, "fair_value": 190.12},
  {"name": "Open Sourcing", "probability": 0.25, "fair_value": 100.28},
  {"name": "Investment Reset", "probability": 0.15, "fair_value": 59.64},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```