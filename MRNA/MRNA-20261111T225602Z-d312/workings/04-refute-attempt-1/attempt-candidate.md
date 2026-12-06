# Refute — Moderna, Inc. (MRNA)

Valuation date: November 11, 2026. Retrieval time for cited web sources: November 11, 2026, approximately 17:35 CST.

## Findings

The independent reconstruction reproduced every originally reported outcome value, so the errors are not transcription mistakes between the model script and the report. They arise inside the model.

The material corrections are:

1. The model treated working-capital investment as a percentage of total revenue every year instead of the change in required working capital. This overstated investment after period 5 in O1 and O2.
2. Terminal net investment did not equal terminal growth multiplied by opening invested capital. Consequently, the two disclosed terminal return-on-capital calculations contradicted one another.
3. After correcting those errors, O1 produced a 9.95% terminal return on new capital, above the 9.39% hurdle, despite the research identifying no structural moat extending beyond period 10. Its terminal net margin must fall from 3.00% to 2.6568% to make the return 9.39%.
4. O5 used the wrong valuation mechanism for a creditor resolution and included an unsupported $1.6 billion priority-claim assumption. A direct creditor waterfall still leaves common equity at zero, so its central value does not change.
5. The no-net-borrowing sensitivity held net margin fixed. That made operating costs change merely because financing changed. Holding operating performance fixed and recalculating interest and common income materially changes the sensitivity, though not the central values.
6. Executed local-manufacturing and supply arrangements were improperly classified as a distribution moat. They provide revenue visibility and government relationships, but the cited documents establish neither exclusive access nor minimum volumes that competitors cannot obtain. Reclassification does not alter value because corrected terminal returns do not exceed the hurdle.
7. Three important uncertainties remain unapplied: the estimated post-quarter excess-cash stub, O1 financing beyond committed capacity, and the unsupported timing and size of O1’s early therapeutic revenue.

The corrected probability-weighted scenario value is **$13.27 per share**, versus **$13.10** originally.

## Independent checks

### Trailing-twelve-month baseline

All amounts are $ millions. Parentheses denote losses or negative investment.

| Line | FY2025 | Nine months 2026 | Nine months 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 1,944 | 1,847 | 1,266 | 2,525 |
| Net income attributable to common | (2,822) | (1,963) | (1,996) | (2,789) |
| D&A | 215 | 190 | 148 | 257 |
| Capital expenditure | 192 | 146 | 153 | 185 |
| Working-capital investment | (233) | 1,279 | 1,326 | (280) |
| SBC | 483 | 351 | 370 | 464 |
| Other identified reinvestment | 10 | 74 | 10 | 74 |

These are sourced facts from Moderna’s FY2025 financial statements and the latest interim statements; the TTM figures are derived as FY2025 plus 2026 YTD less 2025 YTD. See Moderna, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), Consolidated Statements of Operations and Cash Flows, and [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000082/mrna-20260930.htm), Consolidated Statements of Operations, pp. 8–9, and Cash Flows, pp. 12–13.

The owner-cash bridge independently reproduces the research result:

\[
-2{,}789+257-185-(-280)-74=-2{,}511
\]

Adding the $3,600 million modeled net borrowing gives $1,089 million. These are derived amounts. SBC remains expensed in net income and is not added back.

### Constants and mechanical controls

- Treasury 10-year nominal par yield: **4.98%**, November 10, 2026, sourced fact from the U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026), November 10 row, 10-year column.
- Damodaran trailing-12-month adjusted-payout implied ERP: **4.41%**, November 1, 2026, sourced fact from NYU Stern, [Implied Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/implpr.html), monthly 2026 table.
- Equity hurdle: **9.39% = 4.98% + 4.41%**, derived without intermediate rounding.
- Probabilities: **1.000000000**, derived.
- Opening operating invested capital: **$4,910 million**, derived from the modeled operating balance sheet.
- Debt: **$3,549 million**, sourced carrying amount at September 30, 2026.
- Debt share \(L\): **72.2810591% = 3,549 / 4,910**, derived.
- Diluted shares: **428.620975 million**, sourced/derived as in research and held constant.
- Excess assets: **$5,577.2609 million**, including the separately identified $102.2609 million valuation-date stub discussed in R8.

The September 30 balance sheet reports $4.528 billion cash and equivalents, $0.947 billion marketable securities and $3.549 billion convertible senior notes. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000082/mrna-20260930.htm), Consolidated Balance Sheets, pp. 8–9.

Repeated-decimal discount factors, all scenario probabilities, the owner-cash identities, and the corrected operating balance-sheet identities were tested in the calculation script. Each corrected period satisfies:

- invested capital = operating working capital + other operating capital;
- invested capital = debt + common operating capital; and
- owner cash flow = common net income − net investment + net borrowing.

### Period 1 and timing

No period-1 correction was supported. The period-1 schedules still reproduce the cited respiratory-sales range, 2026 expense guidance, modeled therapeutic conditions, and latest-quarter run rates. The $68 million Q3 D&A increment annualizes to $272 million, close enough to the modeled $263 million that it does not establish an error.

The latest source before the valuation cutoff was the November 6, 2026 Q3 filing and release. Because the valuation date is also the current date, there is no later filing interval to incorporate. The November 12 Analyst Day falls after the valuation date and was not used.

## Corrections

### 1. Working-capital roll-forward

At period 5, the model has established outcome-specific operating working capital. Thereafter, the flow must be the change required to preserve the chosen working-capital/revenue relationship—not the full relationship multiplied by each year’s revenue.

| Outcome | Period | Original WC investment | Corrected WC investment | Corrected ending NWC | Corrected ending invested capital |
|---|---:|---:|---:|---:|---:|
| O1 | 6 | 178.0 | 77.6 | 767.4 | 5,846.8 |
| O1 | 7 | 190.0 | 51.7 | 819.1 | 6,022.1 |
| O1 | 8 | 198.0 | 34.5 | 853.6 | 6,185.3 |
| O1 | 9 | 202.0 | 17.2 | 870.9 | 6,323.7 |
| O1 | 10 | 206.0 | 17.2 | 888.1 | 6,444.0 |
| O2 | 6 | 45.8 | 6.0 | 345.1 | 4,984.1 |
| O2 | 7 | 46.2 | 3.0 | 348.1 | 4,987.1 |
| O2 | 8 | 46.5 | 2.3 | 350.3 | 4,998.7 |
| O2 | 9 | 46.8 | 2.3 | 352.6 | 5,019.7 |
| O2 | 10 | 47.3 | 3.5 | 356.1 | 5,046.8 |

All values are derived. O3 and O4 did not use the faulty post-period-5 working-capital formula, so they are unaffected.

### 2. Terminal reinvestment and return on capital

Terminal net investment is corrected to:

\[
\text{terminal net investment}=g\times\text{opening period-10 invested capital}
\]

This causes incremental return \(g/\text{reinvestment rate}\) and the operating-balance-sheet return on capital to agree.

| Outcome | Terminal revenue | Terminal net margin | Terminal net investment | Terminal owner cash | Corrected terminal ROC | Hurdle |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 10,506.0 | 2.6568% | 128.9 | 243.4 | 9.39% | 9.39% |
| O2 | 4,774.3 | 3.00% | 50.5 | 129.2 | 7.91% | 9.39% |
| O3 | 2,100.0 | 1.00% | 0.0 | 21.0 | 5.88% balance-sheet ROC | 9.39% |
| O4 | 2,050.2 | 0.50% | 22.2 | 4.1 | 7.01% | 9.39% |
| O5 | — | — | — | — | — | 9.39% |

All amounts are $ millions and are derived. O3 has zero terminal growth, so its growth-based incremental return is not meaningful; its balance-sheet return is shown.

O1’s terminal margin correction is required because the research found only time-boxed or outcome-dependent barriers—patents, approvals, public contracts and the Merck arrangement—not a structural moat supporting returns beyond the hurdle after period 10. Its margin is reduced only at period 10 and in the terminal calculation; earlier O1 therapeutic success economics remain intact.

### 3. O5 creditor waterfall

Under O5, the corrected mechanism values only pre-event distributions plus common recovery after senior claims. No pre-event distribution is available to common.

Derived remaining excess assets after the modeled cash uses are:

\[
5.5773-1.2202-1.0440-0.6650-0.5640=2.0841\text{ billion}
\]

Adding a 30% recovery on $4.3375 billion of operating invested capital gives:

\[
2.0841+(30\%\times4.3375)=3.3854\text{ billion}
\]

This is less than the $3.600 billion modeled senior debt claim. Common recovery is therefore zero before considering any additional priority claims. The former $1.6 billion priority-claim assumption is unnecessary and unsupported by a cited liability schedule.

### 4. Corrected no-net-borrowing sensitivity

The corrected sensitivity keeps segment revenue and operating income fixed, removes net borrowing, and recalculates debt, interest and common income.

| Outcome | Previously reported no-borrow value | Corrected no-borrow value | Central corrected value |
|---|---:|---:|---:|
| O1 | $16.15 | $20.31 | $21.69 |
| O2 | $12.44 | $13.03 | $13.47 |
| O3 | $8.79 | $8.53 | $8.47 |
| O4 | $7.30 | $6.66 | $6.83 |
| O5 | $0.00 | $0.00 | $0.00 |

These are derived amounts. This changes a sensitivity, not the policy-required central financing path.

O1’s corrected ending debt is $4.658 billion, $1.109 billion above opening debt and approximately $209 million beyond the presently undrawn $900 million delayed-draw facility. The facility also has conditional draw requirements and limited availability dates. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000082/mrna-20260930.htm), Note 8, “Long-Term Debt,” including “Delayed Draw Term Loan,” pp. 25–26. This supports R9’s financing concern but does not establish what replacement financing would cost or whether lenders would refuse it.

### 5. Moat classification

The previously cited local-manufacturing and supply arrangements remain evidence for revenue visibility, government procurement relationships and O2/O3 outcome conditions. They are not a moat.

The primary documents describe partnerships, domestic manufacturing and public-health supply opportunities but do not establish exclusive territory, non-replicable distribution access or disclosed minimum purchase volumes. See Moderna, [2026 Analyst Day materials filed with the SEC](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000093/ex991-2026analystday.htm), “Commercial and Manufacturing,” and Moderna, [Q3 2026 Results](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000080/ex991-q32026earningsrelease.htm), business updates and respiratory-product sections.

They are therefore reclassified as a **cushion/support rivals can obtain**, entering outcome conditions and funding risk. The approval, patent and Merck collaboration classifications remain intact, subject to their stated expiry, substitution and execution risks.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Post-period-5 WC investment in O1/O2 was calculated as a percentage of total revenue rather than the change in required NWC. This made NWC/revenue rise indefinitely despite an intended steady relationship. Correct the flow while preserving the period-5 ratio. | Confirmed | Yes | O1 **+$0.24**; O2 **+$0.07**; O3/O4/O5 $0.00; weighted **+$0.09**, recomputed |
| R2 | Calculation error | Terminal net investment did not equal \(g\times\) opening invested capital, so reported growth/reinvestment and balance-sheet ROCs disagreed. Replace it with the balance-sheet-consistent amount. | Confirmed | Yes | O1 **+$0.66**; O2 **+$0.07**; O3 **+$0.03**; O4 **−$0.01**; O5 $0.00; weighted **+$0.22**, recomputed |
| R3 | Assumption | After R1–R2, O1’s 3.00% terminal margin implied a 9.95% ROC, above the 9.39% hurdle without a research-classified structural moat beyond period 10. Fade terminal margin to 2.6568%, producing 9.39% ROC. | Confirmed | Yes | O1 **−$0.50**; O2–O5 $0.00; weighted **−$0.15**, estimate from corrected DCF |
| R4 | Calculation error | O5 discounted negative corporate FCFE and a negative creditor claim rather than valuing pre-resolution common receipts plus residual recovery. A direct waterfall gives common a zero recovery. | Confirmed | Yes | O1–O5 and weighted **$0.00**, recomputed; removes the spurious positive high-rate sensitivity |
| R5 | Assumption | O5’s $1.6 billion additional priority-claim reserve had no cited liability schedule and was unnecessary to establish zero common recovery. Remove it. Debt alone exceeds the reconstructed distributable estate. | Confirmed | Yes | O1–O5 and weighted **$0.00**, recomputed |
| R6 | Calculation error | The no-borrow sensitivity held net margin fixed, causing operating costs to change when interest changed. Hold operating performance fixed and recompute interest/common income. | Confirmed | Yes | Central O1–O5 and weighted $0.00. Sensitivity changes: O1 **+$4.16**, O2 **+$0.59**, O3 **−$0.26**, O4 **−$0.64**, O5 $0.00, recomputed |
| R7 | Assumption | Local-manufacturing and supply arrangements were classified as distribution/ecosystem control, but the primary documents show partnerships and revenue opportunities—not exclusive channel access or disclosed minimum volumes unavailable to rivals. Reclassify as a cushion/outcome condition. | Confirmed | Yes | O1–O5 and weighted **$0.00**; corrected terminal returns do not rely on this item |
| R8 | Assumption | Excess assets include a linearized $102.3 million October 1–November 11 cash stub inferred from year-end guidance. The exact intervening cash balance is unreported and vaccine cash flows are seasonal. Removing it would lower every outcome by about $0.24. | Unresolved | No | O1–O5 **−$0.24** and weighted **−$0.24**, estimate |
| R9 | Assumption | O1 requires approximately $1.109 billion incremental debt through period 10, about $209 million beyond the currently undrawn $900 million facility. Replacement capacity and terms are unproven, but refusal or pricing cannot be established. | Partly confirmed | No | O1 no-new-borrow value is **$1.38 lower**; weighted effect **−$0.41**, downside bound, not a central estimate |
| R10 | Assumption | O1’s near-term therapeutic/other revenue, including $705.4 million in period 1, is not reconstructed from a cited treatment price, eligible population and launch-date schedule. The outcome supports therapeutic success, but not this precise timing. | Confirmed | No | Cannot compute: primary evidence does not supply the missing price, treated-patient and launch-quarter inputs |
| R11 | Assumption | The schedules forecast net margin and solve operating costs as a residual rather than separately forecasting price, volume, COGS, R&D and SG&A. Filed aggregate expense guidance supports period 1 but not the full therapeutic margin path. | Confirmed | No | Cannot compute without evidence-based product pricing, unit costs and outcome-specific program-spend schedules |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Therapeutic engine | $21.28 | **$21.69** |
| O2 — Vaccine network | $13.33 | **$13.47** |
| O3 — Contracted core | $8.44 | **$8.47** |
| O4 — Partnered retrenchment | $6.84 | **$6.83** |
| O5 — Creditor resolution | $0.00 | **$0.00** |
| Probability-weighted scenario value | $13.10 | **$13.27** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Therapeutic engine | 30% | **$21.69** |
| O2 | Vaccine network | 28% | **$13.47** |
| O3 | Contracted core | 24% | **$8.47** |
| O4 | Partnered retrenchment | 14% | **$6.83** |
| O5 | Creditor resolution | 4% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$13.27** |

The outcome definitions and probabilities remain unchanged. The decision order keeps the outcomes mutually exclusive: material therapeutic establishment, vaccine-led scale without that establishment, self-funded contracted core, financing-led retrenchment, and creditor resolution. No reviewed source contradicts the probability rationale strongly enough to justify changing a subjective probability under the policy.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Correct post-period-5 working-capital flows | O1 | 30% → 30% | $21.28 → $21.53 |
| R1 | O2 | 28% → 28% | $13.33 → $13.40 |
| Correct terminal reinvestment and reconcile ROC measures | O1 | 30% → 30% | $21.53 → $22.19 |
| R2 | O2 | 28% → 28% | $13.40 → $13.47 |
| R2 | O3 | 24% → 24% | $8.44 → $8.47 |
| R2 | O4 | 14% → 14% | $6.84 → $6.83 |
| End unsupported O1 post-period-10 excess return | O1 | 30% → 30% | $22.19 → $21.69 |
| Correct creditor-resolution mechanism | O5 | 4% → 4% | $0.00 → $0.00 |
| Remove unsupported additional priority reserve | O5 | 4% → 4% | $0.00 → $0.00 |
| Correct no-borrow sensitivity; no central-value change | All | Unchanged | Corrected values unchanged |
| Reclassify supply arrangements from moat to outcome condition | All | Unchanged | Corrected values unchanged |
| **Combined applied changes** | **Weighted** | **100% → 100%** | **$13.10 → $13.27** |