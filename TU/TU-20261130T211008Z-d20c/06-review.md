# 06 Review — TELUS Corporation (NYSE: TU)

**The final weighted fair value is $8.85 per share as of November 30, 2026.** The recalculation found no further errors. The outcome values, probabilities, schedules and sensitivities carry forward as published. [06-review-telus.ps1](C:/Users/Dylan/projects/company-reports/TU/TU-20261130T211008Z-d20c/workings/06-review-telus.ps1)

I rebuilt the annual cash flows, checked the balance-sheet rolls, and recalculated terminal reinvestment and discounting at **9.34%**. The affected outcomes reproduced at **$9.736129 for W1, $6.182779 for W3, $11.311642 for W4 and $8.863140 for W5**, matching the values carried forward from Refute and Compare. All four sensitivities for each affected outcome also reproduced to the cent. [U.S. Treasury, November 30 daily par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran, November 1 implied U.S. equity premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [06-review-telus.ps1](C:/Users/Dylan/projects/company-reports/TU/TU-20261130T211008Z-d20c/workings/06-review-telus.ps1)

- **R1 and R2 reproduced.** The December interest correction reduces period-1 interest by $1.56 million for W3 and $0.78 million for W5. The closing entries transfer $25.10 million of net working capital in W1 and $2.05 million in W4 at the modeled closing dates. The respective effects on weighted value are **+$0.000146** and **−$0.002911** per share. [Model interest and closing entries](C:/Users/Dylan/projects/company-reports/TU/TU-20261130T211008Z-d20c/workings/03-model-telus.ps1:309)
- **C1 and C2 reproduced.** Québecor’s transaction presentation gives **230.6 million** diluted buyer shares and **C$10 million** of unconsolidated buyer investments. The corrections change W4’s stock allocation and closing equity, with respective effects of **−$0.002195** and **+$0.000296** per share on weighted value. [Québecor November 16 proposal, slides 10–11](https://m1.quebecor.com/20261116_Press_release_En_c05ce9f8f0.pdf#page=18)

Sources were reopened November 30, 2026. The six probabilities sum to **1.00** and each is a multiple of **0.05**. The prior change logs match the recomputed before-and-after values. Weighting the values as printed gives **$8.8505**, and weighting at full precision gives **$8.849779**. Both round to **$8.85**. The JSON below parses and matches all six table rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Portfolio Refocus | 0.35 | $9.74 |
| W2 | Integrated Repair | 0.20 | $10.33 |
| W3 | Access Reset | 0.20 | $6.18 |
| W4 | Québecor Combination | 0.15 | $11.31 |
| W5 | Health Recontracting | 0.05 | $8.86 |
| W6 | Creditor Restructuring | 0.05 | $0.00 |

**Weighted fair value — $8.85 per share**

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
  {"name": "Portfolio Refocus", "probability": 0.35, "fair_value": 9.74},
  {"name": "Integrated Repair", "probability": 0.20, "fair_value": 10.33},
  {"name": "Access Reset", "probability": 0.20, "fair_value": 6.18},
  {"name": "Québecor Combination", "probability": 0.15, "fair_value": 11.31},
  {"name": "Health Recontracting", "probability": 0.05, "fair_value": 8.86},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```