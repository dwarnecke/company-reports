# Independent reproduction and corrections

| Outcome | Modeled value | Rebuilt before findings | Corrected value |
|---|---:|---:|---:|
| B01 | 140.14 | 140.14 | 133.43 |
| B02 | 244.23 | 244.23 | 215.23 |
| B03 | 55.68 | 55.68 | 51.71 |
| B04 | 82.25 | 82.25 | 77.71 |
| B05 | 118.83 | 118.83 | 115.89 |
| B06 | 140.12 | 140.12 | 132.91 |
| B07 | 2.73 | 2.73 | 2.73 |

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| F1 | B01 | 0.40 -> 0.40 | 140.14 -> 133.72 |
| F1 | B02 | 0.20 -> 0.20 | 244.23 -> 239.37 |
| F1 | B03 | 0.15 -> 0.15 | 55.68 -> 51.95 |
| F1 | B04 | 0.10 -> 0.10 | 82.25 -> 77.96 |
| F1 | B05 | 0.09 -> 0.09 | 118.83 -> 116.13 |
| F1 | B06 | 0.05 -> 0.05 | 140.12 -> 133.21 |
| F2 | B01 | 0.40 -> 0.40 | 133.72 -> 133.49 |
| F2 | B02 | 0.20 -> 0.20 | 239.37 -> 239.33 |
| F2 | B03 | 0.15 -> 0.15 | 51.95 -> 51.76 |
| F2 | B04 | 0.10 -> 0.10 | 77.96 -> 77.76 |
| F2 | B05 | 0.09 -> 0.09 | 116.13 -> 115.93 |
| F2 | B06 | 0.05 -> 0.05 | 133.21 -> 132.97 |
| F3 | B02 | 0.20 -> 0.20 | 239.33 -> 215.29 |
| F4 | B01 | 0.40 -> 0.40 | 133.49 -> 133.43 |
| F4 | B02 | 0.20 -> 0.20 | 215.29 -> 215.23 |
| F4 | B03 | 0.15 -> 0.15 | 51.76 -> 51.71 |
| F4 | B04 | 0.10 -> 0.10 | 77.76 -> 77.71 |
| F4 | B05 | 0.09 -> 0.09 | 115.93 -> 115.89 |
| F4 | B06 | 0.05 -> 0.05 | 132.97 -> 132.91 |

| Finding | Effect on weighted value per share |
|---|---:|
| F1 | -5.12 |
| F2 | -0.18 |
| F3 | -4.81 |
| F4 | -0.05 |

| ID | Research P5 / P10 | Corrected P5 / P10 | Deviation P5 / P10 |
|---|---:|---:|---:|
| B01 | 800 / 1200 | 892.0 / 1229.5 | 11.5% / 2.5% |
| B02 | 950 / 1550 | 1043.4 / 1693.0 | 9.8% / 9.2% |
| B03 | 610 / 800 | 657.8 / 821.8 | 7.8% / 2.7% |
| B04 | 700 / 955 | 729.5 / 954.6 | 4.2% / 0.0% |
| B05 | 665 / 910 | 729.7 / 968.4 | 9.7% / 6.4% |
| B06 | 825 / 1275 | 910.7 / 1293.7 | 10.4% / 1.5% |

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus, re-based | 630.95 | 183.37 | 14.72 |
| 1 | Weighted model, conditional on going concern | 615.64 | 113.14 | 9.08 |
| 1 | B01 Integrated Adaptation | 617.52 | 113.96 | 9.15 |
| 2 | Consensus, re-based | 779.35 | 227.70 | 18.28 |
| 2 | Weighted model, conditional on going concern | 663.75 | 102.02 | 8.19 |
| 2 | B01 Integrated Adaptation | 675.30 | 106.63 | 8.56 |

Period 1 EBIT margins (%) consensus 34.00, weighted model 23.99, and B01 24.01.
Period 2 EBIT margins (%) consensus 34.85, weighted model 20.61, and B01 21.03.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| B01 | 161.81 | 113.47 | 116.32 | 75.39 (P1) |
| B02 | 273.55 | 174.87 | 187.13 | 218.01 (P17) |
| B03 | 57.53 | 47.27 | 42.91 | 47.96 (P1) |
| B04 | 88.76 | 69.32 | 65.34 | 53.10 (P1) |
| B05 | 137.02 | 100.92 | 104.85 | 61.71 (P1) |
| B06 | 161.61 | 112.76 | 115.40 | 77.13 (P1) |
| B07 | 2.81 | 2.66 | 2.73 | N/A |

**Weighted fair value per diluted share: $129.05**

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| B01 | Integrated Adaptation | 0.40 | 133.43 |
| B02 | Merchant TPU Standard | 0.20 | 215.23 |
| B03 | Intent Migration | 0.15 | 51.71 |
| B04 | Access Opens | 0.10 | 77.71 |
| B05 | Capacity Unwind | 0.09 | 115.89 |
| B06 | Robotaxi Scale | 0.05 | 132.91 |
| B07 | Commitment Default | 0.01 | 2.73 |
