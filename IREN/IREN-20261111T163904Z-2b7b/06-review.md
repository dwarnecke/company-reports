# IREN Limited — Final Review

No errors require correction. The independent rebuild reproduces every refute-adjusted value, the applied findings, the final weighted value, and the JSON payload. Compare made no valuation or probability changes, so no further schedules were affected.

The calculations are reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261111T163904Z-2b7b/workings/06-review-final.ps1). Previously recorded primary sources were reopened November 11, 2026 at approximately 12:10 CST.

## Recalculation

The baseline was unchanged by Refute or Compare, but was rechecked:

| Line | Recomputed TTM |
|---|---:|
| Revenue | $695.007m |
| Net income | $(1,350.621)m |
| D&A | $480.729m |
| Capex | $9,049.660m |
| Working-capital investment | $(2,268.518)m |

Timing also passed:

- P1’s four components total exactly **365 days**.
- P1 ends November 11, 2027; P10 ends November 11, 2036.
- Discount factors were rebuilt by repeated decimal multiplication at **9.39%**.
- Owner-cash bridges and operating balance sheets had maximum errors of **$0.000000000m**.

### Outcome values

| ID | Refute value | Review recomputation | Unfloored review value | PV explicit | PV terminal |
|---|---:|---:|---:|---:|---:|
| S1 | $68.978168174 | **$68.978168174** | $68.978168174 | $9,843.810m | $19,093.579m |
| S2 | $12.469312760 | **$12.469312760** | $12.469312760 | $(908.227)m | $4,073.200m |
| S3 | $0.000000000 | **$0.000000000** | $(28.857318222) | $(10,136.110)m | $(5,547.063)m |
| S4 | $0.000000000 | **$0.000000000** | $(8.261348252) | $(6,289.815)m | $0 |

No schedules are reprinted because the independently calculated schedules matched the corrected schedules exactly.

## Applied-finding checks

### R1 — Terminal reinvestment

Recomputing terminal reinvestment from NOPAT instead of net income reproduces:

| Outcome | Exact effect | Reported effect |
|---|---:|---:|
| S1 | $(0.641669) | $(0.64) |
| S2 | $(0.317316) | $(0.32) |
| S3 | $0 | $0 |
| S4 | $0 | $0 |
| **Weighted** | **$(0.328947)** | **$(0.33)** |

The correction follows the policy’s operating-return convention and remains supported.

### R2 — Interest path

Applying the filed instrument rates to priced September 30 principal reproduces an opening annual interest burden of **$354.9737m**, or **3.4290350%** of the model debt balance before unpriced other debt and finance leases.

The source confirms effective rates ranging from 0.37%–4.22% on convertibles, 7.09%–7.22% on Microsoft financing, and 10.38%–10.70% on newer GPU financing. [IREN Q1 FY2027 Form 10-Q, Note 19 debt table](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer). The previously recorded results release confirms approximately 6% Microsoft-related financing and 9% non-investment-grade GPU financing. [IREN FY2026 results, p. 2 and assumption 5](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000051/irenreportsfy26results.htm).

The effects reproduce as follows:

| Outcome | Exact reported effect | Exact unfloored effect | Reported effect |
|---|---:|---:|---:|
| S1 | $(6.804656) | $(6.804656) | $(6.80) |
| S2 | $(2.574556) | $(2.574556) | $(2.57) |
| S3 | $0 | +$0.151732 | $0 / +$0.15 unfloored |
| S4 | $0 | +$1.244815 | $0 / +$1.24 unfloored |
| **Weighted** | **$(3.148456)** | — | **$(3.15)** |

The source supports the direction and stated range of the correction. The 7% S1/S2 new-debt rate remains the disclosed central judgment rather than a contractual blended rate.

## Final integrity checks

- Probabilities total **1.000000000000**, within the required tolerance.
- IDs are present and unique.
- Every outcome has a name, probability and per-share value.
- The Refute change log includes every R1/R2 affected outcome; Compare applied no discrepancies.
- The ordered partition remains `S4 → S3 → S1 → S2 residual`, preserving pairwise exclusivity and exhaustive coverage.
- Exact-value weighting gives **$26.055254939**, rounding to **$26.06**.
- Weighting the cent-rounded table gives **$26.0561**, also rounding to **$26.06**.
- The final JSON parses successfully; probabilities and values are numeric, IDs are unique, probabilities total one, and every row matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **S1** | **Repeatable scale** | **30%** | **$68.98** |
| **S2** | **Finite buildout** | **43%** | **$12.47** |
| **S3** | **Contract reset** | **20%** | **$0.00** |
| **S4** | **Creditor control** | **7%** | **$0.00** |

**Weighted fair value: $26.06 per share**

## Ledger

Nothing required fixing; there are no review ledger rows.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "S1",
    "name": "Repeatable scale",
    "description": "At least 1.0 GW of accepted AI capacity is reached by P5, supported by diversified post-valuation contracts and retained capacity through P10.",
    "probability": 0.30,
    "fair_value": 68.98
  },
  {
    "id": "S2",
    "name": "Finite buildout",
    "description": "Current and selected additional cohorts operate without a qualifying reset, but the scale or retention tests for repeatable expansion are not met.",
    "probability": 0.43,
    "fair_value": 12.47
  },
  {
    "id": "S3",
    "name": "Contract reset",
    "description": "A material customer, delivery, supplier, power, technology or asset reset remains economically unreplaced while IREN stays solvent.",
    "probability": 0.20,
    "fair_value": 0.00
  },
  {
    "id": "S4",
    "name": "Creditor control",
    "description": "An uncured default, insolvency or creditor-led recapitalization transfers control or most economics away from existing ordinary shareholders.",
    "probability": 0.07,
    "fair_value": 0.00
  }
]
```