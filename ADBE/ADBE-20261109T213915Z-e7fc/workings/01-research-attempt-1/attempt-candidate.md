# Adobe Inc. (ADBE) — research-stage report

All dollar figures are USD millions unless stated otherwise. “Sourced” means transcribed from a primary source; “derived” means calculated from cited inputs; “judgment” means an analytical choice. No market price, analyst estimate, outcome, probability, or reverse DCF enters this report.

The calculations are reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261109T213915Z-e7fc/workings/01-research-baseline.ps1:1). The script first passed `100 + 25 - 10 = 115`, then used decimal arithmetic and assertions for the material calculations.

## Valuation date and security

The shell returned **November 9, 2026, 15:50 CST**; that is the valuation date.

The security is **Adobe Inc. common stock, $0.0001 par value**, ticker **ADBE**, listed on the **Nasdaq Global Select Market**. Adobe has one publicly traded common class; each share has one vote. The valuation is therefore tied to that common class. [Adobe, FY2025 Form 10-K, cover page](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [Adobe, Q3 FY2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [Adobe, 2026 proxy, “Voting Securities”](https://www.sec.gov/Archives/edgar/data/796343/000079634326000043/adbe-20260227.htm).

## Baseline financial evidence

### Five-year operating history

Amounts are sourced; ratios are derived. Working-capital investment is the negative of Adobe’s cash-flow-statement changes in receivables, prepaid and other assets, payables, accrued and other liabilities, income taxes payable, and deferred revenue. A positive amount is a cash use; a negative amount is a release.

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 15,785 | 88.18% | 36.76% | 30.55% | 788 / 4.99% | 348 / 2.20% | (292) / (1.85%) | 1,090 / 6.91% |
| 2022 | 17,606 | 87.70% | 34.64% | 27.01% | 856 / 4.86% | 442 / 2.51% | (336) / (1.91%) | 1,440 / 8.18% |
| 2023 | 19,409 | 87.87% | 34.26% | 27.97% | 872 / 4.49% | 360 / 1.85% | 355 / 1.83% | 1,718 / 8.85% |
| 2024 | 21,505 | 89.04% | 31.35% | 25.85% | 857 / 3.99% | 183 / 0.85% | (144) / (0.67%) | 1,833 / 8.52% |
| 2025 | 23,769 | 89.27% | 36.63% | 30.00% | 818 / 3.44% | 179 / 0.75% | (605) / (2.55%) | 1,942 / 8.17% |

Sources: Adobe Forms 10-K for [FY2021](https://www.sec.gov/Archives/edgar/data/796343/000079634322000032/adbe-20211203.htm), [FY2022](https://www.sec.gov/Archives/edgar/data/796343/000079634323000007/adbe-20221202.htm), [FY2023](https://www.sec.gov/Archives/edgar/data/796343/000079634324000006/adbe-20231201.htm), [FY2024](https://www.sec.gov/Archives/edgar/data/796343/000079634325000004/adbe-20241129.htm), and [FY2025](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm), Item 8, Consolidated Statements of Income and Cash Flows, and stock-compensation footnotes.

Reported margins stayed unusually high, but SBC rose from 6.91% of revenue in FY2021 to approximately 8%–9% thereafter. Capex fell sharply after FY2022, while subscription billing commonly released working capital. These are historical results, not proof of a barrier to competition.

### Segment and customer-group history

Adobe reported Digital Media, Digital Experience, and Publishing and Advertising through FY2025. Revenue and gross margin are sourced.

| Fiscal year | Digital Media revenue / GM | Digital Experience revenue / GM | Publishing & Advertising revenue / GM |
|---|---:|---:|---:|
| 2021 | 11,520 / 96% | 3,867 / 66% | 398 / 71% |
| 2022 | 12,842 / 96% | 4,422 / 66% | 342 / 70% |
| 2023 | 14,216 / 95% | 4,893 / 67% | 300 / 71% |
| 2024 | 15,864 / 96% | 5,366 / 70% | 275 / 68% |
| 2025 | 17,649 / 95% | 5,864 / 72% | 256 / 67% |

Sources: [FY2023 10-K, Note 2, segment revenue and gross profit table](https://www.sec.gov/Archives/edgar/data/796343/000079634324000006/adbe-20231201.htm) for FY2021–23; [FY2025 10-K, Note 2 and Item 7 segment discussion](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) for FY2024–25.

Beginning in FY2026, Adobe reorganized into a single operating segment and reports two subscription customer groups:

| Nine months ended | Creativity & Marketing Professionals | Business Professionals & Consumers | Total subscription |
|---|---:|---:|---:|
| August 28, 2026 | 13,577 | 5,540 | 19,117 |
| August 29, 2025 | 12,058 | 4,777 | 16,835 |

This presentation gives useful demand information but removes the separately reported Digital Media and Digital Experience profitability that previously helped assess their different economics. [Q3 FY2026 10-Q, Note 15, “Segment Information” and MD&A revenue tables](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

### Revenue quality and owner-cash bridge

Derived TTM subscription revenue is:

\[
22{,}904 + 19{,}196 - 16{,}915 = 25{,}185
\]

That is **96.98% of TTM revenue**. FY2025 subscription gross margin was a derived **91.15%**, from `$22,904 revenue − $2,027 cost`. [FY2025 10-K, Item 8, revenue and cost-of-revenue tables](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [Q3 FY2026 10-Q, Consolidated Statements of Income](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

The prescribed, unnormalized owner-cash bridge is:

\[
7{,}284\text{ net income}
+766\text{ D\&A}
-214\text{ capex}
-(-467)\text{ WC investment}
+243\text{ net borrowing}
=\mathbf{8{,}546}
\]

SBC is already expensed in net income and is **not added back**. This amount remains before other identified reinvestment and before any normalization of the one-offs below.

TTM cash acquisition reinvestment was:

\[
17 + 1{,}560 - 17 = 1{,}560
\]

Including this disclosed acquisition cash outflow produces **$6,986 million**. Both figures are raw bridges, not normalized owner cash flow. The treatment of recurring acquisitions belongs in the later modeling stage.

### Current company guidance

Adobe’s September 2026 guidance is a management target, not a research-stage forecast assumption:

- FY2026 revenue: **$26.576–$26.626 billion**.
- Creativity & Marketing Professionals subscription revenue: **$18.242–$18.272 billion**.
- Business Professionals & Consumers subscription revenue: **$7.470–$7.490 billion**.
- Ending ARR book-of-business growth: approximately **10.2%** from a $25.66 billion beginning balance.
- GAAP diluted EPS: **$18.12–$18.17**.

[Adobe, “Adobe Reports Record Q3 FY2026 Revenue,” Exhibit 99.1, FY2026 targets table](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).

### Non-recurring and separately identified items

| Period | Item | Amount | Statement location and treatment |
|---|---|---:|---|
| FY2021 | No separately disclosed material impairment, restructuring, settlement, or disposal gain identified | — | This does not prove the absence of immaterial items below disclosure thresholds. |
| FY2022 | No separately disclosed material item identified | — | Same limitation. |
| FY2023 | Federal kickback settlement | 3 | Government settlement amount; Adobe did not separately identify its income-statement line or establish a normalization amount. [DOJ, June 29, 2023](https://www.justice.gov/archives/opa/pr/adobe-inc-agrees-pay-3-million-settle-kickback-allegations-involving-federal-software-sales). |
| FY2024 | Figma acquisition termination fee | 1,000 | Separate operating-expense line. [FY2025 10-K, Item 7 and Item 8](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm). |
| FY2024 | Lease-related impairment | 78 | General and administrative expense; Note 7 lease disclosure. Same filing. |
| FY2025 | No separately quantified material item identified | — | Adobe disclosed a loss-contingency reversal affecting comparisons but did not provide enough information to calculate a standalone adjustment. |
| 9M FY2026 and TTM | Loss contingency covering the consumer settlement and other legal matters | 92 | General and administrative expense / segment reconciliation. The filing does not allocate the $92 million among the matters. |
| 9M FY2026 and TTM | Publishing and Advertising goodwill impairment | 70 | General and administrative expense / segment reconciliation. |
| 9M FY2026 and TTM | Acquisition-related expenses | 25 | Separately presented in the single-segment reconciliation. |

The last three figures are from [Q3 FY2026 10-Q, Note 15, segment-profit reconciliation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). The Department of Justice separately described a proposed **$150 million** consumer settlement consisting of $75 million in monetary relief and $75 million of free services. That is not interchangeable with Adobe’s $92 million accounting contingency, which includes other matters and has no disclosed allocation. [DOJ, “Adobe Agrees to $150 Million Settlement…,” March 13, 2026](https://www.justice.gov/opa/pr/adobe-agrees-150-million-settlement-and-injunction-resolve-alleged-violations-restore-online).

### Balance sheet, excess assets, and debt

At August 28, 2026:

- Cash and equivalents: **$4,359 million**, sourced.
- Short-term investments: **$1,280 million**, sourced.
- Total liquid funds: **$5,639 million**, derived.
- Minimum operating cash: **$3,000 million**, judgment.
- Excess liquid assets: **$2,639 million**, derived.
- Current debt carrying value: **$1,597 million**, sourced.
- Long-term debt carrying value: **$4,766 million**, sourced.
- Total debt carrying value: **$6,363 million**, derived.
- Debt less excess liquid assets: **$3,724 million**, derived.

The $3 billion minimum is a judgment based on Adobe’s scale, working-capital timing, acquisitions, legal obligations, and a historical year-end cash balance that did not fall below approximately $3.844 billion during the reviewed period. It equals roughly 12% of TTM revenue. Adobe does not separately disclose an amount of restricted cash in these tables or cash by tax jurisdiction. The filing says foreign distributions generally qualify for U.S. tax exemption, but that does not establish that every dollar is immediately available without friction. [Q3 FY2026 10-Q, balance sheet, liquidity discussion, and income-tax note](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

Debt principal and maturities are:

| Instrument | Principal | Maturity |
|---|---:|---|
| 2.15% notes | 850 | February 2027 |
| 4.85% notes | 500 | April 2027 |
| 4.75% notes | 800 | January 2028 |
| 4.80% notes | 750 | April 2029 |
| 4.95% notes | 700 | January 2030 |
| 2.30% notes | 1,300 | February 2030 |
| 4.95% notes | 750 | April 2034 |
| 5.30% notes | 500 | January 2035 |
| Commercial paper | 250 par / 248 carrying | Within 397 days |

The company also had a **$1.5 billion undrawn revolving facility**. Management stated that it intended to refinance the current portion, creating refinancing exposure but not an immediate liquidity shortfall. [Q3 FY2026 10-Q, Note 14, “Debt”](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

### Diluted share-count proxy

The best-supported valuation-date proxy is **389.7 million diluted shares**, calculated once as the September 18, 2026 cover-page outstanding count of 389.2 million plus 0.5 million quarterly dilutive potential shares under the treasury-stock calculation. The 10.4 million anti-dilutive awards are excluded. Repurchases, exercises, and vesting after September 18 remain an unavoidable timing limitation. [Q3 FY2026 10-Q, cover page and Note 12, EPS table](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

## Company investigation

### Business model

Adobe sells cloud software, usage rights, support, and services through three broad product systems:

- Creative and marketing tools: Creative Cloud applications, Firefly, Adobe Express, and related collaboration and asset products.
- Document products: Acrobat, PDF creation and editing, e-signature, and document workflows.
- Enterprise experience products: Experience Platform, Experience Manager, Commerce, Journey Optimizer, Marketo, Workfront, analytics, and marketing workflow products.
- A small legacy Publishing and Advertising business remains but has declined to about 1% of FY2025 revenue.

Products are sold directly and through resellers, distributors, retailers, app stores, and enterprise partners. Contracts include cloud subscriptions, hosted and managed offerings, term licenses, usage-based services, perpetual licenses, support, consulting, and training. Subscription revenue is generally recognized ratably; product revenue is generally recognized when control transfers; services are recognized over time or as performed. [FY2025 10-K, Item 1, “Products and Services” and “Sales and Marketing”; Note 1, revenue recognition](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

Typical enterprise subscription periods are approximately one to 36 months, with negotiated pricing, service levels, and renewal terms. Adobe’s public individual terms provide that annual plans paid monthly can incur a fee equal to 50% of remaining contractual payments when cancelled more than 14 days after purchase; U.S. annual plans can convert to monthly renewal after the first year. [Adobe Subscription and Cancellation Terms, “Creative Cloud and Document Cloud Individuals”](https://www.adobe.com/legal/subscription-terms.html).

The operating drivers of owner cash flow are therefore:

- Paying users, enterprise seats, usage, and product mix.
- Price increases and the amount of AI functionality included versus sold through additional credits or tiers.
- Renewal and retention, including the effects of contract design.
- Cross-selling across creative, document, marketing, and data workflows.
- Sales and marketing cost, cloud hosting and AI inference cost, R&D, and SBC.
- Upfront billing, commissions, and deferred revenue, which drive working-capital releases.
- Acquisition spending and integration costs.

### Customers, contract economics, and suppliers

No individual customer accounted for 10% or more of revenue in FY2025, reducing single-customer risk. Large enterprises nevertheless have more bargaining power than individuals because contracts are negotiated, implementations are costly, and competitive tenders can cover several products. Individuals have little negotiated pricing power but can substitute free or lower-cost tools.

At FY2025 year-end, Adobe reported **$721 million** of capitalized contract-acquisition costs and **$282 million** of annual amortization. It uses a five-year expected benefit period. That accounting estimate supports the existence of multi-year customer relationships but is not itself customer lifetime value. Adobe does not disclose customer count, churn, cohort retention, CAC, contribution margin, or LTV by product. [FY2025 10-K, Note 2, contract balances and deferred contract costs](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

Adobe had **$6.821 billion** of purchase obligations, substantially involving hosting and data-center services. Royalty expense was $283 million, $259 million, and $246 million in FY2025–23. The filings warn that Adobe depends on third-party hosting, infrastructure, distribution platforms, models, and technology providers and does not have complete redundancy for every system. Supplier identities and concentration are not quantified, so no claim of purchasing-power advantage is supportable. [FY2025 10-K, contractual obligations and royalty expense disclosures; Item 1A infrastructure risks](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

### Unit economics and returns on capital

Adobe does not disclose enough information for customer-level unit economics. The best available aggregate diagnostics are:

- FY2025 subscription gross margin: **91.15%**, derived.
- FY2025 capex/revenue: **0.75%**, derived.
- TTM capex/revenue: **0.82%**, derived.
- TTM working-capital investment: **negative $467 million**, meaning a cash release.
- FY2025 reported aggregate ROIC diagnostic: **61.57%**, derived as follows:

\[
\text{Tax rate}=1{,}604/8{,}734=18.37\%
\]

\[
\text{NOPAT}=8{,}706(1-18.37\%)=7{,}107.14
\]

\[
IC_{2024}=14{,}105+5{,}628-7{,}886=11{,}847
\]

\[
IC_{2025}=11{,}623+6{,}210-6{,}595=11{,}238
\]

\[
ROIC=7{,}107.14/11{,}542.5=61.57\%
\]

This is an aggregate reported diagnostic, not normalized economic ROIC. It subtracts all cash and investments, does not capitalize internal R&D or customer acquisition, includes goodwill, and uses reported earnings affected by one-offs and deferred subscription economics.

### Industry and competition

Adobe participates in several overlapping markets rather than one measurable industry: professional creative tools, lightweight content creation, collaborative design, PDF and document workflows, e-signature, enterprise content management, customer-data platforms, analytics, marketing automation, commerce, and generative AI.

Adobe itself warns that these markets are intensely competitive, change rapidly, and often have limited barriers to entry. AI can reduce the learning and production cost that historically favored feature-rich incumbent tools. [FY2025 10-K, Item 1, “Competition,” and Item 1A AI and competitive risks](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

A defensible common-denominator market-share series is unavailable: competitors define categories and revenue differently, private companies do not provide audited category revenue, and Adobe increasingly bundles products. Reported “share” claims are therefore omitted.

Relevant competitor economics include:

| Company | Primary evidence and economics | Interpretation |
|---|---|---|
| Figma | FY2025 revenue $1.056 billion, up 41%; gross profit $870 million, about 82%; GAAP operating loss $1.290 billion, heavily affected by SBC; company-adjusted operating income $129.5 million. It reported 13,861 customers above $10,000 ARR and 1,405 above $100,000. [Figma FY2025 10-K](https://www.sec.gov/Archives/edgar/data/1579878/000162828026009228/fig-20251231.htm), Business and financial statements; [FY2025 earnings release](https://www.sec.gov/Archives/edgar/data/1579878/000162828026009024/fy25pressrelease.htm). | Demonstrates meaningful collaborative-design scale and enterprise penetration, but not Adobe-wide market share. |
| Canva | Self-reported approximately 260 million monthly users and $3.5 billion annual revenue; it also made Affinity’s professional tools free. [Canva, “2025 Year in Review”](https://www.canva.com/newsroom/news/canva-2025-wrap/). | Private, unaudited figures; nevertheless evidence of scaled low-cost substitution. |
| Salesforce | FY2026 total revenue $41.525 billion, subscription revenue $39.388 billion, operating margin about 20%, and Marketing and Commerce subscription revenue $5.428 billion. [Salesforce FY2026 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), revenue disaggregation and income statement. | A large, well-funded competitor for enterprise marketing budgets and data/workflow control. |

Other product-overlap rivals include Microsoft, Google, Apple, DocuSign, OpenAI, Midjourney, Blackmagic, HubSpot, Oracle, and numerous open-source tools. That roster is an industry judgment based on product overlap, not a sourced market-share claim.

Entry is easiest in narrower browser-based, mobile, and AI-native workflows. Full professional and enterprise-suite replication is harder because file compatibility, integrations, workflow redesign, security review, training, and migration take time. Substitution can nevertheless occur product by product without replacing the entire Adobe suite.

### Management and capital allocation

Shantanu Narayen remains CEO at the valuation date. Adobe announced that Digital Experience President **Anil Chakravarthy will become CEO on December 1, 2026**, while Narayen will become executive chair. [Adobe, September 8, 2026 succession announcement](https://www.sec.gov/Archives/edgar/data/796343/000079634326000144/adbeex9918-k9826.htm).

CFO Dan Durn resigned effective June 15, 2026. Long-serving finance executive Steven Day is interim CFO. [Adobe Form 8-K, June 8, 2026](https://www.sec.gov/Archives/edgar/data/796343/000079634326000109/adbe-20260608.htm). Simultaneous CEO and CFO transitions raise execution and capital-allocation monitoring needs.

Cash use has been dominated by repurchases:

- FY2021–25 repurchases: **$35.681 billion**, sourced and summed.
- Nine months FY2026: **$6.821 billion**.
- Cumulative reviewed-period cash use: **$42.502 billion**, derived.
- Diluted weighted-average shares fell from 481.0 million in FY2021 to 427.0 million in FY2025, an **11.23%** reduction.
- The nine-month FY2026 open-market average was a derived **$261.30 per share**, from $6.820 billion divided by 26.1 million shares.
- Adobe pays no dividend.

The share reduction is materially smaller than the cash outlay might suggest because employee issuance and SBC offset repurchases. Repurchases also increased balance-sheet leverage. [FY2021–25 Forms 10-K; Q3 FY2026 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

Acquisition evidence is mixed:

- Adobe paid a **$1 billion termination fee** after the Figma transaction failed.
- It acquired Semrush in April 2026 for **$1.874 billion**. Allocated goodwill was **$1.251 billion**, or a derived 66.8% of consideration; acquired technology and customer relationships were only $415 million and $107 million. Semrush’s post-acquisition results were not material enough to disclose separately. [Q3 FY2026 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).
- A **$340 million** Topaz Labs acquisition remained pending for expected Q4 closing. [Q3 FY2026 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

The proxy says 97% of CEO target compensation is at risk. Annual incentives use revenue, non-GAAP EPS, ARR, and net-new-sales measures; performance shares are split between relative TSR and net-new sales. Narayen’s FY2025 reported compensation was **$51.17 million**, including **$45.38 million** of stock awards. These incentives emphasize growth, adjusted earnings, and shareholder returns but do not directly measure acquisition returns or per-share owner cash flow. [Adobe 2026 proxy, “Compensation Discussion and Analysis” and Summary Compensation Table](https://www.sec.gov/Archives/edgar/data/796343/000079634326000043/adbe-20260227.htm).

### Governance and ownership

The 2026 proxy reports:

- Vanguard: **41.472 million shares / 10.17%**.
- BlackRock: **37.969 million / 9.31%**, but the disclosed ownership date traces to an older filing and is stale relative to the valuation date.
- Directors and executive officers as a group: **803,767 shares / less than 1%**.

There is no controlling holder. [Adobe 2026 proxy, “Security Ownership of Certain Beneficial Owners and Management”](https://www.sec.gov/Archives/edgar/data/796343/000079634326000043/adbe-20260227.htm).

Adobe reported no related-person transaction exceeding $120,000 since the beginning of FY2025. The board combined the CEO and chair roles under Narayen, offset in part by lead independent director Frank Calderoni; Narayen’s move to executive chair means continuing influence after the CEO transition.

KPMG has audited Adobe since 1983. It issued unqualified opinions on the FY2025 financial statements and internal control, and management reported effective disclosure controls. FY2025 auditor fees were $8.984 million for audit, $1.504 million audit-related, and $0.877 million tax, totaling $11.364 million. No auditor disagreement was disclosed. The clean opinions are positive evidence; the 43-year tenure is a governance-monitoring consideration, not evidence of a reporting defect. [FY2025 10-K, KPMG reports](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [2026 proxy, “Ratification of Independent Registered Public Accounting Firm”](https://www.sec.gov/Archives/edgar/data/796343/000079634326000043/adbe-20260227.htm).

### Litigation and regulation

The most material current matters are:

- Adobe agreed to a proposed $150 million federal settlement over Restore Online Shoppers’ Confidence Act allegations concerning subscription disclosures, cancellation flows, and early-termination fees. The proposed order requires clearer disclosures and easier cancellation. This directly attacks aggressive retention practices, though it does not establish that ordinary product retention is involuntary. [DOJ settlement release](https://www.justice.gov/opa/pr/adobe-agrees-150-million-settlement-and-injunction-resolve-alleged-violations-restore-online); [Q3 FY2026 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).
- A securities class action had been dismissed but was on appeal; related derivative cases were stayed. The possible loss cannot be established from the filing.
- EU AI Act Article 50 transparency duties became applicable August 2, 2026. Providers must support machine-readable identification of synthetic content; a limited transition for systems already on the market ends December 2, 2026. Penalties can reach €15 million or 3% of worldwide annual turnover. [European Commission, “Transparency obligations under Article 50 of the AI Act”](https://digital-strategy.ec.europa.eu/en/faqs/transparency-obligations-under-article-50-ai-act).
- GDPR, U.S. state privacy laws, the EU Digital Services Act, and Data Act portability requirements increase compliance cost and can weaken data or workflow lock-in.
- Copyright ownership, training-data provenance, and output liability remain unsettled for generative AI. Adobe offers IP indemnification only for eligible enterprise offerings and subject to contractual conditions; this is narrower than a universal guarantee. [Adobe Generative AI Product Specific Terms, April 23, 2026](https://www.adobe.com/cc-shared/assets/pdf/legal/servicetou/adobe-generative-ai-product-specific-terms-en-us-20260423.pdf).

### Outside views and contrary evidence

These sources were used only to identify issues; none supplied an outcome, probability, valuation assumption, rating, target, or market quote.

- Practitioner discussions describe substantial Illustrator and workflow-specific migration friction while also showing active movement to Affinity, Canva, and other alternatives. These are self-selected anecdotes, not retention statistics. [Reddit, “My leaving Adobe saga”](https://www.reddit.com/r/Affinity/comments/1p0xhre/my_leaving_adobe_saga/); [Reddit, “Why I’m/we’re leaving Adobe”](https://www.reddit.com/r/graphic_design/comments/1lujcxc/why_im_were_leaving_adobe/).
- Reuters reported investor skepticism about the pace and economics of AI monetization. The investable opinion is excluded; the underlying issue is independently confirmed by Adobe’s own warning that AI may increase costs, disrupt pricing, and fail to monetize as expected. [Reuters report reproduced by Investing.com](https://www.investing.com/news/stock-market-news/adobe-shares-slide-as-investors-skeptical-of-quicker-aiadoption-returns-4095331); [Adobe FY2025 10-K, Item 1A](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).
- Employee reviews average about 4.1/5 across more than 10,000 submissions, but self-selection and inability to compare like-for-like teams make this unsuitable evidence of a talent moat. [Glassdoor Adobe reviews](https://www.glassdoor.co.uk/Reviews/Adobe-Reviews-E1090.htm?sort.ascending=false&sort.sortType=OR).
- Trade commentary describes Canva’s movement toward professional workflows. The important underlying facts—scale and the free Affinity offering—were verified against Canva’s company disclosure. [Creative Bloq, “Canva isn’t a joke anymore”](https://www.creativebloq.com/design/canva-isnt-a-joke-anymore); [Canva 2025 review](https://www.canva.com/newsroom/news/canva-2025-wrap/).

All linked sources were retrieved November 9, 2026, approximately 15:39–15:50 CST. SEC filing locators are the cited cover page, item, statement, note, or table; government and company-web locators are the titled section described above.

## Required closing tables

### Baseline

| Line | Latest fiscal year FY2025 | Current YTD, 9M FY2026 | Prior-year YTD, 9M FY2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue — sourced inputs; derived TTM | 23,769 | 19,776 | 17,575 | **25,970** |
| Net income attributable to Adobe — sourced inputs; derived TTM | 7,130 | 5,428 | 5,274 | **7,284** |
| D&A — sourced inputs; derived TTM | 818 | 582 | 634 | **766** |
| Capex — sourced inputs; derived TTM | 179 | 180 | 145 | **214** |
| Working-capital investment — derived from six sourced cash-flow lines; positive is a use | (605) | 274 | 136 | **(467)** |

Formula for every TTM line: latest fiscal year + current YTD − prior-year YTD. Sources: [FY2025 10-K, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [Q3 FY2026 10-Q, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Professional creative workflow captivity | Switching costs and lock-in | Retained professional and team demand and some price tolerance; size of premium is not disclosed | Installed native files, assets, plugins, scripts, collaboration processes, employee training, and team standardization make migration costly and risky. Practitioner reports provide corroborating but anecdotal evidence. | Ends where reliable interoperability, automated migration, AI-native creation, retraining, or a new production standard removes file and workflow friction | **Outcome-dependent**: holds only where Adobe applications remain embedded production standards |
| Enterprise Experience implementation captivity | Switching costs and lock-in | Higher renewal likelihood and opportunity to cross-sell data, content, analytics, and workflow products | Customer-specific data models, integrations, configurations, security approvals, trained staff, and implementation work create monetary and operational migration cost | Ends at contract renewal if composable tools, agents, portability regulation, or a competing platform reduces integration and migration cost | **Outcome-dependent**: depends on Adobe retaining control of material workflows rather than becoming a replaceable application layer |
| Existing issued patents and trade secrets | Protected IP | Blocks exact copying of some implemented technology and can support differentiated features or licensing | Legally issued patents, enforceable trade-secret protections, and confidentiality controls exist today | Ends at patent expiry or invalidation, loss of secrecy, successful design-around, or technological substitution; Adobe does not disclose a schedule tying material revenue to individual patents | **Outcome-dependent**: protection is real but too narrowly disclosed to support broad category exclusivity |

No current item is classified as structural beyond year 10 on available evidence. Later growth, margin, reinvestment, and terminal-return assumptions should rely only on the barriers above and should explicitly model their erosion channels.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| PDF ubiquity | Support rivals can obtain: Adobe transferred PDF standard control to ISO; ISO 32000-2 is an open international standard. [ISO 32000-2:2020](https://www.iso.org/standard/75839.html); [Adobe PDF accessibility and standards history](https://www.adobe.com/accessibility/pdf.html) | Product demand and document-workflow switching costs, but not an exclusive network effect |
| Creative Cloud integration or “ecosystem” by itself | Result mistaken for cause | Only evidenced migration, training, file, and integration costs count under the switching-cost moat; integration alone is product merit |
| Brand, trust, and category leadership | Contingent or unproven: no measured price premium or controlled preference evidence was disclosed | Customer-acquisition efficiency and outcome probability; consumer-settlement evidence is an erosion risk |
| Firefly quality, commercial safety, and indemnification | Product merit and contingent claim; indemnification is plan- and contract-specific, while rivals can also license content | AI adoption, pricing, legal cost, and outcome probability |
| Adobe Stock and customer first-party data | Support rivals can obtain or data the customer controls; exclusive access sufficient to block competitors was not demonstrated | Product quality and AI economics |
| Content Credentials/C2PA | Support rivals can obtain because it is an open industry standard | Trust, compliance, and product merit |
| R&D, talent, culture, and management experience | Capability claim without a demonstrated result competitors cannot match | Execution risk and operating expense |
| Total addressable market and generative-AI demand | Market opportunity, which also attracts entrants | Revenue opportunity and competitive intensity |
| Cash, recurring revenue, and product breadth | Cushion or diversification | Funding capacity, resilience, and risk—not competitive exclusion |
| Cloud, model, app-store, and channel partnerships | Support rivals can obtain; they can also create supplier dependence | Supplier, distribution, cost, and interruption risk |
| Installed base, ARR, revenue growth, retention, margins, and market position | Results mistaken for causes | Historical calibration; only the specific barrier producing each result can support a moat |
| Adobe’s head start in PDF and professional creative tools | Head start; temporary unless preserved by a current barrier | Captured only through switching costs or protected IP |
| Network effects from users, communities, templates, or plugins | Contingent or unproven: evidence does not show that each added user creates exclusive incremental value rivals cannot reproduce or access | Outcome probability; no independent network-effect moat |
| Cost advantage or efficient scale | Not established: high gross margin is a result, and Adobe itself reports limited entry barriers and scaled competitors | Margin history only; cannot support terminal returns without evidence of exclusive lower unit cost |
| Counter-positioning | Not established: Adobe is an incumbent actively adopting subscriptions, web tools, freemium products, and generative AI | Nowhere as a moat |
| Structural funding advantage | Not established; Adobe borrows in ordinary capital markets and has no float, captive financing, or state backing | Funding and refinancing risk only |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can Adobe monetize generative AI faster than inference, model, indemnification, and cannibalization costs rise? | Adobe reports continued revenue and ARR growth but warns that AI may increase cost, disrupt pricing, and fail to monetize; outside commentary highlights the same issue. [FY2025 10-K, Item 1A](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [Q3 FY2026 earnings release](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm) | Product-level AI revenue, paid-credit usage, inference cost, gross margin, retention, and cohort ARPU |
| How durable is professional switching friction as AI and free Affinity/Canva tools lower learning and migration costs? | Adobe has integrated production workflows; practitioner accounts show both material migration difficulty and active switching. Canva reports scaled adoption and free Affinity tools. | Independent cohort retention, file-migration success, professional seat share, replacement surveys, and pricing elasticity |
| Is Experience Cloud producing returns commensurate with its sales and implementation burden? | Digital Experience gross margin rose from 66% in FY2021 to 72% in FY2025, but Adobe now combines operating-segment reporting and does not disclose retention or operating profit by customer group. | Standalone operating margin, net revenue retention, implementation cost, sales efficiency, and competitive win/loss disclosures |
| Will the single-segment reorganization obscure deterioration in either customer group? | FY2026 group subscription revenue remains disclosed, but separate Digital Media and Digital Experience profitability no longer is. [Q3 FY2026 10-Q, Note 15](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) | Consistent customer-group revenue, gross margin, operating contribution, ARR, and retention disclosures |
| Will Semrush earn an adequate return given that 66.8% of consideration was goodwill? | $1.874 billion consideration, $1.251 billion goodwill, and immaterial post-acquisition results were disclosed. | Standalone revenue, margin, cash flow, retention, integration costs, realized synergies, and impairment testing |
| Will Topaz strengthen protected AI capability or merely add substitutable product features? | A $340 million transaction remained pending; no acquired economics or purchase allocation was available. | Closing disclosures, identifiable technology value, revenue, margin, exclusivity, and evidence that rivals cannot reproduce the capability |
| What is the recurring legal and regulatory cost of Adobe’s subscription design and AI products? | Proposed $150 million consumer settlement, a $92 million broader accounting contingency, active AI transparency duties, and unresolved copyright/privacy exposure. | Final orders, allocation of booked losses, remediation expense, cancellation and retention data after rule changes, and subsequent claims |
| Can the new CEO and interim CFO maintain operating discipline through AI transition and acquisitions? | CEO succession begins December 1, 2026; the CFO role is interim; Narayen remains executive chair. | Permanent CFO appointment, reporting consistency, capital-allocation policy, integration milestones, and post-transition incentive design |
| Do repurchases create per-share value after employee issuance and leverage? | $42.502 billion was spent over the reviewed period while FY2021–25 diluted weighted-average shares fell 11.23%; debt increased and SBC remained approximately 8% of revenue. | Award issuance and vesting, repurchase prices, owner cash flow per share, debt trajectory, and board return thresholds |
| What are Adobe’s true customer-level economics? | Subscription gross margin is high and deferred contract-cost amortization uses a five-year benefit period, but Adobe does not disclose churn, CAC, LTV, or cohort contribution margins. | Audited customer counts, cohort retention, gross churn, CAC, sales payback, support/inference cost, and contribution margin by product and channel |