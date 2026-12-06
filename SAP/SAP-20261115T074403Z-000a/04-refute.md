# SAP SE — Refute Stage

The corrected probability-weighted scenario value is **€153.89 per ADS-equivalent share**, down from **€154.52**. Probabilities and outcome definitions are unchanged.

The material correction is the removal of SAP Business Network as a proven network-effect moat. That reduces O3 from €254.19 to €250.71 and weighted value by an estimated €0.63. A newer lease-liability input changes weighted value by less than one cent.

All sources were retrieved on **2026-11-15 between 02:39 and 02:52 CST**. “Fact” denotes a reported amount, “derived” a reproduced calculation and “judgment” an analytical choice. Calculations and checks reproduce in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/SAP/SAP-20261115T074403Z-000a/workings/04-refute-recompute.ps1>).

No market quote, consensus estimate, price target or reverse DCF entered this review.

## Findings

### R1 — The model used an outdated lease liability

**Confirmed calculation error; applied.**

The model used SAP’s **€1,684 million December 2025 lease liability**, although SAP’s H1 filing disclosed a newer **€1,735 million June 2026 balance**, comprising €281 million current and €1,454 million non-current. [SAP SE, H1 2026 Interim Report, Note E.2 “Liquidity,” p. 39](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm).

With September nominal funded debt of €8,550 million:

- Corrected debt: `8,550 + 1,735 = €10,285 million`.
- Corrected opening invested capital: `46,461 equity + 10,285 debt − 12,976 separately valued assets = €43,770 million`.
- Corrected lender share: `10,285 / 43,770 = 23.49782956%`, versus 23.40858666%.

The isolated effects are very small because the additional interest cost is largely offset by the slightly higher lender-funded share of reinvestment:

- O1: **+€0.0007**, rounding to €0.00.
- O2: **−€0.0025**, rounding to €0.00.
- O3: **+€0.0104**, rounding to +€0.01.
- O4: **−€0.0105**, rounding to −€0.01.
- Weighted: **+€0.0005**, rounding to €0.00.

The precise September lease liability remains unavailable.

### R2 — The TTM Core Services revenue input was wrong

**Confirmed calculation error; applied, with no valuation effect.**

The script used **€4,121 million** for TTM Core Services revenue. The reported figures produce:

`€3,953m FY2025 + €2,884m 9M2026 − €2,985m 9M2025 = €3,852m`.

The annual figure is in SAP’s segment reconciliation, and the interim figures are in the Q3 year-to-date segment table. [SAP 2025 Form 20-F, Note C.2, pp. F-35–F-37](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [SAP Q3 2026 Statement, H.3 “Segment Reporting—Year-to-Date,” p. 18](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm).

This input was dead code: period 1 immediately replaced it with each outcome’s assumed Core Services share. Correcting it therefore changes every outcome by exactly **€0.00**.

### R3 — The historical ROIC benchmark was overstated

**Confirmed calculation error; applied to the benchmark, with no mechanical valuation effect.**

The prior **19.50%** calculation:

- Subtracted all cash even though research retained a €4,000 million operating-cash balance.
- Omitted lease liabilities despite treating leases as debt elsewhere.
- Subtracted all non-derivative financial debt investments rather than the current liquid investments used in the excess-asset definition.

A consistent calculation using book debt, leases, the stated operating-cash minimum, current time deposits/debt securities and equity investments is:

| Component | 2024 | 2025 |
|---|---:|---:|
| Total equity | 45,806 | 45,073 |
| Financial debt, carrying amount | 8,937 | 5,792 |
| Lease liabilities | 1,715 | 1,684 |
| Less excess cash above €4bn | (5,609) | (4,220) |
| Less current time deposits/debt securities | (1,471) | (1,311) |
| Less equity investments | (6,545) | (6,716) |
| **Operating invested capital** | **42,833** | **40,302** |

Average invested capital is **€41,567.5 million**. Reported 2025 NOPAT is:

`€9,617m operating profit × (1 − 28.7%) = €6,856.921m`.

Thus corrected historical ROIC is:

`€6,856.921m / €41,567.5m = 16.50%`.

Sources: [SAP 2025 Form 20-F, consolidated income statement and Notes D.5, D.6, E.3 and F.1](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [SAP 2024 Form 20-F, Notes D.5, D.6 and E.3](https://www.sec.gov/Archives/edgar/data/1000184/000110465925017815/sap-20241224x20f.htm).

The DCF did not use 19.50% as a formula input, so this correction has no direct value effect. It does make the O1 and O3 terminal returns less conservative relative to history and increases their reliance on the switching-cost moat.

### R4 — Business Network was not sufficiently evidenced as a moat

**Confirmed assumption finding; applied.**

SAP now reports more than **US$8 trillion of annual commerce and 940 million transactions**, but its own November 3 article describes becoming the commerce “intelligence and execution layer” as a **vision**. SAP still does not disclose active counterparties, relevant-network density, multi-homing, retention attributable to the network, a price premium, a take rate or separate network profitability. [SAP, “Business Networks Harness Agentic AI,” November 3, 2026, transaction-volume and vision paragraphs](https://news.sap.com/2026/11/business-networks-harness-agentic-ai-collaboration-operational-resilience/).

The Q3 segment filing aggregates Business Network inside Applications, Technology & Support and supplies none of those economics. [SAP Q3 2026 Statement, H.1–H.3, pp. 17–18](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm).

Accordingly:

- Transaction volume remains a **result mistaken for a cause**.
- The proposed two-sided effect is **contingent or unproven**, not a presently demonstrated moat.
- Installed connections, catalogues and histories may provide product merit or a head start, but their economic benefit and resistance to multi-homing have not been established.

O3 remains a valid outcome because its causal mechanism is paid AI Units, Joule and Business Data Cloud consumption, not Business Network alone. Its 18% probability therefore does not change.

The model explicitly relied on Business Network to support O3’s 30.05% terminal marginal return. Removing that unsupported premium and retaining only the validated ATS switching-cost moat caps O3’s terminal marginal return at O1’s switching-cost-only **24.669396%**:

| O3 terminal item | Before | Corrected |
|---|---:|---:|
| Other reinvestment | 3,115.951 | **3,909.798** |
| Net investment | 3,639.578 | **4,433.424** |
| Net borrowing | 855.222 | **1,041.758** |
| Owner cash | 27,747.281 | **27,139.971** |
| `g / reinvestment rate` | 30.050162% | **24.669396%** |

This lowers O3 by an estimated **€3.49 per share** and weighted value by **€0.63**. O1, O2 and O4 are unaffected.

### R5 — The ATS segment name was misstated

**Confirmed outside discrepancy; not applied because it has no economic effect.**

The earlier reports called the segment “Applications, Technology & Services.” Its filed name is **Applications, Technology & Support**. [SAP Q3 2026 Statement, H.1 “Segment Policies and Changes,” p. 17](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm).

The switching-cost moat and the O3 products remain assigned to the correct underlying segment. Signed effect is **€0.00** for every outcome.

### R6 — Excess assets are not a synchronized valuation-date amount

**Partly confirmed and unresolved; not applied.**

The €12,838.494 million excess-asset input combines:

- September cash of €9,364 million.
- A June €896 million balance of current time deposits/debt securities.
- December 2025 equity investments of €6,716 million.
- A €4,000 million operating-cash judgment.
- Less €137.506 million of post-September buybacks.

The Q3 balance sheet reports **€1,633 million current plus €8,300 million non-current other financial assets**, but does not give a September instrument-level split. [SAP Q3 2026 Statement, balance sheet p. 10](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). The June liquid amount comes from [SAP H1 2026, liquidity table p. 15](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm), while the equity amount comes from [SAP 2025 Form 20-F, Note D.6](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

The selected €7,612 million of non-cash financial assets is therefore not proven to be a valuation-date “lower bound”: securities could have matured into September cash, and the equity portfolio could have changed through purchases, disposals and fair-value movements.

Relative to the €7,612 million counted, the direct per-share bound is:

- **−€6.61** if none qualifies separately at the valuation date.
- **+€2.02** if all €9,933 million of September other financial assets qualifies.

That range applies equally to every outcome and the weighted value before associated invested-capital and `L` feedback. The evidence does not support choosing a point within it, so no correction is applied. The corrected €153.89 result remains conditional on the original €12,838.494 million asset input.

## Evidence and outcome review

The five annual filing floor was rechecked through SAP’s [2025](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm), [2024](https://www.sec.gov/Archives/edgar/data/1000184/000110465925017815/sap-20241224x20f.htm), [2023](https://www.sec.gov/Archives/edgar/data/1000184/000110465924029038/sap-20231231x20f.htm), [2022](https://www.sec.gov/Archives/edgar/data/1000184/000110465923027626/sap-20221231x20f.htm) and [2021](https://www.sec.gov/Archives/edgar/data/1000184/000110465922029675/sap-20211231x20f.htm) Forms 20-F, together with the [H1 2026 Interim Report](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm) and [Q3 2026 Statement](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm).

The SEC filing index showed SAP’s latest filing remained the October 26, 2026 Q3 6-K. No filing after the November 15 valuation date existed at the review time. [SEC, SAP SE EDGAR filings, latest-filings table](https://www.sec.gov/edgar/browse/?CIK=1000184).

SAP’s November 10 AstraZeneca announcement supports O1’s migration mechanism, but it discloses neither contract value nor incremental economics and was already reflected among Q3 customer wins. It does not support a probability change. [SAP, “SAP Expands Collaboration with AstraZeneca,” November 10, 2026](https://news.sap.com/2026/11/sap-expands-collaboration-astrazeneca-rise-with-sap-business-ai/).

### Outcome separation and probabilities

The outcomes remain complete and mutually exclusive:

- O1 requires migration compounding without separately material paid AI-platform economics.
- O3 requires paid AI and data-platform consumption to become material.
- O2 retains SAP as the system of record but delays migration.
- O4 transfers orchestration and pricing power to external agents and workflow platforms.

Macroeconomic, regulatory, cyber and currency shocks remain conditions inside the outcomes rather than overlapping separate tails. Current liquidity and owner cash still do not support a separate default or restructuring outcome.

The probability sum independently recomputes to exactly **1.00**. No probability rationale was contradicted by new primary evidence.

### Competitive-advantage retest

| Item | Corrected classification | Durability conclusion |
|---|---|---|
| Operational/data/process switching costs | **Switching costs and lock-in moat**, Applications, Technology & Support | Structural for embedded data, custom logic, integrations, retraining and interruption risk; supports terminal excess returns in O1–O3 |
| Contractual support restrictions | Time-boxed component of switching costs | European Commission commitments erode it through July 2036; it contributes no terminal return after period 10 |
| SAP Business Network | **Contingent or unproven; transaction volume is a result mistaken for cause** | No terminal network-effect premium until active counterparties, multi-homing, retention, pricing and profit evidence is disclosed |
| AI, BDC and integrated-suite capabilities | Product merit and outcome mechanism | Enters O1/O3 probability and operating economics, not terminal moat classification |

The European Commission’s commitments remain binding and therefore continue to attack the contractual-support component of switching costs. [European Commission, “Commission accepts binding commitments by SAP,” July 9, 2026](https://ec.europa.eu/commission/presscorner/detail/en/ip_26_1554).

## Recomputed baseline

### TTM through September 2026

| Line | FY2025 fact | 9M2026 fact | 9M2025 fact | TTM derived |
|---|---:|---:|---:|---:|
| Revenue | 36,800 | 29,703 | 27,116 | **39,387** |
| Net income attributable to SAP owners | 7,161 | 6,360 | 5,481 | **8,040** |
| D&A | 1,311 | 954 | 986 | **1,279** |
| Capex | 739 | 521 | 559 | **701** |
| SBC expense | 1,695 | 1,227 | 1,379 | **1,543** |
| Working-capital investment | 675 | (610) | (130) | **195** |
| Core Services revenue | 3,953 | 2,884 | 2,985 | **3,852** |

Sources: SAP 2025 Form 20-F, consolidated income and cash-flow statements pp. F-5–F-9 and Note C.2; SAP Q3 2026 Statement, financial statements pp. 9–11 and segment table p. 18.

### TTM owner-cash bridge

| Component | Amount |
|---|---:|
| Net income attributable to owners | 8,040 |
| Plus D&A | 1,279 |
| Less capex | (701) |
| Less working-capital investment | (195) |
| Less acquisitions | (1,831) |
| Net borrowing before lease principal | 1,300 |
| Less lease principal | (277) |
| **Owner cash** | **7,615** |

This exactly reproduces the research-stage baseline. SBC remains expensed inside net income.

## Rate, timing and schedule checks

The common hurdle remains correct:

`r = 5.15% + 4.41% = 9.56%`.

- **5.15% fact:** latest available nominal 10-year Treasury par yield, November 13, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- **4.41% fact:** Damodaran’s November 1, 2026 trailing-12-month implied U.S. ERP with adjusted payout. [Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The exact decimal sum is **0.0956**. The model’s annual discount factors and end-of-period timing independently reproduce its uncorrected values.

Period 1 correctly spans the remaining 46/92 of Q4 2026 plus 319/365 of representative FY2027:

| Outcome | Revenue | Operating margin | D&A | Capex | Tax rate | Owner cash |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 44,627.423 | 27.0% | 1,428.078 | 937.176 | 29.0% | 7,361.110 |
| O2 | 43,204.567 | 24.0% | 1,425.751 | 950.500 | 29.0% | 6,333.660 |
| O3 | 45,694.564 | 29.0% | 1,507.921 | 1,142.364 | 29.0% | 7,556.871 |
| O4 | 41,425.998 | 20.0% | 1,449.910 | 1,035.650 | 29.0% | 4,879.024 |

The guide proxy remains €40,700.8 million, versus a €41,080 million annualized Q3 run rate. O3’s higher revenue and O2/O4’s lower margins are conditions defining those outcomes rather than hidden arithmetic changes. SAP’s guide is constant-currency and non-IFRS, while the schedules are nominal and IFRS-like. [SAP Q3 2026 Statement, outlook pp. 3–4 and financial tables pp. 9–15](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm).

Every annual row passed these identities:

- `Owner cash = NI common + D&A − capex − WC investment − other reinvestment + net borrowing`.
- `Closing IC = opening IC + net investment`.
- `Closing debt = opening debt + net borrowing`.
- `Closing operating equity + closing debt = closing IC`.

The maximum reproduced balance-sheet residual was zero at the script’s decimal precision.

## Corrected terminal and valuation results

| ID | P10 revenue | P10 owner cash | Terminal revenue | Terminal owner cash | Reinvestment rate | `g / reinvestment` | Balance-sheet incremental return | Overall terminal ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 83,492.496 | 17,101.578 | 85,997.271 | 17,670.617 | 12.1608% | 24.6694% | 23.9509% | 32.6658% |
| O2 | 60,868.723 | 9,429.178 | 62,390.441 | 9,665.745 | 16.8204% | 14.8629% | 14.5004% | 20.1273% |
| O3 | 107,520.755 | 26,726.024 | 111,283.981 | **27,139.971** | **14.1876%** | **24.6694%** | **23.8352%** | 41.5187% |
| O4 | 34,848.900 | 2,060.392 | 35,371.633 | 2,088.094 | 15.6856% | 9.5629% | 9.4216% | 5.6952% |

O1–O3’s marginal returns above `r` rest only on the ATS operational/data/process switching-cost moat after the correction. O4’s marginal return remains approximately equal to `r`.

| ID | PV periods 1–10 | Terminal value at P10 | PV terminal | Excess assets | Corrected equity value | Corrected per share | Ratios held at P5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 73,975.247 | 269,369.157 | 108,100.482 | 12,838.494 | 194,914.223 | **169.24** | 168.30 |
| O2 | 48,442.418 | 136,908.565 | 54,942.748 | 12,838.494 | 116,223.661 | **100.92** | 99.50 |
| O3 | 96,167.241 | 447,854.307 | 179,728.322 | 12,838.494 | 288,734.057 | **250.71** | 235.67 |
| O4 | 22,723.670 | 25,906.868 | 10,396.680 | 12,838.494 | 45,958.844 | **39.91** | 45.19 |
| **Weighted** |  |  |  |  |  | **153.89** | **150.91** |

The period-5-ratio test confirms O3 remains the outcome most dependent on post-period-5 operating leverage. That is an disclosed outcome assumption rather than an additional correction.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model used the €1,684m December 2025 lease balance despite SAP disclosing €1,735m at June 2026 in H1 Note E.2. Correct debt is €10,285m, operating IC €43,770m and `L` 23.49782956%. Use the latest disclosed lease balance pending September detail. | Confirmed | Yes | Exact: O1 +€0.00 (unrounded +€0.0007); O2 €0.00 (−€0.0025); O3 +€0.01; O4 −€0.01; weighted +€0.00 (unrounded +€0.0005) |
| **R2** | Calculation error | TTM Core Services revenue is €3,953m + €2,884m − €2,985m = €3,852m, not €4,121m. The input was overwritten before use. Correct the baseline input. | Confirmed | Yes | Exact: O1 €0.00; O2 €0.00; O3 €0.00; O4 €0.00; weighted €0.00 |
| **R3** | Calculation error | The 19.50% historical ROIC removed operating cash, omitted lease debt and removed financial assets broader than the excess-asset definition. Consistent 2024–25 average IC is €41,567.5m and 2025 ROIC is 16.50%. Correct the historical benchmark. | Confirmed | Yes | Exact: O1–O4 and weighted €0.00 because ROIC was a comparison, not a schedule input |
| **R4** | Assumption | Business Network transaction volume does not establish active network density, multi-homing resistance, retention, pricing power or profit. SAP describes the intelligence/execution layer as a vision and supplies no separate economics. Reclassify it as contingent/unproven and remove its O3 terminal-return premium. | Confirmed | Yes | Estimate: O1 €0.00; O2 €0.00; O3 **−€3.49**; O4 €0.00; weighted **−€0.63** |
| **R5** | Outside discrepancy | The filed segment name is Applications, Technology & **Support**, not “Services.” Correct nomenclature; assignment of products and switching costs is otherwise unchanged. | Confirmed | No | O1 €0.00; O2 €0.00; O3 €0.00; O4 €0.00; weighted €0.00 |
| **R6** | Assumption | The excess-asset input combines September cash, June liquid securities and December equity investments without an instrument-level roll-forward. September other financial assets total €9,933m, but eligible excess assets cannot be isolated. Obtain a valuation-date instrument ledger before changing the point estimate. | Partly confirmed | No | Direct bound for O1–O4 and weighted: **−€6.61 to +€2.02** before IC/`L` feedback; full effect cannot be computed without asset classification |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Suite migration compounding | €169.24 | **€169.24** |
| O2 — Migration deferral | €100.92 | **€100.92** |
| O3 — AI platform breakout | €254.19 | **€250.71** |
| O4 — Agent disintermediation | €39.92 | **€39.91** |
| **Probability-weighted scenario value** | **€154.52** | **€153.89** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Suite migration compounding | 47% | **€169.24** |
| O2 | Migration deferral | 25% | **€100.92** |
| O3 | AI platform breakout | 18% | **€250.71** |
| O4 | Agent disintermediation | 10% | **€39.91** |
|  | **Probability-weighted scenario value** | **100%** | **€153.89** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 47% → 47% | €169.24 → €169.24 |
| R1 | O2 | 25% → 25% | €100.92 → €100.92 |
| R1 | O3 | 18% → 18% | €254.19 → €254.20 |
| R1 | O4 | 10% → 10% | €39.92 → €39.91 |
| R2 | O1 | 47% → 47% | €169.24 → €169.24 |
| R2 | O2 | 25% → 25% | €100.92 → €100.92 |
| R2 | O3 | 18% → 18% | €254.20 → €254.20 |
| R2 | O4 | 10% → 10% | €39.91 → €39.91 |
| R3 | O1 | 47% → 47% | €169.24 → €169.24 |
| R3 | O2 | 25% → 25% | €100.92 → €100.92 |
| R3 | O3 | 18% → 18% | €254.20 → €254.20 |
| R3 | O4 | 10% → 10% | €39.91 → €39.91 |
| R4 | O3 | 18% → 18% | €254.20 → **€250.71** |