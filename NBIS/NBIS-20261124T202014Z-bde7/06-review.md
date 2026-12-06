# Nebius Group N.V. — Review

No errors require fixing. The independent recomputation in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261124T202014Z-bde7/workings/06-review-recompute.ps1) reproduces the refute-stage corrections and compare made no changes.

## Recalculation

R1’s period-1 capex recomputes as:

- Remaining FY2026: `(27,000 − 15,430.7) × 37/92 = $4,652.870652 million`
- First 328 days of FY2027: `42,500 × 328/365 = $38,191.780822 million`
- Corrected period-1 capex: **$42,844.651474 million**

Nebius’s filed guidance supports approximately $27 billion FY2026 capex and $40–$45 billion FY2027 capex. [Nebius, Q3 2026 shareholder letter, lines 101–104](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm). Reported nine-month cash capex was $15,430.7 million. [Nebius, Q3 financial statements, F-7, line 341](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm). Retrieved November 24, 2026.

R1’s weighted effect independently reproduces at **−$0.204332 per share**.

R2’s share count recomputes as:

`323.387949 + 0.010795 = 323.398744 million shares`

The reopened Form 4 reports 10,795 RSUs granted November 18, each representing one Class A share. [Nebius, Form 4 filed November 20, transaction table and footnote 1](https://www.sec.gov/Archives/edgar/data/1513845/000151384526000156/xslF345X06/form4.xml). Retrieved November 24, 2026.

R2’s weighted effect independently reproduces at **−$0.000351 per share**.

Final recomputed values are:

- O1: **$35.035868** per share; PV of periods 1–10 **−$16,136.049418 million**, PV of terminal value **$20,167.705162 million**, and excess assets **$7,298.900000 million**.
- O2: **$0.00** after flooring; **−$121.499550** unfloored.
- O3: **$0.00** after flooring; **−$109.428535** unfloored.
- O4: **$0.00** after flooring; gross recovery **$19,266.805 million**, claims **$30,232.100 million**, and **−$33.906424** per share unfloored.

No schedule changed during review, so none is reprinted.

## Final checks

- Probabilities sum to exactly **1.000000000000**, within `1e-9`.
- Every probability is a multiple of 0.05.
- Every outcome has an ID, name, probability and value.
- The prior change log contains R1 rows for O1/O2 and R2 rows for O1–O4.
- From the values printed below: `0.30 × $35.04 = $10.512`, which rounds to **$10.51**.
- The exact unrounded weighted value remains **$10.510760**.
- The final JSON parses, has exactly three permitted fields per outcome, contains four outcomes and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated platform | 0.30 | $35.04 |
| O2 | Capacity supplier | 0.45 | $0.00 |
| O3 | Buildout stumble | 0.20 | $0.00 |
| O4 | Restructuring | 0.05 | $0.00 |

**Weighted fair value: $10.51 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Integrated platform","probability":0.30,"fair_value":35.04},
  {"name":"Capacity supplier","probability":0.45,"fair_value":0.00},
  {"name":"Buildout stumble","probability":0.20,"fair_value":0.00},
  {"name":"Restructuring","probability":0.05,"fair_value":0.00}
]
```