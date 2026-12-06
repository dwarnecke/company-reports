# Fiserv final review

No valuation, probability, schedule or transcription error required correction. The independently rebuilt post-refutation model reproduces every outcome and the **$101.27** weighted value.

Sources were reopened November 12, 2026, between 19:27 and 19:31 CST. No schedules are reprinted because none changed.

## Recalculation checks

| Outcome | Earlier exact value | Review recomputation | PV explicit cash | PV terminal | Balance error |
|---|---:|---:|---:|---:|---:|
| O1 Converged renewal | $139.568167 | $139.568167 | $34,220.884m | $40,287.264m | $0 |
| O2 Core-led recovery | $102.074704 | $102.074704 | $27,393.468m | $27,098.880m | $0 |
| O3 Commerce-led recovery | $99.879504 | $99.879504 | $28,667.625m | $24,652.821m | $0 |
| O4 Dual erosion | $42.430283 | $42.430283 | $14,356.339m | $8,294.971m | $0 |
| O5 Balance-sheet break | $0.000000 | $0.000000 | — | — | — |

O5’s independently recomputed unfloored value is **−$11.064015 per share**; the common-equity floor continues to produce $0.

The review also confirmed:

- Every cash flow is discounted at the period end from November 12, 2026.
- Periods 1–10 end November 12, 2027 through November 12, 2036.
- `r = 9.51%` throughout.
- Opening financing debt is $26,422 million.
- Opening invested capital is $47,506 million.
- `L = 55.61823770%`.
- Every O1–O4 operating balance sheet balances exactly.
- The probability sum is exactly **1.00**.

## Applied-finding verification

### R1 — advance reinvestment

The reopened 10-Q confirms:

- Net merchant advances of $350 million and settlement-anticipation advances of $1,004 million at September 30, 2026.
- Corresponding December 2025 balances of $564 million and $1,223 million.
- $641 million and $762 million of foreign lines primarily funding settlement advances.
- Merchant advances generally collect within six to twelve months; most settlement advances collect within 30 days.
- $293 million of merchant receivables was sold during the first nine months of 2026.

[Fiserv Q3 2026 Form 10-Q, Note 1, pp. 6–8, lines 404–438; Note 10, pp. 22–24, lines 979–988](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

The derived owner-funded balances reproduce:

\[
350+1{,}004-641=713
\]

\[
564+1{,}223-762=1{,}025
\]

The selected asset ratio is **6.97811436% of FY2026 Merchant revenue**. R1’s sequential effects reproduce:

| Outcome | R1 effect |
|---|---:|
| O1 | +$9.199454 |
| O2 | +$6.060798 |
| O3 | +$5.566576 |
| O4 | +$2.239432 |
| O5 | $0.000000 |
| **Weighted** | **+$6.221056** |

The source supports treating advances as a rolling operating asset rather than a recurring percentage-of-total-revenue expense.

### R2 — excess assets

The reopened filing reports $193 million available cash and $352 million unavailable cash. Unavailable cash relates to settlement advances, regulated entities, cash in transit and joint ventures unable to fund outside operations without approval. [Fiserv Q3 2026 Form 10-Q, “Cash and Cash Equivalents,” p. 52, lines 2044–2054](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Because $193 million is below the stated $500 million operating minimum, excess assets remain zero. R2’s effects reproduce:

| Outcome | R2 effect |
|---|---:|
| O1 | −$0.084273 |
| O2 | −$0.084019 |
| O3 | −$0.084425 |
| O4 | −$0.083606 |
| O5 | $0.000000 after floor |
| **Weighted** | **−$0.082438** |

### R3 — O3 terminal growth

The review independently solved O3’s terminal-growth constraint:

- Selected `g`: **0.5365201613%**
- Flow return on new capital: **9.51000000%**
- Incremental NOPAT/invested-capital return: **9.45924922%**
- Equity hurdle: **9.5100%**

The resulting R3 effect reproduces as **−$6.096450 for O3** and **−$1.341219 weighted**.

The filing continues to state that Fiserv does not evaluate or allocate reportable-segment resources using asset data, so no segment-capital evidence supports a higher O3 terminal return. [Fiserv 2025 Form 10-K, Note 20, p. 91, line 3182](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

The known O1/O2 terminal-return limitation remains the previously recorded, unapplied R5 finding; it is not duplicated as a new review finding.

## Table, change-log and JSON checks

- Each outcome has an ID, unique name, unconditional probability and per-share value.
- R1, R2 and R3 appear in the refute change log with the correct before-and-after values.
- Compare adopted no discrepancies, so it correctly added no change-log rows.
- Exact weighted value is **$101.272454**.
- Weighting the rounded outcome-table values also produces **$101.2724**, which rounds to **$101.27**.
- The final JSON parses as a five-object bare array.
- Every JSON object has exactly `name`, `probability` and `fair_value`.
- JSON probabilities sum to 1.00 and its values match the table to the cent.

The reproducible review is in [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/FISV/FISV-20261113T000702Z-8199/workings/06-review-final.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged renewal | 38% | $139.57 |
| O2 | Core-led recovery | 17% | $102.07 |
| O3 | Commerce-led recovery | 22% | $99.88 |
| O4 | Dual erosion | 21% | $42.43 |
| O5 | Balance-sheet break | 2% | $0.00 |

**Weighted fair value: $101.27**

## Ledger

No review-stage errors or unsupported applied changes were found, so no ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name": "Converged renewal", "probability": 0.38, "fair_value": 139.57},
  {"name": "Core-led recovery", "probability": 0.17, "fair_value": 102.07},
  {"name": "Commerce-led recovery", "probability": 0.22, "fair_value": 99.88},
  {"name": "Dual erosion", "probability": 0.21, "fair_value": 42.43},
  {"name": "Balance-sheet break", "probability": 0.02, "fair_value": 0.00}
]
```