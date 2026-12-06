# 07 Review — Quantinuum Inc. (Nasdaq: QNT)

The December 1, 2026 probability-weighted fair value is **$1.65 per diluted Class A equivalent**. No fixes were needed.

I independently rebuilt the forecasts from their drivers, including the trailing baseline, first-period timing, annual balance sheets, discounting and terminal values. Research Supplier recomputed to **$2.822092**, Competitive Utility to **$0.00** after flooring, and Protected Platform to **$0.367810**. These reproduce refute’s and compare’s published values of $2.822, $0.000 and $0.368 at their reporting precision. Software Pivot and Financial Failure also reproduced. [PowerShell review calculation](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T062259Z-e123/workings/07-review-check.ps1)

- **R1.** The reopened sources support the distinction between existing franchise advantages and a barrier protecting new investment after 2036. The prospectus limits DRS exclusivity to specified IP, RIKEN provides parallel access to competing systems, and DARPA documents rival development paths. Setting Protected Platform’s terminal return on new capital to 9.55% reproduces its move from **$1.484696 to $0.367810**, a **−$0.167533** effect on weighted fair value. [Quantinuum, IPO prospectus, pp. 75–76 and 160](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), [RIKEN, JHPC-quantum test-user account terms](https://www.r-ccs.riken.jp/en/outreach/topics/20261009-1/index.html), [DARPA, QBI performer roster](https://www.darpa.mil/research/programs/quantum-benchmarking-initiative). Retrieved December 1, 2026.
- **C13.** The issuer confirms the Qatar venture and an investment ceiling covering technology and workforce development. The SEC exhibit lists Quantara at 49% ownership. These records support the prospect in R, C and U without establishing a cash flow to add. The change logs reconcile, and the valuation effect reproduces at **$0.00**. [Quantinuum, Al Rabban venture announcement, May 14, 2025](https://www.quantinuum.com/press-releases/joint-venture-to-accelerate-quantum-computing-adoption-in-qatar), [Quantinuum, Form S-1/A Exhibit 21.1, Qatar entities](https://www.sec.gov/Archives/edgar/data/2110105/000162828026037917/exhibit211-sx1a.htm). Retrieved December 1, 2026.

The probabilities sum exactly to **1.00** and follow weigh’s 0.05 increments. The printed values produce **$1.6515** before rounding, and the unrounded model produces **$1.652029527**. Both round to $1.65. The final JSON parsed as a five-object array with the required fields and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| R | Research Supplier | 0.45 | $2.82 |
| C | Competitive Utility | 0.20 | $0.00 |
| U | Protected Platform | 0.15 | $0.37 |
| P | Software Pivot | 0.10 | $3.27 |
| F | Financial Failure | 0.10 | $0.00 |

**Weighted fair value $1.65**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---|---|---|---|

```json
[
  {"name": "Research Supplier", "probability": 0.45, "fair_value": 2.82},
  {"name": "Competitive Utility", "probability": 0.20, "fair_value": 0.00},
  {"name": "Protected Platform", "probability": 0.15, "fair_value": 0.37},
  {"name": "Software Pivot", "probability": 0.10, "fair_value": 3.27},
  {"name": "Financial Failure", "probability": 0.10, "fair_value": 0.00}
]
```