# Model constants and final values

2026-12-04. Required return 0.0970 = 0.0508 December 3 Treasury 10-year nominal par + 0.0462 December 1 Damodaran TTM adjusted payout. g 0.035. 309.955589 million constant common shares. Excess assets USD 2,319.740652m, including modeled $31.700652m change from September 30. L = 2,516.762/2,191.832 = 1.1482458509593800984747006157. Marginal borrowing capped by the actual revolver through P3 with required payoff by P4; flat refinanced legacy debt at maturity removes new terminal funding.

| ID | Probability | Raw | Floored | r - 100 bp | r + 100 bp | No new loan draws | Pre-fade ratios |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 0.20 | 115.52 | 115.52 | 138.12 | 99.30 | 115.34 | 140.46 |
| B | 0.50 | 29.52 | 29.52 | 30.24 | 28.77 | 29.34 | 48.79 |
| C | 0.25 | 9.12 | 9.12 | 9.21 | 9.02 | 9.10 | 12.55 |
| D | 0.05 | (3.91) at liquidation | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |

Weighted USD per share 40.15. A terminal R 16.0%, reinvestment 21.875% of NOPAT. B and C R 9.70%, reinvestment 36.0824742268% of NOPAT. A pre-fade P5. B and C pre-fade P4. Historical FY25 ROIC 4.30%, TTM economic proxy after tax on latest reported-basis ending capital 18.30%.

Files 02-model-schedules.md and A, B, C CSVs reproduce forecasts and operating balance sheets. 02-model-ranges.csv holds each individual stress, 02-model-evidence.md summarizes updated inputs, and 02-model-dcf.ps1 reruns all cases and sensitivity ranges.

