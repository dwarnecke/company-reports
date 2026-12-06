**Valuation date November 30, 2026 | \(r=0.0493+0.0441=0.0934\) exactly | 309.524924 million diluted shares | $2,217.379 million estimated excess assets | \(L=2,516.762/2,261.832=111.270952\%\) at September 30 | USD millions except per-share amounts, MW and percentages.** The inputs are the November 30 nominal 10-year par yield and the November 1 trailing-12-month adjusted-payout implied U.S. equity risk premium. [U.S. Treasury, Daily Treasury Par Yield Curve, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, NYU Stern, November 1 Equity Risk Premiums update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Outcome schedules and values

The probability-weighted value is **$54.93 per share** using the five outcomes and probabilities from Weigh. The model runs from December 1, 2026 to November 30, 2036, with each period’s cash flow discounted from its November 30 end date. Dollar schedules are rounded to one decimal. The valuation uses full-precision decimals. I found no new primary evidence sufficient to contradict an outcome’s premise.

The schedules use Bloom’s one reportable segment and four revenue categories. **NI** is normalized net income to common after interest, modeled cash taxes, and a noncontrolling allocation of 0.14% of revenue. **SBC** is already included in costs and is shown as a memorandum item. **D&A** includes ordinary depreciation and the release of prepaid Oracle consideration charged against product revenue. The related shares are already included in the denominator. **WC use** is the increase in operating working capital, and **other** is net cash invested in affiliates. Positive **borrowing** is a draw and negative borrowing is repayment. Owner cash flow equals NI plus D&A, less capex, WC use and other reinvestment, plus net borrowing. [Bloom Energy, Q3 2026 Form 10-Q, pp. 3–8 and Notes 3, 7, 8, 10 and 15](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

**Common opening balance.** The projected November 30 operating balance sheet opens with cash of **265.712**, receivables and contract assets **1,558.389**, inventory and other working assets **1,615.538**, net PP&E **643.059**, prepaid Oracle consideration **276.500**, affiliate investment **36.236**, and other operating assets **166.492**. It carries trade payables and accruals of **1,056.695**, deposits and deferred revenue **764.380**, other operating liabilities **295.636**, financing debt at face or settlement value **2,563.084**, noncontrolling equity **30.233**, and common equity **(148.102)**. Net operating capital is **2,445.215**. The negative opening common book balance reflects the analytical removal of excess cash and the face-value debt adjustment. All forecast balance sheets keep operating cash, other operating assets, other operating liabilities and noncontrolling equity at those opening balances. **Common equity rolls by NI less owner cash flow**, with positive owner cash flow treated as distributed and negative owner cash flow funded by owners at \(r\), at constant share count. The script verifies assets equal liabilities and equity each year. [Bloom Energy, Q3 2026 Form 10-Q, balance sheet and Notes 4, 6–9 and 11](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/BE/BE-20261130T211346Z-c6d8/workings/03-model-dcf.ps1)

### A | Repeat Deployments

**$103.70 per share**, unfloored **$103.6995**. Repeat deployments take accepted volume to **5,750 MW** by period 10. Factory utilization and repeat-site designs lift operating margin from **20.33%** to a **24.84%** peak in period 4. Competitive bids and a larger service mix temper that to **23.01%** by period 10. Product volume growth and service additions slow as the installed business gets larger. Period-10 growth is **4.76%**, approaching **3.00%** long term. The period-11 reinvestment charge is **827.126**, even with the moat.

| Period | MW | Product | Install | Service | Power | Revenue | Gross profit | R&D | Sales | G&A | EBIT | Margin | SBC | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,023.9 | 6,040.7 | 360.0 | 354.0 | 39.4 | 6,794.1 | 2,369.1 | 349.5 | 265.5 | 373.1 | 1,380.9 | 20.33% | 339.7 | 6.0 | 70.3 | 1,295.1 |
| 2 | 2,650 | 7,972.5 | 444.5 | 544.7 | 35.9 | 8,997.7 | 3,253.8 | 449.9 | 332.9 | 440.9 | 2,030.1 | 22.56% | 422.9 | 40.1 | 412.4 | 1,565.1 |
| 3 | 3,350 | 10,142.5 | 549.9 | 780.5 | 33.0 | 11,505.9 | 4,313.2 | 552.3 | 402.7 | 517.8 | 2,840.5 | 24.69% | 506.3 | 40.1 | 700.1 | 2,084.2 |
| 4 | 3,950 | 11,968.5 | 634.3 | 1,060.8 | 30.4 | 13,694.0 | 5,099.8 | 643.6 | 465.6 | 588.8 | 3,401.7 | 24.84% | 575.1 | 46.9 | 838.7 | 2,497.0 |
| 5 | 4,400 | 13,288.0 | 691.0 | 1,372.2 | 27.9 | 15,379.1 | 5,655.4 | 707.4 | 507.5 | 645.9 | 3,794.5 | 24.67% | 615.2 | 171.2 | 905.8 | 2,695.9 |
| 6 | 4,775 | 14,420.5 | 735.4 | 1,703.0 | 25.7 | 16,884.6 | 6,127.1 | 776.7 | 557.2 | 692.3 | 4,101.0 | 24.29% | 658.5 | 171.2 | 982.4 | 2,923.7 |
| 7 | 5,100 | 15,478.5 | 773.9 | 2,046.6 | 23.6 | 18,322.7 | 6,565.3 | 842.8 | 604.6 | 732.9 | 4,384.9 | 23.93% | 696.3 | 171.2 | 1,053.4 | 3,134.6 |
| 8 | 5,380 | 16,409.0 | 820.5 | 2,398.1 | 21.8 | 19,649.3 | 6,971.5 | 884.2 | 628.8 | 786.0 | 4,672.5 | 23.78% | 727.0 | 171.2 | 1,125.3 | 3,348.5 |
| 9 | 5,580 | 17,102.7 | 855.1 | 2,751.5 | 20.0 | 20,729.3 | 7,265.0 | 932.8 | 663.3 | 829.2 | 4,839.7 | 23.35% | 746.3 | 171.2 | 1,167.1 | 3,472.3 |
| 10 | 5,750 | 17,710.0 | 885.5 | 3,101.8 | 18.4 | 21,715.8 | 7,537.4 | 977.2 | 694.9 | 868.6 | 4,996.7 | 23.01% | 760.1 | 171.2 | 1,206.4 | 3,588.7 |

| Period | D&A | Capex | WC use | Other | Borrowing | Owner cash | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 218.4 | 422.7 | 617.4 | 54.4 | 510.0 | 928.9 | 849.5 |
| 2 | 236.0 | 458.9 | 369.1 | 67.5 | 0.0 | 905.6 | 757.5 |
| 3 | 208.3 | 517.8 | 307.0 | 80.5 | 0.0 | 1,387.3 | 1,061.3 |
| 4 | 205.4 | 629.9 | 92.4 | 89.0 | (510.0) | 1,381.0 | 966.2 |
| 5 | 230.7 | 722.8 | 29.4 | 92.3 | 0.0 | 2,082.1 | 1,332.3 |
| 6 | 261.7 | 810.5 | (66.7) | 92.9 | 0.0 | 2,348.8 | 1,374.6 |
| 7 | 284.0 | 897.8 | (136.4) | 91.6 | 0.0 | 2,565.6 | 1,373.2 |
| 8 | 304.6 | 982.5 | (10.8) | 88.4 | 0.0 | 2,592.9 | 1,269.3 |
| 9 | 321.3 | 1,057.2 | (66.9) | 82.9 | 0.0 | 2,720.4 | 1,217.9 |
| 10 | 336.6 | 976.9 | 118.4 | 86.9 | 0.0 | 2,743.2 | 1,123.2 |

Closing operating balance sheet. **Trade assets** include billed and unbilled receivables. **Inventory+** includes inventory, prepaids, deferred cost and vendor advances. **Trade liabilities** include payables, warranty and accruals. **Deposits** include deferred revenue.

| Period | Trade assets | Inventory+ | PP&E | Oracle | JV | Assets | Trade liabilities | Deposits | Operating liabilities | Debt | Common equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,242.1 | 2,174.1 | 972.4 | 151.5 | 90.6 | 6,062.9 | 1,426.8 | 1,019.1 | 2,741.5 | 3,073.1 | 218.1 |
| 2 | 2,879.3 | 2,699.3 | 1,305.3 | 41.5 | 158.1 | 7,515.7 | 1,889.5 | 1,349.6 | 3,534.8 | 3,073.1 | 877.6 |
| 3 | 3,451.8 | 3,336.7 | 1,656.3 | 0.0 | 238.6 | 9,115.6 | 2,416.2 | 1,725.9 | 4,437.8 | 3,073.1 | 1,574.5 |
| 4 | 3,971.3 | 3,697.4 | 2,080.8 | 0.0 | 327.6 | 10,509.3 | 2,875.7 | 2,054.1 | 5,225.5 | 2,563.1 | 2,690.5 |
| 5 | 4,306.1 | 3,998.6 | 2,572.9 | 0.0 | 419.9 | 11,729.7 | 3,229.6 | 2,306.9 | 5,832.1 | 2,563.1 | 3,304.3 |
| 6 | 4,558.8 | 4,221.2 | 3,121.7 | 0.0 | 512.8 | 12,846.6 | 3,545.8 | 2,532.7 | 6,374.1 | 2,563.1 | 3,879.2 |
| 7 | 4,763.9 | 4,397.4 | 3,735.5 | 0.0 | 604.4 | 13,933.4 | 3,847.8 | 2,748.4 | 6,891.8 | 2,563.1 | 4,448.3 |
| 8 | 5,108.8 | 4,519.3 | 4,413.4 | 0.0 | 692.8 | 15,166.5 | 4,126.3 | 2,947.4 | 7,369.4 | 2,563.1 | 5,203.8 |
| 9 | 5,182.3 | 4,767.7 | 5,149.3 | 0.0 | 775.7 | 16,307.3 | 4,353.2 | 3,109.4 | 7,758.2 | 2,563.1 | 5,955.8 |
| 10 | 5,428.9 | 4,994.6 | 5,789.5 | 0.0 | 862.6 | 17,507.9 | 4,560.3 | 3,257.4 | 8,113.3 | 2,563.1 | 6,801.3 |

### B | Competitive Market

**$35.69 per share**, unfloored **$35.6897**. Committed work and factory utilization lift margin to **18.99%** in period 2. Multi-sourcing then compresses realized hardware prices and gross margins even as volumes rise. R&D and sales coverage stay material and offsets from overhead leverage diminish. Period-10 growth is **3.06%**, approaching **2.00%**, with operating margin at **14.01%**.

| Period | MW | Product | Install | Service | Power | Revenue | Gross profit | R&D | Sales | G&A | EBIT | Margin | SBC | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,776.4 | 5,093.7 | 338.3 | 318.9 | 39.4 | 5,790.3 | 1,906.8 | 318.6 | 252.9 | 328.5 | 1,006.8 | 17.39% | 301.1 | 6.0 | 38.8 | 953.9 |
| 2 | 2,200 | 6,180.0 | 382.5 | 455.0 | 35.9 | 7,053.4 | 2,376.6 | 373.8 | 296.2 | 366.8 | 1,339.7 | 18.99% | 345.6 | 40.1 | 177.8 | 1,111.9 |
| 3 | 2,540 | 6,996.2 | 423.7 | 612.2 | 33.0 | 8,065.1 | 2,627.6 | 419.4 | 346.8 | 395.2 | 1,466.3 | 18.18% | 379.1 | 40.1 | 356.5 | 1,058.4 |
| 4 | 2,710 | 7,381.8 | 443.9 | 779.2 | 30.4 | 8,635.2 | 2,740.9 | 440.4 | 380.0 | 405.9 | 1,514.7 | 17.54% | 380.0 | 47.6 | 366.8 | 1,088.2 |
| 5 | 2,840 | 7,668.0 | 460.1 | 947.1 | 27.9 | 9,103.2 | 2,804.6 | 455.2 | 400.5 | 418.7 | 1,530.1 | 16.81% | 391.4 | 190.4 | 334.9 | 992.0 |
| 6 | 2,940 | 7,938.0 | 476.3 | 1,113.3 | 25.7 | 9,553.2 | 2,867.5 | 477.7 | 420.3 | 429.9 | 1,539.6 | 16.12% | 401.2 | 190.4 | 337.3 | 998.5 |
| 7 | 3,000 | 8,130.0 | 487.8 | 1,274.9 | 23.6 | 9,916.3 | 2,906.9 | 495.8 | 436.3 | 446.2 | 1,528.5 | 15.41% | 406.6 | 190.4 | 334.5 | 989.7 |
| 8 | 3,050 | 8,296.0 | 497.8 | 1,430.3 | 21.8 | 10,245.8 | 2,951.0 | 512.3 | 450.8 | 461.1 | 1,526.8 | 14.90% | 420.1 | 190.4 | 334.1 | 987.9 |
| 9 | 3,090 | 8,435.7 | 506.1 | 1,579.2 | 20.0 | 10,541.1 | 2,982.9 | 527.1 | 463.8 | 474.3 | 1,517.7 | 14.40% | 421.6 | 190.4 | 331.8 | 980.7 |
| 10 | 3,130 | 8,607.5 | 516.5 | 1,721.6 | 18.4 | 10,863.9 | 3,031.9 | 543.2 | 478.0 | 488.9 | 1,521.8 | 14.01% | 434.6 | 190.4 | 332.9 | 983.3 |

| Period | D&A | Capex | WC use | Other | Borrowing | Owner cash | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 184.3 | 322.1 | 442.1 | 40.5 | 510.0 | 843.5 | 771.5 |
| 2 | 192.3 | 275.1 | 180.0 | 45.8 | 0.0 | 803.3 | 671.9 |
| 3 | 186.0 | 346.8 | 122.0 | 48.4 | 0.0 | 727.2 | 556.3 |
| 4 | 150.3 | 354.0 | (24.5) | 47.5 | (510.0) | 351.5 | 245.9 |
| 5 | 145.7 | 364.1 | (69.8) | 45.5 | 0.0 | 797.8 | 510.5 |
| 6 | 152.9 | 372.6 | (92.0) | 43.0 | 0.0 | 827.8 | 484.5 |
| 7 | 158.7 | 376.8 | 72.6 | 39.7 | 0.0 | 659.3 | 352.9 |
| 8 | 163.9 | 389.3 | (139.0) | 35.9 | 0.0 | 865.7 | 423.8 |
| 9 | 168.7 | 400.6 | 53.1 | 31.6 | 0.0 | 664.0 | 297.3 |
| 10 | 173.8 | 347.3 | 58.1 | 32.6 | 0.0 | 719.2 | 294.5 |

| Period | Trade assets | Inventory+ | PP&E | Oracle | JV | Assets | Trade liabilities | Deposits | Operating liabilities | Debt | Common equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,968.7 | 1,910.8 | 885.8 | 171.5 | 76.8 | 5,445.8 | 1,216.0 | 868.5 | 2,380.1 | 3,073.1 | (37.7) |
| 2 | 2,327.6 | 2,186.6 | 1,058.6 | 81.5 | 122.6 | 6,209.1 | 1,481.2 | 1,058.0 | 2,834.9 | 3,073.1 | 270.9 |
| 3 | 2,580.8 | 2,419.5 | 1,284.4 | 16.5 | 171.0 | 6,904.5 | 1,693.7 | 1,209.8 | 3,199.1 | 3,073.1 | 602.1 |
| 4 | 2,676.9 | 2,504.2 | 1,504.6 | 0.0 | 218.5 | 7,336.5 | 1,813.4 | 1,295.3 | 3,404.3 | 2,563.1 | 1,338.8 |
| 5 | 2,730.9 | 2,548.9 | 1,723.1 | 0.0 | 264.0 | 7,699.2 | 1,911.7 | 1,365.5 | 3,572.8 | 2,563.1 | 1,533.1 |
| 6 | 2,770.4 | 2,579.4 | 1,942.8 | 0.0 | 307.0 | 8,031.9 | 2,006.2 | 1,433.0 | 3,734.8 | 2,563.1 | 1,703.7 |
| 7 | 2,875.7 | 2,677.4 | 2,161.0 | 0.0 | 346.7 | 8,493.0 | 2,082.4 | 1,487.4 | 3,865.5 | 2,563.1 | 2,034.2 |
| 8 | 2,868.8 | 2,663.9 | 2,386.4 | 0.0 | 382.5 | 8,733.9 | 2,151.6 | 1,536.9 | 3,984.1 | 2,563.1 | 2,156.4 |
| 9 | 2,951.5 | 2,740.7 | 2,618.3 | 0.0 | 414.2 | 9,156.8 | 2,213.6 | 1,581.2 | 4,090.4 | 2,563.1 | 2,473.1 |
| 10 | 3,041.9 | 2,824.6 | 2,791.8 | 0.0 | 446.7 | 9,537.2 | 2,281.4 | 1,629.6 | 4,206.6 | 2,563.1 | 2,737.3 |

### C | Financing Retrenchment

**$21.77 per share**, unfloored **$21.7724**. The initial **688.8** working-capital use and period-2 revenue contraction reflect the mismatch between billing and commitments. Reduced utilization takes margin to **7.20%** in period 2. Finishing old projects releases capital and a smaller, better-funded order book supports recovery. The period-6 margin of **17.58%** fades to **14.98%** as competitive pricing and ongoing support costs reassert themselves. Period-10 growth is **3.16%** versus **2.00%** long term.

| Period | MW | Product | Install | Service | Power | Revenue | Gross profit | R&D | Sales | G&A | EBIT | Margin | SBC | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,373.1 | 3,904.1 | 299.6 | 293.9 | 39.4 | 4,537.0 | 1,369.8 | 268.7 | 213.9 | 301.7 | 585.5 | 12.90% | 258.6 | 6.0 | 14.1 | 559.0 |
| 2 | 1,160 | 3,241.0 | 238.0 | 360.3 | 35.9 | 3,875.2 | 996.0 | 248.0 | 193.8 | 275.1 | 279.1 | 7.20% | 232.5 | 23.0 | 10.8 | 239.9 |
| 3 | 1,230 | 3,433.2 | 237.5 | 418.5 | 33.0 | 4,122.2 | 1,139.6 | 251.5 | 197.9 | 255.6 | 434.7 | 10.54% | 226.7 | 10.5 | 35.7 | 382.7 |
| 4 | 1,310 | 3,683.5 | 242.7 | 477.6 | 30.4 | 4,434.1 | 1,311.1 | 257.2 | 199.5 | 252.7 | 601.6 | 13.57% | 226.1 | 15.2 | 49.5 | 530.8 |
| 5 | 1,390 | 3,953.9 | 258.4 | 538.0 | 27.9 | 4,778.3 | 1,487.0 | 272.4 | 205.5 | 248.5 | 760.7 | 15.92% | 224.6 | 228.9 | 125.9 | 399.3 |
| 6 | 1,450 | 4,161.5 | 270.5 | 598.9 | 25.7 | 5,056.6 | 1,622.3 | 278.1 | 207.3 | 247.8 | 889.1 | 17.58% | 222.5 | 228.9 | 165.1 | 488.1 |
| 7 | 1,500 | 4,320.0 | 280.8 | 659.1 | 23.6 | 5,283.5 | 1,653.8 | 290.6 | 221.9 | 258.9 | 882.4 | 16.70% | 227.2 | 228.9 | 163.4 | 482.7 |
| 8 | 1,550 | 4,479.5 | 291.2 | 718.4 | 21.8 | 5,510.8 | 1,690.8 | 303.1 | 237.0 | 270.0 | 880.7 | 15.98% | 237.0 | 228.9 | 163.0 | 481.2 |
| 9 | 1,590 | 4,611.0 | 299.7 | 776.4 | 20.0 | 5,707.1 | 1,717.3 | 313.9 | 245.4 | 279.6 | 878.3 | 15.39% | 239.7 | 228.9 | 162.4 | 479.1 |
| 10 | 1,625 | 4,728.8 | 307.4 | 832.8 | 18.4 | 5,887.3 | 1,747.4 | 323.8 | 253.2 | 288.5 | 881.9 | 14.98% | 247.3 | 228.9 | 163.3 | 481.5 |

| Period | D&A | Capex | WC use | Other | Borrowing | Owner cash | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 153.9 | 186.4 | 688.8 | 27.2 | 255.0 | 65.5 | 59.9 |
| 2 | 134.8 | 93.0 | (142.8) | 15.5 | (188.1) | 220.8 | 184.7 |
| 3 | 138.3 | 111.3 | (85.1) | 14.4 | (66.9) | 413.5 | 316.3 |
| 4 | 134.2 | 137.5 | (350.5) | 13.3 | 0.0 | 864.8 | 605.0 |
| 5 | 112.3 | 172.0 | (268.7) | 11.9 | 0.0 | 596.3 | 381.6 |
| 6 | 96.1 | 187.1 | (132.7) | 12.6 | 0.0 | 517.1 | 302.6 |
| 7 | 100.4 | 200.8 | (58.0) | 13.2 | 0.0 | 427.1 | 228.6 |
| 8 | 104.7 | 209.4 | (67.0) | 11.0 | 0.0 | 432.5 | 211.7 |
| 9 | 108.4 | 222.6 | 33.4 | 11.4 | 0.0 | 320.2 | 143.3 |
| 10 | 111.9 | 222.1 | 30.6 | 11.8 | 0.0 | 328.9 | 134.7 |

| Period | Trade assets | Inventory+ | PP&E | Oracle | JV | Assets | Trade liabilities | Deposits | Operating liabilities | Debt | Common equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,814.8 | 1,724.1 | 755.5 | 196.5 | 63.5 | 4,986.6 | 862.0 | 635.2 | 1,792.9 | 2,818.1 | 345.4 |
| 2 | 1,627.6 | 1,550.1 | 778.8 | 131.5 | 79.0 | 4,599.1 | 736.3 | 542.5 | 1,574.5 | 2,630.0 | 364.5 |
| 3 | 1,648.9 | 1,525.2 | 811.8 | 71.5 | 93.4 | 4,583.0 | 783.2 | 577.1 | 1,656.0 | 2,563.1 | 333.7 |
| 4 | 1,507.6 | 1,418.9 | 865.0 | 21.5 | 106.7 | 4,351.9 | 842.5 | 620.8 | 1,758.9 | 2,563.1 | (0.3) |
| 5 | 1,385.7 | 1,385.7 | 946.2 | 0.0 | 118.6 | 4,268.4 | 907.9 | 669.0 | 1,872.5 | 2,563.1 | (197.3) |
| 6 | 1,365.3 | 1,365.3 | 1,037.2 | 0.0 | 131.3 | 4,331.3 | 960.7 | 707.9 | 1,964.3 | 2,563.1 | (226.4) |
| 7 | 1,373.7 | 1,373.7 | 1,137.6 | 0.0 | 144.5 | 4,461.8 | 1,003.9 | 739.7 | 2,039.2 | 2,563.1 | (170.8) |
| 8 | 1,377.7 | 1,377.7 | 1,242.3 | 0.0 | 155.5 | 4,585.4 | 1,047.1 | 771.5 | 2,114.2 | 2,563.1 | (122.1) |
| 9 | 1,426.8 | 1,426.8 | 1,356.5 | 0.0 | 166.9 | 4,809.2 | 1,084.4 | 799.0 | 2,179.0 | 2,563.1 | 36.9 |
| 10 | 1,471.8 | 1,471.8 | 1,466.7 | 0.0 | 178.7 | 5,021.2 | 1,118.6 | 824.2 | 2,238.4 | 2,563.1 | 189.5 |

### D | Input Shortfall

**$21.93 per share**, unfloored **$21.9340**. Constrained output and higher unit costs produce a **2.40% operating loss margin** in period 2. The modeled credit limit then requires repayment of the initial draw, producing a **304.6** owner contribution. Qualification and utilization recover in periods 3–7. Lost follow-on designs and price competition limit the mature business to a **15.33%** operating margin. Period-10 growth is **3.56%** versus **2.00%** long term. D is slightly above C because it eventually recovers more equipment volume. Its earlier operating and funding stress is more severe.

| Period | MW | Product | Install | Service | Power | Revenue | Gross profit | R&D | Sales | G&A | EBIT | Margin | SBC | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,107.2 | 3,218.2 | 235.6 | 288.0 | 39.4 | 3,781.3 | 948.4 | 245.6 | 187.6 | 260.2 | 254.9 | 6.74% | 226.9 | 6.0 | 5.4 | 238.3 |
| 2 | 960 | 2,752.8 | 194.1 | 338.7 | 35.9 | 3,321.4 | 624.5 | 249.1 | 189.3 | 265.7 | (79.6) | (2.40%) | 215.9 | 23.0 | 0.0 | (107.3) |
| 3 | 1,280 | 3,615.6 | 242.5 | 394.0 | 33.0 | 4,285.1 | 1,004.7 | 300.0 | 222.8 | 312.8 | 169.1 | 3.95% | 252.8 | 6.0 | 3.5 | 153.6 |
| 4 | 1,530 | 4,274.9 | 272.8 | 465.8 | 30.4 | 5,043.9 | 1,364.4 | 322.8 | 237.1 | 322.8 | 481.7 | 9.55% | 272.4 | 23.5 | 18.9 | 432.3 |
| 5 | 1,740 | 4,833.5 | 297.2 | 548.9 | 27.9 | 5,707.5 | 1,701.5 | 336.7 | 251.1 | 325.3 | 788.3 | 13.81% | 274.0 | 222.5 | 47.8 | 510.0 |
| 6 | 1,880 | 5,226.4 | 313.6 | 638.2 | 25.7 | 6,203.9 | 1,951.8 | 347.4 | 260.6 | 322.6 | 1,021.2 | 16.46% | 285.4 | 222.5 | 103.4 | 686.6 |
| 7 | 1,970 | 5,456.9 | 327.4 | 728.9 | 23.6 | 6,536.9 | 2,095.0 | 359.5 | 268.0 | 320.3 | 1,147.1 | 17.55% | 287.6 | 222.5 | 231.2 | 684.3 |
| 8 | 2,040 | 5,650.8 | 339.0 | 818.4 | 21.8 | 6,830.0 | 2,115.7 | 375.7 | 280.0 | 334.7 | 1,125.4 | 16.48% | 293.7 | 222.5 | 225.7 | 667.6 |
| 9 | 2,100 | 5,838.0 | 350.3 | 905.7 | 20.0 | 7,114.0 | 2,153.4 | 391.3 | 291.7 | 348.6 | 1,121.8 | 15.77% | 298.8 | 222.5 | 224.8 | 664.6 |
| 10 | 2,150 | 5,998.5 | 359.9 | 990.2 | 18.4 | 7,367.0 | 2,197.7 | 405.2 | 302.0 | 361.0 | 1,129.4 | 15.33% | 309.4 | 222.5 | 226.7 | 669.9 |

| Period | D&A | Capex | WC use | Other | Borrowing | Owner cash | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 132.7 | 172.1 | 348.7 | 15.1 | 255.0 | 90.0 | 82.3 |
| 2 | 126.4 | 99.6 | (40.9) | 10.0 | (255.0) | (304.6) | (254.8) |
| 3 | 143.7 | 150.0 | 96.2 | 12.9 | 128.3 | 166.6 | 127.4 |
| 4 | 155.9 | 196.7 | (42.0) | 15.1 | (128.3) | 290.0 | 202.9 |
| 5 | 146.9 | 234.0 | (2.7) | 14.3 | 0.0 | 411.4 | 263.2 |
| 6 | 117.9 | 260.6 | (99.2) | 15.5 | 0.0 | 627.6 | 367.3 |
| 7 | 117.7 | 268.0 | (44.2) | 13.1 | 0.0 | 565.1 | 302.4 |
| 8 | 122.9 | 280.0 | 2.1 | 13.7 | 0.0 | 494.8 | 242.2 |
| 9 | 128.1 | 291.7 | (5.8) | 14.2 | 0.0 | 492.5 | 220.5 |
| 10 | 132.6 | 268.9 | (18.0) | 14.7 | 0.0 | 536.9 | 219.8 |

| Period | Trade assets | Inventory+ | PP&E | Oracle | JV | Assets | Trade liabilities | Deposits | Operating liabilities | Debt | Common equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,361.3 | 1,626.0 | 747.5 | 211.5 | 51.4 | 4,429.8 | 756.3 | 529.4 | 1,581.3 | 2,818.1 | 0.2 |
| 2 | 1,328.6 | 1,461.4 | 780.7 | 151.5 | 61.3 | 4,215.7 | 664.3 | 465.0 | 1,424.9 | 2,563.1 | 197.5 |
| 3 | 1,542.6 | 1,671.2 | 845.0 | 93.5 | 74.2 | 4,658.7 | 857.0 | 599.9 | 1,752.6 | 2,691.4 | 184.5 |
| 4 | 1,664.5 | 1,765.4 | 940.8 | 38.5 | 89.3 | 4,930.7 | 1,008.8 | 706.1 | 2,010.6 | 2,563.1 | 326.8 |
| 5 | 1,769.3 | 1,883.5 | 1,066.4 | 0.0 | 103.6 | 5,255.0 | 1,141.5 | 799.0 | 2,236.2 | 2,563.1 | 425.5 |
| 6 | 1,861.2 | 1,861.2 | 1,209.1 | 0.0 | 119.1 | 5,482.7 | 1,240.8 | 868.5 | 2,404.9 | 2,563.1 | 484.4 |
| 7 | 1,895.7 | 1,895.7 | 1,359.4 | 0.0 | 132.2 | 5,715.2 | 1,307.4 | 915.2 | 2,518.2 | 2,563.1 | 603.7 |
| 8 | 1,980.7 | 1,912.4 | 1,516.5 | 0.0 | 145.8 | 5,987.7 | 1,366.0 | 956.2 | 2,617.8 | 2,563.1 | 776.5 |
| 9 | 1,991.9 | 1,991.9 | 1,680.1 | 0.0 | 160.1 | 6,256.2 | 1,422.8 | 996.0 | 2,714.4 | 2,563.1 | 948.5 |
| 10 | 2,062.8 | 1,989.1 | 1,816.5 | 0.0 | 174.8 | 6,475.3 | 1,473.4 | 1,031.4 | 2,800.4 | 2,563.1 | 1,081.6 |

### E | Creditor Restructuring

**$0.00 per share**, unfloored **negative $3.5961**. The middle case assumes a restructuring at period 4 around the 2030 maturity, after **1,650.000** of cash consumption. The recovery fractions and allowance for other senior claims are judgments. The asset base uses September reference balances, so the waterfall is indicative of the cushion protecting creditors and common. Cash is included in recovery at the distress date. It gets no separate asset addition. Capstone’s restructuring provides a precedent for operations continuing after creditor intervention in distributed generation. [Bloom Energy, Q3 Form 10-Q, balance sheet and Notes 6–9 and 12](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), [Capstone Green Energy, September 2023 Form 8-K, Items 1.01 and 1.03](https://www.sec.gov/Archives/edgar/data/1009759/000155837023016108/cgrn-20230926x8k.htm)

| Waterfall | Model input | Recovery or claim |
|---|---:|---:|
| Available parent cash after modeled cash consumption | 2,217.379 excess + 250.000 operating − 1,650.000 consumed | 817.379 |
| Billed receivables | 70% × 634.743 | 444.320 |
| Contract assets | 35% × 858.646 | 300.526 |
| Inventory, advances and other working assets | 30% × 1,550.538 | 465.161 |
| PP&E | 45% × 539.726 | 242.877 |
| JV interests | 50% × 28.236 | 14.118 |
| **Gross recovery** |  | **2,284.381** |
| Financing claims | Face debt and financial lease/managed-services payment value | (2,563.084) |
| Trade and accrual claims | 85% × 1,041.695 | (885.441) |
| Deposit and deferred-revenue claims | 40% × 754.380 | (301.752) |
| Administration and other priority claims | Judgment | (125.000) |
| **Pre-floor common residual at period 4** |  | **(1,590.896)** |

### Terminal and equity bridge

Period 11 grows each period-10 revenue category at \(g\) and preserves its operating margin. The steady-state reinvestment formula sets total investment. Period-10 capex is calibrated so maintaining its capex, ordinary D&A, working-capital and affiliate investment ratios at \(g\) reproduces that total. The effective marginal borrowing share in period 11 is zero because the documented revolving facility is finite and the model assumes only principal-for-principal refinancing thereafter. The **2,563.084** of refinanced core debt remains outstanding and its interest is charged. Owner cash flow is discounted at \(r\) for all periods, including E. Discount factors use repeated decimal multiplication.

| ID | \(g\) | Period-11 revenue | NOPAT | Interest | NI to common | Net investment | Net borrowing | Owner cash | Terminal value | PV terminal | PV periods 1–10 | Excess assets | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.00% | 22,367.235 | 3,859.919 | 171.214 | 3,700.194 | 827.126 | 0 | 2,873.069 | 45,316.544 | 18,555.219 | 11,324.972 | 2,217.379 | 103.6995 |
| B | 2.00% | 11,081.197 | 1,164.212 | 190.437 | 1,005.871 | 249.296 | 0 | 756.575 | 10,307.559 | 4,220.512 | 4,608.947 | 2,217.379 | 35.6897 |
| C | 2.00% | 6,005.032 | 674.671 | 228.883 | 494.601 | 144.469 | 0 | 350.132 | 4,770.191 | 1,953.193 | 2,568.520 | 2,217.379 | 21.7724 |
| D | 2.00% | 7,514.348 | 864.027 | 222.476 | 686.650 | 185.017 | 0 | 501.634 | 6,834.247 | 2,798.337 | 1,773.413 | 2,217.379 | 21.9340 |

## Material assumptions and evidence

All sources were retrieved **November 30, 2026**. Filing balances and historical earnings are sourced. Forecast amounts, recovery fractions, timing and long-run ratios are judgments. Schedule arithmetic, rates applied to balances, and present values are derived.

| Assumption | Value and coverage | Evidence and limitation |
|---|---|---|
| Q4 2026 bridge | **A–D.** FY2026 revenue at management’s **4,500.000** midpoint less reported nine-month **3,052.256** gives Q4 **1,447.744**. Q4 category allocations are product **1,257.744**, installation **100**, service **79**, and electricity **11**. Product before **45** of Oracle amortization is **1,302.744**. Gross margins before that amortization are **38%, 0%, 19%, 30%** by category. R&D, sales and G&A are **64, 58, 78**. This yields GAAP-basis gross profit **468.353** and EBIT **268.353**. | The Q4 revenue estimate is above Q3 revenue of **1,235.837**. Q4 operating margin of **18.54%** is close to Q3’s **18.24%**. The estimate implies FY2026 GAAP-basis EBIT of **748.229**. Adding back the filed nine-month SBC and a Q4 SBC estimate near Q3’s level produces approximately **982** before the smaller adjustments, within management’s **960–1,030** non-GAAP range. The issuer did not give standalone Q4 category or GAAP guidance. [Bloom Energy, October 22 Form 8-K, Exhibit 99.1, 2026 Outlook and reconciliations](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066890/ex991_q326financialresults.htm), [Bloom Energy, Q3 Form 10-Q, Statements of Operations and Note 10](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) |
| Calendar and interim cash | **A–D.** Allocate Q4 evenly across months. Period 1 takes December plus eleven months of the 2027 operating plan. October–November uses two-thirds of Q4 earnings, **170** Q4 capex, **15** Q4 ordinary D&A, **105** working-capital investment, **8** affiliate investment, **1** interest and **2%** cash tax on pretax operating earnings. Those two months use **13.341** of normalized cash. The model adds **12.680** of estimated after-tax excess-cash interest at a **3.5%** annual yield before the valuation date. No October–November cash flows enter period 1. | No interim financial statements establish collections, purchases or the monthly cut of Q4. The **105** working-capital use reflects continued investment after the Q3 build and is allocated as **65** trade assets, **65** inventory and prepaids, **15** trade liabilities, and **10** deposits. The cash-yield assumption is approximately consistent with reported Q3 interest income. Period 1’s revenues of **6,794**, **5,790**, **4,537** and **3,781** compare with about **5,791** from annualizing the Q4 estimate. A requires further accepted volume, B stays near that pace, and C and D explicitly assume interrupted funding or production. [Bloom Energy, Q3 Form 10-Q, cash-flow statement, Note 3 and MD&A Operating and Investing Activities](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) |
| Excess assets and operating reserve | **A–D.** September unrestricted cash **2,486.702**, less **250.000** parent reserve and **18.662** Korean JV cash, gives **2,218.040**. The interim adjustments give **2,217.379**. Restricted cash of **21.444** remains operating collateral. I assume the **2.950** October Korean loan was repaid out of local cash, leaving **15.712** of that cash inside operating assets. No separate marketable-asset uplift or interest income enters forecast earnings. | **250** represents roughly three weeks of Q3 costs and operating expenses. The local loan settlement and actual November cash are unverified. Excluding the whole JV cash balance from parent excess is a conservative accessibility assumption. [Bloom Energy, Q3 Form 10-Q, pp. 3–4 and Notes 4, 8 and 11](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) |
| Liability classification and ownership | **A–D.** Loans, both convertibles, **4.619** of finance leases and **35.694** of discounted managed-services cash principal are financing. The remaining **149.301** of managed-services carrying liability stays operating against the related Energy Servers. Operating leases, deposits and deferred revenue, warranty, accruals, deferred JV profit and other non-debt liabilities are operating. The model keeps ordinary lease costs inside operating margins and assumes a stable net position for other operating assets and liabilities. The filings identify no separately quantified pension liability for the model. | Note 9 distinguishes cash payments from the carrying amount expected to offset associated assets at lease end. No conversion shares are added because the model refinances existing debt and charges its interest. Minority earnings are allocated at **0.14% of sales**, near the nine-month 2026 ratio, and paid out. The opening **30.233** noncontrolling equity stays flat. [Bloom Energy, Q3 Form 10-Q, balance sheet, Notes 8–9, 11 and 15](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) |
| Borrowing and refinance | **A–D.** Book financing debt is **2,516.762**, and book operating invested capital is **1,963.110 + 2,516.762 − 2,218.040 = 2,261.832**. In periods 1–3 the model applies \(L\) to net investment within the lesser of the scenario credit cap and conservative EBIT-based coverage and secured leverage limits. Caps are **510** in A and B and **255** in C and D. Incremental draws cost **6.68%**. They are repaid by period 4. Opening core debt costs **6** annually before refinancing, including modeled lease and facility costs. The 2030 maturity gets **15 days** at the new rate in period 4. Core refinance rates are **6.68%, 7.43%, 8.93%, 8.68%** in A–D. | Bloom’s **510** is funded availability following letters of credit. The facility discloses spread ranges and covenants, including **3.25×** secured leverage and **3.00×** interest coverage. The model uses EBIT proxies, a judgmental half-availability stress cap for C and D, and Treasury plus scenario spreads for maturity funding. Actual covenant EBITDA, lender offers and future collateral values are unavailable. The 2029 note is small relative to the 2030 maturity, and its refinancing cost is covered by the pre-maturity interest allowance. [Bloom Energy, FY2025 Form 10-K, Note 8, Revolving Credit Facility](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), [Bloom Energy, Q3 Form 10-Q, Note 8 and Liquidity](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) |
| Accepted product volume and price | **A–D.** Product is accepted MW times realized hardware price before remaining Oracle amortization. December’s price is **3.00 per MW**. FY2027 plan inputs are **2,050 / 3.05** in A, **1,780 / 2.92** in B, **1,340 / 2.89** in C, and **1,050 / 2.96** in D, shown as MW / price. Period-2 to period-10 prices are A **3.05, 3.04, 3.03, 3.02, 3.02, 3.035, 3.05, 3.065, 3.08**. B **2.85, 2.78, 2.73, 2.70, 2.70, 2.71, 2.72, 2.73, 2.75**. C **2.85, 2.84, 2.85, 2.86, 2.87, 2.88, 2.89, 2.90, 2.91**. D **2.93, 2.87, 2.83, 2.80, 2.78, 2.77, 2.77, 2.78, 2.79**. | Bloom reported higher product acceptances, and discussed expanding annual Fremont capacity from **1 GW to 2 GW** with room for approximately **5 GW**. A adds capacity outside that limit by period 7. NTT shipments were scheduled to start in 2027, and AEP’s Cheyenne project targeted full operation by end-2028. AEP’s disclosed **$2.65 billion** equipment purchase commitments establish an order-size reference. Public contract terms leave the matching accepted MW, mix and net price unresolved, so modeled prices are judgments. Mainspring’s AEP order supports B’s price erosion. [Bloom Energy, FY2025 Form 10-K, MD&A Capacity Expansion](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), [AEP, FY2025 results, Exhibit 99.1 Strategic Highlights](https://www.sec.gov/Archives/edgar/data/4904/000000490426000011/a4q20258kpressreleaseex991.htm), [NTT DATA, November agreement, shipment timing](https://www.nttdata.com/en-us/news/2026/ntt-data-announces-agreement-with-bloom-energy), [AEP, Cheyenne announcement](https://www.aep.com/news/stories/view/12314/), [Mainspring, October AEP agreement](https://www.mainspringenergy.com/news/mainspring-energy-signs-landmark-1-6-gw-agreement-with-aep-for-reliable-affordable-power-capacity) |
| Installation, service and electricity | **A–D.** Installation revenue as a share of gross equipment sales moves from **5.7% to 5.0%** in A, **6.4% to 6.0%** in B, **7.5% to 6.5%** in C, and **7.1% to 6.0%** in D. Opening service fleet is an estimated **2,550 MW**. Net additions are acceptances times **82% / 78% / 72% / 73%**, less fleet retirements of **5.5% / 6.5% / 7.5% / 7.8%** in A–D. Average service fleet earns **0.108 / 0.101 / 0.099 / 0.100** per MW per year. FY2027 electricity starts at **39**, then falls **8%** annually through period 10, with the small residual growing at \(g\) thereafter. | Bloom reports more than **1.4 GW** historically deployed in its brochure. The opening fleet adds estimated later deployments and is a modeled base. Service fees are benchmarked against **260.150** of trailing service revenue and the assumed fleet. The filing identifies product performance guarantees, replacement costs, installation mix and legacy electricity run-off. [Bloom Energy, Energy Server brochure, deployed capacity](https://www.bloomenergy.com/resource/the-bloom-energy-server-brochure/), [Bloom Energy, Q3 Form 10-Q, MD&A Revenue and Gross Profit](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) |
| Gross margin and overhead | **A–D.** The FY2027 gross product margins before Oracle are **39.0%, 37.3%, 35.0%, 28.5%**. In A the product margin peaks at **40.5%** in period 3 and fades to **37.5%** while service reaches **27.0%**. In B the product margin peaks at **37.6%** in period 2 and fades to **31.5%**, with service at **17.7%**. C’s margin trough is **31.0%** on product in period 2 and its terminal product/service margins are **33.6% / 18.0%**. D troughs at **23.5%** on product in period 2 and ends at **33.5% / 17.9%**. Period-10 installation gross margins are **6.0%, 2.0%, 1.0%, 1.5%**, and electricity is **30%** in all years. Period-10 R&D/sales/G&A ratios are **4.5/3.2/4.0%**, **5.0/4.4/4.5%**, **5.5/4.3/4.9%**, and **5.5/4.1/4.9%**. SBC is included, declining to **3.5%, 4.0%, 4.2%, 4.2%** of sales. The schedules show the annual expenses and margin progression. | Research found Q3 product, service and installation gross margins of **37.9%, 17.8%, and negative 4.8%**. Bloom identifies lower materials, labor and overhead from manufacturing improvements. The model excludes the prior-tariff recovery from recurring margin and retains ongoing warranty expense. A assumes repeat deployments spread overhead and support service learning. B passes more savings to buyers. C’s utilization recovers after retrenchment and D incurs a requalification cost and utilization trough. FuelCell Energy’s gross service losses demonstrate the cost of weak replacement economics. [Bloom Energy, Q3 2026 Form 10-Q, p. 4, Note 6 and MD&A Gross Profit and Operating Expenses](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), [FuelCell Energy, July 2026 Form 10-Q, MD&A Service Agreements](https://www.sec.gov/Archives/edgar/data/886128/000110465926104501/fcel-20260731x10q.htm) |
| Oracle consideration and affiliates | **A–D.** October–November releases **30** of the **306.500** prepaid balance. Subsequent amortization is A **125, 110, 41.5**. B **105, 90, 65, 16.5**. C **80, 65, 60, 50, 21.5**. D **65, 60, 58, 55, 38.5**. This reduces reported product revenue and gross profit, then unwinds a prepaid balance in the owner cash bridge. Net affiliate cash investment starts at **0.8%, 0.7%, 0.6%, 0.4%** of sales and ends at **0.4%, 0.3%, 0.2%, 0.2%**. Normalized separate equity-method earnings are zero. | Note 3 says the customer asset is amortized as Oracle systems deliver. Note 7 identifies equity-method losses driven largely by profit deferral, which reverses over the assets’ lives. The project contribution schedule and distributable JV returns remain uncertain. The model funds affiliate investments without assuming incremental JV distributions or valuing the JV balances separately. [Bloom Energy, Q3 Form 10-Q, Notes 3 and 7](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) |
| Working capital and capex | **A–D.** Trade liabilities as a share of revenue stay at **21%, 21%, 19%, 20%** and deposits/deferred revenue at **15%, 15%, 14%, 14%**. Trade assets start at **33%, 34%, 40%, 36%** and end at **25%, 28%, 25%, 28%**. Inventory and other working assets start at **32%, 33%, 38%, 43%** and end at **23%, 26%, 25%, 27%**. In period 2 the stressed asset ratios are **42%/40%** in C and **40%/44%** in D. The balances imply terminal net WC of **12%, 18%, 17%, 21%** of sales. FY2027 capex rates are **5.8%, 5.0%, 3.2%, 3.5%** before adding December’s separate capex. Period-10 capex/ordinary D&A ratios are **4.498%/1.550%**, **3.197%/1.600%**, **3.772%/1.900%**, and **3.650%/1.800%**. | FY2025 cash capex was **56.759** and trailing capex **254.264**. Q3 alone was **153.487**, and Bloom cited Fremont tenant improvements as a major driver of the increase. Management estimated **100–150** of incremental Fremont investment per added GW within the existing expansion envelope. The model includes ongoing production, replacement and growth capex. Working-capital schedules use gross operating assets and funding to distinguish cash conversion from borrowing. Fluence’s filing supports the risk of inventory and advances rising before receipts. Maintenance and growth capex and customer-level collection cohorts are unavailable. [Bloom Energy, FY2025 Form 10-K, p. 88 and MD&A Capacity Expansion](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), [Bloom Energy, Q3 Form 10-Q, balance sheet, Notes 3 and 6, and MD&A cash flows](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), [Fluence Energy, FY2026 Form 10-K, MD&A Operating Activities](https://www.sec.gov/Archives/edgar/data/1868941/000186894126000057/flnc-20260930.htm) |
| Tax and loss carryforwards | **A–D.** Mature tax is **25%**, built from **21%** federal plus **4 points** for state and jurisdictional effects. Model domestic profit share is **90%**. Opening usable federal losses are **1,450**, split into **450** of uncapped legacy losses and **1,000** subject to an **80%** cap after legacy use. Eligible losses reduce federal tax and carry a **2%** modeled state benefit. Opening usable credits are **25**, limited to half eligible tax in a period. Remaining legacy losses and credits are dropped after period 8. D’s period-2 domestic loss adds to the capped pool. Terminal periods have mature tax. | Bloom reported about **2,300** in federal NOLs and **54.5** of federal research and investment credits at FY2025 year-end. The opening NOL judgment reserves **600** for modeled 2026 utilization and **250** for expiration, limits and reconciliation uncertainty. Actual tax basis and ownership limitations are unavailable. Nine-month book tax was **2.732** and cash taxes paid **5.689** on **524.255** pretax income, or about **0.52%** and **1.09%** respectively. The model recognizes cash utilization and excludes a potential noncash valuation-allowance release. [Bloom Energy, FY2025 Form 10-K, Note 15, tax carryforwards](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), [Bloom Energy, Q3 Form 10-Q, pp. 4 and 8 and Note 14](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), [IRS, Form 1120 instructions, NOL deduction and Schedule J tax computation](https://www.irs.gov/instructions/i1120) |
| Long-run growth and returns | **A–D.** \(g\) is **3.00%** in A, allowing modest real growth from recurring fleet deployments, and **2.00%** in B–D, roughly inflation with a mature competitive footprint. \(R\) is **14.00%** in A and **9.34%** in B–D. The historical check uses EBIT after **25%** tax divided by closing book equity plus reported loan debt less cash above the **250** reserve. This standardized series excludes lease and managed-services debt for comparability. | Bloom’s historical inputs and resulting ROIC are FY2023 **(208.907 × 0.75)/952.710 = −16.45%**, FY2024 **(22.909 × 0.75)/1,161.157 = 1.48%**, FY2025 **(72.802 × 0.75)/1,206.734 = 4.52%**, and trailing September 2026 **(567.405 × 0.75)/2,202.857 = 19.32%**. Bloom’s full-year history supports a substantial haircut to the latest trailing return. Wärtsilä reported group pretax ROCE of **17.1%** in 2023 and materially higher returns in 2024–25. Its equipment and service mix supports the possibility of **14%** after-tax incremental returns for A. Its group ROCE and Bloom’s incremental \(R\) differ in scope and tax basis. [Bloom Energy, FY2023 Form 10-K, Item 8 balance sheet and operations](https://www.sec.gov/Archives/edgar/data/1664703/000162828024005035/be-20231231.htm), [Bloom Energy, FY2025 Form 10-K, pp. 82–83](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), [Bloom Energy, Q3 2026 Form 10-Q, pp. 3–4](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), [Wärtsilä, Financial Information, historical ROCE series](https://www.wartsila.com/investors/financial-information), [Federal Reserve, July 2026 Monetary Policy Report, Statement on Longer Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm) |
| Sensitivity conventions | The rate tests hold the explicit operating forecast fixed. For B–D, \(R=r\) also moves in the terminal formula. The no-borrowing test removes incremental facility draws, repayments and their interest, while retaining existing-debt refinancing. The pre-fade test holds operating margin, capex, ordinary D&A and all four working-capital ratios at periods **3, 2, 6 and 7** for A–D, respectively. Oracle’s prepaid asset still amortizes on schedule. Terminal total investment still follows \(g/R\), with remaining investment classified as other. | A is frozen when product gross margin peaks, B before competitive erosion, C at the post-retrenchment recovery peak, and D at the recovery peak after requalification. The test preserves each scenario’s revenue path. The script checks the opening balance, every closing balance, the warrant amortization roll, the period-10 growth tolerance and base terminal investment reconciliation. [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/BE/BE-20261130T211346Z-c6d8/workings/03-model-dcf.ps1) |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | **23.01%** | Product gross margin **37.5%**, service gross margin **27%**, and R&D/sales/G&A totaling **11.7%** of revenue. Capex remains **4.498%** of revenue. | Repeat-site qualification and solid-oxide process and field know-how persist in the product business, which remains the dominant category. New installations replenish finite service cohorts. | **14.00%**. \(r=9.34\%\). **21.43%** of NOPAT reinvested. | Wärtsilä’s equipment-and-service business reported **17.1% pretax ROCE** in 2023, with higher returns in 2024–25. A’s after-tax incremental return is a judgment below Bloom’s own **19.32%** trailing closing-capital return. [Wärtsilä, historical ROCE](https://www.wartsila.com/investors/financial-information) |
| B | **14.01%** | Product gross margin **31.5%**, service **17.7%**, and **13.9%** of revenue in operating expenses. Capex **3.197%**. | None. Buyers qualify competing suppliers and legacy service retention runs off by cohort. | **9.34%**. **21.41%** of NOPAT reinvested. | None at \(r\). |
| C | **14.98%** | Tighter project selection and recovered utilization support **33.6%** product gross margin. Smaller scale leaves **14.7%** of revenue in operating expenses. Capex **3.772%**. | None beyond the remaining installed cohorts. | **9.34%**. **21.41%** of NOPAT reinvested. | None at \(r\). |
| D | **15.33%** | Requalified production reaches **33.5%** product gross margin and service **17.9%**. Replacing lost designs requires continuing sales and engineering expense. Capex **3.650%**. | None. The qualification disruption breaks the repeat-deployment advantage. | **9.34%**. **21.41%** of NOPAT reinvested. | None at \(r\). |

## Sensitivities

USD per share, floored at zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 123.81 | 89.14 | 103.54 | 105.54 |
| B | 39.34 | 32.74 | 35.53 | 42.28 |
| C | 23.49 | 20.35 | 21.74 | 23.54 |
| D | 24.24 | 20.06 | 21.90 | 23.73 |
| E | 0.00 | 0.00 | N/A | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Repeat Deployments | 0.35 | $103.70 |
| B | Competitive Market | 0.40 | $35.69 |
| C | Financing Retrenchment | 0.15 | $21.77 |
| D | Input Shortfall | 0.05 | $21.93 |
| E | Creditor Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$54.93** |