# Refute table checks

The corrected model is 03-refute-recompute.ps1. The prior model remains available for comparison.
Amounts are USD billions unless quoted per share. Case schedules are 03-refute-schedule-A.csv through 03-refute-schedule-D.csv.

| ID | Name | Probability | Original per share | Corrected per share |
|---|---|---:|---:|---:|
| A | Franchise Compounding | 0.60 | 308.30 | 308.92 |
| B | Relationship Deepening | 0.20 | 367.75 | 368.37 |
| C | Deposit Disintermediation | 0.15 | 224.31 | 224.90 |
| D | Regulatory Retrenchment | 0.04 | 219.41 | 220.00 |
| E | Parent Resolution | 0.01 | 0.00 | 0.00 |

Weighted fair value from printed values is 301.561, or 301.56 per share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P6 |
|---|---:|---:|---:|---:|
| A | 372.47 | 263.23 | 265.18 | 279.30 |
| B | 449.28 | 310.44 | 314.34 | 327.79 |
| C | 268.27 | 193.64 | 188.10 | 205.76 |
| D | 261.60 | 189.98 | 186.40 | 192.74 |

| Period | Series | Revenue | Net income to common | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener, rebased | 216.12 | 66.80 | 25.11 |
| P1 | Probability-weighted corrected model | 200.09 | 58.25 | 21.90 |
| P1 | A | 202.05 | 58.82 | 22.11 |
| P2 | MarketScreener, rebased | 227.42 | 70.28 | 26.42 |
| P2 | Probability-weighted corrected model | 212.77 | 63.66 | 23.93 |
| P2 | A | 214.80 | 64.48 | 24.24 |

Source for consensus is MarketScreener Forecast Income Statement annual and quarterly tables, December 4, 2026. https://www.marketscreener.com/quote/stock/JPMORGAN-CHASE-CO-37468997/finances/

The P1 and P2 common-income gaps are 7.984510 and 5.799539. Scale accounts for 4.096428 and 3.788217. Basis and margin together account for 3.888082 and 2.011322. Public forecast component data do not identify a full basis bridge. See 03-refute-consensus.ps1 for the reconstruction and the historical participating-securities proxy.
