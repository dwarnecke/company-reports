# StandardAero Inc. (NYSE: SARO) — Compare stage

No outside disagreement warrants changing the model. The corrected probability-weighted scenario value remains **$16.20 per share**, and the outcome probabilities remain **28% / 40% / 21% / 9% / 2%**.

The apparent earnings disagreement with consensus is principally an accounting-basis mismatch. Consensus uses normalized/non-GAAP EPS, while the model retains intangible amortization and SBC expense. After estimating those adjustments, the period-1 consensus-versus-O2 net-income gap falls from `$132.992m` to a `$0.435m` margin residual. Period 2 retains a `$27.378m` residual margin difference, but an outside forecast is not primary evidence and does not establish the associated owner-cash or reinvestment path.

All figures labeled “derived” were calculated in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/SARO/SARO-20261115T074403Z-d977/workings/05-compare-consensus.ps1) using decimal arithmetic. The script verifies that probabilities sum to `1.00`.

## Source quality and alignment

| Source | Quality | Date alignment and use |
|---|---|---|
| StandardAero SEC filings, earnings release, presentation and call | **Primary; highest weight** | Q3 filing and release dated November 5, 2026. Used to settle actual revenue, adjusted earnings basis, shares, debt, amortization and operating topics. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), cover, Notes 4, 6 and 8, Statements of Operations and Cash Flows; [Q3 earnings release](https://ir.standardaero.com/news-events/press-releases/detail/171/standardaero-announces-third-quarter-2026-results), “Full Year 2026 Guidance” and adjusted-net-income reconciliation; retrieved 2026-11-15, 02:45–03:10 CST. |
| Underlying sell-side research | Potentially useful, but **not publicly accessible** | Post-Q3 rating actions are public, but the supporting analyst reports, cash-flow models and estimate definitions were inaccessible. This is a coverage gap. Price targets and ratings were excluded from the DCF. |
| QDD Research consensus | **Data aggregator; medium-low** | Report dated November 13, 2026 supplies 2026–2028 mean revenue and normalized EPS. Individual estimates and definitions are unavailable. [QDD, “StandardAero, Inc. SARO,” Estimates and valuation](https://www.qddresearch.com/us/saro/), retrieved 2026-11-15, approximately 03:04 CST. |
| Earnings Whispers | **Trade commentary; medium-low** | Used to identify CRS margins, the non-GAAP EPS definition, intangible spending and ASR financing as disputed topics. Each was checked against company sources. [“StandardAero Matches EPS Estimates…”](https://www.earningswhispers.com/article/SARO/r2115), November 5, 2026, retrieved 2026-11-15, approximately 03:05 CST. |
| MCH Analysis | **Blog/model research; low** | Discloses a DCF method but uses information reconciled only through October 22 and a pre-Q3 share/debt base. Useful only for a convention bridge. [“StandardAero, Inc. (SARO) — Research”](https://www.mchanalysis.com/research/saro-research-2026.html), DCF, Model Appendix and Assumption Register, retrieved 2026-11-15, approximately 03:05 CST. |
| ValueInvesting.io and Simply Wall St | **Data aggregators; low** | Disclose DCF labels or selected parameters but not auditable cash-flow schedules. [ValueInvesting.io SARO DCF](https://valueinvesting.io/SARO/valuation/dcf-growth-exit-5y); [Simply Wall St SARO valuation](https://simplywall.st/stocks/us/capital-goods/nyse-saro/standardaero/valuation), retrieved 2026-11-15, approximately 03:05 CST. |

No publicly accessible Morningstar valuation was found.

## Consensus rebasing

QDD’s outside estimates were:

| Fiscal year | Revenue estimate | Normalized EPS | Net income on this run’s 328.498879m shares |
|---|---:|---:|---:|
| 2026 | `$6,558m` | `$1.60` | `$525.598m`, derived |
| 2027 | `$7,138m` | `$1.82` | `$597.868m`, derived |
| 2028 | `$7,774m` | `$2.12` | `$696.418m`, derived |

The filing reports 9M 2026 revenue of `$4,783.999m`; the company’s adjusted reconciliation reports 9M adjusted net income of `$377.7m`. The implied consensus Q4 2026 amounts are therefore `$1,774.001m` revenue and `$147.898m` adjusted net income, both derived. [StandardAero Q3 earnings release](https://ir.standardaero.com/news-events/press-releases/detail/171/standardaero-announces-third-quarter-2026-results), Statements of Operations and adjusted-net-income reconciliation, retrieved 2026-11-15, 02:45–03:10 CST.

The anniversary-period conversion is:

- `P1 = 46/92 × implied Q4 2026 + 319/365 × FY2027`.
- `P2 = 46/365 × FY2027 + 320/366 × FY2028`.

Consensus EPS is converted to net income using the run’s constant diluted share count, so differing outside share-count assumptions do not contaminate the comparison.

### Earnings-gap decomposition

The company defines adjusted net income to exclude intangible amortization, SBC and specified non-recurring items after tax. It also states that the adjusted-EPS definition was broadened in Q2 2026 to exclude all intangible amortization. [StandardAero Q3 earnings release](https://ir.standardaero.com/news-events/press-releases/detail/171/standardaero-announces-third-quarter-2026-results), “Non-GAAP Financial Measures” and reconciliation table, retrieved 2026-11-15, 02:45–03:10 CST.

The filing estimates intangible amortization of `$37.183m` in Q4 2026, `$148.092m` in 2027 and `$146.870m` in 2028. [Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), Note 6, pp. 13–14, retrieved 2026-11-15, 02:45–03:10 CST.

Using those amounts, O2’s modeled SBC and the model’s 24% tax rate:

- Period 1 basis difference: `$112.495m` after-tax amortization plus `$16.109m` after-tax SBC = `$128.604m`.
- Period 2 basis difference: `$111.777m` after-tax amortization plus `$17.255m` after-tax SBC = `$129.032m`.

These are derived estimates, not sourced consensus adjustments, because QDD does not disclose the contributing analysts’ precise EPS definitions. Other possible broker adjustments cannot be quantified.

## Outside fair values

### MCH Analysis

MCH reports a `$17.18` DCF and `$21.18` triangulated fair value. Its DCF uses five forecast years, an 8.5% WACC and a 19× multiple on final-year FCF; its blend also includes a scenario value and Monte Carlo result. It uses approximately 335m diluted shares and `$2.159bn` net debt, with inputs reconciled through October 22, before the Q3 filing. [MCH Analysis, DCF and Model Appendix](https://www.mchanalysis.com/research/saro-research-2026.html), retrieved 2026-11-15, approximately 03:05 CST.

Primary evidence supersedes its balance-sheet inputs:

- Q3 gross debt was `$2,499.233m` and cash was `$191.329m`, implying `$2,307.904m` net debt before valuation-date roll-forward limitations. [Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), Note 8 and Liquidity, retrieved 2026-11-15.
- The run’s diluted count is `328.498879m`, derived from October 30 cover shares and disclosed recent dilution. A current QDD snapshot independently rounds outstanding shares to 328m.

MCH’s FCF definition—NOPAT plus D&A less capex and working capital—also omits the policy’s separately identified license/acquisition reinvestment and financing bridge. Its result therefore cannot replace the owner-cash valuation.

### Other DCF pages

ValueInvesting.io reports `$27.34` using a 9.3% discount rate and 3.0% long-term growth rate, but does not publish an auditable annual forecast, share count or debt bridge. Simply Wall St identifies its method as DCF but its accessible page lacks the observation date and assumptions; cached values were inconsistent. These remain disclosed coverage gaps, not evidence for a model change.

## Topic review

The outside discussion largely identifies the same mechanisms already embedded in the outcomes:

- Engine Services learning-curve progress, LEAP/CFM56 volume, pass-through elimination and opportunistic USM support O1/O2 but are offset by future capacity and durability risks.
- CRS’s 25.8% Q3 margin, military-training delays and labor/work-transfer inefficiencies condition O2–O4.
- Working-capital conversion, the `$180m` license purchase and adjusted FCF’s exclusion of intangibles drive O3.
- The intended debt-funded ASR conditions O3/O5, but no executed ASR existed by the valuation date.
- CFM56 retirement and shop-visit evidence supplies a bridge in O2, not permanent protection.

One group of company announcements was not individually named in the weigh-stage table: late-October mature-platform agreements with Asman Airlines and TAROM, plus the addition of a Rolls-Royce authorized-service location. TAROM’s agreement is exclusive and multi-year, but neither it nor the other announcements discloses revenue, minimum volume or margin. They therefore condition O2 without supporting a new outcome or probability change. [StandardAero 2026 announcement archive](https://standardaero.com/category/press-releases/2026-press-releases/), October 19–28 entries; [TAROM PW127M agreement](https://standardaero.com/standardaero-signs-pw127m-engine-support-agreement-with-tarom/), October 26, 2026, retrieved 2026-11-15, approximately 03:10 CST.

MCH’s separate 20% “defense-budget cuts / aero-production halt” scenario is not supported as a distinct mechanism. Management reported no booking or induction deterioration, much of 2027 spoken for and visibility into early 2028. A demand or geopolitical shock remains a cross-cutting condition inside O2–O5 rather than a standalone outcome. [StandardAero Q3 call transcript](https://www.fool.com/earnings/call-transcripts/2026/11/07/standardaero-saro-q3-2026-earnings-call-transcript/), RBC Q&A, retrieved 2026-11-15, approximately 03:05 CST.

## Remaining limitations

- Full post-Q3 sell-side reports were inaccessible; only aggregate forecasts, ratings and call questions were available.
- QDD does not identify each analyst or define “normalized EPS,” so the basis decomposition is an estimate anchored to StandardAero’s disclosed adjustment policy.
- The 2028 consensus comparison depends on one accessible data aggregator.
- None of the outside DCF pages supplies a fully auditable schedule aligned to this run’s owner-cash convention.
- The period-2 consensus margin residual is an outside forecast disagreement, not primary evidence of an error.
- No information published after the November 15, 2026 valuation date was used.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | QDD, a data aggregator, forecasts FY2026–2028 revenue of `$6,558m / $7,138m / $7,774m` and normalized EPS of `$1.60 / $1.82 / $2.12`. Rebased consensus exceeds O2 NI by `$132.992m` in P1 and `$165.227m` in P2. Primary company evidence shows that `$128.604m` and `$129.032m` of those gaps are estimated amortization/SBC basis differences; scale explains another `$3.953m` and `$8.818m`. | Rejected as a model correction; P2 margin difference remains an outside forecast judgment | No | O1–O5 and weighted `$0.00`; adopting consensus cannot be valued because it supplies no owner-cash, reinvestment or financing path |
| C2 | Outside discrepancy | MCH Analysis, low-quality blog/model research, reports a `$17.18` five-year DCF using 8.5% WACC, 19× final-year FCF, 335m shares and stale pre-Q3 debt. The Q3 filing supports this run’s later share/debt inputs, while MCH’s cash-flow definition omits identified other reinvestment and net borrowing. | Rejected | No | O1–O5 and weighted `$0.00`; non-applied weighted diagnostics are `+$2.58` for 8.5% discounting, `+$0.43` for 19× P10 policy owner cash and `−$0.31` for 335m shares |
| C3 | Outside discrepancy | ValueInvesting.io, a low-quality data aggregator, reports `$27.34` from a five-year DCF using 9.3% and 3.0% growth but withholds forecast cash flows, shares and debt. | Unresolved | No | O1–O5 and weighted applied effect `$0.00`; full outside-method effect cannot be computed. Isolated weighted diagnostics: rate `+$0.56`, terminal capitalization growth `+$0.58` |
| C4 | Outside discrepancy | Simply Wall St identifies a DCF-based future-cash-flow value but supplies no stable observation date or auditable assumptions; cached values were inconsistent. | Unresolved | No | Cannot be computed; no stable outside input set exists |
| C5 | Outside discrepancy | Earnings Whispers argues that adjusted FCF obscures `$180m` of license spending and that the intended ASR is not a distribution of excess cash. The filing confirms the facts, but the corrected model already subtracts purchased intangibles, acquisition spending and other reinvestment and does not assume ASR accretion. | Rejected as a model discrepancy | No | O1–O5 and weighted `$0.00` |
| C6 | Outside discrepancy | MCH assigns 20% to a standalone defense-budget/aero-production-halt scenario. Current primary evidence shows no booking or induction deterioration; the proposed mechanism is also a cross-cutting shock rather than a complete non-overlapping business outcome. | Rejected | No | O1–O5 and weighted `$0.00`; adopting the outside probability has no computable effect because MCH provides no policy owner-cash path |
| C7 | Outside discrepancy | Late-October Asman, TAROM and Rolls-Royce announcements were not individually listed previously. Company announcements establish current agreements or authorization, but disclose no revenue, minimum volume, margin or owner-cash economics. | Rejected as a new outcome or probability change; retained as an O2 condition | No | O1–O5 and weighted `$0.00` |

## Consensus

USD millions except EPS. All consensus rows are derived from QDD’s annual estimates and this run’s share count.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-15 | Consensus, re-based; normalized basis | **7,125.417** | **596.469** | **1.8157** |
| P1 ending 2027-11-15 | Probability-weighted model; normalized GAAP basis | 7,080.297 | 446.047 | 1.3578 |
| P1 ending 2027-11-15 | O2 Diversified conversion; normalized GAAP basis | 7,065.154 | 463.477 | 1.4109 |
| P2 ending 2028-11-15 | Consensus, re-based; normalized basis | **7,696.523** | **684.237** | **2.0829** |
| P2 ending 2028-11-15 | Probability-weighted model; normalized GAAP basis | 7,575.818 | 495.233 | 1.5076 |
| P2 ending 2028-11-15 | O2 Diversified conversion; normalized GAAP basis | 7,567.945 | 519.010 | 1.5799 |

## Gaps

Net-income gap is consensus less O2. Basis and scale are derived estimates; margin is the exact residual. Each row sums to the gap.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending 2027-11-15 | **132.992** | **128.604**: 112.495 amortization + 16.109 SBC | **3.953** | **0.435** |
| P2 ending 2028-11-15 | **165.227** | **129.032**: 111.777 amortization + 17.255 SBC | **8.818** | **27.378** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Consensus 2027–2028 revenue and normalized earnings | O1/O2 | **New diagnostic.** Revenue is only `$60.263m` and `$128.578m` above O2 in P1/P2; P1 earnings gap is almost wholly basis and scale. P2 retains a `$27.378m` margin residual. | Would raise P2 adjusted-margin expectations, but supplies no owner-cash or reinvestment path and is not adopted |
| LEAP/CFM56 growth, pass-through elimination and USM | O1/O2/O3/O4 | Already weighed. Primary Q3 evidence confirms learning-curve progress and current profitability; USM was opportunistic and competing capacity remains. | Strong repeatable productivity favors O1; growth with continued capital absorption favors O3 |
| CRS margin and military-training weakness | O2/O3/O4 | Already weighed. Q3 CRS margin was 25.8%; commercial demand remained strong, while military mix and labor/work-transfer issues constrained profitability. | Sustained recovery favors O2; continuing execution losses increase O3/O4 |
| Working capital and adjusted FCF excluding license spending | O3; conditions O1/O2 | Already decisive. The filing reports `$180.595m` of 9M intangible purchases and large receivable/contract-asset growth. | Durable collections and episodic license spending favor O1/O2; recurrence drives O3 |
| `$350m` intended ASR and `$1bn` authorization | O3/O5 | Already weighed. No executed ASR existed by the valuation date; proposed funding includes cash and revolver borrowings. | Execution with weak conversion increases O3/O5; no assumed share-count benefit |
| CFM56 retirement and 2027–2028 demand visibility | O2/O4 | Already weighed. Management and OEM evidence support a mature-platform bridge, not indefinite growth. | Slower retirement favors O2; faster retirement before LEAP conversion contributes to O4 |
| Asman PW150A and TAROM PW127M agreements; Rolls-Royce authorization | O2 | **Missing individually, but covered by the mature-platform contract mechanism.** Terms establish multi-year/exclusive or authorized relationships but omit value, volume and margins. | Conditions O2; insufficient for a separate outcome or probability change |
| Defense-budget cuts or aero-production halt | O4/O5 condition | **Absent as a standalone outcome by design.** No current primary evidence shows broad demand deterioration. | Would enter O4 if operating impairment occurs and O5 if financing fails; not a separate outcome |
| Gross/operating margin as MCH’s principal valuation driver | O1–O4 | Already weighed with segment-specific margins. MCH collapses StandardAero into one segment and does not model license/acquisition reinvestment. | No change; segment evidence remains controlling |

## Bridge

Every computable effect starts independently from `$16.198871` per share; effects are diagnostics and are not additive or applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| MCH `$17.18` DCF | Discount rate 9.56% → 8.50% | **+$2.579**, value `$18.778` | — |
| MCH `$17.18` DCF | Gordon terminal → 19× P10 policy owner cash; ten-year horizon retained | **+$0.429**, value `$16.628` | MCH uses enterprise FCF, so this isolates capitalization only |
| MCH `$17.18` DCF | Diluted shares 328.498879m → stale 335m | **−$0.314**, value `$15.885` | — |
| MCH `$17.18` DCF | Ten-year → five-year explicit horizon | — | Not separable from MCH’s simultaneous year-5 exit-multiple substitution; the policy model is not at steady state in year 5 |
| MCH `$17.18` DCF | Enterprise-FCF basis and net-debt bridge | — | Published annual line items are rounded to `$0B/$1B`, and the method omits policy other reinvestment/net borrowing |
| MCH `$21.18` blended fair value | DCF/scenario/Monte Carlo weights | — | Scenario cash flows and Monte Carlo paths are not published; the anchors also share a common multiple |
| ValueInvesting.io `$27.34` DCF | Discount rate 9.56% → 9.30% | **+$0.560**, value `$16.759` | — |
| ValueInvesting.io `$27.34` DCF | Terminal capitalization growth → 3.0%, terminal cash held fixed | **+$0.583**, value `$16.781` | Outside forecast cash flows, shares and debt are undisclosed |
| ValueInvesting.io `$27.34` DCF | Five-year horizon and outside forecast | — | Annual cash flows, shares and debt are unavailable |
| Simply Wall St DCF | Future-cash-flow method | — | No stable observation date or disclosed rate, horizon, schedule, share count or debt bridge |

## Change log

No outside discrepancy was adopted. There are no change-log rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | **28%** | **$19.63** |
| O2 | Diversified conversion | **40%** | **$17.27** |
| O3 | Reinvestment treadmill | **21%** | **$15.35** |
| O4 | OEM squeeze | **9%** | **$6.33** |
| O5 | Debt restructuring | **2%** | **$0.00** |
| **Total** | **Probability-weighted scenario value** | **100%** | **$16.20** |