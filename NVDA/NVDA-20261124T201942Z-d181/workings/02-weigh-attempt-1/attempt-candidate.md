# NVIDIA Corporation (NVDA): weigh-stage outcome tree

**Valuation date:** November 24, 2026.

**Notation:** **S** = sourced fact; **J** = judgment; **D** = derived. Outcome probabilities are judgments, not forecasts from consensus estimates, targets, or the share price.

No revenue-growth rates, margins, reinvestment ratios, terminal growth rates, or valuation multiples are set here. The model stage must translate each qualitative path into a middle-case set of figures.

## Conclusion

NVIDIA’s future is best represented by six mutually exclusive dominant paths:

- The full-stack platform becomes the enduring general-purpose AI standard.
- AI compute bifurcates: NVIDIA remains the merchant standard, but hyperscalers and laboratories internalize stable, high-volume workloads.
- Open compilers and rival systems break CUDA captivity more broadly.
- AI demand remains technologically useful but insufficiently monetized to support the financed infrastructure cycle.
- Regulation and geopolitics become the dominant constraint.
- In a remote tail, commitments and guarantees produce a restructuring.

These are not bull, base, and bear versions of the same story. They have different causes and different long-run industry structures. Ordinary recessions, product delays, China reopening, gaming cycles, and margin variation are conditions within them.

The probability assessment is:

- **Platform standard: 35% J**
- **Workload bifurcation: 30% J**
- **Open-stack displacement: 15% J**
- **Capital-cycle reset: 10% J**
- **Regulatory fragmentation: 9% J**
- **Commitment restructuring: 1% J**
- **Total: 100% D**

The decimal check and probability sum are in [02-weigh-probabilities.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261124T201942Z-d181/workings/02-weigh-probabilities.ps1).

## From the research questions to the outcomes

| Research question | Outcome treatment |
|---|---|
| Is demand independent of NVIDIA financing and support? | Independent downstream monetization is necessary for **O1** and **O2**. Failure is the cause of **O4**, with **O6** reserved for the restructuring tail. |
| Are supply commitments an advantage or stranded cost? | Scarce-supply advantage in **O1/O2**; little durable advantage in **O3/O5**; losses and cash absorption in **O4/O6**. |
| What are the unit and customer economics? | Still missing. The model must use segment economics and scenario-specific judgments; this uncertainty lowers confidence in all probabilities. |
| Does CUDA captivity endure? | Holds structurally in **O1**, survives only for heterogeneous/general workloads in **O2**, and fails in **O3**. |
| Can present margins survive? | A consequence rather than an independent cause: premium in **O1**, normalization in **O2**, broad compression in **O3**, cyclic damage in **O4**, and compliance/geographic drag in **O5**. |
| What follows from the governance and national-security investigation? | A condition within **O5** unless it produces operating restrictions or sustained leadership impairment. Current evidence is insufficient for a separate operating path. |
| What happens to China access? | Reopening changes the size of **O1/O2**, but not their structures. Broader controls or market fragmentation drive **O5**. |
| Does Hugging Face create another moat? | Potential distribution benefit in **O1**, but no new moat is established because NVIDIA promised an open platform supporting other silicon. |

## Evidence balance

### Evidence for sustained independent demand

NVIDIA’s present results are not merely forecasts: Q3 FY2027 Data Center revenue increased sharply in both hyperscale and AI-cloud/enterprise channels. The latter grew faster, although NVIDIA does not disclose how much was financed or otherwise supported by NVIDIA. **S** [N3]

Downstream companies also disclose identifiable monetization:

- Microsoft reported a large paid Copilot base and substantial Azure growth while continuing to deploy NVIDIA hardware. **S** [C1]
- Alphabet stated that Google Cloud had generated substantial AI revenue, that AI was increasing Search usage, and that Cloud growth remained strong excluding TPU system sales. These are management assertions rather than separately audited AI product results. **S with limitation** [C3]
- Amazon reported strong demand for both NVIDIA instances and its own custom silicon. **S with management-claim limitation** [C2]
- CoreWeave disclosed that customers currently specify NVIDIA GPUs contractually, evidence of present qualification and switching costs. Its concentrated customers and leveraged financing make this evidence less conclusive about independent end-user economics. **S** [C7]
- SK hynix reported strong HBM demand and long-term agreements covering a substantial part of future production. This corroborates near-term physical demand but does not establish customer returns. **S** [C9]

### Evidence that custom silicon is already structural

Custom accelerators are no longer hypothetical:

- Amazon says most Bedrock inference runs on Trainium and compares its adoption path with Graviton’s displacement of x86 CPUs inside AWS. **S; performance comparisons are Amazon claims** [C2]
- Microsoft expects Maia and other first-party silicon to power a greater share of its fleet while retaining heterogeneous infrastructure. **S** [C1]
- Alphabet is moving TPU systems beyond its own cloud, using PyTorch portability and selling systems through Oracle and other partners. **S** [C3]
- OpenAI and Broadcom developed a custom inference accelerator, while Broadcom created a financed platform for custom-accelerator infrastructure. **S** [C4]
- AMD’s Data Center business expanded rapidly with its newest Instinct systems, although its absolute economics remain much smaller than NVIDIA’s. **S** [C5]

This supports **O2** more strongly than **O3**: custom chips can capture closed workloads without making NVIDIA’s general-purpose platform irrelevant.

### Evidence for and against collapse of CUDA captivity

NVIDIA reports millions of CUDA developers, broad cloud/server availability, extensive libraries, and direct design assistance. CoreWeave says its current customers specify NVIDIA GPUs. Those are observable barriers today. **S** [N1, C7]

Against that, PyTorch’s compiler generates code for NVIDIA, AMD, and Intel accelerators; it supports third-party backends, while Google’s Torch TPU lets developers use familiar PyTorch tools on TPU systems. These abstractions reduce porting friction. They do not yet prove comparable performance, reliability, tooling depth, or operational cost across production workloads. **S for capabilities; J for economic implication** [C3, C8]

Accordingly, broad open-stack displacement receives less weight than workload bifurcation.

### Evidence for a capital-cycle reset

NVIDIA’s commitments and guarantees are unusually large relative to a conventional fabless semiconductor model. They include multi-year supply purchases, cloud capacity, uncommenced leases, equity commitments, contingent neocloud arrangements, and credit support. Receivables also include extended terms for some large customers. **S** [N2, N3]

NVIDIA itself says some AI clouds and model makers have demand but lack investment-grade financing capacity. It is therefore helping arrange infrastructure, credit, and independent financing. This may remove a temporary financing bottleneck, or it may shift demand and residual-value risk upstream to NVIDIA. **S for arrangements; J for interpretation** [N2]

CoreWeave illustrates the transmission channel: concentrated customers, substantial debt, recurring losses, high capital needs, and NVIDIA investment, even while its customers contractually require NVIDIA GPUs. **S** [C7]

Cisco provides the closest historical mechanism, not a precise valuation comparable. In 2001 it reported customer financing, commitments made to secure constrained components, and a large inventory provision after demand fell abruptly. NVIDIA’s profitability, end markets, balance sheet, and contractual structures are different, but the example shows how scarce-supply commitments can reverse when demand forecasts change. **S/J** [C10]

The counterevidence is substantial: current NVIDIA growth is strong, no disclosed guarantee payment has occurred, several arrangements activate only after financing, deployment, and acceptance, and major hyperscalers can finance infrastructure from their own operations. **S** [N3, C1, C3]

### Regulation and governance

NVIDIA says export controls have already damaged its competitive position and effectively excluded it from China Data Center compute for periods. It faces broad information requests from competition authorities concerning GPU sales, allocation, foundation-model investments, partnerships, and systems. China’s regulator has also made a preliminary adverse finding connected with Mellanox conditions. **S** [N2]

Jensen Huang has been reinstated, but the independent investigation continues. The board created a National Security and Export Control Committee and began searching for a Chief Compliance Officer. This is presently a governance risk, not evidence that NVIDIA’s operating capability has been impaired. **S/J** [N4]

Regulatory fragmentation becomes a separate outcome only when policy—not customer economics or technology—becomes the dominant cause of the operating path.

## Review of external narratives

Analysts, investors, and news coverage were used to identify hypotheses, not to set probabilities or financial assumptions:

- Reuters reported disagreement between NVIDIA and financiers over GPU useful lives, collateral values, and the guarantees required for infrastructure financing. The underlying existence of NVIDIA’s financing plans and guarantees was verified against NVIDIA and Broadcom filings. [V1]
- State Street argued that financial stress is concentrated in neoclouds and model developers, while hyperscalers have stronger existing cash flows. That distinction is consistent with CoreWeave, Microsoft, and Alphabet filings. [V2]
- Titan’s investor letter separated cash-funded hyperscalers from debt-funded neoclouds and argued that a neocloud default need not destroy compute demand, but could transfer losses to lenders, equity holders, or guarantors. This is treated as a possibility, not fact. [V3]
- Axios highlighted investor concern that infrastructure spending needs stronger downstream monetization. That concern is balanced against Microsoft’s and Alphabet’s disclosed AI-related usage and revenue. [V4]

No analyst price target, earnings estimate, consensus forecast, or share-price movement influenced the outcome definitions or probabilities.

## Probability reasoning

**O1 — Platform standard, 35%.** This receives the largest individual weight because the CUDA ecosystem, full-stack qualification, current customer specification, rapid architecture adoption, and broad downstream deployment are observable. Independent monetization is appearing in cloud, productivity, advertising, and enterprise products. It is capped below a majority because NVIDIA is increasingly financing the ecosystem into which it sells, does not disclose unit or customer economics, and its largest customers are actively internalizing silicon.

**O2 — Workload bifurcation, 30%.** This has nearly the same weight because Amazon, Microsoft, Alphabet, OpenAI, and Broadcom provide direct evidence that economically attractive custom chips can be deployed at scale. NVIDIA can still remain the general merchant standard for frontier, variable, and heterogeneous workloads. This is a different market structure from O1, not merely lower growth.

**O3 — Open-stack displacement, 15%.** Multi-accelerator frameworks, portable compilers, TPU merchant sales, AMD’s progress, and open models make broad moat failure credible. The probability is below O2 because current evidence shows easier portability, not the disappearance of NVIDIA’s performance, libraries, networking, qualification, and operational advantages.

**O4 — Capital-cycle reset, 10%.** The combination of customer financing needs, supply commitments, leases, guarantees, investments, extended terms, and concentrated neocloud counterparties creates a credible feedback loop. Current demand, operating cash flow, conditional commitment structures, and hyperscaler credit quality keep it from being the central case.

**O5 — Regulatory fragmentation, 9%.** NVIDIA has already experienced material market exclusion and inventory consequences, and multiple regulators are investigating areas central to its platform strategy. The probability is below the technology and capital-cycle paths because there is not yet a disclosed order that broadly disables the platform outside controlled markets.

**O6 — Commitment restructuring, 1%.** NVIDIA’s present profitability and liquidity make default remote. The path is retained separately, as required, because the gross commitments and guarantees are capable of producing nonlinear losses if severe customer defaults, stranded supply, and closed capital markets occur together.

## Modeling handoff

The next stage should model the middle of each operating path, not duplicate bull and bear variants inside it:

- **O1:** durable platform economics and independently funded demand.
- **O2:** large merchant market, but material custom-silicon substitution and normalized bargaining power.
- **O3:** broader merchant competition and substantially weaker switching costs.
- **O4:** a sharp capital-cycle correction followed by a smaller viable platform, including commitment, investment, receivable, and guarantee losses.
- **O5:** restricted addressable markets, duplicated product/compliance costs, and possible remedies affecting partnerships or allocation.
- **O6:** creditor/restructuring recovery rather than going-concern terminal value.

The model should not infer that NVIDIA’s maximum contractual or guarantee exposures all become cash losses. It should separately model activation, recovery, collateral, reassignment, and counterparty performance.

## Limitations

- The Q3 FY2027 Form 10-Q was not yet filed on the valuation date; the newest NVIDIA evidence is SEC-furnished company commentary.
- NVIDIA does not disclose accelerators or systems shipped, ASPs, bill-of-material costs, utilization, software revenue, customer ROI, or revenue attributable to supported counterparties.
- Competitor performance and price-performance statements are management claims and are not standardized across workloads.
- NVIDIA does not identify most investment counterparties, customers receiving extended terms, neocloud agreement counterparties, or the return expected on ecosystem investments.
- There is no close historical comparable combining NVIDIA’s present profitability, market position, developer ecosystem, supplier commitments, equity investments, and contingent infrastructure support.
- Outcomes are mutually exclusive by the dominant long-run cause. Regulation, recession, product delays, and China policy can still condition any outcome without becoming the dominant path.

## Source register

All sources were retrieved November 24, 2026.

- **[N1] U.S. SEC, NVIDIA Corporation, “Form 10-K for the fiscal year ended January 25, 2026,” filed February 25, 2026.** Exact locations: Part I, Item 1, “Our Company,” pp. 4–7; “Competition,” pp. 8–9; “Manufacturing,” pp. 7–8; CUDA developer ecosystem at p. 6; Item 1A, export-control and competition risks. [Filing](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)
- **[N2] U.S. SEC, NVIDIA Corporation, “Form 10-Q for the quarter ended July 26, 2026,” filed August 26, 2026.** Exact locations: Item 2, “Recent Developments, Future Objectives and Challenges,” pp. 25–27, including financing platforms, AI-cloud arrangements and infrastructure guarantees; Part II, Item 1A, pp. 34–39, including antitrust inquiries, export controls, open models and Mellanox conditions. [Filing](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
- **[N3] U.S. SEC/NVIDIA, “CFO Commentary on Third Quarter Fiscal 2027 Results,” Exhibit 99.2, November 17, 2026.** Exact locations: “Revenue by Market Platform”; “Commitments”; “Additional Commitments”; “Guarantees”; and “Balance Sheet and Cash Flow.” [Exhibit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)
- **[N4] NVIDIA, “NVIDIA Board Reinstates Jensen Huang as President, CEO and Board Director,” November 23, 2026.** Exact location: paragraphs announcing reinstatement, continuation of the independent investigation, creation of the National Security and Export Control Committee, and Chief Compliance Officer search. [Announcement](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Board-Reinstates-Jensen-Huang-as-President-CEO-and-Board-Director/default.aspx)
- **[N5] U.S. SEC, NVIDIA Corporation, Form 8-K dated September 2, 2026.** Exact location: Item 8.01, Hugging Face transaction terms, regulatory conditions, continued platform openness, and support for other silicon. [Filing](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm)
- **[C1] Microsoft Corporation, “2026 Annual Report.”** Exact locations: shareholder letter, “Agents and Infra,” including Maia first-party silicon and heterogeneous infrastructure; paid Copilot adoption; MD&A, cloud results and AI infrastructure investment. [Annual report](https://www.microsoft.com/investor/reports/ar26/index.html)
- **[C2] Amazon.com, Inc., shareholder letter furnished as Exhibit 99.1 during 2026.** Exact location: item 4, paragraphs beginning “Our chips business is on fire,” covering Trainium, Bedrock inference, and the Graviton comparison. These are Amazon management claims. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1018724/000110465926041034/tm263815d3_ex99-1.htm)
- **[C3] Alphabet Investor Relations, “2026 Q3 Earnings Call.”** Exact locations: Thomas Kurian’s prepared remarks on TPU systems, Torch TPU, customers and distribution; Anat Ashkenazi’s remarks on AI revenue, investment and free cash flow; Q&A on TPU portability and third-party sales. [Transcript](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx)
- **[C4] Broadcom Inc., Form 10-Q filed September 10, 2026.** Exact location: MD&A, “Recent Developments,” describing custom AI accelerators, financing requirements, the AI XPV platform, customer lease backstops, and residual-value support. [Filing](https://investors.broadcom.com/static-files/96641754-401f-4090-a4ab-210728c83a28)
- **[C5] U.S. SEC, Advanced Micro Devices, Inc., “Form 10-Q for the quarter ended September 26, 2026,” filed November 3, 2026.** Exact locations: Note 11, “Additional Commitments,” pp. 20–22; Note 13, segment results; MD&A, “Data Center,” p. 28; export-control effect on inventory and gross margin. [Filing](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm)
- **[C6] Broadcom/OpenAI, “OpenAI and Broadcom Unveil LLM-Optimized Intelligence Processor,” June 24, 2026.** Exact location: description of the multi-generation custom accelerator and planned deployment. [Announcement](https://investors.broadcom.com/node/64506/pdf)
- **[C7] U.S. SEC, CoreWeave, Inc., “Form 10-Q for the quarter ended September 30, 2026,” filed November 2026.** Exact locations: Note 10, “Debt,” pp. 29–32; statements of operations, p. 7; MD&A, liquidity and capital resources; Risk Factors covering customer concentration, indebtedness, capital expenditure requirements and limited operating history; supplier-risk paragraphs stating current contractual specification of NVIDIA GPUs. [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)
- **[C8] PyTorch, “torch.compiler,” updated September 23, 2026, and “Custom backends,” updated November 11, 2026.** Exact locations: opening description of TorchInductor generating code for NVIDIA, AMD and Intel accelerators; runtime registration of third-party backends. [Compiler documentation](https://docs.pytorch.org/docs/stable/torch.compiler.html) [Backend documentation](https://docs.pytorch.org/docs/main/distributed/custom_backends.html)
- **[C9] SK hynix, “SK hynix Announces 3Q26 Financial Results,” October 28, 2026.** Exact locations: operating-results summary; HBM4 production discussion; “Long-term agreements secured for more than 50% of 2027–2028 production capacity.” [Announcement](https://news.skhynix.com/en/q3-2026-business-results/)
- **[C10] Cisco Systems, Inc., “2001 Annual Report,” filed as Exhibit 13 to Form 10-K.** Exact locations: MD&A, p. 14, inventory and purchase-commitment provision after the demand decline; Note 3, restructuring and excess inventory; Note 9, “Other Commitments,” customer financing. [SEC-filed annual report](https://www.sec.gov/Archives/edgar/data/858877/000109581101505065/f75710ex13.txt)
- **[V1] Reuters, “Nvidia’s bet that its chips can finance the AI boom gets a Wall Street reality check,” October 1, 2026.** Exact locations: “Questions Over Plan,” “Chip Life,” and “Chip-Backed Loans.” Used only to identify lender concerns. [Article](https://live.euronext.com/en/financial-news/nvidias-bet-its-chips-can-finance-ai-boom-gets-wall-street-reality-check)
- **[V2] State Street Investment Management, “Impact of rising financing costs on the AI CapEx cycle,” 2026.** Exact locations: “Why AI financing costs matter now,” “Not one AI trade, but six,” and “Circularity vs. contagion.” Used as an investor framework. [Commentary](https://www.ssga.com/us/en/intermediary/insights/impact-of-rising-financing-costs-on-the-ai-capex-cycle)
- **[V3] Titan, “Q3 2026 Investor Letter.”** Exact locations: “The first group has its own cash,” “The second group borrowed the cash,” and “The third group sells to both.” Used as an investor view, not primary economic evidence. [Letter](https://www.titan.com/resources/article/q3-2026-investor-letter)
- **[V4] Axios, “AI’s spending slowdown,” November 23, 2026.** Exact location: discussion of hyperscaler spending expectations and need for downstream monetization. Used as a news/analyst hypothesis. [Article](https://www.axios.com/2026/11/23/ai-spending-slowdown)

## Outcomes

| ID | Name (two or three words) | Operating path | Probability | Rationale (evidence for and against) | Resolved by (the event or date that will settle it) |
|---|---|---|---:|---|---|
| O1 | Platform standard | Independent AI monetization sustains repeat infrastructure purchases across successive architectures. CUDA customer captivity remains structural; full-stack co-design, qualification, networking and supplier scale reinforce it. Custom chips coexist but do not displace NVIDIA as the general platform. | **0.35 J** | **For:** current Data Center growth across hyperscale and enterprise channels; millions of CUDA developers; current contracts specifying NVIDIA; cloud and application monetization at Microsoft and Alphabet; constrained HBM supply. **Against:** no unit, software or customer-ROI disclosure; ecosystem financing; active internal-chip programs at every major customer. [N1–N3, C1–C3, C7, C9] | By **FY2031**, after multiple post-Rubin purchasing cycles: repeat purchases remain broad and independently financed, software/platform renewals are disclosed or observable, and custom chips have not displaced NVIDIA from general workloads. |
| O2 | Workload bifurcation | Hyperscalers and frontier laboratories move stable, high-volume training or inference to internal ASICs, while NVIDIA remains the merchant standard for frontier, variable, enterprise and heterogeneous workloads. Revenue remains substantial, but pricing and margins normalize and customer bargaining power rises. | **0.30 J** | **For:** Trainium, Maia, TPU and OpenAI/Broadcom demonstrate working custom-silicon programs; Amazon’s Graviton comparison supplies a relevant internal-compute precedent. **Against:** customers continue deploying NVIDIA alongside internal chips; CUDA, networking and qualification still matter outside controlled workloads. [N1, C1–C4, C6] | By **FY2031**, when custom accelerators have completed several generations and their share of major customers’ production workloads, external sales and cost savings is observable. |
| O3 | Open-stack displacement | PyTorch/compiler abstraction and rival software stacks reduce switching costs enough that AMD, TPU, custom ASICs and other accelerators compete broadly in the merchant market. CUDA captivity ends; NVIDIA competes mainly on current product performance, availability and price. | **0.15 J** | **For:** PyTorch supports several accelerator backends; Torch TPU uses familiar tools; AMD Data Center adoption is growing; open models reduce proprietary application coupling. **Against:** portability is not parity in performance, libraries, reliability, networking or operations; NVIDIA’s developer and qualification base remains much broader. [N1, N2, C3, C5, C7, C8] | By **FY2031**, if production workloads can move between major accelerator families without material engineering, performance or reliability penalties across at least two hardware generations. |
| O4 | Capital-cycle reset | End-user AI revenue remains real but cannot support all planned capacity and financing costs. Model makers and neoclouds retrench; orders slow; inventory, supply commitments, receivables and investments are impaired; some guarantees or capacity commitments require cash. NVIDIA remains a going concern but emerges from a sharp cycle at a smaller base. | **0.10 J** | **For:** customer financing constraints acknowledged by NVIDIA; commitments, guarantees, investments and extended payment terms; leveraged and concentrated neocloud counterparties; Cisco demonstrates the commitment/inventory reversal mechanism. **Against:** current demand and cash generation are strong; no guarantee payments disclosed; many commitments are contingent; hyperscalers have strong balance sheets. [N2–N3, C1, C3, C7, C10, V1–V3] | By **FY2029**, after the largest near-term supply commitments have rolled through and the first major guaranteed infrastructure phases approach service: utilization, renewals, receivable quality, impairments and guarantee payments will distinguish a financing bottleneck from overbuild. |
| O5 | Regulatory fragmentation | Export controls, foreign retaliation, antitrust remedies, AI rules or governance/national-security restrictions divide the market and constrain products, partnerships, investments or supply allocation. NVIDIA remains strong in permitted markets but loses addressable demand and incurs duplicated design and compliance costs. | **0.09 J** | **For:** existing China exclusion and inventory charges; global regulator inquiries; preliminary Chinese Mellanox finding; controls may encourage customers to design out U.S. products; the board investigation remains open. **Against:** no disclosed broad remedy outside controlled markets; limited China shipments resumed; Huang was reinstated and compliance oversight strengthened. [N2–N4, C5] | The final board investigation and government conclusions, stable U.S. export rules, Chinese Mellanox resolution and material competition-authority decisions; assess no later than **FY2030**. |
| O6 | Commitment restructuring | A severe AI-demand and counterparty failure activates commitments and guarantees while collateral values and capital-market access fall. NVIDIA cannot meet or refinance obligations without creditor concessions, asset sales, major dilution, or formal restructuring. | **0.01 J** | Required as a separate default/restructuring outcome. Gross exposures create a possible nonlinear tail, and CoreWeave illustrates counterparty leverage. Against it, NVIDIA is currently highly profitable, has substantial liquidity, and the largest guarantees are conditional and phase in over time. [N2–N3, C7] | Any covenant breach, missed payment, guarantee call that cannot be funded, coercive exchange or formal restructuring; otherwise rejected if NVIDIA passes the major commitment/guarantee activation period through **FY2031** with ample liquidity. |

## Assumptions

| ID | Driver (revenue, costs, reinvestment, financing, moat beyond period 10) | What the outcome assumes | Evidence and comparables, cited |
|---|---|---|---|
| O1 | Revenue | Independent cloud, enterprise, sovereign, scientific, automotive and edge use expands through several architecture cycles; lower token costs expand usage rather than merely reduce spending. | NVIDIA’s hyperscale and enterprise channels both expanded; Microsoft and Alphabet disclose paid usage or AI-related revenue and continued NVIDIA deployment. **S/J** [N3, C1, C3] |
| O1 | Costs | Full-stack performance and customer deployment savings preserve premium economics despite higher memory, rack, warranty and systems content. | NVIDIA identifies system cost, software support and performance as competitive factors; current architecture ramps retain strong economics, while scarce HBM remains expensive. **S/J** [N1, N3, C9] |
| O1 | Reinvestment | Large supply, software, infrastructure and ecosystem investments are productive, with commitments matched to repeat demand and investments improving platform distribution. | Supply and infrastructure commitments are intended to secure scarce inputs; CoreWeave customers currently specify NVIDIA. Counterevidence is the lack of disclosed returns. **S/J** [N2–N3, C7] |
| O1 | Financing | Most ultimate demand is financed by customers or independent lenders against durable third-party revenue; NVIDIA support remains catalytic rather than the source of repayment. | NVIDIA says several arrangements require independent financing and customer deployment; hyperscalers have large operating cash flows. **S/J** [N2–N3, C1, C3] |
| O1 | Moat beyond period 10 | Research-stage **CUDA customer captivity remains structural**. Full-stack know-how and distribution continue as supporting outcome-dependent barriers; no new moat is required. | CUDA developers, libraries, design support, broad cloud/server availability and current contractual GPU specification. **S/J** [N1, C7] |
| O2 | Revenue | Total AI compute continues expanding, but custom chips take repetitive, predictable workloads. NVIDIA retains frontier, enterprise and general-purpose demand and sells more networking or systems around a smaller accelerator share. | Amazon, Microsoft and Alphabet are expanding first-party silicon while continuing NVIDIA deployments. **S/J** [C1–C3] |
| O2 | Costs | Customer bargaining power and lower-cost internal alternatives reduce NVIDIA’s pricing advantage; broader systems content increases supplier and manufacturing costs. | Amazon and Alphabet explicitly pursue custom chips for price-performance and internal economics; NVIDIA lists processor price and total system cost as competitive factors. **S/J** [N1, C2–C3] |
| O2 | Reinvestment | NVIDIA must maintain rapid architecture and software cadence and selective ecosystem support, but capacity commitments adjust to a smaller merchant share. | Major customers pursue multi-generation internal silicon; NVIDIA has substantially increased supply and ecosystem commitments. **S/J** [N2–N3, C1–C4] |
| O2 | Financing | Hyperscaler purchases remain self-financed; NVIDIA support is concentrated in merchant clouds and laboratories rather than the whole market. Losses occur selectively rather than system-wide. | State Street’s layer distinction is consistent with Microsoft, Alphabet and CoreWeave filings. **S/J** [C1, C3, C7, V2] |
| O2 | Moat beyond period 10 | CUDA remains a barrier for heterogeneous and merchant workloads but not a universal one. Full-stack know-how survives; scarce supply and scale do not protect closed workloads that customers internalize. | Graviton and Trainium show an incumbent software ecosystem can be bypassed inside a controlled cloud; heterogeneous deployments remain common. **S/J** [C1–C3] |
| O3 | Revenue | Rival merchant accelerators and custom systems become broadly substitutable; NVIDIA loses share beyond closed hyperscaler workloads and must compete architecture by architecture. | PyTorch supports multiple accelerator backends, Google is externalizing TPU systems, and AMD’s latest Data Center products are gaining revenue. **S/J** [C3, C5, C8] |
| O3 | Costs | Price competition intensifies while R&D, software, networking and customer-support requirements remain high, compressing operating leverage. | NVIDIA identifies software, price and system cost as competitive factors; AMD continues heavy investment in data-center silicon, systems and software. **S/J** [N1, C5] |
| O3 | Reinvestment | High R&D continues, but large capacity commitments cease to be an advantage and may be reduced or incur losses during the transition. Acquisitions cannot recreate customer captivity by themselves. | NVIDIA warns that demand-estimate errors can create inventory and purchase-obligation losses; open frameworks lower entry barriers. **S/J** [N2, C8] |
| O3 | Financing | NVIDIA no longer receives uniquely favorable financing or collateral treatment because accelerator assets are interchangeable and depreciate economically through competition. | Lenders already dispute long GPU revenue lives; rival vendors are creating similar financing structures. **View/J** [C4, V1] |
| O3 | Moat beyond period 10 | **No company-wide CUDA moat remains beyond period 10.** Some graphics, automotive qualification, patents and application niches survive, but no barrier protects current Data Center economics. | PyTorch and Torch TPU demonstrate portability mechanisms; current NVIDIA depth argues against rapid failure. **S/J** [N1, C3, C8] |
| O4 | Revenue | AI remains useful, but model/application cash generation and infrastructure utilization do not cover the full cost of planned capacity. Orders fall abruptly and recover only from a smaller installed base. | NVIDIA says less-capitalized customers lack financing; CoreWeave discloses concentrated revenue, heavy debt and ongoing losses. **S/J** [N2, C7] |
| O4 | Costs | Inventory, purchase obligations, receivables, investments and possibly guarantees are impaired; lower volume underabsorbs support and roadmap costs. | NVIDIA’s prior export-control charges show commitment losses are possible; Cisco’s demand reversal produced inventory and restructuring charges. **S/J** [N1–N2, C10] |
| O4 | Reinvestment | Supply commitments exceed revised demand; ecosystem equity and infrastructure support are curtailed; cash is redirected from expansion to working capital and obligation settlement. | Current commitments span supply, leases, cloud services and equity investments; Cisco is the historical mechanism comparable. **S/J** [N3, C10] |
| O4 | Financing | Capital providers require stronger guarantees or stop funding weaker counterparties. Some capacity transfers to stronger owners, but NVIDIA or its partners absorb losses during the transfer. | CoreWeave’s filing and Reuters’ lender interviews identify refinancing, collateral and concentration risks; conditional structures mitigate them. **S/View/J** [C7, V1] |
| O4 | Moat beyond period 10 | CUDA may remain structural, but it cannot protect aggregate demand or prevent financial losses. Scarce-supply reservation ceases to be a moat during overcapacity. | Cisco retained networking relevance despite a severe inventory cycle; NVIDIA’s research-stage supply moat was explicitly outcome-dependent. **S/J** [C10, N1] |
| O5 | Revenue | Permitted-market demand remains viable, but controlled geographies, customers, models or system sizes become inaccessible, and foreign ecosystems gain protected demand. | NVIDIA says controls have harmed its position, encouraged alternatives and effectively foreclosed China Data Center compute. **S** [N2] |
| O5 | Costs | Multiple compliant products, inspections, tariffs, tracking, legal work and duplicated regional stacks increase costs and slow launches. | NVIDIA describes burdensome licensing, possible mandatory features, compliance costs and regulator requests. **S/J** [N2] |
| O5 | Reinvestment | More R&D is spent on compliant variants and supply-chain redundancy; some inventories and commitments become unusable after policy changes. | H20/H200 charges and AMD’s MI308 charge provide direct comparable evidence. **S** [N1–N2, C5] |
| O5 | Financing | Government rules restrict counterparties, collateral locations, cloud clusters or model support. Financing remains available in permitted markets but is geographically fragmented. | NVIDIA discloses restrictions on foreign GPU clusters and possible downstream-use controls. **S/J** [N2] |
| O5 | Moat beyond period 10 | CUDA and full-stack barriers persist in permitted markets but are weakened globally as protected regional alternatives accumulate users and applications. | NVIDIA identifies Huawei and foreign internal solutions as competitors and warns that controls encourage design-outs. **S/J** [N1–N2] |
| O6 | Revenue | A severe demand collapse and counterparty defaults remove enough sales and cash receipts that ordinary going-concern operations cannot support contractual obligations. | No current evidence establishes this; it is the remote combination of risks already disclosed. **J** [N2–N3] |
| O6 | Costs | Guarantee calls, settlement of supply and lease commitments, credit losses, restructuring expenses and asset impairments dominate operating costs. | NVIDIA discloses the mechanisms and maximum exposures, but no guarantee payments to date. **S/J** [N3] |
| O6 | Reinvestment | Growth investment stops; viable assets and stakes are sold, commitments are rejected or renegotiated, and only essential R&D is preserved. | CoreWeave describes asset sales, refinancing or restructuring as potential responses if resources are insufficient. **Comparable/J** [C7] |
| O6 | Financing | Capital markets close to NVIDIA or demand punitive security; creditor concessions, major dilution or formal proceedings are required. | Current NVIDIA profitability argues strongly against this. CoreWeave provides evidence of how highly financed infrastructure can become refinancing-dependent, not evidence that NVIDIA is presently distressed. **S/J** [N3, C7] |
| O6 | Moat beyond period 10 | No moat is credited to common shareholders in restructuring valuation; technology and software may retain value for creditors or an acquirer. | A valuable platform does not prevent financial restructuring when fixed obligations exceed liquidity. **J** |

## Possibilities

| Possibility | Evidence, cited | Result (drives ID, conditions ID, or rejected) and why |
|---|---|---|
| AI applications generate enough independent revenue to support repeated infrastructure cycles | Microsoft reports paid Copilot adoption; Alphabet reports AI-related Cloud revenue and increased Search usage; NVIDIA channels continue expanding. Management does not disclose standardized customer returns. [N3, C1, C3] | **Drives O1** and is necessary for **O2**. It is rejected in **O4**. |
| Custom accelerators capture stable inference and selected training workloads | Trainium runs much of Bedrock inference; Microsoft expects greater Maia use; Alphabet is selling TPU systems externally; OpenAI and Broadcom developed a custom accelerator. [C1–C4, C6] | **Drives O2.** It is not treated as O1’s bear tail because it creates a structurally bifurcated industry. |
| Open compilers make hardware choice interchangeable | PyTorch supports several accelerator families and third-party backends; Torch TPU uses familiar PyTorch tools. [C3, C8] | **Drives O3** only if portability becomes economic parity in production. Today it is evidence of possibility, not established moat failure. |
| CUDA remains the default despite custom chips | NVIDIA reports a large developer/library ecosystem; server and cloud availability is broad; CoreWeave customers specify NVIDIA GPUs. [N1, C7] | **Drives O1**; **conditions O2** for general-purpose workloads. |
| NVIDIA’s financing creates durable incremental demand | NVIDIA says partners have demand but lack financing and that commitments fall as third parties consume capacity. [N2–N3] | **Conditions O1/O2.** Not a new moat: capital is replicable, Broadcom and AMD use similar structures, and financing protects economics only when underlying customers can repay. [C4–C5] |
| NVIDIA-supported demand proves self-referential | Equity investments, cloud purchases, revenue sharing, extended terms, leases and guarantees connect NVIDIA to customers’ funding. [N2–N3] | **Drives O4** if end-user receipts fail to replace ecosystem capital; insufficient evidence to allege improper accounting or artificial revenue. |
| Supply commitments secure a durable availability advantage | NVIDIA increased multi-year memory commitments while HBM suppliers report constrained capacity and long-term agreements. [N3, C9] | **Conditions O1/O2.** Rejected as an unconditional moat because it reverses into stranded cost under O4. |
| An abrupt supply and inventory reversal resembles the networking bust | Cisco secured long-lead components and financed customers, then recorded inventory and restructuring charges after demand fell. [C10] | **Supports O4’s mechanism**, not its probability by analogy alone; NVIDIA’s economics and counterparties differ materially. |
| Hyperscaler self-financing insulates the whole cycle | Microsoft and Alphabet possess substantial operating cash generation, while investor commentary separates them from leveraged neoclouds. [C1, C3, V2–V3] | **Conditions O1/O2** but rejected as protection for all NVIDIA demand because labs and neoclouds require external capital. |
| Neocloud defaults do not destroy compute demand because assets transfer to stronger owners | Titan argues failed assets can be acquired and operated by stronger balance sheets; CoreWeave customers contractually demand NVIDIA GPUs. [C7, V3] | **Conditions O4** by limiting long-run demand destruction, but does not prevent losses on receivables, commitments, collateral or guarantees during transfer. |
| China reopens materially | NVIDIA made limited Hopper shipments after prior exclusion, but current rules and Chinese policy remain unstable. [N2–N3] | **Conditions O1/O2** by enlarging accessible demand. Rejected as a separate outcome because it changes scale rather than the industry structure. |
| Export controls and antitrust remedies spread beyond China | NVIDIA faces global information requests and warns that controls may affect gaming, networking, models, clusters and foreign markets. [N2] | **Drives O5** if policy becomes the dominant constraint; otherwise a condition in every outcome. |
| The governance investigation causes leadership or government-access impairment | Huang was reinstated, but the independent investigation continues and new compliance oversight was created. [N4] | **Conditions O5.** Rejected as a separate outcome absent evidence of sustained operating impairment or a binding government remedy. |
| Hugging Face becomes a new distribution moat | NVIDIA agreed to acquire the platform but committed to openness and support for other silicon. [N5] | **Conditions O1** if it improves distribution and tooling. A new moat is **rejected for now** because no protected economic benefit has been demonstrated and neutrality limits foreclosure. |
| Automotive, robotics and edge become major independent pillars | NVIDIA has established platforms and developer activity outside Data Center, but current revenue remains dominated by Data Center. [N1, N3] | **Conditions O1/O2** and provides diversification; rejected as a separate outcome because evidence does not yet show a distinct company-wide earnings engine. |
| Algorithmic and hardware efficiency reduce required spending | NVIDIA, Amazon, Microsoft and Alphabet all claim significant performance or token-cost improvements. [N3, C1–C3] | **Conditions all going-concern outcomes.** It supports O1 if lower costs induce more usage, O2/O3 if efficiency favors specialized chips, and O4 if spending falls faster than usage expands. |
| A recession or interest-rate shock ends the AI buildout | Financing commentary identifies interest and refinancing sensitivity, especially among neoclouds. [C7, V1–V3] | **Not an outcome.** It is a condition that raises O4/O6 severity; the rules require broad shocks to remain inside company outcomes. |
| Product-transition defects or delays cause a weak cycle | NVIDIA discloses yield, quality, warranty and transition risks associated with complex rack systems. [N1–N2] | **Condition within O1–O5**, not a separate outcome unless it enables durable open-stack displacement under O3. |
| Gross margins fall as rack systems and memory become a larger part of revenue | NVIDIA’s gross margin has already varied with system mix, export charges and architecture ramps; suppliers are capturing scarcity economics. [N1, N3, C9] | **Condition within outcomes**, not an independent cause: limited in O1, structural in O2/O3, cyclic in O4 and compliance-driven in O5. |
| Formal default or restructuring | NVIDIA’s gross commitments and guarantees create a nonlinear tail, but present profitability, liquidity, conditionality and phased activation argue strongly against near-term distress. [N2–N3] | **Drives O6**, retained separately under the stage rule despite its remote probability. |