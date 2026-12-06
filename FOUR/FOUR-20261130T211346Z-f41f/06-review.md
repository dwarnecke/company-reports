# 06 Review — Shift4 Payments, Inc. (NYSE: FOUR)

All five recomputed values match Compare to the cent as of November 30, 2026. Review found no further corrections. I reran Model’s operating drivers and independently rebuilt the amended cash taxes, debt movements, owner cash flows, terminal values and restructuring recovery. All 40 annual operating balance sheets tied, and all four sensitivities for each going concern reproduced Refute’s results. [06-review-verification.ps1](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261130T211346Z-f41f/workings/06-review-verification.ps1)

The discount rate remains exactly `0.0493 + 0.0441 = 0.0934`. P1 takes the December 2026 stub and eleven months of FY2027, with all cash discounted at period end. The recomputed Q4 network-net revenue estimate of $632.8m before Paramount falls within the issuer’s $625m–$640m guidance. Public sources were reopened November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) · [Aswath Damodaran, NYU Stern, November 1 implied premium, trailing adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Shift4, Q3 2026 Shareholder Letter, Q4 outlook](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm)

- **R1 and R2.** I checked the terminal financing adjustment by separately valuing opening principal, interest and principal movements. R1 reproduced a **−$0.3756** weighted effect. The credit agreement confirms the current springing secured-leverage test. Future lending limits remain scenario judgments. Toast’s 11.78% benchmark reproduces from reported EBIT and book equity, while Shift4’s segment disclosure provides no basis for extending the installed cohort’s switching protection to consolidated new capital. Setting terminal `R` to 9.34% in A, B and D reproduced R2’s **−$1.3496** effect. [Shift4, July 2026 Form 8-K, Exhibit 10.1, §6.15(a) and Revolving Facility Test Condition](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000040/form8-k7826ex101.htm) · [Toast, FY2025 Form 10-K, Item 8, balance sheets and statements of operations](https://www.sec.gov/Archives/edgar/data/1650164/000165016426000057/tost-20251231.htm) · [Shift4, Q3 2026 Form 10-Q, Note 18](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm)
- **R3 and R4.** The filed legacy amortization pool totals $2,586m. The forecast leaves $658.75m at P10 and exhausts it in P15 under the adopted runoff schedule. The finite tax adjustment reproduced **+$1.2727**. Using B’s held 14% working-capital coefficient raises its terminal working-capital component by $1.71m and lowers other investment by the same amount, leaving the value unchanged. [Shift4, Q3 2026 Form 10-Q, Note 12, estimated amortization](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm) · [Model working-capital calculation](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261130T211346Z-f41f/workings/03-model-dcf.ps1:353)
- **R5.** The two scheduled coupons on $633m at 0.50% total $3.165m. Rerunning P1 cash taxes reproduced a **−$0.0225** weighted effect. In E, the coupons reduce unfloored recovery from −$18.32 to −$18.35 per share, with common recovery still floored at zero. [Shift4, FY2025 Form 10-K, Item 8, Debt, Convertible Notes due 2027](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm)

All 16 Refute change-log entries reconcile. Compare adopted no further changes. The probabilities sum to exactly `1.00` and use Weigh’s permitted increments. The printed values give a weighted result of **$47.8975**, and the unrounded cash-flow values give **$47.897840**. Both round to $47.90. The JSON parsed successfully and matches all five printed rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Embedded Continuity | 0.45 | $56.07 |
| B | Retail Distribution | 0.20 | $82.92 |
| C | Processor Substitution | 0.20 | $11.94 |
| D | Refund Bypass | 0.10 | $36.94 |
| E | Capital Restructuring | 0.05 | $0.00 |

**Weighted fair value is $47.90 per Class A share.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Embedded Continuity", "probability": 0.45, "fair_value": 56.07},
  {"name": "Retail Distribution", "probability": 0.20, "fair_value": 82.92},
  {"name": "Processor Substitution", "probability": 0.20, "fair_value": 11.94},
  {"name": "Refund Bypass", "probability": 0.10, "fair_value": 36.94},
  {"name": "Capital Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```