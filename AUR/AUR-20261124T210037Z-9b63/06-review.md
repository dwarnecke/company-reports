# Aurora Innovation, Inc. (NASDAQ: AUR) — Review

**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share amounts.  
**Result:** No errors required fixing. No schedules, outcome values or probabilities change.

## Independent recomputation

Refute finding R1 changed only outcomes A and B. Compare adopted no findings.

Aurora’s reopened Q3 filing reports $8 million cost of revenue, $203 million R&D and $49 million SG&A, totaling **$260 million quarterly [S]**. Annualizing produces the applied **$1.040 billion operating-cost floor [D/J]**. [Aurora Q3 2026 Form 10-Q, lines 758–787](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

The investor-day presentation separately says R&D should remain steady and SG&A should increase, supporting the direction of R1 without claiming the annualization is company guidance. [Aurora 2026 Analyst and Investor Day, slide 44/web lines 334–335](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm). The Q3 shareholder letter also reports a $257 million operating loss and approximately $250 million of expected Q4 cash use. [Aurora Q3 2026 Shareholder Letter, p.11/web lines 185–208](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/db/956/10062/shareholder_letter/26Q3_Shareholder_Letter.pdf).

An independent decimal rebuild reproduced:

| Item | A — Scaled moat | B — Open competition |
|---|---:|---:|
| Value before R1 | $8.197696 | $1.008343 |
| Value after R1 | **$8.088374** | **$0.859229** |
| Per-share effect | $(0.109323) | $(0.149114) |
| PV, periods 1–10 | $3,410.155 | $(969.406) |
| PV terminal value | 13,742.318 | 2,135.003 |
| Period-11 NOPAT | 2,543.154 | 485.077 |
| Period-11 net investment | 593.403 | 182.164 |
| Period-11 owner cash flow | 1,949.751 | 302.913 |
| Terminal value | 33,500.882 | 5,204.689 |

The floor applies to A periods 1–2 and B periods 1–3, exactly as reported by refute. Period-end discounting, the period-10 terminal discount factor, `(g/R) × period-11 NOPAT`, excess assets and the 2,211.447857 million share denominator all reproduce. R1’s probability-weighted effect is **−$0.079520/share**, matching the reported −$0.0795.

The independent work is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261124T210037Z-9b63/workings/06-review-final.ps1).

## Final checks

- Probabilities sum to **1.0000000000**, within `1e-9`.
- Every probability is in a 0.05 step.
- All five outcomes have unique IDs, names, probabilities and values.
- A and B appear in R1’s prior change log with their reproduced before-and-after values.
- Compare made no outcome, probability or value changes.
- Unrounded outcome values produce **$2.322823685/share**.
- Values rounded to cents for the final table and JSON produce `0.25×8.09 + 0.35×0.86 = $2.3235`, which rounds to **$2.32**.
- The final JSON parses, contains exactly `name`, `probability` and `fair_value`, and matches the cent-rounded outcome table.

No finding failed its source, calculation or authorization check. Therefore there are no V findings, no review-stage change-log entries and no sensitivities to restate.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Scaled moat | 0.25 | **$8.09** |
| B | Open competition | 0.35 | **$0.86** |
| C | Industrial reset | 0.20 | **$0.00** |
| D | Safety reversal | 0.10 | **$0.00** |
| E | Funding failure | 0.10 | **$0.00** |

## Weighted fair value

**$2.32 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Scaled moat","probability":0.25,"fair_value":8.09},
  {"name":"Open competition","probability":0.35,"fair_value":0.86},
  {"name":"Industrial reset","probability":0.20,"fair_value":0.00},
  {"name":"Safety reversal","probability":0.10,"fair_value":0.00},
  {"name":"Funding failure","probability":0.10,"fair_value":0.00}
]
```