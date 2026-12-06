# Duolingo, Inc. — model stage

**Constants —** `r = 9.32% = 4.91%` nominal 10-year Treasury par yield on November 24, 2026 + `4.41%` Damodaran implied U.S. equity-risk premium on November 1, 2026, trailing-12-month adjusted payout; valuation date `2026-11-24`; diluted shares `50.229 million` Class A equivalents; excess assets `$1,475.267 million`; funded-debt share `L = 0`; units are USD millions except per-share figures. [U.S. Treasury daily par-yield table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), table header and November 24 row; [Damodaran ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026”; both retrieved November 24, 2026.

Notation:

- **S** — sourced.
- **D** — derived by the model.
- **J** — modeling judgment.
- Negative working-capital investment is a cash source.
- Forecast net income excludes interest income on excess cash. There is no funded-debt interest or preferred claim, so forecast net income is net income to common.
- Duolingo has one reportable segment. Product-revenue lines below are the filing’s disaggregated revenue categories, not separate operating segments.
- SBC remains inside cost of revenue and operating expenses and is never added back to owner cash flow.
- The complete decimal calculation is reproduced in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261125T035124Z-dac1/workings/03-model-dcf.ps1).

## O1 — Learning Platform, probability 0.30

This outcome values a broader education platform in which Duolingo’s distribution, habit, data, and shared product infrastructure transfer beyond language learning. Period-10 growth is 4.6%, within 1.1 percentage points of `g`; operating margin reaches 28.0%.

### Revenue and income schedule

| P | Period end | Subscription | Advertising | DET | IAP + other | Revenue | Growth | Gross margin | Operating margin | Operating income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 1,253.0 | 106.8 | 44.8 | 43.0 | 1,447.6 | 18.6% | 72.5% | 14.5% | 209.9 | 50.4 | 159.5 |
| 2 | 2028-11-24 | 1,491.1 | 130.3 | 48.4 | 52.8 | 1,722.6 | 19.0% | 73.0% | 16.3% | 280.8 | 67.4 | 213.4 |
| 3 | 2029-11-24 | 1,759.5 | 156.4 | 52.2 | 63.6 | 2,031.6 | 17.9% | 73.5% | 18.1% | 367.7 | 88.3 | 279.5 |
| 4 | 2030-11-24 | 2,041.0 | 184.5 | 55.9 | 75.4 | 2,356.8 | 16.0% | 74.0% | 19.9% | 469.0 | 112.6 | 356.4 |
| 5 | 2031-11-24 | 2,326.8 | 214.0 | 59.2 | 87.5 | 2,687.5 | 14.0% | 74.5% | 21.7% | 583.2 | 140.0 | 443.2 |
| 6 | 2032-11-24 | 2,606.0 | 244.0 | 62.5 | 99.1 | 3,011.5 | 12.1% | 74.8% | 23.3% | 701.7 | 168.4 | 533.3 |
| 7 | 2033-11-24 | 2,866.6 | 273.3 | 65.6 | 109.4 | 3,314.9 | 10.1% | 75.0% | 24.7% | 818.8 | 196.5 | 622.3 |
| 8 | 2034-11-24 | 3,095.9 | 300.6 | 68.6 | 118.9 | 3,584.0 | 8.1% | 75.0% | 26.4% | 946.2 | 227.1 | 719.1 |
| 9 | 2035-11-24 | 3,281.7 | 324.6 | 71.3 | 127.0 | 3,804.6 | 6.2% | 75.0% | 27.5% | 1,046.3 | 251.1 | 795.2 |
| 10 | 2036-11-24 | 3,429.3 | 344.1 | 73.8 | 133.2 | 3,980.5 | 4.6% | 75.0% | 28.0% | 1,114.5 | 267.5 | 847.0 |

P1 uses 37/92 of Q4 2026 guidance and 328/365 of the FY2027 outcome forecast. Its 18.6% growth exceeds Q4 guidance of 14% because O1 assumes that broader-subject conversion and advertising/virtual-goods monetization begin contributing during 2027. The 14.5% GAAP operating margin remains well below guided adjusted EBITDA because SBC remains an expense.

### Owner-cash-flow schedule

| P | SBC, memo only | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 202.7 | 21.0 | 34.7 | (35.9) | 21.7 | — | 159.9 | 0.9147 | 146.3 |
| 2 | 232.5 | 25.0 | 40.5 | (60.1) | 25.8 | — | 232.2 | 0.8368 | 194.3 |
| 3 | 264.1 | 30.5 | 46.7 | (65.6) | 28.4 | — | 300.3 | 0.7654 | 229.9 |
| 4 | 294.6 | 35.4 | 53.0 | (66.3) | 33.0 | — | 372.0 | 0.7002 | 260.5 |
| 5 | 322.5 | 41.7 | 59.1 | (64.3) | 34.9 | — | 455.1 | 0.6405 | 291.5 |
| 6 | 346.3 | 46.7 | 64.7 | (59.5) | 39.1 | — | 535.5 | 0.5859 | 313.7 |
| 7 | 364.6 | 53.0 | 69.6 | (51.7) | 39.8 | — | 617.6 | 0.5359 | 331.0 |
| 8 | 376.3 | 57.3 | 73.5 | (41.3) | 43.0 | — | 701.2 | 0.4902 | 343.8 |
| 9 | 380.5 | 60.9 | 76.1 | (28.4) | 41.9 | — | 766.5 | 0.4484 | 343.7 |
| 10 | 398.0 | 63.7 | 79.6 | (17.0) | 39.8 | — | 808.4 | 0.4102 | 331.6 |

Working capital supplies cash because annual subscription bookings precede revenue recognition. The benefit diminishes as growth fades and the modeled deferred-revenue ratio declines.

### Operating balance sheet

| P | Operating cash | Receivables | Deferred costs + prepaids | PP&E | Intangibles + goodwill | ROU + other assets | Operating assets | Deferred revenue | AP + accrued | Lease liability | Operating liabilities | Operating IC/equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29.0 | 173.7 | 159.2 | 84.1 | 74.8 | 94.1 | 614.9 | 593.5 | 101.3 | 101.3 | 796.2 | (181.3) | 0.000 |
| 2 | 34.5 | 206.7 | 189.5 | 115.8 | 84.4 | 112.0 | 742.8 | 697.6 | 120.6 | 120.6 | 938.8 | (196.0) | 0.000 |
| 3 | 40.6 | 243.8 | 223.5 | 151.9 | 93.0 | 132.1 | 884.9 | 812.7 | 142.2 | 142.2 | 1,097.1 | (212.2) | 0.000 |
| 4 | 47.1 | 282.8 | 259.3 | 192.5 | 103.1 | 153.2 | 1,038.0 | 930.9 | 165.0 | 165.0 | 1,260.9 | (222.9) | 0.000 |
| 5 | 53.7 | 322.5 | 295.6 | 237.1 | 110.9 | 174.7 | 1,194.6 | 1,048.1 | 188.1 | 188.1 | 1,424.4 | (229.8) | 0.000 |
| 6 | 60.2 | 361.4 | 331.3 | 285.5 | 119.7 | 195.7 | 1,353.8 | 1,159.4 | 210.8 | 210.8 | 1,581.0 | (227.2) | 0.000 |
| 7 | 66.3 | 397.8 | 364.6 | 336.5 | 125.0 | 215.5 | 1,505.8 | 1,259.7 | 232.0 | 232.0 | 1,723.7 | (218.0) | 0.000 |
| 8 | 71.7 | 430.1 | 394.2 | 389.9 | 130.8 | 233.0 | 1,649.7 | 1,344.0 | 250.9 | 250.9 | 1,845.7 | (196.1) | 0.000 |
| 9 | 76.1 | 456.5 | 418.5 | 444.7 | 133.0 | 247.3 | 1,776.2 | 1,407.7 | 266.3 | 266.3 | 1,940.3 | (164.1) | 0.000 |
| 10 | 79.6 | 477.7 | 437.9 | 502.1 | 131.5 | 258.7 | 1,887.4 | 1,452.9 | 278.6 | 278.6 | 2,010.1 | (122.8) | 0.000 |

Negative operating invested capital reflects subscription prepayments and expensed product development rather than financing debt.

### Terminal value and outcome value

| Item | Value |
|---|---:|
| Period-11 revenue | 4,119.8 |
| Period-11 operating margin | 28.0% |
| Period-11 NOPAT | 876.7 |
| Return on new capital `R` | 20.00% |
| Period-11 reinvestment/NOPAT | 17.5% |
| Period-11 net investment | 153.4 |
| Period-11 owner cash flow | 723.3 |
| Terminal value | 12,427.3 |
| Present value of terminal value | 5,097.8 |
| Present value, periods 1–10 | 2,786.2 |
| Operating value | 7,884.0 |
| Excess assets | 1,475.3 |
| Unfloored equity value | 9,359.3 |
| Unfloored/floored value per share | **$186.33 / $186.33** |

The equity floor does not bind. Terminal value supplies 64.7% of operating value, making durable margin and moat assumptions material.

## O2 — Language Incumbent, probability 0.50

This outcome keeps Duolingo’s economic boundary mainly in language learning. New subjects support engagement but do not create a second material profit pool. Period-10 growth is 4.4%; operating margin reaches 24.5%.

### Revenue and income schedule

| P | Period end | Subscription | Advertising | DET | IAP + other | Revenue | Growth | Gross margin | Operating margin | Operating income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 1,196.0 | 99.0 | 43.3 | 36.9 | 1,375.2 | 12.6% | 72.3% | 13.3% | 182.9 | 43.9 | 139.0 |
| 2 | 2028-11-24 | 1,363.4 | 110.9 | 45.0 | 39.7 | 1,559.0 | 13.4% | 72.6% | 14.6% | 227.6 | 54.6 | 173.0 |
| 3 | 2029-11-24 | 1,540.7 | 123.1 | 46.8 | 42.3 | 1,752.9 | 12.4% | 72.9% | 15.9% | 278.7 | 66.9 | 211.8 |
| 4 | 2030-11-24 | 1,725.6 | 135.4 | 48.7 | 44.8 | 1,954.4 | 11.5% | 73.2% | 17.2% | 336.2 | 80.7 | 255.5 |
| 5 | 2031-11-24 | 1,915.4 | 147.6 | 50.6 | 47.0 | 2,160.6 | 10.5% | 73.5% | 18.5% | 399.7 | 95.9 | 303.8 |
| 6 | 2032-11-24 | 2,106.9 | 159.4 | 52.6 | 48.9 | 2,367.8 | 9.6% | 73.8% | 19.8% | 468.8 | 112.5 | 356.3 |
| 7 | 2033-11-24 | 2,296.5 | 170.6 | 54.7 | 50.8 | 2,572.7 | 8.7% | 74.0% | 21.2% | 545.4 | 130.9 | 414.5 |
| 8 | 2034-11-24 | 2,468.8 | 180.8 | 56.9 | 52.9 | 2,759.4 | 7.3% | 74.0% | 22.4% | 618.1 | 148.3 | 469.8 |
| 9 | 2035-11-24 | 2,616.9 | 189.9 | 59.1 | 54.9 | 2,920.7 | 5.8% | 74.0% | 23.5% | 686.4 | 164.7 | 521.6 |
| 10 | 2036-11-24 | 2,734.6 | 197.5 | 61.2 | 56.8 | 3,050.1 | 4.4% | 74.0% | 24.5% | 747.3 | 179.3 | 567.9 |

P1 growth is slightly below management’s Q4 revenue guidance because the outcome assumes Max’s discontinuation and slower paid-subscriber growth constrain monetization after the guided quarter. Gross margin begins above the guided Q4 72.0% as inference costs stabilize, while the model retains substantial R&D expense.

### Owner-cash-flow schedule

| P | SBC, memo only | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 192.5 | 19.9 | 31.6 | (17.8) | 16.5 | — | 128.6 | 0.9147 | 117.6 |
| 2 | 210.5 | 22.6 | 35.1 | (42.8) | 18.7 | — | 184.6 | 0.8368 | 154.5 |
| 3 | 227.9 | 26.3 | 38.6 | (44.6) | 19.3 | — | 224.9 | 0.7654 | 172.1 |
| 4 | 244.3 | 29.3 | 42.0 | (45.7) | 21.5 | — | 267.0 | 0.7002 | 186.9 |
| 5 | 259.3 | 33.5 | 45.4 | (46.0) | 21.6 | — | 316.3 | 0.6405 | 202.6 |
| 6 | 272.3 | 36.7 | 48.5 | (45.4) | 23.7 | — | 366.2 | 0.5859 | 214.6 |
| 7 | 283.0 | 41.2 | 51.5 | (44.0) | 23.2 | — | 425.1 | 0.5359 | 227.8 |
| 8 | 289.7 | 44.2 | 53.8 | (38.9) | 24.8 | — | 474.2 | 0.4902 | 232.5 |
| 9 | 292.1 | 46.7 | 55.5 | (32.2) | 23.4 | — | 521.7 | 0.4484 | 234.0 |
| 10 | 289.8 | 48.8 | 56.4 | (24.2) | 24.4 | — | 560.1 | 0.4102 | 229.7 |

### Operating balance sheet

| P | Operating cash | Receivables | Deferred costs + prepaids | PP&E | Intangibles + goodwill | ROU + other assets | Operating assets | Deferred revenue | AP + accrued | Lease liability | Operating liabilities | Operating IC/equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27.5 | 165.0 | 151.3 | 81.3 | 70.3 | 89.4 | 584.8 | 563.8 | 96.3 | 96.3 | 756.3 | (171.6) | 0.000 |
| 2 | 31.2 | 187.1 | 171.5 | 108.5 | 74.3 | 101.3 | 673.9 | 636.1 | 109.1 | 109.1 | 854.3 | (180.5) | 0.000 |
| 3 | 35.1 | 210.3 | 192.8 | 137.9 | 76.5 | 113.9 | 766.5 | 711.7 | 122.7 | 122.7 | 957.1 | (190.6) | 0.000 |
| 4 | 39.1 | 234.5 | 215.0 | 169.6 | 78.9 | 127.0 | 864.2 | 789.6 | 136.8 | 136.8 | 1,063.2 | (199.0) | 0.000 |
| 5 | 43.2 | 259.3 | 237.7 | 203.3 | 78.8 | 140.4 | 962.6 | 868.6 | 151.2 | 151.2 | 1,171.0 | (208.4) | 0.000 |
| 6 | 47.4 | 284.1 | 260.5 | 239.0 | 78.6 | 153.9 | 1,063.4 | 947.1 | 165.7 | 165.7 | 1,278.6 | (215.2) | 0.000 |
| 7 | 51.5 | 308.7 | 283.0 | 276.0 | 75.0 | 167.2 | 1,161.4 | 1,023.9 | 180.1 | 180.1 | 1,384.1 | (222.7) | 0.000 |
| 8 | 55.2 | 331.1 | 303.5 | 314.4 | 71.1 | 179.4 | 1,254.7 | 1,092.7 | 193.2 | 193.2 | 1,479.0 | (224.3) | 0.000 |
| 9 | 58.4 | 350.5 | 321.3 | 353.5 | 64.1 | 189.8 | 1,337.6 | 1,150.8 | 204.5 | 204.5 | 1,559.7 | (222.0) | 0.000 |
| 10 | 61.0 | 366.0 | 335.5 | 392.9 | 56.8 | 198.3 | 1,410.4 | 1,195.6 | 213.5 | 213.5 | 1,622.6 | (212.2) | 0.000 |

### Terminal value and outcome value

| Item | Value |
|---|---:|
| Period-11 revenue | 3,156.8 |
| Period-11 operating margin | 24.5% |
| Period-11 NOPAT | 587.8 |
| Return on new capital `R` | 15.00% |
| Period-11 reinvestment/NOPAT | 23.3% |
| Period-11 net investment | 137.2 |
| Period-11 owner cash flow | 450.6 |
| Terminal value | 7,743.1 |
| Present value of terminal value | 3,176.3 |
| Present value, periods 1–10 | 1,972.2 |
| Operating value | 5,148.5 |
| Excess assets | 1,475.3 |
| Unfloored equity value | 6,623.8 |
| Unfloored/floored value per share | **$131.87 / $131.87** |

The equity floor does not bind. Terminal value is 61.7% of operating value.

## O3 — AI Unbundling, probability 0.20

This is a going-concern moat-failure outcome. General AI pressures conversion and pricing, while product and marketing costs cannot initially fall as fast as revenue. The existing liquid balance funds the adjustment. Revenue contracts during periods 3–6 before stabilizing; period-10 growth equals `g`.

### Revenue and income schedule

| P | Period end | Subscription | Advertising | DET | IAP + other | Revenue | Growth | Gross margin | Operating margin | Operating income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 1,129.4 | 91.3 | 41.8 | 33.2 | 1,295.7 | 6.1% | 71.5% | 10.0% | 129.6 | 31.1 | 98.5 |
| 2 | 2028-11-24 | 1,174.6 | 93.1 | 41.8 | 31.8 | 1,341.3 | 3.5% | 70.0% | 6.5% | 87.2 | 20.9 | 66.3 |
| 3 | 2029-11-24 | 1,174.6 | 90.3 | 40.9 | 29.4 | 1,335.3 | (0.4%) | 68.0% | 3.0% | 40.1 | 9.6 | 30.4 |
| 4 | 2030-11-24 | 1,127.6 | 84.0 | 39.7 | 26.7 | 1,278.1 | (4.3%) | 66.0% | 0.0% | — | — | — |
| 5 | 2031-11-24 | 1,093.8 | 79.8 | 38.9 | 25.7 | 1,238.1 | (3.1%) | 65.0% | (0.5%) | (6.2) | — | (6.2) |
| 6 | 2032-11-24 | 1,082.9 | 78.2 | 38.9 | 25.7 | 1,225.7 | (1.0%) | 65.0% | 1.0% | 12.3 | 2.9 | 9.3 |
| 7 | 2033-11-24 | 1,093.7 | 78.2 | 39.3 | 26.0 | 1,237.2 | 0.9% | 65.5% | 3.5% | 43.3 | 10.4 | 32.9 |
| 8 | 2034-11-24 | 1,121.0 | 79.7 | 40.1 | 26.6 | 1,267.5 | 2.4% | 66.0% | 6.0% | 76.0 | 18.3 | 57.8 |
| 9 | 2035-11-24 | 1,156.9 | 82.1 | 41.3 | 27.4 | 1,307.7 | 3.2% | 66.5% | 8.5% | 111.2 | 26.7 | 84.5 |
| 10 | 2036-11-24 | 1,197.4 | 85.0 | 42.7 | 28.3 | 1,353.5 | 3.5% | 67.0% | 12.0% | 162.4 | 39.0 | 123.4 |

P1 materially undershoots current guidance because this outcome assumes deterioration begins after the guided quarter. Gross margin falls as richer AI functionality becomes necessary but cannot command a premium, and sales and marketing rises before restructuring catches up.

### Owner-cash-flow schedule

| P | SBC, memo only | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 181.4 | 18.8 | 28.5 | 15.1 | 10.4 | — | 63.3 | 0.9147 | 57.9 |
| 2 | 174.4 | 20.1 | 26.8 | 15.9 | 9.4 | — | 34.3 | 0.8368 | 28.7 |
| 3 | 160.2 | 20.7 | 24.0 | 41.4 | 8.0 | — | (22.3) | 0.7654 | (17.1) |
| 4 | 140.6 | 20.4 | 20.4 | 49.2 | 6.4 | — | (55.6) | 0.7002 | (38.9) |
| 5 | 123.8 | 20.4 | 17.3 | 31.1 | 5.0 | — | (39.2) | 0.6405 | (25.1) |
| 6 | 110.3 | 20.2 | 15.9 | 14.0 | 4.9 | — | (5.3) | 0.5859 | (3.1) |
| 7 | 99.0 | 19.8 | 16.1 | (1.5) | 4.9 | — | 33.2 | 0.5359 | 17.8 |
| 8 | 95.1 | 20.3 | 17.7 | (10.3) | 5.1 | — | 65.5 | 0.4902 | 32.1 |
| 9 | 91.5 | 20.3 | 19.6 | (12.0) | 6.5 | — | 90.6 | 0.4484 | 40.6 |
| 10 | 94.7 | 20.3 | 20.3 | (13.2) | 6.8 | — | 129.8 | 0.4102 | 53.3 |

The major near-term cash drain is the unwind of negative working capital as growth and annual prepayments weaken. Owners fund the period 3–6 shortfalls at `r` without share issuance, as required.

### Operating balance sheet

| P | Operating cash | Receivables | Deferred costs + prepaids | PP&E | Intangibles + goodwill | ROU + other assets | Operating assets | Deferred revenue | AP + accrued | Lease liability | Operating liabilities | Operating IC/equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25.9 | 155.5 | 142.5 | 78.6 | 64.9 | 84.2 | 551.6 | 518.3 | 90.7 | 90.7 | 699.7 | (148.0) | 0.000 |
| 2 | 26.8 | 161.0 | 147.5 | 98.4 | 61.2 | 87.2 | 582.1 | 509.7 | 93.9 | 93.9 | 697.5 | (115.4) | 0.000 |
| 3 | 26.7 | 160.2 | 146.9 | 115.2 | 55.8 | 86.8 | 591.6 | 467.3 | 93.5 | 93.5 | 654.3 | (62.7) | 0.000 |
| 4 | 25.6 | 153.4 | 140.6 | 128.5 | 48.9 | 83.1 | 579.9 | 409.0 | 89.5 | 89.5 | 587.9 | (8.0) | 0.000 |
| 5 | 24.8 | 148.6 | 136.2 | 138.7 | 40.5 | 80.5 | 569.2 | 371.4 | 86.7 | 86.7 | 544.8 | 24.4 | 0.000 |
| 6 | 24.5 | 147.1 | 134.8 | 147.5 | 32.3 | 79.7 | 565.9 | 355.4 | 85.8 | 85.8 | 527.0 | 38.9 | 0.000 |
| 7 | 24.7 | 148.5 | 136.1 | 156.7 | 24.4 | 80.4 | 570.8 | 358.8 | 86.6 | 86.6 | 532.0 | 38.8 | 0.000 |
| 8 | 25.3 | 152.1 | 139.4 | 167.3 | 16.3 | 82.4 | 582.8 | 373.9 | 88.7 | 88.7 | 551.3 | 31.5 | 0.000 |
| 9 | 26.2 | 156.9 | 143.8 | 179.8 | 9.6 | 85.0 | 601.4 | 392.3 | 91.5 | 91.5 | 575.4 | 26.0 | 0.000 |
| 10 | 27.1 | 162.4 | 148.9 | 193.0 | 3.2 | 88.0 | 622.6 | 412.8 | 94.7 | 94.7 | 602.3 | 20.3 | 0.000 |

### Terminal value and outcome value

| Item | Value |
|---|---:|
| Period-11 revenue | 1,400.9 |
| Period-11 operating margin | 12.0% |
| Period-11 NOPAT | 127.8 |
| Return on new capital `R` | 9.32% |
| Period-11 reinvestment/NOPAT | 37.6% |
| Period-11 net investment | 48.0 |
| Period-11 owner cash flow | 79.8 |
| Terminal value | 1,370.8 |
| Present value of terminal value | 562.3 |
| Present value, periods 1–10 | 146.2 |
| Operating value | 708.5 |
| Excess assets | 1,475.3 |
| Unfloored equity value | 2,183.8 |
| Unfloored/floored value per share | **$43.48 / $43.48** |

The floor again does not bind. Excess assets comprise 67.6% of equity value; this outcome’s operating business is worth only $14.11 per share. Terminal value is 79.4% of operating value, reflecting the limited explicit-period cash generation.

## Material assumptions

| Assumption | Value | Outcomes | Evidence and classification |
|---|---|---|---|
| P1 timing | 37/92 of Q4 2026 plus 328/365 of FY2027 | All | D from the November 24 valuation date. Prevents treating FY2026 guidance as a full forward year. |
| FY2026 revenue | 1,221.000 | All | S, management guidance. Nine-month actual plus model Q4 allocation reconciles exactly. [S4] |
| Q4 product allocation | Subscription 279.000; advertising 24.000; DET 10.500; IAP 6.200; other 1.872; total 321.572 | All | J constrained by nine-month reported product revenue, the rounded $322 million Q4 guide, Q3 product trends, and management’s statement that advertising and IAP strengthened exiting Q3. [S3], [S4] |
| O1 revenue drivers | FY2027 product growth: subscription 20%, advertising 25%, DET 8%, IAP 30%, other 10%; period-10 total growth 4.6% | O1 | J implementing the weigh-stage cross-subject platform cause. Current subscription growth and Chess/virtual-goods evidence support upside; no subject revenue is disclosed. |
| O2 revenue drivers | FY2027 product growth: subscription 14%, advertising 15%, DET 4%, IAP 8%, other 5%; period-10 total growth 4.4% | O2 | J. Core subscription growth persists, but paid subscribers currently lag DAUs and new subjects are not separately monetized. |
| O3 revenue drivers | FY2027 product growth: subscription 7%, advertising 5%, DET 0%, IAP (5%), other 0%; total growth falls to (4.3%) in P4 and returns to 3.5% by P10 | O3 | J implementing the weigh-stage AI-substitution cause. Current retention is contrary evidence and is why the path stabilizes rather than liquidates. |
| Gross margin | O1 72.5%→75.0%; O2 72.3%→74.0%; O3 71.5%→65.0% trough→67.0% | Outcome-specific | J anchored to Q3 2026 gross margin of 72.9%, nine-month margin of 72.8%, and Q4 guidance of 72.0%. Management attributed improvement to lower feature-based AI cost but expected broader AI rollout to pressure Q4. [S3], [S4] |
| R&D/revenue | O1 30.0%→26.0%; O2 30.5%→27.0%; O3 31.5%, peaking 34.0%, then 29.0% | Outcome-specific | J anchored to TTM R&D of 30.66% of revenue. O1/O2 retain high product investment; O3 requires defensive feature matching before restructuring. [S3], [S5] |
| Sales and marketing/revenue | O1 12.0%→10.0%; O2 12.5%→10.5%; O3 14.0%, peaking 17.0%, then 14.0% | Outcome-specific | J. O1/O2 retain organic-distribution benefits; O3 assumes paid acquisition must replace some organic reach. Nine-month advertising expense increased to $84.4 million. [S3] |
| G&A/revenue | O1 16.0%→11.0%; O2 16.0%→12.0%; O3 16.0%→12.0% | Outcome-specific | J, starting from reported costs and allowing only gradual scale. Legal and public-company costs prevent full variable-cost behavior. |
| SBC/revenue, memo | O1 14.0%→10.0%; O2 14.0%→9.5%; O3 14.0%→7.0% | Outcome-specific | J anchored to management’s approximately 14% FY2026 guidance and $120.334 million nine-month expense. It remains within expenses and is not added back. [S3], [S4] |
| Tax rate | 24% on positive operating profit; zero benefit in loss years | All | J/normalized. Q3 and nine-month 2026 effective rates were 23.6% and 24.0%; guidance was 23%–25%; the federal statutory rate is 21%. [S3], [S4], [S8] |
| Cash-tax treatment | Same 24% normalized rate as book tax | All | Conservative J. Only $3.552 million cash taxes were paid in nine months, while net deferred-tax assets were $203.605 million. The model neither forecasts that timing benefit nor adds the deferred-tax asset separately, avoiding double counting but likely understating near-term cash flow. [S3] |
| D&A/revenue | Approximately 1.45%–1.60% | All | J anchored to TTM D&A of 1.40% of revenue. |
| PP&E capex/revenue | O1 2.40%→2.00%; O2 2.30%→1.85%; O3 2.20%→1.50% | Outcome-specific | J anchored to TTM PP&E capex of 2.43%; O3 cuts expansion capex as growth weakens. |
| Other reinvestment/revenue | O1 1.50%→1.00%; O2 1.20%→0.80%; O3 0.80%→0.50% | Outcome-specific | J. Includes capitalized software, purchased intangibles, and cash acquisitions. TTM capitalized software/intangibles plus acquisitions were $16.543 million, 1.40% of revenue. |
| Noncash working capital/revenue | O1 (25.0%)→(20.5%); O2 (25.0%)→(23.2%); O3 (24.0%)→(13.0%) trough and (14.5%) terminal year | Outcome-specific | J anchored to September noncash working capital of approximately negative $320.017 million and $513.567 million deferred revenue. O3 assumes subscription prepayments unwind. [S3] |
| Operating balance-sheet ratios | Operating cash 2%; AR 12%; deferred costs/prepaids 11%; AP/accrued 7%; ROU assets 6%; lease liabilities 7%; other operating assets 0.5% of revenue | All | J anchored to September 2026 balance-sheet relationships. Deferred revenue is the balancing component needed to produce each outcome’s NWC ratio. PP&E and intangibles are rolled from capex, other reinvestment, and D&A rather than held at fixed ratios. [S3] |
| Lease classification | Operating | All | J consistent with Duolingo’s operating-lease presentation and operating expense recognition. ROU assets and liabilities stay in the operating balance sheet; lease liabilities are not funded debt. September noncurrent lease liability was $84.216 million. [S3] |
| Pension classification | None modeled | All | No defined-benefit pension asset or liability was identified in the reviewed filings. |
| Funded debt and borrowing | Debt 0; `L = 0`; net borrowing 0 every period | All | S/D. The latest balance sheet contains operating liabilities but no funded borrowing. Negative/near-zero accounting invested capital makes conventional ROIC awkward, but zero debt still produces zero financing share. [S3] |
| Share count | 50.229 million, fixed | All | D from 47.178260 million November 3 basic Class A equivalents plus 3.051 million Q3 incremental diluted shares. The filing reported 46.879 million Q3 basic and 49.930 million diluted weighted-average shares. Founder awards with unmet conditions are excluded. [S3] |
| Cash at valuation date | 1,499.687 | All | D/J: September cash and marketable investments of 1,484.021 plus 20.966 estimated cash generated through November 24, less $5.300 million of disclosed post-quarter repurchases. No undisclosed October 31–November 24 repurchase or acquisition is assumed. [S3], [S4] |
| Minimum operating cash | 2% of FY2026 revenue = 24.420 | All | J. This is a common but explicitly imperfect rule of thumb. Damodaran notes both its wide use and lack of a clear original basis. [S9] |
| Excess assets | 1,499.687 less 24.420 = 1,475.267 | All | D. Restricted cash of $2.735 million is excluded. No material trapped-cash disclosure was identified. Cash income is removed from forecast earnings before the assets are added. |
| Terminal growth `g` | 3.50% | All | J. It is below `r`, inside CBO’s 2.7%–5.1% two-thirds interval for 2036 nominal-GDP growth, and consistent with CBO’s 1.8% longer-run real growth and 2.0% inflation projections. [S6] |
| Terminal `R` | O1 20%; O2 15%; O3 9.32% | Outcome-specific | J. O1/O2 retain stage-two structural moats. Damodaran’s January 2026 U.S. education-sector return on capital was 18.94% and business-and-consumer-services return was 31.06%; O2 is discounted below the education benchmark because its moat is confined to language. O3 has no company-wide moat and therefore uses `R=r`. [S7] |
| Terminal reinvestment/NOPAT | O1 17.5%; O2 23.3%; O3 37.6% | Outcome-specific | D: `g/R`. |
| Ratio-hold sensitivity | Hold P5 operating margin, capex/revenue, D&A/revenue, and NWC/revenue through P10; hold P5 margin in the terminal year | All | J definition of the requested pre-fade sensitivity. Product growth and other reinvestment remain unchanged. |

## Return-on-capital context

TTM normalized NOPAT is `$111.053 million D`, calculated as `$146.122 million` operating income × `(1 − 24%)`. September accounting operating invested capital is approximately `negative $2.424 million D`, calculated as total assets `$2,166.163 million` less cash/investments `$1,484.021 million` and operating liabilities `$684.566 million`.

Reported ROIC is therefore **not economically meaningful**: deferred subscription receipts make the accounting denominator negative/near zero, while most product development is expensed. That prevents using Duolingo’s unadjusted accounting ROIC as the terminal return benchmark.

| Measure | `r` or `R` | Period-11 NOPAT reinvested |
|---|---:|---:|
| Discount rate | 9.32% | — |
| Historical accounting ROIC | NM | — |
| O1 return on new capital | 20.00% | 17.5% |
| O2 return on new capital | 15.00% | 23.3% |
| O3 return on new capital | 9.32% | 37.6% |

## Limitations and disagreements

- The product-revenue schedules are not segment forecasts. Duolingo reports only one operating segment and does not disclose revenue, margin, or conversion for Chess, Math, Music, Super, or former Max users.
- The Q4 product allocation is judgmental because management guides only total revenue. The allocation is constrained to reconcile exactly to FY2026 guidance.
- The valuation-date cash bridge estimates 55 days of post-quarter cash generation. Only repurchases through October 30 were disclosed; later buybacks, grants, acquisitions, or working-capital movements could change excess assets.
- The fixed 50.229 million denominator follows the required research-stage diluted count. Management’s shareholder letter presented a higher 50.8 million end-Q3 estimate including 0.6 million founder awards. Whether those awards satisfy their performance conditions remains outcome-dependent.
- Holding shares constant while expensing SBC follows the stage instruction. It treats SBC as a present operating cost but does not model further issuance or repurchases.
- The operating balance sheets are valuation schedules, not predicted GAAP balance sheets. Deferred-tax assets, income-tax receivables/payables, and excess investments are excluded from operating invested capital.
- The tax model is deliberately conservative about Duolingo’s existing deferred-tax assets and low current cash taxes. Their realization pattern is unavailable.
- Terminal value contributes 61.7%–79.4% of operating value. Period-10 margin durability and `R` therefore matter more than small near-term changes.
- Current litigation is not separately deducted because the filing supplies no reasonably estimable class-action loss beyond ordinary modeled G&A. A quantified uninsured claim would require an explicit deduction.
- No stock price, analyst target, analyst estimate, or reverse DCF was used.

## Sources

- **S1 — U.S. Department of the Treasury,** [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). Exact location: table header identifying the 10-year column and November 24, 2026 row showing 4.91%. Retrieved November 24, 2026.
- **S2 — Aswath Damodaran / NYU Stern,** [“Damodaran On-line Home Page — Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). Exact location: “Implied ERP on November 1, 2026 = 4.41% (Trailing 12 month, with adjusted payout).” Retrieved November 24, 2026.
- **S3 — SEC / Duolingo, Inc.,** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm), filed November 4, 2026. Exact locations: cover p.1; balance sheet p.5; statements of operations and cash flows pp.6–11; segment and revenue notes pp.13–15; taxes p.19; SBC, repurchases, EPS and subsequent events pp.20–23; MD&A pp.23–36. Retrieved November 24, 2026.
- **S4 — SEC / Duolingo, Inc.,** [Q3 2026 shareholder letter, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm), furnished November 3, 2026. Exact locations: pp.9–10, cash, repurchases, Q4/FY2026 guidance, tax rate, SBC, and gross-margin outlook; dilutive-securities table following guidance. Retrieved November 24, 2026. This is furnished management material, not audited financial-statement guidance.
- **S5 — SEC / Duolingo, Inc.,** [Form 10-K for the year ended December 31, 2025](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), filed February 27, 2026. Exact locations: MD&A pp.58–75; financial statements pp.83–87; Notes 1 and 4–13 pp.88–110. Retrieved November 24, 2026.
- **S6 — Congressional Budget Office,** [“The Budget and Economic Outlook: 2026 to 2036”](https://www.cbo.gov/publication/62105), February 2026. Exact locations: “Gross Domestic Product,” Figure 2-1; “Overall Inflation and Core Inflation,” Figure 2-6; “Quantifying the Uncertainty of CBO’s Projections,” Figure 2-8. Retrieved November 24, 2026.
- **S7 — Aswath Damodaran / NYU Stern,** [“Margin/ROIC by Sector (US)”](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html), data as of January 2026. Exact locations: Education row, 18.94% return on capital; Business & Consumer Services row, 31.06%. Retrieved November 24, 2026.
- **S8 — Internal Revenue Service,** [Publication 542, “Corporations”](https://www.irs.gov/publications/p542), “Figuring Tax—Tax Rates,” stating taxable income is multiplied by 21%. Retrieved November 24, 2026.
- **S9 — Aswath Damodaran / NYU Stern,** [“Dealing with Cash, Cross Holdings and Other Non-Operating Assets: Approaches and Implications”](https://pages.stern.nyu.edu/~adamodar/pdfiles/papers/cashvaluation.pdf). Exact locations: pp.11–13, operating-versus-excess cash and the 2%-of-revenue rule’s limitations; pp.13–14, separate valuation of operating assets and cash. Retrieved November 24, 2026.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 28.0% | 75.0% gross margin less R&D 26.0%, sales and marketing 10.0%, and G&A 11.0%; shared infrastructure and organic distribution offset broader feature costs | Structural brand/organic distribution and user-scale/shared-platform moats extend across subjects; data and habit resolve positively | 20.00% | Damodaran U.S. Education ROC 18.94%; Business & Consumer Services 31.06% |
| O2 | 24.5% | 74.0% gross margin less R&D 27.0%, sales and marketing 10.5%, and G&A 12.0%; AI costs normalize but language investment remains high | Structural brand and scale within language; data/habit remain outcome-dependent; no broader education-platform moat | 15.00% | Below the 18.94% U.S. Education benchmark to reflect the narrower moat |
| O3 | 12.0% | 67.0% gross margin less R&D 29.0%, sales and marketing 14.0%, and G&A 12.0%; competition absorbs much of AI cost deflation | None company-wide | 9.32% | None; `R=r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $222.42 | $160.92 | $186.33 | $158.61 |
| O2 | $154.58 | $115.82 | $131.87 | $112.67 |
| O3 | $46.23 | $41.33 | $43.48 | $28.58 |

The no-borrowing sensitivities equal base because `L=0`. In O3, `R` moves with the sensitivity discount rate because the outcome has no moat; O1 and O2 retain their fixed moat-supported `R`.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Learning Platform | 0.30 | $186.33 |
| O2 | Language Incumbent | 0.50 | $131.87 |
| O3 | AI Unbundling | 0.20 | $43.48 |
| **Probability-weighted** |  | **1.00** | **$130.53** |