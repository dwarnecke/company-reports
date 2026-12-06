# Duolingo, Inc. — refute stage

**Valuation date:** November 24, 2026  
**Security:** Nasdaq Class A common stock, ticker DUOL  
**Units:** USD millions except per-share amounts  
**Notation:** **S** = sourced, **D** = derived, **J** = judgment

## Findings

The analysis largely survives refutation. The four outcomes remain distinct, their probabilities still sum to 1.00, and the revenue, owner-cash-flow, terminal-value and per-share calculations reproduce at the model’s original inputs. Four corrections are applied:

1. Treasury’s official table now contains a November 24 valuation-date row with a 4.91% 10-year par yield. The model used the prior day’s 4.92%, so `r` falls from 9.33% to **9.32%**.
2. E4 creates deferred-tax assets during its first two loss years without recording the matching book-tax benefit. Book income and the balance-sheet roll are corrected, with no owner-cash-flow effect.
3. The model’s displayed balance checks are partly tautological because owners’ capital is defined as the residual, while forecast ROU assets, lease liabilities and tax payables change without corresponding cash-flow entries. A core operating-capital roll replaces that presentation; valuation is unchanged.
4. The September balance sheet’s $0.618 million current income-tax receivable and $0.242 million separate deferred-tax liability were omitted. The receivable is recovered in P1 and the liability reduces the opening DTA pool.

The corrected probability-weighted value is **$103.54 per share**, versus $103.39 previously.

### Discount rate

The official Treasury table’s header identifies the 10-year column, and its November 24 row reports **4.91%**, versus 4.92% on November 23. Damodaran’s November 1 trailing-12-month adjusted-payout ERP remains **4.41%**. Therefore:

`r = 0.0491 + 0.0441 = 0.0932`, or **9.32%**, with no intermediate rounding.

Sources: U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, table header and November 24, 2026 row; Aswath Damodaran/NYU Stern, *Equity Risk Premiums*, November 1, 2026 block; both retrieved November 24, 2026. [Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

Repeated-decimal multiplication gives discount factors of 0.914746, 0.836760, 0.765422, 0.700167, 0.640475, 0.585871, 0.535923, 0.490234, 0.448439 and 0.410208 for P1–P10. The known check, $100 discounted for two periods at 10%, produced $82.6446280992.

### Trailing baseline and historical owner cash flow

The filing-derived TTM bridge—FY2025 less 9M2025 plus 9M2026—reproduces:

- Revenue: **$1,182.296 D**
- Operating income: **$146.122 D**
- D&A: **$16.526 D**
- SBC: **$156.596 D**
- Property-and-equipment capex: **$28.728 D**
- Capitalized software and bought intangibles: **$11.537 D**
- Working-capital investment: **$(75.904) D**, meaning a cash source
- Cash acquisitions: **$5.006 D**
- Cash taxes: **$6.187 D** = $14.357 FY2025 − $11.722 9M2025 + $3.552 9M2026

SBC remains inside operating income and is not added back. Removing interest income because the cash portfolio is valued separately, a policy-consistent reported TTM owner-cash-flow diagnostic is:

`($146.122 − $6.187) + $16.526 − $28.728 − (−$75.904) − $11.537 − $5.006 = $187.094 D`.

This unusually high cash conversion depends heavily on annual subscriptions paid in advance and is not assumed to persist unchanged.

Sources: Duolingo, 2025 Form 10-K, statements of operations and cash flows pp. 84–87, tax note pp. 105–106; Q3 2026 Form 10-Q, balance sheet pp. 6–7 and cash flows pp. 10–11; retrieved November 24, 2026. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm); [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

### Period 1

P1 continues to use `37/92` of Q4 2026 plus `328/365` of modeled FY2027. E1–E3 retain management’s $322 million Q4 revenue guidance; E4 applies the already-stated 10% residual-Q4 reduction because its trust event occurs on the valuation date. Management also guided to 72.0% Q4 gross margin and approximately 14% FY2026 SBC/revenue. No FY2027 company guidance existed. [Duolingo, Q3 2026 shareholder letter, guidance pp. 9–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm), retrieved November 24, 2026.

The P1 results remain consistent with the causes assigned to each outcome:

- **E1:** revenue $1,419.411, EBIT $170.329, owner cash flow $189.034.
- **E2:** revenue $1,370.752, EBIT $164.490, owner cash flow $175.717.
- **E3:** revenue $1,248.439, EBIT $93.633, owner cash flow $64.028.
- **E4:** revenue $997.283, EBIT $(59.837), owner cash flow $(205.709).

Each P1 owner cash flow now includes recovery of the filed $0.618 million current tax receivable. This recovery is not included again in excess assets.

### Owner-cash-flow and terminal recomputation

The independent calculation uses:

`owner cash flow = cash-tax NI + D&A − capex − working-capital investment − capitalized software/intangibles − acquisitions`

There is no net borrowing because funded debt and `L` are zero.

- **E1:** P10 revenue is $3,337.477, EBIT $834.369 and owner cash flow $619.188. P1–P10 PV is $2,326.919. P11 NOPAT is $650.808; `(4% / 20%) × $650.808 = $130.162` of reinvestment leaves $520.646 owner cash flow. Terminal value is `$520.646 / (9.32% − 4.00%) = $9,786.586`, with PV $4,014.533. Adding $1,262.962 excess assets gives $7,604.413 equity, or **$149.69 per share**.

- **E2:** P10 revenue is $2,701.257, EBIT $594.277 and owner cash flow $451.949. P1–P10 PV is $1,818.883. P11 NOPAT is $461.307; `(3.5% / 18%) × $461.307 = $89.699` of reinvestment leaves $371.609 owner cash flow. Terminal value is $6,385.028, with PV $2,619.187. Equity is $5,701.032, or **$112.23 per share**.

- **E3:** P10 revenue is $1,203.869, EBIT $120.387 and owner cash flow $115.439. P1–P10 PV is $444.732. With no terminal moat, `R = r = 9.32%`; `(2.5% / 9.32%) × $92.547 P11 NOPAT = $24.825` reinvestment, leaving $67.722 owner cash flow. Terminal value is $992.998, with PV $407.336. The haircut residual-DTA PV is $5.988. Equity is $2,121.018, or **$41.75 per share**.

- **E4:** P10 revenue is $1,050.674, EBIT $115.574 and owner cash flow $110.762. Net P1–P10 PV is $19.324. With `R = r`, `(2% / 9.32%) × $88.414 P11 NOPAT = $18.973` reinvestment, leaving $69.441 owner cash flow. Terminal value is $948.650, with PV $389.143. The haircut residual-DTA PV is $12.217. Equity is $1,683.646, or **$33.14 per share**.

All unfloored equity values remain positive. The complete decimal audit is reproducible in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261124T202033Z-2259/workings/04-refute-recompute.ps1).

### Tax and balance-sheet corrections

The Q3 filing reports a $203.605 million DTA, $0.618 million current income-tax receivable and $0.242 million separate deferred-tax liability. The corrected opening deferred-tax pool is therefore $203.363 million, while the current receivable is collected in P1. [Duolingo Q3 2026 Form 10-Q, balance sheet p. 6](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm), retrieved November 24, 2026.

E4’s first two periods require book-tax benefits matching the DTA creation:

- P1 EBIT $(59.837), tax benefit $14.361, corrected book NI $(45.476).
- P2 EBIT $(17.875), tax benefit $4.310, corrected book NI $(13.565).

Cash tax remains zero in both periods, so owner cash flow and value are unchanged by this book-tax correction.

The original balance check was not a complete roll-forward: owners’ capital was set equal to assets minus liabilities, and separately forecast ROU assets, long lease liabilities and tax payables generated unmodeled movements of as much as $23.590 million in E1, $16.592 million in E2, $0.794 million in E3 and $3.796 million in E4.

The correction rolls core operating capital as:

`ending capital = opening capital + corrected book NI − owner cash flow`

with fixed assets rolled by capex plus capitalized software less D&A, goodwill by acquisitions, OWC by its modeled investment and DTA by tax benefits or use. Its maximum balance error is zero. Operating leases remain operating: lease expense stays in EBIT and Duolingo’s filing says it has only operating leases with payments in operating cash flow. [Duolingo 2025 Form 10-K, lease policy and Note 8 pp. 94 and 104](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), retrieved November 24, 2026.

### Outcomes and probabilities

No probability or outcome changes are justified:

- E1 and E2 are not optimistic and pessimistic tails of the same cause. E1 requires transfer of the existing engagement and experimentation barriers into material new-subject economics; E2 expressly assumes those subjects remain non-material.
- E3 requires gradual failure of customer captivity and differentiation because general AI and translation become substitutes.
- E4 requires a discrete trust, privacy, security, child-safety or mission breach. It is distinct from gradual AI substitution even though AI could be the technology involved in a triggering incident.
- A separate default or liquidation outcome remains unsupported. Duolingo reports no funded debt, substantial liquidity, advance subscription receipts and positive operating cash flow. The adverse outcomes already allow retrenchment or restructuring.

The filed evidence still supports both sides: Q3 DAUs grew 29%, subscribers 14%, subscription bookings 16% and revenue 14%, while the 10-K describes low switching costs, continuing entry and GenAI-enabled competition. [Duolingo Q3 shareholder letter pp. 3 and 8–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm); [Duolingo 2025 Form 10-K, Item 1A, competition risk](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), retrieved November 24, 2026.

No Duolingo company filing dated after the November 24 valuation date was available in the SEC submissions record at retrieval. [SEC, Duolingo submissions record](https://data.sec.gov/submissions/CIK0001562088.json), retrieved November 24, 2026.

### Moats, margins and return on new capital

The economic moats remain **outcome-dependent**, not structural. The filed evidence establishes barriers currently in place—43 million DAUs with seven-day streaks, 15 million with 365-day streaks, nearly two billion daily exercises, hundreds of quarterly A/B tests and shared infrastructure—but also expressly identifies low switching costs and rapid entry. The English Test’s 6,100-plus accepting programs is a smaller strategic-position moat. [Duolingo 2025 Form 10-K, Item 1 pp. 8–10 and Item 1A](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), retrieved November 24, 2026.

Accordingly:

- E1 and E2 may use `R > r` because those outcomes specifically assume the current brand/habit, experimentation and learning-product barriers survive beyond P10 in economically material operations.
- E3 and E4 correctly use `R = r` because those same barriers fail.
- E1 does not count new-subject popularity alone as a new moat. Transfer of the existing system is the outcome-defining assumption and remains unproved.
- The 20% and 18% `R` inputs remain judgments rather than observed marginal returns. Their benchmark is conservative relative to Netflix’s derived 36.7% 2025 ROIC: $11,500.858 NOPAT divided by $31,375.240 average invested capital. Netflix reported a 29.5% operating margin, 13.7% tax rate and the balance-sheet inputs used in that derivation. [Netflix 2025 Form 10-K, results p. 22, balance sheet p. 42 and tax Note 11 pp. 64–66](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm), retrieved November 24, 2026.

The P10 margins also remain within the cited bounds:

- E1 25.0% is below Netflix’s 29.5%.
- E2 22.0% lies between Spotify’s derived 12.8% and Netflix’s 29.5%.
- E3 10.0% and E4 11.0% are below Pearson English Language Learning’s 12.3% adjusted margin.

These are imperfect comparables—Netflix bears content risk, Spotify pays royalties and Pearson reports adjusted segment profit—but none contradicts the modeled margins. [Spotify 2025 Form 20-F, consolidated income statement](https://www.sec.gov/Archives/edgar/data/1639920/000162828026006874/ck0001639920-20251231.htm); [Pearson 2025 Form 20-F, segment information](https://www.sec.gov/Archives/edgar/data/938323/000119312526104945/d33885d20f.htm), retrieved November 24, 2026.

P10 growth is also appropriately close to `g`: E1 4.0% versus 4.0%, E2 3.9% versus 3.5%, E3 2.5% versus 2.5%, and E4 2.4% versus 2.0%. The 4% upper anchor remains approximately consistent with the CBO’s 1.8% long-run real-growth estimate plus the Federal Reserve’s 2% inflation objective. [CBO, *The Budget and Economic Outlook: 2026 to 2036*, Chapter 2](https://www.cbo.gov/publication/62105); [Federal Reserve, July 2026 longer-run goals statement](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm), retrieved November 24, 2026.

### Remaining limitations, settled

- The model still lacks churn, renewals, cohort conversion, subject-level economics and marginal returns on new capital. That uncertainty remains in the outcome probabilities rather than supporting a deterministic correction.
- Constant 50.8 million diluted shares and no future repurchase cost are stage conventions. Management expected 3.5%–4.0% dilution before repurchases, so the policy cannot be read as an empirical prediction. The full SBC expense remains in EBIT. [Duolingo Q3 shareholder letter pp. 9–11](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm).
- Excess assets remain $1,262.962 million: $1,239.607 cash + $134.294 short investments + $110.120 long investments − $215.763 minimum operating cash − $5.296 incremental repurchase cost. Restricted cash is excluded.
- The filing shows $76.704 million repurchase cost but $76.455 million cash paid through September, with $0.249 million in current liabilities. The October 30 disclosure gives cumulative cost, not settlement timing; therefore replacing the $5.296 million post-balance-sheet adjustment with $5.545 million is unsupported and rejected. [Q3 Form 10-Q, equity and supplemental cash-flow statements pp. 9–11](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).
- DTA timing remains simplified because jurisdiction, Section 162(m), future award deductions and credit limitations are undisclosed. The outcome-specific residual-DTA haircuts remain judgments.
- The held-ratio sensitivity continues to freeze operating margin, capex, D&A and OWC at P3, the last explicitly designated pre-fade year.
- Terminal value remains a large share of going-concern value; the corrected rate sensitivities therefore remain economically important.

## Corrections

R1 changes the discount rate and every outcome’s discount factors and terminal denominator. R2 corrects E4 book NI but not cash flow. R3 replaces the residual balance check with a zero-error core operating-capital roll. R4 recognizes the current tax receivable in P1 and nets the separate DTL from the opening deferred-tax pool.

The recomputation was run twice with identical 18-line output. No probability, operating outcome, revenue path, cost path, terminal margin, moat designation, `g`, `R`, share count, excess-cash amount or borrowing assumption changes.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model used the November 23 Treasury 10-year yield of 4.92%, but Treasury’s valuation-date November 24 row reports 4.91%, making `r` 9.32%; U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 24 row. | Confirmed; applied | **+$0.14** |
| R2 | Calculation error | E4 added $14.361m and $4.310m to its DTA in P1–P2 without the equal book-tax benefits, understating book NI; model schedule and Duolingo tax accounting in the 2025 Form 10-K, Note 9. | Confirmed; applied | +$0.00 |
| R3 | Assumption | Owners’ capital was a residual and masked unlinked ROU-asset, lease-liability and tax-payable changes of up to $23.590m, although the core balance sheet can be rolled exactly. | Partly confirmed; applied | +$0.00 |
| R4 | Calculation error | The model omitted the filed $0.618m current tax receivable and $0.242m separate DTL; Duolingo Q3 2026 Form 10-Q, balance sheet p. 6. | Confirmed; applied | **+$0.01** |
| R5 | Assumption | The proposed objection that E1–E4 overlap or require a separate liquidation case is contradicted by their distinct moat-transfer, AI-substitution and trust-event causes and by Duolingo’s liquidity and lack of funded debt. | Rejected | $0.00 |
| R6 | Assumption | The proposed objection that E1/E2 `R > r` lacks a present moat is not supported because the filed habit, data and experimentation barriers exist today and those outcomes explicitly condition their post-P10 survival. | Rejected | $0.00 |
| R7 | Assumption | A proposed extra $0.249m post-balance-sheet cash deduction cannot be established because the October repurchase disclosure reports cost, not settlement timing. | Rejected | $0.00 |
| R8 | Assumption | The proposed objection that P10 margins or terminal growth contradict the cited benchmarks is not supported by Netflix, Spotify, Pearson, CBO or Federal Reserve data. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| E1 — Education Platform | $149.44 | **$149.69** |
| E2 — Language Leader | $112.06 | **$112.23** |
| E3 — AI Commoditization | $41.72 | **$41.75** |
| E4 — Trust Break | $33.11 | **$33.14** |
| Probability-weighted | $103.39 | **$103.54** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| E1 | $179.87 | $129.06 | $149.69 | $109.13 |
| E2 | $130.81 | $99.07 | $112.23 | $88.09 |
| E3 | $44.07 | $39.90 | $41.75 | $39.50 |
| E4 | $35.24 | $31.48 | $33.14 | $22.03 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| E1 | Education Platform | 0.25 | $149.69 |
| E2 | Language Leader | 0.50 | $112.23 |
| E3 | AI Commoditization | 0.20 | $41.75 |
| E4 | Trust Break | 0.05 | $33.14 |
| **Probability-weighted conclusion** |  | **1.00** | **$103.54** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | E1 | 0.25 → 0.25 | $149.44 → $149.69 |
| R1 | E2 | 0.50 → 0.50 | $112.06 → $112.22 |
| R1 | E3 | 0.20 → 0.20 | $41.72 → $41.74 |
| R1 | E4 | 0.05 → 0.05 | $33.11 → $33.13 |
| R4 | E1 | 0.25 → 0.25 | $149.69 → $149.69 |
| R4 | E2 | 0.50 → 0.50 | $112.22 → $112.23 |
| R4 | E3 | 0.20 → 0.20 | $41.74 → $41.75 |
| R4 | E4 | 0.05 → 0.05 | $33.13 → $33.14 |