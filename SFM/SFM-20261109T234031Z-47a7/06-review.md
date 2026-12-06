# Sprouts Farmers Market — Review Stage

The final outcome values, probabilities, discounting and rounded JSON all recompute correctly. No small arithmetic or transcription error required correction, so no schedule is reprinted.

One larger assumption problem remains unapplied: R2 correctly identified omitted prevaluation cash, but estimated the 43-day stub using Q3 annualized earnings despite lower, already-recorded Q4 EPS guidance. Its possible effect is reported as V1 and is not combined into another weighted value.

## Independent recomputation

The review rebuilt O1–O3 from their transaction, ticket, unit-growth, margin, D&A, capex, working-capital and financing drivers. It independently repeated decimal discount factors through P10, giving:

\[
1.0929^{10}=2.431108040103
\]

| Outcome | Explicit PV | Terminal PV | Valuation-date excess assets | Review value | Earlier corrected value | Difference |
|---|---:|---:|---:|---:|---:|---:|
| O1 Engagement Flywheel | $3,717.214163m | $6,002.428072m | $31.660526m | $105.111954449 | $105.111954449 | $0.000000000 |
| O2 Price Repair | 2,493.886561 | 3,248.974808 | 31.660526 | 62.245147887 | 62.245147887 | 0.000000000 |
| O3 Expansion Retrenchment | 1,032.065364 | 914.869224 | 31.660526 | 21.327816859 | 21.327816859 | 0.000000000 |
| O4 Financing Failure | Valued on the restructuring mechanism | — | — | 0.000000000 | 0.000000000 | 0.000000000 |

All operating balance sheets balance to decimal precision. P1 revenue also reproduces at $9,741.294942 million for O1, $9,546.274710 million for O2, $9,234.242339 million for O3 and $9,000.218060 million for O4.

## Applied-finding audit

- **R1:** Filed equity, finance obligations, operating-lease assets and operating-lease liabilities reproduce corrected invested capital of $1,872.787 million and `L = 7.106307338%`. Its exact weighted effect is negative $0.129450319 per share. [SFM Q3 2026 Form 10-Q, balance sheet p. 4 and Note 4 pp. 10–13, retrieved 2026-11-09 19:01 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

- **R2:** The filing confirms the $30 million post-quarter repurchase. The calculated Q3-run-rate stub owner cash is $32.996526 million, producing $31.660526 million of estimated excess assets and an exact $0.032300367 increase for each solvent outcome. Its weighted effect is $0.031654360. The earnings assumption underlying that amount is challenged in V1. [SFM Q3 2026 Form 10-Q, Note 7 and liquidity discussion, lines 646–648 and 1327–1329](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

- **R3:** Filed components reproduce TTM working-capital investment of exactly $48.016 million and pre-lease owner cash of $270.321 million. [SFM 2025 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm); [SFM Q3 2026 Form 10-Q, cash-flow statement pp. 6–7](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

- **R4:** Lease-asset amortization and lease-liability changes reproduce the $14.493 million TTM cash-timing adjustment and cash-rent owner cash of $284.814 million. Same sources and cash-flow tables as R3.

- **R5:** Filed ROIC inputs reproduce 27.984715% using after-rent NOPAT and lease-excluded invested capital, 16.090110% using the company’s lease-adjusted method, and the rejected mixed-basis 33.711140%. [SFM Q3 2026 Form 10-Q, ROIC table pp. 30–31](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

- **R6:** The filing explicitly describes reported D&A as excluding depreciation already included in cost of sales. The residual operating-cost relabeling was therefore correct and does not alter arithmetic. [SFM Q3 2026 Form 10-Q, MD&A p. 23](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

The R1 and R2 change-log sequences reproduce for every outcome. R3–R6 changed baseline presentation or labels but not outcome values. Compare applied no findings.

## Final integrity checks

- Probabilities sum to exactly **1.000000000000**.
- IDs are unique and every outcome has a name, probability and value.
- The unchanged assignment order—O4, then O3, then O1, with O2 residual—assigns all eight Boolean combinations of failure, retrenchment and flywheel conditions to exactly one outcome.
- Unrounded weighted value is **$58.116753554019**.
- The JSON parses, contains numeric probabilities and fair values, has four unique IDs and matches the cent-rounded table.
- Weighting the cent-rounded JSON values produces $58.1194, which also rounds to **$58.12**.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Engagement Flywheel | 0.20 | $105.11 |
| O2 | Price Repair | 0.50 | $62.25 |
| O3 | Expansion Retrenchment | 0.28 | $21.33 |
| O4 | Financing Failure | 0.02 | $0.00 |

**Weighted fair value: $58.12 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Assumption | R2’s omission finding is valid, but its $53.388m stub NI annualizes Q3. The recorded company guidance for the 13-week Q4 was $0.47–$0.51 EPS, excluding the separately guided 53rd week. At fixed run shares and a 43/91-day allocation, this implies $20.603m–$22.357m stub NI and $0.212m–$1.965m owner cash, versus R2’s $32.997m. Daily prorating is itself a judgment and actual stub cash was not filed, so this is not a small mechanical correction. [SFM Q3 2026 earnings presentation, slide 10](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000059/sfm-ex992.htm) | Partly confirmed: omitted stub cash is confirmed; R2’s amount is unsupported and conflicts with the more relevant guidance, but the exact replacement remains unresolved. | No | O1/O2/O3 **−$0.3534 to −$0.3345 estimate**; O4 $0; weighted **−$0.3463 to −$0.3278 estimate**. Not combined into another weighted value. |

```json
[
  {
    "id": "O1",
    "name": "Engagement Flywheel",
    "description": "Pricing stabilizes traffic and attributable engagement and supply-chain gains sustain high-return store growth.",
    "probability": 0.20,
    "fair_value": 105.11
  },
  {
    "id": "O2",
    "name": "Price Repair",
    "description": "Pricing repairs traffic without a new customer moat, leaving store openings as the main growth driver at lower owner-cash margins.",
    "probability": 0.50,
    "fair_value": 62.25
  },
  {
    "id": "O3",
    "name": "Expansion Retrenchment",
    "description": "Traffic weakness spreads to store cohorts, forcing curtailed openings, closures or impairments while the company remains solvent.",
    "probability": 0.28,
    "fair_value": 21.33
  },
  {
    "id": "O4",
    "name": "Financing Failure",
    "description": "Persistent negative owner cash or a severe shock exhausts ordinary financing and leads to coercive restructuring, bankruptcy or liquidation.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```