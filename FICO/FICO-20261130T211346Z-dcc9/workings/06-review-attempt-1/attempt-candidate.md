# 06 Review — Fair Isaac Corporation (NYSE FICO)

No review corrections were required. The independent rebuild reproduced all four outcome values, the Refute change log and all four sensitivities. Compare made no valuation changes. The probabilities total **1.00** exactly and use the permitted increments. The printed outcome rows sum to **$485.3974** per share before rounding, and the final JSON parses and matches those rows. [06-review-valuation.ps1](C:/Users/Dylan/projects/company-reports/FICO/FICO-20261130T211346Z-dcc9/workings/06-review-valuation.ps1)

**Opening balances.** R1’s $28.162 million unpaid repurchase obligation reconciles to the equity and cash-flow statements. The filing gives the amount in its supplemental disclosures, and the model removes it from aggregate operating accruals. R2’s $4.097 million net tax benefit reconciles to the $15.600 million settlement deferred tax asset and the $11.503 million investment-sale deferred tax liability. The two corrections reduced weighted value by **$1.53** and increased it by **$0.19** per share, respectively. Corrected net excess assets were **$115.557 million**. These are derived amounts. [Fair Isaac, FY2026 Form 10-K, pp. 57 and 59–60 and Notes 6 and 12, retrieved November 30, 2026](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

**Timing, terminal value and recovery.** The rebuild used period-end cash flows from November 30, 2027 through November 30, 2036 and a **9.34%** discount rate, comprising the **4.93%** November 30 Treasury par yield and **4.41%** November implied equity risk premium. It verified 210 operating balance-sheet reconciliations across the original, corrected and sensitivity runs. R3 correctly values interest on level refinanced principal as a level perpetuity in the no-new-borrowing sensitivity. R4 correctly discounts restructuring recovery and divides by diluted shares before applying the floor. D’s base recovery was **−$62.76 per share** before flooring, and both rate sensitivities also floored to zero. [U.S. Treasury, November 30 nominal 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, November 1 trailing-12-month adjusted-payout premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Original model formulas](C:/Users/Dylan/projects/company-reports/FICO/FICO-20261130T211346Z-dcc9/workings/03-model-dcf.ps1)

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Standard Holds | 0.50 | $663.63 |
| B | Lender Substitution | 0.40 | $350.67 |
| C | Bureau Squeeze | 0.08 | $166.43 |
| D | Financial Restructuring | 0.02 | $0.00 |

**Weighted fair value — $485.40 per share as of November 30, 2026.**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Standard Holds", "probability": 0.50, "fair_value": 663.63},
  {"name": "Lender Substitution", "probability": 0.40, "fair_value": 350.67},
  {"name": "Bureau Squeeze", "probability": 0.08, "fair_value": 166.43},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```