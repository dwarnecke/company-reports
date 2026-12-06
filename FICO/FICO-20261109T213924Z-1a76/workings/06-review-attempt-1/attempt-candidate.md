# Fair Isaac Corporation — review stage

The independent recomputation matches every corrected outcome to better than $0.000001 per share. The final weighted value remains **$596.65**.

One small error is fixed: all annual period-end labels were one day early. One larger financing-narrative inconsistency remains unapplied and is recorded as V2.

## Independent recomputation

Constants rechecked:

- `r = 9.29%`
- Diluted shares: 21.684871 million
- Excess assets: $2.354 million
- Opening invested capital: $1,331.825 million
- `L = 5,259.104 / 1,331.825 = 3.948795074428`
- Probabilities sum to exactly 1.000000000000

Repeated decimal multiplication rebuilt every discount factor. Revenue, owner-cash and operating-balance-sheet equations reconciled within $0.000001 million in every period.

| Outcome | PV of P1–P10 cash | Terminal owner cash | Terminal value | PV terminal | Unfloored equity | Recomputed value | Prior value | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 Direct expansion | 9,483.508 | 2,074.636 | 32,983.077 | 13,567.096 | 23,052.959 | $1,063.089502 | $1,063.089502 | $0.000000 |
| O2 Contracted durability | 6,357.795 | 1,235.592 | 19,643.751 | 8,080.164 | 14,440.313 | 665.916476 | 665.916476 | 0.000000 |
| O3 Software pivot | 4,669.604 | 1,050.484 | 16,700.851 | 6,869.646 | 11,541.604 | 532.242223 | 532.242223 | 0.000000 |
| O4 Core erosion | 1,144.675 | 169.430 | 2,324.147 | 956.003 | 2,103.032 | 96.981527 | 96.981527 | 0.000000 |
| O5 Financing distress | −1,625.922 | — | — | — | −1,623.568 | 0.000000 | 0.000000 | 0.000000 |

The calculations are reproduced in [06-review-final-check.ps1](/C:/Users/Dylan/projects/company-reports/FICO/FICO-20261109T213924Z-1a76/workings/06-review-final-check.ps1).

## Applied-finding audit

The sources behind every applied refute and compare finding were reopened:

- **R1:** the 10-K reports FY2026 Platform revenue of $382.782 million and non-Platform revenue of $425.336 million. [FICO FY2026 Form 10-K, Note 13, disaggregated Software revenue table](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)
- **R2:** carrying debt is $5,259.104 million. [FICO FY2026 Form 10-K, Note 7](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)
- **R3:** other accrued liabilities include $65.000 million proposed settlement and $52.269 million interest payable; the equity-investment receivable is $47.927 million. [FICO FY2026 Form 10-K, Note 6 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)
- **R4:** the cash-flow statement reports $12.810 million of other-investment purchases. [FICO FY2026 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)
- **R5:** exact Q4 operating income, settlement and restructuring inputs reproduce the corrected 54.614648% normalized margin. [FICO, *Q4 FY2026 earnings release*, income statement and non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm)
- **R6:** term-loan principal payments are $337.5 million in FY2027 and $847.5 million in FY2028. [FICO FY2026 Form 10-K, Note 7, future principal payments](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)
- **C4:** SEC evidence confirms that exact scores are used for risk evaluation and security pricing, supporting the benchmark network-effect classification. [SEC, *Asset-Backed Securities Disclosure and Registration*, pp. 130–133](https://www.sec.gov/files/rules/final/2014/33-9638.pdf)
- **C5:** FHFA defines bi-merge as using two rather than three repositories, while Fannie Mae’s current guide continues to require all three. [FHFA, implementation update](https://www.fhfa.gov/news/news-release/fhfa-announces-key-updates-for-implementation-of-enterprise-credit-score-requirements), [Fannie Mae Selling Guide B3-5.1-01](https://guide-selling.fanniemae.com/sel/b3-5.1-01/general-requirements-credit-scores)

The weighted effects reproduce:

| Finding | Recomputed weighted effect |
|---|---:|
| R1 | −$16.880060 |
| R2 | −$0.233283 |
| R3 | −$4.402081 |
| R4 | $0.000000 |
| R5 | $0.000000 |
| R6 | $0.000000; O5 unfloored equity falls another $990.098 million |
| C4 | $0.000000 |
| C5 | $0.000000 |

Each applied change meets the change rule: R1–R6 reproduce filing-based calculation corrections; C4–C5 are supported by reopened primary evidence and have no numerical effect.

## Timing correction

The model discounted every receipt at the correct integer year, but labeled each period as ending one day before the anniversary. The instruction requires period `t` to end `t` years after November 9, 2026.

Only the labels change:

| Period | Correct end date |
|---|---|
| P1 | 2027-11-09 |
| P2 | 2028-11-09 |
| P3 | 2029-11-09 |
| P4 | 2030-11-09 |
| P5 | 2031-11-09 |
| P6 | 2032-11-09 |
| P7 | 2033-11-09 |
| P8 | 2034-11-09 |
| P9 | 2035-11-09 |
| P10 | 2036-11-09 |

No cash flow, discount factor, terminal value, probability or per-share value changes.

## Partition and change-log checks

The final partition remains exclusive and exhaustive:

1. O5 supersedes on a qualifying financing event.
2. O1 is tested only if O5 fails.
3. O2 is tested only if O5 and O1 fail.
4. O3 is tested only if O5, O1 and O2 fail.
5. O4 receives every solvent residual.

The benchmark network effect and bi-merge remain conditions within those branches and create no overlap. Every outcome changed by the refute stage appears in its change log; C4 and C5 include all affected operating outcomes. O5’s scheduled-repayment correction is separately recorded under R6.

The final JSON round-trip parsed successfully; IDs are unique, probabilities and values are numeric, and every field matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct expansion | 18% | **$1,063.09** |
| O2 | Contracted durability | 44% | **$665.92** |
| O3 | Software pivot | 18% | **$532.24** |
| O4 | Core erosion | 17% | **$96.98** |
| O5 | Financing distress | 3% | **$0.00** |

**Weighted fair value: $596.65**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Model, refute and compare tables labeled P1–P10 as ending November 8. Period `t` must end `t` years after the November 9, 2026 valuation date. Labels are corrected to November 9 of 2027–2036; integer-year discounting was already correct. | Confirmed | Yes | O1–O5 and weighted value: **$0.00**. |
| V2 | Assumption | The outcome narratives describe debt paydown or cash-funded operations in O1–O4, while the policy schedules apply constant `L` and increase debt in O1–O3. This is a material narrative/schedule inconsistency, but changing it requires selecting unsupported repayment and refinancing paths, so it is left unchanged. A zero-net-borrowing diagnostic is not a debt-paydown model. | Confirmed | No | Diagnostic estimates: O1 −$83.55; O2 −$51.67; O3 −$48.75; O4 −$5.73; O5 $0.00; weighted −$47.52. Actual narrative-consistent effects cannot be computed without repayment paths and may be more negative. |

```json
[
  {
    "id": "O1",
    "name": "Direct expansion",
    "description": "FICO 10T and direct or reseller pricing become operational, preserving broad score use while Platform growth adds a second expansion engine.",
    "probability": 0.18,
    "fair_value": 1063.09
  },
  {
    "id": "O2",
    "name": "Contracted durability",
    "description": "Bespoke contracts and installed workflows preserve majority FICO use while Scores grow modestly and Platform growth offsets legacy runoff.",
    "probability": 0.44,
    "fair_value": 665.92
  },
  {
    "id": "O3",
    "name": "Software pivot",
    "description": "Mortgage score share or price falls materially, but Platform growth and margin scaling make Software the principal profit engine and preserve most owner cash.",
    "probability": 0.18,
    "fair_value": 532.24
  },
  {
    "id": "O4",
    "name": "Core erosion",
    "description": "Score economics erode and Platform profit fails to compensate, resetting revenue and margins while the company remains solvent.",
    "probability": 0.17,
    "fair_value": 96.98
  },
  {
    "id": "O5",
    "name": "Financing distress",
    "description": "Operating impairment or another severe loss prevents ordinary refinancing or covenant cure, so restructuring, rescue financing, default or liquidation determines common recovery.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```