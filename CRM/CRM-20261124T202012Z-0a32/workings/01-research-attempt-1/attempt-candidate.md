# Salesforce (NYSE: CRM) — Research

**Valuation date:** November 24, 2026, read from the system shell in America/Chicago.  
**Latest reported period:** Six months ended July 31, 2026. Salesforce has scheduled fiscal Q3 2027 results for December 2, so they were not available on the valuation date. ([Salesforce, “Third Quarter Fiscal 2027 Earnings Release and Webcast,” dated November 10, 2026](https://investor.salesforce.com/news/news-details/2026/Salesforce-Announces-Date-of-Third-Quarter-Fiscal-2027-Earnings-Release-and-Webcast/), retrieved 2026-11-24.)

Unless stated otherwise, monetary figures are USD millions. Salesforce’s fiscal year ends January 31. Evidence labels used throughout:

- **[S] Sourced:** directly disclosed by the company or in an SEC filing.
- **[D] Derived:** arithmetic from sourced figures.
- **[J] Judgment:** analytical interpretation or estimate.
- **ND:** not disclosed.

The reproducible calculations, including a decimal-arithmetic check, TTM construction, working capital, margins, normalized earnings and the provisional share count, are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261124T202012Z-0a32/workings/01-research-baseline.ps1).

## Identity and security

The legal issuer is **Salesforce, Inc.** Its only registered equity security is common stock, par value $0.001, trading on the New York Stock Exchange under **CRM**. There were **823 million [S]** basic common shares outstanding on August 20, 2026. ([Salesforce FY2027 Q2 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24.)

“Diluted shares today” cannot be observed exactly:

- Q2 weighted-average shares were **820 million basic and 821 million diluted [S]**, but those are period averages, not a valuation-date count.
- Salesforce paid **$25.0 billion [S]** for an accelerated share repurchase, initially receiving approximately **103 million shares [S]**. Final settlement was expected in October 2026.
- At the September investor day, management estimated an average ASR price of **$182 [S]** as of August 31. That implies **137.36 million total shares [D]** repurchased and a further **34.36 million [D]** due at final settlement.
- Applying those additional shares to the August 20 basic count and adding the latest one-million-share basic-to-diluted increment produces a **provisional valuation-date diluted count of 789.64 million [J]**.

This is the best available estimate, not a reported figure. It excludes unknown post-August issuance, vesting and the final ASR price. Salesforce also had **$8.324 billion [S]** of unrecognized stock-compensation expense and **39 million [S]** restricted-stock awards outstanding at July 31, so future dilution remains material. ([Q2 Form 10-Q, Notes 8 and 11](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [Salesforce 2026 Investor Day filing, “Capital Allocation”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm), retrieved 2026-11-24.)

## Financial baseline and earnings quality

TTM means FY2026 plus the six months ended July 2026 less the six months ended July 2025. Annual inputs come from Salesforce’s audited statements; interim inputs come from the July 2026 10-Q. ([Salesforce FY2026 Form 10-K, Item 8, statements of operations and cash flows, pp. 58–61](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm); [Q2 Form 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24.)

The reported economics are attractive but require several adjustments:

- TTM revenue was **$43.938 billion [D]**, operating income **$8.735 billion [D]**, and GAAP operating margin **19.88% [D]**.
- TTM cash from operations was **$15.750 billion [D]** and cash flow less property and equipment purchases was **$15.154 billion [D]**. This measure already includes cash spent on capitalized sales commissions but excludes acquisitions and strategic-investment purchases.
- Subscription and support produced a **82.75% FY2026 gross margin [D]**. Professional services produced a **negative 15.77% [D]** gross margin. Professional services therefore appear to function partly as adoption and implementation support, not as a standalone profit center.
- Stock compensation was **$3.665 billion TTM [D]**, or 8.3% of revenue. It is a recurring employee cost even though it is added back in operating cash flow.
- Capitalized contract-acquisition costs were **$3.097 billion TTM [D]**, principally sales commissions, direct-sales payroll and benefits, and partner success fees. New-contract costs are generally amortized over four years and renewal costs over two years. FY2026 amortization was **$2.197 billion [S]**. Capitalization therefore defers a meaningful part of current selling costs. ([FY2026 Form 10-K, Note 8, Capitalized Costs](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), retrieved 2026-11-24.)
- Salesforce does not separately disclose material capitalized software or R&D. Its **$6.366 billion TTM [D]** R&D is expensed. Purchased technology and customer intangibles are principally included in business-combination accounting.

### Normalization items

1. **Strategic-investment gains.** TTM net income includes **$4.245 billion pre-tax [D]** of strategic-investment gains. The July 2026 filing says the six-month gain included approximately **$3.0 billion [S]** of unrealized Anthropic gains. Using management’s 23.5% tax assumption gives a **$3.247 billion after-tax gain [D]** and TTM net income excluding that gain of approximately **$6.415 billion [D]**. This is an illustrative normalization: future gains and impairments are unpredictable and are not operating income. ([Q2 Form 10-Q, Note 5 and non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24.)

2. **Restructuring.** TTM restructuring expense was **$720 million [D]**. Adding it back raises TTM operating income to **$9.455 billion [D]** and operating margin to **21.52% [D]**. Because Salesforce recorded restructuring in each of the last three years—$988 million, $461 million and $586 million—treating all of it as non-recurring would be aggressive.

3. **Acquired-intangible amortization.** TTM acquired-intangible amortization was **$1.995 billion [D]**. It is non-cash in the current period, but Salesforce repeatedly purchases technology and customer relationships. Removing it without recognizing acquisition reinvestment would overstate sustainable economics.

4. **Acquisition contribution.** Informatica contributed **$900 million [S]** of revenue in the first half of FY2027. Management’s FY2027 revenue guidance attributed slightly over three percentage points of growth to Informatica. Reported growth is therefore not a clean measure of organic growth. ([Salesforce Q2 FY2027 earnings release, “Guidance” and financial highlights](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx), retrieved 2026-11-24.)

### Working capital

Working-capital investment is defined here as the negative of the cash-flow movements in accounts receivable, prepaids and other assets, accounts payable/accrued liabilities, and unearned revenue. It excludes contract-acquisition costs, leases, acquisitions, taxes, cash and debt.

The TTM result was a **$4.136 billion cash source [D]**, shown as negative investment. Subscription billings and collections create favorable working-capital economics, but the July interim period is seasonally affected by collection of January year-end receivables and reduction of deferred revenue. It should not be extrapolated as a permanent annual source.

## Reinvestment and acquisition pattern

Salesforce’s low property capex understates total reinvestment because it also capitalizes commissions, buys strategic securities, and makes substantial acquisitions.

- Informatica closed in November 2025 for approximately **$9.6 billion [S]**; FY2026 net acquisition cash included approximately **$8.1 billion [S]** for Informatica.
- Qualified was acquired in April 2026 for approximately **$1.2 billion [S]** of fair-value consideration, including about **$1.1 billion cash [S]**. The initial allocation included **$954 million goodwill [S]** and **$290 million [S]** of developed technology and customer relationships.
- Contentful and Fin subsequently closed in September 2026. Their announced cash prices were approximately **$1.5 billion and $3.6 billion [S]**, respectively. These cash uses are not included in the July balance sheet or TTM acquisition cash. ([Contentful Form S-8, Explanatory Note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000195/forms-8xcontentfulequitypl.htm); [Fin Form S-8, Explanatory Note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000204/forms-8xfinequityplan.htm); [Q2 Form 10-Q, subsequent acquisitions](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24.)
- Salesforce agreed in October to acquire Braze for approximately **$5.66 billion enterprise value [S]**, all cash, with closing expected in FY2028 subject to approvals. This remains a future use of capital rather than a completed transaction. ([Salesforce/Braze transaction announcement, Form 8-K Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000119312526425881/d516983dex991.htm), retrieved 2026-11-24.)

Thus, the **$15.154 billion [D]** TTM cash-flow-minus-capex figure should not be treated as cash available to equity without separately deciding what level of acquisition and strategic investment spending is required to sustain growth.

## Debt and liquidity

At July 31, Salesforce had **$8.310 billion cash, $3.093 billion marketable securities and $39.500 billion debt principal [S]**, producing reported net debt of **$28.097 billion [D]**. Debt carrying value was $39.288 billion. There were no borrowings under a **$5.0 billion [S]** revolver expiring October 2029. ([Q2 Form 10-Q, balance sheet and Note 11, Debt](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24.)

| Calendar maturity | Principal [S] | Instruments and rates [S] |
|---|---:|---|
| 2028 | $6,000 | March $3,500 at 4.50%; April $1,500 at 3.70%; July $1,000 at 1.50% |
| 2029 | $4,250 | March notes at 4.65% |
| 2031 | $11,250 | March $6,000 term loan, 4.24% recent average floating rate; July $1,500 at 1.95%; September $3,750 at 4.90% |
| 2033 | $2,750 | 5.20% notes |
| 2036 | $4,500 | 5.55% notes |
| 2041 | $1,250 | 2.70% notes |
| 2046 | $1,500 | 6.40% notes |
| 2051 | $2,000 | 2.90% notes |
| 2056 | $3,750 | 6.55% notes |
| 2061 | $1,250 | 3.05% notes |
| 2066 | $1,000 | 6.70% notes |
| **Total** | **$39,500** | |

Salesforce issued approximately $25 billion of senior notes in March 2026 primarily to fund the ASR. The debt-funded repurchase reduces shares but raises enterprise risk and fixed claims. Reported net debt also predates roughly $5.1 billion of announced Contentful and Fin cash consideration; a precise current net-debt figure cannot be established until the next balance sheet discloses acquisition funding and intervening cash generation.

## How the business earns

Salesforce reports **one operating segment [S]**. Its product categories are revenue disaggregation, not separately managed reportable segments, and product-level operating income is not disclosed. ([FY2026 Form 10-K, Item 1 and Note 2, Revenue](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), retrieved 2026-11-24.)

The core model is recurring subscription access to cloud applications and platform capabilities:

- Subscription and support revenue was **$39.388 billion [S]**, 94.85% of FY2026 revenue **[D]**. It is generally recognized ratably.
- Term software licenses, recognized principally when control transfers, represented only **6% of FY2026 subscription revenue [S]**.
- Revenue growth has principally come from new customers, upgrades and additional subscriptions. Salesforce said price changes were not a significant growth contributor in FY2026 or the first half of FY2027.
- Direct sales is the principal route to market. Systems integrators, consulting firms, independent software vendors and resellers extend implementation capacity and distribution.

### Product economics and drivers

**Sales and Service.** These applications manage leads, accounts, sales activity, support cases, contact centers, field service, employee service and related workflows. Growth depends mainly on customer additions, seats, cross-selling and workflow expansion.

**Platform, Slack, Data 360, Informatica and Agentforce.** The platform supplies application development, workflow automation, collaboration, data integration, permissions and AI agents. Data 360 and Informatica are intended to unify and govern enterprise data; Slack can serve as a user interface; Agentforce consumes that context and can act through Salesforce workflows.

**Marketing and Commerce.** These products manage campaigns, customer journeys, personalization and digital commerce.

**Integration and Analytics.** MuleSoft connects applications and APIs; Tableau provides visualization and analytics.

**Professional services.** Salesforce charges implementation and advisory fees, but the negative gross margin indicates that their economic purpose also includes accelerating subscription deployment and customer success.

Salesforce changed its interim revenue presentation in FY2027 to two broad groups—Agentforce Apps and Data 360/Headless/Other—so the latest quarterly product figures are not directly comparable with the five annual subscription categories.

## Customers, unit economics and demand indicators

Salesforce serves organizations of all sizes and industries. No customer represented more than 10% of revenue, receivables or unearned revenue. Individual subscriptions range from one user to hundreds of thousands. ([FY2026 Form 10-K, Item 1, “Customers”; Q2 Form 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), retrieved 2026-11-24.)

FY2026 revenue by geography was:

- Americas: **$27.193 billion [S]**, 65% of total.
- Europe: **$10.017 billion [S]**, 25%.
- Asia Pacific: **$4.315 billion [S]**, 10%.

The company does not disclose customer count, gross retention, net revenue retention, customer-acquisition cost, cohort contribution margins or product-level profitability. Consequently, revenue per customer, churn, CAC payback and incremental unit economics cannot be established from primary filings.

Remaining performance obligation was **$66.3 billion [S]** at July 31, of which **$33.5 billion [S]** was current; these increased 11% and 14%, respectively. RPO is a useful contracted-demand measure but includes differing contract lengths and does not equal near-term billings. ([Q2 earnings release, “Financial Highlights”](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx), retrieved 2026-11-24.)

### Agentforce monetization

Salesforce offers multiple pricing forms rather than a single per-seat model:

- Flex Credits list standard and custom actions at 20 credits, equating to approximately **$0.10 per action [S]** at the published $500-per-100,000-credit rate.
- Conversations are listed at **$2 each [S]**.
- Certain products also use per-user monthly charges.

These are list prices, not realized enterprise prices. ([Salesforce, Agentforce Pricing, “Flex Credits” and “Conversations”](https://www.salesforce.com/agentforce/pricing/); [Salesforce Flex Credits Rate Card, dated November 3, 2026](https://www.salesforce.com/en-us/wp-content/uploads/sites/4/assets/pdf/agentforce/Flex-Credits-Rate-Card-11.3.2026.pdf), retrieved 2026-11-24.)

Management reported nearly **$3.9 billion [S]** of Agentforce plus Data 360 ARR, including more than **$1.5 billion Agentforce ARR [S]**, at Q2. It also reported 3.2 billion Agentforce work units during the quarter. These are unaudited management-defined operating measures, not recognized revenue, and their definitions were expanded to include products such as Slackbot and Headless Agentforce. They establish adoption but not incremental revenue, retention or gross margin.

## Industry position and competition

Salesforce states, citing IDC, that it held **20.0% of the worldwide CRM applications market in calendar 2025 [S as a management-reported third-party statistic]**, ranking first for the thirteenth consecutive year. The underlying paid IDC report was not available for direct inspection, so the methodology and market definition remain unverified. Market share itself is evidence of position, not a moat. ([Salesforce, “IDC CRM Market Share Ranking 2026,” June 4, 2026](https://www.salesforce.com/news/stories/idc-crm-market-share-ranking-2026/), retrieved 2026-11-24.)

At its September investor day, Salesforce presented Gartner-derived estimates that AI software, platforms and business AI agents would grow at a 35% CAGR and create $1.1 trillion of incremental software spending through 2030. These are management-selected, broad industry estimates, not an audited Salesforce serviceable-market forecast. They establish a possible industry tailwind but say little about Salesforce’s eventual share or economics. ([Salesforce 2026 Investor Day filing, “Our TAM grows substantially”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm), retrieved 2026-11-24.)

Salesforce’s filing describes competition as fragmented, rapidly evolving and subject to low entry barriers. Competitor categories include:

- Enterprise application suites and cloud CRM platforms.
- Specialized sales, service, marketing, commerce and analytics vendors.
- AI-native agent and application startups.
- Productivity, email and collaboration suites that bundle overlapping functions.
- Cloud and application-development platforms.
- Internally built customer applications.

Likely named competitors include Microsoft, Oracle, SAP, Adobe, ServiceNow, HubSpot, Zendesk, Google and AI-native startups **[J]**. Bundled suites are particularly important because a rival can accept lower standalone CRM economics to protect a broader customer relationship.

## Technology, suppliers and operating leverage

Salesforce’s multi-tenant architecture allows common infrastructure and product development to serve many customers. Hyperforce deploys services through public-cloud infrastructure with region-specific data-residency and security capabilities. This supports an 82.75% subscription gross margin, but large competitors possess comparable infrastructure scale.

Salesforce depends on third-party cloud infrastructure, data centers, hardware, software, network services and foundation models. It does not disclose a named supplier concentration. At January 31, 2026, contractual commitments to infrastructure providers totaled **$16.7 billion [S]**, including $3.7 billion due within twelve months. These commitments make some delivery costs less variable than the asset-light property-capex figure suggests. ([FY2026 Form 10-K, Item 1A and Note 12, Commitments](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), retrieved 2026-11-24.)

The AppExchange, systems-integrator relationships, independent software vendors, APIs and Trailhead-trained user community create an ecosystem around Salesforce. They can lower implementation friction and expand product coverage, but partners can support rival platforms and Salesforce acknowledges dependence on third parties.

## Management and capital allocation

Marc Benioff is co-founder, chair and CEO; he has led the company since inception. Robin Washington serves as president and chief operating and financial officer. Founder leadership supports long-term product and ecosystem continuity, while also concentrating strategic and capital-allocation influence.

Performance restricted-stock awards are weighted 50% to relative total shareholder return and 50% to a “Margin & Growth” measure combining subscription growth with non-GAAP operating margin. This aligns management with both growth and profitability, but the use of non-GAAP margin and share-based awards makes SBC and acquisition adjustments important to outside analysis. ([Salesforce 2026 proxy, Compensation Discussion and Analysis, “Performance-Based Restricted Stock Units”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000085/crm-20260416.htm), retrieved 2026-11-24.)

Capital allocation has recently combined substantial acquisitions with a debt-funded ASR. That can raise per-share results, but it transfers some operating and integration risk to creditors and makes acquisition discipline central to valuation.

## Legal and regulatory exposures

- Salesforce is subject to GDPR, CCPA and other privacy laws, the EU AI Act, Digital Services Act, Data Act, DORA, emerging U.S. state AI laws, data-residency rules and uncertain cross-border transfer requirements. Compliance could increase development and infrastructure costs or restrict product use.
- The Dutch Privacy Collective has brought GDPR-related proceedings, with aspects pending before the Dutch Supreme Court.
- Numerous federal and state actions allege that Salesforce technology enabled Backpage-related sex trafficking. Damages are unspecified and proceedings are at varying procedural stages.
- A federal Slack securities case concluded in November 2025, while a related state case remains.
- Management says current legal matters are not expected to be material to the financial statements as a whole, but it cannot reasonably estimate possible losses above accruals and acknowledges that an adverse result could materially affect a particular quarter.

These are contingent risks rather than quantified valuation liabilities; the Backpage claims are the most difficult to bound from the current record. ([Q2 Form 10-Q, Note 12, “Legal Proceedings,” and Item 1A privacy/AI risks](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), retrieved 2026-11-24.)

## Baseline

| Line | Trailing twelve months | Latest fiscal year: FY2026 | Prior fiscal year: FY2025 | Two fiscal years ago: FY2024 |
|---|---:|---:|---:|---:|
| Revenue | $43,938 [D] | $41,525 [S] | $37,895 [S] | $34,857 [S] |
| Operating income | $8,735 [D] | $8,331 [S] | $7,205 [S] | $5,011 [S] |
| Net income | $9,662 [D] | $7,457 [S] | $6,197 [S] | $4,136 [S] |
| Depreciation and amortization | $3,922 [D] | $3,631 [S] | $3,477 [S] | $3,959 [S] |
| Operating cash flow | $15,750 [D] | $14,996 [S] | $13,092 [S] | $10,234 [S] |
| Property and equipment capex | $596 [D] | $594 [S] | $658 [S] | $736 [S] |
| Cash flow less capex, before acquisitions | $15,154 [D] | $14,402 [D] | $12,434 [D] | $9,498 [D] |
| Working-capital investment; negative is a cash source | $(4,136) [D] | $(2,597) [D] | $(688) [D] | $357 [D] |
| Stock-based compensation | $3,665 [D] | $3,509 [S] | $3,183 [S] | $2,787 [S] |
| R&D expensed | $6,366 [D] | $5,993 [S] | $5,493 [S] | $4,906 [S] |
| Business combinations, net cash | $10,718 [D] | $9,268 [S] | $2,734 [S] | $82 [S] |
| Capitalized contract-acquisition costs | $3,097 [D] | $2,811 [S] | $2,121 [S] | $1,872 [S] |
| Strategic-investment purchases | $2,918 [D] | $1,958 [S] | $539 [S] | $496 [S] |
| Separately disclosed capitalized software/R&D | ND | ND | ND | ND |
| Separately disclosed purchased intangibles | ND; included in business combinations | ND; included in business combinations | ND; included in business combinations | ND; included in business combinations |
| Restructuring expense | $720 [D] | $586 [S] | $461 [S] | $988 [S] |
| Acquired-intangible amortization | $1,995 [D] | $1,687 [D] | $1,651 [D] | $1,869 [D] |
| Strategic-investment gain/(loss) | $4,245 [D] | $1,017 [S] | $(121) [S] | $(277) [S] |

## Segments

These are disaggregated offerings, not reportable segments. Salesforce reports one consolidated operating segment and does not allocate operating profit by offering.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Agentforce Sales | Sales CRM, prospecting, engagement, pipeline, partner, revenue and order workflows; recurring subscription | $9,028 [S] | $8,322 [S] | ND |
| Agentforce Service | Customer, employee, IT and field-service workflows; recurring subscription | $9,818 [S] | $9,054 [S] | ND |
| Agentforce 360 Platform, Slack and Other | Application platform, automation, agents, Data 360, collaboration, Informatica and other platform products; recurring and usage subscription | $8,882 [S] | $7,247 [S] | ND |
| Agentforce Marketing and Commerce | Campaigns, journeys, personalization and digital commerce; recurring and usage subscription | $5,428 [S] | $5,281 [S] | ND |
| Agentforce Integration and Analytics | MuleSoft integration/API tools and Tableau analytics; recurring subscription and some term licenses | $6,232 [S] | $5,775 [S] | ND |
| Professional services and other | Implementation and advisory projects; project fees, but negative gross margin | $2,137 [S] | $2,216 [S] | ND |
| Unallocated operating costs / consolidated company | Salesforce does not allocate R&D, sales, administration, restructuring or operating income to offerings | — | — | $8,331 companywide [S] |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Embedded systems of record and workflow | Whole company, strongest in Sales and Service | Customer captivity | Protects renewals, cross-selling and subscription gross margin | Customer data models, permissions, integrations, automations, reports, trained users and business processes are costly and risky to migrate [J] | Interoperable AI interfaces make the underlying CRM replaceable; migrations become cheap; or service/security failures overcome switching costs | Structural [J] |
| Multi-tenant delivery and global compliance scale | Whole company | Cost and scale | Spreads R&D, security, availability and regulatory investment across a large revenue base | $6.0 billion annual R&D, global infrastructure commitments, certifications and an installed operating platform [S/J] | Hyperscalers capture the economics, AI inference costs overwhelm sharing benefits, or large suite competitors match the cost base through bundling | Outcome-dependent [J] |
| AppExchange, integrators, developers and trained users | Whole company | Strategic position | Broadens functionality and implementation capacity; lowers adoption friction | Complementors have accumulated Salesforce-specific products, skills and customer relationships [J] | Partner economics deteriorate or skills and applications become portable across platforms | Outcome-dependent [J] |
| Customer-specific data context, metadata and permissions | Data 360, Informatica, Platform and Agentforce | Scarce resources and know-how | Can make agents safer and more useful inside enterprise workflows | Decades of deployment-specific schemas, governance, permissions and action interfaces; generic models do not supply this context by themselves [J] | Open standards commoditize the context layer; customers centralize data elsewhere; or competitors achieve equal governed access | Outcome-dependent [J] |
| Data residency, security and regulated-industry capability | Hyperforce and industry offerings | Legal and regulatory position | Supports access to regulated and jurisdiction-sensitive workloads | Time, engineering effort, certifications and regional infrastructure required for compliance [S/J] | Rivals obtain equivalent certifications and residency, or regulatory changes make the architecture inadequate | Time-boxed [J] |
| Patents, trademarks and contractual IP protection | Whole company | Legal and regulatory position | Protects code, brands and some technology | Copyright, trade-secret, trademark, patent and contractual rights [S] | The filing itself says many third-party licenses are generally available and competition has low entry barriers; IP does not prevent functional substitutes | Time-boxed [J] |

A good product, large market, cash balance, current market share and heavy R&D spending are not counted as standalone moats.

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What is sustainable organic growth excluding Informatica and newer acquisitions? | H1 growth includes $900 million of Informatica revenue; management attributes slightly over three FY2027 growth points to Informatica [S] | Like-for-like revenue/ARR disclosure, acquisition contribution by quarter, and several quarters of post-acquisition organic growth |
| Does Agentforce create high-margin incremental revenue or partly replace seat-based revenue and add inference cost? | Management reports $1.5 billion-plus Agentforce ARR and rapidly rising usage, but definitions changed and neither realized price nor product gross margin is disclosed [S] | Agentforce recognized revenue, renewal cohorts, usage conversion, inference cost, gross margin and evidence of additive versus substituted spend |
| How strong are retention and customer unit economics? | Subscription gross margin is 82.75%, RPO is growing, and no customer is over 10%, but customer count, gross retention, NRR, CAC and payback are ND | Consistent disclosure of customer cohorts, gross and net retention, new ACV, CAC and contribution margin |
| Will the acquisition program earn more than its cost of capital? | TTM acquisition cash was $10.7 billion; Contentful and Fin add roughly $5.1 billion post-quarter; Braze is pending at $5.66 billion [S/D] | Purchase allocations, acquired revenue and margins, retention, integration expense, measurable cross-selling and returns on invested capital |
| What are the final post-ASR diluted share count and acquisition-adjusted net debt? | Provisional diluted shares are about 789.6 million [J]; reported net debt is $28.1 billion but predates Contentful and Fin [D] | FY2027 Q3 10-Q balance sheet, ASR settlement disclosure and updated outstanding/diluted shares |
| Can Salesforce’s workflow and ecosystem position withstand bundled suites and AI-native interfaces? | Salesforce has a leading reported market position and broad ecosystem, but its filing calls the market fragmented, rapidly evolving and low-barrier [S] | Competitive win rates, migration data, renewal pricing, partner activity and share measured consistently through the AI transition |
| Can Backpage and privacy litigation be bounded? | Damages are unspecified; Salesforce cannot estimate losses above accruals and says an adverse matter could affect a quarter [S] | Court rulings, settlement terms, insurance recovery and quantified accrual or reasonably possible loss ranges |