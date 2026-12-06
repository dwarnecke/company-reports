# Adobe Inc. — Review Stage

No error requiring a review-stage fix was found. Refute changed all four outcomes through finding R1; Compare adopted no discrepancies. The corrected values, probabilities, sensitivities, change-log entries and JSON all reproduce.

## Recalculation and evidence checks

The review independently rebuilt the four corrected DCFs in [06-review-checks.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261124T201946Z-3ff8/workings/06-review-checks.ps1:55) using decimal arithmetic and repeated multiplication of discount factors.

The filing-derived baseline was unchanged and reproduced as follows [D], in USD millions:

- Revenue: `$23,769 + $19,776 − $17,575 = $25,970`.
- Operating income: `$8,706 + $7,010 − $6,445 = $9,271`; normalized operating income remains `$9,458`.
- Net income `$7,284`; D&A `$766`; capex `$214`; working-capital investment `$(498)`; other reinvestment `$1,558`.
- The source statements were Adobe Inc., FY2025 Form 10-K, Item 8, Consolidated Statements of Income and Cash Flows, and Q3 FY2026 Form 10-Q, Part I Item 1, Condensed Consolidated Statements of Income and Cash Flows, retrieved November 24, 2026. The annual filing reports FY2025 operating income of `$8,706` and net income of `$7,130`; the interim filing reports nine-month revenue of `$19,776` versus `$17,575`, and the acquisition, capex and other-investment cash flows used in the bridge. [Adobe FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm), [Adobe Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

The recomputation retained `r = 9.33%`, `g = 3.50%`, 389.0 million shares, `$4,766.98` million excess assets, `L = 47.627174%`, and terminal returns of 22.95%, 15.00%, 12.00% and 9.33% for A through D, respectively.

R1 was reopened against the original schedules and reproduced. Original period-10 net investment was `$(84.2)`, `$(488.6)`, `$159.2` and `$65.0` million, despite period-11 requirements of `$3,273.5`, `$2,966.2`, `$3,170.7` and `$1,194.7` million. The applied correction fades period 6–10 other reinvestment to the model’s own `(g/R) × NOPAT` terminal requirement. Corrected period-10 net investment is `$3,162.8`, `$2,865.9`, `$3,063.5` and `$1,154.3` million; each grows exactly 3.5% into period 11. This confirms, rather than reverses, R1. See the original terminal formula in [03-model.md](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261124T201946Z-3ff8/03-model.md:227) and the correction in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261124T201946Z-3ff8/workings/04-refute-recompute.ps1:137).

The independently recomputed unrounded per-share values were:

- A: `$593.457175`.
- B: `$366.187511`.
- C: `$289.422632`.
- D: `$101.546834`.

All match the corrected table to the cent. Period 1 was discounted once from November 24, 2026, and period 10 ten times. Every annual balance sheet and equity roll closed within `$0.01` million. All sixteen reported sensitivities also reproduced to the cent.

R1 reduced the unrounded weighted value by `$7.405425`, or `$7.41` per share. The apparent `$7.40` difference between the separately rounded old and new weighted totals is only rounding and is not an error.

Probabilities total exactly `1.00`, all use 0.05 increments, and every R1-changed outcome appears in the prior change log. The weighted value calculated from the printed figures is:

`0.30 × $593.46 + 0.35 × $366.19 + 0.15 × $289.42 + 0.20 × $101.55 = $369.9275`, which rounds to `$369.93` [D].

No schedules are reprinted because none changed in this review. Probabilities remain outcome judgments [J]; per-share values and the weighted value are derived [D].

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Content Platform | 0.30 | $593.46 |
| B | Professional Stronghold | 0.35 | $366.19 |
| C | Enterprise Pivot | 0.15 | $289.42 |
| D | Workflow Unbundling | 0.20 | $101.55 |

**Weighted fair value: $369.93**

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
  {"name": "Content Platform", "probability": 0.30, "fair_value": 593.46},
  {"name": "Professional Stronghold", "probability": 0.35, "fair_value": 366.19},
  {"name": "Enterprise Pivot", "probability": 0.15, "fair_value": 289.42},
  {"name": "Workflow Unbundling", "probability": 0.20, "fair_value": 101.55}
]
```