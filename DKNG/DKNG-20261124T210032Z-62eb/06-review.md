# DraftKings Inc. (DKNG) — Review stage

No error needs fixing. Compare made no model changes; Refute changed only outcome C’s base value and corrected sensitivity formulas. The independent review calculation is in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261124T210032Z-62eb/workings/06-review-recompute.ps1).

## Recalculation

Outcome C independently recomputed as:

`$1,008.976578 explicit PV + $2,879.377744 terminal PV + $201.059627 finite NOL PV + $863.679 excess assets = $4,953.092950m equity`

`$4,953.092950m / 545.378090m shares = $9.081943 per share`

This exactly reproduces Refute’s corrected value. The NOL correction adds **$0.368661 per outcome-C share**, or **$0.073732** to weighted value at C’s 0.20 probability.

The reopened filing reports $4.3bn of federal NOLs, including $3.7bn without expiry, and identifies possible Section 382 limitations. [DraftKings 2025 Form 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm). The IRS instructions confirm the 80% taxable-income limitation and Section 382 caveat. [IRS, 2025 Form 1120 instructions, line 29a](https://www.irs.gov/instructions/i1120).

The five-period shield reproduced:

| Period | EBT | NOL used | Tax shield | PV |
|---:|---:|---:|---:|---:|
| 11 | $626.405 | $501.124 | $135.303 | $50.771 |
| 12 | $645.197 | $516.157 | $139.363 | $47.836 |
| 13 | $664.553 | $531.642 | $143.543 | $45.070 |
| 14 | $684.489 | $547.591 | $147.850 | $42.464 |
| 15 | $705.024 | $210.314 | $56.785 | $14.919 |
| **Total** |  |  |  | **$201.060** |

The baseline was not changed by Refute or Compare, so it required no new schedule.

## Applied-finding checks

- **R1:** Source, timing, terminal tax, discounting and per-share effect all reproduced.
- **R2:** The original model restored the faded P10 margin at the terminal boundary. Correcting it reproduced hold-ratio sensitivities of A $23.016, B $25.549, C $3.738 and D $10.651. The respective changes were $(4.868), $(9.107), $(4.370) and $(5.981).
- **R3:** Linking no-moat outcome C’s `R` to sensitivity `r` reproduced $10.868 at `r−100 bp` and $7.780 at `r+100 bp`, versus the erroneous $10.894 and $7.767.

## Integrity checks

- Probabilities sum to exactly **1.000000000000** and are all in 0.05 steps.
- Every outcome has a unique ID, name, probability and value.
- C appears in Refute’s R1 change log as $8.713282 → $9.081943.
- Using the final cent-rounded outcome values, weighted value is `0.35×28.82 + 0.20×37.14 + 0.20×9.08 + 0.20×18.18 + 0.05×0.00 = 22.967`, or **$22.97**.
- The final JSON parsed successfully, contains exactly five objects and exactly the required three fields, and matches the final table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core compounding | 0.35 | $28.82 |
| B | Exchange breakout | 0.20 | $37.14 |
| C | Promotional treadmill | 0.20 | $9.08 |
| D | Regulatory reset | 0.20 | $18.18 |
| E | Balance-sheet restructuring | 0.05 | $0.00 |

**Weighted fair value: $22.97 per share**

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
  {"name":"Core compounding","probability":0.35,"fair_value":28.82},
  {"name":"Exchange breakout","probability":0.20,"fair_value":37.14},
  {"name":"Promotional treadmill","probability":0.20,"fair_value":9.08},
  {"name":"Regulatory reset","probability":0.20,"fair_value":18.18},
  {"name":"Balance-sheet restructuring","probability":0.05,"fair_value":0.00}
]
```