# JFrog Ltd. (NASDAQ: FROG) — review stage

**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share amounts.

## Conclusion

The corrected outcome calculations pass. One presentation error required fixing: the displayed two-decimal outcome values produce a probability-weighted value of **$25.5445, which rounds to $25.54**, not the previously reported $25.55.

The underlying unrounded calculations remain unchanged. No outcome value, probability, schedule or sensitivity was altered.

## Recalculation of changed outcomes

Refute’s operating-lease correction affected IDs 1–4. An independent rebuild without importing the refute calculation reproduced each value to six decimals:

| ID | Refute value | Review recomputation | Difference |
|---:|---:|---:|---:|
| 1 | $41.134208 | $41.134208 | $0.000000 |
| 2 | $23.999226 | $23.999226 | $0.000000 |
| 3 | $8.568237 | $8.568237 | $0.000000 |
| 4 | $6.069048 | $6.069048 | $0.000000 |
| 5 | $0.000000 | $0.000000 | $0.000000 |

The repeated discount factors were **0.914746 for period 1** and **0.410208 for period 10**. Terminal calculations also reproduced:

| ID | PV explicit cash flow | Period-11 NOPAT | Period-11 investment | Terminal value | PV terminal |
|---:|---:|---:|---:|---:|---:|
| 1 | $1,526.018 | $552.517 | $92.086 | $7,285.294 | $2,988.483 |
| 2 | $799.008 | $293.577 | $62.909 | $3,649.799 | $1,497.176 |
| 3 | $(44.195) | $77.854 | $25.060 | $835.340 | $342.663 |
| 4 | $(275.655) | $56.931 | $18.325 | $610.847 | $250.574 |

No schedule changed, so none is reprinted.

## Applied-finding verification

JFrog’s cash-flow statement reports **$7.409 million of non-cash operating lease expense** and a **$5.063 million reduction in operating lease liabilities**, producing a $2.346 million cash-flow reconciliation. Note 9 reports $6.715 million of operating-lease cash payments and $107.288 million of ROU assets received for new liabilities. [JFrog, Form 10-Q for September 30, 2026, cash-flow statement p. 8 and Note 9 pp. 16–17](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), retrieved 2026-11-24.

The balance-sheet cross-check gives a $2.330 million cash benefit:

- December 2025 net lease asset: `$12.063 − $12.456 = $(0.393) million`.
- September 2026 net lease asset: `$109.291 − $112.014 = $(2.723) million`.
- Change in net lease asset: `$(2.330) million`.

The $0.016 million difference from the cash-flow reconciliation is immaterial. Independently removing and restoring the correction reproduced its weighted effect:

> Before correction: **$25.536127687**  
> After correction: **$25.545591528**  
> Effect: **+$0.009463841 per share**

The source, formula and reported effect therefore pass review.

## Final-table checks

- Probabilities sum to **1.0000000000**, within `1e-9`.
- Every probability is an exact 0.05 step.
- All five outcomes have an ID, name, probability and value.
- Refute’s change log contains IDs 1–4 for its applied lease finding; Compare applied no findings.
- The JSON parses, contains exactly `name`, `probability` and `fair_value`, and matches the outcome table.
- Using the required displayed values:  
  `0.40×41.13 + 0.30×24.00 + 0.15×8.57 + 0.10×6.07 + 0.05×0.00 = 25.5445`, which rounds to **$25.54**.
- The independent calculations are reproducible in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261124T210008Z-f166/workings/06-review-recompute.ps1).

## Required tables

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Platform Control Plane | 0.40 | $41.13 |
| 2 | Durable Specialist | 0.30 | $24.00 |
| 3 | Suite Displacement | 0.15 | $8.57 |
| 4 | Trust Fracture | 0.10 | $6.07 |
| 5 | Capital Reset | 0.05 | $0.00 |

**Weighted fair value: $25.54 per share**

| Findings: ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare reported $25.55, but its displayed outcome table computes to `25.5445`, which rounds to $25.54. | Confirmed — applied | $(0.01) |

| Change log: Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

| Sensitivities: ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Platform Control Plane", "probability": 0.40, "fair_value": 41.13},
  {"name": "Durable Specialist", "probability": 0.30, "fair_value": 24.00},
  {"name": "Suite Displacement", "probability": 0.15, "fair_value": 8.57},
  {"name": "Trust Fracture", "probability": 0.10, "fair_value": 6.07},
  {"name": "Capital Reset", "probability": 0.05, "fair_value": 0.00}
]
```