# Salesforce, Inc. (NYSE: CRM) — Research stage

All dollar amounts are USD millions unless stated otherwise. `F` denotes a sourced fact, `D` a reproduced calculation, `J` a judgment, and `L` an outside-source lead not used as a valuation assumption. Fiscal years are named for the January in which they end; FY2026 ended January 31, 2026.

## Valuation date and security

- **Valuation date:** November 14, 2026, read from PowerShell as `2026-11-14 22:17:40 -06:00`.
- **Issuer:** Salesforce, Inc.
- **Security:** common stock, $0.001 par value, ticker **CRM**, listed on the **New York Stock Exchange**. This is the class to which later per-share valuation applies. Salesforce has one common-share class with one vote per share, not a dual-class structure. [Salesforce Q2 FY2027 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), p. 1; [2026 proxy](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000085/crm-20260416.htm), “Voting Securities and Principal Holders.
- **Market price:** deliberately excluded under the analytical policy.

## Research conclusions

1. Salesforce is now a one-reportable-segment enterprise applications platform. Subscription and support supplied 94.8% of FY2026 revenue and earned an 82.75% gross margin; professional services lost $337 million at gross profit. The operating model therefore depends on subscription retention, expansion, consumption, infrastructure efficiency and sales productivity—not services profit.

2. The evidence supports two company-wide customer-captivity advantages: installed-data/workflow switching costs and an AppExchange/Trailblazer complement network. FedRAMP certification is a narrower regulatory-access barrier for government workloads. Size, CRM share, recurring revenue, RPO, product breadth and Agentforce product claims are not themselves moats.

3. GAAP operating margin rose from 2.1% in FY2022 to 20.1% in FY2026 while SBC remained 8.45% of revenue. The margin improvement is real in GAAP accounts, but it coincided with repeated restructurings and leaves unanswered how much is durable after acquisitions and AI infrastructure costs.

4. The TTM owner-cash bridge is not a run-rate cash figure. It contains $30.230 billion of net borrowing, principally debt issued to finance the ASR, $10.718 billion of acquisition spending and a $4.245 billion net strategic-investment gain in net income.

5. The latest filed balance sheet had $39.5 billion debt principal, $11.403 billion cash and marketable securities, and $11.324 billion strategic investments. It predates the September closings of Contentful and Fin and the pending $5.66 billion Braze acquisition, so it is not a complete valuation-date liquidity picture.

6. The debt-funded $25 billion ASR materially reduces the share count but transfers risk from equity dilution to leverage. Exact final ASR settlement shares were not filed by the valuation date; approximately 790 million diluted shares is the best-supported estimate, versus a pre-final-settlement reference of approximately 824 million.

7. One-segment reporting is a major analytical limitation. Salesforce discloses product-family revenue, but not family profit, customer count, net revenue retention, CAC, customer-level gross margin, Agentforce cohort economics or acquisition-level returns.

---

# Baseline financial inputs

Primary sources are the [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), pp. 57–61, the [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), pp. 3–7, and the [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm), pp. 61–65.

The calculation is reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261115T041729Z-53f4/workings/01-research-baseline.ps1). Its decimal-arithmetic test returned `0.1 + 0.2 = 0.3`.

## Trailing twelve months ended July 31, 2026

The formula for every line is FY2026 plus the six months ended July 31, 2026, less the six months ended July 31, 2025.

| Line | FY2026 F | Current six months F | Prior-year six months F | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 41,525 | 22,478 | 20,065 | **43,938** |
| Net income attributable to Salesforce/common | 7,457 | 5,633 | 3,428 | **9,662** |
| Depreciation and amortization | 3,631 | 1,951 | 1,660 | **3,922** |
| Capital expenditure | 594 | 316 | 314 | **596** |
| Working-capital investment | (2,030) | (1,678) | (146) | **(3,562)** |
| Stock-based compensation | 3,509 | 1,763 | 1,607 | **3,665** |
| Restructuring charges | 586 | 174 | 40 | **720** |
| Net strategic-investment gain | 1,017 | 3,171 | (57) | **4,245** |

Working-capital investment is the negative of the filing’s aggregate cash effect from accounts receivable, prepaid and other operating assets, accounts payable and accrued expenses, lease liabilities and unearned revenue. Thus `(3,562)` represents a TTM cash source, mainly from deferred billing and collections. It is not assumed to recur.

## Owner-cash bridge

The bridge follows the prescribed definition; SBC remains an expense and is not added back.

| Component | TTM | Classification |
|---|---:|---|
| Net income attributable to common | 9,662 | F/D |
| Plus D&A | 3,922 | D |
| Less capex | (596) | D |
| Less working-capital investment | **+3,562** | D; investment was negative |
| Less net capitalized-commission reinvestment | (816) | D |
| Less business-combination cash reinvestment | (10,718) | D |
| Plus net borrowing after finance-obligation repayments | 30,230 | D |
| **Raw unnormalized owner cash** | **35,246** | **D** |

The arithmetic is:

`9,662 + 3,922 − 596 − (−3,562) − 816 − 10,718 + 30,230 = 35,246`.

This is a mechanically correct but economically non-recurring bridge. Debt-funded repurchases explain much of the $30.230 billion net borrowing; acquisitions explain most other reinvestment; and net income contains the $4.245 billion strategic-investment gain. Later stages should normalize those items by outcome rather than treat $35.246 billion as distributable operating cash.

## Five-year history

| Fiscal year | Revenue F | Operating income F | Operating margin D | Net income F | Net margin D | D&A F (% revenue D) | Capex F (% revenue D) | WC investment D (% revenue) | SBC F (% revenue D) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| FY2022 | 26,492 | 548 | 2.07% | 1,444 | 5.45% | 3,298 (12.45%) | 717 (2.71%) | (625) ((2.36%)) | 2,779 (10.49%) |
| FY2023 | 31,352 | 1,030 | 3.29% | 208 | 0.66% | 3,786 (12.08%) | 798 (2.55%) | (276) ((0.88%)) | 3,279 (10.46%) |
| FY2024 | 34,857 | 5,011 | 14.38% | 4,136 | 11.87% | 3,959 (11.36%) | 736 (2.11%) | 978 (2.81%) | 2,787 (8.00%) |
| FY2025 | 37,895 | 7,205 | 19.01% | 6,197 | 16.35% | 3,477 (9.18%) | 658 (1.74%) | (140) ((0.37%)) | 3,183 (8.40%) |
| FY2026 | 41,525 | 8,331 | 20.06% | 7,457 | 17.96% | 3,631 (8.74%) | 594 (1.43%) | (2,030) ((4.89%)) | 3,509 (8.45%) |

Parentheses in working capital denote a cash source. FY2026’s unusually large source should not be extrapolated without analyzing billings, acquired deferred revenue and collection timing.

## Non-recurring and non-operating items

| Item | FY2022 | FY2023 | FY2024 | FY2025 | FY2026 | TTM | Filing line and interpretation |
|---|---:|---:|---:|---:|---:|---:|---|
| Restructuring charges | — | 828 | 988 | 461 | 586 | 720 | Operating-expense line. Includes workforce actions, office reductions and data-center exits; associated asset impairment is not separately quantified. |
| Net strategic-investment gain/(loss) | 1,211 | (239) | (277) | (121) | 1,017 | 4,245 | Below operating income. TTM includes the H1 FY2027 $3.171 billion gain. |
| H1 FY2027 private-investment impairment | n/a | n/a | n/a | n/a | n/a | 404 | Component of the strategic-investment line, not an additional adjustment. |
| H1 FY2027 realized investment gains | n/a | n/a | n/a | n/a | n/a | 354 | Component of the strategic-investment line. |
| H1 FY2027 Anthropic unrealized gain | n/a | n/a | n/a | n/a | n/a | 3,000 | Component of the strategic-investment line; valuation-dependent and non-cash. |
| Material sale gain or litigation settlement | — | — | — | — | — | — | None separately disclosed in the reviewed statements. |
| Acquisition-intangible amortization | recurring | recurring | recurring | recurring | recurring | recurring | Not classified as a one-off: Salesforce’s continuing acquisition model makes it an economic acquisition cost. |

Source: [FY2026 10-K, Statements of Operations and Note 3](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm); [Q2 FY2027 10-Q, pp. 18–20 and MD&A](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [FY2024 10-K, pp. 61–65](https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm).

## Current company guidance

The latest filed earnings release guides:

| FY2027 item | Guidance F |
|---|---:|
| Revenue | $46.1–$46.4 billion |
| Revenue growth | 11%–12%; 11% constant currency |
| Informatica contribution | Slightly over 3 percentage points of revenue growth |
| Subscription and support growth | Slightly above 12% |
| GAAP operating margin | 20.1% |
| Non-GAAP operating margin | 34.3% |
| Operating cash-flow growth | Approximately 4%–5% |
| Company-defined free-cash-flow growth | Approximately 4%–5% |
| Capex | Approximately 1.5% of revenue |
| Q3 revenue | $11.42–$11.50 billion |
| Q3 current RPO growth | Approximately 14% |

The guidance already incorporated then-pending Contentful and Fin transactions except in cRPO; the $200 million revenue-guidance increase comprised $100 million described as organic, $200 million from those acquisitions and a $100 million FX headwind. The subsequent Braze announcement said FY2027 guidance was unchanged. [Salesforce, “Q2 FY27 Results,” guidance tables](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm).

Salesforce also published a **$63 billion-plus FY2030 revenue target**. That is a long-term management target, not current-year guidance and not an assumption adopted here. [Salesforce 2026 Investor Day filing](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm).

---

# Balance sheet, debt and shares

## Latest filed balance sheet

At July 31, 2026:

| Item | Amount | Type |
|---|---:|---|
| Cash and cash equivalents | 8,310 | F |
| Marketable securities | 3,093 | F |
| Cash plus marketable securities | 11,403 | D |
| Strategic investments | 11,324 | F |
| Debt carrying value | 39,288 | F |
| Debt principal | 39,500 | F |
| Goodwill | Approximately 59,250 | F |
| RPO | 66,300 | F |
| Current RPO | 33,500 | F |
| Undrawn revolving facility | 5,000 | F |

Source: [Q2 FY2027 10-Q, balance sheet, Notes 3 and 8 and MD&A liquidity table](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), pp. 3, 18–25 and 36–44.

### Excess assets

- **Minimum operating cash and marketable securities: $6.0 billion J.** This is about 1.6 months of TTM revenue and below the cash-and-securities balance at each recent fiscal year-end: $12.508 billion FY2023, $14.194 billion FY2024, $14.032 billion FY2025 and $9.565 billion FY2026. Salesforce also has an undrawn $5 billion revolver, but increased debt and acquisition commitments argue against treating the entire balance as surplus.
- **Excess cash and marketable securities: $5.403 billion D**, calculated as `$11.403 billion − $6.0 billion`.
- **Strategic investments: $11.324 billion F**, treated as a separate non-operating asset, not added to excess cash. Much of this portfolio consists of illiquid private-company positions measured using non-recurring valuation inputs, so later valuation must consider liquidity, tax and mark uncertainty.
- **Important limitation:** the July balance sheet predates the September 1 Contentful and September 10 Fin closings, originally priced at approximately $1.5 billion and $3.6 billion cash, respectively. Actual net cash acquired and final purchase-price adjustments were not yet disclosed. Therefore, subtracting exactly $5.1 billion from reported cash would be a pro-forma approximation, not a sourced valuation-date cash balance. Contentful completion is recorded in [Salesforce’s transaction announcement](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-contentful/); Fin completion is confirmed in the [September 2026 S-8 introductory note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000204/forms-8xfinequityplan.htm).
- Salesforce also agreed to acquire Braze for approximately **$5.66 billion enterprise value**, $47.50 cash per Braze Class A share, subject to shareholder and regulatory approval. It was pending at the valuation date and is not debt or an acquired asset in the July balance sheet. [Salesforce/Braze transaction announcement, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015851/dp255272_ex9902.htm).

## Debt schedule

| Instrument | Principal | Maturity | Rate at July 31, 2026 |
|---|---:|---|---:|
| March 2028 notes | 3,500 | March 2028 | 4.50% |
| April 2028 notes | 1,500 | April 2028 | 3.70% |
| July 2028 sustainability notes | 1,000 | July 2028 | 1.50% |
| March 2029 notes | 4,250 | March 2029 | 4.65% |
| 2026 term loan | 6,000 | March 2031 | 4.24% floating at quarter-end |
| July 2031 notes | 1,500 | July 2031 | 1.95% |
| September 2031 notes | 3,750 | September 2031 | 4.90% |
| March 2033 notes | 2,750 | March 2033 | 5.20% |
| March 2036 notes | 4,500 | March 2036 | 5.55% |
| July 2041 notes | 1,250 | July 2041 | 2.70% |
| March 2046 notes | 1,500 | March 2046 | 6.40% |
| July 2051 notes | 2,000 | July 2051 | 2.90% |
| March 2056 notes | 3,750 | March 2056 | 6.55% |
| July 2061 notes | 1,250 | July 2061 | 3.05% |
| March 2066 notes | 1,000 | March 2066 | 6.70% |
| **Total** | **39,500** |  |  |

Contractual principal by fiscal period is zero for the rest of FY2027 and FY2028, $6.0 billion in FY2029, $4.25 billion in FY2030, zero in FY2031 and $29.25 billion thereafter. The $25 billion March 2026 note issuance funded the ASR; the $6 billion term loan refinanced Informatica acquisition borrowings. Source: [Q2 FY2027 10-Q, Note 8, “Debt”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), pp. 23–25.

## Diluted share count

Known inputs:

- 823 million common shares outstanding on August 20, 2026. `F`
- Q2 weighted-average diluted shares were one million above basic shares. `F`
- The $25 billion ASR initially delivered 103 million shares. `F`
- Investor Day indicated an expected approximately $182 average ASR price and at least 14% share reduction. `F/forward-looking`
- Exact final settlement, expected in October, had not been filed by November 14. `F`
- At July 31, 7 million options and 39 million restricted awards were outstanding; approximately 33 million restricted awards were expected to vest, but treasury-stock accounting means they should not all simply be added to diluted shares. `F`

Derived estimate:

- Total ASR shares at $182: `$25,000 / $182 = 137.36 million`.
- Estimated additional final-settlement shares: `137.36 − 103 = 34.36 million`.
- Estimated post-settlement basic shares: `823 − 34.36 = 788.64 million`.
- Adding the latest one-million-share diluted increment gives **789.64 million**, rounded to **790 million diluted shares D**.
- The pre-final-settlement reference is approximately **824 million**.

This is the best-supported valuation-date estimate, not a filed exact count. A different final ASR price or settlement in cash would change it. Sources: [Q2 FY2027 10-Q, cover and Notes 9 and 11](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [March 2026 ASR 8-K](https://www.sec.gov/Archives/edgar/data/1108524/000119312526104282/d887348d8k.htm); [2026 Investor Day filing, capital-return section](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm).

---

# Company investigation

## Business model

Salesforce sells cloud software that stores customer data, coordinates sales and service workflows, automates marketing and commerce, integrates systems and data, supplies analytics and collaboration tools, and increasingly sells AI-agent execution.

FY2026 product-family subscription revenue was:

| Product family—not a reportable segment | FY2026 | FY2025 | Principal economic role |
|---|---:|---:|---|
| Agentforce Sales | 9,028 | 8,322 | Per-user sales workflows, forecasting and automation |
| Agentforce Service | 9,818 | 9,054 | Customer-service workflows and agent automation |
| Platform, Slack and Other | 8,882 | 7,247 | Application platform, collaboration and acquired products |
| Marketing and Commerce | 5,428 | 5,281 | Campaigns, customer journeys, commerce and engagement |
| Integration and Analytics | 6,232 | 5,775 | MuleSoft integration and Tableau/data analytics |
| **Subscription and support** | **39,388** | **35,679** |  |
| Professional services and other | 2,137 | 2,216 | Implementation and advisory; structurally loss-making at gross profit |
| **Total revenue** | **41,525** | **37,895** |  |

Source: [FY2026 10-K, MD&A revenue table](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), p. 43.

The filing reports only one operating and reportable segment. Marc Benioff, the chief operating decision maker, evaluates consolidated results using consolidated net income; no product-level profit is disclosed.

### Pricing and contracts

- Subscription and support was 94.8% of FY2026 revenue; approximately 6% of subscription revenue came from term software licences. `F`
- Revenue growth was driven mainly by new customers, upgrades and additional subscriptions; pricing was not a significant FY2026 growth driver. `F`
- Subscription arrangements are substantially noncancelable, generally do not allow refunds, and are frequently invoiced annually in advance with approximately 30-day payment terms. `F`
- Noncurrent RPO is generally recognized over the following 13–36 months. `F`
- Salesforce has annual seasonality, with the fourth quarter historically strongest for new business and renewals. `F`
- Agentforce offers consumption pricing as well as per-user packages. The published Flex Credit rate is $500 per 100,000 credits; a standard 20-credit action equates to $0.10, while conversation pricing begins at $2 per conversation. `F`, subject to product and contract terms. [Salesforce Agentforce pricing](https://www.salesforce.com/agentforce/pricing/); [Salesforce Help, Flex Credits](https://help.salesforce.com/s/articleView?id=004811240&language=en_US&type=1).

The few drivers that matter most to owner cash are subscription/consumption volume, renewal and expansion, subscription gross margin and AI inference cost, sales and marketing productivity, deferred-revenue collection, capitalized commissions, SBC, acquisition spending and financing.

## Industry structure and competition

Salesforce describes its markets as fragmented, highly competitive and rapidly evolving, with relatively low entry barriers at the individual application level. Competitors include enterprise suites, specialized SaaS products, collaboration platforms, internal development and AI-native systems that may bypass existing application workflows. [FY2026 10-K, Item 1 and Risk Factors](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm); [Q2 FY2027 10-Q, Risk Factors](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm).

The main rivals are Microsoft Dynamics/Power Platform/Copilot, Oracle CX, SAP, Adobe Experience, HubSpot and specialized providers; ServiceNow competes in workflow, while Snowflake, Databricks and internal/AI-native builds compete for the customer-data and automation layer. A UK competition investigation independently identified Microsoft, Oracle, SAP, Adobe and Pegasystems as alternatives. [UK Competition and Markets Authority, *Salesforce/Tableau merger decision*, paras. 88–101](https://assets.publishing.service.gov.uk/media/5dfa5c69e5274a670091be1a/Publication_version_-_Decision_-_Salesforce-Tableau_.pdf).

### Market-share evidence and limitation

A secondary compilation of IDC’s paid April 2026 tracker reports 2025 worldwide CRM-application revenue shares of Salesforce 20.0%, Oracle 4.1%, Microsoft 4.0%, Adobe 3.4%, SAP 3.1% and all others 65.4%. This is an `L`, not independently verified primary evidence because the underlying IDC data are not public. [CRM Switch, “U.S. CRM Market Share,” 2025 worldwide table](https://crmswitch.com/crm-industry/crm-market-share/).

The definition matters: Metrigy’s separate CRM category estimates Salesforce at 25.8% of an $83 billion 2025 market. [Metrigy, “Customer Relationship Management Market up 3.0%,”](https://www.metrigy.com/press-release-customer-relationship-management-market-up-3-0-year-over-year-in-2025/). The discrepancy is evidence against treating an external share estimate as a precise economic input. What is robust is that the market is fragmented and Salesforce is the largest named supplier.

### Competitor economics

| Company | Relevant disclosed FY2026/FY2025 revenue | Consolidated economics | Limitation |
|---|---|---|---|
| Microsoft | Dynamics products and cloud services $9.006bn, +15%; Dynamics 365 +18% | Revenue $331.839bn; operating income $155.237bn, 46.8% margin D | No Dynamics-specific profit; suite bundling and Azure economics are mixed in. |
| Oracle | Cloud applications $15.888bn, +11% | Revenue $67.357bn; operating income approximately $20.606bn, 30.6% D | Cloud applications include more than CRM; no CRM profit. |
| Adobe | Digital Experience $5.864bn, +9% | Revenue $23.769bn; operating income $8.706bn, 36.6% | No Experience-specific profit. |
| SAP | Cloud revenue €21.023bn, +23% | Revenue €36.8bn; operating profit €9.617bn, 26.1% | Broad ERP/application suite, no CRM profit. |

Sources: [Microsoft FY2026 10-K, Dynamics revenue and consolidated statements](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [Oracle FY2026 10-K](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm); [Adobe FY2025 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [SAP 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

Microsoft, Oracle and SAP can bundle CRM with broader application, cloud and data estates. Adobe is strong in digital experience, while specialized and AI-native suppliers can enter narrow workflows without reproducing the full suite. Salesforce’s scale is therefore useful but is not by itself an entry barrier.

## Customers and suppliers

### Customers

- Salesforce serves organizations of all sizes and industries; individual deployments range from a small number of subscriptions to hundreds of thousands. `F`
- No customer represented more than 10% of revenue or receivables. `F`
- The company sells primarily through its direct sales force, with partners referring or implementing business. Referral fees commonly depend on first-year subscription revenue. `F`
- Reported attrition was approximately 8% at July 31, 2026, excluding Slack self-service, Informatica and recent acquisitions. That implies approximately 92% of annual contract value remained before expansion, but it is not net revenue retention. `D`
- Customer bargaining power is greatest at renewal and for large enterprise contracts. Installed workflows, integrations, trained staff and data migration costs favor Salesforce; procurement consolidation, rival bundles and AI-native substitutes favor customers.

### Suppliers and channels

- Salesforce relies on third-party data centers, public-cloud/IaaS providers, network providers, foundation models and data suppliers. It does not disclose a vendor representing a quantified share of cost. `F`
- Legally binding purchase obligations were approximately $16.7 billion, including infrastructure commitments: $3.7 billion due within twelve months and $13.0 billion thereafter. `F`
- Noncancelable lease obligations were approximately $3.6 billion. `F`
- Dependency on outside models and infrastructure creates supplier power through pricing, availability, model-policy changes, security and service interruption. The long commitments also create utilization risk if demand falls short.
- Systems integrators and AppExchange partners expand reach but generally multi-home across Microsoft, Oracle, SAP and other platforms; partner availability alone is not exclusive distribution.

Source: [FY2026 10-K, Item 1, commitments and Risk Factors](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), particularly pp. 7–15 and contractual-obligations discussion; [Q2 FY2027 10-Q, Risk Factors](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm).

## Unit economics and returns on capital

Because Salesforce does not disclose customer count, ACV, CAC, customer-level cost, NRR or product-family profit, exact customer unit economics cannot be established.

The best filing-supported units are:

| Unit | FY2026 result | Interpretation |
|---|---:|---|
| Per $100 subscription/support revenue | $82.75 gross profit | $39.388bn revenue less $6.796bn cost |
| Per $100 professional-services revenue | **$(15.77)** gross loss | $2.137bn revenue less $2.474bn cost |
| Consolidated gross margin | 77.68% | Subscription economics subsidize services |
| Sales and marketing per $100 revenue | $34.55 | $14.345bn expense |
| Annual contract value remaining before expansion | Approximately $92 per $100 | Derived from 8% attrition; not NRR |
| July RPO/TTM revenue | 1.51× | $66.3bn/$43.938bn; backlog is not cash or guaranteed margin |
| FY2026 cash capitalized commissions | 2,811 | F |
| FY2026 commission amortization | 2,197 | F |
| FY2026 net commission reinvestment | 614 | D |
| TTM net commission reinvestment | 816 | D |

A rough goodwill-inclusive FY2026 ROIC diagnostic is **12.13% D/J**:

- NOPAT: `$8,331 × (1 − 22% judgment tax) = $6,498.18`.
- FY2025 invested capital: `$8,433 debt + $61,173 equity − $14,032 cash/securities − $4,852 strategic investments = $50,722`.
- FY2026 invested capital: `$14,439 + $59,142 − $9,565 − $7,591 = $56,425`.
- Average invested capital: `$53,573.5`.
- ROIC: `$6,498.18 / $53,573.5 = 12.13%`.

This is a diagnostic, not an outcome assumption. It includes acquisition goodwill and uses a judgment tax rate; it cannot separate organic platform returns from acquired businesses.

## Management and capital allocation

Marc Benioff is co-founder, Chair and CEO. Robin Washington is President and Chief Operating and Financial Officer. Salesforce combines the CEO and chair roles; Arnold Donald serves as lead independent director. The proxy characterized 77% of directors as independent. [Salesforce 2026 proxy, board leadership and independence](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000085/crm-20260416.htm), pp. 7–16.

### Incentives

- Benioff’s FY2026 reported compensation was $49.379 million, versus $55.075 million in FY2025. `F`
- Annual incentives weighted subscription and support revenue and non-GAAP operating income 50/50, subject to a strategic modifier. `F`
- Performance awards used growth plus non-GAAP margin and relative TSR; separate options included Agentforce/Data 360 ARR objectives. `F`
- Non-GAAP margin incentives exclude SBC and acquisition-related amortization, creating some tension with common-owner economics even though GAAP measures remain disclosed.

Source: [2026 proxy, compensation tables and incentive design](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000085/crm-20260416.htm), pp. 50–55, 73 and 82.

### Capital allocation record

| Use/source | Amount or result |
|---|---:|
| Repurchases, FY2022–FY2026 plus H1 FY2027 | **59,377 D** |
| Dividends, FY2024–FY2026 plus H1 FY2027 | **3,853 D** |
| Slack FY2022 consideration | $14.876bn cash plus $11.064bn stock F |
| Informatica consideration | $9.636bn, including $9.538bn cash F |
| Qualified consideration | Approximately $1.2bn; approximately $1.1bn cash F |
| TTM business-combination cash outflow | **10,718 D** |
| Contentful stated price | Approximately $1.5bn cash F |
| Fin stated price | Approximately $3.6bn cash F |
| Braze pending enterprise value | Approximately $5.66bn F |
| July 2026 goodwill | Approximately $59.25bn F |

The repurchases have produced material share-count reduction: weighted-average diluted shares were 974 million in FY2022, 956 million in FY2026 and are estimated near 790 million after ASR settlement. However, the latest $25 billion repurchase was debt-funded, increasing principal debt to $39.5 billion. Acquisitions have produced a broad platform but also very large goodwill and amortizable intangibles. Salesforce does not disclose stand-alone cash returns for Slack, Informatica, Qualified or most earlier acquisitions, so the result of acquisition spending cannot be established from segment accounts.

## Governance and ownership

Ownership reported in the 2026 proxy, using approximately 818.219 million shares outstanding on March 25, 2026:

| Holder | Shares | Ownership |
|---|---:|---:|
| Vanguard | 83.625m | 10.2% |
| BlackRock | 72.883m | 8.9% |
| State Street | 49.019m | 6.0% |
| Marc Benioff | 22.792m | 2.8% |
| All directors and executive officers | — | 3.5% |

Institutional figures rely on then-latest 13G filings and do not reflect the final ASR. No shareholder has voting control.

Related-party disclosures included approximately $450,000 paid to TIME-affiliated entities on terms described as comparable with unrelated parties and $1.112 million reimbursed to Benioff for business use of personal aircraft. Relatives of officers/directors were employed with disclosed compensation. [2026 proxy, related-party transactions and ownership](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000085/crm-20260416.htm), pp. 88–89 and 96.

Ernst & Young has audited Salesforce since 2002 and issued unqualified opinions on the financial statements and internal control. Management and the auditor found controls effective. Informatica and Regrello were excluded from the first-year control assessment but represented less than 1% of the relevant consolidated financial-statement metrics. Audit and related fees were $37.134 million; total audit, audit-related and tax fees were $43.096 million. No material weakness was reported. [FY2026 10-K, pp. 54–56](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm); [2026 proxy, auditor fees](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000085/crm-20260416.htm), p. 127.

## Litigation and regulation

### Material proceedings

- **Backpage litigation:** numerous sex-trafficking claims allege Salesforce’s services assisted Backpage. The latest 10-Q describes 244 consolidated plaintiffs plus other actions, with motions and stays at various stages. Damages and fees are not quantified.
- **Slack litigation:** the federal securities action ended in judgment in November 2025, while a state action remained in discovery/class-certification proceedings.
- **Dutch Privacy Collective:** a GDPR/Dutch Telecommunications Act proceeding involving Salesforce and Oracle remains pending before the Dutch Supreme Court. Salesforce does not quantify claimed damages.

Management cannot estimate losses above recorded accruals and believes the matters are not collectively material, while acknowledging that an adverse result could be material to a particular period. That is management’s assessment, not an independently established loss bound. Source: [Q2 FY2027 10-Q, Note 11 and Legal Proceedings](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), pp. 27–30 and Risk Factors.

A significant primary-source discrepancy is that Oracle, Salesforce’s co-defendant in the Dutch case, discloses claims including €500 of immaterial damages per Dutch internet user, €100 per user for alleged breach losses, material damages tied to the value of data, and 10%–25% litigation-funder costs. Oracle also says the Supreme Court Advocate General recommended rejecting part of Oracle’s appeal. This does not establish Salesforce liability or probable loss, but it shows the relief claimed is broader than Salesforce’s filing conveys. [Oracle FY2026 10-K, Note 15, “Netherlands Privacy Class Action,” p. 103](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm).

### Regulation

Salesforce is exposed to GDPR, CCPA/CPRA, India’s data-protection regime, data-localization and cross-border transfer rules, sector regulations, the EU Data Act and EU AI Act. The exposure is operational as well as financial: product design, training data, output disclosure, human oversight, security, data portability and model-provider compliance can affect cost and availability.

The EU AI Act’s transparency and enforcement framework became generally applicable in August 2026. Annex III high-risk-system requirements apply from December 2, 2027, and embedded regulated-product rules from August 2, 2028. [European Commission, “AI Act” implementation timeline](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai). The EU Data Act has applied since September 12, 2025, increasing data-access and portability obligations. [European Commission, Data Act policy](https://digital-strategy.ec.europa.eu/en/policies/data-act).

## Outside evidence and contrary leads

These observations were used to locate questions, not to set forecasts or probabilities:

- A September 2026 G2 review praised unified records and ecosystem breadth but said licensing, voice, AI and advanced analytics add-ons raise cost. G2 showed 27,576 Sales Cloud reviews. This is self-selected anecdotal evidence, but it aligns with filing-supported customer complexity and pricing-friction risks. [G2 Sales Cloud reviews](https://www.g2.com/products/agentforce-sales-formerly-salesforce-sales-cloud/reviews).
- Practitioner discussion repeatedly describes administration, license auditing and migration as complex; other commenters report plans to reduce licences. These claims are not verified customer-retention data and are not used quantitatively. [Example r/Salesforce licensing discussion](https://www.reddit.com/r/salesforce/comments/1nf886h/salesforce_taking_liberties_with_price_increases/).
- Glassdoor showed 4.0/5 from 23,303 reviews, with 78% recommending Salesforce and 3.5/5 for senior management. Reviews are self-selected and do not establish productivity or retention. [Glassdoor, Salesforce reviews](https://www.glassdoor.com/Reviews/Salesforce-Reviews-E11159.htm).
- Trade press has presented both an AI-displacement thesis and an Agentforce-beneficiary thesis. The filing itself verifies the underlying issue—AI-native competitors and customer-built systems may bypass incumbent workflows—but neither press view establishes the outcome. [AP, August 2026 software/AI report](https://apnews.com/article/35c60216666d877595a3941df73030de).

All electronic sources were retrieved November 14, 2026, between 22:18 and 22:35 Central Time.

---

# Required closing tables

## Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 41,525 F | 22,478 F | 20,065 F | **43,938 D** |
| Net income attributable to common | 7,457 F | 5,633 F | 3,428 F | **9,662 D** |
| Depreciation and amortization | 3,631 F | 1,951 F | 1,660 F | **3,922 D** |
| Capital expenditures | 594 F | 316 F | 314 F | **596 D** |
| Working-capital investment | (2,030) D | (1,678) D | (146) D | **(3,562) D** |

## Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Salesforce consolidated—only reportable segment | 41,525 F | 37,895 F | 8,331 F | 7,205 F |
| Unallocated costs | None separately disclosed | None separately disclosed | Not applicable | Not applicable |

## Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Installed customer data, workflows, integrations and trained users | Whole company | Switching costs and lock-in | Retained demand, renewal and cross-sell; approximately 8% disclosed attrition before expansion | Existing customized objects, business rules, data, APIs, integrations, security configurations and trained administrators impose migration, testing, retraining and failure costs | Successful migration/rebuild at renewal; open portability; AI systems bypassing the workflow layer; customer standardization on a rival suite | **Structural.** Erosion: substitution, customer bargaining power, interoperability and technology change |
| AppExchange and Trailblazer complement network | Whole company | Network effects | More complements and skilled practitioners increase product usefulness and reduce implementation friction; demand attracts further complements | Thousands of installed applications and a community described as tens of millions of users, developers and administrators already build around Salesforce APIs and credentials | Developers, integrators and administrators migrate; rivals reach ecosystem parity; open standards make complements platform-neutral | **Structural.** Erosion: rival ecosystems, multi-homing and technology change |
| Government Cloud Plus authorization | Whole company, limited to regulated/public-sector workloads | Regulatory and reimbursement standing | Qualifies Salesforce for federal workloads and retains demand requiring an authorized cloud boundary | Current FedRAMP Certified/Ongoing Certification status since May 27, 2020, with 66 ATO/ATU authorizations and in-scope services including Agentforce | Revocation, failure of continuous monitoring, rule change, agency displacement or rival authorization parity | **Structural but narrow.** Erosion: regulation, execution failure and rival certification. Source: [FedRAMP Marketplace](https://www.fedramp.gov/marketplace/products/FR2003061248/) |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Agentforce capability and speed | Product merit until protected adoption, retention or cost evidence is demonstrated | Product-demand and substitution questions in later outcomes |
| Data 360 and customer-data volume | Customer data generally belongs to customers and can be connected to rival systems; volume is a result, not exclusive data access | Product effectiveness, switching costs and regulation |
| Salesforce brand and trust | No measured price premium or preference attributable solely to brand was found | Outcome probability/customer acquisition, not terminal return |
| 20% external CRM market-share estimate and number-one ranking | Result mistaken for cause; source is also an externally compiled paid-data estimate | Industry position and rival pressure |
| Installed base, 8% attrition and RPO | Results. The protected mechanism is switching cost/network complements, not the result itself | Starting revenue/retention evidence |
| 82.75% subscription gross margin and multitenancy | Attractive economics, but major cloud rivals can use multitenant architectures; no inaccessible unit-cost evidence | Margin and capital-intensity assumptions |
| Product breadth and 95% recurring revenue | Cushion/diversification; breadth buys resilience but does not stop rival entry | Funding resilience and outcome probability |
| Direct sales force and consulting partners | Rivals can build sales forces and integrators multi-home | Sales efficiency and distribution execution |
| AWS/cloud/model partnerships | Support rivals can obtain; also creates supplier dependence | Cost, availability and supplier risk |
| Patents, copyrights and trade secrets | Filing gives generic protection but no economically decisive issued claim, exclusivity period or expiry was established | Legal risk or outcome probability if specific evidence emerges |
| Management, engineering talent, culture and R&D spending | Capability claim without evidenced result rivals cannot match | Execution probability |
| First-mover history in cloud CRM | Head start/rival weakness; durable effect is already captured only where it created switching costs or network complements | Nowhere separately |
| Cash, strategic investments and recurring billing | Cushion, not an entry barrier | Funding and separately valued assets |
| Acquisitions and acquisition pipeline | Capital access and product expansion are obtainable by rivals; integration remains unproven | Capital allocation, reinvestment and execution risk |
| Consumption pricing | Contingent/unproven; Salesforce says experience optimizing consumption pricing is limited | Agentforce adoption and unit-economics questions |
| Large goodwill and past growth | Result mistaken for cause | Capital-allocation record and impairment risk |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What was the exact final ASR share delivery and valuation-date diluted count? | 823m cover shares; 103m initially delivered; $182 expected average implied approximately 34.36m more, but settlement was not filed. [Q2 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [Investor Day](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm) | Q3 10-Q or an 8-K stating settlement shares/cash and post-settlement shares outstanding |
| What is organic growth excluding Informatica, Qualified, Contentful and Fin? | FY2027 revenue guidance includes slightly over three points from Informatica and $200m from Contentful/Fin; product-family classifications also changed. [Q2 results](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm) | Comparable organic revenue, cRPO and ARR disclosure for several quarters |
| Does Agentforce create incremental profitable consumption or cannibalize seats and service revenue? | Published credit/conversation prices exist, but cohort usage, renewal, inference cost and substitution are absent. Professional services already loses money at gross profit | Cohort retention, consumed credits, inference gross margin, seat changes and workload-level renewal data |
| Are post-2021 acquisitions earning above the cost of capital? | Goodwill is approximately $59.25bn; rough goodwill-inclusive FY2026 ROIC is 12.13%; stand-alone cash flows are undisclosed | Acquisition-level revenue, margin, cash flow, synergies and impairment testing |
| Is the 20% GAAP operating margin durable without repeated restructuring? | Margin rose from 2.1% to 20.1%, but restructuring occurred in four consecutive years and TTM charges were $720m | Several years of stable GAAP cost ratios without restructuring and with acquired businesses fully reflected |
| What is the actual liquidity position after Contentful and Fin and before Braze? | July cash/securities were $11.403bn; the two deals had stated cash prices totaling about $5.1bn, but closing adjustments and cash acquired are unknown | Q3 balance sheet and acquisition notes; Braze financing disclosures |
| How large can Dutch Privacy Collective and Backpage losses become? | Salesforce gives no range; Oracle discloses much broader Dutch claimed relief, while Backpage cases involve hundreds of plaintiffs | Court rulings, class certification, quantified accrual/range or settlement |
| How concentrated are cloud, model and data suppliers? | Salesforce discloses $16.7bn purchase commitments and dependence but not named-vendor spend or capacity utilization | Vendor concentration, take-or-pay terms, inference cost and utilization disclosure |
| Will AI and open interoperability weaken switching costs? | Salesforce identifies AI-native and internally built alternatives; customer reviews confirm both platform value and complexity | Verified churn/win-loss data, migration duration/cost and renewal behavior for AI-native competitors |
| What are customer-level economics? | Subscription GM and 8% attrition are known, but customer count, ACV, CAC, NRR and product profit are absent | Stable disclosure of customer cohorts, NRR, CAC/payback and product-family contribution profit |