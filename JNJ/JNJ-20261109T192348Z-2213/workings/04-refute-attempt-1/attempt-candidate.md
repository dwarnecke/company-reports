# JNJ refutation

The audit found one material interest-calculation error and two consequential schedule inconsistencies. Correcting them increases the probability-weighted scenario value from **$125.48 to $130.22 per share**. The outcomes and probabilities remain unchanged.

Constants — `r = 9.2700% = 4.8600%` Treasury 10-year par yield dated 2026-11-06 `+ 4.4100%` Damodaran trailing-12-month adjusted-payout ERP dated 2026-11-01; valuation date `2026-11-09`; diluted shares `2,446.310266 million`; excess assets `$6,052 million`; `L = 37.169519% = $44,651 million debt / $120,128 million invested capital`. All schedules are USD millions except per-share amounts.

JNJ is Johnson & Johnson common stock, par value $1.00, listed on the New York Stock Exchange. This is confirmed by the latest filing’s cover page. `[F]` denotes a sourced fact, `[D]` a derived amount and `[J]` a judgment. The SEC and company sources below were retrieved on 2026-11-09 at approximately 14:33 CST. Because the valuation date is today, there is no post-valuation reporting interval; no later filing or company release was available.

## Findings

### R1 — Gross interest was subtracted while interest income was omitted

This is a confirmed calculation error and is applied.

The original model charged P1 interest of:

`$44,651 debt × 3.70% = $1,652.087 million`.

That is effectively gross debt interest. J&J, however, reports interest income and interest expense separately and guides on the net amount:

- Nine-month 2026 interest income was `$634 million`.
- Nine-month interest expense was `$770 million`.
- Net interest expense was therefore `$136 million`, or approximately `$181 million` annualized.
- Management’s current full-year net-interest guidance is `$150–$200 million`, midpoint `$175 million`.

These are sourced facts from the [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), statements of earnings, p. 3, and MD&A “Interest (income) expense,” p. 45; and [Q3 prepared remarks](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks), Full-Year Guidance, lines 355–359.

Because the model separately adds `$6,052 million` of excess financial assets to equity and says their earnings are removed from operations, the correction must exclude the earnings attributable to those assets:

- Latest one-month Treasury yield: `4.02%`. `[F]`
- Income removed from excess assets: `$6,052 × 4.02% = $243.2904 million`. `[D]`
- Normalized P1 net-interest expense: `$175 + $243.2904 = $418.2904 million`. `[D]`
- Operating interest-income/hedge offset missing from the model: `$1,652.087 − $418.2904 = $1,233.7966 million`. `[D]`

The 4.02% rate comes from the [U.S. Treasury Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 2026-11-06 row, one-month column.

The correction holds the `$1,233.7966 million` offset constant in nominal dollars after P1. That is a conservative judgment: scaling the present net-to-gross relationship with future debt would produce a larger offset, while falling cash yields could produce a smaller one.

Per-share effects:

- O1: `+$5.34`
- O2: `+$5.34`
- O3: `+$4.97`
- O4: `+$5.14`
- O5: `$0.00`, because the equity floor still binds
- Weighted: `+$5.27`

### R2 — The talc reserve’s current classification and present-value basis were not reflected

This is a confirmed assumption error and is applied as an estimate.

The original schedule used `$3.0 billion` in P1 and `$750 million` in P2–P9, totaling `$9.0 billion`. The `$3.0 billion` was taken from the maximum first payment under the proposed ovarian settlement, but that settlement is only part of the talc reserve.

The Q3 filing says:

- The total talc reserve is approximately `$9.0 billion` on a **present-value** basis.
- Approximately half, or about `$4.5 billion`, is current.
- The reserve includes the proposed ovarian settlement, executed settlements, defense costs and other talc costs.

These are sourced facts from the [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), Note 11, talc paragraph. The separate company announcement says only that the ovarian agreement’s first 2027 payment will be no more than `$3 billion`; it does not cap all current talc cash requirements at that amount. See [Johnson & Johnson, “Proposed Resolution of Ovarian Talc Litigation”](https://investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-Announces-a-Proposed-Resolution-of-Ovarian-Talc-Litigation/default.aspx), settlement terms.

J&J’s latest disclosed talc present-value-to-nominal relationship was `$11.6 billion PV` and `$13.5 billion nominal` at fiscal 2024. Applying that company-specific ratio to `$9.0 billion` gives:

`$9.0 × $13.5 / $11.6 = $10.474 billion nominal`. `[D/J]`

The corrected schedule therefore uses:

- P1: `$4.5 billion`
- P2–P9: `$750 million` annually
- Total: `$10.5 billion nominal`

The `$10.5 billion` estimate is close to the `$10.474 billion` company-specific conversion. The prior relationship comes from the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), Note 19, fiscal-2024 talc reserve paragraph.

The precise 2026 nominal schedule remains unavailable, so the effect is an estimate rather than a sourced fact.

Per-share effects after R1:

- O1: `−$0.45`
- O2: `−$0.45`
- O3: `−$0.44`
- O4: `−$0.44`
- O5: `$0.00`
- Weighted: `−$0.44`

### R3 — Corrected O3 initially failed its own partition test

This is a confirmed model-consistency problem and is applied.

After R1 and R2, O3’s P7–P10 owner-cash margin averaged `15.3234%`, above the partition rule’s O3 ceiling of `15.0%`. It therefore fell into O2’s residual despite being labeled O3.

The smallest correction that restores the stated O3 path is a `0.6541 percentage-point` reduction in O3’s Innovative Medicine PBT margin during P7–P10. `[D/J]` The resulting average owner-cash margin is exactly `15.0%`; the P6 replacement failure and P4–P6 MedTech-margin conditions also pass.

Effect:

- O3: `−$0.85 per share`
- Weighted: `−$0.08`
- Other outcomes: `$0.00`

### R4 — VELYS–ATTUNE was placed in the wrong moat bucket

This assumption finding is confirmed and applied, with no valuation effect.

The filing says ATTUNE knee growth benefited from pull-through associated with VELYS. It does not disclose exclusive distribution, contractual channel control or evidence that competitors cannot reach the same hospitals. The actual barrier claimed in the research stage was installed equipment, instruments, surgeon workflow and retraining cost.

That mechanism belongs in **Switching costs and lock-in**, not **Distribution and ecosystem control**. The corrected classification is:

| Item | Bucket | Benefit | Barrier | End condition | Durability |
|---|---|---|---|---|---|
| VELYS–ATTUNE installed workflow | Switching costs and lock-in | Implant and instrument pull-through at installed accounts | Installed capital equipment, instruments, process integration and surgeon retraining costs | Hospital or surgeon switching, rival installation or interoperability, or evidence that pull-through does not persist | Outcome-dependent |

The evidence is the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), MedTech MD&A, p. 28. The planned Orthopaedics separation is not automatically an end condition for a current shareholder if the business and its installed workflow are distributed pro rata.

No modeled terminal return exceeded `r`, and the model did not separately capitalize this moat. The per-share effect is therefore exactly `$0.00`.

### R5 — The medicine-replacement partition variable is not derived from product revenue

This finding is confirmed but cannot be numerically applied.

The schedules forecast only aggregate Innovative Medicine revenue. “Replacement coverage” is a separate hard-coded series—150% in O1, 95% in O2 and 30% in O3 at P6—rather than a calculation from forecast TREMFYA, ICOTYDE, RYBREVANT, CARVYKTI, CAPLYTA and other product revenues less STELARA/DARZALEX erosion.

This violates the requirement that every tested partition variable be forecast in the schedules. It may affect the assignment of O1–O3, but the signed effect cannot be computed without product-level forecasts that the model does not contain. No probability is changed merely because that missing model detail exists.

### R6 — Zero O5 common recovery is unsupported by a recovery waterfall

This remains unresolved and is not applied.

At September 27, 2026, J&J reported `$197.425 billion` of assets, `$115.896 billion` of liabilities and `$81.529 billion` of equity. The O5 schedule adds a `$30 billion` unreserved claim and operating disruption, but it does not estimate asset realization, priority claims, restructuring costs or impairment of the approximately `$95 billion` of goodwill and intangibles. See the [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), balance sheet, p. 1.

Zero recovery is plausible in a sufficiently severe insolvency but is not demonstrated by the representative path. The possible effect is nonnegative for O5 and the weighted value, but no useful upper bound can be calculated without a restructuring balance sheet. O5 remains at zero as a labeled judgment.

### R7 — Some model growth and margin paths fall outside the weigh-stage descriptions

This outside discrepancy is partly confirmed and is not applied.

Examples from the corrected schedules:

- O1 P1–P3 growth is `8.3%–9.0%` versus the weigh stage’s approximate `5%–8%`.
- O2 P4–P6 growth is `−0.6%–3.2%` versus approximately `1%–5%`.
- O3 includes `−0.7%` growth in P7, versus approximately `0%–2%`.
- O4’s later owner-cash margins are above the descriptive path, although its liability precedence still assigns it to O4.

The bands were explicitly approximate, while the partition uses replacement, platform, margin, legal-constraint and distress tests. Mechanically clipping revenue to the descriptive ranges would introduce a new unsupported forecast. The effect could have either sign and is not computable without deciding whether the stage-two descriptions or the segment driver arrays should govern.

### R8 — Availability of all excess assets is not established

This remains unresolved and is not applied.

The `$6,052 million` comprises:

`$17,228 cash/current securities − $12,000 operating minimum + $824 quoted non-current investments`.

The `$12 billion` operating minimum is a labeled judgment. J&J does not disclose enough cash geography to determine whether any amount is trapped or operationally unavailable, although it estimates about `$0.6 billion` of tax on repatriating indefinitely reinvested foreign earnings, potentially offset by foreign tax credits. See the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), Income Taxes, undistributed foreign earnings.

If none of the `$6,052 million` were available, the bound would be:

- O1–O4: `−$2.47 per share`
- O5: `$0.00`
- Weighted: `−$2.46`

There is no filing evidence supporting that full haircut, so it is not applied.

### R9 — The terminal model does not rely on an unsupported structural moat

This objection is rejected.

The model sets terminal return on new capital at:

- O1: `9.27% = r`
- O2: `8.343% = 0.90r`
- O3 and O4: `6.9525% = 0.75r`

Thus no terminal outcome earns an excess return above the equity hurdle. The DARZALEX, TREMFYA and other product IP is appropriately time-boxed, and the terminal schedule does not require it to survive indefinitely. The signed effect is `$0.00`.

## Baseline recomputation

The baseline was independently re-derived as fiscal 2025 plus nine months 2026 minus nine months 2025:

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 94,193 | 74,771 | 69,629 | **99,335** |
| Net income attributable to common | 26,804 | 10,979 | 21,688 | **16,095** |
| D&A | 7,503 | 6,080 | 5,492 | **8,091** |
| Capex | 4,832 | 3,732 | 2,995 | **5,569** |
| Trade working-capital investment | 854 | 1,462 | 2,465 | **(149)** |
| SBC expense | 1,354 | 1,115 | 1,045 | **1,424** |
| Net borrowing | 9,637 | (2,892) | 7,532 | **(787)** |

The mechanical owner-cash bridge before identified other reinvestment is:

`16,095 + 8,091 − 5,569 − (−149) − 787 = 17,979`. `[D]`

TTM cash acquisitions were `$3,434 million`, and acquired-IPR&D/milestone payments were `$995 million`. They cannot simply be subtracted from reported net income without matching cash payments to acquired-IPR&D already expensed in the income statement.

The fiscal-year amounts come from the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), financial statements and cash-flow statement. Interim amounts come from the [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), statements of earnings, pp. 2–3, and cash flows, p. 7.

The five-year ratios were also rechecked; no transcription error was found:

| Fiscal year | Net margin | D&A/revenue | Capex/revenue | Trade-WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 22.61% | 8.45% | 4.24% | 1.54% | 1.44% |
| 2022 | 20.47% | 7.91% | 4.63% | 3.40% | 1.42% |
| 2023 | 15.65% | 8.34% | 5.14% | (0.47%) | 1.37% |
| 2024 | 15.84% | 8.26% | 4.98% | (0.10%) | 1.32% |
| 2025 | 28.46% | 7.97% | 5.13% | 0.91% | 1.44% |

The 2025 margin includes the talc-reserve reversal and is not a normalized operating margin. Sources are J&J’s [2025](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [2024](https://www.sec.gov/Archives/edgar/data/200406/000020040625000038/jnj-20241229.htm), [2023](https://www.sec.gov/Archives/edgar/data/200406/000020040624000013/jnj-20231231.htm), [2022](https://www.sec.gov/Archives/edgar/data/200406/000020040623000016/jnj-20230101.htm) and [2021](https://www.sec.gov/Archives/edgar/data/200406/000020040622000022/jnj-20220102.htm) Forms 10-K.

## Rate, shares and balance-sheet checks

The hurdle rate was correctly calculated:

`4.8600% + 4.4100% = 9.2700%`. `[D]`

The inputs remain supported by the [Treasury 2026-11-06 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran’s November 1, 2026 ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

The probability total is exactly:

`0.36 + 0.46 + 0.10 + 0.075 + 0.005 = 1.000`. `[D]`

The diluted-share proxy also recomputes:

`2,407.310266 cover shares + 95.1 potential shares − 56.1 treasury-method shares = 2,446.310266 million`.

The source is the [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), cover and Note 8, p. 20.

Every corrected balance sheet satisfies:

- `Closing debt = opening debt + net borrowing`
- `Closing invested capital = opening invested capital + net investment`

The largest decimal residual was below `5 × 10^-25`, attributable only to decimal representation.

## Period-one check

Company guidance was `$101.0–$101.4 billion` of fiscal-2026 sales, midpoint `$101.2 billion`; the latest quarter’s annualized sales run rate was `$101.596 billion`. Annualized Q3 D&A was `$8.468 billion`, and capex was `$5.448 billion`. Guidance comes from the [Q3 results release](https://investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-reports-Q3-2026-results-raises-2026-guidance/default.aspx), full-year guidance table.

| Outcome | P1 revenue | vs. guidance midpoint | vs. Q3 run rate | Corrected NI margin | D&A | D&A vs. run rate | Capex | Capex vs. run rate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 107,621 | 6.35% | 5.93% | 21.68% | 8,610 | 1.67% | 6,242 | 14.57% |
| O2 | 105,319 | 4.07% | 3.66% | 20.21% | 8,426 | (0.50%) | 5,793 | 6.32% |
| O3 | 102,851 | 1.63% | 1.24% | 18.34% | 8,228 | (2.83%) | 4,937 | (9.38%) |
| O4 | 104,460 | 3.22% | 2.82% | 14.79% | 8,357 | (1.31%) | 5,223 | (4.13%) |
| O5 | 91,201 | (9.88%) | (10.23%) | (22.01%) | 7,296 | (13.84%) | 2,280 | (58.15%) |

The higher O1, O2 and O4 sales remain justified because P1 consists primarily of scenario fiscal 2027, not fiscal 2026. O1’s capex premium remains tied to the announced manufacturing and cell-therapy buildout. O5’s deviations arise from its defined disruption and restructuring mechanism.

Corrected P1 owner-cash bridge:

| Outcome | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 23,333 | 8,610 | (6,242) | (4,997) | (5,381) | 2,977 | **18,300** |
| O2 | 21,289 | 8,426 | (5,793) | (4,859) | (4,739) | 2,589 | **16,912** |
| O3 | 18,860 | 8,228 | (4,937) | (4,711) | (3,600) | 1,866 | **15,707** |
| O4 | 15,451 | 8,357 | (5,223) | (4,808) | (3,134) | 1,787 | **12,431** |
| O5 | (20,072) | 7,296 | (2,280) | (4,012) | — | (373) | **(19,441)** |

SBC remains expensed in net income and is not added back.

## Corrected owner-cash schedule

| Period ending | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| 2027-11-08 | 18,300 | 16,912 | 15,707 | 12,431 | (19,441) |
| 2028-11-08 | 24,017 | 21,567 | 18,125 | 15,052 | — |
| 2029-11-08 | 27,758 | 23,148 | 17,043 | 17,092 | — |
| 2030-11-08 | 31,774 | 23,804 | 14,894 | 19,113 | — |
| 2031-11-08 | 35,671 | 22,763 | 13,244 | 18,685 | — |
| 2032-11-08 | 38,491 | 22,045 | 12,998 | 20,596 | — |
| 2033-11-08 | 40,043 | 22,724 | 13,223 | 20,763 | — |
| 2034-11-08 | 41,159 | 23,483 | 13,808 | 21,406 | — |
| 2035-11-08 | 41,751 | 24,163 | 14,676 | 22,197 | — |
| 2036-11-08 | 42,448 | 25,312 | 15,459 | 23,179 | — |

Only O5’s negative P1 pre-event cash flow is valued; later operations are unavailable to common under that outcome’s restructuring mechanism.

## Terminal checks

| Outcome | Terminal revenue | Net income | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Reinvestment rate | RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 194,105 | 43,509 | 14,364 | 9,705 | 339 | 18,254 | 13,935 | 5,180 | 34,754 | 32.36% | 9.27% |
| O2 | 135,517 | 25,401 | 9,893 | 6,505 | 237 | 12,259 | 9,108 | 3,385 | 19,679 | 35.96% | 8.34% |
| O3 | 99,439 | 14,320 | 6,961 | 3,978 | 117 | 7,037 | 4,170 | 1,550 | 11,700 | 28.77% | 6.95% |
| O4 | 125,429 | 21,872 | 8,905 | 5,017 | 184 | 11,513 | 7,808 | 2,902 | 16,967 | 35.96% | 6.95% |

Incremental NOPAT divided by incremental invested capital reproduces the stated RONIC in every case. No terminal outcome earns more than `r`.

The original pre-fade test was also reproduced without error:

| Outcome | Original modeled value | P6 ratios held through P10 |
|---|---:|---:|
| O1 | 174.34 | 187.53 |
| O2 | 107.93 | 106.84 |
| O3 | 65.18 | 60.49 |
| O4 | 87.34 | 85.76 |
| O5 | 0.00 | 0.00 |

## Corrected partition check

| Modeled outcome | P6 replacement coverage | P4–P6 MedTech margin | P7–P10 MedTech margin | P7–P10 owner-cash margin | Assignment |
|---|---:|---:|---:|---:|---|
| O1 | 150% | 18.66% | 17.99% | 23.22% | O1 |
| O2 | 95% | 15.59% | 15.42% | 18.94% | O2 residual |
| O3 | 30% | 9.83% | 11.02% | 15.00% | O3 |
| O4 | 78% | 14.21% | 14.22% | 18.48% | O4 by prior liability test |
| O5 | 0% | 2.10% | 6.93% | 10.08% | O5 by prior distress test |

The ordered partition remains mutually exclusive and jointly exhaustive:

1. O5 is tested first.
2. O4 is tested next.
3. O1 is tested from replacement, platform and margin conditions.
4. O3 requires the opposite replacement result plus sustained impairment.
5. Every residual future enters O2.

No probability rationale was contradicted by new primary evidence, so probabilities remain unchanged.

## Corrected valuation

| Outcome | Explicit cash-flow PV | Terminal PV | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 204,011 | 228,415 | 6,052 | 438,478 | **$179.24** |
| O2 | 140,626 | 129,336 | 6,052 | 276,014 | **$112.83** |
| O3 | 96,085 | 66,319 | 6,052 | 168,456 | **$68.86** |
| O4 | 115,826 | 103,275 | 6,052 | 225,153 | **$92.04** |
| O5 | (17,792) | — | — | (17,792) unfloored | **$0.00** |

O5’s corrected unfloored value is `−$7.27 per share`; the common-equity floor binds.

The decimal calculations, all correction inputs and the full audit trail are contained in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261109T192348Z-2213/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model subtracted gross debt interest but omitted interest income. Q3 reported `$634m` interest income against `$770m` expense, and management guided to only `$150–$200m` net expense. Correct P1 normalized net interest is `$418.2904m`, not `$1,652.087m`. | Confirmed | Yes | O1 `+$5.34`; O2 `+$5.34`; O3 `+$4.97`; O4 `+$5.14`; O5 `$0.00`; weighted `+$5.27`, estimates |
| R2 | Assumption | The `$9bn` talc reserve was present value and about half current; the model used only the ovarian agreement’s `$3bn` 2027 cap and treated `$9bn` as nominal. Corrected estimate is `$4.5bn` P1 plus `$0.75bn` P2–P9, or `$10.5bn` nominal, supported by J&J’s prior `$11.6bn PV/$13.5bn nominal` relationship. | Confirmed | Yes | O1 `−$0.45`; O2 `−$0.45`; O3 `−$0.44`; O4 `−$0.44`; O5 `$0.00`; weighted `−$0.44`, estimates |
| R3 | Assumption | After R1–R2, O3’s P7–P10 owner-cash margin was 15.3234%, failing O3’s 15% ceiling. Reducing P7–P10 IM margin by 0.6541 points restores the path to exactly 15%. | Confirmed | Yes | O3 `−$0.85`; all others `$0.00`; weighted `−$0.08`, estimate |
| R4 | Assumption | VELYS–ATTUNE’s evidenced barrier is installed-equipment and retraining cost, not exclusive distribution. Reclassify it from Distribution and ecosystem control to Switching costs and lock-in. | Confirmed | Yes | All outcomes and weighted value `$0.00` |
| R5 | Assumption | Replacement coverage is hard-coded rather than calculated from product-level revenue schedules, so the O1–O3 partition variable is not reproduced from forecast drivers. | Confirmed | No | Cannot compute without product-level forecasts; assignment and signed value effect are indeterminate |
| R6 | Assumption | O5’s zero recovery lacks an asset-realization and priority-claim waterfall. Current book equity is positive, but goodwill/intangible impairment could still eliminate recovery. | Unresolved | No | O5 and weighted effects are bounded at `≥$0.00`; magnitude cannot be computed |
| R7 | Outside discrepancy | Several modeled growth and owner-cash paths sit outside the weigh stage’s approximate descriptive bands, although the causal partition conditions still assign them as intended after R3. | Partly confirmed | No | Could be positive or negative; cannot compute without choosing which stage’s assumptions govern |
| R8 | Assumption | The `$6.052bn` excess-asset amount lacks sufficient cash-geography disclosure to prove that every dollar is distributable. | Unresolved | No | If none were available: O1–O4 `−$2.47` bound, O5 `$0.00`, weighted `−$2.46` bound |
| R9 | Assumption | Objection that terminal value relies on an unsupported perpetual moat: rejected because terminal RONIC is `r` or below in every outcome. | Rejected | No | All outcomes and weighted value `$0.00` |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Portfolio Renewal | $174.34 | $174.34 |
| O2 Managed Transition | $107.93 | $107.93 |
| O3 Erosion Dominates | $65.18 | $65.18 |
| O4 Liability Constraint | $87.34 | $87.34 |
| O5 Financial Distress | $0.00 | $0.00 |
| **Probability-weighted** | **$125.48** | **$125.48** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Portfolio Renewal | 36.0% | **$179.24** |
| O2 | Managed Transition | 46.0% | **$112.83** |
| O3 | Erosion Dominates | 10.0% | **$68.86** |
| O4 | Liability Constraint | 7.5% | **$92.04** |
| O5 | Financial Distress | 0.5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100.0%** | **$130.22** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 36.0% → 36.0% | $174.34 → $179.69 |
| R1 | O2 | 46.0% → 46.0% | $107.93 → $113.27 |
| R1 | O3 | 10.0% → 10.0% | $65.18 → $70.15 |
| R1 | O4 | 7.5% → 7.5% | $87.34 → $92.48 |
| R1 | O5 | 0.5% → 0.5% | $0.00 → $0.00 |
| R2 | O1 | 36.0% → 36.0% | $179.69 → $179.24 |
| R2 | O2 | 46.0% → 46.0% | $113.27 → $112.83 |
| R2 | O3 | 10.0% → 10.0% | $70.15 → $69.71 |
| R2 | O4 | 7.5% → 7.5% | $92.48 → $92.04 |
| R2 | O5 | 0.5% → 0.5% | $0.00 → $0.00 |
| R3 | O3 | 10.0% → 10.0% | $69.71 → $68.86 |
| R4 | All | Unchanged | No value change |
| **R1–R4 combined** | **Weighted** | **100.0% → 100.0%** | **$125.48 → $130.22** |