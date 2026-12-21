# Aurora Innovation refutation — December 16, 2026

## Findings and corrections

| ID | Type | Finding | Disposition | Effect, USD per share |
|---|---|---|---|---:|
| F1 | Calculation error | The working-capital transition released $4m of restricted current cash, Aurora September 2026 10-Q Note 4(a) and 2025 10-K Note 2. | Confirmed, applied | -0.00118457 |
| F2 | Assumption | The validated-route lead is evidenced, but a protected commercial premium today is unproven, Kodiak/IKEA and Volvo/Waabi commercial announcements. | Partly confirmed, qualification applied | +0.00000000 |
| F3 | Assumption | A separate retail-captive or strategic-sale case lacks an Aurora-specific transaction or contracted revenue stream, PepsiCo/Gatik, PlusAI/T2 and Amazon/Zoox. | Rejected | — |
| F4 | Outside discrepancy | Stock Analysis, S&P data aggregator, shows $80m debt and 2.02bn shares, which reconcile to operating lease liabilities and basic economic shares. | Rejected as change | — |
| F5 | Outside discrepancy | ARYK, independent research, uses a 2027 forward date, 2.4bn shares, 14% discount, 4% growth and a common ramp mechanism. | Rejected as change | — |
| F6 | Outside discrepancy | Bleecker Street, short seller, identifies OEM and terminal dependencies, but the primary records support partner-specific constraints and a conditional site-to-site transition. | Rejected as change | — |
| F7 | Outside discrepancy | MarketScreener, data aggregator, has higher anniversary revenue and larger net losses than B in P1 and P2, with primary evidence insufficient to replace the conditional fleet and expense paths. | Rejected as change | — |
| F8 | Outside discrepancy | Public Goldman and Morgan Stanley sector research challenges carrier economics, and their dated equity targets as relayed by Stock Analysis lack common DCF inputs. | Rejected as change | — |

| ID | Before independent rebuild | Independent original | Independent corrected |
|---|---:|---:|---:|
| A | 7.64419617 | 7.64419617 | 7.64280255 |
| B | 1.06127420 | 1.06127420 | 1.05988059 |
| C | 0.52167597 | 0.52167597 | 0.52028236 |
| D | 0.00 | 0.00 | 0.00 |

## Outcomes and sensitivities

| ID | Name | Probability | Value per share | r minus 100bp | r plus 100bp | No new borrowing | P10 ratios held |
|---|---|---:|---:|---:|---:|---:|---:|
| A | Differentiated Driver | 0.30 | 7.64 | 9.58 | 6.16 | 7.64 | 8.05 |
| B | Competitive Drivers | 0.35 | 1.06 | 1.46 | 0.76 | 1.06 | 0.87 |
| C | Regional Corridors | 0.20 | 0.52 | 0.72 | 0.37 | 0.52 | 0.38 |
| D | Capital Exhaustion | 0.15 | 0.00 | — | — | — | — |

From printed values 2.7670, rounded 2.77. From unrounded values 2.767855444274477770, rounded 2.77. Probability total 1.00.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.30 → 0.30 | 7.64 → 7.64 |
| F1 | B | 0.35 → 0.35 | 1.06 → 1.06 |
| F1 | C | 0.20 → 0.20 | 0.52 → 0.52 |

The change in each unrounded per-share value is -0.0013936124.

## Consensus diagnostic (USD millions, except EPS)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | MarketScreener, rebased | 135.09 | -1025.54 | -0.4648 |
| 1 | Path B | 80.58 | -810.20 | -0.3672 |
| 1 | Weighted A+B+C contribution | 72.45 | -730.76 | -0.3312 |
| 1 | All-outcomes weighted total | Not computable | Not computable | Not computable |
| 2 | MarketScreener, rebased | 736.23 | -799.17 | -0.3622 |
| 2 | Path B | 231.76 | -577.00 | -0.2615 |
| 2 | Weighted A+B+C contribution | 224.13 | -584.72 | -0.2650 |
| 2 | All-outcomes weighted total | Not computable | Not computable | Not computable |

| Period | Net income gap, consensus minus B | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | -215.347 | 5.554 | -548.076 | 327.175 |
| 2 | -222.175 | 9.663 | -1255.916 | 1024.078 |

Source series, Q4 stubs, share normalization, and precise calculations are in `03-refute-consensus.ps1`. Explicit revised schedules are in `03-refute-corrected-A.csv`, `03-refute-corrected-B.csv`, and `03-refute-corrected-C.csv`. The December 14 state authorization report corroborated 91 Aurora vehicles and is more recent than the November 16 report in the original challenge. Texas counts describe authorizations, without actual service activity.
