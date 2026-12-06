# ServiceNow, Inc. (NYSE: NOW) — Stage 6: Review

**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share figures

## Conclusion

No errors requiring correction were found. The final probability-weighted fair value remains **$52.39 per share**. No schedules are reprinted because none changed.

The independent calculation is in [06-review-final.ps1](</C:/Users/Dylan/projects/company-reports/NOW/NOW-20261124T201930Z-7783/workings/06-review-final.ps1>). It uses `[decimal]` arithmetic, repeated-multiplication discount factors and a known check of `$100 / 1.10 / 1.10 = $82.644628`.

## Recalculation

Refute changed O1–O4 by correcting the debt share from 36.4888% to 60.5768%. Compare made no further changes.

The review independently rebuilt:

- Period 1 from 37/92 of Q4 2026 and 328/365 of FY2027.
- All ten revenue, margin, tax, investment, borrowing and owner-cash-flow periods.
- Debt interest on opening debt and NOL use.
- Every discount factor at 9.32%.
- Period-11 investment as `(g/R) × NOPAT`.
- Terminal owner cash flow and terminal value.
- Excess assets and diluted shares.

The results match Refute to the cent:

| ID | Pre-R1 value | Refute value | Review value |
|---|---:|---:|---:|
| O1 | $79.43 | $82.09 | $82.09 |
| O2 | $47.05 | $48.25 | $48.25 |
| O3 | $15.94 | $15.96 | $15.96 |
| O4 | $28.45 | $29.10 | $29.10 |

The recomputed weighted value changes from $50.95 to $52.39, reproducing R1’s **+$1.44 per-share** effect.

## Applied-finding checks

R1 is supported. The September balance sheet reports $2,086 short-term debt, $5,438 long-term debt and $13,096 equity. It also reports $2,393 cash, $2,214 current marketable securities, $2,354 long-term marketable securities and $2,050 strategic investments. [ServiceNow Q3 2026 Form 10-Q, balance sheet p. 1 and Note 11 pp. 18–19](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

```text
Excess assets = $9,011 − $811.6 minimum cash = $8,199.4
Invested capital = $7,524 + $13,096 − $8,199.4 = $12,420.6
L = $7,524 / $12,420.6 = 60.5768%
```

R2 is supported. The September 2025 filing reports $1,491 debt, $11,301 equity and cash and investments of `$2,725 + $2,686 + $4,266 + $1,508`. [ServiceNow Q3 2025 Form 10-Q, balance sheet p. 1](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000309/now-20250930.htm). Matching that opening date to the TTM period reproduces opening invested capital of $2,240.35, average invested capital of $7,330.48 and historical ROIC of 15.6826%. Its valuation effect remains zero.

R3 is supported. FY2025 and nine-month cash-flow statements reproduce TTM acquisitions of $10,036, strategic-investment purchases of $227 and net borrowing of $5,979. [ServiceNow FY2025 Form 10-K, cash-flow statement pp. 72–74](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [Q3 2026 Form 10-Q, cash-flow statement pp. 5–6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). The filings’ reconciliation tables also reproduce TTM business-combination costs of $218, severance of $188 and contract-termination costs of $37. The normalized owner-cash-flow check remains negative $2,525.48, with no valuation effect.

## Final checks

- Probabilities total exactly `1.00`, within `1e-9`.
- O1–O3 use 0.05 steps; O4 and O5 are below 0.10 and valid at 0.01 precision.
- Every outcome has an ID, name, probability and value.
- All four R1-changed outcomes appear in Refute’s change log with their before-and-after values.
- Compare adopted no findings and changed no outcomes.
- The printed table recomputes as:

```text
0.35 × $82.09
+ 0.40 × $48.25
+ 0.20 × $15.96
+ 0.04 × $29.10
+ 0.01 × $0.00
= $52.3875
= $52.39 per share
```

- The final JSON parses, contains five objects, has exactly `name`, `probability` and `fair_value`, and matches the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Control Tower | 0.35 | $82.09 |
| O2 | Captive Core | 0.40 | $48.25 |
| O3 | Agent Bypass | 0.20 | $15.96 |
| O4 | Federal Exclusion | 0.04 | $29.10 |
| O5 | Debt Restructuring | 0.01 | $0.00 |

**Weighted fair value: $52.39 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Control Tower", "probability": 0.35, "fair_value": 82.09},
  {"name": "Captive Core", "probability": 0.40, "fair_value": 48.25},
  {"name": "Agent Bypass", "probability": 0.20, "fair_value": 15.96},
  {"name": "Federal Exclusion", "probability": 0.04, "fair_value": 29.10},
  {"name": "Debt Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```