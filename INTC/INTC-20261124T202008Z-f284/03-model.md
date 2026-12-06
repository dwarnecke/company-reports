# Intel Corporation (INTC) — Model

**Constants —** `r = 0.0932 = 0.0491` nominal 10-year Treasury par yield dated November 24, 2026 ([U.S. Treasury, row 11/24/2026, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 0.0441` trailing-12-month adjusted-payout implied U.S. ERP dated November 1, 2026 ([Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 24, 2026; diluted shares 5,373 million; excess assets $56,813.8 million; `L = 0.3926381329051963817206406391`; units are USD millions except per-share values, ratios and percentages. Sources retrieved November 24, 2026.

The probability-weighted model value is **$22.6781 per share**. The five outcomes and their 0.25/0.40/0.20/0.10/0.05 probabilities are unchanged from Weigh.

Forecast periods end each November 24 from 2027 through 2036. All figures below are derived model outputs or judgments, not management guidance or analyst estimates. Calculations use `[decimal]` arithmetic and repeated division for discount factors in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/INTC/INTC-20261124T202008Z-f284/workings/03-model-dcf.ps1).

## Period-1 bridge

Intel guided to Q4 2026 revenue of $15.0–$16.0 billion and expected PC weakness through at least H1 2027. Period 1 uses approximately one month at the $15.5 billion quarterly midpoint and eleven months at the outcome-specific 2027 run rate. The segment allocation is a judgment. [Intel, “Third-Quarter 2026 Financial Results,” Business Outlook and CFO statement](https://www.intc.com/news-events/press-releases/detail/1786/intel-reports-third-quarter-2026-financial-results).

| ID | Period-1 revenue | One month at Q4 midpoint | Implied annual 2027 run rate |
|---|---:|---:|---:|
| O1 | 64,500.0 | 5,166.7 | 64,727.3 |
| O2 | 63,000.0 | 5,166.7 | 63,090.9 |
| O3 | 61,000.0 | 5,166.7 | 60,909.1 |
| O4 | 55,000.0 | 5,166.7 | 54,363.6 |

No unreported operating cash movement between the September 26 balance sheet and valuation date is invented. The Q3 equity offering is already in reported cash. Classiq had not closed, and the post-quarter substrate agreements disclosed commitments rather than a current cash balance; their modeled payments appear in periods 1 and 2.

## O1 — Foundry Breakout

### Operating forecast

Foundry revenue is external Foundry revenue only; internal Foundry transfers are not double-counted. SBC is included in operating expenses.

| P | CCPG | DCAI | External Foundry | Other | Revenue | Operating margin | Operating income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 31,000.0 | 29,000.0 | 2,000.0 | 2,500.0 | 64,500.0 | 8.0% | 5,160.0 | 2,580.0 |
| 2 | 31,930.0 | 33,350.0 | 3,600.0 | 2,575.0 | 71,455.0 | 12.0% | 8,574.6 | 2,858.2 |
| 3 | 33,207.2 | 37,352.0 | 5,760.0 | 2,652.2 | 78,971.4 | 16.0% | 12,635.4 | 3,000.9 |
| 4 | 34,535.5 | 41,087.2 | 8,352.0 | 2,745.1 | 86,719.8 | 19.0% | 16,476.8 | 3,121.9 |
| 5 | 35,916.9 | 44,374.2 | 11,275.2 | 2,841.2 | 94,407.4 | 21.0% | 19,825.6 | 3,209.9 |
| 6 | 37,353.6 | 47,480.4 | 14,094.0 | 2,949.1 | 101,877.1 | 22.0% | 22,413.0 | 3,260.1 |
| 7 | 38,847.7 | 50,329.2 | 16,630.9 | 3,061.2 | 108,869.0 | 22.0% | 23,951.2 | 3,266.1 |
| 8 | 40,401.6 | 52,845.6 | 18,626.6 | 3,177.5 | 115,051.4 | 21.5% | 24,736.1 | 3,451.5 |
| 9 | 41,936.9 | 54,959.5 | 19,930.5 | 3,298.3 | 120,125.1 | 20.5% | 24,625.7 | 3,603.8 |
| 10 | 43,530.5 | 57,047.9 | 20,687.9 | 3,423.6 | 124,689.9 | 20.0% | 24,938.0 | 3,740.7 |

### Income to common and owner cash flow

| P | Interest | Cash tax | NCI income | Net income to common | D&A | Gross capex | Project funding | Net capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,757.4 | 0.0 | 322.5 | 2,080.1 | 13,545.0 | 18,060.0 | 1,806.0 | 16,254.0 | 1,051.0 | 5,200.0 | 3,518.0 | (3,361.8) |
| 2 | 2,950.9 | 281.2 | 357.3 | 4,985.3 | 14,291.0 | 18,578.3 | 1,857.8 | 16,720.5 | 556.4 | 2,750.0 | 2,252.1 | 1,501.5 |
| 3 | 3,074.7 | 956.1 | 394.9 | 8,209.8 | 14,214.9 | 18,163.4 | 1,816.3 | 16,347.1 | 601.3 | 700.0 | 1,348.1 | 6,124.4 |
| 4 | 3,148.9 | 1,999.2 | 433.6 | 10,895.1 | 13,875.2 | 17,344.0 | 1,387.5 | 15,956.4 | 619.9 | 750.0 | 1,355.0 | 8,799.0 |
| 5 | 3,223.4 | 2,988.4 | 472.0 | 13,141.7 | 13,217.0 | 16,049.3 | 963.0 | 15,086.3 | 615.0 | 800.0 | 1,289.5 | 11,147.0 |
| 6 | 3,294.3 | 3,632.5 | 509.4 | 14,976.7 | 12,225.2 | 15,281.6 | 764.1 | 14,517.5 | 597.6 | 850.0 | 1,468.4 | 12,705.3 |
| 7 | 3,375.1 | 4,115.2 | 544.3 | 15,916.5 | 11,975.6 | 14,153.0 | 707.6 | 13,445.3 | 15.0 | 900.0 | 936.3 | 14,468.1 |
| 8 | 3,426.6 | 4,475.0 | 575.3 | 16,259.2 | 11,505.1 | 12,655.7 | 632.8 | 12,022.9 | (111.6) | 950.0 | 532.5 | 15,435.5 |
| 9 | 3,455.9 | 4,445.7 | 600.6 | 16,123.5 | 10,811.3 | 12,012.5 | 600.6 | 11,411.9 | 355.2 | 1,000.0 | 767.9 | 14,935.6 |
| 10 | 3,498.1 | 4,502.4 | 623.4 | 16,314.0 | 9,975.2 | 11,222.1 | 561.1 | 10,661.0 | 319.5 | 1,050.0 | 807.0 | 15,065.7 |

### Operating balance sheet

“Other capital” is the balancing non-debt claim after current operating liabilities are netted into working capital; it includes common, NCI and other operating claims rather than representing GAAP common equity alone.

| P | Operating cash | Net working capital | PP&E | Other operating assets | Total operating assets | Debt | Other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,989.2 | 5,160.0 | 110,912.6 | 36,004.4 | 158,066.2 | 53,652.0 | 104,414.2 |
| 2 | 5,989.2 | 5,716.4 | 116,343.2 | 37,611.1 | 165,659.9 | 55,904.2 | 109,755.7 |
| 3 | 5,989.2 | 6,317.7 | 121,428.9 | 37,173.9 | 170,909.8 | 57,252.3 | 113,657.5 |
| 4 | 5,989.2 | 6,937.6 | 126,007.7 | 36,813.9 | 175,748.4 | 58,607.3 | 117,141.1 |
| 5 | 5,989.2 | 7,552.6 | 129,897.3 | 36,556.6 | 179,995.7 | 59,896.9 | 120,098.8 |
| 6 | 5,989.2 | 8,150.2 | 133,931.7 | 36,428.5 | 184,499.6 | 61,365.3 | 123,134.3 |
| 7 | 5,989.2 | 8,165.2 | 137,067.1 | 36,370.5 | 187,592.0 | 62,301.6 | 125,290.3 |
| 8 | 5,989.2 | 8,053.6 | 139,138.0 | 36,400.1 | 189,580.9 | 62,834.1 | 126,746.8 |
| 9 | 5,989.2 | 8,408.8 | 141,204.2 | 36,535.2 | 192,137.3 | 63,602.0 | 128,535.3 |
| 10 | 5,989.2 | 8,728.3 | 143,249.1 | 36,787.2 | 194,753.7 | 64,409.0 | 130,344.7 |

### O1 valuation

| PV periods 1–10 | P11 NOPAT | R | P11 NOPAT reinvested | P11 net investment | P11 owner CF | Terminal value | PV terminal | Excess assets | Unfloored equity | Per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 51,811.3 | 20,449.6 | 15.0% | 25.333% | 5,180.6 | 13,857.4 | 251,040.6 | 102,978.8 | 56,813.8 | 211,603.9 | **$39.3828** |

The floor does not bind. This value requires recurring external Foundry revenue to reach $20.7 billion and Foundry scale/process barriers to remain effective beyond period 10.

## O2 — Internal IDM

### Operating forecast

| P | CCPG | DCAI | External Foundry | Other | Revenue | Operating margin | Operating income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 31,000.0 | 28,300.0 | 1,200.0 | 2,500.0 | 63,000.0 | 6.0% | 3,780.0 | 2,520.0 |
| 2 | 31,000.0 | 30,564.0 | 1,440.0 | 2,550.0 | 65,554.0 | 8.0% | 5,244.3 | 2,622.2 |
| 3 | 31,310.0 | 32,703.5 | 1,656.0 | 2,601.0 | 68,270.5 | 9.5% | 6,485.7 | 2,594.3 |
| 4 | 31,936.2 | 34,665.7 | 1,854.7 | 2,666.0 | 71,122.6 | 10.5% | 7,467.9 | 2,560.4 |
| 5 | 32,734.6 | 36,399.0 | 2,040.2 | 2,746.0 | 73,919.8 | 11.0% | 8,131.2 | 2,513.3 |
| 6 | 33,716.6 | 38,036.9 | 2,203.4 | 2,842.1 | 76,799.1 | 11.5% | 8,831.9 | 2,457.6 |
| 7 | 34,896.7 | 39,558.4 | 2,335.6 | 2,950.1 | 79,740.9 | 12.0% | 9,568.9 | 2,392.2 |
| 8 | 36,222.8 | 41,061.6 | 2,452.4 | 3,062.2 | 82,799.0 | 12.0% | 9,935.9 | 2,484.0 |
| 9 | 37,599.3 | 42,622.0 | 2,550.5 | 3,178.6 | 85,950.3 | 12.0% | 10,314.0 | 2,578.5 |
| 10 | 39,028.0 | 44,241.6 | 2,647.4 | 3,299.4 | 89,216.4 | 12.0% | 10,706.0 | 2,676.5 |

### Income to common and owner cash flow

| P | Interest | Cash tax | NCI income | Net income to common | D&A | Gross capex | Project funding | Net capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,757.4 | 0.0 | 252.0 | 770.6 | 13,230.0 | 17,010.0 | 1,701.0 | 15,309.0 | 616.0 | 5,200.0 | 3,099.9 | (4,024.5) |
| 2 | 2,927.9 | 0.0 | 262.2 | 2,054.2 | 13,110.8 | 15,733.0 | 1,258.6 | 14,474.3 | 191.6 | 2,750.0 | 1,690.3 | (560.5) |
| 3 | 3,020.8 | 173.2 | 273.1 | 3,018.5 | 12,288.7 | 14,336.8 | 860.2 | 13,476.6 | 203.7 | 350.0 | 683.8 | 1,960.7 |
| 4 | 3,058.4 | 440.9 | 284.5 | 3,684.0 | 11,379.6 | 12,802.1 | 640.1 | 12,162.0 | 213.9 | 375.0 | 538.4 | 2,851.1 |
| 5 | 3,088.1 | 756.5 | 295.7 | 3,991.0 | 10,348.8 | 11,827.2 | 591.4 | 11,235.8 | (159.8) | 400.0 | 442.6 | 3,306.3 |
| 6 | 3,112.4 | 1,029.5 | 307.2 | 4,382.8 | 9,215.9 | 10,751.9 | 430.1 | 10,321.8 | 201.6 | 425.0 | 680.2 | 3,330.6 |
| 7 | 3,149.8 | 1,283.8 | 319.0 | 4,816.3 | 8,771.5 | 9,568.9 | 382.8 | 9,186.1 | 205.9 | 450.0 | 420.3 | 4,166.1 |
| 8 | 3,172.9 | 1,420.2 | 331.2 | 5,011.5 | 8,279.9 | 9,107.9 | 364.3 | 8,743.6 | 214.1 | 475.0 | 452.6 | 4,311.4 |
| 9 | 3,197.8 | 1,494.4 | 343.8 | 5,278.0 | 7,735.5 | 8,595.0 | 343.8 | 8,251.2 | 220.6 | 500.0 | 485.4 | 4,527.1 |
| 10 | 3,224.5 | 1,571.1 | 356.9 | 5,553.5 | 7,137.3 | 8,029.5 | 321.2 | 7,708.3 | 228.6 | 525.0 | 520.1 | 4,749.0 |

### Operating balance sheet

| P | Operating cash | Net working capital | PP&E | Other operating assets | Total operating assets | Debt | Other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,989.2 | 4,725.0 | 110,152.4 | 36,029.6 | 156,896.2 | 53,233.9 | 103,662.3 |
| 2 | 5,989.2 | 4,916.6 | 113,823.4 | 37,730.7 | 162,459.9 | 54,924.2 | 107,535.7 |
| 3 | 5,989.2 | 5,120.3 | 116,854.6 | 37,097.6 | 165,061.8 | 55,608.0 | 109,453.7 |
| 4 | 5,989.2 | 5,334.2 | 119,187.5 | 36,562.3 | 167,073.1 | 56,146.5 | 110,926.7 |
| 5 | 5,989.2 | 5,174.4 | 121,493.8 | 36,134.4 | 168,791.7 | 56,589.0 | 112,202.7 |
| 6 | 5,989.2 | 5,375.9 | 123,767.0 | 35,822.1 | 170,954.2 | 57,269.3 | 113,685.0 |
| 7 | 5,989.2 | 5,581.9 | 125,266.1 | 35,570.4 | 172,407.6 | 57,689.6 | 114,717.9 |
| 8 | 5,989.2 | 5,795.9 | 126,756.5 | 35,383.0 | 173,924.6 | 58,142.2 | 115,782.4 |
| 9 | 5,989.2 | 6,016.5 | 128,234.9 | 35,264.1 | 175,504.7 | 58,627.7 | 116,877.1 |
| 10 | 5,989.2 | 6,245.1 | 129,698.0 | 35,218.2 | 177,150.5 | 59,147.7 | 118,002.8 |

### O2 valuation

| PV periods 1–10 | P11 NOPAT | R | P11 NOPAT reinvested | P11 net investment | P11 owner CF | Terminal value | PV terminal | Excess assets | Unfloored equity | Per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 11,740.1 | 8,779.1 | 12.0% | 31.667% | 2,780.1 | 4,150.2 | 75,185.1 | 30,841.5 | 56,813.8 | 99,395.4 | **$18.4990** |

The floor does not bind. External Foundry remains supplemental, while the owned manufacturing base keeps the terminal margin materially below a fabless peer.

## O3 — Fabless Pivot

### Operating forecast

| P | CCPG | DCAI | External Foundry | Other | Revenue | Operating margin | Operating income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 30,500.0 | 27,500.0 | 600.0 | 2,400.0 | 61,000.0 | 3.0% | 1,830.0 | 2,440.0 |
| 2 | 29,585.0 | 28,600.0 | 300.0 | 2,400.0 | 60,885.0 | 5.0% | 3,044.2 | 2,435.4 |
| 3 | 28,993.3 | 29,458.0 | 150.0 | 2,400.0 | 61,001.3 | 8.0% | 4,880.1 | 2,318.0 |
| 4 | 28,993.3 | 30,047.2 | 75.0 | 2,448.0 | 61,563.5 | 12.0% | 7,387.6 | 2,216.3 |
| 5 | 29,573.2 | 30,948.6 | 37.5 | 2,521.4 | 63,080.7 | 15.0% | 9,462.1 | 2,144.7 |
| 6 | 30,460.4 | 32,031.8 | 18.8 | 2,609.7 | 65,120.6 | 18.0% | 11,721.7 | 2,083.9 |
| 7 | 31,526.5 | 33,249.0 | 9.4 | 2,708.9 | 67,493.7 | 19.0% | 12,823.8 | 2,024.8 |
| 8 | 32,724.5 | 34,512.4 | 4.7 | 2,811.8 | 70,053.4 | 19.0% | 13,310.1 | 2,101.6 |
| 9 | 33,968.0 | 35,823.9 | 2.3 | 2,918.6 | 72,712.9 | 19.0% | 13,815.5 | 2,181.4 |
| 10 | 35,258.8 | 37,185.2 | 1.2 | 3,029.6 | 75,474.7 | 19.0% | 14,340.2 | 2,264.2 |

### Income to common and owner cash flow

| P | Interest | Cash tax | NCI income | Net income to common | D&A | Gross capex | Project funding | Net capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,757.4 | 0.0 | 244.0 | (1,171.4) | 12,810.0 | 10,980.0 | 549.0 | 10,431.0 | 161.0 | 8,200.0 | 0.0 | (7,153.4) |
| 2 | 2,757.4 | 0.0 | 243.5 | 43.3 | 10,959.3 | 7,306.2 | 219.2 | 7,087.0 | (312.5) | 6,750.0 | 0.0 | (2,521.9) |
| 3 | 2,757.4 | 106.1 | 183.0 | 1,833.6 | 8,540.2 | 4,270.1 | 0.0 | 4,270.1 | (297.4) | 2,500.0 | 0.0 | 3,901.1 |
| 4 | 2,757.4 | 463.0 | 184.7 | 3,982.5 | 6,156.3 | 2,462.5 | 0.0 | 2,462.5 | (274.1) | 1,000.0 | 0.0 | 6,950.4 |
| 5 | 2,757.4 | 1,005.7 | 126.2 | 5,572.9 | 4,415.6 | 2,207.8 | 0.0 | 2,207.8 | (232.0) | 500.0 | 0.0 | 7,512.6 |
| 6 | 2,757.4 | 1,613.6 | 130.2 | 7,220.5 | 3,256.0 | 2,083.9 | 0.0 | 2,083.9 | 102.0 | 500.0 | 0.0 | 7,790.7 |
| 7 | 2,757.4 | 2,013.3 | 135.0 | 7,918.2 | 2,699.7 | 2,024.8 | 0.0 | 2,024.8 | 118.7 | 500.0 | 0.0 | 7,974.4 |
| 8 | 2,757.4 | 2,216.1 | 140.1 | 8,196.6 | 2,451.9 | 2,101.6 | 0.0 | 2,101.6 | 128.0 | 500.0 | 0.0 | 7,918.9 |
| 9 | 2,757.4 | 2,322.2 | 145.4 | 8,590.5 | 2,326.8 | 2,181.4 | 0.0 | 2,181.4 | 133.0 | 500.0 | 0.0 | 8,102.9 |
| 10 | 2,757.4 | 2,432.4 | 150.9 | 8,999.5 | 2,264.2 | 2,264.2 | 0.0 | 2,264.2 | 138.1 | 500.0 | 0.0 | 8,361.4 |

### Operating balance sheet

The balance sheet incorporates $30.0/$20.0/$5.0 billion of noncash PP&E impairments in periods 1–3 and $5.0/$3.0 billion of other-asset impairments in periods 2–3. These do not enter owner cash flow; the modeled cash exit costs do.

| P | Operating cash | Net working capital | PP&E | Other operating assets | Total operating assets | Debt | Other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,989.2 | 4,270.0 | 74,508.8 | 36,063.2 | 120,831.2 | 50,134.0 | 70,697.2 |
| 2 | 5,989.2 | 3,957.5 | 51,732.4 | 32,936.5 | 94,615.6 | 50,134.0 | 44,481.6 |
| 3 | 5,989.2 | 3,660.1 | 43,145.6 | 29,753.2 | 82,548.1 | 50,134.0 | 32,414.1 |
| 4 | 5,989.2 | 3,386.0 | 39,944.3 | 29,760.7 | 79,080.2 | 50,134.0 | 28,946.2 |
| 5 | 5,989.2 | 3,154.0 | 38,089.7 | 29,907.5 | 77,140.4 | 50,134.0 | 27,006.4 |
| 6 | 5,989.2 | 3,256.0 | 37,178.0 | 30,147.0 | 76,570.2 | 50,134.0 | 26,436.2 |
| 7 | 5,989.2 | 3,374.7 | 36,719.1 | 30,431.0 | 76,514.0 | 50,134.0 | 26,380.0 |
| 8 | 5,989.2 | 3,502.7 | 36,564.9 | 30,734.9 | 76,791.7 | 50,134.0 | 26,657.7 |
| 9 | 5,989.2 | 3,635.6 | 36,605.7 | 31,048.7 | 77,279.2 | 50,134.0 | 27,145.2 |
| 10 | 5,989.2 | 3,773.7 | 36,786.8 | 31,367.6 | 77,917.3 | 50,134.0 | 27,783.3 |

### O3 valuation

| PV periods 1–10 | P11 NOPAT | R | P11 NOPAT reinvested | P11 net investment | P11 owner CF | Terminal value | PV terminal | Excess assets | Unfloored equity | Per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 23,794.1 | 11,759.3 | 12.0% | 31.667% | 3,723.8 | 7,162.6 | 129,756.7 | 53,227.2 | 56,813.8 | 133,835.1 | **$24.9088** |

The floor does not bind. No new debt is available during the explicit transition; period-11 borrowing returns to `L × net investment` once the business has reached the modeled stable fabless form.

## O4 — Franchise Erosion

### Operating forecast

| P | CCPG | DCAI | External Foundry | Other | Revenue | Operating margin | Operating income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27,000.0 | 25,000.0 | 700.0 | 2,300.0 | 55,000.0 | (5.0%) | (2,750.0) | 2,200.0 |
| 2 | 24,300.0 | 23,000.0 | 595.0 | 2,185.0 | 50,080.0 | (4.0%) | (2,003.2) | 2,003.2 |
| 3 | 22,356.0 | 21,620.0 | 523.6 | 2,075.8 | 46,575.4 | (2.0%) | (931.5) | 1,769.9 |
| 4 | 21,238.2 | 20,755.2 | 471.2 | 2,013.5 | 44,478.1 | 0.0% | 0.0 | 1,601.2 |
| 5 | 20,813.4 | 20,340.1 | 447.7 | 1,973.2 | 43,574.4 | 1.0% | 435.7 | 1,481.5 |
| 6 | 20,813.4 | 20,340.1 | 447.7 | 1,973.2 | 43,574.4 | 2.0% | 871.5 | 1,394.4 |
| 7 | 21,229.7 | 20,746.9 | 456.6 | 2,012.7 | 44,445.9 | 3.0% | 1,333.4 | 1,333.4 |
| 8 | 21,866.6 | 21,369.3 | 470.3 | 2,073.1 | 45,779.3 | 3.5% | 1,602.3 | 1,373.4 |
| 9 | 22,631.9 | 22,117.2 | 486.8 | 2,145.6 | 47,381.6 | 4.0% | 1,895.3 | 1,421.4 |
| 10 | 23,491.9 | 22,957.7 | 505.3 | 2,227.1 | 49,182.1 | 4.0% | 1,967.3 | 1,475.5 |

### Income to common and owner cash flow

| P | Interest | Cash tax | NCI income | Net income to common | D&A | Gross capex | Project funding | Net capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,757.4 | 0.0 | 165.0 | (5,672.4) | 11,550.0 | 12,100.0 | 363.0 | 11,737.0 | (534.0) | 7,200.0 | 0.0 | (12,525.4) |
| 2 | 2,757.4 | 0.0 | 150.2 | (4,910.8) | 10,016.0 | 9,014.4 | 0.0 | 9,014.4 | (570.2) | 4,750.0 | 0.0 | (8,089.0) |
| 3 | 2,757.4 | 0.0 | 93.2 | (3,782.0) | 8,383.6 | 6,520.5 | 0.0 | 6,520.5 | (443.2) | 2,000.0 | 0.0 | (3,475.9) |
| 4 | 2,757.4 | 0.0 | 89.0 | (2,846.3) | 7,116.5 | 4,892.6 | 0.0 | 4,892.6 | (337.7) | 1,000.0 | 0.0 | (1,284.7) |
| 5 | 2,757.4 | 0.0 | 43.6 | (2,365.2) | 6,100.4 | 3,921.7 | 0.0 | 3,921.7 | (45.2) | 500.0 | 0.0 | (641.3) |
| 6 | 2,757.4 | 0.0 | 43.6 | (1,929.5) | 5,228.9 | 3,486.0 | 0.0 | 3,486.0 | 0.0 | 250.0 | 0.0 | (436.5) |
| 7 | 2,757.4 | 0.0 | 44.4 | (1,468.4) | 4,444.6 | 3,111.2 | 0.0 | 3,111.2 | 43.6 | 250.0 | 0.0 | (428.6) |
| 8 | 2,757.4 | 0.0 | 45.8 | (1,200.9) | 3,662.3 | 2,975.7 | 0.0 | 2,975.7 | 66.7 | 250.0 | 0.0 | (830.9) |
| 9 | 2,757.4 | 0.0 | 47.4 | (909.5) | 3,316.7 | 2,842.9 | 0.0 | 2,842.9 | 80.1 | 250.0 | 0.0 | (765.8) |
| 10 | 2,757.4 | 0.0 | 49.2 | (839.3) | 2,950.9 | 2,950.9 | 0.0 | 2,950.9 | 90.0 | 250.0 | 0.0 | (1,179.3) |

### Operating balance sheet

The roll includes PP&E impairments of $10/$10/$8/$5/$3/$1 billion in periods 1–6 and other-asset impairments of $5/$4/$3/$2/$1 billion in periods 1–5.

| P | Operating cash | Net working capital | PP&E | Other operating assets | Total operating assets | Debt | Other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,989.2 | 3,575.0 | 96,788.0 | 31,164.0 | 137,516.2 | 50,134.0 | 87,382.2 |
| 2 | 5,989.2 | 3,004.8 | 86,587.7 | 29,112.7 | 124,694.4 | 50,134.0 | 74,560.4 |
| 3 | 5,989.2 | 2,561.6 | 77,395.4 | 25,442.0 | 111,388.2 | 50,134.0 | 61,254.2 |
| 4 | 5,989.2 | 2,223.9 | 70,740.8 | 22,872.7 | 101,826.6 | 50,134.0 | 51,692.6 |
| 5 | 5,989.2 | 2,178.7 | 66,050.1 | 21,384.7 | 95,602.7 | 50,134.0 | 45,468.7 |
| 6 | 5,989.2 | 2,178.7 | 63,725.4 | 20,966.4 | 92,859.7 | 50,134.0 | 42,725.7 |
| 7 | 5,989.2 | 2,222.3 | 62,747.6 | 20,610.8 | 91,569.9 | 50,134.0 | 41,435.9 |
| 8 | 5,989.2 | 2,289.0 | 62,353.9 | 20,317.8 | 90,949.9 | 50,134.0 | 40,815.9 |
| 9 | 5,989.2 | 2,369.1 | 62,145.4 | 20,052.5 | 90,556.2 | 50,134.0 | 40,422.2 |
| 10 | 5,989.2 | 2,459.1 | 62,381.5 | 19,816.4 | 90,646.2 | 50,134.0 | 40,512.2 |

### O4 valuation

| PV periods 1–10 | P11 NOPAT | R | P11 NOPAT reinvested | P11 net investment | P11 owner CF | Terminal value | PV terminal | Excess assets | Unfloored equity | Per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| (23,916.7) | 1,613.2 | 9.32% | 40.773% | 657.7 | (1,165.9) | (21,120.9) | (8,663.9) | 56,813.8 | 24,233.1 | **$4.5102** |

The floor does not bind, but the terminal value is negative: a 4% operating margin does not cover legacy debt interest, NCI and required reinvestment. Consequently, lowering the discount rate makes this outcome’s sensitivity value lower because it increases the present burden of negative terminal owner cash flow.

## O5 — Financial Restructuring

This is valued as common-shareholder recovery rather than a going concern. Haircuts and the $15 billion contract/exit claim are judgments because the filings contain no liquidation appraisal.

| Recovery asset or claim | Amount |
|---|---:|
| Cash and short-term investments, 100% | 54,005.0 |
| Receivables, 80% | 3,274.4 |
| Inventory, 40% | 5,227.2 |
| PP&E, 25% | 26,328.5 |
| Equity investments, 60% | 5,278.8 |
| Other tangible assets, 25% of $20 billion | 5,000.0 |
| **Gross recovery** | **99,113.9** |
| Debt claim | (50,134.0) |
| Current and long-term operating claims, excluding escrow derivative | (33,198.0) |
| NCI claim | (16,642.0) |
| Contract and exit claims | (15,000.0) |
| Administration, 10% of recoveries | (9,911.4) |
| **Unfloored common recovery** | **(25,771.5)** |
| Unfloored per share | **$(4.7965)** |
| **Floored common recovery and per share** | **$0 / $0.0000** |

## Material assumptions and evidence

### Forecast paths

| Assumption | Value and covered outcomes | Classification and evidence |
|---|---|---|
| Segment starting point | TTM external revenue: CCPG $32,894m, DCAI $23,369m, external Foundry $1,034m and Other $2,595m; derived as FY2025 + 9M26 − 9M25. | **Derived.** Intel Q3 segment disclosures show that current Foundry revenue is overwhelmingly internal and that 9M external revenue was $878m, primarily Altera transition revenue. Intel Q3 Form 10-Q, Note 2 and MD&A pp. 32–36. |
| Revenue drivers | O1 assumes rapid external Foundry adoption and strong DCAI; O2 assumes DCAI growth and modest external Foundry; O3 eliminates external Foundry while products survive; O4 assumes several years of product decline. Period-10 growth is approximately 3.8% in every going concern. | **Judgment implementing Weigh.** Intel reported 9M server ASP +44%, server volume +4%, client ASP +17% and client volume −12%; current external Foundry revenue remained limited. [Intel Q3 2026 Form 10-Q, MD&A pp. 32–35](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm). |
| Operating-margin paths | O1: 8/12/16/19/21/22/22/21.5/20.5/20%; O2: 6/8/9.5/10.5/11/11.5/12/12/12/12%; O3: 3/5/8/12/15/18/19/19/19/19%; O4: −5/−4/−2/0/1/2/3/3.5/4/4%. | **Judgment.** Q3 Intel GAAP operating margin was 15.3%, but TTM earnings include unusually favorable DCAI mix and nonrecurring items. AMD’s 9M26 GAAP margin was a derived 17.91%, while TSMC’s Q3 margin was 58.7%; Intel’s consolidated Foundry/Products mix warrants lower margins than TSMC. |
| Gross capex ratios | O1: 28% fading to 9%; O2: 27% to 9%; O3: 18% to 3%; O4: 22% to 6%. | **Judgment anchored to history and commitments.** TTM gross cash capex was $15,855m, or 26.5% of revenue. Intel disclosed $19.6bn of capital commitments, mostly due within twelve months. Intel Q3 Form 10-Q, Note 14 p. 24. |
| D&A ratios | O1/O2: 21% fading to 8%; O3: 21% to 3%; O4: 21% to 6%. | **Judgment anchored to TTM D&A of $12,619m, 21.1% of revenue.** O3 and O4 include separate noncash asset impairments. |
| Net working-capital ratios | O1: 8% fading to 7%; O2: 7.5% fading to 7%; O3: 7% to 5%; O4: 6.5% to 5%. Starting NWC is $4,109m. | **Derived start; judgment thereafter.** Starting NWC is AR + inventory + other current operating assets less AP, accrued compensation and operating accrued liabilities, excluding the escrow derivative. |
| SBC | 4% of revenue initially, fading to 3% in every outcome. It remains an operating expense and is never added back. | **Judgment anchored to TTM SBC of $2,432m, or 4.1% of revenue.** |
| Tax | Cash rates ramp from zero toward 21%: O1 reaches 21% in P8; O2 in P8; O3 in P8; O4 pays no tax because pretax income remains negative. Terminal tax is 21%. | **Judgment.** The U.S. statutory rate is 21%; Intel had $19.265bn of gross deferred tax assets, a $16.402bn valuation allowance, and $261m federal plus $2.9bn non-U.S. NOL carryforwards at FY2025. Intel 2025 Form 10-K, Note 8 pp. 83–86. |
| NCI income | O1 0.5% of revenue; O2 0.4%; O3 fades from 0.4% to 0.2%; O4 fades from 0.3% to 0.1%. | **Judgment anchored to Q3 NCI income of $200m and reported NCI of $16.642bn.** NCI income is deducted to reach common income. |
| Other reinvestment | All outcomes: P1 includes $1.9bn Classiq purchase plus $3.3bn substrate funding. P2 includes the $350m Classiq maximum contingent consideration and $2.4bn remaining substrate funding, using the midpoint of Intel’s $5.3–$6.1bn estimate. O3 adds cash wind-down costs of $3.0/$4.0/$2.0bn in P1–P3; O4 adds $2.0bn annually in P1–P3 before tapering. | **Sourced commitments; timing and exit costs are judgments.** Intel disclosed the $1.9bn Classiq agreement, up to $350m contingent consideration and a cash-or-stock election; holding shares fixed requires assumed cash settlement. It also disclosed $5.3–$6.1bn of substrate funding, including about $3.3bn by end-2027. Intel Q3 Form 10-Q, acquisition disclosure and Note 14 p. 24. |
| Project-linked funding | Gross capex is reduced by funding ratios of 10% fading to 5% in O1, 10% to 4% in O2, 5%/3%/zero in O3 and 3%/zero in O4. | **Judgment.** Intel reported capital-related government incentive proceeds and substantial SCIP partner contributions. Because this funding exists only with the related fab assets, it is netted against capex rather than treated as borrowing. |
| Borrowing | O1/O2 borrow `L × net investment`; O3/O4 receive no new borrowing during periods 1–10. Existing debt is refinanced. All base terminal values use the required `L × terminal net investment`; the no-borrowing sensitivity removes it. | **Formula plus judgment about lender availability.** O3/O4 transition economics do not support incremental unsecured borrowing. |
| Debt cost | 5.5% on opening debt each year. | **Judgment.** Intel’s April 2026 $6.5bn notes carried coupons from 4.65% to 6.20%, with a weighted rate close to 5.45%. Intel Q3 Form 10-Q, Note 11 p. 20. |
| Impairments | O3 PP&E: $30/$20/$5bn in P1–P3; other assets: $5/$3bn in P2–P3. O4 PP&E: $10/$10/$8/$5/$3/$1bn; other assets: $5/$4/$3/$2/$1bn. | **Judgment implementing the Weigh outcomes.** Intel warns that node abandonment can cause impairments, incentive repayment, SCIP penalties and exit costs, but does not quantify a 14A exit. Noncash impairments affect the balance sheet, not normalized owner cash flow. |
| Terminal growth | `g = 3.8%`, comprising CBO’s 1.8% average real GDP growth for 2027–2036 plus 2.0% PCE inflation from 2030 onward. | **Derived macroeconomic proxy.** [CBO, “The Budget and Economic Outlook: 2026 to 2036,” Growth of Real GDP and Inflation sections](https://www.cbo.gov/publication/62105). |
| Terminal return on new capital | O1 15%; O2/O3 12%; O4 equals `r`, 9.32%. | **Judgment constrained by Weigh’s moats.** O1’s manufacturing and x86 barriers warrant the highest return. O2/O3 retain the x86 ecosystem moat but not an external manufacturing moat. All are below the U.S. semiconductor sector’s 20.53% normalized ten-year ROIC. [Damodaran, “Return on Capital by Sector,” Semiconductor row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html). |

### Capital, excess assets and liability classification

Excess assets are derived as:

`$21,846m cash + $32,159m short-term investments + $8,798m equity investments − $5,989.2m minimum operating cash = $56,813.8m`.

Minimum operating cash is a judgment equal to 10% of TTM revenue. No further trapped-cash deduction is made because Intel does not identify a restricted amount within cash and short-term investments. This is a limitation: most equity investments are non-marketable or restricted, and Intel disclosed $22.2 billion of indefinitely reinvested foreign earnings at FY2025. Equity investments are included at carrying amount, not appraised value.

The forecast excludes interest income and investment gains because those assets are added separately. The $13.7 billion escrow-share derivative is excluded from both debt and operating liabilities to avoid counting the same equity-linked obligation through both liabilities and shares.

| Item | Classification and treatment |
|---|---|
| Short- and long-term debt; finance leases | Financing. Included in $50,134m carrying debt; interest charged on opening debt. |
| Operating leases, pension/retiree obligations, deferred compensation, AP and ordinary accrued liabilities | Operating. Reflected in operating margins, NWC or other capital. Intel’s lease and retirement disclosures are in the 2025 Form 10-K, Notes 17 and 19 pp. 97–104. |
| Customer deposits and supplier-linked funding | Operating; netted against the associated working capital or asset rather than counted as borrowing. |
| NCI | Financing claim senior to common. NCI earnings are deducted from consolidated income. |
| Escrow-share derivative | Equity-linked, not debt or operating. Excluded from `L`; current share claims are addressed through the diluted denominator. |
| Legal accruals | Operating. Existing accruals are in reported liabilities; no speculative excess legal claim is separately forecast in going concerns. |
| Owners’ cash shortfall | Negative owner cash flow borne by owners at `r`, with no share issuance, as required. |

Invested capital is derived as:

`$50,134m debt + $131,556m total equity including NCI − $54,005m cash and short-term investments = $127,685m`.

Therefore `L = $50,134m / $127,685m = 39.26381329051963817206406391%`.

The 5,373 million-share denominator is a derived current proxy: 5,310 million quarter-end shares plus the Q3 diluted-versus-basic incremental difference of 63 million. It excludes an additional 66 million contingent escrow shares and conditional Foundry warrants. Classiq is assumed paid in cash because the stage requires a fixed denominator.

### Past and terminal returns

| Measure | Calculation | Result |
|---|---|---:|
| FY2025 reported ROIC | `−$2,214m OI × 79% / $134,256m average invested capital` | (1.3028%) |
| TTM reported ROIC | `$1,762m OI × 79% / $131,607m average invested capital` | 1.0577% |
| TTM mechanical normalized ROIC | `$6,026m OI before identified restructuring × 79% / $131,607m` | 3.6172% |
| O1 terminal reinvestment share | `g / R = 3.8% / 15%` | 25.3333% |
| O2/O3 terminal reinvestment share | `3.8% / 12%` | 31.6667% |
| O4 terminal reinvestment share | `3.8% / 9.32%` | 40.7725% |

The TTM normalized ROIC is only a mechanical comparison: it adds back identified restructuring, including the Mobileye goodwill impairment, but is not an assertion that all remaining earnings are recurring.

### Recovery assumptions

O5 recovery haircuts are judgments rather than market quotes. Cash and marketable debt investments receive 100%; receivables 80%; inventory 40%; PP&E 25%; equity investments 60%; and selected other tangible assets 25%. Goodwill and identified intangibles receive no explicit recovery. Senior claims include reported debt, operating liabilities excluding the escrow derivative, NCI, estimated exit claims and 10% administration costs.

### Limitations

- Intel does not disclose absolute product unit shipments, product-level margins, cost per good die, yield curves, signed 14A volumes or customer contract economics. Segment paths are therefore judgments.
- The use of 9.32% for every outcome is required by the stage and does not charge O4 or O5 a separate distress premium.
- The 5.5% refinancing cost may understate borrowing costs in O3 or O4. The no-new-borrowing sensitivity addresses quantity but not a higher coupon on existing debt.
- The tax shield depends on future taxable income and the release of valuation allowances; jurisdictional limits could delay it.
- Project funding percentages, manufacturing-exit costs and impairment timing are not disclosed by Intel.
- Full carrying value for non-marketable equity investments may overstate realizable excess assets.
- No post-September 26 operating balance sheet exists. Unreported cash generation or spending through November 24 is not estimated.
- O4 has negative terminal common owner cash flow. Its counterintuitive rate sensitivity is a consequence of discounting that negative perpetuity, not a calculation error.
- O5 recoveries omit strategic-premium value but also cannot quantify incentive clawbacks, supplier termination costs or asset-specific liens.
- No stock price, analyst target, consensus estimate or reverse DCF was used.

## Sources

All sources were retrieved November 24, 2026.

- **U.S. Department of the Treasury, [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Exact location: table header “10 Yr” and row November 24, 2026, showing 4.91%.
- **Aswath Damodaran, NYU Stern, [homepage “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Exact location: “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout value of 4.41%.
- **SEC / Intel Corporation, [Form 10-Q for quarter ended September 26, 2026](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), filed October 30, 2026.** Exact locations: Consolidated statements pp. 3–7; Note 2, Operating Segments; Note 4, EPS and Stockholders’ Equity; Note 8, Investments, pp. 17–18; acquisition disclosure for Classiq; Note 11, Borrowings, p. 20; Note 14, Commitments and Contingencies, p. 24; MD&A pp. 30–44.
- **Intel Corporation, [“Intel Reports Third-Quarter 2026 Financial Results”](https://www.intc.com/news-events/press-releases/detail/1786/intel-reports-third-quarter-2026-financial-results), October 29, 2026.** Exact locations: Q3 financial-results table, Business Unit Summary, CFO statement and Business Outlook.
- **SEC / Intel Corporation, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm), filed January 23, 2026.** Exact locations: Note 8, Income Taxes, pp. 83–86; Note 9, Investments, pp. 87–88; Note 13, Borrowings, pp. 91–94; Note 17, Retirement Benefit Plans, pp. 97–100; Note 19, Commitments and Contingencies, pp. 102–105.
- **Congressional Budget Office, [“The Budget and Economic Outlook: 2026 to 2036”](https://www.cbo.gov/publication/62105), February 2026.** Exact locations: “Growth of Real GDP,” stating 1.8% average growth from 2027–2036, and “Overall Inflation and Core Inflation,” stating 2.0% PCE inflation from 2030.
- **Aswath Damodaran, NYU Stern, [“Return on Capital by Sector (US)”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), January 2026 data.** Exact location: Semiconductor row, normalized ten-year ROIC 20.53%.
- **SEC / Advanced Micro Devices, [Form 10-Q for quarter ended September 26, 2026](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), filed November 4, 2026.** Exact location: MD&A segment table p. 28; 9M revenue $35.166bn and operating income $6.298bn, producing a derived 17.91% operating margin.
- **SEC / TSMC, [Form 6-K Exhibit 99.1, Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1046179/000104617926000726/a3q26e_withguidancexfinal.htm), October 15, 2026.** Exact location: opening results and Q3 table, reporting a 58.7% operating margin.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 20.0% | Judgment between AMD’s derived 17.91% 9M26 margin and TSMC’s 58.7% Q3 margin; Intel retains a lower-margin mixed Products/Foundry structure | Durable outcome-dependent manufacturing scale and process/packaging know-how, plus x86 ecosystem | 15.0% | Below Damodaran U.S. semiconductor normalized ROIC of 20.53% |
| O2 | 12.0% | Below AMD’s 17.91% because Intel retains underutilized owned manufacturing | x86 ecosystem and customer integration; no external Foundry moat | 12.0% | Below 20.53% semiconductor normalized ROIC |
| O3 | 19.0% | AMD 9M26 derived operating margin of 17.91% is the direct fabless-x86 benchmark | x86 software, qualification and customer-integration barriers; manufacturing moat ends | 12.0% | Below 20.53% semiconductor normalized ROIC to reflect transition and foundry dependence |
| O4 | 4.0% | Labeled judgment for a resized but economically impaired going concern | None | 9.32% | None; `R = r` |

## Sensitivities

The pre-fade year is P6 for O1, P5 for O2, P6 for O3 and P5 for O4. In that sensitivity, operating margin and capex, D&A and NWC ratios remain at that year’s level through P10.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $46.5048 | $34.4484 | $35.9215 | $41.4188 |
| O2 | $20.6217 | $17.0312 | $16.5633 | $17.2119 |
| O3 | $28.6139 | $22.3365 | $22.8866 | $24.3574 |
| O4 | $3.7827 | $5.0058 | $4.1530 | $2.9627 |
| O5 | $0.0000 | $0.0000 | $0.0000 | N/A — recovery outcome |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Foundry Breakout | 0.25 | $39.3828 |
| O2 | Internal IDM | 0.40 | $18.4990 |
| O3 | Fabless Pivot | 0.20 | $24.9088 |
| O4 | Franchise Erosion | 0.10 | $4.5102 |
| O5 | Financial Restructuring | 0.05 | $0.0000 |
| **Probability-weighted** |  | **1.00** | **$22.6781** |