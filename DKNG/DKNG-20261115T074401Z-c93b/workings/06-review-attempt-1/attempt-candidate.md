# DraftKings Inc. (NASDAQ: DKNG) — Review

## Review result

The final DCF remains **$32.62 per Class A share**.

Two immaterial period-one input transcriptions were corrected:

- O3 revenue was `$7,839.110m`; the guidance-derived amount is `$7,839.100671m`.
- O4 revenue was `$7,389.499m`; the guidance-derived amount is `$7,389.511630m`.

Their combined weighted effect is **−$0.000000126 per share**. No outcome value changes to the cent, and no probabilities change.

All four outcomes modified during refute or compare were rebuilt from their drivers. Repeated-decimal discounting, terminal values, owner-cash bridges, debt and invested-capital rolls, probability weights, change-log effects and JSON were checked. All balance rolls reconcile within `$0.000001m`.

Constants retained: valuation date November 15, 2026; `r = 9.56% = 5.15%` Treasury yield plus `4.41%` ERP; diluted shares `545.378090m`; excess assets `$350.921m`; financing share `L = 111.6718%`. Schedules are USD millions except per-share values. Rate sources are the [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13, 2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Damodaran Online, Equity Risk Premiums, November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

## Applied-finding verification

- **R1—excluded cash costs:** confirmed. DraftKings’ adjusted-EBITDA reconciliations identify transaction, litigation/settlement and advocacy/legal costs in each year covered by the 2021–2025 history and again in 2026. Their existence and amounts are sourced facts; the model’s 1.0%-to-0.5% normalization remains a labeled judgment. See [2023 Form 10-K, Item 7, “Non-GAAP Information”](https://www.sec.gov/Archives/edgar/data/1883685/000188368524000010/dkng-20231231.htm), [2025 Form 10-K, Item 7, adjusted-EBITDA reconciliation](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm), and [Q3 2026 Form 10-Q, pp. 44–46](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

- **R2—midpoint transcription:** confirmed. Nine-month revenue was `$4,418.374m`; the `$6,450m` FY2026 and `$7,550m` FY2027 midpoints reproduce the refute-stage midpoint calculation. See the [Q3 2026 Form 10-Q, consolidated statements](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm) and [Q3 2026 shareholder letter, guidance section](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf).

- **R3—outcome precedence:** confirmed as a definition correction. The O6→O5→O4→O1–O3 precedence makes the tails mutually exclusive without changing operating assumptions, probabilities or values.

- **C1—period-one seasonality:** confirmed. DraftKings states that fourth-quarter revenue has historically been highest because of overlapping NFL and NBA seasons and expects that pattern to continue. The 2026 midpoint implies a `31.4981%` fourth-quarter share. See [2025 Form 10-K, seasonality discussion](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm) and the [Q3 2026 shareholder letter](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf).

Sources were reopened November 15, 2026 at approximately 03:19 CST.

## Period-one timing

| Outcome | Calculation | Period-one revenue |
|---|---|---:|
| O1/O2 | `0.5 × (6,450 − 4,418.374) + 7,550 × [1 − 0.5 × (2,031.626 / 6,450)]` | **7,376.760574** |
| O3 | `0.5 × (6,550 − 4,418.374) + 7,750 × (319 / 365)` | **7,839.100671** |
| O4 | `0.5 × (6,350 − 4,418.374) + 7,350 × (319 / 365)` | **7,389.511630** |

The O3 and O4 calculations settle the two review corrections. All three rows are derived amounts from reported revenue and management guidance.

Owner cash below equals net income attributable to common plus D&A, less PP&E capex, working-capital investment, software and other reinvestment, plus net borrowing.

## O1 — Hybrid Coexistence

| P | End date | Revenue | Net income | D&A | PP&E capex | WC investment | Software | Other reinvestment | Net borrowing | Owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,376.761 | 51.195 | 331.954 | 59.014 | 36.884 | 169.665 | 29.507 | (41.189) | 46.890 | 2,152.291 | 1,927.337 |
| 2 | 2028-11-15 | 8,500.000 | 339.017 | 357.000 | 68.000 | 42.500 | 195.500 | 34.000 | (18.984) | 337.033 | 2,133.307 | 1,910.337 |
| 3 | 2029-11-15 | 9,400.000 | 675.361 | 376.000 | 75.200 | 47.000 | 216.200 | 37.600 | — | 675.361 | 2,133.307 | 1,910.337 |
| 4 | 2030-11-15 | 10,150.000 | 994.579 | 385.700 | 81.200 | 50.750 | 233.450 | 35.525 | 17.002 | 996.356 | 2,150.309 | 1,925.562 |
| 5 | 2031-11-15 | 10,900.000 | 1,329.938 | 403.300 | 81.750 | 54.500 | 245.250 | 38.150 | 18.258 | 1,331.847 | 2,168.567 | 1,941.912 |
| 6 | 2032-11-15 | 11,650.000 | 1,589.883 | 419.400 | 87.375 | 58.250 | 262.125 | 34.950 | 26.020 | 1,592.602 | 2,194.587 | 1,965.212 |
| 7 | 2033-11-15 | 12,400.000 | 1,457.962 | 434.000 | 86.800 | 62.000 | 272.800 | 37.200 | 27.695 | 1,460.857 | 2,222.281 | 1,990.012 |
| 8 | 2034-11-15 | 13,150.000 | 1,645.596 | 460.250 | 92.050 | 65.750 | 289.300 | 39.450 | 29.370 | 1,648.666 | 2,251.651 | 2,016.312 |
| 9 | 2035-11-15 | 13,900.000 | 1,820.098 | 486.500 | 97.300 | 69.500 | 305.800 | 41.700 | 31.045 | 1,823.343 | 2,282.696 | 2,044.112 |
| 10 | 2036-11-15 | 14,500.000 | 1,970.758 | 507.500 | 101.500 | 72.500 | 319.000 | 43.500 | 32.385 | 1,974.143 | 2,315.081 | 2,073.112 |

Terminal revenue is `$14,935.000m`; terminal owner cash is `$2,038.615806m`; undiscounted terminal value is `$31,076.460457m`. PV of explicit cash flows is `$6,452.301444m`, PV of terminal value is `$12,471.288097m`, and equity value including excess assets is `$19,274.510541m`.

Recomputed value: **$35.341556426 per share**, matching the compare-stage `$35.341556` to its reported precision.

## O2 — Core Retrenchment

| P | End date | Revenue | Net income | D&A | PP&E capex | WC investment | Software | Other reinvestment | Net borrowing | Owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,376.761 | 51.195 | 331.954 | 59.014 | 29.507 | 169.665 | 29.507 | (49.427) | 46.029 | 2,144.053 | 1,919.960 |
| 2 | 2028-11-15 | 7,950.000 | 221.255 | 349.800 | 59.625 | 31.800 | 174.900 | 23.850 | (66.584) | 214.295 | 2,077.469 | 1,860.335 |
| 3 | 2029-11-15 | 8,300.000 | 569.992 | 348.600 | 58.100 | 33.200 | 174.300 | 20.750 | (69.516) | 562.727 | 2,007.954 | 1,798.085 |
| 4 | 2030-11-15 | 8,700.000 | 867.428 | 348.000 | 60.900 | 34.800 | 182.700 | 21.750 | (53.435) | 861.843 | 1,954.519 | 1,750.235 |
| 5 | 2031-11-15 | 9,150.000 | 1,091.046 | 356.850 | 59.475 | 36.600 | 187.575 | 18.300 | (61.308) | 1,084.638 | 1,893.211 | 1,695.335 |
| 6 | 2032-11-15 | 9,650.000 | 1,293.503 | 366.700 | 62.725 | 38.600 | 197.825 | 19.300 | (53.882) | 1,287.871 | 1,839.329 | 1,647.085 |
| 7 | 2033-11-15 | 10,150.000 | 1,383.377 | 375.550 | 60.900 | 40.600 | 203.000 | 20.300 | (56.673) | 1,377.454 | 1,782.656 | 1,596.335 |
| 8 | 2034-11-15 | 10,650.000 | 1,294.573 | 394.050 | 63.900 | 42.600 | 213.000 | 21.300 | (59.465) | 1,288.358 | 1,723.191 | 1,543.085 |
| 9 | 2035-11-15 | 11,150.000 | 1,422.702 | 412.550 | 66.900 | 44.600 | 223.000 | 22.300 | (62.257) | 1,416.195 | 1,660.934 | 1,487.335 |
| 10 | 2036-11-15 | 11,500.000 | 1,510.361 | 425.500 | 69.000 | 46.000 | 230.000 | 23.000 | (64.211) | 1,503.650 | 1,596.722 | 1,429.835 |

Terminal revenue is `$11,787.500m`; terminal owner cash is `$1,556.614664m`; undiscounted terminal value is `$22,048.366350m`. PV of explicit cash flows is `$5,252.046781m`, PV of terminal value is `$8,848.225466m`, and equity value including excess assets is `$14,451.193247m`.

Recomputed value: **$26.497568406 per share**, matching the compare-stage `$26.497568` to its reported precision.

## O3 — Exchange Breakout

| P | End date | Revenue | Net income | D&A | PP&E capex | WC investment | Software | Other reinvestment | Net borrowing | Owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,839.101 | 169.867 | 352.760 | 70.552 | 47.035 | 195.978 | 47.035 | 8.754 | 170.782 | 2,202.234 | 1,972.060 |
| 2 | 2028-11-15 | 9,000.000 | 532.503 | 378.000 | 81.000 | 54.000 | 225.000 | 54.000 | 40.202 | 536.705 | 2,242.436 | 2,008.060 |
| 3 | 2029-11-15 | 10,500.000 | 1,079.959 | 399.000 | 94.500 | 63.000 | 262.500 | 63.000 | 93.804 | 1,089.763 | 2,336.240 | 2,092.060 |
| 4 | 2030-11-15 | 11,750.000 | 1,625.464 | 423.000 | 105.750 | 70.500 | 293.750 | 64.625 | 124.654 | 1,638.493 | 2,460.894 | 2,203.685 |
| 5 | 2031-11-15 | 12,900.000 | 2,052.990 | 438.600 | 109.650 | 77.400 | 316.050 | 70.950 | 151.259 | 2,068.800 | 2,612.153 | 2,339.135 |
| 6 | 2032-11-15 | 14,000.000 | 2,015.751 | 462.000 | 119.000 | 84.000 | 343.000 | 70.000 | 171.974 | 2,033.725 | 2,784.128 | 2,493.135 |
| 7 | 2033-11-15 | 15,100.000 | 2,381.057 | 483.200 | 120.800 | 90.600 | 362.400 | 75.500 | 185.487 | 2,400.444 | 2,969.614 | 2,659.235 |
| 8 | 2034-11-15 | 16,200.000 | 2,703.702 | 518.400 | 129.600 | 97.200 | 388.800 | 81.000 | 198.999 | 2,724.501 | 3,168.613 | 2,837.435 |
| 9 | 2035-11-15 | 17,400.000 | 3,026.208 | 556.800 | 139.200 | 104.400 | 417.600 | 87.000 | 213.740 | 3,048.548 | 3,382.353 | 3,028.835 |
| 10 | 2036-11-15 | 18,000.000 | 3,186.149 | 576.000 | 144.000 | 108.000 | 432.000 | 90.000 | 221.110 | 3,209.259 | 3,603.463 | 3,226.835 |

Terminal revenue is `$18,630.000m`; terminal owner cash is `$3,306.647107m`; undiscounted terminal value is `$54,565.133785m`. PV of explicit cash flows is `$10,262.903805m`, PV of terminal value is `$21,897.522867m`, and equity value including excess assets is `$32,511.347672m`.

Corrected value: **$59.612493182 per share**, down `$0.000000391` from the pre-review calculation. Rounded fair value remains **$59.61**.

## O4 — Competitive Squeeze

| P | End date | Revenue | Net income | D&A | PP&E capex | WC investment | Software | Other reinvestment | Net borrowing | Owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,389.512 | (278.194) | 354.697 | 59.116 | (14.779) | 184.738 | 22.169 | (115.528) | (290.269) | 2,077.952 | 1,860.768 |
| 2 | 2028-11-15 | 7,200.000 | (183.108) | 324.000 | 57.600 | — | 180.000 | 21.600 | (72.363) | (190.671) | 2,005.589 | 1,795.968 |
| 3 | 2029-11-15 | 7,300.000 | (57.113) | 313.900 | 54.750 | 7.300 | 182.500 | 18.250 | (57.064) | (63.077) | 1,948.524 | 1,744.868 |
| 4 | 2030-11-15 | 7,500.000 | 90.305 | 315.000 | 56.250 | 15.000 | 187.500 | 18.750 | (41.877) | 85.928 | 1,906.648 | 1,707.368 |
| 5 | 2031-11-15 | 7,750.000 | 243.399 | 317.750 | 54.250 | 15.500 | 193.750 | 15.500 | (43.273) | 238.877 | 1,863.375 | 1,668.618 |
| 6 | 2032-11-15 | 8,000.000 | 367.939 | 320.000 | 56.000 | 16.000 | 200.000 | 16.000 | (35.735) | 364.204 | 1,827.640 | 1,636.618 |
| 7 | 2033-11-15 | 8,250.000 | 459.900 | 330.000 | 57.750 | 16.500 | 206.250 | 16.500 | (36.852) | 456.048 | 1,790.788 | 1,603.618 |
| 8 | 2034-11-15 | 8,500.000 | 547.518 | 340.000 | 59.500 | 17.000 | 212.500 | 17.000 | (37.968) | 543.549 | 1,752.820 | 1,569.618 |
| 9 | 2035-11-15 | 8,750.000 | 614.409 | 350.000 | 61.250 | 17.500 | 218.750 | 17.500 | (39.085) | 610.324 | 1,713.735 | 1,534.618 |
| 10 | 2036-11-15 | 9,000.000 | 675.473 | 360.000 | 63.000 | 18.000 | 225.000 | 18.000 | (40.202) | 671.271 | 1,673.533 | 1,498.618 |

Terminal revenue is `$9,180.000m`; terminal owner cash is `$538.210279m`; undiscounted terminal value is `$7,119.183579m`. PV of explicit cash flows is `$990.046855m`, PV of terminal value is `$2,856.998131m`, and equity value including excess assets is `$4,197.965986m`.

Corrected value: **$7.697349899 per share**, down `$0.000000450` from the pre-review calculation. Rounded fair value remains **$7.70**.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O3 | 22% → 22% | $59.612493573 → **$59.612493182**; both $59.61 to the cent |
| V2 | O4 | 9% → 9% | $7.697350349 → **$7.697349899**; both $7.70 to the cent |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Hybrid Coexistence | 33% | **$35.34** |
| O2 | Core Retrenchment | 27% | **$26.50** |
| O3 | Exchange Breakout | 22% | **$59.61** |
| O4 | Competitive Squeeze | 9% | **$7.70** |
| O5 | Regulatory Collision | 8% | **$0.00** |
| O6 | Capital Restructuring | 1% | **$0.00** |
| **Total** |  | **100%** |  |

**Weighted fair value: $32.62 per share**  
Exact derived value before rounding: `$32.624567081288`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | O3 P1 revenue was entered as `$7,839.110m`; its stated high-guidance timing formula produces `$7,839.100671m`. Corrected revenue and every linked P1 statement and balance-sheet amount. | Confirmed | Yes | O3 **−$0.000000391**; weighted **−$0.000000086**, exact; other outcomes $0 |
| V2 | Calculation error | O4 P1 revenue was entered as `$7,389.499m`; its stated low-guidance timing formula produces `$7,389.511630m`. Corrected revenue and every linked P1 statement and balance-sheet amount. | Confirmed | Yes | O4 **−$0.000000450**; weighted **−$0.000000040**, exact; other outcomes $0 |

```json
[
  {"name": "Hybrid Coexistence", "probability": 0.33, "fair_value": 35.34},
  {"name": "Core Retrenchment", "probability": 0.27, "fair_value": 26.50},
  {"name": "Exchange Breakout", "probability": 0.22, "fair_value": 59.61},
  {"name": "Competitive Squeeze", "probability": 0.09, "fair_value": 7.70},
  {"name": "Regulatory Collision", "probability": 0.08, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```