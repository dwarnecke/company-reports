# StandardAero (NYSE SARO) — Review

The independent rebuild reproduced all four outcome values, all eight Refute change-log entries and all four sensitivities for each going-concern outcome. No further corrections were needed. Compare adopted no changes to the valuation.

## Recalculation

I rebuilt A, B and C from the recorded operating drivers and rechecked D’s recovery waterfall. The rebuilt values before cent rounding were **$25.843905** for A, **$34.122108** for B and **$12.168509** for C. Each rounds to the value printed by Refute and Compare. D’s modeled recovery was $3,016.576 million against $4,344.226 million of claims and costs. Discounted from the end of period 3, the unfloored result was −$3.176285 per share and the common-equity value was $0.00.

The trailing baseline rolls to $6,384.019 million of revenue, $621.879 million of operating income and $348.648 million of net income. The December stub and the November financing bridge reproduce $2,849.233 million of opening debt principal and $104.23455 million of excess cash. The stub allocation and revolver repayment remain the recorded estimates. [StandardAero FY2025 Form 10-K, pp. 76 and 79](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm), [StandardAero Q3 2026 Form 10-Q, pp. 6 and 9 and Note 8](https://ir.standardaero.com/sec-filings/content/0002025410-26-000022/saro-20260930.htm), [November 5 earnings exhibit, FY2026 guidance](https://ir.standardaero.com/sec-filings/content/0002025410-26-000019/saro-ex99_1.htm), [November 16 Form 8-K, Item 1.01](https://ir.standardaero.com/sec-filings/content/0001193125-26-461999/d187540d8k.htm)

Period 1 ends November 30, 2027 and period 10 ends November 30, 2036. The discount rate is exactly 9.34%, from the November 30 Treasury yield of 4.93% and the November 1 implied equity risk premium of 4.41%. Opening and annual operating balance sheets tie. The period-11 \((g/R)\times\mathrm{NOPAT}\) calculation gives net investment of $291.809 million in A, $306.245 million in B and $125.459 million in C. Discounted terminal values reproduce $4,478.572 million, $6,505.055 million and $1,787.464 million, respectively. [U.S. Treasury, November 30, 2026 nominal par curve, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1, 2026 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Applied findings checked

All sources below were reopened November 30, 2026. Effects are dollars per share on the weighted value, in the order Refute applied them.

- **R1:** The current-interest deduction limit applies in C’s periods 6 and 7. Disallowed interest of $6.112 million and $2.401 million increases federal cash tax by $1.283 million and $0.504 million. The weighted effect reproduces **−$0.000798191**. [IRS, business interest deduction FAQ, Topic A Q1 and Topic C Q6](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense)
- **R2 and R3:** The filing specifies a $5.250 million earn-out and a $1.727 million September interest-rate cap liability. The cap relates to financing and matures December 31, 2026. The November value of $0.576 million remains a one-month estimate. The corrected financing share is 0.47788818. The weighted effects reproduce **+$0.000001761** and **+$0.000574200**, respectively. [StandardAero Q3 2026 Form 10-Q, Notes 16–17, fair-value and cap maturity tables](https://ir.standardaero.com/sec-filings/content/0002025410-26-000022/saro-20260930.htm)
- **R4:** The annual filing supports selective authorizations, while CFM’s network expansion documents qualified alternatives on a major growth platform. The disclosed protected scope is insufficient for A’s original perpetual return premium. Setting A’s \(R\) to 9.34% produces the recorded weighted effect of **−$0.234724324**. [StandardAero FY2025 Form 10-K, Item 1, OEM Authorizations and Customers](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm), [CFM, July 18, 2026, open MRO network announcement](https://www.cfmaeroengines.com/press-articles/cfm-expands-strengthens-open-mro-ecosystem)
- **R5:** July 20, 2026 is the Arajet release date. May is the reference date for completed shop work. The chronology correction has zero valuation effect. [StandardAero, Arajet LEAP-1B release, work completed and release footer](https://ir.standardaero.com/news-events/press-releases/detail/161/standardaero-to-provide-mro-services-for-arajet-cfm-leap-1b-fleet)

The [PowerShell recomputation](C:/Users/Dylan/projects/company-reports/SARO/SARO-20261130T211002Z-8484/workings/06-review-recompute.ps1) verified that all four IDs and names match the prior tables, the probabilities use permitted steps and sum to exactly 1.00, and the JSON parses and matches the table. Using the printed values gives $22.3725 per share before rounding. Using the unrounded values gives $22.374591116. Both round to the same cent.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Authorized Incumbent | 0.55 | $25.84 |
| B | Repair Integration | 0.15 | $34.12 |
| C | Bargaining Power Erodes | 0.25 | $12.17 |
| D | Credit Restructuring | 0.05 | $0.00 |

**Weighted fair value — $22.37 per share as of November 30, 2026.**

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
  {"name": "Authorized Incumbent", "probability": 0.55, "fair_value": 25.84},
  {"name": "Repair Integration", "probability": 0.15, "fair_value": 34.12},
  {"name": "Bargaining Power Erodes", "probability": 0.25, "fair_value": 12.17},
  {"name": "Credit Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```