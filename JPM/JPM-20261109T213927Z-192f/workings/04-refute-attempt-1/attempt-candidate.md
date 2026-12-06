# JPMorgan Chase & Co. — Refute stage

All financial amounts are USD millions except per-share figures. `[F]` denotes a sourced fact, `[D]` a derived amount and `[J]` a judgment. Sources were retrieved November 9, 2026, approximately 4:39–4:42 p.m. CST.

The valuation result survives independent recomputation: **$278.89 per share probability-weighted**, with every outcome value and probability unchanged. I confirmed three errors that affect supporting calculations but not the reported outcome values:

1. Terminal return on new capital was calculated from common income rather than NOPAT.
2. The “P6 ratios held” sensitivity did not actually hold all P6 ratios.
3. O5 assumed an unsupported 25% P1 lender share; setting it to zero makes its already-negative unfloored value more negative, but the common-equity floor still produces $0.

I also confirmed two presentation/model-validation defects: the detailed partition variables were replaced by judgmental binary flags, and the P1 calendar components were backsolved from annual revenue rather than independently forecasting the component periods. Neither provides sourced evidence for changing an outcome or probability.

## Findings

### R1 — Terminal RONIC used the wrong numerator and reinvestment base

The model calculated:

\[
\text{reinvestment rate}=
\frac{\text{owner-funded investment}}{\text{common NI}},
\qquad
\text{RONIC}=\frac{g}{\text{reinvestment rate}}
\]

and its balance-sheet return from the change in common NI divided by owner-funded investment. That is an incremental common-equity return, not the required return on total new operating capital measured on NOPAT.

I recomputed:

\[
\begin{aligned}
NOPAT_t={}&(\text{reported net revenue}
+\text{modeled corporate-debt interest}\\
&-\text{expense}-\text{provision}-\text{other loss})
(1-\text{tax rate}),\\
\text{reinvestment rate}&=\frac{\text{total net investment}_{11}}{NOPAT_{11}},\\
\text{growth-implied RONIC}&=\frac{g}{\text{reinvestment rate}},\\
\text{balance-sheet RONIC}
&=\frac{NOPAT_{11}-NOPAT_{10}}{\text{net investment}_{11}}.
\end{aligned}
\]

Using the model’s filed-debt classification:

| Outcome | Previously reported `g/rate` | Previously reported BS RONIC | Terminal NOPAT [D] | Terminal net investment [D] | Correct `g/rate` RONIC [D] | Correct BS RONIC [D] |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 16.84% | 16.47% | 136,094.9 | 43,993.4 | **9.2806%** | **9.0186%** |
| O2 | 15.51% | 15.21% | 113,985.3 | 36,557.3 | **8.7304%** | **8.5075%** |
| O3 | 8.45% | 7.92% | 57,973.8 | 9,309.5 | **6.2273%** | **6.1657%** |
| O4 | 12.73% | 12.16% | 95,925.1 | 25,195.9 | **7.6143%** | **7.3346%** |

No corrected terminal RONIC exceeds the **9.29%** hurdle. O1 is approximately equal but remains 0.0094 percentage point below it. The earlier assertion that O1, O2 and O4 require moat-supported returns above the hurdle is therefore withdrawn.

This is a diagnostic calculation error, not a cash-flow error: common NI, owner cash, terminal cash flow and fair value do not change.

### R2 — The pre-fade sensitivity did not hold the ratios it claimed

The prior calculation retained scheduled provision dollars after P6 and retained scheduled driver-growth paths. It therefore did not represent “P6 ratios held through P7–terminal.”

The corrected strict test holds P6 segment growth rates, deposit/card/AWM yields, RWA growth, expense, provision, other-loss, tax, D&A and capex ratios through P7–P10. Terminal growth remains the stated outcome-specific `g`, with P6 operating ratios. D&A and capex do not change owner cash under the model’s residual-other-reinvestment reconciliation, but they were nevertheless held consistently.

| Outcome | Reported P6-ratio sensitivity | Corrected sensitivity [D] | Signed change [D] |
|---|---:|---:|---:|
| O1 | $354.95 | **$366.45** | **+$11.49** |
| O2 | 294.77 | **301.38** | **+6.62** |
| O3 | 153.41 | **158.21** | **+4.79** |
| O4 | 170.81 | **175.40** | **+4.59** |
| O5 | 0.00 | **0.00** | **0.00** |
| Probability-weighted sensitivity | 280.52 | **288.11** | **+7.59** |

These are sensitivity values, not revised outcome values. Base fair values remain unchanged.

### R3 — O5’s 25% P1 lender share was unsupported

The model used a 25% lender share in O5 P1 and zero thereafter. Its cited resolution evidence establishes that parent equity and debt absorb losses in resolution, but it does not establish lenders providing new funding equal to 25% of investment immediately before failure. The weigh-stage O5 mechanism instead says ordinary unsecured financing is unavailable or insufficient.

JPM’s resolution plan states that parent shareholders and creditors absorb firm losses, while the continuing operating entities are recapitalized from pre-positioned resources. [F] See [JPMorgan Chase, 2025 Resolution Plan, “Single Point of Entry,” p. 11](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2025/2025-resolution-plan-public-filing/resolution-plan-public-filing.pdf) and [JPM Fixed Income, “TLAC: Resolution Related Considerations”](https://www.jpmorganchase.com/ir/fixed-income).

I therefore set O5 net borrowing to zero from P1:

| Measure | Before | Corrected |
|---|---:|---:|
| P1 net borrowing | 18,077.3 | **0** |
| P1 owner cash | (87,935.1) | **(106,012.5)** |
| PV of removed borrowing | — | **(16,540.7)** |
| Unfloored equity value | (722,050.3) | **(738,591.0)** |
| Unfloored per share | $(271.45) | **$(277.66)** |
| Reported value after common-equity floor | $0.00 | **$0.00** |

The weighted reported value is unchanged; the weighted unfloored effect is negative $0.06 per share.

### R4 — Partition-rule flags do not forecast all tested variables

The ordered partition remains mutually exclusive and exhaustive:

1. O5 resolution;
2. O3 sustained barrier loss;
3. O4 capital reset;
4. O1 investment maturation;
5. O2 residual.

The defect lies in schedule validation, not the partition’s logical coverage.

The model forecasts deposit share, checking growth, loss rates, ROTCE and an exogenous CET1 path, but substitutes binary flags for several required variables:

- Branch-cohort break-even and incremental relationship economics.
- Apple economic profit and portfolio charge-offs relative to transaction pricing and reserves.
- AWM organic flows, CIB fee wallet and both segment ROEs.
- Technology unit costs, productivity offsets and cumulative revenue-versus-expense growth.
- The individual custody, payments, deposit, fee-wallet and flow measures underlying customer captivity.
- Client share and competitive-attribution evidence underlying scale failure.
- A CET1 capital reconciliation to the operating balance sheet.

Consequently, O1’s four maturation passes and O3’s captivity/scale failures cannot be independently reproduced from their schedules. O2’s residual status inherits that limitation. O4’s loss-rate and ROTCE tests are reproducible, but its CET1 path is an unconnected scenario input.

I withdraw the claim that every partition variable was forecast. The values remain conditional representative paths. No primary evidence establishes that a different outcome or probability is correct, so the outcome set remains unchanged. The per-share effect cannot be calculated without the omitted future operating variables.

### R5 — The P1 calendar bridge was a decomposition, not a construction

The model says P1 revenue was built from:

- 52 remaining days of Q4 2026;
- nine months of 2027; and
- 40 days of Q4 2027.

In the calculation, however, annual P1 revenue was first generated from full-year segment-driver assumptions. The 2027 run rate was then algebraically solved to make the three calendar components add back to that annual result.

The table is therefore a diagnostic decomposition, not independent component forecasting. JPM provided Q4 and preliminary 2027 NII guidance but no total-revenue guidance, so there is no sourced total-revenue replacement to apply. [F] See [JPMorgan Chase Q3 2026 earnings transcript, prepared remarks pp. 1–2](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf).

The underlying P1 revenue assumptions remain:

| Outcome | P1 revenue | Normalized Q3 annual run rate | Deviation |
|---|---:|---:|---:|
| O1 | 218,583 | 203,320 | +7.507% |
| O2 | 213,695 | 203,320 | +5.103% |
| O3 | 201,803 | 203,320 | (0.746%) |
| O4 | 190,890 | 203,320 | (6.114%) |
| O5 | 181,451 | 203,320 | (10.756%) |

O5’s greater-than-10% deviation was disclosed and tied to the resolution mechanism. The correction is to the description and evidence status, not the value.

### R6 — Structured-note financing classification remains unresolved

At September 30, 2026, JPM reported structured notes of:

- $154,004 in long-term debt;
- $14,995 in short-term borrowings; and
- $33,717 in deposits.

The filing says issuance was driven by client demand and shows that these liabilities are managed with associated derivative risks. [F] See [2026 Q3 Form 10-Q, funding pp. 56–58 and Note 3, structured-note table pp. 115–116](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

This raises a policy question over whether $168,999 presently classified as model debt is customer-linked operating funding. The filing does not, however, establish that these proceeds grow in a fixed relationship with a specified operating asset. Structured-note investors also remain exposed to JPM as issuer. I therefore do not reclassify them.

For completeness, reclassification would reduce debt from $531,499 to $362,500, `L` from 58.802788% to 49.328587%, and invested capital/RWA from 41.5091% to 33.7480%. It would not change O1–O4 owner cash under this model because:

\[
(1-L)\times \frac{IC}{RWA}
=\frac{\text{total equity}}{RWA}
\]

under either classification. O5 remains floored at zero. This unapplied sensitivity is not combined with the corrected weighted value.

### R7 — No moat reclassification is supported

I retested each classified advantage:

- The regulated deposit franchise presently delivers insured, installed customer funding.
- Corporate treasury, payments, custody and prime-brokerage integrations impose current migration, testing, approval and data costs.
- Dealer, custody and clearing businesses require present sunk capital, technology, membership and compliance infrastructure.
- Regulatory permissions are correctly caveated as barriers against unlicensed entrants, not differentiators from established global banks.

The research already excluded size, share, brand alone, technology spending, product quality, diversification, Apple, management and proprietary-data claims from moat status. The durability conditions expressly identify deposit substitution, open banking, technology imitation, regulation, client unbundling and operational failures.

No item requires reclassification. The corrected NOPAT analysis also removes the earlier claim that the terminal paths require above-hurdle RONIC. Moats continue to support the modeled persistence of revenue and margins, but no terminal excess-return assumption now needs separate justification.

## Corrections and independent checks

### Rate, shares and baseline

The rate remains:

\[
r=4.88\%+4.41\%=\mathbf{9.29\%}
\]

The 4.88% term is Treasury’s November 9, 2026 nominal 10-year par yield. [F] [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 9 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).

The 4.41% term is Damodaran’s November 1, 2026 trailing-12-month implied U.S. ERP with adjusted payout. [F] [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The share count remains 2,660.009509 million: 2,655.609509 million cover-page shares plus the latest-quarter 4.4 million dilutive impact. The filing reports 2,683.0 million diluted weighted-average shares for Q3, but that figure includes shares repurchased before quarter-end; period-end shares plus the current award dilution remains the better valuation-date estimate. [F/J] [2026 Q3 Form 10-Q, cover and Note 18, pp. 173–174](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

The TTM baseline independently reproduces:

| Line | FY2025 | 9M2026 | 9M2025 | TTM [D] |
|---|---:|---:|---:|---:|
| Revenue | 182,447 | 157,355 | 136,649 | **203,153** |
| Common NI | 55,681 | 51,837 | 42,991 | **64,527** |
| D&A | 8,821 | 7,584 | 6,509 | **9,896** |
| Fixed-asset investment proxy | 10,132 | 7,562.5 | 7,388 | **10,306.5** |
| Operating WC investment proxy | 244,341 | 271,541 | 340,743 | **175,139** |
| Long-term net borrowing | 12,661 | 34,021 | 6,402 | **40,280** |

Thus:

\[
64{,}527+9{,}896-10{,}306.5-175{,}139+40{,}280
=\mathbf{(70{,}742.5)}
\]

Sources are JPM’s [2025 Form 10-K, consolidated statements pp. 165–169](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm), [2026 Q3 Form 10-Q, consolidated statements pp. 92–96](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm), and [2025 Q3 Form 10-Q, consolidated cash-flow and income statements](https://www.sec.gov/Archives/edgar/data/19617/000162828025048859/jpm-20250930.htm).

The five-year common-NI, D&A, capex-proxy, working-capital and SBC ratios also rerun exactly from the 2021–2025 filings. No historical transcription error was found.

### DCF and balance-sheet recomputation

I independently rebuilt segment revenue, pretax income, common NI, RWA-linked investment, borrowing, owner cash, debt, common equity, operating liabilities, discount factors and terminal value from the stated driver arrays. I did not use the previously calculated annual owner-cash schedule as a calculation input.

| Outcome | PV P1–P10 [D] | PV terminal [D] | Unfloored equity [D] | Per share [D] |
|---|---:|---:|---:|---:|
| O1 | 386,497.3 | 546,950.0 | 933,447.2 | **$350.92** |
| O2 | 350,907.8 | 433,171.2 | 784,079.0 | **294.77** |
| O3 | 257,102.9 | 141,822.9 | 398,925.8 | **149.97** |
| O4 | 140,155.2 | 314,195.3 | 454,350.5 | **170.81** |
| O5 before R3 | (722,050.3) | — | (722,050.3) | **0.00** |
| O5 after R3 | (738,591.0) | — | (738,591.0) | **0.00** |

Each annual balance sheet satisfies:

\[
\text{assets}
-\text{operating liabilities}
-\text{debt}
-\text{common equity}
-\text{preferred equity}=0
\]

with a maximum reproduced error of $0.00000000 million.

Terminal cash is calculated from P11 owner cash, divided by `r−g`, and discounted ten periods. The O5 common-equity floor is correctly applied after calculating its negative unfloored value. The probabilities sum to exactly 1.0000000000.

### Outcome and probability challenge

The ordered partition resolves apparent overlaps correctly:

- Resolution overrides every operating path.
- Persistent barrier failure overrides a temporary capital reset.
- Capital reset is tested before investment maturation.
- O2 takes the complete residual.

A loss episode that later creates three consecutive barrier failures ending at P10 is ultimately O3, even if it appeared provisionally to be O4. That convention makes final assignment exclusive, although O4 is not necessarily “resolved immediately” as the earlier table suggested.

No omitted causal alternative requires a new outcome. Macroeconomic, regulatory, cyber, succession, card-cap, Apple and capital-rule developments remain cross-cutting conditions whose observable consequences are assigned through the ordered tests.

The probability rationales remain consistent with primary evidence: current deposit and relationship metrics do not establish structural erosion, while JPM’s capital and the Federal Reserve stress test support a survivable loss path more strongly than resolution. The 2026 supervisory stress test took JPM’s CET1 from 14.6% to a 12.6% minimum while modeling $95.0 billion of provisions. [F] [Federal Reserve, 2026 DFAST Results, Table A.17 p. 44](https://www.federalreserve.gov/publications/files/2026-dfast-results-20260624.pdf).

Because probabilities are subjective and no sourced contradiction or partition overlap was found, none is changed.

No company filing, regulator action or company announcement published after the November 9, 2026 valuation date was available by the stated retrieval time.

## Source register

| Publisher and source | Precise locator | Retrieved |
|---|---|---|
| [JPMorgan Chase, 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) | Cover; capital pp. 50–57; funding pp. 56–58; consolidated statements pp. 92–96; Note 3 pp. 115–116; Note 18 pp. 173–174 | Nov. 9, 2026, about 4:39 p.m. CST |
| [JPMorgan Chase, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) | Consolidated statements pp. 165–169; employee awards, premises/intangibles and long-term-debt notes | Same |
| JPM Forms 10-K for [2021](https://www.sec.gov/Archives/edgar/data/19617/000001961722000272/jpm-20211231.htm), [2022](https://www.sec.gov/Archives/edgar/data/19617/000001961723000231/jpm-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/19617/000001961724000225/jpm-20231231.htm) and [2024](https://www.sec.gov/Archives/edgar/data/19617/000001961725000270/jpm-20241231.htm) | Consolidated income/cash-flow statements and notes on premises, intangibles and share-based incentives | Same |
| [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | November 9, 2026 row, 10-year column | Same |
| [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 trailing-12-month adjusted-payout ERP | Same |
| [JPM Q3 2026 earnings transcript](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf) | Prepared remarks pp. 1–2 and Q&A | Same |
| [JPM 2025 Resolution Plan](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2025/2025-resolution-plan-public-filing/resolution-plan-public-filing.pdf) | Single Point of Entry description, p. 11 | Same |
| [Federal Reserve, 2026 DFAST Results](https://www.federalreserve.gov/publications/files/2026-dfast-results-20260624.pdf) | Table A.17, p. 44 | Same |

The reproducible audit is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/JPM/JPM-20261109T213927Z-192f/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal reinvestment and return used common NI and owner-funded investment, not NOPAT and total net investment. Correct RONIC is O1 9.28%, O2 8.73%, O3 6.23%, O4 7.61%; no outcome exceeds `r`. Correct the diagnostic and withdraw the above-hurdle claim. | Confirmed | Yes | Base values: O1–O5 **$0.00 each**; weighted **$0.00**. Diagnostic only. |
| R2 | Calculation error | The P6-ratio sensitivity retained scheduled provision dollars and growth paths. Holding P6 growth and operating ratios gives O1 $366.45, O2 $301.38, O3 $158.21, O4 $175.40. | Confirmed | Yes | Base values: **$0.00 each**, weighted **$0.00**. Sensitivity effect, exact: O1 **+$11.49**, O2 **+$6.62**, O3 **+$4.79**, O4 **+$4.59**, O5 **$0.00**; weighted **+$7.59**. |
| R3 | Assumption | O5’s 25% P1 lender share had no lender evidence and contradicted the outcome’s loss-of-market-access mechanism. Set P1 and later net borrowing to zero. | Confirmed | Yes | O5 reported **$0.00** because the floor binds; unfloored **−$6.22**. Weighted reported **$0.00**; weighted unfloored **−$0.06**. Other outcomes **$0.00**. |
| R4 | Assumption | O1/O3 partition passes use binary flags rather than forecasting the underlying branch, Apple, flow, wallet, segment-return, productivity, captivity and scale variables; O4 CET1 is not reconciled to the balance sheet. Withdraw the claim that all tests were forecast. | Confirmed | Yes, as a validation/disclosure correction | Cannot be computed: the missing future variables are the information needed to determine whether a representative path passes. No sourced basis changes current values or probabilities. |
| R5 | Assumption | P1’s calendar components were backsolved from annual revenue rather than independently forecast. Relabel the table as a decomposition; JPM supplied no total-revenue guide from which to replace the figures. | Confirmed | Yes, as a disclosure correction | O1–O5 **$0.00 each**; weighted **$0.00**. |
| R6 | Assumption | $168,999 of client-driven structured notes may resemble operating funding, but the filing does not establish asset-matched funding. Keep the filed debt classification pending evidence. | Unresolved | No | Unapplied sensitivity: O1–O5 and weighted **$0.00** under the model’s financing identity; `L` and schedule presentation would change. |
| R7 | Assumption | Reclassification of the four identified moats was tested. Current barriers, benefits and erosion conditions remain evidenced; non-moats were already excluded. | Rejected | No | O1–O5 **$0.00 each**; weighted **$0.00**. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $350.92 | **$350.92** |
| O2 | 294.77 | **294.77** |
| O3 | 149.97 | **149.97** |
| O4 | 170.81 | **170.81** |
| O5 | 0.00 | **0.00** |
| **Probability-weighted scenario value** | **$278.89** | **$278.89** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Investment flywheel | 30% | **$350.92** |
| O2 | Franchise compounding | 47% | **$294.77** |
| O3 | Moat erosion | 12% | **$149.97** |
| O4 | Capital reset | 10% | **$170.81** |
| O5 | Resolution event | 1% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$278.89** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1–O4 | Unchanged | Unchanged; terminal RONIC diagnostic corrected |
| R2 | O1–O5 | Unchanged | Unchanged; pre-fade sensitivity corrected |
| R3 | O5 | 1% → **1%** | $0.00 → **$0.00**; unfloored $(271.45) → **$(277.66)** |
| R4 | O1–O5 | Unchanged | Unchanged; partition-schedule validation qualified |
| R5 | O1–O5 | Unchanged | Unchanged; P1 calendar table relabeled as a decomposition |