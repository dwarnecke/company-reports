# HONA refute

The independent reconstruction confirms the O1–O3 headline valuations and all four probabilities. It identifies one valuation error: the restructuring path improperly charged common shareholders for corporate debt principal after default. Correcting that path raises O4 from $0.00 to approximately $0.40 per diluted share and the probability-weighted scenario value from $145.4430 to **$145.4510, or $145.45**.

Two additional calculation errors affect supporting disclosures, not the base valuation: the O3 PV/equity totals were transcribed incorrectly, and the pre-fade sensitivity froze time-boxed expenses that should have expired.

`[F]` denotes a sourced fact, `[D]` a reproduced calculation, and `[J]` a judgment. Calculations are reproduced in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/HONA/HONA-20261110T211346Z-79b6/workings/04-refute-recompute.ps1).

## Findings

### R1 — Restructuring charged corporate principal to common

The O4 schedule treated the unrefinanced $1.251 billion and $1.751 billion 2028–2029 maturities as contributions by existing common shareholders. That contradicts the special restructuring convention: O4 must be valued from pre-event common receipts plus common recovery, rather than an ordinary owner-funded operating statement.

The corrected representative path is:

- Declared dividend: $0.40 per common share, approximately $126.8 million `[F/D]`, payable December 4, 2026—24 days after the valuation date. [Q3 earnings release, p.1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/exhibit991q32026earningsre.htm)
- Discounted dividend receipt: $126.054 million `[D]`.
- Common recovery following the assumed restructuring: zero `[J]`, retained from the original model.
- The $558 million going-concern excess-cash amount is not added again: under this mechanism, remaining company cash belongs to the restructuring estate and is included in the zero-recovery judgment. The paid dividend is the only pre-event common receipt.
- Correct O4 value:

\[
\frac{126.8/317.7}{(1+0.0939)^{24/365}}
=\$0.396770\text{ per diluted share}
\]

The O4 ±100 bp values are $0.397010 and $0.396533. The weighted effect is \(0.02\times \$0.396770=\$0.007935\) per share.

### R2 — O3 supporting totals were transcribed incorrectly

The model document stated O3 PV of P1–P10 as $7,573 million and equity value as $13,598 million. The underlying schedule and independent reconstruction instead give:

- PV P1–P10: **$7,567.563 million** `[D]`.
- PV terminal value: **$5,467.118 million** `[D]`.
- Excess assets: $558 million.
- Equity value: **$13,592.681 million** `[D]`.
- Per share: **$42.784644** `[D]`.

The reported $42.78 headline used the correct underlying script value, so this correction has no per-share effect to the nearest cent.

### R3 — Pre-fade sensitivity froze dated costs

The sensitivity was described as holding P4 operating margins, D&A, capex, NWC, and other-reinvestment ratios through P10. Its implementation instead used the P4 array index for environmental expense, transaction expense, the trademark payment, tax, and interest as well. Most importantly, it continued the $225 million annual trademark payment after its five-year contractual payment period.

The corrected sensitivity freezes only the stated operating ratios while retaining each dated cost and financing path:

| Outcome | Reported pre-fade value | Corrected value | Difference |
|---|---:|---:|---:|
| O1 | $209.1915 | **$210.6978** | **+$1.5063** |
| O2 | $144.4432 | **$145.9494** | **+$1.5062** |
| O3 | $34.3177 | **$37.3948** | **+$3.0771** |
| Probability-weighted | $144.4600 | **$146.1717** | **+$1.7117** |

These are sensitivity corrections; base outcome values do not change.

## Baseline and rate recheck

The reported TTM baseline is correct. The figures come from the 2025 audited statements and nine-month 2026 comparative cash-flow and income statements. [Information Statement, financial statements and MD&A pp.116–133](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm); [Q3 10-Q, financial statements pp.6–7](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

| Line | FY2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 17,404 | 13,518 | 12,896 | **18,026** |
| Net income attributable to common | 2,687 | 1,606 | 2,265 | **2,028** |
| D&A | 412 | 355 | 303 | **464** |
| Capex | 504 | 428 | 372 | **560** |
| Working-capital investment/(release) | (357) | 940 | 644 | **(61)** |

The unnormalized owner-cash subtotal is therefore:

\[
2{,}028+464-560-(-61)=1{,}993
\]

This remains unnormalized because it precedes other identified reinvestment and net borrowing.

The hurdle rate also recomputes exactly:

- Treasury nominal 10-year par yield: 4.98% on November 10, 2026 `[F]`. [U.S. Treasury, Daily Treasury Par Yield Curve, 11/10/26 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- Damodaran trailing-12-month adjusted-payout implied ERP: 4.41% on November 1, 2026 `[F]`. [Damodaran ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- \(r=0.0498+0.0441=\mathbf{0.0939}\) `[D]`.

The probability total is exactly \(0.30+0.53+0.15+0.02=1.00\).

## Independent DCF reconstruction

The reconstruction re-entered the segment growth, margin, reinvestment, tax, interest, and terminal assumptions rather than reading the model’s calculated schedule. Each operating period used:

\[
OCF_t=NI_{\text{common},t}+D\&A_t-Capex_t-\Delta NWC_t-\text{other reinvestment}_t+\text{net borrowing}_t
\]

The balance sheet was independently rolled as:

\[
IC_t=NWC_t+PP\&E_t+Intangibles_t+Goodwill_t+Other_t
\]

and reconciled to opening invested capital plus cumulative net investment. The largest reproduced bridge error was zero; the largest balance error was \(10^{-24}\) million, numerical noise.

| Outcome | PV P1–P10 | PV terminal | Excess assets | Equity value | Recomputed per share | Maximum balance/bridge error |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 28,235.134 | 38,090.838 | 558 | 66,883.972 | **$210.525566** | 0 / 0 |
| O2 | 21,284.473 | 23,635.173 | 558 | 45,477.647 | **$143.146512** | \(10^{-24}\) / 0 |
| O3 | 7,567.563 | 5,467.118 | 558 | 13,592.681 | **$42.784644** | 0 / 0 |
| O4 | 126.054 pre-event receipt | 0 recovery | Not separately added | 126.054 | **$0.396770** | Not applicable |

Terminal calculations also reproduce the reported economics:

| Outcome | Terminal revenue | Terminal D&A | Terminal capex | WC investment | Other reinvestment | Implied RONIC |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 33,926 | 916 | 1,018 | 127 | 187 | 47.38% |
| O2 | 27,734 | 749 | 832 | 98 | 230 | 28.53% |
| O3 | 17,311 | 433 | 433 | 31 | 291 | 7.41% |

O1 and O2’s excess terminal returns remain supported directionally by certified platform switching costs, regulatory approvals, efficient scale, and installed-base service distribution. The filings do not provide a program-level historical ROIC with which to validate the exact 47.38% or 28.53% magnitudes, so that magnitude remains a judgment rather than a sourced fact. [Information Statement, Business and Competition pp.9–20 and Risk Factors pp.82–93](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

## Period-1 tests

The annual period-1 totals remain arithmetically sound, but the three dated “components” are allocations of an annual outcome path, not independently supported quarterly forecasts. No issuer guidance exists for the 2027 quarters.

| Test | O1 | O2 | O3 | Company anchor |
|---|---:|---:|---:|---:|
| Revenue | 19,400 | 18,931 | 18,459 | 18,497 derived 2026 midpoint; 18,576 Q3 annualized |
| Versus guidance midpoint | +4.882% | +2.348% | −0.207% |  |
| Versus Q3 run rate | +4.436% | +1.913% | −0.632% |  |
| Adjusted EBIT margin | 23.798% | 23.160% | 21.155% | 23.79% guidance-derived; 23.92% adjusted Q3 run rate |
| Versus Q3 run rate | −0.510% | −3.177% | −11.559% |  |
| Capex | 717.801 | 719.392 | 646.052 | Approximately 650 guidance |
| Versus guidance | +10.431% | +10.676% | −0.607% |  |
| D&A | 523.801 | 511.147 | 498.383 | 488 Q3 annualized |
| Versus run rate | +7.336% | +4.743% | +2.128% |  |
| Tax rate | 19% | 19% | 20% | 18%–19% guidance; 18.2% Q3 |

The prior justifications remain adequate:

- O1 and O2 revenue exceed the 2026 midpoint because 314 of the 365 period-1 days fall in 2027 and those outcomes assume continued supply improvement `[J]`.
- O1/O2 capex exceeds 2026 guidance by more than 10% because the paths continue supplier tooling, multi-sourcing, insourcing, and Tempe investment `[J]`.
- O3’s margin is more than 10% below the run rate because its mechanism is recurring delivery and program failure `[J]`.

Current guidance and Q3 results are sourced from the [Q3 earnings release, pp.1–2](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/exhibit991q32026earningsre.htm). The lack of independently supported quarterly 2027 components is retained as an unapplied limitation because there is no primary evidence from which to replace them.

## Outcomes, probabilities, and partition

No alternative supported by the primary evidence is omitted. The ordered rule remains mutually exclusive and exhaustive:

1. O4 receives every qualifying default, coercive recapitalization, bankruptcy, or insolvency-driven liquidation.
2. If O4 does not apply, O3 receives lasting multi-program or multi-segment franchise loss.
3. If neither applies, O1 requires every supply, aftermarket, and FY2030 economic test.
4. O2 receives every residual solvent, non-eroded future.

The schedules comply with this ordering:

| Forecast | Partition result |
|---|---|
| O1 | Provisionally O2 in P1–P4; passes O1 at P5 and thereafter |
| O2 | Passes O2 in every period |
| O3 | Provisionally O2 in P1–P3; passes O3 from P4 |
| O4 | Default test passes in P2 and has priority thereafter |

No schedule simultaneously passes two ordered final outcomes. Cross-cutting macro, legal, environmental, cyber, regulatory, acquisition, or geopolitical events are assigned according to their business consequence. The probabilities therefore remain 0.30/0.53/0.15/0.02.

## Competitive advantages

No moat reclassification is warranted.

- Certified platform content produces retained service and replacement demand because switching can require engineering, approval, testing, and recertification. Its erosion channels—fleet retirement, redesign, approved substitutes, open interfaces, and service failure—were identified.
- Existing product and repair approvals are current regulatory barriers, conditional on continuing compliance.
- Long, low-volume programs support efficient scale through sunk engineering, certification, qualification, and decades-long support commitments.
- Proprietary platform parts, documentation, interfaces, and more than 90 service locations support distribution control.
- Patents remain time-boxed because the filing does not provide an expiry schedule.
- The Honeywell name, installed-base size, backlog, broad portfolio, liquidity, and management capability were correctly excluded as independent moats.

The model does not rely on the time-boxed patent portfolio or Honeywell trademark licence for terminal excess returns. O3 assigns terminal RONIC below `r`, reflecting erosion of the structural benefits.

## Unresolved economic limitations

### Financing

The leverage calculation is correct:

\[
L=\frac{15{,}856}{23{,}032-558-9{,}665}
=\frac{15{,}856}{12{,}809}
=1.2378796159
\]

But primary evidence does not establish that lenders would provide 123.8% of every incremental dollar of investment. HONA had $4 billion of undrawn revolvers without financial covenants and investment-grade ratings, while management targeted medium-term leverage of approximately 2.5×. [Q3 10-Q, Note 9 pp.16–18](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm); [Investor Day slides 120–121](https://investor.honeywellaerospace.com/static-files/9bf56c71-cf2d-4d07-bbfc-6b8f4176067a)

The policy-prescribed financing also pushes after-borrowing owner-cash margins above the weigh-stage ranges:

| Outcome/period | Pre-borrow owner-cash margin | After-borrow margin |
|---|---:|---:|
| O1 P4 / P5 | 15.26% / 16.50% | 17.51% / 18.19% |
| O2 P4 / P5 | 11.72% / 12.55% | 14.93% / 15.05% |
| O3 P4 / P5 | 1.94% / 1.49% | 4.94% / 3.38% |

Because the financing convention is mandated and the evidence supplies no replacement lender share, no change is applied. The zero-net-borrowing values—$194.83, $128.22, and $33.54—show sensitivity but are not evidence-backed corrections.

### Excess cash

The $558 million amount depends on a $1.0 billion minimum operating balance judgment. Approximately $1.0 billion of reported cash was at foreign subsidiaries, and the filing does not provide jurisdictional, tax, restriction, or daily-liquidity information. [Q3 10-Q, balance sheet p.6 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

If none of the $558 million were accessible excess cash, the one-sided bound would be:

- O1, O2, and O3: **−$1.7564 per share each**.
- O4: no effect because no separate excess asset is included in its corrected recovery mechanism.
- Probability-weighted value: **−$1.7212 per share**.

This bound is not applied because the filing does not show that the cash is inaccessible.

### Share count

The 317.7 million denominator is the Q3 diluted weighted-average count, not an exact November 10 fully diluted count. The cover count was 317.031836 million; approximately 1.3 million RSUs and 4.2 million options were outstanding, with about 1.9 million awards antidilutive in Q3. [Q3 10-Q, cover, Note 7 and EPS note](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

No valuation-date treasury-stock calculation is disclosed, so no replacement count or signed effect can be established.

### Environmental cash timing

The $815 million accrual and management’s disclosure that aggregate cost could reach two to three times the accrual are verified. [Q3 10-Q, Note 16 p.28](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

The outcome schedules include $100–$250 million of annual environmental expense, but the filing does not establish the timing of cash payments, recoveries, or how much of the existing accrual those payments consume. A correction cannot be calculated without either omitting amounts already modeled or double-counting the accrual.

## Source and update check

All linked primary sources were retrieved November 10, 2026 during the research/model work and reviewed for this audit at approximately 16:06 CST.

- [SEC / Honeywell Aerospace, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm): cover; pp.6–7; Notes 7, 9 and 16; segment tables pp.30–32.
- [SEC / Honeywell Aerospace, Information Statement](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm): Business pp.9–20; Risk Factors pp.82–93; audited statements and MD&A pp.116–133.
- [SEC / Honeywell Aerospace, Q3 earnings release](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/exhibit991q32026earningsre.htm): pp.1–2.
- [Honeywell Aerospace Investor Day presentation](https://investor.honeywellaerospace.com/static-files/9bf56c71-cf2d-4d07-bbfc-6b8f4176067a): slides 115–121.
- [U.S. Treasury Daily Treasury Par Yield Curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): November 10, 2026 row.
- [Damodaran implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm): November 1, 2026 trailing-12-month adjusted-payout observation.
- [SEC HONA filing index](https://www.sec.gov/edgar/browse/?CIK=2089271): checked through approximately 16:06 CST. The latest issuer 10-Q and results 8-K remained dated October 28, 2026. Because the valuation and review dates are the same, this is necessarily an intraday update check.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | O4 charged common shareholders $1.251B and $1.751B of corporate principal after the assumed default, contrary to the restructuring-specific receipt-and-recovery rule. Remove those contributions; discount the declared $126.8M dividend to December 4; retain zero recovery and do not add estate cash separately. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 **+$0.3968 estimate**; weighted **+$0.0079 estimate** |
| R2 | Calculation error | The model document transcribed O3 PV P1–P10 as $7,573M and equity as $13,598M; the schedule independently sums to $7,567.563M and $13,592.681M. The exact $42.784644 headline value already used the correct calculation. | Confirmed | Yes | O1/O2/O3/O4 and weighted **+$0.00** to the cent |
| R3 | Calculation error | The pre-fade sensitivity froze dated environmental, trademark, interest, and tax arrays at P4, although its stated test freezes only operating ratios. The five-year trademark payment was thereby continued beyond its contractual schedule. | Confirmed | Yes | Base values: all outcomes and weighted **+$0.00**. Sensitivity: O1 **+$1.51**, O2 **+$1.51**, O3 **+$3.08**, weighted **+$1.71 estimate** |
| R4 | Assumption | The P1 2027 “components” are prorated allocations of annual outcome totals, not independent quarterly forecasts. No 2027 quarterly guidance or quantified contract supplies replacement inputs; annual P1 guidance/run-rate tests still pass subject to the disclosed O1/O2 capex and O3 margin judgments. | Partly confirmed | No | O1/O2/O3 and weighted effect **cannot be computed without quarterly 2027 evidence**; O4 $0.00 |
| R5 | Assumption | `L=123.79%` is arithmetically correct, but facilities, ratings, and a 2.5× leverage target do not establish lender willingness to fund 123.8% of incremental investment indefinitely. This pushes O1/O2 after-borrowing margins above their weigh-stage ranges. | Partly confirmed | No | Exact effect **cannot be computed without an evidence-backed lender share**. Zero-borrow sensitivity, not an applied effect: O1 −$15.69, O2 −$14.93, O3 −$9.25, weighted −$14.01; O4 $0.00 |
| R6 | Assumption | The $558M excess-cash amount depends on a $1.0B operating-cash judgment and incomplete foreign-cash accessibility evidence. The evidence does not prove the amount wrong. | Unresolved | No | If excess is zero: O1/O2/O3 **−$1.7564 bound each**; O4 $0.00; weighted **−$1.7212 bound** |
| R7 | Assumption | 317.7M is a quarterly diluted weighted average, not a valuation-date fully diluted count. Award, exercise-price, vesting, and treasury-stock details do not support a better date-specific denominator. | Unresolved | No | All outcomes and weighted effect **cannot be computed without a valuation-date diluted count** |
| R8 | Assumption | Environmental expense is modeled annually, but the filing does not establish cash-payment timing, recoveries, or the roll-forward of the existing $815M accrual. No omission or double count can be proved. | Unresolved | No | All outcomes and weighted effect **cannot be computed without cash timing and recovery evidence** |
| R9 | Assumption | Challenge that terminal excess returns rely on unprotected product merit: the model identifies certified switching costs, approvals, efficient scale, and service distribution; patents and the trademark are not used for terminal support. | Rejected | No | O1/O2/O3/O4 and weighted **$0.00** |
| R10 | Assumption | Challenge that outcomes overlap or omit futures: O4/O3/O1 are tested in priority order and O2 is the explicit residual; cross-cutting shocks are assigned by consequence. Schedule flags conform to that order. | Rejected | No | O1/O2/O3/O4 and weighted **$0.00** |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 — Installed-base unlock | $210.525566 | **$210.525566** |
| O2 — Costly capacity | $143.146512 | **$143.146512** |
| O3 — Franchise erosion | $42.784644 | **$42.784644** |
| O4 — Restructuring | $0.000000 | **$0.396770** |
| Probability-weighted scenario value | $145.443018 | **$145.450953** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Installed-base unlock | 0.30 | **$210.53** |
| O2 | Costly capacity | 0.53 | **$143.15** |
| O3 | Franchise erosion | 0.15 | **$42.78** |
| O4 | Restructuring | 0.02 | **$0.40** |
| **Probability-weighted scenario value** |  | **1.00** | **$145.45** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O4 | 0.02 → 0.02 | **$0.00 → $0.40** |
| R1 | Weighted | 1.00 → 1.00 | **$145.44 → $145.45** |
| R2 | O3 | 0.15 → 0.15 | $42.78 → $42.78; supporting PV/equity corrected |
| R3 | O1 | 0.30 → 0.30 | Base $210.53 → $210.53; pre-fade $209.19 → $210.70 |
| R3 | O2 | 0.53 → 0.53 | Base $143.15 → $143.15; pre-fade $144.44 → $145.95 |
| R3 | O3 | 0.15 → 0.15 | Base $42.78 → $42.78; pre-fade $34.32 → $37.39 |