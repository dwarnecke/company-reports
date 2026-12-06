# FIS — Refute stage

Security: Fidelity National Information Services, Inc. common stock, $0.01 par value, NYSE: FIS.  
Valuation date: November 10, 2026.

The original DCF arithmetic reproduces exactly at its 9.29% hurdle rate. I found one applied valuation correction: Treasury subsequently published the November 10 ten-year par yield at 4.98%, raising `r` from 9.29% to 9.39%. Corrected outcome values are $82.17, $64.04, $62.91, $20.21 and $0.00; the probability-weighted value falls from $64.20 to **$63.18 per share**.

I also corrected two partition defects, two sensitivity formulas and one moat classification. None of those five changes alters the representative base cash flows or probabilities.

All sources below were retrieved or rechecked November 10, 2026, 16:03–19:28 CST. No market quote, analyst estimate, consensus forecast or reverse DCF entered a conclusion.

## Findings

### R1 — The hurdle rate requires a sourced update

Treasury’s page now contains a November 10, 2026 row with a 4.98% nominal ten-year par yield, replacing November 9’s 4.88% as the newest published observation. Damodaran’s November 1 trailing-twelve-month adjusted-payout ERP remains 4.41%.

Therefore:

`r = 0.0498 + 0.0441 = 0.0939`, or **9.39%**.

The original model was arithmetically correct using the observation then cited, but it is no longer using the newest official observation available on the valuation date. This is applied and reduces the weighted value by $1.02 per share. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10 row, 10-year column; [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), November 1, 2026 ERP entry.

### R2 — O1’s leverage classifier contradicts its modeled path

The modeled O1 path achieves $125 million of cost synergy and $45 million of revenue synergy by P4 and has consecutive recurring growth above 4%, but P4 gross leverage is 3.25× rather than the former 2.8× test. Under the old partition, the path labeled and valued as O1 had to be assigned to O2.

The problem is the Weigh-stage partition, not the financing schedule. The 2.8× threshold is a financing condition rather than part of the operating mechanism that distinguishes platform compounding from a sticky plateau. It also conflicts with the required `L × net investment` financing convention.

I removed leverage from the O1 assignment test and retained it as an observable financing condition. The probabilities and values are unchanged by this repair.

### R3 — The O3 spin language was not ownership-consistent

The former rule required a transaction to remove revenue “from FIS common shareholders.” A pro-rata spin removes a business from FIS’s consolidated issuer but ordinarily distributes the separated shares to those same holders.

The corrected rule tests whether at least 15% of valuation-date pro-forma revenue leaves the consolidated FIS issuer. Distributed spin shares are separately valued as transaction consideration. The modeled O3 path is an asset sale, so this repair has no numerical effect.

### R4 — The no-net-borrowing sensitivity did not set net borrowing to zero throughout the model

The prior sensitivity subtracted net borrowing from owner cash but retained the debt and interest paths created by that borrowing. A proper rerun sets financing share to zero, rolls debt accordingly, and recalculates interest and terminal cash.

This is a reproduced calculation error in the sensitivity, not in the base DCF. At the old 9.29% rate, the corrected sensitivity is lower by $1.30 for O1, $1.28 for O2, $8.97 for O3 and $0.27 for O4. O5 remains floored at zero.

### R5 — The P5-ratios-held sensitivity released its working-capital ratio in the terminal year

The prior sensitivity held P5 EBITDA, D&A, capex and working-capital-investment ratios during P6–P10, but terminal working-capital investment reverted to closing working capital multiplied by `g`. That does not keep the pre-fade ratio through the terminal year.

Holding all four P5 ratios through the terminal year lowers the old-rate sensitivities by $1.20, $1.22, $0.71 and $1.04 for O1–O4 respectively. This does not alter the base DCF.

### R6 — Regulatory standing is not a demonstrated moat

Research correctly established that FIS holds required licences and is subject to FFIEC, SEC, FINRA, FCA and DORA oversight. It did not establish a differential economic barrier against already regulated competitors. FIS itself describes the markets as intensely competitive across established firms and new entrants.

Regulatory standing is therefore reclassified from a moat to a necessary qualification and regulatory-risk condition. The model stated that terminal excess returns relied only on switching costs and efficient scale, so the reclassification has a $0.00 effect. Source: [FIS 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Part I, “Competition” and “Government Regulation,” pp. 7–8 and related risk factors.

The other two classified moats survive:

- Embedded core, issuer and capital-markets systems create presently demonstrated switching costs through migration, implementation, validation, retraining and operational risk. Multi-year contracts and $24.5 billion of remaining performance obligations support—but do not themselves constitute—that barrier. [FIS Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Note 4, pp. 14–16.
- Sunk processing, security and compliance infrastructure supports an efficient-scale barrier to new entry. Existing scaled competitors and modular cloud substitutes remain explicit erosion channels.

### R7 — O3’s consideration remains an unsupported appraisal judgment

The 9.8× Worldpay precedent is not a Capital Markets appraisal, and FIS has not disclosed the assets, tax basis, stranded costs or buyer interest for a qualifying transaction. FIS’s current strategic review establishes the outcome mechanism but not the consideration.

As an unapplied sensitivity, using the official 2025 transaction multiples of 8.5× for Worldpay and 12.3× for Issuer produces O3 values of $60.42 to $67.70, versus $62.91 at 9.8×. These are illustrative estimates, not bounds. Sources: [FIS, “Sale of a Majority Stake of Worldpay at $18.5B,” pp. 5 and 8](https://www.investor.fisglobal.com/static-files/0a8c1fab-f2b3-46e2-ab5f-a1ad156d7244); [Global Payments transaction presentation, p. 6](https://investors.globalpayments.com/financial-information/all-sec-filings/content/0001104659-25-035771/tm2512552d1_ex99-2.htm).

### R8 — The working-capital fade remains unproven

Reported working-capital investment was 4.78% of revenue in 2025 and 7.74% on the TTM calculation. The model fades that ratio to 0.6%–0.7% in O1–O3 and 0.3% in O4. Management expects working-capital actions, but it has not provided a sustained normalized ratio supporting that fade.

The evidence does not prove the fade wrong, so I did not replace it. Holding only the P5 working-capital-investment ratio through the terminal year would reduce O1 by $1.99, O2 by $1.86, O3 by $1.17 and O4 by $1.57, for a $1.77 weighted effect. This remains an unapplied sensitivity.

### R9 — Terminal excess returns are possible but weakly quantified

The recomputed terminal NOPAT RONICs are 49.0% for O1, 41.8% for O2 and 34.8% for O3, far above `r` and the current 4.6% book operating-return proxy. Switching costs and efficient scale support excess returns qualitatively, while expensed development and fading acquisition amortization make the accounting denominator unusually small.

No filing supplies segment invested capital or normalized incremental returns capable of validating the magnitude. Conversely, no primary evidence establishes a replacement terminal return. This remains unresolved and unapplied rather than imposing an arbitrary reduction.

### R10 — The O4 financing contradiction belongs to the Weigh stage

The Weigh stage described O4 as having near-zero net borrowing. The model used common `L`, as the policy requires absent evidence of different financing lenders would provide. FIS had refinanced the acquisition facility, retained substantial revolving capacity and had not disclosed an erosion-state covenant restriction.

The earlier Weigh description was wrong; the modeled financing convention is retained. [FIS Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Note 7, pp. 19–21, and Liquidity and Capital Resources.

## Corrections and independent recomputation

### Source currency

FIS’s investor-release index showed November 5 as its latest release, while its latest SEC filings remained the November 4 10-Q and 8-K. I found no company filing, release or other primary company announcement dated after the November 10 valuation date as of 19:28 CST. [FIS press-release index](https://www.investor.fisglobal.com/press-releases); [SEC filing directory for the latest 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/).

### TTM baseline

USD millions. Every line independently recomputes as FY2025 plus 9M2026 less 9M2025.

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 10,677 | 10,126 | 7,865 | **12,938** |
| Net income attributable to FIS | 382 | 2,954 | (128) | **3,464** |
| D&A | 1,883 | 1,969 | 1,415 | **2,437** |
| Capex including financed additions | 1,174 | 1,086 | 806 | **1,454** |
| Working-capital investment | 510 | 821 | 330 | **1,001** |
| SBC expense, not added back | 181 | 146 | 136 | **191** |
| Operating income | 1,741 | 1,590 | 1,212 | **2,119** |
| Net borrowing | 1,080 | 7,677 | 1,004 | **7,753** |

Owner-cash bridge before acquisition reinvestment:

`3,464 + 2,437 − 1,454 − 1,001 + 7,753 = 11,199`.

This is not a run rate: net income contains the estimated $2.2 billion pre-tax Worldpay gain and $44 million associated tax expense, while net borrowing principally financed Issuer. The normalized reference also reproduces:

- Normalized NI: `3,464 − (2,200 − 44) = 1,308`.
- Owner cash before financing: `1,308 + 2,437 − 1,454 − 1,001 = 1,290`, or 9.97% of revenue.

The gain and tax are disclosed in [FIS Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), MD&A, p. 39. The underlying statements are on pp. 2–7; the prior-year figures are in [FIS 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), pp. 52–55.

### Corrected common constants

- `r = 4.98% + 4.41% = 9.39%`.
- Diluted shares: 516.470244 million, unchanged.
- Excess assets: $140 million, unchanged.
- Opening invested capital: `$20,769 debt + $16,228 common equity − $140 excess cash = $36,857 million`.
- `L = $20,769 / $36,857 = 56.350218%`.
- Probabilities sum to exactly 1.000000000000.

### Timing and period-one checks

P1 ends November 10, 2027. The common revenue reference still reproduces as:

- 51/92 of implied Q4 2026 revenue; plus
- 314/365 of preliminary FY2027 revenue;
- total: **$13,477.7 million**.

The forecast remains within the disclosed testing limits:

| Test | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| P1 revenue | 13,600 | 13,480 | 13,480 | 13,100 | 12,800 |
| Revenue vs. $13,477.7 reference | +0.9% | +0.0% | +0.0% | −2.8% | −5.0% |
| GAAP EBITDA margin | 37.5% | 37.0% | 37.0% | 35.0% | 33.0% |
| Capex | 1,428 | 1,415 | 1,415 | 1,441 | 1,408 |
| D&A | 2,584 | 2,561 | 2,561 | 2,489 | 2,432 |
| Tax rate | 12.25% | 12.25% | 12.25% | 12.25% | 12.25% |

Q3 annualized reference values were $13,816 revenue, 38.65% GAAP EBITDA margin, $1,444 capex and $2,700 total D&A. Only O5’s margin differs by more than 10%, as already justified by its disruption and restructuring mechanism. FY2026 and preliminary FY2027 guidance are in [FIS Q3 2026 presentation](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), pp. 16–18.

The September 30 balance sheet remains the opening balance sheet. Unknown October 1–November 10 operating cash, disposition taxes and debt movements cannot be established and remain treated as zero; future receipts begin after November 10.

### Corrected DCF recomputation

USD millions except per-share values.

| ID | Explicit cash PV | Terminal PV | Excess assets | Unfloored equity | Per share | Full zero-net-borrowing rerun |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 16,507 | 25,790 | 140 | 42,437 | **$82.17** | $81.03 |
| O2 | 13,810 | 19,123 | 140 | 33,073 | **$64.04** | $63.51 |
| O3 | 16,823 | 15,526 | 140 | 32,490 | **$62.91** | $69.08 |
| O4 | 5,111 | 5,189 | 140 | 10,440 | **$20.21** | $19.94 |
| O5 | (627) | — | — | (627) | **$0.00** | $0.00 |

The O5 common-equity floor binds. Every annual balance sheet satisfies both `working capital + long-lived operating assets = invested capital` and `debt + common operating capital = invested capital` with zero decimal difference.

The terminal owner-cash bridges also reproduce:

| ID | Revenue | NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 19,666 | 4,177 | 1,672 | 1,770 | 149 | 59 | 172 | 4,043 |
| O2 | 17,503 | 3,341 | 1,488 | 1,575 | 126 | 35 | 140 | 3,233 |
| O3 | 13,111 | 2,724 | 1,114 | 1,206 | 110 | 26 | 128 | 2,625 |
| O4 | 11,649 | 1,183 | 990 | 1,083 | 24 | — | 66 | 1,132 |

| ID | Terminal reinvestment rate | `g / reinvestment` | Balance-sheet NOPAT RONIC |
|---|---:|---:|---:|
| O1 | 6.12% | 48.99% | 47.57% |
| O2 | 5.98% | 41.84% | 40.82% |
| O3 | 7.18% | 34.82% | 33.97% |
| O4 | 5.69% | 8.78% | 8.74% |

The complete independent decimal recomputation is in [04-refute-fis-recompute.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261110T211348Z-eba9/workings/04-refute-fis-recompute.ps1).

### Corrected sensitivities

| ID | Prior reported no-NB | Full rerun at old 9.29% | Full rerun at corrected 9.39% |
|---|---:|---:|---:|
| O1 | $83.68 | $82.38 | **$81.03** |
| O2 | $65.76 | $64.48 | **$63.51** |
| O3 | $78.75 | $69.78 | **$69.08** |
| O4 | $20.45 | $20.18 | **$19.94** |
| O5 | $0.00 | $0.00 | **$0.00** |

| ID | Prior P5-ratios-held | Corrected at old 9.29% | Corrected at 9.39% |
|---|---:|---:|---:|
| O1 | $74.91 | $73.71 | **$72.50** |
| O2 | $57.76 | $56.54 | **$55.69** |
| O3 | $53.66 | $52.95 | **$52.32** |
| O4 | $14.20 | $13.16 | **$13.03** |

### Corrected partition rule

At each period end and immediately after a qualifying event, test in this order:

1. **O5 — Capital restructuring:** bankruptcy, insolvency, payment default beyond grace, distressed exchange, supervised restructuring or liquidation.
2. **O3 — Portfolio separation:** if O5 does not apply, a definitive change of control or sale, merger or spin removes businesses representing at least 15% of valuation-date pro-forma revenue from the consolidated FIS issuer. Distributed spin shares are valued separately as consideration.
3. **O4 — Client erosion:** if neither prior test applies, recurring revenue has a nonpositive CAGR across any three consecutive periods; company evidence attributes a material part to deconversion, competitive replacement, consolidation, insourcing, service failure or failed implementation; and P10 recurring revenue remains below its pre-erosion peak.
4. **O1 — Platform compounding:** if no prior test applies, by P4 FIS realizes at least $125 million of cost synergy and $45 million of annual revenue synergy and reports acquisition- and currency-adjusted recurring growth of at least 4% in two consecutive P2–P4 periods, with no later O4 or O5 trigger.
5. **O2 — Sticky plateau:** residual.

Leverage remains forecast and disclosed but no longer assigns O1 versus O2. The precedence order makes every pair mutually exclusive; O2’s residual makes the set exhaustive. Macro, cyber, regulatory and international shocks continue to be assigned by their realized consequence.

| ID | Corrected resolved by |
|---|---|
| O1 | P4 synergy and recurring-growth tests, subject to no subsequent O4/O5 trigger through P10 |
| O2 | P10 as the residual after all earlier tests |
| O3 | A qualifying definitive agreement or closing by P10 |
| O4 | P10 after all three persistent-erosion conditions |
| O5 | Immediately upon the first restructuring event through P10 |

The representative schedules now map correctly: O1 passes its synergy and recurring-growth tests; O3 removes 25.96% of reference revenue; O4 passes all three erosion conditions; O5 triggers at P2; O2 is residual.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Outside discrepancy | Treasury published a 4.98% November 10 ten-year par yield; `r` must be 9.39%, not 9.29%. | Confirmed | Yes | O1 −$1.42; O2 −$1.02; O3 −$0.85; O4 −$0.25; O5 $0.00; weighted **−$1.02**, calculation to cents |
| R2 | Assumption | O1’s modeled path failed the former 2.8× classifier despite satisfying its operating mechanism. Remove leverage from assignment and retain it as a financing condition. | Confirmed | Yes | O1–O5 $0.00; weighted $0.00 |
| R3 | Assumption | A pro-rata spin removes a business from consolidated FIS but not from the economic ownership of FIS holders. Value distributed shares as consideration. | Confirmed | Yes | O1–O5 $0.00; weighted $0.00 |
| R4 | Calculation error | Prior no-net-borrowing sensitivity removed the cash-flow line without rerolling debt and interest. | Confirmed | Yes | Base values and weighted value $0.00; old-rate sensitivity effects: O1 −$1.30, O2 −$1.28, O3 −$8.97, O4 −$0.27, O5 $0.00 |
| R5 | Calculation error | P5-ratios-held sensitivity did not retain the P5 WC-investment ratio in the terminal year. | Confirmed | Yes | Base values and weighted value $0.00; sensitivity effects: O1 −$1.20, O2 −$1.22, O3 −$0.71, O4 −$1.04 |
| R6 | Assumption | Regulatory licences establish eligibility but not a differentiated barrier against already regulated competitors; reclassify as regulatory qualification/risk. | Confirmed | Yes | O1–O5 $0.00; weighted $0.00 because the model did not use this item to support terminal returns |
| R7 | Assumption | O3’s 9.8× multiple, sale perimeter and 90% net fraction are not Capital Markets transaction terms. | Unresolved | No | O3 −$2.49 to +$4.79 estimate using 8.5×–12.3×; other outcomes $0.00; weighted −$0.20 to +$0.38 estimate |
| R8 | Assumption | Working-capital fade is materially below reported history and management has not quantified a normalized terminal level. | Unresolved | No | P5-ratio sensitivity: O1 −$1.99, O2 −$1.86, O3 −$1.17, O4 −$1.57, O5 $0.00; weighted −$1.77 estimate |
| R9 | Assumption | O1–O3 terminal RONIC substantially exceeds `r`; structural moats support excess returns qualitatively but do not establish their magnitude. | Unresolved | No | Cannot compute without inventing a terminal reinvestment or margin path unsupported by primary evidence |
| R10 | Assumption | Objection that O4 should use near-zero net borrowing conflicts with the policy and lacks lender evidence; the Weigh description, not the model schedule, was wrong. | Rejected | No | O1–O5 $0.00; weighted $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform compounding | $83.59 | **$82.17** |
| O2 Sticky plateau | $65.06 | **$64.04** |
| O3 Portfolio separation | $63.75 | **$62.91** |
| O4 Client erosion | $20.46 | **$20.21** |
| O5 Capital restructuring | $0.00 | **$0.00** |
| Probability-weighted value | $64.20 | **$63.18** |

At the original 9.29% rate, the independent recomputation reproduced every modeled value exactly to the cent.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 27% | **$82.17** |
| O2 | Sticky plateau | 53% | **$64.04** |
| O3 | Portfolio separation | 8% | **$62.91** |
| O4 | Client erosion | 10% | **$20.21** |
| O5 | Capital restructuring | 2% | **$0.00** |
| **Total / scenario value** |  | **100%** | **$63.18** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 27% → 27% | $83.59 → **$82.17** |
| R1 | O2 | 53% → 53% | $65.06 → **$64.04** |
| R1 | O3 | 8% → 8% | $63.75 → **$62.91** |
| R1 | O4 | 10% → 10% | $20.46 → **$20.21** |
| R1 | O5 | 2% → 2% | $0.00 → **$0.00** |
| R2 | O1 | 27% → 27% | $82.17 → $82.17; assignment rule repaired |
| R3 | O3 | 8% → 8% | $62.91 → $62.91; spin consideration clarified |
| R4 | O1–O5 | Unchanged | Base values unchanged; no-net-borrowing sensitivities corrected |
| R5 | O1–O4 | Unchanged | Base values unchanged; P5-ratios-held sensitivities corrected |
| R6 | O1–O5 | Unchanged | Values unchanged; regulatory standing reclassified as not a moat |