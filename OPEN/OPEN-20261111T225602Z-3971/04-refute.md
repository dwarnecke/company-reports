# Refute — Opendoor Technologies Inc. (OPEN)

The independent recomputation found two formula/timing errors, but only one affects the outcome values—and by less than one-tenth of a cent per share. After correction, the probability-weighted scenario value is **$0.435071 per share**, versus **$0.435324** modeled.

No outcome or probability changed. The principal unresolved risks remain the unsupported precision of financing paths, the valuation-date working-capital roll, and undisclosed fee-product economics.

## Findings

### R1 — Pre-fade sensitivity did not hold capex constant

The sensitivity claimed to hold period-5 operating and reinvestment ratios through period 10. Its scenario builder did set capex from the period-5 ratio, but the DCF function then overwrote period-10 capex with the terminal-return solver and again solved terminal capex from `RONIC = r`.

This is a reproduced calculation error in the sensitivity, not in the base DCF. Correctly holding the capex ratio changes the diagnostic as follows:

| ID | Published diagnostic | Capex-formula corrected | After all applied corrections | Cumulative change |
|---|---:|---:|---:|---:|
| A | $1.369484 | $1.545051 | **$1.544524** | **+$0.175040** |
| B | $0.000000 | $0.000000 | **$0.000000** | $0 |
| C | $1.308344 | $1.304578 | **$1.304051** | **−$0.004293** |
| D | $0.000000 | $0.000000 | **$0.000000** | $0 |
| E | $0.000000 | $0.000000 | **$0.000000** | $0 |
| F | $0.000000 | $0.000000 | **$0.000000** | $0 |

The base outcome values are unaffected.

### R2 — Exact financing-share paths are not verifiable

The A path fades financing from `L = 96.562599%` to 20%; D fades to 80%. The direction is supported: Opendoor says its facilities finance inventory, must generally be repaid as homes sell, offer initial senior advances of 75%–90% and mezzanine advances of 95%–100%, and reduce borrowing bases as inventory ages. It does not disclose evidence establishing the model’s exact aggregate percentages. [Opendoor Q3 2026 Form 10-Q, Note 5 and MD&A, lines 975–1,001 and 2,251–2,254](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

The objection is therefore partly confirmed but not sufficient to replace the outcome paths. As a standalone, unapplied sensitivity, using policy-default `L` throughout would produce:

| ID | Modeled value | Default-`L` sensitivity | Signed effect |
|---|---:|---:|---:|
| A | $0.223593 | $0.423272 | **+$0.199679 estimate** |
| D | $0.000000 | $0.000000 | $0 at the floor; unfloored effect −$0.014873 |
| Other IDs | Unchanged | Unchanged | $0 |
| Weighted | $0.435324 | $0.471266 | **+$0.035942 estimate** |

This sensitivity is not included in corrected value.

### R3 — “Process power” was not demonstrated as a moat

Opendoor demonstrated lower marketing and operations cost per acquired home, but neither the filing nor the earnings release shows that rivals cannot reproduce those savings. The underlying software, routines, and approximately 450 nonexclusive trade partners evidence operating capability and a head start, not yet an established process-power barrier. Management itself describes the workflows as systems intended to generate efficiency rather than presenting comparative evidence that competitors have failed to match them. [Opendoor 2025 Form 10-K, Business, lines 399–415](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [Q3 2026 results, lines 17–19 and 32–38](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

Correction:

| Item | Earlier classification | Corrected classification | Where it enters |
|---|---|---|---|
| Integrated acquisition-to-resale workflow | Process power and learning curve moat | **Not a moat — capability claim/head start** | Execution and outcome probability |
| Proprietary transaction, condition, and resale data | Outcome-dependent proprietary-data moat | **Retained** | Underwriting outcome probability; ends at data parity, substitution, regulation, or failure to produce economic benefit |

No valuation changes because every terminal return on new capital was already at or below `r`; no terminal excess return depended on the reclassified item.

### R4 — Controlled Runoff’s stated margin was inconsistent with its DCF

The weigh stage described E as having roughly `(4%)–(8%)` owner-cash margins during runoff. The modeled bridge instead produces:

| Period | Revenue | Owner cash | Owner-cash margin |
|---:|---:|---:|---:|
| 1 | 2,375.0 | (633.9) | **(26.69%)** |
| 2 | 1,575.0 | (490.7) | **(31.16%)** |
| 3 | 911.6 | (360.6) | **(39.56%)** |
| 4 | 466.4 | (252.8) | **(54.20%)** |
| 5 | 207.1 | (183.7) | **(88.71%)** |

The model is the correct side of the contradiction: it restores SBC, interest, fixed cost, debt repayment paired with inventory release, and the shrinking revenue denominator. Outcome E is redefined accordingly; its probability and zero value remain unchanged.

**Resolved by:** final ROAD guidance, 2027 facility renewals, inventory-liquidation results, and whether fee gross profit covers fixed expense by 2028.

### R5 — Valuation-date working-capital roll remains unsupported

The September 30 balance sheet is rolled to November 11 using a judged full-Q4 working-capital investment of $800 million, producing a `(110.906)` million post-balance-sheet owner-cash adjustment. Management disclosed Q4 revenue, adjusted EBITDA, and SBC guideposts, but no working-capital or November 11 balance-sheet amount. [Q3 2026 results, lines 67–88](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

The assumption is prominently labeled but unresolved. No alternative value is applied because there is no primary-source transaction value or interim balance from which to derive a defensible replacement. Its signed effect cannot be computed without inventing that missing input.

### R6 — Fee-product economics remain the largest unquantified assumption

A and B depend on listing, CNML, mortgage, title, and escrow economics that Opendoor does not separately report. The company reports CNML adoption and more than 400% sequential mortgage-origination growth, but not product revenue, attachment, contribution, loss rates, or working-capital requirements. [Q3 2026 results, lines 21–37](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

This is unresolved rather than disproved. A signed effect cannot be computed because no sourced alternative fee revenue or margin exists; imposing an arbitrary haircut would violate the evidence rule.

### R7 — The opening interest-rate objection is rejected

From the September debt table, contractual principal is $3,079 million and annual contractual coupon interest is $163.3384 million, a **5.304917%** blended coupon. The model begins at 5.5%.

That difference is not evidence of an error: carrying value differs from principal because of issuance costs, 59% of asset debt was floating, unused-capacity and upfront fees are additional, and future refinancing is required. The filed facilities ranged from 3.75% to 12.50%. [Opendoor Q3 2026 Form 10-Q, Note 5, lines 886–981, and interest-rate risk, lines 2,497–2,503](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

No change is applied; signed effect is $0.

### R8 — Remaining-Q4 tax was omitted from period 1

The valuation-date roll assumes $1 million of cash tax for full Q4. It allocates 41/92 to the elapsed September 30–November 11 period, but period 1 used zero tax and omitted the remaining 51/92:

- Omitted future cash tax: `1 × 51 / 92 = $0.554347826 million`.
- Present value: `0.554347826 / 1.0939 = $0.506762799 million`.
- Gross effect: `−0.506762799 / 961.776919 = −$0.000526903 per share`.

This reproduced timing error is applied to every outcome. A–C decline by $0.000526903 each; D–F remain zero because the equity floor binds. Weighted effect is **−$0.000252913 per share**.

The reconstruction also confirms that period 1 was entered as a twelve-month outcome total rather than built explicitly from quarterly components. The corrected disclosure is:

| Component | Remaining Q4 slice |
|---|---:|
| Revenue floor | 571.200 |
| Adjusted EBITDA midpoint | (42.962) |
| Capex estimate | 2.217 |
| D&A estimate | 4.435 |
| Cash-tax estimate | 0.554 |

| ID | Implied subsequent revenue | Implied subsequent adjusted EBITDA | Capex | D&A | Cash tax |
|---|---:|---:|---:|---:|---:|
| A | 2,903.8 | (110.8) | 15.8 | 20.6 | 0 |
| B | 4,028.8 | (49.5) | 17.8 | 22.6 | 0 |
| C | 4,383.8 | (6.4) | 19.8 | 23.6 | 0 |
| D | 3,623.8 | (125.4) | 15.8 | 22.6 | 0 |
| E | 1,803.8 | (199.5) | 7.8 | 20.6 | 0 |
| F | 1,203.8 | (236.5) | 2.8 | 15.6 | 0 |

The subsequent amounts are implied model residuals, not company guidance.

## Corrections and independent verification

**Constants:** `r = 9.39% = 4.98% Treasury 10-year par yield on November 10, 2026 + 4.41% Damodaran implied U.S. ERP on November 1, 2026`; valuation date November 11, 2026; diluted shares 961.776919 million; excess assets $483 million; `L = 3,062 / (3,062 + 592 − 483) = 96.562599%`; schedules are USD millions except per-share figures. The rate inputs reproduce from the [Treasury Daily Par Yield Curve, table and November 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran ERP update, line 13](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

### TTM baseline

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 4,371 | 2,625 | 3,635 | **3,361** |
| Net income attributable to common | (1,300) | (553) | (204) | **(1,649)** |
| D&A | 44 | 24 | 33 | **35** |
| Capex | 12 | 13 | 9 | **16** |
| Working-capital investment | (1,155) | 1,697 | (1,045) | **1,587** |

The figures reproduce from the [2025 Form 10-K cash-flow statement, lines 2,803–2,868](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) and [Q3 2026 Form 10-Q statements of operations and cash flows, lines 250–285 and 503–569](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

Raw owner cash also reproduces:

`(1,649) + 35 − 16 − 1,587 − 15 + 358 = $(2,874) million`.

SBC remains inside net income and is not added back.

### Period-1 checks

Q3 annualized revenue is `$1,022 × 4 = $4,088 million`. Q4 guidance implies an annualized floor of `$736 × 1.40 × 4 = $4,121.6 million`. Q3 adjusted EBITDA margin was `(3.0%)`; the Q4 midpoint implies `(7.52%)`. [Opendoor Q3 2026 results, lines 50–86 and 140–155](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

| ID | P1 revenue | Vs. Q3 run rate | Vs. Q4 floor | P1 adj. EBITDA margin | Capex | D&A | Corrected cash tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 3,475 | (15.0%) | (15.7%) | (4.42%) | 18 | 25 | 0.554 |
| B | 4,600 | +12.5% | +11.6% | (2.01%) | 20 | 27 | 0.554 |
| C | 4,955 | +21.2% | +20.2% | (1.00%) | 22 | 28 | 0.554 |
| D | 4,195 | +2.6% | +1.8% | (4.01%) | 18 | 27 | 0.554 |
| E | 2,375 | (41.9%) | (42.4%) | (10.21%) | 10 | 25 | 0.554 |
| F | 1,775 | (56.6%) | (56.9%) | (15.75%) | 5 | 20 | 0.554 |

The large B/C deviations are conditions of their successful mechanisms, while E/F explicitly assume contraction or distress. No primary source contradicts those conditional paths.

### DCF and balance-sheet tests

A separately implemented decimal DCF reproduced all six modeled values before corrections to twelve decimal places. Across all 60 rows:

- Owner cash equaled `NI + D&A − capex − WC investment − other reinvestment + net borrowing`.
- Invested capital equaled working capital plus net fixed assets.
- Operating equity equaled invested capital less debt.
- Invested-capital and debt rolls had zero residual.
- Probabilities summed exactly to `1.00`.
- Every discount factor was constructed by repeated decimal multiplication.
- Terminal returns on new capital remained at or below `r`: A 9.390%, B 9.064%, C 9.390%, and D 3.423%. The balance-sheet incremental returns were 9.161%, 8.843%, 9.161%, and 3.339%, respectively.

No return above `r` depends on a moat. The corrected process-power classification therefore has no valuation effect.

### Outcome and probability challenge

The tails remain non-overlapping:

- A is a fee-led transition.
- B retains an integrated principal/fee model.
- C is principal-underwriting success.
- D survives without durable economics.
- E is an orderly non-default runoff.
- F requires default, restructuring, or liquidation.

Housing, ROAD Act treatment, funding conditions, and cyber or macro shocks remain conditions within outcomes rather than separate overlapping outcomes. No sourced omitted alternative or defective probability rationale was found. Probabilities therefore remain 18%, 20%, 10%, 26%, 18%, and 8%.

EDGAR was rechecked through 17:53 CT on November 11, 2026. The latest issuer filing remained the November 5 Q3 results 8-K and 10-Q; no post-valuation filing required an outcome change. [SEC, Opendoor November 5, 2026 filing index](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/0001801169-26-000027-index.html).

## Source and reproducibility record

All online sources below were reverified on **November 11, 2026 at 17:53 CT**.

| Publisher and source | Precise locator |
|---|---|
| SEC / Opendoor, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | Cover lines 43–65; financial statements 176–285 and 503–569; cash/investments 775–830; debt 886–1,001 and 2,251–2,254; SBC 1,438–1,466; market risk 2,497–2,503 |
| SEC / Opendoor, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) | Business lines 399–415; cash-flow statement 2,803–2,868 |
| SEC / Opendoor, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm) | Highlights 11–38; guidance 67–100; quarterly metrics 140–155 |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | Table lines 562–568; November 10 row line 784 |
| Aswath Damodaran, [Implied ERP update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) | Line 13 |
| SEC, [November 5 filing index](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/0001801169-26-000027-index.html) | Filing date and documents, lines 3–43 |

The calculation file is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261111T225602Z-3971/workings/04-refute-recompute.ps1), SHA-256 `0A428802F6D7B8761BE840AA509B95576AA8284684211DACE450EB468408E730`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The pre-fade sensitivity overwrote its held capex ratio in period 10 and the terminal year. Correct it by retaining the period-5 capex/revenue ratio throughout the sensitivity. | Confirmed | Yes | Base A–F and weighted: **$0.00 exact**. Diagnostic: A **+$0.175040**, C **−$0.004293**, B/D/E/F $0. |
| R2 | Assumption | A and D financing-share directions are supported by inventory collateral and filed advance rates, but their exact paths are not disclosed. Retain as labeled judgments pending facility/product-level evidence; do not replace them with another unsupported path. | Partly confirmed | No | Standalone default-`L` sensitivity: A **+$0.199679 estimate**; D $0 at floor, unfloored −$0.014873; weighted **+$0.035942 estimate**; other IDs $0. |
| R3 | Assumption | Cost declines show capability but not an imitation barrier rivals lack. Reclassify integrated workflow from process-power moat to capability claim/head start. | Confirmed | Yes | A–F and weighted: **$0.00 exact**, because no terminal return exceeds `r`. |
| R4 | Assumption | E’s stated `(4%)–(8%)` owner-cash margin contradicts its reproduced bridge, which ranges from `(26.69%)` to `(88.71%)` in periods 1–5. Use the model bridge in the outcome definition. | Confirmed | Yes | E and weighted: **$0.00 exact**; value was already floored at zero. |
| R5 | Assumption | The $800 million full-Q4 working-capital investment and `(110.906)` million timing adjustment lack a November 11 balance-sheet or cash-flow disclosure. Retain only as a labeled judgment. | Unresolved | No | Cannot compute a signed effect without inventing the missing interim working-capital input. |
| R6 | Assumption | Fee-product revenue, margins, loss rates, and capital needs remain undisclosed. Retain A/B assumptions as judgments rather than sourced facts. | Unresolved | No | Cannot compute a signed effect because no sourced product-level alternative exists. |
| R7 | Assumption | Filed contractual blended coupon is 5.304917% versus the model’s 5.5%, but fees, floating resets, and refinancing make the objection non-comparable. Retain 5.5%. | Rejected | No | A–F and weighted: **$0.00**. |
| R8 | Calculation error | The model allocated 41/92 of its $1 million full-Q4 tax estimate to elapsed cash flow but omitted the future 51/92 from period 1. Add $0.554348 million to P1 cash tax. | Confirmed | Yes | A/B/C **−$0.000526903 exact each**; D/E/F $0 at floor; weighted **−$0.000252913 exact**. |

## Workings

| Outcome | Modeled value | Independently recomputed and corrected value |
|---|---:|---:|
| A — Fee Platform | $0.223593 | **$0.223066** |
| B — Integrated Hybrid | $0.706442 | **$0.705915** |
| C — Underwriting Scale | $2.537890 | **$2.537363** |
| D — Marginal Survivor | $0.000000 | **$0.000000** |
| E — Controlled Runoff | $0.000000 | **$0.000000** |
| F — Restructuring | $0.000000 | **$0.000000** |
| **Probability-weighted** | **$0.435324** | **$0.435071** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A–F | Unchanged | Unchanged; sensitivity diagnostic only |
| R3 | A–F | Unchanged | Unchanged; moat classification only |
| R4 | E | 18% → 18% | $0.000000 → $0.000000 |
| R8 | A | 18% → 18% | $0.223593 → **$0.223066** |
| R8 | B | 20% → 20% | $0.706442 → **$0.705915** |
| R8 | C | 10% → 10% | $2.537890 → **$2.537363** |
| R8 | D–F | Unchanged | $0.000000 → $0.000000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Fee Platform | 18% | **$0.223066** |
| B | Integrated Hybrid | 20% | **$0.705915** |
| C | Underwriting Scale | 10% | **$2.537363** |
| D | Marginal Survivor | 26% | **$0.000000** |
| E | Controlled Runoff | 18% | **$0.000000** |
| F | Restructuring | 8% | **$0.000000** |
|  | **Probability-weighted scenario value** | **100%** | **$0.435071** |