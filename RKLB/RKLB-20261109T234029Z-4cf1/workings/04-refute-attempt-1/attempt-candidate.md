# RKLB — Refute

## Refutation result

Three material corrections are supported and applied:

1. The model used the stale October implied ERP of 4.20%. Damodaran’s newest published adjusted-payout ERP available on the valuation date was **4.41% on November 1, 2026**, making the correct hurdle **9.29%**, not 9.08%.
2. The no-close outcomes withheld $3.0 billion for an acquisition that, by definition, does not close. Releasing that existing cash raises O2 and O4 by **$4.336208 per share**.
3. The model treated the close-path debt ratio of 22.144211% as financing for every future dollar of investment. The filings support retention of existing Iridium debt, but not a commitment to fund 22.144211% of future investment. The policy default, **0.416580%**, is therefore used for marginal net investment in every outcome while the acquired $2.1 billion debt remains consolidated.

The corrected probability-weighted scenario value is **$2.759089 per share, or $2.76**, versus **$2.290921, or $2.29**, modeled. Probabilities and outcome definitions are unchanged. This increase comes from correcting asset classification in the no-close paths; it is not evidence that those paths became more likely.

Labels used below: **[F]** sourced fact, **[D]** derived amount, **[J]** judgment.

## Findings

### R1 — The ERP was stale

The model cited the October 1 adjusted-payout ERP of 4.20%. Damodaran’s page now identifies **4.41% as the November 1, 2026 trailing-12-month adjusted-payout ERP**, and labels 4.20% as the previous month. This was the newest published monthly value on November 9. **[F]** ([NYU Stern, “Equity Risk Premiums,” homepage line beginning “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm))

Treasury’s November 9 row reports a **4.88% nominal ten-year par yield**. **[F]** ([U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 9 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve))

Therefore:

`r = 0.0488 + 0.0441 = 0.0929 = 9.29% [D]`

Correcting only this error changes the weighted value from **$2.290921 to $2.234606**, a **$0.056314 decrease**.

### R2 — Convertible-note debt and underlying shares were both counted

The research correctly warned not to count both the remaining note debt and its conversion dilution. The model nevertheless retained the $1.289 million note carrying amount in debt and included **255,585 underlying shares** in the denominator. The filing presents both figures. **[F]** ([Rocket Lab Q3 2026 Form 10-Q, balance sheet and Note 17, pp. 5 and 31](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

Removing those shares while retaining the debt would increase the final weighted value by only **$0.001020 per share**. Because that is immaterial, it is recorded but not applied. The denominator remains **691.848784 million** under the model’s gross-dilution convention.

### R3 — No-close outcomes omitted $3 billion of existing cash

At September 30, Rocket Lab held **$4,703.849 million** of cash and marketable securities. **[F]** The research’s $350 million operating minimum produces gross excess assets of:

`4,703.849 − 350.000 = 4,353.849 [D/J]`

The model instead used $1,353.849 million in every outcome after reserving $3 billion for the pending transaction. Rocket Lab says the transaction requires more than $3 billion in cash. **[F]** ([Rocket Lab Q3 2026 Form 10-Q, Note 5 and MD&A “Pending Acquisition,” pp. 18 and 44](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

That reserve is appropriate in close outcomes. It is not appropriate in O2 or O4, whose defining condition is failure to obtain Iridium control. The Weigh stage also assumed no termination fee merely because the transaction fails; the agreement makes the fee conditional on specified termination circumstances. **[F]** ([Rocket Lab/Iridium S-4/A, termination provisions, pp. 127–130](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm))

Accordingly, O2 and O4 receive excess assets of **$4,353.849 million**:

`3,000 / 691.848784 = $4.336208 per share [D]`

Weighted effect:

`(8% + 9%) × 4.336208 = +$0.737155 per share [D]`

This does not assume the cash is immediately distributed. It recognizes an existing financial asset while excluding its investment income from operating cash flow.

### R4 — Close-path marginal borrowing was unsupported

The model’s 22.144211% close-path ratio came from acquired debt divided by pro-forma invested capital. The evidence supports consolidation of about **$2.1 billion of Iridium gross debt**, including $1.775 billion of term loans and Aireon obligations. **[F]** ([Iridium Q3 2026 release, debt and liquidity](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000053/pressreleaseq32026.htm))

It does not establish that lenders will fund 22.144211% of each future constellation, Neutron, working-capital or replacement investment:

- Rocket Lab’s $3.6 billion bridge commitment was terminated.
- Iridium’s amendment only permits approximately $1.775 billion of existing term loans to remain outstanding.
- Rocket Lab guarantees those obligations after closing.
- No incremental revolving or capital-investment commitment covering 22.144211% of future investment is disclosed. **[F]** ([Rocket Lab Q3 2026 Form 10-Q, Note 1 and MD&A, pp. 9–10 and 44](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

The correction keeps the acquired debt and its interest expense but applies the filing-based opening ratio of **0.416580%** to future net investment. **[D/J]** This reduces the weighted value by **$0.212672 per share**.

### R5 — Merger shares remain a real outside discrepancy

The S-4/A estimates issuance of **41.259372 million Rocket Lab shares** to Iridium holders. **[F]** ([Rocket Lab/Iridium S-4/A, Note 7 and consideration table, pp. 47 and 52](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm))

The Model-stage policy requires the research share count to remain constant, so the merger shares are not applied. On the corrected equity values, adding them mechanically would reduce:

- O1 by approximately **$0.174387 per share**.
- O3 by approximately **$0.078015 per share**.
- Weighted value by approximately **$0.095178 per share**.

This remains a material limitation of the policy denominator, not a correction authorized in this stage.

### R6 — Replacement capex direction is supported, but its precision is not

Iridium’s filed forecasts support a replacement-investment cliff: projected unlevered cash flow falls sharply around 2031–2032. They do not disclose a replacement constellation design, annual satellite count, launch schedule or audited capex plan. **[F]** ([Rocket Lab/Iridium S-4/A, Iridium management forecasts, pp. 79–80](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm))

Consequently, the exact O1 and O3 capex ratios—particularly 22%, 20%, 16.14% and 13.86% in selected years—cannot be independently established. Holding P8 ratios into the terminal year raises O1 from $3.098553 to $4.202863 and O3 from $1.386196 to $2.511768, demonstrating material sensitivity. Those are sensitivities, not estimates of an error, so no change is applied.

### R7 — Period-1 revenue is plausible but weakly identified

The $1.180 billion standalone P1 revenue assumption is 10.142850% above the annualized Q3 run rate of $1.071336 billion. It approximately equals:

`33% × $3,572.965 million backlog = $1,179.078 million [D]`

The filing supports the backlog and says approximately 33% was expected within twelve months from September 30. It also warns that launch and spacecraft contracts can contain termination rights and that over-time revenue depends on cost-to-complete estimates. **[F]** ([Rocket Lab Q3 2026 Form 10-Q, Note 4 and MD&A, pp. 12 and 37](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

That evidence supports the total as a reasonable judgment, but not its exact November-to-November timing or the $250 million Launch/$930 million Space Systems split. No full-year 2027 guidance exists. The finding is not applied because no better primary-source forecast is available.

### R8 — O5’s zero recovery is unsupported by a recovery analysis

O5’s corrected pre-event cash flows produce an unfloored value of **negative $766.987 million**, but its modeled P4 operating balance sheet still reports approximately **$8.114 billion of operating equity**. Much of that amount is acquisition rebase, goodwill-like capital or committed cash rather than demonstrated liquidation value.

No collateral appraisal, waterfall, restructuring plan or recovery analysis supports either positive recovery or zero. Zero remains a labeled judgment and the common-equity floor prevents a negative reported value. The signed effect can only be bounded as non-negative for O5; its magnitude and weighted effect cannot be computed.

### R9 — Close-path excess assets remain an upper bound

Rocket Lab says the transaction will use **more than** $3 billion, while the model withholds exactly $3 billion. Therefore the $1,353.849 million close-path excess-asset amount is an upper bound, not a central fact. **[F/D]**

The correction must be negative for O1 and O3 if cash use exceeds $3 billion, but the amount above $3 billion is undisclosed. No numerical change is applied. O5 remains floored at zero.

## Corrections and independent recomputation

### Corrected constants

`r = 9.29% = 4.88% Treasury on 2026-11-09 + 4.41% ERP on 2026-11-01; valuation date = 2026-11-09; diluted shares = 691.848784m; excess assets = $1,353.849m in O1/O3/O5 and $4,353.849m in O2/O4; marginal L = 0.416580%; schedules are USD millions except per-share values. [F/D/J]`

The acquired $2.1 billion debt remains in the close-path balance sheet and interest calculation. Only the assumed financing share of subsequent investment changes.

### TTM baseline recheck

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 601.799 | 702.248 | 422.147 | **881.900** |
| Net income attributable to common | (198.209) | (173.957) | (145.287) | **(226.879)** |
| D&A | 43.935 | 57.651 | 29.191 | **72.395** |
| Capex | 156.285 | 84.185 | 106.631 | **133.839** |
| Working-capital investment | 63.327 | 60.638 | 15.947 | **108.018** |
| SBC, memo only | 71.099 | 66.001 | 52.894 | **84.206** |

These reproduce the research baseline. **[D]** The annual inputs come from Rocket Lab’s [2025 Form 10-K, statements of operations and cash flows, pp. F-6–F-9](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm); interim inputs come from the [Q3 2026 Form 10-Q, statements and cash-flow statement, pp. 6–8](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm).

TTM owner cash remains:

| Bridge | Amount |
|---|---:|
| Net income attributable to common | (226.879) |
| + D&A | 72.395 |
| − Capex | (133.839) |
| − Working-capital investment | (108.018) |
| − Other identified reinvestment | (44.271) |
| + Net borrowing | (73.120) |
| **Owner cash** | **(513.732)** |

SBC is already expensed in net income and is not added back.

### Period-1 test

| Metric | O1 | O2 | O3 | O4 | O5 | Filing comparison |
|---|---:|---:|---:|---:|---:|---|
| Revenue | 1,553.00 | 1,180.00 | 1,553.00 | 1,180.00 | 1,513.00 | Q4 guidance $270–290m; Q3 annualized $1,071.336m |
| Gross margin | 42.0% | 35.0% | 42.0% | 35.0% | 40.0% | Q4 guidance 34–36%; Q3 33.6% |
| Capex | 201.89 | 177.00 | 194.13 | 177.00 | 242.08 | Q3 annualized $124.292m |
| D&A | 170.83 | 94.40 | 170.83 | 94.40 | 166.43 | Q3 annualized $86.872m |
| Tax | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | Q3 annualized $14.012m; all modeled paths have P1 pretax losses |

No revenue, operating-margin, capex or D&A correction is applied because the evidence identifies uncertainty but does not show the selected representative paths are wrong.

Corrected P1 owner-cash bridges are:

| Outcome | Net income | + D&A | − Capex | − WC investment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|
| O1 | (217.169) | 170.830 | (201.890) | (93.388) | 0.518 | **(341.098)** |
| O2 | (272.517) | 94.400 | (177.000) | (134.348) | 0.904 | **(488.561)** |
| O3 | (217.169) | 170.830 | (194.125) | (93.388) | 0.486 | **(333.365)** |
| O4 | (272.517) | 94.400 | (177.000) | (134.348) | 0.904 | **(488.561)** |
| O5 | (318.679) | 166.430 | (242.080) | (105.318) | 0.754 | **(498.893)** |

### Corrected owner-cash schedules

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (341.10) | (207.91) | (22.81) | 103.32 | (257.31) | (162.19) | (10.60) | 236.94 | 346.15 | 163.21 |
| O2 | (488.56) | (380.23) | (303.83) | (191.48) | (79.46) | 50.12 | 111.34 | 164.86 | 200.36 | 179.91 |
| O3 | (333.37) | (202.63) | (23.43) | 75.03 | (268.37) | (192.16) | (23.77) | 131.21 | 194.36 | 25.57 |
| O4 | (488.56) | (290.21) | (173.57) | (54.62) | 15.94 | 43.81 | 52.82 | 64.91 | 67.27 | 58.45 |
| O5 | (498.89) | (589.54) | (682.32) | (924.60) | — | — | — | — | — | — |

### Terminal and valuation recomputation

| ID | PV P1–P10 cash | PV terminal | Excess assets | Equity value | Per share | Terminal cash | Formula RONIC | Balance-sheet RONIC | P8-ratio sensitivity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (357.961) | 1,147.842 | 1,353.849 | 2,143.730 | **3.098553** | 175.524 | 8.855% | 8.597% | 4.202863 |
| O2 | (849.027) | 1,251.114 | 4,353.849 | 4,755.936 | **6.874242** | 191.316 | 8.705% | 8.452% | 6.697008 |
| O3 | (575.332) | 180.522 | 1,353.849 | 959.038 | **1.386196** | 29.799 | 5.526% | 5.392% | 2.511768 |
| O4 | (710.784) | 338.845 | 4,353.849 | 3,981.910 | **5.755463** | 60.053 | 5.348% | 5.243% | 5.681628 |
| O5 | (2,120.836) | — | 1,353.849 | (766.987) unfloored | **0.000000** | — | — | — | — |

Every terminal RONIC measure is below the corrected 9.29% hurdle. The model therefore does not require a structural moat to support terminal excess returns. The research classification—time-boxed advantages but no demonstrated structural moat beyond P10—holds. No moat reclassification is applied.

### Balance-sheet and mechanical tests

| ID | Test period | Invested capital | Debt | Operating equity | Balance error |
|---|---:|---:|---:|---:|---:|
| O1 | P10 | 10,274.255 | 2,121.555 | 8,152.700 | 0.000000 |
| O2 | P10 | 5,546.147 | 23.104 | 5,523.043 | 0.000000 |
| O3 | P10 | 9,829.680 | 2,119.703 | 7,709.977 | 0.000000 |
| O4 | P10 | 4,933.678 | 20.553 | 4,913.125 | 0.000000 |
| O5 | P4 | 10,235.599 | 2,121.394 | 8,114.205 | 0.000000 |

Additional checks:

- Decimal test `0.1 + 0.2 = 0.3`: pass.
- Probability total: `0.34 + 0.08 + 0.46 + 0.09 + 0.03 = 1.000000000`: pass.
- Segment revenue totals: pass.
- Every owner-cash bridge: pass.
- Every operating balance sheet: pass.
- Repeated decimal discount factors and terminal discounting: pass.
- Cash timing remains year-end for periods ending November 9, 2027 through November 9, 2036: pass.
- O5 common-equity floor: pass.

The reproducible calculations are in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261109T234029Z-4cf1/workings/04-refute-recompute.ps1), SHA-256 `728B8F05D8CD00EC263D4F09BDC823FFE33012A98F275C08FF2265C6FA610366`.

## Outcome and partition review

The partition remains mutually exclusive and exhaustive:

1. Test continuously through P10 for the defined creditor or court event. If present, assign O5.
2. Otherwise lock Iridium control at P2.
3. Lock Neutron repeat service at P4.
4. Assign the four possible control/repeat-service combinations to O1–O4.
5. Ambiguous evidence fails the affirmative test.
6. Cross-cutting competitive, macroeconomic, regulatory, cyber, licence, customer and supplier shocks remain inside the assigned branch unless they trigger O5.

Every pair of O1–O4 differs on at least one locked binary condition; O5 overrides them all. No future is left unassigned. AST Blacklift and other competitive launches are conditions within the Neutron operating paths, not an omitted complete outcome.

No probability rationale was contradicted by a new primary source. The SEC filing index and Rocket Lab’s investor-relations news index showed the November 9 Q3 filing and release as the latest company disclosures at **2026-11-09 18:52 CST**; no later-dated primary disclosure was available. ([Rocket Lab SEC filings](https://rocketlabcorp.gcs-web.com/financial-information/sec-filings); [Rocket Lab news](https://investors.rocketlabcorp.com/news-releases))

## Sources and retrieval

All sources below were retrieved on **2026-11-09 by 18:52 CST**.

- **U.S. Department of the Treasury**, “Daily Treasury Par Yield Curve Rates,” November 2026 table, November 9 row and 10-year column: [source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- **Aswath Damodaran, NYU Stern**, “Equity Risk Premiums,” November 1, 2026 adjusted-payout trailing-12-month ERP: [source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **SEC/Rocket Lab**, Form 10-Q for the quarter ended September 30, 2026, filed November 9, 2026; financial statements, Notes 1, 4, 5, 11 and 17, and MD&A: [filing](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm).
- **SEC/Rocket Lab**, 2025 Form 10-K; statements of operations and cash flows and relevant notes: [filing](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm).
- **SEC/Rocket Lab and Iridium**, Form S-4/A; consideration and pro-forma shares pp. 47–52, management forecasts pp. 79–80, termination provisions pp. 127–130: [filing](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm).
- **SEC/Iridium**, Q3 2026 Form 10-Q, particularly debt Note 5 and Aireon acquisition disclosures: [filing](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm).
- **SEC/Iridium**, Q3 2026 earnings release, gross debt and liquidity: [filing](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000053/pressreleaseq32026.htm).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model used the prior-month 4.20% ERP although Damodaran published 4.41% for November 1. Correct `r` is 9.29%. Recommendation: discount every outcome at 9.29%. | Confirmed | Yes | O1 **−$0.107109**; O2 **−$0.099447**; O3 **−$0.021369**; O4 **−$0.023466**; O5 $0; weighted **−$0.056314**, exact |
| R2 | Calculation error | The $1.289m note remains debt while 255,585 conversion shares are also included. Recommendation: remove the shares if the note remains debt. Effect is immaterial. | Confirmed | No | O1 +$0.001145; O2 +$0.002540; O3 +$0.000512; O4 +$0.002127; O5 $0; weighted **+$0.001020**, exact |
| R3 | Assumption | O2/O4 retain the acquisition cash, but the model withheld $3bn in those no-close outcomes. Recommendation: use $4,353.849m no-close excess assets. | Confirmed | Yes | O2 and O4 **+$4.336208** each; O1/O3/O5 $0; weighted **+$0.737155**, exact |
| R4 | Assumption | Lender consent supports retention of existing Iridium debt, not financing 22.144211% of every future investment. The bridge commitment was terminated. Recommendation: keep acquired debt but use baseline 0.416580% marginal `L`. | Confirmed | Yes | O1 **−$0.329806**; O3 **−$0.218561**; O5 $0 after floor; O2/O4 $0; weighted **−$0.212672**, exact |
| R5 | Outside discrepancy | S-4/A estimates 41.259372m merger shares, while policy holds research shares constant. Recommendation: preserve policy but disclose dilution. | Confirmed | No | O1 −$0.174387; O3 −$0.078015; others $0; weighted **−$0.095178**, estimate |
| R6 | Assumption | The direction of Iridium replacement spending is filed, but exact annual capex ratios lack a disclosed design, count or launch schedule. Recommendation: retain only as judgments and preserve P8-ratio sensitivity. | Partly confirmed | No | Cannot compute without a replacement design and cost schedule; P8 hold is not an error estimate |
| R7 | Assumption | P1 revenue matches 33% backlog conversion but the filing’s measurement window differs and no 2027 guidance supports the exact quarterly/segment split. Recommendation: retain as a judgment pending guidance. | Partly confirmed | No | Cannot compute without 2027 guidance or a contract-level recognition schedule |
| R8 | Assumption | O5 assigns zero common recovery without collateral appraisal or waterfall, despite positive modeled P4 operating equity. Recommendation: obtain a recovery analysis. | Unresolved | No | O5 effect **≥$0**, magnitude unknown; weighted effect **≥$0**, magnitude unknown |
| R9 | Assumption | Close-path excess assets use exactly $3bn cash even though the filing says more than $3bn is required. Recommendation: reduce close excess when the closing statement becomes available. | Confirmed | No | O1/O3 effect **< $0**, magnitude unavailable; O5 remains floored; weighted effect negative but uncomputable |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated platform | $3.535468 | **$3.098553** |
| O2 Organic launch prime | $2.637481 | **$6.874242** |
| O3 Network integrator | $1.626126 | **$1.386196** |
| O4 Aerospace retrenchment | $1.442721 | **$5.755463** |
| O5 Financial restructuring | $0.000000 | **$0.000000** |
| **Probability-weighted** | **$2.290921** | **$2.759089** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated platform | 34% | **$3.10** |
| O2 | Organic launch prime | 8% | **$6.87** |
| O3 | Network integrator | 46% | **$1.39** |
| O4 | Aerospace retrenchment | 9% | **$5.76** |
| O5 | Financial restructuring | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$2.76** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 34% → 34% | $3.535468 → $3.428359 |
| R1 | O2 | 8% → 8% | $2.637481 → $2.538034 |
| R1 | O3 | 46% → 46% | $1.626126 → $1.604758 |
| R1 | O4 | 9% → 9% | $1.442721 → $1.419256 |
| R1 | O5 | 3% → 3% | $0.000000 → $0.000000 |
| R1 | Weighted | — | $2.290921 → $2.234606 |
| R3 | O2 | 8% → 8% | $2.538034 → $6.874242 |
| R3 | O4 | 9% → 9% | $1.419256 → $5.755463 |
| R3 | Weighted | — | $2.234606 → $2.971762 |
| R4 | O1 | 34% → 34% | $3.428359 → $3.098553 |
| R4 | O3 | 46% → 46% | $1.604758 → $1.386196 |
| R4 | O5 | 3% → 3% | $0.000000 → $0.000000 |
| R4 | Weighted | — | $2.971762 → **$2.759089** |