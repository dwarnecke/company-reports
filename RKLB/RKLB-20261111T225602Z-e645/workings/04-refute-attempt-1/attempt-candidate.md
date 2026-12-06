# Rocket Lab Corporation — Refute stage

The independent recomputation reproduces the original model’s $6.9065 weighted value before corrections. Five applied valuation findings reduce it to **$6.7421 per share**, a **$0.1644 or 2.4% decrease**. Probabilities remain unchanged.

The largest downward error was treating a disclosed **“over $3.0 billion”** acquisition cash requirement as exactly $3.0 billion. The principal upward correction removes working-capital investment caused solely by annualizing Iridium after a mid-period acquisition.

Figures are USD millions except shares and per-share values. `S` denotes a sourced fact, `D` a derived amount, and `J` a judgment.

## Findings

### R1 — Acquisition cash was understated

The model used $3.000 billion as the Iridium closing requirement even though Rocket Lab called it “over $3.0 billion.” Iridium had 106.158479 million shares outstanding on October 13, implying $2,866.279 million of cash consideration at $27 per share. Iridium reported $2,109.5 million of principal debt excluding financing costs; Rocket Lab expects the approximately $1,775 million core term loan to remain, while the transaction prospectus says the additional Aireon acquisition debt is expected to be repaid. The identified minimum is therefore:

`106.158479 × $27 + ($2,109.5 − $1,775.0) = $3,200.779 million`

This excludes cash-settled awards, remaining fees, the $50 million revolver and any subsequent share issuance, so it remains a lower bound on cash required. Corrected valuation-date close excess assets are at most:

`$1,172.226 − ($3,200.779 − $3,000.000) = $971.447 million`

Sources: [Rocket Lab Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm), Iridium transaction and liquidity discussion, pp. 9 and 44; [Iridium Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm), cover and Note 5, pp. 10–12; [transaction prospectus](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001639/g085904_424b3.htm), pro forma Note 1 and estimated consideration, pp. 42 and 46. Retrieved November 11, 2026, approximately 17:55–18:03 CST.

### R2 — Conditional dilution omitted acquired employee awards

The model’s central 33.906007 million transaction shares covered common-stock consideration but not Iridium awards that become Rocket Lab RSUs. Iridium reported 4.282 million outstanding RSUs at September 30. Applying the same neutral midpoint used for common consideration gives:

- Common consideration: `106.158479 × 0.32 = 33.970713 million shares`.
- Assumed awards: `4.282 × 0.64 = 2.740480 million shares`.
- Central conditional issuance: `36.711193 million`.
- Current-holder ownership: `691.848784 / (691.848784 + 36.711193) = 94.961130%`, versus 95.328173% modeled.

The 0.64 award ratio is a judgment: at the common exchange-ratio midpoint of 0.32, the award ratio adds another 0.32 for cash consideration divided by the corresponding stock price. Converted options remain omitted because their exercise prices are unavailable, leaving a small residual upward bias.

Sources: [Iridium Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm), Note 7 RSU table, pp. 17–18; [transaction prospectus](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001639/g085904_424b3.htm), “Equity Award Exchange Ratio,” treatment of awards and merger-agreement §4.05. Retrieved November 11, 2026, approximately 17:55–18:03 CST.

### R3 — Period-one interest did not match the modeled closing date

The model recognizes only 134/365 of Iridium’s operations after its assumed June 30, 2027 close, but charged 3.5% on the entire $1,792.379 million combined opening debt. That produced $62.733 million of period-one interest.

Consistent timing is:

`$17.379 × 6.0% + $1,775 × 6.75% × 134/365 = $45.029 million`

The $17.705 million reduction increases each solvent close outcome by approximately $0.0222 per share. O6 remains at zero after the equity floor.

### R4 — Acquisition annualization was counted as working-capital investment

The model added Iridium’s entire operating working-capital balance to opening invested capital, then calculated working-capital investment from consolidated reported revenue using an unsupported $1.4 billion prior-period revenue input. This counted the jump from partial-period to full-period Iridium reporting as new operating investment even though the acquired working capital was already included in opening invested capital.

The corrected calculation separates Rocket Lab and Iridium:

- Period 1: Rocket Lab growth from its $881.900 million TTM base, plus 134/365 of Iridium growth from its $902.967 million TTM base.
- Period 2 onward: changes in full-year Rocket Lab revenue plus changes in full-year Iridium network revenue.

The principal corrections are:

| Outcome | P1 WC modeled | P1 corrected | P2 modeled | P2 corrected |
|---|---:|---:|---:|---:|
| O1 | 34.063 | 71.383 | 187.738 | 72.054 |
| O2 | 30.656 | 64.244 | 148.442 | 39.185 |
| O3 | 25.547 | 53.537 | 87.922 | 10.800 |
| O6 | 34.063 | 71.383 | 106.258 | 9.855 |

Period-one investment rises, but the much larger artificial period-two acquisition annualization disappears. The weighted effect is **+$0.0534 per share**.

### R5 — The Gordon terminal formula did not follow the debt roll-forward

The model’s owner cash includes net borrowing, while debt rolls as:

`Debt(t) = Debt(t−1) + L × net investment(t)`

Consequently, interest is based on a debt stock that does not immediately grow at 3%, even when revenue and investment do. Applying `terminal owner cash / (r − g)` therefore conflicts with the schedule unless debt/revenue is already exactly at its steady-state ratio.

I replaced the Gordon shortcut with a 500-period explicit tail using the same 3% revenue growth, margins, reinvestment ratios, borrowing shares, tax rates and interest rates. The undiscounted period-10 terminal differences are:

| Outcome | Gordon value at P10 | Exact debt-roll tail | Difference |
|---|---:|---:|---:|
| O1 | 18,003.788 | 17,648.433 | (355.355) |
| O2 | 8,184.189 | 8,248.749 | 64.560 |
| O3 | 1,860.869 | 2,126.258 | 265.388 |
| O4 | 6,441.563 | 6,435.245 | (6.317) |
| O5 | 735.504 | 738.096 | 2.592 |

The weighted effect is only **−$0.0097**, but the outcome effects are material, particularly O1 and O3.

### R6 — The default outcome was stated too narrowly

O6 required both Neutron failure and financial distress. The filings identify other independent distress mechanisms: acquisition integration, weak service or contract cash generation, higher interest expense, and constellation replacement capital. O6 is therefore clarified to take precedence whenever the close results in default or restructuring; Neutron failure is one trigger, not a necessary condition. O1–O3 implicitly require continued solvency.

The existing 6% probability and zero common recovery remain unchanged because the original probability rationale already cited these broader financing mechanisms. It is resolved by a covenant breach, distressed exchange, missed refinancing, insolvency filing or comparable restructuring.

Source: [transaction prospectus](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001639/g085904_424b3.htm), “Risk Factors—substantial additional indebtedness,” pp. 27–28. Retrieved November 11, 2026, approximately 17:55 CST.

### Unapplied findings

The $31.623 million October 1–November 11 cash-use estimate cannot be verified without an intervening balance sheet. Removing it would add about $0.0436 to each solvent close outcome, $0.0457 to O4/O5 and $0.0414 weighted. That possible effect is not included.

Period-one Rocket Lab revenue of $1,197.5 million is 6.9% above annualized Q4 guidance and 11.8% above the Q3 run rate. Backlog supports the direction, but no signed-contract schedule or 2027 guidance establishes the exact amount. There is no better primary-evidence point estimate, so it remains unchanged.

## Corrections and checks

### TTM baseline

The filed TTM bridge was independently reproduced without change:

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 601.799 S | 702.248 S | 422.147 S | **881.900 D** |
| Net income attributable to common | (198.209) S | (173.957) S | (145.287) S | **(226.879) D** |
| D&A | 43.935 S | 57.651 S | 29.191 S | **72.395 D** |
| Capex | 156.285 S | 84.185 S | 106.631 S | **133.839 D** |
| Working-capital investment | 63.327 D | 60.638 D | 15.947 D | **108.018 D** |
| SBC | 71.099 S | 66.001 S | 52.894 S | **84.206 D** |

Sources: [Rocket Lab 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm), audited statements pp. F-5–F-8; [Rocket Lab Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm), statements of operations and cash flows, pp. 5–8. Retrieved November 11, 2026, approximately 17:10–17:55 CST.

SBC remains expensed in net income and was not added back.

### Rate, shares and financing

The rate is unchanged:

`r = 0.049800 + 0.044100 = 0.093900`

- Treasury 10-year nominal par yield: 4.98% on November 10, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10 row, 10-year column.
- Implied ERP: 4.41% on November 1, 2026, trailing 12-month adjusted payout. [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), Equity Risk Premiums update.

Both were retrieved November 11, 2026, approximately 17:55 CST. The probability sum independently equals exactly 1.000000000.

Other unchanged inputs:

- Valuation date: November 11, 2026.
- Present diluted RKLB shares: 691.848784 million.
- Standalone `L`: 1.080995%.
- Solvent-close `L`: 21.913580%.
- No-close excess assets: $4,172.226 million.
- Corrected close excess assets: no more than $971.447 million based on the identified minimum cash requirement.
- O6 new borrowing: zero.

An EDGAR and company-news check through approximately 18:03 CST found no filing or release published after the valuation date that changed an outcome.

### Period-one tests

Rocket Lab’s Q4 midpoint annualizes to $1,120 million; Q3 revenue annualizes to $1,071.336 million. Q3 policy EBITDA, retaining SBC and transaction costs, was approximately negative 21.5%. Q3 annualized capex was about $124.4 million, D&A $86.872 million and tax provision $14.012 million. Q4 guidance was $270–$290 million revenue, 34%–36% GAAP gross margin, a $14–$20 million adjusted EBITDA loss and $17–$19 million SBC. [Rocket Lab, Q3 2026 results and Q4 guidance](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-announces-third-quarter-2026-financial-results-posts), guidance and financial tables.

| Outcome | Rocket revenue | Acquired revenue | Total revenue | EBITDA margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,197.500 | 372.814 | 1,570.314 | (2.0%) | 219.844 | 188.438 | — |
| O2 | 1,197.500 | 372.814 | 1,570.314 | (2.0%) | 219.844 | 188.438 | — |
| O3 | 1,197.500 | 372.814 | 1,570.314 | (3.0%) | 204.141 | 188.438 | — |
| O4 | 1,197.500 | — | 1,197.500 | (10.0%) | 167.650 | 89.813 | — |
| O5 | 1,152.500 | — | 1,152.500 | (12.0%) | 138.300 | 86.438 | — |
| O6 | 1,197.500 | 372.814 | 1,570.314 | (5.0%) | 235.547 | 188.438 | — |

The greater-than-10% difference between $1,197.5 million and the Q3 run rate is supported directionally by $3.573 billion of backlog, about 33% expected within twelve months, but remains an unresolved forecast judgment. O5 is 2.9% above the annualized guidance midpoint and 7.6% above the Q3 run rate.

### Corrected period-one owner-cash bridges

The bridge remains:

`NI + D&A − capex − working-capital investment − other reinvestment + net borrowing`

| Outcome | NI | +D&A | −Capex | −WC | −Other | +Borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | (264.873) | 188.438 | (219.844) | (71.383) | (23.555) | 27.686 | **(363.530)** |
| O2 | (264.873) | 188.438 | (219.844) | (64.244) | (18.844) | 25.090 | **(354.277)** |
| O3 | (280.576) | 188.438 | (204.141) | (53.537) | (31.406) | 22.055 | **(359.167)** |
| O4 | (210.605) | 89.813 | (167.650) | (78.900) | (17.963) | 1.888 | **(383.417)** |
| O5 | (225.780) | 86.438 | (138.300) | (27.060) | (23.050) | 1.102 | **(326.650)** |
| O6 | (311.982) | 188.438 | (235.547) | (71.383) | (31.406) | — | **(461.880)** |

Every operating-balance-sheet roll satisfied `change in invested capital = net investment`; the maximum reproduced residual was zero at the script’s decimal precision.

### Corrected valuation bridges

| Outcome | Explicit PV | Terminal PV | Excess assets | Current-holder ownership | Unfloored value/share | Reported value/share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 1,113.934 | 7,193.329 | 971.447 | 94.9611% | 12.7357 | **12.7357** |
| O2 | (181.359) | 3,362.110 | 971.447 | 94.9611% | 5.6992 | **5.6992** |
| O3 | (575.515) | 866.642 | 971.447 | 94.9611% | 1.7330 | **1.7330** |
| O4 | (589.489) | 2,622.943 | 4,172.226 | 100% | 8.9697 | **8.9697** |
| O5 | (456.042) | 300.841 | 4,172.226 | 100% | 5.8062 | **5.8062** |
| O6 | (1,851.659) | — | 971.447 | 94.9611% | (1.2082) | **0.0000** |

The close-outcome figures remain upper bounds with respect to closing cash because fees and several potential cash uses remain unquantified.

### Fade, terminal return and moat check

The original period-six-ratio hold sensitivities were independently reproduced:

| Outcome | Modeled central value | Period-six ratios held |
|---|---:|---:|
| O1 | 13.1587 | 11.8291 |
| O2 | 5.8617 | 3.8151 |
| O3 | 1.7950 | 1.6131 |
| O4 | 8.9734 | 5.5974 |
| O5 | 5.8047 | 5.4383 |

No terminal excess return depends on a questionable moat:

| Outcome | `g / reinvestment rate` | Incremental NOPAT / invested capital | Hurdle |
|---|---:|---:|---:|
| O1 | 9.20% | 8.93% | 9.39% |
| O2 | 9.28% | 9.01% | 9.39% |
| O3 | 8.10% | 7.86% | 9.39% |
| O4 | 9.28% | 9.01% | 9.39% |
| O5 | 9.02% | 8.76% | 9.39% |

Electron’s flight heritage remains a present reputation barrier with explicit failure, imitation and substitution erosion channels. The launch-site advantage is time-boxed to lease and regulatory renewal, including the currently disclosed 2036 horizon. Because every terminal return is below `r`, no moat reclassification changes value.

The reproducible calculations are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261111T225602Z-e645/workings/04-refute-recompute.ps1).

## Ledger

Effects are allocated sequentially in the order R1–R5 so they add to the corrected weighted value. Unapplied effects are not included.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | The model converted “over $3.0bn” of closing cash into exactly $3.0bn. Latest common shares and identified Aireon debt establish at least $3,200.779m before remaining fees. Use $971.447m as the maximum close excess asset balance. | Confirmed | Yes | O1/O2/O3 **≤−$0.2766** each; O6 $0 because floor binds; weighted **≤−$0.2047**. Bound. |
| R2 | Assumption | Conditional dilution omitted 4.282m Iridium RSUs that convert to Rocket Lab awards and used an older common-share count. Use 36.711193m central conditional shares and 94.961130% current-holder ownership. | Confirmed | Yes | O1 −$0.0496; O2 −$0.0215; O3 −$0.0058; O6 $0 floor; weighted **−$0.0199**. Estimate. |
| R3 | Calculation error | Period-one interest of $62.733m charged combined debt longer than the modeled 134-day ownership period. Correct interest is $45.029m. | Confirmed | Yes | O1/O2/O3 +$0.0222 each; O6 $0 floor; weighted **+$0.0164**. Estimate within the modeled close date. |
| R4 | Calculation error | Consolidated revenue annualization was treated as working-capital investment after acquired NWC was already included in opening invested capital. Recompute Rocket Lab and Iridium changes separately. | Confirmed | Yes | O1 +$0.0798; O2 +$0.0773; O3 +$0.0497; O6 $0 floor; weighted **+$0.0534**. Estimate. |
| R5 | Calculation error | Gordon growth assumed equity owner cash grows at 3% immediately although debt and interest follow a stock roll-forward. Explicitly sum the debt-consistent tail. | Confirmed | Yes | O1 −$0.1988; O2 +$0.0361; O3 +$0.1485; O4 −$0.0037; O5 +$0.0015; weighted **−$0.0097**. Estimate. |
| R6 | Assumption | O6 wording made Neutron failure necessary even though filings support acquisition-, service-, interest- and constellation-driven distress. Give restructuring precedence regardless of the initiating operating failure. | Partly confirmed | Yes | O1–O6 and weighted value $0 effect; definition only. |
| R7 | Assumption | The $31.623m valuation-date cash adjustment uses guidance and run-rate estimates because no November 11 balance sheet exists. No primary evidence establishes the actual amount. | Unresolved | No | If removed: O1/O2/O3 +$0.0436; O4/O5 +$0.0457; O6 $0 floor; weighted +$0.0414. Estimate; not included. |
| R8 | Assumption | Period-one Rocket Lab revenue of $1,197.5m exceeds the Q3 run rate by 11.8%. Backlog supports growth but does not establish exact contract timing. | Unresolved | No | Cannot compute without a primary-evidence alternative revenue schedule; not included. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated network | $13.16 | **$12.74** |
| O2 Balanced platform | $5.86 | **$5.70** |
| O3 Network-led reset | $1.80 | **$1.73** |
| O4 Independent launcher | $8.97 | **$8.97** |
| O5 Core retrenchment | $5.80 | **$5.81** |
| O6 Leveraged distress | $0.00 | **$0.00** |
| **Probability-weighted** | **$6.91** | **$6.74** |

The independent uncorrected values were $13.158705, $5.861686, $1.795050, $8.973428, $5.804692 and $0, reproducing the original model to less than $0.0001 per share.

## Change log

Values are sequential so each row starts from the result after the preceding finding.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 23% → 23% | $13.1587 → $12.8821 |
| R1 | O2 | 35% → 35% | $5.8617 → $5.5850 |
| R1 | O3 | 16% → 16% | $1.7950 → $1.5184 |
| R1 | Weighted | 100% → 100% | $6.9065 → $6.7018 |
| R2 | O1 | 23% → 23% | $12.8821 → $12.8325 |
| R2 | O2 | 35% → 35% | $5.5850 → $5.5635 |
| R2 | O3 | 16% → 16% | $1.5184 → $1.5126 |
| R2 | Weighted | 100% → 100% | $6.7018 → $6.6819 |
| R3 | O1 | 23% → 23% | $12.8325 → $12.8547 |
| R3 | O2 | 35% → 35% | $5.5635 → $5.5857 |
| R3 | O3 | 16% → 16% | $1.5126 → $1.5348 |
| R3 | Weighted | 100% → 100% | $6.6819 → $6.6983 |
| R4 | O1 | 23% → 23% | $12.8547 → $12.9345 |
| R4 | O2 | 35% → 35% | $5.5857 → $5.6631 |
| R4 | O3 | 16% → 16% | $1.5348 → $1.5845 |
| R4 | Weighted | 100% → 100% | $6.6983 → $6.7517 |
| R5 | O1 | 23% → 23% | $12.9345 → $12.7357 |
| R5 | O2 | 35% → 35% | $5.6631 → $5.6992 |
| R5 | O3 | 16% → 16% | $1.5845 → $1.7330 |
| R5 | O4 | 12% → 12% | $8.9734 → $8.9697 |
| R5 | O5 | 8% → 8% | $5.8047 → $5.8062 |
| R5 | Weighted | 100% → 100% | $6.7517 → $6.7421 |
| R6 | O6 | 6% → 6% | $0.0000 → $0.0000 |
| R6 | Weighted | 100% → 100% | $6.7421 → $6.7421 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated network | 23% | **$12.7357** |
| O2 | Balanced platform | 35% | **$5.6992** |
| O3 | Network-led reset | 16% | **$1.7330** |
| O4 | Independent launcher | 12% | **$8.9697** |
| O5 | Core retrenchment | 8% | **$5.8062** |
| O6 | Leveraged distress | 6% | **$0.0000** |
| **Total / weighted** |  | **100%** | **$6.7421** |