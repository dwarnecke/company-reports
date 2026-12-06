# Charter Communications | Review

**The corrected fair value is $293.25 per Nasdaq Class A share as of November 30, 2026.** The review found no errors requiring a change to the outcome table, probabilities or sensitivities.

I recomputed all four outcomes from their drivers and checked the opening cash and debt bridge, period-end discounting, terminal reinvestment and the restructuring waterfall. All 30 annual operating balance sheets reconciled within $0.000001 million. The unfloored values reproduced to **−$92.41** for C and **−$66.31** for D. All 16 sensitivity results and all 28 prior change-log rows matched. [Review calculation and JSON validation](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261130T210927Z-f8c0/workings/06-review-check.ps1)

The reopened sources support Refute’s preferred-payment timing, opening revolver rate, debt maturity dates, coupon treatment and interest-deduction correction. The $48 million Cox October payment remains an estimate based on the filed accrual and contractual distribution date. C’s modeled lending ceiling still binds at the terminal boundary, and its rate sensitivities use the shocked return on new capital during the capex fade. [Charter, Q3 2026 Form 10-Q, Notes 6, 7 and 9](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm), [Charter Holdings LLC Agreement, §5.4](https://www.sec.gov/Archives/edgar/data/1091667/000114036126033909/ef20080687_ex10-4.htm), [FRED, November 27 SOFR observation](https://fred.stlouisfed.org/data/SOFR), [Charter, Q3 debt schedule, pp. 1–7](https://charter.gcs-web.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318), [Charter, FY2025 Form 10-K, Note 9](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [Charter Operating, October 21 Form S-4, debt schedules](https://ir.charter.com/static-files/277438c4-5fb9-41f5-9b10-34b9c6acdf30#page=97), [IRS, Instructions for Form 8990](https://www.irs.gov/instructions/i8990)

Compare’s streaming-cost and FCF adjustments reproduced as presentation differences with zero valuation effect. The FCC spectrum approval and SpaceX deployment plan support treating satellite-mobile competition as a condition within A–C. Sources were retrieved November 30, 2026. [Charter, November 6 earnings release, pp. 6–8 and FCF reconciliation](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm), [FCC, May 12 spectrum transfer decision summary](https://docs.fcc.gov/public/attachments/DOC-421651A1.pdf#page=1), [SpaceX, October 8 Starlink Mobile update](https://www.spacex.com/updates/starship-mars-2025)

The probabilities sum to exactly 1.00 in permitted increments. The printed rows give \(0.20(616.21)+0.45(377.79)+0.30(0)+0.05(0)=293.2475\), which rounds to **$293.25**. The unrounded rerun gives $293.2467673 and rounds to the same cent. The JSON parses and matches all four rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Convergence Takes Hold | 0.20 | $616.21 |
| B | Local Scale Holds | 0.45 | $377.79 |
| C | Access Commoditizes | 0.30 | $0.00 |
| D | Debt Restructuring | 0.05 | $0.00 |

**Weighted fair value** $293.25 per share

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
  {"name": "Convergence Takes Hold", "probability": 0.20, "fair_value": 616.21},
  {"name": "Local Scale Holds", "probability": 0.45, "fair_value": 377.79},
  {"name": "Access Commoditizes", "probability": 0.30, "fair_value": 0.00},
  {"name": "Debt Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```