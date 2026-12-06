No outside discrepancy warranted a model change. AVGO’s corrected probability-weighted scenario value remains **$193.17 per share** as of **2026-10-29**.

The complete evidence record is in [compare.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AVGO-20261029T231355Z-b284/compare.md), with reproducible decimal calculations in [compare_check.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AVGO-20261029T231355Z-b284/compare_check.ps1).

All linked sources were retrieved **2026-10-29 18:51 CDT**. Outside ratings, market quotes and price targets did not enter the DCF, and no reverse DCF was run.

## Main findings

Current GAAP consensus is materially above the probability-weighted model:

| Period | Metric | Model | GAAP consensus | Difference |
|---|---|---:|---:|---:|
| P1, ending 2027-10-29 | Revenue | $149.495B | $174.227B | −14.20% |
|  | Net income | $58.442B | $79.156B | −26.17% |
|  | EPS | $11.94 | $16.50 | −27.64% |
| P2, ending 2028-10-29 | Revenue | $214.673B | $272.365B | −21.18% |
|  | Net income | $81.783B | $134.356B | −39.13% |
|  | EPS | $16.71 | $27.10 | −38.34% |

Consensus comes from MarketScreener’s [Projected Income Statement, Annual table](https://ca.marketscreener.com/quote/stock/BROADCOM-INC-42668543/finances/). Its fiscal-November labels differ from the model’s period ends by only days. These are the best available matching GAAP figures, although net income and EPS can reflect different analyst panels and therefore do not imply a reliable consensus share count.

The gap does not establish a model error. O1/O2 P2 revenue is $286.2B/$280.2B—near the $272.365B consensus—whereas the weighted result includes O3–O7. The outside consensus therefore resembles a success-path forecast, not an unconditional outcome distribution.

Tenet’s [consensus tables](https://tenetinvesting.com/stock/AVGO/analyst) publish higher FY2027/FY2028 EPS of $19.32/$30.63, but explicitly label estimates as “Street basis” rather than GAAP. Analysts’ SBC, amortization, restructuring and tax adjustments are unavailable, so those figures cannot be matched reliably. SBC remains expensed and is not added back to owner cash.

Broadcom’s primary evidence remains consistent with the model’s branching structure:

- The [Q3 FY2026 release](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial) reports $29.591B revenue, $13.088B GAAP net income, $2.68 GAAP EPS and $34.8B Q4 guidance.
- The [Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), MD&A and customer-concentration disclosures, reports approximately 55% of revenue from the top five end customers and warns about deployment timing and demand concentration.
- The [OpenAI Jalapeño announcement](https://investors.broadcom.com/node/64506/pdf) and [Meta agreement](https://investors.broadcom.com/news-releases/news-release-details/broadcom-announces-extended-partnership-meta-deploy-technology) support multigeneration upside, but do not yet satisfy the partition’s successor tests beyond P5.
- The [$63B Anthropic financing announcement](https://investors.broadcom.com/news-releases/news-release-details/bank-america-blackstone-citi-and-morgan-stanley-announce) remains two-sided: financing supports deployment, while Broadcom’s residual-value support preserves O4/O6 risk.

New VMware evidence also runs in both directions. Tesco’s [company-authored job listing](https://in.linkedin.com/jobs/view/head-of-software-engineering-edge-platform-at-tesco-bengaluru-4478850130) explicitly assigns a VMware-to-Proxmox edge migration. Conversely, Broadcom’s [NTT DOCOMO announcement](https://investors.broadcom.com/news-releases/news-release-details/broadcom-advance-ntt-docomos-private-cloud-vmware-cloud) discloses a ten-year VCF agreement. Neither source quantifies contract revenue or portfolio-wide churn, so neither supports a cash-flow or probability change.

The corrected partition therefore remains exhaustive: restructuring is tested first, then a financing/deployment break, then AI durability and software fracture; the residual non-durable-AI/no-fracture branch is separated between finite contract harvest and Broadcom-specific silicon displacement.

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied |
|---|---|---|---|---|---|
| Morningstar, 2025-12-12 (high-quality independent research; stale) | $480 fair value versus $193.17; FCFF/WACC and 20-year framework | **Reject as an input; diagnostic only** | [Report](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0000KU35_20251211_RT.pdf), pp. 6, 14–15 | Raw outside-value gap +$286.83, not a model effect | No |
| MarketScreener current GAAP consensus (aggregator) | P1/P2 GAAP earnings materially exceed weighted model | **Reject as distribution replacement** | Projected Income Statement, annual revenue/net-income/EPS rows | Direction up; no isolated DCF effect because full operating paths would change | No |
| Tenet current Street consensus (aggregator) | Adjusted EPS and net income exceed both GAAP series | **Unresolved on matching basis** | “Coverage, and the gap to the filing” states Street estimates are not GAAP | Direction likely up; amount not comparable | No |
| iFAST/FSM, 2026-06-04 (analyst-reviewed, AI-assisted) | FY2028 revenue is below the model while net income is almost equal | **Reject** | [Forecast table](https://fsm.global/sg/article/rcms376860), Table 6 | P1 direction up; P2 revenue down and NI nearly flat | No |
| BusinessQuant (low-quality aggregator) | Q4 revenue consensus $36.45B versus company guidance $34.8B | **Reject** | [Q4 estimates table](https://businessquant.com/stocks/avgo/estimates/) and Broadcom outlook | $1.65B revenue difference; direction up | No |
| Morningstar discount/share assumptions | 9.0% cost of equity and 4.863B shares versus 9.18% and 4.894629865B | **Reject; stale conventions** | Report p. 15 | Rate alone +$5.07; shares alone +$1.26 | No |
| Morningstar 20-year profitability/50% Stage II RONIC | Generalized wide-moat path versus outcome-specific returns | **Unresolved** | Report pp. 6 and 15; Research moat classification | Horizon alone $0.00; isolated terminal RONIC change −$0.56 | No |

## Topics

| Topic | Mapped outcome | Evidence status | Effect if adopted |
|---|---|---|---|
| FY2027/FY2028 AI trajectory and high consensus | O1/O2; near-term O3 | Already weighed; consensus adds no primary fact | Treating it as certain would raise value but improperly suppress O3–O7 |
| OpenAI and Meta multigeneration deployments | O1/O2; supports O3 | Primary milestones confirmed | Successor production beyond P5 would raise O1/O2 probability |
| Anthropic financing and residual support | O4/O6; conditions O1/O3 | Already weighed symmetrically | Financing supports delivery; residual exposure supports downside |
| Ethernet, optics and OCP products | O1/O2/O3 | New products confirmed, customer volume absent | Adoption would raise networking attachment and margins |
| Rival silicon, multi-sourcing and insourcing | O3/O7/O5 | Already weighed; created O7 in Refute | Further design-loss evidence shifts weight toward O7/O5 |
| Tesco VMware migration | O2/O5 if fracture test passes | Named customer was missing; now added | Material measured revenue loss would raise fracture probabilities |
| NTT DOCOMO ten-year VCF agreement | O1/O3 | New named retention evidence | Disclosed economics could strengthen software retention |
| VMware migration surveys | O2/O5 | Under-argued, but sponsored and intention-based | Completed portfolio churn—not consideration—would affect probabilities |
| VCF private AI | O1/O3 | [Product availability](https://investors.broadcom.com/news-releases/news-release-details/vmware-cloud-foundation-brings-leading-ai-models-private-ai) confirmed; adoption absent | Signed revenue-bearing deployments could strengthen software growth |
| Regulation and licensing litigation | O2/O5 | Already weighed | Final remedy or measured churn would raise fracture probabilities |
| Customer concentration and deployment timing | O3/O4/O7 | Already weighed in 10-Q | Delay/default maps to O4; design loss to O7; finite completion to O3 |
| Non-AI wireless/Apple | All non-distress outcomes | Already weighed | A sourced renewal or loss changes non-AI revenue inside each outcome |
| Management succession | All outcomes | No evidence of disruption | Only sourced execution failure would change the distribution |

## Bridge

Each line changes one convention from $193.168354; effects are separate and not additive.

| Outside method | Convention changed, one at a time | Diagnostic value | Per-share effect | Not recomputable |
|---|---|---:|---:|---|
| Morningstar December 2025 | Equity rate 9.18% → 9.0% | $198.24 | **+$5.07** | Its 8.9% WACC cannot discount after-interest owner cash without rebuilding FCFF and debt treatment |
| Morningstar December 2025 | Explicit horizon P10 → P20 with unchanged steady-state economics | $193.17 | **$0.00** | Actual P11–P20 segment paths are undisclosed |
| Morningstar December 2025 | Force non-distress terminal RONIC to 50%, retaining each outcome’s `g` | $192.61 | **−$0.56** | Only a proxy for its 10% Stage II growth/20% investment convention |
| Morningstar December 2025 | Shares 4.894629865B → 4.863B | $194.42 | **+$1.26** | Arithmetic is reproducible, but the count is stale |
| Morningstar December 2025 | Company-wide 20-year moat claim | — | — | No outcome-specific fade is disclosed, and primary evidence does not justify inventing one |

Outcome table: ID | Name | Probability | Per-share value

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Leader | 0.30 | **$366.67** |
| O2 | Silicon Leader | 0.10 | **$272.92** |
| O3 | Contract Harvest | 0.25 | **$142.08** |
| O7 | Silicon Displacement | 0.07 | **$62.78** |
| O4 | Funding Break | 0.13 | **$87.70** |
| O5 | Dual Erosion | 0.11 | **$41.46** |
| O6 | Restructuring Event | 0.04 | **$0.00** |
|  | **Probability-weighted scenario value** | **1.00** | **$193.17** |

Change log: Finding | ID | Probability before -> after | Value before -> after

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| No outside discrepancy supported a correction under the primary-evidence rule | All | **Unchanged** | **Unchanged; weighted value remains $193.17** |