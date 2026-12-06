# MercadoLibre valuation review

**The final weighted fair value is $2,057.81 per Nasdaq common share as of November 30, 2026.** The review reproduced all five outcome values and found one wording correction with a $0.00 valuation effect.

- **R1 · Revolver.** The executed amendment documents $770 million of lender allocations under an $800 million ceiling. The September 10-Q confirms zero borrowings as of September 30. The rebuild uses funded debt and assigns no cash value to the undrawn facility. [MercadoLibre, Revolver Amendment No. 1, §2.19 and Appendix A](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000046/melircf-amendmentno1execut.htm), [MercadoLibre, Q3 2026 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm)
- **C1 · Mexican digital payments.** Article 19(IV) authorizes Banxico, acting jointly with the CNBV, to issue QR acceptance rules. The separate deadline in the fourth transitional provision applies to implementation rules for designated sectors. The November 27 decision identifies fuel retail and toll collection. The payments condition remains in A–D, and all four before-and-after entries in Compare’s change log reconcile. [Diario Oficial de la Federación, Digital Payments Law, Article 19(IV) and fourth transitional provision](https://sidof.segob.gob.mx/notas/docFuente/5803017), [November 27 SHCP decision, Articles 3–4](https://sidof.segob.gob.mx/notas/docFuente/5805525)

Sources were reopened November 30, 2026. The decimal rebuild in `06-review-outcomes.ps1` reproduced the opening excess assets of $4,023.05 million, the annual owner cash flows, period-11 reinvestment and terminal values at 9.34%, and E’s period-2 recovery of −$109.85 per share before the equity floor. The probabilities sum to exactly **1.000000000** in 0.05 increments. The printed outcome rows produce **$2,057.8055** before rounding. The final JSON parsed and matched all five rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Scale | 0.55 | $2,533.63 |
| B | Credit Retrenchment | 0.15 | $2,188.93 |
| C | Marketplace Erosion | 0.15 | $140.21 |
| D | Primary Banking | 0.10 | $3,149.38 |
| E | Funding Restructuring | 0.05 | $0.00 |

**Weighted fair value $2,057.81**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Assumption | Compare’s C1 description of the QR provision overstated the obligation because Article 19(IV) authorizes joint rulemaking and the fourth transitional provision sets a separate deadline for sector implementation rules. [Diario Oficial de la Federación, Digital Payments Law](https://sidof.segob.gob.mx/notas/docFuente/5803017) | Confirmed, applied | +$0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated Scale", "probability": 0.55, "fair_value": 2533.63},
  {"name": "Credit Retrenchment", "probability": 0.15, "fair_value": 2188.93},
  {"name": "Marketplace Erosion", "probability": 0.15, "fair_value": 140.21},
  {"name": "Primary Banking", "probability": 0.10, "fair_value": 3149.38},
  {"name": "Funding Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```