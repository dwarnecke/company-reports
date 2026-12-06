# HUM — Stage Review

All amounts are USD millions except per-share values. `S` = sourced fact; `D` = derived amount; `J` = judgment. Sources were re-opened and calculations rerun on November 15, 2026, CST.

## Findings and correction

The independent rebuild reproduced all five outcome values within **$0.000000004 per share**. No forecast schedule, terminal value, probability, or outcome value requires correction.

One reporting error was fixed: Compare calculated the weighted value from unrounded internal values and reported **$340.72**. The final table and required JSON contain cent-rounded outcome values, from which:

`18% × $555.20 + 44% × $367.78 + 22% × $276.41 + 13% × $139.56 + 3% × $0.00 = $340.7122 D`

Therefore, the final weighted fair value that reproduces from the table and JSON is **$340.71**, not $340.72. This is a reporting correction only; none of the five outcome values changes.

No schedule is reprinted because the review made no schedule-level correction. The calculations are reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261115T074401Z-6999/workings/06-review-final.ps1).

## Independent recomputation

| ID | PV of explicit owner cash | Terminal value | PV of terminal value | Unfloored per share | Final per share | Difference from Compare |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $30,427.556395 | $91,510.468314 | $36,724.047638 | $555.20333911 | $555.20333911 | $0.00000000 |
| O2 | 19,913.401641 | 61,200.703755 | 24,560.442118 | 367.78383272 | 367.78383272 | 0.00000000 |
| O3 | 15,673.755824 | 44,216.285836 | 17,744.428778 | 276.41474877 | 276.41474877 | 0.00000000 |
| O4 | 2,878.647766 | 34,836.076159 | 13,980.058718 | 139.55955772 | 139.55955772 | 0.00000000 |
| O5 | (8,895.186393) | — | — | (73.28253217) | 0.00000000 | 0.00000000 |

O5 remains floored at zero under the model policy. The unrounded weighted value is **$340.71547467 D**; the required aggregation of the cent-valued final table is **$340.7122 D**, reported as **$340.71**.

The probabilities are distinct, complete, and sum to exactly `1.00`. Each C1-changed outcome appears in Compare’s change log. The final JSON parses as five objects, contains exactly `name`, `probability`, and `fair_value`, and matches the outcome table.

## Applied-change audit

| Finding | Source or calculation re-check | Reproduced effect |
|---|---|---:|
| R1 | Humana’s FY2026 guidance and nine-month actuals imply Q4 consolidated revenue of $38,330m, Insurance revenue of $38,718m, CenterWell revenue of $4,953m, Insurance operating loss of $1,952m, CenterWell operating income midpoint of $552m, and capex of $260m. Period 1 correctly uses 46/92 of Q4 and 319/365 of FY2027. [Humana Q3 2026 detailed release, guidance p. 13 and schedules S-3–S-6](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm). | O1 $(6.46); O2 $(5.77); O3 $(6.53); O4 $(5.84); weighted $(5.90) D |
| R2 | Equity-method losses of $102m/$52m/$88m for FY2025/9M2026/9M2025 produce TTM loss of `$102 + $52 − $88 = $66m`, or 0.04280572% of TTM revenue. [2025 Form 10-K, pp. 66 and 69](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm); [Q3 2026 Form 10-Q, pp. 4 and 8](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm). | O1 $(3.17); O2 $(2.79); O3 $(2.31); O4 $(2.46); weighted $(2.63) D |
| R3 | NCI allocations of $15m/$(4)m/$(5)m produce TTM allocation of `$15 − $4 + $5 = $16m`, or 0.01037714% of revenue. Same filings, income statements. | O1 $(2.57); O2 $(2.26); O3 $(1.87); O4 $(1.99); weighted $(2.13) D |
| R4 | Recomputing P9-to-P10 NOPAT returns against P9 investment confirms the added P9 reinvestment needed to constrain unsupported terminal returns to `r`. | O1 $0.00; O2 $(0.51); O3 $(0.46); O4 $(0.87); weighted $(0.44) D |
| R5 | Net borrowing is $528m/$779m/$705m for FY2025/9M2026/9M2025; TTM is `$528 + $779 − $705 = $602m`. TTM owner cash recomputes as `$1,246 + $763 − $592 − (−$1,040) + $602 = $3,059m`. Same filings, cash-flow statements. | $0.00 for every outcome and weighted value |
| R6 | The filing supports state certificate-of-need restrictions as an entry barrier but does not establish equivalent scarcity for ordinary Medicare licences. The narrowed moat classification remains supported. [Humana 2025 Form 10-K, Government Regulation and Note 9, pp. 14, 75 and 91](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm). | $0.00 for every outcome and weighted value |
| C1 | Period 2 contains 46/365 of FY2027 and 320/366 of leap-year FY2028. The corrected period-2 driver formula and all downstream roll-forwards reproduce independently. | O1 +$0.211101; O2 +$0.146755; O3 +$0.113848; O4 +$0.073132; exact weighted +$0.137124 D |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| V1 | Weighted | 100% → 100% | $340.72 → **$340.71** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Care flywheel | 18% | $555.20 |
| O2 | Bid recovery | 44% | $367.78 |
| O3 | Profitable retreat | 22% | $276.41 |
| O4 | Claims outrun bids | 13% | $139.56 |
| O5 | Capital intervention | 3% | $0.00 |

**Weighted fair value: $340.71 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---:|
| V1 | Calculation error | Compare reported $340.72 from unrounded internal values, inconsistent with its cent-valued outcome table and the required JSON. The serialized values produce `$340.7122`, or $340.71. The weighted change-log endpoint is therefore $340.71; outcome values are unchanged. | Confirmed | Yes | O1–O5 $0.00; weighted **$(0.01)** reporting correction |

```json
[
  {"name": "Care flywheel", "probability": 0.18, "fair_value": 555.20},
  {"name": "Bid recovery", "probability": 0.44, "fair_value": 367.78},
  {"name": "Profitable retreat", "probability": 0.22, "fair_value": 276.41},
  {"name": "Claims outrun bids", "probability": 0.13, "fair_value": 139.56},
  {"name": "Capital intervention", "probability": 0.03, "fair_value": 0.00}
]
```