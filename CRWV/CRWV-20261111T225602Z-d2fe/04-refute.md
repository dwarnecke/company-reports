# CoreWeave (CRWV) — Refute stage

The earlier **$75.79 per-share scenario value was materially overstated**. The corrected value is **$39.60 per share [D]**. Three applied findings drive the change:

1. A one-day period-1 timing error increases value by $0.06 per share.
2. The terminal-growth formula was inconsistent with the operating balance sheet, increasing value by another $0.40.
3. The terminal schedule then preserved returns unsupported by a durable moat and postponed the margin fade until after period 10. Correcting that reduces value by $36.65.

The five outcomes remain distinct, their probability rationales remain supported, and their probabilities remain unchanged.

All sources were retrieved or rechecked November 11, 2026 at approximately 17:57 CST. `[F]` is a sourced fact, `[D]` a derived amount, and `[J]` a judgment. The independent decimal reconstruction is in [04-refute-check.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261111T225602Z-d2fe/workings/04-refute-check.ps1).

## Findings

### R1 — Period 1 contains 366 days

The model used `51/92` of Q4 2026 plus `315/365` of calendar 2027. Those components total 366 days. With cash received at period end and a November 11, 2026 valuation date, the future portion of Q4 is November 12–December 31, or **50 of 92 days**.

The correction removes $52.565 million of revenue and $79.891 million of capex from period 1. Because more capex than revenue is removed, value increases slightly:

- P1: +$0.054331 per share.
- P2: +$0.060208.
- P3: +$0.069418.
- P4: +$0.061769.
- P5: $0 after the equity floor; unfloored equity increases by $57.147 million.
- Probability-weighted: +$0.057237.

### R2 — Terminal cash flow did not grow consistently with the balance sheet

The model calculated terminal net investment as:

\[
\text{NOPAT}\times\frac{g}{\text{target RONIC}}
\]

but then applied a Gordon value as if revenue, invested capital, debt, interest, and owner cash all grew perpetually at `g`. Those conditions did not hold. For example, P1's original terminal net investment was about $6.36 billion while 3% growth in period-10 invested capital required only about $2.82 billion.

For a stable operating balance sheet under the model’s constant financing share:

\[
\text{terminal net investment}=g\times\text{period-10 invested capital}
\]

and:

\[
\text{terminal net borrowing}=L\times\text{terminal net investment}
=g\times\text{period-10 debt}
\]

Correcting only this formula, while temporarily preserving the modeled margins, changes value by:

- P1: +$1.385139 per share.
- P2: +$0.533920.
- P3: −$0.003992.
- P4: +$0.009160.
- P5: $0.
- Probability-weighted: +$0.396089.

### R3 — Terminal excess returns were unsupported and the fade occurred after period 10

The model said terminal new-capital returns were 9.39%, 8.5%, 7.0%, and 6.0%, but NOPAT against period-10 operating invested capital produced:

| Outcome | Stated terminal RONIC | NOPAT / opening terminal IC |
|---|---:|---:|
| P1 | 9.39% | **21.16%** |
| P2 | 8.50% | **11.89%** |
| P3 | 7.00% | 6.98% |
| P4 | 6.00% | 6.15% |

Even using the model’s less appropriate end-of-terminal-year denominator, P1 and P2 were still 19.8% and 11.4%. The explanation that old assets would eventually turn over does not resolve the problem: the Gordon calculation assumes the terminal cash-flow relationship persists perpetually, but no post-terminal decline was modeled.

Research identified no structural moat beyond period 10. The customer commitments and NVIDIA residual-capacity order expire by 2032, while platform economics remain unreported. The September presentation’s 25% figure was an illustrative **contribution margin**, not a GAAP operating margin; the same presentation reported much lower historical GAAP operating margins. [SEC/CoreWeave September 2026 investor presentation, slides 29 and 32](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm). The NVIDIA order expires April 13, 2032. [CoreWeave–NVIDIA residual-capacity Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962825000047/crwv-20250909.htm).

I therefore faded margins within periods 8–10, after the latest major time-boxed contracts end, and solved terminal margin so that NOPAT against period-10 invested capital did not exceed the model’s selected return:

- P1 terminal margin: 25.0% → **11.0867%**, producing 9.39% RONIC.
- P2: 21.0% → **15.0012%**, producing 8.50%.
- P3: 18.5% unchanged, producing 6.978%.
- P4: 18.5% → **18.0329%**, producing 6.00%.

This is an applied estimate because a higher-capex/larger-invested-capital correction could also eliminate the excess return. The margin correction is better aligned with the absence of evidence that contribution margin translates into perpetual GAAP operating margin.

Sequential effects after R1 and R2:

- P1: −$130.629424 per share.
- P2: −$46.366670.
- P3: −$1.446334.
- P4: −$0.729924.
- P5: $0.
- Probability-weighted: −$36.646064.

### R4 — Site rights were not properly classified as time-boxed

Installed active power and existing site/interconnection rights are real barriers, but the Research stage labeled them “time-boxed” without a named expiry date or an event certain to occur inside the forecast. Their benefit instead depends on financing, commissioning, utilization, technology, and competing capacity.

They are reclassified as an **outcome-dependent cornered resource**: operative principally in P1–P3, eroded by unused capacity in P4, and lost or transferred to creditors in P5. The relevant erosion channels—utility non-delivery, lease expiry, competing capacity, obsolescence, and inability to finance construction—are disclosed in the lease and risk sections. [CoreWeave June 2026 Form 10-Q, Note 8 pp. 23–24 and Risk Factors](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

This has no valuation effect because the model already stated that no structural moat supported terminal excess returns.

### R5 — Contribution margin is not evidence for modeled GAAP margins

The operating-margin register cited an illustrative mid-20s stabilized contribution margin while selecting GAAP operating margins as high as 28%. The presentation supplies neither a definition nor a reconciliation between contribution margin and GAAP operating income. Its slide 32 historical GAAP and adjusted operating margins also shows that the measures differ materially. [SEC/CoreWeave investor presentation, slides 29 and 32](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm).

This discrepancy is partly confirmed but not independently applied beyond R3. No primary disclosure provides the missing cost allocation needed to translate contribution margin into GAAP operating margin, so a separate signed effect cannot be reproduced.

### R6 — The platform mix remains an unsupported analytical split

CoreWeave reports one segment. The modeled platform shares—P1 rising from 6% to 25%, P2 from 3% to 5%, and 2% elsewhere—are not disclosed company figures. Managed-inference bookings, one Omni customer, and Forge conversion establish a possible mechanism but not revenue, margin, retention, or capital intensity. [CoreWeave June 2026 Form 10-Q, Note 1, “Segment Information”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm); [Q3 earnings-call transcript, pp. 3, 5 and 9–10](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf).

The split has no direct mathematical effect because aggregate revenue and aggregate margins—not the split—drive the model. Its indirect effect cannot be computed without separate economics. P1 remains a valid conditional outcome rather than a verified current business mix.

### R7 — The valuation still lacks a contemporaneous balance sheet and diluted count

The SEC index still contained only the November 10 Form 8-K and earnings-release exhibit; the referenced September Form 10-Q remained unavailable. [SEC November 10 filing index, documents table](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/0001769628-26-000461-index.htm).

Consequently:

- Exact September debt maturities and covenant headroom remain unavailable.
- The selected share count cannot reflect verified ATM sales or updated equity-award balances.
- September 30 debt and invested capital are used as November 11 opening proxies without an actual roll-forward for October 1–November 11.

This remains unresolved and unapplied. The direction and amount cannot be established from primary evidence.

## Corrections and independent checks

### Constants

The constants remain valid:

- Valuation date: **November 11, 2026**.
- Security: CoreWeave, Inc. Nasdaq Class A common stock, CRWV.
- `r = 0.0498 + 0.0441 = 0.0939 [D]`.
- Diluted shares: **616.370916 million [D]**, provisional.
- Excess assets: **$2.184 billion [D]**.
- Opening operating invested capital: **$48.714 billion [D]**.
- Debt: **$46.873 billion [D]**.
- `L = 46.873 / 48.714 = 96.2208% [D]`.

The risk-free rate is Treasury’s 4.98% nominal ten-year par yield for November 10, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.41% ERP is Damodaran’s November 1, 2026 implied U.S. ERP using trailing-12-month adjusted payout. [Damodaran Online, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

### Trailing-twelve-month baseline

All filing inputs are `[F]`; TTM results are `[D]`. Amounts are USD millions.

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 5,131 | 8,314 | 3,559 | **9,886** |
| Common net income/(loss) | (1,223) | (2,075) | (771) | **(2,527)** |
| D&A | 2,454 | 4,429 | 1,633 | **5,250** |
| Cash capex | 10,309 | 23,558 | 6,249 | **27,618** |
| Working-capital investment | (632) | (1,623) | 215 | **(2,470)** |
| SBC | 630 | 478 | 473 | **635** |
| Operating income/(loss) | (46) | 14 | 44 | **(76)** |
| Net borrowing | 8,430 | 19,485 | 4,538 | **23,377** |

Thus:

\[
-2{,}527+5{,}250-27{,}618-(-2{,}470)+23{,}377
=\mathbf{952}
\]

The recomputed mechanical owner cash before other reinvestment is **$952 million [D]**, exactly matching Research. It remains unnormalized because it omits identifiable other reinvestment and because cash capex excludes material noncash property additions.

Sources are CoreWeave’s [2025 Form 10-K, consolidated operations and cash flows, pp. 85 and 89](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) and [Q3 2026 earnings release, consolidated operations, balance sheets and cash flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

### Independent replication before corrections

The independent script does not import the model-stage script. It reproduced the as-written result to six decimal places:

| Outcome | Model-stage value | Independent as-written value |
|---|---:|---:|
| P1 | $240.213500 | $240.213500 |
| P2 | $112.182967 | $112.182967 |
| P3 | $4.232745 | $4.232745 |
| P4 | $0.658995 | $0.658995 |
| P5 | $0.000000 | $0.000000 |
| Probability-weighted | $75.788383 | $75.788383 |

The as-written pre-fade sensitivities also reproduced: P1 $249.285767, P2 $119.548049, P3 $14.873696, and P4 $4.345901.

Therefore, the principal defects are not transcription errors in the original script. They are the timing and terminal-model errors described above.

### Corrected period 1

Amounts are USD billions.

| Outcome | Revenue | GAAP operating margin | D&A | Capex | Tax |
|---|---:|---:|---:|---:|---:|
| P1 | 27.647 | 12.0% | 10.480 | 36.790 | 0 |
| P2 | 26.787 | 10.0% | 10.179 | 36.790 | 0 |
| P3 | 25.927 | 8.0% | 9.982 | 36.790 | 0 |
| P4 | 21.617 | 14.0% | 8.971 | 25.570 | 0 |
| P5 | 19.877 | 16.0% | 7.951 | 6.583 | 0 |

The one-day adjustment does not otherwise change period-1 assumptions.

### Corrected margin fade

| Outcome | Period 7 margin | Period 8 | Period 9 | Period 10 | Terminal |
|---|---:|---:|---:|---:|---:|
| P1 | 26.0000% | 21.0289% | 16.0578% | 11.0867% | 11.0867% |
| P2 | 21.5000% | 19.3337% | 17.1675% | 15.0012% | 15.0012% |
| P3 | 18.5000% | 18.5000% | 18.5000% | 18.5000% | 18.5000% |
| P4 | 22.3000% | 20.8776% | 19.4552% | 18.0329% | 18.0329% |

All other period 2–10 revenue, D&A, capex, working-capital, other-reinvestment, interest-rate and financing-share assumptions remain as previously stated.

### Corrected period-10 owner-cash bridges

USD billions.

| Outcome | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 4.032 | 18.565 | (21.659) | (0.516) | (0.516) | 3.970 | **3.876** |
| P2 | 3.390 | 23.372 | (25.876) | 0 | (0.417) | 2.811 | **3.280** |
| P3 | 1.510 | 23.351 | (26.098) | 0 | (0.343) | 2.974 | **1.393** |
| P4 | 0.067 | 5.685 | (5.458) | 0 | (0.114) | (0.109) | **0.072** |

The script verifies every period as:

\[
\text{owner cash}
=\text{common NI}+\text{D\&A}-\text{capex}
-\text{WC investment}-\text{other reinvestment}
+\text{net borrowing}
\]

### Corrected terminal economics and valuation

USD billions except per-share values.

| Outcome | Terminal revenue | Margin | End-period-10 IC | Terminal net investment | NOPAT / IC | Terminal owner cash | PV explicit | PV terminal | Unfloored equity | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 106.234 | 11.0867% | 94.072 | 2.822 | 9.390% | 3.975 | 40.896 | 25.352 | 68.432 | **$111.02** |
| P2 | 85.974 | 15.0012% | 113.798 | 3.414 | 8.500% | 3.385 | 17.161 | 21.589 | 40.933 | **$66.41** |
| P3 | 70.397 | 18.5000% | 139.977 | 3.499 | 6.978% | 1.049 | (6.632) | 6.206 | 1.758 | **$2.85** |
| P4 | 23.195 | 18.0329% | 52.284 | 1.046 | 6.000% | 0.079 | (2.826) | 0.436 | (0.207) | **$0.00** |
| P5 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | (5.005) | **$0.00** |

P4 and P5 bind the common-equity floor. Excess assets of $2.184 billion are included once in unfloored equity.

The corrected probability-weighted value is:

\[
0.17(111.023547)+0.30(66.410425)+0.28(2.851837)
+0.17(0)+0.08(0)
=\mathbf{\$39.595645}
\]

or **$39.60 per share [D]**.

### Outcome and probability review

No outcome or probability changes:

- P1 and P2 are separated by the dominant mechanism: material capital-light platform economics versus infrastructure fleet renewal with ancillary software.
- P3 represents successful backlog conversion but continuing replacement investment.
- P4 expressly remains solvent through curtailment, asset sales, equity or contract resale.
- P5 begins when creditors obtain control through default, restructuring or liquidation.

The tails therefore do not overlap. Each probability rationale contains supporting and contrary primary evidence, and the probabilities total exactly 1.000000000.

## Source register

| Publisher and document | Precise locator | Use |
|---|---|---|
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 10, 2026 row; 10-year column | 4.98% risk-free rate |
| Aswath Damodaran/NYU Stern, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | “Implied ERP on November 1, 2026,” TTM adjusted payout | 4.41% ERP |
| SEC/CoreWeave, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) | Business and Risk Factors; MD&A pp. 68–80; statements pp. 85–89; notes | FY2025 baseline, contracts, capex and debt risks |
| SEC/CoreWeave, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm) | Business Outlook; consolidated operations, balance sheets and cash flows | 9M2026/2025 inputs, guidance and September balances |
| SEC/CoreWeave, [June 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | Notes 1, 2, 8 and 10; Liquidity p. 46; risk factors pp. 57–61, 70–71 and 92–94 | Segment disclosure, RPO, site rights, lease/debt and funding risks |
| SEC/CoreWeave, [September 2026 investor presentation](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm) | Slides 10, 29 and 32 | Older-GPU renewals and contribution-margin discrepancy |
| SEC/CoreWeave, [NVIDIA residual-capacity Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962825000047/crwv-20250909.htm) | Item 1.01 and agreement description | $6.3bn order and April 13, 2032 end date |
| SEC, [November 10, 2026 filing index](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/0001769628-26-000461-index.htm) | Documents table | Absence of September Form 10-Q |
| CoreWeave, [Q3 2026 earnings-call transcript](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf) | pp. 2, 5–8 and 9–12 | Funding, platform, renewals and pricing evidence |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Period 1 used 51/92 of Q4 plus 315/365 of 2027, totaling 366 days. Correct future Q4 fraction is 50/92. | Confirmed | Yes | P1 +$0.05; P2 +$0.06; P3 +$0.07; P4 +$0.06; P5 $0.00; weighted **+$0.06** |
| R2 | Calculation error | Gordon growth was applied although invested capital and debt did not grow at `g`. Stable net investment must equal `g × period-10 IC`. | Confirmed | Yes | P1 +$1.39; P2 +$0.53; P3 −$0.004; P4 +$0.01; P5 $0.00; weighted **+$0.40** |
| R3 | Assumption | P1/P2 terminal balance-sheet returns materially exceeded the stated returns, no structural moat supported them, and the fade occurred after period 10. Margins were faded in periods 8–10. | Confirmed | Yes | Estimate: P1 −$130.63; P2 −$46.37; P3 −$1.45; P4 −$0.73; P5 $0.00; weighted **−$36.65** |
| R4 | Assumption | Installed site/interconnection rights lacked a named in-forecast expiry and depend on financing, commissioning and utilization. Reclassified from time-boxed to outcome-dependent cornered resource. | Confirmed | Yes | P1–P5 and weighted **$0.00** |
| R5 | Outside discrepancy | A 25% contribution margin was cited in support of GAAP operating margins, but the presentation provides no definition or reconciliation. | Partly confirmed | No | P1–P4 and weighted effect cannot be computed without a GAAP cost reconciliation; not included in corrected value |
| R6 | Assumption | Platform revenue shares are not company disclosures; CoreWeave reports one segment and no platform margins. | Unresolved | No | Direct mechanical effect $0.00; indirect P1/P2 and weighted effects cannot be computed without segment economics |
| R7 | Outside discrepancy | September Form 10-Q, verified September diluted count, detailed debt terms, and a November 11 balance-sheet roll-forward were unavailable. | Unresolved | No | P1–P5 and weighted effects cannot be computed from available primary evidence |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| P1 Platform Flywheel | $240.21 | **$111.02** |
| P2 Fleet Harvest | $112.18 | **$66.41** |
| P3 Capital Treadmill | $4.23 | **$2.85** |
| P4 Capacity Mismatch | $0.66 | **$0.00** |
| P5 Debt Restructuring | $0.00 | **$0.00** |
| Probability-weighted | $75.79 | **$39.60** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | P1 | 17% → 17% | $240.21 → $240.27 |
| R1 | P2 | 30% → 30% | $112.18 → $112.24 |
| R1 | P3 | 28% → 28% | $4.23 → $4.30 |
| R1 | P4 | 17% → 17% | $0.66 → $0.72 |
| R1 | P5 | 8% → 8% | $0.00 → $0.00 |
| R2 | P1 | 17% → 17% | $240.27 → $241.65 |
| R2 | P2 | 30% → 30% | $112.24 → $112.78 |
| R2 | P3 | 28% → 28% | $4.302163 → $4.298171 |
| R2 | P4 | 17% → 17% | $0.72 → $0.73 |
| R3 | P1 | 17% → 17% | $241.65 → $111.02 |
| R3 | P2 | 30% → 30% | $112.78 → $66.41 |
| R3 | P3 | 28% → 28% | $4.30 → $2.85 |
| R3 | P4 | 17% → 17% | $0.73 → $0.00 |
| R4 | Moat register | N/A | Time-boxed → outcome-dependent; valuation unchanged |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| P1 | Platform Flywheel | 17% | **$111.02** |
| P2 | Fleet Harvest | 30% | **$66.41** |
| P3 | Capital Treadmill | 28% | **$2.85** |
| P4 | Capacity Mismatch | 17% | **$0.00** |
| P5 | Debt Restructuring | 8% | **$0.00** |