# Johnson & Johnson (NYSE: JNJ) — Refute stage

**Valuation date:** 2026-10-27 (America/Chicago). **Security:** Johnson & Johnson common stock, $1 par value, NYSE: JNJ. **Currency:** USD; model amounts are $ millions unless stated. **Source retrieval:** 2026-10-27, 22:00–22:10 CDT.

## Conclusion

The filed baseline, discount rate, probabilities, discount factors, and stated cash-flow arithmetic reperform. Three corrections are required:

1. The model normalized talc charges out of earnings but never paid the already-accrued talc reserve.
2. It counted $1.325 billion of investments without readily determinable fair values as excess assets despite Research requiring a haircut or exclusion.
3. O4 Platform Dislocation improperly combined MedTech failure with O1’s most favorable pharmaceutical path, although O4’s partition condition is independent of pharmaceutical performance.

Applying these corrections reduces the probability-weighted value from **$109.46 to $104.38 per share [D]**. Probabilities remain **25% / 45% / 20% / 9% / 1%**, totaling exactly 1.00. No outcome is added or removed.

The competitive-advantage conclusion survives: pharmaceutical patents are time-boxed, while device ecosystems and regulatory positions are outcome-dependent. No structural moat supports terminal returns above `r`. However, the model’s claimed NOPAT and balance-sheet verification does not survive: its terminal-return calculation used net income after interest, and its “operating balance sheet” was only an invested-capital accumulator.

Evidence labels: **[S]** sourced fact, **[D]** reproduced derivation, **[J]** judgment. Signed effects are relative to the independently reproduced original DCF.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition of material assumption | Signed per-share effect by outcome and weighted | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | **Material** | **Calculation error** | O1–O4 | Q3 10-Q Note 11 reports a **$9.0B present-value talc reserve**, about half current ([lines 1592–1593](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)). The 2023–24 talc charges carried an approximately **22%** U.S. tax rate ([2025 10-K, line 2443](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm)). | The accrual reduced historical earnings, but its later payment does not reduce future net income. The forecast normalized the charge and contained no legal-liability roll or payment line. | Deduct the after-tax reserve once: `$9.0B × (1−22%) = $7.020B [D]`. The reserve is already present-valued. | Formula omission | O1 **−$2.87**, O2 **−$2.87**, O3 **−$2.87**, O4 **−$2.87**, O5 $0; weighted **−$2.84 [estimate]** | **Yes** |
| F2 | **Material** | **Assumption** | O1–O4 | Of equity investments, $824M has a readily determinable value but **$1.325B does not**, and the latter includes Sail ([10-Q lines 797–805](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)). Sail’s $0.8B initial payment and $2.6B option are strategic operating arrangements ([lines 1561–1564](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)). | The model counted the full carrying amount as a separable excess asset without a sourced exit value. | Retain $4.628B excess cash and $824M quoted investments; exclude $1.325B until fair value and separability are established. Corrected excess assets: **$5.452B [D]**. | **Rejected** | O1–O4 **−$0.54** each; O5 $0; weighted **−$0.54 [lower-bound effect]** | **Yes** |
| F3 | **Material** | **Assumption** | O4 | The partition assigns O4 when two MedTech failure blocks occur, before testing pharmaceutical cohorts. Innovative Medicine and MedTech are separately reported ([10-Q lines 1427–1468](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)). | O4 nevertheless copied O1’s pharmaceutical revenue and IM margins. That unsupported favorable dependency caused the MedTech “failure” outcome to exceed O2 in value. | Retain O4’s MedTech failure, cost, tax, and reinvestment schedules, but use O2’s modal pharmaceutical path and IM margins. | **Rejected** | O4 **−$18.93**; weighted **−$1.70 [estimate]** | **Yes** |
| F4 | **Material** | **Calculation error** | O1–O4 | The model solved terminal return using net income. Policy requires NOPAT. TTM gross interest is **$984M = $971M + $770M − $757M [D]** ([2025 10-K line 1471](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm); [Q3 10-Q lines 297–301](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)). | Net income is after interest and is not NOPAT. The claimed balance-sheet marginal return also did not come from a balancing operating balance sheet. | Use `NOPAT = NI + after-tax gross interest` for the economic R&D reclassification and remove the claim of separate balance-sheet verification. | Formula error | **$0.00**: the reclassification adds equally to economic earnings and economic investment and does not change owner cash. | **Disclosure corrected** |
| F5 | **Material** | **Assumption** | O1–O4 | In P10 the code discards the stated other-reinvestment rate and algebraically chooses reinvestment needed to reach a preselected owner-cash margin. | Terminal cash flow is partly a target rather than an output. O2 and O3 P10 other reinvestment become zero without supporting operating evidence. | No point correction is supportable without product/license cash schedules. Continue P9’s other-reinvestment ratio through P10 as a sensitivity. | **Unresolved** | O1 **−$0.81**, O2 **−$7.88**, O3 **−$4.06**, corrected O4 **−$0.62**; weighted **−$4.62 [estimate]** | **No; sensitivity only** |
| F6 | **Material** | **Assumption** | O1–O4 | The forecast “balance sheet” contains cash, debt, and recursively accumulated economic invested capital, but no forecast receivables, inventory, payables, PP&E, intangibles, legal liabilities, or equity identity. | No balance sheet can be shown to balance, and terminal return cannot be independently measured from forecast operating assets. | Retain `RONIC ≤ r` as a conservative judgment, but construct R&D-capital/amortization and operating-asset schedules before claiming a second measurement. | **Weakened/unresolved** | A unique effect cannot be computed without inventing useful lives and balances. Zero terminal growth would reduce weighted value by **$15.41**, overlapping F5. | **Disclosure only** |
| F7 | Minor | Calculation error | History | The discontinued-operations table reports Kenvue D&A of $739M/$641M/$383M and capex of $314M/$303M/$162M for 2021–23 ([2023 10-K table](https://www.sec.gov/Archives/edgar/data/200406/000020040624000013/R53.htm)). | Consolidated D&A and capex were paired with continuing-operation revenue. | Correct 2021–23 continuing D&A/revenue to **8.45% / 7.91% / 8.34%** and capex/revenue to **4.24% / 4.63% / 5.14%**. | Not applicable | $0; forecasts use separately stated TTM-based rates. | **History corrected** |
| F8 | Minor | Calculation error | P1 reference | The 2025 10-K says 2026 has 53 weeks and normal years have 52 ([lines 1872–1875](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm)). | The timing check used 24/98 for the opening part of 2027 Q4, but that is a normal 13-week/91-day quarter. | Replace 24/98 with 24/91. The P1 reference becomes **$105.370B**, not $104.868B. | Not applicable | $0; comparison reference only. | **Check corrected** |
| F9 | Minor | Assumption | O1–O4 | Q3 liquidity disclosures identify an approximately **$0.9B remaining opioid-settlement balance** ([10-Q line 2336](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)). | The same accrued-liability concern as F1 exists, but the filing provides no present value, tax effect, or payment schedule. | Use the full $0.9B only as a downside bound until timing and tax are established. | **Unresolved** | O1–O4 **$0 to −$0.37** each; weighted **$0 to −$0.36 [bound]** | **No; sensitivity only** |

## Corrections and independent checks

### Baseline re-derivation

The TTM bridge is correct. Inputs come from the 2025 10-K and Q3 2026 10-Q ([earnings statements, lines 288–318](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm); [Q3 cash flows, lines 483–520](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm); [2025 cash flows, lines 1614–1629](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm)).

| Line | FY2025 | 9M26 | 9M25 | TTM calculation | TTM |
|---|---:|---:|---:|---|---:|
| Revenue | 94,193 | 74,771 | 69,629 | `94,193 + 74,771 − 69,629` | **99,335** |
| Net income | 26,804 | 10,979 | 21,688 | `26,804 + 10,979 − 21,688` | **16,095** |
| D&A | 7,503 | 6,080 | 5,492 | `7,503 + 6,080 − 5,492` | **8,091** |
| Capex | 4,832 | 3,732 | 2,995 | `4,832 + 3,732 − 2,995` | **5,569** |
| Trade-WC investment | 854 | 1,462 | 2,465 | `854 + 1,462 − 2,465` | **−149** |
| Acquired IP plus capitalized licenses/milestones | 547 | 1,194 | 484 | `547 + 1,194 − 484` | **1,257** |

Owner cash:

`16,095 + 8,091 − 5,569 − (−149) − 1,257 = $17,509M [D]`.

SBC remains expensed in net income. Debt is counted once: owner cash begins after interest, so debt is not subtracted again. Filed debt reconciles to **$44.651B = $8.852B current + $35.799B long term** ([10-Q lines 207–215](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)).

### Rate, shares, and probability

- Treasury 10-year nominal par yield on 2026-10-27: **4.99% [S]** ([Treasury daily yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&field_tdr_date_value_month=202610&type=daily_treasury_yield_curve)).
- Damodaran implied U.S. ERP on 2026-10-01, trailing 12-month adjusted payout: **4.20% [S]** ([Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on October 1, 2026”).
- `r = 0.0499 + 0.0420 = 0.0919 = 9.19% [D]`.
- Diluted shares remain **2,448.6M** ([Q3 10-Q lines 1068–1080](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)).
- `0.25 + 0.45 + 0.20 + 0.09 + 0.01 = 1.00 [D]`.

### Original DCF arithmetic

The original schedules reproduce from their stated drivers. Full-precision workings are in [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/JNJ-20261028T021547Z-0357/refute_calc.ps1).

| Outcome | PV explicit cash | PV terminal | Added excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 167,735.81 | 172,765.37 | 6,777 | 347,278.18 | **$141.83** |
| O2 | 122,305.57 | 132,519.28 | 6,777 | 261,601.84 | **$106.84** |
| O3 | 99,728.76 | 89,603.51 | 6,777 | 196,109.27 | **$80.09** |
| O4 | 138,719.56 | 123,976.32 | 6,777 | 269,472.88 | **$110.05** |
| O5 | −8,402.92 | 0 | 0 | −8,402.92 unfloored | **$0; −$3.43 unfloored** |

The exact reproduced weighted value is **$109.4563**. Discounting, terminal formulas, and O5’s limited-liability floor contain no arithmetic error.

### Corrected O4 path

O4 now uses O2’s pharmaceutical cohorts and Innovative Medicine margins while retaining O4’s MedTech failure, costs, taxes, capex, D&A, and reinvestment assumptions.

| Item | P1 | P10 |
|---|---:|---:|
| Revenue | 102,453 | 106,494 |
| Net income | 19,561 | 16,993 |
| D&A | 8,299 | 6,816 |
| Capex | 4,918 | 5,005 |
| Working-capital investment | 468 | 255 |
| Other reinvestment | 3,586 | 1,906 |
| Owner cash | **18,889** | **16,507** |

Corrected O4 PV explicit cash is **$111.349B** and PV terminal is **$104.985B**. Adding $5.452B verified excess assets and subtracting the $7.020B talc reserve gives **$214.766B**, or **$87.71 per share [D]**.

Its pharmaceutical tests now match O2: `N≥E` at P3, `E>N` at P4 and P5, and `N≥E` at P8 and P10. O4 still assigns first because its Surgery and Cardiovascular blocks pass and retained MedTech remains below its valuation-date level at P6.

### Period-one and partition checks

Q3 sales were $25.399B, giving a **$101.596B** annualized run rate ([Q3 release](https://www.investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-reports-Q3-2026-results-raises-2026-guidance/default.aspx)). FY2026 guidance remains $101.0–$101.4B.

The corrected non-company P1 timing reference is:

`(68/98 × (101.200−74.771)) + (0.75×106.665) + (24/91 × (106.665/4)) = $105.370B [D]`.

| Outcome | P1 revenue | Versus reference | Versus run rate | Result |
|---|---:|---:|---:|---|
| O1 | 110.330 | +4.71% | +8.60% | Retains the stated faster-renewal justification; within 10% of run rate. |
| O2 | 104.581 | −0.75% | +2.94% | Pass |
| O3 | 102.026 | −3.17% | +0.42% | Pass |
| O4 corrected | 102.453 | −2.77% | +0.84% | Pass |
| O5 | 106.300 | +0.88% | +4.63% | Pass; value remains floored at zero. |

The ordered partition remains mutually exclusive and jointly exhaustive:

- O1 satisfies `N≥E` throughout P3–P10 without a higher-priority trigger.
- O2 satisfies neither O1’s continuous test nor O3’s persistence test and is the residual.
- O3 satisfies `E>N` at P3, P4, P5, P8, and P10.
- O4 satisfies two MedTech failure blocks plus failed P6 recovery; priority resolves every pharmaceutical combination.
- O5’s capital trigger has first priority.

No probability rationale is contradicted by the corrected O4 representative path.

### Moat challenge

No moat reclassification is warranted.

- DARZALEX’s licensed patent families expire in the U.S. in 2029 and selected European protection extends to 2031/2032; TREMFYA’s U.S. composition family is projected to expire in 2031 ([2025 10-K lines 251–255](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm)). These remain **Protected IP / time-boxed**.
- STELARA’s observed biosimilar erosion is not evidence of terminal durability.
- OTTAVA authorization is a regulatory position, but commercial placement, service density, and switching costs were not established at the valuation date. It remains **outcome-dependent**.
- CARTO/EP workflow and other device ecosystems have installed complements, but PFA competition, platform conversion, safety actions, interoperability, and reimbursement are active erosion channels. **Outcome-dependent** remains appropriate.
- Product efficacy, pipeline breadth, market size, growth, and management innovation claims remain product merit, market opportunity, or contingent capability—not moats.

The model therefore correctly avoids terminal returns above `r`. Findings F4 and F6 correct only the claim that terminal return had been independently verified through NOPAT and a balancing operating balance sheet.

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Innovation Compounding | $141.83 | **$138.42** |
| O2 Managed Renewal | 106.84 | **103.43** |
| O3 Exclusivity Squeeze | 80.09 | **76.68** |
| O4 Platform Dislocation | 110.05 | **87.71** |
| O5 Capital Failure | 0.00 | **0.00** |
| **Probability-weighted** | **$109.46** | **$104.38** |

## Sensitivity

The joint sensitivity applies only unapplied findings: P9 other-reinvestment ratios continue through P10; terminal growth is zero because the R&D-capital/balance-sheet proof is unresolved; and the $0.9B opioid balance is deducted at face value. P10 reinvestment and zero growth overlap through terminal cash and are not additive to their standalone effects.

| Joint sensitivity | O1 | O2 | O3 | O4 | O5 | Weighted |
|---|---:|---:|---:|---:|---:|---:|
| P9 other reinvestment + `g=0` + opioid face-value bound | **$117.02** | **$81.64** | **$62.75** | **$74.47** | **$0.00** | **$85.25** |

This is **$19.13 per share below** the corrected point value. It is a stress rather than the revised value because no primary source establishes zero terminal growth or the opioid liability’s present value.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Pay after-tax talc reserve once | O1 | 25% → 25% | $141.83 → $138.96 |
| Pay after-tax talc reserve once | O2 | 45% → 45% | $106.84 → $103.97 |
| Pay after-tax talc reserve once | O3 | 20% → 20% | $80.09 → $77.22 |
| Pay after-tax talc reserve once | O4 | 9% → 9% | $110.05 → $107.18 |
| Exclude unquoted/unseparated investments | O1 | 25% → 25% | $138.96 → $138.42 |
| Exclude unquoted/unseparated investments | O2 | 45% → 45% | $103.97 → $103.43 |
| Exclude unquoted/unseparated investments | O3 | 20% → 20% | $77.22 → $76.68 |
| Exclude unquoted/unseparated investments | O4 | 9% → 9% | $107.18 → $106.64 |
| Remove unsupported O1 pharmaceutical dependency | O4 | 9% → 9% | $106.64 → $87.71 |
| Recalculate terminal reclassification using NOPAT | O1–O4 | Unchanged | Unchanged; disclosure only |
| No applied finding affects floored recovery | O5 | 1% → 1% | $0.00 → $0.00 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Innovation Compounding | 25% | **$138.42** |
| O2 | Managed Renewal | 45% | **$103.43** |
| O3 | Exclusivity Squeeze | 20% | **$76.68** |
| O4 | Platform Dislocation | 9% | **$87.71** |
| O5 | Capital Failure | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$104.38** |

Saved in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/JNJ-20261028T021547Z-0357/refute.md).