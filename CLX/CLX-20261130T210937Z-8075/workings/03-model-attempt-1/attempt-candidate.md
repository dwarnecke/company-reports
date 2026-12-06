**Constants** — Valuation date November 30, 2026. `r = 0.0493 + 0.0441 = 0.0934` exactly. The inputs are Treasury’s November 30 nominal 10-year par yield and Damodaran’s November 1 implied U.S. equity risk premium, trailing 12 months with adjusted payout. Diluted shares are **122.242077 million**, the research-stage proxy. Excess assets are **$0**. `L = 5,236 / 5,504.434245 = 0.9512330908042303264901659299` at September 30. Schedules are in USD millions except per-share amounts, percentages and multiples. Sources were retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 YR column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Clorox, September 2026 Form 10-Q, balance sheet, cover and Note 7](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

## 1. Outcome schedules and values

Period 1 ends November 30, 2027. The following periods end each November 30 through 2036. Cash flows are discounted at period end. Forecast values are judgments or arithmetic on those judgments. The schedules round for display. The decimal calculations, assumption inputs and annual balance checks are in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CLX/CLX-20261130T210937Z-8075/workings/03-model-dcf.ps1). The verified run also printed a [calculation transcript](C:/Users/Dylan/projects/company-reports/CLX/CLX-20261130T210937Z-8075/workings/03-model-output.txt).

### Period 1 bridge for all going concerns

The figures are each quarter’s **contribution** to period 1. December 2026 contributes one-third of FY2027 Q2. October and November 2027 contribute two-thirds of FY2028 Q2. Quarterly shipments and costs within those partial quarters are prorated by month. The October–November 2026 cash and financing bridge is already in the opening balance and carries no period-1 cash flow.

| Fiscal block | A sales | A EBIT | B sales | B EBIT | C sales | C EBIT |
|---|---:|---:|---:|---:|---:|---:|
| December 2026 | 620.6 | 89.1 | 620.6 | 89.1 | 620.6 | 89.1 |
| FY2027 Q3 | 1,901.6 | 297.6 | 1,890.6 | 290.2 | 1,839.7 | 249.3 |
| FY2027 Q4 | 1,995.2 | 332.2 | 1,978.2 | 319.5 | 1,908.1 | 258.5 |
| FY2028 Q1 | 1,946.7 | 304.7 | 1,933.7 | 291.0 | 1,870.9 | 230.1 |
| October–November 2027 | 1,281.6 | 198.0 | 1,273.1 | 189.1 | 1,232.0 | 149.1 |
| **Period 1** | **7,745.7** | **1,221.5** | **7,696.2** | **1,178.8** | **7,471.2** | **976.1** |

The latest filed quarter had $1,905 million of sales and 40.4% reported gross margin. Its year-over-year growth included the GOJO acquisition and the ERP comparison. The November FY2027 outlook was 13%–14% sales growth, about 41.5% reported gross margin and adjusted EPS of $5.70–$6.00, with management expecting the lower end. The model’s **separate** FY2027 checks are A **14.04% / 41.89% / $6.02**, B **13.63% / 41.76% / $5.89**, and C **11.82% / 41.05% / $5.25** for sales growth, normalized gross margin and approximate adjusted EPS. The EPS check uses $208 million of interest, 23% tax and $15 million of noncontrolling earnings. Normalizing the inventory step-up raises the management gross-margin comparator to about 41.7%. A assumes stronger institutional and retail execution than the November outlook implies. B is in the range and above the low-end tilt. C assumes retail losses and concessions severe enough to miss the outlook. [Clorox, November 2, 2026 earnings release, Q1 results, ERP discussion, FY2027 Outlook and adjusted EPS reconciliation](https://www.sec.gov/Archives/edgar/data/21076/000002107626000044/ex991-pressreleasedatednov.htm)

**Schedule conventions.** GOJO is included in Health and Wellness and is shown separately to expose its trajectory. NI is normalized net income to common after modeled cash taxes. Owner cash flow adds D&A, subtracts capex, working-capital investment and other reinvestment, and includes net borrowing. Negative WC is a release. Negative debt flow is repayment. Balance sheet equity includes $160 million of noncontrolling interests held constant, and the income and cash flows available to common exclude their earnings.

### A — Institutional Platform

**$102.69 per share**, unfloored and floored. Institutional placements drive GOJO growth through period 5, followed by slower wins as the base expands and competitors rebid. Group growth is 3.25% in period 2, 3.31% in period 5 and 2.80% in period 10. Gross margin and selling efficiency improve through period 5 as volume fills capacity and the professional organization shares sales and distribution costs. Subsequent competitive bids and servicing costs bring EBIT margin from 18.10% in period 5 to 17.50% in period 10. The path assumes retention across hardware refreshes, a stronger result than the launch alone establishes. [Clorox, September 28 ProCare launch and November 17 product announcement](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Purell-ProCare-Unveils-Healthcare-Surface-Innovations-and-Next-Generation-of-Dispensing-at-ISSA-2026/default.aspx), [NHS Supply Chain, hand-hygiene conversion experience](https://www.supplychain.nhs.uk/news-article/navigating-a-major-hand-hygiene-supply-disruption/)

| P | Health & Wellness | GOJO subset | Household | Lifestyle | International | Sales |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,559.0 | 899.4 | 1,830.9 | 1,184.1 | 1,171.6 | 7,745.7 |
| 2 | 3,710.4 | 967.7 | 1,862.2 | 1,216.3 | 1,208.2 | 7,997.1 |
| 3 | 3,866.4 | 1,038.0 | 1,896.4 | 1,248.9 | 1,247.2 | 8,259.0 |
| 4 | 4,026.6 | 1,109.9 | 1,933.9 | 1,282.0 | 1,288.7 | 8,531.2 |
| 5 | 4,190.8 | 1,183.0 | 1,974.7 | 1,315.6 | 1,332.9 | 8,814.0 |
| 6 | 4,354.0 | 1,254.6 | 2,016.4 | 1,349.7 | 1,377.8 | 9,097.8 |
| 7 | 4,515.1 | 1,323.9 | 2,058.9 | 1,384.5 | 1,423.3 | 9,381.8 |
| 8 | 4,673.1 | 1,390.1 | 2,102.3 | 1,419.9 | 1,469.5 | 9,664.9 |
| 9 | 4,827.1 | 1,452.2 | 2,146.7 | 1,455.9 | 1,516.3 | 9,946.0 |
| 10 | 4,976.0 | 1,509.3 | 2,191.9 | 1,492.5 | 1,563.7 | 10,224.1 |

| P | Gross profit | S&A | Ads | R&D | EBIT | EBIT % | Interest | Cash tax | NCI earnings | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,284.9 | 1,166.8 | 776.6 | 120.1 | 1,221.5 | 15.77 | 215.8 | 218.3 | 15.0 | 772.5 |
| 2 | 3,414.8 | 1,199.6 | 799.7 | 124.0 | 1,291.5 | 16.15 | 224.9 | 232.9 | 15.5 | 818.2 |
| 3 | 3,567.9 | 1,222.3 | 828.6 | 129.4 | 1,387.5 | 16.80 | 226.8 | 255.5 | 16.0 | 889.3 |
| 4 | 3,728.1 | 1,245.6 | 858.8 | 135.1 | 1,488.7 | 17.45 | 222.1 | 281.9 | 16.5 | 968.2 |
| 5 | 3,895.8 | 1,269.2 | 890.2 | 141.0 | 1,595.3 | 18.10 | 225.6 | 307.6 | 17.1 | 1,045.0 |
| 6 | 4,012.1 | 1,311.9 | 918.9 | 145.6 | 1,635.8 | 17.98 | 234.5 | 316.2 | 17.6 | 1,067.4 |
| 7 | 4,128.0 | 1,354.7 | 947.6 | 150.1 | 1,675.6 | 17.86 | 242.1 | 323.5 | 18.2 | 1,091.8 |
| 8 | 4,242.9 | 1,397.5 | 976.2 | 154.6 | 1,714.5 | 17.74 | 251.3 | 332.4 | 18.8 | 1,112.0 |
| 9 | 4,356.3 | 1,440.2 | 1,004.5 | 159.1 | 1,752.5 | 17.62 | 259.7 | 339.5 | 19.4 | 1,133.8 |
| 10 | 4,467.9 | 1,482.5 | 1,032.6 | 163.6 | 1,789.2 | 17.50 | 269.9 | 345.9 | 20.0 | 1,153.5 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 283.2 | 259.5 | 24.7 | 15.0 | −150.7 | 605.7 | 554.0 |
| 2 | 283.8 | 279.9 | 25.6 | 8.0 | −182.8 | 605.7 | 506.7 |
| 3 | 283.1 | 291.8 | 21.5 | 0.0 | −253.4 | 605.7 | 463.4 |
| 4 | 292.8 | 304.3 | 22.5 | 0.0 | −24.2 | 910.0 | 636.7 |
| 5 | 301.2 | 317.3 | 23.6 | 0.0 | 37.8 | 1,043.1 | 667.5 |
| 6 | 306.7 | 352.4 | 14.7 | 0.0 | 57.5 | 1,064.5 | 623.0 |
| 7 | 313.7 | 389.0 | 14.6 | 0.0 | 85.5 | 1,087.4 | 582.0 |
| 8 | 321.4 | 427.1 | 14.4 | 0.0 | 114.3 | 1,106.1 | 541.5 |
| 9 | 328.9 | 466.7 | 14.2 | 0.0 | 144.6 | 1,126.4 | 504.3 |
| 10 | 336.4 | 507.7 | 13.9 | 0.0 | 176.1 | 1,144.4 | 468.6 |

| P | Operating cash | Net trade WC | PP&E incl. finance ROU | Finite intangibles | Tax asset | Added deferred tax liability | Assets | Liabilities | Debt within liabilities | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 180.0 | 240.1 | 1,585.5 | 560.8 | 21.0 | 18.1 | 7,860.8 | 7,507.8 | 5,112.3 | 353.0 |
| 2 | 185.8 | 259.9 | 1,625.5 | 516.8 | 16.0 | 36.2 | 7,912.4 | 7,378.0 | 4,929.5 | 534.4 |
| 3 | 191.9 | 275.3 | 1,668.2 | 482.8 | 11.0 | 54.3 | 7,975.8 | 7,181.0 | 4,676.1 | 794.8 |
| 4 | 198.3 | 291.5 | 1,713.7 | 448.8 | 7.0 | 72.4 | 8,045.3 | 7,214.4 | 4,652.0 | 830.9 |
| 5 | 204.8 | 308.5 | 1,762.2 | 416.5 | 4.0 | 90.5 | 8,122.5 | 7,310.8 | 4,689.7 | 811.7 |
| 6 | 211.4 | 316.6 | 1,837.0 | 387.3 | 2.0 | 108.6 | 8,240.1 | 7,445.5 | 4,747.2 | 794.6 |
| 7 | 218.0 | 324.6 | 1,939.9 | 359.8 | 0.0 | 127.1 | 8,387.3 | 7,608.9 | 4,832.7 | 778.4 |
| 8 | 224.6 | 332.5 | 2,072.2 | 333.2 | 0.0 | 145.9 | 8,567.0 | 7,801.4 | 4,947.0 | 765.5 |
| 9 | 231.1 | 340.2 | 2,235.5 | 307.6 | 0.0 | 164.6 | 8,778.2 | 8,024.0 | 5,091.6 | 754.2 |
| 10 | 237.6 | 347.6 | 2,431.4 | 283.0 | 0.0 | 183.4 | 9,022.3 | 8,277.8 | 5,267.7 | 744.5 |

### B — Retail Recovery

**$87.07 per share**, unfloored and floored. Group growth is 2.55% in periods 2 and 5, then 2.29% in period 10 as early cleaning gains moderate. The middle case has stable retail distribution, selective net pricing and limited volume gains in Household. Productivity, steadier fulfillment and the Glad royalty change lift margins through period 5. Continued advertising and promotional competition limit period-10 EBIT margin to 16.65%. GOJO contributes recurring sales with ordinary contract economics. [Clorox, FY2026 Form 10-K Exhibit 99.1, Segment Results and Note 9](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Clorox, November 2 CEO commentary, cleaning and portfolio trends](https://www.thecloroxcompany.com/blog/chair-and-ceo-linda-rendle-on-q1-fy27-performance-and-outlook/)

| P | Health & Wellness | GOJO subset | Household | Lifestyle | International | Sales |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,524.8 | 875.5 | 1,823.2 | 1,179.3 | 1,168.8 | 7,696.2 |
| 2 | 3,634.9 | 908.1 | 1,850.6 | 1,206.6 | 1,200.6 | 7,892.7 |
| 3 | 3,746.3 | 940.8 | 1,880.3 | 1,234.1 | 1,233.6 | 8,094.3 |
| 4 | 3,858.9 | 973.4 | 1,912.4 | 1,261.8 | 1,268.0 | 8,301.1 |
| 5 | 3,972.6 | 1,005.8 | 1,946.9 | 1,289.7 | 1,303.8 | 8,513.0 |
| 6 | 4,085.5 | 1,038.0 | 1,982.5 | 1,318.0 | 1,340.0 | 8,725.9 |
| 7 | 4,197.2 | 1,070.0 | 2,019.1 | 1,346.6 | 1,376.7 | 8,939.6 |
| 8 | 4,307.6 | 1,101.7 | 2,056.8 | 1,375.5 | 1,413.8 | 9,153.7 |
| 9 | 4,416.2 | 1,133.0 | 2,095.6 | 1,404.8 | 1,451.4 | 9,368.1 |
| 10 | 4,523.0 | 1,163.8 | 2,135.6 | 1,434.5 | 1,489.4 | 9,582.3 |

| P | Gross profit | S&A | Ads | R&D | EBIT | EBIT % | Interest | Cash tax | NCI earnings | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,241.3 | 1,166.4 | 776.8 | 119.3 | 1,178.8 | 15.32 | 215.8 | 208.0 | 15.0 | 740.0 |
| 2 | 3,338.6 | 1,191.8 | 797.2 | 122.3 | 1,227.3 | 15.55 | 230.1 | 216.2 | 15.4 | 765.6 |
| 3 | 3,459.0 | 1,202.0 | 822.9 | 125.5 | 1,308.6 | 16.17 | 232.5 | 235.2 | 15.8 | 825.1 |
| 4 | 3,583.3 | 1,212.0 | 849.5 | 128.7 | 1,393.2 | 16.78 | 229.5 | 257.2 | 16.3 | 890.2 |
| 5 | 3,711.7 | 1,221.6 | 876.8 | 132.0 | 1,481.3 | 17.40 | 220.5 | 281.5 | 16.7 | 962.6 |
| 6 | 3,794.0 | 1,254.8 | 898.8 | 135.3 | 1,505.2 | 17.25 | 227.6 | 286.5 | 17.2 | 973.9 |
| 7 | 3,876.2 | 1,288.2 | 920.8 | 138.6 | 1,528.7 | 17.10 | 233.7 | 290.3 | 17.7 | 987.1 |
| 8 | 3,958.1 | 1,321.8 | 942.8 | 141.9 | 1,551.6 | 16.95 | 241.1 | 295.8 | 18.1 | 996.6 |
| 9 | 4,039.5 | 1,355.6 | 964.9 | 145.2 | 1,573.8 | 16.80 | 247.7 | 299.5 | 18.6 | 1,008.0 |
| 10 | 4,120.4 | 1,389.4 | 987.0 | 148.5 | 1,595.5 | 16.65 | 255.8 | 302.8 | 19.1 | 1,017.8 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 279.4 | 242.4 | 7.8 | 13.0 | −150.5 | 605.7 | 554.0 |
| 2 | 276.8 | 252.6 | 14.2 | 5.0 | −164.8 | 605.7 | 506.7 |
| 3 | 274.1 | 261.7 | 16.1 | 0.0 | −215.7 | 605.7 | 463.4 |
| 4 | 281.6 | 271.2 | 16.6 | 0.0 | −278.4 | 605.7 | 423.8 |
| 5 | 287.7 | 280.9 | 17.2 | 0.0 | 9.9 | 962.1 | 615.6 |
| 6 | 289.2 | 309.6 | 10.8 | 0.0 | 29.7 | 972.3 | 569.0 |
| 7 | 292.2 | 339.3 | 10.8 | 0.0 | 55.1 | 984.3 | 526.8 |
| 8 | 295.7 | 370.1 | 10.8 | 0.0 | 81.0 | 992.4 | 485.8 |
| 9 | 299.1 | 402.0 | 10.8 | 0.0 | 108.1 | 1,002.5 | 448.8 |
| 10 | 302.5 | 434.9 | 10.7 | 0.0 | 136.2 | 1,010.8 | 413.9 |

| P | Operating cash | Net trade WC | PP&E incl. finance ROU | Finite intangibles | Tax asset | Added deferred tax liability | Assets | Liabilities | Debt within liabilities | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 180.0 | 223.2 | 1,572.3 | 560.8 | 21.0 | 18.1 | 7,840.0 | 7,517.5 | 5,112.6 | 322.5 |
| 2 | 184.6 | 232.8 | 1,592.0 | 516.8 | 16.0 | 36.2 | 7,859.0 | 7,404.7 | 4,947.8 | 454.3 |
| 3 | 189.3 | 244.2 | 1,613.6 | 482.8 | 11.0 | 54.3 | 7,887.1 | 7,236.7 | 4,732.1 | 650.5 |
| 4 | 194.1 | 255.9 | 1,637.1 | 448.8 | 7.0 | 72.4 | 7,919.3 | 7,006.4 | 4,453.8 | 912.9 |
| 5 | 199.1 | 268.2 | 1,662.6 | 416.5 | 4.0 | 90.5 | 7,957.1 | 7,064.8 | 4,463.6 | 892.3 |
| 6 | 204.1 | 274.0 | 1,712.2 | 387.3 | 2.0 | 108.6 | 8,031.8 | 7,158.1 | 4,493.3 | 873.7 |
| 7 | 209.1 | 279.8 | 1,786.9 | 359.8 | 0.0 | 127.1 | 8,133.5 | 7,277.5 | 4,548.4 | 856.0 |
| 8 | 214.1 | 285.6 | 1,887.8 | 333.2 | 0.0 | 145.9 | 8,264.7 | 7,423.3 | 4,629.4 | 841.4 |
| 9 | 219.1 | 291.3 | 2,016.3 | 307.6 | 0.0 | 164.6 | 8,424.6 | 7,596.4 | 4,737.5 | 828.2 |
| 10 | 224.1 | 297.1 | 2,173.3 | 283.0 | 0.0 | 183.4 | 8,614.0 | 7,797.6 | 4,873.7 | 816.4 |

### C — Shelf Erosion

**$49.60 per share**, unfloored and floored. Group sales contract 0.77% in period 2 and grow 0.75% in period 5 and 1.66% in period 10. The improvement reflects stabilization after assortment losses, lower promotion-adjusted prices, and continued growth in International and Professional. Household volume remains weak. Gross margin drops below 40% at period 5. SKU pruning and lower overhead lift EBIT from its 12.80% trough to 13.25% in period 10. Approximate interest coverage reaches a low of 4.23×, close to the applicable 4.0× covenant threshold. Period-10 book equity is modestly negative under the modeled distribution convention. Owner cash flow stays positive, and the outcome assumes continued ordinary financing. [Walmart, Great Value redesign](https://corporate.walmart.com/news/2026/04/15/walmart-unveils-modern-redesign-of-great-value-its-flagship-private-brand), [Church & Dwight, Q3 2026 results, Consumer Domestic](https://investor.churchdwight.com/Investors/news/news-details/2026/Church--Dwight-Delivers-Strong-Third-Quarter-Results/default.aspx), [Clorox, September 2026 Form 10-Q, Credit Arrangements and Segment Results](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

| P | Health & Wellness | GOJO subset | Household | Lifestyle | International | Sales |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,429.8 | 855.9 | 1,739.6 | 1,139.6 | 1,162.3 | 7,471.2 |
| 2 | 3,425.0 | 872.2 | 1,681.9 | 1,122.3 | 1,184.4 | 7,413.6 |
| 3 | 3,431.8 | 888.0 | 1,642.4 | 1,112.4 | 1,208.6 | 7,395.2 |
| 4 | 3,450.0 | 903.1 | 1,619.7 | 1,109.6 | 1,234.9 | 7,414.3 |
| 5 | 3,479.5 | 917.6 | 1,613.1 | 1,114.0 | 1,263.5 | 7,470.1 |
| 6 | 3,515.1 | 932.9 | 1,610.6 | 1,120.8 | 1,293.5 | 7,540.0 |
| 7 | 3,556.9 | 949.0 | 1,612.4 | 1,130.2 | 1,324.9 | 7,624.4 |
| 8 | 3,605.1 | 966.0 | 1,618.4 | 1,142.1 | 1,358.0 | 7,723.6 |
| 9 | 3,659.8 | 983.8 | 1,628.7 | 1,156.7 | 1,392.7 | 7,838.0 |
| 10 | 3,721.5 | 1,002.6 | 1,643.3 | 1,174.1 | 1,429.1 | 7,968.0 |

| P | Gross profit | S&A | Ads | R&D | EBIT | EBIT % | Interest | Cash tax | NCI earnings | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,031.6 | 1,163.6 | 777.7 | 114.3 | 976.1 | 13.06 | 223.7 | 157.5 | 15.0 | 579.9 |
| 2 | 2,987.7 | 1,149.1 | 778.4 | 111.2 | 948.9 | 12.80 | 257.3 | 142.9 | 15.3 | 533.5 |
| 3 | 2,970.4 | 1,136.4 | 776.5 | 109.7 | 947.8 | 12.82 | 271.0 | 139.3 | 15.6 | 521.9 |
| 4 | 2,968.2 | 1,129.4 | 778.5 | 108.7 | 951.5 | 12.83 | 279.6 | 139.2 | 15.9 | 516.8 |
| 5 | 2,980.6 | 1,128.0 | 784.4 | 108.3 | 959.9 | 12.85 | 285.6 | 140.7 | 16.3 | 517.3 |
| 6 | 3,011.5 | 1,137.0 | 790.2 | 109.3 | 974.9 | 12.93 | 289.0 | 144.5 | 16.7 | 524.7 |
| 7 | 3,048.3 | 1,148.2 | 797.5 | 110.6 | 991.9 | 13.01 | 291.0 | 147.7 | 17.1 | 536.1 |
| 8 | 3,091.0 | 1,161.6 | 806.3 | 112.0 | 1,011.0 | 13.09 | 294.1 | 153.3 | 17.5 | 546.1 |
| 9 | 3,139.9 | 1,177.3 | 816.7 | 113.7 | 1,032.3 | 13.17 | 298.3 | 157.4 | 18.0 | 558.6 |
| 10 | 3,195.2 | 1,195.2 | 828.7 | 115.5 | 1,055.8 | 13.25 | 300.9 | 162.4 | 18.4 | 574.0 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 272.8 | 227.9 | 16.2 | 15.0 | −13.0 | 580.6 | 531.0 |
| 2 | 262.6 | 222.4 | −6.9 | 6.0 | −39.1 | 535.5 | 447.9 |
| 3 | 250.9 | 219.4 | −3.5 | 0.0 | −33.3 | 523.6 | 400.6 |
| 4 | 250.2 | 217.5 | −1.4 | 0.0 | −32.5 | 518.5 | 362.8 |
| 5 | 249.0 | 216.6 | 0.5 | 0.0 | −30.3 | 518.8 | 332.0 |
| 6 | 247.1 | 234.2 | 3.8 | 0.0 | −8.7 | 525.2 | 307.3 |
| 7 | 247.2 | 252.4 | 4.5 | 0.0 | 9.3 | 535.6 | 286.7 |
| 8 | 248.2 | 271.6 | 5.3 | 0.0 | 27.3 | 544.7 | 266.6 |
| 9 | 249.7 | 291.7 | 6.1 | 0.0 | 45.7 | 556.3 | 249.0 |
| 10 | 251.7 | 312.9 | 7.0 | 0.0 | 64.9 | 570.7 | 233.7 |

| P | Operating cash | Net trade WC | PP&E incl. finance ROU | Finite intangibles | Tax asset | Added deferred tax liability | Assets | Liabilities | Debt within liabilities | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 180.0 | 231.6 | 1,564.3 | 560.8 | 21.0 | 18.1 | 7,800.3 | 7,614.7 | 5,250.0 | 185.6 |
| 2 | 178.6 | 226.1 | 1,568.0 | 516.8 | 16.0 | 36.2 | 7,743.8 | 7,589.3 | 5,210.9 | 154.5 |
| 3 | 178.2 | 223.1 | 1,570.5 | 482.8 | 11.0 | 54.3 | 7,704.2 | 7,574.6 | 5,177.6 | 129.7 |
| 4 | 178.6 | 221.2 | 1,571.7 | 448.8 | 7.0 | 72.4 | 7,674.3 | 7,568.4 | 5,145.1 | 105.9 |
| 5 | 180.0 | 220.4 | 1,571.7 | 416.5 | 4.0 | 90.5 | 7,655.4 | 7,572.2 | 5,114.8 | 83.3 |
| 6 | 181.7 | 222.4 | 1,588.0 | 387.3 | 2.0 | 108.6 | 7,658.4 | 7,595.6 | 5,106.1 | 62.7 |
| 7 | 183.7 | 224.9 | 1,620.8 | 359.8 | 0.0 | 127.1 | 7,683.3 | 7,640.6 | 5,115.4 | 42.7 |
| 8 | 186.1 | 227.8 | 1,670.8 | 333.2 | 0.0 | 145.9 | 7,732.1 | 7,706.8 | 5,142.7 | 25.3 |
| 9 | 188.8 | 231.2 | 1,738.3 | 307.6 | 0.0 | 164.6 | 7,803.6 | 7,794.7 | 5,188.4 | 8.9 |
| 10 | 192.0 | 235.1 | 1,824.1 | 283.0 | 0.0 | 183.4 | 7,898.4 | 7,905.0 | 5,253.3 | −6.5 |

### D — Creditor Restructuring

**$0.00 per share**, with an unfloored recovery gap of **−$7.89 per share** in present value. Resolution is placed at the end of period 2, when both large FY2028 note maturities have come due. The $700 million distressed EBITDA and 6.5× realization multiple are judgments. The multiple discounts a healthy strategic acquisition benchmark, Clorox’s disclosed GOJO transaction at 11.9× adjusted EBITDA after anticipated tax benefits and 9.1× after targeted synergies. Revlon’s restructuring is a precedent for priority of claims on a continuing branded business. There is no Clorox distressed bid or independent recovery appraisal. [Clorox, GOJO acquisition deck, Transaction Details](https://s204.q4cdn.com/178752512/files/doc_events/2026/Jan/22/Acquisition-of-GOJO-industries-Deck-1-22-2026.pdf#page=4), [Clorox, FY2026 Form 10-K Exhibit 99.1, Note 11](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Revlon, First Amended Chapter 11 Disclosure Statement, treatment of claims and equity](https://www.sec.gov/Archives/edgar/data/887921/000114036123007857/brhc10048360_ex99-2.htm)

| Recovery line at end of period 2 | Amount |
|---|---:|
| Realized enterprise proceeds, $700 × 6.5 | 4,550.0 |
| Financing claims, $5,263.1 opening plus $100 distress funding and accrued claims | −5,363.1 |
| Administration and other priority claims, judgment | −180.0 |
| Noncontrolling interests, carrying-value proxy | −160.0 |
| Unfloored residual before discount | **−1,153.1** |
| Common recovery after floor | **0.0** |

A realization of **8.15×** the assumed distressed EBITDA would cover those claims before any common recovery. Operating assets and working cash are included in the enterprise proceeds.

### Terminal and present-value bridge

Clorox’s derived historical adjusted ROIC was **28.64% in FY2024, 34.60% in FY2025 and 18.78% in FY2026**. The calculation divides Clorox’s adjusted after-tax operating profit before NCI of $853 million, $1,041 million and $789 million by its average capital employed of $2,978 million, $3,009 million and $4,202 million. FY2025 includes the favorable ERP shipment timing and FY2026 includes acquisition capital. These are average historical returns. `R` below is the modeled return on *new* capital. [Clorox, FY2026 Form 10-K Exhibit 99.2, Economic Profit reconciliation and capital employed definition](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/fy26clxex992reconciliation.htm)

| Line | A | B | C |
|---|---:|---:|---:|
| `r` | 9.34% | 9.34% | 9.34% |
| Period-10 sales growth | 2.80% | 2.29% | 1.66% |
| `g` | 2.60% | 2.00% | 0.75% |
| `R` | 19.00% | 17.00% | 9.34% |
| NOPAT reinvestment share, `g / R` | 13.68% | 11.76% | 8.03% |
| Period-10 capex / D&A / cash plus net trade WC as % of sales | 4.97% / 3.29% / 5.72% | 4.54% / 3.16% / 5.44% | 3.93% / 3.16% / 5.36% |
| Period-11 sales | 10,489.9 | 9,774.0 | 8,027.7 |
| Period-11 EBIT | 1,835.7 | 1,627.4 | 1,063.7 |
| Period-11 interest / NCI earnings | 279.2 / 20.5 | 263.2 / 19.5 | 304.7 / 18.6 |
| Period-11 NOPAT | 1,395.2 | 1,236.8 | 808.4 |
| Period-11 normalized NI common | 1,162.4 | 1,017.3 | 558.2 |
| Period-11 net investment | 190.9 | 145.5 | 64.9 |
| Period-11 net borrowing | 181.6 | 138.4 | 61.7 |
| Period-11 owner cash flow | 1,153.1 | 1,010.2 | 555.1 |
| Terminal value at end of period 10 | 17,108.7 | 13,762.9 | 6,461.9 |
| PV of periods 1–10 | 5,547.6 | 5,007.8 | 3,417.6 |
| PV of terminal value | 7,005.3 | 5,635.3 | 2,645.9 |
| Excess assets | 0.0 | 0.0 | 0.0 |
| **Present common equity value** | **12,552.8** | **10,643.1** | **6,063.5** |
| **Unfloored and floored per share** | **$102.69** | **$87.07** | **$49.60** |

## 2. Material assumptions and evidence

**Opening cash and balance sheet — A–D.** September cash was $184 million. I use $180 million as the operating minimum, close to reported cash and above the $143 million June balance, given maturity, dividend and working-capital timing. Foreign operating cash stays within the reserve. No separately verified transferable surplus or investment was identified. October–November is estimated from two-thirds of the common FY2027 Q2 forecast. The bridge is $106.0 million of normalized NI common plus $45.5 million of D&A, less $38.5 million capex, plus a $10.0 million WC release, less $2.7 million acquisition integration cash and the estimated $151.4 million November 13 dividend. Prior-year December-quarter cash flows showed a $55 million release on the same four WC lines, so the modeled release only credits a portion of that seasonality. The dividend uses $1.25 times the latest dated physical common count. Cash before assumed financing is $152.9 million. A $27.1 million commercial-paper draw restores $180 million and raises modeled opening debt to $5,263.1 million. That draw, the exact cash balance and the final dividend settlement amount are unfiled estimates. [Clorox, September 2026 Form 10-Q, balance sheet, cash flows and Liquidity](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm), [Clorox, December 2025 Form 10-Q, six-month cash flow statement](https://www.sec.gov/Archives/edgar/data/21076/000002107626000010/clx-20251231.htm), [Clorox, September 23, 2026 dividend declaration](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Declares-Regular-Quarterly-Dividend-of-1-25-Per-Share/default.aspx)

**Liability classification and `L` — A–D.** Financing debt includes $5,158 million of reported notes and loans plus $78 million of finance lease liabilities. The latter is the latest separately identified June amount, carried forward as a September proxy with the associated $73 million asset reclassified to productive PP&E. The November dividend was declared by September and provisionally reclassified from accruals as a shareholder payable. September invested capital equals financing debt plus $121 million total equity and the modeled $151.434 million dividend payable, less $4 million cash above the operating minimum. Including the declared payable in invested capital keeps the funding of operating assets in the denominator while that cash was still on the balance sheet. The payable is settled before period 1. Operating leases and their ROU assets, accrued pensions and retiree health, employee compensation and matched trusts, tax deferrals, environmental provisions and trade accruals remain operating. The $229 million supply-chain-finance balance remains trade payable because Clorox’s underlying terms and obligations remain in place. Trust assets supporting deferred compensation stay with obligations. The high `L` reflects low book equity and recent acquisition debt. It makes the no-new-borrowing sensitivity material. [Clorox, September 2026 Form 10-Q, balance sheet and Notes 4, 5, 9 and 10](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm), [Clorox, FY2026 Form 10-K Exhibit 99.1, Notes 12, 15 and 20](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)

**First-period segment build — A–C.** The historical four-segment base, in Health and Wellness / Household / Lifestyle / International order, was `643 / 419 / 321 / 294` in FY2026 Q2, `629 / 482 / 277 / 285` in Q3 and `860 / 524 / 280 / 281` in Q4. Q4 is the FY2026 segment total less the March nine-month segment total. The $211 million acquired GOJO contribution makes the Q4 legacy Health and Wellness base $649 million. The common FY2027 Q2 estimate applies `−2.0% / −3.5% / −0.5% / +1.0%` to the legacy bases and adds $211 million of GOJO. FY2027 Q3 and Q4 apply the judgments below. FY2028 Q1 grows cleaned September 2026 sales using the period-2 volume and net-price drivers. Its base starts from $918 million of Health and Wellness, including an estimated $220 million of GOJO from the filed acquisition bridge, and $423 million, $283 million and $281 million for the remaining segments. I remove a judgmental $10 million from legacy Health and Wellness, $6 million from Household and $4 million from Lifestyle for unusually favorable shipment timing. FY2028 Q2 grows the common FY2027 Q2 estimate at the same drivers. Forecast Corporate and Other sales are zero following the VMS exit. [Clorox, December 2025 Form 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/21076/000002107626000010/clx-20251231.htm), [Clorox, March 2026 Form 10-Q, segment sales](https://www.sec.gov/Archives/edgar/data/21076/000002107626000019/clx-20260331.htm), [Clorox, FY2026 Form 10-K Exhibit 99.1, Notes 2 and 22](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Clorox, September 2026 Form 10-Q, sales growth bridge and Note 11](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

| Case | FY2027 Q3 legacy changes, segment order above | Q3 GOJO | FY2027 Q4 legacy changes, segment order above | Q4 GOJO |
|---|---|---:|---|---:|
| A | +1.75% / −2.50% / +2.50% / +2.00% | 217 | +2.75% / +0.75% / +3.00% / +2.50% | 224 |
| B | +1.25% / −3.00% / +2.00% / +2.00% | 213 | +2.00% / 0.00% / +2.50% / +2.20% | 218 |
| C | −0.80% / −7.50% / −1.50% / +1.75% | 207 | −1.25% / −5.50% / −1.50% / +1.50% | 211 |

**Annual segment drivers — A–C.** Each cell gives volume change and net price/mix, in percent, at periods 2, 5 and 10. Intervening annual inputs interpolate linearly. Sales compound the two factors. International price/mix includes the modeled translation effect, with no distinct ongoing FX gain. A’s stronger professional volumes require retained accounts and new placements. B’s volumes are consistent with the company’s evidence of cleaning recovery and limited promotion-assisted gains elsewhere. C models enduring substitution and gradual stabilization after the initial shelf losses. These are sales judgments, with Clorox’s reported segment volumes and the named competitors as evidence of the direction and limits. [Clorox, FY2026 Form 10-K Exhibit 99.1, Consolidated and Segment Results](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Ecolab, September 2026 Form 10-Q, Institutional & Specialty](https://www.sec.gov/Archives/edgar/data/31462/000162828026068208/ecl-20260930.htm), [P&G, FY2027 Q1 results, Home Care](https://www.pginvestor.com/news/news-details/2026/PG-Announces-Fiscal-Year-2027-First-Quarter-Results/default.aspx), [PLMA and Circana, 2026 unit-sales update through November 1](https://plma.com/article/store-brands-still-lead-national-brands-2026-unit-sales-gain)

| Revenue source | A P2 → P5 → P10 | B P2 → P5 → P10 | C P2 → P5 → P10 |
|---|---|---|---|
| Legacy Health and Wellness | 1.50/1.60 → 1.50/1.60 → 1.00/1.70 | 1.40/1.50 → 1.30/1.50 → 0.80/1.50 | −1.90/1.10 → −0.70/1.30 → 0.10/1.50 |
| GOJO | 5.80/1.70 → 4.70/1.80 → 2.10/1.80 | 2.30/1.40 → 1.80/1.50 → 1.20/1.50 | 0.70/1.20 → 0.40/1.20 → 0.60/1.30 |
| Household | 0.50/1.20 → 0.70/1.40 → 0.60/1.50 | 0.30/1.20 → 0.50/1.30 → 0.50/1.40 | −3.70/0.40 → −1.30/0.90 → −0.30/1.20 |
| Lifestyle | 1.30/1.40 → 1.10/1.50 → 0.90/1.60 | 1.00/1.30 → 0.80/1.40 → 0.70/1.40 | −2.30/0.80 → −0.70/1.10 → 0.10/1.40 |
| International | 1.60/1.50 → 1.70/1.70 → 1.50/1.60 | 1.20/1.50 → 1.30/1.50 → 1.10/1.50 | 0.50/1.40 → 0.80/1.50 → 1.00/1.60 |

**Operating costs — A–C.** Gross margin / S&A / advertising / R&D are shown below as percentages of sales. S&A includes recurring overhead and the net of ordinary items reflected in the operating model. All recurring SBC remains in operating costs with no cash-flow addback. SBC is treated as a cash-equivalent labor cost for the economic equity roll, holding diluted shares fixed. Historical gross margins were 43.0%, 45.2%, and 42.3% in FY2024–26, with company-adjusted EBIT of $1,045 million, $1,316 million and $1,030 million. In A, shared fulfillment and higher line utilization account for the larger early improvement, with later service and price competition absorbing part of it. In B, restored shipments and ordinary productivity do most of the work, with sustained brand spending. In C, concessions lower net sales and under-utilization initially offsets cost action. Later SKU and overhead savings allow modest margin improvement. The FY2025 peak is a check given its pull-forward. [Clorox, FY2026 Form 10-K Exhibit 99.1, earnings, MD&A and Note 22](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Clorox, November 2, 2026 release, gross-margin and cost outlook](https://www.sec.gov/Archives/edgar/data/21076/000002107626000044/ex991-pressreleasedatednov.htm)

| Case | FY2027 Q3 | FY2027 Q4 | P2 | P5 | P10 |
|---|---|---|---|---|---|
| A | 42.30 / 15.10 / 10.00 / 1.55 | 43.10 / 14.80 / 10.10 / 1.55 | 42.70 / 15.00 / 10.00 / 1.55 | 44.20 / 14.40 / 10.10 / 1.60 | 43.70 / 14.50 / 10.10 / 1.60 |
| B | 42.10 / 15.20 / 10.00 / 1.55 | 42.80 / 14.90 / 10.20 / 1.55 | 42.30 / 15.10 / 10.10 / 1.55 | 43.60 / 14.35 / 10.30 / 1.55 | 43.00 / 14.50 / 10.30 / 1.55 |
| C | 41.00 / 15.60 / 10.30 / 1.55 | 41.10 / 15.50 / 10.50 / 1.55 | 40.30 / 15.50 / 10.50 / 1.50 | 39.90 / 15.10 / 10.50 / 1.45 | 40.10 / 15.00 / 10.40 / 1.45 |

The common FY2027 Q2 starting ratios are **41.20 / 15.30 / 10.00 / 1.55**. FY2028 Q1 uses the P2 ratios with 30 bp lower gross margin and 20 bp higher S&A. FY2028 Q2 uses 60 bp lower gross margin and 10 bp higher S&A. The FY2027 comparison normalizes September at **40.90 / 14.40 / 9.974 / 1.522**, based on the filed statements and acquisition-cost reconciliation. The period-2, -5 and -10 ratios are the interpolation points for every annual expense line.

**Reinvestment and balancing — A–C.** Period-1 / -2 / -5 cash capex as a share of sales is **3.35% / 3.50% / 3.60%** for A, **3.15% / 3.20% / 3.30%** for B, and **3.05% / 3.00% / 2.90%** for C. A funds more placements and professional capacity. B is close to Clorox’s recent 3.1% capex rate through the early years. C defers incremental capacity while continuing maintenance and product requirements. From period 6, capex phases to the level required by each case’s steady growth and incremental return. The steady capex ratio equals steady D&A plus `(g / R) × after-tax operating margin`, less steady WC investment as a share of sales. Clorox spent 4.5% on capacity in FY2021 and 3.5% in FY2022. That makes B’s 4.54% terminal investment requirement deliberate and above recent recurring spend. A’s larger equipped-customer footprint supports 4.97% against Ecolab’s derived FY2025 6.52% capex ratio. C’s 3.93% provides for eventual replacements as early cutbacks end. Ecolab’s broader business is a capacity check. [Clorox, FY2026 Form 10-K Exhibit 99.1, Investing Activities and Note 7](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Clorox, 2022 Proxy Statement, Appendix A, Investing Activities](https://www.sec.gov/Archives/edgar/data/21076/000120677422002489/clorox4080221-def14a.htm), [Ecolab, FY2025 Form 10-K, consolidated sales, capex and equipment disclosures](https://www.sec.gov/Archives/edgar/data/31462/000110465926018357/ecl-20251231x10k.htm)

- **Depreciation and amortization.** PP&E depreciation as a share of sales at P1/P2/P5/P10 is A **2.98% / 3.00% / 3.05% / 3.05%**, B **2.95% / 2.95% / 3.00% / 2.90%**, C **2.95% / 2.95% / 2.90% / 2.85%**. To that I add finite-intangible amortization for P1–10 of **52.36, 43.92, 34.00, 34.00, 32.33, 29.17, 27.58, 26.58, 25.58 and 24.58**. Early amounts calendarize Clorox’s disclosed FY2027–31 schedule of $52, $51, $34, $34 and $34 million and the $12 million September charge. Later amounts are estimates consistent with the acquired assets’ disclosed useful lives. D&A is already within operating costs. [Clorox, FY2026 Form 10-K Exhibit 99.1, Notes 2, 7 and 8](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Clorox, September 2026 Form 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)
- **Operating WC and balance sheet.** Net trade WC/sales at P1/P2/P5/P10 is A **3.10% / 3.25% / 3.50% / 3.40%**, B **2.90% / 2.95% / 3.15% / 3.10%**, C **3.10% / 3.05% / 2.95% / 2.95%**. Gross balances use receivables at **10.4% of sales**, inventory at **18.3% of product cost**, prepaids at **2.5% of sales**, and trade and operating accruals as the residual to net trade WC. The starting net trade balance is **$215.4 million** after the pre-valuation WC release. Operating cash starts at **$180 million** and scales with sales from period 1. Opening PP&E including finance ROU is **$1,556.9 million**, opening finite intangibles **$613.1 million**, and opening book equity **$224.3 million**. The model holds goodwill and indefinite marks **$2,903 million**, other operating assets including operating ROU **$795 million**, and other operating liabilities **$802 million** at their reclassified carrying values. Book equity rolls by book earnings to common less modeled distributions and expensed integration cash. The tax credit asset and incremental deferred liability reconcile book and cash tax. [Clorox, September 2026 Form 10-Q, balance sheet and Notes 3–5](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm), [Clorox, FY2026 Form 10-K Exhibit 99.1, Notes 7, 8 and 15](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)
- **Other reinvestment.** After-tax integration cash in P1/P2 is **$15/$8 million in A**, **$13/$5 million in B** and **$15/$6 million in C**, then zero. This allocates the remaining integration work by scenario after the September charge that included purchase-accounting inventory effects. The FY2027 outlook included approximately $46 million pretax for acquisition costs. The completed GOJO and Glad payments are already reflected in opening financing. Future software is included in recurring operating expense or cash capex according to its nature. Future acquisitions and asset-sale proceeds have no separate forecast line. [Clorox, November 2, 2026 release, Adjusted EPS reconciliation](https://www.sec.gov/Archives/edgar/data/21076/000002107626000044/ex991-pressreleasedatednov.htm), [Clorox, FY2026 Form 10-K Exhibit 99.1, Notes 2, 7 and 9](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)

**Taxes and minority earnings — A–C.** Sustainable book tax is **24%**, anchored to 21% federal, a 2.3-point FY2026 state contribution and approximately 24% reported FY2026 tax. FY2026/FY2025/FY2024 cash taxes were $104/$264/$347 million. The September 2026 effective rate of 16.4% included legal-entity reorganization effects, and FY2026 cash tax benefited from accelerated deductions. I model **$26 million** of accessible carryforward benefit, used **5 / 5 / 5 / 4 / 3 / 2 / 2 / 0 / 0 / 0** in periods 1–10. The filing lists $35 million net tax-credit carryforwards, $13 million net operating loss carryforwards and $3 million net capital loss carryforwards. Use of the capital loss balance requires eligible gains, which this forecast assumes are zero. Actual jurisdictional usability is unknown. For GOJO I use **$1,772 million** of preliminary goodwill and other intangibles as a tax-basis proxy, **15 years** for tax amortization, and **21%** on the excess over estimated book amortization. This yields about **$18–19 million a year** of modeled cash tax benefit during the explicit forecast. The sustainable terminal cash flow excludes the remaining finite GOJO tax benefit after period 10. Opening NCI earnings are **$15 million** in period 1 and scale with International revenue thereafter. [Clorox, FY2026 Form 10-K Exhibit 99.1, Note 19, tax reconciliation and carryforwards](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Clorox, September 2026 Form 10-Q, Notes 2 and 6](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm), [26 U.S.C. § 197(a), amortization of qualifying intangibles](https://uscode.house.gov/us/usc/119-120/t26/s197/)

**Refinancing and distributions — A–C.** Interest is charged on opening financing debt. Blended opening rates in percent for P1–10 are A **4.10 / 4.40 / 4.60 / 4.75 / 4.85 / 5.00 / 5.10 / 5.20 / 5.25 / 5.30**, B **4.10 / 4.50 / 4.70 / 4.85 / 4.95 / 5.10 / 5.20 / 5.30 / 5.35 / 5.40**, and C **4.25 / 4.90 / 5.20 / 5.40 / 5.55 / 5.65 / 5.70 / 5.75 / 5.80 / 5.80**. The curve reflects $52 million of September interest, 3.93% on June long-term debt, the new 4.70%–5.25% May notes and wider renewal terms in C. Existing debt is refinanced. Incremental financing starts at `L × net investment` and is capped by a proxy that requires EBITDA to cover interest by 4.0× after the draw at the modeled rate. Covenant EBITDA and the terms a lender would offer are unobservable for the forecast. For A and B through period 5, I override net funding where cash after investment and the **$605.7 million annualized current dividend** can repay debt, up to moving net leverage to **2.5×**. This is an assumed feasible repayment path based on cash capacity and management’s deleveraging objective. The model reaches **3.28× in A and 3.38× in B** at the November 2027 close, so both cases miss the timetable implied by management’s January target of about 2.5× by calendar year-end 2027. They reach roughly 2.5× in years 4–5. C funds itself with a lower implied payout and receives no discretionary paydown assumption. Owner cash flows are available distributions, with any negative year charged to common through the forecast at `r`. No equity issuance or repurchase changes the share count. [Clorox, September 2026 Form 10-Q, Interest Expense and Credit Arrangements](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm), [Clorox, FY2026 Form 10-K Exhibit 99.1, Note 11](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Clorox, March 2026 Revolving Credit Agreement, § 5.05](https://www.sec.gov/Archives/edgar/data/21076/000120677426000133/clx4605211-ex101.htm), [Clorox, January GOJO deck, capital structure](https://s204.q4cdn.com/178752512/files/doc_events/2026/Jan/22/Acquisition-of-GOJO-industries-Deck-1-22-2026.pdf#page=4)

**Terminal economics and sensitivities — A–C.** Growth fades to **2.60% in A** as professional placements mature, **2.00% in B** as established branded demand and net prices grow more slowly, and **0.75% in C** as Household and Lifestyle remain pressured. All period-10 growth rates are within two points of `g`. The terminal calculation uses period-10 operating margin, steady tax, period-10 ending debt at the period-10 interest rate, and the specified `g / R` reinvestment formula. The specified September `L` funds terminal marginal investment. This embeds substantial debt funding after the modeled paydown and is an important valuation assumption. A and B earn a premium to `r` for the moats specified below. The January 2026 U.S. Household Products benchmark reports **36.93% normalized ten-year ROIC** across 110 companies, well above the modeled 19% and 17%. Clorox’s own acquisition-inclusive FY2026 adjusted ROIC of 18.78% is a closer check. The rate sensitivity keeps A and B’s `R` fixed and moves C’s `R` with `r`. The no-new-borrowing sensitivity keeps ordinary refinancing and repayments and removes positive net draws, including terminal draws. The pre-fade sensitivity freezes period-5 margin, capex, total D&A and WC ratios in periods 6–10, and uses the resulting period-10 margin in the terminal formula. Each sensitivity changes one condition. [Aswath Damodaran, January 2026 Return on Capital by Sector, Household Products row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), [Clorox, FY2026 Form 10-K Exhibit 99.2, adjusted return inputs](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/fy26clxex992reconciliation.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 17.50% | 43.70% gross margin, 14.50% S&A, 10.10% ads and 1.60% R&D. Refill volume and shared service offset competitive rebids and hardware upkeep. | Installed Purell dispensers and refill retention, with trademark-backed disinfection demand. Health and Wellness is $4,976 million of period-10 sales, including $1,509 million of GOJO. | 19.00% | Clorox FY2026 adjusted ROIC 18.78% and U.S. Household Products normalized ROIC 36.93%. [Clorox Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/fy26clxex992reconciliation.htm), [Damodaran, U.S. Return on Capital by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) |
| B | 16.65% | 43.00% gross margin, 14.50% S&A, 10.30% ads and 1.55% R&D. Service and productivity gains coexist with ongoing shelf and promotion costs. | Trademark-backed trust in disinfection. Health and Wellness is $4,523 million of period-10 sales. Ordinary rebidding limits the professional contribution to excess returns. | 17.00% | Below Clorox’s adjusted FY2026 return and the U.S. Household Products benchmark to allow for competitive pricing and shelf access. [Clorox Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/fy26clxex992reconciliation.htm), [Damodaran, U.S. Return on Capital by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) |
| C | 13.25% | 40.10% gross margin, 15.00% S&A, 10.40% ads and 1.45% R&D. Portfolio pruning and lower overhead partly absorb weaker price and utilization. | None sufficient to support a company-level excess return on new capital. | 9.34% | None |

## Sensitivities

USD per diluted common share, floored at zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $121.49 | $88.76 | $92.63 | $106.55 |
| B | $101.56 | $76.07 | $80.01 | $91.07 |
| C | $56.06 | $44.49 | $46.93 | $48.96 |
| D | $0.00 | $0.00 | $0.00 | n/a |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Institutional Platform | 0.25 | $102.69 |
| B | Retail Recovery | 0.45 | $87.07 |
| C | Shelf Erosion | 0.25 | $49.60 |
| D | Creditor Restructuring | 0.05 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$77.25** |