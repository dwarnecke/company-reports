# Salesforce, Inc. (CRM) — Weigh stage

**Evidence cutoff and valuation date:** November 14, 2026. No market quote, analyst estimate, price target or reverse DCF entered the outcome selection.

`F` means sourced fact, `D` reproduced calculation, and `J` subjective judgment. All probabilities and forecast operating paths are judgments based only on primary evidence; outside commentary was used to identify questions.

The calculations, including the probability check and owner-cash bridges, are reproduced in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261115T041729Z-53f4/workings/02-weigh-outcomes.ps1). The probabilities sum to exactly `1.00` without rescaling.

## Starting point

All outcomes begin from the research-stage TTM baseline:

- Revenue: $43.938 billion.
- Net income: $9.662 billion, including a $4.245 billion strategic-investment gain.
- D&A: $3.922 billion.
- Capex: $596 million.
- Working-capital investment: negative $3.562 billion, meaning a non-recurring cash source.
- Net commission reinvestment: $816 million.
- Acquisition cash spending: $10.718 billion.
- Net borrowing: $30.230 billion, largely associated with the debt-funded ASR.

### Near-term growth reconciliation

FY2027 guidance is $46.1–$46.4 billion; its $46.250 billion midpoint implies 11.38% reported growth from FY2026. Management says slightly over three percentage points come from Informatica, while $200 million of guidance comes from Contentful and Fin. Using 3.0 points for Informatica and $200 million/$41.525 billion for Contentful and Fin gives approximately:

`11.38% − 3.00% − 0.48% = 7.90%`

of rough non-acquisition growth. This is a derived approximation because acquisition timing and purchase accounting prevent an exact organic calculation. [Salesforce Q2 FY2027 results, guidance table](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm), lines 41–78.

Salesforce’s $63 billion-plus FY2030 target requires approximately 10.73% CAGR from the FY2027 high-end guide:

`($63.0bn / $46.4bn)^(1/3) − 1 = 10.73%`.

The company states that the target includes Informatica and additional announced M&A. It is therefore not evidence for 10.7% organic growth. [Salesforce 2026 Investor Day presentation](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm), slides 9 and 26.

### Normalized owner-cash anchor

Removing the TTM strategic-investment gain after the 23.5% tax rate disclosed in the Q2 earnings exhibit gives normalized net income of:

`$9,662 − $4,245 × (1 − 23.5%) = $6,414.58`.

Setting the unusual TTM working-capital source to zero and excluding acquisitions and net borrowing:

`$6,414.58 + $3,922 D&A − $596 capex − $816 commission reinvestment = $8,924.58`, or **20.31% of revenue**.

Adding back after-tax TTM restructuring would produce 21.57%, but restructurings have recurred for four years, so the lower 20.31% is the more conservative operating anchor. These figures are not company-defined FCF and do not add back SBC.

## Candidate investigation

## 1. AI-led platform expansion

### Supporting evidence

- Q2 cRPO was $33.5 billion, up 14% year over year and in constant currency. RPO was $66.3 billion, up 11%. [Q2 results](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm), lines 10–17.
- Agentforce and Data 360 ARR reached nearly $3.9 billion, up over 210%; Agentforce ARR exceeded $1.5 billion. Salesforce reported 3.2 billion Agentic Work Units in Q2, up 97% sequentially. `F`
- Agentforce bookings doubled year over year; 50% of bookings were customer credit refills, indicating some repeat consumption rather than only initial pilots. Salesforce added 2,000 paying production customers, 70% more sequentially, and added hundreds of “consistently consuming” agents. [Q2 call transcript](https://docs.publicnow.com/viewDoc?hash_primary=9A5BDC2A9D397531D32E7247B536ABF626FD85A2), pp. 17–18.
- Management reported net-new annual order value growth at its strongest level in four years and said it materially exceeded AOV growth. Contract lengths improved, and attrition was near a historical low. `F`
- Investor Day showed Agentforce, premium upgrades, Flex Credits and Data 360 in more than 80% of the 100 largest year-over-year ARR increases. The top 100 work-unit users more than doubled ARR over 18 months. [Investor Day](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm), slides 13–15.
- Google Cloud, Anthropic and other model providers are integrating their interfaces with Salesforce’s data, workflow and permission layer. This could preserve Salesforce as the system of record even when the visible user interface moves elsewhere. [Salesforce/Google Cloud partnership](https://www.salesforce.com/news/stories/salesforce-google-cloud-unify-infrastructure-and-agents/); [Salesforce AIforce announcement](https://www.salesforce.com/ap/news/press-releases/2026/09/16/sg-salesforce-unveils-aiforce-bringing-the-full-power-of-its-platform-to-any-interface/).

### Contrary evidence

- Beginning in Q2 FY2027, Salesforce broadened Agentforce ARR to include Slackbot and Headless 360. The reported 240% growth is therefore not a like-for-like measure of the original Agentforce product. [Q2 results, metric definitions](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm), lines 746–749.
- Management did not answer the analyst’s question asking what proportion of ARR came from production rather than pilots. It provided the 2,000 incremental production-customer figure but no total production denominator, revenue, retention or gross margin.
- Management said it was still “working through Headless monetization” and did not establish whether a headless customer produces the same ACV as a conventional Agentforce deployment. [Q2 call transcript](https://docs.publicnow.com/viewDoc?hash_primary=9A5BDC2A9D397531D32E7247B536ABF626FD85A2), pp. 18–19.
- Investor Day’s top-100 growth and usage cohorts are selected on the outcome being illustrated. They demonstrate that expansion is possible, but not how frequently it occurs across the installed base.
- The Investor Day 1.5–2× and 3–4× ARR uplifts are management projections based on compounding a selected customer cohort, not realized portfolio-wide economics.
- Rough FY2027 non-acquisition growth is still approximately 7.9%, below the reported rate and below the rate required to reach $63 billion organically.

**Disposition:** retained as **W1 Agentic Platform**, but with less than one-third probability. The primary evidence establishes real paid usage and expansion, while comparability, cohort selection and monetization remain unresolved.

## 2. Installed-base harvesting

This candidate assumes Salesforce remains the customer system of record because migration, retraining and integration costs persist, while AI is principally a defensive feature and moderate upsell rather than a new growth engine.

Evidence supporting it:

- Attrition is approximately 8% and described as near a historical low.
- Contract lengths improved across customer segments.
- Sales, Service and Slack seats all grew year over year despite predicted seat contraction.
- Subscription gross margin was 82.75%, allowing substantial owner cash even without a new growth category.
- Reported and rough organic growth remain positive, but current organic growth appears closer to high single digits than the FY2030 headline.
- Salesforce can expose records, permissions and workflows to external agents through APIs and MCP while continuing to monetize the system of record.
- Management’s own “Agentic” customer model explicitly includes “some seat optimization,” supporting a mixed path rather than only acceleration or collapse. [Investor Day](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm), slide 15.

Contrary evidence is that AI consumption, premium upgrades and Slackbot could produce more than defensive value. Conversely, bundled rival AI could reduce pricing power faster than the installed base turns over.

**Disposition:** retained as **W2 Installed Harvest** and assigned the highest probability. It fits the current combination of high retention, high-single-digit estimated organic growth, improving margin and incomplete AI monetization.

## 3. Acquisition-led growth

Salesforce has resumed substantial strategic M&A:

- Informatica contributed slightly over three points of FY2027 guided growth.
- Qualified cost approximately $1.2 billion.
- Contentful and Fin had stated cash prices of approximately $1.5 billion and $3.6 billion and closed in September.
- Braze is pending at approximately $5.66 billion enterprise value and is expected to close in FY2028. [Salesforce/Braze announcement](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015851/dp255272_ex9902.htm), “Transaction Details.”
- Investor Day identifies strategic M&A as a growth driver and says the FY2030 target incorporates announced acquisitions.
- Salesforce’s TTM acquisition cash outflow was already $10.718 billion.

Braze demonstrates the tradeoff. For its July quarter, revenue grew 26.2% to $227.2 million, but GAAP operating loss was $18.1 million, an 8.0% loss margin. H1 SBC was $71.5 million against $438.2 million revenue. [Braze Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm), statements of operations and cash flows. Annualizing the quarter implies approximately $0.91 billion revenue, so the stated enterprise value is approximately 6.2 times that run rate; realizing an acceptable return requires sustained growth, cross-selling or cost savings.

Contentful and Fin were private, and their stand-alone revenue, margin and cash flow have not been filed. Salesforce has $59.25 billion of goodwill and does not disclose acquisition-level returns. The balance sheet also carries $39.5 billion of debt principal after debt-funded repurchases.

This path is not the same as ordinary lower growth: its mechanism is replacement of weak organic new business with acquired revenue, customer bases and technology, while recurring purchase consideration and integration absorb owner cash.

**Disposition:** retained as **W3 Acquisition Treadmill**. It receives a material probability because the behavior and announced transactions already exist, but less probability than installed-base harvesting because acquisition contributions remain a minority of total revenue and management retains substantial internally generated cash.

## 4. Workflow displacement

This candidate requires rivals or customer-built agents to reduce the value of Salesforce’s application layer, weaken switching costs and turn seat optimization into contraction.

Primary evidence that the mechanism is real:

- Salesforce’s 10-Q says newer AI and data offerings require extensive implementation, education and resolution of privacy concerns; pricing and packaging may not be accepted. It identifies AI-native competitors and customer-built systems as risks. [Q2 FY2027 10-Q, Risk Factors](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm).
- Microsoft includes AI and prebuilt sales agents in Dynamics 365 licences, with consumption supplied through Copilot Credits and Azure pay-as-you-go. This shows Salesforce’s seat-plus-consumption model is reproducible by a larger bundled rival. [Microsoft Dynamics 365 Sales pricing](https://www.microsoft.com/en-us/dynamics-365/products/sales/pricing); [October 2026 licensing guide, p. 63](https://cdn-dynmedia-1.microsoft.com/is/content/microsoftcorp/microsoft/bade/documents/products-and-services/en-us/bizapps/Dynamics365LicensingGuide.pdf).
- Oracle embeds sales, marketing and service agents into Fusion Applications, in some cases at no additional charge, and exposes agents through external interfaces including ChatGPT. [Oracle, February 2026 CX-agent announcement](https://www.oracle.com/news/announcement/oracle-ai-agents-help-marketing-sales-and-service-leaders-enhance-cx-2026-02-10/); [Oracle, October 2026 Fusion Companion announcement](https://www.oracle.com/news/announcement/ai-world-oracle-introduces-new-ai-powered-ways-to-execute-work-across-oracle-fusion-applications-2026-10-26/).
- On November 12, ServiceNow announced an “Autonomous CRM Engine” explicitly intended to discover existing CRM processes and migrate customers from “legacy platforms” in weeks. This is a direct attempt to reduce the migration cost underlying Salesforce’s switching moat. It remains a prospective competitor claim, not demonstrated migration economics. [ServiceNow announcement](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Autonomous-CRM-Engine-enables-fast-CRM-deployments-that-free-enterprises-from-legacy-platforms/default.aspx).
- Salesforce’s open/headless strategy preserves relevance but also moves the user interface and model intelligence to Anthropic, Google, OpenAI or another partner. That can increase distribution while transferring bargaining power away from Salesforce.

Contrary evidence is stronger in the near term:

- cRPO grew 14%; attrition remains near a low.
- Sales, Service and Slack seats grew.
- More customers moved into paid production and half of Agentforce bookings were refills.
- $66.3 billion RPO and installed data/workflows slow substitution.
- No primary evidence yet shows enterprise-wide Salesforce churn accelerating.

**Disposition:** retained as **W4 Workflow Displacement**, but at a single-digit probability. It is a supported mechanism with observable competitor actions, not the current operating trend.

## Candidates not retained separately

| Candidate | Disposition and reason |
|---|---|
| Default, restructuring or liquidation | Rejected as a current standalone outcome. No debt principal is due for the remainder of FY2027 or FY2028; FY2029 maturities are $6 billion, Salesforce has an undrawn $5 billion revolver and normalized operating owner cash is substantial. W4 assumes operating impairment without default. A default path would have to be added later if refinancing or cash-flow evidence deteriorates materially. |
| EU AI regulation | Condition inside all outcomes, not a distinct business mechanism. It can slow deployments, raise compliance costs or strengthen trusted-platform demand. The AI Act’s Annex III rules apply from December 2027. |
| Privacy or Backpage litigation | Condition inside outcomes. Claimed relief can be large, but Salesforce has not disclosed a probable loss or estimable range sufficient to size a separate outcome. |
| Cybersecurity incident | Condition inside each outcome; no material incident supporting a distinct path was disclosed. |
| Macroeconomic slowdown | Changes contract timing, expansion and bad debt across all four paths; it does not determine which business mechanism wins. |
| Strategic-investment gain or loss | Rejected as an operating outcome. The portfolio is a separately valued asset and its marks do not establish operating performance. |
| Braze fails to close | Condition inside W1–W3. At roughly 2% of Salesforce revenue on Braze’s current run rate, closing failure alone is not a complete company outcome. |
| Executive transition | Condition inside execution probabilities. Engineering and customer-success leader Srini Tallapragada stepped down August 6 and became an adviser through August 2027; no successor was named in the filing. [August 2026 8-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000160/crm-20260805.htm). |
| Generic high/medium/low growth ladder | Rejected. Growth and margin ranges appear only as consequences of the four causal mechanisms. |

## Outcome economics

All paths share the FY2027 company guide as the first-year starting point. Divergence begins with FY2028 organic bookings, renewal and consumption evidence.

Owner cash means normalized net income after interest, tax and SBC, plus D&A, less capex, working-capital investment, commission and other reinvestment, acquisition cash spending, plus net borrowing. Negative net borrowing is debt repayment.

### Year-five center-point bridge

Percent of revenue:

| ID | Net-income margin | D&A | Capex | WC investment | Commission reinvestment | Cash acquisitions | Net borrowing | Owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 19.0% | 6.0% | (1.5%) | — | (1.5%) | (0.5%) | (1.5%) | **20.0%** |
| W2 | 16.0% | 6.5% | (1.5%) | — | (1.5%) | (1.0%) | (1.0%) | **17.5%** |
| W3 | 12.0% | 8.0% | (1.5%) | — | (1.5%) | (6.0%) | +3.0% | **14.0%** |
| W4 | 5.0% | 7.0% | (1.5%) | (2.0%) | (0.5%) | — | (2.0%) | **6.0%** |

The weighted year-five center is 16.56%, but this is a diagnostic only; later valuation must model each outcome separately.

### Financing assumptions

- **W1:** acquisitions become small bolt-ons, existing cash generation funds investment, and net debt is repaid at approximately 1%–2% of revenue annually.
- **W2:** modest bolt-ons are paid mostly from cash while debt is gradually reduced. Repurchases do not require another debt-funded ASR of comparable scale.
- **W3:** acquisitions run at approximately 4%–8% of annual revenue, funded roughly half with new debt and half with cash at the year-five center. Net debt remains high or rises; interest and acquired-intangible amortization depress net income.
- **W4:** material acquisitions and discretionary repurchases stop. No new borrowing funds the operating path, while maturities and restructuring consume cash. The outcome assumes Salesforce remains solvent; default would require its own subsequently evidenced outcome.

## Probability judgments

### W1 Agentic Platform — 27%

The probability recognizes real paid production growth, refills, cRPO acceleration and the possibility that Salesforce’s data, permissions and workflows become the execution layer for many external AI interfaces. It is below one-third because organic growth remains approximately high single digit, Headless monetization is unsettled, Agentforce ARR’s definition changed and Investor Day’s strongest evidence comes from selected cohorts.

Conditional branch: this becomes increasingly likely if stable-definition Agentforce revenue, production accounts and repeat consumption grow faster than seat optimization while total organic subscription growth reaches sustained double digits without acquisition support.

### W2 Installed Harvest — 45%

This is the leading outcome because it requires neither a new AI category to fail nor to become transformational. Low attrition, improved contract duration, installed workflows and subscription gross margin support continued high-single-digit or mid-single-digit growth and strong cash generation. AI functions mainly as a retention tool, premium-edition upgrade and moderate consumption stream.

Conditional branch: this is resolved if AI usage grows but total organic revenue settles below management’s long-term target while attrition remains controlled and GAAP margin stays near or above 20%.

### W3 Acquisition Treadmill — 20%

The probability reflects observed behavior: Informatica already supplies more than three growth points; Qualified, Contentful, Fin and Braze follow; and management’s FY2030 target explicitly includes announced M&A. Large cash generation and available debt make further transactions feasible.

The probability is limited because existing organic growth is still positive, Braze and the other recent deals remain small relative to Salesforce, and management presents a financial-accretion discipline that may constrain future spending.

Conditional branch: this becomes the dominant classification if acquisition contributions repeatedly exceed organic acceleration and purchase consideration remains a recurring material owner-cash use.

### W4 Workflow Displacement — 8%

Competitor actions support the mechanism, particularly ServiceNow’s attempt to automate migration and Microsoft/Oracle bundling agents with existing suites. Salesforce also acknowledges seat optimization, pricing uncertainty and AI-native substitution.

The probability remains low because present evidence points the other way: cRPO and seats are growing, attrition is low, paid production is increasing and RPO supplies transition time.

Conditional branch: this is resolved by sustained seat contraction, rising attrition, negative organic NNAOV, deferred-revenue unwind and evidence that customers migrate workflows rather than merely change the visible AI interface.

---

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **W1** | **Agentic Platform** | Salesforce remains the system-of-record and execution layer for external and native agents. Agentforce/Data 360 consumption, premium editions and Slack interfaces produce sustained organic expansion. FY2028–FY2031 organic revenue growth is approximately 11%–14%, easing to 7%–10% in years 6–10. GAAP operating margin reaches 24%–27% and later 25%–28%. Policy owner-cash margin is approximately 18%–22% in years 2–5 and 19%–23% thereafter. Acquisitions become small bolt-ons; annual net debt repayment is approximately 1%–2% of revenue. | **27%** | Paid-production accounts rose 70% sequentially; half of bookings were refills; cRPO rose 14%; AI appeared in most top growth accounts. Against this, ARR definitions changed, Headless monetization remains unsettled and current rough organic growth is about 7.9%. | FY2028–FY2030 quarters showing stable-definition Agentforce revenue, repeat consumption, production retention and double-digit organic subscription/cRPO growth independent of acquisitions |
| **W2** | **Installed Harvest** | Switching costs and the ecosystem preserve the system of record, but AI chiefly defends seats and adds moderate upgrades. Organic growth runs approximately 5%–8% in years 2–5 and 3%–5% in years 6–10. GAAP operating margin is 21%–24%. Policy owner-cash margin is 15%–18%, drifting to 14%–17%. Bolt-on M&A is about 0%–2% of revenue and net debt declines gradually. | **45%** | Best fits near-low attrition, improved contract duration, high subscription gross margin and roughly high-single-digit current organic growth. It does not require management’s selected AI cohorts to generalize or switching costs to disappear. | FY2028–FY2030 organic growth settling in mid/high single digits while attrition remains controlled, AI usage expands without portfolio-wide ARR acceleration, and GAAP margin stays around or above 20% |
| **W3** | **Acquisition Treadmill** | Core organic growth slows to approximately 1%–5%, but acquisitions sustain 6%–10% reported growth in years 2–5 and roughly 5%–8% later. GAAP operating margin remains 16%–21% under integration, SBC, amortization and interest. Cash acquisitions consume 4%–8% of revenue; roughly half are debt-financed initially. Policy owner-cash margin is 8%–14% in years 2–5 and 7%–12% later as debt capacity and cash funding become more binding. | **20%** | Informatica already supplies more than three growth points; Contentful, Fin and Braze follow; the FY2030 target includes announced M&A. Braze is growing but GAAP loss-making, and acquired-company economics are not separately disclosed. | Repeated filings showing acquisition contribution exceeding organic acceleration, continuing material purchase consideration, rising goodwill/net debt and integration or impairment charges |
| **W4** | **Workflow Displacement** | AI-native systems, Microsoft/Oracle bundles, ServiceNow migration tools or customer-built agents weaken seat economics and switching costs. Organic revenue moves from roughly 0% to (5%) in years 2–5 to (3%)–(8%) later. Deferred revenue unwinds and recurring restructuring follows. GAAP operating margin falls to 8%–15% and later 4%–10%. Policy owner-cash margin is 0%–8% initially and (2%)–5% later. Acquisitions and discretionary repurchases stop; the path assumes no default and no acquisition-financing offset. | **8%** | Competitor products and migration claims make the mechanism plausible, and Salesforce admits seat optimization and pricing risk. Present cRPO, RPO, seat growth, production growth and low attrition contradict current displacement. | Two or more reporting periods with rising attrition, seat contraction, negative organic NNAOV, deferred-revenue outflow and verified customer workflow migrations rather than interface changes |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Agentforce production versus pilots | Morgan Stanley analyst question on Q2 call; partner/customer commentary | Salesforce disclosed 2,000 incremental paying production customers, +70% Q/Q, hundreds of consistently consuming agents and 50% refill bookings, but did not disclose total production mix. [Q2 call, pp. 17–18](https://docs.publicnow.com/viewDoc?hash_primary=9A5BDC2A9D397531D32E7247B536ABF626FD85A2) | **Drives W1 and conditions W2.** Confirms real production but leaves conversion, retention and revenue per deployment unresolved |
| Headless economics | Goldman Sachs analyst Q&A | Management said it is still working through Headless monetization and did not establish equal ACV to conventional Agentforce. [Q2 call, pp. 18–19](https://docs.publicnow.com/viewDoc?hash_primary=9A5BDC2A9D397531D32E7247B536ABF626FD85A2) | **Conditions W1/W2/W4.** Headless can widen distribution or shift value to the interface/model provider |
| Agentforce ARR growth | Management announcement | $1.5bn-plus ARR, but definition expanded in Q2 to Slackbot and Headless 360. [Q2 results, metric definitions](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm) | **Conditions W1.** Evidence of scale, but 240% growth is not fully comparable |
| Organic reacceleration | Management and earnings-call questions | NNAOV strongest in four years; Q2 cRPO +14%; rough FY2027 non-acquisition growth approximately 7.9% D | **Drives W1 or W2.** Sustained double-digit organic growth favors W1; high-single/mid-single growth with retention favors W2 |
| $63bn FY2030 and Rule of 50 | Investor Day management target | $63bn-plus implies 11%+ FY2026–FY2030 CAGR and includes Informatica/announced M&A. Rule of 50 uses subscription growth plus non-GAAP margin, which excludes SBC and acquired-intangible amortization. [Investor Day, slides 9, 19, 26 and 30](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm) | **Conditions W1 and W3.** Rejected as independent proof of organic acceleration or owner-cash margin |
| Top AI-customer ARR uplift | Investor Day announcement | AI appeared in >80% of top 100 growth stories; management projects 1.5–2× or 3–4× ARR uplift for agentic cohorts. [Investor Day, slides 13–15](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm) | **Conditions W1.** Cohorts are selected and projected, so they support feasibility rather than frequency |
| AI “SaaSpocalypse”/seat destruction | News, analysts and management rebuttal | Salesforce reports Sales, Service and Slack seat growth, near-low attrition and sixfold MCP/CLI use; its risk factors nevertheless identify AI-native and customer-built substitution. | **Drives W4; conditions W1/W2.** Rejected as a separate macro outcome |
| Contentful and Fin | Company announcements and guidance | Approximately $1.5bn and $3.6bn cash; both closed in September; approximately $200m included in FY2027 guidance | **Conditions W1/W2 and drives W3** depending whether they deepen organic expansion or replace it |
| Braze | Company announcement and target filing | $5.66bn EV, approximately 2,770 customers, FY2028 expected close; Braze Q2 revenue +26.2% but GAAP operating margin (8.0%). [Transaction announcement](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015851/dp255272_ex9902.htm); [Braze 10-Q](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm) | **Drives W3; conditions W1.** Requires cross-sell and cost synergies; too small alone to define a company outcome |
| ServiceNow Autonomous CRM Engine | Competitor announcement | ServiceNow claims AI-assisted discovery and migration can replace legacy CRM in weeks. [ServiceNow, Nov. 12, 2026](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Autonomous-CRM-Engine-enables-fast-CRM-deployments-that-free-enterprises-from-legacy-platforms/default.aspx) | **Conditions W4.** Directly attacks switching costs, but rejected as proven displacement until customer migrations are observed |
| Microsoft and Oracle agent bundles | Competitor pricing and announcements | Microsoft includes agent capability and credits in premium Dynamics licences; Oracle embeds agents in Fusion workflows, some at no added cost | **Conditions W2/W4.** Establishes matching supply and suite-bundle pressure, not current Salesforce churn |
| Google, Anthropic, OpenAI and AWS integrations | Company and partner announcements | AIforce/Headless exposes Salesforce data, logic and permissions to multiple external interfaces and models | **Conditions W1 and W4.** Expands distribution while potentially transferring interface and supplier power |
| Consumption and outcome pricing | Analyst Q&A and management | Salesforce offers per-user, per-agent, consumption and outcome pricing; management said customer preference varies and Headless pricing remains early | **Drives W1 or conditions W2/W4.** Flexibility aids adoption but unit economics and price acceptance are unproven |
| AI regulation and privacy | Company filings and regulators | EU AI transparency/enforcement provisions are active; Annex III high-risk rules begin December 2027. Salesforce cites privacy, localization and model-governance costs | **Conditions every ID.** Higher compliance can slow consumption or strengthen a trusted incumbent; it is not a separate outcome |
| Engineering leadership transition | Company 8-K | Srini Tallapragada stepped down as engineering/customer-success president and became adviser through August 2027; no successor named. [August 2026 8-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000160/crm-20260805.htm) | **Conditions W1/W2/W3.** Execution risk, not an independent causal outcome |
| Debt-funded ASR and leverage | Management announcement and 10-Q | $25bn notes funded the ASR; total debt principal $39.5bn; no principal due until FY2029 | **Conditions W3/W4; default rejected.** Leverage constrains future M&A/repurchases but current maturity and cash-flow evidence does not support a separate insolvency outcome |