# Alphabet Inc. (NASDAQ: GOOGL) — Research Stage

All currency figures are USD millions unless stated otherwise.

- **SF** — sourced fact.
- **DA** — derived amount reproduced in the PowerShell workings.
- **J** — analytical judgment.
- **CG** — management guidance, not an independent forecast.
- Valuation outcomes, probabilities, market price, analyst targets, and reverse-DCF reasoning are deliberately excluded at this stage.

The reproducible calculations are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261113T000700Z-e10b/workings/01-research-baseline.ps1). It passes all TTM reconciliation checks; SHA-256: `959187682AB2C959A80EABBF9E8E5560A2C249205D18E803134C6A710AC81A2D`.

## Principal research findings

Alphabet remains economically dominated by Google Services: 80.0% of TTM revenue and substantially more than all consolidated operating profit before Alphabet-level costs. Search and other advertising alone generated 53.1% of TTM revenue; total advertising generated 68.6%. Google Cloud has become the second material profit pool, with FY2025 operating margin rising to 23.7% and nine-month 2026 operating margin to 35.1%. Other Bets remains a large loss center.

The reported TTM net income of $235.3 billion is not a sustainable cash-earnings proxy. It includes $129.6 billion of equity-security gains, while current reinvestment is historically exceptional: TTM capex was $159.8 billion, working-capital investment $30.5 billion, and acquisitions $34.3 billion. The resulting mechanical, unnormalized owner-cash-flow floor is $136.2 billion plus an undisclosed amount of FY2025 fourth-quarter acquired-intangible amortization. That amount still requires normalization for investment gains, legal items, taxes, acquisition spending, and the temporary components of working capital.

The balance sheet remains exceptionally liquid but has changed materially. At September 30, 2026, Alphabet had $265.1 billion of cash and marketable securities and $135.2 billion of nonmarketable securities, but also $127.5 billion face value of debt and exceptionally large infrastructure, energy, lease, and purchase commitments. Gross separately valued assets are $370.3 billion before debt, tax, and liquidity adjustments, using a $30 billion minimum operating-cash judgment.

The most defensible current competitive barriers are Google’s accumulated search data, control of major distribution points, YouTube’s creator-viewer network, Android/Play complements, cloud switching costs, advertising-marketplace scale, and hyperscale infrastructure. Several are now being directly weakened by court remedies, DMA enforcement, data-portability requirements, interoperability, AI substitution, and customer multi-homing. No independently demonstrated Other Bets moat currently qualifies under the requested test.

## Valuation date and security

**Valuation date: November 12, 2026.** This was read from the shell at `2026-11-12 18:23:01 -06:00`. [DA]

The security is **Alphabet Inc. Class A Common Stock**, par value $0.001, traded on the **Nasdaq Global Select Market** under **GOOGL**. Class A has one vote per share, Class B has ten votes per share, and Class C has no ordinary voting rights. The classes have the same economic and dividend rights. Any later per-share valuation should therefore be tied to the Class A security while using the total economic diluted share count across all classes. [S5, cover and Note 11; S6, cover and Note 10]

### Diluted share count

The October 21, 2026 cover-page counts were:

- Class A: 5,888 million.
- Class B: 827 million.
- Class C: 5,579 million.
- Total common outstanding: 12,294 million. [SF; S6, cover]

Nine-month 2026 diluted EPS included 131 million incremental RSU and contingent shares. The filing’s 24 million preferred-share effect is time-weighted and is not a point-date estimate. The 19 million mandatory-convertible preferred shares convert into approximately 43.0–53.8 million common shares based on their stated conversion ranges. [SF/DA; S6, Notes 10 and 12]

Accordingly:

- Point-date diluted range: **12,468.0–12,478.8 million shares**. [DA]
- Conservative count for later valuation work: **12,478.8 million shares**. [J]
- Capped calls may reduce actual economic dilution at specified conversion prices, but GAAP excludes that benefit until settlement. [SF; S6, Note 6]

## Baseline financial inputs

### TTM owner-cash bridge

The owner-cash bridge required by policy is:

| Component | Amount | Classification |
|---|---:|---|
| Net income available to common | 235,310 | DA |
| Plus known D&A floor | 28,915 | DA |
| Less capex | (159,804) | DA |
| Less working-capital investment | (30,491) | DA |
| Less identified acquisition reinvestment | (34,270) | DA |
| Plus net borrowing | 96,572 | DA |
| **Mechanical, unnormalized owner-cash-flow floor** | **136,232** | **DA** |

Exact owner cash equals **$136,232 million plus FY2025 fourth-quarter acquired-intangible amortization**, which Alphabet did not separately disclose. SBC is not added back because it is already included in net income as compensation expense.

This bridge is not normalized owner earning power. The largest required later adjustments are:

- $129,584 million of TTM equity-security gains.
- Legal charges and prior-period legal-accrual cash payments.
- The $34,270 million acquisition total, especially Wiz and Intersect.
- Working capital associated with TPU inventory, infrastructure expansion, and the $5.2 billion European Commission payment.
- The financing choice embedded in $96,572 million of net borrowing.

[S5, consolidated statements and Notes 3, 6, 7 and 13; S6, statements and Notes 3, 5, 6 and 13]

### D&A disclosure limitation

Alphabet separately discloses property-and-equipment depreciation but no longer supplies enough annual acquired-intangible amortization detail to establish exact comparable D&A for every year.

For the TTM bridge:

- TTM property-and-equipment depreciation: $27,995 million.
- Nine-month 2026 acquired-intangible amortization: $920 million.
- FY2025 fourth-quarter amortization: not separately disclosed.
- Exact TTM D&A: **$28,915 million plus the undisclosed FY2025 fourth-quarter amount**.

Known full D&A was $11,148 million in 2021 and $14,117 million in 2022. The five-year history below therefore uses property-and-equipment depreciation as the consistent disclosed proxy and does not pretend it is full D&A. [S1, Note 5; S2, Note 5; S5, Note 7; S6, Note 7]

### Five-year history

| Fiscal year | Revenue SF | Operating margin DA | Capex/revenue DA | P&E depreciation/revenue DA | Operating WC investment/revenue DA | SBC/revenue DA |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 257,637 | 30.55% | 9.56% | 3.99% | 0.35% | 6.09% |
| 2022 | 282,836 | 26.46% | 11.13% | 4.76% | 1.00% | 6.89% |
| 2023 | 307,394 | 27.42% | 10.49% | 3.89% | 1.42% | 7.19% |
| 2024 | 350,018 | 32.11% | 15.01% | 4.37% | 1.71% | 6.51% |
| 2025 | 402,836 | 32.03% | 22.70% | 5.25% | (0.95)% | 6.73% |

Underlying operating income, capex, depreciation, working-capital investment, and SBC are reproduced in the script from S1–S5.

The history shows a discontinuity in capital intensity: capex rose from approximately 10% of revenue in 2021–2023 to 15.0% in 2024 and 22.7% in 2025, before reaching 33.9% of TTM revenue. That is a historical fact, not evidence by itself that incremental returns will be high or low.

### TTM revenue mix

| Revenue stream | TTM amount DA | TTM revenue share DA |
|---|---:|---:|
| Google Search & other | 250,093 | 53.09% |
| YouTube ads | 43,528 | 9.24% |
| Google Network | 29,557 | 6.27% |
| Subscriptions, platforms, and devices | 53,163 | 11.28% |
| Google Cloud | 93,169 | 19.78% |
| Other Bets | 1,535 | 0.33% |
| Hedging gains | 53 | 0.01% |
| **Total** | **471,098** | **100.00%** |

Total advertising revenue was $323,178 million, or 68.6% of TTM revenue. [DA; S5, MD&A revenue table; S6, MD&A revenue table]

### Current management guidance

Alphabet’s October 28, 2026 guidance included the following:

- FY2026 capex remains expected at **$195–205 billion**.
- Management expects a “significant” further capex increase in 2027.
- Near-term Cloud margin will face costs from third-party capacity, depreciation, and data-center operations.
- TPU systems sales were expected to scale in the fourth quarter and become more meaningful during 2027.
- Fourth-quarter Services comparisons and foreign exchange were expected to be less favorable.
- Q3 capex was $51.4 billion, approximately 65% servers/network equipment and 35% data-center construction.
- Management cited TTM operating cash flow of $179.6 billion and company-defined free cash flow of $19.7 billion.

These are **CG**, not baseline assumptions chosen independently. Company free cash flow is also not the requested owner-cash definition. [S8, CFO prepared remarks and outlook]

## Non-recurring and normalization items

| Period | Item and amount | Financial-statement location | Treatment for later work |
|---|---|---|---|
| 2021 | Equity-security gain $12,380; debt-security loss $110 | Other income and expense | Volatile investment return; separate from operating earnings |
| 2022 | Equity-security loss $3,455; debt-security loss $2,064 | Other income and expense | Same |
| 2022 | $217 credit from reduction of an EC fine | G&A/legal | Remove from normalized operating expense |
| 2023 | Severance $2,088 and office-exit charges $1,845; total $3,933 | Cost of revenue $960; R&D $1,718; S&M $754; G&A $501 | Identified restructuring |
| 2023 | Additional accelerated rent/depreciation $269 | Operating expense; allocation not separately disclosed | Identified restructuring; allocation limitation |
| 2023 | Useful-life change reduced depreciation by approximately $3,900 | Depreciation/accounting estimate | Not cash income; relevant to D&A comparability |
| 2023 | Equity gain $392; debt-security loss $1,215 | Other income and expense | Separate from operating earnings |
| 2024 | Severance approximately $1,000 | Primarily Alphabet-level costs | Identified restructuring |
| 2024 | Office-space and accelerated rent/depreciation charges $796 | Primarily Alphabet-level costs | Identified restructuring |
| 2024 | Equity gain $3,714; debt-security loss $1,043 | Other income and expense | Separate from operating earnings |
| 2025 | EC ad-tech fine $3,500 | G&A/legal | Non-recurring legal item |
| 2025 | Privacy-settlement accrual $1,400 | G&A/legal | Non-recurring legal item |
| 2025 | Total legal and other G&A increase $6,200; residual not separately identified | G&A | Do not infer an amount beyond the two disclosed items |
| 2025 | Equity gain $24,080; debt-security gain $540 | Other income and expense | Separate from operating earnings |
| TTM | Equity gain $129,584; debt-security loss $475 | Other income and expense | Dominant net-income normalization item |
| TTM | PriceRunner judgment: $2,100 principal plus interest and costs | Q2 2026 G&A/legal | Appeal pending; identify separately |
| TTM | DMA fines $1,000 | Q3 2026 G&A/legal | Appeal pending; identify separately |
| TTM | $5,200 Android EC payment | Operating cash flow/working capital | Paid against a prior accrual; not a current-period income charge |
| TTM | Wiz and Intersect acquisitions, $34,270 net cash acquisition spending | Investing cash flow | Identified reinvestment; later treatment depends on normalized acquisition policy |

[SF except the TTM sums, which are DA; S1–S6, statements, MD&A, restructuring, investments, taxes and legal-contingencies notes]

No separately disclosed material operating asset-sale gain was found. Disclosed office-space impairment and accelerated-depreciation items are included above. Securities gains recur but are too volatile and non-operating to treat as normalized operating income.

## Balance sheet, debt, and excess assets

### Cash and investments at September 30, 2026

| Asset | Amount SF | Treatment |
|---|---:|---|
| Cash and cash equivalents | 56,334 | Operating cash plus surplus |
| Marketable debt securities | 118,380 | Separately valued liquid asset |
| Marketable equity securities | 90,384 | Separately valued; includes approximately $75.2 billion of SpaceX subject to short-term sale restrictions |
| Nonmarketable securities | 135,230 | Separately valued with liquidity/tax adjustment later |
| **Cash and marketable securities** | **265,098** | SF |
| **All listed cash/investments** | **400,328** | DA |

Nonmarketable securities included $128,169 million carried under the measurement alternative and $7,061 million of equity-method and other investments. The measurement-alternative balance is concentrated principally in one private company and is not a continuously observed fair value. [S6, Note 3]

A **$30 billion minimum operating cash balance** is a judgment based on Alphabet’s scale and year-end cash-equivalent balances of approximately $20.9 billion, $21.9 billion, $23.0 billion, $23.5 billion, and $30.7 billion from 2021 through 2025. [J based on S1–S5]

Therefore:

- Liquid excess cash plus marketable debt securities:  
  $56,334 + $118,380 − $30,000 = **$144,714 million**. [DA/J]
- Add marketable equity securities: $90,384 million.
- Add nonmarketable securities: $135,230 million.
- **Gross separately valued assets: $370,328 million**, before debt, taxes, sale restrictions, and liquidity discounts. [DA]

This construction excludes the SpaceX interest from the liquid subtotal and counts it once as a marketable equity security. The filings do not quantify a separate trapped or legally restricted foreign-cash balance; that unresolved amount should not be invented.

### Debt and maturities

At September 30, 2026:

- Face amount of debt: **$127,485 million**.
- Current carrying amount: **$1,016 million**.
- Long-term carrying amount: **$125,102 million**.
- No commercial paper was outstanding under the $25 billion program. [S6, Note 6]

| Instrument group | Face amount | Stated maturity range | Coupon/rate range |
|---|---:|---|---|
| 2020 USD notes | 9,000 | 2027–2060 | 0.80%–2.25% |
| 2025 USD notes | 22,500 | 2028–2075 | 3.88%–5.70% |
| 2025 EUR notes | 15,057 | 2028–2064 | 2.38%–4.38% |
| 2026 USD notes | 45,000 | 2028–2066 | 3.70%–6.50% |
| GBP notes | 7,287 | 2029–2126 | 4.13%–6.13% |
| CHF notes | 3,671 | 2029–2051 | 0.43%–1.87% |
| EUR notes | 10,228 | 2030–2063 | 3.20%–4.80% |
| CAD notes | 6,001 | 2031–2056 | 3.65%–5.00% |
| JPY notes | 3,659 | 2029–2066 | 1.97%–4.60% |
| AUD notes | 3,861 | 2029–2046 | 5.20%–6.90% |
| Other debt | 1,221 | Various | Various |

In October 2026, after the balance-sheet date, Waymo obtained a $5 billion non-recourse secured term loan due October 2032 at SOFR plus 5.25%. It should be included when later rolling debt forward and should not be netted against Alphabet operating assets without respecting its non-recourse structure. [S6, subsequent-events portion of Note 6]

Other fixed commitments include approximately $4.3 billion of undiscounted finance leases, $24.4 billion of operating leases, and $130.5 billion of leases not yet commenced. [S6, Notes 7 and 8]

## Company investigation

### Business model

#### Google Services

Google Services generated FY2025 revenue from:

- Search and other advertising.
- YouTube advertising.
- Google Network advertising.
- YouTube and other subscriptions.
- Google Play platform fees and content.
- Devices and related services.

Search advertising is primarily auction-priced through paid clicks and cost per click. YouTube and Network monetization also uses impressions and cost per impression. Subscriptions are generally recurring monthly or annual arrangements; Google Play principally earns net service fees. Devices are transactional hardware sales. [S5, Item 1 and MD&A]

The principal owner-cash drivers are query and viewing volume, commercial intent, click/impression pricing, advertiser returns, traffic-acquisition and content costs, subscription numbers and price, device mix, legal/distribution payments, and infrastructure requirements.

FY2025 Search paid clicks grew 6% and cost per click grew 7%. For the first nine months of 2026, clicks grew 11% and cost per click grew 4%. Network impressions fell 11%, while cost per impression rose 11%. These are growth indices rather than disclosed absolute unit economics. [S5 and S6, MD&A advertising-revenue discussion]

#### Google Cloud

Google Cloud includes:

- Google Cloud Platform consumption and subscription services.
- Workspace subscriptions.
- Enterprise services.
- Beginning in 2026, material sales of TPU systems.

Longer-term contracts generally contain consumption, subscription, committed-spend, or enterprise-service components. Remaining performance obligations were $567.7 billion, of which $560.8 billion related to Cloud; management expected more than 55% to be recognized within 24 months. [S6, Note 2]

Comparison with prior backlog is impaired because Alphabet changed the definition during 2026 to include contracts of one year or less. The total also included $16.8 billion related to Crux, a related party. Backlog is therefore not equivalent to independently priced, non-cancellable recurring revenue. [S6, Notes 2 and 12]

#### Other Bets

Other Bets principally includes Waymo autonomous transportation and other early-stage internet and technology businesses. Revenue is small relative to Alphabet, while losses are large. Segment disclosures do not provide paid rides, revenue per ride, fleet utilization, insurance cost, or capital per deployed vehicle. [S5, Note 15; S6, Note 15]

### Industry and competitors

#### Search and digital advertising

A U.S. district court found Google’s general-search share was approximately 89.2% overall and 94.9% on mobile, and that scale, distribution, data, and default arrangements create substantial entry barriers. The court record found Google paid more than $26 billion for defaults during 2021. [S9, liability findings; S13, appellate brief, liability summary]

The industry is nevertheless changing through:

- Generative AI assistants and answer engines.
- Vertical search on retail, travel, social, and marketplace sites.
- Regulatory restrictions on defaults and data use.
- Publisher concern about zero-click results and reduced referral traffic.
- Advertiser demand for measurable conversion economics.

The December 2025 final judgment restricts tying of Search and Chrome to Play or other applications, limits default arrangements, and requires specified search-index, user-side data, and search/ad-syndication access. Appeals are pending, but compliance obligations currently exist. [S10, §§III–VI; S11, remedy summary]

Meta, Amazon, Microsoft, TikTok, retail media networks, and independent ad-technology providers compete for advertiser budgets. A secondary eMarketer estimate placed Google at 26.4% and Meta at 26.8% of worldwide digital advertising revenue in 2026. This is outside evidence used only to frame the competitive question; it is not an outcome input. [S15]

#### Cloud

The hyperscale cloud market is concentrated around AWS, Microsoft Azure, and Google Cloud, with Oracle and specialized GPU “neoclouds” behind them. Synergy Research, a secondary source, estimated Q2 2026 shares of approximately 28% AWS, 20% Azure, and 15% Google Cloud. [S14]

Observable segment economics are not perfectly comparable:

- Google Cloud Q3 2026 operating margin: approximately 36.2%. [DA; S6]
- AWS Q3 2026 operating margin: approximately 38.7%. [DA; S17, segment table]
- Microsoft FY2026 Intelligent Cloud margin: approximately 41.3%, but that segment includes server products and support and is not a clean Azure comparison. [DA; S18, segment table]

Cloud remains capital intensive and customers can multi-cloud, but data migration, application refactoring, training, security accreditation, and committed-spend contracts create meaningful switching friction.

#### Video and subscriptions

YouTube competes with TikTok, Meta, Netflix, television, music-streaming services, and other creator platforms. Nielsen reported YouTube represented 15.8% of total U.S. television viewing in August 2026, a platform record. Alphabet reported more than 150 million YouTube Music and Premium subscribers including trials and more than 20 million uploads per day, though those operational figures are company claims rather than audited metrics. [S8; S16]

#### Autonomous transportation

Waymo competes with autonomous-vehicle developers and conventional ride-hailing, including Tesla, Amazon’s Zoox, Nuro, and human-driven networks. California DMV and CPUC records confirm current autonomous-testing and passenger-service permissions, but permissions are not exclusive. [S20; S21]

### Customers and suppliers

No customer or customer group accounted for more than 10% of consolidated revenue in 2023–2025. The United States generated approximately 48% of 2025 revenue. [S5, Note 2 and concentration disclosures]

Customer bargaining power differs by business:

- Individual advertisers are fragmented, but auction participation is discretionary and budgets can shift rapidly if measured returns deteriorate.
- Large agencies, retailers, brands, app developers, and cloud enterprises can negotiate support, credits, committed-use discounts, or alternative channels.
- Cloud migration costs increase retention, although large customers can use multi-cloud architectures.
- Creators and publishers can multi-home, but access to YouTube’s audience and advertising demand is valuable.

Supplier and channel dependence is material:

- Browser providers, carriers, OEMs, and software developers control distribution points.
- Creators, music labels, studios, publishers, and network partners receive revenue shares, subscriber fees, or fixed content payments.
- Semiconductor manufacturers, networking suppliers, construction firms, energy providers, and data-center landlords constrain AI-capacity deployment.
- Default-distribution partners demonstrated substantial bargaining power through more than $26 billion of 2021 payments. [S13]

At September 30, 2026, Alphabet reported approximately $924.4 billion of purchase commitments, of which $213.4 billion was due within twelve months. Approximately $802.1 billion related to technical infrastructure commitments extending mainly through 2032; energy take-or-pay arrangements extend as far as 2054. Contracts contain variable volume and pricing features, but some minimum amounts are fixed. [S6, commitments and contingencies note]

Additional commitments included:

- $130.5 billion of leases not yet commenced.
- $21.9 billion of equity commitments.
- $75.7 billion of backstop commitments.
- $22.8 billion of guarantees.
- A $10 billion future Crux backstop. [S6, Notes 7, 8 and 12]

The maximum disclosed commitment totals should not automatically be treated as unavoidable debt. The minimum enforceable quantities, cancellation provisions, and economic returns are not sufficiently disaggregated.

### Unit economics and return on capital

Alphabet does not disclose absolute query counts, advertiser cohorts, revenue per search, YouTube contribution margins, cloud customer acquisition cost, cloud retention by cohort, Waymo ride economics, or segment assets. Consequently, a sourced segment ROIC or customer-level LTV/CAC cannot be calculated.

The best observable operating proxies are:

| Metric | FY2024 | FY2025 | Interpretation |
|---|---:|---:|---|
| Google Services operating margin | 39.77% | 40.68% | High consolidated segment profitability |
| Services incremental operating margin | — | 48.00% | DA from change in revenue and operating income |
| Google Cloud operating margin | 14.14% | 23.69% | Material scale benefit, partly affected by product mix |
| Cloud incremental operating margin | — | 50.39% | DA; not necessarily steady-state because TPU hardware and shared costs change mix |
| Other Bets operating margin | (269.66)% | (488.94)% | Revenue remains far below disclosed costs |

[S5, Note 15]

Services appears capital-light at the segment income level, but Alphabet does not allocate its large shared infrastructure assets and Alphabet-level AI costs to a segment asset base. Cloud margin expansion demonstrates improving accounting scale, not by itself the return on the incremental $159.8 billion of TTM capex.

### Management and incentives

Key leadership as disclosed in the 2026 proxy and latest filing:

- Sundar Pichai — Alphabet and Google CEO.
- Anat Ashkenazi — CFO since July 2024.
- Ruth Porat — President and Chief Investment Officer.
- Philipp Schindler — Chief Business Officer.
- Kent Walker — President, Global Affairs and Chief Legal Officer. [S7, executive-officer and compensation sections]

Non-CEO performance share units for 2025–2027 are based on relative total shareholder return against the S&P 100, with potential payout from 0% to 200%. Pichai’s 2026 award included approximately $84 million of GSUs, two $63 million PSU tranches, a $130 million Waymo business-performance unit, and a $45 million Wing unit. [S7, pp. 42–57]

This aligns management with relative share performance and selected Other Bets values, but the sole broad financial performance metric is relative TSR rather than owner cash flow, return on invested capital, or per-share intrinsic value. [J based on S7]

### Capital allocation

| Period | Capex | Acquisitions | Repurchases | Dividends | Net borrowing |
|---|---:|---:|---:|---:|---:|
| 2023 | 32,251 | 495 | 61,504 | — | (760) |
| 2024 | 52,535 | 2,931 | 62,222 | 7,363 | 888 |
| 2025 | 91,447 | 1,592 | 45,709 | 10,049 | 32,137 |
| 9M 2026 | 131,953 | 34,103 | — | 8,167 | 76,343 |

[SF except net borrowing, which is DA; S3–S6, cash-flow and equity notes]

Alphabet repurchased approximately 240 million shares for roughly $45.4 billion in 2025, an average of approximately $189 per share. [DA; S5, Note 11]

The 2026 allocation pattern changed sharply:

- Common issuance: $42,870 million.
- Mandatory-convertible preferred issuance: $19,063 million.
- No reported common repurchases through September.
- Major Wiz and Intersect acquisitions.
- Much larger debt issuance and AI infrastructure spending. [S6]

Buybacks reduced the common share count through 2025. The 2026 financing program reversed part of that reduction and added preferred dilution. It is too early to measure the return from Wiz, Intersect, or the current AI buildout.

### Governance, ownership, and related parties

Larry Page controlled approximately 389.1 million Class B shares and 27.4% of total voting power; Sergey Brin controlled approximately 358.9 million Class B shares plus a small Class A position and 25.3% of voting power. Together they controlled approximately 52.7% of votes and 89.4% of Class B shares. Executive officers and directors as a group controlled approximately 54.3% of voting power. BlackRock held approximately 6.1% of Class A but only 2.5% of total voting power. [S7, pp. 35–36]

The dual-class structure gives the founders effective control without a majority of economic ownership. The primary governance exposure is therefore minority shareholders’ limited ability to change directors, capital allocation, executive pay, or strategic direction.

Crux is a disclosed related party. Alphabet included approximately $16.8 billion of Crux-related obligations in backlog and disclosed a $10 billion future backstop. These amounts require separate scrutiny when assessing backlog quality and related-party risk. [S6, Notes 2 and 12]

Ernst & Young has served as auditor since 1999. It issued unqualified opinions on the financial statements and internal controls; legal contingencies were a critical audit matter. No material weakness was reported. [S5, pp. 45–47]

## Litigation and regulation

| Matter | Current sourced position | Economic exposure |
|---|---|---|
| U.S. search antitrust | Monopoly liability upheld at trial; December 2025 final judgment restricts tying/default contracts and mandates specified data and syndication access; appeals pending | Weakens distribution and proprietary-data barriers; implementation and appeal determine magnitude |
| U.S. publisher ad-tech case | September 2026 behavioral relief requires interoperability with Prebid/rival publisher ad servers, publisher-data portability, nondiscriminatory AdWords bidding, auction transparency, and a six-year monitor; structural divestiture was not ordered | Reduces integration and data advantages; compliance cost and possible margin pressure |
| Android EC case | Approximately $5.2 billion paid in July 2026 against a prior accrual | Cash-flow effect already occurred; not current-period income |
| EU DMA | Approximately $1.0 billion of 2026 fines recognized; Alphabet is appealing | Fine, product-design, data-use, and distribution exposure |
| PriceRunner | Approximately $2.1 billion principal judgment plus interest and costs; appeal pending | Legal charge and possible cash payment |
| Google Play/Epic | Compliance obligations affecting billing, steering, and app distribution | Erodes Play distribution and fee control |
| Privacy and data protection | GDPR, U.S. state privacy laws, litigation and the 2025 $1.4 billion settlement accrual | Data access, targeting, product design, compliance and damages |
| AI and copyright | Pending litigation and developing AI/content rules | Training-data access, licensing, product design and possible damages |
| Waymo safety | NHTSA opened a November 2026 recall-query proceeding; prior construction-zone/flood-related recall filings exist | Permit retention, fleet downtime, remediation cost, insurance and reputation |

[S5–S6, legal proceedings and contingencies; S9–S12; S22–S23]

Accrued fines and settlements were $13,807 million at September 30, 2026. Alphabet stated that Russian claims were not expected to have a material effect, but the claims and enforceability remain difficult to independently quantify. [S6, Note 13]

## Contrary and outside evidence

Outside evidence was used to identify questions, not to choose forecasts or probabilities.

- The Reuters Institute’s 2026 report, using Chartbeat data, found Google organic referrals to publishers fell approximately 33% globally and 38% in the United States between November 2024 and November 2025. The report explicitly could not isolate how much was caused by AI Overviews. [S24]
- Trade-press reporting shows heterogeneous publisher outcomes rather than a uniform disappearance of search traffic. [S25]
- Advertiser forum discussions complain of reduced control, opaque automation, irrelevant traffic, and weaker returns in AI Max and Performance Max. These are anonymous anecdotes, not representative data. The mechanism is nevertheless consistent with the primary court finding that market power allowed price increases and product degradation and with the 2026 remedy requiring more auction disclosure. [S10; S12; S26]
- Google Cloud forum posts describe billing and support failures, including a reported April 2026 grounding-billing error. These are unverified customer accounts and do not establish incidence or financial materiality. [S27]
- Company commentary says AI products are increasing query usage, but management also acknowledged that AI Mode monetization remained below traditional Search during Q3 2026. Both usage incrementality and revenue cannibalization therefore remain unresolved. [S8]

## Source register

Every linked source below was retrieved on November 12, 2026, between 18:07 and 18:21 CST.

- **S1 — SEC/Alphabet**, [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204422000019/goog-20211231.htm), filed February 2, 2022. Locators: cover; Item 1; Item 7 revenue and operating-expense tables; consolidated statements; Notes 2, 3, 5, 6, 10, 12 and 13.
- **S2 — SEC/Alphabet**, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204423000016/goog-20221231.htm), filed February 3, 2023. Locators: cover; Item 7, including p. 38; consolidated statements; Notes 2, 3, 5 and 10.
- **S3 — SEC/Alphabet**, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204424000022/goog-20231231.htm), filed January 31, 2024. Locators: MD&A; consolidated statements; Notes 3 and 7, pp. 66–67; Note 8, pp. 75–76; segment note.
- **S4 — SEC/Alphabet**, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204425000014/goog-20241231.htm), filed February 5, 2025. Locators: MD&A, pp. 35–39; consolidated statements; investments, restructuring, debt, equity, legal and segment notes.
- **S5 — SEC/Alphabet**, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), filed February 5, 2026. Locators: cover; Item 1, pp. 4–8; MD&A, pp. 29–43; auditor, pp. 45–47; statements, pp. 48–52; Notes 2, 3, 6, 10, 12, 13 and 15, pp. 58–87.
- **S6 — SEC/Alphabet**, [Quarterly report for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). Locators: cover; statements, pp. 3–9; Notes 2, 3, 5, 6, 10, 12, 13 and 15, pp. 10–43; MD&A, pp. 44–57; legal and risk disclosures, pp. 60–64.
- **S7 — SEC/Alphabet**, [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog-20260424.htm). Locators: ownership, pp. 35–36; executive compensation, pp. 42–57, especially pp. 45–46 and 57.
- **S8 — Alphabet Investor Relations**, [Q3 2026 earnings call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx). Locators: prepared remarks; CFO capex, margin, cash-flow and Q4 outlook sections.
- **S9 — U.S. Department of Justice**, [United States and Plaintiff States v. Google LLC case page](https://www.justice.gov/atr/case/us-and-plaintiff-states-v-google-llc). Locator: liability and remedy document index.
- **S10 — U.S. District Court/DOJ**, [Final Judgment in the search case](https://www.justice.gov/atr/media/1421546/dl?inline=). Locators: §§III–VI, pp. 2–13.
- **S11 — U.S. Department of Justice**, [Department of Justice wins significant remedies against Google](https://www.justice.gov/opa/pr/department-justice-wins-significant-remedies-against-google). Locators: remedy-summary paragraphs and bullet list.
- **S12 — U.S. Department of Justice**, [Department wins substantial ad-tech relief against Google](https://www.justice.gov/index.php/opa/pr/department-justice-again-wins-substantial-relief-against-google). Locators: ordered-remedy bullet list and monitoring term.
- **S13 — U.S. Department of Justice**, [Search-case appellate brief](https://www.justice.gov/atr/media/1470911/dl?inline=). Locator: liability summary, including p. 56.
- **S14 — Synergy Research Group**, [Q2 cloud market passes $143 billion](https://www.srgresearch.com/articles/q2-cloud-market-passes-143-billion-highest-growth-rate-in-eight-years). Locator: Q2 2026 market-share discussion. Secondary evidence.
- **S15 — eMarketer**, [Meta to surpass Google in digital-ad revenues](https://www.emarketer.com/press-releases/meta-to-surpass-google-in-digital-ad-revenues-for-first-time-ever/). Locator: 2026 worldwide digital-ad-share estimates. Secondary evidence.
- **S16 — Nielsen**, [August 2026 Gauge report](https://www.nielsen.com/news-center/2026/tv-viewing-cools-off-in-nielsens-august-gauge-reports-as-sports-take-a-breather-and-school-resumes/). Locator: platform viewing-share table and YouTube discussion.
- **S17 — SEC/Amazon**, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm). Locator: AWS segment revenue and operating-income table.
- **S18 — SEC/Microsoft**, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm). Locator: Intelligent Cloud segment table and segment-description note.
- **S20 — California DMV**, [Autonomous-vehicle testing permit holders](https://www.dmv.ca.gov/portal/vehicle-industry-services/autonomous-vehicles/autonomous-vehicle-testing-permit-holders/). Locator: current permit-holder list.
- **S21 — California Public Utilities Commission**, [Autonomous-vehicle permits issued](https://webproda.cpuc.ca.gov/regulatory-services/licensing/transportation-licensing-and-analysis-branch/autonomous-vehicle-programs/autonomous-vehicle-program-permits-issued). Locator: current deployment and passenger-service permit tables.
- **S22 — NHTSA**, [Waymo recall query RQ26-006](https://static.nhtsa.gov/odi/inv/2026/INOA-RQ26006-19477.pdf). Locator: opening letter and information requests.
- **S23 — NHTSA**, [Waymo construction-zone recall report 26E-035](https://static.nhtsa.gov/odi/rcl/2026/RCLRPT-26E035-7637.pdf). Locators: defect description, chronology and remedy.
- **S24 — Reuters Institute**, [Digital News Report 2026](https://doi.org/10.60625/risj-ps1d-np11). Locator: search referrals and publisher-traffic discussion. Outside evidence.
- **S25 — Press Gazette**, [Search isn’t dead, it’s fragmenting](https://pressgazette.co.uk/publishers/search-isnt-dead-its-fragmenting-how-to-manage-google-traffic-decline/). Locator: publisher-traffic examples and methodology limitations. Trade-press lead.
- **S26 — Reddit r/Google_Ads**, [Google Ads performance discussion](https://www.reddit.com/r/Google_Ads/comments/1xp9y11/google_ads_massive_performance_drop_what_worked/). Locator: original post and practitioner comments. Unverified anecdotal evidence.
- **S27 — Reddit r/googlecloud**, [Google Cloud billing issue](https://www.reddit.com/r/googlecloud/comments/1uwfbaa/updates_to_my_google_cloud_billing_issue/). Locator: original post and updates. Unverified anecdotal evidence.

## Required concluding tables

### Baseline

| Line | Latest fiscal year, FY2025 | Current YTD, 9M26 | Prior-year YTD, 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue [DA] | 402,836 | 357,269 | 289,007 | **471,098** |
| Net income available to common [DA] | 132,170 | 200,855 | 97,715 | **235,310** |
| Operating income [DA] | 129,039 | 121,042 | 93,105 | **156,976** |
| Operating margin [DA] | 32.03% | 33.88% | 32.22% | **33.32%** |
| P&E depreciation [DA] | 21,136 | 21,955 | 15,096 | **27,995** |
| Acquired-intangible amortization [SF/DA] | 375 + undisclosed Q4 | 920 | 375 | **920 + undisclosed FY2025 Q4** |
| Total D&A [DA] | 21,511 + undisclosed Q4 | 22,875 | 15,471 | **28,915 + undisclosed FY2025 Q4** |
| Capital expenditures [DA] | 91,447 | 131,953 | 63,596 | **159,804** |
| Operating working-capital investment [DA] | (3,844) | 35,132 | 797 | **30,491** |
| SBC expense; not added back [DA] | 27,100 | 23,900 | 17,900 | **33,100** |
| Acquisitions, net of cash acquired [DA] | 1,592 | 34,103 | 1,425 | **34,270** |
| Debt proceeds [DA] | 64,564 | 85,222 | 38,002 | **111,784** |
| Debt repayments [DA] | 32,427 | 8,879 | 26,094 | **15,212** |
| Net borrowing [DA] | 32,137 | 76,343 | 11,908 | **96,572** |
| Equity-security gains [DA] | 24,080 | 127,282 | 21,778 | **129,584** |
| Debt-security gains/(losses) [DA] | 540 | (526) | 489 | **(475)** |
| Mechanical owner-cash-flow floor [DA] | — | — | — | **136,232 + undisclosed FY2025 Q4 amortization** |

Sources: S5, consolidated statements, MD&A and Notes 3, 6, 7, 10, 13 and 15; S6, equivalent statements and notes. Working capital is the negative of cash-flow changes in receivables, inventory, other operating assets, accounts payable, accrued expenses/other liabilities, and deferred revenue, excluding income taxes and acquisitions.

### Segments

| Segment | Revenue, FY2025 | Revenue, FY2024 | Operating income, FY2025 | Operating income, FY2024 |
|---|---:|---:|---:|---:|
| Google Services [SF] | 342,721 | 304,930 | 139,404 | 121,263 |
| Google Cloud [SF] | 58,705 | 43,229 | 13,910 | 6,112 |
| Other Bets [SF] | 1,537 | 1,648 | (7,515) | (4,444) |
| Hedging gains/(losses) [SF] | (127) | 211 | Not allocated | Not allocated |
| Alphabet-level activities [SF] | — | — | (16,760) | (10,541) |
| **Alphabet total** | **402,836** | **350,018** | **129,039** | **112,390** |

Source: S5, Note 15. Alphabet-level activities include shared AI R&D, corporate initiatives, hedging effects not allocated to segment profit, and other unallocated costs.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Search interaction and click data [J] | Google Services | Proprietary data and evidence base | Better relevance and ad matching support retained query demand and monetization | Historic query/click scale and feedback data that the search court identified as important to quality and entry | Material mandated data sharing, privacy restriction, user migration to AI/vertical search, or rival quality convergence [S10–S13] | **Outcome-dependent** |
| Search, Chrome, and Android distribution [J] | Google Services | Distribution and ecosystem control | Retains query volume and reduces the cost/risk of reacquiring users | Owned access points, installed software, and contracted defaults | Annual contract renewal under the final judgment, anti-tying enforcement, successful appeal/remedy change, or substitution by AI assistants [S10–S13] | **Outcome-dependent** |
| YouTube creator-viewer network [J] | Google Services | Network effects | Creators attract viewers; viewers attract creators and advertisers, supporting retained demand and reach | Accumulated creator content, audience, monetization tools, and advertising demand; 20 million daily uploads and 15.8% U.S. TV viewing are evidence of current scale [S8, S16] | Creator or viewer migration, multi-homing that destroys differentiation, content-cost escalation, or regulatory displacement | **Structural**, with substitution and supplier-power erosion |
| Android/Play user-developer ecosystem [J] | Google Services | Network effects and ecosystem control | Users attract developers and complements; complements retain users and platform-fee demand | Installed Android distribution and existing complement base | Epic remedies, DMA rules, alternative billing/app distribution, sideloading, or reduced developer preference [S5, S6] | **Outcome-dependent** |
| Advertising demand/inventory marketplace [J] | Google Services | Network effects | More demand can improve publisher fill/yield; more inventory attracts advertisers | Existing advertiser, publisher, measurement, and bidding integration | Prebid interoperability, publisher-data portability, nondiscriminatory bidding, customer multi-homing, or regulatory separation [S12] | **Outcome-dependent** |
| Cloud workload switching costs [J] | Google Cloud | Switching costs and lock-in | Retains workloads and committed spend; permits renewal and cross-selling | Data migration, application refactoring, APIs, security accreditation, staff retraining, and contractual commitments | Contract expiry, effective portability/open standards, successful multi-cloud abstraction, or sustained price/quality disadvantage | **Structural**, but subject to technology change and customer bargaining |
| Hyperscale technical infrastructure [J] | Google Cloud | Efficient scale and entry deterrence | Capacity availability and scale purchasing can lower average cost and deter subscale entry | Installed technical infrastructure, large sunk investment, power access, and commitments beyond the funding capacity of most entrants | Overbuilding, supplier capture, new low-capital architectures, technology obsolescence, or entry by another well-funded hyperscaler | **Structural against new entrants**, but not a unique barrier against AWS or Microsoft |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Revenue scale, market share, backlog, margins, or retention | Result mistaken for cause; each must be traced to distribution, data, switching, network, or scale mechanisms | Baseline evidence and outcome-specific operating assumptions |
| Gemini and current AI model quality | Product merit that rivals can match; no independently demonstrated exclusivity period | Product adoption, search substitution, and outcome probability |
| TPUs and TPU systems | Current product/process merit; filings do not demonstrate a protected unit-cost or performance advantage rivals cannot match | Capex productivity, Cloud margins, supply risk, and outcome probability |
| AI market growth and unmet compute demand | Market opportunity attracts competitors and capital | Industry-growth assumptions |
| R&D spending, engineering talent, culture, and management expertise | Capability claim without a measured result competitors cannot reproduce | Execution probability and operating cost |
| Alphabet’s liquidity and business diversification | Cushion that permits investment and absorbs mistakes but does not block rivals | Funding risk and separately valued assets |
| Access to capital, suppliers, partnerships, and commodity inputs | Hyperscale peers can obtain similar support; structural funding-cost advantage was not demonstrated | Funding and supply risk |
| Wiz, Intersect, and other acquisitions | Capability and head-start claims; integration results are not yet demonstrated | Reinvestment, execution risk, and outcome probability |
| Broad patent and trade-secret portfolio | No specific issued right, protected revenue stream, expiry, or design-around evidence was disclosed sufficiently to support terminal returns | Legal risk or nowhere until a specific right is evidenced |
| Google brand | No sourced, measured price premium or preference separated from product quality and defaults | Customer-acquisition or retention assumptions only if later evidenced |
| Recurring subscriptions | Recurrence is an outcome, not the barrier causing retention | Revenue quality and churn assumptions |
| Waymo permits | Existing regulatory standing enables operation but is nonexclusive; DMV/CPUC lists show rivals can obtain permits | Regulatory and execution probability |
| Waymo driving data and autonomy know-how | Potentially valuable but no independently verified lower cost, safer yield, or faster cycle rivals have not matched | Outcome probability |
| Waymo first-mover mileage | Head start without proof that accumulated mileage cannot be caught or substituted | Outcome probability |
| SpaceX stake and other securities | Financial assets, not operating barriers | Separately valued assets |
| Competitor missteps or temporary capacity shortages | Rival weakness/head start, not a protected mechanism | Short-term operating assumptions only |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Are AI-search interactions incremental to traditional queries, or do they cannibalize higher-monetizing Search? | Management reports faster query growth but acknowledged lower AI Mode monetization; publisher-referral data show declines that cannot be cleanly attributed to AI [S8, S24] | AI Mode query share, cohort-level query incrementality, ads per AI interaction, revenue per query, and disclosed cannibalization |
| Will the 2024–2027 AI infrastructure build earn acceptable incremental returns? | Capex rose from 10.5% of revenue in 2023 to 22.7% in 2025 and 33.9% TTM; management guides to $195–205 billion in 2026 and a significant 2027 increase [S3–S6, S8] | Capacity utilization, incremental gross profit, TPU/server economics, useful lives, power costs, depreciation, and asset-level ROIC |
| How much of Cloud backlog is recurring, externally priced, and profitable? | Backlog reached $567.7 billion, but the definition changed, includes short contracts and $16.8 billion related to Crux, and now includes TPU hardware [S6] | A bridge by contract duration, cancellation rights, related party, consumption versus subscription, hardware versus services, cash collection, and expected margin |
| How much will search and ad-tech remedies erode distribution and data advantages? | Final judgments restrict defaults, tying, data control and publisher-ad integration; appeals are pending but implementation is ongoing [S9–S13] | Appellate rulings, compliance reports, default renewal rates, query-share changes, syndication adoption, and auction-price/traffic-acquisition changes |
| What is normalized earnings after investment gains, legal items, and tax effects? | TTM equity gains were $129.6 billion; identifiable legal charges and prior-accrual cash payments are material; exact FY2025 Q4 amortization is missing [S5, S6] | Full amortization table, investment tax basis and disposal taxes, legal-charge reconciliation, and normalized tax allocation |
| Is advertiser and publisher ecosystem health deteriorating? | Primary litigation found market power and product degradation; outside sources report referral declines and advertiser opacity complaints, but anecdotes are not representative [S10, S12, S24–S26] | Audited/referee-consistent referral CTR, advertiser retention, cohort ROAS, auction pricing, publisher yield, and automation opt-out behavior |
| Can Waymo produce attractive ride-level economics while maintaining safety permissions? | It has operating permits and substantial autonomous mileage, but segment ride economics are absent; NHTSA has current recall scrutiny [S5, S6, S20–S23] | Paid rides, revenue and contribution per ride, utilization, vehicle and remote-assistance cost, insurance, crash/disengagement rates, and capital per service area |
| What will be the fully diluted capital structure after 2026 financing? | Common issuance, mandatory-convertible preferred shares, capped calls, debt, and halted repurchases all changed the share/debt profile [S6] | Subsequent issuance, conversion prices, capped-call settlements, repurchase resumption, debt refinancing, and updated cover-page shares |
| How much of the $924.4 billion commitment total is economically unavoidable? | The filing describes variable price/volume provisions but also fixed minimums, energy take-or-pay terms, and large near-term commitments [S6] | Contract-level minimum volumes, cancellation penalties, delivery schedules, capacity received, unit costs, and energy utilization |