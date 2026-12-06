# Walmart review

The corrected model passes the final review. One copying error was fixed in the refute-stage narrative, but it did not affect any calculation, outcome value, probability, sensitivity, or the $36.57 weighted fair value.

All monetary amounts are U.S. dollars; schedule amounts are $ millions unless stated otherwise.

## Recalculation

The corrected model and refute calculations were rerun using decimal arithmetic. The trailing baseline reproduced as revenue $745,179, operating income $33,354, net income to common $20,878, D&A $15,504, capex $30,636, working-capital investment $1,106, acquisitions $1,007, and owner cash flow after net borrowing $14,785. These are derived figures from the previously recorded filing inputs.

| ID | Earlier value | Exact recomputation | Rounded result | Period-11 net investment check |
|---|---:|---:|---:|---:|
| O1 | $52.30 | $52.2988 | $52.30 | $11,041.307 = `(g/R) × NOPAT` |
| O2 | $36.46 | $36.4603 | $36.46 | $9,052.719 = `(g/R) × NOPAT` |
| O3 | $18.65 | $18.6537 | $18.65 | $4,876.138 = `(g/R) × NOPAT` |
| O4 | $18.50 | $18.5027 | $18.50 | $4,415.189 = `(g/R) × NOPAT` |
| O5 | $0.00 | $0.0000 | $0.00 | Not applicable |

Source and method: [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/workings/03-model-dcf.ps1) and independent [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/workings/04-refute-recompute.ps1), rerun November 24, 2026.

The applied refute finding R1 also reproduced:

- O1 held-ratio sensitivity: $47.10 → $47.17.
- O2: $35.76 → $35.80.
- O3: $13.67 → $13.71.
- O4: $14.58 → $14.57.

R1 correctly holds consolidated period-4 operating margin rather than segment margins that allowed consolidated margin to drift. It changes sensitivities only, so its effect on the weighted base value remains $0.00. Compare applied no findings and made no subsequent changes.

## Correction

The refute narrative reported O4 period-1 revenue as $766,561. The model’s revenue schedule reports $764,589, which reconciles to $756,561 net sales plus $8,028 membership and other income. The incorrect narrative appears in [04-refute.md](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/04-refute.md:62); the controlling schedule is [03-model.md](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/03-model.md:262), retrieved November 24, 2026.

Corrected schedule row:

| ID | Period | Date | Net sales | Membership/other | Total revenue | Operating income | Operating margin |
|---|---:|---|---:|---:|---:|---:|---:|
| O4 | 1 | 2027-11-24 | $756,561 | $8,028 | $764,589 | $30,544 | 3.99% |

This was a copying error only. The underlying schedule and valuation already used $764,589.

The final-check script confirms a probability sum of exactly 1.0000000000, permitted probability increments, complete outcome fields, weighted value of $36.567 before rounding, and exact correspondence between the outcome table and parsed JSON. See [06-review-final-checks.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/workings/06-review-final-checks.ps1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Flywheel compounds | 0.30 | $52.30 |
| O2 | Scale endures | 0.45 | $36.46 |
| O3 | Ecosystem stalls | 0.20 | $18.65 |
| O4 | Regulatory fracture | 0.04 | $18.50 |
| O5 | Balance restructuring | 0.01 | $0.00 |

**Weighted fair value: $36.57 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | O4 period-1 revenue was copied as $766,561 in the refute narrative; the model schedule and `$756,561 + $8,028` reconciliation establish $764,589. | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

V1 changed neither an outcome probability nor a per-share value, so no change-log row is required.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O4 | $21.91 | $15.94 | $15.44 | $14.57 |

```json
[
  {"name": "Flywheel compounds", "probability": 0.30, "fair_value": 52.30},
  {"name": "Scale endures", "probability": 0.45, "fair_value": 36.46},
  {"name": "Ecosystem stalls", "probability": 0.20, "fair_value": 18.65},
  {"name": "Regulatory fracture", "probability": 0.04, "fair_value": 18.50},
  {"name": "Balance restructuring", "probability": 0.01, "fair_value": 0.00}
]
```