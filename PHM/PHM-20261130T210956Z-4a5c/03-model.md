**Constants:** Valuation date **November 30, 2026**. `r = 0.0493 + 0.0441 = 0.0934` exactly, using the [U.S. Treasury nominal 10-year par yield, November 30, 2026, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Aswath Damodaran’s implied U.S. equity risk premium, November 1, 2026, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). **185.291754 million diluted shares**, **$918.619 million estimated excess assets** in A–C, and `L = 1,783.504 / 14,058.195 = 12.686578895797…%`. Amounts are in **USD millions** except per-share values, home counts and average selling prices, which are in USD thousands.

## Schedules

Periods 1–10 end on November 30 of 2027–2036. Cash flows arrive at period-end. All forward figures are derived from the assumptions below, and all sources were retrieved November 30, 2026. The [decimal PowerShell model](C:/Users/Dylan/projects/company-reports/PHM/PHM-20261130T210956Z-4a5c/workings/03-model-dcf.ps1) prints the schedules, verifies the opening bridge and annual balance sheets, and reruns the four sensitivities.

### Shared opening balance and first forecast period

| Opening balance, $m | September 30, 2026 | November 30, 2026 estimate |
|---|---:|---:|
| Unrestricted cash | 1,369.902 | 1,418.619 |
| Cash reserved for operations | 500.000 | 500.000 |
| Excess unrestricted cash | 869.902 | 918.619 |
| Operating working capital, including operating cash | 13,677.854 | 13,754.281 |
| Net productive assets | 238.600 | 238.350 |
| Operating JV investments | 141.741 | 144.741 |
| **Operating invested capital** | **14,058.195** | **14,137.373** |
| Corporate financing debt | 1,783.504 | 1,783.504 |
| Operating equity | 12,274.691 | 12,353.869 |

The September inputs come from the latest filed balance sheet, with productive assets estimated from the most recent separately disclosed PP&E. The September balance also has an estimated $48.632 million dividend payable carried outside operating working capital. Cash paid before valuation is estimated from the same amount. The November balance includes a $76.427 million cash investment in operating working capital, net productive asset movement of negative $0.250 million, and $3.000 million of JV investment. Restricted cash remains in operations. The operating equity roll excludes the excess cash added to valuation. [PulteGroup, Q3 2026 Form 10-Q, balance sheet, statement of shareholders’ equity and Notes 2, 4 and 8](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, FY2025 Form 10-K, Note 1, “Property and equipment”](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm)

October–November estimated cash from operations of **$217.820 million**, less $17.472 million of capex, $3.000 million of JV investment, $48.632 million of dividends and $99.999 million of estimated repurchases, gives the November unrestricted balance. Estimated operating cash flow is a share of management’s implied Q4 cash flow. The November repurchase amount remains unverified. The dividend announced in November was payable in January 2027, after the valuation date. It is a distribution of owner cash and is already covered by the forecast’s cash available to owners. [PulteGroup, Q3 earnings presentation, full-year 2026 outlook](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf#page=4), [PulteGroup, Q3 2026 Form 10-Q, cash-flow statement and statement of shareholders’ equity](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, November 19, 2026 dividend announcement](https://newsroom.pultegroupinc.com/274829-pultegroup-increases-quarterly-cash-dividend-by-4-to-0-27-per-share/)

The same December 2026 estimate enters all three going-concern outcomes. It contributes **2,900 closings and $1,609.5 million of home sales**. The remaining period-1 closings, from January–November 2027, are approximately **24,541 in A, 23,898 in B and 23,806 in C**. The forecast begins at the midpoint of Q4 guidance for closings, selling price and reported home gross margin. Compared with the Q3 run rate, the higher modeled Q4 closing count reflects year-end delivery seasonality and the September backlog. The lower selling price and gross margin reflect the guided mix and concession pressure. B and C start with weaker Texas and West volume and pricing. A also models weakness there, offset by relative strength in Florida and the Southeast. [PulteGroup, Q3 2026 Form 10-Q, Item 2, regional closings, orders and backlog](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, October 22, 2026 earnings call, CFO prepared remarks containing Q4 guidance](https://www.fool.com/earnings/call-transcripts/2026/10/22/pulte-phm-q3-2026-earnings-call-transcript/)

**Schedule definitions.** Home gross profit is after home-sale costs and before corporate financing interest. Consolidated EBIT adds Other Homebuilding and Financial Services profit and opening JV income, then deducts SG&A and recurring abandoned-option costs. **SBC is included in SG&A** and stays expensed in owner cash flow. Tax is the normalized book charge. Modeled state tax savings enter cash flow through the deferred tax asset roll. `ΔWC` and `ΔJV` are uses of cash when positive. Operating invested capital equals operating working capital plus net productive assets and JVs. It equals corporate financing debt plus operating equity. Operating equity rolls by net income less owner cash flow.

### A | Del Webb Premium | probability 0.35

**$153.89 per share**, both unfloored and floored. The active-adult site and amenity advantage builds through periods 2–5 as more Florida and Southeast communities deliver. Development costs, concessions and slower growth temper the margin thereafter. Period-10 revenue growth is 2.62% and operating margin is 17.65%.

| Period | Homes | ASP $k | Northeast | Southeast | Florida | Midwest | Texas | West | Other HB | Financial Services | Revenue | Growth |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27,441 | 553.3 | 943.4 | 2,812.1 | 4,392.5 | 2,563.7 | 1,401.9 | 3,069.5 | 151.8 | 356.9 | 15,691.9 | — |
| 2 | 28,270 | 563.7 | 986.3 | 2,960.1 | 4,664.2 | 2,685.6 | 1,455.7 | 3,184.1 | 159.4 | 373.9 | 16,469.2 | 4.95% |
| 3 | 29,351 | 575.5 | 1,041.2 | 3,146.1 | 5,000.6 | 2,840.6 | 1,526.3 | 3,335.4 | 168.9 | 396.3 | 17,455.6 | 5.99% |
| 4 | 30,377 | 588.0 | 1,097.1 | 3,335.3 | 5,343.0 | 2,998.3 | 1,598.4 | 3,489.9 | 178.6 | 419.1 | 18,459.7 | 5.75% |
| 5 | 31,278 | 600.8 | 1,150.4 | 3,516.4 | 5,672.5 | 3,148.9 | 1,666.9 | 3,636.6 | 187.9 | 440.9 | 19,420.4 | 5.20% |
| 6 | 32,066 | 613.2 | 1,200.4 | 3,685.5 | 5,979.4 | 3,289.9 | 1,731.6 | 3,775.4 | 196.6 | 461.3 | 20,320.1 | 4.63% |
| 7 | 32,697 | 625.1 | 1,245.2 | 3,836.3 | 6,251.5 | 3,416.1 | 1,790.1 | 3,901.0 | 204.4 | 479.5 | 21,124.1 | 3.96% |
| 8 | 33,227 | 636.6 | 1,286.6 | 3,973.5 | 6,495.1 | 3,532.2 | 1,845.2 | 4,019.6 | 211.5 | 496.3 | 21,860.1 | 3.48% |
| 9 | 33,648 | 647.6 | 1,324.2 | 4,095.2 | 6,705.9 | 3,636.8 | 1,896.5 | 4,130.5 | 217.9 | 511.2 | 22,518.2 | 3.01% |
| 10 | 33,985 | 657.9 | 1,358.8 | 4,202.3 | 6,881.4 | 3,731.9 | 1,946.1 | 4,238.6 | 223.6 | 524.6 | 23,107.2 | 2.62% |

| P | Home gross | SG&A | SBC in SG&A | Option loss | FS cost | EBIT | Margin | Interest | Tax | Net income to common | D&A | Capex | ΔWC | ΔJV | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,836.5 | 1,591.0 | 54.9 | 42.8 | 218.5 | 2,359.9 | 15.04% | 103.4 | 552.8 | 1,703.6 | 111.4 | 114.6 | −616.5 | −8.1 | −78.8 | 2,246.2 | 2,054.3 |
| 2 | 4,191.2 | 1,641.4 | 57.6 | 43.0 | 228.1 | 2,671.9 | 16.22% | 98.9 | 630.4 | 1,942.6 | 116.9 | 120.2 | 406.0 | 6.8 | 52.8 | 1,579.3 | 1,321.0 |
| 3 | 4,594.2 | 1,689.0 | 61.1 | 43.9 | 241.7 | 3,036.3 | 17.39% | 101.9 | 718.9 | 2,215.4 | 123.9 | 129.2 | 619.2 | 8.6 | 80.3 | 1,662.7 | 1,272.0 |
| 4 | 4,965.6 | 1,750.5 | 64.6 | 44.7 | 255.6 | 3,355.6 | 18.18% | 106.6 | 796.0 | 2,453.0 | 132.9 | 138.4 | 630.1 | 8.7 | 81.8 | 1,890.3 | 1,322.6 |
| 5 | 5,224.1 | 1,804.0 | 68.0 | 47.0 | 268.9 | 3,567.9 | 18.37% | 111.3 | 846.8 | 2,609.7 | 139.8 | 147.6 | 653.6 | 8.4 | 85.0 | 2,024.9 | 1,295.7 |
| 6 | 5,426.8 | 1,877.7 | 71.1 | 49.2 | 281.4 | 3,703.7 | 18.23% | 116.3 | 878.9 | 2,708.5 | 146.3 | 152.4 | 712.3 | 7.8 | 92.1 | 2,074.4 | 1,214.0 |
| 7 | 5,600.6 | 1,952.0 | 73.9 | 51.1 | 292.5 | 3,809.4 | 18.03% | 121.6 | 903.5 | 2,784.3 | 150.0 | 156.3 | 738.6 | 7.0 | 95.4 | 2,127.7 | 1,138.8 |
| 8 | 5,774.6 | 2,020.0 | 76.5 | 52.9 | 302.7 | 3,920.9 | 17.94% | 127.1 | 929.5 | 2,864.3 | 155.2 | 159.6 | 691.7 | 6.4 | 89.1 | 2,251.0 | 1,101.9 |
| 9 | 5,926.6 | 2,091.8 | 78.8 | 54.5 | 311.8 | 4,006.3 | 17.79% | 132.3 | 949.1 | 2,924.9 | 157.6 | 162.1 | 637.8 | 5.7 | 82.2 | 2,359.0 | 1,056.1 |
| 10 | 6,059.3 | 2,157.7 | 80.9 | 55.9 | 320.0 | 4,077.6 | 17.65% | 137.1 | 965.4 | 2,975.1 | 161.8 | 166.4 | 588.1 | 5.1 | 75.8 | 2,453.1 | 1,004.5 |

| P | Operating cash | Restricted cash | Net inventory | Net mortgage | Other net operating | DTA | Operating WC | Productive assets | JVs | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 502.1 | 38.0 | 13,513.0 | 60.7 | −1,017.3 | 41.3 | 13,137.8 | 241.5 | 136.6 | 13,515.9 | 1,704.7 | 11,811.3 |
| 2 | 527.0 | 39.8 | 13,944.0 | 63.4 | −1,067.7 | 37.3 | 13,543.8 | 244.8 | 143.4 | 13,932.0 | 1,757.5 | 12,174.6 |
| 3 | 558.6 | 42.2 | 14,610.2 | 67.2 | −1,148.6 | 33.3 | 14,163.0 | 250.0 | 152.0 | 14,565.0 | 1,837.8 | 12,727.3 |
| 4 | 590.7 | 44.7 | 15,272.0 | 71.1 | −1,214.6 | 29.3 | 14,793.1 | 255.6 | 160.8 | 15,209.5 | 1,919.5 | 13,289.9 |
| 5 | 621.5 | 47.0 | 15,972.9 | 74.8 | −1,296.6 | 27.3 | 15,446.8 | 263.3 | 169.1 | 15,879.2 | 2,004.5 | 13,874.8 |
| 6 | 650.2 | 49.2 | 16,712.8 | 78.2 | −1,356.7 | 25.3 | 16,159.1 | 269.4 | 177.0 | 16,605.5 | 2,096.6 | 14,508.8 |
| 7 | 676.0 | 51.1 | 17,476.3 | 81.3 | −1,410.4 | 23.3 | 16,897.7 | 275.8 | 184.0 | 17,357.4 | 2,192.0 | 15,165.4 |
| 8 | 699.5 | 52.9 | 18,191.0 | 84.2 | −1,459.5 | 21.3 | 17,589.3 | 280.1 | 190.4 | 18,059.8 | 2,281.1 | 15,778.7 |
| 9 | 720.6 | 54.5 | 18,847.5 | 86.7 | −1,503.4 | 21.3 | 18,227.2 | 284.6 | 196.1 | 18,707.9 | 2,363.3 | 16,344.5 |
| 10 | 739.4 | 55.9 | 19,452.4 | 89.0 | −1,542.8 | 21.3 | 18,815.2 | 289.3 | 201.2 | 19,305.7 | 2,439.2 | 16,866.5 |

### B | Competitive Builder | probability 0.55

**$113.15 per share**, both unfloored and floored. Periods 1–2 absorb concessions and slow turnover on higher-cost land. In periods 3–7, inventory replacement and steadier production restore some gross margin and overhead leverage. Competition limits further gains. Period-10 revenue growth is 2.21% and operating margin is 15.13%.

| Period | Homes | ASP $k | Northeast | Southeast | Florida | Midwest | Texas | West | Other HB | Financial Services | Revenue | Growth |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26,798 | 547.1 | 904.6 | 2,687.5 | 4,193.0 | 2,507.6 | 1,363.8 | 3,005.6 | 146.6 | 339.5 | 15,148.2 | — |
| 2 | 26,950 | 552.7 | 918.2 | 2,733.4 | 4,273.0 | 2,555.5 | 1,378.9 | 3,035.6 | 148.9 | 343.5 | 15,387.0 | 1.58% |
| 3 | 27,291 | 559.9 | 941.3 | 2,807.7 | 4,397.8 | 2,630.1 | 1,408.0 | 3,096.6 | 152.8 | 352.4 | 15,786.8 | 2.60% |
| 4 | 27,799 | 568.4 | 972.6 | 2,906.2 | 4,560.2 | 2,727.3 | 1,449.7 | 3,185.5 | 158.0 | 364.4 | 16,324.0 | 3.40% |
| 5 | 28,287 | 578.2 | 1,006.0 | 3,010.6 | 4,731.5 | 2,829.7 | 1,494.7 | 3,281.8 | 163.5 | 377.2 | 16,894.8 | 3.50% |
| 6 | 28,696 | 588.0 | 1,037.4 | 3,108.6 | 4,891.8 | 2,925.5 | 1,537.4 | 3,373.5 | 168.7 | 389.2 | 17,432.1 | 3.18% |
| 7 | 28,992 | 598.1 | 1,065.6 | 3,196.3 | 5,034.6 | 3,011.0 | 1,576.0 | 3,456.6 | 173.4 | 399.9 | 17,913.3 | 2.76% |
| 8 | 29,231 | 608.3 | 1,092.4 | 3,278.9 | 5,168.3 | 3,090.9 | 1,613.4 | 3,537.3 | 177.8 | 410.1 | 18,369.1 | 2.54% |
| 9 | 29,440 | 618.7 | 1,118.7 | 3,359.3 | 5,297.2 | 3,168.0 | 1,651.0 | 3,619.0 | 182.1 | 420.0 | 18,815.4 | 2.43% |
| 10 | 29,617 | 628.6 | 1,143.4 | 3,433.5 | 5,414.2 | 3,238.0 | 1,687.5 | 3,699.0 | 186.2 | 429.3 | 19,231.1 | 2.21% |

| P | Home gross | SG&A | SBC in SG&A | Option loss | FS cost | EBIT | Margin | Interest | Tax | Net income to common | D&A | Capex | ΔWC | ΔJV | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,587.2 | 1,562.4 | 53.0 | 46.6 | 219.9 | 2,116.1 | 13.97% | 103.4 | 493.1 | 1,519.5 | 107.6 | 106.0 | −771.4 | −12.8 | −99.7 | 2,205.6 | 2,017.2 |
| 2 | 3,604.5 | 1,608.6 | 53.9 | 52.1 | 223.3 | 2,082.2 | 13.53% | 97.7 | 486.2 | 1,498.3 | 107.7 | 104.6 | 364.9 | 2.1 | 46.2 | 1,180.5 | 987.5 |
| 3 | 3,744.0 | 1,619.8 | 55.3 | 53.5 | 229.1 | 2,212.6 | 14.02% | 100.3 | 517.5 | 1,594.8 | 108.9 | 107.4 | 189.0 | 3.5 | 24.2 | 1,428.1 | 1,092.5 |
| 4 | 3,950.4 | 1,643.4 | 57.1 | 52.1 | 236.9 | 2,401.7 | 14.71% | 101.7 | 563.5 | 1,736.4 | 112.6 | 112.6 | 202.7 | 4.7 | 26.3 | 1,555.4 | 1,088.3 |
| 5 | 4,121.2 | 1,668.1 | 59.1 | 50.7 | 245.2 | 2,554.3 | 15.12% | 103.3 | 600.5 | 1,850.6 | 114.9 | 118.3 | 313.9 | 5.0 | 40.9 | 1,569.2 | 1,004.1 |
| 6 | 4,269.2 | 1,704.3 | 61.0 | 50.6 | 253.0 | 2,671.0 | 15.32% | 105.6 | 628.5 | 1,936.9 | 118.5 | 120.3 | 359.7 | 4.7 | 46.4 | 1,617.2 | 946.4 |
| 7 | 4,404.4 | 1,751.3 | 62.7 | 52.0 | 259.9 | 2,762.1 | 15.42% | 108.3 | 650.2 | 2,003.6 | 121.8 | 123.6 | 395.2 | 4.2 | 50.9 | 1,653.3 | 884.9 |
| 8 | 4,498.6 | 1,813.7 | 64.3 | 53.3 | 266.5 | 2,796.8 | 15.23% | 111.3 | 658.0 | 2,027.6 | 123.1 | 124.9 | 463.1 | 4.0 | 59.5 | 1,618.2 | 792.1 |
| 9 | 4,589.7 | 1,857.7 | 65.9 | 54.6 | 273.0 | 2,846.6 | 15.13% | 114.7 | 669.3 | 2,062.6 | 126.1 | 127.9 | 370.5 | 3.9 | 47.7 | 1,734.0 | 776.3 |
| 10 | 4,691.1 | 1,898.8 | 67.3 | 55.8 | 279.1 | 2,909.5 | 15.13% | 117.5 | 684.0 | 2,107.9 | 128.8 | 130.8 | 345.2 | 3.6 | 44.5 | 1,801.7 | 737.7 |

| P | Operating cash | Restricted cash | Net inventory | Net mortgage | Other net operating | DTA | Operating WC | Productive assets | JVs | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 484.7 | 36.7 | 13,342.5 | 60.0 | −982.4 | 41.3 | 12,982.8 | 236.8 | 132.0 | 13,351.6 | 1,683.8 | 11,667.8 |
| 2 | 492.4 | 37.2 | 13,703.0 | 60.9 | −983.0 | 37.3 | 13,347.8 | 233.8 | 134.1 | 13,715.6 | 1,730.0 | 11,985.6 |
| 3 | 505.2 | 38.2 | 13,906.2 | 62.5 | −1,008.6 | 33.3 | 13,536.8 | 232.2 | 137.5 | 13,906.5 | 1,754.2 | 12,152.3 |
| 4 | 522.4 | 39.5 | 14,142.4 | 64.6 | −1,058.7 | 29.3 | 13,739.4 | 232.2 | 142.2 | 14,113.8 | 1,780.5 | 12,333.3 |
| 5 | 540.6 | 40.9 | 14,473.4 | 66.9 | −1,095.7 | 27.3 | 14,053.4 | 235.6 | 147.2 | 14,436.1 | 1,821.4 | 12,614.7 |
| 6 | 557.8 | 42.2 | 14,849.3 | 69.0 | −1,130.6 | 25.3 | 14,413.0 | 237.3 | 151.9 | 14,802.2 | 1,867.8 | 12,934.3 |
| 7 | 573.2 | 43.4 | 15,259.2 | 70.9 | −1,161.8 | 23.3 | 14,808.2 | 239.1 | 156.1 | 15,203.4 | 1,918.7 | 13,284.6 |
| 8 | 587.8 | 44.5 | 15,736.4 | 72.7 | −1,191.3 | 21.3 | 15,271.3 | 240.9 | 160.0 | 15,672.2 | 1,978.2 | 13,694.0 |
| 9 | 602.1 | 45.5 | 16,118.7 | 74.5 | −1,220.3 | 21.3 | 15,641.8 | 242.8 | 163.9 | 16,048.5 | 2,026.0 | 14,022.6 |
| 10 | 615.4 | 46.5 | 16,474.9 | 76.1 | −1,247.2 | 21.3 | 15,986.9 | 244.7 | 167.5 | 16,399.2 | 2,070.5 | 14,328.8 |

### C | Contracted Lot Model | probability 0.08

**$122.49 per share**, both unfloored and floored. The capital release as owned land turns and contracted lots replace it supports cash flow through period 7. Lot fees and transition write-offs push period-4 margin to 13.12%. Production and overhead savings then recover part of the lost margin. Period-10 revenue growth is 2.62% and operating margin is 13.94%.

| Period | Homes | ASP $k | Northeast | Southeast | Florida | Midwest | Texas | West | Other HB | Financial Services | Revenue | Growth |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26,706 | 547.3 | 897.1 | 2,687.5 | 4,137.5 | 2,496.5 | 1,372.7 | 3,025.0 | 146.2 | 341.7 | 15,104.1 | — |
| 2 | 26,379 | 551.2 | 887.1 | 2,687.3 | 4,124.7 | 2,483.8 | 1,376.7 | 2,979.1 | 145.4 | 339.0 | 15,023.1 | −0.54% |
| 3 | 26,584 | 557.2 | 898.7 | 2,752.2 | 4,211.7 | 2,531.2 | 1,414.2 | 3,005.8 | 148.1 | 345.4 | 15,307.3 | 1.89% |
| 4 | 27,183 | 564.0 | 925.3 | 2,861.3 | 4,367.2 | 2,620.0 | 1,474.1 | 3,083.8 | 153.3 | 357.5 | 15,842.5 | 3.50% |
| 5 | 28,005 | 572.1 | 962.5 | 3,001.8 | 4,571.0 | 2,738.0 | 1,550.1 | 3,197.7 | 160.2 | 373.6 | 16,554.8 | 4.50% |
| 6 | 28,842 | 580.9 | 1,002.7 | 3,149.1 | 4,786.2 | 2,863.3 | 1,629.2 | 3,322.9 | 167.5 | 390.6 | 17,311.6 | 4.57% |
| 7 | 29,547 | 590.5 | 1,041.2 | 3,287.5 | 4,989.3 | 2,981.8 | 1,703.3 | 3,443.6 | 174.5 | 406.8 | 18,028.0 | 4.14% |
| 8 | 30,108 | 600.3 | 1,076.4 | 3,411.8 | 5,172.6 | 3,089.2 | 1,769.5 | 3,555.4 | 180.7 | 421.5 | 18,677.1 | 3.60% |
| 9 | 30,517 | 609.8 | 1,107.0 | 3,516.3 | 5,327.8 | 3,180.7 | 1,824.8 | 3,653.5 | 186.1 | 433.9 | 19,230.1 | 2.96% |
| 10 | 30,822 | 619.6 | 1,136.0 | 3,608.3 | 5,467.2 | 3,263.9 | 1,872.5 | 3,749.0 | 191.0 | 445.3 | 19,733.2 | 2.62% |

| P | Home gross | SG&A | SBC in SG&A | Option loss | FS cost | EBIT | Margin | Interest | Tax | Net income to common | D&A | Capex | ΔWC | ΔJV | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,595.5 | 1,544.5 | 52.9 | 46.5 | 218.3 | 2,146.2 | 14.21% | 103.4 | 500.5 | 1,542.3 | 107.2 | 108.7 | −957.9 | −13.2 | −123.0 | 2,388.9 | 2,184.8 |
| 2 | 3,503.8 | 1,541.1 | 52.6 | 58.2 | 217.0 | 2,044.4 | 13.61% | 96.3 | 477.3 | 1,470.8 | 106.7 | 108.2 | −566.1 | −0.7 | −71.7 | 1,964.4 | 1,643.2 |
| 3 | 3,510.9 | 1,540.6 | 53.6 | 74.1 | 221.1 | 2,038.6 | 13.32% | 92.1 | 476.9 | 1,469.6 | 107.2 | 108.7 | −410.3 | −4.9 | −52.5 | 1,830.8 | 1,400.6 |
| 4 | 3,572.3 | 1,563.8 | 55.4 | 76.7 | 228.8 | 2,079.0 | 13.12% | 89.1 | 487.5 | 1,502.3 | 109.3 | 109.3 | −373.8 | −3.3 | −47.8 | 1,831.6 | 1,281.5 |
| 5 | 3,716.9 | 1,602.1 | 57.9 | 72.1 | 239.1 | 2,196.2 | 13.27% | 86.3 | 516.9 | 1,593.0 | 112.6 | 112.6 | −466.0 | −2.5 | −59.4 | 2,002.0 | 1,281.1 |
| 6 | 3,903.6 | 1,641.8 | 60.6 | 67.0 | 250.0 | 2,355.1 | 13.60% | 82.9 | 556.7 | 1,715.5 | 117.7 | 116.0 | −204.9 | −2.9 | −26.6 | 1,898.4 | 1,111.0 |
| 7 | 4,082.5 | 1,692.3 | 63.1 | 64.6 | 260.4 | 2,492.5 | 13.83% | 81.3 | 590.7 | 1,820.4 | 120.8 | 120.8 | −115.5 | 4.9 | −14.0 | 1,917.0 | 1,026.0 |
| 8 | 4,247.6 | 1,753.3 | 65.4 | 63.3 | 269.7 | 2,603.9 | 13.94% | 80.5 | 618.2 | 1,905.2 | 123.3 | 123.3 | 37.5 | 4.4 | 5.3 | 1,868.5 | 914.7 |
| 9 | 4,373.4 | 1,805.2 | 67.3 | 65.1 | 277.7 | 2,681.0 | 13.94% | 80.8 | 637.1 | 1,963.2 | 125.0 | 126.9 | 130.0 | 3.7 | 17.2 | 1,844.7 | 825.9 |
| 10 | 4,487.8 | 1,852.4 | 69.1 | 66.8 | 285.0 | 2,751.2 | 13.94% | 81.8 | 654.0 | 2,015.4 | 128.3 | 130.2 | 282.7 | 3.4 | 36.5 | 1,763.8 | 722.2 |

| P | Operating cash | Restricted cash | Net inventory | Net mortgage | Other net operating | DTA | Operating WC | Productive assets | JVs | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 483.3 | 36.5 | 13,154.6 | 59.8 | −979.3 | 41.3 | 12,796.3 | 239.9 | 131.5 | 13,167.8 | 1,660.5 | 11,507.3 |
| 2 | 480.7 | 36.3 | 12,576.0 | 59.4 | −959.6 | 37.3 | 12,230.2 | 241.4 | 130.8 | 12,602.4 | 1,588.8 | 11,013.7 |
| 3 | 489.8 | 37.0 | 12,147.2 | 60.6 | −948.1 | 33.3 | 11,819.9 | 242.9 | 125.9 | 12,188.7 | 1,536.3 | 10,652.4 |
| 4 | 507.0 | 38.3 | 11,728.7 | 62.7 | −919.9 | 29.3 | 11,446.1 | 242.9 | 122.7 | 11,811.6 | 1,488.4 | 10,323.2 |
| 5 | 529.8 | 40.1 | 11,214.7 | 65.5 | −897.2 | 27.3 | 10,980.1 | 242.9 | 120.2 | 11,343.2 | 1,429.0 | 9,914.1 |
| 6 | 554.0 | 41.9 | 10,973.5 | 68.5 | −887.9 | 25.3 | 10,775.2 | 241.2 | 117.3 | 11,133.7 | 1,402.4 | 9,731.2 |
| 7 | 576.9 | 43.6 | 10,817.0 | 71.3 | −872.3 | 23.3 | 10,659.8 | 241.2 | 122.1 | 11,023.1 | 1,388.4 | 9,634.6 |
| 8 | 597.7 | 45.2 | 10,844.9 | 73.9 | −885.7 | 21.3 | 10,697.3 | 241.2 | 126.5 | 11,065.0 | 1,393.7 | 9,671.3 |
| 9 | 615.4 | 46.5 | 10,979.9 | 76.1 | −911.9 | 21.3 | 10,827.3 | 243.1 | 130.3 | 11,200.7 | 1,410.9 | 9,789.7 |
| 10 | 631.5 | 47.7 | 11,267.2 | 78.1 | −935.7 | 21.3 | 11,110.0 | 245.1 | 133.7 | 11,488.7 | 1,447.5 | 10,041.3 |

### Terminal cash flow and equity bridge

PHM’s derived normalized historical ROIC was **23.87% in FY2023, 23.42% in FY2024, 17.79% in FY2025 and 13.36% in the TTM to September 2026**, against `r` of **9.34%**. The numerator is normalized operating income after tax, including ordinary JV income and recurring land-option expense, and excluding insurance reserve releases and corporate interest. The denominator is average operating invested capital, with the same $500 million operating cash convention at each historical balance date. These are returns on the existing business. `R` below is the assumed return on new terminal capital. [PulteGroup, FY2023 Form 10-K, balance sheets and Note 5](https://www.sec.gov/Archives/edgar/data/822416/000082241624000010/phm-20231231.htm), [PulteGroup, FY2024 Form 10-K, balance sheets and Note 5](https://www.sec.gov/Archives/edgar/data/822416/000082241625000007/phm-20241231.htm), [PulteGroup, FY2025 Form 10-K, balance sheets and Notes 1–3, 5 and 11](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, September 2025 Form 10-Q, balance sheet and Note 4](https://www.sec.gov/Archives/edgar/data/822416/000082241625000061/phm-20250930.htm), [PulteGroup, September 2026 Form 10-Q, balance sheet and Notes 1, 2, 4 and 8](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

| ID | `r` | `g` | `R` | NOPAT reinvested `g/R` | P11 EBIT | P11 interest | P11 NOPAT | P11 net income | P11 net investment | P11 net borrowing | P11 owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 9.34% | 2.50% | 12.00% | 20.83% | 4,179.54 | 141.47 | 3,155.56 | 3,048.74 | 657.41 | 83.40 | 2,474.74 |
| B | 9.34% | 2.25% | 9.34% | 24.09% | 2,974.94 | 120.09 | 2,246.08 | 2,155.41 | 541.08 | 68.64 | 1,682.98 |
| C | 9.34% | 2.50% | 9.34% | 26.77% | 2,819.98 | 83.95 | 2,129.08 | 2,065.70 | 569.88 | 72.30 | 1,568.11 |

P11 operating income grows with sales at the period-10 margin, and interest is charged on period-10 closing debt. Extending period-10 operating ratios mechanically would imply P11 net investment of **$479.62 million in A, $364.96 million in B and $282.58 million in C**. The required `g/R × NOPAT` governs the terminal cash flow and replaces those amounts. This requires additional reinvestment in all three cases, particularly after C’s capital release.

| ID | PV of P1–10 owner CF | Terminal value at P10 | PV of terminal value | Excess assets | Unfloored equity | Unfloored $/share | Floored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 12,780.95 | 36,180.39 | 14,814.35 | 918.619 | 28,513.91 | 153.8866 | 153.8866 |
| B | 10,327.00 | 23,737.38 | 9,719.46 | 918.619 | 20,965.08 | 113.1463 | 113.1463 |
| C | 12,390.98 | 22,925.61 | 9,387.07 | 918.619 | 22,696.67 | 122.4915 | 122.4915 |

### D | Credit Restructuring | probability 0.02

**$0.00 per share floored.** The unfloored shortfall is **$194.978 million**, or **−$1.0523 per share**, on a distressed application of the September balance sheet. The estimate describes the estate after a funding failure and cash depletion. A loss-making year on its own is consistent with the going-concern outcomes. At zero common recovery, the timing of distribution and the discount rate leave the equity value at zero.

| Recovery schedule | Basis | $m |
|---|---|---:|
| Cash remaining and restricted cash | $250.000 estimated residual cash plus $38.125 restricted cash applied to claims | 288.125 |
| House and land inventory | 30% of $14,090.509 carrying value | 4,227.153 |
| Mortgage loans after warehouse claim | 93% of $433.947 less $383.245 | 20.326 |
| JVs | 20% of $141.741 | 28.348 |
| Other assets | 15% of $2,303.038 | 345.456 |
| **Proceeds available to the estate** | | **4,909.407** |
| Operating creditor claims | Accounts payable $747.157, customer deposits $515.886 and accrued claims $1,415.950 after the October dividend | 2,678.993 |
| Secured land notes and senior unsecured principal | $25.392 and $1,800.000 | 1,825.392 |
| Proceedings, completion and disposition costs | Judgment | 600.000 |
| **Total claims and costs** | | **5,104.385** |
| **Unfloored common recovery** | | **−194.978** |

The recovery rates are judgments, with zero realization on goodwill, separately stated intangibles and deferred tax assets. The estate assumes no cash claim on deferred tax liabilities following realization losses. All else equal, the inventory recovery required for common equity to receive anything is **31.38%**, so the zero recovery depends on substantial land and inventory losses. PHM’s own housing-bust record establishes that land charges can be substantial. WCI illustrates creditor priority in a builder restructuring. Neither filing supplies a directly comparable asset recovery rate. [PulteGroup, Q3 2026 Form 10-Q, balance sheet and Notes 2 and 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, FY2010 Form 10-K, Item 7, land-related charges and results](https://www.sec.gov/Archives/edgar/data/822416/000119312511029989/d10k.htm), [WCI Communities, FY2008 Form 10-K, “Effect of Filing on Creditors and Shareowners”](https://www.sec.gov/Archives/edgar/data/1137778/000119312509105475/d10k.htm)

## Material assumptions and evidence

### Shared inputs for A–C

| Input | Value and basis |
|---|---|
| Q4 2026 closings, selling price and period split | **7,250 homes at $555k**, the midpoints of guidance. Regional Q4 closing weights blend the 9M 2026 mix and the FY2025 Q4 mix equally. Q3 regional sales per closing are scaled together to the guided Q4 price. **60%** of Q4 is allocated to October–November and **40%** to December. January–November is **89%** of fiscal 2027 volume, reflecting a relatively large December. Monthly results are unavailable, so these splits are judgments. The small unallocated home-sale amount is absorbed by the Other Homebuilding forecast. [PulteGroup, FY2025 Form 10-K, Item 7, segment operating data](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, Q3 2026 Form 10-Q, Item 2, segment operating tables](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, October 22 earnings call, Q4 guidance](https://www.fool.com/earnings/call-transcripts/2026/10/22/pulte-phm-q3-2026-earnings-call-transcript/) |
| Q4 costs and closing balance | **24.25%** reported home gross margin plus **75 bp** of released capitalized corporate interest gives the **25.00%** forecast anchor. Q4 SG&A is **10.3%** of home sales, aligned with Q3 and the upper end of the fiscal-year outlook after weighting the first nine months. Q4 abandoned-option costs are **30 bp** of home sales. Capex and D&A are **70 bp and 71 bp** of total revenue. The Q3 reported home gross margin was 24.8%, before the financing adjustment. [PulteGroup, Q3 2026 Form 10-Q, Note 2 and Item 2, Homebuilding operations](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, Q3 presentation, FY2026 outlook](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf#page=4), [PulteGroup, October 22 earnings call, Q4 margin guidance](https://www.fool.com/earnings/call-transcripts/2026/10/22/pulte-phm-q3-2026-earnings-call-transcript/) |
| October–November cash and estimated activity | Q4 CFO is **$1,000.000m guided fiscal-year CFO less $636.966m filed 9M CFO**. The same **60%** split estimates cash through November. The bridge estimates **one month** of buybacks using the prior Q4 cash pace, `($1,199.996m − $900.000m)/3`. It uses **$3m** of net JV funding, unchanged corporate and warehouse debt, and no separate cash disposition receipt after September. Working-capital investment is inferred from modeled net income, D&A and SBC less guided CFO, with other differences assumed immaterial for the stub. The other working-capital change uses **60% of $169.478m**, the derived prior Q4 other-asset and operating-liability cash use. Inventory takes the residual. The repurchase amount, monthly spending and allocation remain estimates. [PulteGroup, Q3 earnings presentation, 2026 CFO outlook](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf#page=4), [PulteGroup, Q3 2026 Form 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, FY2025 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, September 2 dividend release, payment date](https://newsroom.pultegroupinc.com/270497-pultegroup-announces-quarterly-cash-dividend-of-0-26-per-share/) |
| Liability and asset classification | Corporate senior notes are financing. The **$25.392m** land-specific notes offset inventory. Warehouse debt offsets loans held for sale. Customer deposits, accounts payable, warranty and insurance reserves, accrued compensation, deferred taxes and operating leases are operating. The September **$123.197m** lease liability and associated use asset are retained together in operating balances, with rent in expenses. The retirement plan is defined contribution, with contributions in operating cost. The October dividend payable is a financing distribution. Surety bonds, undrawn facilities and unexercised land purchase prices are contingent or available facilities. Qualifying option deposits and pre-acquisition assets are in other operating balances. Ordinary JVs support operations. Treasury interest and proceeds on excess assets are excluded from forecast earnings. [PulteGroup, Q3 2026 Form 10-Q, balance sheet, Notes 2, 4 and 8 and “Contractual obligations”](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, FY2025 Form 10-K, Note 1, “Employee benefits”](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) |
| Minimum cash and operating balance mechanics | **$500m** opening minimum operating liquidity, a judgment against the latest unrestricted balance and the size of quarterly working-capital movements. Forward operating cash is **3.2% of total sales**, restricted cash **0.25% of home sales**, and loans net of mortgage warehouse funding **0.8% of annual originations principal**. The latter lies between the ratios implied by the September loan/warehouse gap and the FY2025 gap. Opening productive assets use **$238.6m** of FY2025 net PP&E as an estimate within the September other-assets balance. Capex less D&A rolls the productive asset pool, which includes recurring amortizable assets. Other net operating balances aggregate remaining assets and liabilities. [PulteGroup, Q3 2026 Form 10-Q, balance sheet, Note 4 and Item 2, Financial Services](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, FY2025 Form 10-K, balance sheet, Note 1 and Financial Services results](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) |
| Financing and owner cash | **5.80%** blended interest on opening corporate debt, close to the outstanding notes’ **5.7625%** principal-weighted coupon. Existing borrowings are refinanced, with net borrowing equal to **`L × (capex − D&A + ΔWC + ΔJV)`**. Negative amounts repay debt. The policy produces modest draws relative to September’s roughly **$1.4bn** undrawn revolver availability. Refinancing rates and early repayment costs remain uncertain. Owners receive or contribute balancing cash at `r` and the diluted share count stays fixed. Warehouse interest stays in Financial Services costs. [PulteGroup, Q3 2026 Form 10-Q, Note 4, instrument terms and capacity](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm) |
| Taxes and available attributes | **24.5%** normalized book tax. The federal statutory rate is **21%**, FY2025 state and local expense net of federal tax contributed **3.5 points**, and the filed FY2023–25 effective rates were **24.6%, 23.0%, 23.8%**. Corresponding filed cash taxes were **$784.453m, $739.680m, $698.756m**. 9M 2026 cash taxes were **$410.565m** on **$1,697.041m** of pretax income. The CFO’s Q4 rate guidance was about **24.5%**. The DTA roll assumes state NOL cash savings of **$4m each in P1–4, $2m each in P5–8 and zero thereafter**, subject to state-level utilization. The filing reports gross state NOL DTAs of **$27.5m** expiring in 2026–30 and **$40.0m** thereafter. The remaining DTA carries no additional assumed cash realization. Section 45L expired for qualifying homes acquired after June 30, 2026. [PulteGroup, FY2025 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, Q3 2026 Form 10-Q, earnings and cash-flow statements](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, October 22 earnings call, CFO tax remarks](https://www.fool.com/earnings/call-transcripts/2026/10/22/pulte-phm-q3-2026-earnings-call-transcript/), [IRS, Form 8908 instructions, “Termination date”](https://www.irs.gov/instructions/i8908) |
| Reinvestment and normalized expenses | Other Homebuilding revenue is **1% of home sales** at a **10% gross margin**. The operating JV book earns **2.5%** on its opening balance and its net change is other reinvestment. SBC is **35 bp of total sales** and remains inside SG&A. Technology and normal overhead are carried in SG&A and capex. The model assigns no separately identifiable R&D or acquisition program. Ordinary construction-defect costs stay in expenses and reserve balances. Each period’s land-option allowance covers recurring abandoned-deal costs outside home gross profit. [PulteGroup, FY2025 Form 10-K, statements of operations and cash flows and Notes 1–3 and 11](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, Q3 2026 Form 10-Q, Notes 1, 2 and 8](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm) |

### Revenue and margin inputs by outcome

Percentage vectors run in the order shown. Geographic vectors use **Northeast, Southeast, Florida, Midwest, Texas, West**. From period 2, regional closing and price growth equal the case-wide growth rate plus the geographic adjustment multiplied by the common taper **1.00, 1.00, 0.90, 0.80, 0.65, 0.50, 0.35, 0.20, 0.00**.

| ID | FY2027 change versus estimated FY2026, by geography | P2–10 base annual growth | Regional adjustments, bp |
|---|---|---|---|
| A | Closings **0, 2.5, 5.0, 2.0, −1.5, −4.0%**. ASP **1.2, 0.8, 1.8, 1.0, −1.5, −1.2%**. | Closings **2.7, 3.5, 3.2, 2.7, 2.3, 1.8, 1.5, 1.2, 1.0%**. ASP **1.8, 2.0, 2.1, 2.1, 2.0, 1.9, 1.8, 1.7, 1.6%**. | Closings **0, 60, 120, 20, −50, −60**. ASP **0, 10, 40, 0, −20, −20**. |
| B | Closings **−3.0, −1.0, 1.5, 0.5, −4.0, −5.5%**. ASP **−0.5, −0.8, 0, 0, −2.0, −2.0%**. | Closings **0.5, 1.2, 1.8, 1.7, 1.4, 1.0, 0.8, 0.7, 0.6%**. ASP **1.0, 1.3, 1.5, 1.7, 1.7, 1.7, 1.7, 1.7, 1.6%**. | Closings **0, 20, 30, 30, −30, −40**. ASP **0, 0, 10, 10, −10, −10**. |
| C | Closings **−4.0, −1.0, 0, 0, −3.5, −5.0%**. ASP **−0.4, −0.8, 0, 0, −1.8, −1.8%**. | Closings **−1.5, 0.5, 2.0, 2.8, 2.8, 2.3, 1.8, 1.3, 1.0%**. ASP **0.8, 1.2, 1.3, 1.5, 1.6, 1.7, 1.7, 1.6, 1.6%**. | Closings **−40, 70, 40, 20, 100, −80**. ASP **0** in each region. |

The regional inputs are judgments anchored to PHM’s orders, backlog and pricing. A assigns the strongest near-term sales response to markets where the active-adult pipeline can matter. B assumes a gradual, geography-dependent recovery as starts and inventory reset. C allows an initial supply interruption before partner lot takedowns support greater volume, especially in the Southeast and Texas. The filings establish the current geography and peer model. They do not quantify the future delivery schedules in these paths. [PulteGroup, Q3 2026 Form 10-Q, Item 2, regional closings, orders and outlook](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, Explore by Del Webb announcement, operating and planned markets](https://newsroom.pultegroupinc.com/273088-explore-by-del-webb-expands-into-utah-with-new-community-near-park-city/), [Lennar, August 2026 Form 10-Q, Item 2, land-light operations and production cadence](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

Financial Services uses **financed share × affiliate capture × closings** for originations. Aggregate loan principal equals originations times **77% of blended home ASP**. Mortgage revenue is a yield on that principal. Title and insurance revenue is a percentage of home sales. The following are judgments anchored to the FY2025 and 9M 2026 capture, principal and expense disclosures. The A mix assumes more cash buyers, with stronger economics per financed transaction. [PulteGroup, FY2025 Form 10-K, Item 7, “Financial Services Operations”](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, Q3 2026 Form 10-Q, Item 2, Financial Services results](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

| Application | Financed share | Affiliate capture | Mortgage revenue / principal | Title and insurance / home sales | FS margin before JV income |
|---|---:|---:|---:|---:|---:|
| Q4 stub | 79% | 85% | 3.40% | 0.63% | 37% |
| A | 76% | 85% | 3.45% | 0.63% | 39% |
| B | 79% | 84% | 3.30% | 0.62% | 35% |
| C | 79% | 84% | 3.35% | 0.62% | 36% |

**Margin build.** The first value in each operating-cost vector applies to January–November 2027. December uses the Q4 anchors above. Later values apply to periods 2–10. The three gross drivers are changes in basis points from the **25.00%** home gross anchor, applied to net home sales. They translate incentives and product mix, construction productivity, and land costs into realized gross margin. SG&A covers selling costs, field overhead and corporate expense. The modeled saving in A follows greater absorption and build-to-order mix. B benefits from normalizing production but continues to compete on incentives. C’s contracted-lot fees and transition write-offs arrive before fuller construction efficiency. PHM’s own filed margin deterioration from 28.9% in FY2024 to 26.3% in FY2025 and 24.7% in 9M 2026 grounds the starting range. The comparable builders corroborate the mechanisms, particularly Lennar’s actual option maintenance fees and NVR’s deposit impairments. [PulteGroup, FY2025 Form 10-K, Item 7, Homebuilding margins and SG&A](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, Q3 2026 Form 10-Q, Item 2, Homebuilding margins and SG&A](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [Lennar, August 2026 Form 10-Q, land option contracts and Item 2](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [NVR, September 2026 Form 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/906163/000090616326000104/nvr-20260930.htm)

| ID | Net price, incentives and mix, bp | Build cost efficiency, bp | Land and lot cost, bp | SG&A, bp of home sales | Outside-gross option losses, bp of home sales |
|---|---|---|---|---|---|
| A | 20, 80, 150, 200, 210, 200, 180, 170, 160, 150 | 20, 40, 70, 80, 90, 90, 80, 80, 80, 80 | −10, 10, 0, 0, −20, −30, −20, −20, −20, −20 | 1,050, 1,030, 1,000, 980, 960, 955, 955, 955, 960, 965 | 28, 27, 26, 25, 25, 25, 25, 25, 25, 25 |
| B | −60, −80, −50, −20, 0, 10, 10, 10, 0, 0 | 20, 20, 30, 40, 40, 40, 40, 40, 40, 40 | −20, −20, −30, −20, −20, −20, −10, −20, −20, −20 | 1,070, 1,080, 1,060, 1,040, 1,020, 1,010, 1,010, 1,020, 1,020, 1,020 | 32, 35, 35, 33, 31, 30, 30, 30, 30, 30 |
| C | −40 in each period | 20, 20, 40, 50, 50, 60, 70, 80, 80, 80 | −25, −70, −130, −180, −190, −190, −190, −190, −190, −190 | 1,060, 1,060, 1,040, 1,020, 1,000, 980, 970, 970, 970, 970 | 32, 40, 50, 50, 45, 40, 37, 35, 35, 35 |

### Investment paths and terminal assumptions

The first-year working-capital release in A–C is a material judgment. It assumes PHM converts some of September’s elevated inventory into closings and disciplines replacement starts and land purchases. The September filing shows fewer completed speculative homes, but higher development inventory. The release therefore depends on conversion and replacement discipline. C additionally assumes that signed contracts transfer a material part of direct land funding over multiple years. Lennar’s disclosed third-party model and NVR’s finished-lot contracts support feasibility. PHM’s current owned development and falling optioned share show how much execution C requires. The exact capital savings and fee split are unobservable until contracts are signed. [PulteGroup, Q3 2026 Form 10-Q, Note 2 and Item 2, “Homes in production” and “Controlled lots”](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [Lennar, August 2026 Form 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [NVR, September 2026 Form 10-Q, Note 2 and “Lot Purchase Agreements”](https://www.sec.gov/Archives/edgar/data/906163/000090616326000104/nvr-20260930.htm)

| ID | Capex, bp of revenue, P1–10 | D&A, bp of revenue, P1–10 | Net inventory, % of home sales, P1–10 | Other net operating balance, % of home sales, P1–10 | JV book, % of home sales, P1–10 |
|---|---|---|---|---|---|
| A | 73, 73, 74, 75, 76, 75, 74, 73, 72, 72 | 71, 71, 71, 72, 72, 72, 71, 71, 70, 70 | 89, 87.5, 86.5, 85.5, 85, 85, 85.5, 86, 86.5, 87 | −6.7, −6.7, −6.8, −6.8, −6.9, −6.9, −6.9, −6.9, −6.9, −6.9 | 0.90 throughout |
| B | 70, 68, 68, 69, 70, 69, 69, 68, 68, 68 | 71, 70, 69, 69, 68, 68, 68, 67, 67, 67 | 91, 92, 91, 89.5, 88.5, 88, 88, 88.5, 88.5, 88.5 | −6.7, −6.6, −6.6, −6.7, −6.7, −6.7, −6.7, −6.7, −6.7, −6.7 | 0.90 throughout |
| C | 72, 72, 71, 69, 68, 67, 67, 66, 66, 66 | 71, 71, 70, 69, 68, 68, 67, 66, 65, 65 | 90, 86.5, 82, 76.5, 70, 65.5, 62, 60, 59, 59 | −6.7, −6.6, −6.4, −6.0, −5.6, −5.3, −5.0, −4.9, −4.9, −4.9 | 0.90, 0.90, 0.85, 0.80, 0.75, 0.70, 0.70, 0.70, 0.70, 0.70 |

The capex and D&A ranges follow PHM’s own recurring spending. The TTM had **$109.536m of capex and $113.584m of D&A** on **$15,976.123m of consolidated revenue**, derived from the research filings. Most land and construction funding runs through working capital. C carries more deposit exposure relative to operating liabilities as land contracts replace owned development. Its steady-state capex still covers the modeled depreciation of productive assets. [PulteGroup, FY2025 Form 10-K, cash-flow statement and Notes 1–3](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, Q3 2026 Form 10-Q, cash-flow statement and Note 2](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [Lennar, August 2026 Form 10-Q, deposits and pre-acquisition costs](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

Terminal growth assumes modest real expansion above the Fed’s **2%** longer-run inflation objective, with less real growth in B. The active-adult segment accounted for **22% of FY2025 closings**, large enough for the A moat to affect the consolidated return on new capital. A’s **12%** is below both PHM’s latest normalized historical ROIC and Damodaran’s **14.91%** January 2026 U.S. homebuilding ROC benchmark. The benchmark measures existing capital, which supports a reasonableness check on the marginal-return judgment. PHM’s durable mortgage and title access is valuable in all three paths, but Financial Services at about 2% of revenue lacks the scale to justify a consolidated terminal return spread on its own. [Federal Reserve, “Statement on Longer-Run Goals and Monetary Policy Strategy,” inflation objective](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf), [PulteGroup, FY2025 Form 10-K, Item 1, buyer groups and Financial Services](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [Damodaran, U.S. Margins and ROC, January 2026, Homebuilding row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 17.65% | 27.10% home gross margin before corporate interest, 9.65% home-sale SG&A and recurring land-option costs. Large active-adult sites earn a net price or absorption premium after amenities. | Repeatable Del Webb site and community advantage. Structural mortgage and title access also persists. | **12.00%** | PHM TTM normalized ROIC 13.36% and [Damodaran January 2026 U.S. Homebuilding ROC, 14.91%](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html). |
| B | 15.13% | 25.20% home gross margin before corporate interest and 10.20% home-sale SG&A. Production efficiencies help offset competitive concessions and replacement land costs. | Mortgage and title access persists. The portfolio earns competitive homebuilding returns. | **9.34%** | — |
| C | 13.94% | 23.50% home gross margin before corporate interest and 9.70% home-sale SG&A. External lot economics limit gross profit, with repeatable production partly offsetting fees. | Mortgage and title access persists. Lot rights are time-boxed. | **9.34%** | — |

## Sensitivities

Values are dollars per diluted common share. In the rate reruns, `R` follows `r` for B and C and stays at 12% for A. The no-new-borrowing rerun fixes opening corporate debt with zero net new borrowing or discretionary repayment and allows refinancing. The ratio rerun holds period-5 EBIT margin, capex, D&A and ongoing working-capital ratios from period 6 onward. The finite state-tax runoff and case-specific JV and revenue paths continue, and terminal reinvestment still follows `g/R`.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 179.86 | 134.57 | 150.40 | 159.28 |
| B | 127.90 | 101.45 | 110.72 | 112.80 |
| C | 137.31 | 110.70 | 120.84 | 113.53 |
| D | 0.00 | 0.00 | 0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Del Webb Premium | 0.35 | $153.89 |
| B | Competitive Builder | 0.55 | $113.15 |
| C | Contracted Lot Model | 0.08 | $122.49 |
| D | Credit Restructuring | 0.02 | $0.00 |
| | **Probability-weighted model value** | **1.00** | **$125.89** |