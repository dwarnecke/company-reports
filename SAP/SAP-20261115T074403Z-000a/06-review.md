# SAP SE — Review Stage

The corrected model passes the final review. Every outcome reproduces the value left by Refute and Compare to within €0.000001 per share. No schedule, probability, outcome, or valuation requires correction.

Calculations reproduce in [06-review-recompute.ps1](</C:/Users/Dylan/projects/company-reports/SAP/SAP-20261115T074403Z-000a/workings/06-review-recompute.ps1>). Primary sources were re-opened on **2026-11-15 between 03:12 and 03:17 CST**.

## Baseline and constants

€ millions except per-share amounts.

| Input | Final amount | Classification |
|---|---:|---|
| TTM revenue | 39,387 | Derived: 36,800 + 29,703 − 27,116 |
| TTM net income attributable to owners | 8,040 | Derived: 7,161 + 6,360 − 5,481 |
| TTM D&A | 1,279 | Derived |
| TTM capex | 701 | Derived |
| TTM working-capital investment | 195 | Derived |
| TTM acquisitions | 1,831 | Derived |
| TTM net borrowing, including leases | 1,023 | Derived |
| TTM owner cash | 7,615 | Derived |
| Diluted shares | 1,151.677 million | Model input |
| Excess assets | 12,838.494115 | Model input; subject to Refute finding R6 |
| Debt, including lease liabilities | 10,285 | Derived: 8,550 + 1,735 |
| Opening operating invested capital | 43,770 | Derived |
| Lender share, `L` | 23.49782956% | Derived |
| Equity hurdle, `r` | 9.56% | Derived: 5.15% + 4.41% |
| Valuation date | 2026-11-15 | Sourced from shell |

The TTM income, cash-flow and segment inputs remain supported by SAP’s reported FY2025 and nine-month 2026/2025 figures. [SAP SE, 2025 Form 20-F, consolidated statements pp. F-5–F-9 and Note C.2 pp. F-35–F-37](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [SAP SE, Q3 2026 Quarterly Statement, financial statements pp. 9–11 and segment reporting p. 18](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

## Independent outcome recomputation

Period 1 again uses `46/92` of implied Q4 2026 plus `319/365` of representative FY2027. Cash is received at each period end, and discount factors were rebuilt through repeated decimal multiplication.

| ID | Earlier value | Recomputed value | Difference | PV periods 1–10 | Terminal value at P10 | PV terminal | Equity value | Terminal return on new capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 170.518294 | 170.518294 | +0.000000214 | 74,567.586 | 271,550.602 | 108,975.917 | 196,381.998 | 24.669396% |
| O2 | 100.916890 | 100.916890 | −0.000000442 | 48,442.418 | 136,908.565 | 54,942.748 | 116,223.661 | 14.862897% |
| O3 | 250.707496 | 250.707496 | −0.000000065 | 96,167.241 | 447,854.307 | 179,728.322 | 288,734.057 | 24.669396% |
| O4 | 39.906018 | 39.906018 | +0.000000407 | 22,723.670 | 25,906.868 | 10,396.680 | 45,958.844 | 9.562889% |

The sub-millionth differences reflect comparison with earlier values printed to six decimals, not model discrepancies. Every annual owner-cash bridge, invested-capital roll-forward and balance-sheet identity passed. Because Review changed no schedule, no replacement schedule is reprinted.

## Applied-finding checks

- **R1 — lease liabilities:** SAP disclosed €281 million current plus €1,454 million non-current lease liabilities at June 30, 2026, totaling €1,735 million, versus €1,684 million at December 2025. The corrected debt and `L` therefore remain supported. [SAP SE, Half-Year Report 2026, Note E.2 “Liquidity,” p. 39](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm). The isolated effects reproduce: O1 +€0.000671949, O2 −€0.002493489, O3 +€0.010371366, O4 −€0.010462225, and weighted +€0.000513067.

- **R2 — Core Services baseline:** `€3,953m + €2,884m − €2,985m = €3,852m` reproduces. [SAP SE, 2025 Form 20-F, Note C.2, pp. F-35–F-37](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [SAP SE, Q3 2026 Quarterly Statement, H.3, p. 18](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf). It remains overwritten by each outcome’s period-1 Core Services share and therefore has exactly zero valuation effect.

- **R3 — historical ROIC:** The corrected 2024–25 operating-invested-capital construction and €9,617 million 2025 operating profit reproduce the 16.50% historical benchmark. [SAP SE, 2025 Form 20-F, consolidated balance sheet pp. F-6–F-7 and Notes D.5, D.6, E.3 and F.1](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [SAP SE, 2024 Form 20-F, corresponding notes](https://www.sec.gov/Archives/edgar/data/1000184/000110465925017815/sap-20241224x20f.htm). It remains a comparison rather than a DCF input, so its value effect is zero.

- **R4 — Business Network:** SAP reports more than US$8 trillion in annual commerce and 940 million transactions, but describes the proposed intelligence and execution layer as a “vision.” It still supplies no separate retention, multi-homing, pricing or profitability evidence. [SAP, “Business Networks Harness Agentic AI,” November 3, 2026, transaction-volume and vision paragraphs](https://news.sap.com/2026/11/business-networks-harness-agentic-ai-collaboration-operational-resilience/). Capping O3’s terminal return at the supported O1 switching-cost return reproduces **−€3.492101023** for O3 and **−€0.628578184** weighted.

- **C1 — 2027 acceleration:** SAP states that constant-currency total-revenue growth should accelerate in 2027 after growth similar to 2025’s 10.6% in 2026. [SAP SE, Q3 2026 Quarterly Statement, “Financial Outlook,” p. 4](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf). The selected 11.0% O1 driver remains a labeled judgment—the model grid’s smallest whole-percentage acceleration. Its effect reproduces exactly: O1 **€169.243827 → €170.518294**, or **+€1.274467074**; weighted **+€0.598999525**.

The saved change logs contain R1 for O1–O4, zero-value R2 and R3 corrections, R4 for O3, and C1 for O1, each with before-and-after values. No changed outcome is missing.

## Probability, weighting and JSON checks

Probabilities sum to exactly:

`0.47 + 0.25 + 0.18 + 0.10 = 1.00`.

The weighted calculation is:

`0.47 × 170.518294 + 0.25 × 100.916890 + 0.18 × 250.707496 + 0.10 × 39.906018 = 154.490771779`.

The JSON parses successfully, contains exactly `name`, `probability`, and `fair_value` for each outcome, and matches the rounded outcome table.

The earlier excess-asset timing limitation remains: the €12,838.494115 million input is not synchronized to a single instrument-level valuation date. This was already recorded as unapplied Refute finding R6 and is not a new Review finding.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Suite migration compounding | 47% | €170.52 |
| O2 | Migration deferral | 25% | €100.92 |
| O3 | AI platform breakout | 18% | €250.71 |
| O4 | Agent disintermediation | 10% | €39.91 |

**Weighted fair value: €154.49 per share**

## Ledger

Nothing needs fixing. No Review-stage ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name": "Suite migration compounding", "probability": 0.47, "fair_value": 170.52},
  {"name": "Migration deferral", "probability": 0.25, "fair_value": 100.92},
  {"name": "AI platform breakout", "probability": 0.18, "fair_value": 250.71},
  {"name": "Agent disintermediation", "probability": 0.10, "fair_value": 39.91}
]
```