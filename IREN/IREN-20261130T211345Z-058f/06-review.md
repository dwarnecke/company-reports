# 06 Review — IREN Limited

**Weighted fair value is $7.77 per Nasdaq ordinary share as of November 30, 2026.** The outcome values and probabilities reconcile. The prior $7.76 total came from the full-precision model value of $7.76439455. The required calculation from the printed outcome rows is exactly **0.25 × $31.06 = $7.765**, which rounds to **$7.77** using the run’s cent-formatting convention.

## Recheck

I rebuilt A–D from the original drivers and recomputed interest, tax, owner cash flow and terminal value. The balance sheets and annual discount timing reconciled at **9.34%**, the sum of the November 30 Treasury yield of 4.93% and Damodaran’s November 1 implied premium of 4.41%. The five probabilities sum to exactly **1.00** in increments of 0.05. The prior change logs match the before-and-after values, and the final JSON parses and matches the five outcome rows. Sources were reopened November 30, 2026. [Review calculations and JSON checks](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261130T211345Z-058f/workings/06-review-recompute.ps1), [U.S. Treasury, November 30 daily par yields](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Damodaran, November 1 adjusted-payout equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1 holds.** The filed maturity dates and stated coupons support charging interest on the tranches outstanding at each period opening. P5 convertible interest is **$44.375 million**, down from the original **$55.440 million** calculation. The correction adds **$0.00189** per weighted share. Recomputed unfloored values for B, C and D are **−$18.31, −$15.43 and −$14.33**, respectively. [IREN FY26 Form 10-K, Note 23, convertible terms and carrying values](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm), [IREN FY27 Q1 Form 10-Q, Note 19](https://irisenergy.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817#page=34)
- **R2 holds.** Equinix’s benchmark measures stabilized site cash economics. IREN’s deployment example includes substantial GPU investment, and the cited evidence does not establish a 10.50% return on new terminal capital across A’s integrated portfolio. At **9.34%**, A’s P11 reinvestment is **$1.777 billion**, its terminal present value is **$20.287 billion**, and its equity value is **$31.057578 per share**. The terminal correction reduces weighted value by **$0.21712 per share** after R1. [Equinix Q3 2026 earnings presentation, p. 10](https://d1io3yog0oux5.cloudfront.net/_bd02bf9100234e184ff22866892b2105/equinix/db/2183/27073/earnings_presentation/Equinix_Q3_26_Earnings_Presentation_Final.pdf#page=10), [IREN Q1 FY27 presentation, pp. 7–9](https://iren.gcs-web.com/static-files/f80da6ea-9d04-489c-ba7f-52f4b38e6680#page=7)
- **C1 holds.** The CFO’s November 5 remarks support the approximately **$250 million** December-quarter AI Cloud revenue reference and **$50–60 million** sequential cash operating expense increase. The illustrative December allocation reconciles to P1 sales in each going concern, with zero effect on annual cash flows, discounting or value. [IREN November 5 earnings call, CFO prepared remarks](https://equibles.com/stocks/iren/documents/db4037fb-8a93-4a0c-8f5d-1d07cba87605), [KGI Singapore Research, November 6 IREN earnings section](https://www.kgieworld.sg/research/technical-analysis-6-november-2026/)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Power Advantage | 0.25 | $31.06 |
| B | Competitive Buildout | 0.35 | $0.00 |
| C | Capital Retrenchment | 0.25 | $0.00 |
| D | Hosting Pivot | 0.05 | $0.00 |
| E | Creditor Restructuring | 0.10 | $0.00 |

**Weighted fair value — $7.77 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The prior weighted total used unrounded model values, while the printed outcome rows sum to $7.765 and round to $7.77. [Compare outcome table](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261130T211345Z-058f/05-compare.md:127) | Confirmed, applied | +$0.01 displayed |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Power Advantage", "probability": 0.25, "fair_value": 31.06},
  {"name": "Competitive Buildout", "probability": 0.35, "fair_value": 0.00},
  {"name": "Capital Retrenchment", "probability": 0.25, "fair_value": 0.00},
  {"name": "Hosting Pivot", "probability": 0.05, "fair_value": 0.00},
  {"name": "Creditor Restructuring", "probability": 0.10, "fair_value": 0.00}
]
```