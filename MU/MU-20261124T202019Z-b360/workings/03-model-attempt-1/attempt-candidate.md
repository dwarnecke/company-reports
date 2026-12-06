# Micron Technology, Inc. (MU) — Model stage

**Constants —** `r = 0.0933 = 0.0492 + 0.0441` [D]: 4.92% nominal 10-year Treasury par yield on November 23, 2026 [S; U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/23/26 row, 10-year column, retrieved November 24, 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), plus 4.41% November 1, 2026 trailing-12-month adjusted-payout U.S. implied equity-risk premium [S; Aswath Damodaran, *Damodaran Online*, ERP banner, retrieved November 24, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); valuation date November 24, 2026 [S, shell]; diluted shares 1,150.0 million [S/J]; excess assets $48,706 million [D/J]; debt share `L = 5,179 / 94,851 = 0.0546014275020822131553700014` [D]; units are USD millions except ratios and per-share values.

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Displayed schedules are rounded to one decimal, but valuation calculations use unrounded decimal values. The reproducible calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261124T202019Z-b360/workings/03-model-dcf.ps1:1). It verifies that $100 discounted twice at 10% equals $82.64462809917355371900826446 and builds every discount factor by repeated division.

Period 1 ends November 24, 2027. Its first-quarter anchor is management’s FQ1 FY2027 guidance, but it also covers the following three quarters and therefore is not a forecast of FY2027. Period-1 “growth” is measured against annualized FQ4 FY2026 revenue of $216,916 million, not against FY2026 revenue.

## A — Architectural memory

This outcome values a durable customer-captivity and product-know-how moat. CMBU and CDBU benefit most from custom HBM, processor-memory co-design, advanced packaging, SSD qualification and platform renewal. Period-1 revenue of $270 billion is 9.8% above the annualized midpoint of management’s $61.5 billion FQ1 guidance; the operating margin is reduced from the guidance-implied 82.2% to 76.0% because the period extends beyond the currently guided quarter.

### Operating and income schedule

| P | End | CMBU | CDBU | MCBU | AEBU | Revenue | Growth | Operating margin | Operating income | SBC expense | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 92,000.0 | 88,000.0 | 60,000.0 | 30,000.0 | 270,000.0 | 24.5% | 76.0% | 205,200.0 | 2,700.0 | 310.7 | 30,733.4 | 174,155.9 |
| 2 | 2028-11-24 | 108,560.0 | 105,600.0 | 63,000.0 | 31,800.0 | 308,960.0 | 14.4% | 70.0% | 216,272.0 | 3,089.6 | 492.3 | 34,524.7 | 181,254.9 |
| 3 | 2029-11-24 | 125,929.6 | 124,608.0 | 65,520.0 | 33,390.0 | 349,447.6 | 13.1% | 60.0% | 209,668.6 | 3,494.5 | 669.8 | 35,529.8 | 173,469.0 |
| 4 | 2030-11-24 | 141,041.2 | 142,053.1 | 67,485.6 | 35,059.5 | 385,639.4 | 10.4% | 50.0% | 192,819.7 | 3,856.4 | 836.1 | 34,557.0 | 157,426.5 |
| 5 | 2031-11-24 | 155,145.3 | 157,679.0 | 69,510.2 | 36,637.2 | 418,971.6 | 8.6% | 44.0% | 184,347.5 | 4,189.7 | 986.8 | 34,838.5 | 148,522.2 |
| 6 | 2032-11-24 | 167,556.9 | 171,870.1 | 71,595.5 | 38,102.7 | 449,125.1 | 7.2% | 40.0% | 179,650.0 | 4,491.3 | 1,114.3 | 35,707.1 | 142,828.6 |
| 7 | 2033-11-24 | 179,285.9 | 184,760.3 | 74,101.3 | 39,626.8 | 477,774.3 | 6.4% | 37.0% | 176,776.5 | 4,777.7 | 1,227.6 | 35,987.5 | 139,561.4 |
| 8 | 2034-11-24 | 190,043.0 | 196,769.7 | 76,694.9 | 41,211.8 | 504,719.5 | 5.6% | 35.0% | 176,651.8 | 5,047.2 | 1,322.8 | 36,819.1 | 138,509.9 |
| 9 | 2035-11-24 | 200,495.4 | 207,592.1 | 79,762.7 | 42,860.3 | 530,710.4 | 5.1% | 33.0% | 175,134.4 | 5,307.1 | 1,402.2 | 36,483.8 | 137,248.4 |
| 10 | 2036-11-24 | 210,520.2 | 217,971.7 | 82,953.2 | 44,574.7 | 556,019.7 | 4.8% | 32.0% | 177,926.3 | 5,560.2 | 1,464.9 | 37,056.9 | 139,404.5 |

SBC is included in operating expense and is not added back.

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | End debt | NWC | Net PP&E | Operating assets | Operating liabilities | Owner capital | Balance check | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,500.0 | 62,100.0 | 5,750.0 | 1,080.0 | 3,026.6 | 121,752.4 | 8,205.6 | 13,500.0 | 111,910.0 | 195,260.0 | 56,700.0 | 130,354.4 | 0.0 | 111,362.3 |
| 2 | 16,992.8 | 67,971.2 | 1,948.0 | 1,235.8 | 2,957.3 | 130,050.0 | 11,162.9 | 15,448.0 | 162,888.4 | 255,750.1 | 64,263.7 | 180,323.5 | 0.0 | 108,800.7 |
| 3 | 20,966.9 | 66,395.0 | 4,121.1 | 1,223.1 | 2,772.2 | 125,468.9 | 13,935.1 | 19,569.1 | 208,316.6 | 311,274.6 | 70,239.0 | 227,100.5 | 0.0 | 96,010.4 |
| 4 | 25,066.6 | 65,558.7 | 4,340.6 | 1,156.9 | 2,511.1 | 113,948.0 | 16,446.2 | 23,909.6 | 248,808.7 | 360,682.4 | 74,814.0 | 269,422.1 | 0.0 | 79,753.4 |
| 5 | 29,328.0 | 62,845.7 | 4,161.5 | 1,256.9 | 2,126.0 | 111,712.1 | 18,572.2 | 28,071.1 | 282,326.4 | 401,895.2 | 78,347.7 | 304,975.3 | 0.0 | 71,516.0 |
| 6 | 33,684.4 | 62,877.5 | 4,265.9 | 1,122.8 | 1,888.2 | 110,134.9 | 20,460.4 | 32,337.0 | 311,519.6 | 437,849.1 | 80,842.5 | 336,546.2 | 0.0 | 64,489.5 |
| 7 | 38,221.9 | 62,110.7 | 3,973.8 | 1,194.4 | 1,586.6 | 112,090.9 | 22,047.0 | 36,310.8 | 335,408.3 | 468,479.6 | 83,610.5 | 362,822.2 | 0.0 | 60,033.7 |
| 8 | 42,901.2 | 60,566.3 | 5,580.9 | 1,009.4 | 1,324.4 | 115,578.8 | 23,371.4 | 41,891.7 | 353,073.5 | 494,926.9 | 86,811.7 | 384,743.8 | 0.0 | 56,619.2 |
| 9 | 47,763.9 | 61,031.7 | 4,810.8 | 1,061.4 | 1,045.1 | 119,153.5 | 24,416.4 | 46,702.5 | 366,341.2 | 516,414.5 | 90,220.8 | 401,777.3 | 0.0 | 53,389.1 |
| 10 | 52,821.9 | 61,162.2 | 3,339.3 | 1,112.0 | 698.4 | 127,311.3 | 25,114.9 | 50,041.8 | 374,681.5 | 532,396.7 | 94,523.4 | 412,758.4 | 0.0 | 52,176.3 |

**Terminal and value [D]:** Period-11 revenue is $578,260.5; NOPAT $146,184.3; `R = 18.0%`; required net investment is $32,485.4, or 22.2% of NOPAT; borrowing is $1,773.7; owner cash flow is $114,282.2; terminal value is $2,144,130.8. PV of explicit cash flow is $754,150.6 and PV of terminal value $878,734.7. Adding $48,706.0 of excess assets produces unfloored and floored equity value of $1,681,591.3, or **$1,462.25 per share**. Terminal value contributes 52.3% of total equity value.

## B — Contracted oligopoly

SCAs smooth the cycle but do not create permanent customer captivity. Period-1 revenue is $255 billion, only 3.7% above the annualized FQ1 guidance midpoint. Pricing and scarcity margins fade substantially once contracted supply expands.

### Operating and income schedule

| P | End | CMBU | CDBU | MCBU | AEBU | Revenue | Growth | Operating margin | Operating income | SBC expense | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 84,000.0 | 78,000.0 | 63,000.0 | 30,000.0 | 255,000.0 | 17.6% | 73.0% | 186,150.0 | 2,550.0 | 336.6 | 27,872.0 | 157,941.4 |
| 2 | 2028-11-24 | 94,080.0 | 88,920.0 | 64,890.0 | 31,200.0 | 279,090.0 | 9.4% | 60.0% | 167,454.0 | 2,790.9 | 520.9 | 26,709.3 | 140,223.8 |
| 3 | 2029-11-24 | 101,606.4 | 97,812.0 | 62,943.3 | 31,824.0 | 294,185.7 | 5.4% | 45.0% | 132,383.6 | 2,941.9 | 665.3 | 22,392.1 | 109,326.1 |
| 4 | 2030-11-24 | 107,702.8 | 104,658.8 | 64,202.2 | 32,778.7 | 309,342.5 | 5.2% | 36.0% | 111,363.3 | 3,093.4 | 773.6 | 19,906.1 | 90,683.5 |
| 5 | 2031-11-24 | 113,087.9 | 110,415.1 | 66,128.2 | 33,926.0 | 323,557.2 | 4.6% | 31.0% | 100,302.7 | 3,235.6 | 861.7 | 18,893.8 | 80,547.2 |
| 6 | 2032-11-24 | 118,176.9 | 115,383.8 | 68,442.7 | 35,283.0 | 337,286.4 | 4.2% | 29.0% | 97,813.0 | 3,372.9 | 919.1 | 19,378.8 | 77,515.1 |
| 7 | 2033-11-24 | 122,904.0 | 119,999.1 | 71,180.4 | 36,694.3 | 350,777.8 | 4.0% | 28.0% | 98,217.8 | 3,507.8 | 967.2 | 19,936.4 | 77,314.3 |
| 8 | 2034-11-24 | 127,820.1 | 124,799.1 | 74,027.6 | 38,162.1 | 364,808.9 | 4.0% | 27.0% | 98,498.4 | 3,648.1 | 1,008.2 | 20,472.9 | 77,017.3 |
| 9 | 2035-11-24 | 132,932.9 | 129,791.0 | 76,988.8 | 39,688.6 | 379,401.3 | 4.0% | 26.0% | 98,644.3 | 3,794.0 | 1,033.3 | 20,498.3 | 77,112.7 |
| 10 | 2036-11-24 | 138,250.2 | 134,982.7 | 80,068.3 | 41,276.1 | 394,577.3 | 4.0% | 25.0% | 98,644.3 | 3,945.8 | 1,058.3 | 20,493.1 | 77,093.0 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | End debt | NWC | Net PP&E | Operating assets | Operating liabilities | Owner capital | Balance check | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,025.0 | 59,925.0 | 5,000.0 | 1,020.0 | 2,834.9 | 108,856.3 | 8,013.9 | 12,750.0 | 109,210.0 | 188,660.0 | 53,550.0 | 127,096.1 | 0.0 | 99,566.7 |
| 2 | 18,140.9 | 55,818.0 | 2,041.8 | 976.8 | 2,222.0 | 101,750.1 | 10,236.0 | 14,791.8 | 146,887.2 | 232,879.6 | 58,050.7 | 164,593.0 | 0.0 | 85,124.8 |
| 3 | 22,063.9 | 47,069.7 | 4,624.5 | 882.6 | 1,666.0 | 80,479.3 | 11,902.0 | 19,416.3 | 171,892.9 | 262,119.6 | 57,660.4 | 192,557.2 | 0.0 | 61,583.8 |
| 4 | 24,747.4 | 43,308.0 | 5,331.1 | 928.0 | 1,355.2 | 67,219.0 | 13,257.2 | 24,747.4 | 190,453.5 | 285,269.9 | 56,919.0 | 215,093.7 | 0.0 | 47,047.3 |
| 5 | 27,502.4 | 38,826.9 | 4,049.2 | 808.9 | 883.6 | 65,248.2 | 14,140.8 | 28,796.6 | 201,778.0 | 300,994.2 | 57,269.6 | 229,583.8 | 0.0 | 41,770.7 |
| 6 | 30,355.8 | 37,101.5 | 5,943.9 | 843.2 | 738.9 | 64,721.2 | 14,879.7 | 34,740.5 | 208,523.7 | 313,752.9 | 57,338.7 | 241,534.5 | 0.0 | 37,897.5 |
| 7 | 31,570.0 | 36,831.7 | 5,599.0 | 701.6 | 631.3 | 66,383.4 | 15,511.0 | 40,339.4 | 213,785.4 | 325,153.2 | 57,878.3 | 251,763.8 | 0.0 | 35,553.6 |
| 8 | 32,832.8 | 36,480.9 | 2,708.0 | 729.6 | 386.9 | 70,318.4 | 15,897.9 | 43,047.5 | 217,433.5 | 332,730.0 | 59,099.0 | 257,733.0 | 0.0 | 34,447.2 |
| 9 | 34,146.1 | 37,940.1 | 2,480.7 | 758.8 | 384.0 | 70,463.2 | 16,281.9 | 45,528.2 | 221,227.5 | 340,609.8 | 60,704.2 | 263,623.7 | 0.0 | 31,572.4 |
| 10 | 35,512.0 | 39,457.7 | 1,821.1 | 789.2 | 358.0 | 70,894.9 | 16,639.9 | 47,349.3 | 225,173.3 | 348,804.9 | 63,132.4 | 269,032.6 | 0.0 | 29,055.0 |

**Terminal and value [D]:** Period-11 revenue is $410,360.4; NOPAT $81,046.2; `R = 12.5%`; required net investment is $25,934.8, or 32.0% of NOPAT; borrowing is $1,416.1; owner cash flow is $55,673.0; terminal value is $1,044,522.0. PV of explicit cash flow is $503,619.1 and PV of terminal value $428,079.2. Unfloored and floored equity value is $980,404.3, or **$852.53 per share**. Terminal value contributes 43.7%.

## C — Commodity reset

A strong guided first quarter is followed by falling ASPs and weak utilization. The reset is concentrated in CMBU and CDBU, where current scarcity pricing is highest. Period-1 revenue remains $220 billion because the first guided quarter is already largely known; the contraction begins in period 2.

### Operating and income schedule

| P | End | CMBU | CDBU | MCBU | AEBU | Revenue | Growth | Operating margin | Operating income | SBC expense | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 70,000.0 | 62,000.0 | 60,000.0 | 28,000.0 | 220,000.0 | 1.4% | 55.0% | 121,000.0 | 2,200.0 | 388.4 | 19,297.9 | 101,313.7 |
| 2 | 2028-11-24 | 49,000.0 | 40,300.0 | 46,800.0 | 23,800.0 | 159,900.0 | (27.3%) | 10.0% | 15,990.0 | 1,599.0 | 581.0 | 2,619.5 | 12,789.5 |
| 3 | 2029-11-24 | 41,650.0 | 32,240.0 | 42,120.0 | 21,896.0 | 137,906.0 | (13.8%) | (8.0%) | (11,032.5) | 1,379.1 | 654.6 | — | (11,687.0) |
| 4 | 2030-11-24 | 44,982.0 | 35,464.0 | 44,647.2 | 22,990.8 | 148,084.0 | 7.4% | 8.0% | 11,846.7 | 1,480.8 | 660.4 | — | 11,186.4 |
| 5 | 2031-11-24 | 49,480.2 | 39,719.7 | 48,219.0 | 24,370.2 | 161,789.1 | 9.3% | 16.0% | 25,886.3 | 1,617.9 | 655.7 | 4,946.0 | 20,284.6 |
| 6 | 2032-11-24 | 53,438.6 | 42,897.3 | 51,112.1 | 25,588.8 | 173,036.7 | 7.0% | 20.0% | 34,607.3 | 1,730.4 | 649.4 | 7,131.2 | 26,826.8 |
| 7 | 2033-11-24 | 56,644.9 | 45,471.1 | 53,667.7 | 26,868.2 | 182,651.9 | 5.6% | 21.0% | 38,356.9 | 1,826.5 | 647.4 | 7,919.0 | 29,790.5 |
| 8 | 2034-11-24 | 59,477.2 | 47,744.6 | 56,082.8 | 28,077.3 | 191,381.9 | 4.8% | 20.0% | 38,276.4 | 1,913.8 | 654.8 | 7,900.5 | 29,721.1 |
| 9 | 2035-11-24 | 62,153.7 | 49,893.2 | 58,326.1 | 29,200.4 | 199,573.2 | 4.3% | 19.0% | 37,918.9 | 1,995.7 | 665.6 | 7,823.2 | 29,430.1 |
| 10 | 2036-11-24 | 64,639.8 | 51,888.9 | 60,659.1 | 30,368.4 | 207,556.2 | 4.0% | 18.0% | 37,360.1 | 2,075.6 | 676.4 | 7,703.6 | 28,980.2 |

The period-3 tax loss is carried forward and eliminates period-4 cash tax; remaining NOL is used in period 5.

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | End debt | NWC | Net PP&E | Operating assets | Operating liabilities | Owner capital | Balance check | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,200.0 | 55,000.0 | 4,350.0 | 880.0 | 2,567.9 | 56,851.6 | 7,746.9 | 12,100.0 | 105,110.0 | 176,560.0 | 46,200.0 | 122,613.1 | 0.0 | 52,000.0 |
| 2 | 15,990.0 | 28,782.0 | 4,689.5 | 479.7 | 980.7 | (4,191.0) | 8,727.6 | 16,789.5 | 117,902.0 | 176,623.5 | 28,782.0 | 139,113.9 | 0.0 | (3,506.2) |
| 3 | 19,306.8 | 16,548.7 | 3,896.4 | 275.8 | 77.2 | (13,023.9) | 8,804.8 | 20,685.9 | 115,143.9 | 169,665.7 | 20,685.9 | 140,175.0 | 0.0 | (9,966.1) |
| 4 | 19,250.9 | 14,808.4 | 3,007.5 | 296.2 | (62.2) | 12,263.0 | 8,742.6 | 23,693.4 | 110,701.4 | 168,276.6 | 20,731.8 | 138,802.2 | 0.0 | 8,583.0 |
| 5 | 17,796.8 | 14,561.0 | 1,383.9 | 323.6 | (83.4) | 21,729.5 | 8,659.2 | 25,077.3 | 107,465.6 | 168,343.4 | 22,650.5 | 137,033.7 | 0.0 | 13,910.8 |
| 6 | 17,303.7 | 15,573.3 | 878.2 | 346.1 | (27.6) | 27,305.2 | 8,631.6 | 25,955.5 | 105,735.2 | 169,065.9 | 24,225.1 | 136,209.2 | 0.0 | 15,988.6 |
| 7 | 16,438.7 | 16,438.7 | 1,442.3 | 365.3 | 98.7 | 28,081.7 | 8,730.3 | 27,397.8 | 105,735.2 | 171,854.3 | 25,571.3 | 137,552.7 | 0.0 | 15,040.0 |
| 8 | 16,267.5 | 17,224.4 | 1,309.5 | 382.8 | 144.6 | 27,216.6 | 8,874.9 | 28,707.3 | 106,692.1 | 175,342.9 | 26,793.5 | 139,674.5 | 0.0 | 13,332.7 |
| 9 | 16,963.7 | 17,961.6 | 1,228.7 | 399.1 | 143.4 | 26,947.8 | 9,018.3 | 29,936.0 | 107,690.0 | 178,716.2 | 27,940.3 | 141,757.7 | 0.0 | 12,074.5 |
| 10 | 17,642.3 | 18,680.1 | 1,197.4 | 415.1 | 144.7 | 26,474.5 | 9,163.0 | 31,133.4 | 108,727.8 | 182,069.1 | 29,057.9 | 143,848.2 | 0.0 | 10,850.1 |

**Terminal and value [D]:** Period-11 revenue is $215,858.4; NOPAT $30,695.1; `R = r = 9.33%`; required net investment is $13,159.7, or 42.9% of NOPAT; borrowing is $718.5; owner cash flow is $17,711.0; terminal value is $332,288.4. PV of explicit cash flow is $128,307.4 and PV of terminal value $136,182.6. Unfloored and floored equity value is $313,196.0, or **$272.34 per share**. Terminal value contributes 43.5%.

## D — Execution displacement

Industry demand remains healthy, but Micron loses data-center qualifications or suffers yield and ramp problems. CMBU and CDBU shrink while capacity is redirected to MCBU and AEBU. Heavy catch-up capex keeps early owner cash flow well below earnings.

### Operating and income schedule

| P | End | CMBU | CDBU | MCBU | AEBU | Revenue | Growth | Operating margin | Operating income | SBC expense | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 72,000.0 | 65,000.0 | 60,000.0 | 28,000.0 | 225,000.0 | 3.7% | 55.0% | 123,750.0 | 2,250.0 | 414.3 | 19,733.7 | 103,602.0 |
| 2 | 2028-11-24 | 64,800.0 | 55,250.0 | 63,000.0 | 28,840.0 | 211,890.0 | (5.8%) | 30.0% | 63,567.0 | 2,118.9 | 645.8 | 10,696.6 | 52,224.6 |
| 3 | 2029-11-24 | 61,560.0 | 50,830.0 | 64,890.0 | 29,705.2 | 206,985.2 | (2.3%) | 18.0% | 37,257.3 | 2,069.9 | 818.5 | 6,559.0 | 29,879.8 |
| 4 | 2030-11-24 | 61,560.0 | 51,846.6 | 66,836.7 | 30,596.4 | 210,839.7 | 1.9% | 17.0% | 35,842.7 | 2,108.4 | 924.2 | 6,634.5 | 28,284.0 |
| 5 | 2031-11-24 | 64,022.4 | 54,438.9 | 68,841.8 | 31,514.2 | 218,817.4 | 3.8% | 18.0% | 39,387.1 | 2,188.2 | 989.8 | 7,679.5 | 30,717.8 |
| 6 | 2032-11-24 | 67,223.5 | 57,160.9 | 71,251.3 | 32,617.2 | 228,252.9 | 4.3% | 19.0% | 43,368.1 | 2,282.5 | 1,026.6 | 8,891.7 | 33,449.7 |
| 7 | 2033-11-24 | 70,584.7 | 60,018.9 | 74,101.3 | 33,921.9 | 238,626.9 | 4.5% | 20.0% | 47,725.4 | 2,386.3 | 1,051.1 | 9,801.6 | 36,872.6 |
| 8 | 2034-11-24 | 73,761.0 | 62,719.8 | 77,065.4 | 35,278.8 | 248,825.0 | 4.3% | 20.0% | 49,765.0 | 2,488.2 | 1,061.0 | 10,227.8 | 38,476.2 |
| 9 | 2035-11-24 | 76,711.4 | 65,228.6 | 80,148.0 | 36,690.0 | 258,778.0 | 4.0% | 20.0% | 51,755.6 | 2,587.8 | 1,075.3 | 10,642.9 | 40,037.4 |
| 10 | 2036-11-24 | 79,779.9 | 67,837.7 | 83,353.9 | 38,157.6 | 269,129.1 | 4.0% | 20.0% | 53,825.8 | 2,691.3 | 1,089.7 | 11,074.6 | 41,661.5 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | End debt | NWC | Net PP&E | Operating assets | Operating liabilities | Owner capital | Balance check | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,500.0 | 60,750.0 | 4,625.0 | 1,125.0 | 2,893.9 | 53,495.8 | 8,072.9 | 12,375.0 | 110,560.0 | 183,335.0 | 47,250.0 | 128,012.1 | 0.0 | 48,930.6 |
| 2 | 16,951.2 | 48,734.7 | 6,695.1 | 1,059.5 | 2,158.8 | 14,845.4 | 10,231.7 | 19,070.1 | 142,343.5 | 215,882.2 | 41,318.6 | 164,331.9 | 0.0 | 12,419.7 |
| 3 | 20,698.5 | 37,257.3 | 6,803.1 | 827.9 | 1,320.8 | 7,010.8 | 11,552.5 | 25,873.2 | 158,902.3 | 234,147.9 | 36,222.4 | 186,373.0 | 0.0 | 5,364.8 |
| 4 | 23,192.4 | 31,625.9 | 5,752.8 | 843.4 | 820.6 | 14,074.9 | 12,373.2 | 31,625.9 | 167,335.9 | 245,846.2 | 33,734.3 | 199,738.7 | 0.0 | 9,851.2 |
| 5 | 24,069.9 | 28,446.3 | 3,384.8 | 656.5 | 459.6 | 22,759.8 | 12,832.8 | 35,010.8 | 171,712.2 | 252,695.6 | 32,822.6 | 207,040.3 | 0.0 | 14,570.4 |
| 6 | 23,966.6 | 27,390.3 | 1,509.7 | 684.8 | 306.8 | 28,138.3 | 13,139.5 | 36,520.5 | 175,136.0 | 256,761.9 | 31,955.4 | 211,667.0 | 0.0 | 16,476.4 |
| 7 | 23,862.7 | 26,249.0 | (726.4) | 596.6 | 123.2 | 34,739.4 | 13,262.7 | 35,794.0 | 177,522.3 | 259,874.1 | 33,407.8 | 213,203.6 | 0.0 | 18,605.8 |
| 8 | 23,638.4 | 24,882.5 | 1,529.7 | 497.6 | 178.6 | 35,383.3 | 13,441.4 | 37,323.7 | 178,766.4 | 264,075.7 | 34,835.5 | 215,798.8 | 0.0 | 17,333.4 |
| 9 | 24,583.9 | 25,877.8 | 1,492.9 | 517.6 | 180.4 | 36,913.5 | 13,621.8 | 38,816.7 | 180,060.3 | 268,255.9 | 36,228.9 | 218,405.2 | 0.0 | 16,539.8 |
| 10 | 25,567.3 | 26,912.9 | 1,552.7 | 538.3 | 187.6 | 38,412.6 | 13,809.4 | 40,369.4 | 181,406.0 | 272,603.4 | 37,678.1 | 221,115.9 | 0.0 | 15,742.7 |

**Terminal and value [D]:** Period-11 revenue is $279,894.2; NOPAT $44,223.3; `R = r = 9.33%`; required net investment is $18,959.6, or 42.9% of NOPAT; borrowing is $1,035.2; owner cash flow is $25,426.1; terminal value is $477,038.4. PV of explicit cash flow is $175,834.7 and PV of terminal value $195,505.9. Unfloored and floored equity value is $420,046.6, or **$365.26 per share**. Terminal value contributes 46.5%.

D is worth more than C despite the execution failure because its defining cause leaves the industry demand and pricing environment healthier. Micron loses mix and share but does not experience C’s industry-wide price collapse.

## E — Restructuring

This is valued as a recovery, not a going concern.

| Recovery item | Amount | Status and basis |
|---|---:|---|
| Cash and investments remaining before claims | 30,000.0 | [J] Severe operational burn or loss of access consumes $43,453 of current cash/investments. |
| Receivables recovery | 18,098.5 | [D/J] 50% of $36,197. |
| Inventory recovery | 2,074.4 | [D/J] 20% of $10,372. |
| PP&E recovery | 12,662.0 | [D/J] 20% of $63,310. |
| Other-asset recovery | 627.8 | [D/J] 5% of other current assets, goodwill and other noncurrent assets. |
| Recorded liabilities | (57,510.0) | [S] Includes debt and customer contract liabilities. |
| Unrecorded purchase obligations | (10,800.0) | [S] Contractual commitments. |
| Additional shutdown, contract and restructuring claims | (15,000.0) | [J] |
| **Unfloored common equity** | **(19,847.3)** | [D] |
| **Floored value per share** | **$0.00** | [D] |

The haircut and $15 billion incremental-claims estimate cannot be verified from current filings; they represent the compound severe disruption that defines E. The zero result is therefore a scenario judgment, not evidence that Micron is presently distressed.

# Material assumptions and evidence

## Current balance sheet, shares and earnings anchor

Micron’s September 3, 2026 balance sheet reports $38,364 million cash, $5,070 million short-term investments, $30,019 million long-term marketable investments, $5,179 million debt and finance leases, $12,895 million noncurrent customer contract liabilities and $138,378 million equity. The three cash/investment lines total $73,453 million. This corrects research’s immaterial $73,450 million rounded figure. [S; Micron, FY2026 Form 10-K, consolidated balance sheet p. 68 and investment table pp. 72–73, retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

Excess assets are:

`$73,453 cash/investments − $12,747 refundable deposit cash − $12,000 minimum operating liquidity = $48,706` [D/J].

The $12 billion operating reserve is a judgment anchored to Micron’s $11,936 million cash and investments before the FY2026 deposit inflow. The filing does not establish that foreign balances are legally trapped, so none is separately deducted; repatriation tax or access friction remains a limitation.

Invested capital is `equity $138,378 + financing debt $5,179 − excess assets $48,706 = $94,851`. Thus `L = 5.460142750208221%`. FY2026 ROIC is approximately 103.5% [D], using $99,340 operating income, the 14.8% effective tax rate and average FY2025/FY2026 invested capital. This is a scarcity-price-cycle result, not a sustainable benchmark. A rough FY2025 end-capital ROIC was 12.6%. [Micron 10-K, statement of operations p. 67, balance sheet p. 68 and tax discussion p. 58](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The 1,150 million share count is management’s approximate diluted-share assumption for FQ1 FY2027 [S/J; Micron FY2026 earnings release, outlook footnote p. 10, retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm). It is held constant; no stock issuance or repurchase is modeled.

## Period-1 bridge and segment revenue

FQ4 FY2026 revenue was $54,229 million. Its segment revenue was CMBU $16,283 million, CDBU $18,002 million, MCBU $13,114 million and AEBU $6,824 million. FQ1 FY2027 guidance was $61.5 billion ±$1.5 billion, 85.95% gross margin and $2.31 billion operating expense; the midpoint implies approximately 82.2% operating margin. [Micron earnings release, pp. 1–3 and 10](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

| ID | Period-1 segment revenue: CMBU / CDBU / MCBU / AEBU | Interpretation |
|---|---|---|
| A | 92,000 / 88,000 / 60,000 / 30,000 | [J] Data-center growth continues through FY2027 and the start of FY2028. |
| B | 84,000 / 78,000 / 63,000 / 30,000 | [J] Guided scarcity persists but begins normalizing. |
| C | 70,000 / 62,000 / 60,000 / 28,000 | [J] Strong FQ1 is followed by falling prices. |
| D | 72,000 / 65,000 / 60,000 / 28,000 | [J] Industry remains strong but Micron begins losing high-value mix. |

“All Other” was only $24 million in FY2026 and is set to zero. No consensus estimate, analyst target or stock price is used.

Segment growth inputs for periods 2–10 are:

- **A:** CMBU 18%, 16%, 12%, 10%, 8%, 7%, 6%, 5.5%, 5%; CDBU 20%, 18%, 14%, 11%, 9%, 7.5%, 6.5%, 5.5%, 5%; MCBU 5%, 4%, 3%, 3%, 3%, 3.5%, 3.5%, 4%, 4%; AEBU 6%, 5%, 5%, 4.5%, then 4%.
- **B:** CMBU 12%, 8%, 6%, 5%, 4.5%, then 4%; CDBU 14%, 10%, 7%, 5.5%, 4.5%, then 4%; MCBU 3%, (3%), 2%, 3%, 3.5%, then 4%; AEBU 4%, 2%, 3%, 3.5%, then 4%.
- **C:** CMBU (30%), (15%), 8%, 10%, 8%, 6%, 5%, 4.5%, 4%; CDBU (35%), (20%), 10%, 12%, 8%, 6%, 5%, 4.5%, 4%; MCBU (22%), (10%), 6%, 8%, 6%, 5%, 4.5%, then 4%; AEBU (15%), (8%), 5%, 6%, then fades to 4%.
- **D:** CMBU (10%), (5%), 0%, 4%, 5%, 5%, 4.5%, then 4%; CDBU (15%), (8%), 2%, 5%, 5%, 5%, 4.5%, then 4%; MCBU 5%, 3%, 3%, 3%, 3.5%, then 4%; AEBU 3%, 3%, 3%, 3%, 3.5%, then 4%.

## Margins, reinvestment and tax

| ID | Operating-margin path, P1–P10 | Capex/revenue path | D&A/revenue path | Cash-tax-rate path | Debt interest |
|---|---|---|---|---|---:|
| A | 76%, 70%, 60%, 50%, 44%, 40%, 37%, 35%, 33%, 32% | 23%, 22%, 19%, 17%, 15%, 14%, 13%, 12%, 11.5%, 11% | 5%, 5.5%, 6%, 6.5%, 7%, 7.5%, 8%, 8.5%, 9%, 9.5% | 15%, 16%, 17%, 18%, 19%, 20%, 20.5%, then 21% | 6.0% |
| B | 73%, 60%, 45%, 36%, 31%, 29%, 28%, 27%, 26%, 25% | 23.5%, 20%, 16%, 14%, 12%, 11%, 10.5%, then 10% | 5.5%, 6.5%, 7.5%, 8%, 8.5%, then 9% | Same as A | 6.5% |
| C | 55%, 10%, (8%), 8%, 16%, 20%, 21%, 20%, 19%, 18% | 25%, 18%, 12%, 10%, then 9% | 6%, 10%, 14%, 13%, 11%, 10%, 9%, then 8.5% | 16%, 17%, 18%, 19%, 20%, then 21% | 7.5% |
| D | 55%, 30%, 18%, 17%, 18%, 19%, then 20% | 27%, 23%, 18%, 15%, 13%, 12%, 11%, then 10% | 6%, 8%, 10%, 11%, 11%, 10.5%, 10%, then 9.5% | Same as C | 8.0% |

Capex represents net cash PP&E investment after government assistance and asset-sale proceeds, consistent with management’s stated net-capex convention. Management expects approximately $11.5 billion in FQ1 FY2027, $25 billion in the first half and a higher amount in the second half; therefore each outcome’s $55–62 billion period-1 capex is above $50 billion. [Micron 10-K, liquidity and capital resources pp. 59–60](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

Other reinvestment starts at 0.4% of revenue in A–C and 0.5% in D and fades to 0.2%. It is a judgmental allowance for capitalized software, acquired technology and similar spending not separately disclosed. No major acquisition is assumed.

SBC is 1.0% of revenue in every period, close to FY2026’s $1,282 million expense on $133,188 million revenue. It is included in margins and never added back. The $500 million FY2026 patent charge and $511 million debt-prepayment loss are not repeated; interest income on excess assets is also excluded. [Micron earnings release, GAAP/non-GAAP reconciliation pp. 8–9](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

Tax starts near FY2026’s 14.8% effective rate and fades toward 21% as Singapore incentives expire through 2034 and Pillar Two reduces their benefit. Micron had $1.68 billion of geographically restricted loss carryforwards and $513 million of tax-credit carryforwards, but these are not credited because location, utilization timing and valuation allowances prevent reliable matching. New model losses create usable NOLs within the same outcome. [Micron 10-K, tax discussion p. 58 and Note 18](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

## Working capital and operating balance sheet

Opening noncash NWC is:

`36,197 receivables + 10,372 inventory + 1,067 other current assets − 22,605 AP/accruals − 4,386 other current liabilities − 12,895 customer liabilities = $7,750` [D].

The forecast component ratios are:

| ID | Receivables/revenue P1 → P10 | Inventory | Other current assets | AP/accruals | Other current liabilities | Customer deposits |
|---|---|---|---|---|---|---|
| A | 16% → 13% | 5% → 7% | 1% → 2% | 10% → 9% | 2% throughout | 5% → 2% |
| B | 16% → 14% | 5% → 8% | 1% → 2% | 10% → 9% | 2% throughout | 5% → 1% |
| C | 16% → 14% | 5.5%, 8%, 10%, then 9% | 1% → 2% | 10% → 8% | 2% throughout | 5%, 3%, 1%, then zero |
| D | 16% → 14% | 5.5%, 7%, 9%, 10%, then 9% | 1% → 2% | 10% → 8% | 2% throughout | 5%, 4%, 2.5%, 1.5%, 1%, then zero |

Customer deposits are operating funding, not debt. Micron says they secure production capacity and do not contain a significant financing component; nearly all existing deposits are scheduled for repayment during 2029–2031. [Micron 10-K, significant accounting policies and Note 16, contract-liability discussion](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

Net PP&E rolls as opening PP&E plus capex minus D&A. Operating cash remains $12 billion. Goodwill remains $1.15 billion. Other noncurrent operating assets and liabilities are each 4% of revenue. Owner capital is the balancing item after operating liabilities and debt; every balance check is zero. Because owner capital includes distributions and owner-funded shortfalls, it is not intended to equal GAAP retained earnings.

## Financing and cash-flow treatment

Notes and finance leases are financing liabilities. Operating leases, government incentives, pension-like obligations and other operating liabilities remain operating. Micron’s $2,387 million finance-lease carrying value is explicitly a financing arrangement; note maturities begin in 2032, while nearer maturities are leases. [Micron 10-K, Note 9 pp. 77–79](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

Existing debt is refinanced. Interest is charged to opening debt at the outcome-specific rates above. Base borrowing is `L × net investment`; negative net investment repays debt. This results in period-10 debt of $25.1 billion in A, $16.6 billion in B, $9.2 billion in C and $13.8 billion in D—modest relative to the modeled operating earnings. The no-new-borrowing sensitivity holds existing debt constant and sets new borrowing to zero.

Owner cash flow is exactly:

`normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

Negative owner cash flow in C is an owner contribution funded at `r`, without share issuance.

## Long-term growth, margins and return on new capital

`g = 4.0%` [J], consistent with approximately 2.0% longer-run real GDP growth and the Federal Reserve’s 2% inflation objective. The precise Fisher-combined rate would be about 4.04%; 4.0% is used as a conservative nominal perpetuity rate. [Federal Reserve, *Summary of Economic Projections*, September 16, 2026, Table 1, retrieved November 24, 2026](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). Period-10 revenue growth is 4.8% in A and 4.0% in B–D.

A’s 32% terminal margin is close to Micron’s 31.5% FY2022 operating margin but assumes that a larger share is protected by custom-platform economics. B’s 25% is close to Micron’s 26.1% FY2025 margin. C’s 18% and D’s 20% are judgments between the FY2024 recovery margin of 5.2% and FY2025’s 26.1%.

TSMC provides a high-quality but imperfect advanced-semiconductor benchmark: it reported a 58.7% Q3 2026 operating margin, and its investor objectives call for high-20s through-cycle ROE. [TSMC, *3Q26 Earnings Release*, p. 1, retrieved November 24, 2026](https://investor.tsmc.com/english/encrypt/files/encrypt_file/reports/2026-10/526b65af7305df2dde6b9ece6812b1fdf1e49f9b/3Q26%20EarningsRelease.pdf); [TSMC investor relations, strategic financial objectives, retrieved November 24, 2026](https://investor.tsmc.com/english). ROE is not ROIC, and foundry economics are not memory economics, so it is used only as an upper benchmark.

- A uses `R = 18%`, below TSMC’s through-cycle return benchmark but above Micron’s FY2025 return, because outcome A grants structural customer captivity and know-how.
- B uses `R = 12.5%`, approximately Micron’s rough FY2025 ROIC, because only cost and scale persist.
- C and D use `R = r = 9.33%`. Manufacturing scale protects survival, but the outcome definitions do not let it protect excess returns from Samsung or SK hynix.

## Terminal mechanics and sensitivities

Period-11 net investment equals `(g / R) × period-11 NOPAT`. Period-11 owner cash flow equals period-11 net income minus net investment plus `L × net investment`. Terminal value equals owner cash flow divided by `r − g`.

The common discount-factor sequence is 0.9146620, 0.8366066, 0.7652123, 0.6999107, 0.6401817, 0.5855499, 0.5355803, 0.4898749, 0.4480700 and 0.4098326.

The “ratios held” sensitivity keeps each outcome’s period-3 operating margin, capex/revenue, D&A/revenue and working-capital component ratios through period 10 and into terminal margin. It deliberately produces zero for C because period 3 is the trough with an 8% operating loss.

## Findings

The probability-weighted value is **$803.88 per share**. This is highly dependent on whether extraordinary current scarcity margins become an architectural moat or fade into a more familiar oligopoly cycle. A and B together contribute about 88% of probability-weighted value. No outcome value uses MU’s market price, consensus estimates or analyst targets.

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 32.0% | Micron FY2022 31.5%; well below TSMC Q3 2026 58.7% | Structural customer captivity and scarce co-design/process know-how | 18.00% | Below TSMC high-20s through-cycle ROE; above Micron FY2025 rough 12.6% ROIC |
| B | 25.0% | Micron FY2025 26.1% | Structural cost and scale; SCAs themselves are time-boxed | 12.50% | Approximately Micron FY2025 rough ROIC |
| C | 18.0% | Judgment between Micron FY2024 5.2% and FY2025 26.1% | None protecting excess returns; scale protects survival only | 9.33% | None; set equal to `r` |
| D | 20.0% | Judgment between Micron FY2024 5.2% and FY2025 26.1% | None protecting excess returns; know-how and captivity fail | 9.33% | None; set equal to `r` |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $1,758.52 | $1,258.20 | $1,447.22 | $2,289.70 |
| B | $1,000.51 | $749.67 | $841.45 | $1,241.31 |
| C | $305.57 | $246.21 | $267.17 | $0.00 |
| D | $412.48 | $328.14 | $358.01 | $294.62 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Architectural memory | 0.25 | $1,462.25 |
| B | Contracted oligopoly | 0.40 | $852.53 |
| C | Commodity reset | 0.25 | $272.34 |
| D | Execution displacement | 0.08 | $365.26 |
| E | Restructuring | 0.02 | $0.00 |
| — | **Probability-weighted fair value** | **1.00** | **$803.88** |