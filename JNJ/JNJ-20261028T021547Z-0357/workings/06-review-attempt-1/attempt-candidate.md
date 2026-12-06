# Johnson & Johnson (NYSE: JNJ) — Review stage

The corrected model re-computes. Exact values are O1 **$138.419168**, O2 **$103.429243**, O3 **$76.682294**, O4 **$87.709880**, and O5 **$0.00**. The exact probability-weighted value is **$104.378299**, or **$104.38/share**.

Probabilities total exactly **1.00**. Using the displayed two-decimal outcome values produces $104.3784, which also rounds to $104.38.

One small presentation error is fixed: period ends were labeled October 26. Because period `t` ends `t` years after the October 27, 2026 valuation date, the correct labels are **October 27, 2027 through October 27, 2036**. Discount exponents were already annual, so this has no valuation effect.

Full-precision workings are in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/JNJ-20261028T021547Z-0357/review_calc.ps1).

## Applied-change audit

| Applied finding | Recomputed per-share effect | Weighted effect | Result |
|---|---:|---:|---|
| Deduct $7.020B after-tax talc reserve in O1–O4 | −$2.866944 each | −$2.838275 | Matches Refute |
| Exclude $1.325B unquoted investments in O1–O4 | −$0.541126 each | −$0.535714 | Matches Refute |
| Replace O4’s unsupported O1 pharmaceutical path with O2’s modal path | O4 −$18.933866 | −$1.704048 | Matches Refute |
| Recalculate terminal economic return using NOPAT | $0.00 | $0.00 | Disclosure-only correction matches |
| **Total change from pre-Refute model** | — | **−$5.078037** | $109.456336 → $104.378299 |

Compare adopted no additional discrepancy, so no subsequent value or probability change exists.

## Recomputed values

O1–O3 retained their operating schedules; only their asset and talc adjustments changed. O4 is the only changed operating schedule.

| Outcome | PV explicit cash | P10 terminal value | PV terminal | Excess assets | Talc deduction | Equity value | Reviewed per share | Earlier value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $167.736B | $416.184B | $172.765B | $5.452B | −$7.020B | $338.933B | **$138.42** | $138.42 |
| O2 | 122.306 | 319.233 | 132.519 | 5.452 | −7.020 | 253.257 | **$103.43** | $103.43 |
| O3 | 99.729 | 215.851 | 89.604 | 5.452 | −7.020 | 187.764 | **$76.68** | $76.68 |
| O4 | 111.349 | 252.904 | 104.985 | 5.452 | −7.020 | 214.766 | **$87.71** | $87.71 |
| O5 | −8.403 | — | — | — | — | −8.403 unfloored | **$0.00; −$3.43 unfloored** | $0.00 |

## Changed schedule: O4 Platform Dislocation

| Period end | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-27 | $102.453 | $19.561 | $8.299 | $4.918 | $0.468 | $3.586 | **$18.889** | $17.299 |
| 2028-10-27 | 104.251 | 19.689 | 8.340 | 4.691 | 0.270 | 4.170 | **18.898** | 15.851 |
| 2029-10-27 | 103.538 | 19.175 | 8.076 | 4.452 | −0.107 | 4.142 | **18.764** | 14.414 |
| 2030-10-27 | 100.546 | 17.719 | 7.641 | 4.223 | −0.449 | 4.022 | **17.565** | 12.357 |
| 2031-10-27 | 96.459 | 16.046 | 7.138 | 4.051 | −0.613 | 3.376 | **16.370** | 10.547 |
| 2032-10-27 | 96.775 | 15.969 | 6.968 | 4.161 | 0.047 | 2.226 | **16.502** | 9.737 |
| 2033-10-27 | 98.710 | 16.155 | 6.910 | 4.343 | 0.290 | 2.172 | **16.259** | 8.787 |
| 2034-10-27 | 101.301 | 16.487 | 6.888 | 4.559 | 0.389 | 2.127 | **16.301** | 8.068 |
| 2035-10-27 | 103.889 | 16.798 | 6.857 | 4.779 | 0.388 | 2.078 | **16.410** | 7.438 |
| 2036-10-27 | 106.494 | 16.993 | 6.816 | 5.005 | 0.391 | 1.906 | **16.507** | 6.852 |

`$111.349B explicit PV + $104.985B terminal PV + $5.452B excess assets − $7.020B talc = $214.766B equity ÷ 2,448.6M = $87.709880/share.`

## Partition audit

The final assignment order remains O5 → O4 → O3 → O1 → O2.

- O5 has first priority upon capital failure.
- O4 has second priority upon two MedTech blocks and failed P6 recovery.
- O3 requires `E>N` at P3, P4, P5, P8, and P10.
- O1 requires `N≥E` at P3–P5 and every period P6–P10.
- O2 receives every residual future.

Corrected O4 has `N≥E` at P3, `E>N` at P4 and P5, and `N≥E` at P8 and P10. It satisfies neither O1 nor O3 but assigns to O4 first because its MedTech tests remain satisfied. Priority resolves O5/O4 overlap, O1 and O3 require conflicting conditions, and O2 makes the partition exhaustive.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Innovation Compounding | 25% | **$138.42** |
| O2 | Managed Renewal | 45% | **$103.43** |
| O3 | Exclusivity Squeeze | 20% | **$76.68** |
| O4 | Platform Dislocation | 9% | **$87.71** |
| O5 | Capital Failure | 1% | **$0.00** |

**Weighted fair value:** **$104.38/share**

`0.25×138.419168 + 0.45×103.429243 + 0.20×76.682294 + 0.09×87.709880 + 0.01×0 = $104.378299`.

**Fixed:**

| Where | Error | Before → after |
|---|---|---|
| All forecast and partition-test period labels | Period ends were one day earlier than `t` years after the valuation date. | `2027-10-26 … 2036-10-26` → **`2027-10-27 … 2036-10-27`**; **$0.00/share effect** |

**Left as is:**

| Problem | Signed per-share effect |
|---|---:|
| P10 other reinvestment is solved to reach a target owner-cash margin rather than derived from product/license schedules. | **−$4.62 weighted [estimate]** if P9’s rate continues through P10. |
| No balancing operating-balance-sheet or R&D-capital schedule independently establishes terminal growth. | **−$15.41 weighted [estimate]** under zero terminal growth; overlaps the preceding sensitivity. |
| The remaining opioid-settlement liability lacks payment timing, tax treatment, and present value. | **$0 to −$0.36 weighted [bound]**. |
| Joint application of the preceding effects, accounting for overlap. | **−$19.13 weighted [estimate/bound]**, producing the previously reported $85.25 stress value. |

```json
[
  {
    "id": "O1",
    "name": "Innovation Compounding",
    "description": "Renewal medicines repeatedly outgrow the erosion cohort through period 10 while retained MedTech platforms scale without a two-block failure.",
    "probability": 0.25,
    "fair_value": 138.42
  },
  {
    "id": "O2",
    "name": "Managed Renewal",
    "description": "New products replace patent-cliff losses unevenly, MedTech recovers selectively, and neither persistent innovation dominance nor persistent erosion occurs.",
    "probability": 0.45,
    "fair_value": 103.43
  },
  {
    "id": "O3",
    "name": "Exclusivity Squeeze",
    "description": "Biosimilar, generic, and pricing erosion persistently exceeds renewal-product contribution while fixed infrastructure and reinvestment compress cash conversion.",
    "probability": 0.20,
    "fair_value": 76.68
  },
  {
    "id": "O4",
    "name": "Platform Dislocation",
    "description": "At least two defined MedTech platform blocks fail without the required period-6 recovery while the pharmaceutical business follows the modal renewal path.",
    "probability": 0.09,
    "fair_value": 87.71
  },
  {
    "id": "O5",
    "name": "Capital Failure",
    "description": "A compound legal, product, regulatory, or financing shock causes default, restructuring, or liquidation and leaves common equity with no recovery.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```