# Reddit, Inc. (NYSE: RDDT) — Review

**Final fair value is $126.81 per Class A share as of November 30, 2026.** The independent rebuild reproduced all four values from Refute and Compare, all prior change-log entries, and the going-concern sensitivities. No fixes were required.

I rebuilt A, B and C from the Model stage’s operating drivers and the filed baseline. The rebuild gives trailing revenue of $3,088.880 million, EBIT of $908.042 million and trade working-capital investment of $174.029 million. Period 1 starts December 1, 2026 with $355.25 million of estimated December revenue anchored to Q4 guidance. Forecast cash flows fall at each November 30 through 2036 and discount at **9.34%**, the sum of the November 30 Treasury yield of 4.93% and Damodaran’s November 1 premium of 4.41%. Every operating balance sheet reconciles. I recalculated terminal investment from period-11 NOPAT and the applicable return on new capital. For D, $353.317 million of estimated realizations less $410.000 million of claims yields **−$0.19 per share** before the equity floor and **$0.00** after it. [Review calculation script](<C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261130T211346Z-2d61/workings/06-review-valuation.ps1>) · [Reddit, FY 2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm) · [Reddit, September 2026 Form 10-Q, consolidated statements and Notes 8–9](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Reddit, Q3 shareholder letter, p. 11](https://s203.q4cdn.com/380862485/files/doc_financials/2026/q3/v2/Q3-26-Shareholder-Letter.pdf#page=11) · [U.S. Treasury, November 30 nominal 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Damodaran, November 1 implied equity risk premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

I reopened the sources for all six applied findings on November 30, 2026.

- **R1.** The credit agreement and filed balances support $0.819825 million in fees per 360 days at zero funded debt. The weighted effect reproduces at **−$0.0089 per share**. [Reddit, Credit Agreement, §1.01 and §§2.07–2.08](https://www.sec.gov/Archives/edgar/data/1713445/000171344525000173/exhibit101-redditxcreditan.htm) · [Reddit, September 10-Q, MD&A, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm)
- **R2.** The filings support removing the blanket overseas cash deduction. Rebuilt excess assets are $3,037.853 million and the weighted effect is **+$0.4367 per share**. [Reddit, September 10-Q, MD&A, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Reddit, FY 2025 10-K, Note 15](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm)
- **R3.** Concentrated contracts approaching expiry and documented unlicensed use support applying 9.34% to B’s terminal new investment. Reinvestment rises from $265.899 million to $455.501 million, with a weighted effect of **−$0.5140 per share**. [Reddit, September 10-Q, Item 1A, licensing risks](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Damodaran, January 2026 return on capital, Business & Consumer Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)
- **R4.** The exact £14.4725 million ICO notice converts to **$18.917 million** at Research’s recorded rate of $1.3071 per GBP. The source rate sheet was unavailable on reopening, so the calculation uses Research’s fixed input. The correction has zero valuation effect. [UK ICO, Reddit enforcement register](https://ico.org.uk/action-weve-taken/enforcement/2026/02/reddit-inc/) · [AIB Treasury, November 30 *Morning Comment*, p. 2](https://www.aib.ie/content/dam/aib/fxcentre/docs/daily/morning-comment-mon-30-nov.pdf#page=2)
- **C1 and C2.** Reddit’s Shopify activation disclosure supports the added ad-yield test for A. The *Patterson* opinion supports the case-specific dismissal and expressly leaves Section 230 undecided. Both are evidence updates with zero valuation effect. [Reddit, Q2 shareholder letter, p. 8 and footnote A](https://s203.q4cdn.com/380862485/files/doc_financials/2026/q2/Q2-26-Shareholder-Letter.pdf#page=8) · [New York Court of Appeals, *Patterson v. Meta Platforms*, majority opinion](https://www.nycourts.gov/reporter/current/3dseries/2026/2026_06927.shtml)

The probabilities sum to **1.00** exactly and satisfy Weigh’s permitted steps. The printed rows sum to **$126.8083** when weighted, which rounds to the same cent as the full-precision result. The final JSON was parsed and checked against the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Direct Community | 0.65 | $170.79 |
| B | Paid Data Access | 0.09 | $83.22 |
| C | Community Erosion | 0.25 | $33.22 |
| D | Forced Restructuring | 0.01 | $0.00 |

**Weighted fair value** — **$126.81 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Direct Community", "probability": 0.65, "fair_value": 170.79},
  {"name": "Paid Data Access", "probability": 0.09, "fair_value": 83.22},
  {"name": "Community Erosion", "probability": 0.25, "fair_value": 33.22},
  {"name": "Forced Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```