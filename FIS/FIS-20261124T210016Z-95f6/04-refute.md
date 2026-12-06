# FIS refutation

The analysis requires three corrections. Gross deferred-contract spending was omitted from owner cash flow, the tax forecast did not reflect the disclosed acquisition-related cash-tax benefit on a comparable tax base, and the $378 million Worldpay CVR guarantee was incorrectly deducted from going-concern equity despite indemnification and a remote-loss assessment.

The corrected probability-weighted value is **$63.64 per share**, down **$2.30** from $65.94. Outcomes, probabilities, operating paths, moat assignments, discount rate and terminal margins remain unchanged.

All amounts are USD millions except per-share figures. “Sourced” means directly reported, “derived” means calculated from sourced figures, and “judgment” identifies a forecast choice. Sources were retrieved November 24, 2026.

## Primary evidence

- **FIS-Q3:** Fidelity National Information Services, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), filed November 4, 2026. Exact locations: financial statements pp. 2–7; acquisition Note 3 pp. 11–13; revenue Note 4 pp. 14–16; financial-statement details and equity investments pp. 16–19; deferred-contract costs Note 6 p. 19; debt and contingencies Notes 7–9 pp. 20–26; MD&A pp. 32–43.
- **FIS-2025:** Fidelity National Information Services, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), filed February 24, 2026. Exact locations: statements pp. 51–55; deferred-contract accounting policy pp. 60–61; Note 11 p. 77; taxes pp. 84–86; stock compensation and segment reconciliation pp. 91–95.
- **FIS-presentation:** FIS, [Third Quarter 2026 Financial Results](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), November 4, 2026. Exact locations: slides 6–9, 16–18 and 21.
- **FIS-release:** FIS, [“FIS Reports Third Quarter 2026 Results”](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), November 4, 2026. Exact locations: Balance Sheet and Cash Flows, Outlook, Exhibit G and tax footnote 5.
- **FIS-acquisition:** FIS, [“FIS Announces Sale of Worldpay Stake and Strategic Acquisition of Global Payments’ Issuer Solutions Business,” SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1136893/000119312525083595/d934755dex991.htm), April 17, 2025. Exact locations: Strategic Rationale and Issuer Solutions Transaction Details.
- **Rates:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 24, 2026 row; Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 update.
- **Peers:** Jack Henry, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm), statements pp. 41–44 and tax Note 8 pp. 56–58; Jack Henry, [Q1 FY2027 results](https://www.sec.gov/Archives/edgar/data/779152/000077915226000095/jkhy-20260930xex99pressrel.htm), p. 1; Fiserv, [Q3 2026 results](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm), pp. 1–3.
- **Subsequent-event check:** FIS, [Press Releases](https://www.investor.fisglobal.com/press-releases/), through November 17, 2026, and [CFO transition release](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-announces-chief-financial-officer-transition-names-alexandra), November 4, 2026.

The audit calculations are reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261124T210016Z-95f6/workings/04-refute-recompute.ps1). It uses `[decimal]` arithmetic and repeated division for discount factors. The independent check `1 / 1.1 / 1.1 = 0.826446280992` passed.

## Findings

### R1 — deferred-contract reinvestment omitted

FIS reports deferred-contract spending as a cash-flow outflow and separately amortizes the resulting asset. Derived TTM amounts are:

- Gross capitalized spending: `469 + 292 − 304 = 457`.
- Contract-cost amortization: `398 + 295 − 284 = 409`.
- Amortization/revenue: `409 / 12,938 = 3.161230%`.

The reported D&A line includes contract amortization. For nine months 2026, identifiable-intangible amortization of $563 million, software amortization of $923 million, depreciation of $188 million and contract-cost amortization of $295 million sum exactly to reported D&A of $1,969 million. [FIS-Q3, cash-flow statement and Notes 5–6](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm)

The model added back all D&A but deducted only the change in the net deferred-contract asset. That omitted the amortization component of gross spending. It also removed contract amortization from the PP&E/software/intangible pool even though that amortization belongs against the separate deferred-contract asset.

The corrected formulas are:

`gross contract spending = change in net deferred-contract asset + contract amortization`

`other reinvestment = gross contract spending + transformation/integration cash spending`

`fixed-asset closing balance = opening balance + capex − (total D&A − contract amortization)`

Contract amortization is held at the derived 3.161230% of revenue. This is a judgment where FIS does not disclose outcome-specific future spending or useful lives. The correction reduces weighted value by **$3.95 per share**.

### R2 — tax benefit was omitted, but required a comparable tax base

The model used a 23% rate through P3. FIS instead projected a **12%–12.5% FY2027 adjusted effective rate**, reported an 11.2% FY2026 adjusted rate and said that the latter primarily reflected cash-tax benefits from Total Issuing. [FIS presentation, slides 18 and 21](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418) [FIS release, tax footnote 5](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results)

The acquisition announcement attributed **$1.5 billion of anticipated NPV** to tax assets, while the Q3 filing says approximately **$5.6 billion of acquired goodwill** is expected to be deductible for U.S. federal tax. [FIS acquisition release, Issuer Solutions Transaction Details](https://www.sec.gov/Archives/edgar/data/1136893/000119312525083595/d934755dex991.htm) [FIS-Q3, Note 3](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm)

The published rate is calculated on adjusted earnings that exclude purchase-accounting amortization, while the DCF’s pretax income includes that amortization. Applying 12.25% directly to DCF pretax income would therefore overstate the benefit.

The correction:

- Starts with the 12.25% midpoint in P1 and fades it to 24% in P10.
- Uses management’s 11.5% FY2027 non-purchase D&A indication and fades that ratio to each outcome’s P10 total-D&A ratio.
- Treats the excess of total D&A over that base as purchase-accounting amortization.
- Calculates cash tax on `DCF pretax income + purchase-accounting amortization`.

This produces P1 effective cash-tax rates on DCF pretax income of 17.37% in O1, 17.88% in O2/O4 and 19.77% in O3. O3’s effective rate is higher because purchase amortization is large relative to its reduced book pretax income.

The precise tax-asset realization schedule is not disclosed, so the fade is a judgment. The correction adds **$0.96 per weighted share**; O3 individually falls by $0.22 because converting the adjusted rate into tax dollars exposes the inadequacy of applying 23% only to its much smaller post-amortization pretax income.

### R3 — the Worldpay CVR was not an FIS going-concern liability

The model deducted $378 million for the Worldpay CVR from excess assets. The filing instead says:

- The CVR is owed by a Worldpay subsidiary.
- FIS provides a guarantee.
- Worldpay must reimburse and indemnify FIS if the guarantee is called.
- FIS assessed loss as remote and recorded no accrual.

[FIS-Q3, Note 2, pp. 10–11](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm)

Deducting the entire amount contradicts the model’s own treatment of remote, indemnified Worldpay guarantees. It is removed from going-concern excess assets but retained as a stress claim in O5. Net excess assets therefore change from **$(110.833) million to $267.167 million**:

`$740 cash + $85 post-balance-sheet sale cash − $628.833 minimum operating cash + $196 investments − $125 recognized contingent consideration = $267.167`

The correction adds **$0.73 to every going-concern value**, or **$0.69 per weighted share**.

### Checks that did not overturn the analysis

**Baseline and mechanics.** The independent baseline reproduces revenue, operating income, D&A, capex, working capital, SBC and the reported cash-flow bridges. The independent DCF reproduced every original model value before corrections. `r=9.32%`, probabilities sum to 1.00, discounting occurs at period end, all operating balance sheets balance with a maximum difference of zero, and all terminal investments equal `(g/R) × P11 NOPAT`.

The 4.91% Treasury input is the November 24 ten-year par yield, and Damodaran’s November 1 adjusted-payout TTM premium is 4.41%. [U.S. Treasury, November 24 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) [Damodaran, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

**Period 1.** FIS guides FY2026 revenue to $13,445–$13,505 million and preliminary FY2027 pro-forma growth to `(0.5)%–1.0%`, with Banking flat to 1.5% and Capital Markets `(1.5)%–0.5%`. O1, O2 and O4 fit that range; O3 is intentionally below it because its cause is customer-captivity failure. [FIS presentation, slides 16–18](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418)

The apparent conflict between the model’s 18.5% P1 D&A ratio and management’s approximately 11.5% indication is a basis difference. FIS’s Q3 reconciliation reports $355 million of D&A excluding purchase accounting and another $320 million of purchase-accounting amortization. The DCF includes both. [FIS release, Exhibit G](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results)

**Outcome structure and probabilities.** O5 is creditor-led restructuring; O4 is a Board-led perimeter change; O1 requires a new integrated-platform barrier; O3 requires failure of existing captivity; and O2 is the residual in which present captivity survives without a new moat. These are distinct causes rather than numeric bull/base/bear tails. The rationales contain evidence for and against each outcome, so the probabilities remain judgments but are not unsupported.

The November 4 CFO transition adds execution risk within O2/O3 but does not disclose a disagreement or create a separate operating cause. The valuation date is the current date, so there is no elapsed post-valuation period. FIS’s official release list through November 17 contains no later financial filing, material transaction or outcome-resolving disclosure.

**Moats, margins and `R`.** FIS reports a high-90s legacy recurring-ACV renewal rate, 72% of Total Issuing revenue under contract through 2029 or later, and $24.5 billion of remaining performance obligations. These facts support present customer captivity but do not alone create a moat; the relevant barriers remain risky system-of-record conversions and embedded regulated workflows. [FIS presentation, slide 7](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418) [FIS-Q3, Note 4](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm)

O1’s 18% and O2/O4’s 15% returns on new capital remain below Jack Henry’s derived 23.80% FY2026 ROIC. O3 correctly uses `R=r`. The qualifying moats cover both major segments in O1/O2 and retained Banking in O4, so they are large enough to carry terminal `R`. O1’s new cross-sell barrier remains outcome-dependent rather than credited today.

P10 margins of 33.5%, 30.4% and 29.2% for O1/O2/O4 remain between Jack Henry’s 24.7%–24.9% FY2027 GAAP guide and Fiserv Financial Solutions’ 38.1% Q3 margin. O3’s 16.0% is deliberately below both after moat failure. [Jack Henry Q1 FY2027 release](https://www.sec.gov/Archives/edgar/data/779152/000077915226000095/jkhy-20260930xex99pressrel.htm) [Fiserv Q3 release](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm)

**Remaining financing and excess-assets assumptions.** Debt of $20,769 million, diluted shares of 517 million and `L=57.277992%` reproduce. The 517 million count matches FIS’s FY2026 assumption and is reasonably above the 515.470 million actual shares to capture dilution. The $125 million acquisition-contingent liability is recognized and remains deducted. The $196 million investments are mainly strategic and lack readily determinable fair values, but no sourced alternative value was found. [FIS-Q3, Notes 5 and 8](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm)

FIS held $392 million of cash in foreign entities but does not identify it as trapped. The one-month minimum operating cash balance remains a judgment. These points create uncertainty but do not establish another correction.

O5 independently reproduces $13,260.550 million of recoverable assets, $6,232 million of operating claims and an unfloored recovery of $(27.550) per share after debt and stress claims. Its equity value remains zero even without the CVR claim.

## Corrections

### Recomputed trailing baseline

TTM is FY2025 plus nine months 2026 less nine months 2025. All results below are derived from FIS-Q3 and FIS-2025.

| Line | Derivation | Recomputed TTM |
|---|---|---:|
| Revenue | `10,677 + 10,126 − 7,865` | 12,938 |
| GAAP operating income | `1,741 + 1,590 − 1,212` | 2,119 |
| Operating income before disclosed charges and impairments | `2,119 + 718 + 118` | 2,955 |
| Net income excluding Worldpay equity-method income/loss | Reported TTM less TTM Worldpay contribution | 1,084 |
| D&A | `1,883 + 1,969 − 1,415` | 2,437 |
| Cash capex | `989 + 799 − 665` | 1,123 |
| Total capex including financed additions | `1,174 + 1,086 − 806` | 1,454 |
| Working-capital investment excluding contract costs | Cash-flow bridge | 544 |
| Gross deferred-contract spending | `469 + 292 − 304` | 457 |
| Deferred-contract amortization | `398 + 295 − 284` | 409 |
| Total operating asset/liability investment | `544 + 457` | 1,001 |
| SBC | `181 + 146 − 136` | 191 |
| Acquisition/integration/other costs | `689 + 532 − 503` | 718 |
| Cash acquisitions | `573 + 7,859 − 574` | 7,858 |
| Cash from operations | `2,608 + 2,183 − 1,850` | 2,941 |

SBC remains an operating expense and is never added back.

### Corrected constants and common assumptions

- `r = 9.32% = 4.91% Treasury + 4.41% ERP`, unchanged and sourced.
- Diluted shares: 517.000 million, unchanged.
- `L = 57.277992%`, unchanged.
- Net excess assets: **$267.167 million**, corrected from $(110.833) million.
- Contract-cost amortization: 3.161230% of revenue, derived from TTM history.
- Published adjusted tax rate: 12.25% in P1, fading to 24% in P10; judgment.
- Purchase-accounting amortization for tax conversion: total D&A less a non-purchase D&A ratio fading from 11.5% in P1 to each outcome’s P10 total-D&A ratio; judgment.
- Outcome probabilities, revenue paths, operating margins, capex, working-capital ratios, financing rates, transformation spending, terminal growth and `R` are unchanged.

### Corrected operating paths

| ID | P1 revenue | P1 published adjusted tax rate | P1 effective cash-tax rate on DCF pretax | P1 owner cash flow | P10 operating margin |
|---|---:|---:|---:|---:|---:|
| O1 | 13,535.272 | 12.25% | 17.37% | 1,976.707 | 33.50% |
| O2 | 13,439.303 | 12.25% | 17.88% | 1,765.548 | 30.44% |
| O3 | 13,239.847 | 12.25% | 19.77% | 1,125.135 | 15.99% |
| O4 | 13,439.303 | 12.25% | 17.88% | 2,759.233 | 29.17% |

### Discounting and terminal-value audit

| ID | Sum of P1–P10 owner cash flow | PV P1–P10 | P11 NOPAT | `g/R` reinvestment share | P11 net investment | Terminal value | PV terminal | P10 debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 32,868.779 | 19,763.473 | 5,183.033 | 19.4444% | 1,007.812 | 69,378.501 | 28,459.593 | 20,896.107 |
| O2 | 26,317.014 | 15,852.667 | 4,319.514 | 20.0000% | 863.903 | 50,827.857 | 20,849.977 | 21,113.169 |
| O3 | 2,388.668 | 1,947.776 | 1,686.965 | 16.0944% | 271.507 | 5,054.153 | 2,073.252 | 23,800.348 |
| O4 | 20,947.112 | 12,993.255 | 3,116.422 | 20.0000% | 623.284 | 38,968.015 | 15,984.978 | 11,080.202 |

For each going concern:

`per-share value = (PV P1–P10 + PV terminal + $267.167 excess assets) / 517`

Every unfloored going-concern value is positive. O5 remains floored at zero.

### Remaining limitations

- FIS does not disclose the timing of the $1.5 billion anticipated tax-asset value. The tax fade is therefore a judgment, although it now uses the correct adjusted tax base.
- The constant contract-amortization ratio assumes future contract duration and implementation mix resemble the TTM period. It excludes normalized future impairments, acquisitions and foreign-exchange effects.
- The operating balance sheet balances partly because equity is the prescribed financing plug; balancing does not validate the forecast ratios.
- Peer margin and ROIC comparisons remain imperfect because segment mix, capitalization and acquisition accounting differ.
- O4 still lacks an announced buyer, perimeter, proceeds or tax basis. Its sale structure remains a scenario implementation.
- O5 recovery rates remain judgments rather than asset appraisals.
- Outcome probabilities remain judgments, but no sourced contradiction or duplicated cause justified changing them.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Owner cash flow added back total D&A but deducted only the net deferred-contract asset change, omitting contract amortization from gross reinvestment; FIS-Q3 Note 6 and FIS-2025 Note 11. | Confirmed — applied | −$3.95 |
| R2 | Assumption | The 23% near-term rate ignored FIS’s 12%–12.5% FY2027 adjusted rate and acquisition tax benefits, although the published rate required conversion to the DCF’s post-amortization tax base; FIS presentation slides 18/21, release footnote 5 and acquisition release. | Partly confirmed — applied | +$0.96 |
| R3 | Assumption | The model deducted the $378 million Worldpay CVR despite FIS being indemnified, assessing loss as remote and recording no accrual; FIS-Q3 Note 2. | Confirmed — applied | +$0.69 |
| R4 | Calculation error | The proposed errors in `r`, probability addition, discount timing, terminal reinvestment, totals and balance-sheet balancing did not reproduce; Treasury November 24 row, Damodaran November 1 update and independent decimal audit. | Rejected | $0.00 |
| R5 | Assumption | The proposed P1 revenue and D&A inconsistencies do not hold: revenue paths reconcile to guidance or the stated O3 cause, and the 11.5% D&A indication excludes purchase-accounting amortization included in the DCF; FIS presentation slides 16–18 and release Exhibit G. | Rejected | $0.00 |
| R6 | Assumption | The outcome set does not omit or duplicate a sourced alternative: restructuring, perimeter change, new-moat success, moat failure and residual repair have distinct causes, and no later outcome-resolving filing existed as of the valuation date. | Rejected | $0.00 |
| R7 | Assumption | The terminal `R` values remain gated by segment-sized customer-captivity moats and below the Jack Henry ROIC benchmark, while margins remain within or deliberately below cited peer bounds; FIS-Q3, Jack Henry FY2026/Q1 FY2027 and Fiserv Q3 2026. | Rejected | $0.00 |
| R8 | Assumption | The remaining share count, debt share, recognized contingent consideration, minimum cash and restructuring floor were not contradicted by the filings; FIS-Q3 cover, Notes 5/7–9 and liquidity discussion. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Integrated Platform | $96.00 | $93.79 |
| O2 — Captive Repair | $73.86 | $71.51 |
| O3 — Modular Erosion | $11.64 | $8.29 |
| O4 — Strategic Separation | $58.51 | $56.57 |
| O5 — Financial Restructuring | $0.00 | $0.00 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $113.55 | $79.82 | $85.59 | $82.87 |
| O2 | $85.25 | $61.52 | $64.99 | $61.20 |
| O3 | $9.22 | $7.55 | $5.38 | $8.69 |
| O4 | $70.68 | $46.36 | $51.86 | $44.99 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 0.30 | $93.79 |
| O2 | Captive Repair | 0.40 | $71.51 |
| O3 | Modular Erosion | 0.15 | $8.29 |
| O4 | Strategic Separation | 0.10 | $56.57 |
| O5 | Financial Restructuring | 0.05 | $0.00 |
| — | **Probability-weighted fair value** | **1.00** | **$63.64** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.30 → 0.30 | $96.00 → $91.53 |
| R1 | O2 | 0.40 → 0.40 | $73.86 → $69.67 |
| R1 | O3 | 0.15 → 0.15 | $11.64 → $7.78 |
| R1 | O4 | 0.10 → 0.10 | $58.51 → $54.98 |
| R2 | O1 | 0.30 → 0.30 | $91.53 → $93.06 |
| R2 | O2 | 0.40 → 0.40 | $69.67 → $70.78 |
| R2 | O3 | 0.15 → 0.15 | $7.78 → $7.56 |
| R2 | O4 | 0.10 → 0.10 | $54.98 → $55.84 |
| R3 | O1 | 0.30 → 0.30 | $93.06 → $93.79 |
| R3 | O2 | 0.40 → 0.40 | $70.78 → $71.51 |
| R3 | O3 | 0.15 → 0.15 | $7.56 → $8.29 |
| R3 | O4 | 0.10 → 0.10 | $55.84 → $56.57 |