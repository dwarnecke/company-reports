# Anthropic, PBC — Review

## Review result

No arithmetic, transcription, formula, schedule, outcome-table, change-log, or JSON errors require correction. No larger unsupported change was identified. Accordingly:

- No schedules changed or are reprinted.
- The refute-stage values remain in force.
- The compare stage adopted no discrepancies.
- Probabilities remain unchanged and total exactly 1.000000000000.
- The exact probability-weighted value is $40.374349326 per share, or **$40.37** to the cent.

Calculations were reproduced with decimal arithmetic in [06-review-audit.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261115T074401Z-b434/workings/06-review-audit.ps1).

## Baseline and applied-change verification

The filing figures underlying every applied finding were rechecked against Anthropic, PBC’s Form S-1/A No. 2, retrieved November 15, 2026 at 03:18 CST.

| Finding | Primary evidence and reproduced calculation | Result |
|---|---|---|
| R1 | Cash and investments of $131.845bn and pro forma cash and investments of $212.684bn imply $80.839bn of offering cash. With the $70.700bn minimum operating balance, corrected excess assets are $212.684bn − $70.700bn = **$141.984bn derived**. [S-1/A, pp. 28–29 and 127–131](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) | Confirmed |
| R2 | The offering triggers an estimated **$14.200bn sourced SBC charge**. It remains an expense without an owner-cash addback. [S-1/A, pp. 130–131 and 187–188](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) | Confirmed |
| R3 | The filing reports a 6.6% lease rate and gross payments of $121m in 2026, $438m in 2027, $422m in 2028 and $406m in 2029. Allocation to valuation-year periods reproduced gross payments of $443.300m, $424.016m and $408.016m and principal repayments of $332.816m, $335.498m and $341.641m. [S-1/A, Note 7, pp. F-35–F-36](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) | Confirmed |
| R4 | Approximately $77bn of potential partner funding remains conditional, with draw conditions and default provisions supporting an outcome in which the offering closes before later financing failure. [S-1/A, pp. 174–177](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) | Confirmed |

The applied weighted transitions reproduce as follows:

| Finding | Weighted value before | Signed effect | Weighted value after |
|---|---:|---:|---:|
| Starting model | — | — | $36.763173723 |
| R1 | $36.763173723 | +$4.263735322 | $41.026909045 |
| R2 | $41.026909045 | −$0.650363463 | $40.376545582 |
| R3 | $40.376545582 | −$0.002196256 | $40.374349326 |
| R4 | $40.374349326 | $0 | $40.374349326 |

Every R1–R4 value transition appears in the refute-stage change log and reproduces to its displayed four decimals. The compare stage adopted no findings, so it introduced no additional transition requiring recalculation.

## Independent valuation recomputation

Each outcome was rebuilt from its owner-cash drivers using repeated decimal discount factors. For O1–O3, terminal value was independently recomputed as terminal owner cash divided by `r − g` and discounted through period ten. O4 retains zero terminal value and zero common recovery; its positive value consists of separately valued excess assets less discounted pre-event owner funding.

| ID | PV of owner cash | PV of terminal value | Equity value | Recomputed per-share value | Earlier value |
|---|---:|---:|---:|---:|---:|
| O1 | $367,352.105m | $1,123,938.968m | $1,633,275.072m | $90.672051984 | $90.672051984 |
| O2 | $63,386.982m | $293,266.294m | $498,637.276m | $27.682088446 | $27.682088446 |
| O3 | $(125,245.492)m | $38,801.891m | $55,540.399m | $3.083351983 | $3.083351983 |
| O4 | $(106,273.769)m | $0 | $35,710.231m | $1.982470661 | $1.982470661 |

All recomputed values match exactly within the script’s decimal tolerances.

## Change log

No review finding changes an outcome, probability, or value. The refute-stage change log remains complete, and the compare stage’s “no discrepancy adopted” entry remains correct.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agent Standard | 0.30 | $90.67 |
| O2 | Multi-Model Utility | 0.45 | $27.68 |
| O3 | Capacity Overhang | 0.20 | $3.08 |
| O4 | Funding Restructuring | 0.05 | $1.98 |

**Weighted fair value: $40.37 per share.**

The unrounded model calculation is $40.374349326. Weighting the cent-rounded JSON values produces $40.372000000, which also rounds to $40.37.

## Ledger

No review errors or unsupported larger changes were found; no ledger rows are added.

```json
[
  {"name": "Agent Standard", "probability": 0.30, "fair_value": 90.67},
  {"name": "Multi-Model Utility", "probability": 0.45, "fair_value": 27.68},
  {"name": "Capacity Overhang", "probability": 0.20, "fair_value": 3.08},
  {"name": "Funding Restructuring", "probability": 0.05, "fair_value": 1.98}
]
```