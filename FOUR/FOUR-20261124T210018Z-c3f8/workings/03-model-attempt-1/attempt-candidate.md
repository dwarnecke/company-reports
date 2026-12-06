Constants — `r = 0.0932 [D] = 0.0491` nominal 10-year Treasury par yield dated 2026-11-24 [S] + `0.0441` November 1, 2026 trailing-12-month adjusted-payout implied U.S. equity premium [S]; valuation date `2026-11-24 [S-shell]`; diluted shares `90.374997m [D/J]`; net excess assets `$(263)m [D/J]`; `L = 5,483/(5,483+1,575) = 0.7768489657 [D]`; units are nominal USD millions except ratios and per-share values. ([U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 2026 row, November 24 and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); retrieved November 24, 2026.)

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Period 1 ends November 24, 2027; period 10 ends November 24, 2036. All schedules were calculated with decimal arithmetic and repeated discount-factor multiplication in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261124T210018Z-c3f8/workings/03-model-dcf.ps1). The control calculation gives `1/(1.10)^3 = 0.7513148009`; every operating balance sheet balances to zero at full precision.

## O1 — Platform Flywheel

This path assumes acquired distribution becomes a durable platform advantage. Revenue growth fades toward 3%, while operating margin reaches 15%. SBC remains an expense.

### Revenue and earnings schedule

All amounts are derived from the assumptions below.

| Period | Payments | TFS | Subscription | Revenue | EBIT margin | EBIT | Interest | Tax | NCI | Preferred dividend | Net income to common | SBC included in EBIT |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,741.54 | 535.95 | 410.78 | 5,688.27 | 10.00% | 568.83 | 310.48 | 51.67 | 2.07 | 61.00 | 143.61 | 102.39 |
| 2 | 5,263.11 | 578.82 | 431.32 | 6,273.25 | 11.00% | 690.06 | 303.76 | 84.99 | 3.01 | 25.00 | 273.30 | 112.92 |
| 3 | 5,789.42 | 619.34 | 452.89 | 6,861.64 | 12.00% | 823.40 | 297.14 | 121.04 | 4.05 | — | 401.17 | 123.51 |
| 4 | 6,310.46 | 656.50 | 475.53 | 7,442.50 | 13.00% | 967.52 | 292.27 | 162.06 | 5.13 | — | 508.06 | 133.96 |
| 5 | 6,815.30 | 689.32 | 496.93 | 8,001.56 | 14.00% | 1,120.22 | 289.56 | 207.66 | 6.23 | — | 616.76 | 144.03 |
| 6 | 7,292.37 | 720.34 | 516.81 | 8,529.52 | 14.50% | 1,236.78 | 289.43 | 236.84 | 7.11 | — | 703.41 | 153.53 |
| 7 | 7,729.91 | 749.16 | 534.90 | 9,013.97 | 15.00% | 1,352.10 | 292.23 | 264.97 | 7.95 | — | 786.95 | 162.25 |
| 8 | 8,116.41 | 775.38 | 552.28 | 9,444.07 | 15.00% | 1,416.61 | 296.10 | 280.13 | 8.40 | — | 831.98 | 169.99 |
| 9 | 8,481.65 | 800.58 | 568.85 | 9,851.08 | 15.00% | 1,477.66 | 301.10 | 294.14 | 8.82 | — | 873.59 | 177.32 |
| 10 | 8,820.91 | 824.59 | 585.92 | 10,231.42 | 15.00% | 1,534.71 | 308.27 | 306.61 | 9.20 | — | 910.64 | 184.17 |

### Owner cash-flow schedule

Positive working-capital investment is a use of cash. Net borrowing is negative when debt is repaid.

| Period | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV owner cash flow | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 143.61 | 597.27 | 182.02 | 22.56 | 255.97 | (106.21) | 174.12 | 159.28 | 4,799.79 |
| 2 | 273.30 | 595.96 | 194.47 | (2.92) | 269.75 | (104.61) | 303.35 | 253.83 | 4,695.18 |
| 3 | 401.17 | 583.24 | 205.85 | (2.94) | 281.33 | (76.91) | 423.26 | 323.97 | 4,618.27 |
| 4 | 508.06 | 558.19 | 215.83 | (2.90) | 290.26 | (42.73) | 520.34 | 364.32 | 4,575.54 |
| 5 | 616.76 | 520.10 | 224.04 | (2.80) | 296.06 | (2.17) | 617.38 | 395.42 | 4,573.37 |
| 6 | 703.41 | 469.12 | 230.30 | (2.64) | 298.53 | 44.33 | 690.68 | 404.65 | 4,617.70 |
| 7 | 786.95 | 450.70 | 234.36 | (2.42) | 297.46 | 61.14 | 769.38 | 412.33 | 4,678.84 |
| 8 | 831.98 | 424.98 | 236.10 | (2.15) | 292.77 | 79.03 | 809.28 | 396.73 | 4,757.88 |
| 9 | 873.59 | 394.04 | 246.28 | (2.04) | 295.53 | 113.21 | 841.07 | 377.17 | 4,871.09 |
| 10 | 910.64 | 409.26 | 255.79 | (1.90) | 306.94 | 117.75 | 876.81 | 359.68 | 4,988.83 |

### Operating balance sheet

Settlement assets and matched liabilities are operating funding and are netted. “Equity funding” is the capital supporting net operating assets after owner cash distributions, not forecast GAAP book equity. Displayed components can differ by $0.01 through rounding; the full-precision check is zero.

| Period | Operating cash | Core NWC | Net depreciable assets | Goodwill | Other net operating assets | Net operating assets | Debt | Equity funding | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 400.00 | (28.44) | 3,075.73 | 2,739.00 | 130.00 | 6,316.28 | 4,799.79 | 1,516.49 | 0.00 |
| 2 | 400.00 | (31.37) | 2,943.99 | 2,739.00 | 130.00 | 6,181.62 | 4,695.18 | 1,486.44 | 0.00 |
| 3 | 400.00 | (34.31) | 2,847.93 | 2,739.00 | 130.00 | 6,082.62 | 4,618.27 | 1,464.35 | 0.00 |
| 4 | 400.00 | (37.21) | 2,795.83 | 2,739.00 | 130.00 | 6,027.62 | 4,575.54 | 1,452.08 | 0.00 |
| 5 | 400.00 | (40.01) | 2,795.83 | 2,739.00 | 130.00 | 6,024.82 | 4,573.37 | 1,451.45 | 0.00 |
| 6 | 400.00 | (42.65) | 2,855.54 | 2,739.00 | 130.00 | 6,081.89 | 4,617.70 | 1,464.19 | 0.00 |
| 7 | 400.00 | (45.07) | 2,936.66 | 2,739.00 | 130.00 | 6,160.59 | 4,678.84 | 1,481.75 | 0.00 |
| 8 | 400.00 | (47.22) | 3,040.55 | 2,739.00 | 130.00 | 6,262.33 | 4,757.88 | 1,504.45 | 0.00 |
| 9 | 400.00 | (49.26) | 3,188.31 | 2,739.00 | 130.00 | 6,408.06 | 4,871.09 | 1,536.97 | 0.00 |
| 10 | 400.00 | (51.16) | 3,341.78 | 2,739.00 | 130.00 | 6,559.62 | 4,988.83 | 1,570.79 | 0.00 |

### O1 valuation

| Component | Value |
|---|---:|
| PV of periods 1–10 | 3,447.38 |
| Period-11 revenue | 10,538.36 |
| Period-11 NOPAT | 1,185.57 |
| `R` | 17.00% |
| Period-11 NOPAT reinvested, `g/R` | 17.6471% |
| Period-11 net investment | 209.22 |
| Period-11 owner cash flow | 892.60 |
| Terminal value | 14,123.44 |
| PV of terminal value | 5,793.54 |
| Net excess assets | (263.00) |
| Unfloored/floored equity value | 8,977.92 |
| **Value per share** | **$99.34** |

The terminal value is 64.5% of equity value. The valuation therefore requires the platform moat and 15% gross-revenue operating margin to persist, not merely near-term Global Blue synergies.

## O2 — Processor Equilibrium

This outcome retains a viable processor but assumes no moat beyond period 10. Payments growth and margins converge toward competitive equilibrium.

### Revenue and earnings schedule

| Period | Payments | TFS | Subscription | Revenue | EBIT margin | EBIT | Interest | Tax | NCI | Preferred dividend | Net income to common | SBC included in EBIT |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,549.23 | 513.48 | 400.00 | 5,462.71 | 9.00% | 491.64 | 310.48 | 32.61 | 1.49 | 61.00 | 86.07 | 98.33 |
| 2 | 4,844.93 | 528.88 | 408.00 | 5,781.81 | 9.25% | 534.82 | 300.90 | 46.78 | 1.87 | 25.00 | 160.26 | 104.07 |
| 3 | 5,135.63 | 544.75 | 418.20 | 6,098.58 | 9.50% | 579.36 | 293.07 | 62.99 | 2.23 | — | 221.08 | 109.77 |
| 4 | 5,418.08 | 561.09 | 430.75 | 6,409.92 | 9.75% | 624.97 | 287.22 | 81.06 | 2.57 | — | 254.12 | 115.38 |
| 5 | 5,688.99 | 577.93 | 443.67 | 6,710.58 | 10.00% | 671.06 | 283.60 | 96.87 | 2.91 | — | 287.69 | 120.79 |
| 6 | 5,944.99 | 595.26 | 456.98 | 6,997.24 | 10.00% | 699.72 | 282.13 | 104.40 | 3.13 | — | 310.06 | 125.95 |
| 7 | 6,182.79 | 613.12 | 470.69 | 7,266.60 | 10.00% | 726.66 | 283.02 | 110.91 | 3.33 | — | 329.40 | 130.80 |
| 8 | 6,399.19 | 631.51 | 484.81 | 7,515.51 | 10.00% | 751.55 | 284.67 | 116.72 | 3.50 | — | 346.66 | 135.28 |
| 9 | 6,607.16 | 650.46 | 499.35 | 7,756.98 | 10.00% | 775.70 | 287.14 | 122.14 | 3.66 | — | 362.76 | 139.63 |
| 10 | 6,805.38 | 669.97 | 514.33 | 7,989.69 | 10.00% | 798.97 | 291.21 | 126.94 | 3.81 | — | 377.01 | 143.81 |

### Owner cash-flow schedule

| Period | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV owner cash flow | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 86.07 | 573.58 | 163.88 | (3.63) | 218.51 | (151.35) | 129.55 | 118.50 | 4,754.65 |
| 2 | 160.26 | 549.27 | 167.67 | (3.19) | 225.49 | (123.75) | 195.81 | 163.85 | 4,630.90 |
| 3 | 221.08 | 518.38 | 170.76 | (3.17) | 231.75 | (92.48) | 247.64 | 189.55 | 4,538.42 |
| 4 | 254.12 | 480.74 | 173.07 | (3.11) | 237.17 | (57.19) | 270.55 | 189.43 | 4,481.23 |
| 5 | 287.69 | 436.19 | 174.48 | (3.01) | 234.87 | (23.19) | 294.35 | 188.52 | 4,458.04 |
| 6 | 310.06 | 384.85 | 174.93 | (2.87) | 230.91 | 14.08 | 306.02 | 179.29 | 4,472.12 |
| 7 | 329.40 | 363.33 | 174.40 | (2.69) | 225.26 | 26.13 | 321.90 | 172.51 | 4,498.26 |
| 8 | 346.66 | 338.20 | 172.86 | (2.49) | 217.95 | 38.94 | 335.47 | 164.46 | 4,537.19 |
| 9 | 362.76 | 310.28 | 178.41 | (2.41) | 217.20 | 64.41 | 344.25 | 154.38 | 4,601.60 |
| 10 | 377.01 | 319.59 | 183.76 | (2.33) | 223.71 | 66.47 | 357.92 | 146.82 | 4,668.07 |

### Operating balance sheet

| Period | Operating cash | Core NWC | Net depreciable assets | Goodwill | Other net operating assets | Net operating assets | Debt | Equity funding | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 400.00 | (54.63) | 3,043.81 | 2,739.00 | 130.00 | 6,258.18 | 4,754.65 | 1,503.53 | 0.00 |
| 2 | 400.00 | (57.82) | 2,887.70 | 2,739.00 | 130.00 | 6,098.88 | 4,630.90 | 1,467.98 | 0.00 |
| 3 | 400.00 | (60.99) | 2,771.82 | 2,739.00 | 130.00 | 5,979.83 | 4,538.42 | 1,441.41 | 0.00 |
| 4 | 400.00 | (64.10) | 2,701.31 | 2,739.00 | 130.00 | 5,906.21 | 4,481.23 | 1,424.98 | 0.00 |
| 5 | 400.00 | (67.11) | 2,674.47 | 2,739.00 | 130.00 | 5,876.36 | 4,458.04 | 1,418.32 | 0.00 |
| 6 | 400.00 | (69.97) | 2,695.46 | 2,739.00 | 130.00 | 5,894.49 | 4,472.12 | 1,422.37 | 0.00 |
| 7 | 400.00 | (72.67) | 2,731.80 | 2,739.00 | 130.00 | 5,928.13 | 4,498.26 | 1,429.87 | 0.00 |
| 8 | 400.00 | (75.16) | 2,784.41 | 2,739.00 | 130.00 | 5,978.25 | 4,537.19 | 1,441.06 | 0.00 |
| 9 | 400.00 | (77.57) | 2,869.73 | 2,739.00 | 130.00 | 6,061.16 | 4,601.60 | 1,459.56 | 0.00 |
| 10 | 400.00 | (79.90) | 2,957.62 | 2,739.00 | 130.00 | 6,146.72 | 4,668.07 | 1,478.65 | 0.00 |

### O2 valuation

| Component | Value |
|---|---:|
| PV of periods 1–10 | 1,667.31 |
| Period-11 revenue | 8,229.38 |
| Period-11 NOPAT | 617.20 |
| `R = r` | 9.32% |
| Period-11 NOPAT reinvested, `g/R` | 32.1888% |
| Period-11 net investment | 198.67 |
| Period-11 owner cash flow | 347.35 |
| Terminal value | 5,496.01 |
| PV of terminal value | 2,254.51 |
| Net excess assets | (263.00) |
| Unfloored/floored equity value | 3,658.82 |
| **Value per share** | **$40.48** |

The value is materially dependent on refinancing the existing capital structure: eliminating all new borrowing reduces the result to $30.61 per share.

## O3 — Roll-up Retrenchment

This is a going concern, not a default case. TFS and subscription initially contract, margins trough at 4%, and debt falls by approximately $1.0bn as acquisitions and buybacks stop.

### Revenue and earnings schedule

| Period | Payments | TFS | Subscription | Revenue | EBIT margin | EBIT | Interest | Tax | NCI | Preferred dividend | Net income to common | SBC included in EBIT |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,356.92 | 446.08 | 382.03 | 5,185.03 | 5.50% | 285.18 | 310.48 | — | — | 61.00 | (86.30) | 103.70 |
| 2 | 4,400.49 | 410.40 | 370.57 | 5,181.45 | 4.50% | 233.17 | 301.51 | — | — | 25.00 | (93.35) | 103.63 |
| 3 | 4,400.49 | 389.88 | 363.16 | 5,153.52 | 4.00% | 206.14 | 289.54 | — | — | — | (83.40) | 103.07 |
| 4 | 4,444.50 | 389.88 | 363.16 | 5,197.53 | 4.50% | 233.89 | 278.13 | — | — | — | (44.24) | 103.95 |
| 5 | 4,533.39 | 397.67 | 370.42 | 5,301.48 | 5.00% | 265.07 | 267.41 | — | — | — | (2.34) | 106.03 |
| 6 | 4,646.72 | 409.60 | 381.53 | 5,437.86 | 5.50% | 299.08 | 258.56 | 8.10 | 0.32 | — | 32.09 | 108.76 |
| 7 | 4,786.12 | 421.89 | 392.98 | 5,600.99 | 6.00% | 336.06 | 251.63 | 19.42 | 0.65 | — | 64.36 | 112.02 |
| 8 | 4,929.71 | 434.55 | 404.77 | 5,769.02 | 6.00% | 346.14 | 247.23 | 24.73 | 0.74 | — | 73.44 | 115.38 |
| 9 | 5,077.60 | 447.58 | 416.91 | 5,942.09 | 6.00% | 356.53 | 245.81 | 27.68 | 0.83 | — | 82.21 | 118.84 |
| 10 | 5,229.93 | 461.01 | 429.42 | 6,120.35 | 6.00% | 367.22 | 245.81 | 30.35 | 0.91 | — | 90.15 | 122.41 |

### Owner cash-flow schedule

| Period | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV owner cash flow | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (86.30) | 544.43 | 129.63 | 76.93 | 155.55 | (141.64) | (45.61) | (41.73) | 4,764.36 |
| 2 | (93.35) | 518.15 | 124.35 | (0.02) | 150.26 | (189.20) | (39.00) | (32.63) | 4,575.16 |
| 3 | (83.40) | 489.58 | 118.53 | (5.29) | 144.30 | (180.27) | (31.62) | (24.20) | 4,394.89 |
| 4 | (44.24) | 467.78 | 114.35 | (5.02) | 140.33 | (169.45) | 4.43 | 3.10 | 4,225.45 |
| 5 | (2.34) | 424.12 | 111.33 | (4.99) | 137.84 | (139.78) | 37.82 | 24.22 | 4,085.66 |
| 6 | 32.09 | 380.65 | 108.76 | (5.17) | 135.95 | (109.62) | 63.58 | 37.25 | 3,976.04 |
| 7 | 64.36 | 336.06 | 112.02 | (5.44) | 140.02 | (69.49) | 84.33 | 45.19 | 3,906.55 |
| 8 | 73.44 | 288.45 | 115.38 | — | 144.23 | (22.41) | 79.88 | 39.16 | 3,884.14 |
| 9 | 82.21 | 267.39 | 118.84 | — | 148.55 | — | 82.21 | 36.86 | 3,884.14 |
| 10 | 90.15 | 244.81 | 122.41 | — | 153.01 | 23.77 | 83.32 | 34.18 | 3,907.91 |

### Operating balance sheet

| Period | Operating cash | Core NWC | Net depreciable assets | Goodwill | Other net operating assets | Net operating assets | Debt | Equity funding | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 400.00 | 25.93 | 2,975.75 | 2,739.00 | 130.00 | 6,270.67 | 4,764.36 | 1,506.31 | 0.00 |
| 2 | 400.00 | 25.91 | 2,732.22 | 2,739.00 | 130.00 | 6,027.13 | 4,575.16 | 1,451.97 | 0.00 |
| 3 | 400.00 | 20.61 | 2,505.47 | 2,739.00 | 130.00 | 5,795.07 | 4,394.89 | 1,400.18 | 0.00 |
| 4 | 400.00 | 15.59 | 2,292.37 | 2,739.00 | 130.00 | 5,576.96 | 4,225.45 | 1,351.51 | 0.00 |
| 5 | 400.00 | 10.60 | 2,117.42 | 2,739.00 | 130.00 | 5,397.02 | 4,085.66 | 1,311.36 | 0.00 |
| 6 | 400.00 | 5.44 | 1,981.47 | 2,739.00 | 130.00 | 5,255.91 | 3,976.04 | 1,279.87 | 0.00 |
| 7 | 400.00 | — | 1,897.46 | 2,739.00 | 130.00 | 5,166.46 | 3,906.55 | 1,259.91 | 0.00 |
| 8 | 400.00 | — | 1,868.61 | 2,739.00 | 130.00 | 5,137.61 | 3,884.14 | 1,253.47 | 0.00 |
| 9 | 400.00 | — | 1,868.61 | 2,739.00 | 130.00 | 5,137.61 | 3,884.14 | 1,253.47 | 0.00 |
| 10 | 400.00 | — | 1,899.21 | 2,739.00 | 130.00 | 5,168.21 | 3,907.91 | 1,260.30 | 0.00 |

No accounting goodwill impairment is imposed because it would reduce goodwill and equity equally without changing owner cash flow. The operating path already reflects the lower cash flows that would cause an impairment.

### O3 valuation

| Component | Value |
|---|---:|
| PV of periods 1–10 | 121.41 |
| Period-11 revenue | 6,303.96 |
| Period-11 NOPAT | 283.68 |
| `R = r` | 9.32% |
| Period-11 NOPAT reinvested, `g/R` | 32.1888% |
| Period-11 net investment | 91.31 |
| Period-11 owner cash flow | 76.83 |
| Terminal value | 1,215.74 |
| PV of terminal value | 498.70 |
| Net excess assets | (263.00) |
| Unfloored/floored equity value | 357.11 |
| **Value per share** | **$3.95** |

The low equity value arises from the combination of weak margins and interest expense, not from an assumed default.

## O4 — Financial Restructuring

This outcome is valued through a recovery waterfall. The haircuts are judgments for a processor that has lost critical network, sponsor-bank, cybersecurity or funding access. No restructuring expense is deducted, making the recovery optimistic.

### Asset recovery

| Asset | Pro-forma carrying amount | Recovery | Recovered value |
|---|---:|---:|---:|
| Unrestricted cash after convert and Paramount | 466.00 | 100% | 466.00 |
| Net settlement assets | 10.00 | 100% | 10.00 |
| Accounts receivable | 740.00 | 70% | 518.00 |
| Prepaids | 127.00 | 25% | 31.75 |
| Equipment for lease | 265.00 | 30% | 79.50 |
| Property and equipment | 42.00 | 50% | 21.00 |
| Capitalized customer-acquisition assets | 109.00 | 10% | 10.90 |
| Other acquired intangibles | 2,764.00 | 5% | 138.20 |
| Other assets | 78.00 | 25% | 19.50 |
| Goodwill, ROU and deferred-tax assets | 3,383.00 | 0% | — |
| **Recovered assets** |  |  | **1,294.85** |

### Claims ahead of common

| Claim | Amount |
|---|---:|
| Pro-forma debt principal | 4,906.00 |
| Accounts payable | 648.00 |
| Accrued liabilities | 270.00 |
| TRA liability | 227.00 |
| Lease liabilities | 57.00 |
| Other liabilities | 37.00 |
| Preferred liquidation preference | 1,000.00 |
| **Claims ahead of common** | **7,145.00** |
| **Unfloored common recovery** | **(5,850.15)** |
| **Floored common recovery/share** | **$0.00** |

Paramount’s performance earnout is excluded from this distress waterfall, since the assumed operating failure would probably prevent the performance condition from being earned. Including it would only increase the deficit. Balance-sheet inputs are from Shift4’s September 2026 balance sheet, debt, preferred and contingent-liability footnotes. ([Shift4, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), balance sheet and Notes 5, 15 and liquidity “Cash Requirements,” retrieved November 24, 2026.)

## Material assumptions and evidence

### Period 1 and revenue paths

Shift4 reported Q3 revenue of $1,073m payments, $139m TFS and $107m subscription/other. The model’s pre-growth exit rates are $1,070m, $125m and $100m per quarter, respectively: payments is approximately the latest run rate while TFS and subscription are below the seasonally strong Q3 rate. Management’s FY2026 GRLNF guidance of $2.45–$2.46bn, less $1.821bn reported for nine months, implies only $629–$639m in Q4 versus $648m in Q3. ([Shift4, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Note 3 revenue and MD&A revenue tables; [Shift4, Q3 2026 Shareholder Letter](https://investors.shift4.com/sec-filings/all-sec-filings/content/0001794669-26-000049/ex991q3.htm), pp. 1 and 6–12, retrieved November 24, 2026.)

Period 1 is calculated as:

`exit annual rate × [37/365 + 328/365 × (1 + period-1 growth)]`.

This uses the remaining 37 days of FY2026 and 328 days of FY2027 rather than applying a growth rate to TTM revenue.

| ID | Payments growth, P1→P10 | TFS growth, P1→P10 | Subscription growth, P1→P10 | Classification and evidence |
|---|---|---|---|---|
| O1 | 12%, 11%, 10%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4% | 8%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.5%, 3.25%, 3% | 3%, 5%, 5%, 5%, 4.5%, 4%, 3.5%, 3.25%, 3%, 3% | [J] Payments starts below Q3’s 14% organic payments-GRLNF growth; TFS assumes cross-selling and synergy realization. Shift4 reported 15-country Shift4 One availability and nearly $50m expected exit synergies, but conversion cohorts are undisclosed. |
| O2 | 7%, 6.5%, 6%, 5.5%, 5%, 4.5%, 4%, 3.5%, 3.25%, 3% | 3% each period | 0%, 2%, 2.5%, then 3% | [J] Payment growth fades toward market growth while TFS and software fail to create excess economics. |
| O3 | 2%, 1%, 0%, 1%, 2%, 2.5%, then 3% | (12%), (8%), (5%), 0%, 2%, then 3% | (5%), (3%), (2%), 0%, 2%, then 3% | [J] Global Blue renewals/cross-selling disappoint while core payments survive. Nonexclusive TFS contracts and policy exposure support a distinct retrenchment path. |

Paramount is not modeled as a separately disclosed segment because no revenue, earnings or balance sheet has been filed. Its contribution is embedded in the outcome growth paths. The $143m initial cash payment is deducted, while $87m—half the $174m maximum earnout—is treated as a financing claim [J]. ([Shift4, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), MD&A “Pending Acquisition”; [Shift4, “Shift4 Completes Acquisition of Paramount Commerce”](https://investors.shift4.com/news-events/press-releases/detail/312/shift4-completes-acquisition-of-paramount-commerce), November 24, 2026; retrieved November 24, 2026.)

### Costs, reinvestment and tax paths

| ID | EBIT margin P1→P10 | D&A/revenue P1→P10 | Capex/revenue P1→P10 | Other reinvestment/revenue P1→P10 | Ending core NWC/revenue | Tax path |
|---|---|---|---|---|---|---|
| O1 | 10%, 11%, 12%, 13%, 14%, 14.5%, then 15% | 10.5%, 9.5%, 8.5%, 7.5%, 6.5%, 5.5%, 5%, 4.5%, 4%, 4% | 3.2% fading to 2.5% | 4.5% fading to 3.0% | (0.5%) | 20%, 22%, 23%, 24%, then 25% |
| O2 | 9%, 9.25%, 9.5%, 9.75%, then 10% | Same as O1 | 3.0% fading to 2.3% | 4.0% fading to 2.8% | (1.0%) | 18%, 20%, 22%, 24%, then 25% |
| O3 | 5.5%, 4.5%, 4%, 4.5%, 5%, 5.5%, then 6% | 10.5%, 10%, 9.5%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4% | 2.5% fading to 2.0% | 3.0% fading to 2.5% | 0.5% fading to zero | 0%, 0%, 0%, 10%, 15%, 20%, 23%, then 25% |

These are judgments anchored to Shift4’s TTM 8.18% operating margin, 10.91% D&A/revenue, 3.05% equipment/PPE capex and 4.22% capitalized software, customer-acquisition and residual-buyout reinvestment. Acquired-intangible amortization fades as current assets expire, but D&A cannot exceed the depreciable asset balance plus current additions.

O1 and O2 retain recurring merchant equipment, software and customer-acquisition spending. O3 cuts growth investment but does not eliminate maintenance spending. No unidentified future acquisition is modeled: adding acquisition revenue without its cash purchase price would overstate value.

Shift4’s FY2025 effective tax rate was 24.7%, compared with a 21% federal statutory rate plus state and foreign items; cash taxes were $63m. At December 2025 it had $276m federal and $328m state NOL carryforwards, a $176m NOL/credit deferred-tax asset and $103m interest-deduction carryforward. Early model tax rates reflect those attributes and then converge to 25%; no tax benefit is recognized on pretax losses. Jurisdictional restrictions and valuation allowances are not separately modeled. ([Shift4, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Note 16 “Income Taxes,” statutory-rate reconciliation, cash taxes and NOL disclosures, retrieved November 24, 2026.)

SBC is 1.8% of revenue in O1/O2 and 2.0% in O3 [J], close to TTM SBC/revenue of 1.85% [D]. It is already included in operating margins and is never added back.

### Capital structure, shares and excess assets

- Latest reported debt carrying value was $5,483m and equity was $1,575m, giving `L = 77.68489657% [D]`. The financing sensitivity uses this same latest-balance-sheet ratio. Debt principal was $5,539m. ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), balance sheet and Note 5 “Debt,” retrieved November 24, 2026.)

- Opening forecast debt is $4,906m [D], equal to $5,539m less the $633m prefunded convertible repayment. The model treats repayment as occurring at the valuation date; this understates period-1 interest by the convert’s 0.90% effective cost for the remaining pre-maturity period, an immaterial approximately $4m before tax.

- Ongoing debt costs 6.32853649% [D], the principal-weighted effective rate of the $1,990m term loan at 6.35%, $1,650m notes at 6.90% and $1,266m euro notes at 5.55%. Existing debt is refinanced indefinitely at that rate. This is a material judgment: actual future refinancing spreads could differ.

- Each period’s borrowing equals `L × (capex − D&A + WC investment + other reinvestment)`. Negative investment repays debt. The no-new-borrowing sensitivity sets this amount and terminal borrowing to zero while refinancing opening debt.

- Operating liabilities include accounts payable, accrued expenses, leases, deferred taxes and matched settlement liabilities. Settlement assets and settlement/warehouse funding are netted. Conventional debt, preferred stock, the TRA and acquisition earnouts are financing claims. No material pension liability was disclosed.

- Reported cash was $1,242m. Pro forma cash is `1,242 − 633 convert − 143 Paramount = 466`. Minimum operating cash is $400m [J], slightly above one month of TTM cash operating costs, producing $66m gross excess cash. From that, the model deducts the $227m TRA, $15m existing contingent liabilities and $87m Paramount earnout midpoint: `66 − 329 = $(263)m` net excess assets. Settlement cash is excluded. Actual post-Paramount cash and earnout fair value have not yet been filed.

- The share count is `74.943944m` October 31 basic shares + `2.897424m` unvested awards + `12.533629m` high-end preferred conversion shares = `90.374997m [D/J]`. It is deliberately conservative and is not a GAAP treasury-stock-method count. The shares remain constant. Preferred dividends of $61m in period 1 and $25m in period 2 are deducted before the May 2028 mandatory conversion; thereafter the preferred claim is represented by the included conversion shares. Price-dependent note dilution is excluded because principal is cash-settled and no stock-price input is permitted. ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), cover, “Stockholders’ Equity,” “Earnings Per Share,” preferred obligations and convertible-note disclosures, retrieved November 24, 2026.)

### Operating balance sheet and normalization

Opening core NWC is `740 AR + 127 prepaid − 648 AP − 270 accrued = $(51)m [D]`. Opening net depreciable operating assets are `265 equipment + 42 PPE + 55 ROU + 109 capitalized customer acquisition + 2,764 other intangibles = $3,235m [D]`. Other net operating assets are `$130m [D]`, principally deferred-tax and other assets net of deferred-tax, lease and other operating liabilities. Goodwill remains $2,739m.

The balance sheet holds $400m operating cash and other net operating assets constant, rolls depreciable assets by additions less D&A, and sets working capital from each outcome’s ratio. Settlement assets and liabilities equal 14% of revenue and net to zero. ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), balance sheet and cash/settlement disclosures, retrieved November 24, 2026.)

Nonoperating interest income, investment gains, TRA revaluations and foreign-exchange items are excluded. Acquisition and restructuring costs are not mechanically added back; the normalized operating-margin paths include a continuing economic integration burden. SBC remains an expense.

Owner cash flow is:

`normalized NI common + D&A − capex − WC investment − other reinvestment + net borrowing`.

Negative owner cash flow is retained as an equity contribution discounted at `r`, without issuing shares.

### Terminal growth, margins and return on capital

Terminal growth is 3.0% [J]. It is below CBO’s central nominal-economic-growth range and reflects a mature company rather than indefinite market-share gains. The Federal Reserve’s longer-run inflation objective is 2%, while CBO projects real GDP growth averaging 1.8% from 2027–2036. ([Federal Reserve, “2025 Statement on Longer-Run Goals and Monetary Policy Strategy,” inflation section](https://www.federalreserve.gov/monetarypolicy/monetary-policy-strategy-tools-and-communications-statement-on-longer-run-goals-monetary-policy-strategy-2025.htm); [Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036,” Chapter 2, Gross Domestic Product](https://www.cbo.gov/publication/62105); retrieved November 24, 2026.)

O1’s 17% return on new capital is benchmarked to Adyen:

- 2025 NOPAT: `€1,109.902m EBIT × (1 − 23.78%) = €845.97m [D]`.
- Average invested capital: `[(12,256.849 − 6,787.358) + (11,425.279 − 7,017.697)]/2 = €4,938.54m [D]`.
- Derived ROIC: `17.1299%`.

Adyen’s figures are from its 2025 statement of comprehensive income, balance sheet and income-tax note. Settlement payables remain in current liabilities, so this is a conservative total-assets-minus-current-liabilities benchmark. ([Adyen, 2025 Annual Report](https://investors.adyen.com/financials/2025), pp. 157–158 and Note 7.1 p. 178, retrieved November 24, 2026.)

Shift4’s comparable approximate historical ROIC is only 5.31% [D]: TTM NOPAT of `$403m × (1 − 48/195) = $303.80m`, divided by average invested capital of `$5,722m`. This is an approximation because the endpoints are December 2025 and September 2026 and acquisition timing distorts the denominator.

For O2 and O3 no moat survives past period 10, so `R = r = 9.32%`. Period-11 reinvestment is therefore 32.1888% of NOPAT. O1 reinvests 17.6471% at `R = 17%`.

The pre-fade sensitivity holds period-1 operating margin, D&A/revenue, capex/revenue and NWC/revenue constant through period 10; other reinvestment follows the base path. D&A is capped at the available depreciable-asset balance.

## Required tables

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | 15.0% | [J] Above Toast’s Q3 2026 gross-revenue margin of `165/1,981 = 8.33%`, but well below Adyen’s non-comparable net-revenue EBIT margin of `1,109.9/2,364.2 = 46.9%`. It requires material cross-selling and acquired-amortization runoff. ([Toast Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1650164/000165016426000216/tost-20260930.htm), statements of operations; Adyen Annual Report pp. 157–158; retrieved November 24, 2026.) | Customer captivity, scale, complex-venue know-how, TFS network position and regulated access persist together. | 17.00% | Adyen 2025 derived ROIC of 17.13% |
| O2 | 10.0% | [J] Toast’s Q3 2026 gross-revenue operating margin was 8.33%; 10% assumes another decade of scale but no excess-return barrier. | None | 9.32% | None; `R = r` |
| O3 | 6.0% | Global Payments reported a 5.9% nine-month 2026 operating margin after Worldpay integration. ([Global Payments Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1123360/000112336026000093/gpn-20260930.htm), MD&A “Operating Income and Operating Margin,” retrieved November 24, 2026.) | None | 9.32% | None; `R = r` |

### Sensitivities

| ID | Base minus 100 bp (`r=8.32%`) | Base plus 100 bp (`r=10.32%`) | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $120.88 | $83.76 | $88.18 | $72.82 |
| O2 | $48.49 | $34.55 | $30.61 | $45.41 |
| O3 | $5.55 | $2.75 | $1.57 | $10.41 |
| O4 | N/A—recovery value | N/A—recovery value | N/A—restructuring | N/A—restructuring |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 0.35 | $99.34 |
| O2 | Processor Equilibrium | 0.40 | $40.48 |
| O3 | Roll-up Retrenchment | 0.20 | $3.95 |
| O4 | Financial Restructuring | 0.05 | $0.00 |
| **Probability-weighted finding** |  | **1.00** | **$51.75** |