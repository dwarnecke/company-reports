# Molina Healthcare, Inc. — review stage

**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share values.  
**Classification:** **[S]** sourced; **[D]** derived.

## Conclusion

No error needs fixing. An independent decimal recomputation reproduced every corrected outcome, sensitivity, finding effect and change-log entry to the cent. Compare made no changes, so there were no additional outcomes to recompute.

The final probability-weighted fair value remains **$187.76 per share** [D]. The reproducible review is in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/MOH/MOH-20261124T202006Z-de18/workings/06-review-final-check.ps1).

## Recalculation and control checks

The calculation passed its known check: `1 / 1.10 / 1.10 = 0.826446280992`. Discount factors were constructed by repeated division using `[decimal]` arithmetic.

Independent results were:

- R1 reproduced **−$44.27 per weighted share**, including O1–O5’s individual before-and-after values.
- R2 reproduced **−$2.55 per weighted share**, with O2 moving from $369.78 to $352.77.
- The printed outcome values produce `0.40 × 263.73 + 0.15 × 352.77 + 0.15 × 88.70 + 0.10 × 160.46 = 187.7585`, which rounds to **$187.76**.
- O5’s unfloored value remains **−$20.29** and therefore floors to zero.
- O6’s recovery calculation produces an unfloored **−$8.66** per share and therefore also floors to zero.
- Probabilities total exactly `1.0000000000`, all use 0.05 steps, and every ID is unique and complete.
- Every R1 and R2 change-log entry matched the independently calculated sequential values.
- All four previously reported sensitivities for O1–O5 were reproduced to the cent.
- The final JSON parsed successfully, contains exactly `name`, `probability` and `fair_value`, and matches the outcome table.

No schedules are reprinted because none changed.

## Applied-finding source check

**R1 remains supported.** Molina reported $4.479 billion of cash, $4.100 billion of current investments and $345 million of restricted investments. It explains that regulated subsidiaries use premium cash and investments for claims, settlements and statutory capital, while only $608 million was held by the parent. Subsidiaries required approximately $3.0 billion of minimum statutory capital and could distribute only approximately $170 million without prior approval. These disclosures support treating the forecast regulated cash and investment balance as operating or trapped capital rather than omitting its growth from reinvestment. **[S]** [Molina Healthcare, Form 10-Q for September 30, 2026, balance sheet pp. 3–4 and Liquidity/Investments/Regulatory Capital pp. 30–32; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

**R2 remains supported.** CMS Question 7 says the enrollment and contracting limitations do not affect D-SNP organizations lacking an affiliated Medicaid MCO serving full-benefit duals in the state. Question 14 also describes a separate D-SNP outside an affiliated MCO footprint, subject to state approval. Molina separately discloses that Medicaid contracts typically last three to five years, remain competitively contestable and may be terminated, while dual-eligible contracts typically last one to three years. The sources therefore do not establish an indefinite exclusionary barrier supporting `R > r`. **[S]** [CMS, “Frequently Asked Questions and Enrollment Scenarios for §422.514(h),” Questions 4, 7 and 14, pp. 2–6; retrieved November 24, 2026](https://www.cms.gov/files/document/cy-2027-updates-514h-faqs-4-13-2026-clean.pdf); [Molina Healthcare, Form 10-Q for June 30, 2026, Note 1, Organization and Operations, pp. 6–7; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000039/moh-20260630.htm).

No change was found that lacked a sourced finding or reproduced calculation error.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Rate Reset | 0.40 | $263.73 |
| O2 | Dual Flywheel | 0.15 | $352.77 |
| O3 | Policy Retreat | 0.15 | $88.70 |
| O4 | Contract Erosion | 0.10 | $160.46 |
| O5 | Cost Trap | 0.15 | $0.00 |
| O6 | Capital Break | 0.05 | $0.00 |

**Weighted fair value: $187.76 per share**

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
  {"name": "Rate Reset", "probability": 0.40, "fair_value": 263.73},
  {"name": "Dual Flywheel", "probability": 0.15, "fair_value": 352.77},
  {"name": "Policy Retreat", "probability": 0.15, "fair_value": 88.70},
  {"name": "Contract Erosion", "probability": 0.10, "fair_value": 160.46},
  {"name": "Cost Trap", "probability": 0.15, "fair_value": 0.00},
  {"name": "Capital Break", "probability": 0.05, "fair_value": 0.00}
]
```