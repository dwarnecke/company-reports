# Eli Lilly — Review

No errors require fixing. The corrected outcome values, probabilities, prior change log, sensitivities, weighted value, and final JSON all pass review.

The driver-level recomputation produced:

- W1 $959.10562641
- W2 $476.82507256
- W3 $305.46111684
- W4 $264.49855402
- W5 $320.01514059
- W6 $174.27009707
- W7 $0.00 after flooring

Every operating balance sheet balanced, every terminal investment equaled `(g / R) × period-11 NOPAT`, and discount factors used repeated decimal multiplication. `[D]`

The exact driver-weighted value is **$689.61570933**. Weighting the displayed two-decimal outcome values gives **$689.61930000**. Both round to **$689.62**. `[D]`

## Applied-finding review

- **R1 confirmed:** Lilly reports $91 million of other current assets on the balance sheet and $74 million of short-term investments in Note 8. Removing the $74 million from operating NWC reduces NWC from $15.899 billion to $15.825 billion. The weighted effect reproduces at **−$0.05574428 per share**; W7’s unfloored recovery improves by $29.60 million but remains negative. [SEC/Eli Lilly, September 2026 Form 10-Q, balance sheet p. 7 and Note 8 pp. 15–16](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), retrieved November 26, 2026. `[S/D]`
- **R2 confirmed:** The product-area amounts total $67.169 billion, versus $67.170 billion consolidated, and Lilly states that its tables may not add because of rounding. Reconciling the $1 million residual reproduces the **+$0.00647520** weighted effect. [SEC/Eli Lilly, Form 10-Q, Note 1 p. 9 and product-area table p. 11](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), retrieved November 26, 2026. `[S/D]`
- **R3 confirmed:** Novo Nordisk reported 2025 ROIC of 39.3%, supporting 18% as a separately selected, conservative W1 benchmark. Holding `R=18%` when varying only `r` reproduces W1’s $1,150.55 and $820.54 rate sensitivities. [Novo Nordisk, Annual Report 2025, p. 117](https://annualreport.novonordisk.com/2025/_assets/downloads/novo-nordisk-annual-report-2025.pdf?h=9UdfHgQ-), retrieved November 26, 2026. `[S/D]`

The earlier change log contains R1 rows for W1–W7, R2 rows for W1–W6, and R3 for W1. Compare applied no changes. Probabilities sum exactly to 1.00 and comply with the permitted 0.05/0.01 steps. The final JSON parsed with exactly `name`, `probability`, and `fair_value`, and matches the table.

The reproducible review is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/LLY/LLY-20261127T021726Z-084f/workings/06-review-final.ps1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Platform compounds | 0.55 | $959.11 |
| W2 | Regulated volume | 0.20 | $476.83 |
| W3 | Competitive turnover | 0.10 | $305.46 |
| W4 | Patent breach | 0.05 | $264.50 |
| W5 | Capacity misfire | 0.05 | $320.02 |
| W6 | Safety restriction | 0.04 | $174.27 |
| W7 | Financial restructuring | 0.01 | $0.00 |

**Weighted fair value: $689.62 per share**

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
  {"name": "Platform compounds", "probability": 0.55, "fair_value": 959.11},
  {"name": "Regulated volume", "probability": 0.20, "fair_value": 476.83},
  {"name": "Competitive turnover", "probability": 0.10, "fair_value": 305.46},
  {"name": "Patent breach", "probability": 0.05, "fair_value": 264.50},
  {"name": "Capacity misfire", "probability": 0.05, "fair_value": 320.02},
  {"name": "Safety restriction", "probability": 0.04, "fair_value": 174.27},
  {"name": "Financial restructuring", "probability": 0.01, "fair_value": 0.00}
]
```