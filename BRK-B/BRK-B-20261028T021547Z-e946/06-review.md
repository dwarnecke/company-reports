# BRK.B review

Valuation date: **2026-10-27**. Dollars are millions except per-share amounts. Calculations use PowerShell `Decimal` and repeated-multiplication discount factors.

## Result

The corrected O6 schedule, its **$421.62** value, the Bending Spoons zero-value reclassification, all probabilities, and the partition reproduce.

One presentation error is fixed:

- Unrounded outcome values weight to **$369.474783451201**, or $369.47.
- The required cent-rounded table and JSON values weight to **$369.475200000000**, which rounds to **$369.48**.

The final table-level weighted fair value is therefore **$369.48** so it reproduces directly from the table and JSON.

## Changed schedule: O6

O6 was independently rebuilt from its opening segment revenues and annual growth, margin, D&A, capex, working-capital, and reinvestment drivers.

| Corrected O6 line | P8: 2034-10-27 | P9: 2035-10-27 | P10: 2036-10-27 |
|---|---:|---:|---:|
| Manufacturing after-tax margin | 14.333333% | 13.666667% | 13.000000% |
| Service/Retail after-tax margin | 3.666667% | 3.433333% | 3.200000% |
| Revenue | 539,002.869 | 555,189.277 | 571,861.603 |
| Net income attributable to common | 61,484.219 | 62,561.165 | 63,463.214 |
| + D&A | 20,482.109 | 20,986.155 | 21,501.996 |
| − capex | (31,262.166) | (31,923.383) | (32,596.111) |
| − working-capital investment | (912.517) | (809.320) | (833.616) |
| − other reinvestment | — | — | — |
| **Owner cash flow** | **49,791.644** | **50,814.616** | **51,535.483** |
| Discount factor at 9.19% | 0.494922356485 | 0.453267109153 | 0.415117784736 |
| PV owner cash | 24,642.998 | 23,032.594 | 21,393.295 |

```text
PV P1-P10 corrected owner cash                         224,161.467381493
P10 terminal value = 51,535.482896 × 1.03/(.0919-.03) 857,537.114428769
PV terminal value                                     355,978.907270761
+ provisional excess assets                           322,430.000000000
= equity value                                        902,570.374652254
/ 2,140.710161m B-equivalent shares                       $421.621941679
```

| O6 state | Per-share value | Weighted effect |
|---|---:|---:|
| Before Refute F1 | $453.060430289 | — |
| After Refute F1 | $421.621941679 | — |
| Change | **−$31.438488610** | **−$7.545237266** at 24% |

This reproduces the recorded **$453.06 → $421.62** change and **−$7.55** weighted effect.

## Compare-stage reclassification

The completed $600m Bending Spoons investment reproduces as follows:

```text
Provisional excess cash before                         322,430
− completed Bending Spoons purchase                       (600)
= provisional excess cash after                        321,830
+ separately identified investment at cost                 600
= total provisional excess assets                      322,430
Net value effect                                             0
Each offsetting component per B share                 $0.280280820
```

The conditional $330m placement remains unbooked. No owner cash flow, outcome probability, or value changes.

## Final checks

- Seven unique IDs and seven names are present.
- Probabilities total **1.000000000000**.
- O6 and the Bending Spoons reclassification both appear in prior change logs.
- All 21 outcome pairs remain exclusive under the priority ordering.
- O7 remains the exhaustive complement, including equality and missing-test data.
- The JSON contains seven outcomes, totals to 1.00, and weights to $369.48.

The complete reproduction is in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BRK-B-20261028T021547Z-e946/review_calc.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital fracture | 1% | $0.00 |
| O2 | Insurance erosion | 9% | $306.50 |
| O3 | Utility compact break | 7% | $354.53 |
| O4 | Rail displacement | 5% | $352.64 |
| O5 | Deployment drag | 13% | $317.41 |
| O6 | Productive renewal | 24% | $421.62 |
| O7 | Disciplined continuity | 41% | $382.90 |
| **Probability-weighted fair value** |  | **100%** | **$369.48** |

Weighted fair value: **$369.48** from the cent-rounded final outcome values. The unrounded schedule-level value is $369.474783451201.

Fixed:

| Where | Error | Before → after |
|---|---|---|
| Final outcome table, weighted total | The prior total used hidden unrounded values and did not recompute from the required cent-rounded table and JSON values. | **$369.47 → $369.48** |

Left as is:

| Problem | Signed per-share effect |
|---|---|
| The operating/insurance reserve within the provisional $322.430bn excess-asset amount remains undisclosed. | Removing the entire amount is a conservative **−$149.11 weighted bound**; restoring reserve income would reduce the downside. |
| The 5% marginal working-capital rate remains a judgment not fitted to volatile filed history. | **±$4.53 weighted estimate** at 0%/10%; it overlaps the reserve sensitivity and is not applied. |

```json
[
  {
    "id": "O1",
    "name": "Capital fracture",
    "description": "Berkshire or a core subsidiary enters default, seizure, liquidation or court restructuring, impairing common-owner receipts.",
    "probability": 0.01,
    "fair_value": 0.00
  },
  {
    "id": "O2",
    "name": "Insurance erosion",
    "description": "Absent O1, persistent underwriting losses and float or capital impairment erode insurance economics while the other businesses continue.",
    "probability": 0.09,
    "fair_value": 306.50
  },
  {
    "id": "O3",
    "name": "Utility compact break",
    "description": "Absent earlier triggers, unrecovered wildfire losses or regulatory disallowances break BHE's compact and suppress owner cash.",
    "probability": 0.07,
    "fair_value": 354.53
  },
  {
    "id": "O4",
    "name": "Rail displacement",
    "description": "Absent earlier triggers, structural rail displacement keeps BNSF margins and real owner cash below the partition thresholds.",
    "probability": 0.05,
    "fair_value": 352.64
  },
  {
    "id": "O5",
    "name": "Deployment drag",
    "description": "Absent O1 through O4, material operating deployment earns below 9.19% and is confirmed by impairments, disposals or stagnant per-share owner cash.",
    "probability": 0.13,
    "fair_value": 317.41
  },
  {
    "id": "O6",
    "name": "Productive renewal",
    "description": "Absent O1 through O5, material operating deployment earns above 9.19% while owner cash grows and at least two operating validations hold.",
    "probability": 0.24,
    "fair_value": 421.62
  },
  {
    "id": "O7",
    "name": "Disciplined continuity",
    "description": "Every remaining future follows disciplined underwriting and selective deployment without firing any O1 through O6 test.",
    "probability": 0.41,
    "fair_value": 382.90
  }
]
```