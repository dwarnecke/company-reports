Opening: r=9.70%, L=0.8031042129, excess=1061.9495, WC=3434.620, PP&E=3847.707, IP=3718.217, net other=225, face debt=9,156
| ID | Modeled | Recomputed | Corrected | -100bp | +100bp | No new debt | Frozen ratios |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 134.70 | 134.70 | 123.49 | 144.54 | 107.70 | 118.25 | 122.27 |
| B | 104.03 | 104.03 | 96.51 | 111.91 | 84.91 | 93.00 | 96.14 |
| C | 77.09 | 77.09 | 70.41 | 78.89 | 63.53 | 67.28 | 69.97 |
| D | 102.97 | 102.97 | 95.44 | 111.21 | 83.61 | 90.65 | 94.49 |
| E | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| F | 91.64 | 91.64 | 85.51 | 98.93 | 75.41 | 82.07 | 85.35 |
Weighted before 104.554300; interest-only correction 100.903700; final 96.423600; E unfloored -2.25
| ID | Revenue P1 / P5 / P10 | P11 revenue | P11 EBIT | NOPAT | P11 NI | Investment | P10 closing debt | Old funding | New funding | New owner CF | New TV | PV terminal | Full old funding net leverage¹ |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 9506 / 13780 / 19318 | 19839 | 7958 | 6267 | 5750 | 1410 | 12138 | 1132 | 328 | 4668 | 66689 | 26423 | 4.73x |
| B | 9506 / 11712 / 14662 | 15058 | 5801 | 4568 | 4119 | 1028 | 10559 | 825 | 285 | 3377 | 48236 | 19112 | 4.72x |
| C | 9506 / 10302 / 12801 | 13146 | 4343 | 3420 | 2922 | 952 | 10556 | 765 | 285 | 2255 | 32208 | 12761 | 5.78x |
| D | 9506 / 11633 / 16242 | 16680 | 6075 | 4784 | 4245 | 1076 | 12017 | 865 | 324 | 3493 | 49899 | 19771 | 4.65x |
| F | 9506 / 11226 / 13958 | 14335 | 5110 | 4024 | 3555 | 905 | 10635 | 727 | 287 | 2937 | 41956 | 16624 | 4.68x |
¹ Implied steady-state debt under old flow divided by the growing EBITDA proxy. Ratio is an economic proxy for the covenant.
| Period | Model | Revenue | Net income | EPS | Other model details |
| 1 | Weighted | 9506.011 | 2509.037 | 6.175085 | conditional on the 0.99 probability with operating forecasts |
| 1 | B | 9506.011 | 2509.101 | 6.175242 | Interest 283.836; tax 656.957; EBIT 3449.894 |
| 2 | Weighted | 9968.131 | 2549.511 | 6.274697 | conditional on the 0.99 probability with operating forecasts |
| 2 | B | 10011.588 | 2611.092 | 6.426258 | Interest 315.888; tax 694.088; EBIT 3621.068 |
Change log with all original and corrected values from this script:
| F2 | A | 0.25 → 0.25 | 134.70 → 129.79 |
| F3 | A | 0.25 → 0.25 | 129.79 → 123.49 |
| F2 | B | 0.40 → 0.40 | 104.03 → 100.73 |
| F3 | B | 0.40 → 0.40 | 100.73 → 96.51 |
| F2 | C | 0.20 → 0.20 | 77.09 → 73.84 |
| F3 | C | 0.20 → 0.20 | 73.84 → 70.41 |
| F2 | D | 0.09 → 0.09 | 102.97 → 99.48 |
| F3 | D | 0.09 → 0.09 | 99.48 → 95.44 |
| F2 | F | 0.05 → 0.05 | 91.64 → 88.86 |
| F3 | F | 0.05 → 0.05 | 88.86 → 85.51 |
[
  {"name": "Franchise Renewal", "probability": 0.25, "fair_value": 123.49},
  {"name": "Core Retention", "probability": 0.40, "fair_value": 96.51},
  {"name": "Channel Displacement", "probability": 0.20, "fair_value": 70.41},
  {"name": "Portfolio Rotation", "probability": 0.09, "fair_value": 95.44},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00},
  {"name": "Pain Restriction", "probability": 0.05, "fair_value": 85.51}
]
