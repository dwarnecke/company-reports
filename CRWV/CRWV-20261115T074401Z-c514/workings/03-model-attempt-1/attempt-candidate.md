**Constants — `r = 9.5600% D = 5.1500% S` U.S. Treasury nominal 10-year par yield observed November 13, 2026 + `4.4100% S` Damodaran monthly implied U.S. ERP, trailing 12 months with adjusted payout, dated November 1, 2026; valuation date November 15, 2026; diluted shares `614.125724 million D`; excess assets `$2.540 billion D`; `L = 96.929153% D = $46.873bn debt / $48.358bn operating invested capital`; schedules are USD billions except per-share amounts, percentages and GW.** [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444); retrieved November 15, 2026, 02:19–02:27 CST.

`S` = sourced fact; `D` = derived calculation; `J` = judgment. The PowerShell decimal test was `100 / 1.10 = 90.9090909091`. All calculations are reproduced in [03-model-dcf.ps1](C:\Users\Dylan\projects\company-reports\CRWV\CRWV-20261115T074401Z-c514\workings\03-model-dcf.ps1).

No new evidence contradicted the weigh-stage outcomes or probabilities. Model-specific terminal reinvestment changes the exact stabilized owner-cash margins, but all remain inside the weigh-stage ranges.

## Security, starting point and timing

The valued security is CoreWeave, Inc. Class A common stock, Nasdaq ticker CRWV. Class A and Class B have equal dividend and liquidation rights. The `614.125724 million D` diluted count comprises `465.847732 million S` Class A shares and `90.277992 million S` Class B shares outstanding on October 30, plus `23 million S` options, `31 million S` RSUs/RSAs and `4 million S` warrants. Approximately 100 million shares underlying convertible notes are excluded because the corresponding notes remain debt. [CoreWeave, September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), cover and Notes 11–13; retrieved November 15, 2026, 02:19–02:27 CST.

Research’s TTM starting figures were revenue `$9.886bn`, common net loss `$2.527bn`, D&A `$5.250bn`, cash capex `$27.618bn`, working-capital investment `$(2.470)bn`, SBC `$0.635bn`, other reinvestment `$1.210bn` and net borrowing `$23.377bn`, all D. Owner cash was `$(23.635)bn` before and `$(0.258)bn` after borrowing.

Period 1 ends November 15, 2027. It contains only future receipts:

- Remaining Q4 2026 revenue is `0.5 × ($13.150bn guidance midpoint − $8.314bn 9M actual) = $2.418bn D`.
- Remaining Q4 capex is `0.5 × ($38.000bn guidance midpoint − $23.558bn 9M actual) = $7.221bn D`.
- Each amount then adds `319/365` of the applicable FY2027 path.
- October 1–November 15 activity is excluded from forecast receipts. Because no November 15 balance sheet exists, September 30 debt and invested capital remain the opening balances. I did not invent a net change for the intervening capex, prepayments and DDTL draws; this is a limitation if those changes did not substantially offset.
- The approximately `$9bn` of expected customer prepayments enters working capital, not debt. Outcome-specific net working-capital sources are lower than the gross receipt because receivables, prepaids and contract delivery consume part of it.
- Interest and investment income on excess assets is removed from forecast income. The assets are added once to equity value.

Company guidance was FY2026 revenue `$13.0–$13.3bn`, adjusted operating income `$1.275–$1.375bn`, capex `$37–$39bn`, Q4 interest `$1.05–$1.15bn`, more than `1.85 GW` year-end active power and `$20–$21bn` exit ARR. [CoreWeave, “Third Quarter 2026 Results,” Business Outlook](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx), retrieved November 15, 2026, 02:19–02:27 CST.

## O1 — Scarcity Flywheel

Central mechanism: capacity delivery succeeds, average active power reaches `8.15 GW` by period 10, realized revenue per GW increases as scarce capacity and paid-off renewals retain pricing, and EBITDA margin fades from 60% to 55% as scarcity economics normalize.

Value is `$311.18 per share D`. With net borrowing mechanically set to zero while leaving operations and interest unchanged, unfloored value is `$(8.68)` and reported value is `$0`. This path therefore still depends on contract-backed external finance.

### Period-1 comparison

| Metric | O1 model | Company guidance | Latest-quarter annualized run rate | Management target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | `$29.50bn D` | Remaining Q4 `$2.34–$2.49bn D`; no FY2027 guide | `$14.644bn D` | `$20–$21bn` exit ARR; `$132.3bn` RPO; premium short contracts |
| EBITDA margin after SBC | `60.0% J` | Adjusted operating margin approximately `9.6%–10.6% D`, not comparable | `62% S` adjusted EBITDA | Revenue and EBITDA expected to grow significantly in 2027 |
| Capex | `$43.93bn D` | Remaining Q4 `$6.72–$7.72bn D` | `$58.0bn D` | Backlog-only 2027 capex expected to approximate 2026; O1 adds scarcity deployments |
| D&A | `$11.24bn D` | None | `$7.60bn D` | `$9.339bn` CIP and accelerated commissioning |
| Tax | `$0.14bn D` | None | `$0.332bn D` expense | `$4.3bn` filed federal NOL; 80% taxable-income offset limit |

### Income schedule

The period-1 GW and revenue/GW columns show the FY2027 driver used in the stub calculation. SBC is already expensed inside EBITDA and is never added back.

| P | End | Avg GW | $bn/GW | Revenue | Growth | EBITDA | EBITDA % | SBC | D&A | EBIT | Opening debt | Interest % | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2.60 | 11.92 | 29.50 | — | 17.70 | 60.0% | 1.33 | 11.24 | 6.46 | 46.87 | 7.9% | 3.70 | 2.76 | 0.14 | 2.62 |
| 2 | 2028-11-15 | 3.70 | 12.70 | 46.99 | 59.3% | 29.13 | 62.0% | 1.88 | 15.04 | 14.10 | 73.88 | 7.5% | 5.54 | 8.56 | 1.62 | 6.94 |
| 3 | 2029-11-15 | 4.70 | 12.75 | 59.93 | 27.5% | 37.15 | 62.0% | 2.10 | 17.38 | 19.78 | 106.74 | 7.0% | 7.47 | 12.30 | 3.08 | 9.23 |
| 4 | 2030-11-15 | 5.40 | 12.95 | 69.93 | 16.7% | 42.66 | 61.0% | 2.10 | 18.18 | 24.48 | 138.56 | 6.8% | 9.42 | 15.05 | 3.76 | 11.29 |
| 5 | 2031-11-15 | 6.10 | 13.10 | 79.91 | 14.3% | 47.95 | 60.0% | 2.24 | 19.18 | 28.77 | 163.83 | 6.7% | 10.98 | 17.79 | 4.45 | 13.34 |
| 6 | 2032-11-15 | 6.70 | 13.25 | 88.78 | 11.1% | 52.38 | 59.0% | 2.31 | 20.42 | 31.96 | 181.86 | 6.6% | 12.00 | 19.96 | 4.99 | 14.97 |
| 7 | 2033-11-15 | 7.25 | 13.38 | 97.01 | 9.3% | 56.26 | 58.0% | 2.43 | 21.34 | 34.92 | 192.64 | 6.5% | 12.52 | 22.40 | 5.60 | 16.80 |
| 8 | 2034-11-15 | 7.65 | 13.60 | 104.04 | 7.3% | 59.30 | 57.0% | 2.60 | 21.85 | 37.45 | 199.45 | 6.5% | 12.96 | 24.49 | 6.12 | 18.37 |
| 9 | 2035-11-15 | 7.95 | 13.85 | 110.11 | 5.8% | 61.66 | 56.0% | 2.75 | 23.12 | 38.54 | 207.66 | 6.5% | 13.50 | 25.04 | 6.26 | 18.78 |
| 10 | 2036-11-15 | 8.15 | 14.10 | 114.92 | 4.4% | 63.20 | 55.0% | 2.87 | 25.28 | 37.92 | 217.32 | 6.5% | 14.13 | 23.80 | 5.95 | 17.85 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | No-borrow owner cash | Ending IC | Ending debt | Ending equity capital | Ending NWC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11.24 | 43.93 | (6.00) | 1.18 | 27.87 | 27.01 | 1.76 | (25.25) | 76.22 | 73.88 | 2.34 | (21.37) |
| 2 | 15.04 | 50.00 | (2.00) | 0.94 | 33.90 | 32.86 | 5.90 | (26.96) | 110.13 | 106.74 | 3.38 | (23.37) |
| 3 | 17.38 | 48.00 | 1.00 | 1.20 | 32.82 | 31.81 | 8.22 | (23.59) | 142.95 | 138.56 | 4.39 | (22.37) |
| 4 | 18.18 | 42.00 | 1.00 | 1.26 | 26.08 | 25.28 | 10.49 | (14.79) | 169.02 | 163.83 | 5.19 | (21.37) |
| 5 | 19.18 | 36.00 | 0.50 | 1.28 | 18.60 | 18.03 | 12.77 | (5.26) | 187.62 | 181.86 | 5.76 | (20.87) |
| 6 | 20.42 | 30.00 | 0.30 | 1.24 | 11.12 | 10.78 | 14.63 | 3.84 | 198.75 | 192.64 | 6.10 | (20.57) |
| 7 | 21.34 | 27.00 | 0.20 | 1.16 | 7.02 | 6.81 | 16.58 | 9.78 | 205.77 | 199.45 | 6.32 | (20.37) |
| 8 | 21.85 | 29.88 | (0.70) | 1.14 | 8.47 | 8.21 | 18.11 | 9.90 | 214.24 | 207.66 | 6.58 | (21.07) |
| 9 | 23.12 | 32.59 | (0.61) | 1.10 | 9.96 | 9.66 | 18.47 | 8.82 | 224.20 | 217.32 | 6.88 | (21.68) |
| 10 | 25.28 | 35.03 | (0.48) | 1.15 | 10.41 | 10.09 | 17.53 | 7.43 | 234.61 | 227.41 | 7.20 | (22.16) |

Period-10 bridge: `17.8473 NI + 25.2813 D&A − 35.0256 capex − (−0.4808 WC) − 1.1492 other + 10.0929 borrowing = $17.5276bn owner cash D`, or `15.25%` of revenue.

## O2 — Contracted Buildout

Central mechanism: existing RPO commissions substantially as contracted, but scarcity pricing fades and platform products remain supplementary. Active power reaches `6.35 GW`; period-10 revenue/GW is `$12.68bn`.

Value is `$92.94 per share D`. With net borrowing set to zero, unfloored value is `$(131.35)` and reported value is `$0`.

### Period-1 comparison

| Metric | O2 model | Company guidance | Latest-quarter annualized run rate | Management target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | `$26.89bn D` | Remaining Q4 `$2.34–$2.49bn D`; no FY2027 guide | `$14.644bn D` | `$20–$21bn` exit ARR; 36% of RPO expected within 24 months |
| EBITDA margin after SBC | `58.0% J` | Adjusted operating margin `9.6%–10.6% D`, not comparable | `62% S` adjusted EBITDA | EBITDA less interest expected to more than double in 2027 |
| Capex | `$40.43bn D` | Remaining Q4 `$6.72–$7.72bn D` | `$58.0bn D` | Backlog-only FY2027 capex expected to remain near FY2026 |
| D&A | `$10.74bn D` | None | `$7.60bn D` | Current CIP and commissioned 2026 capex |
| Tax | `$0.06bn D` | None | `$0.332bn D` expense | Filed NOL and minimum tax after the 80% limitation |

### Income schedule

| P | End | Avg GW | $bn/GW | Revenue | Growth | EBITDA | EBITDA % | SBC | D&A | EBIT | Opening debt | Interest % | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2.50 | 11.20 | 26.89 | — | 15.60 | 58.0% | 1.34 | 10.74 | 4.86 | 46.87 | 7.9% | 3.70 | 1.15 | 0.06 | 1.10 |
| 2 | 2028-11-15 | 3.40 | 11.47 | 39.00 | 45.0% | 23.01 | 59.0% | 1.75 | 14.04 | 8.97 | 70.88 | 7.7% | 5.46 | 3.51 | 0.18 | 3.34 |
| 3 | 2029-11-15 | 4.10 | 11.70 | 47.97 | 23.0% | 28.30 | 59.0% | 1.92 | 15.83 | 12.47 | 98.74 | 7.5% | 7.41 | 5.07 | 1.12 | 3.94 |
| 4 | 2030-11-15 | 4.65 | 11.83 | 55.01 | 14.7% | 31.91 | 58.0% | 1.98 | 17.05 | 14.85 | 125.04 | 7.3% | 9.13 | 5.72 | 1.43 | 4.29 |
| 5 | 2031-11-15 | 5.10 | 11.96 | 61.00 | 10.9% | 34.77 | 57.0% | 2.01 | 18.30 | 16.47 | 144.85 | 7.2% | 10.43 | 6.04 | 1.51 | 4.53 |
| 6 | 2032-11-15 | 5.45 | 12.11 | 66.00 | 8.2% | 36.96 | 56.0% | 2.05 | 19.14 | 17.82 | 159.07 | 7.1% | 11.29 | 6.53 | 1.63 | 4.89 |
| 7 | 2033-11-15 | 5.75 | 12.18 | 70.04 | 6.1% | 38.52 | 55.0% | 2.10 | 19.61 | 18.91 | 168.07 | 7.0% | 11.76 | 7.14 | 1.79 | 5.36 |
| 8 | 2034-11-15 | 6.00 | 12.33 | 73.98 | 5.6% | 39.95 | 54.0% | 2.22 | 20.71 | 19.23 | 173.33 | 7.0% | 12.13 | 7.10 | 1.78 | 5.33 |
| 9 | 2035-11-15 | 6.20 | 12.47 | 77.31 | 4.5% | 40.98 | 53.0% | 2.32 | 21.65 | 19.33 | 178.24 | 7.0% | 12.48 | 6.85 | 1.71 | 5.14 |
| 10 | 2036-11-15 | 6.35 | 12.68 | 80.52 | 4.1% | 41.87 | 52.0% | 2.42 | 22.55 | 19.32 | 183.26 | 7.0% | 12.83 | 6.50 | 1.62 | 4.87 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | No-borrow owner cash | Ending IC | Ending debt | Ending equity capital | Ending NWC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.74 | 40.43 | (6.00) | 1.08 | 24.77 | 24.01 | 0.34 | (23.67) | 73.13 | 70.88 | 2.25 | (21.37) |
| 2 | 14.04 | 43.00 | (1.00) | 0.78 | 28.74 | 27.86 | 2.45 | (25.40) | 101.87 | 98.74 | 3.13 | (22.37) |
| 3 | 15.83 | 40.00 | 2.00 | 0.96 | 27.13 | 26.30 | 3.11 | (23.19) | 129.00 | 125.04 | 3.96 | (20.37) |
| 4 | 17.05 | 35.00 | 1.50 | 0.99 | 20.44 | 19.81 | 3.67 | (16.14) | 149.43 | 144.85 | 4.59 | (18.87) |
| 5 | 18.30 | 31.00 | 1.00 | 0.98 | 14.68 | 14.23 | 4.08 | (10.15) | 164.11 | 159.07 | 5.04 | (17.87) |
| 6 | 19.14 | 27.00 | 0.50 | 0.92 | 9.28 | 9.00 | 4.61 | (4.39) | 173.40 | 168.07 | 5.32 | (17.37) |
| 7 | 19.61 | 24.00 | 0.20 | 0.84 | 5.43 | 5.26 | 5.19 | (0.07) | 178.83 | 173.33 | 5.49 | (17.17) |
| 8 | 20.71 | 25.26 | (0.30) | 0.81 | 5.06 | 4.91 | 5.17 | 0.26 | 183.89 | 178.24 | 5.65 | (17.46) |
| 9 | 21.65 | 26.30 | (0.25) | 0.77 | 5.17 | 5.01 | 4.98 | (0.03) | 189.06 | 183.26 | 5.81 | (17.71) |
| 10 | 22.55 | 27.29 | (0.24) | 0.81 | 5.31 | 5.14 | 4.71 | (0.43) | 194.37 | 188.40 | 5.97 | (17.96) |

Period-10 bridge: `4.8723 NI + 22.5450 D&A − 27.2863 capex − (−0.2403 WC) − 0.8052 other + 5.1432 borrowing = $4.7094bn owner cash D`, or `5.85%` of revenue.

## O3 — Delivery Impairment

Central mechanism: commissioning delays and stranded deployment costs reduce revenue and utilization while already committed capex continues. The company remains operating and refinancing by outcome definition, but owner cash stays negative.

Unfloored value is `$(110.84)` per share; the common-equity floor produces `$0`. With net borrowing set to zero, unfloored value falls to `$(242.15)`.

### Period-1 comparison

| Metric | O3 model | Company guidance | Latest-quarter annualized run rate | Management target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | `$20.77bn D` | Remaining Q4 `$2.34–$2.49bn D`; no FY2027 guide | `$14.644bn D` | RPO exists, but revenue is delayed by the outcome mechanism |
| EBITDA margin after SBC | `42.0% J` | Adjusted operating margin `9.6%–10.6% D`, not comparable | `62% S` adjusted EBITDA | Deployment costs begin before revenue and compress margin |
| Capex | `$28.20bn D` | Remaining Q4 `$6.72–$7.72bn D` | `$58.0bn D` | Noncommitted builds curtailed; committed projects continue |
| D&A | `$11.04bn D` | None | `$7.60bn D` | Assets enter service before full revenue stabilization |
| Tax | `$0 D` | None | `$0.332bn D` expense | Consolidated pretax losses; no modeled tax benefit |

### Income schedule

| P | End | Avg GW | $bn/GW | Revenue | Growth | EBITDA | EBITDA % | SBC | D&A | EBIT | Opening debt | Interest % | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2.10 | 10.00 | 20.77 | — | 8.72 | 42.0% | 1.25 | 11.04 | (2.32) | 46.87 | 8.5% | 3.98 | (6.30) | 0.00 | (6.30) |
| 2 | 2028-11-15 | 2.40 | 10.00 | 24.00 | 15.5% | 10.80 | 45.0% | 1.44 | 12.48 | (1.68) | 62.37 | 9.0% | 5.61 | (7.29) | 0.00 | (7.29) |
| 3 | 2029-11-15 | 2.75 | 10.55 | 29.01 | 20.9% | 13.93 | 48.0% | 1.60 | 13.93 | 0.00 | 79.33 | 9.5% | 7.54 | (7.54) | 0.00 | (7.54) |
| 4 | 2030-11-15 | 3.15 | 10.80 | 34.02 | 17.3% | 17.01 | 50.0% | 1.70 | 14.97 | 2.04 | 97.35 | 10.0% | 9.74 | (7.69) | 0.00 | (7.69) |
| 5 | 2031-11-15 | 3.55 | 10.99 | 39.01 | 14.7% | 19.90 | 51.0% | 1.83 | 16.00 | 3.90 | 111.97 | 10.0% | 11.20 | (7.30) | 0.00 | (7.30) |
| 6 | 2032-11-15 | 3.85 | 11.17 | 43.00 | 10.2% | 21.93 | 51.0% | 1.94 | 16.34 | 5.59 | 122.19 | 10.0% | 12.22 | (6.63) | 0.00 | (6.63) |
| 7 | 2033-11-15 | 4.10 | 11.22 | 46.00 | 7.0% | 23.00 | 50.0% | 1.93 | 16.56 | 6.44 | 128.66 | 9.5% | 12.22 | (5.78) | 0.00 | (5.78) |
| 8 | 2034-11-15 | 4.30 | 11.40 | 49.02 | 6.6% | 24.02 | 49.0% | 1.96 | 17.16 | 6.86 | 132.63 | 9.0% | 11.94 | (5.07) | 0.00 | (5.07) |
| 9 | 2035-11-15 | 4.45 | 11.46 | 51.00 | 4.0% | 24.48 | 48.0% | 2.04 | 17.85 | 6.63 | 136.19 | 8.5% | 11.58 | (4.95) | 0.00 | (4.95) |
| 10 | 2036-11-15 | 4.60 | 11.52 | 52.99 | 3.9% | 25.44 | 48.0% | 2.12 | 18.55 | 6.89 | 138.89 | 8.0% | 11.11 | (4.22) | 0.00 | (4.22) |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | No-borrow owner cash | Ending IC | Ending debt | Ending equity capital | Ending NWC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11.04 | 28.20 | (2.00) | 0.83 | 15.98 | 15.49 | (6.80) | (22.29) | 64.34 | 62.37 | 1.98 | (17.37) |
| 2 | 12.48 | 28.00 | 1.50 | 0.48 | 17.50 | 16.96 | (7.83) | (24.79) | 81.84 | 79.33 | 2.51 | (15.87) |
| 3 | 13.93 | 30.00 | 2.00 | 0.52 | 18.60 | 18.03 | (8.11) | (26.13) | 100.44 | 97.35 | 3.08 | (13.87) |
| 4 | 14.97 | 28.00 | 1.50 | 0.54 | 15.08 | 14.61 | (8.16) | (22.77) | 115.51 | 111.97 | 3.55 | (12.37) |
| 5 | 16.00 | 25.00 | 1.00 | 0.55 | 10.55 | 10.23 | (7.62) | (17.85) | 126.06 | 122.19 | 3.87 | (11.37) |
| 6 | 16.34 | 22.00 | 0.50 | 0.52 | 6.67 | 6.47 | (6.83) | (13.30) | 132.74 | 128.66 | 4.08 | (10.87) |
| 7 | 16.56 | 20.00 | 0.20 | 0.46 | 4.10 | 3.97 | (5.91) | (9.88) | 136.84 | 132.63 | 4.20 | (10.67) |
| 8 | 17.16 | 20.38 | 0.00 | 0.44 | 3.66 | 3.55 | (5.19) | (8.74) | 140.50 | 136.19 | 4.31 | (10.67) |
| 9 | 17.85 | 20.23 | 0.00 | 0.41 | 2.79 | 2.70 | (5.03) | (7.74) | 143.29 | 138.89 | 4.40 | (10.67) |
| 10 | 18.55 | 20.01 | 0.00 | 0.42 | 1.89 | 1.83 | (4.28) | (6.11) | 145.18 | 140.72 | 4.46 | (10.67) |

Period-10 bridge: `−4.2223 NI + 18.5472 D&A − 20.0148 capex − 0 WC − 0.4239 other + 1.8335 borrowing = $(4.2804)bn owner cash D`, or `(8.08)%` of revenue.

## O4 — Demand Reset

Central mechanism: contracted delivery occurs, but self-build, custom silicon, competing capacity and faster hardware generations reduce renewal pricing. Average active power grows slowly while revenue/GW falls from the current premium environment.

Unfloored value is `$(77.43)` per share; reported value is `$0`. With net borrowing set to zero, unfloored value is `$(133.93)`.

### Period-1 comparison

| Metric | O4 model | Company guidance | Latest-quarter annualized run rate | Management target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | `$24.23bn D` | Remaining Q4 `$2.34–$2.49bn D`; no FY2027 guide | `$14.644bn D` | Current contracts support near-term revenue, but renewals reprice |
| EBITDA margin after SBC | `50.0% J` | Adjusted operating margin `9.6%–10.6% D`, not comparable | `62% S` adjusted EBITDA | Lower short-contract pricing and utilization |
| Capex | `$24.70bn D` | Remaining Q4 `$6.72–$7.72bn D` | `$58.0bn D` | Growth capex sharply curtailed after signed delivery |
| D&A | `$10.77bn D` | None | `$7.60bn D` | Existing commissioned hardware continues depreciating |
| Tax | `$0 D` | None | `$0.332bn D` expense | Pretax losses; no modeled tax benefit |

### Income schedule

| P | End | Avg GW | $bn/GW | Revenue | Growth | EBITDA | EBITDA % | SBC | D&A | EBIT | Opening debt | Interest % | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2.40 | 10.40 | 24.23 | — | 12.12 | 50.0% | 1.21 | 10.77 | 1.35 | 46.87 | 8.5% | 3.98 | (2.63) | 0.00 | (2.63) |
| 2 | 2028-11-15 | 2.80 | 9.29 | 26.01 | 7.3% | 11.71 | 45.0% | 1.30 | 11.19 | 0.52 | 56.47 | 9.0% | 5.08 | (4.56) | 0.00 | (4.56) |
| 3 | 2029-11-15 | 2.95 | 8.47 | 24.99 | (3.9)% | 9.99 | 40.0% | 1.12 | 10.49 | (0.50) | 70.24 | 9.5% | 6.67 | (7.17) | 0.00 | (7.17) |
| 4 | 2030-11-15 | 3.05 | 8.20 | 25.01 | 0.1% | 9.00 | 36.0% | 1.05 | 9.75 | (0.75) | 78.78 | 9.5% | 7.48 | (8.23) | 0.00 | (8.23) |
| 5 | 2031-11-15 | 3.15 | 8.25 | 25.99 | 3.9% | 9.10 | 35.0% | 1.04 | 9.36 | (0.26) | 82.16 | 9.0% | 7.39 | (7.65) | 0.00 | (7.65) |
| 6 | 2032-11-15 | 3.25 | 8.31 | 27.01 | 3.9% | 9.72 | 36.0% | 1.00 | 8.91 | 0.81 | 82.99 | 8.5% | 7.05 | (6.24) | 0.00 | (6.24) |
| 7 | 2033-11-15 | 3.35 | 8.36 | 28.01 | 3.7% | 10.36 | 37.0% | 0.98 | 8.68 | 1.68 | 82.77 | 8.0% | 6.62 | (4.94) | 0.00 | (4.94) |
| 8 | 2034-11-15 | 3.45 | 8.41 | 29.01 | 3.6% | 11.03 | 38.0% | 0.96 | 8.41 | 2.61 | 81.50 | 7.5% | 6.11 | (3.50) | 0.00 | (3.50) |
| 9 | 2035-11-15 | 3.55 | 8.45 | 30.00 | 3.4% | 11.40 | 38.0% | 0.96 | 8.40 | 3.00 | 80.98 | 7.0% | 5.67 | (2.67) | 0.00 | (2.67) |
| 10 | 2036-11-15 | 3.65 | 8.55 | 31.21 | 4.0% | 11.86 | 38.0% | 1.00 | 8.74 | 3.12 | 81.26 | 7.0% | 5.69 | (2.57) | 0.00 | (2.57) |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | No-borrow owner cash | Ending IC | Ending debt | Ending equity capital | Ending NWC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.77 | 24.70 | (5.00) | 0.97 | 9.90 | 9.60 | (2.94) | (12.54) | 58.26 | 56.47 | 1.79 | (20.37) |
| 2 | 11.19 | 22.00 | 3.00 | 0.39 | 14.21 | 13.77 | (5.00) | (18.77) | 72.47 | 70.24 | 2.23 | (17.37) |
| 3 | 10.49 | 16.00 | 3.00 | 0.30 | 8.81 | 8.54 | (7.44) | (15.98) | 81.27 | 78.78 | 2.50 | (14.37) |
| 4 | 9.75 | 11.00 | 2.00 | 0.25 | 3.50 | 3.39 | (8.34) | (11.73) | 84.77 | 82.16 | 2.60 | (12.37) |
| 5 | 9.36 | 9.00 | 1.00 | 0.21 | 0.85 | 0.83 | (7.68) | (8.51) | 85.62 | 82.99 | 2.63 | (11.37) |
| 6 | 8.91 | 8.00 | 0.50 | 0.19 | (0.22) | (0.22) | (6.24) | (6.02) | 85.40 | 82.77 | 2.62 | (10.87) |
| 7 | 8.68 | 7.00 | 0.20 | 0.17 | (1.31) | (1.27) | (4.90) | (3.63) | 84.08 | 81.50 | 2.58 | (10.67) |
| 8 | 8.41 | 7.78 | (0.05) | 0.15 | (0.54) | (0.52) | (3.48) | (2.96) | 83.54 | 80.98 | 2.57 | (10.72) |
| 9 | 8.40 | 8.59 | (0.05) | 0.15 | 0.29 | 0.28 | (2.68) | (2.96) | 83.83 | 81.26 | 2.57 | (10.77) |
| 10 | 8.74 | 9.50 | (0.06) | 0.16 | 0.86 | 0.83 | (2.59) | (3.42) | 84.69 | 82.09 | 2.60 | (10.83) |

Period-10 bridge: `−2.5672 NI + 8.7381 D&A − 9.4995 capex − (−0.0605 WC) − 0.1560 other + 0.8306 borrowing = $(2.5935)bn owner cash D`, or `(8.31)%` of revenue.

## O5 — Capital Restructuring

This outcome is valued by its creditor-resolution mechanism rather than a continuing statement forecast.

| Receipt or contribution | Timing | Amount | Status |
|---|---|---:|---|
| Owner rescue funding | Period 1 | `$(4.0)bn J` | Consistent with management’s stated need for less than `$5bn` incremental parent capital through 2027 if its funding plan succeeds; O5 assumes that plan deteriorates |
| Additional owner funding | Period 2 | `$(2.0)bn J` | Bridge to restructuring event |
| Common recovery | End of period 2 | `$0 J` | Specialized assets, `$47.505bn` principal debt and lease claims leave no supported common recovery |
| Excess assets | Valuation date | `$2.540bn D` | Added once; consumed by subsequent shortfalls |

Unfloored equity value is `$(2.78)bn`, or `$(4.52)` per share. The common-equity floor produces `$0`. The no-borrowing sensitivity is not separately meaningful because funding failure is the outcome mechanism.

## Assumption register and justifications

| Assumption | Definition and units | Period/value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|---|
| Equity hurdle | Treasury 10-year + implied ERP | `5.15% + 4.41% = 9.56% D` | All | Newest published observations specified in constants | ERP and Treasury yields change after valuation date |
| Terminal growth | Nominal revenue and cash-flow growth | `3.50% J` | O1–O4 | CBO projects 2031–2036 real potential growth of 1.8% and long-run PCE inflation of 2%; 3.5% is slightly below their sum. [CBO, 2026–2036 Outlook, Chapter 2](https://www.cbo.gov/publication/62105) | AI infrastructure could grow faster, but no enduring company moat supports perpetual share gains |
| Revenue driver | Average active GW × annual revenue/GW | O1 `2.60×11.92` FY2027 to `8.15×14.10` P10; O2 `2.50×11.20` to `6.35×12.68`; O3 `2.10×10.00` to `4.60×11.52`; O4 `2.40×10.40` to `3.65×8.55`, all J | As listed | More than 1.7 GW active, 4.6 GW contracted; RPO `$132.3bn`, 36% expected within 24 months; current short contracts approximately `$40m/MW`. [Q3 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); [pricing announcement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Continues-to-Contract-New-Compute-Capacity-at-Higher-Prices/default.aspx) | Commissioning date, utilization, contract mix and renewal price |
| EBITDA margin | EBITDA after SBC / revenue | O1 `60%→55%`; O2 `58%→52%`; O3 `42%→48%`; O4 `50%→38%`, J | Respective outcomes | Q3 adjusted EBITDA margin 62%; GAAP EBITDA was approximately 57.6%; company illustrative stabilized deployment contribution margin was about 25% before corporate costs and interest. [Q3 transcript, pp. 4–6](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf); [March presentation, pp. 9–10](https://s205.q4cdn.com/133937190/files/doc_events/2026/Mar/02/March-2026-Investor-Presentation.pdf) | Adjusted metrics exclude SBC and other costs; no cohort economics disclosed |
| D&A | D&A / revenue | O1 `38%→22%`; O2 `40%→28%`; O3 `53%–55%→35%`; O4 `45%→28%`, J | O1–O4 | TTM 53.1%; Q3 D&A `$1.9bn`; gross PP&E `$64.554bn` and accumulated D&A `$7.776bn`. [Q3 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm) | Six-year GPU life and residual value remain unproven |
| SBC | Expense retained inside EBITDA and NI | O1 `4.5%→2.5%`; O2 `5.0%→3.0%`; O3 `6.0%→4.0%`; O4 `5.0%→3.2%`, J | O1–O4 | Q3 SBC `$160m`, 4.4% of revenue; TTM 6.4%; `$1.8bn` unrecognized RSU/RSA compensation over about three years. Q3 10-Q, Note 11 | Future awards and capitalization |
| Capex | Cash PP&E purchases | P1 `$43.93/$40.43/$28.20/$24.70bn`; then explicit schedules; P8–P10 fade to terminal reinvestment, D/J | O1–O4 | 9M capex `$23.558bn`; Q3 `$14.5bn`; 2026 guide `$37–$39bn`; backlog-only FY2027 expected near 2026. [Q3 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); Q3 transcript pp. 5–6 | Growth versus replacement capex is not disclosed |
| Working capital | Change in AR, prepaids, AP, accruals, deferred revenue and customer liabilities | Opening NWC `$(15.369)bn D`; P1 investment `$(6)/$(6)/$(2)/$(5)bn J`; mature NWC funding ratios `−10%/−7.5%/0%/−5%` of incremental revenue | O1–O4 | Deferred revenue `$10.0bn`; management expects approximately `$9bn` prepayments/deposits; `$1.9bn` was reclassified to cancellable customer liabilities. [Q3 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); transcript p. 5 | Timing, refunds, credits and customer concentration |
| Customer-funded operating share | Customer deposits and deferred revenue are operating liabilities, not debt | Embedded in NWC above | O1–O4 | Filing classifies them outside debt and identifies timing of customer receipts as the main operating-cash-flow driver | Deposits may be refundable or contract-specific |
| Other reinvestment | VIE/JV and non-PP&E operating investment; no acquisitions or dividends | P1 4% of revenue, fading to 0.5%–1.0%, J | O1–O4 | TTM other reinvestment `$1.210bn`; VIE commitments up to `$1.9bn`, `$859m` funded at September 30. Q3 10-Q, Note 3 | Future site-development requirements |
| Opening debt and interest | Interest on opening carrying debt; sustainable refinancing within outcome | Opening debt `$46.873bn`; O1 `7.9%→6.5%`; O2 `7.9%→7.0%`; O3 peaks at 10%; O4 peaks at 9.5%, J | O1–O4 | Filed instruments carry approximately 7%–15% effective rates; management expected the next investment-grade DDTL at 7%–7.5%, financing more than 90% of associated capex. [Q3 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); transcript p. 5 | Refinancing price, covenant compliance and contract collateral |
| Leverage share `L` | Debt / invested capital; applied to each period’s net investment | `46.873 / (46.873 + 4.025 − 2.540) = 96.929153% D` | O1–O4 | September 30 debt, equity and excess assets | Extreme current leverage may not remain available; no outcome-specific lender share was better supported |
| Net borrowing | `L × (capex − D&A + WC + other reinvestment)` | Schedule values | O1–O4 | Policy formula; management expects asset-level debt to fund a significant majority of remaining capital needs | Debt availability is the most valuation-sensitive assumption |
| Tax | Normalized tax expense using NOLs | 25% combined rate J; `$4.3bn S` opening federal NOL; NOL offsets at most 80% of positive taxable income | O1–O4 | 21% federal rate; filed federal NOL; valuation allowance and Section 382 disclosure. [2025 Form 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) | Accounting and taxable income differ; state and foreign mix undisclosed |
| Terminal reinvestment | Net investment / NOPAT | `g/r = 36.6109% D` | O1–O4 | No structural moat survived research’s classification beyond year 10 | A durable moat would permit a higher RONIC, but none was evidenced |
| Shares | Constant diluted denominator; no buybacks | `614.125724m D` | All | Cover shares plus gross options, RSUs/RSAs and warrants; convertible shares excluded with debt retained | ATM issuance and future SBC could dilute further |
| Excess assets | Added once; earnings removed | `$2.540bn D` | O1–O4 and initially O5 | `$2.184bn` excess cash/securities plus `$356m` Level 3 investments | Strategic investments may realize below carrying value |

## Why period 1 differs from guidance or run rates

The period-1 revenue figures are 42%–101% above the Q3 annualized run rate because period 1 extends ten and a half months into 2027. The evidence supporting that ramp is the `$20–$21bn` year-end ARR target, more than `1.85 GW` expected active power, `$132.3bn` RPO with 36% expected in the first 24 months, and management’s statement that 2027 revenue should meaningfully exceed the ARR target. O3 and O4 remain lower than O1/O2 because delivery and repricing, respectively, impair that conversion.

O3 and O4 margins are more than 10% below Q3’s 62% adjusted EBITDA margin. O3 reflects rent, power and depreciation incurred before delayed capacity begins generating revenue. O4 reflects lower renewal price and utilization. The March investor presentation explicitly shows deployment expense preceding revenue and aggregate contribution-margin compression during overlapping ramps.

Every period-1 capex figure is more than 10% below Q3’s `$58bn` annualized rate. Q3 included `$14.5bn` of capex and management said deliveries had been pulled forward from Q4. O1 and O2 remain close to the `$37–$39bn` annual guide and management’s backlog-only 2027 indication; O3 and O4 cut future deployments as required by their mechanisms.

D&A is 41%–48% above the Q3 annualized amount because 9M capex was `$23.558bn`, construction in progress was `$9.339bn`, and newly commissioned equipment begins depreciating before its full revenue ramp.

Modeled taxes are more than 10% below Q3’s annualized tax expense. Q3 recorded tax expense despite a consolidated loss because valuation allowances limited recognition of tax benefits. The model instead charges no benefit on losses and uses the filed NOL against positive pretax income, subject to the 80% limit.

## Financing, terminal value and sensitivities

The September 30 filing shows `$47.505bn` debt principal, including `$10.974bn` contractually due in 2027. The model assumes maturities are refinanced within the outcome-specific interest-rate paths and uses the policy’s net-borrowing formula rather than tracing each legal facility separately. Customer advances remain operating liabilities.

Management’s financing evidence supports this treatment but also exposes the central risk: it expects asset-level debt to fund a significant majority of remaining needs, described a prospective facility financing more than 90% of associated capex, and expected approximately `$9bn` of customer prepayments. The zero-borrowing sensitivities demonstrate that neither O1 nor O2 is self-funded under the required owner-cash definition.

Owners supply any negative owner cash at `r`, with no increase in shares. That convention is especially punitive to O3 and O4 and causes the common-equity floor to bind even though their business mechanisms remain solvent.

Terminal cash is period-11 cash grown from period 10. Terminal value is `owner cash₁₁ / (r − g)` at the end of period 10.

| Outcome | Terminal revenue | EBITDA margin | NI | D&A | Capex | WC investment | Other | Net investment | Owner cash | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 118.94 | 55% | 18.35 | 26.17 | 36.16 | (0.40) | 1.19 | 10.78 | 18.02 | 297.36 |
| O2 | 83.34 | 52% | 5.11 | 23.33 | 28.20 | (0.21) | 0.83 | 5.49 | 4.94 | 81.53 |
| O3 | 54.85 | 48% | (4.13) | 19.20 | 20.72 | 0.00 | 0.44 | 1.96 | (4.19) | (69.11) |
| O4 | 32.30 | 38% | (2.52) | 9.04 | 9.82 | (0.05) | 0.16 | 0.89 | (2.54) | (41.97) |

All period-10 growth rates—4.4%, 4.1%, 3.9% and 4.0%—are within one percentage point of `g = 3.5%`. Terminal reinvestment/NOPAT is `36.61%`; `g / reinvestment rate = 9.56%`, equal to `r`. The following-period change in NOPAT divided by the invested-capital roll gives `9.24%`, slightly lower because period-11 investment is made against period-11 NOPAT. No terminal excess return is attributed to the time-boxed contract moat or outcome-dependent power/site moat.

| Outcome | `r−100bp` | Base `r` | `r+100bp` | P7 ratios held through terminal | Net borrowing set to zero |
|---|---:|---:|---:|---:|---:|
| O1 | $378.49 | **$311.18** | $263.09 | $345.83 | $0 floor; `$(8.68)` unfloored |
| O2 | $111.58 | **$92.94** | $79.58 | $113.83 | $0 floor; `$(131.35)` unfloored |
| O3 | $0 | **$0**; `$(110.84)` unfloored | $0 | $0; `$(109.89)` unfloored | $0; `$(242.15)` unfloored |
| O4 | $0 | **$0**; `$(77.43)` unfloored | $0 | $0; `$(89.13)` unfloored | $0; `$(133.93)` unfloored |
| O5 | $0 | **$0**; `$(4.52)` unfloored | $0 | Not applicable | Not applicable |

The P7-ratio sensitivity is deliberately counterfactual. O1’s higher value would require pre-fade economics to persist after the disclosed contract-lock-in period, which research did not establish as a structural moat.

## Evidence limitations

- The September 30 balance sheet is 46 days stale at the valuation date; intervening debt draws, capex and prepayments are not separately disclosed.
- RPO does not disclose contract-level capex, profitability, cancellation exposure or credits.
- The average-GW and revenue/GW paths are judgments because utilization and accelerator-hour pricing are not reported.
- The company does not separate replacement from growth capex.
- Six-year GPU accounting lives lack realized retirement and resale evidence.
- Taxable income, interest deductibility and jurisdictional mix cannot be reproduced from public disclosures.
- Level 3 investments may not realize their `$356m` carrying amount.
- The model necessarily assumes continued external finance. The zero-borrowing values show this is not a peripheral assumption.

## Source register

All sources were retrieved November 15, 2026, 02:19–02:27 CST.

- U.S. Department of the Treasury, [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row and 10-year column.
- Aswath Damodaran, NYU Stern, [“Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), November 1, 2026 trailing-12-month adjusted-payout ERP.
- Congressional Budget Office, [“The Budget and Economic Outlook: 2026 to 2036”](https://www.cbo.gov/publication/62105), Chapter 2, Figures 2-3 and 2-6.
- CoreWeave, Inc., [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), cover; financial statements; Notes 2, 3, 5, 10–13; Liquidity and Capital Resources.
- CoreWeave, Inc., [Form 10-K for December 31, 2025](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Note 12, Income Taxes.
- CoreWeave, [“Reports Strong Third Quarter 2026 Results”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx), Business Outlook.
- CoreWeave, [Q3 2026 earnings-call transcript](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf), pp. 3–6.
- CoreWeave, [March 2026 Investor Presentation](https://s205.q4cdn.com/133937190/files/doc_events/2026/Mar/02/March-2026-Investor-Presentation.pdf), pp. 5–10.
- CoreWeave, [“Continues to Contract New Compute Capacity at Higher Prices”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Continues-to-Contract-New-Compute-Capacity-at-Higher-Prices/default.aspx), September 17, 2026.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O1 | 27% → 27% | Not modeled → **$311.18** |
| M2 | O2 | 38% → 38% | Not modeled → **$92.94** |
| M3 | O3 | 12% → 12% | Not modeled → **$0**; `$(110.84)` unfloored |
| M4 | O4 | 14% → 14% | Not modeled → **$0**; `$(77.43)` unfloored |
| M5 | O5 | 9% → 9% | Not modeled → **$0**; `$(4.52)` unfloored |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scarcity Flywheel | 27% | **$311.18** |
| O2 | Contracted Buildout | 38% | **$92.94** |
| O3 | Delivery Impairment | 12% | **$0** |
| O4 | Demand Reset | 14% | **$0** |
| O5 | Capital Restructuring | 9% | **$0** |
|  | **Probability-weighted scenario value** | **100%** | **$119.34** |