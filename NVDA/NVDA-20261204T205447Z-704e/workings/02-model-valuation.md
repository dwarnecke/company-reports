# Final persistence, sensitivities and valuation

Rates r 9.70%, g 3.50%, annual end-of-period discounting. All five operating balance sheets balance to within $0.0000001B in each of 10 periods. Historical accounting ROIC FY25 189.8%, FY26 173.1%, and Cisco FY26 benchmark 20.75%. Detailed annual rows and one-at-a-time screen in 02-model-schedules.md and the five CSV exports.

| ID | P10 EBIT margin | Continuing protection | R | Terminal reinvestment / NOPAT | P5 revenue, P10 revenue |
|---|---:|---|---:|---:|---|
| A | 54.94% | CUDA and integrated rack/fabric | 17.00% | 20.59% | 677.78 / 1058.95 |
| B | 36.90% | No broad durable moat | 9.70% | 36.08% | 470.99 / 550.60 |
| C | 46.21% | CUDA and integrated rack/fabric in smaller market | 14.00% | 25.00% | 373.89 / 491.17 |
| D | 39.65% | CUDA and integrated rack/fabric in accessible core | 13.00% | 26.92% | 394.24 / 403.76 |
| E | 39.53% | No large enough durable new-deployment moat | 9.70% | 36.08% | 247.47 / 453.05 |

| ID | Base -100 bp | Base +100 bp | No new borrowing | P5 ratios held from P6 |
|---|---:|---:|---:|---:|
| A | 232.64 | 169.37 | 189.30 | 207.67 |
| B | 94.90 | 77.64 | 81.19 | 95.59 |
| C | 98.27 | 74.49 | 81.41 | 84.70 |
| D | 79.70 | 62.83 | 67.52 | 72.22 |
| E | 66.09 | 52.34 | 54.87 | 52.35 |
| F | 0 | 0 | 0 | 0 |

| ID | Name | Probability | Unfloored USD/share | Final USD/share |
|---|---|---:|---:|---:|
| A | Platform Standard | 0.40 | 195.93 | 195.93 |
| B | Substitutable Compute | 0.30 | 85.23 | 85.23 |
| C | Funding Retrenchment | 0.15 | 84.50 | 84.50 |
| D | Export Fragmentation | 0.10 | 69.97 | 69.97 |
| E | Foundry Interruption | 0.04 | 58.34 | 58.34 |
| F | Creditor Restructuring | 0.01 | -0.59 | 0.00 |
| | Weighted | 1.00 | | 125.94 |

Previous model weighted value with 105 GW and otherwise identical assumptions $130.0091. With 100 GW $125.9436, no probability changes. Script override for isolation: & .\02-model-dcf.ps1 -Mode Report -Override @{Market=105}.
