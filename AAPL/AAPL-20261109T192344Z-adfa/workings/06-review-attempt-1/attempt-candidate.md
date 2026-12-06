# AAPL final review — November 9, 2026

The corrected DCFs reproduce. One small presentation error required correction: weighting the cent-rounded outcome values used in the final table and JSON gives **$124.56**, not $124.55. No outcome value, probability, operating path, or partition condition changed.

`S` denotes a sourced fact, `D` a derived calculation, and `J` a judgment. Schedule amounts are USD billions unless marked per share. The independent calculations are reproducible in [06-review-aapl-final-check.ps1](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261109T192344Z-adfa/workings/06-review-aapl-final-check.ps1).

## Scope and constants

Compare adopted no discrepancies. Therefore, the only changed schedules requiring recomputation were O1–O5 after Refute finding R1 changed period-one operating expense.

| Constant | Final value | Status |
|---|---:|---|
| Valuation date | November 9, 2026 | S, retained from Research |
| Equity hurdle `r` | 9.2700% | D; unchanged |
| Diluted shares | 14,590.553 million | D; unchanged |
| Net excess assets | $26.824 billion | D; unchanged |
| Debt share `L` | 93.9509083020% | D; `$80.111b / $85.269b` |
| Period-one discount factor | 1.092700000000 | D |
| Period-ten discount factor | 2.426662789840 | D |

The decimal arithmetic smoke test, `0.1 + 0.2 = 0.3`, passed.

## Applied-finding source check

Apple reported or permitted derivation of the following FY2026 R&D-plus-SG&A amounts:

| Input | Amount | Classification |
|---|---:|---|
| FY2026 Q1 operating expense | $18.379b | S |
| FY2026 Q2 operating expense | $18.896b | D from nine-month statements less Q1 and Q3 |
| FY2026 Q3 operating expense | $19.075b | S |
| FY2026 Q4 operating expense | $19.189b | D from full-year less nine-month statements |
| FY2027 Q1 management guide | $20.4b–$20.8b | S |
| Guide midpoint | $20.600b | D |
| Midpoint year-over-year factor | 1.12084444 | D |
| Corrected period-one expense | $85.816420b | D/J |

The applied estimate reproduces as:

\[
(7/13)(20.600)+1.12084444(18.896+19.075+19.189)
 +(6/13)(20.600)(1.12084444)=85.816420.
\]

The evidence supports R1’s finding that the original $91.207b–$103.198b period-one expense assumptions were insufficiently reconciled to current guidance. The exact $85.816b replacement remains, as Refute disclosed, a central modeling judgment that extends the guided growth rate over quarters for which Apple gave no full-year expense guidance. That limitation does not invalidate the sourced finding or require reversal.

Sources, all retrieved in the prior record on November 9, 2026 at 14:35 CST:

- SEC/Apple, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), operating expenses pp. 25–26 and financial statements pp. 32–36.
- SEC/Apple, [FY2026 Q1 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000006/aapl-20251227.htm), statements of operations.
- SEC/Apple, [FY2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm), statements and nine-month operating expenses.
- Apple management, [FY2026 Q4 call transcript](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/), outlook around lines 174–177. This is a company-participant statement reproduced by StockAnalysis/Quartr, not an Apple-hosted transcript.

## Changed schedules

Only period one changed; periods 2–10 and their drivers are not reprinted.

### Period-one income schedule

| ID | End date | Revenue | Gross profit | Operating expense | Operating income | Interest | Pretax income | Tax | Net income |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2027-11-09 | 520.196 | 240.733 | 85.816 | 154.917 | 2.564 | 152.353 | 25.900 | 126.453 |
| O2 | 2027-11-09 | 510.880 | 234.085 | 85.816 | 148.268 | 2.564 | 145.705 | 24.770 | 120.935 |
| O3 | 2027-11-09 | 506.708 | 235.421 | 85.816 | 149.605 | 2.564 | 147.041 | 24.997 | 122.044 |
| O4 | 2027-11-09 | 509.756 | 229.569 | 85.816 | 143.752 | 2.564 | 141.189 | 24.002 | 117.187 |
| O5 | 2027-11-09 | 506.708 | 226.619 | 85.816 | 140.802 | 2.564 | 138.239 | 23.501 | 114.738 |

### Period-one owner-cash bridge

Signed working-capital investment is shown as modeled; a negative amount is a release.

| ID | Net income | + D&A | − Capex | − ΔWC | − Other reinvestment | + Net borrowing | Owner cash | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 126.453 | 15.086 | 17.687 | −3.340 | 3.121 | 2.238 | 126.309 | 1.0927 | 115.593 |
| O2 | 120.935 | 14.305 | 14.305 | −2.548 | 1.533 | −0.954 | 120.996 | 1.0927 | 110.732 |
| O3 | 122.044 | 14.188 | 14.188 | −0.673 | 2.534 | 1.748 | 121.932 | 1.0927 | 111.588 |
| O4 | 117.187 | 14.783 | 20.390 | −1.433 | 5.098 | 8.711 | 116.626 | 1.0927 | 106.732 |
| O5 | 114.738 | 14.188 | 12.668 | 0.340 | 2.027 | 0.796 | 114.687 | 1.0927 | 104.957 |

SBC remains expensed in net income and is not added back.

## Independent valuation recomputation

The ten periods, operating balance sheets, discounting, and terminal calculations were rebuilt from the recorded segment and reinvestment drivers. Every operating balance sheet closed with a zero difference at the script’s displayed precision.

| ID | PV periods 1–10 | Terminal owner cash | Terminal value | PV terminal | Excess assets | Equity value | Recomputed per share | Refute value | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,046.499 | 228.987 | 3,968.574 | 1,635.404 | 26.824 | 2,708.726 | 185.6493344973 | 185.6493345000 | −0.0000000027 |
| O2 | 843.396 | 157.364 | 2,509.787 | 1,034.254 | 26.824 | 1,904.474 | 130.5279011674 | 130.5279011700 | −0.0000000026 |
| O3 | 658.878 | 92.737 | 1,369.830 | 564.491 | 26.824 | 1,250.194 | 85.6851393115 | 85.6851393100 | +0.0000000015 |
| O4 | 634.868 | 91.202 | 1,254.501 | 516.965 | 26.824 | 1,178.658 | 80.7822550394 | 80.7822550400 | −0.0000000006 |
| O5 | 371.848 | 17.262 | 196.833 | 81.112 | 26.824 | 479.784 | 32.8832148469 | 32.8832148500 | −0.0000000031 |
| O6 | — | — | — | — | — | 0.000 | 0.0000000000 | 0.0000000000 | 0.0000000000 |

The differences are only from Refute’s displayed decimal truncation.

## R1 effect and change-log audit

| Finding | ID | Probability before → after | Value before → after | Exact reproduced effect |
|---|---|---:|---:|---:|
| R1 | O1 | 23.0% → 23.0% | $185.24 → $185.65 | +$0.4070463178 |
| R1 | O2 | 45.0% → 45.0% | $129.62 → $130.53 | +$0.9048704457 |
| R1 | O3 | 16.0% → 16.0% | $85.06 → $85.69 | +$0.6235852945 |
| R1 | O4 | 9.0% → 9.0% | $80.21 → $80.78 | +$0.5745980641 |
| R1 | O5 | 6.5% → 6.5% | $32.60 → $32.88 | +$0.2806546701 |

The exact probability-weighted value before R1 was $123.8837942880. R1 added $0.6705423801, producing the unrounded internal value of $124.5543366681.

All five changed outcomes appear in the Refute change log. Compare adopted no further change.

## Partition and probability checks

The ordered rule remains O6, O5, O3, O4, O1, then residual O2. Testing conditions in that order makes all 15 outcome pairs exclusive; O2 assigns every residual future, making the set exhaustive. Cross-cutting shocks continue to be classified by their lasting business mechanism.

| Forecast path | O5 test | O3 test | O4 test | O1 test | Assigned |
|---|---:|---:|---:|---:|---|
| O1 | 0 | 0 | 0 | 1 | O1 |
| O2 | 0 | 0 | 0 | 0 | O2 |
| O3 | 0 | 1 | 0 | 0 | O3 |
| O4 | 0 | 0 | 1 | 0 | O4 |
| O5 | 1 | 0 | 0 | 0 | O5 |
| O6 | — | — | — | — | O6 absorbing event |

R1 changes only period one, while the operating partition tests use consecutive observations in periods 8–10 or 9–10. The representative-path assignments therefore remain unchanged.

The probability sum reproduces exactly:

\[
0.23+0.45+0.16+0.09+0.065+0.005=1.000000000000.
\]

## JSON and weighted-value check

The final JSON:

- Parses successfully.
- Contains six unique IDs.
- Uses numeric probabilities and fair values.
- Matches the cent-rounded outcome table exactly.
- Sums to probability 1.000000000000.

Weighting those cent-rounded values gives:

\[
0.23(185.65)+0.45(130.53)+0.16(85.69)+0.09(80.78)
+0.065(32.88)+0.005(0)=124.5558.
\]

Therefore the table-and-JSON-consistent weighted value is **$124.56**. The previously reported $124.55 was the rounded result of weighting the unrounded internal valuations. The economic schedules are unchanged; this is a one-cent reporting-consistency correction.

## Review change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | Weighted | 100.0% → 100.0% | $124.55 → **$124.56** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem renewal | 23.0% | **$185.65** |
| O2 | Durable incumbency | 45.0% | **$130.53** |
| O3 | Regulated platform | 16.0% | **$85.69** |
| O4 | Compute squeeze | 9.0% | **$80.78** |
| O5 | Interface loss | 6.5% | **$32.88** |
| O6 | Solvency failure | 0.5% | **$0.00** |

**Weighted fair value: $124.56 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The final cent-rounded outcome table and matching JSON weight to `$124.5558`, or `$124.56`. Compare printed `$124.55` from unrounded internal values, so its displayed aggregate did not recompute from the displayed outcome inputs. Corrected only the final weighted presentation. | Confirmed | Yes | Exact displayed effect: O1–O6 `$0.00`; weighted `+$0.01` |

```json
[
  {
    "id": "O1",
    "name": "Ecosystem renewal",
    "description": "AI, paid server capacity, new device forms, and complements materially renew the ecosystem while installed devices, paid accounts, and owner-cash margins grow.",
    "probability": 0.23,
    "fair_value": 185.65
  },
  {
    "id": "O2",
    "name": "Durable incumbency",
    "description": "Existing device, brand, switching, and developer advantages persist without transformative renewal, with ordinary replacement and moderate Services growth.",
    "probability": 0.45,
    "fair_value": 130.53
  },
  {
    "id": "O3",
    "name": "Regulated platform",
    "description": "Binding search, payment, distribution, and interoperability changes reduce Apple platform control and Services economics while hardware remains premium.",
    "probability": 0.16,
    "fair_value": 85.69
  },
  {
    "id": "O4",
    "name": "Compute squeeze",
    "description": "The installed base remains intact, but persistent memory, inference, R&D, data-center, and infrastructure costs compress margins and owner cash.",
    "probability": 0.09,
    "fair_value": 80.78
  },
  {
    "id": "O5",
    "name": "Interface loss",
    "description": "Rival agents, platforms, local exclusion, or sustained product failure capture the user and developer interface and drive lasting contraction.",
    "probability": 0.065,
    "fair_value": 32.88
  },
  {
    "id": "O6",
    "name": "Solvency failure",
    "description": "Default, court-supervised restructuring, liquidation, or effective equity extinguishment produces no common recovery.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
```