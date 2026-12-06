# MSCI Inc. — Review stage

The independent rebuild reproduced every corrected outcome exactly. No outcome, probability, schedule, terminal value, or per-share valuation requires correction.

One presentation error was fixed: the prior **$346.50** weighted value used hidden-precision outcomes, while the required final table and JSON contain cent-rounded values. Those displayed values produce:

```text
0.24 × 487.49
+ 0.50 × 358.44
+ 0.20 × 214.73
+ 0.05 × 135.60
+ 0.01 × 55.11
= 346.4947
= $346.49
```

The final reproducible weighted fair value is therefore **$346.49**. The underlying unrounded model result remains $346.497806; no economic assumption changed.

All calculations and JSON validation are reproduced in [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261115T151639Z-c172/workings/06-review-final.ps1).

## Recalculation checks

| Check | Result |
|---|---:|
| Probability sum | 1.000000000 |
| Maximum difference from Refute’s corrected outcome values | 0.000000000000 |
| Maximum segment, owner-cash, capital-roll or balance-sheet identity error | 0.000000000000 |
| Parsed JSON outcomes | 5 |
| JSON probability sum | 1.000000000 |
| JSON fields per outcome | Exactly `name`, `probability`, `fair_value` |

| ID | Refute/Compare value | Independently recomputed | Difference | Final cents |
|---|---:|---:|---:|---:|
| O1 | 487.489624744 | 487.489624744 | 0.000000000000 | 487.49 |
| O2 | 358.444565622 | 358.444565622 | 0.000000000000 | 358.44 |
| O3 | 214.734355100 | 214.734355100 | 0.000000000000 | 214.73 |
| O4 | 135.600515437 | 135.600515437 | 0.000000000000 | 135.60 |
| O5 | 55.111685158 | 55.111685158 | 0.000000000000 | 55.11 |

## Applied-finding verification

### R1 — period-1 capex and D&A timing

The filing continues to support the correction:

- Full-year combined-capex guidance midpoint: $165.0 million
- Nine-month combined capex: $123.9 million
- Q4 residual: $41.1 million
- November 16–December 31 stub: `41.1 × 46 / 92 = $20.550 million`
- Full-year D&A midpoint: $200.0 million
- Nine-month D&A: `130.9 + 18.6 = $149.5 million`
- Q4 residual: $50.5 million
- Stub D&A: `50.5 × 46 / 92 = $25.250 million`

[MSCI Q3 earnings release, Full-Year Guidance and Tables 4 and 12](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm).

The independently reproduced effects are:

| Outcome | Before R1 | After R1 | Effect |
|---|---:|---:|---:|
| O1 | 487.477673759 | 487.489624744 | +0.011950985 |
| O2 | 358.435570752 | 358.444565622 | +0.008994871 |
| O3 | 214.726511362 | 214.734355100 | +0.007843738 |
| O4 | 129.435158781 | 129.442185421 | +0.007026641 |
| O5 | 55.143916742 | 55.111685158 | −0.032231584 |
| **Weighted** | **346.180926457** | **346.189889892** | **+0.008963435** |

### R2 — sustainable O4 terminal disinvestment

The 10-Q reports $899.1 million of net intangible assets and declining scheduled amortization of $165.3 million in 2027, $134.3 million in 2028, $98.8 million in 2029 and $78.8 million in 2030. This supports ending the perpetual over-amortization. [MSCI Q3 10-Q, Note 6, lines 789–812](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm).

The independently reproduced O4 effect is:

```text
Before R2       129.442185421
After R2        135.600515437
Effect           +6.158330016

Weighted effect  +0.307916501
```

### R3 — O4 moat durability

The classification correction remains supported. MSCI identifies self-indexing by asset managers and investment banks as active competition, while the BlackRock agreement runs through March 31, 2035 before three-year auto-renewals. [MSCI 2025 10-K, Competition, lines 363–369](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm); [MSCI January 2026 Form 8-K, Item 1.01, lines 62–68](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm).

R3 remains a classification correction with a $0.00 cash-flow effect.

## Changed schedules

R1 touched period 1 in every outcome; R2 additionally changed O4’s terminal schedule. No other schedule is reprinted.

### Corrected period 1

| ID | End date | Revenue | Operating margin | D&A | Property capex | Software | Net income | Net borrowing | Owner cash |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2027-11-15 | 3,840.602542 | 56.451260% | 218.533397 | 44.427134 | 167.710795 | 1,526.883994 | (11.631887) | 1,521.647576 |
| O2 | 2027-11-15 | 3,737.931737 | 56.546289% | 212.681161 | 43.246420 | 159.802342 | 1,482.678432 | (17.519120) | 1,474.791711 |
| O3 | 2027-11-15 | 3,643.759441 | 55.960980% | 210.507434 | 40.566392 | 152.464668 | 1,422.083637 | (31.785509) | 1,407.774503 |
| O4 | 2027-11-15 | 3,629.206049 | 54.919538% | 209.663337 | 38.816534 | 142.300251 | 1,384.757138 | (51.919617) | 1,361.384074 |
| O5 | 2027-11-15 | 3,737.931737 | 56.546289% | 212.681161 | 43.246420 | 159.802342 | 1,482.678432 | (17.519120) | 1,474.791711 |

### Corrected O4 terminal schedule

| Line | Amount |
|---|---:|
| Revenue | 3,513.611873 |
| Adjusted EBITDA | 1,320.692319 |
| D&A | 139.158926 |
| EBIT | 1,181.533393 |
| Interest | 303.914627 |
| Tax | 179.911847 |
| Net income | 697.706919 |
| Property capex | (24.595283) |
| Capitalized software | (84.326685) |
| Net investment | (30.236957) |
| Net borrowing | (54.994075) |
| **Owner cash** | **672.949802** |
| Terminal value | 6,402.947683 |
| Present value of terminal | 2,569.565647 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | Weighted | — | $346.50 → $346.49 |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 24% | $487.49 |
| O2 | Index Compounding | 50% | $358.44 |
| O3 | Workflow Squeeze | 20% | $214.73 |
| O4 | Benchmark Break | 5% | $135.60 |
| O5 | Capital Distress | 1% | $55.11 |

**Weighted fair value: $346.49 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | Compare reported $346.50 using hidden-precision outcome values. The final table and required JSON contain cent-rounded values whose weighted sum is `346.4947`, or $346.49 to the cent. Correct the final reported weighted value; the underlying schedules and outcome values remain unchanged. | Confirmed | Yes | O1–O5 $0.00; weighted **−$0.01**, exact presentation effect |

```json
[
  {"name": "Integrated Platform", "probability": 0.24, "fair_value": 487.49},
  {"name": "Index Compounding", "probability": 0.50, "fair_value": 358.44},
  {"name": "Workflow Squeeze", "probability": 0.20, "fair_value": 214.73},
  {"name": "Benchmark Break", "probability": 0.05, "fair_value": 135.60},
  {"name": "Capital Distress", "probability": 0.01, "fair_value": 55.11}
]
```