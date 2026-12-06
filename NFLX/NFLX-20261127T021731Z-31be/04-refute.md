# Netflix, Inc. (NFLX) — Refute stage

The analysis had two valuation defects and one sensitivity-formula error. Correcting them reduces probability-weighted value from **$62.64 to $61.66 per share**, a **$0.98 decrease**. I found no evidence requiring a change to the five outcomes or their probabilities.

Amounts are USD millions unless stated otherwise. **S** means sourced, **D** derived, and **J** judgment. External sources were retrieved November 26, 2026.

## Findings

### Reproduction checks

I re-derived the trailing baseline as FY2025 plus 9M 2026 less 9M 2025:

- Revenue: **$49,734.633 D**
- Operating income: **$15,564.870 D**
- GAAP net income: **$14,766.653 D**
- Content plus other D&A: **$17,921.087 D**
- Capex: **$932.875 D**
- SBC: **$540.064 D**

These reproduce the research stage exactly from Netflix’s 2025 statements and September 2026 10-Q [A1, pp. 3–6 and 25; A2, pp. 20–22 and 39–43].

The discount rate is also correct: Treasury’s November 25, 2026 nominal ten-year par yield was **4.85% S**, and Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied premium was **4.41% S**, giving `r = 0.0485 + 0.0441 = 0.0926 D` [A4; A5]. Outcome probabilities total **1.00 D**.

Using the original drivers, my independent recomputation reproduced all submitted per-share values exactly. On the corrected schedules:

- Period-1 revenue independently matches the model to the last decimal: O1 **$55,840.495m**, O2 **$57,026.651m**, O3 **$53,878.383m**, and O4 **$51,104.979m D**.
- The bridge correctly combines 35/92 of guided Q4 2026 with 330/365 of scenario FY2027. Netflix guided Q4 revenue to **$13.442bn S**, FY2026 revenue to **$51.1bn S**, and FY2026 margin to **31.5% S** [A3, pp. 1–2].
- Maximum owner-cash-flow identity difference was below **$0.000000000000000000000001m D**.
- Every balance-sheet check was exactly zero; maximum equity-roll difference was below **$0.000000000000000000000013m D**.
- The terminal formula itself was correct: period-11 net investment was calculated from `(g/R) × period-11 NOPAT`, and terminal value was discounted from period 10.
- SBC remained an expense and was not added back. Cash content spending, content additions, amortization and content liabilities rolled consistently.

Calculations are reproducible in [04-refute-audit.ps1](/C:/Users/Dylan/projects/company-reports/NFLX/NFLX-20261127T021731Z-31be/workings/04-refute-audit.ps1); corrected schedules are in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/NFLX/NFLX-20261127T021731Z-31be/workings/03-model-dcf.ps1).

### R1 — Explicit reinvestment did not fade to terminal reinvestment

Although the terminal formula was right, period-10 reinvestment was materially below the amount suddenly required in period 11:

| ID | Original P10 net investment | P11 `g/R × NOPAT` | Unmodeled step | Step as % of P10 revenue |
|---|---:|---:|---:|---:|
| O1 | $1,888.641 | $5,999.445 | $4,110.804 | 4.1551% |
| O2, original 20% R | $6,712.458 | $8,120.626 | $1,408.168 | 1.1686% |
| O3 | $962.225 | $3,464.007 | $2,501.782 | 3.3729% |
| O4 | $628.123 | $1,622.368 | $994.245 | 1.8772% |

This contradicted the stated fade: a perpetually growing business cannot enter the terminal period requiring several billion dollars of extra annual investment without that investment appearing in the explicit forecast. Netflix’s filings reinforce that content reinvestment is recurring: it reported **$25.223bn S** of content obligations at September 30, including **$19.6bn S** not yet recognized on the balance sheet [A1, Note 9, p. 19].

I corrected the explicit forecast by linearly adding the missing reinvestment during periods 6–10. It is classified as cash content/product reinvestment because that is Netflix’s dominant capitalized operating investment. The precise classification and fade path are **J**; the required terminal amount is **D** from `g/R × NOPAT`.

Revised cash-content/product spending as a percentage of revenue:

| ID | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|
| O1 | 34.8310% | 35.4620% | 35.9931% | 36.6241% | 37.1551% |
| O2 | 35.8835% | 35.7670% | 35.8504% | 35.8339% | 35.9174% |
| O3 | 36.4746% | 37.0492% | 37.6237% | 38.1983% | 38.8729% |
| O4 | 34.3754% | 36.7509% | 39.1263% | 41.0017% | 42.3772% |

Corrected P10 versus P11 net investment is:

- O1: **$5,999.463m versus $5,999.445m D**
- O2: **$9,022.894m versus $9,022.918m D**
- O3: **$3,464.015m versus $3,464.007m D**
- O4: **$1,622.385m versus $1,622.368m D**

The remaining differences are below $0.03m and result from displaying the revised ratios to six decimal places.

### R2 — O2’s incremental return benchmark was unsupported

O2 used `R = 20%`, two percentage points above O1, based on an advertising-platform moat. The evidence supports advertising as a possible causal outcome, but not the incremental consolidated return:

- Netflix reduced expected 2026 advertising revenue from approximately **$3.0bn to $2.7bn S** because product capabilities rolled out more slowly than expected [A3, p. 2].
- The $2.7bn expectation is only about **5.3% D** of guided FY2026 revenue, and Netflix discloses neither advertising contribution profit nor advertising invested capital.
- Netflix reports one operating segment and allocates capital using consolidated margin and net income, preventing a segment-level return calculation [A1, Note 12, p. 25].
- Alphabet describes YouTube as a creator-viewer-advertiser flywheel and says subscriptions complement advertising, but it does not disclose a YouTube return on new capital. Its Google Services margin also includes Search and other businesses, so it is only a qualitative comparable [A7, YouTube section].

I therefore reduced O2’s `R` from **20% to 18% J**, matching O1’s return supported by the existing company-wide scale moat. This raises O2’s terminal reinvestment share from **20.0000% to 22.2222% D** of NOPAT and reduces O2 from **$95.9411 to $94.8696** before the R1 fade correction.

Netflix’s normalized 2025 ROIC remains a useful but imperfect benchmark:

- Normalized EBIT: `$13,326.603m + $619.000m Brazil charge = $13,945.603m D`
- NOPAT at 19%: **$11,295.938m D**
- Average 2024–2025 invested capital after excess cash: **$33,483.899m D**
- Normalized ROIC: **33.7354% D**

The Brazil charge is disclosed in the 2025 10-K [A2, Note 9, p. 60]. This historical ROIC is not an incremental return and excludes unrecognized content commitments; consequently, the retained O1/O2 **18% J** and O3 **14% J** figures remain judgments, albeit substantial haircuts to the benchmark.

### R3 — “No new borrowing” incorrectly suppressed repayments

The model originally set net borrowing to zero in every period when running the no-new-borrowing sensitivity. That also eliminated repayment when `L × net investment` was negative.

The corrected rule is:

`net borrowing = min(0, L × net investment)` when new borrowing is prohibited.

Thus positive investment receives no new debt, while negative investment still repays debt. Only O4 was affected because it has negative investment in the retrenchment years. On otherwise corrected O4 schedules, the no-borrowing sensitivity falls from **$27.6002 to $27.1692 D**. Base outcome values and weighted value are unaffected.

### Outcomes and probabilities

No outcome or probability changes are supported:

- O1 is caused by the existing subscription-led scale loop continuing.
- O2 requires a new advertiser-viewer strategic-position moat; it is not merely a higher-growth O1.
- O3 assumes attention saturation while the cost-and-scale moat survives.
- O4 assumes that moat fails, producing a different competitive mechanism rather than simply a lower O3 forecast.
- O5 transfers control to creditors and therefore cannot be represented as a more severe going-concern case.

Netflix’s evidence remains genuinely two-sided: management reported improved churn and broad regional growth, but also acknowledged concern about view-hour growth and missed its former advertising target [A3, pp. 1–4]. The probability rationales therefore remain internally consistent, and broad macroeconomic or regulatory shocks properly remain conditions inside the outcomes.

### Moat retest

The existing company-wide cost-and-scale moat passes the gate for O1 and O3:

- Netflix’s core streaming service represents nearly all revenue and most spending, and management describes global distribution and an audience approaching one billion people [A3, pp. 2–3].
- More than one-third of viewing is now non-English, supporting global commissioning and content travel [A3, p. 3].
- Netflix owns the Open Connect delivery network, which is an operating cost and distribution advantage [A2, MD&A, p. 21].
- It currently earns high consolidated margins and distributes one slate across many regions.

Counterevidence remains material: consumers can change plans at any time, competition for time and content is intense, and more than 90% of a typical content asset is amortized within four years [A2, Business p. 1 and content accounting policy]. These limitations support the research stage’s conclusion that customer captivity is weaker and individual rights are time-boxed. Neither is being used to justify terminal `R`.

O2’s prospective ad moat remains outcome-dependent and can still distinguish O2 from O1, but it no longer earns an additional two-point `R` premium without disclosed segment economics.

### Other challenged economics that held

- **Cash and debt bridge:** The July prospectus said proceeds were intended to repay the $1bn 4.375% notes at their November 2026 maturity [A6, pp. S-2 and S-9]. There is no post-maturity balance sheet proving which cash account funded repayment, but no contrary evidence supports reversing the model’s equal $1bn reduction to cash and debt. It remains a disclosed judgment.
- **Liquidity:** At September 30 Netflix had no revolver borrowing and complied with debt and revolver covenants [A1, Note 7, pp. 13–14]. This supports keeping O5 at 5%, not removing it.
- **O5 recovery:** The submitted recovery produces an **$8.083bn negative common residual** before any claim for $19.6bn of unrecognized content commitments. Recovery percentages, contract rejection damages and rights transferability lack disclosed appraisals, so the exact unfloored loss cannot be established. Nothing sourced establishes a positive middle-case common recovery; value remains floored at zero.
- **Shares:** The required constant share count remains **4,195.127m**, Netflix’s Q3 diluted weighted-average shares [A1, p. 3]. This is not a valuation-date snapshot: September 30 actual shares were approximately 4.106bn, and no exact valuation-date treasury-stock-method diluted count is disclosed. The constant research-stage count is a required policy convention rather than a corrected finding.
- **Excess assets and debt share:** The model’s **$4,667.953m** excess assets and `L = 36.470041%` reproduce from the September balance sheet, the $1bn maturity bridge and the judgmental 5% minimum-cash ratio.
- **Post-valuation evidence:** The valuation and retrieval dates are both November 26, 2026, so there is no elapsed post-valuation period. The SEC issuer record showed no later substantive results filing than the October 20–21 Q3 8-K and 10-Q [A8].

## Corrections and revised valuation

Constants remain unchanged: `r = 9.26%`, diluted shares **4,195.127m**, excess assets **$4,667.953m**, and `L = 36.470041%`.

Corrected valuation bridges are:

- **O1:** explicit cash-flow PV **$118,136.832m** + terminal PV **$185,408.191m** + excess assets **$4,667.953m** = equity value **$308,212.976m**, or **$73.4693 per share D**.
- **O2:** explicit PV **$129,658.550m** + terminal PV **$260,924.404m** + excess assets **$4,667.953m** = **$395,250.907m**, or **$94.2167 per share D**.
- **O3:** explicit PV **$92,110.533m** + terminal PV **$99,124.183m** + excess assets **$4,667.953m** = **$195,902.670m**, or **$46.6977 per share D**.
- **O4:** explicit PV **$67,113.696m** + terminal PV **$45,518.704m** + excess assets **$4,667.953m** = **$117,300.354m**, or **$27.9611 per share D**.
- **O5:** unfloored **−$1.9268**, floored at **$0.00 D**.

Terminal economics after correction are O1 `g=3.5%, R=18%, g/R=19.4444%`; O2 `g=4%, R=18%, g/R=22.2222%`; O3 `g=2.5%, R=14%, g/R=17.8571%`; and O4 `g=1.5%, R=r=9.26%, g/R=16.1987%`.

## Source register

All sources were retrieved November 26, 2026.

- **A1 — U.S. SEC, Netflix, Inc., Form 10-Q for September 30, 2026, accession 0001065280-26-000291.** Statements pp. 3–6; content Note 5; debt Note 7 pp. 13–14; commitments Note 9 p. 19; tax and segment Notes 11–12 p. 25; MD&A, including contractual obligations, pp. 28–35. [Filing](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm)
- **A2 — U.S. SEC, Netflix, Inc., 2025 Form 10-K, accession 0001065280-26-000034.** Business p. 1; MD&A pp. 20–28; statements pp. 39–43; content and lease accounting notes; Brazil contingency Note 9 p. 60; tax Note 11 pp. 65–67; segment Note 13. [Filing](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm)
- **A3 — U.S. SEC, Netflix, Inc., “Q3 2026 Shareholder Letter,” Exhibit 99.1, accession 0001065280-26-000290.** Results, guidance, advertising, engagement and strategy pp. 1–4. [Exhibit](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm)
- **A4 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** 2026 table, maturity headings and November 25 row, 10-year column. [Table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **A5 — Aswath Damodaran, Damodaran Online, “Equity Risk Premiums.”** November 1, 2026 update, trailing-12-month adjusted-payout implied premium. [Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- **A6 — U.S. SEC, Netflix, Inc., 2026 Form 424B5.** Cover and use of proceeds, particularly pp. S-2 and S-9. [Prospectus](https://www.sec.gov/Archives/edgar/data/1065280/000119312526310568/d171956d424b5.htm)
- **A7 — Alphabet Investor Relations, “2026 Q3 Earnings Call,” October 28, 2026.** YouTube creator-viewer-advertiser flywheel and subscription discussion. [Transcript](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/)
- **A8 — U.S. SEC, Netflix, Inc. EDGAR issuer page.** Filing table through the valuation-date retrieval cutoff. [Issuer record](https://www.sec.gov/edgar/browse/?CIK=0001065280)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Period-10 net investment was $0.99bn–$4.11bn below period-11 `g/R × NOPAT`, contradicting the stated fade; model schedules and recurring content obligations in A1, Note 9. | Confirmed; applied | **−$0.81/share** |
| R2 | Assumption | O2’s 20% R lacked segment returns or a numerical peer benchmark; ads were only about 5.3% of guided revenue and the target was reduced because of product delays [A1, Note 12; A3, p. 2; A7]. | Confirmed; applied | **−$0.16/share** |
| R3 | Calculation error | The no-new-borrowing sensitivity set repayments to zero when net investment was negative; reproduced in O4. | Confirmed; applied | **$0.00** base weighted value; sensitivity only |
| R4 | Assumption | The objection that O1/O2 and O3/O4 are merely numerical tails is not supported because they assume different moat mechanisms; O5 separately transfers control to creditors [A1–A3]. | Rejected | $0.00 |
| R5 | Assumption | The objection that O1/O3 lack any terminal moat is not supported by current global distribution, Open Connect and content scale, although consumer switching and short-lived rights limit durability [A2–A3]. | Rejected | $0.00 |
| R6 | Assumption | The objection that the $1bn post-maturity cash/debt bridge must be reversed is not supported; repayment was the stated use of proceeds, though no post-maturity balance sheet exists [A6, pp. S-2 and S-9]. | Rejected | $0.00 |
| R7 | Assumption | A positive O5 common recovery cannot be established without rights appraisals and executory-contract treatment; the stated case is already negative before unrecognized content claims [A1, Note 9]. | Rejected | $0.00 |

## Workings

Submitted values and independent recomputation use the original, uncorrected drivers.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $74.6153 | $74.6153 |
| O2 | $95.9411 | $95.9411 |
| O3 | $47.3875 | $47.3875 |
| O4 | $28.2466 | $28.2466 |
| O5 | −$1.9268 unfloored; $0.0000 floored | −$1.9268 unfloored; $0.0000 floored |

## Sensitivities

Corrected per-share values for every changed going-concern outcome.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $89.34 | $62.32 | $69.11 | $71.31 |
| O2 | $117.88 | $78.18 | $87.07 | $87.96 |
| O3 | $54.52 | $40.89 | $44.35 | $47.88 |
| O4 | $31.24 | $25.36 | $27.17 | $27.12 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core Compounds | 0.45 | $73.47 |
| O2 | Ad Flywheel | 0.15 | $94.22 |
| O3 | Attention Ceiling | 0.25 | $46.70 |
| O4 | Moat Erosion | 0.10 | $27.96 |
| O5 | Funding Break | 0.05 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$61.66** |

## Change log

O2’s corrections are allocated sequentially: R2 first, then R1.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R2 | O2 | 0.15 → 0.15 | $95.9411 → $94.8696 |
| R1 | O1 | 0.45 → 0.45 | $74.6153 → $73.4693 |
| R1 | O2 | 0.15 → 0.15 | $94.8696 → $94.2167 |
| R1 | O3 | 0.25 → 0.25 | $47.3875 → $46.6977 |
| R1 | O4 | 0.10 → 0.10 | $28.2466 → $27.9611 |
| R3 | O4 | 0.10 → 0.10 | Base $27.9611 → $27.9611; no-borrowing $27.6002 → $27.1692 |