# NTLA refutation

## Conclusion

The financial model substantially holds. An independent decimal reconstruction reproduced every outcome value, the 1.0000000000 probability total, the 9.5100% hurdle rate, owner-cash bridges, discounting, terminal values, and both sides of each live operating balance sheet.

The probability-weighted value remains **$4.0448 per share**, or **$4.04 to the nearest cent**. No outcome, probability, or valuation changed.

I found one applied reporting error with no valuation effect: the original period-1 comparison table misaligned D&A for O4 and omitted O6’s D&A cell. The underlying schedules correctly used $7.692 million for O4 and $7.000 million for O6.

More consequential weaknesses remain unresolved rather than corrected:

- Actual cash use between September 30 and November 12 was unavailable; the $40.344 million stub deduction is an estimate.
- The tax schedule equates forecast book losses with tax NOL creation despite material tax-basis differences and unresolved Section 382 analysis.
- The debt schedule combines an effective interest rate with a carrying-value repayment without separately modeling contractual cash interest, fee accretion, and the $78.563 million disclosed maturity obligation.
- HAE treatments after period 5 require an incident/deferred/international patient flow that the company has not quantified.
- Prices, COGS, payer terms, and product working capital remain uncontracted judgments.

Those limitations are material, but the primary evidence does not establish replacements suitable for changing the central paths.

Valuation date: **November 12, 2026**. Security: **Intellia Therapeutics, Inc. common stock, Nasdaq Global Market, NTLA**. All cited web sources were retrieved November 12, 2026, approximately 18:57–19:06 CST. `[F]` denotes sourced fact, `[D]` a derived amount, and `[J]` a judgment.

## Corrections and verification

### Rate, shares, excess assets, and leverage

The common hurdle is correctly calculated:

\[
r=5.1000\%+4.4100\%=9.5100\%.
\]

- `[F]` Treasury’s November 12, 2026 nominal 10-year par yield was 5.10%. Source: U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), “11/12/2026,” “10 Yr.”
- `[F]` Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP was 4.41%. Source: Aswath Damodaran, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026.”
- `[D]` Diluted shares remain \(140.358512+6.298156+5.700490=152.357158\) million. Source: Intellia, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), cover and Note 11.
- `[D/J]` Reported excess assets were $426.304 million. Estimated post-balance-sheet use was \(43/92\times(85.430+0.888)=40.344283\) million, producing a $385.959717 million valuation-date addition.
- `[D]` Invested capital was \(613.089+73.731-426.304=260.516\) million and \(L=73.731/260.516=28.30190852\%\).

The stub deduction is not a sourced fact. If cash use were zero rather than $40.344 million, O1, O2, and O4 would each rise $0.2648 per share; the weighted value would rise $0.1589 to $4.2037. That is a sensitivity, not a correction.

### Independently recomputed trailing baseline

\[
TTM=FY2025+9M2026-9M2025.
\]

| Line, USDm | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 67.671 | 29.870 | 44.654 | **52.887** |
| Net income attributable to common | (412.694) | (330.350) | (316.908) | **(426.136)** |
| D&A | 9.767 | 6.207 | 7.387 | **8.587** |
| Capex | 1.129 | 2.776 | 1.003 | **2.902** |
| SBC | 80.219 | 45.950 | 63.480 | **62.689** |
| Working-capital investment | 54.698 | 28.769 | 49.596 | **33.871** |
| CFO | (394.736) | (285.889) | (325.451) | **(355.174)** |

Sources: Intellia, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), consolidated statements of operations and cash flows, pp. F-5–F-8; Q3 2026 Form 10-Q, financial statements pp. 3–6 and Note 11.

The raw, unnormalized owner-cash bridge also reproduces:

| TTM owner-cash bridge, USDm | Amount |
|---|---:|
| Net income attributable to common | (426.136) |
| Add D&A | 8.587 |
| Less capex | (2.902) |
| Less working-capital investment | (33.871) |
| Add gross new borrowing | 75.000 |
| Mechanical subtotal | **(379.322)** |
| Lender and debt-issuance fees | (1.543) |
| Winter Street exit payment | (14.000) |
| Brookline amendment payment | (1.950) |
| **Raw TTM owner cash** | **(396.815)** |

This remains unnormalized and is not used as a forecast outcome.

### Corrected period-1 comparison

Management supplied no numerical revenue, margin, capex, D&A, or tax guidance. Its November presentation instead gave an illustrative launch sequence: first prescriptions in months 0–3, first commercial treatments and revenue in months 3–6, most commercial lives covered in months 6–9, and broad activation in months 9–12. Source: Intellia, [November 12 Form 8-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1652130/000119312526458422/ntla-ex99_1.htm), slides 62–70.

| Line, USDm except margin | Q3 annualized | O1 | O2 | O3 | O4 | O5 | O6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Revenue | 28.652 | 132.500 | 132.500 | 30.000 | 20.000 | 20.000 | 15.000 |
| Operating margin | (1,707.73%) | (347.17%) | (347.17%) | (1,400.00%) | (2,100.00%) | (1,750.00%) | (2,800.00%) |
| Capex | 3.552 | 5.000 | 5.000 | 5.000 | 4.000 | 3.000 | 3.000 |
| D&A | 7.692 | 7.692 | 7.692 | 7.692 | **7.692** | **7.000** | **7.000** |
| Cash tax | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

The bold D&A cells correct the earlier cross-check table. The modeled schedules and valuations already contained the correct numbers, so the signed valuation effect is zero.

O1/O2 revenue remains more than 10% above the run rate because those outcomes include 50 post-approval treatments. This is not a management target: it is a judgment consistent with, but not proved by, the illustrative launch timing. O3 assumes five treatments. O4–O6 contain no lonvo-z launch.

### Tax challenge

The zero-tax explicit schedule is not fully reproducible from reported tax data.

At December 31, 2025 Intellia reported:

- `[F]` $1,671.3 million of federal NOLs, including $36.9 million generated before 2018 and $1,634.4 million generated after 2017.
- `[F]` $175.5 million of federal tax credits beginning to expire in 2034.
- `[F]` $517.2 million of unamortized domestic R&D costs.
- `[F]` No material Section 382 limitation in the assessment completed through 2022, but no completed assessment through December 2025.
- `[F]` A full valuation allowance because realization was not considered more likely than not.

Source: Intellia 2025 Form 10-K, Note 7, “Income Taxes,” pp. F-17–F-18.

The model assumes each negative forecast book pretax amount creates an equal post-2017 tax NOL. That is not established because tax deductions differ from book expense through Section 174, SBC, credits, and possible ownership limitations. A robustness calculation that permits only the reported 2025 NOLs and credits—while creating no additional forecast NOL—produces $154.011 million of undiscounted explicit tax in O1, but that is not a valid replacement either because it ignores future deductible losses and R&D deductions.

Conversely, the model ends O1 with approximately $102.028 million of post-2017 NOL and $30.289 million of credits under its own roll, then immediately applies a full 25% terminal tax rate. That omits a potentially positive finite tax shield. The explicit-period and terminal biases therefore run in opposite directions. Without tax returns, the final Section 174 election, attribute vintages, and an updated Section 382 study, a reliable signed correction cannot be calculated.

### Debt challenge

The filing distinguishes three debt measures:

- `[F]` $75.000 million principal.
- `[F]` $3.563 million recorded exit fee.
- `[F]` $73.731 million carrying value after $4.832 million of unamortized discount, issuance costs, and exit-fee accounting.

The $75 million principal is due September 4, 2031. Contractual cash interest is the greater of 3% or one-month SOFR, plus 6.15%; the 11.1% cited by the model is the effective accounting rate, which includes fee and discount accretion. Source: Intellia Q3 2026 Form 10-Q, Note 10, pp. 13–15, particularly the debt-liability and interest-expense tables.

The modeled debt balance neither accretes the carrying amount nor separately models contractual cash interest. It then repays $73.731 million in O3–O5 rather than the disclosed $78.563 million principal-plus-exit-fee obligation. This presentation is incomplete, but simply adding $4.832 million at maturity would double-count some costs already captured through the 11.1% effective-rate charge.

For scale, a standalone maturity-only sensitivity—leaving the effective interest expense untouched—reduces period-5 present value by $3.068 million. It lowers O4 by $0.0201 per share and the partial weighted value by $0.0016; O3 and O5 remain at zero after the equity floor. It is not applied because the complete effect requires a future SOFR path, the cash/accretion split, fees on delayed draws, and refinancing terms for O1/O2.

### Commercial demand and unit economics

The first-five-period broad HAE volume remains internally consistent: 2,400 treatments equal 32% of the approximately 7,500 treated U.S. adults, inside the weigh-stage 25%–40% range. The company’s primary evidence supports commercial interest but not realized adoption:

- Approximately 7,500 treated U.S. adults and $641,000 annual chronic-prophylaxis cost. Intellia Exhibit 99.1, slide 48.
- 88% of 151 surveyed physicians would prescribe to at least one patient, but the research was company-commissioned. Exhibit 99.1, slide 52.
- 44% of 107 surveyed patients ranked the blinded lonvo-z profile first. Exhibit 99.1, slide 58.
- The company itself identifies coverage, reimbursement, treatment-center, education, and satisfaction-with-current-therapy barriers. Exhibit 99.1, slides 62–70.

The weak point begins after period 5. O1/O2 model another 2,295 treatments in periods 6–10—30.6% of the current pool—and approximately 380 annual treatments thereafter. O3 adds 439 treatments after period 5. Because a successful one-time treatment consumes its own repeat demand, those volumes require quantified new diagnoses, deferred conversion, label expansion, or international contribution. The company has not disclosed those flows. The assumption remains unresolved rather than disproved.

Prices and costs are likewise not yet observable. Intellia has not announced a price, binding payer terms, product COGS, or commercial working-capital requirements. The presentation expressly says payer benefits depend on durability, final labeling, payer policies, and pricing. Exhibit 99.1, slide 45. Therefore the modeled $2.250 million/$2.000 million lonvo-z price, $1.750 million nex-z price, 18%–25% COGS, and 12%–15% working-capital ratios remain judgments. There is no sourced alternative suitable for correction.

### Latest evidence

The latest filing available at the valuation date was Intellia’s November 12 Form 8-K and commercial presentation. No later company filing or announcement was available as of the retrieval time.

The new longevity evidence reported 93 patients receiving 50 mg, with median follow-up of only 7.6 months but observations extending to four years for the earliest patients; the number reaching the farthest follow-up was four. It also reported no observed waning and 100% of the pooled patients off long-term prophylaxis at the applicable cutoffs. Source: Intellia Exhibit 99.1, slides 29–34.

This evidence supports the existing probability that lonvo-z can become a broad franchise. It does not establish FDA approval, price, coverage, uptake, or structural durability beyond year 10. It was already incorporated into the research and weigh stages, so it does not justify a probability change.

### Outcomes and competitive advantages

The outcome set remains collectively exhaustive without overlapping operating tails:

- O1 and O2 require broad HAE adoption and differ on nex-z success.
- O3 requires a medically approved but economically niche HAE product and no material nex-z franchise.
- O4 requires nex-z to become the principal franchise after HAE failure or economic limitation.
- O5 is funded operating survival without an economic lead franchise.
- O6 separately captures financing failure, restructuring, or liquidation.

The probabilities sum exactly to 1.0000000000. Their rationales do not contradict the primary evidence, so subjective probability changes would violate the change rule.

The moat classifications also withstand challenge:

- Issued, exclusively licensed CRISPR patents and trade secrets are correctly classified as outcome-dependent protected IP, not structural protection. Product-specific claims remain subject to expiry, challenge, license termination, and design-around.
- The lonvo-z regulatory, CMC, patient, and long-term evidence base is a current proprietary-data barrier, but correctly time-boxed because rivals can accumulate competing evidence.
- Both apply to Intellia’s single reportable segment.
- No terminal return on new capital exceeds \(r\). O1, O2, and O4 each use 9.510%; O3 assumes no growth. Thus no terminal excess return relies on a time-boxed or misclassified moat.

Source: Intellia 2025 Form 10-K, Item 1, “Intellectual Property,” license arrangements, segment Note 16, and Item 1A risk factors.

### Terminal and balance-sheet tests

| Outcome | Period-10 revenue growth | Terminal \(g\) | Period-10 EBIT margin | Terminal reinvestment rate | Implied new-capital return | Pre-fade value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 1.01% | 1.50% | 11.94% | 15.773% | 9.510% | $25.5007 |
| O2 | (0.61%) | 0.50% | 11.65% | 5.258% | 9.510% | $7.3618 |
| O3 | (0.64%) | 0.00% | 3.65% | 0.000% | N/M | $0.0000 |
| O4 | 4.46% | 3.00% | 12.57% | 31.546% | 9.510% | $5.4758 |

The much higher pre-fade sensitivities demonstrate that the terminal fade, rather than arithmetic, is the decisive valuation restraint.

Independent balance-sheet tests confirmed in every live period:

\[
\text{Operating cash}+\text{PPE}+\text{NWC}+\text{other operating capital}
=\text{invested capital},
\]

and

\[
\text{debt}+\text{operating equity}=\text{invested capital}.
\]

Every tested gap was zero at decimal precision. Revenue components, owner-cash bridges, invested-capital rolls, discount factors, terminal-value formulas, and the equity floor also reproduced.

Reproducible calculations are in [04-refute-baseline.ps1](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261113T000652Z-40e9/workings/04-refute-baseline.ps1) and [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261113T000652Z-40e9/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model’s period-1 comparison table misaligned D&A: it showed O4 as $7.000m rather than $7.692m and omitted the O6 $7.000m cell. The detailed schedules already used the correct figures. Correct the comparison table only. | **Confirmed** | **Yes** | Exact: O1–O6 **+$0.0000** each; weighted **+$0.0000**. |
| **R2** | Assumption | The $40.344m October 1–November 12 cash-use deduction is a linear extrapolation from Q3, not reported cash use. Retain it as a labeled estimate until a later filing provides the balance. | **Unresolved** | No | Zero-use estimate: O1 **+$0.2648**, O2 **+$0.2648**, O3 **+$0.0000** floored, O4 **+$0.2648**, O5/O6 **+$0.0000** floored; weighted **+$0.1589**. |
| **R3** | Assumption | Forecast book losses were treated as equal tax NOL additions, although the 2025 10-K reports $517.2m of unamortized domestic R&D, unresolved final tax elections, credit expirations, and no Section 382 analysis through 2025. The terminal simultaneously discards remaining tax shields. Rebuild from tax-basis forecasts when those inputs exist. | **Unresolved** | No | O1–O4 and weighted effect cannot be computed: missing tax-basis deductions, attribute vintages, final elections, and Section 382 limits make the explicit and terminal effects offsetting and indeterminate. O5/O6 **$0.0000** after the floor. |
| **R4** | Assumption | The debt schedule combines 11.1% effective interest with a static carrying balance and repayment at $73.731m, while Note 10 reports $75.000m principal, a $3.563m exit fee, and accretion of discounts and fees. Future models should separate cash interest, accretion, fees, and refinancing. | **Partly confirmed** | No | Maturity-only estimate: O3 **$0.0000** reported after floor, O4 **−$0.0201**, O5 **$0.0000** after floor; partial weighted effect **−$0.0016**. O1/O2 and complete weighted effect cannot be computed without future SOFR, draw fees, and refinancing terms. |
| **R5** | Assumption | O1/O2 require 2,295 additional HAE treatments after period 5 and roughly 380 annually thereafter; O3 requires 439 after period 5. The one-time treatment consumes repeat demand, while no primary source quantifies incident, deferred, expanded-label, or international flow. Retain as judgment, not fact. | **Unresolved** | No | O1/O2/O3 and weighted effect cannot be computed because the required patient-flow inputs are undisclosed. O4–O6 **$0.0000**. |
| **R6** | Assumption | Lonvo-z and nex-z price, COGS, payer terms, and working capital remain unannounced or uncontracted. The company states that payer value depends on final label, pricing, and policies. Replace them only when launch evidence becomes observable. | **Unresolved** | No | O1–O4 and weighted effect are indeterminate and could be positive or negative; O5/O6 **$0.0000**. |
| **R7** | Outside discrepancy | The November 12 data show encouraging durability but only four patients at the farthest follow-up and do not establish approval or commercial conversion. They were already included in the prior stages; reject using them to raise probabilities again. | **Rejected** | No | O1–O6 and weighted **+$0.0000**. |
| **R8** | Assumption | Challenge to moat classification rejected: issued licensed IP is already outcome-dependent, the evidence base is already time-boxed, and no terminal return exceeds \(r\). No terminal value depends on a structural moat claim. | **Rejected** | No | O1–O6 and weighted **+$0.0000**. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 — Dual franchise | $13.2150 | **$13.2150** |
| O2 — HAE franchise | $4.2502 | **$4.2502** |
| O3 — HAE niche | $0.0000; unfloored $(3.8509) | **$0.0000; unfloored $(3.8509)** |
| O4 — ATTR rescue | $0.5211 | **$0.5211** |
| O5 — Funded reset | $0.0000; unfloored $(3.4354) | **$0.0000; unfloored $(3.4354)** |
| O6 — Distressed exit | $0.0000; unfloored $(1.1795) | **$0.0000; unfloored $(1.1795)** |
| **Probability-weighted total** | **$4.0448** | **$4.0448** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 20% | **$13.2150** |
| O2 | HAE franchise | 32% | **$4.2502** |
| O3 | HAE niche | 20% | **$0.0000** |
| O4 | ATTR rescue | 8% | **$0.5211** |
| O5 | Funded reset | 14% | **$0.0000** |
| O6 | Distressed exit | 6% | **$0.0000** |
|  | **Weighted scenario value** | **100%** | **$4.0448** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O4 | 8% → 8% | $0.5211 → $0.5211 |
| R1 | O6 | 6% → 6% | $0.0000 → $0.0000 |