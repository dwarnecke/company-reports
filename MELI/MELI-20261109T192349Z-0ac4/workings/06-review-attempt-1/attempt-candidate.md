# MercadoLibre, Inc. (MELI) — Review stage

The corrected model passes the final review unchanged. Independent decimal recomputation reproduced every outcome value, the R1 and R2 effects, the partition assignments, and the probability-weighted value.

**Valuation date:** November 9, 2026.  
**Common hurdle:** 9.2700%.  
**Diluted shares:** 50.696921 million.  
**Valuation-date excess assets:** $5,174.749 million.  
**Units:** USD millions except per-share values.

The reproducible calculation is [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261109T192349Z-0ac4/workings/06-review-recompute.ps1:1).

## Evidence confirmation

The applied findings remain supported:

- **R1:** MercadoLibre’s cash-flow statement adds back the provision before deducting loan deployment, while Note 4 rolls the loan-loss allowance separately. This supports replacing `Δ net loans + write-offs − Δ linked funding` with `Δ net loans − Δ linked funding`. [MercadoLibre, Q3 2026 Form 10-Q, cash-flow statement pp. 5–6 and Note 4 pp. 13–15](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).
- **R2:** Q3 net income of $448 million, D&A of $306 million and capex of $503 million support the 39-day stub calculation. [MercadoLibre, Q3 2026 shareholder letter, financial table p. 6](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm).
- **R3:** Removing write-offs as an independent cash deduction is consistent with R1 and resolves the modeled provision/allowance/write-off inconsistency without an additional valuation effect.
- **R4:** Note 4 supports the existence of proprietary transaction and repayment observations but not a presently demonstrated structural underwriting advantage. Keeping the benefit outcome-dependent in O4/O5 remains supported. [Q3 2026 Form 10-Q, Note 4 pp. 14–16](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).
- **R6:** The correction is logical rather than numerical: an O2 assignment remains irreversible even if credit later recovers. Testing O2 before O5 resolves the overlap.
- **C11:** The company letter supports adding affiliate/social commerce and the planned Netflix connected-TV partnership to the topic register. Because commercial terms and incremental economics remain undisclosed, the $0 numerical change is appropriate. [Q3 2026 shareholder letter, advertising and marketing discussion pp. 11–13](https://investor.mercadolibre.com/open-file/pdf?file=aHR0cHM6Ly9odHRwMi5tbHN0YXRpYy5jb20vc3RvcmFnZS9tbC1jbXMtYmFja2VuZC9jbXMtZG9jdW1lbnRzLXByb2QvNWRiYmE5MTktNzIxYy00OTE2LWJiOTEtYzc2YTg3MTNmN2YwL2U4NTk0MzRjLTVkZDQtNGVhMi05ODljLWFkMjdhYjU4ZjRhYi9MZXR0ZXJfdG9fU2hhcmVob2xkZXJzLnBkZg%3D%3D).

The primary-source records were originally retrieved November 9, 2026 at 14:53–15:10 CST and re-opened from this run at 15:18 CST. Live endpoint requests returned no new page body during this pass; confirmation therefore used the retained primary-source extracts and precise locators from the continuous run.

## Baseline recomputation

Filing columns are sourced facts; TTM values are derived as FY2025 plus 9M 2026 less 9M 2025.

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 28,893 | 29,764 | 20,134 | **38,523** |
| Net income attributable to common | 1,997 | 1,331 | 1,438 | **1,890** |
| D&A | 818 | 844 | 580 | **1,082** |
| Capex | 1,327 | 1,215 | 900 | **1,642** |
| Ordinary WC investment | 602 | 1,472 | 550 | **1,524** |
| Loan cash deployment | 6,659 | 6,212 | 4,586 | **8,285** |
| Provision already in net income | 3,091 | 3,862 | 2,108 | **4,845** |
| Net loan reinvestment | — | — | — | **3,440** |
| Net borrowing | 2,962 | 3,860 | 1,563 | **5,259** |

The reproduced erroneous bridge was:

\[
1{,}890+1{,}082-1{,}642-1{,}524-8{,}285+5{,}259
=-3{,}220.
\]

The corrected bridge is:

\[
1{,}890+1{,}082-1{,}642-1{,}524-3{,}440+5{,}259
=\boxed{1{,}625}.
\]

## Valuation-date stub

| Derived item | Recomputed amount |
|---|---:|
| Net investment, October 1–November 8 | 554.601 |
| Core borrowing | 411.877 |
| Owner cash generated | **48.749** |
| Excess assets at valuation date | **5,174.749** |
| Opening core financial debt | **6,318.877** |

The $48.749 million owner-cash addition produces exactly **$0.961586 per share** in every outcome.

## Recomputed changed schedules

All five outcomes changed in Refute, so all five changed bridge schedules are reprinted. Period ends run from November 8, 2027 for P1 through November 8, 2036 for P10. O1 ends at its P3 impairment event.

### O1 — Financial distress

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | (631.9) | 1,650.2 | 0.0 | **(2,209.3)** | 6,318.9 |
| 2 | (3,780.0) | (751.7) | 0.0 | **(2,104.9)** | 6,318.9 |

P3 common recovery remains zero.

### O2 — Credit fracture

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | 468.4 | 1,572.0 | 1,840.1 | (169.2) | 8,159.0 |
| 2 | (1,677.0) | (1,790.5) | (907.5) | (1,362.5) | 7,251.5 |
| 3 | (2,688.3) | (1,723.4) | (1,346.5) | (2,221.7) | 5,905.0 |
| 4 | 705.1 | (995.1) | (789.5) | 978.7 | 5,115.5 |
| 5 | 894.7 | (244.0) | 27.1 | 885.3 | 5,142.6 |
| 6 | 2,396.1 | 11.7 | 406.5 | 2,255.2 | 5,549.2 |
| 7 | 3,599.7 | 92.9 | 454.0 | 3,442.4 | 6,003.1 |
| 8 | 4,375.2 | 119.5 | 452.3 | 4,218.4 | 6,455.4 |
| 9 | 5,169.3 | 68.9 | 380.5 | 5,037.4 | 6,835.9 |
| 10 | 5,627.0 | 145.6 | 370.0 | **5,498.9** | 7,205.8 |

### O3 — Ecosystem erosion

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | 1,231.2 | 948.2 | 1,022.8 | 876.7 | 7,341.7 |
| 2 | 1,063.0 | 473.5 | 867.5 | 762.4 | 8,209.2 |
| 3 | 897.0 | 432.7 | 648.2 | 672.3 | 8,857.4 |
| 4 | 1,082.9 | 316.8 | 397.4 | 945.2 | 9,254.8 |
| 5 | 1,260.2 | 117.7 | 183.1 | 1,196.7 | 9,437.9 |
| 6 | 1,477.1 | 287.1 | 321.9 | 1,365.6 | 9,759.8 |
| 7 | 2,391.3 | 382.8 | 394.1 | 2,254.7 | 10,153.9 |
| 8 | 2,655.4 | 270.7 | 364.1 | 2,529.2 | 10,518.1 |
| 9 | 2,920.4 | 278.8 | 356.9 | 2,796.7 | 10,874.9 |
| 10 | 3,208.9 | 239.3 | 341.9 | **3,090.4** | 11,216.8 |

### O4 — Adaptive platform

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | 1,978.2 | 1,278.3 | 1,955.8 | 1,300.5 | 8,274.7 |
| 2 | 2,851.4 | 1,268.9 | 2,450.4 | 2,002.3 | 10,725.1 |
| 3 | 3,327.8 | 1,273.8 | 2,289.2 | 2,534.5 | 13,014.3 |
| 4 | 5,563.9 | 1,356.9 | 2,158.0 | 4,816.1 | 15,172.3 |
| 5 | 6,827.2 | 1,176.6 | 1,783.0 | 6,209.4 | 16,955.3 |
| 6 | 8,224.1 | 952.2 | 1,500.3 | 7,704.2 | 18,455.6 |
| 7 | 10,170.6 | 1,166.6 | 1,512.6 | 9,646.4 | 19,968.2 |
| 8 | 10,802.7 | 1,121.4 | 1,338.3 | 10,339.0 | 21,306.6 |
| 9 | 11,800.1 | 1,049.5 | 1,211.3 | 11,380.4 | 22,517.8 |
| 10 | 12,323.2 | 835.4 | 1,015.0 | **11,971.5** | 23,532.9 |

### O5 — Flywheel compounding

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | 2,194.5 | 2,137.6 | 3,247.9 | 1,069.1 | 9,566.8 |
| 2 | 3,420.8 | 2,022.1 | 3,603.3 | 2,172.2 | 13,170.1 |
| 3 | 4,163.6 | 2,072.3 | 3,598.8 | 2,916.5 | 16,768.8 |
| 4 | 9,229.6 | 1,599.8 | 2,944.4 | 8,209.3 | 19,713.3 |
| 5 | 15,137.6 | 1,676.1 | 2,751.9 | 14,184.0 | 22,465.2 |
| 6 | 17,131.7 | 1,249.1 | 2,170.0 | 16,379.8 | 24,635.2 |
| 7 | 19,327.5 | 1,461.4 | 2,260.7 | 18,544.1 | 26,895.9 |
| 8 | 21,466.2 | 1,206.0 | 1,735.6 | 20,864.8 | 28,631.5 |
| 9 | 22,810.3 | 876.9 | 1,282.3 | 22,366.0 | 29,913.7 |
| 10 | 23,971.7 | 1,222.0 | 1,472.3 | **23,461.6** | 31,386.0 |

## Terminal recomputation

| Outcome | Revenue | Net income | D&A | Capex | WC | Credit reinvestment | Net borrowing | Owner cash | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O2 | 78,515.6 | 5,788.7 | 2,198.4 | 2,355.5 | 182.9 | 99.7 | 326.5 | **5,675.6** | 37,302.1 |
| O3 | 54,291.7 | 3,286.1 | 1,683.0 | 1,737.3 | 132.4 | 245.3 | 320.8 | **3,174.9** | 19,325.8 |
| O4 | 123,819.0 | 12,811.2 | 4,333.7 | 4,457.5 | 381.0 | 701.8 | 896.1 | **12,500.7** | 97,749.1 |
| O5 | 181,812.8 | 25,045.0 | 6,727.1 | 6,908.9 | 548.0 | 971.5 | 1,263.5 | **24,607.1** | 212,585.4 |

## Valuation reconciliation

| Outcome | PV explicit/pre-event | PV terminal | Excess assets | Earlier value | Recomputed value | Difference |
|---|---:|---:|---:|---:|---:|---:|
| O1 | (3,784.746) | — | 5,174.749 | $27.42 | $27.417902 → **$27.42** | $0.00 |
| O2 | 8,041.477 | 37,302.114 | 5,174.749 | 996.48 | 996.477495 → **996.48** | 0.00 |
| O3 | 9,179.243 | 19,325.776 | 5,174.749 | 664.34 | 664.335578 → **664.34** | 0.00 |
| O4 | 37,031.307 | 97,749.059 | 5,174.749 | 2,760.62 | 2,760.623561 → **2,760.62** | 0.00 |
| O5 | 69,495.223 | 212,585.378 | 5,174.749 | 5,666.13 | 5,666.130105 → **5,666.13** | 0.00 |

All owner-cash bridges and operating-invested-capital identities close exactly. Debt-roll residuals are below $0.000000000000000000000001 million.

## Prior change-log check

| Step | O1 | O2 | O3 | O4 | O5 | Weighted |
|---|---:|---:|---:|---:|---:|---:|
| Original model | $0.00 | $497.13 | $81.68 | $1,660.14 | $4,565.76 | $1,893.13 |
| After R1 | 26.46 | 995.52 | 663.37 | 2,759.66 | 5,665.17 | 2,798.97 |
| Final after R2 | **27.42** | **996.48** | **664.34** | **2,760.62** | **5,666.13** | **2,799.93** |

Exact reproduced R1 effects were +$26.456316, +$498.382592, +$581.693172, +$1,099.520586 and +$1,099.409267 respectively; weighted effect **+$905.842605**. R2 added **$0.961586** to every outcome and the weighted value.

Every numerically changed outcome therefore appears in the existing R1 and R2 change logs. C11 correctly records an unchanged value because it altered only the topic mapping.

## Probability, partition and JSON checks

The probabilities total exactly **1.000000000000**.

The ordered partition still assigns the modeled paths as follows:

| Outcome | Assignment |
|---|---|
| O1 | Distress event at P3 |
| O2 | Two consecutive credit-fracture endpoints completed at P3 |
| O3 | Two consecutive erosion endpoints completed at P2 |
| O4 | Residual at P10 |
| O5 | Three consecutive flywheel endpoints completed at P7 |

O1 overrides all other tests; O2 precedes O3 and O5; O3 precedes O5; and O4 receives every residual future. Thus every pair is resolved by precedence and every future is covered. C11’s advertising and affiliate topics remain cross-cutting conditions inside O3–O5.

The final JSON parsed successfully, contains five unique IDs, uses numeric probabilities and fair values, and matches the outcome table exactly.

The previously recorded R5 excess-income allocation, R7 liquidity-component reconciliation and R8 future lender-capacity limitations remain unresolved. This review found no new evidence or arithmetic error affecting their prior dispositions.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Financial distress | 2% | $27.42 |
| O2 | Credit fracture | 14% | $996.48 |
| O3 | Ecosystem erosion | 17% | $664.34 |
| O4 | Adaptive platform | 43% | $2,760.62 |
| O5 | Flywheel compounding | 24% | $5,666.13 |

**Weighted fair value: $2,799.93**

No small error or unsupported larger change was found, so no Review-stage ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "O1",
    "name": "Financial distress",
    "description": "A funding and credit shock forces severe contraction and a common-equity impairment event by period 3.",
    "probability": 0.02,
    "fair_value": 27.42
  },
  {
    "id": "O2",
    "name": "Credit fracture",
    "description": "A deep credit-cycle fracture causes multi-year loan contraction and losses before the commerce and fintech platform gradually recovers.",
    "probability": 0.14,
    "fair_value": 996.48
  },
  {
    "id": "O3",
    "name": "Ecosystem erosion",
    "description": "Competition and weaker ecosystem engagement erode monetization and margins while the business remains solvent.",
    "probability": 0.17,
    "fair_value": 664.34
  },
  {
    "id": "O4",
    "name": "Adaptive platform",
    "description": "The platform adapts, preserves engagement and funding access, and converts scale into a gradual margin recovery.",
    "probability": 0.43,
    "fair_value": 2760.62
  },
  {
    "id": "O5",
    "name": "Flywheel compounding",
    "description": "Reinforcing commerce, payments, credit and advertising flywheels sustain strong growth, improving unit economics and durable margins.",
    "probability": 0.24,
    "fair_value": 5666.13
  }
]
```