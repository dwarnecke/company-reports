| ID | Horizon | P1 EBIT % | P2 EBIT % | P2 to P5 incremental EBIT on sales | P3 / P4 / P5 hardware sales | Last sales growth % | Last EBIT % | Last cash R&D % | Last SBC % | Last capex % | Terminal NOPAT | Terminal NI | Terminal investment | Terminal net borrowing | Terminal owner cash | Terminal value | Explicit PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 20 | 29.32% | 29.88% | 36.58% | - | 3.89% | 34.00% | 26.06% | 8.30% | 3.70% | 9.084 | 8.803 | 1.987 | 0.648 | 7.465 | 120.397 | 30.171 | 18.901 |
| B | 20 | 27.21% | 27.70% | 32.30% | - | 4.12% | 33.56% | 25.66% | 8.40% | 4.30% | 10.057 | 9.723 | 1.956 | 0.638 | 8.405 | 135.569 | 30.814 | 21.283 |
| C | 10 | 26.18% | 25.41% | 23.33% | - | 4.78% | 27.17% | 29.47% | 8.50% | 3.40% | 2.399 | 2.244 | 0.865 | 0.282 | 1.661 | 26.795 | 9.054 | 10.617 |
| D | 10 | 25.96% | 26.50% | 39.86% | - | 5.17% | 31.84% | 27.28% | 8.30% | 3.70% | 3.759 | 3.601 | 0.877 | 0.286 | 3.010 | 48.548 | 12.211 | 19.235 |
| F | 10 | 27.01% | 26.65% | 30.60% | - | 4.97% | 29.38% | 28.03% | 8.50% | 3.60% | 3.040 | 2.882 | 0.819 | 0.267 | 2.330 | 37.584 | 10.746 | 14.892 |

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener, rebased | 7.270 | 1.614 | $5.85 |
| P1 | Probability-weighted model | 7.189 | 1.416 | $5.13 |
| P1 | A Qualified Flow | 7.273 | 1.493 | $5.41 |
| P2 | MarketScreener, rebased | 8.306 | 1.990 | $7.21 |
| P2 | Probability-weighted model | 8.292 | 1.667 | $6.04 |
| P2 | A Qualified Flow | 8.391 | 1.770 | $6.42 |

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +0.1204 | Not computable | -0.0006 | Not computable separately. With basis, +0.1210 |
| P2 | +0.2194 | Not computable | -0.0180 | Not computable separately. With basis, +0.2374 |

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $223.25 | $153.65 | $174.71 | $183.50 |
| B | $238.45 | $161.75 | $184.72 | $186.26 |
| C | $87.40 | $67.39 | $69.18 | $75.38 |
| D | $142.46 | $101.69 | $111.62 | $117.67 |
| F | $116.18 | $84.37 | $91.03 | $96.38 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Qualified Flow | 0.55 | $182.63 |
| B | Paid System Platform | 0.20 | $193.60 |
| C | Portable Toolchain | 0.10 | $76.07 |
| D | China Separation | 0.09 | $118.75 |
| F | Rival Standard | 0.05 | $97.70 |
| E | Balance Sheet Failure | 0.01 | $0.00 |

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| F1 | A | 0.55 -> 0.55 | $182.88 -> $182.67 |
| F1 | B | 0.20 -> 0.20 | $193.84 -> $193.63 |
| F1 | C | 0.10 -> 0.10 | $76.34 -> $76.12 |
| F1 | D | 0.09 -> 0.09 | $119.02 -> $118.80 |
| F1 | F | 0.05 -> 0.05 | $97.96 -> $97.74 |
| F2 | A | 0.55 -> 0.55 | $182.67 -> $182.63 |
| F2 | B | 0.20 -> 0.20 | $193.63 -> $193.60 |
| F2 | C | 0.10 -> 0.10 | $76.12 -> $76.07 |
| F2 | D | 0.09 -> 0.09 | $118.80 -> $118.75 |
| F2 | F | 0.05 -> 0.05 | $97.74 -> $97.70 |

Weighted from printed rows 162.595800 -> 162.385500 -> 162.346000. Effects -0.2103 / -0.0395. Probability 1.00. JSON verified.

[
  {"name": "Qualified Flow", "probability": 0.55, "fair_value": 182.63},
  {"name": "Paid System Platform", "probability": 0.20, "fair_value": 193.60},
  {"name": "Portable Toolchain", "probability": 0.10, "fair_value": 76.07},
  {"name": "China Separation", "probability": 0.09, "fair_value": 118.75},
  {"name": "Rival Standard", "probability": 0.05, "fair_value": 97.70},
  {"name": "Balance Sheet Failure", "probability": 0.01, "fair_value": 0.00}
]
