# Cadence Design Systems, Inc. — review stage

**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share values

## Conclusion

All four outcome valuations, the three refute-stage corrections and all four sensitivity sets recompute correctly. No outcome, probability, value or sensitivity requires correction.

One presentation error required a fix: the outcome values printed to cents produce a weighted value of:

`0.40 × $134.00 + 0.40 × $105.02 + 0.15 × $47.40 + 0.05 × $83.19 = $106.8775 → $106.88`

Refute and compare instead printed **$106.87**, which was the rounded result from the unrounded schedules, **$106.873904**. The review rule requires the weighted value to reproduce from the outcome table as printed, so the final displayed weighted fair value is **$106.88**. This changes no outcome or JSON value.

## Recalculation

The independently recomputed corrected constants are:

- `r = 4.91% + 4.41% = 9.32%`
- Excess assets: **$1,381.645200**
- Invested capital: **$8,126.847800**
- `L`: **32.401763449%**
- Diluted shares: **275.278 million**

Treasury’s November 24 row reports 4.91% in the 10-year column, and Damodaran’s November 1 entry reports a 4.41% trailing-12-month adjusted-payout ERP. ([U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 24, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” November 1 entry, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text). Retrieved November 24, 2026.)

Cadence’s filing supports the excess-asset correction: it reports **$10.530 million** of marketable equity securities, **$80.663 million** of mortgage- and asset-backed securities, and **$145.037 million** of long-term investments. The current securities are recorded within prepayments while their returns enter non-operating income, consistent with removing them from operating working capital when their income is excluded from forecast earnings. ([Cadence Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 12, lines 814–850 and fair-value table lines 889–902; Note 14, lines 956–972. Retrieved November 24, 2026.)

Independent recomputation from the outcome drivers produced:

- ID 1: **$133.995880377** versus prior **$133.995880**
- ID 2: **$105.016178833** versus prior **$105.016179**
- ID 3: **$47.397732148** versus prior **$47.397732**
- ID 4: **$83.188412317** versus prior **$83.188412**

All ten annual balance sheets balance to zero at decimal precision. Terminal values independently recomputed to **$50,397.184916**, **$36,433.456337**, **$12,456.886642** and **$27,896.761754**, respectively. No schedule changed, so none is reprinted.

The applied refute findings also reproduce:

- R1 discount-rate effect: **+$0.165747/share**, reported as +$0.166.
- R2 excess-asset and operating-balance-sheet effect: **+$0.127754/share**, reported as +$0.128.
- R3 no-positive-borrowing stress correction: **−$0.116439/share** probability-weighted, reported as −$0.116.

The original sensitivity set prohibited every borrowing flow, including repayments, at [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261124T202029Z-45fa/workings/03-model-dcf.ps1:215>). Refute correctly changed the rule to prohibit positive borrowing while preserving negative borrowing/debt repayment at [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261124T202029Z-45fa/workings/04-refute-recompute.ps1:217>).

## Validation

- Probabilities sum to **1.000000000000**, within `1e-9`.
- Every probability is in 0.05 increments.
- Every outcome has an ID, name, probability and value.
- Refute’s R1 and R2 change log includes all four changed outcome values; R3 includes all four corrected sensitivities.
- Compare adopted no discrepancies and made no outcome changes.
- The final JSON parses, contains exactly three permitted fields per outcome and matches the final table.
- The complete independent check is reproducible in [06-review-final.ps1](</C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261124T202029Z-45fa/workings/06-review-final.ps1>).

## Outcome table

| ID | Name | Probability | Per-share value |
|---:|---|---:|---:|
| 1 | Platform convergence | 0.40 | $134.00 |
| 2 | Core fortress | 0.40 | $105.02 |
| 3 | Workflow erosion | 0.15 | $47.40 |
| 4 | Regulatory retreat | 0.05 | $83.19 |

## Weighted fair value

**$106.88 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute and compare printed $106.87 from unrounded schedules, but the final outcome table’s cent-rounded values at [05-compare.md](</C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261124T202029Z-45fa/05-compare.md:180>) weight to $106.8775, which rounds to $106.88. | Confirmed; applied | +$0.01/share displayed |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---:|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---:|---:|---:|---:|---:|

```json
[
  {"name": "Platform convergence", "probability": 0.40, "fair_value": 134.00},
  {"name": "Core fortress", "probability": 0.40, "fair_value": 105.02},
  {"name": "Workflow erosion", "probability": 0.15, "fair_value": 47.40},
  {"name": "Regulatory retreat", "probability": 0.05, "fair_value": 83.19}
]
```