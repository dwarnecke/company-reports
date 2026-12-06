**November 30, 2026 | \(r=0.0934=0.0493+0.0441\)**, using the **November 30** nominal 10-year Treasury par yield and Damodaran’s **November 1** trailing-12-month adjusted-payout U.S. implied equity premium | **110.731025 million diluted common-equivalent shares** | **$611.500884 million estimated excess assets** | **\(L=0/3,751.437=0\)** | USD millions except per-share amounts, shares in millions, and rates. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Lululemon, Q2 FY2026 Form 10-Q, cover, balance sheet and Notes 4 and 9](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

## Outcome schedules and values

**Probability-weighted fair value is $116.58 per share.** The model preserves the four weigh-stage outcomes and their probabilities. Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. Cash flows occur at period-end. Forecast outputs below are derived from the stated judgments, with rounding for display only. All external sources were retrieved November 30, 2026. The PowerShell script uses decimal arithmetic, verified that discounting $121 for two periods at 10% produces $100, and reconciled the operating balance sheet in every forecast period. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/workings/03-model-dcf.ps1)

### Common opening and fiscal-year bridge

The September issuer guidance implies full-year FY2026 revenue of **$10,425.00 million** and Q3 revenue of **$2,305.00 million** at the midpoints. Subtracting filed H1 revenue and the Q3 midpoint gives **$3,232.77 million** for Q4. Applying management’s gross- and operating-margin guidance to the filed FY2025 bases gives implied Q4 gross profit of **$1,793.22 million** and operating income of **$642.75 million**, or **55.47%** and **19.88%** of sales. The implied holiday operating margin is above the **13.21%** refund-excluded Q2 margin and the **6.5%** Q3 operating-margin outlook. It follows from the full-year guide and the seasonal holiday mix. The FY2025 holiday quarter earned a **22.3%** operating margin. FY2026 Q3 and Q4 below remain estimates as of the valuation date. [Lululemon, September 3 Form 8-K, Exhibit 99.1, 2026 Outlook](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000126/lulu-20260802xex991.htm) · [Lululemon, September 3 earnings call, Meghan Frank’s Q3 and FY2026 outlook, transcript hosted by The Motley Fool](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/) · [Lululemon, FY2025 results, Exhibit 99.1, consolidated operating results](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000019/lulu-20260201xex991.htm)

| FY2026 segment revenue | Filed H1 | Estimated Q3 | Estimated Q4 | Estimated full year |
|---|---:|---:|---:|---:|
| Americas | 3,237.98 | 1,512.75 | 2,272.93 | 7,023.66 |
| China Mainland | 885.49 | 422.37 | 516.55 | 1,824.41 |
| Rest of World | 763.76 | 369.88 | 443.29 | 1,576.93 |
| **Total** | **4,887.23** | **2,305.00** | **3,232.77** | **10,425.00** |

Period 1 includes the last **62 days** of FY2026 and the first **303 days** of FY2027. The model allocates **35%** of each holiday quarter’s revenue and profit through its November cutoff. Thus period 1 equals **65% of FY2026 Q4 plus FY2027 less 65% of FY2027 Q4**. FY2027 Q4 retains each segment’s estimated FY2026 holiday revenue share. The FY2027 inputs and the resulting period-1 schedules appear below. The date allocation is a judgment because daily sales, margins and cash collections were unavailable. [Lululemon, FY2025 Form 10-K, Note 1, fiscal calendar and seasonality](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Lululemon, September 3 Form 8-K, Exhibit 99.1, fiscal dates and outlook](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000126/lulu-20260802xex991.htm)

| August 2 to November 30 estimated cash bridge | Cash effect |
|---|---:|
| Filed August 2 cash and equivalents | 1,389.74 |
| Estimated net income through the valuation date | 263.64 |
| D&A and noncash SBC through that date | 201.03 |
| Trade working-capital movement, Q3 / early Q4 | −169.83 / +100.23 |
| Current-tax working-capital movement, Q3 / early Q4 | −61.65 / +12.01 |
| Capex and other reinvestment | −283.68 |
| Cash repurchases and award tax settlements | −340.00 |
| **Estimated November 30 cash** | **1,111.50** |
| Minimum operating cash / reserve for uncertain access | −350.00 / −150.00 |
| **Estimated excess assets** | **611.50** |

The August-to-November bridge estimates actual cash available at the valuation date, including the noncash treatment of awards before that date. Forecast owner cash flow retains SBC as an expense. The August cash balance already contains the tariff refund and associated interest. The September-to-November amount of cash repurchases and the post-August diluted share count were unavailable. The model therefore deducts estimated repurchase spending through the valuation date and holds research’s dated **110.731025 million** diluted-share estimate constant. That mismatch is a limitation until the next issuer filing. [Lululemon, Q2 FY2026 Form 10-Q, cover, cash-flow statement and Notes 6 and 9](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Lululemon, November 24 Q3 earnings announcement](https://corporate.lululemon.com/newsroom/press-releases/2026/11-24-2026-113020277)

The modeled opening operating balance sheet has **$7,675.93 million of assets, $3,693.40 million of liabilities and $3,982.53 million of operating equity**. It contains operating cash **350.00**, trade assets **2,145.50**, current tax receivables **529.59**, net PP&E and acquired intangibles **2,150.44**, other long operating assets **342.95**, lease right-of-use assets **1,947.08**, goodwill **185.84**, and deferred tax assets **24.54**. Liabilities comprise trade and other current operating liabilities **1,367.63**, current tax payable **67.38**, operating leases **2,141.13**, deferred tax liabilities **56.99**, and other long operating liabilities **60.29**. Forecast interest on opening financing debt and net borrowing are zero in A–C. [Lululemon, Q2 FY2026 Form 10-Q, balance sheet and Notes 4–5](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

### A — Core demand recovers

**$169.55 per share**, with **$18,774.38 million** of unfloored equity value. Americas comparable demand recovers as the assortment improves. Growth peaks during the recovery, then slows as store productivity normalizes and incremental openings contribute less.

| P | Americas | China | Rest | Sales | Gross profit | OpEx ex SBC | SBC | EBIT | Tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,023.66 | 1,973.28 | 1,667.14 | 10,664.08 | 5,886.01 | 4,275.88 | 90.64 | 1,519.49 | 448.25 | 1,071.24 |
| 2 | 7,269.49 | 2,170.60 | 1,800.51 | 11,240.61 | 6,216.06 | 4,400.70 | 95.55 | 1,719.81 | 507.34 | 1,212.47 |
| 3 | 7,632.97 | 2,365.96 | 1,926.55 | 11,925.47 | 6,678.26 | 4,609.20 | 101.37 | 1,967.70 | 580.47 | 1,387.23 |
| 4 | 7,976.45 | 2,555.23 | 2,042.14 | 12,573.83 | 7,104.21 | 4,809.49 | 106.88 | 2,187.85 | 645.41 | 1,542.43 |
| 5 | 8,295.51 | 2,734.10 | 2,154.46 | 13,184.07 | 7,488.55 | 5,003.35 | 112.06 | 2,373.13 | 700.07 | 1,673.06 |
| 6 | 8,594.15 | 2,898.15 | 2,262.18 | 13,754.48 | 7,807.04 | 5,222.57 | 116.91 | 2,467.55 | 727.93 | 1,739.62 |
| 7 | 8,877.75 | 3,043.05 | 2,363.98 | 14,284.79 | 8,102.33 | 5,426.79 | 121.42 | 2,554.12 | 753.47 | 1,800.65 |
| 8 | 9,152.96 | 3,179.99 | 2,458.54 | 14,791.49 | 8,383.82 | 5,622.25 | 125.73 | 2,635.84 | 777.57 | 1,858.27 |
| 9 | 9,418.40 | 3,307.19 | 2,547.05 | 15,272.64 | 8,650.42 | 5,808.18 | 129.82 | 2,712.42 | 800.16 | 1,912.26 |
| 10 | 9,677.41 | 3,422.94 | 2,628.55 | 15,728.90 | 8,902.56 | 5,984.85 | 133.70 | 2,784.02 | 821.28 | 1,962.73 |

In the cash and balance-sheet schedules, a negative working-capital investment is a release. Fixed assets include acquired finite-lived intangibles. Other long assets exclude goodwill, deferred taxes and right-of-use assets, which are included in total operating assets.

| P | D&A | Capex | ΔWC | Other investment | Owner cash flow | PV | Net fixed assets | Other long assets | Trade WC | Tax WC | Op. assets | Op. liabilities | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 533.20 | 687.46 | −77.70 | 26.66 | 968.02 | 885.33 | 2,304.69 | 369.61 | 789.14 | 373.24 | 7,856.23 | 3,770.48 | 4,085.74 |
| 2 | 562.03 | 685.68 | 40.36 | 28.10 | 1,020.36 | 853.48 | 2,428.34 | 397.72 | 843.05 | 359.70 | 8,245.84 | 3,967.98 | 4,277.85 |
| 3 | 590.31 | 739.38 | 61.36 | 29.81 | 1,146.99 | 877.45 | 2,577.41 | 427.53 | 918.26 | 345.84 | 8,720.69 | 4,202.60 | 4,518.09 |
| 4 | 616.12 | 792.15 | 68.73 | 31.43 | 1,266.24 | 885.93 | 2,753.44 | 458.96 | 993.33 | 339.49 | 9,218.99 | 4,424.70 | 4,794.28 |
| 5 | 646.02 | 843.78 | 64.69 | 32.96 | 1,377.65 | 881.54 | 2,951.20 | 491.92 | 1,054.73 | 342.79 | 9,723.45 | 4,633.76 | 5,089.69 |
| 6 | 673.97 | 891.92 | 54.96 | 34.39 | 1,432.33 | 838.24 | 3,169.15 | 526.31 | 1,094.86 | 357.62 | 10,226.15 | 4,829.16 | 5,396.99 |
| 7 | 699.95 | 938.38 | 50.29 | 35.71 | 1,476.23 | 790.13 | 3,407.58 | 562.02 | 1,131.36 | 371.40 | 10,732.25 | 5,010.83 | 5,721.41 |
| 8 | 724.78 | 984.18 | 47.39 | 36.98 | 1,514.51 | 741.38 | 3,666.98 | 599.00 | 1,165.57 | 384.58 | 11,249.59 | 5,184.41 | 6,065.18 |
| 9 | 748.36 | 1,029.11 | 44.31 | 38.18 | 1,549.01 | 693.50 | 3,947.72 | 637.18 | 1,197.37 | 397.09 | 11,777.66 | 5,349.24 | 6,428.42 |
| 10 | 770.72 | 1,073.15 | 41.34 | 39.32 | 1,579.63 | 646.79 | 4,250.16 | 676.50 | 1,226.85 | 408.95 | 12,317.06 | 5,505.54 | 6,811.52 |

### B — International demand compounds

**$125.44 per share**, with **$13,890.17 million** of unfloored equity value. International markets reach **48.53% of period-10 revenue**. Mature international stores and digital channels improve before the Americas regains much operating leverage. This case carries the highest ongoing capex intensity.

| P | Americas | China | Rest | Sales | Gross profit | OpEx ex SBC | SBC | EBIT | Tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,829.54 | 2,032.82 | 1,692.92 | 10,555.28 | 5,758.34 | 4,302.33 | 89.72 | 1,366.29 | 409.89 | 956.40 |
| 2 | 6,692.95 | 2,276.76 | 1,845.28 | 10,814.99 | 5,850.91 | 4,407.11 | 91.93 | 1,351.87 | 405.56 | 946.31 |
| 3 | 6,659.49 | 2,527.20 | 2,002.13 | 11,188.82 | 6,109.10 | 4,525.88 | 95.10 | 1,488.11 | 446.43 | 1,041.68 |
| 4 | 6,692.79 | 2,779.92 | 2,152.29 | 11,625.00 | 6,393.75 | 4,667.44 | 98.81 | 1,627.50 | 488.25 | 1,139.25 |
| 5 | 6,776.45 | 3,030.12 | 2,292.19 | 12,098.75 | 6,690.61 | 4,821.35 | 102.84 | 1,766.42 | 529.93 | 1,236.49 |
| 6 | 6,888.26 | 3,272.53 | 2,429.72 | 12,590.50 | 6,965.07 | 5,004.72 | 107.02 | 1,853.32 | 556.00 | 1,297.33 |
| 7 | 7,008.80 | 3,501.60 | 2,563.35 | 13,073.76 | 7,235.02 | 5,183.75 | 111.13 | 1,940.15 | 582.04 | 1,358.10 |
| 8 | 7,148.98 | 3,720.45 | 2,691.52 | 13,560.95 | 7,507.34 | 5,363.36 | 115.27 | 2,028.72 | 608.62 | 1,420.10 |
| 9 | 7,299.11 | 3,917.64 | 2,812.64 | 14,029.38 | 7,769.47 | 5,534.59 | 119.25 | 2,115.63 | 634.69 | 1,480.94 |
| 10 | 7,456.04 | 4,105.68 | 2,925.14 | 14,486.87 | 8,025.72 | 5,700.58 | 123.14 | 2,202.00 | 660.60 | 1,541.40 |

| P | D&A | Capex | ΔWC | Other investment | Owner cash flow | PV | Net fixed assets | Other long assets | Trade WC | Tax WC | Op. assets | Op. liabilities | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 527.76 | 715.12 | −26.23 | 31.67 | 763.61 | 698.38 | 2,337.79 | 374.62 | 844.42 | 369.43 | 7,908.53 | 3,733.21 | 4,175.32 |
| 2 | 551.56 | 724.60 | 19.05 | 32.44 | 721.78 | 603.73 | 2,510.83 | 407.06 | 886.83 | 346.08 | 8,222.04 | 3,822.18 | 4,399.86 |
| 3 | 570.63 | 749.65 | 31.43 | 33.57 | 797.66 | 610.21 | 2,689.85 | 440.63 | 939.86 | 324.48 | 8,594.11 | 3,950.24 | 4,643.87 |
| 4 | 592.87 | 790.50 | 37.66 | 34.87 | 869.09 | 608.06 | 2,887.48 | 475.51 | 988.12 | 313.87 | 9,013.70 | 4,099.66 | 4,914.04 |
| 5 | 617.04 | 834.81 | 53.06 | 36.30 | 929.36 | 594.69 | 3,105.26 | 511.80 | 1,040.49 | 314.57 | 9,483.13 | 4,261.96 | 5,221.17 |
| 6 | 639.60 | 875.10 | 52.56 | 37.77 | 971.49 | 568.55 | 3,340.76 | 549.57 | 1,080.27 | 327.35 | 9,977.42 | 4,430.42 | 5,547.00 |
| 7 | 661.53 | 915.29 | 51.41 | 39.22 | 1,013.71 | 542.58 | 3,594.51 | 588.79 | 1,119.11 | 339.92 | 10,487.36 | 4,595.97 | 5,891.39 |
| 8 | 683.47 | 956.24 | 51.66 | 40.68 | 1,055.00 | 516.44 | 3,867.28 | 629.48 | 1,158.11 | 352.58 | 11,019.36 | 4,762.87 | 6,256.50 |
| 9 | 704.28 | 996.35 | 49.38 | 42.09 | 1,097.40 | 491.31 | 4,159.35 | 671.57 | 1,195.30 | 364.76 | 11,563.37 | 4,923.34 | 6,640.04 |
| 10 | 724.34 | 1,036.15 | 47.97 | 43.46 | 1,138.16 | 466.03 | 4,471.16 | 715.03 | 1,231.38 | 376.66 | 12,123.34 | 5,080.06 | 7,043.28 |

### C — Premium position erodes

**$80.37 per share**, with **$8,899.97 million** of unfloored equity value. Owner cash flow initially benefits from working-capital releases, then settles near the level supported by a smaller, more promotional business. Initial holiday earnings also make period 1 stronger than periods 2–4.

| P | Americas | China | Rest | Sales | Gross profit | OpEx ex SBC | SBC | EBIT | Tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,690.89 | 1,869.07 | 1,602.70 | 10,162.66 | 5,416.11 | 4,138.68 | 86.38 | 1,191.05 | 351.36 | 839.69 |
| 2 | 6,490.16 | 1,925.14 | 1,634.76 | 10,050.06 | 5,215.98 | 4,185.85 | 85.43 | 944.71 | 278.69 | 666.02 |
| 3 | 6,392.81 | 1,982.90 | 1,667.45 | 10,043.16 | 5,172.23 | 4,172.93 | 85.37 | 913.93 | 269.61 | 644.32 |
| 4 | 6,392.81 | 2,032.47 | 1,700.80 | 10,126.08 | 5,225.06 | 4,177.01 | 86.07 | 961.98 | 283.78 | 678.19 |
| 5 | 6,469.52 | 2,083.28 | 1,734.82 | 10,287.62 | 5,339.27 | 4,202.49 | 87.44 | 1,049.34 | 309.55 | 739.78 |
| 6 | 6,560.10 | 2,130.15 | 1,769.51 | 10,459.76 | 5,432.80 | 4,264.45 | 88.91 | 1,079.45 | 318.44 | 761.01 |
| 7 | 6,658.50 | 2,175.95 | 1,804.90 | 10,639.35 | 5,530.34 | 4,329.15 | 90.43 | 1,110.75 | 327.67 | 783.08 |
| 8 | 6,768.36 | 2,219.47 | 1,841.00 | 10,828.84 | 5,633.16 | 4,397.59 | 92.05 | 1,143.52 | 337.34 | 806.19 |
| 9 | 6,883.43 | 2,261.64 | 1,875.98 | 11,021.05 | 5,737.56 | 4,466.83 | 93.68 | 1,177.05 | 347.23 | 829.82 |
| 10 | 7,003.89 | 2,301.22 | 1,911.62 | 11,216.73 | 5,843.92 | 4,537.17 | 95.34 | 1,211.41 | 357.36 | 854.04 |

| P | D&A | Capex | ΔWC | Other investment | Owner cash flow | PV | Net fixed assets | Other long assets | Trade WC | Tax WC | Op. assets | Op. liabilities | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 508.13 | 597.12 | −132.35 | 15.24 | 867.81 | 793.68 | 2,239.43 | 358.20 | 752.04 | 355.69 | 7,553.12 | 3,598.71 | 3,954.41 |
| 2 | 502.50 | 512.55 | −72.57 | 15.08 | 713.47 | 596.78 | 2,249.48 | 373.27 | 713.55 | 321.60 | 7,467.10 | 3,560.14 | 3,906.96 |
| 3 | 492.11 | 502.16 | −50.93 | 15.06 | 670.14 | 512.66 | 2,259.52 | 388.34 | 692.98 | 291.25 | 7,438.91 | 3,557.77 | 3,881.14 |
| 4 | 486.05 | 516.43 | −22.25 | 15.19 | 654.88 | 458.19 | 2,289.90 | 403.53 | 688.57 | 273.40 | 7,490.63 | 3,586.18 | 3,904.46 |
| 5 | 493.81 | 534.96 | −5.23 | 15.43 | 688.43 | 440.52 | 2,331.05 | 418.96 | 689.27 | 267.48 | 7,597.33 | 3,641.52 | 3,955.81 |
| 6 | 497.88 | 554.68 | 18.10 | 15.69 | 670.42 | 392.35 | 2,387.85 | 434.65 | 702.90 | 271.95 | 7,746.88 | 3,700.49 | 4,046.40 |
| 7 | 502.18 | 575.16 | 18.87 | 15.96 | 675.27 | 361.43 | 2,460.83 | 450.61 | 717.09 | 276.62 | 7,916.21 | 3,762.01 | 4,154.20 |
| 8 | 506.79 | 596.56 | 19.86 | 16.24 | 680.31 | 333.02 | 2,550.60 | 466.85 | 732.03 | 281.55 | 8,107.00 | 3,826.92 | 4,280.08 |
| 9 | 511.38 | 618.50 | 20.20 | 16.53 | 685.97 | 307.11 | 2,657.72 | 483.38 | 747.23 | 286.55 | 8,316.69 | 3,892.77 | 4,423.92 |
| 10 | 515.97 | 641.03 | 20.60 | 16.83 | 691.56 | 283.16 | 2,782.78 | 500.21 | 762.74 | 291.63 | 8,546.21 | 3,959.80 | 4,586.41 |

### D — Forced financial restructuring

**$0.00 per share**, with an unfloored present value of **−$267.72 million**, or **−$2.42 per share**. The middle case places a compelled realization at the end of period 3, November 30, 2029. All recovery percentages, proceeds and reserves are judgments applied to the quoted August balance-sheet amounts. The company’s current liquidity makes the outcome unlikely. The table estimates conditional recovery once that liquidity has been impaired. [Lululemon, Q2 FY2026 Form 10-Q, balance sheet and Note 4](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Allbirds, June 2026 Form 8-K, Item 2.01, completed transfer of brand IP, inventory, contracts and other operating assets](https://www.sec.gov/Archives/edgar/data/1653909/000162828026043145/bird-20260609.htm)

| Period-3 recovery item | Basis | Amount |
|---|---|---:|
| Cash left after losses through the event | Judgment | 150.00 |
| Receivables | 75% of 171.164 | 128.37 |
| Inventory | 35% of 1,711.450 | 599.01 |
| Owned PP&E | 18% of 2,046.363 | 368.35 |
| Brand and IP / tax and other asset recoveries | Judgment of 200.00 / 75.00 | 275.00 |
| **Total proceeds** | | **1,520.73** |
| Nonlease operating claims | Full payables, compensation, current taxes and other liabilities, 75% of accrued liabilities and 50% of gift cards | −1,210.40 |
| Lease settlements | 25% of 2,141.127 | −535.28 |
| Wind-down costs | Judgment | −125.00 |
| Funded debt | Assumed zero, favorable to common recovery | 0.00 |
| **Unfloored event residual** | | **−349.96** |
| **Unfloored present value / floored common equity value** | Discounted at 9.34% for three periods | **−267.72 / 0.00** |

The owned-asset haircut reflects a fleet with material leasehold improvements and internal software. Brand proceeds are separate from those assets. Allbirds establishes that operating assets and IP can transfer in a forced exit. Lululemon has no observable stressed asset bids or lease settlements, and the example provides no comparable recovery rate. Residual cash includes whatever remains of the opening cash pool, so D receives no separate excess-cash addition. [Lululemon, FY2025 Form 10-K, Notes 6 and 19](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Allbirds, June 2026 Form 10-Q, Asset Sale and Discontinued Operations](https://www.sec.gov/Archives/edgar/data/1653909/000143774926028446/bird20260630_10q.htm)

### Terminal and equity reconciliation

Historical Lululemon ROIC on the same operating-lease convention was **67.90% in FY2023, 70.21% in FY2024 and 50.34% in FY2025**. These are returns on average existing book capital. The much lower marginal returns below apply to new capital in a mature footprint.

| ID | \(r\) | P10 sales growth | \(g\) | \(R\) | P11 NOPAT reinvested | P11 sales | P11 NOPAT and net income | P11 net investment | P11 owner cash flow | Terminal value | PV P1–10 | PV terminal | Unfloored equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 9.34% | 2.99% | 2.75% | 14.00% | 19.64% | 16,161.45 | 2,016.71 | 396.14 | 1,620.57 | 24,591.31 | 8,093.78 | 10,069.11 | 18,774.38 |
| B | 9.34% | 3.26% | 3.00% | 11.50% | 26.09% | 14,921.47 | 1,587.64 | 414.17 | 1,173.48 | 18,509.09 | 5,699.97 | 7,578.70 | 13,890.17 |
| C | 9.34% | 1.78% | 1.75% | 9.34% | 18.74% | 11,413.02 | 868.99 | 162.82 | 706.17 | 9,303.93 | 4,478.90 | 3,809.57 | 8,899.97 |

## Material assumptions and evidence

**Near-term sales, income and cash — all outcomes.** FY2026 Q3 and full-year sales and EPS use the September guidance midpoints, with FY diluted weighted-average shares estimated at **112.52 million** using filed H1 **114.201 million** and estimated Q3/Q4 **110.95 million / 110.731025 million**. This produces **$105.96 million** of Q3 and **$450.53 million** of Q4 net income for the opening cash bridge. Segment allocations start from FY2025 quarterly sales and apply preliminary Americas/China/Rest changes of **−12.5% / −9% / +1%** in Q3 and **−15% / −2% / +3%** in Q4, scaled to the group guidance. The larger Americas decline reflects management’s weaker outlook, while China’s estimate reflects the latest conversion trend and prior Singles Day comparison. The company gave no equivalent segment-specific guidance. FY2026 Q3/EY gross-profit calculations use management’s **250 / 80 bp** year-over-year declines, and operating profit uses **6.5% Q3 margin** and a **530 bp full-year margin decline**. The full-year guidance includes the realized refund. It is already in H1, with zero additional refund assumed after the cutoff. [Lululemon, Q2 FY2026 Form 10-Q, operating statement, Notes 9 and 11 and MD&A, Import Tariffs](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Lululemon, Q3 FY2025 Form 10-Q, operating statement and MD&A, Segment Results](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm) · [Lululemon, September 3 earnings call, Q3 and full-year outlook](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/)

**Opening cash — all outcomes.** The seasonal trade cash bridge uses FY2025 Q3 and Q4 movements, scaled by each quarter’s projected sales relative to FY2025, with **25%** of the Q4 trade and tax release by November 30. The working-capital bridge includes gift cards and reconciles annual breakage presentation. FY2026 capex uses **$690 million**, the midpoint of the CFO’s September **$680–700 million** guide. This supersedes the earlier **$725–745 million** annual filing outlook. After **$277.056 million** spent in H1, Q3 uses **48%** of the remaining authorization implied by guidance and the November stub uses **35%** of estimated Q4 capex. Predate D&A, SBC and net other reinvestment are **5.0%, 0.85% and 0.30%** of sales. Predate repurchases use the latest filed quarter’s **$330 million** cash outlay as a proxy, and award tax settlements are estimated at **$10 million**. Net exchange movements and other unreported cash changes are set to zero. The **$350 million** operating floor approximates a month of recent operating expense. The **$150 million** access reserve is a liquidity judgment. FY2025 overseas cash was **$935.1 million** and the filing discusses repatriation costs and indefinitely reinvested capital. It does not quantify trapped cash at November 30. [Lululemon, FY2025 Form 10-K, cash-flow statement, Liquidity and Capital Resources and Note 20](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Lululemon, Q3 FY2025 Form 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm) · [Lululemon, Q2 FY2026 Form 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Lululemon, Q2 FY2026 Earnings Commentary, p. 2, Share Count and Capex](https://corporate.lululemon.com/~/media/Files/L/Lululemon/investors/results-center/q2-2026-financial-supplement.pdf) · [Lululemon, September 3 earnings call, FY2026 capex outlook](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/)

**Revenue drivers — A–C.** Each pair below is **comparable demand plus incremental footprint/channel contribution**, in additive percentage points. Comparable demand captures traffic, conversion, basket and realized pricing. Footprint captures net openings, closures, new-store ramp and incremental partner channels. The first pair applies to **full FY2027** for the stub calculation. P2–P10 apply to the preceding modeled annual period. The changes are judgments. There is no contracted backlog supporting the apparel sales forecast.

| ID | Segment | FY2027 input, then P2–P10, as comp / footprint |
|---|---|---|
| A | Americas | −1/1 · 2.5/1 · 3.5/1.5 · 3.25/1.25 · 3/1 · 2.75/0.85 · 2.55/0.75 · 2.45/0.65 · 2.30/0.60 · 2.20/0.55 |
| A | China | 3/7 · 4/6 · 4/5 · 4/4 · 3.5/3.5 · 3.25/2.75 · 3/2 · 2.75/1.75 · 2.5/1.5 · 2.3/1.2 |
| A | Rest | 2/5 · 3/5 · 3/4 · 3/3 · 2.8/2.7 · 2.6/2.4 · 2.5/2 · 2.3/1.7 · 2.15/1.45 · 2/1.2 |
| B | Americas | −4/0.5 · −2/0 · −1/0.5 · 0/0.5 · 0.5/0.75 · 1/0.65 · 1.25/0.5 · 1.5/0.5 · 1.65/0.45 · 1.75/0.4 |
| B | China | 5/9 · 5/7 · 5/6 · 4.75/5.25 · 4.5/4.5 · 4.25/3.75 · 4/3 · 3.5/2.75 · 3/2.3 · 2.75/2.05 |
| B | Rest | 3/6 · 3.5/5.5 · 3.75/4.75 · 3.5/4 · 3.25/3.25 · 3/3 · 2.9/2.6 · 2.7/2.3 · 2.5/2 · 2.4/1.6 |
| C | Americas | −6/0 · −2/−1 · −1/−0.5 · 0.5/−0.5 · 1.2/0 · 1.4/0 · 1.5/0 · 1.65/0 · 1.7/0 · 1.75/0 |
| C | China | −2/5 · −1/4 · 0/3 · 0.5/2 · 1/1.5 · 1.25/1 · 1.4/0.75 · 1.5/0.5 · 1.65/0.25 · 1.75/0 |
| C | Rest | −2/4 · −1/3 · 0/2 · 0.5/1.5 · 1/1 · 1.2/0.8 · 1.4/0.6 · 1.5/0.5 · 1.6/0.3 · 1.7/0.2 |

A’s acceleration in periods 2–3 requires the merchandising and product changes to reach more than one selling season. B’s earlier international acceleration requires existing-store conversion to recover while openings still contribute. C initially loses U.S. footprint and continues to see weak existing-store demand, with stabilization as closures and assortment cuts run their course. The subsequent slowdown in each path reflects a smaller new-store contribution against a larger or more mature base. The most recent filed quarter showed negative comps in all three regions, even as new locations supported international revenue. A and B therefore explicitly require a change in comparable demand. [Lululemon, Q2 FY2026 Form 10-Q, MD&A, Segment Results](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Lululemon, October 7 Form 8-K, Exhibit 99.1, merchandising and product leadership](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000131/lulu-20260930xex991.htm) · [Lululemon, Romania market entry, franchise rollout](https://corporate.lululemon.com/newsroom/our-stories/2026/first-lululemon-store-in-romania-has-opened-in-bucharest)

**Operating costs and margins — A–C.** FY2025 product costs and other cost of sales were **$3,428.031 million** and **$1,390.437 million**, about **30.9%** and **12.5%** of revenue. In Q2 FY2026, product costs excluding the refund were **$715.479 million**, about **29.6%** of revenue, while other cost of sales reached **$372.774 million**, about **15.4%**. The latter includes store occupancy, distribution, depreciation and product development, including central design and innovation. A standalone R&D line is unavailable. Field operating expense includes regional selling costs. Central expense includes brand, technology and head-office costs. D&A is embedded in these expenses and cost of sales. Forecast SBC is **0.85% of sales** across A–C, close to recent cash-flow-statement expense intensity. [Lululemon, FY2025 Form 10-K, Note 24, Segmented Information](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Lululemon, Q2 FY2026 Form 10-Q, Note 11, segment cost definitions, and MD&A, SG&A](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

| ID | FY2027 gross / EBIT margin | FY2027 Q4 gross / EBIT margin | P2–P5 cost assumptions as % of sales | P10 costs as % of sales, in the same order |
|---|---:|---:|---|---|
| A | 54.8% / 14.2% | 53.5% / 19.5% | Product **30.5, 30.1, 29.9, 29.8**. Occupancy, distribution and product development **14.2, 13.9, 13.6, 13.4**. Field ex SBC **27.4, 27.15, 26.95, 26.75**. Central ex SBC **11.75, 11.5, 11.3, 11.2**. | 30.10 / 13.30 / 26.85 / 11.20 |
| B | 54.0% / 12.5% | 52.7% / 17.6% | Product **30.9, 30.7, 30.5, 30.4**. Occupancy, distribution and product development **15.0, 14.7, 14.5, 14.3**. Field ex SBC **28.25, 28.15, 28.05, 27.95**. Central ex SBC **12.5, 12.3, 12.1, 11.9**. | 30.40 / 14.20 / 27.75 / 11.60 |
| C | 52.4% / 10.8% | 51.1% / 15.6% | Product **33.0, 33.7, 33.8, 33.7**. Occupancy, distribution and product development **15.1, 14.8, 14.6, 14.4**. Field ex SBC **29.05, 28.95, 28.75, 28.55**. Central ex SBC **12.6, 12.6, 12.5, 12.3**. | 33.50 / 14.40 / 28.35 / 12.10 |

The P1 occupancy/distribution/product-development split is **14.8% / 15.1% / 15.4%** for A/B/C, and the corresponding central-expense split is **12.4% / 12.6% / 12.8%**. Product and field costs reconcile to the guided holiday and FY2027 operating bridges. P6–P10 linearly transition from P5 to the endpoints. In A, fewer markdowns and higher store throughput lift margins most in P2–P5. Product costs rise slightly from that recovery peak as competition limits the sustainable full-price advantage. In B, more owned international stores and local marketing hold field and occupancy costs higher, while larger established markets improve absorption over time. In C, product costs worsen through P4. Lower overhead and a smaller footprint allow a modest recovery after P3. These paths retain ongoing duties, clearance and operating commitments. The amounts attributable to the new management team’s initiatives remain judgment because the reorganization names priorities without a quantified savings program. [Lululemon, October 7 Form 8-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000131/lulu-20260930xex991.htm) · [Lululemon, Q2 FY2026 Form 10-Q, MD&A, Gross Profit, SG&A and Import Tariffs](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [USTR, November 25 Section 301 proposed actions, covered economies and proposals](https://ustr.gov/about/policy-offices/press-office/press-releases/2026/november/ustr-makes-determinations-and-proposes-actions-14-section-301-investigations-relating-structural)

**Reinvestment and operating balance sheets — A–C.** FY2023–FY2025 cash capex ranged from **6.13% to 6.78% of sales**, with **5.66%** trailing. Trailing D&A was **4.86%**. In A/B/C, the FY2027 full-year capex inputs are **6.2% / 6.6% / 5.5%** with **27%** allocated to FY2027 Q4. P2–P5 capex percentages are **6.1/6.2/6.3/6.4** in A, **6.7/6.7/6.8/6.9** in B, and **5.1/5.0/5.1/5.2** in C. D&A is **5.0%** in P1 across all cases. P2–P5 D&A is **5.0/4.95/4.9/4.9** in A, **5.1%** each year in B, and **5.0/4.9/4.8/4.8** in C. P10 D&A is **4.90% / 5.00% / 4.60%**. P10 capex ratios are **6.82% / 7.15% / 5.71%**, including investment to support steady growth. The higher B ratio reflects owned international stores and supporting infrastructure. The lower C ratio reflects fewer openings and maintenance of the remaining sites. P6–P10 transition linearly. [Lululemon, FY2025 Form 10-K, cash-flow statement, Notes 6 and 11 and MD&A, Investing Activities](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Lululemon, Q2 FY2026 Earnings Commentary, p. 2, Capital Expenditures](https://corporate.lululemon.com/~/media/Files/L/Lululemon/investors/results-center/q2-2026-financial-supplement.pdf)

Trade working capital as a share of sales in P1–P5 and P10 is **7.4/7.5/7.7/7.9/8.0 → 7.8%** in A, **8.0/8.2/8.4/8.5/8.6 → 8.5%** in B, and **7.4/7.1/6.9/6.8/6.7 → 6.8%** in C. It includes inventory, receivables and trade prepayments net of payables, accruals and gift-card funding. Current net tax assets normalize from **3.5%** of sales in P1 to **3.2%, 2.9%, 2.7% and 2.6%** in P2–P5, then hold. The timing releases are estimates. Other net reinvestment is **0.25% / 0.30% / 0.15%** of sales. It covers hosted software implementation and other long operating assets net of associated amortization, with no separate acquisition or capitalized R&D spend. Net cloud implementation assets rose from **$161.759 million** to **$192.031 million** in FY2025. The net-change convention reflects incomplete cash-addition disclosure and keeps a separate cloud amortization addback out of modeled cash flow. [Lululemon, FY2025 Form 10-K, cash-flow statement and Notes 2, 4, 6 and 11](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Lululemon, Q2 FY2026 Form 10-Q, cash-flow statement and MD&A, Operating Activities](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

Each operating balance sheet rolls fixed assets by capex less D&A and other long operating assets by other reinvestment. Trade liabilities scale from **$1,367.627 million** at **$10,425 million** of reference sales. Current tax payable is **0.60%** of sales. Trade and tax assets equal their liabilities plus the scheduled net balances. Lease liabilities scale from **$2,141.127 million** at the same sales reference, with right-of-use assets **$194.050 million** lower. The model treats changes in these two gross lease balances as matched operating movements and assumes cash rent tracks expense over the modeled periods. Goodwill, deferred tax balances, other long operating liabilities and the nominal minimum cash balance are held constant. Operating equity rolls by common earnings less modeled owner cash flow. SBC is treated as an economic compensation cost funded by the business under a constant share count. Actual rent timing, tax deferrals and impairment timing could differ. [Lululemon, Q2 FY2026 Form 10-Q, consolidated balance sheet and Notes 5–6](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Lululemon, FY2025 Form 10-K, Notes 2 and 19](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm)

**Taxes and financing — A–C.** The effective rates are **29.5% in A and C** and **30.0% in B**, which carries a higher international mix. The U.S. statutory rate is **21%**. FY2023–FY2025 effective rates were **28.75%, 29.56%, 29.47%** and cash taxes divided by filed pretax income were **37.88%, 22.48%, 45.35%**. The cash amounts were **$824.213 million, $579.178 million and $1,015.444 million**. The tax working-capital schedule captures timing separately. A persistent cash-tax premium would reduce value. The filing discloses **$35.0 million** of gross tax losses, a **$2.267 million** related deferred asset, and **$15.282 million** of deferred foreign tax credits. The model assigns zero incremental benefit beyond the effective tax assumptions because timing and realizability by jurisdiction are uncertain. [Lululemon, FY2025 Form 10-K, Note 20, rate reconciliation, cash taxes and carryforwards](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm)

Operating leases, trade payables, gift cards, accrued compensation, operating hedge balances, current and deferred taxes, and remaining operating accruals are operating liabilities. The **$39.6 million** supplier-finance balance remains in payables because participation leaves Lululemon’s scheduled payment terms unchanged. The latest filing identifies no separate funded pension or financing debt balance. The undrawn **$600 million** revolver is contingent capacity. Latest invested capital is **$4,791.174 million** equity less **$1,389.737 million** cash plus **$350 million** minimum cash and zero debt. With \(L=0\), annual interest, refinancing and \(L\times\) net investment are zero. Owner cash flow equals normalized common earnings plus D&A less capex, working-capital investment and other reinvestment. Excess-cash income is removed, and any owner shortfall would be discounted at \(r\) with shares fixed. [Lululemon, Q2 FY2026 Form 10-Q, consolidated balance sheet and Notes 4–6](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Lululemon, FY2025 Form 10-K, Note 19, leases](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm)

**Growth and marginal returns — A–C.** The Fed’s **2%** long-run inflation objective anchors nominal growth. A’s **2.75%** allows modest real sales growth from retained premium demand. B’s **3.00%** allows a little more real growth in established international markets. C’s **1.75%** allows erosion in real terms. P10 sales growth is within **0.26 percentage points** of \(g\) in all three cases. P11 keeps P10’s operating margin, D&A, net operating-asset and other reinvestment ratios. Base P10 capex is solved so the resulting P11 net investment agrees with \((g/R)\times\text{NOPAT}\). That gives a steady-state cash requirement consistent with each case’s stated marginal return. [Federal Reserve, July 2026 Monetary Policy Report, Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm)

The historical ROIC figures use year-end equity of **$3,148.799 million, $4,232.081 million, $4,324.047 million and $4,961.840 million** for FY2022–FY2025 and respective cash of **$1,154.867 million, $2,243.971 million, $1,984.336 million and $1,807.202 million**. NOPAT applies the filed effective rates to EBIT of **$2,230.886 million, $2,505.697 million and $2,210.615 million** for FY2023–FY2025. FY2023 removes the Studio charges. The average capital denominators are **$2,341.02 million, $2,513.91 million and $3,097.17 million** after retaining minimum operating cash. These book returns reflect an established outsourced manufacturing business and do not establish the returns from opening new stores today. [Lululemon, FY2022 Form 10-K, consolidated balance sheet](https://www.sec.gov/Archives/edgar/data/1397187/000139718723000012/lulu-20230129.htm) · [Lululemon, FY2024 Form 10-K, consolidated balance sheet](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000013/lulu-20250202.htm) · [Lululemon, FY2025 Form 10-K, consolidated statements and Notes 10 and 20](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm)

A’s **14.0%** and B’s **11.5%** marginal returns sit below Damodaran’s **15.77%** U.S. apparel lease- and R&D-adjusted after-tax ROIC benchmark. B’s smaller premium reflects rollout capital and returns that are protected only in successful international clusters. Amer Sports illustrates the downside to that assumption. Its FY2025 consolidated operating profit of **$701.8 million** less **$33.1 million** of IFRS lease interest, taxed at its effective rate, gives **$471.57 million** of rent-adjusted NOPAT on **$5,847.00 million** of average equity plus funded debt less cash, or **8.07%**. Its Technical Apparel segment had stronger operating economics, but segment invested capital is unavailable. B’s marginal return remains a judgment conditional on its local commercial moat. C’s commercial moat fails, so \(R=r\). [Aswath Damodaran, Return on Capital by Sector, January 2026, Apparel row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) · [Amer Sports, FY2025 Form 20-F, consolidated statements, Note 10 and Item 5, Technical Apparel](https://www.sec.gov/Archives/edgar/data/1988894/000198889426000004/as-20251231.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | **17.70%** | 56.60% gross margin less 38.05% field and central expense and 0.85% SBC. Better full-price sales and store productivity fund ongoing design, marketing and fulfillment. | Americas ambassador relationships and owned customer access, reinforced by fabric and supplier know-how. | **14.00%** | [Damodaran, January 2026 U.S. Apparel, 15.77% adjusted after-tax ROIC](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) |
| B | **15.20%** | 55.40% gross margin less 39.35% field and central expense and 0.85% SBC. Local full-price sales support margins, with higher occupancy and field costs in expanding markets. | Local relationships, owned customer access and selected fabric differentiation in productive international markets. | **11.50%** | [Damodaran, U.S. Apparel ROIC](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) · [Amer Sports, FY2025 Form 20-F, Technical Apparel and consolidated results](https://www.sec.gov/Archives/edgar/data/1988894/000198889426000004/as-20251231.htm) |
| C | **10.80%** | 52.10% gross margin less 40.45% field and central expense and 0.85% SBC. A smaller footprint and lower overhead support profitability under sustained promotion. | None supporting an economic premium. Registered marks continue to protect identity. | **9.34%** | None |

## Sensitivities

Values are floored USD per share. The discount-rate runs keep explicit-period operations fixed. C’s terminal \(R\) moves with \(r\). The fixed-ratio run holds P5 margins, capex, D&A and working-capital ratios through P10, retaining the prescribed P11 marginal-return reinvestment formula. D uses the same recovery waterfall at each rate.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $199.76 | $147.32 | $169.55 | $172.15 |
| B | $148.61 | $108.61 | $125.44 | $122.56 |
| C | $89.72 | $72.86 | $80.37 | $78.91 |
| D | $0.00 | $0.00 | $0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core demand recovers | 0.35 | $169.55 |
| B | International demand compounds | 0.20 | $125.44 |
| C | Premium position erodes | 0.40 | $80.37 |
| D | Forced financial restructuring | 0.05 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$116.58** |