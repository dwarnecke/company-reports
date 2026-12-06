# IonQ · Review

The final probability-weighted fair value is **$6.33 per share** as of November 30, 2026. I reproduced all six base values and corrected the pre-fade sensitivity for A–E. The correction affects only the sensitivity schedule.

The independent rebuild used the operating drivers and filed inputs. It reproduced the December stub, annual cash flows, balance-sheet rolls, terminal reinvestment and year-end discounting at 9.55%. The recomputed Refute → Compare values were A $14.0924 → $14.0895, B $5.1848 → $5.1819, C $5.7243 → $5.7214, D $6.2203 → $6.2174, E $4.0784 → $4.0755 and F $0.0000 → $0.0000. Each matched the earlier stage to four decimals. [Review script](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261201T022936Z-5ab9/workings/06-review-validation.ps1) · [Verification output](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261201T022936Z-5ab9/workings/06-review-results.txt)

I reopened the sources for each applied finding on November 30, Chicago time.

- **R1, R2 and R5 stand.** The 10-Q records amortization of prepaid research in R&D. The correction removes the duplicate cash benefit and reduces weighted value by $0.1499. The same filing supports adding $10.431 million of noncurrent spare parts to F’s recovery base. The recomputed recovery is −$0.0723 per share before the floor and $0.00 after it. Filed direct SBC reproduces the 40.12% comparable trailing gross margin without changing forecast earnings. [IonQ, Q3 2026 Form 10-Q, Notes 2, 9 and 17](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) · [IonQ, FY2025 Form 10-K, stock-based compensation table](https://www.sec.gov/Archives/edgar/data/1824920/000119312526071562/ionq-20251231.htm)
- **C1 and C7 stand.** The prospectus estimates $1,988.5 million of proceeds after offering expenses. The 10-Q reports approximately $1,990.0 million at closing net of certain issuance costs. Applying the $1.5 million estimated expense and the associated foregone interest gives $3,531.904176 million of excess assets and a weighted reduction of $0.0028 per share. The prospectus also supports further acquisitions as a possibility within the existing cases, with no quantified change to the valuation. [IonQ, October prospectus, Recent Developments, Use of Proceeds and Underwriting](https://www.sec.gov/Archives/edgar/data/1824920/000119312526421074/d165327d424b5.htm) · [IonQ, Q3 2026 Form 10-Q, Note 23](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

**V1** corrects the freeze to hold the full year-7 operating margin, including that year’s prepaid research expense. The prior sensitivity froze the margin before that expense and allowed the reported margin to move as the prepayment ran off. The corrected stress holds the full margin through years 8–10 and into the terminal calculation, with capex, D&A and working-capital ratios also held at year 7. The base forecast continues to recognize the finite prepaid expense as it runs off. [Refute, R1 and sensitivity convention](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261201T022936Z-5ab9/04-refute.md) · [IonQ, Q3 2026 Form 10-Q, Note 2, research arrangements](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

The probabilities sum to exactly 1.00 in 0.05 increments and match Weigh. The prior change logs reconcile. The printed outcome values yield $6.3285 before rounding, and the full-precision values yield $6.327845765. Both round to $6.33. The JSON parses as a bare array with the three requested fields per outcome and matches the printed table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Quantum Scale | 0.15 | $14.09 |
| B | Competitive Quantum Supply | 0.20 | $5.18 |
| C | Merchant Foundry Pivot | 0.25 | $5.72 |
| D | Security-Led Pivot | 0.15 | $6.22 |
| E | Managed Retrenchment | 0.20 | $4.08 |
| F | Financial Distress | 0.05 | $0.00 |

**Weighted fair value · $6.33 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The pre-fade sensitivity in Refute and Compare held year-7 operating margin before prepaid research expense, so the full operating margin drifted as the prepayment ran off. [Refute, R1](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261201T022936Z-5ab9/04-refute.md) · [IonQ, Q3 2026 Form 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $17.2119 | $11.8597 | $14.0477 | $12.6155 |
| B | $5.7774 | $4.7303 | $5.1678 | $3.3609 |
| C | $6.1849 | $5.3870 | $5.7164 | $4.6055 |
| D | $6.6870 | $5.8538 | $6.2080 | $4.2992 |
| E | $4.0991 | $4.0652 | $4.0791 | $3.3914 |

```json
[
  {"name": "Protected Quantum Scale", "probability": 0.15, "fair_value": 14.09},
  {"name": "Competitive Quantum Supply", "probability": 0.20, "fair_value": 5.18},
  {"name": "Merchant Foundry Pivot", "probability": 0.25, "fair_value": 5.72},
  {"name": "Security-Led Pivot", "probability": 0.15, "fair_value": 6.22},
  {"name": "Managed Retrenchment", "probability": 0.20, "fair_value": 4.08},
  {"name": "Financial Distress", "probability": 0.05, "fair_value": 0.00}
]
```