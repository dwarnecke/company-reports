# ServiceNow (NOW) — Stage 3: Model

**Figure labels:** [S] sourced; [M] management guidance; [D] derived; [J] judgment. Forecast schedules and valuations are derived. Period 1 ends November 24, 2027; each subsequent period ends November 24 through 2036. Amounts are USD millions except per-share amounts.

**Constants —** `r = 9.32% [D] = 4.91% nominal 10-year Treasury par yield [S, November 24, 2026, Treasury daily curve, 10 Yr column] + 4.41% implied U.S. equity-risk premium [S, November 1, 2026, trailing 12 months with adjusted payout]`; valuation date November 24, 2026 [S, shell]; diluted shares 1,043.011 million [S]; excess assets $8,199.4 [D/J]; `L = 36.4888% [D]`; units USD millions except rates and per-share amounts. Sources retrieved November 24, 2026: [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 24 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Aswath Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

## O1 — Control Tower

ServiceNow becomes a durable governance and action layer for heterogeneous enterprise agents. Subscription growth slows gradually from its present rate, but cross-selling, consumption and security products sustain growth and operating leverage. Period-10 revenue growth is 3.98%, within one percentage point of terminal `g = 3.00%`.

All costs below include SBC; it is never added back.

### Income schedule

| Period | Subscription | Professional | Revenue | SBC expense | Other operating costs | Operating income | Interest | Tax | Net income | Ending NOL |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 18,447.4 | 490.1 | 18,937.5 | 2,745.9 | 13,919.1 | 2,272.5 | 376.2 | 436.1 | 1,460.2 | 0.0 |
| P2 | 21,583.5 | 529.3 | 22,112.8 | 3,095.8 | 15,921.2 | 3,095.8 | 369.3 | 627.1 | 2,099.4 | 0.0 |
| P3 | 24,821.0 | 566.4 | 25,387.3 | 3,300.4 | 18,025.0 | 4,062.0 | 364.4 | 850.4 | 2,847.1 | 0.0 |
| P4 | 28,047.7 | 600.4 | 28,648.1 | 3,437.8 | 20,053.6 | 5,156.7 | 362.1 | 1,102.7 | 3,691.8 | 0.0 |
| P5 | 31,132.9 | 630.4 | 31,763.3 | 3,494.0 | 21,916.7 | 6,352.7 | 362.1 | 1,377.8 | 4,612.7 | 0.0 |
| P6 | 33,934.9 | 655.6 | 34,590.5 | 3,459.1 | 23,521.5 | 7,609.9 | 365.0 | 1,666.3 | 5,578.6 | 0.0 |
| P7 | 36,310.3 | 675.3 | 36,985.6 | 3,328.7 | 25,150.2 | 8,506.7 | 370.0 | 1,871.4 | 6,265.3 | 0.0 |
| P8 | 38,307.4 | 695.5 | 39,002.9 | 3,120.2 | 26,522.0 | 9,360.7 | 377.1 | 2,066.2 | 6,917.4 | 0.0 |
| P9 | 40,031.3 | 716.4 | 40,747.6 | 2,852.3 | 27,708.4 | 10,186.9 | 386.6 | 2,254.1 | 7,546.2 | 0.0 |
| P10 | 41,632.5 | 737.9 | 42,370.4 | 2,542.2 | 28,811.9 | 11,016.3 | 398.7 | 2,442.1 | 8,175.6 | 0.0 |

### Owner-cash-flow schedule

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Ending debt | Owner cash flow | Discount factor | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,515.0 | 662.8 | 94.7 | 378.8 | (378.8) | (138.2) | 7,385.8 | 1,700.7 | 0.914746 | 1,555.7 |
| P2 | 1,658.5 | 840.3 | 110.6 | 442.3 | (265.4) | (96.8) | 7,289.0 | 2,267.9 | 0.836760 | 1,897.7 |
| P3 | 1,777.1 | 1,015.5 | 126.9 | 507.7 | (126.9) | (46.3) | 7,242.7 | 2,927.7 | 0.765422 | 2,240.9 |
| P4 | 1,862.1 | 1,145.9 | 143.2 | 573.0 | 0.0 | 0.0 | 7,242.7 | 3,691.8 | 0.700167 | 2,584.9 |
| P5 | 1,905.8 | 1,270.5 | 158.8 | 635.3 | 158.8 | 58.0 | 7,300.6 | 4,511.8 | 0.640475 | 2,889.7 |
| P6 | 1,902.5 | 1,383.6 | 166.0 | 622.6 | 269.8 | 98.4 | 7,399.1 | 5,407.2 | 0.585871 | 3,167.9 |
| P7 | 1,849.3 | 1,479.4 | 170.1 | 591.8 | 392.0 | 143.1 | 7,542.1 | 6,016.3 | 0.535923 | 3,224.3 |
| P8 | 1,755.1 | 1,560.1 | 171.6 | 546.0 | 522.6 | 190.7 | 7,732.8 | 6,585.4 | 0.490234 | 3,228.4 |
| P9 | 1,629.9 | 1,629.9 | 171.1 | 489.0 | 660.1 | 240.9 | 7,973.7 | 7,127.0 | 0.448439 | 3,196.0 |
| P10 | 1,694.8 | 1,694.8 | 169.5 | 423.7 | 593.2 | 216.4 | 8,190.1 | 7,798.8 | 0.410208 | 3,199.1 |

### Operating balance sheet

“Other operating assets” is the balancing gross asset against modeled operating liabilities after the change in normalized operating working capital. Equity is the post-distribution/contribution book-equity plug; no shares are issued.

| Period | Operating cash | Other operating assets | PP&E | Intangibles | Goodwill | Reinvestment assets | Excess assets | Total assets | Operating liabilities | Debt | Equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 946.9 | 9,574.8 | 2,072.8 | 2,814.0 | 10,012.0 | 378.8 | 8,199.4 | 33,998.6 | 13,757.3 | 7,385.8 | 12,855.5 | 0.0 |
| P2 | 1,105.6 | 11,833.3 | 1,984.6 | 2,084.0 | 10,012.0 | 821.0 | 8,199.4 | 36,039.9 | 16,064.0 | 7,289.0 | 12,686.9 | 0.0 |
| P3 | 1,269.4 | 14,175.3 | 1,923.0 | 1,384.0 | 10,012.0 | 1,328.8 | 8,199.4 | 38,291.8 | 18,442.9 | 7,242.7 | 12,606.3 | 0.0 |
| P4 | 1,432.4 | 16,524.3 | 1,856.8 | 734.0 | 10,012.0 | 1,901.7 | 8,199.4 | 40,660.6 | 20,811.7 | 7,242.7 | 12,606.3 | 0.0 |
| P5 | 1,588.2 | 18,790.5 | 1,751.6 | 204.0 | 10,012.0 | 2,537.0 | 8,199.4 | 43,082.5 | 23,074.8 | 7,300.6 | 12,707.2 | 0.0 |
| P6 | 1,729.5 | 20,869.0 | 1,436.7 | 0.0 | 10,012.0 | 3,159.6 | 8,199.4 | 45,406.2 | 25,128.6 | 7,399.1 | 12,878.5 | 0.0 |
| P7 | 1,849.3 | 22,659.3 | 1,066.8 | 0.0 | 10,012.0 | 3,751.4 | 8,199.4 | 47,538.2 | 26,868.6 | 7,542.1 | 13,127.5 | 0.0 |
| P8 | 1,950.1 | 24,195.5 | 871.8 | 0.0 | 10,012.0 | 4,297.4 | 8,199.4 | 49,526.3 | 28,334.1 | 7,732.8 | 13,459.5 | 0.0 |
| P9 | 2,037.4 | 25,546.9 | 871.8 | 0.0 | 10,012.0 | 4,786.4 | 8,199.4 | 51,453.9 | 29,601.5 | 7,973.7 | 13,878.7 | 0.0 |
| P10 | 2,118.5 | 26,814.1 | 871.8 | 0.0 | 10,012.0 | 5,210.1 | 8,199.4 | 53,225.9 | 30,780.4 | 8,190.1 | 14,255.4 | 0.0 |

### Terminal value and O1 value

| Item | Amount |
|---|---:|
| Period-11 revenue | 43,641.5 |
| Period-11 operating income at 26.0% | 11,346.8 |
| Period-11 NOPAT | 8,737.0 |
| Period-11 net income | 8,421.7 |
| Period-11 net investment, `3% / 15% × NOPAT` | 1,747.4 |
| Period-11 owner cash flow | 7,311.9 |
| Terminal value | 115,694.8 |
| PV of P1–P10 owner cash flow | 27,184.7 |
| PV of terminal value | 47,458.9 |
| Excess assets | 8,199.4 |
| Equity value | 82,843.0 |
| **Value per share, floored and unfloored** | **$79.43** |

## O2 — Captive Core

The existing switching-cost moat survives, but ServiceNow does not control a new AI orchestration standard. Revenue and margins mature toward those of a slower-growing enterprise suite. Period-10 growth is 3.49% versus `g = 2.50%`.

### Income schedule

| Period | Subscription | Professional | Revenue | SBC expense | Other operating costs | Operating income | Interest | Tax | Net income | Ending NOL |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 17,880.0 | 482.1 | 18,362.1 | 2,754.3 | 13,679.8 | 1,928.0 | 376.2 | 356.9 | 1,194.9 | 0.0 |
| P2 | 20,025.6 | 511.0 | 20,536.6 | 2,977.8 | 15,299.8 | 2,259.0 | 365.1 | 435.6 | 1,458.3 | 0.0 |
| P3 | 22,028.2 | 536.6 | 22,564.7 | 3,159.1 | 16,697.9 | 2,707.8 | 355.0 | 541.1 | 1,811.6 | 0.0 |
| P4 | 23,790.4 | 558.0 | 24,348.4 | 3,165.3 | 18,017.8 | 3,165.3 | 346.8 | 648.3 | 2,170.2 | 0.0 |
| P5 | 25,455.7 | 580.3 | 26,036.1 | 3,124.3 | 19,266.7 | 3,645.1 | 340.1 | 760.1 | 2,544.8 | 0.0 |
| P6 | 26,983.1 | 597.8 | 27,580.8 | 3,033.9 | 20,409.8 | 4,137.1 | 335.4 | 874.4 | 2,927.3 | 0.0 |
| P7 | 28,332.2 | 615.7 | 28,947.9 | 2,894.8 | 21,421.5 | 4,631.7 | 332.3 | 988.9 | 3,310.5 | 0.0 |
| P8 | 29,607.2 | 634.2 | 30,241.3 | 2,721.7 | 22,378.6 | 5,141.0 | 331.0 | 1,106.3 | 3,703.7 | 0.0 |
| P9 | 30,791.5 | 653.2 | 31,444.7 | 2,515.6 | 23,269.0 | 5,660.0 | 331.8 | 1,225.5 | 4,102.8 | 0.0 |
| P10 | 31,869.2 | 672.8 | 32,542.0 | 2,277.9 | 24,081.0 | 6,183.0 | 334.7 | 1,345.1 | 4,503.1 | 0.0 |

### Owner-cash-flow schedule

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Ending debt | Owner cash flow | Discount factor | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,469.0 | 587.6 | 91.8 | 183.6 | (605.9) | (221.1) | 7,302.9 | 1,579.7 | 0.914746 | 1,445.1 |
| P2 | 1,540.2 | 677.7 | 102.7 | 205.4 | (554.5) | (202.3) | 7,100.6 | 1,810.5 | 0.836760 | 1,514.9 |
| P3 | 1,579.5 | 789.8 | 112.8 | 225.6 | (451.3) | (164.7) | 6,935.9 | 2,098.2 | 0.765422 | 1,606.0 |
| P4 | 1,582.6 | 852.2 | 121.7 | 243.5 | (365.2) | (133.3) | 6,802.6 | 2,402.2 | 0.700167 | 1,681.9 |
| P5 | 1,562.2 | 911.3 | 130.2 | 260.4 | (260.4) | (95.0) | 6,707.6 | 2,710.1 | 0.640475 | 1,735.8 |
| P6 | 1,516.9 | 965.3 | 132.4 | 248.2 | (171.0) | (62.4) | 6,645.2 | 3,035.9 | 0.585871 | 1,778.7 |
| P7 | 1,447.4 | 1,013.2 | 133.2 | 231.6 | (69.5) | (25.4) | 6,619.9 | 3,354.7 | 0.535923 | 1,797.8 |
| P8 | 1,360.9 | 1,058.4 | 133.1 | 211.7 | 42.3 | 15.4 | 6,635.3 | 3,676.8 | 0.490234 | 1,802.5 |
| P9 | 1,257.8 | 1,100.6 | 132.1 | 188.7 | 163.5 | 59.7 | 6,695.0 | 3,998.9 | 0.448439 | 1,793.3 |
| P10 | 1,301.7 | 1,139.0 | 130.2 | 162.7 | 130.2 | 47.5 | 6,742.5 | 4,420.5 | 0.410208 | 1,813.3 |

### Operating balance sheet

| Period | Operating cash | Other operating assets | PP&E | Intangibles | Goodwill | Reinvestment assets | Excess assets | Total assets | Operating liabilities | Debt | Equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 918.1 | 9,182.6 | 2,043.6 | 2,814.0 | 10,012.0 | 183.6 | 8,199.4 | 33,353.4 | 13,339.3 | 7,302.9 | 12,711.2 | 0.0 |
| P2 | 1,026.8 | 10,756.3 | 1,911.1 | 2,084.0 | 10,012.0 | 389.0 | 8,199.4 | 34,378.6 | 14,919.0 | 7,100.6 | 12,359.0 | 0.0 |
| P3 | 1,128.2 | 12,241.0 | 1,821.3 | 1,384.0 | 10,012.0 | 614.6 | 8,199.4 | 35,400.6 | 16,392.4 | 6,935.9 | 12,072.4 | 0.0 |
| P4 | 1,217.4 | 13,569.4 | 1,740.9 | 734.0 | 10,012.0 | 858.1 | 8,199.4 | 36,331.2 | 17,688.2 | 6,802.6 | 11,840.4 | 0.0 |
| P5 | 1,301.8 | 14,841.2 | 1,620.0 | 204.0 | 10,012.0 | 1,118.5 | 8,199.4 | 37,296.8 | 18,914.2 | 6,707.6 | 11,675.1 | 0.0 |
| P6 | 1,379.0 | 16,018.6 | 1,272.3 | 0.0 | 10,012.0 | 1,366.7 | 8,199.4 | 38,248.0 | 20,036.4 | 6,645.2 | 11,566.4 | 0.0 |
| P7 | 1,447.4 | 17,076.5 | 838.1 | 0.0 | 10,012.0 | 1,598.3 | 8,199.4 | 39,171.7 | 21,029.5 | 6,619.9 | 11,522.3 | 0.0 |
| P8 | 1,512.1 | 18,084.5 | 535.7 | 0.0 | 10,012.0 | 1,810.0 | 8,199.4 | 40,153.7 | 21,969.1 | 6,635.3 | 11,549.2 | 0.0 |
| P9 | 1,572.2 | 19,030.6 | 378.5 | 0.0 | 10,012.0 | 1,998.6 | 8,199.4 | 41,191.3 | 22,843.3 | 6,695.0 | 11,653.1 | 0.0 |
| P10 | 1,627.1 | 19,903.0 | 215.8 | 0.0 | 10,012.0 | 2,161.4 | 8,199.4 | 42,118.6 | 23,640.4 | 6,742.5 | 11,735.7 | 0.0 |

### Terminal value and O2 value

| Item | Amount |
|---|---:|
| Period-11 revenue | 33,355.5 |
| Period-11 operating income at 19.0% | 6,337.5 |
| Period-11 NOPAT | 4,879.9 |
| Period-11 net income | 4,620.3 |
| Period-11 net investment, `2.5% / 12% × NOPAT` | 1,016.6 |
| Period-11 owner cash flow | 3,974.6 |
| Terminal value | 58,279.2 |
| PV of P1–P10 owner cash flow | 16,969.3 |
| PV of terminal value | 23,906.6 |
| Excess assets | 8,199.4 |
| Equity value | 49,075.3 |
| **Value per share, floored and unfloored** | **$47.05** |

## O3 — Agent Bypass

Agents and competing suites weaken switching costs. Revenue contracts during P3–P6, operating losses produce normalized tax losses, and the company later stabilizes without a terminal moat. Period-10 growth is 2.98% versus `g = 2.00%`.

### Income schedule

| Period | Subscription | Professional | Revenue | SBC expense | Other operating costs | Operating income | Interest | Tax | Net income | Ending NOL |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 16,887.1 | 449.9 | 17,337.0 | 2,687.2 | 13,262.8 | 1,387.0 | 376.2 | 232.5 | 778.3 | 0.0 |
| P2 | 17,393.7 | 449.9 | 17,843.6 | 2,765.8 | 14,007.2 | 1,070.6 | 362.9 | 162.8 | 544.9 | 0.0 |
| P3 | 17,045.8 | 436.5 | 17,482.2 | 2,622.3 | 14,510.3 | 349.6 | 350.2 | 0.0 | (0.6) | 0.6 |
| P4 | 16,364.0 | 414.6 | 16,778.6 | 2,516.8 | 14,597.4 | (335.6) | 338.4 | 0.0 | (674.0) | 674.6 |
| P5 | 15,873.0 | 398.0 | 16,271.1 | 2,278.0 | 14,481.3 | (488.1) | 328.0 | 0.0 | (816.1) | 1,490.7 |
| P6 | 15,714.3 | 390.1 | 16,104.4 | 2,093.6 | 14,171.9 | (161.0) | 319.1 | 0.0 | (480.1) | 1,970.9 |
| P7 | 15,871.5 | 390.1 | 16,261.5 | 1,951.4 | 13,984.9 | 325.2 | 312.3 | 0.0 | 12.9 | 1,957.9 |
| P8 | 16,188.9 | 394.0 | 16,582.9 | 1,824.1 | 13,929.6 | 829.1 | 307.1 | 0.0 | 522.0 | 1,435.9 |
| P9 | 16,593.6 | 401.9 | 16,995.5 | 1,784.5 | 13,851.3 | 1,359.6 | 303.3 | 0.0 | 1,056.3 | 379.6 |
| P10 | 17,091.4 | 409.9 | 17,501.3 | 1,750.1 | 14,001.1 | 1,750.1 | 300.9 | 246.0 | 1,203.2 | 0.0 |

Tax losses receive no immediate benefit. They offset later positive income and are fully consumed in P10.

### Owner-cash-flow schedule

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Ending debt | Owner cash flow | Discount factor | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,387.0 | 520.1 | 52.0 | 86.7 | (728.2) | (265.7) | 7,258.3 | 1,240.7 | 0.914746 | 1,135.0 |
| P2 | 1,338.3 | 499.6 | 53.5 | 89.2 | (695.9) | (253.9) | 7,004.4 | 986.9 | 0.836760 | 825.8 |
| P3 | 1,223.8 | 437.1 | 52.4 | 87.4 | (646.8) | (236.0) | 6,768.4 | 410.2 | 0.765422 | 314.0 |
| P4 | 1,090.6 | 419.5 | 50.3 | 50.3 | (570.5) | (208.2) | 6,560.2 | (311.7) | 0.700167 | (218.2) |
| P5 | 976.3 | 406.8 | 48.8 | 32.5 | (488.1) | (178.1) | 6,382.1 | (506.1) | 0.640475 | (324.2) |
| P6 | 885.7 | 450.9 | 45.1 | 16.1 | (373.6) | (136.3) | 6,245.8 | (242.9) | 0.585871 | (142.3) |
| P7 | 813.1 | 487.8 | 42.3 | 0.0 | (283.0) | (103.2) | 6,142.5 | 192.6 | 0.535923 | 103.2 |
| P8 | 746.2 | 497.5 | 39.8 | 0.0 | (208.9) | (76.2) | 6,066.3 | 654.7 | 0.490234 | 321.0 |
| P9 | 679.8 | 509.9 | 37.4 | 0.0 | (132.6) | (48.4) | 6,017.9 | 1,140.5 | 0.448439 | 511.5 |
| P10 | 700.1 | 525.0 | 35.0 | 0.0 | (140.0) | (51.1) | 5,966.8 | 1,292.1 | 0.410208 | 530.0 |

Owners fund the negative P4–P6 cash flows without issuing shares; those negative flows are discounted at `r`.

### Operating balance sheet

| Period | Operating cash | Other operating assets | PP&E | Intangibles | Goodwill | Reinvestment assets | Excess assets | Total assets | Operating liabilities | Debt | Equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 866.9 | 8,449.4 | 2,058.1 | 2,814.0 | 10,012.0 | 86.7 | 8,199.4 | 32,486.5 | 12,594.6 | 7,258.3 | 12,633.5 | 0.0 |
| P2 | 892.2 | 8,845.6 | 1,949.5 | 2,084.0 | 10,012.0 | 175.9 | 8,199.4 | 32,158.6 | 12,962.7 | 7,004.4 | 12,191.6 | 0.0 |
| P3 | 874.1 | 8,653.6 | 1,862.8 | 1,384.0 | 10,012.0 | 263.3 | 8,199.4 | 31,249.2 | 12,700.1 | 6,768.4 | 11,780.7 | 0.0 |
| P4 | 838.9 | 8,228.0 | 1,841.7 | 734.0 | 10,012.0 | 313.7 | 8,199.4 | 30,167.6 | 12,189.0 | 6,560.2 | 11,418.4 | 0.0 |
| P5 | 813.6 | 7,933.5 | 1,802.2 | 204.0 | 10,012.0 | 346.2 | 8,199.4 | 29,310.8 | 11,820.3 | 6,382.1 | 11,108.4 | 0.0 |
| P6 | 805.2 | 7,865.8 | 1,571.3 | 0.0 | 10,012.0 | 362.3 | 8,199.4 | 28,816.1 | 11,699.2 | 6,245.8 | 10,871.1 | 0.0 |
| P7 | 813.1 | 8,014.4 | 1,246.1 | 0.0 | 10,012.0 | 362.3 | 8,199.4 | 28,647.3 | 11,813.4 | 6,142.5 | 10,691.4 | 0.0 |
| P8 | 829.1 | 8,271.6 | 997.4 | 0.0 | 10,012.0 | 362.3 | 8,199.4 | 28,671.8 | 12,046.8 | 6,066.3 | 10,558.7 | 0.0 |
| P9 | 849.8 | 8,588.1 | 827.4 | 0.0 | 10,012.0 | 362.3 | 8,199.4 | 28,838.9 | 12,346.5 | 6,017.9 | 10,474.5 | 0.0 |
| P10 | 875.1 | 8,965.2 | 652.4 | 0.0 | 10,012.0 | 362.3 | 8,199.4 | 29,066.4 | 12,714.0 | 5,966.8 | 10,385.6 | 0.0 |

Goodwill is not impaired in this accounting schedule because an impairment is noncash and would reduce both goodwill and book equity without changing the DCF. O5 separately tests recoverable value.

### Terminal value and O3 value

| Item | Amount |
|---|---:|
| Period-11 revenue | 17,851.3 |
| Period-11 operating income at 10.0% | 1,785.1 |
| Period-11 NOPAT | 1,374.6 |
| Period-11 net income | 1,144.8 |
| Period-11 net investment, `2% / 9.32% × NOPAT` | 295.0 |
| Period-11 owner cash flow | 957.5 |
| Terminal value | 13,080.5 |
| PV of P1–P10 owner cash flow | 3,055.8 |
| PV of terminal value | 5,365.7 |
| Excess assets | 8,199.4 |
| Equity value | 16,620.9 |
| **Value per share, floored and unfloored** | **$15.94** |

## O4 — Federal Exclusion

A lasting federal procurement restriction removes the public-sector regulatory position, strands some regulated-cloud capacity and causes trust and remediation costs. The commercial installed base retains customer captivity. Period-10 growth is 2.99% versus `g = 2.50%`.

### Income schedule

| Period | Subscription | Professional | Revenue | SBC expense | Other operating costs | Operating income | Interest | Tax | Net income | Ending NOL |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 16,603.4 | 449.9 | 17,053.3 | 2,558.0 | 13,472.1 | 1,023.2 | 376.2 | 148.8 | 498.2 | 0.0 |
| P2 | 16,271.3 | 427.5 | 16,698.7 | 2,504.8 | 13,526.0 | 667.9 | 364.7 | 69.8 | 233.5 | 0.0 |
| P3 | 16,596.7 | 427.5 | 17,024.2 | 2,468.5 | 13,704.5 | 851.2 | 354.3 | 114.3 | 382.6 | 0.0 |
| P4 | 17,260.6 | 436.0 | 17,696.6 | 2,477.5 | 13,980.3 | 1,238.8 | 345.3 | 205.5 | 687.9 | 0.0 |
| P5 | 18,123.6 | 449.1 | 18,572.7 | 2,414.5 | 14,486.7 | 1,671.5 | 337.6 | 306.8 | 1,027.2 | 0.0 |
| P6 | 19,029.8 | 462.6 | 19,492.3 | 2,339.1 | 15,009.1 | 2,144.2 | 331.8 | 416.8 | 1,395.5 | 0.0 |
| P7 | 19,886.1 | 476.4 | 20,362.6 | 2,239.9 | 15,475.6 | 2,647.1 | 327.4 | 533.5 | 1,786.2 | 0.0 |
| P8 | 20,681.6 | 490.7 | 21,172.3 | 2,117.2 | 16,091.0 | 2,964.1 | 324.8 | 607.1 | 2,032.3 | 0.0 |
| P9 | 21,405.4 | 503.0 | 21,908.4 | 1,971.8 | 16,650.4 | 3,286.3 | 323.4 | 681.5 | 2,281.4 | 0.0 |
| P10 | 22,047.6 | 515.6 | 22,563.2 | 1,805.1 | 17,148.0 | 3,610.1 | 323.5 | 755.9 | 2,530.7 | 0.0 |

### Owner-cash-flow schedule

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Ending debt | Owner cash flow | Discount factor | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,364.3 | 545.7 | 102.3 | 85.3 | (631.0) | (230.2) | 7,293.8 | 898.9 | 0.914746 | 822.3 |
| P2 | 1,252.4 | 501.0 | 100.2 | 83.5 | (567.8) | (207.2) | 7,086.6 | 594.1 | 0.836760 | 497.1 |
| P3 | 1,191.7 | 510.7 | 102.1 | 85.1 | (493.7) | (180.1) | 6,906.5 | 696.2 | 0.765422 | 532.9 |
| P4 | 1,150.3 | 530.9 | 106.2 | 88.5 | (424.7) | (155.0) | 6,751.5 | 957.7 | 0.700167 | 670.5 |
| P5 | 1,114.4 | 594.3 | 111.4 | 92.9 | (315.7) | (115.2) | 6,636.3 | 1,227.7 | 0.640475 | 786.3 |
| P6 | 1,072.1 | 643.2 | 107.2 | 78.0 | (243.7) | (88.9) | 6,547.4 | 1,550.3 | 0.585871 | 908.2 |
| P7 | 1,018.1 | 712.7 | 101.8 | 61.1 | (142.5) | (52.0) | 6,495.4 | 1,876.7 | 0.535923 | 1,005.8 |
| P8 | 952.8 | 741.0 | 95.3 | 42.3 | (74.1) | (27.0) | 6,468.3 | 2,079.4 | 0.490234 | 1,019.4 |
| P9 | 876.3 | 766.8 | 92.0 | 21.9 | 4.4 | 1.6 | 6,469.9 | 2,278.6 | 0.448439 | 1,021.8 |
| P10 | 902.5 | 789.7 | 90.3 | 0.0 | (22.6) | (8.2) | 6,461.7 | 2,545.0 | 0.410208 | 1,044.0 |

### Operating balance sheet

| Period | Operating cash | Other operating assets | PP&E | Intangibles | Goodwill | Reinvestment assets | Excess assets | Total assets | Operating liabilities | Debt | Equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 852.7 | 8,307.8 | 2,106.4 | 2,814.0 | 10,012.0 | 85.3 | 8,199.4 | 32,377.6 | 12,388.5 | 7,293.8 | 12,695.3 | 0.0 |
| P2 | 834.9 | 8,168.1 | 2,085.0 | 2,084.0 | 10,012.0 | 168.8 | 8,199.4 | 31,552.2 | 12,131.0 | 7,086.6 | 12,334.7 | 0.0 |
| P3 | 851.2 | 8,490.4 | 2,104.0 | 1,384.0 | 10,012.0 | 253.9 | 8,199.4 | 31,294.9 | 12,367.4 | 6,906.5 | 12,021.1 | 0.0 |
| P4 | 884.8 | 9,051.5 | 2,134.7 | 734.0 | 10,012.0 | 342.4 | 8,199.4 | 31,358.7 | 12,855.9 | 6,751.5 | 11,751.4 | 0.0 |
| P5 | 928.6 | 9,755.6 | 2,144.6 | 204.0 | 10,012.0 | 435.2 | 8,199.4 | 31,679.4 | 13,492.3 | 6,636.3 | 11,550.8 | 0.0 |
| P6 | 974.6 | 10,484.9 | 1,919.8 | 0.0 | 10,012.0 | 513.2 | 8,199.4 | 32,103.9 | 14,160.4 | 6,547.4 | 11,396.1 | 0.0 |
| P7 | 1,018.1 | 11,175.4 | 1,614.3 | 0.0 | 10,012.0 | 574.3 | 8,199.4 | 32,593.5 | 14,792.6 | 6,495.4 | 11,305.6 | 0.0 |
| P8 | 1,058.6 | 11,818.4 | 1,402.6 | 0.0 | 10,012.0 | 616.6 | 8,199.4 | 33,107.6 | 15,380.8 | 6,468.3 | 11,258.5 | 0.0 |
| P9 | 1,095.4 | 12,408.4 | 1,293.1 | 0.0 | 10,012.0 | 638.5 | 8,199.4 | 33,646.8 | 15,915.6 | 6,469.9 | 11,261.3 | 0.0 |
| P10 | 1,128.2 | 12,941.5 | 1,180.3 | 0.0 | 10,012.0 | 638.5 | 8,199.4 | 34,099.9 | 16,391.2 | 6,461.7 | 11,247.0 | 0.0 |

### Terminal value and O4 value

| Item | Amount |
|---|---:|
| Period-11 revenue | 23,127.2 |
| Period-11 operating income at 16.0% | 3,700.4 |
| Period-11 NOPAT | 2,849.3 |
| Period-11 net income | 2,600.5 |
| Period-11 net investment, `2.5% / 11% × NOPAT` | 647.6 |
| Period-11 owner cash flow | 2,189.2 |
| Terminal value | 32,100.1 |
| PV of P1–P10 owner cash flow | 8,308.3 |
| PV of terminal value | 13,167.7 |
| Excess assets | 8,199.4 |
| Equity value | 29,675.4 |
| **Value per share, floored and unfloored** | **$28.45** |

## O5 — Debt Restructuring

This outcome assumes failed refinancing and a creditor-led restructuring. Common equity is valued on recovery rather than a going-concern DCF. Recovery percentages are judgments because there is no sufficiently close listed-SaaS restructuring comparable.

| Asset or claim | Book amount | Recovery rate | Recovery |
|---|---:|---:|---:|
| Cash and marketable securities | 6,961.0 | 100% | 6,961.0 |
| Strategic investments | 2,050.0 | 50% | 1,025.0 |
| Accounts receivable | 2,222.0 | 80% | 1,777.6 |
| PP&E | 2,145.0 | 40% | 858.0 |
| Prepaids | 1,042.0 | 20% | 208.4 |
| Deferred commissions | 1,764.0 | 0% | 0.0 |
| Operating-lease ROU assets | 779.0 | 0% | 0.0 |
| Acquired intangibles | 3,594.0 | 10% | 359.4 |
| Goodwill | 10,012.0 | 0% | 0.0 |
| Deferred-tax assets | 804.0 | 0% | 0.0 |
| Other assets | 457.0 | 25% | 114.3 |
| **Gross recovery** |  |  | **11,303.7** |
| Wind-down and administration, 10% |  |  | **(1,130.4)** |
| **Net recovery** |  |  | **10,173.3** |
| Liabilities and creditor claims |  |  | **(18,734.0)** |
| **Unfloored common-equity recovery** |  |  | **(8,560.7)** |
| **Unfloored per share** |  |  | **$(8.21)** |
| **Floored per share** |  |  | **$0.00** |

The shortfall is large enough that modestly better asset recoveries would accrue to creditors, not existing common shareholders.

## Material assumptions and evidence

### Primary-source register

All sources were read directly and retrieved November 24, 2026.

- **T — U.S. Department of the Treasury, [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Exact location: table header “10 Yr” and November 24, 2026 row, 4.91%.
- **D — Aswath Damodaran, NYU Stern, [“Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).** Exact location: November 1, 2026 update, “4.41% (Trailing 12 month, with adjusted payout).”
- **NQ — U.S. SEC, ServiceNow, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), filed October 28, 2026.** Exact locations: balance sheet p. 1; statements pp. 2–6; Note 6 pp. 14–15; Note 11 pp. 18–19; Notes 16–19 pp. 26–29; MD&A pp. 30–44.
- **NE — U.S. SEC/ServiceNow, [“ServiceNow Reports Third Quarter 2026 Financial Results,” Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm), October 28, 2026.** Exact locations: Q3 financial results p. 4; outlook pp. 5–6; GAAP/non-GAAP reconciliation pp. 15–19.
- **NK — U.S. SEC, ServiceNow, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm), filed January 29, 2026.** Exact locations: statements of cash flows p. 73; Note 17 pp. 97–100; competition and risk discussion in Items 1 and 1A.
- **CRM — U.S. SEC/Salesforce, [“Salesforce Delivers Record Second Quarter Fiscal 2027 Results,” Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm), August 26, 2026.** Exact locations: financial highlights and full-year FY2027 guidance; 20.5% Q2 GAAP margin and 20.1% full-year guidance.
- **ADBE — U.S. SEC/Adobe, [2025 Annual Report](https://www.sec.gov/Archives/edgar/data/796343/000079634326000045/adbe2025annualreporta.pdf), filed 2026.** Exact location: consolidated income statement p. 48; revenue $23,769 and operating income $8,706.
- **TEAM — U.S. SEC, Atlassian, [2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1650372/000165037226000036/team-20260630.htm).** Exact location: Part I, Item 1, pp. 4–10, “System of Work,” agents, collections and competition.
- **WDAY — U.S. SEC, Workday, [Form 10-Q for the quarter ended July 31, 2026](https://www.sec.gov/Archives/edgar/data/1327811/000132781126000044/wday-20260731.htm).** Exact location: Part II, Item 1A, pp. 42–43, switching reluctance and competition from generic models and general-purpose agents.
- **FAR — U.S. General Services Administration, [FAR 9.405, “Effect of listing”](https://www.acquisition.gov/far/9.405).** Exact location: restrictions on awards and relevant subcontracts to excluded contractors.

### Forecast and valuation assumptions

| Assumption | Value and outcomes | Evidence and treatment |
|---|---|---|
| Discount rate | `r = 9.32%` in every period and outcome [D] | Exactly 4.91% [S] from T plus 4.41% [S] from D, with no intermediate rounding. Discount factors are built by repeated decimal division. A known check gives $82.644628 for $100 discounted two years at 10%. |
| Period 1 | November 25, 2026–November 24, 2027 [D] | `37/92` of Q4 2026 plus `328/365` of calendar 2027. FY2026 subscription guidance midpoint is $15,785 [M] and Q4 midpoint $4,250 [M] (NE, outlook pp. 5–6). Professional-services FY2026 is $447 [J], comprising $327 reported for nine months plus a $120 Q4 estimate based on Q3’s $118 (NQ, income statement). |
| FY2027 subscription/professional growth | O1 18%/10%; O2 14%/8%; O3 7%/0%; O4 5%/0% [J] | Q3 subscription growth was 21%, Q4 guidance 22.5%–23%, and Q4 cRPO guidance 18.5% (NE). O1 still begins below the Q3 run rate. O2 assumes slower core maturation; O3 and O4 depart sharply because their outcome causes occur. |
| Later subscription growth, P2–P10 | O1: 17%, 15%, 13%, 11%, 9%, 7%, 5.5%, 4.5%, 4%. O2: 12%, 10%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.5%. O3: 3%, −2%, −4%, −3%, −1%, 1%, 2%, 2.5%, 3%. O4: −2%, 2%, 4%, 5%, 5%, 4.5%, 4%, 3.5%, 3% [J] | O1 follows the weigh-stage control-plane mechanism; O2 reflects durable switching costs but no new platform barrier; O3 reflects TEAM/WDAY competitive displacement and lower migration barriers; O4 embeds loss of federal renewals before commercial recovery. |
| Later professional growth, P2–P10 | O1: 8%, 7%, 6%, 5%, 4%, then 3%. O2: 6%, 5%, 4%, 4%, then 3%. O3: 0%, −3%, −5%, −4%, −2%, 0%, 1%, 2%, 2%. O4: −5%, 0%, 2%, 3%, 3%, 3%, 3%, 2.5%, 2.5% [J] | Professional services is only about 3% of revenue and has recently produced a gross loss; it is not treated as an independent value driver (NQ, income statement and MD&A). |
| Operating margin | O1: 12% to 26%; O2: 10.5% to 19%; O3: 8%, 6%, 2%, −2%, −3%, −1%, 2%, 5%, 8%, 10%; O4: 6% to 16% [J] | FY2026 GAAP guidance is 10% and Q4 guidance 12% (NE, reconciliation p. 19). O1’s 26% terminal margin lies between Salesforce’s 20.5% [S] and Adobe’s derived 36.63% [D]. O2 finishes below Salesforce. O3’s 10% is a judgment anchored to ServiceNow’s present guided margin after a competitive reset. O4 remains below O2 because of stranded regulated infrastructure and continuing compliance expense. |
| SBC | O1 14.5% to 6%; O2 15% to 7%; O3 15.5% to 10%; O4 15% to 8% of revenue [J] | Q3 SBC was 15% and nine-month SBC 16% of revenue; management expects the percentage to decline over time (NQ, MD&A “Stock-based Compensation”). SBC remains an operating expense and is not added back to owner cash flow. Constant diluted shares are imposed by the stage rule; no value is assumed from future buybacks. |
| D&A | 8%, 7.5%, 7%, 6.5%, 6%, 5.5%, 5%, 4.5%, 4%, 4% of revenue for O1–O4 [J] | TTM D&A was 8.2% [D]. September intangibles were $3,594, with scheduled amortization of $197 for the rest of 2026, $783 in 2027, $730 in 2028, $702 in 2029, $649 in 2030 and $533 thereafter (NQ, Note 6). The balance-sheet schedule exhausts existing acquired intangibles by P6; continuing D&A thereafter is depreciation and amortization associated with forecast investment. |
| Capex | O1: 3.5%, 3.8%, then 4%. O2: 3.2%, 3.3%, then 3.5%. O3: 3%, 2.8%, 2.5% through P5, then 2.8%–3%. O4: 3.2%, 3%, 3%, 3%, 3.2%, 3.3%, then 3.5% [J] | TTM capex was 3.8% [D], while FY2026 guidance is approximately 3% of revenue (NE, reconciliation p. 19). O1 requires greater control-plane infrastructure; O3 cuts capacity during contraction. |
| Working-capital investment | O1/O2: 0.5% of revenue through P5, fading to 0.4%. O3: 0.3% fading to 0.2%. O4: 0.6% fading to 0.4% [J] | Historical investment was volatile: 2.8% of TTM revenue, a 0.2% release in FY2025, 0.6% investment in FY2024 and 1.1% in FY2023 [D]. The forecast normalizes annual billing, receivables, commissions and deferred revenue rather than extrapolating the September seasonal point. |
| Other reinvestment | O1: 2% through P5, fading to 1%; O2: 1% fading to 0.5%; O3: 0.5% initially, fading to zero; O4: 0.5% through P5, fading to zero [J] | TTM acquisition cash spending of $10,036 was exceptional and is not repeated. The weigh stage assumes existing acquisitions are integrated rather than followed by another similarly transformative wave. Capitalized marketed-product R&D is not added because ServiceNow says such amounts were not material (NK, Note 2). |
| Tax | Normalized 23% for O1–O4 [J] | FY2025 effective tax was 22.7%, comprising a 21% federal rate plus 2.3% state tax and foreign, credit and SBC effects; cash tax was $283 on $2,261 pretax income, or 12.5% (NK, Note 17 and cash-flow statement). Nine-month 2026 effective tax was 30% due partly to geographic mix and SBC shortfalls (NQ, Note 17). Existing $260 NOL and $425 credit DTAs at FY2025 are not separately monetized because jurisdiction, expiry and use cadence are insufficiently disclosed; their benefit is treated as embedded in the normalized rate. O3 receives no immediate tax benefit on losses and carries them forward. |
| Debt and interest | Opening carrying debt $7,524 [S]; 5% refinancing rate [J] | The effective-rate-weighted current debt rate is 4.32% [D]. Instruments range from 4.05% commercial paper to senior-note effective rates of 1.53%–6.57% (NQ, Note 11). Five percent is applied to opening debt each period and assumes existing debt is refinanced. |
| Debt share | `L = $7,524 / ($7,524 + $13,096) = 36.4888%` [D] | Debt and book equity come from NQ’s September 30 balance sheet. Every period borrows `L × net investment`; negative net investment causes proportional debt repayment. The no-new-borrowing sensitivity sets future borrowing to zero but still refinances opening debt. |
| Liability classification | Operating leases and other operating liabilities are operating; commercial paper and senior notes are financing [J] | The $891 operating-lease liability is paired with operating ROU assets and supports offices and operations (NQ, Notes 11 and 18). No material pension liability is disclosed. Customer deferred revenue, accrued expenses and supplier commitments are operating funding, not debt. |
| Opening operating balance sheet | Operating cash $811.6; other operating assets $7,068; PP&E $2,145; intangibles $3,594; goodwill $10,012; excess assets $8,199.4; operating liabilities $11,210; debt $7,524; equity $13,096 [D] | The adjusted opening balance sheet totals $31,830 on both sides. Operating liabilities are rolled at 72.645% of revenue. Normalized operating working capital starts at negative $3,330.4 and changes by the forecast working-capital investment. Equity is the plug after owner distributions or contributions. |
| Minimum operating cash and excess assets | Minimum cash is 5% of forecast FY2026 revenue, or $811.6 [J]. Excess assets are `$2,393 cash + $4,568 marketable securities + $2,050 strategic investments − $811.6 = $8,199.4` [D] | Balance-sheet amounts are from NQ, p. 1. Strategic investments are included at carrying value; they may realize above or below that amount. Their income and unrealized gains are excluded from forecast earnings. No balance sheet exists between September 30 and the valuation date, so cash generated or spent from October 1 through November 24 is not estimated. |
| Shares | 1,043.011 million diluted shares, held constant [S/rule] | Q3 weighted-average diluted shares from NQ, Note 16. Exact November 24 dilution cannot be established; the filing also excludes 19.733 million antidilutive securities, and later leadership awards were not in the Q3 calculation. |
| Past ROIC | 14.42% [D] | TTM NOPAT is `$1,493 × 77% = $1,149.6`. Invested capital is debt plus equity less excess assets: $3,521.9 at December 2025 and $12,420.6 at September 2026; average invested capital is $7,971.3. The result is distorted upward by acquisition timing because much of the 2026 acquisition capital was deployed after the start of the TTM period; end-balance ROIC would be about 9.3%. |
| Terminal growth | O1 3%; O2 2.5%; O3 2%; O4 2.5% [J] | Long-run nominal-growth judgments. Each period-10 growth rate is within one percentage point of its `g`, and all are below `r`. |
| Return on new capital `R` | O1 15%; O2 12%; O3 9.32%; O4 11% [J] | O1, O2 and O4 retain moats large enough to support returns above `r`; the levels are benchmarked against ServiceNow’s derived 14.42% historical average-capital ROIC, with lower returns where the moat is narrower. O3 has no terminal moat, so `R = r`. Resulting period-11 NOPAT reinvestment shares are 20.00%, 20.83%, 21.46% and 22.73%. |
| Terminal mechanics | P11 growth at `g`, P10 margin, and `net investment = g/R × NOPAT` [rule] | P11 owner cash flow is net income less net investment plus `L × net investment`. Terminal value is P11 owner cash flow divided by `r − g`. |
| Pre-fade year | P5 [J] | P6–P10 are the fade period. The “ratios held” sensitivity keeps the P5 operating margin, capex, D&A and working-capital ratios through P10 and into the terminal margin. O3’s held-ratio result is a mechanical stress case because a permanent negative operating margin is not a feasible steady state. |
| O5 recovery | Asset-specific rates shown in O5 and 10% wind-down cost [J] | The September balance sheet comes from NQ, p. 1. The filing supplies no liquidation appraisal. Contract liabilities and all other liabilities remain creditor claims; the resulting shortfall floors common recovery at zero. |

### Limitations

- ServiceNow reports one consolidated segment. Product-group revenue and operating profit are unavailable, so revenue is forecast through the two audited streams—subscription and professional services—rather than invented product allocations (NQ, Note 19).
- Acquired-company revenue, organic growth and unit economics remain undisclosed. The distinction among O1, O2 and O3 therefore depends on judgments about incremental AI and security revenue.
- The forecast uses a normalized 23% tax rate rather than attempting to schedule jurisdiction-specific deferred-tax assets and credits.
- Strategic investments are volatile and may not realize at carrying value. Conversely, excluding all investment income while adding the assets separately avoids double counting.
- Existing goodwill is held constant in going-concern balance sheets. Any impairment would change book equity but not owner cash flow; recoverability is addressed only in O5.
- Terminal value supplies 64% of O1, 58% of O2, 64% of O3 and 61% of O4 operating value before excess assets, so the margin, `g`, `R` and discount-rate assumptions remain material.
- Constant diluted shares are required by the stage rule. SBC is fully expensed, but actual future issuance, forfeitures and repurchases could make realized per-share value differ.
- All valuation calculations use decimal arithmetic and repeated discount-factor multiplication; no reverse DCF, stock price, analyst estimate or target enters the model.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 26.0% | Between Salesforce Q2 FY2027 GAAP 20.5% and Adobe FY2025 derived 36.63% | Structural customer captivity plus outcome-dependent strategic control-plane position | 15.00% | ServiceNow derived TTM average-capital ROIC 14.42%; 15% is a rounded persistence judgment |
| O2 | 19.0% | Salesforce Q2 GAAP 20.5% and FY2027 guidance 20.1% | Structural customer captivity only | 12.00% | Below ServiceNow’s 14.42% historical benchmark to reflect slower growth and no control-plane moat |
| O3 | 10.0% | Judgment anchored to ServiceNow’s FY2026 GAAP guidance of 10% after a competitive reset | None | 9.32% | None; `R = r` |
| O4 | 16.0% | Judgment bracketed by ServiceNow’s 10% guidance and Salesforce’s 20.5%; lower than O2 because of stranded public-sector capacity | Commercial customer captivity; public-sector legal/regulatory moat ends | 11.00% | Below ServiceNow’s historical benchmark and O2 because the surviving moat covers a narrower business |

## Sensitivities

Per-share values are floored at zero. The discount-rate cases use 8.32% and 10.32%; O3’s `R` moves with `r` because it has no terminal moat. Other outcomes retain their stated `R`.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $94.69 | $68.40 | $75.39 | $66.74 |
| O2 | $54.46 | $41.56 | $45.23 | $39.81 |
| O3 | $17.29 | $14.89 | $15.90 | $4.39 |
| O4 | $32.50 | $25.45 | $27.48 | $21.13 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Control Tower | 0.35 | $79.43 |
| O2 | Captive Core | 0.40 | $47.05 |
| O3 | Agent Bypass | 0.20 | $15.94 |
| O4 | Federal Exclusion | 0.04 | $28.45 |
| O5 | Debt Restructuring | 0.01 | $0.00 |
| **Probability-weighted** | **Fair value** | **1.00** | **$50.95** |