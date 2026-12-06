# SPCX — Refute stage

The original $41.34 probability-weighted value is reduced to **$38.18 per share**. I found two reproducible calculation errors and two supported assumption corrections. Probabilities and outcome definitions remain unchanged.

Valuation date: **November 11, 2026**. Security: **Space Exploration Technologies Corp. Class A common stock, ticker SPCX, listed on Nasdaq and Nasdaq Texas**. Corrected constants are `r = 9.39%`, 14.114063709 billion diluted shares, **$49.101 billion excess assets**, and `L = 23.726328%`.

## Findings

### R1 — Terminal returns used inconsistent earnings bases

The model’s `g / reinvestment` calculation used net income after interest, while its balance-sheet return used pre-tax operating income. Neither is the required NOPAT measure. This is a reproduced formula error in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261111T225602Z-e1a5/workings/03-model-dcf.ps1:261).

| ID | Reported `g / reinvestment` using NI | Reported pre-tax incremental return | Corrected `g / reinvestment` using NOPAT | Incremental NOPAT return |
|---|---:|---:|---:|---:|
| O1 | 19.22% | 24.51% | 20.04% | 19.36% |
| O2 | 15.72% | 20.53% | 16.78% | 16.21% |
| O3 | 13.99% | 18.95% | 15.50% | 14.97% |
| O4 | 1.33% | 4.26% | 3.48% | 3.36% |

This changes the diagnostic, not the DCF cash flows, so the per-share effect is zero. It also makes the terminal-moat problem clearer: O1–O3 still earn returns above `r`.

### R2 — Operating cash was omitted from invested capital

The model withheld $25 billion from excess assets as minimum operating liquidity but omitted it from the invested-capital denominator used to calculate `L`. A cash balance classified as necessary for operations must be in operating invested capital.

The original formula was:

\[
L=\frac{38.989}{121.051}=32.208738\%.
\]

Using the model’s original $25 billion operating-cash judgment:

\[
L=\frac{38.989}{121.051+25.000}
=\mathbf{26.695469\%}.
\]

This is a calculation error because the same asset was treated as operating when determining excess assets and non-operating when determining invested capital. Correcting it reduces net borrowing, increases owner funding and slightly lowers subsequent interest expense. The exact effects are:

| ID | Before | After including $25bn operating cash in invested capital | Effect |
|---|---:|---:|---:|
| O1 | $91.1030 | $90.2919 | $(0.8112) |
| O2 | $54.1028 | $53.5146 | $(0.5882) |
| O3 | $22.1039 | $21.8548 | $(0.2491) |
| O4 | $0.00 | $0.00 | $0.00 after floor |
| O5 | $0.00 | $0.00 | $0.00 after floor |

Weighted effect: **$(0.4019) per share**.

### R3 — Unprotected rented-compute revenue received terminal excess returns

Research correctly classified SI construction speed and the installed compute footprint as a head start rather than a moat. The model nevertheless allowed the dominant rented-compute portion of O1 and O2 to earn terminal returns above `r`.

The primary evidence does not establish a durable barrier:

- SpaceX’s disclosed major compute arrangement can be terminated by either party on 90 days’ notice, with the customer retaining its models, content and data. [S2, pp. 24 and F-63]
- Management said it intends to rent third-party compute at approximately spot-market rates using short-term contracts. [S3, p. 11]
- CoreWeave independently reported more than 1.7 GW of active power, demonstrating that a 1.7 GW footprint is not itself a cornered resource or exclusive capability. [S9, “Continued Rapid Scaling”]
- Launch, Starlink and regulatory moats do not protect terrestrial rented-compute pricing. X/Grok/Cursor data and participation advantages can support applications and internal products, but not consolidated revenue attributed to rented compute.

I therefore require only the terminal incremental capital supporting modeled external-compute revenue to earn `r`. Years 1–10 are unchanged. Because the company does not disclose segment invested capital, existing terminal investment is allocated to compute by revenue share; the resulting effects are labeled estimates.

At the post-R2 leverage ratio:

| Input | O1 | O2 |
|---|---:|---:|
| Period-10 modeled compute revenue | $375.000bn | $260.000bn |
| Incremental compute NOPAT | $2.457bn | $1.682bn |
| Existing terminal net investment allocated to compute | $15.525bn | $10.764bn |
| Investment required at `r` | $26.170bn | $17.915bn |
| Additional terminal investment | $10.645bn | $7.151bn |
| Terminal owner-cash reduction | $7.804bn | $5.242bn |
| Per-share effect | **$(3.8260)** | **$(2.5702)** |

Weighted effect: **$(1.5082) per share**.

With all corrections applied, the terminal bridges become:

| ID | Net investment before → after | Net borrowing before → after | Owner cash before → after |
|---|---:|---:|---:|
| O1 | $23.391bn → $34.036bn | $5.550bn → $8.076bn | $111.524bn → $103.405bn |
| O2 | $16.063bn → $23.214bn | $3.811bn → $5.508bn | $60.676bn → $55.221bn |

### R4 — The $25 billion operating-liquidity reserve is stale

The Research stage supported $25 billion by reference to one quarter of cash operating costs and capex. Management subsequently guided to **$35–$40 billion of Q4 capex**, so capex alone now exceeds that reserve. [S3, p. 7]

Applying the same methodology with current evidence:

\[
\begin{aligned}
\text{Q3 cash operating cost}
 &=11.784-3.644-2.363\\
 &=5.777,\\
\text{Q4 capex midpoint}
 &=37.500,\\
\text{updated operating liquidity}
 &=5.777+37.500\\
 &=\mathbf{43.277}.
\end{aligned}
\]

This is a judgment, not a reported minimum. It reduces excess assets by $18.277 billion:

\[
67.378-18.277=\mathbf{49.101}.
\]

It also changes invested capital to $164.328 billion and therefore:

\[
L=\frac{38.989}{121.051+43.277}
=\mathbf{23.726328\%}.
\]

The combined incremental effects after R2 and R3 are:

| ID | Effect |
|---|---:|
| O1 | $(1.8868) |
| O2 | $(1.7158) |
| O3 | $(1.4291) |
| O4 | $0.00 after floor |
| O5 | $0.00 after floor |
| Weighted | **$(1.2487)** |

The cash-only component is $(1.29495) per positive-outcome share. The remainder arises from lower net borrowing and its interaction with the terminal-compute correction.

### R5 — D&A remains insufficiently supported

Period-1 D&A is set mechanically at 25% of revenue in every outcome and is 51%–241% above the latest-quarter annualized run rate:

| ID | Period-1 D&A | Difference from $14.576bn Q3 run rate |
|---|---:|---:|
| O1 | $49.660bn | +240.70% |
| O2 | $45.410bn | +211.54% |
| O3 | $26.885bn | +84.45% |
| O4 | $30.300bn | +107.88% |
| O5 | $22.000bn | +50.93% |

The filing reports $23.745 billion of construction in progress, principally servers, networking equipment and data-center infrastructure not yet in service. It also reports useful lives of 5–6 years for servers, 3–5 years for satellites and 20–25 years for data-center infrastructure. [S1, Note 5; S2, F-14]

That supports a sharp rise in D&A, but not the exact revenue-based schedule. I did not apply a correction because remaining asset vintages, installation dates and forecast capex mix are unavailable. Moreover, operating margins already include D&A; changing the add-back alone without restating EBIT would double-count the adjustment. The per-share effect therefore cannot be computed reliably.

## Corrections

### Corrected valuation bridge

| ID | Original | R2: cash in invested capital | R3: compute terminal return | R4: liquidity update | Corrected |
|---|---:|---:|---:|---:|---:|
| O1 | $91.1030 | $(0.8112) | $(3.8260) | $(1.8868) | **$84.5791** |
| O2 | $54.1028 | $(0.5882) | $(2.5702) | $(1.7158) | **$49.2286** |
| O3 | $22.1039 | $(0.2491) | — | $(1.4291) | **$20.4257** |
| O4 | $0.00 | — | — | — | **$0.00** |
| O5 | $0.00 | — | — | — | **$0.00** |
| Probability-weighted | $41.3375 | $(0.4019) | $(1.5082) | $(1.2487) | **$38.1787** |

### Corrected DCF components

| ID | PV of period cash flows | Adjusted PV of terminal value | Excess assets | Unfloored value per share | Reported value after floor |
|---|---:|---:|---:|---:|---:|
| O1 | $429.090bn | $715.564bn | $49.101bn | $84.579 | **$84.58** |
| O2 | $263.581bn | $382.134bn | $49.101bn | $49.229 | **$49.23** |
| O3 | $82.534bn | $156.654bn | $49.101bn | $20.426 | **$20.43** |
| O4 | $(88.277)bn | $(17.533)bn | $49.101bn | $(4.018) | **$0.00** |
| O5 | $(138.554)bn | — | $49.101bn | $(6.338) | **$0.00** |

### TTM baseline recheck

The original TTM results were correct. The first three columns below are sourced facts; TTM is derived as FY2025 + 9M2026 − 9M2025. Units are USD billions. [S1, financial statements and cash-flow statement; S2, audited financial statements]

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | $18.674 | $27.083 | $13.714 | **$32.043** |
| Net income attributable to common | $(4.937) | $(1.084) | $(2.590) | **$(3.431)** |
| D&A | $6.701 | $8.934 | $4.784 | **$10.851** |
| Capex | $20.737 | $48.069 | $13.846 | **$54.960** |
| Working-capital investment | $(2.089) | $(0.375) | $(0.455) | **$(2.009)** |
| SBC expense | $1.947 | $3.833 | $1.044 | **$4.736** |
| Other reinvestment | — | $0.866 | — | **$0.866** |
| Net borrowing | $8.902 | $11.719 | $4.720 | **$15.901** |

The independently reproduced owner-cash bridge is:

\[
-3.431+10.851-54.960-(-2.009)-0.866+15.901
=\mathbf{-30.496}.
\]

### Schedule and timing tests

The independent schedule reconstruction exactly reproduced every original DCF value before corrections. Maximum owner-cash, debt and invested-capital identity error was less than $5\times10^{-27}$ billion.

The model’s “operating balance sheet” is more accurately an invested-capital and debt rollforward, not a complete line-item operating balance sheet. Its algebra balances, but it could not detect the operating-cash omission until the source balance-sheet classification was rechecked.

Period-1 comparisons were:

| ID | Revenue | Operating margin | Capex | D&A | Revenue vs Q3 annualized | Capex vs Q3 annualized |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $198.640bn | 11.87% | $119.184bn | $49.660bn | +240.72% | +52.07% |
| O2 | $181.640bn | 11.77% | $105.351bn | $45.410bn | +211.56% | +34.42% |
| O3 | $107.540bn | 5.04% | $75.278bn | $26.885bn | +84.46% | −3.95% |
| O4 | $121.200bn | 6.86% | $109.080bn | $30.300bn | +107.89% | +39.18% |
| O5 | $88.000bn | (9.66%) | $85.008bn | $22.000bn | +50.94% | +8.47% |

The comparators are $58.300 billion Q3 annualized revenue, 27.55% normalized operating margin, $78.372 billion annualized capex and $14.576 billion annualized D&A. Management’s separate forward evidence is $33–$37 billion Q1 2027 revenue, $35–$40 billion Q4 capex and 13 GW or more of year-end 2027 compute. [S3, pp. 2 and 7]

Revenue and capex variances are aggressive but correspond to the retained outcome mechanisms. D&A is the unresolved exception recorded as R5.

Holding period-6 growth, margins and reinvestment ratios produced $94.77 for O1, $54.68 for O2, $34.18 for O3 and $0 for O4, reproducing the model’s fade sensitivity. O3’s substantial difference confirms that its value depends materially on the modeled fade, but the base fade is internally conservative rather than an upward error.

### Outcomes and probabilities

No outcome or probability correction is supported:

- O1 and O2 remain distinct because they depend on different Starship/connectivity versus compute/application mechanisms.
- O3 is a deliberate SI-curtailment path, not merely a lower-growth O1 or O2.
- O4 retains ordinary financing but destroys operating value; O5 separately assumes refinancing failure and restructuring. Their tails do not overlap.
- The probability total independently equals exactly 1.00.
- No rationale contradicts the primary evidence strongly enough to change a probability. Valuation changes are not used to revise probabilities.

The November 6, 2026 Form 8-K reports Donald Harrison’s board resignation and expressly states it was not caused by a disagreement concerning operations, policies or practices. It does not change an outcome. No filing after the November 11 valuation date existed at the approximately 5:58 p.m. CST retrieval time. [S6]

### Checks that did not produce corrections

- **Rate:** Treasury’s November 10, 2026 nominal 10-year par yield is 4.98%; Damodaran’s November 1 trailing-12-month adjusted-payout ERP is 4.41%. Decimal addition reproduces `r = 0.0498 + 0.0441 = 0.0939`. [S7–S8]
- **Taxes:** Early low cash taxes remain plausible because the final prospectus reports $9.728 billion federal NOLs and $3.586 billion federal credits, although utilization restrictions apply. The September 10-Q continued to report a full U.S. valuation allowance except specified state assets and transferable credits. Exact annual tax rates remain judgments, but the evidence does not show them to be wrong. [S1, Note 15; S2, F-52]
- **Shares:** The cover-page count plus Q3 treasury-stock-method dilution remains the best-supported valuation-date count. Performance awards whose conditions were unmet remain excluded. [S1, cover and Note 13]
- **Funding:** Apollo’s contemplated $40 billion finance lease remains subject to closing conditions, pricing and equipment deliveries. It supports financing availability but not a different sustainable lender share than the corrected operating-balance-sheet `L`. [S5, Item 8.01]
- **Common recovery:** Zero O5 recovery remains a disclosed judgment. There is no liquidation appraisal supporting a different amount, and the corrected unfloored value is $(6.34) per share.
- **Moats:** O3’s remaining terminal return rests on the named reusable-launch process advantage, integrated launch/constellation cost advantage, regulatory standing and installed distribution. Those barriers protect launch and connectivity economics. The correction removes the unsupported extension of those moats to rented terrestrial compute.

## Reproduction

All calculations were performed with PowerShell `[decimal]` arithmetic and repeated decimal discount-factor multiplication. The complete independent reconstruction and correction schedule is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261111T225602Z-e1a5/workings/04-refute-recompute.ps1). Its decimal control is `10 / 4 = 2.5`.

## Source register

| ID | Publisher and source | Precise locator | Retrieved |
|---|---|---|---|
| S1 | Space Exploration Technologies Corp., [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), filed October 22, 2026, accession 0001628280-26-066880 | Cover; consolidated statements pp. 5–10; Notes 5–6, pp. 14–15; Note 13, pp. 26–27; Note 15, p. 28; Note 16, pp. 28–29 | Nov. 11, 2026, approx. 5:58 p.m. CST |
| S2 | Space Exploration Technologies Corp., [Final Prospectus](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm), filed June 12, 2026, accession 0001628280-26-042639 | Compute agreement pp. 24 and F-63; PP&E policy and useful lives F-14; income taxes F-51–F-53 | Nov. 11, 2026, approx. 5:58 p.m. CST |
| S3 | SpaceX Investor Relations, [Third Quarter 2026 Webcast Transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), October 20, 2026 | Compute target p. 2; pricing, payback, capex and Q1 guidance pp. 6–7; internal/external allocation and short-term spot pricing p. 11 | Nov. 11, 2026, approx. 5:58 p.m. CST |
| S4 | Space Exploration Technologies Corp., [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm), filed October 20, 2026 | Segment tables pp. 4–7; consolidated statements and balance sheet pp. 10–12 | Nov. 11, 2026, approx. 5:58 p.m. CST |
| S5 | Space Exploration Technologies Corp., [Form 8-K dated October 24, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm) | Item 8.01, contemplated Apollo GPU finance lease | Nov. 11, 2026, approx. 5:58 p.m. CST |
| S6 | Space Exploration Technologies Corp., [Form 8-K dated November 4, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026071689/spcx-20261104.htm), filed November 6 | Item 5.02 | Nov. 11, 2026, approx. 5:58 p.m. CST |
| S7 | U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 10, 2026 row, 10-year column: 4.98% | Nov. 11, 2026, approx. 5:58 p.m. CST |
| S8 | Aswath Damodaran, NYU Stern, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | “Equity Risk Premiums,” November 1, 2026 trailing-12-month adjusted-payout ERP: 4.41% | Nov. 11, 2026, approx. 5:58 p.m. CST |
| S9 | CoreWeave, Inc., [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm), November 10, 2026 | Financial highlights; “Continued Rapid Scaling of Purpose-Built AI Infrastructure,” more than 1.7 GW active power | Nov. 11, 2026, approx. 5:58 p.m. CST |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal reinvestment return used net income after interest, while the second diagnostic used pre-tax operating income. Recomputed on NOPAT: O1 20.04%/19.36%, O2 16.78%/16.21%, O3 15.50%/14.97%, O4 3.48%/3.36%. Recommend replacing both published diagnostics. | Confirmed | Yes | O1–O4 $0.00; O5 not applicable; weighted $0.00. Diagnostic only. |
| R2 | Calculation error | The $25bn minimum operating-cash balance was excluded from excess assets but also omitted from invested capital. Including it changes `L` from 32.208738% to 26.695469%. Recommend including all minimum operating cash in invested capital. | Confirmed | Yes | O1 $(0.8112), O2 $(0.5882), O3 $(0.2491), O4/O5 $0 after floors; weighted **$(0.4019)**. Exact. |
| R3 | Assumption | O1/O2 terminal rented compute earns returns above `r`, although Research classified compute footprint and build speed as a head start, management favors spot/short contracts, the disclosed major agreement is 90-day terminable and CoreWeave has matched the reported 1.7 GW scale. Recommend requiring terminal external compute to earn `r`; retain application/data advantages only for protected internal products. | Confirmed | Yes | O1 **$(3.8260)**, O2 **$(2.5702)**, O3–O5 $0; weighted **$(1.5082)**. Estimate based on revenue-share allocation of terminal investment. |
| R4 | Assumption | The $25bn liquidity reserve no longer covers the research methodology’s one-quarter spending requirement because current Q4 capex guidance is $35–$40bn. Q3 cash operating cost plus midpoint capex gives $43.277bn; corrected excess assets are $49.101bn and final `L` is 23.726328%. | Confirmed | Yes | O1 **$(1.8868)**, O2 **$(1.7158)**, O3 **$(1.4291)**, O4/O5 $0 after floors; weighted **$(1.2487)**. Estimate. |
| R5 | Assumption | Period-1 D&A is 51%–241% above the Q3 annualized run rate and is modeled as a revenue ratio rather than an asset-vintage schedule. CIP and useful-life disclosures support an increase but do not establish the modeled amount. Recommend rebuilding from asset classes and in-service dates when those data become available. | Unresolved | No | Cannot compute reliably: placement dates, remaining lives and capex mix are missing, and changing D&A without restating post-D&A operating margins would double-count the adjustment. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated flywheel | $91.10 | $91.10 |
| O2 Compute pivot | $54.10 | $54.10 |
| O3 Connectivity anchor | $22.10 | $22.10 |
| O4 Capital overbuild | $0.00 | $0.00 |
| O5 Balance-sheet break | $0.00 | $0.00 |
| Probability-weighted | $41.34 | $41.34 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 28% | **$84.58** |
| O2 | Compute pivot | 17% | **$49.23** |
| O3 | Connectivity anchor | 30% | **$20.43** |
| O4 | Capital overbuild | 20% | **$0.00** |
| O5 | Balance-sheet break | 5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$38.18** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1–O4 | Unchanged | Unchanged; terminal-return disclosure corrected |
| R2 | O1 | 28% → 28% | $91.10 → $90.29 |
| R2 | O2 | 17% → 17% | $54.10 → $53.51 |
| R2 | O3 | 30% → 30% | $22.10 → $21.85 |
| R2 | O4 | 20% → 20% | $0.00 → $0.00 |
| R2 | O5 | 5% → 5% | $0.00 → $0.00 |
| R3 | O1 | 28% → 28% | $90.29 → $86.47 |
| R3 | O2 | 17% → 17% | $53.51 → $50.94 |
| R4 | O1 | 28% → 28% | $86.47 → $84.58 |
| R4 | O2 | 17% → 17% | $50.94 → $49.23 |
| R4 | O3 | 30% → 30% | $21.85 → $20.43 |
| R4 | O4 | 20% → 20% | $0.00 → $0.00 |
| R4 | O5 | 5% → 5% | $0.00 → $0.00 |