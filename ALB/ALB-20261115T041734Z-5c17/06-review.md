# Albemarle Corporation — Review stage

No errors require correction. The independent recurrence reproduces every post-refute valuation, applied finding and final weighted value. Compare applied no changes, so no schedules changed and none are reprinted.

All sources were re-opened November 14, 2026 at approximately 23:30 CST.

## Independent recomputation

Inputs checked:

- Equity hurdle: 9.56%.
- Diluted shares: 137.136849 million.
- Excess assets: $1,372.772 million − $48.383 million October dividend = **$1,324.389 million**.
- Period-1 preferred dividends: 2 × $41.683 million = **$83.366 million**.
- Additional NCI deduction: zero.
- Probabilities: exactly 1.000000000.

| Outcome | Explicit-period PV | Terminal PV | Excess assets | Recomputed value | Earlier value |
|---|---:|---:|---:|---:|---:|
| O1 | $8,048.623m | $4,414.194m | $1,324.389m | **$100.536117** | $100.54 |
| O2 | 19,950.582 | 16,401.139 | 1,324.389 | **274.733667** | 274.73 |
| O3 | 1,789.312 | 274.108 | 1,324.389 | **24.703853** | 24.70 |
| O4 | 2,508.101 | 1,290.304 | 1,324.389 | **37.355340** | 37.36 |
| O5 | Pre-event owner cash produces $(0.836347) unfloored per share | — | Included once | **$0.000000 after floor** | $0.00 |

O1 and O2 again include eight annual receipts between period 10 and the post-Salar 2044 perpetuity. O3 and O4 use the first post-period-10 owner-cash receipt in their Gordon values. No receipt is duplicated.

## Applied-finding verification

- **R1 confirmed:** Specialties adjusted EBITDA already includes the JBC noncontrolling claim—$(19.913) million in Q3 and $(49.051) million year to date—before arriving at segment adjusted EBITDA. The subsequent consolidated reconciliation does not deduct NCI again. [Albemarle September 2026 Form 10-Q, Note 18, pp. 29–30](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm). Recomputed weighted effect: **+$6.632013 per share**.
- **R2 confirmed:** The filing records the $48.383 million common dividend paid October 1 and preferred dividends payable quarterly through March 1, 2027. [Form 10-Q, balance sheet p. 6 and Notes 9 and 13, pp. 17 and 22–23](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm). Recomputed effect is **−$0.630238** for each solvent outcome and **−$0.623935 weighted**. O5 remains at zero.
- **R3 confirmed:** The Salar quota expires upon exhaustion or January 1, 2044, so ordinary expiry was already part of O1/O2’s terminal treatment and could not also define O4. [Albemarle Salar de Atacama Technical Report Summary, executive summary and §§5 and 19](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex963salardeatacama2025t.htm). Restricting O4 to an earlier or economically effective loss removes the overlap without changing value or probability.
- **Compare stage:** no findings were applied, so no additional change required rechecking.

The existing change log contains R1 for O1–O4, R2 for O1–O5 and R3 for O4, with the correct before-and-after values.

## Final consistency checks

- Probability total: **1.000000000**, within the required \(10^{-9}\).
- Full-precision weighted value: **$120.990738**.
- Weighted value using the displayed cent-rounded outcome values: **$120.991200**.
- Both round to **$120.99**.
- The final JSON parses successfully, has five outcomes, contains exactly `name`, `probability` and `fair_value`, and reproduces the displayed table and $120.99 weighted value.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Disciplined brownfields | 0.47 | **$100.54** |
| O2 | Resource squeeze | 0.24 | **$274.73** |
| O3 | Supply saturation | 0.21 | **$24.70** |
| O4 | License erosion | 0.07 | **$37.36** |
| O5 | Funding break | 0.01 | **$0.00** |

**Weighted fair value: $120.99 per share**

## Ledger

No review-stage errors or new larger problems were found, so no `V` ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name": "Disciplined brownfields", "probability": 0.47, "fair_value": 100.54},
  {"name": "Resource squeeze", "probability": 0.24, "fair_value": 274.73},
  {"name": "Supply saturation", "probability": 0.21, "fair_value": 24.70},
  {"name": "License erosion", "probability": 0.07, "fair_value": 37.36},
  {"name": "Funding break", "probability": 0.01, "fair_value": 0.00}
]
```