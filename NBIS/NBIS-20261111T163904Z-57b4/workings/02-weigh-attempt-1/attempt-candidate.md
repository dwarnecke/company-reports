# NBIS — Stage 2: Weigh

## Scope and conclusion

**Valuation date:** November 11, 2026, read from the shell in America/Chicago.

**Security:** Nebius Group N.V. Class A ordinary shares, Nasdaq Global Select Market ticker **NBIS**.

I retain five causally distinct outcomes:

- **O1 Platform scale — 18%**
- **O2 Contracted scale — 42%**
- **O3 Delivery drag — 14%**
- **O4 Competitive squeeze — 18%**
- **O5 Financing break — 8%**

These are unconditional subjective judgments based only on primary evidence. They sum to exactly **1.000000000**. No market quote, analyst estimate, price target, consensus forecast or reverse DCF entered the choices.

The principal conclusion is that signed demand is real, but it does not by itself establish owner economics. The leading outcome remains successful contract-backed infrastructure deployment. The two principal alternatives are economically different: capacity can arrive late and damage otherwise attractive contracts, or it can arrive on time but earn weak returns after competition, customer bargaining and hardware replacement.

## Correction to the research stage

The research-stage discussion of litigation and regulation was incomplete.

City records show that the Vineland Planning Board approved DataOne’s amended site plan on August 17, 2026. Subsequent primary evidence also shows:

- New Jersey DEP announced a **$1.07 million penalty** against DataOne on September 22 for installing and operating 62 natural-gas generators without required permits.
- DataOne challenged the DEP determination and requested a hearing and stay.
- Sustain SJ sent an October 21 Clean Air Act notice of intent to sue DataOne, Nebius and others, seeking potential injunctive relief and penalties.

The notice is an allegation, not an adjudication, and no filed federal lawsuit was found as of the valuation date. The dollar penalty is not financially material by itself, but the matter is operationally material because Vineland supports the Microsoft agreement and because delayed capacity can cause credits, refunds or tranche termination. This new evidence raises the delivery-risk weight and is incorporated in O3 and O5. [S11–S13]

## Evidence classification

- **Sourced fact:** directly reported in a filing, contract, regulator record, company document or partner document.
- **Derived amount:** reproduced arithmetic from sourced inputs.
- **Judgment:** outcome definition, probability or economic range selected from the evidence.
- Company forward statements are treated as prospective claims, not established results.
- The reproduced call transcript and practitioner discussion identify outside topics; probabilities and assumptions are settled using primary evidence.

## Baseline economics and the owner-cash constraint

The research-stage TTM owner-cash bridge is retained:

\[
42.4 + 765.3 - 11{,}141.8 - (-4{,}841.6) - 251.6 + 7{,}499.2
= 1{,}755.1
\]

All figures are USD millions:

- normalized net income attributable to common: **$42.4 million**
- D&A: **$765.3 million**
- capex: **$11.142 billion**
- working-capital investment: **negative $4.842 billion**, therefore a cash source
- other reinvestment: **$251.6 million**
- net borrowing: **$7.499 billion**
- mechanical owner cash flow: **$1.755 billion**
- revenue: **$1.355 billion**
- mechanical owner-cash margin: **129.5%**

This 129.5% is a **derived amount, not normalized economics**. It is produced by customer prepayments and borrowing during construction. TTM capex was **8.22 times revenue**, while Q2 capex alone was **9.79 times quarterly revenue**. At least $9 billion of expected 2026 prepayments equals **40.0%** of the $22.5 billion midpoint of management’s capex guidance; Microsoft’s disclosed $6.958 billion upfront amount is also approximately **40.0%** of the $17.393 billion maximum fees. [S2–S4]

Therefore, the outcome economics below use cumulative early-period owner-cash margins and mature-period margins. Every margin follows the required bridge:

> normalized common net income + D&A − capex − working-capital investment − other reinvestment + net borrowing, divided by revenue.

The ranges are judgments, not DCF schedules. The calculations are reproduced in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261111T163904Z-57b4/workings/02-weigh-outcomes.ps1).

## Candidate investigation

### 1. Contract-backed infrastructure

This is retained as O2 rather than treated as proof of a software platform.

Supporting evidence:

- June 30 RPO was **$37.491 billion**: 36% expected within 24 months, 40% in months 25–48 and the balance thereafter. Deferred revenue was **$5.975 billion**, and deferred revenue may include refundable amounts. [S2]
- Microsoft must pay for accepted GPU services irrespective of actual utilization, but only after acceptance. If a tranche misses its grace period, Microsoft can terminate it, obtain an upfront-payment refund and owe nothing for that tranche. [S4]
- Meta’s second agreement consists of $12 billion of dedicated five-year capacity plus up to $15 billion of specified capacity that Meta must purchase if Nebius does not sell it to third parties. The agreements include late-delivery discounts, service levels and termination provisions. [S5]
- Management reported that all Microsoft tranches required through August 12 had been delivered. [S3, S7]
- Nebius has repeatedly obtained financing against contracts: a $775 million asset-backed facility, $5 billion of new convertible notes and a $3.5 billion 364-day secured facility. [S8–S10]

Contrary evidence:

- Contract value is conditional on construction, acceptance and availability.
- Two H1 customers represented 26% and 21% of revenue; a third represented 14% of Q2 revenue. Contract growth has not yet demonstrated customer diversification. [S2]
- The long-term contracts finance large assets rather than removing the need for reinvestment.
- Microsoft, Meta and other sophisticated customers retain substantial delivery and service protections.

Disposition: retained as **O2 Contracted scale**, the leading but not majority-probability outcome.

### 2. Capacity delivery and commissioning

Delivery drag is retained separately because its causal mechanism and cash-flow timing differ from later price competition.

Supporting evidence:

- Management’s 5 GW figure is contracted land and power, not active compute. On the Q2 call, management said almost all of it should come online over approximately two to three-and-a-half years. [S7]
- Management expected 800 MW–1 GW of connected power at year-end 2026, but explained that commissioning, networking, cluster construction, software deployment and customer onboarding would push much of the capacity into active revenue during H1 2027. [S7]
- Vineland’s amended site plan was approved, which is favorable, but the city minutes also record stop-construction orders, unresolved permit questions and opposition before the vote. [S11]
- NJDEP subsequently fined DataOne over unpermitted generators. The Clean Air Act notice alleges continuing violations and seeks injunctive relief; these allegations remain unresolved. [S12–S13]
- Microsoft’s contract converts delay directly into liquidated damages, possible refunds and tranche termination. [S4]

Contrary evidence:

- Required Microsoft tranches had been delivered as of August 12.
- Vineland obtained the requested amended site-plan approval.
- Management said most cloud contracts permit delivery elsewhere within the relevant region, reducing single-site dependence. [S7]

Disposition: retained as **O3 Delivery drag**. A delay that creates insolvency or restructuring instead goes to O5.

### 3. Software, inference and asset-light scale

This is retained as a genuine upside mechanism, but current evidence does not establish it as the central business.

Supporting evidence:

- Nebius’s announced model puts facility and hardware ownership with infrastructure partners while Nebius supplies architecture, software, service levels and go-to-market. The company said it had entered initial arrangements, although it disclosed no partner, MW, revenue or economics. [S6]
- Token Factory production workloads more than tripled in Q2; Tavily reported more than 2.5 million developers; Nebius integrated Eigen AI and Clarifai into its inference roadmap. These are operating indicators, not disclosed segment revenue. [S3]
- Palantir named Nebius its preferred sovereign AI infrastructure partner and plans to integrate Nebius compute and inference endpoints after an integration period. No minimum purchase or revenue commitment was disclosed. [S14]
- TD SYNNEX announced pan-European distribution of Nebius AI infrastructure. Again, no minimum volume was disclosed. [S15]

Contrary evidence:

- On the Q2 call, management explicitly described asset-light as being in a **very early stage**. [S7]
- The company does not disclose Token Factory, Tavily, partner-capacity or software gross profit separately.
- The September AIB contract is a 12-year colocation agreement under which Nebius is the customer and provides prepayments; Nebius still owns and operates the compute. [S16]
- The NEOM announcement is only a preliminary framework under which Nebius would offtake up to 50 MW and deploy NVIDIA equipment. It is not evidence of Nebius licensing software onto partner-owned GPUs. [S17]
- Research found no structural moat beyond period 10. The present contractual and power-position barriers are time-boxed.

Disposition: retained as **O1 Platform scale**, but at a lower probability than O2.

### 4. Delivered capacity with impaired returns

This is retained separately from delivery failure.

Supporting evidence:

- CoreWeave reported 1.7 GW of active power, more than 4.6 GW contracted power and $132.5 billion of backlog at September 30. Its current 2026 capex guidance is $37–39 billion. This confirms both demand and aggressive rival supply. [S18]
- CoreWeave reported that initial Vera Rubin production workloads delivered 4.8 times the token throughput of GB200 NVL72. That is evidence of rapid generation change and the risk that older assets require price reductions or replacement. [S18]
- Nebius depreciates servers and networking equipment over five years from 2026, after previously using four years, while acknowledging that technological obsolescence and refresh cycles may require changes. The accounting-life extension reduced expected 2026 depreciation by approximately $167.6 million. [S1]
- Customers already used hyperscalers or other suppliers before selecting Nebius, demonstrating substitution rather than lock-in before a contract is signed. [S7]
- Open models and NVIDIA architectures are accessible to competing clouds. Product quality and current scarcity do not by themselves stop imitation or entry.

Contrary evidence:

- Q2 deals reportedly carried more than $20 million ACV per MW, 50–60% capex coverage through prepayments and company-estimated payback of 22 months.
- The company reported increasing prices for both new and older GPUs and an auction result above its prior price experience.
- Microsoft and Meta commitments protect specified capacity from spot-market utilization risk after acceptance. [S3–S5]

Disposition: retained as **O4 Competitive squeeze**.

### 5. Financing interruption, restructuring or liquidation

This remains a separate outcome from operating impairment.

Supporting evidence:

- TTM capex was 8.22 times revenue and the 2026 capex midpoint is $22.5 billion.
- The $3.5 billion Citi facility has only a 364-day maturity; the announcement did not disclose whether or how much had been drawn. [S10]
- The $775 million facility matures October 31, 2030, has a 1.15:1 debt-service coverage covenant, a minimum-liquidity covenant and security over substantially all borrower assets. [S8]
- The August notes include $3 billion due February 2030 and $2 billion due February 2034, with accreted maturity principal of 110% and 125% of original principal respectively. [S9]
- Delivery failures can require customer-prepayment refunds at the same time that unfinished assets still require funding.

Contrary evidence:

- June cash was approximately $8.0 billion before the August note proceeds.
- Nebius raised approximately $4.94 billion net from the August offering before any underwriter option, secured the Citi facility and expects more than $9 billion of customer prepayments.
- Accepted Microsoft and Meta commitments support asset-backed finance.
- The July facility pricing and covenant structure demonstrate that project financing was available during 2026.

Disposition: retained as **O5 Financing break**, but with the lowest probability.

## Candidates merged, conditioned or rejected

- **A generic AI demand boom or recession:** rejected as an outcome. Demand affects contract replacement, utilization, customer solvency and pricing inside O1–O5.
- **A regulatory, export-control, power, cyber or geopolitical shock:** cross-cutting condition. It enters O3 if it delays delivery, O4 if it impairs prices or costs without delay, and O5 if it produces default or restructuring.
- **Vineland litigation as its own outcome:** rejected. Its effect, not the legal label, determines O3 or O5.
- **High, medium and low GPU prices:** rejected as renamed bull/base/bear cases. Pricing is a condition distinguishing O2 from O4.
- **Avride, TripleTen, ClickHouse and Toloka:** not operating outcomes for the AI-cloud business. Their proceeds, reinvestment or separately valued interests remain inside each outcome.
- **Meta becoming a third-party compute seller:** outside reporting raised this possibility, but Meta’s latest 10-Q does not announce such a service. It instead reports $454.52 billion of non-cancelable commitments, mostly for cloud capacity and infrastructure, plus a $14.72 billion contingent cloud-capacity obligation matching the scale and structure of Nebius’s backstop. The current-fact claim is rejected; an actual entry would condition O4. [S19]
- **Acquisition of Nebius:** not a separate mechanism. A non-distress sale is assigned by the continuing economics of Nebius’s assets; a creditor-led or distressed sale goes to O5.

## Probability construction

The selected unconditional probabilities are:

| Branch | Unconditional probability | Conditional probability after avoiding O5 |
|---|---:|---:|
| O1 Platform scale | 18% | 19.565% |
| O2 Contracted scale | 42% | 45.652% |
| O3 Delivery drag | 14% | 15.217% |
| O4 Competitive squeeze | 18% | 19.565% |
| O5 Financing break | 8% | — |
| **Total** | **100%** | **100% of the 92% survival branch** |

The conditional figures are derived descriptions of the selected unconditional probabilities, not a rescaling used to make the total fit.

Probability reasoning:

- **O1, 18%:** There is verified software, inference, partner distribution and an announced partner-owned infrastructure model. The adverse weight is that economics are undisclosed, named deployments are absent and management calls the model early-stage.
- **O2, 42%:** This receives the largest weight because of $37.491 billion RPO, $5.975 billion deferred revenue, the Meta backstop, accepted Microsoft tranches and demonstrated financing access. It remains below 50% because construction, refresh and refinancing still consume most present economics.
- **O3, 14%:** The probability reflects the long conversion from contracted power to billable capacity, Vineland enforcement and customer delay remedies. Regional delivery flexibility and completed tranches prevent a larger weight.
- **O4, 18%:** No structural moat has been demonstrated, rival supply is scaling rapidly and hardware performance changes quickly. Contracts and current scarcity limit this probability.
- **O5, 8%:** The funding requirement and maturity/refund structure make distress plausible. Cash, prepayments, completed capital raises and investment-grade customer commitments make it a tail rather than a central case.

## Change log

This is the initial outcome set; there were no earlier outcome probabilities or per-share values.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---|
| W1 — Partner-owned infrastructure and software monetization define a distinct platform mechanism, but evidence remains early. | O1 | not defined → 18% | not set → deferred to model stage |
| W2 — Accepted long-term contracts and the Meta backstop support contract-financed scale. | O2 | not defined → 42% | not set → deferred to model stage |
| W3 — Delivery delay has different timing and financing consequences from later price competition. | O3 | not defined → 14% | not set → deferred to model stage |
| W4 — Delivered assets can under-earn because of rival capacity, customer power and hardware refresh. | O4 | not defined → 18% | not set → deferred to model stage |
| W5 — Refunds, maturity walls and loss of financing can produce default or restructuring independently of operating impairment. | O5 | not defined → 8% | not set → deferred to model stage |

## Sources

All sources below were retrieved or rechecked on **November 11, 2026, between 11:00 and 11:10 CST**.

- **[S1]** Nebius Group N.V., [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1), Risk Factors “useful lives of long-term infrastructure assets,” pp. 27 and 55–56; Note 1, “Property and Equipment,” pp. F-15–F-16.
- **[S2]** Nebius Group N.V., [H1 2026 consolidated financial statements](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm), balance sheet; Note 3 “Certain Risks and Concentrations,” pp. F-16–F-17; Note 4 “Deferred Revenue” and “Remaining Performance Obligations,” pp. F-18–F-19; Note 17 segment information.
- **[S3]** Nebius Group N.V., [Q2 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm), pp. 3–11, deal economics, capacity, platform, customer concentration and financing.
- **[S4]** Nebius–Microsoft, [GPU Services agreement exhibit](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231xex4d4.htm), §§1.1, 1.1A, 3.1–3.3, especially payment irrespective of utilization and late-delivery termination.
- **[S5]** Nebius Group N.V., [March 16, 2026 Form 6-K](https://www.sec.gov/Archives/edgar/data/1513845/000110465926027886/tm268879d1_6k.htm), description of the $12 billion dedicated Meta orders, up-to-$15 billion unsold-capacity order and delivery/termination terms.
- **[S6]** Nebius, [“Nebius introduces business model to scale AI cloud globally through infrastructure partnerships”](https://nebius.com/newsroom/nebius-introduces-business-model-to-scale-ai-cloud-globally-through-infrastructure-partnerships), July 15, 2026, operating model and forward-looking-risk paragraphs.
- **[S7]** StockAnalysis/Quartr, [Nebius Q2 2026 earnings-call transcript](https://stockanalysis.com/stocks/nbis/transcripts/655490-q2-2026/), August 12, 2026, management presentation and analyst Q&A. This is an outside-hosted reproduction; primary filings were used to verify material financial and contractual claims.
- **[S8]** Nebius Group N.V., [July 17, 2026 Form 6-K](https://www.sec.gov/Archives/edgar/data/1513845/000110465926084452/tm2620683d1_6k.htm), “Asset Backed Facility,” principal, pricing, maturity, covenants and security.
- **[S9]** Nebius Group N.V., [August 19 convertible-notes pricing release](https://www.sec.gov/Archives/edgar/data/1513845/000110465926098924/tm2623617d1_ex99-1.htm), original principal, maturity, interest, accretion and intended use.
- **[S10]** Nebius Group N.V., [October 22 Citi financing announcement](https://www.sec.gov/Archives/edgar/data/1513845/000110465926117978/tm2628078d1_ex99-1.htm), $3.5 billion size, 364-day maturity, interest and use of proceeds.
- **[S11]** City of Vineland Planning Board, [Special Planning Board Minutes, August 17, 2026](https://www.vinelandcity.org/Archive/Planning%20Board/Minutes/2026/Minutes%208-17-26%20%20(Special%20Meeting).pdf), pp. 1–3 and 35–36, application, objections, conditions and approval vote.
- **[S12]** New Jersey DEP, [2026 news-release index and “Sherrill Administration Issues Record $1 Million Fine to DataOne”](https://dep.nj.gov/newsrel), September 22, 2026; Administrative Order EA ID PEA260001-75894. The order’s direct PDF returned a 403 during retrieval; the regulator’s indexed release and the order reproduced in S13 support the finding.
- **[S13]** Sustain SJ/Earthjustice, [October 21 Clean Air Act notice of intent to sue](https://earthjustice.org/document/sustain-south-jersey-notice-of-intent-to-sue-dataone-for-clean-air-act-violations), pp. 1–9 and 15–26. This is a party allegation, not an adjudicated fact; the underlying DEP order and city records are separately identified.
- **[S14]** Palantir and Nebius, [September 8 partnership announcement filed with the SEC](https://www.sec.gov/Archives/edgar/data/1513845/000110465926105749/tm2624958d1_ex99-1.htm), integration, preferred-partner description and risk factors.
- **[S15]** TD SYNNEX, [“TD SYNNEX Expands Access to AI Cloud Infrastructure Across Europe with Nebius”](https://eu.tdsynnex.com/InTouch/MVC/Microsite/PressReleases?categorypageid=1208&corpregionid=50&culture=en-GB&msmenuid=2601&pressreleaseid=649620&pressreleasetype=1), October 20, 2026.
- **[S16]** AIB Data Centers Inc., [September 30, 2026 Form 8-K exhibit](https://www.sec.gov/Archives/edgar/data/2070542/000121390026105865/ea030737801ex99-1.htm), 50 MW binding colocation agreement, 12-year initial term and project funding.
- **[S17]** HUMAIN, DataVolt and NEOM, [October 21 preliminary framework announcement](https://www.neom.com/en-us/newsroom/International-Agreement-Strengthens-Data-Center-Capabilities), contemplated 50 MW Nebius offtake and anticipated phased operation.
- **[S18]** CoreWeave, [Q3 2026 results](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx), November 10, 2026, financial highlights, active and contracted power, backlog, Rubin performance and capex guidance.
- **[S19]** Meta Platforms, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), Note 10 “Commitments and Contingencies” and MD&A “Technical Infrastructure.”
- **[S20]** Reddit practitioner discussion, [“Reclassifying Neoclouds: NBIS as an AI Native Hyperscaler”](https://www.reddit.com/r/NBIS_Stock/comments/1xtiws4/reclassifying_neoclouds_nbis_as_an_ai_native/), November 11, 2026. Used only to identify the asset-light/platform thesis; its assumptions did not set probabilities.

# Partition rule

## Definitions

A period is twelve months from the valuation date, not a fiscal year:

| Period | End date | Principal observable test |
|---|---|---|
| P1 | 2027-11-11 | Distress; 2026–27 contracted-capacity acceptance; Vineland and early Meta deployment; prepayment conversion to revenue. |
| P2 | 2028-11-11 | Distress; connected-to-active conversion; customer acceptance, credits and refunds; initial partner-capacity revenue. |
| P3 | 2029-11-11 | Distress; conversion of the announced 5 GW cohort; first meaningful contract renewals and hardware refresh. |
| P4 | 2030-11-11 | Distress; 2030 notes and asset-backed facility repayment/refinancing; Microsoft and early AI-cloud renewal evidence. |
| P5 | 2031-11-11 | Distress; Microsoft term completion; final O3 delivery test; initial O1/O2 mechanism tests. |
| P6 | 2032-11-11 | Distress and first persistence re-test for O1/O2, including Meta/backstop renewal and refresh economics. |
| P7 | 2033-11-11 | Distress and second persistence re-test. |
| P8 | 2034-11-11 | Distress, 2034 note repayment/refinancing and third persistence re-test. |
| P9 | 2035-11-11 | Distress and fourth persistence re-test. |
| P10 | 2036-11-11 | Distress, final persistence re-test and conclusive assignment. |

“Scheduled capacity” means capacity that a binding customer contract or dated company deployment statement said would be accepted and billable by the test date. Contracted land or power alone is excluded. If MW is not disclosed, customer acceptance, disclosed contract value and recognized revenue are used.

The numerical thresholds below are classification rules, not forecast assumptions. They separate causal mechanisms and prevent a small platform activity or brief profitable year from redefining the whole business.

## Ordered assignment

1. **Test O5 Financing break first, continuously and at every period end.** Assign O5 if Nebius or a material AI-cloud operating subsidiary files for insolvency, misses a debt payment beyond its cure period, enters a coercive exchange or court restructuring, loses control of material operating assets to creditors, or cannot refund terminated customer prepayments or fund binding obligations. Liquidation and creditor-led asset sales are O5. O5 overrides any earlier provisional classification.

2. **For companies that avoid O5, test O3 Delivery drag at P5.** Assign O3 if, because of construction, power, permitting, equipment, commissioning or customer-onboarding failure:

   - accepted and billable capacity delivered by its promised dates is below **70%** of the cumulative capacity scheduled through P5; or
   - cumulative delivery-related refunds, terminated commitments and service credits reach **10%** of the RPO immediately preceding the affected failures.

   Subsequent recovery remains part of O3 because the defining economic damage occurred during the buildout. Ordinary timing variance below these thresholds stays eligible for O1, O2 or O4.

3. **For the remaining survivors, test O1 Platform scale.** Assign O1 only if the following are true at P5 and in at least four of P6–P10, including P10:

   - at least **25% of AI-cloud revenue** comes from separately observable inference, search, agentic or software services, or from capacity whose facility and compute hardware are financed and owned by infrastructure partners;
   - no customer supplies more than **15%** of AI-cloud revenue and at least half of revenue comes from multi-tenant or non-dedicated accounts; and
   - trailing 24-month owner-cash margin is at least **15%**, with cumulative net borrowing no more than **5% of revenue** over the same period.

   If reporting does not permit these conditions to be established, the platform test is not passed.

4. **Test O2 Contracted scale next.** Assign O2 only if O1 was not assigned and the following are true at P5 and in at least four of P6–P10, including P10:

   - at least **50% of AI-cloud revenue** comes from accepted commitments with original terms of at least one year;
   - trailing 24-month owner-cash margin is at least **5%** after maintenance, hardware refresh and all working-capital investment; and
   - accepted/billable capacity and AI-cloud revenue are both higher at P10 than P5, showing that expiring Microsoft, Meta and early AI-cloud commitments were renewed or replaced.

5. **Assign O4 Competitive squeeze to every residual survivor.** This includes futures in which capacity is largely delivered but software remains an appendage, contracts are not replaced, utilization or pricing falls, refresh costs consume returns, customers internalize supply, or the owner-cash test fails without default.

## Cross-cutting events

- A macro, demand, cyber, regulatory, export-control, power, international or customer-default shock goes to O5 if it triggers the distress test, O3 if it triggers the delivery test, and otherwise affects the O1/O2 tests before falling to O4.
- A non-distress acquisition is classified using the continuing economics of the Nebius assets. If the buyer does not provide enough evidence to pass O1 or O2, the residual is O4.
- Noncore asset sales, dividends or spin-offs do not change the outcome; their cash and separately valued assets remain inside the assigned path.

## Overlap and coverage tests

- **O5 versus every other outcome:** no overlap because distress is tested first and overrides later assignments.
- **O3 versus O1/O2/O4:** no overlap because the material delivery test is applied before business-model tests and locks the non-distress delivery path.
- **O1 versus O2:** a company may satisfy both revenue descriptions, but O1 is tested first and requires material partner/software economics and lower reliance on borrowing. Any such future is assigned only to O1.
- **O4 versus all others:** O4 is the residual and therefore cannot overlap an earlier assignment.
- **Joint exhaustiveness:** every future is either distressed, materially delivery-impaired, a persistent platform business, a persistent contract-backed infrastructure business, or a surviving residual. The five outcomes therefore cover every future exactly once.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Platform scale** | Nebius passes the delivery gate and turns full-stack software, inference, agentic search, distribution and partner-owned hardware into a material multi-tenant business. **Judgment:** cumulative P1–P5 owner-cash margin **0–10%**, rising to **20–30% in P6–P10**. Early construction uses prepayments and contract-backed debt; thereafter partner capital and operating cash fund most incremental capacity, with no emergency equity. | **18%** | Initial asset-light arrangements, Token Factory usage, Palantir and TD SYNNEX support the mechanism. No disclosed partner MW, revenue or economics, early-stage management language and absent structural moats are the contrary evidence. [S3, S6, S7, S14–S17] | Provisionally observable at P5; conclusively resolved at **P10** after the persistence test. |
| O2 | **Contracted scale** | Nebius remains principally an owned/colocated GPU-infrastructure operator. Accepted Microsoft, Meta and mid-term AI-cloud commitments are renewed or replaced and fund continued deployment. **Judgment:** cumulative P1–P5 owner-cash margin **0–8%**, rising to **10–18% in P6–P10**. Financing remains customer prepayments, asset-backed debt, operating cash and refinancing of the 2030/2034 notes; periodic equity is possible but not distress-driven. | **42%** | $37.491 billion RPO, the Meta backstop, delivered Microsoft tranches and repeated financing access support the path. Customer concentration, refresh needs, capex intensity and acceptance conditions prevent a higher probability. [S2–S5, S8–S10] | Provisionally observable at P5; conclusively resolved at **P10** after renewals and persistence. |
| O3 | **Delivery drag** | Sites, power, hardware or commissioning arrive materially late; customers receive credits, refunds or terminate affected tranches. Nebius survives by delaying capex, substituting sites, refinancing and possibly issuing equity. **Judgment:** cumulative P1–P5 owner-cash margin **−10% to 0%**; recovery to **0–10% in P6–P10** as delayed capacity is completed or commitments are replaced. | **14%** | The connected-to-active lag, 2–3.5-year power conversion, Vineland enforcement and customer termination rights support the path. Completed tranches, local approval and regional delivery flexibility are contrary evidence. [S4, S7, S11–S13] | **P5**, or earlier if the delivery thresholds become mathematically impossible to avoid. |
| O4 | **Competitive squeeze** | Most capacity is delivered, but competitors, customers and hardware suppliers capture the economics. Platform services remain immaterial, contracts shorten or renew lower, and refresh requirements absorb D&A add-backs. The company continues operating and refinancing without formal distress. **Judgment:** owner-cash margin remains approximately **−5% to +5%** in both P1–P5 and P6–P10. Financing remains available but increasingly expensive or dilutive; expansion is curtailed. | **18%** | CoreWeave’s active and contracted scale, rapid Rubin performance gains, Nebius’s five-year depreciation assumption and absence of a structural moat support this outcome. Take-or-pay contracts, current scarcity and reported pricing strength are contrary evidence. [S1, S3, S4, S18] | Conclusively resolved at **P10** as the residual survivor. |
| O5 | **Financing break** | Delays, refunds, weak renewals or capital-market closure leave Nebius unable to refinance or fund obligations. A covenant breach, coercive exchange, restructuring, creditor asset sale or liquidation follows. **Judgment:** owner-cash margin is negative before the trigger and not meaningful after loss of going-concern status. New borrowing ceases or is available only through a court or creditor process. | **8%** | Capex at 8.22× TTM revenue, secured-asset covenants, the 364-day facility and 2030/2034 maturities create the mechanism. Cash, prepayments, investment-grade contracts and completed financings are strong contrary evidence. [S2, S4, S8–S10] | Immediately upon a qualifying distress event, at any time through **P10**. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Vineland approval, permits and delivery | Morgan Stanley call Q&A; local and trade news | City minutes show approval; NJDEP announced the unpermitted-generator penalty; the Clean Air Act notice names Nebius; Microsoft contract provides delay remedies. [S4, S11–S13] | **Drives O3; conditions O5.** The legal matter is not a separate outcome because its economic effect can range from manageable remediation to contract loss. |
| 5 GW contracted power versus active revenue | Goldman Sachs and Cantor call Q&A; management guidance | Management said almost all 5 GW should come online over 2–3.5 years and connected power requires further commissioning, networking and onboarding before revenue. [S7] | **Drives O3; conditions O2.** Contracted power is not treated as active capacity. |
| Funding mix, debt versus equity and dilution | Wolfe Research call Q&A; management | $775 million asset-backed facility, $5 billion notes, $3.5 billion 364-day facility, prepayments and ATM issuance. [S3, S8–S10] | **Drives O5; conditions every operating path.** Funding is an outcome input, not an independent bull/bear case. |
| Backlog and prepayment quality | Analysts and management | $37.491 billion RPO; $5.975 billion deferred revenue; Microsoft acceptance/refund terms; Meta dedicated and unsold-capacity obligations. [S2, S4, S5] | **Drives O2; conditions O3/O5.** Backlog is binding only to the extent delivery and service requirements are met. |
| Short-term premium contracts and auction pricing | Citi and BNP Paribas call Q&A; management | One three-to-six-month deal and a small auction pilot were disclosed; no recurring renewal history or segment economics were provided. [S3, S7] | **Conditions O2 or O4.** Rejected as a separate outcome because it is a pricing/contract-mix factor, not a causal business mechanism. |
| Asset-light infrastructure model | Baird call Q&A; management announcement; practitioner platform thesis | Partner model and initial arrangements announced, but no partner names, MW or economics; management called it early-stage. [S6, S7, S20] | **Drives O1.** The uncertainty is retained in the 18% probability rather than rejected for lack of current scale. |
| Token Factory, Tavily and full-stack inference | Baird Q&A; management; practitioner discussion | Workloads more than tripled and Tavily reported 2.5 million developers, but separate revenue and gross profit were not disclosed. [S3, S7] | **Drives O1; conditions O4.** Product usage alone does not establish protected economics. |
| Palantir and TD SYNNEX distribution | Company and partner announcements | Preferred sovereign-infrastructure integration and European distribution are signed; neither announcement discloses minimum revenue or volume. [S14, S15] | **Conditions O1.** Distribution becomes an outcome driver only if it produces the platform revenue and diversification tests. |
| AIB and NEOM capacity announcements | Company/partner announcements; trade press | AIB is a binding 12-year colocation contract funded partly by Nebius prepayments; NEOM is a preliminary offtake framework with Nebius deploying GPUs. [S16, S17] | **Conditions O2/O3; rejected as proof of O1.** Both presently make Nebius the compute owner/customer rather than demonstrating partner-owned hardware monetized through Nebius software. |
| Rival capacity, xAI and hyperscaler competition | Water Tower call Q&A; news and trade press | CoreWeave reported 1.7 GW active, 4.6 GW contracted, $132.5 billion backlog and rapid Rubin deployment. [S18] | **Drives O4.** New capacity is not merely market validation; it is observable supply and technology competition. |
| Meta may sell excess compute | News report | Meta’s latest 10-Q announces no third-party compute service and instead reports large cloud and infrastructure commitments, including a $14.72 billion contingent cloud-capacity obligation. [S19] | **Rejected as a current fact; conditions O4 if later confirmed.** No probability change was made from the unverified report itself. |
| 2026 revenue, ARR, margin and capex guidance | Management’s latest filed shareholder letter and call | Revenue $3.0–3.4 billion, exit ARR $7–9 billion, approximately 40% adjusted EBITDA margin, 5 GW contracted power and $20–25 billion capex. [S3, S7] | **Conditions O2/O3; not an outcome.** Adjusted EBITDA excludes the D&A and reinvestment that determine owner cash. |