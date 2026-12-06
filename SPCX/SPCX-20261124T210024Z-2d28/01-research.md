# SPCX research

## Scope and evidence

**Valuation date:** November 24, 2026, read from the shell in America/Chicago.

**Security:** SPCX names Space Exploration Technologies Corp.’s Class A common stock, $0.001 par value, registered on The Nasdaq Stock Market LLC and Nasdaq Texas, LLC. The company is a Texas corporation. The earlier SPAC and New Issue ETF changed its ticker from SPCX to SPCK effective April 7, 2026, removing the possible ticker ambiguity. [SpaceX Form 8-K, cover, filed November 6, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026071689/spcx-20261104.htm); [ETF Form N-1A supplement, filed April 2, 2026, “Effective April 7”](https://www.sec.gov/Archives/edgar/data/1719812/000199937126007611/R2.htm). Retrieved November 24, 2026.

The principal primary sources are:

- [SpaceX Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), filed October 20, 2026: cover; Part I, Item 1, financial statements pp. 4–9 and Notes 3, 9, 12–20; Item 2, key metrics, segment results and liquidity pp. 38–54; Part II, Item 1. Retrieved November 24, 2026.
- [SpaceX final prospectus, Form 424B4](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm), filed June 12, 2026: Prospectus Summary; Risk Factors; MD&A; Business—Competition; Management—Executive Officers and Controlled Company Exemption; financial statements F-5 onward, particularly Notes 1–3 and segment information. Retrieved November 24, 2026.
- [SpaceX Form 8-K, Item 8.01, GPU finance-lease commitment](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm), filed October 26, 2026. Retrieved November 24, 2026.
- [SpaceX Form 8-K, Item 5.02, Donald Harrison resignation](https://www.sec.gov/Archives/edgar/data/1181412/000162828026071689/spcx-20261104.htm), filed November 6, 2026. Retrieved November 24, 2026.

Throughout:

- **Sourced** means directly reported in a primary filing.
- **Derived** means arithmetic from sourced figures.
- **Judgment** means an analytical classification, normalization choice, or moat assessment.

The reproducible calculations are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261124T210024Z-2d28/workings/01-research-baseline.ps1). It uses `[decimal]` arithmetic, begins with a 2 + 3 = 5 control, and prints all material TTM, capitalization, and unit calculations.

## Security and share count

Class A has one vote per share. Class B has ten votes and converts one-for-one into Class A. At October 15, 2026, 8,246,541,218 Class A and 5,334,522,491 Class B shares were legally outstanding, or 13.581064 billion total. [Q3 2026 10-Q, cover and Note 12, pp. 25–26](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

That legal count is not the most useful valuation denominator because it includes 1,302,072,285 restricted Class B shares held and voted by Elon Musk but subject to extreme, unmet performance conditions. One billion require both market-cap milestones and a permanent Mars colony of at least one million people; 302.1 million require market-cap milestones and non-Earth data centers delivering 100 terawatts of compute per year. [Final prospectus, “Capitalization,” “Principal Shareholders,” and Note 14—CEO awards](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

The share-count bridge is:

| Measure | Shares, billions | Status |
|---|---:|---|
| Legal Class A + Class B outstanding, October 15 | 13.581 | Sourced |
| Less unearned Musk restricted Class B | (1.302) | Sourced |
| Estimated earned current basic count | 12.279 | Derived |
| Plus Q3 treasury-stock-method option, RSU and ESPP increment | 0.533 | Sourced Q3 average; applied as an approximation |
| **Estimated current economic diluted count** | **12.812** | **Derived** |
| Gross non-contingent count before treasury-stock offsets: earned basic + 508M options + 142M RSUs | 12.929 | Derived |
| Gross count if all 1.333B disclosed performance/market awards are earned | 14.262 | Derived; excludes 324M shares reserved for future, ungranted awards |

Q3’s reported weighted-average diluted count was 12.475 billion, comprising 11.942 billion basic shares and 533 million incremental equivalents. Another 19 million anti-dilutive awards and 1.333 billion awards with unmet performance/market conditions were excluded. [Q3 2026 10-Q, Note 13, pp. 26–27](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

**Modeling implication:** 12.812 billion is the best available current economic diluted estimate, but 12.475 billion and 14.262 billion should be retained as low and high denominator checks. The exact current treasury-stock result cannot be established without the valuation-date share price, award-by-award exercise prices, and post-quarter award activity.

## Accounting perimeter and comparability

SpaceX acquired xAI on February 2, 2026. xAI had acquired X on March 28, 2025. Because Musk controlled all entities, both mergers were treated as common-control reorganizations: all presented periods retrospectively combine SpaceX, xAI and X at historical carrying values, with intercompany transactions eliminated and no new xAI/X goodwill. Thus the 2023–2025 history is not historical standalone SpaceX. [Final prospectus, financial statements, Note 1—Organization and common-control mergers, F-11](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Cursor is different. It was acquired on August 14, 2026 and is included only from that date. The $42.474 billion preliminary purchase consideration comprised $38.293 billion of issued shares and $4.181 billion of replacement awards; $36.646 billion became goodwill and $5.300 billion identifiable intangibles. Mesh Optical added $249 million of equity consideration. Cursor contributed $608 million of revenue from closing through September 30, but its standalone net income could not be determined after integration. [Q3 2026 10-Q, Note 20, pp. 34–36](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Consequently, the TTM calculation is arithmetically sound—FY2025 plus nine months 2026 less nine months 2025—but it crosses a rapid change in product mix, cloud monetization, capital structure and acquisition scope. It is a baseline, not a steady-state run rate.

## Financial baseline and reinvestment

All figures below are USD millions unless stated otherwise.

TTM through September 30, 2026 was derived as:

> FY2025 + nine months ended September 30, 2026 − nine months ended September 30, 2025.

The source statements are the [prospectus consolidated statements of operations and cash flows, F-6 and F-9](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm) and [Q3 2026 10-Q statements of operations and cash flows, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

TTM revenue was $32.043 billion, operating loss $668 million, net loss $2.760 billion, and cash from operations $15.762 billion. PP&E purchases were $54.960 billion—171.5% of revenue—making free cash flow before acquisitions and bought intangibles negative $39.198 billion.

Cash from operations benefited from a derived $2.009 billion working-capital source. The largest nine-month 2026 source was a $4.922 billion increase in deferred revenue, partially offset by receivables, inventory, prepaid assets and payables. Deferred revenue mainly relates to Space and Connectivity enterprise/government contracts; it represents customer financing but also future performance obligations. [Q3 2026 10-Q, cash-flow statement p. 9 and Note 3, pp. 12–13](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

The company separately spent $866 million on intangible assets during the TTM period and recorded $42.723 billion of noncash share consideration for Cursor and Mesh. Capitalized interest was $93 million TTM. All software development costs were expensed in 2023–2025; R&D generally is expensed as incurred. TTM R&D was $14.495 billion. [Final prospectus, Note 2—R&D and Software Development Costs](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [Q3 2026 10-Q, cash-flow statement and Note 20](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

### Earnings normalization

A single “normalized net income” would be falsely precise because SI’s operating scale, acquisitions, financing and tax profile changed within the period. The identifiable adjustments are:

| Item | Amount | Period/effect | Normalization view |
|---|---:|---|---|
| Acquisition-related SBC | $1,217 | TTM operating expense, almost entirely SI | Separately identify, but do not remove permanently. Related awards have $23.376B of post-acquisition service value subject to forfeiture and are expected to be expensed over a weighted-average 2.8 years. |
| Restructuring | $9 | TTM operating expense, derived | Legacy X reduction; reasonable to exclude from an illustrative operating normalization. |
| Impairment | $9 | TTM operating expense, derived | Reasonable to exclude, but repeated historic impairments warn against assuming zero future write-downs. |
| Debt-extinguishment loss | $1,545 | Nine months 2026, below operating income | Financing one-off; exclude from normalized operating and pre-tax earnings. |
| TBC unrealized gain | $561 | Q3 2026 other income; related-party investment | Non-operating fair-value gain; exclude. |
| Provisional deferred-tax benefit | $449 | Q3 2026 | Acquisition-related valuation-allowance release; exclude from a recurring tax rate. |
| Digital-asset fair-value loss | $565 | TTM, derived | Non-operating mark-to-market; exclude from operating earnings but retain in equity-value reconciliation. |
| Total SBC | $4,736 | TTM operating expense | Economic dilution/employee compensation; do not remove simply because noncash. |
| X brand impairment | $3,775 | FY2023 | Clearly nonrecurring accounting charge following the Twitter-to-X rebrand. |
| Digital-asset gain | $955 | FY2024 | Non-operating unrealized gain. |
| FY2024 tax benefit | $549 | FY2024 | Not a reliable recurring tax rate. |

Sources: [prospectus statements of operations/cash flows and Note 19](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [Q3 2026 10-Q, cash flows and Notes 14, 15, 17 and 20](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Excluding only acquisition SBC, restructuring and impairment produces an **illustrative TTM operating profit of $567 million**, derived from `-$668M + $1,217M + $9M + $9M`. This is not normalized economic profit: fully excluding the retention awards would ignore real dilution and their continuing 2.8-year expense period.

## Liquidity, debt and commitments

At September 30, 2026, SpaceX had:

- $51.294 billion cash and equivalents;
- $38.561 billion short-term marketable securities;
- $38.006 billion debt principal;
- $983 million finance-lease liabilities; and
- derived net cash plus marketable securities of **$50.866 billion** after debt and finance leases.

The carrying value of debt and leases was $38.844 billion, with $2.698 billion current and $36.146 billion long term. [Q3 2026 10-Q, balance sheet p. 4, Note 9, pp. 16–21, and Item 2—Liquidity](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Debt composition was $25.000 billion of unsecured SpaceX notes, $27 million of residual X notes, and $12.979 billion of other financings—primarily failed sale-leaseback financing of SI equipment—plus finance leases. The SpaceX notes carry 5.350%–6.650% coupons, a 5.855% weighted coupon and 6.072% effective rate. Other financings had a 6.3% weighted fixed rate. Of the other financing, $12.897 billion was related-party debt associated with Valor Equity Partners, whose founder Antonio Gracias is a SpaceX director. [Q3 2026 10-Q, Notes 9 and 17](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

| Principal maturity | USD millions |
|---|---:|
| Remainder of 2026 | 495 |
| 2027 | 2,425 |
| 2028 | 2,867 |
| 2029 | 3,422 |
| 2030 | 3,597 |
| Thereafter | 25,200 |
| **Total** | **38,006** |

The $25 billion SpaceX notes mature in five tranches on July 15 of 2031, 2033, 2036, 2046 and 2056. A $5 billion revolver was undrawn and expires May 19, 2031. The company had a technical revolver default following the xAI acquisition, waived in March 2026, and was compliant at quarter-end. [Q3 2026 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Contractual financing exposure is larger than reported debt:

- At September 30, SpaceX had $37.840 billion of non-cancelable commitments, principally SI infrastructure, third-party cloud capacity and spectrum. $25.569 billion was scheduled for 2027. [Q3 2026 10-Q, Note 16, pp. 28–31](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).
- On October 24 it signed a binding commitment for an approximately $40 billion GPU finance lease managed by Apollo. Equipment is to arrive in tranches; each schedule is expected to run roughly five to 5.25 years, with quarterly principal-like rent equal to one-twentieth of financed cost plus a fixed rate and costs. The rate had not yet been set, closing remained conditional, and delivery was expected during first-half 2027. [October 26 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm).

The post-quarter lease was not in September debt or commitment schedules. How much replaces planned cash capex rather than adding to total economic investment is not disclosed.

## How the business works

### Space

Space sells:

- **Launch Services:** fixed-price Falcon 9 and Falcon Heavy missions for commercial, civil, international and government customers, generally recognized at launch.
- **Launch & Development:** spacecraft development and mission services using Falcon, Dragon and Starship, often long-duration fixed-price government contracts recognized over time using cost-to-cost progress.

Internal Starlink launches generate no segment revenue; their launch costs are capitalized into Connectivity satellites. [Final prospectus, Note 2—Revenue Recognition and Note 3—Revenue](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [Q3 2026 10-Q, Item 2—Space](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

In 2025, Falcon performed 165 launches: 43 customer and 122 internal. Customer launches were approximately flat versus 45 in 2024 even as total launches rose from 134. Through nine months 2026 there were 110 Falcon launches—29 customer and 81 internal—plus three internal Starship launches. Space revenue nevertheless rose 2.2% year over year in nine months 2026 because of favorable customer mix and development-contract timing. [Final prospectus, MD&A—Space key metrics](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [Q3 2026 10-Q, key metrics pp. 38–40 and Space results pp. 45–46](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

2025 Launch Services revenue of $2.576 billion divided by 43 customer launches gives **$59.9 million per customer launch**, derived. This is not a list price or true unit margin: it mixes Falcon variants, rideshare and revenue-recognition timing. Cost per launch is not disclosed.

SpaceX reported roughly 620 Falcon 9 launches through March 2026, more than 99% mission success, more than 570 booster landings, and more than 540 missions using flight-proven rockets. It says 2025 represented over half of global orbital launches and over 80% of mass to orbit. These are company-reported operating-position measures, not independently audited market-share figures. In 2025 it launched 11 of 12 U.S. National Security Space Launch medium/heavy missions and all five U.S. crew/cargo ISS missions. [Final prospectus, Business—Falcon and Competitive Strengths](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Space’s current constraint is not demand alone: 2025 operating loss was $657 million and nine-month 2026 loss was $1.211 billion because Starship development is expensed before commercialization. Falcon is operational; Starship’s future payload cadence, full reuse and unit cost remain unproven. The filing specifically states Falcon cannot deploy the planned V3 broadband or V2 mobile satellites, making several growth initiatives dependent on Starship. [Q3 2026 10-Q, Note 18](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm); [final prospectus, Risk Factor—Starship development and cadence](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

### Connectivity

Connectivity comprises:

- Starlink consumer broadband: monthly subscriptions plus generally a one-time terminal kit;
- enterprise aviation, maritime, land mobility and fixed-site contracts priced through subscriptions, data use, capacity or percentage completion;
- Starshield and other long-term government contracts; and
- Starlink Mobile revenue sharing or fixed/per-user fees with mobile network operators.

[Final prospectus, Business and MD&A—Connectivity](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Consumer revenue was $7.208 billion of 2025 segment revenue of $11.387 billion. Subscribers rose from 2.3 million in 2023 to 4.4 million in 2024, 8.9 million in 2025 and 13.6 million by September 2026. Annual ARPU fell from $99 to $91 to $81 over 2023–2025; Q3 2026 ARPU was $69 versus $83, while nine-month ARPU was $67 versus $84. The decline reflected international expansion and lower-priced plans. [Final prospectus, MD&A—Starlink key metrics](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [Q3 2026 10-Q, key metrics pp. 39–40 and Connectivity results pp. 46–48](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Dividing 2025 consumer revenue by $81 monthly ARPU and 12 months implies **7.416 million average consumer service lines**, consistent with growth from 4.4 million to 8.9 million. This is derived; a service line is not necessarily one person or household.

Connectivity is the current operating-profit engine: $4.423 billion operating income in 2025 and $5.211 billion in nine months 2026. Its nine-month revenue grew 56.8%, including $2.556 billion more consumer revenue and $2.081 billion more aviation, maritime, enterprise and government revenue. Its costs also include satellite depreciation, kit production, customer installations, ground operations and support. Per-subscriber churn, acquisition cost, satellite capacity utilization, kit margin and replacement capex are not disclosed.

At September 2026 the company reported more than 11,100 broadband/mobile satellites and service across 174 countries, territories and markets. [Q3 2026 10-Q, Item 2—Overview](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

### SI

The renamed **SI** segment combines:

- X advertising, subscriptions and data/API products;
- Grok consumer subscriptions, APIs and enterprise applications;
- terrestrial AI compute/cloud capacity;
- Cursor’s AI-assisted software engineering platform; and
- Mesh Optical data-center hardware capabilities.

Before 2026 cloud monetization and Cursor, the recast 2025 segment generated $1.844 billion advertising revenue and $1.357 billion AI solutions/infrastructure revenue, for $3.201 billion total and a $6.355 billion operating loss. [Final prospectus, Note 3 and segment information](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

The 2026 profile changed sharply. Q3 SI revenue was $7.560 billion, comprising $7.022 billion solutions/infrastructure and $538 million advertising; operating income was $431 million after $1.217 billion acquisition-related SBC. Nine-month revenue was $10.939 billion and operating loss $3.295 billion. Cursor contributed $608 million from August 14. [Q3 2026 10-Q, Notes 3, 14, 18 and 20](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Customer concentration is material. Anonymous Customer B, entirely in SI, represented 34.5% of Q3 and 24.2% of nine-month consolidated revenue. Customer A represented 16.6% and 17.3%, respectively, across all segments. The filing does not identify either customer. [Q3 2026 10-Q, Note 3—Concentration of Risk](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Separately, the prospectus disclosed May 2026 Anthropic cloud agreements covering approximately 325,000 NVIDIA GPUs at $1.25 billion per month through May 2029, after reduced ramp fees. Either party may terminate after the initial three months on 90 days’ notice. The derived contract rate is about **$3,846 per GPU-month**, but this is revenue, not profit; the filing provides no contract-specific power, depreciation, financing or support cost. [Final prospectus, cloud-services agreement disclosure](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Nameplate compute rose from 0.6 GW to 1.7 GW in the year to September 2026. Nameplate means installed GPUs multiplied by their all-in power; it is not utilization or actual electricity consumption. [Q3 2026 10-Q, key metrics p. 40](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

X and Grok provide a potential distribution/data asset. At March 2026, the company estimated 550 million monthly active users across X/Grok, including 117 million who used Grok features, and approximately 350 million daily X posts. Those are company-defined and estimated metrics; no September update was disclosed. [Final prospectus, Prospectus Summary and Business—X/Grok](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

The evidence does not yet establish SI customer retention, cloud utilization, return on compute investment, Cursor standalone margin or the durability of Grok subscriptions. The 90-day cloud termination right and customer concentration are particularly important.

## Industry, competition and position

Management estimates a $28.5 trillion “quantifiable TAM”: $370 billion Space, $1.6 trillion Connectivity and $26.5 trillion AI/SI, including $22.7 trillion of enterprise applications. These categories use different methods and include broad spending pools; they are not comparable annual addressable revenue or a growth forecast. The prospectus says China and Russia are excluded. [Final prospectus, Market Opportunity](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

| Market | Company’s disclosed size | Current evidence of position | Limitation |
|---|---:|---|---|
| Space-enabled solutions | $370B in 2025, citing Novaspace | Over half of 2025 orbital launches and >80% mass to orbit; primary U.S. government launch provider by disclosed 2025 mission count | Market includes manufacturing, satellite operation and navigation, much broader than SpaceX’s external Space revenue. |
| Connectivity | $1.6T management estimate: $870B broadband and $740B mobile | 13.6M consumer service lines, >11,100 satellites, 174 markets | Derived from household/user and assumed ARPU pools; not measured satellite-industry revenue. |
| SI/AI | $26.5T management estimate | 1.7 GW nameplate compute; rapid 2026 cloud revenue; X/Grok distribution; Cursor acquisition | $22.7T is broad enterprise-app spending. Current customer concentration and capital intensity make the TAM unsuitable as a valuation base without unit economics. |

Competitors named by SpaceX include:

- Space: ULA, Arianespace, Northrop Grumman, Blue Origin, Rocket Lab, Firefly, Relativity and national agencies.
- Connectivity: terrestrial cable, fiber and mobile networks; EchoStar, SES, Viasat, OneWeb, Amazon LEO, Telesat and other constellations; AST SpaceMobile, Lynk, Globalstar and Skylo in direct-to-device.
- SI: OpenAI, Anthropic, Google, Meta, Microsoft, open-source models, CoreWeave/Nebius and hyperscalers, plus Threads, Reddit and TikTok for X.

[Final prospectus, Business—Competition, pp. 219–221](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

The disclosed data establish rapid company growth, but not a reliable independent industry growth rate for the combined markets. The categories are too heterogeneous to apply one growth statistic.

## Customers, suppliers and operational dependencies

Government customers matter disproportionately to Space and Starshield. Qualification, reliability, security requirements and long development programs create repeat-business advantages, but programs remain subject to appropriations, recompetes, launch failures and government termination rights.

Connectivity’s consumer contracts are generally cancellable, while enterprise and government deployments may involve installation and multi-year operational integration. The filing does not disclose segment churn or remaining contract term by customer.

The company is vertically integrated—management says roughly 80% of Starship is manufactured internally—but remains exposed to sole- or limited-source suppliers for some materials and components. Direct chip suppliers depend on a concentrated set of advanced fabs, and SpaceX had no long-term material arrangements with direct chip suppliers, purchasing GPUs on purchase orders. SI also depends on power, natural gas, turbines, water and telecommunications. [Final prospectus, Risk Factors—Supply Chain and AI Infrastructure; Business—Manufacturing](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

This creates opposing economics:

- Vertical integration reduces coordination and supplier margins and accelerates iteration.
- It also concentrates execution, capital and fixed-cost risk inside SpaceX.
- SI’s large financing commitments secure hardware but do not prove economical utilization.

## Management, control and capital allocation

Elon Musk is founder, CEO, CTO and chair; Gwynne Shotwell is president, COO and director; Bret Johnsen has been CFO since 2011. [Final prospectus, Management—Executive Officers and Directors](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

At the IPO, Musk was expected to control approximately 82.3%–82.4% of voting power. Class B holders separately elect 51% of the board, and Musk held the majority of Class B. The company therefore uses Nasdaq “controlled company” exemptions. The exact post-Cursor voting percentage is not given in the Q3 10-Q, but the governance control remains evident. [Final prospectus, Controlled Company Exemption and Principal Shareholders](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

The IPO board had eight members. Class B director Donald Harrison resigned effective November 4, 2026, stating no disagreement; no replacement was disclosed in that filing. [November 6 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1181412/000162828026071689/spcx-20261104.htm).

Related-party exposure includes:

- $480 million of Tesla Megapacks purchased in nine months 2026;
- $12.897 billion of Valor-related failed sale-leaseback debt;
- a $561 million unrealized gain on The Boring Company, which Musk controls; and
- a SpaceX special committee evaluating a possible Tesla combination, with no agreement or determination as of the 10-Q.

[Q3 2026 10-Q, Notes 17 and Item 2—Potential Tesla Combination](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Control enables unusually rapid capital allocation, but minority holders have limited ability to stop acquisitions, related-party financing, compensation design or a potential Tesla transaction.

## Regulation and litigation

Space launches and reentries require FAA licenses and environmental approvals. Starlink requires FCC spectrum and satellite authorizations plus country-by-country approvals; FCC authorizations typically run 10–15 years and require renewal. Export-controlled operations are subject to ITAR, EAR and OFAC. SI faces privacy, copyright, content, AI, environmental and power-generation regulation. [Final prospectus, Risk Factors and Business—Regulatory Matters](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Material disclosed proceedings include:

| Matter | Status and cash-flow mechanism |
|---|---|
| EU Digital Services Act | European Commission imposed a €120M fine in December 2025; SpaceX/X parties appealed in February 2026. |
| Vidstream patent case | $105M jury award plus $67M prejudgment interest; appeal and cross-appeal pending. |
| Dutch privacy actions | SDBN claims 11M users and €250–€2,500 per person, but the court declined to let it proceed as a class action and was considering a stay. A separate SOMI action claims to represent 7.8M users. Headline claimed amounts are not probable-loss estimates. |
| Grok image litigation | Multiple class and individual actions alleging nonconsensual explicit imagery, plus an October 2026 Virginia attorney-general notice; damages and injunction exposure not estimable. |
| COLOSSUS II Clean Air Act | NAACP alleges mobile gas turbines lack proper permits; injunction risk could affect compute availability as well as fines. |
| SI construction dispute | SpaceXAI seeks more than $500M; defendants assert counterclaims/liens of about $569M. |
| Recorded accrual | $350M at September 30 versus $399M at year-end 2025; other reasonably possible loss ranges were not estimable. |

Source: [Q3 2026 10-Q, Note 16—Legal Proceedings, pp. 28–31](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

These claims should not simply be added together. Several are appeals, plaintiff assertions or non-estimable ranges; the more important valuation issue is the combination of cash awards, operational injunctions, product restrictions and compliance cost.

## What is not presently a moat

The following are important assets or opportunities but do not yet meet the requested moat definition:

- Starship’s intended full reuse, orbital AI compute and Mars capabilities are development outcomes, not current barriers.
- A large cash balance and ability to raise debt fund competition but do not prevent it.
- SI’s 1.7 GW installed compute and fast data-center construction are assets and execution evidence; no disclosed cost or return comparison proves durable excess economics.
- The Anthropic agreement supplies revenue but is terminable on 90 days’ notice.
- Cursor is a valuable product and talent acquisition, but only 47 days of consolidated revenue and no standalone margin/retention data are disclosed.
- Terafab is a framework and future initiative, not an established manufacturing barrier.

## Required closing tables

### Baseline

USD millions except share counts. Negative working-capital investment means a cash source. TTM figures are derived; fiscal-year figures are sourced from the prospectus financial statements.

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | **32,043 (D)** | 18,674 (S) | 14,015 (S) | 10,387 (S) |
| Operating income (loss) | **(668) (D)** | (2,589) (S) | 466 (S) | (3,505) (S) |
| Net income (loss) | **(2,760) (D)** | (4,937) (S) | 791 (S) | (4,628) (S) |
| Depreciation & amortization | **10,851 (D)** | 6,701 (S) | 3,824 (S) | 2,635 (S) |
| PP&E capex | **54,960 (D)** | 20,737 (S) | 11,163 (S) | 4,415 (S) |
| Working-capital investment | **(2,009) (D)** | (2,089) (D) | (1,673) (D) | (2,006) (D) |
| Stock-based compensation | **4,736 (D)** | 1,947 (S) | 784 (S) | 679 (S) |
| Cash from operations | **15,762 (D)** | 6,785 (S) | 5,776 (S) | 4,520 (S) |
| Free cash flow before acquisitions: CFO − PP&E capex | **(39,198) (D)** | (13,952) (D) | (5,387) (D) | 105 (D) |
| R&D expense | **14,495 (D)** | 8,643 (S) | 3,464 (S) | 2,105 (S) |
| Bought intangible assets, cash | **866 (D)** | 0 separately reported (S) | 0 separately reported (S) | 0 separately reported (S) |
| Capitalized software/R&D | **0 identified (S)** | 0; software expensed (S) | 0; software expensed (S) | 0; software expensed (S) |
| Capitalized interest | **93 (D)** | 169 (S) | 0 (S) | 0 (S) |
| Noncash business acquisitions | **42,723 (D)** | 0 separately reported (S) | 0 separately reported (S) | 0 separately reported (S) |
| Estimated economic diluted shares, billions | **12.812 (D)** | Not comparable pre-IPO | Not comparable pre-IPO | Not comparable pre-IPO |

### Segments

USD millions. The company changed the historic “AI” segment name to “SI” without changing the three-segment reporting structure. All corporate costs are allocated; there is no separately reported unallocated-cost reconciliation. Source: [prospectus Note 3 and segment tables](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year 2025 | Revenue, prior fiscal year 2024 | Operating income, latest fiscal year 2025 |
|---|---|---:|---:|---:|
| Space | Falcon launch services recognized at mission completion; long-duration spacecraft, Dragon, Starship and government development/mission contracts recognized primarily by cost-to-cost progress. Internal constellation launches earn no segment revenue. | 4,086 | 3,796 | (657) |
| Connectivity | Starlink consumer subscriptions and terminal kits; enterprise capacity/data/subscriptions; Starshield government contracts; mobile-operator revenue sharing or per-user/fixed fees. | 11,387 | 7,599 | 4,423 |
| SI | X advertising/subscriptions/data; Grok consumer and enterprise products/APIs; AI cloud capacity; Cursor software; associated infrastructure services. | 3,201 | 2,620 | (6,355) |
| Unallocated costs | None separately reported; costs are assigned to the three operating segments. | 0 | 0 | 0 |
| **Total** |  | **18,674** | **14,015** | **(2,589)** |

### Moats

Every row is a judgment based on current evidence; durability does not imply a forecast or probability.

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Falcon reuse, reliability and flight-learning system | Space | Cost and scale | Protects launch cadence, marginal cost and customer confidence; gives low-cost internal launch capacity. | Roughly 620 Falcon 9 missions, >99% reported mission success, hundreds of booster landings/refights, integrated manufacturing and launch operations. The barrier is accumulated operational knowledge, not the rocket design alone. | A competitor reaches comparable reusable cadence/cost/reliability; sustained mission failures; or licensing constraints impair cadence. | **Structural** |
| Launch–constellation operating loop | Space + Connectivity | Strategic position | Internal Starlink demand raises launch cadence and learning; owned launch capacity lowers and controls constellation deployment cost; Connectivity demand helps absorb launch capacity. | A rival must build both high-cadence launch and a large revenue-generating constellation, or buy equivalent launch capacity economically. | Cheap and abundant third-party launch erases the integration advantage; Starlink loses economic scale; or transition to Starship materially disrupts deployment. | **Structural** |
| Starlink spectrum, approvals and deployed network | Connectivity | Legal and regulatory position | Provides global/remote coverage and a large installed service footprint difficult to reproduce quickly. | Spectrum coordination and country approvals, >11,100 satellites, ground infrastructure, terminals, inter-satellite links and service in 174 markets. | Loss/nonrenewal of licenses, harmful interference, inability to replenish the fleet, or rival capacity matching coverage, latency and price. | **Outcome-dependent** |
| National-security and human-spaceflight qualification | Space + Connectivity | Customer captivity | Protects access to high-value government missions and long development programs. | Reliability record, crewed-flight experience, security requirements, certification and mission-specific integration. | Serious mission failure, debarment, qualification of comparable alternatives, or loss in recompetes. | **Outcome-dependent** |
| Installed enterprise mobility integrations | Connectivity | Customer captivity | Airline, maritime and fleet installations can reduce churn and support expansion across a customer’s assets. | Hardware installation, certification, operational support and fleet-wide network integration. | Contract expiry, interoperable/multi-orbit terminals, or a rival offering comparable global service with low switching cost. | **Time-boxed** |
| X real-time social graph and distribution | SI | Strategic position | Supplies Grok with current data and an embedded acquisition/distribution channel; supports advertising and subscriptions. | Company-estimated 550M MAUs, about 350M daily posts and an established social graph/content corpus. | User and advertiser migration, regulatory/data-use restrictions, degraded engagement, or rival models obtaining equivalent current data/distribution. | **Outcome-dependent** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How durable and profitable is SI cloud revenue? | SI produced $7.022B Q3 solutions/infrastructure revenue, but one anonymous SI customer was 34.5% of consolidated revenue. The disclosed Anthropic contract is terminable on 90 days’ notice. | Customer-level concentration and renewal disclosures; contracted versus utilized GPU/MW; cloud gross profit after power, depreciation, financing and support; termination or renewal history. |
| What are Cursor’s standalone economics and retention? | $608M revenue was consolidated from August 14; standalone net income was impracticable to determine. Purchase consideration was $42.474B plus $23.376B of post-service award value. | Full-quarter revenue, ARR, net retention, gross margin, cash burn, employee retention/forfeitures and integration costs. |
| Can Starship reach commercial payload cadence and economic reuse? | Falcon cannot deploy planned V3/V2 Mobile satellites; 2026 Starship flights remained internal development tests. | Successful customer payload deployment, repeatable booster/ship recovery, FAA approvals, cadence, payload capacity and disclosed cost per launch. |
| Can Starlink maintain returns as ARPU falls? | Subscribers nearly doubled year over year to 13.6M while nine-month ARPU fell 20.2%; Connectivity operating profit remained strong. | Cohort churn and pricing, kit margin, capacity utilization, satellite build/launch cost and life, maintenance capex per service line, and enterprise contract contribution. |
| What return will the capital program earn? | TTM PP&E capex was $54.960B versus $32.043B revenue; $37.840B September commitments and a later ~$40B GPU lease add substantial exposure. | Final GPU lease rate and schedules; project-level utilization, revenue, EBITDA and cash returns; future capex segmentation and maintenance/growth split. |
| Will SpaceX combine with Tesla, and on what terms? | Both boards formed special committees; no determination or agreement was disclosed. Musk controls SpaceX voting outcomes, and related-party transactions are material. | Signed agreement or termination announcement, exchange ratio, fairness opinions, committee mandates, financing and shareholder materials. |
| What is the correct long-run diluted denominator? | Current estimate is 12.812B; gross non-contingent 12.929B; all disclosed performance awards would produce about 14.262B before future grants. | Subsequent award roll-forward, exercise prices, forfeitures, board certification of performance conditions and annual proxy beneficial-ownership tables. |
| What is the probable litigation/regulatory loss and operational effect? | $350M is accrued, but several significant loss ranges are not estimable; some cases also seek injunctions affecting Grok or COLOSSUS II. | Court/regulator decisions, settlement amounts, updated loss ranges, permit outcomes and disclosures of product or compute-capacity restrictions. |
| How renewable are Starlink’s spectrum and country permissions? | FCC authorizations generally last 10–15 years; international approvals are jurisdiction-specific and spectrum is contested. | License-by-license expiration/renewal status, Gen2 and mobile approvals, ITU coordination outcomes and disclosed interference constraints. |
| Does SI data-center execution constitute a moat or only fast capital deployment? | Company reports 1.7 GW nameplate compute and rapid cluster construction, but gives no independently comparable cost, utilization or return data. | Auditable cost per MW/GPU, uptime, energy efficiency, deployment lead time versus peers, utilization and returns net of lease financing. |