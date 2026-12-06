# UBER research findings

## Scope, security and conventions

**Security valued:** Uber Technologies, Inc. common stock, par value $0.00001 per share, listed on the New York Stock Exchange under **UBER**. It is a single U.S. common-share class with one vote per share, not an ADR or ADS. This is established in Uber’s [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000015/uber-20251231.htm), cover page and Part II, Item 5.

**Valuation date:** **November 26, 2026**, from the local shell in America/Chicago.

**Reporting and valuation currency:** U.S. dollars. Uber’s consolidated financial statements are in dollars, so no currency translation is required.

Unless otherwise stated, all sources were retrieved on November 26, 2026. Dollar figures are millions except per-share data. Labels used below:

- **S — sourced:** stated directly in a primary source.
- **D — derived:** calculated from cited sourced inputs.
- **J — judgment:** interpretation rather than a reported fact.
- **N/D — not disclosed:** unavailable at the required level.

The reproducible calculations, with inputs at the top and decimal/repeated-multiplication checks, are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/UBER/UBER-20261127T021737Z-8af1/workings/01-research-baseline.ps1).

## Financial baseline

### Results and cash reinvestment

The trailing period is the twelve months ended September 30, 2026, calculated as FY2025 plus the nine months ended September 2026 minus the comparable 2025 period. Annual figures come from the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000015/uber-20251231.htm), Part II, Item 8, Consolidated Statements of Operations and Cash Flows, Notes 2 and 11. Interim inputs come from the [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000041/uber-20260930.htm), Part I, Item 1, Consolidated Statements of Operations and Cash Flows, Notes 3, 7 and 14.

Important interpretation points:

- **Working-capital investment is shown from the cash-flow perspective.** A negative number means working capital supplied cash. FY2025 supplied $2,227 million, largely because increases in insurance liabilities and accrued expenses exceeded cash claims and payments. TTM working capital supplied $1,493 million. This is not equivalent to a permanent economic saving: associated insurance claims remain obligations. The components are derived from the operating-assets-and-liabilities lines of the cited cash-flow statements.
- **Acquisition cash, acquired intangibles and non-marketable equity purchases overlap economically and must not be added mechanically.** Acquired-intangible values are purchase-accounting allocations within acquisitions, not separate cash outlays.
- Uber does not separately disclose annual capitalized internal-use software additions. Such amounts are included in property-and-equipment cash purchases where capitalized. Gross internal-use software within property and equipment was $820 million at December 2025, but that is a stock, not the year’s reinvestment flow. Uber says R&D is substantially expensed as incurred; the R&D line therefore supplies useful context but is not capital expenditure.
- “Free cash flow” below is the simple derived CFO-minus-capex measure, not an assertion that insurance-reserve-driven working-capital cash is permanently distributable.

### Earnings quality and one-offs

Reported net income is a poor standalone measure of current operating earning power because tax-valuation-allowance releases and investment marks have been very large:

| Period | Material item | Treatment and implication |
|---|---|---|
| 2023 | $1,610 unrealized investment gain; $204 Careem divestiture gain; $74 loss on sale of investments | **S.** Included in other income. These make net income exceed results from the transport platforms. Source: 2025 10-K, Note 10, “Other Income (Expense), Net.” |
| 2024 | $6,400 release of a U.S. deferred-tax-asset valuation allowance; $1,832 unrealized equity-investment gain; $236 Foodpanda termination charge | **S.** The tax release and investment mark largely explain why $9,856 net income was far above $2,799 operating income. Source: 2025 10-K, income-tax and other-income notes. |
| 2025 | $5,000 release of a Netherlands deferred-tax valuation allowance; $97 net investment loss | **S.** The valuation release again makes reported net income nonrepresentative of operating profit. Source: 2025 10-K, Notes 10 and 12. |
| Nine months 2026 | $338 investment mark loss and $1,278 income-tax expense | **S.** Source: Q3 2026 10-Q, Consolidated Statements of Operations and Note 4. |
| TTM September 2026 | $2,336 other expense and $1,238 tax expense | **D.** FY2025 plus nine-month 2026 less nine-month 2025. |

For the TTM period, Uber’s company-defined segment reconciliation produces **$8,248 million** of operating income before selected items versus **$7,034 million GAAP operating income**, a $1,214 million difference. Derived components are $269 million acquired-intangible amortization, $553 million legal/regulatory/non-income-tax matters, $4 million impairment, $126 million acquisition/financing/divestiture costs, $5 million lease costs, $207 million restructuring and $50 million legacy awards. Inputs are from the [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000041/uber-20260930.htm), Note 10, segment reconciliation, and Uber’s [Q4 and full-year 2025 results](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-Announces-Results-for-Fourth-Quarter-and-Full-Year-2025/default.aspx), segment reconciliation.

That $8,248 million is useful as a reconciliation, but not a fully normalized result. Legal and regulatory charges can recur and consume cash; acquired intangible assets require eventual replacement; and acquisition and restructuring costs are not obviously exceptional while Uber is actively acquiring businesses. Consequently, no “normalized EPS” is imposed here.

## Debt, liquidity and dilution

### Debt and maturities

At September 30, 2026, Uber had **$15,787 million principal amount of debt**, $15,664 million carrying value and approximately $15.4 billion fair value. The principal maturity schedule is derived directly from the [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000041/uber-20260930.htm), Note 5, “Long-Term Debt”:

| Maturity | Principal | Main instruments |
|---:|---:|---|
| 2028 | $2,925 | $1,725 convertible notes due December and $1,200 Aurora exchangeable notes due May |
| 2029 | $2,352 | $1,500 senior notes and $852 equivalent euro notes |
| 2030 | $1,250 | 4.30% senior notes |
| 2031 | $1,000 | 4.15% senior notes |
| 2032 | $1,136 | Euro notes |
| 2034 | $2,636 | $1,500 U.S. notes and $1,136 equivalent euro notes |
| 2035 | $1,250 | 4.80% senior notes |
| 2038 | $1,136 | Euro notes |
| 2046 | $852 | Euro notes |
| 2054 | $1,250 | 5.35% senior notes |
| **Total** | **$15,787** | **D: sum of sourced principal amounts** |

The euro-note program is €4.5 billion principal; Uber reported approximately $5.2 billion of issuance proceeds. The filed dollar principal equivalents above reflect quarter-end exchange rates.

The 2028 convertible notes had a $72.54 initial conversion price and capped calls initially covering dilution up to $95.81. They were not convertible at September 30, 2026; settlement permits cash for principal and cash or shares for any excess.

Unrestricted cash and short-term investments were **$10,068 million**: $9,558 million cash and cash equivalents plus $510 million short-term investments. Separately, Uber reported $2,604 million restricted cash and $8,768 million restricted investments, principally tied to insurance and other obligations; these should not be treated as freely distributable liquidity. Uber also had a $7.7 billion revolver maturing in August 2031, undrawn at quarter end, with $351 million of related letters of credit reducing availability. Source: Q3 2026 10-Q, balance sheet and Note 5.

### Current diluted share denominator

At September 30, 2026:

- Actual common shares outstanding were **2,039.285 million** (**S**).
- Q3 diluted weighted-average shares were **2,050.324 million** (**S**).
- Nine-month diluted weighted-average shares were 2,057.222 million.
- Q3 dilution included 9.595 million shares from equity awards, 0.191 million from convertible debt and 2.174 million from other contingent issuances.
- Approximately 53 million potential shares were excluded as anti-dilutive. Unvested RSUs totaled 65.539 million, and options totaled 5.549 million at a $52.23 weighted-average exercise price. These are not simply additive to the denominator because treasury-stock and if-converted treatment depends on market price and vesting.
- Uber repurchased 56.6 million shares for $4.3 billion during the first nine months of 2026. Actual outstanding shares declined from 2,067.905 million at December 2025 to 2,039.285 million at September 2026. About $15 billion remained authorized.

For valuation, **2,050.324 million diluted shares** is the best reproducible current denominator (**J based on S**) because it reflects recent dilution, whereas actual shares outstanding exclude in-the-money and contingent dilution. No primary source supplies a fully diluted November 26 snapshot. Source: Q3 2026 10-Q, Notes 7 and 9.

## How the business works

Uber operates three reportable segments. The business is a collection of local two-sided or multi-sided marketplaces supported by a common consumer account, payments, mapping, dispatch, pricing, safety and risk infrastructure.

### Mobility

Mobility connects riders with drivers and also includes taxis, motorcycles, shared rides, car rental, public-transit integration and related products.

Uber typically earns either:

- a service fee stated as a percentage of the driver’s fare; or
- the spread between the rider’s upfront price and the driver’s time-and-distance-based earnings.

Accounting presentation depends on whether Uber is principal or agent. Where Uber is principal, gross rider payments can be revenue; where it is an agent, revenue is net of driver earnings. This distinction can materially change reported revenue without equivalent changes in Gross Bookings or economics. Source: 2025 10-K, Note 1, “Revenue Recognition.”

FY2025 Mobility Gross Bookings were $97,497 million and revenue was $29,670 million, a derived reported revenue/bookings ratio of 30.43%. The ratio is not a uniform “take rate” because bookings include taxes, tolls and fees, while principal-versus-agent presentation varies by jurisdiction.

In Q3 2026, Mobility generated:

- $29,512 million Gross Bookings, up 18%;
- $7,520 million revenue, down 2%;
- $2,362 million company-defined segment operating income;
- a derived 25.48% revenue/bookings ratio and 8.00% segment-income/bookings ratio.

The revenue decline despite booking growth primarily reflects Uber’s UK operating-model change, which reduced nine-month Mobility revenue by approximately $3.2 billion without a corresponding loss of bookings. Source: Uber, [“Uber Announces Results for Third Quarter 2026”](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-Announces-Results-for-Third-Quarter-2026/), Financial and Operational Highlights and segment tables; Q3 2026 10-Q, MD&A, revenue discussion.

Airport trips accounted for approximately 15% of 2025 Mobility Gross Bookings, creating meaningful exposure to travel cycles, airport access rules and concession arrangements. Source: 2025 10-K, Part I, Item 1A, travel and airport risk discussion.

### Delivery

Delivery connects consumers with restaurants, grocers and other merchants. Uber earns merchant commissions, delivery and service spreads, consumer fees and advertising revenue. Advertising is generally recognized gross based on clicks or other contracted outcomes. Source: 2025 10-K, Note 1.

FY2025 Delivery Gross Bookings were $90,864 million and revenue was $17,248 million. The derived revenue/bookings ratio was 18.98%.

In Q3 2026, Delivery generated:

- $28,539 million Gross Bookings, up 22%;
- $5,488 million revenue, up 23%;
- $1,057 million segment operating income;
- a derived 19.23% revenue/bookings ratio and 3.70% segment-income/bookings ratio.

Delivery growth comes from order volume, new verticals, merchant-funded promotion and advertising. Advertising added $568 million to 2025 Delivery revenue and $538 million during the first nine months of 2026, according to the respective MD&A revenue bridges. This indicates a growing high-margin monetization stream, but Uber does not separately disclose advertising revenue, operating profit or merchant retention.

Uber disclosed 50 million Uber One members in Q1 2026 and said members represented roughly half of combined Mobility and Delivery Gross Bookings. This is a management operating metric, not an audited cohort-retention measure. Source: Uber, [Q1 2026 results](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-Announces-Results-for-First-Quarter-2026/default.aspx), prepared remarks/operating highlights.

### Freight

Freight connects shippers with carriers and provides transportation-management services. Shipper charges are reported as revenue, while carrier payments are cost of revenue; consequently, Freight revenue is close to Gross Bookings and is not comparable with Mobility or Delivery revenue ratios.

FY2025 Freight Gross Bookings were $5,093 million and revenue was $5,099 million. Segment operating income was a derived loss of $109 million. In Q3 2026, Freight produced $1,768 million Gross Bookings, $1,758 million revenue and a $33 million segment loss.

2025 Freight revenue declined as lower revenue per load outweighed volume changes amid a difficult freight market. Q3 2026 bookings rose 35%, reflecting both volume and booking value per trip, but the segment still lost money. There is not yet evidence of a defensible profit pool or moat in Freight.

### Platform activity and unit indicators

For Q3 2026, Uber reported 215 million monthly active platform consumers, up 14%, and 4,061 million trips, up 16%. Derived metrics are:

- 6.30 trips per monthly active platform consumer during the quarter;
- $14.29 consumer-platform Gross Bookings per trip, excluding Freight;
- $3.20 Mobility-plus-Delivery revenue per consumer trip.

These figures are useful engagement and monetization indicators, but not customer-level economics: Uber does not disclose driver or courier earnings per trip, insurance cost per trip, customer acquisition cost, lifetime value, or contribution margin by customer cohort.

Uber’s investor site reported approximately 10.8 million monthly drivers and couriers, 44 million trips per day, more than 15,000 cities and over 75 countries at September 2026. These are management operating statistics. Source: Uber [Investor Relations home page](https://investor.uber.com/home/default.aspx), company overview.

## Customers, suppliers and competition

Uber’s demand side consists of individual riders, delivery consumers, merchants, shippers and enterprise customers. No single named customer concentration is disclosed. However, Uber says a significant portion of Delivery Gross Bookings comes from a limited number of large restaurant groups, giving those groups negotiation leverage and creating renewal risk. Source: 2025 10-K, Part I, Item 1A, customer and merchant concentration risk.

The critical supply side consists of drivers, couriers, restaurants, grocers, carriers, insurers, cloud and mapping providers, payment networks and, increasingly, autonomous-vehicle developers. Most drivers, couriers, merchants and carriers can multi-home with competing platforms; contractual and practical switching costs are generally low.

Uber described its markets as highly competitive and fragmented, with low entry barriers in many services. Named competitors include Lyft, Didi, Bolt and Ola in Mobility; DoorDash, Instacart, Gopuff, Rappi, Delivery Hero and Just Eat Takeaway in Delivery; and traditional brokers and digital freight networks such as C.H. Robinson in Freight. Private cars, taxis, public transport, merchant-owned delivery and direct ordering are substitutes. Source: 2025 10-K, Part I, Item 1 and Item 1A, “Competition.”

Uber’s 2025 geographic revenue was $23,771 million in the United States, $10,609 million in the United Kingdom and $17,637 million elsewhere. These are sourced amounts, but geographic revenue comparisons are distorted by principal-versus-agent presentation and the UK model change. Source: 2025 10-K, Note 13.

No primary source provides a clean, non-overlapping current global market-size measure across rides, food, grocery, advertising, logistics and autonomous transport. Rather than introduce a vendor TAM with incompatible definitions, the observable scale is Uber’s $193,454 million FY2025 Gross Bookings (**D from quarterly segment totals**) and $59,819 million Q3 2026 Gross Bookings (**S**).

## Management, governance and capital allocation

Dara Khosrowshahi is Chief Executive Officer. Andrew Macdonald is President and Chief Operating Officer. Balaji Krishnamurthy became Chief Financial Officer on February 16, 2026. Source: Uber’s [January 30, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000011/uber-20260130.htm), Item 5.02.

Governance features include an independent board chair, annually elected directors, fully independent principal committees, no dual-class structure, no poison pill or classified board, a 25% special-meeting right and 3%-for-three-years proxy access. Uber says 96% of the CEO’s target annual compensation is variable or at risk, and more than 77.5% of annual equity value is subject to TSR or operational-performance conditions. Source: Uber’s [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1543151/000130817926000303/uber014597-defr14a.htm), “Corporate Governance Highlights” and Compensation Discussion and Analysis.

Capital allocation is simultaneously returning capital and expanding through acquisitions. The repurchase program is reducing actual shares, but SBC remains material at $2,074 million TTM. The acquisition agenda increases execution, financing and regulatory risk.

### Material transactions

**Delivery Hero.** Uber offered €41.50 per share for Delivery Hero, implying approximately $14.8 billion equity value and $13.7 billion after adjusting for Uber’s pre-existing holding. Uber described the retained operations as approximately $42 billion of 2025 Gross Bookings across roughly 50 markets; 14 overlapping markets are intended for sale to Prosus/Just Eat Takeaway’s food-delivery operations for approximately $1.6 billion. Closing is targeted for the second half of 2027 and remains subject to antitrust, foreign-investment and other conditions. Source: Uber, [“Uber Announces Acquisition Offer for Delivery Hero”](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-Announces-Acquisition-Offer-for-Delivery-Hero/default.aspx), transaction terms and strategic rationale.

The first acceptance period produced 66.56% acceptance according to [Eurex’s November 10, 2026 corporate-action notice](https://eurexchange.com/ex-en/rules-regs/corporate-actions/corporate-action-information/Delivery-Hero-SE-Cash-Takeover-Updated-10-November-2026--5285646). The additional acceptance period ended November 24, but a final primary-source result was not available by the valuation date. Uber had arranged a €14.2 billion bridge and a €4.0 billion term facility; neither was drawn at September 30. The acquisition would materially change leverage, geographic exposure and integration demands.

**ezCater.** Uber agreed to acquire ezCater for approximately $2.3 billion cash. Uber described the target as having more than $2.5 billion TTM Gross Bookings, high-teens growth, average orders above $400 and positive company-defined operating income. Those target metrics are management representations and not audited in Uber’s filing. Source: Uber, [“Uber to Acquire ezCater”](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-to-Acquire-ezCater-as-it-Brings-Catering-to-Uber-Eats/default.aspx), transaction overview.

Uber also completed SpotHero, Getir-related, Blacklane and Careem-control transactions during 2026. Through Q3 these businesses were collectively immaterial to consolidated revenue and loss, but purchase consideration, acquired intangibles and future integration costs are already relevant.

## Regulation, litigation and cash-flow risks

At September 30, 2026, Uber had recorded approximately **$2.2 billion** of aggregate liabilities for legal, regulatory and non-income-tax matters, including $586 million of non-income taxes. The amount does not measure the full range of reasonably possible loss. Source: Q3 2026 10-Q, Note 11, “Legal and Regulatory Matters.”

### Worker classification

Uber’s contractor model remains exposed to reclassification, minimum-pay, benefits, working-time and collective-rights rules. Relevant matters include:

- Geneva, Switzerland treatment of drivers as employees;
- French classification and social-contribution proceedings;
- New Jersey payroll and unemployment-tax audits;
- continuing U.S. litigation concerning pre-Proposition 22 periods;
- Australia’s November 3, 2026 High Court decision permitting New South Wales payroll-tax treatment, with an accrual included but amount undisclosed.

These are sourced from Q3 2026 10-Q, Note 11. The economic effect may appear through higher driver payments, payroll taxes, insurance and scheduling constraints rather than only legal expense.

The EU [Platform Work Directive 2024/2831](https://eur-lex.europa.eu/eli/dir/2024/2831/oj/eng), Articles 4–6 and 29, requires member-state systems with a rebuttable presumption of employment where facts indicate platform direction and control, and adds algorithmic-transparency and human-review requirements. The transposition deadline is December 2, 2026. National implementation remains uncertain, so the cost consequence is not yet quantifiable.

### UK VAT

HM Revenue & Customs disputes Uber’s VAT treatment from March 2022 through December 2025. Uber disclosed approximately **$3.4 billion (£2.6 billion)** at issue. It had paid approximately **$1.9 billion (£1.4 billion)** and expected to pay another **$1.5 billion (£1.2 billion)** to proceed with the appeal. Uber records the amounts as recoverable and expects to prevail, but the cash is unavailable while the dispute proceeds and recovery is not assured. Source: Q3 2026 10-Q, Note 11, UK VAT matter.

### Insurance

Uber’s current and long-term insurance reserves totaled **$13,709 million** at September 30, 2026: $4,220 million current and $9,489 million long term. Estimation depends on claim frequency, severity, legal developments, medical inflation and long-tail settlement patterns. The market for rideshare-specific coverage also has a limited number of providers. Source: Q3 2026 10-Q, balance sheet and insurance-reserve disclosure; 2025 10-K, insurance risk factors.

Because reserve growth has recently supplied cash, future claim payments can make cash conversion weaker even if accounting operating profit rises.

## Autonomous vehicles

Uber is positioning itself as the demand, dispatch and fleet-services layer for multiple autonomous-vehicle developers rather than building a proprietary driving stack. In Q2 2026, management said AV service was live in seven cities, could reach as many as 15 by year-end, and partners had committed roughly 120,000 vehicles over coming years. Uber expected to commit more than $10 billion over time across equity, infrastructure and offtake arrangements. Source: Uber, [Q2 2026 prepared remarks](https://investor.uber.com/files/doc_earnings/2026/q2/transcript/Uber-Q2-26-Prepared-Remarks.pdf), pp. 4–5.

In Q3, Uber targeted roughly 700 driverless vehicles by year-end and more than 2,000 in 2027. Its expanded Pony.ai agreement separately contemplates over 2,000 robotaxis in Europe. Sources: Uber’s [Q3 2026 results](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-Announces-Results-for-Third-Quarter-2026/) and [Pony.ai partnership release](https://investor.uber.com/news-events/news/press-release-details/2026/Pony-ai-and-Uber-Expand-Partnership-to-Deploy-Over-2000-Robotaxis-in-Europe/default.aspx).

This is not yet a proven moat. Uber’s own 10-K warns that AV developers may operate directly, terminate partnerships, grant exclusivity elsewhere or become competitors; Waymo already operates both directly and through Uber. Partner economics, utilization, capital needs, accident liability and regulatory permission remain unknown.

## Moat assessment

The evidence supports meaningful scale advantages but not strong contractual captivity. Uber’s large installed marketplace can improve availability, utilization, matching and product breadth in dense cities. Against that, suppliers and consumers can multi-home, local competitors can subsidize adoption, regulation is jurisdiction-specific, and autonomous fleets could alter bargaining power.

No moat is classified structural with high confidence. Existing advantages are mostly **outcome-dependent** because their durability depends on continued marketplace liquidity, cross-product engagement and Uber retaining a meaningful role in autonomous transport.

## Required end tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | **$56,526 D** | **$52,017 S** | **$43,978 S** | **$37,281 S** |
| Operating income | **$7,034 D** | **$5,565 S** | **$2,799 S** | **$1,110 S** |
| Net income attributable to Uber | **$3,465 D** | **$10,053 S** | **$9,856 S** | **$1,887 S** |
| Depreciation and amortization | **$769 D** | **$719 S** | **$711 S** | **$823 S** |
| Capital expenditure: purchases of property and equipment | **$314 D** | **$336 S** | **$242 S** | **$223 S** |
| Working-capital investment; negative means cash source | **$(1,493) D** | **$(2,227) D** | **$(2,374) D** | **$(165) D** |
| Stock-based compensation | **$2,074 D** | **$1,826 S** | **$1,796 S** | **$1,935 S** |
| Cash paid for acquisitions, net of cash acquired | **$1,566 D** | **$815 S** | **$0 S** | **$0 S** |
| Acquired intangible assets recognized in purchase accounting | **$498 D** | **$132 S** | **$0 S** | **$0 S** |
| Purchases of non-marketable equity securities | **$1,195 D** | **$676 S** | **$289 S** | **$52 S** |
| Expensed research and development | **$4,152 D** | **$3,402 S** | **$3,109 S** | **$3,164 S** |
| Capitalized software/R&D additions | **N/D; included within capex where capitalized** | **N/D** | **N/D** | **N/D** |
| Cash flow from operating activities | **$10,735 D** | **$10,099 S** | **$7,137 S** | **$3,585 S** |
| CFO less capex | **$10,421 D** | **$9,763 D** | **$6,895 D** | **$3,362 D** |
| Company-defined operating income before selected reconciling items | **$8,248 D** | **N/A under subsequently recast CODM measure** | **N/A** | **N/A** |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year: 2025 | Revenue, prior fiscal year: 2024 | Operating income, latest fiscal year: 2025 |
|---|---|---:|---:|---:|
| Mobility | Rides and related mobility products; service fee or spread between rider price and driver earnings, with gross or net presentation depending on principal/agent status | **$29,670 S** | **$25,087 S** | **$7,207 D** |
| Delivery | Restaurant, grocery and retail delivery; merchant commissions, consumer fees, delivery spreads and click/outcome-based advertising | **$17,248 S** | **$13,750 S** | **$3,153 D** |
| Freight | Digital freight brokerage and transportation management; shipper charges are revenue and carrier payments are cost of revenue | **$5,099 S** | **$5,141 S** | **$(109) D** |
| Unallocated corporate and reconciling costs | Corporate operations, central R&D and items excluded from the company-defined segment operating measure | **—** | **—** | **$(4,686) D** |
| **Consolidated** |  | **$52,017 S** | **$43,978 S** | **$5,565 S** |

*Segment operating income uses the CODM measure introduced in 2026 and recast comparative periods. FY2025 amounts are derived from recast nine-month results plus disclosed Q4 amounts; unallocated costs include $3,798 million corporate operations and $888 million other reconciling items. Sources: Q3 2026 10-Q, Note 10, and Uber’s Q4/FY2025 segment reconciliation.*

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Local marketplace liquidity and density | Mobility and Delivery | Cost and scale | Shorter waits, broader availability, better matching and potentially higher driver/courier utilization | Existing consumer demand and active supply in thousands of local markets, supported by dispatch, payments, safety and risk systems | Rival subsidies, sustained multi-homing, service deterioration, local regulation or AV fleets bypassing Uber eliminate the liquidity advantage | **Outcome-dependent J** |
| Cross-product account and Uber One | Mobility and Delivery | Customer captivity | Higher frequency, lower cross-sell friction and more opportunities to monetize the same consumer | Shared identity, payment method, membership benefits and access to both rides and delivery | Benefits are copied, membership economics deteriorate, consumers multi-home without friction, or either core product loses relevance | **Outcome-dependent J** |
| Global operating, fraud, pricing and risk infrastructure | Whole company | Scarce resources and know-how | Spreads technology, compliance and operational costs across very high transaction volume and speeds entry into adjacent products | Accumulated operating data, integrations, payments, safety processes and regulatory experience across more than 15,000 cities | Core technology commoditizes, safety or trust fails, regulation fragments the platform, or a new transport architecture makes the stack obsolete | **Outcome-dependent J** |
| Merchant advertising inventory | Delivery | Strategic position | Monetizes high-intent ordering traffic beyond the delivery commission and can raise revenue without proportionate delivery cost | Transaction-level consumer intent and merchant access inside the ordering workflow | Consumer traffic declines, merchants resist pricing, competing marketplaces offer equivalent reach, or ads weaken the consumer experience | **Outcome-dependent J** |
| Licenses, airport access and local regulatory capability | Mobility | Legal and regulatory position | Permission to operate and ability to navigate jurisdiction-specific requirements can delay smaller entrants | Local authorizations, compliance systems, policy relationships and operating history | Rules standardize access, licenses are withdrawn, reclassification changes economics, or regulators impose equal-access requirements | **Outcome-dependent J** |
| Multi-partner autonomous-vehicle aggregation | Mobility | Strategic position | Could aggregate consumer demand across AV developers and improve fleet utilization without owning the driving stack | Current consumer demand, dispatch capability and multiple announced AV partnerships | Developers go direct or exclusive, partner economics leave Uber little margin, deployments fail to scale, or Uber’s capital commitments produce poor returns | **Outcome-dependent J** |
| Freight marketplace | Freight | Other: no demonstrated moat | No durable benefit established; scale could eventually improve matching | Current losses and near-100% revenue/bookings presentation provide no evidence of pricing power or protected returns | A sustained positive margin with superior shipper/carrier retention would be required to establish a barrier | **Outcome-dependent J** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What leverage, dilution and integration burden will the Delivery Hero acquisition ultimately create? | Initial acceptance reached 66.56%; the additional period has ended, but final acceptance, remedies, target net debt and financing mix were not yet fully established on the valuation date | Final tender result, regulatory decisions, disposal proceeds, definitive financing draw, purchase accounting and an audited combined balance sheet |
| Can Uber retain attractive economics when autonomous vehicles scale? | Partnerships and vehicle commitments are expanding, but Uber expects more than $10 billion of capital commitments and partners may also operate directly | City-level AV bookings, utilization, revenue share, insurance and fleet-service costs, capex/offtake terms, and evidence of partner renewals |
| How much recent cash conversion is durable after insurance claims and UK VAT payments? | TTM CFO was $10.7 billion, but working capital supplied $1.5 billion and insurance reserves reached $13.7 billion; further UK VAT payment is expected | Multi-year cash claims, reserve development tables, VAT appeal outcome and cash flow excluding insurance-reserve growth |
| What is the steady-state cost of worker classification and EU platform-work implementation? | Multiple jurisdictions are litigating or legislating employment presumptions, payroll tax, minimum pay and algorithmic controls | National implementing laws, final court rulings, per-trip labor-cost disclosure and evidence of offsetting price or utilization changes |
| Is Delivery advertising incremental and sustainably high margin? | Advertising contributed $568 million to the 2025 revenue bridge and $538 million in nine months of 2026, but revenue, margin and merchant retention are not separately disclosed | Separate advertising revenue, contribution profit, advertiser retention, ad load and evidence that ads do not reduce ordering conversion |
| Can Freight generate returns above its cost of capital? | Revenue is near Gross Bookings and the segment remained loss-making even as Q3 bookings grew 35% | Sustained positive segment income and cash flow, disclosed load economics, shipper/carrier retention and evidence of differentiated pricing or service |
| Will buybacks more than offset SBC and acquisition-related issuance over a full cycle? | Actual shares declined during 2026, but TTM SBC was $2.1 billion and 53 million potential shares were anti-dilutive in Q3 | Year-end fully diluted shares, vesting and option exercises, acquisition consideration, repurchase prices and multi-year SBC as a percentage of operating cash flow |