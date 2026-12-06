# BBWI — Review

## Conclusion

No review errors were found. The corrected model, Compare change log, sensitivities, probabilities, and source-backed adjustments all reproduce. No schedules, outcome values, or probabilities require correction.

The probability-weighted fair value is **$25.31 per share** using the outcome values printed to cents.

Notation: **S** = sourced; **D** = derived. Dollars are millions except per-share amounts.

## Recalculation

I independently rebuilt the three going-concern DCFs using decimal arithmetic and repeated-multiplication discount factors. The restructuring outcome remains a zero recovery.

- **ID1:** $4,379.8198 explicit-period PV + $4,814.4036 terminal-value PV + $211.0101 excess assets, divided by 199 million shares = **$47.262480**.
- **ID2:** $2,556.1667 + $1,997.4045 + $211.0101, divided by 199 million shares = **$23.942619**.
- **ID3:** $784.2273 + $243.5355 + $211.0101, divided by 199 million shares = **$6.224990**.
- **ID4:** liabilities exceed recoverable assets, so common equity remains floored at **$0.00**.

The largest absolute difference from Compare’s four-decimal outcome values was $0.000020 per share. All four published sensitivities reproduced to four decimals. Operating balance sheets balanced within the specified tolerance.

Terminal reinvestment also reproduced:

- ID1: `(2.5% / 9.33%) × $1,086.3089 NOPAT = $291.0796`.
- ID2: `(2.0% / 9.33%) × $591.4847 NOPAT = $126.7920`.
- ID3: zero terminal growth and therefore zero terminal net investment.

The prior four-decimal display of ID3 as $6.2250 was valid at that precision. The required cent-denominated JSON rounds the underlying $6.224990 once, producing **$6.22**, not a double-rounded $6.23. This is a presentation conversion, not a model change.

Calculations and automated checks are in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261124T202000Z-231e/workings/06-review-recompute.ps1).

## Applied-finding checks

C1 remains supported. BBWI reported 197,824,759 shares outstanding on November 13, Q3 diluted weighted-average shares of 202 million, and Q4 expected diluted weighted-average shares of approximately 199 million. The change from 202 million to 199 million reproduces the reported **+$0.3787** weighted effect. [Bath & Body Works, Form 10-Q for the quarter ended October 31, 2026, cover and Note 3, pp. 1 and 10](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm); [Q3 2026 Earnings Presentation, slide 26](https://bbwinc.gcs-web.com/static-files/931530e7-e71b-43ed-a88a-e2eba9e06905), retrieved November 24, 2026. **S/D**

C2 also remains supported. BBWI declared a $0.20 dividend payable December 4 to shareholders of record November 20. Using the November 13 outstanding count gives `$0.20 × 197.824759 million = $39.5649518 million`, reducing excess assets from $250.5750482 million to **$211.0100964 million**. The adjustment reproduces the reported **−$0.1889** weighted effect. The exact record-date count was not disclosed, but substituting the 199 million modeled count would not change any final cent-denominated outcome or the weighted fair value. [Bath & Body Works, Form 10-Q, Note 3, pp. 10–11](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm), retrieved November 24, 2026. **S/D**

Every C1 and C2 change-log entry for IDs 1–3 reproduced from its unrounded predecessor. ID4 did not require a change-log row because both adjustments leave its floored recovery at zero.

## Final checks

- Probabilities sum to exactly **1.000000000000** and use 0.05 increments.
- Every outcome has an ID, name, probability, and value.
- Weighted value from the printed table is `0.30 × 47.26 + 0.40 × 23.94 + 0.25 × 6.22 + 0.05 × 0.00 = $25.3090`, or **$25.31** to the cent.
- The JSON parses as a bare four-object array, contains exactly `name`, `probability`, and `fair_value`, and matches the table.
- No finding or correction changes an outcome, so no sensitivity schedule is restated.

## Outcome table

| ID | Name | Probability | Per-share value |
|---:|---|---:|---:|
| 1 | Relevance renewal | 0.30 | $47.26 |
| 2 | Managed maturity | 0.40 | $23.94 |
| 3 | Promotion spiral | 0.25 | $6.22 |
| 4 | Restructuring | 0.05 | $0.00 |

**Weighted fair value: $25.31 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---:|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---:|---:|---:|---:|---:|

```json
[
  {"name": "Relevance renewal", "probability": 0.30, "fair_value": 47.26},
  {"name": "Managed maturity", "probability": 0.40, "fair_value": 23.94},
  {"name": "Promotion spiral", "probability": 0.25, "fair_value": 6.22},
  {"name": "Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```