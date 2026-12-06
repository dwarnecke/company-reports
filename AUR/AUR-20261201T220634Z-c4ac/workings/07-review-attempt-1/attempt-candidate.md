**Aurora Innovation’s reviewed fair value is $0.21 per Nasdaq Class A share as of December 1, 2026.** The recalculation reproduced Refute’s values, and Compare adopted no outside discrepancies. No corrections were needed.

I rebuilt A, B and C from the original operating drivers, applied Reinforce’s mileage change and Refute’s tax correction, and recalculated annual owner cash flow, year-end discounting, terminal reinvestment and the finite tax offsets. The resulting unfloored values were **$0.818298227** for A, **−$1.178854444** for B and **−$0.196662959** for C. I also checked D’s two-year recovery, which reproduced **$0.033615086** per share. The prior change logs account for every affected outcome. [PowerShell review calculations](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220634Z-c4ac/workings/07-review-check.ps1)

- **N5, paid utilization.** McLane’s pilot supports repeat freight on dense lanes. Its reported mileage lacks a fleet-year denominator and a billed-mile split. Werner’s empty-mile data support allowing for that distinction. The revised **220,000 / 214,407** paid miles per truck remain judgments for A and B. The change reproduced a **−$0.103203635 per-share** effect on weighted value. [Aurora and McLane, May 6 commercial agreement, pilot results and operating cadence](https://ir.aurora.tech/news-events/press-releases/detail/138/aurora-and-mclane-company-partner-to-bring-autonomous-trucks-to-u-s-restaurant-supply-chain), [Werner, FY2025 Form 10-K, Item 7, One-Way Truckload statistics](https://www.sec.gov/Archives/edgar/data/793074/000079307426000071/wern-20251231.htm). Retrieved December 1, 2026.
- **R1, federal business-credit limit.** The statute applies the 25% residual to regular tax above **$25,000**, under the model’s retained zero tentative minimum tax assumption. The correction reproduced a **+$0.000000305 per-share** effect on weighted value. [U.S. House Office of the Law Revision Counsel, 26 U.S.C. §38(c)(1)](https://uscode.house.gov/us/usc/t26/s38/), [Aurora, FY2025 Form 10-K, Note 11, federal credit carryforwards](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). Retrieved December 1, 2026.

The probabilities sum to **1.00** exactly and follow the 0.05 increments. The printed values produce **$0.2110** before rounding, and the full-precision values produce **$0.211297574**. Both round to **$0.21**. The JSON parses and matches the table’s names, probabilities and cent-rounded values.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Differentiated Autonomy | 0.25 | $0.82 |
| B | Competitive Autonomy | 0.35 | $0.00 |
| C | Regional Freight | 0.20 | $0.00 |
| D | Distressed Exit | 0.20 | $0.03 |

**Weighted fair value $0.21 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Differentiated Autonomy", "probability": 0.25, "fair_value": 0.82},
  {"name": "Competitive Autonomy", "probability": 0.35, "fair_value": 0.00},
  {"name": "Regional Freight", "probability": 0.20, "fair_value": 0.00},
  {"name": "Distressed Exit", "probability": 0.20, "fair_value": 0.03}
]
```