# ServiceNow (NOW) — review stage

No additional error needs fixing. The independently rebuilt values reproduce the refute-stage corrections to substantially less than $0.000001 per share. Compare made no model changes.

Units are USD millions except per-share amounts. `[S]` denotes a sourced fact, `[D]` a derived amount and `[J]` a judgment. Source facts were retrieved during the preceding stages on 2026-10-29, 20:36–20:50 CDT. Calculations are preserved in [review.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NOW-20261029T235003Z-86af/review.ps1).

## Touched baseline

The normalized TTM owner-cash correction reproduces:

```text
TTM revenue              = 13,278 + 11,863 - 9,710 = 15,431
Reported owner cash      = 1,445 + 1,267 - 584 - (-457) - 199
                         = 2,386, or 15.46%

Normalized net income    = (1,493 operating income - 158 interest) × (1 - 21%)
                         = 1,054.65
Normalized owner cash    = 1,054.65 + 1,267 - 584 - (-457) - 199
                         = 1,995.65, or 12.93%
```

These are derived from ServiceNow’s FY2025 statements and Q3 2026 year-to-date statements. [FY2025 Form 10-K, pp. 60, 71 and 73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [Q3 2026 results, Statements of Operations and Cash Flows](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx). `[S/D]`

The normalization changes the historical comparison, not forecast values, because forecast earnings already exclude separately valued asset income.

## Recomputed changed schedules

Cash is received at each period end. Negative working-capital investment is a cash release. The discount rate remains:

```text
r = 4.98% Treasury + 4.20% implied ERP = 9.18%
```

[U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026-10-29 observation](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran implied ERP, 2026-10-01 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm). `[S/D]`

### O3 — Open-agent squeeze

| P | End | Revenue | Operating income | Net income | D&A | Capex | WC investment | Commission investment | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 16,799.67 | 1,679.97 | 1,064.67 | 1,259.98 | 503.99 | (68.43) | 184.80 | 1,704.30 | 1.091800 | 1,561.00 |
| 2 | 2028-10-29 | 17,965.65 | 1,437.25 | 882.63 | 1,257.60 | 538.97 | (58.30) | 197.62 | 1,461.93 | 1.192027 | 1,226.42 |
| 3 | 2029-10-29 | 18,853.43 | 1,131.21 | 632.95 | 1,225.47 | 603.31 | (44.39) | 207.39 | 1,092.12 | 1.301455 | 839.15 |
| 4 | 2030-10-29 | 19,402.81 | 970.14 | 474.11 | 1,164.17 | 640.29 | (27.47) | 203.73 | 821.73 | 1.420929 | 578.30 |
| 5 | 2031-10-29 | 19,580.62 | 1,174.84 | 627.92 | 1,076.93 | 665.74 | (8.89) | 195.81 | 852.20 | 1.551370 | 549.32 |
| 6 | 2032-10-29 | 19,564.72 | 1,369.53 | 777.78 | 978.24 | 684.77 | 0.79 | 195.65 | 874.81 | 1.693786 | 516.48 |
| 7 | 2033-10-29 | 19,358.79 | 1,548.70 | 915.38 | 890.50 | 696.92 | 10.30 | 193.59 | 905.08 | 1.849276 | 489.42 |
| 8 | 2034-10-29 | 19,065.92 | 1,715.93 | 1,039.59 | 819.83 | 705.44 | 14.64 | 190.66 | 948.68 | 2.019039 | 469.87 |
| 9 | 2035-10-29 | 18,875.26 | 1,887.53 | 1,171.20 | 773.89 | 717.26 | 9.53 | 188.75 | 1,029.54 | 2.204387 | 467.04 |
| 10 | 2036-10-29 | 18,875.26 | 2,076.28 | 1,316.36 | 755.01 | 717.26 | 0.00 | 188.75 | 1,165.36 | 2.406750 | 484.20 |

### O4 — Integration fracture

| P | End | Revenue | Operating income | Net income | D&A | Capex | WC investment | Commission investment | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 15,399.94 | (770.00) | (1,085.00) | 1,309.00 | 385.00 | 1.55 | 154.00 | (316.55) | 1.091800 | (289.94) |
| 2 | 2028-10-29 | 14,629.95 | (1,170.40) | (1,490.40) | 1,170.40 | 365.75 | 38.50 | 131.67 | (855.92) | 1.192027 | (718.04) |
| 3 | 2029-10-29 | 14,333.07 | (286.66) | (616.66) | 1,074.98 | 401.33 | 14.84 | 114.66 | (72.52) | 1.301455 | (55.72) |
| 4 | 2030-10-29 | 14,472.26 | 289.45 | (80.55) | 940.70 | 434.17 | (6.96) | 101.31 | 331.63 | 1.420929 | 233.39 |
| 5 | 2031-10-29 | 14,757.55 | 737.88 | 282.72 | 855.94 | 472.24 | (14.26) | 103.30 | 577.38 | 1.551370 | 372.18 |
| 6 | 2032-10-29 | 15,196.09 | 1,063.73 | 536.19 | 805.39 | 516.67 | (21.93) | 106.37 | 740.47 | 1.693786 | 437.17 |
| 7 | 2033-10-29 | 15,647.70 | 1,251.82 | 680.83 | 782.39 | 563.32 | (22.58) | 109.53 | 812.95 | 1.849276 | 439.60 |
| 8 | 2034-10-29 | 15,956.30 | 1,436.07 | 818.49 | 749.95 | 606.34 | (15.43) | 95.74 | 881.79 | 2.019039 | 436.74 |
| 9 | 2035-10-29 | 16,193.44 | 1,619.34 | 959.33 | 696.32 | 663.93 | (11.86) | 97.16 | 906.42 | 2.204387 | 411.19 |
| 10 | 2036-10-29 | 16,355.38 | 1,799.09 | 1,097.38 | 654.22 | 703.28 | (8.10) | 98.13 | 958.28 | 2.406750 | 398.16 |

## Terminal and value reconciliation

| Outcome | Explicit PV | P10 NOPAT | Modeled P11 reinvestment | Required P11 reinvestment | Added reinvestment | Corrected P11 owner cash | Terminal value at P10 | PV terminal | Equity value | Review value | Refute-stage value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O3 | 7,181.21 | 1,640.26 | 152.51 | 180.46 | **27.95** | 1,149.06 | 14,047.18 | 5,836.58 | 20,528.79 | **$19.551225211** | $19.551225 |
| O4 | 1,664.74 | 1,421.28 | 140.49 | 156.37 | **15.88** | 951.98 | 11,637.95 | 4,835.55 | 14,011.28 | **$13.344078670** | $13.344079 |

The terminal correction remains:

```text
Required P11 reinvestment = P10 NOPAT × (1 + g) × g / r
Corrected terminal cash   = modeled P11 owner cash - added reinvestment
Terminal value            = corrected terminal cash / (r - g)
```

The differences from the prior stage’s six-decimal displays are only rounding:

| Outcome | Before correction | Review recomputation | Per-share change |
|---|---:|---:|---:|
| O3 | $19.686445901 | $19.551225211 | **$(0.135220789)** |
| O4 | $13.420895887 | $13.344078670 | **$(0.076817217)** |

Control recomputations also reproduce O1 at $110.856510133 and O2 at $70.914894858. O5 remains floored at $0.00; its previously reproduced unfloored value is $(2.458442).

## Partition and change checks

The final ordered rule remains O5, O4, O3, O1 and then residual O2.

| Outcome | Rechecked condition | Result |
|---|---|---|
| O5 | Financing, restructuring or liquidation condition is tested first. | Exclusive by priority. |
| O4 | Named fracture; P1 and P2 owner-cash margins are (2.06)% and (5.85)%, both below 8%. | Passes O4 path. |
| O3 | External displacement; subscription growth is 5% in P3, 3% in P4 and 0% in P10. | Passes the consecutive sub-7% and P10 sub-5% tests. |
| O1 | P5 gates pass; P10 third-party actions are 45%, renewal 97% and owner-cash margin 22%. | Passes the persistence tests. |
| O2 | Every future not assigned by an earlier test. | Makes the partition exhaustive. |

Priority resolves every possible pairwise overlap, while O2 assigns the residual. Cross-cutting shocks are classified by the first resulting business condition they satisfy.

The applied changes follow the policy’s change rule:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Normalize historical owner cash to exclude separately valued asset income | O1–O5 | Unchanged | Unchanged |
| Calculate terminal return using NOPAT and require hurdle-rate reinvestment | O3 | 0.12 → 0.12 | $19.69 → **$19.55** |
| Calculate terminal return using NOPAT and require hurdle-rate reinvestment | O4 | 0.08 → 0.08 | $13.42 → **$13.34** |
| Repair late-displacement and O1-persistence tests | O1–O3 | Unchanged | Unchanged |
| Compare-stage discrepancies | O1–O5 | Unchanged | Unchanged |
| Probability-weighted total |  | 1.00 → 1.00 | $71.44 → **$71.42** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI execution standard | 0.30 | **$110.86** |
| O2 | Workflow compounder | 0.49 | **$70.91** |
| O3 | Open-agent squeeze | 0.12 | **$19.55** |
| O4 | Integration fracture | 0.08 | **$13.34** |
| O5 | Capital reset | 0.01 | **$0.00** |

**Weighted fair value:** **$71.42 per share.** Exact-driver calculation is $71.418924839; using the displayed cent-rounded outcome values gives $71.4171, which also rounds to $71.42. Probability totals exactly 1.00.

**Fixed:**

| Where | Error | Before → after |
|---|---|---|
| None | No additional arithmetic, transcription or formula error was found. | Unchanged |

**Left as is:**

| Problem | Signed per-share effect |
|---|---|
| O1/O2 structural switching-cost durability beyond P10 remains conditional. | **$(9.16)** weighted estimate if terminal excess returns are removed: O1 $(17.77), O2 $(7.81). |
| Private strategic-investment carrying value could be lost. | Full-loss bound: O1–O4 $(1.95) each; **$(1.93)** weighted. |
| O4 does not separate noncash impairment from cash remediation. | No evidence-supported signed numerical bound; conditionally positive if modeled losses contain noncash impairment, but potentially negative if omitted remediation cash dominates. |

```json
[
  {
    "id": "O1",
    "name": "AI execution standard",
    "description": "ServiceNow becomes a recurring cross-vendor AI execution and governance layer while retaining at least 97% renewal and an owner-cash margin of at least 18% through P10.",
    "probability": 0.30,
    "fair_value": 110.86
  },
  {
    "id": "O2",
    "name": "Workflow compounder",
    "description": "Installed-workflow switching costs sustain compounding, but ServiceNow never satisfies the AI-execution-standard gates and avoids a qualifying fracture, displacement, or capital reset.",
    "probability": 0.49,
    "fair_value": 70.91
  },
  {
    "id": "O3",
    "name": "Open-agent squeeze",
    "description": "External AI or workflow vendors displace ServiceNow, producing two consecutive sub-7% growth tests during P3 through P10 and growth below 5% at P10.",
    "probability": 0.12,
    "fair_value": 19.55
  },
  {
    "id": "O4",
    "name": "Integration fracture",
    "description": "A named acquisition, implementation, security, or compliance failure causes customer or asset impairment and owner-cash margin below 8% for two consecutive periods.",
    "probability": 0.08,
    "fair_value": 13.34
  },
  {
    "id": "O5",
    "name": "Capital reset",
    "description": "A financing or solvency event causes restructuring, liquidation, or an equity-wiping recapitalization.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```