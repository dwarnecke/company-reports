# SFM — Refute

The audit found three calculation errors. Correcting them raises the probability-weighted scenario value from **$42.58 to $45.12 per share**, a net **+$2.54**. Probabilities remain unchanged.

Full memo: [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/SFM-20261029T231355Z-97bd/refute.md)  
Decimal reproduction: [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/SFM-20261029T231355Z-97bd/refute_calc.ps1)

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | O1–O4; O5 floored | Q3 cash-flow statement reports ROU-asset amortization and operating-lease-liability cash movements; the model forecast both balances. | Net income contains straight-line lease expense, not lease cash paid. Omitting `Δ(lease liability − ROU asset)` broke the common-capital roll. | Add the lease cash adjustment to owner cash and subtract it from terminal reinvestment. | Reproduced error | O1 +$2.20; O2 +$1.76; O3 +$1.37; O4 +$0.15; O5 $0; weighted **+$1.44** | Yes |
| F2 | Material | Calculation error | All; O5 floored | Owner cash starts with net income after interest; existing obligations are assumed refinanced with zero net borrowing. | PV of those flows is already equity value. Subtracting $133.086 of finance obligations again applies an FCFF adjustment to FCFE. | Keep interest in net income, but remove the second principal deduction. | Reproduced error | O1–O4 +$1.43 each; O5 $0; weighted **+$1.42** | Yes |
| F3 | Material | Calculation error | All; O5 floored | The October 26 share count includes a post-quarter 0.5m-share repurchase for $30m, but cash remained at September 27. | Shares and cash represented different transaction states. | Reduce cash by the known $30m while retaining the post-repurchase share count. | Reproduced error | O1–O4 −$0.32 each; O5 $0; weighted **−$0.32** | Yes |
| F4 | Minor | Assumption | O1, O2 | The 10-K asserts favorable brand perception but says IP may not create competitive advantage; no premium or preference is measured. | Trademarks prevent name copying, not competing grocery offerings. Private-label penetration is a result, not a barrier. | Reclassify trademarks/private label as unproven brand benefit or product merit. | **Rejected as a moat** | $0.00 | Classification changed |
| F5 | Minor | Assumption | O4 | The residual includes repaired-but-cash-consuming paths although “Core Erosion” described unrepaired demand. | The ordered partition was complete, but the name did not describe its full scope. | Rename O4 **Solvent Impairment**; retain core erosion as its representative path. | Original label weakened | $0.00 | Yes |
| F6 | Minor | Assumption | All | P1 is calculated from TTM revenue and annual drivers; its 299-day FY2027 component is back-solved because no FY2027 guidance exists. | The total reproduces, but the component split is not independent corroboration. | Retain P1 values and label the split as judgment. | Unresolved | Not computable without inventing guidance | No |
| F7 | Minor | Assumption | O1–O4 | Q3 net interest/revenue was 0.06157% versus 0.03% modeled; historical year-end cash was above the $150m operating minimum. | Both central inputs are reasonable but weakly pinned. | Test 0.06157% interest jointly with $200m operating cash. | Supported but uncertain | Joint sensitivity below | No |

Primary evidence was rechecked in the [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), particularly the cover page, pp. 4–7, Notes 4 and 7–8, and MD&A pp. 21–32; the [2025 10-K](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), particularly Business, trademarks, financial statements, and Notes 7, 12 and 22; and the [2023 10-K](https://www.sec.gov/Archives/edgar/data/1575515/000095017024018768/sfm-20231231.htm). Retrieved October 29, 2026, 18:43–18:55 CDT.

## Baseline correction

| Line | FY2025 | 2026 YTD | Prior YTD | TTM |
|---|---:|---:|---:|---:|
| Revenue | 8,806.159 | 6,959.703 | 6,657.468 | **9,108.394** |
| Net income | 523.670 | 406.340 | 433.845 | **496.165** |
| D&A | 157.722 | 137.671 | 116.003 | **179.390** |
| Capex | 248.267 | 284.210 | 176.081 | **356.396** |
| Working-capital investment | (14.591) | 39.365 | (23.242) | **48.016** |
| Lease cash adjustment | (19.607) | 18.286 | (15.814) | **14.493** |

The five originally reported TTM filing inputs were correct. The incomplete bridge was:

```text
Previously reported owner cash
= 496.165 + 179.390 − 356.396 − 48.016
= 271.143

TTM lease adjustment
= (146.599 + 121.171 − 107.866)
  + (−166.206 − 102.885 + 123.680)
= 14.493

Corrected owner cash = 271.143 + 14.493 = 285.636
Corrected margin     = 285.636 / 9,108.394 = 3.13596%
```

SBC remains expensed and is not added back.

Shares remain **92.770635m**:

```text
October 26 outstanding shares       92.232635
Q3 incremental diluted equivalents   0.538000
Diluted valuation count             92.770635
```

Corrected known-event excess cash is:

```text
September 27 cash                   228.664
Post-quarter repurchase             (30.000)
Minimum operating cash             (150.000)
Excess cash                           48.664
```

Cash generated or spent from September 28 through October 29, other than the disclosed repurchase, is unavailable. Thus $48.664m is a known-event-adjusted amount, not an exact October 29 bank balance.

The hurdle remains correct: **4.98% Treasury + 4.20% ERP = 9.18%**. Sources: [Treasury’s October 29 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202610&type=daily_treasury_yield_curve) and [Damodaran’s October 1 ERP](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

## Corrected owner-cash schedules

| Outcome | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **O1 owner cash** | 203.87 | 298.41 | 453.66 | 629.68 | 773.99 | 876.75 | 908.15 | 876.96 | 730.88 | 501.49 |
| **O2 owner cash** | 199.26 | 263.87 | 343.78 | 417.50 | 477.42 | 494.10 | 485.57 | 470.85 | 442.16 | 416.86 |
| **O3 owner cash** | 143.36 | 169.27 | 195.54 | 222.39 | 265.69 | 297.30 | 320.51 | 336.54 | 332.77 | 323.08 |
| **O4 owner cash** | 110.95 | 136.76 | 126.26 | 132.38 | 124.61 | 116.60 | 107.21 | 110.53 | 128.21 | 134.52 |

Revenue, EBIT, capex, D&A, tax and partition variables are unchanged. Each corrected operating balance sheet now satisfies:

```text
Assets = common operating capital
       + operating-lease liabilities
       + finance obligations

Δ common operating capital
= capex − D&A + WC investment
  + operating-cash investment
  − lease cash adjustment
```

The maximum reproduced balance error was below $0.0000000000000000000000002m.

## Corrected terminal economics

| ID | P11 owner cash | Reinvestment | Reinvestment/NOPAT | `g / reinvestment rate` | Balance-sheet return | PV explicit | PV terminal | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 508.51 | 150.76 | 22.72% | 8.80% | 8.63% | 3,710.68 | 2,942.66 | **$72.24** |
| O2 | 422.61 | 125.81 | 22.79% | 8.78% | 8.60% | 2,430.87 | 2,445.61 | **$53.09** |
| O3 | 335.93 | 105.75 | 23.77% | 8.42% | 8.25% | 1,552.05 | 1,943.96 | **$38.21** |
| O4 | 135.73 | 22.84 | 14.22% | 7.03% | 6.96% | 782.45 | 689.41 | **$16.39** |
| O5 | Restructuring | N/A | N/A | N/A | N/A | (473.19) through P3 | 0 | **$0.00** |

All terminal returns remain below 9.18%. No structural moat is needed or assumed.

Corrected rate and fade tests:

| ID | 8.18% | 9.18% | 10.18% | P5 ratios held through P10 |
|---|---:|---:|---:|---:|
| O1 | $83.09 | $72.24 | $63.93 | $107.57 |
| O2 | 61.65 | 53.09 | 46.60 | 66.92 |
| O3 | 44.83 | 38.21 | 33.22 | 37.65 |
| O4 | 18.62 | 16.39 | 14.65 | 16.94 |
| O5 | 0.00 | 0.00 | 0.00 | N/A |

## Partition and moat checks

The ordered partition remains mutually exclusive and exhaustive:

- O5 preempts on default or restructuring.
- O1 is tested before O2.
- O2 requires repaired core; O3 requires unrepaired core.
- O4 Solvent Impairment receives every remaining solvent future.

Corrected P6–P10 owner-cash margins are 4.75% for O1, 3.14% for O2, 2.43% for O3 and 1.32% for O4. All representative schedules remain in their assigned outcomes.

No structural moat was established:

- Registered trademarks protect the name but have no evidenced economic premium or captive demand.
- Private-label penetration is a result; exclusive products are product merit without protected inputs or know-how.
- Loyalty and customer data remain contingent because product improvement and switching costs have not been demonstrated.
- Self-distribution, produce relationships and smaller stores are capabilities without exclusive access or an unmatched cost curve.

These reclassifications have **$0.00** valuation effect because the model already faded terminal returns below the hurdle.

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Health Flywheel | $68.93 | **$72.24** |
| O2 Value Repair | 50.21 | **53.09** |
| O3 Expansion Mask | 35.72 | **38.21** |
| O4 Solvent Impairment | 15.13 | **16.39** |
| O5 Capital Failure | 0.00 | **0.00** |
| **Weighted value** | **$42.58** | **$45.12** |

## Sensitivity

The one joint sensitivity applies only unadopted findings: operating cash rises from $150m to $200m, and net interest rises from 0.03% to the latest-quarter 0.06157% of revenue.

| Outcome | Corrected | Joint sensitivity | Effect |
|---|---:|---:|---:|
| O1 | $72.24 | $70.77 | −$1.47 |
| O2 | 53.09 | 51.75 | −1.34 |
| O3 | 38.21 | 37.00 | −1.21 |
| O4 | 16.39 | 15.57 | −0.82 |
| O5 | 0.00 | 0.00 | 0.00 |
| **Weighted** | **$45.12** | **$43.89** | **−$1.23** |

The legs partially overlap because reported net interest includes interest income on cash. This is therefore a conservative joint test, not two independent additive effects.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Health Flywheel | 0.14 | **$72.24** |
| O2 | Value Repair | 0.39 | **$53.09** |
| O3 | Expansion Mask | 0.31 | **$38.21** |
| O4 | Solvent Impairment | 0.15 | **$16.39** |
| O5 | Capital Failure | 0.01 | **$0.00** |
| **Probability-weighted scenario value** |  | **1.00** | **$45.12** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Add operating-lease cash adjustment | O1 / O2 / O3 / O4 / O5 | Unchanged | $68.93→$71.13 / $50.21→$51.98 / $35.72→$37.10 / $15.13→$15.28 / $0→$0 |
| Remove duplicated finance-obligation deduction | O1 / O2 / O3 / O4 / O5 | Unchanged | $71.13→$72.57 / $51.98→$53.41 / $37.10→$38.53 / $15.28→$16.71 / $0→$0 |
| Debit post-quarter repurchase from cash | O1 / O2 / O3 / O4 / O5 | Unchanged | $72.57→$72.24 / $53.41→$53.09 / $38.53→$38.21 / $16.71→$16.39 / $0→$0 |
| Reject trademarks/private label as a present moat | O1 / O2 | 0.14→0.14 / 0.39→0.39 | Unchanged |
| Rename complete solvent residual | O4 | 0.15→0.15 | $16.39→$16.39 |