# Sandisk Corporation (NASDAQ: SNDK) — Review

**Valuation date:** November 24, 2026  
**Units:** U.S. dollars in millions except per-share amounts  
**Final probability-weighted fair value:** **$129.72 per share**

No error was found. No outcome, probability, value or sensitivity was changed, so no schedules are reprinted.

## Independent recomputation

The independent review is in [06-review-final.ps1](</C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261125T035124Z-37cd/workings/06-review-final.ps1>). It rebuilds the changed outcomes directly from their driver arrays using `[decimal]` arithmetic, repeated discount-factor multiplication and end-period cash timing. The initial check reproduces `$100 / 1.10 = $90.909090909091`.

### O1 and O6

| Check | O1 — Contracted Durability | O6 — Market Durability |
|---|---:|---:|
| Explicit-period PV | $199,888.879007 | $199,888.879007 |
| Period-11 NOPAT | $34,023.196475 | $34,023.196475 |
| Terminal `R` | 12.0000% | 9.3200% |
| Period-11 investment | $11,454.476146 | $14,748.252549 |
| Terminal value | $427,437.885004 | $365,055.756166 |
| Terminal-value PV | $175,338.296178 | $149,748.668852 |
| Per-share value | **$315.167364** | **$293.983897** |
| Earlier-stage value | $315.167364 | $293.983897 |
| Maximum balance-sheet error | $0 | $0 |

O6 correctly retains O1’s ten-year operating path while removing only the conditional post-period-10 moat.

R1’s weighted effect reproduces:

`0.15 × ($293.983897 − $315.167364) = −$3.177519949`, or **−$3.18 per share**.

The reopened primary evidence supports the split:

- Sandisk’s $88.9 billion of remaining performance obligations included $87.4 billion not yet billed; deposits were refundable, collateral access required specified default or breach, and only approximately 20% of RPO was expected as revenue within twelve months. This supports substantial current contracts but not a completed renewal cycle or permanent captivity. [Sandisk, Q1 FY2027 Form 10-Q, Note 4, p. 14](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), retrieved November 24, 2026.
- Micron also uses binding multi-year take-or-pay commitments, price bands, deposits and letters of credit, showing that such contracting is not unique to Sandisk. [Micron, 2026 Form 10-K, Item 1 “Customers” and MD&A “Strategic Customer Agreements”](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), retrieved November 24, 2026.
- SK hynix reports long-term agreements covering more than 50% of 2027–2028 capacity, with prices reflecting market conditions. [SK hynix, “SK hynix Announces 3Q26 Financial Results,” long-term-agreements section](https://news.skhynix.com/en/q3-2026-business-results/), retrieved November 24, 2026.
- Flash Ventures co-terminates December 31, 2034 absent another extension. [Sandisk, 2026 Form 10-K, Item 1 “Operations,” pp. 8–9 and Note 10, p. 83](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm), retrieved November 24, 2026.

These sources support separating favorable industry economics from Sandisk-specific captivity. The equal 0.15/0.15 allocation remains an explicit judgment because the evidence supplies no frequency for future successful renewals.

### O3 and O4 sensitivities

The review independently confirmed the corrected pre-fade anchors:

| Check | O3 | O4 |
|---|---:|---:|
| Base value | $24.612460 | $26.925409 |
| Minus 100 bp | $27.025103 | $29.263019 |
| Plus 100 bp | $22.682607 | $25.070699 |
| Without borrowing | $24.612460 | $26.925409 |
| Corrected held-ratio value | **$29.363684** | **$28.820934** |

O3 reaches its pre-fade operating-margin peak in period 6 and begins fading in period 7. O4 holds its 8.5% operating margin through period 7 and begins fading in period 8. These anchors follow the original driver arrays in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261125T035124Z-37cd/workings/03-model-dcf.ps1:96>). R2 was therefore correctly applied and has no effect on base values or weighted fair value.

## Final-table checks

- Probabilities total exactly `1.0000000000`, within `1e-9`.
- O1, O6, O2 and O3 use 0.05 increments. O4 and O5 are below 0.10 and use permitted 0.01 increments.
- Every row has a unique ID, name, probability and value.
- Refute’s change log contains O1 and O6 for R1 and O3 and O4 for R2. Compare adopted no findings.
- Using values exactly as printed:

`0.15×315.17 + 0.15×293.98 + 0.45×72.22 + 0.15×24.61 + 0.08×26.93 + 0.02×0.00 = 129.7174`

This rounds to **$129.72**.

- The final JSON was parsed and checked for six rows, exactly three permitted fields per row, matching order, names, probabilities and cent-rounded fair values.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Contracted Durability | 0.15 | $315.17 |
| O6 | Market Durability | 0.15 | $293.98 |
| O2 | Managed Reversion | 0.45 | $72.22 |
| O3 | Contract Fracture | 0.15 | $24.61 |
| O4 | Technology Displacement | 0.08 | $26.93 |
| O5 | Supply Restructuring | 0.02 | $0.00 |
| **Total** |  | **1.00** | **$129.72 weighted** |

## Weighted fair value

**$129.72 per share**

## Findings

No error was found or fixed; no findings rows are added.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

No probability or value changed in Review; no rows are added.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

No outcome was fixed in Review; no rows are added.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Contracted Durability","probability":0.15,"fair_value":315.17},
  {"name":"Market Durability","probability":0.15,"fair_value":293.98},
  {"name":"Managed Reversion","probability":0.45,"fair_value":72.22},
  {"name":"Contract Fracture","probability":0.15,"fair_value":24.61},
  {"name":"Technology Displacement","probability":0.08,"fair_value":26.93},
  {"name":"Supply Restructuring","probability":0.02,"fair_value":0.00}
]
```