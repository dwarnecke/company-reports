# SFM — Review

The corrected model passes the final arithmetic review. Independent reconstruction from the recorded drivers reproduces every Refute-stage value to the cent and the probability-weighted value at **$45.12 per share**. Compare applied no changes.

One zero-value transcription inconsistency was fixed: O4’s stale `Core Erosion` label in the calculation configuration is now `Solvent Impairment`.

All dollar amounts below are millions except per-share values. Reproducible calculations are in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/SFM-20261029T231355Z-97bd/review_calc.ps1).

## Recomputed touched baseline

| Line | FY2025 | 2026 YTD | Prior YTD | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 8,806.159 | 6,959.703 | 6,657.468 | **9,108.394** |
| Net income | 523.670 | 406.340 | 433.845 | **496.165** |
| D&A | 157.722 | 137.671 | 116.003 | **179.390** |
| Capex | 248.267 | 284.210 | 176.081 | **356.396** |
| Working-capital investment | (14.591) | 39.365 | (23.242) | **48.016** |
| Lease cash adjustment | (19.607) | 18.286 | (15.814) | **14.493** |

```text
Owner cash before lease correction = 496.165 + 179.390 - 356.396 - 48.016 = 271.143
Corrected TTM owner cash           = 271.143 + 14.493 = 285.636
Corrected owner-cash margin        = 285.636 / 9,108.394 = 3.13596%
```

Shares remain 92.770635m. Excess cash is $228.664m at September 27, less the disclosed $30.000m post-quarter repurchase and $150.000m operating minimum, or **$48.664m**.

Sources: Sprouts Farmers Market, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), cover page, pp. 4–7 and Notes 4 and 7–8; and [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), financial statements and Notes 7, 12 and 22. Retrieved October 29, 2026, 18:43–18:55 CDT.

## Recomputed changed schedules

Periods are twelve months from October 29, 2026, with end-of-period cash flows. Discount factors use repeated multiplication by `1 + 0.0918`. The rate remains the [Treasury’s 4.98% nominal 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202610&type=daily_treasury_yield_curve) plus [Damodaran’s 4.20% October 1 implied U.S. ERP](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

Revenue, net income, D&A, capex, working capital and partition variables were unchanged, so only the changed owner-cash and present-value schedules are reprinted.

| Period end | O1 owner cash | O1 PV | O2 owner cash | O2 PV | O3 owner cash | O3 PV | O4 owner cash | O4 PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | 203.87 | 186.73 | 199.26 | 182.51 | 143.36 | 131.31 | 110.95 | 101.62 |
| 2028-10-29 | 298.41 | 250.34 | 263.87 | 221.36 | 169.27 | 142.00 | 136.76 | 114.73 |
| 2029-10-29 | 453.66 | 348.58 | 343.78 | 264.15 | 195.54 | 150.25 | 126.26 | 97.01 |
| 2030-10-29 | 629.68 | 443.15 | 417.50 | 293.82 | 222.39 | 156.51 | 132.38 | 93.16 |
| 2031-10-29 | 773.99 | 498.91 | 477.42 | 307.74 | 265.69 | 171.26 | 124.61 | 80.32 |
| 2032-10-29 | 876.75 | 517.63 | 494.10 | 291.71 | 297.30 | 175.52 | 116.60 | 68.84 |
| 2033-10-29 | 908.15 | 491.08 | 485.57 | 262.57 | 320.51 | 173.32 | 107.21 | 57.97 |
| 2034-10-29 | 876.96 | 434.34 | 470.85 | 233.20 | 336.54 | 166.68 | 110.53 | 54.74 |
| 2035-10-29 | 730.88 | 331.56 | 442.16 | 200.58 | 332.77 | 150.96 | 128.21 | 58.16 |
| 2036-10-29 | 501.49 | 208.37 | 416.86 | 173.21 | 323.08 | 134.24 | 134.52 | 55.89 |

The operating balance sheets balance exactly at full precision. The largest capital-roll residual is $0.00000000000000000000000016m.

### Terminal and value reconstruction

| ID | P11 owner cash | Terminal reinvestment | Reinvestment/NOPAT | `g / reinvestment rate` | Balance-sheet return | Terminal value | PV explicit | PV terminal | Equity value | Refute → Review |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 508.51 | 150.76 | 22.72% | 8.80% | 8.63% | 7,082.26 | 3,710.68 | 2,942.66 | 6,702.01 | $72.24 → **$72.24** |
| O2 | 422.61 | 125.81 | 22.79% | 8.78% | 8.60% | 5,885.98 | 2,430.87 | 2,445.61 | 4,925.14 | $53.09 → **$53.09** |
| O3 | 335.93 | 105.75 | 23.77% | 8.42% | 8.25% | 4,678.62 | 1,552.05 | 1,943.96 | 3,544.67 | $38.21 → **$38.21** |
| O4 | 135.73 | 22.84 | 14.22% | 7.03% | 6.96% | 1,659.25 | 782.45 | 689.41 | 1,520.53 | $16.39 → **$16.39** |

Each equity value equals PV explicit plus PV terminal plus $48.664m excess cash, without a duplicate finance-obligation deduction, divided by 92.770635m shares.

Full-precision results are:

- O1: $72.2428064335
- O2: $53.0894815912
- O3: $38.2089706513
- O4: $16.3901550592

All terminal returns remain below the 9.18% hurdle.

### O5 reconstruction

| Period end | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | 8,770 | 129.58 | 175.40 | 263.10 | 50 | 0 | (8.12) | (7.44) |
| 2028-10-29 | 7,696 | (156.23) | 161.62 | 115.44 | 80 | (20) | (170.05) | (142.66) |
| 2029-10-29 | 5,695 | (457.31) | 125.29 | 28.48 | 120 | (60) | (420.49) | (323.09) |

Pre-event PV is $(473.1936)m. Adding $48.664m excess cash gives $(424.5296)m, or **$(4.5761) per share unfloored**. The common-equity floor therefore remains **$0.00**.

## Applied-change audit

| Finding | Reproduced outcome effects | Reproduced weighted effect | Evidence and change-rule check |
|---|---|---:|---|
| Add operating-lease cash adjustment | O1 +$2.2022; O2 +$1.7649; O3 +$1.3742; O4 +$0.1472; O5 $0 | $42.577432 → $44.022115, **+$1.444682** | Matches the filed ROU amortization and lease-liability cash movements and fixes the reproduced capital-roll error. Supported calculation correction. |
| Remove duplicated finance-obligation deduction | O1–O4 +$1.4346 each; O5 $0 | $44.022115 → $45.442339, **+$1.420225** | Owner cash begins with net income after interest; subtracting principal again contradicted the stated equity-cash-flow convention. Supported calculation correction. |
| Debit disclosed repurchase from cash | O1–O4 −$0.3234 each; O5 remains floored | $45.442339 → $45.122195, **−$0.320144** | Aligns September 27 cash with the October 26 post-repurchase share count using the disclosed $30m transaction. Supported calculation correction. |
| Reject trademark/private-label moat | $0.00 | $0.00 | Matches the recorded 10-K evidence and changes no modeled growth or terminal return. Supported classification correction. |
| Rename O4 solvent residual | $0.00 | $0.00 | The ordered residual includes more than core erosion; `Solvent Impairment` describes its complete scope. Supported label correction. |

Compare adopted no discrepancy, so it created no additional outcome, probability, schedule or value to recompute.

## Partition and integrity check

The final ordered rule remains mutually exclusive and exhaustive:

1. Assign O5 first if default, creditor- or court-supervised restructuring, distressed exchange or liquidation interrupts the going concern.
2. Among solvent paths, assign O1 if core demand repairs, engagement and strong-rollout tests pass, and average P6–P10 owner-cash margin reaches at least 4%.
3. Assign O2 next if core demand repairs and P6–P10 owner cash remains positive, but O1 fails.
4. Assign O3 next if core demand remains unrepaired, continuing rollout and through-P5 growth tests pass, and P2–P10 owner cash remains positive.
5. Assign every remaining solvent future to O4.

O5 preemption makes it disjoint from all solvent outcomes. O1 and O2 are disjoint by test order; O3’s unrepaired-core condition separates it from both; O4 is the exhaustive residual. Cross-cutting shocks are assigned according to their resulting observable conditions.

All five IDs and names are unique. Probabilities sum exactly:

```text
0.14 + 0.39 + 0.31 + 0.15 + 0.01 = 1.00
```

The weighted value from full-precision outcome values is $45.1221948821. From the displayed cent-rounded table it is $45.1223. Both round to **$45.12**.

## Reviewed change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Add operating-lease cash adjustment | O1 / O2 / O3 / O4 / O5 | Unchanged | $68.93→$71.13 / $50.21→$51.98 / $35.72→$37.10 / $15.13→$15.28 / $0→$0 |
| Remove duplicated finance-obligation deduction | O1 / O2 / O3 / O4 / O5 | Unchanged | $71.13→$72.57 / $51.98→$53.41 / $37.10→$38.53 / $15.28→$16.71 / $0→$0 |
| Debit post-quarter repurchase from cash | O1 / O2 / O3 / O4 / O5 | Unchanged | $72.57→$72.24 / $53.41→$53.09 / $38.53→$38.21 / $16.71→$16.39 / $0→$0 |
| Reject trademarks/private label as a present moat | O1 / O2 | 0.14→0.14 / 0.39→0.39 | Unchanged |
| Rename complete solvent residual | O4 | 0.15→0.15 | $16.39→$16.39 |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Health Flywheel | 0.14 | **$72.24** |
| O2 | Value Repair | 0.39 | **$53.09** |
| O3 | Expansion Mask | 0.31 | **$38.21** |
| O4 | Solvent Impairment | 0.15 | **$16.39** |
| O5 | Capital Failure | 0.01 | **$0.00** |

**Weighted fair value: $45.12 per share**

| Fixed: Where | Error | Before → after |
|---|---|---|
| [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/SFM-20261029T231355Z-97bd/model_calc.ps1), O4 configuration | Stale pre-Refute outcome label | `Core Erosion` → `Solvent Impairment`; $0.00 valuation effect |

| Left as is: Problem | Signed per-share effect (estimate or bound) |
|---|---|
| Existing Refute-stage joint parameter sensitivity—not a reproduced error—of $200m operating cash and 0.06157% net interest/revenue | O1 −$1.47; O2 −$1.34; O3 −$1.21; O4 −$0.82; O5 $0.00; weighted **−$1.23 estimate**. The legs overlap. |

```json
[
  {
    "id": "O1",
    "name": "Health Flywheel",
    "description": "Affordability restores core transactions while loyalty, private label and omnichannel deepen engagement, strong rollout continues, and average P6–P10 owner-cash margin reaches at least 4%.",
    "probability": 0.14,
    "fair_value": 72.24
  },
  {
    "id": "O2",
    "name": "Value Repair",
    "description": "Broader price and assortment changes restore core transactions and new stores remain productive, but part of the gross-margin concession is permanent and the path fails O1's stronger engagement tests.",
    "probability": 0.39,
    "fair_value": 53.09
  },
  {
    "id": "O3",
    "name": "Expansion Mask",
    "description": "Core traffic remains unrepaired, but continuing rollout and cohort maturation keep revenue growing through period 5 and owner cash positive through periods 2–10.",
    "probability": 0.31,
    "fair_value": 38.21
  },
  {
    "id": "O4",
    "name": "Solvent Impairment",
    "description": "Every remaining solvent path falls here, including cash-consuming repair, unrepaired demand without continuing profitable rollout, or a solvent wind-down.",
    "probability": 0.15,
    "fair_value": 16.39
  },
  {
    "id": "O5",
    "name": "Capital Failure",
    "description": "Default, creditor- or court-supervised restructuring, a distressed exchange, or liquidation interrupts the going concern.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```