# Netflix, Inc. (NFLX) — Review stage

The corrected DCFs and prior findings reproduce. I found one presentation calculation error: the displayed outcome values sum to **$61.67**, not the previously reported $61.66. No outcome, probability, operating schedule, or sensitivity changes.

Amounts are USD millions except per-share values. Sources were retrieved November 26, 2026.

## Recalculation

I reran the model using decimal arithmetic and repeated-multiplication discount factors. The calculation used `r = 9.26%`, 4,195.127 million diluted shares, $4,667.953 million excess assets, and the corrected refute-stage schedules.

The TTM baseline independently rederived as FY2025 plus 9M 2026 less 9M 2025 was:

| Line | Recomputed TTM |
|---|---:|
| Revenue | $49,734.633 |
| Operating income | $15,564.870 |
| Net income | $14,766.653 |
| D&A, including content amortization | $17,921.087 |
| Capex | $932.875 |
| SBC | $540.064 |

These amounts reproduce from Netflix’s FY2025 statements and September 2026 filing. [SEC 2025 Form 10-K, statements pp. 39–43](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm); [SEC September 2026 Form 10-Q, statements pp. 3–6](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm).

### Changed-outcome recomputation

| ID | Period-1 revenue | PV periods 1–10 | Terminal value at P10 | PV terminal value | Earlier per-share value | Recomputed value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $55,840.495 | $118,136.832 | $449,511.574 | $185,408.191 | $73.469284 | $73.469284 |
| O2 | $57,026.651 | $129,658.550 | $632,596.320 | $260,924.404 | $94.216673 | $94.216673 |
| O3 | $53,878.383 | $92,110.533 | $240,320.924 | $99,124.183 | $46.697673 | $46.697673 |
| O4 | $51,104.979 | $67,113.696 | $110,357.500 | $45,518.704 | $27.961097 | $27.961097 |

Each per-share difference is zero at the stored decimal precision. Period 1 continues to combine the remaining 35 days of Q4 2026 with 330 days of FY2027.

Owner-cash-flow identities and operating balance sheets balance within $0.000001 million. The corrected reinvestment fades also enter the terminal period without a material discontinuity:

| ID | Period-10 net investment | Period-11 `g/R × NOPAT` |
|---|---:|---:|
| O1 | $5,999.463 | $5,999.445 |
| O2 | $9,022.894 | $9,022.918 |
| O3 | $3,464.015 | $3,464.007 |
| O4 | $1,622.385 | $1,622.368 |

No schedule changed in this review, so no schedules are reprinted.

## Applied-finding review

- **R1 holds.** The original period-10-to-terminal reinvestment discontinuities reproduce, while the corrected amounts above converge. Netflix’s $25.223 billion of content obligations, including $19.6 billion not recognized on the balance sheet, supports recurring content reinvestment. The allocation and linear fade remain judgments, but the need to reconcile explicit and terminal reinvestment is a reproduced model requirement. [SEC September 2026 Form 10-Q, Note 9, p. 19](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm). R1’s weighted effect reproduces at **−$0.814651 per share**.

- **R2 holds.** Netflix reduced expected 2026 advertising revenue from approximately $3.0 billion to $2.7 billion because product capabilities were developing more slowly; it also reports only one operating segment and no advertising return on invested capital. Alphabet’s YouTube discussion supports the qualitative flywheel, not a numerical return benchmark. Removing O2’s unsupported incremental return premium therefore remains warranted; the retained 18% is still a judgment. [Netflix Q3 2026 shareholder letter, p. 2](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm); [SEC Form 10-Q, Note 12, p. 25](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm); [Alphabet Q3 2026 earnings call, YouTube section](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/). R2’s weighted effect reproduces at **−$0.160722 per share**.

- **R3 holds.** Suppressing debt repayments along with new borrowing was a formula error. The corrected O4 no-new-borrowing sensitivity reproduces at **$27.169228**, versus the erroneous $27.600179. It does not affect O4’s base value.

- Compare adopted no discrepancies, so it made no outcome, probability, or value changes requiring reversal.

## Integrity checks

- Probabilities total exactly **1.00** and all use 0.05 steps.
- Every outcome has an ID, name, probability, and value.
- O1–O4 all appear in the refute-stage change log; O5 was unchanged.
- The JSON parses and contains exactly `name`, `probability`, and `fair_value`.
- Using unrounded DCF values gives $61.6642066, which rounds to $61.66. However, the required check uses the outcome values **as printed**:  
  `0.45×73.47 + 0.15×94.22 + 0.25×46.70 + 0.10×27.96 + 0.05×0.00 = 61.6655`, which rounds to **$61.67**. V1 corrects the final displayed result and makes it consistent with the table and JSON.

Calculations are reproducible in [06-review-final-audit.ps1](/C:/Users/Dylan/projects/company-reports/NFLX/NFLX-20261127T021731Z-31be/workings/06-review-final-audit.ps1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core Compounds | 0.45 | $73.47 |
| O2 | Ad Flywheel | 0.15 | $94.22 |
| O3 | Attention Ceiling | 0.25 | $46.70 |
| O4 | Moat Erosion | 0.10 | $27.96 |
| O5 | Funding Break | 0.05 | $0.00 |

## Weighted fair value

**$61.67 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The prior outcome table reported $61.66, but its displayed per-share values produce $61.6655 and therefore $61.67; reproduced in the review audit. | Confirmed; applied | **+$0.01** |

## Change log

V1 changes only the displayed weighted total, not an outcome probability or value; therefore there are no change-log rows.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

No outcome was fixed in this review; therefore there are no sensitivity rows.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Core Compounds", "probability": 0.45, "fair_value": 73.47},
  {"name": "Ad Flywheel", "probability": 0.15, "fair_value": 94.22},
  {"name": "Attention Ceiling", "probability": 0.25, "fair_value": 46.70},
  {"name": "Moat Erosion", "probability": 0.10, "fair_value": 27.96},
  {"name": "Funding Break", "probability": 0.05, "fair_value": 0.00}
]
```