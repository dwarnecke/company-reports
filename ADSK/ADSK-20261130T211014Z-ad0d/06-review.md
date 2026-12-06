# Autodesk, Inc. (ADSK) | Stage 06 Review

**Final fair value is $190.81 per Nasdaq common share as of November 30, 2026.** All five outcome values and all four sensitivity columns reproduce from the operating drivers and the corrected opening assets. The review required no further fixes. [Review reconciliation script](C:/Users/Dylan/projects/company-reports/ADSK/ADSK-20261130T211014Z-ad0d/workings/06-review-reconcile.ps1)

- **R1 and R2.** Seat Compression’s AutoCAD revenue falls in P3 through P7 and is flat in P8. All seven whole-million schedule corrections reproduce from the unrounded values. These were display corrections with no valuation effect. [Model schedules](C:/Users/Dylan/projects/company-reports/ADSK/ADSK-20261130T211014Z-ad0d/03-model.md) · [Refute, Corrections applied](C:/Users/Dylan/projects/company-reports/ADSK/ADSK-20261130T211014Z-ad0d/04-refute.md:24)
- **C1.** Autodesk’s 10-Q confirms the **$286 million** sale proceeds. I retained Compare’s estimate of the sold stake’s carrying amount and tax, using the filed **$0.12 per share** aggregate gain guidance as a proxy for the sale. Netting estimated tax and removing the value already assigned to the stake raises opening excess assets by **$84.856 million** to **$2,040.956 million**. The weighted effect is **+$0.40 per share**. Creditor Restructuring’s unfloored recovery is **−$6.05 per share**, so common recovery remains **$0.00**. [Autodesk Q3 FY27 Form 10-Q, Note 4 and Item 2, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [Autodesk Q3 FY27 Earnings Release, Q4 diluted EPS reconciliation](https://www.sec.gov/Archives/edgar/data/769397/000076939726000069/q327pressrelease.htm)
- **C2.** Autodesk’s January 28, 2027 Fusion rollout and the price protections for existing subscriptions support the added pricing and collections rationale for A–C. The change carries no cash-flow or probability adjustment. [Autodesk Fusion Blog, Four Plans and Existing Subscribers](https://www.autodesk.com/products/fusion-360/blog/introducing-new-autodesk-fusion-plans-what-you-need-to-know/) · [Autodesk Support, Fusion Plan Changes, U.S. price table and renewal terms](https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Autodesk-Fusion-plan-changes.html)

The rebuild ties the October baseline, the December–January stub, annual owner cash flows and terminal reinvestment to the **9.34%** discount rate. The probabilities total **1.000000000**, follow Weigh’s increments and reconcile to every logged transition. The printed values produce **$190.8098**, which rounds to **$190.81**. The JSON parses and matches the table. External sources were retrieved November 30, 2026. [U.S. Treasury, Nov. 30 nominal 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Nov. 1 trailing-12-month adjusted-payout premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Compare, Change log](C:/Users/Dylan/projects/company-reports/ADSK/ADSK-20261130T211014Z-ad0d/05-compare.md)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Design Franchise | 0.55 | $197.80 |
| B | Lifecycle Platform | 0.25 | $264.16 |
| C | Seat Compression | 0.10 | $107.94 |
| D | Workflow Displacement | 0.09 | $57.62 |
| E | Creditor Restructuring | 0.01 | $0.00 |

**Weighted fair value** $190.81 per share.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Design Franchise", "probability": 0.55, "fair_value": 197.80},
  {"name": "Lifecycle Platform", "probability": 0.25, "fair_value": 264.16},
  {"name": "Seat Compression", "probability": 0.10, "fair_value": 107.94},
  {"name": "Workflow Displacement", "probability": 0.09, "fair_value": 57.62},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```