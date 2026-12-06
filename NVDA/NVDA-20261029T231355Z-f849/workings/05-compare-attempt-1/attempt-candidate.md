# NVDA compare stage

The probability-weighted value decreases from **$160.85 to $158.28 per share**. The only applied change is a 2-point probability transfer from O1 to O2 based on new primary evidence of customers deploying NVIDIA and competing systems simultaneously.

The full report is saved in [compare.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NVDA-20261029T231355Z-f849/compare.md), with calculations in [compare-calcs.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NVDA-20261029T231355Z-f849/compare-calcs.ps1).

Meta expanded Vera Rubin, Vera CPU, Spectrum-X and BlueField deployments while AMD disclosed that its systems already run Meta workloads. Oracle likewise announced multi-gigawatt Vera Rubin deployment while adding Google TPU availability. This supports O2’s coexistence mechanism, but not O3’s broad-portability and pricing-loss tests. [NVIDIA/Meta](https://nvidianews.nvidia.com/news/nvidia-and-meta-to-expand-collaboration-on-muse-and-muse-family-of-models-amid-robust-growth), [AMD/Meta](https://ir.amd.com/news-events/press-releases/detail/1302/amd-and-meta-advance-strategic-partnership-to-power-metas-superintelligence-infrastructure), [NVIDIA/Oracle](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-and-Oracle-Expand-NVIDIA-Vera-Rubin-to-Multi-Gigawatt-Scale-and-Bring-NVIDIA-Vera-CPU-to-Oracle-Cloud-Infrastructure/default.aspx), [Google Cloud/Oracle](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure).

## Consensus earnings comparison

October 29 consensus was re-cut onto the model’s periods:

```text
P1 ≈ Q4 FY2027 + 75% of FY2028
P2 ≈ 25% of FY2028 + 75% of FY2029
```

Consensus EPS is Street basis, not GAAP. Therefore, the closest model comparison adds back after-tax SBC; it is still only an adjusted proxy. [Tenet consensus tables](https://tenetinvesting.com/stock/NVDA/analyst).

| Outcome | P1 GAAP NI / EPS | P1 adjusted NI / EPS | Gap to consensus NI | P2 GAAP NI / EPS | P2 adjusted NI / EPS | Gap to consensus NI |
|---|---:|---:|---:|---:|---:|---:|
| Consensus proxy | — | 351,527 / **$14.50** | — | — | 469,700 / **$19.38** | — |
| O1 Platform Compounding | 317,743 / $13.11 | 328,881 / **$13.57** | **-6.4%** | 424,149 / $17.50 | 437,761 / **$18.06** | **-6.8%** |
| O2 Workload Bifurcation | 287,365 / $11.85 | 298,246 / **$12.30** | -15.2% | 318,551 / $13.14 | 330,893 / **$13.65** | -29.6% |
| O3 Open Compute | 239,474 / $9.88 | 249,434 / **$10.29** | -29.0% | 196,121 / $8.09 | 206,417 / **$8.51** | -56.1% |
| O4 Demand Retrenchment | 204,946 / $8.45 | 214,491 / **$8.85** | -39.0% | 44,424 / $1.83 | 52,558 / **$2.17** | -88.8% |

O1 is approximately 6%-7% below the aligned consensus path. The other outcomes are lower by design because consensus is not a distribution over competitive substitution and demand failure. Exact GAAP consensus on the run’s dates is unavailable, so no schedule is changed.

## Probability correction

```text
Before = 0.37($278.436136) + 0.31($150.053498)
       + 0.16($49.197829) + 0.15($22.907427)
       = $160.845722

After  = 0.35($278.436136) + 0.33($150.053498)
       + 0.16($49.197829) + 0.15($22.907427)
       = $158.278069

Effect = 0.02 × ($150.053498 - $278.436136)
       = -$2.567653 per share
```

The ordered partition remains exhaustive and exclusive. Multi-platform coexistence maps to O2 unless broad portability and pricing loss satisfy O3; O4 and O5 retain priority for demand failure and restructuring.

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied |
|---|---|---|---|---:|---|
| NVIDIA/Meta, AMD/Meta, NVIDIA/Oracle (**primary**) | Earlier analysis understated the speed of simultaneous NVIDIA and rival/custom-system deployment | **Adopt:** O1 37%→35%; O2 31%→33% | Current customer and cloud deployment announcements cited above | Weighted **-$2.57** | **Yes** |
| Morningstar, September 3 (**professional research**) | $310 deterministic fair value, wide moat, strong FY2027-28 demand and long-run 70%-plus gross margin | **Reject as a correction:** near-term demand is supported, but a single high-growth path and indefinite margins are not | Management guides FY2028 growth and near-term 72%-73% margins, not perpetual 70%-plus margins. [Morningstar report](https://www.morningstar.com/stocks/after-earnings-is-nvidia-stock-buy-sell-or-fairly-valued-7) | Headline difference **+$151.72**, not attributable to one supported input | No |
| October 29 consensus (**aggregator**) | P1/P2 Street earnings exceed all modeled outcomes | **Unresolved diagnostic:** exact GAAP reconciliation is unavailable | 20-42 contributors depending on period and metric | No defensible DCF effect without adopting the whole consensus path | No |
| S&P Visible Alpha (**professional consensus research**) | Pre-Q2 consensus expected 44% FY2028 growth versus management’s approximately 70% | **Reject stale input:** primary guidance superseded it | [S&P Visible Alpha, September 4](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/09/nvidia-postq-growth-outlook-resets-expectations-well-above-preq-consensus) | Already reflected; $0 incremental | No |
| Krause Fund (**student research**) | $206.92 DCF using 12.67% WACC, nine years, 279.2% continuing ROIC and 24.3b shares | **Reject as factual comparator; retain as method diagnostic** | Predates June debt issuance, Q1/Q2 and FY2028 guidance; reports only $5b debt. [Krause Fund report, pp. 1-8](https://students.tippie.uiowa.edu/sites/students.tippie.uiowa.edu/files/2026-04/s26-NVIDIA-Corp.pdf) | Headline difference **+$48.64** | No |
| Reddit five-year DCF (**forum/blog**) | Approximately $213 using 10%, five years and 3% terminal growth | **Reject:** incomplete FCFF model and unaudited reinvestment | [Author-stated method](https://www.reddit.com/r/NvidiaStock/comments/1v8tubb/nvda_investment_thesis_current_valuation_fair/) | Headline difference **+$54.72** | No |
| Morningstar moat framework (**professional methodology**) | Wide moat implies advantages beyond 20 years | **Reject as a conflict:** this model instead assigns explicit probabilities to moat erosion | [Morningstar moat definition](https://www.morningstar.com/investing-definitions/economic-moat) | Not separately recomputable without Morningstar’s return fade and probabilities | No |

## Topics

| Topic | Mapped outcome | Evidence status | Effect if adopted |
|---|---|---|---|
| FY2028 growth approximately 70%, supply constrained | O1; conditions O2/O3 | Already weighed in NVIDIA guidance | Already reflected in P1/P2 |
| Meta expanded NVIDIA deployment | O1/O2 | **New primary evidence** | Raises O2 jointly with heterogeneous deployment |
| AMD systems running Meta workloads | O2; O3 if portability broadens | **New primary evidence** | Raises O2; O3 still requires broad share/pricing loss |
| Oracle Rubin deployment plus TPU availability | O2 | **New primary evidence** | Raises coexistence probability |
| Proposed $3b NVIDIA investment in Meta | O4 condition; O1/O2 demand support | Missing previously; announced but not closed | Adds financing/reinvestment exposure; no cash correction yet |
| Supply-chain expansion and reservation advances | O1/O2 execution; O4 commitment risk | Under-argued | Supports delivery but reinforces other-reinvestment uncertainty |
| Morningstar’s flat FY2032 year | O1 if temporary; O4 if broad and persistent | Outside judgment; absent from O1 representative path | Would reduce one explicit-year cash flow, not create a new outcome |
| $1.3t hyperscaler capex and cloud backlog | O1/O2 | Already weighed | Supports demand; customer self-supply supports O2 |
| Custom ASICs and portable software | O2/O3 | Already weighed | O2 until CUDA captivity ends broadly |
| Customer financing and guarantees | O4/O5 | Already weighed | Raises credit, commitment and owner-funding risk |
| Rubin and memory-cost pressure | All operating outcomes | Already weighed | Near-term margin pressure already modeled |
| China export restrictions | O1-O3 condition | Already weighed | Reduces demand and can accelerate rival ecosystems |
| Hugging Face/open-model strategy | O1/O3 | Already weighed | O1 if CUDA-centered; O3 if hardware-neutral |
| Enterprise, sovereign, physical and agentic AI | O1/O2 | Already weighed; new Oracle/Meta evidence adds breadth | Supports non-hyperscaler demand |
| Per-GPU agent software/OpenShell pricing | O1 upside | Missing and unproven; no signed recurring revenue | Could raise software mix and owner margin |

## Bridge

Each row independently starts from **$158.2781**. Effects are diagnostics, not sequential and not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Krause Fund | Discount rate 9.18%→12.67% | **-$54.62** → $103.66 | Exact FCFF-to-FCFE rate conversion |
| Krause Fund | Explicit horizon 10→9 years | **+$2.80** → $161.08 | Outside annual cash-flow spreadsheet |
| Krause Fund | Terminal RONIC set to 279.2% | **+$11.74** → $170.02 | Outside reinvestment components |
| Krause Fund | Shares 24.242b→24.300b | **-$0.38** → $157.90 | None |
| Morningstar $310 | Wide-moat life beyond 20 years | No isolated change: O1/O2 already extend structural CUDA barriers beyond P10 | Discount rate, horizon, terminal RONIC, reinvestment and probability treatment |
| Morningstar $310 | Maintain 70%-plus gross margin | Positive direction | Exact annual margin, opex and reinvestment path |
| Reddit ~$213 | Discount rate 9.18%→10.00% | **-$17.58** → $140.70 | FCFF-to-FCFE conversion |
| Reddit ~$213 | Explicit horizon 10→5 years | **+$10.36** → $168.64 | Outside segment and reinvestment schedule |
| Reddit ~$213 | Terminal growth 3.0% in every outcome | **+$2.37** → $160.65 | Terminal RONIC |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Compounding | **35%** | **$278.44** |
| O2 | Workload Bifurcation | **33%** | **$150.05** |
| O3 | Open Compute | 16% | **$49.20** |
| O4 | Demand Retrenchment | 15% | **$22.91** |
| O5 | Corporate Restructuring | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$158.28** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| New primary evidence shows major customers and clouds expanding NVIDIA and rival/custom systems simultaneously | O1 | **37% → 35%** | $278.44 → **$278.44** |
| Same evidence strengthens workload coexistence without satisfying O3 portability tests | O2 | **31% → 33%** | $150.05 → **$150.05** |
| No adopted discrepancy | O3 | 16% → 16% | $49.20 → **$49.20** |
| No adopted discrepancy | O4 | 15% → 15% | $22.91 → **$22.91** |
| No adopted discrepancy | O5 | 1% → 1% | $0.00 → **$0.00** |