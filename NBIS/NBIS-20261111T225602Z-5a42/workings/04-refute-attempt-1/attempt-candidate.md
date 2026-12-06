# NBIS refute-stage report

## Findings

The corrected probability-weighted scenario value is **$137.47 per share**, down **$16.49** from the modeled $153.96. Two unsupported assumptions caused the change:

1. The non-breakout outcomes counted a separate platform-revenue stream on top of AI-cloud revenue per MW, although the company describes ACV/MW as revenue from its integrated core AI-cloud offering and reports no separate software revenue. Removing that line from O2–O4 reduces weighted value by **$4.76 per share**.

2. The model applied consolidated margins to Avride and TripleTen. Their latest disclosed H1 2026 adjusted EBITDA was instead negative $74.2 million and negative $19.8 million. Separating their economics reduces weighted value by a further **$11.73 per share**.

No outcome or probability changes. The outcomes remain causally distinct, the probability total remains exactly 1, and the moat classification survives review.

Values are USD millions unless stated otherwise. `S` is sourced, `D` derived and `J` judgment.

### R1 — Attached platform revenue was counted twice

Nebius describes its core AI-cloud offering as an integrated suite covering the full AI lifecycle. Its reported $20–25 million ACV/MW relates to landmark AI-cloud deals and therefore already represents revenue earned through that integrated cloud platform. No standalone software, inference or platform revenue is separately reported. [Nebius, Q2 2026 shareholder letter, pp. 3–5](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm?output=1); [H1 statements, Note 17, pp. F-32–F-33](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

O2’s mechanism expressly says software remains an attach product rather than an independent profit engine. O3 and O4 likewise contain no independent software mechanism. Adding separate platform revenue to `monetized MW × ACV/MW` in those outcomes was therefore unsupported and overlapped the integrated AI-cloud revenue measure.

Correction:

- O1 retains its separate platform schedule because material independent software, inference and asset-light revenue defines Platform Breakout.
- O2’s former platform path of $400, $700, $1,100, $1,500, $1,900, $2,200, $2,450, $2,650, $2,800 and $2,950 million is reset to zero.
- O3’s former $200–$1,500 million path is reset to zero.
- O4’s former $300–$2,050 million path is reset to zero.
- Associated modeled margin, D&A, capex, working capital and borrowing recalculate from the lower consolidated revenue.

This leaves year-10 revenue at approximately $26.4 billion in O2, $14.1 billion in O3 and $8.6 billion in O4—still within the weigh-stage outcome ranges.

### R2 — Avride and TripleTen were assigned unsupported group profitability

H1 2026 segment results were:

| Segment | H1 revenue S | H1 adjusted EBITDA S |
|---|---:|---:|
| Nebius AI cloud | 964.6 | 459.7 |
| Avride | 1.9 | (74.2) |
| TripleTen | 21.6 | (19.8) |

The model nevertheless multiplied Avride and TripleTen revenue by the same adjusted-EBITDA percentage as the core AI-cloud business. In O1, this eventually assigned a 60% adjusted-EBITDA margin to $2.2 billion of Avride revenue, despite absent unit economics. This contradicted the weigh stage, which treated Avride and TripleTen as optional upside or funding burdens. [Nebius, H1 2026 statements, Note 17, pp. F-32–F-33](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

The corrected central assumption is deliberately modest:

| Period | Avride adjusted EBITDA J | TripleTen adjusted EBITDA J |
|---|---:|---:|
| P1 | (148.4) | (39.6) |
| P2 | (111.3) | (29.7) |
| P3 | (74.2) | (19.8) |
| P4 | (37.1) | (9.9) |
| P5–P10 and terminal | 0.0 | 0.0 |

P1 annualizes the disclosed H1 losses. Losses then fade linearly to breakeven by P5; no positive contribution is assumed without disclosed profitable unit economics. This is a judgment, not a sourced management target.

Corrected adjusted EBITDA is:

`core-revenue × outcome margin + Avride adjusted EBITDA + TripleTen adjusted EBITDA`

SBC remains separately expensed. All other D&A, capex, working-capital and financing ratios remain unchanged.

### R3 — The pre-fade sensitivity was incomplete

The model’s “period-6 ratios retained” sensitivity changed only the terminal-year ratios. It left the faded P7–P10 ratios in place. Holding the P6 operating ratios throughout P7–P10 and the terminal year produces:

| Outcome | Reported terminal-only sensitivity | Correct P7–P10 P6-ratio sensitivity, original model | Corrected-model sensitivity |
|---|---:|---:|---:|
| O1 | 409.92 | 395.16 | 366.46 |
| O2 | 83.18 | 75.69 | 55.39 |
| O3, unfloored | (68.66) | (76.87) | (82.98) |
| O4, unfloored | (12.83) | (14.41) | (24.82) |

A fuller sensitivity holding both P6 growth and P6 operating ratios through P10 produces $478.88, $64.83, $(81.93) and $(26.85), respectively. These are sensitivities, not alternative outcomes, and do not change the representative values.

### R4 — The terminal balance-sheet return used the wrong interval

The model labeled a P9-to-P10 incremental return as the balance-sheet terminal return. The required comparison is P10 to the terminal year:

| Outcome | Model’s P9–P10 figure | Correct original-path P10-to-terminal RONIC | Corrected-path P10-to-terminal RONIC |
|---|---:|---:|---:|
| O1 | 5.22% | 9.02% | 8.54% |
| O2 | 4.77% | 6.05% | 5.67% |
| O3 | 7.72% | 7.13% | 6.37% |
| O4 | 3.40% | 8.74% | 6.60% |

All corrected returns remain below the 9.39% hurdle, so this metric correction has no valuation effect and requires no structural moat.

### Unapplied findings

The August notes produced approximately $5.68 billion net after issuance costs, not $5.75 billion. The model used gross principal as its valuation-date carrying reference. Substituting $5.68 billion would increase O1 and O2 by approximately $0.14 per share and weighted value by $0.09. It is not applied because the November carrying amount also includes post-issuance discount and accretion not disclosed before the valuation date. [SEC-filed August note pricing release, lines 8–30](https://www.sec.gov/Archives/edgar/data/1513845/000110465926098924/tm2623617d1_ex99-1.htm).

The model also taxes positive pretax income immediately at 25.8%, despite a $206 million gross deferred-tax asset from NOLs at December 2025. Dutch NOL utilization is limited annually, and taxable income by jurisdiction is missing. The undiscounted upper bound is $206 million, or $0.64 per operating-outcome share and $0.61 probability weighted; the realizable, discounted amount is lower. It is not applied without jurisdictional taxable-income schedules. [Nebius 2025 Form 20-F, income-tax note, pp. F-41–F-43](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1).

Period 1 remains insufficiently constructed by quarter. The annual MW/ACV method produces values consistent with the $7–9 billion year-end 2026 ARR target and the $13.497 billion first-24-month RPO amount, but the filings do not disclose quarterly tranche revenue, commissioning, capex or prepayment receipts. The period-1 total is not shown as the required sum of the remaining current quarter and subsequent 2027 quarters. Its effect cannot be calculated from public evidence.

## Independent calculation audit

### Security and valuation date

Valuation date: **November 11, 2026**, obtained from PowerShell `Get-Date`.

Security: **Nebius Group N.V. Class A ordinary shares**, ticker **NBIS**, listed on the **Nasdaq Global Select Market**. [Nebius 2025 Form 20-F, cover page](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1).

The SEC filing check through 17:54 CST found no post-valuation-date filing. The latest material company 6-K before the cutoff was the October 22 Citi facility announcement; the November 2 filing was an ownership Form 4, not new operating evidence.

### TTM baseline recomputation

TTM equals FY2025 + H1 2026 − H1 2025:

| Line | FY2025 S | H1 2026 S | H1 2025 S | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 529.8 | 981.3 | 156.0 | **1,355.1** |
| Net income attributable to common, reported | 82.5 | 430.8 | 470.9 | **42.4** |
| Net income from continuing operations | 9.8 | 430.8 | 398.2 | **42.4** |
| D&A | 417.9 | 471.7 | 124.3 | **765.3** |
| Capex | 4,066.0 | 8,130.3 | 1,054.5 | **11,141.8** |
| Working-capital investment | (363.4) | (4,152.6) | 325.6 | **(4,841.6)** |
| SBC | 83.2 | 137.8 | 32.1 | **188.9** |

Reported TTM owner cash before net borrowing remains:

`42.4 + 765.3 − 11,141.8 − (−4,841.6) = $(5,492.5)m`

The baseline therefore reproduces exactly. The large working-capital source remains customer financing with corresponding service obligations, not normalized owner cash. Sources: [2025 Form 20-F, financial statements and cash-flow statement](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1); [H1 2026 statements, pp. F-2–F-7 and Note 17](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

### Constants and arithmetic

- Treasury 10-year: **4.98%**, November 10, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Implied ERP: **4.41%**, November 1, 2026, trailing-12-month adjusted payout. [Aswath Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- `r = 0.0498 + 0.0441 = 0.0939`, exactly.
- Diluted shares: **321.695845 million**, unchanged.
- Excess assets: **$9,162.6 million**, unchanged.
- June operating invested capital: **$9,723.6 million**.
- June debt: **$8,545.7 million**.
- `L = 8,545.7 / 9,723.6 = 87.8861738%`.
- Valuation-date opening invested capital: **$16,688.5 million**.
- Opening debt under the model’s gross-note convention: **$14,268.7 million**.
- Probabilities: `25% + 40% + 17% + 13% + 5% = 1.000000000`.

The independent reproduction obtained the model’s values to the cent before corrections: $457.34, $99.06, $0, $0 and $0. Every annual owner-cash bridge, invested-capital roll-forward, debt-plus-equity identity, repeated-multiplication discount factor and terminal-value addition reconciled.

## Corrected schedules

### Period-1 test

The latest-quarter annualized benchmarks are $2,329.2 million revenue, 40.56% group adjusted-EBITDA margin, approximately $22.8 billion capex and $1,038.8 million D&A. FY2026 guidance was $3.0–$3.4 billion revenue, approximately 40% margin and $20–$25 billion capex. [Nebius Q2 shareholder letter, pp. 3 and 9–11](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm?output=1).

| Outcome | Revenue | Adj. EBITDA margin | D&A | Net income | Capex | WC investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 8,450.0 | 40.27% | 2,197.0 | (242.1) | 16,055.0 | (2,112.5) | 10,322.7 | **(1,665.0)** |
| O2 | 7,500.0 | 38.11% | 2,025.0 | (547.8) | 15,375.0 | (1,725.0) | 10,216.8 | **(1,956.1)** |
| O3 | 5,395.0 | 20.25% | 1,726.4 | (1,975.7) | 11,599.3 | (971.1) | 3,115.6 | **(7,761.8)** |
| O4 | 7,500.0 | 27.21% | 2,250.0 | (1,665.1) | 8,625.0 | (1,125.0) | 0.0 | **(6,915.1)** |

All P1 taxes remain zero because pretax income is negative.

The revenues remain more than 10% above the Q2 run rate because approximately 315 of the 365 days fall in 2027, when late-2026 capacity and Meta tranches are expected to contribute. O3 is lower because delayed delivery is its mechanism. The missing quarterly construction remains the R7 limitation.

Corrected owner-cash bridges are:

- O1: `(242.1) + 2,197.0 − 16,055.0 − (−2,112.5) + 10,322.7 = (1,665.0)`.
- O2: `(547.8) + 2,025.0 − 15,375.0 − (−1,725.0) + 10,216.8 = (1,956.1)`.
- O3: `(1,975.7) + 1,726.4 − 11,599.3 − (−971.1) + 3,115.6 = (7,761.8)`.
- O4: `(1,665.1) + 2,250.0 − 8,625.0 − (−1,125.0) = (6,915.1)`.

### Valuation summary

| Outcome | Terminal revenue | Terminal owner cash | PV explicit cash | PV terminal | Excess assets | Unfloored equity | Unfloored/share | Reported/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 66,785.2 | 13,879.6 | 39,929.1 | 88,532.2 | 9,162.6 | 137,623.9 | 427.81 | **427.81** |
| O2 | 27,212.6 | 1,941.0 | 2,996.3 | 12,381.0 | 9,162.6 | 24,539.9 | 76.28 | **76.28** |
| O3 | 14,543.6 | (422.1) | (22,295.0) | (2,692.1) | 9,162.6 | (15,824.5) | (49.19) | **0.00** |
| O4 | 8,551.1 | (278.1) | (14,635.7) | (1,091.1) | 9,162.6 | (6,564.2) | (20.41) | **0.00** |
| O5 | Restructuring mechanism | — | — | — | Consumed by senior claims | (1,540.9) PV | (4.79) | **0.00** |

O5’s stated event flows independently reproduce: `−1,000 / 1.0939 − 750 / 1.0939² = −$1,540.9m`, or $(4.79) per share before the common-equity floor.

### Corrected sensitivities

| Outcome | `r − 100 bp` | Base | `r + 100 bp` | Net borrowing zero | P6 ratios through P10 and terminal |
|---|---:|---:|---:|---:|---:|
| O1 | 518.83 | 427.81 | 361.94 | 260.66 | 366.46 |
| O2 | 88.93 | 76.28 | 67.15 | 0.00; unfloored (9.10) | 55.39 |
| O3 | 0.00; unfloored (53.50) | 0.00; unfloored (49.19) | 0.00; unfloored (45.71) | 0.00; unfloored (58.86) | 0.00; unfloored (82.98) |
| O4 | 0.00; unfloored (22.02) | 0.00; unfloored (20.41) | 0.00; unfloored (18.98) | 0.00; unfloored (20.41) | 0.00; unfloored (24.82) |

### Terminal economics and moat test

| Outcome | Terminal reinvestment rate | `g / reinvestment rate` | P10-to-terminal book RONIC | `r` |
|---|---:|---:|---:|---:|
| O1 | 34.10% | 8.80% | 8.54% | 9.39% |
| O2 | 51.41% | 5.84% | 5.67% | 9.39% |
| O3 | 45.71% | 6.56% | 6.37% | 9.39% |
| O4 | (15.31)% | 6.53% | 6.60% | 9.39% |

No terminal excess return rests on a moat. Research’s two qualifying advantages remain properly classified:

- Dedicated capacity commitments are time-boxed switching costs ending with individual tranches around 2031–2032 and remain exposed to delivery, SLA, renegotiation and counterparty risk.
- Contracted power, land and interconnection positions are outcome-dependent cornered resources exposed to permitting, construction, rival procurement and technology change.

No evidence supports reclassifying product quality, ecosystem breadth, prepayments, scale, Avride data or management capability as a structural moat.

## Outcomes and probabilities

The outcomes still satisfy the required separation:

- O1 requires material independent platform, inference or asset-light economics.
- O2 is successful but capital-intensive contracted infrastructure without an independent software engine.
- O3 assumes demand remains available but deployment or acceptance fails.
- O4 assumes capacity is largely built but demand, utilization or price resets.
- O5 alone contains default, distressed exchange, restructuring or liquidation.

Thus, the O3 execution tail, O4 demand tail and O5 creditor-event tail do not overlap in their defining mechanisms. The R1 and R2 corrections change valuation schedules, not the primary evidence supporting the causal outcomes or their probabilities.

## Reproducibility

All independent arithmetic and corrections are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261111T225602Z-5a42/workings/04-refute-recompute.ps1:1). It imports no prior model code, uses decimal arithmetic and repeated-multiplication discount factors, and checks each owner-cash bridge and balance-sheet identity. SHA-256: `12CC831F6F218E92F61094BB439C8D2E90E3EF48641D6ABCD5CD7FD2B4F86DC2`.

All web sources below were retrieved November 11, 2026, by 17:54 CST:

- **SEC / Nebius**, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1); locators: cover, Items 4–5, financial statements, income-tax note pp. F-41–F-43.
- **SEC / Nebius**, [H1 2026 unaudited financial statements](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm); locators: pp. F-2–F-7, Notes 4, 7, 10, 12 and 17.
- **SEC / Nebius**, [Q2 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm?output=1); locators: pp. 3–5 and 9–11.
- **SEC / Nebius**, [August 2026 convertible-note pricing release](https://www.sec.gov/Archives/edgar/data/1513845/000110465926098924/tm2623617d1_ex99-1.htm); locators: lines 8–30.
- **U.S. Treasury**, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); locator: November 10, 2026 row, 10-year column.
- **Aswath Damodaran / NYU Stern**, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); locator: November 1, 2026 trailing-12-month adjusted-payout ERP.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | O2–O4 added standalone platform revenue to ACV/MW even though ACV/MW is reported as core AI-cloud revenue and no standalone platform revenue is disclosed. Remove the separate line outside O1. | Confirmed | Yes | O1 $0; O2 **−$11.90 est.**; O3 $0 reported/−$0.53 unfloored est.; O4 $0 reported/−$3.63 unfloored est.; weighted **−$4.76 est.** |
| **R2** | Assumption | Group margins were applied to Avride and TripleTen despite H1 adjusted-EBITDA losses of $74.2m and $19.8m. Use annualized P1 losses, fade to breakeven by P5 and assume no positive contribution thereafter. | Confirmed | Yes | O1 **−$29.54 est.**; O2 **−$10.88 est.**; O3 $0 reported/−$6.63 unfloored est.; O4 $0 reported/−$7.20 unfloored est.; weighted **−$11.73 est.** |
| **R3** | Calculation error | “P6 ratios retained” changed only terminal ratios instead of P7–P10 and terminal. Corrected original-path sensitivities are $395.16, $75.69, $(76.87) and $(14.41). | Confirmed | Yes | Base O1–O4 and weighted effect **$0.00 exact**; sensitivity effects versus reported: O1 −$14.76, O2 −$7.49, O3 −$8.21 unfloored, O4 −$1.58 unfloored. |
| **R4** | Calculation error | Terminal book RONIC used P9–P10 rather than P10-to-terminal invested capital and NOPAT. Correct original-path figures are 9.02%, 6.05%, 7.13% and 8.74%. | Confirmed | Yes | O1–O4 and weighted value **$0.00 exact**; metric-only correction. |
| **R5** | Outside discrepancy | August notes had $5.68bn estimated net proceeds versus $5.75bn gross principal. November carrying amount is unavailable because subsequent accretion is undisclosed. | Partly confirmed | No | Alternative: O1 +$0.14 est.; O2 +$0.14 est.; O3 $0 reported/+ $0.17 unfloored est.; O4 $0 reported/+ $0.16 unfloored est.; weighted **+$0.09 est.** |
| **R6** | Assumption | Immediate statutory cash tax omits the $206m gross NOL deferred-tax asset, but jurisdictional income and utilization timing are unavailable. | Partly confirmed | No | O1–O4 **$0 to +$0.64 bound** before discount; weighted **$0 to +$0.61 bound**; O5 $0. |
| **R7** | Assumption | Period 1 was not constructed from explicit quarterly revenue, commissioning, capex and prepayment components. Public filings give annual/RPO anchors but not the missing quarterly schedule. | Unresolved | No | Cannot compute: quarterly tranche acceptance, active MW, capex and receipt timing are not disclosed. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform Breakout | $457.34 | **$427.81** |
| O2 Contracted Scale | $99.06 | **$76.28** |
| O3 Buildout Shortfall | $0.00; unfloored $(42.03) | **$0.00**; unfloored $(49.19) |
| O4 Demand Reset | $0.00; unfloored $(9.58) | **$0.00**; unfloored $(20.41) |
| O5 Capital Restructuring | $0.00; unfloored $(4.79) | **$0.00**; unfloored $(4.79) |
| **Probability-weighted scenario value** | **$153.96** | **$137.47** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Breakout | 25% | **$427.81** |
| O2 | Contracted Scale | 40% | **$76.28** |
| O3 | Buildout Shortfall | 17% | **$0.00** |
| O4 | Demand Reset | 13% | **$0.00** |
| O5 | Capital Restructuring | 5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$137.47** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O2 | 40% → 40% | $99.06 → $87.16 |
| R1 | O3 | 17% → 17% | $0.00 → $0.00; unfloored $(42.03) → $(42.56) |
| R1 | O4 | 13% → 13% | $0.00 → $0.00; unfloored $(9.58) → $(13.21) |
| R2 | O1 | 25% → 25% | $457.34 → $427.81 |
| R2 | O2 | 40% → 40% | $87.16 → $76.28 |
| R2 | O3 | 17% → 17% | $0.00 → $0.00; unfloored $(42.56) → $(49.19) |
| R2 | O4 | 13% → 13% | $0.00 → $0.00; unfloored $(13.21) → $(20.41) |
| R3 | O1–O4 | Unchanged | Representative values unchanged; pre-fade sensitivities corrected |
| R4 | O1–O4 | Unchanged | Representative values unchanged; terminal RONIC metric corrected |