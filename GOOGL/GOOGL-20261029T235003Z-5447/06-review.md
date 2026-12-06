# GOOGL — Review

Valuation date: **2026-10-29**. No rounded fair-value error was found in Compare’s final table. One reproducibility issue was fixed: O3 is now an exact driver-based recomputation rather than an estimate. Its rounded value remains **$107.16**.

Calculations are reproducible in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/GOOGL-20261029T235003Z-5447/review_calc.ps1).

## Final-input checks

The known calculation test returned `2 + 2 = 4`.

```text
Interest expense
= 126.118 × 0.0400 + 5.000 × (0.0406202 + 0.0525)
= 5.510321

Valuation-date excess assets
= 285.128 + 29-day stub owner cash of -6.3424336225
= 278.7855663775

Diluted shares = 12.46045825 billion
r = 9.18%
g = 3.80%
```

Waymo interest affected both the valuation-date stub and future periods. Relative to the pre-Waymo-interest stub, excess assets declined by $0.029595 billion. This amount is included once.

The touched TTM baseline rechecks without further change:

| Line | TTM amount |
|---|---:|
| Revenue | $471.098B |
| Common net income | $235.310B |
| Depreciation | $27.995B |
| Capex | $159.804B |
| Working-capital investment | $30.491B |
| Other identified reinvestment | $34.270B |
| SBC expense | $30.409B |
| Raw owner cash | $38.740B |

The recorded primary evidence remains the U.S. SEC, Alphabet Inc., [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), especially Note 6 p. 27, and [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), retrieved 2026-10-29 at approximately 20:53–21:06 CT. The SOFR input came from the recorded [historical CME Term SOFR table](https://www.global-rates.com/en/interest-rates/cme-term-sofr/), read with [CME’s benchmark methodology](https://www.cmegroup.com/market-data/files/cme-term-sofr-reference-rates-benchmarks.pdf).

## O3 reconstruction

The exact pre-tuning vectors preserved in the model-stage patch record are:

```text
Services margin: 38%, 34%, 30%, 26%, 23%, 21%, 20%, 20%, 20%, 20%
Cloud margin:    30%, 30%, 30%, 30%, 31%, 32%, 33%, 34%, 35%, 35%
```

They reproduce every archived checkpoint:

- Old-treatment value: $121.154144 per share
- Terminal RONIC: 12.3523%
- P10 Services margin: 20.00%
- P10 platform share: 95.8751%
- P8–P10 owner-cash margin: 14.2100%
- Explicit-period PV: $26.911B
- Terminal-value PV: $1,216.562B

After corrected preferred conversion, final Waymo interest and the terminal RONIC cap, O3 equals **$107.160919 per share**.

## Recomputed changed schedules

### O1 — Dual Engine

| End date | Revenue | Common NI | D&A | Capex | WC inv. | Other | Owner cash | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | 547.96 | 135.79 | 43.84 | 249.87 | 27.40 | 10.96 | -108.60 | 1.092 | -99.47 |
| 2028-10-29 | 635.13 | 155.35 | 60.34 | 254.05 | 25.41 | 12.70 | -76.47 | 1.192 | -64.15 |
| 2029-10-29 | 726.88 | 180.30 | 79.96 | 247.14 | 21.81 | 13.08 | -21.77 | 1.301 | -16.73 |
| 2030-10-29 | 824.38 | 206.18 | 98.93 | 230.83 | 16.49 | 13.19 | 44.60 | 1.421 | 31.39 |
| 2031-10-29 | 921.51 | 233.23 | 110.58 | 211.95 | 13.82 | 12.90 | 105.14 | 1.551 | 67.77 |
| 2032-10-29 | 1,019.48 | 258.93 | 117.24 | 193.70 | 10.19 | 12.23 | 160.04 | 1.694 | 94.48 |
| 2033-10-29 | 1,111.66 | 280.92 | 116.72 | 177.87 | 8.89 | 11.12 | 199.77 | 1.849 | 108.02 |
| 2034-10-29 | 1,199.74 | 303.11 | 113.98 | 167.96 | 7.20 | 12.00 | 229.92 | 2.019 | 113.88 |
| 2035-10-29 | 1,279.13 | 321.88 | 108.73 | 159.89 | 6.40 | 12.79 | 251.53 | 2.204 | 114.11 |
| 2036-10-29 | 1,347.85 | 337.08 | 107.83 | 161.74 | 5.39 | 13.48 | 264.30 | 2.407 | 109.82 |

### O2 — Search Subsidy

| End date | Revenue | Common NI | D&A | Capex | WC inv. | Other | Owner cash | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | 534.74 | 118.84 | 42.78 | 259.89 | 32.08 | 8.02 | -138.37 | 1.092 | -126.73 |
| 2028-10-29 | 603.81 | 121.55 | 60.38 | 259.64 | 30.19 | 9.06 | -116.95 | 1.192 | -98.11 |
| 2029-10-29 | 672.36 | 124.28 | 80.68 | 255.50 | 26.89 | 9.41 | -86.84 | 1.301 | -66.73 |
| 2030-10-29 | 741.22 | 129.17 | 96.36 | 252.01 | 22.24 | 9.64 | -58.35 | 1.421 | -41.07 |
| 2031-10-29 | 805.45 | 134.41 | 108.74 | 241.64 | 16.11 | 9.67 | -24.26 | 1.551 | -15.64 |
| 2032-10-29 | 865.51 | 140.09 | 116.84 | 225.03 | 12.98 | 9.52 | 9.40 | 1.694 | 5.55 |
| 2033-10-29 | 918.99 | 147.75 | 119.47 | 202.18 | 9.19 | 9.19 | 46.66 | 1.849 | 25.23 |
| 2034-10-29 | 968.15 | 156.12 | 116.18 | 183.95 | 7.75 | 9.68 | 70.92 | 2.019 | 35.13 |
| 2035-10-29 | 1,009.52 | 163.29 | 106.00 | 171.62 | 6.06 | 10.10 | 81.52 | 2.204 | 36.98 |
| 2036-10-29 | 1,042.07 | 166.53 | 93.79 | 156.31 | 5.21 | 10.42 | 88.37 | 2.407 | 36.72 |

### O3 — Platform Pivot

| End date | Revenue | Common NI | D&A | Capex | WC inv. | Other | Owner cash | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | 512.84 | 109.83 | 41.03 | 250.78 | 23.08 | 10.26 | -133.26 | 1.092 | -122.06 |
| 2028-10-29 | 558.14 | 107.87 | 55.81 | 234.42 | 19.53 | 11.16 | -101.44 | 1.192 | -85.10 |
| 2029-10-29 | 604.98 | 109.15 | 69.57 | 211.74 | 15.12 | 10.89 | -59.03 | 1.301 | -45.36 |
| 2030-10-29 | 657.45 | 112.51 | 82.18 | 190.66 | 11.83 | 10.52 | -18.33 | 1.421 | -12.90 |
| 2031-10-29 | 716.02 | 125.22 | 89.50 | 171.84 | 8.59 | 10.02 | 24.27 | 1.551 | 15.64 |
| 2032-10-29 | 781.03 | 141.66 | 93.72 | 156.21 | 7.81 | 9.37 | 61.99 | 1.694 | 36.60 |
| 2033-10-29 | 849.56 | 160.50 | 93.45 | 144.42 | 6.80 | 8.50 | 94.24 | 1.849 | 50.96 |
| 2034-10-29 | 916.51 | 182.76 | 91.65 | 137.48 | 5.50 | 9.17 | 122.27 | 2.019 | 60.56 |
| 2035-10-29 | 973.80 | 202.89 | 87.64 | 136.33 | 4.87 | 9.74 | 139.59 | 2.204 | 63.32 |
| 2036-10-29 | 1,024.68 | 216.81 | 81.97 | 133.21 | 4.10 | 10.25 | 151.23 | 2.407 | 62.84 |

## Terminal and per-share reconciliation

O1 and O3 terminal reinvestment is increased until terminal RONIC equals `r = 9.18%`. O2 and O4 were already below the hurdle.

| ID | PV P1–P10 | PV terminal | Excess assets | Unfloored equity | Exact per share | Compare |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 459.119 | 1,611.810 | 278.786 | 2,349.715 | 188.573716 | 188.57 |
| O2 | -208.670 | 709.734 | 278.786 | 779.850 | 62.585945 | 62.59 |
| O3 | 24.510 | 1,031.979 | 278.786 | 1,335.274 | 107.160919 | 107.16 |
| O4 | -535.589 | -319.875 | 278.786 | -576.678 | 0.000000 after floor | 0.00 |
| O5 | -236.763 pre-event receipts/recovery | — | — | -236.763 | 0.000000 after floor | 0.00 |

## Probability and partition checks

```text
0.34 + 0.37 + 0.10 + 0.18 + 0.01 = 1.00
```

The abstract partition remains mutually exclusive and exhaustive: O5’s legal distress condition is tested first; every remaining future then occupies exactly one Search-retention state and one platform-return state.

| Scheduled ID | Avg. real Search P8–P10 | Services-margin passes | Platform-share passes | P8–P10 owner margin | Search retained | Platform high after cap | Cell reached |
|---|---:|---:|---:|---:|---|---|---|
| O1 | 365.80 | 3/3 | 3/3 | 19.49% | Yes | Yes | O1 |
| O2 | 304.79 | 3/3 | 3/3 | 7.97% | Yes | No | O2 |
| O3 | 105.55 | 0/3 | 3/3 | 14.17% | No | No | **O4** |
| O4 | 81.89 | 0/3 | 2/3 | -9.04% | No | No | O4 |

O3’s restored representative schedule still fails its named cell after the terminal RONIC cap: 9.18% is not greater than `r`, and 14.17% is below the 18% alternative. Correcting this would require a new evidence-based O3 path or revised outcomes and probabilities, which Review cannot invent.

## Applied-change audit

Every applied change meets the policy’s change rule: the preferred-stock, TTM and sensitivity corrections were reproduced calculation errors; O3 tuning was reversed using the recorded original drivers; the terminal cap followed the sourced durability finding; and Compare’s only adopted DCF discrepancy was the primary-evidence Waymo loan. No probability changed.

Change log: Finding | ID | Probability before -> after | Value before -> after
---|---|---|---:
F1 preferred conversion | O1 | 34% -> 34% | $229.24 -> $229.79
F1 preferred conversion | O2 | 37% -> 37% | $61.73 -> $63.01
F1 preferred conversion | O3 | 10% -> 10% | $158.78 -> $159.63
F1 preferred conversion | O4 | 18% -> 18% | $0.00 -> $0.00
F1 preferred conversion | O5 | 1% -> 1% | $0.00 -> $0.00
F5 undo threshold tuning | O3 | 10% -> 10% | $159.63 -> $122.17
F6 terminal RONIC cap | O1 | 34% -> 34% | $229.79 -> $189.00
F6 terminal RONIC cap | O3 | 10% -> 10% | $122.17 -> $107.59
Waymo term-loan interest | O1 | 34% -> 34% | $189.00 -> $188.57
Waymo term-loan interest | O2 | 37% -> 37% | $63.01 -> $62.59
Waymo term-loan interest | O3 | 10% -> 10% | $107.59 -> $107.16
Waymo term-loan interest | O4 | 18% -> 18% | $0.00 -> $0.00
Waymo term-loan interest | O5 | 1% -> 1% | $0.00 -> $0.00
Review exact O3 reconstruction | O3 | 10% -> 10% | $107.16 estimate -> $107.16 exact

Outcome table: ID | Name | Probability | Per-share value
---|---|---:|---:
O1 | Dual Engine | 34% | **$188.57**
O2 | Search Subsidy | 37% | **$62.59**
O3 | Platform Pivot | 10% | **$107.16**
O4 | Franchise Erosion | 18% | **$0.00**
O5 | Financial Distress | 1% | **$0.00**

Weighted fair value: **$97.99**

```text
0.34 × 188.5737162601
+ 0.37 × 62.5859449873
+ 0.10 × 107.1609188234
= 97.9879550561
```

Fixed: Where | Error | Before -> after
---|---|---
O3 schedule and outcome table | Refute and Compare carried O3 as an estimate because only rounded archived output had been used. | $107.16 estimate -> **$107.16 exact**; no rounded value change
Final change-log audit | The final table had not been checked against every earlier edit in one place. | All five IDs now appear with before/after values; probabilities remain unchanged

Left as is: Problem | Signed per-share effect (estimate or bound)
---|---
O3’s representative path maps to O4 after the terminal cap. | Mechanical reassignment of O3’s 10% weight to the current $0 O4 representative changes weighted value by **-$10.72 to $87.27 (estimate)**; a proper replacement-path effect remains unresolved.
FY2027–28 capex remains unsupported at a precise level by primary guidance. | Compare’s capex-only diagnostic is an **upper cash-drag bound of -$12.34 weighted**; it overlaps other operating-path uncertainty.
O5 lacks a forecast legal or contractual trigger despite requiring one. | Reassigning its 1% weight to the current $0 O4 representative has **$0.00 weighted effect (mechanical estimate)**; a properly specified alternative path remains indeterminate.

```json
[
  {
    "id": "O1",
    "name": "Dual Engine",
    "description": "Search retains at least 80% of baseline real revenue while the non-Search platforms satisfy the high-return test and no parent distress occurs.",
    "probability": 0.34,
    "fair_value": 188.57
  },
  {
    "id": "O2",
    "name": "Search Subsidy",
    "description": "Search remains resilient while the platform portfolio fails the high-return test and no parent distress occurs.",
    "probability": 0.37,
    "fair_value": 62.59
  },
  {
    "id": "O3",
    "name": "Platform Pivot",
    "description": "Search loses real scale while the platform portfolio satisfies the high-return test and no parent distress occurs.",
    "probability": 0.10,
    "fair_value": 107.16
  },
  {
    "id": "O4",
    "name": "Franchise Erosion",
    "description": "Search loses real scale and the platform portfolio also fails the high-return test without a parent distress event.",
    "probability": 0.18,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Financial Distress",
    "description": "An uncured parent default, coercive restructuring, liquidation, or common cancellation occurs before the end of period 10.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```