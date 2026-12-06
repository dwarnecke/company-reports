**Constants** | Adient plc, NYSE ordinary shares ADNT | Valuation date **November 30, 2026** | **`r = 0.0493 + 0.0441 = 0.0934`**, using the November 30 nominal 10-year Treasury par yield and Damodaran’s November 2026 trailing-12-month adjusted-payout U.S. equity risk premium | **78.863047 million diluted shares** | **$440.666667 million excess assets** | **`L = 2,352 / 3,781 = 0.6220576567045755091245702195`** | USD millions except per-share values, percentages and where noted. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, NYU Stern, Equity Risk Premiums, prior-month adjusted-payout entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text), [Adient FY2026 Form 10-K, balance sheet and Notes 9 and 12](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm)

## Outcome schedules and values

**Probability-weighted value is $32.59 per ordinary share.** The five outcomes and their probabilities are unchanged. Periods 1–10 end each November 30 from 2027 through 2036. The schedules use year-end cash flows. All forecast figures are model outputs from judgment inputs and are rounded for display. The PowerShell calculation passed its decimal discount check, the annual balance-sheet checks and the terminal reinvestment and growth checks. [Reproducible DCF script](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261201T022936Z-a510/workings/03-model-adient-dcf.ps1), [Expanded schedules](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261201T022936Z-a510/workings/03-model-adient-schedules.md)

In the income schedules, **Elim** is deducted from segment revenue, **JV** is equity-method earnings after affiliate taxes, **NCI** is income attributable to noncontrolling holders, and **NI** is normalized net income to common. EBIT is consolidated operating income before JV earnings and includes SBC, net R&D and restructuring expense. In the cash and balance schedules, positive changes in working capital and other investment consume cash. **Owner CF** is `NI + D&A − capex − ΔWC − other investment + net borrowing`. **Net assets** include closing working capital, program assets, PP&E and finite-lived intangibles, the JV carrying balance and the other operating balances described below. They equal debt plus **$381 million** of modeled minority capital plus common book equity in every period, before display rounding.

### A · Selective Renewal

**$36.50 per share**, unfloored and floored. Americas launch volumes replace expiring work, and EMEA’s cost savings improve earnings as the weakest contracts run off. Margin peaks around periods 4–5 before competitive pricing absorbs part of those savings. Revenue growth reaches 2.0% in period 10.

| P | Americas | EMEA | Asia | Elim | Sales | Gross profit | EBIT | EBIT % | Interest | Tax | JV | NCI | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7366.8 | 4525.8 | 3175.5 | 90.2 | 14977.8 | 1025.5 | 444.6 | 3.0 | 182.7 | 104.9 | 73.2 | 82.2 | 147.9 |
| 2 | 7551.0 | 4453.4 | 3280.3 | 91.7 | 15192.9 | 1060.5 | 484.0 | 3.2 | 187.1 | 112.8 | 74.0 | 83.6 | 174.5 |
| 3 | 7792.6 | 4462.3 | 3390.2 | 93.9 | 15551.2 | 1107.2 | 526.3 | 3.4 | 189.0 | 122.4 | 76.0 | 85.5 | 205.3 |
| 4 | 7999.1 | 4511.4 | 3488.5 | 96.0 | 15903.0 | 1148.2 | 560.1 | 3.5 | 190.6 | 130.9 | 77.0 | 87.5 | 228.1 |
| 5 | 8191.1 | 4585.8 | 3584.4 | 98.2 | 16263.2 | 1175.8 | 574.7 | 3.5 | 185.3 | 136.3 | 79.0 | 89.4 | 242.7 |
| 6 | 8363.1 | 4672.9 | 3670.5 | 100.2 | 16606.3 | 1190.7 | 575.5 | 3.5 | 186.4 | 136.5 | 81.0 | 91.3 | 242.4 |
| 7 | 8530.3 | 4766.4 | 3747.6 | 102.3 | 16942.0 | 1204.6 | 575.6 | 3.4 | 187.9 | 136.3 | 83.0 | 93.2 | 241.2 |
| 8 | 8700.9 | 4861.7 | 3822.5 | 104.3 | 17280.9 | 1221.8 | 577.7 | 3.3 | 190.0 | 136.4 | 85.0 | 95.0 | 241.3 |
| 9 | 8875.0 | 4959.0 | 3899.0 | 106.4 | 17626.5 | 1240.9 | 584.3 | 3.3 | 192.7 | 139.2 | 87.0 | 96.9 | 242.5 |
| 10 | 9052.5 | 5058.1 | 3976.9 | 108.5 | 17979.0 | 1262.1 | 591.7 | 3.3 | 196.0 | 142.1 | 89.0 | 98.9 | 243.7 |

| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner CF | Closing WC | Program | Fixed | JV book | Reserve | Net assets | Debt | Common eq. |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 324.8 | 313.0 | 34.4 | 68.0 | 56.4 | 113.6 | −299.6 | 630.6 | 1679.2 | 269.0 | 110.0 | 3871.6 | 2414.4 | 1076.3 |
| 2 | 329.7 | 319.1 | −4.3 | 54.1 | 24.4 | 159.7 | −303.9 | 638.1 | 1668.6 | 271.0 | 65.0 | 3910.8 | 2438.7 | 1091.0 |
| 3 | 334.4 | 335.9 | −13.4 | 44.7 | 20.5 | 192.9 | −317.2 | 651.6 | 1670.1 | 273.0 | 35.0 | 3943.7 | 2459.2 | 1103.5 |
| 4 | 337.1 | 349.9 | −16.7 | 23.4 | 12.1 | 220.8 | −334.0 | 664.7 | 1682.9 | 274.0 | 25.0 | 3963.1 | 2471.3 | 1110.8 |
| 5 | 341.5 | 357.8 | −7.6 | 13.0 | 13.5 | 234.5 | −341.5 | 676.5 | 1699.1 | 276.0 | 25.0 | 3984.8 | 2484.8 | 1119.0 |
| 6 | 347.1 | 374.1 | −3.9 | 9.6 | 20.4 | 230.0 | −345.4 | 685.8 | 1726.2 | 277.0 | 25.0 | 4017.6 | 2505.2 | 1131.4 |
| 7 | 350.7 | 390.7 | −3.6 | 8.1 | 27.7 | 224.4 | −349.0 | 694.6 | 1766.2 | 277.0 | 25.0 | 4062.0 | 2532.8 | 1148.2 |
| 8 | 354.3 | 407.6 | −3.5 | 8.0 | 36.0 | 219.4 | −352.5 | 703.3 | 1819.5 | 277.0 | 25.0 | 4119.9 | 2568.8 | 1170.1 |
| 9 | 357.8 | 425.1 | −3.5 | 8.0 | 44.7 | 215.3 | −356.1 | 712.1 | 1886.8 | 277.0 | 25.0 | 4191.7 | 2613.5 | 1197.2 |
| 10 | 363.2 | 443.1 | −3.5 | 6.3 | 51.5 | 212.5 | −359.6 | 719.2 | 1966.8 | 277.0 | 25.0 | 4274.5 | 2665.0 | 1228.5 |

### B · Integrated Awards

**$59.95 per share**, unfloored and floored. Repeat integrated wins put more content through the same plants, earning better utilization and spreading engineering costs. Launches drive the acceleration in periods 2–5. As those awards mature, gains slow, competition takes back part of the margin and period-10 sales growth reaches 2.5%.

| P | Americas | EMEA | Asia | Elim | Sales | Gross profit | EBIT | EBIT % | Interest | Tax | JV | NCI | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7378.8 | 4528.9 | 3182.1 | 90.4 | 14999.4 | 1030.7 | 447.9 | 3.0 | 182.7 | 105.8 | 73.6 | 82.3 | 150.7 |
| 2 | 7644.4 | 4474.5 | 3325.3 | 92.7 | 15351.5 | 1094.6 | 505.7 | 3.3 | 187.3 | 116.1 | 77.0 | 84.4 | 194.8 |
| 3 | 8011.3 | 4523.7 | 3493.2 | 96.2 | 15932.1 | 1182.2 | 581.8 | 3.7 | 193.1 | 131.2 | 83.0 | 87.6 | 252.9 |
| 4 | 8367.8 | 4627.8 | 3653.9 | 99.9 | 16549.6 | 1279.3 | 665.5 | 4.0 | 199.2 | 148.9 | 89.0 | 91.0 | 315.3 |
| 5 | 8694.2 | 4750.4 | 3805.5 | 103.5 | 17146.6 | 1366.6 | 738.5 | 4.3 | 188.2 | 170.0 | 95.0 | 94.3 | 380.9 |
| 6 | 8989.8 | 4883.4 | 3942.5 | 106.9 | 17708.9 | 1434.4 | 791.5 | 4.5 | 192.1 | 182.0 | 101.0 | 97.4 | 421.0 |
| 7 | 9268.5 | 5020.2 | 4072.6 | 110.2 | 18251.1 | 1474.7 | 812.6 | 4.5 | 195.1 | 186.1 | 106.0 | 100.4 | 437.1 |
| 8 | 9528.0 | 5155.7 | 4198.9 | 113.3 | 18769.3 | 1507.2 | 824.9 | 4.4 | 198.5 | 188.4 | 111.0 | 103.2 | 445.7 |
| 9 | 9780.5 | 5289.8 | 4324.9 | 116.4 | 19278.7 | 1538.4 | 836.1 | 4.3 | 202.6 | 190.1 | 115.0 | 106.0 | 452.3 |
| 10 | 10025.0 | 5422.0 | 4433.0 | 119.3 | 19760.7 | 1565.0 | 843.6 | 4.3 | 207.4 | 190.7 | 119.0 | 108.7 | 455.8 |

| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner CF | Closing WC | Program | Fixed | JV book | Reserve | Net assets | Debt | Common eq. |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 326.2 | 318.4 | 34.0 | 69.3 | 59.4 | 114.6 | −300.0 | 631.5 | 1683.1 | 269.5 | 110.0 | 3876.4 | 2417.4 | 1078.1 |
| 2 | 339.3 | 353.1 | 8.3 | 96.3 | 73.6 | 150.1 | −291.7 | 675.5 | 1696.9 | 277.5 | 65.0 | 3994.8 | 2491.0 | 1122.8 |
| 3 | 356.9 | 398.3 | 4.9 | 81.3 | 79.4 | 204.7 | −286.8 | 716.9 | 1738.4 | 288.5 | 35.0 | 4122.4 | 2570.4 | 1171.0 |
| 4 | 369.1 | 422.0 | −7.8 | 54.8 | 62.2 | 277.6 | −294.6 | 753.0 | 1791.3 | 299.5 | 26.0 | 4222.3 | 2632.5 | 1208.8 |
| 5 | 380.7 | 437.2 | −5.5 | 35.9 | 54.1 | 348.0 | −300.1 | 780.2 | 1847.9 | 309.5 | 26.0 | 4309.3 | 2686.6 | 1241.7 |
| 6 | 389.6 | 458.5 | −22.2 | 20.0 | 41.5 | 395.8 | −322.3 | 793.4 | 1916.8 | 317.5 | 26.0 | 4376.0 | 2728.1 | 1266.9 |
| 7 | 396.0 | 479.7 | −20.8 | 15.5 | 48.8 | 407.5 | −343.1 | 803.0 | 2000.5 | 324.5 | 26.0 | 4454.4 | 2776.9 | 1296.5 |
| 8 | 403.5 | 500.7 | −17.2 | 11.7 | 57.0 | 411.1 | −360.4 | 810.8 | 2097.6 | 329.5 | 26.0 | 4546.0 | 2833.9 | 1331.1 |
| 9 | 408.7 | 521.8 | −17.5 | 12.4 | 67.2 | 411.5 | −377.9 | 821.3 | 2210.8 | 332.5 | 26.0 | 4654.0 | 2901.1 | 1371.9 |
| 10 | 415.0 | 542.6 | −17.4 | 7.7 | 73.4 | 411.2 | −395.2 | 829.9 | 2338.4 | 332.5 | 26.0 | 4772.0 | 2974.4 | 1416.5 |

### C · Network Erosion

**$8.56 per share**, unfloored and floored. Americas and EMEA lose content at renewals faster than they can remove fixed costs. Common owners supply cash in periods 4–7. Plant closures and the stabilization of retained work restore some overhead absorption from period 6 onward. The smaller business grows 1.5% in period 10.

| P | Americas | EMEA | Asia | Elim | Sales | Gross profit | EBIT | EBIT % | Interest | Tax | JV | NCI | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7322.1 | 4505.8 | 3163.5 | 89.8 | 14901.6 | 1008.1 | 424.3 | 2.8 | 182.7 | 99.6 | 72.5 | 82.3 | 132.2 |
| 2 | 7204.9 | 4316.6 | 3198.3 | 88.3 | 14631.4 | 946.7 | 355.3 | 2.4 | 187.0 | 86.8 | 70.0 | 83.4 | 68.1 |
| 3 | 6988.8 | 4100.7 | 3207.9 | 85.8 | 14211.6 | 862.6 | 270.4 | 1.9 | 187.7 | 67.8 | 68.0 | 81.0 | 1.9 |
| 4 | 6828.0 | 3924.4 | 3211.1 | 83.8 | 13879.7 | 798.1 | 221.5 | 1.6 | 187.5 | 58.2 | 67.0 | 79.1 | −36.4 |
| 5 | 6752.9 | 3818.4 | 3230.3 | 82.8 | 13718.9 | 777.9 | 218.8 | 1.6 | 206.0 | 53.3 | 67.0 | 78.2 | −51.7 |
| 6 | 6712.4 | 3765.0 | 3269.1 | 82.5 | 13664.0 | 788.4 | 243.9 | 1.8 | 206.4 | 58.9 | 68.0 | 77.9 | −31.3 |
| 7 | 6725.8 | 3746.2 | 3318.1 | 82.7 | 13707.4 | 810.1 | 274.5 | 2.0 | 206.2 | 66.4 | 69.0 | 78.1 | −7.3 |
| 8 | 6783.0 | 3774.3 | 3372.9 | 83.6 | 13846.6 | 837.7 | 303.0 | 2.2 | 206.1 | 71.3 | 70.0 | 78.9 | 16.7 |
| 9 | 6874.6 | 3821.4 | 3421.8 | 84.7 | 14033.1 | 858.8 | 322.0 | 2.3 | 206.3 | 75.2 | 71.0 | 80.0 | 31.5 |
| 10 | 6977.7 | 3878.8 | 3469.7 | 86.0 | 14240.2 | 871.5 | 329.5 | 2.3 | 207.0 | 76.2 | 72.0 | 81.2 | 37.1 |

| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner CF | Closing WC | Program | Fixed | JV book | Reserve | Net assets | Debt | Common eq. |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 322.6 | 310.2 | 36.0 | 64.8 | 54.9 | 98.9 | −298.0 | 627.4 | 1678.6 | 268.8 | 110.0 | 3869.3 | 2412.9 | 1075.4 |
| 2 | 314.6 | 299.9 | 42.0 | −12.5 | 9.2 | 62.5 | −256.1 | 604.3 | 1663.9 | 268.8 | 100.0 | 3884.1 | 2422.2 | 1081.0 |
| 3 | 298.4 | 278.5 | 35.8 | −20.2 | −2.7 | 3.5 | −220.3 | 574.1 | 1644.0 | 267.8 | 90.0 | 3879.8 | 2419.4 | 1079.3 |
| 4 | 281.8 | 260.9 | 26.0 | 1.2 | 3.9 | −38.8 | −194.3 | 549.6 | 1623.2 | 267.8 | 65.0 | 3886.1 | 2423.4 | 1081.7 |
| 5 | 270.3 | 256.5 | 16.0 | 5.7 | 5.0 | −54.7 | −178.3 | 535.0 | 1609.5 | 267.8 | 45.0 | 3894.1 | 2428.4 | 1084.7 |
| 6 | 266.4 | 264.0 | −4.8 | 2.5 | −2.9 | −29.6 | −183.1 | 527.4 | 1607.1 | 267.8 | 35.0 | 3889.4 | 2425.5 | 1083.0 |
| 7 | 267.3 | 273.4 | −8.8 | 1.1 | −1.0 | −6.7 | −191.9 | 523.6 | 1613.2 | 267.8 | 30.0 | 3887.9 | 2424.5 | 1082.4 |
| 8 | 271.4 | 284.8 | −10.3 | 1.5 | 2.9 | 14.9 | −202.2 | 523.4 | 1626.7 | 267.8 | 28.0 | 3892.6 | 2427.4 | 1084.2 |
| 9 | 276.5 | 297.4 | −11.1 | 3.0 | 8.0 | 26.6 | −213.3 | 524.8 | 1647.7 | 267.8 | 26.0 | 3905.5 | 2435.4 | 1089.0 |
| 10 | 282.0 | 310.7 | −14.5 | 2.6 | 10.5 | 30.7 | −227.8 | 526.9 | 1676.4 | 267.8 | 25.0 | 3922.3 | 2445.9 | 1095.4 |

### D · JV Reset

**$24.63 per share**, unfloored and floored. The middle case is a negotiated loss of program access and economic rights, with lower JV earnings and distributions and no sale proceeds. Americas and EMEA follow A. Asia begins to recover on controlled platforms after period 3, while recurring royalties, sourcing economics and distributions remain weaker in aggregate. Period-10 group growth is approximately 2.0%.

| P | Americas | EMEA | Asia | Elim | Sales | Gross profit | EBIT | EBIT % | Interest | Tax | JV | NCI | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7366.8 | 4525.8 | 3156.9 | 90.1 | 14959.3 | 1016.8 | 435.2 | 2.9 | 182.7 | 102.5 | 69.6 | 82.1 | 137.5 |
| 2 | 7551.0 | 4453.4 | 3153.7 | 90.9 | 15067.1 | 1005.0 | 425.0 | 2.8 | 187.2 | 100.7 | 52.0 | 82.9 | 106.3 |
| 3 | 7792.6 | 4462.3 | 3126.9 | 92.3 | 15289.5 | 1022.9 | 439.8 | 2.9 | 190.6 | 105.2 | 38.0 | 84.1 | 97.9 |
| 4 | 7999.1 | 4511.4 | 3173.8 | 94.1 | 15590.2 | 1057.0 | 470.5 | 3.0 | 193.6 | 112.6 | 38.0 | 85.7 | 116.6 |
| 5 | 8191.1 | 4585.8 | 3257.9 | 96.2 | 15938.6 | 1090.2 | 493.0 | 3.1 | 196.2 | 118.0 | 40.0 | 87.7 | 131.2 |
| 6 | 8363.1 | 4672.9 | 3342.6 | 98.3 | 16280.4 | 1116.8 | 508.2 | 3.1 | 197.0 | 122.0 | 42.0 | 89.5 | 141.6 |
| 7 | 8530.3 | 4766.4 | 3417.9 | 100.3 | 16614.3 | 1141.4 | 519.0 | 3.1 | 198.1 | 124.7 | 44.0 | 91.4 | 148.8 |
| 8 | 8700.9 | 4861.7 | 3486.2 | 102.3 | 16946.6 | 1164.2 | 528.0 | 3.1 | 199.6 | 126.9 | 46.0 | 93.2 | 154.4 |
| 9 | 8875.0 | 4959.0 | 3555.9 | 104.3 | 17285.5 | 1187.5 | 538.9 | 3.1 | 201.5 | 128.3 | 48.0 | 95.1 | 162.0 |
| 10 | 9052.5 | 5058.1 | 3623.5 | 106.4 | 17627.7 | 1211.0 | 549.8 | 3.1 | 204.3 | 130.5 | 50.0 | 97.0 | 168.2 |

| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner CF | Closing WC | Program | Fixed | JV book | Reserve | Net assets | Debt | Common eq. |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 324.4 | 313.4 | 34.8 | 68.2 | 57.2 | 102.8 | −299.2 | 629.8 | 1680.0 | 270.0 | 110.0 | 3873.0 | 2415.2 | 1076.8 |
| 2 | 327.0 | 320.9 | 20.4 | 56.3 | 44.0 | 79.6 | −278.7 | 637.3 | 1673.9 | 279.0 | 70.0 | 3943.7 | 2459.2 | 1103.5 |
| 3 | 327.2 | 327.2 | 11.2 | 51.5 | 39.0 | 74.2 | −267.6 | 648.3 | 1673.9 | 295.0 | 45.0 | 4006.3 | 2498.2 | 1127.2 |
| 4 | 330.5 | 335.2 | −9.9 | 32.4 | 16.9 | 106.3 | −277.5 | 656.3 | 1678.6 | 306.0 | 31.0 | 4033.5 | 2515.1 | 1137.4 |
| 5 | 334.7 | 341.1 | −11.0 | 22.6 | 11.2 | 124.4 | −288.5 | 664.6 | 1685.0 | 316.0 | 26.0 | 4051.5 | 2526.2 | 1144.2 |
| 6 | 338.6 | 356.6 | −11.1 | 14.4 | 13.2 | 133.6 | −299.6 | 670.8 | 1702.9 | 324.0 | 25.0 | 4072.7 | 2539.5 | 1152.3 |
| 7 | 342.3 | 372.2 | −11.1 | 11.7 | 19.0 | 137.2 | −310.7 | 676.2 | 1732.9 | 331.0 | 25.0 | 4103.3 | 2558.5 | 1163.8 |
| 8 | 347.4 | 388.1 | −11.3 | 10.3 | 24.8 | 139.3 | −322.0 | 681.3 | 1773.6 | 337.0 | 25.0 | 4143.1 | 2583.2 | 1178.8 |
| 9 | 350.9 | 404.6 | −9.9 | 13.7 | 35.8 | 140.3 | −331.9 | 689.7 | 1827.3 | 343.0 | 25.0 | 4200.6 | 2619.0 | 1200.6 |
| 10 | 356.1 | 421.4 | −11.9 | 11.9 | 40.7 | 143.4 | −343.7 | 696.3 | 1892.6 | 349.0 | 25.0 | 4266.0 | 2659.7 | 1225.3 |

### E · Creditor Restructuring

**$0.00 per share** floored. The **unfloored claims shortfall is equivalent to −$24.96 per share** discounted from November 30, 2030, the modeled funding-failure date near the revolver maturity. The recovery exercise uses going-out asset values and assumes senior claims absorb all proceeds. The negative figure measures how far the claims are from leaving a residual for common shareholders.

| Recovery calculation | Amount |
|---|---:|
| Cash remaining in distress | 350.0 |
| Receivables at 70% of 1,975 | 1,382.5 |
| Inventory at 45% of 690 | 310.5 |
| PP&E at 35% of 1,401 | 490.4 |
| Affiliate stakes at 45% of 267 | 120.2 |
| Other assets excluding operating lease assets, at 20% of 1,214 | 242.8 |
| Assets held for sale at 50% of 20 | 10.0 |
| Goodwill and other standalone intangible recovery | 0.0 |
| **Gross realizations** | **2,906.3** |
| November-adjusted debt, trade creditors and employee accruals | 5,416.0 |
| Priority and process costs, lease rejection and pension | 304.0 |
| **Claims included** | **5,720.0** |
| **Unfloored residual at recovery date** | **−2,813.7** |

### Terminal and present-value bridge

Period-11 NOPAT is EBIT before affiliate earnings less modeled unlevered cash taxes. Period-11 NI includes affiliate earnings, minority income, opening-debt interest and levered cash taxes. Capex is set as the residual that makes the period-11 reinvestment formula agree with D&A, working capital and other operating investment. The explicit forecast converges to that capex ratio in period 10.

| Line | A | B | C | D |
|---|---:|---:|---:|---:|
| Perpetual growth `g` | 2.00% | 2.50% | 1.50% | 1.95% |
| Discount rate `r` | 9.34% | 9.34% | 9.34% | 9.34% |
| Return on new capital `R` | 9.34% | 11.00% | 9.34% | 9.34% |
| `g/R`, share of NOPAT reinvested | 21.41% | 22.73% | 16.06% | 20.88% |
| Period-11 NOPAT | 408.6 | 616.1 | 204.5 | 375.5 |
| Period-11 NI to common | 248.6 | 467.2 | 39.3 | 172.0 |
| Period-11 net investment | 87.5 | 140.0 | 32.9 | 78.4 |
| Period-11 net borrowing | 54.4 | 87.1 | 20.4 | 48.8 |
| Period-11 owner cash flow | 215.6 | 414.3 | 26.9 | 142.4 |
| Terminal value at period 10 | 2,937.0 | 6,056.3 | 343.1 | 1,927.1 |
| PV of periods 1–10 | 1,235.1 | 1,807.4 | 94.1 | 712.7 |
| PV of terminal value | 1,202.6 | 2,479.8 | 140.5 | 789.1 |
| Excess assets | 440.7 | 440.7 | 440.7 | 440.7 |
| **Unfloored equity value** | **2,878.4** | **4,727.9** | **675.3** | **1,942.4** |

For comparison with `R`, Adient’s FY2026 **after-tax book ROIC was 6.77%, or 9.25% before the separately reported restructuring charge**, using 25% normalized tax on $295 million or $403 million of core EBIT and $3,267.5 million of average core capital. That denominator is research’s average carrying debt plus total equity and redeemable minorities, less all cash and equity-method investments. The historical figure is an average return on existing invested capital. `R` measures the assumed marginal return on terminal reinvestment. [Adient FY2026 Form 10-K, income statement, balance sheet and Notes 9 and 17](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm)

## Material assumptions and evidence

Source retrieval dates are **November 30, 2026, Central time**. Filed balances and management guidance are sourced. Ratios and arithmetic identified below are derived. Forecast rates, financing terms, recoveries and allocations are judgments.

| Assumption | Value and coverage | Evidence |
|---|---|---|
| As-of-date rate | A–E use the nominal Treasury par yield and the November monthly ERP in the constants line. The Damodaran page also shows a December 1 observation dated after the November 30 valuation date. | [U.S. Treasury, November 2026 par curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran, NYU Stern, Equity Risk Premiums, current and prior-month entries](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text) |
| Cash at valuation date and assets above operating needs | A–D start from $886 cash less $300 operating minimum, $100 reserved for potentially trapped cash, $25 principal redeemed, $1 redemption premium and $19.333 estimated October–November cash use. The last term applies two-thirds to the average of the prior two first quarters’ $80/$109 operating cash, $65/$64 capex and $76/$42 minority dividends. The $100 reserve is a judgment because legal-entity cash availability is undisclosed. All associates remain in operating valuation and income from excess cash is excluded. Unreported buyback, FX and nonoperating cash movements receive no separate estimate. | [Adient FY2026 Form 10-K, balance sheet and Notes 1, 9, 16 and 18](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Adient FY2026 Q1 Results, cash-flow statements](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000022/a02042026adientform8-kex991.htm) |
| Period 1 and guidance | A–D first build FY2027 from FY2026 segment sales of $7,369/$4,742/$3,148. Volume inputs are −2%/−3%/−2%, awards and exits +2%/−1.5%/+3%, and price, recoveries and FX −0.4%/+0.2%/−0.7%. After $90 eliminations, FY2027 sales are $14,945.1. The fiscal build uses 6.82% gross margin, 2.82% administration, 0.62% net R&D, 0.22% SBC, $35 of new restructuring expense, $324 D&A, $312 capex, $73 JV earnings, $74 JV distributions and $82 minority income. This gives a **$902.1 adjusted EBITDA proxy**, inside guidance of $900–925. Q4 annualizes to $14,920 sales and $916 adjusted EBITDA. The modeled EBITDA is lower because it carries launch, mix and customer-volume pressure through the fiscal year. | [Adient FY2026 Q4 presentation, slides 8–12 and 17, results and guidance](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf), [Adient FY2026 Form 10-K, Item 7 regional results and Note 17](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) |
| Calendar splice and working-capital reset | Period 1 includes **December 2026–September 2027 plus October–November 2027**. October–November weights are estimated as two-thirds of the prior December quarter’s segment sales share, using $1,642/$1,205/$819 and $22 eliminations. Income and recurring cash items use the consolidated weight, based on $3,644/$15,168. Working capital and program assets start at the filed September balances because monthly accounts are unavailable. Period 1 resets closing WC to −2.00% of sales and program assets to 4.21%. Together these absorb roughly $57–67 across outcomes, covering the modeled reversal of FY2026 timing benefits. The cash stub above captures the two months already elapsed before valuation. From period 2, the scenario rates apply to each November-ended year. | [Adient FY2026 Q1 Results, Segment Results and cash-flow statements](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000022/a02042026adientform8-kex991.htm), [Adient FY2026 Q4 presentation, slides 13 and 17, tooling, tariff refunds and cash guidance](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf) |
| Opening invested capital and classifications | September invested capital is **$3,781** from $2,352 carrying debt + $1,634 ordinary equity + $293 noncontrolling equity + $88 redeemable minorities − $586 cash above the required operating balance. For the forecast, gross debt opens at **$2,358** after redemption. The corresponding common book balance is **$1,042**. Operating leases are $267 of right-of-use assets and $267 of obligations, held matched, with rent in costs. Finance leases embedded in reported borrowings are financing. The $74 net pension deficit is operating and held flat, with normalized cash cost assumed to match expense. Trade payables, supplier-finance invoices, accrued taxes and restructuring reserves are operating. Sold receivables stay out of receivables, consistent with the filed presentation. Minority interests are a separate equity claim. | [Adient FY2026 Form 10-K, balance sheet and Notes 1, 8–9, 14–16](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) |
| Operating balance roll-forward | Opening modeled WC is **−$334** from cash $300, receivables $1,975, inventory $690, trade payables $2,654 and other net current operating liabilities $645. Opening program assets **$610** include $303 of itemized reimbursable engineering, $136 tooling and $171 upfront payments. The filing rounds total engineering to $304. Fixed assets of **$1,691** roll by capex less D&A. Goodwill **$1,808** stays fixed. Other net long operating liabilities start at **$32** and scale to sales. The operating restructuring reserve opens at **$155**. Trade balance detail for all cases uses cash/receivables/inventory/payables of **2.00%/13.10%/4.60%/17.60% of sales**, with other current accounts taking the remaining difference to modeled WC. The balance roll assumes NCI payouts equal modeled NCI earnings over the cycle and holds minority capital flat. | [Adient FY2026 Form 10-K, pp. 59–61 and Notes 1–2, 8, 14–15 and 18](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) |
| Costs and margins | The historical starting point is FY2026 gross profit of $958 on $15,168 of sales, and SG&A of $555 with $95 of net research and $34 of SBC. At group level, gross margin is built from the FY2027 rate plus scenario changes in material costs and pricing, utilization and footprint savings. Overhead then follows scale, and net R&D and SBC remain expensed. A’s lasting gross uplift above FY2027 is **0.20 points** from **0.05 material/price and 0.15 plant**. B retains **1.10 points** from **0.40 and 0.70**. C loses **0.70 points** from **−0.30 and −0.40**. D retains **0.05 points** from **−0.10 and +0.15**. Terminal overhead/net R&D ratios are **2.80%/0.62%**, **2.70%/0.65%**, **2.88%/0.58%** and **2.82%/0.62%** for A–D. SBC is **0.22% of sales** in every period. Period-10 restructuring expense is **$16/$16/$18/$16**. | [Adient FY2026 Form 10-K, Item 7 gross profit, SG&A and regional margins, Notes 1, 15 and 17](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Adient FY2026 Q4 presentation, slides 5–6 and 12, sourcing wins and performance bridge](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf), [Lear Q3 2026 Results, Orion plant and competitive awards](https://www.sec.gov/Archives/edgar/data/842162/000084216226000090/lear-2026oct30_8xkxex991.htm) |
| Reinvestment and restructuring cash | FY2024–26 capex of $266/$245/$311 and D&A of $332/$325/$333 frame the initial ratios. By period 5, capex/D&A are **2.20%/2.10%** A, **2.55%/2.22%** B, **1.87%/1.97%** C and **2.14%/2.10%** D. The period-10 capex/D&A ratios are **2.46%/2.02%**, **2.75%/2.10%**, **2.18%/1.98%**, and **2.39%/2.02%**. B carries more plant and automation spending to support bundled awards. C initially harvests a shrinking footprint and then restores replacement spending. Closing period-10 WC/program ratios are **−2.00%/4.00%**, **−2.00%/4.20%**, **−1.60%/3.70%**, and **−1.95%/3.95%**. Other investment includes program assets, other noncurrent operating movements, use of opening restructuring reserves, retained JV earnings and small JV investments. Restructuring cash equals new charges plus the fall in reserves. The modeled P1 payment is $78–82. Adient used $83 against reserves in FY2026 and presented $105 under a broader cash definition. | [Adient FY2026 Form 10-K, Item 7 and Notes 1–3, 15 and 17](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Adient FY2026 Q4 presentation, slide 13](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf) |
| JV cash and minority claims | A–D period-10 JV earnings/distributions are **89/89, 119/119, 72/72 and 50/44**. D’s period-3 earnings/distributions reach **38/28** before controlled programs begin to recover. Incremental stakes are modest and end before the terminal period. No transaction proceeds enter D. Minority income after the P1 splice is **0.55% of sales** in A, B and D and **0.57%** in C, where minority operations retain a somewhat larger share of group activity. Starting anchors are $80 FY2026 equity income, $110 affiliate dividends in the management bridge, $82 minority income and $92 minority dividends. JV earnings in excess of distributions are an investment and receive no excess-asset credit. | [Adient FY2026 Form 10-K, cash-flow statements and Notes 3, 17–18](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Adient FY2026 Q4 presentation, slide 13](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf), [Adient September 30, 2021 Form 8-K, Item 2.01, Yanfeng transaction](https://www.sec.gov/Archives/edgar/data/1670541/000119312521287328/d216144d8k.htm) |
| Cash taxes | A–D pay **25% of positive EBIT less interest**, plus a sales-based allowance for tax payable in profitable jurisdictions alongside unusable losses elsewhere, less modeled loss-carryforward savings. The allowance starts at **0.31% of sales** and reaches **0.24%/0.16%/0.32%/0.25%** for A–D. Temporary loss benefits start at **$7** and fade to zero, peaking at **$9** in B. FY2026 booked $115 on $180 pretax income, about 64%, while FY2024–26 cash tax was $96/$92/$127. Irish statutory tax is 12.5%, U.S. federal tax is 21%, and the company reports a broader statutory range in its other material jurisdictions. The filed $9.2 billion global loss pool has $8.2 billion offset by valuation allowances. The model gives credit through forecast taxes only. | [Adient FY2026 Form 10-K, Item 7 income tax discussion and Note 16](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [IRS Publication 542, Tax Rates](https://www.irs.gov/publications/p542), [Adient November 4, 2026 Form 8-K, Exhibit 99.1, U.S. tax attributes](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000115/adientnolreleasenov2026.htm) |
| Financing and shortfalls | A–D borrow **`L × (capex − D&A + ΔWC + other investment)`**. Negative borrowing repays debt. Opening-debt interest is **7.75%** through period 4, giving approximately $183 in P1 against guidance of $180–185. From period 5 the blended refinancing rates are **7.50%/7.15%/8.50%/7.80%**. These are judgments around the filed note coupons and recent loan refinancing. Existing debt rolls in the going-concern paths. In C, incremental borrowing during the weakest periods is small, with net borrowing of about $4 and $5 in periods 4 and 5. Common owners fund operating cash shortfalls at the discount rate, leaving the diluted count unchanged. Share repurchases and cash accumulation are treated as uses of distributable cash. | [Adient FY2026 Form 10-K, Note 9](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Adient amended revolving credit agreement, borrowing-base terms and §10.11](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000118/adient-amendmentno5confo.htm), [Adient FY2026 Q4 presentation, slides 14 and 17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf) |
| Long-term growth and sensitivity conventions | `g` is a nominal, mature-company judgment. It trades off industry production growth, competitive price reductions and sustained content gains, using the Fed’s 2% long-run inflation objective as an anchor. The minus/plus tests use **8.34% and 10.34%**. `R` tracks the tested rate in A, C and D and stays **11%** in B. The no-new-borrowing test sets incremental net borrowing to zero and rolls existing debt. The frozen-ratios test holds period-5 EBIT margin and capex, D&A and closing WC ratios from period 6 onward. To preserve the specified `g/R` terminal net investment with those ratios locked, implied period-11 other investment is **$83.9/$83.1/$37.6/$76.7**. Those residuals are sensitivity mechanics. The Gordon calculation applies `g` to cash beyond period 11 after charging interest on actual period-10 closing debt in period 11. | [Federal Reserve, Statement on Longer-Run Goals and Monetary Policy Strategy, reaffirmed January 2026](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf), [Adient FY2026 Form 10-K, Items 1 and 7, sourcing and production](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) |
| E asset recovery | The haircuts and $350 remaining cash in E are judgments. Claims use the November debt balance, $2,654 trade payables and $404 employee accruals, plus **$150** of process and priority costs, **$80** of lease rejection and **$74** net pension. The calculation leaves out other operating liabilities that would further reduce any common recovery. Asset condition, creditor priority by entity and actual disposition proceeds are unknown. | [Adient FY2026 Form 10-K, balance sheet and Notes 8–9 and 14](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Marelli, June 11, 2025 Chapter 11 announcement, debt conversion and ownership terms](https://www.marelli.com/en/news/marelli-voluntary-us-chapter-11.html) |

The annual segment build below gives the remaining revenue inputs. Each series runs **P2 through P10**, in percentage points. For each segment and period, growth is volume plus net price/FX plus awards, content and roll-offs. Intersegment eliminations are **0.60% of gross segment sales** after the splice. The volume paths are common so the differences in market share and content remain visible. B accelerates as integrated awards reach production, C contracts through successive renewals, and D’s Asia rebound begins after the partner reset. These rates are judgments informed by Adient’s production exposure, the Nissan award and the shift toward local Chinese OEMs. [Adient FY2026 Form 10-K, Item 1 sourcing and Item 7 regional bridges](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Adient FY2026 Q4 presentation, slides 5–6, 10 and 16](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf)

| Driver | Americas | EMEA | Asia |
|---|---|---|---|
| Volume, A–D | 1, 1.3, 1.2, 1.1, 1, 1, 1, 1, 1 | 0, 0.5, 0.7, 0.8, 0.8, 0.8, 0.8, 0.8, 0.8 | 2, 2, 1.8, 1.8, 1.6, 1.5, 1.5, 1.5, 1.5 |
| Net price/FX, A/B/D | 0.4, 0.4, 0.45, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5 | 0.2, 0.3, 0.4, 0.45, 0.5, 0.5, 0.5, 0.5, 0.5 | 0.3, 0.35, 0.4, 0.45, 0.5, 0.5, 0.5, 0.5, 0.5 |
| Net price/FX, C | −0.2, −0.3, −0.3, −0.2, 0, 0.1, 0.25, 0.35, 0.4 | Same as Americas | Same as Americas |
| Awards/content, A | 1.1, 1.5, 1, 0.8, 0.6, 0.5, 0.5, 0.5, 0.5 | −1.8, −0.6, 0, 0.4, 0.6, 0.7, 0.7, 0.7, 0.7 | 1, 1, 0.7, 0.5, 0.3, 0.1, 0, 0, 0 |
| Awards/content, B | 2.2, 3.1, 2.8, 2.3, 1.9, 1.6, 1.3, 1.15, 1 | −1.4, 0.3, 1.2, 1.4, 1.5, 1.5, 1.4, 1.3, 1.2 | 2.2, 2.7, 2.4, 1.9, 1.5, 1.3, 1.1, 1, 0.5 |
| Awards/content, C | −2.4, −4, −3.2, −2, −1.6, −0.9, −0.4, 0, 0.1 | −4, −5.2, −4.7, −3.3, −2.2, −1.4, −0.3, 0.1, 0.3 | −0.7, −1.4, −1.4, −1, −0.4, −0.1, −0.1, −0.4, −0.5 |
| Awards/content, D | Same as A | Same as A | −2.4, −3.2, −0.7, 0.4, 0.5, 0.25, 0, 0, −0.1 |

Each period’s margin is built from those sales and the operating cost rates. The following paths show the combined material/price and footprint effect on gross margin, overhead and restructuring before net R&D and SBC. P1 uses the fiscal splice above. Rate arrays are percent of sales, gross changes are percentage points, and restructuring charges are dollars in millions. [Adient FY2026 Form 10-K, Item 7 margin bridges and Note 15 restructuring](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm)

| ID | Gross margin change from 6.82%, P2–10 | Overhead, P2–10 | New restructuring expense, P2–10 |
|---|---|---|---|
| A | +0.16, +0.30, +0.40, +0.41, +0.35, +0.29, +0.25, +0.22, +0.20 | 2.79, 2.78, 2.77, 2.77, 2.78, 2.79, 2.80, 2.80, 2.80 | 25, 18, 14, 14, 14, 14, 15, 15, 16 |
| B | +0.31, +0.60, +0.91, +1.15, +1.28, +1.26, +1.21, +1.16, +1.10 | 2.79, 2.76, 2.73, 2.70, 2.67, 2.67, 2.68, 2.69, 2.70 | 27, 22, 18, 16, 16, 16, 16, 16, 16 |
| C | −0.35, −0.75, −1.07, −1.15, −1.05, −0.91, −0.77, −0.70, −0.70 | 2.90, 2.98, 3.03, 3.02, 2.98, 2.94, 2.91, 2.89, 2.88 | 50, 55, 45, 35, 28, 23, 21, 19, 18 |
| D | −0.15, −0.13, −0.04, +0.02, +0.04, +0.05, +0.05, +0.05, +0.05 | 2.81, 2.81, 2.80, 2.80, 2.80, 2.81, 2.82, 2.82, 2.82 | 30, 25, 19, 17, 16, 16, 16, 16, 16 |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 3.29% | 7.02% gross margin, ordinary renewals, partial EMEA cost recovery and recurring restructuring. | None. Existing program incumbency expires at renewal. | 9.34% | None |
| B | 4.27% | 7.92% gross margin and lower overhead from repeat use of local assets. Americas supplies about half of period-10 sales, and repeated integrated awards in Asia add reach. The model retains only part of peak utilization and pricing gains. | Outcome-dependent cost and scale from recurring bundled awards and sufficient local production density. | 11.00% | January 2026 U.S. Auto Parts return on capital **12.17%** across 35 companies. The model discounts that broader industry benchmark for Adient’s lower observed returns and competitive rebidding. [Damodaran, NYU Stern, Margins and ROC, Auto Parts row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html) |
| C | 2.31% | 6.12% gross margin after a smaller footprint restores some absorption. Loss of full-seat content and recurring closure costs keep margins below A. | None. The affected network loses its cost advantage. | 9.34% | None |
| D | 3.12% | 6.87% gross margin as consolidated operations adjust to the China reset. The lasting loss of JV distributions also reduces owner cash below the EBIT line. | None. The affected JV position fails, while remaining running programs retain time-boxed protection. | 9.34% | None |

## Sensitivities

USD per share, floored at zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 40.84 | 33.07 | 31.95 | 40.33 |
| B | 70.15 | 52.37 | 51.91 | 60.62 |
| C | 8.84 | 8.32 | 6.98 | 2.57 |
| D | 27.29 | 22.50 | 20.51 | 25.05 |
| E | 0.00 | 0.00 | 0.00 | 0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Selective Renewal | 0.45 | $36.50 |
| B | Integrated Awards | 0.20 | $59.95 |
| C | Network Erosion | 0.20 | $8.56 |
| D | JV Reset | 0.10 | $24.63 |
| E | Creditor Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$32.59** |