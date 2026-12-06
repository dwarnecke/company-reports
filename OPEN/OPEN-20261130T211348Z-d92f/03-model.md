**r = 0.0493 + 0.0441 = 0.0934 exactly** | 10-year nominal Treasury par yield **4.93%**, November 30, 2026 | Damodaran U.S. implied equity risk premium, trailing 12 months with adjusted payout, **4.41%**, November 1, 2026 | Valuation date **November 30, 2026** | Diluted-share proxy **957.829919 million OPEN shares** | Excess assets **$266.462 million** | **L = 698 / 759 = 0.919631093544137…** | USD millions unless otherwise stated. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column][UST], [Aswath Damodaran, Equity Risk Premiums, November 1 entry][ERP], [Opendoor, September 2026 Form 10-Q, cover, balance sheet and Notes 3, 5 and 10][Q]

## Outcome schedules and values

**Probability-weighted value is $0.522626 per OPEN share.** Underwriting Advantage contributes $0.512655 and Solvent Runoff contributes $0.009971. Disciplined Resale and Fee Pivot both reach positive owner cash flow in the projection. Their early cash requirements consume the value available to existing common, yielding negative unfloored values. All five outcomes and weights carry forward from Weigh. I found no primary-source change through the valuation date that contradicts an outcome.

The [reproducible PowerShell model](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/03-model-dcf.ps1) uses decimal arithmetic, checks a known discount calculation, and verifies the operating balance sheet in every forecast year and sensitivity. Tables show rounded figures. Each annual period ends November 30, starting in 2027. Period 1 combines December 2026 with January–November 2027. Opendoor reports one segment, so home resale and fees are modeled as revenue streams inside that segment. A fee event is a modeled brokerage, mortgage, title or settlement event. One customer can generate multiple events. [Opendoor, FY2025 Form 10-K, Note 21, Segment Reporting][K]

In the income schedules, **Sales/ops** is cash selling, marketing and operations expense. **Tech/G&A** shows cash technology and general overhead costs separately. EBIT deducts D&A from the cash-flow schedule as well as SBC. **Interest** shows property interest and corporate interest in that order. In the balance sheets, **NWC** includes minimum operating cash, homes net of matched warehouse funding, restricted operating cash and other net operating balances. Net operating assets equal NWC plus net product assets and $8 million of goodwill and net lease assets. Economic equity rolls forward with normalized net income less owner distributions, with negative distributions funded by owners at the discount rate.

### A | Disciplined Resale

**$0.0000 per share, unfloored −$0.0228.** Volume recovery spreads fixed costs and the legacy award expense falls. Net income turns positive in period 4. Competitive pressure and slower inventory turns after period 6 reduce the cash benefit. The present value of the ten-year owner cash flows is negative $659.8 million.

| Period | Homes sold | Home revenue | Fee events | Fee revenue | Gross profit home / fee | Sales/ops | Tech / G&A | SBC | EBIT / margin | Interest property / corporate | Cash tax | Net to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,375 | 4,607.5 | 12,083 | 29.2 | 339.1 / 15.2 | 301.3 | 56.1 / 71.5 | 277.5 | −378.2 / −8.16% | 174.3 / 8.5 | 1.0 | −562.1 |
| 2 | 14,500 | 5,466.5 | 13,500 | 33.8 | 464.7 / 17.9 | 314.5 | 54 / 68 | 230 | −207.9 / −3.78% | 108.9 / 7.1 | 1.0 | −324.9 |
| 3 | 16,500 | 6,336.0 | 15,900 | 40.5 | 570.2 / 21.9 | 332.9 | 53 / 67 | 100 | 14.2 / 0.22% | 105.2 / 7.3 | 1.0 | −99.3 |
| 4 | 18,200 | 7,134.4 | 17,700 | 46.0 | 670.6 / 25.3 | 346.4 | 53 / 69 | 46 | 155.6 / 2.17% | 108.7 / 21.1 | 2.1 | 23.7 |
| 5 | 19,500 | 7,800.0 | 19,300 | 52.1 | 756.6 / 29.2 | 355.4 | 54 / 73 | 45 | 231.4 / 2.95% | 112.2 / 50.2 | 5.5 | 63.4 |
| 6 | 20,750 | 8,466.0 | 20,600 | 57.7 | 833.9 / 32.9 | 373.2 | 55 / 77 | 46 | 287.6 / 3.37% | 114.2 / 52.6 | 9.7 | 111.1 |
| 7 | 21,600 | 9,007.2 | 21,900 | 62.4 | 873.7 / 35.6 | 401.6 | 56 / 80 | 48 | 294.7 / 3.25% | 112.7 / 53.4 | 10.3 | 118.2 |
| 8 | 22,200 | 9,457.2 | 22,900 | 66.4 | 903.2 / 37.9 | 431.2 | 56 / 83 | 50 | 290.8 / 3.05% | 122.6 / 53.4 | 9.2 | 105.5 |
| 9 | 22,600 | 9,831.0 | 23,700 | 71.1 | 924.1 / 40.5 | 453.4 | 57 / 86 | 52 | 285.3 / 2.88% | 131.2 / 53.4 | 8.1 | 92.6 |
| 10 | 22,900 | 10,167.6 | 24,200 | 73.8 | 945.6 / 42.1 | 474.0 | 58 / 89 | 55 | 279.7 / 2.73% | 140.7 / 53.4 | 6.9 | 78.7 |

| Period | D&A | Capex | ΔNWC | Net investment | Net financing | Owner cash flow | PV | Ending usable NOL pool |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26.2 | 16.9 | −121.5 | −130.8 | −122.2 | −553.6 | −506.3 | 430.5 |
| 2 | 24 | 23 | 23.1 | 22.1 | 20.3 | −326.7 | −273.3 | 592.5 |
| 3 | 25 | 27 | 27.6 | 29.6 | 27.2 | −101.7 | −77.8 | 641.7 |
| 4 | 26 | 29 | 30.2 | 33.2 | 30.5 | 21.0 | 14.7 | 621.9 |
| 5 | 27 | 31 | 30.8 | 34.8 | 32.0 | 60.6 | 38.8 | 568.9 |
| 6 | 28 | 34 | 13.7 | 19.7 | 10.1 | 101.5 | 59.4 | 476.2 |
| 7 | 29 | 35 | 44.2 | 50.2 | 0.0 | 68.0 | 36.4 | 377.5 |
| 8 | 30 | 36 | 68.0 | 74.0 | 0.0 | 31.6 | 15.4 | 289.3 |
| 9 | 31 | 37 | 45.6 | 51.6 | 0.0 | 41.0 | 18.3 | 212.0 |
| 10 | 32 | 38 | 37.2 | 43.2 | 0.0 | 35.5 | 14.5 | 146.3 |

| Period | Homes | Warehouse | Restricted cash | Other NWC | Operating cash | NWC | Net product assets | Net operating assets | Corporate debt | Economic equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,801.0 | 1,512.9 | 60.5 | −41.9 | 450 | 756.8 | 18.8 | 783.6 | 591.8 | 191.8 |
| 2 | 1,781.5 | 1,460.8 | 58.4 | −49.2 | 450 | 779.9 | 17.8 | 805.7 | 612.1 | 193.6 |
| 3 | 1,864.0 | 1,509.8 | 60.4 | −57.0 | 450 | 807.5 | 19.8 | 835.3 | 639.3 | 196.0 |
| 4 | 1,948.0 | 1,558.4 | 62.3 | −64.2 | 450 | 837.7 | 22.8 | 868.5 | 669.8 | 198.6 |
| 5 | 2,006.9 | 1,585.4 | 63.4 | −66.3 | 450 | 868.6 | 26.8 | 903.3 | 701.9 | 201.4 |
| 6 | 2,007.3 | 1,565.7 | 62.6 | −72.0 | 450 | 882.3 | 32.8 | 923.0 | 712.0 | 211.0 |
| 7 | 2,183.8 | 1,703.4 | 68.1 | −72.1 | 450 | 926.5 | 38.8 | 973.3 | 712.0 | 261.3 |
| 8 | 2,367.0 | 1,822.6 | 72.9 | −72.8 | 450 | 994.5 | 44.8 | 1,047.2 | 712.0 | 335.2 |
| 9 | 2,537.9 | 1,954.1 | 78.2 | −71.8 | 450 | 1,040.1 | 50.8 | 1,098.9 | 712.0 | 386.9 |
| 10 | 2,678.2 | 2,062.2 | 82.5 | −71.2 | 450 | 1,077.3 | 56.8 | 1,142.0 | 712.0 | 430.0 |

### B | Underwriting Advantage

**$3.4177 per share, also unfloored.** Better selection, repair estimates and resale timing improve both volume and contribution. The model retains an advantage after competitive fade. Growing inventory eventually reaches the warehouse commitment cap, which increases owner-funded reinvestment in periods 9 and 10. Terminal value supplies $2,401.6 million of the $3,273.6 million equity value.

| Period | Homes sold | Home revenue | Fee events | Fee revenue | Gross profit home / fee | Sales/ops | Tech / G&A | SBC | EBIT / margin | Interest property / corporate | Cash tax | Net to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,108 | 4,880.3 | 13,000 | 31.4 | 378.0 / 16.3 | 314.1 | 57.9 / 73.3 | 277.5 | −354.7 / −7.22% | 169.5 / 8.5 | 1.0 | −533.7 |
| 2 | 18,000 | 6,786.0 | 15,800 | 39.5 | 631.1 / 21.3 | 376.6 | 59 / 74 | 235 | −117.2 / −1.72% | 106.3 / 7.1 | 1.0 | −231.6 |
| 3 | 22,300 | 8,563.2 | 19,900 | 50.7 | 864.9 / 27.9 | 415.3 | 65 / 80 | 105 | 199.4 / 2.32% | 113.6 / 7.5 | 6.3 | 72.0 |
| 4 | 26,000 | 10,192.0 | 23,700 | 62.8 | 1,100.7 / 35.2 | 453.8 | 72 / 88 | 52 | 437.1 / 4.26% | 121.1 / 19.8 | 23.8 | 272.4 |
| 5 | 29,200 | 11,680.0 | 27,000 | 74.3 | 1,319.8 / 42.3 | 479.4 | 81 / 95 | 61 | 607.8 / 5.17% | 125.7 / 48.6 | 62.9 | 370.5 |
| 6 | 31,500 | 12,852.0 | 29,500 | 84.1 | 1,490.8 / 48.8 | 508.4 | 88 / 103 | 68 | 728.2 / 5.63% | 135.2 / 49.8 | 123.9 | 419.3 |
| 7 | 33,300 | 13,886.1 | 31,800 | 93.8 | 1,596.9 / 54.4 | 556.5 | 95 / 111 | 75 | 765.8 / 5.48% | 141.2 / 49.8 | 136.8 | 438.0 |
| 8 | 34,500 | 14,697.0 | 33,400 | 100.2 | 1,660.8 / 58.1 | 596.4 | 100 / 121 | 82 | 768.5 / 5.19% | 152.7 / 49.8 | 136.7 | 429.2 |
| 9 | 35,400 | 15,399.0 | 34,600 | 105.5 | 1,724.7 / 61.2 | 640.3 | 105 / 133 | 89 | 765.6 / 4.94% | 164.0 / 49.8 | 133.3 | 418.4 |
| 10 | 36,200 | 16,072.8 | 35,800 | 111.0 | 1,768.0 / 64.4 | 684.5 | 110 / 145 | 97 | 740.9 / 4.58% | 171.5 / 49.8 | 125.5 | 394.0 |

| Period | D&A | Capex | ΔNWC | Net investment | Net financing | Owner cash flow | PV | Ending usable NOL pool |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26.2 | 19.7 | −122.8 | −129.3 | −120.9 | −525.3 | −480.5 | 416.4 |
| 2 | 25 | 26 | 30.9 | 31.9 | 29.3 | −234.2 | −195.9 | 531.7 |
| 3 | 28 | 34 | 35.4 | 41.4 | 38.0 | 68.7 | 52.6 | 471.5 |
| 4 | 33 | 41 | 29.5 | 37.5 | 34.5 | 269.4 | 188.5 | 244.0 |
| 5 | 38 | 48 | 18.0 | 28.0 | 17.1 | 359.6 | 230.1 | 45.0 |
| 6 | 44 | 55 | 12.4 | 23.4 | 0.0 | 395.9 | 231.7 | 10.0 |
| 7 | 48 | 59 | 76.0 | 87.0 | 0.0 | 351.0 | 187.9 | 0.0 |
| 8 | 51 | 62 | 46.8 | 57.8 | 0.0 | 371.4 | 181.8 | 0.0 |
| 9 | 53 | 65 | 117.2 | 129.2 | 0.0 | 289.2 | 129.5 | 0.0 |
| 10 | 55 | 67 | 186.9 | 198.9 | 0.0 | 195.1 | 79.9 | 0.0 |

| Period | Homes | Warehouse | Restricted cash | Other NWC | Operating cash | NWC | Net product assets | Net operating assets | Corporate debt | Economic equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,808.2 | 1,518.9 | 60.8 | −44.5 | 450 | 755.5 | 21.5 | 785.0 | 593.1 | 191.9 |
| 2 | 1,956.1 | 1,623.5 | 64.9 | −61.1 | 450 | 786.4 | 22.5 | 816.9 | 622.4 | 194.5 |
| 3 | 2,109.1 | 1,729.5 | 69.2 | −77.1 | 450 | 821.8 | 28.5 | 858.3 | 660.4 | 197.8 |
| 4 | 2,216.8 | 1,795.6 | 71.8 | −91.7 | 450 | 851.3 | 36.5 | 895.8 | 694.9 | 200.8 |
| 5 | 2,384.3 | 1,931.2 | 77.2 | −111.0 | 450 | 869.3 | 46.5 | 923.8 | 712.0 | 211.8 |
| 6 | 2,490.1 | 2,017.0 | 80.7 | −122.1 | 450 | 881.7 | 57.5 | 947.2 | 712.0 | 235.2 |
| 7 | 2,727.2 | 2,181.8 | 87.3 | −125.0 | 450 | 957.7 | 68.5 | 1,034.2 | 712.0 | 322.2 |
| 8 | 2,928.7 | 2,343.0 | 93.7 | −124.9 | 450 | 1,004.5 | 79.5 | 1,092.0 | 712.0 | 380.0 |
| 9 | 3,147.0 | 2,450.0 | 98.0 | −123.2 | 450 | 1,121.8 | 91.5 | 1,221.3 | 712.0 | 509.3 |
| 10 | 3,331.3 | 2,450.0 | 98.0 | −120.5 | 450 | 1,308.7 | 103.5 | 1,420.2 | 712.0 | 708.2 |

### C | Fee Pivot

**$0.0000 per share, unfloored −$0.6549.** Fees reach $732.9 million of period-10 revenue and the business generates positive owner cash flow from period 6. Inventory runoff releases cash, much of which goes to creditors. Lost resale contribution, legacy compensation and building the new services produce a negative $1,091.7 million present value of forecast owner cash flows.

| Period | Homes sold | Home revenue | Fee events | Fee revenue | Gross profit home / fee | Sales/ops | Tech / G&A | SBC | EBIT / margin | Interest property / corporate | Cash tax | Net to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8,708 | 3,220.1 | 26,750 | 74.3 | 144.6 / 34.5 | 224.5 | 58.8 / 88.0 | 277.5 | −493.2 / −14.97% | 181.6 / 8.5 | 1.0 | −684.3 |
| 2 | 4,500 | 1,683.0 | 53,000 | 153.7 | 89.2 / 73.8 | 113.0 | 62 / 85 | 235 | −351.0 / −19.11% | 62.3 / 5.4 | 1.0 | −419.8 |
| 3 | 2,200 | 836.0 | 78,000 | 234.0 | 55.2 / 117.0 | 67.7 | 66 / 82 | 95 | −154.5 / −14.44% | 28.1 / 3.5 | 1.0 | −187.2 |
| 4 | 1,200 | 466.8 | 106,000 | 328.6 | 35.0 / 170.9 | 56.7 | 73 / 84 | 37 | −59.8 / −7.52% | 11.8 / 7.3 | 1.0 | −79.9 |
| 5 | 950 | 378.1 | 135,000 | 432.0 | 29.9 / 233.3 | 61.7 | 81 / 88 | 38 | −20.6 / −2.54% | 6.3 / 12.1 | 1.0 | −39.9 |
| 6 | 850 | 346.0 | 161,000 | 528.1 | 28.4 / 295.7 | 69.1 | 84 / 91 | 40 | 24.0 / 2.75% | 4.9 / 10.0 | 1.0 | 8.1 |
| 7 | 825 | 343.2 | 180,000 | 601.2 | 28.1 / 330.7 | 76.3 | 88 / 94 | 42 | 41.6 / 4.40% | 4.3 / 9.5 | 2.2 | 25.6 |
| 8 | 800 | 340.0 | 194,000 | 657.7 | 27.9 / 355.1 | 82.1 | 91 / 97 | 45 | 50.9 / 5.10% | 4.2 / 10.2 | 2.9 | 33.6 |
| 9 | 775 | 336.4 | 204,000 | 701.8 | 27.6 / 375.4 | 86.3 | 93 / 100 | 48 | 57.7 / 5.56% | 4.2 / 10.8 | 3.4 | 39.4 |
| 10 | 750 | 332.3 | 210,000 | 732.9 | 27.2 / 388.4 | 89.6 | 95 / 103 | 51 | 59.1 / 5.55% | 4.1 / 11.3 | 3.5 | 40.2 |

| Period | D&A | Capex | ΔNWC | Net investment | Net financing | Owner cash flow | PV | Ending usable NOL pool |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23.4 | 17.8 | −275.4 | −281.0 | −260.4 | −663.8 | −607.1 | 491.7 |
| 2 | 19 | 17 | −170.5 | −172.5 | −158.6 | −405.9 | −339.5 | 701.1 |
| 3 | 16 | 17 | −112.8 | −111.8 | −102.9 | −178.2 | −136.3 | 794.1 |
| 4 | 15 | 17 | −56.5 | −54.5 | −50.2 | −75.5 | −52.8 | 833.6 |
| 5 | 15 | 18 | −29.0 | −26.0 | −23.9 | −37.8 | −24.2 | 853.0 |
| 6 | 16 | 20 | −11.3 | −7.3 | −6.7 | 8.7 | 5.1 | 846.0 |
| 7 | 17 | 21 | 5.0 | 9.0 | 8.3 | 24.8 | 13.3 | 824.7 |
| 8 | 17 | 21 | 3.5 | 7.5 | 6.9 | 33.0 | 16.2 | 796.6 |
| 9 | 18 | 22 | 2.9 | 6.9 | 6.3 | 38.8 | 17.4 | 763.7 |
| 10 | 18 | 22 | 1.5 | 5.5 | 5.0 | 39.8 | 16.3 | 730.2 |

| Period | Homes | Warehouse | Restricted cash | Other NWC | Operating cash | NWC | Net product assets | Net operating assets | Corporate debt | Economic equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,025.8 | 830.9 | 33.2 | −25.2 | 400 | 602.9 | 22.4 | 633.4 | 453.6 | 179.8 |
| 2 | 480.3 | 374.7 | 15.0 | −8.2 | 320 | 432.4 | 20.4 | 460.8 | 295.0 | 165.9 |
| 3 | 207.5 | 157.7 | 6.3 | 3.5 | 260 | 319.6 | 21.4 | 349.0 | 192.1 | 156.9 |
| 4 | 111.2 | 83.4 | 3.3 | 11.9 | 220 | 263.0 | 23.4 | 294.5 | 141.9 | 152.5 |
| 5 | 87.8 | 65.0 | 2.6 | 18.6 | 190 | 234.0 | 26.4 | 268.5 | 118.0 | 150.4 |
| 6 | 78.3 | 57.2 | 2.3 | 24.3 | 175 | 222.8 | 30.4 | 261.2 | 111.4 | 149.8 |
| 7 | 77.7 | 55.9 | 2.2 | 28.8 | 175 | 227.8 | 34.4 | 270.2 | 119.6 | 150.6 |
| 8 | 77.0 | 55.4 | 2.2 | 32.5 | 175 | 231.2 | 38.4 | 277.6 | 126.5 | 151.2 |
| 9 | 76.1 | 54.8 | 2.2 | 35.6 | 175 | 234.1 | 42.4 | 284.5 | 132.8 | 151.7 |
| 10 | 75.2 | 54.1 | 2.2 | 37.3 | 175 | 235.5 | 46.4 | 290.0 | 137.8 | 152.2 |

### Going-concern terminal and equity bridge

Period-11 EBIT grows at 2.50% with period-10’s margin. Interest is charged on opening balances at mature rates. NOPAT deducts property interest because the funding is tied to the home asset. Net income also deducts corporate interest and uses the normalized tax rate. Net reinvestment is `g / R × NOPAT`. The terminal owner cash flow deducts that investment and includes `L × net investment` in corporate borrowing. The explicit forecast limits corporate debt to the face amount available for refinancing. The prescribed terminal formula therefore assumes some renewed incremental corporate funding in perpetuity, a material assumption tested by removing new borrowing.

| Derived item | A | B | C |
|---|---:|---:|---:|
| Period-10 revenue growth | 3.43% | 4.38% | 2.60% |
| Period-11 revenue | 10,497.45 | 16,588.37 | 1,091.78 |
| Period-11 EBIT | 286.67 | 759.41 | 60.59 |
| Property / corporate interest | 148.48 / 53.40 | 171.50 / 49.84 | 4.06 / 11.71 |
| Cash tax at normalized rate | 20.49 | 130.00 | 10.83 |
| Period-11 NOPAT | 104.80 | 445.87 | 42.87 |
| Period-11 net income to common | 64.30 | 408.07 | 33.99 |
| Discount rate `r` | 9.34% | 9.34% | 9.34% |
| Return on new capital `R` | 9.34% | 13.00% | 9.34% |
| NOPAT reinvestment `g / R` | 26.77% | 19.23% | 26.77% |
| Period-11 net investment | 28.05 | 85.74 | 11.48 |
| Period-11 corporate borrowing | 25.80 | 78.85 | 10.55 |
| Period-11 owner cash flow | 62.05 | 401.18 | 33.06 |
| Terminal value at period 10 | 907.16 | 5,865.20 | 483.41 |
| PV of periods 1–10 | −659.76 | 605.56 | −1,091.71 |
| PV of terminal value | 371.44 | 2,401.55 | 197.93 |
| Excess assets | 266.46 | 266.46 | 266.46 |
| Equity before floor | −21.85 | 3,273.57 | −627.31 |
| Unfloored per share | −$0.0228 | $3.4177 | −$0.6549 |
| Floored per share | **$0.0000** | **$3.4177** | **$0.0000** |

### D | Financial Restructuring and E | Solvent Runoff

**D recovers zero**, with an unfloored equivalent of **−$0.1534 per share**. The modeled property estate has a shortfall and the corporate estate has no residual after senior claims. **E recovers $0.1994 per share**, before and after the floor. A paced sale pays the property claims and leaves a residual after corporate claims. The exit waterfall includes operating cash and investments as estate assets. Recovery is discounted to the valuation date once.

| Waterfall | D | E |
|---|---:|---:|
| Property-vehicle proceeds including restricted cash | 2,429.90 | 2,821.55 |
| Property-vehicle debt, accruals and exit costs | 2,562.33 | 2,539.33 |
| Property-vehicle residual before floor | −132.43 | 282.22 |
| Residual released to corporate estate | 0.00 | 282.22 |
| Unrestricted cash proxy available to corporate estate | 672.66 | 672.66 |
| Other corporate realizations | 46.69 | 88.48 |
| Corporate face debt, other claims and exit costs | 880.00 | 815.00 |
| Unfloored common residual at settlement | −160.65 | 228.36 |
| Settlement period | 1 | 2 |
| Unfloored PV per share | −$0.1534 | $0.1994 |
| Floored PV per share | **$0.0000** | **$0.1994** |

## Material assumptions and evidence

All links were retrieved November 30, 2026. Company filings establish historical results and funding terms. The forward operating, tax, liquidity and recovery inputs are model judgments. The script gives the exact annual inputs behind the rounded schedules.

| Assumption | Outcomes | Value and evidence |
|---|---|---|
| Opening cash and period-1 bridge | All for opening balances, A–C for period 1 | Q4 2026 is modeled at **$1,050 million of revenue**, comprising $1,035 million from 2,750 home sales and $15 million from 6,000 fee events. That is 42.7% above the sourced $736 million in Q4 2025, consistent with management’s at-least-40% guide. Home and fee gross margins of 4.4% and 52%, cash sales/tech/G&A of $92/$17/$22 million and $90 million of SBC produce a $77.66 million cash EBITDA proxy loss, within guidance for adjusted EBITDA loss of $70–85 million. The company’s adjustments include timing differences for inventory marks, so the proxy is approximate. The model uses $7 million of D&A and $4 million of capex. Two-thirds of Q4 is assigned to October–November because a monthly balance sheet is unavailable. The quarter’s $233 million modeled net investment includes $312 million of additional homes, $86 million of matched funding, $12 million of additional restricted cash, a $2 million release of other working capital and capex less D&A of −$3 million. Opening cash goes from filed $910 million to estimated **$672.662 million**, using two-thirds of a $356.007 million quarter cash use. The bridge includes $6 million of estimated Q4 interest income and uses cash SBC treatment only for the pre-valuation cash bridge. No settled ATM proceeds were verified. [Opendoor Q3 earnings exhibit, Guide Posts and quarterly statements][EARN], [Opendoor Q3 Form 10-Q, pp. 3–9, 32–47 and Note 19][Q], [November ATM prospectus, Plan of Distribution][ATM] |
| November operating balance and excess assets | A–C | Opening homes **$2,776 million**, matched warehouse **$2,421.333 million**, restricted operating cash **$106 million**, other NWC **−$32.333 million**, operating cash **$450 million**, and product assets **$28 million**, plus **$8 million** goodwill/net leases, yield **$914.333 million** of net operating assets. Opening corporate funding claims are $712 million of note face plus $2 million of accrued interest. Opening operating equity is $200.333 million. The $450 million reserve is a judgment for payroll, cash burn and acquisition equity. This leaves **$222.662 million** of unrestricted excess cash. Realizable value of **$43.8 million** is allowed for private investments at 60% of the $73 million reported carrying amount, since these interests lack a readily observable exit value. Income on cash and private holdings is excluded from post-date forecasts. Parent access to consolidated unrestricted cash remains uncertain. [Opendoor Q3 Form 10-Q, balance sheet, Notes 3–5 and liquidity covenants][Q] |
| Shares and owner contributions | All | Hold **957.829919 million** fixed, from 930.238919 million October common shares plus the September service-RSU proxy of 27.591 million. It is a gross, mixed-date proxy. The 10-Q and ATM prospectus report different award totals and the extent of subsequent issuance is unverified. Expired public warrants receive zero future shares. Convertibles are modeled as debt refinanced at face with no assumed conversion. Performance awards and other grants have no added share count here. Reported SBC is charged as a cash-equivalent economic cost after the valuation date, with no addback or change to the share count. [Opendoor Q3 Form 10-Q, cover and Notes 5 and 9–13][Q], [November ATM prospectus, The Offering and Dilution][ATM], [OCC, Information Memo 60275, November warrant expiration][OCC] |
| Sales volume and unit revenue | A–C | Calendar 2027 starts at **12,500 / 13,300 / 8,500** principal sales for A/B/C at **$372k / $372k / $369k** per home. That uses a modest step from Q3’s 2,728 quarterly resales for A/B, supported by the inventory entering the year and moderated by weaker resale clearance. C clears existing inventory with lower subsequent buying and a slightly lower initial price. A reaches **22,900** sales as the owned-home funnel expands and then slows. B reaches **36,200** through higher conversion and faster turns, still below the **39,183** sales Opendoor achieved in FY2022. C reaches **750** annual principal sales as the fee channel grows. End prices are **$444k / $444k / $443k**, reflecting nominal appreciation and mix with no B price premium. Calendar 2027 fee-event assumptions are **11,000 / 12,000 / 27,000** at **$2,400 / $2,400 / $2,800** each. By period 10 they reach **24,200 / 35,800 / 210,000** at **$3,050 / $3,100 / $3,490**. C requires large adoption of independent services. Its event count blends multiple products, and company disclosures give no comparable standalone fee volume or receipt. Zillow demonstrates the channel at scale and Offerpad demonstrates the fee mechanics at much smaller scale. [Opendoor Q3 Form 10-Q, pp. 32–42][Q], [Opendoor FY2022 Form 10-K, MD&A key metrics][K22], [Opendoor listing product terms][LIST], [Opendoor Home Loans, September release][LOANS], [Offerpad Q3 Form 10-Q, Cash Offer Marketplace][OPAD], [Zillow Q3 2026 results, Residential and Mortgages][Z] |
| Gross margin and operating expense | A–C | Calendar 2027 home gross margins are **7.6% / 8.0% / 4.5%**, versus Opendoor’s Q3 2026 reported gross margin of 3.7%, cohort-adjusted gross margin of 7.8% and FY2024 reported gross margin of 8.4%. A assumes the weak carry-in cohort clears and reaches **9.85%** by period 6, fading to **9.3%**. B assumes a larger reduction in buy and repair errors, reaching **11.6%** and fading to **11.0%**. C clears homes at low margins and retains selected purchases at **8.2%**. Fee gross margins move from **52% / 52% / 46%** to **57% / 58% / 53%**. The fee estimates allow delivery costs higher than the broad, high-margin Offerpad marketplace comparison. Cash home sales and operations expense falls from **6.3% / 6.2% / 6.5%** of home revenue to **4.6% / 4.2% / 4.9%** through lower carry, simpler assessments and operating leverage. Fee selling costs are **8.5% / 8.5% / 10%**. Technology and G&A retain the staffing, compliance and platform cost required in each outcome. The dollar schedules show the resulting annual margins. Periods 7–10 allow competitive margin and cost pressure after the main efficiency gains. Historical margins offer limited support for sustaining B’s upper range, making realized comparative underwriting results a necessary condition. [Opendoor Q3 Form 10-Q, pp. 34–42 and Note 15][Q], [Opendoor FY2025 Form 10-K, MD&A non-GAAP reconciliations and statements of operations][K], [Opendoor Q3 earnings exhibit, Management Objectives][EARN], [Offerpad Q3 Form 10-Q, Segment Reporting and MD&A][OPAD] |
| Compensation | A–C | Calendar 2027 SBC is **$270 million** in all three cases. Periods 2 and 3 carry **$230–235 million** and **$95–105 million**, then normalize to recurring compensation for each operating footprint, ending at **$55 / $97 / $51 million**. The forecast reflects the sourced $466 million unrecognized market-award cost over 2.2 weighted-average years and $106 million ordinary award cost over 2.4 years at September 30. The normalization allows for new grants. CEO make-whole and debt-extinguishment items are excluded from forecast earnings. [Opendoor Q3 Form 10-Q, Notes 5 and 10 and MD&A reconciliation][Q] |
| Reinvestment | A–C | Home inventory equals annual home cost of revenue times modeled days divided by 365. Inventory days move from **153 / 145 / 125** in period 1 to **106 / 85 / 90** in period 10. A and B achieve their fastest turns by period 6, followed by slower clearance in the fade. Forecast senior and mezzanine funding is netted against eligible home inventory, with advances from **84% / 84% / 81%** initially to **77% / 80% / 72%** at period 10, subject to the commitment cap. Restricted cash equals **4%** of warehouse draws. Other NWC is **−0.9%** of home revenue initially, ending at **−0.7% / −0.75% / −0.9%**. C additionally holds **4.0%–5.5%** of fee revenue in other net working capital for funding, receivables and settlement timing. C releases operating cash from **$450 million** opening to **$175 million** by period 6. Period-10 capex and D&A are **$38/$32 million**, **$67/$55 million**, and **$22/$18 million**. The A/B capex ratios of **0.37%/0.41%** of revenue sit near recent software-led cash capex. C retains substantial platform spending despite losing gross home resale revenue. Other reinvestment is zero in every forecast year. Doma was already purchased, and future fee product investment is in capex and cash operating expenses. [Opendoor Q3 Form 10-Q, cash flows, Notes 5 and 16 and pp. 34 and 45–47][Q], [Opendoor FY2025 Form 10-K, capex and internally developed software][K], [Offerpad Q3 Form 10-Q, Real Estate Inventory Financing and Ancillary Products][OPAD], [Zillow FY2022 Form 10-K, mortgage warehouse facilities][Z22] |
| Liability classification and funding | A–C | Property warehouse and matched mortgage loan funding are operating liabilities against their assets. The model carries the net mortgage funding exposure in other NWC. Trade and accrued operating liabilities, the **$4 million** property interest accrual and operating leases are operating. The **$2 million** corporate accrual is a financing claim paid in period 1. Equipment finance leases are financing in principle and immaterial in the filing. No separate pension liability is disclosed. The remaining **$1 million** other liability is modeled as operating. September invested capital is **$698 million** book debt plus **$2 million** corporate accrued interest plus **$592 million** book equity less **$460 million** excess cash at September and **$73 million** private investment carrying value. The borrowing ratio uses interest-bearing debt of $698 million over **$759 million** invested capital. Property draws are limited to **$2,450 million**, using the disclosed $2,100 million committed senior amount after the new facilities and $350 million of mezzanine commitment, still subject to collateral tests. Corporate debt follows `L × net investment` subject to zero and the **$712 million** existing face amount. Net releases pay down debt. Post-2030 refinancing rates are judgmental **7.5% / 7.0% / 8.5%**, with blended period-4 rates of **3.3% / 3.0% / 3.8%** and a **1.2%** legacy rate in periods 1–3. Property rates are **7.2% / 7.0% / 7.5%** on opening draws, consistent with the relative weight of disclosed senior and costlier mezzanine facilities. The model assumes maturing committed funding is renewed to support the stated draws. [Opendoor Q3 Form 10-Q, balance sheet, Notes 4–5 and 19, pp. 45–47][Q], [Opendoor FY2025 Form 10-K, Note 8, Leases][K] |
| Cash taxes | A–C | Use **21% federal** and judgmental **4% state** with federal deductibility, giving **24.16%** combined. FY2025 cash taxes were immaterial, and FY2024 and FY2023 current provisions were $1 million each. Nine-month 2026 provision was $1 million and the reported effective rate was −0.09% on a pretax loss. Forecast cash tax has a **$1 million** annual minimum. Of filed federal and state loss carryforwards of **$3.0 billion / $2.4 billion**, allow **$150 million** of usable legacy federal NOLs subject to a judgmental **$35 million** annual ownership-change cap. For projected losses, recognize 50% of modeled pretax losses as incremental usable federal NOLs to allow for SBC timing and other book-tax differences. Federal use is limited to **80%** of taxable income after state tax. The model gives state NOLs, credits and unused NOLs after period 10 zero incremental value because usable schedules and ownership-change limits are unverified. This is particularly conservative for C. [Opendoor FY2025 Form 10-K, Note 14, Income Taxes][K], [Opendoor Q3 Form 10-Q, Note 12, Income Taxes][Q], [U.S. Code, Title 26, §11][TAX] |
| Growth and terminal return | A–C | **2.50% nominal perpetual growth** assumes roughly mature price growth with limited real unit or fee growth. Period-10 rates are within two percentage points. A/C reinvest at `R = r`, and B uses **13.00%** because its protected underwriting economics apply to the dominant revenue stream. For an external bound, NVR’s FY2025 homebuilding pretax profit of $1,609.883 million less $84.158 million corporate interest income, taxed at 24.16% and divided by $6,118.959 million average consolidated gross assets, is **18.91%**. That derived benchmark is an average return proxy on a different home business with greater control over its lots and product. The modeled incremental return is materially lower and only applies if B’s barrier persists. Opendoor’s historical ending-capital ROIC was **−54.30% FY2024**, **−62.94% FY2025** and **−97.23% TTM September 2026**, derived from EBIT after property interest of **−$436 / −$389 / −$738 million** on comparable operating capital of **$803 / $618 / $759 million**. No tax benefit is credited on those losses. [Federal Reserve, September 2026 projections, longer-run PCE inflation][FED], [NVR FY2025 Form 10-K, homebuilding profit reconciliation and consolidated balance sheets][NVR], [Opendoor FY2025 Form 10-K, financial statements and non-GAAP property financing reconciliation][K], [Opendoor Q3 Form 10-Q, statements and reconciliation][Q] |
| Recovery and timing | D, E | Starting with the estimated November balance, modeled home recoveries are **84% / 98%** of carrying value. Other property-vehicle assets of **$21 million** realize **50% / 75%** and the **$101 million** trapped cash repays vehicle claims first. Vehicle debt uses carrying value plus **$3 million** to reach estimated face. Vehicle accrued claims are **$48 million** and vehicle exit costs **$90 / $67 million**. Corporate other realizations comprise the sale of **$16 million** of unpledged inventory at each home recovery rate, **$5 million** other restricted cash, **$10 / $24 million** of other operating asset realizations and **25% / 60%** realization on $73 million of private investments. Corporate claims comprise **$712 million** notes, **$38 million** other claims and **$130 / $65 million** exit costs. D assumes no residual guarantee liability for the generally nonrecourse property shortfall. Applying limited guarantees would reduce raw recovery further. E uses a two-year settlement, allowing time for disposition and payment of claims. Zillow and Redfin disclose completed or financed inventory exits, while the actual discounts, costs, available cash and timing for Opendoor remain judgments. [Opendoor Q3 Form 10-Q, balance sheet and Notes 3–5][Q], [Zillow FY2022 Form 10-K, Note 3 and Liquidity][Z22], [Redfin FY2022 Form 10-K, RedfinNow and secured facility disclosures][RF] |

The pre-fade sensitivity holds period-6 EBIT margin, capex/revenue, D&A/revenue and operating working capital excluding minimum cash/revenue from period 7 forward. Those four ratios are **3.3742%, 0.3989%, 0.3285%, 5.0716%** for A, **5.6294%, 0.4252%, 0.3401%, 3.3372%** for B, and **2.7488%, 2.2883%, 1.8306%, 5.4662%** for C. In C, period 6 precedes both completion of the fee mix shift and erosion in fee gross margin. Freezing the consolidated margin therefore removes the remaining mix improvement as well. The no-new-borrowing sensitivity suppresses incremental corporate draws in the forecast and terminal year, retaining repayments, refinancing and asset-matched operating funding.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 2.73% | 9.3% home gross margin and 4.6% home sales/operations expense, with continuing technology, overhead, D&A and SBC. Inventory funding remains a substantial cost below EBIT. | None | 9.34% | None |
| B | 4.58% | 11.0% home gross margin, 4.2% home sales/operations expense and 85 inventory days. The margin retains part of the lower error and repair cost after competitive fade. | First-party home-condition, repair and resale data, conditional on a repeatable underwriting advantage | 13.00% | NVR FY2025 homebuilding adjusted after-tax gross-asset return proxy of 18.91%, discounted for Opendoor’s resale and funding risks. [NVR FY2025 Form 10-K][NVR] |
| C | 5.55% | 53% fee gross margin with direct selling expenses and continued agent, origination, platform and compliance costs. Fees supply most revenue. | None | 9.34% | None |

## Sensitivities

USD per share, floored. Negative unfloored results appear in parentheses. The discount rates in the first two columns are 8.34% and 10.34%. Recovery outcomes have no forecast ratios to freeze or incremental borrowing to remove.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $0.0855 | $0.0000 (−$0.1005) | $0.0000 (−$0.2049) | $0.4768 |
| B | $4.2023 | $2.8404 | $2.8930 | $4.5048 |
| C | $0.0000 (−$0.6111) | $0.0000 (−$0.6827) | $0.0000 (−$0.7218) | $0.0000 (−$0.8464) |
| D | $0.0000 (−$0.1548) | $0.0000 (−$0.1520) | $0.0000 (−$0.1534) | $0.0000 (−$0.1534) |
| E | $0.2031 | $0.1958 | $0.1994 | $0.1994 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Disciplined Resale | 0.40 | $0.0000 |
| B | Underwriting Advantage | 0.15 | $3.4177 |
| C | Fee Pivot | 0.20 | $0.0000 |
| D | Financial Restructuring | 0.20 | $0.0000 |
| E | Solvent Runoff | 0.05 | $0.1994 |
| | **Probability-weighted value** | **1.00** | **$0.522626** |

[UST]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[ERP]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[Q]: https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm
[K]: https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm
[K22]: https://www.sec.gov/Archives/edgar/data/1801169/000180116923000024/open-20221231.htm
[EARN]: https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm
[ATM]: https://www.sec.gov/Archives/edgar/data/1801169/000114036126045884/ny20086551x1_424b5.htm
[OCC]: https://infomemo.theocc.com/infomemos?number=60275
[LIST]: https://help.opendoor.com/selling/listing-option/how-listing-with-opendoor-works
[LOANS]: https://investor.opendoor.com/news-releases/news-release-details/opendoor-home-loans-exits-beta-fixed-and-adjustable-rate
[OPAD]: https://www.sec.gov/Archives/edgar/data/1825024/000119312526443850/opad-20260930.htm
[Z]: https://www.sec.gov/Archives/edgar/data/1617640/000161764026000068/q32026991.htm
[Z22]: https://www.sec.gov/Archives/edgar/data/1617640/000161764023000010/z-20221231.htm
[RF]: https://www.sec.gov/Archives/edgar/data/1382821/000138282123000020/rdfn-20221231.htm
[TAX]: https://www.govinfo.gov/content/pkg/USCODE-2024-title26/pdf/USCODE-2024-title26-subtitleA-chap1-subchapA-partI.pdf#page=37
[FED]: https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm
[NVR]: https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm