# Adobe Inc. (ADBE) — refute-stage report

The corrected probability-weighted scenario value is **$351.99 per share**, down from **$354.24**. Four applied valuation findings account for the **$2.25/share** reduction. Outcomes and probabilities remain unchanged.

All amounts are USD millions except shares, per-share values, and percentages. Sourced facts, derived amounts, and judgments are identified below. Primary sources were rechecked November 9, 2026, approximately 16:24–16:32 CST.

## Findings

### R1 — the hurdle rate used an obsolete same-day Treasury observation

The model said November 6 was the newest available Treasury date. Treasury now publishes an official November 9 row showing a **4.88%** nominal 10-year par yield, versus the model’s 4.86%. Damodaran’s November 1 trailing-12-month adjusted-payout ERP remains **4.41%**. Therefore:

\[
r=0.0488+0.0441=\mathbf{0.0929}
\]

This lowers the weighted value by **$0.981/share**. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” table header and 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, “Equity Risk Premiums,” November 1, 2026 line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

### R2 — Topaz cash was removed without adding the acquired operating asset

The model correctly reduced excess assets by the approximately $340 million Topaz cash consideration, but opening invested capital still subtracted the pre-acquisition excess-cash balance. At closing, cash is exchanged for acquired operating net assets and goodwill; absent a financing or closing-loss adjustment, equity and debt do not fall by $340 million.

Correct opening invested capital is therefore:

\[
11{,}764+6{,}363-2{,}299=\mathbf{15{,}828}
\]

not $15,488 million, and:

\[
L=6{,}363/15{,}828=\mathbf{40.20090978\%}
\]

not 41.08341942%. This lowers weighted value by **$0.571/share** because the permitted debt-funded share of reinvestment is smaller. Adobe’s filing described approximately $340 million of primarily cash consideration, and Adobe subsequently confirmed completion. [Adobe Q3 FY2026 Form 10-Q, balance sheet p. 3 and Note 13, “Acquisitions”](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [Adobe, “Adobe completes acquisition of Topaz Labs,” September 23, 2026](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs).

### R3 — explicit-period reinvestment silently redefined the outcomes

The weigh-stage outcome definitions specified approximately:

- A: 1.5% of revenue.
- B: 1.0%.
- C and D: 0.5%.
- E: acquisition reinvestment stops.

The model instead used A at 0.6%–1.2%, B at 0.4%–0.7%, C/D at 0.3%, and E at 0.2%. No new sourced evidence supported this favorable redefinition. The correction restores the outcome definitions throughout P1–P10; terminal reinvestment continues to be determined separately from terminal growth and RONIC. See the prior [weigh-stage outcome table](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261109T213915Z-e7fc/02-weigh.md:254) and the inconsistent [model inputs](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261109T213915Z-e7fc/workings/03-model-dcf.ps1:78).

This estimated correction lowers weighted value by **$1.977/share**.

### R4 — period 1 was not actually assembled from future components

The model applied a full-year growth rate to TTM customer-group revenue, then described $1.350 billion of that result as a guided-quarter stub. The stub was not an input to the calculation.

Adobe’s Q4 guidance midpoints are $6.825 billion total revenue, $4.680 billion Creativity & Marketing Professionals subscription revenue, and $1.940 billion Business Professionals & Consumers subscription revenue. [Adobe, Q3 FY2026 Exhibit 99.1, “Fourth Quarter Fiscal Year 2026 Targets”](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).

The correction constructs each P1 customer-group amount as:

\[
\text{Q4 midpoint}\times18/91+
\text{Q4 midpoint}\times4\times347/365\times(1+\text{annual path change}/2)
\]

The one-half growth factor is a labeled interpolation judgment: it approximates growth accumulating through the 347-day portion rather than applying the full annual change on its first day. This estimated correction raises weighted value by **$1.282/share** because it lowers A but raises the impaired-outcome starting points.

### R5 — TTM SBC was transcribed incorrectly

Nine-month FY2026 SBC is **$1,582 million**, not $1,584 million. Correct TTM SBC is:

\[
1{,}942+1{,}582-1{,}453=\mathbf{2{,}071}
\]

This has **no valuation effect** because SBC remains expensed in net income and was never added back. [Adobe FY2025 Form 10-K, cash-flow statement and Note 11](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [Adobe Q3 FY2026 Form 10-Q, cash-flow statement p. 8](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

### R6 — terminal reinvestment remains an unresolved discontinuity

Corrected P10 explicit other reinvestment versus terminal-year other reinvestment is:

| Outcome | P10 | Terminal year |
|---|---:|---:|
| A | 944 | 7,191 |
| B | 490 | 5,328 |
| C | 161 | 2,648 |
| D | 177 | 3,060 |
| E | 0 | 1,075 |

The terminal amounts conservatively prevent unsupported excess returns, but no filing identifies operating investments of these sizes and the amounts are not faded into the explicit schedule. Replacing them requires new acquisition, model-right, infrastructure, or customer-acquisition assumptions that cannot be established from disclosed data. The objection is unresolved and not applied.

### R7 — the competitive-advantage classification withstands challenge

No evidence supports upgrading brand, PDF ubiquity, Firefly product merit, partnerships, installed base, margins, scale, or AI demand into structural moats. A and B rely on the previously classified outcome-dependent workflow switching costs; C–E expressly model their erosion. Terminal RONIC is 9.29% for A–D and 7.00% for E, so no outcome perpetuates returns above the hurdle after P10.

No moat reclassification or valuation adjustment is warranted.

### R8 — the partition is valid, but some tests are assumed rather than forecast

The partition remains mutually exclusive and exhaustive:

1. Solvency failure is tested first.
2. Professional and document structural-decline flags are tested.
3. A is assigned only where neither decline flag exists and the AI test passes.
4. B receives the residual.

However, the schedules hard-code causal substitution flags by outcome ID. Incremental paid-AI economics and Adobe’s retention of the paid customer relationship are stated narratively, not forecast as observable variables. This is a genuine implementation weakness, but it does not establish that any outcome or probability is wrong. Its value effect cannot be calculated without new disclosure or defined proxies.

### R9 — the claimed balance-sheet RONIC check was circular

Each reported balance did satisfy:

\[
\text{debt}+\text{operating equity}=\text{invested capital}
\]

But this is a capital identity, not a line-item operating balance sheet. Moreover, terminal net investment was set as `NOPAT × g / assumed RONIC`; subsequently dividing the change in NOPAT by that investment necessarily reproduces the assumed RONIC. It was not an independent balance-sheet validation.

The description is corrected. The arithmetic valuation effect is zero, but a genuinely independent asset-and-liability roll-forward cannot be reconstructed from Adobe’s public customer-group disclosures.

### R10 — the failure-path recovery remains a judgment

F’s $2 billion and $1 billion owner contributions and zero common recovery are labeled judgments, not filing-derived values. Current evidence—$7.646 billion of nine-month operating cash flow and an undrawn $1.5 billion revolver—strongly contradicts near-term distress, but the outcome specifically represents a catastrophic path. There is no primary evidence for a superior representative recovery assumption, so it remains unchanged. [Adobe Q3 FY2026 Form 10-Q, cash flows p. 8, Note 14 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

## Corrected constants and baseline

`r = 9.2900% = 4.8800% U.S. Treasury nominal 10-year par yield (2026-11-09) + 4.4100% Damodaran implied U.S. ERP (2026-11-01); valuation date 2026-11-09; diluted shares 389.7m; excess assets $2,299m; L = $6,363m / $15,828m = 40.20090978%; schedules in USD millions except per-share amounts, percentages, and shares.`

### Independently recomputed TTM baseline

| Line | FY2025 | 9M FY2026 | 9M FY2025 | Correct TTM |
|---|---:|---:|---:|---:|
| Revenue | 23,769 | 19,776 | 17,575 | **25,970** |
| Net income | 7,130 | 5,428 | 5,274 | **7,284** |
| D&A | 818 | 582 | 634 | **766** |
| Capex | 179 | 180 | 145 | **214** |
| Working-capital investment | (605) | 274 | 136 | **(467)** |
| SBC expense | 1,942 | 1,582 | 1,453 | **2,071** |
| Net borrowing | 497 | 243 | 497 | **243** |
| Acquisition cash reinvestment | 17 | 1,560 | 17 | **1,560** |

The filing inputs are from Adobe’s [FY2025 10-K, consolidated statements of income and cash flows](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) and [Q3 FY2026 10-Q, pp. 4 and 8](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

The unnormalized owner-cash bridge remains:

\[
7{,}284+766-214-(-467)+243=\mathbf{8{,}546}
\]

After the $1,560 million TTM acquisition cash outflow:

\[
8{,}546-1{,}560=\mathbf{6{,}986}
\]

## Correction waterfall

Each column incorporates the correction immediately to its left.

| Outcome | Modeled | R1 rate | R2 Topaz/`L` | R3 reinvestment | R4 P1 construction |
|---|---:|---:|---:|---:|---:|
| A | 496.58 | 495.13 | 494.23 | 490.92 | **486.79** |
| B | 371.23 | 370.20 | 369.59 | 367.51 | **369.83** |
| C | 205.72 | 205.22 | 205.00 | 204.25 | **208.83** |
| D | 234.19 | 233.61 | 233.34 | 232.55 | **238.41** |
| E | 94.26 | 94.08 | 94.08 | 94.64 | **99.91** |
| F | 0.00 | 0.00 | 0.00 | 0.00 | **0.00** |
| **Weighted** | **354.24** | **353.25** | **352.68** | **350.71** | **351.99** |

## Corrected period 1

Q3 annualized run rates are $27,040 million revenue, 34.8% adjusted GAAP operating margin excluding identified one-offs, $340 million capex, $860 million D&A, and a 22.5% tax rate. Adobe’s Q4 guidance is $6.80–$6.85 billion revenue, 34% GAAP operating margin and a 22% tax rate. [Adobe Q3 FY2026 Exhibit 99.1, financial targets and GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).

| Outcome | Revenue | Operating margin | Capex | D&A | Tax rate |
|---|---:|---:|---:|---:|---:|
| A | 28,924.81 | 35.5% | 347.10 | 867.74 | 22.5% |
| B | 28,502.51 | 35.2% | 285.03 | 855.08 | 22.5% |
| C | 28,001.60 | 33.0% | 280.02 | 840.05 | 22.5% |
| D | 27,936.57 | 34.0% | 279.37 | 838.10 | 22.5% |
| E | 27,284.21 | 28.0% | 245.56 | 873.09 | 22.5% |
| F | 18,000 judgment | (10.0%) | 180 | 800 | 0.0% |

A–E revenue is within 10% of the Q3 annualized run rate. B–E capex is more than 10% below the run rate because their 0.8%–1.0% revenue assumptions remain near Adobe’s 0.75% FY2025 and 0.82% TTM ratios. E’s margin difference is part of its dual-displacement mechanism; F is a restructuring path rather than a continuation of guidance.

### Corrected P1 owner-cash bridges

| ID | Net income | + D&A | − Capex | − WC investment | − Other reinvest. | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 7,750.82 | 867.74 | (347.10) | +295.48 | (433.87) | (153.67) | **7,979.41** |
| B | 7,568.37 | 855.08 | (285.03) | +253.25 | (285.03) | (216.39) | **7,890.25** |
| C | 6,954.29 | 840.05 | (280.02) | +203.16 | (140.01) | (250.53) | **7,326.95** |
| D | 7,154.17 | 838.10 | (279.37) | +196.66 | (139.68) | (247.52) | **7,522.36** |
| E | 5,713.56 | 873.09 | (245.56) | +131.42 | — | (305.11) | **6,167.41** |

## Corrected operating checkpoints

| ID | P1 revenue / owner cash | P5 revenue / owner cash margin | P10 revenue / owner cash margin | P10 IC / debt |
|---|---:|---:|---:|---:|
| A | 28,924.81 / 7,979.41 | 45,124.15 / 30.49% | 62,902.47 / 30.42% | 13,359.18 / 5,370.51 |
| B | 28,502.51 / 7,890.25 | 38,623.97 / 29.04% | 49,010.59 / 28.11% | 11,288.62 / 4,538.13 |
| C | 28,001.60 / 7,326.95 | 28,708.10 / 21.03% | 32,271.05 / 22.82% | 10,741.50 / 4,318.18 |
| D | 27,936.57 / 7,522.36 | 30,576.53 / 22.66% | 35,493.86 / 24.42% | 10,301.79 / 4,141.41 |
| E | 27,284.21 / 6,167.41 | 21,891.28 / 12.26% | 21,464.49 / 14.90% | 9,626.63 / 3,869.99 |

The weigh-stage A and B owner-cash-margin shorthand was too high once the complete bridge was applied. The model was right not to force those earlier margin targets; the error was the inconsistent reinvestment input, not the bridge.

## Terminal and valuation checks

| ID | Terminal revenue | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Terminal owner cash | RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 64,789.54 | 1,619.74 | 842.26 | (188.71) | 7,191.29 | 6,225.11 | 2,502.55 | 15,926.08 | 9.29% |
| B | 50,480.91 | 1,362.98 | 605.77 | (147.03) | 5,328.02 | 4,423.77 | 1,778.40 | 11,289.82 | 9.29% |
| C | 33,077.83 | 992.33 | 363.86 | (80.68) | 2,648.37 | 1,939.22 | 779.58 | 6,060.40 | 9.29% |
| D | 36,381.20 | 1,091.44 | 400.19 | (88.73) | 3,059.95 | 2,279.97 | 916.57 | 7,161.35 | 9.29% |
| E | 21,679.14 | 802.13 | 173.43 | (21.46) | 1,075.16 | 425.00 | 170.85 | 2,601.59 | 7.00% |

| ID | Explicit PV | Terminal PV | Excess assets | Equity value | Per share | No net borrowing | P5 ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 83,255.96 | 104,148.72 | 2,299 | 189,703.68 | **486.79** | 445.64 | 533.47 |
| B | 67,994.60 | 73,829.90 | 2,299 | 144,123.50 | **369.83** | 341.38 | 401.18 |
| C | 42,367.22 | 36,713.60 | 2,299 | 81,379.82 | **208.83** | 198.33 | 193.22 |
| D | 47,226.99 | 43,383.10 | 2,299 | 92,909.09 | **238.41** | 225.91 | 223.70 |
| E | 23,729.12 | 12,908.62 | 2,299 | 38,936.74 | **99.91** | 99.98 | 85.62 |
| F | (2,667 approximately) | — | — | Negative unfloored | **0.00 floored** | 0.00 | N/A |

The P5-ratio sensitivity confirms that the explicit fade remains material: +$46.67 for A, +$31.35 for B, −$15.60 for C, −$14.71 for D, and −$14.30 for E.

## Partition audit

| Outcome | Solvency | Professional flag | Document flag | AI test | Assignment |
|---|---:|---:|---:|---:|---|
| A | 0 | 0 | 0 | Pass at P5 and P10 | A |
| B | 0 | 0 | 0 | Fail | B residual |
| C | 0 | Trigger P4; below peak P10 | 0 | Not reached | C |
| D | 0 | 0 | Trigger P4; below peak P10 | Not reached | D |
| E | 0 | Trigger P3; below peak P10 | Trigger P3; below peak P10 | Not reached | E |
| F | Triggered under restructuring mechanism | Not reached | Not reached | Not reached | F |

Every pair remains separated by the first applicable test, and B still captures every non-solvency future with neither franchise failure that fails the complete A test. Probabilities continue to sum to exactly **1.000000000**.

The complete decimal recomputation, including all P1–P10 schedules and balance identities, is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261109T213915Z-e7fc/workings/04-refute-recompute.ps1), SHA-256 `B9CB9969CF447E07DA8854EF87698984873248861618BA33FDBB74F09CF890A9`. It passed the required `100 + 25 − 10 = 115` arithmetic test.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Treasury’s official 11/09 row is 4.88%, making `r` 9.29%, not 9.27%. | Confirmed | Yes | Exact: A −1.450; B −1.027; C −0.499; D −0.585; E −0.175; F 0; weighted −0.981 |
| R2 | Calculation error | Topaz cash was removed from excess assets but the acquired operating asset was omitted from invested capital. Correct IC is $15,828m and `L` is 40.20090978%. | Confirmed | Yes | Exact: A −0.895; B −0.611; C −0.222; D −0.264; E −0.004; F 0; weighted −0.571 |
| R3 | Assumption | Explicit other reinvestment contradicted the defined outcomes without new evidence; restore A 1.5%, B 1.0%, C/D 0.5%, E 0%. | Confirmed | Yes | Estimate: A −3.318; B −2.086; C −0.749; D −0.787; E +0.562; F 0; weighted −1.977 |
| R4 | Assumption | P1 was not constructed from the guided-quarter stub. Rebuild from Q4 group guidance plus the following 347 days. | Confirmed | Yes | Estimate: A −4.121; B +2.326; C +4.574; D +5.858; E +5.276; F 0; weighted +1.282 |
| R5 | Calculation error | Nine-month FY2026 SBC is $1,582m; TTM SBC is $2,071m. | Confirmed | Yes | A–F and weighted: $0; SBC is expensed and not added back |
| R6 | Assumption | Terminal other reinvestment jumps materially without an identified operating driver or explicit fade. | Unresolved | No | A–E and weighted cannot be computed without a replacement reinvestment path; F unaffected |
| R7 | Assumption | Challenge to moat classification: no evidence supports an upgrade or shows unsupported terminal excess returns. | Rejected | No | A–F and weighted: $0 |
| R8 | Assumption | Partition design is complete, but causal substitution, paid-AI incrementality and customer-relationship tests are partly hard-coded or narrative. | Partly confirmed | No | Cannot compute without observable proxies and revised representative paths |
| R9 | Assumption | “Balance-sheet RONIC” was circular and the balance sheet was only a debt-plus-equity identity. | Confirmed | Yes, to the stated check | $0 for withdrawing the independence claim; effect of a missing line-item balance sheet cannot be computed |
| R10 | Assumption | F’s owner contributions and zero recovery remain unsupported judgments, but no primary evidence establishes a better catastrophic-path recovery. | Unresolved | No | A–E $0; F and weighted effect cannot be computed |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A | $496.58 | **$486.79** |
| B | $371.23 | **$369.83** |
| C | $205.72 | **$208.83** |
| D | $234.19 | **$238.41** |
| E | $94.26 | **$99.91** |
| F | $0.00 | **$0.00** |
| **Weighted** | **$354.24** | **$351.99** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | AI Platform | 0.270 | **$486.79** |
| B | Workflow Franchise | 0.460 | **$369.83** |
| C | Professional Erosion | 0.150 | **$208.83** |
| D | Document Displacement | 0.055 | **$238.41** |
| E | Dual Displacement | 0.060 | **$99.91** |
| F | Solvency Failure | 0.005 | **$0.00** |
|  | **Probability-weighted scenario value** | **1.000000000** | **$351.99** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.270 → 0.270 | $496.58 → $495.13 |
| R1 | B | 0.460 → 0.460 | $371.23 → $370.20 |
| R1 | C | 0.150 → 0.150 | $205.72 → $205.22 |
| R1 | D | 0.055 → 0.055 | $234.19 → $233.61 |
| R1 | E | 0.060 → 0.060 | $94.26 → $94.08 |
| R1 | F | 0.005 → 0.005 | $0.00 → $0.00 |
| R2 | A | 0.270 → 0.270 | $495.13 → $494.23 |
| R2 | B | 0.460 → 0.460 | $370.20 → $369.59 |
| R2 | C | 0.150 → 0.150 | $205.22 → $205.00 |
| R2 | D | 0.055 → 0.055 | $233.61 → $233.34 |
| R2 | E | 0.060 → 0.060 | $94.08 → $94.08 |
| R2 | F | 0.005 → 0.005 | $0.00 → $0.00 |
| R3 | A | 0.270 → 0.270 | $494.23 → $490.92 |
| R3 | B | 0.460 → 0.460 | $369.59 → $367.51 |
| R3 | C | 0.150 → 0.150 | $205.00 → $204.25 |
| R3 | D | 0.055 → 0.055 | $233.34 → $232.55 |
| R3 | E | 0.060 → 0.060 | $94.08 → $94.64 |
| R3 | F | 0.005 → 0.005 | $0.00 → $0.00 |
| R4 | A | 0.270 → 0.270 | $490.92 → **$486.79** |
| R4 | B | 0.460 → 0.460 | $367.51 → **$369.83** |
| R4 | C | 0.150 → 0.150 | $204.25 → **$208.83** |
| R4 | D | 0.055 → 0.055 | $232.55 → **$238.41** |
| R4 | E | 0.060 → 0.060 | $94.64 → **$99.91** |
| R4 | F | 0.005 → 0.005 | $0.00 → **$0.00** |
| R5 | A–F | Unchanged | No valuation change; corrected TTM SBC only |
| R9 | A–F | Unchanged | No valuation change; corrected characterization of the RONIC check |