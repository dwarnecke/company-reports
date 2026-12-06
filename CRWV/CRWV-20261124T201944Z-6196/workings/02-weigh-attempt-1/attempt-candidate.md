# CoreWeave, Inc. (CRWV) — Weigh Stage

**Valuation date:** November 24, 2026  
**Starting point:** [Research stage](</C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261124T201944Z-6196/01-research.md>)

## Conclusion

The evidence supports four structurally different outcomes:

- **Durable Platform — 0.25:** deployment scale and operating software become a lasting competitive barrier.
- **Contracted Operator — 0.40:** CoreWeave fulfills and replaces contracts but remains a capital-intensive, competitively priced infrastructure provider without a moat beyond period 10.
- **Capacity Reset — 0.25:** delivery, renewal or technology economics disappoint; CoreWeave survives by shrinking investment, raising equity or selling assets.
- **Creditor Restructuring — 0.10:** contract cash and new financing prove insufficient, leading to default, restructuring or liquidation.

These are not progressively better or worse versions of one forecast. The distinction is causal:

1. Does operating know-how and scarce capacity become a durable moat?
2. If it does not, can take-or-pay contracting still support a viable commodity-like operator?
3. If contract deployment or renewal economics fail, can the company retrench before creditors take control?
4. If not, what remains for common equity after restructuring?

The probabilities sum to one in [02-weigh-probabilities.ps1](</C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261124T201944Z-6196/workings/02-weigh-probabilities.ps1>). They are judgments, not outputs inferred from the share price, analyst targets or consensus estimates.

## 1. What matters most

### Current demand is real; its duration and returns are not established

The strongest evidence against a simple “AI demand disappears” thesis is contractual:

- Almost all current revenue comes from commitments.
- Remaining performance obligations are very large and weighted toward the next several years.
- Microsoft, Meta and other large customers continue to report substantial AI infrastructure investment and third-party cloud commitments.
- Microsoft reported rapid growth in its cloud and AI activities and said it would continue investing in data centers and AI infrastructure. Meta disclosed extensive third-party cloud and infrastructure commitments. Oracle, Alphabet and Amazon also continued large cloud-infrastructure investment. [C1, C7–C9, C12]

The same customer filings supply the counterargument. Microsoft warns that overestimated demand could cause underutilization and impairments and that customers may shift workloads among cloud providers, local deployments or alternatives. Meta and the hyperscalers are simultaneously CoreWeave customers, competitors and owners of internal infrastructure. Their spending validates compute demand but does not guarantee that CoreWeave retains the workload after current contracts expire. [C7–C9]

Recent analyst and news commentary has shifted from whether AI infrastructure demand exists to whether AI applications can monetize fast enough to support continually rising capital investment. That is a relevant question, but analyst spending estimates are not used to determine the outcomes or probabilities. [C14]

### The missing evidence is cohort cash return

Management's September financing presentation asserts that an illustrative committed contract can repay asset and parent financing and leave residual cash before renewal. It also illustrates improving contribution margins after deployment stabilizes. The presentation is useful because it explains the intended financing architecture, but it is not an audited record of actual customer cohorts. Its assumptions include timely deployment, contracted utilization, specified financing availability and residual hardware value. [C2]

Management subsequently said on the Q3 call that:

- Each contract is underwritten to cover its associated infrastructure, operating and overhead costs.
- Older, fully amortized GPUs can be re-contracted without incremental hardware capex.
- Short-duration capacity and managed services can earn better returns than basic long-term capacity.
- Contract-linked borrowing, prepayments and operating cash are intended to fund most deployment needs. [C3–C4]

Evidence supporting those statements includes customer prepayments, debt amortization from contract cash, improved Q3 operating income and disclosed demand for older infrastructure. Evidence against treating them as established economics is the absence of cohort-level disclosure of revenue, power, rent, support, financing, residual value and replacement capex.

NVIDIA's own annual report describes an accelerated product cadence and acknowledges that product transitions can reduce demand for prior architectures. CoreWeave's claim that paid-off hardware retains meaningful value is plausible, but the durability and pricing of that second-life demand remain the most important unresolved operating issue. [C9]

Kerrisdale Capital's short report argues that CoreWeave assumes too much value for older equipment and that customers treat neocloud providers as interchangeable capacity. The report has an explicit short bias and predates much of the subsequent contract growth; it is therefore treated as a testable objection, not as factual authority. Its central test—actual revenue and cash return when early GPU cohorts come off contract—remains valid. [C15]

### Asset-backed finance is available, but it is not proprietary

CoreWeave reported liquidity sufficient for obligations expected within a year, supported by cash and secured borrowing capacity. Its delayed-draw loans are collateralized by customer contracts, pledged cash flows and equipment, often with investment-grade counterparties. Management expects customer prepayments and project-level debt to remain central. [C1–C3]

Comparable transactions show this is a functioning market:

- IREN financed Microsoft and other deployments with GPU-backed loans and customer prepayments.
- Lambda obtained project financing for a committed investment-grade deployment.
- Nebius has used customer advances, equity, convertible debt and asset-backed financing to scale its competing AI cloud. [C10, C11, C13]

This supports going-concern outcomes but argues against treating CoreWeave's financing method as a moat.

The contrary evidence is material:

- Moody's, S&P and Fitch rate CoreWeave below investment grade at the corporate level, despite better ratings on some contract-backed instruments.
- Moody's cited leverage and expected negative free cash flow during the buildout.
- CoreWeave's unsecured bond yields moved into the mid-teens during the October credit selloff.
- Management acknowledged that unsecured debt was unattractive and emphasized project-level funding instead. [C5, C6, C14]

Goldman Sachs argued that unsecured yields overstate the cost of new project-level financing because contract-backed structures can borrow against stronger counterparties. Bernstein's contrary view was that the business still requires lenders willing to fund hardware at terms that leave adequate economics for shareholders. Both are consistent with the filings: near-term project finance can remain available while the residual value accruing to common equity remains uncertain. [C14]

### Delivery capacity is both an advantage and a liability

Scarce power, sites and deployment expertise are real current constraints. CoreWeave has already assembled a much larger contracted-power pipeline than its active footprint and has demonstrated an ability to install new accelerator generations rapidly. This supports the outcome-dependent scale and know-how moats identified in research. [C1, C3]

However:

- Contracted power is not necessarily permitted, energized, equipped or revenue-producing.
- The November 2025 third-party data-center delay demonstrates that take-or-pay demand does not eliminate construction and supplier execution risk.
- Lease, power, personnel and depreciation can begin before customer revenue.
- Some facilities depend on landlords and development partners whose financing is itself linked to CoreWeave's credit. [C1, C2]

Scale is beneficial in Durable Platform, neutral infrastructure in Contracted Operator, and a fixed-cost liability in Capacity Reset.

### Competitors narrow the range of defensible moats

The comparable-company evidence cuts both ways:

- AWS and Google Cloud demonstrate that a cloud platform combining infrastructure, software, distribution and customer workflow integration can produce durable customer captivity and attractive economics.
- CoreWeave does not yet possess their breadth, installed enterprise base, proprietary accelerator portfolio or balance sheet.
- IREN, Nebius and Lambda demonstrate that power acquisition, NVIDIA deployment, customer prepayments and contract-backed financing can be replicated.
- IREN and Nebius are also adding orchestration and managed software, so a “full stack” description by itself is not a barrier. [C10–C13]

For CoreWeave's software to become a new moat, Forge, Weights & Biases, managed inference, orchestration and observability would have to become embedded in customer workflows such that renewals, cross-selling or migration behavior demonstrates captivity. Product launches and customer counts do not yet pass that test.

## 2. Outcome design

### ID A — Durable Platform

The cause is that CoreWeave's deployment experience, power pipeline and software integration compound faster than competitors can reproduce them. Current outcome-dependent moats become structural.

This outcome requires more than RPO conversion. It requires repeated contract renewals, profitable reuse of older fleets, enterprise adoption of the software layer, continuing access to next-generation hardware and financing that remains linked to customer cash flows. Scale must reduce cost or improve service, rather than merely increase assets and debt.

The possible new moat is **software-workflow captivity**. It passes the research-stage test only if:

- Benefit: it protects renewal, pricing or lower customer-acquisition cost.
- Barrier: customer workflows, model-development records, observability, orchestration and operating data become costly to reproduce elsewhere.
- End condition: customers can migrate workloads easily, competitors provide compatible tools, or the software remains incidental to hardware procurement.
- Durability: structural only after repeated post-contract renewal evidence.

### ID B — Contracted Operator

The cause is continued AI infrastructure demand combined with strong contracts, but no durable differentiation after contracts expire.

CoreWeave remains a going concern because it continues matching customer commitments with equipment and project finance. Customers multi-source among CoreWeave, hyperscalers and other neoclouds. Competition and customer bargaining prevent persistent excess returns, while take-or-pay commitments and asset-level financing keep the business operational.

Only the research-stage **time-boxed contract moat** remains. There is no moat beyond period 10. This is the most likely outcome because it requires neither the disappearance of demand nor proof that CoreWeave develops hyperscaler-like captivity.

### ID C — Capacity Reset

The cause is a mismatch among deployment timing, hardware generations, customer renewal and financing—not simply a recession or a lower growth rate.

RPO can still produce substantial revenue, but delayed delivery, cost escalation, weaker renewal pricing, customer insourcing or rapid hardware transitions leave insufficient returns on the assets. Management responds by slowing new commitments, raising equity, selling or refinancing assets, renegotiating leases and concentrating on contracted sites. The company remains a going concern, but the original scale strategy fails.

The time-boxed contract moat partially protects existing deployments. The scale and know-how moats fail: scale becomes fixed-cost exposure, while competitors demonstrate comparable deployment and financing capabilities.

### ID D — Creditor Restructuring

The cause is failure of the funding and contract-cash architecture. One or more major customer, deployment or refinancing failures causes borrowing conditions, liquidity or covenants to break before CoreWeave can retrench.

This covers formal default, distressed exchange, court-supervised restructuring, lender foreclosure on project assets or liquidation. It does not require AI demand to disappear: a highly leveraged infrastructure company can restructure even while end-market demand remains healthy if cash arrives later than debt service.

No moat protects common equity once secured lenders and lessors exercise remedies. The operating platform may continue under creditors or a purchaser.

## 3. Probability judgment

The largest single probability belongs to Contracted Operator because:

- Current commitments, prepayments and project financing make near-term continuity more likely than collapse.
- Competitor and customer evidence supports continuing AI infrastructure demand.
- The same evidence shows that specialized GPU capacity, project finance and orchestration software are not exclusive.
- Post-expiry switching costs are explicitly described as relatively low.

Durable Platform and Capacity Reset receive equal probability because the evidence is unusually symmetric:

- The company has actual scale, large contracts, next-generation deployment experience and management claims of strong renewal economics.
- It has not disclosed the cohort returns needed to verify those claims, while rapid hardware transitions, concentrated customers and high financing costs create genuine downside.

Creditor Restructuring is material but not the central case because:

- CoreWeave had disclosed liquidity and undrawn facilities for the coming year.
- Much of its asset financing is linked to committed customer cash flows.
- Several rating agencies retained positive outlooks during 2026.

It remains a separate outcome because corporate ratings are speculative grade, unsecured funding has repriced sharply, fixed obligations are large and a timing mismatch could exhaust liquidity before contractual revenue arrives.

## 4. Sources

- **C1 — U.S. Securities and Exchange Commission**, CoreWeave, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), filed November 12, 2026. Relevant locations: Note 2 p. 16; PP&E and lease notes pp. 23–30; Debt Note 10 pp. 30–35; MD&A and Liquidity pp. 45–52; Controls pp. 56–57; Risk Factors pp. 59–102. Retrieved November 24, 2026.

- **C2 — U.S. Securities and Exchange Commission**, CoreWeave, Inc., [September 2026 convertible-note investor presentation](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm), especially financing structure, illustrative contract economics and deployment-margin slides 27–30. The economics are management illustrations, not audited cohort results. Retrieved November 24, 2026.

- **C3 — CoreWeave, Inc.**, [“CoreWeave Reports Strong Third Quarter 2026 Results”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/), November 10, 2026, financial highlights, operating highlights and forward-looking statement sections. Retrieved November 24, 2026.

- **C4 — CoreWeave Q3 2026 earnings call**, November 10, 2026; [unofficial transcript](https://transcripts.platformaeronaut.com/transcripts/CRWV-3Q26-transcript), especially analyst questions on industry supply, contract economics, credit markets, enterprise diversification and re-contracting older GPUs. The transcript contains transcription errors; only directional management assertions cross-checked against the official results and webcast were used. Retrieved November 24, 2026.

- **C5 — Moody's Ratings**, [rating action on CoreWeave senior unsecured notes](https://ratings.moodys.com/ratings-news/467127), June 11, 2026, “Ratings Rationale.” Moody's cited high leverage, negative free cash flow during construction and long-dated customer contracts. Retrieved November 24, 2026.

- **C6 — S&P Global Ratings**, [“CoreWeave Outlook Revised To Positive, ‘B+’ Rating Affirmed”](https://www.spglobal.com/ratings/en/regulatory/article/-/view/type/HTML/id/3543327), April 9, 2026; **Fitch Ratings**, [CoreWeave rating disclosure](https://assets.fitchratings.com/downloadFile?reportType=doddFrank&sfReport=false&slug=corporate-finance%2Ffitch-affirms-coreweave-idr-at-bb-outlook-positive-15-05-2026), May 15, 2026. Retrieved November 24, 2026.

- **C7 — U.S. Securities and Exchange Commission**, Microsoft Corp., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm), MD&A p. 36, Liquidity p. 38 and AI infrastructure risk discussion p. 44. Retrieved November 24, 2026.

- **C8 — U.S. Securities and Exchange Commission**, Meta Platforms, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), capital expenditure, contractual commitment and liquidity sections. Retrieved November 24, 2026.

- **C9 — U.S. Securities and Exchange Commission**, NVIDIA Corp., [2026 Annual Report](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000038/a2026-annualxreportxwebxfi.pdf), Risk Factors pp. 15–17 on architecture transitions and demand estimation; [Q3 FY2027 CFO commentary](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm), infrastructure and cloud commitments. Retrieved November 24, 2026.

- **C10 — U.S. Securities and Exchange Commission**, IREN Ltd., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm), AI Cloud Services, customer contracts, concentration and financing sections around pp. 109–110; [Q1 FY2027 results](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm). Retrieved November 24, 2026.

- **C11 — U.S. Securities and Exchange Commission**, Nebius Group, [Q3 2026 results presentation furnished on Form 6-K](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm), capacity, software-platform and financing sections. Retrieved November 24, 2026.

- **C12 — U.S. Securities and Exchange Commission**, cloud comparables: Alphabet [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), Google Cloud segment; Amazon [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), AWS and capital-investment sections; Oracle [Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), RPO, customer prepayments and data-center capex sections. Retrieved November 24, 2026.

- **C13 — Lambda, Inc.**, [“Lambda closes $926 million senior secured term loan B facility”](https://lambda.com/blog/lambda-closes-926-million-senior-secured-term-loan-b-facility), August 27, 2026. Company announcement used only as evidence that other AI clouds can obtain contract-backed project financing. Retrieved November 24, 2026.

- **C14 — Axios**, [“Why CoreWeave’s woes matter to the market”](https://www.axios.com/2026/10/16/coreweave-ai-borrowing-yields), October 16, 2026; [“This neocloud may have a silver lining”](https://www.axios.com/2026/10/20/ai-debt-coreweave-goldman), October 20, 2026; [“Bond investors have gotten picky about AI”](https://www.axios.com/2026/10/28/ai-bonds-coreweave-oracle), October 28, 2026; and [“AI’s spending slowdown”](https://www.axios.com/2026/11/23/ai-spending-slowdown), November 23, 2026. These are secondary sources used to identify the opposing Bernstein, Goldman, credit-investor and hyperscaler-spending arguments; underlying company facts were checked against filings. Retrieved November 24, 2026.

- **C15 — Kerrisdale Capital**, [*CoreWeave: The Cloud Built on Sand*](https://www.kerrisdalecap.com/wp-content/uploads/2025/09/Kerrisdale-CoreWeave.pdf), September 2025, particularly the customer-switching and post-contract GPU economics sections around p. 20. Explicitly interested short-seller research; treated as a counter-thesis rather than factual authority. Retrieved November 24, 2026.

## Outcomes

| ID | Name (two or three words) | Operating path | Probability | Rationale (evidence for and against) | Resolved by (the event or date that will settle it) |
|---|---|---|---:|---|---|
| A | Durable Platform | Contracted capacity is delivered; early fleets renew or move into profitable secondary workloads; Forge, Weights & Biases, managed inference and orchestration become embedded in enterprise workflows; scale improves reliability and cost; project finance remains tied to customer cash. The existing scale and know-how moats become structural, supplemented by proven software-workflow captivity. | **0.25** | **For:** contracted demand, large deployment footprint, early next-generation systems, customer prepayments, claimed re-contracting of paid-off equipment and evidence that mature hyperscaler platforms can create durable workflow captivity. **Against:** no audited cohort returns, low disclosed switching costs after contract expiry, replicable financing, competitors building similar full stacks, NVIDIA's rapid architecture cadence and large customers' own clouds. [C1–C4, C7–C13] | Repeated renewal and cash-return evidence from the first large GPU cohorts coming off contract, followed by successful next-generation deployments and enterprise software renewals; substantially settled by FY2031. |
| B | Contracted Operator | Most committed capacity is delivered and replaced with new contracts, but customers multi-source and negotiate away excess returns. Project debt, customer prepayments and periodic corporate capital fund deployments. CoreWeave remains a large specialist infrastructure operator with only time-boxed contract captivity and no moat beyond period 10. | **0.40** | **For:** take-or-pay structure, project financing, strong current end demand and comparable IREN/Lambda financings support continuity. Replication by Nebius, IREN and hyperscalers, plus low post-expiry switching costs, supports commoditization. **Against:** demonstrated high-price renewals or enterprise software captivity would move the company to A; widespread delivery failures or asset obsolescence would move it to C. [C1–C4, C7–C13] | Contract renewal pricing, customer churn and returns after the current RPO is substantially delivered and early project debt amortizes; substantially settled during FY2030–FY2033. |
| C | Capacity Reset | Delivery delays, cost inflation, customer insourcing, weaker renewal pricing or faster hardware transitions leave capacity earning inadequate returns. CoreWeave slows expansion, raises dilutive capital, sells assets, renegotiates leases and concentrates on already contracted sites, but avoids formal default. The scale and know-how moats fail. | **0.25** | **For:** prior third-party delay, gap between contracted and active power, rapid product transitions, speculative-grade funding, customer concentration, low switching after expiry and missing unit-economics disclosure. **Against:** contractual commitments, prepayments, project-level collateral, disclosed liquidity and continuing customer capex give management time to retrench. [C1, C5–C10, C14–C15] | Delivery and energization performance, renewal economics for older fleets, asset impairments and financing terms through FY2028–FY2030. A sustained investment slowdown accompanied by asset sales or dilution rather than default confirms this path. |
| D | Creditor Restructuring | Customer or delivery cash falls short while refinancing or new project funding closes. Covenants or liquidity fail; lenders foreclose, exchange debt, equitize claims or force asset sales. Operations may continue under creditors or a buyer, but common equity is impaired or eliminated. | **0.10** | **For:** very large fixed debt and lease obligations, speculative-grade corporate ratings, mid-teen unsecured yields during the credit selloff, rapid capital needs and concentrated counterparties. **Against:** disclosed one-year liquidity, undrawn secured facilities, take-or-pay cash flows, customer prepayments, asset-level financing and positive rating outlooks reduce immediate default risk. [C1–C6, C10, C13–C14] | Timely satisfaction or refinancing of the 2027 principal schedule and subsequent parent-level maturities, continued covenant compliance and availability of new contract-backed facilities; any missed payment, distressed exchange or foreclosure settles it earlier. |

## Assumptions

| ID | Driver (revenue, costs, reinvestment, financing, moat beyond period 10) | What the outcome assumes | Evidence and comparables, cited |
|---|---|---|---|
| A | Revenue | RPO converts substantially on schedule; customers renew multiple hardware generations; enterprises expand from development tools into production cloud services; paid-off older equipment finds continuing workloads. | Current commitments and customer capex support demand. Management reports renewal/prepayment interest in existing fleets, but no full cohort history exists. AWS and Google Cloud show what durable workflow integration can become, although their breadth is much greater. [C1, C3–C4, C7–C9, C12] |
| A | Costs | Deployment learning, utilization and software automation lower unit operating costs; premium managed services offset hardware and power commoditization. | Management's illustrative deployment curve shows margins recovering after stabilization, but it is not audited. Mature cloud comparables demonstrate scale economics alongside much broader software bundles. [C2, C4, C12] |
| A | Reinvestment | New hardware is ordered against customer commitments; older assets remain useful after initial debt amortization; site and network investment can support several equipment generations. | Contract-linked deployment and management's paid-off-fleet claims support this. NVIDIA's rapid architecture cadence and transition risk argue against assuming residual value without observed renewals. [C1–C4, C9] |
| A | Financing | Customer prepayments, operating cash and investment-grade contract-backed facilities fund most deployments; expensive unsecured debt becomes nonessential; dilution remains supplementary. | CoreWeave's DDTLs, IREN and Lambda show this structure can work. Corporate ratings and bond yields show that project-level funding must remain separate from parent credit. [C1–C6, C10, C13–C14] |
| A | Moat beyond period 10 | Large-cluster delivery and operating know-how become structural. Forge/Weights & Biases workflow integration adds a new customer-captivity moat demonstrated by renewals, cross-selling and costly migration. | This is not proven today. It passes the moat test only if it protects pricing or renewal after contracts expire and competitors cannot reproduce it economically. Nebius and IREN's software expansion is contrary evidence. [C1, C3–C4, C10–C12] |
| B | Revenue | Existing contracts largely convert, but renewal prices and customer share normalize as customers multi-source among specialists and hyperscalers. New contracts replace expiring ones without sustained premium pricing. | Take-or-pay commitments support conversion; CoreWeave itself reports low switching after expiry. Microsoft, IREN and Nebius demonstrate multi-provider procurement. [C1, C7, C10–C12] |
| B | Costs | Mature deployments earn positive operating returns, but customers and suppliers capture much of the scarcity rent. Hardware, power and financing remain large pass-through-like costs. | CoreWeave's presentation expects stabilization, while supplier concentration and hyperscaler competition limit bargaining power. IREN's similar model indicates the cost structure is industry-wide. [C1–C2, C9–C10] |
| B | Reinvestment | Hardware refresh and site investment continue as ordinary requirements of remaining competitive. Older equipment has some value but not enough to eliminate replacement spending. | NVIDIA's accelerated cadence supports recurring refresh; CoreWeave's re-contracting claims support some residual use. No public evidence resolves the middle. [C4, C9, C15] |
| B | Financing | Asset-level markets remain open for strong contracts, while parent equity, converts or retained contract cash periodically fund residual needs. Financing is available but consumes a meaningful part of operating value. | CoreWeave, IREN, Nebius and Lambda all use mixed prepayment, project-debt and corporate-capital structures. This makes financing feasible but not a CoreWeave advantage. [C1–C3, C10–C13] |
| B | Moat beyond period 10 | None. Contract captivity ends with each term; scale is necessary to compete but does not protect excess economics; software remains a useful product rather than a barrier. | Low post-expiry switching, competing neocloud platforms and hyperscaler breadth support this assumption. [C1, C7, C10–C12, C15] |
| C | Revenue | Some RPO is delayed or earns weaker economics; customers internalize, move to competing clouds or prefer newer hardware; secondary-market demand for earlier GPU generations falls short of management's expectations. | CoreWeave has experienced third-party delivery delay; Microsoft warns of workload shifts and underutilization; NVIDIA identifies reduced demand during architecture transitions. [C1, C7, C9, C15] |
| C | Costs | Rent, power, personnel, depreciation and interest begin before or persist after revenue. Lower utilization or pricing therefore creates negative operating leverage and impairments. | Management's own deployment presentation shows the timing mismatch. CoreWeave's leases and debt are fixed, and comparable providers disclose similar construction and hardware risks. [C1–C2, C10] |
| C | Reinvestment | Previously committed capacity must be completed or exited, while discretionary expansion and acquisitions are reduced. Asset sales and impairments replace continued rapid buildout. | CoreWeave's landlord commitments and undelivered capacity create obligations; Microsoft and NVIDIA both identify underutilization and transition risks. [C1, C7, C9] |
| C | Financing | Contract-backed borrowing remains available only selectively; parent capital is expensive. CoreWeave uses its equity program, converts, customer support or asset sales to remain a going concern. | Speculative-grade ratings and distressed unsecured trading support pressure; disclosed liquidity and secured facilities make retrenchment before default possible. [C1, C5–C6, C14] |
| C | Moat beyond period 10 | None. Scale becomes excess fixed capacity, deployment know-how is replicated and software does not create measurable captivity. | IREN, Nebius and Lambda replicate relevant parts of the model; hyperscalers retain broader ecosystems and balance sheets. [C10–C13] |
| D | Revenue | A major customer, project or delivery failure interrupts the contract cash expected to service debt, or demand and asset values fall before capacity can be redeployed. | Revenue and receivables remain concentrated; project financing looks through to customer credit and delivery. CoreWeave's prior delay demonstrates timing vulnerability. [C1–C2] |
| D | Costs | Interest, required principal, leases, power and completion obligations cannot be reduced quickly enough. Creditor remedies accelerate the problem. | Debt agreements include collateral, restricted cash, amortization and foreclosure rights. Corporate ratings remain speculative grade. [C1, C5–C6] |
| D | Reinvestment | Growth capex stops; incomplete sites and equipment are sold, transferred to lenders or completed under debtor-in-possession or buyer financing. Leases may be rejected or renegotiated. | CoreWeave's asset-level collateral and landlord dependencies determine recoveries. Recoverability is uncertain because hardware and unfinished-site values depend on current demand and technology. [C1, C9] |
| D | Financing | The company cannot refinance or raise enough equity before a covenant, maturity or liquidity failure. A backstop, if any, is structured for creditors or strategic buyers rather than existing common holders. | Mid-teen unsecured yields and analyst/short-investor concern support the risk; current liquidity and contract-backed facilities are the principal contrary evidence. [C1, C5–C6, C14–C15] |
| D | Moat beyond period 10 | No moat protects the common equity claim. Any valuable operating capabilities survive only in a reorganized entity or purchaser. | Secured creditors have claims on contracts, cash flows and equipment; legal priority overrides operating advantage in distress. [C1] |

## Possibilities

| Possibility | Evidence, cited | Result (drives ID, conditions ID, or rejected) and why |
|---|---|---|
| AI compute demand continues to exceed deliverable capacity | CoreWeave pricing and contract commentary; hyperscaler cloud growth, capital investment and customer commitments. [C1, C3–C4, C7–C12] | **Drives A or B.** Demand alone does not distinguish a durable moat from a viable commodity operator. |
| Paid-off older GPUs re-contract at attractive returns | Management reports prepayments and demand for existing fleets and says some early infrastructure has fully amortized project debt. NVIDIA's product cadence and Kerrisdale's residual-value criticism are contrary evidence. [C4, C9, C15] | **Decisive driver of A; conditions B; failure drives C.** This is the cleanest test of economic value beyond the first contract. |
| Forge and Weights & Biases create software captivity | Management reports enterprise customer conversion through Forge and is integrating development, inference and agent tools. Comparable neoclouds are adding similar orchestration. [C3–C4, C10–C11] | **Drives A only if renewals and migration behavior show a barrier.** Product availability alone is insufficient. |
| Project finance remains available while unsecured markets remain closed | Contract-backed CoreWeave, IREN and Lambda facilities exist; Goldman distinguishes project finance from unsecured yields. [C1–C3, C10, C13–C14] | **Conditions A and B; limited availability drives C.** It is not a moat because competitors use the same structure. |
| Customers increasingly build their own infrastructure | Microsoft, Meta, Alphabet, Amazon and Oracle are making very large internal investments while also purchasing third-party capacity. [C7–C9, C12] | **Conditions B or drives C.** It is not a separate outcome because the effect depends on renewal pricing and CoreWeave's ability to replace the demand. |
| Neocloud and hyperscaler supply catches up with demand | IREN, Nebius, Lambda and hyperscalers are simultaneously expanding capacity. [C10–C13] | **Conditions B or drives C.** Normalization produces B if contracts rotate profitably and C if utilization or price falls below fixed costs. |
| Rapid new GPU generations make older fleets obsolete | NVIDIA identifies faster product transitions and possible reduced demand for existing architectures. [C9] | **Drives C if severe; conditions B if older hardware retains lower-value workloads.** It is the negative side of the re-contracting test rather than a separate outcome. |
| Older hardware serves inference and less demanding workloads for many years | Management reports demand for paid-off infrastructure and a mix of short-term and managed-inference workloads. [C4] | **Drives A if repeated at attractive cash returns; conditions B otherwise.** Evidence is currently management assertion and isolated contracting, not a mature cohort record. |
| Power, permitting or landlord delays persist | A third-party delivery delay already occurred; contracted power materially exceeds active power; filings describe permitting and landlord risks. [C1] | **Conditions B or C; contributes to D only if cash timing breaks debt service.** A delay is not itself a separate economic outcome. |
| Higher rates, recession or tighter credit | Credit investors have already repriced unsecured debt; company and customer filings identify interest-rate and capital-availability risk. [C1, C5–C8, C14] | **Condition inside C or D, not an outcome.** The same shock can be absorbed or fatal depending on contracts and liquidity. |
| A major customer fails, renegotiates or delays payment | Revenue and receivables are concentrated, and project loans rely on customer cash flows. [C1–C2] | **Drives C if CoreWeave can retrench; drives D if it causes a liquidity or covenant failure.** |
| NVIDIA or a major customer provides a financial backstop | NVIDIA owns equity; major customers provide prepayments and support project finance. No general parent guarantee or obligation to rescue CoreWeave is disclosed. [C1–C3, C9] | **Conditions B or mitigates D; rejected as a separate outcome.** A backstop could take many forms and may protect service continuity without protecting common equity. |
| Strategic acquisition of CoreWeave | Strategic partners have commercial and financial ties, but no current primary evidence establishes a sale process; debt, customer conflicts and regulatory issues would complicate a transaction. | **Rejected as a separate outcome.** A buyer would acquire one of the operating paths above, and no transaction evidence supports assigning independent probability. |
| Government limits on data-center power or AI exports intensify | Company filings identify permits, power rules, export controls and geographic restrictions as risks. [C1, C9] | **Condition inside B, C or D.** It affects delivery and utilization but does not by itself determine the economic outcome. |
| Internal-control failure produces a restatement | Material weaknesses remained, although no material misstatement had been identified. [C1] | **Conditions C or D if material; not independently probable enough to define an outcome.** |
| Securities litigation creates a material payment | Litigation exists, but the company could not estimate a loss and recorded no material accrual. [C1] | **Rejected as an independent outcome.** Evidence does not establish a loss large enough to determine the operating path. |