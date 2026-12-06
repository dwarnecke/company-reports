# DUOL model — valuation date November 24, 2026

**Constants — USD millions except per share:** `r = 9.33% = 4.92%` nominal 10-year Treasury par yield dated November 23, 2026 + `4.41%` Damodaran implied U.S. ERP dated November 1, 2026, added as decimals without rounding; valuation date `2026-11-24`; diluted shares `50.8m`; excess assets `$1,262.962m`; debt share `L = 0.00%`. Sources: U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 23 row/10-year column, retrieved November 24, 2026 ([source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)); Aswath Damodaran, *Equity Risk Premiums*, November 1 adjusted-payout TTM estimate, retrieved November 24, 2026 ([source](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)); Duolingo, Q3 2026 shareholder letter pp. 9–11, retrieved November 24, 2026 ([source](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm)).

All schedules below are derived. Displayed amounts are rounded to one decimal, but the model uses decimal inputs at full precision. P1 ends one year after the valuation date. Common discount factors, built by repeated decimal multiplication, are:

| Period | End date | Discount factor |
|---|---|---:|
| P1 | 2027-11-24 | 0.9147 |
| P2 | 2028-11-24 | 0.8366 |
| P3 | 2029-11-24 | 0.7652 |
| P4 | 2030-11-24 | 0.6999 |
| P5 | 2031-11-24 | 0.6402 |
| P6 | 2032-11-24 | 0.5855 |
| P7 | 2033-11-24 | 0.5356 |
| P8 | 2034-11-24 | 0.4899 |
| P9 | 2035-11-24 | 0.4481 |
| P10 | 2036-11-24 | 0.4098 |

“Cash-tax NI” is normalized net income using modeled cash tax and is the net-income input to owner cash flow. Book NI uses the modeled accounting tax provision. Interest income is zero because the investments producing it are valued separately as excess assets. SBC remains inside operating expenses and is never added back. Positive working-capital investment is a cash use; negative is a cash source.

## E1 — Education Platform, probability 0.25

This outcome assumes the existing engagement, experimentation and brand barriers transfer to additional subjects. P1 uses the unmodified residual Q4 guidance and the E1 FY2027 path.

### Revenue schedule

| P | Subscription | Advertising | DET | IAP | Other | Total revenue | Growth |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,236.9 | 96.9 | 42.9 | 36.1 | 6.6 | 1,419.4 | 20.1% |
| 2 | 1,447.2 | 111.5 | 45.4 | 43.3 | 7.2 | 1,654.7 | 16.6% |
| 3 | 1,678.8 | 127.1 | 48.2 | 51.1 | 7.9 | 1,913.0 | 15.6% |
| 4 | 1,913.8 | 142.3 | 50.6 | 58.8 | 8.5 | 2,174.0 | 13.6% |
| 5 | 2,143.5 | 156.5 | 53.1 | 65.9 | 9.1 | 2,428.1 | 11.7% |
| 6 | 2,357.8 | 169.1 | 55.2 | 72.5 | 9.6 | 2,664.2 | 9.7% |
| 7 | 2,546.4 | 180.9 | 57.4 | 78.3 | 10.1 | 2,873.1 | 7.8% |
| 8 | 2,712.0 | 191.7 | 59.7 | 83.0 | 10.6 | 3,057.0 | 6.4% |
| 9 | 2,847.5 | 201.3 | 62.1 | 87.1 | 11.0 | 3,209.1 | 5.0% |
| 10 | 2,961.5 | 209.4 | 64.6 | 90.6 | 11.4 | 3,337.5 | 4.0% |

P1 growth is against the TTM baseline for orientation; subsequent growth is sequential.

### Income and owner-cash-flow schedule

| P | Gross margin | R&D / rev. | S&M / rev. | G&A / rev. | EBIT | SBC included | Book NI | Cash-tax NI | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 72.5% | 31.0% | 13.5% | 16.0% | 170.3 | 198.7 | 129.5 | 159.3 | 21.3 | 35.5 | (63.2) | 19.9 | 188.4 | 172.3 |
| 2 | 73.0% | 30.5% | 13.3% | 15.7% | 223.4 | 220.6 | 169.5 | 208.9 | 26.5 | 40.8 | (58.0) | 22.4 | 230.1 | 192.5 |
| 3 | 73.5% | 30.0% | 13.1% | 15.3% | 288.9 | 242.3 | 218.9 | 270.1 | 32.5 | 46.6 | (62.5) | 25.1 | 293.5 | 224.6 |
| 4 | 74.0% | 29.5% | 12.9% | 15.0% | 360.9 | 260.9 | 273.1 | 337.4 | 39.1 | 52.2 | (61.5) | 27.5 | 358.3 | 250.8 |
| 5 | 74.5% | 29.0% | 12.7% | 14.6% | 441.9 | 275.2 | 333.9 | 352.8 | 46.1 | 57.5 | (58.0) | 29.7 | 369.8 | 236.7 |
| 6 | 75.0% | 28.5% | 12.5% | 14.3% | 524.8 | 284.2 | 396.0 | 396.0 | 53.3 | 62.2 | (51.7) | 31.4 | 407.4 | 238.6 |
| 7 | 75.5% | 28.0% | 12.3% | 14.0% | 609.1 | 287.3 | 458.9 | 458.9 | 60.3 | 66.1 | (43.4) | 32.6 | 463.9 | 248.5 |
| 8 | 75.8% | 27.5% | 12.2% | 13.7% | 684.8 | 285.3 | 515.1 | 515.1 | 67.3 | 69.3 | (35.8) | 33.3 | 515.5 | 252.5 |
| 9 | 76.2% | 27.0% | 12.1% | 13.3% | 763.8 | 278.1 | 573.7 | 573.7 | 73.8 | 71.7 | (26.8) | 33.5 | 569.1 | 255.0 |
| 10 | 76.5% | 26.5% | 12.0% | 13.0% | 834.4 | 267.0 | 625.8 | 625.8 | 80.1 | 73.4 | (20.1) | 33.4 | 619.2 | 253.8 |

### Operating balance sheet

| P | Operating working capital | Deferred-tax asset | Operating assets | Operating liabilities | Operating owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (383.2) | 173.8 | 969.2 | 820.4 | 148.8 | 0.0 |
| 2 | (441.2) | 134.5 | 1,036.5 | 950.9 | 85.6 | 0.0 |
| 3 | (503.8) | 83.3 | 1,101.1 | 1,093.0 | 8.2 | 0.0 |
| 4 | (565.2) | 18.9 | 1,154.9 | 1,234.8 | (80.0) | 0.0 |
| 5 | (623.2) | 0.0 | 1,252.4 | 1,371.1 | (118.6) | 0.0 |
| 6 | (674.9) | 0.0 | 1,362.8 | 1,495.5 | (132.7) | 0.0 |
| 7 | (718.3) | 0.0 | 1,463.2 | 1,603.2 | (140.0) | 0.0 |
| 8 | (754.1) | 0.0 | 1,553.1 | 1,695.6 | (142.5) | 0.0 |
| 9 | (780.9) | 0.0 | 1,629.7 | 1,769.3 | (139.6) | 0.0 |
| 10 | (801.0) | 0.0 | 1,694.5 | 1,828.9 | (134.4) | 0.0 |

Negative operating capital reflects annual subscriptions collected in advance and excludes the excess-cash portfolio; it is not negative consolidated equity.

Period-11 NOPAT is `$650.8m`. At `R = 20.0%` and `g = 4.0%`, `$130.2m`, or 20.0% of NOPAT, is reinvested, leaving `$520.6m` of owner cash flow. Terminal value is `$9,768.2m`; its PV is `$4,003.3m`. Adding `$2,325.3m` of forecast PV and `$1,263.0m` of excess assets gives unfloored and floored equity of `$7,591.6m`, or **$149.44 per share**.

## E2 — Language Leader, probability 0.50

This outcome assumes Duolingo retains its language-learning barriers but adjacent subjects do not become material. P1 uses the unmodified residual Q4 guidance.

### Revenue schedule

| P | Subscription | Advertising | DET | IAP | Other | Total revenue | Growth |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,198.8 | 90.8 | 42.1 | 32.6 | 6.3 | 1,370.8 | 15.9% |
| 2 | 1,354.7 | 98.1 | 43.0 | 35.9 | 6.6 | 1,538.3 | 12.2% |
| 3 | 1,517.3 | 106.0 | 43.8 | 39.1 | 7.0 | 1,713.1 | 11.4% |
| 4 | 1,669.0 | 113.4 | 44.9 | 42.3 | 7.3 | 1,876.8 | 9.6% |
| 5 | 1,819.2 | 120.2 | 46.0 | 45.2 | 7.6 | 2,038.2 | 8.6% |
| 6 | 1,964.7 | 126.8 | 47.4 | 47.9 | 7.9 | 2,194.7 | 7.7% |
| 7 | 2,102.3 | 133.1 | 48.8 | 50.3 | 8.1 | 2,342.7 | 6.7% |
| 8 | 2,228.4 | 139.1 | 50.3 | 52.3 | 8.4 | 2,478.6 | 5.8% |
| 9 | 2,339.8 | 144.7 | 51.8 | 54.2 | 8.7 | 2,599.2 | 4.9% |
| 10 | 2,433.4 | 149.7 | 53.4 | 55.8 | 8.9 | 2,701.3 | 3.9% |

### Income and owner-cash-flow schedule

| P | Gross margin | R&D / rev. | S&M / rev. | G&A / rev. | EBIT | SBC included | Book NI | Cash-tax NI | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 72.5% | 31.0% | 13.5% | 16.0% | 164.5 | 191.9 | 125.0 | 153.8 | 20.6 | 32.9 | (50.1) | 16.4 | 175.1 | 160.2 |
| 2 | 72.8% | 30.6% | 13.3% | 15.8% | 201.7 | 206.8 | 153.1 | 188.6 | 24.3 | 36.2 | (41.8) | 17.6 | 200.8 | 168.0 |
| 3 | 73.1% | 30.1% | 13.2% | 15.6% | 243.6 | 220.8 | 184.6 | 227.8 | 28.4 | 39.6 | (43.0) | 18.7 | 240.9 | 184.4 |
| 4 | 73.3% | 29.7% | 13.0% | 15.3% | 287.8 | 231.5 | 217.8 | 269.1 | 32.5 | 42.5 | (39.3) | 19.4 | 279.0 | 195.2 |
| 5 | 73.6% | 29.2% | 12.8% | 15.1% | 335.2 | 240.1 | 253.2 | 298.0 | 36.9 | 45.3 | (38.0) | 19.9 | 307.7 | 197.0 |
| 6 | 73.9% | 28.8% | 12.7% | 14.9% | 385.3 | 246.3 | 290.7 | 290.7 | 41.5 | 47.8 | (36.0) | 20.2 | 300.1 | 175.7 |
| 7 | 74.2% | 28.3% | 12.5% | 14.7% | 437.3 | 249.9 | 329.4 | 329.4 | 46.1 | 50.0 | (33.1) | 20.3 | 338.3 | 181.2 |
| 8 | 74.4% | 27.9% | 12.3% | 14.4% | 490.2 | 250.6 | 368.7 | 368.7 | 50.7 | 51.8 | (29.4) | 20.1 | 376.9 | 184.6 |
| 9 | 74.7% | 27.4% | 12.2% | 14.2% | 542.9 | 248.4 | 407.8 | 407.8 | 55.2 | 53.1 | (24.9) | 19.6 | 415.1 | 186.0 |
| 10 | 75.0% | 27.0% | 12.0% | 14.0% | 594.3 | 243.1 | 445.7 | 445.7 | 59.4 | 54.0 | (19.7) | 18.9 | 451.9 | 185.2 |

### Operating balance sheet

| P | Operating working capital | Deferred-tax asset | Operating assets | Operating liabilities | Operating owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (370.1) | 174.8 | 950.5 | 792.3 | 158.2 | 0.0 |
| 2 | (411.9) | 139.3 | 994.3 | 885.7 | 108.6 | 0.0 |
| 3 | (454.9) | 96.1 | 1,032.9 | 982.6 | 50.3 | 0.0 |
| 4 | (494.2) | 44.8 | 1,059.6 | 1,072.3 | (12.7) | 0.0 |
| 5 | (532.2) | 0.0 | 1,091.1 | 1,160.0 | (68.9) | 0.0 |
| 6 | (568.2) | 0.0 | 1,164.1 | 1,244.2 | (80.0) | 0.0 |
| 7 | (601.3) | 0.0 | 1,232.3 | 1,322.8 | (90.6) | 0.0 |
| 8 | (630.7) | 0.0 | 1,293.8 | 1,394.1 | (100.2) | 0.0 |
| 9 | (655.6) | 0.0 | 1,347.3 | 1,456.1 | (108.8) | 0.0 |
| 10 | (675.3) | 0.0 | 1,391.1 | 1,507.3 | (116.2) | 0.0 |

Period-11 NOPAT is `$461.3m`. At `R = 18.0%` and `g = 3.5%`, `$89.7m`, or 19.4% of NOPAT, is reinvested, leaving `$371.6m` of owner cash flow. Terminal value is `$6,374.1m`; its PV is `$2,612.3m`. Adding `$1,817.5m` of forecast PV and excess assets gives unfloored and floored equity of `$5,692.8m`, or **$112.06 per share**.

## E3 — AI Commoditization, probability 0.20

This outcome assumes general-purpose AI weakens customer captivity and pricing while DET retains a smaller institutional niche. The Q4 residual remains at guidance, with the deterioration beginning in the FY2027 portion.

### Revenue schedule

| P | Subscription | Advertising | DET | IAP | Other | Total revenue | Growth |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,084.5 | 87.0 | 41.4 | 29.4 | 6.1 | 1,248.4 | 5.6% |
| 2 | 1,062.9 | 82.7 | 41.4 | 26.5 | 6.1 | 1,219.5 | (2.3%) |
| 3 | 1,020.3 | 76.1 | 41.4 | 23.8 | 5.9 | 1,167.6 | (4.3%) |
| 4 | 989.7 | 72.3 | 41.6 | 22.6 | 5.9 | 1,132.1 | (3.0%) |
| 5 | 979.8 | 70.8 | 42.0 | 22.2 | 5.9 | 1,120.7 | (1.0%) |
| 6 | 979.8 | 70.8 | 42.6 | 22.2 | 5.9 | 1,121.4 | 0.1% |
| 7 | 989.6 | 71.5 | 43.5 | 22.4 | 6.0 | 1,133.0 | 1.0% |
| 8 | 1,004.5 | 73.0 | 44.4 | 22.9 | 6.1 | 1,150.8 | 1.6% |
| 9 | 1,024.6 | 74.8 | 45.5 | 23.4 | 6.3 | 1,174.5 | 2.1% |
| 10 | 1,050.2 | 76.7 | 46.6 | 24.0 | 6.4 | 1,203.9 | 2.5% |

### Income and owner-cash-flow schedule

| P | Gross margin | R&D / rev. | S&M / rev. | G&A / rev. | EBIT | SBC included | Book NI | Cash-tax NI | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 71.5% | 32.0% | 15.0% | 17.0% | 93.6 | 174.8 | 71.2 | 87.5 | 18.7 | 25.0 | 7.9 | 10.0 | 63.4 | 58.0 |
| 2 | 71.3% | 31.7% | 15.0% | 16.9% | 94.8 | 165.3 | 72.0 | 88.7 | 19.0 | 24.0 | 43.8 | 9.3 | 30.5 | 25.5 |
| 3 | 71.2% | 31.3% | 15.0% | 16.8% | 94.1 | 153.1 | 71.3 | 87.9 | 18.8 | 22.6 | 34.8 | 8.6 | 40.8 | 31.3 |
| 4 | 71.0% | 31.0% | 15.0% | 16.7% | 94.3 | 143.4 | 71.4 | 88.2 | 18.9 | 21.5 | 18.4 | 7.9 | 59.2 | 41.5 |
| 5 | 70.8% | 30.7% | 15.0% | 16.6% | 96.5 | 137.0 | 72.9 | 90.2 | 19.3 | 20.9 | 7.8 | 7.5 | 73.4 | 47.0 |
| 6 | 70.7% | 30.3% | 15.0% | 16.4% | 99.7 | 132.1 | 75.2 | 93.2 | 19.9 | 20.6 | 5.5 | 7.1 | 80.0 | 46.8 |
| 7 | 70.5% | 30.0% | 15.0% | 16.3% | 103.9 | 128.4 | 78.2 | 97.1 | 20.8 | 20.4 | (2.1) | 6.8 | 92.8 | 49.7 |
| 8 | 70.3% | 29.7% | 15.0% | 16.2% | 108.7 | 125.3 | 81.8 | 101.6 | 21.7 | 20.3 | (3.2) | 6.5 | 99.7 | 48.8 |
| 9 | 70.2% | 29.3% | 15.0% | 16.1% | 114.2 | 122.7 | 85.8 | 106.8 | 22.8 | 20.4 | (4.3) | 6.3 | 107.3 | 48.1 |
| 10 | 70.0% | 29.0% | 15.0% | 16.0% | 120.4 | 120.4 | 90.3 | 112.6 | 24.1 | 20.5 | (5.3) | 6.0 | 115.4 | 47.3 |

### Operating balance sheet

| P | Operating working capital | Deferred-tax asset | Operating assets | Operating liabilities | Operating owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (312.1) | 187.2 | 914.0 | 696.6 | 217.4 | 0.0 |
| 2 | (268.3) | 170.5 | 903.0 | 643.9 | 259.2 | 0.0 |
| 3 | (233.5) | 153.8 | 883.3 | 593.1 | 290.2 | 0.0 |
| 4 | (215.1) | 137.0 | 866.5 | 563.8 | 302.7 | 0.0 |
| 5 | (207.3) | 119.7 | 854.9 | 552.5 | 302.4 | 0.0 |
| 6 | (201.9) | 101.7 | 844.8 | 547.2 | 297.6 | 0.0 |
| 7 | (203.9) | 82.8 | 835.8 | 552.9 | 282.9 | 0.0 |
| 8 | (207.1) | 63.0 | 826.3 | 561.6 | 264.8 | 0.0 |
| 9 | (211.4) | 42.0 | 816.2 | 573.2 | 243.0 | 0.0 |
| 10 | (216.7) | 19.7 | 805.0 | 587.5 | 217.6 | 0.0 |

Period-11 NOPAT is `$92.5m`. With no terminal moat, `R = r = 9.33%`; 26.8% of NOPAT, or `$24.8m`, is reinvested. Period-11 owner cash flow is `$67.7m`; terminal value is `$991.9m`, with a PV of `$406.5m`.

The model also recognizes 75% of the `$19.7m` remaining DTA, worth `$6.1m` at present. Forecast PV is `$443.9m`; going-concern value is `$856.5m`. After excess assets, unfloored and floored equity are `$2,119.5m`, or **$41.72 per share**.

## E4 — Trust Break, probability 0.05

This outcome assumes the discrete reputation event occurs at the valuation date. Consequently, the residual Q4 guidance is cut 10%, FY2027 segment revenue falls sharply, subscriptions collected in advance unwind and owners fund the initial shortfall without share issuance.

### Revenue schedule

| P | Subscription | Advertising | DET | IAP | Other | Total revenue | Growth |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 863.7 | 68.7 | 37.2 | 22.5 | 5.2 | 997.3 | (15.6%) |
| 2 | 777.3 | 58.4 | 35.4 | 18.0 | 4.7 | 893.7 | (10.4%) |
| 3 | 738.5 | 53.7 | 35.4 | 16.2 | 4.4 | 848.2 | (5.1%) |
| 4 | 738.5 | 52.6 | 36.1 | 16.2 | 4.4 | 847.8 | 0.0% |
| 5 | 760.6 | 53.7 | 37.2 | 16.7 | 4.5 | 872.7 | 2.9% |
| 6 | 798.6 | 55.9 | 38.3 | 17.5 | 4.7 | 915.0 | 4.8% |
| 7 | 838.6 | 58.1 | 39.4 | 18.4 | 4.9 | 959.3 | 4.9% |
| 8 | 872.1 | 59.8 | 40.4 | 19.1 | 5.0 | 996.5 | 3.9% |
| 9 | 898.3 | 61.3 | 41.2 | 19.7 | 5.2 | 1,025.7 | 2.9% |
| 10 | 920.7 | 62.5 | 42.0 | 20.1 | 5.3 | 1,050.7 | 2.4% |

### Income and owner-cash-flow schedule

| P | Gross margin | R&D / rev. | S&M / rev. | G&A / rev. | EBIT | SBC included | Book NI | Cash-tax NI | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 69.0% | 36.0% | 17.0% | 22.0% | (59.8) | 139.6 | (59.8) | (59.8) | 15.0 | 16.0 | 140.5 | 5.0 | (206.3) | (188.7) |
| 2 | 68.0% | 34.5% | 17.5% | 18.0% | (17.9) | 119.2 | (17.9) | (17.9) | 13.7 | 14.2 | 54.4 | 4.4 | (77.1) | (64.5) |
| 3 | 67.5% | 33.0% | 17.5% | 15.5% | 12.7 | 107.4 | 9.6 | 11.9 | 13.3 | 13.4 | 23.3 | 4.1 | (15.6) | (11.9) |
| 4 | 67.5% | 31.5% | 17.0% | 15.0% | 33.9 | 101.7 | 25.7 | 31.7 | 13.6 | 13.3 | 0.0 | 4.0 | 28.0 | 19.6 |
| 5 | 68.0% | 30.5% | 16.8% | 14.8% | 51.5 | 98.9 | 38.9 | 48.1 | 14.3 | 13.6 | (11.7) | 4.0 | 56.6 | 36.2 |
| 6 | 68.2% | 30.0% | 16.5% | 14.5% | 65.9 | 97.6 | 49.7 | 61.6 | 15.2 | 14.1 | (14.6) | 4.1 | 73.3 | 42.9 |
| 7 | 68.5% | 29.5% | 16.2% | 14.2% | 82.5 | 95.9 | 62.2 | 77.1 | 16.3 | 14.7 | (11.0) | 4.2 | 85.6 | 45.8 |
| 8 | 68.7% | 29.2% | 16.0% | 13.8% | 96.7 | 93.0 | 72.7 | 90.4 | 17.3 | 15.2 | (10.4) | 4.2 | 98.6 | 48.3 |
| 9 | 68.8% | 29.0% | 16.0% | 13.5% | 105.6 | 88.9 | 79.4 | 98.8 | 18.1 | 15.5 | (4.4) | 4.2 | 101.6 | 45.5 |
| 10 | 69.0% | 29.0% | 16.0% | 13.0% | 115.6 | 84.1 | 86.7 | 108.1 | 18.9 | 15.8 | (3.8) | 4.2 | 110.8 | 45.4 |

### Operating balance sheet

| P | Operating working capital | Deferred-tax asset | Operating assets | Operating liabilities | Operating owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (179.5) | 218.0 | 859.9 | 486.7 | 373.2 | 0.0 |
| 2 | (125.1) | 222.3 | 838.3 | 400.4 | 437.9 | 0.0 |
| 3 | (101.8) | 220.0 | 826.7 | 363.0 | 463.7 | 0.0 |
| 4 | (101.7) | 214.0 | 824.2 | 362.9 | 461.3 | 0.0 |
| 5 | (113.4) | 204.7 | 825.6 | 382.2 | 443.4 | 0.0 |
| 6 | (128.1) | 192.8 | 829.3 | 409.9 | 419.4 | 0.0 |
| 7 | (139.1) | 177.9 | 830.0 | 434.6 | 395.4 | 0.0 |
| 8 | (149.5) | 160.2 | 825.5 | 456.4 | 369.1 | 0.0 |
| 9 | (153.9) | 140.8 | 816.3 | 469.8 | 346.6 | 0.0 |
| 10 | (157.6) | 119.4 | 803.4 | 481.2 | 322.2 | 0.0 |

Period-11 NOPAT is `$88.4m`. With no terminal moat, `R = r = 9.33%`; 21.4% of NOPAT, or `$19.0m`, is reinvested. Period-11 owner cash flow is `$69.5m`; terminal value is `$947.6m`, with a PV of `$388.4m`.

Only 25% of the `$119.4m` remaining DTA is recognized because a trust break would weaken the evidence for realization; its PV is `$12.2m`. The negative early cash flows leave only `$18.6m` of net P1–P10 PV. Going-concern value is `$419.2m`; after excess assets, unfloored and floored equity are `$1,682.2m`, or **$33.11 per share**.

## Material assumptions and evidence

Notation: **S** = sourced; **D** = derived; **J** = judgment. All sources were retrieved November 24, 2026.

### Source register

1. **U.S. Department of the Treasury**, *Daily Treasury Par Yield Curve Rates*, November 23, 2026 row, 10-year column; methodology immediately below the table ([source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)).
2. **Aswath Damodaran/NYU Stern**, *Equity Risk Premiums*, November 1, 2026 TTM adjusted-payout ERP block ([source](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)).
3. **Duolingo, Inc.**, Form 10-Q for quarter ended September 30, 2026: balance sheet p. 6; statements of operations p. 7; cash flow and supplemental cash-tax disclosures pp. 10–11; capitalized software and goodwill Note 7 pp. 18–19; income taxes Note 8 p. 19; equity Note 9 pp. 19–21; revenue, margins and expense discussion pp. 31–35 ([filing](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)).
4. **Duolingo, Inc.**, *Q3 FY2026 Shareholder Letter*, user and financial metrics pp. 8–9, guidance pp. 9–10, diluted securities p. 11 ([filing](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm)).
5. **Duolingo, Inc.**, 2025 Form 10-K: competition p. 17; brand and reputation risks pp. 25–27; consolidated operations p. 84; cash flows pp. 86–87; leases p. 104; income taxes pp. 105–106 ([filing](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)).
6. **Netflix, Inc.**, 2025 Form 10-K: results of operations p. 22; balance sheet p. 42; income-tax Note 11 pp. 64–65 ([filing](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm)).
7. **Spotify Technology S.A.**, 2025 Form 20-F, consolidated statement of comprehensive income, revenue €17,186m and operating income €2,198m ([filing](https://www.sec.gov/Archives/edgar/data/1639920/000162828026006874/ck0001639920-20251231.htm)).
8. **Pearson plc**, 2025 Form 20-F, segment information, English Language Learning sales £405m and adjusted operating profit £50m ([filing](https://www.sec.gov/Archives/edgar/data/938323/000119312526104945/d33885d20f.htm)).
9. **Congressional Budget Office**, *The Budget and Economic Outlook: 2026 to 2036*, Chapter 2: 1.8% average real GDP growth from 2027–2036 and nominal-GDP uncertainty around 2036 ([source](https://www.cbo.gov/publication/62105)).
10. **Federal Reserve**, *July 2026 Monetary Policy Report—Statement on Longer-Run Goals*, 2% longer-run PCE inflation objective ([source](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm)).

### Starting point and period 1

| Assumption | Value and treatment | Outcomes | Evidence |
|---|---|---|---|
| FY2026 revenue base | Subscription `$1,059.928m`; advertising `$84.486m`; DET `$41.480m`; IAP `$29.828m`; other `$5.706m`; total `$1,221.428m` **D/J** | All | Nine-month product revenue is **S** from Source 3. Q4 total of `$322m` is **S** from Source 4. Q4 allocation—`$281.0m/$22.0m/$10.2m/$6.5m/$2.3m`—is **J**, constrained to management’s total and recent mix. |
| P1 construction | `37/92` of Q4 2026 plus `328/365` of modeled FY2027 **D** | All | Calendar construction. No FY2027 company guidance existed at the valuation date. |
| Guidance departure | None in E1–E3 residual Q4; E4 applies a 10% residual-Q4 reduction **J** | All | E4’s cause is assumed to occur at the valuation date. |
| Interest income | Zero in forecast **J** | All | Q3 interest income was `$36.068m` for nine months, but the cash and investments producing it are valued separately; Source 3, statement of operations p. 7. |
| Post-balance-sheet cash | Only the disclosed incremental buyback is recognized; unreported Q4 operating cash is not estimated **J** | All | Source 4 disclosed `$82.0m` repurchases through October 30 versus `$76.704m` recorded through September 30. |
| Diluted shares | `50.8m`, held constant **S/rule** | All | Source 4 p. 11. Future SBC remains an expense, but no dilution or offsetting buyback is separately modeled. |

### Segment growth inputs

The first percentage is modeled FY2027 growth from the FY2026 base; the remaining sequence is P2–P10 growth.

| ID | Segment-growth assumptions | Evidence |
|---|---|---|
| E1 | Subscription `18%; 17,16,14,12,10,8,6.5,5,4`; advertising `16%; 15,14,12,10,8,7,6,5,4`; DET `4%; 6,6,5,5,4,4,4,4,4`; IAP `25%; 20,18,15,12,10,8,6,5,4`; other `10%; 10,9,8,7,6,5,4.5,4,4` **J** | Q3 DAU +29%, subscribers +14%, subscription bookings +16%, revenue +14%; lower AI unit costs and IAP experiments support the start, but the transfer to additional subjects remains the defining outcome assumption. Source 4 pp. 4–9. |
| E2 | Subscription `14%; 13,12,10,9,8,7,6,5,4`; advertising `8%; 8,8,7,6,5.5,5,4.5,4,3.5`; DET `2%; 2,2,2.5,2.5,3,3,3,3,3`; IAP `12%; 10,9,8,7,6,5,4,3.5,3`; other `5%; 5,5,4.5,4,4,3.5,3.5,3,3` **J** | Same current evidence as E1, but no material adjacent-subject contribution. |
| E3 | Subscription `2%; -2,-4,-3,-1,0,1,1.5,2,2.5`; advertising `3%; -5,-8,-5,-2,0,1,2,2.5,2.5`; DET `0%; 0,0,0.5,1,1.5,2,2,2.5,2.5`; IAP `0%; -10,-10,-5,-2,0,1,2,2.5,2.5`; other `0%; 0,-2,-1,0,1,1,2,2.5,2.5` **J** | Duolingo discloses thousands of free alternatives, low barriers to entry and improving translation products; Source 5 pp. 17–18. DET’s institutional position is assumed to persist but not broaden. |
| E4 | Subscription `-20%; -10,-5,0,3,5,5,4,3,2.5`; advertising `-20%; -15,-8,-2,2,4,4,3,2.5,2`; DET `-10%; -5,0,2,3,3,3,2.5,2,2`; IAP `-25%; -20,-10,0,3,5,5,4,3,2`; other `-15%; -10,-5,0,2,4,4,3,2.5,2` **J** | Duolingo states brand is critical to organic acquisition and that the April 2025 AI memo may have contributed to negative publicity and slower user growth; Source 5 pp. 25–27. |

### Costs, reinvestment and financing

| Assumption | Value | Outcomes | Evidence |
|---|---|---|---|
| TTM cost structure | Gross margin `72.81%`; R&D `30.66%`; S&M `13.18%`; G&A `16.62%`; reported operating margin `12.36%` **D** | All | FY2025 less 9M 2025 plus 9M 2026 from Sources 3 and 5. |
| E1 cost fade | Gross margin `72.5%→76.5%`; R&D `31.0%→26.5%`; S&M `13.5%→12.0%`; G&A `16.0%→13.0%`; operating margin `12.0%→25.0%` **J** | E1 | Lower feature-based AI and hosting costs supported Q3 gross margin; Source 4 p. 9. P10 margin remains below Netflix’s 29.5%. |
| E2 cost fade | Gross margin `72.5%→75.0%`; R&D `31.0%→27.0%`; S&M `13.5%→12.0%`; G&A `16.0%→14.0%`; operating margin `12.0%→22.0%` **J** | E2 | Margin sits between mature Spotify’s derived 12.8% and Netflix’s 29.5%; Sources 6–7. |
| E3 cost fade | Gross margin `71.5%→70.0%`; R&D `32.0%→29.0%`; S&M `15.0%`; G&A `17.0%→16.0%`; operating margin `7.5%→10.0%` **J** | E3 | Comparable to Pearson English Language Learning’s 12.3% adjusted margin, with a discount for consumer-AI competition; Source 8. |
| E4 cost path | Operating margin `-6.0%, -2.0%, 1.5%, 4.0%, 5.9%, 7.2%, 8.6%, 9.7%, 10.3%, 11.0%` **J** | E4 | Restructuring and recovery path; no evidence that the lost moat returns. |
| SBC | P1 `14%` of revenue, fading to E1 `8%`, E2 `9%`, E3 `10%`, E4 `8%` by P10 **J**; never added back | All | Management guided to about 14% for FY2026 and disclosed `$375.8m` unrecognized RSU cost over approximately three years; Sources 3–4. |
| D&A / revenue | E1 `1.5%→2.4%`; E2 `1.5%→2.2%`; E3 `1.5%→2.0%`; E4 `1.5%→1.8%` **J** | All | TTM D&A was `$16.526m`, or 1.4% of revenue **D**. |
| P&E capex / revenue | E1 `2.5%→2.2%`; E2 `2.4%→2.0%`; E3 `2.0%→1.7%`; E4 `1.6%→1.5%` **J** | All | TTM P&E capex was `$28.728m`, or 2.43% of revenue **D**; Sources 3 and 5. |
| Capitalized software / revenue | E1 `1.0%→0.8%`; E2 `1.0%→0.7%`; E3 `0.8%→0.5%`; E4 `0.5%→0.4%` **J** | All | TTM capitalized software/intangibles were `$11.537m`, or 0.98% of revenue **D**; Source 3 Note 7. |
| Cash acquisitions / revenue | E1 `0.4%→0.2%`; E2 `0.2%→0%`; E3/E4 `0%` **J** | All | TTM cash acquisitions were `$5.006m`; Source 3 Note 7. Expensed R&D is already in net income and is not subtracted again. |
| Operating WC / revenue | E1 `-27.0%→-24.0%`; E2 `-27.0%→-25.0%`; E3 `-25.0%→-18.0%`; E4 `-18.0%`, reaching `-12.0%` in P3–P4 and `-15.0%` in P10 **J** | All | Starting OWC is `-$320.017m`, or `-27.07%` of TTM revenue **D**, driven by annual subscriptions collected in advance; Source 3 balance sheet and deferred-revenue Note 5. |
| Debt and leases | Funded debt `$0`; `L=0%`; all leases operating **S/D** | All | No funded-debt line appears on the latest balance sheet. Duolingo states it has only operating leases; Source 5, lease note p. 104. Lease expense remains in EBIT, ROU assets and obligations remain operating, and no lease amount is treated as financing debt. |
| Net borrowing | `$0` every period **D** | All | `L × net investment = 0`. The no-new-borrowing sensitivity therefore equals base. |
| Owner funding | Negative owner cash flow is funded at `r`, without issuing shares **rule** | All | Material in E4 P1–P3. |

### Tax, assets, balance sheet and terminal assumptions

| Assumption | Value and treatment | Outcomes | Evidence |
|---|---|---|---|
| Accounting tax rate | `24.0%` in P1, fading to `25.0%` in P10 and terminal **J** | All | Q3 2026 YTD effective rate was 24.0%; management guidance was 23%–25%; Sources 3–4. Federal statutory rate was 21%; Source 5 tax note. |
| Cash tax while DTA remains | Minimum `6.5%` of positive pretax income, with the balance of book tax consuming the DTA **J** | All | Nine-month 2026 cash taxes were `$3.552m` against `$136.485m` pretax income; FY2025 cash taxes were `$14.357m` against `$182.410m` pretax income. The 6.5% rate smooths timing between those observations; Sources 3 and 5. |
| Starting DTA | `$203.605m` **S** | All | Source 3 balance sheet. Losses add tax attributes but do not create immediate cash inflows. |
| Residual DTA realization | E1/E2 `100%`; E3 `75%`; E4 `25%` **J** | All | Management concluded the DTA was more likely than not realizable at FY2025, but that evidence weakens under the two adverse outcomes; Source 5, deferred-tax critical audit matter. Only residual P10 amounts not already used are added. |
| Minimum operating cash | `$215.763m` **D/J** | All | One quarter of TTM cash operating cost: `(1,182.296 − 146.122 − 16.526 − 156.596)/4`. This is a liquidity judgment, not management guidance. |
| Excess assets | `$1,262.962m = 1,239.607 + 134.294 + 110.120 − 215.763 − 5.296` **D** | All | Cash, short- and long-term marketable investments from Source 3, less minimum cash and disclosed incremental buybacks. Restricted cash of `$2.735m` is excluded. |
| Operating balance-sheet ratios | AR 12.0%, deferred cost 9.0%, prepaid 2.5%, AP 1.2%, accrued 6.0%, tax payable 0.2%, ROU assets 6.2%, long lease liability 7.1%; deferred revenue is the plug required to reach each outcome’s OWC ratio **J** | All | Ratios approximate the September 30 balance sheet in Source 3. Fixed assets roll by capex + capitalized software − D&A; goodwill rolls by acquisitions; every period’s balance check is zero. |
| Terminal growth | E1 `4.0%`; E2 `3.5%`; E3 `2.5%`; E4 `2.0%` **J** | As shown | CBO projects 1.8% real GDP growth from 2027–2036 and the Fed’s long-run inflation objective is 2%, giving an approximately 3.8% nominal anchor; Sources 9–10. E1’s global platform is slightly above that anchor; adverse outcomes are below it. |
| Current DUOL ROIC | `54.2%` **D** | Reference | Normalized TTM NOPAT `$115.624m = $152.137m × (1−24%)`; invested capital `$213.339m = $1,481.597m equity − $1,268.258m September excess assets`. Negative working capital makes this unusually high and unsuitable as a terminal assumption. |
| Return on new capital | E1 `20%`; E2 `18%`; E3/E4 `9.33%` **J/rule** | As shown | E1/E2 retain a post-P10 moat but use returns well below DUOL’s recent ROIC and Netflix’s derived 36.7% ROIC. Without a moat, `R=r`. |
| Netflix ROIC benchmark | `36.7%` **D** | E1/E2 | NOPAT `13,326.603×(1−13.7%)` divided by average invested capital, where invested capital is equity + funded debt − liquid investments for 2024 and 2025; Source 6. |

### Normalization, limitations and disagreements

- Reported TTM operating income was `$146.122m`. Normalized operating income of `$152.137m` adds the legal settlement, acquisition/integration, earnout and software-impairment items and removes the Founder Award reversal benefit; it is used only for the historical ROIC comparison. The DAU performance bonus remains a recurring compensation expense. Figures are derived from Sources 3 and 5.

- Duolingo reports one operating segment. Subscription, advertising, DET, IAP and other are modeled as revenue streams, not legal reportable segments. The Q4 stream allocation is therefore judgment.

- Period 1 is not a fiscal-year forecast: it combines 37 days of Q4 2026 with 328 days of FY2027. P1 growth against the TTM baseline is only an orientation measure.

- Revenue paths are outcome middle cases, not management forecasts. FY2027 guidance was unavailable on the valuation date.

- The peer comparisons are imperfect. Netflix bears content-production risk; Spotify pays large royalty costs; Pearson’s segment margin is adjusted rather than statutory. They bound sustainable margins but do not prove Duolingo will reach them.

- DTA use is particularly uncertain because jurisdiction, Section 162(m), future SBC deductions and tax-credit timing can make cash taxes differ from a simple pool model.

- E1 and E2 consume the modeled DTA by P5. E3 retains `$19.7m` at P10; E4 retains `$119.4m`. Haircutting these residuals avoids treating their face amounts as certain.

- No unreported operating cash generation between September 30 and November 24 is added. Only the disclosed post-balance-sheet buyback is reflected.

- Holding 50.8m shares constant follows the stage rule. It assumes future awards do not create net dilution, while the income statement still bears the full economic SBC expense. No future repurchase cost is separately forecast.

- Terminal value is material: 63% of E1 going-concern value and 59% of E2 going-concern value. The discount-rate and no-margin-fade sensitivities therefore matter substantially.

- No stock price, analyst estimate, analyst target or reverse DCF was used.

## Persistence

`r = 9.33%`; latest normalized DUOL ROIC is `54.2%`, with the negative-working-capital caveat above.

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| E1 | 25.0% | Netflix 2025 GAAP 29.5% | Engagement/customer captivity, experimentation scale and strategic platform position survive | 20.0%; P11 NOPAT reinvested 20.0% | Netflix derived ROIC 36.7% |
| E2 | 22.0% | Spotify 2025 GAAP 12.8% to Netflix 29.5% | Language brand, engagement data and scale survive | 18.0%; P11 NOPAT reinvested 19.4% | Netflix derived ROIC 36.7% |
| E3 | 10.0% | Pearson English Language Learning adjusted 12.3% | None | 9.33%; P11 NOPAT reinvested 26.8% | None—`R=r` |
| E4 | 11.0% | Pearson English Language Learning adjusted 12.3%; recovery judgment | None | 9.33%; P11 NOPAT reinvested 21.4% | None—`R=r` |

## Sensitivities

The rate cases are 8.33% and 10.33%. For E3/E4, `R` moves with the sensitivity rate because those outcomes have no post-P10 moat. For E1/E2, the peer-backed `R` remains 20%/18%. “Ratios held” fixes operating margin, capex, D&A and OWC ratios at P3 rather than allowing the P4–P10 fade.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| E1 | $179.49 | $128.88 | $149.44 | $108.97 |
| E2 | $130.58 | $98.95 | $112.06 | $87.98 |
| E3 | $44.03 | $39.87 | $41.72 | $39.47 |
| E4 | $35.21 | $31.45 | $33.11 | $22.01 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| E1 | Education Platform | 0.25 | $149.44 |
| E2 | Language Leader | 0.50 | $112.06 |
| E3 | AI Commoditization | 0.20 | $41.72 |
| E4 | Trust Break | 0.05 | $33.11 |
| **Probability-weighted finding** |  | **1.00** | **$103.39** |