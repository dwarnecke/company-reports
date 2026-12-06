# AMZN research baseline

Valuation date: **November 24, 2026**, read from the local shell in America/Chicago.

Amounts are USD millions unless stated otherwise.

- **S** — directly sourced from a primary filing or regulator record.
- **D** — derived from sourced inputs.
- **J** — judgment; not directly reported.
- Calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261124T210022Z-6ce3/workings/01-research-baseline.ps1). The script uses decimal arithmetic and passed its initial `(2+3)×4=20` check.

## Security and company

The security is the common stock, $0.01 par value, of **Amazon.com, Inc.**, traded as **AMZN on the Nasdaq Global Select Market**. It is a single-vote common share; Amazon has no listed dual-class super-voting stock. Founder Jeff Bezos nevertheless retained 8.8% beneficial ownership as of February 24, 2026 and remains executive chair. [S1](#s1) [S4](#s4)

There is no GAAP “current diluted share count.” The latest actual basic count was 10,813.1 million shares on October 21, 2026. Adding the third-quarter treasury-stock-method dilution of 132 million produces a **10,945.1 million current diluted proxy (D)**. Amazon separately reported approximately 11.0 billion outstanding shares plus stock awards; that is the more conservative dilution sensitivity for valuation, though it includes unvested awards and estimated forfeitures. [S2](#s2)

## Financial baseline and earnings quality

Revenue advanced from $574.8 billion in 2023 to $716.9 billion in 2025 and $797.5 billion in the twelve months ended September 30, 2026. Reported operating income reached $104.4 billion TTM, but reported net income of $134.8 billion materially overstates recurring operating earnings because it includes large unrealized and reclassification gains on private-company investments. [S1](#s1) [S2](#s2) [S3](#s3)

### Reinvestment definitions

The baseline distinguishes:

- **Gross capex:** cash purchases of property and equipment.
- **Net cash capex:** gross purchases less property-and-equipment incentive proceeds. This is Amazon’s cash-flow convention, not accounting depreciation capex.
- **Working-capital investment:** the negative of the cash-flow-statement changes in inventory, receivables, accounts payable, accrued expenses, and unearned revenue. Positive means a cash use. “Other assets” is excluded because it contains more than operating working capital.
- **Other reinvestment:** Amazon’s combined cash-flow line for acquisitions, nonmarketable securities, and other investments. The filing does not permit clean separation of acquisitions from strategic investments for every period.
- **D&A:** Amazon’s cash-flow-statement add-back, which includes depreciation and amortization associated with property, equipment, capitalized content, leases, and other assets; it is broader than depreciation on physical assets alone.
- **SBC:** accounting expense, not cash paid in the period. It remains an economic cost because it transfers value to employees through dilution.

Capitalized software was not significant at year-end 2025. Technology and infrastructure expenditure, including much product development, is generally expensed. Digital video and music assets are material—$22.5 billion capitalized at September 30, 2026—but Amazon does not separately disclose the related cash investment. Consequently, neither capex nor the “other reinvestment” line is a complete measure of all internally created long-lived content and technology. [S1](#s1) [S2](#s2)

### One-offs and normalization

Material items include:

- Amazon recorded a $2.5 billion FTC-related settlement charge in Q3 2025. It also reported $2.7 billion of full-year 2025 severance and $1.3 billion of asset impairments. These figures overlap with expense categories and should not simply be added together.
- Q4 2025 contained approximately $2.4 billion of combined legal/regulatory, severance, and impairment charges. This quarter remains inside the September 2026 TTM period.
- The 2025 change that shortened the useful life of certain servers from six to five years increased 2025 depreciation by $1.4 billion and reduced net income by $1.0 billion. This is not treated as a one-off: the revision reflects faster technological obsolescence.
- TTM other income was **$69.536 billion (D)**, calculated as 2025 other income of $15.229 billion, less 9M 2025 other income of $14.052 billion, plus 9M 2026 other income of $68.359 billion. It principally reflects marks and accounting reclassifications involving Anthropic and other private-company securities, rather than cash operating earnings. [S1](#s1) [S2](#s2)

A deliberately simple normalization gives:

1. Reported TTM pretax income: **$174.165 billion (D)**.
2. Remove TTM other income: **$(69.536) billion (D/J)**.
3. Add back the Q4 2025 operating charges: **$2.400 billion (J)**.
4. Normalized pretax income: **$107.029 billion (D/J)**.
5. Apply the reported TTM effective tax rate of 22.3265% and include the reported equity-method loss.
6. Indicative normalized net income: **$82.632 billion (D/J)**.
7. Indicative normalized operating income: **$106.766 billion (D/J)**.

This is an analytical bridge, not company guidance. The tax rate is particularly uncertain because investment gains generated discrete tax effects, while restructuring, impairment, and litigation costs may recur. The normalized figure should not be treated as a forecast.

### Cash conversion

TTM operating cash flow was $168.3 billion, but net cash capex was $210.7 billion, producing Amazon’s reported free-cash-flow measure of **negative $42.4 billion**. The reversal from positive free cash flow is primarily infrastructure investment rather than a working-capital collapse: gross capex reached $215.2 billion TTM, while the defined working-capital investment was $14.7 billion. Amazon expected approximately $220 billion of 2026 cash capex and said 2027 would be meaningfully higher. [S2](#s2) [S3](#s3)

AWS represented roughly 75% of segment property-and-equipment additions during the first nine months of 2026. That spending is not itself a moat or evidence of adequate returns; utilization, price realization, useful lives, power availability, and incremental operating cash flow will determine its economics. [S2](#s2)

## Balance sheet, debt, investments and commitments

At September 30, 2026:

- Cash and marketable securities: **$114.226 billion (S)**.
- Face amount of debt, including the current portion: **$180.887 billion (S)**.
- Finance-lease present value: **$14.495 billion (S)**.
- Financing obligations excluding future interest: approximately **$9.726 billion (D)**.
- Net financial debt-like obligations before operating leases: **$90.882 billion (D)**.
- Operating-lease present value: **$100.288 billion (S)**.
- Net debt-like obligations including operating leases: **$191.170 billion (D)**. [S2](#s2)

Amazon had $6.827 billion of debt classified current. Its outstanding notes span maturities from 2027 through 2076, and its $17.5 billion term loan matures in September 2029. The weighted-average remaining life of the note portfolio was 13.9 years. [S2](#s2)

The filing’s contractual debt schedule includes both principal and interest, so it must not be confused with the $180.887 billion face amount:

| Contractual debt payments | Amount |
|---|---:|
| Q4 2026 | $1,413 S |
| 2027 | 16,566 S |
| 2028 | 19,567 S |
| 2029 | 39,185 S |
| 2030 | 12,489 S |
| Thereafter | 205,034 S |
| Total principal plus interest | **$294,254 S** |

Additional exposures are large:

- Uncommenced lease commitments: $164.922 billion.
- Property-and-equipment commitments: $159.640 billion.
- Unconditional purchase obligations: $94.759 billion.
- Aggregate contractual commitments disclosed by Amazon: $883.581 billion.
- A secured supplier-financing facility could provide up to $80 billion during 2027 through Q3 2028. This was financing capacity, not outstanding debt at September 2026. [S2](#s2)

These commitments do not all belong in net debt: several correspond to future capacity and future operating inputs. They do show that headline cash and current debt understate the capital already contemplated by the infrastructure plan.

### Private-company investments

Amazon’s balance sheet contained unusually large, illiquid investments:

- Private-company equity securities, principally Anthropic and OpenAI: approximately $143.7 billion carrying value.
- Convertible notes: approximately $146.2 billion fair value.
- Warrants: approximately $4.3 billion.
- Anthropic preferred stock alone: approximately $92.5 billion.
- Accumulated unrealized gains on convertible notes in other comprehensive income: approximately $140.3 billion. [S2](#s2)

These assets should be valued separately in later stages. Their accounting marks are Level 3 estimates, are concentrated, may be subject to conversion and transfer restrictions, and could create taxes on realization. They should not be deducted from debt dollar-for-dollar as if they were Treasury bills.

The commercial relationship is also circular: Amazon is investing in major AI developers while those developers make substantial AWS commitments. The filing discloses an existing $38 billion OpenAI relationship expanded by another $100 billion over eight years and an additional Anthropic commitment exceeding $100 billion over ten years. The economic value depends on actual usage, customer credit, pricing, infrastructure costs, and whether purchases remain attractive without Amazon’s financing. [S2](#s2)

## How the business earns money

Amazon reports three operating segments but seven revenue groups.

### Revenue engines

| Revenue group | TTM revenue | 9M 2026 growth | Economics and principal driver |
|---|---:|---:|---|
| Online stores | $286,144 D | 9.1% D | Predominantly first-party merchandise recognized gross. Price, units, mix, returns, product cost, and fulfillment/shipping cost drive profit. |
| Physical stores | 23,144 D | 3.5% D | Grocery and other store sales; price, traffic, basket size, spoilage, occupancy and labor matter. |
| Third-party seller services | 187,666 D | 13.0% D | Commissions, fixed/per-unit charges, fulfillment and shipping fees, and related services; recognized largely as service revenue rather than seller GMV. |
| Advertising services | 78,006 D | 19.8% D | Sponsored, display and video advertising sold to sellers, vendors, publishers and other advertisers. Traffic, impressions, auction bids, ad load and conversion drive revenue. |
| Subscription services | 54,285 D | 12.8% D | Prime and digital-media subscriptions. Membership, retention, price and bundle usage drive revenue. |
| AWS | 161,382 D | 35.1% D | Usage and contractual sales of compute, storage, databases, analytics, AI and other services. Usage, capacity, contract pricing and service mix drive revenue. |
| Other | 6,828 D | 21.1% D | Shipping services, healthcare, licensing, co-branded cards and miscellaneous activities. |

The filing says consolidated growth was driven by unit sales, third-party seller, advertising and subscription activity, and higher AWS usage, partially offset by price concessions embedded in long-term contracts. Amazon does not disclose product units, average selling prices, gross merchandise value, seller take rate, Prime member count/churn, ad clicks/prices, AWS compute units, customer acquisition costs, or profit by revenue group. [S1](#s1) [S2](#s2)

Consequently:

- Segment margins are the closest available measure of unit economics.
- North America’s TTM operating margin was 8.2%, International’s 3.3%, and AWS’s 37.8% (all D).
- The retail margins include advertising and seller services, so they do not show the profitability of first-party retail by itself.
- AWS margin does not disclose returns on the accelerating capital base, and current depreciation may lag cash capex during construction and ramp-up.
- Comparing third-party service revenue with retail GMV is invalid because Amazon recognizes the service fee rather than the seller’s gross transaction value.

### Segment mechanics

**North America** contains consumer-facing online and physical retail activity in North America, including first-party merchandise, third-party services, advertising and subscriptions. It benefits from denser fulfillment routes and the mix shift toward fee and advertising revenue, but carries inventory, fulfillment, delivery, content and technology costs.

**International** contains comparable consumer businesses outside North America. Its revenue is exposed to currencies, tariffs, local retail regulation, country-specific ownership rules and lower route density. It became profitable in 2024 and increased profit in 2025–TTM, but remains materially below North America’s margin.

**AWS** provides technology infrastructure to startups, enterprises, governments, educational institutions and other organizations. Customers buy on-demand capacity and enter longer-term commitments. Remaining performance obligations were $578 billion at September 30, 2026, with a weighted-average recognition period of 6.1 years, but actual recognition can depend on usage and performance. [S1](#s1) [S2](#s2)

Amazon allocates operating costs to the three segments; there is no reported unallocated corporate-loss line. That improves reconciliation but does not make all allocations economically neutral.

## Industry position

### Commerce

The U.S. Census Bureau estimated seasonally adjusted U.S. retail e-commerce sales of $347.3 billion in Q3 2026, up 10.4% year over year, representing 17.9% of total retail sales. Total retail grew 5.6%. This demonstrates that online commerce continued gaining share, but it does not establish Amazon’s market share: Amazon does not disclose GMV, its segment revenue includes services, and its geographic scope is broader than the Census series. [S5](#s5)

Amazon identifies competition from physical, e-commerce and omnichannel retailers; publishers and content distributors; search, social and AI-based product discovery; advertising platforms; logistics providers; enterprise technology companies; and companies able to develop their own products or technology. It identifies selection, price, convenience, fulfillment speed, service quality, reliability and customers’ willingness to change business practices as important competitive factors. [S1](#s1)

### Cloud

The UK Competition and Markets Authority found AWS and Microsoft to possess significant market power in UK cloud infrastructure. Its investigation identified egress fees, technical interoperability and committed-spend discounts as impediments to switching and multicloud use. Earlier CMA findings put the UK market at approximately £9 billion in 2023, growing more than 30% annually, with AWS and Microsoft each holding up to 40%. These are UK findings and should not be extrapolated mechanically to global market share. [S6](#s6)

The European Commission’s June 2026 preliminary position similarly described AWS as the largest and Microsoft Azure as the second-largest EU cloud provider, citing entrenched user bases, switching costs, ecosystems and AI partnerships as potential gatekeeper characteristics. The finding was preliminary rather than a final designation. [S7](#s7)

### Advertising

IAB/PwC measured U.S. internet advertising revenue at $294.6 billion in 2025, up 13.9%, and U.S. commerce-media advertising at $63.4 billion, up 18%. Amazon’s $68.6 billion 2025 advertising revenue was global and differently defined, so comparing the two does not yield a valid market share. It does show that commerce media is an economically material, still-growing category. [S1](#s1) [S8](#s8)

## Customers, suppliers and concentration

Amazon serves consumers, independent sellers, advertisers, developers, enterprises, public-sector bodies, educational institutions, content creators and publishers. No customer-concentration figure is disclosed. In particular, Amazon does not disclose AWS revenue or backlog by customer, despite the size of the OpenAI and Anthropic agreements. [S1](#s1) [S2](#s2)

No single vendor supplied 10% or more of Amazon’s 2025 purchases. Nevertheless, there are several qualitative concentrations:

- Sellers based in China represent a significant portion of third-party services and advertising revenue.
- China-based suppliers provide significant components and finished products.
- Amazon relies on a limited number of major shipping companies in addition to its own logistics network.
- AWS expansion depends on chips, networking equipment, electrical equipment, land, power, construction and data-center supply chains.
- Labor availability, wage rates, unionization and workplace regulation affect fulfillment and delivery costs. [S1](#s1) [S2](#s2)

The absence of a 10% vendor does not remove bottleneck risk where individual components, power connections or logistics lanes are difficult to substitute quickly.

## Management, incentives and capital allocation

Andy Jassy has been CEO since July 2021 after leading AWS. Matt Garman leads AWS, Doug Herrington leads Worldwide Amazon Stores, and Brian Olsavsky remains CFO. This gives the executive team long operating histories inside the company. [S1](#s1)

Governance has several shareholder-aligned features: one share/one vote, annual director elections, a lead independent director and independent board committees. Counterweights are Bezos’s 8.8% holding and role as non-independent executive chair. [S4](#s4)

Executive equity is predominantly time-vested rather than tied to formulaic annual targets. Jassy received no new stock award in 2025; his 2021 award was intended to represent most of his long-term compensation over several years. Time vesting promotes retention and long horizons but provides less explicit return-on-capital discipline than performance-based vesting. [S4](#s4)

Capital allocation is now the central management issue. During the first nine months of 2026 Amazon spent $172.2 billion on gross capex and $63.8 billion on acquisitions, nonmarketable investments and other items, while issuing substantial debt. It also agreed to acquire Globalstar in a transaction valued at approximately $10.9 billion including assumed debt, subject to approvals and milestones. These actions may create capacity and strategic options, but their returns are not yet observable in the financial statements. [S2](#s2)

## Litigation and regulation

Material exposures include:

- U.S. federal and state antitrust proceedings concerning pricing policies, Featured Offer practices, seller data, advertising, Prime and Amazon’s own products. Plaintiffs seek monetary, treble and potentially structural or behavioral relief.
- An August 2026 FTC and state action concerning advertising-auction reserve-price practices, seeking penalties, restitution, disgorgement and injunctions.
- Xockets patent and International Trade Commission proceedings that seek restrictions affecting AWS technology.
- EU Digital Markets Act obligations already affecting Amazon Marketplace and Advertising, plus the preliminary AWS gatekeeper assessment.
- UK scrutiny of cloud switching, interoperability, egress fees and committed-spend discounts.
- Labor, data-protection, content, AI copyright, product-liability, tariff and country-specific foreign-ownership rules. [S1](#s1) [S2](#s2) [S6](#s6) [S7](#s7)

The filings say outcomes cannot be predicted. The most valuation-relevant remedies would be those that change marketplace self-preferencing, seller fee practices, ad auctions, customer-data use, Prime bundling, cloud contract discounts, interoperability or the ability to combine services.

## What is and is not a moat

The evidence supports barriers in cloud switching, retail fulfillment density, Amazon’s multi-sided marketplace and Prime relationship. It does **not** by itself support treating the cash balance, high capex, a large market, current market share, good products, or experimental businesses such as satellite communications, healthcare and autonomous vehicles as moats.

There is no separately demonstrated legal monopoly or exclusive patent position protecting a material share of present earnings. Regulatory status is currently more a constraint than a protective moat.

## Source register

<a id="s1"></a>**S1 — Amazon.com, Inc.** [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), accession 0001018724-26-000004, filed February 6, 2026. Locations: cover p.1; Business and Competition pp.3–4; market information p.19; MD&A pp.24–27; financial statements pp.36–37; significant 2025 items p.41; other income p.44; software policy p.47; property/equipment, acquisitions, intangibles and debt pp.54–60; segments and revenue groups pp.67–69. Retrieved November 24, 2026.

<a id="s2"></a>**S2 — Amazon.com, Inc.** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), accession 0001018724-26-000040, filed October 30, 2026. Locations: cover p.1; cash flows and operations pp.3–7; content assets, performance obligations and investments pp.9–12; leases, commitments, contingencies and debt pp.14–19; stock compensation p.20; segments and revenue groups pp.23–26; MD&A pp.28–36. Retrieved November 24, 2026.

<a id="s3"></a>**S3 — Amazon.com, Inc. Investor Relations.** [“Amazon.com Announces Third Quarter Results”](https://ir.aboutamazon.com/news-release/news-release-details/2026/Amazon-com-Announces-Third-Quarter-Results/), October 29, 2026, consolidated and segment supplemental tables. Retrieved November 24, 2026.

<a id="s4"></a>**S4 — Amazon.com, Inc.** [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1018724/000110465926041026/tm261382-1_def14a.htm), accession 0001104659-26-041026, filed April 9, 2026. Locations: governance overview; beneficial ownership table as of February 24, 2026; executive compensation discussion and tables, approximately pp.45–55. Retrieved November 24, 2026.

<a id="s5"></a>**S5 — U.S. Census Bureau.** [“Quarterly Retail E-Commerce Sales”](https://www.census.gov/retail/eCommerce.html), Q3 2026 release and Table 1, released November 19, 2026. Retrieved November 24, 2026.

<a id="s6"></a>**S6 — UK Competition and Markets Authority.** [“Cloud services market investigation”](https://www.gov.uk/cma-cases/cloud-services-market-investigation), final decision and case documents, July 31–August 1, 2025; and [“CMA independent inquiry group publishes provisional findings in cloud services market investigation”](https://www.gov.uk/government/news/cma-independent-inquiry-group-publishes-provisional-findings-in-cloud-services-market-investigation), January 28, 2025. Relevant locations: final findings on market power, egress, interoperability and committed-spend discounts; provisional market-size, growth and share estimates. Retrieved November 24, 2026.

<a id="s7"></a>**S7 — European Commission.** [“Commission reaches preliminary position that Amazon’s and Microsoft’s market-leading cloud services should be designated under the DMA”](https://digital-markets-act.ec.europa.eu/commission-reaches-preliminary-position-amazons-and-microsofts-market-leading-cloud-services-should-be-designated-under-dma-2026-06-25_en), June 25, 2026. Retrieved November 24, 2026.

<a id="s8"></a>**S8 — Interactive Advertising Bureau/PwC.** [“Internet Advertising Revenue Report: Full Year 2025”](https://www.iab.com/wp-content/uploads/2026/04/IAB_PwC_Internet_Ad_Revenue_Report_Full_Year_2025_April_2026.pdf), April 2026, pp.10, 19 and 27. Retrieved November 24, 2026.

# Concluding findings

## Baseline

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Period end | Sep. 30, 2026 | Dec. 31, 2025 | Dec. 31, 2024 | Dec. 31, 2023 |
| Revenue | $797,455 S/D | $716,924 S | $637,959 S | $574,785 S |
| Operating income | 104,366 S/D | 79,975 S | 68,593 S | 36,852 S |
| Normalized operating income | 106,766 D/J | Not calculated | Not calculated | Not calculated |
| Net income | 134,779 S/D | 77,670 S | 59,248 S | 30,425 S |
| Indicative normalized net income | 82,632 D/J | Not calculated | Not calculated | Not calculated |
| D&A | 79,353 S/D | 65,756 S | 52,795 S | 48,663 S |
| Gross capex | 215,192 S/D | 131,819 S | 82,999 S | 52,729 S |
| Net cash capex | 210,657 D | 128,320 D | 77,658 D | 48,133 D |
| Working-capital investment: positive = cash use | 14,652 D | 4,337 D | 1,058 D | (724) D |
| Stock-based compensation | 19,873 S/D | 19,467 S | 22,011 S | 24,023 S |
| Acquisitions, nonmarketable securities and other reinvestment | 65,156 S/D | 3,841 S | 7,082 S | 5,839 S |
| Operating cash flow | 168,300 S | 139,514 S | 115,877 S | 84,946 S |
| Net cash capex free cash flow | (42,357) D | 11,194 D | 38,219 D | 36,813 D |
| Diluted shares | 10,945 current proxy D; 11,000 all-awards sensitivity S | 10,827 weighted average S | 10,721 weighted average S | 10,492 weighted average S |

## Segments

| Segment | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| North America | First-party online and physical merchandise plus third-party seller fees, fulfillment/shipping, advertising and subscriptions in North America | $426,305 S | $387,497 S | $29,619 S |
| International | Comparable consumer, seller, advertising and subscription services outside North America | 161,894 S | 142,906 S | 4,750 S |
| AWS | On-demand and committed compute, storage, database, analytics, AI and other infrastructure services | 128,725 S | 107,556 S | 45,606 S |
| Unallocated costs | None reported; Amazon allocates operating costs to its three segments | — | — | $0 D |
| Consolidated | Segment total | **$716,924 S** | **$637,959 S** | **$79,975 S** |

## Moats

All classifications in this table are judgments based on the cited evidence.

| Item | Segment (or whole company) | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Installed cloud architectures and switching costs | AWS | Customer captivity | Protects retention, workload expansion and current high segment margins | Data gravity, application dependencies, retraining, migration risk, committed-spend agreements and a broad integrated service ecosystem; CMA and EC evidence supports the existence of switching barriers | Standardized portability materially lowers migration cost; regulators prohibit material lock-in; abstraction layers or rivals make underlying cloud interchangeable | Structural, subject to regulatory erosion |
| Utilized infrastructure scale | AWS | Cost and scale | Can spread custom chips, networks, software and data-center operating costs over a large workload base | Large, interconnected capacity, procurement and engineering systems are difficult to reproduce economically at subscale | Capacity remains underutilized; power/chip scarcity favors rivals; rapid obsolescence or price competition prevents adequate returns | Outcome-dependent |
| Fulfillment and delivery density | North America and International | Cost and scale | Supports faster delivery, broad selection and lower per-package handling/last-mile cost where route density is high | Coordinated inventory placement, fulfillment centers, sortation, delivery capacity, sellers and traffic | Volume density falls; competitors replicate local coverage; labor/regulatory costs offset density advantages; service deteriorates | Structural in dense core markets |
| Prime relationship and bundle | Consumer businesses | Customer captivity | Encourages repeat purchasing and supports subscription revenue and ecosystem use | A combined delivery, content, shopping and service relationship that is inconvenient to recreate piecemeal | Churn rises, bundle value declines, cancellation remedies weaken retention, or competing bundles match the total proposition | Outcome-dependent because member and churn data are undisclosed |
| Marketplace–FBA–Prime–advertising system | Consumer businesses | Strategic position | Reinforces selection and traffic while monetizing sellers through services and advertising | Consumers attract sellers; sellers expand selection; fulfillment improves convenience; transaction traffic creates advertising demand and measurement | Antitrust remedies separate or constrain activities; sellers or consumers multi-home away; alternative discovery channels divert purchase intent | Outcome-dependent |
| Closed-loop shopping intent and attribution | Advertising | Strategic position | Supports higher-value commerce advertising and monetizes traffic without owning every item sold | First-party search, transaction and conversion data inside a large marketplace | Privacy/data-use restrictions, auction remedies, reduced marketplace traffic or off-platform AI/search discovery weakens attribution | Outcome-dependent |
| Organizational and technical know-how in large-scale retail/cloud operations | Whole company | Scarce resources and know-how | Supports reliability, rapid deployment and operation of unusually complex systems | Accumulated operating processes, engineering expertise and integration across software, physical logistics and cloud hardware | Talent loss, execution failures, commoditized tooling or competitors consistently match performance | Outcome-dependent |
| No established legal exclusivity moat | Whole company | Legal and regulatory position | None established beyond ordinary IP protection | No disclosed patent, license or regulatory franchise demonstrably protects a material share of current earnings | Not applicable; regulation presently creates risk rather than exclusivity | No moat identified |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What return will the 2026–2027 AI and infrastructure build earn? | TTM gross capex was $215.2 billion; approximately 75% of 9M segment additions were AWS; 2027 capex is expected to be meaningfully higher. Current AWS revenue and margin are strong, but cash outlay precedes depreciation and revenue. | Disclosed capacity utilization, incremental revenue and operating cash flow, depreciation trajectory, power/chip availability, customer pricing, and mature-cohort returns on invested capital |
| How firm and profitable are the OpenAI and Anthropic AWS commitments? | Amazon reported $578 billion of performance obligations and more than $238 billion of stated relationships with the two developers, while also making large investments in them. Customer concentration, minimum-use terms, price concessions and workload profitability are undisclosed. | Customer-level RPO disclosure, minimum versus usage-based obligations, contract pricing, credit protections, actual consumption, renewal behavior and gross-margin contribution |
| What are the standalone economics of first-party retail, marketplace services, advertising and Prime? | Amazon reports revenue by group but profit only for broad geographic segments; GMV, take rate, members, churn, product units and per-order fulfillment costs are missing. | Disaggregated contribution profit, GMV, seller fee/take-rate data, Prime membership and churn, ad pricing/volume, and per-order fulfillment economics |
| What portion of recent cloud demand is durable rather than capacity-constrained or financing-linked? | AWS TTM revenue grew rapidly and backlog expanded, but Amazon is both financing AI developers and supplying their infrastructure. | Workload growth outside investee customers, customer concentration, consumption after investment periods, renewal pricing and realized backlog conversion |
| What is the realizable after-tax value of the private-company securities? | Carrying values and unrealized gains are very large, concentrated and based partly on Level 3 inputs. Conversion, liquidity, tax basis and transfer restrictions are incomplete. | Public listings or cash transactions, financing rounds with equivalent terms, detailed conversion rights, tax basis, lockups, and realized sale proceeds |
| Which antitrust or digital-market remedies will materially change economics? | Cases challenge marketplace, ad-auction and Prime practices; UK and EU authorities identify cloud market power and switching barriers. Outcomes and remedies remain unresolved. | Final judgments, settlements or rules specifying damages, structural separation, data-use limits, auction changes, fee restrictions, interoperability and contract remedies |
| How much capital and loss will newer activities require? | Healthcare, satellite communications, autonomous vehicles and other initiatives are embedded in larger segments; Globalstar remains a pending transaction. Separate revenue, loss and invested capital are not disclosed. | Segment or business-level revenue, operating loss, capex, commercialization milestones, closure decisions and completed acquisition terms |
| Can operating cash flow fund the commitments without sustained balance-sheet expansion? | TTM net-capex free cash flow was negative $42.4 billion; debt rose and disclosed commitments reached $883.6 billion, though much relates to future capacity and operating inputs. | Future capex and debt issuance, supplier-financing drawdowns, lease commencements, working-capital behavior, cash taxes and cash-flow conversion as new capacity ramps |