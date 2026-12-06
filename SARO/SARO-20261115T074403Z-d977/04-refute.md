# StandardAero Inc. (NYSE: SARO) — Refute stage

The corrected probability-weighted scenario value is **$16.20 per share**, down from **$16.77**. The reduction comes from a terminal-value formula error in O1–O3. Outcome probabilities remain unchanged.

Constants — `r = 9.56% = 5.15%` Treasury 10-year par yield, November 13, 2026, plus `4.41%` Damodaran implied ERP, November 1, 2026; valuation date November 15, 2026; diluted shares `328.498879m`; excess assets `$91.329m`; `L = $2,499.233m / $5,109.067m = 48.9176008%`; amounts are USD millions except per-share values and ratios. The rate inputs were independently verified against [Treasury’s Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Damodaran’s November 2026 ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), retrieved 2026-11-15 02:45–02:59 CST.

Facts below come from primary sources; arithmetic and valuation results are derived; outcome probabilities and unsupported sensitivities are labeled judgments.

## Findings

### R1 — The TTM owner-cash bridge omitted acquisition reinvestment

The research bridge subtracted purchased intangibles but omitted the separately disclosed `$33.142m` Unified Turbines acquisition cash outflow. It also treated `$1.895m` of TTM repayments of “long-term agreements” as debt repayment even though those obligations are outside the filing’s debt note.

Under the required bridge:

- TTM purchased intangibles: `$180.998m`.
- TTM acquisitions: `$33.142m`.
- TTM long-term-agreement repayments: `$1.895m`, classified as other reinvestment because they are not Note 8 debt.
- Corrected other identified reinvestment: `$216.035m`.
- Corrected debt borrowing: `$136.511m`.
- Owner cash before financing falls from `$112.209m` to `$77.172m`.
- Owner cash after net borrowing falls from `$246.825m` to `$213.683m`.

The acquisition and cash-flow lines are sourced from [StandardAero’s 2025 Form 10-K, Statements of Cash Flows, pp. 75–79](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm) and [Q3 2026 Form 10-Q, Statement of Cash Flows, p. 9](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), retrieved 2026-11-15 02:45–02:59 CST.

This does not mechanically change the DCFs because their forward other-reinvestment assumptions already included acquisition-like spending. It does establish a materially weaker historical conversion baseline.

### R2 — Terminal reinvestment was understated in O1–O3

The terminal formula selected only the amount needed to limit return on new capital to `r`, even when that amount was below the outcome’s stated period-10 base other-reinvestment ratio.

The corrected formula is:

`terminal other reinvestment = max(period-10 base ratio × terminal revenue, return-cap requirement, 0)`

| ID | Reported terminal other reinvestment | Period-10 base amount | Corrected amount | Per-share correction |
|---|---:|---:|---:|---:|
| O1 | 276.832 | 376.683 | 376.683 | **(0.88)** |
| O2 | 236.841 | 282.511 | 282.511 | **(0.40)** |
| O3 | 219.292 | 304.796 | 304.796 | **(0.76)** |
| O4 | 115.402 | 56.726 | 115.402 | — |

O4 is unchanged because its return-cap requirement already exceeds the base amount. The weighted correction is **$(0.57) per share**.

### R3 — The “period-5 ratios held” sensitivity did not hold all ratios

The published sensitivity retained the large period 6–10 capital topups even though those were not period-5 ratios. A literal sensitivity holds the period-5 margin, D&A, capex, NWC and base other-reinvestment ratios while retaining terminal return discipline.

| ID | Published sensitivity | Corrected sensitivity | Difference |
|---|---:|---:|---:|
| O1 | 22.62 | 29.90 | +7.28 |
| O2 | 19.39 | 24.32 | +4.93 |
| O3 | 18.38 | 21.20 | +2.82 |
| O4 | 8.35 | 8.35 | — |
| O5 | 0.00 | 0.00 | — |
| **Weighted** | **18.70** | **23.30** | **+4.60** |

This corrects a sensitivity only; it does not alter the representative outcome values.

### R4 — O5 failed to tax positive period-1 income

“Zero tax benefit in loss years” was incorrectly implemented as zero tax in every O5 period. O5 period 1 has `$85.759719m` of positive pretax income and should bear the common 24% rate:

- Tax: `$20.582333m`.
- Net income: `$65.177386m`.
- Owner cash: `$(30.622614)m`, rather than approximately `$(10.0)m`.
- PV of pre-event owner cash: `$(185.585)m`.
- Unfloored equity: `$(94.256)m`, versus `$(75.470)m`.

The 24% rate remains supported by the filing’s 23.4% nine-month effective rate and the TTM calculation. [Q3 2026 Form 10-Q, Note 10 and MD&A Income Taxes](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), pp. 17 and 37–38, retrieved 2026-11-15 02:45–02:59 CST.

The common-equity floor still binds, so O5 remains `$0.00`.

### R5 — O1 and O2 were incorrectly described as repaying debt

The weigh-stage descriptions said O1 was largely self-funded with annual debt repayment and O2 included gradual debt repayment. The fixed-`L` schedules do the opposite:

| ID | Opening debt | Period-10 debt | Result |
|---|---:|---:|---|
| O1 | 2,499.233 | 4,536.3 | Debt rises |
| O2 | 2,499.233 | 3,737.3 | Debt rises |
| O3 | 2,499.233 | 3,828.1 | Debt rises |
| O4 | 2,499.233 | 2,189.9 | Debt falls |

The model is correct under the required financing convention; the earlier outcome wording was wrong. O1 is now described as a high-growth, high-margin path financed at the fixed debt share, while O2 is the diversified operating path with less capital expansion than O1. Values and probabilities do not change.

### R6 — The regulatory moat was assigned too narrowly, and durability was overstated

The research assigned all FAA ODA/DER, Transport Canada DAO, repair-station and STC standing to CRS. The 10-K says the approvals simplify component-repair approvals, but also says ODA authority covers broad engine and aircraft modification projects across facilities. It therefore belongs to the whole company, not solely CRS.

The filing also discloses platform licenses lasting generally 3–30 years and customer agreements lasting 1–30 years without the expiration dates or affected revenue. Their forecast durability cannot be established as a known time-box. They are reclassified as outcome-dependent: retention supports O1–O3; expiry, renegotiation, authorization erosion or loss contributes to O4/O5. [StandardAero 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm), Item 1, “Research and Development, Patents, Trademarks and Licenses” and “Governmental Regulation,” retrieved 2026-11-15 02:45–02:59 CST.

No value changes because corrected terminal new-capital and balance-sheet returns are all at or below `r`.

### R7 — Period 6–10 capital topups remain unsupported

O1 and O2 include very large “other reinvestment” topups selected to force period-10 invested capital toward `NOPAT / r`. These reach roughly `$700m–$800m` annually in O1 and `$450m–$486m` in O2. The filing identifies licenses, repair development and acquisitions, but does not support this precise cadence.

Removing only those topups while retaining the corrected terminal reinvestment discipline produces the following non-applied sensitivity:

- O1: `+$2.92` per share.
- O2: `+$1.50`.
- O3–O5: no change.
- Weighted: `+$1.42`.

I do not apply it. Without the topups, O1 and O2 terminal balance-sheet ROIC becomes 12.61% and 11.26%, respectively, above `r`, and the evidence does not establish a durable moat or alternative margin fade sufficient to support those returns. The correct reinvestment or margin alternative remains unresolved.

### R8 — Valuation-date excess cash remains imperfectly rolled forward

The September 30 cash balance underlies excess assets, while the October 30 share count reflects later repurchases. The Q3 presentation says year-to-date repurchases included approximately `$10m` in Q4. If that expenditure were the only post-balance-sheet cash movement, excess assets and O1–O4 values would each be lower by `$0.0304` per share. Actual October 1–November 15 operating cash, debt draws and settlement timing are not disclosed, so no adjustment is applied. [StandardAero Q3 2026 presentation](https://d1io3yog0oux5.cloudfront.net/_4d14c67ee4d2d8db345c13197bc35e8e/standardaero/db/952/9639/presentation/SARO_Q3_2026_Earnings_Presentation.pdf), p. 4, retrieved 2026-11-15 02:45–02:59 CST.

### R9 — The proposed ASR had not been executed by the valuation date

The November 5 filing says StandardAero “intends to enter” a `$350m` ASR funded with cash and revolver borrowings. It does not report an executed contract or initial share delivery. The company’s filing list showed no later filing through the retrieval time. Therefore no ASR shares, cash use or debt are inserted into the valuation-date balance sheet. [Q3 2026 Form 10-Q, Subsequent Events and Liquidity](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm); [StandardAero SEC filings](https://ir.standardaero.com/sec-filings), retrieved 2026-11-15 02:45–02:59 CST.

## Corrections

### Corrected TTM baseline

`TTM = FY2025 + 9M2026 − 9M2025`.

| Line | FY2025 | 9M2026 | 9M2025 | Corrected TTM |
|---|---:|---:|---:|---:|
| Revenue | 6,062.513 | 4,783.999 | 4,462.493 | **6,384.019** |
| Net income attributable to common | 277.417 | 270.007 | 198.776 | **348.648** |
| D&A | 193.664 | 147.193 | 145.329 | **195.528** |
| PP&E capex | 82.408 | 67.343 | 66.733 | **83.018** |
| Working-capital investment | 174.033 | 336.675 | 342.757 | **167.951** |
| Purchased intangibles | 30.403 | 180.595 | 30.000 | **180.998** |
| Acquisitions, cash use; inflows negative | (1.285) | 33.142 | (1.285) | **33.142** |
| Long-term-agreement repayments | 2.058 | 1.340 | 1.503 | **1.895** |
| **Other identified reinvestment** | **31.176** | **215.077** | **30.218** | **216.035** |
| Net debt borrowing | (23.449) | 252.387 | 92.427 | **136.511** |

Corrected bridge:

`348.648 + 195.528 − 83.018 − 167.951 − 216.035 = 77.172`

`77.172 + 136.511 = 213.683`

### Corrected valuation

| ID | Modeled value | Corrected value | Change | No net borrowing | `r − 100bp` | `r + 100bp` |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 20.52 | **19.63** | (0.88) | 15.47 | 22.61 | 17.39 |
| O2 | 17.68 | **17.27** | (0.40) | 14.42 | 19.85 | 15.32 |
| O3 | 16.10 | **15.35** | (0.76) | 11.94 | 17.70 | 13.57 |
| O4 | 6.33 | **6.33** | — | 6.37 | 6.91 | 5.87 |
| O5 | 0.00 | **0.00** | — | 0.00 | 0.00 | 0.00 |
| **Probability-weighted** | **16.77** | **16.20** | **(0.57)** | **13.18** | **18.61** | **14.38** |

The explicit O1–O4 period 1–10 schedules are unchanged; only their terminal cash flows and valuations change. The scenario total remains a probability-weighted scenario value, not a statistical expectation.

### Corrected terminal economics

| ID | Revenue | EBITDA margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | NOPAT | Owner cash | Ending invested capital | Reinvestment rate | RONIC | Balance-sheet ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 12,556.1 | 12.02% | 313.9 | 213.5 | 61.2 | **376.7** | 337.5 | 165.1 | 908.7 | 529.5 | 9,610.9 | 37.14% | 6.73% | 9.45% |
| O2 | 11,300.4 | 11.32% | 293.8 | 192.1 | 60.6 | **282.5** | 241.4 | 118.1 | 748.6 | 454.9 | 7,881.4 | 32.25% | 7.75% | 9.50% |
| O3 | 12,191.8 | 10.54% | 329.2 | 219.5 | 80.3 | **304.8** | 275.4 | 134.7 | 726.0 | 410.8 | 8,101.0 | 37.93% | 6.59% | 8.96% |
| O4 | 7,090.8 | 7.17% | 212.7 | 106.4 | 26.2 | **115.4** | 35.2 | 17.2 | 224.6 | 106.7 | 4,511.9 | 15.69% | 9.56% | 4.98% |

No corrected terminal return exceeds `r = 9.56%`; terminal value therefore does not depend on a disputed moat classification.

### Period-1 audit

Common comparison points are FY2026 guidance of `$6,585m` revenue, 13.86% adjusted EBITDA margin, `$105m` capex and 21.5% adjusted tax, and Q3 annualized run rates of `$6,229.8m`, 14.44%, `$122.8m`, `$214.8m` D&A and 23.03% GAAP tax. [StandardAero Q3 earnings release, “Full Year 2026 Guidance”](https://ir.standardaero.com/news-events/press-releases/detail/171/standardaero-announces-third-quarter-2026-results), retrieved 2026-11-15 02:45–02:59 CST.

| ID | Revenue | Adjusted-equivalent EBITDA margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 7,269.9 | 14.81% | 123.6 | 225.4 | 24% |
| O2 | 7,065.2 | 14.25% | 113.0 | 219.0 | 24% |
| O3 | 7,180.3 | 13.64% | 129.2 | 222.6 | 24% |
| O4 | 6,527.1 | 11.24% | 84.9 | 208.9 | 24% |
| O5 | 6,168.0 | 7.00% | 49.3 | 203.5 | 24% on positive P1 pretax income; no benefit in loss years |

O1–O3 revenue covers almost eleven months of FY2027 and therefore is not directly comparable with FY2026 guidance. Their departures remain outcome assumptions rather than reproduced errors. O4/O5 margin and capex departures are their defining operating-impairment mechanisms.

### Outcome and probability review

The outcomes remain distinct:

- O1 is high platform growth and margin capture, albeit financed at fixed `L`.
- O2 is diversified execution with more moderate growth and capital expansion.
- O3 is strong accounting growth paired with early working-capital, licensing and acquisition cash absorption.
- O4 is operating impairment without default.
- O5 is financing failure, restructuring or liquidation.

O4 and O5 do not overlap because default is expressly excluded from O4. Macroeconomic, regulatory and cyber shocks remain conditions within the operating outcomes. The rationales continue to cite supporting and contrary evidence, so there is no evidence-based reason to change the subjective probabilities. They sum to exactly `1.00`.

### Corrected moat classification

| Item | Segment | Bucket | Benefit | Barrier | End condition | Corrected durability |
|---|---|---|---|---|---|---|
| Existing OEM platform licenses | Engine Services | Cornered resource | Authorized access to retained MRO demand | Granted exclusive or semi-exclusive license rights | Expiry, termination, OEM internalization or platform retirement | **Outcome-dependent**: retained in O1–O3; erosion or loss contributes to O4/O5 |
| ODA/DER, DAO, repair-station approvals and STCs | Whole company | Regulatory and reimbursement standing | Legal and potentially faster route to certified repairs and modifications | Existing delegated authority, approvals, facilities and personnel | Revocation, compliance failure, rule change or displacement | **Structural**, subject to continuous compliance |
| Minimum-share provisions in some LTAs | Whole company | Switching costs and lock-in | Contractually retained share of covered work | Existing minimum-share covenants | Expiry, termination, breach or renegotiation | **Outcome-dependent** because dates and covered revenue are undisclosed |
| Issued RCM application patents | Engine Services | Protected IP | Prospective maintenance-planning differentiation | Issued patents | Expiry, invalidation, design-around or technology change | **Outcome-dependent** economic benefit; exact expiry and contribution remain undisclosed |

## Remaining limitations

- Future license, repair-development and acquisition cash requirements are not disclosed sufficiently to resolve the O1/O2 capital topups.
- Valuation-date cash, debt and NWC cannot be rolled precisely from September 30 through November 15.
- The ASR had not been executed, so neither its share delivery nor financing can be established.
- Contract, license and patent expirations are undisclosed.
- O5’s zero common recovery remains a judgment; no filing supplies a liquidation waterfall. Its equity floor nevertheless binds after the tax correction.
- The filing still reports material weaknesses in controls over period-end reporting, complex estimates and IT controls, though it says prior risk-assessment and communication weaknesses were remediated. [Q3 2026 Form 10-Q, Item 4, Controls and Procedures](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), pp. 43–47, retrieved 2026-11-15 02:45–02:59 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | TTM bridge omitted `$33.142m` acquisition reinvestment and misclassified `$1.895m` of non-debt agreement repayments. Correct owner cash is `$77.172m` before and `$213.683m` after financing. | Confirmed | Yes | O1–O5 `$0.00`; weighted `$0.00` because schedules did not use the erroneous owner-cash total directly |
| R2 | Calculation error | Terminal formula discarded stated base other-reinvestment ratios when below the return-cap plug. Corrected terminal other reinvestment is `$376.683m`, `$282.511m` and `$304.796m` for O1–O3. | Confirmed | Yes | O1 `−$0.88`; O2 `−$0.40`; O3 `−$0.76`; O4/O5 `$0.00`; weighted `−$0.57` |
| R3 | Calculation error | Published period-5 sensitivity retained later capital topups and therefore did not hold period-5 ratios. | Confirmed | Yes | Primary values O1–O5 and weighted `$0.00`; sensitivity effects O1 `+$7.28`, O2 `+$4.93`, O3 `+$2.82`, O4/O5 `$0.00`, weighted `+$4.60` |
| R4 | Calculation error | O5 applied zero tax to `$85.760m` of positive P1 pretax income. Correct tax is `$20.582m`. | Confirmed | Yes | O5 `$0.00` because floor binds; unfloored effect `−$0.06`; other outcomes and weighted `$0.00` |
| R5 | Assumption | O1/O2 outcome descriptions said debt repayment, but fixed-`L` schedules increase debt to `$4,536.3m` and `$3,737.3m`. Model convention is controlling; descriptions corrected. | Confirmed | Yes | O1–O5 and weighted `$0.00` |
| R6 | Assumption | Regulatory approvals span both segments, not solely CRS; exact license/LTA expirations are undisclosed. Segment and durability classifications corrected. | Partly confirmed | Yes | O1–O5 and weighted `$0.00`; no terminal return exceeds `r` |
| R7 | Assumption | O1/O2 P6–P10 other-reinvestment topups are mechanical and not tied to disclosed projects or contracts. | Unresolved | No | Removing only the topups: O1 `+$2.92`, O2 `+$1.50`, O3–O5 `$0.00`, weighted `+$1.42`, all estimates |
| R8 | Assumption | September balance-sheet cash was not rolled through approximately `$10m` of disclosed Q4 repurchases and other interim cash flows. | Unresolved | No | O1–O4 as much as `−$0.03` each and weighted approximately `−$0.03`, bound; O5 `$0.00` due floor |
| R9 | Outside discrepancy | “Announced ASR” language could imply execution, but the filing states only an intention and no later execution filing existed by the valuation date. | Rejected | No | O1–O5 and weighted `$0.00`; executed terms unavailable |

## Workings

| Outcome | Modeled value | Independent reproduced value before corrections | Corrected recomputed value |
|---|---:|---:|---:|
| O1 | 20.515655 | 20.515655 | **19.633053** |
| O2 | 17.675458 | 17.675458 | **17.271776** |
| O3 | 16.102383 | 16.102383 | **15.346592** |
| O4 | 6.334682 | 6.334682 | **6.334682** |
| O5 | 0.000000 | 0.000000 | **0.000000** |

Before applying findings, the independent rebuild matched the published O1–O4 values within `4.1 × 10^-15` per share. Maximum owner-cash row difference was `3 × 10^-25`, every operating balance-sheet residual was zero, `r` recomputed to `0.0956`, and probabilities recomputed to `1.00`.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1–O5 | 28% / 40% / 21% / 9% / 2% → unchanged | Outcome values unchanged; baseline owner cash corrected |
| R2 | O1 | 28% → 28% | $20.52 → **$19.63** |
| R2 | O2 | 40% → 40% | $17.68 → **$17.27** |
| R2 | O3 | 21% → 21% | $16.10 → **$15.35** |
| R3 | O1–O5 | Unchanged | Primary values unchanged; period-5 sensitivity corrected |
| R4 | O5 | 2% → 2% | $0.00 → **$0.00**; unfloored equity `$(75.5)m → $(94.3)m` |
| R5 | O1–O2 | 28% / 40% → unchanged | Values unchanged; financing descriptions corrected |
| R6 | O1–O5 | 28% / 40% / 21% / 9% / 2% → unchanged | Values unchanged; moat segment and durability corrected |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 28% | **$19.63** |
| O2 | Diversified conversion | 40% | **$17.27** |
| O3 | Reinvestment treadmill | 21% | **$15.35** |
| O4 | OEM squeeze | 9% | **$6.33** |
| O5 | Debt restructuring | 2% | **$0.00** |
| **Total** | **Probability-weighted scenario value** | **100%** | **$16.20** |