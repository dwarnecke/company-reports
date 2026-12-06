# Refute tables

Valuation date 2026-12-04. USD millions except per share. Inputs, annual balances, valuation bridges and final schema are in the three 03-refute PowerShell scripts and the CSVs they produce.

| Finding | Type | Disposition | Weighted effect |
|---|---|---|---:|
| F1 | Calculation error | Confirmed and applied | −$0.01 |
| F2 | Assumption (opening cash cutoff) | Confirmed and applied | −$0.20 |
| F3 | Assumption (cycle and terminal fade) | Partly confirmed and applied | −$0.93 |
| F4 | Assumption (moat and R) | Rejected | $0.00 |
| F5 | Assumption (outcome definitions and weights) | Rejected | $0.00 |
| F6 | Outside discrepancy (Argus, reported sell-side) | Rejected | $0.00 |
| F7 | Outside discrepancy (December consensus panel) | Rejected | $0.00 |
| F8 | Outside discrepancy (November panel) | Rejected | $0.00 |
| F9 | Outside discrepancy (Investing.com quarter label) | Rejected | $0.00 |

| Outcome | Modeled | Independent pre-correction value |
|---|---:|---:|
| A | $35.92 | $35.92 |
| B | $54.74 | $54.74 |
| C | $5.85 | $5.85 |
| D | $0.00 | $0.00 |

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Dec. 3 rebased | 500.18 | 36.97 | 3.04 |
| P1 | Weighted model | 482.51 | 23.39 | 1.92 |
| P1 | A | 488.10 | 27.29 | 2.24 |
| P2 | Dec. 3 rebased | Not computable | Not computable | Not computable |
| P2 | Nov. 24 rebased, stale | 620.98 | 59.96 | 4.93 |
| P2 | Weighted model | 503.75 | 29.74 | 2.44 |
| P2 | A | 516.98 | 35.43 | 2.91 |

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1, Dec. 3 | +9.68 | Not computable | +0.68 | Not computable separately; combined residual +9.00 |
| P2, Dec. 3 | Not computable | Not computable | Not computable | Not computable |
| P2, Nov. 24 | +24.53 | Not computable | +7.13 | Not computable separately; combined residual +17.40 |

| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Hold P7 ratios |
|---|---:|---:|---:|---:|
| A | 40.71 | 30.17 | 34.69 | 34.69 |
| B | 63.81 | 45.35 | 53.24 | 49.50 |
| C | 5.70 | 4.53 | 5.05 | 4.93 |

| ID | Name | Probability | Per-share fair value |
|---|---|---:|---:|
| A | Durable Workshops | 0.55 | $34.69 |
| B | Partner Breakout | 0.20 | $53.24 |
| C | Occasion Erosion | 0.20 | $5.05 |
| D | Financial Restructuring | 0.05 | $0.00 |

Weighted value from printed rows = 30.7375, or $30.74. Weights sum to 1 exactly.

| Finding | ID | Probability before and after | Value before and after |
|---|---|---|---|
| F2 | A | 0.55 → 0.55 | $35.92 → $35.71 |
| F2 | B | 0.20 → 0.20 | $54.74 → $54.53 |
| F2 | C | 0.20 → 0.20 | $5.85 → $5.64 |
| F3 | A | 0.55 → 0.55 | $35.71 → $34.69 |
| F3 | B | 0.20 → 0.20 | $54.53 → $53.24 |
| F3 | C | 0.20 → 0.20 | $5.64 → $5.05 |
