# Bath & Body Works | Review

**Weighted fair value is $35.49 per NYSE common share as of November 30, 2026.** The independent rebuild reproduced all five outcome values to the cent and all 12 Refute change-log entries. Compare adopted no changes. Review found no errors requiring correction.

The rebuild used the approved channel growth, cost, reinvestment and financing drivers. It reconciled trailing revenue of $7,193 million, GAAP operating income of $1,154 million and net income of $742 million. For A–D, it rebuilt each annual owner cash flow, checked that every operating balance sheet balanced, and verified terminal reinvestment as \(g/R\) times period-11 NOPAT. It discounted the cash flows at 9.34%, using the November 30 Treasury yield of 4.93% and Damodaran’s November 1 adjusted-payout premium of 4.41%. The E recovery calculation yielded −$11.16 per share before the zero floor. Sources were retrieved November 30, 2026. [BBWI FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) · [BBWI FY2026 Q3 Form 10-Q, consolidated statements and Notes 1, 3 and 7–9](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm) · [U.S. Treasury, November 30 par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Damodaran, November 1 implied equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1, refinancing coupons.** The note terms support the June 15, 2029 and July 15, 2037 maturities. Applying each modeled successor coupon from maturity reproduced the weighted effect of **−$0.0246 per share**. [L Brands 2019 prospectus, Maturity, Interest, Form and Denomination](https://www.sec.gov/Archives/edgar/data/1476451/000114036119010661/nt10001626x2_424b5.htm) · [L Brands 2016 prospectus, Existing Indebtedness](https://www.sec.gov/Archives/edgar/data/1476451/000119312516621050/d201426d424b5.htm)
- **R2, period-one timing.** The issuer’s fiscal calendar gives 61 days to the FY2026 close, 273 days in the first 39 weeks of FY2027 and 31 days through November 30, 2027. Including October 31 reproduced **+$0.1818 per share**. [BBWI FY2026 Q3 Form 10-Q, Note 1, Fiscal Year](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm)
- **R3, facility fees.** The disclosed balances and rates imply $2.3355 million per 360 days at modeled utilization. Charging the fees through the scheduled expiry and deducting the after-tax November accrual from excess assets reproduced **−$0.0258 per share**. [BBWI FY2026 Q3 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm) · [BBWI May 2025 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/701985/000095010325006354/dp229149_8k.htm) · [Credit agreement, Exhibit 10.1, Fees](https://www.sec.gov/Archives/edgar/data/701985/000095010325006354/dp229149_ex1001.htm)

The probabilities sum to exactly 1.00 and satisfy Weigh’s increments. Weighting the displayed per-share values gives $35.4864, which rounds to $35.49. The unrounded rebuild gives $35.4867267. The JSON parsed and matched every outcome name, probability and per-share value in the table. [06-review-recompute.ps1](<C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261130T211033Z-11c0/workings/06-review-recompute.ps1>)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Owned Retail Renewal | 0.35 | $51.83 |
| B | Partner Channel Pivot | 0.15 | $43.68 |
| C | Store Demand Erosion | 0.45 | $22.59 |
| D | Supply Moat Loss | 0.04 | $15.71 |
| E | Creditor Restructuring | 0.01 | $0.00 |

**Weighted fair value per share** **$35.49**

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
  {"name": "Owned Retail Renewal", "probability": 0.35, "fair_value": 51.83},
  {"name": "Partner Channel Pivot", "probability": 0.15, "fair_value": 43.68},
  {"name": "Store Demand Erosion", "probability": 0.45, "fair_value": 22.59},
  {"name": "Supply Moat Loss", "probability": 0.04, "fair_value": 15.71},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```