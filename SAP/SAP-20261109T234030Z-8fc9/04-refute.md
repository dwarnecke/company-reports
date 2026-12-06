# SAP refutation and corrected model

The audit found two valuation errors and one disclosure calculation error. Correcting them reduces the probability-weighted scenario value from **€145.35 to €141.03 per ADS**, a **€4.32** decrease. Outcomes and probabilities remain unchanged.

The principal correction is the hurdle rate: Damodaran had published a **4.41% November 1, 2026 ERP** before the valuation date, but the model used October’s 4.20%. The corrected rate is:

`r = 4.86% Treasury + 4.41% ERP = 9.27%`

The second correction makes financing consistent with the excess-asset perimeter. Correct operating invested capital is **€41,674m**, not €44,248m, and `L` is therefore **20.516389%**, not 19.322907%.

**Corrected constants —** valuation date **November 9, 2026**; `r = 9.27%`; diluted shares **1,157m**; excess assets **€13,337m**, subject to the unresolved qualifications below; `L = €8,550m / €41,674m = 20.516389%`; schedules in **€m** and values in **€/ADS**.

## Primary-source audit

- The U.S. Treasury’s November 6 row reports a **4.86% nominal ten-year par yield**. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” table header and 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved November 9, 2026, 18:45 CST.
- Damodaran’s current-data page reports **4.41% on November 1, 2026** for the trailing-twelve-month adjusted-payout ERP, and identifies 4.20% as the prior month. [Aswath Damodaran, “Equity Risk Premiums (Data, Updates and Papers),” current and previous-month fields](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), retrieved November 9, 2026, 18:45 CST.
- The FY2025 amounts were re-read from SAP’s financial statements: owners’ income €7,161m; D&A €1,311m; SBC €1,695m; capex €739m; and cash acquisitions €702m. [SAP SE, 2025 Form 20-F, consolidated statements F-5 and F-9](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm), retrieved November 9, 2026, 18:45 CST.
- The Q1–Q3 comparative figures, September balance sheet and cash flows were verified against SAP’s interim statements. [SAP SE, “Quarterly Statement Q3 2026,” pp. 9–11](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf), retrieved November 9, 2026, 18:45 CST.
- No filing or company release later than the November 9 valuation date existed within the review period.

## Findings

### 1. The model used a superseded ERP

The model’s 4.20% ERP was the October 1 observation. Damodaran’s official page shows that the newest observation available by November 9 was **4.41% on November 1**. Thus:

`4.86% + 4.41% = 9.27%`

This rate change alone reduces weighted value from **€145.35 to €140.86**. The effect is larger in O1 and O2 because terminal value is a larger share of their value. O5 increases slightly because its negative P3 receipt is discounted more heavily.

### 2. Invested capital and financing used inconsistent asset perimeters

The model calculated:

`€46,461 equity + €8,550 debt − €10,763 group liquidity = €44,248m`

But it separately added both:

- €6,763m of excess liquidity, which already excludes the €4,000m operating-cash minimum; and
- €6,574m of equity securities.

Consequently, the operating-capital denominator should remove the assets separately valued while retaining the operating-cash minimum:

`€46,461 + €8,550 − €6,763 − €6,574 = €41,674m`

The corrected lender financing share is:

`L = €8,550 / €41,674 = 20.516389%`

SAP’s September total equity of €46,461m is reported on page 10 of the Q3 statement. The €6,574m securities portfolio is reported in Note F.2 of the 2025 Form 20-F. [SAP Q3 statement, p. 10](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf); [SAP 2025 Form 20-F, Note F.2, “Equity Investments”](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

At the corrected rate, fixing `L` adds **€0.17** to weighted value, partly offsetting the rate correction.

### 3. Reported terminal balance-sheet ROIC used the wrong period

The model code calculated terminal ROIC using P10 EBIT divided by P9 invested capital. The correct terminal measure is terminal NOPAT divided by P10 ending invested capital, which is the opening capital for the terminal year.

Corrected terminal ROICs are:

| Outcome | Originally reported | Corrected |
|---|---:|---:|
| O1 | 36.30% | **37.49%** |
| O2 | 29.34% | **30.54%** |
| O3 | 16.96% | **17.32%** |
| O4 | 9.15% | **9.70%** |

This disclosure error does not affect cash flow or valuation.

### 4. Period 1 was not independently constructed from components

The model first calculated P1 revenue by applying annual stream-growth assumptions to the TTM amounts. It then subtracted a derived Q4 stub and labeled the residual as the 2027 component. That is an algebraic decomposition of the completed forecast, not an independent component build.

SAP provides quantified 2026 cloud, cloud-and-software, non-IFRS operating-profit, tax and free-cash-flow guidance, but only says total-revenue growth should accelerate in 2027. It provides no numerical 2027 total or segment guide. [SAP Q3 statement, pp. 3–4, “Financial Outlook”](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

The defect is confirmed, but no value correction is applied because the missing quarterly phasing and 2027 segment guidance prevent a source-supported replacement.

### 5. The equity-security add-on remains uncertain

The model adds the **December 2025** €6,574m securities balance even though the valuation date is November 2026 and SAP did not disclose the exact September portfolio composition. Of the December balance, **€6,324m was primarily unlisted Level 3 securities**. SAP’s disclosed ±8% sensitivity was ±€526m. [SAP 2025 Form 20-F, Note F.2 and Level 3 reconciliation](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

That sensitivity equals approximately **±€0.45 per ADS** in O1–O4 and **±€0.45 weighted**. It is an uncertainty estimate, not evidence that the reported amount is wrong, so it is not applied.

The 20-F also reports a €330m deferred-tax liability for “other financial assets.” The filing does not allocate it specifically to the securities portfolio. If all €330m were attributable, the maximum indicated reduction would be approximately **€0.29 per ADS** in O1–O4 and **€0.28 weighted**. This remains unapplied because the allocation cannot be established. [SAP 2025 Form 20-F, Note C.5, deferred-tax table](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

### 6. O1 and O2 terminal-return magnitudes remain weakly evidenced

The corrected terminal calculations imply:

- O1 return on new capital: **28.97%**; balance-sheet ROIC: **37.49%**.
- O2 return on new capital: **24.42%**; balance-sheet ROIC: **30.54%**.

The embedded-workload switching-cost moat exists: migration involves data, custom code, integrations, controls, retraining and operating risk. The original moat classification therefore holds. But SAP does not disclose renewal cohorts, net retention, migration-cohort contribution or incremental capital returns sufficient to verify the magnitude of O1 and O2’s terminal returns.

No correction is applied because there is no primary-evidence replacement. The issue remains a central assumption risk rather than a sourced contradiction.

## Recomputed baseline

Every filing-period number below is a sourced fact. Each TTM figure is derived as FY2025 plus current YTD less prior YTD.

| Line (€m) | FY2025 | Q1–Q3 2026 | Q1–Q3 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 36,800 | 29,703 | 27,116 | **39,387** |
| Net income attributable to owners | 7,161 | 6,360 | 5,481 | **8,040** |
| D&A | 1,311 | 954 | 986 | **1,279** |
| Capex | 739 | 521 | 559 | **701** |
| Working-capital investment | 675 | −610 | −130 | **195** |
| SBC, already expensed | 1,695 | 1,227 | 1,379 | **1,543** |
| Borrowing proceeds | 2 | 4,663 | 2 | **4,663** |
| Borrowing repayments | 3,191 | 2,278 | 2,106 | **3,363** |
| Net borrowing | −3,189 | 2,385 | −2,104 | **1,300** |
| Cash business combinations | 702 | 1,829 | 700 | **1,831** |

The independently reproduced owner-cash bridge is:

`€8,040 NI + €1,279 D&A − €701 capex − €195 WC + €1,300 net borrowing = €9,723m`

After cash business combinations:

`€9,723 − €1,831 = €7,892m`

This agrees with the Research stage. No TTM correction is required.

## Period-1 test

The Q3 annualized references are revenue **€41,080m**, capex **€668m**, D&A **€1,332m**, IFRS operating margin **28.5%**, and non-IFRS operating margin **29.5%**. The €40,700.8m 2026 revenue reference is a derived estimate, not formal guidance.

| Outcome | P1 revenue | EBIT margin | Capex | D&A | Tax rate |
|---|---:|---:|---:|---:|---:|
| O1 | 43,798.39 | 29.50% | 1,007.36 | 1,401.55 | 28.50% |
| O2 | 42,914.10 | 28.50% | 858.28 | 1,373.25 | 29.00% |
| O3 | 42,479.02 | 26.50% | 1,189.41 | 1,444.29 | 29.00% |
| O4 | 41,795.50 | 25.00% | 752.32 | 1,337.46 | 29.00% |
| O5 | 39,869.75 | 20.00% | 1,196.09 | 1,275.83 | 29.00% |

The P1 figures remain within 10% of the Q3 revenue run rate. Capex is materially above the Q3 run rate in O1, O2, O3 and O5, but is supported as an outcome-specific reinvestment assumption rather than current company guidance. No calculation error was reproduced.

## Corrected owner-cash schedules

The revenue, margin, tax, D&A, capex, working-capital and other-reinvestment assumptions are unchanged. The following owner cash is recomputed with corrected `L`; all figures are €m.

| Period | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| P1 | 7,695.80 | 7,648.57 | 5,987.01 | 6,964.03 | 3,496.02 |
| P2 | 8,973.42 | 8,577.19 | 5,921.99 | 6,533.68 | 1,268.17 |
| P3 | 10,448.52 | 9,630.95 | 5,951.67 | 6,042.24 | −3,572.66 |
| P4 | 12,056.84 | 10,474.81 | 6,078.79 | 5,187.13 | 0 |
| P5 | 13,774.61 | 11,382.34 | 6,522.11 | 4,386.62 | 0 |
| P6 | 15,173.24 | 12,130.41 | 7,110.95 | 3,936.13 | 0 |
| P7 | 16,662.68 | 12,913.06 | 7,710.60 | 3,737.51 | 0 |
| P8 | 18,117.89 | 13,560.53 | 8,086.72 | 3,671.12 | 0 |
| P9 | 19,302.46 | 14,151.18 | 8,530.10 | 3,685.93 | 0 |
| P10 | 20,180.61 | 14,645.63 | 8,789.76 | 3,733.01 | 0 |

For example, corrected P1 owner cash is:

| Outcome | Owner-cash bridge (€m) |
|---|---|
| O1 | `8,950.31 + 1,401.55 − 1,007.36 − 220.57 − 1,751.94 + 323.81 = 7,695.80` |
| O2 | `8,402.72 + 1,373.25 − 858.28 − 176.36 − 1,287.42 + 194.66 = 7,648.57` |
| O3 | `7,718.39 + 1,444.29 − 1,189.41 − 309.20 − 2,123.95 + 446.90 = 5,987.01` |
| O4 | `7,150.40 + 1,337.46 − 752.32 − 192.68 − 626.93 + 48.11 = 6,964.03` |
| O5 | `5,410.77 + 1,275.83 − 1,196.09 − 96.55 − 2,392.19 + 494.24 = 3,496.02` |

Every annual roll satisfies:

`invested capital = owner invested capital + debt`

The maximum reproduced imbalance was **€0.0000000000m**.

## Corrected valuation checks

| Outcome | PV P1–P10 | PV terminal | Excess assets | Per ADS | Zero borrowing | P5 ratios held | `r−100bp` | `r+100bp` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 83,661.67 | 136,867.91 | 13,337 | **202.13** | 198.09 | 217.10 | 242.02 | 173.37 |
| O2 | 69,368.15 | 91,502.20 | 13,337 | **150.57** | 147.85 | 160.22 | 176.26 | 131.55 |
| O3 | 43,216.68 | 51,040.42 | 13,337 | **92.99** | 88.81 | 93.02 | 106.79 | 82.57 |
| O4 | 32,257.25 | 16,743.50 | 13,337 | **53.88** | 53.84 | 53.21 | 58.27 | 50.32 |
| O5 | 1,523.20 | 0 | 0 | **1.32** | 1.01 | N/A | 1.29 | 1.34 |

The P5-ratio sensitivities show that the modeled fade does not conceal an upward bias in O1 or O2: holding the stronger P5 ratios raises their values. O3 is almost unchanged and O4 declines modestly.

## Outcome and competitive-position challenge

The outcome set still forms a complete partition:

1. O5 has permanent priority upon terminal distress.
2. O4 overrides O3 when the interface-loss test becomes observable.
3. O3 captures preserved demand with persistent conversion-cost damage.
4. O1 requires paid AI/data monetization, retention evidence and owner-cash conversion.
5. O2 captures every remaining solvent future.

The representative O4 path passes the raw O3 cost test at P4 and the higher-priority O4 test at P5. That is a provisional classification change as evidence becomes observable, not a final overlap. At P10, the ordered rule assigns the path uniquely to O4. O2 remains an exhaustive residual.

The modeled paths independently reproduce their intended final assignments: O1→O1, O2→O2, O3→O3, O4→O4 and O5→O5. Probabilities total exactly **1.0000000000**.

The competitive-advantage classification also survives:

- Embedded workloads remain a switching-cost moat because the present barrier is technical and operational, not merely contractual. The EC commitments and Data Act are correctly identified erosion channels.
- SAP Business Network’s network effect remains unquantified and was not used to support the DCF.
- AI, patents, brand, scale, backlog, ecosystem breadth and liquidity were not incorrectly elevated into moats.
- O1 and O2’s terminal returns rely solely on the switching-cost moat, although their magnitude remains unresolved as recorded below.

All calculations are reproduced in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/SAP/SAP-20261109T234030Z-8fc9/workings/04-refute-recompute.ps1:1), SHA-256:

`D7058C8350D0538284FC68B22714C7C453B577905376F3765B9051AC11E2EEFC`

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model used Damodaran’s prior-month 4.20% ERP although the official page reported 4.41% for November 1 before the valuation date. Correct `r` is 9.27%, not 9.06%. Use the newest observation as required. | Confirmed | Yes | Exact: O1 **−€7.26**; O2 **−€4.73**; O3 **−€2.56**; O4 **−€0.84**; O5 **+€0.00**; weighted **−€4.50**. |
| R2 | Calculation error | Invested capital subtracted all €10,763m of liquidity, including the €4bn operating minimum, while retaining the separately valued €6,574m securities portfolio. Correct capital is `46,461 + 8,550 − 6,763 − 6,574 = €41,674m`; `L=20.516389%`. | Confirmed | Yes | Exact, after R1: O1 **+€0.23**; O2 **+€0.16**; O3 **+€0.24**; O4 **+€0.00**; O5 **+€0.02**; weighted **+€0.17**. |
| R3 | Calculation error | Terminal balance-sheet ROIC used P10 NOPAT/P9 capital instead of terminal NOPAT/P10 ending capital. Report 37.49%, 30.54%, 17.32% and 9.70% for O1–O4. | Confirmed | Yes | Exact: **€0.00** for every outcome and weighted value; disclosure only. |
| R4 | Assumption | P1’s 2027 component was derived backward from the completed annual forecast, not forecast independently from guided quarters. SAP gives no numerical 2027 segment or total-revenue guide. Retain the forecasts but identify the phasing as unsupported. | Confirmed | No | Cannot compute: quarterly phasing and numerical 2027 guidance are not disclosed. |
| R5 | Assumption | The €6,574m securities add-on is a December 2025 balance; €6,324m was Level 3 and exact September 2026 composition was undisclosed. Revalue when a current portfolio balance becomes available. | Unresolved | No | Estimate from SAP’s ±8% sensitivity: O1–O4 **±€0.45** each; O5 **€0.00**; weighted **±€0.45**. |
| R6 | Assumption | SAP reports €330m of deferred-tax liabilities for other financial assets, but does not allocate the amount to the separately valued securities. A net-of-tax excess-asset amount cannot be established. | Unresolved | No | Bound if all €330m were attributable: O1–O4 **−€0.29** each; O5 **€0.00**; weighted **−€0.28**. |
| R7 | Assumption | O1/O2 terminal returns materially exceed both `r` and the historical ROIC proxy. Switching costs support excess returns, but SAP discloses no cohort retention or incremental-return data that establishes the modeled 28.97%/24.42% return magnitude. Require cohort evidence before treating the magnitude as confirmed. | Unresolved | No | Cannot compute: no sourced replacement return or margin is available; P5-hold cases are sensitivities, not corrections. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — AI Data Flywheel | €209.16 | **€202.13** |
| O2 — Suite Migration Harvest | €155.14 | **€150.57** |
| O3 — Costly Cloud Conversion | €95.31 | **€92.99** |
| O4 — Agent Interface Erosion | €54.72 | **€53.88** |
| O5 — Terminal Distress | €1.29 | **€1.32** |
| **Probability-weighted** | **€145.35** | **€141.03** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Data Flywheel | 24% | **€202.13** |
| O2 | Suite Migration Harvest | 47% | **€150.57** |
| O3 | Costly Cloud Conversion | 17% | **€92.99** |
| O4 | Agent Interface Erosion | 11% | **€53.88** |
| O5 | Terminal Distress | 1% | **€1.32** |
|  | **Probability-weighted scenario value** | **100%** | **€141.03** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 24% → 24% | €209.16 → **€201.90** |
| R1 | O2 | 47% → 47% | €155.14 → **€150.41** |
| R1 | O3 | 17% → 17% | €95.31 → **€92.75** |
| R1 | O4 | 11% → 11% | €54.72 → **€53.88** |
| R1 | O5 | 1% → 1% | €1.29 → **€1.30** |
| R1 | Weighted | 100% → 100% | €145.35 → **€140.86** |
| R2 | O1 | 24% → 24% | €201.90 → **€202.13** |
| R2 | O2 | 47% → 47% | €150.41 → **€150.57** |
| R2 | O3 | 17% → 17% | €92.75 → **€92.99** |
| R2 | O4 | 11% → 11% | €53.88 → **€53.88** |
| R2 | O5 | 1% → 1% | €1.30 → **€1.32** |
| R2 | Weighted | 100% → 100% | €140.86 → **€141.03** |
| R3 | O1–O4 | Unchanged | Per-share values unchanged; terminal ROIC disclosure corrected |