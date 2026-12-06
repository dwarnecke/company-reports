# Broadcom Inc. · Final valuation review

**Fair value as of 30 November 2026 is $413.03 per Nasdaq common share.** Review found no errors requiring a fix. Refute’s R1 was the sole applied finding, and Compare adopted no changes.

I reopened Broadcom’s August Form 10-Q and confirmed **$61.079bn** of contractual debt principal, **$59.419bn** of carrying debt and **$2.252bn** of scheduled principal payments for the rest of FY2026. Applying the existing assumption that those maturities were paid leaves **$58.827bn** of principal in F’s recovery calculation. Management confirmed **$1.500bn** of post-quarter repayment. The remaining **$0.752bn** is a model estimate based on the filed schedule. [Broadcom August 2026 Form 10-Q, Note 6, debt reconciliation and scheduled principal payments](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), [Broadcom Q3 earnings call, CFO capital-allocation remarks](https://stockanalysis.com/stocks/avgo/transcripts/685349-q3-2026/)

I rebuilt F from its original drivers. Semiconductor and software sales of the businesses yield **$36.000bn** and **$45.000bn**, and estimated realizable cash adds **$8.000bn**. The **$48.500bn** of other modeled claims and the corrected principal bring total claims to **$107.327bn**, leaving an **$18.327bn** shortfall. F resolves at the end of P2, on 30 November 2028, with all value accounted for in the estate recovery. Discounting the shortfall for two years at **9.34%** gives a factor of **0.836453612006**. Dividing by **4.894629865bn** diluted shares reproduces Refute’s change log. The unfloored value moves from **−$2.85** to **−$3.13** per share, the floored recovery stays **$0.00**, and the signed effect on weighted fair value is **+$0.00**. Public sources were retrieved on 30 November 2026. [Broadcom August 2026 Form 10-Q, cover and Notes 5–6](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), [U.S. Treasury, 30 November nominal 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, 1 November adjusted-payout equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [06-review-outcomes.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261130T211345Z-337a/workings/06-review-outcomes.ps1)

The six probabilities sum to **1.000000000** and use the required increments. Multiplying the printed probabilities by the printed per-share values gives **$413.0289**, which rounds to **$413.03**. The JSON parses and matches all six rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Renewed Designs | 0.50 | $436.12 |
| B | Ethernet Expansion | 0.15 | $611.85 |
| C | Design Displacement | 0.15 | $252.48 |
| D | VMware Migration | 0.10 | $373.25 |
| E | Lease Losses | 0.08 | $349.93 |
| F | Capital Restructuring | 0.02 | $0.00 |

**Weighted fair value · $413.03 per share**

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
  {"name": "Renewed Designs", "probability": 0.50, "fair_value": 436.12},
  {"name": "Ethernet Expansion", "probability": 0.15, "fair_value": 611.85},
  {"name": "Design Displacement", "probability": 0.15, "fair_value": 252.48},
  {"name": "VMware Migration", "probability": 0.10, "fair_value": 373.25},
  {"name": "Lease Losses", "probability": 0.08, "fair_value": 349.93},
  {"name": "Capital Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```