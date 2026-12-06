# 07 Review · Aurora Innovation, Inc. · AUR

**Weighted fair value is $1.21 per diluted share as of December 1, 2026.** The review found no errors requiring a change to the model, outcomes, probabilities or sensitivities.

I rebuilt the cash flows from the stated drivers and independently checked the opening balances, period-end discounting, terminal reinvestment and equity floor. The recalculation reproduces Refute and Compare at **$6.034443** for A and **$0.00** for B, C and D. Before the equity floor, B, C and D are **−$0.788296**, **−$0.526056** and **−$0.021172** per share. The filed baseline and the **9.55%** discount rate also reconcile. [Aurora, FY2025 Form 10-K, statements of operations and cash flows](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm), [Aurora, Q3 2026 Form 10-Q, balance sheet and statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), [U.S. Treasury, November 30 par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, December 1 adjusted-payout equity premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

- **R1 reproduces −$0.082523613 per weighted share.** The filed hardware agreement bases the supplier fee on miles driven during delivery of the offering. That supports preserving the modeled operating-cost budget when the change is to billable mileage and operating activity stays fixed. The redactions leave the exact rate and treatment of particular empty moves uncertain. [Aurora–Continental Strategic Partnership Agreement, §§1.3 and 5.1 and Appendix I](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm)
- **R2 reproduces +$0.000000170 per weighted share.** The regular federal business-credit calculation correctly applies the 25% restriction only to tax above $25,000, subject to the modeled credits available. [IRS, Form 3800, Part II, lines 13–17](https://www.irs.gov/pub/irs-pdf/f3800.pdf)
- **R3 reproduces B revenue of $858.5 million in P5 and $3.038 billion in P10.** The reopened sources support retaining the lower sizing judgment given shared platform access and the limited scale of firm orders. R3 changed the sizing reference and had zero valuation effect. Compare adopted no findings. [Steer, *Economic Impacts of Self-Driving Freight in the U.S.*, pp. 12–14](https://assets.ctfassets.net/9i0s3p5vkth9/3hvc1EPUuXzzMgRhbY2vN9/b011328b1f617f709af37bf4b185c36c/Economic_Impacts_of_Self-Driving_Freight_in_the_US.pdf), [Kodiak and DTL, October 28 release, binding agreement terms](https://investors.kodiak.ai/news-releases/news-release-details/kodiak-ai-and-dtl-transport-reach-historic-agreement-deploy-75), [Volvo and Waabi, October 5 release, platform and operating mode](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html)

Sources were reopened December 1, 2026. The [review script](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T161359Z-bc6f/workings/07-review-recompute.ps1) checks the prior change logs and validates the final JSON. The probabilities sum to **1.00** in 0.05 increments. The unrounded weighted value is **$1.206889**. The printed values give **$1.2060**, which also rounds to **$1.21**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Validation Leader | 0.20 | $6.03 |
| B | Competitive DaaS | 0.40 | $0.00 |
| C | Dedicated Freight | 0.15 | $0.00 |
| D | Forced Restructuring | 0.25 | $0.00 |

**Weighted fair value · $1.21 per share**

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
  {"name": "Validation Leader", "probability": 0.20, "fair_value": 6.03},
  {"name": "Competitive DaaS", "probability": 0.40, "fair_value": 0.00},
  {"name": "Dedicated Freight", "probability": 0.15, "fair_value": 0.00},
  {"name": "Forced Restructuring", "probability": 0.25, "fair_value": 0.00}
]
```