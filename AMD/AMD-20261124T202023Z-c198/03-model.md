`r = 9.33% = 4.92%` nominal 10-year Treasury par yield, November 23, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/23/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` implied U.S. equity premium, November 1, 2026, trailing 12 months adjusted payout ([Aswath Damodaran, “Damodaran Online,” Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-24`; diluted shares `1,661.00 million`; excess assets `$13,076 million`; debt share `L = 12.19%`; units are USD millions except rates and per-share values. Sources retrieved November 24, 2026.

# AMD model

Notation: **[S]** sourced, **[D]** derived from sourced or judgmental inputs, **[J]** judgment. Forecast schedules are derived; their underlying assumptions are identified separately. Cash occurs at each period end. The decimal-arithmetic calculation is reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261124T202023Z-c198/workings/03-model-dcf.ps1). Its repeated-division check produces `1 / 1.10 / 1.10 = 0.8264462809917355371900826446`.

Owner cash flow is normalized net income to common plus D&A, less capex, working-capital investment and other reinvestment, plus permitted net borrowing. SBC remains in operating expense and is never added back.

## O1 — Platform standard, probability 0.25

Period 1 covers approximately one remaining month of FY2026 and eleven months of FY2027. AMD’s Q4 midpoint implies FY2026 revenue of $52,166 million; management’s “more than 80%” FY2027 growth statement implies more than approximately $93,899 million. O1’s $96,000 million therefore assumes management’s ramp broadly succeeds, with Data Center reaching 82% of revenue. Management also said FY2027 Data Center would exceed 80% of revenue, server revenue would approximately double and AI revenue would more than double. [AMD, “AMD Reports Third Quarter 2026 Financial Results,” Current Outlook and Segment Summary](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results); [AMD Q3 2026 earnings call, pp. 2–3 and 7–12](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf).

### Segment revenue

| P | Ending | Data Center | Client & Gaming | Embedded | Total revenue |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-24 | 79,000 | 12,000 | 5,000 | 96,000 |
| 2 | 2028-11-24 | 105,000 | 12,400 | 5,700 | 123,100 |
| 3 | 2029-11-24 | 130,000 | 12,900 | 6,500 | 149,400 |
| 4 | 2030-11-24 | 151,000 | 13,400 | 7,300 | 171,700 |
| 5 | 2031-11-24 | 169,000 | 13,900 | 8,100 | 191,000 |
| 6 | 2032-11-24 | 183,000 | 14,400 | 8,900 | 206,300 |
| 7 | 2033-11-24 | 194,000 | 14,900 | 9,700 | 218,600 |
| 8 | 2034-11-24 | 203,000 | 15,400 | 10,500 | 228,900 |
| 9 | 2035-11-24 | 211,000 | 15,900 | 11,300 | 238,200 |
| 10 | 2036-11-24 | 219,000 | 16,400 | 12,100 | 247,500 |

The operating path assumes repeat Helios and successor deployments, continued EPYC growth and embedded design-win conversion. Period-10 growth is 3.9%, effectively at terminal `g = 4.0%`.

### Income and owner cash flow

| P | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | ΔNWC | Other reinvest. | Net borrow | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23.0% | 22,080.00 | 356.25 | 2,824.09 | 18,899.66 | 3,360.00 | 4,608.00 | 4,800.00 | 8,071.00 | 5,280.00 | 1,651.22 | 7,007.88 | 6,409.84 |
| 2 | 27.0% | 33,237.00 | 438.81 | 4,591.75 | 28,206.44 | 4,185.40 | 5,539.50 | 5,908.80 | 3,647.00 | 4,924.00 | 1,090.04 | 20,356.18 | 17,030.12 |
| 3 | 30.0% | 44,820.00 | 493.31 | 6,649.00 | 37,677.68 | 4,930.20 | 6,274.80 | 6,723.00 | 2,977.00 | 4,482.00 | 964.08 | 30,734.56 | 23,518.47 |
| 4 | 32.0% | 54,944.00 | 541.52 | 8,704.40 | 45,698.09 | 5,494.40 | 6,524.60 | 6,868.00 | 1,851.00 | 4,292.50 | 790.91 | 40,002.10 | 27,997.89 |
| 5 | 33.5% | 63,985.00 | 581.06 | 10,778.67 | 52,625.27 | 5,921.00 | 6,685.00 | 6,876.00 | 985.00 | 4,775.00 | 725.57 | 47,399.84 | 30,344.51 |
| 6 | 34.5% | 71,173.50 | 617.34 | 12,700.11 | 57,856.05 | 6,189.00 | 6,807.90 | 6,807.90 | 79.00 | 4,744.90 | 588.15 | 53,620.30 | 31,397.36 |
| 7 | 35.0% | 76,510.00 | 646.75 | 13,655.39 | 62,207.87 | 6,339.40 | 6,776.60 | 6,776.60 | 506.00 | 4,809.20 | 648.05 | 57,540.72 | 30,817.67 |
| 8 | 35.5% | 81,259.50 | 679.15 | 14,504.46 | 66,075.89 | 6,409.20 | 6,867.00 | 6,867.00 | 143.00 | 4,806.90 | 603.51 | 61,729.50 | 30,239.73 |
| 9 | 36.0% | 85,752.00 | 709.33 | 15,307.68 | 69,734.99 | 6,431.40 | 6,907.80 | 6,907.80 | 1,116.00 | 4,764.00 | 716.91 | 64,571.91 | 28,932.73 |
| 10 | 36.0% | 89,100.00 | 745.17 | 15,903.87 | 72,450.96 | 6,187.50 | 6,930.00 | 6,930.00 | 1,116.00 | 4,950.00 | 739.59 | 67,124.55 | 27,509.83 |

### Operating balance sheet

“Owner capital” is cumulative operating funding, not the DCF equity value.

| P | Current op. assets | Current op. liabilities | Noncurrent op. assets | Total op. assets | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46,080.00 | 28,800.00 | 65,801.00 | 111,881.00 | 8,776.22 | 74,304.78 | 0.00 |
| 2 | 57,857.00 | 36,930.00 | 71,094.30 | 128,951.30 | 9,866.26 | 82,155.04 | 0.00 |
| 3 | 68,724.00 | 44,820.00 | 76,024.50 | 144,748.50 | 10,830.33 | 89,098.17 | 0.00 |
| 4 | 77,265.00 | 51,510.00 | 80,660.40 | 157,925.40 | 11,621.24 | 94,794.16 | 0.00 |
| 5 | 84,040.00 | 57,300.00 | 85,626.40 | 169,666.40 | 12,346.81 | 100,019.59 | 0.00 |
| 6 | 88,709.00 | 61,890.00 | 90,371.30 | 179,080.30 | 12,934.96 | 104,255.34 | 0.00 |
| 7 | 92,905.00 | 65,580.00 | 95,180.50 | 188,085.50 | 13,583.01 | 108,922.49 | 0.00 |
| 8 | 96,138.00 | 68,670.00 | 99,987.40 | 196,125.40 | 14,186.53 | 113,268.87 | 0.00 |
| 9 | 100,044.00 | 71,460.00 | 104,751.40 | 204,795.40 | 14,903.44 | 118,431.96 | 0.00 |
| 10 | 103,950.00 | 74,250.00 | 109,701.40 | 213,651.40 | 15,643.03 | 123,758.37 | 0.00 |

### Terminal value and result

Period-11 revenue is $257,400.00, EBIT $92,664.00, NOPAT $75,984.48 and net income $75,343.12. With `R = 18.0%`, 22.22% of NOPAT is reinvested: net investment is $16,885.44, debt funds $2,058.74 and owner cash flow is $60,516.42. Terminal value is $1,135,392.45.

PV of periods 1–10 is $254,198.16; PV of terminal value is $465,320.86; adding $13,076.00 of excess assets gives equity value of $732,595.02, or **$441.06 per share**, unfloored and floored.

## O2 — Merchant challenger, probability 0.50

Period-1 revenue is $91,000 million. This is slightly below the guide-implied full-FY2027 floor because the valuation year ends before AMD’s fiscal year and includes a lower-revenue FY2026 month. Data Center is 81% of revenue, but continued customer multi-sourcing, warrants and custom accelerators prevent a platform moat.

### Segment revenue

| P | Ending | Data Center | Client & Gaming | Embedded | Total revenue |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-24 | 74,000 | 12,000 | 5,000 | 91,000 |
| 2 | 2028-11-24 | 90,000 | 12,400 | 5,500 | 107,900 |
| 3 | 2029-11-24 | 103,000 | 12,800 | 6,000 | 121,800 |
| 4 | 2030-11-24 | 113,000 | 13,200 | 6,500 | 132,700 |
| 5 | 2031-11-24 | 121,000 | 13,600 | 7,000 | 141,600 |
| 6 | 2032-11-24 | 127,000 | 14,000 | 7,500 | 148,500 |
| 7 | 2033-11-24 | 132,000 | 14,400 | 8,000 | 154,400 |
| 8 | 2034-11-24 | 136,000 | 14,800 | 8,500 | 159,300 |
| 9 | 2035-11-24 | 140,000 | 15,200 | 9,000 | 164,200 |
| 10 | 2036-11-24 | 144,000 | 15,600 | 9,500 | 169,100 |

Period-10 growth is 3.0%, within one point of `g = 3.5%`.

### Income and owner cash flow

| P | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | ΔNWC | Other reinvest. | Net borrow | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20.0% | 18,200.00 | 356.25 | 2,319.69 | 15,524.06 | 3,458.00 | 4,368.00 | 4,095.00 | 8,081.00 | 4,550.00 | 1,506.74 | 4,672.80 | 4,274.03 |
| 2 | 23.0% | 24,817.00 | 431.59 | 3,413.96 | 20,971.46 | 3,992.30 | 4,855.50 | 4,531.80 | 2,132.00 | 4,316.00 | 746.70 | 15,593.85 | 13,045.92 |
| 3 | 25.0% | 30,450.00 | 468.92 | 4,497.16 | 25,483.92 | 4,384.80 | 5,115.60 | 4,628.40 | 1,284.00 | 3,654.00 | 542.66 | 21,575.78 | 16,510.05 |
| 4 | 26.0% | 34,502.00 | 496.05 | 5,440.95 | 28,564.99 | 4,644.50 | 5,175.30 | 4,644.50 | 526.00 | 3,317.50 | 403.90 | 25,656.19 | 17,957.04 |
| 5 | 26.5% | 37,524.00 | 516.25 | 6,291.32 | 30,716.43 | 4,814.40 | 5,097.60 | 4,531.20 | 716.00 | 2,832.00 | 363.53 | 28,098.36 | 17,988.06 |
| 6 | 27.0% | 40,095.00 | 534.43 | 7,120.90 | 32,439.67 | 4,900.50 | 4,900.50 | 4,455.00 | 327.00 | 2,673.00 | 311.46 | 30,196.63 | 17,681.63 |
| 7 | 27.0% | 41,688.00 | 550.00 | 7,404.84 | 33,733.16 | 4,940.80 | 4,786.40 | 4,323.20 | 885.00 | 2,624.80 | 371.45 | 31,058.01 | 16,634.06 |
| 8 | 27.0% | 43,011.00 | 568.57 | 7,639.64 | 34,802.79 | 4,938.30 | 4,619.70 | 4,301.10 | 735.00 | 2,548.80 | 361.53 | 32,199.12 | 15,773.54 |
| 9 | 27.0% | 44,334.00 | 586.65 | 7,874.52 | 35,872.83 | 4,926.00 | 4,597.60 | 4,433.40 | 735.00 | 2,463.00 | 369.89 | 33,208.92 | 14,879.92 |
| 10 | 27.0% | 45,657.00 | 605.14 | 8,109.33 | 36,942.52 | 5,073.00 | 4,565.70 | 4,565.70 | 735.00 | 2,536.50 | 398.87 | 34,069.90 | 13,962.96 |

### Operating balance sheet

| P | Current op. assets | Current op. liabilities | Noncurrent op. assets | Total op. assets | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 44,590.00 | 27,300.00 | 64,606.00 | 109,196.00 | 8,631.74 | 73,264.26 | 0.00 |
| 2 | 51,792.00 | 32,370.00 | 68,598.30 | 120,390.30 | 9,378.44 | 78,641.86 | 0.00 |
| 3 | 57,246.00 | 36,540.00 | 71,765.10 | 129,011.10 | 9,921.10 | 82,550.00 | 0.00 |
| 4 | 61,042.00 | 39,810.00 | 74,551.80 | 135,593.80 | 10,325.00 | 85,458.80 | 0.00 |
| 5 | 64,428.00 | 42,480.00 | 76,817.40 | 141,245.40 | 10,688.52 | 88,076.88 | 0.00 |
| 6 | 66,825.00 | 44,550.00 | 79,044.90 | 145,869.90 | 10,999.98 | 90,319.92 | 0.00 |
| 7 | 69,480.00 | 46,320.00 | 81,206.50 | 150,686.50 | 11,371.43 | 92,995.07 | 0.00 |
| 8 | 71,685.00 | 47,790.00 | 83,436.70 | 155,121.70 | 11,732.96 | 95,598.74 | 0.00 |
| 9 | 73,890.00 | 49,260.00 | 85,735.50 | 159,625.50 | 12,102.86 | 98,262.64 | 0.00 |
| 10 | 76,095.00 | 50,730.00 | 88,272.00 | 164,367.00 | 12,501.73 | 101,135.27 | 0.00 |

### Terminal value and result

Period-11 revenue is $175,018.50, EBIT $47,255.00, NOPAT $38,749.10 and net income $38,236.52. With `R = 12.0%`, 29.17% of NOPAT is reinvested: net investment is $11,301.82, borrowing $1,377.96 and owner cash flow $28,312.67. Terminal value is $485,637.55.

PV of periods 1–10 is $148,707.21; PV of terminal value is $199,030.11; equity value including excess assets is $360,813.32, or **$217.23 per share**, unfloored and floored.

## O3 — Capacity overreach, probability 0.15

Period-1 revenue is $69,000 million, materially below management’s guidance path. It assumes delayed AI deployments after the already-guided Q4 ramp, leaving inventory, prepayments and commitments underused. Data Center falls in period 2 before recovering; the x86 and Embedded businesses keep AMD a going concern.

### Segment revenue

| P | Ending | Data Center | Client & Gaming | Embedded | Total revenue |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-24 | 52,000 | 12,000 | 5,000 | 69,000 |
| 2 | 2028-11-24 | 43,000 | 11,500 | 4,700 | 59,200 |
| 3 | 2029-11-24 | 42,000 | 11,800 | 4,800 | 58,600 |
| 4 | 2030-11-24 | 46,000 | 12,200 | 5,000 | 63,200 |
| 5 | 2031-11-24 | 50,000 | 12,600 | 5,200 | 67,800 |
| 6 | 2032-11-24 | 54,000 | 13,000 | 5,400 | 72,400 |
| 7 | 2033-11-24 | 57,500 | 13,400 | 5,600 | 76,500 |
| 8 | 2034-11-24 | 60,500 | 13,800 | 5,800 | 80,100 |
| 9 | 2035-11-24 | 63,000 | 14,200 | 6,000 | 83,200 |
| 10 | 2036-11-24 | 65,000 | 14,600 | 6,200 | 85,800 |

Period-10 growth is 3.1%, close to `g = 3.0%`.

### Income and owner cash flow

| P | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | ΔNWC | Other reinvest. | Net borrow | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12.0% | 8,280.00 | 356.25 | 1,030.09 | 6,893.66 | 3,105.00 | 3,450.00 | 2,760.00 | 9,421.00 | 3,450.00 | 1,485.16 | (3,802.18) | (3,477.71) |
| 2 | 5.0% | 2,960.00 | 430.51 | 328.83 | 2,200.66 | 2,664.00 | 2,960.00 | 1,480.00 | (3,830.00) | 1,184.00 | (503.06) | 5,823.60 | 4,872.06 |
| 3 | 7.0% | 4,102.00 | 405.35 | 480.56 | 3,216.08 | 2,519.80 | 2,812.80 | 1,465.00 | (1,908.00) | 879.00 | (289.79) | 5,303.09 | 4,057.99 |
| 4 | 10.0% | 6,320.00 | 390.87 | 830.08 | 5,099.06 | 2,528.00 | 2,844.00 | 1,769.60 | (252.00) | 948.00 | (46.14) | 5,431.32 | 3,801.44 |
| 5 | 13.0% | 8,814.00 | 388.56 | 1,263.82 | 7,161.63 | 2,576.40 | 2,847.60 | 2,034.00 | 242.00 | 813.60 | 29.51 | 6,949.13 | 4,448.71 |
| 6 | 15.0% | 10,860.00 | 390.03 | 1,675.19 | 8,794.77 | 2,606.40 | 2,751.20 | 2,172.00 | 150.00 | 724.00 | 35.94 | 8,535.91 | 4,998.20 |
| 7 | 16.0% | 12,240.00 | 391.83 | 2,014.19 | 9,833.98 | 2,601.00 | 2,601.00 | 2,142.00 | 738.00 | 765.00 | 127.29 | 8,917.27 | 4,775.91 |
| 8 | 17.0% | 13,617.00 | 398.20 | 2,379.38 | 10,839.42 | 2,563.20 | 2,483.10 | 2,162.70 | 648.00 | 801.00 | 137.60 | 9,848.42 | 4,824.50 |
| 9 | 18.0% | 14,976.00 | 405.08 | 2,622.77 | 11,948.16 | 2,579.20 | 2,412.80 | 2,246.40 | 558.00 | 832.00 | 149.19 | 10,873.74 | 4,872.20 |
| 10 | 18.0% | 15,444.00 | 412.54 | 2,705.66 | 12,325.80 | 2,574.00 | 2,316.60 | 2,316.60 | 468.00 | 858.00 | 161.67 | 11,161.47 | 4,574.34 |

The negative period-1 owner cash flow is treated as an owner contribution at `r`; no shares are issued.

### Operating balance sheet

| P | Current op. assets | Current op. liabilities | Noncurrent op. assets | Total op. assets | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 39,330.00 | 20,700.00 | 63,089.00 | 102,419.00 | 8,610.16 | 73,108.84 | 0.00 |
| 2 | 32,560.00 | 17,760.00 | 62,793.00 | 95,353.00 | 8,107.10 | 69,485.90 | 0.00 |
| 3 | 30,472.00 | 17,580.00 | 62,324.20 | 92,796.20 | 7,817.31 | 67,398.89 | 0.00 |
| 4 | 31,600.00 | 18,960.00 | 62,197.80 | 93,797.80 | 7,771.17 | 67,066.63 | 0.00 |
| 5 | 33,222.00 | 20,340.00 | 62,197.80 | 95,419.80 | 7,800.68 | 67,279.12 | 0.00 |
| 6 | 34,752.00 | 21,720.00 | 62,342.60 | 97,094.60 | 7,836.62 | 67,537.98 | 0.00 |
| 7 | 36,720.00 | 22,950.00 | 62,648.60 | 99,368.60 | 7,963.91 | 68,454.69 | 0.00 |
| 8 | 38,448.00 | 24,030.00 | 63,129.20 | 101,577.20 | 8,101.51 | 69,445.69 | 0.00 |
| 9 | 39,936.00 | 24,960.00 | 63,794.80 | 103,730.80 | 8,250.70 | 70,520.10 | 0.00 |
| 10 | 41,184.00 | 25,740.00 | 64,652.80 | 105,836.80 | 8,412.37 | 71,684.43 | 0.00 |

### Terminal value and result

Period-11 revenue is $88,374.00, EBIT $15,907.32, NOPAT $13,044.00 and net income $12,699.10. With `R = 11.0%`, 27.27% of NOPAT is reinvested: net investment is $3,557.46, borrowing $433.74 and owner cash flow $9,575.38. Terminal value is $151,269.82.

PV of periods 1–10 is $37,747.64; PV of terminal value is $61,995.31; equity value including excess assets is $112,818.94, or **$67.92 per share**, unfloored and floored.

## O4 — Architecture erosion, probability 0.08

Period-1 revenue is $72,000 million, contradicting management’s guidance because the outcome assumes custom accelerators and Arm-based CPUs begin displacing rather than supplementing AMD. Data Center revenue declines through period 9, while Embedded provides only a partial offset.

### Segment revenue

| P | Ending | Data Center | Client & Gaming | Embedded | Total revenue |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-24 | 55,000 | 12,000 | 5,000 | 72,000 |
| 2 | 2028-11-24 | 52,000 | 11,200 | 5,200 | 68,400 |
| 3 | 2029-11-24 | 48,000 | 10,500 | 5,400 | 63,900 |
| 4 | 2030-11-24 | 45,000 | 10,000 | 5,600 | 60,600 |
| 5 | 2031-11-24 | 43,000 | 9,700 | 5,800 | 58,500 |
| 6 | 2032-11-24 | 42,000 | 9,500 | 6,000 | 57,500 |
| 7 | 2033-11-24 | 41,500 | 9,400 | 6,200 | 57,100 |
| 8 | 2034-11-24 | 41,200 | 9,400 | 6,400 | 57,000 |
| 9 | 2035-11-24 | 41,000 | 9,500 | 6,600 | 57,100 |
| 10 | 2036-11-24 | 41,000 | 9,600 | 6,800 | 57,400 |

Period-10 growth is 0.5%, close to `g = 1.0%`.

### Income and owner cash flow

| P | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | ΔNWC | Other reinvest. | Net borrow | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15.0% | 10,800.00 | 356.25 | 1,357.69 | 9,086.06 | 3,240.00 | 3,600.00 | 2,520.00 | 8,071.00 | 2,880.00 | 1,203.51 | 418.58 | 382.85 |
| 2 | 10.0% | 6,840.00 | 416.43 | 835.06 | 5,588.51 | 3,078.00 | 3,420.00 | 1,710.00 | (2,232.00) | 1,368.00 | (313.83) | 7,848.68 | 6,566.26 |
| 3 | 7.0% | 4,473.00 | 400.73 | 529.39 | 3,542.87 | 2,747.70 | 3,067.20 | 1,405.80 | (2,268.00) | 958.50 | (362.22) | 6,151.55 | 4,707.24 |
| 4 | 5.0% | 3,030.00 | 382.62 | 344.16 | 2,303.22 | 2,424.00 | 2,727.00 | 1,212.00 | (1,266.00) | 606.00 | (265.18) | 4,213.03 | 2,948.75 |
| 5 | 6.0% | 3,510.00 | 369.36 | 439.69 | 2,700.95 | 2,223.00 | 2,340.00 | 1,170.00 | (984.00) | 585.00 | (191.30) | 4,078.65 | 2,611.08 |
| 6 | 7.0% | 4,025.00 | 359.80 | 549.78 | 3,115.42 | 2,070.00 | 2,012.50 | 1,150.00 | (180.00) | 575.00 | (57.00) | 3,525.92 | 2,064.60 |
| 7 | 8.0% | 4,568.00 | 356.95 | 673.77 | 3,537.28 | 1,941.40 | 1,713.00 | 1,142.00 | (72.00) | 571.00 | (8.78) | 3,600.50 | 1,928.36 |
| 8 | 9.0% | 5,130.00 | 356.51 | 811.49 | 3,962.00 | 1,824.00 | 1,482.00 | 1,140.00 | (18.00) | 570.00 | 25.60 | 3,777.60 | 1,850.55 |
| 9 | 10.0% | 5,710.00 | 357.79 | 963.40 | 4,388.81 | 1,770.10 | 1,313.30 | 1,142.00 | 18.00 | 571.00 | 50.93 | 4,022.04 | 1,802.16 |
| 10 | 10.0% | 5,740.00 | 360.34 | 968.34 | 4,411.32 | 1,722.00 | 1,148.00 | 1,148.00 | 54.00 | 574.00 | 76.57 | 3,859.89 | 1,581.91 |

### Operating balance sheet

| P | Current op. assets | Current op. liabilities | Noncurrent op. assets | Total op. assets | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 38,880.00 | 21,600.00 | 62,129.00 | 101,009.00 | 8,328.51 | 71,080.49 | 0.00 |
| 2 | 35,568.00 | 20,520.00 | 61,787.00 | 97,355.00 | 8,014.68 | 68,820.32 | 0.00 |
| 3 | 31,950.00 | 19,170.00 | 61,084.10 | 93,034.10 | 7,652.46 | 66,211.64 | 0.00 |
| 4 | 29,694.00 | 18,180.00 | 60,175.10 | 89,869.10 | 7,387.27 | 64,301.83 | 0.00 |
| 5 | 28,080.00 | 17,550.00 | 59,590.10 | 87,670.10 | 7,195.97 | 62,924.13 | 0.00 |
| 6 | 27,600.00 | 17,250.00 | 59,302.60 | 86,902.60 | 7,138.97 | 62,513.63 | 0.00 |
| 7 | 27,408.00 | 17,130.00 | 59,302.60 | 86,710.60 | 7,130.19 | 62,450.41 | 0.00 |
| 8 | 27,360.00 | 17,100.00 | 59,530.60 | 86,890.60 | 7,155.80 | 62,634.80 | 0.00 |
| 9 | 27,408.00 | 17,130.00 | 59,930.30 | 87,338.30 | 7,206.73 | 63,001.57 | 0.00 |
| 10 | 27,552.00 | 17,220.00 | 60,504.30 | 88,056.30 | 7,283.29 | 63,553.01 | 0.00 |

### Terminal value and result

Period-11 revenue is $57,974.00, EBIT $5,797.40, NOPAT $4,753.87 and net income $4,455.25. With no surviving company-wide moat, `R = r = 9.33%`; 10.72% of NOPAT is reinvested. Net investment is $509.52, borrowing $62.12 and owner cash flow $4,007.85. Terminal value is $48,113.46.

PV of periods 1–10 is $26,443.75; PV of terminal value is $19,718.47; equity value including excess assets is $59,238.22, or **$35.66 per share**, unfloored and floored.

## O5 — Financial restructuring, probability 0.02

This outcome is valued as common-share recovery rather than as a going concern.

| Recovery item | Book/input | Recovery assumption | Recoverable amount |
|---|---:|---:|---:|
| Cash and quoted investments after Taalas | 14,776.00 | 100% | 14,776.00 |
| Receivables | 9,209.00 | 60% | 5,525.40 |
| Inventory | 11,463.00 | 35% | 4,012.05 |
| Prepaids | 3,023.00 | 20% | 604.60 |
| PPE | 3,929.00 | 30% | 1,178.70 |
| Residual assets and post-quarter acquisitions | 62,512.00 | 5% | 3,125.60 |
| **Recoverable assets** |  |  | **29,222.35** |
| Recognized debt and operating claims |  |  | **(26,174.00)** |
| Triggered guarantee/commitment claims [J] |  |  | **(10,000.00)** |
| Administration and restructuring [J] |  |  | **(2,000.00)** |
| **Unfloored common recovery** |  |  | **(8,951.65)** |

Unfloored recovery is **–$5.39 per share**; common equity is floored at **$0.00**. The principal limitation is that no market recovery value exists for AMD’s IP, cross-licence or acquired technology, and the amount of claims triggered in a restructuring is inherently outcome-dependent. A materially higher IP sale value or fewer guarantee calls could create recovery, but neither is supported by a current transaction.

# Material assumptions and evidence

All online evidence below was retrieved November 24, 2026.

| Assumption | Value and outcomes | Classification and evidence |
|---|---|---|
| Period-1 revenue | O1 $96.0bn; O2 $91.0bn; O3 $69.0bn; O4 $72.0bn | **[J]**. AMD reported nine-month 2026 revenue of $35.166bn, guided Q4 to $17bn ±3%, and forecast FY2027 growth above 80%. Q3’s annualized run rate was $53.508bn. O1 broadly follows guidance; O2 allows the final FY2027 month and customer allocations to account for the difference; O3 and O4 deliberately contradict guidance as required by their causes. [AMD Q3 results, GAAP results and Current Outlook](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results). |
| Segment drivers | Paths shown in each schedule | **[J] informed by S].** Data Center is driven by EPYC/Instinct volume, platform adoption and mix; Client & Gaming by processor units, ASP/mix and console cycles; Embedded by design-win conversion. Q3 Data Center revenue was $8.5bn, Client & Gaming $3.7bn and Embedded $1.1bn. [AMD Q3 results, Segment Summary](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results). |
| Revenue fade and terminal growth | `g`: O1 4.0%, O2 3.5%, O3 3.0%, O4 1.0% | **[J].** Period-10 growth is within one percentage point of `g` in every outcome. CBO’s February 2026 projection has nominal GDP rising from $45.431tn in 2035 to $47.147tn in 2036, about 3.8%, and gives a 2.7%–5.1% two-thirds range for average nominal growth by 2036. O1–O3 sit within that macro range; O4 is below it because AMD loses relevance. [CBO, “The Budget and Economic Outlook: 2026 to 2036,” Figure 2-8 and Appendix D](https://www.cbo.gov/publication/62105). |
| Operating margins | P10: 36%, 27%, 18%, 10% for O1–O4 | **[J].** Margins include SBC and acquired-intangible amortization. AMD’s TTM Data Center margin was 31.6% and normalized consolidated TTM margin approximately 16.9% **[D]**. NVIDIA’s FY2026 GAAP operating margin was 60.4% **[D]**, providing an upper platform benchmark; Intel Products generated approximately a 25.8% 2025 segment margin **[D]** despite company-wide foundry losses. [NVIDIA FY2026 Form 10-K, consolidated income statement, pp. 51–55](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [Intel FY2025 Form 10-K, segment results](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm). |
| SBC | O1 3.5%→2.5% of revenue; O2 3.8%→3.0%; O3/O4 4.5%→3.0% | **[J].** SBC was $1.999bn TTM, 4.4% of revenue **[D]**. It is included in EBIT and never added back. [AMD Q3 2026 Form 10-Q, Note 14 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Customer warrants | Grant-date reductions included in forecast net revenue; remeasurement excluded from normalized net income; no additional shares | **[S/J].** AMD states reported and guided revenue is already net of grant-date warrant reductions. Q3 included a $1.179bn noncash remeasurement loss and $4.5bn of unrecognized future contra-revenue; no warrants had vested. Holding shares constant is required by the stage, but omission of up to 320m future warrant shares is a material limitation. [AMD earnings call, warrant discussion, pp. 9–10](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf); [AMD Q3 Form 10-Q, Notes 2 and 14, pp. 9 and 22–23](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Diluted shares | 1,661m constant | **[S].** Q3 weighted-average diluted shares. The November 18 legal count was 1,656.318m and research’s economic count including Taalas shares was 1,658.257m, so 1,661m is conservative before customer warrants. [AMD Q3 Form 10-Q, income statement/EPS note](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm); [AMD November 23 S-3ASR, Selling Stockholders, pp. 13–18](https://www.sec.gov/Archives/edgar/data/2488/000119312526472370/d171551ds3asr.htm). |
| Tax | 13% initially, fading to 18% | **[J].** AMD’s reported interim rate is distorted by a $918m SBC tax benefit; the model assumes operating cash tax equals forecast tax expense, no loss benefit, and a terminal rate below the 21% federal statutory rate because of research credits and foreign-derived income benefits. [AMD Q3 Form 10-Q, Note 13, p. 21](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| D&A | O1 4.8%→2.8%; O2 4.8%→2.7%; O3 5.0%→2.7%; O4 5.0%→2.0% of revenue | **[J].** TTM D&A was $3.046bn, 6.7% of revenue **[D]**, including $2.186bn of acquisition-intangible amortization. The decline reflects amortization runoff and revenue growth. [AMD Q3 Form 10-Q, cash flows and intangible-assets note](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Capex | O1 5.0%→2.8%; O2 4.5%→2.7%; O3 4.0%→2.7%; O4 3.5%→2.0% | **[J].** TTM capex was $2.067bn, 4.55% of revenue **[D]**; construction in progress and network infrastructure were rising. AMD remains fabless, limiting mature fixed-capital intensity. [AMD Q3 Form 10-Q, balance sheet, Note 3 and cash flows](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Net working capital | P1/P10: O1 18%/12%; O2 19%/15%; O3 27%/18%; O4 24%/18% of revenue | **[J].** September operating current assets less current operating liabilities were $9.209bn, 20.27% of TTM revenue **[D]**. TTM working-capital investment was $4.164bn. O3’s initial 27% captures stranded inventory and receivables before release. [AMD Q3 Form 10-Q, balance sheet and cash flows, pp. 5–8](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Other reinvestment | P1: 5.5%, 5.0%, 5.0%, 4.0% of revenue in O1–O4; fades to 2.0%, 1.5%, 1.0%, 1.0% | **[J].** This includes acquisitions, bought technology and strategic long-term investments. AMD had up to $5.1bn of conditional equity-investment commitments through FY2028, spent $1bn on a public-company investment in October, and closed World Labs and Taalas. [AMD Q3 Form 10-Q, Notes 5 and 11, pp. 12–14 and 19–21](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm); [AMD S-3ASR, pp. 13–18](https://www.sec.gov/Archives/edgar/data/2488/000119312526472370/d171551ds3asr.htm). |
| Excess assets | $13.076bn | **[D/J].** September cash and short-term investments of $15.776bn plus $1.300bn of marketable long-term investments, less a judgmental $1.000bn Taalas closing cash payment and $3.000bn minimum operating cash. The October public investment merely reclassifies $1bn from cash to marketable investments. Private strategic stakes are treated as operating assets. Exact Taalas cash paid is unavailable; every $1bn error changes value by approximately $0.60 per share. |
| Opening operating capital | $69.538bn | **[D/J].** Latest operating invested capital of $58.438bn plus announced World Labs and Taalas consideration of $8.2bn and $2.9bn. Final purchase-price allocations were unavailable, so this affects balance-sheet presentation rather than owner cash flow. [AMD S-3ASR, acquisition descriptions, pp. 13–14](https://www.sec.gov/Archives/edgar/data/2488/000119312526472370/d171551ds3asr.htm). |
| Operating balance-sheet presentation | Current operating liabilities equal 30% of revenue; current operating assets equal those liabilities plus modeled NWC | **[J].** September current operating liabilities were approximately 31.9% of TTM revenue. The gross split is presentational and has no valuation effect; NWC and the roll-forward of noncurrent assets drive cash flow. |
| Debt share | `L = $7.125bn / $58.438bn = 12.19%` | **[D].** Invested capital is debt plus equity less cash, short-term investments and marketable long-term investments. Each period borrows `L × net investment`; negative investment repays debt. [AMD Q3 Form 10-Q, balance sheet and Note 9](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Interest | 5.0% of opening debt; existing debt refinanced | **[J].** Current notes’ principal-weighted coupon is 4.58% **[D]**, with stated coupons from 2.375% to 5.5%. Five percent allows modest refinancing cost without assuming equity-rate borrowing. [AMD Q3 Form 10-Q, Note 9, pp. 17–18](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Liability classification | Notes are financing; operating leases, guarantees, warrant liabilities, contingent acquisition consideration, tax, payables and accruals are operating | **[J] following contractual substance.** Operating-lease expenses are embedded in operating margins and the associated ROU assets support operations. Guarantees and uncommenced leases are contingent operating exposures until called. No material defined-benefit pension or finance-lease debt was separately disclosed. [AMD Q3 Form 10-Q, Notes 8–12](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Normalization | Exclude investment income, warrant remeasurement and discontinued operations; retain SBC and recurring amortization/reinvestment economics | **[D/J].** TTM investment gains were $896m and the warrant remeasurement was $1.179bn; neither supplies operating cash. The $360m export-control recovery was removed when calculating historical ROIC. [AMD Q3 Form 10-Q, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Historical ROIC | 11.75% | **[D].** Normalized TTM EBIT of $7.690bn × 87% = $6.690bn NOPAT, divided by average operating invested capital of $56.955bn. This accounting return is sensitive to acquisition accounting and expensed R&D. |
| Return on new capital `R` | O1 18%; O2 12%; O3 11%; O4 9.33% | **[J].** Damodaran’s January 2026 U.S. semiconductor dataset reports 20.53% normalized ten-year ROIC and 27.23% lease-and-R&D-adjusted after-tax ROIC, supporting 18% as a conservative platform outcome. O2 and O3 use returns near AMD’s historical 11.75% because only the x86/embedded barrier survives. O4 has no period-10 moat, so `R = r`. [Damodaran, “Return on Capital by Sector,” Semiconductor row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html). |
| O5 recoveries | 100% liquid assets, 60% receivables, 35% inventory, 20% prepaids, 30% PPE, 5% residual assets; $12bn incremental claims/admin | **[J].** Rapid obsolescence and outcome-defining partner defaults justify severe haircuts. AMD disclosed $48.8bn of purchase commitments, $6.2bn cloud commitments, $13.3bn of uncommenced partner leases and $8.5bn maximum guarantees, but these cannot be summed and no partner was in default. [AMD Q3 Form 10-Q, Note 11 and Material Cash Requirements, pp. 19–21 and 31–32](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Ratio-held sensitivity | Hold P3 margin/capex/D&A/NWC through P10 | **[J].** O1: 30.0%/4.5%/4.2%/16%; O2: 25.0%/3.8%/4.2%/17%; O3: 7.0%/2.5%/4.8%/22%; O4: 7.0%/2.2%/4.8%/20%. Revenue, tax and other-reinvestment paths remain unchanged. |

Terminal mechanics place `R`, reinvestment and AMD’s historical return beside `r`:

| ID | `r` | AMD historical ROIC | `g` | `R` | Period-11 NOPAT reinvested, `g/R` |
|---|---:|---:|---:|---:|---:|
| O1 | 9.33% | 11.75% | 4.00% | 18.00% | 22.22% |
| O2 | 9.33% | 11.75% | 3.50% | 12.00% | 29.17% |
| O3 | 9.33% | 11.75% | 3.00% | 11.00% | 27.27% |
| O4 | 9.33% | 11.75% | 1.00% | 9.33% | 10.72% |

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 36.0% | AMD TTM Data Center 31.6%; NVIDIA FY2026 GAAP 60.4% | Structural platform/strategic-position moat plus x86 ecosystem | 18.00% | Damodaran semiconductor normalized ROIC 20.53%; below NVIDIA’s much higher accounting return |
| O2 | 27.0% | AMD Data Center 31.6%; Intel Products 2025 approximately 25.8% | Structural x86 legal position and installed ecosystem; no durable GPU moat | 12.00% | AMD normalized historical ROIC 11.75%; semiconductor normalized benchmark 20.53% |
| O3 | 18.0% | AMD normalized TTM consolidated margin approximately 16.9% | Structural x86 ecosystem and selected embedded design-ins survive | 11.00% | Slightly below AMD normalized historical ROIC of 11.75% |
| O4 | 10.0% | AMD FY2025 GAAP consolidated margin approximately 10.7% | None company-wide | 9.33% | None; set equal to `r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $547.84 | $368.01 | $430.27 | $371.21 |
| O2 | $260.89 | $186.19 | $210.46 | $202.44 |
| O3 | $80.61 | $58.71 | $65.97 | $34.15 |
| O4 | $39.29 | $32.80 | $35.39 | $32.51 |
| O5 | $0.00 | $0.00 | $0.00 | N/A—recovery valuation |

The probability-weighted fair value is **$231.92 per share**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform standard | 0.25 | $441.06 |
| O2 | Merchant challenger | 0.50 | $217.23 |
| O3 | Capacity overreach | 0.15 | $67.92 |
| O4 | Architecture erosion | 0.08 | $35.66 |
| O5 | Financial restructuring | 0.02 | $0.00 |
|  | **Total / probability-weighted value** | **1.00** | **$231.92** |