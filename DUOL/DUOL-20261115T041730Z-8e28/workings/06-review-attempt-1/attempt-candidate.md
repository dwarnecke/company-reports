# DUOL final review

No errors require correction. A second implementation reproduced every period, terminal value and per-share result exactly. Because no value changed, no schedules are reprinted and no review-stage ledger rows are added.

The reproducible check is in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261115T041730Z-8e28/workings/06-review-final-check.ps1).

## Recalculation

| ID | Explicit cash PV | Terminal-value PV | Equity value | Unrounded per share | Reported per share |
|---|---:|---:|---:|---:|---:|
| O1 | 2,866.759867 | 3,797.213373 | 7,891.270240 | 155.339965 | **$155.34** |
| O2 | 1,946.851618 | 2,305.498358 | 5,479.646976 | 107.867066 | **$107.87** |
| O3 | 750.052518 | 791.648574 | 2,768.998093 | 54.507836 | **$54.51** |
| O4 | (303.209125) | 99.409954 | 1,023.497828 | 20.147595 | **$20.15** |

The second calculation also matched all 40 annual revenue, owner-cash and discounted-cash entries.

## Applied-finding checks

- **R1—terminal RONIC:** The 10-K supports a current brand benefit but also reports low switching costs, recurring entry, low barriers and required brand investment. It does not support precise perpetual 15%/13% whole-company RONIC. Retaining terminal `RONIC = r = 9.56%` is consistent with the applied finding. [FY2025 Form 10-K, Business pp. 10–12 and Risk Factors pp. 15–17, 25–26](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), rechecked 2026-11-14 23:40 CST.
- **R2—current tax:** The filing reports $136.485 million pretax income, $32.702 million tax provision and $23.727 million deferred-tax expense. Therefore current provision is `$32.702 − $23.727 = $8.975 million`, or `6.575814%` of pretax income. The correction and its effects reproduce. [Q3 2026 Form 10-Q, statements of operations and cash flows pp. 8–10, Note 8 p. 19](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).
- **R3—buybacks:** Repurchases increased from $76.7 million through September 30 to $82.0 million through October 30. The $5.3 million reduction produces corrected excess assets of $1,227.297 million and exactly `−$0.1043307` per outcome share. [Q3 2026 Form 10-Q, Note 9 pp. 20–21](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm); [Q3 shareholder letter, p. 9](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm).
- **R4—schedule label:** The schedules contain operating cash, working capital, fixed assets, goodwill and DTA, but not complete liabilities and equity. “Operating invested-capital roll-forward” remains the correct label.
- **C7—litigation:** Note 13 confirms the securities class action, unspecified damages and no recorded accrual. Treating it as an unquantified cross-cutting risk without changing value remains supported. [Q3 2026 Form 10-Q, Note 13 p. 22](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

## Integrity checks

- Probability sum: `0.25 + 0.50 + 0.20 + 0.05 = 1.00`.
- Unrounded weighted value: **$104.6774716110**.
- Weighted value from displayed cents: `25%×155.34 + 50%×107.87 + 20%×54.51 + 5%×20.15 = $104.6775`.
- Both round to **$104.68**.
- Every changed outcome appears in the Refute change log; Compare’s applied C7 finding records unchanged probabilities and values.
- The final JSON parses as four objects, has exactly `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform expansion | 25% | **$155.34** |
| O2 | Language flywheel | 50% | **$107.87** |
| O3 | Free-user ceiling | 20% | **$54.51** |
| O4 | AI displacement | 5% | **$20.15** |

**Weighted fair value: $104.68**

**Ledger:** No review-stage rows; nothing required fixing and no larger unsupported problem was identified.

```json
[
  {"name":"Platform expansion","probability":0.25,"fair_value":155.34},
  {"name":"Language flywheel","probability":0.50,"fair_value":107.87},
  {"name":"Free-user ceiling","probability":0.20,"fair_value":54.51},
  {"name":"AI displacement","probability":0.05,"fair_value":20.15}
]
```