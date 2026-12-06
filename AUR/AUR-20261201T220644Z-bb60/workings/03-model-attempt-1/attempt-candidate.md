**Constants — December 1, 2026 | r = 0.0493 + 0.0462 = 0.0955 | g = 0.0325 | 2,164.616126 million diluted Class A-equivalent shares | $767.3 million excess assets before a separate $23.0 million earnout claim | L = $0 / $868 million = 0 | USD millions, millions of shares and paid miles, and USD per share or mile where indicated.** The Treasury input is the November 30 nominal 10-year par yield, the latest official observation I could verify on December 1. The ERP is Damodaran’s December 1 U.S. implied premium, trailing 12 months with adjusted payout. All external sources were retrieved December 1, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Federal Reserve, DGS10 daily series and December 1 update](https://fred.stlouisfed.org/data/DGS10), [Damodaran, NYU Stern, Equity Risk Premiums, December 1 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Aurora research handoff](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/01-research.md)

## Outcome schedules and values

The **probability-weighted value is $1.76 per share**. Industrial Platform contributes the entire amount after flooring each outcome separately. Competitive Scale and Corridor Carrier become profitable operations in the forecast, but their discounted cash generation falls short of the capital required to reach that point. The outcome definitions and probabilities remain those in the weigh handoff. [Weigh handoff](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/02-weigh.md), [Reproducible PowerShell model](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/workings/03-model-dcf.ps1)

Aurora has one reportable segment. The schedules show its two freight revenue streams, **TaaS** for Aurora-operated transportation and **DaaS** for customer-owned trucks using the Aurora Driver. Multiply the paid miles in each stream by its fee to obtain that stream’s revenue. Fees are displayed to two decimals. In B, the exact DaaS inputs are $0.705 in period 7 and $0.695 in periods 9–10. Operating income and margins include SBC. Income to common equals operating income less cash tax and, in C’s first period, the specified one-time charges. There is no forecast interest, preferred dividend or minority interest. Cash is discounted at each December 1 period end, starting in 2027. [Aurora, FY2025 Form 10-K, Items 1 and 7 and Note 13](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm)

### A — Industrial Platform

**$7.03 per share, unfloored and floored.** Customer-owned deployments spread across multiple OEM platforms. Gross profit turns positive in period 3 as DaaS mileage absorbs fixed service costs. Operating income and owner cash flow turn positive in period 6 as paid miles grow faster than verification, R&D and field overhead. The last years allow OEM and fleet buyers to capture more of the unit savings. By period 20, revenue growth is 4.62% and the operating margin is 26.85%. Period 11 growth is still 15.05%, which requires the 20-period forecast.

Period-5 revenue is **$2.474 billion**, **32.1% below** weigh’s $3.645 billion. The difference is lower early paid-mile share of the same market while OEM production and customer activation ramp. Period-10 revenue is **$10.794 billion**, **3.1% below** weigh’s $11.138 billion. Peak cumulative funding beyond excess cash is **$4.13 billion** on the model’s owner-cash basis. This is a conditional capital requirement. The public ATM authorization does not establish that funding. [Aurora, Q3 2026 Shareholder Letter, pp. 8–12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm), [Volvo Group, June 2026 Capital Markets Day, Autonomous Solutions](https://www.volvogroup.com/en/news-and-media/news/2026/jun/volvo-group-capital-markets-day--built-for-resilience-and-growth.html)

| P | TaaS / DaaS paid miles | TaaS / DaaS fee | Revenue | Gross profit | R&D / SG&A | EBIT / margin | Cash tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 38.73 / 44.09 | 2.00 / 0.85 | 114.94 | −65.1 | 830.0 / 170.0 | −1,065.1 / −926.6% | 0.0 | −1,065.1 |
| 2 | 68.00 / 220.00 | 2.03 / 0.86 | 327.24 | −15.0 | 900.0 / 180.0 | −1,095.0 / −334.6% | 0.0 | −1,095.0 |
| 3 | 65.00 / 655.00 | 2.06 / 0.87 | 703.75 | 146.9 | 950.0 / 205.0 | −1,008.1 / −143.2% | 0.0 | −1,008.1 |
| 4 | 55.00 / 1,450.00 | 2.09 / 0.88 | 1,390.95 | 481.1 | 985.0 / 250.0 | −753.9 / −54.2% | 0.0 | −753.9 |
| 5 | 42.00 / 2,650.00 | 2.12 / 0.90 | 2,474.04 | 1,047.6 | 1,050.0 / 320.0 | −322.4 / −13.0% | 0.0 | −322.4 |
| 6 | 35.00 / 4,300.00 | 2.15 / 0.91 | 3,988.25 | 1,836.4 | 1,130.0 / 410.0 | 296.4 / 7.4% | 15.0 | 281.4 |
| 7 | 32.00 / 6,000.00 | 2.18 / 0.92 | 5,589.76 | 2,657.8 | 1,240.0 / 510.0 | 907.8 / 16.2% | 45.8 | 862.0 |
| 8 | 30.00 / 7,850.00 | 2.21 / 0.93 | 7,366.80 | 3,545.0 | 1,350.0 / 630.0 | 1,565.0 / 21.2% | 104.3 | 1,460.8 |
| 9 | 28.00 / 9,700.00 | 2.24 / 0.94 | 9,180.72 | 4,487.6 | 1,480.0 / 750.0 | 2,257.6 / 24.6% | 185.1 | 2,072.5 |
| 10 | 26.00 / 11,300.00 | 2.27 / 0.95 | 10,794.02 | 5,377.1 | 1,600.0 / 850.0 | 2,927.1 / 27.1% | 484.4 | 2,442.7 |
| 11 | 25.22 / 12,882.00 | 2.29 / 0.96 | 12,418.10 | 6,181.3 | 1,837.9 / 993.4 | 3,349.9 / 27.0% | 837.5 | 2,512.5 |
| 12 | 24.46 / 14,427.84 | 2.32 / 0.97 | 14,038.60 | 7,018.2 | 1,993.5 / 1,137.1 | 3,887.6 / 27.7% | 971.9 | 2,915.7 |
| 13 | 23.73 / 15,870.62 | 2.34 / 0.98 | 15,589.44 | 7,811.0 | 2,120.2 / 1,278.3 | 4,412.5 / 28.3% | 1,103.1 | 3,309.4 |
| 14 | 23.02 / 17,219.63 | 2.36 / 0.99 | 17,077.24 | 8,575.2 | 2,237.1 / 1,417.4 | 4,920.7 / 28.8% | 1,230.2 | 3,690.5 |
| 15 | 22.33 / 18,425.00 | 2.39 / 1.00 | 18,449.89 | 9,284.3 | 2,361.6 / 1,549.8 | 5,372.9 / 29.1% | 1,343.2 | 4,029.7 |
| 16 | 21.66 / 19,530.50 | 2.41 / 1.01 | 19,747.61 | 9,938.7 | 2,488.2 / 1,678.5 | 5,771.9 / 29.2% | 1,443.0 | 4,328.9 |
| 17 | 21.01 / 20,507.03 | 2.43 / 1.02 | 20,938.12 | 10,434.5 | 2,638.2 / 1,800.7 | 5,995.7 / 28.6% | 1,498.9 | 4,496.7 |
| 18 | 20.38 / 21,450.35 | 2.46 / 1.03 | 22,116.36 | 10,912.4 | 2,786.7 / 1,924.1 | 6,201.6 / 28.0% | 1,550.4 | 4,651.2 |
| 19 | 19.77 / 22,308.36 | 2.48 / 1.04 | 23,227.48 | 11,345.7 | 2,926.7 / 2,044.0 | 6,375.0 / 27.4% | 1,593.8 | 4,781.3 |
| 20 | 19.17 / 23,111.46 | 2.51 / 1.05 | 24,301.04 | 11,749.7 | 3,061.9 / 2,162.8 | 6,524.9 / 26.9% | 1,631.2 | 4,893.7 |

In all three going concerns, operating assets equal $100 cash plus $81 operating lease assets plus net PP&E, acquired technology, other invested capital, and any positive NWC. Operating liabilities equal $80 lease liabilities plus any negative NWC shown as a liability. Debt is zero each year. Equity rolls from opening operating equity of $916 through net income and the distribution or contribution represented by owner cash flow. These identities balance using unrounded values.

| P | D&A | Capex | ΔNWC | Other investment | Owner cash | PV | End PP&E / technology / other capital | End NWC | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 39.6 | 140.0 | 15.0 | 0.0 | −1,180.5 | −1,077.6 | 336.0 / 614.4 / 0.0 | −20.0 | 1,031.4 |
| 2 | 55.4 | 150.0 | 40.0 | 0.0 | −1,229.6 | −1,024.6 | 438.0 / 607.0 / 0.0 | 20.0 | 1,166.0 |
| 3 | 77.9 | 165.0 | 36.3 | 0.0 | −1,131.5 | −860.6 | 541.0 / 591.1 / 0.0 | 56.3 | 1,289.4 |
| 4 | 109.5 | 185.0 | 55.0 | 0.0 | −884.4 | −614.1 | 648.0 / 559.6 / 0.0 | 111.3 | 1,419.9 |
| 5 | 151.0 | 210.0 | 86.6 | 0.0 | −468.0 | −296.6 | 763.0 / 503.7 / 0.0 | 197.9 | 1,565.6 |
| 6 | 208.2 | 270.0 | 121.1 | 0.0 | 98.5 | 57.0 | 915.0 / 413.5 / 0.0 | 319.1 | 1,748.5 |
| 7 | 266.4 | 340.0 | 128.1 | 0.0 | 660.3 | 348.7 | 1,115.0 / 287.0 / 0.0 | 447.2 | 1,950.2 |
| 8 | 328.6 | 440.0 | 142.2 | 0.0 | 1,207.2 | 582.0 | 1,393.0 / 120.4 / 0.0 | 589.3 | 2,203.8 |
| 9 | 304.4 | 500.0 | 145.1 | 0.0 | 1,731.8 | 762.0 | 1,709.0 / 0.0 / 0.0 | 734.5 | 2,544.5 |
| 10 | 205.0 | 570.0 | 129.1 | 0.0 | 1,948.6 | 782.7 | 2,074.0 / 0.0 / 0.0 | 863.5 | 3,038.5 |
| 11 | 223.5 | 658.2 | 129.9 | 0.0 | 1,947.9 | 714.2 | 2,508.6 / 0.0 / 0.0 | 993.4 | 3,603.1 |
| 12 | 252.7 | 744.0 | 129.6 | 0.0 | 2,294.7 | 768.0 | 3,000.0 / 0.0 / 0.0 | 1,123.1 | 4,224.1 |
| 13 | 280.6 | 826.2 | 124.1 | 0.0 | 2,639.7 | 806.5 | 3,545.6 / 0.0 / 0.0 | 1,247.2 | 4,893.8 |
| 14 | 307.4 | 905.1 | 119.0 | 0.0 | 2,973.8 | 829.3 | 4,143.3 / 0.0 / 0.0 | 1,366.2 | 5,690.5 |
| 15 | 332.1 | 977.8 | 109.8 | 0.0 | 3,274.2 | 833.5 | 4,789.1 / 0.0 / 0.0 | 1,476.0 | 6,366.1 |
| 16 | 355.5 | 1,046.6 | 103.8 | 0.0 | 3,534.0 | 821.2 | 5,480.2 / 0.0 / 0.0 | 1,579.8 | 7,161.0 |
| 17 | 376.9 | 937.0 | 95.2 | 358.9 | 3,482.5 | 738.7 | 6,040.3 / 0.0 / 358.9 | 1,675.0 | 8,175.3 |
| 18 | 398.1 | 807.2 | 94.3 | 741.5 | 3,406.3 | 659.6 | 6,449.5 / 0.0 / 1,100.4 | 1,769.3 | 9,420.2 |
| 19 | 418.1 | 656.2 | 88.9 | 1,141.6 | 3,312.6 | 585.5 | 6,687.6 / 0.0 / 2,242.0 | 1,858.2 | 10,888.8 |
| 20 | 437.4 | 486.0 | 85.9 | 1,555.6 | 3,203.6 | 516.9 | 6,736.2 / 0.0 / 3,797.6 | 1,944.1 | 12,578.9 |

### B — Competitive Scale

**$0.00 per share floored, −$1.016 unfloored.** A competitive DaaS business emerges. Service cost falls and recurring overhead is resized as operators share the market. Aurora’s DaaS fee compresses from $0.78 to $0.695. The period-10 operating margin is **7.82%**, and the business generates **$123.3 million** of period-10 owner cash. Peak funding beyond excess cash is **$4.21 billion** on the owner-cash basis. The accumulated funding burden overwhelms the value of the viable end-state.

Period-5 revenue is **$925.5 million**, **26.5% below** weigh’s $1.260 billion. Period-10 revenue is **$2.278 billion**, **27.7% below** weigh’s $3.150 billion. The main difference at both dates is paid-mile share. Competitive distribution is divided among more platforms, and repeat orders arrive more slowly. The DaaS fee is close to weigh’s $0.70. Period-10 growth of **3.62%** supports ending the explicit operating forecast there. [Kodiak, Q3 2026 Form 10-Q, customer-owned operations and pricing model](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm), [Kodiak, Q3 results, DTL and Charger](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071058/exhibit991_financialresults.htm), [PlusAI, transaction presentation, slides 14–15](https://www.sec.gov/Archives/edgar/data/2033991/000110465926104858/tm2619716d3_ex99-3.htm)

| P | TaaS / DaaS paid miles | TaaS / DaaS fee | Revenue | Gross profit | R&D / SG&A | EBIT / margin | Cash tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 32.23 / 21.18 | 2.00 / 0.78 | 80.97 | −73.5 | 800.0 / 165.0 | −1,038.5 / −1,282.7% | 0.0 | −1,038.5 |
| 2 | 65.00 / 135.00 | 2.03 / 0.78 | 237.25 | −69.8 | 805.0 / 170.0 | −1,044.8 / −440.4% | 0.0 | −1,044.8 |
| 3 | 62.00 / 370.00 | 2.06 / 0.76 | 408.92 | −31.5 | 760.0 / 172.0 | −963.5 / −235.6% | 0.0 | −963.5 |
| 4 | 54.00 / 715.00 | 2.09 / 0.74 | 641.96 | 42.9 | 655.0 / 175.0 | −787.1 / −122.6% | 0.0 | −787.1 |
| 5 | 46.00 / 1,150.00 | 2.12 / 0.72 | 925.52 | 139.8 | 545.0 / 177.0 | −582.2 / −62.9% | 0.0 | −582.2 |
| 6 | 40.00 / 1,690.00 | 2.15 / 0.71 | 1,285.90 | 298.1 | 455.0 / 180.0 | −336.9 / −26.2% | 0.0 | −336.9 |
| 7 | 34.00 / 2,190.00 | 2.18 / 0.71 | 1,618.07 | 492.2 | 357.0 / 185.0 | −49.8 / −3.1% | 0.0 | −49.8 |
| 8 | 30.00 / 2,690.00 | 2.21 / 0.70 | 1,949.30 | 626.8 | 356.0 / 188.0 | 82.8 / 4.2% | 4.2 | 78.7 |
| 9 | 26.00 / 3,080.00 | 2.24 / 0.70 | 2,198.84 | 740.7 | 407.0 / 195.0 | 138.7 / 6.3% | 7.0 | 131.7 |
| 10 | 24.00 / 3,200.00 | 2.27 / 0.70 | 2,278.48 | 837.3 | 460.0 / 199.0 | 178.3 / 7.8% | 9.0 | 169.3 |

| P | D&A | Capex | ΔNWC | Owner cash | PV | End PP&E / technology | End NWC | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40.9 | 125.0 | 15.0 | −1,137.6 | −1,038.4 | 323.0 / 611.1 | −20.0 | 1,015.1 |
| 2 | 64.4 | 130.0 | 30.0 | −1,140.4 | −950.2 | 406.0 / 593.7 | 10.0 | 1,110.7 |
| 3 | 86.0 | 130.0 | 16.6 | −1,024.1 | −778.9 | 480.0 / 563.7 | 26.6 | 1,171.3 |
| 4 | 109.0 | 115.0 | 15.1 | −808.2 | −561.1 | 533.0 / 516.7 | 41.7 | 1,192.4 |
| 5 | 131.8 | 100.0 | 18.4 | −568.8 | −360.5 | 569.0 / 448.9 | 60.2 | 1,179.1 |
| 6 | 155.2 | 93.0 | 23.4 | −298.2 | −172.5 | 601.0 / 354.7 | 83.6 | 1,140.3 |
| 7 | 175.5 | 90.0 | 21.6 | 14.2 | 7.5 | 634.0 / 236.2 | 105.2 | 1,076.4 |
| 8 | 196.8 | 95.0 | 21.5 | 158.9 | 76.6 | 675.0 / 93.4 | 126.7 | 996.1 |
| 9 | 145.4 | 137.2 | 16.2 | 123.8 | 54.5 | 760.2 / 0.0 | 142.9 | 1,004.1 |
| 10 | 51.0 | 91.8 | 5.2 | 123.3 | 49.5 | 801.0 / 0.0 | 148.1 | 1,050.1 |

### C — Corridor Carrier

**$0.00 per share floored, −$0.088 unfloored.** Aurora stops pursuing broad DaaS deployment and concentrates on repeat freight lanes. The model gives it the lower spending appropriate to that outcome, including a sharp reduction in validation and corporate costs. Terminal economics still depend on paid utilization, truck replacement and continued price competition with staffed freight. The period-10 operating margin is **4.11%**, with **5.18%** growth, roughly two points above `g`. Peak funding beyond excess cash is **$529 million**. Period-5 and period-10 revenues of **$317.5 million** and **$616.0 million** are **9.3%** and **12.0%** below weigh’s estimates. [Aurora, July 2026 launch Q&A, TaaS model](https://aurora.tech/newsroom/your-questions-about-our-latest-driverless-launch-answered), [PepsiCo, Gatik agreement, repeat regional deployment](https://www.pepsico.com/newsroom/press-releases/2026/pepsico-and-gatik-announce-multi-year-agreement-to-deploy-autonomous-freight-in-north-america), [Schneider, FY2025 Form 10-K, Truckload and net capital expenditures](https://www.sec.gov/Archives/edgar/data/1692063/000169206326000013/sndr-20251231.htm)

| P | TaaS paid miles | TaaS fee | Revenue | Gross profit | R&D / SG&A | EBIT / margin | Cash tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25.34 | 2.05 | 51.94 | −58.5 | 290.0 / 75.0 | −423.5 / −815.5% | 0.0 | −1,008.5 |
| 2 | 46.00 | 2.08 | 95.68 | −54.5 | 105.0 / 45.0 | −204.5 / −213.7% | 0.0 | −204.5 |
| 3 | 74.00 | 2.10 | 155.40 | −45.4 | 63.0 / 38.0 | −146.4 / −94.2% | 0.0 | −146.4 |
| 4 | 110.00 | 2.13 | 234.30 | −28.0 | 40.0 / 31.0 | −99.0 / −42.2% | 0.0 | −99.0 |
| 5 | 147.00 | 2.16 | 317.52 | −6.0 | 36.0 / 29.0 | −71.0 / −22.4% | 0.0 | −71.0 |
| 6 | 183.00 | 2.19 | 400.77 | 18.6 | 34.0 / 30.0 | −45.4 / −11.3% | 0.0 | −45.4 |
| 7 | 216.00 | 2.22 | 479.52 | 44.5 | 33.0 / 31.0 | −19.5 / −4.1% | 0.0 | −19.5 |
| 8 | 242.00 | 2.25 | 544.50 | 67.3 | 32.0 / 32.0 | 3.3 / 0.6% | 0.2 | 3.1 |
| 9 | 258.00 | 2.27 | 585.66 | 76.5 | 33.0 / 34.0 | 9.5 / 1.6% | 0.5 | 9.0 |
| 10 | 269.00 | 2.29 | 616.01 | 94.3 | 34.0 / 35.0 | 25.3 / 4.1% | 1.3 | 24.1 |

| P | D&A | Capex | ΔNWC | Owner cash | PV | End PP&E / technology | End NWC | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34.3 | 85.0 | 30.0 | −589.2 | −537.9 | 286.0 / 114.7 | −5.0 | 496.7 |
| 2 | 39.3 | 60.0 | 10.0 | −235.2 | −196.0 | 311.0 / 110.4 | 5.0 | 527.4 |
| 3 | 42.9 | 50.0 | 9.0 | −162.5 | −123.6 | 325.0 / 103.5 | 14.0 | 543.5 |
| 4 | 46.5 | 55.0 | 7.1 | −114.6 | −79.6 | 344.0 / 93.0 | 21.1 | 559.1 |
| 5 | 51.2 | 60.0 | 7.5 | −87.3 | −55.3 | 367.0 / 78.8 | 28.6 | 575.4 |
| 6 | 55.9 | 65.0 | 7.5 | −62.0 | −35.9 | 394.0 / 60.9 | 36.1 | 592.0 |
| 7 | 60.4 | 68.0 | 7.1 | −34.1 | −18.0 | 423.0 / 39.5 | 43.2 | 606.7 |
| 8 | 64.3 | 70.0 | 5.8 | −8.4 | −4.0 | 453.0 / 15.2 | 49.0 | 618.2 |
| 9 | 56.2 | 64.5 | 3.7 | −3.0 | −1.3 | 476.5 / 0.0 | 52.7 | 630.2 |
| 10 | 42.0 | 46.7 | 2.7 | 16.6 | 6.7 | 481.2 / 0.0 | 55.4 | 637.6 |

### D — Capital Impairment

**$0.00 per share floored, −$0.006 unfloored.** The midpoint assumes a sale or wind-down at the end of period 2. The bridge starts with $867.3 million of estimated December 1 unrestricted liquidity and uses $780 million before resolution, leaving $87.3 million. It realizes $65 million from PP&E, $40 million from transferable IP, $15 million from other assets and $17 million from restricted cash released at close. It pays $140 million of remaining lease, employee and supplier claims and $100 million of exit costs. The resulting residual is **−$15.7 million** before discounting and the common floor. Those recovery and claims figures are judgments. The filed $617 million technology balance measures acquisition accounting. Embark’s cash sale demonstrates that IP can attract a buyer after retrenchment, but does not establish Aurora’s realizable proceeds. The earnout is assumed to lapse in this outcome. [Aurora, Q3 2026 Form 10-Q, balance sheet and Notes 7–8](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Aurora, FY2025 Form 10-K, Notes 8 and 12, maturities and commitments](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm), [Embark, 2023 merger proxy, background and strategic alternatives](https://www.sec.gov/Archives/edgar/data/1827980/000110465923072302/tm2318681-1_prem14a.htm)

### Terminal cash flow and equity bridge

Terminal operating margin is the last explicit operating margin. With `L = 0`, terminal net income equals NOPAT and owner cash equals NOPAT less net investment. Each terminal value divides that cash flow by **0.0630** and discounts it back from the last explicit year. The table adds the separately discounted finite NOL benefit where applicable. Excess assets less the earnout contribute **$744.3 million** to each going-concern bridge. B and C carry zero other explicit investment and all three carry zero net borrowing.

| Line | A, P21 | B, P11 | C, P11 |
|---|---:|---:|---:|
| Revenue | 25,090.8 | 2,352.5 | 636.0 |
| EBIT | 6,737.0 | 184.1 | 26.2 |
| NOPAT and terminal net income | 5,052.7 | 138.1 | 19.6 |
| D&A | 451.6 | 52.7 | 43.4 |
| Capex | 501.8 | 94.8 | 48.2 |
| Working-capital investment | 63.2 | 4.8 | 1.8 |
| Other growth investment | 1,606.2 | 0.0 | 0.0 |
| Net investment | **1,719.5** | **47.0** | **6.7** |
| Terminal owner cash | 3,333.2 | 91.1 | 12.9 |
| Terminal value at end of explicit period | 52,908.3 | 1,445.6 | 205.4 |
| Present value of explicit owner cash | 5,932.4 | −3,673.7 | −1,044.9 |
| Present value of terminal value | 8,536.4 | 580.7 | 82.5 |
| Present value of finite tax benefit after explicit period | 0.0 | 150.2 | 26.8 |
| Excess assets net of earnout | 744.3 | 744.3 | 744.3 |
| **Unfloored equity value** | **15,213.2** | **−2,198.5** | **−191.3** |

## Material assumptions and evidence

1. **Discounting and long-run growth, all outcomes.** The sourced rate inputs are in the constants line. The **3.25%** nominal perpetual growth assumption is a judgment anchored to FHWA’s 1.3% long-run combination-truck mileage growth and the Federal Reserve’s 2% longer-run inflation median. It allows modest long-run price growth on top of traffic growth. Cash is discounted annually using repeated decimal multiplication. The script checked that $121 discounted two years at 10% produces $100 before running the cases. [FHWA, 2026 VMT Forecast, Table 1](https://highways.dot.gov/media/287391#page=2), [Federal Reserve, September 2026 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)

2. **Cash and shares, all outcomes.** The starting cash bridge is $141 million cash plus $893 million short-term securities, less **$166.7 million** of estimated October–November use, yielding **$867.3 million**. The estimate allocates two-thirds of October guidance for $250 million of Q4 cash use. Exact December 1 cash, issuance and exercise proceeds were unavailable, so proceeds credited after September are **zero** as a modeling assumption. The model reserves **$100 million** of operating cash and excludes **$17 million** restricted cash from excess assets. It also excludes portfolio income and unrealized investment gains from earnings. The $23 million earnout is treated as a separate claim in A–C at its September carrying value. Research’s blended-date denominator remains fixed, including its approximation for options and RSUs. The filed description leaves uncertainty about whether any earnout shares already sit in the cover count. The model adds no earnout shares and takes no credit for possible warrant exercise proceeds. [Aurora, Q3 2026 Form 10-Q, cover, balance sheet, Notes 4–7 and October ATM amendment](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Aurora, Q3 letter, p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm)

3. **Period 1, A–C.** Nine-month actual revenue was **$6 million** and October FY2026 guidance implied about **$3 million** in Q4. The model places **$1.2 million** in December, entirely TaaS. December also carries $4 million of fixed service cost plus direct mileage cost, $70 million R&D, $15 million SG&A, $3 million physical D&A and $25 million capex. For January–November 2027, A assumes **260 TaaS and 260 DaaS** active trucks averaging **160,000 and 185,000** annualized paid miles. B uses **230 and 140** at **150,000 and 165,000**. C uses **200 TaaS** at **135,000**. The eleven-month factor is `11/12`. Period-1 revenues are higher than the $3 million latest quarterly run rate because they assume paid activation through 2027. Even A’s $114.9 million is far below management’s earlier roughly $200 million FY2027 ambition. The windows differ by one month. The operating reasons for the gap are the six-week production slip, staggered fleet activation and the absence of verified minimum-mile commitments. [Aurora, Q3 2026 Form 10-Q, statements of operations and MD&A](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Aurora, Q3 letter, pp. 8 and 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm), [Aurora, September Investor Day, fleet and financial slides](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm)

4. **Service cost, overhead and pace, A–C.** Each gross-profit row subtracts direct cost per paid mile, fixed service expense and D&A. A’s DaaS direct cost starts at **$0.65**, falls to **$0.42** as hardware, support and route density improve, and ends near **48.5% of the DaaS fee** as supply and bargaining costs rise. B starts at **$0.68**, reaches **$0.383** at period 8 and ends at **$0.407** per mile, with fees under heavier pressure. C’s direct cost falls from **$1.98** to **$1.64** in its densest corridor period and ends at **$1.72**. C still bears fuel, fleet maintenance and terminal costs. Fixed service expense starts at **$37 million, $36 million and $26 million** in A, B and C, respectively. The script prints the annual cost inputs. The three paths start from negative gross economics and a trailing **$803 million R&D / $182 million SG&A** burden. A spreads R&D over growing paid miles and eventually carries R&D of **12.6%** and SG&A of **8.9%** of revenue. B cuts overhead earlier, then spends more to maintain several OEM integrations as relative price declines. C supports a small route and validation team. In B and C, late EBIT margins benefit from the runoff of legacy amortization even as underlying service economics face pressure. Management’s 2030 ambition of roughly 60% gross margin, R&D at approximately one-seventh of revenue and 7% SG&A would imply about 39% operating margin before other items. A’s mature gross margin is about **48.4%**, and B and C retain positive operating margins with competition. Actual mature fees, support ratios, warranty loss and supplier pricing remain unverified. [Aurora, FY2025 Form 10-K, Note 2, Cost of Revenue](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm), [Aurora, September Investor Day, financial framework](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm), [AUMOVIO, Q3 2026 presentation, Gen 3](https://ir.aumovio.com/media/document/d60485f3-41f5-46cd-99e3-9b020dab0af5/assets/AUMOVIO_Analyst_Presentation_Q3_2026.pdf?disposition=inline#page=5), [ATRI, 2026 Operational Costs release](https://truckingresearch.org/2026/07/new-atri-report-details-accelerating-costs-and-low-profitability-despite-cuts/)

5. **Operating balance sheet, financing and SBC, A–C.** September operating invested capital is **$868 million**. It consists of $100 operating cash, $189 PP&E, $617 technology, $81 lease assets less $80 operating lease liabilities, and **−$39 million** of other net operating balances. The latter is $86 million of other current and long-term assets less $17 million of restricted cash and $108 million of other liabilities. Any unquantified investment embedded in those other assets receives no separate excess-asset value. The December bridge adds $50 million estimated capex, subtracts $6 million D&A and adds $4 million NWC investment, taking operating invested capital to **$916 million**. Operating leases, including those supporting facilities or fleet capacity, are operating. Rent remains in costs, with the $81/$80 right-of-use and liability pair held constant as a simplifying renewal assumption. No funded debt, financing lease, pension deficit or committed borrowing facility was established. The sponsor earnout is a nonoperating equity-linked claim outside debt. Debt, interest and net borrowing are zero. Owners absorb negative modeled cash flow at `r` without issuing new shares. SBC remains in expenses and is treated as cash-equivalent compensation in the economic equity roll. The model therefore avoids adding SBC back or charging a second full equity-settlement cost. Peak funding is a measure of **owner-equivalent** exposure and can differ from company-reported cash burn. [Aurora, Q3 2026 Form 10-Q, balance sheet and Notes 4–8](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Aurora, FY2025 Form 10-K, Note 8 and cash-flow statement](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm)

6. **Reinvestment and amortization, A–C.** The starting anchors are **$100 million trailing capex**, **$31 million D&A**, and **−$18 million** of trailing working-capital investment on the research proxy. Early capex funds production, test fleets and terminals. NWC releases diminish as accrued startup obligations are paid and the model transitions to end-period NWC of **8.0%, 6.5% and 9.0% of revenue** in A, B and C. These are judgments, with larger carrier fleet and claims requirements in C. The $617 million acquired-technology asset amortizes using revenue weights through period 9, with a partial-year weight of 0.58 in that period. C takes a **$500 million noncash impairment** and **$85 million cash resizing cost** in period 1. Its normalized net income for owner cash flow is **−$508.5 million**, with the impairment excluded and the cash expense included. B and C end with physical capex of about **4.0% and 7.6%** of revenue. A’s physical capex settles at **2.0%** and D&A at **1.8%**. The additional **$1.606 billion** terminal provision in A reconciles that relatively light physical footprint with the required economic growth investment. It represents the cash cost of incremental productive capacity, such as long-duration supplier, validation or deployment commitments. Its accounting allocation and exact composition are unverified. It is an economic capital provision, separate from the R&D already expensed, and materially exceeds what a simple extension of management’s below-1% physical capex ambition would imply. [Aurora, FY2025 Form 10-K, cash flows and Note 2, acquired technology](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm), [Aurora, September Investor Day, capital-efficiency slide](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm), [Schneider, FY2025 Form 10-K, fleet capex and working capital](https://www.sec.gov/Archives/edgar/data/1692063/000169206326000013/sndr-20251231.htm), [Mobileye, FY2025 Form 10-K, liquidity and capex uses](https://www.sec.gov/Archives/edgar/data/1910139/000110465926014300/mbly-20251227x10k.htm)

7. **Tax and past return on capital, A–C.** Historical effective tax and cash tax were approximately zero during losses. The model uses **21% federal plus 4% state**, with state tax applied to positive modeled taxable income. The federal opening NOL is **$2,016 million**, or 75% of the filed $2,688 million. The model also carries forward 75% of modeled taxable losses and limits federal NOL use to 80% of positive income. It credits **$62 million**, one-quarter of the filed $248 million federal R&D credit balance, subject to a modeled limit of 75% of pre-credit federal tax through period 10. No state NOL or credit value is recognized because vintage, nexus and utilization are unverified. These haircuts are judgments. They cannot substitute for a Section 382 ownership-change and tax-vintage analysis. A uses its modeled NOLs by period 10. B and C have $5,298 million and $2,806 million left, respectively, and their finite post-forecast benefits are modeled solely against future positive income. The perpetuity uses the fully taxed 25% rate. Aurora’s FY2025 historical operating ROIC was **−114.8%**, using the filed $901 million operating loss with zero tax benefit and average reclassified invested capital of **$785 million** ($784 million at FY2024 and $786 million at FY2025). That pre-scale result provides no evidence for a premium terminal return. [Aurora, FY2025 Form 10-K, balance sheets and Notes 4, 7 and 11](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm), [U.S. Code, 26 USC §172](https://uscode.house.gov/us/usc/119-118/t26/s172/), [U.S. Code, 26 USC §382](https://uscode.house.gov/us/usc/119-118/t26/s382/)

8. **Terminal returns and sensitivities, A–C.** The weigh handoff supports A’s integration and validation protection through period 10. It does not establish a moat beyond this model’s period 20. B and C have no qualifying terminal moat. Accordingly, **`R = r = 9.55%` and `g/R = 34.0314%`** in all three. The rate sensitivities use the shifted rate for discounting and `R`, recalculating the late reinvestment needed to reconcile to the terminal rule. The fixed-ratio sensitivity freezes each case at its pre-fade year for EBIT margin, capex/revenue, total D&A/revenue and ending NWC/revenue. B and C’s frozen reported margins include remaining legacy amortization at that date. The terminal bridge keeps the prescribed `g/R` and assigns any residual to other terminal reinvestment. The residuals are **+$930.5 million in A, +$143.5 million in B and −$7.5 million in C**. C’s negative residual is an implied capital release in the mechanical sensitivity. Base-case borrowings are already zero, so the no-borrowing sensitivity matches base. [Weigh handoff, Moats and Assumptions](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/02-weigh.md), [PowerShell model, annual balance and terminal checks](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/workings/03-model-dcf.ps1)

## Persistence

| ID | Last period and its operating margin | What the margin rests on | Moat beyond it (or none) | Return on new capital R | Benchmark or peer for R |
|---|---|---|---|---:|---|
| A | P20, 2046, **26.85%** | Predominantly DaaS, 48.4% gross margin, R&D at 12.6% and SG&A at 8.9% of revenue after pricing and support pressure | None established beyond P20 | **9.55%** | None at `r` |
| B | P10, 2036, **7.82%** | About 36.7% gross margin after competitive fee compression, with continuing multi-OEM R&D and support | None | **9.55%** | None at `r` |
| C | P10, 2036, **4.11%** | About 15.3% gross margin on selected routes, with a smaller central cost base and owned-fleet replacement expense | None | **9.55%** | None at `r` |

## Sensitivities

USD per share. Parentheses show the unfloored result where the equity floor binds.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $8.89 | $5.61 | $7.03 | $7.62, P16 |
| B | $0.00 (−$0.980) | $0.00 (−$1.036) | $0.00 (−$1.016) | $0.00 (−$1.136), P8 |
| C | $0.00 (−$0.086) | $0.00 (−$0.088) | $0.00 (−$0.088) | $0.00 (−$0.136), P8 |
| D | $0.00 | $0.00 | $0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Industrial Platform | 0.25 | $7.03 |
| B | Competitive Scale | 0.35 | $0.00 |
| C | Corridor Carrier | 0.20 | $0.00 |
| D | Capital Impairment | 0.20 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$1.76** |