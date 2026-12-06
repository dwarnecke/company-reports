# ServiceNow, Inc. — Review stage

**Conclusion:** The corrected valuation recomputes successfully. One table-copy error was fixed: Compare renamed W5 without an applied finding. The original outcome name, **Financial restructuring**, is restored. No probability, schedule, sensitivity, or per-share value changes.

## Recalculation and source checks

The review reran W1–W4 from the corrected drivers using `[decimal]` arithmetic and repeated-multiplication discount factors. The known check produced `1/(1.10)^2 = 0.82644628`.

The baseline inputs touched by Refute reproduced:

- TTM revenue: $15.431 billion.
- Operating income: $1.493 billion.
- Net income: $1.445 billion.
- D&A: $1.267 billion.
- Capex: $584 million.
- SBC: $2.340 billion.
- Normalized working-capital investment: 0.4997378072% of revenue.
- Finite acquired intangibles and disclosed remaining amortization: $3.594 billion each.

R1 remains supported by ServiceNow’s [2025 Form 10-K, cash-flow statement, lines 2160–2167](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm), retrieved November 24, 2026. The reported working-capital movements reproduce the historical normalization used in Refute.

R2 remains supported by ServiceNow’s [Q3 2026 Form 10-Q, Note 6, lines 731–753](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), retrieved November 24, 2026. Net intangibles and disclosed remaining amortization both equal $3.594 billion, supporting the cap on future amortization addbacks.

The recomputed exact values were:

- W1: $142.2171702, printed $142.22.
- W2: $88.6734133, printed $88.67.
- W3: $22.6570394, printed $22.66.
- W4: $42.6316676, printed $42.63.

For each outcome:

- Period 1 timing and revenue reproduced.
- Ten end-of-period discount factors were used.
- Explicit cash flow plus discounted terminal value plus excess assets reproduced equity value.
- Period-11 net investment exactly equaled `(g / R) × NOPAT`.
- All four published sensitivities reproduced to the cent.

The full audit is reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261125T035121Z-19c3/workings/06-review-final.ps1).

## Final checks

- Probabilities sum exactly to 1.00 and therefore within `1e-9`.
- Probabilities comply with the Weigh-stage increments.
- Every outcome has a unique ID, name, probability, and value.
- R1 and R2 change logs cover W1–W4.
- Compare applied no finding and changed no probability or value.
- From the values as printed, `Σ(probability × fair value) = $88.9506`, which rounds to **$88.95**.
- The final JSON parses, contains exactly three fields per outcome, and matches the table.

No forecast schedule changed, so none is reprinted.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Control-layer winner | 0.30 | $142.22 |
| W2 | Embedded incumbent | 0.45 | $88.67 |
| W3 | Bundled bypass | 0.15 | $22.66 |
| W4 | Public-trust break | 0.07 | $42.63 |
| W5 | Financial restructuring | 0.03 | $0.00 |

## Weighted fair value

**$88.95 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare renamed W5 “Restructuring recovery” despite adopting no finding or recording a change; Weigh, Model, and Refute consistently name it “Financial restructuring,” so the unauthorized rename was reverted. | Confirmed; applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

No review fix changed an outcome’s probability or value.

## Sensitivities

W5’s name was corrected; its zero recovery is unaffected by discount rates or borrowing.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W5 | $0.00 | $0.00 | $0.00 | N/A |

```json
[
  {"name":"Control-layer winner","probability":0.30,"fair_value":142.22},
  {"name":"Embedded incumbent","probability":0.45,"fair_value":88.67},
  {"name":"Bundled bypass","probability":0.15,"fair_value":22.66},
  {"name":"Public-trust break","probability":0.07,"fair_value":42.63},
  {"name":"Financial restructuring","probability":0.03,"fair_value":0.00}
]
```