`r = 9.32% = 4.91% nominal 10-year Treasury par yield (2026-11-24, [Treasury daily yield curve, 11/24 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) + 4.41% implied U.S. ERP (2026-11-01, trailing-12-month adjusted payout, [Damodaran ERP update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)); valuation date = 2026-11-24; diluted shares = 2.642 billion; excess assets = $149.630 billion; L = 25.9336%; units = USD billions except per-share values and percentages.`

S = sourced fact; D = derived; J = judgment. All forecast schedules and valuations are D from the stated S/J inputs. The auditable calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261124T210026Z-5a15/workings/03-model-dcf.ps1). It uses `[decimal]` throughout, repeated multiplication/division for discount factors, checks that $100 discounted twice at 10% equals $82.644628099174, verifies probabilities sum to 1.00, and verifies every balance sheet balances.

## Outcome schedules

Period 1 ends November 24, 2027. Its segment revenue is:

`37/92 × Q4 2026 segment revenue + 328/365 × FY2027 segment revenue`.

The common Q4 midpoint is $74.5 billion, split $73.55 billion FoA and $0.95 billion RL. FY2026 revenue is therefore $181.712 billion nine-month actual plus $74.5 billion, or $256.212 billion. SBC is included in operating expense and never added back. Interest/investment income on excess assets is excluded.

### O1 — AI Reinforcement

AI ranking and advertising tools reinforce FoA; capacity is utilized; RL losses decline and eventually turn positive.

| P | End | FoA revenue | RL revenue | FoA OI | RL OI | EBIT | SBC embedded | Interest | Tax expense | Cash tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 296.6 | 2.8 | 130.5 | -15.0 | 115.5 | 32.9 | 6.3 | 19.7 | 17.5 | 89.5 |
| 2 | 2028-11-24 | 341.1 | 3.5 | 153.5 | -10.0 | 143.5 | 36.2 | 8.3 | 24.8 | 22.4 | 110.4 |
| 3 | 2029-11-24 | 385.5 | 4.2 | 177.3 | -6.0 | 171.3 | 39.0 | 10.1 | 30.1 | 27.6 | 131.1 |
| 4 | 2030-11-24 | 427.9 | 4.8 | 196.8 | -3.0 | 193.8 | 41.1 | 11.7 | 34.6 | 32.2 | 147.5 |
| 5 | 2031-11-24 | 466.4 | 5.3 | 209.9 | -1.0 | 208.9 | 42.4 | 12.9 | 37.9 | 35.7 | 158.1 |
| 6 | 2032-11-24 | 499.0 | 5.7 | 219.6 | 0.0 | 219.6 | 43.9 | 13.8 | 40.5 | 38.6 | 165.3 |
| 7 | 2033-11-24 | 529.0 | 6.0 | 227.4 | 1.0 | 228.4 | 44.9 | 14.3 | 42.8 | 41.4 | 171.3 |
| 8 | 2034-11-24 | 555.4 | 6.3 | 236.0 | 2.0 | 238.0 | 46.1 | 14.6 | 45.4 | 44.4 | 178.0 |
| 9 | 2035-11-24 | 580.4 | 6.6 | 243.8 | 3.0 | 246.8 | 47.5 | 14.7 | 48.0 | 47.4 | 184.1 |
| 10 | 2036-11-24 | 603.6 | 6.8 | 250.5 | 4.0 | 254.5 | 48.8 | 14.7 | 50.4 | 50.4 | 189.4 |

| P | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner CF | PV owner CF | Operating assets | Operating liabilities | Debt | Common capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 33.6 | 170.7 | -0.3 | 7.5 | 144.2 | 37.4 | -17.2 | -15.8 | 550.5 | 128.9 | 157.8 | 263.7 | 0.000 |
| 2 | 46.2 | 172.3 | -0.7 | 8.6 | 134.0 | 34.8 | 11.2 | 9.3 | 697.1 | 141.0 | 192.6 | 363.5 | 0.000 |
| 3 | 57.4 | 163.6 | -0.8 | 9.7 | 115.2 | 29.9 | 45.8 | 35.0 | 825.0 | 153.1 | 222.5 | 449.4 | 0.000 |
| 4 | 66.5 | 147.1 | 0.3 | 8.7 | 89.5 | 23.2 | 81.2 | 56.9 | 925.6 | 163.6 | 245.7 | 516.3 | 0.000 |
| 5 | 73.1 | 127.3 | 0.8 | 8.5 | 63.5 | 16.5 | 111.1 | 71.1 | 998.8 | 172.7 | 262.2 | 563.9 | 0.000 |
| 6 | 77.5 | 111.0 | -2.3 | 7.6 | 38.7 | 10.0 | 136.6 | 80.1 | 1,048.8 | 183.3 | 272.2 | 593.3 | 0.000 |
| 7 | 80.1 | 96.3 | -1.7 | 7.0 | 21.4 | 5.6 | 155.5 | 83.3 | 1,080.2 | 192.7 | 277.8 | 609.8 | 0.000 |
| 8 | 81.3 | 84.3 | -1.6 | 6.7 | 8.2 | 2.1 | 172.0 | 84.3 | 1,097.3 | 201.0 | 279.9 | 616.5 | 0.000 |
| 9 | 81.5 | 76.3 | -1.0 | 6.5 | 0.3 | 0.1 | 183.9 | 82.4 | 1,105.7 | 208.3 | 280.0 | 617.4 | 0.000 |
| 10 | 81.1 | 73.3 | -0.9 | 6.1 | -2.7 | -0.7 | 191.4 | 78.5 | 1,110.5 | 215.1 | 279.3 | 616.1 | 0.000 |

Period 11: NOPAT $208.090 billion; net investment $48.554 billion; net income $196.507 billion; borrowing $12.592 billion; owner cash flow $160.545 billion. Terminal value is $2,758.505 billion.

Value = $565.267 billion PV of periods 1–10 + $1,131.560 billion PV of terminal value + $149.630 billion excess assets = $1,846.457 billion, or **$698.89 per share**. The unfloored and floored values are identical.

### O2 — Capacity Glut

FoA remains viable, but infrastructure utilization and monetization lag depreciation, cloud, energy, and financing costs.

| P | End | FoA revenue | RL revenue | FoA OI | RL OI | EBIT | SBC embedded | Interest | Tax expense | Cash tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 285.2 | 2.5 | 116.9 | -16.0 | 100.9 | 33.1 | 7.5 | 16.8 | 14.0 | 76.6 |
| 2 | 2028-11-24 | 313.7 | 2.5 | 122.4 | -18.0 | 104.4 | 36.4 | 9.9 | 17.3 | 14.8 | 77.1 |
| 3 | 2029-11-24 | 335.7 | 2.4 | 120.8 | -20.0 | 100.8 | 37.9 | 12.2 | 16.5 | 14.5 | 72.1 |
| 4 | 2030-11-24 | 352.5 | 2.2 | 119.8 | -18.0 | 101.8 | 39.0 | 14.2 | 16.6 | 14.9 | 71.0 |
| 5 | 2031-11-24 | 363.0 | 2.2 | 119.8 | -15.0 | 104.8 | 39.5 | 15.8 | 17.2 | 15.7 | 71.8 |
| 6 | 2032-11-24 | 370.3 | 2.3 | 122.2 | -12.0 | 110.2 | 39.1 | 16.8 | 18.4 | 17.1 | 75.1 |
| 7 | 2033-11-24 | 381.4 | 2.4 | 129.7 | -9.0 | 120.7 | 39.1 | 17.2 | 20.7 | 19.7 | 82.8 |
| 8 | 2034-11-24 | 396.7 | 2.4 | 134.9 | -6.0 | 128.9 | 39.9 | 17.3 | 22.7 | 21.9 | 88.9 |
| 9 | 2035-11-24 | 412.5 | 2.5 | 144.4 | -3.0 | 141.4 | 41.5 | 17.2 | 25.7 | 25.2 | 98.5 |
| 10 | 2036-11-24 | 427.0 | 2.6 | 149.4 | -1.0 | 148.4 | 43.0 | 17.0 | 27.6 | 27.6 | 103.8 |

| P | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner CF | PV owner CF | Operating assets | Operating liabilities | Debt | Common capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 33.7 | 172.6 | 1.1 | 5.8 | 145.7 | 37.8 | -31.3 | -28.7 | 547.7 | 124.6 | 158.2 | 264.9 | 0.000 |
| 2 | 46.9 | 183.4 | 0.2 | 6.3 | 143.1 | 37.1 | -28.8 | -24.1 | 698.3 | 131.6 | 195.3 | 371.4 | 0.000 |
| 3 | 59.0 | 175.8 | 0.9 | 6.8 | 124.5 | 32.3 | -20.1 | -15.4 | 827.9 | 136.1 | 227.6 | 464.1 | 0.000 |
| 4 | 68.8 | 156.1 | 2.2 | 6.4 | 95.8 | 24.9 | 0.0 | 0.0 | 926.3 | 138.1 | 252.5 | 535.7 | 0.000 |
| 5 | 75.6 | 127.9 | 2.3 | 5.8 | 60.4 | 15.7 | 27.1 | 17.3 | 987.7 | 138.5 | 268.1 | 581.1 | 0.000 |
| 6 | 79.4 | 104.3 | -1.2 | 5.2 | 28.9 | 7.5 | 53.6 | 31.4 | 1,020.2 | 141.5 | 275.6 | 603.1 | 0.000 |
| 7 | 81.0 | 84.4 | -1.1 | 4.6 | 6.9 | 1.8 | 77.6 | 41.6 | 1,031.7 | 145.4 | 277.4 | 608.9 | 0.000 |
| 8 | 80.9 | 71.8 | -1.4 | 4.4 | -6.0 | -1.6 | 93.3 | 45.7 | 1,031.6 | 150.6 | 275.9 | 605.1 | 0.000 |
| 9 | 79.8 | 62.3 | -1.1 | 4.2 | -14.5 | -3.8 | 109.2 | 49.0 | 1,022.9 | 155.7 | 272.1 | 595.1 | 0.000 |
| 10 | 78.2 | 55.8 | -0.6 | 4.3 | -18.6 | -4.8 | 117.6 | 48.2 | 1,009.2 | 159.9 | 267.3 | 582.0 | 0.000 |

Period 11: NOPAT $121.375 billion; net investment $32.678 billion; net income $108.177 billion; borrowing $8.475 billion; owner cash flow $83.973 billion. Terminal value is $1,442.843 billion.

Value = $165.169 billion + $591.865 billion + $149.630 billion = $906.664 billion, or **$343.17 per share**, unfloored and floored.

### O3 — Regulated Utility

Binding data, youth-safety, targeting, measurement, and product-design remedies reduce monetization and raise recurring compliance costs.

| P | End | FoA revenue | RL revenue | FoA OI | RL OI | EBIT | SBC embedded | Interest | Tax expense | Cash tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 273.8 | 2.4 | 95.8 | -15.0 | 80.8 | 30.4 | 7.8 | 16.1 | 14.6 | 56.9 |
| 2 | 2028-11-24 | 284.7 | 2.1 | 91.1 | -12.0 | 79.1 | 30.1 | 9.8 | 15.2 | 13.9 | 54.1 |
| 3 | 2029-11-24 | 290.4 | 1.9 | 87.1 | -9.0 | 78.1 | 29.2 | 11.2 | 14.6 | 13.5 | 52.4 |
| 4 | 2030-11-24 | 293.3 | 1.8 | 82.1 | -6.0 | 76.1 | 28.6 | 12.1 | 13.9 | 13.0 | 50.2 |
| 5 | 2031-11-24 | 299.2 | 1.8 | 83.8 | -4.0 | 79.8 | 28.6 | 12.5 | 14.5 | 13.7 | 52.7 |
| 6 | 2032-11-24 | 308.2 | 1.9 | 89.4 | -2.0 | 87.4 | 28.8 | 12.8 | 16.0 | 15.3 | 58.6 |
| 7 | 2033-11-24 | 319.0 | 1.9 | 95.7 | -1.0 | 94.7 | 29.2 | 12.9 | 17.5 | 16.9 | 64.4 |
| 8 | 2034-11-24 | 331.7 | 2.0 | 99.5 | 0.0 | 99.5 | 30.0 | 12.9 | 18.4 | 18.0 | 68.3 |
| 9 | 2035-11-24 | 344.3 | 2.1 | 103.3 | 0.0 | 103.3 | 31.2 | 12.8 | 19.1 | 18.9 | 71.4 |
| 10 | 2036-11-24 | 356.4 | 2.1 | 106.9 | 0.0 | 106.9 | 32.3 | 12.7 | 19.8 | 19.8 | 74.4 |

| P | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner CF | PV owner CF | Operating assets | Operating liabilities | Debt | Common capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 31.9 | 132.6 | 11.1 | 6.9 | 118.6 | 30.8 | -30.9 | -28.3 | 507.7 | 111.7 | 151.2 | 244.8 | 0.000 |
| 2 | 40.1 | 109.0 | 4.4 | 7.2 | 80.5 | 20.9 | -5.5 | -4.6 | 587.0 | 109.9 | 172.1 | 305.0 | 0.000 |
| 3 | 45.6 | 87.7 | 4.7 | 6.4 | 53.3 | 13.8 | 12.9 | 9.9 | 637.6 | 106.6 | 185.9 | 345.0 | 0.000 |
| 4 | 48.8 | 70.8 | -0.9 | 5.9 | 27.0 | 7.0 | 30.2 | 21.1 | 666.8 | 108.3 | 192.9 | 365.6 | 0.000 |
| 5 | 50.5 | 60.2 | -0.9 | 5.4 | 14.2 | 3.7 | 42.2 | 27.0 | 684.1 | 110.7 | 196.6 | 376.8 | 0.000 |
| 6 | 51.2 | 52.7 | -0.9 | 5.0 | 5.5 | 1.4 | 54.5 | 31.9 | 693.4 | 113.9 | 198.0 | 381.5 | 0.000 |
| 7 | 51.3 | 48.1 | -0.9 | 4.5 | 0.4 | 0.1 | 64.0 | 34.3 | 698.1 | 117.5 | 198.2 | 382.4 | 0.000 |
| 8 | 51.0 | 43.4 | -0.8 | 4.0 | -4.4 | -1.1 | 71.5 | 35.1 | 698.4 | 121.5 | 197.0 | 379.9 | 0.000 |
| 9 | 50.4 | 41.6 | -0.6 | 3.8 | -5.6 | -1.5 | 75.5 | 33.9 | 697.2 | 125.3 | 195.6 | 376.4 | 0.000 |
| 10 | 49.7 | 39.4 | -0.4 | 3.6 | -7.0 | -1.8 | 79.6 | 32.7 | 694.3 | 128.7 | 193.7 | 371.9 | 0.000 |

Period 11: NOPAT $87.422 billion; net investment $25.498 billion; net income $77.473 billion; borrowing $6.613 billion; owner cash flow $58.588 billion. Terminal value is $1,006.661 billion.

Value = $192.985 billion + $412.940 billion + $149.630 billion = $755.555 billion, or **$285.98 per share**, unfloored and floored.

### O4 — Platform Displacement

Users, creators, and advertisers migrate to competing AI, video, creator, and commerce interfaces. The graph and advertising-feedback moats fail.

| P | End | FoA revenue | RL revenue | FoA OI | RL OI | EBIT | SBC embedded | Interest | Tax expense | Cash tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 248.7 | 2.2 | 79.6 | -16.0 | 63.6 | 28.9 | 9.0 | 9.3 | 6.5 | 45.3 |
| 2 | 2028-11-24 | 228.8 | 1.7 | 61.8 | -16.0 | 45.8 | 26.5 | 11.2 | 6.0 | 4.5 | 28.6 |
| 3 | 2029-11-24 | 212.8 | 1.4 | 46.8 | -14.0 | 32.8 | 24.0 | 12.5 | 3.6 | 2.8 | 16.6 |
| 4 | 2030-11-24 | 202.1 | 1.2 | 36.4 | -10.0 | 26.4 | 22.4 | 13.3 | 2.4 | 2.0 | 10.7 |
| 5 | 2031-11-24 | 198.1 | 1.1 | 33.7 | -7.0 | 26.7 | 21.5 | 13.7 | 2.4 | 2.1 | 10.5 |
| 6 | 2032-11-24 | 198.1 | 1.0 | 35.7 | -4.0 | 31.7 | 20.9 | 13.8 | 3.4 | 3.0 | 14.4 |
| 7 | 2033-11-24 | 202.1 | 1.0 | 38.4 | -2.0 | 36.4 | 20.7 | 13.8 | 4.4 | 4.1 | 18.2 |
| 8 | 2034-11-24 | 208.1 | 1.0 | 41.6 | -1.0 | 40.6 | 20.9 | 13.6 | 5.4 | 5.1 | 21.6 |
| 9 | 2035-11-24 | 215.4 | 1.1 | 43.1 | 0.0 | 43.1 | 21.6 | 13.4 | 6.1 | 5.9 | 23.6 |
| 10 | 2036-11-24 | 222.9 | 1.1 | 44.6 | 0.0 | 44.6 | 22.4 | 13.2 | 6.6 | 6.6 | 24.8 |

| P | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner CF | PV owner CF | Operating assets | Operating liabilities | Debt | Common capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 31.6 | 125.4 | 9.1 | 7.5 | 110.4 | 28.6 | -36.5 | -33.4 | 495.2 | 107.3 | 149.1 | 238.7 | 0.000 |
| 2 | 39.1 | 99.1 | 2.9 | 6.9 | 69.9 | 18.1 | -23.2 | -19.4 | 557.6 | 99.3 | 167.2 | 291.0 | 0.000 |
| 3 | 43.6 | 75.0 | 3.5 | 5.4 | 40.3 | 10.4 | -13.2 | -10.1 | 590.7 | 91.7 | 177.7 | 321.4 | 0.000 |
| 4 | 45.8 | 56.9 | 3.8 | 4.5 | 19.4 | 5.0 | -3.7 | -2.6 | 604.2 | 85.2 | 182.7 | 336.4 | 0.000 |
| 5 | 46.4 | 45.8 | 3.6 | 4.0 | 7.0 | 1.8 | 5.4 | 3.4 | 607.2 | 80.5 | 184.5 | 342.2 | 0.000 |
| 6 | 46.3 | 39.8 | -0.4 | 3.6 | -3.2 | -0.8 | 16.8 | 9.8 | 604.9 | 80.9 | 183.7 | 340.4 | 0.000 |
| 7 | 45.6 | 34.5 | -0.5 | 3.2 | -8.3 | -2.1 | 24.3 | 13.0 | 598.7 | 82.3 | 181.5 | 334.9 | 0.000 |
| 8 | 44.6 | 31.4 | -0.4 | 2.9 | -10.7 | -2.8 | 29.5 | 14.5 | 590.6 | 84.3 | 178.7 | 327.6 | 0.000 |
| 9 | 43.4 | 28.1 | -0.3 | 2.6 | -13.0 | -3.4 | 33.2 | 14.9 | 580.5 | 86.4 | 175.4 | 318.7 | 0.000 |
| 10 | 42.0 | 24.6 | -0.2 | 2.2 | -15.3 | -4.0 | 36.2 | 14.8 | 568.0 | 88.5 | 171.4 | 308.1 | 0.000 |

Period 11: NOPAT $36.458 billion; net investment $13.691 billion; net income $26.303 billion; borrowing $3.551 billion; owner cash flow $16.163 billion. With no terminal moat, `R = r = 9.32%`. Terminal value is $277.708 billion.

Value = $5.011 billion + $113.918 billion + $149.630 billion = $268.560 billion, or **$101.65 per share**, unfloored and floored.

### O5 — Capital Reset

Project cancellations, impairments, layoffs, and RL retrenchment sharply reduce investment. Core FoA survives, but lenders provide no incremental forecast-period borrowing.

| P | End | FoA revenue | RL revenue | FoA OI | RL OI | EBIT | SBC embedded | Interest | Tax expense | Cash tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 264.7 | 1.9 | 66.2 | -8.0 | 58.2 | 29.3 | 9.6 | 7.8 | 4.9 | 40.8 |
| 2 | 2028-11-24 | 251.4 | 1.1 | 88.0 | -3.0 | 85.0 | 25.3 | 9.6 | 12.5 | 8.5 | 62.9 |
| 3 | 2029-11-24 | 251.4 | 0.8 | 90.5 | -1.0 | 89.5 | 22.7 | 9.6 | 13.7 | 9.9 | 66.2 |
| 4 | 2030-11-24 | 259.0 | 0.6 | 90.6 | 0.0 | 90.6 | 22.1 | 9.6 | 14.3 | 11.1 | 66.7 |
| 5 | 2031-11-24 | 269.3 | 0.6 | 91.6 | 0.0 | 91.6 | 22.1 | 9.6 | 14.9 | 12.2 | 67.0 |
| 6 | 2032-11-24 | 280.1 | 0.6 | 92.4 | 0.0 | 92.4 | 22.5 | 9.6 | 15.5 | 13.3 | 67.3 |
| 7 | 2033-11-24 | 291.3 | 0.7 | 93.2 | 0.0 | 93.2 | 23.4 | 9.6 | 16.2 | 14.5 | 67.4 |
| 8 | 2034-11-24 | 303.0 | 0.7 | 96.9 | 0.0 | 96.9 | 24.3 | 9.6 | 17.4 | 16.2 | 69.9 |
| 9 | 2035-11-24 | 314.5 | 0.7 | 100.6 | 0.0 | 100.6 | 25.2 | 9.6 | 18.6 | 18.0 | 72.4 |
| 10 | 2036-11-24 | 325.5 | 0.7 | 104.2 | 0.0 | 104.2 | 26.1 | 9.6 | 19.8 | 19.8 | 74.7 |

| P | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner CF | PV owner CF | Operating assets | Operating liabilities | Debt | Common capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29.0 | 66.6 | 2.2 | 4.0 | 43.9 | 0.0 | -3.2 | -2.9 | 439.4 | 118.1 | 120.5 | 200.9 | 0.000 |
| 2 | 31.2 | 37.9 | 0.5 | 3.0 | 10.3 | 0.0 | 52.6 | 44.0 | 446.2 | 114.0 | 120.5 | 211.7 | 0.000 |
| 3 | 31.6 | 30.3 | 0.3 | 2.5 | 1.5 | 0.0 | 64.7 | 49.5 | 447.9 | 113.7 | 120.5 | 213.8 | 0.000 |
| 4 | 31.5 | 28.6 | 0.5 | 2.6 | 0.1 | 0.0 | 66.5 | 46.6 | 450.0 | 115.1 | 120.5 | 214.5 | 0.000 |
| 5 | 31.2 | 27.0 | 1.7 | 2.7 | 0.2 | 0.0 | 66.8 | 42.8 | 451.7 | 115.9 | 120.5 | 215.3 | 0.000 |
| 6 | 31.0 | 28.1 | -2.6 | 2.8 | -2.8 | 0.0 | 70.0 | 41.0 | 454.9 | 121.3 | 120.5 | 213.1 | 0.000 |
| 7 | 30.9 | 29.2 | -2.1 | 2.9 | -0.9 | 0.0 | 68.4 | 36.6 | 459.5 | 126.2 | 120.5 | 212.8 | 0.000 |
| 8 | 31.0 | 30.4 | -1.6 | 3.0 | 0.8 | 0.0 | 69.1 | 33.9 | 465.6 | 130.8 | 120.5 | 214.3 | 0.000 |
| 9 | 31.1 | 31.5 | -1.1 | 3.2 | 2.5 | 0.0 | 69.9 | 31.3 | 472.8 | 134.8 | 120.5 | 217.5 | 0.000 |
| 10 | 31.3 | 32.6 | -0.4 | 3.3 | 4.1 | 0.0 | 70.5 | 28.9 | 480.8 | 138.0 | 120.5 | 222.4 | 0.000 |

Period 11: NOPAT $85.162 billion; net investment $24.839 billion; net income $77.550 billion; terminal-normalized borrowing $6.442 billion; owner cash flow $59.152 billion. Terminal value is $1,016.365 billion.

Value = $351.876 billion + $416.921 billion + $149.630 billion = $918.427 billion, or **$347.63 per share**, unfloored and floored.

### O6 — Funding Failure

O6 is valued as an immediate restructuring/liquidation recovery rather than a going concern.

| Recovery item | Amount | Basis |
|---|---:|---|
| Liquid assets after estimated Oct.–Nov. use | 105.753 | S/D: September liquidity plus completed preferred/USD/euro financings, less $16.0 billion estimated use |
| Non-marketable investments | 16.312 | J: 50% of $32.624 billion carrying value |
| PPE recovery | 84.240 | J: 30% of $280.8 billion valuation-date estimated carrying value |
| Receivables and other recoveries | 34.000 | J |
| Graph, software, and IP sale value | 50.000 | J; not a going-concern terminal value |
| Gross recovery assets | **290.305** | D |
| Debt and finance-lease claims | (120.453) | D |
| Mandatory preferred liquidation claim | (14.375) | S/D |
| Operating, legal, lease, and tax claims | (125.000) | J |
| Infrastructure rejection/termination claims | (350.000) | J |
| Process costs | (15.000) | J |
| Common equity recovery, unfloored | **(334.523)** | D |
| Per share, unfloored | **$(126.62)** | D |
| Per share, floored | **$0.00** | D |

The principal limitation is that Meta does not publish contract-by-contract rejection values or forced-sale values. Even large changes to the assumed asset recoveries do not reach the senior claims in this middle case.

## Material assumptions

### Exact outcome inputs

Growth sequences show the FY2027 growth used in the period-1 bridge first, followed by period 2–10 growth. Margin and cost sequences are periods 1–10.

| ID | Segment growth inputs | Profitability inputs | Tax and financing |
|---|---|---|---|
| O1 | FoA: 17%, 15%, 13%, 11%, 9%, 7%, 6%, 5%, 4.5%, 4%. RL: 20%, 25%, 20%, 15%, 10%, 8%, 6%, 5%, 4%, 3.5%. | FoA margin: 44%, 45%, 46%, 46%, 45%, 44%, 43%, 42.5%, 42%, 41.5%. RL OI: -15, -10, -6, -3, -1, 0, 1, 2, 3, 4. | Effective tax 18%→21%; cash tax 16%→21%; debt rate 5.25%; `R=15%`; normal L borrowing. |
| O2 | FoA: 12%, 10%, 7%, 5%, 3%, 2%, 3%, 4%, 4%, 3.5%. RL: 5%, 0%, -5%, -5%, 0%, 2%, 3%, 3%, 3.5%, 3.5%. | FoA margin: 41%, 39%, 36%, 34%, 33%, 33%, 34%, 34%, 35%, 35%. RL OI: -16, -18, -20, -18, -15, -12, -9, -6, -3, -1. | Effective tax 18%→21%; cash tax 15%→21%; debt rate 6.25%; `R=13%`; normal L borrowing. |
| O3 | FoA: 7%, 4%, 2%, 1%, 2%, 3%, 3.5%, 4%, 3.8%, 3.5%. RL: 0%, -10%, -10%, -5%, 0%, 2%, 3%, 3%, 3.5%, 3.5%. | FoA margin: 35%, 32%, 30%, 28%, 28%, 29%, 30%, 30%, 30%, 30%. RL OI: -15, -12, -9, -6, -4, -2, -1, 0, 0, 0. | Effective tax 22%→21%; cash tax 20%→21%; debt rate 6.50%; `R=12%`; normal L borrowing. |
| O4 | FoA: -4%, -8%, -7%, -5%, -2%, 0%, 2%, 3%, 3.5%, 3.5%. RL: -10%, -20%, -20%, -15%, -10%, -5%, 0%, 2%, 3%, 3.5%. | FoA margin: 32%, 27%, 22%, 18%, 17%, 18%, 19%, 20%, 20%, 20%. RL OI: -16, -16, -14, -10, -7, -4, -2, -1, 0, 0. | Effective tax 17%→21%; cash tax 12%→21%; debt rate 7.50%; `R=r`; normal L borrowing. |
| O5 | FoA: 3%, -5%, 0%, 3%, 4%, 4%, 4%, 4%, 3.8%, 3.5%. RL: -25%, -40%, -30%, -20%, 0%, 2%, 3%, 3%, 3.5%, 3.5%. | FoA margin: 25%, 35%, 36%, 35%, 34%, 33%, 32%, 32%, 32%, 32%. RL OI: -8, -3, -1, then zero. | Effective tax 16%→21%; cash tax 10%→21%; debt rate 8.00%; `R=12%`; no period 1–10 incremental borrowing. |

These are J translations of the weigh-stage outcomes. They are anchored by Q3’s 3% DAP growth, 10% impression growth, 14% price growth, normalized 35.4% consolidated operating margin, management’s “strong” 2027 revenue language, aggressive investment plans, and approximately $15 billion 2027 RL-loss indication. Meta does not disclose AI-specific revenue, utilization, or incremental return, so the separation among outcomes remains judgment rather than a company forecast.

| ID | Capex/revenue | SBC/revenue | Other reinvestment/revenue | Core NWC/revenue | Opening legal-accrual cash payments |
|---|---|---|---|---|---|
| O1 | 57%, 50%, 42%, 34%, 27%, 22%, 18%, 15%, 13%, 12% | 11%→8% | 2.5%, 2.5%, 2.5%, 2%, 1.8%, 1.5%, 1.3%, 1.2%, 1.1%, 1% | -5% fading to -4% | 4, 4, 4, 4, 3.881 |
| O2 | 60%, 58%, 52%, 44%, 35%, 28%, 22%, 18%, 15%, 13% | 11.5%→10% | 2%, 2%, 2%, 1.8%, 1.6%, 1.4%, 1.2%, 1.1%, 1%, 1% | -4.5% fading to -4% | 4, 4, 4, 4, 3.881 |
| O3 | 48%, 38%, 30%, 24%, 20%, 17%, 15%, 13%, 12%, 11% | 11%→9% | 2.5%, 2.5%, 2.2%, 2%, 1.8%, 1.6%, 1.4%, 1.2%, 1.1%, 1% | -3% throughout | 8, 6, 5.881 |
| O4 | 50%, 43%, 35%, 28%, 23%, 20%, 17%, 15%, 13%, 11% | 11.5%→10% | 3%, 3%, 2.5%, 2.2%, 2%, 1.8%, 1.6%, 1.4%, 1.2%, 1% | -2% throughout | 4, 4, 4, 4, 3.881 |
| O5 | 25%, 15%, 12%, 11%, then 10% | 11%→8% | 1.5%, 1.2%, then 1% | -4% throughout | 3, 4, 4, 4, 4.881 |

### Common assumptions and mechanics

| Assumption | Value and calculation | Outcomes | Evidence/classification |
|---|---|---|---|
| Discount rate | `4.91% + 4.41% = 9.32%`, without rounding either component before addition. | All | Treasury and Damodaran S; sum D. |
| Terminal growth | `g=3.5%`. Period-10 segment growth is 3.5%–4.0%, within 0.5 percentage point of g. | O1–O5 | J. Conservative relative to the September 2026 FOMC medians of 2.0% longer-run real GDP growth and 2.0% longer-run PCE inflation. |
| Fully diluted shares | `2.573 + 0.046 + 0.023 = 2.642 billion`: Q3 diluted shares plus fully exercised forward shares plus maximum preferred conversion (`287.5m × 0.08`). | All | S/D. This corrects research’s earlier 20-million preferred estimate; the over-allotment was exercised in full. |
| Class C dividend | Per-share results are on the pre-dividend Class A equivalent. The pending one-for-one Class C dividend is economically a two-for-one split and does not alter aggregate value. | All | S/D. |
| Excess assets | `82.449 liquid + 32.624 non-marketable investments + 14.369 preferred proceeds + 14.900 USD-note proceeds + 8.960×1.12 euro-note proceeds − 16.000 estimated Oct.–Nov. cash use − 15.000 minimum cash + 28.700/1.0932 forward proceeds = 149.630`. | O1–O5 | Balance-sheet and financing amounts S/D; $16.0 billion cash use and $15.0 billion minimum cash J. |
| Forward proceeds | $28.7 billion expected no later than November 19, 2027, discounted one period to $26.253 billion. The proceeds are paired with all 46 million forward shares in the denominator. | O1–O5 | S/D. Omitting the proceeds while counting the shares would be internally inconsistent. Actual proceeds remain subject to contract adjustments. |
| Minimum operating cash | $15.0 billion, roughly one month of normalized FY2026 operating expense. Restricted cash is excluded. | O1–O5 | J; Meta disclosed $12.826 billion restricted cash, including $10.8 billion securing infrastructure agreements. |
| Post-balance-sheet cash use | $16.0 billion from October 1 through November 24. It approximates 55/92 of Q4 owner-cash use implied by the Q4 revenue/expense and FY2026 capex midpoints. | O1–O5 | J. No post-quarter balance sheet exists, so current cash cannot be established exactly. |
| Debt share | `L=(83.669 notes + 11.704 finance-lease proxy)/(95.373 + 272.386 equity)=25.9336%`. | O1–O5 | S/D/J. The finance-lease liability is not separately disclosed, so its ROU asset is used as a proxy. |
| Opening forecast debt | `83.669 + 15.000 + 9.000×1.12 + 11.704 = 120.453`. | O1–O5 | S/D/J. New notes use face amounts; existing notes use carrying value. |
| Debt mechanics | Interest is charged on opening debt at the outcome rate. Existing maturities are refinanced. Except O5, each period borrows `L × net investment`; negative investment repays debt but cannot create negative debt. | O1–O5 | Stage formula plus J refinancing rates. Recent note coupons range from 4.30% to 7.50%. |
| Owner funding | Negative owner cash flow is an owner contribution discounted at r. No additional shares are issued beyond the already contracted instruments included in the share count. | O1–O5 | Required model convention. |
| D&A | PPE depreciation = `9% × opening PPE + 4.5% × current capex`; other-asset amortization = 2% of opening other operating assets. | O1–O5 | J anchored by $18.49 billion nine-month 2026 PPE depreciation on rapidly expanding PPE. |
| Opening PPE | $280.8 billion, approximately September PPE of $253.222 billion plus prorated remaining-Q4 capex less prorated depreciation through November 24. | O1–O5 | S/D/J. |
| Working capital | Core NWC is the outcome percentage of revenue. WC investment also includes payment of the $19.881 billion opening legal liability and the difference between cash and book tax. | O1–O5 | S/D/J. Legal accrual is $11.577 billion current plus $8.304 billion non-current. |
| Taxes | Book tax uses the outcome effective-rate fade; cash tax uses the separate cash-rate fade. Both reach the 21% statutory rate. Losses create NOLs with no benefit recognized until used. | O1–O5 | Meta’s normalized Q3 and Q4 guide are 17% and 15%–17%; the U.S. statutory rate is 21%. No modeled going concern generates a usable NOL. |
| Other reinvestment | Cash acquisitions, acquired intangibles, and capitalized or strategic operating investment at the stated revenue ratios. It is deducted from owner cash flow and added to other operating assets. | O1–O5 | J anchored by Meta’s acquisition/intangible and strategic-investment history. |
| SBC | Included in segment operating expenses at the stated ratios and never added to owner cash flow. Share count remains constant. | O1–O5 | Required convention. Q3 2026 SBC was $7.363 billion and nine-month SBC was $20.25 billion. |
| Operating balance sheet | Minimum cash grows at g; current operating assets are 14.18% of revenue; core liabilities are the amount needed to produce modeled NWC; operating-lease assets and liabilities are each 11% of revenue; PPE and other assets roll forward; common capital is the balancing residual. | O1–O5 | D/J anchored to the September 2026 balance sheet. Every annual balance check is zero. |
| Liability classification | Operating leases, legal accruals, tax liabilities, payables, cloud/energy commitments, and uncommenced service contracts are operating. Notes and finance leases are financing. Preferred is treated as converted common because its maximum shares are already in the denominator. No material pension is disclosed. | O1–O5 | S/J. |
| Excess-asset income | Zero in forecast income. Interest and investment returns associated with excess cash and securities are removed because their principal is added separately. | O1–O5 | Required convention. |
| Historical ROIC | Normalized NOPAT `92.450×(1−18%)=75.809`; prior invested capital $183.311 billion; latest $267.686 billion; average $225.499 billion; ROIC `75.809/225.499=33.62%`. | Terminal benchmark | D. Excess cash/investments are removed from invested capital. |
| Return on new capital | O1 15%, O2 13%, O3/O5 12%, O4 9.32%. | O1–O5 | J. Moat outcomes use returns well below Meta’s 33.62% normalized historical ROIC; O4 has no continuing moat and therefore uses r. |
| Terminal tax/reinvestment | Period-11 tax is 21%. `Net investment=(g/R)×NOPAT`; `OCF=NI−net investment+L×net investment`; `TV=OCF/(r−g)`. | O1–O5 | Required formulas. |
| Ratio sensitivity | Period 3 is the last pre-fade year. The test holds period-3 operating margin, capex/revenue, D&A/revenue, and core NWC/revenue through period 10 and into terminal margin. Revenue and other-reinvestment paths remain unchanged. | O1–O5 | D/J definition. |
| Rate sensitivity | Only r changes by ±100 bp. Moat-outcome R remains its independently benchmarked return; O4’s R changes with r because it has no moat. | O1–O5 | D. |
| No-borrowing sensitivity | New borrowing is zero in periods 1–11; existing debt remains and is refinanced. | O1–O5 | D. |

### Source register

All sources were retrieved 2026-11-24.

- **T1 — Primary:** U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 24, 2026 row; 10-year column 4.91%.
- **D1 — Required academic dataset:** Aswath Damodaran, [Equity Risk Premiums update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), homepage “Equity Risk Premiums” line; November 1, 2026 trailing-12-month adjusted-payout ERP 4.41%.
- **M1 — Primary:** Meta Platforms, Inc., [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm): balance sheet pp. 6–7; income statement p. 7; cash flow and restricted-cash reconciliation pp. 9–10; PPE Note 6 p. 19; liabilities Note 8 p. 20; debt Note 9 pp. 20–21; commitments Note 10 pp. 21–28; segment Note 13 pp. 31–32; MD&A pp. 43–50.
- **M2 — Primary:** Meta Platforms, Inc., [“Meta Reports Third Quarter 2026 Results,” October 21, 2026](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/default.aspx): financial highlights; legal-charge reconciliation; operational metrics; CFO Outlook Commentary, including Q4 revenue, expenses, capex, tax, 2027 investment, revenue, and RL-loss discussion.
- **M3 — Primary:** Meta Platforms, Inc., [preferred and common offering pricing term sheet](https://www.sec.gov/Archives/edgar/data/1326801/000119312526432549/d382225dfwp.htm), pp. 3–9: 40–46 million forward shares, $622.91875 initial forward price, preferred offering size, maximum 0.08 conversion shares per depositary share, 6.50% dividend, and proceeds.
- **M4 — Primary:** Meta Platforms, Inc., [common forward-sale prospectus supplement](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436410/d94886d424b5.htm), Offering and Use of Proceeds, pp. S-3–S-4: no initial issuer cash and $24.9/$28.7 billion expected settlement proceeds by November 19, 2027.
- **M5 — Primary:** Meta Platforms, Inc., [November 5, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm), Item 8.01: $15 billion USD note issuance and full exercise of the six-million-share forward option; and [USD-note prospectus](https://www.sec.gov/Archives/edgar/data/1326801/000119312526448015/d135326d424b5.htm), Use of Proceeds pp. S-8–S-9: $14.9 billion net proceeds.
- **M6 — Primary:** Meta Platforms, Inc., [euro-note prospectus](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm), Recent Developments and Use of Proceeds pp. S-2 and S-13–S-14: full preferred over-allotment, $1.869 billion incremental preferred proceeds, €8.96 billion euro-note net proceeds, and €1=$1.12 capitalization translation; and [November 12, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1326801/000119312526458525/d177728d8k.htm), Item 8.01.
- **P1 — Primary comparable:** Alphabet Inc., [Q3 2026 results Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000080/googexhibit991q32026.htm), pp. 1–2 and Supplemental Information: consolidated revenue $127.577 billion, operating income $40.576 billion, Google Services revenue $96.302 billion, and segment operating income $39.157 billion.
- **G1 — Primary macro benchmark:** Federal Reserve, [Summary of Economic Projections, September 16, 2026](https://www.federalreserve.gov/monetarypolicy/files/fomcprojtabl20260916.pdf), Table 1 p. 2: 2.0% longer-run real GDP growth and 2.0% longer-run PCE inflation medians.
- **G2 — Primary tax authority:** Internal Revenue Service, [IRM 21.7.4.4.4.7, “Tax Computation (Corporations)”](https://www.irs.gov/irm/part21/irm_21-007-004r), paragraph 1: 21% corporate tax rate.
- **M7 — Primary historical benchmark:** Meta Platforms, Inc., [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000132680124000038/meta-12312023x10karsfinal.htm), MD&A pp. 59–60: 2022 consolidated operating margin 25%, 2023 margin 35%, and restructuring history.

### Limitations and evidence disagreements

- No valuation-date balance sheet exists. Completed financings are known, but October–November operating cash use is not; the $16.0 billion estimate is therefore material.
- Fully diluted shares are not a single reported current figure. The model uses maximum contractual dilution. It excludes 55 million Q3 anti-dilutive awards because including them would require a stock-price assumption, which the stage forbids.
- The forward-sale proceeds have not yet been received and will be adjusted for funding rates and dividends. The model pairs their discounted expected maximum proceeds with maximum forward dilution.
- Non-marketable investments are included at carrying value. Their realizable value could differ materially.
- The finance-lease debt proxy uses the $11.704 billion finance-lease ROU asset because Meta does not separately disclose the corresponding liability.
- Management calls AI investment productive but does not disclose AI revenue, capacity utilization, incremental ROIC, inference unit economics, or product-level returns. Consequently, the main scenario inputs remain judgments.
- The operating balance sheet is deliberately aggregated. It balances, but it is not a forecast of each GAAP line or jurisdictional tax account.
- The terminal-value share remains material: approximately 61% of O1 equity value, 65% of O2, 55% of O3, 42% of O4, and 45% of O5 before excess assets. The rate and persistence sensitivities should therefore be read alongside the base values.
- The pending Class C stock dividend may change the quoted share count and price mechanically after the valuation date; aggregate equity value and pre-dividend-equivalent per-share value are unchanged.

The probability-weighted model value before refutation is **$428.83 per pre-Class-C-dividend-equivalent share**.

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 41.7% | Alphabet Q3 2026 Google Services 40.66% | Structural social graph plus outcome-dependent advertising feedback, cross-app distribution, and infrastructure know-how | 15.00% | Meta normalized historical ROIC 33.62%; R is deliberately less than half |
| O2 | 34.6% | Alphabet consolidated 31.80%; above Meta’s 2022 25% trough | Structural social graph; partial advertising feedback; infrastructure scale explicitly fails | 13.00% | Meta normalized historical ROIC 33.62%, heavily discounted for capital inefficiency |
| O3 | 29.8% | Alphabet consolidated 31.80% | Structural social graph only; targeting and cross-app barriers eroded | 12.00% | Meta normalized historical ROIC 33.62%, discounted for binding remedies |
| O4 | 19.9% | J: below Meta’s 2022 25% trough to reflect persistent displacement | None | 9.32% | None; required `R=r` |
| O5 | 31.9% | Alphabet consolidated 31.80%; Meta 2023 consolidated 35% | Structural social graph survives; other barriers impaired | 12.00% | Meta normalized historical ROIC 33.62%, discounted for disruption and retrenchment |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $851.77 | $591.10 | $646.39 | $583.92 |
| O2 | $421.96 | $287.95 | $307.08 | $153.79 |
| O3 | $342.18 | $246.28 | $261.54 | $201.02 |
| O4 | $112.95 | $92.68 | $88.95 | $30.90 |
| O5 | $405.81 | $306.15 | $330.44 | $375.88 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Reinforcement | 0.35 | $698.89 |
| O2 | Capacity Glut | 0.30 | $343.17 |
| O3 | Regulated Utility | 0.20 | $285.98 |
| O4 | Platform Displacement | 0.10 | $101.65 |
| O5 | Capital Reset | 0.04 | $347.63 |
| O6 | Funding Failure | 0.01 | $0.00 |