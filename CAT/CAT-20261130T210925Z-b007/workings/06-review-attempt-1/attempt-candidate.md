# Caterpillar Inc. (NYSE: CAT) — Review

**No corrections were required.** The final weighted fair value is **$406.07 per diluted share as of November 30, 2026**.

I reran all four outcomes from their recorded drivers. The opening balance, first-period timing, annual owner cash flows, balance sheets, terminal investment and all four sensitivities reproduced the prior results to the cent. Funding Break’s corrected unfloored recovery is −$37.83 per share, so common equity remains at $0.00. The 9.34% discount rate also reproduced from the November 30 Treasury yield of 4.93% and the November 1 implied equity premium of 4.41%. [Review calculation and JSON validation script](/C:/Users/Dylan/projects/company-reports/CAT/CAT-20261130T210925Z-b007/workings/06-review-reconciliation.ps1). [U.S. Treasury, November 30 daily par yield, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). [Aswath Damodaran, November 1 adjusted-payout equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

I reopened the applied findings’ sources on November 30, 2026.

- **R1 and R2.** The cash-flow statement supports restoring the modeled $45.214 million of noncash compensation to the November cash bridge. Note 18 and the receivables balances reproduce the $163 million transfer to wholesale finance credit. The effects on weighted value are **+$0.10** and **+$0.01**, respectively. [Caterpillar September 2026 Form 10-Q, cash-flow statement and Notes 4 and 18](https://barchart.websol.barchart.com/?accession_num=0000018230-26-000057&cik=18230&module=secFilings&override=1&symbol=CAT&type=HTML).
- **R3.** The segment outlook supports treating ordinary Construction and Resource volumes separately from repeat prime-power installations. Applying the shared machinery volume paths to W2 reproduced its **$485.35** value and the **−$2.27** weighted effect. [Caterpillar Q3 2026 earnings call, segment outlook, pp. 13–15](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf).
- **C1 and C2.** Oracle’s design substitution and NTT DATA’s 900 MW agreement support the five-point probability judgment in C1, which reproduced a **−$4.37** effect. CAT’s Compact rollout and planned investment support C2 as a condition in the existing Construction forecasts, with a **$0.00** effect. [Oracle, revised Project Jupiter power plan](https://www.oracle.com/news/announcement/public-review-opens-for-updated-project-jupiter-power-plan-2026-06-03/). [NTT DATA and Bloom Energy, November 5 agreement](https://www.bloomenergy.com/news/ntt-data-announces-agreement-with-bloom-energy-for-900-mw-of-onsite-power-generation-across-multiple-data-center-projects/). [Caterpillar, November 17 Compact transcript, pp. 2 and 7](https://s25.q4cdn.com/358376879/files/content_files/CAT-Compact-Experience-Fireside-Chat-Transcript.pdf). [Caterpillar, September 30 Sanford investment announcement](https://www.caterpillar.com/en/news/corporate-press-releases/h/caterpillar-to-invest-one-billion-in-north-carolina-to-expand-cat-compact-manufacturing-capacity.html).

The published change logs reconcile through the final outcomes. Probabilities sum to exactly **1.00** and meet the required increments. The printed rows produce **$406.0654**, which rounds to **$406.07**. The JSON parses as a four-object array and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Dealer Franchise | 0.60 | $398.01 |
| W2 | Prime Power | 0.30 | $485.35 |
| W3 | Open Aftermarket | 0.08 | $270.68 |
| W4 | Funding Break | 0.02 | $0.00 |

**Weighted fair value** $406.07

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Dealer Franchise", "probability": 0.60, "fair_value": 398.01},
  {"name": "Prime Power", "probability": 0.30, "fair_value": 485.35},
  {"name": "Open Aftermarket", "probability": 0.08, "fair_value": 270.68},
  {"name": "Funding Break", "probability": 0.02, "fair_value": 0.00}
]
```