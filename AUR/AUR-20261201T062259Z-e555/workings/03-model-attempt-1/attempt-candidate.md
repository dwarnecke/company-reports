**Constants — December 1, 2026 valuation | \(r = 0.0493 + 0.0462 = 0.0955\) exactly | 10-year nominal Treasury par yield 4.93% on November 30, 2026 | Damodaran U.S. implied ERP 4.62% on December 1, 2026, trailing 12 months with adjusted payout | 2,206.447857 million diluted AUR-equivalent shares | $754.0 million estimated excess assets for A–C | \(L = 0/885 = 0\%\) | nominal USD millions, except per share, per mile, percentages and truck counts.** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, NYU Stern, December 1 Equity Risk Premiums update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Outcome schedules

The probability-weighted result is **$1.31 per share**. A is the only outcome with positive common equity value after charging owners for the modeled shortfalls. B and C eventually generate positive owner cash flow, but their funding deficits outweigh the present value of the mature businesses. Those results are evidence for the refute stage. The weigh probabilities remain in force.

All sources were retrieved December 1, 2026. Forecast amounts are derived from the judgments and sourced inputs below. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T062259Z-e555/workings/03-model-dcf.ps1) contains the editable inputs and prints the schedules, including the detailed tax and depreciation rolls. Its decimal arithmetic, annual balance-sheet and growth-fade checks passed.

**Schedule key.** P1 ends December 1, 2027, and P10 ends December 1, 2036. **T** is Transportation as a Service and **D** is Driver as a Service. Both operate within Aurora’s one reportable segment. Truck counts are average active trucks. P1 counts cover January–November 2027, while P1 miles and revenue also include December 2026. Miles are paid miles in millions. **NI** is normalized net income to common after cash income taxes. **WC investment** includes changes in required cash. **Owner CF** is NI plus D&A less cash capex and WC investment. Interest, new borrowing and separately capitalized other reinvestment are zero throughout A–C. SBC stays in operating costs. Operating balance sheets include $17 million of restricted collateral in assets and zero financing debt. Displayed amounts are rounded. [Aurora FY2025 Form 10-K, Notes 2, 3 and 13](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm) · [Aurora Q3 2026 Form 10-Q, balance sheet, liquidity discussion and Note 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm)

### A — Preferred Platform · 15%

**$8.76 per share, also $8.76 unfloored.** PV of forecast owner cash flow is **$3,108.5 million**, PV of terminal value is **$15,475.8 million**, and excess assets are **$754.0 million**, giving **$19,338.3 million** of equity value. The undiscounted cumulative owner deficit peaks in P4 at **$3,865.4 million**, or **$3,111.4 million above excess assets**. This is an economic funding measure that includes SBC as an owner cost.

Gross profit turns positive in P3 as factory-fitted DaaS becomes the main product. The modeled volume begins to cover engineering and support in P5. Paid miles per truck and direct costs stabilize as production shifts from filling initial networks to adding and replacing trucks on established platforms. Acquired technology amortization ends in P9, also helping P10 reported margin. Revenue is **$4.093 billion in P5** and **$10.670 billion in P10**, **13.7% above** and **3.0% below** weigh, respectively. P10 growth is **4.8%** against **\(g = 3.25\%\)**.

| P | Trucks T / D | Paid miles T / D | Sales T / D | Revenue | Growth | Cost of revenue | R&D | SG&A | EBIT | EBIT margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 340 / 230 | 53.7 / 38.0 | 107.5 / 32.6 | 140.1 | — | 226.3 | 864.6 | 208.0 | −1,158.7 | −827.1% |
| 2 | 450 / 1,625 | 81.0 / 305.5 | 162.8 / 271.9 | 434.7 | 210.3% | 465.8 | 913.8 | 228.9 | −1,173.8 | −270.0% |
| 3 | 475 / 5,200 | 87.9 / 1,014.0 | 178.4 / 932.9 | 1,111.3 | 155.6% | 816.0 | 968.8 | 266.1 | −939.7 | −84.6% |
| 4 | 475 / 11,800 | 88.8 / 2,360.0 | 182.1 / 2,218.4 | 2,400.5 | 116.0% | 1,378.8 | 1,022.3 | 332.0 | −332.6 | −13.9% |
| 5 | 460 / 20,300 | 87.4 / 4,161.5 | 180.9 / 3,911.8 | 4,092.7 | 70.5% | 2,063.2 | 1,063.5 | 420.1 | 545.9 | 13.3% |
| 6 | 440 / 29,400 | 83.6 / 6,174.0 | 175.6 / 5,741.8 | 5,917.4 | 44.6% | 2,798.7 | 1,103.0 | 515.5 | 1,500.2 | 25.4% |
| 7 | 420 / 38,000 | 79.8 / 8,170.0 | 169.2 / 7,516.4 | 7,685.6 | 29.9% | 3,517.1 | 1,142.7 | 607.7 | 2,418.1 | 31.5% |
| 8 | 410 / 45,000 | 77.9 / 9,810.0 | 166.7 / 9,025.2 | 9,191.9 | 19.6% | 4,113.6 | 1,192.7 | 685.6 | 3,200.1 | 34.8% |
| 9 | 400 / 49,500 | 76.0 / 10,890.0 | 164.2 / 10,018.8 | 10,183.0 | 10.8% | 4,429.0 | 1,243.0 | 735.1 | 3,776.0 | 37.1% |
| 10 | 400 / 51,900 | 76.0 / 11,418.0 | 165.7 / 10,504.6 | 10,670.2 | 4.8% | 4,532.6 | 1,293.6 | 761.9 | 4,082.1 | 38.3% |

| P | SBC in costs | Cash tax | NI | D&A | Capex | WC investment | Owner CF | PV of owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 220.1 | 0.0 | −1,158.7 | 68.6 | 159.2 | −22.0 | −1,227.4 | −1,120.4 |
| 2 | 232.9 | 0.0 | −1,173.8 | 92.0 | 143.0 | 11.7 | −1,236.5 | −1,030.4 |
| 3 | 239.2 | 0.0 | −939.7 | 116.1 | 140.0 | 38.8 | −1,002.4 | −762.4 |
| 4 | 262.4 | 0.0 | −332.6 | 146.8 | 132.0 | 81.2 | −399.0 | −277.0 |
| 5 | 273.6 | 7.9 | 538.0 | 178.7 | 104.0 | 101.0 | 511.7 | 324.3 |
| 6 | 299.3 | 21.7 | 1,478.5 | 208.7 | 102.0 | 139.3 | 1,445.9 | 836.5 |
| 7 | 307.4 | 68.0 | 2,350.1 | 238.2 | 106.0 | 152.3 | 2,330.0 | 1,230.5 |
| 8 | 330.4 | 262.4 | 2,937.7 | 264.0 | 108.0 | 142.0 | 2,951.6 | 1,422.9 |
| 9 | 329.0 | 881.3 | 2,894.7 | 194.5 | 112.0 | 82.2 | 2,895.0 | 1,273.9 |
| 10 | 342.0 | 1,020.5 | 3,061.6 | 109.0 | 118.0 | 38.5 | 3,014.1 | 1,210.7 |

| P | Required cash | Net PP&E | Acquired IP | Lease asset / liability | Other net WC | Operating assets | Operating liabilities | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100.0 | 319.3 | 614.6 | 82.2 / 81.2 | −67.6 | 1,133.1 | 148.8 | 984.3 |
| 2 | 100.0 | 377.8 | 607.2 | 85.5 / 84.5 | −55.9 | 1,187.5 | 140.4 | 1,047.1 |
| 3 | 100.0 | 420.7 | 588.2 | 86.3 / 85.3 | −17.1 | 1,212.1 | 102.3 | 1,109.8 |
| 4 | 100.0 | 446.9 | 547.1 | 86.3 / 85.3 | 64.2 | 1,261.5 | 85.3 | 1,176.2 |
| 5 | 100.0 | 442.2 | 477.1 | 85.8 / 84.8 | 165.2 | 1,287.3 | 84.8 | 1,202.5 |
| 6 | 118.3 | 436.7 | 375.8 | 85.2 / 84.2 | 286.2 | 1,319.3 | 84.2 | 1,235.1 |
| 7 | 153.7 | 436.0 | 244.4 | 84.6 / 83.6 | 403.1 | 1,338.8 | 83.6 | 1,255.2 |
| 8 | 183.8 | 437.3 | 87.1 | 84.3 / 83.3 | 514.9 | 1,324.5 | 83.3 | 1,241.2 |
| 9 | 203.7 | 441.9 | 0.0 | 84.0 / 83.0 | 577.4 | 1,323.9 | 83.0 | 1,240.9 |
| 10 | 213.4 | 450.9 | 0.0 | 84.0 / 83.0 | 606.1 | 1,371.4 | 83.0 | 1,288.4 |

### B — Competitive Licensing · 35%

**$0.00 per share floored, −$0.52 unfloored.** PV of forecast owner cash flow is **−$3,461.6 million** and PV of terminal value is **$1,571.0 million**. With excess assets, unfloored equity is **−$1,136.6 million**. The cumulative owner deficit peaks in P6 at **$5,109.3 million**, or **$4,355.3 million above excess assets**. This stretches weigh’s assumption that ordinary equity remains available through the ramp. It does not establish that such financing is available.

DaaS adoption drives the volume, but competing platforms reduce fees as deals are renewed. Support costs fall with standardization. Engineering and customer integration remain substantial, delaying EBIT breakeven to P8. P7 owner cash flow turns slightly positive with the acquired-IP amortization addback. Revenue is **$1.590 billion in P5** and **$4.052 billion in P10**, **17.8% above** and **3.5% below** weigh. P10 growth is **4.3%** against **\(g = 2.75\%\)**.

| P | Trucks T / D | Paid miles T / D | Sales T / D | Revenue | Growth | Cost of revenue | R&D | SG&A | EBIT | EBIT margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 310 / 135 | 43.9 / 19.2 | 87.9 / 15.3 | 103.2 | — | 187.4 | 808.6 | 195.0 | −1,087.9 | −1,053.8% |
| 2 | 375 / 850 | 60.8 / 142.8 | 122.1 / 115.7 | 237.8 | 130.3% | 320.8 | 816.2 | 198.5 | −1,097.7 | −461.7% |
| 3 | 400 / 2,525 | 68.0 / 449.5 | 138.0 / 359.6 | 497.6 | 109.3% | 493.5 | 835.1 | 210.3 | −1,041.3 | −209.3% |
| 4 | 375 / 5,800 | 65.6 / 1,073.0 | 133.9 / 836.9 | 970.8 | 95.1% | 771.2 | 842.6 | 223.1 | −866.1 | −89.2% |
| 5 | 320 / 10,200 | 57.0 / 1,938.0 | 116.8 / 1,472.9 | 1,589.6 | 63.7% | 1,113.1 | 848.6 | 249.3 | −621.5 | −39.1% |
| 6 | 265 / 15,200 | 47.7 / 2,964.0 | 98.7 / 2,193.4 | 2,292.1 | 44.2% | 1,497.3 | 848.4 | 282.0 | −335.6 | −14.6% |
| 7 | 215 / 20,250 | 38.7 / 4,009.5 | 80.9 / 2,886.8 | 2,967.7 | 29.5% | 1,875.8 | 852.5 | 312.9 | −73.5 | −2.5% |
| 8 | 180 / 24,350 | 32.4 / 4,870.0 | 68.0 / 3,457.7 | 3,525.7 | 18.8% | 2,188.0 | 856.6 | 344.2 | 137.0 | 3.9% |
| 9 | 165 / 27,300 | 29.7 / 5,460.0 | 63.0 / 3,822.0 | 3,885.0 | 10.2% | 2,302.7 | 866.0 | 364.5 | 351.8 | 9.1% |
| 10 | 165 / 28,900 | 29.7 / 5,780.0 | 63.3 / 3,988.2 | 4,051.5 | 4.3% | 2,315.7 | 875.8 | 375.3 | 484.7 | 12.0% |

| P | SBC in costs | Cash tax | NI | D&A | Capex | WC investment | Owner CF | PV of owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 205.9 | 0.0 | −1,087.9 | 68.3 | 135.3 | −18.2 | −1,136.8 | −1,037.7 |
| 2 | 206.5 | 0.0 | −1,097.7 | 88.4 | 125.0 | 6.9 | −1,141.2 | −950.9 |
| 3 | 202.1 | 0.0 | −1,041.3 | 109.5 | 119.0 | 16.1 | −1,066.9 | −811.5 |
| 4 | 205.6 | 0.0 | −866.1 | 136.3 | 112.0 | 36.9 | −878.6 | −610.0 |
| 5 | 201.3 | 0.0 | −621.5 | 166.0 | 99.0 | 49.1 | −603.5 | −382.5 |
| 6 | 196.6 | 0.0 | −335.6 | 196.1 | 88.0 | 55.0 | −282.4 | −163.4 |
| 7 | 203.0 | 0.0 | −73.5 | 223.4 | 83.0 | 58.4 | 8.5 | 4.5 |
| 8 | 197.9 | 2.0 | 135.0 | 245.5 | 84.0 | 42.1 | 254.4 | 122.6 |
| 9 | 203.1 | 5.1 | 346.7 | 174.9 | 86.0 | 26.6 | 408.9 | 179.9 |
| 10 | 206.6 | 7.0 | 477.7 | 89.5 | 89.0 | 11.9 | 466.3 | 187.3 |

| P | Required cash | Net PP&E | Acquired IP | Lease asset / liability | Other net WC | Operating assets | Operating liabilities | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100.0 | 297.9 | 612.5 | 81.3 / 80.3 | −63.8 | 1,108.7 | 144.1 | 964.6 |
| 2 | 100.0 | 344.9 | 602.1 | 83.3 / 82.3 | −57.0 | 1,147.2 | 139.2 | 1,008.0 |
| 3 | 100.0 | 376.1 | 580.4 | 84.0 / 83.0 | −40.9 | 1,157.5 | 123.9 | 1,033.6 |
| 4 | 100.0 | 394.1 | 538.0 | 83.3 / 82.3 | −4.0 | 1,132.4 | 86.3 | 1,046.1 |
| 5 | 100.0 | 396.5 | 468.5 | 81.6 / 80.6 | 45.1 | 1,108.8 | 80.6 | 1,028.2 |
| 6 | 100.0 | 388.5 | 368.4 | 81.0 / 80.0 | 100.1 | 1,055.0 | 80.0 | 975.0 |
| 7 | 100.0 | 377.7 | 238.8 | 81.0 / 80.0 | 158.5 | 973.0 | 80.0 | 893.0 |
| 8 | 100.0 | 370.2 | 84.8 | 81.0 / 80.0 | 200.6 | 853.6 | 80.0 | 773.6 |
| 9 | 100.0 | 366.2 | 0.0 | 81.0 / 80.0 | 227.2 | 791.4 | 80.0 | 711.4 |
| 10 | 100.0 | 365.7 | 0.0 | 81.0 / 80.0 | 239.0 | 802.8 | 80.0 | 722.8 |

### C — Dedicated Freight · 20%

**$0.00 per share floored, −$0.53 unfloored.** PV of forecast owner cash flow is **−$2,184.1 million** and PV of terminal value is **$258.2 million**. With excess assets, unfloored equity is **−$1,171.9 million**. The cumulative owner deficit peaks in P7 at **$2,825.8 million**, or **$2,071.8 million above excess assets**.

Repeat routes and a smaller engineering footprint narrow losses. TaaS still carries transport and equipment costs, and gross profit only turns positive in P5. **P5 owner cash flow is −$225.0 million**, contrary to weigh’s test of a self-funding regional footprint by P5. Even with the assumed cost reset, owner cash flow first turns positive in P8. The outcome remains a going concern in the model and keeps its probability. Revenue is **$615.2 million in P5** and **$1.323 billion in P10**, **12.1% below** and **10.3% above** weigh. P10 growth is **2.4%** against **\(g = 2.50\%\)** as contracted lane additions slow.

| P | Trucks T / D | Paid miles T / D | Sales T / D | Revenue | Growth | Cost of revenue | R&D | SG&A | EBIT | EBIT margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 225 / 15 | 29.6 / 1.9 | 58.7 / 1.5 | 60.2 | — | 134.3 | 633.6 | 166.3 | −873.9 | −1,451.4% |
| 2 | 470 / 90 | 68.2 / 13.5 | 139.7 / 10.8 | 150.5 | 150.0% | 229.2 | 438.6 | 126.8 | −644.1 | −427.9% |
| 3 | 720 / 225 | 108.0 / 34.9 | 222.5 / 27.9 | 250.4 | 66.4% | 313.1 | 291.7 | 111.3 | −465.7 | −186.0% |
| 4 | 1,050 / 460 | 162.8 / 73.6 | 338.5 / 58.1 | 396.7 | 58.4% | 427.2 | 214.4 | 97.8 | −342.8 | −86.4% |
| 5 | 1,550 / 705 | 248.0 / 116.3 | 523.3 / 91.9 | 615.2 | 55.1% | 587.5 | 186.7 | 95.7 | −254.8 | −41.4% |
| 6 | 2,050 / 905 | 338.3 / 153.9 | 720.5 / 120.0 | 840.5 | 36.6% | 755.4 | 180.5 | 96.8 | −192.3 | −22.9% |
| 7 | 2,490 / 1,100 | 420.8 / 189.2 | 904.7 / 145.7 | 1,050.4 | 25.0% | 904.4 | 183.9 | 101.3 | −139.1 | −13.2% |
| 8 | 2,810 / 1,260 | 480.5 / 220.5 | 1,042.7 / 169.8 | 1,212.5 | 15.4% | 1,024.2 | 186.6 | 105.6 | −103.9 | −8.6% |
| 9 | 2,960 / 1,360 | 506.2 / 238.0 | 1,108.5 / 183.3 | 1,291.8 | 6.5% | 1,002.3 | 188.7 | 109.1 | −8.4 | −0.6% |
| 10 | 3,010 / 1,415 | 514.7 / 247.6 | 1,132.4 / 190.7 | 1,323.0 | 2.4% | 941.2 | 190.5 | 111.5 | 79.9 | 6.0% |

| P | SBC in costs | Cash tax | NI | D&A | Capex | WC investment | Owner CF | PV of owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 163.3 | 0.0 | −873.9 | 68.6 | 112.4 | −5.9 | −911.9 | −832.4 |
| 2 | 107.4 | 0.0 | −644.1 | 89.3 | 105.0 | 21.5 | −681.3 | −567.7 |
| 3 | 70.5 | 0.0 | −465.7 | 108.8 | 108.0 | 20.3 | −485.2 | −369.1 |
| 4 | 50.0 | 0.0 | −342.8 | 132.8 | 112.0 | 20.0 | −342.0 | −237.5 |
| 5 | 41.8 | 0.0 | −254.8 | 164.4 | 113.0 | 21.7 | −225.0 | −142.6 |
| 6 | 38.2 | 0.0 | −192.3 | 195.6 | 112.0 | 22.7 | −131.4 | −76.0 |
| 7 | 36.8 | 0.0 | −139.1 | 223.8 | 111.0 | 22.6 | −49.0 | −25.9 |
| 8 | 37.7 | 0.0 | −103.9 | 244.8 | 105.0 | 20.2 | 15.8 | 7.6 |
| 9 | 36.0 | 0.0 | −8.4 | 178.1 | 100.0 | 7.1 | 62.6 | 27.6 |
| 10 | 36.6 | 1.2 | 78.7 | 101.2 | 98.0 | 2.7 | 79.3 | 31.8 |

| P | Required cash | Net PP&E | Acquired IP | Lease asset / liability | Other net WC | Operating assets | Operating liabilities | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100.0 | 277.3 | 609.9 | 81.0 / 80.0 | −51.6 | 1,085.2 | 131.6 | 953.6 |
| 2 | 100.0 | 310.8 | 592.1 | 100.6 / 99.6 | −30.0 | 1,120.5 | 129.6 | 990.8 |
| 3 | 100.0 | 339.6 | 562.5 | 120.6 / 119.6 | −9.7 | 1,139.7 | 129.3 | 1,010.4 |
| 4 | 100.0 | 365.7 | 515.7 | 147.0 / 146.0 | 10.3 | 1,155.6 | 146.0 | 1,009.6 |
| 5 | 100.0 | 386.9 | 443.0 | 187.0 / 186.0 | 32.0 | 1,165.9 | 186.0 | 979.9 |
| 6 | 100.0 | 402.6 | 343.7 | 227.0 / 226.0 | 54.7 | 1,145.0 | 226.0 | 919.0 |
| 7 | 100.0 | 413.9 | 219.6 | 262.2 / 261.2 | 77.4 | 1,090.1 | 261.2 | 828.9 |
| 8 | 100.0 | 417.4 | 76.3 | 287.8 / 286.8 | 97.6 | 996.1 | 286.8 | 709.3 |
| 9 | 100.0 | 415.5 | 0.0 | 299.8 / 298.8 | 104.7 | 937.1 | 298.8 | 638.3 |
| 10 | 100.0 | 412.3 | 0.0 | 303.8 / 302.8 | 107.4 | 940.5 | 302.8 | 637.7 |

### D — Forced Restructuring · 30%

**$0.00 per share floored, −$0.010 unfloored.** I modeled a workout at the end of P2 after operating losses consume most liquid assets. The recovery inputs are judgments. The latest balance sheet anchors the asset and liability categories. Embark establishes that a distressed trucking-autonomy sale can pay common shareholders. Its transaction does not establish a price for Aurora’s IP. [Aurora Q3 2026 Form 10-Q, balance sheet and Notes 8–11](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) · [Aurora FY2025 Form 10-K, Notes 8 and 12, lease maturities and purchase commitments](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm) · [Embark, August 2, 2023 Form 8-K, merger completion and consideration](https://www.sec.gov/Archives/edgar/data/1827980/000110465923086614/tm2322401d1_8k.htm)

| Recovery at end of P2 | USDm | Input |
|---|---:|---|
| Unrestricted cash remaining | 100.0 | Assumed cash at workout |
| Restricted collateral recovered | 17.0 | September balance, with lease claims shown gross |
| PP&E proceeds | 56.6 | 25% of $226.3 million estimated valuation-date net PP&E |
| IP and business proceeds | 60.0 | Distressed-sale judgment |
| Gross recovery | 233.6 | Sum of proceeds |
| Payables and employee accruals | −100.0 | Anchored to September other current liabilities |
| Lease settlements | −55.0 | Partial settlement of $80 million September operating lease liability |
| Purchase and cancellation claims | −30.0 | Assumed residual claims outside accrued payables. Actual runoff is unknown. |
| Severance, legal and wind-down | −75.0 | Judgment for an orderly wind-down |
| Unfloored residual | **−26.4** | No surviving common recovery |

The $100 million cash estimate at workout is the cash included in the recovery. The going-concern excess-asset adjustment does not enter this waterfall.

### Terminal cash flows

The same base \(r\) applies to the explicit and terminal periods. Terminal cash flow uses the P10 operating margin, each outcome’s \(g\), and normalized 25% tax. Required investment is \(g/R\) times P11 NOPAT. It replaces the investment that would follow mechanically from the P10 tangible capex, D&A, cash and working-capital ratios. The large difference for A is a material assumption about the cost of future growth in an asset-light business. It represents the additional economic investment implied by the prescribed return, with no separate claim that this sum will be spent on a named asset. 

| ID | \(g\) | \(R\) | NOPAT reinvested | P11 revenue | P11 NOPAT / NI | P11 net investment | Net investment at P10 ratios | P11 owner CF | Terminal value at P10 | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.25% | 14.00% | 23.21% | 11,017.0 | 3,161.1 | 733.8 | 35.9 | 2,427.3 | 38,528.1 | 15,475.8 |
| B | 2.75% | 9.55% | 28.80% | 4,162.9 | 373.5 | 107.6 | 6.1 | 266.0 | 3,911.0 | 1,571.0 |
| C | 2.50% | 9.55% | 26.18% | 1,356.1 | 61.4 | 16.1 | −0.6 | 45.3 | 642.8 | 258.2 |

**Historical ROIC comparison.** Aurora earned **−100.7% in FY2024** and **−112.3% in FY2025** on average modeled operating book capital. Year-end capital was **$761 million, $800 million and $804 million** in FY2023–FY2025, using reported equity **1,985 / 1,875 / 2,140**, plus equity-settled derivative liabilities **24 / 48 / 23**, less unrestricted liquid assets **1,348 / 1,223 / 1,459** above the $100 million operating reserve. The numerators are operating losses of **$786 million and $901 million**, with no current tax benefit. This records historical development losses against book capital. The positive \(R\) values concern new investment in the mature outcomes. [Aurora FY2024 Form 10-K, consolidated balance sheets and derivative liabilities note](https://www.sec.gov/Archives/edgar/data/1828108/000182810825000028/aur-20241231.htm) · [Aurora FY2025 Form 10-K, pp. 59–60 and Note 7](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm)

## Material assumptions and evidence

- **Opening cash, operating reserve and share count, A–C.** September unrestricted liquidity was **$1,034 million**, from **$141 million cash and $893 million short-term investments**. I used two-thirds of management’s approximate **$250 million** Q4 cash use for October–November and separately estimated **$20 million** of Q4 award-tax remittances, against **$23 million** in Q3. I assigned two-thirds of that amount to October–November, with zero incremental ATM proceeds assumed because actual proceeds were undisclosed. This gives **$854 million** unrestricted as of December 1. Required cash is the greater of **$100 million** or **2% of annual revenue**. The $100 million threshold is an operating judgment informed by near-term cash use. The resulting $754 million excess is added once. Portfolio income and equity marks are excluded from forecast NI. Shares are research’s price-independent gross reference, **2,020.447857 million basic plus 109 million RSUs and 77 million options**. This is an estimate from two filing dates, uses gross options without an exercise-price offset, and excludes expired warrants and **5 million** contingent earnout shares. [Aurora Q3 2026 Form 10-Q, cover, Notes 4–7 and 10, and Liquidity](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) · [Aurora 3Q26 Shareholder Letter, p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) · [Aurora SEC filing index, November filings](https://ir.aurora.tech/sec-filings/all-sec-filings)
- **December stub and FY2027 ramp, A–C.** Q4 revenue of **$3 million** is derived from updated FY2026 guidance of **$9 million** less **$6 million** reported through September. December gets **$1.5 million** from an expected back-loaded ramp. Q4 judgments are **$12 million cost of revenue, $208 million R&D, $51 million SG&A, $55 million SBC included in costs, $9 million D&A, $9 million portfolio income, $65 million cash capex and a $10 million WC release**. These give EBIT of **−$268 million** and tie to the **$250 million** quarterly cash-use guide before award-tax remittances. September’s Q3 comparison was **$3 million revenue, $8 million cost of revenue, $203 million R&D, $49 million SG&A, $54 million SBC, $170 million operating cash use and $36 million capex**. The Q4 cost increase and capex step reflect truck builds. P1 uses December operating costs and capex plus eleven months of 2027 drivers, with the October–November cash use already reflected in opening assets. As a calendar-year check, adding an estimated December 2027 at opening-P2 TaaS activity and P1 exit DaaS counts gives FY2027 sales of roughly **$161 million A, $116 million B and $71 million C**. All fall below management’s approximate **$200 million** September illustration because installations become paid trucks gradually, with smaller carrier commitments in B and a pivot toward contracted lanes in C. Full-year gross profit turns positive later than management’s first-half 2027 run-rate target in all three cases. The sustained utilization and direct support cost required for that target remain unverified. [Aurora Q3 2026 Form 10-Q, statements of operations and cash flows](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) · [Aurora 3Q26 Shareholder Letter, pp. 8–12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) · [Aurora September 2026 Analyst & Investor Day, slides 41–43](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm)
- **Revenue drivers, A–C.** Annual revenue is active trucks × paid miles per truck × realized price. After P1, DaaS active trucks are the average of opening and closing installed trucks. P1 DaaS exits are **650 / 350 / 40** in A/B/C, widening by P10 to **52,800 / 29,300 / 1,440**. TaaS price starts near **$2** and ends at **$2.18 / $2.13 / $2.20**. DaaS price moves from **$0.86 / $0.80 / $0.80** to **$0.92 / $0.69 / $0.77**. P10 paid miles per DaaS truck are **220,000 / 200,000 / 175,000**. A grows first through successful OEM releases and then renewals. B grows through multiple competing OEM and carrier awards with progressively lower realized fees. C exceeds management’s contemplated TaaS fleet scale because the modeled pivot sells regional managed transport, supported by partner vehicles and operating leases. The mature growth assumptions of **3.25% / 2.75% / 2.50%** combine slow underlying freight-mile growth with nominal rates and limited further penetration. No P5 or P10 revenue differs from weigh by more than 25%. [Aurora September Investor Day, slides 16 and 40–45](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Aurora October Investor Presentation, pp. 29–30](https://ir.aurora.tech/_assets/_b43b1c20802e72db7dcf51238ac7febe/aurora/db/937/10070/pdf/Investor_Presentation_-_October_2026.pdf#page=29) · [Volvo Autonomous Solutions, FAQ, autonomy partners](https://www.volvoautonomoussolutions.com/en-en/faq.html) · [Aurora, Detmar commercial agreement, initial program](https://ir.aurora.tech/news-events/press-releases/detail/129/detmar-selects-aurora-to-deploy-expanded-fleet-of-autonomous-trucks-for-major-energy-producer) · [FHWA, Spring 2025 VMT forecast, Table 1](https://www.fhwa.dot.gov/policyinformation/tables/vmt/2025_vmt_forecast_sum.pdf#page=1)
- **Direct costs and overhead, A–C.** Research’s trailing costs were **$27 million cost of revenue on $7 million sales, $803 million R&D and $182 million SG&A**. Modeled direct cost includes fuel and vehicle servicing where Aurora supplies transport, and hardware access, remote support, maintenance and insurance as applicable. TaaS variable cost per mile declines from **$2.18 / $2.24 / $2.21** to **$1.57 / $1.67 / $1.43**. DaaS variable cost falls from **$1.10 / $1.14 / $1.17** to approximately **$0.37 / $0.37 / $0.47** as hardware industrializes. These costs exclude separately modeled fixed delivery overhead, D&A and acquired-IP amortization. Supplier and insurance charges are unverified. P10 fixed delivery costs are **$89 / $68 / $28 million**. P10 R&D before plant D&A is **$1,250 / $840 / $150 million**. P10 SG&A is fixed **$175 / $112 / $52 million** plus **5.5% / 6.5% / 4.5%** of sales. SBC begins near **21%** of modeled controllable R&D and SG&A and reaches **17% / 17% / 14%**, included within those budgets. Management’s published mature combination of **60% gross margin, 7% SG&A and revenue at 7× R&D** would imply **38.7% EBIT margin**, close to A’s mature margin at a later date. B yields much of the unit-cost saving to customers. C requires a reduction of the engineering scope and retains more carrier costs per dollar of revenue. [Aurora FY2025 Form 10-K, statements of operations and cash flows, Notes 2 and 5](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm) · [Aurora Q3 2026 Form 10-Q, statements of operations and cash flows](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) · [Aurora September Investor Day, slides 22 and 41–45](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Aurora October Investor Presentation, p. 21, hardware strategy](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/db/937/10070/pdf/Investor_Presentation_-_October_2026.pdf#page=21) · [ATRI, 2026 Operational Costs of Trucking, benchmark findings](https://truckingresearch.org/2026/07/new-atri-report-details-accelerating-costs-and-low-profitability-despite-cuts/)
- **Operating balance sheet and reinvestment, A–C.** The opening roll takes September PP&E **$189 million** to **$226.3 million** through two-thirds of modeled Q4 net plant investment. Acquired IP starts at **$617 million**. Other net operating assets start at **−$45.7 million**, from **31 + 55 − 17 − 100 − 8** at September plus the October–November estimated release. Opening operating equity is **$915.7 million**. Going forward, other net WC is sales times an operating WC rate less **7%** of controllable R&D and SG&A for accrued costs. Sales-based rates rise from **4.0% / 4.5% / 4.5%** to **7.0% / 8.0% / 9.5%**. Mobileye’s 30–60 day customer terms anchor credit lag. Aurora’s historical WC line also includes other accruals and does not establish a scaled trade ratio. Cash capex begins at **$159 / $135 / $112 million** and ends at **$118 / $89 / $98 million**, or **1.1% / 2.2% / 7.4%** of P10 sales, versus the **$100 million** trailing baseline. A approaches Aurora’s stated <1% DaaS goal. B retains more integration investment per dollar. C has heavier fleet investment. Werner’s FY2025 **$250.4 million gross** and **$162.7 million net** equipment spending support the higher carrier intensity. Plant D&A approximates **22%** of opening PP&E plus **10%** of current-year purchases, with a separate December stub. I allocate **60%** of plant D&A to delivery and the rest to R&D. Legacy IP amortizes in proportion to modeled sales through its remaining life, using half of P9 sales in the weighting, with the remaining balance exhausted in P9. Expensed software development and R&D remain in income. Cash acquisitions and other explicit capitalized reinvestment are zero. The balance sheet rolls equity as prior equity plus NI less owner distributions, with negative owner cash flow represented as a contribution. [Aurora Q3 2026 Form 10-Q, balance sheet, cash flows and Note 9](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) · [Aurora FY2025 Form 10-K, Note 2, PP&E, acquired technology and R&D](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm) · [Mobileye FY2025 Form 10-K, Concentration of Credit Risk](https://www.sec.gov/Archives/edgar/data/1910139/000110465926014300/mbly-20251227x10k.htm) · [Werner FY2025 Form 10-K, Cash Flows and Investing Activities](https://www.sec.gov/Archives/edgar/data/793074/000079307426000071/wern-20251231.htm)
- **Liability classification and financing, A–C.** The latest **$10 million current and $70 million long-term lease liabilities** are operating, with rent in costs. The **$17 million** restricted collateral supports operations. The model carries equal incremental lease assets and liabilities as TaaS expands, at **$0.03 million per active truck above 300** in A/B and **$0.08 million above 225** in C, with the opening $1 million difference held constant. Ordinary payables, accrued compensation, taxes, other operating balances and procurement commitments are operating. The **$23 million sponsor earnout** is contingent equity settlement outside operating capital and funded debt. Filings show no funded borrowings, material pension obligation or committed debt facility. At September, invested capital is **\(100+17+189+617+81-80-39=885\)**, giving **\(L=0\%\)**. With no funded debt and no evidenced lender commitment, forecast net borrowing and opening-debt interest are zero. Owners fund deficits through negative cash flows in the valuation. The gross diluted denominator stays fixed. [Aurora Q3 2026 Form 10-Q, balance sheet, Notes 7–11 and Liquidity](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) · [Aurora FY2025 Form 10-K, Notes 8 and 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm)
- **Tax attributes and cash rates, A–C.** Aurora reported zero income-tax expense in FY2023–FY2025 and 9M2026, with no material income-tax cash payment separately disclosed. The model uses **21% federal** plus a **4% blended incremental state rate**. FY2025 disclosed federal/state NOLs were **$2,688/$3,142 million** and research credits **$248/$63 million**. I recognize **80%/40%** of those NOLs and **50%/25%** of those credits to reflect uncertain ownership, acquired-attribute and state usability. I add **$674.75 million** estimated usable pre-valuation FY2026 federal losses, using **75% × [$727 million 9M pretax loss + two-thirds of the modeled $259 million Q4 loss including portfolio income]**. Projected federal losses are added in full and state losses at **60%**. Annual NOL use is capped at **80%** of modeled taxable income. I run legacy state NOLs down **15% annually from P3**, and state credits by **15% from P6**, reflecting initial expiry dates and unknown vintages. Federal credits follow the modeled general business credit limit and state credits offset up to half of state liability. The model approximates CAMT using the **$1 billion** average-income test, **15%** rate and **80%** financial-statement NOL limitation, with a **$2.3 billion** judgmental opening financial-statement loss balance before the FY2026 supplement. Federal losses and credits are exhausted before A’s terminal period. B and C still show modeled federal NOLs of **$7,170.0 million** and **$5,786.0 million** at P10. The normalized perpetuity does not assign a separate value to unused finite tax shields, and realizing them remains uncertain. The model does not forecast new research credits. [Aurora FY2025 Form 10-K, Note 11 and NOL risk factor](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm) · [Aurora Q3 2026 Form 10-Q, statement of operations](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) · [IRS Publication 542, Tax Rates](https://www.irs.gov/publications/p542) · [IRS Form 1120 instructions, NOL deduction](https://www.irs.gov/instructions/i1120) · [IRS Form 3800 instructions, credit limitation](https://www.irs.gov/instructions/i3800) · [IRS Form 4626 instructions, applicability and FSNOL](https://www.irs.gov/instructions/i4626)
- **Persistence and sensitivity conventions, A–C.** Only A retains weigh’s joint integration and requalification barrier past P10. DaaS supplies the great majority of its revenue, so it can carry that advantage. **14%** is a judgment about return on incremental capital, bracketed by PACCAR’s reported **13.6%** and litigation-adjusted **15.1%** FY2025 ROE. PACCAR is an integrated-vehicle benchmark. Its ROE includes financing and serves as a cross-check on the size of the premium over \(r\). B and C earn \(R=r\). The rate sensitivity changes \(R\) with \(r\) in B and C, while A keeps its benchmark \(R\). The frozen-ratio sensitivity holds P7 EBIT margin, capex/revenue, D&A/revenue and other net WC/revenue through P8–P10, and carries the frozen margin into the prescribed reinvestment formula. P7 is the last year before the final deceleration toward mature growth. Its ratios are **31.46% / 1.38% / 3.10% / 5.24%** for A, **−2.48% / 2.80% / 7.53% / 5.34%** for B and **−13.24% / 10.57% / 21.30% / 7.37%** for C. The B and C freeze retains negative EBIT margins. [PACCAR FY2025 Form 10-K, MD&A, results overview and segments](https://www.sec.gov/Archives/edgar/data/75362/000119312526057025/pcar-20251231.htm) · [Aurora FY2025 Form 10-K, Item 1, Strategic Partnerships](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm) · [Volvo Autonomous Solutions, FAQ, autonomy partners](https://www.volvoautonomoussolutions.com/en-en/faq.html)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| A | **38.3%** | **57.5%** gross margin as preferred placements retain fees and support costs spread across paid miles. R&D **12.1%**, SG&A **7.1%**, capex **1.1%**. | Joint vehicle integration and requalification costs protect repeat awards on established platforms. | **14.00%** | PACCAR FY2025 reported **13.6%** and adjusted **15.1%** ROE, used as a cross-check. [PACCAR FY2025 10-K, MD&A](https://www.sec.gov/Archives/edgar/data/75362/000119312526057025/pcar-20251231.htm) |
| B | **12.0%** | **42.8%** gross margin as qualified substitutes share the cost saving with carriers. R&D **21.6%**, SG&A **9.3%**, capex **2.2%**. | None. | **9.55%** | None |
| C | **6.0%** | **28.9%** gross margin on repeat routes with carrier costs. R&D **14.4%**, SG&A **8.4%**, capex **7.4%**. P10 capex is close to plant D&A. | None. | **9.55%** | None |

## Sensitivities

Values are floored USD per share. Parentheses show the unfloored result where the floor binds.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $11.08 | $7.11 | $8.76 | $7.35 |
| B | $0.00 (−$0.38) | $0.00 (−$0.61) | $0.00 (−$0.52) | $0.00 (−$1.56) |
| C | $0.00 (−$0.52) | $0.00 (−$0.53) | $0.00 (−$0.53) | $0.00 (−$0.96) |
| D | $0.00 (−$0.010) | $0.00 (−$0.010) | $0.00 (−$0.010) | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Preferred Platform | 0.15 | $8.76 |
| B | Competitive Licensing | 0.35 | $0.00 |
| C | Dedicated Freight | 0.20 | $0.00 |
| D | Forced Restructuring | 0.30 | $0.00 |
| **Total** | **Probability-weighted** | **1.00** | **$1.31** |