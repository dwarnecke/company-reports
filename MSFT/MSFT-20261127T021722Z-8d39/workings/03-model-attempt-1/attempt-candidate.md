# MSFT — Stage 03: Model

**Constants —** `r = 0.0485 + 0.0441 = 0.0926` (9.26%): 4.85% newest nominal 10-year Treasury par yield on 25 November 2026, [U.S. Treasury daily yield curve, table line 585](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), plus 4.41% newest monthly trailing-12-month adjusted-payout U.S. implied equity premium on 1 November 2026, [Aswath Damodaran, “Equity Risk Premiums,” line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) (both S, retrieved 26 November 2026); valuation date **26 November 2026**; diluted shares **7.446 billion** (S); excess assets **$82.7881 billion** (D); debt share `L = 21.5417659%` (D); units are **USD billions except per-share values and percentages**.

“S” means sourced, “D” derived, and “J” judgment. Forecast figures are D from the stated J assumptions. Period 1 ends 26 November 2027; period 10 ends 26 November 2036.

The reproducible calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261127T021722Z-8d39/workings/03-model-dcf.ps1). It uses `[decimal]` arithmetic, passes a `1.25 + 0.75 = 2.00` control, creates every discount factor by repeated division, and reports a zero balance-sheet difference each year.

## Forecast conventions

Period 1 covers 27 November 2026–26 November 2027: approximately one remaining month of fiscal Q2 2027, the second half of FY2027, and the first five months of FY2028. It is built directly rather than by growing the TTM baseline.

Microsoft guided Q2 revenue to $96.0–$97.1 billion, Agents and Infra to $80.1–$80.7 billion, Devices and Consumer to $15.9–$16.4 billion, COGS to $32.7–$32.9 billion, operating expense to $18.5–$18.6 billion, tax to about 20%, and Q2 capex above $50 billion. It expected calendar-2026 capex of approximately $170 billion and FY2027 free cash flow to remain positive. [Microsoft, FY2027 Q1 earnings call, lines 264–298](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) (S/management judgment, retrieved 26 November 2026).

The latest balance sheet is 30 September 2026. No later filed balance sheet existed on the valuation date. I therefore use the September balances as the opening valuation-date proxy and do not manufacture a cash estimate for the intervening 57 days. Consequently, any unreported cash, debt or investment movement after September 30 is absent from excess assets and folded implicitly into the first forecast period; this is a limitation.

Owner cash flow follows the required formula:

`normalized net income to common + D&A – capex – working-capital investment – other reinvestment + net borrowing`.

SBC remains an expense inside operating costs and is never added back. Investment income, derivatives gains and OpenAI equity-method results are excluded from net income because the associated investments are included in excess assets at carrying value.

Finance leases are financing debt; operating leases, pensions and tax liabilities are operating. Finance-lease additions are included in capex. New borrowing is `L × net investment`; existing debt is refinanced. Owners fund any remaining shortfall without share issuance, so shares remain 7.446 billion.

### Opening operating balance sheet

The excess-asset calculation is:

`$64.509 cash and short-term investments + $37.808 equity and other investments – $12.600 restricted supplier investments – $6.9289 minimum operating cash = $82.7881 billion`.

Minimum operating cash is 2% of TTM revenue (J). The restricted $12.6 billion comprised $4.0 billion reported in short-term investments and $8.6 billion in equity and other investments. [Microsoft Q1 FY2027 10-Q, balance sheet, lines 249–313, and Note 1, lines 539–543](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (S, retrieved 26 November 2026).

| Opening operating balance sheet, 30 Sep. 2026 proxy | USD bn |
|---|---:|
| Minimum operating cash | 6.929 |
| Operating current assets | 121.628 |
| Productive assets, including restricted supplier investments | 537.880 |
| Operating-lease ROU asset | 30.178 |
| **Total operating assets** | **696.615** |
| Operating current liabilities | 135.367 |
| Operating-lease liabilities | 27.477 |
| Other operating liabilities | 39.596 |
| Senior debt and finance-lease debt | 106.454 |
| Operating equity residual | 387.721 |
| **Total liabilities and operating equity** | **696.615** |

Productive assets roll as opening productive assets plus capex and other reinvestment less D&A. Current assets, working capital and operating-lease balances follow the forecast ratios. Operating equity is the balancing owner account and is not used to value the shares.

## O1 — Stack Compounds — probability 0.40

The integrated agent and enterprise stack reinforces Microsoft’s existing customer-captivity and Azure scale advantages. Agents and Infra grows fastest while current capacity is scarce, then converges toward terminal growth. Gross margin bottoms at 66.5% as Azure mix rises and recovers to 67.5% through utilization and platform efficiency. R&D, sales and overhead grow slower than revenue, raising operating margin from 47.6% to 50.5%.

Management’s evidence for this mechanism includes 48% Azure growth, more-than-tripling Foundry revenue, 17% Microsoft 365 cloud growth, $677 billion commercial RPO, and reported fleet efficiencies. Counterevidence is the decline in Microsoft Cloud gross margin to 66%, the lack of standalone Copilot economics, and the scale of infrastructure investment. [Microsoft 10-Q, lines 1854–1866, 1921–1964](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm); [earnings call, lines 236–256 and 306–334](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) (S/management judgment, retrieved 26 November 2026).

### Operating schedule

| P | Agents & Infra | Devices & Consumer | Revenue | Gross margin | R&D | S&M | G&A | Operating margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 351.2 | 60.8 | 412.0 | 66.8% | 10.0% | 7.2% | 2.0% | 47.6% |
| 2 | 410.9 | 63.2 | 474.1 | 66.6% | 9.9% | 7.0% | 2.0% | 47.7% |
| 3 | 472.5 | 65.1 | 537.7 | 66.5% | 9.8% | 6.8% | 1.9% | 48.0% |
| 4 | 534.0 | 67.1 | 601.1 | 66.6% | 9.7% | 6.7% | 1.9% | 48.3% |
| 5 | 592.7 | 69.1 | 661.8 | 66.8% | 9.6% | 6.6% | 1.9% | 48.7% |
| 6 | 646.0 | 71.2 | 717.2 | 67.0% | 9.5% | 6.5% | 1.8% | 49.2% |
| 7 | 697.7 | 73.3 | 771.0 | 67.2% | 9.4% | 6.4% | 1.8% | 49.6% |
| 8 | 746.6 | 75.5 | 822.1 | 67.3% | 9.3% | 6.3% | 1.8% | 49.9% |
| 9 | 791.4 | 77.8 | 869.1 | 67.4% | 9.2% | 6.2% | 1.8% | 50.2% |
| 10 | 830.9 | 80.1 | 911.0 | 67.5% | 9.1% | 6.1% | 1.8% | 50.5% |

### Earnings and owner-cash-flow schedule

SBC is a memo amount already included in operating expenses.

| P | Operating income | Interest | Tax | Net income | SBC | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | PV | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 196.1 | 5.3 | 38.2 | 152.6 | 14.4 | 61.8 | 173.0 | (4.8) | 24.7 | 28.3 | 49.7 | 45.5 | 134.7 |
| 2 | 226.2 | 6.7 | 43.9 | 175.5 | 16.1 | 80.6 | 189.7 | (5.2) | 19.0 | 26.5 | 79.2 | 66.3 | 161.2 |
| 3 | 258.1 | 8.1 | 50.0 | 200.0 | 17.7 | 96.8 | 193.6 | (4.3) | 16.1 | 23.4 | 114.8 | 88.0 | 184.6 |
| 4 | 290.3 | 9.2 | 56.2 | 224.9 | 19.2 | 108.2 | 186.3 | (3.9) | 12.0 | 18.6 | 157.2 | 110.3 | 203.2 |
| 5 | 322.3 | 10.2 | 62.4 | 249.7 | 20.5 | 112.5 | 178.7 | (3.2) | 9.9 | 15.7 | 192.5 | 123.6 | 218.9 |
| 6 | 352.9 | 10.9 | 68.4 | 273.5 | 21.5 | 111.2 | 172.1 | (2.2) | 8.6 | 14.5 | 220.7 | 129.7 | 233.4 |
| 7 | 382.4 | 11.7 | 74.2 | 296.6 | 22.4 | 107.9 | 169.6 | (2.0) | 7.7 | 14.5 | 243.8 | 131.1 | 247.9 |
| 8 | 410.2 | 12.4 | 79.6 | 318.3 | 23.0 | 102.8 | 164.4 | (1.8) | 7.4 | 14.5 | 265.5 | 130.7 | 262.4 |
| 9 | 436.3 | 13.1 | 84.6 | 338.6 | 23.5 | 100.0 | 160.8 | (2.4) | 7.0 | 14.1 | 287.2 | 129.4 | 276.5 |
| 10 | 460.1 | 13.8 | 89.3 | 357.0 | 23.7 | 95.7 | 159.4 | (2.1) | 7.3 | 14.9 | 302.9 | 124.9 | 291.3 |

### Operating balance-sheet audit

| P | Operating assets | Operating liabilities ex-debt | Debt | Operating equity | Total L&E | Check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 863.4 | 241.8 | 134.7 | 486.8 | 863.4 | 0.0 |
| 2 | 1,024.7 | 282.1 | 161.2 | 581.4 | 1,024.7 | 0.0 |
| 3 | 1,172.8 | 323.7 | 184.6 | 664.6 | 1,172.8 | 0.0 |
| 4 | 1,293.4 | 359.4 | 203.2 | 730.8 | 1,293.4 | 0.0 |
| 5 | 1,392.1 | 385.8 | 218.9 | 787.4 | 1,392.1 | 0.0 |
| 6 | 1,476.9 | 404.5 | 233.4 | 839.1 | 1,476.9 | 0.0 |
| 7 | 1,563.1 | 424.8 | 247.9 | 890.4 | 1,563.1 | 0.0 |
| 8 | 1,646.7 | 441.5 | 262.4 | 942.8 | 1,646.7 | 0.0 |
| 9 | 1,721.9 | 452.8 | 276.5 | 992.6 | 1,721.9 | 0.0 |
| 10 | 1,801.4 | 464.6 | 291.3 | 1,045.5 | 1,801.4 | 0.0 |

### O1 valuation

`r = 9.26%`; normalized TTM ROIC is 26.42% (D); terminal `g = 3.5%` (J); `R = 18.0%` (J); period-11 NOPAT reinvestment is `g/R = 19.44%`.

| Valuation bridge | USD bn except/share |
|---|---:|
| PV of periods 1–10 | 1,079.70 |
| Period-11 revenue | 942.93 |
| Period-11 NOPAT | 380.94 |
| Period-11 net income | 369.29 |
| Period-11 net investment | 74.07 |
| Period-11 borrowing | 15.96 |
| Period-11 owner cash flow | 311.17 |
| Terminal value | 5,402.31 |
| PV of terminal value | 2,228.27 |
| Excess assets | 82.79 |
| Unfloored equity value | 3,390.76 |
| Unfloored value per share | **$455.38** |
| Floored value per share | **$455.38** |

## O2 — Compute Utility — probability 0.30

AI workload demand remains strong, but model routing, custom accelerators and competing clouds make incremental compute more substitutable. Gross margin falls from 66.0% to 63.5%; slower expense growth prevents a proportionate operating-margin collapse, but operating margin remains around 45% rather than recovering to O1 levels. Capex stays highest for longest in this outcome.

Microsoft explicitly identifies price reductions, underutilization, customer demand, competitive pricing and capital availability as risks. [Microsoft 10-Q, Risk Factors, lines 2410–2416](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (S, retrieved 26 November 2026).

### Operating schedule

| P | Agents & Infra | Devices & Consumer | Revenue | Gross margin | R&D | S&M | G&A | Operating margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 342.0 | 60.5 | 402.5 | 66.0% | 10.2% | 7.3% | 2.1% | 46.4% |
| 2 | 386.5 | 62.3 | 448.8 | 65.0% | 10.2% | 7.3% | 2.1% | 45.4% |
| 3 | 429.0 | 63.9 | 492.8 | 64.5% | 10.1% | 7.2% | 2.0% | 45.2% |
| 4 | 467.6 | 65.5 | 533.0 | 64.2% | 10.0% | 7.1% | 2.0% | 45.1% |
| 5 | 502.6 | 67.1 | 569.8 | 64.0% | 9.9% | 7.0% | 2.0% | 45.1% |
| 6 | 532.8 | 68.8 | 601.6 | 63.8% | 9.8% | 6.9% | 2.0% | 45.1% |
| 7 | 559.4 | 70.5 | 629.9 | 63.7% | 9.7% | 6.8% | 2.0% | 45.2% |
| 8 | 584.6 | 72.3 | 656.9 | 63.6% | 9.6% | 6.7% | 1.9% | 45.4% |
| 9 | 608.0 | 74.1 | 682.1 | 63.5% | 9.5% | 6.6% | 1.9% | 45.5% |
| 10 | 629.3 | 75.9 | 705.2 | 63.5% | 9.5% | 6.5% | 1.9% | 45.6% |

### Earnings and owner-cash-flow schedule

| P | Operating income | Interest | Tax | Net income | SBC | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | PV | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 186.8 | 5.3 | 36.3 | 145.1 | 14.1 | 60.4 | 173.1 | (3.2) | 28.2 | 29.7 | 37.1 | 34.0 | 136.1 |
| 2 | 203.7 | 6.8 | 39.4 | 157.6 | 15.3 | 78.5 | 193.0 | (3.3) | 22.4 | 28.8 | 52.7 | 44.2 | 164.9 |
| 3 | 222.8 | 8.2 | 42.9 | 171.6 | 16.3 | 93.6 | 197.1 | (3.0) | 19.7 | 25.9 | 77.3 | 59.2 | 190.8 |
| 4 | 240.4 | 9.5 | 46.2 | 184.7 | 17.1 | 106.6 | 191.9 | (2.4) | 16.0 | 21.3 | 107.1 | 75.2 | 212.1 |
| 5 | 257.0 | 10.6 | 49.3 | 197.1 | 17.7 | 114.0 | 182.3 | (1.8) | 14.2 | 17.4 | 133.6 | 85.8 | 229.5 |
| 6 | 271.3 | 11.5 | 52.0 | 207.9 | 18.0 | 114.3 | 168.4 | (1.5) | 12.0 | 13.9 | 157.2 | 92.4 | 243.4 |
| 7 | 284.7 | 12.2 | 54.5 | 218.1 | 18.3 | 107.1 | 157.5 | (1.4) | 11.3 | 13.0 | 170.7 | 91.8 | 256.4 |
| 8 | 298.2 | 12.8 | 57.1 | 228.3 | 18.4 | 98.5 | 144.5 | (1.3) | 9.9 | 11.7 | 185.5 | 91.4 | 268.2 |
| 9 | 310.3 | 13.4 | 59.4 | 237.5 | 19.1 | 88.7 | 136.4 | (1.2) | 8.9 | 11.9 | 194.1 | 87.5 | 280.1 |
| 10 | 321.6 | 14.0 | 61.5 | 246.1 | 19.7 | 77.6 | 134.0 | (1.1) | 8.5 | 13.7 | 196.0 | 80.9 | 293.9 |

### Operating balance-sheet audit

| P | Operating assets | Operating liabilities ex-debt | Debt | Operating equity | Total L&E | Check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 863.9 | 235.1 | 136.1 | 492.7 | 863.9 | 0.0 |
| 2 | 1,033.3 | 272.9 | 164.9 | 595.5 | 1,033.3 | 0.0 |
| 3 | 1,190.2 | 311.5 | 190.8 | 687.9 | 1,190.2 | 0.0 |
| 4 | 1,314.6 | 338.5 | 212.1 | 764.1 | 1,314.6 | 0.0 |
| 5 | 1,413.3 | 357.8 | 229.5 | 826.0 | 1,413.3 | 0.0 |
| 6 | 1,492.7 | 373.6 | 243.4 | 875.7 | 1,492.7 | 0.0 |
| 7 | 1,562.5 | 383.6 | 256.4 | 922.4 | 1,562.5 | 0.0 |
| 8 | 1,625.1 | 392.2 | 268.2 | 964.7 | 1,625.1 | 0.0 |
| 9 | 1,687.1 | 399.0 | 280.1 | 1,007.9 | 1,687.1 | 0.0 |
| 10 | 1,755.9 | 404.1 | 293.9 | 1,057.9 | 1,755.9 | 0.0 |

### O2 valuation

`r = 9.26%`; past normalized ROIC 26.42%; `g = 3.0%`; `R = 12.0%`; period-11 NOPAT reinvestment `g/R = 25.00%`.

| Valuation bridge | USD bn except/share |
|---|---:|
| PV of periods 1–10 | 742.27 |
| Period-11 revenue | 726.37 |
| Period-11 NOPAT | 264.98 |
| Period-11 net income | 253.22 |
| Period-11 net investment | 66.24 |
| Period-11 borrowing | 14.27 |
| Period-11 owner cash flow | 201.25 |
| Terminal value | 3,214.85 |
| PV of terminal value | 1,326.02 |
| Excess assets | 82.79 |
| Unfloored equity value | 2,151.07 |
| Unfloored value per share | **$288.89** |
| Floored value per share | **$288.89** |

## O3 — Agent Displacement — probability 0.15

A rival or model-neutral agent layer becomes the primary enterprise interface. Revenue peaks early, contracts modestly and recovers only after Microsoft cuts infrastructure investment and repositions the remaining Azure, LinkedIn and installed-base businesses. Gross margin bottoms at 58.0%, operating margin at 34.4%, and both partially recover by period 10. The forecast does not assume Microsoft disappears; it assumes the broad enterprise-captivity moat fails.

### Operating schedule

| P | Agents & Infra | Devices & Consumer | Revenue | Gross margin | R&D | S&M | G&A | Operating margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 337.0 | 60.0 | 397.0 | 65.5% | 10.5% | 8.0% | 2.2% | 44.8% |
| 2 | 353.9 | 60.0 | 413.9 | 63.5% | 11.0% | 8.5% | 2.3% | 41.7% |
| 3 | 353.9 | 58.8 | 412.7 | 61.5% | 11.5% | 9.0% | 2.5% | 38.5% |
| 4 | 343.2 | 57.6 | 400.9 | 59.5% | 12.0% | 9.5% | 2.6% | 35.4% |
| 5 | 336.4 | 57.0 | 393.4 | 58.5% | 12.0% | 9.5% | 2.6% | 34.4% |
| 6 | 336.4 | 57.0 | 393.4 | 58.0% | 11.5% | 9.0% | 2.5% | 35.0% |
| 7 | 339.7 | 57.6 | 397.4 | 58.0% | 11.0% | 8.5% | 2.4% | 36.1% |
| 8 | 346.5 | 58.8 | 405.3 | 58.2% | 10.5% | 8.0% | 2.3% | 37.4% |
| 9 | 355.2 | 60.2 | 415.4 | 58.5% | 10.0% | 7.5% | 2.2% | 38.8% |
| 10 | 365.8 | 62.0 | 427.9 | 59.0% | 9.5% | 7.0% | 2.1% | 40.4% |

### Earnings and owner-cash-flow schedule

| P | Operating income | Interest | Tax | Net income | SBC | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | PV | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 177.9 | 5.3 | 34.5 | 138.0 | 15.1 | 59.6 | 154.8 | (0.2) | 19.9 | 24.8 | 47.8 | 43.8 | 131.2 |
| 2 | 172.6 | 6.6 | 33.2 | 132.8 | 15.7 | 70.4 | 132.4 | 3.5 | 12.4 | 16.8 | 71.6 | 60.0 | 148.0 |
| 3 | 158.9 | 7.4 | 30.3 | 121.2 | 15.7 | 74.3 | 94.9 | 4.2 | 8.3 | 7.1 | 95.3 | 73.0 | 155.2 |
| 4 | 141.9 | 7.8 | 26.8 | 107.3 | 14.8 | 68.1 | 68.1 | 4.2 | 6.0 | 2.2 | 99.3 | 69.7 | 157.3 |
| 5 | 135.3 | 7.9 | 25.5 | 102.0 | 14.2 | 59.0 | 51.1 | 2.0 | 4.7 | (0.2) | 102.9 | 66.1 | 157.1 |
| 6 | 137.7 | 7.9 | 26.0 | 103.9 | 13.8 | 47.2 | 43.3 | 2.0 | 4.7 | 0.6 | 101.7 | 59.8 | 157.7 |
| 7 | 143.4 | 7.9 | 27.1 | 108.4 | 13.5 | 39.7 | 43.7 | 0.8 | 4.8 | 2.1 | 100.9 | 54.3 | 159.8 |
| 8 | 151.6 | 8.0 | 28.7 | 114.9 | 13.4 | 34.5 | 48.6 | 0.5 | 4.9 | 4.2 | 99.6 | 49.0 | 164.0 |
| 9 | 161.2 | 8.2 | 30.6 | 122.4 | 13.3 | 31.2 | 54.0 | 0.5 | 5.0 | 6.1 | 100.2 | 45.1 | 170.1 |
| 10 | 172.9 | 8.5 | 32.9 | 131.5 | 12.8 | 30.0 | 57.8 | 0.5 | 5.1 | 7.2 | 105.2 | 43.4 | 177.3 |

### Operating balance-sheet audit

| P | Operating assets | Operating liabilities ex-debt | Debt | Operating equity | Total L&E | Check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 835.6 | 229.1 | 131.2 | 475.3 | 835.6 | 0.0 |
| 2 | 924.1 | 238.0 | 148.0 | 538.1 | 924.1 | 0.0 |
| 3 | 954.5 | 233.1 | 155.2 | 566.2 | 954.5 | 0.0 |
| 4 | 950.8 | 216.5 | 157.3 | 577.0 | 950.8 | 0.0 |
| 5 | 936.3 | 200.6 | 157.1 | 578.5 | 936.3 | 0.0 |
| 6 | 931.2 | 191.6 | 157.7 | 581.9 | 931.2 | 0.0 |
| 7 | 935.7 | 186.0 | 159.8 | 590.0 | 935.7 | 0.0 |
| 8 | 952.0 | 182.0 | 164.0 | 606.0 | 952.0 | 0.0 |
| 9 | 980.6 | 182.4 | 170.1 | 628.2 | 980.6 | 0.0 |
| 10 | 1,015.5 | 184.0 | 177.3 | 654.2 | 1,015.5 | 0.0 |

### O3 valuation

`r = 9.26%`; past normalized ROIC 26.42%; `g = 2.5%`; `R = 10.5%`; period-11 NOPAT reinvestment `g/R = 23.81%`.

| Valuation bridge | USD bn except/share |
|---|---:|
| PV of periods 1–10 | 564.18 |
| Period-11 revenue | 438.59 |
| Period-11 NOPAT | 141.75 |
| Period-11 net income | 134.66 |
| Period-11 net investment | 33.75 |
| Period-11 borrowing | 7.27 |
| Period-11 owner cash flow | 108.18 |
| Terminal value | 1,600.32 |
| PV of terminal value | 660.08 |
| Excess assets | 82.79 |
| Unfloored equity value | 1,307.04 |
| Unfloored value per share | **$175.54** |
| Floored value per share | **$175.54** |

## O4 — Regulated Access — probability 0.15

Microsoft remains technologically competitive, but binding unbundling, interoperability, portability and neutral-access rules weaken bundle distribution and switching-cost economics. Agents and Infra slows toward 3%; gross margin falls to 63.2% before stabilizing, while expense leverage allows operating margin to recover from 43.5% to 45.2%.

The magnitude is a judgment: current European Teams commitments establish the mechanism but do not quantify the company-wide margin effect. [European Commission, “Commission accepts commitments offered by Microsoft to address competition concerns related to Teams,” pp. 1–3](https://ec.europa.eu/commission/presscorner/api/files/document/print/en/ip_25_2048/IP_25_2048_EN.pdf); [European Commission, preliminary Azure DMA position](https://digital-strategy.ec.europa.eu/en/news/commission-reaches-preliminary-position-amazons-and-microsofts-market-leading-cloud-services-should) (primary regulator sources, retrieved 26 November 2026).

### Operating schedule

| P | Agents & Infra | Devices & Consumer | Revenue | Gross margin | R&D | S&M | G&A | Operating margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 339.0 | 60.0 | 399.0 | 65.8% | 10.3% | 7.8% | 2.3% | 45.4% |
| 2 | 366.1 | 60.6 | 426.7 | 64.8% | 10.3% | 7.8% | 2.3% | 44.4% |
| 3 | 388.1 | 61.2 | 449.3 | 64.0% | 10.2% | 7.7% | 2.2% | 43.9% |
| 4 | 403.6 | 61.8 | 465.4 | 63.5% | 10.1% | 7.6% | 2.2% | 43.6% |
| 5 | 415.7 | 62.4 | 478.2 | 63.2% | 10.0% | 7.5% | 2.2% | 43.5% |
| 6 | 428.2 | 63.7 | 491.9 | 63.2% | 9.9% | 7.4% | 2.1% | 43.8% |
| 7 | 441.0 | 65.0 | 506.0 | 63.3% | 9.8% | 7.3% | 2.1% | 44.1% |
| 8 | 454.3 | 66.6 | 520.9 | 63.4% | 9.7% | 7.2% | 2.1% | 44.4% |
| 9 | 467.9 | 68.2 | 536.1 | 63.5% | 9.6% | 7.0% | 2.0% | 44.9% |
| 10 | 481.9 | 70.3 | 552.2 | 63.5% | 9.5% | 6.8% | 2.0% | 45.2% |

### Earnings and owner-cash-flow schedule

| P | Operating income | Interest | Tax | Net income | SBC | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | PV | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 181.1 | 5.3 | 35.2 | 140.7 | 14.4 | 59.9 | 159.6 | (1.4) | 21.9 | 25.9 | 46.3 | 42.4 | 132.4 |
| 2 | 189.5 | 6.6 | 36.6 | 146.3 | 14.9 | 72.5 | 157.9 | 1.1 | 17.1 | 22.3 | 65.1 | 54.5 | 154.7 |
| 3 | 197.2 | 7.7 | 37.9 | 151.6 | 15.3 | 80.9 | 143.8 | 1.5 | 13.5 | 16.8 | 90.5 | 69.4 | 171.4 |
| 4 | 202.9 | 8.6 | 38.9 | 155.5 | 15.4 | 83.8 | 130.3 | 1.4 | 11.6 | 12.8 | 108.7 | 76.3 | 184.3 |
| 5 | 208.0 | 9.2 | 39.8 | 159.0 | 15.3 | 81.3 | 119.5 | 1.1 | 9.6 | 10.5 | 120.6 | 77.5 | 194.8 |
| 6 | 215.4 | 9.7 | 41.1 | 164.6 | 15.2 | 73.8 | 108.2 | 0.2 | 8.9 | 9.4 | 130.4 | 76.7 | 204.2 |
| 7 | 223.1 | 10.2 | 42.6 | 170.3 | 15.2 | 65.8 | 101.2 | (0.3) | 7.6 | 9.2 | 136.8 | 73.6 | 213.4 |
| 8 | 231.3 | 10.7 | 44.1 | 176.5 | 15.6 | 57.3 | 99.0 | (0.3) | 7.3 | 10.5 | 138.3 | 68.1 | 223.9 |
| 9 | 240.7 | 11.2 | 45.9 | 183.6 | 15.5 | 53.6 | 96.5 | (0.3) | 7.0 | 10.7 | 144.7 | 65.2 | 234.5 |
| 10 | 249.6 | 11.7 | 47.6 | 190.3 | 16.0 | 49.7 | 96.6 | (0.3) | 7.2 | 11.6 | 148.1 | 61.1 | 246.1 |

### Operating balance-sheet audit

| P | Operating assets | Operating liabilities ex-debt | Debt | Operating equity | Total L&E | Check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 843.1 | 231.4 | 132.4 | 479.3 | 843.1 | 0.0 |
| 2 | 964.7 | 250.1 | 154.7 | 560.0 | 964.7 | 0.0 |
| 3 | 1,058.5 | 266.4 | 171.4 | 620.7 | 1,058.5 | 0.0 |
| 4 | 1,124.6 | 272.7 | 184.3 | 667.6 | 1,124.6 | 0.0 |
| 5 | 1,176.3 | 275.4 | 194.8 | 706.0 | 1,176.3 | 0.0 |
| 6 | 1,221.3 | 276.9 | 204.2 | 740.2 | 1,221.3 | 0.0 |
| 7 | 1,263.4 | 276.3 | 213.4 | 773.8 | 1,263.4 | 0.0 |
| 8 | 1,311.4 | 275.5 | 223.9 | 812.0 | 1,311.4 | 0.0 |
| 9 | 1,360.0 | 274.5 | 234.5 | 851.0 | 1,360.0 | 0.0 |
| 10 | 1,415.5 | 276.1 | 246.1 | 893.3 | 1,415.5 | 0.0 |

### O4 valuation

`r = 9.26%`; past normalized ROIC 26.42%; `g = 3.0%`; `R = 11.0%`; period-11 NOPAT reinvestment `g/R = 27.27%`.

| Valuation bridge | USD bn except/share |
|---|---:|
| PV of periods 1–10 | 664.73 |
| Period-11 revenue | 568.79 |
| Period-11 NOPAT | 205.68 |
| Period-11 net income | 195.83 |
| Period-11 net investment | 56.09 |
| Period-11 borrowing | 12.08 |
| Period-11 owner cash flow | 151.82 |
| Terminal value | 2,425.25 |
| PV of terminal value | 1,000.33 |
| Excess assets | 82.79 |
| Unfloored equity value | 1,747.85 |
| Unfloored value per share | **$234.74** |
| Floored value per share | **$234.74** |

## Material assumptions and evidence

| Assumption | Value | Outcomes | Evidence and classification |
|---|---|---|---|
| Period-1 segment revenue | O1 $351.2/$60.8; O2 $342.0/$60.5; O3 $337.0/$60.0; O4 $339.0/$60.0, Agents and Infra/Devices and Consumer | Outcome-specific | J anchored to Q2 guidance of $80.1–$80.7 and $15.9–$16.4 billion and Q1 actuals of $76.795/$15.484 billion. [Microsoft earnings call, lines 264–290](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1); [10-Q, segment discussion, lines 1917–1979](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm). |
| Agents and Infra growth after P1 | O1 17%, 15%, 13%, 11%, 9%, 8%, 7%, 6%, 5%; O2 13%, 11%, 9%, 7.5%, 6%, 5%, 4.5%, 4%, 3.5%; O3 5%, 0%, –3%, –2%, 0%, 1%, 2%, 2.5%, 3%; O4 8%, 6%, 4%, then 3% | Outcome-specific | J. Current evidence is 25% segment growth, 48% Azure growth, $677 billion commercial RPO with 30% expected in 12 months, and demand exceeding supply. [10-Q, lines 1921–1946 and 1241–1242](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm); [earnings call, lines 236–244 and 270–274](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1). |
| Devices and Consumer growth after P1 | O1 4% then 3%; O2 3% then 2.5%; O3 0%, –2%, –2%, –1%, 0%, 1%, 2%, 2.5%, 3%; O4 1% through P5, then 2%–3% | Outcome-specific | J. Q1 segment revenue fell 3%, Windows OEM and Devices fell 22%, Xbox fell 2%, while search ex-TAC grew 12%. [Earnings call, lines 258–263](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1). |
| Gross and operating margins | Full annual paths shown in schedules | Outcome-specific | J from TTM gross margin of 67.66% and operating margin of 47.10% (D), Q1 total gross margin 68%, operating margin 50%, Microsoft Cloud gross margin 66%, and Q2 midpoint-implied operating margin about 46.8%. Q1 efficiencies support O1; Azure mix and infrastructure costs support O2–O4. [10-Q income statement, lines 164–198 and MD&A lines 1841–1866](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm); [earnings call, lines 224–231 and 282–290](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1). |
| R&D, S&M and G&A ratios | Paths shown in schedules | All, outcome-specific | J anchored to TTM ratios of 10.53%, 7.71% and 2.32% (D). FY2026 R&D included compute, talent and infrastructure; management plans continued R&D investment and sales-motion changes. [Microsoft 2026 10-K, lines 1548–1600](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [earnings call, lines 377–402](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1). |
| SBC | P1 3.5%, 3.5%, 3.8%, 3.6% of revenue in O1–O4, respectively; paths fade to 2.6%, 2.8%, 3.0%, 2.9% | Outcome-specific | J anchored to TTM SBC $12.556 billion, 3.62% of revenue (D). SBC remains an expense. FY2026 SBC was $12.405 billion. [10-K, lines 3803–3811](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm). |
| Capex | P1 42%, 43%, 39%, 40% of revenue; P10 17.5%, 19%, 13.5%, 17.5% | Outcome-specific | J anchored to TTM cash capex $135.921 billion plus $20.653 billion finance-lease additions, Q1 capex $45.2 billion, Q2 above $50 billion, and $364.6 billion of uncommenced leases. [10-K cash flows, lines 2127–2168](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [10-Q lease note, lines 1276–1364](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm); [earnings call, lines 228–231 and 295–298](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1). |
| D&A | P1 15% of revenue all outcomes; paths reflect capex cohorts and fade to 10.5%, 11%, 7%, 9% | Outcome-specific | J anchored to TTM D&A $42.500 billion and Microsoft’s two-to-six-year server/network useful-life range. Most current capex was described as short-lived CPUs and GPUs. [10-K, lines 2438–2444 and 2942–2968](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [earnings call, lines 228–229](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1). |
| Other reinvestment | P1 6%, 7%, 5%, 5.5% of revenue; fades to 0.8%, 1.2%, 1.2%, 1.3% | Outcome-specific | J. TTM other investing cash use was $26.601 billion (D), principally component-purchase facilitation, while FY2026 acquisitions and purchased intangibles were $1.743 billion. [10-K, lines 1707 and 2165–2168](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [10-Q, lines 539–543 and 2165–2167](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm). |
| Working capital | Opening NWC –$13.739 billion; terminal revenue ratios –5.0%, –4.8%, +1.0%, –2.0% | Outcome-specific | D opening balance and J paths. Negative working capital reflects substantial unearned revenue. O3 assumes weakening prepayments and collections, moving to positive working capital. Balance-sheet components are from 10-Q lines 249–313. |
| Tax | 20% of pretax income throughout; terminal 20% | All | J anchored to Q1 effective rate 20%, Q2 guidance about 20%, FY2026 effective rate 19.4%, 21% federal statutory rate and FY2026 cash taxes of $21.188 billion. Loss/credit carryforwards are not large enough to warrant a separate shelter. [10-Q lines 1205–1221](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm); [10-K lines 3274–3304 and 3418–3439](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm). |
| Debt and `L` | Senior debt $35.481bn plus finance leases $70.973bn; invested capital $494.1749bn; `L=21.5417659%` | All | S/D. Invested capital is debt plus $470.509 billion book equity less $82.7881 billion excess assets. Operating leases remain operating. [10-Q lines 249–313, 1167–1200 and 1294–1337](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm). |
| Refinancing interest | 5.0% on opening debt | All | J. The current 10-year Treasury is 4.85%; 5% assumes Microsoft refinances at a modest high-grade spread while recognizing its existing finance leases carried a 4.5% weighted-average discount rate. |
| Excess assets | $82.7881 billion at carrying value | All | D from $64.509 billion cash/short investments plus $37.808 billion equity/other investments less $12.6 billion restricted investments and $6.9289 billion minimum cash. Investment income is excluded from forecast earnings. |
| Terminal growth `g` | O1 3.5%; O2 3.0%; O3 2.5%; O4 3.0% | Outcome-specific | J. All are below the approximately 4% long-run nominal-economy reference implied by the Federal Reserve’s 2.0% longer-run real GDP and 2.0% PCE inflation medians. [Federal Reserve, September 2026 SEP, lines 15–35](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) (S). |
| Current ROIC benchmark | 26.42% normalized TTM | All | D: TTM operating income $163.191 × (1–20% tax) ÷ $494.1749 invested capital. It is a backward-looking benchmark, not the terminal return assumption. |
| Return on new capital `R` | O1 18%; O2 12%; O3 10.5%; O4 11% | Outcome-specific | J. Each remains above `r` because the weigh stage retained at least one structural moat large enough to carry the company. O1 receives the largest spread. As a reasonableness benchmark, Damodaran’s January-2026 U.S. system/application software dataset reports 22.95% normalized ten-year ROIC and 29.32% lease-and-R&D-adjusted after-tax ROIC. [Damodaran, “Return on Capital by Sector,” lines 0–13 and 95–97](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) (benchmark, retrieved 26 November 2026). |

## Limitations and disagreements

- Microsoft has reported the new segments for only one quarter. Segment revenue can be forecast, but segment-specific capex, D&A, working capital and cost lines are not disclosed; those are modeled at company level.
- OpenAI and other equity investments are added at carrying value, not estimated fair value. OpenAI’s economic value could differ materially, and the related-party revenue/receivable relationship makes a clean operating/investment split imperfect.
- The $677 billion commercial RPO does not disclose customer concentration, cancellation protection, minimum use or how much is connected to OpenAI and other AI-native customers.
- The capex and D&A paths are especially uncertain because Microsoft does not disclose accelerator-cohort utilization, economic lives, resale values or impairments.
- Uncommenced leases of $364.6 billion are not added mechanically to debt because they are undiscounted, begin between FY2027 and FY2034 and are partly conditional. Their expected economic effect is represented through capex, lease assets and forecast borrowing.
- The $30.6 billion of unrecognized tax benefits and other long-term tax liabilities remains in operating liabilities. No incremental deduction is made for the IRS’s proposed $28.9 billion adjustment because Microsoft says its allowances are adequate; an adverse amount above the recorded provision would reduce value.
- The operating balance sheet uses ratio-driven assets and liabilities with operating equity as the balancing owner account. It proves financing consistency but is not a forecast of GAAP retained earnings or dividends.
- Borrowing at a constant 21.54% of net investment is a capital-structure convention, not a management commitment. The no-new-borrowing sensitivity shows the importance of that assumption.
- All four terminal values are the majority of outcome value. The terminal `g`, `R` and enduring-moat judgments therefore matter substantially.
- No new evidence contradicts the weigh-stage outcome definitions or probabilities. No stock price, analyst target, consensus forecast or reverse DCF was used.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 50.5% | 67.5% gross margin; R&D/S&M/G&A fall to 9.1%/6.1%/1.8% through utilization, shared infrastructure and cross-layer monetization | Structural enterprise customer captivity and Azure cost/scale; integrated agent stack remains outcome-dependent | 18.0% | MSFT normalized TTM ROIC 26.42%; software normalized ten-year benchmark 22.95% |
| O2 | 45.6% | 63.5% gross margin as compute pricing and depreciation absorb efficiency; operating expense leverage partly offsets | Enterprise captivity and Azure scale survive but protect participation more than marginal economics | 12.0% | Large haircut to MSFT 26.42% and software benchmark 22.95% |
| O3 | 40.4% | Gross margin recovers only to 59.0%; defensive R&D and sales costs normalize after displacement | Broad captivity fails; Azure scale and LinkedIn’s scarce professional graph survive | 10.5% | Just 1.24 points above `r`, reflecting only the surviving narrower moats |
| O4 | 45.2% | 63.5% gross margin and 18.3% combined operating-expense ratio after compliance and unbundling costs | Captivity becomes outcome-dependent; Azure scale and LinkedIn’s resource remain structural | 11.0% | Discount to current and sector returns for mandated access and weaker bundling |

## Sensitivities

Per-share values. Rate sensitivities use `r=8.26%` and `r=10.26%`; other assumptions, including `R`, remain unchanged. The last column holds gross margin, operating-expense, capex, D&A and working-capital ratios at period-5 levels for periods 6–10 while retaining each outcome’s revenue growth.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $561.63 | $381.02 | $433.18 | $436.04 |
| O2 | $348.97 | $245.60 | $268.55 | $278.11 |
| O3 | $204.72 | $153.87 | $166.17 | $164.52 |
| O4 | $280.48 | $201.67 | $218.30 | $227.55 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Stack Compounds | 0.40 | $455.38 |
| O2 | Compute Utility | 0.30 | $288.89 |
| O3 | Agent Displacement | 0.15 | $175.54 |
| O4 | Regulated Access | 0.15 | $234.74 |
| **Total / probability-weighted** |  | **1.00** | **$330.36** |