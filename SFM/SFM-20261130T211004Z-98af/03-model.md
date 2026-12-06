**Constants — SFM, November 30, 2026:** \(r=0.0934=0.0493+0.0441\). U.S. Treasury nominal 10-year par yield on November 30, 2026 was **4.93%**. Damodaran’s November 1, 2026 implied U.S. equity premium, trailing 12 months with adjusted payout, was **4.41%**. Estimated diluted shares **92.770635 million**. Estimated excess assets **$146.245 million** in each going concern. \(L=133.086/1{,}525.59823837=8.723529\%\) displayed. All amounts are USD millions except shares, store counts, rates and USD per share. Sources retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Sprouts, Q3 FY2026 Form 10-Q, cover, balance sheet and Notes 4, 7 and 8](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

## Outcome schedules

The four weigh-stage outcomes and probabilities produce **$72.05 per diluted share**. Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. Each cash flow is discounted at its period end. Sprouts reports one segment, healthy grocery stores, so all forecast sales are assigned to that segment. The schedules below are derived from the model judgments listed after them. The script uses decimal arithmetic, builds discount factors by multiplication, and checks the annual balance sheets, terminal capex continuity and probability sum. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SFM/SFM-20261130T211004Z-98af/workings/03-model-dcf.ps1). [Sprouts, FY2025 Form 10-K, Note 21](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm).

### Period 1 calendar bridge

October guidance implies $9,184.824 of FY2026 sales on a 52-week basis, using FY2025 sales of $8,806.159 and growth of 4.3%. Subtract $6,959.703 of reported year-to-date sales to get $2,225.121 for regular Q4. Subtract $542.266 of year-to-date EBIT from guided 52-week EBIT of $605 to get $62.734 for regular Q4. Its implied **2.82% EBIT margin** is below Q3’s **6.63%**. The model follows management’s lower Q4 outlook, which incorporates seasonal deleverage and affordability spending. It allocates 27 of 91 regular Q4 days to December 1–27, then includes all seven extra days at management’s estimated $190 sales and $20 EBIT. The ordinary-day allocation is a judgment because weekly sales and margin were unavailable. [Sprouts, FY2025 Form 10-K, consolidated income statement](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), [Sprouts, Q3 FY2026 Form 10-Q, p. 5](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Sprouts, October 28 Form 8-K, Ex. 99.1, Outlook](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000059/sfm-20260927xex991.htm), [Sprouts, October 28 earnings call, Valentine prepared remarks and Palmer Q&A](https://s206.q4cdn.com/808897563/files/doc_earnings/2026/q3/transcript/SFM-Q326-Earnings-Transcript-FINAL.pdf).

The next 331 days run January 4–November 30, 2027. The comparable-period sales base of $8,377.912 uses the reported FY2026 first 39 weeks plus 58 of 91 regular Q4 days. Each scenario applies its equivalent-store and comparable-sales drivers to that base. Annual comparisons from period 2 onward use normalized 52-week sales. October management commentary contemplated an EBIT margin above 5% through the reset. C’s first-year margin and subsequent trough put that expectation directly at risk because price concessions persist and fewer transactions absorb fixed costs. The weigh-stage path and probability remain intact. [Sprouts, October 28 earnings call, Valentine prepared remarks and Bania Q&A](https://s206.q4cdn.com/808897563/files/doc_earnings/2026/q3/transcript/SFM-Q326-Earnings-Transcript-FINAL.pdf).

| Period 1 component | Days | Sales | EBIT | D&A | Cash capex |
|---|---:|---:|---:|---:|---:|
| Remaining FY2026, all going concerns | 34 | 850.201 | 38.613 | 18.308 | 15.612 |
| FY2027 portion, A | 331 | 9,149.367 | 503.673 | 192.137 | 352.251 |
| FY2027 portion, B | 331 | 8,987.467 | 473.909 | 185.142 | 319.055 |
| FY2027 portion, C | 331 | 8,768.487 | 419.221 | 177.123 | 284.976 |

In the following schedules, gross profit includes supply-chain depreciation. Standalone depreciation is 95% of total D&A. Other operating costs include closures and related occupancy costs. SG&A excludes the separately shown SBC expense. Net income is normalized net income to common. Working-capital investment, **ΔWC**, includes the change in minimum operating cash. **Core WC** is the closing balance before that cash. Invested capital, **IC**, equals PP&E plus core WC, operating cash and $452.990 of other net operating assets, less $239.037 of net operating lease liabilities. The valuation-date opening balances for PP&E, core WC, operating cash, IC, debt and operating equity are $1,240.937, −$28.233, $91.848, $1,518.505, $133.086 and $1,385.419, respectively. Forecast other reinvestment is zero. The displayed schedules are rounded after calculation.

### A — Cluster Expansion, probability 0.30

New regions attain sufficient store and route density. Pricing and opening costs weigh on periods 1–2. In periods 3–5, sales through the new clusters support better freight, inventory and overhead absorption. In periods 6–10, the maturing fleet needs fewer openings, and competition limits further gross-margin gains. Period-10 sales growth is **4.58%**, versus **3.00%** in perpetuity. Per-share value is **$107.17**, both before and after the floor.

| Period | End stores | Comp sales % | Sales | Gross profit | SG&A ex SBC | SBC | Other op. costs | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 561 | 1.45 | 9,999.6 | 3,775.6 | 2,990.3 | 33.0 | 10.0 | 542.3 | 5.42 | 7.0 | 133.8 | 401.5 |
| 2 | 617 | 2.77 | 11,145.0 | 4,246.3 | 3,310.1 | 36.8 | 10.0 | 661.7 | 5.94 | 7.8 | 163.5 | 490.5 |
| 3 | 673 | 3.17 | 12,472.7 | 4,795.8 | 3,673.2 | 41.2 | 10.0 | 817.8 | 6.56 | 8.7 | 202.3 | 606.8 |
| 4 | 730 | 3.12 | 13,939.4 | 5,380.6 | 4,077.3 | 46.0 | 9.8 | 969.5 | 6.96 | 9.9 | 239.9 | 719.7 |
| 5 | 784 | 3.02 | 15,481.4 | 5,991.3 | 4,512.8 | 51.1 | 9.3 | 1,112.2 | 7.18 | 11.1 | 275.3 | 825.8 |
| 6 | 832 | 2.77 | 17,009.2 | 6,591.0 | 4,949.7 | 56.1 | 10.2 | 1,243.8 | 7.31 | 12.3 | 307.9 | 923.6 |
| 7 | 870 | 2.51 | 18,434.1 | 7,143.2 | 5,355.1 | 60.8 | 11.1 | 1,360.7 | 7.38 | 13.6 | 336.8 | 1,010.3 |
| 8 | 898 | 2.41 | 19,719.0 | 7,631.2 | 5,722.4 | 65.1 | 11.8 | 1,457.2 | 7.39 | 14.9 | 360.6 | 1,081.8 |
| 9 | 916 | 2.26 | 20,823.7 | 8,048.3 | 6,038.9 | 68.7 | 12.5 | 1,536.6 | 7.38 | 16.2 | 380.1 | 1,140.3 |
| 10 | 928 | 2.21 | 21,777.1 | 8,405.9 | 6,315.3 | 71.9 | 13.1 | 1,600.2 | 7.35 | 17.4 | 395.7 | 1,187.1 |

| Period | D&A | Capex | ΔWC | Net borrowing | Owner CF | PV | PP&E | Core WC | Op. cash | IC | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 210.4 | 367.9 | 11.6 | 14.7 | 247.2 | 226.1 | 1,398.4 | −25.1 | 100.3 | 1,687.5 | 147.8 | 1,539.7 |
| 2 | 239.6 | 445.8 | 6.1 | 18.5 | 296.7 | 248.2 | 1,604.5 | −30.1 | 111.5 | 1,899.9 | 166.4 | 1,733.5 |
| 3 | 266.9 | 505.1 | 6.0 | 21.3 | 383.9 | 293.7 | 1,842.8 | −37.4 | 124.7 | 2,144.0 | 187.7 | 1,956.4 |
| 4 | 292.7 | 550.6 | 4.7 | 22.9 | 480.1 | 335.9 | 2,100.6 | −47.4 | 139.4 | 2,406.6 | 210.6 | 2,196.0 |
| 5 | 322.0 | 588.3 | 4.0 | 23.6 | 579.2 | 370.6 | 2,366.9 | −58.8 | 154.8 | 2,676.9 | 234.1 | 2,442.7 |
| 6 | 348.7 | 629.3 | 2.7 | 24.7 | 665.0 | 389.2 | 2,647.6 | −71.4 | 170.1 | 2,960.2 | 258.9 | 2,701.3 |
| 7 | 374.2 | 654.4 | 0.9 | 24.5 | 753.8 | 403.4 | 2,927.8 | −84.8 | 184.3 | 3,241.3 | 283.4 | 2,957.9 |
| 8 | 394.4 | 670.4 | 3.0 | 24.3 | 827.0 | 404.9 | 3,203.8 | −94.7 | 197.2 | 3,520.3 | 307.7 | 3,212.6 |
| 9 | 412.3 | 674.7 | 1.6 | 23.0 | 899.4 | 402.7 | 3,466.2 | −104.1 | 208.2 | 3,784.3 | 330.7 | 3,453.5 |
| 10 | 426.8 | 680.8 | 4.8 | 22.6 | 950.9 | 389.4 | 3,720.2 | −108.9 | 217.8 | 4,043.1 | 353.3 | 3,689.7 |

### B — Regional Focus, probability 0.45

Early openings use the existing pipeline. Tighter underwriting shifts spending to infill and remodels in periods 2–5, while closure and occupancy costs unwind gradually. In periods 6–10, established hubs keep some freight and availability benefits, while recurring affordability spending and modest fleet additions limit margin recovery. Period-10 sales growth is **3.25%**, versus **2.50%** in perpetuity. Per-share value is **$70.69**, both before and after the floor.

| Period | End stores | Comp sales % | Sales | Gross profit | SG&A ex SBC | SBC | Other op. costs | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 552 | 0.28 | 9,837.7 | 3,691.9 | 2,940.2 | 32.5 | 13.4 | 512.5 | 5.21 | 7.0 | 126.4 | 379.2 |
| 2 | 590 | 1.45 | 10,610.9 | 4,000.3 | 3,162.1 | 35.0 | 17.0 | 579.6 | 5.46 | 7.7 | 143.0 | 429.0 |
| 3 | 620 | 2.11 | 11,444.3 | 4,332.8 | 3,393.2 | 37.8 | 17.2 | 666.1 | 5.82 | 8.3 | 164.5 | 493.4 |
| 4 | 646 | 2.21 | 12,263.4 | 4,654.0 | 3,630.0 | 40.5 | 15.9 | 735.7 | 6.00 | 8.9 | 181.7 | 545.1 |
| 5 | 668 | 2.21 | 13,051.2 | 4,959.4 | 3,856.6 | 43.1 | 13.1 | 804.9 | 6.17 | 9.5 | 198.9 | 596.6 |
| 6 | 686 | 2.15 | 13,792.7 | 5,241.2 | 4,073.0 | 45.5 | 12.4 | 858.7 | 6.23 | 10.1 | 212.2 | 636.5 |
| 7 | 700 | 2.10 | 14,474.1 | 5,492.9 | 4,269.9 | 47.8 | 11.6 | 902.5 | 6.24 | 10.8 | 222.9 | 668.8 |
| 8 | 710 | 2.10 | 15,095.4 | 5,721.2 | 4,445.6 | 49.8 | 10.6 | 945.6 | 6.26 | 11.5 | 233.5 | 700.6 |
| 9 | 717 | 2.05 | 15,649.9 | 5,923.5 | 4,601.1 | 51.6 | 11.0 | 983.3 | 6.28 | 12.2 | 242.8 | 728.3 |
| 10 | 722 | 2.05 | 16,158.6 | 6,116.0 | 4,750.6 | 53.3 | 11.3 | 1,016.8 | 6.29 | 12.9 | 251.0 | 752.9 |

| Period | D&A | Capex | ΔWC | Net borrowing | Owner CF | PV | PP&E | Core WC | Op. cash | IC | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 203.4 | 334.7 | 15.2 | 12.8 | 245.5 | 224.6 | 1,372.2 | −19.7 | 98.5 | 1,664.9 | 145.9 | 1,519.0 |
| 2 | 217.5 | 355.5 | 2.9 | 12.3 | 300.4 | 251.3 | 1,510.1 | −24.4 | 106.1 | 1,805.8 | 158.1 | 1,647.6 |
| 3 | 230.0 | 360.5 | 0.7 | 11.4 | 373.6 | 285.8 | 1,640.6 | −32.0 | 114.4 | 1,936.9 | 169.6 | 1,767.3 |
| 4 | 244.0 | 374.0 | −1.5 | 11.2 | 427.8 | 299.3 | 1,770.6 | −41.7 | 122.6 | 2,065.4 | 180.8 | 1,884.6 |
| 5 | 254.5 | 391.5 | −1.3 | 11.8 | 472.7 | 302.5 | 1,907.6 | −50.9 | 130.5 | 2,201.2 | 192.6 | 2,008.5 |
| 6 | 264.8 | 412.4 | −2.4 | 12.7 | 503.9 | 294.9 | 2,055.2 | −60.7 | 137.9 | 2,346.4 | 205.3 | 2,141.1 |
| 7 | 275.0 | 428.4 | −3.4 | 13.1 | 531.8 | 284.7 | 2,208.6 | −70.9 | 144.7 | 2,496.4 | 218.4 | 2,278.0 |
| 8 | 283.8 | 442.3 | −1.4 | 13.7 | 557.1 | 272.7 | 2,367.1 | −78.5 | 151.0 | 2,653.5 | 232.1 | 2,421.4 |
| 9 | 291.1 | 453.8 | −2.0 | 14.0 | 581.6 | 260.4 | 2,529.9 | −86.1 | 156.5 | 2,814.2 | 246.1 | 2,568.1 |
| 10 | 298.9 | 462.9 | 2.3 | 14.5 | 601.1 | 246.1 | 2,693.9 | −88.9 | 161.6 | 2,980.5 | 260.6 | 2,719.9 |

### C — Price Convergence, probability 0.20

Price concessions and weak fixed-cost absorption drive the trough in periods 2–4. Fewer openings and better labor and occupancy utilization bring some recovery in periods 5–10, with a lower enduring merchandise margin. Inventory and supplier terms consume more working capital than in the other paths. The remaining niche supports continuing operations. Period-10 sales growth is **2.48%**, versus **2.00%** in perpetuity. Per-share value is **$40.43**, both before and after the floor.

| Period | End stores | Comp sales % | Sales | Gross profit | SG&A ex SBC | SBC | Other op. costs | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 544 | −1.67 | 9,618.7 | 3,574.6 | 2,879.2 | 31.7 | 20.1 | 457.8 | 4.76 | 8.3 | 112.4 | 337.1 |
| 2 | 567 | −0.77 | 9,965.6 | 3,662.3 | 2,984.7 | 32.9 | 24.9 | 427.7 | 4.29 | 9.0 | 104.7 | 314.0 |
| 3 | 579 | 0.09 | 10,306.9 | 3,762.0 | 3,087.9 | 34.0 | 28.9 | 415.4 | 4.03 | 9.6 | 101.5 | 304.4 |
| 4 | 586 | 0.99 | 10,649.0 | 3,870.9 | 3,184.0 | 35.1 | 30.9 | 422.6 | 3.97 | 10.0 | 103.1 | 309.4 |
| 5 | 591 | 1.35 | 10,970.6 | 3,971.3 | 3,263.7 | 36.2 | 27.4 | 443.9 | 4.05 | 10.4 | 108.4 | 325.1 |
| 6 | 595 | 1.55 | 11,282.9 | 4,078.8 | 3,344.3 | 37.2 | 22.6 | 473.2 | 4.19 | 10.7 | 115.6 | 346.9 |
| 7 | 599 | 1.75 | 11,597.7 | 4,189.1 | 3,423.7 | 38.3 | 18.6 | 504.8 | 4.35 | 11.1 | 123.4 | 370.3 |
| 8 | 603 | 1.85 | 11,916.1 | 4,301.7 | 3,505.7 | 39.3 | 15.5 | 534.0 | 4.48 | 11.4 | 130.6 | 391.9 |
| 9 | 606 | 1.90 | 12,228.0 | 4,414.3 | 3,592.6 | 40.4 | 13.5 | 556.5 | 4.55 | 11.9 | 136.2 | 408.5 |
| 10 | 609 | 1.90 | 12,531.6 | 4,523.9 | 3,678.0 | 41.4 | 12.5 | 575.3 | 4.59 | 12.4 | 140.7 | 422.2 |

| Period | D&A | Capex | ΔWC | Net borrowing | Owner CF | PV | PP&E | Core WC | Op. cash | IC | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 195.4 | 300.6 | 22.8 | 11.2 | 220.3 | 201.5 | 1,346.1 | −9.6 | 96.0 | 1,646.5 | 144.2 | 1,502.2 |
| 2 | 202.3 | 289.0 | 13.2 | 8.7 | 222.8 | 186.3 | 1,432.8 | 0.0 | 99.7 | 1,746.4 | 153.0 | 1,593.4 |
| 3 | 206.1 | 273.1 | 13.7 | 7.0 | 230.7 | 176.5 | 1,499.8 | 10.3 | 103.1 | 1,827.1 | 160.0 | 1,667.1 |
| 4 | 208.7 | 266.2 | 9.1 | 5.8 | 248.6 | 174.0 | 1,557.3 | 16.0 | 106.5 | 1,893.7 | 165.8 | 1,727.9 |
| 5 | 210.6 | 265.5 | 7.0 | 5.4 | 268.7 | 171.9 | 1,612.1 | 19.7 | 109.7 | 1,955.6 | 171.2 | 1,784.3 |
| 6 | 212.1 | 273.0 | 3.7 | 5.6 | 287.9 | 168.5 | 1,673.1 | 20.3 | 112.8 | 2,020.2 | 176.8 | 1,843.3 |
| 7 | 214.6 | 284.1 | 1.4 | 6.2 | 305.5 | 163.5 | 1,742.7 | 18.6 | 116.0 | 2,091.1 | 183.0 | 1,908.1 |
| 8 | 218.1 | 296.7 | 1.3 | 7.0 | 319.0 | 156.1 | 1,821.3 | 16.7 | 119.2 | 2,171.1 | 190.0 | 1,981.1 |
| 9 | 222.5 | 309.4 | 1.1 | 7.7 | 328.2 | 146.9 | 1,908.1 | 14.7 | 122.3 | 2,259.0 | 197.7 | 2,061.3 |
| 10 | 228.1 | 317.7 | 3.4 | 8.1 | 337.3 | 138.1 | 1,997.8 | 15.0 | 125.3 | 2,352.1 | 205.8 | 2,146.3 |

### Period 11 and present value

Owner cash flow equals normalized net income plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. SBC stays in expense. The diluted share count is held fixed, and any negative owner cash flow would count in full. Period-11 net investment is \(g/R\) times NOPAT, net borrowing is \(L\) times that investment, and terminal value is period-11 owner cash flow divided by \(r-g\). Period-11 interest is charged on period-10 closing debt. The perpetuity capitalizes the resulting owner cash flow at \(g\).

| Item | A | B | C |
|---|---:|---:|---:|
| Discount rate \(r\) | 9.34% | 9.34% | 9.34% |
| Terminal growth \(g\) | 3.00% | 2.50% | 2.00% |
| Return on new capital \(R\) | 14.00% | 11.50% | 9.34% |
| NOPAT reinvested | 21.43% | 21.74% | 21.41% |
| Sales | 22,430.381 | 16,562.566 | 12,782.274 |
| EBIT | 1,648.184 | 1,042.199 | 586.834 |
| NOPAT | 1,236.138 | 781.650 | 440.126 |
| Interest | 18.549 | 13.683 | 12.863 |
| Tax | 407.409 | 257.129 | 143.493 |
| Net income to common | 1,222.226 | 771.387 | 430.479 |
| D&A | 439.635 | 306.407 | 232.637 |
| Cash capex | 701.256 | 474.513 | 324.076 |
| Working-capital investment | 3.267 | 1.818 | 2.807 |
| Net investment | 264.887 | 169.924 | 94.245 |
| Net borrowing | 23.107 | 14.823 | 8.222 |
| Owner cash flow | 980.447 | 616.287 | 344.455 |
| Terminal value at end of period 10 | 15,464.466 | 9,010.043 | 4,692.845 |
| PV of periods 1–10 | 3,463.945 | 2,722.292 | 1,683.403 |
| PV of terminal value | 6,332.049 | 3,689.234 | 1,921.523 |
| Excess assets | 146.245 | 146.245 | 146.245 |
| Unfloored equity value | 9,942.238 | 6,557.771 | 3,751.171 |
| Unfloored and floored USD per share | **107.17** | **70.69** | **40.43** |

### D — Lease Liquidity Crisis, probability 0.05

The middle case assumes a distressed sale in period 4, with cash consumed before sale and no interim common distributions. Proceeds are **$681.273** against claims and sale costs of **$1,031.172**. The nominal shortfall is **$349.899**. Discounted to November 30, 2026, the unfloored value is **−$2.64 per share**, for **$0.00** of common recovery after the floor. The existing Sprouts asset balances supply a scale reference. Recovery percentages and claims are judgments because no Sprouts insolvency schedule or bids exist. Fairway’s selected five-site sale produced $73.622 million net of acquired cash and included a distribution center, IP and assumed liabilities. That is evidence of potential asset value, with too little comparability to extrapolate per store. [Sprouts, Q3 FY2026 Form 10-Q, balance sheet and Notes 4 and 6](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Village Super Market, FY2020 Form 10-K, Business Acquisition note](https://www.sec.gov/Archives/edgar/data/103595/000010359520000033/R19.htm), [U.S. Bankruptcy Court, S.D.N.Y., *Old Market Group*, Fairway sale and lease assignments, pp. 2–3](https://www.nysb.uscourts.gov/sites/default/files/opinions/299189_1319_opinion.pdf#page=2).

| Period-4 recovery component | Basis | Amount |
|---|---|---:|
| Available cash | Depleted in the crisis | 0.000 |
| Receivables | 80% of $31.539 | 25.231 |
| Inventory | 55% of $440.434, reflecting perishability and markdowns | 242.239 |
| PP&E | 30% of $1,246.011, reflecting leased sites and limited fixture resale value | 373.803 |
| Brand and other proceeds | Selected IP and other assets | 40.000 |
| Trade, accrued and payroll claims | $224.740 + $272.845 + $65.501 | (563.086) |
| Finance obligations | Filed current and long-term amounts | (133.086) |
| Revolver drawn before the crisis | Case judgment, within filed availability | (200.000) |
| Lease cures and settlements | Case judgment for cash claims after assignments and exits | (90.000) |
| Administration and sale costs | Case judgment | (45.000) |
| **Unfloored nominal recovery** | | **(349.899)** |

## Material assumptions and evidence

- **Opening cash and operating capital, A–C.** The September balance sheet supplies $228.664 of unrestricted cash. The model deducts the disclosed $30.000 post-quarter buyback and estimates cash generated through November 30 from $32.172 of net income, $34.462 of D&A, $5.164 of noncash SBC, $29.388 of capex and a $2.019 working-capital release. This pre-valuation cash bridge is the only place SBC is reversed. The release applies 64/91 to FY2025’s regular Q4 core WC release of $2.871. No later undisclosed buybacks, excise payments, finance draws or other cash changes are estimated. The result is $243.093 of estimated unrestricted cash. The $91.848 minimum is 1% of normal FY2026 sales, a judgment reflecting cash collection within days and the need for payroll, inventory and rent liquidity. The model also reserves $5.000 for the receipt settlement, assuming payment was still pending. Using filed cash with only the known buybacks, minimum and settlement reserve would give $101.816 of excess assets. Recent trading cash, settlement payment timing and exact November 30 shares were unavailable. The fixed 92.770635 million shares use the October 26 basic count plus the latest reported incremental quarterly dilution, per research. [Sprouts, Q3 FY2026 Form 10-Q, cover, pp. 4–7, Notes 7–8 and Liquidity](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Sprouts, FY2025 Form 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), [Los Angeles Superior Court, FACTA Order and Amended Judgment, ¶¶15–24](https://www.settleinfo.com/wp-content/uploads/2026/11/Ntc-Entry-Amend-Judgment-Sprouts-E-served-112126.pdf), [Atticus Administration, settlement FAQ, Cash Fund](https://www.settleinfo.com/faqs-2/).
- **Operating balance sheet and liability classification, A–C.** September core WC of −$26.214 comprises receivables, inventory and prepaids excluding $2.595 restricted cash, less accounts payable, accruals and payroll, with $32.265 of capex payables moved to other operating liabilities. Other net operating assets of $452.990 comprise $381.750 goodwill, $208.215 intangibles, $23.781 other assets and $2.595 restricted cash, less $44.656 long-term operating liabilities, $86.430 deferred tax liabilities and the capex payables. That grouping is held at its opening balance. Insurance and purchase commitments are operating, and the disclosed retirement plan is a defined-contribution 401(k), with employer costs in operations. Finance leases, the headquarters finance obligation and any revolver draw are financing. The $1,863.438 operating lease asset is netted against $2,102.475 of operating lease liabilities. Gross operating lease liabilities scale with normalized sales in the illustrative balance sheet, and the asset sits $239.037 below them throughout. Rent stays in operating costs. Holding the lease spread fixed assumes no sustained difference between normalized rent expense and cash rent. Site-level rent, allowances and the future recognition dates of signed leases are unavailable. The numerical check first reconciles the September classification to filed equity, then rolls PP&E by capex less D&A and equity by net income less owner cash flow. [Sprouts, Q3 FY2026 Form 10-Q, pp. 4 and 7, Note 4](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Sprouts, FY2025 Form 10-K, Notes 7, 14, 15 and 17](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm).
- **Debt and interest, A–C.** September IC is $1,525.598, including the $91.848 operating cash reserve. Debt is the $3.509 current and $129.577 noncurrent finance balances. The model borrows \(L\) times net investment and charges interest on opening debt at **5.25%** for A and B and **6.25%** for C. These are refinancing judgments. The November 27 overnight SOFR observation was 3.98%, a proxy for the floating base rate, and the filing indicates a 0.95% September margin over Term SOFR. C allows for a wider spread if store contribution erodes. The largest annual draw is $24.7 and the largest incremental outstanding balance is about $220.3 in A. These are within September’s $578 million available commitment. The facility expires July 2030 and headquarters financing matures September 2036. Continued borrowing at these levels assumes ordinary renewals and covenant compliance, consistent with the going-concern outcomes. Excess-cash income is excluded. [Federal Reserve Bank of New York, SOFR, November 27 observation via FRED](https://fred.stlouisfed.org/series/SOFR), [Sprouts, Q3 FY2026 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).
- **Tax, A–C.** A normalized **25.0%** cash and book tax rate applies to pretax income. Federal statutory tax is 21%, and state taxes net of federal benefit added 4.9 points through Q3 FY2026 before other reconciling items. Reported effective rates were 24.0% in FY2025 and 24.9% through Q3 FY2026, and management guided to about 25% for FY2026. Cash paid divided by pretax income was 28.11%, 20.18% and 17.43% in FY2023–FY2025 and 15.97% trailing. The model treats that difference as timing and credits of uncertain persistence. The FY2025 transferable-credit discount benefit was $3.5. The disclosed charitable carryforward deferred asset of $4.463 was fully reserved. The filings do not identify a material usable NOL pool or recurring transferable-credit benefit to capitalize separately. [Sprouts, FY2025 Form 10-K, cash flows and Note 16](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), [Sprouts, Q3 FY2026 Form 10-Q, cash flows, Note 5 and 39-week effective-tax-rate reconciliation](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Sprouts, October 28 earnings call, Valentine prepared remarks](https://s206.q4cdn.com/808897563/files/doc_earnings/2026/q3/transcript/SFM-Q326-Earnings-Transcript-FINAL.pdf).
- **First-period costs, A–C.** Regular FY2026 Q4 gross margin is estimated at **37.094%** from the prior Q4 gross margin less management’s indicated 90 basis points of pressure. The extra week is assigned a **38.0%** gross margin. Fourth-quarter D&A is $49 per 13 weeks plus normal weekly depreciation for week 53. D&A was $137.671 over the first 39 weeks and the headquarters entered service in Q3. Q4 cash purchases of PP&E are estimated at **$45**, comprising $35 of remaining net capex implied by rounded management guidance plus $10 of assumed landlord reimbursements. Filed year-to-date cash purchases were $284.210, and management reported about $275 net. SG&A for the FY2026 stub is the residual needed to reproduce guided EBIT after D&A, SBC and other operating costs at 0.10% of sales. Exact weekly costs and reimbursements are unconfirmed. [Sprouts, Q3 FY2026 Form 10-Q, cash flows and Note 4](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Sprouts, October 28 earnings call, Valentine prepared remarks](https://s206.q4cdn.com/808897563/files/doc_earnings/2026/q3/transcript/SFM-Q326-Earnings-Transcript-FINAL.pdf).
- **Revenue build, A–C.** The equivalent-store base is 407 older stores plus net opening cohorts of 33, 37 and 42 for FY2024–FY2026. The first two counts are reported and the third is management guidance. Opening-year equivalent sales weight is **0.35**, reflecting a half-year at 0.70 of established productivity. Subsequent age weights are **0.75, 0.81, 0.85, 0.88, 0.91, 0.93, 0.94 and 0.95**, with 0.95 thereafter. These are model judgments anchored to company targets of about $13 million in first full-year sales and 20%–25% subsequent growth over four years, against research’s FY2025 fleet average of $19.206 million. The effective weights include a modest net allowance for mix and sales transfers. Multiply prior normalized revenue by the change in equivalent stores and by \((1+\text{traffic})(1+\text{basket})\). Period 1 shortens opening-year exposure to 331/364 and applies the seasonal comparator above. The latest call’s signed and approved site pipeline supports the early openings. A accelerates as several clusters mature, then tapers as the format fills more viable sites. B tapers earlier when regional adjacency limits returns. C falls to replacements and a few strong sites as competition reduces incremental returns. [Sprouts, FY2025 Form 10-K, Item 7 and new-store risk](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), [Sprouts, October 2026 Investor Deck, slides 9, 10 and 14–16](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000059/sfm-ex993.htm), [Sprouts, October 28 earnings call, Valentine prepared remarks and Heinbockel Q&A](https://s206.q4cdn.com/808897563/files/doc_earnings/2026/q3/transcript/SFM-Q326-Earnings-Transcript-FINAL.pdf).
- **Operating margin, A–C.** Sprouts’ gross margin was 36.88% in FY2023, 38.11% in FY2024, 38.79% in FY2025 and 38.59% trailing. Recent shrink, online fees and weaker transactions drove pressure alongside planned price investment. A earns back a portion of gross margin through throughput and lower waste. B retains local efficiencies while ongoing affordability spend narrows the recovery. C settles near 36.10% gross margin as competitive price matching absorbs most gains. SG&A includes modeled labor, rent, marketing, technology, fulfillment and overhead. Technology and traceability spending are inside SG&A and capex. The filings disclose no standalone R&D expense or separately measurable retail-media contribution to forecast. **SBC is 0.33% of sales** in every case, near the filed FY2025 and trailing intensity. Of total D&A, **95%** is charged below gross profit, consistent with the historical difference between full D&A and the income statement’s standalone line. Closure rates are higher during the selective retrenchment in B and C. [Sprouts, FY2025 Form 10-K, income statement, cash flows and Item 7](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), [Sprouts, Q3 FY2026 Form 10-Q, pp. 5–7 and 22–28](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Sprouts, October 28 earnings call, Konat remarks and Bania Q&A](https://s206.q4cdn.com/808897563/files/doc_earnings/2026/q3/transcript/SFM-Q326-Earnings-Transcript-FINAL.pdf), [FDA, Food Traceability Rule, Compliance Date](https://www.fda.gov/food/food-safety-modernization-act-fsma/fsma-final-rule-requirements-additional-traceability-records-certain-foods).
- **Reinvestment, A–C.** Cash capex is anchored to $225.310, $230.375 and $248.267 in FY2023–FY2025 and $356.396 trailing. A invests ahead of cluster sales and fades as facilities fill. B retains maintenance and remodel spending and reduces the share going to new sites. C cuts growth projects, then restores replacement spending as the existing fleet ages. Published capex provides limited separation between growth, maintenance and software. Terminal cash capex of **3.1264%, 2.8650%, and 2.5354% of sales** in A, B and C is period-10 D&A plus required steady-state reinvestment less the incremental WC component. Those rates retain replacement investment and are within reach of historical cash capex intensity. WC uses a closing stock ratio because research’s annual cash-flow moves included large timing swings. A and B retain modest supplier funding from fast turnover. C shifts to a small WC asset as turns and terms weaken. Other reinvestment is **zero** because the recent baseline contains no recurring acquisitions and modeled stores, inventory and technology already sit in the stated lines. The headquarters asset and financing are already in the opening balance sheet. [Sprouts, FY2025 Form 10-K, cash flows and Notes 6–8 and 24](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), [Sprouts, Q3 FY2026 Form 10-Q, cash flows, Note 4 and Liquidity](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Grocery Outlet, Q3 FY2026 Form 10-Q, Note 12 and MD&A, lease exits](https://www.sec.gov/Archives/edgar/data/1771515/000177151526000074/go-20261003.htm).

The annual judgment inputs below run from period 1 to period 10. Period-1 ratios apply to its FY2027 portion. All ratios are percentages. Core WC ratios apply to normalized annual sales, and capex, D&A and operating expense ratios apply to modeled period sales.

| Driver | A | B | C |
|---|---|---|---|
| Annual net openings | 46, 52, 56, 57, 54, 48, 38, 28, 18, 12 | 36, 35, 30, 26, 22, 18, 14, 10, 7, 5 | 28, 20, 12, 7, 5, 4, 4, 4, 3, 3 |
| Comparable transactions | 0.00, 1.00, 1.35, 1.25, 1.15, 0.85, 0.60, 0.50, 0.35, 0.30 | −1.30, −0.20, 0.35, 0.35, 0.35, 0.25, 0.20, 0.15, 0.10, 0.10 | −2.50, −1.80, −1.10, −0.45, −0.20, −0.10, 0.00, 0.05, 0.05, 0.05 |
| Comparable basket | 1.45, 1.75, 1.80, 1.85, 1.85, 1.90, 1.90, 1.90, 1.90, 1.90 | 1.60, 1.65, 1.75, 1.85, 1.85, 1.90, 1.90, 1.95, 1.95, 1.95 | 0.85, 1.05, 1.20, 1.45, 1.55, 1.65, 1.75, 1.80, 1.85, 1.85 |
| Gross margin | 37.80, 38.10, 38.45, 38.60, 38.70, 38.75, 38.75, 38.70, 38.65, 38.60 | 37.55, 37.70, 37.86, 37.95, 38.00, 38.00, 37.95, 37.90, 37.85, 37.85 | 37.15, 36.75, 36.50, 36.35, 36.20, 36.15, 36.12, 36.10, 36.10, 36.10 |
| SG&A excluding SBC | 29.87, 29.70, 29.45, 29.25, 29.15, 29.10, 29.05, 29.02, 29.00, 29.00 | 29.85, 29.80, 29.65, 29.60, 29.55, 29.53, 29.50, 29.45, 29.40, 29.40 | 29.90, 29.95, 29.96, 29.90, 29.75, 29.64, 29.52, 29.42, 29.38, 29.35 |
| D&A | 2.10, 2.15, 2.14, 2.10, 2.08, 2.05, 2.03, 2.00, 1.98, 1.96 | 2.06, 2.05, 2.01, 1.99, 1.95, 1.92, 1.90, 1.88, 1.86, 1.85 | 2.02, 2.03, 2.00, 1.96, 1.92, 1.88, 1.85, 1.83, 1.82, 1.82 |
| Closure and other operating costs | 0.10, 0.09, 0.08, 0.07, 0.06, 0.06, 0.06, 0.06, 0.06, 0.06 | 0.14, 0.16, 0.15, 0.13, 0.10, 0.09, 0.08, 0.07, 0.07, 0.07 | 0.22, 0.25, 0.28, 0.29, 0.25, 0.20, 0.16, 0.13, 0.11, 0.10 |
| Cash capex | 3.85, 4.00, 4.05, 3.95, 3.80, 3.70, 3.55, 3.40, 3.24, 3.1264 | 3.55, 3.35, 3.15, 3.05, 3.00, 2.99, 2.96, 2.93, 2.90, 2.8650 | 3.25, 2.90, 2.65, 2.50, 2.42, 2.42, 2.45, 2.49, 2.53, 2.5354 |
| Closing core WC | −0.25, −0.27, −0.30, −0.34, −0.38, −0.42, −0.46, −0.48, −0.50, −0.50 | −0.20, −0.23, −0.28, −0.34, −0.39, −0.44, −0.49, −0.52, −0.55, −0.55 | −0.10, 0.00, 0.10, 0.15, 0.18, 0.18, 0.16, 0.14, 0.12, 0.12 |

- **Perpetual growth and returns.** The Fed’s longer-run PCE inflation projection of 2% is the nominal anchor. A’s 3.0% allows some continuing real expansion and B’s 2.5% allows more limited infill. C’s 2.0% assumes nominal growth with flat long-run real scale. Sprouts’ own lease-inclusive ROIC was **12.9% in FY2023, 14.8% in FY2024, 18.3% in FY2025 and 16.1% trailing**. A’s 14.0% new-capital return is below the recent company return and reflects a model that continues to benefit from density in several markets. B’s 11.5% reflects an advantage confined to established regions. Kroger’s FY2025 reported 12.36% ROIC provides a grocery benchmark between the two judgments. Kroger and Sprouts calculate historical ROIC differently, and both measures include returns on mature assets. In C, competitive convergence removes the economic distribution advantage, and the trademark alone does not support a return premium. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Sprouts, FY2025 Form 10-K, ROIC table](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), [Sprouts, Q3 FY2026 Form 10-Q, ROIC table](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Kroger, FY2025 Form 10-K, Return on Invested Capital table](https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm).

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 7.35% | Gross margin of 38.60% stays below FY2025. Route utilization, inventory discipline and overhead absorption offset ongoing price and fulfillment costs. | Fresh distribution density in several established clusters. Trademark control has a narrow additional benefit. | 14.00% | Sprouts’ 16.1% trailing lease-inclusive ROIC and Kroger’s 12.36% FY2025 ROIC bracket the judgment. [Sprouts, Q3 ROIC table](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), [Kroger, FY2025 ROIC table](https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm). |
| B | 6.29% | Gross margin of 37.85%, with established routes preserving service and cost advantages under recurring price investment. | Fresh distribution density in existing clusters. Trademark protection continues. | 11.50% | Below Kroger’s 12.36% and Sprouts’ 12.9% FY2023 lease-inclusive ROIC, allowing for limited geographic reach. [Kroger, FY2025 ROIC table](https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm), [Sprouts, FY2025 Form 10-K, ROIC table](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm). |
| C | 4.59% | Gross margin of 36.10% reflects enduring price pressure. Expense and closure reductions support a viable smaller-footprint grocer. Natural Grocers’ reported FY2026 EBIT margin of 4.6% is a check on plausibility. [Natural Grocers, FY2026 results, Full-Year Operating Results](https://www.sec.gov/Archives/edgar/data/1547459/000143774926037715/ex_1047600.htm). | None with an economic benefit sufficient to support a terminal return premium. | 9.34% | None. \(R=r\). |

## Sensitivities

USD per diluted share. Rate cases use 8.34% and 10.34%. Explicit operating inputs stay fixed, and C’s terminal return follows the new discount rate. The zero-new-borrowing case keeps existing debt outstanding through refinancing. The freeze uses period 5. The first figure freezes the ratios for periods 6–10 and applies the prescribed \(g/R\) reinvestment in period 11. The second also holds capex intensity into perpetuity. That second calculation reveals the return implied by the frozen cash ratios, which is 9.30% for A, 10.86% for B and 11.60% for C, distinct from the assigned base returns.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $129.87 | $90.77 | $104.91 | $103.24 through period 10 / $94.92 through perpetuity |
| B | $83.52 | $61.17 | $69.32 | $69.47 through period 10 / $68.89 through perpetuity |
| C | $46.12 | $35.93 | $39.73 | $37.41 through period 10 / $38.29 through perpetuity |
| D | $0.00 | $0.00 | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Cluster Expansion | 0.30 | $107.17 |
| B | Regional Focus | 0.45 | $70.69 |
| C | Price Convergence | 0.20 | $40.43 |
| D | Lease Liquidity Crisis | 0.05 | $0.00 |
| **Total** | **Probability-weighted** | **1.00** | **$72.05** |