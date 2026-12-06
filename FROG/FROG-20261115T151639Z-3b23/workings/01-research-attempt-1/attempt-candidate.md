# JFrog Ltd. research — FROG

## Research basis

**Valuation date:** November 15, 2026, obtained with PowerShell `Get-Date` at 09:31 CST.

**Security:** JFrog Ltd. ordinary shares, NIS 0.01 par value, traded as **FROG on the Nasdaq Global Select Market**. This is the company’s sole outstanding voting share class; each ordinary share has one vote. [JFrog, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), cover; [JFrog, May 20, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526236917/frog-20260520.htm), cover and Item 5.07. **Sourced facts.**

I reviewed JFrog’s five latest annual filings and latest interim filing:

- [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm)
- [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000095017025021340/frog-20241231.htm)
- [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000095017024015873/frog-20231231.htm)
- [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000095017023002329/frog-20221231.htm)
- [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000095017022001123/frog-20211231.htm)
- [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm)

Web sources were retrieved November 15, 2026, approximately 09:17–09:32 CST. In the following discussion, **S** means sourced fact, **D** means a reproduced derivation from sourced inputs, and **J** means judgment.

The calculations are reproducible in [01-research-baselines.ps1](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261115T151639Z-3b23/workings/01-research-baselines.ps1).

## Central research findings

JFrog is a founder-led, single-segment software company whose platform acts as a repository, security layer and governance system for software binaries, packages, containers and machine-learning models. Revenue has grown rapidly and GAAP operating margins have materially improved, but GAAP profitability remains negative, stock-based compensation remains unusually large, and outstanding shares have expanded substantially.

The evidence supports one present competitive advantage: customer switching costs created by repositories, metadata, security policies, build integrations and release controls embedded in customers’ software-delivery processes. The financial benefit is retained demand and expansion within installed accounts. The barrier is the time, technical risk, validation work and organizational retraining required to move those systems—not JFrog’s size, growth, product breadth or brand by themselves.

That advantage is not impregnable. Cloud-provider bundles, GitHub and GitLab suites, open-source repositories, dissatisfaction with pricing and a critical 2026 Artifactory vulnerability are credible erosion channels. In particular, the latest 10-Q says vulnerabilities disclosed earlier in 2026 had been exploited, including in hybrid customer environments. That finding prevents treating security reputation or trust as a separate moat.

## Baseline financial inputs

### Trailing twelve months

Amounts are USD millions. Filing figures are **S**; TTM amounts are **D**.

\[
TTM = FY2025 + 9M2026 - 9M2025
\]

Working-capital cash flow includes accounts receivable, prepaids and other assets, deferred contract costs, accounts payable, accrued liabilities and deferred revenue. Operating-lease liability changes are excluded because lease expense is already reflected in net income and including the liability movement would introduce a financing-like double count.

The statements and cash-flow inputs come from JFrog’s [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), pp. 71 and 74, and [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), pp. 4 and 8.

The resulting TTM profile is:

- Revenue: **$642.225 million**
- Net loss: **$21.089 million**
- Gross profit: **$503.785 million**, or **78.44%**
- Operating loss: **$49.351 million**, or **7.68%**
- D&A: **$20.714 million**, or **3.23% of revenue**
- Capital expenditure: **$8.040 million**, or **1.25%**
- Working-capital investment: **negative $56.572 million**, meaning working capital supplied cash equal to 8.81% of revenue
- SBC expense: **$161.940 million**, or **25.22% of revenue**

### Owner-cash-flow bridge

Under the required owner-cash-flow definition:

\[
\begin{aligned}
OCF &= NI + D\&A - capex - WC\ investment \\
&\quad - other\ reinvestment + net\ borrowing\\
&= -21.089 + 20.714 - 8.040 - (-56.572) - 0 + 0\\
&= \mathbf{48.157\ million}
\end{aligned}
\]

This is a **raw, unnormalized derived amount**, not a forecast.

Important cautions:

- SBC is already an expense in net income and has **not** been added back.
- Net borrowing was zero because JFrog had no borrowings.
- Capitalized contract-acquisition costs are included in working capital, so they are not subtracted again.
- No separate TTM cash acquisition or other reinvestment was identified.
- The amount includes **$30.400 million of TTM interest income**, derived as $26.500 million FY2025 + $23.300 million 9M2026 − $19.400 million 9M2025. The after-tax portion attributable to excess cash must be removed from operating earnings if the cash and investments are valued separately.
- The working-capital inflow is largely connected to customer prepayments/deferred revenue. It should not automatically be assumed to grow indefinitely at the current rate.

### Five-year history

Dollar inputs are **S**; margins and ratios are **D**. Sources are the comparative financial statements and cash-flow statements in the 2025 10-K, pp. 71 and 74, and 2023 10-K, pp. 73 and 76.

| Fiscal year | Revenue ($m) | Gross margin | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 206.683 | 79.76% | (33.08%) | (31.06%) | 4.23% | 2.05% | (9.59%) | 27.55% |
| 2022 | 280.040 | 77.76% | (32.08%) | (32.20%) | 5.23% | 1.55% | (9.23%) | 24.52% |
| 2023 | 349.886 | 77.98% | (21.59%) | (17.51%) | 4.37% | 0.57% | (8.87%) | 27.20% |
| 2024 | 428.488 | 77.06% | (21.26%) | (16.16%) | 5.01% | 0.73% | (7.76%) | 30.60% |
| 2025 | 531.840 | 76.79% | (17.27%) | (13.50%) | 4.61% | 0.65% | (7.95%) | 29.46% |
| 9M 2026 | 496.919 | 78.61% | (5.64%) | (1.18%) | 3.05% | 1.45% | (7.31%) | 24.35% |
| TTM 9/30/26 | 642.225 | 78.44% | (7.68%) | (3.28%) | 3.23% | 1.25% | (8.81%) | 25.22% |

Revenue more than doubled from 2021 through 2025, while GAAP operating margin improved by roughly 15.8 percentage points. However, SBC stayed between 24.5% and 30.6% of annual revenue and represented more than three times the TTM GAAP operating loss. Those are sourced expenses and derived comparisons, not a claim that all SBC is economically incremental.

### Current company guidance

JFrog’s November 5, 2026 guidance was:

- Q4 revenue: **$183–185 million**
- Q4 non-GAAP operating income: **$36.2–38.2 million**
- Q4 non-GAAP diluted EPS: **$0.28–$0.30**, using approximately 131 million diluted shares
- FY2026 revenue: **$680–682 million**
- FY2026 non-GAAP operating income: **$142.5–144.5 million**
- FY2026 non-GAAP diluted EPS: **$1.14–$1.16**, using approximately 129 million diluted shares

These are **company guidance and non-GAAP sourced facts**, not research assumptions. JFrog did not provide a GAAP reconciliation because it said future SBC and related items were not reasonably predictable. [JFrog, “JFrog Announces Third Quarter 2026 Results,” Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm), pp. 1–3.

### Potential normalization items

Amounts are pre-tax USD millions. These are inputs for later normalization; no tax-adjusted normalized earnings figure is asserted because the relevant jurisdictional tax effects are not disclosed.

| Item | 2021 | 2022 | 2023 | 2024 | 2025 | TTM | Treatment |
|---|---:|---:|---:|---:|---:|---:|---|
| Acquisition-related costs | 6.974 | 10.712 | 7.607 | 5.758 | 6.338 | 5.981 | Already expensed in NI; potentially non-recurring individually, but acquisitions have made the category recurrent |
| Acquired-intangible amortization | 5.899 | 11.568 | 11.776 | 17.578 | 20.918 | 17.040 | Added back through D&A in the raw bridge; economic treatment depends on whether continued acquisitions are required |
| Legal-settlement costs | 2.753 | 0.216 | — | — | — | — | Historical one-offs, absent from TTM |
| Acquisition-related R&D credit | — | — | — | — | — | 3.612 benefit | Q3 2026 benefit under new regulations; candidate for reversal in normalization |
| Total 9M 2026 refundable R&D credits | — | — | — | — | — | 6.300 benefit | Includes the $3.612 million acquisition-related item; the remaining credits may recur under the R&D Law |

Sources: JFrog’s 2025 10-K, p. 59; 2023 10-K, p. 60; and Q3 2026 10-Q, Note 2 p. 10, MD&A p. 31, and non-GAAP reconciliation p. 27. **S**, except TTM arithmetic, which is **D**.

No restructuring charge, sale gain/loss, or goodwill, long-lived-asset or deferred-contract-cost impairment was identified in the reviewed periods. JFrog’s impairment policy and conclusion appear in the 2025 10-K, Note 2, p. 77. That is a filing-review finding rather than proof that no economically impaired investment exists.

## Balance sheet and share count

### Cash, investments and obligations

At September 30, 2026:

- Cash and cash equivalents: **$75.187 million**
- Current investments: **$805.701 million**
- Total cash plus current investments: **$880.888 million**
- Restricted cash: **$0.313 million**, excluded from excess assets
- Debt and debt maturities: **none disclosed**
- Operating-lease liabilities: **$112.014 million**, not classified as debt here
- Purchase commitments, mainly hosting and software: **$245.044 million**

Lease payments were $1.928 million for the remainder of 2026, $15.121 million in 2027, $17.492 million in 2028, $16.059 million in 2029, $16.066 million in 2030, and $70.546 million thereafter. Purchase commitments were $8.016 million for the remainder of 2026, $65.052 million in 2027, $55.042 million in 2028, $56.485 million in 2029 and $60.449 million in 2030. [JFrog Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), balance sheet p. 3 and Notes 9–10, pp. 17–18. **S.**

A **$75 million minimum operating-cash balance is a judgment**, based on reported cash of approximately $84.8 million at 2023 year-end, $49.9 million at 2024 year-end, $75.8 million at 2025 year-end and $75.2 million at September 2026, together with current operating scale. This produces:

\[
880.888 - 75.000 = \mathbf{805.888\ million}
\]

of **derived excess cash and investments** before any repatriation tax or acquisition reserve.

The filing does not disclose where each investment is legally held. The 2025 10-K reports $25.9 million of undistributed foreign-subsidiary earnings and an estimated $2.0 million unrecognized tax liability if those earnings were repatriated. Therefore, unrestricted tax-free access to every dollar cannot be established. [JFrog 2025 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), Note 14, p. 97. **S.**

### Diluted share count

At September 30, 2026:

- Ordinary shares outstanding: **124.621715 million**
- Outstanding RSUs: **8.050150 million**
- Options: **0.761775 million**, average exercise price $12.07
- Shares issuable in connection with business combinations: **0.251452 million**

A conservative quote-independent potential diluted count is:

\[
124.621715+8.050150+0.761775+0.251452
=\mathbf{133.685092\ million}
\]

The filing inputs are **S**; the total is **D**. It assumes all awards vest or become exercisable, no forfeitures, and no treasury-stock-method offset. It is therefore more conservative than Q3’s 129.461 million GAAP diluted weighted-average shares and Q4 guidance of approximately 131 million. [JFrog Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), cover, Note 11 p. 19 and Note 16 p. 21.

Cover-page shares increased from approximately 100.908 million at December 31, 2022 to 124.622 million at September 30, 2026, a **23.50% derived increase**. This is why dilution—not only reported SBC expense—must be carried explicitly into the later valuation.

## Business model

JFrog supplies a software-supply-chain platform spanning development, security and release operations:

- **Artifactory:** repository and system of record for software packages, binaries, containers and models.
- **Xray, Curation and Advanced Security:** vulnerability, malicious-package and code-context analysis.
- **Distribution and Runtime:** controlled software distribution and runtime visibility.
- **AppTrust:** release evidence and governance.
- **JFrog ML/Qwak and AI Catalog:** machine-learning model development, registry and governance.
- **JFrog Connect:** remote and IoT software deployment.

Customers range from individual developers and smaller self-service accounts to global enterprises. JFrog uses open-source products, free trials and self-service tiers as acquisition channels, with direct sales focused on enterprise expansion.

Self-managed subscriptions are normally annual or multiyear. SaaS contracts may be monthly, annual or multiyear and combine committed capacity with usage. License revenue can be recognized when a self-managed license is delivered, while subscription, support and committed SaaS revenue are generally recognized over the contract term; excess usage is recognized as incurred. Customers generally have no contractual obligation to renew. [JFrog 2025 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), Business, pp. 6–16; [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), revenue discussion, pp. 24–25. **S.**

The main owner-cash-flow drivers are:

1. Expansion and retention within existing customers.
2. Cloud consumption and migration from self-managed deployments.
3. Enterprise+ and security-product adoption.
4. Hosting costs and the resulting cloud gross margin.
5. Sales and R&D expense needed to win and support enterprise accounts.
6. SBC and the associated increase in diluted shares.
7. Customer prepayments, deferred revenue and capitalized contract-acquisition costs.

## Customers, contracts and suppliers

At year-end 2025, JFrog reported approximately 6,600 customer organizations under a revised customer-consolidation methodology; the figure is not directly comparable with earlier customer counts. Approximately 83% of the Fortune 100 used JFrog, 40% of revenue came from outside the United States, the ten largest customers supplied 9% of revenue, and no customer represented 10% or more of revenue or accounts receivable. Customers above $100,000 of ARR represented 77% of ARR. [JFrog 2025 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), Business pp. 11–13 and concentration notes. **S.**

Q3 2026 indicators were:

- Net-dollar retention: **124%**
- Customers above $100,000 ARR: **1,357**
- Customers above $1 million ARR: **112**
- Cloud revenue: **$101.5 million**, or approximately **56.6%** of quarterly revenue
- Enterprise+ share of revenue: **61%**
- Remaining performance obligations: **$812.4 million**, up 60%, with approximately 60% expected within twelve months

[JFrog Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm), pp. 1–2. **S**, except the 56.6% calculation, which is **D**.

JFrog disclosed that $96.3 million of its $110.385 million 9M 2026 revenue increase came from existing customers. Thus **87.24% of the incremental revenue was from existing customers**, a derivation that supports expansion within the installed base but does not distinguish usage, seat growth, cross-selling or price.

JFrog depends materially on AWS, Microsoft Azure and Google Cloud infrastructure. Those suppliers are also competitors through their native registries and developer platforms. JFrog substantially outsources cloud infrastructure, and third-party hosting cost increased by $11.5 million in 9M 2026. The company does not disclose purchases or commitments by individual cloud provider, leaving supplier concentration and renewal pricing unresolved. [JFrog Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), MD&A and Notes 9–10.

## Unit economics

The observable unit economics are favorable at the gross-profit and installed-customer levels:

- Gross margin remained approximately 77%–80% throughout 2021–TTM 2026.
- Q3 net-dollar retention was 124%.
- Large-customer counts continued to rise.
- Capital expenditures were generally below 2% of revenue.
- Deferred revenue and contract timing supplied material working-capital cash.

However, public disclosures do **not** establish:

- gross revenue retention or logo churn;
- new-customer acquisition cost;
- sales payback;
- cohort gross margin;
- lifetime value;
- usage versus pricing contribution to NDR;
- contribution margin by customer, product or deployment model; or
- reliable return on incremental invested capital.

A rough 2025 revenue divided by year-end customer count is about **$80,600**, but it is not cohort economics: revenue is annual flow, the denominator is a year-end stock, customer sizes vary widely, and the customer methodology changed. It should not be used as an average contract value.

JFrog’s low physical capex is partly offset by expensed R&D, sales spending, cloud commitments and acquisitions. Conventional balance-sheet ROIC would also be distorted by the large excess-cash balance and internally developed software being expensed.

## Industry and competitors

JFrog operates in a fragmented market spanning artifact repositories, software-supply-chain security, DevSecOps platforms and cloud-native registries.

Principal alternatives identified in company filings include:

- Microsoft GitHub, Azure DevOps and Azure Container Registry
- GitLab
- AWS and Google Cloud registries
- Sonatype
- Cloudsmith
- Snyk
- Aqua Security
- Black Duck
- Open-source or internally built repositories and security tools

JFrog’s focused, package-agnostic repository and hybrid-deployment model competes against both point products and broader developer suites. The hyperscalers can bundle native registries with compute and cloud commitments; GitHub and GitLab can bundle repository and security functions into larger development workflows. Homegrown and open-source alternatives constrain pricing and reduce financial entry barriers.

No audited, consistently defined category denominator or competitor market-share series was found. Accordingly, reliable market shares cannot be reported.

Comparable economics illustrate the competitive range:

- JFrog TTM revenue was $642.2 million, gross margin 78.4%, and operating margin negative 7.7%.
- GitLab reported FY ended January 31, 2026 revenue of $955.2 million, roughly 87% gross margin, an operating margin near negative 7%, DBNRR of 118%, 1,456 customers above $100,000 ARR and 155 above $1 million ARR. GitLab overlaps with JFrog but is not a pure artifact-management comparable. [GitLab, FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1653482/000162828026018731/gtlb-20260131.htm), financial statements and key business metrics.
- Microsoft reported FY2026 revenue of $331.8 billion, operating income of $155.2 billion and Azure revenue of $101.9 billion, but it does not separately disclose GitHub, Azure DevOps or artifact-registry economics. The figures demonstrate resource asymmetry, not market share. [Microsoft, FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), segment and revenue tables.
- Sonatype and Cloudsmith are private; audited product economics were unavailable.

## Management and capital allocation

JFrog remains founder-led:

- Shlomi Ben Haim: co-founder, CEO and board chair
- Yoav Landman: co-founder and CTO
- Eduard Grabscheid: CFO since 2024
- Tali Notman: Chief Revenue Officer

[JFrog, 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1800667/000119312526145562/frog-20260407.htm), p. 32. **S.**

The founders have overseen rapid revenue growth, cloud expansion and improving GAAP margins. The counterweight is persistently high SBC and significant share growth.

CEO 2025 compensation was approximately **$16.81 million**, including $15.20 million of share awards, $0.62 million salary and $0.91 million bonus. After shareholder feedback, 2026 compensation moved from one-year PSU metrics toward RSUs vesting ratably over five years. Longer vesting improves retention duration, but time-based RSUs provide less direct operating-performance linkage than performance awards. [2026 Proxy](https://www.sec.gov/Archives/edgar/data/1800667/000119312526145562/frog-20260407.htm), compensation tables around p. 58. **S** for terms; **J** for incentive interpretation.

Capital allocation has emphasized acquisitions:

- Vdoo, 2021: approximately **$299.3 million**, including $217.5 million cash and $81.8 million equity.
- Upswift, 2021: approximately **$9.5 million**.
- Qwak, 2024: approximately **$177.5 million**, including $163.7 million cash and approximately $13.4 million of shares.
- Goodwill at September 2026: approximately **$371.5 million**.
- No goodwill impairment has been recorded.

Sources: JFrog 2021 10-K, business-combination notes; 2024 10-K, acquisition note; Q3 2026 10-Q, goodwill and intangibles note. **S.**

Because JFrog reports one segment and does not separately disclose acquired-product revenue, margins, retention or cash flow, acquisition returns cannot presently be calculated.

JFrog has never paid a dividend and does not presently plan one. In February 2026 the board authorized a $300 million repurchase program with no expiry, but through September only 47,727 shares had been repurchased for approximately $2.0 million. That was immaterial relative to outstanding equity awards and dilution. [JFrog 2025 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), dividend disclosure p. 46; Q3 2026 10-Q, equity note. **S** for repurchases; **J** for materiality assessment.

JFrog employed approximately 1,800 people at year-end 2025, including about 950 in Israel and 400 in the United States. More than half were in R&D. This concentration provides engineering density but also exposes product development to Israeli military-service and geopolitical disruption. [JFrog 2025 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), pp. 16 and 47.

## Governance and ownership

JFrog has no dual-class control structure, but the CEO also chairs a classified board.

As of March 13, 2026:

- Shlomi Ben Haim: approximately 4.252 million shares, 3.5%
- Yoav Landman: approximately 5.701 million, 4.7%
- Co-founder Frederic Simon: approximately 3.524 million, 2.9%
- Directors and executive officers as a group: approximately 14.341 million, 11.8%
- Vanguard: approximately 9.506 million, 7.8%

[JFrog 2026 Proxy](https://www.sec.gov/Archives/edgar/data/1800667/000119312526145562/frog-20260407.htm), pp. 75–76. **S.**

The proxy describes related-person transaction policies, indemnification agreements and Israeli-law compensation approvals. No reportable related-party transaction above the proxy’s $120,000 reporting threshold was identified.

Ernst & Young’s Israeli affiliate Kost Forer Gabbay & Kasierer has audited JFrog since 2010. It gave unqualified opinions on the 2025 financial statements and internal control over financial reporting. The critical audit matter concerned stand-alone selling prices used for revenue allocation in self-managed subscription arrangements. [JFrog 2025 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), auditor report pp. 66–69 and controls p. 100. **S.**

## Litigation, cybersecurity and regulation

JFrog reported no pending legal matter that it expected to be material individually or in the aggregate. [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), Note 10, p. 18. **S.**

The more significant disclosed exposures are:

- **Cybersecurity:** CVE-2026-82329 was a critical authentication-bypass vulnerability affecting Artifactory under default configurations. JFrog issued patched versions. NVD assigned CVSS 9.8 and recorded the vulnerability in CISA’s Known Exploited Vulnerabilities catalog. Most importantly, JFrog’s Q3 10-Q states that vulnerabilities disclosed earlier in 2026 were previously exploited, including in hybrid customer environments. [JFrog Security Advisories](https://docs.jfrog.com/releases/docs/jfrog-security-advisories), CVE-2026-82329 entry; [NIST NVD](https://nvd.nist.gov/vuln/detail/cve-2026-82329); JFrog Q3 10-Q, cybersecurity risk around p. 49. **S.** No quantified churn, remediation cost or revenue effect has been disclosed.
- **Israeli Innovation Law:** transfer of government-funded technology outside Israel can require approval and payments. JFrog estimates the maximum potential payment at approximately $6 million; core R&D may also be constrained geographically. JFrog 2025 10-K, Israeli regulation discussion.
- **Privacy and data:** Israel’s Amendment 13, effective August 14, 2025, expanded regulatory and financial exposure. The EU Data Act became applicable September 12, 2025 and can affect portability and contract terms. Q3 2026 10-Q, regulatory risks around pp. 53–59.
- **AI regulation:** the EU AI Act is being phased in. JFrog says a proposed Digital Omnibus could defer some high-risk-system requirements; because that proposal was not final, the deferral cannot be treated as enacted law. Q3 2026 10-Q, p. 53.
- **Export and sanctions controls:** downloadable encryption and security software is subject to EAR, OFAC and similar regimes. JFrog says it is enhancing procedures and disclosed no known material violation. Q3 2026 10-Q, pp. 62–63.
- **Israel concentration:** armed conflict, reserve-duty call-ups and regional escalation can disrupt the company’s largest employee location and R&D base.

## Outside evidence and contrary leads

Outside material was used only to identify questions, not to set assumptions.

Anonymous practitioners on Reddit alleged substantial Artifactory price increases, bundle pressure and movement toward AWS CodeArtifact or other alternatives. These reports have no verified sample, contract evidence or population denominator. They are anecdotal leads rather than facts. [r/devops, “Alternatives to JFrog Artifactory,” 2025](https://www.reddit.com/r/devops/comments/1lg66wp/alternatives_to_jfrog_artifactory/); [r/devops, “JFrog Artifactory alternatives in 2025”](https://www.reddit.com/r/devops/comments/1jeuuo9/jfrog_artifactory_alternatives_on_2025/).

Primary evidence partly supports the underlying risk but not the specific allegations: JFrog says customers have no obligation to renew, competitors can bundle lower-cost offerings, and price pressure could harm results. The primary filings do not disclose the alleged percentage price increases or migration rates.

[Gartner Peer Insights](https://www.gartner.com/reviews/market/devops-platforms/vendor/jfrog) reviews included favorable comments on universal package support and critical comments on data cost and search usability. Indeed showed only 11 reviews and a 2.9/5 rating, while other employee-review sites reported materially different scores. These small, self-selected samples cannot establish customer satisfaction, culture or abnormal employee attrition.

BleepingComputer reported exploitation of the Artifactory vulnerability. The material fact was independently verified against JFrog’s advisory, NVD and JFrog’s subsequent SEC filing; the press report is not the evidentiary basis.

## Required closing tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Period | FY ended 12/31/25 | 9M ended 9/30/26 | 9M ended 9/30/25 | 12M ended 9/30/26 |
| Revenue ($m) | 531.840 S | 496.919 S | 386.534 S | **642.225 D** |
| Net income/(loss) attributable to common ($m) | (71.819) S | (5.879) S | (56.609) S | **(21.089) D** |
| D&A ($m) | 24.503 S | 15.142 S | 18.931 S | **20.714 D** |
| Capital expenditure ($m) | 3.460 S | 7.200 S | 2.620 S | **8.040 D** |
| Working-capital cash contribution ($m) | 42.262 D | 36.300 D | 21.990 D | **56.572 D** |
| Working-capital investment ($m; negative = cash source) | (42.262) D | (36.300) D | (21.990) D | **(56.572) D** |
| Net borrowing ($m) | — S | — S | — S | **— D** |
| Raw owner cash flow ($m) | — | — | — | **48.157 D** |
| SBC expense ($m) | 156.657 S | 120.997 S | 115.714 S | **161.940 D** |
| Interest income ($m) | 26.500 S | 23.300 S | 19.400 S | **30.400 D** |

Sources: [JFrog 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), pp. 71 and 74; [JFrog Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), pp. 4 and 8.

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Whole company — one operating/reportable segment | $531.840m | $428.488m | $(91.853)m operating loss; CODM segment-profit measure was $(71.819)m net loss | $(91.098)m operating loss; CODM segment-profit measure was $(69.236)m net loss |
| Unallocated costs | None separately reported | None separately reported | Included above | Included above |

Source: [JFrog 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), Note 17, pp. 98–99. All amounts are **S**.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Embedded artifact repository, metadata, security policies and release controls | Whole company | Switching costs and lock-in | Retained/captive demand and an installed base into which additional security, cloud and governance products can be sold | Moving repositories requires transferring binaries, indexed metadata and evidence; rebuilding permissions, policies, tokens, CI/CD and security integrations; validating release integrity; and retraining operating teams. These costs and risks exist in installed deployments now. Q3 2026 NDR of 124% and the predominance of existing-customer growth corroborate retention but are results, not the barrier itself. | Ends for a customer when the repository, metadata, policies and integrations have been migrated, validated and the JFrog deployment decommissioned. Bundled cloud/GitHub/GitLab alternatives, migration tools, open standards, pricing pressure, technology change or a severe trust failure can accelerate that event. | **Structural:** continues beyond year 10 for customers whose installed repository remains the system of record, but can erode account by account through migration or security-driven displacement. |

Primary support: [JFrog 2025 10-K](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), product architecture and competition, pp. 6–16; [JFrog Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm), operating metrics. Evidence against durability: JFrog Q3 2026 10-Q, cybersecurity and competition risks around pp. 49–52.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Universal package support, hybrid deployment and platform breadth | Product merit: valuable, but competitors can build or bundle comparable functions | Product adoption, win rate and outcome assumptions |
| AI Catalog, AppTrust, Runtime and other new offerings | Contingent or unproven: limited disclosed revenue and no durable economic evidence | Outcome probability and product-attach assumptions |
| Patents, copyrights and trade secrets | Capability/unproven: the company says it holds IP, but discloses no patent-by-patent expiry or demonstrated rent, and acknowledges design-around/enforcement risk | Legal risk and outcome probability, not terminal return |
| Package catalog exceeding four million packages and security research | Capability/product merit: much underlying vulnerability and package data is public; no measured unique accuracy or price premium was disclosed | Security attach, R&D productivity and switching-cost reinforcement |
| Brand and security trust | No measured preference or price premium; exploited 2026 vulnerabilities provide direct contrary evidence | Churn, remediation, reputation and outcome risk |
| Customer count, Fortune 100 penetration, NDR, ARR cohorts, RPO and revenue growth | Result mistaken for cause | Evidence of current scale and retention; forecast baselines |
| Approximately 77%–80% gross margin | Result mistaken for cause; does not establish a cost rivals cannot match | Unit economics and terminal-margin evidence |
| Scale | No demonstrated cost advantage; GitLab reported a higher gross margin, and hyperscalers operate at far greater scale | Competitive pressure and operating leverage |
| Open-source editions and developer community | Head start/distribution merit, but the channel is not exclusive and can support alternatives | Customer acquisition and outcome probability |
| Cloud, Hugging Face and security integrations | Support rivals can obtain; most relationships and APIs are non-exclusive | Distribution and product adoption |
| Public-cloud infrastructure | Support rivals can obtain and a source of supplier power; AWS, Azure and GCP also compete | Gross margin, commitments and supplier risk |
| Recurring subscriptions, product breadth and RPO | Cushion/diversification: improve visibility but do not stop switching or entry | Forecast visibility and downside resilience |
| $880.9 million cash and investments with no debt | Cushion/funding, not a structural funding advantage available only to JFrog | Excess-asset value, acquisition capacity and downside resilience |
| Founders, engineers, culture and R&D spending | Capability claim without a demonstrated result rivals cannot reproduce | Execution and outcome probability |
| First-mover/category-creator status | Head start; no exclusive channel or legal right preserves it | Adoption and competitive risk |
| Installed base standing alone | Result mistaken for cause; only the customer-specific migration burden qualifies as the barrier | Evidence supporting the switching-cost moat |
| Network effects | Not established: adding one customer does not clearly increase product value for other customers, and rivals can use the same open package standards | Nowhere as a moat |
| Efficient scale | Not established: the filing describes fragmented competition and continuing entry | Competitive intensity |
| Counter-positioning | Not established: GitHub, GitLab and cloud incumbents already offer overlapping products | Competitive intensity |
| Structural funding advantage | Not established: JFrog’s cash came from ordinary equity/capital-market access that peers can also obtain | Funding and dilution |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Did the 2026 Artifactory vulnerability cause churn, concessions or slower self-managed/hybrid expansion? | JFrog says earlier-2026 vulnerabilities were exploited, including hybrid environments; no financial effect was quantified. [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), cybersecurity risk around p. 49; [JFrog advisory](https://docs.jfrog.com/releases/docs/jfrog-security-advisories), CVE-2026-82329. | Renewal, gross-retention, win/loss and remediation-cost disclosure split between SaaS, self-managed and hybrid customers |
| How durable is the 124% NDR, and how much comes from usage, price, cloud migration or cross-selling? | NDR was 124%, and $96.3m of the $110.385m 9M revenue increase came from existing customers. JFrog does not disclose gross retention or the components of NDR. Q3 results pp. 1–2; Q3 10-Q MD&A. | Cohort revenue bridges, gross retention, price/volume disclosure and product-level ARR |
| What are customer acquisition cost, payback and cloud contribution margin? | Gross margin and customer counts are disclosed, but acquisition spending, churn and hosting margin by deployment are not. Cloud was 57% of Q3 revenue and hosting cost increased $11.5m in 9M. Q3 10-Q, cost-of-revenue and MD&A tables. | New-logo ARR, sales productivity, cohort gross margin, provider costs and customer-support costs |
| Did Vdoo, Upswift and Qwak earn adequate returns? | Aggregate consideration exceeded $486m and goodwill reached about $371.5m, but acquired-product revenue and cash flow are not separated. JFrog 2021 and 2024 acquisition notes; Q3 2026 goodwill note. | Product-level revenue, retention, gross margin, cash flow or eventual impairment data |
| Can buybacks offset SBC dilution without consuming operating liquidity? | Cover shares grew 23.50% from December 2022 to September 2026; SBC was 24.35% of 9M 2026 revenue; only $2.0m of the $300m authorization had been used. Q3 2026 10-Q, equity note. | Actual quarterly repurchases, award grants, vesting and diluted-share progression |
| How concentrated are cloud-infrastructure purchases and what pricing resets are pending? | JFrog identifies major providers and $245.0m of purchase commitments but not provider-level exposure. Q3 2026 10-Q, Notes 9–10 and supplier-risk discussion. | Provider-level commitments, renewal dates and gross-margin sensitivity |
| How much of the $880.9m cash and investments is freely distributable, and what minimum balance is truly required? | Restricted cash is separately disclosed; foreign-subsidiary earnings and a possible repatriation tax are disclosed, but asset location is not. 2025 10-K Note 14; Q3 2026 balance sheet. | Legal-entity cash schedule, repatriation analysis and board capital-allocation policy |
| Will AI increase governed artifact/model volume or allow customers to consolidate onto competing suites? | JFrog has introduced AI Catalog, ML products and governance features, while GitHub, GitLab and hyperscalers can bundle adjacent tools. Current filings do not disclose AI-product ARR or usage. | AI-specific ARR, artifact volumes, retention, competitive win/loss data and customer migrations |
| How resilient is R&D execution to Israel-related disruption? | About 950 of 1,800 employees were in Israel and more than half of employees were in R&D. 2025 10-K, pp. 16 and 47. | Attrition, reserve-duty effects, development-cycle metrics and geographic workforce changes |