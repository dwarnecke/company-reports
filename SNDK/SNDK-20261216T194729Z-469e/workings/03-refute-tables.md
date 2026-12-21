# Refute tables

## Futures

| Angle | Story | Evidence | Outcome |
|---|---|---|---|
| Trend | Datacenter becomes the largest business and new fab and node output restores a regular price cycle. | Kioxia Integrated Report 2026 p. 35 and August 27 joint investment release. | A, with qualification bottlenecks in B |
| Downside | Low-cost bonded bits and less storage per request eliminate the premium. | YMTC PE501 and NVIDIA TensorRT-LLM compression docs. | C |
| Attacker | Qualified Samsung, Solidigm or YMTC drives take premium sockets. | Samsung July 8 PM1763 release and YMTC PE501 spec. | Conditions C and A |
| Break | Sandisk loses economic allocation or a severe Japan interruption overwhelms liquidity. | Sandisk FY27 Q1 10-Q Note 10 and Kioxia April 21 facility report. | E, F for default |
| Upside | Qualified supply remains expensive or HBF wins accelerator sockets at scale. | Sandisk 2026 Investor Day HBF roadmap and the open August 3 OCP specification. | B, D |
| Other | Compression and recomputation offset capacity per workload, or consolidation transfers wafer control. | NVIDIA TensorRT-LLM docs, MiniMax MFlashKV implementation and Sandisk FY26 10-K Item 1A JV change-of-control. | Demand condition in A/C, no evidenced deal |

## Findings

| ID | Type | Finding | Disposition | Weighted effect |
|---|---|---|---|---:|
| F1 | Assumption | Use the actual Nanya statutory lock-up clock from share delivery. Sandisk Q3 FY26 10-Q Note 16 and FY26 10-K Note 11. | Confirmed | +0.07 |
| F2 | Assumption | Reprice Nanya from the stale October carrying mark to the December 16 observable quote. TWSE 2408 and CBC Dec 16. | Confirmed | -0.55 |
| F3 | Assumption | Include the signed undrawn revolver fee in the stub and through maturity. FY27 Q1 10-Q Note 8. | Confirmed | -0.01 |
| F4 | Calculation error | FY25 invested capital excluded $20m of funded current debt. FY26 10-K Note 8. | Confirmed | 0.00 |
| F5 | Assumption | Model evidence omitted the December disclosure on contracted floors, which supports tightening description without replacing the trough. UBS CFO Q&A Dec 2 and Barclays Dec 10. | Partly confirmed | 0.00 |
| F6 | Assumption | Current qualification and supply rights do not support terminal excess returns. Sandisk Note 10 and Samsung PM1763. | Rejected as proposed | 0.00 |
| F7 | Assumption | Substitution or consolidation does not currently establish a distinct missing company outcome. NVIDIA docs and FY26 10-K Item 1A. | Rejected | 0.00 |
| F8 | Outside discrepancy | Morningstar full sell-side-style analyst DCF has a longer and lower terminal contribution, different WACC and a conflicting displayed share bridge. | Rejected | 0.00 |
| F9 | Outside discrepancy | Argus named analyst research's $1.21bn debt is unsupported as funded debt in the FY27 Q1 balance sheet and Note 8. | Rejected | 0.00 |
| F10 | Outside discrepancy | Argus named analyst research's $200 split-adjusted 12-month target and ~$625 DCF use different methods or unpublished parameters. | Rejected | 0.00 |
| F11 | Outside discrepancy | VertexUno transparent independent publication uses a 5% rate, 20x terminal cash and a different SBC and cash policy. | Rejected | 0.00 |
| F12 | Outside discrepancy | MarketScreener data aggregator's rebased NI is materially higher in both periods, with incomplete contributor and earnings adjustments. | Rejected | 0.00 |
| F13 | Outside discrepancy | MarketScreener's narrow reported-style capex series differs from modeled funded economic outlays. | Rejected | 0.00 |

## Workings

| Outcome | Original modeled value | Independently recomputed before corrections |
|---|---:|---:|
| A | 126.95 | 126.95 |
| B | 222.32 | 222.32 |
| C | 65.38 | 65.38 |
| D | 168.35 | 168.35 |
| E | 80.16 | 80.16 |
| F | 0.00 | 0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener, rebased | 54.968 | 36.566 | 30.89 |
| P1 | Probability-weighted model | 40.916 | 25.059 | 21.17 |
| P1 | A, Capacity Catches Up | 40.868 | 25.031 | 21.14 |
| P2 | MarketScreener, rebased with FY29 Q2 estimated | 60.988 | 36.416 | 30.76 |
| P2 | Probability-weighted model | 28.390 | 12.345 | 10.43 |
| P2 | A, Capacity Catches Up | 28.152 | 12.358 | 10.44 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +11.534 | Not computable | +8.636 | Not computable separately, remaining basis plus margin +2.898 |
| P2 | +24.057 | Not computable | +14.414 | Not computable separately, remaining basis plus margin +9.643 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 141.85 | 114.14 | 126.46 | 160.09 |
| B | 252.87 | 197.18 | 221.84 | 274.79 |
| C | 71.99 | 59.18 | 64.89 | 81.34 |
| D | 191.20 | 149.29 | 167.86 | 192.82 |
| E | 85.28 | 74.96 | 79.67 | 73.50 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Capacity Catches Up | 0.50 | 126.46 |
| B | Scarce Qualified Capacity | 0.20 | 221.84 |
| C | Low Cost Supply | 0.15 | 64.89 |
| D | Inference Flash Adoption | 0.10 | 167.86 |
| E | Wafer Access Erodes | 0.04 | 79.67 |
| F | Creditor Restructuring | 0.01 | 0.00 |

Weighted fair value $137.30.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.50 → 0.50 | 126.95 → 127.02 |
| F1 | B | 0.20 → 0.20 | 222.32 → 222.40 |
| F1 | C | 0.15 → 0.15 | 65.38 → 65.46 |
| F1 | D | 0.10 → 0.10 | 168.35 → 168.43 |
| F1 | E | 0.04 → 0.04 | 80.16 → 80.23 |
| F2 | A | 0.50 → 0.50 | 127.02 → 126.47 |
| F2 | B | 0.20 → 0.20 | 222.40 → 221.84 |
| F2 | C | 0.15 → 0.15 | 65.46 → 64.90 |
| F2 | D | 0.10 → 0.10 | 168.43 → 167.87 |
| F2 | E | 0.04 → 0.04 | 80.23 → 79.68 |
| F3 | A | 0.50 → 0.50 | 126.47 → 126.46 |
| F3 | B | 0.20 → 0.20 | 221.84 → 221.84 |
| F3 | C | 0.15 → 0.15 | 64.90 → 64.89 |
| F3 | D | 0.10 → 0.10 | 167.87 → 167.86 |
| F3 | E | 0.04 → 0.04 | 79.68 → 79.67 |

