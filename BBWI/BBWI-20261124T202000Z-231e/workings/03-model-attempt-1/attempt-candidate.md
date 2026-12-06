**Constants —** `r = 9.33% = 4.92%` nominal 10-year Treasury par yield dated 2026-11-23 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/23/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` implied U.S. ERP dated 2026-11-01, trailing 12 months with adjusted payout ([Damodaran, ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026”); valuation date `2026-11-24` from the America/Chicago shell clock; diluted shares `202.000m`; excess assets `$250.5750482m`; `L = 77.5449102%`; units are USD millions except per-share amounts, growth rates, and ratios. All online sources were retrieved November 24, 2026.

# BBWI outcome valuation model

Figures labeled “sourced” come directly from the cited record, “derived” are arithmetic from sourced or stated inputs, and “judgment” are forecast assumptions. The reproducible calculation is [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261124T202000Z-231e/workings/03-model-dcf.ps1>). It uses `[decimal]` arithmetic and repeated division for discount factors. Its control calculation produces `1 / 1.10 / 1.10 = 0.826446280991735537`.

The three going-concern values are $49.44, $24.75, and $6.49 per share. Restructuring recovery is zero. Using the weigh stage’s unchanged probabilities, the probability-weighted model indication is **$26.35 per share**.

## Outcome 1 — Relevance renewal

Period 1 combines:

- Q4 FY2026 channel revenue of $2,621.839m, a derived 3.75% decline from Q4 FY2025 and effectively management’s guidance midpoint.
- The first 39 weeks of FY2027, with judged growth of 1.5% in stores, 5.0% in direct, and 15.0% in international/other against YTD FY2026.

The result is $7,224.5m period-1 revenue, rather than extrapolating the TTM run rate. Revenue then grows through product relevance, digital acquisition, and international/wholesale expansion. Operating margin recovers after the nonrecurring FY2026 benefits roll out.

### Revenue and income schedule

| P | End date | Stores | Direct | Intl./other | Revenue | Growth | EBIT margin | EBIT | SBC in EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 5,351.5 | 1,454.2 | 418.9 | 7,224.5 | 0.4% | 13.0% | 939.2 | 28.9 | 227.3 | 185.1 | 526.8 |
| 2 | 2028-11-24 | 5,458.5 | 1,541.4 | 469.1 | 7,469.0 | 3.4% | 13.8% | 1,030.7 | 29.9 | 230.6 | 208.0 | 592.1 |
| 3 | 2029-11-24 | 5,595.0 | 1,626.2 | 516.0 | 7,737.2 | 3.6% | 14.5% | 1,121.9 | 30.9 | 232.3 | 231.3 | 658.3 |
| 4 | 2030-11-24 | 5,751.6 | 1,707.5 | 557.3 | 8,016.4 | 3.6% | 15.0% | 1,202.5 | 32.1 | 234.2 | 251.7 | 716.5 |
| 5 | 2031-11-24 | 5,912.7 | 1,784.3 | 596.3 | 8,293.3 | 3.5% | 15.4% | 1,277.2 | 33.2 | 235.5 | 270.8 | 770.9 |
| 6 | 2032-11-24 | 6,072.3 | 1,855.7 | 632.1 | 8,560.1 | 3.2% | 15.5% | 1,326.8 | 34.2 | 236.0 | 283.6 | 807.2 |
| 7 | 2033-11-24 | 6,230.2 | 1,920.6 | 663.7 | 8,814.6 | 3.0% | 15.5% | 1,366.3 | 35.3 | 236.4 | 293.8 | 836.1 |
| 8 | 2034-11-24 | 6,386.0 | 1,978.3 | 690.3 | 9,054.5 | 2.7% | 15.3% | 1,385.3 | 36.2 | 236.6 | 298.7 | 850.0 |
| 9 | 2035-11-24 | 6,545.6 | 2,031.7 | 711.0 | 9,288.2 | 2.6% | 15.1% | 1,402.5 | 37.2 | 236.7 | 303.1 | 862.7 |
| 10 | 2036-11-24 | 6,709.2 | 2,082.5 | 728.7 | 9,520.4 | 2.5% | 15.0% | 1,428.1 | 38.1 | 236.5 | 309.8 | 881.7 |

SBC is a memorandum disclosure of the expense embedded in EBIT; it is never added back.

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Net borrowing | Owner cash flow | Ending debt | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 238.4 | 238.4 | 64.5 | 50.0 | 512.3 | 3,417.0 | 0.914662 | 468.6 |
| 2 | 242.7 | 253.9 | 19.8 | 24.1 | 585.1 | 3,441.1 | 0.836607 | 489.5 |
| 3 | 247.6 | 263.1 | 21.4 | 28.6 | 650.0 | 3,469.6 | 0.765212 | 497.4 |
| 4 | 254.9 | 264.5 | 14.7 | 18.9 | 711.0 | 3,488.5 | 0.699911 | 497.7 |
| 5 | 262.1 | 265.4 | 6.9 | 7.9 | 768.6 | 3,496.5 | 0.640182 | 492.0 |
| 6 | 268.8 | 269.6 | 6.7 | 5.8 | 805.5 | 3,502.3 | 0.585550 | 471.7 |
| 7 | 275.0 | 273.3 | 6.4 | 3.6 | 835.1 | 3,505.9 | 0.535580 | 447.2 |
| 8 | 280.7 | 276.2 | 6.0 | 1.1 | 849.7 | 3,507.0 | 0.489875 | 416.2 |
| 9 | 287.9 | 278.6 | 5.8 | (2.7) | 863.5 | 3,504.3 | 0.448070 | 386.9 |
| 10 | 295.1 | 285.6 | 5.8 | (2.9) | 882.6 | 3,501.4 | 0.409833 | 361.7 |

### Operating balance sheet

NWC is a memorandum amount within gross operating assets and liabilities. “Other operating assets” includes receivables, inventory, other current assets, lease assets, goodwill, trade name, and other operating assets. Equity is the balancing claim, not a separate valuation input.

| P | Operating cash | NWC memo | Net PPE | Other operating assets | Operating assets | Operating liabilities | Debt | Equity plug | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 144.5 | 144.5 | 1,103.0 | 3,541.8 | 4,789.2 | 2,756.9 | 3,417.0 | (1,384.7) | 0.0 |
| 2 | 149.4 | 164.3 | 1,114.2 | 3,597.5 | 4,861.0 | 2,798.0 | 3,441.1 | (1,378.0) | 0.0 |
| 3 | 154.7 | 185.7 | 1,129.7 | 3,659.5 | 4,943.9 | 2,844.3 | 3,469.6 | (1,370.0) | 0.0 |
| 4 | 160.3 | 200.4 | 1,139.3 | 3,738.9 | 5,038.5 | 2,914.8 | 3,488.5 | (1,364.9) | 0.0 |
| 5 | 165.9 | 207.3 | 1,142.6 | 3,824.0 | 5,132.5 | 2,998.9 | 3,496.5 | (1,362.9) | 0.0 |
| 6 | 171.2 | 214.0 | 1,143.5 | 3,921.5 | 5,236.2 | 3,095.4 | 3,502.3 | (1,361.5) | 0.0 |
| 7 | 176.3 | 220.4 | 1,141.7 | 4,014.5 | 5,332.5 | 3,187.4 | 3,505.9 | (1,360.8) | 0.0 |
| 8 | 181.1 | 226.4 | 1,137.2 | 4,102.2 | 5,420.5 | 3,274.2 | 3,507.0 | (1,360.7) | 0.0 |
| 9 | 185.8 | 232.2 | 1,127.9 | 4,187.6 | 5,501.3 | 3,358.7 | 3,504.3 | (1,361.7) | 0.0 |
| 10 | 190.4 | 238.0 | 1,118.4 | 4,272.5 | 5,581.3 | 3,442.7 | 3,501.4 | (1,362.8) | 0.0 |

Period 11 revenue is $9,758.5m; EBIT is $1,463.8m; NOPAT is $1,083.2m; net income is $908.3m. With `g = 2.50%`, `R = 15.00%`, and period-11 reinvestment of $180.5m, or 16.67% of NOPAT, period-11 owner cash flow is $867.8m. Terminal value is $12,705.0m and its present value is $5,206.9m.

Explicit-period PV of $4,529.0m plus terminal PV of $5,206.9m and excess assets of $250.575m gives equity value of approximately $9,986.5m, or **$49.44 per share**. The unfloored value is also $49.44.

## Outcome 2 — Managed maturity

Period 1 uses the same Q4 FY2026 guidance midpoint, followed by judged first-39-week FY2027 changes of negative 2.5% in stores, positive 3.0% in direct, and positive 10.0% in international/other. Store contraction gradually stabilizes; faster channels offset part of the pressure without creating a moat.

### Revenue and income schedule

| P | End date | Stores | Direct | Intl./other | Revenue | Growth | EBIT margin | EBIT | SBC in EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 5,217.0 | 1,437.6 | 404.9 | 7,059.5 | (1.9%) | 12.0% | 847.1 | 28.2 | 244.1 | 156.8 | 446.2 |
| 2 | 2028-11-24 | 5,138.7 | 1,495.1 | 437.3 | 7,071.1 | 0.2% | 12.0% | 848.5 | 28.3 | 250.3 | 155.5 | 442.7 |
| 3 | 2029-11-24 | 5,087.3 | 1,547.4 | 467.9 | 7,102.7 | 0.4% | 11.8% | 838.1 | 28.4 | 251.3 | 152.6 | 434.2 |
| 4 | 2030-11-24 | 5,061.9 | 1,593.9 | 496.0 | 7,151.7 | 0.7% | 11.5% | 822.4 | 28.6 | 252.6 | 148.2 | 421.7 |
| 5 | 2031-11-24 | 5,061.9 | 1,638.5 | 520.8 | 7,221.2 | 1.0% | 11.2% | 808.8 | 28.9 | 251.9 | 144.8 | 412.1 |
| 6 | 2032-11-24 | 5,087.2 | 1,679.5 | 541.6 | 7,308.3 | 1.2% | 11.0% | 803.9 | 29.2 | 251.2 | 143.7 | 409.0 |
| 7 | 2033-11-24 | 5,138.1 | 1,718.1 | 557.9 | 7,414.0 | 1.4% | 10.7% | 793.3 | 29.7 | 250.7 | 141.1 | 401.5 |
| 8 | 2034-11-24 | 5,215.1 | 1,755.9 | 571.8 | 7,542.8 | 1.7% | 10.4% | 784.5 | 30.2 | 250.4 | 138.9 | 395.2 |
| 9 | 2035-11-24 | 5,309.0 | 1,792.8 | 584.4 | 7,686.2 | 1.9% | 10.2% | 784.0 | 30.7 | 250.1 | 138.8 | 395.0 |
| 10 | 2036-11-24 | 5,415.2 | 1,828.6 | 596.1 | 7,839.9 | 2.0% | 10.0% | 784.0 | 31.4 | 250.0 | 138.8 | 395.1 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Net borrowing | Owner cash flow | Ending debt | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 233.0 | 211.8 | 131.8 | 85.8 | 421.4 | 3,452.8 | 0.914662 | 385.4 |
| 2 | 229.8 | 212.1 | 35.7 | 14.0 | 438.6 | 3,466.7 | 0.836607 | 367.0 |
| 3 | 227.3 | 213.1 | 36.6 | 17.4 | 429.2 | 3,484.1 | 0.765212 | 328.4 |
| 4 | 225.3 | 211.0 | 2.0 | (9.6) | 424.5 | 3,474.6 | 0.699911 | 297.1 |
| 5 | 223.9 | 209.4 | 2.8 | (9.0) | 414.7 | 3,465.5 | 0.640182 | 265.5 |
| 6 | 222.9 | 210.5 | 3.5 | (6.9) | 411.0 | 3,458.6 | 0.585550 | 240.6 |
| 7 | 222.4 | 211.3 | 4.2 | (5.3) | 403.0 | 3,453.2 | 0.535580 | 215.9 |
| 8 | 222.5 | 213.5 | 5.2 | (3.0) | 396.1 | 3,450.2 | 0.489875 | 194.0 |
| 9 | 222.9 | 215.2 | 5.7 | (1.5) | 395.5 | 3,448.7 | 0.448070 | 177.2 |
| 10 | 227.4 | 219.5 | 6.1 | (1.3) | 395.5 | 3,447.4 | 0.409833 | 162.1 |

### Operating balance sheet

| P | Operating cash | NWC memo | Net PPE | Other operating assets | Operating assets | Operating liabilities | Debt | Equity plug | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 141.2 | 211.8 | 1,081.8 | 3,500.1 | 4,723.2 | 2,644.5 | 3,452.8 | (1,374.2) | 0.0 |
| 2 | 141.4 | 247.5 | 1,064.1 | 3,504.6 | 4,710.2 | 2,613.5 | 3,466.7 | (1,370.1) | 0.0 |
| 3 | 142.1 | 284.1 | 1,049.9 | 3,502.5 | 4,694.5 | 2,575.5 | 3,484.1 | (1,365.1) | 0.0 |
| 4 | 143.0 | 286.1 | 1,035.6 | 3,514.1 | 4,692.7 | 2,586.1 | 3,474.6 | (1,367.9) | 0.0 |
| 5 | 144.4 | 288.8 | 1,021.2 | 3,526.0 | 4,691.7 | 2,596.8 | 3,465.5 | (1,370.6) | 0.0 |
| 6 | 146.2 | 292.3 | 1,008.8 | 3,544.4 | 4,699.3 | 2,613.5 | 3,458.6 | (1,372.8) | 0.0 |
| 7 | 148.3 | 296.6 | 997.6 | 3,576.8 | 4,722.7 | 2,643.9 | 3,453.2 | (1,374.4) | 0.0 |
| 8 | 150.9 | 301.7 | 988.6 | 3,625.2 | 4,764.6 | 2,689.8 | 3,450.2 | (1,375.4) | 0.0 |
| 9 | 153.7 | 307.4 | 980.9 | 3,679.0 | 4,813.6 | 2,741.0 | 3,448.7 | (1,376.0) | 0.0 |
| 10 | 156.8 | 313.6 | 973.1 | 3,736.7 | 4,866.6 | 2,795.8 | 3,447.4 | (1,376.6) | 0.0 |

Period 11 revenue is $7,996.7m; EBIT is $799.7m; NOPAT is $591.8m; net income is $406.8m. There is no persistent moat, so `R = r = 9.33%`. With `g = 2.00%`, period-11 reinvestment is $126.8m, or 21.44% of NOPAT. Owner cash flow is $378.3m; terminal value is $5,161.2m and its present value is $2,115.2m.

Explicit-period PV of $2,633.2m plus terminal PV of $2,115.2m and excess assets of $250.575m gives approximately $4,999.0m of equity value, or **$24.75 per share**. The unfloored value is also $24.75.

## Outcome 3 — Promotion spiral

Period 1 again uses the common Q4 FY2026 midpoint, followed by judged first-39-week FY2027 changes of negative 7.0% in stores, zero in direct, and positive 3.0% in international/other. Store revenue keeps contracting before reaching zero nominal growth; promotion, markdowns, and customer-acquisition spending reduce operating margin.

### Revenue and income schedule

| P | End date | Stores | Direct | Intl./other | Revenue | Growth | EBIT margin | EBIT | SBC in EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 5,065.6 | 1,412.8 | 385.4 | 6,863.8 | (4.6%) | 10.0% | 686.4 | 27.5 | 286.2 | 104.0 | 296.1 |
| 2 | 2028-11-24 | 4,812.3 | 1,398.7 | 393.1 | 6,604.1 | (3.8%) | 9.0% | 594.4 | 26.4 | 300.8 | 76.3 | 217.2 |
| 3 | 2029-11-24 | 4,619.8 | 1,398.7 | 400.9 | 6,419.5 | (2.8%) | 8.0% | 513.6 | 25.7 | 301.7 | 55.1 | 156.8 |
| 4 | 2030-11-24 | 4,481.3 | 1,405.7 | 407.0 | 6,293.9 | (2.0%) | 7.0% | 440.6 | 25.2 | 302.7 | 35.9 | 102.0 |
| 5 | 2031-11-24 | 4,391.6 | 1,419.7 | 411.0 | 6,222.4 | (1.1%) | 6.5% | 404.5 | 24.9 | 299.8 | 27.2 | 77.4 |
| 6 | 2032-11-24 | 4,325.8 | 1,433.9 | 413.1 | 6,172.8 | (0.8%) | 6.0% | 370.4 | 24.7 | 295.4 | 19.5 | 55.5 |
| 7 | 2033-11-24 | 4,282.5 | 1,448.3 | 413.1 | 6,143.8 | (0.5%) | 5.8% | 356.3 | 24.6 | 291.5 | 16.9 | 48.0 |
| 8 | 2034-11-24 | 4,261.1 | 1,455.5 | 413.1 | 6,129.7 | (0.2%) | 5.8% | 355.5 | 24.5 | 290.2 | 17.0 | 48.4 |
| 9 | 2035-11-24 | 4,261.1 | 1,455.5 | 413.1 | 6,129.7 | 0.0% | 5.9% | 361.7 | 24.5 | 289.3 | 18.8 | 53.5 |
| 10 | 2036-11-24 | 4,261.1 | 1,455.5 | 413.1 | 6,129.7 | 0.0% | 6.0% | 367.8 | 24.5 | 288.9 | 20.5 | 58.4 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Net borrowing | Owner cash flow | Ending debt | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 226.5 | 185.3 | 263.2 | 172.2 | 246.3 | 3,539.2 | 0.914662 | 225.3 |
| 2 | 211.3 | 171.7 | 53.1 | 10.4 | 214.2 | 3,549.6 | 0.836607 | 179.2 |
| 3 | 199.0 | 160.5 | 53.1 | 11.3 | 153.5 | 3,560.9 | 0.765212 | 117.4 |
| 4 | 188.8 | 154.2 | (8.8) | (33.7) | 111.8 | 3,527.2 | 0.699911 | 78.2 |
| 5 | 180.4 | 149.3 | (36.1) | (52.1) | 92.5 | 3,475.1 | 0.640182 | 59.2 |
| 6 | 172.8 | 148.1 | (34.1) | (45.6) | 68.7 | 3,429.5 | 0.585550 | 40.2 |
| 7 | 165.9 | 147.5 | (1.7) | (15.6) | 52.5 | 3,413.9 | 0.535580 | 28.1 |
| 8 | 159.4 | 147.1 | (0.9) | (10.2) | 51.3 | 3,403.7 | 0.489875 | 25.1 |
| 9 | 153.2 | 147.1 | 0.0 | (4.8) | 54.9 | 3,399.0 | 0.448070 | 24.6 |
| 10 | 153.2 | 147.1 | 0.0 | (4.8) | 59.7 | 3,394.2 | 0.409833 | 24.5 |

### Operating balance sheet

| P | Operating cash | NWC memo | Net PPE | Other operating assets | Operating assets | Operating liabilities | Debt | Equity plug | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 137.3 | 343.2 | 1,061.8 | 3,473.2 | 4,672.3 | 2,482.0 | 3,539.2 | (1,348.9) | 0.0 |
| 2 | 132.1 | 396.2 | 1,022.2 | 3,437.8 | 4,592.1 | 2,388.1 | 3,549.6 | (1,345.6) | 0.0 |
| 3 | 128.4 | 449.4 | 983.7 | 3,395.9 | 4,508.0 | 2,289.2 | 3,560.9 | (1,342.1) | 0.0 |
| 4 | 125.9 | 440.6 | 949.1 | 3,345.0 | 4,420.0 | 2,244.5 | 3,527.2 | (1,351.7) | 0.0 |
| 5 | 124.4 | 404.5 | 917.9 | 3,284.9 | 4,327.3 | 2,219.0 | 3,475.1 | (1,366.7) | 0.0 |
| 6 | 123.5 | 370.4 | 893.3 | 3,234.2 | 4,250.9 | 2,201.3 | 3,429.5 | (1,379.9) | 0.0 |
| 7 | 122.9 | 368.6 | 874.8 | 3,192.0 | 4,189.7 | 2,160.2 | 3,413.9 | (1,384.4) | 0.0 |
| 8 | 122.6 | 367.8 | 862.6 | 3,155.8 | 4,141.0 | 2,124.6 | 3,403.7 | (1,387.3) | 0.0 |
| 9 | 122.6 | 367.8 | 856.4 | 3,155.8 | 4,134.9 | 2,124.6 | 3,399.0 | (1,388.7) | 0.0 |
| 10 | 122.6 | 367.8 | 850.3 | 3,155.8 | 4,128.7 | 2,124.6 | 3,394.2 | (1,390.1) | 0.0 |

Period 11 revenue is $6,129.7m; EBIT is $367.8m; NOPAT is $272.2m; net income is $58.7m. There is no moat and `R = r = 9.33%`; `g = 0%`, so period-11 net investment is zero. Period-11 owner cash flow is $58.7m. Terminal value is $628.7m and its present value is $257.7m.

Explicit-period PV of $802.0m plus terminal PV of $257.7m and excess assets of $250.575m gives approximately $1,310.3m of equity value, or **$6.49 per share**. The unfloored value is also $6.49.

## Outcome 4 — Balance-sheet restructuring

This outcome is valued by common recovery rather than as a going concern.

| Recovery bridge | Amount |
|---|---:|
| Latest reported assets | 5,089 |
| Less reported liabilities | (6,198) |
| Less noncontrolling interest | (2) |
| Unfloored common residual | **(1,111)** |
| Unfloored value per diluted share | **$(5.50)** |
| Limited-liability floor | **$0.00** |

The bridge uses reported book values before restructuring costs or stressed asset haircuts. Thus it is already a generous boundary for common: reported assets do not cover liabilities, and liquidation discounts, professional fees, lease rejection claims, or inventory markdowns would worsen the deficiency. Common recovery is therefore **$0.00 per share**. [BBWI Q3 FY2026 Form 10-Q, consolidated balance sheet, p. 4](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

# Material assumptions

## Period 1 and channel revenue

BBWI reports one operating segment, so stores, direct, and international/other are revenue channels used as operating drivers, not GAAP reportable segments. Segment-level operating income is unavailable; company-level margins are therefore applied to consolidated revenue.

The Q4 FY2025 channel bases are derived as FY2025 less YTD FY2025: stores $2,053m, direct $580m, and international/other $91m. The common Q4 FY2026 judgments are negative 5.6%, positive 1.0%, and positive 7.7%, respectively, producing $2,621.839m. This is effectively management’s total Q4 guidance midpoint of a 3.75% decline from $2,724m. Management guided to a 5.5%–2.0% Q4 decline and a 3.4%–2.1% full-year decline. [BBWI, “Reports Third Quarter Results,” November 19, 2026, guidance section, lines 33–40](https://www.sec.gov/Archives/edgar/data/701985/000070198526000031/ex991bbwi-20263qearningsre.htm).

Subsequent annual channel-growth judgments are:

| ID | Stores, P2–P10 | Direct, P2–P10 | International/other, P2–P10 |
|---|---|---|---|
| 1 | 2.0%, 2.5%, 2.8%, 2.8%, 2.7%, 2.6%, 2.5%, 2.5%, 2.5% | 6.0%, 5.5%, 5.0%, 4.5%, 4.0%, 3.5%, 3.0%, 2.7%, 2.5% | 12.0%, 10.0%, 8.0%, 7.0%, 6.0%, 5.0%, 4.0%, 3.0%, 2.5% |
| 2 | (1.5%), (1.0%), (0.5%), 0%, 0.5%, 1.0%, 1.5%, 1.8%, 2.0% | 4.0%, 3.5%, 3.0%, 2.8%, 2.5%, 2.3%, 2.2%, 2.1%, 2.0% | 8.0%, 7.0%, 6.0%, 5.0%, 4.0%, 3.0%, 2.5%, 2.2%, 2.0% |
| 3 | (5.0%), (4.0%), (3.0%), (2.0%), (1.5%), (1.0%), (0.5%), 0%, 0% | (1.0%), 0%, 0.5%, 1.0%, 1.0%, 1.0%, 0.5%, 0%, 0% | 2.0%, 2.0%, 1.5%, 1.0%, 0.5%, 0%, 0%, 0%, 0% |

The source channel history is BBWI’s FY2025 revenue disaggregation and Q3 FY2026 Note 2. YTD FY2026 revenue was $3,363m stores, $827m direct, and $279m international/other. [BBWI Q3 FY2026 Form 10-Q, Note 2, pp. 9–10, lines 486–499](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

## Margins, one-offs, and SBC

The EBIT-margin paths are judgments tied to each outcome:

- ID 1: 13.0% in period 1, rising to 15.5%, then fading to 15.0%.
- ID 2: 12.0% in periods 1–2, fading to 10.0%.
- ID 3: 10.0% in period 1, falling to 5.8%, and stabilizing at 6.0%.

The model does not perpetuate the $88m interchange settlement, $80m IEEPA tariff refund, debt-extinguishment losses, tax-resolution benefit, or transformation adjustments. BBWI reported the $88m settlement, approximately $80m operating tariff refund, and $40m tax benefit in YTD FY2026. [BBWI Q3 FY2026 Form 10-Q, Notes, pp. 8–12, lines 451–468 and 597–602](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

SBC is modeled at 0.4% of revenue in every outcome, within EBIT and never added back. This approximates FY2025 SBC of $31m on $7,291m revenue and TTM SBC of approximately $23m. The 0.4% ratio is a judgment based on recent history. [BBWI FY2025 Form 10-K, consolidated cash flows and statements of income, pp. 45–47](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm).

## Tax

The model uses a 26.0% tax rate on positive pretax income in all outcomes. This compares with:

- FY2025 effective tax of 26.4%.
- FY2025 cash tax payments of $223m versus $882m pretax income, or 25.3%.
- A 21% federal rate plus 3.8% state/local and 1.6% foreign effects before smaller reconciling items.

[BBWI FY2025 Form 10-K, income-tax note, pp. 57–59, lines 2175–2230 and 2258–2265](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm).

BBWI reported $338m of loss-carryforward deferred tax assets, but $203m of total valuation allowances, and stated that some carryforwards were not more likely than not to be realized. No forecast tax benefit is therefore assigned to them. This may overstate tax if BBWI realizes currently reserved benefits. [BBWI FY2025 Form 10-K, income-tax note, pp. 57–58, lines 2235–2256](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm).

## Reinvestment

TTM depreciation and capex were approximately 3.34% and 3.03% of revenue. Management forecast FY2026 capital expenditures of $215m, approximately 3% of midpoint revenue. [BBWI Q3 FY2026 earnings release, forecasted cash flow, lines 299–303](https://www.sec.gov/Archives/edgar/data/701985/000070198526000031/ex991bbwi-20263qearningsre.htm).

The forecast ratios are judgments:

| ID | Capex/revenue | D&A/revenue | NWC/revenue |
|---|---|---|---|
| 1 | 3.3%–3.4% initially, fading to 3.0% | 3.3% initially, fading to 3.1% | 2.0% in P1, rising to 2.5% |
| 2 | 3.0% initially, fading to 2.8% | 3.3% initially, fading to 2.9% | 3.0% in P1, 3.5% in P2, then 4.0% |
| 3 | 2.7% initially, fading to 2.4% | 3.3% initially, fading to 2.5% | 5.0%, 6.0%, and 7.0% in P1–P3; eventually 6.0% |

Opening NWC is $80m, derived as receivables plus inventory plus other current operating assets less accounts payable and accrued liabilities. It includes $321m of supplier-finance obligations in accounts payable. The rising NWC ratios therefore impose a cash unwind rather than treating the recent payable increase as permanent free funding. BBWI states that supplier-finance balances were $321m at October 31, 2026, versus $115m at January 31, and classifies them in accounts payable and operating cash flow. [BBWI Q3 FY2026 Form 10-Q, supplier-finance disclosure, p. 8, lines 442–451](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

For context, Damodaran’s January 2026 U.S. Retail (Special Lines) data show 10.59% noncash working capital/revenue and 1.59% net capex/revenue. BBWI’s modeled NWC remains lower because of vendor terms, deferred revenue, and its historical working-capital structure. [Damodaran, “Cash Flow Drivers by Sector,” January 2026, heading and Retail (Special Lines) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/cfbasics.html).

Other reinvestment is zero because research identified no separately disclosed recurring acquisitions, purchased intangibles, or capitalized R&D investment. This is a limitation: internally expensed product-development and digital work remains in EBIT rather than being capitalized.

## Financing and interest

Funded debt was $3,367m at October 31, 2026. The face-value weighted coupon on the remaining notes is derived as 6.6702839%. BBWI’s reported YTD average borrowing rate was 7.0%. [BBWI Q3 FY2026 Form 10-Q, debt note, pp. 12–13, lines 610–645; MD&A, lines 952–959](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

Interest is charged on opening debt at judged refinancing rates of:

- ID 1: 6.75%.
- ID 2: 7.25%.
- ID 3: 8.50%.

Existing debt is assumed refinanced. Net borrowing equals `L × net investment`; when net investment is negative, the model repays debt.

GAAP equity is negative, making ordinary `debt / (debt + GAAP equity)` greater than 100% and unusable. The model therefore defines gross book invested capital as:

`$3,367m funded debt + $107m common stock + $793m paid-in capital + $73m AOCI + $2m NCI = $4,342m`.

Thus `L = 3,367 / 4,342 = 77.5449102%`. Accumulated deficits and treasury stock are excluded because they reflect prior losses and distributions rather than currently contributed funding. This is a judgmental financing proxy and a material limitation; it avoids both an impossible debt share and use of the market price. The source balances are in [BBWI Q3 FY2026 Form 10-Q, consolidated balance sheet, p. 4, lines 181–227](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

The ABL is asset-backed and therefore not treated as generic incremental financing. BBWI had no ABL borrowings and $741m reported availability; its borrowing base is principally receivables and inventory. [BBWI Q3 FY2026 Form 10-Q, debt note, pp. 12–13, lines 641–645](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

No shares are issued to cover shortfalls, and the research-stage diluted count of 202m remains constant even though spot outstanding shares were 197.824759m on November 13. The 202m figure is BBWI’s Q3 and YTD diluted weighted average. [BBWI Q3 FY2026 Form 10-Q, cover and Note 3, lines 60–63 and 505–514](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

## Liability classification and balance-sheet roll

Operating classifications are:

- Operating leases: operating, because rent is embedded in EBIT. Lease assets and liabilities roll at their latest revenue ratios.
- Supplier-finance payables: operating and netted within working capital because funding exists only with merchandise purchases.
- Deferred taxes and other long-term operating liabilities: operating.
- Funded senior notes: financing.
- No separately material pension obligation was identified.

Net PPE rolls as opening PPE plus capex less D&A. Receivables, other current assets, accrued liabilities, lease balances, and other operating assets/liabilities use latest seasonal revenue ratios. Inventory ratios vary by outcome, and accounts payable is solved so forecast NWC equals the stated target. Equity is the balancing item. This is a stylized operating balance sheet, not a forecast of legal retained earnings, and the persistent negative equity plug reflects BBWI’s historical repurchases and accumulated deficit.

## Excess assets and post-balance-sheet cash

Excess assets are derived as:

`$318m cash − $143.86m minimum operating cash − $39.5649518m declared dividend + $81m Easton held-for-sale assets + $35m other Easton investments = $250.5750482m`.

The 2.0%-of-revenue operating-cash requirement is a judgment. Easton assets are included at carrying value without an assumed sale premium, discount, or tax because no reliable transaction value was disclosed. BBWI states that held-for-sale Easton assets are recorded at the lower of carrying value or fair value less selling costs. [BBWI Q3 FY2026 Form 10-Q, balance sheet and Easton disclosure, pp. 4 and 8, lines 192–203 and 457–460](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

The dividend adjustment uses $0.20 multiplied by the November 13 spot share count. The dividend was declared November 6, was payable December 4, and had a November 20 record date, so it was a committed post-balance-sheet outflow by the valuation date. [BBWI, “Declares Cash Dividend,” November 6, 2026, lines 351–357](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-declares-cash-dividend-17).

No estimate is made for undisclosed holiday trading cash, repurchases, debt activity, or other cash movements between October 31 and November 24. Income on excess cash and Easton assets is excluded from forecast net income.

## Terminal growth, return on capital, and historical ROIC

Terminal growth is a judgment:

- ID 1: 2.50%.
- ID 2: 2.00%.
- ID 3: 0%.

Period-10 growth is 2.5%, 2.0%, and 0%, respectively, so each has converged to `g`.

Using the same gross funded-capital denominator as `L`, BBWI’s derived TTM ROIC is:

- 19.67% using reported TTM EBIT of $1,154m.
- 17.57% using normalized TTM EBIT of $1,031m after removing one-offs.

Damodaran’s January 2026 U.S. Retail (Special Lines) dataset shows 21.71% lease-adjusted after-tax ROIC and 24.98% normalized ten-year ROIC. [Damodaran, “Return on Capital by Sector,” January 2026, heading and Retail (Special Lines) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).

ID 1 receives `R = 15%`, above `r` but below BBWI’s normalized recent return and the specialty-retail benchmarks. This is justified only by that outcome’s premise that customer captivity, product know-how, and strategic omnichannel position remain durable. IDs 2 and 3 have no terminal moat, so `R = r`.

## Margin persistence benchmarks

BBWI’s reported operating margins were approximately 15.4% in FY2025 and 17.3% in FY2024 and FY2023. [BBWI FY2025 Form 10-K, consolidated statements of income, p. 44, lines 1603–1621](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm).

Relevant audited peer and sector observations are:

- Ulta Beauty reported a 12.4% FY2025 operating margin, down from 13.9% and 15.0% in the two prior years. [Ulta Beauty FY2025 Form 10-K, Item 7 operating results, lines 1243–1248](https://www.sec.gov/Archives/edgar/data/1403568/000110465926035243/ulta-20260131x10k.htm).
- Abercrombie & Fitch reported a 13.3% FY2025 GAAP operating margin and 12.5% adjusted margin, versus 15.0% in FY2024. [A&F FY2025 Form 10-K, Item 7, lines 1218–1245](https://www.sec.gov/Archives/edgar/data/1018840/000101884026000012/anf-20260131.htm).
- Damodaran’s special-lines retail benchmark is 7.73% unadjusted and 8.08% lease-adjusted pretax operating margin. [Damodaran, “Cash Flow Drivers by Sector,” Retail (Special Lines) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/cfbasics.html).

These support 15% only in the outcome where BBWI’s private-label economics and customer moat persist; 10% is between sector and stronger beauty/apparel peers; 6% is a judgment below the sector benchmark for a continuing promotional disadvantage.

# Required tables

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| 1 | 15.0% | BBWI FY2025 15.4%; Ulta FY2025 12.4%; A&F FY2024 15.0% | Customer captivity, proprietary product know-how, and strategic omnichannel position persist | 15.00% | BBWI normalized TTM funded-capital ROIC 17.57%; special-lines normalized ten-year ROIC 24.98% |
| 2 | 10.0% | Between special-lines retail 7.73% and Ulta 12.4% | None | 9.33% | None; set equal to `r` |
| 3 | 6.0% | Below special-lines retail 7.73%, reflecting persistent promotion and markdown pressure | None | 9.33% | None; set equal to `r` |

### Sensitivities

“Without new borrowing” prohibits positive incremental borrowing but retains debt repayment when modeled net investment is negative. Existing notes are still refinanced. “Ratios held” fixes operating margin, capex/revenue, D&A/revenue, and NWC/revenue at period-3—the last pre-fade year—from periods 4–10 and into the terminal calculation; revenue growth remains unchanged.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| 1 | $57.88 | $43.15 | $45.08 | $47.24 |
| 2 | $28.03 | $22.21 | $21.84 | $28.65 |
| 3 | $6.90 | $6.15 | $6.20 | $10.10 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Relevance renewal | 0.30 | $49.44 |
| 2 | Managed maturity | 0.40 | $24.75 |
| 3 | Promotion spiral | 0.25 | $6.49 |
| 4 | Balance-sheet restructuring | 0.05 | $0.00 |
|  | **Probability-weighted value** | **1.00** | **$26.35** |