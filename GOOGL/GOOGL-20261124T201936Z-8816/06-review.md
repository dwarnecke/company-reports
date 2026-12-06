# Alphabet Inc. (GOOGL) — Review

The corrected probability-weighted fair value is **$170.22 per share**, versus $170.21 after Compare. Two calculation errors were fixed; outcome definitions and probabilities are unchanged.

`S` = sourced, `D` = derived, and `J` = judgment. Monetary schedules are USD billions except per-share amounts. Sources were reopened November 24, 2026. Decimal arithmetic, repeated-multiplication discount factors, balance checks, sensitivities, and JSON validation are reproduced in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261124T201936Z-8816/workings/06-review-recompute.ps1).

## Constants and baseline checks

`r = 9.33% D = 4.92% S + 4.41% S`. Treasury reports 4.92% for the ten-year par yield on November 23, 2026; Damodaran reports a 4.41% trailing-twelve-month adjusted-payout implied US equity premium on November 1, 2026. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 23 row and ten-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, *Equity Risk Premiums*, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 24, 2026.

The known calculation `1/(1+10%)² = 0.826446` passed using decimal repeated multiplication.

Corrected capital inputs are:

- Operating invested capital: **$468.975450bn D**.
- Debt share `L`: **26.892239242% D**.
- Preferred dividend paid before valuation: **$0.300781bn D**.
- Excess assets: **$326.729369bn D/J**.
- Constant diluted shares: **12.368bn**.
- Valuation date: **November 24, 2026**.
- First-period end: **November 24, 2027**.

## Fixes

### V1 — Legal-accrual copying error

The model used `$13.800bn` for accrued fines and settlements. Alphabet reported **$13.807bn**. Correcting the seven-million-dollar difference:

- raises operating invested capital from `$468.968450bn` to `$468.975450bn`;
- lowers `L` from `26.892640646%` to `26.892239242%`; and
- lowers excess assets from `$326.736369bn` to `$326.729369bn`.

The exact weighted effect is **−$0.000860 per share**. It does not independently change an outcome’s value to the displayed cent, although it affects the exact schedules and sensitivities. **S/D** [Alphabet, *Q3 2026 Form 10-Q*, Note 7, accrued fines and settlements, p. 28](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved November 24, 2026.

### V2 — Period-one day-count error

The prior schedule used `38/365` of Q4 2026 and `327/365` of FY2027. From November 24, 2026 to November 24, 2027 there are:

- `37 D` days after valuation through December 31, 2026; and
- `328 D` days from January 1 through November 24, 2027.

The corrected bridge is therefore `37/365 + 328/365`. This changes all period-one revenues and the period-one capex overlay. The C2 capex target becomes:

`37/365 × $272.188bn + 328/365 × $250.000bn = $252.249195bn D/J`

versus `$252.309984bn`. The exact weighted effect is **+$0.014561 per share**. This is a calendar-arithmetic correction based on the model’s stated valuation date and first-period end, independently reproduced using PowerShell date subtraction.

## Applied-finding audit

All earlier applied findings remain supported after those fixes:

- **R1:** The filing supports the reported debt, equity, cash, investments, tax liabilities and legal accrual used in the capital bridge. Its weighted effect reproduced at **−$3.088248**. V1 corrects only the legal-accrual precision. [Alphabet Q3 2026 Form 10-Q, balance sheet p. 4 and Notes 3, 6, 7 and 11](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).
- **R2:** Every original period-10 net-investment ratio was below its own `(g/R) × NOPAT` requirement. The capex-balancing fades and their **−$4.986103** weighted effect reproduced. Alphabet reported nine-month capex of `$131.953bn`; the fade itself remains an internal model correction, not guidance. [Alphabet Q3 2026 Form 10-Q, cash flows p. 9 and capital-expenditure discussion pp. 55–57](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).
- **R3:** The November 15 preferred cash dividend preceded the November 24 valuation date. The contractual `$19.250bn × 6.25% / 4` deduction and **−$0.024319** weighted effect reproduced. [Alphabet, *Alphabet Announces Dividend on Series A and Series B Mandatory Convertible Preferred Stock*, October 22, 2026, dividend amount and payment date](https://abc.xyz/investor/news/news-details/2026/Alphabet-Announces-Dividend-on-Series-A-and-Series-B-Mandatory-Convertible-Preferred-Stock-2026-FUVJcWKE7H/default.aspx).
- **C2:** Management retained `$195–205bn` of 2026 capex guidance and expected 2027 capex to increase significantly. The `$250bn` 2027 figure remains explicitly a **J**, not management guidance. Before the review fixes, C2’s **−$1.408828** weighted effect reproduced. [Alphabet, *2026 Q3 Earnings Call*, CFO outlook, capex discussion](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/).

No applied change rests on the value it produces.

## Recomputed values

| ID | Compare value | After V1 | Final after V2 | Total exact change |
|---|---:|---:|---:|---:|
| O1 | $226.034518 | $226.033606 | $226.052899 | +$0.018381 |
| O2 | $76.653119 | $76.652407 | $76.639007 | −$0.014112 |
| O3 | $203.488921 | $203.487972 | $203.531749 | +$0.042828 |
| O4 | $154.781968 | $154.781092 | $154.805706 | +$0.023737 |
| O5 | $107.251589 | $107.250807 | $107.243025 | −$0.008565 |
| O6 | $190.493176 | $190.492270 | $190.502754 | +$0.009577 |
| O7 | $196.092023 | $196.091163 | $196.107562 | +$0.015539 |
| Probability-weighted | $170.209965 | $170.209104 | **$170.223665** | **+$0.013700** |

All operating balance sheets balance with zero arithmetic error. No equity floor binds.

## Corrected schedules

### O1 — Embedded AI

| P | Revenue | OI | NI common | D&A | Capex | WC inv. | Other reinv. | Borrowing | Owner CF | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 554.879 | 169.231 | 130.854 | 41.616 | 252.249 | 27.744 | 5.549 | 65.597 | (47.475) | 0.914662 | (43.423) |
| 2 | 637.680 | 200.427 | 153.732 | 57.391 | 210.434 | 19.130 | 6.377 | 48.016 | 23.198 | 0.836607 | 19.408 |
| 3 | 721.684 | 230.664 | 177.076 | 75.777 | 202.072 | 18.042 | 7.217 | 40.756 | 66.278 | 0.765212 | 50.717 |
| 4 | 805.756 | 259.381 | 199.452 | 88.633 | 189.759 | 16.115 | 8.058 | 33.696 | 107.849 | 0.699911 | 75.485 |
| 5 | 885.846 | 284.327 | 218.431 | 93.014 | 178.063 | 13.288 | 7.087 | 28.351 | 141.358 | 0.640182 | 90.495 |
| 6 | 960.367 | 307.012 | 235.772 | 96.037 | 169.517 | 11.524 | 7.683 | 24.926 | 168.010 | 0.585550 | 98.378 |
| 7 | 1,028.704 | 327.395 | 251.373 | 97.727 | 166.668 | 10.287 | 7.201 | 23.243 | 188.187 | 0.535580 | 100.789 |
| 8 | 1,091.487 | 346.237 | 265.788 | 98.234 | 161.018 | 8.732 | 7.640 | 21.287 | 207.919 | 0.489875 | 101.854 |
| 9 | 1,146.732 | 359.284 | 275.581 | 97.472 | 164.012 | 8.027 | 8.027 | 22.211 | 215.198 | 0.448070 | 96.424 |
| 10 | 1,194.757 | 374.439 | 287.046 | 95.581 | 165.510 | 8.363 | 8.363 | 23.304 | 223.694 | 0.409833 | 91.677 |
| P11 / terminal | — | — | 298.329 | — | — | — | 90.122 net investment | 24.236 | 232.442 | — | TV 4,361.021; PV 1,787.289 |

PV of periods 1–10 is `$681.804bn`; adding terminal PV of `$1,787.289bn` and excess assets produces `$2,795.822bn` of common equity, or **$226.05 per share**.

### O2 — Agent Displacement

| P | Revenue | OI | NI common | D&A | Capex | WC inv. | Other reinv. | Borrowing | Owner CF | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 522.729 | 127.299 | 96.890 | 39.205 | 177.728 | 15.682 | 4.182 | 42.594 | (18.903) | 0.914662 | (17.290) |
| 2 | 554.436 | 119.477 | 89.002 | 49.899 | 144.153 | 5.544 | 4.435 | 28.031 | 12.799 | 0.836607 | 10.707 |
| 3 | 563.177 | 103.808 | 75.889 | 56.318 | 101.372 | (5.632) | 4.505 | 11.813 | 43.775 | 0.765212 | 33.497 |
| 4 | 563.047 | 91.113 | 65.777 | 56.305 | 70.431 | (5.630) | 3.941 | 3.345 | 56.685 | 0.699911 | 39.674 |
| 5 | 559.899 | 83.608 | 59.577 | 50.391 | 56.090 | (2.799) | 3.919 | 1.834 | 54.592 | 0.640182 | 34.949 |
| 6 | 562.402 | 83.466 | 59.394 | 44.992 | 53.579 | 0.000 | 3.937 | 3.368 | 50.239 | 0.585550 | 29.417 |
| 7 | 568.357 | 86.423 | 61.667 | 42.627 | 57.039 | 1.705 | 3.978 | 5.404 | 46.976 | 0.535580 | 25.159 |
| 8 | 578.793 | 90.507 | 64.778 | 40.516 | 61.032 | 2.894 | 4.052 | 7.385 | 44.702 | 0.489875 | 21.898 |
| 9 | 597.418 | 98.320 | 70.837 | 41.819 | 66.036 | 4.182 | 4.182 | 8.762 | 47.018 | 0.448070 | 21.068 |
| 10 | 621.315 | 106.678 | 77.288 | 43.492 | 71.839 | 4.349 | 4.349 | 9.962 | 50.205 | 0.409833 | 20.576 |
| P11 / terminal | — | — | 80.381 | — | — | — | 38.528 net investment | 10.361 | 52.215 | — | TV 979.637; PV 401.487 |

PV of periods 1–10 is `$219.655bn`; common equity is `$947.871bn`, or **$76.64 per share**.

### O3 — Compute Platform

| P | Revenue | OI | NI common | D&A | Capex | WC inv. | Other reinv. | Borrowing | Owner CF | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 566.839 | 155.487 | 119.722 | 42.513 | 252.249 | 45.347 | 8.503 | 70.884 | (72.980) | 0.914662 | (66.752) |
| 2 | 670.828 | 179.912 | 136.922 | 60.375 | 254.915 | 40.250 | 10.062 | 65.846 | (42.084) | 0.836607 | (35.208) |
| 3 | 771.585 | 205.259 | 155.655 | 84.874 | 254.623 | 30.863 | 11.574 | 57.062 | 0.531 | 0.765212 | 0.406 |
| 4 | 861.071 | 226.704 | 171.547 | 103.329 | 243.088 | 25.832 | 11.194 | 47.542 | 42.303 | 0.699911 | 29.608 |
| 5 | 946.144 | 254.412 | 192.258 | 113.537 | 231.444 | 23.654 | 11.354 | 41.122 | 80.466 | 0.640182 | 51.513 |
| 6 | 1,032.636 | 283.258 | 214.124 | 123.916 | 224.006 | 20.653 | 11.359 | 35.525 | 117.547 | 0.585550 | 68.830 |
| 7 | 1,119.544 | 311.455 | 235.669 | 128.748 | 211.857 | 16.793 | 11.195 | 29.877 | 154.447 | 0.535580 | 82.719 |
| 8 | 1,199.786 | 337.787 | 255.908 | 131.976 | 205.816 | 14.397 | 11.998 | 26.955 | 182.629 | 0.489875 | 89.465 |
| 9 | 1,268.614 | 361.137 | 273.840 | 126.861 | 195.180 | 12.686 | 12.686 | 25.196 | 205.345 | 0.448070 | 92.009 |
| 10 | 1,326.783 | 379.305 | 287.638 | 119.410 | 180.657 | 13.268 | 13.268 | 23.607 | 223.462 | 0.409833 | 91.582 |
| P11 / terminal | — | — | 299.067 | — | — | — | 91.293 net investment | 24.551 | 232.324 | — | TV 4,358.802; PV 1,786.379 |

PV of periods 1–10 is `$404.172bn`; common equity is `$2,517.281bn`, or **$203.53 per share**.

### O4 — Capacity Trap

| P | Revenue | OI | NI common | D&A | Capex | WC inv. | Other reinv. | Borrowing | Owner CF | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 560.295 | 143.213 | 109.780 | 42.022 | 252.249 | 39.221 | 5.603 | 68.589 | (76.682) | 0.914662 | (70.138) |
| 2 | 648.379 | 142.975 | 107.087 | 58.354 | 259.352 | 32.419 | 6.484 | 64.515 | (68.299) | 0.836607 | (57.139) |
| 3 | 723.687 | 140.736 | 103.523 | 79.606 | 246.053 | 21.711 | 7.237 | 52.546 | (39.326) | 0.765212 | (30.093) |
| 4 | 781.387 | 138.646 | 100.517 | 101.580 | 202.242 | 7.814 | 7.814 | 31.273 | 15.501 | 0.699911 | 10.849 |
| 5 | 823.123 | 146.157 | 105.461 | 115.237 | 137.995 | (16.462) | 4.116 | 2.800 | 97.850 | 0.640182 | 62.642 |
| 6 | 859.014 | 175.167 | 128.857 | 111.672 | 108.641 | (8.590) | 2.577 | (2.432) | 135.468 | 0.585550 | 79.323 |
| 7 | 896.505 | 212.968 | 159.564 | 98.616 | 103.364 | 0.000 | 2.690 | 2.000 | 154.127 | 0.535580 | 82.547 |
| 8 | 935.427 | 243.168 | 183.953 | 84.188 | 116.105 | 4.677 | 2.806 | 10.596 | 155.149 | 0.489875 | 76.003 |
| 9 | 972.844 | 269.251 | 204.695 | 77.828 | 129.334 | 6.810 | 2.919 | 16.467 | 159.927 | 0.448070 | 71.658 |
| 10 | 1,011.758 | 287.671 | 219.014 | 75.882 | 143.435 | 7.082 | 3.035 | 20.887 | 162.231 | 0.409833 | 66.487 |
| P11 / terminal | — | — | 227.573 | — | — | — | 80.778 net investment | 21.723 | 168.518 | — | TV 3,161.697; PV 1,295.767 |

PV of periods 1–10 is `$292.141bn`; common equity is `$1,914.637bn`, or **$154.81 per share**.

### O5 — Court Unbundling

| P | Revenue | OI | NI common | D&A | Capex | WC inv. | Other reinv. | Borrowing | Owner CF | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 534.952 | 142.361 | 109.090 | 40.121 | 192.583 | 21.398 | 5.350 | 48.193 | (21.926) | 0.914662 | (20.054) |
| 2 | 583.821 | 143.808 | 108.506 | 52.544 | 180.984 | 11.676 | 5.838 | 39.251 | 1.801 | 0.836607 | 1.507 |
| 3 | 609.118 | 139.445 | 104.142 | 63.957 | 158.371 | 6.091 | 6.091 | 28.666 | 26.213 | 0.765212 | 20.058 |
| 4 | 627.153 | 135.541 | 100.536 | 68.987 | 135.833 | 0.000 | 6.272 | 19.663 | 47.081 | 0.699911 | 32.953 |
| 5 | 647.057 | 135.743 | 99.984 | 67.941 | 118.525 | 1.941 | 5.824 | 15.691 | 57.326 | 0.640182 | 36.699 |
| 6 | 670.408 | 139.950 | 102.819 | 67.041 | 107.106 | 3.352 | 5.363 | 13.118 | 67.157 | 0.585550 | 39.324 |
| 7 | 697.960 | 149.292 | 109.908 | 62.816 | 102.146 | 4.886 | 5.584 | 13.392 | 73.501 | 0.535580 | 39.366 |
| 8 | 727.954 | 158.031 | 116.499 | 61.876 | 96.772 | 5.096 | 5.096 | 12.125 | 83.536 | 0.489875 | 40.922 |
| 9 | 760.261 | 167.427 | 123.668 | 60.821 | 98.473 | 5.322 | 5.322 | 12.988 | 88.360 | 0.448070 | 39.591 |
| 10 | 790.672 | 174.786 | 129.155 | 59.300 | 99.714 | 5.535 | 5.535 | 13.845 | 91.517 | 0.409833 | 37.507 |
| P11 / terminal | — | — | 134.314 | — | — | — | 53.542 net investment | 14.399 | 95.170 | — | TV 1,785.558; PV 731.780 |

PV of periods 1–10 is `$267.872bn`; common equity is `$1,326.382bn`, or **$107.24 per share**.

### O6 — Autonomy Network

| P | Revenue | OI | NI common | D&A | Capex | WC inv. | Other reinv. | Borrowing | Owner CF | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 547.201 | 163.602 | 126.295 | 41.040 | 252.249 | 27.360 | 10.944 | 67.100 | (56.118) | 0.914662 | (51.329) |
| 2 | 622.911 | 189.078 | 144.485 | 56.062 | 218.019 | 24.916 | 12.458 | 53.605 | (1.242) | 0.836607 | (1.039) |
| 3 | 698.557 | 212.725 | 162.287 | 69.856 | 216.553 | 20.957 | 12.574 | 48.467 | 30.526 | 0.765212 | 23.359 |
| 4 | 773.090 | 233.517 | 177.963 | 85.040 | 211.336 | 19.327 | 12.369 | 42.488 | 62.458 | 0.699911 | 43.715 |
| 5 | 844.939 | 254.873 | 193.713 | 92.943 | 200.023 | 16.899 | 12.674 | 36.749 | 93.809 | 0.640182 | 60.055 |
| 6 | 913.243 | 272.570 | 206.708 | 95.890 | 191.869 | 16.438 | 12.785 | 33.670 | 115.175 | 0.585550 | 67.441 |
| 7 | 977.871 | 289.717 | 219.369 | 97.787 | 179.401 | 14.668 | 12.712 | 29.311 | 139.686 | 0.535580 | 74.813 |
| 8 | 1,036.672 | 305.519 | 231.101 | 98.484 | 172.944 | 12.440 | 12.440 | 26.715 | 158.475 | 0.489875 | 77.633 |
| 9 | 1,087.237 | 321.615 | 243.164 | 97.851 | 163.294 | 10.872 | 11.960 | 23.739 | 178.629 | 0.448070 | 80.038 |
| 10 | 1,132.995 | 335.632 | 253.654 | 96.305 | 151.320 | 11.330 | 11.330 | 20.889 | 196.867 | 0.409833 | 80.683 |
| P11 / terminal | — | — | 263.767 | — | — | — | 80.782 net investment | 21.724 | 204.709 | — | TV 3,840.691; PV 1,574.040 |

PV of periods 1–10 is `$455.368bn`; common equity is `$2,356.138bn`, or **$190.50 per share**.

### O7 — Structural Split

Corrected O1 operating PV is `$2,469.093bn`. Applying the existing `15% J` separation deduction gives `$2,098.729bn`; adding `$326.729bn` of excess assets produces `$2,425.458bn` of common recovery, or **$196.11 per share**.

## Validation

- Probabilities total **1.000000000** and comply with the required increments.
- Every outcome has an ID, name, probability and value.
- Refute’s seven changed outcomes, Compare’s five changed outcomes, and both review fixes have complete change-log coverage.
- Full-precision weighted value: **$170.223665 D**.
- Weighted value using the final values printed to cents:  
  `0.35×226.05 + 0.20×76.64 + 0.15×203.53 + 0.15×154.81 + 0.08×107.24 + 0.05×190.50 + 0.02×196.11 = $170.222900 D`, which rounds to **$170.22**.
- The final JSON parses as seven objects, has exactly `name`, `probability`, and `fair_value`, and matches the outcome table.
- No probability or outcome definition changed.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Embedded AI | 0.35 | $226.05 |
| O2 | Agent Displacement | 0.20 | $76.64 |
| O3 | Compute Platform | 0.15 | $203.53 |
| O4 | Capacity Trap | 0.15 | $154.81 |
| O5 | Court Unbundling | 0.08 | $107.24 |
| O6 | Autonomy Network | 0.05 | $190.50 |
| O7 | Structural Split | 0.02 | $196.11 |
| Total |  | **1.00** |  |

## Weighted fair value

**$170.22 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The model copied Alphabet’s `$13.807bn` accrued fines and settlements as `$13.800bn`; Alphabet Q3 2026 Form 10-Q, Note 7, p. 28. | Confirmed — applied | −$0.000860 per share |
| V2 | Calculation error | Period 1 used a 38/327 calendar split although November 24, 2026 to November 24, 2027 contains 37 remaining 2026 days and 328 days in 2027; stated valuation and period-end dates, reproduced with PowerShell date arithmetic. | Confirmed — applied | +$0.014561 per share |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---:|
| V1 | O1 | 0.35 -> 0.35 | $226.03 -> $226.03 |
| V1 | O2 | 0.20 -> 0.20 | $76.65 -> $76.65 |
| V1 | O3 | 0.15 -> 0.15 | $203.49 -> $203.49 |
| V1 | O4 | 0.15 -> 0.15 | $154.78 -> $154.78 |
| V1 | O5 | 0.08 -> 0.08 | $107.25 -> $107.25 |
| V1 | O6 | 0.05 -> 0.05 | $190.49 -> $190.49 |
| V1 | O7 | 0.02 -> 0.02 | $196.09 -> $196.09 |
| V2 | O1 | 0.35 -> 0.35 | $226.03 -> $226.05 |
| V2 | O2 | 0.20 -> 0.20 | $76.65 -> $76.64 |
| V2 | O3 | 0.15 -> 0.15 | $203.49 -> $203.53 |
| V2 | O4 | 0.15 -> 0.15 | $154.78 -> $154.81 |
| V2 | O5 | 0.08 -> 0.08 | $107.25 -> $107.24 |
| V2 | O6 | 0.05 -> 0.05 | $190.49 -> $190.50 |
| V2 | O7 | 0.02 -> 0.02 | $196.09 -> $196.11 |

V1 changed every exact value, but none crossed a cent boundary; the exact changes are shown in the recomputation table.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $275.98 | $191.32 | $202.87 | $194.68 |
| O2 | $86.19 | $69.46 | $66.88 | $74.89 |
| O3 | $252.54 | $169.64 | $177.89 | $140.67 |
| O4 | $189.27 | $130.58 | $133.98 | $60.80 |
| O5 | $126.12 | $93.75 | $92.77 | $92.30 |
| O6 | $233.91 | $160.42 | $167.70 | $145.40 |
| O7 | $238.55 | $166.58 | $176.40 | $169.44 |

```json
[
  {"name":"Embedded AI","probability":0.35,"fair_value":226.05},
  {"name":"Agent Displacement","probability":0.20,"fair_value":76.64},
  {"name":"Compute Platform","probability":0.15,"fair_value":203.53},
  {"name":"Capacity Trap","probability":0.15,"fair_value":154.81},
  {"name":"Court Unbundling","probability":0.08,"fair_value":107.24},
  {"name":"Autonomy Network","probability":0.05,"fair_value":190.50},
  {"name":"Structural Split","probability":0.02,"fair_value":196.11}
]
```