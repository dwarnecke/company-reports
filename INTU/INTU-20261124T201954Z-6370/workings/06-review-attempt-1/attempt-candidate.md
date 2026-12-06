# INTU review — 24 November 2026

No review-stage errors were found. The corrected probability-weighted fair value remains **$339.76 per share**. No schedules are reprinted because no outcome changed.

All monetary amounts are USD millions except per-share values. `[S]` is sourced, `[D]` derived, and `[J]` judgment. Sources were retrieved on 24 November 2026. The reproducible review is in [06-review-checks.ps1](/C:/Users/Dylan/projects/company-reports/INTU/INTU-20261124T201954Z-6370/workings/06-review-checks.ps1:1).

## Recalculation

A–D were rebuilt from their drivers, including the corrected reinvestment fade, annual owner-cash-flow identities, operating-balance-sheet identities, repeated-multiplication discount factors, period-11 reinvestment, terminal value and equity value.

| ID | Refute/Compare value | Review value, unrounded | Forecast PV | Terminal PV | Equity value |
|---|---:|---:|---:|---:|---:|
| A | $489.68 | $489.677474 | 48,588.8 | 73,023.5 | 129,771.9 |
| B | $363.23 | $363.231432 | 39,230.1 | 48,872.1 | 96,261.8 |
| C | $177.26 | $177.260330 | 21,076.0 | 17,741.1 | 46,976.6 |
| D | $81.12 | $81.124701 | 6,527.2 | 6,812.4 | 21,499.3 |

Outcome E was also recomputed. Correcting senior-note claims from $5,952 million carrying value to $6,000 million principal increases total claims from $13,347 million to $13,395 million. Unfloored recovery changes from −$8.26 to −$8.44 per share, while floored common equity remains zero `[D]`. The principal and carrying amounts are supported by Intuit Inc., Form 10-Q for the quarter ended 31 October 2026, Note 6, pp. 20–21. [Intuit filing](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm).

## Applied findings rechecked

- **R1:** Periods 6–10 follow the stated five-step transition from period-5 net investment to `(g/R) × period-10 NOPAT`. Period-10 investment is $2,327.6/$2,119.9/$1,364.0/$732.7 million for A–D, followed by period-11 investment of $2,409.0/$2,194.1/$1,411.7/$758.3 million. The corrected outcome values and all sensitivities reproduce. Using the printed outcome values, R1 changes weighted value from $348.5204 to $339.7558, or **−$8.76 per share** `[D]`. [Recorded Refute finding](/C:/Users/Dylan/projects/company-reports/INTU/INTU-20261124T201954Z-6370/04-refute.md:143).
- **R2:** The filing supports using $6,000 million principal in creditor claims. The correction has no effect on floored common equity or weighted value.
- Compare adopted no findings and made no changes, so there was no Compare-stage alteration to recompute. [Compare conclusion](/C:/Users/Dylan/projects/company-reports/INTU/INTU-20261124T201954Z-6370/05-compare.md:123).

## Integrity checks

- Probabilities total exactly **1.000000000** and comply with the permitted increments.
- Every outcome has a unique ID, name, probability and value.
- A–D appear in R1’s change log; E appears in R2’s log with its unchanged floored value.
- Weighted value from the printed table is `339.7558`, rounding to **$339.76**.
- Weighted value from the unrounded recomputation is `339.755886`, also rounding to **$339.76**.
- The final JSON parses, contains five outcomes, has exactly `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Agentic control | 0.30 `[J]` | $489.68 `[D]` |
| B | Workflow incumbent | 0.40 `[J]` | $363.23 `[D]` |
| C | Open unbundling | 0.25 `[J]` | $177.26 `[D]` |
| D | Trust rupture | 0.04 `[J]` | $81.12 `[D]` |
| E | Distress reset | 0.01 `[J]` | $0.00 `[D]` |

## Weighted fair value

**$339.76 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

No review error was found or fixed; therefore there are no V findings.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

No review-stage probability or value changed.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

No outcome was fixed during review, so no sensitivity row is required.

```json
[
  {"name": "Agentic control", "probability": 0.30, "fair_value": 489.68},
  {"name": "Workflow incumbent", "probability": 0.40, "fair_value": 363.23},
  {"name": "Open unbundling", "probability": 0.25, "fair_value": 177.26},
  {"name": "Trust rupture", "probability": 0.04, "fair_value": 81.12},
  {"name": "Distress reset", "probability": 0.01, "fair_value": 0.00}
]
```