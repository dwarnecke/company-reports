# Adobe Inc. (NASDAQ: ADBE) — Research Stage

**Valuation date:** November 24, 2026 [S], read from the local system clock.  
**Latest available financial filing:** quarter ended August 28, 2026. Adobe’s fiscal 2026 year had not ended by the valuation date.

All monetary amounts are USD millions unless stated otherwise. **[S]** means directly sourced, **[D]** derived arithmetically, and **[J]** judgment or estimate. All linked sources were retrieved November 24, 2026.

## Security and reporting basis

Adobe Inc. is a Delaware corporation. ADBE represents Adobe common stock, $0.0001 par value, listed on the Nasdaq Global Select Market. There is one listed common share class. Adobe reported 389.2 million common shares outstanding on September 18, 2026 [S]. [Adobe FY2026 Q3 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

“Diluted share count today” is inherently an estimate because diluted shares are a period-weighted EPS measure, not a point-in-time balance:

- The latest reported quarterly diluted weighted average was 395.5 million [S].
- Management’s fiscal Q4 target assumes approximately 389 million diluted shares [S].
- The 389.2 million actual common shares outstanding excludes potential dilution [S].
- I therefore use approximately 389 million [J] as the current valuation denominator, while retaining 395.5 million as the latest reported quarterly measure. [Q3 10-Q, Note 12, Net Income per Share](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [Adobe Q3 FY2026 earnings release, Q4 targets](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).

## Financial baseline

TTM figures use:

> FY2025 + nine months FY2026 − nine months FY2025.

The bridge and all calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261124T201946Z-3ff8/workings/01-research-baseline.ps1).

Source statements are the [FY2025 Form 10-K, Item 8, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) and the [FY2026 Q3 Form 10-Q, Part I Item 1, Condensed Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

Key observations:

- TTM revenue was $25,970 [D], operating income $9,271 [D], and net income $7,284 [D].
- GAAP operating margin was 35.70% [D].
- CFO less capex was $10,592 [D]. This is not an economic-owner earnings figure because SBC is added back in CFO; subtracting SBC gives $8,519 [D].
- TTM SBC expense was $2,073 [D], or 7.98% of revenue [D]. Adobe also had $4.03 billion of unrecognized compensation cost to be recognized over a weighted 2.50 years [S]. [Q3 10-Q, Note 10, Stock-Based Compensation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).
- TTM R&D expense was $4,694 [D]. Adobe expenses R&D; no separately capitalized R&D balance or cash addition is disclosed.
- Adobe’s subscription-heavy model does not show obvious inventory-cycle behavior, so three fiscal years are a reasonable baseline. Enterprise sales can still be cyclical and have long sales cycles.

### Working capital and reinvestment conventions

Operating working-capital investment is calculated as the negative of the cash-flow-statement changes in receivables, prepaid/other assets, accounts payable, accrued liabilities and deferred revenue. A positive result is a cash use. Income-tax payable is excluded because it is more closely connected to tax timing than operating reinvestment.

This measure was a $498 cash source during the TTM period [D], mainly reflecting deferred-revenue and liability funding. It should not be treated as permanently repeatable growth capital.

“Other reinvestment” combines cash acquisitions with purchases of long-term investments, intangibles and other assets. TTM other reinvestment was $1,558 [D], dominated by Semrush. The broad “other assets” caption means this is not a pure acquisition/intangible measure.

Adobe also capitalizes certain contract-acquisition costs, primarily sales commissions. The asset was $815 at August 28, 2026 versus $721 at FY2025 year-end [S], but additions and amortization were not separately disclosed for the interim period. [Q3 10-Q, Note 3, Revenue](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

## Normalization and one-offs

### TTM

Adobe separately identified:

- $92 loss-contingency expense [S];
- $70 goodwill impairment [S]; and
- $25 acquisition expense [S].

Removing these items would raise TTM operating income from $9,271 to $9,458 and operating margin from 35.70% to 36.42% [D]. This is an illustrative pre-tax normalization; no net-income normalization is attempted because the item-specific tax effects are unavailable. [Q3 10-Q, Note 16, Segment Information](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

The $92 accounting charge must not be equated mechanically with the DOJ’s $150 settlement package. The government settlement comprised a $75 civil penalty and $75 of free or discounted services, while Adobe said its loss-contingency line also included other legal matters. [U.S. Department of Justice, “Adobe Agrees to $150 Million Settlement…,” March 13, 2026](https://www.justice.gov/opa/pr/adobe-agrees-150-million-settlement-and-injunction-resolve-alleged-violations-restore-online).

### Fiscal 2024

FY2024 included:

- the $1,000 terminated-Figma-acquisition fee [S]; and
- a $78 lease impairment [S].

Removing both would increase FY2024 operating income from $6,741 to $7,819 and operating margin from 31.35% to 36.36% [D]. [FY2025 10-K, Item 8, Consolidated Statements and cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

## Debt, liquidity and capital allocation

At August 28, 2026, Adobe had:

- $4,359 cash and equivalents and $1,280 short-term investments [S];
- $1,597 current debt and $4,766 long-term debt on the balance sheet [S];
- $6,150 senior notes at par plus $250 commercial paper at par [S]; and
- approximately $761 net debt using debt at par less cash and short-term investments [D].

Senior-note maturities are [S]:

| Maturity | Principal |
|---|---:|
| February 2027, 2.15% | $850 |
| April 2027, 4.85% | $500 |
| January 2028, 4.75% | $800 |
| April 2029, 4.80% | $750 |
| January 2030, 4.95% | $700 |
| February 2030, 2.30% | $1,300 |
| April 2034, 4.95% | $750 |
| January 2035, 5.30% | $500 |

Commercial paper had a 3.77% weighted-average rate and maturities no longer than 397 days [S]. Adobe also had an undrawn $1.5 billion revolving facility expiring June 30, 2027, with an option to request up to another $500 [S]. The senior notes have no financial covenants. [Q3 10-Q, Note 14, Debt](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

Adobe repurchased $6,821 of stock during the first nine months of FY2026 [S]. The April 2026 authorization was $25 billion through April 2030, with $24.55 billion remaining at quarter-end [S]. Because SBC remains nearly 8% of revenue, repurchase dollars materially exceed the amount required merely to offset employee issuance. [Q3 10-Q, Note 11, Stockholders’ Equity](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

## Acquisitions

Adobe acquired Semrush in April 2026 for $1,874 [S]. Purchase accounting allocated $582 to identifiable intangibles and $1,251 to goodwill [S]. Adobe described Semrush’s financial and pro-forma effects as not material, but its Q2 ARR included approximately $480 million attributable to Semrush [S]. Consequently, FY2026 ARR growth is not fully organic. [Q3 10-Q, Note 5, Acquisitions](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [FY2026 Q2 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/796343/000079634326000112/adbe10qq226unofficialpdf.pdf).

Adobe completed its Topaz Labs acquisition on September 23, 2026, after the Q3 balance-sheet date. The signed price was approximately $340, primarily cash [S], but final purchase accounting and closing consideration were not available. Thus the August liquidity calculation overstates post-closing liquidity by an unknown amount. [Q3 10-Q, Note 13, Commitments and Contingencies](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [Adobe, “Adobe Completes Acquisition of Topaz Labs,” September 23, 2026](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs).

## How the business earns money

Beginning in FY2026, Adobe combined its former Digital Media, Digital Experience, and Publishing and Advertising businesses into one operating and reportable segment. Management said this reflects unified selling, product development and customer workflows; the chief operating decision maker now reviews consolidated net income rather than separate segment profit [S]. This reduces external visibility into product-level economics. [Q3 10-Q, Note 16, Segment Information](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

### Creative & Marketing Professionals

This group includes Creative Cloud flagship applications such as Photoshop, Illustrator, Lightroom and Premiere, Firefly, GenStudio, and Digital Experience products.

Customers pay principally through subscriptions, enterprise term agreements and, increasingly, generative-credit or usage entitlements. Revenue is driven by customer acquisition, retention, seat expansion, product mix, price and usage. Adobe does not disclose seats, churn, ARPU, gross retention or price/volume bridges, so those drivers cannot be separated from reported revenue.

TTM subscription revenue attributable to this group was $17,822 [D]. Q3 revenue grew 13% year over year [S]. Adobe attributed growth to Creative Cloud flagship products, Adobe Experience Manager, agentic web applications and Semrush; the acquisition makes the growth rate partly inorganic. [Q3 10-Q, MD&A, Revenue](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

### Business Professionals & Consumers

This group is centered on Acrobat, Acrobat Studio and Adobe Express. It serves individual consumers, small organizations and enterprises that create, edit, collaborate on, sign and analyze documents or create simpler visual content.

TTM subscription revenue was $7,258 [D]. Q3 revenue grew 16% [S], with Acrobat identified as the principal driver. Freemium distribution and Adobe’s installed document workflow can lower acquisition friction, but Adobe does not disclose free-to-paid conversion or customer-acquisition cost. [Q3 10-Q, MD&A, Revenue](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

### Digital Experience

Digital Experience products include Adobe Experience Platform, Analytics, Real-Time CDP, Experience Manager, Commerce, Marketo Engage and Campaign. They collect and organize data, manage content, personalize delivery and measure campaigns.

Sales are often direct, enterprise-level and multi-year. Revenue depends on new enterprise implementations, renewals, expansion, partner capacity and the amount of data/content managed. Implementation and integration raise switching costs but also lengthen sales cycles and expose Adobe to enterprise budget delays.

### Revenue quality and aggregate economics

TTM subscription revenue was $25,185, or approximately 97.0% of revenue [D]. Subscription revenue is generally recognized ratably; some arrangements have usage-based components. Adobe sells directly through its website and sales force and indirectly through app stores, distributors, resellers and service partners. Enterprise contracts may span multiple years. [FY2025 10-K, Item 1, Sales and Marketing; Note 2, Revenue Recognition](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

TTM subscription gross margin was 90.94% [D]. Using the last disclosed legacy segments, FY2025 gross margins were:

- Digital Media: 95.2% [D];
- Digital Experience: 72.3% [D]; and
- Publishing and Advertising: 66.8% [D].

These are aggregate gross margins, not customer unit economics. Adobe does not disclose CAC, lifetime value, contribution margin per subscriber, inference cost per AI query, or profitability by customer group. Subscription cost includes hosting, data centers, AI inference, compensation and royalties. [FY2025 10-K, Item 7, Cost of Revenue; Note 17, Segment Information](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

## Operating indicators and market position

At Q3 FY2026:

- total Adobe ARR was $27.50 billion, up 11.2% year over year [S];
- revenue grew 13% [S];
- remaining performance obligations were $22.16 billion, 67% current [S];
- Adobe claimed more than one billion monthly active users [S]; and
- “AI-first ARR” grew more than 150%, but Adobe did not disclose its absolute amount or definition sufficiently to connect it to revenue or profit [S/limitation].

[Adobe Q3 FY2026 earnings release, Financial Highlights](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).

No customer represented at least 10% of FY2025 revenue or receivables [S]. FY2025 revenue was geographically diversified: Americas $14,120, EMEA $6,289 and Asia-Pacific $3,360 [S]. [FY2025 10-K, Note 17, Segment and Geographic Information; Note 2, Concentrations](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

Adobe’s latest numerical market-size disclosure located in a primary source is stale: its 2023 proxy estimated 2024 addressable markets of approximately $63 billion for Creative Cloud, $32 billion for Document Cloud and $110 billion for Experience Cloud [S/management estimate]. These estimates should not be used as a current market-size fact because Adobe has since changed reporting structure and generative AI has altered category boundaries. [Adobe 2023 proxy, “Our Growth Opportunities”](https://www.sec.gov/Archives/edgar/data/796343/000079634323000041/adbeproxy2023.htm).

Adobe describes several flagship creative applications as industry standards [S/management characterization]. Strong product standing is corroborated indirectly by scale, ARR and recurring revenue, but Adobe does not publish independently audited market shares. Current category market size and share therefore remain unestablished.

## Suppliers, platforms and cost dependencies

Adobe depends on third-party cloud infrastructure, data centers, AI foundation models, app stores, distributors and payment/distribution platforms. FY2025 non-cancellable purchase obligations were $6.82 billion, primarily hosting and data-center services [S]. Adobe does not disclose a vendor-concentration table, preventing quantification of dependence on any one cloud or AI-model supplier. [FY2025 10-K, Item 1A, service and supplier risks; Note 16, Commitments](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

These relationships provide variable infrastructure capacity but create risks from:

- rising AI inference and hosting costs;
- changes in app-store or platform rules;
- licensed-model availability and pricing;
- service outages; and
- platform owners bundling competing functionality.

Adobe itself says barriers to entry can be limited, development cycles are short, and competitors may use aggressive or bundled pricing [S]. [FY2025 10-K, Item 1A, Competition](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

## Management, governance and incentives

As of the valuation date, Shantanu Narayen remained Chair and CEO, but the board had appointed Anil Chakravarthy to become President and CEO on December 1, 2026; Narayen will become Executive Chair [S]. Chakravarthy previously led Digital Experience and worldwide field operations. David Wadhwani stepped down as President of Creativity and Productivity in September and remained an adviser during the transition [S]. [Adobe September 2, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/796343/000079634326000144/adbe-20260902.htm).

Steve Day was serving as interim CFO at Q3 [S]. The simultaneous CEO, product-leadership and finance transitions increase near-term execution and accountability risk [J].

The board has a majority of independent directors and an independent lead director [S]. Executive annual incentives use revenue and non-GAAP EPS, while performance shares use relative total shareholder return and net new sales; beginning in FY2026, the sales measure is based on total Adobe ARR [S]. ARR alignment is commercially relevant, but non-GAAP EPS excludes recurring SBC and amortization, creating a risk that compensation optics can diverge from per-share economic cost [J]. [Adobe 2026 proxy, Corporate Governance and Compensation Discussion and Analysis](https://www.sec.gov/Archives/edgar/data/796343/000079634326000043/adbe-20260227.htm).

## Legal and regulatory exposures

The DOJ/FTC subscription matter was settled in March 2026. The injunction governs cancellation, early-termination-fee disclosure and renewal practices; those changes could affect conversion, retention and support costs even after the settlement charge [J]. [DOJ settlement release](https://www.justice.gov/opa/pr/adobe-agrees-150-million-settlement-and-injunction-resolve-alleged-violations-restore-online).

A securities action concerning statements about competition surrounding the failed Figma transaction was dismissed, but the plaintiff appealed; related derivative actions remained stayed. Adobe did not estimate a loss [S]. [Q3 10-Q, Note 13, Legal Proceedings](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

Other material rule sets include GDPR and state privacy laws, the EU Digital Services and Data Acts, and the EU AI Act, whose requirements phase in through 2030 [S]. Exposure includes data-use restrictions, portability, content provenance, training-data rights, model transparency and liability for generated output. Adobe’s use of licensed or rights-held training data, Content Credentials and enterprise IP indemnification may help, but does not eliminate litigation or compliance risk. [FY2025 10-K, Items 1 and 1A](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [Q3 10-Q, Part II Item 1A](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

## Moat assessment

The evidence supports real customer captivity and workflow advantages, but not an uncontested legal monopoly. Adobe’s own warning about limited entry barriers, rapid product cycles, bundling and aggressive pricing is important counterevidence. Scale and a large market are not treated as moats unless tied to a mechanism that protects cash flow.

“Structural” below means the identified mechanism should plausibly persist beyond year 10, not that current pricing or market share is guaranteed.

## Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | Aug. 28, 2026 | FY2025 | FY2024 | FY2023 |
| Revenue | $25,970 [D] | $23,769 [S] | $21,505 [S] | $19,409 [S] |
| Operating income | $9,271 [D] | $8,706 [S] | $6,741 [S] | $6,650 [S] |
| Net income | $7,284 [D] | $7,130 [S] | $5,560 [S] | $5,428 [S] |
| D&A and accretion | $766 [D] | $818 [S] | $857 [S] | $872 [S] |
| Capital expenditure | $214 [D] | $179 [S] | $183 [S] | $360 [S] |
| Operating working-capital investment, cash use positive | $(498) [D] | $(650) [D] | $(76) [D] | $344 [D] |
| Stock-based compensation expense | $2,073 [D] | $1,942 [S] | $1,833 [S] | $1,718 [S] |
| Other cash reinvestment: acquisitions plus long-term investments/intangibles/other assets | $1,558 [D] | $151 [D] | $108 [D] | $53 [D] |
| R&D expense | $4,694 [D] | $4,294 [S] | $3,944 [S] | $3,473 [S] |
| Cash from operations | $10,806 [D] | $10,031 [S] | $8,056 [S] | $7,302 [S] |
| CFO less capex | $10,592 [D] | $9,852 [D] | $7,873 [D] | $6,942 [D] |
| CFO less capex and SBC | $8,519 [D] | $7,910 [D] | $6,040 [D] | $5,224 [D] |
| Diluted shares: current modeling count / annual weighted average | ~389 [J]; latest quarter 395.5 [S] | 427.0 [S] | 449.7 [S] | 459.1 [S] |

## Segments

FY2026 is reported as one segment. The table preserves the last available disaggregated fiscal-year presentation. Adobe disclosed segment gross profit, not segment operating income; unallocated operating expenses reconcile gross profit to consolidated operating income.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Digital Media | Creative Cloud, Document Cloud/Acrobat and Express; principally subscriptions and enterprise term licenses | $17,649 [S] | $15,864 [S] | Not disclosed; gross profit $16,808 [S] |
| Digital Experience | Data, content management, commerce, analytics and campaign orchestration; subscription and enterprise contracts plus services | $5,864 [S] | $5,366 [S] | Not disclosed; gross profit $4,239 [S] |
| Publishing and Advertising | Legacy publishing, advertising and related products/services | $256 [S] | $275 [S] | Not disclosed; gross profit $171 [S] |
| Unallocated operating expenses | R&D, sales and marketing, G&A and intangible amortization not allocated to legacy segments | — | — | $(12,512) [S] |
| Total Adobe | Consolidated result | $23,769 [S] | $21,505 [S] | $8,706 [S] |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Professional creative workflows and suite | Creative & Marketing Professionals | Customer captivity | Supports retention, premium tiers and cross-selling | Learned user skills, accumulated assets, file/workflow compatibility, team processes, plugins and integrations | AI-native tools remove skill and compatibility costs, or industry workflows migrate away from Adobe formats and applications | Outcome-dependent |
| Acrobat and embedded PDF workflows | Business Professionals & Consumers | Strategic position | Large low-friction user funnel and ability to sell premium document functions | Decades of user habit, brand, cross-platform availability and integration into document approval/signing workflows | Document work moves to alternate AI-native formats, or rival/free tools erase Adobe’s distribution and workflow advantage | Structural, although PDF is an open standard and does not give Adobe exclusive control |
| Enterprise Experience implementations | Digital Experience | Customer captivity | Renewal and expansion opportunity after implementation | First-party data integration, customized workflows, partner skills, employee training and migration risk | Interoperability, data portability or superior bundled platforms make migration routine and low-risk | Outcome-dependent |
| Shared software distribution and fixed-cost scale | Whole company | Cost and scale | Spreads R&D, distribution, trust/security and infrastructure investment across a broad product and user base | Direct channels, partner network, common identity/billing and more than one billion claimed monthly users | Hyperscalers subsidize competing products, distribution gatekeepers capture economics, or AI inference costs eliminate scale benefits | Outcome-dependent |
| Commercially safer Firefly positioning | Creative and enterprise offerings | Legal and regulatory position | Can reduce enterprise concern about training-data provenance and generated-content liability | Rights-held/licensed training sources, Content Credentials, governance controls and enterprise indemnification | Rivals match these protections, underlying licenses are successfully challenged, or model quality/economics overwhelm the trust advantage | Outcome-dependent |
| End-to-end create, manage, measure and activate workflow | Creative & Marketing Professionals | Strategic position | Bundling and cross-selling across content creation and marketing execution | Integration of Creative Cloud, Experience Platform and GenStudio plus partner implementation ecosystem | Customers successfully unbundle the workflow into better point products or adopt a rival platform suite | Outcome-dependent |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How much FY2026 ARR and revenue growth is organic, and how much comes from price, seats, usage or Semrush? | ARR grew 11.2%, but Q2 ARR included approximately $480 million from Semrush; Adobe provides no price/volume or seat bridge | Organic ARR disclosure, comparable-currency ARR excluding acquisitions, paid-seat counts, ARPU and price/mix bridges |
| Is generative AI producing incremental high-margin revenue or mainly protecting existing subscriptions? | “AI-first ARR” grew over 150%, but its absolute size, definition, inference cost and overlap with existing subscriptions are undisclosed | Absolute AI ARR/revenue, paid conversion, incremental retention, credit consumption and AI gross-margin disclosure |
| What are customer retention and acquisition economics? | Subscription revenue is approximately 97% of TTM revenue and RPO is large, but churn, CAC, cohort retention and free-to-paid conversion are absent | Gross and net retention by group, CAC/payback, cohort revenue, Acrobat/Express conversion and cancellation-rate data |
| Which product/customer group generates incremental profit after the move to one segment? | Legacy Digital Media gross margin was much higher than Digital Experience, but FY2026 segment profitability is no longer disclosed | Customer-group gross profit, product contribution margins, hosting/inference expense allocation and segment cash flow |
| Will the management transition change product integration, AI investment or capital allocation? | CEO, product leadership and finance roles are changing simultaneously; the incoming CEO has Digital Experience and field-operations experience | Stable permanent leadership appointments, updated operating KPIs, compensation design and post-transition capital-allocation policy |
| Will Semrush and Topaz earn adequate returns? | Semrush generated $1,251 of goodwill and $582 of identifiable intangibles; Topaz’s final consideration and purchase accounting are unavailable | Acquisition-specific revenue, operating profit, retention, integration costs, impairment testing and return-on-invested-capital disclosure |
| How much will the subscription settlement affect retention and economics? | The injunction changes cancellation and disclosure practices; Adobe’s accounting charge does not map directly to the $150 million settlement package | Post-injunction cancellation, churn, refund, support-cost and conversion disclosures |
| Does Adobe retain pricing power as AI lowers creation and editing barriers? | Revenue and ARR continue to grow and creative workflows have switching costs, but Adobe acknowledges limited entry barriers, bundling and aggressive pricing | Comparable plan pricing, usage and seat elasticity, renewal cohorts, competitive win/loss rates and independent market-share data |