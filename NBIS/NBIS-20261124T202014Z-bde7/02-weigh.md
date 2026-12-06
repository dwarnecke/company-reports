# Nebius Group N.V. (NASDAQ: NBIS) — Weigh

**Valuation date:** November 24, 2026  
**Evidence cutoff:** November 24, 2026

## Conclusion

The most likely outcome is that Nebius successfully delivers substantial AI capacity but does not establish a durable software/platform moat. In that path, it remains a valuable but capital-intensive capacity supplier whose returns are constrained by customers, NVIDIA, competing clouds, hardware refreshes and financing costs.

The outcome probabilities are:

- **O1 Integrated platform — 0.30.** The full-stack software, inference and engineering proposition produces customer captivity and premium economics that persist beyond the initial contracts.
- **O2 Capacity supplier — 0.45.** Capacity and contracts scale, but customers primarily value available compute; competition eventually removes premium returns.
- **O3 Buildout stumble — 0.20.** Persistent commissioning, cost or financing failures break the prepayment-and-expansion loop, forcing retrenchment and dilution while the company remains a going concern.
- **O4 Restructuring — 0.05.** Delivery failures, refunds or contract losses combine with collateral and funding obligations to cause a formal restructuring, default or liquidation process.

These are different causal outcomes, not optimistic and pessimistic versions of one forecast. In particular, O1 and O2 separate the research-stage moat question: O1 requires the existing platform-integration, engineering and contract-financing moats to become structural; O2 assumes those barriers remain time-boxed or fail.

The probabilities sum to exactly 1.00 without rescaling. They were checked using exact `[decimal]` arithmetic in `02-weigh-probabilities.ps1`, including a known 0.10 + 0.20 = 0.30 test.

No forecast revenue, margin, capital expenditure, financing or terminal-growth figures are set here. All financial figures below are sourced current or historical evidence, management guidance used as a testable claim, or probabilities explicitly identified as judgments.

## What the evidence now says

### Demand and revenue quality

Demand for accelerated computing is presently strong. Gartner estimated AI-optimized IaaS spending would grow 96.4% in 2026, while NVIDIA subsequently reported 110% year-over-year Data Center revenue growth and said Rubin systems were running at Nebius and several larger clouds.[S11][S12] Microsoft and Oracle likewise continued expanding AI infrastructure, although both warned that capacity, demand and monetization can become misaligned.[S9][S10]

Nebius has converted some of this demand into enforceable commitments. September 2026 RPO was $38.7 billion, all attributed to Nebius AI; RPO excludes contracts with original durations of a year or less and includes management’s estimate of variable consideration. The Microsoft and initial Meta arrangements require payment irrespective of utilization after delivery, but customers may receive credits or terminate tranches following specified delivery delays or repeated availability failures.[S2][S3]

The evidence does not yet establish durable demand for Nebius’s differentiated software:

- Q3 included approximately $325 million of non-recurring asset-light partnership revenue.[S1]
- Three customers supplied 15%, 22% and 33% of Q3 revenue; three customers each supplied about one-fifth of nine-month revenue. One customer represented 75% of receivables at quarter-end.[S2]
- Management says Token Factory is approaching a multi-hundred-million-dollar run rate and that customers are expanding from training or post-training into inference. It does not disclose product-level revenue, gross profit, retention or platform attach rates.[S1]
- Management said the large majority of recently signed contract value came from AI-native customers rather than the named enterprise channel wins. This was a management statement in a third-party transcript, not a filing disclosure.[S4]

The distinction is therefore not “demand versus no demand.” It is whether customers ultimately pay Nebius for a differentiated platform or mainly for scarce compute.

### Capacity conversion and execution

Nebius reported four new revenue-producing sites in Q3, initial Rubin systems, and additional New Jersey tranches delivered through November. Management also says its owned sites are on schedule or ahead of schedule and should supply most future additions.[S1] NVIDIA independently identified Nebius among the clouds already running Rubin racks, supporting the hardware-integration claim but not the economics of those deployments.[S11]

The counter-evidence is already tangible:

- Several colocation deliveries moved into the first half of 2027. Remaining Microsoft capacity in New Jersey was shifted to the second quarter after temporary generation was retired earlier than expected.[S1]
- The delay caused management to expect 2026 revenue at the low end of its existing range and moved its ARR milestone by about two months.[S1]
- At September 30, Nebius carried $12.5 billion of assets not yet in use and had $13.9 billion of additional uncommenced lease payments, making commissioning speed central to cash returns.[S2]
- Both Nebius and Microsoft identify power, grid connection, permitting, specialist labor, components and construction timing as material constraints. These are industry bottlenecks, not problems unique to Nebius.[S3][S9][S13]

A limited delay remains a condition within O1 or O2. Persistent failure across owned sites, customer tranches or power connections is the independent cause of O3.

### Unit economics and hardware life

Management’s strongest evidence is that comparable new contracts had a reported revenue payback of one year and seven months, prepayments covered more than associated capital expenditure, and contracted annual value per megawatt increased. These measurements use management’s definitions and assume five-year server depreciation; they have not been reconciled to customer-cohort cash returns or independently audited.[S1]

The accounting evidence is less conclusive:

- Nebius extended server and network lives from four to five years in 2026. The change reduced reported depreciation and raised reported income without changing cash flow.[S1][S2]
- CoreWeave provides a useful public comparison: it scaled rapidly and reached quarterly operating profit, yet depreciation, rent and interest remained major costs; nine-month capital expenditure substantially exceeded operating cash flow, and financing supplied the difference.[S8]
- Microsoft warns that faster hardware change, falling AI prices, component and energy costs, underutilization and commoditization can prevent recovery of AI investments even for an established hyperscaler.[S9]

The five-year assumption is therefore a key economic uncertainty, not merely an accounting choice. O1 requires useful workloads and contract renewals across hardware generations. O2 assumes recurring refresh investment consumes much of the apparent operating cash generation. O3 includes premature obsolescence or underutilization.

### Financing and dilution

Customer funding materially reduces near-term risk, but does not eliminate it:

- Deferred revenue reached $9.4 billion; Nebius says most new contract value includes prepayments and expects prepayments plus contract-backed financing to fund most planned investment.[S1][S2]
- The financial statements explicitly say deferred revenue includes amounts that may be refundable. Prepayments also contain a financing component for which Nebius recognizes interest expense.[S2]
- Nebius had $7.4 billion of cash and $1.2 billion of restricted cash at September 30, against $16.5 billion of contractual/accreted debt principal. Most note maturities are 2029 or later, reducing immediate refinancing pressure.[S2]
- During the first nine months of 2026, the company raised debt, issued the NVIDIA pre-funded warrant, sold shares through its ATM program and exchanged notes for shares. The October Citi facility added a $3.5 billion, 364-day secured funding source.[S1][S2]
- CoreWeave shows both sides of the comparable: contract-backed AI infrastructure can attract very large amounts of capital, but rapid scaling can also produce high interest expense, large current maturities and dependence on continued financing access.[S8]

O1 and O2 assume customer and asset-backed financing continues to be available before major cash commitments. O3 assumes that financing remains available only on more expensive or dilutive terms. O4 requires financing to become unavailable at the same time that customers or counterparties have enforceable claims.

### The moat question

No new moat is added to the research-stage list.

O1 uses three existing, outcome-dependent moat candidates:

1. **Scarce resources and know-how:** integrated design of data centers, racks, networking, orchestration and managed inference.
2. **Customer captivity:** customers place several workload stages on one platform, making migration disruptive.
3. **Cost and scale/strategic position:** prepayments and contract-backed financing reduce the capital cost of expansion, while owned sites reduce third-party rent.

They become structural only if customers expand across products, renew after the initial capacity contracts and continue paying enough to fund hardware refreshes. Token Factory adoption, named enterprise wins, existing-customer expansions and owned-site economics are encouraging but too early and too selectively disclosed to prove this.[S1][S4]

O2 assumes the existing customer contracts, power rights and NVIDIA relationship remain valuable but time-boxed. Availability is scarce today, yet the same suppliers serve CoreWeave, Microsoft, Oracle and other competitors; Microsoft explicitly identifies price competition and commoditization as risks.[S8][S9][S11] There is then no moat beyond period 10.

O3 and O4 have no surviving moat. Under those paths, contracts, sites and prepayments become obligations or collateral rather than barriers protecting excess returns.

## What management, analysts, investors and news coverage emphasize

Management’s case is that demand is already proven, higher prices and prepayments validate the platform, owned data centers improve execution and margins, and customers can move from training into post-training, inference and agent workloads.[S1][S4]

Analyst questions on the Q3 call concentrated instead on:

- how much additional financing is required;
- whether prepayments remain available in weak debt markets;
- the precise causes of New Jersey and other delivery delays;
- milestones between contracted power and customer-ready compute;
- sustainability of margins after non-recurring revenue;
- the mix of AI-native and enterprise contracts;
- evidence that the software stack is a moat.[S4]

That question set supports the four-outcome structure: funding, execution and differentiation are the independent uncertainties.

Secondary coverage and investor discussions divide similarly. The bull view emphasizes prepayments, contracted demand, owned facilities and platform attach. The bear view describes Nebius as a GPU lessor caught between NVIDIA and powerful customers, with recurring hardware expenditure and insufficient evidence of software differentiation.[S5][S6][S7] Anonymous investor claims were treated only as leads or representations of sentiment; their factual assertions were checked against filings.

One factual correction matters: Investing.com, SemiBoard and a Reddit summary described guidance as narrowed to $3.0–$3.2 billion. Nebius’s filed shareholder letter instead says revenue is expected at the **low end of the existing $3.0–$3.4 billion range**.[S1][S5][S6] The probabilities use the primary disclosure.

No analyst price target, consensus estimate or stock price influenced the outcomes or probabilities.

## Comparable-company lessons

**CoreWeave** is the closest listed operating comparable. Its September 2026 filing shows that a specialist AI cloud can scale committed revenue and diversify from an initially dominant customer. It also shows that demand does not itself establish attractive equity economics: 98% of revenue came from commitments, two customers represented 54% of Q3 revenue, RPO was $132.3 billion, nine-month property purchases were $23.6 billion, and interest expense was $2.0 billion. This supports O2 as well as O1.[S8]

**Microsoft** shows what a demonstrated platform moat looks like: a broad software ecosystem, enterprise relationships and mature cloud services. Yet Microsoft still warns of underutilization, pricing pressure, technology changes, power constraints and uncertain AI monetization. Nebius has not yet demonstrated Microsoft-like captivity, and Microsoft is also both a Nebius customer and a competitor.[S9]

**Oracle** demonstrates that demand can support rapid infrastructure growth at an established cloud, but its large lease commitments and equity issuance show that infrastructure expansion remains balance-sheet intensive even with a mature software franchise.[S10]

**NVIDIA** confirms present demand and Nebius’s early access to Rubin. That relationship is strategically helpful but not a standalone moat: NVIDIA listed CoreWeave, Google, Microsoft, Oracle and Nebius among launch partners and is deliberately expanding supply and its partner ecosystem.[S11]

## Probability reasoning

The combined 0.75 probability of O1 and O2 is supported by signed contracts, RPO, current prepayments, cash, demonstrated deployments and strong industry demand. The division favors O2 because almost all currently disclosed operating revenue remains inside one AI-cloud segment, product-level software economics are not disclosed, customer concentration is high, and current scarcity may be temporary.

O1 receives 0.30 because customer expansions, Token Factory, acquisitions and owned-site engineering provide credible evidence of a differentiated platform. It does not receive the highest probability because the evidence is primarily management-defined run rates, named customer examples and early contracts rather than renewal cohorts or audited product economics.

O3 receives 0.20 because delivery delays have already occurred, expenditure arrives before revenue, prepayments can be refundable, the company relies on concentrated customers and suppliers, and the buildout is much larger than its operating history. It remains below O1 and O2 individually because contracts, cash, prepayments and long-dated notes provide significant room to repair ordinary setbacks.

O4 receives 0.05 because restructuring needs several failures at once: prolonged delivery failures, customer terminations or refunds, inaccessible financing and inadequate asset-sale proceeds. There is no current going-concern warning, most debt principal is not immediately due, and substantial investment-grade customer commitments support financing. A formal distress path nevertheless cannot be merged into O3 under the stage rules.

## Model-stage hand-off and limitations

The model should value each outcome at its middle operating case, not create additional bull and bear variants of the same cause.

- O1 should reflect a platform whose customers consume several products, whose economics improve with software attach and owned capacity, and whose moat survives the initial contracts.
- O2 should reflect successful contract delivery followed by competitive infrastructure returns, recurring refresh requirements and no terminal excess return.
- O3 should reflect delayed revenue, costs arriving before billing, credits or refunds, slower reinvestment, expensive funding and material dilution or asset sales, while preserving going-concern value.
- O4 should use recovery or reorganized-enterprise value rather than a going-concern DCF based on the current plan.

The following remain unavailable and materially constrain the probabilities:

- active, customer-ready power by site and the fully loaded cost of converting contracted power;
- customer-level prepayment refund schedules and all delivery/availability termination thresholds;
- revenue, utilization, gross profit, retention and attach rates for Token Factory and other managed services;
- customer identities behind the recent AI-native contracts and their credit quality;
- GPU-generation cohort returns and evidence supporting five-year economic lives;
- current ownership percentages and realizable values for ClickHouse, Toloka and Avride;
- evidence that 2025 internal-control weaknesses have operated effectively long enough to be remediated;
- renewal pricing because the largest contracts have not reached renewal.

Non-core assets should be valued separately within each outcome where material. Their uncertain value does not create a distinct Nebius AI operating outcome.

## Source register

All sources were retrieved November 24, 2026 unless stated otherwise. “Sourced” figures below come directly from these materials; derived classifications and all probabilities are judgments.

- [S1] — **Nebius Group N.V., “Q3 2026 Letter to Shareholders,” filed with the SEC as Exhibit 99.2, November 12, 2026.** Exact locations: CEO letter and funding, HTML lines 14–25; Customers, lines 37–51; Capacity, lines 52–61; Cloud, lines 68–79; Financial Update, lines 80–102; forward-looking statements, lines 114–123.
- [S2] — **Nebius Group N.V., unaudited condensed consolidated financial statements for the nine months ended September 30, 2026, Exhibit 99.2.** Exact locations: cash flows F-7–F-8; Note 4, significant customers, deferred revenue and RPO, F-17–F-21; Note 7, property and equipment, F-27; Note 8, leases, F-27–F-28; Note 11, commitments, F-29; Note 12, debt, F-30–F-34; Note 14, equity and ATM, F-35–F-37; Note 16, Citi facility, F-41.
- [S3] — **Nebius Group N.V., 2025 Form 20-F, filed April 30, 2026.** Exact locations: Item 3.D risk factors, pp. 14–26; material Microsoft and Meta contracts, pp. 74–75; Item 15 controls, pp. 84–86; auditor reports, F-1–F-4; Note 1 revenue recognition and strategic contracts, F-16–F-20.
- [S4] — **StockAnalysis/Quartr, “Nebius Group Q3 2026 Earnings Call Transcript,” November 12, 2026.** Exact locations: management presentation, transcript lines 136–176; analyst Q&A on financing and delays, lines 184–264; capacity, asset-light revenue and enterprise distribution, lines 296–351; margins, customer mix and software moat, lines 356–390. Secondary transcript used for management statements and analyst questions, not independent verification.
- [S5] — **Investing.com, “Nebius Group earnings analysis: questions answered and next catalysts,” November 12, 2026.** Exact locations: Questions Answered, lines 39–43; Questions Left Open, lines 44–48; Bull vs. Bear, lines 56–60. Secondary, AI-assisted article; its guidance claim conflicts with S1.
- [S6] — **Reddit r/NBIS_Stock, “Newbie asking for help on Q3 earnings,” November 2026.** Exact locations: post, lines 21–31; investor debate on prepayments, demand and oversupply, lines 52–119. Anonymous opinions only.
- [S7] — **Reddit r/NBIS_Stock, “I’ve taken a $5.7m short position on Nebius. This is why,” August 2026.** Exact locations: bear thesis, lines 23–56; platform counterarguments, lines 193–213 and 306–375. Anonymous opinions only.
- [S8] — **CoreWeave, Inc., Form 10-Q for the quarter ended September 30, 2026.** Exact locations: cash flows, p. 11; Note 2 revenue, significant customers and RPO, p. 16; Note 10 debt, p. 30; MD&A, pp. 47–50; capital, competition and debt risk factors, pp. 61, 70 and 86.
- [S9] — **Microsoft Corporation, Form 10-Q for the quarter ended September 30, 2026.** Exact locations: Item 2 operating results and cloud margin, p. 44; Part II Item 1A, AI investment, monetization, underutilization, commoditization, power and construction risks, pp. 44–51.
- [S10] — **Oracle Corporation, “Oracle Announces Q1 FY27 Results,” September 10, 2026.** Exact locations: headline financial highlights and discussion of cloud-infrastructure growth, additional data-center capacity and RPO.
- [S11] — **NVIDIA Corporation, “NVIDIA Announces Financial Results for Third Quarter Fiscal 2027,” November 17, 2026.** Exact location: Data Center highlights, including Rubin shipments, launch clouds and supply-chain expansion.
- [S12] — **Gartner, “Gartner Forecasts Worldwide AI-Optimized IaaS Spending to Grow 96 Percent in 2026,” August 10, 2026.** Exact locations: Table 1 and discussion of inference versus training spending.
- [S13] — **International Energy Agency, “Powering Artificial Intelligence — Executive Summary,” 2026.** Exact locations: data-center investment discussion and sections addressing power, grid, permitting and supply constraints.

[S1]: https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm
[S2]: https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm
[S3]: https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm
[S4]: https://stockanalysis.com/stocks/nbis/transcripts/731219-q3-2026/
[S5]: https://ca.investing.com/news/stock-market-news/nebius-group-earnings-analysis-questions-answered-and-next-catalysts-93CH-4954125
[S6]: https://www.reddit.com/r/NBIS_Stock/comments/1xugfr0/newbie_asking_for_help_on_q3_earnings/
[S7]: https://www.reddit.com/r/NBIS_Stock/comments/1veqvq1/ive_taken_a_57m_short_position_on_nebius_this_is/
[S8]: https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm
[S9]: https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm
[S10]: https://investor.oracle.com/files/content_files/1q27-pressrelease-September_FINAL.pdf
[S11]: https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx
[S12]: https://www.gartner.com/en/newsroom/press-releases/2026-08-10-gartner-forecasts-worldwide-artificial-intelligence-optimized-iaas-spending-to-grow-96-percent-in-2026
[S13]: https://www.iea.org/reports/powering-artificial-intelligence/executive-summary

## Outcomes

| ID | Name | Operating path | Probability | Rationale (evidence for and against) | Resolved by |
|---|---|---|---:|---|---|
| O1 | Integrated platform | Nebius commissions owned capacity, diversifies beyond a few dedicated customers and converts compute users into managed inference, post-training, agent and platform customers. Software attach, engineering and financing advantages support renewals and premium returns. | **0.30** | **For:** Existing customers reportedly expanded across products and contract durations; Token Factory has early adoption; enterprise platforms signed agreements; owned facilities could lower rent and improve control; NVIDIA confirms Nebius’s early Rubin deployment.[S1][S4][S11] **Against:** Product revenue, retention and margins are undisclosed; Q3 contained non-recurring revenue; customers and suppliers remain concentrated; hyperscalers and CoreWeave offer competing stacks.[S1][S2][S8][S9] **Probability is a judgment.** | Initial evidence by audited FY2028 product mix, utilization, customer cohorts and financing terms; durable outcome settled by renewal and repricing of the 2025–26 strategic contracts around 2030–31. |
| O2 | Capacity supplier | Contracted capacity is substantially delivered and demand remains adequate, but most customers value compute availability rather than Nebius-specific software. The business grows yet remains capital-intensive, periodically refreshing hardware and competing on price, availability and service. | **0.45** | **For:** RPO, prepayments and current industry demand support deployment; CoreWeave shows specialist clouds can scale committed capacity. Nebius does not disclose enough software economics to establish captivity.[S1][S2][S8][S11][S12] **Against:** Cross-product expansion, Token Factory and owned-site engineering could turn the company into O1.[S1][S4] **Probability is a judgment.** | Customer renewals and price/attach disclosures through 2030–31. Competitive renewal pricing or limited managed-service adoption confirms O2. |
| O3 | Buildout stumble | Persistent power, construction, commissioning or financing problems delay customer-ready capacity. Costs and depreciation arrive before revenue; credits, refunds and underutilization weaken funding, leading to curtailed expansion, expensive financing, dilution and selective asset sales while Nebius remains a going concern. | **0.20** | **For:** Colocation delays have occurred; assets not yet in use and uncommenced leases are large; deferred revenue can include refundable amounts; the Citi facility is short-term; fixed-asset controls were ineffective at FY2025.[S1][S2][S3] **Against:** Customers remain contracted, prepayments are substantial, most notes mature later, owned sites offer greater control, and management says 2027 component supply is secured.[S1][S2][S4] **Probability is a judgment.** | 2027 owned-site commissioning, New Jersey completion, service-credit/refund experience, refinancing of the Citi facility, and FY2026–28 control-remediation and cash-flow disclosures. |
| O4 | Restructuring | Delivery breaches and customer terminations or refunds coincide with unavailable financing. Collateral enforcement, covenant relief, distressed asset sales, court-supervised restructuring, default or liquidation follows. | **0.05** | **For:** The buildout is highly capital-intensive; customer termination rights and refundable deferred revenue create contingent claims; secured funding and leases can reduce flexibility.[S2][S3] **Against:** There is no going-concern warning; Nebius has cash, prepayments, valuable contracts and strategic assets; much debt is long-dated, and comparable AI clouds continue to access capital.[S2][S8] **Probability is a judgment.** | Any formal default, restructuring filing or customer termination; otherwise substantially disproved if near-term facilities are refinanced, strategic tranches are delivered and the first note maturities are handled through 2029–30. |

## Assumptions

| ID | Driver | What the outcome assumes | Evidence and comparables, cited |
|---|---|---|---|
| O1 | Revenue | Customers expand from reserved compute into inference, post-training and agents; enterprise and AI-native customers diversify the base; current contracts renew because of the platform rather than temporary scarcity. | Customer examples and management’s cross-product claims support the possibility, but product-level revenue and retention are absent.[S1][S4] Microsoft illustrates the value of genuine platform captivity, while also remaining a much larger competitor.[S9] **Judgment.** |
| O1 | Costs | Owned sites, utilization, software optimization and scale reduce unit operating cost enough to offset product development, support and power expense. Five-year hardware lives are economically supported by workloads and contracts. | Management reports better economics for owned sites and strong current payback, but the measurements assume five-year depreciation.[S1] CoreWeave demonstrates scale leverage alongside persistent depreciation and interest burdens.[S8] **Judgment.** |
| O1 | Reinvestment | Initial site and platform investment produces reusable infrastructure; subsequent hardware refreshes earn revenue on existing power, buildings and software. Asset-light partners supplement rather than dilute platform economics. | Nebius describes phased owned facilities and compute-only refreshes, while its first asset-light transaction generated non-recurring revenue.[S1] Microsoft’s filing confirms that AI infrastructure still requires continuing component and energy investment.[S9] **Judgment.** |
| O1 | Financing | Customer prepayments and investment-grade contract-backed facilities arrive before major expenditure; corporate debt and equity become optional rather than necessary recurring sources. | Prepayments and the initial asset-backed facility support this, but deferred revenue may be refundable and financing carries an interest component.[S1][S2] **Judgment.** |
| O1 | Moat beyond period 10 | Research-stage scarce know-how, customer captivity and the contract-backed financing loop become **structural** because multi-product customers renew, data and workflows become costly to migrate, and scale lowers cost. | Existing-customer expansion and integrated products are early evidence.[S1][S4] No renewal cohort yet proves durability, and NVIDIA supplies several competing clouds.[S11] **Judgment; no new moat asserted.** |
| O2 | Revenue | Current strategic contracts are largely delivered and paid, but future growth and renewals follow industry capacity demand and competitive pricing rather than customer captivity. Managed services remain an accessory rather than the main buying reason. | RPO and take-or-pay-after-delivery terms support near-term revenue; concentration and lack of disclosed product mix support the commodity interpretation.[S2][S3] CoreWeave is the closest capacity-led comparable.[S8] **Judgment.** |
| O2 | Costs | Utilization creates operating leverage, but NVIDIA hardware, power, depreciation, support and financing absorb a substantial share of economics. Customers obtain lower prices as supply expands. | CoreWeave’s depreciation and interest burden and Microsoft’s commoditization warning are relevant comparisons.[S8][S9] Nebius’s five-year-life change adds uncertainty.[S1][S2] **Judgment.** |
| O2 | Reinvestment | Hardware replacement remains recurring and necessary to retain customers. Existing shells and power reduce some refresh cost, but reinvestment cannot fall to software-company levels. | Nebius says compute is the layer replaced after site construction; NVIDIA’s rapid architecture cadence and Microsoft’s component risks show why refreshes continue.[S1][S9][S11] **Judgment.** |
| O2 | Financing | Prepayments and asset-backed debt finance much of the contracted build, but Nebius also periodically uses corporate debt, converts and equity; dilution and interest are recurring claims on shareholder returns. | The 2026 debt, ATM, warrant, note exchange and Citi facility establish a mixed funding history.[S1][S2] CoreWeave illustrates continued external-financing dependence at scale.[S8] **Judgment.** |
| O2 | Moat beyond period 10 | **No moat beyond period 10.** Contracts, site positions and the NVIDIA relationship remain time-boxed; customers can rebid capacity, self-build or migrate when contracts expire. | Contract duration and termination terms are disclosed in the 20-F.[S3] Microsoft identifies price competition and alternative deployments; NVIDIA supports numerous clouds.[S9][S11] **Judgment.** |
| O3 | Revenue | Delivery dates repeatedly slip, some tranches generate credits, termination or refunds, and new capacity suffers periods of low utilization. Non-recurring partnership revenue cannot mask the shortfall. | New Jersey and other colocation delays and the non-recurring Q3 revenue are sourced facts.[S1] Contract rights make revenue contingent on successful delivery and availability.[S2][S3] **Judgment.** |
| O3 | Costs | Rent, staffing, power preparation, interest and depreciation precede billing; remediation and customer-support expense rise; the five-year depreciation assumption proves optimistic for part of the fleet. | Management acknowledges that site costs arrive before revenue.[S4] Large assets not yet in use and CoreWeave’s cost structure show the fixed-cost risk.[S2][S8] **Judgment.** |
| O3 | Reinvestment | Site overruns and stranded equipment consume capital; management slows or cancels expansion and may record impairments. | Power and permitting are identified risks by Nebius, Microsoft and the IEA.[S3][S9][S13] No impairment had been recorded at September 2026, so this remains a judgment rather than a current fact.[S2] |
| O3 | Financing | Prepayments cover less of actual cash needs or become refundable; contract-backed financing is delayed; Nebius uses secured debt, discounted equity or strategic-asset sales to remain solvent. | Refundable deferred revenue, the short-term secured facility, prior ATM issuance and debt exchanges establish the mechanisms.[S2] Current cash and long-dated notes argue against assuming immediate distress. **Judgment.** |
| O3 | Moat beyond period 10 | No durable moat survives: customers associate the platform with unreliable delivery, and power positions and contracts become underutilized obligations. | Current delays have not reached this severity; management says customers remain engaged.[S1][S4] This row is an outcome assumption, not a sourced current condition. |
| O4 | Revenue | Material strategic tranches are terminated or renegotiated and new sales stop because customers doubt delivery and financial stability. | Microsoft and Meta termination rights are sourced.[S3] There is currently no disclosed material termination. **Judgment.** |
| O4 | Costs | Refunds, service claims, restructuring fees, contract wind-down and financing expense dominate operating economics. | Deferred revenue may include refundable amounts, and secured/lease obligations exist.[S2] No such material claims are currently reported. **Judgment.** |
| O4 | Reinvestment | Growth investment stops; unfinished sites, equipment, equity stakes and non-core businesses are sold or transferred to creditors. | Nebius holds substantial construction assets and strategic stakes, but realizable proceeds and ownership percentages are not fully disclosed.[S1][S2] **Judgment.** |
| O4 | Financing | Ordinary funding is unavailable; creditor extensions, collateral enforcement, debtor financing or court-supervised restructuring determines recovery. | The Citi facility is secured and short-term, but most note maturities are later and current disclosures assume a going concern.[S2] **Judgment.** |
| O4 | Moat beyond period 10 | None. Recovery depends on contract transferability, usable hardware, sites, power rights and strategic assets rather than an operating moat. | Contract transfer restrictions and liquidation values are not fully disclosed. This is a recovery assumption for the model stage. |

## Possibilities

| Possibility | Evidence, cited | Result and why |
|---|---|---|
| Full-stack adoption creates customer captivity | Customers reportedly move among dedicated infrastructure, post-training and Token Factory; enterprise connectivity and control features were added.[S1][S4] Product economics and retention remain undisclosed. | **Drives O1.** This is the causal moat-success path, not merely a higher-growth version of O2. |
| Nebius remains primarily a scarce-capacity provider | Concentrated customers, large dedicated contracts and absence of product-level software disclosure support this interpretation.[S2][S3] CoreWeave shows a large capacity-led cloud can scale without proving terminal excess returns.[S8] | **Drives O2.** The moat fails even though capacity delivery succeeds. |
| Modest site slippage | Several colocation deliveries shifted, but contracts remain in place and owned sites offer greater control.[S1] | **Conditions O1 and O2.** Ordinary delay changes timing, not the underlying cause, so it is not a separate outcome. |
| Persistent owned-site and commissioning failure | Power, permitting, components and construction are acknowledged risks; assets not yet in use are substantial.[S2][S3][S9][S13] | **Drives O3** if repeated across owned sites or customer tranches. |
| Prepayments create a self-funding expansion loop | Management reports stronger prepayment coverage and an initial contract-backed facility.[S1] | **Conditions O1 and O2.** It supports delivery under either moat result; it does not by itself prove a moat. |
| Prepayments are refunded after failed delivery | Deferred revenue includes amounts that may be refundable, and strategic customers possess termination and credit rights.[S2][S3] | **Conditions O3; drives O4 only if combined with inaccessible financing and creditor claims.** |
| AI infrastructure demand remains exceptionally strong | Gartner, NVIDIA, Microsoft and Oracle provide primary evidence of current growth.[S9][S10][S11][S12] | **Conditions O1 and O2.** Industry growth does not decide whether Nebius earns excess returns. |
| AI overbuild, recession or application-monetization shortfall | Nebius and Microsoft both warn that slower spending or overestimated demand could cause underutilization, pricing pressure and impairment.[S3][S9] | **Conditions O2, O3 and O4.** Rejected as a standalone outcome because it is a broad shock whose effect depends on contracts, financing and moat strength. |
| Hardware becomes obsolete before the five-year accounting life | Nebius extended useful lives; NVIDIA continues a rapid architecture cadence; Microsoft warns of technology and pricing change.[S1][S2][S9][S11] | **Conditions O2 or O3.** It lowers returns in O2 and can cause impairment/funding stress in O3. |
| Five-year hardware life is economically valid | Multi-year contracts and reported short payback support continued use, but no cohort data demonstrate residual economics.[S1][S3] | **Conditions O1 and O2.** Not a separate outcome. |
| NVIDIA relationship provides durable exclusivity | NVIDIA invested in Nebius and named it an early Rubin cloud, but also named CoreWeave, Google, Microsoft and Oracle.[S11] | **Rejected as a standalone structural moat.** It is a favorable, time-boxed supply condition inside O1 or O2. |
| Enterprise and AI-native diversification succeeds | Named enterprise platforms signed agreements, while management says most recent large contract value came from AI natives.[S1][S4] | **Drives O1 if it produces multi-product retention; otherwise conditions O2.** |
| Asset-light platform licensing becomes recurring | The initial transaction generated non-recurring revenue, and management reports a pipeline but limited expected near-term capacity contribution.[S1] | **Conditions O1** if software/platform revenue recurs with limited capital; otherwise a timing item within O2. Evidence is too early for another outcome. |
| Core customers self-build or use competing clouds | Microsoft, Meta and other hyperscalers build internally; Microsoft identifies several deployment alternatives and intense competition.[S3][S9] | **Drives O2 at renewal; conditions O3 if it causes near-term utilization or contract loss.** |
| ClickHouse, Toloka or Avride creates substantial value | Nebius reports a significant ClickHouse minority stake and operating progress at Avride and Toloka, but ownership percentages and realizable values are incomplete.[S1][S2] | **Conditions every ID and should be valued separately.** These assets do not determine the causal operating path of Nebius AI. |
| Avride or another non-core operation is spun out | Nebius has previously deconsolidated Toloka and has outside Avride financing, showing structural separation is possible.[S2][S3] | **Conditions all IDs.** It affects financing and sum-of-parts value, not the AI-cloud outcome. |
| Internal-control failures reveal accounting errors | FY2025 fixed-asset and TripleTen controls were ineffective; the auditor’s financial-statement opinion remained unqualified.[S3] | **Conditions O3.** Not a separate outcome unless it materially disrupts financing or reported asset/revenue balances. |
| Data-center regulation, community opposition or power rationing | Nebius, Microsoft and the IEA identify grid, permitting and community constraints.[S3][S9][S13] | **Conditions O3**, with lesser timing effects in O1/O2. It is not a distinct company-specific cause. |
| Strategic acquisition of Nebius | No filing or verified primary source establishes an active sale process. | **Rejected.** Speculation cannot support a probability-weighted outcome. |
| Higher or lower execution against management guidance | Guidance is management’s current plan and secondary sources debate whether it is achievable.[S1][S5][S6] | **Rejected as separate bull/bear outcomes.** Numerical variation under the same cause belongs in the middle case and tails of O1, O2 or O3. |
| Analyst targets, consensus or the current stock price | These reflect market opinion and are not evidence that a particular operating cause will occur. | **Rejected from probabilities**, as required. |
| Default, liquidation or creditor-led restructuring | Capital intensity, refund rights and secured obligations create a non-zero risk; current cash, RPO and later note maturities argue against imminence.[S2][S3] | **Drives O4.** Kept separate from O3 because formal restructuring or liquidation requires a recovery-value model. |