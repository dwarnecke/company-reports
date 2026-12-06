Constants — `r = 9.26% = 4.85%` nominal 10-year Treasury par yield dated November 25, 2026 ([Treasury daily curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 11/25/26 row, 10-year column) `+ 4.41%` November 1, 2026 trailing-12-month adjusted-payout implied U.S. equity premium ([Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-26`; diluted shares `270.6 million`; excess assets `$3,333 million`; debt share `L = 27.2095%`; units are USD millions except per-share values.

Sourced figures are marked or described as sourced; forecast figures are derived from judgmental assumptions. The reproducible decimal-arithmetic model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/DE/DE-20261127T021735Z-7bb7/workings/03-model-dcf.ps1:1). Its test calculation produces a `$90.9091` present value for `$100` received in one year at 10%. Discount factors use repeated decimal multiplication, not floating-point powers.

## Model construction

Period 1 ends November 26, 2027; periods 2–10 end annually through November 26, 2036. Because the valuation date is 25 days into FY2027, period 1 comprises approximately 340 days of FY2027 and 25 days of FY2028. I use management’s FY2027 midpoint as O2’s run rate and assume the first 25 days of FY2028 continue at the FY2027 exit rate. O1, O3 and O4 then make cause-specific departures.

Management’s FY2027 midpoint is PPA sales growth of 10% and 13.5% operating margin, SAT approximately flat with 13.0% margin, and CF growth of 5% with 10.5% margin. Guidance for `$4.50–$5.25 billion` reported net income includes a `$250–$400 million` one-time noncash pension-settlement charge. The model uses normalized common net income and excludes that charge. O2’s `$5,080 million` period-1 normalized income is close to the guidance midpoint plus an approximately `$247 million` after-tax midpoint settlement charge. [M3, M4]

The November 1, 2026 balance sheet is the latest available. No post-balance-sheet cash movement was disclosed in the November 25 release, so no separate 25-day cash adjustment is made; ordinary movement is absorbed into period-1 cash flow.

Financial Services’ `$51,901 million` debt is treated as operating, asset-specific funding and netted conceptually against financing and lease assets. Only `$9,316 million` of equipment-operations debt is financing debt. Equipment operating leases, pensions, deferred taxes and trade liabilities are operating. Existing industrial debt is refinanced and charged interest on opening debt.

Opening operating invested capital is:

`$28,255 equity – $3,333 excess assets + $9,316 industrial debt = $34,238`.

The compact opening operating balance sheet is `$2,000` operating/unavailable cash, `–$3,790` core working capital, `$8,130` net PP&E, `$20,821` other net operating assets and `$7,077` Financial Services equity. The `$20,821` residual aggregates goodwill, intangibles, pension and deferred-tax balances, other assets and liabilities; it is not a reported line item.

Every forecast balance sheet follows:

`invested capital = operating cash + NWC + net PP&E + other operating assets + FS equity = industrial debt + operating equity`.

The roll-forward check is zero in every period below.

## O1 — Platform leadership

Period 1 is modestly above guidance: platform adoption, construction demand and precision attachment support PPA growth of 12%, SAT 2% and CF 7%. The operating path assumes paid lifecycle engagement and integrated machine/data economics become observable, allowing equipment margins to rise while R&D remains substantial.

### Segment schedule

Each segment cell is `revenue / operating margin`.

| P | Date | PPA | SAT | CF | Financial Services | Total revenue | Equipment gross margin | Total segment operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-26 | 17,563.8 / 13.8% | 11,973.8 / 13.3% | 14,842.0 / 10.8% | 5,667.1 / 20.8% | 50,984.0 | 26.7% | 13.3% |
| 2 | 2028-11-26 | 18,968.9 / 15.0% | 12,452.7 / 14.0% | 15,732.5 / 11.5% | 5,950.4 / 21.0% | 54,079.4 | 27.2% | 14.1% |
| 3 | 2029-11-26 | 20,107.1 / 16.0% | 13,013.1 / 14.5% | 16,597.8 / 12.0% | 6,218.2 / 21.2% | 56,949.9 | 27.5% | 14.8% |
| 4 | 2030-11-26 | 21,112.4 / 16.8% | 13,598.7 / 15.0% | 17,427.7 / 12.5% | 6,466.9 / 21.5% | 59,655.0 | 27.9% | 15.3% |
| 5 | 2031-11-26 | 22,168.1 / 17.3% | 14,142.6 / 15.3% | 18,211.9 / 12.8% | 6,725.6 / 21.7% | 62,334.2 | 27.9% | 15.7% |
| 6 | 2032-11-26 | 23,165.6 / 17.7% | 14,680.1 / 15.5% | 18,940.4 / 13.0% | 6,961.0 / 22.0% | 64,868.9 | 28.0% | 16.0% |
| 7 | 2033-11-26 | 24,092.2 / 18.0% | 15,193.9 / 15.7% | 19,660.1 / 13.2% | 7,190.7 / 22.2% | 67,294.7 | 28.2% | 16.2% |
| 8 | 2034-11-26 | 25,007.8 / 18.2% | 15,695.3 / 15.8% | 20,348.2 / 13.3% | 7,420.8 / 22.3% | 69,665.6 | 28.2% | 16.4% |
| 9 | 2035-11-26 | 25,883.0 / 18.3% | 16,181.8 / 15.9% | 20,999.4 / 13.4% | 7,650.8 / 22.4% | 71,944.5 | 28.2% | 16.5% |
| 10 | 2036-11-26 | 26,711.3 / 18.5% | 16,667.3 / 16.0% | 21,629.3 / 13.5% | 7,880.4 / 22.5% | 74,154.6 | 28.3% | 16.6% |

“Other” revenue is included in total revenue but produces no segment profit.

### Common-income, owner-cash-flow and balance-sheet schedule

Other reinvestment comprises acquisitions plus the change in required Financial Services equity. `IC/debt/equity` gives the ending operating balance sheet.

| P | Segment OP | Other pretax before interest | Industrial interest | Pretax | Tax | Net income to common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Ending IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,798.0 | 555.7 | 395.9 | 6,957.8 | 1,669.9 | 5,287.9 | 1,420.1 | 1,553.3 | 443.8 | 470.2 | 284.9 | 4,525.7 | 35,285.1 / 9,600.9 / 25,684.2 |
| 2 | 7,647.5 | 589.5 | 408.0 | 7,829.0 | 1,879.0 | 5,950.0 | 1,485.4 | 1,791.9 | 377.2 | 540.9 | 333.2 | 5,058.6 | 36,509.7 / 9,934.1 / 26,575.6 |
| 3 | 8,414.0 | 620.8 | 422.2 | 8,612.6 | 2,067.0 | 6,545.6 | 1,541.3 | 1,988.7 | 348.0 | 460.3 | 341.7 | 5,631.4 | 37,765.5 / 10,275.8 / 27,489.7 |
| 4 | 9,155.5 | 650.2 | 436.7 | 9,369.1 | 2,248.6 | 7,120.5 | 1,616.3 | 2,085.6 | 312.8 | 376.6 | 315.3 | 6,277.1 | 38,924.2 / 10,591.1 / 28,333.1 |
| 5 | 9,789.5 | 679.4 | 450.1 | 10,018.8 | 2,404.5 | 7,614.3 | 1,690.2 | 2,071.9 | 272.6 | 445.7 | 299.3 | 6,813.6 | 40,024.2 / 10,890.4 / 29,133.8 |
| 6 | 10,369.4 | 707.1 | 462.8 | 10,613.6 | 2,547.3 | 8,066.4 | 1,760.4 | 2,044.3 | 283.9 | 362.9 | 253.2 | 7,388.9 | 40,954.9 / 11,143.6 / 29,811.3 |
| 7 | 10,913.5 | 733.5 | 473.6 | 11,173.4 | 2,681.6 | 8,491.8 | 1,827.3 | 2,063.1 | 265.3 | 351.5 | 232.0 | 7,871.3 | 41,807.4 / 11,375.6 / 30,431.8 |
| 8 | 11,392.4 | 759.4 | 483.5 | 11,668.3 | 2,800.4 | 8,867.9 | 1,862.1 | 2,075.7 | 244.2 | 347.3 | 219.1 | 8,281.8 | 42,612.6 / 11,594.7 / 31,017.9 |
| 9 | 11,837.2 | 784.2 | 492.8 | 12,128.6 | 2,910.9 | 9,217.8 | 1,891.9 | 2,081.1 | 252.3 | 342.6 | 213.3 | 8,647.0 | 43,396.7 / 11,808.0 / 31,588.7 |
| 10 | 12,301.4 | 808.3 | 501.8 | 12,607.8 | 3,025.9 | 9,582.0 | 1,950.2 | 2,080.3 | 260.0 | 337.4 | 197.9 | 9,052.4 | 44,124.2 / 12,006.0 / 32,118.2 |

Period 11 grows 3.0%. NOPAT is `$10,262.3`; `R = 14.0%`, so 21.43% of NOPAT, or `$2,199.1`, is reinvested. Net borrowing is `$598.4`, net income is `$9,874.5`, and terminal owner cash flow is `$8,273.8`.

Present value of periods 1–10 is `$41,764.2`; terminal value at period 10 is `$132,168.7`, with present value `$54,515.1`. Adding `$3,333.0` of excess assets gives equity value of `$99,612.3`, or **$368.12 per share**, both unfloored and floored.

## O2 — Cyclical incumbent

Period 1 uses management’s segment guidance midpoints. Precision technology remains an equipment feature rather than a separately monetized platform. Margins recover from the down-cycle but remain below O1.

### Segment schedule

| P | Date | PPA | SAT | CF | Financial Services | Total revenue | Equipment gross margin | Total segment operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-26 | 17,250.2 / 13.5% | 11,739.0 / 13.0% | 14,564.6 / 10.5% | 5,612.0 / 20.5% | 50,094.0 | 26.4% | 13.0% |
| 2 | 2028-11-26 | 18,630.2 / 14.5% | 11,973.8 / 13.5% | 15,147.1 / 11.0% | 5,780.4 / 20.7% | 52,482.9 | 26.7% | 13.7% |
| 3 | 2029-11-26 | 19,561.7 / 15.2% | 12,333.0 / 14.0% | 15,677.3 / 11.5% | 5,953.8 / 21.0% | 54,501.0 | 27.0% | 14.2% |
| 4 | 2030-11-26 | 20,148.6 / 15.5% | 12,703.0 / 14.2% | 16,147.6 / 11.7% | 6,120.5 / 21.0% | 56,119.3 | 27.0% | 14.4% |
| 5 | 2031-11-26 | 20,652.3 / 15.5% | 13,058.7 / 14.2% | 16,599.7 / 11.7% | 6,285.8 / 21.0% | 57,621.0 | 26.8% | 14.4% |
| 6 | 2032-11-26 | 21,168.6 / 15.5% | 13,411.3 / 14.2% | 17,047.9 / 11.7% | 6,449.2 / 21.0% | 59,127.2 | 26.7% | 14.4% |
| 7 | 2033-11-26 | 21,697.8 / 15.5% | 13,759.9 / 14.2% | 17,491.2 / 11.7% | 6,610.4 / 21.0% | 60,635.8 | 26.5% | 14.4% |
| 8 | 2034-11-26 | 22,240.3 / 15.5% | 14,103.9 / 14.2% | 17,928.5 / 11.7% | 6,775.7 / 21.0% | 62,151.7 | 26.5% | 14.4% |
| 9 | 2035-11-26 | 22,796.3 / 15.5% | 14,456.5 / 14.2% | 18,376.7 / 11.7% | 6,945.1 / 21.0% | 63,705.5 | 26.5% | 14.4% |
| 10 | 2036-11-26 | 23,366.2 / 15.5% | 14,818.0 / 14.2% | 18,836.1 / 11.7% | 7,118.7 / 21.0% | 65,298.1 | 26.5% | 14.4% |

### Common-income, owner-cash-flow and balance-sheet schedule

| P | Segment OP | Other pretax before interest | Industrial interest | Pretax | Tax | Net income to common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Ending IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,534.6 | 546.0 | 395.9 | 6,684.7 | 1,604.3 | 5,080.4 | 1,415.5 | 1,393.7 | 392.0 | 290.1 | 179.7 | 4,599.7 | 34,898.3 / 9,495.7 / 25,402.6 |
| 2 | 7,180.6 | 572.1 | 403.6 | 7,349.1 | 1,763.8 | 5,585.3 | 1,464.0 | 1,555.5 | 320.3 | 341.5 | 205.0 | 5,037.0 | 35,651.6 / 9,700.6 / 25,950.9 |
| 3 | 7,753.2 | 594.1 | 412.3 | 7,935.0 | 1,904.4 | 6,030.6 | 1,498.5 | 1,665.0 | 285.4 | 323.0 | 210.9 | 5,466.5 | 36,426.5 / 9,911.5 / 26,515.0 |
| 4 | 8,101.4 | 611.7 | 421.2 | 8,291.9 | 1,990.1 | 6,301.8 | 1,519.0 | 1,666.0 | 245.0 | 314.4 | 192.2 | 5,787.7 | 37,132.9 / 10,103.7 / 27,029.2 |
| 5 | 8,317.6 | 628.1 | 429.4 | 8,516.3 | 2,043.9 | 6,472.4 | 1,534.5 | 1,660.3 | 201.2 | 312.5 | 174.0 | 6,006.9 | 37,772.4 / 10,277.7 / 27,494.7 |
| 6 | 8,534.5 | 644.5 | 436.8 | 8,742.2 | 2,098.1 | 6,644.0 | 1,548.8 | 1,652.1 | 206.5 | 310.2 | 168.7 | 6,192.8 | 38,392.4 / 10,446.4 / 27,946.0 |
| 7 | 8,751.7 | 660.9 | 444.0 | 8,968.7 | 2,152.5 | 6,816.2 | 1,588.5 | 1,641.4 | 185.3 | 307.3 | 148.5 | 6,419.1 | 38,938.0 / 10,594.8 / 28,343.1 |
| 8 | 8,970.5 | 677.5 | 450.3 | 9,197.7 | 2,207.4 | 6,990.3 | 1,628.2 | 1,628.2 | 162.8 | 312.5 | 129.3 | 6,644.2 | 39,413.3 / 10,724.2 / 28,689.1 |
| 9 | 9,194.8 | 694.4 | 455.8 | 9,433.4 | 2,264.0 | 7,169.4 | 1,668.9 | 1,668.9 | 166.9 | 317.8 | 131.9 | 6,816.5 | 39,898.0 / 10,856.1 / 29,042.0 |
| 10 | 9,424.7 | 711.7 | 461.4 | 9,675.0 | 2,322.0 | 7,353.0 | 1,710.6 | 1,710.6 | 171.1 | 323.3 | 134.5 | 6,993.2 | 40,392.4 / 10,990.6 / 29,401.8 |

Period 11 grows 2.5%. NOPAT is `$7,896.3`; `R = 12.0%`, so 20.83% of NOPAT, or `$1,645.1`, is reinvested. Net borrowing is `$447.6`, net income is `$7,541.3`, and terminal owner cash flow is `$6,343.8`.

Present value of periods 1–10 is `$36,860.9`; terminal value is `$93,843.5`, with present value `$38,707.3`. Adding excess assets gives equity value of `$78,901.1`, or **$291.58 per share**, unfloored and floored.

## O3 — Open-stack erosion

Period 1 remains broadly within management’s ranges, but SAT slips 1%, PPA reaches only 6% growth and margins begin below O2. Repair access and mixed-fleet technology steadily reduce pricing, parts capture and factory utilization while Deere continues defensive R&D and dealer spending.

### Segment schedule

| P | Date | PPA | SAT | CF | Financial Services | Total revenue | Equipment gross margin | Total segment operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-26 | 16,622.9 / 12.6% | 11,621.6 / 12.5% | 14,425.8 / 10.0% | 5,502.0 / 19.5% | 49,082.4 | 26.5% | 12.4% |
| 2 | 2028-11-26 | 17,121.6 / 12.5% | 11,621.6 / 12.3% | 14,858.6 / 9.8% | 5,557.0 / 19.0% | 50,078.0 | 26.3% | 12.1% |
| 3 | 2029-11-26 | 17,292.8 / 12.0% | 11,737.8 / 12.0% | 15,155.8 / 9.5% | 5,612.6 / 18.5% | 50,727.3 | 25.8% | 11.8% |
| 4 | 2030-11-26 | 17,292.8 / 11.5% | 11,855.2 / 11.8% | 15,458.9 / 9.2% | 5,668.7 / 18.0% | 51,213.2 | 25.4% | 11.4% |
| 5 | 2031-11-26 | 17,119.9 / 11.0% | 11,973.8 / 11.5% | 15,737.2 / 9.0% | 5,725.4 / 18.0% | 51,503.2 | 24.9% | 11.1% |
| 6 | 2032-11-26 | 17,119.9 / 10.8% | 12,117.4 / 11.5% | 16,004.7 / 9.0% | 5,782.7 / 18.0% | 51,983.0 | 24.7% | 11.0% |
| 7 | 2033-11-26 | 17,291.1 / 10.7% | 12,275.0 / 11.5% | 16,260.8 / 9.0% | 5,852.0 / 18.0% | 52,649.7 | 24.5% | 11.0% |
| 8 | 2034-11-26 | 17,550.5 / 10.6% | 12,446.8 / 11.5% | 16,504.7 / 9.0% | 5,928.1 / 18.0% | 53,414.4 | 24.4% | 10.9% |
| 9 | 2035-11-26 | 17,813.7 / 10.5% | 12,633.5 / 11.5% | 16,752.3 / 9.0% | 6,017.0 / 18.0% | 54,215.7 | 24.4% | 10.9% |
| 10 | 2036-11-26 | 18,080.9 / 10.5% | 12,823.0 / 11.5% | 17,003.5 / 9.0% | 6,107.3 / 18.0% | 55,028.9 | 24.4% | 10.9% |

### Common-income, owner-cash-flow and balance-sheet schedule

| P | Segment OP | Other pretax before interest | Industrial interest | Pretax | Tax | Net income to common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Ending IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,062.7 | 535.0 | 395.9 | 6,201.7 | 1,488.4 | 4,713.3 | 1,386.8 | 1,450.8 | 512.0 | 325.6 | 245.3 | 4,057.0 | 35,139.6 / 9,561.3 / 25,578.3 |
| 2 | 6,081.6 | 545.8 | 406.4 | 6,221.1 | 1,493.1 | 4,728.1 | 1,395.3 | 1,526.1 | 436.0 | 327.1 | 243.2 | 4,077.4 | 36,033.6 / 9,804.6 / 26,229.0 |
| 3 | 5,961.8 | 552.9 | 416.7 | 6,098.0 | 1,463.5 | 4,634.5 | 1,391.9 | 1,546.5 | 353.5 | 278.9 | 214.2 | 4,061.6 | 36,820.6 / 10,018.7 / 26,801.9 |
| 4 | 5,830.2 | 558.2 | 425.8 | 5,962.6 | 1,431.0 | 4,531.6 | 1,382.8 | 1,516.6 | 356.9 | 230.8 | 196.3 | 4,006.4 | 37,542.1 / 10,215.0 / 27,327.1 |
| 5 | 5,707.1 | 561.4 | 434.1 | 5,834.3 | 1,400.2 | 4,434.1 | 1,367.3 | 1,479.4 | 313.8 | 232.6 | 179.2 | 3,954.7 | 38,200.6 / 10,394.2 / 27,806.4 |
| 6 | 5,723.8 | 566.6 | 441.8 | 5,848.6 | 1,403.7 | 4,444.9 | 1,357.3 | 1,447.7 | 316.7 | 234.5 | 174.6 | 3,977.8 | 38,842.4 / 10,568.8 / 28,273.5 |
| 7 | 5,778.6 | 573.9 | 449.2 | 5,903.3 | 1,416.8 | 4,486.5 | 1,374.8 | 1,374.8 | 275.0 | 193.7 | 127.5 | 4,145.4 | 39,311.0 / 10,696.3 / 28,614.7 |
| 8 | 5,844.2 | 582.2 | 454.6 | 5,971.8 | 1,433.2 | 4,538.6 | 1,371.8 | 1,348.6 | 232.5 | 202.7 | 112.1 | 4,238.7 | 39,723.0 / 10,808.4 / 28,914.5 |
| 9 | 5,914.1 | 591.0 | 459.4 | 6,045.7 | 1,451.0 | 4,594.7 | 1,368.8 | 1,321.6 | 236.0 | 220.0 | 111.2 | 4,297.1 | 40,131.8 / 10,919.7 / 29,212.1 |
| 10 | 6,002.8 | 599.8 | 464.1 | 6,138.5 | 1,473.2 | 4,665.3 | 1,341.4 | 1,341.4 | 239.5 | 221.8 | 125.5 | 4,329.4 | 40,593.2 / 11,045.2 / 29,548.0 |

Period 11 grows 1.5%. NOPAT is `$5,093.2`; `R = 10.5%`, so 14.29% of NOPAT, or `$727.6`, is reinvested. Net borrowing is `$198.0`, net income is `$4,736.5`, and terminal owner cash flow is `$4,206.9`.

Present value of periods 1–10 is `$25,971.6`; terminal value is `$54,212.0`, with present value `$22,360.6`. Adding excess assets gives equity value of `$51,665.2`, or **$190.93 per share**, unfloored and floored.

## O4 — Finance retrenchment

This outcome intentionally departs from current guidance. Equipment demand and Financial Services revenue contract as funding spreads, provisions, collateral values and dealer credit reinforce one another. Deere retains rather than releases Financial Services capital through the stress years; industrial lenders provide no incremental funding in periods 1–3 and only half the normal policy share in periods 4–5.

### Segment schedule

| P | Date | PPA | SAT | CF | Financial Services | Total revenue | Equipment gross margin | Total segment operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-26 | 14,897.9 / 8.0% | 10,799.9 / 9.0% | 12,483.9 / 7.0% | 5,061.8 / 12.0% | 44,080.7 | 23.8% | 8.3% |
| 2 | 2028-11-26 | 13,110.2 / 5.0% | 9,719.9 / 6.0% | 10,985.8 / 4.0% | 4,302.6 / 5.0% | 38,871.9 | 22.8% | 4.9% |
| 3 | 2029-11-26 | 12,454.6 / 6.0% | 9,428.3 / 7.0% | 10,546.4 / 5.0% | 3,958.4 / 8.0% | 37,103.5 | 23.8% | 6.1% |
| 4 | 2030-11-26 | 13,077.4 / 8.0% | 9,805.4 / 9.0% | 11,073.7 / 7.0% | 4,037.5 / 12.0% | 38,724.2 | 24.3% | 8.2% |
| 5 | 2031-11-26 | 14,123.6 / 10.0% | 10,393.8 / 11.0% | 11,848.9 / 9.0% | 4,239.4 / 15.0% | 41,364.9 | 24.8% | 10.3% |
| 6 | 2032-11-26 | 14,971.0 / 11.0% | 10,913.4 / 12.0% | 12,441.3 / 10.0% | 4,409.0 / 17.0% | 43,516.8 | 25.1% | 11.4% |
| 7 | 2033-11-26 | 15,569.8 / 11.5% | 11,295.4 / 12.5% | 12,876.8 / 10.5% | 4,541.2 / 18.0% | 45,084.9 | 25.1% | 11.9% |
| 8 | 2034-11-26 | 16,036.9 / 12.0% | 11,611.7 / 12.8% | 13,237.3 / 10.8% | 4,654.8 / 18.5% | 46,358.4 | 25.2% | 12.3% |
| 9 | 2035-11-26 | 16,437.8 / 12.2% | 11,878.8 / 13.0% | 13,541.8 / 11.0% | 4,747.9 / 19.0% | 47,440.3 | 25.4% | 12.5% |
| 10 | 2036-11-26 | 16,766.6 / 12.5% | 12,116.3 / 13.0% | 13,812.6 / 11.0% | 4,842.8 / 19.0% | 48,389.1 | 25.5% | 12.6% |

### Common-income, owner-cash-flow and balance-sheet schedule

| P | Segment OP | Other pretax before interest | Industrial interest | Pretax | Tax | Net income to common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Ending IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,645.1 | 480.5 | 395.9 | 3,729.7 | 895.1 | 2,834.5 | 1,260.0 | 840.0 | (381.8) | 515.8 | 0.0 | 3,120.6 | 33,951.9 / 9,316.0 / 24,635.9 |
| 2 | 1,893.3 | 423.7 | 395.9 | 1,921.0 | 461.0 | 1,460.0 | 1,149.7 | 608.7 | (507.2) | 1.3 | 0.0 | 2,507.0 | 32,904.9 / 9,316.0 / 23,588.9 |
| 3 | 2,251.2 | 404.4 | 395.9 | 2,259.7 | 542.3 | 1,717.4 | 1,070.2 | 551.3 | (259.4) | 6.0 | 0.0 | 2,489.7 | 32,132.6 / 9,316.0 / 22,816.6 |
| 4 | 3,188.3 | 422.1 | 395.9 | 3,214.5 | 771.5 | 2,443.0 | 1,052.7 | 679.1 | 169.8 | (282.5) | (66.2) | 2,863.1 | 31,646.4 / 9,249.8 / 22,396.5 |
| 5 | 4,258.0 | 450.9 | 393.1 | 4,315.7 | 1,035.8 | 3,280.0 | 1,054.6 | 909.2 | 290.9 | (222.5) | (10.5) | 3,346.5 | 31,569.3 / 9,239.4 / 22,330.0 |
| 6 | 4,950.1 | 474.3 | 392.7 | 5,031.7 | 1,207.6 | 3,824.1 | 1,073.1 | 1,073.1 | 268.3 | (111.1) | 42.8 | 3,709.7 | 31,726.5 / 9,282.1 / 22,444.4 |
| 7 | 5,371.9 | 491.4 | 394.5 | 5,468.9 | 1,312.5 | 4,156.3 | 1,112.8 | 1,112.8 | 198.7 | 53.0 | 68.5 | 3,973.2 | 31,978.2 / 9,350.6 / 22,627.6 |
| 8 | 5,701.5 | 505.3 | 397.4 | 5,809.4 | 1,394.3 | 4,415.1 | 1,144.8 | 1,144.8 | 163.5 | 12.6 | 47.9 | 4,287.0 | 32,154.3 / 9,398.5 / 22,755.8 |
| 9 | 5,941.3 | 517.1 | 399.4 | 6,059.0 | 1,454.2 | 4,604.8 | 1,172.0 | 1,172.0 | 125.6 | (27.4) | 26.7 | 4,533.4 | 32,252.4 / 9,425.2 / 22,827.2 |
| 10 | 6,110.5 | 527.4 | 400.6 | 6,237.3 | 1,497.0 | 4,740.4 | 1,195.5 | 1,195.5 | 128.1 | (34.2) | 25.5 | 4,672.0 | 32,346.3 / 9,450.8 / 22,895.6 |

Period 11 grows 2.0%. NOPAT is `$5,145.7`; `R = 10.0%`, so 20.00% of NOPAT, or `$1,029.1`, is reinvested. Normal lending resumes, producing `$280.0` of borrowing. Net income is `$4,840.5`, and terminal owner cash flow is `$4,091.3`.

Present value of periods 1–10 is `$21,422.4`; terminal value is `$56,354.4`, with present value `$23,244.3`. Adding excess assets gives equity value of `$47,999.6`, or **$177.38 per share**, unfloored and floored.

## O5 — Severe restructuring

This outcome uses a recovery waterfall rather than a going-concern DCF. Book assets total `$107,757 million` after eliminating the `$6,704 million` intercompany equipment/finance balance. Recovery rates are judgments appropriate to the outcome’s defined combination of funding closure, collateral decline and industrial distress; they are not current fair-value estimates.

| Asset class | Book value | Recovery rate | Recovered value |
|---|---:|---:|---:|
| Cash and marketable securities | 8,535.0 | 100% | 8,535.0 |
| Receivables and finance assets | 61,343.0 | 70% | 42,940.1 |
| Operating-lease assets | 7,517.0 | 50% | 3,758.5 |
| Inventory | 7,566.0 | 40% | 3,026.4 |
| PP&E | 8,162.0 | 35% | 2,856.7 |
| Goodwill and intangibles | 5,282.0 | 0% | 0.0 |
| Retirement assets | 3,440.0 | 0% | 0.0 |
| Deferred-tax assets | 2,599.0 | 0% | 0.0 |
| Other assets | 3,313.0 | 10% | 331.3 |
| **Total recovered assets** | **107,757.0** |  | **61,448.0** |
| Liability claims |  |  | **(79,502.0)** |
| **Unfloored common recovery** |  |  | **(18,054.0)** |

The unfloored value is **–$66.72 per share**. Common recovery is therefore floored at **$0.00**. The waterfall does not include restructuring expenses, so including them would not improve recovery. Detailed collateral priority and netting rights are not disclosed, but recovered assets would need to increase by more than `$18 billion` before common shareholders receive anything.

## Material assumptions

| Assumption | Value | Outcomes | Evidence and classification |
|---|---|---|---|
| Discount rate | 9.26% in every period and terminal value | O1–O4 | 4.85% Treasury plus 4.41% ERP, sourced [M1, M2]. |
| Share count | 270.6 million, held constant | All | Sourced FY2026 fourth-quarter diluted weighted average; valuation-date fully diluted count is not disclosed [M3]. No forecast issuance despite equity funding shortfalls, as required. |
| Excess assets | Equipment cash and securities `$5,333` less `$2,000` operating/unavailable reserve = `$3,333` | O1–O4 | Cash and securities sourced [M3]; reserve is judgment because geographic/trapped cash is not disclosed. Financial Services cash and securities remain operating. |
| Invested capital and `L` | `$34,238`; industrial debt `$9,316`; `L=27.2095%` | O1–O4 | Derived from sourced balance-sheet figures [M3]. |
| Industrial interest | 4.25% of opening industrial debt | O1–O4 | Judgment rounded from FY2026 equipment interest of `$388` divided by opening industrial debt of approximately `$9,171` [M3]. Existing maturities are refinanced. |
| Asset-specific funding | `$51,901` Financial Services borrowings and securitizations treated as operating | O1–O5 | Financing receivables and lease assets exist with their funding; debt and assets sourced [M3, M6]. |
| Other liabilities | Equipment and finance operating leases, pensions, deferred taxes, AP and accruals are operating | O1–O5 | Classification judgment based on their operating purpose; balances sourced [M3, M5]. |
| Tax rate | 24.0%; no material NOL shield | O1–O4 | FY2026 provision rate was 24.8%, while FY2027 guidance is 23–25%. FY2025–FY2023 provision rates were 20.1%, 22.7% and 22.1%; tax-loss and credit carryforwards are substantially valuation-allowanced [M3–M5]. Historical cash-tax ratios were higher, but the required owner-cash-flow definition begins with normalized net income rather than CFO. |
| Corporate and other pretax | 1.09% of revenue before industrial interest | O1–O4 | Judgment calibrated to FY2026 segment reconciliation after removing industrial interest and proxy income on excess cash [M3]. |
| SBC | Remains inside operating costs; no addback | O1–O4 | FY2026 SBC was `$163`; sourced [M3]. Forecast margins include continuing compensation dilution economically even though shares are held constant. |
| One-offs | No repeat of FY2026 tariff recovery; pension settlement excluded from normalized NI | O1–O4 | FY2026 included `$383` tariff recovery; FY2027 guidance includes a `$250–$400` noncash pension-settlement charge [M3, M4]. |
| Gross-margin bridge | Gross margin equals equipment operating margin plus R&D and SG&A ratios less a 0.63% net operating-income residual | O1–O4 | FY2026 equipment gross margin was approximately 26.45%, R&D 5.72% and SG&A 9.20% of equipment sales; derived from [M3]. |
| R&D / SG&A | O1: 5.7%/9.0% to 5.0%/7.7%; O2: 5.7%/9.0% to 5.2%/8.0%; O3: 5.9%/9.5% to 5.8%/9.0%; O4 peaks at 7.0%/12.0%, then 5.5%/8.5% | O1–O4 | Judgment reflecting platform scale, normal cycle, defensive duplication, or stress under-utilization. Deere plans continuing R&D and capex [M4]; open-stack competition is supported by [M9, M13, M14]. |
| Capex / D&A | O1: 3.5%/3.2% of equipment revenue, ending 3.2%/3.0%; O2: 3.2%/3.25%, ending 3.0%/3.0%; O3: 3.4%/3.25%, ending 2.8%/2.8%; O4 capex trough 1.7%, ending 2.8%/2.8% | O1–O4 | Historical equipment capex ratios were 2.76%, 3.49% and approximately 3.8% in FY2026–FY2024; D&A ratios were 3.31%, 3.29% and approximately 2.9% [M3, M5]. |
| Working-capital investment | O1: 1.0% to 0.4% of equipment revenue; O2: 0.9% to 0.3%; O3: 1.2% to 0.5%; O4 releases 1.0%, 1.5% and 0.8% in P1–P3, ending at 0.3% investment | O1–O4 | Judgment anchored to historical cash uses of `$382`, `$846` and `$431` in FY2026–FY2024 [M3, M5]. |
| Acquisitions | O1 `$350` declining to `$150`; O2 `$150` declining to `$100`; O3 `$250` declining to `$100`; O4 zero in P1–P3, then `$50–$75` | O1–O4 | Judgment anchored to FY2026/FY2025/FY2024 cash acquisitions of `$455/$101/$82`; FY2026 included Tenna for `$439` [M3, M5]. |
| FS required equity | Actual `$7,077`, or 1.286 times FS revenue. O1 ratio falls 1.27 to 1.15; O2 holds 1.286; O3 rises 1.30 to 1.35; O4 rises to 1.92 during stress and ends 1.35 | O1–O4 | Actual ratio derived from [M3]. Forecast ratios are judgments about efficiency, promotion, credit risk and retained capital. |
| Net borrowing | O1–O3 borrow `L × net investment`; O4 provides zero incremental funding P1–P3, 50% of policy P4–P5 and normal policy thereafter | O1–O4 | O1–O3 follow the stipulated capital structure. O4 reflects the outcome’s funding constraint; current investment-grade ratings and facilities are contrary evidence [M4, M6]. |
| O1 revenue and margin | P10 revenue `$74.2bn`; total segment margin 16.6% | O1 | Judgment requiring observable lifecycle monetization and stronger retention/pricing. Deere’s connected assets establish reach but not monetization; Caterpillar is the positive lifecycle-services precedent [M10–M12]. |
| O2 revenue and margin | P10 revenue `$65.3bn`; total segment margin 14.4% | O2 | Judgment based on guidance midpoints, historical cyclicality and ordinary replacement demand [M3, M4, M15]. |
| O3 revenue and margin | P10 revenue `$55.0bn`; total segment margin 10.9% | O3 | Judgment reflecting repair access and mixed-fleet competition while scale and dealer support survive [M9, M13, M14]. |
| O4 revenue and margin | Revenue trough `$37.1bn`; P10 `$48.4bn`; margin trough 4.9%, P10 12.6% | O4 | Judgment conditional on the defined finance feedback loop. Current stable ratings and liquidity argue against this outcome, while recent spread and provision pressure establish the channel [M3, M6]. |
| Terminal growth | O1 3.0%; O2 2.5%; O3 1.5%; O4 2.0% | O1–O4 | Judgment. FOMC longer-run median real GDP and PCE inflation are each 2.0%; CBO’s two-thirds 2036 nominal-growth range is 2.7–5.1%. Deere’s mature, cyclical paths are kept at or below the bottom of broad nominal-economic growth except O1’s platform case [M7, M8]. |
| Return on new capital `R` | O1 14.0%; O2 12.0%; O3 10.5%; O4 10.0% | O1–O4 | Judgment benchmarked below Deere’s derived FY2026 ROIC of 15.64%. Each outcome retains at least a company-wide dealer/scale moat beyond period 10; O1 also retains the platform moat. |
| Derived FY2026 ROIC | 15.64% | Benchmark | NOPAT `$5,069.5` divided by average invested capital `$32,404`: FY2025 IC `$30,570`, FY2026 IC `$34,238`. Derived, not a Deere-reported measure [M3, M5]. |
| Terminal reinvestment | `g/R`: O1 21.43%, O2 20.83%, O3 14.29%, O4 20.00% of period-11 NOPAT | O1–O4 | Derived directly from the stipulated terminal formula. |
| O5 recoveries | 100% cash; 70% receivables; 50% leases; 40% inventory; 35% PP&E; 0% goodwill, retirement and deferred tax assets; 10% other | O5 | Judgment conditional on extreme distress; book balances sourced [M3]. No close Deere restructuring comparable exists. |

## Limitations and evidence disagreements

- FY2026 figures are from an unaudited earnings-release exhibit because Deere had not filed its FY2026 Form 10-K. FY2025 comparisons are audited.
- The 270.6 million denominator is the fourth-quarter diluted average, not a November 26 point-in-time fully diluted count.
- Deere does not disclose segment unit volumes, average prices, paid software revenue, attachment rates or customer lifetime economics. The model therefore uses segment revenue and margin paths.
- The compact balance sheet balances, but its `$20,821 million` opening residual is not a full GAAP line-by-line forecast.
- Financial Services capital is modeled from revenue because forecast portfolio balances, regulatory capital and rating-agency capital are not disclosed.
- The tax forecast uses the provision rate. Historical cash taxes were higher, and the timing difference is not separately forecast.
- The `$2,000 million` operating/unavailable cash reserve is a judgment. Deere does not disclose valuation-date trapped cash by jurisdiction.
- O4 preserves Financial Services equity during the stress period. Immediate release would raise O4’s value, but would conflict with the outcome’s need to repair ratings and funding access.
- O5’s asset haircuts and creditor priority are necessarily judgmental. A formal restructuring appraisal would require loan-level collateral, guarantees, secured-creditor priority and legal-entity cash data.
- Present-value terminal contributions are `$54.5bn`, `$38.7bn`, `$22.4bn` and `$23.2bn` for O1–O4. Long-duration assumptions therefore remain material despite the ten-period forecast.
- No stock price, analyst estimate, target price or reverse DCF was used.

## Source ledger

All sources were retrieved November 26, 2026.

- **M1 — U.S. Department of the Treasury**, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 2026 table, November 25 row, 10-year column.
- **M2 — Aswath Damodaran, NYU Stern**, [Damodaran Online Home Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP (FCFE),” November 1, 2026 entry, trailing 12-month adjusted payout.
- **M3 — Deere & Company/SEC**, [“Deere Reports Net Income of $1.051 Billion for Fourth Quarter, $4.860 Billion for Fiscal Year,” Exhibit 99.1 to Form 8-K](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), November 25, 2026; company outlook and pension charge, release pp.1–4/HTML lines 25–144; segment results and reconciliation, pp.4–6/lines 203–229; share counts, lines 271–279; cash flow and acquisitions, lines 370–424 and 689–731; income statement and balance sheet, lines 531–643.
- **M4 — Deere & Company**, [4Q 2026 Earnings Call slides](https://s22.q4cdn.com/253594569/files/content_files/DE-4Q26-Earnings-Call-Slides.pdf), November 25, 2026; PPA bridge p.5, industry outlook p.7, segment guidance pp.8–13, R&D/capex p.14, retail and inventories pp.16–17, cash priorities and rating p.18.
- **M5 — Deere & Company/SEC**, [2025 Annual Report and Form 10-K](https://www.sec.gov/Archives/edgar/data/315189/000110465926003627/de-20251102xars.pdf), fiscal year ended November 2, 2025; financial statements and cash flow pp.46–61; Income Taxes note; D&A, capitalized software, acquisitions, pension and lease notes.
- **M6 — Deere & Company/SEC**, [Form 10-Q for quarter ended August 2, 2026](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm), filed August 27, 2026; Note 4 financing receivables; Notes 13 and 15 debt and maturities; MD&A “Liquidity and Capital Resources,” unused credit lines, covenants and debt ratings.
- **M7 — Federal Reserve**, [September 16, 2026 FOMC projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Figure 1, real GDP and PCE inflation rows.
- **M8 — Congressional Budget Office**, [The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/62105), “Quantifying the Uncertainty of CBO’s Projections,” Figure 2-8 and accompanying text.
- **M9 — Federal Trade Commission**, [“FTC, States Secure Settlement with Deere & Company, Advancing Farmers’ Right to Repair”](https://www.ftc.gov/news-events/news/press-releases/2026/07/ftc-states-secure-settlement-deere-company-advancing-farmers-right-repair), July 2026; opening two paragraphs and ten-year equivalent-access requirement.
- **M10 — Deere & Company**, [2024 Sustainability Disclosures and Metrics Report](https://www.deere.com/assets/pdfs/common/our-company/sustainability/data-book-2024.pdf), connected-machine and engaged-acre table p.8; definitions and roadmap pp.20 and 39.
- **M11 — John Deere**, [John Deere Operations Center](https://www.deere.com/en-us/products-solutions/technology-solutions/precision-ag-technology/operations-center), “Manage Your Farm Operations,” “Data is Fuel” and “Connected Partners.”
- **M12 — Caterpillar Inc.**, [2025 Annual Report segment highlights](https://www.caterpillar.com/en/investors/reports/annual-report/segment-highlights.html), “Offering solutions—not just equipment” and “Modernizing Jobsites.”
- **M13 — AGCO Corporation**, [2025 Sustainability Impact Report](https://www.agcocorp.com/content/dam/public/agco-corp-v2/en/sustainability/sustainability-impact-report-2025.pdf), pp.15–16, precision revenue, mixed-fleet retrofit, dealer expansion and autonomy.
- **M14 — CNH Industrial N.V.**, [2025 Annual Report](https://www.cnh.com/-/media/CNHi/cnhicorporate/Investor-relation/financial_information/annual_reports/2025/CNH_IFRS_Annual_Report_2025---Final-version.pdf), Business Overview pp.24–26, precision distribution, retrofit products, pricing and parts/service.
- **M15 — USDA Economic Research Service**, [Farm Sector Income Forecast](https://www.ers.usda.gov/topics/farm-economy/farm-sector-income-finances/farm-sector-income-forecast), updated September 3, 2026; farm income, government payments and production-expense sections.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | 16.6% | Paid lifecycle engagement, pricing for workflow value, manufacturing scale and lower SG&A intensity while R&D remains 5.0% of equipment revenue | Structural dealer/service, scale and finance moats plus structural integrated platform | 14.0% | Below Deere’s derived FY2026 ROIC of 15.64%; Caterpillar provides a lifecycle-services precedent |
| O2 | 14.4% | Normalized utilization, ordinary price/cost recovery and continued product investment without separate platform economics | Structural dealer/service, scale and finance | 12.0% | Below derived FY2026 ROIC; reflects a mature cyclical incumbent |
| O3 | 10.9% | Lower pricing and aftermarket capture, high defensive R&D and weaker utilization | Weakened but surviving dealer, scale and finance moats; integrated technology moat fails | 10.5% | Modestly above 9.26% `r`, far below derived FY2026 ROIC |
| O4 | 12.6% | Finance repair, restored market access and utilization, but below O1/O2 economics | Dealer and scale survive recapitalization; finance ceases to be a stress transmitter | 10.0% | Only 74 basis points above `r`, reflecting impaired but surviving structural moats |

## Sensitivities

“Base minus/plus 100 bp” means `r = 8.26%/10.26%`; `R` remains fixed. The no-borrowing case sets forecast and terminal net borrowing to zero and recomputes interest. Pre-fade ratios are period 5 for O1–O3 and period 6 for O4.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $437.43 | $317.87 | $349.96 | $352.80 |
| O2 | $339.22 | $256.11 | $279.16 | $290.52 |
| O3 | $216.68 | $171.02 | $184.39 | $191.30 |
| O4 | $204.70 | $156.68 | $171.39 | $165.80 |
| O5 | N/A—recovery waterfall | N/A—recovery waterfall | N/A—recovery waterfall | N/A—recovery waterfall |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform leadership | 0.25 | $368.12 |
| O2 | Cyclical incumbent | 0.50 | $291.58 |
| O3 | Open-stack erosion | 0.15 | $190.93 |
| O4 | Finance retrenchment | 0.08 | $177.38 |
| O5 | Severe restructuring | 0.02 | $0.00 |
| **Weighted** | **Probability-weighted fair value** | **1.00** | **$280.65** |