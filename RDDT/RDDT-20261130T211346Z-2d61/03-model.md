**Constants** — Valuation date **2026-11-30** | `r = 0.0493 + 0.0441 = 0.0934` exactly | 10-year nominal Treasury par yield **4.93%**, November 30, 2026 | Damodaran U.S. implied ERP **4.41%**, November 1, 2026, trailing 12 months with adjusted payout | **206.292906 million** diluted Class A-equivalent shares | **$2,946.850 million** of estimated excess assets | `L = 0 / 702.720 = 0` | USD millions except rates and USD per share. Sources retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Reddit, September 2026 Form 10-Q, balance sheet and Notes 8 and 10–11](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Reddit, Q3 2026 Letter to Shareholders, p. 10, fully diluted shares](https://s203.q4cdn.com/380862485/files/doc_financials/2026/q3/v2/Q3-26-Shareholder-Letter.pdf)

## Outcome schedules

The decimal PowerShell model is `workings/03-model-dcf.ps1`. It prints the inputs, annual schedules, terminal calculations, unfloored values and sensitivity results. It verified the two-period discount calculation and reconciled assets to operating liabilities, debt and common equity in every forecast year and sensitivity. The forecasts below are judgments. Calculations use unrounded figures.

### Opening balance sheet and period 1

Reddit’s Q4 2026 guidance was **$1,000–1,030** of revenue and **$480–510** of adjusted EBITDA. The model uses the midpoints of **$1,015** and **$495**. Estimated SBC of **$148**, related payroll taxes of **$8** and D&A of **$4.50** give Q4 operating income of **$334.50**. Q3’s reconciliation included **$136.419** of SBC and related taxes and **$4.260** of D&A. The Q4 estimate allows those costs to rise in dollars while the stronger holiday sales quarter lifts the operating margin. Estimated Q4 revenue comprises **$966** of advertising, **$47** of licensing and **$2** of direct user products. Reddit reports licensing and direct user products together, so the split is a model assumption. Q4 guidance plus the filed first nine months gives a **$3,378.273** FY 2026 revenue anchor, including **$3,199.291** of ads. [Reddit, Q3 2026 Letter to Shareholders, pp. 11 and 19, outlook and adjusted EBITDA reconciliation](https://s203.q4cdn.com/380862485/files/doc_financials/2026/q3/v2/Q3-26-Shareholder-Letter.pdf) · [Reddit, September 2026 Form 10-Q, statements of operations and Note 3](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm)

Period 1 is **December 1, 2026 through November 30, 2027**. It includes **$355.25** from December, modeled as 35% of Q4, plus **88.5%** of the corresponding FY 2027 revenue. The same November close convention rolls forward, with 11.5% of each succeeding fiscal year assigned to December. These are seasonal allocations. Reddit identifies Q4 as its strongest advertising quarter and gives no monthly breakdown. The first period’s operating expenses and capex blend the December run rate with the relevant 2027 assumptions. Period 1 growth uses estimated trailing revenue at November 30 of **$3,276.985** as its comparison. Cash flows are discounted at each November 30, from 2027 through 2036. [Reddit, 2025 Form 10-K, MD&A, advertising seasonality and ARPU](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm)

October and November cash generation is estimated once, in opening liquidity. I used 65% of the Q4 estimate, including **$27** of Q4 interest income and a **2.5%** provisional cash tax rate. Estimated Q4 working-capital investment of **$95.548** scales the prior Q4’s **$68.306** by the revenue ratio **$1,015 ÷ $725.607**. The resulting cash bridge uses an owner basis with SBC expensed. Actual October and November liquidity and repurchases are unreported in the financial statements reviewed. The bridge assumes no separately measurable capital return or financing transaction in those months. [Reddit, September 2026 Form 10-Q, cash flows and MD&A, “Liquidity and Capital Resources”](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Reddit, 2025 Form 10-K, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm)

| Opening bridge | USD millions |
|---|---:|
| September 30 cash, equivalents and marketable securities, sourced | 3,033.432 |
| October–November normalized net income, estimated | 229.101 |
| Plus D&A, less capex and working-capital investment | +2.925 − 1.649 − 62.106 |
| October–November cash retained, estimated | 168.270 |
| November 30 liquidity on the modeled owner basis | 3,201.702 |
| Less minimum operating cash | (163.849) |
| Less overseas availability holdback | (91.003) |
| **Excess assets added to each going concern** | **2,946.850** |

The November 30 operating balance sheet opens with **$163.849** of cash, **$792.189** of receivables, **$93.009** of prepaids and other current assets, and **$20.299** of net PP&E and acquired intangibles. The working-capital bridge assigns the interim net change to receivables as a modeling convention. Other operating assets total **$83.930**, comprising lease right-of-use assets, goodwill and other noncurrent assets. Payables and accruals open at **$110.246** and **$238.598**. Other operating liabilities total **$31.477**, comprising operating lease liabilities and other noncurrent liabilities. Thus opening operating assets of **$1,153.277** equal operating liabilities of **$380.321** plus operating common equity of **$772.956**. The three schedules hold the other operating assets and liabilities constant and show closing balances before any rounding differences. [Reddit, September 2026 Form 10-Q, balance sheet and Notes 5, 7–9](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm)

### A — Direct Community

**$170.36 per share**, including **$13,029.30** of present value from explicit cash flows, **$19,168.05** of discounted terminal value and the common excess-assets adjustment. Unfloored equity is **$35,144.20**, or **$170.36** per share. Direct participation supports rising sold inventory. Better ad performance supplies more of the growth early. Shared engineering and overhead lift the margin into period 5, then slower pricing growth and ongoing spending to retain users and advertisers bring it back to 37%.

Reddit has one reportable segment. The schedules split its revenue into advertising, paid access and direct user products. The impression and yield columns are fiscal-year inputs for FY 2027–36. Revenue and expenses are for the twelve months ending each November. The four expense figures are cost of revenue, R&D, sales and marketing, and G&A, in that order. SBC is already included. Interest owed and net borrowing are zero throughout all three going concerns.

| P | Impressions / yield growth % | Ads / licensing / direct | Revenue and growth | Four operating costs | SBC included | EBIT and margin | Cash tax | Net income to common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.00 / 19.00 | 4010.67 / 144.78 / 7.78 | 4163.23 (27.04%) | 365.30 / 1167.48 / 965.06 / 386.88 | 546.84 | 1278.51 (30.71%) | 56.64 | 1221.87 |
| 2 | 11.00 / 13.00 | 5083.74 / 147.66 / 8.89 | 5240.28 (25.87%) | 455.90 / 1388.67 / 1184.30 / 476.87 | 655.03 | 1734.53 (33.10%) | 276.61 | 1457.92 |
| 3 | 10.00 / 10.00 | 6172.46 / 149.77 / 9.89 | 6332.12 (20.84%) | 544.56 / 1583.03 / 1374.07 / 557.23 | 759.85 | 2273.23 (35.90%) | 567.17 | 1706.06 |
| 4 | 8.00 / 8.00 | 7225.66 / 152.66 / 10.89 | 7389.20 (16.69%) | 628.08 / 1758.63 / 1529.56 / 628.08 | 849.76 | 2844.84 (38.50%) | 709.79 | 2135.05 |
| 5 | 6.00 / 6.00 | 8149.75 / 156.54 / 11.89 | 8318.17 (12.57%) | 707.04 / 1913.18 / 1663.63 / 682.09 | 915.00 | 3352.22 (40.30%) | 836.38 | 2515.84 |
| 6 | 5.00 / 5.00 | 9002.92 / 160.54 / 12.89 | 9176.35 (10.32%) | 789.17 / 2110.56 / 1853.62 / 761.64 | 986.46 | 3661.36 (39.90%) | 913.51 | 2747.85 |
| 7 | 4.00 / 4.00 | 9757.40 / 164.54 / 13.89 | 9935.83 (8.28%) | 864.42 / 2305.11 / 2036.84 / 834.61 | 1043.26 | 3894.84 (39.20%) | 971.76 | 2923.08 |
| 8 | 3.50 / 3.00 | 10418.15 / 168.54 / 14.89 | 10601.57 (6.70%) | 932.94 / 2480.77 / 2205.13 / 901.13 | 1086.66 | 4081.61 (38.50%) | 1018.36 | 3063.25 |
| 9 | 3.00 / 2.50 | 11010.62 / 172.54 / 15.89 | 11199.05 (5.64%) | 996.72 / 2642.97 / 2363.00 / 963.12 | 1119.90 | 4233.24 (37.80%) | 1056.19 | 3177.05 |
| 10 | 2.50 / 1.50 | 11473.73 / 176.54 / 16.89 | 11667.15 (4.18%) | 1050.04 / 2776.78 / 2508.44 / 1015.04 | 1166.72 | 4316.85 (37.00%) | 1077.05 | 3239.79 |

In the cash schedules, positive working-capital and operating cash changes use cash. Net productive assets comprise PP&E and acquired intangibles. Owner cash flow is normalized net income plus D&A, less capex, both working-capital changes and other reinvestment, plus net borrowing. Each year’s closing common equity equals opening equity plus normalized net income less cash distributed to owners.

| P | D&A / capex / other reinvestment | Δ trade WC / Δ operating cash | Owner cash flow (PV) | Closing operating cash | Receivables / prepaids | Net productive assets | Payables / accruals | Total op. assets / liabilities / equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.51 / 10.79 / 3.33 | 138.09 / 44.31 | 1034.86 (946.46) | 208.16 | 1019.99 / 124.90 | 24.91 | 149.88 / 320.57 | 1461.89 / 501.92 / 959.97 |
| 2 | 11.42 / 15.20 / 4.19 | 169.24 / 53.85 | 1226.85 (1026.21) | 262.01 | 1278.63 / 157.21 | 32.88 | 188.65 / 403.50 | 1814.66 / 623.63 / 1191.03 |
| 3 | 15.03 / 20.26 / 5.07 | 169.45 / 54.59 | 1471.71 (1125.86) | 316.61 | 1538.70 / 189.96 | 43.18 | 227.96 / 487.57 | 2172.38 / 747.01 / 1425.38 |
| 4 | 19.37 / 25.12 / 5.91 | 154.35 / 52.85 | 1916.18 (1340.66) | 369.46 | 1780.80 / 221.68 | 54.84 | 266.01 / 568.97 | 2510.71 / 866.46 / 1644.25 |
| 5 | 24.14 / 29.95 / 6.65 | 130.14 / 46.45 | 2326.79 (1488.89) | 415.91 | 1988.04 / 249.55 | 67.31 | 299.45 / 640.50 | 2804.73 / 971.43 / 1833.30 |
| 6 | 28.87 / 33.03 / 7.34 | 115.52 / 42.91 | 2577.92 (1508.67) | 458.82 | 2174.79 / 275.29 | 78.81 | 330.35 / 706.58 | 3071.64 / 1068.40 / 2003.24 |
| 7 | 33.06 / 34.78 / 7.95 | 97.09 / 37.97 | 2778.35 (1487.08) | 496.79 | 2334.92 / 298.07 | 88.48 | 357.69 / 765.06 | 3302.19 / 1154.23 / 2147.97 |
| 8 | 36.72 / 37.11 / 8.48 | 79.99 / 33.29 | 2941.10 (1439.72) | 530.08 | 2470.17 / 318.05 | 97.34 | 381.66 / 816.32 | 3499.57 / 1229.45 / 2270.11 |
| 9 | 40.07 / 39.20 / 8.96 | 67.22 / 29.87 | 3071.86 (1375.28) | 559.95 | 2586.98 / 335.97 | 105.43 | 403.17 / 862.33 | 3672.26 / 1296.97 / 2375.29 |
| 10 | 43.07 / 40.84 / 9.33 | 57.61 / 23.41 | 3151.68 (1290.48) | 583.36 | 2683.45 / 350.01 | 112.53 | 420.02 / 898.37 | 3813.28 / 1349.87 / 2463.41 |

### B — Paid Data Access

**$88.50 per share**, including **$7,349.85** of present value from explicit cash flows, **$7,960.19** of discounted terminal value and the common excess-assets adjustment. Unfloored equity is **$18,256.89**, or **$88.50** per share. Ad impressions contract initially and stabilize as the smaller direct audience matures. Paid access supplies most of the later growth and reaches about **24%** of period-10 revenue. Sharing existing content and tooling across buyers helps margin through period 7. Delivery, verification and rights costs then take part of that gain back.

| P | Impressions / yield growth % | Ads / licensing / direct | Revenue and growth | Four operating costs | SBC included | EBIT and margin | Cash tax | Net income to common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −3.00 / 16.00 | 3523.96 / 233.28 / 6.90 | 3764.13 (14.87%) | 340.40 / 1100.05 / 878.89 / 363.00 | 508.59 | 1081.79 (28.74%) | 46.62 | 1035.17 |
| 2 | −4.00 / 9.00 | 3747.67 / 368.90 / 7.00 | 4123.57 (9.55%) | 383.49 / 1187.59 / 948.42 / 408.23 | 544.31 | 1195.83 (29.00%) | 121.93 | 1073.90 |
| 3 | −2.00 / 6.00 | 3896.22 / 526.60 / 7.89 | 4430.71 (7.45%) | 420.92 / 1231.74 / 992.48 / 443.07 | 567.13 | 1342.50 (30.30%) | 316.17 | 1026.33 |
| 4 | −1.00 / 4.00 | 4015.54 / 713.15 / 8.00 | 4736.69 (6.91%) | 454.72 / 1269.43 / 1027.86 / 473.67 | 587.35 | 1511.00 (31.90%) | 377.00 | 1134.01 |
| 5 | 0.00 / 3.00 | 4135.82 / 898.73 / 8.89 | 5043.43 (6.48%) | 484.17 / 1311.29 / 1064.16 / 504.34 | 605.21 | 1679.46 (33.30%) | 419.03 | 1260.44 |
| 6 | 0.50 / 2.50 | 4260.36 / 1061.60 / 9.00 | 5330.96 (5.70%) | 517.10 / 1375.39 / 1114.17 / 533.10 | 629.05 | 1791.20 (33.60%) | 446.90 | 1344.30 |
| 7 | 0.50 / 2.00 | 4369.69 / 1195.05 / 9.89 | 5574.62 (4.57%) | 546.31 / 1432.68 / 1159.52 / 557.46 | 641.08 | 1878.65 (33.70%) | 468.72 | 1409.93 |
| 8 | 0.50 / 1.75 | 4469.62 / 1307.35 / 10.00 | 5786.97 (3.81%) | 567.12 / 1493.04 / 1203.69 / 578.70 | 653.93 | 1944.42 (33.60%) | 485.13 | 1459.29 |
| 9 | 0.50 / 1.50 | 4560.62 / 1399.65 / 10.89 | 5971.15 (3.18%) | 591.14 / 1552.50 / 1247.97 / 597.12 | 656.83 | 1982.42 (33.20%) | 494.61 | 1487.81 |
| 10 | 0.50 / 1.50 | 4652.17 / 1471.95 / 11.00 | 6135.12 (2.75%) | 613.51 / 1613.54 / 1288.38 / 613.51 | 662.59 | 2006.18 (32.70%) | 500.54 | 1505.64 |

| P | D&A / capex / other reinvestment | Δ trade WC / Δ operating cash | Owner cash flow (PV) | Closing operating cash | Receivables / prepaids | Net productive assets | Payables / accruals | Total op. assets / liabilities / equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.71 / 9.41 / 6.02 | 80.96 / 24.36 | 924.13 (845.19) | 188.21 | 929.74 / 112.92 | 26.02 | 135.51 / 289.84 | 1340.83 / 456.82 / 884.00 |
| 2 | 11.72 / 12.37 / 6.60 | 63.07 / 17.97 | 985.61 (824.42) | 206.18 | 1022.64 / 123.71 | 33.28 | 148.45 / 317.51 | 1469.73 / 497.44 / 972.29 |
| 3 | 14.93 / 16.84 / 7.09 | 46.25 / 15.36 | 955.73 (731.14) | 221.54 | 1094.38 / 132.92 | 42.27 | 159.51 / 341.16 | 1575.04 / 532.15 / 1042.90 |
| 4 | 18.56 / 20.37 / 7.58 | 40.71 / 15.30 | 1068.62 (747.66) | 236.83 | 1160.49 / 142.10 | 51.66 | 170.52 / 364.72 | 1675.01 / 566.72 / 1108.29 |
| 5 | 22.37 / 24.21 / 8.07 | 39.61 / 15.34 | 1195.59 (765.04) | 252.17 | 1225.55 / 151.30 | 61.56 | 181.56 / 388.34 | 1774.52 / 601.38 / 1173.14 |
| 6 | 26.12 / 26.65 / 8.53 | 35.34 / 14.38 | 1285.52 (752.32) | 266.55 | 1284.76 / 159.93 | 70.63 | 191.91 / 410.48 | 1865.79 / 633.87 / 1231.92 |
| 7 | 29.38 / 27.87 / 8.92 | 27.35 / 12.18 | 1362.98 (729.52) | 278.73 | 1332.33 / 167.24 | 78.04 | 200.69 / 429.25 | 1940.28 / 661.41 / 1278.87 |
| 8 | 32.06 / 28.93 / 9.26 | 15.77 / 10.62 | 1426.77 (698.43) | 289.35 | 1365.73 / 173.61 | 84.18 | 208.33 / 445.60 | 1996.79 / 685.41 / 1311.39 |
| 9 | 34.28 / 29.86 / 9.55 | 16.24 / 9.21 | 1457.23 (652.41) | 298.56 | 1397.25 / 179.13 | 89.31 | 214.96 / 459.78 | 2048.18 / 706.22 / 1341.96 |
| 10 | 36.15 / 30.68 / 9.82 | 18.62 / 8.20 | 1474.48 (603.74) | 306.76 | 1429.48 / 184.05 | 93.65 | 220.86 / 472.40 | 2097.87 / 724.75 / 1373.12 |

### C — Community Erosion

**$32.79 per share**, including **$2,528.88** of present value from explicit cash flows, **$1,288.22** of discounted terminal value and the common excess-assets adjustment. Unfloored equity is **$6,763.95**, or **$32.79** per share. Early ad yield gains cushion impression loss. As reach and advertiser retention deteriorate, both drivers turn negative. Hosting commitments and staffing costs initially lag the decline, producing the margin low in period 3. A smaller cost base and release of working capital sustain cash flow. By period 10 revenue is growing modestly off that smaller base, with a **15.20%** operating margin.

| P | Impressions / yield growth % | Ads / licensing / direct | Revenue and growth | Four operating costs | SBC included | EBIT and margin | Cash tax | Net income to common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −8.00 / 9.00 | 3177.40 / 91.68 / 6.90 | 3275.97 (−0.03%) | 328.11 / 977.46 / 793.38 / 344.37 | 454.86 | 832.65 (25.42%) | 35.63 | 797.03 |
| 2 | −10.00 / −3.00 | 2847.66 / 67.30 / 6.12 | 2921.07 (−10.83%) | 365.13 / 963.95 / 759.48 / 344.69 | 408.95 | 487.82 (16.70%) | 23.15 | 464.67 |
| 3 | −8.00 / −3.00 | 2534.09 / 56.15 / 6.00 | 2596.24 (−11.12%) | 373.86 / 908.68 / 688.00 / 324.53 | 368.67 | 301.16 (11.60%) | 24.00 | 277.16 |
| 4 | −5.00 / −1.00 | 2367.82 / 50.58 / 6.00 | 2424.40 (−6.62%) | 363.66 / 812.17 / 625.49 / 303.05 | 334.57 | 320.02 (13.20%) | 41.84 | 278.18 |
| 5 | −2.00 / 1.00 | 2329.50 / 45.58 / 5.12 | 2380.19 (−1.82%) | 352.27 / 778.32 / 611.71 / 304.66 | 316.57 | 333.23 (14.00%) | 43.57 | 289.66 |
| 6 | −1.00 / 1.50 | 2336.73 / 43.23 / 5.00 | 2384.96 (0.20%) | 341.05 / 775.11 / 612.93 / 310.04 | 305.27 | 345.82 (14.50%) | 67.17 | 278.64 |
| 7 | 0.00 / 1.50 | 2369.06 / 42.12 / 5.00 | 2416.18 (1.31%) | 333.43 / 780.43 / 623.37 / 316.52 | 297.19 | 362.43 (15.00%) | 90.43 | 272.00 |
| 8 | 0.00 / 1.50 | 2404.60 / 42.00 / 5.00 | 2451.60 (1.47%) | 330.97 / 789.42 / 637.42 / 323.61 | 294.19 | 370.19 (15.10%) | 92.36 | 277.83 |
| 9 | 0.25 / 1.50 | 2446.08 / 42.89 / 5.00 | 2493.96 (1.73%) | 331.70 / 800.56 / 650.92 / 331.70 | 294.29 | 379.08 (15.20%) | 94.58 | 284.50 |
| 10 | 0.25 / 1.50 | 2488.98 / 43.89 / 5.00 | 2537.86 (1.76%) | 335.00 / 812.12 / 664.92 / 340.07 | 294.39 | 385.75 (15.20%) | 96.25 | 289.51 |

| P | D&A / capex / other reinvestment | Δ trade WC / Δ operating cash | Owner cash flow (PV) | Closing operating cash | Receivables / prepaids | Net productive assets | Payables / accruals | Total op. assets / liabilities / equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.82 / 7.90 / 1.64 | 30.39 / −0.05 | 765.97 (700.54) | 163.80 | 838.65 / 98.28 | 21.02 | 117.93 / 252.25 | 1205.68 / 401.66 / 804.01 |
| 2 | 8.24 / 6.43 / 1.46 | −40.95 / −17.74 | 523.71 (438.06) | 146.05 | 768.24 / 87.63 | 20.67 | 105.16 / 224.92 | 1106.53 / 361.56 / 744.97 |
| 3 | 7.89 / 5.19 / 1.30 | −58.47 / −16.24 | 353.28 (270.26) | 129.81 | 682.81 / 77.89 | 19.27 | 93.46 / 199.91 | 993.71 / 324.85 / 668.86 |
| 4 | 7.22 / 4.61 / 0.61 | −38.21 / −8.59 | 326.98 (228.77) | 121.22 | 630.34 / 72.73 | 17.26 | 87.28 / 186.68 | 925.49 / 305.43 / 620.05 |
| 5 | 6.44 / 4.52 / 0.00 | −14.97 / −2.21 | 308.75 (197.57) | 119.01 | 611.71 / 71.41 | 15.34 | 85.69 / 183.27 | 901.40 / 300.44 / 600.96 |
| 6 | 5.81 / 4.53 / 0.00 | −8.71 / 0.24 | 288.40 (168.78) | 119.25 | 603.39 / 71.55 | 14.06 | 85.86 / 183.64 | 892.18 / 300.98 / 591.21 |
| 7 | 5.40 / 4.59 / 0.00 | −1.94 / 1.56 | 273.19 (146.22) | 120.81 | 604.04 / 72.49 | 13.26 | 86.98 / 186.05 | 894.52 / 304.51 / 590.02 |
| 8 | 5.14 / 4.66 / 0.00 | −1.44 / 1.77 | 277.98 (136.08) | 122.58 | 605.55 / 73.55 | 12.77 | 88.26 / 188.77 | 898.37 / 308.51 / 589.87 |
| 9 | 5.00 / 4.74 / 0.00 | −0.53 / 2.12 | 283.18 (126.78) | 124.70 | 608.53 / 74.82 | 12.51 | 89.78 / 192.04 | 904.49 / 313.29 / 591.19 |
| 10 | 4.92 / 4.82 / 0.00 | 4.53 / 2.19 | 282.89 (115.83) | 126.89 | 616.70 / 76.14 | 12.41 | 91.36 / 195.42 | 916.07 / 318.26 / 597.81 |

### D — Forced Restructuring

**$0.00 per share**, with an unfloored discounted residual of **−$39.66**, or **−$0.19 per share**. The conditional recovery is modeled at the end of period 4. The scenario assumes that operating losses consume the opening liquidity before the distressed transfer and that lenders supply no new funds. The recovery estimates are judgments, not claims about current asset sale values or legal awards. The filed receivable base, operating liabilities and purchase obligations anchor their scale. [Reddit, September 2026 Form 10-Q, balance sheet and Notes 8–9](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm)

| Recovery waterfall | USD millions |
|---|---:|
| Remaining estate cash | 45.00 |
| Receivables collected, 35% of filed September receivables remaining and 60% collected | 153.32 |
| Equipment proceeds | 5.00 |
| Platform and IP sale proceeds | 150.00 |
| **Total realizations** | **353.32** |
| Trade, employee and lease claims | (210.00) |
| Cloud and legal claims | (170.00) |
| Administration and sale costs | (30.00) |
| **Residual at period 4 before the equity floor** | **(56.68)** |
| **Present value of common recovery after the floor** | **0.00** |

### Terminal cash flow

The terminal calculation grows period-10 sales at `g` and carries the period-10 operating margin and operating ratios forward. At the **24.95%** normalized tax rate and zero interest, period-11 net income equals NOPAT. The required total net investment is `(g / R) × NOPAT`. The table also shows the smaller investment implied by carrying the explicit capex, D&A, working-capital and other investment ratios forward mechanically. The difference is the additional capital required by the specified terminal return. It is modeled as reinvestment after net income. It is not a second charge to EBITDA. This difference is material, especially in A and B, because the explicit schedules reflect low book capital needs and expense most product development.

| ID | `r` | `g` | `R` | NOPAT reinvested | P11 sales | P11 EBIT | P11 NOPAT and net income | P11 ratio-implied investment | P11 required investment | P11 owner cash flow | Terminal value at P10 | PV of terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 9.34% | 3.25% | 22.00% | 14.77% | 12,046.33 | 4,457.14 | 3,345.09 | 82.03 | 494.16 | 2,850.93 | 46,813.23 | 19,168.05 |
| B | 9.34% | 2.75% | 16.00% | 17.19% | 6,303.84 | 2,061.35 | 1,547.05 | 38.20 | 265.90 | 1,281.15 | 19,440.79 | 7,960.19 |
| C | 9.34% | 1.50% | 9.34% | 16.06% | 2,575.93 | 391.54 | 293.85 | 7.89 | 47.19 | 246.66 | 3,146.16 | 1,288.22 |

## Material assumptions and evidence

- **Revenue drivers and timing, A–C.** The model compounds monetized impressions and effective yield to compute fiscal ad revenue, then applies the seasonal calendar weights. Q3’s sourced ad gains came from both price and impressions, with pricing contributing more. A starts with **9%** impression growth and **19%** yield growth in FY 2027, below the latest Q3 rates. Impression growth briefly improves as direct participation and placements replace some lost reach, then both drivers slow. B starts at **−3% / +16%** and fades to mature ad growth. Its licensing assumption rises from **$245** in FY 2027 to **$1,480** in FY 2036 as recurring buyers and uses expand, then growth slows as the buyer base matures. The disclosed **$30.5** of 2027 long-duration remaining performance obligations, primarily licensing, covers only part of that FY 2027 assumption. B requires substantial renewals and additional orders. Yelp’s Places API and Stack Overflow demonstrate that buyers pay for structured data and leave Reddit’s scale, pricing and margins unverified. C starts at **−8% / +9%**, loses pricing support in FY 2028–30, and recovers modest yield as the smaller core stabilizes. C’s licensing falls from **$85** in FY 2027 to the low **$40s**, consistent with run-off and modest replacements. A’s licensing moves from **$145** to **$177** and remains supplementary. [Reddit, September 2026 Form 10-Q, Note 3, MD&A ad drivers and Item 1A, licensing](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Reddit, November 3, 2026 search-ad test](https://redditinc.com/news/we-are-testing-ad-placements-in-reddit-search-pages) · [Yelp, September 2026 Form 10-Q, MD&A, “Other Revenue”](https://www.sec.gov/Archives/edgar/data/1345016/000134501626000075/yelp-20260930.htm) · [Prosus, FY 2025 Annual Report, p. 38, Stack Overflow](https://www.prosus.com/~/media/Files/P/prosus-corp-v2/results-reports-and-events-archive/annual-report/2025/fy2025-annual-report.pdf#page=38)
- **Cost structure and margin, A–C.** Reddit’s trailing gross and operating margins were **91.55%** and **29.40%**. R&D, sales and marketing, and G&A were **$900.938**, **$720.612** and **$298.208**. The shared Q4 cost-of-revenue, R&D, sales and marketing, and G&A allocation is **8.50% / 28.50% / 21.90% / 8.1443%**, with the final ratio reconciling to the guidance bridge. In A, reuse of ad systems and community content reduces the operating-expense share through P5; competition and reinvestment in sales and product bring P10 ratios to **9.0% / 23.8% / 21.5% / 8.7%**. In B, shared acquisition and distribution costs improve through P7, while API capacity, safety, rights and buyer support constrain the P10 ratios to **10.0% / 26.3% / 21.0% / 10.0%**. In C, the cost-of-revenue ratio peaks at **15.0%** in P4 before hosting usage and spending adjust. P10 ratios are **13.2% / 32.0% / 26.2% / 13.4%**. C’s **86.8%** gross margin is close to Reddit’s **86.19%** in FY 2023. The AWS and Google commitments through 2029 are embedded in hosting and R&D assumptions. The filing gives gross commitments of **$880** and **$580** and lacks an annual incremental bridge to earlier contracts. No separate damages payment is quantified in the going concerns. [Reddit, 2025 Form 10-K, operating statements and MD&A](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm) · [Reddit, September 2026 Form 10-Q, Note 9 and MD&A, cost components and changes](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Chegg, September 2026 Form 10-Q, MD&A, costs during contraction](https://www.sec.gov/Archives/edgar/data/1364954/000143774926034534/chgg20260930c_10q.htm)
- **Reinvestment and operating balance sheet, A–C.** Trailing PP&E purchases were **$6.617** and D&A **$16.879**, with **$10.086** of intangibles still on the September balance sheet. Forecast D&A uses **33%** of opening net productive assets and a half-year convention on additions, with a separate December D&A stub in P1. That lets acquisition amortization fall as old assets run down. P10 PP&E capex is **0.35% / 0.50% / 0.19%** of sales for A/B/C. Outsourced hosting supports low owned capex. B spends more on API delivery and capitalized infrastructure. Other capital outlays are **0.08%** of revenue in A and **0.16%** in B. C starts at **0.05%**, halves that rate in P4 and reaches zero in P5. These principally represent small technology and rights purchases. The filing shows a **$2.000** rise in gross other acquired intangibles in the first nine months of 2026, with the corresponding cash outlay undisclosed. The forecasts assume no large acquisitions. Starting from **$474.248** of September trade working capital and **$536.354** at the modeled November opening, P10 trade working-capital ratios are **14.7% / 15.0% / 16.0%** for A/B/C. Prepaids, payables and accruals are **3.0% / 3.6% / 7.7%** of sales in each forecast year. Receivables supply the rest of each assumed trade working-capital ratio. [Reddit, 2025 Form 10-K, cash flows and Notes 2 and 8–9](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm) · [Reddit, September 2026 Form 10-Q, balance sheet, cash flows and Notes 5, 7 and 9](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm)
- **Cash, liabilities and dilution, A–D.** The going concerns retain minimum operating cash of **5% of trailing or forecast annual sales**. The excess-assets bridge holds back the approximately **3%** of September liquidity held overseas because the 10-K says foreign earnings are intended to be reinvested indefinitely. Exact cash availability by jurisdiction is unverified. Operating liabilities include lease obligations, trade and accrued liabilities, and the residual **$0.068** noncurrent liability. Rent and hosting remain in operating costs. No material funded pension or finance lease balance was identified. Funded debt was zero and the revolver’s **$494.3** of availability after letters of credit is contingent funding. At `L = 0`, net borrowing and interest expense are zero. The script charges opening debt at a **6%** modeling rate if debt is introduced; this parameter has no effect here. November earnings on excess investments are included only in the opening cash bridge. The share count uses the **193.116334 million** September basic shares plus **9.611808 million** options and **3.564764 million** unissued RSUs. This is the research stage’s gross point-in-time count, reconciled to Reddit’s published **206.3 million**. Future equity compensation remains in costs. Any owner funding deficit would be a negative cash flow at `r`, with shares held constant. [Reddit, September 2026 Form 10-Q, balance sheet, Notes 8 and 10–11 and MD&A, liquidity](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Reddit, 2025 Form 10-K, Notes 2 and 15, leases and unremitted foreign earnings](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm)
- **Cash tax and carryforwards, A–C.** FY 2025 current tax expense was **$3.596** and book tax was a **$1.031 benefit**. Trailing book tax was **$14.734**, or **1.46%** of pretax income. A separate historical cash income-tax payment could not be isolated from the statements reviewed, so current tax expense is the near-term cash proxy. The normalized tax model assigns **95%** of profit to the U.S., with **21%** federal plus **4%** effective state, and taxes the remaining **5%** at **24%**, giving a **24.95%** fully taxed rate. November usable federal/state NOLs of **$1,150 / $425** and credits of **$125 / $35** are judgments below the filed December 2025 gross balances of approximately **$1,700 / $806.1** and **$201.0 / $78.3**. The reductions allow for intervening use, limitations and state expirations. Federal NOLs offset up to **80%** of domestic taxable income. For state NOLs the model uses zero for the December 2026 stub and a **50%** effective ceiling thereafter. Existing credits use up to **50%** of residual jurisdiction tax. These state and credit ceilings are modeling judgments. The modeled pools are exhausted by P2 in A, P3 in B and P6 in C. Cash taxes reduce normalized net income each year. The potential valuation allowance release is excluded from normalized earnings, and tax assets are not added again to equity value. [Reddit, 2025 Form 10-K, Note 15, current and deferred tax, statutory reconciliation and carryforwards](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm) · [Reddit, September 2026 Form 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [IRS, Form 1120 instructions, Schedule J](https://www.irs.gov/instructions/i1120) · [California Franchise Tax Board, Net Operating Loss, suspension years](https://www.ftb.ca.gov/file/business/deductions/net-operating-loss.html)
- **Terminal growth and returns, A–C.** The Federal Reserve’s September projections show longer-run median real GDP growth and PCE inflation of **2.0%** each. A’s **3.25%** nominal growth allows for a mature community platform retaining some reach and yield growth. B’s **2.75%** reflects a maturing paid-access business and slower ad growth. C’s **1.50%** reflects weak volume with modest nominal yield gains. The last explicit growth rates of **4.18% / 2.75% / 1.76%** are within two percentage points of those rates. For historical context, invested capital is reported assets less cash and securities and operating liabilities, plus the same **5%** operating cash allowance. It was **$354.950** at FY 2024 year-end, **$562.352** at FY 2025 year-end and **$702.720** at September 2026. At the normalized tax rate, the FY 2024 closing-capital return was **−5.47%** after removing the **$534.700** IPO SBC catch-up, FY 2025 return on average capital was **72.32%**, and trailing return on September closing capital was **96.98%**. These book-capital returns are elevated by expensed R&D and outsourced infrastructure. The terminal returns below are judgments about incremental capital, with a discount to the relevant benchmark for execution, competition and buyer concentration. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1, longer-run medians](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) · [Reddit, 2025 Form 10-K, balance sheets, income statement and Note 2 IPO accounting](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm) · [Reddit, September 2026 Form 10-Q, balance sheet and income statement](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) · [Aswath Damodaran, U.S. Return on Capital by Sector, January 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 37.00% | Gross margin settles at 91.0%. Shared ad tooling and volunteer-supported communities let R&D and overhead scale, while sales and product spending absorb part of peak leverage. | Established subreddit networks protect repeat participation and differentiated inventory. | **22.00%** | U.S. Advertising lease- and R&D-adjusted after-tax ROIC **27.72%**. Reddit’s assumed incremental return allows for continuing competition for advertiser budgets. [Damodaran, January 2026, Advertising row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) |
| B | 32.70% | Gross margin settles at 90.0%. Paid access reduces reliance on ad sales growth, while engineering, rights and trust costs remain material. | Current, structured access to fresh conversation data, conditional on participation, enforcement and repeat demand. Licensing is about 24% of P10 consolidated revenue. | **16.00%** | U.S. Business & Consumer Services lease- and R&D-adjusted after-tax ROIC **28.30%** is a broad benchmark. Yelp’s paid API provides a commercial analogue. The haircut reflects concentration and enforcement risk. [Damodaran, January 2026, Business & Consumer Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) · [Yelp, September 2026 Form 10-Q, “Other Revenue”](https://www.sec.gov/Archives/edgar/data/1345016/000134501626000075/yelp-20260930.htm) |
| C | 15.20% | Gross margin settles at 86.8%. A smaller platform supports some cost reductions, with fixed safety, engineering and advertiser acquisition burdens limiting profitability. | None at consolidated scale. | **9.34%**, equal to `r` | None |

## Sensitivities

Each rate change is standalone. In C, `R` moves with `r`. In A and B, the benchmark-based `R` is fixed. The pre-fade test holds the realized cost shares behind operating margin, capex, D&A, and working-capital ratios from the indicated year through P10. The terminal formula still charges for growth. D uses a recovery waterfall and has no operating ratios to freeze.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $202.79 | $147.09 | $170.36 | $179.98, P5 |
| B | $101.56 | $78.85 | $88.50 | $89.73, P7 |
| C | $34.65 | $31.28 | $32.79 | $42.42, P1 |
| D | $0.00 | $0.00 | $0.00 | $0.00, recovery unchanged |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Direct Community | 0.65 | $170.36 |
| B | Paid Data Access | 0.09 | $88.50 |
| C | Community Erosion | 0.25 | $32.79 |
| D | Forced Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$126.90** |