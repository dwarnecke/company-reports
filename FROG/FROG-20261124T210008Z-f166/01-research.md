# JFrog Ltd. (NASDAQ: FROG) — research stage

**Valuation date:** November 24, 2026, read from the shell in America/Chicago.  
**Financial period:** TTM ended September 30, 2026.  
**Currency:** USD millions unless stated otherwise.  
**Status labels:** **S** = sourced; **D** = derived from sourced inputs; **J** = judgment.

No valuation or forecast is made at this stage.

## Identity and security

JFrog Ltd. is an Israeli company incorporated in 2008. FROG represents one class of ordinary shares, NIS 0.01 par value, listed on the Nasdaq Global Select Market. There is no dual-class structure disclosed. [JFrog Ltd., Form 10-Q for September 30, 2026, cover and Note 1, pp. 1 and 9, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm).

The latest basic count is **124.623 million ordinary shares outstanding on October 30, 2026 (S)**. The latest reported diluted count is **129.461 million weighted-average shares in Q3 2026 (S)**. A point-in-time fully diluted count is not published. Adding the October basic count to disclosed outstanding options, RSUs, acquisition shares and Q3 ESPP rights gives a deliberately conservative **133.729 million gross award-inclusive upper bound before treasury-stock treatment (D)**. This upper bound is 7.31% above basic and overstates dilution because it ignores option exercise proceeds and potential forfeitures. [Q3 2026 10-Q, cover and Notes 11 and 14, pp. 18–20, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm).

The valuation model should therefore use **129.461 million as the current reported diluted anchor**, then explicitly model future SBC rather than treating 133.729 million as an exact share count.

## Financial baseline and quality of earnings

TTM figures were calculated as:

> FY2025 + nine months 2026 − nine months 2025.

The reproducible PowerShell calculation is in `01-research-ttm.ps1`. It uses `[decimal]` arithmetic and first verifies the known bridge 100 + 40 − 30 = 110.

### Cash generation versus accounting profitability

TTM revenue was **$642.225 million**, GAAP operating loss **$49.351 million**, and GAAP net loss **$21.089 million (all D)**. TTM gross profit was $503.785 million, giving a **78.44% gross margin (D)**. Revenue growth and gross-margin improvement are real, but GAAP profitability is still materially affected by equity compensation.

TTM cash from operations was **$215.421 million** and capex $8.040 million, producing **$207.381 million of reported free cash flow (D)**. That figure is not a steady-state earnings measure:

- The defined core working-capital release was **$89.240 million (D)**, predominantly deferred-revenue growth. Negative “investment” in the tables means customers funded the business through advance billing.
- Gross capitalized sales commissions and related contract-acquisition costs were **$58.368 million (D)**. These costs are already cash outflows inside operating cash flow, not capex.
- The company generally invoices minimum commitments upfront while recognizing most subscription revenue over time. Therefore bookings and billing cadence can move cash well ahead of GAAP revenue.

The calculation defines core working-capital investment as the negative of cash-flow changes in accounts receivable, prepaid and other operating assets, accounts payable, accrued and other liabilities, and deferred revenue. It excludes deferred contract-acquisition costs and lease liabilities so those can be evaluated separately. [JFrog 2025 Form 10-K, consolidated statements of cash flows p. 74 and Notes 2–3 pp. 76–83; Q3 2026 10-Q, statement of cash flows p. 8 and MD&A pp. 32–33; retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), [Q3 filing](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm).

### Normalization items

The company’s own non-GAAP policy removes SBC, acquisition-related expenses and acquired-intangible amortization. On that basis, TTM operating income is:

> GAAP operating loss $(49.351)  
> + SBC $161.940  
> + acquisition costs $5.981  
> + acquired-intangible amortization $17.040  
> − acquisition-related refundable R&D credit $3.612  
> = **company-adjusted operating income $131.998 million (D)**.

This is a useful operating-cost bridge, not economic profit:

- **SBC is recurring and economically material.** It was $161.940 million, or **25.22% of TTM revenue**, versus 29.5%, 30.6% and 27.2% in FY2025, FY2024 and FY2023. Unrecognized SBC was another **$351.9 million**, expected over 2.5 years, plus $6.9 million of acquisition holdback expense over 0.8 years. SBC should be represented through either expense or dilution, not ignored.
- Acquired-intangible amortization is non-cash in the current period, but it reflects capital previously spent on acquisitions.
- Acquisition costs may recur if acquisitions remain part of the strategy.
- The 2026 Israeli refundable R&D-credit regime reduced nine-month R&D expense by $6.3 million. The company classified $3.612 million as acquisition-related and reverses that amount in its non-GAAP bridge. The continuing amount and eligibility are not yet established.
- There were no legal-settlement adjustments in 2023–TTM; older settlements are not relevant to current normalization.

JFrog reported non-GAAP operating income of $92.060 million, $63.344 million and $39.006 million for FY2025–FY2023, compared with GAAP operating losses of $91.853 million, $91.098 million and $75.548 million. [JFrog 2026 proxy statement, Appendix A, pp. A-1–A-2, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526145562/frog-frog_definitive_proxy-2.pdf).

### Acquisitions and other reinvestment

JFrog paid **$156.714 million net cash** for business combinations in 2024, principally Qwak. Qwak’s total fair-value consideration was $177.481 million, including $163.686 million cash and $13.420 million of shares. Identified acquired intangibles were $52.636 million—$48.662 million developed technology and $3.974 million customer relationships—and goodwill was $123.557 million. There were no acquisition cash payments in FY2025 or the TTM period. [JFrog 2025 10-K, Note 8, pp. 88–90, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm).

Qualifying product and internal software capitalization was described as immaterial in every period presented; R&D is otherwise expensed as incurred. Consequently, reported capex understates total growth investment only to the extent that expensed R&D and capitalized sales commissions are investments, not because material software development is hidden on the balance sheet. [JFrog 2025 10-K, Note 2, “Capitalized Software Costs” and “Research and Development,” pp. 77–81, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm).

## Balance sheet, debt and commitments

At September 30, 2026, JFrog held **$75.187 million cash and $805.701 million short-term investments**, or **$880.888 million total liquidity (S)**. No interest-bearing borrowing is presented on the balance sheet and there is no debt-maturity schedule; interest-bearing debt is therefore **inferred to be $0 (D)** and net cash/investments $880.888 million. [Q3 2026 10-Q, balance sheet p. 3 and Notes 4, 9–10, pp. 12–17, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm).

That does not mean there are no fixed commitments:

- Operating lease liabilities were **$112.014 million**, with undiscounted payments of $137.212 million: $1.928 million in the remainder of 2026, $15.121 million in 2027, $17.492 million in 2028, $16.059 million in 2029, $16.066 million in 2030 and $70.546 million thereafter.
- Non-cancellable purchase obligations, mainly cloud hosting, software and services, were **$245.044 million**: $8.016 million in the remainder of 2026, $65.052 million in 2027, $55.042 million in 2028, $56.485 million in 2029 and $60.449 million in 2030.
- The board authorized a $300 million share-repurchase program. Only $2.0 million had been used by September 30, leaving $298.0 million available. The authorization has no expiration but is discretionary.

These purchase commitments make cloud suppliers an important margin and capacity dependency despite the absence of debt.

## How the business works

JFrog reports **one operating and reportable segment**. The CEO is the chief operating decision maker and evaluates consolidated revenue and net loss; product-level revenue, gross profit and operating income are not disclosed. [JFrog 2025 10-K, Note 17, p. 99, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm).

### Products

Artifactory is the platform core and repository/system of record for software packages, containers, binaries and AI models. It supports major package technologies and can run in public-cloud, multi-cloud, private-cloud, on-premise and hybrid environments.

Products surrounding Artifactory include:

- **Curation and AI Catalog:** controls which external packages and models may enter an organization. JFrog says its catalog covers more than four million unique open-source packages and associated metadata.
- **Xray:** scans packages and Artifactory metadata for vulnerabilities, policy and open-source-license issues.
- **Advanced Security:** optional deeper scanning covering source code, infrastructure-as-code, containers, secrets, contextual analysis and remediation.
- **Runtime Security:** production-environment monitoring, sold as an add-on to Advanced Security.
- **Distribution and Access Federation:** controlled distribution across sites and edge locations.
- **JFrog ML:** model build, test and deployment workflows.
- **Connect:** device and IoT update management.
- **AppTrust/DevGovOps and related governance capabilities:** evidence, release and application-risk governance.

Paid tiers progress from Pro and Pro X to Enterprise X and Enterprise Plus. Artifactory is present throughout; Enterprise Plus adds the widest distribution, federation and platform functions, while security, MLOps, governance and IoT capabilities may be add-ons. [JFrog 2025 10-K, Item 1, “The JFrog Platform” and “Subscription Tiers,” pp. 6–12, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm).

### Customers and revenue mechanics

Customers are development, security, operations, AI/ML and governance teams. JFrog uses a bottom-up free/open-source and trial funnel alongside direct enterprise selling and cloud marketplaces.

All reported revenue is subscription-related:

- For self-managed subscriptions, proprietary license revenue is generally recognized upfront, while support and upgrades are recognized over the contract.
- SaaS minimum commitments are recognized ratably over each commitment period; excess usage is recognized in the corresponding period.
- Customer contracts may be monthly, annual or multi-year. Customers have no obligation to renew after their term.

The economic drivers are new customers, expanded workloads and users, movement to higher subscription tiers, add-on adoption, minimum commitments and cloud overage usage. JFrog does **not** disclose a price-versus-volume bridge, workload units, customer acquisition cost, product ARR, product gross margins or cohort contribution margins.

Current evidence of those drivers is:

- SaaS was 57% of Q3 2026 revenue and 54% of nine-month revenue, versus 46% and 45% a year earlier.
- Enterprise Plus represented 61% of Q3 and 59% of nine-month revenue, versus 56% and 55%.
- Q3 cloud revenue grew 60% to $101.5 million; total revenue grew 31%.
- Four-quarter average net-dollar retention was 124%, versus 118% a year earlier.
- Customers above $100,000 ARR rose to 1,357 from 1,121; customers above $1 million ARR rose to 112 from 71.
- $96.3 million of the $110.4 million nine-month revenue increase came from existing customers—**87.24% of the increase (D)**.
- Remaining performance obligations were $812.4 million, up 60%, with 60% expected to be recognized within twelve months. Excess SaaS usage above commitments is excluded from RPO.

These are company growth metrics, not an industry growth rate. NDR is also a four-quarter average and combines upsell, contraction and churn, so it can lag changes in current behavior. [JFrog Q3 2026 earnings release, “Financial Highlights,” “Recent Business & Product Highlights” and “Operating Metrics,” November 5, 2026, retrieved 2026-11-24](https://investors.jfrog.com/news/news-details/2026/JFrog-Announces-Third-Quarter-2026-Results/default.aspx); [Q3 2026 10-Q, MD&A pp. 23–31 and Note 3 p. 11, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm).

JFrog had approximately 6,600 customers at December 31, 2025 after revising its methodology to consolidate certain related entities. Dividing FY2025 revenue by that year-end count gives **$80,600 per customer (D)**, but this is not reliable unit economics: it mixes small users with large enterprises, a flow with a point-in-time count, and the count methodology changed. No disclosed data establish gross profit, support cost, CAC or lifetime value per customer. Gross capitalized commissions and the 78.44% TTM gross margin are the closest usable economic inputs. [JFrog 2025 10-K, Item 1 p. 11 and MD&A pp. 54–55, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm).

### Customers, geography and concentration

At year-end 2025, JFrog reported adoption by approximately 83% of Fortune 100 companies and 31% of the Forbes Global 2000. The ten largest customers accounted for only 9% of revenue, no individual customer accounted for 10%, and 40% of revenue came from outside the United States. The Fortune and Forbes measures indicate enterprise penetration but do not establish wallet share or product breadth. [JFrog 2025 10-K, Item 1 p. 11, MD&A p. 54 and Note 2 p. 75, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm).

### Suppliers and partners

JFrog outsources substantially all SaaS infrastructure to public-cloud providers selected by customers, principally AWS, Azure and Google Cloud. Those providers are simultaneously partners, marketplace channels, suppliers and competitors. Public-cloud outages, price increases, capacity limits or competing bundled products could affect availability, gross margin and customer acquisition. This is reinforced by the $245.0 million of contractual purchase obligations. [JFrog 2025 10-K, Item 1A, “Strategic Relationships” and “Third-Party Hosting,” pp. 27–28, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm).

## Industry and competitive position

JFrog participates in overlapping software-package management, DevOps, software-supply-chain security, application governance and MLOps/AI-asset management markets. These are not a single consistently defined industry.

The filing identifies four principal competitive groups:

- internally developed tools;
- package and DevOps platforms including GitHub, GitLab, Cloudsmith and Sonatype;
- AWS, Azure/Azure DevOps and Google Cloud;
- security specialists such as Aqua, Snyk, Checkmarx, Sonatype and Synopsys/Black Duck.

Several competitors have more resources, broader installed bases and the ability to bundle repository, development, cloud and security functions. Open-source alternatives also limit intellectual-property protection and pricing. [JFrog 2025 10-K, Item 1 “Competition,” pp. 15–16 and Item 1A pp. 25–27, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm).

The 10-K does not provide an auditable industry TAM or CAGR. JFrog’s current investor materials characterize the opportunity as exceeding $40 billion, but the archived web presentation does not provide a reproducible category build or explain overlap among DevOps, security, governance and MLOps budgets. I therefore classify the TAM as a **management estimate/J**, not a valuation input. [JFrog Q3 2026 Investor Presentation archive, “market opportunity” presentation, November 5, 2026, retrieved 2026-11-24](https://investors.jfrog.com/events-and-presentations/presentations/2026/default.aspx).

JFrog’s 29% nine-month revenue growth, 60% Q3 cloud growth and 124% NDR demonstrate current company momentum but do not establish industry growth or market share.

## Management and governance

The company is founder-led:

- Shlomi Ben Haim is co-founder, CEO and board chair.
- Yoav Landman is co-founder, CTO and a director.
- Eduard Grabscheid is CFO.
- Tali Notman is chief revenue officer.

As of March 13, 2026, Ben Haim beneficially owned 3.5%, Landman 4.7%, and all directors and executive officers together 11.8%. The founders have meaningful economic exposure but do not control the vote. Combining CEO and chair roles creates a governance concentration, partly offset by Nasdaq board-independence requirements and Israeli-law shareholder votes on CEO/CTO compensation.

The 2025 annual incentive used net-new ARR and operating margin and paid 147.2% of target. The 2025 PSU design used a binary one-year relative-TSR test; management subsequently lengthened 2026 RSU vesting after shareholder feedback. The incentives reward growth and operating efficiency, but the short 2025 PSU measurement and high ongoing SBC weaken the claim of fully long-term alignment. [JFrog 2026 proxy statement, governance pp. 16–28, compensation pp. 40–63 and ownership p. 77, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526145562/frog-frog_definitive_proxy-2.pdf).

## Litigation, regulation and other cash-flow risks

- **Security/product risk:** In early 2026, JFrog issued updates for vulnerabilities in self-managed products, some of which had previously been exploited, including in hybrid customer environments. Because JFrog seeks to be a trusted artifact system of record, another serious incident could affect renewals, support costs, liability and the customer-captivity moat. [Q3 2026 10-Q, Item 1A, “A real or perceived defect, security vulnerability…” pp. 46–48, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm).
- **Litigation:** Management was not aware of proceedings that, individually or collectively, were expected to have a material adverse effect as of September 30. That is management’s assessment, not a guarantee of no claims. [Q3 2026 10-Q, Note 10 and Part II Item 1, pp. 17 and 37, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm).
- **AI regulation:** EU AI Act transparency provisions became effective in August 2026; maximum penalties can reach €35 million or 7% of global turnover. Evolving AI rules may require product changes or limit models and agents used by JFrog.
- **Data regulation:** The EU Data Act may require portability functionality and contract changes. Israel’s Privacy Protection Law Amendment 13 expanded investigative and monetary-sanction powers. International data-transfer rules create additional compliance and localization costs.
- **Israeli Innovation Authority:** Prior grants were repaid, but IIA-funded know-how remains subject to transfer restrictions. Moving covered IP outside Israel can require approval and up to approximately $6 million of additional payment; core R&D is required to remain in Israel under an existing approval.
- **Israel concentration:** More than half of employees and consultants and a material portion of R&D are in Israel. Some personnel have been called for military service. Management reported no major operating interruption or material adverse effect through the filing date, but the regional risk remains.
- **Cloud commitments:** $245.0 million of non-cancellable hosting and software commitments create operating leverage in both directions and may constrain margins if consumption or pricing disappoints.

These matters are addressed in [Q3 2026 10-Q, Notes 9–10 pp. 16–17, MD&A pp. 23 and 33, and Item 1A pp. 49–70, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm).

## Moat assessment

The strongest evidence supports customer captivity around Artifactory installations and a strategic position as a neutral, hybrid package system of record. There is no established legal/regulatory moat, and a large market, cash balance, heavy R&D expenditure and high enterprise penetration are not themselves moats. Direct network effects are also unproven: one customer’s use does not obviously make the product more valuable to another.

The weaknesses matter. Customers can move to cloud or DevOps-suite bundles; the open-source edition exposes part of the technology; hyperscalers have greater scale; and the disclosed 2026 vulnerabilities show that trust can be impaired.

## Required tables

Baseline sources: Annual GAAP figures are sourced from [JFrog 2025 10-K, statements of operations and cash flows, pp. 71 and 74, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm). TTM values are derived from those figures and [JFrog Q3 2026 10-Q, statements of operations and cash flows, pp. 4 and 8, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm). Parentheses indicate losses or cash outflows; negative working-capital investment indicates a cash source.

| Baseline: Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | $642.225 D | $531.840 S | $428.488 S | $349.886 S |
| Operating income (loss) | $(49.351) D | $(91.853) S | $(91.098) S | $(75.548) S |
| Net income (loss) | $(21.089) D | $(71.819) S | $(69.236) S | $(61.256) S |
| Depreciation and amortization | $20.714 D | $24.503 S | $21.460 S | $15.303 S |
| Cash capex | $8.040 D | $3.460 S | $3.143 S | $1.982 S |
| Core working-capital investment; negative = cash source | $(89.240) D | $(57.331) D | $(45.320) D | $(38.829) D |
| Stock-based compensation | $161.940 D | $156.657 S | $131.106 S | $95.171 S |
| Acquisition cash payments, net of acquired cash | $0.000 D | $0.000 S | $156.714 S | $0.000 S |
| Acquired identifiable intangibles at fair value; included in acquisition price, not additional cash | $0.000 D | $0.000 S | $52.636 S | $0.000 S |
| Gross capitalized contract-acquisition costs, principally commissions | $58.368 D | $34.969 D | $26.484 D | $18.007 D |
| Capitalized product/internal software and R&D | Immaterial S | Immaterial S | Immaterial S | Immaterial S |
| Cash from operations, supplemental | $215.421 D | $145.729 S | $110.924 S | $74.155 S |
| Free cash flow, CFO less capex, supplemental | $207.381 D | $142.269 D | $107.781 D | $72.173 D |

| Segments: Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| JFrog Platform—single operating/reportable segment | Subscription platform built around Artifactory, with security, governance, distribution, MLOps and IoT products. Self-managed license revenue may be upfront; support and SaaS commitments are recognized over their terms, with excess SaaS usage recognized as incurred. | $531.840 S | $428.488 S | $(91.853) consolidated GAAP operating loss S; CODM segment-profit measure is $(71.819) net loss |
| Unallocated costs | None reported separately; all operations and costs are included in the single segment. | $0 | $0 | Not applicable |

| Moats: Item | Segment (or whole company) | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Embedded artifact system of record | Whole company | Customer captivity | Supports renewals, expansion and cross-selling; reduces displacement risk once repositories, permissions and CI/CD workflows depend on Artifactory | Migration requires moving critical binaries, metadata, policies, integrations and distributed workflows without interrupting releases. Evidence includes 124% NDR and high existing-customer contribution to growth | Material reliability/security failure; credible automated migration; open standards or bundled suites materially lower switching cost; declining renewals | Structural J, but vulnerable to trust failures |
| Universal hybrid and multi-cloud position | Whole company | Strategic position | Allows JFrog to serve complex enterprises that do not want repositories tied to one cloud or development suite | Broad package support, self-managed/SaaS deployment options, federation and native adjacent products create a neutral control plane | GitHub/GitLab or hyperscalers match the breadth across clouds and on-premise environments; customers accept a single-vendor bundle | Outcome-dependent J |
| Package metadata, security research and accumulated binary-management know-how | Platform security and curation | Scarce resources and know-how | Improves package identification, policy, vulnerability analysis and support for many package formats | More than four million catalogued packages, proprietary metadata/indexing, dedicated research and long operating history | Competitors reproduce the data and analysis; public databases or AI commoditize it; research quality or coverage falls behind | Time-boxed J |
| Installed-base scale and product breadth | Whole company | Cost and scale | Spreads platform engineering, integrations, support and security research across thousands of customers and enables adjacent-product cross-sell | Approximately 6,600 customers, extensive large-enterprise adoption and one common platform | Larger cloud/DevOps competitors use superior scale or bundling; hosting/support costs grow as fast as revenue; cross-sell proves weak | Outcome-dependent J |

| Open questions: Question | Evidence so far | What would settle it |
|---|---|---|
| How much security, governance and AI/MLOps revenue is genuinely incremental to Artifactory? | Enterprise Plus is 61% of Q3 revenue and management attributes NDR partly to security and cloud, but product ARR, revenue and margins are not disclosed | Consistent product ARR/revenue, attach rates, renewal rates and gross margins |
| Is the rise to 124% NDR driven by durable product adoption, price increases or temporary cloud usage? | 87.24% of nine-month revenue growth came from existing customers; SaaS revenue grew 60% in Q3. NDR combines expansion, contraction and churn and is a four-quarter average | Quarterly gross retention, churn, cohort ARR, workload/consumption units and price-versus-volume disclosure |
| Can GAAP profitability be achieved without persistent dilution? | TTM SBC was $161.9 million or 25.22% of revenue; $351.9 million remains unrecognized; outstanding shares and awards remain substantial | SBC/revenue trend, grant-date value, annual net share issuance, buybacks and a reconciled diluted-share bridge |
| What is steady-state free cash flow after normal working-capital effects? | TTM FCF was $207.4 million, but core working-capital release was $89.2 million and gross capitalized commissions were $58.4 million | Longer billings and deferred-revenue history, normalized renewal billing cadence and RPO-to-cash conversion |
| Will the 2026 self-managed product vulnerabilities impair trust or retention? | Some vulnerabilities were previously exploited in hybrid customer environments; no quantified customer or financial effect was disclosed | Incident scope, customer losses, credits or claims, support costs, post-incident retention and independent remediation evidence |
| What return is JFrog earning on Qwak and other acquired technology? | Qwak consideration was $177.5 million with $123.6 million goodwill; acquired-product revenue and profitability are undisclosed | Acquisition-specific ARR, retention, gross profit, incremental R&D and measurable cross-sell |
| What is the actual market size and JFrog’s share? | Management presents a $40B-plus opportunity, but the categories overlap and no reproducible TAM or industry growth bridge is disclosed | Category definitions, customer-spend data, independent primary datasets and consistent market-share disclosure |