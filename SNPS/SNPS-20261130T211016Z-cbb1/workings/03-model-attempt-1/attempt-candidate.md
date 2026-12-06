**SNPS constants, November 30, 2026** — `r = 0.0493 + 0.0441 = 0.0934` exactly. Nominal 10-year Treasury par yield **4.93%** on November 30, 2026. Damodaran implied U.S. ERP **4.41%** on November 1, 2026, trailing 12 months with adjusted payout. **190.684646 million** diluted common shares, **$1,853.906 million** net excess assets, and **L = 10,037.360 / 38,578.646 ≈ 26.017917%**, with the unrounded quotient used. Amounts are in USD millions except rates, ratios and per-share values. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Synopsys July 2026 Form 10-Q, cover, balance sheet and Notes 7, 9, 11 and 16](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm)

## Outcome schedules and values

Period 1 covers December 2026 through November 2027. Period 10 ends November 30, 2036. The annual schedules use period-end cash, fixed diluted shares and unrounded calculations. EDA includes residual Other. The Ansys product group is labeled S&A and includes semiconductor analysis. Design Automation is the sum of those two columns. `Other` in the cash-flow schedule includes purchases of operating capabilities, less old tax-credit use, plus cash tax from deferred tax liability runoff. A negative `ΔDebt` is repayment. Book tax is shown in the income schedule. Each base-case operating balance sheet reconciles in the decimal model. The script prints the full gross-profit and expense schedules, cash tax and present values, with a compact output option. [Synopsys Q3 FY2026 Financial Supplement, product-group definitions and revenue table](https://docs.publicnow.com/viewDoc?filename=45954%5CEXT%5C54539355DA691C76E0C90E3F86B2572C2C44D5B9_58C3B87B1EAB492C7798DF2E20EEFE524342166D.PDF#page=2), [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SNPS/SNPS-20261130T211016Z-cbb1/workings/03-model-dcf.ps1)

### A | Durable Workflows | $267.3160 per share, unfloored and floored

Renewals and increased design usage carry EDA and Ansys. Design IP recovers selectively. Owner cash flow rises through period 6, then levels off as integration savings mature and reinvestment rises.

| P | EDA | S&A | IP | Revenue | EBIT | Margin % | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5672.3 | 3329.4 | 2032.2 | 11033.8 | 1803.3 | 16.3 | 520.1 | 275.9 | 1007.3 | 1733.0 | 494.3 | 10.7 | 156.5 | -278.8 | 1800.0 |
| 2 | 6347.7 | 3659.3 | 2272.3 | 12279.3 | 2612.0 | 21.3 | 513.6 | 453.3 | 1645.2 | 1625.2 | 522.4 | 33.7 | 204.5 | -225.0 | 2284.8 |
| 3 | 7034.3 | 3985.3 | 2497.5 | 13517.1 | 3249.2 | 24.0 | 509.5 | 594.5 | 2145.1 | 1665.1 | 544.5 | 32.0 | 272.2 | -212.4 | 2749.2 |
| 4 | 7661.0 | 4300.6 | 2720.0 | 14681.6 | 3907.0 | 26.6 | 505.8 | 741.5 | 2659.8 | 1701.6 | 558.2 | 28.2 | 347.2 | -199.8 | 3227.9 |
| 5 | 8267.1 | 4597.8 | 2935.2 | 15800.1 | 4649.4 | 29.4 | 502.3 | 908.2 | 3238.8 | 1678.1 | 565.0 | 25.4 | 424.0 | -172.7 | 3729.8 |
| 6 | 8838.4 | 4869.6 | 3138.1 | 16846.1 | 5505.9 | 32.7 | 500.1 | 1101.3 | 3904.5 | 1551.5 | 564.3 | 21.9 | 504.7 | -119.8 | 4245.2 |
| 7 | 9361.0 | 5111.0 | 3323.6 | 17795.5 | 5767.9 | 32.4 | 496.8 | 1159.7 | 4111.5 | 1483.5 | 567.2 | 59.6 | 689.9 | -43.4 | 4234.9 |
| 8 | 9825.0 | 5339.6 | 3488.3 | 18652.9 | 6040.2 | 32.4 | 497.7 | 1219.4 | 4323.2 | 1348.3 | 564.3 | 59.9 | 884.4 | 41.7 | 4204.6 |
| 9 | 10264.5 | 5563.0 | 3644.4 | 19471.9 | 6481.9 | 33.3 | 503.4 | 1315.3 | 4663.3 | 1009.7 | 557.4 | 61.5 | 1080.1 | 179.3 | 4153.3 |
| 10 | 10693.9 | 5784.5 | 3796.8 | 20275.2 | 6875.2 | 33.9 | 516.9 | 1398.8 | 4959.5 | 695.3 | 547.4 | 63.8 | 1291.3 | 314.1 | 4066.3 |

### B | Co-Design Standard | $377.4119 per share, unfloored and floored

Paid production use of joint sign-off increases EDA and simulation scope and improves gross mix. Compute, validation and support costs rise early. Renewals and repeat deployments make those costs easier to spread by periods 4–6.

| P | EDA | S&A | IP | Revenue | EBIT | Margin % | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5821.7 | 3424.6 | 2042.8 | 11289.1 | 1925.8 | 17.1 | 520.1 | 302.2 | 1103.4 | 1737.7 | 524.9 | 53.0 | 209.2 | -247.3 | 1806.7 |
| 2 | 6805.8 | 3935.0 | 2306.5 | 13047.3 | 2955.5 | 22.7 | 514.3 | 527.3 | 1913.9 | 1651.9 | 587.1 | 55.5 | 280.9 | -189.5 | 2452.8 |
| 3 | 7881.7 | 4482.2 | 2579.0 | 14942.9 | 3891.6 | 26.0 | 511.1 | 733.6 | 2646.9 | 1721.4 | 650.0 | 58.1 | 381.6 | -164.4 | 3114.3 |
| 4 | 8970.3 | 5056.6 | 2834.6 | 16861.5 | 4918.8 | 29.2 | 509.1 | 961.3 | 3448.4 | 1795.2 | 708.2 | 56.6 | 499.1 | -138.2 | 3841.4 |
| 5 | 10030.2 | 5603.5 | 3087.1 | 18720.8 | 6058.6 | 32.4 | 508.2 | 1215.5 | 4334.8 | 1814.6 | 758.2 | 52.4 | 625.8 | -98.4 | 4614.7 |
| 6 | 11015.0 | 6102.8 | 3331.3 | 20449.1 | 7319.1 | 35.8 | 509.4 | 1498.1 | 5311.6 | 1735.5 | 797.5 | 45.8 | 762.0 | -33.9 | 5408.0 |
| 7 | 11886.3 | 6585.6 | 3561.6 | 22033.4 | 7867.8 | 35.7 | 508.7 | 1619.0 | 5740.1 | 1701.8 | 820.7 | 90.8 | 988.6 | 51.6 | 5593.3 |
| 8 | 12707.8 | 7040.7 | 3772.1 | 23520.7 | 8414.0 | 35.8 | 512.7 | 1738.3 | 6163.0 | 1602.2 | 835.0 | 92.8 | 1231.6 | 145.0 | 5750.8 |
| 9 | 13459.1 | 7457.0 | 3960.1 | 24876.2 | 9083.2 | 36.5 | 521.9 | 1883.5 | 6677.9 | 1299.0 | 839.6 | 93.0 | 1478.3 | 289.3 | 5855.3 |
| 10 | 14129.7 | 7828.5 | 4149.5 | 26107.7 | 9655.1 | 37.0 | 539.1 | 2005.5 | 7110.5 | 1017.1 | 835.4 | 92.8 | 1740.0 | 429.6 | 5889.0 |

### C | Custom IP Royalties | $315.1197 per share, unfloored and floored

Design Automation follows A. Custom engineering absorbs cash and depresses margins early. Successive customer programs add shipment royalties and improve IP gross mix as designs reach production.

| P | EDA | S&A | IP | Revenue | EBIT | Margin % | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5672.3 | 3329.4 | 2192.8 | 11194.4 | 1737.5 | 15.5 | 520.1 | 261.7 | 955.6 | 1736.0 | 514.9 | 116.7 | 180.1 | -240.5 | 1639.4 |
| 2 | 6347.7 | 3659.3 | 2675.2 | 12682.1 | 2634.1 | 20.8 | 515.6 | 457.6 | 1660.9 | 1635.5 | 558.0 | 72.6 | 252.1 | -195.8 | 2217.8 |
| 3 | 7034.3 | 3985.3 | 3258.4 | 14278.0 | 3417.0 | 23.9 | 513.1 | 630.1 | 2273.8 | 1687.0 | 599.7 | 79.7 | 352.1 | -170.6 | 2758.7 |
| 4 | 7661.0 | 4300.6 | 3900.5 | 15862.1 | 4275.7 | 27.0 | 511.6 | 820.6 | 2943.5 | 1739.0 | 634.5 | 81.8 | 467.5 | -144.4 | 3354.3 |
| 5 | 8267.1 | 4597.8 | 4552.3 | 17417.1 | 5265.2 | 30.2 | 511.3 | 1041.1 | 3712.8 | 1734.4 | 661.9 | 83.0 | 592.4 | -103.3 | 4006.5 |
| 6 | 8838.4 | 4869.6 | 5176.8 | 18884.8 | 6403.4 | 33.9 | 513.1 | 1295.9 | 4594.4 | 1629.8 | 679.9 | 81.4 | 727.7 | -36.6 | 4698.6 |
| 7 | 9361.0 | 5111.0 | 5736.7 | 20208.7 | 6811.0 | 33.7 | 513.4 | 1385.5 | 4912.2 | 1583.9 | 692.1 | 71.0 | 919.3 | 25.6 | 4839.3 |
| 8 | 9825.0 | 5339.6 | 6242.7 | 21407.3 | 7210.0 | 33.7 | 517.1 | 1472.4 | 5220.5 | 1470.2 | 695.7 | 66.4 | 1120.0 | 107.2 | 4915.7 |
| 9 | 10264.5 | 5563.0 | 6674.1 | 22501.6 | 7749.1 | 34.4 | 525.4 | 1589.2 | 5634.5 | 1152.0 | 691.9 | 62.7 | 1320.0 | 240.0 | 4951.9 |
| 10 | 10693.9 | 5784.5 | 7071.7 | 23550.0 | 8226.5 | 34.9 | 541.3 | 1690.7 | 5994.4 | 856.4 | 683.0 | 61.6 | 1534.6 | 370.1 | 4941.9 |

### D | IP Socket Loss | $214.2859 per share, unfloored and floored

Design Automation follows A. IP loses new design positions for several years and later stabilizes around the retained portfolio. EDA and Ansys earnings, plus the decline in legacy amortization, explain most of the recovery in consolidated margin.

| P | EDA | S&A | IP | Revenue | EBIT | Margin % | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5672.3 | 3329.4 | 1820.7 | 10822.3 | 1578.7 | 14.6 | 520.1 | 232.9 | 825.7 | 1729.1 | 476.2 | 25.4 | 111.6 | -290.3 | 1651.3 |
| 2 | 6347.7 | 3659.3 | 1744.9 | 11751.9 | 2229.6 | 19.0 | 520.9 | 377.6 | 1331.1 | 1609.9 | 488.9 | 53.7 | 130.4 | -243.8 | 2024.3 |
| 3 | 7034.3 | 3985.3 | 1644.4 | 12664.0 | 2666.7 | 21.1 | 523.2 | 475.8 | 1667.6 | 1635.8 | 496.4 | 56.4 | 163.2 | -239.3 | 2348.1 |
| 4 | 7661.0 | 4300.6 | 1599.0 | 13560.6 | 3113.6 | 23.0 | 525.1 | 577.2 | 2011.3 | 1656.7 | 499.0 | 59.0 | 198.9 | -234.1 | 2676.9 |
| 5 | 8267.1 | 4597.8 | 1600.4 | 14465.2 | 3635.8 | 25.1 | 526.4 | 696.5 | 2412.9 | 1615.9 | 497.6 | 62.6 | 232.2 | -214.3 | 3022.1 |
| 6 | 8838.4 | 4869.6 | 1617.7 | 15325.8 | 4261.8 | 27.8 | 528.2 | 840.1 | 2893.5 | 1469.7 | 490.4 | 63.9 | 265.9 | -169.0 | 3374.0 |
| 7 | 9361.0 | 5111.0 | 1650.7 | 16122.7 | 4567.1 | 28.3 | 524.7 | 909.5 | 3132.8 | 1388.0 | 491.7 | 47.2 | 431.2 | -108.7 | 3442.0 |
| 8 | 9825.0 | 5339.6 | 1692.0 | 16856.6 | 4905.5 | 29.1 | 524.6 | 985.7 | 3395.2 | 1239.0 | 488.8 | 45.5 | 605.9 | -25.7 | 3468.3 |
| 9 | 10264.5 | 5563.0 | 1734.6 | 17562.1 | 5428.9 | 30.9 | 529.5 | 1102.4 | 3797.1 | 886.2 | 483.0 | 45.3 | 781.3 | 110.2 | 3483.8 |
| 10 | 10693.9 | 5784.5 | 1781.4 | 18259.8 | 5915.1 | 32.4 | 542.8 | 1208.8 | 4163.6 | 559.3 | 474.8 | 46.0 | 971.6 | 242.8 | 3473.3 |

### E | Signoff Substitution | $111.8892 per share, unfloored and floored

Existing contracts delay the effect of switching. EDA contracts shrink in periods 4–6, and pricing remains under pressure after revenues stabilize. Specialized simulation provides a buffer. Legacy amortization runoff improves reported margin near the end of the forecast, while owner cash flow remains broadly flat.

| P | EDA | S&A | IP | Revenue | EBIT | Margin % | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5523.9 | 3284.9 | 1952.8 | 10761.6 | 1539.2 | 14.3 | 520.1 | 224.2 | 794.9 | 1727.9 | 478.9 | 44.8 | 95.3 | -288.6 | 1615.4 |
| 2 | 5891.0 | 3541.8 | 2086.1 | 11518.8 | 1909.8 | 16.6 | 536.7 | 304.8 | 1068.3 | 1607.4 | 481.5 | 83.3 | 106.1 | -243.7 | 1761.1 |
| 3 | 6042.5 | 3748.0 | 2186.7 | 11977.3 | 1950.3 | 16.3 | 553.9 | 312.8 | 1083.5 | 1625.9 | 468.3 | 76.7 | 128.3 | -247.9 | 1788.3 |
| 4 | 5911.7 | 3894.7 | 2250.5 | 12056.9 | 1888.6 | 15.7 | 569.4 | 298.1 | 1021.0 | 1630.8 | 438.9 | 61.6 | 148.9 | -255.3 | 1747.1 |
| 5 | 5684.8 | 4011.6 | 2295.5 | 11991.8 | 1853.4 | 15.5 | 582.8 | 289.7 | 980.9 | 1568.8 | 404.1 | 54.2 | 162.8 | -246.6 | 1682.0 |
| 6 | 5580.4 | 4131.9 | 2341.4 | 12053.7 | 1959.5 | 16.3 | 595.2 | 313.8 | 1050.5 | 1403.1 | 373.7 | 61.3 | 175.2 | -206.3 | 1637.2 |
| 7 | 5585.0 | 4255.9 | 2388.2 | 12229.1 | 2087.4 | 17.1 | 595.2 | 343.2 | 1149.0 | 1303.0 | 360.8 | 19.9 | 256.1 | -173.4 | 1641.9 |
| 8 | 5643.2 | 4383.6 | 2436.0 | 12462.7 | 2299.2 | 18.4 | 597.0 | 391.5 | 1310.7 | 1134.2 | 349.0 | 23.8 | 336.3 | -110.6 | 1625.3 |
| 9 | 5730.3 | 4515.1 | 2484.7 | 12730.0 | 2726.2 | 21.4 | 602.7 | 488.4 | 1635.1 | 758.5 | 337.3 | 26.3 | 408.1 | 3.4 | 1625.3 |
| 10 | 5844.9 | 4650.5 | 2534.4 | 13029.8 | 3138.2 | 24.1 | 616.5 | 580.0 | 1941.7 | 405.2 | 325.7 | 28.7 | 485.9 | 113.2 | 1619.8 |

### F | Creditor Restructuring | $0.0000 per share, unfloored −$20.4049

**Judgment.** At a workout one year after valuation, stressed continuing revenue of $6,500 at a 12% operating margin yields $780 EBIT. Deducting 23% tax and $50 of net maintenance gives $550.600 of cash flow available to capital providers. Capitalizing flat cash flow at `r` gives $5,895.075 of operating recovery. Add $400 of remaining estate cash and deduct $10,099.392 of opening principal and $450 for incremental priority claims and process costs. The resulting creditor shortfall is $4,254.317 before discounting. Common equity has no recovery. The stressed revenue, margin, remaining cash and priority costs are scenario assumptions. The debt schedule is sourced, and public disclosures give no supportable creditor recovery estimate. The July balance sheet had positive operating cash flow and an undrawn revolver, supporting the distinction between this rare funding failure and E. [Synopsys July 2026 Form 10-Q, statement of cash flows, Note 11 and Part II, Item 1](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm)

### Operating balance-sheet schedules

`WC A/L` shows gross working-capital assets and liabilities. Operating assets also include constant goodwill of $26,834.774 and lease right-of-use assets of $694.603. Operating liabilities include $804.429 of leases, $687.138 of other long-term liabilities excluding deferred tax, and the closing deferred tax liability. Display rounding can affect the addition of individual rows.

| ID/P | Operating cash | WC A/L | PP&E | Legacy intangibles | Other operating assets | Total operating assets | Operating liabilities | Debt | Operating book equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Open | 850.0 | 3528.7 / 4025.2 | 795.2 | 10928.3 | 979.4 | 44610.9 | 6335.2 | 10099.4 | 28176.3 |
| A/1 | 860.6 | 3641.2 / 4137.7 | 1085.4 | 9399.4 | 1044.2 | 43560.2 | 6356.0 | 9820.6 | 27383.6 |
| A/2 | 957.8 | 4027.6 / 4587.5 | 1369.5 | 8016.6 | 1161.6 | 43062.4 | 6722.8 | 9595.7 | 26743.9 |
| A/3 | 1054.3 | 4406.6 / 5031.1 | 1639.6 | 6636.9 | 1339.9 | 42606.7 | 7083.6 | 9383.2 | 26139.9 |
| A/4 | 1145.2 | 4756.8 / 5443.9 | 1886.5 | 5267.6 | 1583.9 | 42169.4 | 7414.3 | 9183.4 | 25571.7 |
| A/5 | 1232.4 | 5087.6 / 5836.5 | 2102.4 | 3973.4 | 1895.5 | 41820.7 | 7729.2 | 9010.7 | 25080.7 |
| A/6 | 1314.0 | 5390.8 / 6199.4 | 2279.2 | 2861.7 | 2281.2 | 41656.3 | 8025.4 | 8890.9 | 24740.0 |
| A/7 | 1388.1 | 5694.6 / 6517.6 | 2443.8 | 1855.1 | 2836.4 | 41747.4 | 8283.2 | 8847.5 | 24616.6 |
| A/8 | 1454.9 | 5968.9 / 6799.0 | 2593.1 | 1027.6 | 3565.4 | 42139.3 | 8514.9 | 8889.2 | 24735.2 |
| A/9 | 1518.8 | 6231.0 / 7063.4 | 2724.5 | 591.3 | 4471.9 | 43066.9 | 8753.2 | 9068.6 | 25245.1 |
| A/10 | 1581.5 | 6488.1 / 7319.3 | 2836.0 | 528.0 | 5563.3 | 44526.3 | 9005.3 | 9382.7 | 26138.3 |
| B/1 | 880.5 | 3725.4 / 4199.5 | 1111.3 | 9399.4 | 1096.9 | 43742.9 | 6417.8 | 9852.1 | 27473.0 |
| B/2 | 1017.7 | 4305.6 / 4861.4 | 1436.1 | 8016.6 | 1288.1 | 43593.5 | 6996.7 | 9662.6 | 26934.2 |
| B/3 | 1165.5 | 4931.2 / 5576.7 | 1761.9 | 6636.9 | 1569.4 | 43594.3 | 7629.2 | 9498.2 | 26466.8 |
| B/4 | 1315.2 | 5564.3 / 6302.8 | 2077.2 | 5267.6 | 1953.3 | 43707.0 | 8273.2 | 9360.0 | 26073.8 |
| B/5 | 1460.2 | 6177.9 / 7009.1 | 2369.3 | 3973.4 | 2447.2 | 43957.3 | 8901.8 | 9261.6 | 25794.0 |
| B/6 | 1595.0 | 6748.2 / 7668.4 | 2624.9 | 2861.7 | 3060.5 | 44419.7 | 9494.4 | 9227.7 | 25697.6 |
| B/7 | 1718.6 | 7243.5 / 8196.4 | 2867.2 | 1855.1 | 3871.9 | 45085.7 | 9962.0 | 9279.3 | 25844.4 |
| B/8 | 1834.6 | 7703.0 / 8679.1 | 3090.7 | 1027.6 | 4890.7 | 46076.0 | 10395.1 | 9424.3 | 26256.6 |
| B/9 | 1940.3 | 8115.8 / 9104.7 | 3289.7 | 591.3 | 6120.6 | 47587.2 | 10794.5 | 9713.6 | 27079.2 |
| B/10 | 2036.4 | 8485.0 / 9477.1 | 3459.4 | 528.0 | 7568.7 | 49606.9 | 11163.1 | 10143.1 | 28300.7 |
| C/1 | 873.2 | 3806.1 / 4209.1 | 1103.0 | 9399.4 | 1067.8 | 43778.9 | 6427.4 | 9858.9 | 27492.6 |
| C/2 | 989.2 | 4337.3 / 4783.7 | 1413.7 | 8016.6 | 1231.6 | 43517.8 | 6919.0 | 9663.1 | 26935.7 |
| C/3 | 1113.7 | 4911.6 / 5402.8 | 1720.7 | 6636.9 | 1486.3 | 43398.6 | 7455.3 | 9492.5 | 26450.7 |
| C/4 | 1237.2 | 5488.3 / 6021.2 | 2014.2 | 5267.6 | 1843.0 | 43379.7 | 7991.6 | 9348.1 | 26040.0 |
| C/5 | 1358.5 | 6061.2 / 6632.4 | 2284.1 | 3973.4 | 2309.5 | 43516.1 | 8525.2 | 9244.8 | 25746.2 |
| C/6 | 1473.0 | 6609.7 / 7214.0 | 2520.2 | 2861.7 | 2896.1 | 43890.1 | 9040.0 | 9208.1 | 25642.0 |
| C/7 | 1576.3 | 7022.5 / 7659.1 | 2742.5 | 1855.1 | 3647.6 | 44373.3 | 9424.7 | 9233.8 | 25714.9 |
| C/8 | 1669.8 | 7385.5 / 8049.1 | 2945.8 | 1027.6 | 4567.6 | 45125.7 | 9765.1 | 9341.0 | 26019.7 |
| C/9 | 1755.1 | 7706.8 / 8393.1 | 3125.9 | 591.3 | 5657.6 | 46366.1 | 10082.9 | 9581.0 | 26702.2 |
| C/10 | 1836.9 | 8007.0 / 8713.5 | 3278.9 | 528.0 | 6925.1 | 48105.4 | 10399.5 | 9951.1 | 27754.7 |
| D/1 | 844.1 | 3571.4 / 4036.7 | 1071.1 | 9399.4 | 999.3 | 43414.8 | 6255.0 | 9809.1 | 27350.7 |
| D/2 | 916.6 | 3854.6 / 4338.8 | 1334.9 | 8016.6 | 1044.9 | 42696.9 | 6474.1 | 9565.3 | 26657.5 |
| D/3 | 987.8 | 4128.5 / 4627.4 | 1580.3 | 6636.9 | 1120.2 | 41983.0 | 6679.9 | 9326.0 | 25977.1 |
| D/4 | 1057.7 | 4393.6 / 4903.5 | 1801.6 | 5267.6 | 1227.3 | 41277.2 | 6873.9 | 9091.9 | 25311.5 |
| D/5 | 1128.3 | 4657.8 / 5175.7 | 1993.4 | 3973.4 | 1365.9 | 40648.2 | 7068.4 | 8877.6 | 24702.2 |
| D/6 | 1195.4 | 4904.2 / 5425.3 | 2149.7 | 2861.7 | 1541.2 | 40181.7 | 7251.3 | 8708.7 | 24221.7 |
| D/7 | 1257.6 | 5159.3 / 5695.3 | 2294.0 | 1855.1 | 1878.1 | 39973.4 | 7460.9 | 8599.9 | 23912.6 |
| D/8 | 1314.8 | 5394.1 / 5942.0 | 2423.8 | 1027.6 | 2381.9 | 40071.6 | 7657.9 | 8574.2 | 23839.5 |
| D/9 | 1369.8 | 5619.9 / 6177.5 | 2537.1 | 591.3 | 3056.8 | 40704.4 | 7867.2 | 8684.4 | 24152.7 |
| D/10 | 1424.3 | 5843.1 / 6409.2 | 2632.0 | 528.0 | 3908.5 | 41865.3 | 8095.2 | 8927.1 | 24843.0 |
| E/1 | 839.4 | 3551.3 / 3992.5 | 1075.0 | 9399.4 | 982.9 | 43377.4 | 6210.8 | 9810.8 | 27355.8 |
| E/2 | 898.5 | 3847.3 / 4264.3 | 1333.0 | 8016.6 | 1005.0 | 42629.7 | 6399.6 | 9567.2 | 26663.0 |
| E/3 | 934.2 | 4048.3 / 4424.4 | 1558.2 | 6636.9 | 1047.5 | 41754.4 | 6476.9 | 9319.3 | 25958.2 |
| E/4 | 940.4 | 4123.5 / 4444.2 | 1741.4 | 5267.6 | 1108.3 | 40710.6 | 6414.5 | 9064.0 | 25232.1 |
| E/5 | 935.4 | 4149.2 / 4410.6 | 1880.5 | 3973.4 | 1183.8 | 39651.7 | 6303.3 | 8817.4 | 24531.0 |
| E/6 | 940.2 | 4218.8 / 4423.7 | 1977.0 | 2861.7 | 1278.1 | 38805.2 | 6249.7 | 8611.1 | 23944.3 |
| E/7 | 953.9 | 4249.6 / 4448.3 | 2061.0 | 1855.1 | 1454.1 | 38103.1 | 6213.9 | 8437.8 | 23451.4 |
| E/8 | 972.1 | 4299.6 / 4492.8 | 2132.7 | 1027.6 | 1711.4 | 37672.8 | 6208.8 | 8327.1 | 23136.9 |
| E/9 | 992.9 | 4360.0 / 4547.8 | 2191.6 | 591.3 | 2049.5 | 37714.8 | 6237.6 | 8330.6 | 23146.6 |
| E/10 | 1016.3 | 4430.1 / 4612.5 | 2237.2 | 528.0 | 2469.9 | 38210.9 | 6298.5 | 8443.8 | 23468.6 |

### Terminal value mechanics

Period 11 grows period-10 EBIT by `g`, uses period-10 tax and interest rates, and charges interest on period-10 closing debt. Reinvestment is `g/R × NOPAT`. Borrowing is `L × reinvestment`. Terminal value is period-11 owner cash flow divided by `r − g`. Each outcome adds the same opening net excess assets once. The formulas use period-11 cash flow as the base for the Gordon perpetuity, with the prescribed financing share and no opening debt reset.

The historical return checks are **21.49% FY2024 Synopsys** before Ansys and **1.60% TTM Synopsys** using the average of the FY2025 and July 2026 capital estimates. TTM uses reported EBIT, including restructuring and acquired amortization. The **22.54% FY2025 Cadence** comparison uses reported EBIT, including its settlement charge. These derived returns tax EBIT at a common 22%, use average book equity plus debt less excess cash with a consistent minimum-cash convention, and remove net discontinued assets from Synopsys FY2023 opening capital. FY2024 Synopsys NOPAT uses EBIT of $1,355.711 and opening and closing capital of $4,347.111 and $5,494.517. The TTM reference uses EBIT of $802.356 and capital of $39,467.766 and $38,578.646. Cadence uses EBIT of $1,492.042 and capital of $4,911.812 and $5,416.446. Historical average returns provide context for the lower prospective marginal returns. [Synopsys FY2024 10-K, Item 8, balance sheets and income statements](https://www.sec.gov/Archives/edgar/data/883241/000088324124000024/snps-20241031.htm), [Synopsys FY2025 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm), [Synopsys July 2026 10-Q, Part I, Item 1](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), [Cadence FY2025 10-K, Items 7 and 8, operating margin and statements](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm)

| ID | P10 growth | `g` | `r` | `R` | NOPAT reinvested | P11 NOPAT | P11 interest | P11 net income | P10 / P11 net investment | P11 borrowing | P11 owner CF | Terminal value | PV terminal | PV periods 1–10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 4.13% | 3.40% | 9.34% | 14.00% | 24.29% | 5545.0 | 534.8 | 5127.8 | 1207.2 / 1346.6 | 350.4 | 4131.6 | 69554.9 | 28479.8 | 20639.4 |
| B | 4.95% | 3.80% | 9.34% | 16.00% | 23.75% | 7817.2 | 562.9 | 7378.1 | 1651.1 / 1856.6 | 483.0 | 6004.6 | 108385.5 | 44379.3 | 25733.4 |
| C | 4.66% | 3.60% | 9.34% | 15.00% | 24.00% | 6647.7 | 562.2 | 6209.1 | 1422.6 / 1595.4 | 415.1 | 5028.8 | 87609.6 | 35872.5 | 22362.1 |
| D | 3.97% | 2.80% | 9.34% | 12.00% | 23.33% | 4712.6 | 557.9 | 4280.2 | 933.0 / 1099.6 | 286.1 | 3466.7 | 53007.0 | 21704.1 | 17303.0 |
| E | 2.35% | 1.80% | 9.34% | 9.34% | 19.27% | 2459.9 | 624.8 | 1978.8 | 435.1 / 474.1 | 123.3 | 1628.0 | 21591.9 | 8841.0 | 10640.7 |

## Material assumptions and evidence

All linked sources were retrieved November 30, 2026. The forecasts and terminal assumptions are judgments unless identified as sourced. The auction-date yield and monthly ERP were read as published. The scenario probabilities and operating paths carry forward from Weigh.

### Opening balances and first-period bridge

- **A–E opening cash and excess assets.** July cash and short-term investments were **$3,607.669**. August–October CFO is **$501.397** from the $2,800 FY2026 management target less $2,298.603 reported through July. November CFO is **$240** estimated, below one-third of the prior Q1 post-Ansys CFO of $856.832 given seasonality and the FY2025 Q1 outflow of $67.455. Deduct **$110.578** capex from the FY2026 guidance balance and one month of FY2027 capex, **$61.412** net equity-plan cash outflow using the July year-to-date rate, the **$1,000** October accelerated repurchase and **$11.057** of scheduled fiscal-year principal. This estimates unrestricted cash and short-term investments of **$3,166.020**. Deduct **$850** for operations, **$400** as an unavailable foreign cash reserve and **$85** estimated accrued interest. Add the **$22.202** divestiture receivable at reported fair value and **$0.684** of marketable equity. The $400 is a judgment within the $1,700 foreign-domiciled balance reported in July. Its legal availability is unverified. Ordinary FX and any unannounced cash movements are zero assumptions for the stub. The cash and balance-sheet bridge will be testable when October results are published. [Synopsys July 2026 10-Q, balance sheet, cash-flow statement, Note 9, Note 11 and Item 2, Liquidity](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), [Synopsys FY2026 Q3 release, Fourth Quarter and Full Fiscal Year Financial Targets](https://investor.synopsys.com/news/news-details/2026/Synopsys-Posts-Financial-Results-for-Third-Quarter-Fiscal-Year-2026/default.aspx), [Synopsys FY2026 Q1 release, cash-flow statement](https://investor.synopsys.com/news/news-details/2026/Synopsys-Posts-Financial-Results-for-First-Quarter-Fiscal-Year-2026/default.aspx), [Synopsys October 5 Form 8-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/883241/000119312526413359/d830308dex991.htm)
- **A–E invested capital and liability classes.** July operating capital is consolidated equity **$31,151.379** plus carrying debt **$10,037.360** and financing interest payable **$170.462**, less July cash above the $850 operating requirement and the divestiture receivable and marketable shares. The operating-asset calculation reconciles to the same **$38,578.646** and retains goodwill. Debt and accrued interest are financing. Contract liabilities, trade and compensation accruals, tax balances and operating leases are operating. Lease expense stays in operating costs, and the lease balances are held nominally constant. The **$471.484** deferred compensation obligation is operating and matched by its plan assets. There was no separately quantified unfunded pension balance in the July filing. Strategic investments and restricted cash supporting operations remain within other operating balances. November opening principal uses $10,110.449 July face debt less $11.057 scheduled principal. Opening PP&E uses the stub capex less **$65** ordinary D&A. Opening core working capital increases **$150** from July, a timing assumption for collections and accrued expenses. Book equity is the operating residual at opening and subsequently rolls by net income less owner cash flow, so a shortfall would be funded by owners with unchanged shares. Income from excess financial assets and immaterial noncontrolling results are excluded from projected common income. [Synopsys July 2026 10-Q, balance sheet, cash-flow statement and Notes 5, 7–9, 11–12 and 16](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm)
- **A–E first-period revenue.** The pre-forecast FY2026 estimate is **$9,715**, with **$2,980** Ansys from August guidance, **$1,765** IP as a judgment, and **$4,970** EDA plus Other by difference. The IP assumption implies roughly **$430** for Q4 after **$1,335.040** reported through July, between the prior Q4’s **$407.1** and the latest July quarter’s **$473.851**. The estimate allows for the Processor IP exit and order timing. For each product group, the period-1 forecast equals **11/12 of FY2027 plus 1/12 of FY2028**, with the first month of FY2027 already in the cash bridge. Later years use the same November convention. Exact monthly revenue mix is unreported, especially for license and hardware deliveries. The FY2027 calendarization inputs are shown below. B comes closest to management’s $11,150 fiscal midpoint. A and C assume a smaller contribution from integrated software and early custom IP. D and E allow weaker wins or license scope. All cases assume some benefit from the stronger EDA exit run rate and contracted backlog. Management’s FY2027 GAAP margin midpoint was **20.7%**. The model’s first-period margins of **14.3%–17.1%** retain more engineering, support and integration costs and give less early credit to operating leverage. [Synopsys FY2026 Q3 release, FY2026 targets and footnote 1](https://investor.synopsys.com/news/news-details/2026/Synopsys-Posts-Financial-Results-for-Third-Quarter-Fiscal-Year-2026/default.aspx), [Synopsys July 2026 10-Q, Notes 5, 7 and 17](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), [Synopsys Q3 FY2026 Financial Supplement, quarterly product revenue](https://docs.publicnow.com/viewDoc?filename=45954%5CEXT%5C54539355DA691C76E0C90E3F86B2572C2C44D5B9_58C3B87B1EAB492C7798DF2E20EEFE524342166D.PDF#page=2), [Synopsys September 30 Investor Day release, FY2027 targets and margin bridge](https://investor.synopsys.com/news/news-details/2026/Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day/default.aspx)

| ID | Modeled fiscal FY2027 revenue | Dec. 2026–Oct. 2027 | Nov. 2027 | Period 1 |
|---|---:|---:|---:|---:|
| A | 10930.040 | 10019.203 | 1014.634 | 11033.837 |
| B | 11143.575 | 10214.944 | 1074.125 | 11289.069 |
| C | 11071.240 | 10148.637 | 1045.757 | 11194.394 |
| D | 10744.715 | 9849.322 | 972.980 | 10822.302 |
| E | 10696.450 | 9805.079 | 956.486 | 10761.565 |

### Revenue, margin and reinvestment inputs

**Revenue growth by product group.** The sequences are fiscal FY2027–FY2037 percentage changes. Each change applies to the previous fiscal year’s product revenue. EDA combines changes in renewal scope, usage and hardware. S&A combines maintenance, license adoption and usage. IP combines eligible design starts, realized license scope and shipment royalties. The disclosures do not isolate seats, prices, royalty rates or repeat-purchase cohorts, so the model uses growth contributions at product-group level.

| Outcomes | Product group | Fiscal growth rates, FY2027–FY2037 | Driver and evidence |
|---|---|---|---|
| A, C, D | EDA + Other | 13, 12, 11, 9, 8, 7, 6, 5, 4.5, 4.2, 4 | Early renewal and new usage combine with design complexity. Growth slows as existing backlog converts and the comparison base expands. [Synopsys FY2025 10-K, Item 1, Product Sales and Licensing Agreements](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm), [Synopsys July 2026 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm) |
| A, C, D | S&A | 10.8, 10, 9, 8, 7, 6, 5, 4.5, 4.2, 4, 3.8 | Existing renewal economics and increased simulation use support initial growth. The path fades as penetration rises. [ANSYS calendar 2024 10-K, Item 7, Annual Contract Value](https://www.sec.gov/Archives/edgar/data/1013462/000101346225000009/anss-20241231.htm) |
| A | IP | 14, 12, 10, 9, 8, 7, 6, 5, 4.5, 4.2, 4 | Selective recovery in interface and foundation IP follows the disrupted base, then licensing grows with mature design activity. [Synopsys July 2026 10-Q, Item 2, Design IP Segment](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), [Synopsys September 23 TSMC release, Interface and Foundation IP](https://investor.synopsys.com/news/news-details/2026/Synopsys-and-TSMC-Partner-to-Accelerate-AI-Systems-Innovation-with-Agentic-AI-and-Advanced-Design/default.aspx) |
| B | EDA + Other / S&A / IP | **EDA** 15.5, 17, 16, 14, 12, 10, 8, 7, 6, 5, 4.8<br>**S&A** 13.5, 15, 14, 13, 11, 9, 8, 7, 6, 5, 4.8<br>**IP** 14.5, 13, 12, 10, 9, 8, 7, 6, 5, 4.8, 4.6 | Paid integrated adoption adds revenue over A and peaks during the early rollout. Rival suites and a larger installed base reduce later growth. The uplift is an assumption about paying customers after public technical validation. [Synopsys June 17 Multiphysics Fusion release, product availability and customer statements](https://investor.synopsys.com/news/news-details/2026/Synopsys-Announces-Availability-of-the-First-Wave-of-Multiphysics-Fusion-Solutions/default.aspx), [Cadence Hexagon D&E closing, combined simulation portfolio](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-completes-acquisition-of-hexagons-design-and-engineering.html) |
| C | IP | 22, 22, 22, 20, 17, 14, 11, 9, 7, 6, 5.5 | Initial design licenses and customization are followed by royalties as customer shipments mature. The incremental growth over A incorporates repeat wins at other customers. The announced Amazon agreement has no disclosed annual minimum or royalty rate in the cited release. [Synopsys September 30 Amazon agreement, highlights and terms](https://news.synopsys.com/2026-09-30-Synopsys-and-Amazon-Announce-Strategic%2C-Multi-year-IP-Agreement-for-Custom-Silicon-Collaboration-Also-Extends-to-Cloud-and-AI-Powered-Engineering), [Arm September 2026 filing, MD&A, Design Wins and Royalty Revenue](https://www.sec.gov/Archives/edgar/data/1973239/000197323926000142/arm-20260930.htm) |
| D | IP | 3.5, -4, -6, -3, 0, 1, 2, 2.5, 2.5, 2.7, 2.7 | Earlier orders carry the first period. Subsequent design losses reduce licenses and royalty opportunities before surviving blocks stabilize. [Synopsys FY2025 10-K, Item 7, FY2025 performance](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm), [Cadence Q3 2026 results, IP business highlights](https://newsroom.cadence.com/press-releases/press-release-details/2026/Cadence-Reports-Third-Quarter-2026-Financial-Results/default.aspx) |
| E | EDA + Other / S&A / IP | **EDA** 10.5, 7, 3, -2, -4, -2, 0, 1, 1.5, 2, 2<br>**S&A** 9.5, 8, 6, 4, 3, 3, 3, 3, 3, 3, 3<br>**IP** 10, 7, 5, 3, 2, 2, 2, 2, 2, 2, 2 | As renewal terms expire, portable validation reduces incumbent license scope and price. Specialized Ansys workflows retain demand and IP slows with lower design-tool attachment. [TSMC EDA Alliance, A14 readiness and Tool Certification](https://www.tsmc.com/english/dedicatedFoundry/oip/eda_alliance), [Cadence Q3 2026 results, digital and sign-off wins](https://newsroom.cadence.com/press-releases/press-release-details/2026/Cadence-Reports-Third-Quarter-2026-Financial-Results/default.aspx), [SAMR Ansys merger decision, Section IV, switching costs](https://www.samr.gov.cn/zt/qhfldzf/art/2025/art_5a07a899349b4855aa914010b3971b63.html) |

**Cost and reinvestment anchors.** Each cell gives period **1 / 6 / 10**. Rates interpolate linearly between the anchors. Gross margins apply to the respective product revenue. Expense and investment ratios apply to consolidated sales. Gross margins and expenses include SBC and ordinary depreciation. EBIT further deducts acquired amortization and explicit restructuring. This produces the margin each year from product mix, gross costs and the three expense lines shown below.

| ID | Gross EDA / S&A / IP, by anchor | R&D / sales / G&A, by anchor | Capex % | Ordinary D&A % | Core WC % / gross WC assets %, by anchor | Other productive purchases % | Book tax % | Interest % |
|---|---|---|---|---|---|---|---|---|
| A | 83.5/87/73 → 84.2/88.1/76.5 → 83.3/87/76 | 29.1/15.7/7.0 → 25.5/13.7/5.1 → 27/15/5.8 | 4.48 / 3.35 / 2.70 | 1.85 / 2.30 / 2.15 | -4.5/33 → -4.8/32 → -4.1/32 | 0.75 / 2.60 / 6.35 | 21.5 / 22 / 22 | 5.15 / 5.55 / 5.70 |
| B | 84/87.3/73 → 86.5/89.5/77.5 → 85/89/77 | 29.4/15.5/6.9 → 26/13.3/5.0 → 26.8/14.2/5.6 | 4.65 / 3.90 / 3.20 | 1.85 / 2.65 / 2.55 | -4.2/33 → -4.5/33 → -3.8/32.5 | 1.20 / 3.40 / 6.65 | 21.5 / 22 / 22 | 5.15 / 5.50 / 5.55 |
| C | 83.5/87/71 → 84.2/88.1/84.5 → 83.3/87/83 | 29.7/15.6/7.0 → 26.1/13.9/5.1 → 27.7/14.5/5.6 | 4.60 / 3.60 / 2.90 | 1.85 / 2.35 / 2.25 | -3.6/34 → -3.2/35 → -3.0/34 | 0.95 / 3.50 / 6.50 | 21.5 / 22 / 22 | 5.15 / 5.55 / 5.65 |
| D | 83.5/87/68 → 83.9/87.7/66 → 83.3/87/69 | 29.5/15.8/7.15 → 27.7/14.7/5.6 → 28.6/15.2/5.9 | 4.40 / 3.20 / 2.60 | 1.85 / 2.18 / 2.08 | -4.3/33 → -3.4/32 → -3.1/32 | 0.35 / 1.30 / 5.30 | 22 / 22.5 / 22.5 | 5.15 / 5.95 / 6.25 |
| E | 82.8/86.8/72 → 79/85/72 → 77.5/84/73 | 29.6/15.9/7.2 → 30.8/16.4/6.9 → 31/16.1/6.8 | 4.45 / 3.10 / 2.50 | 1.85 / 2.30 / 2.15 | -4.1/33 → -1.7/35 → -1.4/34 | 0.20 / 0.90 / 3.70 | 22 / 23 / 23 | 5.15 / 6.75 / 7.40 |

- **Gross margin and operating expenses, A–E.** July-quarter revenue, product cost and maintenance and service cost were **$2,476.822**, **$275.622** and **$156.514**. The quarter’s R&D, selling and G&A were **$719.737**, **$385.889** and **$176.979**. These bound the first anchors. S&A is modeled above hardware-inclusive EDA, while IP customization starts below both. Segment gross margins and expense allocations are estimates because the filings give an adjusted segment operating measure. The restructuring cash expense input is **$75 fiscal FY2027** in A–C, **$95** in D and **$100** in E, with 11 months included in period 1 and zero thereafter. Management’s FY2027 ranges included **$50–100** restructuring and **$960–980** SBC. SBC stays in the operating cost base with no add-back. A gets scale in renewals and some overhead consolidation. B gets more gross and sales leverage from repeat integrated deployments. C shifts from engineering-heavy custom projects toward royalties. D retains support costs for lost positions and E retains engineering and interoperability costs against lower realized price. Mature competition raises expense ratios from their best levels in A–D, and E carries the highest R&D ratio. [Synopsys July 2026 10-Q, income statement, Note 10 and Item 2, Cost of Revenue and Operating Expenses](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), [Synopsys January 2024 Ansys announcement, cost synergy objective](https://investor.synopsys.com/news/news-details/2024/Synopsys-to-Acquire-Ansys-Creating-a-Leader-in-Silicon-to-Systems-Design-Solutions/default.aspx), [Synopsys September Investor Day, FY2027 GAAP bridge](https://investor.synopsys.com/news/news-details/2026/Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day/default.aspx), [Cadence Q3 2026 CFO Commentary, GAAP and SBC-adjusted margin comparison](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm)
- **Capex, amortization and working capital, A–E.** Management’s **$500** FY2027 capex anchor is above **$190.635 TTM**. As facilities and compute deployments mature, capex settles above ordinary depreciation in each case, with B retaining the most capacity investment and E retrenching furthest. The existing asset book uses filed amortization of **$1,542.106 / $1,383.126 / $1,380.166 / $1,374.666** for FY2027–30. The FY2031–37 allocation of the disclosed long-dated bucket is **$1,310 / $1,120 / $1,020 / $860 / $470 / $65 / $45**, leaving residual legacy assets. This allocation is a judgment reflecting the acquired technology’s six-to-nine-year lives and longer trademark lives. Operating cash closes at **7.8% of revenue** from period 1. Working capital includes operating cash, receivables, inventory, contract assets and other working assets less operating accruals and deferred revenue. Research’s narrow TTM working-capital release was **$189.752** and the broader measure released **$10.865**. The model requires investment as scale rises. C carries more milestone assets and E loses some customer pre-funding. [Synopsys FY2025 10-K, Item 8, cash-flow statement](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm), [Synopsys July 2026 10-Q, cash-flow statement and Notes 4–6](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), [Synopsys September Investor Day, FY2027 capex](https://investor.synopsys.com/news/news-details/2026/Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day/default.aspx)
- **Other reinvestment, A–E.** Productive purchases model recurring small IP, technology and capability deals. They are embedded in the revenue paths and rolled as operating assets. For each new cohort, **40%** is finite-lived and depreciates or amortizes over **eight years**, beginning the next period. The remainder persists as acquired operating value. Synopsys spent **$422.374, $297.692 and $156.947** net on acquisitions in FY2022–24, and allocated **$95.8** and **$78.9** to identifiable intangibles in the FY2023 and FY2024 cohorts. Those amounts support the order of magnitude. The long-run propensity to buy capabilities is a material assumption, especially in A–C. These purchases and growing operating cash help bring actual period-10 investment closer to the return-based period-11 requirement. Expensed internal R&D stays in operating costs. [Synopsys FY2024 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/883241/000088324124000024/snps-20241031.htm), [Synopsys FY2025 10-K, cash-flow statement and Note 4, FY2023–24 acquisitions](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm), [Cadence September 2026 10-Q, Note 2, acquisitions](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)
- **Tax, A–E.** The **21%** federal statutory rate, **19.8%** reported nine-month FY2026 effective rate and management’s **18%** adjusted rate bracket the starting judgment. The FY2025 reported **4.0%** effective rate benefited from a valuation allowance release and other tax benefits. Cash taxes paid were **$512.705 / $680.064 / $97.956** in FY2025/24/23. Those cash payments are volatile and include timing effects. The normalized book rates in the anchor table allow for state and foreign mix, research credits, the foreign-derived income deduction and SBC deductibility. Existing-credit use reduces cash taxes by **$18 / $16 / $12 / $8 / $6** in periods 1–5 and zero thereafter. This reduces the operating deferred tax asset. The model assumes limited use of disclosed California and other credits and gives no separate cash benefit to restricted acquired NOLs. For legacy intangibles a **6%** cash-over-book tax timing factor on legacy amortization reduces deferred tax liabilities from **$818.429** at opening to **$194.410** at period 10. FY2027 opening-period cash taxes are **$349.607 / $375.947 / $335.463 / $306.620 / $297.928** in A–E. The actual tax-basis and utilization schedules remain undisclosed. [Synopsys FY2025 10-K, cash-flow supplemental disclosures and Note 17, tax-rate and carryforward tables](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm), [Synopsys July 2026 10-Q, Notes 4, 7 and 19](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), [Synopsys September Investor Day, FY2027 tax guidance](https://investor.synopsys.com/news/news-details/2026/Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day/default.aspx)
- **Financing and discounting, A–F.** A–E borrow `L × net investment`, including negative borrowing as repayment, and refinance existing maturities. The opening **5.15%** rate reflects the fixed-note coupon mix and fees. Subsequent anchors add more refinancing spread in D and E. The **April 2027, April 2028 and April 2030** principal concentrations and the **December 2027** revolver expiry matter to availability. The modeled maximum closing debt across going concerns is **$10,143.1** in B, close to opening principal. Minimum EBIT interest cover is **3.47× / 3.70× / 3.34× / 3.04× / 2.96×** for A–E. This supports use of the default borrowing rule under continued market access. Future financing terms and covenant headroom remain unverified. Cash flows are discounted by repeated decimal multiplication. Sensitivities change `r` alone, with `R = r` resetting with `r` in E. The no-new-borrowing case caps positive borrowing at zero and retains repayments and refinancing. The pre-fade case holds period-6 EBIT margin, capex, total D&A and working-capital ratios while revenue continues on its path. Holding all-in D&A is a mechanical counterfactual that preserves more acquired amortization intensity than the base case. F retains its recovery methodology and floors to zero at both tested rates. [Synopsys July 2026 10-Q, Note 11 and Item 2, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), [Cadence September 2026 10-Q, Note 5, covenant and pricing mechanics](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)
- **Long-run growth, A–E.** The Fed’s September projections give a longer-run **2.0% real GDP** median and **2.0% PCE** inflation median. B and C sustain more participation in electronics and engineering growth through adoption and royalties. A retains established workflows. D and E grow below the broader nominal benchmark as competitive losses persist. The year-ten growth checks are in the terminal schedule. There is no verified new evidence that overturns a Weigh outcome. [Federal Reserve, September 16, 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [TSMC EDA Alliance, process certification and reference flows](https://www.tsmc.com/english/dedicatedFoundry/oip/eda_alliance), [SAMR Ansys merger decision, Sections IV and VI](https://www.samr.gov.cn/zt/qhfldzf/art/2025/art_5a07a899349b4855aa914010b3971b63.html)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 33.91% | Stable EDA and simulation gross mix, durable renewals, lower acquired amortization and continued engineering and sales costs. | Installed EDA and specialized Ansys customer captivity. | 14.00% | Below Synopsys’s 21.49% pre-deal return and Cadence’s 22.54% FY2025 return, allowing for mature competition and the combined capital base. |
| B | 36.98% | Higher paid scope across EDA and simulation, spreading integration costs across renewals, with continuing compute and qualification spend. | Existing workflow captivity extends to jointly validated production flows in this outcome. | 16.00% | Below both historical benchmarks. The uplift over A requires repeat paid adoption and retention. |
| C | 34.93% | More royalty-bearing shipments, offset by application-specific R&D, support and node porting. | Existing EDA and Ansys captivity. IP contributes where proven blocks remain embedded and requalify. | 15.00% | Below both historical benchmarks. Arm’s shipment-based royalty model supports the mechanism, with a larger discount for customer and design risk. |
| D | 32.39% | Core tool and simulation scale persists. Remaining IP has lower gross margin and retains support costs. | EDA and specialized Ansys captivity survive. The lost IP sockets contribute no moat. | 12.00% | Below both historical benchmarks, reflecting weaker returns on growth capital outside the preserved software franchises. |
| E | 24.08% | Lower EDA gross margin, substantial engineering and selling expense, and some simulation resilience. | Specialized simulation captivity survives in a subset of the portfolio. Its size and returns are unquantified and earn no combined-company premium. | 9.34% | None at `r`. |

## Sensitivities

USD per common share, after the equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 320.47 | 229.42 | 254.33 | 265.92 |
| B | 463.40 | 317.80 | 358.18 | 373.63 |
| C | 383.09 | 267.35 | 299.16 | 313.35 |
| D | 252.44 | 186.25 | 204.69 | 198.14 |
| E | 125.10 | 101.35 | 108.32 | 93.30 |
| F | 0.00 | 0.00 | 0.00 | 0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Workflows | 0.40 | $267.32 |
| B | Co-Design Standard | 0.20 | $377.41 |
| C | Custom IP Royalties | 0.15 | $315.12 |
| D | IP Socket Loss | 0.15 | $214.29 |
| E | Signoff Substitution | 0.08 | $111.89 |
| F | Creditor Restructuring | 0.02 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$270.77** |