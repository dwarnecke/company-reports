**Constants —** `r = 0.0492 + 0.0441 = 0.0933` (**9.3300%**): newest nominal 10-year Treasury par yield **4.92% on 2026-11-23** ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/23/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), retrieved 2026-11-24) plus **4.41% ERP on 2026-11-01**, trailing 12 months with adjusted payout ([Aswath Damodaran, Equity Risk Premiums, ERP update line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved 2026-11-24); valuation date **2026-11-24** (local shell, S); diluted shares **392.682064m** (S); excess assets **$1,543.0m** (D/J); `L = 2,955.2 / (2,955.2 + 5,502.0) = 0.3494300714` (D); units are **USD millions except per-share values and ratios**.

`S` means sourced, `D` derived, and `J` judgment. All forecast schedule cells are D from the listed S and J inputs. The auditable decimal calculation, including repeated-multiplication discount factors and a known-value check, is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/VRT/VRT-20261124T202027Z-4589/workings/03-model-dcf.ps1).

Periods end each November 24: P1 is 2027, through P10 in 2036. P1 is explicitly `37/365 × FY2026 + 328/365 × FY2027`, rather than a TTM extrapolation.

## O1 — Integrated standard

This outcome assumes backlog conversion, increasing power-and-cooling content and successful UIG integration. P1 revenue is above FY2026 guidance because FY2027 segment growth is 18%–28%, but that is materially below Q3 2026 organic growth of 55%. The 22.5% P1 operating margin is below the 25.2% Q3 adjusted margin because it retains SBC and acquisition-intangible amortization.

### Income schedule

| P | Americas | APAC | EMEA | Revenue | Operating margin | Operating income | SBC expense | Interest | Cash tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,431.7 | 3,315.5 | 2,215.6 | 17,962.8 | 22.5% | 4,041.6 | 80.8 | 162.5 | 853.4 | 3,025.7 |
| 2 | 15,227.1 | 3,918.0 | 2,594.2 | 21,739.2 | 23.5% | 5,108.7 | 96.6 | 175.0 | 1,085.4 | 3,848.3 |
| 3 | 18,019.5 | 4,515.9 | 2,987.9 | 25,523.3 | 24.0% | 6,125.6 | 112.0 | 199.7 | 1,303.7 | 4,622.2 |
| 4 | 20,605.1 | 5,069.9 | 3,354.4 | 29,029.5 | 24.3% | 7,054.2 | 125.8 | 226.0 | 1,502.2 | 5,326.0 |
| 5 | 22,927.4 | 5,586.2 | 3,696.0 | 32,209.5 | 24.5% | 7,891.3 | 137.8 | 242.5 | 1,682.7 | 5,966.1 |
| 6 | 25,033.1 | 6,043.5 | 3,998.5 | 35,075.1 | 24.5% | 8,593.4 | 148.1 | 259.8 | 1,833.4 | 6,500.2 |
| 7 | 26,832.4 | 6,472.2 | 4,282.2 | 37,586.9 | 24.3% | 9,133.6 | 156.6 | 278.1 | 1,948.2 | 6,907.3 |
| 8 | 28,467.9 | 6,866.7 | 4,543.2 | 39,877.9 | 24.0% | 9,570.7 | 163.9 | 289.6 | 2,041.8 | 7,239.2 |
| 9 | 29,918.7 | 7,216.7 | 4,774.8 | 41,910.2 | 23.8% | 9,974.6 | 170.0 | 300.7 | 2,128.3 | 7,545.7 |
| 10 | 31,279.6 | 7,544.9 | 4,991.9 | 43,816.5 | 23.5% | 10,296.9 | 175.3 | 311.9 | 2,196.7 | 7,788.3 |

### Owner cash flow and balance sheet

Negative working-capital investment means a cash source.

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV | Ending debt | Assets | Liabilities | Equity/check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 592.8 | 808.3 | 235.7 | 197.6 | 226.7 | 2,603.6 | 0.9147 | 2,381.4 | 3,181.9 | 18,655.6 | 14,552.4 | 4,103.3 / 0.0 |
| 2 | 695.7 | 913.0 | 255.2 | 814.1 | 449.6 | 3,011.2 | 0.8366 | 2,519.2 | 3,631.5 | 21,662.1 | 16,836.9 | 4,825.2 / 0.0 |
| 3 | 791.2 | 969.9 | 330.9 | 855.8 | 477.1 | 3,733.9 | 0.7652 | 2,857.2 | 4,108.6 | 24,558.3 | 18,960.3 | 5,598.0 / 0.0 |
| 4 | 870.9 | 1,016.0 | 395.5 | 319.3 | 300.5 | 4,766.5 | 0.6999 | 3,336.1 | 4,409.1 | 26,609.7 | 20,559.2 | 6,050.5 / 0.0 |
| 5 | 934.1 | 1,030.7 | 449.3 | 354.3 | 314.6 | 5,380.4 | 0.6402 | 3,444.5 | 4,723.7 | 28,359.0 | 21,819.8 | 6,539.2 / 0.0 |
| 6 | 982.1 | 1,052.3 | 494.0 | 385.8 | 332.0 | 5,882.2 | 0.5855 | 3,444.3 | 5,055.7 | 29,846.2 | 22,776.4 | 7,069.8 / 0.0 |
| 7 | 1,014.8 | 1,052.4 | 150.7 | 413.5 | 210.3 | 6,515.8 | 0.5356 | 3,489.8 | 5,265.9 | 31,055.7 | 23,670.9 | 7,384.7 / 0.0 |
| 8 | 1,036.8 | 1,036.8 | 137.5 | 438.7 | 201.3 | 6,864.4 | 0.4899 | 3,362.7 | 5,467.2 | 32,063.4 | 24,373.8 | 7,689.6 / 0.0 |
| 9 | 1,047.8 | 1,047.8 | 121.9 | 461.0 | 203.7 | 7,166.4 | 0.4481 | 3,211.1 | 5,670.9 | 32,896.0 | 24,889.1 | 8,006.9 / 0.0 |
| 10 | 1,095.4 | 1,095.4 | 114.4 | 482.0 | 208.4 | 7,400.3 | 0.4098 | 3,032.9 | 5,879.3 | 33,626.7 | 25,290.0 | 8,336.7 / 0.0 |

P11 revenue is **$45,569.1**, NOPAT **$8,352.8**, net income **$8,100.6**, and net investment **$2,128.1**. With `R=15.70%`, 25.48% of NOPAT is reinvested; owner cash flow is **$6,716.1**. The terminal value is **$126,005.9**, worth **$51,641.3** at the valuation date.

PV of P1–P10 cash flow is **$31,079.1**. Adding terminal PV and $1,543.0 of excess assets gives **$84,263.4 equity value**, or **$214.58 per share**, both floored and unfloored.

## O2 — Competitive diffusion

Demand continues, but interface standardization and multi-sourcing cause growth and margins to converge toward broader electrical-equipment economics. P1 remains above FY2026 because FY2027 segment growth is 14%–20%, but it is substantially below the current order and sales run rate.

### Income schedule

| P | Americas | APAC | EMEA | Revenue | Operating margin | Operating income | SBC expense | Interest | Cash tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11,717.6 | 3,214.5 | 2,147.0 | 17,079.1 | 21.5% | 3,672.0 | 76.9 | 162.5 | 772.1 | 2,737.4 |
| 2 | 13,525.6 | 3,640.9 | 2,408.5 | 19,575.1 | 21.0% | 4,110.8 | 87.0 | 175.1 | 865.8 | 3,069.8 |
| 3 | 15,061.8 | 4,014.9 | 2,631.9 | 21,708.6 | 20.5% | 4,450.3 | 95.3 | 197.7 | 935.6 | 3,317.0 |
| 4 | 16,308.4 | 4,343.5 | 2,821.1 | 23,473.1 | 20.0% | 4,694.6 | 101.7 | 222.4 | 983.9 | 3,488.4 |
| 5 | 17,317.8 | 4,612.4 | 2,993.1 | 24,923.2 | 19.5% | 4,860.0 | 106.6 | 242.5 | 1,015.8 | 3,601.6 |
| 6 | 18,200.3 | 4,847.4 | 3,145.6 | 26,193.3 | 19.0% | 4,976.7 | 110.6 | 258.4 | 1,038.0 | 3,680.3 |
| 7 | 19,028.2 | 5,067.9 | 3,288.7 | 27,384.7 | 18.8% | 5,148.3 | 114.1 | 266.9 | 1,073.9 | 3,807.5 |
| 8 | 19,832.9 | 5,282.2 | 3,427.7 | 28,542.9 | 18.5% | 5,280.4 | 117.3 | 275.0 | 1,101.2 | 3,904.2 |
| 9 | 20,630.1 | 5,494.6 | 3,565.5 | 29,690.2 | 18.3% | 5,433.3 | 120.4 | 283.4 | 1,133.0 | 4,016.9 |
| 10 | 21,455.3 | 5,714.4 | 3,708.1 | 30,877.8 | 18.0% | 5,558.0 | 123.5 | 292.0 | 1,158.5 | 4,107.5 |

### Owner cash flow and balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV | Ending debt | Assets | Liabilities | Equity/check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 563.6 | 717.3 | 226.9 | 273.3 | 228.5 | 2,312.0 | 0.9147 | 2,114.7 | 3,183.7 | 18,128.3 | 13,994.8 | 4,133.5 / 0.0 |
| 2 | 626.4 | 783.0 | 416.5 | 600.7 | 410.1 | 2,306.2 | 0.8366 | 1,929.4 | 3,593.8 | 20,153.3 | 15,332.3 | 4,821.0 / 0.0 |
| 3 | 673.0 | 824.9 | 498.2 | 634.8 | 449.0 | 2,481.1 | 0.7652 | 1,898.5 | 4,042.8 | 21,929.0 | 16,337.1 | 5,591.9 / 0.0 |
| 4 | 704.2 | 821.6 | 557.7 | 375.6 | 367.1 | 2,804.9 | 0.6999 | 1,963.2 | 4,410.0 | 23,142.6 | 16,921.1 | 6,221.5 / 0.0 |
| 5 | 722.8 | 797.5 | 350.7 | 398.8 | 288.0 | 3,065.4 | 0.6402 | 1,962.4 | 4,698.0 | 24,114.1 | 17,400.5 | 6,713.6 / 0.0 |
| 6 | 733.4 | 785.8 | 101.6 | 288.1 | 154.5 | 3,392.7 | 0.5855 | 1,986.6 | 4,852.5 | 24,815.6 | 17,853.1 | 6,962.5 / 0.0 |
| 7 | 739.4 | 766.8 | 95.3 | 301.2 | 148.1 | 3,531.7 | 0.5356 | 1,891.5 | 5,000.6 | 25,429.4 | 18,227.4 | 7,201.9 / 0.0 |
| 8 | 742.1 | 770.7 | 92.7 | 314.0 | 152.1 | 3,621.1 | 0.4899 | 1,773.9 | 5,152.7 | 26,008.0 | 18,558.3 | 7,449.7 / 0.0 |
| 9 | 742.3 | 771.9 | 91.8 | 326.6 | 156.6 | 3,725.4 | 0.4481 | 1,669.3 | 5,309.2 | 26,564.1 | 18,857.9 | 7,706.2 / 0.0 |
| 10 | 771.9 | 771.9 | 95.0 | 339.7 | 151.9 | 3,824.7 | 0.4098 | 1,567.5 | 5,461.1 | 27,092.7 | 19,140.0 | 7,952.8 / 0.0 |

P11 revenue is **$32,112.9**, NOPAT **$4,508.7**, net income **$4,274.4**, and net investment **$1,933.0**. With no durable period-10 moat, `R=r=9.33%`; 42.87% of NOPAT is reinvested. P11 owner cash flow is **$3,016.8**.

PV of P1–P10 is **$18,756.9**; terminal value is **$56,601.1**, with PV **$23,197.0**. Equity value is **$43,496.9**, or **$110.77 per share**, floored and unfloored.

## O3 — Order digestion

The current order cadence breaks: FY2027 segment revenue declines 4%–8%, advances unwind and factory absorption deteriorates. The underlying customer, service and know-how moats survive, permitting recovery after FY2028.

### Income schedule

| P | Americas | APAC | EMEA | Revenue | Operating margin | Operating income | SBC expense | Interest | Cash tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,218.5 | 2,684.1 | 1,838.6 | 13,741.1 | 18.0% | 2,473.4 | 61.8 | 162.5 | 508.4 | 1,802.5 |
| 2 | 8,973.7 | 2,669.9 | 1,830.8 | 13,474.4 | 15.0% | 2,021.2 | 59.9 | 185.0 | 404.0 | 1,432.2 |
| 3 | 9,759.9 | 2,885.8 | 1,962.4 | 14,608.1 | 17.0% | 2,483.4 | 64.1 | 193.3 | 503.8 | 1,786.3 |
| 4 | 10,647.4 | 3,119.4 | 2,101.7 | 15,868.4 | 19.0% | 3,015.0 | 68.8 | 189.4 | 621.6 | 2,204.0 |
| 5 | 11,509.1 | 3,340.7 | 2,229.8 | 17,079.6 | 20.0% | 3,415.9 | 73.1 | 186.0 | 710.6 | 2,519.3 |
| 6 | 12,325.7 | 3,544.3 | 2,363.6 | 18,233.5 | 20.5% | 3,737.9 | 77.0 | 186.2 | 781.4 | 2,770.3 |
| 7 | 13,077.0 | 3,724.9 | 2,484.0 | 19,285.9 | 20.5% | 3,953.6 | 80.4 | 189.6 | 828.1 | 2,936.0 |
| 8 | 13,743.4 | 3,911.2 | 2,608.2 | 20,262.7 | 20.3% | 4,113.3 | 83.3 | 192.8 | 862.5 | 3,058.0 |
| 9 | 14,368.5 | 4,089.1 | 2,726.8 | 21,184.4 | 20.2% | 4,279.2 | 85.9 | 196.1 | 898.3 | 3,184.9 |
| 10 | 14,950.2 | 4,254.6 | 2,837.2 | 22,042.1 | 20.0% | 4,408.4 | 88.2 | 199.4 | 926.0 | 3,283.1 |

### Owner cash flow and balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV | Ending debt | Assets | Liabilities | Equity/check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 480.9 | 480.9 | 1,155.4 | 13.7 | 408.5 | 1,041.9 | 0.9147 | 953.0 | 3,363.7 | 16,357.5 | 11,787.0 | 4,570.5 / 0.0 |
| 2 | 485.1 | 269.5 | 517.6 | 128.5 | 150.4 | 1,152.1 | 0.8366 | 963.9 | 3,514.2 | 15,839.2 | 10,980.5 | 4,858.7 / 0.0 |
| 3 | 511.3 | 336.0 | (156.1) | 129.6 | (70.5) | 1,917.6 | 0.7652 | 1,467.3 | 3,443.7 | 16,247.3 | 11,554.4 | 4,692.9 / 0.0 |
| 4 | 523.7 | 444.3 | (191.3) | 95.2 | (61.3) | 2,318.1 | 0.6999 | 1,622.5 | 3,382.3 | 16,750.7 | 12,210.4 | 4,540.3 / 0.0 |
| 5 | 529.5 | 512.4 | (73.9) | 102.5 | 4.0 | 2,511.8 | 0.6402 | 1,608.0 | 3,386.4 | 17,247.3 | 12,736.5 | 4,510.8 / 0.0 |
| 6 | 528.8 | 510.5 | 80.8 | 109.4 | 60.1 | 2,658.4 | 0.5855 | 1,556.6 | 3,446.4 | 17,671.3 | 13,083.9 | 4,587.5 / 0.0 |
| 7 | 540.0 | 520.7 | 73.7 | 115.7 | 59.4 | 2,825.3 | 0.5356 | 1,513.2 | 3,505.9 | 18,001.3 | 13,335.2 | 4,666.0 / 0.0 |
| 8 | 547.1 | 526.8 | 68.4 | 121.6 | 59.3 | 2,947.6 | 0.4899 | 1,444.0 | 3,565.2 | 18,256.3 | 13,509.7 | 4,746.6 / 0.0 |
| 9 | 550.8 | 529.6 | 64.5 | 127.1 | 59.6 | 3,074.0 | 0.4481 | 1,377.4 | 3,624.7 | 18,450.8 | 13,621.4 | 4,829.4 / 0.0 |
| 10 | 551.1 | 551.1 | 60.0 | 132.3 | 67.2 | 3,158.0 | 0.4098 | 1,294.2 | 3,691.9 | 18,605.3 | 13,677.0 | 4,928.3 / 0.0 |

P11 revenue is **$22,923.8**, NOPAT **$3,576.1**, net income **$3,417.7**, net investment **$911.1**, and owner cash flow **$2,825.0**. The surviving moat supports `R=15.70%` and 25.48% terminal reinvestment.

PV of P1–P10 is **$13,800.0**; terminal value is **$53,001.6**, with PV **$21,721.8**. Equity value is **$37,064.8**, or **$94.39 per share**, floored and unfloored.

## O4 — Execution breach

Quality, delivery and integration failures cause FY2027 segment declines of 8%–12%, an operating-margin trough of 8%, and a large initial working-capital outflow. The reliability-based moat fails, although the business remains a going concern and eventually settles below current peer margins.

### Income schedule

| P | Americas | APAC | EMEA | Revenue | Operating margin | Operating income | SBC expense | Interest | Cash tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8,861.4 | 2,608.3 | 1,770.0 | 13,239.8 | 15.0% | 1,986.0 | 59.6 | 162.5 | 401.2 | 1,422.3 |
| 2 | 8,112.2 | 2,469.4 | 1,675.7 | 12,257.3 | 10.0% | 1,225.7 | 54.5 | 188.0 | 228.3 | 809.4 |
| 3 | 7,896.8 | 2,456.3 | 1,666.8 | 12,019.9 | 8.0% | 961.6 | 52.8 | 193.2 | 169.0 | 599.3 |
| 4 | 8,093.0 | 2,522.5 | 1,711.7 | 12,327.2 | 10.0% | 1,232.7 | 53.4 | 189.8 | 229.5 | 813.5 |
| 5 | 8,481.7 | 2,643.6 | 1,794.0 | 12,919.2 | 12.0% | 1,550.3 | 55.3 | 181.7 | 301.1 | 1,067.5 |
| 6 | 8,905.7 | 2,775.8 | 1,883.7 | 13,565.2 | 13.5% | 1,831.3 | 57.3 | 175.6 | 364.3 | 1,291.4 |
| 7 | 9,310.8 | 2,902.1 | 1,969.3 | 14,182.2 | 14.5% | 2,056.4 | 59.1 | 170.3 | 414.9 | 1,471.2 |
| 8 | 9,687.8 | 3,019.6 | 2,049.1 | 14,756.4 | 15.0% | 2,213.5 | 60.7 | 168.0 | 450.0 | 1,595.5 |
| 9 | 10,075.3 | 3,140.4 | 2,131.0 | 15,346.7 | 15.5% | 2,378.7 | 62.2 | 165.8 | 486.8 | 1,726.1 |
| 10 | 10,478.3 | 3,266.0 | 2,216.3 | 15,960.5 | 16.0% | 2,553.7 | 63.8 | 166.7 | 525.1 | 1,861.8 |

### Owner cash flow and balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV | Ending debt | Assets | Liabilities | Equity/check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 463.4 | 397.2 | 1,380.1 | 13.2 | 463.7 | 558.9 | 0.9147 | 511.2 | 3,418.9 | 16,355.9 | 11,667.3 | 4,688.6 / 0.0 |
| 2 | 441.3 | 183.9 | 514.6 | 12.3 | 94.2 | 634.1 | 0.8366 | 530.5 | 3,513.1 | 15,185.2 | 10,291.4 | 4,893.8 / 0.0 |
| 3 | 420.7 | 144.2 | 84.6 | 12.0 | (62.8) | 716.3 | 0.7652 | 548.1 | 3,450.3 | 14,520.8 | 9,736.7 | 4,784.1 / 0.0 |
| 4 | 419.1 | 184.9 | (197.4) | 12.3 | (146.5) | 1,086.3 | 0.6999 | 760.3 | 3,303.7 | 14,252.8 | 9,750.9 | 4,501.9 / 0.0 |
| 5 | 413.4 | 258.4 | (175.5) | 12.9 | (111.0) | 1,274.1 | 0.6402 | 815.7 | 3,192.8 | 14,226.8 | 9,949.5 | 4,277.3 / 0.0 |
| 6 | 407.0 | 312.0 | (193.8) | 13.6 | (96.2) | 1,470.5 | 0.5855 | 861.0 | 3,096.6 | 14,269.8 | 10,191.2 | 4,078.5 / 0.0 |
| 7 | 397.1 | 340.4 | (80.1) | 14.2 | (42.9) | 1,551.0 | 0.5356 | 830.7 | 3,053.7 | 14,309.1 | 10,329.2 | 3,979.9 / 0.0 |
| 8 | 398.4 | 368.9 | (95.9) | 14.8 | (38.7) | 1,667.5 | 0.4899 | 816.9 | 3,015.1 | 14,328.0 | 10,437.6 | 3,890.4 / 0.0 |
| 9 | 399.0 | 383.7 | 47.2 | 15.3 | 16.5 | 1,695.3 | 0.4481 | 759.6 | 3,031.6 | 14,347.2 | 10,444.0 | 3,903.1 / 0.0 |
| 10 | 399.0 | 399.0 | 49.1 | 16.0 | 22.7 | 1,819.5 | 0.4098 | 745.7 | 3,054.3 | 14,370.8 | 10,444.1 | 3,926.7 / 0.0 |

P11 revenue is **$16,599.0**, NOPAT **$2,071.6**, net income **$1,940.5**, net investment **$888.1**, and owner cash flow **$1,362.7**. With no surviving moat, `R=r=9.33%` and 42.87% of NOPAT is reinvested.

PV of P1–P10 is **$7,179.7**; terminal value is **$25,567.2**, with PV **$10,478.3**. Equity value is **$19,201.0**, or **$48.90 per share**, floored and unfloored.

## O5 — Financial distress

This is valued through a creditor waterfall rather than a going-concern DCF. Recovery percentages are J because no liquidation appraisal exists.

| Recovery asset | Reported/pro-forma amount | Recovery assumption | Recovery |
|---|---:|---:|---:|
| Cash and short-term investments after UIG upfront payment | 2,261.7 | 100% | 2,261.7 |
| Accounts receivable | 4,379.7 | 90% | 3,941.7 |
| Inventory | 3,288.4 | 50% | 1,644.2 |
| Other current assets | 743.5 | 20% | 148.7 |
| PP&E | 1,324.6 | 50% | 662.3 |
| Goodwill and intangibles, including UIG cost | 5,465.7 | 10% | 546.6 |
| **Total recovery** |  |  | **9,205.2** |

| Claim | Amount recognized |
|---|---:|
| Gross debt principal | 2,955.2 |
| Accounts payable | 3,244.7 |
| Deferred-revenue/customer claims at 80% | 3,296.4 |
| Accrued liabilities | 1,196.3 |
| Income taxes | 145.8 |
| Lease liabilities | 428.4 |
| Other long-term liabilities | 448.5 |
| Deferred-tax liabilities | 248.5 |
| **Total claims** | **11,963.8** |

Unfloored common equity is **negative $2,758.6m**, or **negative $7.03 per share**. Limited liability floors common recovery at **$0.00 per share**. No UIG earnout is included because this outcome necessarily misses the EBITDA conditions.

## Material assumptions and evidence

### Forecast paths

All percentages below are J; schedule amounts are D.

| ID | Driver | P1–P10 assumption |
|---|---|---|
| O1 | Americas growth, FY2027–FY2036 | 28%, 22%, 18%, 14%, 11%, 9%, 7%, 6%, 5%, 4.5% |
| O1 | APAC growth | 20%, 18%, 15%, 12%, 10%, 8%, 7%, 6%, 5%, 4.5% |
| O1 | EMEA growth | 18%, 17%, 15%, 12%, 10%, 8%, 7%, 6%, 5%, 4.5% |
| O1 | Operating margin | 22.5%, 23.5%, 24.0%, 24.3%, 24.5%, 24.5%, 24.3%, 24.0%, 23.8%, 23.5% |
| O2 | Americas growth | 20%, 15%, 11%, 8%, 6%, 5%, 4.5%, 4.2%, 4%, 4% |
| O2 | APAC growth | 16%, 13%, 10%, 8%, 6%, 5%, 4.5%, 4.2%, 4%, 4% |
| O2 | EMEA growth | 14%, 12%, 9%, 7%, 6%, 5%, 4.5%, 4.2%, 4%, 4% |
| O2 | Operating margin | 21.5%, 21.0%, 20.5%, 20.0%, 19.5%, 19.0%, 18.8%, 18.5%, 18.3%, 18.0% |
| O3 | Americas growth | (8%), (2%), 10%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4% |
| O3 | APAC growth | (5%), 0%, 9%, 8%, 7%, 6%, 5%, 5%, 4.5%, 4% |
| O3 | EMEA growth | (4%), 0%, 8%, 7%, 6%, 6%, 5%, 5%, 4.5%, 4% |
| O3 | Operating margin | 18.0%, 15.0%, 17.0%, 19.0%, 20.0%, 20.5%, 20.5%, 20.3%, 20.2%, 20.0% |
| O4 | Americas growth | (12%), (8%), (2%), 3%, 5%, 5%, 4.5%, 4%, 4%, 4% |
| O4 | APAC and EMEA growth | (8%), (5%), 0%, 3%, 5%, 5%, 4.5%, 4%, 4%, 4% |
| O4 | Operating margin | 15.0%, 10.0%, 8.0%, 10.0%, 12.0%, 13.5%, 14.5%, 15.0%, 15.5%, 16.0% |

The starting point is FY2026 midpoint revenue guidance of **$14,650m**, Q4 revenue of **$4,413m**, 38% organic FY growth and approximately 4% capex/revenue. Q3 revenue was $4,312.8m, organic growth 55%, and adjusted operating margin 25.2%. FY2026 midpoint GAAP operating income is $3,135.4m and adjusted operating income $3,515.0m. These are management forecasts, not model outputs. [Vertiv, “Reports Strong Third Quarter 2026,” highlights, guidance tables and pp. 5 and 14](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm), retrieved 2026-11-24.

FY2026 segment revenue of **Americas $9,932.5m, APAC $2,810.4m and EMEA $1,907.1m** is D: nine-month actual segment revenue plus Q4 guidance allocated using Q3 segment mix. Vertiv does not provide segment-level Q4 guidance, so the allocation is J. Nine-month segment sales were $6,874.0m, $2,012.9m and $1,349.7m. [Vertiv Q3 2026 Form 10-Q, Note 11, pp. 20–22](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24.

Current strength supports O1/O2 but does not distinguish them: Eaton reported Q3 Electrical Americas and Global organic growth of 22% and 27%, margins of 29.8% and 21.1%, and strong orders/backlog. [Eaton, “Reports Record Third Quarter 2026 Results,” Business Segment Results](https://www.eaton.com/us/en-us/company/news-insights/news-releases/2026/eaton-reports-record-third-quarter-2026-results.html), retrieved 2026-11-24. Schneider reported H1 adjusted EBITA margin of 19.3%. [Schneider Electric, 2026 Half-Year Presentation, pp. 36 and 44](https://download.se.com/files?p_Doc_Ref=presentation-hy-results-2026), retrieved 2026-11-24. nVent reported Q3 GAAP operating margin of 18.6% and adjusted margin of 22.1%. [nVent, Q3 2026 earnings release, pp. 1–2](https://www.sec.gov/Archives/edgar/data/1720635/000162828026068391/q32026nvtpressrelease.htm), retrieved 2026-11-24.

### Reinvestment and working capital

| Assumption | Value | Outcomes | Type and evidence |
|---|---|---|---|
| Capex/revenue | O1: 4.5% fading to 2.5%; O2: 4.2% to 2.5%; O3: 3.5%, 2.0%, then recovery to 2.5%; O4: 3.0%, trough 1.2%, then 2.5% | O1–O4 | J, anchored to FY2026 guidance of approximately 4% and TTM capex of 3.95% of sales. Vertiv Q3 release, “Adjusted Free Cash Flow and Liquidity”; Q3 10-Q cash-flow statement p. 5. |
| D&A/revenue | O1/O2: 3.3% fading to 2.5%; O3: 3.5%–3.6% before fading to 2.5%; O4: 3.5%–3.6% to 2.5% | O1–O4 | J, anchored to TTM D&A of $419.7m/3.20% of sales (D). |
| Operating NWC/revenue | O1: 1% to 6%; O2: 1% to 8%; O3: 8%, 12%, then 7%; O4: 10%, 15%, 16%, then 8% | O1–O4 | J. Opening reported operating NWC is negative $56.1m (D). The unusual starting point reflects $2,312.9m of deferred-revenue inflow offset by $1,814.9m inventory and $1,276.1m receivable outflows in 9M26. [Vertiv Q3 2026 10-Q, cash-flow statement p. 5](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24. |
| Recurring acquisitions | O1: 1.0% of revenue annually; O2: 1.5% through P5 then 1%; O3: zero through P3 then 0.5%; O4: zero | O1–O4 | J. TTM acquisition cash was $1,267.2m (D), but this elevated history is not extrapolated directly. |
| Capitalized software | 0.1% of revenue | O1–O4 | J, compared with only $7.0m TTM (D); the higher forecast allows for scale. |
| UIG earnout cash | O1: $575m in P2 and P3; O2: $287.5m in P2 and P3; O3: $115m in P2 and P3; O4: zero | O1–O4 | J. Contractual maximum is $1.15bn based on 12- and 24-month EBITDA targets. [Vertiv, UIG acquisition announcement, transaction terms](https://www.sec.gov/Archives/edgar/data/1674101/000119312526379306/d472406dex991.htm), retrieved 2026-11-24. |
| Depreciation share of D&A | 40%; remaining 60% amortization | O1–O4 | J, used solely to roll PP&E and acquired intangibles. TTM depreciation was about 32% of D&A, but recent capacity additions should raise its share. |
| ER&D | Expensed inside operating margin; never deducted again | O1–O4 | S/D. TTM ER&D was $538.3m. |
| SBC | 0.45% of revenue fading linearly to 0.40%; included in operating expense and never added back | O1–O4 | J, anchored to TTM SBC of $57.7m/0.44% of sales. Shares remain fixed as required. |

### Financing, tax and balance sheet

| Assumption | Value | Outcomes | Type and evidence |
|---|---|---|---|
| Gross debt | $2,955.2m | O1–O5 | D from $850m 2028 notes, $600m 2036 notes, three $500m tranches due 2046–2066 and $5.2m other notes. [Vertiv Q3 2026 10-Q, Note 6 pp. 14–16](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24. |
| Debt funding share `L` | 34.94300714% of net investment | O1–O4 | D from gross debt/(gross debt + book equity). Cash is not netted because it is handled separately as excess assets. |
| Interest rate | 5.50% on opening debt | O1–O4 | J, close to the 4.125%–5.95% coupons and allowing for refinancing of the 2028 notes. Existing debt is assumed refinanced. |
| Tax rate | 22% cash and normalized effective rate | O1–O4 | J. Federal statutory rate is 21%; FY2025 effective tax was 23.5% and 9M26 was 19.5% (D). All going-concern paths remain profitable, so no NOL is generated. The script nevertheless carries losses forward if an input is changed. |
| Cash/investment income | Excluded | O1–O4 | Required because excess cash is added separately. Forecast interest is gross expense on debt, avoiding double-counting investment income. |
| Operating leases | Operating | O1–O4 | ROU assets and current/long-term lease liabilities are rolled with operations; lease expense remains inside operating income. Reported ROU assets were $415.1m and lease liabilities $428.4m. |
| Pensions | Operating employee compensation | O1–O4 | Pension AOCI was only negative $10.9m; no material separately quantified financing obligation was disclosed. |
| AP, deferred revenue, accruals and tax payable | Operating | O1–O4 | These arise from production, customer advances, compensation, warranty and tax timing. |
| Contingent acquisition consideration | Financing/acquisition obligation | O1–O4 | $239.6m current plus $29.1m long-term at September 30 is excluded from operating WC and deducted from excess assets. [Vertiv Q3 2026 10-Q, Notes 3 and 9, pp. 9–10 and 16–17](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24. |
| Balance-sheet roll | AR, inventory, other current assets, AP, deferred revenue, accruals and tax payable scale with scenario ratios; PP&E rolls by capex less depreciation; goodwill/intangibles roll by other reinvestment less amortization; equity is the balancing residual | O1–O4 | J/D. Each annual check is zero. This is an operating forecast, not a forecast of GAAP purchase-accounting allocations. |

The detailed operating ratios fade from the September 2026 balance sheet toward industrial norms. Deferred revenue is the plug within operating NWC, but remains positive in every period. This deliberately reverses part of today’s customer-advance benefit rather than capitalizing it forever.

### Excess assets, shares and cash movements

Excess assets are:

`$3,512.9 cash + $198.8 investments – $1,450.0 UIG upfront cash – $450.0 minimum operating cash – $268.7 existing contingent consideration = $1,543.0m` (D/J).

The September balance sheet is sourced from [Vertiv Q3 2026 10-Q, balance sheet p. 4](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24. UIG’s $1.45bn upfront payment and maximum $1.15bn contingent payment are sourced from [Vertiv’s UIG announcement, transaction terms](https://www.sec.gov/Archives/edgar/data/1674101/000119312526379306/d472406dex991.htm), retrieved 2026-11-24.

The **$450m operating-cash floor is J**. Only the confirmed UIG payment is carried from September 30 to the valuation date. No estimate is made for unreported October 1–November 24 operating cash flow, King Environmental’s undisclosed but company-described immaterial consideration, or closing working-capital adjustments. That creates unavoidable excess-cash uncertainty.

The **392.682064m** share count is Q3 diluted weighted-average shares, including 7.686m dilutive awards. It is the best disclosed diluted proxy but is not a point-in-time treasury-stock calculation. [Vertiv Q3 2026 10-Q, Note 12 p. 23](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24.

### Terminal economics and past ROIC

Terminal growth is **4.00% (J)**, supported by the September 2026 FOMC longer-run medians of 2.0% real GDP growth and 2.0% PCE inflation. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), retrieved 2026-11-24.

For O1 and O3, `R=15.70%`, equal to Damodaran’s January 2026 normalized ten-year ROIC for 112 U.S. electrical-equipment companies. The corresponding terminal reinvestment share is `4% / 15.70% = 25.4777%` of P11 NOPAT. [Damodaran, Return on Capital by Sector, Electrical Equipment row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), retrieved 2026-11-24.

For O2 and O4, no broad moat survives period 10, so `R=r=9.33%`; terminal reinvestment is `4% / 9.33% = 42.8725%` of NOPAT.

VRT’s normalized past TTM ROIC is **38.30% (D/J)**:

- Normalized TTM EBIT: $2,754.8m.
- NOPAT at 22%: $2,148.7m.
- FY2025 invested capital: `debt $2,913.0 + equity $3,941.3 – cash/investments $1,827.9 = $5,026.4m`.
- Valuation-date capital, pro forma for UIG cash: `$2,955.2 + $5,502.0 – ($3,711.7 – $1,450.0) = $6,195.5m`.
- Average invested capital: $5,611.0m.

The result is distorted upward by customer advances and by matching only a small amount of UIG earnings against its capital. It is shown for context, not used as terminal `R`.

### Sensitivity definitions and limitations

- The discount-rate sensitivities change `r` by exactly 100 basis points. In non-moat outcomes, `R` changes with `r`; in O1/O3, the externally benchmarked 15.70% `R` remains fixed.
- “Without new borrowing” sets net borrowing to zero in both forecast and terminal value; existing debt remains and incurs interest.
- “Ratios held” freezes operating margin, capex/revenue, D&A/revenue and operating NWC/revenue at **P3** from P4 onward. P3 is the consistently defined pre-fade point; for O3/O4 this also tests failure to achieve the modeled recovery.
- Owners fund negative cash flow at `r` without new shares. None of the base going-concern schedules requires an owner contribution.
- Terminal PV represents approximately 61% of O1 equity value, 53% of O2, 59% of O3 and 55% of O4. The outcomes therefore remain sensitive to terminal margins, `R` and `g`.
- The distress recovery percentages are judgments, not appraisals. Liquidation costs, priority disputes and secured-claim details could make actual recovery lower.
- No stock price, analyst target, consensus estimate or reverse DCF was used.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 23.5% | Between Schneider H1 adjusted EBITA 19.3%, nVent Q3 adjusted 22.1%, Eaton Electrical Global 21.1% and Electrical Americas 29.8% | Structural customer qualification and service scale; scarce application know-how; integrated strategic position | 15.70% | Damodaran January 2026 Electrical Equipment normalized ten-year ROIC, 15.70% |
| O2 | 18.0% | Near nVent Q3 GAAP 18.6% and below Schneider adjusted 19.3% | None broad enough to carry period-10 equipment economics | 9.33% | None; set equal to `r` |
| O3 | 20.0% | Between Schneider adjusted 19.3% and nVent adjusted 22.1% | Existing customer, service and know-how moats survive the timing cycle | 15.70% | Damodaran January 2026 Electrical Equipment normalized ten-year ROIC, 15.70% |
| O4 | 16.0% | Below Schneider and nVent after loss of reliability advantage | None | 9.33% | None; set equal to `r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $264.83 | $180.18 | $198.40 | $217.18 |
| O2 | $129.82 | $96.71 | $96.09 | $122.97 |
| O3 | $115.62 | $79.83 | $87.66 | $82.06 |
| O4 | $57.41 | $42.62 | $42.58 | $28.62 |

## Outcome table

The probability-weighted fair value is **$148.35 per share**.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated standard | 0.45 | $214.58 |
| O2 | Competitive diffusion | 0.30 | $110.77 |
| O3 | Order digestion | 0.15 | $94.39 |
| O4 | Execution breach | 0.09 | $48.90 |
| O5 | Financial distress | 0.01 | $0.00 |