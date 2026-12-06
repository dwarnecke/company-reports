# FMC Corporation — Review

No errors required fixing. The independently recomputed values, R1 change log, sensitivities, probabilities, weighted value and final JSON all match.

## Recalculation

R1 was the only applied finding after the model stage; Compare adopted no discrepancies. R1 changed O1–O3 by retaining period-10 legacy reinvestment in the terminal year.

The source remains supportive:

- FMC reported **$679.1 million** of net environmental reserves at September 30, 2026, including **$566.0 million long-term**, plus approximately **$304 million** of reasonably possible losses above accruals. [FMC 2026 Q3 Form 10-Q, Note 11, lines 979–1000](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm), retrieved November 26, 2026.
- FMC states that environmental amounts charged against reserves will be spent in future years. Its Pocatello permit includes a $1.5 million annual fee described as presumptively without end, while Middleport cash outflows continue until remediation is complete. [FMC 2025 Form 10-K, cash-flow note lines 1452–1460 and environmental sites lines 2790–2819](https://www.sec.gov/Archives/edgar/data/37785/000003778526000041/fmc-20251231.htm), retrieved November 26, 2026.

An independent implementation rebuilt all ten periods, period-11 cash flow, repeated-multiplication discounting and terminal value from the stated drivers:

- **O1:** PV of explicit cash flows $1,740.66 million; PV of terminal value $1,569.19 million; recomputed **$21.22 per share**.
- **O2:** PV of explicit cash flows $2,395.29 million; PV of terminal value $3,221.21 million; recomputed **$36.00 per share**.
- **O3:** PV of explicit cash flows $1.87 million; PV of terminal value $(555.22) million; unfloored **$(3.55) per share**, correctly floored at zero.
- **O4:** independently recomputed unfloored recovery of **$(16.22) per share**, correctly floored at zero.

R1’s weighted effect reproduces as **$(1.33) per share**, moving the unrounded weighted value from approximately $17.02 to $15.69. Its change log includes every affected outcome. Baseline figures were not changed by R1 and therefore required no baseline correction.

The probabilities sum to exactly **1.00**, are all in 0.05 increments, and differ from 1 by less than `1e-9`. Using the outcome table exactly as printed:

`0.40 × $21.22 + 0.20 × $36.00 + 0.30 × $0.00 + 0.10 × $0.00 = $15.688`, or **$15.69 per share**.

The final JSON parses as a bare four-object array, contains exactly `name`, `probability` and `fair_value`, and matches the table. Because review made no fixes, no schedules, findings, change-log entries or sensitivity rows are added.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Channel reset | 0.40 | $21.22 |
| O2 | Portfolio renewal | 0.20 | $36.00 |
| O3 | Generic decline | 0.30 | $0.00 |
| O4 | Capital restructuring | 0.10 | $0.00 |

**Weighted fair value: $15.69 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Channel reset", "probability": 0.40, "fair_value": 21.22},
  {"name": "Portfolio renewal", "probability": 0.20, "fair_value": 36.00},
  {"name": "Generic decline", "probability": 0.30, "fair_value": 0.00},
  {"name": "Capital restructuring", "probability": 0.10, "fair_value": 0.00}
]
```