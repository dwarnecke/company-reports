# CRWV — Review

No errors require correction. The independent rerun reproduces the final outcome values, every applied refute-stage change, and the $120.07 weighted value. Because no values changed, no schedules are reprinted and no review-ledger rows are added.

## Recalculation checks

| Outcome | Independently recomputed value | Unfloored value | Earlier final value | Result |
|---|---:|---:|---:|---|
| O1 Scarcity Flywheel | $299.843847 | $299.843847 | $299.84 | Pass |
| O2 Contracted Buildout | $102.938282 | $102.938282 | $102.94 | Pass |
| O3 Delivery Impairment | $0 | $(80.242134) | $0 | Pass |
| O4 Demand Reset | $0 | $(58.331978) | $0 | Pass |
| O5 Capital Restructuring | $0 | $(4.522141) | $0 | Pass |

Timing was independently regenerated from November 15, 2026: periods 1–10 end each November 15 from 2027 through 2036. Discount factors use repeated decimal multiplication at `r = 9.56%`; operating-balance-sheet error is zero in every period.

The sequential changes also reproduce:

| Finding | O1 effect | O2 effect | O3 effect | O4 effect |
|---|---:|---:|---:|---:|
| R1 terminal correction | $(13.674762) | +$7.525301 | +$26.745046 unfloored | +$15.631067 unfloored |
| R2 finance-lease debt | $(0.497760) | $(0.559280) | $(0.951942) unfloored | $(0.865063) unfloored |
| R3 CapEx definition | +$2.833190 | +$3.029428 | +$4.806098 unfloored | +$4.335008 unfloored |

R4 also reproduces: working-capital cash source increases from $2.470bn to $2.846bn, raising TTM owner cash by $0.376bn to **+$0.118bn after borrowing**.

R5’s corrected zero-borrowing sensitivity reproduces its reported effects: O1 +$146.52 and O2 +$4.88 after floors; O3 +$98.70 and O4 +$38.35 unfloored.

## Source confirmation

- R2 is supported by $296m current and $353m noncurrent finance-lease liabilities, totaling $649m, with separately reported interest and a 9% weighted-average discount rate. [CoreWeave Q3 2026 Form 10-Q, Note 7, pp.25–26](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), retrieved November 15, 2026, 03:40 CST.
- R3 is supported by nine-month company-defined CapEx of $30.650bn and its definition as gross PP&E additions including finance leases, less changes in construction in progress. [CoreWeave Q3 2026 Earnings Presentation, p.15](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Earnings-Presentation-Final.pdf), retrieved November 15, 2026, 03:40 CST.
- R4 is supported by the cash-flow statement’s separate $643m noncash lease expense and $(295)m lease-liability change. [CoreWeave Q3 2026 Form 10-Q, cash-flow statement p.12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), retrieved November 15, 2026, 03:40 CST.
- R1 and R5 are reproduced formula corrections and require no external assumption.
- Compare-stage findings were not applied, so they created no values requiring recomputation or change-log entries.

## Integrity checks

- Probability total: **1.000000000**.
- Weighted value from unrounded outcomes: **$120.074385589**.
- Weighted value from displayed rounded outcomes: **$120.074000000**.
- Both round to **$120.07**.
- Every outcome has an ID, unique name, probability, and value.
- O1–O4 changes appear in the refute change log; R4 and R5 correctly state that base values were unchanged.
- The final JSON parses, contains exactly five objects, has exactly `name`, `probability`, and `fair_value`, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scarcity Flywheel | 27% | $299.84 |
| O2 | Contracted Buildout | 38% | $102.94 |
| O3 | Delivery Impairment | 12% | $0.00 |
| O4 | Demand Reset | 14% | $0.00 |
| O5 | Capital Restructuring | 9% | $0.00 |

**Weighted fair value: $120.07**

## Ledger

No review-stage findings; no rows added.

```json
[
  {"name": "Scarcity Flywheel", "probability": 0.27, "fair_value": 299.84},
  {"name": "Contracted Buildout", "probability": 0.38, "fair_value": 102.94},
  {"name": "Delivery Impairment", "probability": 0.12, "fair_value": 0.00},
  {"name": "Demand Reset", "probability": 0.14, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.09, "fair_value": 0.00}
]
```