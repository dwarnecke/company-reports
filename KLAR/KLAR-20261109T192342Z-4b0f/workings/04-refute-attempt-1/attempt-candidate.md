# KLAR refute

The model contained one material valuation defect: O1 and O2 perpetuated roughly 28% returns on new capital without evidence of a structural barrier sufficient to protect returns that far above the 9.27% hurdle rate. Correcting terminal reinvestment reduces the probability-weighted scenario value from **$12.25 to $10.63 per share**.

The outcome definitions and probabilities remain unchanged. I independently reproduced the original discounting, balance-sheet rolls, owner-cash bridges and equity floors before applying corrections.

Figures are USD millions except per-share values and percentages. **F** is a sourced fact, **D** a derived amount and **J** a judgment. Linked sources were retrieved November 9, 2026, 14:28–14:33 CST. Calculations reproduce from [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261109T192342Z-4b0f/workings/04-refute-recompute.ps1:1).

## Findings

### 1. Terminal excess returns were not adequately supported

The model’s stated terminal returns were calculated incorrectly, but even the corrected figures remain unsupported:

| Outcome | Reported terminal return | Correct NOPAT return | Incremental balance-sheet NOPAT return | `r` |
|---|---:|---:|---:|---:|
| O1 Commerce Network | 33.6% | **27.96% D** | **27.14% D** | 9.27% |
| O2 Funded Compounder | 32.3% | **27.32% D** | **26.53% D** | 9.27% |
| O3 Checkout Utility | 3.9% | **4.55% D** | **4.44% D** | 9.27% |
| O4 Regulated Retrenchment | (1.0%) | **0.81% D** | **0.79% D** | 9.27% |

The original calculation used common net income and equity-funded reinvestment. The required test is:

`terminal NOPAT return = g / (total net investment / NOPAT)`.

Klarna’s licence is real regulatory standing, but it provides authorization rather than monopoly pricing. Its measured FY2025 funding advantage was modest: average funding cost was approximately 2.4% versus 2.5% xIBOR. About $5.324 billion of $13.003 billion of deposits came through third-party platforms. Klarna also lists large banks, PayPal, Block, Affirm, Afterpay and major commerce platforms as competitors, several with broader distribution and funding resources. Its proprietary-data benefit is asserted by management but not quantified against competitors. [Klarna 2025 Form 20-F, “Competition,” pp. 9–10; funding discussion p. 151; deposit table p. 199; HTML lines 696–793, 12,485–12,487, 14,988–15,012 and 15,040–15,044](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

Accordingly:

- The banking licence remains a **structural regulatory-standing moat**, but only for access and compliance infrastructure.
- The installed deposit franchise changes from structural to **outcome-dependent** durability: the current benefit exists, but repricing, platform dependence and bank competition can remove it.
- Proprietary repayment data remains **outcome-dependent** because its incremental predictive benefit is not measured. Klarna reports approximately 3.4 million daily transactions, but that establishes data volume, not protected excess return. [Form 20-F, “Credit underwriting,” HTML lines 6,775–6,783](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

The explicit ten-year O1/O2 paths are retained because these advantages can operate within those outcomes. Beyond period 10, terminal return on new capital is capped at `r`:

`required terminal net investment = NOPAT × g / r`.

| Outcome | Modeled terminal net investment | Required at `RONC = r` | Modeled terminal owner cash | Corrected terminal owner cash |
|---|---:|---:|---:|---:|
| O1 | 166.582 D | **502.377 D** | 1,333.922 D | **1,070.676 D** |
| O2 | 93.737 D | **276.304 D** | 718.623 D | **575.500 D** |

This changes O1 by **−$4.56 per share**, O2 by **−$2.48**, and the weighted value by **−$1.63**.

### 2. Period-1 components were invented rather than built from guidance

The model allocated period-1 revenue using unsupported weights of 17%, 22%, 23%, 25% and 13%. Management supplied FY2026 and Q3 guidance, but no 2027 quarterly forecast.

The evidence-based bridge is:

`$4,120 FY2026 midpoint − $2,054 H1 actual − $960 Q3 guidance midpoint = $1,106 implied Q4 midpoint`.

Prorating 52 of Q4’s 92 days after November 9 gives approximately **$625.130 million D** for November 10–December 31, absent an outcome-specific disruption. Klarna guided Q3 revenue to $940–$980 million and said Q4 should be its strongest transaction-margin quarter. [Q2 2026 earnings release, slides 9–10, HTML lines 94–105](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm).

The unsupported quarterly allocation is withdrawn. Period-1 annual revenue and cash remain unchanged because the DCF places all period-1 cash at November 9, 2027; therefore this correction has no per-share effect.

### 3. The TTM owner-cash total was right, but funding was misclassified

The TTM bridge correctly totaled **$(3,959) million D**, but it called deposits and all notes “net borrowing.” Deposits, warehouse funding, securitization funding and other asset-linked funding are operating liabilities under the policy.

Recast correctly:

`common NI −142 + D&A 92 − capex 32 − operating WC 325 − gross financial-asset investment 2,732 + combined operating and corporate funding (820) = (3,959)`.

The exact split between operating funding and corporate borrowing cannot be recovered from the cash-flow statements, but reclassification does not change total owner cash because operating funding is netted against financial assets instead of being added as corporate debt.

### 4. O5 did not show the loss that wipes out common equity

At the P3 capital event, the schedule still reported **$2,527.181 million D** of common capital while assigning common a zero recovery. The zero-recovery mechanism can be valid, but the resolution balance sheet must recognize the corresponding credit, regulatory or disposal loss.

The corrected P3 resolution entry reduces assets and common capital by **$2,527.181 million**, leaving common capital and recovery at zero. The value remains $0 because the original DCF already replaced P3 operating cash with zero common recovery. Klarna’s contractual hierarchy places common behind deposits, senior debt, Tier 2 and other creditors. [2025 Form 20-F, Note 16, pp. F-40–F-41](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

### 5. Post-H1 awards create an unresolved dilution range

October 30 Forms 4 disclosed:

- 88,498 ordinary shares delivered to three officers after June 30.
- New Sykes and Fock options covering 2,382,136 ordinary shares.
- New CEO Class C options equivalent to 2,283,325.5 ordinary shares.
- Total new option upper bound: **4,665,461.5 ordinary equivalents D**.

Sources: [David Sykes Form 4, Tables I–II](https://www.sec.gov/Archives/edgar/data/2003292/000209942826000005/xslF345X06/primary_doc.xml), [David Sandstrom Form 4, Table I](https://www.sec.gov/Archives/edgar/data/2003292/000209910726000004/xslF345X06/primary_doc.xml), [David Fock Form 4, Tables I–II](https://www.sec.gov/Archives/edgar/data/2003292/000209911226000006/xslF345X06/primary_doc.xml), and [Sebastian Siemiatkowski Form 4, Table II](https://www.sec.gov/Archives/edgar/data/2003292/000209710726000005/xslF345X06/primary_doc.xml).

The model’s 379.360221 million proxy already exceeds June outstanding shares plus the 88,498 delivered shares, but the filings do not provide an updated company-wide diluted count or sufficient information to calculate treasury-stock dilution without using the market quotation. The denominator therefore remains unchanged. If every newly granted option converted with no exercise-price offset—an intentionally conservative upper bound—the weighted value would fall by at most another **$0.13 per share**.

### 6. Part of the debt classification remains unsupported

The model treated all $372 million of “liabilities to financial institutions” as asset-linked operating funding. Note 8 identifies only **$171 million** as credit-linked notes tied to synthetic securitization; it does not identify the remaining $201 million. [H1 2026 interim report, Note 8, p. 15, HTML lines 158–162](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

This finding is unresolved and not applied. Reclassification would change both corporate debt and operating invested capital, so its per-share effect cannot be calculated without the missing contractual composition.

## Corrections and verification

### Rate and baseline

The rate is confirmed:

`r = 0.0486 Treasury + 0.0441 ERP = 0.0927`.

The 4.86% Treasury observation is the November 6, 2026 nominal ten-year par yield. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/06/2026 row and 10 Yr column, HTML lines 562–568 and 782](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP is 4.41%. [Damodaran, “Equity Risk Premiums,” November 1 update, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

| Line | FY2025 F | H1 2026 F/D | H1 2025 F/D | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 3,509 | 2,054 | 1,524 | **4,039** |
| Common net income | (294) | (1) | (153) | **(142)** |
| D&A and impairment | 125 | 44 | 77 | **92** |
| Capex | 30 | 16 | 14 | **32** |
| Operating-WC investment | 172 | (12) | (165) | **325** |
| Credit-asset investment | 3,578 | 74 | 1,485 | **2,167** |
| Other-financial-asset investment | — | 565 | — | **565** |
| Notes net borrowing | 817 | 141 | 167 | **791** |
| Deposit net borrowing | 2,148 | (604) | 3,155 | **(1,611)** |

Source facts were rechecked against the [2025 Form 20-F, financial statements pp. F-4 and F-8](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm) and [H1 2026 interim statements, profit-and-loss and cash-flow statements, pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

### Schedule and partition checks

The independent schedules produced:

- Zero maximum balance-roll residual in every outcome.
- Zero maximum owner-cash-bridge residual in every outcome.
- Exact reproduction of the original repeated-decimal discounting.
- Correct floors on O4’s $(8.344391) and O5’s $(4.402858) unfloored values.
- Probability sum of exactly `1.000000000`.

The partition also holds:

- O5 triggers the absorbing capital test in P3 and overrides its simultaneous retrenchment condition.
- O4 first satisfies retrenchment in P2.
- O1 satisfies its final direct-contribution and owner-cash tests.
- O2 fails O1 and satisfies the separate O2 test.
- O3 is the residual.

Every pair is exclusive under the priority order, and the residual assigns every otherwise-unclassified solvent future. No probability rationale contradicts the primary evidence, so probabilities do not change.

Holding P5 operating ratios through terminal produced the following corrected sensitivities:

| Outcome | Corrected base | P5 ratios held |
|---|---:|---:|
| O1 | $28.08 | $24.17 |
| O2 | $16.66 | $14.24 |
| O3 | $0.28 | $0.45 |
| O4 | $0.00 | $0.00 |
| O5 | $0.00 | $0.00 |

Recent company announcements that Fiserv/Clover was live at 100,000 U.S. locations and that Wayfair expanded Klarna availability confirm PSP execution but disclose no volume, fee, exclusivity or owner-cash economics. They condition O1/O2 but do not support changing their probabilities. [Klarna, “Klarna Expands Fiserv Partnership…,” October 19, 2026](https://investors.klarna.com/News--Events/news/news-details/2026/Klarna-Expands-Fiserv-Partnership-to-Enterprise-Merchants-After-Going-Live-at-100000-U-S--Locations-via-Clover/default.aspx). Q3 results were scheduled for November 17, after the valuation date. [Klarna Q3 earnings-date announcement](https://investors.klarna.com/News--Events/news/news-details/2026/Klarna-to-Publish-Q3-2026-Earnings-on-November-17-2026/default.aspx).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal return used common NI and equity reinvestment rather than NOPAT and total reinvestment. Correct NOPAT returns are O1 27.96%, O2 27.32%, O3 4.55%, O4 0.81%. Correct the disclosed return tests. | Confirmed | Yes | O1–O5 **$0.00 exact**; weighted **$0.00** because the DCF formulas did not use the erroneous displayed ratios |
| R2 | Assumption | O1/O2 terminal returns of approximately 28% are not supported by a barrier of matching magnitude. Funding cost was only about 10 bp below xIBOR, 41% of deposits used third-party platforms, competitors include large banks and wallets, and data superiority is unquantified. Reclassify deposit durability as outcome-dependent and cap terminal RONC at `r`. | Confirmed | Yes | O1 **−$4.56 estimate**; O2 **−$2.48 estimate**; O3–O5 $0.00; weighted **−$1.63 estimate** |
| R3 | Assumption | Period-1 quarterly weights were unsupported. Guidance supports about $625.130m for the remaining 2026 period absent a path-specific shock; no 2027 quarterly guidance exists. Withdraw the exact allocation. | Confirmed | Yes | O1–O5 and weighted **$0.00 exact**, because annual P1 cash remains at the same period-end date |
| R4 | Assumption | Research called deposits and asset-linked funding “net borrowing.” Recast them as operating funding netted against financial assets. The bridge remains $(3,959)m because the reclassification is algebraically offsetting. | Confirmed | Yes | O1–O5 and weighted **$0.00 exact** |
| R5 | Assumption | O5 showed $2,527.181m common capital at the P3 resolution while assigning zero recovery. Add a resolution impairment/shortfall sufficient to reduce common capital to zero. | Confirmed | Yes | O5 and weighted **$0.00 exact**, because common recovery was already zero |
| R6 | Outside discrepancy | October Forms 4 disclosed up to 4.665462m new ordinary equivalents not in the Q2 diluted-share proxy. The actual diluted count is unavailable. | Unresolved | No | Fully converted upper bound: O1 **−$0.34**, O2 **−$0.20**, O3 **−$0.003**, O4/O5 $0; weighted **−$0.13 bound** |
| R7 | Assumption | Only $171m of $372m financial-institution liabilities is explicitly identified as asset-linked CLNs; the model classified all $372m as operating funding. Obtain the remaining $201m contractual composition before changing `L`. | Partly confirmed | No | Cannot compute: the missing split changes both corporate debt and operating invested capital |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Commerce Network | $32.65 | **$28.08** |
| O2 Funded Compounder | $19.14 | **$16.66** |
| O3 Checkout Utility | $0.28 | **$0.28** |
| O4 Regulated Retrenchment | $0.00 | **$0.00** |
| O5 Capital Break | $0.00 | **$0.00** |
| Probability-weighted | $12.25 | **$10.63** |

Corrected values with net borrowing set to zero are O1 **$25.80**, O2 **$15.55**, and $0 for O3–O5.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1–O4 | Unchanged | Unchanged; terminal-return disclosure corrected |
| R2 | O1 | 15% → 15% | $32.65 → **$28.08** |
| R2 | O2 | 38% → 38% | $19.14 → **$16.66** |
| R3 | O1–O5 | Unchanged | Unchanged |
| R4 | O1–O5 | Unchanged | Unchanged |
| R5 | O5 | 3% → 3% | $0.00 → $0.00 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Commerce Network | 15% | **$28.08** |
| O2 | Funded Compounder | 38% | **$16.66** |
| O3 | Checkout Utility | 30% | **$0.28** |
| O4 | Regulated Retrenchment | 14% | **$0.00** |
| O5 | Capital Break | 3% | **$0.00** |