# 06 Review — Tencent Holdings Limited (TCEHY)

**The reviewed fair value is $64.80 per TCEHY ADR as of November 30, 2026.** The recomputation matched every outcome value and probability carried forward from Compare. The only correction is the source locator for Meta’s FY2024 finance leases. It has no valuation effect.

## Recompute and checks

I regenerated A–D from the model’s drivers and separately recalculated owner cash flow, debt, operating equity and discounting. All 40 annual operating balance sheets balanced. Period 1 combines December 2026 with January–November 2027. The first cash flow falls on November 30, 2027, and the tenth on November 30, 2036. I reproduced the period-11 reinvestment as \((g/R)\times\mathrm{NOPAT}\) and discounted the terminal value over ten periods. The sourced 4.93% Treasury yield and 4.41% implied equity premium sum to **9.34%** exactly. The filed diluted-share proxy is **9.125 billion ADR equivalents**. Sources were reopened November 30, 2026. [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261130T210912Z-f867/workings/06-review-recompute.ps1), [U.S. Treasury, November 30 daily par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, November 1 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Tencent, September 2026 results, Note 6](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=33).

**R1, October note proceeds.** The four pricing supplements give approximate cash proceeds of USD 1,293.617 million, USD 496.900 million, RMB 19,930 million and RMB 5,964 million, after commissions and before offering expenses. At the run’s RMB 6.7080 per USD rate, net proceeds are **$5.650684 billion** and face value is **$5.675969 billion**. The resulting November treasury balance is **$83.016017 billion**, excess assets are **$151.120416 billion**, and funded debt is **$89.104562 billion**. The correction lowers A–D by **$0.002701688 per ADR** each and the weighted value by **$0.002674671 per ADR**. E’s unfloored recovery falls from **−$1.801159 to −$1.803930** per ADR, leaving the floored recovery at zero. The recomputed A–D values are **$67.351573732, $75.460308374, $58.552263572 and $43.167531112**. They match Compare to six decimal places and Refute to the cent. Refute’s change log records all four changes to floored value. [Tencent, October pricing supplements, paragraph 5(ii), PDF pp. 6, 132, 257 and 382](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200202.pdf), [Tencent, September 2026 results, pp. 17 and 20–21](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf), [04 Refute](C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261130T210912Z-f867/04-refute.md), [05 Compare](C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261130T210912Z-f867/05-compare.md).

**R2, pre-fade sensitivity.** Tencent reported RMB 65.1 billion of quarterly cash capex, or **$9.705 billion**, and management expected spending around that peak through 2027 before a decline. Gross capex as a share of sales has already fallen in period 2 in each modeled going concern. Freezing the period-1 ratios reproduces Refute’s four revised pre-fade values to the cent. The other three sensitivities also reproduce, and R2 has zero effect on the weighted base value. [Tencent, September 2026 results, p. 17](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=17), [Tencent management, November 18 earnings call, cash capex Q&A](https://stockanalysis.com/quote/hkg/0700/transcripts/731168-q3-2026/).

**R3 and V1, Meta return benchmark.** The filings give **$709 million** of FY2024 finance leases in **Note 8** and **$1,184 million** of FY2025 finance leases in **Note 7**. Including them increases average capital from **$169.918 billion to $170.8645 billion** and reproduces the reduction in the derived return proxy from **34.480958% to 34.289952%**. The FY2024 note number in Refute’s correction text was wrong. The underlying amount, derived proxy and Tencent terminal-return assumptions stand. [Meta, FY2024 Form 10-K, Note 8, lease maturities table](https://www.sec.gov/Archives/edgar/data/1326801/000132680125000017/meta-20241231.htm), [Meta, FY2025 Form 10-K, consolidated statements and Note 7, lease maturities table](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm).

The five probabilities match Weigh and sum to **1.0000000000**. The three probabilities at or above 0.10 use 0.05 steps. The two below 0.10 use 0.01 steps. Multiplying the values **as printed below** by their probabilities gives **$64.802300**, which rounds to the same **$64.80** as the unrounded recomputation of **$64.803344563**. The final JSON parsed as a five-element array with exactly the three required fields per outcome and matched the table. [02 Weigh](C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261130T210912Z-f867/02-weigh.md), [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261130T210912Z-f867/workings/06-review-recompute.ps1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Adaptation | 0.55 | $67.35 |
| B | Workflow Platform | 0.20 | $75.46 |
| C | Compute Rationing | 0.15 | $58.55 |
| D | Distribution Bypass | 0.09 | $43.17 |
| E | Creditor Restructuring | 0.01 | $0.00 |

## Weighted fair value

**$64.80 per TCEHY ADR**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s R3 correction text cited Note 7 for Meta’s FY2024 finance leases, which appear in Note 8. [Meta, FY2024 Form 10-K, Note 8, lease maturities table](https://www.sec.gov/Archives/edgar/data/1326801/000132680125000017/meta-20241231.htm) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Core Adaptation", "probability": 0.55, "fair_value": 67.35},
  {"name": "Workflow Platform", "probability": 0.20, "fair_value": 75.46},
  {"name": "Compute Rationing", "probability": 0.15, "fair_value": 58.55},
  {"name": "Distribution Bypass", "probability": 0.09, "fair_value": 43.17},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```