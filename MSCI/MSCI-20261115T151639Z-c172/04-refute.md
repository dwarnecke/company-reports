# MSCI Inc. — Refute stage

The audit changes the probability-weighted scenario value from **$346.18 to $346.50 per share**, an increase of **$0.32**. Two valuation corrections were applied:

1. Period 1 did not splice the remaining guided 2026 capex and D&A into the November 15, 2026 valuation stub.
2. O4’s perpetual disinvestment exceeded the operating capital available to disinvest.

No outcome or probability changed. The Index moat’s O4 durability label is refined from structural to outcome-dependent because an anchor rebenchmarking weakens, but does not necessarily eliminate, the remaining product-specific ecosystems.

All calculations below were independently reproduced in [04-refute-audit.ps1](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261115T151639Z-c172/workings/04-refute-audit.ps1). Monetary amounts are USD millions except per-share figures.

## Findings

### R1 — Period-1 capex and D&A used the wrong timing formula

The model correctly divided period 1 into 46 days of 2026 and 319 days of 2027 for revenue, but applied the forecast ratios to the whole year for capex and D&A. That did not use management’s remaining 2026 guidance as required.

At September 30:

- Full-year combined-capex guidance midpoint: $165.0
- Nine-month actual combined capex: $123.9
- Implied Q4 amount: $41.1
- November 16–December 31 share: `41.1 × 46 / 92 = $20.550`
- Full-year D&A guidance midpoint: $200.0
- Nine-month actual D&A: $149.5
- Implied Q4 amount: $50.5
- November 16–December 31 share: `50.5 × 46 / 92 = $25.250`

These facts come from MSCI’s full-year guidance and nine-month results. The filing’s amortization schedule independently supports the D&A amount: estimated intangible amortization was $45.8 for the remainder of 2026, before property depreciation. [MSCI Q3 earnings release, Full-Year 2026 Guidance and Table 8](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm); [MSCI Q3 10-Q, Note 6, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm).

Corrected period-1 inputs are:

| ID | Revenue | Operating margin | Combined capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 3,840.603 | 56.451% | 212.138 | 218.533 | 18.75% |
| O2 | 3,737.932 | 56.546% | 203.049 | 212.681 | 18.75% |
| O3 | 3,643.759 | 55.961% | 193.031 | 210.507 | 18.75% |
| O4 | 3,629.206 | 54.920% | 181.117 | 209.663 | 18.75% |
| O5 | 3,737.932 | 56.546% | 203.049 | 212.681 | 18.75% |

All capex figures remain more than 2% above the $165 guidance midpoint because period 1 is 87.4% weighted to 2027. O4 capex is 10.69% below the Q3 annualized $202.8 run rate, but remains 9.77% above the 2026 guidance midpoint; the difference follows from O4’s lower-investment path and the guided Q4 stub. D&A remains within 5.7% of the Q3 annualized $206.8 run rate.

Because `L` exceeds 100%, lower period-1 investment also lowers debt and later interest. The net valuation effects, calculated through the whole schedule, are:

| Outcome | Original P1 capex | Corrected | Original P1 D&A | Corrected | Per-share effect |
|---|---:|---:|---:|---:|---:|
| O1 | 216.994 | 212.138 | 218.914 | 218.533 | +0.011951 |
| O2 | 207.455 | 203.049 | 213.062 | 212.681 | +0.008995 |
| O3 | 196.763 | 193.031 | 211.338 | 210.507 | +0.007844 |
| O4 | 183.275 | 181.117 | 210.494 | 209.663 | +0.007027 |
| O5 | 207.455 | 203.049 | 213.062 | 212.681 | −0.032232 |
| **Weighted** |  |  |  |  | **+0.008963** |

O5 falls because only its first three pre-restructuring receipts are valued, leaving less time for the lower-debt interest benefit to offset the immediate owner-cash reduction.

### R2 — O4’s terminal disinvestment was not sustainable

O4’s original terminal assumptions produced:

```text
Period-10 invested capital                         3,184.165
Terminal annual net investment                      (101.895)
Terminal revenue growth                                (0.95%)
Cumulative undiscounted terminal disinvestment:
  -101.895 / 0.0095                              (10,725.763)
Implied limiting invested capital                  (7,541.597)
```

With working capital held at zero, the model would therefore amortize or depreciate more than three times the entire operating capital base. That is inconsistent with MSCI’s finite-lived intangible assets and the model’s own operating-balance-sheet roll. The filing reports $899.1 of net intangible assets and a declining scheduled amortization burden, including $165.3 in 2027, $134.3 in 2028, $98.8 in 2029 and $78.8 in 2030. [MSCI Q3 10-Q, Note 6, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm).

The correction uses the maximum sustainable runoff: invested capital declines at the same 0.95% rate as terminal revenue.

```text
Terminal net investment = -0.95% × period-10 invested capital
                        = -0.0095 × 3,182.838
                        = (30.237)
```

Holding property capex and capitalized software unchanged makes sustainable terminal D&A the balancing amount:

```text
Property capex                                      24.595
Capitalized software                                84.327
Less target net investment                         (30.237)
                                                   -------
Corrected D&A                                      139.159
```

The corrected O4 terminal bridge is:

| Line | Corrected terminal |
|---|---:|
| Revenue | 3,513.612 |
| Adjusted EBITDA | 1,320.692 |
| D&A | 139.159 |
| EBIT | 1,181.533 |
| Net income | 697.707 |
| Property capex | (24.595) |
| Capitalized software | (84.327) |
| Net borrowing | (54.994) |
| **Owner cash** | **672.950** |
| Terminal value | 6,402.948 |
| Present value of terminal | 2,569.566 |

O4 rises from **$129.44 to $135.60 per share**, a **$6.16 estimate**. Its weighted contribution rises by $0.31 per share.

### R3 — The Index network moat becomes outcome-dependent in O4

The research-stage Index network classification remains supported for O1–O3, but “structural” was too broad for O4. O4 explicitly assumes an anchor rebenchmarking or similar ecosystem break. The residual provider-specific network survives only for products and customers that do not rebenchmark, making its O4 durability **outcome-dependent**.

This refinement matters because the corrected sustainable O4 terminal path implies a 29.512% return on new capital, above the 9.56% hurdle. The terminal Index segment still supplies 79.5% of adjusted EBITDA, so the return is carried predominantly by the segment possessing the residual network mechanism:

| Outcome | Terminal Index EBITDA share |
|---|---:|
| O1 | 68.7% |
| O2 | 76.0% |
| O3 | 91.2% |
| O4 | 79.5% |

The benefit is retained demand and pricing for remaining MSCI-linked products; the current barrier is the installed fund, derivative, mandate and liquidity ecosystem; the end condition is broad rebenchmarking or self-indexing that obtains comparable liquidity. MSCI itself identifies self-indexing, direct indexing, AI and falling technology barriers as erosion channels. [MSCI 2025 10-K, Business and Risk Factors, pp. 6–8 and 17–22](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm).

The BlackRock contract remains a separate time-boxed switching-cost moat and supplies no terminal justification after March 31, 2035. [MSCI January 27, 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm).

No cash-flow change is attached to R3 because the O4 representative path already retained a residual Index business. The change is to the durability label.

### R4 — The earlier outside-topic table omitted A5X

MSCI and A5X announced a November 9 partnership to develop MSCI-index derivatives for A5X’s planned Brazilian exchange. It is evidence of continued Index distribution and ecosystem formation, but the products and launch roadmap are not yet disclosed and the announcement contains no financial terms. [MSCI, “A5X and MSCI announce strategic partnership,” lines 180–190](https://www.msci.com/discover-msci/media-room/a5x-and-msci-announce-strategic-partnership-to-develop-index-based-derivatives-for-the-brazilian-market).

Disposition: confirmed omitted outside topic; it conditions O1 and O2 but supports no probability or forecast change.

The November 11 index review was routine index maintenance rather than a distinct valuation mechanism. No financial filing later than the October 20 10-Q and earnings release was identified as of the November 15 cutoff. [SEC, MSCI EDGAR company page](https://www.sec.gov/edgar/browse/?CIK=1408198&owner=exclude).

### R5 — The valuation-date balance-sheet cutoff remains unresolved

The September 30 balance sheet cannot be fully rolled to November 15 from public data:

- Repurchases during Q3 and through October 19 totaled $627.2, versus $552.3 during Q3, implying approximately **$74.9** spent after September 30, or about **$1.04 per diluted share**.
- A **$2.05 per common share** dividend was declared, payable November 27 to holders of record on November 13.
- MSCI has not reported operating cash generated, debt changes or other cash movements from October 1 through November 15.

[MSCI Q3 earnings release, financial highlights and “Share Count and Share Repurchases”](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm); [MSCI Q3 10-Q, Note 12, p. 23](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm).

The two known adverse components are approximately $3.09 per share before unreported operating cash and financing. They are not a net bound because the missing operating cash could offset some or all of them. No adjustment is applied; this remains a material limitation rather than a supported point correction.

The 71.7 million diluted denominator remains the best-supported count: 71.5 million cover-page shares outstanding on October 13 plus approximately 0.2 million of recent treasury-stock-method dilution. The exact November 15 diluted count is not disclosed.

## Independent recomputation

### Rate, capital structure and discounting

The newest published nominal 10-year Treasury par yield before the Sunday valuation date was 5.15% on November 13, 2026. Damodaran’s newest monthly trailing-12-month adjusted-payout implied ERP was 4.41% on November 1, 2026. Thus:

```text
r = 0.0515 + 0.0441 = 0.0956 = 9.56%
```

Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premium panel, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

The operating-capital calculation also reproduces:

```text
Total assets                                         5,595.3
Less excess cash                                        (7.4)
Less operating liabilities                          (1,894.8)
                                                    --------
Invested capital                                     3,693.1

Debt / invested capital = 6,716.9 / 3,693.1
                        = 181.8770%
```

The repeated-decimal discount factors are:

| P | Discount factor |
|---:|---:|
| 1 | 0.912742 |
| 2 | 0.833098 |
| 3 | 0.760403 |
| 4 | 0.694052 |
| 5 | 0.633490 |
| 6 | 0.578213 |
| 7 | 0.527759 |
| 8 | 0.481708 |
| 9 | 0.439675 |
| 10 | 0.401310 |

No rate or discounting error was reproduced.

### Trailing-twelve-month baseline

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 3,134.459 | 2,609.800 | 2,311.900 | **3,432.359** |
| Net income attributable to common | 1,202.305 | 1,099.000 | 917.600 | **1,383.705** |
| D&A | 192.885 | 149.500 | 144.500 | **197.885** |
| Property capex | 39.319 | 27.200 | 26.900 | **39.619** |
| Capitalized software | 90.542 | 96.700 | 66.700 | **120.542** |
| Working-capital investment | (15.129) | 169.500 | 99.300 | **55.071** |

Sources: [MSCI 2025 10-K, statements of income and cash flows, pp. 63–67](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm); [MSCI Q3 2026 10-Q, statements of income and cash flows, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm).

The policy owner-cash bridge independently reproduces:

```text
Net income attributable to common                   1,383.705
+ D&A                                                  197.885
- property capex                                       (39.619)
- working-capital investment                           (55.071)
- capitalized software                                (120.542)
- acquisitions/deferred payments                      (185.645)
+ net borrowing                                      1,209.088
                                                    ----------
Owner cash including net borrowing                  2,389.801
Owner cash before net borrowing                     1,180.713
```

SBC remains expensed in net income and was not added back.

The five-year filing history also reproduces without correction:

| FY | Operating margin | D&A/revenue | Combined capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 52.49% | 5.36% | 2.58% | (4.59%) | 2.86% |
| 2022 | 53.71% | 5.25% | 3.24% | 1.29% | 2.58% |
| 2023 | 54.75% | 5.36% | 3.59% | (1.48%) | 2.89% |
| 2024 | 53.52% | 6.34% | 4.03% | (3.31%) | 3.37% |
| 2025 | 54.67% | 6.15% | 4.14% | (0.48%) | 3.57% |

Sources are MSCI’s filed [2021](https://www.sec.gov/Archives/edgar/data/1408198/000156459022004803/msci-10k_20211231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1408198/000140819823000011/msci-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1408198/000140819824000030/msci-20231231.htm), [2024](https://www.sec.gov/Archives/edgar/data/1408198/000140819825000053/msci-20241231.htm) and [2025](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm) Forms 10-K, consolidated income/cash-flow statements and SBC notes.

The zero working-capital forecast remains a judgment, not an error. Four of the five fiscal years generated working-capital cash, while TTM used 1.60% of revenue. That volatility does not establish a persistent positive requirement suitable for all outcomes.

### Corrected owner-cash bridges

| ID | Representative period | Net income | + D&A | − Capex | − WC | − Software | − Other | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | P10 | 3,062.225 | 359.269 | (79.039) | 0 | (323.342) | 0 | 78.411 | **3,097.524** |
| O2 | P10 | 2,249.592 | 280.536 | (56.107) | 0 | (252.482) | 0 | 51.023 | **2,272.561** |
| O3 | P10 | 1,400.589 | 137.459 | (38.660) | 0 | (120.276) | 0 | 39.063 | **1,418.175** |
| O4 | P10 | 646.143 | 212.839 | (24.831) | 0 | (85.135) | 0 | (187.101) | **561.915** |
| O5 | P3 | 1,684.948 | 220.381 | (45.740) | 0 | (174.642) | 0 | 0 | **1,684.948** |

Maximum recomputation differences were zero to 12 decimal places for segment sums, owner-cash bridges, invested-capital rolls and the identity `invested capital = debt + operating equity`.

### Fade test

Holding period-5 growth, margin, D&A, capex and tax ratios through period 10 independently reproduces the original model’s sensitivities:

| Outcome | Recomputed pre-fade value |
|---|---:|
| O1 | 527.89 |
| O2 | 381.64 |
| O3 | 233.93 |
| O4 | 181.30 |
| O5 | N/M |

The apparent discrepancy between Weigh’s more severe O4 year-10 decline and Model’s near-terminal year-10 growth is not a calculation error. The Weigh path was preliminary outcome sizing; retaining its −10% Index decline through period 10 would violate the Model-stage requirement to fade growth within approximately two percentage points of terminal `g`. The modeled fade is therefore the governing DCF path.

### Corrected valuations

| ID | PV of forecast cash | Terminal value | PV terminal | Excess assets | Corrected per share |
|---|---:|---:|---:|---:|---:|
| O1 | 13,707.239 | 52,922.624 | 21,238.367 | 7.4 | **487.49** |
| O2 | 11,368.507 | 35,694.540 | 14,324.569 | 7.4 | **358.44** |
| O3 | 8,693.741 | 16,683.651 | 6,695.313 | 7.4 | **214.73** |
| O4 | 7,145.591 | 6,402.948 | 2,569.566 | 7.4 | **135.60** |
| O5 | 3,944.108 | 0 | 0 | 7.4 | **55.11** |

O5 continues to value only periods 1–3, zero legacy-common recovery at the period-4 event, and excess assets. No evidence establishes an actual future restructuring recovery, so the zero-recovery representative path remains a labeled judgment.

## Source record

All sources below were read from the original documents and retrieved or reopened November 15, 2026, by approximately 10:22 CST.

- **S1 — MSCI Inc.**, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm): cover; financial statements pp. 4–9; intangible-assets Note 6 pp. 14–15; debt Note 7 pp. 16–17; equity Note 9 pp. 18–19; subsequent events p. 23; MD&A pp. 24–40.
- **S2 — MSCI Inc.**, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm): operating highlights; share repurchases; Full-Year 2026 Guidance; Tables 2, 4 and 8.
- **S3 — MSCI Inc.**, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm): Business pp. 2–13; Risk Factors pp. 14–31; statements pp. 63–67; revenue, debt, SBC and segment notes pp. 69–93.
- **S4 — MSCI Inc.**, [January 27, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm): Item 1.01, lines 62–68.
- **S5 — U.S. Treasury**, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): November 13, 2026 row, 10-year column.
- **S6 — Aswath Damodaran, NYU Stern**, [Equity Risk Premiums panel](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444): “Implied ERP on November 1, 2026,” trailing 12 months with adjusted payout.
- **S7 — ESMA**, [Significant benchmarks notified under Article 24(2)](https://www.esma.europa.eu/sites/default/files/2026-03/ESMA81-1841807023-1063_Statement_on_Significant_benchmarks_notified_under_Article_24_2__of_the_Benchmark_Regulation-_MSCI_Limited.pdf): March 17, 2026, pp. 1–2, MSCI World, ACWI, Europe, EM, USA and EMU rows.
- **S8 — MSCI Inc. and A5X**, [Strategic partnership announcement](https://www.msci.com/discover-msci/media-room/a5x-and-msci-announce-strategic-partnership-to-develop-index-based-derivatives-for-the-brazilian-market): November 9, 2026, announcement and product-roadmap paragraphs.
- **S9 — SEC**, [MSCI EDGAR company page](https://www.sec.gov/edgar/browse/?CIK=1408198&owner=exclude): filings through the valuation-date cutoff.
- **S10–S13 — MSCI Inc.**, Forms 10-K for [2024](https://www.sec.gov/Archives/edgar/data/1408198/000140819825000053/msci-20241231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1408198/000140819824000030/msci-20231231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1408198/000140819823000011/msci-20221231.htm) and [2021](https://www.sec.gov/Archives/edgar/data/1408198/000156459022004803/msci-10k_20211231.htm): consolidated income and cash-flow statements; acquisition, debt, SBC and segment notes.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Period 1 applied annual forecast ratios to all capex and D&A instead of splicing the guided Q4 residual into the 46-day 2026 stub. S1/S2 show $41.1 Q4 capex and $50.5 Q4 D&A at guidance midpoints. Correct the formula to 46/92 of those amounts plus 319/365 of the 2027 outcome run rate. | Confirmed | Yes | O1 +$0.01; O2 +$0.01; O3 +$0.01; O4 +$0.01; O5 −$0.03; weighted +$0.01, exact calculations rounded to cents |
| **R2** | Assumption | O4 terminal net disinvestment of $101.895 annually would cumulatively withdraw $10.726bn from $3.184bn invested capital. S1’s finite amortization schedule supports fading D&A. Set terminal net investment to `g × IC = −$30.237m` and D&A to $139.159m. | Confirmed | Yes | O4 +$6.16; O1/O2/O3/O5 $0.00; weighted +$0.31, estimate |
| **R3** | Assumption | Index network durability was labeled structural without distinguishing O4. An anchor rebenchmark attacks the mechanism, while residual linked products can retain their own ecosystems. Reclassify the residual O4 network as outcome-dependent; broad comparable-liquidity substitution remains the end condition. | Confirmed | Yes | O1–O5 and weighted $0.00; classification correction only |
| **R4** | Outside discrepancy | The earlier outside-topic table omitted the November 9 A5X partnership. The announcement supports potential Index distribution in Brazil but discloses neither products nor financial terms. Treat as a condition in O1/O2, not a new outcome. | Confirmed | No | Cannot compute; no revenue, fee, volume or launch commitment disclosed |
| **R5** | Assumption | September 30 balances were not fully rolled to November 15. Known items are approximately $74.9m of post-quarter repurchases and a $2.05 dividend payable to November 13 record holders, but October 1–November 15 operating cash and financing are undisclosed. | Unresolved | No | Cannot compute; known adverse components are approximately $3.09/share before an unknown operating-cash and financing offset |
| **R6** | Calculation error | Fresh recomputation reproduced the TTM baseline, owner-cash bridge, `r`, discount factors, original terminal values and modeled per-share values. All corrected schedule identities balance to 12 decimal places. | Rejected | No | O1–O5 and weighted $0.00 |
| **R7** | Assumption | Challenge that outcomes overlap or probabilities are defective. The precedence rule assigns restructuring to O5 before anchor loss O4, then O1/O3/O2, and probabilities sum to exactly 1.000000000. No sourced omitted whole-company mechanism was found. | Rejected | No | O1–O5 and weighted $0.00 |
| **R8** | Assumption | Challenge to zero working-capital investment, SBC, debt and excess-asset treatment. Five-year WC history is volatile and usually a cash source; SBC remains expensed; debt is counted through interest/net borrowing; excess cash is added once. No contrary source supports a correction. | Rejected | No | O1–O5 and weighted $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated Platform | $487.48 | $487.48 |
| O2 Index Compounding | $358.44 | $358.44 |
| O3 Workflow Squeeze | $214.73 | $214.73 |
| O4 Benchmark Break | $129.44 | $129.44 |
| O5 Capital Distress | $55.14 | $55.14 |
| **Probability-weighted** | **$346.18** | **$346.18** |

These are the independent pre-correction recomputations; the corrected values follow.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 24% | **$487.49** |
| O2 | Index Compounding | 50% | **$358.44** |
| O3 | Workflow Squeeze | 20% | **$214.73** |
| O4 | Benchmark Break | 5% | **$135.60** |
| O5 | Capital Distress | 1% | **$55.11** |
|  | **Probability-weighted scenario value** | **100%** | **$346.50** |

The weighted value uses unrounded outcome values.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 24% → 24% | $487.48 → $487.49 |
| R1 | O2 | 50% → 50% | $358.44 → $358.44 |
| R1 | O3 | 20% → 20% | $214.73 → $214.73 |
| R1 | O4 | 5% → 5% | $129.44 → $129.44 |
| R1 | O5 | 1% → 1% | $55.14 → $55.11 |
| R1 | Weighted | — | $346.18 → $346.19 |
| R2 | O4 | 5% → 5% | $129.44 → $135.60 |
| R2 | Weighted | — | $346.19 → $346.50 |
| R3 | O4 | 5% → 5% | $135.60 → $135.60 |