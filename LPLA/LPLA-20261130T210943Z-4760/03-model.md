**Constants** | Valuation date **2026-11-30** | **r = 0.0493 + 0.0441 = 0.0934** without rounding | U.S. Treasury nominal 10-year par yield **0.0493**, November 30, 2026 | Damodaran U.S. implied ERP, trailing 12 months with adjusted payout, **0.0441**, November 1, 2026 | **78.178413 million** diluted shares | **$112.759 million** excess assets | **L = 7,802.917 / 13,502.476 = 0.5778878629371383441081472761** | USD millions except rates and USD per share. [U.S. Treasury, Daily Treasury Par Yield Curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 reading](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [LPL, September 2026 Form 10-Q, cover, financial condition, liquidity and Note 13](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

## Outcome schedules

**Probability-weighted value is $316.03 per diluted share.** The four going-concern outcomes use the same discount rate and share count. Model periods end November 30, 2027 through November 30, 2036. Cash arrives at period end. All sources were retrieved November 30, 2026. Forecast values are judgments or calculations from those judgments. Both PowerShell scripts ran successfully, and the DCF verified the balance sheet each year in every case and sensitivity. [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261130T210943Z-4760/workings/03-model-dcf.ps1) · [03-model-benchmarks.ps1](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261130T210943Z-4760/workings/03-model-benchmarks.ps1)

LPL reports one segment. **Other revenue** comprises sponsor and recordkeeping fees, service and transaction fees, operating interest and miscellaneous revenue, plus incremental practice revenue in D. **Gross** is revenue less advisor payouts and clearing expense. EBIT also deducts core G&A, promotion and ordinary regulatory costs, transition-assistance loan amortization, SBC, D&A and D’s local practice costs. **NI** is normalized net income to common after opening-debt interest and modeled cash taxes. [LPL, September 2026 Form 10-Q, consolidated income statement, MD&A expense reconciliation and Note 16](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

In the cash schedules, **ΔWC** excludes advisor loans. **Other investment** includes net advisor-loan asset growth, recurring acquisition spending, any practice purchases net of handoff proceeds, and incremental December conversion cash costs. **Operating capital** is ending working capital and loans, PPE, acquired assets, and a constant $924.717 million of other net operating assets. Acquired assets include goodwill, acquired intangibles and D’s incremental owned practices. Ending debt plus ending operating book equity equals operating capital before display rounding.

### A · Platform Holds · $366.49 per share

Advisory volume and the revenue benefit of converting Commonwealth lift earnings early. Revenue growth falls from 9.02% in period 1, measured against the November trailing revenue proxy, to 3.60% in period 10. Core G&A grows more slowly than revenue, while competitive payouts and software and acquisition amortization keep the operating margin near its starting level. Period-10 margin is **12.37%**. The unfloored and floored values are both **$366.49**.

| P | Advisory | Commission | Sweep | Other revenue | Revenue | Gross | Core G&A | SBC | EBIT | Margin % | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12276.5 | 5143.4 | 2043.0 | 3213.2 | 22676.1 | 7060.2 | 2264.5 | 96.0 | 2851.6 | 12.6 | 482.8 | 613.5 | 1755.3 |
| 2 | 13404.4 | 5298.5 | 2063.3 | 3429.8 | 24196.0 | 7456.3 | 2368.8 | 102.8 | 3067.1 | 12.7 | 513.4 | 661.6 | 1892.1 |
| 3 | 14513.2 | 5463.0 | 2126.5 | 3607.2 | 25709.9 | 7831.1 | 2479.9 | 109.3 | 3243.2 | 12.6 | 538.9 | 703.1 | 2001.2 |
| 4 | 15593.1 | 5627.1 | 2187.2 | 3779.1 | 27186.5 | 8194.6 | 2588.1 | 115.5 | 3412.6 | 12.6 | 564.1 | 740.6 | 2107.9 |
| 5 | 16624.0 | 5790.4 | 2244.9 | 3943.2 | 28602.5 | 8541.9 | 2692.3 | 121.6 | 3597.5 | 12.6 | 588.4 | 782.4 | 2226.7 |
| 6 | 17626.3 | 5962.5 | 2321.6 | 4129.6 | 30039.9 | 8920.6 | 2796.0 | 127.7 | 3768.5 | 12.5 | 612.3 | 820.6 | 2335.6 |
| 7 | 18597.5 | 6137.2 | 2398.9 | 4311.9 | 31445.5 | 9292.1 | 2899.3 | 133.6 | 3931.9 | 12.5 | 637.0 | 856.7 | 2438.2 |
| 8 | 19525.8 | 6314.6 | 2476.9 | 4488.6 | 32806.0 | 9653.5 | 3001.7 | 139.4 | 4088.1 | 12.5 | 662.1 | 890.8 | 2535.2 |
| 9 | 20399.1 | 6494.6 | 2555.4 | 4658.3 | 34107.5 | 10002.2 | 3102.9 | 145.0 | 4235.5 | 12.4 | 687.5 | 922.5 | 2625.5 |
| 10 | 21205.7 | 6677.1 | 2634.4 | 4819.5 | 35336.6 | 10335.2 | 3202.6 | 150.2 | 4372.4 | 12.4 | 713.0 | 951.5 | 2708.0 |

| P | D&A | Capex | ΔWC | Other investment | Net borrowing | Owner cash flow | WC and loans | PPE | Acquired assets | Operating capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 804.7 | 901.2 | 146.3 | 662.3 | 523.1 | 1373.3 | 5188.0 | 2060.4 | 6184.5 | 14357.6 | 8776.5 | 5581.1 |
| 2 | 865.1 | 871.1 | 118.6 | 629.1 | 435.5 | 1574.0 | 5621.1 | 2360.4 | 6205.0 | 15111.2 | 9212.0 | 5899.3 |
| 3 | 914.6 | 891.3 | 116.6 | 651.3 | 430.3 | 1686.9 | 6046.1 | 2639.8 | 6245.2 | 15855.8 | 9642.3 | 6213.6 |
| 4 | 968.3 | 906.2 | 112.2 | 670.6 | 416.5 | 1803.7 | 6457.4 | 2893.5 | 6300.9 | 16576.6 | 10058.8 | 6517.8 |
| 5 | 1000.8 | 915.3 | 106.2 | 686.5 | 408.6 | 1928.2 | 6849.6 | 3116.6 | 6392.7 | 17283.7 | 10467.4 | 6816.3 |
| 6 | 1053.8 | 952.3 | 107.5 | 724.0 | 421.8 | 2027.5 | 7239.5 | 3340.1 | 6509.2 | 18013.6 | 10889.2 | 7124.4 |
| 7 | 1110.3 | 987.4 | 104.9 | 761.0 | 429.3 | 2124.6 | 7621.1 | 3562.8 | 6647.9 | 18756.5 | 11318.6 | 7438.0 |
| 8 | 1167.8 | 1020.3 | 101.2 | 797.2 | 433.9 | 2218.3 | 7991.3 | 3783.2 | 6808.1 | 19507.4 | 11752.4 | 7754.9 |
| 9 | 1226.1 | 1050.5 | 96.6 | 832.2 | 435.2 | 2307.6 | 8347.1 | 4000.1 | 6988.5 | 20260.5 | 12187.7 | 8072.8 |
| 10 | 1284.9 | 1077.8 | 91.0 | 865.7 | 433.2 | 2391.6 | 8685.4 | 4212.2 | 7187.8 | 21010.1 | 12620.8 | 8389.2 |

### B · Sweep Reset · $298.63 per share

Client cash balances grow faster than in A as pricing becomes more competitive. The yield reduction lowers sweep revenue and absolute EBIT in period 2. The advisor base remains intact, so later advisory flows and slower overhead growth recover some margin. Revenue growth slows from 8.13% to 3.43%, and period-10 margin reaches **11.03%**. The unfloored and floored values are both **$298.63**.

| P | Advisory | Commission | Sweep | Other revenue | Revenue | Gross | Core G&A | SBC | EBIT | Margin % | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12246.4 | 5126.8 | 1912.7 | 3206.0 | 22491.9 | 6917.0 | 2301.6 | 95.3 | 2647.7 | 11.8 | 482.8 | 560.5 | 1604.4 |
| 2 | 13334.5 | 5282.0 | 1661.4 | 3405.7 | 23683.6 | 7001.6 | 2411.0 | 100.7 | 2540.2 | 10.7 | 511.7 | 525.0 | 1503.5 |
| 3 | 14430.4 | 5445.0 | 1717.6 | 3577.9 | 25170.9 | 7360.3 | 2522.7 | 107.0 | 2702.6 | 10.7 | 534.7 | 563.6 | 1604.2 |
| 4 | 15482.2 | 5605.8 | 1761.2 | 3743.2 | 26592.5 | 7694.5 | 2629.4 | 113.0 | 2849.8 | 10.7 | 558.1 | 595.8 | 1695.8 |
| 5 | 16466.9 | 5763.7 | 1790.9 | 3899.4 | 27921.0 | 7998.3 | 2730.2 | 118.7 | 3003.3 | 10.8 | 580.5 | 629.9 | 1792.8 |
| 6 | 17412.0 | 5928.0 | 1870.1 | 4078.1 | 29288.1 | 8366.8 | 2829.9 | 124.5 | 3175.9 | 10.8 | 602.2 | 669.2 | 1904.5 |
| 7 | 18324.5 | 6092.2 | 1948.2 | 4251.8 | 30616.7 | 8725.6 | 2928.8 | 130.1 | 3340.1 | 10.9 | 624.4 | 706.1 | 2009.6 |
| 8 | 19193.4 | 6256.1 | 2024.9 | 4419.1 | 31893.5 | 9071.6 | 3026.4 | 135.5 | 3496.2 | 11.0 | 646.6 | 740.9 | 2108.7 |
| 9 | 20007.8 | 6419.4 | 2099.8 | 4578.5 | 33105.5 | 9401.7 | 3122.4 | 140.7 | 3642.2 | 11.0 | 668.6 | 773.1 | 2200.5 |
| 10 | 20757.0 | 6581.7 | 2172.5 | 4728.7 | 34239.8 | 9713.0 | 3216.5 | 145.5 | 3776.5 | 11.0 | 690.3 | 802.4 | 2283.8 |

| P | D&A | Capex | ΔWC | Other investment | Net borrowing | Owner cash flow | WC and loans | PPE | Acquired assets | Operating capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 806.7 | 914.6 | 135.4 | 612.3 | 494.4 | 1243.3 | 5174.4 | 2071.8 | 6137.2 | 14308.1 | 8747.8 | 5560.2 |
| 2 | 860.3 | 876.3 | 95.3 | 568.4 | 392.8 | 1216.5 | 5577.6 | 2379.7 | 6105.8 | 14987.8 | 9140.7 | 5847.2 |
| 3 | 906.3 | 897.8 | 117.5 | 583.1 | 400.0 | 1312.0 | 5997.2 | 2669.1 | 6088.9 | 15680.0 | 9540.6 | 6139.3 |
| 4 | 955.3 | 913.0 | 110.9 | 593.9 | 382.8 | 1416.2 | 6400.6 | 2935.1 | 6082.1 | 16342.4 | 9923.5 | 6419.0 |
| 5 | 981.9 | 921.4 | 102.3 | 600.3 | 371.1 | 1521.8 | 6782.1 | 3172.4 | 6105.4 | 16984.5 | 10294.5 | 6690.0 |
| 6 | 1028.1 | 954.8 | 104.7 | 623.8 | 378.7 | 1627.9 | 7162.1 | 3409.6 | 6143.4 | 17639.8 | 10673.2 | 6966.6 |
| 7 | 1076.8 | 985.9 | 101.2 | 646.0 | 379.3 | 1732.6 | 7532.8 | 3645.4 | 6193.2 | 18296.1 | 11052.5 | 7243.6 |
| 8 | 1125.6 | 1014.2 | 96.8 | 666.6 | 376.8 | 1833.5 | 7891.1 | 3878.2 | 6254.1 | 18948.1 | 11429.2 | 7518.8 |
| 9 | 1174.1 | 1039.5 | 91.4 | 685.3 | 371.1 | 1929.4 | 8234.1 | 4106.6 | 6324.8 | 19590.2 | 11800.3 | 7789.9 |
| 10 | 1222.0 | 1061.4 | 85.1 | 701.9 | 362.0 | 2019.4 | 8558.8 | 4329.2 | 6403.9 | 20216.6 | 12162.3 | 8054.3 |

### C · Advisor Portability · $157.99 per share

Period 1 still benefits from the starting scale and recent flows. Slower net production, lower fees per asset and richer advisor terms drive a sustained margin decline. Costs adjust over several periods, and more expensive refinancing lowers net income as maturities roll. Revenue growth slows from 6.92% to 2.29%, with period-10 margin at **8.25%**. The unfloored and floored values are both **$157.99**.

| P | Advisory | Commission | Sweep | Other revenue | Revenue | Gross | Core G&A | SBC | EBIT | Margin % | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12028.1 | 5087.7 | 1988.8 | 3134.2 | 22238.8 | 6844.8 | 2339.0 | 95.2 | 2531.5 | 11.4 | 482.8 | 530.3 | 1518.4 |
| 2 | 12587.9 | 5126.1 | 1984.2 | 3211.4 | 22909.6 | 6884.1 | 2449.4 | 98.5 | 2344.6 | 10.2 | 549.1 | 464.4 | 1331.1 |
| 3 | 13150.6 | 5175.8 | 1997.6 | 3275.2 | 23599.2 | 6984.2 | 2552.7 | 101.5 | 2278.6 | 9.7 | 588.8 | 439.3 | 1250.5 |
| 4 | 13698.7 | 5217.1 | 2010.2 | 3335.0 | 24261.1 | 7074.7 | 2644.2 | 104.3 | 2213.8 | 9.1 | 628.0 | 412.3 | 1173.4 |
| 5 | 14228.3 | 5250.0 | 2021.9 | 3390.4 | 24890.6 | 7155.1 | 2722.2 | 107.0 | 2176.3 | 8.7 | 666.2 | 392.6 | 1117.5 |
| 6 | 14781.3 | 5291.4 | 2047.4 | 3473.2 | 25593.3 | 7309.7 | 2798.2 | 110.1 | 2202.4 | 8.6 | 686.7 | 394.1 | 1121.6 |
| 7 | 15317.3 | 5335.1 | 2075.2 | 3556.2 | 26283.7 | 7464.9 | 2872.9 | 113.0 | 2229.7 | 8.5 | 706.2 | 396.1 | 1127.3 |
| 8 | 15832.8 | 5381.2 | 2105.3 | 3639.1 | 26958.5 | 7620.2 | 2946.1 | 115.9 | 2260.2 | 8.4 | 724.3 | 399.3 | 1136.6 |
| 9 | 16324.5 | 5429.8 | 2137.9 | 3721.7 | 27614.0 | 7775.3 | 3017.7 | 118.7 | 2294.0 | 8.3 | 740.7 | 403.9 | 1149.5 |
| 10 | 16789.0 | 5481.0 | 2172.9 | 3803.8 | 28246.8 | 7929.8 | 3087.4 | 121.5 | 2331.3 | 8.3 | 755.4 | 409.7 | 1166.2 |

| P | D&A | Capex | ΔWC | Other investment | Net borrowing | Owner cash flow | WC and loans | PPE | Acquired assets | Operating capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 804.9 | 914.5 | 119.4 | 692.7 | 532.7 | 1129.3 | 5221.6 | 2073.6 | 6134.4 | 14354.3 | 8786.1 | 5568.2 |
| 2 | 846.1 | 870.6 | 55.7 | 595.6 | 390.5 | 1045.8 | 5643.9 | 2389.7 | 6071.8 | 15030.0 | 9176.6 | 5853.4 |
| 3 | 875.3 | 873.2 | 56.6 | 574.2 | 363.3 | 985.1 | 6046.5 | 2683.9 | 6003.5 | 15658.7 | 9539.9 | 6118.8 |
| 4 | 907.5 | 873.4 | 53.6 | 549.9 | 329.1 | 933.1 | 6423.6 | 2954.0 | 5925.8 | 16228.1 | 9869.0 | 6359.2 |
| 5 | 917.5 | 871.2 | 50.4 | 522.7 | 304.4 | 895.2 | 6772.7 | 3198.0 | 5859.5 | 16754.8 | 10173.3 | 6581.5 |
| 6 | 945.0 | 880.4 | 55.8 | 509.3 | 289.2 | 910.4 | 7110.0 | 3431.9 | 5788.8 | 17255.3 | 10462.6 | 6792.8 |
| 7 | 974.6 | 888.4 | 54.4 | 494.1 | 267.2 | 932.2 | 7427.2 | 3654.8 | 5711.0 | 17717.7 | 10729.8 | 6987.9 |
| 8 | 1004.0 | 895.0 | 52.8 | 477.2 | 243.3 | 958.9 | 7722.6 | 3865.6 | 5625.7 | 18138.6 | 10973.0 | 7165.6 |
| 9 | 1033.2 | 900.2 | 50.9 | 458.4 | 217.4 | 990.7 | 7994.4 | 4063.3 | 5532.5 | 18514.9 | 11190.5 | 7324.4 |
| 10 | 1062.0 | 903.9 | 48.7 | 437.8 | 189.8 | 1027.6 | 8240.9 | 4246.9 | 5430.9 | 18843.3 | 11380.3 | 7463.1 |

### D · Practice Ownership · $388.00 per share

Acquisition cash reduces early owner cash flow. The owned portfolio then contributes rising practice income, while handoffs recycle cash and preserve some client relationships on the platform. Incremental practice revenue grows from $35.7 million to $818.7 million within other revenue. Period-10 owned practice assets are approximately $4.05 billion within acquired assets. Overall revenue growth slows from 9.21% to 3.74%, and period-10 margin reaches **13.45%**. The unfloored and floored values are both **$388.00**.

| P | Advisory | Commission | Sweep | Other revenue | Revenue | Gross | Core G&A | SBC | EBIT | Margin % | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12276.5 | 5145.6 | 2043.8 | 3249.8 | 22715.7 | 7097.9 | 2277.9 | 96.2 | 2845.9 | 12.5 | 482.8 | 612.0 | 1751.1 |
| 2 | 13417.2 | 5305.8 | 2067.1 | 3555.3 | 24345.5 | 7587.7 | 2388.2 | 103.5 | 3111.1 | 12.8 | 526.7 | 669.5 | 1914.8 |
| 3 | 14567.3 | 5474.9 | 2133.9 | 3836.9 | 26013.0 | 8085.0 | 2504.3 | 110.6 | 3357.4 | 12.9 | 570.7 | 724.5 | 2062.2 |
| 4 | 15709.5 | 5642.1 | 2196.8 | 4112.8 | 27661.2 | 8573.1 | 2616.9 | 117.6 | 3598.9 | 13.0 | 613.7 | 776.2 | 2209.1 |
| 5 | 16826.5 | 5806.8 | 2255.5 | 4381.2 | 29269.9 | 9047.7 | 2725.0 | 124.4 | 3858.3 | 13.2 | 654.8 | 832.9 | 2370.5 |
| 6 | 17916.1 | 5978.7 | 2332.5 | 4668.6 | 30896.0 | 9541.2 | 2832.7 | 131.3 | 4100.5 | 13.3 | 694.6 | 885.5 | 2520.3 |
| 7 | 18965.6 | 6152.2 | 2410.2 | 4944.6 | 32472.6 | 10019.2 | 2940.2 | 138.0 | 4330.5 | 13.3 | 733.5 | 935.2 | 2661.8 |
| 8 | 19959.3 | 6326.9 | 2488.6 | 5207.3 | 33982.1 | 10478.1 | 3047.0 | 144.4 | 4548.6 | 13.4 | 771.2 | 982.1 | 2795.2 |
| 9 | 20881.7 | 6502.8 | 2567.5 | 5454.9 | 35406.9 | 10914.4 | 3152.8 | 150.5 | 4752.5 | 13.4 | 807.5 | 1025.7 | 2919.3 |
| 10 | 21717.5 | 6679.7 | 2646.8 | 5685.7 | 36729.7 | 11324.6 | 3257.2 | 156.1 | 4940.3 | 13.5 | 842.0 | 1065.6 | 3032.8 |

| P | D&A | Capex | ΔWC | Other investment | Net borrowing | Owner cash flow | WC and loans | PPE | Acquired assets | Operating capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 811.1 | 932.6 | 151.3 | 1025.2 | 750.2 | 1203.1 | 5215.7 | 2085.4 | 6524.8 | 14750.6 | 9003.6 | 5747.0 |
| 2 | 875.4 | 920.5 | 128.8 | 1128.7 | 752.7 | 1365.0 | 5683.6 | 2424.6 | 7020.3 | 16053.2 | 9756.3 | 6296.9 |
| 3 | 928.6 | 945.7 | 130.1 | 1122.2 | 733.6 | 1526.3 | 6140.4 | 2744.4 | 7513.1 | 17322.6 | 10489.9 | 6832.7 |
| 4 | 985.9 | 966.1 | 126.9 | 1111.2 | 704.1 | 1694.8 | 6577.2 | 3039.7 | 7999.3 | 18540.9 | 11194.0 | 7347.0 |
| 5 | 1021.9 | 981.1 | 122.3 | 1094.8 | 679.7 | 1874.0 | 6988.0 | 3305.2 | 8499.3 | 19717.1 | 11873.7 | 7843.5 |
| 6 | 1075.0 | 1018.0 | 122.9 | 1085.9 | 665.6 | 2034.2 | 7396.5 | 3568.3 | 8979.3 | 20868.9 | 12539.3 | 8329.6 |
| 7 | 1130.5 | 1051.9 | 118.6 | 1075.1 | 644.4 | 2191.1 | 7795.6 | 3827.2 | 9436.5 | 21984.0 | 13183.7 | 8800.3 |
| 8 | 1185.8 | 1082.4 | 112.9 | 1061.9 | 619.2 | 2342.9 | 8181.6 | 4079.6 | 9869.5 | 23055.4 | 13802.8 | 9252.6 |
| 9 | 1240.3 | 1109.0 | 106.0 | 1045.7 | 589.7 | 2488.6 | 8551.0 | 4323.6 | 10276.5 | 24075.8 | 14392.5 | 9683.3 |
| 10 | 1293.6 | 1131.2 | 97.9 | 1026.1 | 555.7 | 2626.9 | 8900.3 | 4557.0 | 10655.4 | 25037.4 | 14948.2 | 10089.2 |

### E · Financial Restructuring · $0.00 per share

The recovery schedule uses September book assets and the November as-adjusted debt as a valuation-date proxy for the distressed estate. Associated client and settlement liabilities are netted at book value. The distressed collections and sale values are judgments across the transferred franchise. Common equity receives value after senior claims and administrative expenses. [LPL, September 2026 Form 10-Q, financial condition and Notes 6, 7, 9 and 14](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [LPL Holdings, November 2026 Form 424B5, Capitalization and Ranking](https://investor.lpl.com/static-files/a6d7227c-1350-41b6-a9c8-97a3c0efe330#page=26)

| Recovery item | USD millions |
|---|---:|
| Tangible net assets before corporate debt | 7,443.262 |
| Advisor-loan haircut at 80% collection | (795.963) |
| Property and software haircut at 55% realization | (756.738) |
| Franchise sale proceeds at 25% of goodwill and acquired intangible book value | 1,542.993 |
| Administrative and transfer costs | (200.000) |
| Senior debt principal | (8,253.400) |
| **Unfloored residual** | **(1,019.847)** |
| **Unfloored per share** | **($13.05)** |
| **Common recovery per share** | **$0.00** |

### Terminal and present value bridge

Period-11 revenue and operating income grow at `g`. The period-10 opening-cost convention continues, so period-11 interest uses period-10 ending debt. Period-11 capex and D&A retain their revenue ratios, and working-capital investment retains its incremental revenue ratio. Other reinvestment is the residual required to reach `g ÷ R × NOPAT`. This adds steady-state reinvestment beyond the period-10 cash schedule, chiefly for loan and relationship capital. The size and composition of that residual are valuation assumptions. Period-11 owner cash flow equals net income less required net investment plus `L × net investment`. Terminal value is that cash flow divided by `r − g`.

| ID | g | R | NOPAT reinvested | P11 revenue | P11 EBIT | P11 NOPAT | P11 interest | P11 NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.50% | 12.00% | 29.17% | 36,573.3 | 4,525.4 | 3,348.8 | 738.3 | 2,802.5 |
| B | 3.25% | 12.00% | 27.08% | 35,352.6 | 3,899.2 | 2,885.4 | 711.5 | 2,358.9 |
| C | 2.50% | 9.34% | 26.77% | 28,952.9 | 2,389.6 | 1,768.3 | 768.2 | 1,199.8 |
| D | 3.50% | 12.00% | 29.17% | 38,015.2 | 5,113.2 | 3,783.8 | 874.5 | 3,136.7 |

| ID | P11 capex | P11 D&A | P11 ΔWC | P11 other investment | P11 net investment | P11 borrowing | P11 owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 1,115.5 | 1,329.9 | 91.5 | 1,099.6 | 976.7 | 564.4 | 2,390.2 |
| B | 1,095.9 | 1,261.7 | 83.5 | 863.8 | 781.5 | 451.6 | 2,029.1 |
| C | 926.5 | 1,088.6 | 54.4 | 581.0 | 473.3 | 273.5 | 1,000.1 |
| D | 1,170.8 | 1,338.9 | 95.1 | 1,176.6 | 1,103.6 | 637.8 | 2,670.8 |

| ID | Terminal value at P10 | PV of P1–10 cash flow | PV of terminal value | Excess assets | Unfloored per share | Floored per share |
|---|---:|---:|---:|---:|---:|---:|
| A | 40,927.7 | 11,780.8 | 16,758.2 | 112.8 | $366.49 | $366.49 |
| B | 33,317.8 | 9,591.2 | 13,642.2 | 112.8 | $298.63 | $298.63 |
| C | 14,620.7 | 6,252.3 | 5,986.6 | 112.8 | $157.99 | $157.99 |
| D | 45,733.5 | 11,494.6 | 18,726.0 | 112.8 | $388.00 | $388.00 |

## Material assumptions and evidence

**December stub and Commonwealth, A–D.** Period 1 includes a single month of the Q4 2026 forecast and eleven months of the modeled 2027 business. Q4 forecast revenue is $5,530.0 million, comprising $2,990 million advisory, $1,270 million commissions, $490 million sweep, $417 million sponsor and recordkeeping, and $363.0 million other revenue. The last amount uses $215 million service fees, $82 million transaction fees, approximately $46.0 million operating net interest and $20 million other revenue. Q3 actual revenue was $5,344.0 million. Advisory and sponsor growth, cash-yield changes and conversion timing account for most of the difference. The Q4 expense bridge uses $3,770.1 million payout, $52 million clearing, $565 million core G&A, $88 million promotion, $160 million loan amortization, $7 million ordinary regulatory expense, $22.5 million SBC, $130 million property and software D&A and $71.413 million acquired-intangible amortization. The $565 million is midpoint guidance. Payout is calibrated to the GAAP advisory and commission lines with a seasonal increase close to management’s 40 bp outlook. The sweep estimate incorporates the indicated higher ICA yield. Modeled December revenue is $1,843.3 million, EBIT $221.3 million, and capex $78.3 million. The 5.85% debt convention implies about $40.2 million of December interest, around $1.3 million above one month of management’s Q4 run-rate outlook. Final Commonwealth retention, conversion spend and realized synergies were unavailable. The model carries Commonwealth within the opening asset base and embeds incremental benefits in fees, sweep yield and overhead. It does not add a separate $415 million EBITDA stream. Remaining post-valuation conversion cash is a $50 million estimate in A, B and D and $70 million in C, charged once to owner cash flow outside normalized NI. [LPL, Q4 2026 Outlook Summary, p. 1](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b#page=1), [LPL, September 2026 Form 10-Q, income statement, Note 4 and Note 7 amortization schedule](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [LPL, October 27 earnings call, Commonwealth timing and Outlook](https://investor.lpl.com/static-files/40190de2-0799-4030-b669-daa23a3b1a5e#page=7)

**Opening capital, cash and liabilities, A–E.** September cash and equivalents were $1,059.019 million, including $562.759 million of covenant-defined Corporate Cash. I reserve $450 million of the Corporate Cash for operations. That judgment is near the $430.1 million June and $469.715 million December balances. The $112.759 million remainder is added at face, and $5.559 million of annual income is stripped from ancillary revenue using the Treasury yield as a proxy. Segregated and restricted cash, cash outside Corporate Cash, trading inventory and statutory PTC securities remain operating. Client and clearing payables offset the related assets, including liabilities paired with fractional-share assets. Operating leases and funded deferred compensation stay in operating capital and expense. Their September assets and liabilities were $182.550 million and $219.775 million for leases and $1,300.607 million and $1,291.519 million for deferred compensation. The model carries no separate financing pension liability or current finance lease. Acquisition contingencies stay with acquired operations and recurring acquisition cash. September working capital excluding advisor loans was $744.328 million on the modeled balance sheet, net advisor loans were $3,979.817 million, PPE was $1,681.641 million, goodwill and acquired intangibles were $6,171.973 million, and other net operating assets were $924.717 million. This ties to $13,502.476 million of book operating invested capital. [LPL, September 2026 Form 10-Q, statements of financial condition, MD&A Corporate Cash, Notes 6–9 and 14–15](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [LPL, FY2025 Form 10-K, retirement and deferred compensation plans](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm)

**Post-balance-sheet financing, A–D.** The opening face debt bridge is $7,836.0 million plus $411.0 million of interim draws plus $750.0 million of new notes less $743.6 million of intended repayment, or **$8,253.4 million**. The offering closed. The paydown and unchanged consolidated cash come from the issuer’s as-adjusted schedule. I keep September operating asset balances as the opening proxy and infer $5,249.076 million of operating book equity. That treats the proceeds absorbed before valuation as unavailable for distribution and assigns them no incremental identifiable operating asset. A post-offering balance sheet could change that treatment. September carrying debt determines `L`, and November face debt determines interest and creditor claims. Borrowing each year equals `L × (capex − D&A + ΔWC + other investment)`, with existing debt refinanced. The 5.85% November coupon is the financing-rate judgment for A, B and D. C uses 5.85%, 6.25%, and 6.75% by period 5 as its borrower spread widens, with 6.75% comparable to an existing LPL note. Base-case gross debt to modeled EBITDA peaks at 2.40×, 2.69×, 3.36× and 2.46× in A–D. Minimum EBIT-to-interest is 5.91×, 4.96×, 3.09× and 5.86×. Those are checks on borrowing capacity, using gross debt and an earnings denominator without covenant add-backs. The credit agreement requires maximum leverage of 4.0× and minimum interest coverage of 3.0× on its definitions. Equity cash flow is distributed or contributed at the discount rate, with diluted shares held constant and SBC treated as a cash-equivalent economic expense. [LPL Holdings, November 2026 Form 424B5, Use of Proceeds and p. S-24 Capitalization](https://investor.lpl.com/static-files/a6d7227c-1350-41b6-a9c8-97a3c0efe330#page=26), [LPL, November 18 Form 8-K, Items 1.01 and 2.03](https://www.sec.gov/Archives/edgar/data/1397911/000119312526467125/d195145d8k.htm), [LPL, September 2026 Form 10-Q, Debt and Related Covenants and Notes 9 and 14](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

**Revenue and margin drivers, A–D.** The modeled December 31 starting levels are $1.590 trillion advisory assets, $1.010 trillion brokerage assets, $56.5 billion sweep-program cash base and 32.75 thousand advisors. They are estimates from October’s disclosed asset and cash balances and September’s advisor count. Advisory, commission, sweep and sponsor revenue apply their respective yields to average balances. Sponsor uses combined client assets, and ancillary uses the average advisor count. The amounts paid to advisors use the combined gross advisory and commission revenue base. The Q3 gross fee and commission run rates anchor those yields. October organic flows, management’s recruiting comments and the mature growth limits anchor the fade. A assumes recovery in recruiting followed by maturation. B gives more cash volume at a lower yield. C lowers both fee realization and client production and retains a higher payout. D preserves modest additional platform volume and includes separate owned-practice earnings. Core G&A growth is anchored to the derived $2,148.5 million FY2026 run rate. The first forecast year uses December actual-period weighting and an eleven-month share of the 2027 cost estimate. Ordinary legal cost remains in operating expense, and the middle cases carry no discrete sweep judgment or settlement amount because the available court record supplies no estimable range. [LPL, October 2026 Monthly Activity, pp. 1–2](https://investor.lpl.com/node/36601/pdf#page=1), [LPL, September 2026 Form 10-Q, Key Performance Metrics, income statement, expenses and Note 10](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [LPL, Q4 2026 Outlook Summary](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b#page=1), [LPL, October 27 earnings call, cash pricing and recruiting](https://investor.lpl.com/static-files/40190de2-0799-4030-b669-daa23a3b1a5e#page=9), [S.D. California, In re LPL Financial Cash Sweep Litigation, ECF 126](https://law.justia.com/cases/federal/district-courts/california/casdce/3%3A2024cv01228/789158/126/)

**Reinvestment, A–D.** Cash capex and forecast property D&A reflect the historical software and infrastructure spend and the Q4 guide. Period-10 cash capex remains about 3.05%–3.20% of platform revenue. Property D&A excludes the separate acquired-intangible schedule. For existing intangibles, 2027–2030 amortization uses the filed $281.914 million, $280.217 million, $273.858 million and $271.381 million annual schedule, followed by a $245 million annual runoff judgment. Ordinary deals allocate 65% of consideration to finite relationships amortized over 14 years from the next period and 35% to goodwill. The allocation is a simplifying assumption based on the mix of acquired relationships and goodwill in the filing. The non-loan working-capital ratio applies to the change in revenue. It is anchored by trailing cash use of $262.665 million divided by the comparable nine-month revenue increase of $3,412.078 million. For period 1 the opening revenue proxy is $20,799.9 million, derived by rolling two months of Q4 year-over-year revenue growth into the September trailing baseline. Advisor lending is modeled as gross cash funding equal to recognized amortization plus the separately forecast net loan balance increase. This treatment captures the full funding cost after retaining the amortization expense in NI. The terminal required net investment exceeds period-10 net investment by approximately $227 million, $155 million, $145 million and $142 million in A–D. Those differences are a consequence of the imposed mature return on new capital and are retained in the valuation. [LPL, FY2025 Form 10-K, cash flows and Notes 2, 4 and 8–9](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm), [LPL, September 2026 Form 10-Q, cash flows and Notes 4, 6–7](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

The following judgment anchors are **P1 / P2 / P5 / P10**. Intermediate assumptions interpolate linearly. P1 drivers apply to the eleven months after December where relevant. Ratios are percentages unless labeled otherwise.

| Driver and basis | A | B | C | D |
|---|---|---|---|---|
| Advisory assets growth | 10 / 9 / 6.5 / 3.9 | 9.7 / 9 / 6.2 / 3.7 | 6.8 / 5.3 / 4.4 / 3.1 | 10 / 9.2 / 7 / 3.9 |
| Brokerage assets growth | 3.4 / 3.5 / 3.2 / 3.0 | 3.5 / 3.5 / 3.1 / 2.7 | 2.1 / 1.6 / 1.1 / 1.3 | 3.5 / 3.6 / 3.2 / 2.9 |
| Sweep balances growth | 5.5 / 4.5 / 3.9 / 3.5 | 6.5 / 7.1 / 4.8 / 3.6 | 2.8 / 2.0 / 1.9 / 2.4 | 5.6 / 4.7 / 3.9 / 3.5 |
| Advisor count growth | 3 / 4 / 3.2 / 2 | 3.2 / 3.8 / 3.1 / 1.8 | 1.4 / 0.8 / 0.6 / 0.9 | 3.1 / 4.1 / 3.2 / 2 |
| Advisory yield, bp | 74 / 73.9 / 73.3 / 72.6 | 73.9 / 73.7 / 73.1 / 72.4 | 73.4 / 72.6 / 71.2 / 69.9 | 74 / 73.9 / 73.4 / 72.7 |
| Commission yield, bp | 50.2 / 50 / 49.5 / 49 | 50 / 49.8 / 49.3 / 48.8 | 49.9 / 49.4 / 48.6 / 47.8 | 50.2 / 50 / 49.5 / 49 |
| Sweep yield, bp | 354 / 340 / 327 / 320 | 328 / 268 / 243 / 240 | 348 / 339 / 326 / 315 | 354 / 340 / 327 / 320 |
| Sponsor and recordkeeping yield, bp | 6.57 / 6.58 / 6.38 / 6.20 | 6.54 / 6.50 / 6.30 / 6.14 | 6.42 / 6.32 / 6.06 / 5.96 | 6.57 / 6.58 / 6.38 / 6.20 |
| Ancillary revenue per advisor, $000, before excess income removal | 44 / 45 / 46 / 50 | 44 / 45 / 46 / 50 | 43.5 / 44 / 45 / 48 | 44 / 45 / 46 / 50 |
| Advisor payout on advisory and commission | 88.4 / 88.3 / 88.35 / 88.5 | 88.4 / 88.4 / 88.45 / 88.55 | 88.7 / 89.2 / 89.8 / 90.0 | 88.4 / 88.3 / 88.2 / 88.3 |
| Core G&A growth | 5.42 / 5.0 / 4.0 / 3.2 | 7.3 / 5.0 / 3.8 / 3.0 | 9.2 / 4.8 / 2.9 / 2.3 | 6.1 / 5.2 / 4.1 / 3.3 |
| Clearing expense / platform revenue | 0.95 / 0.93 / 0.90 / 0.92 | 0.96 / 0.95 / 0.93 / 0.93 | 0.97 / 0.98 / 0.98 / 0.97 | 0.95 / 0.93 / 0.90 / 0.92 |
| Promotion and ordinary regulatory cost / platform revenue | 1.80 / 1.70 / 1.55 / 1.50 | 1.90 / 1.80 / 1.60 / 1.55 | 1.90 / 1.90 / 1.80 / 1.70 | 1.80 / 1.70 / 1.55 / 1.50 |
| SBC / revenue | 0.425 throughout | 0.425 throughout | 0.430 throughout | 0.425 throughout |
| Advisor-loan amortization / platform revenue | 2.80 / 2.65 / 2.40 / 2.25 | 2.85 / 2.80 / 2.57 / 2.40 | 2.95 / 3.10 / 3.15 / 3.00 | 2.85 / 2.70 / 2.50 / 2.35 |
| Net advisor-loan asset build / platform revenue | 1.40 / 1.30 / 1.00 / 0.70 | 1.40 / 1.30 / 1.00 / 0.70 | 1.70 / 1.60 / 1.20 / 0.70 | 1.50 / 1.40 / 1.00 / 0.70 |
| Cash capex / platform revenue | 3.95 / 3.60 / 3.20 / 3.05 | 4.05 / 3.70 / 3.30 / 3.10 | 4.10 / 3.80 / 3.50 / 3.20 | 4.10 / 3.80 / 3.40 / 3.15 |
| Property and software D&A / platform revenue | 2.30 / 2.36 / 2.42 / 2.45 | 2.33 / 2.40 / 2.45 / 2.45 | 2.35 / 2.42 / 2.52 / 2.55 | 2.33 / 2.40 / 2.48 / 2.50 |
| ΔWC / incremental revenue | 7.8 / 7.8 / 7.5 / 7.4 | 8.0 / 8.0 / 7.7 / 7.5 | 8.3 / 8.3 / 8.0 / 7.7 | 7.9 / 7.9 / 7.6 / 7.4 |
| Recurring deals / platform revenue | 1.30 / 1.30 / 1.40 / 1.75 | 1.10 / 1.10 / 1.15 / 1.35 | 1.10 / 1.00 / 0.90 / 0.85 | 1.30 / 1.30 / 1.20 / 1.30 |

**Incremental practice ownership, D.** Gross purchases are 1.50% / 2.10% / 2.20% / 1.90% of platform revenue at the four anchors. The modeled pool starts at zero because it measures the program’s expansion beyond the business already in the baseline. Each year 10% of opening owned assets transfer to a successor at modeled carrying cost, which is an unverified recovery assumption. Incremental annual revenue is 21% of average owned assets and local operating cost is 36% of that revenue. This implies a 13.44% contribution before central expense and tax, in the vicinity of the EBITDA yield implied by LPL’s stated 6×–8× purchase framework. Core G&A also grows faster than in A while the program expands. The disclosed successor model supports the finite holding period. Actual cohort returns, handoff cash proceeds and retention after transfer are still unknown. [LPL, Q3 2026 Investor Presentation, p. 27](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d#page=27), [LPL, September 2026 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

**Tax, A–D.** The federal corporate rate is 21.0%. The FY2025 state effect was 4.2 points net of federal benefit, and the interim effective rate was 26.5% in 9M2026. I use a normalized 26.0% cash tax on modeled pretax income, with $2.4 million of credit use in each of periods 1 and 2. FY2025 gross credit carryforwards of $28.999 million and the $24.131 million allowance support approximately $4.868 million of net recognized credits. The model assigns no additional NOL or unrecognized tax benefit. Cash tax paid has been volatile, so booked and cash rates are both shown below. [LPL, FY2025 Form 10-K, Note 15 Income Taxes and supplemental cash flows](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm), [LPL, September 2026 Form 10-Q, Income Tax Expense and supplemental cash flows](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

**Long-run growth and return, A–D.** The 3.50% growth in A and D allows mature nominal industry expansion and a small continuing mix benefit. B’s 3.25% allows slower monetization after the sweep reset. C’s 2.50% reflects sustained fee and payout pressure. The Fed’s September longer-run medians of 2.0% for real GDP growth and 2.0% for PCE inflation provide context, and each case’s period-10 sales growth is within 0.24 percentage points of `g`. At **r = 9.34%**, I use a single **R = 12.00%** for A, B and D. Those cases retain workflow and scale benefits across LPL’s sole segment. The benchmark is Raymond James’s **15.27%** derived FY2026 book operating return, from $3,075 million pretax income plus $172 million senior-note interest, taxed at $707 million divided by $3,075 million, over $16,375 million of average equity plus senior notes. Its bank and capital-markets activities limit comparability. The 12.00% judgment also sits below LPL’s trailing 13.09% reported-basis return. C uses `R = r`. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Raymond James, FY2026 Form 10-K, consolidated statements and Note 22](https://www.sec.gov/Archives/edgar/data/720005/000072000526000086/rjf-20260930.htm), [LPL, FY2025 Form 10-K, Business and Segment Information](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm)

Historical LPL ROIC is derived as filing pretax income plus financing interest, after the period’s book tax rate, divided by average equity and financing debt less excess cash. Financing debt includes legacy finance lease liabilities where present. Goodwill and acquired intangibles remain in the denominator. The FY2025 return includes the Commonwealth closing costs and a partial year of acquired earnings. [LPL, FY2023 Form 10-K, statements, lease and corporate debt notes](https://www.sec.gov/Archives/edgar/data/1397911/000139791124000011/lpla-20231231.htm), [LPL, FY2025 Form 10-K, statements, lease, corporate debt and tax notes](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm), [LPL, September 2025 Form 10-Q, statements and corporate debt note](https://www.sec.gov/Archives/edgar/data/1397911/000162828025047934/lpla-20250930.htm), [LPL, September 2026 Form 10-Q, statements and Corporate Cash](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

| Historical period | Average invested capital | NOPAT | Book tax rate | Cash paid / pretax income | ROIC |
|---|---:|---:|---:|---:|---:|
| FY2023 | 5,449.9 | 1,210.3 | 26.20% | 37.10% | 22.21% |
| FY2024 | 7,209.8 | 1,273.4 | 24.00% | 22.99% | 17.66% |
| FY2025 | 10,542.2 | 1,167.4 | 24.92% | 28.58% | 11.07% |
| TTM September 2026 | 12,974.2 | 1,698.7 | 26.02% | 18.91% | 13.09% |

## Persistence

Period-10 cash capex remains near 3% of platform revenue while recurring acquisition and loan funding support the asset base. The terminal NOPAT shares below use **r = 9.34%**, beside historical LPL ROIC of **22.21%, 17.66%, 11.07% and 13.09%** for FY2023, FY2024, FY2025 and the September 2026 trailing period, respectively.

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---|---|
| A | 12.37% | Advisory mix and shared overhead absorb competitive payouts, technology reinvestment and acquired-intangible amortization. | Embedded advisor workflows and shared infrastructure. | 12.00%, with 29.17% of NOPAT reinvested | Raymond James 15.27% derived FY2026 book operating return, with a haircut for maturity and comparability. |
| B | 11.03% | Lower sweep yield persists. Advisory contribution and overhead absorption recover part of the initial decline. | Advisor workflows and shared infrastructure. | 12.00%, with 27.08% reinvested | Raymond James 15.27%, applied to the surviving platform economics. |
| C | 8.25% | Higher advisor payout, lower fee yields and sustained recruiting and technology costs limit earnings. | None supporting excess returns. | 9.34%, with 26.77% reinvested | — |
| D | 13.45% | Retained platform relationships and net practice earnings cover local staffing, shared infrastructure and succession costs. | Platform workflows and scale through advisor transitions. Individual practice ownership ends at handoff. | 12.00%, with 29.17% reinvested | Raymond James 15.27%, with the same conservative return as the core platform. |

## Sensitivities

Each column is an independent revaluation in USD per share. The discount-rate cases use 8.34% and 10.34%, respectively. C’s `R` follows `r`. The borrowing sensitivity removes incremental borrowing in all forecast and terminal periods while refinancing opening debt. The ratio sensitivity holds period-5 operating margin, capex and D&A as shares of revenue, the incremental working-capital ratio, and the advisor-loan build ratio through period 10. It applies the same terminal return rule.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $443.17 | $312.24 | $303.10 | $368.89 |
| B | $359.12 | $255.28 | $247.59 | $289.26 |
| C | $180.91 | $140.29 | $127.56 | $163.64 |
| D | $472.94 | $328.08 | $310.81 | $377.58 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Holds | 0.55 | $366.49 |
| B | Sweep Reset | 0.20 | $298.63 |
| C | Advisor Portability | 0.15 | $157.99 |
| D | Practice Ownership | 0.08 | $388.00 |
| E | Financial Restructuring | 0.02 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$316.03** |