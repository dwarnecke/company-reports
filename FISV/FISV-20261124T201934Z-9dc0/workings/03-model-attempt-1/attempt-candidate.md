**Constants —** `r = 9.32% = 4.91%` nominal 10-year Treasury par yield dated November 24, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/24/2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` implied U.S. ERP dated November 1, 2026, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums, line “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date `2026-11-24`; diluted shares `533.6m`; excess assets `$0`; financing leverage `L = 55.618238%`; units are USD millions except per-share values and percentages. All sources retrieved November 24, 2026.

The rerunnable decimal model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261124T201934Z-9dc0/workings/03-model-dcf.ps1). It discounts by repeated decimal division and balances every operating-capital roll to zero.

## Forecast conventions

- Periods end each November 24 from 2027 through 2036. Cash flow occurs at period end.
- Revenue is Merchant plus Financial adjusted revenue. Corporate postage reimbursements are excluded because they are pass-through revenue; Corporate and Other is modeled as a cost.
- Period 1 is 37/365 of estimated FY2026 plus 328/365 of each outcome’s FY2027 assumption. Estimated FY2026 segment revenue is $10,092 Merchant and $9,417 Financial, comprising nine-month actual revenue plus estimated Q4 revenue of $2,590 and $2,429. The resulting $19,509 total is 1.49% below FY2025 adjusted revenue and is consistent with management’s `(1)% to 0%` organic-revenue guidance and expected Q4 acceleration. The subsequent FY2027 figures are judgments required to distinguish the outcomes. [Fiserv, Q3 2026 earnings release, pp. 2 and 14](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).
- Normalized operating income excludes the $6.452 billion goodwill impairment and disposition gains, but includes acquired-intangible amortization, transformation and severance spending, and SBC. SBC is therefore never added back.
- “Borrowing” is `L × net investment`; a negative number is proportional debt repayment as amortizing acquired intangibles release capital.
- The balance-sheet schedule is an operating-capital roll, not a forecast of every GAAP caption. Settlement assets and obligations are netted, as are the asset-specific Latin American settlement lines.
- No post-September 30 balance-sheet movement could be verified. Management expected a $500 million Q4 repurchase, but the announcement did not establish that it had occurred by the valuation date. Shares therefore remain fixed and no cash adjustment is made. [Fiserv, Q3 release, pp. 2–3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm); [SEC Fiserv filing history](https://www.sec.gov/edgar/browse/?CIK=798354&owner=include).

## O1 — Service Recovery

Period 1 assumes Merchant and Financial revenue recover to FY2027 growth of 5% and 3%, respectively. Margin improvement reflects removal of elevated service-remediation costs, Project Elevate savings, and better mix. The company increased its Project Elevate savings target to $1 billion, but the timing and gross-to-net conversion remain uncertain. [Fiserv, Q3 release, pp. 1–2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

### Operating schedule

| P / end date | Merchant revenue | Financial revenue | Total revenue | Merchant OI | Financial OI | Corporate cost | EBIT | EBIT margin | Interest | Tax | NCI | Net income common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 10,545.4 | 9,670.9 | 20,216.3 | 3,058.2 | 3,723.3 | (2,324.9) | 4,456.6 | 22.04% | (1,321.1) | (595.7) | (10.1) | 2,529.6 |
| 2 / 2028-11-24 | 11,072.7 | 10,009.4 | 21,082.1 | 3,377.2 | 3,953.7 | (2,213.6) | 5,117.3 | 24.27% | (1,287.6) | (727.6) | (10.5) | 3,091.5 |
| 3 / 2029-11-24 | 11,604.2 | 10,359.7 | 21,963.9 | 3,655.3 | 4,175.0 | (2,152.5) | 5,677.8 | 25.85% | (1,258.0) | (839.8) | (11.0) | 3,569.0 |
| 4 / 2030-11-24 | 12,126.4 | 10,711.9 | 22,838.3 | 3,904.7 | 4,391.9 | (2,124.0) | 6,172.6 | 27.03% | (1,230.3) | (939.0) | (11.4) | 3,991.9 |
| 5 / 2031-11-24 | 12,635.7 | 11,054.7 | 23,690.4 | 4,144.5 | 4,587.7 | (2,108.4) | 6,623.8 | 27.96% | (1,203.9) | (1,029.8) | (11.8) | 4,378.2 |
| 6 / 2032-11-24 | 13,115.9 | 11,386.3 | 24,502.2 | 4,354.5 | 4,782.3 | (2,082.7) | 7,054.0 | 28.79% | (1,181.7) | (1,115.8) | (12.3) | 4,744.4 |
| 7 / 2033-11-24 | 13,574.9 | 11,705.1 | 25,280.1 | 4,547.6 | 4,951.3 | (2,073.0) | 7,425.9 | 29.37% | (1,163.9) | (1,189.8) | (12.6) | 5,059.6 |
| 8 / 2034-11-24 | 14,009.3 | 12,021.2 | 26,030.5 | 4,721.1 | 5,121.0 | (2,056.4) | 7,785.8 | 29.91% | (1,151.1) | (1,260.6) | (13.0) | 5,361.0 |
| 9 / 2035-11-24 | 14,415.6 | 12,333.7 | 26,749.3 | 4,886.9 | 5,278.8 | (2,059.7) | 8,106.0 | 30.30% | (1,140.0) | (1,323.6) | (13.4) | 5,629.1 |
| 10 / 2036-11-24 | 14,804.8 | 12,642.1 | 27,446.9 | 5,033.6 | 5,436.1 | (2,058.5) | 8,411.2 | 30.65% | (1,129.9) | (1,383.5) | (13.7) | 5,884.2 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,436.8 | (2,021.6) | (109.0) | (101.1) | (1,205.0) | (670.2) | 3,064.4 | 0.914746 | 2,803.2 |
| 2 | 3,373.1 | (2,108.2) | (97.3) | (105.4) | (1,062.2) | (590.8) | 3,562.9 | 0.836760 | 2,981.3 |
| 3 | 3,294.6 | (2,086.6) | (100.4) | (109.8) | (997.7) | (554.9) | 4,011.8 | 0.765422 | 3,070.8 |
| 4 | 3,197.4 | (2,055.4) | (78.7) | (114.2) | (949.0) | (527.8) | 4,413.1 | 0.700167 | 3,089.9 |
| 5 | 3,079.8 | (2,084.8) | (76.7) | (118.5) | (799.9) | (444.9) | 4,733.2 | 0.640475 | 3,031.5 |
| 6 | 2,940.3 | (2,107.2) | (73.1) | (122.5) | (637.5) | (354.6) | 5,027.3 | 0.585871 | 2,945.4 |
| 7 | 2,780.8 | (2,123.5) | (70.0) | (126.4) | (460.9) | (256.3) | 5,264.1 | 0.535923 | 2,821.2 |
| 8 | 2,733.2 | (2,134.5) | (67.5) | (130.2) | (401.0) | (223.0) | 5,539.0 | 0.490234 | 2,715.4 |
| 9 | 2,728.4 | (2,166.7) | (64.7) | (133.7) | (363.3) | (202.1) | 5,790.4 | 0.448439 | 2,596.6 |
| 10 | 2,744.7 | (2,195.8) | (62.8) | (137.2) | (348.9) | (194.1) | 6,039.0 | 0.410208 | 2,477.3 |

### Operating-balance-sheet roll

| P | Net depreciable assets | Operating WC | Other operating assets | Invested capital | Financing debt | Owner capital | Balance check |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,471.9 | 1,779.0 | 32,050.1 | 46,301.0 | 25,751.8 | 20,549.2 | 0.0 |
| 2 | 11,206.9 | 1,876.3 | 32,155.5 | 45,238.7 | 25,161.0 | 20,077.7 | 0.0 |
| 3 | 9,998.9 | 1,976.8 | 32,265.3 | 44,241.0 | 24,606.1 | 19,634.9 | 0.0 |
| 4 | 8,857.0 | 2,055.4 | 32,379.5 | 43,292.0 | 24,078.2 | 19,213.7 | 0.0 |
| 5 | 7,862.0 | 2,132.1 | 32,498.0 | 42,492.1 | 23,633.4 | 18,858.7 | 0.0 |
| 6 | 7,028.9 | 2,205.2 | 32,620.5 | 41,854.6 | 23,278.8 | 18,575.8 | 0.0 |
| 7 | 6,371.7 | 2,275.2 | 32,746.9 | 41,393.7 | 23,022.5 | 18,371.3 | 0.0 |
| 8 | 5,772.9 | 2,342.7 | 32,877.0 | 40,992.7 | 22,799.4 | 18,193.3 | 0.0 |
| 9 | 5,211.2 | 2,407.4 | 33,010.8 | 40,629.4 | 22,597.4 | 18,032.1 | 0.0 |
| 10 | 4,662.3 | 2,470.2 | 33,148.0 | 40,280.5 | 22,403.3 | 17,877.2 | 0.0 |

Period 11 has revenue of $28,133.1, EBIT of $8,621.5, NOPAT of $6,983.4, net income to common of $6,062.0, net investment of $1,158.5, net borrowing of $644.3 and owner cash flow of $5,547.8. With `g = 2.5%` and `R = 15.07%`, 16.5893% of period-11 NOPAT is reinvested.

PV of periods 1–10 is $28,532.5; terminal value is $81,346.8 and its PV is $33,369.1. Equity value is $61,901.5, or **$116.01 per share**. The unfloored value is also $116.01.

## O2 — Durable Plateau

This outcome assumes core account-processing captivity and scale survive, but remediation produces only modest revenue improvement and partial margin recovery. Merchant growth settles around 2%; Financial gradually reaches 2%.

### Operating schedule

| P / end date | Merchant revenue | Financial revenue | Total revenue | Merchant OI | Financial OI | Corporate cost | EBIT | EBIT margin | Interest | Tax | NCI | Net income common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 10,228.0 | 9,501.6 | 19,729.7 | 2,915.0 | 3,610.6 | (2,367.6) | 4,158.0 | 21.08% | (1,321.1) | (539.0) | (9.9) | 2,288.1 |
| 2 / 2028-11-24 | 10,432.6 | 9,644.1 | 20,076.7 | 3,025.5 | 3,713.0 | (2,268.7) | 4,469.8 | 22.26% | (1,282.1) | (605.7) | (10.0) | 2,572.0 |
| 3 / 2029-11-24 | 10,641.2 | 9,788.8 | 20,430.1 | 3,117.9 | 3,817.6 | (2,206.4) | 4,729.1 | 23.15% | (1,246.9) | (661.6) | (10.2) | 2,810.4 |
| 4 / 2030-11-24 | 10,854.1 | 9,945.4 | 20,799.5 | 3,202.0 | 3,898.6 | (2,163.1) | 4,937.4 | 23.74% | (1,216.2) | (707.0) | (10.4) | 3,003.8 |
| 5 / 2031-11-24 | 11,071.2 | 10,114.5 | 21,185.7 | 3,288.1 | 3,985.1 | (2,139.8) | 5,133.5 | 24.23% | (1,187.3) | (749.8) | (10.6) | 3,185.8 |
| 6 / 2032-11-24 | 11,292.6 | 10,296.6 | 21,589.1 | 3,365.2 | 4,077.4 | (2,115.7) | 5,326.9 | 24.67% | (1,160.2) | (791.7) | (10.8) | 3,364.2 |
| 7 / 2033-11-24 | 11,518.4 | 10,492.2 | 22,010.6 | 3,444.0 | 4,165.4 | (2,091.0) | 5,518.4 | 25.07% | (1,135.7) | (832.7) | (11.0) | 3,539.0 |
| 8 / 2034-11-24 | 11,748.8 | 10,702.0 | 22,450.8 | 3,524.6 | 4,259.4 | (2,087.9) | 5,696.1 | 25.37% | (1,113.7) | (870.7) | (11.2) | 3,700.5 |
| 9 / 2035-11-24 | 11,983.8 | 10,916.1 | 22,899.9 | 3,595.1 | 4,355.5 | (2,083.9) | 5,866.8 | 25.62% | (1,094.5) | (906.7) | (11.4) | 3,854.1 |
| 10 / 2036-11-24 | 12,223.4 | 11,134.4 | 23,357.9 | 3,667.0 | 4,453.8 | (2,102.2) | 6,018.6 | 25.77% | (1,078.1) | (938.7) | (11.7) | 3,990.2 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,354.0 | (1,874.3) | (26.8) | (49.3) | (1,403.6) | (780.7) | 2,911.0 | 0.914746 | 2,662.8 |
| 2 | 3,212.3 | (1,867.1) | (29.8) | (50.2) | (1,265.1) | (703.6) | 3,133.5 | 0.836760 | 2,622.0 |
| 3 | 3,064.5 | (1,879.6) | (30.4) | (51.1) | (1,103.5) | (613.7) | 3,300.1 | 0.765422 | 2,526.0 |
| 4 | 3,015.9 | (1,892.8) | (31.8) | (52.0) | (1,039.4) | (578.1) | 3,465.1 | 0.700167 | 2,426.1 |
| 5 | 2,966.0 | (1,906.7) | (33.2) | (53.0) | (973.1) | (541.2) | 3,617.7 | 0.640475 | 2,317.1 |
| 6 | 2,914.5 | (1,943.0) | (34.7) | (54.0) | (882.8) | (491.0) | 3,756.0 | 0.585871 | 2,200.5 |
| 7 | 2,861.4 | (1,981.0) | (36.2) | (55.0) | (789.2) | (438.9) | 3,889.2 | 0.535923 | 2,084.3 |
| 8 | 2,806.4 | (2,020.6) | (37.9) | (56.1) | (691.8) | (384.8) | 4,007.5 | 0.490234 | 1,964.6 |
| 9 | 2,748.0 | (2,061.0) | (38.6) | (57.2) | (591.1) | (328.8) | 4,116.4 | 0.448439 | 1,846.0 |
| 10 | 2,686.2 | (2,102.2) | (39.4) | (58.4) | (486.2) | (270.4) | 4,205.9 | 0.410208 | 1,725.3 |

### Operating-balance-sheet roll

| P | Net depreciable assets | Operating WC | Other operating assets | Invested capital | Financing debt | Owner capital | Balance check |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,407.3 | 1,696.8 | 31,998.3 | 46,102.4 | 25,641.3 | 20,461.0 | 0.0 |
| 2 | 11,062.1 | 1,726.6 | 32,048.5 | 44,837.2 | 24,937.7 | 19,899.6 | 0.0 |
| 3 | 9,877.2 | 1,757.0 | 32,099.6 | 43,733.8 | 24,324.0 | 19,409.8 | 0.0 |
| 4 | 8,754.0 | 1,788.8 | 32,151.6 | 42,694.4 | 23,745.9 | 18,948.5 | 0.0 |
| 5 | 7,694.7 | 1,822.0 | 32,204.6 | 41,721.3 | 23,204.6 | 18,516.6 | 0.0 |
| 6 | 6,723.2 | 1,856.7 | 32,258.5 | 40,838.4 | 22,713.6 | 18,124.8 | 0.0 |
| 7 | 5,842.8 | 1,892.9 | 32,313.6 | 40,049.3 | 22,274.7 | 17,774.6 | 0.0 |
| 8 | 5,057.0 | 1,930.8 | 32,369.7 | 39,357.5 | 21,889.9 | 17,467.5 | 0.0 |
| 9 | 4,370.0 | 1,969.4 | 32,426.9 | 38,766.3 | 21,561.2 | 17,205.2 | 0.0 |
| 10 | 3,786.1 | 2,008.8 | 32,485.3 | 38,280.2 | 21,290.8 | 16,989.4 | 0.0 |

Period 11 has revenue of $23,825.0, EBIT of $6,139.0, NOPAT of $4,972.6, net income to common of $4,098.4, net investment of $986.6, net borrowing of $548.7 and owner cash flow of $3,660.5. With `g = 2.0%` and `R = 10.08%`, 19.8413% of period-11 NOPAT is reinvested.

PV of periods 1–10 is $22,374.8; terminal value is $50,006.7 and its PV is $20,513.1. Equity value is $42,887.9, or **$80.37 per share**. The unfloored value is also $80.37.

## O3 — Franchise Erosion

Period 1 departs materially from management’s Q4-acceleration expectation because the outcome assumes that remediation does not arrest churn and that price/mix pressure persists. Both segments contract initially; nominal growth does not resume until period 6, while margins settle well below historical levels.

### Operating schedule

| P / end date | Merchant revenue | Financial revenue | Total revenue | Merchant OI | Financial OI | Corporate cost | EBIT | EBIT margin | Interest | Tax | NCI | Net income common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 9,729.2 | 9,163.1 | 18,892.4 | 2,626.9 | 3,390.4 | (2,456.0) | 3,561.2 | 18.85% | (1,321.1) | (425.6) | (9.4) | 1,805.1 |
| 2 / 2028-11-24 | 9,437.4 | 8,934.0 | 18,371.4 | 2,453.7 | 3,216.3 | (2,388.3) | 3,281.7 | 17.86% | (1,274.7) | (381.3) | (9.2) | 1,616.5 |
| 3 / 2029-11-24 | 9,248.6 | 8,755.4 | 18,004.0 | 2,312.2 | 3,064.4 | (2,304.5) | 3,072.0 | 17.06% | (1,232.6) | (349.5) | (9.0) | 1,481.0 |
| 4 / 2030-11-24 | 9,156.1 | 8,667.8 | 17,823.9 | 2,197.5 | 2,947.1 | (2,228.0) | 2,916.5 | 16.36% | (1,194.1) | (327.3) | (8.9) | 1,386.2 |
| 5 / 2031-11-24 | 9,156.1 | 8,667.8 | 17,823.9 | 2,105.9 | 2,860.4 | (2,138.9) | 2,827.4 | 15.86% | (1,159.0) | (317.0) | (8.9) | 1,342.5 |
| 6 / 2032-11-24 | 9,201.9 | 8,711.2 | 17,913.1 | 2,070.4 | 2,787.6 | (2,060.0) | 2,798.0 | 15.62% | (1,126.8) | (317.5) | (9.0) | 1,344.7 |
| 7 / 2033-11-24 | 9,293.9 | 8,798.3 | 18,092.2 | 2,044.7 | 2,727.5 | (1,990.1) | 2,782.0 | 15.38% | (1,097.1) | (320.1) | (9.0) | 1,355.7 |
| 8 / 2034-11-24 | 9,386.9 | 8,886.2 | 18,273.1 | 2,065.1 | 2,710.3 | (1,918.7) | 2,856.7 | 15.63% | (1,069.9) | (339.5) | (9.1) | 1,438.2 |
| 9 / 2035-11-24 | 9,480.7 | 8,975.1 | 18,455.8 | 2,085.8 | 2,692.5 | (1,882.5) | 2,895.8 | 15.69% | (1,044.9) | (351.7) | (9.2) | 1,490.0 |
| 10 / 2036-11-24 | 9,599.2 | 9,087.3 | 18,686.5 | 2,111.8 | 2,726.2 | (1,868.7) | 2,969.4 | 15.89% | (1,024.8) | (369.5) | (9.3) | 1,565.8 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,211.7 | (1,605.9) | 64.1 | — | (1,670.0) | (928.8) | 2,546.2 | 0.914746 | 2,329.2 |
| 2 | 2,939.4 | (1,469.7) | 44.3 | — | (1,514.0) | (842.1) | 2,288.4 | 0.836760 | 1,914.9 |
| 3 | 2,700.6 | (1,350.3) | 31.2 | — | (1,381.5) | (768.4) | 2,094.1 | 0.765422 | 1,602.9 |
| 4 | 2,495.4 | (1,247.7) | 15.3 | — | (1,263.0) | (702.4) | 1,946.8 | 0.700167 | 1,363.1 |
| 5 | 2,317.1 | (1,158.6) | — | — | (1,158.6) | (644.4) | 1,856.7 | 0.640475 | 1,189.2 |
| 6 | 2,149.6 | (1,074.8) | (7.6) | — | (1,067.2) | (593.6) | 1,818.4 | 0.585871 | 1,065.3 |
| 7 | 1,990.1 | (995.1) | (15.2) | — | (979.8) | (545.0) | 1,790.6 | 0.535923 | 959.6 |
| 8 | 1,827.3 | (913.7) | (15.4) | — | (898.3) | (499.6) | 1,836.9 | 0.490234 | 900.5 |
| 9 | 1,661.0 | (922.8) | (15.5) | — | (722.7) | (402.0) | 1,810.8 | 0.448439 | 812.0 |
| 10 | 1,494.9 | (934.3) | (19.6) | — | (541.0) | (300.9) | 1,805.9 | 0.410208 | 740.8 |

Positive WC numbers in this table are releases; parenthesized figures are investment.

### Operating-balance-sheet roll

| P | Net depreciable assets | Operating WC | Other operating assets | Invested capital | Financing debt | Owner capital | Balance check |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,281.1 | 1,605.9 | 31,949.0 | 45,836.0 | 25,493.2 | 20,342.8 | 0.0 |
| 2 | 10,811.4 | 1,561.6 | 31,949.0 | 44,322.0 | 24,651.1 | 19,670.9 | 0.0 |
| 3 | 9,461.1 | 1,530.3 | 31,949.0 | 42,940.5 | 23,882.7 | 19,057.7 | 0.0 |
| 4 | 8,213.5 | 1,515.0 | 31,949.0 | 41,677.5 | 23,180.3 | 18,497.2 | 0.0 |
| 5 | 7,054.9 | 1,515.0 | 31,949.0 | 40,518.9 | 22,535.9 | 17,983.0 | 0.0 |
| 6 | 5,980.1 | 1,522.6 | 31,949.0 | 39,451.7 | 21,942.4 | 17,509.4 | 0.0 |
| 7 | 4,985.0 | 1,537.8 | 31,949.0 | 38,471.9 | 21,397.4 | 17,074.5 | 0.0 |
| 8 | 4,071.4 | 1,553.2 | 31,949.0 | 37,573.6 | 20,897.8 | 16,675.8 | 0.0 |
| 9 | 3,333.2 | 1,568.7 | 31,949.0 | 36,850.9 | 20,495.8 | 16,355.1 | 0.0 |
| 10 | 2,772.6 | 1,588.4 | 31,949.0 | 36,309.9 | 20,194.9 | 16,115.0 | 0.0 |

Period 11 has revenue of $18,873.4, EBIT of $2,999.1, NOPAT of $2,429.2, net income to common of $1,601.9, net investment of $260.6, net borrowing of $145.0 and owner cash flow of $1,486.2. There is no moat beyond period 10, so `R = r = 9.32%`; with `g = 1.0%`, 10.7296% of NOPAT is reinvested.

PV of periods 1–10 is $12,877.4; terminal value is $17,863.3 and its PV is $7,327.7. Equity value is $20,205.1, or **$37.87 per share**. The unfloored value is also $37.87.

## O4 — Debt Restructuring

Common equity is valued from recovery rather than a going-concern DCF.

| Asset or claim | Book amount | Recovery assumption | Recovery/claim |
|---|---:|---:|---:|
| Cash | 545 | 100% | 545.0 |
| Trade receivables | 3,826 | 90% | 3,443.4 |
| Prepaids and other current assets | 3,030 | 30% | 909.0 |
| Property and equipment | 3,367 | 50% | 1,683.5 |
| Customer relationships | 4,274 | 20% | 854.8 |
| Other intangibles | 5,190 | 10% | 519.0 |
| Goodwill | 30,953 | 0% | — |
| Contract costs | 1,056 | 0% | — |
| Unconsolidated affiliates | 1,122 | 50% | 561.0 |
| Other long-term assets | 2,885 | 30% | 865.5 |
| **Recovered assets** |  |  | **9,381.2** |
| Non-settlement operating claims |  | 100% of book | (8,742.0) |
| Financing debt |  | 100% of book | (26,422.0) |
| **Unfloored common residual** |  |  | **(25,782.8)** |

Settlement assets and obligations of $16.339 billion net to zero. Recovery percentages are judgments; no sale process or creditor plan exists to establish them. The September balance-sheet amounts are sourced from Fiserv’s Q3 balance sheet. [Fiserv, Q3 2026 Form 10-Q, Consolidated Balance Sheets, pp. 2–3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

The unfloored value is **negative $48.32 per share**. Common recovery is floored at **$0.00 per share**.

## Material assumptions and evidence

### Capital structure, accounting and tax

| Assumption | Value and outcomes | Classification and evidence |
|---|---|---|
| Financing debt | $26,422, all outcomes | Derived from $27,063 reported debt less $641 of Latin American settlement-advance lines. The filing says those lines primarily fund settlement advances; they are therefore operating, asset-specific funding. [Fiserv Q3 10-Q, Note 10, pp. 21–25 and MD&A p. 50](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). |
| Invested capital and `L` | $47,506; `L=55.618238%`, all outcomes | Derived as $26,422 financing debt plus $21,084 total equity. [Fiserv Q3 10-Q, balance sheet pp. 2–3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). |
| Liability classification | Corporate notes, commercial paper, revolver, finance leases and other financing obligations are financing; settlement obligations/lines, client deposits, operating leases, pensions, taxes and contract liabilities are operating | Judgment applying the model rules. Operating leases remain in operating expense and operating capital. Settlement assets and the equal settlement obligation are netted. |
| Interest rate | 5.0% on opening financing debt, all going concerns | Judgment rounded from approximately 5%. TTM gross interest expense is $1,465, derived as FY2025 $1,531 plus 9M26 $1,081 less 9M25 $1,147. Removing roughly $106 of annualized interest on $641 of 16.548% settlement lines and dividing by average corporate debt supports about 5%. [Fiserv 2025 Form 10-K, Note 12/interest table](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Q3 2026 10-Q, pp. 11 and 50](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). Existing debt is assumed refinanced. |
| Tax rate | 19%, all going concerns | Judgment using FY2025’s 19.0% effective rate. The federal statutory rate was 21%; 2025 cash taxes were $1,369 versus $4,264 pretax income, but cash taxes include timing and purchased transferable credits. The 2026 GAAP rate is unusable because of nondeductible goodwill impairment and a $293 million valuation-allowance release. State NOLs were $2.7 billion and foreign NOLs $1.8 billion at FY2025, with valuation allowances; no separate NOL benefit is assumed. [Fiserv 2025 10-K, Income Taxes, pp. 84–86 and supplemental cash-flow disclosures](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Q3 2026 10-Q, Note 14, pp. 27–29](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). |
| Diluted shares | 533.6, fixed | Sourced from Q3 adjusted diluted shares; legal shares outstanding were 532.048 million on October 30. Holding shares fixed follows the stage rule and captures known economic dilution better than the loss-period GAAP denominator. [Fiserv Q3 release, p. 6](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm); [Q3 10-Q cover](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). |
| Excess assets | $0 | Judgment. All $545 of balance-sheet cash is treated as the minimum operating balance given settlement, multinational and debt-service requirements. Settlement cash and restricted cash are not available to common. The filing identifies $713 of cash held in settlement assets and $68 restricted. [Fiserv Q3 10-Q, Note 1, p. 6](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). |
| NCI | 0.05% of segment revenue | Judgment approximating the small historical difference between consolidated and attributable income; deducted in reaching common income. |
| SBC | Embedded in forecast margins; approximately 2% of revenue as a memorandum measure; no addback | Judgment based on TTM SBC of about $400 and FY2025 expense of $357. The filing reports $345 for 9M26 and $357/$367/$342 for 2025/2024/2023. [Fiserv Q3 10-Q, Note 13 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm); [2025 10-K, Note 15](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm). |

### Operating and reinvestment assumptions

| Assumption | O1 | O2 | O3 | Evidence/classification |
|---|---|---|---|---|
| FY2027 segment revenue | Merchant 10,596.6; Financial 9,699.5 | Merchant 10,243.4; Financial 9,511.2 | Merchant 9,688.3; Financial 9,134.5 | Judgment. Starting point is 9M26 actual adjusted revenue of $7,502 Merchant and $6,988 Financial; Q3 organic growth was `(2)%` and `+2%`. [Fiserv Q3 release, pp. 2 and 14](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm). |
| Merchant growth, P2–P10 | 5.0, 4.8, 4.5, 4.2, 3.8, 3.5, 3.2, 2.9, 2.7% | 2.0% each year | (3.0), (2.0), (1.0), 0.0, 0.5, 1.0, 1.0, 1.0, 1.25% | Judgment implementing the Weigh outcomes. The Federal Reserve found 4.9% annual growth in U.S. noncash-payment counts during 2021–24, but that industry growth does not establish Fiserv’s share or monetization. [Federal Reserve, 2025 Payments Study, National Payment Volumes](https://www.federalreserve.gov/paymentsystems/frps_cy2015_24_topline.htm). |
| Financial growth, P2–P10 | 3.5, 3.5, 3.4, 3.2, 3.0, 2.8, 2.7, 2.6, 2.5% | 1.5, 1.5, 1.6, 1.7, 1.8, 1.9, 2.0, 2.0, 2.0% | (2.5), (2.0), (1.0), 0.0, 0.5, 1.0, 1.0, 1.0, 1.25% | Judgment. Q3 Financial organic revenue returned to 2% growth, but nine-month organic revenue remained down 4%. [Fiserv Q3 release, pp. 2 and 14](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm). |
| Merchant margin, P1→P10 | 29.0%→34.0% | 28.5%→30.0% | 27.0%→22.0% | Judgment. Q3 and 9M26 margins were 28.7% and 28.4%, down from 37.2% and 35.3%. [Fiserv Q3 release, p. 2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm). |
| Financial margin, P1→P10 | 38.5%→43.0% | 38.0%→40.0% | 37.0%→30.0% | Judgment. Q3 and 9M26 margins were 38.1% and 38.3%, down from 42.5% and 46.3%. [Fiserv Q3 release, p. 2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm). |
| Corporate cost/revenue, P1→P10 | 11.5%→7.5% | 12.0%→9.0% | 13.0%→10.0% | Judgment. Corporate cost includes acquired-intangible amortization and continuing transformation costs. FY2025 segment operating income totaled $7,882 versus consolidated EBIT of $5,818, implying $2,064 of Corporate and Other expense. [Fiserv 2025 10-K, Note 18](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm). |
| D&A/revenue, P1→P10 | 17.0%→10.0% | 17.0%→11.5% | 17.0%→8.0% | Judgment reflecting acquired-intangible runoff. TTM D&A was $3,369, while FY2025/2024/2023 D&A was $3,207/$3,138/$3,162. Acquisition-related amortization was $1,304 in 2025 and $923 in 9M26. [Fiserv 2025 10-K, cash-flow statement and Note 18](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Q3 release, p. 15](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm). |
| Capex/revenue, P1→P10 | 10.0%→8.0% | 9.5%→9.0% | 8.5%→5.0% | Judgment. TTM capex was $1,880, or 9.70% of adjusted revenue; FY2025/2024/2023 capex was $1,763/$1,569/$1,388. Capex includes capitalized software and other intangibles. [Fiserv 2025 10-K, cash flows and Note 18](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Q3 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). |
| Operating WC/revenue | 8.8% in P1, 8.9% P2 and 9.0% thereafter | 8.6% throughout | 8.5% throughout | Judgment anchored to opening operating WC of $1,670, or 8.6127% of TTM adjusted revenue. Opening WC is trade receivables plus prepaids less accounts payable/other current liabilities and contract liabilities. |
| Other reinvestment/revenue | 0.50% annually | 0.25% annually | 0% | Judgment for tuck-in acquisitions or purchased intangibles. FY2025 acquisitions totaled $857 including deferred consideration; no cash acquisition occurred in 9M26. [Fiserv Q3 10-Q, Note 4 and MD&A pp. 46–47](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). Capitalized software is already in capex. |
| Terminal `g` | 2.5% | 2.0% | 1.0% | Judgment. The Federal Reserve’s longer-run inflation objective is 2%; O1 receives a small real-growth increment, O2 only inflation, and O3 less than inflation. [FOMC, Statement on Longer-Run Goals, reaffirmed January 2026](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm). |
| Terminal `R` | 15.07% | 10.08% | 9.32% | O1 uses Damodaran’s January 2026 lease-and-R&D-adjusted after-tax ROIC for the total U.S. market excluding financials. O2 uses total-market unadjusted after-tax ROIC. O3 has no enduring moat, so `R=r`. These broad benchmarks are imperfect substitutes for payment-processing marginal returns. [Damodaran, Return on Capital by Sector, January 2026, total-market rows](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html). |

Fiserv’s FY2025 GAAP ROIC is **8.909648%**, derived as `$5,818 × (1−19%)` divided by average 2024–25 financing debt plus equity. This is below `r`; the higher O1/O2 terminal returns depend on the respective outcome’s enduring moat rather than current company-wide performance.

The margin benchmark has a comparability limitation. FIS reported 47.4% Q3 2026 adjusted EBITDA margin in Banking Solutions, demonstrating the upper economics of scaled processing, but it excludes depreciation, amortization and corporate cost and is not a direct EBIT comparison. [FIS, Q3 2026 earnings release, Banking Solutions](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000061/q32026ex991.htm).

### Sensitivity conventions and limitations

- Rate sensitivities change the discount rate and terminal denominator by exactly 100 basis points. O3’s `R` changes with `r`; O1 and O2 retain their externally benchmarked `R`.
- “Without new borrowing” sets every explicit and terminal net-borrowing amount to zero. It increases O3’s value because the base rule requires proportional debt repayment when net investment is negative; this is mechanical, not an economic claim that refusing to deleverage improves credit quality.
- “Ratios held at the pre-fade year” holds period-3 operating margins and D&A, capex and working-capital ratios through periods 4–10 and into the terminal margin. Revenue growth continues on its base path.
- The model assumes lenders refinance existing corporate debt at 5%. It does not attempt to forecast rating migration, covenant renegotiation or a maturity-specific term structure.
- The acquired-intangible runoff creates negative explicit-period net investment. The asset roll remains positive in every outcome, and terminal-period reinvestment is reset to `g/R × NOPAT`.
- Recovery haircuts in O4, FY2027 revenue, the pace of margin normalization, reinvestment ratios and terminal growth are judgments because neither management nor a primary source supplies ten-year forecasts.

| Persistence: ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 30.65% | Fiserv FY2025 GAAP EBIT margin 27.45%; FIS Banking Q3 2026 adjusted EBITDA margin 47.4% is a non-comparable upper bound | Structural core-processing captivity, regulatory integration and scale; outcome-dependent Clover workflow becomes durable | 15.07% | Damodaran January 2026 total market excluding financials, lease/R&D-adjusted after-tax ROIC |
| O2 | 25.77% | Fiserv FY2025 GAAP EBIT margin 27.45% | Structural core-processing captivity, regulatory integration and scale survive, but at lower returns | 10.08% | Damodaran January 2026 total-market unadjusted after-tax ROIC |
| O3 | 15.89% | Judgment materially below Fiserv FY2025 GAAP margin and Q3 2026 adjusted margin | None beyond narrow regulatory competence insufficient to carry company-wide excess returns | 9.32% | None; set equal to `r` |

| Sensitivities: ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $136.52 | $100.74 | $111.23 | $102.82 |
| O2 | $92.77 | $70.92 | $77.85 | $75.28 |
| O3 | $42.10 | $34.46 | $40.76 | $42.61 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Service Recovery | 0.35 | $116.01 |
| O2 | Durable Plateau | 0.40 | $80.37 |
| O3 | Franchise Erosion | 0.20 | $37.87 |
| O4 | Debt Restructuring | 0.05 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$80.33** |