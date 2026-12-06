# CTVA — Review

No error requires fixing. Refute’s changes reproduce, Compare made no further changes, and no schedules are reprinted.

Independent checks found:

- A–D recompute to $17.7971, $12.6729, $6.0755 and $11.5884 respectively. E’s $(1.0222) unfloored recovery correctly floors to zero.
- P10 net investment now equals `(g/R) × NOPAT` in every going-concern outcome.
- Refute effects reproduce: R1 $(0.4249), R2 $(0.0985), R3 +$0.0239, totaling $(0.4994) per weighted share.
- The filing reports $4,106 million receivables, $2,661 million inventory, $2,514 million payables and $67 million deferred revenue. Note 8 includes indemnification assets in receivables, while Note 12 specifically identifies the $76 million litigation-indemnification asset. Corrected operating NWC is therefore $4,110 million. [SEC pro forma balance sheet, page 3](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm), [interim statements, Notes 8 and 12](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm)
- Reported debt of $1,004 million, equity of $11,881 million, NCI of $239 million, cash of $1,798 million and securities of $1 million give invested capital of $11,325 million and `L = 8.865342%`.
- Probabilities sum to exactly 1.0000000000 and comply with the Weigh-stage increments.
- Using the displayed values, weighted value is $12.8807, which rounds to $12.88. Using unrounded schedules gives $12.8804, also $12.88.
- Every R1–R3 change to A–D appears in Refute’s change log.
- The final JSON parses, contains exactly the required fields and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Innovation compounds | 0.30 | $17.80 |
| B | Scale replacement | 0.45 | $12.67 |
| C | Commercial erosion | 0.15 | $6.08 |
| D | Legacy overhang | 0.08 | $11.59 |
| E | Distress | 0.02 | $0.00 |

**Weighted fair value: $12.88 per share**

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
  {"name":"Innovation compounds","probability":0.30,"fair_value":17.80},
  {"name":"Scale replacement","probability":0.45,"fair_value":12.67},
  {"name":"Commercial erosion","probability":0.15,"fair_value":6.08},
  {"name":"Legacy overhang","probability":0.08,"fair_value":11.59},
  {"name":"Distress","probability":0.02,"fair_value":0.00}
]
```