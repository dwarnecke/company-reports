# Walmart Inc. (NASDAQ: WMT) — Research stage

**Valuation date:** November 24, 2026, America/Chicago, read from the shell.  
**Latest information available:** Q3 fiscal 2027 earnings release for the quarter ended October 31, 2026. Walmart had not yet filed a Q3 Form 10‑Q, so the latest fully footnoted quarterly filing is the July 31, 2026 Form 10‑Q. Q3 figures are company-furnished and unaudited.

**Units:** USD millions unless stated otherwise. “Sourced” means directly reported; “derived” means calculated from cited inputs; “judgment” identifies interpretation.

## Security and reporting baseline

The legal issuer is **Walmart Inc.**, a Delaware corporation. WMT represents common stock with $0.10 par value, registered on the Nasdaq Stock Market and traded on the Nasdaq Global Select Market. There is one listed common-equity class under this ticker. Walmart’s U.S. and Canadian fiscal year ends January 31; most other international operations are consolidated on a one-month lag. [Walmart FY2026 Form 10‑K, cover and Item 1, pp. 1, 5–6](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

The latest diluted-share measure is **7,952 million weighted-average diluted shares for Q3 FY2027**. The latest exact point-in-time basic count in a periodic filing was 7,933,746,241 shares on August 26, 2026. A “diluted share count today” is not a formally reported point-in-time GAAP measure, so **7,952 million is the appropriate current valuation proxy**, with the limitation that subsequent repurchases and vesting are not captured precisely. Walmart repurchased 67.0 million shares for $7.8 billion in the nine months through October 2026. [Q3 FY2027 release, pp. 2, 8](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm); [July 2026 Form 10‑Q, cover](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm).

## Financial baseline and derivation

TTM figures use:

> FY2026 − nine months ended October 31, 2025 + nine months ended October 31, 2026.

The reusable calculation is in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261124T201952Z-165d/workings/01-research-baseline.ps1). It begins with a known decimal-arithmetic test and uses `[decimal]` throughout.

The income-statement bridge produces:

- Total revenue: $713,163 − $522,507 + $554,523 = **$745,179 million**.
- Operating income: $29,825 − $21,117 + $24,646 = **$33,354 million**.
- Consolidated net income: $22,270 − $17,878 + $17,114 = **$21,506 million**.
- D&A: $14,203 − $10,462 + $11,763 = **$15,504 million**, which agrees with Walmart’s reported TTM ROI schedule.
- Capex: $26,642 − $18,627 + $22,621 = **$30,636 million**.
- Business acquisitions: $53 − $44 + $998 = **$1,007 million**.

The underlying annual figures are sourced from Walmart’s consolidated statements; the nine-month figures are sourced from the Q3 release. [FY2026 Form 10‑K, pp. 36, 52, 56](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Q3 FY2027 release, pp. 7–10, 18](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

### Working capital

I define **core operating working-capital investment** from the cash-flow statement as the inverse of the cash effects from receivables, inventory, accounts payable and accrued liabilities. Cash, debt, dividends payable and accrued income taxes are excluded. Positive investment is a cash use.

- TTM cash-flow effects: FY2026 $639 million inflow − prior nine-month $2,178 million outflow + current nine-month $3,626 million outflow = $809 million outflow.
- Therefore TTM core working-capital investment is **$809 million**.
- Including accrued income taxes would increase the TTM investment to **$1,106 million**.

Prepaid expenses and other operating current assets are not separately presented in Walmart’s cash-flow statement, so this is a transparent but incomplete measure of balance-sheet operating working capital. The cash-flow changes are already reported net of acquisitions and dispositions. [FY2026 Form 10‑K, p. 56](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Q3 FY2027 release, p. 10](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

### SBC and other reinvestment

Annual SBC expense was $3,603 million, $2,769 million and $2,093 million in FY2026, FY2025 and FY2024. FY2026 included a $722 million incremental PhonePe charge caused by modifying awards in anticipation of a potential IPO; excluding that identified item gives $2,881 million, but that is not necessarily a recurring-SBC run rate. Walmart does not disclose total SBC in its interim filings or Q3 release, so **TTM SBC cannot be established from primary disclosures**. [FY2026 Form 10‑K, Note 3, p. 63](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

Business-acquisition cash spending was $1,007 million TTM, $53 million in FY2026, $1,896 million in FY2025—principally VIZIO—and $9 million in FY2024. Walmart does not separately disclose bought intangibles, capitalized software or R&D. Software and automation asset spending may be embedded in capex, while internally incurred development and R&D may be operating expense; no extra amount should be added without further disclosure. [FY2026 Form 10‑K, cash-flow statement and Note 1, pp. 56–59](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

## Normalization items

Walmart’s GAAP results contain several items that should be isolated rather than mechanically extrapolated:

- **TTM operating charges:** Current nine-month operating income contains $126 million of Walmart U.S. and $55 million of corporate reorganization charges. Adding these $181 million to reported TTM operating income produces **$33,535 million management-adjusted operating income**, derived. Whether reorganization costs are truly non-recurring remains a modeling judgment.
- **Prior-year comparison distortion:** The prior-year nine months contained the $722 million PhonePe SBC charge, $285 million of legal charges and $150 million of reorganization charges. Consequently Q3 FY2027 reported operating-income growth of 16.0% overstates the underlying year-on-year change; management’s adjusted constant-currency Q3 growth was 5.5%.
- **Investment fair values:** TTM “other gains and losses” is a derived **$3,383 million loss**, versus a $2,075 million gain in FY2026. This line is substantially affected by realized and unrealized equity and other investment changes and is non-operating and volatile.
- **Adjusted EPS cross-check:** FY2026 adjusted EPS of $2.64 − prior nine-month adjusted EPS of $1.91 + current nine-month adjusted EPS of $2.12 gives an approximate TTM adjusted EPS of **$2.85**. EPS periods are not perfectly additive because weighted-average shares differ, so this is a cross-check, not a substitute for a normalized net-income build.
- FY2025 and FY2024 included $878 million and $3,193 million of net investment losses in the operating-cash-flow reconciliation. Treating these as non-core is a research judgment; their tax and NCI effects must be modeled separately.

[Q3 FY2027 release, adjusted operating income and EPS reconciliations, pp. 14–17](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm); [FY2026 Form 10‑K, pp. 52, 56](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

## Debt and liquidity

At October 31, 2026, Walmart reported **$64.3 billion total debt**, consisting of:

- $12,277 million short-term borrowings;
- $3,221 million long-term debt due within one year;
- $41,962 million non-current long-term debt;
- $893 million current finance-lease obligations; and
- $5,939 million non-current finance-lease obligations.

Cash and equivalents were $13,432 million. [Q3 FY2027 release, pp. 2, 9](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

The last complete contractual ladder, at January 31, 2026, showed long-term debt maturities of $3,542 million in FY2027, $3,237 million in FY2028, $3,389 million in FY2029, $2,143 million in FY2030, $2,600 million in FY2031 and $23,255 million thereafter. That ladder is now stale because Walmart repaid debt and issued substantial new notes. [FY2026 Form 10‑K, Note 5, pp. 66–67](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

Material additions were:

- April 2026: $1.0 billion due 2029, $1.0 billion due 2031, $1.25 billion due 2033 and $1.0 billion due 2036.
- October 2026 U.S. notes: $0.75 billion due 2029, $0.50 billion due 2031, $1.0 billion due 2033 and $0.75 billion due 2036.
- October 2026 Canadian-dollar notes: C$0.75 billion due 2030, C$2.0 billion due 2033, C$1.75 billion due 2038 and C$0.50 billion due 2056.

The October issues were senior unsecured obligations. A fully recast annual maturity ladder is unavailable because the Q3 Form 10‑Q had not been filed by the valuation date. [July 2026 Form 10‑Q, Note 3, pp. 9–10](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm); [October 23, 2026 Form 8‑K, Item 8.01](https://www.sec.gov/Archives/edgar/data/104169/000119312526429539/d184548d8k.htm).

## How the business works

Walmart serves approximately 280 million customer visits weekly through more than 10,900 stores in 19 countries, websites and applications. It has approximately 2.1 million associates. The core model is high merchandise throughput, low prices, high-frequency grocery traffic and tight expense control, supplemented by increasingly higher-margin membership fees, advertising, marketplace, fulfillment, data and financial services. [FY2026 Form 10‑K, Item 1, pp. 5–10](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

### Walmart U.S.

Walmart U.S. operated 4,611 stores at FY2026 year-end. It sells grocery, general merchandise, health and wellness, fuel and financial services; it also earns from Walmart+, advertising, marketplace, fulfillment and supplier data products.

Grocery supplied $285.5 billion, or 59.1% of FY2026 segment net sales. General merchandise contributed $115.1 billion and health and wellness $69.5 billion. Digitally initiated sales were $99.6 billion, or 20.6% of segment net sales, but this measure includes store-fulfilled orders and certain advertising and fulfillment revenue, so it is not a standalone online business. [FY2026 Form 10‑K, Note 11, pp. 78–79](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

FY2026 comparable sales rose 4.3%, driven by ticket, transactions and unit volume; eCommerce contributed about 4.3 percentage points. In Q3 FY2027, net sales rose 3.6%, ex-fuel comps rose 2.9%, transactions rose 1.5%, average ticket rose 1.4% and eCommerce contributed about 5.3 percentage points. Q3 eCommerce grew 23%, advertising grew 37%, and Walmart+ fee revenue grew double digits. Health-and-wellness drug-price deflation under maximum-fair-price regulation reduced the comp by about 70 basis points. [FY2026 Form 10‑K, MD&A pp. 34, 39](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Q3 FY2027 release, p. 3](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

### Walmart International

International operated 5,743 retail units across 18 countries at FY2026 year-end, combining wholly owned operations with majority-owned subsidiaries such as Flipkart, PhonePe and Walmex. It operates retail, wholesale, warehouse-club and digital formats and earns from merchandise, memberships, advertising, marketplace, fulfillment, financial services and healthcare.

FY2026 net sales were concentrated in Mexico and Central America at $52.5 billion, China at $24.6 billion and Canada at $23.7 billion, with $29.6 billion elsewhere. eCommerce-associated sales were $35.8 billion, or 27.4% of segment sales. [FY2026 Form 10‑K, Item 1 pp. 7–8 and Note 11 p. 79](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

Q3 FY2027 net sales rose 7.0% reported but only 3.3% in constant currency. Management said unit volumes and transactions increased. Flipkart’s Big Billion Days moved into Q4 this year, reducing Q3 growth by about five percentage points and causing reported International eCommerce and advertising to decline 2% and 15%. Reported operating income rose 133% largely because the prior quarter contained the $722 million PhonePe charge; adjusted constant-currency growth was 7%. These timing and adjustment statements are management representations, not independently observable market data. [Q3 FY2027 release, p. 3](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

### Sam’s Club U.S.

Sam’s Club operated 601 membership clubs. Merchandise includes grocery, general merchandise, health and wellness, and fuel. Membership fees are a significant component of operating income; FY2026 fees and other income were $2.525 billion. Grocery supplied 69.6% of FY2026 net sales. Digitally initiated sales were $15.0 billion, or 16.1% of segment net sales. [FY2026 Form 10‑K, Item 1 pp. 8–9 and Note 11 pp. 77–79](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

Q3 FY2027 sales rose 10.0% including fuel and 5.2% excluding fuel. Ex-fuel comps rose 4.9%, transactions rose 5.1%, ticket declined 0.3%, eCommerce grew 30% and fee revenue rose 2.2%. Operating income declined 15.8% because Walmart lapped prior-year rewards-breakage income, recorded a LIFO charge and allocated part of the new bundled membership economics away from Sam’s Club. [Q3 FY2027 release, p. 4](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

## Unit economics

Using FY2026 total segment revenue, cost of sales, operating expense and ending unit counts:

| Segment | Revenue per ending unit | Cost of sales + operating expense per unit | Operating income per unit |
|---|---:|---:|---:|
| Walmart U.S. | $105.31m | $99.86m | $5.46m |
| Walmart International | $22.98m | $22.09m | $0.89m |
| Sam’s Club U.S. | $158.97m | $154.91m | $4.06m |

These are derived blended averages, not store cohorts. They include eCommerce and services, use year-end rather than average unit counts, and exclude the separate corporate loss. They therefore show economic density, not the incremental return on a newly built unit. Based on approximately 280 million weekly visits, FY2026 consolidated net sales equated to roughly **$48.52 per weekly customer visit**, but a “visit” is not necessarily a transaction or unique customer. Calculation: [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261124T201952Z-165d/workings/01-research-baseline.ps1); inputs: [FY2026 Form 10‑K, Item 1 and Note 11](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

## Industry, customers and suppliers

Walmart does not occupy one cleanly measurable market: it competes across grocery, general merchandise, pharmacy, fuel, warehouse clubs, eCommerce, advertising, fulfillment and financial services in multiple countries.

For scale context, U.S. retail and food-service sales were $7.209 trillion for the first ten months of 2026, up 5.0% nominally year over year. USDA estimates inflation-adjusted 2025 U.S. food-at-home sales of about $1.1 trillion, including $289 billion through warehouse clubs and supercenters, or 26.4% of food-at-home spending. These denominators do not match Walmart’s geography or revenue definitions and should not be used to manufacture a precise market share. [U.S. Census Bureau, *Estimated Monthly Sales for Retail and Food Services*, October 2026 Table 1](https://www.census.gov/retail/marts/www/marts_current.pdf); [USDA ERS, *Retailing & Wholesaling—Retail Trends*, “Food-at-Home Industry by Outlet Type”](https://www.ers.usda.gov/topics/food-markets-prices/retailing-wholesaling/retail-trends).

Walmart says it gained share in Q3, but that is a management claim. The verifiable standing evidence is its $483 billion of FY2026 U.S. segment sales, approximately 280 million weekly global visits, 4,611 U.S. stores and 601 U.S. clubs.

No single customer produces material revenue. Customers are therefore highly diversified, although household spending remains exposed to employment, inflation, disposable income and consumer confidence. [FY2026 Form 10‑K, Note 11, p. 78](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

Walmart sources globally and locally, particularly sourcing perishables near stores. Less than one-third of what it sells in the U.S. is imported; China, Mexico, Vietnam, India and Canada are the main import origins. The company had 192 U.S. and 179 international distribution facilities, and a majority of store and club purchases passed through them. Walmart says its order scale allows suppliers to offer pricing reflecting volume, certainty and lower selling cost. That assertion is economically plausible and consistent with the distribution data but remains a company characterization. Supplier-financing obligations were $5.989 billion at January 31, 2026, generally payable in 30–90 days and classified in accounts payable. [FY2026 Form 10‑K, Item 1 pp. 9–10, MD&A p. 33 and Note 1 pp. 60–61](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

## Management and governance

John Furner became president and CEO on February 1, 2026 after more than 30 years at Walmart and experience across all three operating segments. John David Rainey is CFO. Greg Penner is non-executive chair and Randall Stephenson lead independent director. [2026 Proxy Statement, pp. 26, 57–71](https://www.sec.gov/Archives/edgar/data/104169/000119312526173673/wmt-20260423.htm).

Executive annual cash incentives use sales and operating income; performance equity uses sales and ROI. The mix is sensible because it counterbalances growth, profit and capital intensity. A weakness is that performance equity uses a one-year performance period followed by two additional years of vesting rather than multi-year performance goals. Management can also exclude selected items when calculating incentive results. [2026 Proxy Statement, pp. 57, 67–71, 95](https://www.sec.gov/Archives/edgar/data/104169/000119312526173673/wmt-20260423.htm).

Entities related to the Walton family owned approximately 44% of shares in April 2026. That provides unusually long-duration ownership and strategic continuity but also gives one family substantial influence over directors, capital allocation and governance. Only two Walton family members were then on the board. [2026 Proxy Statement, pp. 26, 98](https://www.sec.gov/Archives/edgar/data/104169/000119312526173673/wmt-20260423.htm).

## Law, regulation and contingent liabilities

The most cash-flow-relevant matters disclosed in the latest Form 10‑Q were:

- Remaining U.S. and Canadian opioid cases, including roughly 118 MDL cases and 15 other listed matters as of August 21, 2026. The DOJ opioid civil and False Claims Act matters were settled for immaterial accrued amounts, but other cases remain and Walmart cannot estimate a range.
- Approximately 77,000 current and former Asda employees had equal-value pay claims. Walmart retained certain indemnification exposure after selling Asda; the third phase was scheduled to begin November 23, 2026. No result was available in Walmart’s filings by the valuation date.
- Spark Driver investigations and litigation. The FTC/state settlement entered in March 2026 carried a $100 million judgment, of which about $63 million was suspended and $37 million accrued, plus ten years of program obligations. Driver-classification and operational matters remain.
- Walmex is appealing a Mexican antitrust ruling involving supplier contributions. The monetary penalty was only approximately $5 million, but the conduct restrictions and supplier-negotiation precedent are more relevant than the fine.
- Flipkart faces Indian foreign-direct-investment notices and an antitrust investigation. Potential remedies could include monetary relief or ownership restrictions; no loss range can be estimated.

[July 2026 Form 10‑Q, Note 5 pp. 11–12 and Part II Item 1 pp. 29–30](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm).

Other important regulatory channels are tariffs and trade restrictions, minimum-wage and employment rules, pharmacy and healthcare regulation, privacy and payments rules, antitrust, and supplier practices. Maximum-fair-price drug regulation already reduced Walmart U.S. Q3 comps by about 70 basis points. These exposures are risks rather than regulatory moats.

## Moat judgment

The strongest existing barrier is the combination of procurement scale, store density, logistics and customer traffic. Walmart can spread distribution, technology, advertising and fulfillment infrastructure over a very large revenue base, while stores serve simultaneously as retail locations, inventory nodes, pickup points and local delivery hubs. This protects price competitiveness and delivery economics.

The counterevidence is substantial: retail switching costs are low, Walmart reports only a 4%–5% operating margin, competitors can match prices selectively, and eCommerce requires heavy ongoing capex. Scale is therefore valuable because it supports low cost, not because it permits unconstrained pricing.

Membership and advertising create potentially stronger economics than merchandise retail, but Walmart does not disclose enough revenue, contribution profit, member retention or advertising margin to prove that either is independently durable. They are classified as outcome-dependent rather than structural.

No legal or regulatory privilege qualifies as a moat. Pharmacy, financial-service and operating licenses are necessary, but rivals can generally obtain them. Automation, AI spending, a large balance sheet, current market share and management quality are not counted as moats by themselves.

## Evidence limitations

- Q3 financial statements were furnished in an earnings release rather than filed in a Form 10‑Q and have fewer notes.
- TTM total SBC, exact point-in-time diluted shares, and a recast post-issuance debt maturity ladder are unavailable.
- Walmart does not disclose segment advertising revenue, membership counts, retention, marketplace GMV, eCommerce contribution profit or comparable new-store returns.
- Digitally initiated sales include store-fulfilled transactions and selected advertising, fulfillment and data revenue.
- Management-adjusted results exclude costs that may recur in different forms.
- International reporting uses a one-month lag for most operations.
- Unit economics use ending units and allocate non-store digital revenue across physical units.
- Broad government industry series do not precisely match Walmart’s geography, merchandise mix or accounting definition.

## Source register

All sources were retrieved November 24, 2026.

1. Walmart Inc., *Form 10‑K for the Fiscal Year Ended January 31, 2026*, SEC accession 0000104169-26-000055: cover; Item 1 pp. 5–10; MD&A pp. 33–43; financial statements pp. 52–56; Notes 1, 3, 5 and 11 pp. 57–79.  
2. Walmart Inc., *Walmart Reports Third Quarter Results*, Exhibit 99.1 to Form 8‑K furnished November 19, 2026: pp. 2–18.  
3. Walmart Inc., *Form 10‑Q for the Quarter Ended July 31, 2026*, filed August 28, 2026: cover; Notes 3 and 5 pp. 9–12; MD&A pp. 20–26; Part II Item 1 pp. 29–30.  
4. Walmart Inc., *Form 8‑K*, filed October 23, 2026, Item 8.01; and related U.S./Canadian prospectus supplements, covers and note terms.  
5. Walmart Inc., *2026 Proxy Statement*, filed April 23, 2026: pp. 26, 55–71, 95 and 98.  
6. U.S. Census Bureau, *Estimated Monthly Sales for Retail and Food Services*, October 2026, Table 1.  
7. USDA Economic Research Service, *Retailing & Wholesaling—Retail Trends*, “Food-at-Home Industry by Outlet Type.”

## Required end tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year: FY2026 | Prior fiscal year: FY2025 | Two fiscal years ago: FY2024 |
|---|---:|---:|---:|---:|
| Total revenue | $745,179 (derived) | $713,163 (sourced) | $680,985 (sourced) | $648,125 (sourced) |
| Net sales | $738,? not separately bridged here; use total revenue above | $706,413 (sourced) | $674,538 (sourced) | $642,637 (sourced) |
| Operating income | $33,354 (derived; independently reported in ROI schedule) | $29,825 (sourced) | $29,348 (sourced) | $27,012 (sourced) |
| Management-adjusted operating income | $33,535 (derived; $181 addback) | Approximately $30,982 / $31.0bn rounded management base (derived/sourced) | Not established | Not established |
| Consolidated net income | $21,506 (derived; independently reported in ROA schedule) | $22,270 (sourced) | $20,157 (sourced) | $16,270 (sourced) |
| D&A | $15,504 (derived and sourced TTM cross-check) | $14,203 (sourced) | $12,973 (sourced) | $11,853 (sourced) |
| Capex | $30,636 (derived) | $26,642 (sourced) | $23,783 (sourced) | $20,606 (sourced) |
| Core operating working-capital investment; positive = cash use | $809 (derived) | $(639) cash release (derived) | $254 use (derived) | $(2,411) cash release (derived) |
| SBC expense | Not disclosed for TTM | $3,603 sourced; includes $722 PhonePe item | $2,769 (sourced) | $2,093 (sourced) |
| Business acquisitions, net of cash acquired | $1,007 (derived) | $53 (sourced) | $1,896 (sourced; principally VIZIO) | $9 (sourced) |
| Bought intangibles / capitalized software / R&D | Not separately disclosed; do not add to capex without more evidence | Not separately disclosed | Not separately disclosed | Not separately disclosed |
| Total debt at period end | $64,292 at October 31, 2026 (sourced components; company reports $64.3bn) | $51,523 at January 31, 2026 (derived from sourced components) | Not needed for TTM bridge | Not needed for TTM bridge |
| Current diluted-share proxy | 7,952 million Q3 weighted-average diluted shares (sourced) | 8,022 million FY weighted average (sourced) | 8,081 million (sourced) | 8,108 million (sourced) |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Walmart U.S. | Grocery, general merchandise, pharmacy/health, fuel and financial services through stores and digital channels; Walmart+, advertising, marketplace, fulfillment and supplier-data income | $485,599 | $465,009 | $25,158 |
| Walmart International | Retail, wholesale, clubs and eCommerce across 18 countries; merchandise, memberships, advertising, marketplace, fulfillment, financial services and healthcare | $131,988 | $123,363 | $5,103 |
| Sam’s Club U.S. | Membership warehouse clubs and digital sales; grocery, general merchandise, health/wellness and fuel; membership, advertising and services | $95,540 | $92,561 | $2,442 |
| Corporate and support / unallocated | Corporate overhead and support costs; immaterial campus and other income | $36 | $52 | $(2,878) |
| Consolidated | Sum of segment and corporate results | $713,163 | $680,985 | $29,825 |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Procurement and fixed-cost scale | Whole company | Cost and scale | Supports low prices while spreading technology, advertising, distribution and overhead over $745bn TTM revenue | Very high purchasing volume, supplier certainty, 2.1m associates and a global operating base | Rivals achieve comparable purchasing/logistics economics; Walmart loses volume density; supplier terms or labor/logistics costs structurally worsen | Structural |
| Dense store-and-distribution network | Walmart U.S. and Sam’s; analogous networks internationally | Strategic position | Stores function as retail sites, inventory nodes, pickup points and local delivery hubs | 4,611 U.S. stores, 601 clubs, 371 global distribution facilities and established local sites; replacement requires capital, permissions and time | Consumer demand shifts away from store-fulfilled commerce, or rivals obtain superior delivery density and unit costs | Structural |
| Sam’s Club membership relationship | Sam’s Club U.S. | Customer captivity | Recurring fee income, higher visit frequency and a value bundle that can support merchandise loyalty | Paid membership, Plus benefits, rewards, Scan & Go and delivery integration | Low renewal, weakened price/value gap, benefits copied, or bundle economics erode fee profit | Outcome-dependent |
| Walmart+ and omnichannel habit | Walmart U.S. | Customer captivity | Increases shopping frequency and store-fulfilled digital demand; provides fee revenue | Integration of grocery frequency, nearby inventory, delivery, shipping and fuel benefits | Membership retention or engagement disappoints; low switching costs dominate; competitors match price and convenience | Outcome-dependent |
| Traffic–data–advertising–marketplace flywheel | Whole company, strongest in Walmart U.S. | Strategic position | Higher-margin advertising and services can subsidize price and improve seller assortment | Large purchase audience, first-party transaction data, supplier relationships and marketplace/fulfillment integration | Advertisers obtain better returns elsewhere; privacy/AI discovery changes reduce first-party advantage; marketplace quality deteriorates | Outcome-dependent |
| Private-label assortment | Walmart U.S., Sam’s and International | Customer captivity | Differentiates assortment, limits direct price comparison and can improve gross margin/value | Shelf access, sourcing scale and established brands such as Great Value and Member’s Mark | Quality or value falls behind; national brands or rival private labels regain preference | Outcome-dependent |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What are the revenue and contribution margins of advertising, membership, marketplace and fulfillment? | Q3 global advertising grew 25% and fee revenue 17%; management attributes gross-margin improvement partly to mix, but dollar revenue and profit are not disclosed | Disaggregated revenue, gross profit and operating expense for each activity |
| Can eCommerce economics improve enough to justify rising capital intensity? | FY2026 digitally initiated sales were about $150.4bn; Q3 global eCommerce grew 17%; TTM capex was $30.6bn versus $15.5bn D&A | Channel contribution profit, fulfillment cost per order, delivery density, capex cohorts and incremental returns |
| What is the normalized SBC run rate after the PhonePe charge? | FY2026 SBC was $3.603bn including $0.722bn incremental PhonePe expense; no interim total is disclosed | Q3 Form 10‑Q or FY2027 annual SBC disclosure |
| How much will maximum-fair-price drug regulation affect health-and-wellness sales and gross profit? | Q3 Walmart U.S. comp absorbed about a 70 bp headwind; health and wellness was $69.5bn of FY2026 U.S. sales | Category revenue, reimbursement, procurement cost and gross-profit disclosure under the new prices |
| What are Flipkart and PhonePe’s standalone economics and capital needs? | International growth and reported profit are affected by event timing and PhonePe compensation; India regulatory cases remain unresolved | Audited subsidiary financials, IPO filings, cash-flow disclosures and final regulatory decisions |
| Are automation and remodel investments earning incremental returns above Walmart’s cost of capital? | Capex is growing faster than D&A; company TTM ROI rose to 15.4%, but project-level returns are absent | Mature investment cohorts showing labor savings, inventory turns, sales lift and incremental invested capital |
| Are self-insurance and claims costs structurally higher? | FY2026 operating-expense growth included roughly $0.9bn of higher claims costs; Q3 again cited higher claims | Claim frequency, severity, reserve development and insurer/industry loss-cost data |
| How exposed are price gaps and margins to tariffs? | Less than one-third of U.S. merchandise is imported, mainly from China, Mexico, Vietnam, India and Canada; category and supplier-level exposure is undisclosed | Import value by country/category, tariff incidence, supplier concessions and observed price/margin changes |
| What are the economics of the combined Walmart+/Sam’s Plus bundle? | The bundle increased Walmart+ fee revenue but reduced allocated Sam’s fee growth and operating income; no member or retention figures are disclosed | Net additions, renewal, customer overlap, fee allocation and incremental shopping contribution |
| What is the exact current diluted share count and post-issuance debt ladder? | Q3 diluted weighted average was 7.952bn and total debt $64.3bn; no Q3 Form 10‑Q was available | Q3 Form 10‑Q cover, EPS note and debt-maturity footnote |
| How large could remaining litigation and indemnification cash outflows be? | Opioid, Asda, driver-platform and India matters remain; Walmart generally cannot estimate loss ranges | Court decisions, settlements, updated accruals and quantified reasonably possible losses |
