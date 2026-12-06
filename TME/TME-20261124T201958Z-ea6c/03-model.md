# TME valuation model

**Constants —** `r = 0.0492 + 0.0441 = 0.0933` (9.3300%): 4.9200% nominal 10-year par yield dated 2026-11-23 from the [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/23/2026 row, “10 Yr” column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), plus 4.4100% implied U.S. ERP dated 2026-11-01 from [Damodaran Online, “Equity Risk Premiums,” trailing 12-month adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), both retrieved 2026-11-24; valuation date 2026-11-24; diluted shares held at **1,579.933851m ADS**; excess assets **RMB70,212.5m**; `L = 21.8744%`; units are RMB millions except per-ADS values, which are USD translated at **RMB6.6770/USD** from the [Federal Reserve H.10, Chinese-yuan series, 2026-11-20 row](https://www.federalreserve.gov/datadownload/Preview.aspx?preview=H10/H10/RXI_N.B.CH&rel=H10), retrieved 2026-11-24.

The calculation is reproducible in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1). It uses `[decimal]` throughout, builds discount factors by repeated multiplication, and first verifies that RMB100 discounted one year at 10% equals RMB90.909091.

Periods end on November 24 from 2027 through 2036. Negative working-capital investment is a cash source; negative borrowing is debt repayment. All schedule figures below are derived.

## ID1 — Ecosystem Compounds

### Income schedule

| P | Music revenue | Social revenue | Total revenue | EBIT margin | Core EBIT | Interest | Tax | NCI | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 32,636.9 | 4,796.5 | 37,433.4 | 27.0% | 10,107.0 | 659.4 | 1,606.1 | 219.6 | 7,621.9 |
| 2 | 35,900.6 | 4,508.7 | 40,409.3 | 27.5% | 11,112.6 | 656.7 | 1,777.5 | 243.0 | 8,435.3 |
| 3 | 39,131.7 | 4,328.3 | 43,460.0 | 28.0% | 12,168.8 | 653.5 | 1,957.6 | 267.6 | 9,290.1 |
| 4 | 42,262.2 | 4,241.8 | 46,504.0 | 28.5% | 13,253.6 | 651.2 | 2,142.4 | 292.9 | 10,167.1 |
| 5 | 45,220.6 | 4,241.8 | 49,462.3 | 29.0% | 14,344.1 | 648.9 | 2,328.2 | 318.3 | 11,048.8 |
| 6 | 47,933.8 | 4,284.2 | 52,218.0 | 29.5% | 15,404.3 | 648.0 | 2,508.6 | 342.9 | 11,904.8 |
| 7 | 50,330.5 | 4,369.9 | 54,700.4 | 30.0% | 16,410.1 | 647.4 | 2,679.7 | 366.3 | 12,716.7 |
| 8 | 52,595.4 | 4,479.1 | 57,074.5 | 30.5% | 17,407.7 | 647.0 | 2,849.3 | 389.5 | 13,521.9 |
| 9 | 54,699.2 | 4,591.1 | 59,290.3 | 31.0% | 18,380.0 | 644.7 | 3,015.0 | 412.2 | 14,308.1 |
| 10 | 56,613.6 | 4,705.9 | 61,319.5 | 31.0% | 19,009.0 | 643.0 | 3,122.2 | 426.8 | 14,817.0 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,871.7 | 1,497.3 | (592.2) | 561.5 | (88.6) | 7,938.4 | 0.9147 | 7,260.9 |
| 2 | 1,980.1 | 1,616.4 | (737.2) | 606.1 | (108.2) | 8,821.9 | 0.8366 | 7,380.4 |
| 3 | 2,086.1 | 1,738.4 | (640.6) | 651.9 | (73.6) | 9,552.9 | 0.7652 | 7,310.0 |
| 4 | 2,185.7 | 1,813.7 | (639.2) | 651.1 | (78.8) | 10,448.5 | 0.6999 | 7,313.0 |
| 5 | 2,275.3 | 1,879.6 | (373.9) | 643.0 | (27.7) | 11,147.7 | 0.6402 | 7,136.5 |
| 6 | 2,349.8 | 1,932.1 | (303.8) | 626.6 | (20.8) | 11,979.0 | 0.5855 | 7,014.3 |
| 7 | 2,406.8 | 1,969.2 | (223.0) | 601.7 | (12.9) | 12,762.7 | 0.5356 | 6,835.5 |
| 8 | 2,454.2 | 1,997.6 | (463.0) | 570.7 | (76.3) | 13,794.4 | 0.4899 | 6,757.5 |
| 9 | 2,490.2 | 2,075.2 | (432.1) | 592.9 | (55.6) | 14,506.7 | 0.4481 | 6,500.0 |
| 10 | 2,514.1 | 2,146.2 | (702.3) | 613.2 | (100.0) | 15,174.0 | 0.4098 | 6,218.8 |

### Operating balance sheet

“Owner capital” is the balancing operating-capital account, not a forecast of IFRS book equity.

| P | WC assets | Net fixed/intangible | Goodwill/other | Operating assets | Operating liabilities | Debt | Owner capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,968.0 | 9,352.7 | 30,334.5 | 50,655.2 | 21,743.1 | 21,678.4 | 7,233.6 |
| 2 | 11,718.7 | 8,989.0 | 30,940.6 | 51,648.3 | 23,471.7 | 21,570.2 | 6,606.5 |
| 3 | 12,386.1 | 8,641.3 | 31,592.5 | 52,619.9 | 25,026.4 | 21,496.6 | 6,097.0 |
| 4 | 13,021.1 | 8,269.3 | 32,243.6 | 53,534.0 | 26,546.7 | 21,417.8 | 5,569.5 |
| 5 | 13,602.1 | 7,873.6 | 32,886.6 | 54,362.3 | 27,740.9 | 21,390.1 | 5,231.4 |
| 6 | 14,098.9 | 7,455.8 | 33,513.2 | 55,067.9 | 28,764.2 | 21,369.3 | 4,934.4 |
| 7 | 14,495.6 | 7,018.2 | 34,114.9 | 55,628.7 | 29,584.6 | 21,356.4 | 4,687.7 |
| 8 | 14,839.4 | 6,561.6 | 34,685.7 | 56,086.7 | 30,583.3 | 21,280.1 | 4,223.3 |
| 9 | 15,119.0 | 6,146.6 | 35,278.6 | 56,544.2 | 31,474.2 | 21,224.5 | 3,845.5 |
| 10 | 15,329.9 | 5,778.7 | 35,891.8 | 57,000.3 | 32,551.4 | 21,124.6 | 3,324.4 |

Period 11 common NOPAT is RMB15,719.1m. At `R=12.00%`, 20.83% of NOPAT is reinvested: RMB3,274.8m. Period-11 owner cash flow is RMB12,644.4m and terminal value is RMB185,129.7m. Explicit-period PV is RMB69,727.1m, terminal PV RMB75,872.2m, and excess assets RMB70,212.5m. Unfloored and floored equity value are both **RMB215,811.8m**, or **RMB136.60 / USD20.46 per ADS**.

## ID2 — Durable Utility

### Income schedule

| P | Music revenue | Social revenue | Total revenue | EBIT margin | Core EBIT | Interest | Tax | NCI | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 31,569.3 | 4,610.7 | 36,180.0 | 25.8% | 9,334.4 | 659.4 | 1,474.8 | 201.6 | 6,998.7 |
| 2 | 33,463.5 | 4,149.6 | 37,613.1 | 26.0% | 9,779.4 | 655.4 | 1,551.1 | 212.0 | 7,360.9 |
| 3 | 35,304.0 | 3,817.7 | 39,121.6 | 26.2% | 10,249.9 | 652.3 | 1,631.6 | 223.0 | 7,742.9 |
| 4 | 37,069.2 | 3,588.6 | 40,657.8 | 26.3% | 10,693.0 | 649.1 | 1,707.5 | 233.4 | 8,103.0 |
| 5 | 38,737.3 | 3,445.1 | 42,182.3 | 26.3% | 11,094.0 | 647.3 | 1,775.9 | 242.8 | 8,427.9 |
| 6 | 40,286.8 | 3,376.2 | 43,662.9 | 26.2% | 11,439.7 | 645.7 | 1,835.0 | 250.9 | 8,708.2 |
| 7 | 41,696.8 | 3,376.2 | 45,073.0 | 26.0% | 11,719.0 | 644.4 | 1,882.7 | 257.4 | 8,934.5 |
| 8 | 43,031.1 | 3,409.9 | 46,441.0 | 25.8% | 11,981.8 | 642.4 | 1,927.7 | 263.5 | 9,148.1 |
| 9 | 44,236.0 | 3,478.1 | 47,714.1 | 25.5% | 12,167.1 | 640.1 | 1,959.6 | 267.9 | 9,299.5 |
| 10 | 45,341.9 | 3,565.1 | 48,906.9 | 25.5% | 12,471.3 | 638.3 | 2,011.6 | 275.0 | 9,546.4 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,809.0 | 1,266.3 | (332.8) | 271.4 | (132.1) | 7,470.6 | 0.9147 | 6,833.1 |
| 2 | 1,843.0 | 1,316.5 | (221.4) | 282.1 | (101.9) | 7,724.9 | 0.8366 | 6,462.7 |
| 3 | 1,838.7 | 1,369.3 | (309.2) | 293.4 | (106.2) | 8,122.0 | 0.7652 | 6,215.1 |
| 4 | 1,829.6 | 1,382.4 | (111.6) | 284.6 | (60.0) | 8,317.3 | 0.6999 | 5,821.3 |
| 5 | 1,813.8 | 1,392.0 | (94.0) | 274.2 | (52.9) | 8,616.7 | 0.6402 | 5,516.3 |
| 6 | 1,790.2 | 1,397.2 | (70.4) | 262.0 | (44.1) | 8,865.5 | 0.5855 | 5,191.2 |
| 7 | 1,802.9 | 1,397.3 | (132.7) | 247.9 | (63.5) | 9,161.5 | 0.5356 | 4,906.7 |
| 8 | 1,811.2 | 1,393.2 | (162.9) | 232.2 | (76.3) | 9,420.6 | 0.4899 | 4,614.9 |
| 9 | 1,813.1 | 1,431.4 | (140.1) | 238.6 | (62.0) | 9,520.8 | 0.4481 | 4,266.0 |
| 10 | 1,858.5 | 1,467.2 | (71.6) | 244.5 | (47.8) | 9,716.9 | 0.4098 | 3,982.3 |

### Operating balance sheet

| P | WC assets | Net fixed/intangible | Goodwill/other | Operating assets | Operating liabilities | Debt | Owner capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,600.7 | 9,184.3 | 30,044.4 | 49,829.4 | 21,015.1 | 21,634.9 | 7,179.4 |
| 2 | 10,907.8 | 8,657.7 | 30,326.4 | 49,892.0 | 21,659.5 | 21,532.9 | 6,699.6 |
| 3 | 11,149.7 | 8,188.3 | 30,619.9 | 49,957.8 | 22,332.5 | 21,426.8 | 6,198.5 |
| 4 | 11,384.2 | 7,741.0 | 30,904.5 | 50,029.7 | 22,802.9 | 21,366.8 | 5,860.0 |
| 5 | 11,600.1 | 7,319.2 | 31,178.7 | 50,098.0 | 23,236.1 | 21,313.9 | 5,548.0 |
| 6 | 11,789.0 | 6,926.2 | 31,440.6 | 50,155.8 | 23,615.0 | 21,269.9 | 5,270.9 |
| 7 | 12,079.6 | 6,520.6 | 31,688.5 | 50,288.7 | 24,152.3 | 21,206.4 | 4,930.0 |
| 8 | 12,306.9 | 6,102.6 | 31,920.7 | 50,330.2 | 24,653.2 | 21,130.1 | 4,547.0 |
| 9 | 12,501.1 | 5,720.9 | 32,159.3 | 50,381.3 | 25,090.4 | 21,068.1 | 4,222.8 |
| 10 | 12,715.8 | 5,329.6 | 32,403.8 | 50,449.3 | 25,473.1 | 21,020.4 | 3,955.8 |

Period 11 common NOPAT is RMB10,312.9m. At `R=10.50%`, 23.81% is reinvested: RMB2,455.4m. Period-11 owner cash flow is RMB7,880.8m and terminal value RMB115,384.6m. Explicit-period PV is RMB53,809.5m, terminal PV RMB47,288.4m, and excess assets RMB70,212.5m. Unfloored and floored equity value are both **RMB171,310.4m**, or **RMB108.43 / USD16.24 per ADS**.

## ID3 — Moat Erodes

### Income schedule

| P | Music revenue | Social revenue | Total revenue | EBIT margin | Core EBIT | Interest | Tax | NCI | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29,701.0 | 4,239.2 | 33,940.2 | 23.0% | 7,806.2 | 659.4 | 1,215.0 | 166.1 | 5,765.8 |
| 2 | 29,107.0 | 3,603.3 | 32,710.3 | 21.5% | 7,032.7 | 658.6 | 1,083.6 | 148.1 | 5,142.4 |
| 3 | 28,524.8 | 3,170.9 | 31,695.7 | 20.0% | 6,339.1 | 659.5 | 965.5 | 132.0 | 4,582.1 |
| 4 | 28,239.6 | 2,853.8 | 31,093.4 | 19.0% | 5,907.7 | 659.7 | 892.2 | 122.0 | 4,234.0 |
| 5 | 28,239.6 | 2,625.5 | 30,865.1 | 18.5% | 5,710.0 | 660.7 | 858.4 | 117.3 | 4,073.6 |
| 6 | 28,380.8 | 2,494.2 | 30,875.0 | 18.0% | 5,557.5 | 661.5 | 832.3 | 113.8 | 3,949.9 |
| 7 | 28,664.6 | 2,419.4 | 31,084.0 | 18.0% | 5,595.1 | 662.2 | 838.6 | 114.6 | 3,979.7 |
| 8 | 29,094.6 | 2,419.4 | 31,514.0 | 18.0% | 5,672.5 | 662.9 | 851.6 | 116.4 | 4,041.6 |
| 9 | 29,676.5 | 2,455.7 | 32,132.2 | 18.0% | 5,783.8 | 663.6 | 870.4 | 119.0 | 4,130.8 |
| 10 | 30,418.4 | 2,517.1 | 32,935.5 | 18.0% | 5,928.4 | 664.2 | 894.9 | 122.3 | 4,246.9 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,697.0 | 1,018.2 | 470.3 | 84.9 | (27.1) | 5,862.4 | 0.9147 | 5,362.1 |
| 2 | 1,570.1 | 981.3 | 634.8 | 81.8 | 28.0 | 5,042.5 | 0.8366 | 4,218.6 |
| 3 | 1,458.0 | 919.2 | 504.6 | 63.4 | 6.4 | 4,559.3 | 0.7652 | 3,488.9 |
| 4 | 1,337.0 | 870.6 | 571.8 | 46.6 | 33.3 | 4,115.2 | 0.6999 | 2,880.2 |
| 5 | 1,234.6 | 833.4 | 499.5 | 30.9 | 28.2 | 3,972.8 | 0.6402 | 2,543.3 |
| 6 | 1,173.3 | 802.8 | 461.7 | 15.4 | 23.3 | 3,866.6 | 0.5855 | 2,264.1 |
| 7 | 1,119.0 | 777.1 | 439.1 | — | 21.3 | 3,903.8 | 0.5356 | 2,090.8 |
| 8 | 1,103.0 | 787.8 | 423.3 | — | 23.7 | 3,957.1 | 0.4899 | 1,938.5 |
| 9 | 1,124.6 | 803.3 | 420.2 | — | 21.6 | 4,053.6 | 0.4481 | 1,816.3 |
| 10 | 1,152.7 | 823.4 | 425.8 | — | 21.1 | 4,171.6 | 0.4098 | 1,709.7 |

### Operating balance sheet

| P | WC assets | Net fixed/intangible | Goodwill/other | Operating assets | Operating liabilities | Debt | Owner capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,944.5 | 9,048.2 | 29,857.9 | 48,850.5 | 19,374.7 | 21,739.9 | 7,735.9 |
| 2 | 9,486.0 | 8,459.4 | 29,939.6 | 47,885.0 | 18,182.0 | 21,767.9 | 7,935.2 |
| 3 | 9,033.3 | 7,920.6 | 30,003.0 | 46,956.9 | 17,142.6 | 21,774.3 | 8,040.0 |
| 4 | 8,706.2 | 7,454.2 | 30,049.7 | 46,210.0 | 16,195.0 | 21,807.6 | 8,207.5 |
| 5 | 8,487.9 | 7,052.9 | 30,080.5 | 45,621.4 | 15,458.7 | 21,835.8 | 8,326.8 |
| 6 | 8,336.3 | 6,682.4 | 30,096.0 | 45,114.7 | 14,846.2 | 21,859.1 | 8,409.3 |
| 7 | 8,237.3 | 6,340.5 | 30,096.0 | 44,673.7 | 14,325.0 | 21,880.4 | 8,468.3 |
| 8 | 8,193.6 | 6,025.4 | 30,096.0 | 44,315.0 | 13,892.9 | 21,904.0 | 8,518.0 |
| 9 | 8,193.7 | 5,704.1 | 30,096.0 | 43,993.7 | 13,522.8 | 21,925.7 | 8,545.3 |
| 10 | 8,233.9 | 5,374.7 | 30,096.0 | 43,704.5 | 13,202.1 | 21,946.7 | 8,555.7 |

Period 11 common NOPAT is RMB4,902.4m. With no period-10 moat, `R=r=9.33%`, requiring 26.80% reinvestment, or RMB1,313.6m. Period-11 owner cash flow is RMB3,339.7m and terminal value RMB48,897.5m. Explicit-period PV is RMB28,312.4m, terminal PV RMB20,039.8m, and excess assets RMB70,212.5m. Unfloored and floored equity value are both **RMB118,564.6m**, or **RMB75.04 / USD11.24 per ADS**.

## ID4 — Regulatory Restructure

This is valued as recovery, not a going concern. Applying recovery rates of 90% to demonstrably offshore/parent liquid assets, 50% to WOFE liquidity, and 10% to VIE liquidity produces a weighted liquid-asset recovery rate of 60.58%. Applying that rate to current cash/deposits recovers RMB31,193.1m; 90% of FVOCI investments recovers RMB16,747.2m; and 60% of equity-method/other investments recovers RMB2,299.8m. After all RMB21,767.0m of financial debt and RMB2,000.0m of wind-down costs, unfloored and floored recovery are **RMB26,473.1m**, or **USD2.51 per ADS**.

These are judgments, not estimates of a legally enforceable liquidation waterfall. TME’s 2025 VIE tables showed the location of cash and deposits, but September 2026 disclosures did not update that entity-level split. The [2025 Form 20-F, VIE condensed balance sheets and cash-flow tables, pages 5–8, and “Restrictions on Foreign Exchange…”](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), retrieved 2026-11-24, is the primary evidence.

## Material assumptions

### Outcome-specific forecast ratios

All percentage paths below are judgments constrained by the Weigh outcomes. “FY27” is used to build period 1; subsequent entries apply to periods 2–10.

| ID | Driver | Assumed path |
|---|---|---|
| ID1 | Music growth | FY27 11%; then 10%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.5% |
| ID1 | Social growth | FY27 (8%); then (6%), (4%), (2%), 0%, 1%, 2%, 2.5%, 2.5%, 2.5% |
| ID1 | EBIT margin | 27.0%, 27.5%, 28.0%, 28.5%, 29.0%, 29.5%, 30.0%, 30.5%, 31.0%, 31.0% |
| ID1 | D&A / revenue | 5.0%, 4.9%, 4.8%, 4.7%, 4.6%, 4.5%, 4.4%, 4.3%, 4.2%, 4.1% |
| ID1 | Capex / revenue | 4.0%, 4.0%, 4.0%, 3.9%, 3.8%, 3.7%, 3.6%, 3.5%, 3.5%, 3.5% |
| ID1 | Other reinvestment / revenue | 1.5%, 1.5%, 1.5%, 1.4%, 1.3%, 1.2%, 1.1%, 1.0%, 1.0%, 1.0% |
| ID1 | WC assets / liabilities | Assets fade 29.3%→25.0%; liabilities 50.0%→45.0% |
| ID2 | Music growth | FY27 7%; then 6%, 5.5%, 5%, 4.5%, 4%, 3.5%, 3.2%, 2.8%, 2.5% |
| ID2 | Social growth | FY27 (12%); then (10%), (8%), (6%), (4%), (2%), 0%, 1%, 2%, 2.5% |
| ID2 | EBIT margin | 25.8%, 26.0%, 26.2%, 26.3%, 26.3%, 26.2%, 26.0%, 25.8%, 25.5%, 25.5% |
| ID2 | D&A / revenue | 5.0%, 4.9%, 4.7%, 4.5%, 4.3%, 4.1%, 4.0%, 3.9%, 3.8%, 3.8% |
| ID2 | Capex / revenue | 3.5%, 3.5%, 3.5%, 3.4%, 3.3%, 3.2%, 3.1%, 3.0%, 3.0%, 3.0% |
| ID2 | Other reinvestment / revenue | 0.75%, 0.75%, 0.75%, 0.70%, 0.65%, 0.60%, 0.55%, 0.50%, 0.50%, 0.50% |
| ID2 | WC assets / liabilities | Assets fade 29.3%→26.0%; liabilities 50.0%→44.0% |
| ID3 | Music growth | FY27 0%; then (2%), (2%), (1%), 0%, 0.5%, 1%, 1.5%, 2%, 2.5% |
| ID3 | Social growth | FY27 (20%); then (15%), (12%), (10%), (8%), (5%), (3%), 0%, 1.5%, 2.5% |
| ID3 | EBIT margin | 23.0%, 21.5%, 20.0%, 19.0%, 18.5%, then 18.0% |
| ID3 | D&A / revenue | 5.0%, 4.8%, 4.6%, 4.3%, 4.0%, 3.8%, 3.6%, then 3.5% |
| ID3 | Capex / revenue | 3.0%, 3.0%, 2.9%, 2.8%, 2.7%, 2.6%, then 2.5% |
| ID3 | Other reinvestment / revenue | 0.25%, 0.25%, 0.20%, 0.15%, 0.10%, 0.05%, then zero |
| ID3 | WC assets / liabilities | Assets fade 29.3%→25.0%; liabilities fall 49.0%→32.0%, modeling loss of customer prepayments and supplier terms |

The latest run rate supports a wide range rather than one precise forecast. TME reported Q3 music revenue of RMB7,682m, up 10.2%, and social revenue of RMB1,259m, down 15.7%; membership grew 9.2%, while management attributed music growth partly to Ximalaya consolidation, merchandise and performances. Core Q3 EBIT excluding interest and investment gains was RMB2,291m, or 25.62%. Source: [TME, “Third Quarter 2026 Unaudited Financial Results,” financial review and consolidated income statements](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), retrieved 2026-11-24.

### Common assumptions

| Assumption | Value and treatment | Outcomes | Classification and evidence |
|---|---|---|---|
| Period-1 construction | FY2026 estimate: music RMB29,701m and social RMB5,168m, including judged Q4 revenue of RMB7,900m and RMB1,200m. Period 1 equals 37/365 of FY2026 plus 328/365 of outcome-specific FY2027. | ID1–ID3 | Q4 figures are judgments anchored to Q3 RMB7,682m/RMB1,259m. TME issued no numerical Q4 revenue guidance in its Q3 filing. |
| Long-term growth `g` | 2.50%; period-10 total growth is 3.42% in ID1 and 2.50% in ID2/ID3. | ID1–ID3 | Judgment; no analyst estimate or stock-price input. |
| Tax | 17.0% of pre-tax operating income after interest. | ID1–ID3 | Judgment anchored to 9M26 effective tax of 16.87%. The statutory PRC rate is 25%, while qualifying entities receive 15% and some 5%–9% rates. Unrecognized losses were only RMB561m at FY2025. Sources: [TME Q3 filing, income statement](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm) and [2025 Form 20-F, Note 10, F-35–F-37](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), retrieved 2026-11-24. |
| NCI | 2.8% of post-tax profit. | ID1–ID3 | Derived from 9M26 NCI RMB193m / profit RMB6,909m = 2.79%; [TME Q3 filing, consolidated income statements](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), retrieved 2026-11-24. |
| SBC | Remains an operating expense inside the EBIT-margin paths; never added back. Diluted ADS count stays constant. | ID1–ID3 | TTM SBC was about RMB702m, or 2.0% of revenue. The latest disclosed diluted count was 1,579,933,851 ADS; it is a weighted-average count, not a valuation-date fully diluted register. Same Q3 filing, non-IFRS reconciliation and share-count tables. |
| D&A and capex | D&A begins at 5.0% of revenue after Ximalaya and fades. Capex includes PP&E, ROU and purchased intangibles; separate “other” reinvestment represents acquisitions/pan-IP investments and is not an SBC addback. | ID1–ID3 | TTM D&A was RMB1,623m/4.72% of revenue; capex estimate RMB972m/2.82%, versus FY2023–25 capex of 4.19%, 3.63% and 3.61%. Derived from [2025 Form 20-F, consolidated cash flows and Notes 12–16](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm) and the Q3 filing, retrieved 2026-11-24. |
| Working capital | Opening assets RMB10,070.5m include 5% minimum cash, inventory, receivables and prepayments. Opening liabilities RMB17,227m include payables and deferred revenue. The historical TTM cash-flow proxy was rejected because Ximalaya made it acquisition-contaminated. | ID1–ID3 | Derived from [TME Q3 filing, September 2026 balance sheet](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), retrieved 2026-11-24. Future ratio paths are judgments. |
| Debt and `L` | Debt RMB21,767m; `L = 21,767 / (21,767 + 77,742) = 21.8744%`. Each period borrows or repays `L × net investment`. | ID1–ID3 | Debt/equity are sourced; ratio derived from the Q3 balance sheet. Leases are excluded from financing debt. |
| Interest | 3.0295% on opening debt each period; debt is refinanced at that blended rate. | ID1–ID3 | Derived from 2.00% midpoint of disclosed 1.70%–2.30% bank rates plus equal-principal note tranches at 2.00%, 5.05% and 5.65%. Sources: [TME H1 2026 interim filing, Note 21(b)](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [2026 note prospectus, summary and S-7](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm), and [2025 Form 20-F, Note 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), retrieved 2026-11-24. Annualizing Q3 finance cost would understate the cost because the new notes were issued only on September 10. |
| Liability classification | Bank debt and notes are financing. RMB329m leases, payables, deferred revenue, tax balances, and acquisition-related other liabilities are operating. No material defined-benefit pension or asset-linked warehouse/deposit funding was identified. | ID1–ID3 | Sourced from the Q3 balance sheet and 2025 Form 20-F Notes 14, 25–27; classification is judgment. |
| Excess assets | RMB51,492m cash/deposits + RMB2,759m equity-method investments + RMB18,608m FVOCI assets + RMB1,074m other investments − RMB1,720.5m minimum operating cash − RMB2,000m remittance-tax reserve = RMB70,212.5m. Interest, equity-method income and investment gains are removed from operating earnings. | ID1–ID3 | Balance components sourced from the Q3 balance sheet; minimum cash and reserve are judgments. The 20-F states PRC dividends may face 5%–10% withholding and transfer restrictions. |
| Post-balance-sheet cash | September 30 balances are held unchanged through November 24. No unreported October–November cash earnings or repurchases are estimated. | All | The November 17 release supplied no later balance sheet. This is conservative but may understate cash; the opposite risk is undisclosed repurchases. |
| FX | All RMB cash flows are translated at constant RMB6.6770/USD. | All | Sourced spot rate; constant FX is a judgment forced by using the specified USD discount rate. RMB depreciation would lower USD/ADS values. |
| Historical ROIC | 31.58%: TTM core NOPAT RMB8,212.9m divided by average invested capital RMB26,004.3m. Dec-25 and Sep-26 invested capital are RMB21,873.1m and RMB30,135.5m after removing non-operating assets but retaining minimum cash. | ID1–ID3 | Derived from the 2025 audited and Q3 2026 balance sheets. Sensitive to goodwill, fair-value investments and the acquisition date. |
| Terminal `R` | ID1 12.00%; ID2 10.50%; ID3 9.33%. | As shown | Judgments. ID1/ID2 retain research-stage structural moats, so `R>r`, but both are far below derived historical ROIC. ID3 has no surviving moat, so `R=r`. |
| Recovery | 90% offshore/parent liquidity, 50% WOFE liquidity, 10% VIE liquidity; 90% FVOCI, 60% other investments; all debt and RMB2bn costs deducted. | ID4 | Judgment anchored to the Form 20-F VIE entity-location tables and transfer restrictions. |
| Sensitivity definitions | Rate sensitivity changes both `r` and `R` by ±100 bp, preserving each moat spread. “No borrowing” keeps debt outstanding/refinanced but sets every explicit and terminal net-borrowing flow to zero. “Pre-fade” holds period-3 EBIT margin, D&A, capex and WC ratios through period 10. | ID1–ID3 | Derived. |

A relevant lower-margin peer is Spotify: Q3 2026 operating margin was 13.5%, including SBC-related social charges, in [Spotify, Q3 2026 Shareholder Deck, “Financial Summary”](https://www.sec.gov/Archives/edgar/data/1639920/000114036126040435/ef20084028_ex99-1.htm), retrieved 2026-11-24. It supports the direction of the ID3 compression, although Spotify’s geography, advertising mix and accounting are not directly comparable.

The largest limitations are the unreported November cash/share position, constant FX, inability to identify a permanently trapped amount from September disclosures, judgmental working-capital normalization after Ximalaya, and terminal values that remain material. No analyst estimate, price target, stock price, or reverse DCF was used.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| ID1 | 31.0% | TME TTM core margin 28.76%; additional 224 bp is an outcome-specific synergy judgment | Cross-format pan-IP customer captivity plus Tencent strategic distribution | 12.00% | TME historical ROIC 31.58%, derived; substantial haircut |
| ID2 | 25.5% | TME Q3 2026 core margin 25.62% | Existing customer-state captivity and Tencent integration survive | 10.50% | TME historical ROIC 31.58%, derived; substantial haircut |
| ID3 | 18.0% | Between TME’s Q3 margin and Spotify’s 13.5% Q3 margin | None | 9.33% | None; set equal to `r` |

## Sensitivities

USD per ADS.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| ID1 | 22.67 | 18.77 | 20.08 | 19.48 |
| ID2 | 17.61 | 15.18 | 15.97 | 16.49 |
| ID3 | 11.80 | 10.79 | 11.07 | 11.84 |
| ID4 | N/A | N/A | N/A | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| ID1 | Ecosystem Compounds | 0.25 | USD20.46 |
| ID2 | Durable Utility | 0.50 | USD16.24 |
| ID3 | Moat Erodes | 0.20 | USD11.24 |
| ID4 | Regulatory Restructure | 0.05 | USD2.51 |
| **Probability-weighted** | — | **1.00** | **USD15.61 per ADS** |