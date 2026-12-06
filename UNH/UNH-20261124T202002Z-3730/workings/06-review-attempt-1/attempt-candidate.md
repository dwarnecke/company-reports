# UnitedHealth Group — Review Stage

All four corrected outcome schedules reproduce. No probability, outcome value, sensitivity or schedule requires correction.

One presentation error does require fixing: the earlier $350.06 weighted total used unrounded outcome values. This stage explicitly requires recomputation from the outcome values **as printed**:

`0.40 × $491.62 + 0.35 × $296.99 + 0.20 × $182.38 + 0.05 × $259.89 = $350.065`

Standard financial half-up rounding gives **$350.07**. The exact unrounded schedules still produce $350.064207, explaining the earlier $350.06, but that does not satisfy this stage’s printed-table check.

Calculations and JSON validation are in [06-review-final-checks.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261124T202002Z-3730/workings/06-review-final-checks.ps1).

## Recalculation checks

The four refute-corrected valuations independently reproduced as:

- ID 1: $491.620622 → **$491.62**.
- ID 2: $296.988011 → **$296.99**.
- ID 3: $182.378820 → **$182.38**.
- ID 4: $259.887809 → **$259.89**.

The check covered the TTM baseline, exact period-1 stub, annual owner cash flow, repeated-multiplication discounting, opening-debt interest, terminal reinvestment, terminal value and share division. Every annual balance check remains zero. Because no outcome schedule changed, none is reprinted.

The refute change log also reproduces: all four outcomes moved from their modeled values to the corrected values under R1, with probabilities unchanged. Compare adopted no findings.

The SEC source for R1 was reopened. It reports nine-month revenue of $336.447 billion, operating income of $23.544 billion and the segment figures used to construct the Q4 stub; it also reports Q3 revenue of $112.694 billion and operating income of $6.563 billion. ([SEC Exhibit 99.1, UnitedHealth Group Q3 2026 results](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/earningsrelease3q26unh.htm), statements of operations p. 9 and segment schedules pp. 12–13, retrieved 24 November 2026.) The 37/92 Q4 plus 328/365 FY2027 timing correction and its effects reproduce.

The same exhibit confirms the evidence behind R4’s label-only correction: nine-month GAAP operating income was $23.544 billion versus adjusted operating income of $23.208 billion, so the 10.724073% return calculation is not a fully normalized operating return. No numerical change resulted.

Final integrity checks:

- Probabilities total exactly **1.00**, difference from one zero and therefore below `1e-9`.
- Every probability is a multiple of 0.05.
- Every outcome has an ID, unique name, probability and cent-denominated value.
- Every refute-changed outcome appears in R1’s historical change log.
- The final JSON parses, contains exactly four objects and only `name`, `probability` and `fair_value`.
- JSON values exactly match the final table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Integrated Recovery | 0.40 | $491.62 |
| 2 | Regulated Utility | 0.35 | $296.99 |
| 3 | Execution Relapse | 0.20 | $182.38 |
| 4 | Structural Separation | 0.05 | $259.89 |

**Weighted fair value: $350.07 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The Compare table’s printed values sum to $350.065, which rounds half-up to $350.07 rather than its stated $350.06; reproduced in `06-review-final-checks.ps1`. | Confirmed; applied | **+$0.01/share** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---:|---:|---:|
| No outcome changed | — | — | — |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| No outcome fixed | — | — | — | — |

```json
[
  {"name": "Integrated Recovery", "probability": 0.4, "fair_value": 491.62},
  {"name": "Regulated Utility", "probability": 0.35, "fair_value": 296.99},
  {"name": "Execution Relapse", "probability": 0.2, "fair_value": 182.38},
  {"name": "Structural Separation", "probability": 0.05, "fair_value": 259.89}
]
```