# Moderna (MRNA) — refute stage

Valuation date: **2026-10-29**. Security: **Moderna, Inc. common stock, $0.0001 par value, Nasdaq ticker MRNA**. Reproducible files: [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/MRNA-20261029T231355Z-2d3e/refute.md) and [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/MRNA-20261029T231355Z-2d3e/refute_calc.ps1).

The corrected scenario value is **$39.31/share**, down **$0.27/share** from $39.58. This small net change conceals two large, offsetting corrections: removing an unidentified duplicate reinvestment deduction adds $3.86/share, while charging an evidenced refinancing cost after the debt maturities subtracts $4.39/share.

## Findings first

1. **Post-maturity interest was unsupported.** The model held $3.6 billion of debt constant but reduced annual interest to $45 million after P6—an effective 1.25%. The $3.0 billion notes are interest-free only until March 1, 2032; the current $0.6 billion secured term loan bore 9.20% and matures in November 2030. Under constant shares and zero net borrowing, refinancing or cash settlement is required. I apply 9.20% as the best directly observed refinancing-rate estimate. [Moderna Q2 2026 Form 10-Q, Note 11, lines 1019–1029](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm); [September 1, 2026 Form 8-K, lines 93–94 and 142](https://www.sec.gov/Archives/edgar/data/1682852/000119312526378505/d108896d8k.htm). Retrieved 2026-10-29 18:51 CDT.

2. **“Other reinvestment” duplicated forecast expense.** The model deducted another $0.09–$0.37 billion in P10 for launch, evidence and process investment while R&D and SG&A already included clinical trials, technical development, manufacturing, facilities, outside services and postmarketing work. Moderna expenses R&D as incurred; no separate cash payment or asset supported the plug. I removed it. This does not establish high RONIC because maintenance and growth R&D remain unseparated. [Moderna 2025 Form 10-K, lines 2396–2428 and 3242–3247](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). Retrieved 2026-10-29 18:51 CDT.

3. **The terminal calculation discarded finite NOL shields and used a transition-year cash flow.** IDs 3–5 retained modeled NOLs at P10, yet terminal value immediately taxed all profit at 21%. I separately value future 80%-limited NOL use. P11 is now rolled from stable EBIT, D&A, capex and NWC ratios with fixed debt interest. [Moderna 2025 Form 10-K, Note 14, lines 4083–4133](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). Retrieved 2026-10-29 18:51 CDT.

4. **“Process power” is not demonstrated.** Moderna documents automated intismeran manufacture and proprietary know-how, but not a lower cost, faster commercial cycle, higher yield or quality that rivals cannot match. This is a capability claim, not process power. Issued respiratory patents remain protected IP; intismeran has one granted and one allowed U.S. patent, but its expiry was not disclosed. I apply the classification change but do not impose a second reinvestment deduction without a maintenance/growth R&D split. [Moderna 2025 Form 10-K, lines 760–792 and 826–842](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q2 2026 Form 10-Q, lines 1042–1055](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm). Retrieved 2026-10-29 18:51 CDT.

5. **Excess assets omit unreported July–October operating cash flow.** The $7.0885 billion correctly incorporates the settlement and note/capped-call proceeds but starts from June liquidity. July guidance plus the later financing implies year-end liquidity $0.760–$1.260 billion below the June pro forma amount. With no Q3 filing available, I leave the baseline unchanged and treat $1.260 billion as a downside bound. [Moderna Q2 2026 release, lines 10 and 36–53](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000147/exhibit9912026q2pressrelea.htm); [September 2026 Form 8-K, line 142](https://www.sec.gov/Archives/edgar/data/1682852/000119312526378505/d108896d8k.htm). Retrieved 2026-10-29 18:51 CDT.

6. **ID6 included a full P6 loss after a March 2032 restructuring.** Only 124/366 of P6 precedes the note maturity. Prorating P6 changes unfloored ID6 value from −$1.80 to −$0.56/share; reported value remains $0 because the equity floor binds.

7. **The operating balance sheet was incomplete.** PP&E and NWC roll correctly, but cash, debt, other operating balances and equity were not assembled into a complete balancing statement. This is a control omission, not a reproduced DCF error.

## Checks that held

- The discount rate is correct: `4.98% Treasury + 4.20% ERP = 9.18%`. [U.S. Treasury, October 29 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, October ERP, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

- The 441.235889 million gross diluted-share proxy is reproducible from 399.235889 million outstanding shares plus 42 million excluded equivalents. The convertible remains debt and is not also added to shares. [Moderna Q2 2026 Form 10-Q, cover line 59 and Note 15 lines 1132–1150](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm).

- Probabilities total exactly 1.00. The `R` override followed by the mutually exclusive O/P cells and residual remains exhaustive. No probability changes.

- Period-1 figures and the held-P6-ratio sensitivities recompute to the model’s displayed values.

- Every PP&E and NWC roll-forward and every explicit PV total adds correctly.

## Common baseline re-derived

| Line | FY2025 | H1 2026 | H1 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 1.944 | 0.534 | 0.250 | **2.228** |
| Net income attributable to common | −2.822 | −2.125 | −1.796 | **−3.151** |
| D&A | 0.215 | 0.122 | 0.096 | **0.241** |
| Capex | 0.192 | 0.099 | 0.120 | **0.171** |
| Operating working-capital investment | −0.222 | 0.297 | 0.492 | **−0.417** |

H1 2026 working-capital investment is the reported $0.653 billion source adjusted for the $0.950 billion settlement accrual. [2025 Form 10-K, lines 2811–2838 and 2953–3012](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q2 2026 release, lines 108–142 and 202–254](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000147/exhibit9912026q2pressrelea.htm).

Reported-income owner cash:

`−3.151 + 0.241 − 0.171 − (−0.417) = −2.664`.

Settlement-normalized owner cash:

`−2.664 + 0.876 = −1.788`.

## Applied corrections

The corrected interest schedule is:

- P1–P4: $0.060 billion annually.
- P5: `$0.600 × 9.20% = $0.0552` billion.
- P6: `$0.600 × 9.20% + $3.000 × 9.20% × 8/12 = $0.2392` billion.
- P7–P10 and terminal: `$3.600 × 9.20% = $0.3312` billion.

Terminal calculations use:

`EBIT11 = EBIT10 × (1 + g)`

`NI11 = (EBIT11 − fixed interest) × (1 − 21%)`

`D&A11 = D&A10 × (1 + g)`

`capex11 = capex10 × (1 + g)`

`ΔNWC11 = NWC10 × g`

`TV10 = owner cash11 / (r − g)`

### Corrected owner-cash bridges

| ID | P10 revenue | P10 NI | D&A | Capex | ΔNWC | Other reinvestment | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.50 | 3.143 | 0.350 | 0.640 | 0.023 | 0 | **2.830** | 27.0% |
| 2 | 7.64 | 2.205 | 0.330 | 0.560 | 0.019 | 0 | **1.956** | 25.6% |
| 3 | 5.92 | 1.195 | 0.300 | 0.480 | 0.023 | 0 | **0.992** | 16.8% |
| 4 | 4.43 | 0.432 | 0.260 | 0.330 | 0.017 | 0 | **0.345** | 7.8% |
| 5 | 1.75 | −0.246 | 0.120 | 0.120 | 0.001 | 0 | **−0.247** | −14.1% |
| 6 | P6 0.93 | P6 −1.367 | 0.140 | 0.140 | 0.034 | 0 | **P6 −1.401** | n/m |

| ID | Explicit PV | Terminal PV | NOL-shield PV | Excess assets | Unfloored equity | Value/share |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6.597 | 19.991 | 0 | 7.089 | 33.677 | **$76.32** |
| 2 | 1.654 | 11.635 | 0 | 7.089 | 20.378 | **$46.18** |
| 3 | −0.500 | 5.248 | 0.255 | 7.089 | 12.092 | **$27.41** |
| 4 | −2.615 | 1.763 | 0.319 | 7.089 | 6.555 | **$14.86** |
| 5 | −4.800 | −1.114 | 0 | 7.089 | 1.174 | **$2.66** |
| 6 | −7.337 | 0 | 0 | 7.089 | −0.249 | **$0.00 floor** |

## Competitive-advantage correction

| Item | Corrected classification | End condition / durability | Treatment |
|---|---|---|---|
| Approved respiratory patents | Protected IP | U.S. 2041; Europe 2036; earlier invalidation or design-around | Structural U.S. moat through and beyond P10 |
| Intismeran patents and trade secrets | Protected IP; durability unresolved | Undisclosed expiry, invalidation, design-around or competition | Barrier exists, but precise terminal RONIC is unsupported |
| Automated intismeran manufacture | Capability claim | Commercial cost, throughput and rival comparison remain unproved | Enters probabilities and execution risk |
| Pipeline breadth | Market opportunity/diversification | Clinical failure, competition and demand depletion | Probabilities and funding only |

Forcing IDs 1–2 terminal return on new capital to `r` would reduce ID1 by $14.87/share, ID2 by $8.48/share and the weighted value by $6.11/share. This remains an unapplied estimate because forecast R&D is not divided between maintenance and growth.

## Outcome challenge

The partition remains:

1. If restructuring/default `R` occurs, assign ID6.
2. Otherwise, `O≥2` and `P≥2` assigns ID1.
3. `O≥2` and `P<2` assigns ID2.
4. `O<2` and `P≥2` assigns ID3.
5. `O<2`, `P<2` and marketed intismeran `I` assigns ID4.
6. Every residual non-restructuring path assigns ID5.

All pairs remain disjoint and the residual ensures coverage. Product-gate tests are unchanged. ID5’s negative terminal owner cash is not automatically an `R` event under the stipulated owner-funding convention.

## Findings table

Findings: ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition of a material assumption | Signed per-share effect by outcome and weighted | Applied or not
---|---|---|---|---|---|---|---|---|---
F1 | Material | Calculation error | 1–5 | Independently rebuilt P11 | Fixed interest and stable NWC were not rolled separately | Build P11 from terminal ratios | Supported | ID1 +$0.02; ID2 +$0.02; ID3 +$0.01; ID4 +$0.01; ID5 +$0.01; weighted +$0.01, exact | Applied
F2 | Material | Calculation error | 3–5 | 2025 10-K Note 14; modeled NOLs | Terminal tax discarded finite NOL shields | Value future 80%-limited NOL use | Supported | ID3 +$0.43; ID4 +$0.80; ID5 +$0.07; weighted +$0.25, exact | Applied
F3 | Material | Assumption | 1–4 | 2025 10-K R&D policy | Reinvestment plug duplicated R&D/SG&A/capex | Remove plug | Rejected | ID1 +$7.14; ID2 +$4.19; ID3 +$3.91; ID4 +$1.66; weighted +$3.86, estimate | Applied
F4 | Material | Assumption | 1–5 | 2026 10-Q Note 11; September 8-K | $45m cannot refinance constant $3.6bn debt | Use observed 9.20% rate as estimate | Rejected | ID1 −$4.64; ID2 −$4.67; ID3 −$4.48; ID4 −$4.48; ID5 −$4.42; weighted −$4.39, estimate | Applied
F5 | Material | Assumption | 1–2 | IP, manufacturing and litigation disclosures | Rival-unmatched process power is not demonstrated | Reclassify process claim | Weakened; cash effect unresolved | ID1 −$14.87; ID2 −$8.48; weighted −$6.11, sensitivity estimate | Classification applied; value not applied
F6 | Material | Assumption | 1–6 | June liquidity, July guidance and September financing | Excess assets omit unreported burn | Retain baseline; show bound | Unresolved | IDs1–4 −$2.86 each; ID5 −$2.66; ID6 $0; weighted −$2.73, bound | Not applied
F7 | Minor | Assumption | 1–6 | Model schedules | No complete balancing operating statement | Build full balance sheet later | Unresolved | Cannot compute; no omitted flow identified | Not applied
F8 | Minor | Calculation error | 6 | Note maturity and P6 dates | Full P6 counted after restructuring | Prorate to 124/366 | Supported | Reported $0; unfloored ID6 +$1.24/share, exact | Applied

## Workings table

Workings: Outcome | Modeled value | Your recomputed value
---|---:|---:
1 — Dual platform | $73.81 | **$76.32**
2 — Oncology franchise | $46.65 | **$46.18**
3 — Portfolio renewal | $27.53 | **$27.41**
4 — Intismeran bridge | $16.86 | **$14.86**
5 — Solvent retrenchment | $7.00 | **$2.66**
6 — Capital restructuring | $0.00 | **$0.00**
**Probability-weighted** | **$39.58** | **$39.31**

Before corrections, the independent rebuild produced $73.8068, $46.6490, $27.5328, $16.8649, $7.0039 and $0.0000, matching every modeled value to the cent.

## Joint sensitivity

Sensitivity: One joint sensitivity of the effects not applied only, flagging overlaps

This combines the $1.260 billion missing-cash bound with terminal RONIC equal to `r` for IDs 1–2. The RONIC reserve overlaps F3 and is an alternative treatment, not an additive finding.

| Outcome | Corrected value | Joint sensitivity | Change |
|---|---:|---:|---:|
| 1 — Dual platform | $76.32 | $58.60 | −$17.73 |
| 2 — Oncology franchise | $46.18 | $34.85 | −$11.34 |
| 3 — Portfolio renewal | $27.41 | $24.55 | −$2.86 |
| 4 — Intismeran bridge | $14.86 | $12.00 | −$2.86 |
| 5 — Solvent retrenchment | $2.66 | $0.00 | −$2.66 |
| 6 — Capital restructuring | $0.00 | $0.00 | $0.00 |
| **Probability-weighted** | **$39.31** | **$30.46** | **−$8.84** |

Outcome table:  ID | Name | Probability | Per-share value
---|---|---:|---:
1 | Dual platform | 24% | **$76.32**
2 | Oncology franchise | 30% | **$46.18**
3 | Portfolio renewal | 12% | **$27.41**
4 | Intismeran bridge | 25% | **$14.86**
5 | Solvent retrenchment | 5% | **$2.66**
6 | Capital restructuring | 4% | **$0.00**
**Total** | **Scenario value** | **100%** | **$39.31**

Change log: Finding | ID | Probability before -> after | Value before -> after
---|---:|---:|---:
Exact terminal P11 roll-forward | 1 | 24% -> 24% | $73.81 -> $73.82
Exact terminal P11 roll-forward | 2 | 30% -> 30% | $46.65 -> $46.67
Exact terminal P11 roll-forward | 3 | 12% -> 12% | $27.53 -> $27.55
Exact terminal P11 roll-forward | 4 | 25% -> 25% | $16.86 -> $16.87
Exact terminal P11 roll-forward | 5 | 5% -> 5% | $7.00 -> $7.01
Finite NOL shield | 3 | 12% -> 12% | $27.55 -> $27.97
Finite NOL shield | 4 | 25% -> 25% | $16.87 -> $17.67
Finite NOL shield | 5 | 5% -> 5% | $7.01 -> $7.08
Remove unidentified duplicate reinvestment | 1 | 24% -> 24% | $73.82 -> $80.96
Remove unidentified duplicate reinvestment | 2 | 30% -> 30% | $46.67 -> $50.86
Remove unidentified duplicate reinvestment | 3 | 12% -> 12% | $27.97 -> $31.88
Remove unidentified duplicate reinvestment | 4 | 25% -> 25% | $17.67 -> $19.33
Evidence-based refinancing cost | 1 | 24% -> 24% | $80.96 -> $76.32
Evidence-based refinancing cost | 2 | 30% -> 30% | $50.86 -> $46.18
Evidence-based refinancing cost | 3 | 12% -> 12% | $31.88 -> $27.41
Evidence-based refinancing cost | 4 | 25% -> 25% | $19.33 -> $14.86
Evidence-based refinancing cost | 5 | 5% -> 5% | $7.08 -> $2.66
Prorate cash to March 2032 restructuring; floor binds | 6 | 4% -> 4% | $0.00 -> $0.00
**All applied findings** | **Total** | **100% -> 100%** | **$39.58 -> $39.31**