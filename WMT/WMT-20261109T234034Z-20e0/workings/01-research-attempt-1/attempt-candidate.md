# Walmart Inc. (WMT) — research-stage record

All monetary amounts are USD millions unless stated otherwise. **S** means a sourced fact, **D** a reproduced calculation, and **J** a judgment. No market quote, analyst target, outcome, probability, or valuation assumption is used at this stage.

## Research conclusion

Walmart is principally a high-volume, low-markup retailer whose strongest demonstrated protections are procurement economics and a dense store/distribution network that also functions as an e-commerce fulfillment system. Sam’s Club has limited contractual lock-in through annual prepaid memberships, while Walmart’s first-party transaction data may protect advertising and supplier-analytics economics. Scale, market share, EDLP branding, automation expenditure, and recent e-commerce growth are not themselves moats.

The principal baseline issue is that current earnings are not clean. The TTM period includes a **$2.9 billion tariff-refund benefit in cost of sales**, a **$0.9 billion tax-and-interest benefit**, a **$997 million investment loss**, and several operating adjustments. These should not be silently extrapolated. The filing also shows capex rising from 2.31% of net sales in FY2022 to 3.77% in FY2026 and management now guides to about 4% in FY2027; whether those investments generate durable incremental returns is the most important operating question.

## Evidence record

All sources below were retrieved **2026-11-09 at approximately 17:53 CST**.

Primary Walmart sources:

- **P1 — SEC/Walmart, [Form 10-Q for the quarter ended July 31, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm)**: cover page; financial statements pp. 3, 5 and 7; Notes 3–6 pp. 9–16; MD&A pp. 17–26; legal proceedings pp. 29–30.
- **P2 — SEC/Walmart, [Form 10-K for FY2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)**: Item 1 pp. 6–10; Item 1A pp. 13–25; MD&A pp. 29–47; audit reports pp. 49–51; statements pp. 52–56; Notes 1, 5, 7, 9, 11, 14 and 15.
- **P3 — SEC/Walmart, [Form 10-K for FY2023](https://www.sec.gov/Archives/edgar/data/104169/000010416923000020/wmt-20230131.htm)**: MD&A pp. 36–49; statements of cash flows; Note 13 segment information. This supplies FY2022–FY2023 history not repeated in P2.
- **P4 — SEC/Walmart, [Q2 FY2027 earnings release](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm)**: operating highlights pp. 2–4; guidance p. 5; non-GAAP reconciliations pp. 14–17.
- **P5 — SEC/Walmart, [Q4 FY2026 earnings release](https://www.sec.gov/Archives/edgar/data/104169/000010416926000032/earningsreleasefy26q4.htm)**: adjusted operating-income and EPS reconciliations pp. 14–17.
- **P6 — SEC/Walmart, [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/104169/000119312526173673/wmt-20260423.htm)**: related parties pp. 42–44; executive compensation pp. 55–71; ownership pp. 97–99.
- Historical adjustment checks: SEC/Walmart [FY2025 release](https://www.sec.gov/Archives/edgar/data/104169/000010416925000010/earningsreleasefy25q4.htm), [FY2024 release](https://www.sec.gov/Archives/edgar/data/104169/000010416924000019/earningsreleasefy24q4.htm), [FY2023 release](https://www.sec.gov/Archives/edgar/data/104169/000010416923000010/earningsreleasefy23q4.htm), and [FY2022 release](https://www.sec.gov/Archives/edgar/data/104169/000010416922000009/earningsreleasefy22q4.htm); adjusted operating-income and EPS reconciliation tables.

Industry and competitor primary sources:

- USDA ERS, [Retail Trends—U.S. Market Concentration for Food Retailers](https://www.ers.usda.gov/topics/food-markets-prices/retailing-wholesaling/retail-trends), “U.S. Market Concentration” section.
- U.S. Census Bureau, [Quarterly Retail E-Commerce Sales, Q2 2026](https://www.census.gov/retail/eCommerce.html), release CB26-133, lines 57–61. Census warns that Q2 estimates are due to be revised with the November 19, 2026 release.
- Amazon, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), Note 10 segment information.
- Costco, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), MD&A pp. 25–27 and statements/segment note.
- Kroger, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm), MD&A operating-results and adjustment tables.
- Target, [FY2025 Annual Report](https://www.sec.gov/Archives/edgar/data/27419/000002741926000018/a2025_annualreportxtgt.pdf), pp. 2 and 5.

Outside checks—not used to select forecasts:

- ACSI, [2026 supermarket satisfaction benchmarks](https://theacsi.com/industries/retail/supermarkets/), company table.
- Numerator, [Retail Market Share Tracker](https://www.numerator.com/retail-market-share-tracking/), current grocery view.
- Glassdoor, [Walmart employee reviews](https://www.glassdoor.com/Reviews/Walmart-Reviews-E715.htm), aggregate ratings.
- Reddit r/WalmartSellers, [seller suspension discussion](https://www.reddit.com/r/WalmartSellers/comments/1tccjsb/walmart_terimanted_my_new_seller_account_after_3/), June 2026 thread. These posts are anecdotal and unverified.

The reproducible calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261109T234034Z-20e0/workings/01-research-baseline.ps1).

## Valuation date and security

- **Valuation date:** November 9, 2026, obtained from `Get-Date` at 17:53:12 CST (**S**).
- **Issuer:** Walmart Inc., a Delaware corporation (**S**).
- **Security:** Common Stock, par value $0.10, ticker **WMT**, listed on **The Nasdaq Stock Market LLC** (**S**). This is the sole listed common-equity class to which a later per-share valuation should attach. The latest filing’s cover reports 7,933,746,241 shares outstanding on August 26, 2026. [P1, cover page](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm)

## Baseline financial inputs

### TTM bridge and owner cash flow

The required TTM calculation is FY2026 plus the six months ended July 31, 2026 less the prior-year six-month period. P1 and P2 supply every input.

A mechanical owner-cash bridge, before normalizing the identified exceptional items, is:

\[
22{,}076 + 15{,}093 - 29{,}414 - 762 + 6{,}864 = 13{,}857
\]

where the terms are net income attributable to Walmart, D&A, capex, working-capital investment, and net borrowing (**D**). SBC is already an expense inside net income and is not added back. No separately quantified “other reinvestment” is inserted; that does not imply that all reported capex is sufficient maintenance spending.

The company’s ROI reconciliation reports TTM D&A of $15,094 million, while the required filed-period bridge gives $15,093 million. I use **$15,093 million** because it exactly reproduces the requested FY + current YTD − prior YTD method; the $1 million difference appears to be presentation or rounding.

Working-capital investment uses receivables, inventory, accounts payable, accrued liabilities, and accrued income taxes from the cash-flow statements. A positive number means cash invested.

### Five-year company history

| Fiscal year | Net sales | Gross margin | Operating margin | Attributable NI / revenue | Capex / sales | D&A / sales | WC investment / sales | SBC / sales |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| FY2022 | 567,762 S | 24.44% D | 4.57% D | 2.39% D | 2.31% D | 1.88% D | 1.16% D | 0.20% D |
| FY2023 | 605,881 S | 23.46% D | 3.37% D | 1.91% D | 2.78% D | 1.81% D | (0.42)% D | 0.26% D |
| FY2024 | 642,637 S | 23.73% D | 4.20% D | 2.39% D | 3.21% D | 1.84% D | (0.30)% D | 0.33% D |
| FY2025 | 674,538 S | 24.13% D | 4.35% D | 2.85% D | 3.53% D | 1.92% D | (0.03)% D | 0.41% D |
| FY2026 | 706,413 S | 24.21% D | 4.22% D | 3.07% D | 3.77% D | 2.01% D | (0.11)% D | 0.51% D |

Sources: P2, Consolidated Statements of Income and Cash Flows and Note 11; P3, corresponding statements and segment note. Gross-margin comparisons need care because Walmart records most U.S. and International distribution occupancy in operating expense while some competitors include it in cost of sales. [P2, Note 1](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)

The history shows that the FY2023 margin trough was heavily affected by $3.325 billion of opioid charges and $849 million of restructuring, while recent capex intensity and SBC have risen steadily. Four-year net-sales CAGR was 5.61%, versus operating-income CAGR of 3.55% (**D**).

### Segment history

| Fiscal year | Walmart U.S. operating margin | International operating margin | Sam’s Club operating margin |
|---|---:|---:|---:|
| FY2022 | 5.49% D | 3.72% D | 3.07% D |
| FY2023 | 4.90% D | 2.94% D | 2.33% D |
| FY2024 | 5.01% D | 4.28% D | 2.54% D |
| FY2025 | 5.16% D | 4.51% D | 2.66% D |
| FY2026 | 5.21% D | 3.91% D | 2.63% D |
| TTM July 2026 | 5.43% D | 4.02% D | 2.76% D |

TTM segment figures are Walmart U.S. sales $492,259 and operating income $26,747; International $139,776 and $5,617; and Sam’s Club $96,431 and $2,658 (**D**).

| Fiscal year | U.S. D&A / sales | U.S. capex / sales | Intl. D&A / sales | Intl. capex / sales | Sam’s D&A / sales | Sam’s capex / sales | Corporate D&A | Corporate capex |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| FY2022 | 1.72% | 2.16% | 1.94% | 2.47% | 0.82% | 0.85% | 1,321 | 1,512 |
| FY2023 | 1.68% | 2.72% | 1.94% | 2.60% | 0.72% | 0.86% | 1,318 | 2,080 |
| FY2024 | 1.74% | 3.14% | 1.88% | 2.54% | 0.74% | 1.21% | 1,381 | 2,777 |
| FY2025 | 1.85% | 3.56% | 1.85% | 2.61% | 0.78% | 1.34% | 1,458 | 2,927 |
| FY2026 | 1.94% | 4.17% | 1.77% | 2.45% | 0.84% | 0.98% | 1,727 | 2,374 |

All ratios are derived from P2/P3 segment tables. During the current six-month period, D&A/capex were respectively $5,111/$10,453 for U.S., $1,263/$1,812 for International, $408/$664 for Sam’s, and $964/$1,252 for Corporate (**S**, P1 Note 6).

### Current guidance

As of August 20, 2026, Walmart guides FY2027 constant-currency net-sales growth of 4.0%–5.0%, adjusted operating-income growth of 7.0%–8.5%, adjusted EPS of $2.80–$2.87, effective tax of 23.5%–24.5%, adjusted net-interest expense $200–$300 million above FY2026, and capex at approximately 4% of net sales (**S**). [P4, guidance p. 5](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm)

Applied to the disclosed bases, this implies net sales of $734,670–$741,734, adjusted operating income of $33,170–$33,635, and capex of approximately $29,387–$29,669 (**D**). These are management’s current expectations, not research-stage forecast assumptions.

### Exceptional and non-recurring items

Positive amounts below are charges/losses; parentheses are benefits/gains. Investment movements are recurring in incidence but volatile and non-operating, so they should be normalized separately from retail performance.

| Period | Item | Amount | Statement line and treatment |
|---|---|---:|---|
| FY2022 | Investment gains/losses | 2,440 S | Cash-flow reconciliation; principally fair-value losses |
| FY2022 | U.K./Japan disposal losses | 433 S | Disposal loss/cash-flow reconciliation |
| FY2022 | Debt extinguishment | 2,410 S | Separate pre-tax line |
| FY2022 | International restructuring | 108 S | OSG&A; severance/store closures |
| FY2023 | Investment gains/losses | 1,683 S | Cash-flow reconciliation; includes equity-investment volatility |
| FY2023 | Opioid settlement | 3,325 S | Corporate operating expense |
| FY2023 | International restructuring | 849 S | OSG&A |
| FY2023 | Brazil investment sale gain and dividend | (400) and (200) S | Components of other gains/losses |
| FY2024 | Investment gains/losses | 3,193 S | Cash-flow reconciliation |
| FY2024 | Incremental opioid charge | 93 S | Corporate operating expense |
| FY2025 | Investment gains/losses | 878 S | Cash-flow reconciliation; includes $300 realized JD.com loss |
| FY2025 | Opioid derivative settlement proceeds | (99) S | Corporate operating expense credit |
| FY2025 | Reorganization | 255 S | U.S./Corporate OSG&A |
| FY2026 | Investment gain | (2,016) S | Cash-flow reconciliation |
| FY2026 | PhonePe incremental SBC | 722 S | International OSG&A; noncash |
| FY2026 | Certain legal matters | 285 S | Corporate OSG&A |
| FY2026 | Reorganization | 150 S | Sam’s/Corporate OSG&A |
| Current six months | Tariff refund | (2,900) S | Reduction of cost of sales |
| Current six months | Tax and interest matter | (900) S | $400 income-tax benefit plus $500 interest reduction |
| Current six months | Reorganization | 181 S | U.S./Corporate OSG&A |

P2 reports no significant intangible impairment in FY2024–FY2026 and no material assets or liabilities subject to nonrecurring fair-value measurement at January 31, 2026. [P2, Notes 1 and 7](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)

The TTM-period adjustment ledger is:

| TTM item | Amount | Derivation |
|---|---:|---|
| Investment loss | 997 D | (2,016) + 947 − (2,066) |
| PhonePe charge | 722 D | FY2026 charge occurred after prior YTD cutoff |
| Certain legal matters | (155) D | FY2026 285 − prior YTD 440 |
| Reorganization | 181 D | FY2026 150 + current 181 − prior 150 |
| Tariff refund | (2,900) S | Current-period cost-of-sales benefit |
| Tax and interest benefit | (900) S | Current-period tax/interest benefit |

No normalized TTM net income is asserted because the filing does not give a complete after-tax, NCI-adjusted allocation for the tariff refund and every operating adjustment. Later stages should normalize those items explicitly rather than apply one generic tax rate.

## Balance sheet, excess assets, and shares

### Debt

At July 31, 2026:

- Short-term borrowings: $10,479.
- Current long-term debt: $3,470.
- Long-term debt: $36,462.
- Current finance leases: $880.
- Long-term finance leases: $5,952.
- Interest-bearing debt excluding finance leases: **$50,411 D**.
- Total including finance leases: **$57,243 D**. [P1, balance sheet pp. 5 and Note 3](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm)

The latest complete contractual maturity schedule is January 31, 2026: $3,542 in FY2027, $3,237 in FY2028, $3,389 in FY2029, $2,143 in FY2030, $2,600 in FY2031, and $23,255 thereafter (**S**). Since then Walmart issued $4.23 billion of notes due in April 2029, 2031, 2033, and 2036 and repaid $2.303 billion; therefore that annual schedule is not a current pro-forma schedule. P1 supplies the current balances and transactions but not a fully recast maturity ladder.

The January ratings were S&P AA, Moody’s Aa2 and Fitch AA; the July filing showed $15 billion of undrawn committed U.S. credit facilities. Ratings are evidence of funding resilience, not a moat by themselves. [P2, MD&A “Capital Resources”](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)

### Cash and separately identified assets

Cash was $11,529 at July 31, 2026. Cash plus restricted cash was $11,992, making restricted cash $463 (**D**). Historical year-end cash was $14,760 in FY2022, $8,625 in FY2023, $8,867 in FY2024, $9,037 in FY2025 and $10,727 in FY2026.

- **Minimum operating cash: $8,000 J.** This is slightly below the five-year post-divestiture trough and reflects Walmart’s scale, seasonality, negative working capital, and daily settlement needs.
- Nominal cash above that floor: $3,529 D.
- At January 31, 2026, $3,900 of cash was not freely transferable to the U.S. because of law, restrictions, or NCI approval.
- **Accessible excess cash used for later valuation: $0 J.** The nominal surplus is smaller than the latest disclosed transfer-restricted amount. This is conservative; updated geographic cash information could change it.

Walmart separately held $4,867 of recurring fair-value investments at July 31: $860 Level 1 equity, $2,781 Level 2 equity, and $1,226 Level 3 debt (**S**). [P1, Note 4](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm) These are potential separately valued assets, not operating cash. Their identity, tax basis, strategic-use discount and NCI attribution are not fully disclosed, so $4,867 is a gross reference amount, not a valuation addition.

### Diluted share count

The best supported valuation-date count is:

- August 26 shares outstanding: 7,933.746 million S.
- Q2 weighted dilutive awards: 24 million S.
- **Supported diluted count: 7,957.746 million D**, rounded to **7.958 billion**.

This avoids using the higher historical weighted average before recent repurchases, while recognizing currently observable award dilution. Actual November 9 shares and award exercises are unavailable because no later share-count filing was found.

## Company investigation

### Business model and cash-flow drivers

Walmart serves roughly 280 million customers weekly through more than 10,900 units in 19 countries. At FY2026 it had 4,611 Walmart U.S. units, 5,743 International units, 601 Sam’s clubs, and 371 distribution facilities; pickup or delivery was available at more than 8,400 locations. [P2, Item 1 and Item 2](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)

- **Walmart U.S.** generated 68% of FY2026 net sales. It sells grocery, general merchandise, health/wellness and services through stores and digital channels. Revenue comes mainly at the transaction; there is little customer commitment. Walmart+, advertising, marketplace fees, fulfillment, supplier data, financial services and delivery add recurring or service revenue, but Walmart does not separately disclose their profits.
- **International** generated 19% of sales across 18 countries, combining stores, marketplaces, financial services, advertising, fulfillment, PhonePe and Flipkart. Economics vary substantially by country and format.
- **Sam’s Club U.S.** generated 13% of sales. Customers pay annual membership fees and then buy bulk merchandise, fuel and services. FY2026 disclosed tiers were $50 Club and $110 Plus; benefits include delivery/shipping, early shopping and Sam’s Cash. Fees are recognized ratably over the one-year term. Fees increased effective May 2026, but the current filing does not disclose the new amounts.

The principal owner-cash drivers are:

1. Comparable sales split between transactions, unit volume, price/ticket and fuel.
2. Grocery/general-merchandise mix and markdowns.
3. Supplier terms, logistics, labor, healthcare, claims, shrink and delivery cost.
4. Membership, advertising, marketplace, fulfillment and data-service mix.
5. Capex and subsequent depreciation from automation and store-fulfillment investment.
6. Inventory/payables timing and supplier-financing terms.
7. Debt issuance and repayment, which the required owner-cash definition treats as financing cash flow.

Current evidence is mixed: six-month e-commerce sales grew 24%, but capex increased $2.8 billion and operating expense was pressured by depreciation, healthcare and self-insured claims. Current operating income also includes the tariff-refund benefit. [P1, MD&A pp. 17–24](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm)

### Industry and competitors

Retail is fragmented across local markets and formats even though national food retail has concentrated. USDA reports that the 20 largest food retailers represented 65.2% of covered U.S. food sales in 2022, while concentration varied materially by state. E-commerce is a substitute and complementary channel: Census estimated it at 17.1% of Q2 2026 retail sales and growing 12.2% year over year, although Census warns that these estimates await revision. [USDA](https://www.ers.usda.gov/topics/food-markets-prices/retailing-wholesaling/retail-trends), [Census](https://www.census.gov/retail/eCommerce.html)

Main rivals include Amazon, Costco, Kroger, Target, Aldi/Lidl, regional grocers, dollar stores, pharmacies, social commerce, delivery aggregators and specialist advertising/financial-service platforms.

| Company/segment | Sales or revenue | Operating income | Operating margin |
|---|---:|---:|---:|
| Walmart FY2026 | 706,413 | 29,825 | 4.22% D |
| Amazon North America FY2025 | 426,305 | 29,619 | 6.95% D |
| Amazon International FY2025 | 161,894 | 4,750 | 2.93% D |
| Costco FY2026, total revenue | 303,154 | 11,685 | 3.85% D |
| Target FY2025 | 104,780 | 5,117 | 4.88% D |
| Kroger FY2025, GAAP | 147,642 | 1,890 | 1.28% D |
| Kroger adjusted FIFO | 147,642 | 4,905 | 3.32% D |

These are directional rather than fully comparable: geography, AWS, memberships, fuel, distribution-cost classification and Kroger’s $2.497 billion fulfillment impairment differ.

Numerator’s outside tracker estimates Walmart at roughly one-fifth of U.S. grocery spending. This is external measurement, not a primary fact and not a moat by itself. Costco’s disclosed 92.3% U.S./Canada membership renewal and 89.8% worldwide renewal show the standard Sam’s must compete against; Walmart does not publish an equivalent Sam’s renewal rate. [Costco FY2026 10-K, MD&A](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)

Entry barriers are asymmetric: opening a website is easy, but matching Walmart’s grocery purchasing, nearby inventory and delivery density requires large sunk capital. Customers nevertheless face low switching cost and high online price transparency. Delivery aggregators can also let smaller retailers share a channel Walmart built for itself.

### Customers and suppliers

No single customer generates material revenue (**S**). Retail customers generally transact one purchase at a time and can switch easily. Sam’s annual prepaid memberships provide limited within-year captivity; Walmart+ terms and subscriber counts are not adequately disclosed.

Walmart says its volume, certainty and supplier efficiency produce favorable pricing. Most merchandise moves through its distribution network. It also receives supplier consideration for volume incentives, warehouse allowances, markdowns, margin protection, advertising and fixtures. [P2, Item 1 “Suppliers, Supply Chain and Distribution” and Note 1](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)

Supplier concentration is not disclosed. Therefore, a claim that Walmart has no material single-supplier dependency cannot be established. Large branded suppliers, scarce products, imported general merchandise, food commodities and transportation can retain bargaining power. Tariffs and foreign sourcing are material exposures.

Optional supplier-financing obligations were $6.4 billion at July 2026, up from $6.0 billion in January and $5.7 billion a year earlier; terms are negotiated between suppliers and financial institutions. Walmart’s overall working-capital deficit was $26.9 billion. These are funding benefits, but large rivals can also obtain supplier finance and negative working capital.

Pharmacy customers are indirectly concentrated through insurers, government programs and PBMs. The latest quarter experienced a 125-basis-point U.S. comparable-sales headwind from maximum-fair-price regulation effective January 2026. [P4, Walmart U.S. discussion](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm)

### Unit economics

FY2026 segment-wide averages—not pure four-wall economics—were:

| Unit | Sales per unit | Operating income per unit |
|---|---:|---:|
| Walmart U.S. store | $104.74m D | $5.46m D |
| International unit | $22.71m D | $0.89m D |
| Sam’s club | $154.77m D | $4.06m D |

These averages include digital, advertising and allocated costs. Sam’s $2,525 million of membership and other income exceeded its $2,442 million operating income by $83 million (**D**). That does not establish that merchandise operations lose $83 million—“other income,” fuel, allocation and accounting classification intervene—but it demonstrates how economically important membership income is.

Reported company ROI was 15.1% in FY2026 and 15.4% TTM, while ROA was 8.2% and 8.0%. Walmart’s ROI is non-GAAP and adds back depreciation, rent and interest income; it should not be substituted uncritically for incremental project returns. [P2/P4 ROI reconciliations](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm)

### Management and capital allocation

John Furner became CEO on February 1, 2026 after leading Walmart U.S. from November 2019; John David Rainey has been CFO since June 2022. Furner’s consolidated CEO record is therefore short, although his U.S. tenure spans the recent store-fulfilled e-commerce expansion. [P2, Item 1 executive officers](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)

Five-year FY2022–FY2026 cash deployment:

- Capex: **$100,994 D**.
- Dividends: **$32,601 D**.
- Buybacks: **$35,068 D**.
- FY2025 Vizio acquisition: $1,900 S.
- FY2024 purchase of Flipkart NCI and PhonePe separation liability: $3,500 and $900 S.
- FY2025 JD.com sale: $3,600 proceeds with $300 realized loss S.
- New $30 billion repurchase authorization was approved in February 2026; $25.1 billion remained at July 31 after $5.104 billion of YTD repurchases. [P1/P2 capital-allocation sections](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm)

No acquisition-specific return is disclosed. Vizio is associated with advertising growth, but that does not establish the acquisition return because Walmart does not disclose its standalone profit or invested-capital result.

Annual cash incentives use sales and operating income; performance equity uses sales and company ROI, generally measured over one year followed by two years of service vesting. The proxy acknowledges shareholder concern over one-year long-term goals and using sales in both annual and long-term plans. Incentives reward growth and returns, but the short measurement period and management-adjusted metrics can soften accountability for multi-year capex. [P6, pp. 64–71](https://www.sec.gov/Archives/edgar/data/104169/000119312526173673/wmt-20260423.htm)

### Governance and ownership

Walmart has one listed common class. Walton Enterprises held or controlled voting rights over 3.516 billion shares, 44.11% of outstanding shares on April 10, 2026. That total includes the 513.5 million shares, or 6.44%, owned by Walton Family Holdings Trust through an irrevocable proxy; the percentages must not be added together. The family therefore has substantial practical influence without a separate super-voting class. [P6, pp. 97–99](https://www.sec.gov/Archives/edgar/data/104169/000119312526173673/wmt-20260423.htm)

Related-party disclosures include $48.1 million of purchases from Mahco, whose executive is Doug McMillon’s sister, executive-family employment, and $25.8 million of payments to entities in which Walton family members have interests. Walmart says these were arm’s-length or ordinary-course and Audit Committee approved where required; the amounts are not material to consolidated results, but family influence makes oversight relevant. [P6, pp. 42–44](https://www.sec.gov/Archives/edgar/data/104169/000119312526173673/wmt-20260423.htm)

EY has audited Walmart since 1969. It issued unqualified opinions on FY2026 financial statements and internal controls. The sole critical audit matter was contingencies; no material weakness or restatement was disclosed. Long auditor tenure is an independence consideration, but there is no filing evidence of deficient reporting. [P2, pp. 49–51](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)

### Litigation and regulation

Material or potentially material open exposures include:

- **Opioids:** about 118 MDL cases plus 15 other U.S./Canadian cases were pending on August 21, 2026. DOJ civil and False Claims matters were settled for immaterial accrued amounts, but other litigation remains and no loss range is estimable.
- **Asda equal-value claims:** about 77,000 current/former employees; phase-three hearing scheduled for November 23, 2026. Walmart indemnifies specified claims to an undisclosed contractual cap and cannot estimate the loss.
- **Spark Driver:** $100 million judgment, of which about $63 million was suspended and $37 million accrued, plus ongoing classification and operational investigations/litigation. Ten-year compliance obligations apply.
- **Mexico antitrust:** approximately $5 million penalty and conduct restrictions concerning two supplier-contribution types; appeal pending, but Walmex must comply while it proceeds.
- **India:** Flipkart foreign-investment notices can produce monetary relief or ownership restrictions; CCI’s investigation report alleges competition violations, but no final order or loss range exists.
- **Money transfer:** DOJ review of AML and fraud-prevention controls remains unresolved, although Walmart completed subpoena responses in 2021.
- **EPA:** refrigeration leak-detection Clean Air Act investigation; potential penalties exceed $1 million, but Walmart does not expect a material effect.

[P1, Note 5 and Part II Item 1](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm)

Operational regulation also covers food/drug safety, controlled substances, PBM and government reimbursement, data privacy and transfers, cybersecurity and AI, labor classification, membership cancellation, financial services/AML, tariffs, sanctions and competition. The current $2.9 billion tariff refund illustrates that trade and legal outcomes can materially move reported margin without reflecting recurring retail economics.

### Outside evidence and contrary leads

- ACSI scores Walmart supermarket satisfaction at 75 versus the 2026 industry average of 78; Sam’s scores 82. That argues against assuming a broad Walmart service-quality or brand-preference moat. It does not disprove price-driven loyalty. [ACSI company table](https://theacsi.com/industries/retail/supermarkets/)
- Glassdoor’s aggregate 3.4/5 employee rating is in line with its retail/wholesale benchmark, while senior management is 2.9/5. This is self-selected survey evidence—not proof of a labor problem—but supports monitoring execution and retention rather than treating culture as a moat. [Glassdoor aggregate](https://www.glassdoor.com/Reviews/Walmart-Reviews-E715.htm)
- Seller-forum anecdotes report opaque Marketplace suspensions. They are unverifiable and may omit policy violations, but they identify seller governance and support quality as a network-effect risk. Walmart’s filing independently acknowledges marketplace compliance and seller-product liability risks. [Seller discussion](https://www.reddit.com/r/WalmartSellers/comments/1tccjsb/walmart_terimanted_my_new_seller_account_after_3/), P2 Item 1A.
- Costco’s disclosed renewal rates, Amazon’s much larger advertising operation, and Kroger’s $2.497 billion automation impairment are relevant contrary evidence: memberships can be stronger than Sam’s disclosed evidence, retail media is contested, and fulfillment investment can destroy capital.

## Required closing tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Total revenue | 713,163 S | 365,688 S | 343,011 S | **735,840 D** |
| Net sales | 706,413 S | 361,784 S | 339,731 S | **728,466 D** |
| Net income attributable to Walmart/common | 21,893 S | 11,696 S | 11,513 S | **22,076 D** |
| Depreciation and amortization | 14,203 S | 7,746 S | 6,856 S | **15,093 D** |
| Capital expenditures | 26,642 S | 14,181 S | 11,409 S | **29,414 D** |
| Working-capital investment | (752) D | 2,663 D | 1,149 D | **762 D** |
| Operating income | 29,825 S | 16,876 S | 14,421 S | **32,280 D** |
| Net borrowing | 4,881 D | 5,850 D | 3,867 D | **6,864 D** |
| Unadjusted owner cash flow | — | — | — | **13,857 D** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Procurement and logistics cost position | Cost advantage | Lower merchandise and distribution unit cost supports EDLP, volume and margin | $706bn FY2026 purchasing volume/certainty, supplier allowances, private fleet and 371-facility distribution system; Walmart states suppliers price for its volume and certainty | Ends if volume/density falls, suppliers consolidate, regulation restricts supplier terms, tariffs overwhelm savings, or a rival buying/fulfillment network matches unit cost | **Structural**, with supplier power, regulation and imitation as erosion channels |
| Store-based omnichannel reach | Distribution and ecosystem control | Faster pickup/delivery and lower last-mile distance; stores also create customer traffic and advertising inventory | 10,955 installed units, 779m U.S. retail square feet, >8,400 pickup/delivery locations, owned sites and integrated inventory are costly and slow to duplicate | Ends if Amazon/aggregators/rivals match cost and speed without owning the footprint, store traffic erodes, or fixed assets become inefficient | **Structural**, attacked by substitution and technology change |
| Sam’s annual membership and rewards | Switching costs and lock-in | Prepaid fees and benefits retain some demand during the membership term; membership income is a significant operating-profit component | One-year prepaid contract, Sam’s Cash, tier benefits and club-only access | Ends at each annual renewal or if customer value deteriorates; no disclosed Sam’s renewal rate proves captivity beyond that | **Time-boxed** |
| First-party transaction data used for ads and supplier analytics | Proprietary data and evidence base | Closed-loop purchase attribution can raise advertising/data revenue and improve mix | Walmart’s proprietary transactions across roughly 280m weekly users, stores and digital channels cannot be replicated exactly by another retailer | Ends if privacy/AI rules limit use, attribution is not superior, customers migrate, or rival retail-media systems become interchangeable | **Outcome-dependent** because revenue growth is demonstrated but standalone profitability/retention is not disclosed |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Walmart’s size, sales and roughly one-fifth grocery share | Result mistaken for cause | Evidence supporting procurement and distribution mechanisms; otherwise nowhere |
| EDLP brand and “trust” | Brand claim lacks demonstrated price premium or superior satisfaction; ACSI is below industry | Customer-retention/outcome risk; cost advantage is the supported causal mechanism |
| E-commerce growth of 23%–24% | Growth/result, not a barrier | Operating outcomes and reinvestment requirements |
| Marketplace flywheel/network effect | No disclosed seller count, GMV, retention, cross-side elasticity or proof that rivals cannot multihome | Outcome probability; seller-governance risk |
| Advertising growth and Vizio | Current growth/product capability; profit and acquisition return not disclosed | Margin-mix and capital-allocation outcomes |
| Walmart+, automation, AI and supply-chain capex | Capability claim and spending, without project-level return evidence | Reinvestment, execution and outcome probability |
| Private labels and broad assortment | Product merit; rivals can develop or source alternatives | Margin/mix and customer preference |
| Patents, trademarks and trade secrets | No material issued exclusivity or protected economic rent identified | Legal protection/risk only |
| Pharmacy, food and financial-service licences | Regulatory table stakes, not exclusive standing | Regulatory and compliance risk |
| Negative working capital, supplier finance and AA/Aa2 ratings | Funding cushion; major rivals can also obtain supplier finance or high-grade capital | Funding and balance-sheet analysis |
| Diversification, liquidity and recurring grocery demand | Cushion/diversification blocks no rival | Downside resilience |
| Partnerships, capital markets and commodity inputs | Support rivals can obtain | Funding, supply and execution |
| Management, culture and 2.1m associates | Capability claim; no demonstrated process result rivals cannot match | Execution probability |
| Retail/e-commerce market growth | Market opportunity attracts entry | Outcome probability, not terminal moat |
| Competitors’ execution failures, including Kroger automation impairment | Rival weakness/head start | Competitive outcome probability only |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is normalized post-refund retail margin? | $2.9bn tariff refund reduced cost of sales; management says remaining benefit will be reinvested in price/customer experience. P1 Note 5; P4 pp. 2 and 5 | FY2027 annual gross-margin bridge separating refunds, price investment and underlying mix |
| Are advertising, marketplace, fulfillment and e-commerce incrementally profitable? | Advertising reached nearly $6.4bn in FY2026; e-commerce grew 24% YTD, but standalone revenue, contribution profit, GMV and capital are not disclosed. P4; P5 | Audited revenue, contribution margin, fulfillment cost, GMV and invested-capital disclosures |
| Is rising capex earning adequate incremental returns? | Capex/sales rose 2.31%→3.77%; FY2027 guide is about 4%; reported ROI is 15.4% but uses a non-GAAP add-back methodology | Maintenance/growth capex split, cohort ROIC, automation savings and store-fulfillment economics |
| How strong is Sam’s customer captivity? | Membership income is significant and grew 6% in Q2; Walmart omits renewal/churn, while Costco discloses 92.3% U.S./Canada renewal | Sam’s member count, renewal, Plus penetration, CAC, churn and fee contribution |
| How durable is Walmart’s procurement cost gap? | Walmart states volume/certainty earns supplier pricing; Consumer and outside share data support a low-price position, but no comparable unit-cost data exist | Category-level landed-cost benchmarks and supplier concentration/terms |
| What is the current accessible excess-cash amount? | $11.529bn cash at July; $3.9bn was not freely transferable at January; no July geographic update | Current cash by jurisdiction, transfer restrictions and operating-cash requirement |
| What is the net realizable value of the $4.867bn investment portfolio? | P1 gives fair-value levels but not complete identities, tax basis, strategic restrictions or NCI attribution | Asset-by-asset holdings, tax basis, ownership and disposal restrictions |
| What is the maximum Asda indemnity and remaining opioid/legal tail? | 77,000 Asda claimants and undisclosed contractual cap; 118 MDL plus 15 other opioid cases; no loss ranges | Tribunal rulings, indemnity contract disclosure, settlements and quantified accrual ranges |
| Can India regulation impair Flipkart ownership or economics? | FDI notices may permit ownership restrictions; CCI report alleges violations; no final decision or range | Final orders, appeals, monetary penalties and ownership remedies |
| Is marketplace governance strong enough for a network effect? | Company discloses compliance/product risks; seller complaints are anecdotal but recurrent | Verified seller retention, appeal times, counterfeit rates, NPS and GMV concentration |
| Will John Furner sustain returns as consolidated CEO? | Long Walmart U.S. operating tenure but consolidated CEO record began February 2026 | Several years of normalized margins, project returns and capital-allocation results |
| How concentrated are suppliers and import exposures? | Walmart describes a wide supplier base but provides no concentration or sourcing-country table; tariffs materially affected results | Supplier/category/country concentration and tariff sensitivity disclosure |