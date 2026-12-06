# 07 Review — Moderna, Inc. (Nasdaq: MRNA)

**Final probability-weighted fair value is $6.18 per share as of December 1, 2026.** Review corrected the date of the second Ares draw in A and B. The correction reduces the unrounded weighted value from $6.17823702 to $6.17815118. The five printed outcome values independently produce $6.17900, which rounds to $6.18.

## Recompute and source checks

I rebuilt revenue, operating income, taxes, reinvestment, financing and owner cash flow from the recorded drivers. Each annual cash flow reconciles to the change in operating equity. I discounted year-end cash flows at 9.68%, recomputed terminal reinvestment at \(g/R=2.5\%/9.68\%\), and applied the 428.620975 million share denominator. The September filing and FY2025 statements reproduce the $2,525 million trailing revenue, $2,930 million operating loss and $2,789 million net loss. The bridge to December 1 reproduces $7,550 million of excess assets. E’s recovery calculation gives an unfloored value of −$5.07117346 and a common equity value of $0.00. [Moderna FY2025 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) · [Moderna Q3 2026 Form 10-Q, pp. 6–11 and Notes 11 and 15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [07-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/workings/07-review-recompute.ps1)

I reopened the recorded sources on December 2, 2026, U.S. Central time, and replayed the findings in order. Effects below are derived dollars per weighted share.

- **R1, R2 and R5.** The amended Ares agreement supports the draw increments, actual/360 accrual, dated maturity and sweep of qualifying sale proceeds above the stated threshold. The FDA letter establishes that mFLUSIVA met the product milestone for the second tranche. Refute’s implementation reproduced **−$0.00883668, −$0.00043812 and $0.00000000**, respectively, before correcting R1’s funding calendar. [Moderna November 9 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm) · [Amended Credit Agreement, §§1.1, 2.1, 2.8, 2.11–2.12 and 2.14–2.15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) · [FDA, mFLUSIVA approval letter, p. 1](https://www.fda.gov/media/194121/download?attachment=#page=1)
- **R3.** IRS guidance supports the §163(j) cap, the depreciation and amortization addback, and the carryforward. Applying the recorded operating proxy reproduced **−$0.04094037**. [IRS, §163(j) guidance, Topics A, C and D](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense)
- **R4.** The settlement ties any additional payment to the judgment on historical government-contract doses. Removing the full payment assigned specifically to D reproduced **+$0.27653015**. [Executed settlement, §§3.2–3.3](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000060/exhibit10133126.htm)
- **R6.** The cash-flow statement identifies $32 million of equipment purchases included in payables and accrued liabilities. Moving them from operating working capital to the fixed-asset bridge while forecasting cash capex reproduced **+$0.06466551**. [Moderna Q3 Form 10-Q, p. 11, Non-cash Investing and Financing Activities, and Note 9](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)
- **C5.** The investigator and sponsor records support adjuvant pancreatic intismeran and mRNA-2808 in myeloma as early prospects. Compare recorded them as conditions within A and B, with **$0.00** of weighted effect. [ESMO pancreatic study, Patients and Immunogenicity](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5C7F2291372011BE872EC3F50635B806956D72A76C_EE516998A333E60E021B8AB7335DCFD0A7194076.PDF#page=1) · [Moderna Analyst Day release, Emerging Modalities](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12)

The replay matched Refute’s and Compare’s reported values before Review, including C at $13.10125360 and D at $5.08245118. I checked every earlier change-log row against the reconstructed before and after values. The final probabilities total exactly 1.00 and follow Weigh’s 0.05 increments. The JSON parses as five objects with the required three fields and matches the printed table. [05 Refute](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/05-refute.md) · [06 Compare](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/06-compare.md)

## Corrected financing schedule

Refute placed the P3 draw on November 23, 2029, the Friday after Thanksgiving. The agreement expressly excludes that Friday as a business day and requires funding before November 24. The last eligible date under the recorded timing assumption is Wednesday, November 21. Interest on the new draw therefore accrues for ten days through the December 1 period boundary, and the draw reduces the undrawn fee for three days before expiration. The draw amounts are $232.0 million in A and $164.5 million in B. The tax calculation carries the revised P3 amounts into the finite tax shields. [Amended Credit Agreement, §§1.1, 2.1(b)–(c), 2.8(d) and 2.11(a), (c)](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm)

| ID | P3 cash interest, before → after | P3 commitment fee, before → after | Revised P3 owner cash flow | Forecast PV, before → after | Finite tax-shield PV, before → after |
|---|---:|---:|---:|---:|---:|
| A | 59.245991 → 59.355289 | 12.162333 → 12.143000 | −1,769.358289 | −7,789.106112 → −7,789.174297 | 358.268117 → 358.270138 |
| B | 56.109569 → 56.187067 | 12.687229 → 12.673521 | −1,269.220588 | −5,194.297528 → −5,194.345875 | 204.582589 → 204.582530 |

The resulting per-share values are **$3.23652380** for A versus $3.23667816 before Review, and **$5.93913774** for B versus $5.93925067 before Review.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Multi-Tumor Oncology | 0.30 | $3.24 |
| B | Melanoma Franchise | 0.35 | $5.94 |
| C | Respiratory Refocus | 0.20 | $13.10 |
| D | Procurement Erosion | 0.10 | $5.08 |
| E | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value per share — $6.18**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute scheduled the second Ares draw on November 23, 2029, a contractually excluded business day, so Review moved the draw to November 21 and recalculated interest and fees. [Amended Credit Agreement, §§1.1, 2.1, 2.8 and 2.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) | Confirmed, applied | −$0.00008584 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | A | 0.30 → 0.30 | $3.24 → $3.24 |
| V1 | B | 0.35 → 0.35 | $5.94 → $5.94 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $3.42 | $3.14 | $3.16 | $5.05 |
| B | $5.62 | $6.19 | $5.96 | $7.47 |

```json
[
  {"name": "Multi-Tumor Oncology", "probability": 0.30, "fair_value": 3.24},
  {"name": "Melanoma Franchise", "probability": 0.35, "fair_value": 5.94},
  {"name": "Respiratory Refocus", "probability": 0.20, "fair_value": 13.10},
  {"name": "Procurement Erosion", "probability": 0.10, "fair_value": 5.08},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```