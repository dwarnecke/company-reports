# Fiserv, Inc. — Review

**Valuation date:** November 24, 2026  
**Conclusion:** No error requires correction. Refute’s O1–O3 values reproduce from their drivers; Compare made no outcome change. No V findings, change-log rows, sensitivity rows, or schedules are added.

## Recalculation

The complete corrected model was rerun using decimal arithmetic and repeated discount-factor multiplication. The touched baseline reproduced as:

- Financing debt: `$26,606.0`
- Invested capital: `$46,459.0`
- Debt share `L`: `57.267698%`
- Excess assets: `$1,231.0`
- Opening operating working capital: `$1,854.0`
- Working-capital ratio adjustment: `0.948943%`

All 30 annual operating-balance-sheet rows balanced to zero. The 9.32% discount rate produced period-1 and period-10 factors of 0.914746 and 0.410208.

| Outcome | Explicit-period PV | Terminal value at P10 | Terminal-value PV | Excess assets | Equity value | Recomputed per share | Earlier value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $28,391.5 | $81,562.5 | $33,457.5 | $1,231.0 | $63,080.0 | $118.2159 | $118.2159 |
| O2 | $22,230.1 | $50,199.5 | $20,592.2 | $1,231.0 | $44,053.3 | $82.5586 | $82.5586 |
| O3 | $12,731.3 | $17,917.2 | $7,349.8 | $1,231.0 | $21,312.0 | $39.9401 | $39.9401 |

Terminal investment also reproduced:

- O1: `2.5% / 15.07% × $6,983.4 NOPAT = $1,158.5`.
- O2: `2.0% / 10.08% × $4,972.6 = $986.6`.
- O3: `1.0% / 9.32% × $2,429.2 = $260.6`.

O4 was not changed by Refute or Compare. Its floored common-equity recovery remains zero.

## Applied-finding checks

The two applied Refute findings were reopened in Fiserv’s Q3 2026 Form 10-Q, retrieved November 24, 2026:

- **R1:** The balance sheet reports `$1,122 million` of investments in unconsolidated affiliates; Note 6 reports another `$109 million` of equity investments. Equity-method income is reported below income tax, while gains and losses on the other investments enter other income or expense. The filing therefore continues to support the model’s `$1,231 million` non-operating-asset treatment. [Fiserv Q3 2026 Form 10-Q, Balance Sheet p. 3, Note 6 pp. 16–17, and MD&A pp. 46–47](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).
- **R2:** Note 9 identifies `$184 million` of accrued interest within the `$4,435 million` current-liability caption, supporting its classification as financing rather than operating working capital. [Fiserv Q3 2026 Form 10-Q, Note 9 p. 21](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Their effects reproduced exactly before presentation rounding:

- R1: `$82.5731 − $80.3255 = +$2.2476` weighted per share.
- R2: `$82.3870 − $82.5731 = −$0.1861` weighted per share.

The Refute change log contains O1, O2 and O3 rows for both applied findings. Compare adopted no finding and changed no outcome.

## Final integrity checks

- Probability sum: `0.35 + 0.40 + 0.20 + 0.05 = 1.0000000000`, within `1e-9`.
- Every probability is in a 0.05 step.
- Every outcome has an ID, name, probability and value.
- Weighted value from the printed table is:

  `0.35×118.22 + 0.40×82.56 + 0.20×39.94 + 0.05×0.00 = 82.3890`, which rounds to **$82.39**.

- The unrounded schedules produce `$82.3870`, also rounding to **$82.39**.
- The final JSON was parsed independently as a bare four-object array. Every object has exactly `name`, `probability`, and `fair_value`, in table order, with matching values.

The rerunnable review is `06-review-final-check.ps1`.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Service Recovery | 0.35 | $118.22 |
| O2 | Durable Plateau | 0.40 | $82.56 |
| O3 | Franchise Erosion | 0.20 | $39.94 |
| O4 | Debt Restructuring | 0.05 | $0.00 |

**Weighted fair value: $82.39 per share**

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
  {"name": "Service Recovery", "probability": 0.35, "fair_value": 118.22},
  {"name": "Durable Plateau", "probability": 0.40, "fair_value": 82.56},
  {"name": "Franchise Erosion", "probability": 0.20, "fair_value": 39.94},
  {"name": "Debt Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```