# DUOL — Review

No errors require fixing. All three refute-adjusted outcomes reproduce from their drivers, the applied findings remain supported, and Compare made no applied changes.

The independent review is reproducible in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261125T035124Z-dac1/workings/06-review-recompute.ps1). It uses decimal arithmetic and repeated multiplication for discount factors.

## Recalculation results

| ID | PV periods 1–10 | PV terminal value | Excess assets | Exact value/share | Prior reported |
|---|---:|---:|---:|---:|---:|
| O1 | $2,786.231050m | $5,097.792401m | $1,505.520877m | $186.934725528 | $186.93 |
| O2 | $1,972.234940m | $3,176.266587m | $1,505.520877m | $132.473718446 | $132.47 |
| O3 | $146.186362m | $562.311357m | $1,505.520877m | $44.078492421 | $44.08 |

R1 remains valid. Management guided to $1,221 million FY2026 revenue and SBC of approximately 14% of revenue; the filing reported $120.334 million of nine-month SBC and identifies SBC as a noncash operating-cash-flow adjustment. [Duolingo Q3 2026 shareholder letter, pp.9–10 and cash-flow appendix](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm); [Duolingo Form 10-Q, cash-flow statement pp.9–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm), reopened November 24, 2026.

The correction reproduces as:

- Q4 SBC: `$1,221 × 14% − $120.334 = $50.606 million`.
- Valuation-date add-back: `$50.606 × 55/92 = $30.253586957 million`.
- Per-share and weighted-value effect: `$30.253586957 / 50.229 = $0.602313145`.

R2 also remains valid. The filing separately reports $40.341 million of goodwill and $26.216 million of net intangible assets. Duolingo’s accounting policy states that goodwill is not amortized but is tested for impairment. [Duolingo Form 10-Q, balance sheet p.5 and goodwill note pp.17–18](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm); [Duolingo 2025 Form 10-K, accounting policies and Note 7](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), reopened November 24, 2026. All 30 forecast balance sheets retain $40.341 million of goodwill, keep finite-lived intangibles nonnegative and balance exactly. R2 still has no valuation effect.

Validation checks passed:

- Probabilities total **1.000000000**, within `1e-9`, and remain in 0.05 steps.
- Every outcome has an ID, name, probability and value.
- Refute’s R1 change log contains O1, O2 and O3; R2 changed no value or probability. Compare adopted no findings.
- Exact weighted value is $131.132975366.
- Using only the displayed cent values gives exactly:  
  `0.30 × $186.93 + 0.50 × $132.47 + 0.20 × $44.08 = $131.13`.
- All previously reported sensitivities reproduce to the cent.
- The final JSON parses, has exactly the required three fields and matches the table.

No schedules are reprinted because no outcome changed in Review.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Learning Platform | 0.30 | $186.93 |
| O2 | Language Incumbent | 0.50 | $132.47 |
| O3 | AI Unbundling | 0.20 | $44.08 |

**Weighted fair value: $131.13 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Learning Platform","probability":0.30,"fair_value":186.93},
  {"name":"Language Incumbent","probability":0.50,"fair_value":132.47},
  {"name":"AI Unbundling","probability":0.20,"fair_value":44.08}
]
```