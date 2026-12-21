| ID | Prior model | Independently rebuilt prior method | Revised | P5 / P10 sales |
|---|---:|---:|---:|---|
| A | 42.88 | 42.88 | 38.84 | 7,754 / 9,532 |
| B | 65.57 | 65.57 | 59.44 | 8,801 / 12,717 |
| C | 9.39 | 9.39 | 7.37 | 5,707 / 6,218 |
| D | 17.73 | 17.73 | 14.80 | 6,783 / 8,061 |
| E | 0.00 | 0.00 | 0.00 | - |
| F | n/a | n/a | 31.39 | Exit at P2 |

| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Peak margin |
|---|---:|---:|---:|---:|
| A | 43.77 | 34.60 | 33.10 | 44.89 |
| B | 67.85 | 52.35 | 48.72 | 66.28 |
| C | 8.05 | 6.69 | 6.42 | 14.38 |
| D | 16.42 | 13.31 | 12.23 | 22.17 |
| E | 0.00 | 0.00 | 0.00 | 1.03 |
| F | 31.92 | 30.88 | 31.39 | 31.81 |

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| F1 DebtRoll | A | 0.40 -> 0.40 | 42.88 -> 40.41 |
| F1 DebtRoll | B | 0.20 -> 0.20 | 65.57 -> 61.41 |
| F1 DebtRoll | C | 0.25 -> 0.25 | 9.39 -> 8.27 |
| F1 DebtRoll | D | 0.10 -> 0.10 | 17.73 -> 15.76 |
| F2 TerminalTax | A | 0.40 -> 0.40 | 40.41 -> 40.17 |
| F2 TerminalTax | B | 0.20 -> 0.20 | 61.41 -> 61.19 |
| F2 TerminalTax | C | 0.25 -> 0.25 | 8.27 -> 7.37 |
| F2 TerminalTax | D | 0.10 -> 0.10 | 15.76 -> 14.80 |
| F3 MarginalReturn | A | 0.40 -> 0.40 | 40.17 -> 38.84 |
| F3 MarginalReturn | B | 0.20 -> 0.20 | 61.19 -> 59.44 |
| F4 Calendar | B | 0.20 -> 0.20 | 59.44 -> 59.44 |
| F4 Calendar | C | 0.25 -> 0.25 | 7.37 -> 7.37 |
| F4 Calendar | D | 0.10 -> 0.10 | 14.80 -> 14.80 |
| F11 Strategic Sale | A | 0.40 -> 0.35 | 38.84 -> 38.84 |
| F11 Strategic Sale | F | 0.00 -> 0.05 | n/a -> 31.39 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Fleet Repair | 0.35 | 38.84 |
| B | Partner Distribution Breakout | 0.20 | 59.44 |
| C | Customer Migration | 0.25 | 7.37 |
| D | Supplier Network Fracture | 0.10 | 14.80 |
| E | Distressed Recapitalization | 0.05 | 0.00 |
| F | Strategic Sale | 0.05 | 31.39 |

Weighted fair value 30.37

[
  {"name": "Core Fleet Repair", "probability": 0.35, "fair_value": 38.84},
  {"name": "Partner Distribution Breakout", "probability": 0.20, "fair_value": 59.44},
  {"name": "Customer Migration", "probability": 0.25, "fair_value": 7.37},
  {"name": "Supplier Network Fracture", "probability": 0.10, "fair_value": 14.80},
  {"name": "Distressed Recapitalization", "probability": 0.05, "fair_value": 0.00},
  {"name": "Strategic Sale", "probability": 0.05, "fair_value": 31.39}
]
