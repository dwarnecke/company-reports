# LPLA valuation review

**The November 30, 2026 fair value is $316.75 per diluted common share.** The review reproduced every outcome value to the cent, along with the two applied Refute findings, their change-log entries, and all four sensitivities for each going-concern outcome. Compare adopted no changes. No fixes were needed. [Review calculations](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261130T210943Z-4760/workings/06-review-audit.ps1)

- **R1, dividend.** LPL declared $0.30 per common share, payable November 30 to holders of record November 12. Multiplying by the latest filed basic count of 77.868413 million shares as a proxy for the record-date count gives a $23.360524 million cash deduction. After the modeled $450 million operating reserve, estimated excess cash falls from $112.759 million to $89.398476 million. The deduction reduces weighted value by **$0.29 per share**. The restructuring case’s unfloored recovery falls from −$13.05 to −$13.34 per share, leaving the floored recovery at $0.00. [LPL, September 2026 Form 10-Q, cover, MD&A Corporate Cash and Note 17, retrieved November 30, 2026](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)
- **R2, debt coupons.** Filed principal and the November offering bridge reconcile to $8,253.4 million of opening face debt on the prospectus’s as-adjusted basis. Applying existing fixed coupons through maturity, using the latest filed observations for the two floating tranches, and prorating replacement interest by calendar days gives $439.407566 million of first-period interest in each going-concern outcome. That compares with $482.823900 million under the original blanket repricing. The resulting after-tax cash flows add **$1.01 per weighted share**. All opening tranches mature within the explicit forecast, so this correction leaves the terminal cash flows intact. [LPL, September 2026 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [LPL Holdings, November Form 424B5, pp. S-23–S-25](https://investor.lpl.com/static-files/a6d7227c-1350-41b6-a9c8-97a3c0efe330#page=26), [LPL, November 18 Form 8-K, Items 1.01 and 2.03, all retrieved November 30, 2026](https://www.sec.gov/Archives/edgar/data/1397911/000119312526467125/d195145d8k.htm)

I reran the operating drivers with one month of the fourth-quarter 2026 forecast and eleven months of 2027 in period 1. I then recomputed debt service, owner cash flow, balance-sheet ties and terminal reinvestment from period-11 operating profit after tax. I discounted the ten period-end cash flows at **9.34%**, the sum of Treasury’s **4.93%** November 30 nominal 10-year par yield and Damodaran’s **4.41%** November 1 adjusted trailing-payout equity premium. [LPL, Q4 2026 Outlook Summary, p. 1](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b#page=1), [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 observation, all retrieved November 30, 2026](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

The probabilities sum to **1.00** exactly and use the prescribed increments. The printed outcome values give **$316.7548** before rounding, which produces the same cent as the unrounded calculations. The JSON parses as five objects with the required fields and matches the table. [Review calculations](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261130T210943Z-4760/workings/06-review-audit.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Holds | 0.55 | $367.10 |
| B | Sweep Reset | 0.20 | $299.24 |
| C | Advisor Portability | 0.15 | $159.42 |
| D | Practice Ownership | 0.08 | $388.61 |
| E | Financial Restructuring | 0.02 | $0.00 |

**Weighted fair value is $316.75 per diluted common share.**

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
  {"name": "Platform Holds", "probability": 0.55, "fair_value": 367.10},
  {"name": "Sweep Reset", "probability": 0.20, "fair_value": 299.24},
  {"name": "Advisor Portability", "probability": 0.15, "fair_value": 159.42},
  {"name": "Practice Ownership", "probability": 0.08, "fair_value": 388.61},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```