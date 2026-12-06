# 06 Review | Fidelity National Information Services

**Final fair value is $48.52 per NYSE common share as of November 30, 2026.** All review checks passed. The outcome values, probabilities and sensitivities required no corrections.

I rebuilt A, B and C from the original operating drivers, then independently recalculated owner cash flow, period-end discounting, terminal reinvestment and terminal value. The 9.34% discount rate uses the November 30 Treasury 10-year par yield of 4.93% and Damodaran’s November 1 implied premium of 4.41%. The corrected values before rounding were $60.353488, $61.301735 and $26.725319, respectively. Each matches Refute and Compare to the cent, and all four sensitivities for each outcome also reproduced. D’s unfloored recovery was −$8.574383 per share, which floors to zero. [Review calculations](/C:/Users/Dylan/projects/company-reports/FIS/FIS-20261130T211346Z-3182/workings/06-review-recompute.ps1), [U.S. Treasury, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, November 1 trailing-12-month adjusted-payout premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

I reopened the sources for each applied finding on November 30, 2026.

- **R1.** The filing supports approximately $5.6 billion of expected deductible goodwill from the January 2026 acquisition. The 15-year statutory schedule and 21% federal rate give $78.4 million per full year and $6.533 million for December 2040. Valuing each remaining deduction separately, including avoided borrowing and after-tax interest, reproduced the weighted uplift of **$0.17 per share**. All three before-and-after entries reconcile. [FIS, September 2026 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), [FIS, FY2025 Form 10-K, Note 17](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), [26 USC §197(a) and (d)(1)(A)](https://uscode.house.gov/us/usc/119-120/t26/s197/).
- **R2.** September Note 3 uses ASC 805, and the separate February exhibit uses Article 11. The combined trailing comparator still recalculates as $10,181 million plus $3,468 million, or $13,649 million. The source correction has **$0.00** valuation effect. [FIS, September 2026 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), [FIS, February 24 Form 8-K/A, Exhibit 99.2, Basis of Presentation](https://www.sec.gov/Archives/edgar/data/1136893/000119312526065244/d14290dex992.htm), [FIS, February 24 Form 8-K, Exhibit 99.1, Exhibit A](https://www.sec.gov/Archives/edgar/data/1136893/000119312526065257/d78935dex991.htm).
- **C1.** Splitit confirms an issuer checkout integration planned for early 2027. Its separate Jack Henry integration and the absence of disclosed FIS fees or live volumes support treating it as evidence for the existing cross-sell path. Both Compare log entries reconcile, with **$0.00** valuation effect. [Splitit, November 17 FIS announcement](https://news.splitit.com/2026-11-17-Splitit-and-FIS-Bring-Bank-Issued-Credit-to-the-Point-of-Purchase), [Splitit, September 9 Jack Henry announcement](https://news.splitit.com/2026-09-09-Splitit-Joins-the-Jack-Henry-R-Fintech-Integration-Network).

The probabilities sum to **1.00** exactly and meet Weigh’s increment rules. The displayed values recompute as `0.60 × 60.35 + 0.07 × 61.30 + 0.30 × 26.73 + 0.03 × 0.00 = 48.520`. The JSON was parsed and checked against all four rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Installed Base | 0.60 | $60.35 |
| B | Shared Bank Rails | 0.07 | $61.30 |
| C | Modular Displacement | 0.30 | $26.73 |
| D | Creditor Restructuring | 0.03 | $0.00 |

**Weighted fair value** **$48.52 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Installed Base", "probability": 0.60, "fair_value": 60.35},
  {"name": "Shared Bank Rails", "probability": 0.07, "fair_value": 61.30},
  {"name": "Modular Displacement", "probability": 0.30, "fair_value": 26.73},
  {"name": "Creditor Restructuring", "probability": 0.03, "fair_value": 0.00}
]
```