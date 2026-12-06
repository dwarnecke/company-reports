# IREN — Compare

**Valuation date:** 24 November 2026  
**Value entering this stage:** **$11.10 per share**  
**Value after comparison:** **$11.10 per share**

Outside research identifies material disagreements about commissioning speed, profitability, financing and dilution, but none provides primary evidence that invalidates the corrected model. One new regulatory fact—the 19 November remote-compute rule—is adopted as an explicit condition inside existing outcomes, with no numerical change.

Unless marked as sourced (`S`) or judgment (`J`), figures are derived (`D`). All linked sources were retrieved 24 November 2026. Calculations are reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261124T202017Z-d8dd/workings/05-compare-consensus.ps1:1).

## Outside-source quality

The evidence was ranked as follows:

1. **Primary evidence:** IREN’s filings and releases, SEC records and the Federal Register. These settle reported facts but do not supply an independent valuation.
2. **Sell-side research:** JPMorgan, Cantor Fitzgerald and Goldman Sachs. Only public summaries were accessible, not the full notes, so exact cash-flow schedules, capital claims and share-count treatment could not be audited.
3. **Professional independent research:** Morningstar. Its no-moat conclusion and generic DCF method were visible, but its detailed IREN valuation assumptions were not.
4. **Consensus aggregators:** Simply Wall St, StockAnalysis/S&P Global and Yahoo Finance. These provide estimates from multiple analysts but mix GAAP earnings, adjusted EPS and differing analyst counts.
5. **Transparent self-published research:** Dilikoglu Research disclosed scenarios, methods and limitations, but its probabilities and operating assumptions are the author’s judgments.
6. **Blogs, videos, forums and AI summaries:** used only as leads and not as factual evidence.

Targets and the stock price were excluded from the DCF.

## Outside views

### Sell-side

Publicly reported November revisions included:

- JPMorgan reduced its December 2027 target to `$55` while estimating FY2027 revenue of `$2.828 billion` and adjusted EBITDA of `$1.755 billion`. The full valuation bridge was not public. [Public summary of JPMorgan’s November 2026 note](https://finance.yahoo.com/markets/stocks/articles/j-p-morgan-cuts-iren-155604954.html).
- Cantor Fitzgerald reduced its target to `$47`, lowered its CY2028 adjusted EBITDA estimate and reduced its target multiple from `7.5×` to `6.5×`. [Public summary of Cantor’s 9 November 2026 note](https://finance.yahoo.com/markets/stocks/articles/cantor-cuts-iren-price-target-150136747.html).
- Goldman Sachs reportedly used an `85%` weight on `4.5× NTM+1-year EBITDA` and a `15%` M&A case at `21× EBITDA`, producing a `$30` target. [Blockspace summary of Goldman’s November 2026 note](https://blockspace.media/insight/goldman-cuts-iren-price-target/).
- Aggregated current targets ranged from approximately `$23` to `$80`, with an average near `$52.74`. These values combine different dates, horizons and methods. [Yahoo Finance, IREN analyst targets](https://finance.yahoo.com/quote/IREN/); [Investing.com, IREN analyst ratings](https://www.investing.com/equities/iris-energy).

These methods emphasize adjusted EBITDA and terminal multiples. IREN’s Q1 segment gross margin explicitly excludes depreciation, site-level costs and unallocated expenses, while the remaining FY2027 capex estimate was `$15 billion`. Primary evidence therefore does not support replacing owner cash flow with an EBITDA multiple. [IREN, Q1 FY2027 results, pp. 2–3 and notes 2, 10–12](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm).

### Morningstar

Morningstar classified IREN as no-moat and values stocks through discounted future cash generation. A secondary aggregator reported a `$23` fair value, but the detailed IREN cash flows, discount rate, share count and valuation date were not accessible. [Morningstar, “No-Moat IREN’s Transition to AI Cloud Can Take Years to Complete”](https://www.morningstar.com/company-reports/1461768-no-moat-irens-transition-to-ai-cloud-can-take-years-to-complete); [Morningstar stock-rating methodology](https://www.morningstar.com/help-center/stocks/morningstar-ratings-for-stocks); [BeStock secondary fair-value display](https://www.bestock.tv/stocks/iren/).

The no-moat conclusion does not contradict the outcome structure. O2–O5 have no terminal moat; O1 is specifically the 0.25-probability outcome in which existing power, deployment and software components become a durable barrier. Removing O1’s conditional moat and setting its terminal `R` from `15%` to `r = 9.32%` reduces the weighted model diagnostically from `$11.10` to `$10.33`. It does not reproduce Morningstar’s `$23`, showing that its inaccessible cash-flow assumptions—not the moat label alone—drive the remaining difference.

### Dilikoglu Research

Dilikoglu Research’s 22 November report gives IREN a `$103.74` base value, `$88.25` probability-weighted value and rounded `$100` target. Its method is EV/ARR plus residual power value, with 10%/25%/45%/20% failure/bear/base/bull weights. The base case assumes:

- 800 IT MW operating by December 2027;
- `$16 billion` exit ARR;
- no new base-case common issuance;
- 424.357 million ordinary shares, with other securities treated separately; and
- sufficient GPU finance, data-center debt, prepayments and operating cash.

[Dilikoglu Research, “AI Infrastructure: Revised Targets, Funding and Delivery,” pp. 2–3 and 6](https://dilikogluresearch.com/reports/ai-infrastructure-target-revisions-2026-11-22/pdf?download=1).

The primary evidence supports the existence of the 800 MW target, but not its financing as a settled fact. Management says the 0.8 GW target may require additional capex, while `$6 billion` of planned FY2027 funding remained subject to market conditions. [IREN Q1 FY2027 results, p. 2 and notes 11–12](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm).

Its 424.357 million figure is the correct ordinary-share count at 30 October. The run’s 464.564 million denominator is deliberately broader: approximately 424.357 million ordinary shares plus 34.206 million service RSUs and 6.000 million market RSUs. Using ordinary shares alone would increase the diagnostic value to `$12.15`, but would omit awards the run includes under its fixed-share convention. [IREN Q1 Form 10-Q, cover and Note 21](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817).

Dilikoglu’s 800 MW/`$16 billion` case belongs within O1. It does not establish that O1’s probability is understated because the financing and commissioning assumptions remain unverified.

## Consensus comparison

### Source and rebasing

Annual consensus comes from Simply Wall St’s analyst aggregation:

| Fiscal year ending June | Revenue, $m | Net income, $m | Average analyst count |
|---|---:|---:|---:|
| 2027 | 2,386 | (913) | 18 |
| 2028 | 7,149 | (500) | 17 |
| 2029 | 14,161 | 997 | 8 |

[Simply Wall St, “IREN Analyst Future Growth Forecasts”](https://simplywall.st/stocks/us/software/nasdaq-iren/iren/future).

Consensus was rebased linearly by calendar day:

- Period 1 uses 219/365 of FY2027 and 146/366 of FY2028.
- Period 2 uses 220/366 of FY2028 and 146/365 of FY2029.

This is a diagnostic limitation: actual commissioning is uneven, so daily interpolation cannot reproduce the analysts’ quarterly schedules.

Published consensus EPS was not used because aggregators disclose that EPS can be adjusted while net income is GAAP, and the number of EPS contributors is much smaller. Rebased EPS below equals consensus net income divided by the run’s constant 464.564 million shares.

O5 has no operating forecast; zero revenue and net income are assigned to it for the probability-weighted comparison.

### Interpretation

Period-one consensus revenue of `$4.283 billion` exceeds O2’s `$3.525 billion`, but consensus expects a larger loss. Period-two consensus revenue of `$9.962 billion` assumes a much faster expansion than O2 and reaches modest profitability, whereas O2 remains burdened by depreciation, interest and replacement investment.

The revenue disagreement is already represented by O1 versus O2:

- O1 assumes successful expansion and repeat contracting.
- O2 assumes today’s contracts are harvested without a durable post-contract moat.
- O3–O4 capture financing and customer-performance failures.

Primary evidence establishes contracted demand and a capacity target but also states that revenue may be materially below ARR and that further financing remains subject to market conditions. It does not settle which path is more likely. No probability is changed.

## Net-income gap decomposition

The gap is consensus net income less O2 net income.

The consensus aggregator does not disclose forecast interest income, derivative fair-value changes, held-for-sale remeasurement, SBC normalization or forecast share count. Consequently, no separate accounting-basis amount can be supported. The table records `$0` as separately identified basis, not as a claim that the true basis difference is zero; any unquantifiable basis difference remains inside the margin residual.

Scale uses O2’s net margin:

- Period 1 O2 margin: `−$459.300m / $3,525m = −13.03%`.
- Period 2 O2 margin: `−$744.563m / $4,400m = −16.92%`.

The period-two residual is large because consensus moves to approximately a 1% profit margin while O2 remains at a materially negative net margin. No primary source establishes that financing cost and depreciation will fade that quickly.

## Regulatory possibility surfaced by outside research

Dilikoglu’s report identified the new U.S. remote-compute rule. Primary verification confirms that the Bureau of Industry and Security’s interim final rule became effective 19 November 2026 and restricts significant remote access to advanced U.S. compute by companies headquartered in Macau or Country Group D:5, with customer due-diligence and licensing requirements. [U.S. Department of Commerce, BIS, “Addressing Remote Access to Advanced Semiconductors,” Federal Register 91 FR 74970–74999](https://www.govinfo.gov/content/pkg/FR-2026-11-19/pdf/2026-23529.pdf).

No filing identifies an affected IREN customer or quantifies exposed revenue. The rule is therefore adopted as:

- a customer-mix and renewal condition inside O2; and
- a potential customer-loss or utilization condition inside O4.

It is not a new outcome: its effect reaches shareholders through existing renewal, utilization and customer-unwind mechanisms. With no disclosed exposure, probabilities and values remain unchanged.

## Method bridges

The bridges are diagnostics only and are not applied.

For Dilikoglu, changing only the share denominator from 464.564 million to 424.357 million increases the run’s weighted value by `$1.05`, to `$12.15`. The remaining difference cannot be bridged without replacing the DCF with EV/ARR, assigning residual power value, translating `$16 billion` exit ARR into annual GAAP revenue, and mapping its four scenarios into the run’s five causally distinct outcomes.

For Morningstar, applying only its no-moat conclusion to O1 reduces weighted value by `$0.77`, to `$10.33`. Its remaining DCF inputs are unavailable.

The Goldman and Cantor multiple methods cannot be recomputed because the public summaries omit their complete EBITDA forecasts, future net debt, capitalized financing, dilution and valuation-date adjustments.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Rebased consensus revenue is `$4.283bn/$9.962bn` in P1/P2 versus O2’s `$3.525bn/$4.400bn`; consensus aggregator, medium-low quality. Primary guidance supports possible expansion but makes commissioning and further funding conditional. | Rejected | $0.00 |
| C2 | Outside discrepancy | Consensus net income is `−$747m/+$98m` in P1/P2 versus O2’s `−$459m/−$745m`; consensus aggregator, medium-low quality. The aggregate does not disclose interest, derivative, SBC or share-count bases, and primary evidence does not establish its rapid margin improvement. | Rejected | $0.00 |
| C3 | Outside discrepancy | JPMorgan, Cantor and Goldman targets use adjusted EBITDA forecasts and terminal multiples; sell-side research viewed through secondary summaries, medium quality. IREN’s filing shows those measures omit material D&A, site costs and reinvestment. | Rejected | $0.00 |
| C4 | Outside discrepancy | Some outside models use 424.357m ordinary shares rather than the run’s 464.564m diluted convention; independent research, low-medium quality, checked against IREN’s high-quality primary filing. The difference is outstanding RSU dilution, not a factual error. | Rejected | $0.00 |
| C5 | Outside discrepancy | Dilikoglu’s `$88.25` weighted value assumes 800 MW, `$16bn` exit ARR and no base-case equity; transparent independent research, low-medium quality. Primary evidence confirms the target but not the required financing or commissioning. | Rejected | $0.00 |
| C6 | Outside discrepancy | Morningstar reports no moat and a secondary source reports `$23` fair value; professional research but incomplete accessible assumptions, medium-low usable quality. O2–O5 already have no terminal moat, while O1 explicitly conditions value on the barrier becoming durable. | Rejected | $0.00 |
| C7 | Outside discrepancy | Dilikoglu identified BIS’s 19 November remote-compute rule; independent lead verified in the highest-quality primary Federal Register source. It adds customer-access and compliance risk within O2 and O4, but no IREN exposure is disclosed. | Confirmed | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 24 Nov 2027 | Rebased consensus | $4,283.387m | $(747.254)m | $(1.609) |
| P1 ending 24 Nov 2027 | Probability-weighted model | $3,318.750m | $(516.849)m | $(1.113) |
| P1 ending 24 Nov 2027 | Most likely O2 | $3,525.000m | $(459.300)m | $(0.989) |
| P2 ending 24 Nov 2028 | Rebased consensus | $9,961.613m | $98.254m | $0.211 |
| P2 ending 24 Nov 2028 | Probability-weighted model | $4,460.000m | $(755.636)m | $(1.627) |
| P2 ending 24 Nov 2028 | Most likely O2 | $4,400.000m | $(744.563)m | $(1.603) |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | $(287.954)m | `$0 quantified`; separately not computable because consensus accounting adjustments are undisclosed | $(98.816)m | $(189.137)m residual, including any unquantified basis difference |
| P2 | $842.817m | `$0 quantified`; separately not computable because consensus accounting adjustments are undisclosed | $(941.130)m | $1,783.946m residual, including any unquantified basis difference |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Dilikoglu weighted value `$88.25`; EV/ARR plus residual power | Starting corrected run value | $0.00; value remains $11.10 | — |
| Dilikoglu | Share denominator: 464.564m → 424.357m ordinary shares | **+$1.05**; diagnostic value $12.15 | Outside model’s separate award and securities claims prevent this from being a complete share-count reconciliation |
| Dilikoglu | No new base-case common issuance | $0.00 | Same fixed-share convention as the run, although funding mechanics differ |
| Dilikoglu | 800 MW and `$16bn` exit ARR by December 2027 | n/a | ARR-to-GAAP timing, operating margins, capex, debt draws and customer cash by period |
| Dilikoglu | Replace owner-cash-flow DCF with EV/ARR plus residual power value | n/a | Applicable ARR multiple, residual-power valuation and completion-cost allocation |
| Dilikoglu | Replace five causal outcomes with 10/25/45/20 failure/bear/base/bull weights | n/a | No one-to-one mapping without merging financing, customer and moat causes |
| Morningstar secondary `$23` fair value; DCF/no moat | Set O1 terminal `R` from 15.00% to `r = 9.32%` | **−$0.77**; diagnostic value $10.33 | — |
| Morningstar | Remaining DCF conventions | n/a | Forecast cash flows, explicit horizon, discount rate, excess assets and share count unavailable |
| Goldman `$30` target | 85% at `4.5×` NTM+1 EBITDA plus 15% M&A at `21×` | n/a | Exact EBITDA, future net debt, M&A equity bridge, dilution and valuation-date adjustment |
| Cantor `$47` target | `6.5×` CY2028 adjusted EBITDA | n/a | Exact CY2028 EBITDA, net debt, capital claims and diluted share count |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $57.81 | $35.09 | $21.26 | $23.51 |
| O2 | $0.00 | $0.00 | $0.00 | $0.00 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |
| O5 | n/a—recovery outcome | n/a—recovery outcome | n/a—recovery outcome | n/a—recovery outcome |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 0.25 | **$44.40** |
| O2 | Contract harvest | 0.40 | **$0.00** |
| O3 | Funding reset | 0.20 | **$0.00** |
| O4 | Customer unwind | 0.10 | **$0.00** |
| O5 | Restructuring | 0.05 | **$0.00** |
| **Probability-weighted result** |  | **1.00** | **$11.10** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C7 | O2 | 0.40 → 0.40 | $0.00 → $0.00; remote-access compliance and customer-mix risk made explicit |
| C7 | O4 | 0.10 → 0.10 | $0.00 → $0.00; loss of an affected customer mapped to the existing customer-unwind cause |