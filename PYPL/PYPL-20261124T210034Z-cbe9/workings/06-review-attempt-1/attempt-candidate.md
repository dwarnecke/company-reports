# PayPal Holdings, Inc. — Final Review

## Review conclusion

The numerical valuation passes the final recomputation. Probability-weighted fair value remains **$91.98 per share**.

One nonnumerical error was fixed: the refute stage replaced the established outcome names with new shorthand and broadened D from “Strategic sale” to “Ownership change” without a finding or change-log entry. The original weigh/model names have been restored. No probability, cash flow, sensitivity or per-share value changes.

The final validation is reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/PYPL/PYPL-20261124T210034Z-cbe9/workings/06-review-final.ps1).

## Recalculation

Every outcome changed by refute was rerun from its drivers, including the corrected November-to-November timing, post-quarter cash estimate, operating balance sheet, discount factors, terminal reinvestment and per-share calculation.

| ID | Refute value | Recomputed raw value | Recomputed rounded value | Period-11 net investment | Maximum balance error |
|---|---:|---:|---:|---:|---:|
| A | $133.38 | $133.381905 | $133.38 | $2,304.695 | $0.00 |
| B | $94.96 | $94.959396 | $94.96 | $1,829.822 | $0.00 |
| C | $48.41 | $48.411778 | $48.41 | $703.672 | $0.00 |
| D | $94.96 | $94.959396 | $94.96 | Inherits B | $0.00 |
| E | $0.00 | -$8.203225 before floor | $0.00 after floor | Not applicable | Not applicable |

For A–C, period-11 investment exactly reproduces:

\[
(g/R)\times\text{period-11 NOPAT}
\]

Discount factors were rebuilt through repeated decimal multiplication. The 10% two-period check returned exactly 1.21.

## Applied-finding checks

### R1 — Forecast timing

The original model’s exact weighted value was $92.388740. Rebuilding each period as 37 days of the earlier fiscal year plus 328 days of the later fiscal year, before the cash correction, produced $92.335785.

\[
92.335785-92.388740=-0.052955
\]

This reproduces R1’s **-$0.05 per-share** rounded effect. Inspection also confirmed that the calendar array begins with FY2026 at element zero, so period 1 correctly reads FY2027 at element one.

### R2 — SBC baseline

The sources continue to support the corrected SBC figures:

- FY2025 expense: $1,084 million
- 9M2026 expense: $846 million
- 9M2025 expense: $851 million

Thus:

\[
1{,}084+846-851=\$1{,}079\text{ million}
\]

The corresponding cash-flow adjustments were $1,002 million, $767 million and $792 million, producing the previously reported but incorrectly labeled $977 million.

Source: PayPal, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm), cash-flow statement p.61 and Note 15 p.112; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm), cash-flow statement pp.9–10 and Note 15 pp.44–45; reopened 24 November 2026.

The correction still has no valuation effect because forecast operating margins already expense SBC and owner cash flow does not add it back.

### R3 — Post-quarter repurchase cash

The filing reports 837 million shares at 30 September, 830,658,298 shares at 21 October, and an average 9M2026 repurchase cost of $47.78. Applying the refute stage’s stated estimation convention gives:

\[
(837.000-830.658298)\times47.78=\$303.006522\text{ million}
\]

This equals $0.360869 per diluted share. Applied to the 0.99 aggregate probability of outcomes A–D, its exact weighted effect is:

\[
-0.99\times0.360869=-\$0.357260
\]

This reproduces the reported **-$0.36 per-share** effect and corrected excess assets of **$8,511.993 million**.

Source: PayPal, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm), cover page, balance sheet p.4, stockholders’ equity p.7 and Note 14 p.43; reopened 24 November 2026.

The filing does not disclose exact gross post-quarter repurchases, issuances or trade prices, but the applied amount remains consistent with the explicitly stated estimation convention. It is not a newly discovered calculation error.

## Final-table checks

- Probabilities sum to exactly **1.00**, within 1e-9.
- A–C use 0.05 probability steps; D and E use permitted 0.01 steps.
- All five outcomes have a unique ID, name, probability and value.
- Refute’s value changes for A–D appeared in its change log.
- Compare adopted no discrepancies and changed no outcomes.
- The printed outcome values produce:

\[
0.25(133.38)+0.45(94.96)+0.25(48.41)+0.04(94.96)+0.01(0)
=\$91.9779
\]

Rounded to cents, weighted fair value is **$91.98**.

- Using the unrounded model outputs produces $91.978525, also **$91.98**.
- The final JSON parses, contains exactly five objects, uses only `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated renewal | 0.25 | $133.38 |
| B | Infrastructure pivot | 0.45 | $94.96 |
| C | Ecosystem squeeze | 0.25 | $48.41 |
| D | Strategic sale | 0.04 | $94.96 |
| E | Distress restructuring | 0.01 | $0.00 |
| **Total** |  | **1.00** |  |

**Weighted fair value: $91.98 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute and compare substituted new outcome names—and broadened D to “Ownership change”—without a supporting finding or change log; the defined names in the weigh and model outcome tables were restored. | Confirmed—fixed | $0.00/share |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A — Integrated renewal | $158.12 | $115.44 | $124.19 | $128.94 |
| B — Infrastructure pivot | $109.89 | $83.85 | $88.47 | $91.84 |
| C — Ecosystem squeeze | $53.22 | $44.62 | $46.53 | $47.47 |
| D — Strategic sale | $109.89 | $83.85 | $88.47 | $91.84 |
| E — Distress restructuring | N/A | N/A | N/A | N/A |

```json
[
  {"name": "Integrated renewal", "probability": 0.25, "fair_value": 133.38},
  {"name": "Infrastructure pivot", "probability": 0.45, "fair_value": 94.96},
  {"name": "Ecosystem squeeze", "probability": 0.25, "fair_value": 48.41},
  {"name": "Strategic sale", "probability": 0.04, "fair_value": 94.96},
  {"name": "Distress restructuring", "probability": 0.01, "fair_value": 0.00}
]
```