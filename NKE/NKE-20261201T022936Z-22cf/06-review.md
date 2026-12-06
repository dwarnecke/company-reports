# 06 Review — NIKE, Inc. (NYSE NKE)

**The reviewed fair value is $24.87 per diluted Class B share as of November 30, 2026.** No review fixes were required. Refute applied two corrections with zero valuation effect, and Compare adopted no changes. All four outcome values and probabilities carry forward.

The independent rebuild reproduced the trailing baseline of $45,891 million in revenue, $3,758 million in operating income and $3,093 million in net income. It also reproduced annual owner cash flows and balanced operating schedules for A–C, with year-end discounting at 9.34% from November 30, 2027 through November 30, 2036. Terminal reinvestment reproduced from `(g / R) × NOPAT` in each case. The unrounded values were $38.238814, $22.151132 and $10.092149 for A, B and C. D’s period-four recovery was negative $1.271156 per share before the equity floor. The rebuilt values and sensitivities match the recorded figures to the cent. [Review calculation script](<C:/Users/Dylan/projects/company-reports/NKE/NKE-20261201T022936Z-22cf/workings/06-review-check.ps1>)

- **R1, dividend bridge.** NIKE reported $613 million in dividends declared and unpaid and $618 million in total dividends payable. The corrected bridge estimates a $613 million cash payment and retains the $5 million residual liability. Estimated gross cash and investments rise from $7,040 million to $7,045 million, while net excess assets remain $5,040 million after operating cash and the residual claim. The payment at the cutoff is a model estimate. The weighted effect reproduces at $0.00. [NIKE, August 2026 Form 10-Q, p. 4 and Note 2 on p. 7, retrieved November 30, 2026](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm)
- **R2, performance sales citation.** Elliott Hill’s prepared remarks confirm the $16 billion FY2026 NIKE Brand Performance sales figure used in B. The source correction leaves the model inputs unchanged and has a weighted effect of $0.00. [NIKE, FY2027 first-quarter earnings transcript, Elliott Hill’s prepared remarks, retrieved November 30, 2026](https://investors.nike.com/financial-information/financial-results/transcript/9591/q1-2027-transcript)

The probabilities sum to exactly 1.00 and meet the required increments. Multiplying the displayed values by their probabilities gives $24.865 exactly. I rounded the positive half-cent up to $24.87. The unrounded model-weighted value of $24.8654167 rounds to the same cent. The JSON parsed successfully and matches the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Broad Brand Recovery | 0.35 | $38.24 |
| B | Performance-Led Portfolio | 0.45 | $22.15 |
| C | Shelf Space Erosion | 0.15 | $10.09 |
| D | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value $24.87 per share**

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
  {"name": "Broad Brand Recovery", "probability": 0.35, "fair_value": 38.24},
  {"name": "Performance-Led Portfolio", "probability": 0.45, "fair_value": 22.15},
  {"name": "Shelf Space Erosion", "probability": 0.15, "fair_value": 10.09},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```