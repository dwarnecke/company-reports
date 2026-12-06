# Refute corrections and closing checks

| ID | Finding | Weighted effect, USD/share |
|---|---|---:|
| F1 | Preserve fixed coupons until maturity | +0.07 |
| F2 | Calculate weighted value from printed outcome values | +0.01 |
| F3 | Move F common recovery from period 4 to period 6 | 0.00 |
| F4 | Reserve the cash dividend payable to December 2 holders | -0.25 |
| F5 | Incorporate company FY28 guidance in A, B and E where their assumptions permit | +2.21 |
| F6 | Include the Hugging Face closing consideration in period-one reinvestment | -0.40 |

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Period 5 ratios from period 6 |
|---|---:|---:|---:|---:|
| A | 235.42 | 172.05 | 191.96 | 210.40 |
| B | 97.10 | 79.76 | 83.28 | 97.74 |
| C | 97.73 | 73.95 | 80.84 | 84.15 |
| D | 79.15 | 62.28 | 66.94 | 71.67 |
| E | 66.90 | 53.12 | 55.63 | 53.15 |
| F | 0.00 | 0.00 | 0.00 | 0.00 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Standard | 0.40 | 198.66 |
| B | Substitutable Compute | 0.30 | 87.39 |
| C | Funding Retrenchment | 0.15 | 83.95 |
| D | Export Fragmentation | 0.10 | 69.42 |
| E | Foundry Interruption | 0.04 | 59.13 |
| F | Creditor Restructuring | 0.01 | 0.00 |

Printed row sum 127.580700 and rounded value 127.58. Probabilities sum to 1.00. The ordered verified JSON has exactly the requested three keys per row.

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| F1 | A | 0.40 -> 0.40 | 195.93 -> 195.97 |
| F1 | B | 0.30 -> 0.30 | 85.23 -> 85.30 |
| F1 | C | 0.15 -> 0.15 | 84.50 -> 84.62 |
| F1 | D | 0.10 -> 0.10 | 69.97 -> 70.08 |
| F1 | E | 0.04 -> 0.04 | 58.34 -> 58.50 |
| F3 | F | 0.01 -> 0.01 | 0.00 -> 0.00 (unfloored -0.59 -> -0.49) |
| F4 | A | 0.40 -> 0.40 | 195.97 -> 195.72 |
| F4 | B | 0.30 -> 0.30 | 85.30 -> 85.05 |
| F4 | C | 0.15 -> 0.15 | 84.62 -> 84.37 |
| F4 | D | 0.10 -> 0.10 | 70.08 -> 69.83 |
| F4 | E | 0.04 -> 0.04 | 58.50 -> 58.25 |
| F5 | A | 0.40 -> 0.40 | 195.72 -> 199.06 |
| F5 | B | 0.30 -> 0.30 | 85.05 -> 87.79 |
| F5 | E | 0.04 -> 0.04 | 58.25 -> 59.55 |
| F6 | A | 0.40 -> 0.40 | 199.06 -> 198.66 |
| F6 | B | 0.30 -> 0.30 | 87.79 -> 87.39 |
| F6 | C | 0.15 -> 0.15 | 84.37 -> 83.95 |
| F6 | D | 0.10 -> 0.10 | 69.83 -> 69.42 |
| F6 | E | 0.04 -> 0.04 | 59.55 -> 59.13 |
