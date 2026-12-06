# Build-A-Bear Workshop, Inc. (NYSE: BBW) — Review

**The November 30, 2026 fair value is $37.41 per share.** The independent recalculation reproduced both Refute corrections, all five outcome values and all four published sensitivities for each going-concern outcome. Compare made no valuation changes. No further fixes were needed. [06-review-valuation.ps1](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261130T210935Z-3ef3/workings/06-review-valuation.ps1)

**R1, opening cash.** The filed cash-flow reconciliation supports treating stock compensation as noncash in the pre-cutoff bank-cash estimate. The income statement separately identifies net interest income. Using the model’s existing stub and rates, I reproduced $0.90300 million of estimated noncash compensation and $0.14602 million of estimated after-tax interest. These raise estimated usable cash from $9.97748 million to $11.02650 million and increase weighted value by **$0.08337 per share**. Both additions remain estimates for the August-to-November stub. [Build-A-Bear August 1, 2026 Form 10-Q, Statements of Operations and Cash Flows and Note 6, retrieved November 30, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm)

**R2, opening working capital.** The filed comparative balance sheets give operating noncash working capital of $51.234 million at August 2, 2025, $54.159 million at November 1, 2025 and $51.290 million at January 31, 2026. Applying the model’s 30% November allocation gives a $2.0643 million book movement. The cash-flow analogue independently gives $3.8335 million. Using each on its respective basis reproduces revised opening book working capital of $62.4933 million and reduces period 1 owner cash by $1.7692 million in each going-concern outcome. The effect is **−$0.12860 per share** on weighted value. The actual November 2026 balance was unreported at the cutoff. [Build-A-Bear August 1, 2026 Form 10-Q, comparative balance sheets and cash flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [November 1, 2025 Form 10-Q, balance sheet and cash flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774925037492/bbw20251101_10q.htm) · [FY2025 Form 10-K, Item 8, balance sheet and cash flows, all retrieved November 30, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm)

The rebuild used the 61-day FY2026 spending stub and 304-day FY2027 spending stub for period 1, discounted ten annual owner cash flows at 9.34%, and recomputed terminal investment from \(g/R\) and period 11 NOPAT. All 40 operating balance sheets reconciled. The rebuilt A–D values were $48.10221, $49.73282, $11.86073 and $14.79747 per share. The separate restructuring waterfall reproduced −$0.51805 per share before the equity floor. The eight R1 and R2 change-log entries reconciled to the cent. [U.S. Treasury, November 30 daily par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, November 1 adjusted-payout implied premium, both retrieved November 30, 2026](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

The five probabilities sum to exactly 1.00 and satisfy the Weigh step rules. The printed inputs give **$37.4050**, which rounds half up to **$37.41**. The full-precision result is **$37.40678**, which also rounds to $37.41. The JSON array parses and matches the table’s names, probabilities and cent values.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workshop Core | 0.50 | $48.10 |
| B | Partner Expansion | 0.20 | $49.73 |
| C | Workshop Erosion | 0.25 | $11.86 |
| D | Wholesale Pivot | 0.03 | $14.80 |
| E | Financial Restructuring | 0.02 | $0.00 |

**Weighted fair value** $37.41 per share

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
  {"name": "Workshop Core", "probability": 0.50, "fair_value": 48.10},
  {"name": "Partner Expansion", "probability": 0.20, "fair_value": 49.73},
  {"name": "Workshop Erosion", "probability": 0.25, "fair_value": 11.86},
  {"name": "Wholesale Pivot", "probability": 0.03, "fair_value": 14.80},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```