# ADBE Review

All monetary amounts are USD millions except per-share values. `S` denotes a sourced fact, `D` a derived amount, and `J` a judgment.

No review-stage correction was required. The independently rebuilt valuations match the refute-stage values to the cent, probabilities total exactly 1.0000, and the weighted value recomputes to **$367.49 D**. Compare made no subsequent model changes.

## Recalculation scope

- The refute findings did not alter the trailing baseline, so no baseline line required recomputation.
- Period 1 remains the twelve months ending November 12, 2027, comprising 15/91 of guided Q4 FY2026 and 350/365 of FY2027. Period 10 ends November 12, 2036.
- Every annual owner-cash flow, operating balance, debt balance and discount factor was independently rolled forward using `r = 9.51%`.
- The terminal value was independently rolled forward numerically for 1,000 years rather than reusing the corrected terminal formula.
- The calculation uses 389.7 million diluted shares and adds $3,299 of excess assets once.
- All calculations reproduce from [06-review-final-audit.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261113T000648Z-66b8/workings/06-review-final-audit.ps1).

## Valuation recomputation

| Outcome | Explicit-period PV D | Terminal PV D | Excess assets S/D | Equity value D | Earlier corrected value | Review recomputation |
|---|---:|---:|---:|---:|---:|---:|
| W1 Agent Platform | $83,602.17 | $114,553.84 | $3,299.00 | $201,455.00 | $516.95 | **$516.95** |
| W2 Core Compounding | 68,370.96 | 75,442.91 | 3,299.00 | 147,112.87 | 377.50 | **377.50** |
| W3 Enterprise Refuge | 51,749.50 | 45,266.74 | 3,299.00 | 100,315.25 | 257.42 | **257.42** |
| W4 Interface Displacement | 31,932.65 | 14,311.06 | 3,299.00 | 49,542.71 | 127.13 | **127.13** |

No Review change was made, so there is no changed schedule to reprint.

## Applied-finding checks

| Finding | Independent result | Review conclusion |
|---|---|---|
| R1 terminal financing transient | W1 −$2.19; W2 −$2.08; W3 −$0.72; W4 $0.00; weighted −$1.63 D | Reproduced |
| R2 operating-cash interest | +$1.55 per share for every outcome; weighted +$1.55 estimate | Reproduced |
| R3 RONIC correction | W1 44.55%; W2 30.13%; W3 29.84%; W4 0%; historical ROIC 52.48% D | Reproduced; no value effect |
| R4 moat reclassification | Adobe has one operating and reportable segment S | Source confirmed; no value effect |
| R6 pre-fade sensitivities | W2 terminal net borrowing −$50.87 and W4 −$163.09 D | Reproduced; withdrawal remains correct |

For R2, Adobe reported $171 of nine-month interest income and cash plus investments of $6,595 at FY2025 and $5,639 at Q3 FY2026. These inputs reproduce the 3.73% estimated yield and $74.55 annual pretax income on the $2,000 operating-cash reserve. [Adobe, Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), consolidated balance sheets and Note 15, pp. 6 and 24–25; re-opened November 12, 2026, 19:27 CT.

The same filing confirms that Adobe combined its former segments into one operating and reportable segment in Q1 FY2026, supporting R4’s whole-company classification. [Adobe, Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), Note 15, pp. 24–25; re-opened November 12, 2026, 19:27 CT.

R3’s historical inputs were reconfirmed against Adobe’s consolidated balance sheets, income statements and tax note. [Adobe, FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm), pp. 47–48 and Note 18, p. 83; re-opened November 12, 2026, 19:27 CT.

Every value-changing outcome appears in the refute change log with its before-and-after value. The sequential weighted values also reproduce: $367.57 before R1, $365.94 after R1 and $367.49 after R2. R3, R4 and R6 correctly record unchanged base values.

The previously disclosed unresolved issues remain: the absence of separate Experience economics for W3, the 76-day gap between the latest balance sheet and valuation date, and the judgmental $2,000 operating-cash reserve. These are existing R5, R7 and R8 ledger findings, not new Review findings, and are not duplicated below.

The final JSON parsed successfully and contains exactly four ordered objects with only `name`, `probability` and `fair_value`. It matches the outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Agent Platform | 28% | **$516.95** |
| W2 | Core Compounding | 42% | **$377.50** |
| W3 | Enterprise Refuge | 20% | **$257.42** |
| W4 | Interface Displacement | 10% | **$127.13** |

**Weighted fair value: $367.49**

**Ledger:** No Review-stage errors or unsupported applied changes were found; no V rows were added.

```json
[
  {"name": "Agent Platform", "probability": 0.28, "fair_value": 516.95},
  {"name": "Core Compounding", "probability": 0.42, "fair_value": 377.50},
  {"name": "Enterprise Refuge", "probability": 0.20, "fair_value": 257.42},
  {"name": "Interface Displacement", "probability": 0.10, "fair_value": 127.13}
]
```