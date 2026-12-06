# Vertiv Holdings Co. — Review

The final model passes review with **no further corrections**. No schedules are reprinted because none changed.

The independent check is reproducible in [06-review-final-check.ps1](/C:/Users/Dylan/projects/company-reports/VRT/VRT-20261110T211347Z-4e38/workings/06-review-final-check.ps1).

## Independent recomputation

The Review rebuilt O1–O4 from their regional growth, margin, D&A, capex, working-capital, reinvestment, tax, interest and financing drivers. Instead of reusing Refute’s terminal formula, it explicitly rolled forward another 500 years. The remaining terminal-tail bound was at most $0.000000000141 per share.

| Outcome | Refute value, unrounded | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 Architecture leader | 248.840044334 | 248.840044333 | −0.000000000141 |
| O2 Balanced scaling | 119.982057348 | 119.982057348 | −0.000000000005 |
| O3 Execution overload | 60.815964611 | 60.815964611 | <0.000000000001 |
| O4 Buildout reversal | 29.856934843 | 29.856934843 | <0.000000000001 |
| O5 Financial distress | 0.000000000 | 0.000000000 | 0.000000000 |

O5 also reproduces independently: P1 owner cash is −$2,635.180, unfloored equity is −$897.277, and the common-equity floor produces $0.00.

The touched baseline reproduces as follows:

| Line | Review amount |
|---|---:|
| TTM revenue | 13,116.6 |
| TTM net income attributable to common | 2,098.0 |
| TTM D&A | 419.7 |
| TTM capex | 525.3 |
| TTM working-capital investment; negative is release | (1,046.5) |
| TTM net borrowing | 6.8 |
| Raw owner cash | 3,045.7 |
| Owner cash after identified acquisitions and affiliate investment | 1,749.5 |

## Applied-finding check

The recorded sources were reopened on November 10, 2026. Every applied Refute finding remains supported and its effect reproduces.

| Finding | Review result |
|---|---|
| R1 rate correction | Treasury’s November 10 row supports 4.98%, and Damodaran’s recorded November ERP remains 4.41%. Recomputed effects are O1 −$4.697874, O2 −$1.889346, O3 −$0.948164, O4 −$0.465073 and weighted −$2.391439. |
| R2 terminal correction | The explicit 500-year roll-forward independently reproduces the correction: O1 −$4.062924, O2 −$3.002019, O3 −$2.029867, O4 −$0.661544 and weighted −$2.843292. |
| R3 NOPAT disclosure | Confirmed as disclosure-only; the valuation schedules do not use the misstated return measure. Effect remains $0.00. |
| R4 O3 rolling window | Corrected rolling-window rule remains satisfied by multiple P2 indicators. No outcome reassignment or value effect. |
| R5 UIG closing date | Vertiv’s transaction-specific Form 8-K supports October 27, 2026. The payment was already deducted before the valuation date; effect remains $0.00. |
| R8 sensitivity label | The calculation freezes P5 ratios and is correctly labeled “P5-ratios-held.” No valuation effect. |
| R9 Polar evidence | The recorded Vertiv and Polar sources support the live DRA01 deployment and planned DRA02/HER01 projects, but not leadership economics. Rationale-only treatment remains supported. |
| R10 Infineon agreement | The recorded announcement supports a three-year arrangement but discloses no exclusivity, price advantage or minimum volume. Rationale-only treatment remains supported. |

All affected outcomes appear in the Refute change log with their before-and-after values. Compare adopted no discrepancies and therefore required no additional change-log rows.

## Final consistency checks

- Probability sum: **1.000000000000**.
- Unrounded weighted value: **$137.141544613**.
- Weighted value using displayed outcome values: **$137.141600**, also rounding to $137.14.
- IDs O1–O5 are present and unique.
- Every outcome has a name, numeric probability and numeric fair value.
- The JSON parses as five objects, has unique IDs and numeric probability/value fields, and matches the displayed table.
- The ordered partition remains mutually exclusive: O5 is tested first, then O4, O3 and O1; O2 receives every residual future. The residual rule remains jointly exhaustive.
- No applied finding lacks primary evidence or a reproduced calculation error.
- The existing unapplied limitations—excess assets, terminal moat attribution, customer advances, exact diluted shares and the 41-day balance-sheet gap—remain prior-stage findings, not new Review findings.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Architecture leader | 30% | **$248.84** |
| O2 | Balanced scaling | 42% | **$119.98** |
| O3 | Execution overload | 14% | **$60.82** |
| O4 | Buildout reversal | 12% | **$29.86** |
| O5 | Financial distress | 2% | **$0.00** |

**Weighted fair value: $137.14**

## Ledger

No Review-stage errors or unsupported applied changes were found, so no ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"id":"O1","name":"Architecture leader","description":"Commercial 800VDC, liquid cooling, converged infrastructure and UIG produce documented system pull-through, share gains and rising service attachment while owner-cash margins remain high.","probability":0.30,"fair_value":248.84},
  {"id":"O2","name":"Balanced scaling","description":"Backlog converts and data-center demand grows, but open architectures and strong rivals keep growth, margins and owner-cash returns below the architecture-leader path.","probability":0.42,"fair_value":119.98},
  {"id":"O3","name":"Execution overload","description":"Data-center demand remains healthy, but Vertiv-specific capacity, project, product-qualification, quality or acquisition failures impair conversion, margins and owner cash.","probability":0.14,"fair_value":60.82},
  {"id":"O4","name":"Buildout reversal","description":"A broad AI and data-center buildout reversal causes cancellations, customer-advance refunds, excess inventory and capacity, and an extended owner-cash impairment without restructuring.","probability":0.12,"fair_value":29.86},
  {"id":"O5","name":"Financial distress","description":"A compound operating and financing shock prevents Vertiv from meeting or refinancing obligations and leaves common equity with zero recovery in the representative restructuring path.","probability":0.02,"fair_value":0.00}
]
```