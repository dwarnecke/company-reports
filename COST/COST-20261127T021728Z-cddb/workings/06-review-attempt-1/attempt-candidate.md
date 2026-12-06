# COST review — valuation date November 26, 2026

No errors require fixing. The final probability-weighted fair value remains **$299.59 per share** `[D]`. No schedules are reprinted because no schedule changed.

The independent review calculation is in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/COST/COST-20261127T021728Z-cddb/workings/06-review-final-check.ps1). It uses `[decimal]` arithmetic, repeated discount-factor multiplication and a separately implemented owner-cash-flow engine.

## Recalculation

The review reproduced the corrections’ source-derived inputs:

- Filed first-quarter revenue weights are 22.094594% for the U.S., 22.368778% for Canada and 22.597615% for Other International `[S/D]`. Sources reopened: Costco fiscal-2026 Form 10-Q, segment table p. 15, and fiscal-2026 Form 10-K, Note 11 p. 63, retrieved November 26, 2026. [10-Q](https://www.sec.gov/Archives/edgar/data/909832/000090983225000169/cost-20251123.htm), [10-K](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm).
- Opening net noncurrent operating assets recompute to `$2,697 + $4,133 − ($192 + $2,414) − ($2,962 − $1,319) = $2,581`, or 0.851382% of revenue `[S/D]`. Source reopened: Form 10-K balance sheet p. 39 and Note 5 pp. 52–53.
- Costco’s release states an exact $30 dividend per share, payable December 4 to holders of record November 24 `[S]`. This supports compare finding C1’s date alignment but changes no outcome value. Source reopened: Costco, “Declares $30 Special Cash Dividend,” November 10, 2026, paragraph 1, retrieved November 26, 2026. [Company release](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Declares-30-Special-Cash-Dividend-and-Reauthorizes-Stock-Repurchase-Program/default.aspx).

Independent outcome results:

- **O1:** explicit-period PV $68,053.011 plus terminal PV $110,314.659 plus $1 excess assets equals $178,368.670; divided by 443.603349 million shares gives **$402.090450**, reproducing refute’s $402.090450 `[D]`. Period-11 net investment independently equals $3,588.628.
- **O2:** `$59,188.754 + $82,531.379 + $1 = $141,721.133`; divided by shares gives **$319.477149**, reproducing $319.477149 `[D]`. Period-11 net investment is $3,473.257.
- **O3:** `$26,898.413 + $29,941.461 + $1 = $56,840.874`; divided by shares gives **$128.134456**, reproducing $128.134456 `[D]`. Period-11 net investment is $1,843.580.
- **O4:** gross recovery remains $46,830.600, unfloored common recovery is negative $25.009865 per share, and the value remains floored at **$0.00** `[D]`.

Each terminal investment reproduced `(g/R) × period-11 NOPAT`. Cash flows were discounted at period end through ten repeated 9.26% discount factors.

## Applied-finding audit

- R1’s independently reproduced weighted effect is **−$0.626504**, matching the reported −$0.63.
- R2’s independently reproduced incremental effect is **−$2.160276**, matching the reported −$2.16.
- Their combined effect is **−$2.786779**, taking the original $302.372657 to $299.585878.
- C1’s exact $30 date adjustment affects only outside-value comparability; its model effect remains $0.00.

Every outcome changed by R1 or R2 appears in the refute change log. Compare changed no outcome or probability.

## Final controls

- Probability sum: **1.000000000000**.
- All probabilities remain in 0.05 steps.
- Every outcome has an ID, name, probability and value.
- Weighted value from printed figures:  
  `0.30×$402.09 + 0.50×$319.48 + 0.15×$128.13 + 0.05×$0.00 = $299.5865`, which rounds to **$299.59**.
- Full-precision weighted value: **$299.585878**.
- All prior sensitivities independently reproduced.
- The final JSON parsed successfully, contains exactly `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Flywheel Extension | 0.30 | $402.09 |
| O2 | Durable Maturity | 0.50 | $319.48 |
| O3 | Moat Erosion | 0.15 | $128.13 |
| O4 | Franchise Shock | 0.05 | $0.00 |

**Weighted fair value: $299.59 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Flywheel Extension", "probability": 0.30, "fair_value": 402.09},
  {"name": "Durable Maturity", "probability": 0.50, "fair_value": 319.48},
  {"name": "Moat Erosion", "probability": 0.15, "fair_value": 128.13},
  {"name": "Franchise Shock", "probability": 0.05, "fair_value": 0.00}
]
```