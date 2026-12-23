## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A | 231.03 | 285.00 |
| B | 335.78 | 364.69 |
| C | 142.93 | 232.25 |
| D | 187.61 | 248.45 |
| E | 169.19 | 235.79 |
| F | 202.98 | 259.22 |
| G | 175.37 | 233.50 |
| H | 236.59 | 290.28 |
| I | 231.33 | 285.87 |
| J | 0.00 | 0.00 |
| K | - | 228.95 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Rebased consensus | 956.76 | 116.72 | 10.66 |
| P1 | Weighted forecast, conditional on operating schedule | 957.93 | 87.24 | 7.97 |
| P1 | A Cloud Migration | 960.78 | 89.51 | 8.18 |
| P2 | Rebased consensus | 1,120.00 | 158.32 | 14.46 |
| P2 | Weighted forecast, conditional on operating schedule | 1,105.86 | 85.97 | 7.85 |
| P2 | A Cloud Migration | 1,120.86 | 96.91 | 8.85 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | 285.41 | 196.71 | 198.75 | 233.47 |
| B | 438.05 | 269.91 | 269.04 | 338.22 |
| C | 174.79 | 120.99 | 121.87 | 143.31 |
| D | 232.05 | 160.39 | 159.20 | 190.05 |
| E | 207.77 | 146.03 | 143.37 | 171.64 |
| F | 250.97 | 173.23 | 172.97 | 205.43 |
| G | 216.58 | 150.43 | 148.22 | 177.82 |
| H | 292.59 | 201.14 | 203.19 | 239.04 |
| I | 286.46 | 196.52 | 198.04 | 233.78 |
| K | 238.08 | 163.77 | 164.71 | 194.53 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 40% → 40% | 231.03 → 231.03 |
| F2 | A | 40% → 40% | 231.03 → 233.47 |
| F1 | B | 15% → 15% | 335.78 → 335.78 |
| F2 | B | 15% → 15% | 335.78 → 338.22 |
| F1 | C | 10% → 10% | 142.93 → 142.93 |
| F2 | C | 10% → 10% | 142.93 → 143.31 |
| F1 | D | 10% → 10% | 187.61 → 187.61 |
| F2 | D | 10% → 10% | 187.61 → 190.05 |
| F1 | E | 5% → 5% | 169.19 → 169.19 |
| F2 | E | 5% → 5% | 169.19 → 171.64 |
| F1 | F | 5% → 5% | 202.98 → 202.98 |
| F2 | F | 5% → 5% | 202.98 → 205.43 |
| F1 | G | 5% → 5% | 175.37 → 175.37 |
| F2 | G | 5% → 5% | 175.37 → 177.82 |
| F1 | H | 5% → 5% | 236.59 → 236.60 |
| F2 | H | 5% → 5% | 236.60 → 239.04 |
| F1 | I | 4% → 4% | 231.33 → 231.33 |
| F2 | I | 4% → 4% | 231.33 → 233.78 |
| F3 | A | 40% → 35% | 233.47 → 233.47 |
| F3 | K | 0% → 5% | — → 194.53 |
| F10 | A–I, K | As above | Base values unchanged. Discount-rate sensitivities recomputed. |

Weighted fair value **$224.56**

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Cloud Migration | 35% | 233.47 |
| B | Inference Standard | 15% | 338.22 |
| C | AI Funding Reversal | 10% | 143.31 |
| D | Marketplace Unbundling | 10% | 190.05 |
| E | Cloud Portability | 5% | 171.64 |
| F | Auction Repricing | 5% | 205.43 |
| G | Agent Checkout | 5% | 177.82 |
| H | Logistics Network | 5% | 239.04 |
| I | Satellite Connectivity | 4% | 233.78 |
| J | Funding Restructuring | 1% | 0.00 |
| K | Grid Rationing | 5% | 194.53 |

```json
[
  {"name": "Cloud Migration", "probability": 0.35, "fair_value": 233.47},
  {"name": "Inference Standard", "probability": 0.15, "fair_value": 338.22},
  {"name": "AI Funding Reversal", "probability": 0.10, "fair_value": 143.31},
  {"name": "Marketplace Unbundling", "probability": 0.10, "fair_value": 190.05},
  {"name": "Cloud Portability", "probability": 0.05, "fair_value": 171.64},
  {"name": "Auction Repricing", "probability": 0.05, "fair_value": 205.43},
  {"name": "Agent Checkout", "probability": 0.05, "fair_value": 177.82},
  {"name": "Logistics Network", "probability": 0.05, "fair_value": 239.04},
  {"name": "Satellite Connectivity", "probability": 0.04, "fair_value": 233.78},
  {"name": "Funding Restructuring", "probability": 0.01, "fair_value": 0.00},
  {"name": "Grid Rationing", "probability": 0.05, "fair_value": 194.53}
]
```
