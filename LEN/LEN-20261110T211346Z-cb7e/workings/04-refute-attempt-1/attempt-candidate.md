# Lennar Corporation (NYSE: LEN) — Refute stage

Valuation date: **November 10, 2026**.  
Security: **Lennar Corporation Class A common stock, NYSE: LEN**.

Figures are $ millions except per-share amounts. **F** means sourced fact, **D** derived calculation, and **J** judgment. Sources were retrieved November 10, 2026, 19:33–19:45 CST.

## Findings

### R1 — Corporate G&A begins materially below the filed run rate

**Confirmed and applied.**

The model used corporate G&A equal to 1.5% of revenue in every period. Filed corporate G&A was:

| Period | Corporate G&A | Revenue | Ratio |
|---|---:|---:|---:|
| FY2022 | 414.498 | 33,671.010 | 1.2310% |
| FY2023 | 501.338 | 34,233.366 | 1.4645% |
| FY2024 | 648.986 | 35,441.452 | 1.8311% |
| FY2025 | 636.718 | 34,186.934 | 1.8625% |
| 9M FY2026 | 431.670 | 22,605.467 | 1.9096% |
| Q3 FY2026 | 137.883 | 8,046.119 | 1.7137% |

These are sourced facts from Lennar’s [FY2025 Form 10-K, consolidated operations and segment tables, pp. 52 and 73](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [FY2024 Form 10-K, segment cost table](https://www.sec.gov/Archives/edgar/data/920760/000162828025002404/len-20241130.htm), and [Q3 FY2026 Form 10-Q, segment tables pp. 32–35](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

Thus 1.5% is not a defensible P1 starting point: it is 19.5% below FY2025 and 21.4% below the nine-month FY2026 ratio. The historical FY2022–23 ratios do support a later fade toward 1.5% if scale and cost control improve.

I corrected the paths as follows; these remain disclosed judgments:

- O1: 1.80%, 1.70%, 1.60%, then 1.50%.
- O2: 1.80%, 1.80%, 1.75%, 1.70%, 1.65%, 1.60%, 1.55%, then 1.50%.
- O3: 1.80%, 2.10%, 2.10%, 2.00%, 1.90%, 1.80%, 1.70%, 1.60%, 1.55%, 1.50%.
- O4: 1.80%, 2.00%, 2.00%, 1.90%, 1.80%, 1.70%, 1.60%, 1.55%, then 1.50%.

The higher ratios during O3 and O4 preserve approximately fixed corporate expense while revenue contracts, followed by a gradual restructuring and scale recovery. The correction changes only earnings and owner cash: revenue, reinvestment, debt, and invested-capital schedules remain unchanged.

**Effect:** O1 −$0.52; O2 −$0.98; O3 −$1.63; O4 −$1.52; weighted value −$1.00 per share, all estimates.

### R2 — The published pre-fade sensitivity did not hold pre-fade ratios through the fade

**Confirmed calculation error; sensitivity corrected. Base DCF values are unaffected.**

The model’s “P5-ratio” calculation left P6–P10 at their faded ratios and changed only P11 to P5 ratios. That is not a calculation with pre-fade ratios held through the fade. It also created artificial one-year discontinuities—for example, O1 jumped from a 41% working-capital ratio in P10 to 47% in P11.

I recomputed the sensitivity by holding P5 operating and reinvestment ratios through P6–P11 while retaining the disclosed revenue-driver paths:

| Outcome | Published sensitivity | Formula corrected on original assumptions | Fully corrected after R1 |
|---|---:|---:|---:|
| O1 | $96.82 | $141.90 | $141.38 |
| O2 | 71.82 | 70.74 | 68.49 |
| O3 | 45.33 | 41.36 | 36.72 |
| O4 | 0.00 | 6.85 | 2.80 |
| Probability-weighted | 67.03 | 77.40 | 75.05 |

This changes only the sensitivity disclosure, not an outcome’s representative value.

### R3 — O1’s final working-capital release is pivotal but not proven wrong

**Unresolved and not applied.**

O1’s working-capital ratio falls from 44% in P9 to 41% in P10. Despite 3.0% revenue growth, this produces a **$696.0 million working-capital release** and **$4.2 million net debt repayment**, allowing O1 to pass the P10 “net borrowing no greater than zero” condition.

Holding the P9 ratio of 44% in P10 and terminal year instead produces:

- P10 working-capital investment: **$496.1 million**
- P10 net borrowing: **$194.6 million**
- O1 value: **$142.06**, or **$2.52 below** the modeled $144.58
- Hypothetical weighted effect: **−$0.63 per share**

Lennar’s filed operating working capital was 54.47% of TTM revenue, and the filings provide no 41% target. But the O1 outcome expressly represents successful land-light conversion and cash efficiency; no primary evidence proves 41% impossible. Applying the alternative would also make the path fail its own P10 rule and assign it to O2, so it cannot properly be treated as a mechanical O1 valuation correction. The sensitivity remains separate and is not included in $85.29.

The current balance sheet and deposit exposure are sourced from Lennar’s [Q3 FY2026 Form 10-Q, balance sheet, cash-flow statement and Notes 2, 8 and 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

### R4 — The embedded-interest citation uses incurred rather than recognized interest

**Partly confirmed and not applied.**

The model adds back 0.808410% of home sales, calculated as 9M FY2026 interest **incurred** divided by home-sales revenue. But reported home gross margin contains interest **recognized in costs of homes and land sold**, which can differ because interest is first capitalized into inventory.

Filed FY2021–25 recognized interest divided by home sales gives an aggregate proxy of:

\[
1{,}198.524 / 155{,}791.648 = 0.769312\%
\]

The underlying accounting is described in Lennar’s [FY2025 Form 10-K, Note 1, “Interest and real estate taxes”](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [FY2024 Form 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/920760/000162828025002404/len-20241130.htm), and [FY2022 Form 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/920760/000162828023001606/len-20221130.htm).

Substituting 0.769312% would reduce values by O1 $0.54, O2 $0.47, O3 $0.41, O4 $0.46, and weighted value $0.47. I did not apply it because:

- The Q3 filing does not disclose the interim amount actually relieved from inventory.
- Current conventional debt is materially above FY2024–25 levels.
- In a steady state, recognized and incurred interest should converge.
- The five-year proxy differs from the modeled proxy by only 3.91 basis points.

The source description should therefore say “forward proxy based on interest incurred,” not “interest removed from reported gross cost.”

### R5 — Competitive-advantage classifications did not create unsupported terminal excess returns

**Objection rejected; no change.**

The prior classifications remain appropriately limited:

- Purchasing and production scale is explicitly outcome-dependent and stated relative to local/private builders, not necessarily national peers.
- Specific optioned and entitled sites are time-boxed cornered resources.
- Committed funding access is outcome-dependent and ends with downgrade, covenant loss, refinancing disruption, or comparable rival access.
- Millrose, market growth, brand, technology claims, backlog, and current market share were not treated as durable moats.

Terminal implied and balance-sheet returns on new capital remain:

| Outcome | Implied terminal RONIC | Balance-sheet incremental return | Hurdle |
|---|---:|---:|---:|
| O1 | 9.33% | 9.10% | 9.39% |
| O2 | 7.98% | 7.79% | 9.39% |
| O3 | 7.62% | 7.44% | 9.39% |
| O4 | 7.24% | 7.07% | 9.39% |

No terminal value depends on a return above the equity hurdle, so no moat reclassification or per-share correction is warranted.

### R6 — The outcome partition remains exclusive and exhaustive

**Objection rejected; no probability change.**

The test order resolves apparent overlaps:

1. Financial failure is absorbing.
2. Architecture failure takes precedence over an architecture-caused production decline.
3. Demand reset precedes the scale test.
4. Scale Flywheel requires its complete conjunction of tests.
5. Land-Light Continuity is the residual.

The representative paths continue to resolve as intended:

- O1 passes at P4–P5 and P10.
- O2 fails the earlier outcomes and remains the residual.
- O3 first passes its demand test at P2.
- O4 first passes its architecture test at P2.
- O5 defaults in P2.

The R1 earnings correction does not affect O1 at its qualifying endpoints because corporate G&A has already faded to 1.5% by P4. O3 and O4 are resolved by operating and architecture variables unaffected by R1. Probabilities therefore remain 25%, 47%, 20%, 6%, and 2%, totaling exactly **1.000000000000**.

The latest capacity evidence also remains intact: Lennar’s October refinancing established $3.795 billion of commitments, $3.545 billion extending to 2031, a $750 million accordion, and a $1.75 billion term loan. See [Lennar, October 29, 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm).

No filing published after the November 10 valuation date can enter the analysis because the valuation date and retrieval date are the same.

## Independent recomputation

The standalone decimal calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261110T211346Z-cb7e/workings/04-refute-recompute.ps1). It does not call or import the model-stage script.

### Baseline

| Line | FY2025 | 9M FY2026 | 9M FY2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue — F/D | 34,186.934 | 22,605.467 | 24,819.325 | **31,973.076** |
| Net income attributable — F/D | 2,078.179 | 818.031 | 1,587.942 | **1,308.268** |
| D&A — F/D | 134.310 | 104.610 | 99.326 | **139.594** |
| Capex — F/D | 188.629 | 40.829 | 103.424 | **126.034** |
| Working-capital investment — D | 2,386.910 | 2,282.956 | 3,521.155 | **1,148.711** |
| Net conventional borrowing — D | 1,711.492 | 10.286 | 1,224.230 | **497.548** |

The owner-cash bridge rechecks to:

\[
1{,}308.268 + 139.594 - 126.034 - 1{,}148.711 + 497.548
= \mathbf{670.665}
\]

These inputs come from Lennar’s [FY2025 Form 10-K, financial statements and cash-flow statement](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) and [Q3 FY2026 Form 10-Q, financial statements and cash-flow statement pp. 4–6](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

### Rate and common constants

The Treasury’s November 10 row reports a 4.98% nominal ten-year par yield; see [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran reports a 4.41% November 1 trailing-twelve-month adjusted-payout implied ERP; see [Damodaran, Implied ERP update, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

\[
r=0.0498+0.0441=\mathbf{0.0939}
\]

Other rechecked constants:

- Diluted shares: **237.900 million**
- Excess assets: **$226.451 million**
- Invested capital: **$25,767.220 million**
- Conventional debt: **$4,297.251 million**
- \(L=4,297.251/25,767.220=\mathbf{16.677201\%}\)

### Arithmetic and schedule tests

- Every owner-cash bridge reproduced with maximum residual **$0.000000**.
- Every invested-capital roll-forward reproduced with maximum residual **$0.000000**.
- Discount factors use repeated decimal multiplication.
- Terminal value is P11 owner cash divided by \(r-g\), discounted ten periods.
- All original operating-outcome values reproduced to substantially less than one cent.
- O5 reproduced at an unfloored value of **−$7.685249 per share** from the $2.0 billion P1 contribution; the common-equity floor correctly reports **$0.00**.
- P1 revenue, margin, capex, D&A, and tax comparisons were reproduced. The previously disclosed guidance and run-rate deviations remain supported. R1 is the only additional P1 economic correction.
- Ordinary impairment charges remain represented inside forecast gross margins. The partition-test impairment amounts are not added again, consistent with Lennar’s statement that inventory valuation adjustments enter Homebuilding costs and expenses; see [Q3 FY2026 Form 10-Q, Note 4 pp. 23–25](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

## Corrected schedules

Only corporate G&A, attributable net income, EBIT, pretax income, tax, and owner cash change. Revenue, D&A, capex, working capital, other reinvestment, net borrowing, debt, and invested capital retain their model-stage amounts.

| ID | Corrected G&A ratios, P1→P10 | Corrected net income, P1→P10 | Corrected owner cash, P1→P10 | Terminal NI / owner cash |
|---|---|---|---|---:|
| O1 | 1.80, 1.70, 1.60, then 1.50% | 1,678.4; 1,992.4; 2,365.2; 2,669.8; 2,952.1; 3,128.1; 3,284.9; 3,439.8; 3,586.3; 3,725.4 | 1,616.6; 2,292.4; 2,521.1; 2,775.2; 3,017.3; 2,546.9; 3,011.1; 3,090.5; 3,222.5; 3,746.3 | 3,823.3 / 2,924.0 |
| O2 | 1.80, 1.80, 1.75, 1.70, 1.65, 1.60, 1.55, then 1.50% | 1,408.6; 1,300.2; 1,307.2; 1,427.9; 1,530.1; 1,644.9; 1,737.0; 1,843.9; 1,946.6; 2,032.9 | 1,569.4; 1,579.9; 1,594.2; 1,293.9; 1,210.4; 1,232.8; 1,255.8; 1,304.1; 1,345.4; 1,366.9 | 2,083.1 / 1,485.3 |
| O3 | 1.80, 2.10, 2.10, 2.00, 1.90, 1.80, 1.70, 1.60, 1.55, 1.50% | 630.4; 79.0; 46.1; 424.1; 755.1; 1,044.6; 1,279.1; 1,487.5; 1,661.4; 1,787.6 | 2,204.9; 2,905.4; 863.3; (517.6); (288.7); 115.8; 453.5; 759.6; 865.7; 1,040.2 | 1,830.5 / 1,275.2 |
| O4 | 1.80, 2.00, 2.00, 1.90, 1.80, 1.70, 1.60, 1.55, then 1.50% | 420.6; (125.2); 75.0; 481.8; 865.5; 1,211.6; 1,491.0; 1,735.9; 1,930.6; 2,090.4 | (798.2); (127.3); (334.6); (552.6); (33.1); 315.8; 807.6; 1,026.6; 1,142.2; 1,580.1 | 2,144.5 / 1,444.3 |

### Corrected valuation components

| Outcome | Explicit-period PV | Terminal PV | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 16,748.124 | 17,297.672 | 226.451 | 34,272.247 | **$144.06** |
| O2 | 8,831.777 | 8,786.660 | 226.451 | 17,844.887 | **75.01** |
| O3 | 6,047.404 | 7,543.842 | 226.451 | 13,817.697 | **58.08** |
| O4 | 770.546 | 8,544.198 | 226.451 | 9,541.196 | **40.11** |
| O5 | — | — | consumed in failure | floored at zero | **0.00** |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | Corporate G&A was fixed at 1.5% although FY2025, 9M26 and Q3 FY2026 were 1.8625%, 1.9096% and 1.7137%. Start at the filed run rate and fade by outcome. | Confirmed | Yes | O1 −$0.52; O2 −$0.98; O3 −$1.63; O4 −$1.52; O5 $0; weighted −$1.00, estimates |
| R2 | Calculation error | The published pre-fade sensitivity changed only P11 ratios rather than holding P5 ratios through P6–P11. Recompute the entire fade-period sensitivity. | Confirmed | Yes | Base O1–O5 and weighted values $0.00. Sensitivity correction: O1 +$45.08; O2 −$1.08; O3 −$3.97; O4 +$6.85; O5 $0; weighted +$10.38, exact to cent |
| R3 | Assumption | O1’s 44%→41% P10 working-capital-ratio drop creates a $696m release needed for P10 qualification; no filed target supports 41%. A 44% alternative fails the P10 borrowing test, but evidence does not show 41% impossible inside O1. | Unresolved | No | O1 −$2.52 and weighted −$0.63 estimates if substituted; O2–O5 $0. Not included in corrected value |
| R4 | Assumption | The embedded-interest proxy uses interest incurred, while filed gross margin contains interest recognized from inventory. Five-year recognized proxy is 0.769312% versus 0.808410%; timing evidence is insufficient to replace it. | Partly confirmed | No | O1 −$0.54; O2 −$0.47; O3 −$0.41; O4 −$0.46; O5 $0; weighted −$0.47 estimates if substituted. Not included |
| R5 | Assumption | Challenge that moat classifications supported unjustified terminal excess returns. All terminal new-capital returns are at or below 9.39%, and classifications remain outcome-dependent or time-boxed. | Rejected | No | O1–O5 and weighted $0.00 |
| R6 | Assumption | Challenge that outcomes overlap or omit futures. Ordered O5/O4/O3/O1 testing plus O2 residual remains mutually exclusive and exhaustive; schedules still meet their assigned tests. | Rejected | No | O1–O5 and weighted $0.00 |

## Workings

| Outcome | Modeled value | Independent recomputed value |
|---|---:|---:|
| O1 Scale Flywheel | $144.58 | $144.58 |
| O2 Land-Light Continuity | 75.99 | 75.99 |
| O3 Demand Reset | 59.71 | 59.71 |
| O4 Architecture Reset | 41.62 | 41.62 |
| O5 Financial Failure | 0.00 | 0.00 |
| **Probability-weighted** | **86.30** | **86.30** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scale Flywheel | 25% | **$144.06** |
| O2 | Land-Light Continuity | 47% | **75.01** |
| O3 | Demand Reset | 20% | **58.08** |
| O4 | Architecture Reset | 6% | **40.11** |
| O5 | Financial Failure | 2% | **0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$85.29** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 25% → 25% | $144.58 → **$144.06** |
| R1 | O2 | 47% → 47% | $75.99 → **$75.01** |
| R1 | O3 | 20% → 20% | $59.71 → **$58.08** |
| R1 | O4 | 6% → 6% | $41.62 → **$40.11** |
| R1 | O5 | 2% → 2% | $0.00 → **$0.00** |
| R1 | Weighted | 100% → 100% | $86.30 → **$85.29** |
| R2 | O1 | 25% → 25% | Base $144.06 → $144.06; corrected P5 sensitivity **$141.38** |
| R2 | O2 | 47% → 47% | Base $75.01 → $75.01; corrected P5 sensitivity **$68.49** |
| R2 | O3 | 20% → 20% | Base $58.08 → $58.08; corrected P5 sensitivity **$36.72** |
| R2 | O4 | 6% → 6% | Base $40.11 → $40.11; corrected P5 sensitivity **$2.80** |