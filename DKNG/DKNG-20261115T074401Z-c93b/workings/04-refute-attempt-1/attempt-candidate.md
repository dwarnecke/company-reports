# DraftKings Inc. (NASDAQ: DKNG) — Refute stage

## Result

The independent rebuild reproduces the original DCF values and balance-sheet rolls, but supports one material correction: the model used management’s adjusted-EBITDA guidance while deducting SBC but not normalizing the transaction, litigation, and advocacy cash-cost categories that DraftKings repeatedly excludes from adjusted EBITDA.

Applying a conservative normalization lowers the probability-weighted value from **$33.80 to $32.63 per share**, a **$1.18 decrease**. No outcome probabilities change.

The only reproduced arithmetic error is immaterial: O1/O2 period-one revenue was entered as $7,614.717 million rather than the exact $7,614.306 million guidance midpoint. Correcting it changes each value by less than $0.00002 per share.

The evidence cutoff remains November 15, 2026. EDGAR’s latest operating filings were the November 6 Q3 10-Q and earnings 8-K; the November 12 filing was a Schedule 13G/A and contained no new operating evidence. [SEC, DraftKings EDGAR filing history, latest filings](https://www.sec.gov/edgar/browse/?CIK=1883685), retrieved November 15, 2026 at approximately 02:47 CST.

## Findings and corrections

### R1 — Adjusted-EBITDA cash costs were not normalized

DraftKings’ adjusted EBITDA excludes transaction, litigation/settlement, and selected advocacy/legal expenses. The model began period one at approximately the adjusted-EBITDA guidance midpoint, then deducted SBC and D&A but did not deduct these other cash costs.

Although DraftKings labels individual matters non-recurring or non-ordinary, the categories occurred in every fiscal year from 2021 through 2025 and again in the TTM period. Treating all of them as permanently zero therefore overstates normalized owner cash.

| Period | Positive excluded cash costs | Revenue | Ratio |
|---|---:|---:|---:|
| 2021 | $76.123m | $1,296.025m | 5.8736% |
| 2022 | 40.883 | 2,240.461 | 1.8248% |
| 2023 | 37.560 | 3,665.393 | 1.0247% |
| 2024 | 123.681 | 4,767.699 | 2.5941% |
| 2025 | 15.213 | 6,054.525 | 0.2513% |
| TTM through 9M2026 | 67.416 | 6,407.567 | 1.0521% |

These are sourced facts and derived ratios. The underlying amounts appear in DraftKings’ adjusted-EBITDA reconciliations: [2023 Form 10-K, Item 7, adjusted-EBITDA table, lines for transaction, litigation, and advocacy expenses](https://www.sec.gov/Archives/edgar/data/1883685/000188368524000010/dkng-20231231.htm); [2025 Form 10-K, Item 7, same reconciliation](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); and [Q3 2026 Form 10-Q, pp. 44–46, adjusted-EBITDA reconciliation and footnotes](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm), all retrieved November 15, 2026.

Correction, labeled judgment:

- Deduct an excluded-cash-cost allowance from modeled pre-SBC EBITDA in O1–O4.
- Rate path for P1–P10: **1.0000%, 0.9444%, 0.8889%, 0.8333%, 0.7778%, 0.7222%, 0.6667%, 0.6111%, 0.5556%, 0.5000%** of revenue.
- Hold 0.5000% in the terminal year.
- Recalculate tax, net income, owner cash, and terminal value.
- Leave reinvestment and borrowing unchanged because these are operating expenses, not capitalized investments.
- Do not add the allowance to O5 or O6: those paths already assume substantial remediation, legal, and regulatory costs, so another allowance would double-count their mechanism.

The starting rate is slightly below the 1.0521% TTM ratio; the terminal rate is below four of the five annual observations. This makes the adjustment conservative rather than a continuation of the historical average.

| Outcome | Guidance-corrected value | After R1 | R1 effect |
|---|---:|---:|---:|
| O1 Hybrid Coexistence | $36.669312 | **$35.347981** | **$(1.321331)** |
| O2 Core Retrenchment | 27.579781 | **26.504129** | **(1.075652)** |
| O3 Exchange Breakout | 61.240639 | **59.612494** | **(1.628146)** |
| O4 Competitive Squeeze | 8.702492 | **7.697350** | **(1.005142)** |
| O5 Regulatory Collision | 0.000000 | **0.000000** | — |
| O6 Capital Restructuring | 0.000000 | **0.000000** | — |
| Probability-weighted | 33.803579 | **32.628459** | **$(1.175120)** |

The effects are estimates because the future normalization rate is a judgment; the existence and historical size of the excluded categories are sourced facts.

### R2 — Period-one guidance midpoint transcription

The exact period-one midpoint is:

\[
[(6{,}450-4{,}418.374)\times 46/92]+[7{,}550\times319/365]
=\$7{,}614.306151\text{m}.
\]

O1 and O2 used $7,614.717 million, $0.410849 million too high. Correcting the sportsbook residual and all revenue-linked P1 amounts changes O1 and O2 by **$(0.000017) per share each** and the weighted value by **$(0.000010)**. Rounded values do not change.

This is a reproduced calculation/transcription error and is applied.

### R3 — Outcome tails needed an explicit precedence rule

The original economic paths were distinguishable, but their wording did not fully prevent overlap:

- O4 competition could coexist with any prediction-market legal result in O1–O3.
- O5 license impairment could eventually lead to O6 restructuring.

The corrected definitions use dominant-mechanism precedence:

1. O6 applies if restructuring, default, or recapitalization occurs.
2. Otherwise O5 applies if core licenses, market access, or permissions are materially impaired.
3. Otherwise O4 applies if competitive and tax pressure produces the defined core squeeze, regardless of the particular prediction-market legal route.
4. Only after excluding O4–O6 are O1, O2, and O3 distinguished by prediction-market access and economics.

This clarification makes the outcomes mutually exclusive without altering their representative paths, probabilities, or values. The existing probability rationales already allocated competition, license impairment, and restructuring separately.

### Challenges not applied

#### Tax method

The model treats the $4.3 billion federal NOL as one pool, applies an 80% offset to book pretax income, and taxes the residual at 27%.

The evidence does not support that degree of precision:

- DraftKings disclosed $4.3 billion of federal and $4.4 billion of state NOLs at December 31, 2025, with different expiry profiles and possible Section 382 limitations. [2025 Form 10-K, Note 11 “Income Taxes,” NOL carryforward and limitation paragraphs](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm).
- The 27% rate is expressly an estimated **non-GAAP** tax rate that excludes valuation-allowance changes, not a disclosed forecast cash-tax rate. [Q3 2026 Form 10-Q, adjusted-EPS footnote 6](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

This is unresolved rather than a demonstrated error. A reliable correction requires forecast federal and state taxable income, Section 382 limitations, state-by-state NOL use, credits, and valuation-allowance reversals, none of which are disclosed. No valuation adjustment is applied.

#### Financing share

`L = 111.6718%` follows the required policy exactly:

\[
L=\$2{,}193.480\text{m debt}/\$1{,}964.221\text{m invested capital}.
\]

But the filing does not establish that lenders would finance 111.7% of every future dollar of net investment. The company had $738.1 million of revolver availability, and the facility becomes subject to a 4.50× first-lien leverage covenant when its utilization condition is met. [Q3 2026 Form 10-Q, Note 5 “Credit Agreement,” revolver availability and covenant paragraphs](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

The policy convention is therefore retained. An isolated zero-net-borrowing sensitivity—not an evidence-backed replacement—would change values as follows:

| Outcome | Zero-borrow value | Effect versus original |
|---|---:|---:|
| O1 | $35.866487 | $(0.802841) |
| O2 | 27.486948 | (0.092850) |
| O3 | 59.157167 | (2.083472) |
| O4 | 8.673711 | (0.028781) |
| O5 | 0.000000 | — |
| O6 | 0.000000 | — |
| Weighted | 33.052628 | **$(0.750961)** |

This sensitivity is not combined with the corrected $32.63 value.

#### September 30–November 15 cash

The DCF correctly excludes October 1–November 15 operating receipts from future cash flow, but its excess assets and debt remain measured at September 30 because no November 15 balance sheet exists. The sign and amount of the intervening cash change cannot be established.

For O1–O4, each $100 million undisclosed change would move value by approximately **$0.183359 per share**. O5 and O6 remain at zero for a change of that size because their equity floors still bind. No adjustment is applied.

#### Moat classification

The moat challenge did not establish a valuation correction:

- DraftKings has one reportable segment, so assigning the licenses, platform, and data items to the whole company is consistent with the filing. [Q3 2026 Form 10-Q, Note 10 “Segment Information”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).
- FanDuel’s $7.0 billion 2025 U.S. revenue, four million average monthly players, leading sportsbook share, and ongoing promotional investment show that DraftKings’ scale does not protect it against FanDuel. [Flutter Entertainment, 2025 Form 10-K, U.S./FanDuel division](https://www.sec.gov/Archives/edgar/data/1635327/000163532726000005/flut-20251231.htm); [Flutter Q3 2026 Form 10-Q, U.S. operating metrics and margin discussion](https://www.sec.gov/Archives/edgar/data/1635327/000163532726000059/flut-20260930.htm).
- The research classification, however, only claimed lower unit cost and entry deterrence relative to a **subscale entrant**, explicitly identified a comparable deep-pocketed rival as an end condition, and assigned competitive erosion to O4. Flutter’s evidence therefore confirms the stated limitation rather than disproving the barrier.
- The first-party-data benefit remains unquantified, but the research already labeled that limitation and identified rival data accumulation, privacy rules, and customer migration as erosion channels.

No moat is reclassified, and no terminal return is changed beyond R1’s expense normalization.

#### Terminal RONIC convention

The model reported `g / reinvestment rate`, where reinvestment rate equals terminal net investment divided by terminal NOPAT. That is the formula explicitly required by the model policy. It is not an arithmetic error.

As a supplementary timing check, incremental NOPAT divided by terminal net investment is lower because it compares P11 with P10:

| Outcome | Policy `g / reinvestment rate` | Incremental NOPAT / investment |
|---|---:|---:|
| O1 | 105.24% | 102.18% |
| O2 | 116.27% | 113.43% |
| O3 | 108.74% | 105.06% |
| O4 | 42.48% | 41.65% |
| O5 | 7.53% | 7.46% |

This difference is a timing convention, not a cash-flow or valuation error.

## Independent recomputation

### Security, date, and rate

Security: DraftKings Inc. Class A common stock, ticker DKNG, listed on the Nasdaq Stock Market LLC. [DraftKings Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

Valuation date: **November 15, 2026**, independently read from the shell.

The hurdle rate is confirmed:

- Treasury nominal ten-year par yield: **5.15%**, November 13, 2026. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 13 row, ten-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- Damodaran implied U.S. ERP, trailing twelve months with adjusted payout: **4.41%**, November 1, 2026. [Damodaran Online, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Derived: `0.0515 + 0.0441 = 0.0956`, or **9.56%**.

Both sources were retrieved November 15, 2026.

### TTM baseline

All amounts are USD millions. Each TTM amount is FY2025 + 9M2026 − 9M2025.

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $6,054.525 | $4,418.374 | $4,065.332 | **$6,407.567** |
| Net income attributable to common | 3.710 | (515.260) | (132.716) | **(378.834)** |
| D&A | 275.488 | 229.383 | 201.486 | **303.385** |
| PPE capex | 15.352 | 55.431 | 11.396 | **59.387** |
| Capitalized software | 131.154 | 113.460 | 93.432 | **151.182** |
| Licenses/market-access rights | 7.956 | 2.068 | 4.343 | **5.681** |
| Core working-capital investment | (58.064) | (123.380) | (12.218) | **(169.226)** |
| Acquisition reinvestment | 16.381 | — | — | **16.381** |
| Net borrowing | 583.616 | 382.919 | 585.116 | **381.419** |

Sources: [DraftKings 2025 Form 10-K, consolidated statements and cash flows](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm) and [Q3 2026 Form 10-Q, financial statements and cash flows](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm), retrieved November 15, 2026.

The owner-cash bridge independently recomputes to:

\[
\begin{aligned}
-378.834+303.385-59.387-(-169.226)\\
-151.182-5.681-16.381
&=\mathbf{-138.854}
\end{aligned}
\]

before borrowing, and:

\[
-138.854+381.419=\mathbf{242.565}
\]

after net borrowing. SBC is not added back.

### Period-one tests

The guidance overlap independently recomputes to:

| Reference | Recomputed amount |
|---|---:|
| Revenue low / midpoint / high | $7,389.512m / **$7,614.306m** / $7,839.101m |
| Adjusted EBITDA low / midpoint / high | $803.903m / **$916.300m** / $1,028.697m |
| Midpoint adjusted-EBITDA margin | **12.0339%** |
| Q3 annualized revenue | $5,316.252m |
| Q3 annualized adjusted EBITDA | $(1,267.596)m |
| Q3 annualized D&A | $309.520m |
| Q3 normalized annualized PPE capex | $73.040m |

Guidance source: [DraftKings, “Reports Third Quarter Revenue Growth of 16%,” November 5, 2026, 2026 and 2027 guidance](https://ir.aboutdraftkings.com/news/news-details/2026/DraftKings-Reports-Third-Quarter-Revenue-Growth-of-16/). Q3 figures and adjustments come from the Q3 10-Q cited above.

| Outcome | Revenue | Pre-SBC margin | PPE capex | D&A | Tax | Refute conclusion |
|---|---:|---:|---:|---:|---:|---|
| O1 | $7,614.306m corrected | 12.0% | $60.9m | $342.7m | $7.3m | Midpoint case; R1 expense normalization applied separately |
| O2 | 7,614.306 corrected | 12.0% | 60.9 | 342.7 | 7.3 | Same P1 midpoint before prediction retrenchment |
| O3 | 7,839.101 | 13.5% | 70.6 | 352.8 | 13.9 | Revenue equals guidance high end; higher margin is the breakout mechanism |
| O4 | 7,389.512 | 8.0% | 59.1 | 354.7 | — | Revenue equals guidance low end; margin compression defines the outcome |
| O5 | 6,700.0 | 3.0% | 53.6 | 335.0 | — | Guidance superseded by license/access impairment |
| O6 | 6,500.0 | 0% | 39.0 | 325.0 | — | Guidance superseded by the combined shock |

The P1 D&A amounts exceed the annualized Q3 dollar run rate in O1–O4 because they retain roughly 4.0%–4.8% of the substantially higher forecast revenue; those ratios remain within filed history. O1/O2/O4 PPE capex is below the Q3 run rate but near the $59.387 million TTM amount. O5/O6 lower capex follows the contraction mechanism. No additional correction was supported.

### Schedule, balance-sheet, and terminal checks

- Every period’s revenue equals sportsbook + predictions + iGaming + other revenue.
- Every P1–P10 owner-cash bridge recomputes.
- Every operating balance sheet satisfies `ending invested capital = opening invested capital + net investment`; tested residuals were zero to six decimal places in P1 and P10 for every operating outcome.
- Every debt roll satisfies `ending debt = opening debt + net borrowing`.
- O6 recomputes to P1 owner cash of $(793.116) million, four-month stub owner cash of $(319.489) million, and unfloored old-common equity of $(655.859) million. The zero floor binds.
- Probabilities independently sum to exactly **1.000000**.
- Holding P6 operating and reinvestment ratios in the terminal year reproduces the reported sensitivities:

| Outcome | Independently recomputed P6-ratio value |
|---|---:|
| O1 | $31.979872 |
| O2 | 24.505040 |
| O3 | 54.270109 |
| O4 | 6.930831 |
| O5 | 0.000000 |

The independent script is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261115T074401Z-c93b/workings/04-refute-recompute.ps1), SHA-256 `582A673BB83A2A41F0A6E00D503C2616A5770328F3369372A60F3B95B63BF930`.

## Corrected outcome boundaries

| ID | Mutually exclusive boundary | Resolved by |
|---|---|---|
| O1 | No O4–O6 condition; prediction markets remain material under a state-by-state patchwork | Final federal/state rules and rulings; 2027–2029 prediction revenue, take, retention, and owner cash |
| O2 | No O4–O6 condition; sports contracts are curtailed or end, while the licensed core remains economically healthy | Final sports-contract rulings; prediction-spend exit; core revenue, margin, and owner cash |
| O3 | No O4–O6 condition; broad federal access survives and DKeX retains material exchange, brokerage, and market-making economics | Supreme Court/federal rule; large-state access; audited prediction economics |
| O4 | No license impairment or restructuring; competitive, promotional, tax, and media-cost pressure produces the defined core squeeze regardless of prediction-market legal route | Regulator market-share data; CAC and promotion disclosure; iGaming growth; 2028–2030 owner cash |
| O5 | Core licenses, permissions, or market access are materially impaired, but the company continues without restructuring | Suitability and license decisions; final litigation; partner terminations; remediation requirements |
| O6 | Default, recapitalization, bankruptcy, or other restructuring occurs; this condition takes precedence over all operating outcomes | Liquidity, covenant and refinancing reports; 2028 note treatment; restructuring filings |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | The model deducted SBC from adjusted-EBITDA-based margins but assigned zero to transaction, litigation, and advocacy cash costs excluded by management. Those positive categories occurred in every 2021–2025 fiscal year and were 1.0521% of TTM revenue. Normalize at 1.0% of revenue fading to 0.5% for O1–O4; O5/O6 already include the relevant damage. | Confirmed | Yes | O1 $(1.32), O2 $(1.08), O3 $(1.63), O4 $(1.01), O5/O6 $0; weighted **$(1.18)**, estimate |
| **R2** | Calculation error | Exact P1 midpoint revenue is $7,614.306151m, not $7,614.717m. Correct O1/O2 revenue and linked amounts. | Confirmed | Yes | O1 $(0.000017), O2 $(0.000017), others $0; weighted $(0.000010), or **$0.00 to the cent** |
| **R3** | Assumption | O4 could overlap O1–O3, and O5 could progress into O6. Apply dominant-mechanism precedence: O6, then O5, then O4, then distinguish O1–O3. | Confirmed | Yes | All outcomes and weighted value **$0.00**; definitions only |
| **R4** | Assumption | The model applies a 27% non-GAAP rate and an 80% NOL offset to book PBT, while filings disclose separate federal/state NOLs, expiries, credits, valuation allowances, and possible Section 382 limits. | Unresolved | No | Cannot compute reliably without jurisdictional taxable income and NOL-usage schedules; potentially two-sided |
| **R5** | Assumption | Required `L` is 111.6718%, but the filing does not show lenders would finance that share of every future net investment. The policy convention is correctly applied. | Unresolved | No | Zero-borrow sensitivity: O1 $(0.80), O2 $(0.09), O3 $(2.08), O4 $(0.03), O5/O6 $0; weighted $(0.75), illustrative estimate only |
| **R6** | Outside discrepancy | FanDuel already matches or exceeds DraftKings’ scale, but the research moat only claims a barrier against subscale entrants and expressly identifies comparable deep-pocketed rivals as an erosion channel. One reportable segment also validates whole-company assignment. | Rejected | No | O1–O6 and weighted value **$0.00** |
| **R7** | Assumption | Excess assets use the September 30 balance without an estimate of cash generated or spent through November 15; no interim balance exists. | Unresolved | No | O1–O4: ±$0.183/share for each ±$100m; O5/O6 remain $0 near current floors; exact weighted effect depends on the missing cash amount |
| **R8** | Calculation error | Challenge to terminal RONIC rejected: the model correctly calculated the policy-required `g / reinvestment rate`. Incremental NOPAT/investment is a different timing convention. | Rejected | No | O1–O6 and weighted value **$0.00** |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Hybrid Coexistence | $36.67 | **$36.669328** |
| O2 Core Retrenchment | 27.58 | **27.579798** |
| O3 Exchange Breakout | 61.24 | **61.240639** |
| O4 Competitive Squeeze | 8.70 | **8.702492** |
| O5 Regulatory Collision | 0.00 | **0.000000** |
| O6 Capital Restructuring | 0.00 | **0.000000** |
| Probability-weighted | $33.80 | **$33.803589** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Hybrid Coexistence | 33% | **$35.35** |
| O2 | Core Retrenchment | 27% | **$26.50** |
| O3 | Exchange Breakout | 22% | **$59.61** |
| O4 | Competitive Squeeze | 9% | **$7.70** |
| O5 | Regulatory Collision | 8% | **$0.00** |
| O6 | Capital Restructuring | 1% | **$0.00** |
| **Total / weighted value** |  | **100%** | **$32.63** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 33% → 33% | $36.67 → **$35.35** |
| R1 | O2 | 27% → 27% | $27.58 → **$26.50** |
| R1 | O3 | 22% → 22% | $61.24 → **$59.61** |
| R1 | O4 | 9% → 9% | $8.70 → **$7.70** |
| R1 | O5 | 8% → 8% | $0.00 → **$0.00** |
| R1 | O6 | 1% → 1% | $0.00 → **$0.00** |
| R1 | Weighted | 100% → 100% | $33.80 → **$32.63** |
| R2 | O1 | 33% → 33% | $36.669328 → $36.669312; both **$36.67** rounded |
| R2 | O2 | 27% → 27% | $27.579798 → $27.579781; both **$27.58** rounded |
| R2 | Weighted | 100% → 100% | $33.803589 → $33.803579; both **$33.80** rounded |
| R3 | O1–O6 | Unchanged | Values unchanged; mutually exclusive boundaries clarified |