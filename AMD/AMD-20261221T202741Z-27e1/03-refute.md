# AMD valuation refutation

**Probability-weighted fair value is $272.22 per AMD common share as of December 21, 2026, down $10.05 from the original model.** Most of the reduction comes from a distinct outcome in which customers deploy their first AMD systems and return to NVIDIA for follow-on orders while the merchant accelerator market remains healthy. Correcting the downturn cost response accounts for most of the remaining change.

Amounts are in U.S. dollars, in billions except per-share figures and where indicated. Filing and market observations are sourced, model inputs and probabilities are judgments, and calculations from either are derived. External sources were retrieved December 21, 2026.

## Challenge

Before searching, I wrote down how the valuation could fail in both directions. The largest downside stories combined merchant renewal losses, weaker rack economics, or correlated customer and funding losses. The largest upside stories combined broader independent adoption, cheaper inference that expands usage, or earlier release of capital tied up in customer deployments. I recorded the independent findings before reading outside investment views. [Pre-search futures](03-refute-futures-presearch.md), [Independent findings](03-refute-independent-findings.md)

### Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| Funded hyperscalers return to NVIDIA after taking their first AMD systems. | Initial AMD installations convert into paid renewals. | Oracle made Vera Rubin generally available after deploying Blackwell, and AWS and NVIDIA plan two million additional GPUs in 2027–28. [NVIDIA and Oracle, October 27, availability and scale](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-and-Oracle-Expand-NVIDIA-Vera-Rubin-to-Multi-Gigawatt-Scale-and-Bring-NVIDIA-Vera-CPU-to-Oracle-Cloud-Infrastructure/default.aspx), [AWS and NVIDIA, August 26, planned deliveries](https://investor.nvidia.com/news/press-release-details/2026/AWS-and-NVIDIA-to-Deliver-2-Million-Additional-GPUs-and-Next-Generation-Infrastructure-for-Agentic-and-Physical-AI/default.aspx) | F3 adds H |
| Rack shipments meet forecasts while profit per dollar of sales disappoints. | AMD retains enough of the hardware value to earn chip-design margins. | AMD’s CFO describes HBM and components as a structural gross-margin drag on GPUs relative to server CPUs. [AMD December 1 UBS conference, pp. 6–7](https://d1io3yog0oux5.cloudfront.net/_242e3bd476385fb3abbaf740fcb19111/amd/db/817/9249/webcast_transcript/AMD_UBS_Global_Technology_and_AI_Conference_.pdf#page=6) | Conditions A, C, E and H. F7 tests the claimed margin error. |
| A funded project stalls, leaving a receivable, stranded capacity and a guarantee claim. | Supply, customer credit and funding exposures unwind separately. | AMD discloses guarantees and leases intended for assignment. Anthropic ties further equity funding to actual deliveries and deployments. [AMD September 10-Q, Notes 8 and 10–12](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm), [Anthropic final prospectus, AMD Agreement, p. 172](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) | E for sector retrenchment, G for AMD insolvency. F8 tests incremental exposure. |
| Cheaper inference moves predictable workloads to purpose-built chips. | Merchant accelerator spending rises in proportion to inference usage. | AWS expanded its custom inference roadmap with Trainium3SR and Trainium4. Its own performance tests establish the direction, with uncertain economics across workloads. [Amazon December 1, Trainium product discussion](https://www.aboutamazon.com/news/aws/aws-trainium3sr-ai-inference-chip) | C |
| Portability removes x86 purchasing friction or makes AMD easier to adopt at independent clouds. | Current compatibility and deployment barriers persist. | AWS expanded Graviton5, while llm-d supports AMD, NVIDIA and custom accelerators through shared tooling. [Amazon December 1, Graviton5](https://www.aboutamazon.com/news/aws/aws-trainium3sr-ai-inference-chip), [llm-d documentation, supported accelerators](https://llm-d.ai/docs/dev) | D for x86 erosion, B for merchant adoption |
| Sales fall before engineering and procurement costs can adjust. | Operating expenses move promptly with shipments. | AMD’s 2023 engineering spending rose during a sales contraction. [AMD FY2023 10-K, Items 7–8](https://www.sec.gov/Archives/edgar/data/2488/000000248824000012/amd-20231230.htm) | F2, every going concern |
| A leading-node outage lasts longer than AMD can bridge, or qualified supply outside Taiwan arrives early. | Foundry and packaging substitution follow the modeled timetable. | TSMC’s announced Texas fab broadens possible supply. The announcement gives no qualification date for any current AMD frontier die and package together. [TSMC, Texas fab announcement, project description](https://pr.tsmc.com/english/news/3364) | F, with the qualification timing tested in F9 |
| Lower cost creates paid usage beyond the original AI labs, including on-device workloads. | The economics of current flagship cloud deployments bound demand. | Oak Ridge opened Lux to scientific users, and AMD demonstrated local DeepSeek inference on Ryzen. Neither source measures the size of repeat commercial demand. [AMD Lux release, deployment](https://ir.amd.com/news-events/press-releases/detail/1307/amd-powered-lux-supercomputer-opens-to-scientific-users-at-oak-ridge-becoming-first-ai-factory-for-does-genesis-mission), [AMD December 18 Ryzen test, test configuration](https://www.amd.com/en/blogs/2026/run-deepseek-v4-1-flash-ryzen-ai-max-pro-400-agentic-pcs.html) | B, with on-device adoption a condition |
| Lease assignments and realizable investments release cash earlier. | Strategic capital remains deployed. | The 10-Q allows assignment or sublease in some circumstances and reports sale restrictions on some equity holdings. Realizable proceeds and their timing are unreported. [AMD September 10-Q, Notes 8, 10 and 12](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) | Upside within A or B |

### What changed

**H — Merchant Stack Lock-In.** The new case takes 0.05 from A’s former 0.40. The first wave of anchor deliveries proceeds. Follow-on orders then migrate to NVIDIA as buyers reuse qualified software, deployment procedures and fleet support. NVIDIA’s production CUDA support for Rubin and multi-generation Oracle deployments make that mechanism credible. AMD’s operating systems at Meta and accelerator-agnostic serving tools argue against assigning it a larger weight on current evidence. H preserves healthy merchant demand, continued x86 compatibility and physical supply. Those conditions distinguish it from C, D, E and F. The 0.05 is a judgment about how often deployment friction wins against a functioning second source. [NVIDIA CUDA 13.5, production support](https://developer.nvidia.com/blog/nvidia-cuda-13-5-brings-nvidia-vera-rubin-ga-support/), [AMD and Meta October update, deployment status](https://ir.amd.com/news-events/press-releases/detail/1302/amd-and-meta-advance-strategic-partnership-to-power-metas-superintelligence-infrastructure), [llm-d, supported accelerators](https://llm-d.ai/docs/dev)

**Operating path and resolution.** AMD reduces capacity commitments and strategic funding where terms allow. Paid accelerator equivalents move from 1.59 million in FY2027 to 2.00 million in P2, 1.13 million in the P4 downturn and 1.51 million in P10. Realization falls from $27,200 to $20,400 per equivalent and accelerator gross margin falls from 48% to 42%. Continued EPYC and embedded sales support a profitable residual business. The rough P5 and P10 sizes are $80bn and $95bn. The model is 8.7% above both, with $69.6bn of P10 Data Center sales or about 5.6% of the same $1,250bn supplier-equivalent market used in A, including legacy and custom alternatives. By end-2030, H resolves if several first-generation anchors decline repeat AMD purchases while taking funded NVIDIA merchant capacity and AMD remains a niche option at independent clouds. Unit prices, the size of the lost follow-on business and 105 million shares of eventual customer-warrant vesting are judgments. The public agreements establish the milestone mechanism and initial commitments. [AMD OpenAI 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189d8k.htm), [AMD Meta 8-K, Items 1.01 and 3.02](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/amd-20260223.htm), [H driver inputs and rebuild](03-refute-rebuild.ps1)

**Forecast corrections.** P1 takes five days from the FY2026 guide and removes four days of FY2027 Q4. AMD’s fiscal years end December 26, 2026 and December 25, 2027. The warrant cash bridge also needs to put the incoming guide stub on the same basis as forecast hardware sales. The last filed cash-flow add-back of $1.179bn less $1.097bn of below-EBIT remeasurement implies $82m of noncash operating reduction. I use that as the Q4 proxy and add $4.5m to the five-day AI revenue stub. AMD had yet to disclose the Q4 amount. The explicit-period and terminal interest calculations now apply the 5.75% refinancing rate to fractional incremental debt. The original PowerShell integer overload converts, for example, $0.8bn to $1bn before multiplication. [AMD September 10-Q, cash flows and Notes 2, 3, 9 and 14](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm), [AMD Q3 earnings call, warrant discussion](https://d1io3yog0oux5.cloudfront.net/_260b459d4dc4564c03c1cd7f8653b1d6/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf#page=6)

**Downturn costs.** AMD’s FY2023 revenue fell from $23.601bn to $22.680bn while R&D excluding its own SBC rose from $4.308bn to $4.870bn. The comparison includes changes in business mix and investment priorities. It supports a one-year floor at prior-period engineering spending as a judgment during the modeled trough. A second year of the Taiwan outage allows a 10% reduction as AMD suspends programs. In F, revenue falls from $119.9bn in P2 to $52.8bn in P4 and operating margin moves from 24.3% to −9.8%. F also retains its later industry downturn. Every ordinary downturn clears the 3.6-point historical margin compression used in research. [AMD FY2023 10-K, Items 7–8 and SBC disclosure](https://www.sec.gov/Archives/edgar/data/2488/000000248824000012/amd-20231230.htm), [Research cycle table](01-research-cycles-method-moats.md)

### What held up

- **P1 scale.** Q3 sales of $13.377bn annualize to $53.508bn. The FY2026 Q4 guide of $17.0bn implies FY2026 sales of $52.166bn, and management’s greater-than-80% FY2027 outlook sets a $93.90bn threshold on that base. Management reiterated its outlook on December 1. On a fiscal-year basis A, B, D and F exceed that threshold through the planned server and accelerator ramp, C falls just below through early custom displacement, E misses through financing deferrals, and H reaches $92.14bn as early deployment remains substantial. Management guides on reported revenue, while the rebuilt cash forecast excludes noncash warrant consideration. The public disclosures do not isolate FY2026 processor revenue, net system prices, or customer order acceptance dates. [AMD Q3 results, financial tables and outlook](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results), [AMD December 1 UBS conference, pp. 2–3](https://d1io3yog0oux5.cloudfront.net/_242e3bd476385fb3abbaf740fcb19111/amd/db/817/9249/webcast_transcript/AMD_UBS_Global_Technology_and_AI_Conference_.pdf#page=3)
- **Moats and returns.** The nonexclusive Intel cross-license supports x86 entry rights. Intel matches compatibility, the last covered expiry is undisclosed, and migrating workloads can remove economic protection sooner. It remains outcome-dependent. Long-life FPGA qualification is structural for already qualified sockets where redesign or recertification is costly. Altera’s comparable lifecycle support rules out longevity alone as an AMD advantage. Xbox co-design and backward compatibility support retention within a generation. Microsoft’s control of the next award and its Windows strategy keep that benefit time-boxed. Open inference tooling supports adoption in B, with no evidence yet of a protected AMD price or generation-to-generation lock-in. AMD’s derived ROIC of 0.6%, 2.8%, 5.3% and 10.9% in FY2023 through the September TTM offers limited evidence of recurring above-hurdle returns across a cycle. Every going concern uses `R = r`. The operating margins reflect cost, mix and pricing in each case. [AMD Intel 8-K, Item 1.01 and Exhibit 10.2](https://ir.amd.com/financial-information/sec-filings/content/0001193125-09-236705/d8k.htm), [AMD Adaptive lifecycle and tool discussion](https://newsroom.amd.com/news/adaptive-computing-innovation-designing-whats-next/), [Altera product lifecycle release, affected families](https://www.altera.com/newsroom/altera-extends-fpga-product-lifecycle-support-2045), [Microsoft Project Helix, platform roadmap](https://news.xbox.com/en-us/2026/03/11/project-helix-building-next-generation-of-xbox/), [Research ROIC and method](01-research-company.md)
- **Rack economics.** AMD’s December commentary supports higher component costs and some margin recovery with scale and new generations. Supermicro’s FY2026 10.8% gross margin and NVIDIA’s latest 74.8% corporate gross margin illustrate the breadth of possible economics across different positions in the supply chain. Oracle rental rates are customer costs for cloud service. AMD’s realized hardware price, installation cost, HBM purchase price and net rack gross margin are undisclosed. The evidence supports a range of margins, with weaker pricing in C, E and H and enough volume and engineering leverage to support B’s higher explicit margin. It gives no measured basis for replacing the older cases’ margins. [AMD December 1 UBS conference, pp. 6–7](https://d1io3yog0oux5.cloudfront.net/_242e3bd476385fb3abbaf740fcb19111/amd/db/817/9249/webcast_transcript/AMD_UBS_Global_Technology_and_AI_Conference_.pdf#page=6), [Supermicro FY2026 10-K, Item 7 Gross Margin](https://www.sec.gov/Archives/edgar/data/1375365/000137536526000022/smci-20260630.htm), [NVIDIA Q3 FY2027, financial highlights](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx), [Oracle December 17 price list, MI355X public-cloud SKU](https://www.oracle.com/sg/a/ocom/docs/corporate/pricing/oracle-paas-and-iaas-global-price-list.pdf#page=58)
- **Financing and outcome boundaries.** The $2.5bn Anthropic closing payment is already in the opening cash bridge. Up to $2.5bn remains under the deployment-linked commitment. Gross guarantees, leases and purchase commitments can overlap, and recoveries depend on assignment, subletting or collateral sales. The disclosures support correlated loss in E and G, with too little evidence to substitute a specific net claim. B’s route is independent distribution, C’s is captive substitution, D’s is portability away from x86, E’s is weak funding, F’s is interrupted supply, and G requires creditor action or insolvency. No public issuer operating disclosure after the valuation cutoff was available. The December 8 leadership filing gave no revised operating outlook. [Anthropic closing 8-K, Item 3.02](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm), [Anthropic final prospectus, AMD Agreement](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), [AMD September 10-Q, Notes 8–12](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm), [AMD December 8 8-K, Item 5.02](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000223/0000002488-26-000223.pdf#page=2), [AMD SEC filings index](https://ir.amd.com/financial-information/sec-filings)

## Outside views

- **Morningstar, November 4.** Brian Colello raised fair value to $570 after the Q3 release, arguing that higher server CPU and accelerator revenue outweigh weaker PCs. The accessible AMD note gives the conclusion and operating rationale but leaves the model share count, horizon and discount rate unavailable. AMD’s subsequent guidance corroborates the near-term demand argument. The Intel license, Arm deployment and open software evidence above give insufficient support for carrying Morningstar’s narrow-moat conclusion into a consolidated return above `r`. [Morningstar AMD company page, November 4 note and bull/bear discussion](https://www.morningstar.com/stocks/xnas/amd/quote.html), [AMD UBS conference, server growth and competition, pp. 3–6](https://d1io3yog0oux5.cloudfront.net/_242e3bd476385fb3abbaf740fcb19111/amd/db/817/9249/webcast_transcript/AMD_UBS_Global_Technology_and_AI_Conference_.pdf#page=3)
- **Beating the Bull, December 9.** The $427.65 weighted figure uses FY2027 EPS multiples. Its $585 bull uses $19.50 and 30×, and its $275 bear uses $12.50 and 22×. The multiples supply the long-run pricing assumptions implicitly. The report provides no separate forecast share bridge or equity discount rate. Its customer delay case is plausible. AMD’s contracts and December reaffirmation provide no primary evidence of the specific deployment shortfall cited by the report. [Beating the Bull, pp. 2 and 5](https://beatingthebull.com/reports/AMD_Advanced_Micro_Devices_Report_9_December_2026.pdf#page=5), [AMD OpenAI 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189d8k.htm), [AMD UBS conference, reaffirmation, p. 3](https://d1io3yog0oux5.cloudfront.net/_242e3bd476385fb3abbaf740fcb19111/amd/db/817/9249/webcast_transcript/AMD_UBS_Global_Technology_and_AI_Conference_.pdf#page=3)
- **Grizzly Bulls, October 29.** The June-quarter-based ten-year unlevered DCF gives $66, $241 and $488 at a common 13% WACC and 3% terminal growth. Its central case rises to $362 at 10% WACC. It uses then-current shares and illustrates full warrant exercise separately. This run starts with December’s estimated diluted count, includes cash flow after borrowing and uses 9.60% cost of equity. The October report still treated World Labs as unclosed. AMD subsequently filed that it issued 14,978,322 shares at closing. Future conditional warrants remain reflected in the portion of owner cash flow attributable to the valuation-date holders. [Grizzly Bulls, equal-terms DCF, share-count and discount sensitivities](https://grizzlybulls.com/research/amd-ai-accelerator-cash-flow-valuation), [AMD November 16 8-K/A, Item 3.02](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-462340/d105780d8ka.htm)
- **DeepValues, December 19.** Its AI-generated $101.04 headline starts at about $5.7bn of FY2025 owner earnings, 15% initial growth, 8.4% discounting, 2.5% perpetual growth and approximately 1.640bn shares. Its separately labeled five-year worked example produces a different value, and the headline projection cannot be independently reconciled from that example. The low starting growth gives too little weight to the funded initial deliveries and November–December guidance. FY2025 continuing operating cash less cash capex was $5.519bn, and working-capital funding moved materially during the later ramp. Historical cash conversion remains a useful downside check. [DeepValues, Intrinsic Value, inputs and worked example](https://research.deepvalues.ai/company/amd/2026-12-19-en/), [AMD FY2025 10-K, consolidated cash flows](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), [AMD September 10-Q, cash flows](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm)
- **Hunterbrook, November 19.** The publisher disclosed an affiliated short. Its investigation supplies a regulatory lead with no cash-flow horizon, share denominator or discount rate to align. BIS independently confirms new destination-based licenses for covered items in Singapore and four other countries, plus remote-access controls. AMD recorded $4.284bn of FY2025 sales billed in Singapore, 12.4% of sales. That figure covers all products and gives no measure of ultimate use. AMD’s CFO said in December that China Data Center GPU sales were immaterial to the outlook and that its customers had shown no change in demand after the rule. Public evidence establishes the widened rule. AMD’s incremental lost sales, enforcement exposure and the report’s allegations about the source of specific firmware remain unverified. The rule is a condition on overseas sales in the continuation cases. [Hunterbrook, investigation and position disclosure](https://hntrbrk.com/investigations/amd-china), [BIS interim rule, preamble and §742.6](https://www.bis.gov/media/documents/rin-0694-ak50.pdf), [BIS December 1 FAQ, Q1](https://www.bis.gov/media/documents/faq-12.1.2026.pdf), [AMD FY2025 10-K, Note 4 geographic billing](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), [AMD December 1 UBS conference, pp. 2–3](https://d1io3yog0oux5.cloudfront.net/_242e3bd476385fb3abbaf740fcb19111/amd/db/817/9249/webcast_transcript/AMD_UBS_Global_Technology_and_AI_Conference_.pdf#page=2)

## Findings

Signed effects are changes between the cumulative valuations rounded to cents. This reconciles the displayed change to the final weighted value.

| ID | Type | Finding and source | Disposition | Signed weighted effect per share |
|---|---|---|---|---:|
| F1 | Calculation error | P1 removed one extra FY2027 day. [AMD September 10-Q, Note 2](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) | Confirmed | +$0.04 |
| F2 | Assumption | The cost schedule cut engineering in dollars during shocks despite the stated sticky-cost assumption and AMD’s downturn record. [AMD FY2023 10-K, Items 7–8](https://www.sec.gov/Archives/edgar/data/2488/000000248824000012/amd-20231230.htm) | Confirmed | −$1.50 |
| F3 | Assumption | Merchant renewal losses in a healthy market warranted their own outcome and probability. [NVIDIA and Oracle, October 27, availability and scale](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-and-Oracle-Expand-NVIDIA-Vera-Rubin-to-Multi-Gigawatt-Scale-and-Bring-NVIDIA-Vera-CPU-to-Oracle-Cloud-Infrastructure/default.aspx) | Confirmed | −$8.62 |
| F4 | Calculation error | The incremental debt formula rounded the interest base to whole billions. [Original interest function](02-model-dcf.ps1:21) | Confirmed | +$0.03 |
| F5 | Calculation error | The FY2026 stub needs a cash revenue adjustment, estimated from the last filing. [AMD September 10-Q, cash flows and Note 2](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) | Confirmed | +$0.00 |
| F6 | Assumption | The case for consolidated terminal excess returns fails the installed-customer, substitution and historical ROIC tests. [llm-d documentation](https://llm-d.ai/docs/dev), [Altera lifecycle terms](https://www.altera.com/newsroom/altera-extends-fpga-product-lifecycle-support-2045) | Rejected | |
| F7 | Assumption | Rack mix compresses gross margin. Public data cannot quantify a further correction to scenario costs. [AMD UBS conference, margin discussion](https://d1io3yog0oux5.cloudfront.net/_242e3bd476385fb3abbaf740fcb19111/amd/db/817/9249/webcast_transcript/AMD_UBS_Global_Technology_and_AI_Conference_.pdf#page=6) | Partly confirmed | |
| F8 | Assumption | Credit, lease and capacity losses can compound. Recoveries and overlapping claims make an incremental loss unmeasurable from filings. [AMD September 10-Q, Notes 8–12](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) | Partly confirmed | |
| F9 | Assumption | Accelerated substitution of qualified Taiwan supply is unproven. [TSMC Texas fab plan](https://pr.tsmc.com/english/news/3364) | Rejected | |
| F10 | Outside discrepancy | Hunterbrook’s disclosed short supplied a verifiable policy lead, with AMD-specific sales and transfer allegations unverified. [Hunterbrook report](https://hntrbrk.com/investigations/amd-china), [BIS rule](https://www.bis.gov/media/documents/rin-0694-ak50.pdf) | Partly confirmed | |
| F11 | Outside discrepancy | Morningstar gives a credible growth argument and incomplete public valuation inputs. The evidence falls short of a durable terminal premium. [Morningstar November 4 company note](https://www.morningstar.com/stocks/xnas/amd/quote.html) | Partly confirmed | |
| F12 | Outside discrepancy | Beating the Bull’s public multiple arithmetic is reproducible. Its customer-delay claim lacks primary confirmation. [December 9 report, pp. 2 and 5](https://beatingthebull.com/reports/AMD_Advanced_Micro_Devices_Report_9_December_2026.pdf#page=5) | Rejected | |
| F13 | Outside discrepancy | Grizzly Bulls’ transparent FCFF comparison uses older filings, a different discount basis and a pre-close share count. [October 29 DCF](https://grizzlybulls.com/research/amd-ai-accelerator-cash-flow-valuation), [AMD closing 8-K/A](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-462340/d105780d8ka.htm) | Rejected | |
| F14 | Outside discrepancy | DeepValues’ AI-generated low case lacks a reproducible headline forecast and gives insufficient weight to the visible initial ramp. [December 19 owner-earnings valuation](https://research.deepvalues.ai/company/amd/2026-12-19-en/), [AMD December 1 UBS conference](https://ir.amd.com/news-events/ir-calendar/detail/20261201-ubs-global-technology-and-ai-conference) | Rejected | |

## Workings

I rebuilt revenue from unit volumes, prices, customer take rates and attach rates, and reconstructed each cost, tax, financing and asset balance from the driver inputs. I then compared the outputs with the saved valuation. The first audit pass reproduced the weighted value while rounding amortization and taxable income in its own code. After fixing those audit errors, every original outcome reproduced to the cent. The corrected schedules balance annually before display rounding. For G, independently reapplying the original $19.0625bn proceeds and $29.025bn claims gives −$9.9625bn at realization and −$4.50 per share after discounting, before the zero floor. [Independent PowerShell rebuild](03-refute-rebuild.ps1), [Original recovery assumptions](02-model-inputs.ps1:102), [PowerShell checks](03-refute-verify.ps1)

`r = 0.0498 + 0.0462 = 0.0960`, `g = 0.032`, `L = 7.079 / 65.144 = 10.8667%`, diluted common shares **1,681,783,776**, and excess assets **$7.9744bn**. The share count is an estimate from the November 18 count, exchangeables and employee dilution. Post-quarter operating cash and acquisition allocations remain estimates. At `R = r`, terminal net investment is one-third of terminal NOPAT. That is materially more than annual net investment at the end of the explicit forecast. It is the prescribed cost of sustaining terminal growth and remains a substantial source of valuation uncertainty. [U.S. Treasury daily nominal par yields, December 18, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_=&type=daily_treasury_yield_curve), [Damodaran, December 1 trailing-12-month adjusted-payout implied premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [AMD November 23 S-3ASR, cover and Selling Stockholders](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-472370/d171551ds3asr.htm)

| Outcome | Modeled value | Independent original rebuild | Corrected rebuild |
|---|---:|---:|---:|
| A | $290.73 | $290.73 | $289.64 |
| B | $521.86 | $521.86 | $520.30 |
| C | $176.16 | $176.16 | $175.15 |
| D | $185.21 | $185.21 | $184.04 |
| E | $122.15 | $122.15 | $120.84 |
| F | $113.44 | $113.44 | $107.42 |
| G | $0.00 | $0.00 | $0.00 |
| H | — | — | $117.16 |

### Corrected annual schedules

Revenue columns show the three reported segments. COGS excludes SBC and acquired amortization, which appear separately. Loss is capacity and partner support expense. Investment is capex less D&A, plus the change in operating working capital and other reinvestment. Owner cash flow is before allocation for future warrant vesting. Invested capital includes goodwill, strategic investments and other operating assets in addition to the listed balances. The exact schedules also carry the CPU, AI, networking, client and gaming sales components. [Annual driver output and balances](03-refute-annual.csv)

| Case and period | Data Center / Client & Gaming / Embedded | COGS / R&D / SG&A / SBC | Loss / Amort. | EBIT / Int. / Tax / NI | Capex / D&A / ΔWC / Other | Investment / Borrowing / Owner cash flow | WC / PPE / Intangibles | Invested capital / Debt / Equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A1 | 81.9/13.4/4.6 | 48.2/13.4/6.1/2.7 | 0.4/2.2 | 26.9/0.3/4.6/22.0 | 4.5/3.8/6.3/1.6 | 8.6/0.9/14.4 | 24.1/7.6/15.1 | 90.3/8.1/82.2 |
| A2 | 115.2/15.2/5.0 | 64.6/17.5/8.0/3.6 | 0.5/2.2 | 39.1/0.4/7.0/31.7 | 6.0/4.7/7.1/1.3 | 9.8/1.1/23.0 | 31.2/11.2/12.9 | 100.0/9.1/90.9 |
| A3 | 141.7/18.6/5.5 | 78.4/20.6/9.5/4.2 | 0.8/2.1 | 50.4/0.4/9.5/40.4 | 7.2/5.5/6.9/0.5 | 9.2/1.0/32.3 | 38.1/15.0/10.8 | 109.2/10.1/99.1 |
| A4 | 120.3/15.0/3.9 | 70.4/20.6/7.7/3.4 | 2.5/2.0 | 32.7/0.5/6.4/25.8 | 6.0/6.2/−0.2/0.0 | −0.4/0.0/26.2 | 38.0/16.7/8.8 | 108.7/10.1/98.7 |
| A5 | 154.6/21.3/6.4 | 83.3/20.8/9.7/4.4 | 0.5/1.9 | 61.8/0.5/11.9/49.3 | 7.7/6.7/3.7/0.0 | 4.7/0.5/45.1 | 41.7/19.5/7.0 | 113.4/10.6/102.9 |
| A6 | 169.8/22.1/6.7 | 91.3/22.6/10.5/4.8 | 0.3/1.7 | 67.4/0.6/13.0/53.9 | 8.3/7.3/3.8/0.0 | 4.8/0.5/49.6 | 45.5/22.2/5.2 | 118.2/11.1/107.1 |
| A7 | 184.1/23.6/7.0 | 99.5/24.4/11.4/5.2 | 0.0/1.6 | 72.8/0.6/13.9/58.2 | 8.8/7.8/3.7/0.0 | 4.7/0.5/54.0 | 49.2/24.8/3.7 | 122.9/11.6/111.3 |
| A8 | 196.4/25.0/7.3 | 106.8/25.9/12.1/5.5 | 0.0/1.8 | 76.6/0.7/14.7/61.2 | 9.3/8.8/3.3/0.0 | 3.8/0.4/57.8 | 52.5/27.2/1.8 | 126.8/12.0/114.7 |
| A9 | 206.5/26.4/7.6 | 113.1/27.2/12.7/5.8 | 0.0/1.8 | 79.8/0.7/15.3/63.8 | 9.7/9.4/2.8/0.0 | 3.1/0.3/61.1 | 55.2/29.3/0.0 | 129.8/12.4/117.5 |
| A10 | 213.2/27.6/7.9 | 117.7/28.1/13.2/6.0 | 0.0/0.0 | 83.7/0.7/15.8/67.2 | 9.9/8.1/2.0/0.0 | 3.8/0.4/63.9 | 57.2/31.1/0.0 | 133.6/12.8/120.8 |
| B1 | 91.1/13.9/5.1 | 52.2/15.0/6.7/3.0 | 0.3/2.2 | 30.7/0.3/5.2/25.2 | 5.2/3.9/5.9/1.9 | 9.1/1.0/17.0 | 23.7/8.2/15.1 | 90.8/8.1/82.7 |
| B2 | 141.9/16.1/5.8 | 75.9/21.3/9.5/4.3 | 0.5/2.2 | 50.2/0.4/9.0/40.9 | 7.7/5.0/10.5/1.4 | 14.5/1.6/27.9 | 34.1/13.1/12.9 | 105.3/9.7/95.6 |
| B3 | 201.6/20.0/6.5 | 103.0/28.3/12.4/5.7 | 0.7/2.1 | 75.9/0.5/14.2/61.2 | 10.6/6.3/13.2/0.7 | 18.2/2.0/45.0 | 47.3/19.5/10.8 | 123.5/11.7/111.9 |
| B4 | 170.3/16.4/4.6 | 91.3/28.3/9.8/4.6 | 4.4/2.0 | 50.8/0.6/9.8/40.4 | 8.8/7.6/0.1/0.0 | 1.3/0.1/39.2 | 47.4/22.7/8.8 | 124.9/11.8/113.0 |
| B5 | 245.2/23.4/7.6 | 116.2/30.9/13.3/6.4 | 0.4/1.9 | 107.1/0.6/20.5/86.0 | 12.7/8.6/9.4/0.0 | 13.4/1.5/74.0 | 56.8/28.7/7.0 | 138.3/13.3/125.0 |
| B6 | 290.2/24.4/8.1 | 136.3/36.1/15.4/7.4 | 0.2/1.7 | 125.6/0.7/24.0/100.9 | 14.7/10.1/9.6/0.0 | 14.2/1.5/88.2 | 66.4/35.0/5.2 | 152.5/14.8/137.7 |
| B7 | 327.0/26.2/8.5 | 153.8/40.4/17.2/8.3 | 0.0/1.6 | 140.4/0.8/26.8/112.8 | 16.3/11.7/8.1/0.0 | 12.8/1.4/101.4 | 74.5/41.2/3.7 | 165.2/16.2/149.0 |
| B8 | 354.7/27.9/8.9 | 167.7/43.6/18.6/9.0 | 0.0/1.8 | 150.8/0.9/28.8/121.1 | 17.5/13.6/6.2/0.0 | 10.2/1.1/112.1 | 80.7/47.0/1.8 | 175.4/17.3/158.1 |
| B9 | 377.8/29.5/9.3 | 179.7/46.3/19.7/9.6 | 0.0/1.8 | 159.5/1.0/30.4/128.1 | 18.5/15.1/5.3/0.0 | 8.7/0.9/120.4 | 86.0/52.2/0.0 | 184.0/18.2/165.8 |
| B10 | 393.6/31.0/9.7 | 188.6/48.2/20.4/10.0 | 0.0/0.0 | 167.1/1.0/31.6/134.5 | 19.1/14.6/3.7/0.0 | 8.2/0.9/127.2 | 89.7/56.7/0.0 | 192.3/19.1/173.1 |
| C1 | 75.1/13.2/4.6 | 45.2/12.8/5.8/2.5 | 0.4/2.2 | 24.0/0.3/4.1/19.6 | 4.0/3.8/3.4/1.0 | 4.6/0.5/15.4 | 21.2/7.2/15.1 | 86.3/7.6/78.7 |
| C2 | 94.9/14.9/5.0 | 56.2/15.9/7.1/3.1 | 0.8/2.2 | 29.6/0.4/5.3/23.9 | 4.8/4.5/4.0/0.7 | 5.0/0.5/19.4 | 25.1/9.7/12.9 | 91.3/8.2/83.1 |
| C3 | 111.3/18.2/5.5 | 66.7/18.6/8.4/3.6 | 1.1/2.1 | 34.5/0.4/6.6/27.6 | 5.5/5.0/3.9/0.3 | 4.6/0.5/23.4 | 29.0/12.3/10.8 | 95.9/8.7/87.2 |
| C4 | 90.8/14.7/3.9 | 58.6/18.6/6.8/2.9 | 2.3/2.0 | 18.1/0.4/3.6/14.0 | 4.3/5.4/0.0/0.0 | −1.1/−0.1/15.1 | 29.0/13.2/8.8 | 94.7/8.5/86.2 |
| C5 | 95.7/20.6/6.4 | 60.3/16.9/7.6/3.2 | 0.7/1.9 | 32.2/0.5/6.3/25.4 | 4.7/5.5/−2.4/0.0 | −3.3/−0.4/28.4 | 26.5/14.2/7.0 | 91.4/8.2/83.3 |
| C6 | 102.2/21.3/6.7 | 64.1/17.8/8.0/3.4 | 0.4/1.7 | 34.9/0.4/6.8/27.6 | 4.9/5.6/1.4/0.0 | 0.7/0.1/27.1 | 28.0/15.1/5.2 | 92.1/8.3/83.8 |
| C7 | 109.1/22.6/7.0 | 68.6/18.8/8.5/3.6 | 0.2/1.6 | 37.5/0.5/7.3/29.7 | 5.1/5.7/1.8/0.0 | 1.2/0.1/28.7 | 29.8/16.0/3.7 | 93.3/8.4/84.9 |
| C8 | 114.8/23.9/7.3 | 72.5/19.6/8.9/3.7 | 0.0/1.8 | 39.4/0.5/7.7/31.2 | 5.3/6.3/1.6/0.0 | 0.6/0.1/30.7 | 31.4/16.9/1.8 | 93.9/8.5/85.4 |
| C9 | 119.2/25.1/7.6 | 75.8/20.2/9.2/3.8 | 0.0/1.8 | 41.0/0.5/8.0/32.5 | 5.4/6.5/1.3/0.0 | 0.2/0.0/32.4 | 32.7/17.6/0.0 | 94.1/8.5/85.6 |
| C10 | 122.0/26.1/7.9 | 78.2/20.6/9.4/3.9 | 0.0/0.0 | 44.0/0.5/8.3/35.2 | 5.5/4.8/0.9/0.0 | 1.5/0.2/33.9 | 33.6/18.3/0.0 | 95.6/8.6/87.0 |
| D1 | 80.1/13.2/4.6 | 47.2/13.6/6.2/2.7 | 0.4/2.2 | 25.6/0.3/4.4/20.9 | 4.4/3.8/5.3/1.4 | 7.3/0.8/14.4 | 23.0/7.5/15.1 | 88.9/7.9/81.0 |
| D2 | 107.0/14.4/5.0 | 61.1/17.3/7.8/3.4 | 0.6/2.2 | 34.0/0.4/6.1/27.5 | 5.6/4.6/5.4/1.1 | 7.5/0.8/20.9 | 28.4/10.7/12.9 | 96.4/8.7/87.7 |
| D3 | 126.3/16.9/5.5 | 72.1/20.0/9.1/3.9 | 0.9/2.1 | 40.7/0.4/7.7/32.6 | 6.4/5.3/4.9/0.5 | 6.5/0.7/26.8 | 33.4/13.9/10.8 | 102.9/9.4/93.4 |
| D4 | 104.0/13.3/3.9 | 63.6/20.0/7.3/3.1 | 2.6/2.0 | 22.6/0.5/4.5/17.6 | 5.1/5.9/−0.6/0.0 | −1.4/−0.2/18.9 | 32.7/15.1/8.8 | 101.5/9.3/92.2 |
| D5 | 113.6/18.2/6.4 | 66.6/18.0/8.2/3.5 | 0.5/1.9 | 39.7/0.5/7.7/31.5 | 5.7/6.1/−1.8/0.0 | −2.2/−0.2/33.5 | 31.0/16.5/7.0 | 99.3/9.0/90.2 |
| D6 | 120.8/18.3/6.7 | 70.8/18.8/8.6/3.6 | 0.2/1.7 | 42.1/0.5/8.2/33.5 | 5.9/6.3/1.8/0.0 | 1.3/0.1/32.3 | 32.7/17.8/5.2 | 100.6/9.2/91.4 |
| D7 | 125.4/18.9/7.0 | 74.1/19.3/8.9/3.8 | 0.0/1.6 | 43.7/0.5/8.4/34.7 | 6.0/6.5/1.3/0.0 | 0.8/0.1/34.0 | 34.0/18.9/3.7 | 101.4/9.3/92.1 |
| D8 | 128.4/19.5/7.3 | 76.7/19.6/9.1/3.9 | 0.0/1.8 | 44.2/0.5/8.6/35.1 | 6.1/7.0/0.9/0.0 | 0.0/0.0/35.1 | 34.9/19.8/1.8 | 101.4/9.3/92.1 |
| D9 | 130.6/19.9/7.6 | 78.7/19.8/9.2/4.0 | 0.0/1.8 | 44.6/0.5/8.7/35.4 | 6.1/7.3/0.7/0.0 | −0.5/−0.1/35.8 | 35.6/20.5/0.0 | 100.9/9.2/91.7 |
| D10 | 133.3/20.2/7.9 | 81.0/20.0/9.4/4.0 | 0.0/0.0 | 47.0/0.5/8.8/37.7 | 6.1/5.6/0.8/0.0 | 1.3/0.1/36.5 | 36.4/21.0/0.0 | 102.2/9.4/92.9 |
| E1 | 68.6/12.9/4.3 | 42.3/12.2/5.7/2.6 | 0.5/2.2 | 20.3/0.3/3.5/16.5 | 3.5/3.7/9.6/0.5 | 9.9/1.1/7.7 | 27.3/6.7/15.1 | 91.5/8.2/83.3 |
| E2 | 84.5/14.4/4.7 | 51.7/14.8/6.8/3.1 | 1.4/2.2 | 23.6/0.4/4.3/18.9 | 4.1/4.3/4.8/0.4 | 4.9/0.5/14.5 | 32.1/8.8/12.9 | 96.5/8.7/87.7 |
| E3 | 60.8/12.9/3.3 | 42.1/14.8/5.0/2.2 | 5.5/2.1 | 5.3/0.4/1.2/3.7 | 2.9/4.5/−3.4/0.0 | −5.0/−0.5/8.2 | 28.7/9.2/10.8 | 91.4/8.2/83.2 |
| E4 | 68.6/18.3/5.4 | 47.2/13.3/6.0/2.6 | 2.8/2.0 | 18.6/0.4/3.7/14.4 | 3.3/4.6/0.6/0.0 | −0.7/−0.1/15.1 | 29.3/10.0/8.8 | 90.7/8.1/82.6 |
| E5 | 70.3/19.2/5.8 | 48.9/13.8/6.1/2.7 | 1.3/1.9 | 20.7/0.4/4.1/16.2 | 3.2/4.6/0.8/0.0 | −0.6/−0.1/16.7 | 30.1/10.5/7.0 | 90.2/8.0/82.1 |
| E6 | 76.1/19.9/6.0 | 52.4/14.6/6.5/2.8 | 0.7/1.7 | 23.2/0.4/4.6/18.2 | 3.4/4.6/1.8/0.0 | 0.7/0.1/17.6 | 31.9/11.0/5.2 | 90.8/8.1/82.7 |
| E7 | 80.2/21.1/6.3 | 55.5/15.3/6.8/3.0 | 0.3/1.6 | 25.2/0.5/4.9/19.8 | 3.6/4.6/1.5/0.0 | 0.5/0.1/19.3 | 33.4/11.6/3.7 | 91.4/8.2/83.2 |
| E8 | 83.2/22.3/6.5 | 57.9/15.8/7.0/3.1 | 0.2/1.8 | 26.2/0.5/5.2/20.6 | 3.7/5.0/1.2/0.0 | −0.1/0.0/20.7 | 34.6/12.1/1.8 | 91.3/8.2/83.1 |
| E9 | 85.7/23.4/6.7 | 60.0/16.1/7.2/3.1 | 0.0/1.8 | 27.5/0.5/5.4/21.6 | 3.8/5.2/1.0/0.0 | −0.3/0.0/21.8 | 35.6/12.6/0.0 | 91.0/8.1/82.9 |
| E10 | 87.8/24.4/7.0 | 61.9/16.5/7.4/3.2 | 0.0/0.0 | 30.3/0.5/5.7/24.1 | 3.9/3.5/0.9/0.0 | 1.4/0.2/22.9 | 36.6/13.1/0.0 | 92.4/8.3/84.1 |
| F1 | 79.1/13.1/4.5 | 46.6/13.3/6.2/2.8 | 0.4/2.2 | 25.1/0.3/4.3/20.5 | 4.4/3.8/8.8/1.3 | 10.7/1.2/11.0 | 26.6/7.5/15.1 | 92.4/8.3/84.1 |
| F2 | 100.6/14.4/4.9 | 59.2/17.3/7.8/3.5 | 0.7/2.2 | 29.2/0.4/5.3/23.5 | 5.5/4.6/5.5/0.8 | 7.1/0.8/17.2 | 32.1/10.6/12.9 | 99.4/9.1/90.4 |
| F3 | 48.1/12.6/4.5 | 38.4/17.3/4.3/1.9 | 3.3/2.1 | −2.1/0.4/0.0/−2.5 | 4.1/5.1/−9.0/0.2 | −9.8/−1.1/6.2 | 23.0/11.7/10.8 | 89.6/8.0/81.6 |
| F4 | 36.0/12.4/4.4 | 32.8/15.6/3.5/1.6 | 2.5/2.0 | −5.2/0.4/0.0/−5.6 | 3.6/5.2/−3.3/0.0 | −4.9/−0.5/−1.2 | 19.7/12.1/8.8 | 84.7/7.5/77.2 |
| F5 | 54.4/15.6/5.6 | 42.6/12.4/5.1/2.3 | 1.5/1.9 | 9.9/0.4/2.1/7.4 | 3.6/5.1/5.9/0.0 | 4.3/0.5/3.6 | 25.7/12.3/7.0 | 89.0/7.9/81.1 |
| F6 | 71.7/17.7/6.2 | 51.3/15.3/6.3/2.8 | 0.8/1.7 | 17.4/0.4/3.5/13.5 | 4.4/5.1/5.2/0.0 | 4.4/0.5/9.6 | 30.9/13.3/5.2 | 93.5/8.4/85.0 |
| F7 | 61.4/15.1/4.3 | 44.9/15.3/5.3/2.3 | 2.5/1.6 | 9.0/0.5/1.9/6.6 | 3.6/5.2/−3.9/0.0 | −5.4/−0.6/11.5 | 27.0/13.3/3.7 | 88.1/7.8/80.2 |
| F8 | 78.3/21.1/6.9 | 54.3/16.1/6.8/3.0 | 0.3/1.8 | 23.9/0.4/4.7/18.7 | 4.6/5.5/2.1/0.0 | 1.2/0.1/17.7 | 29.1/14.2/1.8 | 89.2/7.9/81.3 |
| F9 | 84.1/22.0/7.2 | 57.6/16.7/7.1/3.1 | 0.0/1.8 | 26.9/0.4/5.3/21.1 | 4.8/5.8/1.6/0.0 | 0.6/0.1/20.6 | 30.7/15.0/0.0 | 89.8/8.0/81.8 |
| F10 | 87.4/22.8/7.5 | 59.5/16.8/7.3/3.2 | 0.0/0.0 | 30.9/0.5/5.8/24.6 | 4.8/4.1/1.0/0.0 | 1.6/0.2/23.2 | 31.7/15.7/0.0 | 91.5/8.2/83.3 |
| H1 | 74.1/13.2/4.6 | 44.6/12.9/5.8/2.5 | 0.4/2.2 | 23.5/0.3/4.0/19.1 | 4.0/3.8/7.3/1.0 | 8.5/0.9/11.5 | 25.0/7.2/15.1 | 90.2/8.0/82.1 |
| H2 | 87.5/14.8/5.0 | 53.1/15.3/6.8/3.0 | 0.9/2.2 | 26.1/0.4/4.7/21.0 | 4.5/4.4/3.6/0.6 | 4.2/0.5/17.2 | 28.6/9.5/12.9 | 94.4/8.5/85.9 |
| H3 | 81.8/18.0/5.5 | 52.9/15.3/6.7/2.9 | 2.0/2.1 | 23.4/0.4/4.5/18.5 | 4.2/4.8/−0.4/0.2 | −0.8/−0.1/19.2 | 28.2/11.0/10.8 | 93.6/8.4/85.2 |
| H4 | 55.7/14.4/3.9 | 40.2/15.3/4.7/2.1 | 3.3/2.0 | 6.4/0.4/1.4/4.5 | 2.8/5.0/−3.7/0.0 | −5.8/−0.6/9.7 | 24.6/10.8/8.8 | 87.8/7.8/80.0 |
| H5 | 60.3/20.2/6.4 | 44.1/13.0/5.6/2.5 | 1.2/1.9 | 18.6/0.4/3.7/14.5 | 3.1/4.8/−0.4/0.0 | −2.1/−0.2/16.3 | 24.1/11.0/7.0 | 85.7/7.6/78.1 |
| H6 | 62.9/20.9/6.7 | 45.9/13.4/5.7/2.6 | 0.5/1.7 | 20.7/0.4/4.1/16.2 | 3.2/4.7/0.8/0.0 | −0.7/−0.1/16.8 | 25.0/11.2/5.2 | 85.0/7.5/77.5 |
| H7 | 65.1/22.2/7.0 | 47.9/13.8/5.9/2.6 | 0.2/1.6 | 22.3/0.4/4.4/17.5 | 3.3/4.6/0.9/0.0 | −0.4/0.0/17.9 | 25.8/11.5/3.7 | 84.6/7.4/77.1 |
| H8 | 67.0/23.5/7.3 | 49.7/14.1/6.0/2.7 | 0.0/1.8 | 23.4/0.4/4.6/18.3 | 3.4/5.0/0.8/0.0 | −0.8/−0.1/19.0 | 26.6/11.8/1.8 | 83.8/7.4/76.4 |
| H9 | 68.4/24.7/7.6 | 51.2/14.4/6.1/2.7 | 0.0/1.8 | 24.4/0.4/4.8/19.2 | 3.5/5.0/0.7/0.0 | −0.9/−0.1/20.0 | 27.3/12.0/0.0 | 82.8/7.3/75.6 |
| H10 | 69.6/25.8/7.9 | 52.6/14.6/6.2/2.7 | 0.0/0.0 | 27.2/0.4/5.1/21.7 | 3.5/3.3/0.6/0.0 | 0.8/0.1/21.0 | 27.9/12.2/0.0 | 83.7/7.3/76.3 |

### Size, cycle and terminal checks

No original P5 or P10 revenue estimate is more than 25% from its research size. The final growth rates support the ten-period horizon. Terminal cash uses P10 operating margin, P11 growth, the tax rate and interest on opening debt. The two PV columns are attributable to valuation-date holders after the respective customer warrants. For H, \((97.0445 + 92.0166 + 7.9744) / 1.681783776 = \$117.16\) per share. [Terminal calculations and size checks](03-refute-checks.md)

| ID | Ordinary downturn period / revenue fall / EBIT margin fall | P5 / P10 revenue and gaps to size | P10 sales growth / EBIT margin | P11 net income / investment / borrowing / owner cash flow | Terminal value at P10 | Explicit PV / terminal PV |
|---|---|---|---:|---:|---:|---:|
| A | P4 / 16.0% / 6.9 pp | 182.3 / 248.7, +7.2% / +1.5% | 3.4% / 33.7% | 69.38/23.32/2.53/48.59 | 759.19 | 213.61/265.54 |
| B | P4 / 16.1% / 6.7 pp | 276.2 / 434.3, +4.2% / +3.4% | 4.2% / 38.5% | 138.80/46.56/5.06/97.29 | 1,520.23 | 351.42/515.64 |
| C | P4 / 19.0% / 9.0 pp | 122.8 / 156.0, +16.9% / +7.6% | 2.7% / 28.2% | 36.37/12.25/1.33/25.44 | 397.55 | 139.92/146.68 |
| D | P4 / 18.6% / 8.7 pp | 138.2 / 161.4, +10.6% / +4.2% | 2.1% / 29.1% | 38.89/13.11/1.42/27.21 | 425.12 | 151.67/149.86 |
| E | P3 / 25.6% / 15.8 pp | 95.3 / 119.2, +12.1% / +8.4% | 2.9% / 25.4% | 24.91/8.43/0.92/17.40 | 271.85 | 91.53/103.72 |
| F | P7 / 15.5% / 7.2 pp | 75.6 / 117.7, +16.3% / +7.0% | 3.8% / 26.2% | 25.42/8.60/0.93/17.75 | 277.39 | 66.55/106.13 |
| H | P4 / 29.7% / 13.6 pp | 87.0 / 103.3, +8.7% / +8.7% | 2.6% / 26.4% | 22.41/7.58/0.82/15.65 | 244.61 | 97.04/92.02 |

## Consensus

I used MarketScreener’s annual and quarterly projected income statements. P1 takes 5/91 of FY2026 Q4 and excludes 4/91 of FY2027 Q4. P2 takes those four FY2027 days and excludes 9/98 of FY2028 Q4. The FY2028 Q4 input is the residual after the first three projected quarters. Days within each quarter are prorated evenly. EPS divides each series’ net income by this run’s diluted denominator. The provider’s separate EPS estimates may use different analyst samples and adjustments. The weighted diagnostic includes zero operating earnings for the restructuring outcome. [MarketScreener, Projected Income Statement, annual and quarterly net sales and net income](https://www.marketscreener.com/quote/stock/AMD-ADVANCED-MICRO-DEVICE-19475876/finances/), [Rebasing inputs and calculation](03-refute-verify.ps1)

| Period ending | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| December 21, 2027 | Rebased consensus | 95.60 | 25.63 | $15.24 |
| December 21, 2027 | Weighted model | 97.88 | 21.23 | $12.63 |
| December 21, 2027 | A, most likely | 99.90 | 22.03 | $13.10 |
| December 21, 2028 | Rebased consensus | 131.72 | 38.76 | $23.05 |
| December 21, 2028 | Weighted model | 130.73 | 29.52 | $17.55 |
| December 21, 2028 | A, most likely | 135.45 | 31.68 | $18.84 |

The revenue agreement is much closer than the earnings agreement. Weighted net income trails the rebased series by about $4.4bn in P1 and $9.2bn in P2. Most of the gap persists in A despite its higher revenue. The run retains SBC, acquired amortization, capacity support losses, and a normalized burden for interest and tax while the provider does not publish a harmonized analyst adjustment bridge. The figures diagnose a profitability disagreement and cannot establish which earnings treatment explains each dollar.

## Sensitivities

Each figure is dollars per share. With no borrowing, incremental borrowing is zero and opening debt is refinanced. The peak keeps the ratios of the first highest-margin period through P10, which is P6 in A and B and P10 in the other going concerns. G remains below zero before the recovery floor in both rate cases.

| ID | Base −100 bp | Base +100 bp | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
| A | $333.72 | $254.92 | $280.57 | $291.41 |
| B | $604.70 | $454.02 | $502.80 | $523.68 |
| C | $199.80 | $155.67 | $170.30 | $175.15 |
| D | $209.52 | $163.85 | $178.92 | $184.04 |
| E | $138.12 | $107.19 | $117.33 | $120.84 |
| F | $124.22 | $94.29 | $103.87 | $107.42 |
| G | $0.00 | $0.00 | $0.00 | $0.00 |
| H | $132.72 | $104.84 | $114.13 | $117.16 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.40 → 0.40 | $290.73 → $290.77 |
| F1 | B | 0.20 → 0.20 | $521.86 → $521.90 |
| F1 | C | 0.15 → 0.15 | $176.16 → $176.17 |
| F1 | D | 0.10 → 0.10 | $185.21 → $185.24 |
| F1 | E | 0.09 → 0.09 | $122.15 → $122.18 |
| F1 | F | 0.05 → 0.05 | $113.44 → $113.47 |
| F2 | A | 0.40 → 0.40 | $290.77 → $289.60 |
| F2 | B | 0.20 → 0.20 | $521.90 → $520.28 |
| F2 | C | 0.15 → 0.15 | $176.17 → $175.08 |
| F2 | D | 0.10 → 0.10 | $185.24 → $184.07 |
| F2 | E | 0.09 → 0.09 | $122.18 → $120.86 |
| F2 | F | 0.05 → 0.05 | $113.47 → $107.43 |
| F3 | A | 0.40 → 0.35 | $289.60 → $289.60 |
| F3 | H | 0.00 → 0.05 | — → $117.22 |
| F4 | A | 0.35 → 0.35 | $289.60 → $289.64 |
| F4 | B | 0.20 → 0.20 | $520.28 → $520.30 |
| F4 | C | 0.15 → 0.15 | $175.08 → $175.15 |
| F4 | D | 0.10 → 0.10 | $184.07 → $184.04 |
| F4 | E | 0.09 → 0.09 | $120.86 → $120.84 |
| F4 | F | 0.05 → 0.05 | $107.43 → $107.42 |
| F4 | H | 0.05 → 0.05 | $117.22 → $117.16 |
| F5 | A–F, H | Same in each case | Sub-cent increases, with all base values unchanged at displayed precision |

**Weighted fair value per share is $272.22.** Probabilities sum to exactly 1.00, and multiplying the printed probabilities and per-share values gives $272.2151 before rounding.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Second Source | 0.35 | $289.64 |
| B | Open Stack Standard | 0.20 | $520.30 |
| C | Captive ASICs | 0.15 | $175.15 |
| D | Compatibility Erodes | 0.10 | $184.04 |
| E | Capacity Retrenchment | 0.09 | $120.84 |
| F | Taiwan Supply Break | 0.05 | $107.42 |
| H | Merchant Stack Lock-In | 0.05 | $117.16 |
| G | Creditor Restructuring | 0.01 | $0.00 |

```json
[
  {"name": "Durable Second Source", "probability": 0.35, "fair_value": 289.64},
  {"name": "Open Stack Standard", "probability": 0.20, "fair_value": 520.30},
  {"name": "Captive ASICs", "probability": 0.15, "fair_value": 175.15},
  {"name": "Compatibility Erodes", "probability": 0.10, "fair_value": 184.04},
  {"name": "Capacity Retrenchment", "probability": 0.09, "fair_value": 120.84},
  {"name": "Taiwan Supply Break", "probability": 0.05, "fair_value": 107.42},
  {"name": "Merchant Stack Lock-In", "probability": 0.05, "fair_value": 117.16},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```