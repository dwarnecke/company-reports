# Refute tables

## Futures

| Angle | Story | Evidence | Coverage |
|---|---|---|---|
| Trend | Systems and acquired revenue keep climbing, but concentrated orders and expensive engineering absorb investor cash. | IonQ Q3 2026 Form 10-Q, statements, Notes 16 and 22. | A and B through buildout, C if use stays in research. |
| Downside | Production use fails, and continued fleet spending and acquisitions drain liquidity before a creditor-led recapitalization. | IonQ Q3 Form 10-Q, Liquidity and Capital Resources, Notes 13 and 23. | C with prompt cuts, E on funding failure. |
| Attacker | A classical HPC vendor makes a competing quantum machine the default in its workflow. | MIT and Google December 9 announcement and IBM November 16 Slurm integration. | D if IonQ loses flagship buying, B if buyers route across suppliers. |
| Break | A government program stops work or a foundry customer qualifies a second supplier, leaving fixed costs. | SkyWater June 10-Q MD&A and Infineon supply terms. | A–D contract and utilization condition, E if it causes funding failure. |
| Upside | Independent workloads deliver repeat production purchases and direct electronic control cuts cost. | DARPA Stage C and UKRI December ProQure awards. | A. |
| Other | Security and timing sell without broad compute utility, or the foundry separates to preserve merchant demand. | NSA December 2 migration advisory, Honeywell/Aerospace development MOU, FTC transaction record, D-Wave extension. | Adjacent sales in A–D, merchant separation evidence insufficient. |

## Findings

| ID | Type | Finding | Disposition | Weighted effect |
|---|---|---|---|---:|
| F1 | Assumption | The resale prospectus supersedes the issued-share bridge and the December 4 Form 4 adds two documented CFO RSU grants. | Partly confirmed, applied | +$0.01 |
| F2 | Calculation error | Prior rounded components produce $6.0960, so the final weighted figure is calculated from the cent table as required in this stage. | Confirmed, applied | +$0.00 at final cent |
| F3 | Assumption | The DARPA, MIT, IBM, NSA and Honeywell evidence does not establish an independent sixth outcome. | Rejected | — |
| F4 | Assumption | SkyWater's stop-work history and IonQ's funding disclosures support existing risks but do not establish a probability error. | Rejected | — |
| F5 | Assumption | D-Wave's extension and open scheduling evidence do not justify removing an existing terminal premium or changing margins. | Rejected | — |
| F6 | Assumption | An additional dollar-for-dollar deduction for the Fab 25 noncash release cannot be established from IonQ's aggregate liability disclosures. | Rejected | — |
| F7 | Assumption | The Q3 filing, FY26 guidance, foundry revenue cycles and independent forecast do not establish a revenue-size, debt or fade error. | Rejected | — |
| F8 | Outside discrepancy | Penmark's explicit share estimate led to SEC support for Elisity conversion and retention claims omitted from the bridge. | Partly confirmed, applied | −$0.04 |
| F9 | Outside discrepancy | Penmark's explicit SBC schedule led to primary grant evidence for a higher C/D first-year expense. | Partly confirmed, applied | −$0.09 |
| F10 | Outside discrepancy | MarketScreener's aggregator loss and capex panels imply different economics without transparent line-level inputs; the filed cash classifications stand. | Rejected | — |
| F11 | Outside discrepancy | Penmark's valuation, Stock Analysis' S&P panel and publicly relayed BofA and Canaccord targets use different mechanics or lack a comparable basis. | Rejected | — |
| F12 | Outside discrepancy | Penmark and the relayed BofA report propose faster delivery or a larger market, while original management and agency disclosures do not support replacing the scenario quantities. | Rejected | — |

## Workings, consensus and final outcome values

The final message tables use 03-refute-original-values.csv for reconstruction, 03-refute-consensus.csv for periods 1 and 2, and 03-refute-recomputed-values.csv and 03-refute-recomputed-sensitivities.csv for corrected values, with 03-refute-verify.ps1 checking the calculations and JSON.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Trapped Ion Scale | 0.20 | 7.13 |
| B | Open Supplier Market | 0.20 | 6.23 |
| C | Research Plateau | 0.30 | 6.04 |
| D | Rival Stack Wins | 0.25 | 5.95 |
| E | Forced Restructuring | 0.05 | 0.00 |

Weighted sum of displayed outcomes 5.9715, displayed fair value 5.97.

| Finding | ID | Probability before to after | Per-share value before to after |
|---|---|---|---|
| F1 | A | 0.20 to 0.20 | 7.16 to 7.17 |
| F1 | B | 0.20 to 0.20 | 6.26 to 6.27 |
| F1 | C | 0.30 to 0.30 | 6.24 to 6.25 |
| F1 | D | 0.25 to 0.25 | 6.16 to 6.17 |
| F8 | A | 0.20 to 0.20 | 7.17 to 7.13 |
| F8 | B | 0.20 to 0.20 | 6.27 to 6.23 |
| F8 | C | 0.30 to 0.30 | 6.25 to 6.20 |
| F8 | D | 0.25 to 0.25 | 6.17 to 6.13 |
| F9 | C | 0.30 to 0.30 | 6.20 to 6.04 |
| F9 | D | 0.25 to 0.25 | 6.13 to 5.95 |

## Independent recomputation

| Outcome | Old model | Independent reconstruction |
|---|---:|---:|
| A | 7.1626 | 7.1626 |
| B | 6.2579 | 6.2579 |
| C | 6.2352 | 6.2352 |
| D | 6.1609 | 6.1609 |
| E | 0.0000 | 0.0000 |

## Consensus

USD millions except EPS. Comparison is to owner-basis normalized earnings; conditional model rows renormalize the 0.95 going-concern probability.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | MarketScreener, re-based | 870.62 | −1,377.26 | −2.62 |
| 1 | Going-concern weighted model | 905.88 | −735.66 | −1.40 |
| 1 | Most likely outcome C | 890.84 | −581.95 | −1.11 |
| 2 | MarketScreener, re-based | 1,128.70 | −1,355.11 | −2.58 |
| 2 | Going-concern weighted model | 1,022.10 | −518.98 | −0.99 |
| 2 | Most likely outcome C | 943.29 | −311.88 | −0.59 |

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | −795.31 | Not computable | +13.21 | Not computable; combined basis and margin −808.52 |
| 2 | −1,043.23 | Not computable | −61.30 | Not computable; combined basis and margin −981.93 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | 8.98 | 5.77 | 7.07 | 3.96 |
| B | 6.95 | 5.69 | 6.21 | 5.75 |
| C | 6.21 | 5.91 | 6.04 | 5.51 |
| D | 6.10 | 5.83 | 5.94 | 5.24 |
| E | 0.00 | 0.00 | 0.00 | 0.00 |

