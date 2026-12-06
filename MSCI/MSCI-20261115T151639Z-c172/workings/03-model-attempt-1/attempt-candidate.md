**Constants —** `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield on November 13, 2026 ([Treasury, Daily Par Yield Curve, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` Damodaran implied U.S. ERP on November 1, 2026, trailing 12 months with adjusted payout ([Damodaran, ERP panel](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date November 15, 2026; diluted shares 71.7m; excess assets $7.4m; `L = $6,716.9m debt / $3,693.1m invested capital = 181.8770%`; schedules are USD millions except percentages and per-share USD.

# MSCI Inc. — Model stage

“Fact” means reported by a primary source; “Derived” means reproduced by [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261115T151639Z-c172/workings/03-model-dcf.ps1); “Judgment” identifies a forecast assumption. The script begins with the required decimal test, `2 + 3 = 5`, uses repeated decimal multiplication for discount factors, and verifies that probabilities equal exactly 1.000000000.

Adjusted EBITDA in the schedules includes SBC expense. Acquisition-related transaction costs are normalized out. Net income is attributable to common because MSCI reports no minority claim. “Capex” below is property/equipment capex; capitalized software is shown separately as other identified reinvestment. Working-capital investment is positive when it uses cash. `ΔDebt` is policy net borrowing.

## O1 — Integrated Platform, 24%

New AI/data products, Analytics workflows and private-market products monetize, but management’s reinvestment posture prevents a pure margin-expansion case. The path starts below current Index growth, while requiring sustained improvement in Analytics and Private Assets. Q3 reported Index organic subscription run-rate growth of 11.7%, Analytics 7.5%, S&C 2.4%, and Private Assets 9.2%; Analytics and Private Assets nevertheless had falling year-to-date EBITDA. **Facts.** ([MSCI Q3 earnings release, segment tables and discussion](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm))

**Value: $487.48/share; value with net borrowing set to zero: $479.15/share.**

### Segment revenue schedule — Derived

| P | End date | Index | Analytics | S&C | Private Assets | Total |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2,279.4 | 830.8 | 397.7 | 332.7 | 3,840.6 |
| 2 | 2028-11-15 | 2,461.7 | 913.8 | 425.6 | 376.0 | 4,177.1 |
| 3 | 2029-11-15 | 2,658.6 | 1,005.2 | 455.4 | 424.9 | 4,544.1 |
| 4 | 2030-11-15 | 2,871.3 | 1,105.8 | 487.2 | 480.1 | 4,944.4 |
| 5 | 2031-11-15 | 3,101.0 | 1,216.3 | 521.3 | 542.5 | 5,381.2 |
| 6 | 2032-11-15 | 3,318.1 | 1,325.8 | 555.2 | 602.2 | 5,801.4 |
| 7 | 2033-11-15 | 3,517.2 | 1,431.9 | 588.5 | 656.4 | 6,194.0 |
| 8 | 2034-11-15 | 3,701.8 | 1,532.1 | 618.0 | 705.6 | 6,557.6 |
| 9 | 2035-11-15 | 3,868.4 | 1,624.0 | 645.8 | 748.0 | 6,886.2 |
| 10 | 2036-11-15 | 4,023.2 | 1,705.2 | 671.6 | 785.4 | 7,185.4 |

### Income, owner cash and operating balance sheet — Derived

| P | Adj. EBITDA | D&A | EBIT | Op. margin | Interest | Pretax | Tax | Net income | Capex | Software | WC | ΔDebt | Owner cash | Ending IC | Ending debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,386.6 | 218.9 | 2,167.7 | 56.44% | 288.8 | 1,878.9 | 352.3 | 1,526.6 | 44.2 | 172.8 | 0.0 | (3.5) | 1,525.0 | 3,691.2 | 6,713.4 | (3,022.2) |
| 2 | 2,604.2 | 236.0 | 2,368.2 | 56.69% | 292.0 | 2,076.2 | 394.5 | 1,681.7 | 48.0 | 188.0 | 0.0 | 0.0 | 1,681.7 | 3,691.2 | 6,713.4 | (3,022.2) |
| 3 | 2,842.6 | 254.5 | 2,588.1 | 56.96% | 298.7 | 2,289.4 | 441.9 | 1,847.5 | 52.3 | 204.5 | 0.0 | 4.1 | 1,849.4 | 3,693.5 | 6,717.5 | (3,024.1) |
| 4 | 3,103.8 | 271.9 | 2,831.9 | 57.27% | 312.4 | 2,519.5 | 493.8 | 2,025.7 | 56.9 | 222.5 | 0.0 | 13.5 | 2,031.8 | 3,700.9 | 6,731.0 | (3,030.2) |
| 5 | 3,390.2 | 290.6 | 3,099.6 | 57.60% | 329.8 | 2,769.8 | 551.2 | 2,218.6 | 61.9 | 242.2 | 0.0 | 24.5 | 2,229.6 | 3,714.3 | 6,755.5 | (3,041.2) |
| 6 | 3,666.8 | 307.5 | 3,359.3 | 57.91% | 334.4 | 3,024.9 | 608.0 | 2,416.9 | 66.7 | 261.1 | 0.0 | 36.9 | 2,433.6 | 3,734.6 | 6,792.4 | (3,057.8) |
| 7 | 3,921.7 | 322.1 | 3,599.6 | 58.11% | 339.6 | 3,259.9 | 658.5 | 2,601.4 | 71.2 | 278.7 | 0.0 | 50.7 | 2,624.3 | 3,762.5 | 6,843.1 | (3,080.6) |
| 8 | 4,160.1 | 334.4 | 3,825.6 | 58.34% | 345.6 | 3,480.1 | 706.5 | 2,773.6 | 72.1 | 295.1 | 0.0 | 59.6 | 2,800.4 | 3,795.3 | 6,902.8 | (3,107.5) |
| 9 | 4,376.3 | 344.3 | 4,032.0 | 58.55% | 352.0 | 3,680.0 | 750.7 | 2,929.3 | 75.7 | 309.9 | 0.0 | 75.1 | 2,963.1 | 3,836.6 | 6,977.9 | (3,141.3) |
| 10 | 4,570.1 | 359.3 | 4,210.8 | 58.60% | 359.4 | 3,851.4 | 789.5 | 3,061.9 | 79.0 | 323.3 | 0.0 | 78.4 | 3,097.2 | 3,879.7 | 7,056.3 | (3,176.6) |

Terminal numerator from period 10: revenue $7,436.9m; adjusted EBITDA margin 63.60%; operating margin 58.60%; net income $3,170.2m; D&A $371.8m; property capex $81.8m; software $334.7m; working capital $0; net investment $44.6m; terminal net borrowing $81.2m; owner cash $3,206.8m. With `g=3.50%`, terminal value is `3,206.8 / (9.56%−3.50%) = $52,917.0m`.

| PV of P1–P10 cash | Terminal value | PV terminal | Excess assets | Equity value | Unfloored/share | Reported/share |
|---:|---:|---:|---:|---:|---:|---:|
| 13,708.6 | 52,917.0 | 21,236.1 | 7.4 | 34,952.1 | 487.48 | **487.48** |

## O2 — Index Compounding, 50%

The provider-specific Index ecosystem remains intact, BlackRock stays contracted through March 2035, and adjacent businesses remain useful but do not transform the company. BlackRock represented 19.8% of 9M2026 Index revenue; the amended contract runs to March 31, 2035 and then auto-renews unless terminated. **Facts.** ([MSCI Q3 10-Q, Concentrations, p. 10](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm); [MSCI January 27, 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm))

**Value: $358.44/share; value with net borrowing set to zero: $353.62/share.**

### Segment revenue schedule — Derived

| P | End date | Index | Analytics | S&C | Private Assets | Total |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2,242.1 | 797.4 | 381.4 | 317.1 | 3,737.9 |
| 2 | 2028-11-15 | 2,376.6 | 837.3 | 389.0 | 339.3 | 3,942.2 |
| 3 | 2029-11-15 | 2,519.2 | 879.1 | 396.8 | 363.0 | 4,158.1 |
| 4 | 2030-11-15 | 2,670.4 | 923.1 | 404.7 | 388.4 | 4,386.6 |
| 5 | 2031-11-15 | 2,830.6 | 969.2 | 412.8 | 415.6 | 4,628.3 |
| 6 | 2032-11-15 | 2,972.1 | 1,012.8 | 425.2 | 440.6 | 4,850.7 |
| 7 | 2033-11-15 | 3,105.9 | 1,053.4 | 437.9 | 462.6 | 5,059.8 |
| 8 | 2034-11-15 | 3,230.1 | 1,090.2 | 451.1 | 481.1 | 5,252.5 |
| 9 | 2035-11-15 | 3,343.2 | 1,122.9 | 464.6 | 497.9 | 5,428.6 |
| 10 | 2036-11-15 | 3,460.2 | 1,156.6 | 478.5 | 515.4 | 5,610.7 |

### Income, owner cash and operating balance sheet — Derived

| P | Adj. EBITDA | D&A | EBIT | Op. margin | Interest | Pretax | Tax | Net income | Capex | Software | WC | ΔDebt | Owner cash | Ending IC | Ending debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,326.3 | 213.1 | 2,113.3 | 56.54% | 288.8 | 1,824.5 | 342.1 | 1,482.4 | 43.0 | 164.5 | 0.0 | (10.2) | 1,477.8 | 3,687.5 | 6,706.7 | (3,019.2) |
| 2 | 2,450.9 | 222.7 | 2,228.2 | 56.52% | 291.7 | 1,936.5 | 367.9 | 1,568.5 | 45.3 | 173.5 | 0.0 | (7.2) | 1,565.3 | 3,683.6 | 6,699.5 | (3,016.0) |
| 3 | 2,583.5 | 232.9 | 2,350.6 | 56.53% | 298.1 | 2,052.5 | 396.1 | 1,656.4 | 45.7 | 183.0 | 0.0 | (7.6) | 1,652.9 | 3,679.4 | 6,692.0 | (3,012.6) |
| 4 | 2,722.6 | 241.3 | 2,481.3 | 56.57% | 311.2 | 2,170.2 | 425.4 | 1,744.8 | 48.3 | 193.0 | 0.0 | 0.0 | 1,744.8 | 3,679.4 | 6,692.0 | (3,012.6) |
| 5 | 2,870.6 | 249.9 | 2,620.6 | 56.62% | 327.9 | 2,292.7 | 456.3 | 1,836.5 | 50.9 | 203.6 | 0.0 | 8.4 | 1,840.3 | 3,684.0 | 6,700.4 | (3,016.4) |
| 6 | 3,002.6 | 257.1 | 2,745.5 | 56.60% | 331.7 | 2,413.9 | 485.2 | 1,928.7 | 50.9 | 213.4 | 0.0 | 13.2 | 1,934.6 | 3,691.3 | 6,713.6 | (3,022.3) |
| 7 | 3,125.2 | 263.1 | 2,862.1 | 56.57% | 335.7 | 2,526.4 | 510.3 | 2,016.1 | 53.1 | 222.6 | 0.0 | 23.0 | 2,026.4 | 3,703.9 | 6,736.6 | (3,032.7) |
| 8 | 3,237.5 | 267.9 | 2,969.6 | 56.54% | 340.2 | 2,629.4 | 533.8 | 2,095.6 | 52.5 | 236.4 | 0.0 | 38.2 | 2,112.8 | 3,725.0 | 6,774.8 | (3,049.9) |
| 9 | 3,347.5 | 271.4 | 3,076.1 | 56.66% | 345.5 | 2,730.6 | 557.0 | 2,173.5 | 54.3 | 244.3 | 0.0 | 49.4 | 2,195.7 | 3,752.1 | 6,824.2 | (3,072.1) |
| 10 | 3,461.3 | 280.5 | 3,180.7 | 56.69% | 351.4 | 2,829.3 | 580.0 | 2,249.3 | 56.1 | 252.5 | 0.0 | 51.0 | 2,272.3 | 3,780.2 | 6,875.2 | (3,095.1) |

Terminal: revenue $5,779.0m; adjusted EBITDA margin 61.69%; operating margin 56.69%; net income $2,317.6m; D&A $289.0m; capex $57.8m; software $260.1m; WC $0; net investment $28.9m; net borrowing $52.6m; owner cash $2,341.3m. With `g=3.00%`, terminal value is $35,689.9m.

| PV of P1–P10 cash | Terminal value | PV terminal | Excess assets | Equity value | Unfloored/share | Reported/share |
|---:|---:|---:|---:|---:|---:|---:|
| 11,369.7 | 35,689.9 | 14,322.7 | 7.4 | 25,699.8 | 358.44 | **358.44** |

## O3 — Workflow Squeeze, 20%

Index survives, but Analytics, S&C and Private Assets lose pricing or workflow relevance. The path reflects Analytics’ 9M expense growth of 14.8% against 7.2% revenue growth, Private Assets’ 7.9% EBITDA decline, and S&C’s 91.0% Q3 retention and negative Q3 net recurring sales. **Facts.** ([MSCI Q3 earnings release, Tables 1B–1D](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm); [MSCI Q3 10-Q, Retention Rate, pp. 37–39](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm))

**Value: $214.73/share; value with net borrowing set to zero: $212.03/share.**

### Segment revenue schedule — Derived

| P | End date | Index | Analytics | S&C | Private Assets | Total |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2,204.9 | 764.0 | 368.2 | 306.6 | 3,643.8 |
| 2 | 2028-11-15 | 2,293.1 | 764.0 | 360.9 | 315.8 | 3,733.8 |
| 3 | 2029-11-15 | 2,384.8 | 764.0 | 353.7 | 325.3 | 3,827.8 |
| 4 | 2030-11-15 | 2,480.2 | 764.0 | 346.6 | 335.1 | 3,925.8 |
| 5 | 2031-11-15 | 2,579.4 | 764.0 | 339.7 | 345.1 | 4,028.2 |
| 6 | 2032-11-15 | 2,656.8 | 756.4 | 336.3 | 352.0 | 4,101.4 |
| 7 | 2033-11-15 | 2,723.2 | 748.8 | 332.9 | 359.1 | 4,164.0 |
| 8 | 2034-11-15 | 2,777.7 | 745.1 | 331.2 | 364.4 | 4,218.4 |
| 9 | 2035-11-15 | 2,819.3 | 745.1 | 331.2 | 368.1 | 4,263.7 |
| 10 | 2036-11-15 | 2,847.5 | 745.1 | 331.2 | 371.8 | 4,295.6 |

### Income, owner cash and operating balance sheet — Derived

| P | Adj. EBITDA | D&A | EBIT | Op. margin | Interest | Pretax | Tax | Net income | Capex | Software | WC | ΔDebt | Owner cash | Ending IC | Ending debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,249.6 | 211.3 | 2,038.3 | 55.94% | 288.8 | 1,749.4 | 328.0 | 1,421.4 | 40.1 | 156.7 | 0.0 | (26.5) | 1,409.5 | 3,678.5 | 6,690.4 | (3,011.9) |
| 2 | 2,230.8 | 209.1 | 2,021.7 | 54.15% | 291.0 | 1,730.7 | 328.8 | 1,401.9 | 41.1 | 156.8 | 0.0 | (20.4) | 1,392.7 | 3,667.3 | 6,670.0 | (3,002.7) |
| 3 | 2,215.9 | 202.9 | 2,013.1 | 52.59% | 296.8 | 1,716.2 | 331.2 | 1,385.0 | 40.2 | 156.9 | 0.0 | (10.4) | 1,380.3 | 3,661.6 | 6,659.6 | (2,998.0) |
| 4 | 2,199.4 | 196.3 | 2,003.1 | 51.02% | 309.7 | 1,693.5 | 331.9 | 1,361.5 | 41.2 | 157.0 | 0.0 | 3.6 | 1,363.1 | 3,663.5 | 6,663.1 | (2,999.6) |
| 5 | 2,198.1 | 189.3 | 2,008.8 | 49.87% | 326.5 | 1,682.3 | 334.8 | 1,347.5 | 40.3 | 153.1 | 0.0 | 7.3 | 1,350.8 | 3,667.6 | 6,670.5 | (3,002.9) |
| 6 | 2,222.3 | 180.5 | 2,041.8 | 49.78% | 330.2 | 1,711.6 | 344.0 | 1,367.6 | 41.0 | 147.7 | 0.0 | 14.9 | 1,374.3 | 3,675.8 | 6,685.4 | (3,009.6) |
| 7 | 2,234.4 | 170.7 | 2,063.7 | 49.56% | 334.3 | 1,729.4 | 349.3 | 1,380.1 | 39.6 | 141.6 | 0.0 | 18.9 | 1,388.6 | 3,686.2 | 6,704.3 | (3,018.1) |
| 8 | 2,249.3 | 160.3 | 2,089.0 | 49.52% | 338.6 | 1,750.4 | 355.3 | 1,395.1 | 40.1 | 135.0 | 0.0 | 26.9 | 1,407.1 | 3,701.0 | 6,731.2 | (3,030.2) |
| 9 | 2,251.5 | 149.2 | 2,102.2 | 49.31% | 343.3 | 1,758.9 | 358.8 | 1,400.1 | 38.4 | 127.9 | 0.0 | 31.0 | 1,414.1 | 3,718.0 | 6,762.2 | (3,044.2) |
| 10 | 2,247.2 | 137.5 | 2,109.7 | 49.11% | 348.3 | 1,761.5 | 361.1 | 1,400.4 | 38.7 | 120.3 | 0.0 | 39.1 | 1,418.0 | 3,739.5 | 6,801.3 | (3,061.8) |

Terminal: revenue $4,338.5m; adjusted EBITDA margin 52.31%; operating margin 49.11%; net income $1,410.1m; D&A $138.8m; capex $39.0m; software $121.5m; WC $0; net investment $21.7m; net borrowing $39.5m; owner cash $1,427.9m. With `g=1.00%`, terminal value is $16,681.1m.

| PV of P1–P10 cash | Terminal value | PV terminal | Excess assets | Equity value | Unfloored/share | Reported/share |
|---:|---:|---:|---:|---:|---:|---:|
| 8,694.2 | 16,681.1 | 6,694.3 | 7.4 | 15,395.9 | 214.73 | **214.73** |

## O4 — Benchmark Break, 5%

Fee pressure precedes a period-9 anchor rebenchmarking or contract disruption. Index revenue falls 15% in period 9, with ecosystem spillovers into the adjacent segments; the business then enters a low-return runoff state. The contractual protection through March 2035 is time-boxed and does not support terminal excess returns. BlackRock’s 19.8% Index concentration and the 2026–27 fee revisions establish the exposure, while the long contract and current 97.1% Index retention are contrary evidence. **Facts.** ([MSCI 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm); [MSCI Q3 10-Q, pp. 10 and 38](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm))

**Value: $129.44/share; value with net borrowing set to zero: $143.56/share.** The zero-borrow value is higher because central `L` mechanically requires debt repayment when accounting invested capital contracts.

### Segment revenue schedule — Derived

| P | End date | Index | Analytics | S&C | Private Assets | Total |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2,186.3 | 770.7 | 368.2 | 304.0 | 3,629.2 |
| 2 | 2028-11-15 | 2,251.8 | 778.4 | 360.9 | 310.1 | 3,701.2 |
| 3 | 2029-11-15 | 2,319.4 | 786.2 | 353.7 | 316.3 | 3,775.5 |
| 4 | 2030-11-15 | 2,389.0 | 794.0 | 346.6 | 322.6 | 3,852.2 |
| 5 | 2031-11-15 | 2,460.7 | 802.0 | 339.7 | 329.1 | 3,931.4 |
| 6 | 2032-11-15 | 2,509.9 | 802.0 | 336.3 | 332.4 | 3,980.5 |
| 7 | 2033-11-15 | 2,560.1 | 802.0 | 332.9 | 335.7 | 4,030.6 |
| 8 | 2034-11-15 | 2,598.5 | 802.0 | 329.6 | 339.1 | 4,069.1 |
| 9 | 2035-11-15 | 2,208.7 | 761.9 | 313.1 | 328.9 | 3,612.5 |
| 10 | 2036-11-15 | 2,164.5 | 750.4 | 308.4 | 324.0 | 3,547.3 |

### Income, owner cash and operating balance sheet — Derived

| P | Adj. EBITDA | D&A | EBIT | Op. margin | Interest | Pretax | Tax | Net income | Capex | Software | WC | ΔDebt | Owner cash | Ending IC | Ending debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,202.8 | 210.5 | 1,992.3 | 54.90% | 288.8 | 1,703.5 | 319.4 | 1,384.1 | 38.1 | 145.2 | 0.0 | (49.5) | 1,361.8 | 3,665.9 | 6,667.4 | (3,001.5) |
| 2 | 2,147.4 | 211.0 | 1,936.5 | 52.32% | 290.0 | 1,646.4 | 312.8 | 1,333.6 | 37.0 | 144.3 | 0.0 | (53.9) | 1,309.4 | 3,636.3 | 6,613.5 | (2,977.3) |
| 3 | 2,098.7 | 211.4 | 1,887.3 | 49.99% | 294.3 | 1,593.0 | 307.4 | 1,285.5 | 37.8 | 143.5 | 0.0 | (54.9) | 1,260.8 | 3,606.1 | 6,558.6 | (2,952.5) |
| 4 | 2,048.8 | 211.9 | 1,836.9 | 47.68% | 305.0 | 1,532.0 | 300.3 | 1,231.7 | 36.6 | 142.5 | 0.0 | (59.6) | 1,204.9 | 3,573.3 | 6,499.1 | (2,925.7) |
| 5 | 1,997.7 | 212.3 | 1,785.4 | 45.41% | 318.5 | 1,466.9 | 291.9 | 1,175.0 | 37.3 | 141.5 | 0.0 | (60.8) | 1,147.7 | 3,539.9 | 6,438.3 | (2,898.4) |
| 6 | 1,986.5 | 211.0 | 1,775.5 | 44.61% | 318.7 | 1,456.8 | 292.8 | 1,164.0 | 35.8 | 135.3 | 0.0 | (72.4) | 1,131.4 | 3,500.1 | 6,365.9 | (2,865.8) |
| 7 | 1,971.6 | 209.6 | 1,762.1 | 43.72% | 318.3 | 1,443.8 | 291.6 | 1,152.1 | 36.3 | 129.0 | 0.0 | (80.6) | 1,115.8 | 3,455.8 | 6,285.2 | (2,829.5) |
| 8 | 1,922.2 | 211.6 | 1,710.6 | 42.04% | 317.4 | 1,393.2 | 282.8 | 1,110.4 | 34.6 | 122.1 | 0.0 | (99.9) | 1,065.4 | 3,400.8 | 6,185.3 | (2,784.5) |
| 9 | 1,547.2 | 234.8 | 1,312.3 | 36.33% | 315.5 | 996.9 | 203.4 | 793.5 | 27.1 | 93.9 | 0.0 | (207.0) | 700.4 | 3,287.0 | 5,978.4 | (2,691.3) |
| 10 | 1,333.4 | 212.8 | 1,120.5 | 31.59% | 307.9 | 812.6 | 166.6 | 646.0 | 24.8 | 85.1 | 0.0 | (187.1) | 561.8 | 3,184.2 | 5,791.3 | (2,607.1) |

Terminal: revenue $3,513.6m; adjusted EBITDA margin 37.59%; operating margin 31.59%; net income $640.6m; D&A $210.8m; capex $24.6m; software $84.3m; WC $0; net investment $(101.9)m; net borrowing $(185.3)m; owner cash $557.2m. With `g=−0.95%`, terminal value is $5,301.7m.

| PV of P1–P10 cash | Terminal value | PV terminal | Excess assets | Equity value | Unfloored/share | Reported/share |
|---:|---:|---:|---:|---:|---:|---:|
| 7,145.5 | 5,301.7 | 2,127.6 | 7.4 | 9,280.5 | 129.44 | **129.44** |

## O5 — Capital Distress, 1%

The business follows O2 for three periods, then a severe event cuts period-4 revenue 20% and adjusted EBITDA to $831.6m. Opening debt of $6,703.1m becomes approximately 8.06 times adjusted EBITDA, far beyond the current 4.25-times covenant ceiling. MSCI currently has meaningful headroom—2.90-times covenant leverage, no maturity before 2029, and a $1.6bn revolver—but the outcome explicitly assumes that refinancing or waivers become unavailable. **Facts/condition.** ([MSCI Q3 10-Q, Debt Note pp. 16–17 and Covenants pp. 39–40](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm))

**Value: $55.14/share; value with net borrowing set to zero: $55.31/share.**

Because this is a restructuring mechanism, only owner cash available before the event and common recovery are valued; post-restructuring operating statements do not belong to legacy common equity.

### Pre-event schedule — Derived

| P | End date | Revenue | Adj. EBITDA | EBIT | Interest | Pretax | Tax | Net income | D&A | Capex | Software | ΔDebt | Owner cash | Ending debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 3,737.9 | 2,326.3 | 2,113.3 | 288.8 | 1,824.5 | 342.1 | 1,482.4 | 213.1 | 43.0 | 164.5 | (10.2) | 1,477.8 | 6,706.7 |
| 2 | 2028-11-15 | 3,942.2 | 2,461.5 | 2,244.7 | 291.7 | 1,953.0 | 371.1 | 1,581.9 | 216.8 | 45.3 | 169.5 | (3.6) | 1,580.3 | 6,703.1 |
| 3 | 2029-11-15 | 4,158.1 | 2,606.3 | 2,385.9 | 298.3 | 2,087.6 | 402.9 | 1,684.7 | 220.4 | 45.7 | 174.6 | 0.0 | 1,684.7 | 6,703.1 |

Period 4 event: revenue $3,326.5m, adjusted EBITDA $831.6m, debt/adjusted EBITDA 8.06 times. New lender financing is set to zero once the event occurs. **Zero common recovery is a Judgment**, not a sourced fact: debt claims approximately equal eight times the impaired EBITDA before restructuring costs, so the representative path assigns the reorganized equity to creditors. Actual recovery would depend on restructuring terms that do not yet exist.

| PV of P1–P3 receipts | Common recovery | PV recovery | Excess assets | Equity value | Unfloored/share | Reported/share |
|---:|---:|---:|---:|---:|---:|---:|
| 3,946.4 | 0.0 | 0.0 | 7.4 | 3,953.8 | 55.14 | **55.14** |

# Period-1 comparison and justification

Period 1 covers November 15, 2026 through November 15, 2027. Revenue is constructed as 46/365 of the latest-quarter annualized rate plus 319/365 of the relevant 2027 outcome run rate. This is a daily-weighted implementation of the remaining current quarter and the first quarters of the next year, not a simple TTM growth calculation.

The normalized Q3 operating margin is 56.4%: reported operating income of $502.1m plus the disclosed $1.0m acquisition-related cost, divided by $892.0m revenue. Annualized Q3 D&A is `(45.2 + 6.5) × 4 = $206.8m`; annualized capex is `$50.7m × 4 = $202.8m`. **Facts/Derived.** ([MSCI Q3 10-Q, pp. 5 and 22](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm); [MSCI Q3 earnings release, pp. 1–6](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm))

MSCI provides no revenue or operating-margin guidance. Its 2026 guidance is D&A $195–205m, combined capex $160–170m, and an 18.0%–19.5% tax rate excluding the $88m restructuring benefit. There is no quantitative period-1 management target or signed-contract revenue amount; the BlackRock contract fixes term and fee mechanics but not a public revenue target.

| Outcome | Line | FY2026 guidance | Latest-quarter annualized, normalized | P1 model |
|---|---|---:|---:|---:|
| O1 | Revenue | — | 3,568.0 | 3,840.6 |
|  | Operating margin | — | 56.4% | 56.44% |
|  | Combined capex | 160–170 | 202.8 | 217.0 |
|  | D&A | 195–205 | 206.8 | 218.9 |
|  | Tax rate | 18.0%–19.5% | 18.0% | 18.75% |
| O2 | Revenue | — | 3,568.0 | 3,737.9 |
|  | Operating margin | — | 56.4% | 56.54% |
|  | Combined capex | 160–170 | 202.8 | 207.5 |
|  | D&A | 195–205 | 206.8 | 213.1 |
|  | Tax rate | 18.0%–19.5% | 18.0% | 18.75% |
| O3 | Revenue | — | 3,568.0 | 3,643.8 |
|  | Operating margin | — | 56.4% | 55.94% |
|  | Combined capex | 160–170 | 202.8 | 196.8 |
|  | D&A | 195–205 | 206.8 | 211.3 |
|  | Tax rate | 18.0%–19.5% | 18.0% | 18.75% |
| O4 | Revenue | — | 3,568.0 | 3,629.2 |
|  | Operating margin | — | 56.4% | 54.90% |
|  | Combined capex | 160–170 | 202.8 | 183.3 |
|  | D&A | 195–205 | 206.8 | 210.5 |
|  | Tax rate | 18.0%–19.5% | 18.0% | 18.75% |
| O5 | Revenue | — | 3,568.0 | 3,737.9 |
|  | Operating margin | — | 56.4% | 56.54% |
|  | Combined capex | 160–170 | 202.8 | 207.5 |
|  | D&A | 195–205 | 206.8 | 213.1 |
|  | Tax rate | 18.0%–19.5% | 18.0% | 18.75% |

Every P1 capex figure is more than 2% above the $165m guidance midpoint. The guide applies to calendar 2026, whereas P1 is 87.4% weighted to 2027; moreover, the Q3 annualized rate was already $202.8m. P1 values are only −9.6% to +7.0% from that current run rate.

Every P1 D&A figure is more than 2% above the $200m guidance midpoint. The Q3 annualized rate was already $206.8m, including amortization arising from Compass, Vantager, PM Insights and First Street; P1 values are only 1.8%–5.9% above that run rate. No P1 revenue, margin, capex, D&A or tax assumption is more than 10% from the normalized latest-quarter run rate, and no quantitative period-1 target exists from which it is more than 10% different.

# Owner-cash bridges

The policy bridge is `normalized net income attributable to common + D&A − property capex − working-capital investment − capitalized software − other reinvestment + net borrowing`. SBC remains expensed and is not added back.

| Outcome and representative period | Net income | + D&A | − Capex | − WC | − Software | − Other | + ΔDebt | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1, P10 | 3,061.9 | 359.3 | (79.0) | 0.0 | (323.3) | 0.0 | 78.4 | **3,097.2** |
| O2, P10 | 2,249.3 | 280.5 | (56.1) | 0.0 | (252.5) | 0.0 | 51.0 | **2,272.3** |
| O3, P10 | 1,400.4 | 137.5 | (38.7) | 0.0 | (120.3) | 0.0 | 39.1 | **1,418.0** |
| O4, P10 | 646.0 | 212.8 | (24.8) | 0.0 | (85.1) | 0.0 | (187.1) | **561.8** |
| O5, P3 before event | 1,684.7 | 220.4 | (45.7) | 0.0 | (174.6) | 0.0 | 0.0 | **1,684.7** |

Small differences from adding displayed rounded amounts are rounding only; the script uses unrounded decimals.

# Operating balance sheet and financing

At September 30, 2026:

```text
Total assets                                           5,595.3
Less excess cash                                          (7.4)
Less non-interest-bearing operating liabilities:
  Current operating liabilities                        1,574.9
  Long-term operating-lease liabilities                  149.2
  Deferred-tax liabilities                                29.7
  Other non-current liabilities                          141.0
                                                      --------
Operating invested capital                             3,693.1
Debt, carrying value                                   6,716.9
L = debt / operating invested capital                181.8770%
```

All lines are facts or derived from the September 30 balance sheet. ([MSCI Q3 10-Q, statement of financial condition, p. 4](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm))

`L` exceeds 100% because cumulative repurchases have produced a $3,016.4m shareholder deficit. It is not capped: each period’s net borrowing is exactly `L × (capex + software − D&A + WC + other reinvestment)`. This can require repayment when invested capital contracts and borrowing greater than net investment when it expands. The zero-net-borrowing values expose the valuation effect.

O1–O4 retain `L`. O5 retains it until the restructuring event and then receives no new lender financing. MSCI’s current $1.6bn revolver, 2.90-times covenant leverage versus 4.25 times, and no maturity before 2029 support refinancing in the operating outcomes. The interest path is 4.30%, 4.35%, 4.45%, 4.65%, 4.90%, 4.95%, 5.00%, 5.05%, 5.10% and 5.15%, charged to opening debt; terminal interest is 5.25%. This moves from 2026 interest guidance and existing coupons toward the 5.15% newest note, 5.25% 2035 note and 5.3% revolver rate as the 2029–36 maturities refinance. **Judgment based on filed rates.** ([MSCI Q3 10-Q, Debt Note, pp. 16–17](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm))

No acquisitions or dividends are separate forecast items. Acquired businesses must earn their economics inside segment revenue and margin. Any owner shortfall would remain a negative cash flow discounted at `r`, without issuing shares.

# Discounting

The common 9.56% hurdle produces these repeated-decimal discount factors:

| Period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Factor | 0.912742 | 0.833098 | 0.760403 | 0.694052 | 0.633490 | 0.578213 | 0.527759 | 0.481708 | 0.439675 | 0.401310 |

Terminal value is period-11 owner cash, derived from period-10 ratios and terminal growth, divided by `r−g`. Excess cash is added once. No debt is subtracted separately because net income is after interest and the owner-cash bridge already includes net borrowing. Interest income is zero in the model, removing earnings on excess assets.

# Terminal economics and moat test

CBO projects 2027–36 real GDP growth averaging 1.8%, while the Federal Reserve reaffirms a 2% longer-run PCE inflation objective. Those primary macro references imply a roughly high-3% nominal anchor, with substantial uncertainty; outcome terminal growth is therefore 3.5%, 3.0%, 1.0% and −0.95%, not a uniform perpetual-growth ladder. ([CBO, *Budget and Economic Outlook: 2026–2036*, “Gross Domestic Product”](https://www.cbo.gov/publication/62105/); [Federal Reserve, July 2026 Monetary Policy Report, longer-run goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm))

Terminal reinvestment rate is `net operating investment / NOPAT`. The balance-sheet return is `change in NOPAT / change in invested capital`.

| Outcome | g | P10 total growth | Terminal net investment | Reinvestment rate | g / reinvestment rate | Balance-sheet incremental return | Hurdle | Historical accounting ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.50% | 4.35% | 44.6 | 1.29% | 271.77% | 262.58% | 9.56% | 41.12% |
| O2 | 3.00% | 3.35% | 28.9 | 1.11% | 270.41% | 262.54% | 9.56% | 41.12% |
| O3 | 1.00% | 0.75% | 21.7 | 1.28% | 78.09% | 77.32% | 9.56% | 41.12% |
| O4 | (0.95%) | (1.80%) | (101.9) | (11.55%) | 8.23% | 8.31% | 9.56% | 41.12% |

Historical ROIC is the derived TTM EBIT of $1,910.167m, taxed at 20.5%, divided by $3,693.1m invested capital.

The very high O1–O3 incremental returns are accounting returns, not claims that every economic investment literally earns 78%–272%. Much product research, data maintenance and client implementation is expensed inside margins and therefore never enters accounting invested capital. Nevertheless, returns above `r` require current structural moats:

- O1: the Index provider-specific benchmark network effect, Analytics switching costs, and Private Assets’ proprietary long-duration evidence base.
- O2: principally the structural Index network effect and benchmark-administrator standing. The BlackRock contract is time-boxed and supplies no terminal justification after March 2035.
- O3: only the surviving Index network effect; Analytics, S&C and Private Assets no longer carry terminal excess-return claims.
- O4: the anchor-network moat has eroded, and the derived 8.23%–8.31% terminal return falls below `r`.

The pre-fade sensitivity holds period-5 segment growth, margins, D&A and capex ratios through period 10 before applying terminal growth. It deliberately ignores the central fade and, for O4, the benchmark break:

| Outcome | Central | Pre-fade ratios held | r − 100 bp | r + 100 bp | Net borrowing zero |
|---|---:|---:|---:|---:|---:|
| O1 | 487.48 | 527.89 | 589.87 | 414.33 | 479.15 |
| O2 | 358.44 | 381.64 | 424.72 | 309.76 | 353.62 |
| O3 | 214.73 | 233.93 | 242.69 | 192.60 | 212.03 |
| O4 | 129.44 | 181.30 | 139.71 | 120.74 | 143.56 |
| O5 | 55.14 | N/M | 56.16 | 54.16 | 55.31 |

# Baseline and assumption register

The filed baseline is revenue $3,432.359m, net income $1,383.705m, D&A $197.885m, property capex $39.619m, capitalized software $120.542m and working-capital investment $55.071m for FY2025 plus 9M2026 less 9M2025. **Derived from filed figures.** ([MSCI 2025 Form 10-K, pp. 63–67](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm); [MSCI Q3 2026 10-Q, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm))

| Assumption | Definition and period | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Revenue starting point | Q3 revenue × 4 by segment | Index 2,130.4; Analytics 764.0; S&C 374.8; Private 298.8 | All | **Derived** from Q3 filing; asset-based revenue is market-sensitive |
| P1 timing | 46/365 current run rate + 319/365 next-year outcome run rate | Formula stated above | All | **Judgment** matching valuation-date timing |
| O1 segment growth | P1–5, fading by P10 | 8%/10%/7%/13%, fading to 4%/5%/4%/5% | O1 | **Judgment** from current sales/run rates and unquantified new-product adoption |
| O2 segment growth | P1–5, fading by P10 | 6%/5%/2%/7%, fading to 3.5%/3%/3%/3.5% | O2 | **Judgment** below current Index run rate; fee and market sensitivity remain |
| O3 segment growth | P1–5, fading by P10 | 4%/0%/(2%)/3%, fading to 1%/0%/0%/1% | O3 | **Judgment** reflecting durable Index but displaced adjacent workflows |
| O4 break | Period-9 segment shock | (15%)/(5%)/(5%)/(3%); P10 near terminal runoff | O4 | **Judgment** timed to the 2035 contract end |
| O5 event | P1–3 O2; P4 revenue shock | (20%) revenue, 25% adjusted EBITDA margin | O5 | **Judgment** sufficient to produce restructuring leverage |
| Adjusted EBITDA margins | Segment-level, including SBC | O1 terminal 78%/50%/43%/37%; O2 76%/45%/37%/26%; O3 72%/18%/10%/8%; O4 49%/25%/15%/12% | By outcome | **Judgment** anchored to Q3 reported 77.4%/44.9%/40.8%/24.8% |
| D&A/revenue | Amortization and depreciation | P1 5.7%–5.8%; terminal 5.0%/5.0%/3.2%/6.0% | O1–O4 | **Judgment** from 2021–25 history of 5.25%–6.34% and acquired-intangible runoff |
| Property capex/revenue | Physical and leasehold capex | P1 1.05%–1.15%; terminal 1.1%/1.0%/0.9%/0.7% | O1–O4 | **Judgment** from 2021–25 property-capex history |
| Software/revenue | Capitalized internal software | P1 4.0%–4.5%; terminal 4.5%/4.5%/2.8%/2.4% | O1–O4 | **Judgment**; Q3 combined-capex run rate supports elevated near-term investment |
| Working capital | Cash investment outside earnings | 0 each period | All | **Judgment**: five-year ratios were −4.59%, 1.29%, −1.48%, −3.31%, −0.48%, and TTM +1.60%; no stable positive requirement is evidenced |
| Other reinvestment | Outside capex/software/WC | 0 | All | Acquisitions are not separate forecast items; operating economics must include their costs and benefits |
| Tax | Effective rate | 18.75% P1, fading to 20.5% | O1–O4 | **Judgment** from 2026 guide and normalized history; excludes $88m one-off benefit |
| Financing | `L × net investment` | 181.8770% | O1–O4, O5 before event | **Derived** from filed balance sheet; unusually high because of treasury stock |
| Shares | Constant diluted denominator | 71.7m | All | **Judgment** from 71.5m October 13 cover shares plus 0.2m dilution |
| Excess assets | Unrestricted cash above operating minimum | 7.4 | All | **Derived/Judgment**: $257.4m unrestricted less $250m operating minimum |
| O5 recovery | Legacy common recovery | 0 | O5 | **Judgment**; no actual restructuring terms exist |

# Cash after the latest balance-sheet date

The September 30 balance sheet is the latest available. The earnings release reports $627.2m of repurchases during Q3 and through October 19 versus $552.3m during Q3, implying $74.9m after September 30; it also declares a $2.05 dividend payable November 27. Operating cash generated between September 30 and November 15 and the financing source for the repurchase are not disclosed. ([MSCI Q3 earnings release, pp. 1 and 5](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm))

The model therefore:

- uses the research-stage 71.7m diluted count, which incorporates the later cover-page share count;
- holds September 30 debt, invested capital and $7.4m excess assets unchanged because a one-sided deduction of the repurchase without the intervening operating cash would be unsupported;
- begins forecast receipts on November 15, excluding October 1–November 15 operating cash;
- does not forecast the declared dividend separately, consistent with the rule that dividends are distributions of owner cash rather than an additional value item.

The missing November 15 balance sheet is a limitation. The maximum known one-sided post-balance repurchase adjustment is $74.9m, or about $1.04 per diluted share, but the undisclosed intervening cash generation could offset it.

# Source record

Primary sources were retrieved November 15, 2026, approximately 09:48–09:58 CST:

- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row and methodology.
- Aswath Damodaran, NYU Stern, [Equity Risk Premiums panel](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026.”
- MSCI Inc., [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), financial statements pp. 4–9; Notes 3, 6 and 7 pp. 11–17; segment Note pp. 20–23; MD&A pp. 24–40.
- MSCI Inc., [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm), financial highlights, segment tables, capital allocation and 2026 guidance.
- MSCI Inc., [January 27, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm), Item 1.01, BlackRock agreement.
- MSCI Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), financial statements pp. 63–67 and Notes pp. 69–93. The 2021–24 filed annual reports cited in the Research stage supply the remaining historical ratios.
- Congressional Budget Office, [*The Budget and Economic Outlook: 2026 to 2036*](https://www.cbo.gov/publication/62105/), “Gross Domestic Product.”
- Federal Reserve, [July 2026 Monetary Policy Report—Statement on Longer Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm).

No market quote, consensus forecast, analyst target or reverse DCF entered an outcome, probability or assumption.

# Change log

The outcome mechanisms and probabilities are unchanged. This stage initializes, rather than revises, their per-share values. The detailed paths implement the valuation-date stub and required terminal fade; that is why P10 revenue differs modestly from the Weigh stage’s illustrative amounts.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 24% → 24% | Not previously modeled → $487.48 |
| M2 | O2 | 50% → 50% | Not previously modeled → $358.44 |
| M3 | O3 | 20% → 20% | Not previously modeled → $214.73 |
| M4 | O4 | 5% → 5% | Not previously modeled → $129.44 |
| M5 | O5 | 1% → 1% | Not previously modeled → $55.14 |

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 24% | $487.48 |
| O2 | Index Compounding | 50% | $358.44 |
| O3 | Workflow Squeeze | 20% | $214.73 |
| O4 | Benchmark Break | 5% | $129.44 |
| O5 | Capital Distress | 1% | $55.14 |
|  | **Probability-weighted scenario value** | **100%** | **$346.18** |