# 06 Review · The Clorox Company

**The final probability-weighted fair value is $77.25 per diluted NYSE CLX common share as of November 30, 2026.** The review found no errors requiring a fix. Refute applied two corrections to the supporting analysis. Compare adopted no valuation changes.

- **R1 · FY2027 guidance comparison.** Clorox’s September 10-Q gives adjusted EBIT of **$284 million**, from $207 million of pretax earnings plus $52 million of interest expense, less $1 million of interest income, plus $26 million of acquisition and integration costs. Substituting that amount for the reconstructed $285.8262 million reproduces the corrected fiscal-year EPS checks of **$6.01 for A, $5.88 for B and $5.24 for C**. The September quarter precedes the December start of period 1. The correction changes the guidance comparison and has a **$0.00** weighted valuation effect. [Clorox, September 2026 Form 10-Q, Non-GAAP Financial Measures, adjusted EBIT reconciliation, retrieved November 30, 2026](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)
- **R2 · Griffin litigation.** Chemours’s filing names Clorox among the defendants in the April 2026 PFAS suit and records its August transfer to federal multidistrict litigation. The disclosure gives no Clorox-specific amount or payment schedule. It supports recording the exposure with a **$0.00** weighted valuation effect. [Chemours, September 2026 Form 10-Q, Commitments and Contingent Liabilities, City of Griffin paragraphs, retrieved November 30, 2026](https://www.sec.gov/Archives/edgar/data/1627223/000162722326000035/cc-20260930.htm)

I reran all four outcomes from the recorded drivers and reproduced each per-share value to the cent. The going-concern checks covered period-end cash flows, discount factors and terminal reinvestment. The restructuring check reproduced **−$7.89** per share before the common-equity floor and **$0.00** after it. The probabilities follow the 0.05 increments and sum to **1.0000000000**. The printed rows yield **$77.2540**, and the unrounded model yields **$77.25236699**. Both round to **$77.25**. The JSON parses and matches the four outcome rows. [06-review-outcomes.ps1](C:/Users/Dylan/projects/company-reports/CLX/CLX-20261130T210937Z-8075/workings/06-review-outcomes.ps1)

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Institutional Platform | 0.25 | $102.69 |
| B | Retail Recovery | 0.45 | $87.07 |
| C | Shelf Erosion | 0.25 | $49.60 |
| D | Creditor Restructuring | 0.05 | $0.00 |

**Weighted fair value** · **$77.25**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

### Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Institutional Platform", "probability": 0.25, "fair_value": 102.69},
  {"name": "Retail Recovery", "probability": 0.45, "fair_value": 87.07},
  {"name": "Shelf Erosion", "probability": 0.25, "fair_value": 49.60},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```