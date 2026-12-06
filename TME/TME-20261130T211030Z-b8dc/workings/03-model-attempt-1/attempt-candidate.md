**r = 9.34% exactly** = 4.93% U.S. Treasury nominal 10-year par yield on November 30, 2026 + 4.41% Damodaran implied U.S. equity premium on November 1, 2026, trailing 12 months with adjusted payout. **Valuation date November 30, 2026 · 1,579.933851 million diluted NYSE TME ADSs · $8,393.37 million net excess assets for going concerns · L = 68.335256% · financial schedules in USD millions and values in USD per ADS.** RMB inputs use the research rate of RMB6.6527 per USD. Sources retrieved November 30, 2026. [U.S. Treasury Daily Par Yield Curve, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [TME Q3 2026 Form 6-K, balance sheet and diluted ADS computation](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm)

## Outcome schedules and values

The probability-weighted value is **$13.26 per ADS**. The model retains all four weigh-stage outcomes and probabilities. The latest filings and management commentary leave the size and cash profitability of Ximalaya’s standalone contribution unresolved. The main valuation uncertainty outside operations is access to group liquidity and investment proceeds. The full decimal calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/03-model-dcf.ps1).

### Opening schedules shared by the going concerns

TME reports one IFRS segment. The forecast uses four revenue streams and removes estimated Ximalaya revenue from both legacy music streams before forecasting growth. Filed 9M 2026 membership, marketing and consumption, and social and other revenue were RMB14,345 million, RMB7,456 million and RMB3,968 million. Ximalaya contributed RMB407 million from closing to June 30. The model estimates RMB850 million for Q3, with 53% of the combined RMB1,257 million classified as membership. The estimate is anchored to the H1 contribution and Q3’s first full quarter of ownership. The September filing does not supply the actual split. [TME H1 2026 interim statements, Note 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [TME Q3 2026 Form 6-K, income statement and music-related revenue table](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm)

| Build, USD millions | Legacy membership | Legacy marketing and consumption | Ximalaya | Social and other | Total |
|---|---:|---:|---:|---:|---:|
| Q4 2026 estimate | 691.45 | 360.76 | 132.28 | 192.40 | 1,376.88 |
| FY2026 estimate | 2,747.57 | 1,392.70 | 321.22 | 788.85 | 5,250.35 |
| December 2026 included in P1 | 230.48 | 120.25 | 44.09 | 64.13 | 458.96 |
| A, calendar FY2027 estimate | 2,900.34 | 1,462.89 | 572.23 | 703.97 | 5,639.43 |
| B, calendar FY2027 estimate | 2,928.64 | 1,491.34 | 631.12 | 703.97 | 5,755.07 |
| C, calendar FY2027 estimate | 2,769.06 | 1,378.49 | 550.43 | 688.67 | 5,386.65 |

**Period 1 runs December 1, 2026 through November 30, 2027.** The model takes one-third of forecast Q4 2026 and adds January through November 2027. It removes December 2027 from each FY2027 stream using its Q4 share of the base. The FY2027 audio base annualizes the Q4 2026 estimate before applying user activity and yield growth. Subsequent periods end November 30, through 2036, and cash is discounted at each period end. P1 growth compares with the estimated twelve months to November 2026, which still included only part of a year of Ximalaya.

The Q4 forecast uses RMB4,600 million legacy membership, RMB2,400 million legacy marketing and consumption, RMB880 million audio and RMB1,280 million social. Group revenue is RMB9,160 million, up about 2.4% from Q3 and 6.0% from Q4 2025. The 42.5% gross margin and 25.5% core operating margin are close to Q3’s 42.8% and 25.6%. The modest sequential lift allows for seasonal consumption while keeping traditional advertising under pressure. Management supplied a qualitative outlook for SVIP, artist IP and audio integration. Q4 gross profit and core EBIT are $585.27 million and $351.20 million. [TME FY2025 results, Q4 income statement](https://www.sec.gov/Archives/edgar/data/1744676/000095010326003848/dp243494_ex9901.htm), [TME Q3 2026 Form 6-K, Financial Review](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [TME Q3 2026 call, 2027 outlook and advertising Q&A](https://stockanalysis.com/quote/hkg/1698/transcripts/729927-q3-2026/)

| Cash and debt bridge | USD millions | Status |
|---|---:|---|
| September 30 cash and term deposits | 7,740.02 | Sourced RMB51,492 million |
| October–November common net income / D&A / capex | 171.92 / 45.90 / 37.63 | Estimated from two-thirds of Q4 |
| October–November working-capital investment / net borrowing | −9.09 / −11.85 | Derived from the operating balance sheet and L |
| October–November owner cash flow / increase in minimum operating cash | 177.41 / 3.64 | Derived |
| November 30 estimated liquid assets | 7,921.07 | September balance plus both October–November cash items |
| Less November operating cash / unavailable cash reserve | 365.70 / 1,888.84 | Derived from stated judgment inputs |
| Add realizable non-operating investments | 2,904.52 | Haircut from September carrying values |
| Less non-funded financial claims | 177.67 | June balances carried forward as September proxies |
| **Net excess assets** | **8,393.37** | Added once in A–C |
| September general debt and leases / estimated November funded debt | 3,321.36 / 3,309.50 | Sourced RMB22,096 million / derived |

The September note proceeds and disclosed Q3 buybacks are already in the starting balance. Incremental October–November buybacks and asset-sale proceeds were unverified and receive a zero adjustment. That convention may overstate available cash if repurchases continued, and the diluted denominator stays at research’s Q3 weighted-average proxy. September investment carrying values are used at the cutoff because a valuation-date portfolio breakdown is unavailable. [TME Q3 2026 Form 6-K, Financial Review, Share Repurchase Program and balance sheet](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [TME H1 2026 interim statements, Notes 14 and 23](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm)

Schedules below are derived from the stated forecast judgments. **Commerce** denotes legacy marketing and consumption. **Common NI** is normalized net income after interest, tax and non-controlling income. A negative ΔWC releases cash. A negative net draw repays debt. Other operating reinvestment is zero as a separate line. The operating balance sheets hold long operating assets of **$4,631.20 million** and long operating liabilities of **$329.34 million** constant. The November opening balances were $1,197.45 million in noncash current assets, $365.70 million in operating cash, $1,453.85 million in net depreciable and amortizable assets, $2,475.83 million in operating current liabilities, $3,309.50 million in funded debt and $1,533.54 million in operating equity. Every projected balance sheet reconciles before rounding.

### A — Music Retention

**$15.38 per ADS**, with unfloored value $15.3845. PV of explicit owner cash flow is **$7,993.14 million**, PV of terminal value is **$7,919.97 million** and total common equity value is **$24,306.48 million**.

| P | Membership | Commerce | Audio | Social | Revenue | Gross profit | S&M / R&D / G&A | EBIT | Interest / tax / NCI | Common NI | D&A / capex / ΔWC | Net draw | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,887.5 | 1,456.8 | 568.6 | 710.9 | 5,623.9 | 2,407.8 | 202.5 / 388.0 / 348.7 | 1,468.6 | 107.6 / 245.0 / 33.5 | 1,082.6 | 269.9 / 230.6 / −32.1 | −48.9 | 1,105.2 |
| 2 | 3,040.0 | 1,526.2 | 610.9 | 644.5 | 5,821.5 | 2,516.6 | 212.5 / 400.2 / 353.7 | 1,550.2 | 109.6 / 262.9 / 35.3 | 1,142.3 | 260.5 / 254.7 / −24.5 | −20.7 | 1,151.9 |
| 3 | 3,192.0 | 1,594.7 | 651.8 | 593.4 | 6,032.0 | 2,633.2 | 223.2 / 413.2 / 358.9 | 1,637.9 | 112.6 / 282.2 / 37.3 | 1,205.8 | 250.3 / 280.5 / −26.0 | 2.9 | 1,204.5 |
| 4 | 3,342.7 | 1,661.8 | 690.8 | 554.9 | 6,250.3 | 2,755.3 | 234.4 / 426.6 / 364.1 | 1,730.2 | 116.3 / 302.6 / 39.3 | 1,272.0 | 239.1 / 307.8 / −26.7 | 28.8 | 1,258.6 |
| 5 | 3,491.2 | 1,727.2 | 727.1 | 527.0 | 6,472.5 | 2,880.9 | 246.0 / 440.1 / 368.9 | 1,825.9 | 121.0 / 323.9 / 41.4 | 1,339.5 | 226.5 / 336.6 / −26.6 | 57.0 | 1,313.1 |
| 6 | 3,629.2 | 1,789.5 | 760.9 | 504.9 | 6,684.6 | 2,971.1 | 252.7 / 453.2 / 382.4 | 1,882.9 | 123.8 / 337.7 / 42.6 | 1,378.7 | 229.9 / 373.0 / −18.3 | 85.2 | 1,339.2 |
| 7 | 3,754.9 | 1,848.3 | 791.7 | 488.2 | 6,883.0 | 3,053.8 | 258.8 / 465.3 / 395.1 | 1,934.6 | 127.7 / 350.5 / 43.7 | 1,412.7 | 232.6 / 410.0 / −15.2 | 110.8 | 1,361.4 |
| 8 | 3,866.7 | 1,902.9 | 818.8 | 476.2 | 7,064.7 | 3,127.6 | 264.2 / 476.2 / 406.9 | 1,980.3 | 132.5 / 362.2 / 44.6 | 1,441.1 | 234.5 / 447.1 / −11.6 | 137.3 | 1,377.4 |
| 9 | 3,963.1 | 1,953.1 | 841.9 | 468.7 | 7,226.7 | 3,191.3 | 268.8 / 485.6 / 417.7 | 2,019.2 | 138.4 / 372.4 / 45.3 | 1,463.1 | 235.6 / 483.9 / −7.7 | 164.4 | 1,386.9 |
| 10 | 4,042.6 | 1,998.2 | 860.5 | 465.4 | 7,366.7 | 3,243.9 | 272.6 / 493.6 / 427.3 | 2,050.5 | 145.4 / 381.0 / 45.7 | 1,478.3 | 235.7 / 519.9 / −3.7 | 191.7 | 1,389.5 |

| P | Revenue growth | EBIT margin | Noncash current assets | Operating cash | Net fixed assets | Total operating assets | Current operating liabilities | Total operating liabilities | Funded debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.6% | 26.1% | 1,282.2 | 393.7 | 1,414.5 | 7,721.6 | 2,620.7 | 2,950.1 | 3,260.6 | 1,510.9 |
| 2 | 3.5% | 26.6% | 1,325.9 | 407.5 | 1,408.7 | 7,773.2 | 2,702.6 | 3,032.0 | 3,239.9 | 1,501.3 |
| 3 | 3.6% | 27.2% | 1,372.3 | 422.2 | 1,438.8 | 7,864.5 | 2,789.8 | 3,119.1 | 3,242.8 | 1,502.6 |
| 4 | 3.6% | 27.7% | 1,420.4 | 437.5 | 1,507.6 | 7,996.7 | 2,879.8 | 3,209.2 | 3,271.6 | 1,516.0 |
| 5 | 3.6% | 28.2% | 1,469.3 | 453.1 | 1,617.6 | 8,171.1 | 2,970.9 | 3,300.2 | 3,328.6 | 1,542.4 |
| 6 | 3.3% | 28.2% | 1,514.7 | 467.9 | 1,760.7 | 8,374.5 | 3,049.5 | 3,378.8 | 3,413.8 | 1,581.9 |
| 7 | 3.0% | 28.1% | 1,556.9 | 481.8 | 1,938.0 | 8,608.0 | 3,120.8 | 3,450.1 | 3,524.6 | 1,633.2 |
| 8 | 2.6% | 28.0% | 1,595.2 | 494.5 | 2,150.6 | 8,871.5 | 3,183.3 | 3,512.7 | 3,662.0 | 1,696.9 |
| 9 | 2.3% | 27.9% | 1,628.9 | 505.9 | 2,398.9 | 9,164.9 | 3,236.1 | 3,565.5 | 3,826.4 | 1,773.1 |
| 10 | 1.9% | 27.8% | 1,657.5 | 515.7 | 2,683.1 | 9,487.5 | 3,278.2 | 3,607.5 | 4,018.1 | 1,861.9 |

### B — Audio Integration

**$17.70 per ADS**, with unfloored value $17.6988. PV of explicit owner cash flow is **$8,980.51 million**, PV of terminal value is **$10,589.01 million** and total common equity value is **$27,962.89 million**.

| P | Membership | Commerce | Audio | Social | Revenue | Gross profit | S&M / R&D / G&A | EBIT | Interest / tax / NCI | Common NI | D&A / capex / ΔWC | Net draw | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,913.5 | 1,482.8 | 622.6 | 710.9 | 5,729.8 | 2,472.8 | 217.7 / 418.3 / 366.7 | 1,470.1 | 107.6 / 245.3 / 33.5 | 1,083.8 | 286.5 / 275.0 / 7.4 | −2.8 | 1,085.1 |
| 2 | 3,098.0 | 1,580.3 | 730.9 | 644.5 | 6,053.6 | 2,654.5 | 231.6 / 440.4 / 376.8 | 1,605.7 | 111.2 / 272.8 / 36.7 | 1,185.1 | 290.6 / 316.3 / −30.0 | −2.9 | 1,186.5 |
| 3 | 3,286.3 | 1,676.1 | 844.3 | 593.4 | 6,400.1 | 2,853.1 | 246.4 / 464.0 / 387.2 | 1,755.5 | 114.8 / 303.5 / 40.1 | 1,297.0 | 294.4 / 361.6 / −31.1 | 24.6 | 1,285.6 |
| 4 | 3,477.6 | 1,769.3 | 959.5 | 554.9 | 6,761.3 | 3,064.9 | 262.0 / 488.5 / 397.2 | 1,917.1 | 119.4 / 337.1 / 43.8 | 1,416.8 | 297.5 / 410.7 / −30.9 | 56.3 | 1,390.7 |
| 5 | 3,671.2 | 1,858.6 | 1,072.7 | 527.0 | 7,129.4 | 3,286.0 | 278.0 / 513.3 / 406.4 | 2,088.2 | 125.2 / 373.0 / 47.7 | 1,542.3 | 299.4 / 463.4 / −29.3 | 92.0 | 1,499.7 |
| 6 | 3,853.0 | 1,944.5 | 1,181.1 | 504.9 | 7,483.5 | 3,449.2 | 288.9 / 535.8 / 423.6 | 2,201.0 | 129.3 / 397.8 / 50.2 | 1,623.7 | 305.3 / 513.2 / −37.5 | 116.4 | 1,569.8 |
| 7 | 4,020.2 | 2,026.0 | 1,280.5 | 488.2 | 7,814.9 | 3,599.5 | 298.5 / 556.4 / 439.2 | 2,305.4 | 134.4 / 421.2 / 52.5 | 1,697.3 | 309.5 / 564.2 / −33.1 | 151.5 | 1,627.1 |
| 8 | 4,170.1 | 2,102.4 | 1,366.8 | 476.2 | 8,115.5 | 3,732.8 | 306.8 / 574.6 / 452.8 | 2,398.6 | 140.8 / 442.5 / 54.5 | 1,760.8 | 311.6 / 615.5 / −27.6 | 188.8 | 1,673.3 |
| 9 | 4,300.1 | 2,172.7 | 1,436.3 | 468.7 | 8,377.8 | 3,845.4 | 313.3 / 589.8 / 464.1 | 2,478.1 | 148.7 / 461.2 / 56.0 | 1,812.2 | 311.7 / 666.0 / −21.3 | 227.6 | 1,706.7 |
| 10 | 4,408.1 | 2,236.1 | 1,485.5 | 465.4 | 8,595.2 | 3,934.1 | 318.0 / 601.7 / 472.7 | 2,541.7 | 158.1 / 476.7 / 57.2 | 1,849.7 | 309.4 / 714.3 / −14.3 | 266.9 | 1,726.0 |

| P | Revenue growth | EBIT margin | Noncash current assets | Operating cash | Net fixed assets | Total operating assets | Current operating liabilities | Total operating liabilities | Funded debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.7% | 25.7% | 1,346.5 | 401.1 | 1,442.4 | 7,821.2 | 2,652.9 | 2,982.2 | 3,306.7 | 1,532.2 |
| 2 | 5.7% | 26.5% | 1,434.7 | 423.8 | 1,468.1 | 7,957.8 | 2,793.7 | 3,123.1 | 3,303.8 | 1,530.9 |
| 3 | 5.7% | 27.4% | 1,529.6 | 448.0 | 1,535.3 | 8,144.2 | 2,944.0 | 3,273.4 | 3,328.5 | 1,542.3 |
| 4 | 5.6% | 28.4% | 1,629.5 | 473.3 | 1,648.6 | 8,382.5 | 3,100.1 | 3,429.4 | 3,384.7 | 1,568.4 |
| 5 | 5.4% | 29.3% | 1,732.5 | 499.1 | 1,812.5 | 8,675.3 | 3,258.1 | 3,587.5 | 3,476.7 | 1,611.0 |
| 6 | 5.0% | 29.4% | 1,811.0 | 523.8 | 2,020.4 | 8,986.4 | 3,399.0 | 3,728.3 | 3,593.1 | 1,665.0 |
| 7 | 4.4% | 29.5% | 1,883.4 | 547.0 | 2,275.1 | 9,336.8 | 3,527.6 | 3,857.0 | 3,744.6 | 1,735.2 |
| 8 | 3.8% | 29.6% | 1,947.7 | 568.1 | 2,579.0 | 9,726.1 | 3,640.6 | 3,970.0 | 3,933.4 | 1,822.7 |
| 9 | 3.2% | 29.6% | 2,002.3 | 586.4 | 2,933.4 | 10,153.3 | 3,734.8 | 4,064.2 | 4,161.0 | 1,928.1 |
| 10 | 2.6% | 29.6% | 2,045.7 | 601.7 | 3,338.2 | 10,616.7 | 3,807.7 | 4,137.0 | 4,427.9 | 2,051.8 |

### C — Competitive Erosion

**$9.70 per ADS**, with unfloored value $9.6984. PV of explicit owner cash flow is **$4,232.97 million**, PV of terminal value is **$2,696.55 million** and total common equity value is **$15,322.89 million**.

| P | Membership | Commerce | Audio | Social | Revenue | Gross profit | S&M / R&D / G&A | EBIT | Interest / tax / NCI | Common NI | D&A / capex / ΔWC | Net draw | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,767.3 | 1,379.7 | 548.7 | 696.8 | 5,392.4 | 2,232.4 | 231.9 / 382.9 / 355.9 | 1,261.8 | 107.6 / 207.8 / 28.4 | 918.1 | 258.8 / 226.5 / 60.7 | 19.3 | 909.1 |
| 2 | 2,763.9 | 1,358.9 | 566.3 | 618.4 | 5,307.5 | 2,159.7 | 250.8 / 379.5 / 351.6 | 1,177.8 | 117.8 / 193.5 / 26.0 | 840.6 | 240.2 / 228.2 / 73.1 | 41.8 | 821.2 |
| 3 | 2,735.7 | 1,331.8 | 580.0 | 557.7 | 5,205.2 | 2,080.0 | 268.1 / 374.8 / 346.1 | 1,091.0 | 128.9 / 178.0 / 23.5 | 760.6 | 221.2 / 229.0 / 73.6 | 55.6 | 734.8 |
| 4 | 2,683.3 | 1,298.7 | 589.3 | 511.1 | 5,082.4 | 1,992.7 | 283.3 / 368.5 / 339.2 | 1,001.6 | 140.9 / 161.4 / 21.0 | 678.4 | 202.0 / 228.7 / 73.8 | 68.7 | 646.5 |
| 5 | 2,608.0 | 1,260.0 | 594.0 | 475.8 | 4,937.9 | 1,897.8 | 296.3 / 360.5 / 330.8 | 910.3 | 153.8 / 143.7 / 18.4 | 594.4 | 182.7 / 227.1 / 73.5 | 80.6 | 557.0 |
| 6 | 2,553.5 | 1,233.0 | 599.7 | 448.2 | 4,834.3 | 1,848.1 | 282.3 / 348.1 / 320.0 | 897.7 | 158.8 / 141.9 / 17.9 | 579.1 | 172.1 / 223.3 / 23.3 | 50.9 | 555.6 |
| 7 | 2,518.5 | 1,216.7 | 606.4 | 427.0 | 4,768.7 | 1,812.6 | 270.9 / 338.6 / 311.9 | 891.3 | 162.5 / 141.4 / 17.6 | 569.8 | 163.1 / 221.3 / 18.7 | 52.6 | 545.5 |
| 8 | 2,502.0 | 1,210.9 | 614.2 | 411.6 | 4,738.7 | 1,790.4 | 261.6 / 331.7 / 306.1 | 891.0 | 166.3 / 142.0 / 17.5 | 565.2 | 155.4 / 221.1 / 14.6 | 54.9 | 539.7 |
| 9 | 2,503.7 | 1,215.2 | 623.1 | 401.3 | 4,743.4 | 1,780.7 | 254.2 / 327.3 / 302.6 | 896.5 | 170.3 / 143.8 / 17.5 | 565.0 | 148.9 / 222.7 / 10.9 | 57.9 | 538.2 |
| 10 | 2,523.6 | 1,229.9 | 633.1 | 395.7 | 4,782.3 | 1,783.2 | 248.7 / 325.2 / 301.3 | 908.0 | 174.4 / 146.7 / 17.6 | 569.3 | 143.5 / 226.0 / 7.5 | 61.5 | 540.8 |

| P | Revenue growth | EBIT margin | Noncash current assets | Operating cash | Net fixed assets | Total operating assets | Current operating liabilities | Total operating liabilities | Funded debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.2% | 23.4% | 1,272.6 | 377.5 | 1,421.5 | 7,702.8 | 2,502.1 | 2,831.4 | 3,328.9 | 1,542.5 |
| 2 | −1.6% | 22.2% | 1,271.1 | 371.5 | 1,409.6 | 7,683.4 | 2,421.6 | 2,750.9 | 3,370.7 | 1,561.9 |
| 3 | −1.9% | 21.0% | 1,264.9 | 364.4 | 1,417.4 | 7,677.8 | 2,334.5 | 2,663.9 | 3,426.3 | 1,587.6 |
| 4 | −2.4% | 19.7% | 1,252.8 | 355.8 | 1,444.0 | 7,683.8 | 2,240.1 | 2,569.4 | 3,495.0 | 1,619.5 |
| 5 | −2.8% | 18.4% | 1,234.5 | 345.7 | 1,488.5 | 7,699.8 | 2,138.1 | 2,467.4 | 3,575.6 | 1,656.8 |
| 6 | −2.1% | 18.6% | 1,203.8 | 338.4 | 1,539.6 | 7,713.0 | 2,076.8 | 2,406.2 | 3,626.4 | 1,680.4 |
| 7 | −1.4% | 18.7% | 1,182.6 | 333.8 | 1,597.8 | 7,745.5 | 2,032.4 | 2,361.7 | 3,679.0 | 1,704.7 |
| 8 | −0.6% | 18.8% | 1,170.5 | 331.7 | 1,663.5 | 7,796.9 | 2,003.5 | 2,332.9 | 3,733.9 | 1,730.2 |
| 9 | 0.1% | 18.9% | 1,166.9 | 332.0 | 1,737.3 | 7,867.4 | 1,989.4 | 2,318.7 | 3,791.7 | 1,757.0 |
| 10 | 0.8% | 19.0% | 1,171.7 | 334.8 | 1,819.8 | 7,957.5 | 1,989.4 | 2,318.8 | 3,853.2 | 1,785.5 |

### Terminal schedules

Historical operating ROIC, including acquisition goodwill, was **36.32% for FY2025** and **29.86% for the twelve months to September 2026**. These are derived from core EBIT after tax divided by average opening and closing operating invested capital. FY2025 uses RMB9,678 million of core EBIT and a 17.64% effective tax rate after removing the UMG gain from the denominator. The trailing calculation uses RMB9,895 million of core EBIT and a 17.04% tax rate. The average invested-capital inputs are $3,105.67 million and $3,491.39 million for FY2025 and $3,404.98 million and $4,860.39 million for the trailing period. The historically favorable working-capital structure helps explain those returns. The terminal `R` values are judgments about incremental capital. [TME FY2025 Form 20-F, income statement, balance sheet and Notes 7 and 10](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2025 balance sheet](https://www.sec.gov/Archives/edgar/data/1744676/000095010325014559/dp237265_ex9901.htm), [TME Q3 2026 financial statements](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm)

| ID | P10 growth | g | r | R | NOPAT reinvested | P11 revenue | EBIT / NOPAT | Interest / tax / NCI | Common NI | Net investment | Net draw | Owner CF | Terminal value at P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1.94% | 2.00% | 9.34% | 12.50% | 16.00% | 7,514.08 | 2,091.49 / 1,673.19 | 152.69 / 387.76 / 46.53 | 1,504.51 | 267.71 | 182.94 | 1,419.74 | 19,342.57 |
| B | 2.59% | 2.50% | 9.34% | 13.50% | 18.52% | 8,810.06 | 2,605.26 / 2,084.21 | 168.26 / 487.40 / 58.49 | 1,891.11 | 385.96 | 263.75 | 1,768.90 | 25,861.05 |
| C | 0.82% | 1.00% | 9.34% | 9.34% | 10.71% | 4,830.09 | 917.09 / 733.67 | 177.25 / 147.97 / 17.76 | 574.12 | 78.55 | 53.68 | 549.24 | 6,585.66 |

### D — Forced Restructuring

**$0.00 per ADS**, with an unfloored value of **−$0.2870 per ADS**. The middle case assumes a loss of material operating claims, no proceeds for common from those operations, and settlement in year three. It treats funded debt and the identified financial claims as payable ahead of common. The legal location and priority of individual assets and claims are not sufficiently disclosed to verify this waterfall. With the investment realization and costs held fixed, recovery of approximately **23.13%** of estimated November liquid assets would be needed before common receives anything. [TME FY2025 Form 20-F, Items 3.D and 4.C, VIE and remittance risks](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME September 2026 prospectus, Risk Factors and structural subordination](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm)

| Recovery waterfall | USD millions |
|---|---:|
| Collectible liquid assets, 15% of November estimate | 1,188.16 |
| Portfolio proceeds, 70% of September FVOCI carrying value | 1,957.94 |
| Gross collectible assets | 3,146.10 |
| Settlement and realization cost, 8% of gross proceeds | −251.69 |
| Funded debt including leases | −3,309.50 |
| Other financial claims | −177.67 |
| **Unfloored residual at settlement** | **−592.76** |
| **Common recovery after floor** | **0.00** |

## Material assumptions and evidence

The inputs below are judgments unless identified as filed or derived. Forecast ratios and growth inputs use linear steps between P1, P5 and P10, with operating capex converging to the terminal reinvestment requirement. Stream revenue grows by `(1 + activity growth) × (1 + yield growth)`. For membership, activity means payers and yield means spend per payer. For the other streams, activity means monetized usage, transactions or inventory, and yield captures realized spend or monetization mix.

### Revenue assumptions

Each cell gives the annual percentage inputs at **P1 / P5 / P10**.

| Driver | A | B | C |
|---|---:|---:|---:|
| Legacy payers | 1.5 / 1.4 / 0.4 | 2.0 / 1.8 / 0.6 | −1.0 / −3.0 / −0.5 |
| Spend per legacy payer | 4.0 / 3.0 / 1.6 | 4.5 / 3.7 / 1.9 | 1.8 / 0.2 / 1.3 |
| Commerce activity | 4.0 / 2.7 / 1.5 | 5.5 / 3.7 / 1.9 | 1.0 / −1.5 / 1.0 |
| Commerce yield | 1.0 / 1.2 / 0.8 | 1.5 / 1.3 / 1.0 | −2.0 / −1.5 / 0.2 |
| Audio activity | 5.0 / 3.3 / 1.3 | 12.0 / 7.5 / 2.0 | 3.0 / 0.6 / 1.0 |
| Audio yield | 3.0 / 1.9 / 0.9 | 6.5 / 4.0 / 1.4 | 1.0 / 0.2 / 0.6 |
| Social activity | −8.0 / −3.5 / −0.7 | −8.0 / −3.5 / −0.7 | −10.0 / −5.0 / −1.0 |
| Social yield | −3.0 / −1.6 / 0.0 | −3.0 / −1.6 / 0.0 | −3.0 / −2.0 / −0.4 |

- **A.** Higher SVIP adoption supports early spend growth even with modest payer additions. The acquisition anniversary removes the initial reporting lift. Growth fades as conversion and pricing mature, while social shrinks more slowly from a lower base. TME’s historical payers and ARPPU increased as music MAUs declined, which supports the direction of the mix shift. [TME FY2025 Form 20-F, Item 5.A, operating metrics](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2026 Form 6-K, Business Highlights and Financial Review](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm)
- **B.** The faster early audio pace requires repeat gains in paid conversion, engagement and advertiser yield as shared tools reach more listeners. It fades as those gains become part of the base. It assumes the existing SAMR conditions continue and places no value on an eventual permission to raise protected audio prices or tie distribution. Ximalaya’s cash profitability is the key unobserved input. Spotify’s audiobook product supports willingness to pay for the format in a music service, with different market economics. [TME Q3 2026 call, Ximalaya integration Q&A](https://stockanalysis.com/quote/hkg/1698/transcripts/729927-q3-2026/), [SAMR Ximalaya decision, §§ IV–VI](https://www.samr.gov.cn/fldes/tzgg/ftj/art/2026/art_871d4600a487446587a93e044216a5e5.html), [Spotify audiobook expansion, access options](https://newsroom.spotify.com/2026-10-07/audiobooks-global-expansion/)
- **C.** Consolidation supports P1 reported growth even as legacy membership weakens. P2–5 reflect compounding paid churn, promotion and ad pressure. P6–10 assume a smaller retained base, less social drag and modest nominal yield gains. QuestMobile documents ecosystem-led rival growth and NetEase demonstrates a viable local paid alternative. TME’s reported SVIP resilience means sustained paid displacement is a scenario judgment. [QuestMobile H1 2026 report, § VIII](https://www.questmobile.com.cn/research/report/2084487578531254273/), [NetEase Cloud Music H1 2026 report, Management Discussion and Analysis](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0924/2026092400333.pdf#page=14), [TME Q3 2026 Form 6-K, Business Highlights](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm)

### Costs, reinvestment and financing assumptions

Percentages below are **P1 / P5 / P10**. Gross margins apply to each stream. Operating expenses, working-capital balances, capex and D&A are percentages of group revenue.

| Input | A | B | C |
|---|---:|---:|---:|
| Membership gross margin | 50.5 / 52.0 / 51.0 | 51.0 / 53.0 / 52.0 | 48.7 / 44.9 / 43.3 |
| Commerce gross margin | 26.0 / 28.3 / 28.5 | 26.0 / 29.3 / 29.5 | 25.0 / 22.5 / 22.1 |
| Audio gross margin | 51.0 / 52.5 / 52.0 | 51.5 / 56.0 / 55.0 | 49.5 / 47.0 / 45.5 |
| Social gross margin | 39.5 / 37.0 / 35.5 | 39.5 / 37.0 / 35.5 | 38.5 / 34.5 / 33.0 |
| Selling and marketing | 3.6 / 3.8 / 3.7 | 3.8 / 3.9 / 3.7 | 4.3 / 6.0 / 5.2 |
| R&D | 6.9 / 6.8 / 6.7 | 7.3 / 7.2 / 7.0 | 7.1 / 7.3 / 6.8 |
| G&A excluding R&D | 6.2 / 5.7 / 5.8 | 6.4 / 5.7 / 5.5 | 6.6 / 6.7 / 6.3 |
| Noncash operating current assets | 22.8 / 22.7 / 22.5 | 23.5 / 24.3 / 23.8 | 23.6 / 25.0 / 24.5 |
| Net operating working capital excluding minimum cash | −23.8 / −23.2 / −22.0 | −22.8 / −21.4 / −20.5 | −22.8 / −18.3 / −17.1 |
| Capex including purchased rights and lease additions | 4.10 / 5.20 / 7.06 | 4.80 / 6.50 / 8.31 | 4.20 / 4.60 / 4.73 |
| D&A | 4.8 / 3.5 / 3.2 | 5.0 / 4.2 / 3.6 | 4.8 / 3.7 / 3.0 |
| Interest on opening funded debt | 3.25 / 3.70 / 3.80 | 3.25 / 3.70 / 3.80 | 3.25 / 4.40 / 4.60 |
| Effective operating tax | 18.0 / 19.0 / 20.0 | 18.0 / 19.0 / 20.0 | 18.0 / 19.0 / 20.0 |

- **Operating margin, A–C.** FY2025 gross margin and core operating margin were 44.18% and 29.41%. Q3 2026 fell to 42.76% and 25.62% as merchandise, live events and integration costs weighed on mix. Stream margins are allocations calibrated to TME’s consolidated results because TME discloses a single operating segment. Early-period gross margins retain the Q3 mix pressure. A benefits from higher subscription mix and spreading royalty floors through P5, with later supplier pricing and selling costs limiting further improvement. B bears more R&D and integration costs upfront. Ad infrastructure, shared overhead and better audio monetization raise margins through P5, after which renewals and creator costs temper the gain. C raises promotion and loses fixed-cost absorption through P5. A smaller expense base helps thereafter, while competitive gross margins remain depressed. TME’s stated channel-spending and headcount-efficiency plans support the timing of investment and savings. The magnitude is a model judgment. Ordinary SBC is embedded in the expense ratios and remains charged in common net income. [TME FY2025 Form 20-F, Item 5.A and Note 8](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2026 prepared remarks, CFO financial review](https://filecache.investorroom.com/mr5irasia_tencent_tc/221/download/TME%20Transcript%203Q26.pdf#page=8), [UMG Q3 2026 results, Recorded Music and wholesale pricing](https://www.universalmusic.com/news/universal-music-group-n-v-reports-financial-results-for-the-third-quarter-and-nine-months-ended-september-30-2026)
- **Reinvestment, A–C.** Research’s FY2025 cash capex was $178.57 million (RMB1,188 million), or 3.6% of revenue. June trailing PP&E and intangible purchases totaled $159.64 million (RMB1,062 million). P1 allows for leased asset additions and post-deal rights and platform needs. D&A starts near the 4.72% September trailing rate and fades as acquired intangibles amortize. B funds a larger catalog and more platform investment. C retains essential catalog investment and loses part of its advance-funding benefit. The mature A and B gross capex ratios are materially above observed cash capex. They are the amounts needed to reconcile period-11 net reinvestment to the selected growth and return after allowing for replacement D&A and working-capital financing. They depend on continuing cash purchases of rights and platform assets, whose mature split is undisclosed. Capitalizable purchases are included in capex. Expensed development stays in R&D, and approved construction payables and royalty prepayments are reflected in working capital. Further acquisitions and other separately modeled operating reinvestment are zero. [TME FY2025 Form 20-F, cash-flow statement and Notes 8, 14, 15 and 29](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME H1 2026 interim statements, cash-flow statement and Note 26](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [Live Nation Q3 2026 Form 10-Q, Seasonality and Liquidity](https://investors.livenationentertainment.com/sec-filings/all-sec-filings/content/0001335258-26-000053/lyv-20260930.htm)
- **Operating balance sheet and funded share, A–C.** September invested capital of RMB32,334.7 million is total assets of RMB122,357 million less liquid assets of RMB51,492 million and investments of RMB22,441 million, plus RMB2,408.7 million minimum operating cash, less RMB18,498 million operating liabilities. Funded debt is RMB11,733 million of bank loans, RMB10,034 million of notes and RMB329 million of lease liabilities. Rights of use sit in fixed assets and their additions, depreciation and financing are included in capex, D&A and net borrowing. Defined-contribution pensions are operating expense and have no separate funding liability. Payables, advances, deferred revenue, tax accruals and ordinary other liabilities are operating. The RMB1,182 million financial-claim proxy comprises RMB410 million investment payables, RMB448 million minority puts and RMB324 million acquisition consideration. These claims are deducted once in the equity bridge. The model holds long operating balances at opening book amounts, retains operating cash equal to 7% of sales and rolls fixed assets by capex less D&A. It rolls operating equity by common net income less owner cash flow, with modeled non-controlling earnings allocated outside common. [TME Q3 2026 Form 6-K, balance sheet](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [TME H1 2026 interim statements, Notes 21–24](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [TME FY2025 Form 20-F, Notes 2 and 14](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm)
- **Financing and minority income, A–C.** Net borrowing equals `L × (capex − D&A + ΔWC)`. Existing principal refinances, and interest uses opening debt. The 3.25% opening blended rate is anchored to the three USD notes and lower RMB bank costs. Refinancing raises it gradually, with worse terms in C. TME’s recent issuance, bank facilities and continued cash generation support using the stipulated funded share. Capacity at the later C leverage is unverified, which makes the no-new-borrowing sensitivity relevant. Minority income is 3% of post-tax consolidated operating earnings after interest, calibrated to the recent reported allocation. Common receives modeled residual cash or supplies any deficit without changing the ADS count. [TME September 2026 prospectus, capitalization, maturities and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm), [TME H1 2026 interim statements, Note 21](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [TME Q3 2026 Form 6-K, income statement](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm)
- **Tax, A–C.** The 18% starting rate is near FY2025’s 17.64% normalized effective rate, 16.70% normalized cash-tax rate and the trailing 17.04% filed effective rate. FY2025 used RMB1,924 million tax expense and RMB1,821 million cash tax against RMB13,277 million pretax profit less the RMB2,373 million UMG gain. The gradual rise to 20% allows for a less favorable mix of concessions and withholding as the business matures. The PRC standard rate is 25%, and qualifying entities receive 15% or other concessions. FY2025’s RMB561 million unrecognized cumulative losses carry no separate tax value in the model because their entity-level usability is unverified. Available ordinary concessions are reflected in the blended rate. [TME FY2025 Form 20-F, cash-flow statement and Notes 7 and 10](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm)
- **Excess assets, A–C.** The reserve for unavailable cash is 25% of estimated November liquidity above minimum operating cash. This is a judgment about access and remittance. September FVOCI, equity-method and other investments of RMB18,608 million, RMB2,759 million and RMB1,074 million are included at 90%, 70% and 60% of book, respectively, to allow for realization, taxes and uncertain timing. The identified claims reduce the proceeds. Deposit interest, stake earnings and investment gains are outside forecast earnings. September group liquidity is demonstrable, while its restricted or offshore composition at the valuation date remains unverified. [TME Q3 2026 Form 6-K, balance sheet](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [TME H1 2026 interim statements, Notes 14 and 23](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [TME FY2025 Form 20-F, Items 3.D and 4.C](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm)
- **Terminal growth and return, A–C.** A’s 2.00% growth reflects mature paid conversion and limited additional yield. B’s 2.50% allows a broader audio and advertising base under SAMR conditions. C’s 1.00% reflects nominal yield growth at a smaller franchise. P10 growth is within 0.2 percentage points of `g` in every case. A and B apply one incremental return each, below the January 2026 U.S. Entertainment sector benchmark of 14.27% and below TME’s observed book returns. The premium rests on the retained music membership, shared costs and Tencent distribution specified in weigh. Legacy membership alone remains over half of P10 revenue in both paths. B’s higher return reflects broader use of those existing assets across services. C uses `R = r`. In base cases, period-11 capex, D&A and working-capital ratios yield the same net investment as `g / R × NOPAT`. Terminal value is period-11 owner cash flow divided by `r − g`. [Damodaran, Margin and ROIC by Sector, January 2026 U.S. Entertainment row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html), [TME FY2025 Form 20-F, Items 4.B and 5.A](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [SAMR Ximalaya decision, §§ IV–VI](https://www.samr.gov.cn/fldes/tzgg/ftj/art/2026/art_871d4600a487446587a93e044216a5e5.html)
- **Sensitivity mechanics.** The rate cases change discounting and the perpetuity denominator. C’s `R` moves with the sensitivity discount rate. The no-new-borrowing case refinances opening debt and sets incremental net borrowing to zero. The pre-fade case freezes the P5 operating margin, capex, D&A and working-capital ratios from P6 onward, while continuing the revenue paths. The specified `g / R` formula still determines terminal net reinvestment. D uses the same stressed recovery waterfall in each rate sensitivity.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 27.83% | Premium renewal and shared costs sustain margins. Royalty renewals, marketing and a lower-margin commerce mix limit expansion. | Conditional listener retention, shared costs and Tencent distribution | 12.50% | Damodaran January 2026 U.S. Entertainment ROIC 14.27%, discounted for rights and competition. [Sector table](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html) |
| B | 29.57% | Stronger audio monetization and shared ad and platform costs help offset creator royalties and continuing product investment. | Existing retention, shared costs and strategic distribution persist across a broader base. | 13.50% | Same 14.27% benchmark, with more shared-cost utilization than A. [Sector table](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html) |
| C | 18.99% | A smaller retained customer base and cost reductions stabilize margins after paid switching, promotion and reduced cost absorption. | None | 9.34% | None. R equals r. |

## Sensitivities

USD per ADS, after the equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 16.97 | 14.18 | 14.61 | 15.57 |
| B | 19.88 | 16.07 | 16.49 | 17.73 |
| C | 10.21 | 9.29 | 9.41 | 9.65 |
| D | 0.00 | 0.00 | 0.00, unchanged | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Music Retention | 0.50 | $15.38 |
| B | Audio Integration | 0.15 | $17.70 |
| C | Competitive Erosion | 0.30 | $9.70 |
| D | Forced Restructuring | 0.05 | $0.00 |
| | **Probability-weighted** | **1.00** | **$13.26** |