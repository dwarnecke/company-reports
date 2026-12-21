# Model decision tables

Valuation date 2026-12-16, rate 0.0946, growth 0.025, diluted shares 503.825325m, excess assets $543.44099879m, debt share zero. The weighted value is $1.990716. All full-precision schedules and sensitivity endpoints are in the accompanying CSVs.

## Persistence

| ID | Last period and margin | Margin basis | Moat after last period | R | Comparison |
|---|---|---|---|---:|---|
| A | 10, 20.74% | Cycle-normalized price, 4.5m U.S. lb and replacement fields | None | 9.46% | None |
| B | 10, 0.08% | Best retained fields and reduced overhead near break-even | None | 9.46% | None |
| C | 20, 43.24% | Resource restrictions and Canadian contribution after royalties | None | 9.46% | None |
| D | 10, 17.18% | Texas throughput, smaller corporate base and Wyoming exit | None | 9.46% | None |
| E | 20, 29.33% | Canada at replacement-grade output and stacked domestic fields | None | 9.46% | None |
| F | 20, 28.74% | U.S. mines and conversion at mature contract prices and utilization | None | 9.46% | None |

## Evidence endpoints and result

| ID | Assumption | Tested range | P-weighted price at low/high input | Final |
|---|---|---|---|---|
| N1 | U.S. output scale, A–F | 0.72–1.20 | $1.3680/$2.4290 | 1.00 |
| N2 | Central real price, A/D/E/F | $68–92 | $1.4009/$2.3383 | $83 |
| N3 | U.S. variable extraction cost, A–F | $22–34/lb | $2.2386/$1.4841 | $26/lb Wyoming, Texas and B adjustments |
| N4 | Restricted real price, C | $95–120 | $1.6969/$2.1861 | $110 |
| N5 | U.S. replacement field capital, A–F | $9–19/lb | $2.1724/$1.8090 | $14/lb |

## Sensitivities

| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Fixed ratios |
|---|---:|---:|---:|---:|
| A | 1.5357 | 1.2834 | 1.3941 | 0.8126 |
| B | 0.9114 | 0.9158 | 0.9137 | 0.5441 |
| C | 6.9904 | 4.8539 | 5.7824 | 6.6907 |
| D | 1.0141 | 0.9746 | 0.9918 | 0.6327 |
| E | 2.8094 | 1.9302 | 2.3092 | 2.7311 |
| F | 2.1361 | 1.4631 | 1.7514 | 2.0393 |
| G | 0 | 0 | 0 | 0 |

## Outcome values

| ID | Name | Probability | Value per share |
|---|---|---:|---:|
| A | New Mine Incentive | 0.35 | $1.3941 |
| B | Low-Cost Supply | 0.20 | $0.9137 |
| C | Restricted Supply | 0.15 | $5.7824 |
| D | Hub Access Lost | 0.10 | $0.9918 |
| E | Roughrider Sanctioned | 0.10 | $2.3092 |
| F | Conversion Funded | 0.07 | $1.7514 |
| G | Forced Restructuring | 0.03 | $0.0000 |

