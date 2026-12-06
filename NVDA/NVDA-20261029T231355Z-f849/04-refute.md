# NVDA refute stage

The corrected probability-weighted value is **$160.85 per share**, down **$0.13** from $160.98. Outcomes and probabilities remain unchanged.

The full evidence ledger and calculations are saved in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NVDA-20261029T231355Z-f849/refute.md), with reproducible decimal arithmetic in [refute-calcs.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NVDA-20261029T231355Z-f849/refute-calcs.ps1).

Primary sources were retrieved October 29, 2026 at 18:19:53 CDT; customer and competitor announcements at 18:25:47 CDT.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect by outcome and weighted | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Minor | Assumption | O1-O4 | The latest 10-Q provides each note’s principal and effective rate. [Q2 FY2027 10-Q, Note 9, pp. 16-17](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | The model used judgmental $1,170 annual interest despite a filed weighted effective cost of **$1,477.425**, or 4.4102%. | Use $1,477.425 in P1-P11. | **Rejected:** 3.5% was not the best-supported rate. | O1 -$0.1364; O2 -$0.1300; O3 -$0.1299; O4 -$0.1302; O5 $0; weighted **-$0.1311**, estimates. | **Yes** |
| F2 | Minor | Calculation error | O1-O4 | Terminal returns were calculated using NI rather than NOPAT. | Interest is financing, not an operating claim. Valuation cash flows were unaffected, but the return test was misstated. | Recalculate both terminal return measures using NOPAT. | **Rejected** as a return convention. | All outcomes and weighted value **$0.00**, exact. | **Yes**, disclosure only |
| F3 | Minor | Assumption | O1-O4 | Individual patent expiries run from March 2026 through June 2045; active design-around and substitution channels exist. [FY2026 10-K, Intellectual Property and Risk Factors](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) | An outer expiry after P10 does not prove that economically material patents protect the platform throughout P10 or make finite rights structural. | Class patents as time-boxed right by right; trade secrets as outcome-dependent. | **Weakened.** | All outcomes and weighted value **$0.00**, because the DCF did not rely on IP for terminal excess returns. | **Yes**, classification only |
| F4 | Material | Assumption | O1-O5 | Excess assets include $51,157 of nonmarketable securities. [Q2 FY2027 10-Q, balance sheet p. 5 and Note 5, pp. 12-13](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | Carrying amounts are not immediately realizable cash; tax and realization data are missing. | Retain carrying amount in the base, but disclose a zero-recovery bound. | **Unresolved.** | Zero recovery: O1-O4 -$2.1103 each; O5 $0; weighted **-$2.0892**, bound. | No |
| F5 | Material | Assumption | O1-O4 | Filed commitments support reinvestment risk but not the annual 2.5%-12% revenue ratios or asset lives. [Q2 FY2027 10-Q, pp. 24-32](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | All “other reinvestment” is capitalized permanently without amortization or impairment. | Retain as a labeled judgment until contract timing and asset lives become available. | **Unresolved.** | Not computable: cash timing and amortization/impairment are both missing, making the net direction indeterminate. | No |
| F6 | Material | Assumption | O4 | The filing establishes contingent exposures, not the modeled $50,000/$57,000/$20,000/$10,000 payment schedule. [August 17, 2026 8-K, Items 1.01 and 2.03](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000069/nvda-20260817.htm) | O4’s cash charges are representative-path judgments; their timing, cash character and recovery are unsupported. | Keep them disclosed as judgments rather than inventing a replacement. | **Weakened but not rejected.** | Upward if losses are smaller, noncash or recoverable, but no evidence-based amount can be calculated. | No |
| F7 | Material | Assumption | O5 | The $105 billion guarantee is a conditional cap, not a certain claim in every restructuring. | O5’s zero recovery depends heavily on a full guarantee claim, 10% commitment cancellation claim and 30% operating-asset recovery. | Retain zero as the representative-path judgment and disclose bounds. | **Unresolved.** | Excluding only the guarantee would make O5 **+$1.1955** and weighted value **+$0.0120**, upper bound. | No |
| F8 | Minor | Assumption | O1-O5 | The selected 24,242 million shares are a point estimate; filed weighted-average diluted shares were 24,285 million. [Q2 FY2027 10-Q, EPS Note p. 10](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | The exact October 29 diluted count remains unavailable. | Retain 24,242; test 24,285 only as a sensitivity. | **Supported with measurement uncertainty.** | O1 -$0.4930; O2 -$0.2657; O3 -$0.0871; O4 -$0.0406; O5 $0; weighted **-$0.2848**. | No |

## Corrections

The TTM baseline independently reproduces without error:

| Line | FY2026 | H1 FY2027 | H1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 215,938 | 177,837 | 90,805 | **302,970** |
| Net income attributable to common | 120,067 | 118,010 | 45,197 | **192,880** |
| D&A | 2,843 | 2,124 | 1,280 | **3,687** |
| Capex | 6,042 | 4,434 | 3,122 | **7,354** |
| Working-capital investment | 15,949 | 27,164 | 2,368 | **40,745** |
| SBC, already expensed | 6,386 | 3,954 | 3,099 | **7,241** |

Sources: [FY2026 10-K, statements pp. 51 and 55](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [Q2 FY2027 10-Q, statements pp. 3 and 8](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

```text
After-tax equity gains = 30,552 × (1 - 16.0453202%) = 25,649.833771
Normalized NI = 192,880 - 25,649.833771 = 167,230.166229

Owner cash before other reinvestment
= 167,230.166229 + 3,687 - 7,354 - 40,745
= 122,818.166229

Owner cash after identified unusual reinvestment
= 122,818.166229 - 15,944 - 1,156 - 120
= 105,598.166229
```

The filed debt schedule gives:

```text
Annual effective interest = $1,477.425
Weighted rate = 1,477.425 / 33,500 = 4.4102238806%
Modeled interest = $1,170
Annual understatement = $307.425 before tax
```

Corrected valuation components:

| ID | PV explicit cash | PV terminal | Excess assets | Equity value | Per share | Terminal share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2,826,277 | 3,826,680 | 96,892 | 6,749,849 | **$278.44** | 56.69% |
| O2 | 1,745,643 | 1,795,061 | 96,892 | 3,637,597 | **$150.05** | 49.35% |
| O3 | 711,231 | 384,531 | 96,892 | 1,192,654 | **$49.20** | 32.24% |
| O4 | 218,330 | 240,099 | 96,892 | 555,322 | **$22.91** | 43.24% |

All 40 corrected operating-balance checks equal zero. O4 P3 owner cash is **-$42,285.811**, funded by owners under the required convention. O5 independently recomputes to **-$2.7717/share unfloored** and $0 after the equity floor.

Corrected terminal returns:

| ID | P11 NOPAT | Terminal reinvestment | Reinvestment/NOPAT | `g/rate` RONIC | `ΔNOPAT/ΔIC` | `r` |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 648,653 | 78,272 | 12.07% | **24.86%** | **24.14%** | 9.18% |
| O2 | 333,096 | 43,306 | 13.00% | **19.23%** | **18.76%** | 9.18% |
| O3 | 86,304 | 23,286 | 26.98% | **9.27%** | **9.04%** | 9.18% |
| O4 | 52,804 | 13,006 | 24.63% | **10.15%** | **9.90%** | 9.18% |

The P5-ratio fade test produces $296.17, $166.30, $55.76 and $23.12 for O1-O4, respectively. Thus the modeled fade reduces values by $17.73, $16.24, $6.56 and $0.21.

The ordered scenario rule remains mutually exclusive and exhaustive. O5 is tested first; O4 takes broad demand failure; O3 takes broad portability and pricing loss; O2 takes captive-workload substitution with surviving external CUDA captivity; O1 absorbs the residual. Probabilities sum exactly to 1.00.

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform Compounding | $278.57 | **$278.44** |
| O2 Workload Bifurcation | $150.18 | **$150.05** |
| O3 Open Compute | $49.33 | **$49.20** |
| O4 Demand Retrenchment | $23.04 | **$22.91** |
| O5 Corporate Restructuring | $0.00 | **$0.00** |
| **Probability-weighted** | **$160.98** | **$160.85** |

## Sensitivity

This joint downside bound applies only unapplied F4 and F8: zero value for the $51,157 nonmarketable portfolio and 24,285 shares. The effects overlap and were recomputed jointly rather than added.

| Outcome | Corrected base | Joint sensitivity | Effect |
|---|---:|---:|---:|
| O1 | $278.44 | $275.84 | **-$2.60** |
| O2 | $150.05 | $147.68 | **-$2.37** |
| O3 | $49.20 | $47.00 | **-$2.19** |
| O4 | $22.91 | $20.76 | **-$2.15** |
| O5 | $0.00 | $0.00 | **$0.00** |
| **Probability-weighted** | **$160.85** | **$158.48** | **-$2.37** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Compounding | 37% | **$278.44** |
| O2 | Workload Bifurcation | 31% | **$150.05** |
| O3 | Open Compute | 16% | **$49.20** |
| O4 | Demand Retrenchment | 15% | **$22.91** |
| O5 | Corporate Restructuring | 1% | **$0.00** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1: replace judgmental debt cost with filed weighted effective cost | O1 | 37% → 37% | $278.57 → **$278.44** |
| F1: replace judgmental debt cost with filed weighted effective cost | O2 | 31% → 31% | $150.18 → **$150.05** |
| F1: replace judgmental debt cost with filed weighted effective cost | O3 | 16% → 16% | $49.33 → **$49.20** |
| F1: replace judgmental debt cost with filed weighted effective cost | O4 | 15% → 15% | $23.04 → **$22.91** |
| F1: restructuring value unaffected | O5 | 1% → 1% | $0.00 → **$0.00** |
| F2: terminal returns corrected from NI to NOPAT | O1-O4 | unchanged | unchanged |
| F3: patents reclassified as time-boxed rather than structural | O1-O4 | unchanged | unchanged |