# FISV — Review

The corrected model stands: all five outcome values independently reproduce within half a cent, probabilities sum to exactly 1, and the weighted fair value is **$80.91 per share**.

Two small disclosure errors were fixed. They affected Refute’s stated incremental effects, not its endpoint valuations or the final outcome table.

Full workings: [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FISV-20261029T235003Z-4ff9/review.md), [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FISV-20261029T235003Z-4ff9/review_calc.ps1), and [review_calc_output.txt](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FISV-20261029T235003Z-4ff9/review_calc_output.txt).

## Starting checks

All amounts are USD millions except per-share figures.

```text
Known calculation test: 2 + 3 = 5

TTM revenue       = 21,193 + 10,319 - 10,646 = 20,866
TTM common NI     =  3,480 +  1,198 -  1,877 =  2,801
TTM D&A           =  3,207 +  1,701 -  1,592 =  3,316
TTM cash capex    =  1,763 +    956 -    814 =  1,905
TTM WC investment =      9 +    685 -  1,245 =   (551)
Other investment  =    636 -    300 -    539 =   (203)

TTM owner cash = 2,801 + 3,316 - 1,905 - (-551) - (-203)
               = 4,966

Normalized interest = 1,514 - 22 = 1,492
r                   = 0.0505 + 0.0420 = 0.0925
Diluted shares      = 531.766721 + 1.100000 = 532.866721
Probability total   = 0.14 + 0.40 + 0.28 + 0.15 + 0.03
                    = 1.0000000000
```

These checks use the previously recorded [Fiserv 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/798354/000079835426000031/fisv-20260630.htm), [Treasury yield table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&field_tdr_date_value_month=202610&type=daily_treasury_yield_curve), and [Damodaran ERP dataset](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). No new evidence was introduced in Review.

## Independent replay

The fresh calculation reconstructs segment revenue, income, owner cash, repeated discount factors and terminal cash directly from the driver arrays.

| ID | Original Model | F1: interest | F2: P11 components | F3: moat scope | Final 9.25% | Compare | Unrounded difference from published value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 149.20 | 149.62 | 149.92 | 145.01 | **143.76** | 143.76 | −0.0040 |
| O2 | 99.27 | 99.68 | 99.95 | 99.95 | **99.04** | 99.04 | +0.0028 |
| O3 | 64.65 | 65.04 | 65.23 | 65.23 | **64.74** | 64.74 | −0.0005 |
| O4 | 19.95 | 20.31 | 20.31 | 20.31 | **20.25** | 20.25 | +0.0001 |
| O5 | 0.00 | 0.00 | 0.00 | 0.00 | **0.00** | 0.00 | 0.0000 |

```text
Weighted original Model       81.6917
After F1                      82.0755   change +0.3838
After F2                      82.2807   change +0.2052
After F3                      81.5928   change -0.6879
After corrected hurdle        80.9075   change -0.6853
```

The applied changes remain supported:

- The filing identifies the $22 million extinguishment-related treasury-lock loss removed from normalized interest.
- P11 properly grows revenue-linked components while leaving fixed interest and other expense fixed.
- Research found a structural moat only in mission-critical bank/issuer processing, not across all O1 platform reinvestment; the terminal RONIC cap therefore remains supported.
- The 9.25% hurdle is the mandated 5.05% Treasury yield plus the 4.20% ERP.

## Changed schedules

Only discounting and O1’s mechanically capped terminal growth changed in Compare. Revenue, income and owner-cash schedules were unchanged. Each outcome cell is `owner cash → present value`.

| P | End | Discount factor | O1 | O2 | O3 | O4 | O5 |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 1.0925 | 3,544.56 → 3,244.45 | 3,368.71 → 3,083.49 | 3,363.55 → 3,078.77 | 2,748.98 → 2,516.23 | 2,005.33 → 1,835.54 |
| 2 | 2028-10-29 | 1.1936 | 4,205.71 → 3,523.68 | 3,772.19 → 3,160.46 | 3,414.93 → 2,861.14 | 2,233.64 → 1,871.42 | 359.91 → 301.54 |
| 3 | 2029-10-29 | 1.3040 | 5,086.39 → 3,900.72 | 4,232.25 → 3,245.69 | 3,486.54 → 2,673.81 | 1,853.07 → 1,421.11 | (2,235.63) → (1,714.49) |
| 4 | 2030-10-29 | 1.4246 | 5,868.65 → 4,119.57 | 4,635.13 → 3,253.69 | 3,575.63 → 2,509.96 | 1,626.17 → 1,141.51 | (5,083.90) → (3,568.71) |
| 5 | 2031-10-29 | 1.5563 | 6,579.52 → 4,227.53 | 4,934.48 → 3,170.54 | 3,666.01 → 2,355.52 | 1,471.95 → 945.77 | — |
| 6 | 2032-10-29 | 1.7003 | 7,171.69 → 4,217.87 | 5,145.36 → 3,026.13 | 3,678.26 → 2,163.28 | 1,327.07 → 780.49 | — |
| 7 | 2033-10-29 | 1.8576 | 7,768.59 → 4,182.08 | 5,315.84 → 2,861.68 | 3,685.59 → 1,984.07 | 1,105.57 → 595.16 | — |
| 8 | 2034-10-29 | 2.0294 | 8,535.50 → 4,205.88 | 5,891.64 → 2,903.12 | 3,531.36 → 1,740.09 | 930.64 → 458.58 | — |
| 9 | 2035-10-29 | 2.2171 | 8,875.15 → 4,002.97 | 5,865.81 → 2,645.67 | 3,300.72 → 1,488.73 | 663.66 → 299.33 | — |
| 10 | 2036-10-29 | 2.4222 | 6,767.47 → 2,793.91 | 4,064.15 → 1,677.86 | 2,326.93 → 960.66 | 156.07 → 64.43 | — |

Terminal cash is rebuilt component by component. Excess assets remain $0, and 532.866721 million shares are used once.

| ID | PV explicit cash | Terminal g | P11 owner cash | Terminal value | PV terminal | Unfloored/share | Reported/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 38,418.67 | 1.778846% | 6,910.11 | 92,490.58 | 38,184.14 | 143.76 | **143.76** |
| O2 | 29,028.33 | 2.000000% | 4,170.46 | 57,523.63 | 23,748.26 | 99.04 | **99.04** |
| O3 | 21,816.02 | 1.500000% | 2,380.60 | 30,717.48 | 12,681.51 | 64.74 | **64.74** |
| O4 | 10,094.02 | 0.000000% | 156.07 | 1,687.28 | 696.58 | 20.25 | **20.25** |
| O5 | (3,146.11) through P4 | — | — | — | — | (5.90) | **0.00** |

## Partition check

The ordered rule remains:

1. Assign O5 if qualifying distress occurs; O5 is absorbing.
2. Otherwise assign O1 if platform adoption is established, at least two P8–P10 growth rates are at least 6%, and aggregate owner-cash margin is at least 22%.
3. Otherwise assign O4 if displacement is established and P6–P10 growth is non-positive or aggregate owner-cash margin is below 15%.
4. Otherwise assign O2 if repair is established, at least two P8–P10 growth rates exceed 2%, and aggregate owner-cash margin is at least 18%.
5. Assign every residual future to O3.

The schedules reproduce:

| Outcome | End-state check |
|---|---|
| O1 | P8–P10 owner-cash margin 22.09%; two periods with growth ≥6% |
| O2 | P8–P10 owner-cash margin 18.32%; three periods with growth >2% |
| O3 | 13.55% residual cash-harvest path |
| O4 | 3.44% margin and erosion conditions |
| O5 | Distress event in P4 |

Ordered assignment keeps all ten outcome pairs exclusive, and O3 makes the set exhaustive. No valuation correction altered an operating or partition variable.

## Verified change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Remove nonrecurring $22m treasury-lock loss | O1 | 0.14 → 0.14 | 149.20 → 149.62 |
| Same | O2 | 0.40 → 0.40 | 99.27 → 99.68 |
| Same | O3 | 0.28 → 0.28 | 64.65 → 65.04 |
| Same | O4 | 0.15 → 0.15 | 19.95 → 20.31 |
| Same; equity floor remains binding | O5 | 0.03 → 0.03 | 0.00 → 0.00 |
| Build P11 owner cash from components | O1 | 0.14 → 0.14 | 149.62 → 149.92 |
| Same | O2 | 0.40 → 0.40 | 99.68 → 99.95 |
| Same | O3 | 0.28 → 0.28 | 65.04 → 65.23 |
| Scope structural moat to processing and cap terminal RONIC | O1 | 0.14 → 0.14 | 149.92 → 145.01 |
| Correct hurdle to 9.25%; reset RONIC cap | O1 | 0.14 → 0.14 | 145.01 → **143.76** |
| Correct hurdle to 9.25% | O2 | 0.40 → 0.40 | 99.95 → **99.04** |
| Same | O3 | 0.28 → 0.28 | 65.23 → **64.74** |
| Same | O4 | 0.15 → 0.15 | 20.31 → **20.25** |
| Same; equity floor remains binding | O5 | 0.03 → 0.03 | 0.00 → **0.00** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 0.14 | **$143.76** |
| O2 | Operational repair | 0.40 | **$99.04** |
| O3 | Cash harvest | 0.28 | **$64.74** |
| O4 | Franchise erosion | 0.15 | **$20.25** |
| O5 | Capital distress | 0.03 | **$0.00** |

**Weighted fair value: $80.91.**

Derived from unrounded values:

```text
0.14(143.7560) + 0.40(99.0428) + 0.28(64.7395)
+ 0.15(20.2501) + 0.03(0)
= 80.907535
= $80.91 per share
```

### Fixed

| Where | Error | Before → after |
|---|---|---|
| Refute F1 effect disclosure | “Exact” effects were inferred from rounded endpoints | O1 +$0.42 → **+$0.41**; weighted +$0.39 → **+$0.38** |
| Refute F2 effect disclosure | “Exact” effects were inferred from rounded endpoints | O1 +$0.30 → **+$0.31**; weighted +$0.20 → **+$0.21** |

### Left as is

| Problem | Signed per-share effect |
|---|---|
| Repeat financed additions at 0.853% of revenue | **Estimate:** O1 −$3.21; O2 −$5.30; O3 −$4.17; O4 −$3.07; O5 $0; weighted **−$4.20** |
| Use 21.5% tax from P3 | **Estimate:** O1 −$2.55; O2 −$1.99; O3 −$1.07; O4 −$0.14; O5 $0; weighted **−$1.47** |
| Joint financed additions and tax; overlaps the prior two rows | **Estimate:** O1 −$5.77; O2 −$7.28; O3 −$5.24; O4 −$3.21; O5 $0; weighted **−$5.67** |
| Hold P9 ratios in the terminal instead of the selected P10 fade | **Estimate:** O1 +$26.60; O2 +$21.57; O3 +$10.11; O4 +$4.07; O5 $0; weighted **+$15.79** |
| O4 refinancing and covenant uncertainty | **Bound:** O4 −$20.25 if reassigned to O5, to +$43.81 under the 3.70× proxy floor; weighted **−$3.04 to +$6.57** |

```json
[
  {
    "id": "O1",
    "name": "Platform flywheel",
    "description": "Execution repair succeeds and at least two of Clover, Commerce Hub, and new Financial platforms achieve scaled adoption while owner-cash margins clear the platform test.",
    "probability": 0.14,
    "fair_value": 143.76
  },
  {
    "id": "O2",
    "name": "Operational repair",
    "description": "Service, delivery, and stability improve enough for delayed wins and recurring processing to support moderate growth and restored owner-cash margins without a broad platform flywheel.",
    "probability": 0.40,
    "fair_value": 99.04
  },
  {
    "id": "O3",
    "name": "Cash harvest",
    "description": "The installed base persists without broad growth as Fiserv selectively exits products and harvests durable but low-growth processing cash flows.",
    "probability": 0.28,
    "fair_value": 64.74
  },
  {
    "id": "O4",
    "name": "Franchise erosion",
    "description": "Persistent service and legacy-technology gaps enable competitor displacement, producing revenue contraction and sustained owner-cash margin erosion without a qualifying restructuring.",
    "probability": 0.15,
    "fair_value": 20.25
  },
  {
    "id": "O5",
    "name": "Capital distress",
    "description": "Operating impairment plus a financing or legal shock causes covenant or refinancing failure and restructuring, leaving common equity with no recovery.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```