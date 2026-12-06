# Review — Bloom Energy Corporation

No errors require fixing. All five outcomes, their probabilities, corrected valuations, weighted value and final JSON reproduced. Compare applied no changes, and the Refute-stage changes remain supported.

No schedules are reprinted because none changed.

## Recalculation results

| Outcome | Reported value | Recomputed value | PV explicit cash | PV terminal/recovery | Unfloored equity |
|---|---:|---:|---:|---:|---:|
| O1 Power Platform | $52.95 | **$52.95** | 8,703.57 | 5,890.17 | 16,480.44 |
| O2 AI Bridge | 23.21 | **23.21** | 4,078.92 | 1,258.53 | 7,224.16 |
| O3 Project Retrenchment | 6.88 | **6.88** | 90.43 | 163.31 | 2,140.44 |
| O4 Supply Breakdown | 0.00 | **0.00** | (2,313.42) | (721.46) | (1,148.17) |
| O5 Capital Restructuring | 0.00 | **0.00** | (1,665.30) | — | (1,665.30) |

The review independently verified:

- P1 and P10 end on November 14, 2027 and November 14, 2036.
- Every owner-cash bridge and operating-balance-sheet identity balances.
- Explicit cash flows use repeated decimal discount factors at 9.56%.
- Each terminal tail discounts correctly from P10.
- The 311.266689 million share denominator and equity floor are applied consistently.
- R8’s reclassified baseline remains: other reinvestment $346.044 million, net borrowing $1,522.708 million and mechanical TTM owner cash $1,563.034 million.
- Raw weighted value is $25.9480366; the displayed outcome values produce $25.9502. Both round to $25.95.

The applied value effects also reproduce:

| Finding | O1 | O2 | O3 | Weighted |
|---|---:|---:|---:|---:|
| R3 — debt-consistent shares | +$2.23 | +$0.95 | +$0.27 | +$1.08 |
| R4 — split NOL populations | +0.01 | +0.02 | +0.06 | +0.03 |
| R5 — explicit terminal tail | (2.62) | (0.37) | +0.01 | (0.89) |

The supporting evidence remains sufficient:

- Bloom’s cover count and EPS note distinguish 13.922 million if-converted note shares from 15.610 million options and awards. [Bloom Q3 2026 Form 10-Q, cover and Note 15](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm).
- The IRS limits the 80% rule to post-2017 NOLs, while Bloom discloses $1.7 billion of expiring federal NOLs and $0.6 billion carried indefinitely. [IRS, Instructions for Form 172, “How to Claim an NOL Deduction”](https://www.irs.gov/instructions/i172); [Bloom 2025 Form 10-K, Note 15, p. 141](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm).
- Bloom’s SK agreement confirms the 500 MW take-or-pay obligation through 2027 and lost-profit damages, supporting R7’s contractual-lock-in classification. [Bloom 2025 Form 10-K, Note 17, p. 144](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm).
- Managed-services financing obligations are tied to the related Energy Server assets, supporting R8’s operating-liability classification. [Bloom Q3 2026 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm).

The probability sum is exactly 1.00. IDs are unique; all names, values and probabilities match the validated JSON. The change log contains the value-changing R3–R5 before-and-after entries. R1/R2 and R6–R8 correctly have zero valuation effects.

Reproducible review: [06-review-final-check.ps1](/C:/Users/Dylan/projects/company-reports/BE/BE-20261115T041723Z-11f6/workings/06-review-final-check.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power Platform | 28% | **$52.95** |
| O2 | AI Bridge | 42% | **$23.21** |
| O3 | Project Retrenchment | 20% | **$6.88** |
| O4 | Supply Breakdown | 8% | **$0.00** |
| O5 | Capital Restructuring | 2% | **$0.00** |

Weighted fair value: **$25.95**

Ledger: No rows; no review-stage error required correction and no new larger unsupported problem was found.

```json
[
  {"name": "Power Platform", "probability": 0.28, "fair_value": 52.95},
  {"name": "AI Bridge", "probability": 0.42, "fair_value": 23.21},
  {"name": "Project Retrenchment", "probability": 0.20, "fair_value": 6.88},
  {"name": "Supply Breakdown", "probability": 0.08, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```