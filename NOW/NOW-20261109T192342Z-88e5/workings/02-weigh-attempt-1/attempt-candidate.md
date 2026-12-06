# ServiceNow (NYSE: NOW) — weigh stage

**Valuation date:** November 9, 2026. Periods below are twelve-month periods from that date, not fiscal years.

All linked sources were retrieved November 9, 2026, by 14:03 CST. Probabilities are unconditional subjective judgments based on primary company, competitor and regulator evidence. Analyst questions, practitioner commentary and news were used only to identify issues to investigate; ratings, price targets, estimates and the market quote were excluded.

Calculations are reproduced in [02-weigh-outcomes.ps1](</C:/Users/Dylan/projects/company-reports/NOW/NOW-20261109T192342Z-88e5/workings/02-weigh-outcomes.ps1>). The probabilities sum to exactly `1.00`.

## Starting economics and measurement

The research-stage TTM baseline is:

- Revenue: $15.431 billion.
- Subscription revenue: $15.002 billion.
- Reported-net-income owner cash before acquisitions and financing: $2.386 billion, or **15.46% of revenue**.
- All-in owner cash after $10.036 billion of acquisitions, $227 million of strategic-investment purchases and $5.979 billion of net borrowing: $(1.898) billion, or **(12.30)%**.
- Cash and marketable securities: $6.961 billion.
- Gross debt: $7.600 billion.
- TTM operating-income/interest coverage: **9.45× derived**.
- Cash and marketable securities equal **91.59% of gross debt**.

For the outcome paths, **owner-cash margin** means:

> normalized net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing, divided by revenue.

SBC remains expensed and is never added back. Discretionary buybacks are outside the policy bridge. Future acquisition payments are included when assumed; the $10.036 billion already paid before the valuation date is not deducted again.

ServiceNow’s non-GAAP FCF target is not substituted for owner cash because CFO adds back SBC. Management’s commitment to reduce SBC below 10% of revenue by 2029 is evidence that owner-cash conversion can improve, not proof that it will. ([ServiceNow 2026 Financial Analyst Day presentation](https://s205.q4cdn.com/916135447/files/doc_presentation/2026/ServiceNow-FAD-2026.pdf), pp. 130–132.)

## Candidate investigation

### 1. AI becomes the enterprise execution layer

The favorable mechanism is not merely that ServiceNow sells an AI add-on. It is that third-party assistants and models call ServiceNow workflows through Action Fabric, while ServiceNow meters the resulting actions and governs agents through Control Tower. Existing workflow context and switching costs would then protect demand while consumption expands revenue per customer.

Evidence supporting the mechanism:

- Now Assist exceeded $600 million of ACV in 2025. ServiceNow AI crossed $1 billion in Q2 2026, and management raised the year-end target to $1.7 billion in Q3. Production agentic-AI consumption was up more than 13× year over year. ([2025 Annual Report](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000041/now2025ars.pdf), shareholder letter; [Q2 2026 results](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000072/erq2fy26.htm), pp. 1–2; [Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm), pp. 1–2.)
- Existing Now Assist renewals produced more than 3× ACV expansion, according to the analyst-day presentation. This is an observed aggregate result, although the cohort size and distribution were not disclosed. (Financial Analyst Day, p. 112.)
- The new commercial model retains subscription commitments but adds metered “assists.” AI, Moveworks, Workflow Data Fabric and Control Tower are bundled into Foundation, Advanced and Prime tiers rather than sold only as separate AI SKUs. (Financial Analyst Day, pp. 86 and 110–119.)
- OpenAI confirmed that its ServiceNow integration can retrieve context and execute workflow actions from ChatGPT; ServiceNow says each action consumes assists. ([OpenAI and ServiceNow partnership expansion](https://openai.com/index/openai-servicenow-partnership-expansion/?fresh=20261029), “Working with ServiceNow through ChatGPT”; Q3 call Q&A, Needham question.)
- Anthropic made Claude the default model for Build Agent, while ServiceNow remains model-agnostic. Anthropic and ServiceNow also target a 50% reduction in customer implementation time. ([ServiceNow–Anthropic announcement](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-and-Anthropic-partner-to-help-customers-build-AI-powered-applications-accelerate-time-to-value-and-apply-trusted-AI-to-critical-industries/default.aspx), “Advancing enterprise AI.”)
- NVIDIA, OpenAI, Anthropic, AWS and other vendors joined the Control Tower Alliance. These are non-exclusive partnerships but expand the interfaces through which ServiceNow workflows can be reached. ([Control Tower Alliance announcement](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-launches-Control-Tower-Alliance-to-help-enterprises-adopt-AI-safely-at-scale/default.aspx); [NVIDIA partnership](https://blogs.nvidia.com/blog/servicenow-autonomous-ai-agents-enterprises/).)

Management’s financial target is $30 billion-plus of subscription revenue in FY2030, with a $32 billion opportunity, AI at approximately 30% of ACV and a Rule of 60-plus. From the midpoint of FY2026 subscription guidance, $30 billion requires a **17.41% derived CAGR** and $32 billion requires **19.32%**. These are demanding but not disconnected from Q3 constant-currency subscription growth of 20.5%. (Financial Analyst Day, pp. 9 and 127–131.)

Contrary evidence:

- The definition of “ServiceNow AI” includes agentic capabilities, Control Tower and integrated Moveworks. The increase from 2025 Now Assist ACV to the 2026 target is therefore not a clean same-product growth series.
- AI ACV is not recognized revenue, and product-level revenue, gross margin and retention are not disclosed.
- Some large customers need ServiceNow-funded deployment expertise. This moved approximately 25 basis points of Q3 and an expected 50 basis points of Q4 value from subscription to professional-services revenue. Management says the support is temporary, but the need shows that implementation remains a constraint. (Q3 call Q&A, Wolfe, JPMorgan and Jefferies questions.)
- Management’s analyst-day 4.5× ACV illustration explicitly assumes seat erosion and is an illustrative model, not a measured customer cohort. (Financial Analyst Day, p. 118.)
- OpenAI, Anthropic, NVIDIA and hyperscalers can work with competing platforms. The partnerships are distribution and product support, not exclusive moats.
- Q4 cRPO guidance of 18.5% does not yet show the overall top-line acceleration that AI leadership requires.

This mechanism is retained as **O1 AI Orchestrator**, but the uncertainty remains in its probability.

### 2. The installed workflow franchise compounds without an AI inflection

The leading non-transformational mechanism is that switching costs, multi-workflow adoption and advance-billed subscriptions sustain durable expansion, while AI improves retention and price realization without becoming a new economic layer.

Supporting evidence:

- The reported renewal rate remains 98%, although it omits most downsells.
- RPO was $29.7 billion and grew 22.5% in constant currency; cRPO was $13.65 billion and grew 21%.
- Approximately 680 customers exceed $5 million of ACV, up about 23% year over year.
- More than 90% of customers use multiple workflows, according to the 2025 annual report.
- Customer-specific workflows, data, integrations, controls and training create the structural switching-cost moat classified in research.
- Q3 subscription revenue grew 20.5% in constant currency even before the asserted AI consumption acceleration is fully reflected in recognized revenue.

Sources: [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), RPO note p. 17 and metrics pp. 32–33; Q3 results, pp. 1–2; 2025 Annual Report, shareholder letter.

The Q4 cRPO guide does not by itself establish deterioration. Management identified early renewals pulled into Q3, public-sector on-premise mix, termination-for-convenience clauses and deployment-service accounting as approximately quantifiable timing or classification effects. Conversely, these explanations do not prove that organic growth will remain near 20%; cRPO remains useful evidence, and individual acquired-company contributions are not fully separated.

Contrary evidence includes missing net revenue retention, a renewal metric that hides ordinary downsells, maturing scale, shorter federal contracts, cloud-cost exposure and the rival products discussed below.

This mechanism is retained as **O2 Workflow Compounder** and is the largest probability because it relies on the demonstrated switching-cost moat rather than a new moat or failed competitor response.

### 3. Acquisitions broaden the product but fail to earn their cost

This differs from competitive displacement. The core workflow franchise remains sticky, but acquired security, identity and employee-experience products fail to generate enough incremental revenue or owner cash to justify the purchase price and integration cost.

Supporting evidence for the risk:

- Armis cost approximately $7.75 billion in cash. The announcement said ARR had surpassed $340 million, implying a purchase-price/announced-ARR-floor ceiling of **22.79× derived**. The exact multiple is somewhat lower because ARR was above $340 million. ([Armis acquisition announcement](https://investor.servicenow.com/news/news-details/2025/ServiceNow-to-acquire-Armis-to-expand-cyber-exposure-and-security-across-the-full-attack-surface-in-IT-OT-and-medical-devices-for-companies-governments-and-critical-infrastructure-worldwide/default.aspx), “Transaction Details.”)
- Armis created $5.323 billion of goodwill and $2.530 billion of identifiable intangibles. Veza added $826 million of goodwill and $356 million of intangibles. Moveworks cost approximately $2.4 billion, and five other 2026 acquisitions cost $612 million. (September 2026 Form 10-Q, business-combination note pp. 11–13.)
- Armis was expected to contribute approximately 125 basis points to FY2026 subscription growth while reducing subscription gross margin by 25 basis points, operating margin by 75 basis points and non-GAAP FCF margin by 200 basis points. ([Q1 2026 investor presentation](https://s205.q4cdn.com/916135447/files/doc_financials/2026/q1/ServiceNow-1Q26-Investor-Presentation.pdf), p. 8.)
- Acquired-intangible amortization reached a derived $535 million TTM, while business-combination costs reached $218 million.
- Several acquisitions are being integrated at once, and no acquisition-level revenue, gross profit or owner cash is disclosed.

Contrary evidence:

- Armis ARR was growing more than 50% at announcement.
- Management said Moveworks, Veza and Armis produced approximately $100 million of ACV in their first three quarters and were ahead of internal expectations. This is a management statement from the Q3 call, not a filing-level acquired-revenue reconciliation.
- Armis and Veza fill identifiable security and identity gaps around Control Tower rather than duplicating existing products.
- On October 13, management said it saw no strategic gaps requiring another large acquisition and denied interest in Decagon. This reduces, but does not eliminate, future capital-allocation risk. ([ServiceNow statement on M&A](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-statement-on-MA/default.aspx).)
- Liquidity and interest coverage provide time for integration.

This mechanism is retained as **O3 Acquisition Overreach**.

### 4. Rivals or trust failures overcome switching costs

This is not ordinary slowing. The mechanism requires the installed workflow moat to fail: customers accept migration costs because rival suites bundle service management, AI reduces implementation cost, or legal/security failures make remaining on ServiceNow less attractive.

Primary contrary evidence to the leading thesis is now observable:

- Salesforce says more than 180 organizations selected Agentforce IT Service within four months of general availability. Its announcement names CoolSys and Sunrun as replacing legacy ServiceNow/ITSM implementations. The claims are Salesforce’s and are not independently audited, but they are direct evidence of an operating rival and actual replacement decisions. ([Salesforce, “180 Organizations Adopt Agentforce IT Service”](https://www.salesforce.com/news/press-releases/2026/02/26/agentforce-it-service-selected-for-itsm/), customer sections.)
- Atlassian reported more than 65,000 Service Collection customers and enterprise ARR growth above 50%. It has expanded Jira Service Management into customer service, hardware assets, AI agents and service operations, supports 100,000 users per site, and is pursuing higher government certifications. ([Atlassian Q3 FY2026 shareholder letter](https://www.atlassian.com/blog/announcements/shareholder-letter-q3fy26), “Service Collection”; [Team ’26 Europe announcement](https://www.atlassian.com/blog/company-news/team26-europe-service-collection), product sections.)
- ServiceNow itself describes competition as fragmented with low barriers and warns about bundling, price pressure, blocked integrations and AI-native competitors. (2025 Form 10-K, competition and risk factors pp. 17–18 and 27–40.)
- The June 2026 unauthorized-access issue attacks trust in a platform holding sensitive workflows. The scope and financial effect remain undisclosed. ([ServiceNow TrustShare advisory](https://trust.servicenow.com/notifications), “What Happened?” and “How Did We Respond?”.)
- The DOJ government-hiring investigation could impair regulated-market access or reputation, although no fine or debarment has been disclosed.
- Practitioner reports of pricing pressure, technical debt and difficult upgrades provide leads consistent with migration incentives, but are not used as factual churn evidence.

Contrary evidence to displacement remains strong: 98% reported renewals, $29.7 billion RPO, growing large-customer counts, multi-workflow use and costly migrations. Salesforce’s 180 selections are small relative to ServiceNow’s approximately 8,700 customers and do not disclose displaced ServiceNow ACV.

This mechanism is retained as **O4 Platform Displacement** rather than assumed from competitor announcements alone.

### 5. Formal financing distress

A default or restructuring path is separated from operating impairment.

Current evidence makes it a tail:

- $6.961 billion of cash and marketable securities against $7.600 billion of gross debt.
- A $3 billion undrawn revolver due in 2031.
- Derived 9.45× TTM operating-income/interest coverage.
- Derived gross debt of 3.19× pre-acquisition owner cash.
- $2.1 billion of commercial paper is short-term, but the next senior-note maturity is $750 million in 2028.
- The company continued to produce positive operating owner cash before the already completed acquisitions.

Sources: September 2026 Form 10-Q, balance sheet, debt note pp. 18–19 and liquidity section; [April 2026 revolving-credit filing](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000030/now-20260401.htm), Item 1.01.

Distress would require a combination such as sustained platform displacement, acquisition underperformance, inability to refinance commercial paper and notes, and a major regulatory or cybersecurity loss. It is retained as **O5 Capital Distress** with a 1% probability so that default, restructuring and liquidation futures are not mixed into an operating-impaired DCF.

## Candidates not retained separately

- **Cybersecurity event:** cross-cutting. It enters O1 or O2 if absorbed, O4 if it causes sustained migration or loss of regulated access, and O5 if it contributes to insolvency.
- **DOJ or other regulation:** cross-cutting under the same rule.
- **Macroeconomic recession:** affects contract timing, downsells, margins and financing inside every outcome; it does not by itself define a distinct business mechanism.
- **Continued megadeals:** not retained because management says no large strategic gaps remain. A future large acquisition is assigned according to its result: O3 if it causes overreach, O5 if it causes distress, O1 if it helps satisfy the AI test, and otherwise O2 or O4.
- **“Death of SaaS” as a standalone outcome:** merged into O4 when AI or outcome-based alternatives actually cause migration; mere seat erosion with rising consumption belongs in O1 or O2.
- **A generic margin-success or margin-failure ladder:** rejected because margin is a consequence of AI monetization, workflow durability, acquisition returns or displacement, not a separate mechanism.
- **Federal collapse:** not separate; federal timing without customer loss remains O1/O2/O3, sustained debarment-driven migration enters O4, and insolvency enters O5.

## Probability judgments

### O1 AI Orchestrator — 29%

Support comes from the $1.7 billion AI ACV target, 13× production consumption, measured expansion at renewals, current subscription growth, model-provider integrations and a commercial design that monetizes third-party interfaces.

The probability remains below one-third because the AI definition has broadened, AI revenue and gross margin are undisclosed, implementation support is required, current cRPO has not accelerated, and competitors can access the same model providers. The 30%-of-ACV and $30 billion targets are management goals, not assumed facts.

### O2 Workflow Compounder — 40%

This receives the largest probability because it requires only that the existing switching-cost moat continue to work. The 98% renewal rate, RPO, large-customer growth and multi-workflow adoption are demonstrated. It also accommodates useful but non-transformational AI.

Contrary evidence is the absence of NRR, ordinary downsells excluded from renewal, maturing scale, rival product launches and the possibility that consumption mainly offsets seat erosion.

### O3 Acquisition Overreach — 17%

The probability reflects more than $10 billion of recent cash acquisitions, high goodwill, a high Armis purchase/ARR ratio, simultaneous integration and material near-term margin headwinds. The acquired contribution is not transparent.

The probability is limited by Armis’s pre-acquisition growth, strategic fit, management’s early $100 million ACV claim, current liquidity and the statement that no further large strategic acquisition is needed.

### O4 Platform Displacement — 13%

Salesforce has named ServiceNow replacements, Atlassian is expanding rapidly, and ServiceNow acknowledges low barriers and bundling threats. AI can also lower implementation and migration costs, while cybersecurity or government-contract failures can make customers accept switching expense.

The probability remains below the acquisition-drag probability because current renewal, RPO, workflow breadth and integration costs show that the installed moat is operating now.

### O5 Capital Distress — 1%

This captures formal default/restructuring futures without contaminating O4’s operating value. Current liquidity, interest coverage and operating cash generation make it remote. It requires several adverse mechanisms to coincide or a much larger undisclosed liability.

## Economic sizing

The following are evidence-sized operating envelopes for the later model, not DCF schedules.

| Outcome | Subscription-revenue path from $15.002bn TTM | Policy owner-cash margin | Financing path |
|---|---|---|---|
| O1 AI Orchestrator | P1–P5 CAGR 16%–20%, producing $31.5bn–$37.3bn in P5; P6–P10 CAGR 10%–14%, producing $50.7bn–$71.9bn in P10. | P5 18%–22%; P10 22%–26%. SBC falls toward or below 10%, AI consumption exceeds seat erosion, and working capital remains generally favorable. | Commercial paper is refinanced or repaid without stress; no new megadeal; scheduled net debt repayment is included in owner cash. |
| O2 Workflow Compounder | P1–P5 CAGR 10%–14%, producing $24.2bn–$28.9bn; P6–P10 CAGR 6%–9%, producing $32.3bn–$44.4bn. | P5 16%–20%; P10 18%–22%. AI mainly protects retention and raises selected customer spend. | Existing maturities are refinanced and then gradually repaid; tuck-ins remain small; no funding constraint. |
| O3 Acquisition Overreach | P1–P5 CAGR 7%–11%, producing $21.0bn–$25.3bn; P6–P10 CAGR 4%–7%, producing $25.6bn–$35.5bn. Core renewals remain relatively high, but acquired security/AI products under-earn. | P5 9%–14%; P10 13%–17% after integration stabilizes. No SBC addback; continuing integration and restructuring cash costs are included. | Buybacks can stop; commercial paper and notes are rolled; gross debt remains roughly $6bn–$8bn through P5. There is no formal default—otherwise O5 applies. |
| O4 Platform Displacement | P1–P5 CAGR (2)%–5%, producing $13.6bn–$19.1bn; P6–P10 CAGR (3)%–3%, producing $11.6bn–$22.2bn. Deferred-revenue cash benefits weaken or reverse as renewals and expansion deteriorate. | P5 (2)%–6%; P10 0%–8% after restructuring. | Buybacks cease, the revolver may be used and debt may be refinanced at higher cost. If payment default or restructuring occurs, the path is O5. |
| O5 Capital Distress | Severe contraction or liability shock makes a continuous operating-revenue CAGR unsuitable. | Negative before restructuring; post-reorganization cash belongs to the reorganized security and is not a going-concern continuation of the current common equity. | Commercial paper or note obligations cannot be repaid/refinanced, leading to default, distressed exchange, court restructuring or liquidation. |

The $30 billion FY2030 target sits inside O1 rather than O2 because it requires approximately 17.4% annual growth from FY2026 guidance. O2 does not assume management’s target, though the top of its envelope approaches it with a delay.

## Partition rule

### Measurement conventions

- **P1:** November 10, 2026–November 9, 2027.
- **P2:** ends November 9, 2028.
- **P3:** ends November 9, 2029.
- **P4:** ends November 9, 2030.
- **P5:** ends November 9, 2031.
- **P6:** ends November 9, 2032.
- **P7:** ends November 9, 2033.
- **P8:** ends November 9, 2034.
- **P9:** ends November 9, 2035.
- **P10:** ends November 9, 2036.

At each period end, use the latest company-reported TTM period ending within 90 days of November 9. Record subscription growth, RPO/cRPO growth, renewal or gross retention, owner-cash margin, AI ACV share, acquisition impairments/divestitures, acquired-product ACV where disclosed, gross debt and any default event. If a definition changes, use the company’s reconciled successor measure; if no reconciliation is available, the affected affirmative test is not satisfied and the residual rule applies.

“Acquisition cohort” means Moveworks, Armis, Veza and the other businesses acquired in 2025–2026. “AI ACV” uses ServiceNow’s disclosed definition, including agentic AI, Control Tower and integrated Moveworks.

Classification is made after P10 using the following order:

1. **O5 Capital Distress:** assign immediately if at any time in P1–P10 the company enters bankruptcy, liquidation, a court-supervised reorganization, a debt-for-equity restructuring caused by inability to pay, a distressed exchange, or a payment default not cured within 30 days.

2. **O4 Platform Displacement:** if O5 does not apply, assign O4 when either the company sells or exits the core workflow platform, or when at two consecutive period ends after P2:

   - subscription growth is 5% or less;
   - renewal/gross retention is below 94%, or RPO/cRPO declines; and
   - primary evidence attributes a material portion of the deterioration to customer migration, competitive bundling, AI/SaaS substitution, loss of trust, debarment/regulatory exclusion, or another cross-cutting shock that causes sustained downsells or departures.

3. **O3 Acquisition Overreach:** if neither prior test applies, assign O3 when the core renewal measure remains at least 94% and at least two of the following are observed by P5 or P10:

   - cumulative impairment or realized divestiture loss on the acquisition cohort reaches $3 billion;
   - owner-cash margin is below 12% at two consecutive period ends and company evidence attributes the shortfall materially to acquisition integration or acquired-product economics;
   - the acquisition cohort is materially divested or shut down, or disclosed annual ACV attributable to it remains below $1 billion at P5 or $2 billion at P10.

4. **O1 AI Orchestrator:** if none of the prior tests applies, assign O1 under either:

   - the on-time test: by P5, AI is at least 25% of total ACV, subscription revenue is at least $30 billion and owner-cash margin is at least 18%, followed by average owner-cash margin of at least 20% in P6–P10; or
   - the delayed test: by P10, AI is at least 30% of total ACV, trailing-three-year subscription growth is at least 10% and owner-cash margin is at least 20%.

5. **O2 Workflow Compounder:** assign every remaining future to O2. This includes partial AI adoption, moderate acquisition underperformance, ordinary recessions and manageable regulatory or cyber costs that do not satisfy an earlier test.

This ordering handles every cross-cutting shock: insolvency goes to O5; sustained customer migration goes to O4; acquisition-specific failure with the core intact goes to O3; an absorbed shock followed by the AI thresholds goes to O1; otherwise it goes to O2.

Pairwise overlap is eliminated as follows:

- O5 has priority over every operating outcome.
- O4 is tested before O3, and O3 requires the core retention measure to remain at least 94%; a rare mixed future is assigned O4.
- O3 is tested before O1 and requires acquisition impairment and/or persistently low owner cash, inconsistent with O1’s sustained margin test.
- O1 and O2 are complements because O2 is the explicit residual.
- The residual makes the five outcomes jointly exhaustive even when the company stops disclosing a metric.

### Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **AI Orchestrator** | ServiceNow becomes the governed execution and action layer for internal and third-party agents. Hybrid subscription/consumption pricing produces more ACV than seat automation removes; Control Tower, Action Fabric, Moveworks, Armis and Veza reinforce cross-workflow adoption. P1–P5 subscription CAGR 16%–20%; P6–P10 10%–14%. Owner-cash margin reaches 18%–22% in P5 and 22%–26% in P10. | **29%** | $1.7bn AI ACV target, 13× consumption, more than 3× renewal expansion, current 20.5% constant-currency growth and model-provider integrations support it. Broadened definitions, undisclosed AI revenue/margin, deployment support and strong rivals keep it below one-third. | Provisionally by P5 through the AI-share, $30bn subscription and margin tests; finally by P10 through sustained owner cash or the delayed AI test. |
| O2 | **Workflow Compounder** | Existing workflow switching costs and multi-product expansion sustain growth, but AI is mainly an extension of the core rather than a new execution-layer economy. P1–P5 subscription CAGR 10%–14%; P6–P10 6%–9%. Owner-cash margin reaches 16%–20% in P5 and 18%–22% in P10. | **40%** | It relies on the demonstrated moat: 98% reported renewal, $29.7bn RPO, growing large customers and multi-workflow use. Missing NRR, downsells, maturing scale and competition are the contrary evidence. | Only finally resolved at P10 as the residual after all affirmative tests; renewal, organic growth and owner-cash evidence accumulate each period. |
| O3 | **Acquisition Overreach** | The core remains sticky, but recently acquired security, identity and employee-experience assets do not earn their purchase price. Integration, amortization, restructuring and debt suppress owner cash; no formal default occurs. P1–P5 subscription CAGR 7%–11%; P6–P10 4%–7%. | **17%** | More than $10bn of cash acquisitions, high goodwill, the Armis valuation and current margin headwinds support the risk. Armis growth, product fit, early ACV and the decision to avoid further megadeals oppose it. | P5 or P10, using cohort ACV, impairment/divestiture, attributable integration cost, owner-cash margin and intact-core retention. |
| O4 | **Platform Displacement** | Competitor suites, AI-native substitution, pricing/technical-debt pressure or a trust/regulatory rupture make customers accept migration costs. Renewal, RPO and advance-billing economics deteriorate. P1–P5 subscription CAGR (2)%–5%; P6–P10 (3)%–3%; owner-cash margin remains between roughly (2)% and 8%. | **13%** | Salesforce names ServiceNow replacements, Atlassian is expanding rapidly, and ServiceNow acknowledges low entry barriers. Current RPO, renewal and switching costs provide strong contrary evidence. | When the sustained two-period growth/retention test and primary causal evidence are both observed; final fallback test at P10. |
| O5 | **Capital Distress** | A combined operating, acquisition, regulatory or cyber shock prevents refinancing or repayment and leads to default, distressed exchange, restructuring or liquidation. Current common equity is valued through the restructuring outcome rather than a going-concern DCF. | **1%** | Short-term commercial paper and acquisition debt create a channel, but $6.961bn liquidity, the undrawn revolver, positive owner cash and 9.45× interest coverage make it remote. | Immediately upon the specified default, distressed-exchange, restructuring, bankruptcy or liquidation event; otherwise ruled out after P10. |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| When AI ACV will accelerate total revenue and cRPO | Morgan Stanley and Wolfe Research Q3 call questions; management targets | Q3 results show $1.7bn AI ACV target and 13× consumption; Financial Analyst Day pp. 119 and 127–130 sets 30% AI ACV and $30bn-plus subscription target. | **Drives O1; conditions O2.** AI leadership requires recognized growth and owner cash, not ACV alone. |
| Whether AI is accretive or cannibalizes software seats | William Blair Q3 call question; “death of SaaS” news discussion | Financial Analyst Day p. 118 explicitly illustrates seat erosion but 4.5× ACV; Q3 call says advanced customers expanded usage 3–4× and renewed with more tokens. | **Drives O1 versus O4.** Net consumption must exceed seat and price erosion. |
| Customer-funded deployment support and revenue reclassification | JPMorgan, Jefferies and Wolfe Q3 questions | Management quantified 25 bps in Q3 and 50 bps in Q4 moving from subscription to services and said assisted customers adopted twice as fast in five weeks. | **Conditions O1, O2 and their margins.** Retained as an early-adoption cost, not treated as permanent without evidence. |
| Q4 cRPO deceleration | Wolfe and Morgan Stanley call questions; investor and practitioner discussion | Q3 Form 10-Q and call identify early renewals, public-sector on-premise mix, termination-for-convenience clauses and deployment services; Q4 guide is 18.5%. | **Conditions O2 and O4.** Timing explanations partly confirm, but do not eliminate, the possibility of organic slowing. |
| Control Tower adoption before broad agent deployment | Evercore ISI Q3 question; management announcements | Financial Analyst Day pp. 27–30 and Q3 announcements describe governance, Action Fabric and assist monetization; Control Tower Alliance has multiple founding partners. | **Drives O1.** Prospective ecosystem claims remain uncertain and are reflected in probability. |
| Monetizing actions initiated through ChatGPT and other interfaces | Needham Q3 question; OpenAI announcement | OpenAI confirms the workflow integration; ServiceNow says every ServiceNow action consumes assists even when initiated in ChatGPT. | **Conditions O1 and O2.** The integration supports reach, but is non-exclusive and not a separate moat. |
| Armis, Veza and Moveworks returns | Analysts, acquisition news and management | Armis announcement: >$340m ARR and $7.75bn price; Q1 presentation p. 8 quantifies contribution and margin headwinds; Q3 10-Q gives goodwill/intangibles. | **Drives O3; conditions O1.** Successful security integration helps O1; inadequate return with core retention produces O3. |
| Further large acquisitions | M&A reporting and company announcement | ServiceNow’s October 13 statement says it has no intention to buy Decagon and sees no strategic gap requiring a large acquisition. | **Rejected as a separate outcome.** A future deal is assigned by its economic result under the partition. |
| Salesforce entering ITSM | Salesforce announcement and industry news | Salesforce says 180 organizations selected Agentforce IT Service and names customers replacing legacy ServiceNow/ITSM systems. | **Drives O4.** It confirms substitution is possible but does not yet establish material ServiceNow-wide churn. |
| Atlassian expanding from Jira into enterprise service management | Atlassian announcements and filings | Atlassian reports 65,000-plus Service Collection customers, >50% enterprise ARR growth, 100,000-user scale and broader service/asset/AI products. | **Drives O4.** Direct primary competitor evidence; regulated-market parity remains prospective. |
| OpenAI, Anthropic, NVIDIA and hyperscaler partnerships | Company and partner announcements | OpenAI and NVIDIA independently confirm integrations; Anthropic is Build Agent’s default model; all remain model/vendor choices rather than exclusive arrangements. | **Conditions O1, not a separate outcome or moat.** They expand distribution while also remaining available to rivals. |
| $30bn subscription revenue, Rule of 60+, 30% AI ACV and SBC below 10% | Management Financial Analyst Day | Financial Analyst Day pp. 9 and 127–132; $30bn requires a derived 17.41% CAGR from FY2026 guidance. | **Sizes O1 and the upper part of O2; not accepted as fact.** Each target must be earned through observable tests. |
| AI-driven internal productivity and declining support headcount | Bernstein Q3 call question; management | Management says internal AI produced $1bn of efficiencies, quota-bearing sellers rose while support roles fell; 9M26 severance was $167m in the Form 10-Q. | **Conditions owner-cash margins in O1–O3.** Company-estimated efficiency is favorable evidence; severance and implementation needs are contrary evidence. |
| DOJ hiring investigation and federal exposure | Filing, news and management discussion | September 2026 Form 10-Q p. 27 discloses the investigation; one federal channel partner is 12% of revenue and 20% of receivables. | **Cross-cutting condition.** O1/O2 if resolved without lasting loss, O4 if it causes debarment or migration, O5 only if it contributes to insolvency. |
| June 2026 unauthorized-access issue | Company advisory and security press | ServiceNow TrustShare says a subset of instances showed unattributed activity and were patched; scope and financial impact remain undisclosed. | **Cross-cutting condition.** It attacks trust durability but becomes O4 only with sustained customer loss and O5 only with financing distress. |