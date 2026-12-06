# GIL refutation findings

December 4, 2026. Nominal USD, millions except per-share data. The independent rebuild is in `03-refute-rebuild.ps1`. The consensus bridge and JSON validation are in `03-refute-checks.ps1`.

| ID | Type | Finding | Disposition | Weighted effect |
|---|---|---|---|---:|
| F1 | Assumption | November legal shares combined with observed September dilution give a better current diluted-share proxy than assuming 1.606456 million contingent RSUs vest immediately. | Partly confirmed and applied | +$0.34 |
| F2 | Calculation error | The FY26 adjusted-EBIT stub was blended into an operating-rent and operating-factoring forecast before recasting the stub for both items. | Confirmed and applied | -$0.01 |
| F3 | Assumption | The October 30 term loan repayment was $500 million and the remaining operating sweep is estimated at $35 million. | Partly confirmed and applied | +$0.00 |
| F4 | Calculation error | The ratio-hold sensitivity overwrote the separate P7 trough and P8 recovery margin and capital effects. | Confirmed and applied to sensitivity | +$0.00 |
| F5 | Assumption | Existing paths represent distinct mechanisms supported by the operating and distress record. | Rejected objection | — |
| F6 | Assumption | The integrated network is the source of the whole-company moat where its delivered cost advantage survives. | Rejected objection | — |
| F7 | Assumption | The audit identified trough leverage stress but the disclosed notes and credit agreement do not establish a future refinancing failure. | Rejected objection | — |
| F8 | Assumption | P1 is a fiscal-stub bridge and the largest P5/P10 revenue variance from research size is 5.3%. | Rejected objection | — |
| F9 | Outside discrepancy | Morningstar direct analyst research used approximately 24% medium-term adjusted margins in its October 30 snapshot. | Rejected | — |
| F10 | Outside discrepancy | Simply Wall St automated FCFE estimates use a smooth extrapolation and cannot be reconstructed on the corrected model's capital and discount basis. | Rejected | — |
| F11 | Outside discrepancy | S&P Global one-year target consensus is a future price diagnostic and does not furnish a fair-value cash flow bridge. | Rejected | — |
| F12 | Outside discrepancy | The re-based S&P Global earnings series implies a higher profit conversion in both periods, with unverified accounting-basis differences. | Rejected | — |
| F13 | Outside discrepancy | The Texas OAG Civil Investigative Demand confirms the Hanes retail compliance issue flagged by the Simply Wall St article. | Confirmed and applied as a condition | +$0.00 |
| F14 | Outside discrepancy | Stock Analysis's TTM profit series is total consolidated earnings, while the operating forecast begins with continuing earnings. | Rejected | — |

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| F1 | A | 0.45 -> 0.45 | $45.45 -> $45.84 |
| F1 | B | 0.20 -> 0.20 | $56.68 -> $57.17 |
| F1 | C | 0.15 -> 0.15 | $18.99 -> $19.15 |
| F1 | D | 0.15 -> 0.15 | $34.15 -> $34.44 |
| F2 | A | 0.45 -> 0.45 | $45.84 -> $45.83 |
| F2 | B | 0.20 -> 0.20 | $57.17 -> $57.16 |
| F2 | C | 0.15 -> 0.15 | $19.15 -> $19.14 |
| F2 | D | 0.15 -> 0.15 | $34.44 -> $34.42 |

Five probabilities sum to 1.00. Weighted value recomputed from the two-decimal outcome table is $40.0895. The final JSON is in `03-refute-validated-outcomes.json`.
