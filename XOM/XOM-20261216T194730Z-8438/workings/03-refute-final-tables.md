| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | 97.66 | 97.66 |
| B | 46.29 | 46.29 |
| C | 143.19 | 143.19 |
| D | 86.91 | 86.91 |
| E | 98.18 | 98.18 |
| F | 0.00 | 0.00 |

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 114.20 | 85.43 | 95.97 | 101.49 |
| B | 53.96 | 40.83 | 45.43 | 49.59 |
| C | 167.52 | 125.03 | 140.78 | 147.58 |
| D | 99.71 | 77.12 | 85.05 | 90.64 |
| E | 115.03 | 85.75 | 96.36 | 101.35 |
| G | 85.69 | 64.19 | 71.92 | 76.51 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Replacement Supply | 0.40 | 97.85 |
| B | Demand Substitution | 0.20 | 46.48 |
| C | Constrained Supply | 0.20 | 143.38 |
| D | Stabroek Reset | 0.07 | 87.10 |
| E | Contracted Power | 0.02 | 98.37 |
| F | Balance Sheet Failure | 0.01 | 0.00 |
| G | Producer Competition | 0.10 | 73.46 |

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| F1 | A | 0.50 -> 0.50 | 97.66 -> 97.46 |
| F1 | B | 0.20 -> 0.20 | 46.29 -> 46.10 |
| F1 | C | 0.20 -> 0.20 | 143.19 -> 142.99 |
| F1 | D | 0.07 -> 0.07 | 86.91 -> 86.72 |
| F1 | E | 0.02 -> 0.02 | 98.18 -> 97.99 |
| F2 | A | 0.50 -> 0.40 | 97.46 -> 97.46 |
| F2 | G | 0.00 -> 0.10 | New -> 73.07 |
| F3 | A | 0.40 -> 0.40 | 97.46 -> 97.85 |
| F3 | B | 0.20 -> 0.20 | 46.10 -> 46.48 |
| F3 | C | 0.20 -> 0.20 | 142.99 -> 143.38 |
| F3 | D | 0.07 -> 0.07 | 86.72 -> 87.10 |
| F3 | E | 0.02 -> 0.02 | 97.99 -> 98.37 |
| F3 | G | 0.10 -> 0.10 | 73.07 -> 73.46 |

Weighted value from printed shares: 92.5224, or 92.52; probability: 1.00.

```json
[
  {"name": "Replacement Supply", "probability": 0.40, "fair_value": 97.85},
  {"name": "Demand Substitution", "probability": 0.20, "fair_value": 46.48},
  {"name": "Constrained Supply", "probability": 0.20, "fair_value": 143.38},
  {"name": "Stabroek Reset", "probability": 0.07, "fair_value": 87.10},
  {"name": "Contracted Power", "probability": 0.02, "fair_value": 98.37},
  {"name": "Balance Sheet Failure", "probability": 0.01, "fair_value": 0.00},
  {"name": "Producer Competition", "probability": 0.10, "fair_value": 73.46}
]
```
