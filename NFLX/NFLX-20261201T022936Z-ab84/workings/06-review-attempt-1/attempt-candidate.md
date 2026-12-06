# Netflix, Inc. | Review | November 30, 2026

**The reviewed fair value is $56.36 per diluted Nasdaq NFLX common share.** Both Refute corrections reproduced, Compare adopted no discrepancies, and Review found no errors requiring a fix.

- **R1, swap classification.** Netflix filed the **$1.123 million** swap receivable in other current assets and the **$145.158 million** liability in other noncurrent liabilities. Moving the receivable adjustment into current working capital reduced opening operating working capital by **$1.123 million** and increased other noncurrent operating assets by the same amount. The September debt share remained **38.4659335%**. The derived weighted effect was **−$0.000304 per share**. [Netflix Q3 2026 Form 10-Q, Note 8, Fair Value of Derivative Contracts, September 30 interest-rate contracts row](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm).
- **R2, severance financing.** Netflix’s Q4 guidance included an estimated **120-basis-point** operating margin impact from headcount reductions on **$13.442 billion** of guided revenue. The model’s one-third December allocation and **17%** tax assumption yield **$44.627 million** of after-tax cash expense. Keeping that expense in owner cash flow and removing it from the borrowing base reduced period-1 borrowing by **$17.166 million**. The derived weighted effect was **−$0.001580 per share**. [Netflix Q3 2026 shareholder letter, forecast table and Q3 Results and Forecast](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm).

The rebuild checked all 30 annual operating balance sheets, owner cash flows, November period-end dates, terminal calculations and 12 sensitivities. Period-11 net investment reproduced at **$6.676216 billion for A**, **$7.133380 billion for B** and **$2.796375 billion for C**. The corrected values before cent rounding matched Refute at **$66.525969**, **$70.096448** and **$30.039665**, respectively. D reproduced at **−$1.044677** per share before the common-equity floor. Both Refute findings appeared in the change log for each affected outcome. [Review audit script](/C:/Users/Dylan/projects/company-reports/NFLX/NFLX-20261201T022936Z-ab84/workings/06-review-audit.ps1).

The **9.55%** discount rate uses Treasury’s November 30 **4.93%** nominal 10-year par yield and Damodaran’s newest visible **4.62%** trailing-12-month adjusted-payout premium, labeled December 1. The review retained the model’s latest-visible convention, its fixed **4.147835440 billion** diluted-share proxy and its **$2.947157 billion** estimated excess assets. Sources were reopened November 30, 2026, local time. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Probabilities sum to **1.00** and meet the required increments. Weighting the printed values gives **$56.3625**, which rounds to **$56.36**. The JSON parses and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Global Scale | 0.65 | $66.53 |
| B | Partner Distribution | 0.08 | $70.10 |
| C | Content Fragmentation | 0.25 | $30.04 |
| D | Financial Restructuring | 0.02 | $0.00 |

## Weighted fair value

**$56.36 per diluted share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Global Scale", "probability": 0.65, "fair_value": 66.53},
  {"name": "Partner Distribution", "probability": 0.08, "fair_value": 70.10},
  {"name": "Content Fragmentation", "probability": 0.25, "fair_value": 30.04},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```