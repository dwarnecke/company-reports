Constants — `r = 9.06% = 4.86%` U.S. nominal 10-year par yield observed November 6, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=202611&type=daily_treasury_yield_curve)) `+ 4.20%` October 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 9, 2026; diluted shares `1,045.986m`; excess assets `$7,511m`; `L = $7,600m gross debt / $13,185m invested capital = 57.64%`; schedules are USD millions except percentages and per-share values.

# ServiceNow, Inc. — model stage

All sources were retrieved November 9, 2026, approximately 14:10–14:35 CST. “Fact” denotes a primary-source figure, “Derived” a reproduced calculation, and “Judgment” a forecast assumption. The complete reproducible calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261109T192342Z-88e5/workings/03-model-dcf.ps1).

## Important model finding

O1’s weigh-stage P6–P10 subscription-growth envelope of 10%–14% conflicts with the model rule requiring P10 growth to finish within about two percentage points of terminal growth. The O1 schedule therefore fades through 13%, 11%, 9%, 7% and 5%, producing an 8.96% P6–P10 CAGR versus the earlier 10% lower bound. O1, its 29% probability and its causal mechanism are retained; the contradiction is explicit rather than hidden by an aggressive terminal rate.

O4 also mechanically meets two individual O3 conditions in several periods—low owner-cash margin and low acquired-product ACV—but O4 is tested first, core renewal falls below O3’s 94% requirement, and the modeled cause is competitive migration rather than acquisition underperformance. It therefore remains O4.

## Model construction

ServiceNow reports one operating segment. The revenue schedule therefore uses its two disclosed revenue classes:

- Subscription revenue is driven by renewal plus expansion/new-logo additions: `growth = renewal + gross additions − 100%`.
- Professional services is modeled as a percentage of subscription revenue.
- Product-level AI and acquired-security revenue are not separately disclosed. AI ACV share and acquisition-cohort ACV are forecast as partition observables, not represented as additional revenue.

Owner cash is:

`net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing`.

SBC remains inside GAAP expenses and is never added back. Acquisitions and dividends are not separate forecast items.

The operating balance sheet starts with:

- Opening operating NWC: `$1,500 minimum cash + $2,222 AR + $606 current deferred commissions + $1,042 prepaids − $231 AP − $1,760 accrued liabilities − $7,600 current deferred revenue − $118 current lease liabilities = $(4,339)m`.
- Opening net long operating assets: `$17,524m`.
- Opening invested capital: `$13,096 equity + $7,600 debt − $7,511 excess assets = $13,185m`.

These are derived from the [September 2026 Form 10-Q, balance sheet p. 1](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). Invested capital rolls by capex less D&A, working-capital investment and other reinvestment. Debt rolls by `L × net investment`.

## Assumption register

| Assumption | Definition and units | Value/outcomes | Evidence and uncertainty |
|---|---|---|---|
| Equity hurdle | Annual decimal | 9.06%, all outcomes | Derived exactly as 0.0486 + 0.0420. No beta, company spread or market quote enters it. |
| Period timing | Twelve months ending each anniversary | P1 ends 2027-11-09; P10 ends 2036-11-09 | Fact: valuation date. P1 includes only November 10, 2026 onward. |
| P1 revenue | Total revenue, USDm | O1 19,010.3; O2 18,573.3; O3 18,014.6; O4 16,803.7 | Q4 subscription guidance midpoint is $4,250m; Q3 revenue was $4,106m. 2027 quarterly amounts are judgments tied to each outcome. [Q3 results, guidance pp. 1, 5](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm). |
| Renewal | Subscription renewal rate | 90.0%–98.0%, outcome-dependent | 98% was reported for 2025. Forecast declines are judgments under O3/O4. [2026 proxy, summary](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm). |
| Services mix | Services revenue/subscription revenue | 2.5%–3.2% | TTM services mix was 2.86%; Q3 was 2.96%. Management expected 2026 services to remain relatively flat as a revenue percentage. Q3 10-Q, MD&A. |
| Gross margin | GAAP consolidated | O1 73.0%→79.5%; O2 72.5%→78.0%; O3 70.0%→73.0%; O4 69.0%→70.0% after troughing at 65.0% | Five-year consolidated range was 77.1%–79.2%; TTM was 73.1% and Q3 70.5% after acquired-intangible amortization. O1 assumes integration recovery; O3/O4 do not. [2025 Form 10-K, statements pp. 71–73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); Q3 results pp. 10–15. |
| GAAP operating margin | Operating income/revenue | Full paths in schedules | Q4 GAAP guidance was 12%; FY2026 was 10%. Q3’s 9.38% reported margin becomes 12.35% after only $35m transaction cost and $87m severance are removed; SBC and acquired-intangible amortization remain. Q3 results pp. 13–19. |
| SBC | Expense/revenue | O1 14.5%→7.8%; O2 14.8%→9.2%; O3 15.5%→12.5%; O4 15.5%→13.5% | Q3 was 15.5%; management targets below 10% by 2029, but only O1/O2 approach or reach that target. [2026 Financial Analyst Day, pp. 130–132](https://s205.q4cdn.com/916135447/files/doc_presentation/2026/ServiceNow-FAD-2026.pdf). |
| D&A | D&A/revenue | 8.8%–9.5% in P1, fading to 4.5%–5.0% | Q3 annualized was 9.50%; historical 2021–2025 range was 5.1%–8.0%. Fade reflects finite acquired-intangible amortization; uncertainty remains around acquisition accounting. |
| Capex | PPE purchases/revenue | P1 2.5%–3.5%, fading to 5.5%–7.0% | Q3 was 2.22%; FY2026 guidance was about 3%; 2021–2025 history was 6.5%–7.8%. Terminal capex is restored toward historical rates rather than treating the current cloud/timing benefit as permanent. |
| Working capital | Investment as share of incremental revenue | O1/O2 `−25% × Δrevenue`; O3 −22%; O4 −20% | Derived historical cash-source ratios to incremental revenue were approximately 25.6%, 39.4%, 20.7%, 24.1% and 28.3% for 2021–2025. O3/O4 reductions are judgments reflecting weaker billings. |
| Other reinvestment | Separate recurring investment | Zero | No recurring non-acquisition item was identified that should be separately capitalized. R&D and integration costs remain in operating expense. |
| Tax | Cash provision/positive pretax income | 25%; no benefit on O4 losses | Q3 effective rate was 25.14%; FY2025 was 22.7%, while 9M26 was affected by tax adjustments. Loss benefits are not assumed without evidence. Q3 Form 10-Q, Note 17 p. 26. |
| Debt rate | Interest/opening debt | 4.2%→5.1% | Existing weighted coupon is approximately 4.13% derived; commercial paper was 4.05%. The revolver charges an adjusted benchmark plus 0.60%–1.00%. Refinancing raises the path gradually. Q3 Form 10-Q, debt note pp. 18–19. |
| Financing share | Net borrowing/net investment | `L = 57.64%`, O1–O4 | Derived from the latest operating balance sheet. The $3bn revolver was undrawn and ServiceNow was covenant-compliant; there is no primary evidence supporting a different lender-provided share in a specific going-concern outcome. |
| Excess assets | Added to operating equity value | $7,511m, O1–O4 | $6,961m cash/marketable securities less $1,500m operating minimum plus $2,050m strategic investments. Strategic investments enter at carrying value under the policy, despite valuation risk. |
| Shares | Constant diluted count | 1,045.986m | 1,037.917m period-end shares plus 8.069m Q3 treasury-stock dilution. No buyback accretion. Q3 Form 10-Q, cover and EPS Note 16. |
| Terminal growth | Nominal perpetual growth | 3.0% O1/O2; 2.5% O3; 1.0% O4 | Judgments. CBO projects 1.8% real growth from 2027–2036 and the Fed’s longer-run inflation objective is 2%; 3% is below their combined implication. O4 remains below inflation. [CBO, 2026–2036 outlook, GDP section](https://www.cbo.gov/publication/62105); [Federal Reserve, longer-run goals](https://www.federalreserve.gov/newsevents/pressreleases/monetary20260128b.htm). |
| O5 recovery | Recovery to common | Zero | Judgment. The outcome requires an uncured payment default or restructuring. No evidence supports common recovery after the operating shock and senior claims; existing assets remain in the debtor estate and are not added twice. |

## Period 1 construction

The current quarter is split by calendar day: 52/92 of estimated Q4 2026 remains after November 9, while 40/92 of Q4 2027 falls inside P1.

| Outcome | Remaining Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | First 40/92 of Q4 2027 | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2,471.1 | 4,600 | 4,750 | 4,950 | 2,239.1 | 19,010.3 |
| O2 | 2,471.1 | 4,500 | 4,650 | 4,800 | 2,152.2 | 18,573.3 |
| O3 | 2,471.1 | 4,400 | 4,500 | 4,600 | 2,043.5 | 18,014.6 |
| O4 | 2,471.1 | 4,200 | 4,200 | 4,150 | 1,782.6 | 16,803.7 |

The remaining-Q4 amount uses $4,250m subscription guidance plus a $122m services judgment. Cash generated or spent from October 1 through November 9 is no longer a future receipt. Because no November 9 balance sheet exists, the model assumes the net gap-period change remains within operating cash/NWC and makes no separate excess-asset adjustment. This is an unresolved timing limitation.

### O1 period 1

| Measure | O1 forecast | Management guidance | Latest quarter annualized, excluding identified one-offs | Target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 19,010.3 | Q4 subscription $4,245–$4,255; no total/P1 guide | 16,424 total | FY2030 subscription >$30bn; FY2026 AI ACV target $1.7bn |
| GAAP operating margin | 14.0% | Q4 12%; FY2026 10% | 12.35% | Rule-of-60-plus target is non-GAAP/FCF and not substituted |
| Capex | 665.4 / 3.5% | FY2026 approximately 3% | 364 / 2.22% | No P1 target |
| D&A | 1,672.9 / 8.8% | None | 1,560 / 9.50% | None |
| Tax | 25.0% | None | 25.14% | None |

### O2 period 1

| Measure | O2 forecast | Management guidance | Latest quarter annualized, excluding identified one-offs | Target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 18,573.3 | Q4 subscription $4,245–$4,255; no total/P1 guide | 16,424 total | FY2030 subscription >$30bn is not assumed |
| GAAP operating margin | 13.0% | Q4 12%; FY2026 10% | 12.35% | SBC below 10% by 2029 remains unproven |
| Capex | 612.9 / 3.3% | FY2026 approximately 3% | 364 / 2.22% | No P1 target |
| D&A | 1,653.0 / 8.9% | None | 1,560 / 9.50% | None |
| Tax | 25.0% | None | 25.14% | None |

### O3 period 1

| Measure | O3 forecast | Management guidance | Latest quarter annualized, excluding identified one-offs | Target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 18,014.6 | Q4 subscription $4,245–$4,255; no total/P1 guide | 16,424 total | Armis was expected to contribute about 125 bp to FY2026 subscription growth |
| GAAP operating margin | 10.0% | Q4 12%; FY2026 10% | 12.35% | Armis FY2026 headwind was 75 bp to non-GAAP OM and 200 bp to non-GAAP FCF margin |
| Capex | 540.4 / 3.0% | FY2026 approximately 3% | 364 / 2.22% | No P1 target |
| D&A | 1,657.3 / 9.2% | None | 1,560 / 9.50% | None |
| Tax | 25.0% | None | 25.14% | None |

Armis contribution and headwind figures are from the [Q1 2026 investor presentation, p. 8](https://s205.q4cdn.com/916135447/files/doc_financials/2026/q1/ServiceNow-1Q26-Investor-Presentation.pdf).

### O4 period 1

| Measure | O4 forecast | Management guidance | Latest quarter annualized, excluding identified one-offs | Target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 16,803.7 | Q4 subscription $4,245–$4,255; no total/P1 guide | 16,424 total | None supports displacement |
| GAAP operating margin | 8.0% | Q4 12%; FY2026 10% | 12.35% | None |
| Capex | 420.1 / 2.5% | FY2026 approximately 3% | 364 / 2.22% | No P1 target |
| D&A | 1,596.4 / 9.5% | None | 1,560 / 9.50% | None |
| Tax | 25.0% | None | 25.14% | None |

P1 revenue exceeds the annualized Q3 run rate by 15.75% in O1 and 13.09% in O2. The justification is the later measurement window, Q4’s guided subscription run rate, the outcome’s AI/expansion assumptions and the acquired-product contribution—not a claim that management guided to these amounts. O3 and O4 are 9.68% and 2.31% above the run rate.

All P1 subscription levels exceed FY2026 guidance by more than 2% because P1 consists principally of 2027, not FY2026. O1’s 14% margin is two percentage points above Q4 guidance and 13.4% above the one-off-adjusted Q3 rate; it requires immediate integration leverage. O3/O4 margins are respectively 19% and 35% below the run rate because their mechanisms begin with integration pressure or competitive loss. Capex differs from the latest run rate by more than 10% in every outcome because Q3’s 2.22% rate was below both history and the terminal asset requirement.

# O1 — AI Orchestrator

Central path: strong AI consumption and expansion produce $34.7bn subscription revenue by P5, AI reaches 28% of ACV, and GAAP operating leverage follows declining SBC and acquisition amortization. P5 owner-cash margin is 19.55%; P6–P10 averages 21.62%.

## Income schedule

| P | End | Subscription | Services | Revenue | GM | Gross profit | OM | Operating income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 18,456.6 | 553.7 | 19,010.3 | 73.0% | 13,877.5 | 14.0% | 2,661.4 | 319.2 | 2,342.2 | 585.6 | 1,756.7 |
| 2 | 2028-11-09 | 21,778.7 | 653.4 | 22,432.1 | 74.2% | 16,644.6 | 16.5% | 3,701.3 | 279.6 | 3,421.6 | 855.4 | 2,566.2 |
| 3 | 2029-11-09 | 25,590.0 | 742.1 | 26,332.1 | 75.2% | 19,801.8 | 19.0% | 5,003.1 | 242.8 | 4,760.3 | 1,190.1 | 3,570.2 |
| 4 | 2030-11-09 | 29,940.3 | 838.3 | 30,778.7 | 76.2% | 23,453.3 | 22.0% | 6,771.3 | 210.6 | 6,560.7 | 1,640.2 | 4,920.6 |
| 5 | 2031-11-09 | 34,730.8 | 937.7 | 35,668.5 | 77.2% | 27,536.1 | 24.5% | 8,738.8 | 174.2 | 8,564.6 | 2,141.1 | 6,423.4 |
| 6 | 2032-11-09 | 39,245.8 | 1,020.4 | 40,266.2 | 78.0% | 31,407.6 | 26.5% | 10,670.5 | 142.1 | 10,528.4 | 2,632.1 | 7,896.3 |
| 7 | 2033-11-09 | 43,562.8 | 1,089.1 | 44,651.9 | 78.5% | 35,051.7 | 28.0% | 12,502.5 | 118.3 | 12,384.2 | 3,096.1 | 9,288.2 |
| 8 | 2034-11-09 | 47,483.5 | 1,187.1 | 48,670.6 | 79.0% | 38,449.7 | 29.0% | 14,114.5 | 103.3 | 14,011.2 | 3,502.8 | 10,508.4 |
| 9 | 2035-11-09 | 50,807.3 | 1,270.2 | 52,077.5 | 79.2% | 41,245.4 | 30.0% | 15,623.3 | 98.7 | 15,524.6 | 3,881.1 | 11,643.4 |
| 10 | 2036-11-09 | 53,347.7 | 1,333.7 | 54,681.4 | 79.5% | 43,471.7 | 30.5% | 16,677.8 | 105.8 | 16,572.0 | 4,143.0 | 12,429.0 |

## Owner cash and operating balance sheet

| P | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Margin | Close NWC | Long operating assets | Close IC | Close debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,756.7 | 1,672.9 | 665.4 | (894.8) | 0 | (1,902.4) | (1,096.5) | 2,562.5 | 13.48% | (5,233.8) | 16,516.5 | 11,282.6 | 6,503.5 |
| 2 | 2,566.2 | 1,749.7 | 897.3 | (855.5) | 0 | (1,707.9) | (984.4) | 3,289.7 | 14.67% | (6,089.3) | 15,664.0 | 9,574.8 | 5,519.0 |
| 3 | 3,570.2 | 1,843.2 | 1,184.9 | (975.0) | 0 | (1,633.3) | (941.5) | 4,262.1 | 16.19% | (7,064.3) | 15,005.7 | 7,941.4 | 4,577.6 |
| 4 | 4,920.6 | 1,939.1 | 1,538.9 | (1,111.6) | 0 | (1,511.8) | (871.4) | 5,560.9 | 18.07% | (8,175.9) | 14,605.6 | 6,429.7 | 3,706.2 |
| 5 | 6,423.4 | 2,033.1 | 1,961.8 | (1,222.5) | 0 | (1,293.8) | (745.8) | 6,971.5 | 19.55% | (9,398.4) | 14,534.3 | 5,135.9 | 2,960.4 |
| 6 | 7,896.3 | 2,134.1 | 2,335.4 | (1,149.4) | 0 | (948.1) | (546.5) | 8,297.9 | 20.61% | (10,547.8) | 14,735.6 | 4,187.8 | 2,413.9 |
| 7 | 9,288.2 | 2,232.6 | 2,723.8 | (1,096.4) | 0 | (605.3) | (348.9) | 9,544.6 | 21.38% | (11,644.2) | 15,226.8 | 3,582.6 | 2,065.0 |
| 8 | 10,508.4 | 2,336.2 | 3,114.9 | (1,004.7) | 0 | (225.9) | (130.2) | 10,604.1 | 21.79% | (12,648.9) | 16,005.5 | 3,356.6 | 1,934.8 |
| 9 | 11,643.4 | 2,395.6 | 3,489.2 | (851.7) | 0 | 241.9 | 139.4 | 11,541.0 | 22.16% | (13,500.6) | 17,099.1 | 3,598.5 | 2,074.2 |
| 10 | 12,429.0 | 2,460.7 | 3,827.7 | (651.0) | 0 | 716.1 | 412.7 | 12,125.7 | 22.18% | (14,151.6) | 18,466.2 | 4,314.6 | 2,487.0 |

P10 bridge: `12,429.0 + 2,460.7 − 3,827.7 − (−651.0) − 0 + 412.7 = 12,125.7`.

## Partition tests

“Gross add” is expansion/new-logo revenue required after allowing for renewal. Displacement cause is zero throughout; core-exit and default flags are zero throughout.

| P/end | Sub growth | Renewal | Gross add | cRPO growth | AI share | Sub revenue $bn | Owner margin | Acq. ACV $bn | Impairment $bn | O4 period pass | O3 count | O1 P5 gate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 19.0% | 98.0% | 21.0% | 19.0% | 14% | 18.5 | 13.48% | 0.7 | 0.0 | 0 | 1 | 0 |
| 2 / 2028-11-09 | 18.0% | 98.0% | 20.0% | 18.0% | 18% | 21.8 | 14.67% | 1.1 | 0.0 | 0 | 0 | 0 |
| 3 / 2029-11-09 | 17.5% | 98.0% | 19.5% | 17.0% | 22% | 25.6 | 16.19% | 1.6 | 0.0 | 0 | 0 | 0 |
| 4 / 2030-11-09 | 17.0% | 98.0% | 19.0% | 16.0% | 26% | 29.9 | 18.07% | 2.1 | 0.0 | 0 | 0 | 0 |
| 5 / 2031-11-09 | 16.0% | 98.0% | 18.0% | 15.0% | 28% | 34.7 | 19.55% | 2.8 | 0.2 | 0 | 0 | 1 |
| 6 / 2032-11-09 | 13.0% | 97.8% | 15.2% | 13.0% | 30% | 39.2 | 20.61% | 3.4 | 0.2 | 0 | 0 | 0 |
| 7 / 2033-11-09 | 11.0% | 97.8% | 13.2% | 11.0% | 32% | 43.6 | 21.38% | 4.0 | 0.2 | 0 | 0 | 0 |
| 8 / 2034-11-09 | 9.0% | 97.5% | 11.5% | 9.0% | 33% | 47.5 | 21.79% | 4.6 | 0.2 | 0 | 0 | 0 |
| 9 / 2035-11-09 | 7.0% | 97.5% | 9.5% | 7.0% | 34% | 50.8 | 22.16% | 5.2 | 0.2 | 0 | 0 | 0 |
| 10 / 2036-11-09 | 5.0% | 97.5% | 7.5% | 5.0% | 35% | 53.3 | 22.18% | 5.8 | 0.2 | 0 | 0 | 0 |

O1’s P5 gate passes, and average P6–P10 owner margin is 21.62%, so final O1 assignment passes at P10.

## Valuation and terminal economics

| Item | Result |
|---|---:|
| PV of P1–P10 owner cash | 42,663.0 |
| PV of terminal value | 85,722.3 |
| Excess assets | 7,511.0 |
| Equity value | 135,896.3 |
| Per share | **$129.92** |
| Per share with net borrowing zero | **$127.93** |
| `r − 100 bp` | $157.98 |
| `r + 100 bp` | $109.96 |
| P8 operating/capex/D&A ratios held in terminal | $127.15 |

Terminal forward year: revenue $56,321.8m; operating margin 30.5%; D&A $2,534.5m; capex $3,942.5m; WC investment $(410.1)m; net investment $997.9m; net borrowing $575.2m; owner cash $12,365.8m. Terminal value is `owner cash /(9.06% − 3.00%)`.

Total reinvestment/NOPAT is 7.75%, implying a 38.73% return on new capital from `g/reinvestment rate`; balance-sheet ROIC is 267.65%. Both exceed `r`. The named structural moat supporting excess return is switching costs and lock-in from embedded data, integrations, workflows, retraining and migration risk. The balance-sheet measure is much less reliable because advance billings make NWC increasingly negative and acquisition intangibles amortize; it should not be read as a literal project return. TTM reported and one-off-normalized after-tax operating return on opening IC were only 8.49% and 11.01%, respectively.

# O2 — Workflow Compounder

Central path: renewal remains high and the platform expands steadily, but AI share reaches only 21% by P5 and 29% by P10. It misses both O1 gates and is assigned through the residual rule.

## Income schedule

| P | End | Subscription | Services | Revenue | GM | Gross profit | OM | Operating income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 18,049.9 | 523.4 | 18,573.3 | 72.5% | 13,465.6 | 13.0% | 2,414.5 | 319.2 | 2,095.3 | 523.8 | 1,571.5 |
| 2 | 2028-11-09 | 20,396.3 | 591.5 | 20,987.8 | 73.5% | 15,426.1 | 15.0% | 3,148.2 | 281.5 | 2,866.6 | 716.7 | 2,150.0 |
| 3 | 2029-11-09 | 22,843.9 | 639.6 | 23,483.5 | 74.5% | 17,495.2 | 17.0% | 3,992.2 | 250.4 | 3,741.8 | 935.4 | 2,806.3 |
| 4 | 2030-11-09 | 25,356.7 | 710.0 | 26,066.7 | 75.2% | 19,602.2 | 19.0% | 4,952.7 | 227.2 | 4,725.5 | 1,181.4 | 3,544.1 |
| 5 | 2031-11-09 | 27,892.4 | 753.1 | 28,645.5 | 76.0% | 21,770.6 | 21.5% | 6,158.8 | 202.7 | 5,956.1 | 1,489.0 | 4,467.1 |
| 6 | 2032-11-09 | 30,402.7 | 820.9 | 31,223.6 | 76.6% | 23,917.3 | 22.5% | 7,025.3 | 184.4 | 6,840.9 | 1,710.2 | 5,130.7 |
| 7 | 2033-11-09 | 32,834.9 | 853.7 | 33,688.6 | 77.1% | 25,973.9 | 23.5% | 7,916.8 | 171.8 | 7,745.1 | 1,936.3 | 5,808.8 |
| 8 | 2034-11-09 | 35,133.4 | 913.5 | 36,046.9 | 77.5% | 27,936.3 | 24.2% | 8,723.3 | 165.3 | 8,558.1 | 2,139.5 | 6,418.5 |
| 9 | 2035-11-09 | 37,241.4 | 931.0 | 38,172.4 | 77.8% | 29,698.1 | 24.8% | 9,466.8 | 166.1 | 9,300.7 | 2,325.2 | 6,975.5 |
| 10 | 2036-11-09 | 39,103.5 | 977.6 | 40,081.0 | 78.0% | 31,263.2 | 25.2% | 10,100.4 | 171.8 | 9,928.6 | 2,482.2 | 7,446.5 |

## Owner cash and operating balance sheet

| P | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Margin | Close NWC | Long operating assets | Close IC | Close debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,571.5 | 1,653.0 | 612.9 | (785.6) | 0 | (1,825.7) | (1,052.3) | 2,344.8 | 12.62% | (5,124.6) | 16,483.9 | 11,359.3 | 6,547.7 |
| 2 | 2,150.0 | 1,679.0 | 797.5 | (603.6) | 0 | (1,485.1) | (856.0) | 2,779.0 | 13.24% | (5,728.2) | 15,602.4 | 9,874.2 | 5,691.6 |
| 3 | 2,806.3 | 1,690.8 | 1,009.8 | (623.9) | 0 | (1,304.9) | (752.2) | 3,359.1 | 14.30% | (6,352.1) | 14,921.4 | 8,569.3 | 4,939.4 |
| 4 | 3,544.1 | 1,694.3 | 1,251.2 | (645.8) | 0 | (1,088.9) | (627.7) | 4,005.4 | 15.37% | (6,997.9) | 14,478.2 | 7,480.3 | 4,311.8 |
| 5 | 4,467.1 | 1,690.1 | 1,518.2 | (644.7) | 0 | (816.6) | (470.7) | 4,813.0 | 16.80% | (7,642.6) | 14,306.4 | 6,663.8 | 3,841.1 |
| 6 | 5,130.7 | 1,717.3 | 1,779.7 | (644.5) | 0 | (582.1) | (335.5) | 5,377.3 | 17.22% | (8,287.1) | 14,368.8 | 6,081.7 | 3,505.6 |
| 7 | 5,808.8 | 1,751.8 | 2,021.3 | (616.3) | 0 | (346.8) | (199.9) | 5,955.7 | 17.68% | (8,903.4) | 14,638.3 | 5,734.9 | 3,305.7 |
| 8 | 6,418.5 | 1,766.3 | 2,271.0 | (589.6) | 0 | (84.9) | (48.9) | 6,454.5 | 17.91% | (9,493.0) | 15,143.0 | 5,650.0 | 3,256.7 |
| 9 | 6,975.5 | 1,794.1 | 2,519.4 | (531.4) | 0 | 193.9 | 111.8 | 6,893.4 | 18.06% | (10,024.4) | 15,868.3 | 5,843.9 | 3,368.5 |
| 10 | 7,446.5 | 1,803.6 | 2,805.7 | (477.2) | 0 | 524.9 | 302.5 | 7,224.1 | 18.02% | (10,501.5) | 16,870.3 | 6,368.8 | 3,671.0 |

P10 bridge: `7,446.5 + 1,803.6 − 2,805.7 − (−477.2) − 0 + 302.5 = 7,224.1`.

## Partition tests

Displacement cause, acquisition-attribution, core-exit and default flags remain zero.

| P/end | Sub growth | Renewal | Gross add | cRPO growth | AI share | Sub revenue $bn | Owner margin | Acq. ACV $bn | Impairment $bn | O4 pass | O3 count | O1 gate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 14% | 98.0% | 16.0% | 14% | 11% | 18.0 | 12.62% | 0.6 | 0 | 0 | 1 | 0 |
| 2 / 2028-11-09 | 13% | 98.0% | 15.0% | 13% | 14% | 20.4 | 13.24% | 0.8 | 0 | 0 | 1 | 0 |
| 3 / 2029-11-09 | 12% | 98.0% | 14.0% | 12% | 17% | 22.8 | 14.30% | 1.1 | 0 | 0 | 0 | 0 |
| 4 / 2030-11-09 | 11% | 98.0% | 13.0% | 11% | 19% | 25.4 | 15.37% | 1.5 | 0 | 0 | 0 | 0 |
| 5 / 2031-11-09 | 10% | 97.8% | 12.2% | 10% | 21% | 27.9 | 16.80% | 2.0 | 0 | 0 | 0 | 0 |
| 6 / 2032-11-09 | 9% | 97.8% | 11.2% | 9% | 23% | 30.4 | 17.22% | 2.5 | 0 | 0 | 0 | 0 |
| 7 / 2033-11-09 | 8% | 97.5% | 10.5% | 8% | 25% | 32.8 | 17.68% | 3.0 | 0 | 0 | 0 | 0 |
| 8 / 2034-11-09 | 7% | 97.5% | 9.5% | 7% | 27% | 35.1 | 17.91% | 3.5 | 0 | 0 | 0 | 0 |
| 9 / 2035-11-09 | 6% | 97.2% | 8.8% | 6% | 28% | 37.2 | 18.06% | 4.0 | 0 | 0 | 0 | 0 |
| 10 / 2036-11-09 | 5% | 97.0% | 8.0% | 5% | 29% | 39.1 | 18.02% | 4.5 | 0 | 0 | 0 | 0 |

No prior test passes; O2 residual assignment passes at P10.

## Valuation and terminal economics

| Item | Result |
|---|---:|
| PV of P1–P10 owner cash | 28,886.1 |
| PV of terminal value | 50,967.9 |
| Excess assets | 7,511.0 |
| Equity value | 87,365.0 |
| Per share | **$83.52** |
| Per share with net borrowing zero | **$82.18** |
| `r − 100 bp` | $100.31 |
| `r + 100 bp` | $71.55 |
| P8 ratios held in terminal | $82.75 |

Terminal revenue is $41,283.5m; operating margin 25.2%; D&A $1,857.8m; capex $2,889.8m; WC investment $(300.6)m; net investment $731.5m; net borrowing $421.6m; owner cash $7,352.3m.

The 9.37% reinvestment rate implies 32.00% on new capital; balance-sheet ROIC is 115.86%. Structural switching costs and advance-billing economics support returns above `r`, but the balance-sheet measure has the same negative-NWC and amortization distortion noted under O1.

# O3 — Acquisition Overreach

Central path: core renewal remains at least 95%, but acquired-product ACV is only $0.9bn at P5, cumulative impairment reaches $3.5bn, and owner-cash margin remains below 12% through P8.

## Income schedule

| P | End | Subscription | Services | Revenue | GM | Gross profit | OM | Operating income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 17,456.0 | 558.6 | 18,014.6 | 70.0% | 12,610.2 | 10.0% | 1,801.5 | 319.2 | 1,482.3 | 370.6 | 1,111.7 |
| 2 | 2028-11-09 | 19,201.6 | 614.5 | 19,816.1 | 69.5% | 13,772.2 | 9.0% | 1,783.4 | 285.0 | 1,498.4 | 374.6 | 1,123.8 |
| 3 | 2029-11-09 | 20,929.8 | 648.8 | 21,578.6 | 69.5% | 14,997.1 | 8.0% | 1,726.3 | 254.5 | 1,471.8 | 368.0 | 1,103.9 |
| 4 | 2030-11-09 | 22,604.1 | 678.1 | 23,282.3 | 70.0% | 16,297.6 | 9.0% | 2,095.4 | 230.6 | 1,864.8 | 466.2 | 1,398.6 |
| 5 | 2031-11-09 | 24,186.4 | 701.4 | 24,887.8 | 70.5% | 17,545.9 | 10.5% | 2,613.2 | 204.0 | 2,409.2 | 602.3 | 1,806.9 |
| 6 | 2032-11-09 | 25,879.5 | 750.5 | 26,630.0 | 71.0% | 18,907.3 | 11.5% | 3,062.4 | 182.7 | 2,879.7 | 719.9 | 2,159.8 |
| 7 | 2033-11-09 | 27,432.3 | 768.1 | 28,200.4 | 71.5% | 20,163.3 | 13.0% | 3,666.0 | 165.9 | 3,500.1 | 875.0 | 2,625.1 |
| 8 | 2034-11-09 | 28,803.9 | 806.5 | 29,610.4 | 72.0% | 21,319.5 | 14.5% | 4,293.5 | 156.1 | 4,137.4 | 1,034.4 | 3,103.1 |
| 9 | 2035-11-09 | 30,100.0 | 812.7 | 30,912.7 | 72.5% | 22,411.7 | 17.0% | 5,255.2 | 153.6 | 5,101.6 | 1,275.4 | 3,826.2 |
| 10 | 2036-11-09 | 31,304.0 | 845.2 | 32,149.3 | 73.0% | 23,469.0 | 18.5% | 5,947.6 | 156.1 | 5,791.5 | 1,447.9 | 4,343.7 |

## Owner cash and operating balance sheet

| P | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Margin | Close NWC | Long operating assets | Close IC | Close debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,111.7 | 1,657.3 | 540.4 | (568.4) | 0 | (1,685.3) | (971.4) | 1,825.6 | 10.13% | (4,907.4) | 16,407.1 | 11,499.7 | 6,628.6 |
| 2 | 1,123.8 | 1,743.8 | 673.7 | (396.3) | 0 | (1,466.4) | (845.2) | 1,745.0 | 8.81% | (5,303.7) | 15,337.0 | 10,033.3 | 5,783.3 |
| 3 | 1,103.9 | 1,791.0 | 841.6 | (387.8) | 0 | (1,337.2) | (770.8) | 1,670.3 | 7.74% | (5,691.5) | 14,387.6 | 8,696.1 | 5,012.5 |
| 4 | 1,398.6 | 1,816.0 | 1,024.4 | (374.8) | 0 | (1,166.4) | (672.3) | 1,892.7 | 8.13% | (6,066.3) | 13,596.0 | 7,529.7 | 4,340.2 |
| 5 | 1,806.9 | 1,791.9 | 1,219.5 | (353.2) | 0 | (925.6) | (533.6) | 2,199.0 | 8.84% | (6,419.5) | 13,023.6 | 6,604.0 | 3,806.7 |
| 6 | 2,159.8 | 1,784.2 | 1,438.0 | (383.3) | 0 | (729.5) | (420.5) | 2,468.8 | 9.27% | (6,802.8) | 12,677.4 | 5,874.6 | 3,386.2 |
| 7 | 2,625.1 | 1,748.4 | 1,635.6 | (345.5) | 0 | (458.3) | (264.2) | 2,819.2 | 10.00% | (7,148.3) | 12,564.6 | 5,416.3 | 3,122.0 |
| 8 | 3,103.1 | 1,717.4 | 1,835.8 | (310.2) | 0 | (191.8) | (110.5) | 3,184.3 | 10.75% | (7,458.5) | 12,683.0 | 5,224.5 | 3,011.5 |
| 9 | 3,826.2 | 1,669.3 | 2,040.2 | (286.5) | 0 | 84.4 | 48.7 | 3,790.4 | 12.26% | (7,745.0) | 13,054.0 | 5,309.0 | 3,060.2 |
| 10 | 4,343.7 | 1,607.5 | 2,250.4 | (272.0) | 0 | 371.0 | 213.8 | 4,186.5 | 13.02% | (8,017.0) | 13,696.9 | 5,679.9 | 3,274.0 |

P10 bridge: `4,343.7 + 1,607.5 − 2,250.4 − (−272.0) − 0 + 213.8 = 4,186.5`.

## Partition tests

Acquisition-attribution is one throughout; displacement cause, core-exit and default flags are zero.

| P/end | Sub growth | Renewal | Gross add | cRPO growth | AI share | Sub revenue $bn | Owner margin | Acq. ACV $bn | Impairment $bn | O4 pass | O3 count | O1 gate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 10% | 97.5% | 12.5% | 9% | 10% | 17.5 | 10.13% | 0.45 | 0.0 | 0 | 2 | 0 |
| 2 / 2028-11-09 | 10% | 97.0% | 13.0% | 8% | 12% | 19.2 | 8.81% | 0.55 | 0.5 | 0 | 2 | 0 |
| 3 / 2029-11-09 | 9% | 96.8% | 12.2% | 7% | 14% | 20.9 | 7.74% | 0.65 | 1.5 | 0 | 2 | 0 |
| 4 / 2030-11-09 | 8% | 96.5% | 11.5% | 6% | 15% | 22.6 | 8.13% | 0.75 | 2.5 | 0 | 2 | 0 |
| 5 / 2031-11-09 | 7% | 96.0% | 11.0% | 5% | 17% | 24.2 | 8.84% | 0.90 | 3.5 | 0 | 3 | 0 |
| 6 / 2032-11-09 | 7% | 95.8% | 11.2% | 5% | 18% | 25.9 | 9.27% | 0.95 | 3.5 | 0 | 3 | 0 |
| 7 / 2033-11-09 | 6% | 95.5% | 10.5% | 4% | 19% | 27.4 | 10.00% | 1.00 | 3.5 | 0 | 3 | 0 |
| 8 / 2034-11-09 | 5% | 95.5% | 9.5% | 4% | 20% | 28.8 | 10.75% | 1.10 | 3.5 | 0 | 3 | 0 |
| 9 / 2035-11-09 | 4.5% | 95.0% | 9.5% | 3% | 20% | 30.1 | 12.26% | 1.20 | 3.5 | 0 | 2 | 0 |
| 10 / 2036-11-09 | 4% | 95.0% | 9.0% | 3% | 20% | 31.3 | 13.02% | 1.30 | 3.5 | 0 | 2 | 0 |

At P5, core renewal is 96%, impairment is at least $3bn, acquired ACV is below $1bn and owner margin has been below 12% for consecutive periods. O3 passes with all three subsidiary conditions.

## Valuation and terminal economics

| Item | Result |
|---|---:|
| PV of P1–P10 owner cash | 15,281.7 |
| PV of terminal value | 27,169.8 |
| Excess assets | 7,511.0 |
| Equity value | 49,962.5 |
| Per share | **$47.77** |
| Per share with net borrowing zero | **$47.67** |
| `r − 100 bp` | $56.18 |
| `r + 100 bp` | $41.63 |
| P8 ratios held in terminal | $43.08 |

Terminal revenue is $32,953.0m; operating margin 18.5%; D&A $1,647.6m; capex $2,306.7m; WC investment $(176.8)m; net investment $482.2m; net borrowing $278.0m; owner cash $4,242.7m.

Terminal reinvestment/NOPAT is 10.55%, implying 23.70% on new capital; balance-sheet ROIC is 77.22%. The return above `r` rests only on the structural switching-cost moat remaining intact in the core platform. Acquisition economics themselves are not treated as a moat.

# O4 — Platform Displacement

Central path: renewal falls below 94% in P3, cRPO contracts in P3–P7, and competitive migration is the modeled causal flag. The company remains solvent and restructures operating costs slowly.

## Income schedule

| P | End | Subscription | Services | Revenue | GM | Gross profit | OM | Operating income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 16,314.3 | 489.4 | 16,803.7 | 69.0% | 11,594.6 | 8.0% | 1,344.3 | 319.2 | 1,025.1 | 256.3 | 768.8 |
| 2 | 2028-11-09 | 16,803.7 | 504.1 | 17,307.9 | 67.5% | 11,682.8 | 5.0% | 865.4 | 290.8 | 574.6 | 143.6 | 430.9 |
| 3 | 2029-11-09 | 17,139.8 | 514.2 | 17,654.0 | 66.0% | 11,651.6 | 1.0% | 176.5 | 266.5 | (90.0) | 0 | (90.0) |
| 4 | 2030-11-09 | 17,311.2 | 502.0 | 17,813.2 | 65.0% | 11,578.6 | (2.0%) | (356.3) | 248.7 | (605.0) | 0 | (605.0) |
| 5 | 2031-11-09 | 17,311.2 | 484.7 | 17,795.9 | 65.5% | 11,656.3 | (1.0%) | (178.0) | 226.7 | (404.7) | 0 | (404.7) |
| 6 | 2032-11-09 | 17,138.1 | 479.9 | 17,618.0 | 66.0% | 11,627.9 | 0.0% | 0 | 208.5 | (208.5) | 0 | (208.5) |
| 7 | 2033-11-09 | 17,138.1 | 462.7 | 17,600.8 | 67.0% | 11,792.6 | 1.0% | 176.0 | 194.9 | (18.9) | 0 | (18.9) |
| 8 | 2034-11-09 | 16,966.7 | 458.1 | 17,424.8 | 68.0% | 11,848.9 | 2.0% | 348.5 | 184.8 | 163.7 | 40.9 | 122.8 |
| 9 | 2035-11-09 | 16,966.7 | 458.1 | 17,424.8 | 69.0% | 12,023.1 | 3.0% | 522.7 | 180.3 | 342.4 | 85.6 | 256.8 |
| 10 | 2036-11-09 | 17,136.4 | 462.7 | 17,599.1 | 70.0% | 12,319.3 | 4.5% | 792.0 | 176.7 | 615.2 | 153.8 | 461.4 |

## Owner cash and operating balance sheet

| P | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Margin | Close NWC | Long operating assets | Close IC | Close debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 768.8 | 1,596.4 | 420.1 | (274.5) | 0 | (1,450.8) | (836.3) | 1,383.4 | 8.23% | (4,613.5) | 16,347.7 | 11,734.2 | 6,763.7 |
| 2 | 430.9 | 1,557.7 | 432.7 | (100.8) | 0 | (1,225.8) | (706.6) | 950.2 | 5.49% | (4,714.4) | 15,222.7 | 10,508.4 | 6,057.1 |
| 3 | (90.0) | 1,500.6 | 441.4 | (69.2) | 0 | (1,128.5) | (650.5) | 388.0 | 2.20% | (4,783.6) | 14,163.5 | 9,379.9 | 5,406.7 |
| 4 | (605.0) | 1,425.1 | 445.3 | (31.8) | 0 | (1,011.6) | (583.1) | (176.5) | (0.99%) | (4,815.4) | 13,183.8 | 8,368.3 | 4,823.6 |
| 5 | (404.7) | 1,334.7 | 498.3 | 3.5 | 0 | (832.9) | (480.1) | (51.8) | (0.29%) | (4,812.0) | 12,347.4 | 7,535.4 | 4,343.5 |
| 6 | (208.5) | 1,233.3 | 563.8 | 35.6 | 0 | (633.9) | (365.4) | 60.0 | 0.34% | (4,776.4) | 11,677.9 | 6,901.5 | 3,978.1 |
| 7 | (18.9) | 1,144.1 | 651.2 | 3.4 | 0 | (489.4) | (282.1) | 188.4 | 1.07% | (4,773.0) | 11,185.0 | 6,412.1 | 3,696.0 |
| 8 | 122.8 | 1,045.5 | 731.8 | 35.2 | 0 | (278.4) | (160.5) | 240.7 | 1.38% | (4,737.8) | 10,871.4 | 6,133.6 | 3,535.5 |
| 9 | 256.8 | 958.4 | 836.4 | 0 | 0 | (122.0) | (70.3) | 308.5 | 1.77% | (4,737.8) | 10,749.4 | 6,011.7 | 3,465.2 |
| 10 | 461.4 | 880.0 | 967.9 | (34.8) | 0 | 53.1 | 30.6 | 438.9 | 2.49% | (4,772.6) | 10,837.4 | 6,064.8 | 3,495.8 |

P10 bridge: `461.4 + 880.0 − 967.9 − (−34.8) − 0 + 30.6 = 438.9`.

## Partition tests

Displacement-cause flag becomes one in P3 and remains one. Acquisition-attribution, core-exit and default remain zero.

| P/end | Sub growth | Renewal | Gross add | cRPO growth | AI share | Sub revenue $bn | Owner margin | Acq. ACV $bn | Impairment $bn | O4 period pass | O3 count | O1 gate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 3% | 97.0% | 6.0% | 6% | 8% | 16.3 | 8.23% | 0.40 | 0.0 | 0 | 2 | 0 |
| 2 / 2028-11-09 | 3% | 95.5% | 7.5% | 4% | 9% | 16.8 | 5.49% | 0.45 | 0.0 | 0 | 2 | 0 |
| 3 / 2029-11-09 | 2% | 93.5% | 8.5% | (2%) | 10% | 17.1 | 2.20% | 0.45 | 1.0 | 1 | 2 | 0 |
| 4 / 2030-11-09 | 1% | 92.5% | 8.5% | (4%) | 10% | 17.3 | (0.99%) | 0.40 | 2.0 | 1 | 2 | 0 |
| 5 / 2031-11-09 | 0% | 91.5% | 8.5% | (3%) | 10% | 17.3 | (0.29%) | 0.35 | 2.5 | 1 | 2 | 0 |
| 6 / 2032-11-09 | (1%) | 90.5% | 8.5% | (2%) | 10% | 17.1 | 0.34% | 0.30 | 2.5 | 1 | 2 | 0 |
| 7 / 2033-11-09 | 0% | 90.0% | 10.0% | (1%) | 11% | 17.1 | 1.07% | 0.30 | 2.5 | 1 | 2 | 0 |
| 8 / 2034-11-09 | (1%) | 90.0% | 9.0% | 0% | 11% | 17.0 | 1.38% | 0.30 | 2.5 | 1 | 2 | 0 |
| 9 / 2035-11-09 | 0% | 90.0% | 10.0% | 1% | 12% | 17.0 | 1.77% | 0.30 | 2.5 | 1 | 2 | 0 |
| 10 / 2036-11-09 | 1% | 90.0% | 11.0% | 1% | 12% | 17.1 | 2.49% | 0.30 | 2.5 | 1 | 2 | 0 |

The O4 period test passes in P3 and P4, satisfying the required two consecutive periods. O4 therefore resolves at P4 before O3 is considered.

## Valuation and terminal economics

| Item | Result |
|---|---:|
| PV of P1–P10 owner cash | 2,792.4 |
| PV of terminal value | 2,311.3 |
| Excess assets | 7,511.0 |
| Equity value | 12,614.7 |
| Per share | **$12.06** |
| Per share with net borrowing zero | **$13.44** |
| `r − 100 bp` | $12.69 |
| `r + 100 bp` | $11.58 |
| P8 ratios held in terminal | $11.26 |

The zero-borrowing value is higher because `L × negative net investment` requires debt repayment during disinvestment; setting net borrowing to zero removes that equity outflow.

Terminal revenue is $17,775.1m; operating margin 4.5%; D&A $888.8m; capex $977.6m; WC investment $(35.2)m; net investment $53.7m; net borrowing $30.9m; owner cash $443.5m.

Terminal reinvestment/NOPAT is 8.95%, implying 11.18% on new capital; balance-sheet ROIC is 9.85%. The small excess over `r` rests on residual structural switching costs among customers that remain. The displacement mechanism has already removed most pricing and expansion benefit.

# O5 — Capital Distress

This outcome is valued on restructuring, not a going-concern schedule.

| P | End | Observable condition | Common receipt | Pass |
|---:|---|---|---:|---:|
| 1 | 2027-11-09 | Commercial paper is rolled only through use of liquidity; no common distribution | 0 | 0 |
| 2 | 2028-11-09 | Operating/acquisition shock exhausts refinancing capacity; no common distribution | 0 | 0 |
| 3 | 2029-11-09 | Payment default is not cured within 30 days; restructuring waterfall begins | 0 | 1 |

The modeled common recovery is zero. Existing cash, investments and other assets remain in the debtor estate and are not added again outside the restructuring waterfall. Unfloored equity value is $0; the common-equity floor therefore reports **$0.00 per share**. The value with net borrowing set to zero is also $0.00.

## Valuation summary and limitations

The probability-weighted scenario value is **$80.77 per share**. It is a scenario value from representative paths, not a statistical expectation or market-price target.

Material limitations are:

- ServiceNow does not disclose recognized AI or acquisition-cohort revenue and profit, so the partition observables rely on forecast ACV rather than a separately modeled product segment.
- No November 9 balance sheet exists; the September 30 balance sheet is used without a speculative gap-period excess-cash adjustment.
- Strategic investments are included at their $2,050m carrying value even though the company warns they can suffer partial or total loss.
- Terminal balance-sheet returns are distorted by negative working capital and amortizing acquired assets. The `g/reinvestment` measure is the more informative incremental-return check.
- Terminal value supplies 63% of O1 equity value before excess assets, 58% of O2, 54% of O3 and 18% of O4, making the rate and terminal-margin sensitivities material.
- No future acquisition is forecast. If maintaining the modeled platform required additional acquisitions, owner cash would be overstated.
- The constant diluted share count assumes SBC dilution is economically captured through compensation expense while no buyback accretion occurs.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O1 | 29% → 29% | Not modeled → $129.92 |
| M2 | O2 | 40% → 40% | Not modeled → $83.52 |
| M3 | O3 | 17% → 17% | Not modeled → $47.77 |
| M4 | O4 | 13% → 13% | Not modeled → $12.06 |
| M5 | O5 | 1% → 1% | Not modeled → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Orchestrator | 29% | **$129.92** |
| O2 | Workflow Compounder | 40% | **$83.52** |
| O3 | Acquisition Overreach | 17% | **$47.77** |
| O4 | Platform Displacement | 13% | **$12.06** |
| O5 | Capital Distress | 1% | **$0.00** |