# Moderna, Inc. — Review stage

The final review found no model, outcome-table, change-log, or JSON errors requiring correction. All five outcomes recompute to the refute-stage values, and the compare-stage correction was narrative-only.

Figures are USD millions except per-share amounts.

## Independent recomputation

| Outcome | Explicit/pre-event PV | Terminal PV | Unfloored per share | Earlier value | Recomputed value |
|---|---:|---:|---:|---:|---:|
| O1 Oncology Platform | 2,592.0569 | 13,634.8157 | 47.134584 | $47.13 | **$47.13** |
| O2 Melanoma Franchise | (1,782.3229) | 4,346.1759 | 15.257892 | $15.26 | **$15.26** |
| O3 Vaccine Pivot | (2,928.0053) | 1,216.8166 | 5.283948 | $5.28 | **$5.28** |
| O4 Funded Retrenchment | (6,633.3016) | (569.5165) | (7.528371) | $0.00 | **$0.00** |
| O5 Capital Restructuring | (4,745.2375) | 0 | (1.794680) | $0.00 | **$0.00** |

The equity floor continues to bind for O4 and O5. No schedules changed, so none are reprinted.

## Applied-change audit

- **R1:** Balance-sheet debt rechecks to \(591+2{,}958+27=\$3{,}576\) million. Invested capital is $6,437 million and \(L=55.5538294236\%\). The filing confirms the $591 million term-loan carrying amount, $2.958 billion convertible carrying amount and $27 million finance-lease liability. [Moderna Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), Notes 10–11, pages 24–27.

- **R2:** The filing confirms the facility’s 9.23% September rate and the convertible’s 0% regular coupon, supporting separate instrument treatment. The weighted effect reproduces at **−$0.0178857** for R1 and **−$0.0085092** for R2.

- **R3:** March 1 through November 15, 2032 is 259 days in the 366-day model period. The correction’s weighted effect reproduces at **+$0.0866784**.

- **R4:** Intismeran remains subject to regulatory approval, while the exercised Merck agreement generally shares worldwide costs and profits or losses equally. The rationale-only correction remains supported and has **$0.00** value effect. [Moderna Q3 2026 release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm), “Oncology Therapeutics”; [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), “Third-Party Strategic Alliances.”

- **R6:** The filing confirms 24 million dilutive equity-award shares, five million period-weighted convertible shares, approximately 14 million initial conversion shares, liability accounting and capped calls intended to reduce dilution. Retaining the debt representation while excluding conversion shares remains internally consistent. The weighted effect reproduces at **+$0.7331706**. [Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), Notes 11 and 15.

- **C4:** Moderna’s June statement expressly retains a path to 2028 cash breakeven, supporting the compare stage’s wording correction. It did not change an outcome, probability or value. [Moderna, “Building Moderna’s Next Decade of Growth”](https://www.modernatx.com/science-day), “Looking Ahead.”

All applied effects take the unrounded weighted value from **$22.3863115 to $23.1797656**. The probability total is exactly **1.000000000000**. Weighting the rounded outcome values gives $23.1784, which also rounds to **$23.18**.

The bare-array JSON was parsed successfully, contains five objects with exactly `name`, `probability`, and `fair_value`, and matches the final table.

Calculations: [06-review-audit.ps1](</C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261115T074402Z-7d20/workings/06-review-audit.ps1>).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Oncology Platform | 0.34 | **$47.13** |
| O2 | Melanoma Franchise | 0.41 | **$15.26** |
| O3 | Vaccine Pivot | 0.17 | **$5.28** |
| O4 | Funded Retrenchment | 0.06 | **$0.00** |
| O5 | Capital Restructuring | 0.02 | **$0.00** |

**Weighted fair value: $23.18**

## Ledger

No review findings were added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name": "Oncology Platform", "probability": 0.34, "fair_value": 47.13},
  {"name": "Melanoma Franchise", "probability": 0.41, "fair_value": 15.26},
  {"name": "Vaccine Pivot", "probability": 0.17, "fair_value": 5.28},
  {"name": "Funded Retrenchment", "probability": 0.06, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```