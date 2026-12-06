# NVDA review stage

The final model passes the arithmetic, timing, change-rule and partition checks. No additional correction is required. The exact probability-weighted value is **$158.2780688803**, or **$158.28 per share**.

The complete audit is saved in [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NVDA-20261029T231355Z-f849/review.md), with reproducible decimal calculations in [review-calcs.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NVDA-20261029T231355Z-f849/review-calcs.ps1).

All dollar figures below are USD millions except per-share values. Valuation date is October 29, 2026.

## Baseline and change audit

The unchanged TTM baseline independently reproduces:

| Line | FY2026 | H1 FY2027 | H1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 215,938 | 177,837 | 90,805 | **302,970** |
| Net income attributable to common | 120,067 | 118,010 | 45,197 | **192,880** |
| D&A | 2,843 | 2,124 | 1,280 | **3,687** |
| Capex | 6,042 | 4,434 | 3,122 | **7,354** |
| Working-capital investment | 15,949 | 27,164 | 2,368 | **40,745** |
| SBC, already expensed | 6,386 | 3,954 | 3,099 | **7,241** |

Sources: NVIDIA FY2026 Form 10-K, statements pp. 51 and 55, and Q2 FY2027 Form 10-Q, statements pp. 3 and 8, retrieved October 29, 2026 at 18:19:53 CDT. [10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), [10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

Refute’s only cash-flow change also reproduces. The filed debt principals and effective rates total $33,500 and imply:

```text
Annual effective interest = $1,477.425
Weighted effective rate   = 4.4102238806%
Former modeled interest   = $1,170.000
Annual understatement     = $307.425 before tax
```

These are derived from NVIDIA Q2 FY2027 Form 10-Q, Note 9, pp. 16–17.

| ID | Value before F1 | Recomputed after F1 | Exact effect |
|---|---:|---:|---:|
| O1 | $278.5725770295 | $278.4361363348 | **-$0.1364406947** |
| O2 | $150.1834506536 | $150.0534982989 | **-$0.1299523546** |
| O3 | $49.3277439842 | $49.1978290649 | **-$0.1299149193** |
| O4 | $23.0376467237 | $22.9074271606 | **-$0.1302195631** |
| O5 | $0.0000000000 | $0.0000000000 | **$0.0000000000** |

The pre-Compare weighted value changes from $160.9768092495 to $160.8457216410, reproducing the reported **-$0.1310876085** effect.

Refute F2 changes only the terminal-return disclosure from NI to NOPAT. F3 reclassifies patents as time-boxed. Neither changes cash flow or value.

Compare’s two-point transfer from O1 to O2 also reproduces:

```text
0.02 × ($150.0534982989 - $278.4361363348)
= -$2.5676527607 per share
```

The recorded Meta, AMD, NVIDIA, Oracle and Google announcements support simultaneous NVIDIA and competing-system deployments—O2’s coexistence mechanism—without meeting O3’s broad portability and pricing-loss test. Compare did not preserve an exact retrieval time for those announcements, a source-register limitation.

## Recomputed changed schedules

P1 covers October 30, 2026 through October 29, 2027. P10 ends October 29, 2036. Cash is received at each period end. The discount factors use repeated multiplication at `r = 9.18%`.

Owner cash is:

```text
NI + D&A - capex - working-capital investment - other reinvestment
```

Only O1–O4 changed because F1 affected their P1–P11 interest. Amounts shown are rounded to one decimal; valuation used full precision.

### O1 — Platform Compounding

| P/end | Revenue | NI | D&A | Capex | ΔWC | Other | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 610,000.0 | 317,742.7 | 7,320.0 | 21,350.0 | 53,776.0 | 24,400.0 | **225,536.7** | 1.091800 | 206,573.3 |
| P2 / 2028-10-29 | 820,000.0 | 424,148.7 | 11,480.0 | 32,800.0 | 29,600.0 | 32,800.0 | **340,428.7** | 1.192027 | 285,588.1 |
| P3 / 2029-10-29 | 990,000.0 | 496,998.6 | 16,830.0 | 39,600.0 | 19,000.0 | 39,600.0 | **415,628.6** | 1.301455 | 319,356.8 |
| P4 / 2030-10-29 | 1,120,000.0 | 543,941.1 | 22,400.0 | 42,560.0 | 9,600.0 | 44,800.0 | **469,381.1** | 1.420929 | 330,334.0 |
| P5 / 2031-10-29 | 1,240,000.0 | 578,364.5 | 27,280.0 | 44,640.0 | 11,800.0 | 49,600.0 | **499,604.5** | 1.551370 | 322,040.8 |
| P6 / 2032-10-29 | 1,330,000.0 | 598,618.5 | 30,590.0 | 45,220.0 | 6,400.0 | 50,540.0 | **527,048.5** | 1.693786 | 311,165.9 |
| P7 / 2033-10-29 | 1,410,000.0 | 611,574.5 | 33,840.0 | 45,120.0 | 4,150.0 | 52,170.0 | **543,974.5** | 1.849276 | 294,155.5 |
| P8 / 2034-10-29 | 1,470,000.0 | 613,542.5 | 35,280.0 | 44,100.0 | 750.0 | 52,920.0 | **551,052.5** | 2.019039 | 272,928.1 |
| P9 / 2035-10-29 | 1,525,000.0 | 617,786.0 | 36,600.0 | 44,225.0 | -475.0 | 53,375.0 | **557,261.0** | 2.204387 | 252,796.4 |
| P10 / 2036-10-29 | 1,600,000.0 | 628,548.5 | 38,400.0 | 48,000.0 | 1,375.0 | 60,800.0 | **556,773.5** | 2.406750 | 231,338.4 |

### O2 — Workload Bifurcation

| P/end | Revenue | NI | D&A | Capex | ΔWC | Other | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 570,000.0 | 287,364.7 | 6,840.0 | 19,950.0 | 46,576.0 | 22,800.0 | **204,878.7** | 1.091800 | 187,652.3 |
| P2 / 2028-10-29 | 680,000.0 | 318,551.1 | 10,200.0 | 27,200.0 | 13,000.0 | 27,200.0 | **261,351.1** | 1.192027 | 219,249.3 |
| P3 / 2029-10-29 | 760,000.0 | 329,084.5 | 13,680.0 | 30,400.0 | 6,000.0 | 28,880.0 | **277,484.5** | 1.301455 | 213,210.9 |
| P4 / 2030-10-29 | 840,000.0 | 336,300.5 | 17,640.0 | 31,920.0 | 4,400.0 | 30,240.0 | **287,380.5** | 1.420929 | 202,248.3 |
| P5 / 2031-10-29 | 925,000.0 | 338,039.6 | 20,350.0 | 32,375.0 | 3,500.0 | 31,450.0 | **291,064.6** | 1.551370 | 187,617.8 |
| P6 / 2032-10-29 | 985,000.0 | 343,989.1 | 22,655.0 | 31,520.0 | -1,450.0 | 32,505.0 | **304,069.1** | 1.693786 | 179,520.4 |
| P7 / 2033-10-29 | 1,035,000.0 | 342,526.8 | 23,805.0 | 31,050.0 | 1,325.0 | 33,120.0 | **300,836.8** | 1.849276 | 162,678.2 |
| P8 / 2034-10-29 | 1,080,000.0 | 335,601.3 | 24,840.0 | 30,240.0 | 225.0 | 33,480.0 | **296,496.3** | 2.019039 | 146,850.2 |
| P9 / 2035-10-29 | 1,125,000.0 | 326,853.3 | 25,875.0 | 30,375.0 | 3,150.0 | 33,750.0 | **285,453.3** | 2.204387 | 129,493.3 |
| P10 / 2036-10-29 | 1,180,000.0 | 323,775.3 | 27,140.0 | 30,680.0 | 2,950.0 | 35,400.0 | **281,885.3** | 2.406750 | 117,122.8 |

### O3 — Open Compute

| P/end | Revenue | NI | D&A | Capex | ΔWC | Other | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 500,000.0 | 239,473.7 | 6,000.0 | 16,000.0 | 33,976.0 | 17,500.0 | **177,997.7** | 1.091800 | 163,031.5 |
| P2 / 2028-10-29 | 520,000.0 | 196,121.1 | 7,800.0 | 18,200.0 | -1,600.0 | 18,200.0 | **169,121.1** | 1.192027 | 141,876.9 |
| P3 / 2029-10-29 | 500,000.0 | 142,288.5 | 9,000.0 | 15,000.0 | -8,400.0 | 16,000.0 | **128,688.5** | 1.301455 | 98,880.5 |
| P4 / 2030-10-29 | 510,000.0 | 120,066.5 | 10,200.0 | 14,280.0 | -3,500.0 | 15,300.0 | **104,186.5** | 1.420929 | 73,322.8 |
| P5 / 2031-10-29 | 530,000.0 | 106,783.4 | 11,660.0 | 13,780.0 | -2,300.0 | 13,250.0 | **93,713.4** | 1.551370 | 60,406.9 |
| P6 / 2032-10-29 | 550,000.0 | 92,358.3 | 12,650.0 | 13,200.0 | -2,700.0 | 14,850.0 | **79,658.3** | 1.693786 | 47,029.7 |
| P7 / 2033-10-29 | 570,000.0 | 86,526.3 | 13,110.0 | 13,110.0 | -3,100.0 | 16,530.0 | **73,096.3** | 1.849276 | 39,527.0 |
| P8 / 2034-10-29 | 590,000.0 | 80,046.3 | 13,570.0 | 12,980.0 | -550.0 | 18,290.0 | **62,896.3** | 2.019039 | 31,151.6 |
| P9 / 2035-10-29 | 610,000.0 | 85,270.8 | 14,030.0 | 12,810.0 | -750.0 | 21,350.0 | **65,890.8** | 2.204387 | 29,890.8 |
| P10 / 2036-10-29 | 630,000.0 | 83,002.8 | 14,490.0 | 12,600.0 | -950.0 | 22,995.0 | **62,847.8** | 2.406750 | 26,113.1 |

### O4 — Demand Retrenchment

| P/end | Revenue | NI | D&A | Capex | ΔWC | Other | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 460,000.0 | 204,945.7 | 5,520.0 | 13,800.0 | 26,776.0 | 23,000.0 | **146,889.7** | 1.091800 | 134,539.1 |
| P2 / 2028-10-29 | 350,000.0 | 44,423.7 | 5,600.0 | 12,250.0 | -26,800.0 | 42,000.0 | **22,573.7** | 1.192027 | 18,937.3 |
| P3 / 2029-10-29 | 280,000.0 | -33,045.8 | 6,160.0 | 7,000.0 | -19,600.0 | 28,000.0 | **-42,285.8** | 1.301455 | -32,491.2 |
| P4 / 2030-10-29 | 300,000.0 | 9,448.5 | 8,400.0 | 6,000.0 | -400.0 | 12,000.0 | **248.5** | 1.420929 | 174.9 |
| P5 / 2031-10-29 | 330,000.0 | 28,125.3 | 9,900.0 | 7,260.0 | 3,600.0 | 8,250.0 | **18,915.3** | 1.551370 | 12,192.6 |
| P6 / 2032-10-29 | 350,000.0 | 41,328.3 | 10,500.0 | 8,750.0 | 2,400.0 | 8,750.0 | **31,928.3** | 1.693786 | 18,850.2 |
| P7 / 2033-10-29 | 370,000.0 | 43,758.3 | 11,100.0 | 10,360.0 | 2,400.0 | 9,250.0 | **32,848.3** | 1.849276 | 17,762.8 |
| P8 / 2034-10-29 | 390,000.0 | 46,188.3 | 11,700.0 | 11,700.0 | 2,400.0 | 9,750.0 | **34,038.3** | 2.019039 | 16,858.7 |
| P9 / 2035-10-29 | 408,000.0 | 48,375.3 | 12,240.0 | 12,648.0 | 2,160.0 | 10,200.0 | **35,607.3** | 2.204387 | 16,152.9 |
| P10 / 2036-10-29 | 424,000.0 | 50,319.3 | 12,720.0 | 13,568.0 | 1,920.0 | 10,600.0 | **36,951.3** | 2.406750 | 15,353.2 |

## Terminal and value recomputation

`TV at P10 = P11 owner cash / (r - g)`. Excess assets of $96,892 are added once, then divided by 24,242 million diluted shares.

| ID | `g` | P11 revenue | P11 owner cash | TV | PV explicit | PV terminal | Equity value | Review value | Earlier value | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.0% | 1,648,000.0 | 569,169.3 | 9,209,859.4 | 2,826,277.2 | 3,826,679.6 | 6,749,848.8 | **$278.4361363348** | $278.4361363348 | **<$0.0000000001** |
| O2 | 2.5% | 1,209,500.0 | 288,593.6 | 4,320,263.3 | 1,745,643.5 | 1,795,061.4 | 3,637,596.9 | **$150.0534982989** | $150.0534982989 | **<$0.0000000001** |
| O3 | 2.5% | 645,750.0 | 61,821.4 | 925,470.0 | 711,230.7 | 384,531.1 | 1,192,653.8 | **$49.1978290649** | $49.1978290649 | **<$0.0000000001** |
| O4 | 2.5% | 434,600.0 | 38,601.0 | 577,859.1 | 218,330.5 | 240,099.4 | 555,321.8 | **$22.9074271606** | $22.9074271606 | **<$0.0000000001** |

O5 was unchanged and therefore has no reprinted schedule. Its event value remains:

```text
Event deficit = -$73,359.3
PV             = -$67,191.1522
Unfloored      = -$2.7716835/share
Equity floor   = $0.00/share
```

## Probability and partition checks

```text
Probability sum
= 0.35 + 0.33 + 0.16 + 0.15 + 0.01
= 1.00

weighted_fair_value
= 0.35(278.4361363348) + 0.33(150.0534982989)
+ 0.16(49.1978290649) + 0.15(22.9074271606)
= 158.2780688803
= $158.28/share
```

Using only the displayed two-decimal outcome values gives $158.2790, which also rounds to $158.28.

The ordered partition remains exclusive and exhaustive:

1. O5 takes restructuring, liquidation, creditor impairment or loss of going-concern status.
2. Otherwise O4 takes broad demand/economics failure not primarily caused by competing silicon.
3. Otherwise O3 takes broad external portability with NVIDIA pricing/share loss.
4. Otherwise O2 takes captive-workload substitution while external CUDA captivity survives.
5. O1 takes every residual future.

O5 supersedes operating paths; O4 and O3 have different causal tests; O3 and O2 are separated by whether external CUDA captivity survives; the residual rule provides complete coverage.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Filed effective debt cost replaces judgmental cost | O1 | 37% → 37% | $278.57 → **$278.44** |
| Filed effective debt cost replaces judgmental cost | O2 | 31% → 31% | $150.18 → **$150.05** |
| Filed effective debt cost replaces judgmental cost | O3 | 16% → 16% | $49.33 → **$49.20** |
| Filed effective debt cost replaces judgmental cost | O4 | 15% → 15% | $23.04 → **$22.91** |
| Restructuring valuation unaffected | O5 | 1% → 1% | $0.00 → **$0.00** |
| Terminal-return disclosure corrected to NOPAT | O1–O4 | unchanged | unchanged |
| Patents reclassified as time-boxed | O1–O4 | unchanged | unchanged |
| Simultaneous NVIDIA and rival/custom deployment evidence | O1 | 37% → **35%** | $278.44 → **$278.44** |
| Same evidence strengthens workload coexistence | O2 | 31% → **33%** | $150.05 → **$150.05** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Compounding | **35%** | **$278.44** |
| O2 | Workload Bifurcation | **33%** | **$150.05** |
| O3 | Open Compute | **16%** | **$49.20** |
| O4 | Demand Retrenchment | **15%** | **$22.91** |
| O5 | Corporate Restructuring | **1%** | **$0.00** |

**Weighted fair value:** **$158.28 per share**

**Fixed:** None | No arithmetic, transcription, formula, schedule-to-table or change-log inconsistency was found | No before → after adjustment

**Left as is:**

| Problem | Signed per-share effect |
|---|---:|
| $51,157 nonmarketable-security carrying value remains in excess assets because realization and tax data are unavailable | **-$2.09 weighted**, zero-recovery bound; -$2.1103 in O1–O4 |
| O5’s full guarantee claim remains a representative-path judgment | **+$0.01 weighted**, upper bound if only the guarantee claim is excluded; O5 +$1.1955 |

```json
[
  {
    "id": "O1",
    "name": "Platform Compounding",
    "description": "AI demand compounds across training, inference, enterprise, sovereign and physical AI while CUDA switching costs and its complement network remain the general platform.",
    "probability": 0.35,
    "fair_value": 278.44
  },
  {
    "id": "O2",
    "name": "Workload Bifurcation",
    "description": "AI demand remains strong, but captive and specialized processors take routine workloads while NVIDIA retains frontier, flexible, networking and external-platform demand.",
    "probability": 0.33,
    "fair_value": 150.05
  },
  {
    "id": "O3",
    "name": "Open Compute",
    "description": "Hardware-neutral frameworks and rival ecosystems make production migration routine, causing broad NVIDIA share and pricing loss despite durable aggregate AI demand.",
    "probability": 0.16,
    "fair_value": 49.20
  },
  {
    "id": "O4",
    "name": "Demand Retrenchment",
    "description": "AI-service economics and financing fail, triggering cancellations, credit and commitment losses before a smaller installed market stabilizes.",
    "probability": 0.15,
    "fair_value": 22.91
  },
  {
    "id": "O5",
    "name": "Corporate Restructuring",
    "description": "Demand, guarantee, commitment or other shocks exhaust liquidity and cause restructuring or liquidation, leaving common equity with zero recovery on the representative path.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```