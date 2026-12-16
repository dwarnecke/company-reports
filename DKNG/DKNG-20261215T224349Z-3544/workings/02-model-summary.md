# DraftKings model handoff

Valuation dated December 15, 2026. Treasury par curve ten-year 4.84% as of December 15, Damodaran December 1 trailing 12 months adjusted payout implied ERP 4.62%, sum 0.0946. Perpetuity 3.5%. 545.378090 million gross award-diluted Class A shares. Excess USD 0.859029bn. Book debt share 1.33283669 from 2.193480 / 1.645723 using the latest filed balance sheet. Effective lending caps apply to positive explicit-period draws. The terminal calculation follows the raw book ratio as requested, making the no-new-borrowing test particularly informative.

| ID | Name | Probability | Value/share | Discount -100bp | Discount +100bp | Zero net borrowing | Prefade ratios |
|---|---|---:|---:|---:|---:|---:|---:|
| A | State-Led Growth | 0.45 | 32.195 | 40.181 | 26.660 | 22.048 | 29.408 |
| B | Integrated Exchanges | 0.25 | 67.407 | 84.574 | 55.505 | 45.411 | 64.682 |
| C | Exchange Displacement | 0.20 | 16.845 | 21.110 | 13.898 | 10.970 | 14.717 |
| D | Core Retrenchment | 0.07 | 8.071 | 10.219 | 6.597 | 4.795 | 7.284 |
| E | Financial Restructuring | 0.03 | 0.000 | 0 | 0 | 0 | 0 |

Probability-weighted value USD 35.273 per Class A share. E's unfloored value is −1.846 per share. Four going-concern margins at P10 are 17.47%, 24.82%, 13.41% and 8.27%. Return on new capital is r in each case. Terminal normalized NOPAT reinvestment fraction 3.5%/9.46%. Rerun with .\02-model-dcf.ps1 -Tables.
