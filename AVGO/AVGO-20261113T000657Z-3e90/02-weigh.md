# Broadcom Inc. (AVGO) — Weigh Stage

**Evidence cutoff and valuation date: November 12, 2026.** All online sources were retrieved November 12, 2026, between 18:07 and 18:38 CST. Amounts are USD unless stated otherwise. **S** denotes a sourced fact, **D** a reproduced calculation, and **J** a judgment.

No market quote, analyst estimate, consensus forecast, price target or reverse DCF entered the outcome selection.

## Correction to the research stage

The research report mislabeled Broadcom’s Q4 FY2026 66% guidance as an adjusted EBITDA margin. The filed earnings release says **non-GAAP operating income of approximately 66% of projected revenue**. This correction is applied here. [Broadcom, Q3 FY2026 results, “Fourth Quarter Fiscal Year 2026 Business Outlook”](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000076/avgo-08022026x8kxex99.htm).

## Baseline carried forward

The research-stage TTM baseline remains:

- Revenue: **$89.104 billion D**
- Common net income: **$38.265 billion D**
- D&A: **$8.764 billion D**
- Capex: **$1.250 billion D**
- Current working-capital investment: **$11.018 billion D**
- Other identified reinvestment: **$0.287 billion D**
- Net borrowing: **$(4.721) billion D**
- Preliminary unnormalized owner cash: **$29.753 billion D**, or **33.39% of revenue D**

The owner-cash margin is not normalized for unusual tax items and does not reflect the full prospective AI-rack commitments. SBC remains expensed in net income and is not added back.

Calculations and the probability check are reproducible in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261113T000657Z-3e90/workings/02-weigh-outcomes.ps1).

## Investigation of the decisive mechanisms

### 1. Demand has moved beyond announcements, but the FY2027–FY2028 targets still require an unprecedented ramp

Broadcom reported Q3 revenue of $29.591 billion, including $16.7 billion of AI semiconductor revenue, up 221% year over year. Q4 guidance was $34.8 billion of total revenue and $21.7 billion of AI revenue. These are near-term operating facts and guidance rather than an analyst thesis. [Broadcom, Q3 FY2026 results, financial highlights and outlook](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial).

On the September 2 earnings call, management said:

- FY2026 AI revenue was expected to reach approximately **$58 billion**.
- FY2027 AI revenue was expected to double to approximately **$115 billion**.
- FY2028 AI revenue was expected to double again to approximately **$230 billion**.
- Six XPU customers were active; XPU shipments had increased more than 3.5 times year over year and represented 73% of Q3 AI revenue.
- Management had secured supply for its stated outlook but acknowledged that actual deployment depends on completed sites, power, shells, HBM, substrates and other components.

The figures are management forward statements reproduced in a contemporaneous transcript and can be checked against Broadcom’s archived webcast; they are not adopted automatically as outcome assumptions. [Broadcom, Q3 FY2026 webcast archive](https://investors.broadcom.com/events/event-details/q3-2026-broadcom-earnings-conference-call); [Q3 call transcript, prepared remarks and analyst Q&A, lines 240–290](https://www.fool.com/earnings/call-transcripts/2026/09/09/broadcom-avgo-q3-2026-earnings-call-transcript/).

The underlying programs are increasingly observable:

- Broadcom and Google entered a long-term agreement for future TPU generations and a supply-assurance agreement for networking and other rack components through as late as 2031. Anthropic’s initial expanded access was approximately 3.5 GW beginning in 2027, explicitly conditional on Anthropic’s continued commercial success. [Broadcom, April 6, 2026 Form 8-K, Item 8.01](https://investors.broadcom.com/static-files/c906d370-921b-4bc2-bb7b-57877dfcf1ae).
- Broadcom and Meta announced a multi-generation MTIA partnership through 2029, beginning with more than 1 GW and intended to expand to multiple gigawatts. [Broadcom and Meta, April 14, 2026 partnership announcement](https://investors.broadcom.com/news-releases/news-release-details/broadcom-announces-extended-partnership-meta-deploy-technology).
- OpenAI and Broadcom produced working Jalapeño engineering samples and described a multi-generation platform, with initial deployment planned by the end of 2026. [OpenAI, “Jalapeño’s first results”](https://openai.com/index/jalapeno-first-results/); [Broadcom, June 24, 2026 announcement](https://investors.broadcom.com/news-releases/news-release-details/openai-and-broadcom-unveil-llm-optimized-intelligence-processor).
- The original OpenAI deployment announcement covered 10 GW through 2029, but described the rack deployment agreement as a **term sheet**, not a fully disclosed fixed purchase order. [OpenAI, October 13, 2025 strategic collaboration, deployment terms](https://openai.com/index/openai-and-broadcom-announce-strategic-collaboration/).

The evidence therefore supports both a renewed platform outcome and a finite contract-harvest outcome. It does not support treating all announced gigawatts as certain FY2028 revenue.

### 2. Anthropic’s credit has strengthened sharply, but its fixed obligations have grown even faster

Anthropic’s latest prospectus materially reduces the probability of immediate default:

- Nine-month 2026 revenue was **$33.242 billion**, up from $2.545 billion.
- Q3 revenue was $16.956 billion.
- Nine-month operating loss was $1.260 billion, while company-defined adjusted operating income was $4.081 billion.
- Q3 adjusted operating margin was 15%, although GAAP operating margin was negative 3%.
- Operating cash flow was **$6.6 billion** for the first nine months.
- Cash was $95.6 billion, short-term investments $36.3 billion and unused credit availability $14.8 billion at September 30.
- No customer represented more than 10% of revenue.
- The proposed IPO and concurrent private placement were expected to produce approximately **$84.6 billion of net proceeds**, if completed.

Sources: [Anthropic, November 10, 2026 Form S-1/A, MD&A lines 12,927–13,050](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm); same filing, liquidity lines 13,853–13,997; operating-cash-flow lines 14,498–14,515; offering summary lines 1,595–1,614.

Contrary evidence in the same filing is substantial:

- Aggregate compute and infrastructure commitments were **$900.9 billion**, including $451.6 billion expected before 2031 and $70.7 billion due within 12 months.
- Broadcom and financing-entity equipment leases require approximately **$161.2 billion** of rent, excluding interest.
- The leases are generally non-cancellable during their five-year term except by the lessor following default.
- An uncured default can accelerate a substantial portion of Anthropic’s obligations.
- $42 billion of 9% convertible-note capacity could fund rent obligations, but none was outstanding at September 30, and availability can be restricted following default.

Sources: [Anthropic Form S-1/A, contractual commitments lines 689–702 and 14,583–14,694](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm); same filing, infrastructure-lease and note-purchase-agreement sections.

Anthropic’s pending capital raise and positive operating cash flow make near-term payment failure less likely. Its fixed commitments, reliance on continued extraordinary revenue expansion and exposure to compute overcapacity keep contract impairment and default as genuine tails.

### 3. Third-party financing reduces Broadcom’s initial cash burden but does not transfer all residual-value risk

Broadcom’s financing structure has progressed beyond a concept:

- The June AI XPV platform began with a **$35 billion** tranche for more than 1 GW of Anthropic infrastructure and was designed to support more than 20 GW for Anthropic and OpenAI through 2028. [Broadcom, Apollo and Blackstone, June 9, 2026 XPV announcement](https://investors.broadcom.com/news-releases/news-release-details/broadcom-apollo-and-blackstone-establish-landmark-strategic).
- On October 26, Bank of America, Citi, Morgan Stanley and Blackstone announced a **$63 billion SPV financing** for Broadcom-based systems leased to Anthropic, with deliveries expected from calendar 2027. [Broadcom and financing partners, October 26, 2026 announcement](https://investors.broadcom.com/news-releases/news-release-details/bank-america-blackstone-citi-and-morgan-stanley-announce).
- Broadcom’s October 27 8-K nevertheless provides residual-value support. If the customer defaults, Broadcom’s liability equals the difference between 72.5% of lease amounts outstanding and the realized rack value. Maximum undiscounted exposure is approximately **$43 billion**. [Broadcom, October 27, 2026 Form 8-K, Item 2.03, lines 79–84](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm).

Third-party lenders independently underwriting the assets is favourable evidence. The structure is not non-recourse to Broadcom, however. Custom racks may have lower resale value than general-purpose systems, and Broadcom’s liability grows as equipment is deployed before declining with customer payments.

Financing assumptions therefore differ across the outcomes:

- O1 and O2 assume SPVs fund most racks and no Broadcom backstop payment is required.
- O3 assumes Broadcom temporarily bridges delayed receipts with cash and modest net borrowing.
- O4 assumes an impairment, rack-support payment or lease assumption, but Broadcom retains ordinary financing access.
- O5 assumes customer default, poor asset recovery and restricted financing access, requiring a separate restructuring valuation.

### 4. Site readiness and supply are separate from customer demand

Management said demand exceeded the $115 billion FY2027 outlook, but also said it had reduced the forecast to what it believed could actually be produced and deployed. The constraints include:

- Land, power, permitted shells and completed data centers
- Leading-edge wafers
- HBM and system memory
- Substrates and advanced packaging
- EML, CW and VCSEL lasers
- Customer and financing-partner readiness

Broadcom plans to begin using its Singapore substrate facility in FY2027 and said it was more than tripling certain optical-component capacity. These steps mitigate supply constraints but also raise capex above the historical baseline. [Broadcom Q3 call transcript, analyst Q&A lines 285–390](https://www.fool.com/earnings/call-transcripts/2026/09/09/broadcom-avgo-q3-2026-earnings-call-transcript/).

Broadcom’s own Q3 filing reported $126.821 billion of purchase commitments, largely inventory-related. Thus, a delayed deployment can produce materially lower owner cash even if contracts are ultimately honored: inventory, supplier advances and receivables remain funded while revenue recognition and customer payments move out. [Broadcom, Q3 FY2026 Form 10-Q, Note 10, filing pp. 20–21](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

This supports O3 as a separate mechanism from O4: O3 is a timing and deployment problem without contract impairment; O4 involves reduced contractual recovery or write-down.

### 5. Customers are deliberately multi-vendor

Broadcom’s custom silicon is not the customers’ only compute path:

- OpenAI has a separate NVIDIA letter of intent for at least 10 GW and a potential NVIDIA investment of as much as $100 billion as systems deploy. [NVIDIA and OpenAI, September 22, 2025 announcement](https://investor.nvidia.com/news/press-release-details/2025/OpenAI-and-NVIDIA-Announce-Strategic-Partnership-to-Deploy-10-Gigawatts-of-NVIDIA-Systems/default.aspx).
- OpenAI and AMD have a definitive multi-generation agreement for 6 GW, beginning with 1 GW in the second half of 2026. [AMD and OpenAI, October 6, 2025 Form 8-K exhibit](https://ir.amd.com/financial-information/sec-filings/content/0001193125-25-230895/0001193125-25-230895.pdf).
- Anthropic and AMD announced as much as 2 GW from 2027 and a multi-year engineering collaboration. [AMD and Anthropic, July 22, 2026 announcement](https://newsroom.amd.com/news/amd-anthropic-strategic-partnership/).
- Anthropic says it runs workloads on AWS Trainium, Google TPUs and NVIDIA GPUs, matching workloads to different platforms. [Anthropic, April 6, 2026 compute announcement](https://www.anthropic.com/news/google-broadcom-partnership-compute).
- OpenAI likewise describes maintaining choice across AMD, Broadcom, NVIDIA, AWS and other providers to preserve performance and pricing leverage. [OpenAI, “The full stack behind abundant intelligence,” August 25, 2026](https://openai.com/index/the-full-stack-behind-abundant-intelligence/).
- MediaTek reported a second custom accelerator targeted for volume production in Q1 2028 and is offering custom XPUs with NVIDIA NVLink support. [MediaTek, Q3 2026 earnings transcript, custom-silicon section](https://www.mediatek.com/hubfs/MediaTek-Assets/Pdfs/Quarterly%20Earnings%20Release/2026/Quarterly%20Earnings%20Release-2026Q3/%E8%AA%AA%E6%98%8E%E6%9C%83%E9%80%90%E5%AD%97%E7%A8%BF.pdf).

Multi-sourcing does not mean Broadcom loses current contracts; several platforms are being deployed simultaneously. It does mean that completing today’s commitments does not establish a perpetual share. This is the causal distinction between O1 and O2.

Broadcom’s strongest contrary evidence is its multi-generation Google agreement through 2031 and Meta agreement through 2029. Those contracts make a wholesale custom-XPU displacement outcome less likely than a gradual multi-vendor plateau.

### 6. VMware provides a cash cushion, but migration pressure remains observable

Q3 infrastructure-software revenue was **$8.752 billion**, up 29% year over year. Management reported 15% ARR growth and guided to approximately $8.7 billion for Q4. Broadcom’s 10-Q attributed the increase principally to VMware Cloud Foundation and license revenue from contracts without termination rights. [Broadcom Q3 release, segment table](https://investors.broadcom.com/node/64671/pdf); [Broadcom Q3 Form 10-Q, MD&A pp. 23–31](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

Nutanix’s annual report confirms both sides of the mechanism. It sees an opportunity from Broadcom’s VMware pricing, licensing, support and partner changes, but says migrations can take several waves and may be abandoned because of cost, disruption, hardware requirements or operational risk. [Nutanix, FY2026 annual report, “Broadcom’s changes to VMware,” filing lines 3,740–3,750](https://www.sec.gov/Archives/edgar/data/1618732/000119312526426851/ntnx_fy26_ars.pdf).

Therefore:

- VMware is not assigned an independent outcome that overlaps every AI path.
- Positive ARR and high switching costs are conditions supporting O1–O3.
- Accelerated workload migration lowers software revenue and owner-cash margins within O3–O5.
- VMware Private AI Cloud and AI Factory announcements remain product initiatives, not separate outcome mechanisms, until disclosed adoption demonstrates incremental cash economics.

### 7. Non-AI semiconductor contracts reduce, but do not remove, concentration

Broadcom and Apple entered agreements to develop and supply multiple generations of custom ASIC products through 2031. Apple separately said the arrangement would support a $1.5 billion Broadcom facility investment in Colorado. [Broadcom, July 6, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1730168/000119312526295589/d84378d8k.htm); [Apple, July 8, 2026 supplier announcement](https://www.apple.com/newsroom/2026/07/apple-to-increase-spend-with-broadcom-to-produce-billions-more-us-chips/).

This supports an approximately stable $16–19 billion FY2028 non-AI semiconductor range in the non-impairment outcomes. It does not justify a separate high-growth outcome: Q4 non-AI semiconductor guidance was only approximately $4.3 billion, up 5% sequentially.

### 8. Tax, export controls, regulation and management transition are conditions, not separate outcomes

Management guided to a 16% non-GAAP tax rate for FY2026, while preferential arrangements expire in Malaysia in 2028 and Singapore in 2030. Export rules, tariffs, antitrust remedies and environmental/permitting constraints can change owner cash or deployment timing, but no pending action found in the primary record creates a non-overlapping company-wide mechanism. They enter each outcome’s margins or timing.

Amie Thuener’s June 2026 CFO appointment is observable, but no primary evidence indicates a strategy change. It is therefore rejected as an independent outcome.

## Candidate disposition

| Candidate mechanism | Disposition | Reason |
|---|---|---|
| Repeated custom-XPU and networking renewals | Retained as O1 | Physical shipments, working silicon, multi-generation Google/Meta agreements and customer financing support continued renewals |
| Fulfil current contracts, then customers diversify | Retained as O2 | Current commitments are credible, but every major lab is deliberately multi-vendor and design lock-in ends at the next generation |
| Data-center and supply delay without cancellation | Retained as O3 | Management itself identifies land, power, shells, HBM and substrates as deployment constraints |
| Customer curtailment/default with Broadcom remaining solvent | Retained as O4 | Non-cancellable leases and $43 billion support create impairment exposure, but Broadcom and its customers currently have substantial liquidity |
| Default severe enough to force restructuring | Retained separately as O5 | Required by policy and economically different from an operating impairment |
| Independent VMware collapse | Condition inside O3–O5 | It can occur alongside any AI path; making it separate would overlap tails |
| General recession, cyber incident, export control or tax shock | Condition inside outcomes | Cross-cutting shocks rather than distinct supported mechanisms |
| Broad AI market disappearance | Merged into O4/O5 | No primary evidence supports a separate demand-vanishing mechanism; customer credit and contract recovery are the observable route to damage |
| NVIDIA/AMD/MediaTek competition | Drives O2 and conditions O1–O4 | It changes renewal and share after current design cycles rather than voiding existing deliveries automatically |
| VMware private-AI product announcements | Condition, not an outcome | Product availability is established; incremental adoption and owner cash are not |
| Analyst EPS forecasts and price targets | Rejected | Prohibited external estimates and valuation outputs |

## Economic sizing for the model stage

The FY2028 ranges are judgments anchored to management’s $230 billion AI target, the $34.8 billion annualized Q4 software run rate, and the $17.2 billion annualized Q4 non-AI semiconductor run rate. They size the mechanisms; they are not DCF schedules.

| ID | FY2027 AI revenue | FY2028 AI revenue | FY2028 software | FY2028 non-AI semiconductor | FY2028 total revenue |
|---|---:|---:|---:|---:|---:|
| O1 | $105–120B J | $215–250B J | $34–38B J | $17–19B J | **$266–307B D** |
| O2 | $95–115B J | $180–230B J | $32–36B J | $16–19B J | **$228–285B D** |
| O3 | $70–95B J | $105–170B J | $31–35B J | $16–18B J | **$152–223B D** |
| O4 | $40–75B J | $45–100B J | $26–32B J | $15–18B J | **$86–150B D** |
| O5 | Not meaningful as a normal operating forecast | Not meaningful | Assets and contracts enter a restructuring valuation | Same | Separate workout valuation |

O1 and O2 can overlap in FY2028 revenue because their distinction is what happens **after** the current contracts: renewed generations in O1 versus a finite harvest in O2.

### Owner-cash margins

Every margin uses:

\[
\text{common NI}+\text{D\&A}-\text{capex}-\text{WC investment}
-\text{other reinvestment}+\text{net borrowing}.
\]

The component assumptions below are percentages of revenue and judgments. Net income remains after interest, SBC, minority claims and tax; SBC is not added back.

| Outcome phase | Low bridge | High bridge | Owner-cash margin |
|---|---|---|---:|
| O1 ramp | 30 NI + 6 D&A − 4 capex − 8 WC − 2 other + 0 borrowing | 36 + 6 − 3 − 7 − 1 + 0 | **22–31% D** |
| O1 post-ramp | 35 + 4 − 3 − 2 − 1 + 0 | 40 + 4 − 2 − 1 − 0.5 + 0 | **33–40.5% D** |
| O2 contract delivery | 31 + 6 − 3 − 7 − 1 + 0 | 37 + 6 − 2.5 − 5 − 0.5 + 0 | **26–35% D** |
| O2 post-harvest | 34 + 4 − 2 − 2 − 1 + 0 | 39 + 4 − 1.5 − 1 − 0.5 + 0 | **33–40% D** |
| O3 delay | 24 + 7 − 4 − 14 − 3 + 2 | 30 + 7 − 3 − 10 − 2 + 2 | **12–24% D** |
| O3 recovery | 30 + 5 − 3 − 2 − 1 − 1 | 36 + 5 − 2 − 1 − 1 − 2 | **28–35% D** |
| O4 stress | −5 + 7 − 2 − 5 − 20 + 5 | 10 + 7 − 2 − 0 − 15 + 5 | **−20% to 5% D** |
| O4 recovery | 20 + 6 − 2 − 0 − 1 − 5 | 27 + 6 − 2 − 0 − 1 − 5 | **18–25% D** |
| O5 pre-workout | −30 + 8 − 1 − 5 − 50 + 0 | −10 + 8 − 1 − 5 − 30 + 0 | **−78% to −38% D** |

Interpretation:

- O1 carries more growth reinvestment than O2, so its near-term owner-cash margin can be lower despite higher revenue.
- O2 produces stronger post-contract cash conversion because inventory and receivables unwind without funding another comparable expansion.
- O3 assumes net borrowing equal to 2% of revenue during the delay and subsequent repayment of 1–2%; SPV/customer payments eventually arrive.
- O4 assumes 5% net borrowing during the impairment period and later repayment, with “other reinvestment” representing cash used to support or assume racks—not a second add-back for non-cash write-downs.
- O5 assumes ordinary borrowing becomes unavailable. Its economics must be valued through recoveries and claims rather than a normal going-concern DCF.

## Probability judgment

The decision sequence prevents overlapping tails:

1. An uncured customer default plus poor rack recovery and loss of ordinary financing that forces restructuring is O5.
2. A cancellation, default or contract impairment without Broadcom restructuring is O4.
3. If contracts remain enforceable but material deployment moves beyond the stated site schedule, it is O3.
4. If deployments occur substantially on schedule and customers award repeat generations beyond the current commitments, it is O1.
5. Timely delivery without sustained repeat-generation share is O2.

The unconditional probabilities are:

- Timely-delivery branch, O1 + O2: **66% D**
- No-contract-impairment branch, O1 + O2 + O3: **87% D**
- Contract impairment or workout, O4 + O5: **13% D**
- Formal workout alone: **3% J**

They were assigned directly from the evidence and sum to exactly **1.00** using decimal arithmetic; they were not rescaled.

There is no change log because the research stage set no outcomes, probabilities or values. This is the initial outcome set.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Platform renewal** | Google, Meta, OpenAI, Anthropic and other XPU customers deploy substantially on schedule; Broadcom keeps repeat-generation XPU designs and networking attachment. FY2028 total revenue $266–307B; owner cash 22–31% during the rack/inventory build, rising to 33–40.5% as working capital converts. SPVs provide rack funding; no backstop cash payment; no net borrowing assumed. VMware ARR remains positive or stable and offsets ordinary non-AI cyclicality. | **0.30** | Support: Q3 AI revenue already $16.7B; working TPU8i/Jalapeño shipments; Google contract through 2031; Meta through 2029; Apple through 2031; committed SPV funding; Anthropic and OpenAI capital raises. Contrary: $230B FY2028 AI revenue requires another doubling at enormous scale, customer multi-sourcing, site/power constraints and renewed design wins after each generation. | FY2027–FY2029 customer shipments; next-generation Google/Meta/OpenAI/Anthropic awards; AI networking attachment; Broadcom RPO conversion and repeat contracts extending beyond current deployment schedules |
| O2 | **Contract harvest** | Current Google, Meta, Anthropic and OpenAI programs are largely delivered, but customers preserve bargaining power through NVIDIA, AMD, MediaTek and internal designs. Broadcom harvests the present design cycle without maintaining the same growth after FY2028. FY2028 total revenue $228–285B; owner cash 26–35% during delivery and 33–40% after working capital unwinds. Third-party financing remains available and no backstop is drawn. VMware pricing offsets gradual workload migration rather than producing a second growth platform. | **0.36** | This gives equal weight to the reality of current contracts and the finite duration of design-cycle lock-in. Multi-vendor strategies are explicitly confirmed by OpenAI and Anthropic, while Broadcom’s long-term Google/Meta contracts protect substantial current business. It is more likely than indefinite platform renewal because customers are intentionally avoiding dependence on one architecture or supplier. | Completion of FY2027–FY2028 deployments followed by FY2029–FY2031 design allocations, Broadcom share of succeeding TPU/MTIA/OpenAI generations, and whether AI revenue remains durable after the current committed build |
| O3 | **Deployment deferral** | End demand and contracts survive, but land, power, permitted shells, HBM, substrates, financing or installation delays move a material portion of FY2027–FY2028 racks into FY2029–FY2030. FY2028 total revenue is $152–223B. Inventory, receivables and supplier advances hold owner cash to 12–24% during the delay; it recovers to 28–35% when deployments and payments catch up. Broadcom uses cash and net borrowing of roughly 2% of revenue temporarily. VMware remains a cash cushion. | **0.21** | Management itself says site readiness—not demand alone—dictates timing and has forecast fewer shipments than the announced gigawatts imply. $126.8B of purchase commitments magnifies delay costs. Against this, sites and initial deployments are already under way, supply is said to be secured, and $35B/$63B financing tranches are committed. | Quarterly inventory, AR, contract assets, factoring, rack “ready for service” dates, customer rent commencement, power/site completion, and whether FY2027 AI revenue remains materially below the $115B target without cancellation or impairment |
| O4 | **Contract impairment** | One or more frontier labs curtail, amend or default on material commitments; Broadcom assumes or supports racks, writes down custom inventory or pays under a backstop, but software cash flow and ordinary borrowing prevent restructuring. AI revenue settles at $45–100B in FY2028 and total revenue at $86–150B. Owner cash is −20% to 5% during impairment and recovers to 18–25%. Dividends or buybacks may be reduced to repay bridge financing. VMware migration pressure can compound, but does not define, the outcome. | **0.10** | Anthropic has $900.9B of compute commitments, $70.7B due in 12 months and $161.2B of Broadcom-related rent; OpenAI’s Broadcom rack deployment began as a term sheet. Broadcom’s latest support is $43B. Against this, Anthropic has $131.8B cash and investments, positive operating cash flow, expected $84.6B offering proceeds, and third-party SPVs; OpenAI raised $122B and the broader customer set includes well-capitalized Google and Meta. | Anthropic IPO completion and proceeds; quarterly lease payments; amendments, defaults, restricted-cash draws, Broadcom guarantee accruals or payments, inventory impairments, OpenAI purchase commitments and customer credit disclosures |
| O5 | **Capital workout** | An uncured frontier-lab default combines with poor resale value for custom racks, loss of SPV/refinancing access and inadequate software cash flow. Broadcom must assume leases or fund support at a scale that forces dividend suspension, asset sales, covenant amendments, distressed exchange or formal restructuring. Pre-workout owner cash is below −30%; a normal revenue/margin DCF is not used. Creditor and equity recoveries are valued separately. | **0.03** | It is kept separate because default/restructuring is economically distinct. The $43B maximum backstop, $61.1B existing debt principal and bespoke rack residual risk establish a possible mechanism. The probability is limited by Broadcom’s current cash generation, long debt maturity profile, third-party first- and second-lien capital, Anthropic’s liquidity and proposed offering, and several solvent hyperscale customers. | An uncured payment default, acceleration of lease obligations, material Broadcom backstop payment, inability to refinance, covenant amendment, dividend suspension tied to liquidity, distressed exchange, bankruptcy or other court-supervised restructuring |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| FY2027 AI revenue of $115B and FY2028 of $230B | Management on Q3 call; analyst questions on deliverability | Broadcom webcast and call transcript, prepared remarks lines 259–290; Q3 filed release confirms the preceding $58B FY2026 trajectory | **Drives O1; conditions O2–O3.** It is a management target, not an adopted forecast. Repeat designs and deployment capacity decide whether it is a platform or a finite harvest |
| Land, power, shells, HBM and substrate bottlenecks | Morgan Stanley, Truist and Goldman Sachs call Q&A | Management acknowledged these constraints and described Singapore substrate/optics expansion; Broadcom has $126.8B of purchase commitments | **Drives O3.** Demand can remain valid while revenue and cash are deferred |
| Backstop size and rack residual value | Melius analyst Q&A; subsequent company filing | October 27 8-K discloses 72.5% residual-value formula and $43B maximum exposure | **Drives O4 and O5.** The filing confirms the exposure; whether a payment occurs separates impairment from workout |
| $63B Anthropic SPV financing | Company and financing-partner announcement | Committed first- and second-lien financing; Broadcom supplies residual-value support; deliveries expected in 2027 | **Conditions O1–O5.** It improves delivery funding but does not eliminate Broadcom’s tail exposure |
| Anthropic commercial growth and IPO | News and company announcements; management cited expected IPO in Q&A | Anthropic S-1/A: $33.2B nine-month revenue, $6.6B OCF, $131.8B cash/investments and estimated $84.6B offering proceeds | **Supports O1–O3 and lowers O5.** IPO proceeds remain prospective until closing |
| Anthropic’s $900.9B compute commitments | News and practitioner discussion | Anthropic S-1/A: $451.6B before 2031, $70.7B next 12 months, $161.2B Broadcom-related rent | **Drives O4–O5.** Primary filing verifies the balance-sheet concern but also discloses liquidity |
| OpenAI 10GW Broadcom collaboration | Company announcement and press coverage | OpenAI/Broadcom term sheet for racks through 2029; working Jalapeño samples and multi-generation roadmap | **Drives O1–O2; conditions O3.** Silicon execution is demonstrated, but the original rack document is a term sheet |
| OpenAI financing capacity | Company announcement | OpenAI closed $122B of committed capital in March 2026 | **Conditions O1–O4.** It reduces credit risk but does not establish allocation to Broadcom |
| OpenAI/NVIDIA and OpenAI/AMD deployments | Competitor announcements and analyst discussion | NVIDIA: at least 10GW letter of intent; AMD: definitive 6GW multi-generation agreement | **Drives O2.** Multi-sourcing limits assumptions of permanent Broadcom share; it does not cancel Broadcom deployments |
| Anthropic/AMD deployment and use of Trainium/NVIDIA | Competitor and Anthropic announcements | AMD: up to 2GW from 2027; Anthropic confirms use of AWS Trainium, Google TPU and NVIDIA GPU platforms | **Drives O2; conditions O1.** Anthropic deliberately preserves hardware choice |
| Google TPU agreement through 2031 | Broadcom announcement and management call | April 6 Broadcom 8-K; long-term TPU and networking agreement through up to 2031 | **Supports O1–O2 and rejects wholesale near-term displacement.** It does not disclose price, minimum volume or margins |
| MediaTek/Marvell custom-silicon competition | Competitor calls and industry discussion | MediaTek targets a second accelerator for Q1 2028 volume production; Marvell says custom revenue doubled in FY2026 | **Conditions O1–O3.** Relevant at succeeding design generations, not a reason to void current contracts |
| VMware migration and price/bundling concern | Trade press, practitioner forums and Nutanix commentary | Nutanix FY2026 10-K confirms customer evaluation of alternatives but also lengthy, costly, sometimes abandoned migrations | **Conditions all IDs; not standalone.** It is cross-cutting, and the primary competitor filing confirms both churn risk and switching friction |
| VMware ARR growth and private-AI products | Management and company announcements | Q3 software revenue +29%, management-reported ARR +15%; VCF/private-AI products launched | **Supports O1–O3; product announcements alone rejected as an outcome.** Adoption and incremental owner cash are not disclosed |
| AI mix and gross-margin dilution | Management and call Q&A | Q4 non-GAAP operating-margin guidance 66%; management attributes lower gross margin to memory-intensive XPU mix | **Conditions O1–O3 owner-cash margins.** High revenue growth does not translate one-for-one into cash margin |
| Apple agreement through 2031 | Company and Apple announcement; news coverage | Broadcom 8-K and Apple supplier announcement confirm multi-generation ASIC supply and a $1.5B facility investment | **Conditions all IDs.** It stabilizes non-AI semiconductor revenue but is not large enough to define an independent outcome |
| VMware AI Factory/private-cloud “AI tipping point” | Company marketing announcements | Product availability and supported models are documented; no customer-level revenue, retention or owner-cash disclosure | **Rejected as a separate outcome.** It remains a favourable condition only if later adoption data confirm cash economics |
| New CFO | Management announcement | Amie Thuener appointed CFO in June 2026; no disclosed strategic redirection | **Rejected.** Leadership execution is a condition, not a distinct supported business mechanism |
| Export, tariff, tax and antitrust changes | Filings and regulator records | Broadcom risk factors, tax-incentive expiries and existing FTC/EC remedies; no new quantified pending action | **Conditions O2–O5; rejected as standalone.** These are cross-cutting shocks and would otherwise create overlapping tails |