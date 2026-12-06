The corrected scenario value is **$6.86 per share**, versus **$6.78** modeled. The small net change hides two large offsetting errors: omitted SBC and understated cash taxes reduced value by $1.33 per share weighted, while correcting the revenue-linked interest forecast added $1.26.

Amounts are USD millions except per-share values. **S** means sourced fact, **D** derived amount, and **J** judgment.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect by outcome and weighted | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | O1–O4 | QXO defines adjusted EBITDA as excluding SBC; the model forecast SBC ratios but never subtracted them. See S4, pp. 2 and 12. | Net income and owner cash were overstated despite the policy prohibiting an SBC add-back. | Subtract forecast SBC from adjusted EBITDA before D&A, interest and tax; retain constant diluted shares. | Rejected | O1 **−$0.72**; O2 **−$0.64**; O3 **−$0.77**; O4 $0 floor, **−$0.37 unfloored**; weighted **−$0.65**, exact within the stated schedules. | Yes |
| F2 | Material | Assumption | O1–O3 | The acquisitions created $2.785 billion of deferred tax liabilities from book/tax basis differences; QXO says Beacon acquisition intangibles and fixed assets are not deductible when amortized or depreciated. See S1, Note 14; S3, pp. 16, 23 and 26. | The model labeled taxes “cash tax” but deducted all book amortization, creating a cash-tax shield the filings do not support. | Central estimate: 95% of acquisition amortization is nondeductible, derived from $2,784.7 / 26% / $11,330.6 = 94.526%. | Rejected; exact final tax bases remain unavailable | O1 **−$0.88**; O2 **−$0.87**; O3 **−$0.34**; O4 $0; weighted **−$0.69**, estimate. | Yes |
| F3 | Material | Calculation error | O1–O3 | The terminal formula used net income after interest as the reinvestment base and then manufactured a balance-sheet RONIC by growing that net income. | Return on new capital must be measured on operating NOPAT, not common net income. | Use adjusted NOPAT after SBC and depreciation but before nondeductible acquisition amortization; terminal net reinvestment = NOPAT × `g/r`. | Rejected | O1 **+$0.04**; O2 **+$0.14**; O3 **+$0.24**; weighted **+$0.13**, exact within the corrected assumptions. | Yes |
| F4 | Minor | Assumption | O1–O3 | Beacon customer/trade-name lives are 10/3 years; Kodiak and TopBuild use 10/5 years. See S1, Note 4; S3, pp. 16 and 23. | The declining $1,150-to-$250 amortization ladder did not correspond to the filed acquisition cohorts and perpetuated amortization into the terminal calculation. | Rebuild the cohorts from the filed values, close dates and lives; terminal acquisition amortization is zero. | Weakened | O1 **+$0.003**; O2 **+$0.003**; O3 **−$0.001**; weighted **+$0.002**, estimate. | Yes |
| F5 | Material | Assumption | All | At June 30 debt comprised fixed notes at 6.50%, 6.75% and 6.875%, an $850 million variable term loan and the subsequent $3 billion term loan. Full-perimeter pro forma interest was $496.3 million. See S2, Note 9; S3, pp. 6 and 28. | Debt was held fixed at $9.294 billion, but interest was forecast as 2.8715% of revenue, rising to roughly $850 million. That contradicts zero net borrowing. | Hold annual interest at the filed $496.3 million pro forma amount. In terminal value, discount growing pre-interest owner cash and the fixed after-tax interest annuity separately. | Rejected; refinancing rate remains uncertain | O1 **+$1.94**; O2 **+$1.36**; O3 **+$0.72**; O4 $0 floor, **−$0.04 unfloored**; weighted **+$1.26**, estimate. | Yes |
| F6 | Minor | Calculation error | All | The latest cover reports 1,037.490709 million common shares. See S2, cover and Note 7. | The model’s stated components add to 1,701.970085 million, not 1,707.971417 million. | Use 1,701.970085 million. | Rejected | O1 **+$0.05**; O2 **+$0.02**; O3 **+$0.01**; weighted **+$0.02**, exact. | Yes |
| F7 | Material | Assumption | Outcome partition | TopBuild closed on July 1, 2026. See S2, Note 1. | O1’s “post-July-1 acquisition” test counted TopBuild, a transaction completed on the test’s start date and already present in every outcome. The condition therefore neither described a future acquisition nor distinguished O1. | Delete the acquisition-share test. Keep O1 defined by technology proof and sustained owner-cash performance. | Rejected | $0 each and weighted; the erroneous condition was non-discriminating. | Yes |
| F8 | Minor | Calculation error | O3–O4 balance sheets | Internal schedule roll-forward. | Owner funding accrued forever even after positive owner cash; the schedule also omitted the balancing common-operating-equity source. | `Funding_t=max(0, Funding_(t−1)×(1+r)−OCF_t)`; common operating equity = invested capital − debt. | Rejected | $0 valuation effect; negative and positive owner flows were already in the DCF. | Yes |
| F9 | Minor | Assumption | All | No consolidated P1 guidance exists; the company reports material seasonality. | P1 was allocated mechanically rather than assembled quarter by quarter. | Retain annual P1 totals but label the quarterly allocation unavailable. | Unresolved | No DCF effect under the stated period-end cash timing; quarterly figures cannot be established from company guidance. | No |
| F10 | Minor | Assumption | O1–O3 | QXO disclosed $102.5 million of federal NOLs, indefinite-lived, with some acquired amounts limited. See S1, Note 14. | The model did not roll tax attributes. | Do not apply without jurisdictional and limitation schedules; include the maximum benefit in sensitivity. | Unresolved | Maximum immediate federal benefit is about **+$0.01/share**; later realization is worth less. | No |

## Independent baseline recheck

The filed TTM baseline was correct.

| Line | FY2025 | 2026 YTD | 2025 YTD | TTM calculation | TTM |
|---|---:|---:|---:|---|---:|
| Revenue | 6,842.2 S | 4,976.0 S | 1,920.0 S | 6,842.2 + 4,976.0 − 1,920.0 | **9,898.2 D** |
| Net income attributable to common | (388.3) S | (366.0) S | (98.0) S | −388.3 − 366 − (−98) | **(656.3) D** |
| D&A | 423.1 S | 362.0 S | 107.0 S | 423.1 + 362 − 107 | **678.1 D** |
| Capex | 78.2 S | 54.0 S | 20.0 S | 78.2 + 54 − 20 | **112.2 D** |
| Working-capital investment | 45.7 D | 242.0 D | 158.0 D | 45.7 + 242 − 158 | **129.7 D** |

TTM owner cash was also reproduced:

`−656.3 + 678.1 − 112.2 − 129.7 = −220.1`

No TTM correction was applied.

## Corrected calculation conventions

The explicit-period owner-cash bridge is:

`net income after cash tax + D&A − capex − working-capital investment − other gross reinvestment`

Cash taxable income is estimated as:

`EBIT + 95% × acquisition amortization − interest`

SBC is deducted in EBIT and is not added back.

Terminal calculations use:

- Adjusted NOPAT = `(EBIT + acquisition amortization) × (1 − 26%)`
- Net reinvestment = `NOPAT × 2.5% / 9.18%`
- Reinvestment rate = **27.2331%**
- RONIC = `2.5% / 27.2331% = 9.18%`
- Fixed-debt terminal value = `pre-interest OCF₁₁/(r−g) − after-tax interest/r`

This makes both the formula RONIC and the balance-sheet incremental RONIC equal **9.18%**, consistent with the absence of a structural moat.

## Corrected schedules and valuation

Revenue and operating-margin drivers remain those selected in the Model stage. The corrections affect SBC, tax, amortization timing, interest, terminal reinvestment and shares.

| ID | Revenue P1 → P10 | Owner cash P1–P10 | Owner-cash margins P1–P10 |
|---|---|---|---|
| O1 | 19,576 → 29,900 | 825, 1,012, 1,382, 1,991, 2,230, 2,274, 2,317, 2,344, 2,371, 2,313 | 4.22%, 4.87%, 6.24%, 8.51%, 9.07%, 8.83%, 8.64%, 8.42%, 8.22%, 7.74% |
| O2 | 19,141 → 24,964 | 795, 813, 885, 976, 1,005, 1,108, 1,142, 1,167, 1,179, 1,176 | 4.16%, 4.12%, 4.30%, 4.59%, 4.58%, 4.91%, 4.93%, 4.91%, 4.84%, 4.71% |
| O3 | 17,880 → 20,375 | (35), (273), (497), (142), 18, 245, 424, 548, 549, 617 | −0.19%, −1.58%, −2.91%, −0.82%, 0.10%, 1.33%, 2.24%, 2.83%, 2.76%, 3.03% |
| O4 | 17,478 in P1; restructuring at P5 | (587), (817), (1,076), (1,355), then zero common recovery | −3.36%, −4.94%, −6.74%, −8.61% before event |

| ID | Explicit PV | Terminal/recovery PV | Equity value | Shares | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 11,298.8 | 10,912.0 | 22,210.8 | 1,701.970085 | **$13.05** |
| O2 | 6,298.8 | 5,665.3 | 11,964.1 | 1,701.970085 | **$7.03** |
| O3 | 419.2 | 2,779.6 | 3,198.7 | 1,701.970085 | **$1.88** |
| O4 | (3,003.0) | 0 | floored at 0 | 1,701.970085 | **$0.00**; unfloored **−$1.76** |

### Corrected terminal schedules

| ID | Revenue | EBITDA margin | SBC | Depreciation | Acquisition amortization | Cash tax | Adjusted NOPAT | Net reinvestment | Owner cash | TV at P10 | PV of TV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 30,647.0 | 14.0% | 153.2 | 383.1 | 0 | 847.1 | 2,778.2 | 756.6 | 1,654.3 | 26,262.4 | 10,912.0 |
| O2 | 25,588.0 | 10.3% | 127.9 | 319.9 | 0 | 439.8 | 1,619.0 | 440.9 | 810.8 | 13,635.0 | 5,665.3 |
| O3 | 20,884.8 | 8.2% | 125.3 | 261.1 | 0 | 215.8 | 981.4 | 267.3 | 346.9 | 6,689.7 | 2,779.6 |

## Period-1 tests

The latest annualized full-perimeter run rate was approximately $18,767 revenue, 10.883% adjusted EBITDA margin, $164 capex and $1,465 D&A. QXO gave no consolidated P1 guidance.

| ID | Revenue | Difference from run rate | EBITDA margin | Difference | Capex | Difference | D&A | Difference | Cash tax |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 19,576 | +4.3% | 10.8% | −0.8% | 293.6 | +79.0% | 1,461.4 | −0.2% | 300.5 |
| O2 | 19,141 | +2.0% | 10.5% | −3.5% | 248.8 | +51.7% | 1,456.0 | −0.6% | 275.7 |
| O3 | 17,880 | −4.7% | 6.0% | −44.9% | 143.0 | −12.8% | 1,440.2 | −1.7% | 29.5 |
| O4 | 17,478 | −6.9% | 4.0% | −63.2% | 122.3 | −25.4% | 1,435.2 | −2.0% | 0 |

O3 and O4’s large margin deviations are the operating mechanisms defining those outcomes. O1/O2 capex differences correspond to 1.5% and 1.3% of revenue, within or modestly above the filed Beacon/TopBuild historical range and consistent with integration spending.

TopBuild closed one day after the latest balance-sheet date. Its operations, consideration and financing enter the pro forma opening balance sheet and full-perimeter run rate once; no acquisition cash flow is also counted as owner cash.

## Corrected partition rule

At each twelve-month end from October 29, 2027 through October 29, 2036:

1. Assign O4 if a default, restructuring, bankruptcy, coercive exchange or equivalent capital event has occurred.
2. Otherwise assign O3 if a disclosed integration rollback or reorganization occurs, owner-cash margin is below 3% for two consecutive periods after it, and the margin fails to reach 5% in at least two of P8–P10.
3. Otherwise assign O1 if the common operating stack is substantially deployed by P3, at least three observable commercial/operating proof points exist by P4, owner-cash margin is at least 7% in P4 and P5, at least 7% in four of P6–P10, never below 5% after P5, and debt claims relative to owner cash are no worse by P10.
4. Assign every remaining future to O2.

Cross-cutting macro, cyber, regulatory and international shocks go to the first outcome whose ordered test they cause to pass; otherwise they remain in O2.

The corrected representative paths pass as follows:

- O1: P4/P5 margins 8.51%/9.07%; all five P6–P10 margins exceed 7%; debt/owner cash improves from 11.3× in P1 to 4.0× in P10.
- O2: fails O1’s cash-margin tests and has no O3/O4 event.
- O3: integration event in P2; P2/P3 margins −1.58%/−2.91%; P8–P10 remain 2.83%/2.76%/3.03%.
- O4: restructuring event at P5 overrides every other test.

The ordered overrides make every pair exclusive, and O2 is exhaustive. Probabilities remain 25%/45%/23%/7% because the deleted acquisition condition was non-discriminating and did not inform the original probability rationale.

## Competitive-advantage challenge

No moat reclassification is warranted. QXO itself describes the industry as fragmented and competitive with relatively low local-entry barriers. Scale, branches, purchasing volume and technology may produce benefits, but the filings do not demonstrate a barrier rivals cannot match. Technology remains an outcome-dependent capability claim, while scale and installed locations remain results until a protected mechanism is demonstrated.

The principal erosion channels remain local entry, pricing competition, supplier power, technology imitation and integration failure. Consequently:

- No structural moat supports terminal RONIC above `r`.
- Explicit-period O1 efficiencies remain outcome-dependent.
- All terminal RONIC calculations are corrected to **9.18%**.

## Balance-sheet and other checks

- Every corrected operating balance sheet balances exactly: operating assets = fixed debt claims + common operating equity.
- O3 owner funding peaks at approximately $1.14 billion in P5 and is repaid by P9.
- O4 owner funding reaches approximately $4.27 billion by P4; its negative flows are already included in the DCF and are not deducted twice.
- The probability sum is exactly `0.25 + 0.45 + 0.23 + 0.07 = 1.00`.
- The hurdle remains `4.98% + 4.20% = 9.18%`. The Treasury observation is October 29, 2026; Damodaran’s ERP observation is October 1, 2026.
- Independent reproduction of the original formulas returned the original four values exactly before applying corrections.

### Fade and rate tests

| ID | Corrected value | Ratios held at pre-fade year | Difference |
|---|---:|---:|---:|
| O1 | $13.05 | $15.26, P5 ratios held | +$2.21 |
| O2 | $7.03 | $7.44, P5 ratios held | +$0.41 |
| O3 | $1.88 | $1.78, P8 ratios held | −$0.10 |

| Discount rate | O1 | O2 | O3 | O4 | Weighted |
|---:|---:|---:|---:|---:|---:|
| 8.18% | $15.32 | $8.23 | $2.45 | $0 | $8.10 |
| 9.18% | $13.05 | $7.03 | $1.88 | $0 | $6.86 |
| 10.18% | $11.37 | $6.15 | $1.48 | $0 | $5.95 |

## Primary-source ledger

All sources were retrieved October 29, 2026 at 18:52 CDT.

- **S1:** SEC, [QXO, Inc. 2025 Form 10-K, accession 0001628280-26-012601](https://www.sec.gov/Archives/edgar/data/1236275/000162828026012601/qxo-20251231.htm), pp. 14, 24, 40, 48, 53, 59 and 68–69; competition, financial statements, EPS, acquisition intangible lives and tax footnote.
- **S2:** SEC, [QXO, Inc. Form 10-Q for June 30, 2026, accession 0001628280-26-056919](https://www.sec.gov/Archives/edgar/data/1236275/000162828026056919/qxo-20260630.htm), cover and pp. 5, 9–10, 28–34; shares, interim statements, acquisitions, potential dilution and debt.
- **S3:** SEC, [QXO unaudited pro forma combined financial information, Exhibit 99.5](https://www.sec.gov/Archives/edgar/data/1236275/000110465926062863/tm2612209d8_ex99-5.htm), pp. 6, 16, 20, 23 and 26–28; combined operations, PPA tax differences, intangible lives and financing.
- **S4:** SEC, [QXO second-quarter 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1236275/000162828026056734/qxoq2-26earningsrelease.htm), pp. 2, 8 and 12; adjusted EBITDA definition, SBC, D&A, capex and cash taxes.
- **S5:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), October 29, 2026 row, 10-year column.
- **S6:** Aswath Damodaran, NYU Stern, [Damodaran Online—Equity Risk Premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), October 1, 2026 trailing-12-month adjusted-payout ERP.

Reproducible decimal calculations and exact schedules are in [refute_model.ps1](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/QXO-20261029T231355Z-f3fd/refute_model.ps1), [refute_schedule.csv](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/QXO-20261029T231355Z-f3fd/refute_schedule.csv), and [refute_effects.csv](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/QXO-20261029T231355Z-f3fd/refute_effects.csv).

## Workings

| Outcome | Modeled value | Independently reproduced original | Corrected recomputed value |
|---|---:|---:|---:|
| O1 | $12.62 | $12.62 | **$13.05** |
| O2 | $7.01 | $7.01 | **$7.03** |
| O3 | $2.02 | $2.02 | **$1.88** |
| O4 | $0.00 | $0.00 | **$0.00** |
| Probability-weighted | $6.78 | $6.78 | **$6.86** |

## Sensitivity

This joint sensitivity includes only estimation effects not applied to the central value: amortization nondeductibility of 80%–100%, QXO’s filed ±$59.6 million interest sensitivity, and—in the upside only—the maximum discounted benefit of the disclosed federal NOL. Tax effects overlap, so they are calculated jointly and must not be added separately.

| Joint case | O1 | O2 | O3 | O4 | Weighted |
|---|---:|---:|---:|---:|---:|
| Upside uncertainty | $13.50 | $7.48 | $2.29 | $0 | **$7.27** |
| Central applied | $13.05 | $7.03 | $1.88 | $0 | **$6.86** |
| Downside uncertainty | $12.72 | $6.69 | $1.54 | $0 | **$6.55** |

Outcome table: ID | Name | Probability | Per-share value
---|---|---:|---:
O1 | Platform Compounding | 25% | **$13.05**
O2 | Conventional Operation | 45% | **$7.03**
O3 | Integration Retrenchment | 23% | **$1.88**
O4 | Capital Restructuring | 7% | **$0.00**
Weighted | Scenario value | 100% | **$6.86**

Change log: Finding | ID | Probability before -> after | Value before -> after
---|---|---|---
SBC omitted from net income | O1 / O2 / O3 / O4 | 25% / 45% / 23% / 7% → unchanged | $12.62 / $7.01 / $2.02 / $0.00 → $11.90 / $6.37 / $1.26 / $0.00
Unsupported cash-tax shield | O1 / O2 / O3 / O4 | unchanged | $11.90 / $6.37 / $1.26 / $0.00 → $11.02 / $5.50 / $0.92 / $0.00
Terminal reinvestment based on NI, not NOPAT | O1 / O2 / O3 / O4 | unchanged | $11.02 / $5.50 / $0.92 / $0.00 → $11.06 / $5.65 / $1.16 / $0.00
Acquisition-amortization cohorts and expiry | O1 / O2 / O3 / O4 | unchanged | $11.06 / $5.65 / $1.16 / $0.00 → $11.06 / $5.65 / $1.16 / $0.00
Interest incorrectly indexed to revenue | O1 / O2 / O3 / O4 | unchanged | $11.06 / $5.65 / $1.16 / $0.00 → $13.00 / $7.00 / $1.87 / $0.00
Diluted-share addition error | O1 / O2 / O3 / O4 | unchanged | $13.00 / $7.00 / $1.87 / $0.00 → **$13.05 / $7.03 / $1.88 / $0.00**
Invalid acquisition partition test removed | O1 / O2 / O3 / O4 | unchanged | **No value change**
Owner-funding and balance-sheet roll corrected | O1 / O2 / O3 / O4 | unchanged | **No value change**