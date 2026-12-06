**Constants** — Valuation date **30 November 2026**. **`r = 0.0934`** exactly, from **`0.0493`** for the [U.S. Treasury daily nominal 10-year par yield, November 30 row and 10 Yr column][treasury] plus **`0.0441`** for [Aswath Damodaran’s November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout][erp]. **164.621850 million** diluted NYSE Class A shares, **$6,883.869548 million** of estimated excess assets and **`L = 0 / 345.849333 = 0`**. Amounts are USD millions, shares are millions and per-share values are USD. Rates and sources were retrieved on 30 November 2026. [Veeva, Q2 FY2027 Form 10-Q, cover, balance sheet and Note 11][q]

## Outcome schedules and values

Periods 1–10 end on November 30 of 2027–2036, respectively. Annual schedules are rounded to $0.1 million. Valuations use the unrounded decimal calculations in [03-model-dcf.ps1](<C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261130T211347Z-41d6/workings/03-model-dcf.ps1>). The script prints the full operating balance-sheet accounts, checks that every annual balance sheet reconciles, verifies the probability sum and builds discount factors by repeated multiplication.

- **Revenue** columns show Commercial subscription / Development and Quality subscription / Commercial services / Development and Quality services / new line. Veeva reports one operating segment. The first four columns follow the filing’s product revenue disclosure, and the new line is incremental Falcon in B and Aspen in E.
- **Costs** show core subscription cost / core services cost / new-line cost / R&D / sales and marketing / G&A. All include SBC where applicable.
- **Earnings** show EBIT / normalized cash tax / normalized net income to common. Interest on opening funded debt is zero throughout. The forecast excludes portfolio income, and NOPAT equals normalized net income once the temporary tax credits end.
- **Investment** shows D&A / cash capex / working-capital investment / other reinvestment. Negative working-capital investment is a release. **Owner CF / PV** shows owner cash flow and its present value. **Operating BS** shows assets / operating liabilities / common equity. Funded debt and new borrowing are zero throughout.

### A — Suite Expansion

**$183.63 per share**, unfloored and floored. Development and Quality expansion drives the revenue mix. Commercial services slow around the end of the legacy CRM transition. Operating margin peaks at 40.0% in period 5 and settles at 38.3% as competition and continuing product spending absorb some of the scale benefit.

| P | Revenue by line | Sales | Costs | Earnings | EBIT margin | Investment | Owner CF / PV | Operating BS |
|---:|---|---:|---|---|---:|---|---|---|
| 1 | 1534.9 / 1922.2 / 240.0 / 421.2 / 0.0 | 4118.3 | 473.6 / 538.9 / 0.0 / 976.0 / 539.5 / 329.5 | 1260.8 / 290.6 / 970.2 | 30.6% | 49.4 / 35.0 / −36.5 / 28.8 | 992.3 / 907.6 | 2299.5 / 1673.1 / 626.4 |
| 2 | 1688.4 / 2229.8 / 254.4 / 467.5 / 0.0 | 4640.1 | 517.2 / 583.0 / 0.0 / 1064.9 / 589.3 / 355.0 | 1530.8 / 357.4 / 1173.4 | 33.0% | 54.5 / 40.6 / −49.3 / 31.3 | 1205.3 / 1008.2 | 2445.4 / 1860.9 / 584.5 |
| 3 | 1840.3 / 2542.0 / 262.0 / 509.6 / 0.0 | 5153.9 | 556.5 / 617.3 / 0.0 / 1144.2 / 633.9 / 376.2 | 1825.7 / 434.7 / 1391.0 | 35.4% | 59.3 / 46.4 / −51.3 / 33.5 | 1421.7 / 1087.6 | 2591.7 / 2045.9 / 545.8 |
| 4 | 1987.5 / 2859.7 / 264.6 / 550.4 / 0.0 | 5662.3 | 598.6 / 643.9 / 0.0 / 1217.4 / 671.0 / 393.5 | 2137.9 / 517.8 / 1620.1 | 37.8% | 63.7 / 52.4 / −53.4 / 35.4 | 1649.5 / 1154.1 | 2739.3 / 2228.9 / 510.4 |
| 5 | 2126.7 / 3174.3 / 264.6 / 588.9 / 0.0 | 6154.5 | 636.1 / 665.8 / 0.0 / 1280.1 / 701.6 / 406.2 | 2464.7 / 599.8 / 1864.8 | 40.0% | 67.7 / 58.5 / −54.7 / 36.9 | 1891.8 / 1210.5 | 2885.5 / 2406.1 / 479.5 |
| 6 | 2254.3 / 3460.0 / 269.9 / 624.3 / 0.0 | 6608.4 | 697.1 / 701.9 / 0.0 / 1374.6 / 763.3 / 442.8 | 2628.8 / 644.0 / 1984.7 | 39.8% | 72.0 / 64.4 / −20.8 / 108.2 | 1904.9 / 1114.8 | 3112.2 / 2553.0 / 559.2 |
| 7 | 2372.6 / 3719.5 / 278.0 / 655.5 / 0.0 | 7025.6 | 755.4 / 737.5 / 0.0 / 1461.3 / 822.0 / 477.7 | 2771.6 / 679.1 / 2092.6 | 39.5% | 75.9 / 70.3 / −15.7 / 185.5 | 1928.4 / 1032.2 | 3408.0 / 2684.6 / 723.4 |
| 8 | 2485.3 / 3942.6 / 287.8 / 685.0 / 0.0 | 7400.7 | 809.9 / 771.7 / 0.0 / 1544.3 / 873.3 / 508.2 | 2893.3 / 708.9 / 2184.5 | 39.1% | 79.2 / 75.2 / −16.7 / 267.3 | 1937.7 / 948.5 | 3775.5 / 2805.4 / 970.2 |
| 9 | 2590.9 / 4139.8 / 297.8 / 712.4 / 0.0 | 7740.9 | 861.5 / 804.8 / 0.0 / 1620.4 / 921.2 / 536.7 | 2996.3 / 734.1 / 2262.2 | 38.7% | 82.1 / 80.0 / −12.8 / 352.1 | 1925.0 / 861.8 | 4220.1 / 2912.7 / 1307.4 |
| 10 | 2688.1 / 4315.7 / 308.3 / 737.3 / 0.0 | 8049.3 | 910.5 / 836.4 / 0.0 / 1690.4 / 965.9 / 563.5 | 3082.7 / 755.3 / 2327.4 | 38.3% | 84.5 / 84.5 / −9.4 / 429.6 | 1907.2 / 780.9 | 4735.4 / 3007.7 / 1727.6 |

### B — Labor Automation

**$185.64 per share**, unfloored and floored. Paid automation grows to $792 million of period-10 revenue. It replaces some billable services, incurs its own delivery costs and requires more engineering, sales and investment. The resulting value is about $2.01 per share above A.

| P | Revenue by line | Sales | Costs | Earnings | EBIT margin | Investment | Owner CF / PV | Operating BS |
|---:|---|---:|---|---|---:|---|---|---|
| 1 | 1534.9 / 1922.2 / 238.1 / 418.0 / 16.0 | 4129.2 | 477.1 / 536.0 / 8.0 / 1007.5 / 549.2 / 334.5 | 1216.9 / 280.1 / 936.9 | 29.5% | 50.4 / 41.3 / −29.1 / 49.6 | 925.4 / 846.4 | 2328.7 / 1668.7 / 659.9 |
| 2 | 1688.4 / 2229.8 / 247.6 / 455.6 / 52.0 | 4673.4 | 525.0 / 572.1 / 23.4 / 1135.6 / 619.2 / 364.5 | 1433.5 / 334.0 / 1099.4 | 30.7% | 57.7 / 50.2 / −24.2 / 60.8 | 1070.4 / 895.3 | 2535.5 / 1856.5 / 679.0 |
| 3 | 1840.3 / 2542.0 / 250.1 / 487.5 / 120.0 | 5239.9 | 569.7 / 597.5 / 48.0 / 1268.1 / 691.7 / 393.0 | 1672.0 / 397.5 / 1274.5 | 31.9% | 65.5 / 60.3 / −22.4 / 73.4 | 1228.8 / 940.1 | 2767.4 / 2050.6 / 716.7 |
| 4 | 1987.5 / 2859.7 / 247.6 / 511.9 / 232.0 | 5838.7 | 610.8 / 609.5 / 82.4 / 1375.0 / 747.4 / 420.4 | 1993.4 / 482.4 / 1511.0 | 34.1% | 74.4 / 70.1 / −38.5 / 75.9 | 1478.0 / 1034.1 | 3007.0 / 2263.2 / 743.7 |
| 5 | 2126.7 / 3174.3 / 245.1 / 532.4 / 360.0 | 6438.4 | 646.7 / 618.1 / 111.6 / 1474.4 / 798.4 / 444.3 | 2345.0 / 570.5 / 1774.5 | 36.4% | 83.7 / 80.5 / −38.6 / 77.3 | 1739.0 / 1112.8 | 3251.3 / 2476.1 / 775.2 |
| 6 | 2254.3 / 3460.0 / 247.6 / 553.7 / 480.0 | 6995.5 | 702.8 / 637.0 / 139.2 / 1584.5 / 863.9 / 479.2 | 2588.8 / 634.3 / 1954.6 | 37.0% | 90.9 / 87.4 / −63.8 / 135.8 | 1886.0 / 1103.7 | 3517.6 / 2673.9 / 843.8 |
| 7 | 2372.6 / 3719.5 / 253.8 / 575.8 / 592.0 | 7513.7 | 755.4 / 659.5 / 159.8 / 1683.1 / 924.2 / 510.9 | 2820.7 / 691.1 / 2129.6 | 37.5% | 97.7 / 93.9 / −65.4 / 207.2 | 1991.6 / 1066.0 | 3839.6 / 2857.8 / 981.8 |
| 8 | 2485.3 / 3942.6 / 261.4 / 598.9 / 680.0 | 7968.2 | 809.9 / 685.3 / 183.6 / 1774.2 / 980.1 / 547.1 | 2987.8 / 732.0 / 2255.8 | 37.5% | 100.9 / 98.3 / −19.6 / 287.4 | 1990.6 / 974.5 | 4252.9 / 3005.9 / 1247.0 |
| 9 | 2590.9 / 4139.8 / 269.9 / 621.3 / 744.0 | 8365.9 | 861.5 / 711.5 / 200.9 / 1851.6 / 1029.0 / 580.0 | 3131.3 / 767.2 / 2364.1 | 37.4% | 103.2 / 101.8 / −14.1 / 372.7 | 2006.9 / 898.5 | 4736.7 / 3132.5 / 1604.2 |
| 10 | 2688.1 / 4315.7 / 279.3 / 643.1 / 792.0 | 8718.2 | 910.5 / 737.9 / 213.8 / 1918.0 / 1072.3 / 610.3 | 3255.3 / 797.6 / 2457.8 | 37.3% | 104.6 / 104.6 / −9.8 / 453.5 | 2014.0 / 824.7 | 5289.8 / 3241.8 / 2048.0 |

### C — Commercial Fragmentation

**$152.32 per share**, unfloored and floored. Commercial subscriptions stall and then contract around the migration deadline. Commercial pricing and retention costs slow margin expansion. Development and Quality continue to expand and become the majority of the economic base.

| P | Revenue by line | Sales | Costs | Earnings | EBIT margin | Investment | Owner CF / PV | Operating BS |
|---:|---|---:|---|---|---:|---|---|---|
| 1 | 1499.9 / 1922.2 / 238.1 / 421.2 / 0.0 | 4081.4 | 485.9 / 542.0 / 0.0 / 975.5 / 555.1 / 326.5 | 1196.5 / 275.2 / 921.3 | 29.3% | 49.0 / 36.7 / −5.3 / 28.6 | 910.3 / 832.5 | 2299.0 / 1639.4 / 659.6 |
| 2 | 1559.9 / 2229.8 / 245.2 / 467.5 / 0.0 | 4502.4 | 540.0 / 585.2 / 0.0 / 1058.1 / 619.1 / 351.2 | 1348.9 / 313.7 / 1035.1 | 30.0% | 52.9 / 42.8 / 6.3 / 31.5 | 1007.5 / 842.7 | 2443.6 / 1766.3 / 677.2 |
| 3 | 1559.9 / 2542.0 / 240.3 / 509.6 / 0.0 | 4851.8 | 586.6 / 615.0 / 0.0 / 1120.8 / 674.4 / 368.7 | 1486.4 / 352.4 / 1133.9 | 30.6% | 55.8 / 48.5 / 16.2 / 34.0 | 1091.0 / 834.6 | 2576.5 / 1864.3 / 712.1 |
| 4 | 1497.5 / 2859.7 / 228.3 / 550.4 / 0.0 | 5135.9 | 634.0 / 642.4 / 0.0 / 1163.3 / 716.5 / 387.8 | 1592.0 / 384.0 / 1208.0 | 31.0% | 58.5 / 52.6 / 19.1 / 34.7 | 1160.1 / 811.7 | 2690.7 / 1936.7 / 754.0 |
| 5 | 1467.5 / 3174.3 / 221.5 / 588.9 / 0.0 | 5452.2 | 687.0 / 672.6 / 0.0 / 1210.4 / 763.3 / 408.9 | 1710.0 / 414.9 / 1295.0 | 31.4% | 61.6 / 57.2 / 21.6 / 35.4 | 1242.4 / 795.0 | 2819.6 / 2017.0 / 802.6 |
| 6 | 1496.9 / 3460.0 / 223.7 / 624.3 / 0.0 | 5804.8 | 718.7 / 697.4 / 0.0 / 1271.2 / 789.5 / 423.7 | 1904.2 / 466.5 / 1437.6 | 32.8% | 64.1 / 61.0 / −21.9 / 78.9 | 1383.8 / 809.8 | 2985.8 / 2129.3 / 856.5 |
| 7 | 1541.8 / 3719.5 / 228.2 / 655.5 / 0.0 | 6144.9 | 747.1 / 720.2 / 0.0 / 1327.3 / 811.1 / 436.3 | 2102.9 / 515.2 / 1587.7 | 34.2% | 66.4 / 64.5 / −22.4 / 131.6 | 1480.4 / 792.3 | 3200.5 / 2236.7 / 963.8 |
| 8 | 1595.7 / 3942.6 / 235.0 / 685.0 / 0.0 | 6458.3 | 782.8 / 746.7 / 0.0 / 1390.7 / 843.9 / 456.4 | 2237.9 / 548.3 / 1689.6 | 34.7% | 69.1 / 67.8 / −10.5 / 188.9 | 1512.5 / 740.4 | 3475.6 / 2334.6 / 1140.9 |
| 9 | 1651.6 / 4139.8 / 242.0 / 712.4 / 0.0 | 6745.8 | 814.7 / 771.5 / 0.0 / 1448.1 / 872.5 / 474.5 | 2364.6 / 579.3 / 1785.3 | 35.1% | 71.5 / 70.8 / −9.2 / 252.0 | 1543.2 / 690.9 | 3806.4 / 2423.3 / 1383.0 |
| 10 | 1709.4 / 4315.7 / 249.3 / 737.3 / 0.0 | 7011.7 | 843.5 / 794.2 / 0.0 / 1500.5 / 897.5 / 490.8 | 2485.1 / 608.9 / 1876.3 | 35.4% | 73.6 / 73.6 / −8.2 / 320.9 | 1563.6 / 640.2 | 4200.1 / 2504.3 / 1695.7 |

### D — Workflow Displacement

**$89.86 per share**, unfloored and floored. Revenue declines from its period-3 peak as replacements reach the installed base. Product and sales spending adjust after the decline. Renewal concessions, weaker advance billing and a lower subscription gross margin persist. Excess assets account for $41.82 per share of this going-concern value.

| P | Revenue by line | Sales | Costs | Earnings | EBIT margin | Investment | Owner CF / PV | Operating BS |
|---:|---|---:|---|---|---:|---|---|---|
| 1 | 1499.9 / 1894.3 / 238.1 / 414.8 / 0.0 | 4047.1 | 482.0 / 538.7 / 0.0 / 979.4 / 550.4 / 327.8 | 1168.9 / 268.5 / 900.3 | 28.9% | 49.4 / 38.4 / 1.0 / 18.2 | 892.1 / 815.9 | 2284.0 / 1627.2 / 656.8 |
| 2 | 1559.9 / 2102.7 / 242.9 / 443.9 / 0.0 | 4349.3 | 556.7 / 571.7 / 0.0 / 1069.9 / 611.1 / 350.1 | 1189.8 / 275.5 / 914.2 | 27.4% | 53.7 / 45.7 / 50.2 / 18.5 | 853.6 / 714.0 | 2387.5 / 1680.1 / 707.4 |
| 3 | 1575.5 / 2228.9 / 240.4 / 452.7 / 0.0 | 4497.5 | 616.3 / 582.3 / 0.0 / 1124.4 / 652.1 / 359.8 | 1162.6 / 273.9 / 888.7 | 25.9% | 56.2 / 51.7 / 64.8 / 18.0 | 810.4 / 620.0 | 2452.4 / 1674.7 / 777.7 |
| 4 | 1512.5 / 2228.9 / 228.4 / 439.2 / 0.0 | 4408.9 | 677.2 / 570.8 / 0.0 / 1102.2 / 654.7 / 363.7 | 1040.3 / 248.9 / 791.4 | 23.6% | 55.1 / 51.8 / 91.0 / 16.5 | 687.1 / 480.8 | 2455.3 / 1579.3 / 876.0 |
| 5 | 1436.8 / 2117.4 / 214.7 / 412.8 / 0.0 | 4181.8 | 710.9 / 545.9 / 0.0 / 1045.4 / 635.6 / 355.5 | 888.5 / 213.7 / 674.8 | 21.2% | 52.3 / 50.2 / 86.4 / 14.6 | 575.8 / 368.5 | 2416.0 / 1445.0 / 971.0 |
| 6 | 1393.7 / 2032.7 / 208.3 / 396.3 / 0.0 | 4031.0 | 711.0 / 526.0 / 0.0 / 991.6 / 592.6 / 332.6 | 877.3 / 214.9 / 662.4 | 21.8% | 47.4 / 45.3 / 39.1 / 39.8 | 585.5 / 342.6 | 2417.4 / 1369.5 / 1047.9 |
| 7 | 1393.7 / 2012.4 / 206.2 / 392.3 / 0.0 | 4004.6 | 732.3 / 520.7 / 0.0 / 969.1 / 568.7 / 320.4 | 893.5 / 218.9 / 674.6 | 22.3% | 44.1 / 42.0 / 39.6 / 66.1 | 570.9 / 305.6 | 2483.4 / 1331.8 / 1151.6 |
| 8 | 1407.7 / 2032.5 / 208.2 / 396.3 / 0.0 | 4044.7 | 745.4 / 522.9 / 0.0 / 962.6 / 564.9 / 320.9 | 928.0 / 227.4 / 700.6 | 22.9% | 41.8 / 40.4 / 7.9 / 95.1 | 599.0 / 293.2 | 2589.6 / 1336.5 / 1253.2 |
| 9 | 1435.8 / 2073.2 / 211.4 / 404.2 / 0.0 | 4124.5 | 766.1 / 529.4 / 0.0 / 965.1 / 566.4 / 324.5 | 973.0 / 238.4 / 734.6 | 23.6% | 39.9 / 39.2 / 9.2 / 127.3 | 598.8 / 268.1 | 2741.2 / 1352.2 / 1389.0 |
| 10 | 1464.5 / 2125.0 / 215.6 / 412.3 / 0.0 | 4217.4 | 789.7 / 536.8 / 0.0 / 970.0 / 569.3 / 329.0 | 1022.6 / 250.5 / 772.0 | 24.2% | 38.0 / 38.0 / 9.9 / 155.4 | 606.7 / 248.4 | 2925.6 / 1371.3 / 1554.3 |

### E — Horizontal CRM

**$178.36 per share**, unfloored and floored. Aspen reaches $712.5 million of period-10 revenue. The expense of building a horizontal sales and delivery operation makes the modeled middle case worth $5.27 per share less than A. This is an economic result under the stated cost assumptions. The successful-adoption path and its probability remain as specified in Weigh.

| P | Revenue by line | Sales | Costs | Earnings | EBIT margin | Investment | Owner CF / PV | Operating BS |
|---:|---|---:|---|---|---:|---|---|---|
| 1 | 1534.9 / 1922.2 / 240.0 / 421.2 / 0.0 | 4118.3 | 473.6 / 540.2 / 0.0 / 996.6 / 551.9 / 333.6 | 1222.4 / 281.4 / 941.0 | 29.7% | 49.4 / 39.1 / −24.2 / 37.1 | 938.4 / 858.3 | 2316.0 / 1664.8 / 651.1 |
| 2 | 1688.4 / 2229.8 / 254.4 / 467.5 / 9.0 | 4649.1 | 519.2 / 585.5 / 5.2 / 1129.7 / 639.2 / 367.3 | 1403.0 / 326.7 / 1076.3 | 30.2% | 56.3 / 47.7 / −22.8 / 44.2 | 1063.6 / 889.6 | 2504.1 / 1850.2 / 653.9 |
| 3 | 1840.3 / 2542.0 / 262.0 / 509.6 / 33.8 | 5187.7 | 560.9 / 621.2 / 16.9 / 1265.8 / 731.5 / 399.5 | 1592.0 / 378.1 / 1213.9 | 30.7% | 63.3 / 57.1 / −20.1 / 51.9 | 1188.4 / 909.1 | 2708.7 / 2037.3 / 671.4 |
| 4 | 1987.5 / 2859.7 / 264.6 / 550.4 / 82.5 | 5744.8 | 603.5 / 648.0 / 36.3 / 1367.3 / 815.8 / 425.1 | 1848.9 / 447.0 / 1401.9 | 32.2% | 70.9 / 66.1 / −18.0 / 58.9 | 1366.0 / 955.7 | 2934.1 / 2232.7 / 701.4 |
| 5 | 2126.7 / 3174.3 / 264.6 / 588.9 / 161.3 | 6315.8 | 641.4 / 670.0 / 61.3 / 1465.3 / 903.2 / 448.4 | 2126.2 / 516.9 / 1609.3 | 33.7% | 78.9 / 75.8 / −15.5 / 66.3 | 1561.6 / 999.2 | 3177.6 / 2432.6 / 745.0 |
| 6 | 2254.3 / 3460.0 / 269.9 / 624.3 / 270.0 | 6878.4 | 702.8 / 704.2 / 94.5 / 1561.4 / 969.9 / 484.9 | 2360.7 / 578.4 / 1782.3 | 34.3% | 84.3 / 82.5 / −15.0 / 122.1 | 1677.0 / 981.4 | 3465.5 / 2615.1 / 850.4 |
| 7 | 2372.6 / 3719.5 / 278.0 / 655.5 / 390.0 | 7415.6 | 761.5 / 737.5 / 124.8 / 1646.3 / 1030.8 / 519.1 | 2595.7 / 635.9 / 1959.7 | 35.0% | 89.0 / 89.0 / −10.9 / 188.7 | 1781.9 / 953.8 | 3814.1 / 2785.9 / 1028.2 |
| 8 | 2485.3 / 3942.6 / 287.8 / 685.0 / 513.8 | 7914.4 | 814.2 / 771.7 / 155.8 / 1746.4 / 1086.9 / 556.6 | 2782.7 / 681.8 / 2100.9 | 35.2% | 93.7 / 93.7 / −18.2 / 264.3 | 1854.8 / 908.0 | 4221.6 / 2947.3 / 1274.3 |
| 9 | 2590.9 / 4139.8 / 297.8 / 712.4 / 622.5 | 8363.4 | 863.8 / 804.8 / 178.5 / 1834.4 / 1134.6 / 591.0 | 2956.4 / 724.3 / 2232.1 | 35.3% | 97.6 / 97.6 / −14.7 / 347.8 | 1898.9 / 850.2 | 4697.2 / 3089.8 / 1607.4 |
| 10 | 2688.1 / 4315.7 / 308.3 / 737.3 / 712.5 | 8761.8 | 910.5 / 836.4 / 192.4 / 1910.1 / 1174.1 / 622.1 | 3116.3 / 763.5 / 2352.8 | 35.6% | 100.8 / 100.8 / −11.3 / 436.1 | 1928.0 / 789.4 | 5245.5 / 3213.3 / 2032.2 |

### F — Liquidity Failure

**$0.00 per share.** The conditional recovery schedule allocates realizable cash, investments, collections and asset-sale proceeds first to administration, operating claims and the liabilities that cause formal distress. The middle case assumes those claims exhaust realizable proceeds, leaving **$0** of common recovery before the model’s floor and **$0** after it. An unfloored estate surplus or deficiency cannot be quantified without the event, recoverable asset values, claim amounts and priorities. The going-concern excess-assets adjustment is already part of the realizable asset pool in this case. This recovery judgment is conditional on the failure described by Weigh and does not treat the liability as an existing disclosed claim. [Veeva, Q2 FY2027 Form 10-Q, balance sheet, Note 12 and Part II Item 1A, security and liability risks][q]

### Terminal and equity reconciliation

Period-11 owner cash flow equals net income less `(g / R) × NOPAT` plus `L` times that reinvestment. Period-11 NOPAT and net income coincide. The terminal value divides that owner cash flow by `r − g` and is discounted ten periods. Each going-concern equity value adds $6,883.869548 million of excess assets.

| ID | P10 sales growth | `g` | P11 sales | P11 EBIT | P11 NOPAT and net income | P11 net investment | P11 owner CF | Terminal value | PV P1–10 | PV terminal | Equity value | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.985% | 3.25% | 8,310.95 | 3,182.86 | 2,403.06 | 433.89 | 1,969.17 | 32,334.50 | 10,106.16 | 13,239.62 | 30,229.65 | 183.63 |
| B | 4.211% | 3.25% | 9,001.51 | 3,361.13 | 2,537.65 | 458.19 | 2,079.46 | 34,145.55 | 9,695.95 | 13,981.17 | 30,560.99 | 185.64 |
| C | 3.942% | 3.00% | 7,222.06 | 2,559.70 | 1,932.58 | 322.10 | 1,610.48 | 25,401.90 | 7,790.22 | 10,401.01 | 25,075.10 | 152.32 |
| D | 2.251% | 2.00% | 4,301.74 | 1,043.02 | 787.48 | 168.63 | 618.86 | 8,431.30 | 4,456.97 | 3,452.26 | 14,793.10 | 89.86 |
| E | 4.764% | 3.25% | 9,046.61 | 3,217.55 | 2,429.25 | 438.61 | 1,990.64 | 32,686.96 | 9,094.70 | 13,383.94 | 29,362.51 | 178.36 |

## Material assumptions and evidence

**Period 1 and starting balances, A–E.** FY2027 sales of **$3,684.500 million** use the midpoint of management’s $3,682–3,687 million range. The model uses **$1,810.911 million** of filed H1 sales and **$935.000 million** of estimated Q3 sales, the top of the range Veeva said it expected to meet or exceed. This leaves **$938.589 million** for Q4. Q3 subscription revenue of **$782 million** is management’s approximation. Q4 subscription revenue of **$795 million** is a judgment, versus $707.7 million a year earlier. The implied Q4 services figure of **$143.589 million** falls below the reported Q2 $161.199 million. This reflects project timing and the full-year guidance constraint. The model apportions both quarters using Q2 Commercial shares of **347.389 / 766.764** for subscriptions and **59.742 / 161.199** for services. Reconstructed FY2027 product sales are **1,399.728 / 1,674.211 / 227.234 / 383.327**, in schedule order. P1 takes **two-thirds of reconstructed Q4 FY2027** for December and January, plus **five-sixths of each FY2028 full-year line** for February through November. Monthly revenue by product is unavailable, so the model prorates evenly within each block. Management’s $1,640 million FY2027 non-GAAP EBIT, less filed H1 SBC and purchased amortization and two quarters at the Q2 run rate for each, implies **$1,095.141 million** of normalized FY2027 EBIT. P1 starts near that margin, with case-specific changes from mix, migration costs and new-product investment. [Veeva, Q2 FY2027 Form 8-K Exhibit 99.1, Financial Outlook and reconciliations][guide] · [Veeva, November 2026 Form 8-K, Item 2.02 and guidance slide][nov] · [Veeva, Q2 FY2027 Form 10-Q, Note 14 and GAAP reconciliation][q] · [Veeva, FY2026 results, Q4 subscription revenue][q4]

**Cash and funding, A–E.** July cash and investments were **$7,242.947 million**. The November estimate adds **$262.188 million** of operating cash, subtracts **$14.028 million** of cash capex and subtracts **$347.889 million** of net equity financing outflows. For operating cash and capex, the bridge takes the prior-year Q3 and one-third of Q4, scaled by the corresponding current/prior revenue ratios. The prior inputs were Q3 operating cash **$192.787 million**, nine-month and full-year operating cash **$1,308.378 million and $1,415.225 million**, nine-month, H1 and full-year capex **$22.102 million, $12.213 million and $29.131 million**, and Q3/Q4 sales **$811.236 million/$835.951 million**. The equity outflow applies four months of the latest six-month pace from **$472.673 million** of buybacks and **$66.304 million** of equity withholding, offset by **$17.143 million** of option proceeds. This is an estimate of cash movement, including any cash-related compensation effects before valuation. The diluted share denominator remains the Research proxy. Unknown acquisitions and portfolio marks in the bridge are set to zero. Minimum operating cash is one month of trailing cash operating costs, **$157.347 million**, calculated as `(3,458.098 − 1,034.859 − 494.589 − 40.482) / 12`. The model excludes all **$102 million** held outside the U.S. as a conservative cap on trapped cash. The filing indicates that only selected jurisdictions treat cash as indefinitely reinvested and gives no separate amount. Using July balances without the cash bridge would add about **$0.61 per share** to each going concern. [Veeva, Q2 FY2027 Form 10-Q, balance sheet, cash flows and Item 2, Liquidity][q] · [Veeva, FY2026 Q3 Form 10-Q, cash flows and statements of income][q3old] · [Veeva, FY2026 Form 10-K, pp. 57 and 59][k]

**Operating balance sheet and owner cash flow, A–E.** Latest invested capital is **$7,431.449 million** of book equity plus zero funded debt, less **$7,242.947 million** of liquid assets, plus **$157.347 million** of minimum operating cash. Office leases are operating because rent is already in costs. The model carries **$129.320 million** of lease assets and **$151.695 million** of lease liabilities at their opening levels as an approximation. Trade payables, compensation accruals and deferred revenue are operating funding. Income tax payable, deferred tax liabilities and other long-term liabilities are operating, with July balances carried at **$3.018 million, $2.056 million and $33.708 million**, respectively. The filing shows no separate funded pension obligation. Restricted cash of **$2.309 million** is excluded. No funded debt is available to refinance in the opening data, and `L × net investment` is zero in each case. Debt interest is zero, and no shortage calls for an owner contribution. [Veeva, Q2 FY2027 Form 10-Q, balance sheet, cash flow statement and Notes 9–10][q] · [Veeva, FY2026 Form 10-K, Notes 9 and 16, leases and employee benefit plans][k]

The opening November operating balance sheet interpolates one-third of the way from October 2025 to January 2026 and scales the result by **3,684.500 / 3,195.311**. It opens with **$917.066 million** of noncash operating current assets, **$131.112 million** of trade and accrual liabilities and **$1,204.505 million** of deferred revenue. Productive long-lived assets and deferred commissions open at **$714.651 million**, from the July **$79.483 million** PP&E, **$492.991 million** goodwill, **$55.647 million** intangibles, **$60.470 million** other long-term assets and **$27.835 million** deferred costs, less restricted cash, plus bridge capex less one-third of trailing D&A. The opening operating balance is **$2,186.634 million of assets = $1,526.094 million of liabilities + $660.541 million of equity**. Thereafter, minimum cash scales with sales at **4.2705%**, and trade accounts retain their opening share of trade plus deferred revenue. Annual WC investment is the change in minimum cash plus noncash operating current assets less trade accounts and deferred revenue. Long-lived assets and deferred commissions roll by capex less D&A plus other reinvestment. Book equity rolls by book profit less owner cash distributions. Normalized net income uses cash taxes and leaves SBC fully expensed. This operating balance sheet excludes the separately valued excess portfolio. [Veeva, FY2026 Q3 Form 10-Q, balance sheet][q3old] · [Veeva, FY2026 Form 10-K, p. 56][k] · [Veeva, Q2 FY2027 Form 10-Q, pp. 4 and 7][q]

**Tax, A–E.** The normalized provision rates before use of carryforwards are **24.0%, 24.0%, 24.25%**, then **24.5%**. The U.S. federal statutory rate is **21%**. Research’s effective rates were **23.55% trailing, 23.91% FY2026, 22.32% FY2025 and 10.60% FY2024**, and cash taxes paid were **$254.825 million trailing** and **$229.965 million FY2026**. Differences reflect timing, credits and equity effects, including restored domestic R&D expensing. The model applies **$12/$10/$8/$6/$4 million** of incremental cash credits in P1–P5, with zero thereafter. The **$40 million** total is a judgment below the **$82 million** disclosed California R&D credit carryforward and allows for utilization limits and the valuation allowance. The **$13 million** state NOL receives no separate incremental value, given its jurisdictional restrictions and small tax effect. The opening **$268.250 million** deferred tax asset rolls down by the modeled credit use. The residual is held fixed in the operating balance sheet and is given no separate cash benefit. This avoids treating book deferred tax assets as cash or extrapolating the FY2024 tax outcome. [Veeva, FY2026 Form 10-K, cash flows and Note 7, rate reconciliation and carryforwards][k] · [Veeva, Q2 FY2027 Form 10-Q, Note 7 and cash flows][q]

**Revenue drivers.** These are modeled net revenue growth judgments, in percent. The first input is FY2028 versus reconstructed FY2027, used in the P1 stub. Each subsequent input applies to the preceding modeled annual period. Veeva identifies expansion at existing customers as the main historical subscription driver, with a smaller contribution from inflation-linked pricing. The disclosures do not support separate numerical seat, churn, module and price forecasts. Contract termination rights and the small disclosed noncancellable backlog beyond one year limit the amount of growth that can be attributed to contracted orders. [Veeva, FY2026 Form 10-K, Item 7, growth drivers, and Note 8, remaining performance obligations][k]

| Outcomes | Revenue line | Growth inputs in order | Evidence and rationale |
|---|---|---|---|
| A, B, E | Commercial subscriptions | 11 / 10 / 9 / 8 / 7 / 6 / 5.25 / 4.75 / 4.25 / 3.75 | Customer migrations and Commercial data attachment sustain near-term growth. A more mature installed base reduces additions later. [Veeva, Investor Day, CRM Leadership][idcrm] · [Veeva, Servier OpenData selection, customer statement][servier] |
| A, B, C, E | Development and Quality subscriptions | 17 / 16 / 14 / 12.5 / 11 / 9 / 7.5 / 6 / 5 / 4.25 | Recent growth supports the initial step. Module adoption and CRO distribution support intermediate growth, then larger installed-base comparisons and competition slow it. [Veeva, Q2 FY2027 Form 10-Q, Note 14][q] · [Veeva, Investor Day, product adoption][idattach] · [IQVIA, clinical operations selection, opening paragraphs][iq] |
| A, E | Commercial / Development and Quality services | 8 / 6 / 3 / 1 / 0 / 2 / 3 / 3.5 / 3.5 / 3.5 **and** 13 / 11 / 9 / 8 / 7 / 6 / 5 / 4.5 / 4 / 3.5 | Commercial migration projects taper. Development implementation and consulting continue with added modules. [Veeva, Investor Day, services mix and commentary][idservices] |
| B | Commercial / Development and Quality services | 7 / 4 / 1 / −1 / −1 / 1 / 2.5 / 3 / 3.25 / 3.5 **and** 12 / 9 / 7 / 5 / 4 / 4 / 4 / 4 / 3.75 / 3.5 | Agents reduce some implementation and outsourced work hours. Paid agent capacity appears in the separate new line. [Veeva, Falcon Safety, interoperable workflow scope][falcon] · [Veeva, Copli acquisition and Falcon MLR launch][copli] |
| C | Commercial subscriptions / services | 8 / 4 / 0 / −4 / −2 / 2 / 3 / 3.5 / 3.5 / 3.5 **and** 7 / 3 / −2 / −5 / −3 / 1 / 2 / 3 / 3 / 3 | Rival wins and price concessions concentrate around the September 2030 cutover and subsequent renewals. Retained content, data and CRM stabilize. Development and Quality services follow A. [Veeva, FY2026 Form 10-K, Item 1A, Salesforce wind-down terms][k] · [Salesforce, AstraZeneca global selection, opening paragraphs][az] |
| D | Commercial / Development and Quality subscriptions | 8 / 4 / 1 / −4 / −5 / −3 / 0 / 1 / 2 / 2 **and** 15 / 11 / 6 / 0 / −5 / −4 / −1 / 1 / 2 / 2.5 | Initial renewals defer the impact. Replacements spread as customers move validated workflows. The retained portfolio eventually stabilizes. [Medidata and Worldwide Clinical Trials, competing platform deployment][med] · [Honeywell, TrackWise Digital AI release, commercial availability][hon] |
| D | Commercial / Development and Quality services | 7 / 2 / −1 / −5 / −6 / −3 / −1 / 1 / 1.5 / 2 **and** 11 / 7 / 2 / −3 / −6 / −4 / −1 / 1 / 2 / 2 | Fewer new deployments and loss of implementation work follow the subscription deterioration. [Veeva, FY2026 Form 10-K, Item 7, services economics][k] · [Medidata and Worldwide Clinical Trials, deployment scope][med] |
| B | Falcon | **$0.8 million** per annual contract equivalent × **20 / 65 / 150 / 290 / 450 / 600 / 740 / 850 / 930 / 990** | Judgment for paid workflow bundles, which can include multiple contracts with the same customer. Existing early adopters and cross-platform safety support a ramp. ServiceNow’s reported AI annual contract value establishes a paid enterprise precedent. Actual Veeva contract economics are undisclosed. [Veeva, Falcon Safety announcement][falcon] · [Veeva, Investor Day, agent licensing][idai] · [ServiceNow, Q2 2026 results, AI contract value][now] |
| E | Aspen | **$0.75 million** per annual contract equivalent × **0 / 12 / 45 / 110 / 215 / 360 / 520 / 685 / 830 / 950** | Judgment conditional on a successful enterprise launch. Early users precede paid rollout and distribution. Incumbent breadth limits pricing power. [Veeva, Investor Day, Next Generation Enterprise CRM Platform][idaspen] · [Salesforce, Sales Cloud, product capabilities][sf] |

**Margins and reinvestment ratios.** The anchors below apply to periods **1 / 3 / 5 / 7 / 10**, with linear interpolation in intervening periods. Each cell uses percent. Gross margins apply to their respective revenue lines. Expenses and reinvestment ratios apply to total sales. GAAP historical subscription gross margins were **84.72%, 85.86% and 86.48%** in FY2024–26, and services gross margins were **16.31%, 18.49% and 18.00%**. Normalized EBIT margins were approximately **18.2%, 25.4% and 29.6%**, excluding the disclosed settlement expenses from FY2025–26. FY2026 R&D and sales and marketing were about **24.0% and 13.4% of sales**, and G&A excluding settlement expense was about **8.5%**. Trailing SBC of **14.30% of sales** is included in the historical expenses used to anchor the forecast. The scenario cost ratios remain inclusive of compensation, with no SBC addback. Management’s focus on product development supports slower leverage in R&D than in implementation or overhead, and its non-GAAP profitability floor uses a different expense definition from this model. [Veeva, FY2026 Form 10-K, pp. 57 and 59 and Item 7 reconciliation][k] · [Veeva, Q2 FY2027 Form 10-Q, Item 2, operating expenses and cloud and data costs][q] · [Veeva, Investor Day, services mix, 2030 goal and product investment][idservices] · [Veeva, Investor Day, investment and cost allocation discussion][idcost]

| ID | Core subscription gross margin | Core services gross margin | New-line gross margin | R&D % | Sales and marketing % | G&A % |
|---|---|---|---|---|---|---|
| A | 86.3 / 87.3 / 88 / 87.6 / 87 | 18.5 / 20 / 22 / 21 / 20 | — | 23.7 / 22.2 / 20.8 / 20.8 / 21 | 13.1 / 12.3 / 11.4 / 11.7 / 12 | 8 / 7.3 / 6.6 / 6.8 / 7 |
| B | 86.2 / 87 / 87.8 / 87.6 / 87 | 18.3 / 19 / 20.5 / 20.5 / 20 | 50 / 60 / 69 / 73 / 73 | 24.4 / 24.2 / 22.9 / 22.4 / 22 | 13.3 / 13.2 / 12.4 / 12.3 / 12.3 | 8.1 / 7.5 / 6.9 / 6.8 / 7 |
| C | 85.8 / 85.7 / 85.2 / 85.8 / 86 | 17.8 / 18 / 17 / 18.5 / 19.5 | — | 23.9 / 23.1 / 22.2 / 21.6 / 21.4 | 13.6 / 13.9 / 14 / 13.2 / 12.8 | 8 / 7.6 / 7.5 / 7.1 / 7 |
| D | 85.8 / 83.8 / 80 / 78.5 / 78 | 17.5 / 16 / 13 / 13 / 14.5 | — | 24.2 / 25 / 25 / 24.2 / 23 | 13.6 / 14.5 / 15.2 / 14.2 / 13.5 | 8.1 / 8 / 8.5 / 8 / 7.8 |
| E | 86.3 / 87.2 / 87.9 / 87.5 / 87 | 18.3 / 19.5 / 21.5 / 21 / 20 | 35 / 50 / 62 / 68 / 73 | 24.2 / 24.4 / 23.2 / 22.2 / 21.8 | 13.4 / 14.1 / 14.3 / 13.9 / 13.4 | 8.1 / 7.7 / 7.1 / 7 / 7.1 |

A’s margin initially benefits from subscription mix and reuse across customers. Its post-P5 fade allows for competition and continued product spending. B’s recovery follows reuse of agent deployments, with a separate cost of inference and human oversight. C maintains elevated retention and sales costs until lost accounts and contract terms settle. D carries hosting, validation and support costs through revenue losses and recovers margin through cost reductions. E funds a separate horizontal sales and engineering effort. Its 73% mature Aspen gross margin and incremental sales expense reflect the absence of a proven distribution or pricing advantage. These margins are judgments based on Veeva’s expense base and the competitive mechanisms, with no observed standalone margin for Falcon or Aspen. [Veeva, Q2 FY2027 Form 10-Q, Item 2 and Part II Item 1A][q] · [Veeva, Investor Day, Agentic Labor and Aspen slides][idai] · [Veeva, Investor Day, Aspen platform][idaspen] · [Salesforce, Sales Cloud capabilities][sf]

| ID | Noncash operating current assets % | Trade liabilities plus deferred revenue % | Capex % | D&A % | Ordinary other reinvestment % |
|---|---|---|---|---|---|
| A | 24.5 / 24 / 23.5 / 23.5 / 23.5 | 36 / 36 / 36 / 35.5 / 35 | 0.85 / 0.9 / 0.95 / 1 / 1.05 | 1.2 / 1.15 / 1.1 / 1.08 / 1.05 | 0.7 / 0.65 / 0.6 / 0.6 / 0.6 |
| B | 24.5 / 24.8 / 24.8 / 24 / 24 | 35.8 / 35.5 / 35.5 / 35.5 / 35 | 1 / 1.15 / 1.25 / 1.25 / 1.2 | 1.22 / 1.25 / 1.3 / 1.3 / 1.2 | 1.2 / 1.4 / 1.2 / 1 / 0.9 |
| C | 24.7 / 25.2 / 25.5 / 25 / 24.8 | 35.5 / 34.5 / 33.5 / 33.3 / 33 | 0.9 / 1 / 1.05 / 1.05 / 1.05 | 1.2 / 1.15 / 1.13 / 1.08 / 1.05 | 0.7 / 0.7 / 0.65 / 0.6 / 0.5 |
| D | 24.8 / 25.5 / 26.5 / 27 / 27 | 35.5 / 33 / 30 / 28.5 / 28 | 0.95 / 1.15 / 1.2 / 1.05 / 0.9 | 1.22 / 1.25 / 1.25 / 1.1 / 0.9 | 0.45 / 0.4 / 0.35 / 0.35 / 0.35 |
| E | 24.6 / 25 / 25.5 / 25.5 / 25.3 | 35.8 / 35.6 / 35.5 / 35 / 34.5 | 0.95 / 1.1 / 1.2 / 1.2 / 1.15 | 1.2 / 1.22 / 1.25 / 1.2 / 1.15 | 0.9 / 1 / 1.05 / 0.95 / 0.85 |

Trailing capex of **$26.691 million**, D&A of **$40.482 million**, net commission investment of **$1.936 million**, and acquisition outflow of **$81.833 million** anchor reinvestment. The capex proxy uses the long-term asset purchases line because Veeva does not report a standalone internal-use software addition series. Ordinary other reinvestment covers net commission investment and recurring cash investment in acquired capabilities, with higher allowances for B and E. Guidewire is an example of a vertical software company that separately reports capitalized cloud software investment. Veeva’s expensed R&D is already in EBIT. For P6–P10, the model phases in additional cash to develop or acquire productive capabilities beyond the ordinary allowance. The amounts scale from one-fifth of the gap in P6 to full funding in P10, so P10 net investment reaches `(g / R) × P10 NOPAT` in all five base forecasts. This is a material economic reinvestment judgment. Its size exceeds Veeva’s recent recurring cash investment relative to sales and reflects the cost of replacing and expanding a mature product base. The P10 capital-spending ratios equal D&A and range from **0.90% to 1.20% of sales**. The other-investment line carries the remaining growth burden. [Veeva, FY2026 Form 10-K, cash flows and Note 1, Internal-Use Software][k] · [Veeva, Q2 FY2027 Form 10-Q, cash flows and Notes 2 and 4][q] · [Guidewire, FY2026 Form 10-K, consolidated cash flows and Note 1, capitalized cloud development][gw]

**Long-run growth and return.** The FOMC’s September 2026 longer-run medians were **2.0% real GDP growth and 2.0% PCE inflation**. The selected perpetual rates allow for maturity, competition and a diversified geographic mix. A, B and E use **3.25%**, C uses **3.00%** with weaker Commercial pricing, and D uses **2.00%** after core displacement. P10 growth is within about two percentage points of `g` in all cases. The benchmark for the moated cases is Damodaran’s January 2026 U.S. system and application software return-on-capital measure of **50.17%**. Veeva’s historical FY2026 normalized book ROIC is **89.24%**, calculated as settlement-adjusted EBIT **$946.996 million** after the FY2026 **23.91%** effective rate, over average FY2025/FY2026 book invested capital of **$807.489 million**. The two year-end balances are **$813.684 million and $801.294 million**, using equity less gross liquid assets plus one month of cash operating costs. Advance billing and expensed software development make the book denominator small. The **18.00%** incremental return used where the regulated-workflow moat survives is a judgment below both historical observations, with no independent premium for Falcon or Aspen. [Federal Reserve, September 16, 2026 Summary of Economic Projections, Table 1, longer-run medians][fed] · [Aswath Damodaran, Margins and ROC, January 2026 U.S. System & Application Software row][roc] · [Veeva, FY2026 Form 10-K, balance sheet, income statement, Note 7 and Item 7 reconciliation][k]

**Sensitivity method.** Rate sensitivity changes `r` to **8.34%** and **10.34%** and holds explicit operating cash flows fixed. D uses the changed `r` for terminal `R`, consistent with the no-moat rule. The borrowing sensitivity independently sets new advances to zero. The pre-fade sensitivity holds period-5 aggregate EBIT margin, capex-to-sales, D&A-to-sales and operating working-capital balance ratios from P6 onward. It keeps forecast revenue and explicit other cash reinvestment fixed and recalculates terminal owner cash flow using the held margin. C, D and E have lower held-ratio values because period 5 precedes their modeled cost recovery. The forecast results are most sensitive to the discount rate and to whether the regulated-workflow barrier survives.

[treasury]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[erp]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[q]: https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm
[k]: https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm
[guide]: https://www.sec.gov/Archives/edgar/data/1393052/000139305226000032/veev-20260731xex991.htm
[nov]: https://www.sec.gov/Archives/edgar/data/1393052/000139305226000039/a2026veevainvestordayexv.htm
[q3old]: https://www.sec.gov/Archives/edgar/data/1393052/000139305225000078/veev-20251031.htm
[q4]: https://www.sec.gov/Archives/edgar/data/1393052/000139305226000007/veev-20260131q426xex991.htm
[idcrm]: https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf#page=19
[idai]: https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf#page=27
[idaspen]: https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf#page=35
[idservices]: https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf#page=47
[idcost]: https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf#page=52
[idattach]: https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf#page=57
[iq]: https://www.iqvia.com/newsroom/2026/10/iqvia-selects-veeva-clinical-operations-applications
[servier]: https://ir.veeva.com/news/news-details/2026/Servier-Adopts-Veeva-OpenData-Globally-to-Scale-AI/default.aspx
[az]: https://investor.salesforce.com/news/news-details/2025/Salesforces-Agentforce-Life-Sciences-Selected-by-AstraZeneca-as-Its-Unified-Global-Platform-to-Help-Transform-Customer-Engagement/default.aspx
[sf]: https://www.salesforce.com/sales/cloud/
[med]: https://www.medidata.com/en/about-us/news-and-press/worldwide-clinical-trials-and-medidata-announce-strategic-partnership-to-embed-medidata-ai-across-the-full-trial-lifecycle-bolstering-study-execution-and-delivery-excellence/
[hon]: https://www.honeywell.com/us/en/news/press-releases/2026/10/honeywell-technologies-introduces-agentic-ai-functionality-for-life-sciences-manufacturers
[falcon]: https://ir.veeva.com/news/news-details/2026/Veeva-Falcon-Safety-to-Work-with-All-E2B-Compliant-Safety-Systems-Across-Any-Intake-Channels/default.aspx
[copli]: https://ir.veeva.com/news/news-details/2026/Veeva-Acquires-Copli-Launches-Veeva-Falcon-MLR-to-Accelerate-Content-Review/default.aspx
[now]: https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Second-Quarter-2026-Financial-Results/default.aspx
[gw]: https://www.sec.gov/Archives/edgar/data/1528396/000152839626000046/gwre-20260731.htm
[fed]: https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm
[roc]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html

## Persistence

Common reference rates are **`r = 9.34%`** and **Veeva FY2026 normalized book ROIC = 89.24%**. Reinvestment is stated as a share of P11 NOPAT.

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` and reinvestment share | Benchmark or peer for `R` |
|---|---:|---|---|---|---|
| A | 38.30% | 87% core subscription gross margin, a subscription-heavy mix and ongoing R&D at 21% of sales | Validated Development and Quality systems of record, with narrower captivity in migrated CRM | **18.00%** · **18.06%** reinvested | Damodaran, U.S. system and application software **50.17%** historical return on capital. [January 2026 industry row][roc] |
| B | 37.34% | 73% agent gross margin alongside stronger core subscriptions, with continuing oversight, cloud and product costs | Validated workflows in the core. Embedded agents benefit from the existing moat. | **18.00%** · **18.06%** reinvested | Same software benchmark. The model assigns no separate excess return to standalone agents. [Damodaran, January 2026 industry row][roc] |
| C | 35.44% | Larger Development and Quality mix after Commercial concessions, with persistent selling and retention costs | Validated Development and Quality systems of record | **18.00%** · **16.67%** reinvested | Same software benchmark. The protected Development and Quality group is large enough to carry the consolidated return. [Damodaran, January 2026 industry row][roc] |
| D | 24.25% | 78% core subscription gross margin and partial expense resizing after price and volume losses | None after displacement | **9.34%** · **21.41%** reinvested | None |
| E | 35.57% | Recurring core contribution alongside 73% Aspen gross margin and higher distribution and engineering costs | Validated Development and Quality systems of record in the core. Aspen earns no incremental moat premium. | **18.00%** · **18.06%** reinvested | Same software benchmark for the core, which supplies most of sales and profit. [Damodaran, January 2026 industry row][roc] |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $211.80 | $163.38 | $183.63 | $188.43 |
| B | $215.18 | $164.46 | $185.64 | $182.63 |
| C | $173.74 | $136.75 | $152.32 | $142.87 |
| D | $95.74 | $85.15 | $89.86 | $86.87 |
| E | $206.55 | $158.16 | $178.36 | $173.05 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Suite Expansion | 0.45 | $183.63 |
| B | Labor Automation | 0.15 | $185.64 |
| C | Commercial Fragmentation | 0.25 | $152.32 |
| D | Workflow Displacement | 0.09 | $89.86 |
| E | Horizontal CRM | 0.05 | $178.36 |
| F | Liquidity Failure | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$165.57** |