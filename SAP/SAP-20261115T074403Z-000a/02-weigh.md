# SAP SE — Weigh Stage

Valuation date remains **2026-11-15**. All new sources were retrieved on **2026-11-15 between 02:08 and 02:12 CST**. Probabilities are disclosed subjective judgments based on primary evidence, not empirical frequencies. Outside commentary identified questions but did not determine an assumption.

No market quote, analyst estimate, consensus forecast, price target or reverse DCF was used.

The outcome economics and exact probability check reproduce in [02-weigh-outcomes.ps1](</C:/Users/Dylan/projects/company-reports/SAP/SAP-20261115T074403Z-000a/workings/02-weigh-outcomes.ps1>). The script exits with probabilities summing to **1.00** and absolute difference from one of **0.00**.

## Starting point

The research-stage TTM baseline through September 2026 was:

- Revenue: **€39,387 million**.
- Reported owner cash: **€7,615 million**.
- Reported owner-cash margin: **19.33%**.
- Current cloud backlog: **€24.144 billion**, up 26% at constant currencies.
- Q3 cloud revenue: up 25% at constant currencies.
- Q3 Cloud ERP Suite revenue: up 28% at constant currencies and 89% of cloud revenue.
- Q3 Extension Suite growth: only 8% at constant currencies.
- Nine-month software-support revenue: down 6% at constant currencies.
- Nine-month services revenue: down 3% at constant currencies.
- Q3 non-IFRS cloud gross margin: **74.3%**, down 0.7 percentage points.

[SAP Q3 2026 Statement, pp. 1–4, 8–11 and 14–21](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf); [SAP Q3 2026 results, financial-performance tables](https://www.sap.com/investors/en/financial-documents-and-events/recent-results.html).

The TTM owner-cash margin is not a normalized terminal margin: it includes unusual litigation and equity-investment results, a large acquisition-spending year and positive net borrowing.

## Investigation of the decisive mechanisms

### 1. Installed-base migration

The strongest currently observable mechanism is migration of SAP’s installed base to S/4HANA Cloud and RISE.

Supporting evidence:

- Cloud ERP Suite revenue and current cloud backlog are growing materially faster than group revenue.
- SAP was still signing named RISE, GROW, AI and data customers in Q3, while numerous customers went live.
- Business Suite 7 mainstream maintenance ends in 2027. Optional extended maintenance through 2030 costs an additional two percentage points on the maintenance base.
- SAP commits to maintain at least one S/4HANA release through 2040. This reduces product-obsolescence risk for customers that migrate. [SAP Support, “Innovation Commitment for SAP S/4HANA until 2040” and Business Suite 7 maintenance section](https://support.sap.com/en/offerings-programs/strategy.html).
- SAP says recent RISE transactions increasingly include BTP, AI and data capabilities rather than only a technical ERP move. This is a management statement, not a disclosed product-revenue split. [SAP official Q3 2026 call replay, prepared remarks and Q&A](https://sap.webcasts.com/starthere.jsp?ei=1759328&tp_key=a337aacc3f).

Contrary evidence:

- Customers can remain on extended maintenance through 2030 or enter customer-specific maintenance afterward.
- The July 2026 European Commission commitments make it easier to split landscapes, use third-party support and restart support without some prior penalties. The commitments apply globally for ten years. [European Commission, July 9, 2026 decision summary](https://competition-policy.ec.europa.eu/about/news/commission-accepts-binding-commitments-sap-address-competition-concerns-about-services-its-popular-2026-07-09_en); [SAP implementation details](https://support.sap.com/en/release-upgrade-maintenance/maintenance-information/on-premise-maintenance-and-support.html).
- Support and licence revenue are already declining. Cloud growth must first replace those streams before it produces equal group growth.
- SAP said approximately half of annual bookings occur in Q4 and warned that macro and political uncertainty could affect the decisive booking period and the 2027 growth trajectory.
- Outside practitioner surveys continue to report planned investment in on-premise S/4HANA and ECC. That evidence identified migration deferral as a candidate but was not used numerically in the probability.

Conclusion: migration is likely to remain the primary growth mechanism, but neither the 2027 nor 2030 maintenance date forces an immediate cloud conversion. The evidence supports separate “migration compounding” and “migration deferral” outcomes.

### 2. AI and Business Data Cloud monetization

SAP has moved beyond announcing AI products to publishing a commercial model:

- Base AI is included with cloud subscriptions.
- Premium AI is sold through annually purchased AI Units.
- Standard agent actions cost 0.02 AI Units and advanced actions 0.05 AI Units; other capabilities can be priced per user, request, record or action.
- Unused AI Units expire after twelve months.
- The model creates paid consumption upside, but included Base AI can also make AI a retention feature rather than a separate revenue stream. [SAP Business AI pricing, “Base AI,” “Premium AI” and AI Unit sections](https://www.sap.com/products/artificial-intelligence/pricing.html); [SAP AI Units](https://www.sap.com/products/artificial-intelligence/ai-units.html).

The platform case rests on combining SAP application context with SAP and non-SAP data:

- Business AI Platform combines BTP, Business Data Cloud, Knowledge Graph and Joule Studio.
- SAP announced agent/model partnerships with Anthropic, AWS, Google Cloud, Microsoft, NVIDIA and others. [SAP, “Unveils the Autonomous Enterprise,” May 12, 2026](https://news.sap.com/2026/05/sap-sapphire-sap-unveils-autonomous-enterprise/), platform and partnership sections.
- Reltio adds master-data management across SAP and non-SAP sources.
- Dremio adds an open Apache Iceberg lakehouse and federated non-SAP data access.
- Prior Labs adds tabular foundation-model research.
- The pending TechWolf acquisition would add a workforce context graph to SuccessFactors; terms were not disclosed and closing was expected in Q4 2026. [SAP Reltio announcement](https://news.sap.com/2026/03/sap-to-acquire-reltio/); [SAP Dremio announcement](https://news.sap.com/2026/05/sap-to-acquire-dremio-unify-sap-and-non-sap-data-power-agentic-ai/); [SAP TechWolf announcement](https://news.sap.com/2026/10/sap-to-acquire-techwolf-evidence-based-work-age-of-ai/).

Management also stated that most recent RISE deals include AI and data and cited up to €3 billion of internal efficiency opportunity over two years. It did not disclose AI Units sold, AI consumption, AI revenue, renewal rates or the acquired products’ returns. [SAP Q3 call replay, Q&A on backlog composition, AI credits and operating leverage](https://sap.webcasts.com/starthere.jsp?ei=1759328&tp_key=a337aacc3f). The [outside transcript, Q&A lines 296–325 and 355–380](https://www.fool.com/earnings/call-transcripts/2026/10/21/sap-sap-q3-2026-earnings-call-transcript/) supplies the speaker and question locators; the official webcast is the underlying primary evidence.

Product limitations are still acknowledged:

- Management said agent accuracy is a continuing task and response time requires further work.
- Consumption pricing will only gradually loosen the relationship between cloud backlog and revenue.
- Q3 cloud gross margin declined despite revenue growth, reflecting AI/cloud investment, hardware costs and other factors.
- Reltio and Dremio together contributed €49 million of Q3 revenue and a €59 million operating loss in the acquisition disclosures.

Conclusion: paid AI consumption is observable as a commercial mechanism but not yet observable as a material financial contribution. It therefore supports a distinct upside outcome rather than inclusion in the leading outcome as an already proven revenue engine.

### 3. AI-enabled cost reduction versus delivery cost

Management is using AI internally in software development, testing, sales, finance, HR, system deployment, monitoring and incident management. Its stated operating framework is to contain total expense growth, including cost of revenue, to approximately 80%–90% of revenue growth. [SAP Financial Analyst Conference 2026, operations and finance sections](https://www.sap.com/investors/en/financial-documents-and-events/events/fac.html); [SAP Q3 call replay, margin Q&A](https://sap.webcasts.com/starthere.jsp?ei=1759328&tp_key=a337aacc3f).

Evidence for leverage:

- IFRS and non-IFRS Q3 operating profit grew 18%.
- Management reported more code contributions and internal central-function productivity, although those operational measures were not independently audited.
- SAP expects to reduce some third-party cloud-delivery contractor work through automation.

Evidence against immediate leverage:

- Q3 non-IFRS cloud gross margin fell 0.7 percentage points.
- SAP is increasing software, AI, cloud and sovereign-cloud investment.
- Model inference, hardware, sovereign deployment and acquired-company losses are real costs.
- Management said the efficiency levers are needed merely to keep cloud gross margin stable while absorbing sovereign cloud, retail/transactional activity, BDC and acquisitions.

SAP has committed more than €20 billion of long-term additional sovereign-cloud investment and reports more than 180 sovereign-cloud customers. Timing, accounting classification and expected revenue were not disclosed, so the commitment cannot be inserted as €20 billion of capex. It is reflected as higher capex/operating cost inside the outcomes. [SAP Sovereign Cloud product page, operating statistics](https://www.sap.com/products/security-and-sovereignty.html); [SAP, European sovereign-cloud announcement](https://news.sap.com/2025/09/sap-deepens-european-cloud-sovereignty-offering-unlock-regional-ai-innovation/).

Conclusion: AI productivity and AI delivery cost are competing mechanisms. Margin expansion is not assumed merely because SAP deploys AI.

### 4. Headless applications and agent disintermediation

An analyst specifically questioned whether enterprise software becomes “headless”: users interact with a general AI layer while underlying applications become interchangeable systems of record. SAP argues that its business-process context, identity, permissions and data ontology give its agents an advantage.

Competitor primary evidence shows the threat is operational, not hypothetical:

- Microsoft’s Dynamics 365 ERP MCP server is generally available and exposes more than 650,000 ERP actions to customer and partner agents. Microsoft is building agentic processes across Copilot, Teams, email and Dynamics. [Microsoft, “Dynamics 365 ERP MCP Server now generally available,” February 18, 2026](https://microsoftpartners.microsoft.com/abs/blog?title=Dynamics+365+ERP+Model+Context+Protocol+%28MCP%29+Server+now+generally+available+%28GA%29); [Microsoft, “Future of agentic ERP,” September 23, 2026](https://www.microsoft.com/en-us/dynamics-365/blog/business-leader/2026/09/23/build-the-future-of-agentic-erp-with-new-microsoft-dynamics-365-capabilities/).
- Oracle Fusion Companion allows users to execute Fusion work through ChatGPT and customer- or partner-built interfaces while coordinating third-party systems and agents. [Oracle, October 26, 2026 announcement](https://www.oracle.com/news/announcement/ai-world-oracle-introduces-new-ai-powered-ways-to-execute-work-across-oracle-fusion-applications-2026-10-26/).
- Workday’s platform now offers headless access to HR and finance, allowing third-party agents and model choices while retaining Workday policies and approvals. [Workday, “Trusted Agent Platform Now Delivers Headless Access,” October 13, 2026](https://investor.workday.com/news-and-events/press-releases/news-details/2026/Workdays-Trusted-Agent-Platform-Now-Delivers-Headless-Access-to-HR-and-Finance-Letting-Customers-Build-and-Run-Lawful-AI-Agents/default.aspx).
- ServiceNow’s AI Control Tower discovers and governs agents across SAP, Oracle, Workday, AWS, Azure and Google Cloud, positioning ServiceNow rather than each application vendor as the orchestration layer. [ServiceNow, “Expands AI Control Tower,” May 5, 2026](https://investor.servicenow.com/news/news-details/2026/ServiceNow-expands-AI-Control-Tower-to-discover-observe-govern-secure-and-measure-AI-deployed-across-any-system-in-the-enterprise/default.aspx).

Contrary evidence is substantial:

- SAP’s current cloud backlog and Cloud ERP growth accelerated rather than deteriorated.
- Core ERP data, permissions, custom logic and transaction integrity remain difficult to replace.
- SAP itself supports model and agent interoperability, reducing the risk that customers must replace SAP to use a preferred model.
- Competitor announcements do not establish customer displacement, lower SAP retention or superior economics.

Conclusion: disintermediation is supported as a lower-probability operating impairment outcome. It is not merely a lower-growth version of the migration outcome: its causal mechanism is transfer of user experience, orchestration and pricing power to external agents and workflow platforms.

### 5. Services cannibalization

SAP is deliberately using consulting resources and tools to accelerate cloud and AI adoption and expects further pressure on billable services hours. Management argues that AI-assisted adoption is lower cost and more scalable than selling hours.

This does not define a separate outcome because services were only about 10% of TTM revenue and had a 25.1% 2025 gross margin. It is:

- A condition inside successful suite and AI outcomes when reduced services accelerate higher-margin subscription adoption.
- A negative condition inside migration deferral if service revenue falls before cloud conversions compensate.
- A sign of disintermediation only if outside agents and consultants capture the replacement economics.

### 6. Regulation, litigation and cross-cutting shocks

The EU support commitments and Celonis data-access litigation can reduce contractual lock-in, but neither defines an independent complete outcome. Their effect depends on customer behavior:

- If customers still migrate to RISE, they modestly reduce pricing leverage inside the suite outcomes.
- If customers use third-party support to defer migration, they strengthen Migration deferral.
- If open data access lets outside agents replace SAP application workflows, they strengthen Agent disintermediation.

Macroeconomic weakness, geopolitical disruption, cyber incidents, AI regulation and currency movements are similarly conditions inside each outcome, not overlapping outcomes.

### 7. Financing and financial distress

No default, restructuring or liquidation outcome was retained. SAP had €9.364 billion of September cash, €8.55 billion nominal funded debt, positive TTM owner cash and investment-grade ratings. The evidence does not support a financial-distress path during the forecast.

Financing assumptions are instead embedded in each operating path:

- O1–O3 assume zero net borrowing at the year-five and year-ten endpoints. Gross borrowing can finance acquisitions, but new borrowing and repayments balance over the cycle.
- O4 assumes buybacks stop and SAP becomes a net debt repayer, producing negative net borrowing in the owner-cash bridge.
- Share repurchases are distributions, not operating reinvestment.
- Acquisition cash is included in “other reinvestment”; it is never added back while also counting acquired earnings.

## Candidate disposition

| Candidate | Disposition | Reason |
|---|---|---|
| Migration-led cloud compounding | Retained as O1 | Strong backlog and Cloud ERP evidence; migration deadline and switching costs provide the mechanism |
| Installed-base migration deferral | Retained as O2 | Extended maintenance, support remedies and implementation complexity allow delay without customer loss |
| AI/data platform breakout | Retained as O3 | Paid AI Units, BDC acquisitions and non-SAP data interoperability create a distinct potential revenue mechanism |
| Agent/application disintermediation | Retained as O4 | Headless and cross-system agent products could shift orchestration and pricing power away from SAP |
| Sovereign-cloud breakout | Merged into O1/O3 | Investment and customers exist, but no disclosed revenue or returns support a standalone path |
| Acquisition-led roll-up | Merged into O2/O3/O4 | Acquisitions are reinvestment supporting data/AI or defensive capability, not a separate customer-demand mechanism |
| Business Network network effect | Merged into O1/O3 | Transaction volume is disclosed but active counterparties, take rate and multi-homing remain missing |
| Concur disruption | Merged into O2/O4 | Relevant competitive pressure but too small to define the group outcome |
| Services collapse | Merged into all outcomes | Primarily adoption strategy and mix shift, not an independent complete business future |
| Regulatory or cyber shock | Condition inside outcomes | Cross-cutting and would otherwise create overlapping tails |
| Default/liquidation | Rejected | Current liquidity, owner cash and maturity profile do not support it |

## Outcome economics

These schedules size the consequence of each mechanism; the outcomes are not defined by revenue or margin bands. No discounting or fair value is calculated.

Revenue growth assumptions:

- **O1:** 10% annually in years 1–3, 8% in years 4–5 and 6% in years 6–10.
- **O2:** 6% in years 1–3, 4% in years 4–5 and 3% in years 6–10.
- **O3:** 13% in years 1–3, 11% in years 4–5 and 9% in years 6–10.
- **O4:** 1% in years 1–2, negative 2% in years 3–5 and negative 3% in years 6–10.

The owner-cash bridge is:

`net-income margin + D&A margin − capex margin − working-capital investment margin − other reinvestment margin + net-borrowing margin`

| ID | Point | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Owner-cash margin |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | Year 5 | 61,147 | 22.0% | 2.5% | 2.0% | 0.4% | 1.1% | 0.0% | 12,841 | **21.0%** |
| O1 | Year 10 | 81,829 | 23.0% | 2.0% | 1.8% | 0.3% | 0.9% | 0.0% | 18,002 | **22.0%** |
| O2 | Year 5 | 50,738 | 17.0% | 3.0% | 2.2% | 0.1% | 1.7% | 0.0% | 8,118 | **16.0%** |
| O2 | Year 10 | 58,820 | 18.0% | 2.5% | 2.0% | 0.0% | 1.5% | 0.0% | 9,999 | **17.0%** |
| O3 | Year 5 | 70,022 | 25.0% | 2.5% | 2.2% | 0.6% | 1.7% | 0.0% | 16,105 | **23.0%** |
| O3 | Year 10 | 107,737 | 27.0% | 2.0% | 2.2% | 0.4% | 1.4% | 0.0% | 26,934 | **25.0%** |
| O4 | Year 5 | 37,816 | 10.0% | 3.5% | 2.5% | (0.2)% | 2.0% | (1.2)% | 3,025 | **8.0%** |
| O4 | Year 10 | 32,474 | 7.0% | 3.0% | 2.2% | (0.2)% | 1.5% | (0.5)% | 1,948 | **6.0%** |

A negative working-capital investment in O4 represents cash released as revenue contracts. O4’s negative net borrowing represents debt repayment, not operating reinvestment.

## Probability judgments

### O1 — Suite migration compounding: 47%

This receives the highest probability because the mechanism is already visible in 26% current-cloud-backlog growth, 28% Cloud ERP growth, named RISE wins and binding maintenance dates.

It remains below 50% because cloud growth must replace declining support, half of annual bookings remained concentrated in Q4, cloud gross margin declined, and customers have valid extended- or third-party-support alternatives.

Conditional branches inside O1 include ordinary macro delays, EU support remedies, sovereign-cloud investment and modest AI attach. AI improves the migration business case but does not become a separately material paid platform.

### O2 — Migration deferral: 25%

The probability reflects the difference between a maintenance deadline and a forced migration. Customers can pay for extended maintenance through 2030, move to third-party support, divide landscapes or continue with customer-specific maintenance. SAP’s own support and licence declines show that legacy revenue can fall before all customers convert.

The probability is constrained by current backlog growth, switching costs and the large number of customers still choosing RISE. This path assumes SAP retains most customers as systems of record; they delay, simplify or choose hybrid deployment rather than materially defect.

### O3 — AI platform breakout: 18%

SAP has a live paid AI-unit mechanism, agent pricing, a substantial data/AI acquisition program, major model and cloud partnerships, and an installed base whose business data can ground agents. Internal AI efficiencies could add operating leverage.

The probability remains below O1 because SAP does not disclose AI revenue, consumption, adoption or retention; Base AI is included free; agent accuracy and response time still require work; acquired businesses currently dilute operating profit; and competitors have credible agent platforms.

This is not simply faster migration: it requires Premium AI and Business Data Cloud to become material paid consumption layers across SAP and non-SAP environments.

### O4 — Agent disintermediation: 10%

The mechanism is supported by headless and cross-system offerings from Microsoft, Oracle, Workday and ServiceNow and by regulatory pressure for support and data openness. In this path, customers keep SAP for some transactions but shift user interaction, workflow orchestration and a growing share of application value to outside agents.

The probability is limited by SAP’s installed operational switching costs, current ERP growth, transaction integrity requirements and its own model-agnostic strategy. No current primary evidence shows material SAP churn caused by agents.

## Required closing tables

### Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Suite migration compounding** | RISE/S/4HANA migration remains the main engine; AI and BDC enrich bundled deals but do not become a separate material revenue layer. Revenue grows 10% in years 1–3, 8% in years 4–5 and 6% thereafter. Owner-cash margin reaches 21% in year 5 and 22% in year 10; no net borrowing at endpoints. | **47%** | Strong current-cloud-backlog and Cloud ERP growth, migration deadlines and switching costs; offset by support decline, margin pressure, Q4 concentration and maintenance alternatives. | FY2027–28 backlog conversion, RISE composition, support decline, customer go-lives and cloud gross-margin disclosures |
| **O2** | **Migration deferral** | Customers retain SAP cores but extend maintenance, use hybrid/third-party support or delay transformation. Cloud grows but only partly offsets support, licence and service declines. Revenue grows 6%, then 4%, then 3%; owner-cash margin is 16% in year 5 and 17% in year 10. | **25%** | 2027 is not a hard shutdown; paid extension runs through 2030 and EC commitments increase support choice. Strong backlog and switching costs keep this from becoming the leading outcome. | Extended-maintenance uptake beginning 2028, third-party-support adoption, cloud conversion rates and disclosed competitor replacements through 2030 |
| **O3** | **AI platform breakout** | Premium AI Units, Joule agents and BDC become material paid consumption layers across SAP and non-SAP data; internal AI productivity offsets inference, sovereign-cloud and acquisition costs. Revenue grows 13%, then 11%, then 9%; owner-cash margin reaches 23% in year 5 and 25% in year 10. | **18%** | Paid pricing and product infrastructure exist, supported by acquisitions and partnerships, but product-level AI revenue, usage and retention remain undisclosed and acquired operations currently dilute profit. | FY2027–29 Premium AI consumption/revenue, BDC non-SAP adoption, AI renewal, agent accuracy, cloud gross margin and realized internal-efficiency disclosures |
| **O4** | **Agent disintermediation** | Cross-system/headless agents take the user interface and orchestration layer; SAP is increasingly a lower-value transaction store. Revenue rises 1% initially, then declines 2% and 3%; owner-cash margin falls to 8% in year 5 and 6% in year 10. Buybacks stop and SAP is a net debt repayer. | **10%** | Competitors have launched headless, MCP and cross-system agent platforms and regulation weakens support restrictions; countered by SAP’s switching costs, backlog and model-agnostic response. | FY2027–29 renewal/churn, competitive core-ERP wins, third-party agent usage over SAP data, AI-unit monetization and application-level pricing trends |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Q4 backlog deceleration and macro sensitivity | Adam Wood, Morgan Stanley, and Toby Ogg, JPMorgan, Q3 call Q&A; [outside transcript, lines 286–304](https://www.fool.com/earnings/call-transcripts/2026/10/21/sap-sap-q3-2026-earnings-call-transcript/) | Q3 current cloud backlog grew 26% constant currency; SAP still guided to slight full-year deceleration and said Q4 represented about half of bookings. [Q3 presentation, outlook](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-presentation.pdf); [official call replay](https://sap.webcasts.com/starthere.jsp?ei=1759328&tp_key=a337aacc3f) | **Conditions O1 and O2.** A weak booking quarter delays 2027 migration revenue but is not its own outcome. |
| ECC deadline and backlog composition | Balaji Terrapati, Citi, Q3 Q&A | Mainstream maintenance ends in 2027; optional premium extension runs through 2030. [SAP maintenance strategy](https://support.sap.com/en/offerings-programs/strategy.html) | **Drives O1 or O2.** The deciding issue is migration versus deferral, not the date alone. |
| AI and BDC contribution to RISE deals | Toby Ogg, JPMorgan; management announcements | SAP has launched Business AI Platform and paid AI Units and acquired Reltio, Dremio and Prior Labs. [SAP AI pricing](https://www.sap.com/products/artificial-intelligence/pricing.html); [Sapphire 2026 announcement](https://news.sap.com/2026/05/sap-sapphire-sap-unveils-autonomous-enterprise/) | **Drives O3; conditions O1.** Material stand-alone consumption produces O3; bundled deal enrichment remains O1. |
| Agent accuracy, response times and AI credits | Charles Brennan, Jefferies, Q3 Q&A | Premium AI is priced per user or consumption; management acknowledged continuing accuracy and latency work and gradual consumption conversion. [SAP AI commercial model](https://www.sap.com/documents/2026/07/68a7db71-5a7f-0010-bca6-c68f7e60039b.html); [official Q3 call replay](https://sap.webcasts.com/starthere.jsp?ei=1759328&tp_key=a337aacc3f) | **Conditions O3.** Product quality and paid usage determine whether AI becomes a platform rather than bundled functionality. |
| Headless enterprise software and model agnosticism | Ben Castillo-Bernaus, BNP Paribas, Q3 Q&A | Workday has headless HR/finance access; Oracle supports external AI clients; Microsoft exposes ERP actions through MCP; ServiceNow governs agents across SAP and other systems. [Workday](https://investor.workday.com/news-and-events/press-releases/news-details/2026/Workdays-Trusted-Agent-Platform-Now-Delivers-Headless-Access-to-HR-and-Finance-Letting-Customers-Build-and-Run-Lawful-AI-Agents/default.aspx); [Oracle](https://www.oracle.com/news/announcement/ai-world-oracle-introduces-new-ai-powered-ways-to-execute-work-across-oracle-fusion-applications-2026-10-26/); [Microsoft](https://microsoftpartners.microsoft.com/abs/blog?title=Dynamics+365+ERP+Model+Context+Protocol+%28MCP%29+Server+now+generally+available+%28GA%29); [ServiceNow](https://investor.servicenow.com/news/news-details/2026/ServiceNow-expands-AI-Control-Tower-to-discover-observe-govern-secure-and-measure-AI-deployed-across-any-system-in-the-enterprise/default.aspx) | **Drives O4.** This is the causal mechanism for application disintermediation. |
| Cloud gross margin and AI model cost | Johannes Schaller, Deutsche Bank, and Frederic Boulan, Bank of America, Q3 Q&A | Non-IFRS cloud gross margin fell 0.7 points; management cited hardware, cloud/AI investment, model routing and delivery automation. [Q3 results table](https://www.sap.com/investors/en/financial-documents-and-events/recent-results.html); [official call replay](https://sap.webcasts.com/starthere.jsp?ei=1759328&tp_key=a337aacc3f) | **Conditions every ID, especially O3.** AI revenue without delivery leverage does not create the breakout owner-cash margin. |
| AI-induced services decline | Management forward statement in Q3 call | Services revenue fell 5% in Q3; management said adoption support would continue to reduce billable hours. [Q3 results, financial table](https://www.sap.com/investors/en/financial-documents-and-events/recent-results.html); [official call replay](https://sap.webcasts.com/starthere.jsp?ei=1759328&tp_key=a337aacc3f) | **Conditions O1–O3; rejected as separate.** Services are a relatively small, low-gross-margin adoption channel. |
| Concur competition | Patrick Walravens, Citizens, Q3 Q&A | SAP said Concur expense management remains integrated with finance while travel booking is the smaller exposed component; no product economics were disclosed. [Official Q3 call replay](https://sap.webcasts.com/starthere.jsp?ei=1759328&tp_key=a337aacc3f) | **Conditions O2/O4; rejected as separate.** Insufficient group scale and financial disclosure. |
| Reltio, Dremio, Prior Labs and TechWolf acquisitions | Company announcements and earnings materials | Acquisitions expand master data, lakehouse, tabular AI and work-context capabilities, but Reltio/Dremio initially produced an operating loss and TechWolf terms were undisclosed. [SAP acquisition archive](https://www.sap.com/investors/en/resources/acquisitions.html); [Q3 Statement, acquisition notes](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf) | **Conditions O3; rejected as acquisition-only outcome.** Their relevance depends on customer adoption and returns. |
| Sovereign-cloud investment | Company announcement and trade discussion | SAP reports €20+ billion of long-term additional investment and more than 180 sovereign-cloud customers, without revenue or return disclosure. [SAP Sovereign Cloud](https://www.sap.com/products/security-and-sovereignty.html) | **Conditions O1/O3.** It broadens regulated-market access but raises capital and delivery cost; not enough evidence for its own outcome. |
| Third-party support and landscape splitting | European Commission action and customer/practitioner discussion | Ten-year binding commitments permit greater support flexibility globally. [European Commission decision](https://competition-policy.ec.europa.eu/about/news/commission-accepts-binding-commitments-sap-address-competition-concerns-about-services-its-popular-2026-07-09_en); [SAP implementation](https://support.sap.com/en/release-upgrade-maintenance/maintenance-information/on-premise-maintenance-and-support.html) | **Conditions O2 and O4.** It supports delay or erosion but does not itself determine which occurs. |
| Default or restructuring | General downside concern, not supported by a specific current event | €9.364 billion cash, €8.55 billion nominal funded debt, positive TTM owner cash and investment-grade ratings. [Q3 balance sheet](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf); [SAP fixed income](https://www.sap.com/investors/en/stock/fixed-income.html) | **Rejected.** Present financing evidence does not support a separate financial-distress outcome. |