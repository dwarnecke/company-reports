# Lennar Corporation (NYSE: LEN) — Review stage

Valuation date: **November 10, 2026**.  
Security: **Lennar Corporation Class A common stock, NYSE: LEN**.  
Units are USD millions except per-share amounts. **F** denotes a sourced fact, **D** a derived amount, and **J** a judgment.

## Conclusion

The corrected model passes the final review. No arithmetic, transcription, formula, JSON, or outcome-table error requires another correction.

- The four values changed by R1 reproduce independently to substantially less than one cent.
- Owner-cash bridges and operating-balance-sheet roll-forwards have zero residual.
- Exact corrected weighted value is **$85.292854 per share**, which rounds to **$85.29**.
- The rounded outcome-table values independently produce **$85.292300**, also rounding to **$85.29**.
- Probabilities total **1.000000000000**.
- The ordered partition remains mutually exclusive and jointly exhaustive.
- The final JSON parses, has five unique IDs, numeric probabilities and values, and matches the outcome table.

Reproducible decimal calculations are in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261110T211346Z-cb7e/workings/06-review-final.ps1).

## Constants and timing

| Item | Value | Classification and source |
|---|---:|---|
| Treasury ten-year par yield | 4.98% | F; U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10, 2026 row, ten-year column |
| Implied U.S. ERP | 4.41% | F; Damodaran, November 1, 2026 trailing-twelve-month adjusted-payout ERP |
| Equity hurdle, \(r\) | **9.39%** | D; 4.98% + 4.41% |
| Terminal growth, \(g\) | 2.50% | J; unchanged |
| Diluted shares | 237.900 million | J supported by the latest filing; unchanged |
| Excess assets | $226.451 | D/J; unchanged |
| Conventional debt | $4,297.251 | F/D; unchanged |
| Invested capital | $25,767.220 | D; unchanged |
| Debt share, \(L\) | **16.677201%** | D; 4,297.251 / 25,767.220 |

Rate sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran, Implied ERP update, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Sources were rechecked November 10, 2026 at approximately 20:04 CST.

P1 ends November 10, 2027; P2–P10 end on November 10 of 2028–2036. Cash remains timed at each period end. No Refute- or Compare-stage edit changed the period-one construction or treatment of cash flows after the latest balance-sheet date.

## Applied-finding source check

### R1 — Corporate G&A

The filed amounts underlying R1 were confirmed:

| Period | Corporate G&A, F | Revenue, F | Ratio, D |
|---|---:|---:|---:|
| FY2022 | 414.498 | 33,671.010 | 1.2310% |
| FY2023 | 501.338 | 34,233.366 | 1.4645% |
| FY2024 | 648.986 | 35,441.452 | 1.8311% |
| FY2025 | 636.718 | 34,186.934 | 1.8625% |
| 9M FY2026 | 431.670 | 22,605.467 | 1.9096% |
| Q3 FY2026 | 137.883 | 8,046.119 | 1.7137% |

Sources:

- [Lennar FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), Consolidated Statements of Operations and segment tables, pp. 52 and 73.
- [Lennar FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828025002404/len-20241130.htm), segment corporate-G&A table for FY2022–24.
- [Lennar Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), segment results, pp. 32–35.

The evidence supports correcting the 1.5% P1 assumption and fading toward 1.5% by outcome. R1 therefore satisfies the policy’s change rule.

### R2 — Pre-fade sensitivity

The formula defect reproduced: the original sensitivity changed P11 rather than holding P5 operating and reinvestment ratios through P6–P11. The independently coded corrected sensitivities are:

| Outcome | Fully corrected pre-fade sensitivity |
|---|---:|
| O1 | $141.3784 |
| O2 | 68.4945 |
| O3 | 36.7221 |
| O4 | 2.7979 |
| Probability-weighted | **75.0493** |

These reproduce the Refute-stage rounded figures of $141.38, $68.49, $36.72, $2.80, and $75.05. R2 changes only this sensitivity, so its effect on the representative outcome values remains exactly $0.

### C5 and C6

C5 is supported by [Berkshire Hathaway/Lennar Form 4](https://www.sec.gov/Archives/edgar/data/920760/000119312526414744/xslF345X06/ownership.xml), Table I and footnotes 1 and 3: the post-October 2 holdings were 28.438 million Class A and 0.568 million Class B shares. Because these were secondary-market transactions, the $0 valuation effect is correct.

C6 is supported by [Taylor Morrison Form 8-K Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1562476/000119312526316037/d148123dex991.htm), opening transaction and integration paragraphs: Berkshire completed the approximately $6.8 billion equity-value/$8.5 billion enterprise-value acquisition and integrated Taylor Morrison with its site-built housing operations. Its competitive effect on Lennar remains unquantified, so adding it only as a topic with a $0 applied model effect is appropriate.

## Recomputed changed schedules

Only the R1-affected corporate G&A, attributable net income, and owner-cash schedules are reprinted. Revenue and all reinvestment, borrowing, debt, and invested-capital schedules remain unchanged.

| ID | Corporate G&A, P1→P10 | Net income attributable, P1→P10, D |
|---|---|---|
| O1 | 1.80%; 1.70%; 1.60%; then 1.50% | 1,678.364; 1,992.385; 2,365.225; 2,669.788; 2,952.115; 3,128.084; 3,284.905; 3,439.761; 3,586.334; 3,725.420 |
| O2 | 1.80%; 1.80%; 1.75%; 1.70%; 1.65%; 1.60%; 1.55%; then 1.50% | 1,408.593; 1,300.192; 1,307.244; 1,427.860; 1,530.122; 1,644.923; 1,736.980; 1,843.935; 1,946.578; 2,032.941 |
| O3 | 1.80%; 2.10%; 2.10%; 2.00%; 1.90%; 1.80%; 1.70%; 1.60%; 1.55%; 1.50% | 630.350; 78.950; 46.107; 424.102; 755.128; 1,044.628; 1,279.083; 1,487.540; 1,661.417; 1,787.572 |
| O4 | 1.80%; 2.00%; 2.00%; 1.90%; 1.80%; 1.70%; 1.60%; 1.55%; then 1.50% | 420.606; (125.188); 75.006; 481.841; 865.465; 1,211.550; 1,491.005; 1,735.896; 1,930.612; 2,090.397 |

| ID | Owner cash, P1→P10, D |
|---|---|
| O1 | 1,616.636; 2,292.406; 2,521.145; 2,775.234; 3,017.346; 2,546.870; 3,011.068; 3,090.490; 3,222.462; 3,746.314 |
| O2 | 1,569.422; 1,579.918; 1,594.165; 1,293.880; 1,210.434; 1,232.760; 1,255.772; 1,304.053; 1,345.435; 1,366.889 |
| O3 | 2,204.911; 2,905.374; 863.315; (517.564); (288.690); 115.763; 453.531; 759.607; 865.746; 1,040.216 |
| O4 | (798.168); (127.298); (334.599); (552.579); (33.079); 315.809; 807.575; 1,026.642; 1,142.222; 1,580.143 |

### Terminal-year recomputation

| ID | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 40,728.370 | 3,823.343 | 162.913 | 244.370 | 391.993 | 605.852 | 179.997 | **2,924.039** |
| O2 | 35,140.807 | 2,083.064 | 140.563 | 210.845 | 457.454 | 189.651 | 119.640 | **1,485.317** |
| O3 | 32,641.490 | 1,830.462 | 130.566 | 195.849 | 424.599 | 176.482 | 111.131 | **1,275.229** |
| O4 | 35,629.736 | 2,144.526 | 142.519 | 213.778 | 576.649 | 192.431 | 140.145 | **1,444.331** |

Each terminal value equals P11 owner cash divided by \(r-g\), discounted ten periods using repeated decimal multiplication.

## Valuation recomputation

| Outcome | Explicit-period PV | Terminal PV | Excess assets | Equity value | Exact per share | Earlier corrected value | Difference to cent |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 16,748.124 | 17,297.672 | 226.451 | 34,272.247 | 144.061567 | $144.06 | $0.00 |
| O2 | 8,831.777 | 8,786.660 | 226.451 | 17,844.887 | 75.010036 | 75.01 | 0.00 |
| O3 | 6,047.404 | 7,543.842 | 226.451 | 13,817.697 | 58.081956 | 58.08 | 0.00 |
| O4 | 770.546 | 8,544.198 | 226.451 | 9,541.196 | 40.105909 | 40.11 | 0.00 |
| O5 | P1 owner contribution PV: (1,828.321) | — | consumed | Unfloored: $(1,828.321) | (7.685249) | **$0.00 floor** | 0.00 |

Maximum owner-cash bridge residual: **$0.000000**.  
Maximum invested-capital roll-forward residual: **$0.000000**.

R1’s exact effects reproduce as:

| Outcome | Before R1 | After R1 | Signed effect |
|---|---:|---:|---:|
| O1 | $144.579429 | $144.061567 | $(0.517863) |
| O2 | 75.986790 | 75.010036 | (0.976755) |
| O3 | 59.707119 | 58.081956 | (1.625163) |
| O4 | 41.621636 | 40.105909 | (1.515727) |
| Weighted | 86.297371 | 85.292854 | **$(1.004517)** |

These reproduce the Refute-stage effects after rounding.

## Partition review

The final assignment order remains:

1. O5 absorbs qualifying default, restructuring, bankruptcy, or liquidation.
2. If O5 does not apply, O4 absorbs a qualifying land-bank or architecture event.
3. If neither applies, O3 absorbs a qualifying demand reset.
4. If none of the preceding applies, O1 requires all scale, margin, incentive, cash-conversion, borrowing, volume, and bulk-sale tests at two consecutive endpoints by P5 and again at P10.
5. O2 receives every residual future.

| Representative path | O4 first pass | O3 first pass | O1 consecutive pass by P5 | O1 P10 pass | Assignment |
|---|---:|---:|---|---:|---|
| O1 | None | None | P4–P5 | 1 | O1 |
| O2 | None | None | None | 0 | O2 residual |
| O3 | None | P2 | None | 0 | O3 |
| O4 | P2 | None | None | 0 | O4 |
| O5 | Absorbing failure test | Not reached | Not reached | Not reached | O5 |

Any future satisfying more than one economic condition is assigned by this order, eliminating pairwise overlap. O2’s residual rule covers all remaining futures. Cross-cutting macroeconomic, regulatory, and competitive shocks remain conditions within these outcomes rather than separate outcomes.

## Change-log audit

Every prior outcome-value change is represented:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 25% → 25% | $144.58 → $144.06 |
| R1 | O2 | 47% → 47% | $75.99 → $75.01 |
| R1 | O3 | 20% → 20% | $59.71 → $58.08 |
| R1 | O4 | 6% → 6% | $41.62 → $40.11 |
| R1 | Weighted | 100% → 100% | $86.30 → $85.29 |

R2 changed only a disclosed sensitivity. C5 corrected an ownership fact, and C6 added an outside topic; neither changed an outcome, probability, or value. This Review stage makes no further change.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scale Flywheel | 25% | **$144.06** |
| O2 | Land-Light Continuity | 47% | **$75.01** |
| O3 | Demand Reset | 20% | **$58.08** |
| O4 | Architecture Reset | 6% | **$40.11** |
| O5 | Financial Failure | 2% | **$0.00** |

**Weighted fair value: $85.29 per share**

## Ledger

No review-stage errors required correction, and no new larger unsupported problem was identified. Accordingly, the Review ledger has no rows.

```json
[
  {
    "id": "O1",
    "name": "Scale Flywheel",
    "description": "Scale savings, lower incentives, normalized land fees, and disciplined working capital produce at least a 5% owner-cash margin without net borrowing while deliveries remain at least 80,000 homes.",
    "probability": 0.25,
    "fair_value": 144.06
  },
  {
    "id": "O2",
    "name": "Land-Light Continuity",
    "description": "The land-light model continues without a qualifying architecture or demand break, but incentives, fees, and working-capital needs keep economics below the scale outcome.",
    "probability": 0.47,
    "fair_value": 75.01
  },
  {
    "id": "O3",
    "name": "Demand Reset",
    "description": "A demand-driven production reset pushes deliveries and orders below 65,000 with sub-14% gross margin or elevated impairments before a gradual operating recovery.",
    "probability": 0.20,
    "fair_value": 58.08
  },
  {
    "id": "O4",
    "name": "Architecture Reset",
    "description": "The land-bank architecture requires at least $3 billion of incremental balance-sheet funding, sustained owned-site exposure, or another qualifying structural intervention before operations recover.",
    "probability": 0.06,
    "fair_value": 40.11
  },
  {
    "id": "O5",
    "name": "Financial Failure",
    "description": "A qualifying default, restructuring, bankruptcy, or liquidation absorbs the path and leaves common equity with no recovery after a modeled owner contribution.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```