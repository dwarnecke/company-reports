# ServiceNow, Inc. (NYSE: NOW) | Review | November 30, 2026

**No further corrections were needed.** The independent rebuild matched all four published outcome values and all twelve sensitivities. The probabilities sum to exactly 1.00 and use the increments set in Weigh. The final JSON parsed as a bare array of four objects and matched the outcome table. [Review calculations](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261130T210906Z-5f67/workings/06-review-recompute.ps1)

The rebuild used the published operating drivers and filed opening balances. It reproduced **$15.431 billion** of trailing revenue, **$1.493 billion** of operating income and the **$4.250 billion** Q4 subscription guidance midpoint. It used the November 30 Treasury yield of **4.93%** plus the November 1 adjusted-payout equity premium of **4.41%**. Period 1 uses December 2026 and eleven months of 2027, with cash discounted at each November 30 period end. The November excess assets of **$8.896 billion** and the **1,045.986 million** diluted-share proxy remain estimates based on the filed September data. Sources were retrieved November 30, 2026. [ServiceNow, FY2025 Form 10-K, pp. 71–73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm), [ServiceNow, September 2026 Form 10-Q, pp. 1–7 and Note 16](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), [ServiceNow, Q3 amended Form 8-K, “Financial Outlook”](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm), [U.S. Treasury, November 30 daily par yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, November 1 implied equity premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1 reproduced.** The rebuilt C liabilities for P7–P9 are **$19.35 billion, $19.41 billion and $19.67 billion** after R2 and R3. The original copying error affected the displayed schedule and had **$0.00** effect on value. [Model, C closing operating balance sheet](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261130T210906Z-5f67/03-model.md), [Review calculations](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261130T210906Z-5f67/workings/06-review-recompute.ps1)
- **R2 reproduced.** The filed maturities and prospectus day-count convention support prorating the maturity-year coupons. Repricing the $1.5 billion September 2030 note adds **$15.204 million** to A’s P4 interest. The correction reduces weighted value by **$0.01310 per share**. [ServiceNow, May 2026 prospectus supplement, “Description of Notes”](https://www.sec.gov/Archives/edgar/data/1373715/000119312526221929/d33584d424b2.htm), [ServiceNow, September 2026 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- **R3 reproduced.** The annual filing specifies straight-line intangible amortization. Applying it to each new purchase cohort using the model’s five-year life reduces weighted value by a further **$0.31124 per share**. Both corrections reconcile to all six before-and-after entries in Refute. Compare adopted no changes. [ServiceNow, FY2025 Form 10-K, Note 2, “Goodwill and Intangible Assets”](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm), [Refute, change log](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261130T210906Z-5f67/04-refute.md), [Compare, change log](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261130T210906Z-5f67/05-compare.md)

All 30 base-case operating balance sheets balanced. Terminal investment recomputed as \((g/R)\times\mathrm{NOPAT}\) in A, B and C, and the discounted cash flows reproduced **$69.050332**, **$126.187260** and **$21.731802** per share, respectively. D’s discounted recovery was **−$4.112611 per share** before the equity floor. [Review calculations](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261130T210906Z-5f67/workings/06-review-recompute.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Retention | 0.50 | $69.05 |
| B | Workflow Consolidation | 0.25 | $126.19 |
| C | Core Replacement | 0.20 | $21.73 |
| D | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value is $70.42 per share.** The printed values give \(0.50(69.05)+0.25(126.19)+0.20(21.73)+0.05(0.00)=70.4185\).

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
  {"name": "Core Retention", "probability": 0.50, "fair_value": 69.05},
  {"name": "Workflow Consolidation", "probability": 0.25, "fair_value": 126.19},
  {"name": "Core Replacement", "probability": 0.20, "fair_value": 21.73},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```