# SPCX final review

No numerical correction is required. The post-refute values reproduce from the drivers, and Compare adopted no model changes. The only small defect was the missing consolidated before/after change log; it is restored below.

Amounts are USD billions except per-share figures. `[S]` denotes a sourced fact and `[D]` a derived amount. Sources were retrieved October 29, 2026; the corrections rely on SpaceX’s [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), particularly p. 5, p. 9, Notes 9 and 13, and “Potential Business Combination,” p. 38.

## Baseline and common inputs rechecked

The historical TTM baseline remains unchanged:

```text
Owner cash = common NI + D&A − capex − WC investment − other reinvestment
           = −3.431 + 10.851 − 54.960 − (−2.009) − (−0.531)
           = −45.000 [D]
```

The valuation-date stub and corrected common inputs reproduce as follows:

```text
Annual interest = 2.28036 + (4 × 0.058) = 2.51236
Stub investment income = 0.873 × 29 / 92 = 0.2751847826
Stub owner cash = −10.0297425992
Excess assets = 77.378 − 10.0297425992 = 67.3482574008

r = 0.0918
g = 0.0380
Diluted shares = 14.114063709 billion
10-year discount factor = (1 + 0.0918)^10 = 2.4067495523
10-year PV factor = 0.4154981556
```

The September 30–October 29 stub is already realized at the valuation date and enters excess assets, not future receipts. Period 1 ends October 29, 2027; all forecast cash is received at period-end.

## Changed schedules

Only interest, resulting tax/net income, owner cash, and excess assets changed. Revenue and the underlying D&A, capex, working-capital, and other-reinvestment schedules remain as previously printed.

### O1 Combination Deal and O3 Compute Pivot

| P | End date | Revenue | Interest | Tax | Common NI | O1 owner cash | O3 owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 169.302 | 2.512 | 1.129 | 21.448 | (90.970) | (90.970) |
| 2 | 2028-10-29 | 285.110 | 2.512 | 5.612 | 50.507 | (74.332) | (71.332) |
| 3 | 2029-10-29 | 374.814 | 2.512 | 13.965 | 79.136 | 55.219 | 55.219 |
| 4 | 2030-10-29 | 431.364 | 2.512 | 21.995 | 100.200 | 106.383 | 106.383 |
| 5 | 2031-10-29 | 479.010 | 2.512 | 30.239 | 113.755 | 83.750 | 83.750 |
| 6 | 2032-10-29 | 507.444 | 2.512 | 32.028 | 120.486 | 86.467 | 86.467 |
| 7 | 2033-10-29 | 520.536 | 2.512 | 31.918 | 120.074 | 87.089 | 87.089 |
| 8 | 2034-10-29 | 545.824 | 2.512 | 32.460 | 122.113 | 89.616 | 89.616 |
| 9 | 2035-10-29 | 560.966 | 2.512 | 32.321 | 121.590 | 89.224 | 89.224 |
| 10 | 2036-10-29 | 575.472 | 2.512 | 32.084 | 120.697 | 69.914 | 69.914 |

O1’s P2 difference is the retained $3 billion transaction-cost judgment.

### O2 Dual Engines

| P | End date | Revenue | Interest | Tax | Common NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 171.356 | 2.512 | 1.167 | 22.165 | (103.671) |
| 2 | 2028-10-29 | 315.576 | 2.512 | 6.464 | 58.172 | (82.553) |
| 3 | 2029-10-29 | 451.320 | 2.512 | 17.413 | 98.672 | 60.445 |
| 4 | 2030-10-29 | 576.125 | 2.512 | 30.399 | 138.486 | 137.944 |
| 5 | 2031-10-29 | 670.228 | 2.512 | 43.790 | 164.735 | 159.692 |
| 6 | 2032-10-29 | 745.294 | 2.512 | 50.049 | 188.278 | 164.753 |
| 7 | 2033-10-29 | 793.776 | 2.512 | 53.361 | 200.739 | 170.937 |
| 8 | 2034-10-29 | 833.457 | 2.512 | 54.646 | 205.575 | 170.272 |
| 9 | 2035-10-29 | 858.198 | 2.512 | 54.739 | 205.922 | 165.815 |
| 10 | 2036-10-29 | 874.160 | 2.512 | 54.121 | 203.597 | 129.196 |

### O4 Orbital Network

| P | End date | Revenue | Interest | Tax | Common NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 143.552 | 2.512 | 0.000 | (0.848) | (77.047) |
| 2 | 2028-10-29 | 102.978 | 2.512 | 0.825 | 7.424 | (33.774) |
| 3 | 2029-10-29 | 102.940 | 2.512 | 3.360 | 19.041 | (15.320) |
| 4 | 2030-10-29 | 129.799 | 2.512 | 6.496 | 29.594 | 33.008 |
| 5 | 2031-10-29 | 163.790 | 2.512 | 10.313 | 38.798 | 43.885 |
| 6 | 2032-10-29 | 199.613 | 2.512 | 13.157 | 49.494 | 39.355 |
| 7 | 2033-10-29 | 235.331 | 2.512 | 15.737 | 59.201 | 42.706 |
| 8 | 2034-10-29 | 264.360 | 2.512 | 17.587 | 66.159 | 46.983 |
| 9 | 2035-10-29 | 289.046 | 2.512 | 18.955 | 71.307 | 50.310 |
| 10 | 2036-10-29 | 301.118 | 2.512 | 19.351 | 72.798 | 49.117 |

### O5 Core Retrenchment

| P | End date | Revenue | Interest | Tax | Common NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 142.552 | 2.512 | 0.000 | (1.879) | (65.894) |
| 2 | 2028-10-29 | 77.758 | 2.512 | 0.000 | (0.259) | (20.229) |
| 3 | 2029-10-29 | 60.855 | 2.512 | 0.745 | 4.224 | (7.042) |
| 4 | 2030-10-29 | 60.607 | 2.512 | 1.415 | 6.446 | 3.863 |
| 5 | 2031-10-29 | 63.928 | 2.512 | 2.012 | 7.569 | 4.895 |
| 6 | 2032-10-29 | 67.284 | 2.512 | 2.395 | 9.008 | 4.847 |
| 7 | 2033-10-29 | 71.728 | 2.512 | 2.800 | 10.535 | 5.138 |
| 8 | 2034-10-29 | 76.694 | 2.512 | 3.074 | 11.565 | 5.140 |
| 9 | 2035-10-29 | 81.612 | 2.512 | 3.311 | 12.457 | 6.092 |
| 10 | 2036-10-29 | 84.474 | 2.512 | 3.555 | 13.372 | 6.586 |

### O6 Capital Spiral

| P | End date | Revenue | Interest | Tax | Common NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 169.302 | 2.512 | 0.772 | 14.674 | (111.244) |
| 2 | 2028-10-29 | 160.155 | 2.512 | 0.182 | 1.634 | (99.363) |
| 3 | 2029-10-29 | 72.350 | 2.512 | 0.000 | (7.257) | (19.429) |
| 4–10 | 2030–2036 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Valuation recomputation

Terminal value is `OCF11 / (r − g)`. Equity value is explicit-period PV plus terminal-value PV plus excess assets. O6 is floored at zero.

| Outcome | PV P1–P10 | OCF11 | TV at P10 | PV of TV | Excess assets | Unfloored equity | Review value | Refute value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 237.657 | 72.646 | 1,350.299 | 561.047 | 67.348 | 866.052 | **$61.36091** | $61.36 |
| O2 | 485.190 | 134.181 | 2,494.071 | 1,036.282 | 67.348 | 1,588.820 | **$112.57002** | $112.57 |
| O3 | 240.174 | 72.646 | 1,350.299 | 561.047 | 67.348 | 868.569 | **$61.53922** | $61.54 |
| O4 | 53.673 | 51.059 | 949.051 | 394.329 | 67.348 | 515.350 | **$36.51323** | $36.51 |
| O5 | (63.175) | 6.912 | 128.476 | 53.381 | 67.348 | 57.555 | **$4.07784** | $4.08 |
| O6 | (200.175) | 0.000 | 0.000 | 0.000 | 67.348 | (132.827) | **$0.00000** | $0.00 |

Every reported refute value therefore reproduces to the cent.

## Applied-change check

| Applied finding | O1 | O2 | O3 | O4 | O5 | O6 | Weighted effect |
|---|---:|---:|---:|---:|---:|---:|---:|
| Add annualized disclosed finance-lease interest | (0.1893) | (0.1893) | (0.1893) | (0.1901) | (0.1914) | 0.0000 | **(0.1804)** |
| Add valuation-stub investment income | 0.0195 | 0.0195 | 0.0195 | 0.0195 | 0.0195 | 0.0000 | **0.0185** |
| Net correction | (0.1698) | (0.1698) | (0.1698) | (0.1706) | (0.1719) | 0.0000 | **(0.1618)** |

Both changes reproduce from filed figures and satisfy the policy’s change rule. Neither changes an outcome, probability, operating mechanism, or partition condition.

## Partition check

The partition remains mutually exclusive and jointly exhaustive:

1. During P1–P10, the first qualifying event controls: a non-distress combination assigns O1; distress first assigns O6; a bankruptcy or coercive rescue sale is O6.
2. If neither event occurs, the P5 Compute flag and P6 Orbital flag assign exactly one residual outcome: `(1,1)` O2, `(1,0)` O3, `(0,1)` O4, or `(0,0)` O5.
3. Cross-cutting shocks enter O1 or O6 only when they cause the corresponding event; otherwise they affect the two flags and economics inside O2–O5.

Thus O1/O6 cannot overlap because exact event priority controls; neither overlaps O2–O5; and the four binary flag combinations make every residual pair exclusive while covering every no-event future.

## Consolidated change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Finance-lease interest plus stub investment income | O1 | 0.12 → 0.12 | $61.53 → **$61.36** |
| Finance-lease interest plus stub investment income | O2 | 0.20 → 0.20 | $112.74 → **$112.57** |
| Finance-lease interest plus stub investment income | O3 | 0.29 → 0.29 | $61.71 → **$61.54** |
| Finance-lease interest plus stub investment income | O4 | 0.14 → 0.14 | $36.68 → **$36.51** |
| Finance-lease interest plus stub investment income | O5 | 0.20 → 0.20 | $4.25 → **$4.08** |
| Finance-lease interest plus stub investment income; equity floor still binds | O6 | 0.05 → 0.05 | $0.00 → **$0.00** |
| Combined correction | Weighted | 1.00 → 1.00 | $53.81 → **$53.65** |

## Final outcome table

Outcome table: ID | Name | Probability | Per-share value

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Combination Deal | 0.12 | **$61.36** |
| O2 | Dual Engines | 0.20 | **$112.57** |
| O3 | Compute Pivot | 0.29 | **$61.54** |
| O4 | Orbital Network | 0.14 | **$36.51** |
| O5 | Core Retrenchment | 0.20 | **$4.08** |
| O6 | Capital Spiral | 0.05 | **$0.00** |

**Weighted fair value:** `$53.6511067306`, or **$53.65 per share**. The displayed two-decimal outcome values independently produce `$53.6512`, also rounding to **$53.65**. Probability sum: **1.00**.

**Fixed:**

| Where | Error | Before → after |
|---|---|---|
| Refute/Compare handoff | Applied refute changes were not carried into one explicit per-outcome final change log | Omitted → consolidated above |
| Schedules and valuations | No arithmetic, transcription, formula, timing, or rounding error found | Unchanged |

**Left as is:**

| Problem | Signed per-share effect |
|---|---|
| O1 has no filed transaction terms; the neutral P2 exchange remains unresolved | Zero-common-recovery lower bound: O1 **−$61.36**; weighted **−$7.36** |
| O2/O4 terminal excess RONIC depends on structural-moat durability | Immediate `RONIC = r` downside bound: O2 **−$6.39**, O4 **−$4.35**; weighted **−$1.89** |
| Exact valuation-date option/RSU dilution is unavailable | Using 14.231B gross shares instead of 14.114B: weighted **−$0.44 estimate** |
| Joint application of the three sensitivities above; effects overlap | Weighted value $53.65 → $44.04, or **−$9.62 diagnostic estimate** |

```json
[
  {
    "id": "O1",
    "name": "Combination Deal",
    "description": "A non-distress combination closes before any distress event, using the retained neutral P2 exchange representative path because transaction terms remain unavailable.",
    "probability": 0.12,
    "fair_value": 61.36
  },
  {
    "id": "O2",
    "name": "Dual Engines",
    "description": "Compute repays its P1-P5 investment and reusable Starship makes Space and Connectivity repay their P1-P6 investment.",
    "probability": 0.20,
    "fair_value": 112.57
  },
  {
    "id": "O3",
    "name": "Compute Pivot",
    "description": "Compute becomes the principal cash engine while Starship fails the orbital test.",
    "probability": 0.29,
    "fair_value": 61.54
  },
  {
    "id": "O4",
    "name": "Orbital Network",
    "description": "Compute is curtailed while reusable Starship and the orbital network make Space and Connectivity self-funding.",
    "probability": 0.14,
    "fair_value": 36.51
  },
  {
    "id": "O5",
    "name": "Core Retrenchment",
    "description": "Neither growth engine repays capital, but Falcon, Dragon, and the existing Starlink business survive after contraction.",
    "probability": 0.20,
    "fair_value": 4.08
  },
  {
    "id": "O6",
    "name": "Capital Spiral",
    "description": "Cash burn and fixed claims cause default, coercive restructuring, or liquidation before a non-distress combination.",
    "probability": 0.05,
    "fair_value": 0.00
  }
]
```