# Salesforce (NYSE: CRM) — Model

**Constants:** `r = 9.33% [D] = 4.92% [S]` newest available nominal 10-year Treasury par yield, dated November 23, 2026, plus `4.41% [S]` Damodaran implied U.S. equity-risk premium, dated November 1, 2026, trailing 12 months with adjusted payout; valuation date `2026-11-24`; diluted shares `789.637 million [J]`; excess assets `$14,550.7 million [D/J]`; debt share `L = 68.07% [D]`; units are USD millions except per-share values. Sources: [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/23/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), and [Aswath Damodaran, “Implied ERP on November 1, 2026,” Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), both retrieved 2026-11-24.

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Forecast schedules are derived from the cited sourced inputs and labeled judgments. The reusable decimal-arithmetic model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261124T202012Z-0a32/workings/03-model-dcf.ps1). It verifies that $100 discounted twice at 10% equals $82.644628 and builds every discount factor by repeated decimal division.

## Common starting point

The provisional share count is `823.000 - (25,000 / 182 - 103) + 1 = 789.637 million [D/J]`: 823 million shares reported outstanding, an estimated 137.363 million total ASR shares at management’s $182 average-price estimate versus 103 million already delivered, and one million for the latest basic-to-diluted difference. The final ASR settlement and subsequent equity issuance were not reported by the valuation date. ([Salesforce FY2027 Q2 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [Salesforce 2026 Investor Day filing, slide 25](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm), retrieved 2026-11-24.)

Excess assets are:

- `$4,303.0 million [D/J]` cash and marketable securities: July cash of $8,310 million plus marketable securities of $3,093 million, less $5,100 million known Contentful and Fin cash consideration and a `$2,000 million [J]` minimum operating balance.
- `$10,247.7 million [D/J]` net strategic investments: July carrying value of $11,324 million less an estimated $1,076.3 million realization-tax liability. The tax estimate is the January strategic-investment deferred-tax liability of $347 million plus 23% of the $3,171 million first-half gain.
- No unreported August–November operating cash generation is estimated. This is conservative and prevents cash generated before the valuation date from also appearing in period 1.

The July balance-sheet figures and strategic gains are in the [Q2 Form 10-Q, balance sheet and Notes 4–5](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm). The completed acquisitions are documented in the [Contentful explanatory note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000195/forms-8xcontentfulequitypl.htm) and [Fin explanatory note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000204/forms-8xfinequityplan.htm), retrieved 2026-11-24. The precise strategic-investment tax basis and current cash balance remain undisclosed.

Financing debt is `$39,921 million [D]`: $39,288 million reported debt plus $633 million finance-lease liabilities. Invested capital at the latest balance sheet is:

`39,921 debt + 38,378 equity - 9,403 excess cash/securities - 10,247.7 net strategic investments = 58,648.3`.

Therefore `L = 39,921 / 58,648.3 = 68.07%`. The valuation-date opening operating capital becomes `$63,748.3 million [D]` after adding the $5,100 million completed acquisitions.

Period 1 ends November 24, 2027; period 10 ends November 24, 2036. Negative working-capital investment is a cash source, and negative net borrowing is debt repayment.

## O1 — Agentic control plane

Period 1 combines 68/365 of FY2027 and 297/365 of FY2028. Revenue of `$50,841.7 million [D/J]` and the 21.5% margin exceed FY2027 guidance because most of the period lies in the outcome’s successful FY2028 adoption phase. The margin subsequently rises toward 30% as usage revenue and platform simplification outweigh inference and deployment costs.

### Segment revenue

| P | Sales | Service | Platform/data | Marketing | Integration/analytics | Professional | Total |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,543.4 | 11,744.8 | 12,611.1 | 6,163.8 | 7,628.6 | 2,150.0 | 50,841.7 |
| 2 | 11,597.7 | 13,154.2 | 14,881.1 | 6,780.2 | 8,544.1 | 2,150.0 | 57,107.2 |
| 3 | 12,757.5 | 14,732.7 | 17,559.7 | 7,458.2 | 9,569.3 | 2,150.0 | 64,227.4 |
| 4 | 14,033.2 | 16,500.6 | 20,720.5 | 8,204.0 | 10,717.7 | 2,150.0 | 72,326.0 |
| 5 | 15,436.5 | 18,480.7 | 24,450.2 | 9,024.4 | 12,003.8 | 2,150.0 | 81,545.6 |
| 6 | 16,810.4 | 20,439.6 | 28,239.9 | 9,827.6 | 13,276.2 | 2,158.6 | 90,752.3 |
| 7 | 18,121.6 | 22,320.0 | 31,911.1 | 10,594.2 | 14,497.6 | 2,175.9 | 99,620.4 |
| 8 | 19,335.7 | 24,061.0 | 35,261.8 | 11,304.0 | 15,628.4 | 2,202.0 | 107,792.9 |
| 9 | 20,418.5 | 25,600.9 | 38,082.7 | 11,937.0 | 16,628.6 | 2,237.2 | 114,905.0 |
| 10 | 21,337.4 | 26,881.0 | 40,177.3 | 12,474.2 | 17,460.1 | 2,282.0 | 120,611.8 |

### Income and owner cash flow

SBC is included in operating expenses and is never added back.

| P | Op. margin | Operating income | Interest | Tax | Net income | SBC expense | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.50% | 10,931.0 | 1,896.2 | 2,078.0 | 6,956.7 | 4,067.3 | 4,321.5 | 762.6 | (2,700.4) | 6,435.7 | 120.0 | 6,900.4 | 6,311.6 |
| 2 | 21.50% | 12,278.1 | 1,901.9 | 2,386.5 | 7,989.6 | 4,568.6 | 4,854.1 | 856.6 | (2,452.3) | 1,847.0 | (3,133.1) | 9,459.4 | 7,913.8 |
| 3 | 21.50% | 13,808.9 | 1,753.1 | 2,772.8 | 9,282.9 | 5,138.2 | 5,459.3 | 963.4 | (2,786.8) | 2,085.6 | (3,537.6) | 10,942.5 | 8,373.3 |
| 4 | 21.50% | 15,550.1 | 1,585.1 | 3,211.9 | 10,753.0 | 5,786.1 | 6,147.7 | 1,084.9 | (3,169.8) | 2,357.6 | (3,999.0) | 12,629.0 | 8,839.2 |
| 5 | 21.50% | 17,532.3 | 1,395.1 | 3,711.5 | 12,425.6 | 6,523.6 | 6,931.4 | 1,223.2 | (3,608.6) | 2,668.1 | (4,525.6) | 14,548.6 | 9,313.8 |
| 6 | 23.20% | 21,054.5 | 1,180.2 | 4,571.1 | 15,303.3 | 6,897.2 | 7,078.7 | 1,415.7 | (3,033.6) | 2,442.4 | (4,257.1) | 17,300.3 | 10,130.2 |
| 7 | 24.90% | 24,805.5 | 978.0 | 5,480.3 | 18,347.2 | 7,172.7 | 7,073.0 | 1,613.9 | (2,789.7) | 2,320.4 | (4,035.4) | 20,240.3 | 10,840.3 |
| 8 | 26.60% | 28,672.9 | 786.3 | 6,413.9 | 21,472.7 | 7,329.9 | 6,898.7 | 1,810.9 | (2,419.1) | 2,118.2 | (3,668.1) | 23,193.4 | 11,361.9 |
| 9 | 28.30% | 32,518.1 | 612.0 | 7,338.4 | 24,567.7 | 7,353.9 | 6,549.6 | 1,999.3 | (1,928.1) | 1,838.4 | (3,158.3) | 26,049.3 | 11,671.9 |
| 10 | 30.00% | 36,183.5 | 462.0 | 8,215.9 | 27,505.6 | 7,236.7 | 6,030.6 | 2,171.0 | (1,332.8) | 1,489.5 | (2,520.5) | 28,688.0 | 11,757.3 |

### Operating balance sheet

Long-term operating assets include property, contract assets, leases, goodwill, purchased intangibles and other operating assets. The schedule rolls invested capital by annual net investment.

| P | Net working capital | Long-term operating assets | Invested capital | Financing debt | Owners’ operating capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (19,899.4) | 83,824.1 | 63,924.7 | 40,041.0 | 23,883.6 | 0.0 |
| 2 | (22,351.8) | 81,673.6 | 59,321.8 | 36,908.0 | 22,413.9 | 0.0 |
| 3 | (25,138.6) | 79,263.3 | 54,124.7 | 33,370.3 | 20,754.3 | 0.0 |
| 4 | (28,308.4) | 76,558.1 | 48,249.7 | 29,371.3 | 18,878.4 | 0.0 |
| 5 | (31,916.9) | 73,518.0 | 41,601.0 | 24,845.7 | 16,755.4 | 0.0 |
| 6 | (34,950.5) | 70,297.5 | 35,346.9 | 20,588.6 | 14,758.3 | 0.0 |
| 7 | (37,740.2) | 67,158.6 | 29,418.4 | 16,553.2 | 12,865.3 | 0.0 |
| 8 | (40,159.3) | 64,189.0 | 24,029.6 | 12,885.1 | 11,144.5 | 0.0 |
| 9 | (42,087.4) | 61,477.1 | 19,389.7 | 9,726.8 | 9,662.9 | 0.0 |
| 10 | (43,420.2) | 59,107.0 | 15,686.8 | 7,206.3 | 8,480.5 | 0.0 |

Period-11 NOPAT is `$28,836.5 million`; `R = 12%`, so 29.17% is reinvested, producing `$8,410.6 million` net investment. Period-11 net income is `$28,572.9 million`, owner cash flow `$25,887.3 million`, and undiscounted terminal value `$444,035.2 million`.

Value bridge: `$96,513.1 million` explicit-period PV + `$181,980.1 million` terminal-value PV + `$14,550.7 million` excess assets = `$293,043.9 million` unfloored and floored equity, or **$371.11 per share**.

## O2 — Durable incumbent

Period-1 revenue is `$48,768.8 million [D/J]`. Its 20.5% margin is close to the latest quarter and only modestly above the 20.1% FY2027 guide. Core subscriptions persist, but Agentforce does not create the O1 growth regime.

### Segment revenue

| P | Sales | Service | Platform/data | Marketing | Integration/analytics | Professional | Total |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,226.0 | 11,309.5 | 11,805.6 | 5,931.9 | 7,345.9 | 2,150.0 | 48,768.8 |
| 2 | 10,839.6 | 12,101.1 | 12,868.1 | 6,228.5 | 7,860.1 | 2,150.0 | 52,047.3 |
| 3 | 11,489.9 | 12,948.2 | 14,026.2 | 6,539.9 | 8,410.3 | 2,150.0 | 55,564.5 |
| 4 | 12,179.3 | 13,854.6 | 15,288.5 | 6,866.9 | 8,999.0 | 2,150.0 | 59,338.4 |
| 5 | 12,910.1 | 14,824.4 | 16,664.5 | 7,210.3 | 9,628.9 | 2,150.0 | 63,388.2 |
| 6 | 13,620.2 | 15,758.3 | 17,981.0 | 7,549.1 | 10,235.6 | 2,158.6 | 67,302.8 |
| 7 | 14,301.2 | 16,640.8 | 19,203.7 | 7,881.3 | 10,808.7 | 2,175.9 | 71,011.6 |
| 8 | 14,944.7 | 17,456.2 | 20,298.3 | 8,204.4 | 11,338.4 | 2,202.0 | 74,444.0 |
| 9 | 15,542.5 | 18,189.4 | 21,232.1 | 8,516.2 | 11,814.6 | 2,237.2 | 77,531.9 |
| 10 | 16,086.5 | 18,826.0 | 21,975.2 | 8,814.3 | 12,228.1 | 2,282.0 | 80,212.0 |

### Income and owner cash flow

| P | Op. margin | Operating income | Interest | Tax | Net income | SBC expense | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20.50% | 9,997.6 | 1,896.2 | 1,863.3 | 6,238.0 | 3,901.5 | 4,145.3 | 731.5 | (1,889.1) | 6,202.5 | 612.3 | 5,950.8 | 5,443.0 |
| 2 | 20.50% | 10,669.7 | 1,925.3 | 2,011.2 | 6,733.2 | 4,163.8 | 4,424.0 | 780.7 | (1,283.2) | 1,930.3 | (2,039.5) | 7,689.9 | 6,433.4 |
| 3 | 20.50% | 11,390.7 | 1,828.5 | 2,199.3 | 7,363.0 | 4,445.2 | 4,723.0 | 833.5 | (1,376.6) | 2,062.6 | (2,180.6) | 8,385.9 | 6,417.0 |
| 4 | 20.50% | 12,164.4 | 1,724.9 | 2,401.1 | 8,038.4 | 4,747.1 | 5,043.8 | 890.1 | (1,477.1) | 2,204.7 | (2,332.1) | 9,132.4 | 6,391.9 |
| 5 | 20.50% | 12,994.6 | 1,614.1 | 2,617.5 | 8,763.0 | 5,071.1 | 5,388.0 | 950.8 | (1,585.1) | 2,357.3 | (2,494.7) | 9,933.3 | 6,359.1 |
| 6 | 21.40% | 14,402.8 | 1,495.6 | 2,968.7 | 9,938.5 | 5,115.0 | 5,249.6 | 1,009.5 | (974.9) | 2,089.3 | (2,127.6) | 10,936.6 | 6,403.9 |
| 7 | 22.30% | 15,835.6 | 1,394.5 | 3,321.4 | 11,119.6 | 5,112.8 | 5,041.8 | 1,065.2 | (832.9) | 1,934.7 | (1,956.9) | 12,037.6 | 6,447.1 |
| 8 | 23.20% | 17,271.0 | 1,301.6 | 3,673.0 | 12,296.5 | 5,062.2 | 4,764.4 | 1,116.7 | (670.2) | 1,746.2 | (1,750.6) | 13,117.7 | 6,426.0 |
| 9 | 24.10% | 18,685.2 | 1,218.4 | 4,017.4 | 13,449.4 | 4,962.0 | 4,419.3 | 1,163.0 | (489.9) | 1,526.0 | (1,511.3) | 14,158.4 | 6,343.9 |
| 10 | 25.00% | 20,053.0 | 1,146.7 | 4,348.5 | 14,557.9 | 4,812.7 | 4,010.6 | 1,203.2 | (296.1) | 1,277.4 | (1,243.0) | 15,141.0 | 6,205.3 |

### Operating balance sheet

| P | Net working capital | Long-term operating assets | Invested capital | Financing debt | Owners’ operating capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (19,088.1) | 83,736.0 | 64,647.9 | 40,533.3 | 24,114.6 | 0.0 |
| 2 | (20,371.3) | 82,022.9 | 61,651.6 | 38,493.8 | 23,157.8 | 0.0 |
| 3 | (21,748.0) | 80,196.0 | 58,448.1 | 36,313.2 | 22,134.9 | 0.0 |
| 4 | (23,225.0) | 78,247.1 | 55,022.0 | 33,981.1 | 21,040.9 | 0.0 |
| 5 | (24,810.1) | 76,167.1 | 51,357.0 | 31,486.4 | 19,870.6 | 0.0 |
| 6 | (25,785.1) | 74,016.4 | 48,231.3 | 29,358.8 | 18,872.5 | 0.0 |
| 7 | (26,618.0) | 71,974.5 | 45,356.5 | 27,401.9 | 17,954.5 | 0.0 |
| 8 | (27,288.2) | 70,072.9 | 42,784.7 | 25,651.4 | 17,133.3 | 0.0 |
| 9 | (27,778.1) | 68,342.5 | 40,564.4 | 24,140.1 | 16,424.3 | 0.0 |
| 10 | (28,074.2) | 66,812.5 | 38,738.3 | 22,897.0 | 15,841.2 | 0.0 |

Period-11 NOPAT is `$15,981.2 million`; 29.17% is reinvested at `R = 12%`. Period-11 owner cash flow is `$13,655.4 million`, producing an undiscounted terminal value of `$234,226.2 million`.

Value bridge: `$62,870.6 million` explicit PV + `$95,993.5 million` terminal PV + `$14,550.7 million` excess assets = `$173,414.8 million` unfloored and floored equity, or **$219.61 per share**.

## O3 — Interface erosion

The FY2028 part of period 1 is approximately flat, leaving period-1 revenue at `$46,256.5 million [D/J]`. The 17.5% margin is below FY2027 guidance because this outcome assumes immediate renewal concessions, defensive deployment spending and interface displacement. Working-capital terms also become less favorable after period 5.

### Segment revenue

| P | Sales | Service | Platform/data | Marketing | Integration/analytics | Professional | Total |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,670.7 | 10,787.1 | 11,179.0 | 5,607.2 | 6,950.0 | 2,062.5 | 46,256.5 |
| 2 | 9,574.0 | 10,894.9 | 11,402.6 | 5,495.1 | 6,950.0 | 1,959.4 | 46,276.0 |
| 3 | 9,478.2 | 11,003.9 | 11,630.6 | 5,385.2 | 6,950.0 | 1,861.4 | 46,309.4 |
| 4 | 9,383.4 | 11,113.9 | 11,863.3 | 5,277.5 | 6,950.0 | 1,768.4 | 46,356.5 |
| 5 | 9,289.6 | 11,225.1 | 12,100.5 | 5,171.9 | 6,950.0 | 1,679.9 | 46,417.1 |
| 6 | 9,252.4 | 11,359.8 | 12,342.5 | 5,109.9 | 6,977.8 | 1,612.7 | 46,655.2 |
| 7 | 9,270.9 | 11,518.8 | 12,589.4 | 5,089.4 | 7,033.6 | 1,564.4 | 47,066.6 |
| 8 | 9,345.1 | 11,703.1 | 12,841.2 | 5,109.8 | 7,118.0 | 1,533.1 | 47,650.3 |
| 9 | 9,475.9 | 11,913.8 | 13,098.0 | 5,171.1 | 7,231.9 | 1,517.7 | 48,408.5 |
| 10 | 9,665.5 | 12,152.0 | 13,360.0 | 5,274.5 | 7,376.6 | 1,517.7 | 49,346.3 |

### Income and owner cash flow

| P | Op. margin | Operating income | Interest | Tax | Net income | SBC expense | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17.50% | 8,094.9 | 1,896.2 | 1,425.7 | 4,773.0 | 4,163.1 | 3,700.5 | 693.8 | (905.8) | 5,919.9 | 1,366.4 | 4,132.0 | 3,779.4 |
| 2 | 17.50% | 8,098.3 | 1,961.2 | 1,411.5 | 4,725.6 | 4,164.8 | 3,702.1 | 694.1 | (7.6) | 1,853.2 | (791.2) | 5,096.8 | 4,264.0 |
| 3 | 17.50% | 8,104.1 | 1,923.6 | 1,421.5 | 4,759.0 | 4,167.8 | 3,704.7 | 694.6 | (13.1) | 1,856.1 | (794.4) | 5,131.7 | 3,926.8 |
| 4 | 17.50% | 8,112.4 | 1,885.8 | 1,432.1 | 4,794.4 | 4,172.1 | 3,708.5 | 695.3 | (18.4) | 1,859.6 | (797.8) | 5,168.7 | 3,617.6 |
| 5 | 17.50% | 8,123.0 | 1,847.9 | 1,443.3 | 4,831.8 | 4,177.5 | 3,713.4 | 696.3 | (23.7) | 1,863.5 | (801.4) | 5,207.7 | 3,333.9 |
| 6 | 17.00% | 7,931.4 | 1,809.9 | 1,407.9 | 4,713.6 | 4,105.7 | 3,405.8 | 671.8 | 759.7 | 1,403.1 | (388.8) | 4,896.0 | 2,866.8 |
| 7 | 16.50% | 7,766.0 | 1,791.4 | 1,374.2 | 4,600.4 | 4,047.7 | 3,106.4 | 649.5 | 706.9 | 1,243.8 | (344.6) | 4,762.1 | 2,550.5 |
| 8 | 16.00% | 7,624.0 | 1,775.0 | 1,345.3 | 4,503.7 | 4,002.6 | 2,811.4 | 629.0 | 663.9 | 1,082.6 | (296.7) | 4,642.9 | 2,274.5 |
| 9 | 15.50% | 7,503.3 | 1,760.9 | 1,320.7 | 4,421.6 | 3,969.5 | 2,517.2 | 609.9 | 629.7 | 917.7 | (245.0) | 4,536.5 | 2,032.7 |
| 10 | 15.00% | 7,401.9 | 1,749.3 | 1,300.1 | 4,352.5 | 3,947.7 | 2,220.6 | 592.2 | 603.6 | 747.3 | (188.9) | 4,441.2 | 1,820.1 |

### Operating balance sheet

| P | Net working capital | Long-term operating assets | Invested capital | Financing debt | Owners’ operating capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (18,104.8) | 83,860.5 | 65,755.7 | 41,287.4 | 24,468.3 | 0.0 |
| 2 | (18,112.4) | 82,705.8 | 64,593.4 | 40,496.2 | 24,097.2 | 0.0 |
| 3 | (18,125.5) | 81,551.8 | 63,426.3 | 39,701.8 | 23,724.5 | 0.0 |
| 4 | (18,143.9) | 80,398.2 | 62,254.3 | 38,904.0 | 23,350.3 | 0.0 |
| 5 | (18,167.6) | 79,244.6 | 61,077.0 | 38,102.6 | 22,974.3 | 0.0 |
| 6 | (17,408.0) | 77,913.7 | 60,505.8 | 37,713.8 | 22,791.9 | 0.0 |
| 7 | (16,701.1) | 76,700.7 | 59,999.6 | 37,369.3 | 22,630.3 | 0.0 |
| 8 | (16,037.2) | 75,600.8 | 59,563.7 | 37,072.6 | 22,491.1 | 0.0 |
| 9 | (15,407.4) | 74,611.2 | 59,203.8 | 36,827.6 | 22,376.2 | 0.0 |
| 10 | (14,803.9) | 73,730.1 | 58,926.2 | 36,638.6 | 22,287.5 | 0.0 |

No moat is assumed beyond period 10, so `R = r = 9.33%` and period-11 reinvestment is 37.51% of NOPAT. Period-11 NOPAT is `$5,899.0 million`, net investment `$2,212.9 million`, and owner cash flow `$3,852.3 million`; terminal value is `$66,077.3 million`.

Value bridge: `$30,466.2 million` explicit PV + `$27,080.6 million` terminal PV + `$14,550.7 million` excess assets = `$72,097.5 million` unfloored and floored equity, or **$91.30 per share**.

## O4 — Acquisition drag

Period-1 revenue of `$49,713.9 million [D/J]` includes acquired growth, while the 18.5% margin reflects integration, retention and duplicate-platform expense. Recurring acquisition cash is substantially higher than in O1 or O2.

### Segment revenue

| P | Sales | Service | Platform/data | Marketing | Integration/analytics | Professional | Total |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,384.7 | 11,483.6 | 12,074.1 | 6,071.0 | 7,515.5 | 2,185.0 | 49,713.9 |
| 2 | 11,215.5 | 12,517.1 | 13,523.0 | 6,556.7 | 8,267.1 | 2,228.7 | 54,308.0 |
| 3 | 12,112.7 | 13,643.7 | 15,145.7 | 7,081.3 | 9,093.8 | 2,273.3 | 59,350.4 |
| 4 | 13,081.7 | 14,871.6 | 16,963.2 | 7,647.8 | 10,003.2 | 2,318.7 | 64,886.2 |
| 5 | 14,128.2 | 16,210.0 | 18,998.8 | 8,259.6 | 11,003.5 | 2,365.1 | 70,965.2 |
| 6 | 15,117.2 | 17,474.4 | 20,936.7 | 8,837.8 | 11,949.8 | 2,407.7 | 76,723.5 |
| 7 | 16,024.3 | 18,627.7 | 22,695.4 | 9,368.0 | 12,810.2 | 2,446.2 | 81,971.7 |
| 8 | 16,825.5 | 19,633.6 | 24,193.3 | 9,836.4 | 13,553.1 | 2,480.4 | 86,522.4 |
| 9 | 17,498.5 | 20,458.2 | 25,354.5 | 10,229.9 | 14,149.5 | 2,510.2 | 90,200.8 |
| 10 | 18,023.4 | 21,072.0 | 26,115.2 | 10,536.8 | 14,574.0 | 2,535.3 | 92,856.7 |

### Income and owner cash flow

| P | Op. margin | Operating income | Interest | Tax | Net income | SBC expense | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18.50% | 9,197.1 | 1,896.2 | 1,679.2 | 5,621.6 | 4,971.4 | 4,722.8 | 745.7 | (2,259.0) | 6,308.8 | 49.5 | 5,598.4 | 5,120.7 |
| 2 | 18.50% | 10,047.0 | 1,898.6 | 1,874.1 | 6,274.3 | 5,430.8 | 5,159.3 | 814.6 | (1,798.1) | 4,318.4 | (1,241.8) | 6,856.8 | 5,736.5 |
| 3 | 18.50% | 10,979.8 | 1,839.6 | 2,102.2 | 7,038.0 | 5,935.0 | 5,638.3 | 890.3 | (1,973.6) | 4,721.8 | (1,361.2) | 7,676.5 | 5,874.2 |
| 4 | 18.50% | 12,003.9 | 1,775.0 | 2,352.7 | 7,876.3 | 6,488.6 | 6,164.2 | 973.3 | (2,166.7) | 5,164.8 | (1,492.6) | 8,576.5 | 6,002.8 |
| 5 | 18.50% | 13,128.6 | 1,704.1 | 2,627.6 | 8,796.9 | 7,096.5 | 6,741.7 | 1,064.5 | (2,379.4) | 5,651.5 | (1,637.1) | 9,564.9 | 6,123.3 |
| 6 | 18.40% | 14,117.1 | 1,626.3 | 2,872.9 | 9,617.9 | 7,518.9 | 6,751.7 | 1,150.9 | (1,311.6) | 5,366.3 | (1,052.4) | 10,111.7 | 5,920.9 |
| 7 | 18.30% | 15,000.8 | 1,576.3 | 3,087.6 | 10,336.9 | 7,869.3 | 6,639.7 | 1,229.6 | (983.1) | 4,973.3 | (966.5) | 10,790.3 | 5,779.1 |
| 8 | 18.20% | 15,747.1 | 1,530.4 | 3,269.8 | 10,946.8 | 8,133.1 | 6,402.7 | 1,297.8 | (606.9) | 4,444.2 | (862.8) | 11,351.6 | 5,560.9 |
| 9 | 18.10% | 16,326.4 | 1,489.4 | 3,412.5 | 11,424.4 | 8,298.5 | 6,043.5 | 1,353.0 | (196.6) | 3,790.8 | (746.1) | 11,774.5 | 5,275.8 |
| 10 | 18.00% | 16,714.2 | 1,454.0 | 3,509.9 | 11,750.4 | 8,357.1 | 5,571.4 | 1,392.8 | 231.2 | 3,032.7 | (622.5) | 12,042.4 | 4,935.4 |

### Operating balance sheet

| P | Net working capital | Long-term operating assets | Invested capital | Financing debt | Owners’ operating capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (19,458.0) | 83,279.0 | 63,821.0 | 39,970.5 | 23,850.5 | 0.0 |
| 2 | (21,256.2) | 83,252.8 | 61,996.6 | 38,728.6 | 23,268.0 | 0.0 |
| 3 | (23,229.7) | 83,226.6 | 59,996.8 | 37,367.4 | 22,629.4 | 0.0 |
| 4 | (25,396.4) | 83,200.5 | 57,804.0 | 35,874.8 | 21,929.2 | 0.0 |
| 5 | (27,775.8) | 83,174.7 | 55,398.9 | 34,237.7 | 21,161.2 | 0.0 |
| 6 | (29,087.4) | 82,940.2 | 53,852.8 | 33,185.2 | 20,667.5 | 0.0 |
| 7 | (30,070.5) | 82,503.3 | 52,432.8 | 32,218.7 | 20,214.1 | 0.0 |
| 8 | (30,677.4) | 81,842.7 | 51,165.3 | 31,355.9 | 19,809.4 | 0.0 |
| 9 | (30,873.9) | 80,943.1 | 50,069.1 | 30,609.8 | 19,459.4 | 0.0 |
| 10 | (30,642.7) | 79,797.3 | 49,154.6 | 29,987.3 | 19,167.3 | 0.0 |

Period-11 NOPAT is `$13,320.4 million`; 29.17% is reinvested at `R = 12%`. Period-11 owner cash flow is `$10,983.0 million`, producing an undiscounted terminal value of `$188,388.0 million`.

Value bridge: `$56,329.3 million` explicit PV + `$77,207.5 million` terminal PV + `$14,550.7 million` excess assets = `$148,087.5 million` unfloored and floored equity, or **$187.54 per share**.

## O5 — Severe impairment

This is a recovery valuation, not a going concern. Net excess assets are retained at their modeled amount, while net operating capital receives only a 25% recovery because most reported long-term operating assets are goodwill, acquired intangibles, capitalized commissions and customer-dependent assets.

| Recovery item | Amount |
|---|---:|
| Net excess assets | 14,550.7 |
| 25% of opening operating capital of 63,748.3 | 15,937.1 |
| Recovery assets | 30,487.8 |
| Financing debt and finance leases | (39,921.0) |
| Unfloored common recovery | **(9,433.2)** |
| Unfloored per share | **$(11.95)** |
| Floored per share | **$0.00** |

No separate value is assigned to future operations. The 25% recovery is a judgment, not a current indication of distress. Salesforce presently has strong cash generation, covenant compliance and an undrawn revolver; the case instead implements the weigh stage’s remote trust-destroying incident.

## Material assumptions

### First-period construction

FY2027 revenue starts from guidance midpoint `$46,250 million [D]`, allocated `[J]` as Sales $9,750 million, Service $10,700 million, Platform/data $11,000 million, Marketing $5,700 million, Integration/analytics $6,950 million and Professional services $2,150 million. Salesforce does not provide comparable detailed FY2027 guidance after changing its product presentation. Period 1 blends 68/365 of this base with 297/365 of each outcome’s FY2028 run rate.

Management guided to FY2027 revenue of $46.1–$46.4 billion, GAAP operating margin of 20.1%, SBC of 9.0% of revenue and capex of approximately 1.5% of revenue. The guide includes approximately $200 million from Contentful and Fin and slightly more than three points of Informatica growth. ([Salesforce Q2 FY2027 results, “Guidance” and reconciliation](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx), retrieved 2026-11-24.)

Braze’s `$5,660 million [S]` enterprise value is included as period-1 acquisition reinvestment in every going concern because Salesforce expects the cash transaction to close in FY2028. Non-closing would reduce period-1 reinvestment but does not itself change an outcome’s operating cause. ([Salesforce, “Salesforce Signs Definitive Agreement to Acquire Braze,” transaction details](https://www.sec.gov/Archives/edgar/data/1108524/000119312526425881/d516983dex991.htm), retrieved 2026-11-24.)

### Outcome driver assumptions

The figures before the arrow apply through period 5; period-10 figures follow the arrow.

| Driver | O1 | O2 | O3 | O4 |
|---|---|---|---|---|
| Sales growth | 10.0% → 4.5% | 6.0% → 3.5% | (1.0)% → 2.0% | 8.0% → 3.0% |
| Service growth | 12.0% → 5.0% | 7.0% → 3.5% | 1.0% → 2.0% | 9.0% → 3.0% |
| Platform/data growth | 18.0% → 5.5% | 9.0% → 3.5% | 2.0% → 2.0% | 12.0% → 3.0% |
| Marketing growth | 10.0% → 4.5% | 5.0% → 3.5% | (2.0)% → 2.0% | 8.0% → 3.0% |
| Integration/analytics growth | 12.0% → 5.0% | 7.0% → 3.5% | 0.0% → 2.0% | 10.0% → 3.0% |
| Professional-services growth | 0.0% → 2.0% | 0.0% → 2.0% | (5.0)% → 0.0% | 2.0% → 1.0% |
| GAAP operating margin | 21.5% → 30.0% | 20.5% → 25.0% | 17.5% → 15.0% | 18.5% → 18.0% |
| SBC/revenue, included in expenses | 8.0% → 6.0% | 8.0% → 6.0% | 9.0% → 8.0% | 10.0% → 9.0% |
| D&A/revenue | 8.5% → 5.0% | 8.5% → 5.0% | 8.0% → 4.5% | 9.5% → 6.0% |
| Capex/revenue | 1.5% → 1.8% | 1.5% → 1.5% | 1.5% → 1.2% | 1.5% → 1.5% |
| Net working capital/revenue | (39.14)% → (36.0)% | (39.14)% → (35.0)% | (39.14)% → (30.0)% | (39.14)% → (33.0)% |
| Contract asset/revenue | 11.25% → 10.0% | 11.25% → 10.0% | 11.25% → 8.0% | 11.25% → 11.0% |
| Acquisition reinvestment/revenue after P1 | 2.0% → 1.0% | 3.0% → 1.5% | 4.0% → 2.0% | 7.0% → 3.0% |

Revenue assumptions implement the four causes retained by the weigh stage. Q2 cRPO grew 14%, RPO grew 11%, and subscription revenue grew 12%, but acquisition contribution and changing management-defined AI metrics prevent those rates from being treated as wholly organic. ([Salesforce Q2 FY2027 results, financial highlights and RPO table](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx), retrieved 2026-11-24.)

### Cross-outcome accounting and financing assumptions

| Assumption | Value and outcomes | Evidence and treatment |
|---|---|---|
| Tax rate | 23.0% `[J]`, O1–O4 | Close to Salesforce’s FY2027 22.3% GAAP guide and above the 21% federal statutory rate, allowing for state and foreign taxes. Tax credits and loss carryforwards are not separately valued because disclosed balances are small relative to projected taxable income. [Salesforce Q2 guidance](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx); [IRS, corporate tax rate](https://www.irs.gov/irm/part21/irm_21-007-004r), retrieved 2026-11-24. |
| Debt interest rate | 4.75% `[J]`, O1–O4 | Charged on opening financing debt. Current instruments range from 1.5% to 6.7%; the term loan recently averaged 4.24%. Existing debt is assumed refinanced. [Q2 Form 10-Q, Note 8, Debt](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24. |
| Borrowing | `L × net investment`, O1–O4 | `L=68.07%`. Negative amounts repay debt. Debt never falls below zero. This mechanical leverage is high because the latest balance sheet follows the debt-funded ASR; the no-new-borrowing sensitivity tests its importance. |
| D&A | Outcome table above | D&A includes purchased-intangible, fixed-asset and ROU-asset amortization. July acquired-intangible amortization was $1.1 billion for six months, and July remaining acquired intangibles were $6.142 billion. [Q2 Form 10-Q, cash flows and Note 7](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24. |
| Other reinvestment | Contract-asset growth plus acquisitions | Capitalized contract costs principally comprise commissions, related payroll and partner success fees, amortized over two to four years. Acquisition spending is therefore modeled separately from capex. [FY2026 Form 10-K, Note 5, “Costs Capitalized to Obtain Revenue Contracts”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), retrieved 2026-11-24. |
| Strategic gains and income | Excluded, O1–O4 | Strategic-investment gains, cash interest and marketable-security income are excluded from forecast net income because the corresponding assets are added separately. |
| Restructuring | Remains inside margins | Salesforce recorded restructuring repeatedly; no blanket normalization add-back is made. |
| SBC | Expense, never added back | The forecasted GAAP margin includes SBC. Owner cash flow does not add it back, and the share count remains constant. |
| Long-term growth `g` | 3.5% `[J]`, all going concerns | Within two percentage points of every outcome’s period-10 revenue growth. It sits within CBO’s 2.7%–5.1% two-thirds range for average nominal GDP growth through 2036. [CBO, “The Budget and Economic Outlook: 2026 to 2036,” Figure 2-8](https://www.cbo.gov/publication/62105), retrieved 2026-11-24. |
| Past ROIC | 11.40% `[D]` | TTM reported NOPAT of $6,726.0 million divided by $58,977.7 million average invested capital. It excludes strategic gains but does not add back restructuring. |
| Return on new capital | 12% in O1, O2 and O4; `r=9.33%` in O3 | The 12% assumption is only modestly above Salesforce’s past ROIC and far below Damodaran’s January 2026 22.95% normalized ROIC and 29.32% lease-and-R&D-adjusted after-tax ROIC for U.S. system/application software. [Damodaran, “Return on Capital by Sector,” Software (System & Application) row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), retrieved 2026-11-24. |

### Liability classification

- Operating leases are operating liabilities because the underlying offices, data centers and equipment support service delivery. The $2,455 million operating-lease liability and corresponding ROU assets remain in operating capital; lease expense remains in operating income.
- Finance leases are financing. The $633 million present-value liability is added to debt, and the associated interest is included in modeled financing cost.
- Salesforce disclosed operating and finance leases for offices, data centers and equipment, including $2,455 million and $633 million of respective liabilities at July 31. ([Q2 Form 10-Q, Note 5, “Leases”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24.)
- Unearned revenue, accounts payable, accrued compensation, deferred taxes and other noncurrent liabilities are operating or tax liabilities.
- No material defined-benefit pension obligation is separately disclosed, so none is modeled.
- The $5 billion undrawn revolver is liquidity, not debt or an asset.

### Limitations

The largest model uncertainties are the provisional ASR share count, the unreported post-July cash balance, the tax basis and liquidity of private strategic investments, the allocation of FY2027 revenue to legacy product categories, and acquisition purchase accounting. Product-level operating income is not disclosed, so all costs, SBC and unallocated expenses are applied through the companywide margin.

The operating balance sheet is condensed rather than a forecast of every GAAP account. It balances each year through:

`invested capital = net working capital + long-term operating assets = financing debt + owners’ operating capital`.

The sharp decline in modeled invested capital in O1 and O2 reflects purchased-intangible amortization, favorable subscription working capital and debt repayment. It should not be interpreted as a forecast of reported total assets.

## Persistence

Adobe provides a mature subscription-software margin reference: Q3 2026 GAAP operating income of $2,354 million on $6,760 million revenue equals a 34.82% operating margin. ([Adobe FY2026 Q3 Form 10-Q, statements of income](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), retrieved 2026-11-24.)

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 30.0% | Below Adobe’s 34.82% GAAP margin | Structural customer-data, workflow and ecosystem position strengthened by the agentic control plane | 12.0% | Salesforce past ROIC 11.40%; software normalized ROIC 22.95% |
| O2 | 25.0% | Below Adobe and consistent with partial scale leverage | Structural embedded system-of-record and workflow captivity; no separate Agentforce moat | 12.0% | Same benchmark |
| O3 | 15.0% | Judgment between Salesforce’s present margin and a materially weakened platform | None | 9.33% | None; equals `r` |
| O4 | 18.0% | Near Salesforce’s TTM 19.88% despite continuing integration drag | Original CRM workflow/customer-captivity moat survives; acquired assets add no new moat | 12.0% | Same benchmark |

## Sensitivities

“Without new borrowing” permits repayment when net investment is negative but prohibits positive borrowing; terminal debt financing is zero. “Ratios held” freezes operating margin, capex/revenue, D&A/revenue and working-capital/revenue at period-5 levels through period 10 and the terminal margin. Values are dollars per share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $452.57 | $313.79 | $320.08 | $300.23 |
| O2 | $263.10 | $188.88 | $191.01 | $196.64 |
| O3 | $103.13 | $82.59 | $77.10 | $104.64 |
| O4 | $222.82 | $162.54 | $163.97 | $197.61 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic control plane | 0.25 | $371.11 |
| O2 | Durable incumbent | 0.40 | $219.61 |
| O3 | Interface erosion | 0.25 | $91.30 |
| O4 | Acquisition drag | 0.08 | $187.54 |
| O5 | Severe impairment | 0.02 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$218.45** |