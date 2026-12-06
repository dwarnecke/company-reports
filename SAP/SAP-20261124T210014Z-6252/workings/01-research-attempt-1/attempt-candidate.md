# SAP SE research baseline

**Ticker:** SAP  
**Valuation date:** 24 November 2026 [S], read from the local PowerShell clock in America/Chicago.  
**Financial cut-off:** 30 September 2026; the latest financial statement available at the valuation date is Q3 2026.  
**Currency:** euros; financial tables use € millions unless stated otherwise.

**Evidence labels:** `[S]` directly sourced; `[D]` calculated from sourced inputs; `[J]` judgment. This is a research-stage document, not a forecast or valuation.

## Findings

SAP is midway through a change in revenue composition rather than a simple growth cycle. TTM cloud revenue was €24.521bn [D], while software licenses and support were €10.744bn [D] and services €4.121bn [D]. In the first nine months of 2026, cloud grew 23% at actual currencies [S], while licenses declined 27%, support 8%, and services 4% [S]. Thus cloud growth is partly replacing high-margin on-premise revenue rather than adding wholly incremental revenue. [SAP Q3 2026 Quarterly Statement, p. 9](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm)

The business remains economically attractive: TTM gross margins were approximately 73.8% for cloud, 88.6% for licenses and support, and 24.8% for services [D]. Cash capex was only €701m [D] against €39.387bn of TTM revenue [D]. However, the broader reinvestment requirement includes €7.109bn of largely expensed R&D, €1.543bn of SBC, €1.831bn of acquisition cash outflow, and continuing implementation and partner costs [D]. Treating capex alone as reinvestment would materially overstate free cash generation.

The strongest current barrier is customer captivity around core business processes, data models, integrations, customizations, employee skills, and operational risk. That barrier is weakened—but not eliminated—by falling on-premise support revenue, a customer NPS of 9 in 2025, binding European Commission changes to SAP’s support practices, and competing cloud/composable offerings.

The most important missing operating disclosures are customer retention, net revenue retention, customer and seat counts, cloud contract economics, remaining Business Suite 7 migration volumes, and product-level AI revenue. These prevent a reliable per-customer or per-seat model at this stage.

## Security and corporate identity

SAP SE is a European company incorporated in Germany and headquartered in Walldorf. The NYSE security under ticker **SAP** is an American Depositary Share; each ADS represents one ordinary SAP SE share without nominal value [S]. The ordinary shares are also traded in Frankfurt, but the security identified by the U.S. ticker is the ADS. [SAP 2025 Form 20-F, cover and Item 9](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

At 31 December 2025, SAP had 1,228.504m issued ordinary shares, including 60.945m treasury shares [S]. Issued capital remained approximately 1,228.5m shares at 30 June 2026, with 74.3m treasury shares, implying 1,154.2m shares outstanding before dilution [D]. [SAP 2026 Half-Year Report, p. 38](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm)

The closest primary-source diluted count to the valuation date is the Q3 2026 weighted-average count of **1,157m diluted shares** and 1,150m basic shares [S]. This is the appropriate research baseline, but it is not an exact 24 November point count. SAP had repurchased 25.206m shares under its 2026 program through 30 September, spending approximately €4.2bn at an average €164.79 per share [S], while treasury shares continued to be reissued for employee awards. No primary disclosure gives the net share count after 30 September. [SAP Q3 2026 Quarterly Statement, pp. 8 and 6](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm)

## Financial baseline and calculations

TTM figures use:

> FY2025 + nine months ended September 2026 − nine months ended September 2025.

The audited fiscal-year inputs come from the [SAP 2025 Form 20-F, pp. F-5 and F-9](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm). Interim inputs come from the [SAP Q3 2026 Quarterly Statement, pp. 9 and 11](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). The quarterly figures are preliminary and unaudited [S].

| TTM line | Inputs | TTM result |
|---|---:|---:|
| Revenue | 36,800 + 29,703 − 27,116 | 39,387 [D] |
| Operating income | 9,617 + 8,313 − 7,276 | 10,654 [D] |
| Profit after tax | 7,326 + 6,424 − 5,596 | 8,154 [D] |
| Net income attributable to owners | 7,161 + 6,360 − 5,481 | 8,040 [D] |
| D&A | 1,311 + 954 − 986 | 1,279 [D] |
| Cash capex | 739 + 521 − 559 | 701 [D] |
| SBC expense | 1,695 + 1,227 − 1,379 | 1,543 [D] |
| R&D expense | 6,633 + 5,411 − 4,935 | 7,109 [D] |
| Acquisition cash outflow | 702 + 1,829 − 700 | 1,831 [D] |
| Operating cash flow | 9,156 + 8,586 − 7,859 | 9,883 [D] |

The reusable calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/SAP/SAP-20261124T210014Z-6252/workings/01-research-baseline.ps1). It uses decimal arithmetic, begins with a 2 + 3 = 5 control, and prints all bridges.

### Working capital

“Working-capital investment” is defined here as the negative of the aggregate cash-flow effects from receivables, other assets, trade payables/provisions/other liabilities, and contract liabilities. A positive number is a use of cash.

| Period | Cash-flow components | Investment |
|---|---:|---:|
| FY2025 | −388 − 1,315 − 308 + 1,336 = −675 | +675 [D] |
| FY2024 | −247 − 632 + 603 + 869 = +593 | −593 [D] |
| FY2023 | −393 − 700 + 633 + 443 = −17 | +17 [D] |
| 9M 2026 | −142 − 55 − 564 + 1,371 = +610 | −610 [D] |
| 9M 2025 | +679 − 365 − 1,676 + 1,492 = +130 | −130 [D] |
| TTM | 675 + (−610) − (−130) | +195 [D] |

Contract liabilities are an important funding source because subscription and support fees are commonly billed annually or quarterly in advance. SAP generally requires payment within 30–60 days [S]. [SAP 2025 Form 20-F, Note A.1, pp. F-16–F-17](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

TTM operating cash flow of €9.883bn less €701m capex, plus €96m asset-sale proceeds, less €277m lease payments produces a €9.001bn free-cash-flow component bridge [D]. Adding SAP’s separately reported periods gives €9.002bn, with the €1m difference attributable to rounded interim data.

### One-offs and normalization

| Item | Evidence and treatment |
|---|---|
| 2024 restructuring | €3.144bn expense [S] for a program affecting about 10,000 positions; cash payouts were €2.5bn in 2024 and €0.8bn in 2025 [S]. Mechanical operating income before the charge is €7.809bn [D], but the cash cost was real. [Form 20-F, Note B.6, pp. F-33–F-34](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) |
| 2025/TMM Teradata | SAP recorded €387m in 2025 and another €29m in 2026 [S], then paid €408m in March 2026 to settle. TTM expense is €416m [D]. Mechanical TTM operating income before Teradata and restructuring is €11.089bn [D]. [Q3 statement, p. 20](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm) |
| Acquisition charges | €379m TTM [D], versus €411m in 2025, €356m in 2024, and €345m in 2023 [S]. These recur because SAP repeatedly acquires businesses; they are not automatically added back. [Form 20-F, Note C.1, p. F-37](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) |
| Equity-security gains | TTM net gains were approximately €889m below operating profit [D]. FY2025 contained €764m of net gains [S]. These are volatile and should not be treated as operating earnings. [Form 20-F, Note C.4, p. F-38](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) |
| 2023 Qualtrics disposal | Total 2023 profit after tax included €2.363bn from discontinued operations [S]. Continuing profit after tax was €3.600bn [S], which is the more comparable operating baseline. [Form 20-F, p. F-5](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) |
| SBC | €1.543bn TTM [D]. This is recurring employee compensation and dilution/cash-settlement exposure, not a one-off. |
| 2027 presentation changes | IFRS 18 will change statement presentation, and SAP plans additional non-IFRS adjustments for foreign exchange and tax-related interest [S]. Comparisons using management’s non-IFRS figures will require rebasing. [Q3 statement, pp. 22–23](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm) |

## Debt and liquidity

At 30 September 2026, SAP had €8.550bn of nominal bonds and commercial paper [S]. The schedule is:

| Maturity | Nominal amount |
|---|---:|
| Commercial paper, 1–364 days | €500m [S] |
| 2027 notes | €1,000m [S] |
| 2028 notes | €1,800m [S] |
| 2029 notes | €1,650m [S] |
| 2030 notes | €500m [S] |
| 2031 notes | €2,100m [S] |
| 2033 notes | €1,000m [S] |
| **Total** | **€8,550m [D]** |

SAP’s disclosed issuer ratings were A1/Stable from Moody’s and A+/Stable from S&P [S]. [SAP Investor Relations, “Outstanding Financial Debt as of September 30, 2026” and “Credit Rating”](https://www.sap.com/investors/en/stock/fixed-income.html)

The Q3 balance sheet reported €9.364bn cash and €1.633bn current other financial assets [S]. Total financial liabilities were €10.588bn, but this larger figure includes leases and other financial liabilities as well as borrowings [S]. [SAP Q3 2026 Quarterly Statement, p. 10](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm)

The €8.550bn maturity schedule predates the 16 November TechWolf closing. The acquisition price was not disclosed, so the exact post-closing net cash and acquisition obligation cannot be established.

## How the business works

### Applications, Technology & Support

ATS is the principal economic segment. It combines SAP’s application portfolio, platform, technology, cloud subscriptions, software licenses, support, and product-linked training. Revenue was €32.847bn in 2025 and segment profit was €13.345bn [S]. Segment profit is a management non-IFRS measure that excludes corporate functions, acquisition charges, restructuring, regulatory expenses, and Teradata costs. [SAP 2025 Form 20-F, Note C.1, pp. F-35–F-37](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

The main offerings include:

- Core ERP and finance, including S/4HANA and Cloud ERP.
- SuccessFactors for human capital management.
- Ariba, Fieldglass and Concur for procurement, external labor, travel and expense.
- Supply-chain, commerce and customer-data applications.
- Business Technology Platform for integration, application development, data, analytics and automation.
- Business Data Cloud and Joule/Business AI.
- Software support and upgrades for on-premise installations.

Cloud subscription revenue is generally recognized ratably over the subscription period. Transaction- or consumption-based fees are recognized as usage occurs. Software licenses are generally recognized when made available. Support is recognized ratably, normally over annual terms. Consulting, implementation and premium support are recognized over delivery [S]. [SAP 2025 Form 20-F, Note A.1, pp. F-14–F-17](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

Cloud revenue is driven by:

- Migration of existing on-premise customers.
- New customer additions and renewals.
- Adoption of additional modules.
- Contract price, users, transactions and consumption, depending on product.
- Contract ramp schedules and currency.

SAP does not disclose enough product-level quantities to separate price from volume. It states only that constant-currency measures can be used to analyze volume as one component, and current cloud backlog contains both new contracts and renewals [S].

In 2025, Cloud ERP Suite revenue grew 28% to €18.119bn, while total cloud revenue grew 23% to €21.023bn [S]. Software support fell 7% to €10.525bn and licenses fell 29% to €990m [S]. [SAP 2025 Form 20-F, pp. 46–47](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

At 30 September 2026, current cloud backlog—contracted cloud revenue expected over the following 12 months—was €24.144bn, up 28% reported and 26% at constant currency [S]. [SAP Q3 2026 Quarterly Statement, p. 2](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm)

At year-end 2025, total remaining performance obligations were €90.5bn and total cloud backlog was €77.3bn [S]. Most non-cloud RPO related to support. Multi-year cloud contracts therefore provide visibility, but backlog is not equivalent to annual recurring revenue and excludes periods subject to termination without a significant penalty. [SAP 2025 Form 20-F, Note A.1, p. F-17](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

### Core Services

Core Services mainly sells professional consulting and premium support that help customers implement and adopt SAP products. Revenue was €3.953bn and segment profit €432m in 2025 [S]. Delivery is labor-intensive: the segment incurred €2.773bn of direct service cost and €590m of other segment expense [S]. [SAP 2025 Form 20-F, Note C.1, p. F-36](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

Services can reduce implementation risk and accelerate product consumption, but the 24.8% TTM services gross margin [D] is far below software economics. SAP also relies extensively on systems integrators rather than trying to capture all implementation work itself.

### Unit economics and disclosure gap

SAP does not disclose customers, subscribers, seats, annual contract value, acquisition cost, churn, net revenue retention, cohort margins, implementation duration, or revenue by contract vintage. Consequently, no defensible revenue or profit per customer can be calculated.

The closest disclosed economics are gross margins:

| Revenue class | TTM revenue | TTM direct cost | TTM gross margin |
|---|---:|---:|---:|
| Cloud | €24.521bn [D] | €6.435bn [D] | 73.8% [D] |
| Licenses and support | €10.744bn [D] | €1.226bn [D] | 88.6% [D] |
| Services | €4.121bn [D] | €3.100bn [D] | 24.8% [D] |

Cloud margin is lower than support margin because SAP bears hosting, cloud operations and third-party infrastructure costs. The mix shift can therefore raise revenue while replacing especially high-margin support economics.

### Migration timetable

SAP provides mainstream maintenance for core Business Suite 7 applications through 31 December 2027, followed by optional extended maintenance through 31 December 2030 at a two-percentage-point premium [S]. S/4HANA has a maintenance commitment through at least 2040 [S]. [SAP Support, “Innovation Commitment for SAP S/4HANA until 2040”](https://support.sap.com/en/release-upgrade-maintenance/maintenance-information/maintenance-strategy/s4hana-business-suite7.html)

This creates a time-boxed commercial bridge: customers need to migrate, pay for extended maintenance, accept customer-specific maintenance, or change vendors. SAP does not disclose how much remaining support revenue or how many installations are subject to each deadline.

## Market, customers and competition

Gartner’s December 2025 broad enterprise-application forecast estimated 13.7% market growth in 2026, a 12.8% 2024–2029 CAGR, and $740bn of annual spending in 2029 [S]. Those rounded inputs imply a broad 2024 market size of about $405.2bn [D]. This includes many enterprise applications beyond SAP’s direct addressable products and should not be used to infer market share. [Gartner, “Forecast: Enterprise Application Software, Worldwide, 2023–2029, 4Q25,” summary](https://www.gartner.com/en/documents/7284730)

Current Gartner cloud-ERP research includes SAP alongside Oracle, Microsoft, Workday, Infor, IFS, Epicor and other vendors [S]. The public abstracts do not expose the quadrant positions, so they establish the competitive set but not rank or market share. [Gartner, Cloud ERP for Product-Centric Enterprises, 2 November 2026](https://www.gartner.com/en/documents/8590337) and [Cloud ERP for Finance, 13 October 2026](https://www.gartner.com/en/documents/8503477)

Relevant competition by product overlap is broader [J]:

- Oracle Fusion and NetSuite in ERP, databases and cloud infrastructure.
- Microsoft Dynamics, Azure and Power Platform.
- Workday in finance and human capital.
- Salesforce in customer applications and data.
- ServiceNow in workflows.
- Industry and functional specialists.
- Customer-built applications and AI agents that may reduce traditional user-seat demand.

SAP’s position is best described through observed scale rather than an unsupported market-share claim: €39.387bn of TTM revenue [D], €90.5bn of year-end 2025 RPO [S], 113,076 employees at 30 September 2026 [S], and revenue distributed across EMEA, Americas and APJ. No independently verified current global ERP market share was established.

Geographic revenue was diversified in 2025: EMEA generated €17.025bn or 46%, the Americas €14.499bn or 39%, and APJ €5.276bn or 14% [S]. The United States alone generated €11.537bn [S]. [SAP 2025 Form 20-F, Note A.1, p. F-17 and pp. 47–49](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

SAP does not disclose a customer-concentration table or identify a material individual customer in the reviewed filings. Absence of disclosure is not evidence that no concentration exists.

## Suppliers and ecosystem

SAP depends on:

- Cloud infrastructure and data-center partners.
- Systems integrators, consultants, resellers and implementation partners.
- Third-party software embedded or resold with SAP products.
- Specialized technical staff and acquired teams.

SAP states that partners co-innovate, resell, implement and provide delivery capacity, and that its cloud operations depend on infrastructure supplied partly by third parties [S]. It also licenses numerous third-party software products and acknowledges aggregate dependency on that technology [S]. [SAP 2025 Form 20-F, risk factors pp. 18–19 and “Intellectual Property, Proprietary Rights and Licenses,” p. 41](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

No supplier-spend concentration or hyperscaler-by-hyperscaler cloud cost is disclosed. This prevents quantifying supplier bargaining power and incremental cloud gross margins.

## Management and incentives

Christian Klein is CEO and has been sole CEO since April 2020; his current term runs to 2030 [S]. The current Executive Board also includes Muhammad Alam, Dominik Asam, Thomas Saueressig, Sebastian Steinhaeuser and Gina Vargiu-Breuer [S]. [SAP leadership page](https://www.sap.com/about/company/leadership.html)

On 17 November 2026, SAP announced that Chief Customer Officer Thomas Saueressig will leave. He remains responsible through March 2027, with responsibilities beginning to transition to Emmanuel Raptopoulos in January; the Supervisory Board had not named a permanent successor as of the valuation date [S]. [SAP, “Thomas Saueressig to Leave SAP Executive Board,” 17 November 2026](https://news.sap.com/2026/11/thomas-saueressig-to-leave-sap-executive-board/)

Executive incentives are tied to:

- Short-term: current cloud backlog, cloud-and-software revenue growth, free cash flow, customer satisfaction and employee engagement.
- Long-term: total revenue, operating profit, relative total shareholder return and ESG measures.
- Share ownership: a target equal to 200% of base salary for the CEO and 100% for other Board members.

These incentives are meaningfully aligned with growth, cash generation and share performance, but rely heavily on non-IFRS and backlog metrics that require reconciliation to IFRS economics. [SAP 2025 Form 20-F, pp. 70–81 and Note B.3](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

Customer NPS declined from 12 in 2024 to 9 in 2025, below the target range of 12–16 [S]. SAP replaced NPS with cloud CSAT in 2026; the 2025 cloud-CSAT baseline was 75% [S]. Changing the KPI reduces direct comparability just as customer execution is central to the migration. [SAP 2025 Form 20-F, pp. 30, 45 and 64](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

## Acquisitions and reinvestment

SAP generally expenses internally generated R&D. Only limited standard-related customer development meeting IAS 38 criteria is capitalized, generally over five to seven years [S]. Thus €7.109bn of TTM R&D [D] is a better indication of organic product reinvestment than capitalized development alone. [SAP 2025 Form 20-F, Note D.3, pp. F-52–F-54](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm)

Non-business-combination intangible additions were €79m in 2025, €89m in 2024 and €84m in 2023 [S]. Acquired intangible additions through business combinations were €206m, €502m and €476m respectively [S]. These balance-sheet additions are not additive to cash capex or acquisition consideration.

In 2026 through September:

- Reltio consideration was €1.076bn; it contributed €64m of nine-month revenue and a €30m IFRS operating loss [S].
- Dremio preliminary consideration was €515m; it contributed €9m of Q3 revenue and an €18m IFRS operating loss [S].
- Prior Labs preliminary consideration was €518m; it contributed less than €1m of Q3 revenue and a €24m IFRS operating loss [S].

Purchase accounting remained preliminary, particularly for acquired intangibles and goodwill. [SAP Q3 2026 Quarterly Statement, pp. 21–22](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm)

SAP completed the TechWolf acquisition on 16 November 2026, after the Q3 balance sheet date. TechWolf is intended for work and skills intelligence in SuccessFactors, but the purchase price, historical revenue and profitability were not disclosed [S]. [SAP, “SAP Completes Acquisition of TechWolf,” 16 November 2026](https://news.sap.com/2026/11/sap-completes-acquisition-of-techwolf/)

A cash-rich balance sheet or acquisition pipeline is not itself a moat. Returns on Reltio, Dremio, Prior Labs and TechWolf remain unproven.

## Litigation and regulation

### European Commission support commitments

On 9 July 2026, the European Commission made SAP’s commitments concerning on-premise ERP maintenance legally binding, ending its formal investigation [S]. The commitments allow customers more freedom to split landscapes between support providers, terminate support for unused licenses, use alternative license metrics, avoid resets of initial contract terms, and pay reduced or no reinstatement/back-maintenance fees in specified circumstances. They apply to current and future customers worldwide for ten years and are monitored by a trustee [S]. [European Commission, case AT.40823 decision announcement, 9 July 2026](https://ec.europa.eu/commission/presscorner/detail/en/ip_26_1554)

The investigation did not cover cloud products. The direct cash-flow exposure is therefore the high-margin on-premise support stream, which was €10.525bn in 2025 and €7.342bn in 9M 2026 [S]. The effect on renewal rates or pricing is not separately disclosed.

### Celonis

Celonis alleges U.S. antitrust violations related to Signavio and SAP’s data-access policies, along with trade-secret and patent claims in several jurisdictions. A U.S. trial was scheduled for 13 September 2027. Celonis sought approximately $70m of damages in the U.S. antitrust case as of June 2026, while other claims were not quantified [S]. SAP stated that the pending claims were not expected to be materially adverse, but that is management’s assessment. [SAP 2026 Half-Year Report, pp. 41–42](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm)

The monetary amount disclosed is not material relative to SAP’s earnings. The strategically relevant question is whether courts or regulators constrain SAP’s control over data extraction and interoperability.

### AI, privacy and cybersecurity

The EU AI Act’s transparency rules and enforcement powers became applicable in August 2026. Rules for Annex III high-risk systems are scheduled from December 2027, with product-embedded high-risk rules from August 2028 [S]. These requirements can raise documentation, risk-management, transparency, security and human-oversight costs for SAP and its customers. [European Commission, “AI Act,” application timeline](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai)

SAP also processes and hosts sensitive customer data and depends on third-party infrastructure. Its filing identifies data-protection, cybersecurity, export-control and industry-regulation risks. SAP disclosed no known cyber incident that had materially affected the company as of the 2025 filing [S], but this does not establish future immunity.

## Moat assessment

The moat judgment is based on barriers observable today, not market growth, product quality, cash, spending or self-described leadership.

1. **Mission-critical switching costs — strongest current moat.** ERP, finance, supply-chain, procurement and HR installations encode processes, controls, data structures, customizations and integrations. Replacing them creates implementation cost and operational risk. Against this, customer NPS was weak, rivals are credible, and cloud/composable architectures may make individual modules easier to replace. Structural durability applies most strongly to core systems of record, not every adjacent product.

2. **Installed-base migration bridge — real but finite.** The existing Business Suite 7 base supplies support revenue and a channel into S/4HANA/RISE. It is time-boxed by the 2027 and 2030 maintenance dates, third-party support, regulation and the possibility that customers choose another vendor during a forced migration.

3. **Suite, platform and partner complementarity — outcome-dependent.** Multi-product adoption, common data semantics, BTP integration and a large implementation ecosystem can lower integration friction and improve cross-selling. The countercase is that open data layers, standardized APIs and AI agents make suite integration less proprietary.

4. **Enterprise-process and localization know-how — durable but shared.** Decades of process templates, local tax/regulatory content, industry support, certifications and specialist skills are difficult to reproduce quickly. Large competitors and consultancies possess related capabilities, so this is not exclusive.

5. **Scale — supportive rather than sufficient by itself.** SAP can spread R&D, localization, security, sovereign-cloud and support costs across a global base. The barrier is weakened by dependency on hyperscalers and by similarly large competitors. Evidence that scale produces incremental cloud cost advantage is not disclosed.

6. **Data context for AI — current foundation, future benefit uncertain.** SAP’s installed applications contain transaction structures and business semantics that can ground enterprise AI. Customers own or control much of the underlying data, and third-party catalogs and interoperability tools may access it. No separate AI revenue or retention uplift has yet established this as an independent moat.

No distinct legal or patent monopoly was verified. SAP’s IP portfolio protects implementation details, but its filings do not establish a legal right that excludes effective ERP or cloud competition.

## Source register

All sources were retrieved on **24 November 2026**.

1. [SAP SE, 2025 Annual Report on Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm), filed 26 February 2026: cover; pp. 18–19, 30, 41, 45–52, 64–83; financial statements pp. F-5, F-9, F-14–F-17, F-33–F-38, F-52–F-54.
2. [SAP SE, Quarterly Statement Q3 2026, SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm), published 21 October 2026: pp. 2, 6, 8–11, 15, 20–23.
3. [SAP SE, Half-Year Report 2026, SEC Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm), published 23 July 2026: pp. 35, 38–42.
4. [SAP SE, 2024 Annual Report on Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465925017815/sap-20241224x20f.htm), filed February 2025: Note D.3, intangible-asset table, pp. F-52–F-54.
5. [SAP Investor Relations, Fixed Income](https://www.sap.com/investors/en/stock/fixed-income.html): “Credit Rating,” “Outstanding Financial Debt as of September 30, 2026,” commercial-paper and maturity sections.
6. [SAP Support, “Innovation Commitment for SAP S/4HANA until 2040”](https://support.sap.com/en/release-upgrade-maintenance/maintenance-information/maintenance-strategy/s4hana-business-suite7.html): Business Suite 7 and S/4HANA maintenance timetable.
7. [European Commission, case AT.40823 announcement](https://ec.europa.eu/commission/presscorner/detail/en/ip_26_1554), 9 July 2026: binding SAP support commitments.
8. [European Commission, AI Act regulatory framework](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai): application and enforcement timeline, updated October 2026.
9. [SAP, Leadership](https://www.sap.com/about/company/leadership.html): current Executive Board.
10. [SAP, “Thomas Saueressig to Leave SAP Executive Board”](https://news.sap.com/2026/11/thomas-saueressig-to-leave-sap-executive-board/), 17 November 2026.
11. [SAP, “SAP Completes Acquisition of TechWolf”](https://news.sap.com/2026/11/sap-completes-acquisition-of-techwolf/), 16 November 2026.
12. [Gartner, “Forecast: Enterprise Application Software, Worldwide, 2023–2029, 4Q25”](https://www.gartner.com/en/documents/7284730), summary published 16 December 2025.
13. [Gartner, “Magic Quadrant for Cloud ERP for Product-Centric Enterprises”](https://www.gartner.com/en/documents/8590337), public abstract, 2 November 2026; and [“Magic Quadrant for Cloud ERP for Finance”](https://www.gartner.com/en/documents/8503477), public abstract, 13 October 2026.

## Baseline

Positive working-capital investment and capex denote uses of cash. TTM figures end 30 September 2026.

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | 10/1/2025–9/30/2026 | FY2025 | FY2024 | FY2023 |
| Revenue | €39,387 [D] | €36,800 [S] | €34,176 [S] | €31,207 [S] |
| Operating income, IFRS | €10,654 [D] | €9,617 [S] | €4,665 [S] | €5,799 [S] |
| Profit after tax, continuing operations | €8,154 [D] | €7,326 [S] | €3,150 [S] | €3,600 [S] |
| Net income attributable to owners, total operations | €8,040 [D] | €7,161 [S] | €3,124 [S] | €6,139 [S]; includes Qualtrics discontinued operations |
| Depreciation and amortization | €1,279 [D] | €1,311 [S] | €1,280 [S] | €1,373 [S] |
| Cash capex: purchased intangibles and PP&E | €701 [D] | €739 [S] | €797 [S] | €785 [S] |
| Working-capital investment | €195 [D] | €675 [D] | −€593 [D] | €17 [D] |
| Share-based compensation expense | €1,543 [D] | €1,695 [S] | €2,385 [S] | €2,220 [S] |
| R&D expense, mostly expensed reinvestment | €7,109 [D] | €6,633 [S] | €6,514 [S] | €6,324 [S] |
| Acquisition cash outflow, net of cash acquired | €1,831 [D] | €702 [S] | €1,114 [S] | €1,168 [S] |
| Non-business-combination intangible additions; included within/related to capex, not additive | Not separately disclosed | €79 [S] | €89 [S] | €84 [S] |
| Acquired intangibles recognized in business combinations; noncash allocation, not additive to consideration | Not determinable; 2026 purchase accounting provisional | €206 [S] | €502 [S] | €476 [S] |
| Operating cash flow, continuing operations | €9,883 [D] | €9,156 [S] | €5,207 [S] | €6,134 [S] |
| Nominal financial debt/borrowings at period end, excluding leases | €8,550 at 9/30/26 [S] | €6,150 [S] | €9,385 [S] | €7,755 [S] |
| Diluted weighted-average shares, millions | 1,157 for Q3 2026—the latest proxy, not an exact point count [S] | 1,175 [S] | 1,180 [S] | 1,180 [S] |

## Segments

Segment operating income is SAP’s non-IFRS segment profit. The unallocated row reconciles it to IFRS operating income.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Applications, Technology & Support | Cloud subscriptions; on-premise licenses; annual support; integrated applications, BTP, data, AI and training. Subscription/support revenue is mainly recognized over time; licenses generally when delivered; usage fees as consumed. | €32,847 [S] | €30,248 [S] | €13,345 [S], non-IFRS segment profit |
| Core Services | Professional consulting and premium support, generally recognized as services are delivered; labor is the principal direct cost. | €3,953 [S] | €3,927 [S] | €432 [S], non-IFRS segment profit |
| Unallocated and reconciling costs | Corporate finance, legal, HR, strategy and marketing; acquisition charges; restructuring; regulatory matters; Teradata. No external revenue. | €0 [S] | €0 [S] | −€4,160 [D] |
| SAP Group total | Consolidated check | €36,800 [S] | €34,176 [S]; €1m segment rounding | €9,617 [S], IFRS |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Mission-critical systems-of-record switching costs | ATS/whole company | Customer captivity | Supports renewal, pricing and cross-selling; reduces displacement risk | Business processes, data, controls, custom code, integrations, training and migration failure risk | Migration and interoperability become routine; modular competitors replace components without operational disruption; customer dissatisfaction overwhelms inertia | Structural |
| Installed Business Suite 7 base and S/4HANA migration path | ATS | Customer captivity | Provides support cash flow and a direct migration channel into cloud/private-cloud products | Existing customizations, skills and operating dependencies | 2027/2030 maintenance transition completes; customers use third-party support or migrate to competitors | Time-boxed |
| Integrated suite, BTP and implementation ecosystem | ATS and Core Services | Strategic position | Can lower integration cost and support multi-product adoption and partner-led distribution | Shared data semantics, APIs, certified extensions, trained partners and accumulated implementations | Open standards, independent data layers or AI agents make suite integration generic; partners shift to rivals | Outcome-dependent |
| Industry, localization and regulatory process content | ATS | Scarce resources and know-how | Supports complex multinational customers and frequent legal/tax updates | Accumulated process templates, localizations, certifications, security practices and specialist expertise | AI or competitors reproduce and maintain equivalent content at lower cost; key talent or partner capacity erodes | Structural |
| Global R&D, support and cloud operating scale | Whole company | Cost and scale | Spreads product, localization, compliance, security and support costs across a large base | Required global infrastructure, skills, certifications and support coverage | Hyperscalers capture the economics; large rivals match scale; cloud gross margins fail to improve with volume | Outcome-dependent |
| SAP transaction semantics and business context for AI | ATS | Strategic position | Can ground AI in enterprise processes and make AI useful inside existing workflows | Installed schemas, process models, permissions and application context | Customers expose the same context through open catalogs; non-SAP agents become the primary interface; SAP cannot demonstrate monetization or retention benefits | Outcome-dependent |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How much cloud growth is new workload versus migration and repricing of existing customers? | Cloud grew 23% in 2025 and 23% in 9M 2026, while support and licenses declined [S]. Current cloud backlog combines new sales and renewals. | Organic cloud bookings by source, migration cohorts, renewal ARR, net revenue retention, customer additions and price/volume disclosure |
| How much of the Business Suite 7 base remains to migrate before 2027/2030? | Mainstream maintenance ends in 2027 and optional extended maintenance in 2030 [S]. Customer and installation counts by release are not disclosed. | Installed-base counts, support revenue by release, migration schedules and customer survey evidence |
| What are the incremental margins of new cloud contracts? | TTM cloud gross margin is 73.8% [D], below the 88.6% license/support margin [D]. Hyperscaler and product-level hosting costs are not disclosed. | Cohort gross margins, infrastructure cost per workload, renewal margins and product-level contribution profit |
| Does AI add revenue or reduce seat-based revenue? | SAP embeds Joule and AI across the suite and has acquired Reltio, Dremio, Prior Labs and TechWolf. No separate AI revenue, attach rate or usage economics are disclosed. | AI revenue, pricing units, attach rates, paid usage, token/inference cost, seat changes and measured renewal uplift |
| What is the exact diluted share count on the valuation date? | Q3 average was 1,157m diluted [S]; 1,228.5m shares were issued and 74.3m treasury shares held at 30 June [S]. Buybacks and award reissuances continued. | A dated treasury-share count, award dilution schedule and repurchases/reissuances through 24 November |
| What did TechWolf cost and how did it alter net cash? | Acquisition completed 16 November; terms and historical financials were not disclosed [S]. | Purchase-price filing, cash consideration, acquired cash/debt, purchase accounting and TechWolf revenue/profit |
| Will the 2026 acquisitions earn acceptable returns? | Reltio, Dremio and Prior Labs cost approximately €2.1bn of consideration in aggregate and were loss-making after acquisition [S]; accounting is provisional. | Stand-alone revenue, bookings, margins, retention, integration costs, cross-sell and impairment testing |
| How much high-margin support revenue is exposed to the EC commitments? | The ten-year commitments weaken bundling, shelfware and reinstatement practices. Support revenue was €10.525bn in 2025 and declined 8% in 9M 2026 [S]. | Support renewal, price and third-party-support data before and after implementation; disclosures by geography and product |
| Does the Celonis litigation constrain SAP’s data-access strategy? | Multiple antitrust, trade-secret and patent cases remain; U.S. trial is scheduled for September 2027 [S]. Current quantified damages are small relative to SAP. | Court decisions, settlement terms, German FCO outcome, and any mandated interoperability or data-extraction changes |
| Is weak customer sentiment translating into churn or slower migrations? | 2025 NPS fell to 9, below the 12–16 target; SAP changed to cloud CSAT in 2026 [S]. | Consistent CSAT/NPS cohorts, renewal and churn statistics, implementation success rates and migration-cycle duration |
| Who permanently succeeds Thomas Saueressig, and does execution change? | Saueressig remains through March 2027; an interim handoff begins in January, with no permanent successor named [S]. | Supervisory Board appointment, responsibilities, retention of customer-operations leadership and subsequent execution metrics |
| What is SAP’s independently measured market share and win/loss position? | SAP is included in current Gartner ERP vendor sets, but public abstracts do not disclose rank or share. SAP itself does not provide a comparable market-share series. | Full independent market-share datasets, procurement win/loss data and comparable product-scope definitions |