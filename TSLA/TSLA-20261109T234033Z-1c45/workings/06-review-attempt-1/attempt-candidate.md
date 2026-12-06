# Tesla, Inc. (TSLA) — review stage

The final review reproduced every post-refute valuation without error. No Review-stage correction is required, and no schedules are reprinted because none changed.

The final probability-weighted value is **$39.87 per share**.

`[S]` denotes sourced facts and `[D]` reproduced calculations. Sources were reopened November 9, 2026 at approximately 19:00 CST.

## Independent recomputation

The calculation independently rebuilt X, A, E, O and C from their segment drivers rather than their previously reported values. D’s distress receipts were also checked.

The touched baseline reproduced as:

| Baseline line | Review result |
|---|---:|
| Revenue | $103,570m |
| Common net income | 3,218 |
| D&A | 6,704 |
| Cash capex | 15,407 |
| Working-capital investment | (4,154) |
| Net borrowing, including finance leases | 1,502 |
| Owner cash | **73** |

The ten annual dates remain November 9, 2027 through November 9, 2036. The calculation uses the common 9.29% hurdle, repeated decimal discount factors, 3,969.757946 million shares and $34.043 billion of excess assets.

| ID | Earlier corrected value | Review recomputation | Difference | Explicit PV | Terminal PV | Unfloored value |
|---|---:|---:|---:|---:|---:|---:|
| D | $0.000000 | **$0.000000** | $0.000000 | $(14,130.75)m | $0 | $(3.559600) |
| X | 27.488573 | **27.488573** | 0.000000 | 12,733.84 | 62,346.14 | 27.488573 |
| A | 107.494766 | **107.494766** | 0.000000 | 27,290.11 | 365,395.09 | 107.494766 |
| E | 25.954031 | **25.954031** | 0.000000 | 4,851.59 | 64,136.63 | 25.954031 |
| O | 0.000000 | **0.000000** | 0.000000 | (77,471.11) | 1,859.81 | (10.471242) |
| C | 27.488573 | **27.488573** | 0.000000 | 12,733.84 | 62,346.14 | 27.488573 |

The maximum difference across every annual revenue, operating-income, net-income, D&A, capex, working-capital, reinvestment, borrowing, owner-cash, debt and invested-capital figure was **$0.0000000000**. Every operating balance sheet had a zero arithmetic residual.

## Applied-finding review

### R1 — duplicate reinvestment

The Q3 cash-flow statement places accounts receivable, operating-lease vehicles, prepaid and other assets, and their operating liabilities inside operating cash flow. The notes place automotive and energy financing receivables in accounts receivable and other assets. This supports removing the separately modeled financing-asset reinvestment after the 10% working-capital factor had already been calibrated from those lines. [Tesla, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), cash-flow statement p.9 and Note 1 pp.10–13. `[S]`

The effects reproduce:

| ID | R1 effect |
|---|---:|
| X | +$0.336259 |
| A | +1.484003 |
| E | +0.302318 |
| O | $0.000000 after floor |
| C | +0.336259 |
| **Weighted** | **+$0.522127** |

### R2 — operating-cash income

Tesla reported $445 million of Q3 interest income and $45.447 billion of cash and short-term investments, and attributed the income principally to that portfolio. This supports allocating income to the retained $15 billion operating balance while excluding income on excess assets. [Tesla, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), statement of operations p.5, Note 2 p.16 and MD&A “Interest Income.” `[S]`

The level after-tax stream adds **$1.194779 per share** to X, A, E and C. Its weighted effect is **+$0.979719**. D and O remain at their equity floors.

### R3 — terminal return

Tesla’s direct-sales infrastructure and charging network demonstrably support automotive distribution, but the cited filings do not establish a structural barrier protecting Robotaxi or Optimus terminal returns. [Tesla, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm), Item 1, “Sales and Marketing”; [Tesla, Q3 2026 shareholder update](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm), pp.5–7. `[S/J]`

Requiring A and E terminal returns to equal 9.29% reproduces:

| ID | R3 effect | Final terminal return |
|---|---:|---:|
| A | $(10.873076) | 9.2900% |
| E | (0.018519) | 9.2900% |
| **Weighted** | **$(2.395411)** | — |

### R4 and R5 — reporting calculations

Holding P6 ratios through P7–P10 and the terminal year independently reproduces the corrected sensitivities:

- X/C: $17.675695.
- A: $22.936434.
- E: $14.169313.
- O: $0.

The corrected terminal marginal returns, `ΔNOPAT / Δinvested capital`, are 9.8453% for X/C, 8.9758% for A, 9.0414% for E and 4.5198% for O. Neither reporting correction affects base value.

## Table, change-log and partition checks

- Probabilities total **1.0000000000**.
- All six IDs and names are unique.
- Every outcome has a numeric probability and per-share value.
- The Refute change log contains the required before-and-after entries for every value changed by R1–R3.
- Compare applied no discrepancy, so it properly made no additional outcome change.
- `Σ probability × value = $39.865775`, which rounds to **$39.87**.
- The ordered partition remains D → X → A → E → O → C. D overrides all paths, X changes the asset perimeter, A precedes E, E’s positive-cash condition prevents overlap with O, and C receives every residual future. It remains mutually exclusive and jointly exhaustive.
- The final JSON parses, contains six unique IDs, uses numeric probabilities and values, totals 1.0000000000 and matches the rounded table exactly.

The reproducible review is [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261109T234033Z-1c45/workings/06-review-final.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| D | Financial Distress | 2% | **$0.00** |
| X | SpaceX Combination | 6% | **$27.49** |
| A | Physical AI | 22% | **$107.49** |
| E | Energy Leader | 18% | **$25.95** |
| O | Strategic Overreach | 16% | **$0.00** |
| C | Core Electrification | 36% | **$27.49** |

**Weighted fair value: $39.87 per share**

## Ledger

No Review-stage errors were reproduced and no new larger problem was found, so no ledger rows are added.

```json
[
  {
    "id": "D",
    "name": "Financial Distress",
    "description": "Tesla enters default, a distressed exchange, restructuring, receivership or liquidation, so common equity is valued by recoveries rather than a going-concern terminal value.",
    "probability": 0.02,
    "fair_value": 0.00
  },
  {
    "id": "X",
    "name": "SpaceX Combination",
    "description": "Tesla combines with SpaceX or xAI in a transaction that changes the asset perimeter, minority claims, dilution and funding.",
    "probability": 0.06,
    "fair_value": 27.49
  },
  {
    "id": "A",
    "name": "Physical AI",
    "description": "Paid autonomous transportation, FSD software or Optimus becomes economically material after a heavy buildout and produces positive late-period owner cash.",
    "probability": 0.22,
    "fair_value": 107.49
  },
  {
    "id": "E",
    "name": "Energy Leader",
    "description": "Energy storage becomes Tesla's largest gross-profit source while autonomy remains sub-material and the company generates positive owner cash.",
    "probability": 0.18,
    "fair_value": 25.95
  },
  {
    "id": "O",
    "name": "Strategic Overreach",
    "description": "SI and product investment fails to monetize, automotive weakens and cumulative owner cash stays negative without a qualifying restructuring.",
    "probability": 0.16,
    "fair_value": 0.00
  },
  {
    "id": "C",
    "name": "Core Electrification",
    "description": "Tesla remains principally a vehicle, charging, service and storage company while physical AI remains economically sub-material.",
    "probability": 0.36,
    "fair_value": 27.49
  }
]
```