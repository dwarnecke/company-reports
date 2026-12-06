# Gildan Activewear Inc. | 06 Review

The review corrects the weighted total from **$44.69 to $44.70 per NYSE GIL common share** as of November 30, 2026. Refute and Compare weighted the unrounded outcome values. Using the per-share values printed in the final table gives \(0.60(56.72)+0.20(34.35)+0.15(25.30)+0.05(0.00)=44.697\), which rounds to **$44.70**.

The valuation rerun reproduced all four per-share values, including the zero recovery in D. Refute and Compare made no numerical changes to the outcomes. The probabilities match Weigh’s assignments, sum to exactly 1.000000000 and use 0.05 increments. The final JSON parsed and matched the table’s names, probabilities and per-share values. [Review reconciliation script](C:/Users/Dylan/projects/company-reports/GIL/GIL-20261130T210941Z-9cdc/workings/06-review-reconcile.ps1)

R2 was the sole applied finding before Review. Gildan’s FY2026 guidance includes the Barbados integration subsidy, and the interim filing reports $43.7 million through September without isolating a Q4 amount. That supports R2’s qualification of the Q4 guidance residual and its $0.00 valuation effect. Both sources were reopened on November 30, 2026. [Gildan Q3 2026 earnings release, 2026 Outlook, p. 5](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm), [Gildan Q3 2026 financial statements, note 9(e), p. 63](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Scale | 0.60 | $56.72 |
| B | Retail Retrenchment | 0.20 | $34.35 |
| C | Wholesale Displacement | 0.15 | $25.30 |
| D | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value · $44.70 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The Refute and Compare totals used unrounded outcome values, yielding $44.69, while the printed rows required for Review weight to $44.70. [Refute outcome table](C:/Users/Dylan/projects/company-reports/GIL/GIL-20261130T210941Z-9cdc/04-refute.md), [Compare outcome table](C:/Users/Dylan/projects/company-reports/GIL/GIL-20261130T210941Z-9cdc/05-compare.md) | Confirmed, applied | +$0.01 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated Scale", "probability": 0.60, "fair_value": 56.72},
  {"name": "Retail Retrenchment", "probability": 0.20, "fair_value": 34.35},
  {"name": "Wholesale Displacement", "probability": 0.15, "fair_value": 25.30},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```