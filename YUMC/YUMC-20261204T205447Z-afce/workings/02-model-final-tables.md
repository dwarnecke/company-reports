# Valuation constants and final tests

Valuation date December 4, 2026. Unit USD millions except share count in millions and value in USD/share. Treasury December 3 official 10-year par 0.0508. Damodaran December 1 trailing 12 months adjusted payout premium 0.0462. r 0.0970. g 0.0250. Shares 335.321733. Excess assets 1732.9417678260869565217391305. L 1602/5426.

| ID | Margin P10 | R | Reinvestment / common NOPAT | r minus 100 bp | r plus 100 bp | No new borrowing | Pre-fade P6 ratios | Probability | Floored USD/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| G1 | 13.95% | 14.00% | 17.86% | 81.65 | 62.19 | 67.73 | 72.72 | 0.50 | 70.57 |
| G2 | 15.44% | 14.00% | 17.86% | 103.78 | 77.77 | 85.10 | 91.57 | 0.15 | 88.95 |
| G3 | 8.92% | 11.50% | 21.74% | 35.40 | 28.55 | 30.29 | 30.17 | 0.25 | 31.50 |
| G4 | 9.86% | 12.00% | 20.83% | 29.08 | 24.21 | 25.30 | 25.75 | 0.04 | 26.32 |
| G5 | 13.95% | 14.00% | 17.86% | 80.01 | 60.61 | 66.12 | 71.11 | 0.05 | 68.95 |
| D1 | — | — | — | 0.00 | 0.00 | 0.00 | 0.00 | 0.01 | 0.00 |
| Weighted | — | — | — | 70.41 | 53.90 | 58.52 | 62.22 | 1.00 | 61.00 |

| ID | Assumption | Final setting | Original screen weighted value at low/high input | Final screen weighted value at low/high input |
|---|---|---|---|---|
| N1 | Annual ticket-growth overlay, -1.20 to +1.20 pp | -0.30 pp | 53.65 / 69.38 | 55.33 / 71.33 |
| N2 | Period-10 labor ratio overlay, -1.30 to +1.50 pp | 0 pp | 65.03 / 56.71 | 64.70 / 56.73 |
| N3 | Period-10 food ratio overlay, -0.90 to +1.10 pp | 0 pp | 63.84 / 57.90 | 63.56 / 57.87 |
| N4 | Installed franchise mix overlay, -4 to +6 pp by period 10 | 0 pp, other franchise economics revised | 63.47 / 57.70 | 63.00 / 58.00 |
| N5 | Incremental sites, 0.89 to 1.13 times base | 1.00, updated build costs | 58.57 / 64.23 | 58.40 / 64.08 |
| N6 | Period-10 occupancy ratio overlay, -0.80 to +1.10 pp | 0 pp | 63.54 / 57.90 | 63.28 / 57.87 |

Original output is 02-model-screen-before.csv. Rerun the decimal audit from the working directory with .\02-model-dcf.ps1 -Mode All -WriteTables.
