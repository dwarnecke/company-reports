# QNT model — Quantinuum Inc.

**Constants:** `r = 9.33% = 4.92%` nominal 10-year Treasury par yield dated 2026-11-23 (S1) `+ 4.41%` November 2026 implied U.S. equity-risk premium, trailing 12 months with adjusted payout (S2); valuation date `2026-11-24`; diluted economic shares `271.590237m (D)`; excess assets `$1,776.759m (D/J)`; debt share `L = 5.5702% (D)`; units are USD millions except percentages and per-share values.

`(S)` denotes sourced, `(D)` derived and `(J)` judgment. Forecast schedule figures are derived from the assumptions identified as judgments below. Period 1 runs from November 25, 2026 through November 24, 2027; period 10 ends November 24, 2036.

## Sources

- **S1 — U.S. Department of the Treasury, “Daily Treasury Rates.”** [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 2026 table, “10 Yr” column, November 23, 2026 row; methodology below the table. The latest available observation before the valuation date was 4.92%. Retrieved 2026-11-24.
- **S2 — Aswath Damodaran, NYU Stern, “Damodaran On-line Home Page.”** [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), line headed “Implied ERP on November 1, 2026,” reporting 4.41% for the trailing 12-month adjusted-payout method. Retrieved 2026-11-24.
- **S3 — Quantinuum Inc., Form 10-Q for the quarter ended September 30, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), cover; Part I Item 1 balance sheet and cash-flow statement; Notes 6–9 and 11–17; MD&A “Results of Operations” and “Liquidity and Capital Resources.” Retrieved 2026-11-24.
- **S4 — Quantinuum Inc., “Quantinuum Reports Third Quarter 2026 Results and Raises Full-Year Revenue Outlook.”** [SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), Financial Highlights, Product Technology & Supply Chain, Software and Financial Outlook. Retrieved 2026-11-24.
- **S5 — Quantinuum Inc., final prospectus dated June 3, 2026.** [SEC Form 424B4](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), audited financial statements F-6–F-10, Notes 5–7 and Note 15 “Income Taxes,” pp. F-31–F-32. Retrieved 2026-11-24.
- **S6 — Federal Reserve, “September 16, 2026: FOMC Projections Materials.”** [Summary of Economic Projections, accessible table](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1, longer-run median real GDP growth and PCE inflation. Retrieved 2026-11-24.
- **S7 — International Business Machines Corporation, 2025 Form 10-K.** [SEC filing](https://www.sec.gov/Archives/edgar/data/51143/000005114326000010/ibm-20251231_d2.htm), Item 7 segment results, Software, Consulting and Infrastructure discussions, approximately pp. 17–23. Retrieved 2026-11-24.
- **S8 — Keysight Technologies, Inc., 2025 Form 10-K.** [SEC annual report](https://www.sec.gov/Archives/edgar/data/1601046/000114036126002385/ny20058135x4_ars.pdf), Item 7 pp. 36–39; balance sheet p. 59; Note 11 debt; segment note. Retrieved 2026-11-24.

The reproducible calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261124T201948Z-947e/workings/03-model-dcf.ps1). It uses `[decimal]` arithmetic, begins with a `1.2 + 3.4 = 4.6` check, builds discount factors by repeated multiplication, verifies that probabilities sum to one and verifies every annual balance sheet.

## Valuation-date adjustments and mechanics

September 30 cash was $1,936.114m. No newer cash balance was disclosed through the November 9 filing. I estimate the 55-day movement to the valuation date using 9M 2026 operating cash use plus capex:

`cash use = ($229.912m + $64.705m) / 273 × 55 = $59.355m (D)`

Estimated valuation-date cash is therefore $1,876.759m. A $100m minimum operating balance is retained `(J)`, leaving $1,776.759m of excess assets. No CHIPS proceeds are included: up to $100m was conditionally available for eligible costs, but nothing had been drawn at September 30 and the money is restricted to approved project costs. No trapped cash was disclosed; treating the estimated balance as accessible is a judgment. (S3)

Financing debt is $63.926m: $4.607m current license payable, $55.345m non-current license payable and $3.974m accrued license interest. Operating-lease liabilities of $31.995m are operating because lease expense is included in operating expenses; they are netted with the related $30.171m ROU asset. The $0.605m of other liabilities is also operating. No pension liability was disclosed. (S3)

Valuation-date invested capital is:

`($2,919.836m reported equity − $59.355m estimated cash use) + $63.926m financing debt − $1,776.759m excess assets = $1,147.648m (D)`

Thus `L = $63.926m / $1,147.648m = 5.5702%`. Each base period borrows 5.5702% of net investment, subject to debt not falling below zero. Interest is charged on opening financing debt at `r`; the license debt is treated as refinanced. Operating leases, customer advances and trade funding remain in operating working capital.

The opening net operating balance sheet is:

- Operating cash: $100.000m `(J)`.
- Operating NWC: $14.341m `(D)`.
- Net long-lived operating assets: $1,033.307m `(D)`, comprising PP&E, goodwill, intangibles and ROU assets net of operating-lease liabilities.
- Net operating assets: $1,147.648m.
- Financing debt: $63.926m.
- Owner capital: $1,083.722m.

Interest income from excess cash is excluded from forecast income because the underlying cash is added separately to equity value. SBC remains an expense and is never added back. The share count stays at 271.590237m; owners fund forecast shortfalls without new shares, as required.

## O1 — Platform leader

This outcome assumes broad recurring hardware, cloud and application adoption. Period-10 revenue reaches $986.963m and operating margin reaches 22%. Management’s Sol and Apollo schedules and the $149.4m RPO support the possibility, but neither establishes production demand or unit economics. (S3, S4)

### Income and owner cash-flow schedule

| P | Hardware | Cloud/software | Revenue | Op. cost before D&A/SBC | D&A | SBC | EBIT | Interest | Cash tax | Net income | Capex | ΔNWC | Other reinvestment | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18.0 | 40.1 | 58.0 | 275.6 | 40.6 | 89.9 | -348.2 | 6.0 | 0.0 | -354.1 | 92.8 | -2.7 | 14.5 | 3.6 | -414.5 | -379.2 |
| 2 | 35.9 | 68.1 | 104.0 | 280.9 | 57.2 | 78.0 | -312.1 | 6.3 | 0.0 | -318.4 | 104.0 | 7.1 | 15.6 | 3.9 | -384.1 | -321.3 |
| 3 | 64.7 | 112.3 | 177.1 | 256.7 | 70.8 | 62.0 | -212.5 | 6.7 | 0.0 | -219.1 | 123.9 | 9.6 | 17.7 | 4.5 | -295.1 | -225.8 |
| 4 | 110.0 | 174.1 | 284.1 | 267.1 | 79.6 | 51.1 | -113.7 | 7.1 | 0.0 | -120.7 | 113.7 | 11.5 | 19.9 | 3.6 | -182.5 | -127.7 |
| 5 | 165.0 | 252.5 | 417.5 | 292.2 | 83.5 | 41.7 | 0.0 | 7.4 | 0.0 | -7.4 | 104.4 | 14.5 | 20.9 | 3.1 | -60.5 | -38.7 |
| 6 | 222.7 | 340.9 | 563.6 | 394.5 | 84.5 | 39.5 | 45.1 | 7.7 | 0.0 | 37.4 | 101.5 | 13.4 | 22.5 | 2.9 | -12.5 | -7.3 |
| 7 | 278.4 | 426.1 | 704.5 | 486.1 | 84.5 | 35.2 | 98.6 | 8.0 | 0.0 | 90.7 | 98.6 | 16.9 | 21.1 | 2.9 | 41.4 | 22.2 |
| 8 | 328.5 | 502.8 | 831.3 | 565.3 | 83.1 | 33.3 | 149.6 | 8.3 | 0.0 | 141.4 | 99.8 | 15.2 | 20.8 | 2.9 | 91.7 | 44.9 |
| 9 | 368.0 | 563.1 | 931.1 | 614.5 | 83.8 | 37.2 | 195.5 | 8.5 | 0.0 | 187.0 | 102.4 | 12.0 | 18.6 | 2.7 | 140.5 | 63.0 |
| 10 | 390.0 | 596.9 | 987.0 | 651.4 | 79.0 | 39.5 | 217.1 | 8.8 | 0.0 | 208.3 | 98.7 | 6.7 | 19.7 | 2.6 | 164.7 | 67.5 |

### Operating balance sheet

| P | Operating cash | NWC | Net long-lived assets | Net operating assets | Financing debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100.0 | 11.6 | 1,100.0 | 1,211.6 | 67.5 | 1,144.2 | 0.000000 |
| 2 | 100.0 | 18.7 | 1,162.5 | 1,281.2 | 71.4 | 1,209.8 | 0.000000 |
| 3 | 100.0 | 28.3 | 1,233.3 | 1,361.6 | 75.8 | 1,285.8 | 0.000000 |
| 4 | 100.0 | 39.8 | 1,287.3 | 1,427.0 | 79.5 | 1,347.6 | 0.000000 |
| 5 | 100.0 | 54.3 | 1,329.0 | 1,483.3 | 82.6 | 1,400.7 | 0.000000 |
| 6 | 100.0 | 67.6 | 1,368.5 | 1,536.1 | 85.6 | 1,450.5 | 0.000000 |
| 7 | 100.0 | 84.5 | 1,403.7 | 1,588.2 | 88.5 | 1,499.8 | 0.000000 |
| 8 | 100.0 | 99.8 | 1,441.1 | 1,640.9 | 91.4 | 1,549.5 | 0.000000 |
| 9 | 100.0 | 111.7 | 1,478.3 | 1,690.1 | 94.1 | 1,595.9 | 0.000000 |
| 10 | 100.0 | 118.4 | 1,517.8 | 1,736.3 | 96.7 | 1,639.5 | 0.000000 |

### O1 valuation

Period-11 revenue is $1,026.441m, EBIT $225.817m, NOPAT $178.395m and net income $171.267m. With `R = 12%`, period-11 reinvestment is $59.465m, net borrowing $3.312m and owner cash flow $115.114m.

| Component | Value |
|---|---:|
| PV, periods 1–10 | -$902.507 |
| Terminal value at period 10 | $2,159.741 |
| PV of terminal value | $885.132 |
| Excess assets | $1,776.759 |
| Unfloored equity value | $1,759.385 |
| Unfloored value/share | $6.48 |
| Floored value/share | **$6.48** |

The large terminal franchise only approximately offsets the capital consumed before scale. Consequently, even this successful outcome is worth slightly less than current excess cash per share.

## O2 — Sovereign specialist

This path assumes continued sovereign, government and scientific procurement without mass-market economics. Period-10 revenue reaches $164.742m and operating margin 8%. Government demand and RPO support survival, while concentration and bespoke support costs limit scale. (S3, S4)

### Income and owner cash-flow schedule

| P | Hardware | Cloud/research/support | Revenue | Op. cost before D&A/SBC | D&A | SBC | EBIT | Interest | Cash tax | Net income | Capex | ΔNWC | Other reinvestment | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.5 | 31.1 | 44.5 | 245.0 | 31.2 | 80.2 | -311.8 | 6.0 | 0.0 | -317.8 | 66.8 | -1.0 | 8.9 | 2.4 | -358.9 | -328.3 |
| 2 | 17.5 | 41.9 | 59.5 | 199.2 | 32.7 | 65.4 | -237.9 | 6.2 | 0.0 | -244.0 | 59.5 | 3.3 | 8.9 | 2.2 | -280.8 | -235.0 |
| 3 | 21.9 | 54.5 | 76.4 | 145.2 | 30.6 | 53.5 | -152.9 | 6.4 | 0.0 | -159.2 | 53.5 | 3.2 | 7.6 | 1.9 | -191.2 | -146.3 |
| 4 | 26.3 | 68.2 | 94.4 | 120.9 | 30.2 | 37.8 | -94.4 | 6.6 | 0.0 | -101.0 | 47.2 | 2.8 | 7.6 | 1.5 | -126.8 | -88.8 |
| 5 | 30.2 | 81.8 | 112.0 | 100.8 | 28.0 | 28.0 | -44.8 | 6.7 | 0.0 | -51.5 | 39.2 | 2.0 | 6.7 | 1.1 | -70.3 | -45.0 |
| 6 | 33.3 | 94.1 | 127.3 | 91.7 | 25.5 | 22.9 | -12.7 | 6.8 | 0.0 | -19.5 | 31.8 | 0.8 | 6.4 | 0.8 | -32.3 | -18.9 |
| 7 | 35.9 | 103.5 | 139.4 | 96.2 | 23.7 | 16.7 | 2.8 | 6.9 | 0.0 | -4.1 | 27.9 | 2.4 | 5.6 | 0.7 | -15.6 | -8.3 |
| 8 | 38.1 | 111.7 | 149.8 | 107.9 | 22.5 | 12.0 | 7.5 | 6.9 | 0.0 | 0.5 | 27.0 | 2.1 | 4.5 | 0.6 | -9.9 | -4.9 |
| 9 | 40.0 | 118.4 | 158.4 | 117.2 | 20.6 | 9.5 | 11.1 | 7.0 | 0.0 | 4.1 | 25.3 | 1.7 | 4.0 | 0.6 | -5.8 | -2.6 |
| 10 | 41.6 | 123.2 | 164.7 | 123.6 | 19.8 | 8.2 | 13.2 | 7.1 | 0.0 | 6.1 | 24.7 | 1.3 | 3.3 | 0.5 | -2.9 | -1.2 |

### Operating balance sheet

| P | Operating cash | NWC | Net long-lived assets | Net operating assets | Financing debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100.0 | 13.4 | 1,077.9 | 1,191.2 | 66.4 | 1,124.9 | 0.000000 |
| 2 | 100.0 | 16.6 | 1,113.5 | 1,230.2 | 68.5 | 1,161.7 | 0.000000 |
| 3 | 100.0 | 19.9 | 1,144.1 | 1,264.0 | 70.4 | 1,193.6 | 0.000000 |
| 4 | 100.0 | 22.7 | 1,168.7 | 1,291.3 | 71.9 | 1,219.4 | 0.000000 |
| 5 | 100.0 | 24.6 | 1,186.6 | 1,311.2 | 73.0 | 1,238.2 | 0.000000 |
| 6 | 100.0 | 25.5 | 1,199.3 | 1,324.8 | 73.8 | 1,251.0 | 0.000000 |
| 7 | 100.0 | 27.9 | 1,209.1 | 1,336.9 | 74.5 | 1,262.5 | 0.000000 |
| 8 | 100.0 | 30.0 | 1,218.1 | 1,348.0 | 75.1 | 1,272.9 | 0.000000 |
| 9 | 100.0 | 31.7 | 1,226.8 | 1,358.4 | 75.7 | 1,282.8 | 0.000000 |
| 10 | 100.0 | 32.9 | 1,235.0 | 1,368.0 | 76.2 | 1,291.8 | 0.000000 |

### O2 valuation

Period-11 revenue is $171.332m, EBIT $13.707m, NOPAT $10.828m and net income $5.212m. With no period-10 moat, `R = r = 9.33%`; period-11 reinvestment is $4.642m, net borrowing $0.259m and owner cash flow $0.828m.

| Component | Value |
|---|---:|
| PV, periods 1–10 | -$879.208 |
| Terminal value at period 10 | $15.538 |
| PV of terminal value | $6.368 |
| Excess assets | $1,776.759 |
| Unfloored equity value | $903.919 |
| Unfloored value/share | $3.33 |
| Floored value/share | **$3.33** |

The outcome consumes substantial capital while maintaining the hardware organization and reaches only modest terminal profitability.

## O3 — Software survivor

Hardware revenue contracts toward zero while Nexus, TKET, applications and security tools become independently useful. Period-10 revenue is $189.206m, almost entirely software and services, with an 18% margin. The filed evidence supports cross-platform design but does not disclose independent software revenue, retention or contribution margins. (S3, S4)

### Income and owner cash-flow schedule

| P | Hardware | Software/services | Revenue | Op. cost before D&A/SBC | D&A | SBC | EBIT | Interest | Cash tax | Net income | Capex | ΔNWC | Other reinvestment | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.7 | 37.4 | 40.1 | 175.4 | 30.0 | 74.9 | -240.3 | 6.0 | 0.0 | -246.3 | 36.0 | -8.3 | 8.0 | 0.3 | -251.7 | -230.2 |
| 2 | 1.9 | 50.4 | 52.3 | 125.6 | 26.2 | 57.6 | -157.0 | 6.0 | 0.0 | -163.0 | 26.2 | 1.3 | 7.8 | 0.5 | -171.6 | -143.6 |
| 3 | 1.3 | 68.1 | 69.4 | 85.4 | 22.2 | 45.1 | -83.3 | 6.0 | 0.0 | -89.3 | 20.8 | 1.7 | 6.9 | 0.4 | -96.2 | -73.6 |
| 4 | 1.0 | 88.5 | 89.5 | 74.3 | 19.7 | 31.3 | -35.8 | 6.1 | 0.0 | -41.9 | 17.9 | 1.7 | 7.2 | 0.4 | -48.6 | -34.0 |
| 5 | 0.8 | 110.6 | 111.4 | 70.2 | 16.7 | 24.5 | 0.0 | 6.1 | 0.0 | -6.1 | 16.7 | 1.5 | 6.7 | 0.5 | -13.9 | -8.9 |
| 6 | 0.7 | 132.8 | 133.4 | 89.4 | 13.3 | 20.0 | 10.7 | 6.2 | 0.0 | 4.5 | 13.3 | 1.1 | 6.7 | 0.4 | -2.8 | -1.6 |
| 7 | 0.6 | 152.7 | 153.3 | 104.2 | 12.3 | 15.3 | 21.5 | 6.2 | 0.0 | 15.3 | 12.3 | 2.0 | 6.1 | 0.5 | 7.6 | 4.1 |
| 8 | 0.5 | 167.9 | 168.5 | 117.1 | 11.0 | 11.8 | 28.6 | 6.2 | 0.0 | 22.4 | 11.8 | 1.5 | 5.1 | 0.4 | 15.4 | 7.5 |
| 9 | 0.5 | 179.7 | 180.2 | 128.9 | 9.9 | 9.0 | 32.4 | 6.3 | 0.0 | 26.2 | 10.8 | 1.2 | 4.5 | 0.4 | 19.9 | 8.9 |
| 10 | 0.5 | 188.7 | 189.2 | 138.1 | 9.5 | 7.6 | 34.1 | 6.3 | 0.0 | 27.7 | 11.4 | 0.9 | 3.8 | 0.4 | 21.5 | 8.8 |

### Operating balance sheet

| P | Operating cash | NWC | Net long-lived assets | Net operating assets | Financing debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100.0 | 6.0 | 1,047.3 | 1,153.3 | 64.2 | 1,089.1 | 0.000000 |
| 2 | 100.0 | 7.3 | 1,055.2 | 1,162.5 | 64.8 | 1,097.7 | 0.000000 |
| 3 | 100.0 | 9.0 | 1,060.7 | 1,169.7 | 65.2 | 1,104.6 | 0.000000 |
| 4 | 100.0 | 10.7 | 1,066.1 | 1,176.8 | 65.6 | 1,111.3 | 0.000000 |
| 5 | 100.0 | 12.3 | 1,072.8 | 1,185.0 | 66.0 | 1,119.0 | 0.000000 |
| 6 | 100.0 | 13.3 | 1,079.5 | 1,192.8 | 66.4 | 1,126.4 | 0.000000 |
| 7 | 100.0 | 15.3 | 1,085.6 | 1,200.9 | 66.9 | 1,134.0 | 0.000000 |
| 8 | 100.0 | 16.8 | 1,091.5 | 1,208.3 | 67.3 | 1,141.0 | 0.000000 |
| 9 | 100.0 | 18.0 | 1,096.9 | 1,214.9 | 67.7 | 1,147.2 | 0.000000 |
| 10 | 100.0 | 18.9 | 1,102.6 | 1,221.5 | 68.0 | 1,153.4 | 0.000000 |

### O3 valuation

Period-11 revenue is $196.774m, EBIT $35.419m, NOPAT $27.981m and net income $22.966m. With a durable software-workflow moat, `R = 12%`; period-11 reinvestment is $9.327m, net borrowing $0.520m and owner cash flow $14.159m.

| Component | Value |
|---|---:|
| PV, periods 1–10 | -$462.480 |
| Terminal value at period 10 | $265.644 |
| PV of terminal value | $108.869 |
| Excess assets | $1,776.759 |
| Unfloored equity value | $1,423.149 |
| Unfloored value/share | $5.24 |
| Floored value/share | **$5.24** |

This outcome preserves more cash than O1 or O2 but produces a much smaller terminal business.

## O4 — Modality displaced

Quantinuum loses the architecture competition and rapidly reduces development spending. Revenue bottoms near $25.6m and reaches only $29.857m in period 10, with a 2% operating margin. The path retains value because retrenchment preserves more existing cash than the specialist path, not because the residual business is attractive.

### Income and owner cash-flow schedule

| P | Hardware | Services/licensing | Revenue | Op. cost before D&A/SBC | D&A | SBC | EBIT | Interest | Cash tax | Net income | Capex | ΔNWC | Other reinvestment | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.2 | 25.7 | 32.9 | 135.4 | 29.6 | 65.1 | -197.2 | 6.0 | 0.0 | -203.2 | 19.7 | -4.5 | 3.3 | -0.6 | -192.7 | -176.3 |
| 2 | 5.4 | 23.1 | 28.5 | 74.1 | 19.9 | 34.2 | -99.7 | 5.9 | 0.0 | -105.7 | 8.5 | -1.9 | 2.3 | -0.6 | -95.3 | -79.7 |
| 3 | 4.3 | 22.0 | 26.3 | 44.7 | 13.1 | 21.0 | -52.5 | 5.8 | 0.0 | -58.4 | 5.3 | -1.4 | 1.6 | -0.4 | -51.1 | -39.1 |
| 4 | 3.7 | 22.0 | 25.6 | 34.6 | 9.0 | 12.8 | -30.7 | 5.8 | 0.0 | -36.6 | 3.8 | -0.7 | 1.0 | -0.3 | -32.0 | -22.4 |
| 5 | 3.3 | 22.4 | 25.7 | 27.0 | 6.4 | 7.7 | -15.4 | 5.8 | 0.0 | -21.2 | 2.6 | -0.2 | 0.8 | -0.2 | -18.1 | -11.6 |
| 6 | 3.1 | 23.1 | 26.2 | 22.3 | 3.9 | 5.2 | -5.2 | 5.8 | 0.0 | -11.0 | 2.1 | -0.4 | 0.5 | -0.1 | -9.4 | -5.5 |
| 7 | 3.1 | 24.0 | 27.1 | 22.0 | 2.7 | 3.8 | -1.4 | 5.8 | 0.0 | -7.1 | 1.9 | 0.2 | 0.4 | 0.0 | -6.9 | -3.7 |
| 8 | 3.2 | 24.9 | 28.1 | 23.1 | 2.3 | 2.8 | 0.0 | 5.8 | 0.0 | -5.8 | 1.7 | 0.2 | 0.3 | 0.0 | -5.7 | -2.8 |
| 9 | 3.3 | 25.7 | 29.0 | 24.6 | 1.7 | 2.3 | 0.3 | 5.8 | 0.0 | -5.5 | 1.4 | 0.2 | 0.3 | 0.0 | -5.6 | -2.5 |
| 10 | 3.4 | 26.5 | 29.9 | 26.0 | 1.5 | 1.8 | 0.6 | 5.8 | 0.0 | -5.2 | 1.5 | 0.2 | 0.3 | 0.0 | -5.6 | -2.3 |

### Operating balance sheet

| P | Operating cash | NWC | Net long-lived assets | Net operating assets | Financing debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100.0 | 9.9 | 1,026.7 | 1,136.6 | 63.3 | 1,073.3 | 0.000000 |
| 2 | 100.0 | 8.0 | 1,017.6 | 1,125.6 | 62.7 | 1,062.9 | 0.000000 |
| 3 | 100.0 | 6.6 | 1,011.3 | 1,117.9 | 62.3 | 1,055.6 | 0.000000 |
| 4 | 100.0 | 5.9 | 1,007.2 | 1,113.1 | 62.0 | 1,051.1 | 0.000000 |
| 5 | 100.0 | 5.7 | 1,004.1 | 1,109.8 | 61.8 | 1,048.0 | 0.000000 |
| 6 | 100.0 | 5.2 | 1,002.8 | 1,108.1 | 61.7 | 1,046.3 | 0.000000 |
| 7 | 100.0 | 5.4 | 1,002.4 | 1,107.8 | 61.7 | 1,046.1 | 0.000000 |
| 8 | 100.0 | 5.6 | 1,002.1 | 1,107.8 | 61.7 | 1,046.1 | 0.000000 |
| 9 | 100.0 | 5.8 | 1,002.1 | 1,107.9 | 61.7 | 1,046.2 | 0.000000 |
| 10 | 100.0 | 6.0 | 1,002.4 | 1,108.4 | 61.7 | 1,046.7 | 0.000000 |

### O4 valuation

Period-11 revenue is $31.051m, EBIT $0.621m and NOPAT $0.491m. Interest leaves net income negative $5.139m. With no moat, `R = r`; period-11 net investment is $0.210m and owner cash flow is negative $5.338m.

| Component | Value |
|---|---:|
| PV, periods 1–10 | -$345.852 |
| Terminal value at period 10 | -$100.149 |
| PV of terminal value | -$41.044 |
| Excess assets | $1,776.759 |
| Unfloored equity value | $1,389.863 |
| Unfloored value/share | $5.12 |
| Floored value/share | **$5.12** |

O4 exceeds O2 because the assumed rapid cost reduction preserves approximately $533m more explicit-period present value. If management cannot retrench as assumed, the path moves toward O5.

## O5 — Capital failure

O5 is valued as a liquidation rather than a going concern. The middle case assumes that unrestricted cash has been consumed by the end of period 4 and no financeable operating franchise remains `(J)`. Recovery assumptions are intentionally asset-specific.

| Recovery item at failure | Current filed base | Recovery rate | Recovery |
|---|---:|---:|---:|
| Receivables, inventory, lease investment and other operating assets | $83.124 | 50% `(J)` | $41.562 |
| PP&E and ROU assets | $192.769 | 20% `(J)` | $38.554 |
| Recorded intangibles/IP | $101.027 | 10% `(J)` | $10.103 |
| Goodwill | $771.506 | 0% `(J)` | $0 |
| Cash | — | — | $0 |
| **Total recovery** |  |  | **$90.219** |
| Filed liabilities |  |  | -$165.040 |
| Wind-down and restructuring claims `(J)` |  |  | -$100.000 |
| **Unfloored recovery at failure** |  |  | **-$174.822** |

The four-period discount factor is 0.699911. Present value is negative $122.359m, or negative $0.45 per share unfloored. Common equity is floored at **$0.00 per share**.

This is highly uncertain: future asset composition, license transfer restrictions, buyer interest and priority claims are unknown. Positive strategic-sale proceeds are possible, but O5’s cause is specifically exhaustion of a financeable operating path; assigning the current cash balance to shareholders would contradict that cause.

## Material assumptions

### Period 1 and revenue drivers

The FY2026 guidance midpoint is $32.5m `(J from $31m–$34m guidance)`. Subtracting 9M revenue of $22.285m gives implied Q4 revenue of $10.215m. Period 1 includes 37/92 of that amount, or $4.108m, plus 328/365 of each outcome’s FY2027 assumptions. Because hardware revenue was zero in 9M 2026, the Q4 stub is assigned to cloud/research/support. (S3, S4)

No FY2027 financial guidance was disclosed. The outcome-specific FY2027 values and subsequent growth are judgments implementing the weigh-stage causes.

| Assumption | Outcomes | Value | Evidence |
|---|---|---|---|
| FY2027 segment revenue | O1 | Hardware $20m; cloud/software $40m `(J)` | RPO was $149.4m; Sol remained targeted for 2H 2027; a multi-year cloud contract was signed. RPO margin and precise timing remain undisclosed. (S3, S4) |
| Growth, P2–P10 | O1 | Hardware `100%, 80%, 70%, 50%, 35%, 25%, 18%, 12%, 6%`; cloud `70%, 65%, 55%, 45%, 35%, 25%, 18%, 12%, 6%` `(J)` | Represents platform conversion after Sol/Apollo; period-10 total growth is 6%, within two points of `g`. (S4) |
| FY2027 segment revenue | O2 | Hardware $15m; cloud/research/support $30m `(J)` | Government was already a material customer and sovereign systems were being deployed, but customer concentration and contract timing remain severe. (S3, S4) |
| Growth, P2–P10 | O2 | Hardware `30%, 25%, 20%, 15%, 10%, 8%, 6%, 5%, 4%`; services `35%, 30%, 25%, 20%, 15%, 10%, 8%, 6%, 4%` `(J)` | Procurement-led growth fades to nominal economic growth; period-10 growth is 4%. |
| FY2027 segment revenue | O3 | Hardware $3m; software/services $37m `(J)` | TKET and other tools are designed for multiple platforms, but standalone software revenue is not disclosed. (S3, S4) |
| Growth, P2–P10 | O3 | Hardware `-30%, -30%, -25%, -20%, -15%, -10%, -10%, -5%, 0%`; software `35%, 35%, 30%, 25%, 20%, 15%, 10%, 7%, 5%` `(J)` | Models hardware abandonment and independent software adoption; period-10 consolidated growth is approximately 5%. |
| FY2027 segment revenue | O4 | Hardware $8m; residual services $24m `(J)` | Below the other paths because competitive displacement starts during period 1. |
| Growth, P2–P10 | O4 | Hardware `-25%, -20%, -15%, -10%, -5%, 0%, 2%, 3%, 3%`; services `-10%, -5%, 0%, 2%, 3%, 4%, 4%, 3%, 3%` `(J)` | Represents contraction followed by a small residual licensing/support business; period-10 growth is 3%. |

### Profitability and reinvestment

All operating margins include SBC. “Operating cost before D&A/SBC” is the residual cost needed to reach the specified margin; customer-level cost data were not disclosed, so the allocation among R&D, sales and administration cannot be forecast reliably.

| Assumption | Outcomes | P1–P10 values | Evidence |
|---|---|---|---|
| Operating margin | O1 | `-600%, -300%, -120%, -40%, 0%, 8%, 14%, 18%, 21%, 22%` `(J)` | Q3 adjusted EBITDA loss was $80m on $9.1m revenue. The 22% terminal margin equals IBM Infrastructure’s 2025 segment profit margin and remains below IBM Software’s 33.1%. (S4, S7) |
| Operating margin | O2 | `-700%, -400%, -200%, -100%, -40%, -10%, 2%, 5%, 7%, 8%` `(J)` | Bespoke systems retain high support costs. The terminal margin is below IBM Consulting’s 11.7% and Keysight’s 16.3% GAAP margin. (S7, S8) |
| Operating margin | O3 | `-600%, -300%, -120%, -40%, 0%, 8%, 14%, 17%, 18%, 18%` `(J)` | Terminal margin is near Keysight’s 16.3% GAAP result and below IBM Software’s 33.1%, reflecting small scale and continued engineering. (S7, S8) |
| Operating margin | O4 | `-600%, -350%, -200%, -120%, -60%, -20%, -5%, 0%, 1%, 2%` `(J)` | No profitable pure-play displaced quantum peer exists; 2% is a judgment for a subscale service remnant. |
| D&A/revenue | O1 | `70%, 55%, 40%, 28%, 20%, 15%, 12%, 10%, 9%, 8%` `(J)` | TTM D&A was $35.425m on $29.308m revenue; the ratio fades as the platform scales. (S3, S5) |
| D&A/revenue | O2 | `70%, 55%, 40%, 32%, 25%, 20%, 17%, 15%, 13%, 12%` `(J)` | Higher terminal asset intensity for sovereign systems. |
| D&A/revenue | O3 | `75%, 50%, 32%, 22%, 15%, 10%, 8%, 6.5%, 5.5%, 5%` `(J)` | Software-led operation requires less fixed capital. |
| D&A/revenue | O4 | `90%, 70%, 50%, 35%, 25%, 15%, 10%, 8%, 6%, 5%` `(J)` | Existing assets amortize while replacement investment is reduced. |
| Capex/revenue | O1 | `160%, 100%, 70%, 40%, 25%, 18%, 14%, 12%, 11%, 10%` `(J)` | TTM capex was $68.761m; Sol, Apollo, fabrication and system deployment require continued investment. (S3, S4) |
| Capex/revenue | O2 | `150%, 100%, 70%, 50%, 35%, 25%, 20%, 18%, 16%, 15%` `(J)` | Bespoke system deployment remains capital intensive. |
| Capex/revenue | O3 | `90%, 50%, 30%, 20%, 15%, 10%, 8%, 7%, 6%, 6%` `(J)` | Hardware investment is curtailed but transition costs remain. |
| Capex/revenue | O4 | `60%, 30%, 20%, 15%, 10%, 8%, 7%, 6%, 5%, 5%` `(J)` | Leadership-scale hardware development is abandoned. |
| NWC/revenue balance | O1 | `20%, 18%, 16%, 14%, 13%, 12%, 12%, 12%, 12%, 12%` `(J)` | Opening operating NWC is $14.341m; declining ratios assume scale and broader recurring revenue. (S3) |
| NWC/revenue balance | O2 | `30%, 28%, 26%, 24%, 22%, 20%, 20%, 20%, 20%, 20%` `(J)` | Higher project deposits and contract timing. |
| NWC/revenue balance | O3 | `15%, 14%, 13%, 12%, 11%, 10%, 10%, 10%, 10%, 10%` `(J)` | Software model requires less inventory and project capital. |
| NWC/revenue balance | O4 | `30%, 28%, 25%, 23%, 22%, 20%, 20%, 20%, 20%, 20%` `(J)` | Small residual contracts remain working-capital intensive. |
| Other reinvestment/revenue | O1 | `25%, 15%, 10%, 7%, 5%, 4%, 3%, 2.5%, 2%, 2%` `(J)` | Captures licenses, acquired technology and capitalized software. The 2025 perpetual license was $69.952m and should not be extrapolated as annual recurring spending. (S5) |
| Other reinvestment/revenue | O2 | `20%, 15%, 10%, 8%, 6%, 5%, 4%, 3%, 2.5%, 2%` `(J)` | Same mechanism, with specialist technology purchases. |
| Other reinvestment/revenue | O3 | `20%, 15%, 10%, 8%, 6%, 5%, 4%, 3%, 2.5%, 2%` `(J)` | Interoperability and reusable software investment. |
| Other reinvestment/revenue | O4 | `10%, 8%, 6%, 4%, 3%, 2%, 1.5%, 1%, 1%, 1%` `(J)` | Only maintenance and selected IP investment remains. |

### SBC, tax, financing and terminal assumptions

| Assumption | Outcomes | Value | Evidence |
|---|---|---|---|
| SBC/revenue | O1 | `155%, 75%, 35%, 18%, 10%, 7%, 5%, 4%, 4%, 4%` `(J)` | Unrecognized compensation was $22.6m under the 2023 plan and $183.3m under the 2026 plan, before awards without grant dates. SBC remains an economic expense and is not added back. (S3, Note 16) |
| SBC/revenue | O2 | `180%, 110%, 70%, 40%, 25%, 18%, 12%, 8%, 6%, 5%` `(J)` | Same filed award evidence; slower revenue growth keeps the ratio elevated. |
| SBC/revenue | O3 | `187%, 110%, 65%, 35%, 22%, 15%, 10%, 7%, 5%, 4%` `(J)` | Includes transition and software-engineering retention. |
| SBC/revenue | O4 | `198%, 120%, 80%, 50%, 30%, 20%, 14%, 10%, 8%, 6%` `(J)` | Represents continuing vesting during retrenchment. |
| Tax rate | O1–O4 | 21% statutory rate; cash tax zero while tax-effected NOL shield remains `(D/J)` | QNT reported a full U.S./UK valuation allowance and a 21% U.S. statutory rate. The December 2025 NOL DTA was $54.546m, primarily UK losses with no expiration. (S3, S5) |
| NOL treatment | O1–O4 | Opening shield $54.546m; 21% of forecast pretax losses adds to the shield; positive pretax income uses it `(J)` | Assumes losses can offset later consolidated profits. Geographic restrictions, ownership limitations and the Up-C structure may prevent full use. |
| Terminal tax | O1–O4 | 21% from period 11; residual explicit-period NOL shield receives no separate terminal value `(J)` | Conservative treatment avoids capitalizing a zero cash-tax rate forever. Period-10 unused shields range from approximately $129m to $241m, so usable tax attributes could add value. |
| Tax receivable agreement | O1–O4 | No separate liability or benefit modeled `(J)` | Quantinuum must pay pre-IPO holders 85% of specified tax savings. No liability was recognized because related DTAs had full valuation allowances. Future exchanges and profitability could make this material. (S3, S5) |
| Debt financing | O1–O4 | `L = 5.5702%` of net investment; interest on opening debt at `r`; existing debt refinanced `(D/J)` | QNT has no disclosed bank, bond or convertible debt, so the license payable is the only identified financing obligation. There is no evidence lenders would fund a larger share. (S3) |
| Operating liabilities | O1–O4 | Leases and other operating liabilities remain operating and embedded in NWC/net long-lived assets `(J)` | Lease cost is an operating expense; ROU assets and lease liabilities are disclosed together. No pension liability was reported. (S3) |
| Minimum cash | O1–O4 | $100m `(J)` | Prudential balance for a global, research-intensive operator; management did not disclose a minimum. |
| Share count | O1–O5 | 271.590237m, held constant `(D)` | 45.555575m Class A plus 220.260482m Class B/Common Units at November 9, plus 5.774180m unvested RSUs at September 30. Performance awards without accounting grant dates are excluded. (S3, cover and Note 16) |
| Long-term growth | O1–O4 | `g = 4.00% (J)` | Simple combination of the Fed’s 2.0% longer-run real GDP median and 2.0% PCE inflation median. (S6) |
| Return on new capital | O1, O3 | `R = 12.00% (J)` | Keysight 2025 peer ROIC is 12.04% `(D)`: $876m operating income × 80% / average invested capital of $5,820.5m. The model rounds this benchmark to 12%. (S8) |
| Return on new capital | O2, O4 | `R = r = 9.33%` | No period-10 moat supports excess returns. |
| O5 timing | O5 | Failure and liquidation at end of period 4 `(J)` | The weigh-stage outcome requires roadmap/customer failures and unavailable financing after substantial development spending. Exact timing is unknowable. |
| O5 claims | O5 | Filed liabilities $165.040m plus $100m wind-down costs `(D/J)` | Filed liabilities are sourced; wind-down costs are a judgment reflecting employee, contract, professional and facility claims. (S3) |

The latest approximate historical ROIC is negative 30.13% `(D)`, using TTM operating loss excluding reported SBC of $345.747m and current invested capital of $1,147.648m. It is not a through-cycle return and is distorted by the company’s pre-commercial scale.

At `g = 4%`, terminal reinvestment equals:

- O1 and O3: `g/R = 33.33%` of period-11 NOPAT.
- O2 and O4: `g/R = 42.87%` of period-11 NOPAT.

## Limitations and evidence conflicts

- Management says Sol remains on track for 2H 2027 and Apollo for 2029, but those are forward-looking roadmap claims, not evidence of production economics. No customer-level contribution margin, paid software retention, system bill of materials or acquisition economics was disclosed. (S3, S4)
- Enforceable RPO is meaningful evidence of contracted demand, but management says its timing can change. RPO does not disclose cash margin or renewal economics. (S3, Note 13)
- The cash bridge is an estimate because no balance after September 30 was disclosed. Actual cash at November 24 could differ materially due to working-capital movements, award withholding taxes, capex timing or CHIPS reimbursements.
- The operating balance sheet is a net operating representation. Accounts receivable, inventory, prepayments, accounts payable and operating accruals are summarized in NWC; ROU assets and lease liabilities are netted. It balances exactly, but it does not claim gross balance-sheet precision.
- Periods 1–10 assume forecast losses generate usable tax attributes. The filing’s full valuation allowances, jurisdictional mix and TRA make realization uncertain. Conversely, discarding the remaining shield in the terminal calculation is conservative.
- Future performance awards without accounting grant dates and the outstanding options are not included in the 271.590237m denominator. The mandated constant-share assumption therefore understates dilution if additional shares are issued.
- The O4 value being above O2 is not evidence that displacement is economically preferable. It is a consequence of the distinct causes: O4 retrenches quickly, while O2 continues expensive hardware development for a modest specialist franchise.
- O5 recovery values are judgments. Transfer restrictions on licenses, specialized equipment markets and buyer interest could produce either lower or higher recoveries.
- No stock price, analyst estimate, price target, consensus forecast or reverse DCF was used.

## Persistence

`r = 9.33%`; approximate historical QNT ROIC is `-30.13%`.

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 22% | IBM Infrastructure 2025 segment profit margin 22.0%; IBM Software 33.1% provides an upper reference. (S7) | QCCD/IP/DRS know-how plus demonstrated Nexus workflow captivity | 12.00% | Keysight 2025 derived ROIC 12.04%. (S8) |
| O2 | 8% | Below IBM Consulting’s 11.7% and Keysight’s 16.3% GAAP operating margin. (S7, S8) | None | 9.33% | None; set to `r` |
| O3 | 18% | Keysight 16.3% and IBM Software 33.1% bracket the judgment. (S7, S8) | Software interfaces, integrations and reusable-workflow captivity | 12.00% | Keysight 2025 derived ROIC 12.04%. (S8) |
| O4 | 2% | Judgment for a subscale research/licensing remnant; no profitable displaced quantum peer exists | None | 9.33% | None; set to `r` |

## Sensitivities

“Ratios held at the pre-fade year” retains each outcome’s period-7 operating margin, capex/revenue, D&A/revenue and NWC/revenue ratios through periods 8–10. Revenue and other-reinvestment paths remain unchanged.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $7.64 | $5.71 | $6.40 | $6.19 |
| O2 | $3.29 | $3.37 | $3.33 | $3.29 |
| O3 | $5.39 | $5.14 | $5.23 | $5.21 |
| O4 | $5.08 | $5.15 | $5.11 | $5.11 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

O2 and O4 are not strictly monotonic in the discount rate because changing `r` also changes interest expense and, for no-moat outcomes, terminal `R` and required reinvestment.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform leader | 0.20 | $6.48 |
| O2 | Sovereign specialist | 0.35 | $3.33 |
| O3 | Software survivor | 0.10 | $5.24 |
| O4 | Modality displaced | 0.20 | $5.12 |
| O5 | Capital failure | 0.15 | $0.00 |

**Probability-weighted model value: $4.01 per diluted economic share `(D)`.**