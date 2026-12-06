# Oracle Corporation — Review

The corrected terminal calculations for A, B and D reproduce the refute-stage values exactly. No outcome schedule, probability or per-share value requires correction.

One presentation error does require fixing: weighting the outcome values as printed to two decimals produces **$144.8661**, which rounds to **$144.87**, not the previously stated $144.86. The latter came from weighting unrounded outcome values.

## Recalculation

The refute correction changed only period-11 borrowing. The baseline and periods 1–10 were untouched, so they were not reprinted.

Using `L = 66.688149%`, repeated discounting to a period-10 factor of `0.412465889068`, and the required terminal borrowing formula:

- **A:** period-11 investment $35,555.264862 million; borrowing $23,711.147938 million; terminal value $1,670,810.297758 million; review value **$291.036902402**, versus refute **$291.036902402**.
- **B:** period-11 investment $9,312.522340 million; borrowing $6,210.348756 million; terminal value $470,448.757664 million; review value **$90.849721959**, versus refute **$90.849721959**.
- **D:** period-11 investment $5,132.972999 million; borrowing $3,423.084671 million; terminal value $227,557.879399 million; review value **$33.176747807**, versus refute **$33.176747807**.

The resulting weighted correction is **$27.073771 per share**, reproducing refute’s stated **+$27.07** effect.

Oracle’s recorded source was reopened. Slide 26 says gross debt should remain flat while maturities are refinanced and targets leverage by FY2029; it does not establish a permanent post-2036 financing policy. The refute finding therefore correctly applies the specified terminal formula. [Oracle, 2026 Investor Day CFO Presentation, slide 26](https://s23.q4cdn.com/440135859/files/doc_downloads/2026/10/Oracle-Investor-Day-Meeting/vFinal/2026-Investor-Day-CFO-presentation.pdf).

## Final checks

- Probabilities sum to exactly **1.00**, within `1e-9`.
- A, B and C use 0.05 probability increments; D and E are below 0.10 and use permitted 0.01 increments.
- Every outcome has an ID, name, probability and value.
- Refute-changed outcomes A, B and D all appear in its change log.
- Compare applied no findings and changed no outcomes.
- The final JSON parses, contains exactly `name`, `probability` and `fair_value`, and repeats the outcome table.
- From the printed values:  
  `0.40×291.04 + 0.25×90.85 + 0.25×13.66 + 0.07×33.18 + 0.03×0.00 = 144.8661`, or **$144.87 per share**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Scaled Platform | 0.40 | $291.04 |
| B | Managed Harvest | 0.25 | $90.85 |
| C | Contract Impairment | 0.25 | $13.66 |
| D | Core Migration | 0.07 | $33.18 |
| E | Financial Restructuring | 0.03 | $0.00 |

**Weighted fair value: $144.87 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The refute and compare tables reported $144.86 from unrounded schedules, but the required calculation from their printed two-decimal outcome values is $144.8661, which rounds to $144.87. **06-review-recompute.ps1** | Confirmed; applied | **+$0.01** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Scaled Platform","probability":0.40,"fair_value":291.04},
  {"name":"Managed Harvest","probability":0.25,"fair_value":90.85},
  {"name":"Contract Impairment","probability":0.25,"fair_value":13.66},
  {"name":"Core Migration","probability":0.07,"fair_value":33.18},
  {"name":"Financial Restructuring","probability":0.03,"fair_value":0.00}
]
```