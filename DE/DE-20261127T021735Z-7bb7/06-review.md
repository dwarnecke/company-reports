# Deere & Company — Review

No errors require fixing. Compare adopted no changes, while Refute changed only O5’s unfloored recovery; its final common-equity value remained zero.

The independent review script [06-review-final-checks.ps1](C:/Users/Dylan/projects/company-reports/DE/DE-20261127T021735Z-7bb7/workings/06-review-final-checks.ps1) verified:

- R1’s asset categories add to Deere’s reported consolidated assets of $105.568 billion. The filing reports $77.313 billion of liabilities and shows the relevant divisional eliminations. [Deere, “Deere Reports Net Income of $1.051 Billion for Fourth Quarter, $4.860 Billion for Fiscal Year,” lines 294–335 and 584–643](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), retrieved November 26, 2026.
- Applying the previously stated recovery-rate judgments produces $60.0295 billion of recovered assets, negative $17.2835 billion of common equity and negative $63.87 per share before the floor. The $0.00 floor and R1’s $0.00 weighted effect reproduce.
- Probabilities total exactly `1.0000000000` and comply with the permitted increments.
- The printed outcome values produce `280.6499`, which rounds to $280.65.
- Every outcome has a unique ID, name, probability and value.
- R1 appears in Refute’s change log; Compare adopted no discrepancies.
- The final JSON parses, has exactly the required fields and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform leadership | 0.25 | $368.12 |
| O2 | Cyclical incumbent | 0.50 | $291.58 |
| O3 | Open-stack erosion | 0.15 | $190.93 |
| O4 | Finance retrenchment | 0.08 | $177.38 |
| O5 | Severe restructuring | 0.02 | $0.00 |

## Weighted fair value

**$280.65 per share**

`0.25 × $368.12 + 0.50 × $291.58 + 0.15 × $190.93 + 0.08 × $177.38 + 0.02 × $0.00 = $280.6499`, rounded to **$280.65**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Platform leadership", "probability": 0.25, "fair_value": 368.12},
  {"name": "Cyclical incumbent", "probability": 0.50, "fair_value": 291.58},
  {"name": "Open-stack erosion", "probability": 0.15, "fair_value": 190.93},
  {"name": "Finance retrenchment", "probability": 0.08, "fair_value": 177.38},
  {"name": "Severe restructuring", "probability": 0.02, "fair_value": 0.00}
]
```