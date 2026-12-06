# Sprouts Farmers Market, Inc. (SFM) — Research Stage

## Scope and conventions

The valuation date is **November 9, 2026**, obtained from PowerShell `Get-Date` in America/Chicago. The security is **Sprouts Farmers Market, Inc. common stock, $0.001 par value**, listed on the **Nasdaq Global Select Market** under **SFM**. There is one publicly traded common class; the 2025 Form 10-K reported 94,576,393 shares outstanding on February 17, 2026. [SEC, Sprouts Farmers Market 2025 Form 10-K, cover page, retrieved 2026-11-09 17:44 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm)

Figures are tagged as:

- **Sourced fact (S):** reported directly by a primary source.
- **Derived amount (D):** reproduced from stated inputs.
- **Judgment (J):** an analytical classification or assumption, not a reported fact.

All dollar amounts are USD millions unless otherwise stated. Calculations were reproduced using decimal arithmetic in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/SFM/SFM-20261109T234031Z-47a7/workings/01-research-baseline.ps1).

## Principal findings

Sprouts is a single-segment specialty grocery retailer with 504 stores in 25 states at September 27, 2026. Its differentiation rests on produce, natural and organic products, attribute-driven assortment and private-label products, but customers have essentially no contractual or monetary switching costs. The business therefore depends heavily on maintaining perceived freshness, curation, value and trust.

The strongest present barriers are narrower than the recent margins might suggest:

1. A potentially defensible but outcome-dependent specialty-food brand and curation reputation.
2. An installed fresh-food distribution network that gives Sprouts an advantage over smaller specialty entrants, although not over Walmart, Kroger or other national-scale grocers.

The principal contrary evidence is the deterioration in 2026 traffic: comparable sales and transactions were negative through the first 39 weeks, despite positive ticket growth. Management has begun a pricing and affordability reset. That calls into question how much of the 2024–2025 margin and comparable-sales improvement was durable brand power rather than favorable pricing, mix and execution.

TTM revenue was **$9,108.394 million (D)** and net income was **$496.165 million (D)**. The owner-cash-flow bridge specified by the analytical policy produces **$270.337 million, or $2.914 per estimated diluted share (D)** before normalization. This amount is substantially below net income because 2026 capital spending accelerated.

## Baseline financial inputs

### Trailing twelve months

The TTM period combines fiscal 2025 with the 39 weeks ended September 27, 2026, less the comparable 2025 period. Fiscal 2026 contains a 53rd week, but the extra week is not yet in the September TTM.

| Line | Calculation | TTM result | Classification |
|---|---:|---:|---|
| Revenue | $8,806.159 + $6,959.703 − $6,657.468 | **$9,108.394** | D |
| Net income attributable to common | $523.670 + $406.340 − $433.845 | **$496.165** | D |
| D&A | $157.722 + $137.671 − $116.003 | **$179.390** | D |
| Cash purchases of property and equipment | $248.267 + $284.210 − $176.081 | **$356.396** | D |
| Working-capital investment | $(14.600) + $39.400 − $(23.200)$ | **$48.000 use** | D |
| SBC expense | $31.103 + $19.465 − $22.045 | **$28.523** | D |
| Finance-lease/obligation cash repayments, net borrowing sign | $(1.017) + $(0.598) − $(0.793)$ | **$(0.822)** | D |
| Store-closure and exit costs | $5.575 + $1.752 − $4.679 | **$2.648** | D |

The source financial statements are [SEC, SFM 2025 Form 10-K, Item 8, statements of income and cash flows, pp. 55–58, retrieved 2026-11-09 17:44 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm) and [SEC, SFM Q3 2026 Form 10-Q, financial statements and MD&A, pp. 4–7 and 27–32, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

Working-capital investment is shown as a positive cash use. Thus fiscal 2025's $14.6 million cash contribution appears as $(14.6) million, while 2026 year-to-date's $39.4 million use is positive.

### Owner cash flow

Using the required bridge:

\[
496.165+179.390-356.396-48.000-0.822
=\mathbf{270.337}
\]

With estimated diluted shares of 92.770635 million:

\[
270.337/92.770635=\mathbf{\$2.914\ per\ share}
\]

Both figures are derived, unnormalized amounts. SBC is already expensed in net income and is not added back.

SFM also acquired $77.070 million of property through noncash financing on a TTM basis. A symmetric gross-financing presentation gives the identical result:

- Gross property investment: $356.396 cash capex + $77.070 financed property = **$433.466 million (D)**.
- Net borrowing: $77.070 financing additions − $0.822 repayments = **$76.248 million (D)**.
- Owner cash flow: $496.165 + $179.390 − $433.466 − $48.000 + $76.248 = **$270.337 million (D)**.

This avoids counting financed property without its corresponding borrowing. The company’s reported “capital expenditures net of landlord reimbursements” is not substituted for GAAP cash purchases of property in the baseline.

### Five-year operating history

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | D&A / sales | Capex / sales | WC investment / sales | SBC / sales | Stores | Comparable sales | Perishables / sales |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $6,099.869 | 36.22% | 5.48% | 4.00% | 2.06% | 1.68% | 0.22% | 0.26% | 374 | (6.7)% | 57.7% |
| 2022 | $6,404.223 | 36.67% | 5.60% | 4.08% | 1.98% | 1.94% | 0.45% | 0.26% | 386 | 2.2% | 58.0% |
| 2023 | $6,837.384 | 36.88% | 5.12% | 3.79% | 2.02% | 3.30% | (0.46)% | 0.28% | 407 | 3.4% | 57.3% |
| 2024 | $7,719.290 | 38.11% | 6.54% | 4.93% | 1.82% | 2.98% | (1.45)% | 0.37% | 440 | 7.6% | 57.3% |
| 2025 | $8,806.159 | 38.79% | 7.79% | 5.95% | 1.79% | 2.82% | (0.17)% | 0.35% | 477 | 7.3% | 57.0% |

All ratios are derived from filed figures. Sources are [SEC, SFM 2022 Form 10-K, Items 7–8, pp. 43–64, retrieved 2026-11-09 17:50 CST](https://www.sec.gov/Archives/edgar/data/1575515/000095017023005723/sfm-20230101.htm), [SEC, SFM 2023 Form 10-K, Items 7–8, pp. 43–64, retrieved 2026-11-09 17:51 CST](https://www.sec.gov/Archives/edgar/data/1575515/000095017024018768/sfm-20231231.htm), and [SEC, SFM 2025 Form 10-K, Items 7–8, pp. 44–58, retrieved 2026-11-09 17:44 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm).

The history shows two distinct developments:

- Capital spending increased sharply from 1.7%–1.9% of sales in 2021–2022 to approximately 2.8%–3.3% in 2023–2025 as new-store investment accelerated.
- Gross and operating margins expanded materially in 2024–2025. The reversal in comparable transactions during 2026 is the most important current test of that margin improvement.

The company has one reportable segment, so there is no separate segment-margin history. Product mix is more informative: perishables consistently represented approximately 57%–58% of sales.

### Current company guidance

On October 28, 2026, Sprouts guided to:

- 52-week fiscal 2026 sales growth of approximately 4.3%.
- Comparable sales of approximately negative 1.7%.
- EBIT of approximately $605 million.
- Diluted EPS of approximately $4.80.
- 42 net new stores.
- Approximately $310 million of capital expenditures net of landlord reimbursements.
- Fourth-quarter comparable sales of negative 2% to negative 4%.
- Approximately $190 million of sales, $20 million of EBIT and $0.16 of EPS from the 53rd week.

These are management guidance, not established future facts. [Sprouts Farmers Market, “Reports Third Quarter 2026 Results,” Outlook section, October 28, 2026, retrieved 2026-11-09 17:52 CST](https://investors.sprouts.com/news/news-details/2026/Sprouts-Farmers-Market-Inc--Reports-Third-Quarter-2026-Results/default.aspx)

## One-offs and normalization issues

| Period | Item and filed line | Amount | Treatment issue |
|---|---|---:|---|
| 2021 | Store-closure and exit costs | $4.673 | Included in operating expense. Approximately $4.8 million of impairment was disclosed; later normalization must recognize that the aggregate line also contains credits or other components. |
| 2022 | Store-closure and exit costs | $11.025 | Included approximately $8.1 million of impairment, Hurricane Ian effects and four store closures. Components are not all economically identical. |
| 2023 | Store-closure and exit costs | $39.280 | Included $30.549 million of impairment, largely associated with 11 closures. |
| 2023 | Accelerated depreciation | $5.9 | Included in D&A; associated with store closures and therefore separate from the closure line. |
| 2023 | Ronald Cohn, Inc. acquisition | $13.032 cash plus $18.139 stock | Acquisition reinvestment, not an earnings add-back. It acquired two stores and legacy brand rights; reported results were immaterial. |
| 2024 | Store-closure and exit costs | $12.896 | Included $0.406 million of impairment. Much of the remaining expense was continuing occupancy cost on closed locations. |
| 2025 | Store-closure and exit costs | $5.575 | Primarily continuing closed-store occupancy costs rather than a new impairment. Removing it without retaining the associated cash lease burden would overstate normalized owner cash flow. |
| TTM 2026 | Store-closure and exit costs | $2.648 | Derived from $5.575 + $1.752 − $4.679. Same lease/cash-matching issue applies. |
| 2026 | Harvest Sherwood settlement | Undisclosed; described as immaterial | The $42 million claim and $65 million counterclaim were settled for an immaterial payment. No reliable numerical normalization is possible from the filing. |

Sources: [SEC, SFM 2022 Form 10-K, store closure discussion and cash-flow statement, pp. 47 and 63, retrieved 2026-11-09 17:50 CST](https://www.sec.gov/Archives/edgar/data/1575515/000095017023005723/sfm-20230101.htm); [SEC, SFM 2023 Form 10-K, Notes and MD&A, pp. 44–47 and 70–71, retrieved 2026-11-09 17:51 CST](https://www.sec.gov/Archives/edgar/data/1575515/000095017024018768/sfm-20231231.htm); [SEC, SFM 2025 Form 10-K, Items 7–8 and acquisition/closure notes, pp. 44–75, retrieved 2026-11-09 17:44 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm); [SEC, SFM Q3 2026 Form 10-Q, Note 6, pp. 13–14, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

The filings do not disclose a reliable maintenance-versus-growth capex split. Any later normalization of capital spending will therefore require store-vintage evidence or a defensible independent reconstruction.

## Balance sheet and shares

### Cash and excess assets

At September 27, 2026:

- Unrestricted cash and cash equivalents: **$228.664 million (S)**.
- Restricted cash: **$2.595 million (S)**, excluded from excess assets.
- Marketable investments: none separately reported.
- Minimum operating cash: **$200 million (J)**.
- Excess cash: **$28.664 million (D)**.

The $200 million minimum is a judgment based on reported cash balances of approximately $245 million in 2021, $293 million in 2022, $202 million in 2023, $265 million in 2024, $257 million in 2025 and $229 million currently while the chain expanded from 374 to 504 stores. It equals roughly 2.2% of TTM revenue, or approximately eight days of sales. A lower minimum would increase separately valued excess cash dollar for dollar.

### Debt and contractual financing

- Revolver borrowings: **zero (S)**.
- Revolving credit facility capacity: **$600 million (S)**, maturing July 25, 2030.
- Letters of credit: approximately **$22 million (S)**; these are not funded debt.
- Current finance lease/finance obligation liabilities: **$3.509 million (S)**.
- Long-term finance lease and finance obligation liabilities: **$129.577 million (S)**.
- Total debt-like finance obligations: **$133.086 million (D)**.
- Net debt-like amount after excess cash: **$104.422 million (D)**.

The newly financed headquarters obligation was approximately $118.6 million and has an initial term ending September 30, 2036. The associated residual-value guarantee was not considered probable of payment at the filing date.

Operating-lease liabilities were $2,102.475 million at September 27, 2026. They are operating obligations whose rent cost is already reflected in net income. They should not be subtracted as debt in a net-income-based owner-cash-flow valuation unless operating earnings and reinvestment are adjusted consistently to remove rent; otherwise the lease burden is counted twice.

Source: [SEC, SFM Q3 2026 Form 10-Q, balance sheet and Note 4, pp. 4 and 10–13, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

### Diluted shares

The latest cover page reported **92.232635 million shares outstanding on October 26, 2026 (S)**. Adding the Q3 reported weighted-average dilutive effect of **0.538 million shares (S)** gives a best-supported valuation-date estimate of **92.770635 million diluted shares (D)**.

This is an estimate rather than an exact point-in-time treasury-stock calculation. The filing separately reported approximately 1.059 million outstanding equity awards, but exercise prices, performance outcomes and treasury-stock effects prevent simply adding them all. [SEC, SFM Q3 2026 Form 10-Q, cover page and EPS/equity compensation notes, pp. 1 and 16–18, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

## Company investigation

### Business model

Sprouts operates compact specialty grocery stores averaging approximately 28,000 square feet historically, with the current prototype generally 21,000–25,000 square feet. A store commonly employs 75–100 people. Revenue is collected at point of sale; there is no material subscription or long-term customer contract. Gift cards do not expire. Rewards points expire after approximately six months and earned rewards after approximately 60 days, so the loyalty program does not create meaningful contractual lock-in.

The assortment centers on fresh produce, meat, seafood, deli, bakery, vitamins, supplements, grocery and household products. Perishables were 57.0% of 2025 sales. Organic products represented more than 30% of sales, and organic products represented more than half of fresh-produce sales. Produce alone represented approximately 17% of 2025 sales.

Sprouts-branded products reached approximately $2.3 billion, or 26% of 2025 sales, compared with 19% in 2022. More than 7,000 products were introduced or reformulated during 2025. These figures demonstrate assortment activity and exclusive merchandise, but do not by themselves establish customer captivity or price premium.

Sources: [SEC, SFM 2025 Form 10-K, Item 1, pp. 1–14, and product-mix table in Item 7, retrieved 2026-11-09 17:44 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm); [Sprouts Farmers Market, July 2026 Investor Presentation furnished as Exhibit 99.3, slides 10, 14 and 19–22, retrieved 2026-11-09 17:53 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm).

The few principal owner-cash-flow drivers are:

- Store count and the sales ramp of each new-store cohort.
- Comparable transactions and average ticket.
- Fresh-food gross margin, including purchasing, shrink and distribution.
- Labor and occupancy cost per store.
- Capital cost to open and maintain stores and distribution capacity.
- Inventory, payables and other working-capital requirements.
- Buybacks and any acquisition spending after operating reinvestment.

### Unit economics

Management’s current store model targets, rather than demonstrates:

- Approximately $3.8 million of cash investment, including capex, inventory and pre-opening costs.
- Approximately $13 million of first-year sales.
- 20%–25% cumulative sales growth over the following four years.
- EBITDA break-even in the first year, reaching approximately an 8% blended margin.
- Low- to mid-30% cash-on-cash return by year five.

These are company targets and must not be treated as achieved unit economics. The company does not disclose actual sales, four-wall profit, maintenance capex or invested capital by store vintage, so the target returns cannot currently be verified.

Company-defined ROIC, including lease liabilities in invested capital, rose from 12.4% in 2022 to 18.3% in 2025. It is useful directional evidence but remains an aggregate, adjusted company metric rather than a vintage-level return. [Sprouts Farmers Market, July 2026 Investor Presentation, slides 22 and 30, retrieved 2026-11-09 17:53 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm)

In Q3 2026, new stores contributed approximately $128.8 million of sales and in the first 39 weeks contributed approximately $403.6 million, allowing total sales to grow despite negative comparable sales. The quarter’s comparable-sales decline of 0.9% comprised an approximately 3.3% transaction decline partly offset by a 2.5% ticket increase. For the first 39 weeks, comparable sales fell 1.2%, transactions fell 3.4% and ticket rose 2.2%. [SEC, SFM Q3 2026 Form 10-Q, MD&A, pp. 27–32, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

### Industry and competitors

U.S. food retail combines many local and specialty formats with substantial national scale concentration. USDA reported $796 billion of 2022 sales at supermarkets, grocery stores, warehouse clubs and supercenters, of which the top 20 retailers captured $519 billion, or 65.2%. Concentration varies substantially by state. [USDA Economic Research Service, “Retail Trends—U.S. Market Concentration for Food Retailers,” retrieved 2026-11-09 17:54 CST](https://www.ers.usda.gov/topics/food-markets-prices/retailing-wholesaling/retail-trends)

SFM identifies Whole Foods, Trader Joe’s, Kroger, Albertsons/Safeway, H-E-B, Publix, Target, Walmart, warehouse clubs, Amazon, online channels and restaurants as competitors. Specialty-format market shares are not available from an authoritative primary source, and Whole Foods and Trader Joe’s do not publish standalone current economics. It would be false precision to assign shares.

For scale context:

- Walmart U.S. reported $285.482 billion of grocery sales and $482.975 billion of segment sales for fiscal 2026. Segment operating income was $25.158 billion, or 5.2% of total Walmart U.S. sales; this is not a grocery-only margin. [SEC, Walmart 2026 Form 10-K, segment and merchandise-category tables, retrieved 2026-11-09 17:55 CST](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)
- Kroger reported $147.642 billion of 2025 sales, including $37.189 billion of fresh-category sales, and a 22.9% gross margin. Kroger and Sprouts classify some distribution and depreciation costs differently, so their gross margins are not directly comparable. [SEC, Kroger 2025 Form 10-K, MD&A sales and gross-margin tables, retrieved 2026-11-09 17:55 CST](https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm)

Entry into individual grocery markets is not legally difficult, but building a dense, fresh-food distribution network, obtaining attractive sites and reaching procurement scale require capital and time. Online grocery and prepared food are substitutes, while mass retailers can expand natural, organic and private-label assortments without adopting an entirely new business model. Those well-funded substitutes constrain pricing power.

### Customers and suppliers

Customers are highly fragmented, pay immediately and have little direct bargaining organization—but they have strong substitution power because grocery stores, clubs, mass merchants, restaurants and online channels are widely available. No customer concentration is reported.

The target customers are “health enthusiasts” and “selective shoppers.” Company research says these customers will drive farther for differentiated offerings, and management reported that Rewards members visit more often and spend more. Those are company research claims, not disclosed causal measurements of retention or price elasticity.

Supplier and geographic concentration are more material:

- KeHE represented **52% of purchases in 2025**, up from 50% in 2024 and 47% in 2023.
- UNFI represented 12% of purchases in 2025.
- Approximately 40%–70% of produce is sourced from California, depending on season.
- California contained 156 stores, or about 33% of the chain, at year-end 2025.
- SFM works with approximately 170 local farmers, but no exclusive sourcing rights were disclosed.

Sprouts self-distributes nearly all produce through six distribution centers; approximately 80% of stores are within 250 miles of a distribution center. Meat and seafood distribution operated through four distribution centers and served about 70% of stores by year-end 2025.

The network improves control and freshness, but KeHE concentration, California exposure, agricultural weather, contamination, freight costs and labor availability remain countervailing supplier risks. [SEC, SFM 2025 Form 10-K, Item 1 supply chain and Item 1A geographic/supplier risks, pp. 5–14 and 17–33, retrieved 2026-11-09 17:44 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm)

### Management and capital allocation

Jack Sinclair became CEO in 2019 and will transition to executive chair when Nick Konat becomes CEO and a director on January 4, 2027. Konat, 49, has served as president and COO since March 2022, overseeing operations, marketing, merchandising, supply chain, innovation and new-store development; his earlier experience includes Petco and Target. Joe Fortunato will become lead independent director. [SEC, SFM Form 8-K filed August 31, 2026, Item 5.02, retrieved 2026-11-09 17:56 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000041/sfm-20260831.htm)

During fiscal 2021–2025, the company generated $1,668.448 million of net income, spent $930.340 million on cash purchases of property and equipment and used $1,292.217 million for share repurchases, all derived from the annual cash-flow statements. Shares outstanding declined from 111.114 million on January 2, 2022 to 92.233 million on October 26, 2026, a **17.0% reduction (D)**.

The record therefore includes strong per-share capital return and accelerating store investment, but capital allocation has favored repurchases over building net cash. The company made no material dividend payments in the reviewed period. Its 2023 acquisition was small relative to the business.

Annual executive bonuses are principally tied to company EBIT and comparable sales. Long-term awards in 2025 were approximately 50% performance stock units, 25% restricted stock and 25% options. This aligns management with operating earnings and equity appreciation, but does not explicitly charge management for incremental capital or store-vintage returns—a governance design issue for a company rapidly expanding stores. CEO 2025 total compensation was $11.517 million versus median employee compensation of $32,554, a 354:1 ratio. [SEC, SFM 2026 Proxy Statement, executive compensation discussion and pay-ratio table, pp. 29–49, retrieved 2026-11-09 17:57 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000013/sfm-20260407.htm)

### Governance and ownership

SFM has no dual-class voting structure and no disclosed controlling shareholder. At June 30, 2026:

- FMR reported beneficial ownership of 14.105 million shares, or 15.0%.
- BlackRock reported 8.507 million shares, or 9.0%.
- Vanguard Portfolio Management reported 4.256 million shares, or 4.52%, following Vanguard’s internal disaggregation of reporting entities.

Sources: [SEC, FMR Schedule 13G/A, event date June 30, 2026, retrieved 2026-11-09 17:58 CST](https://www.sec.gov/Archives/edgar/data/315066/000031506626002129/xslSCHEDULE_13G_X02/primary_doc.xml); [SEC, BlackRock Schedule 13G/A, event date June 30, 2026, retrieved 2026-11-09 17:58 CST](https://www.sec.gov/Archives/edgar/data/1575515/000201238326003096/xslSCHEDULE_13G_X02/primary_doc.xml); [SEC, Vanguard Portfolio Management Schedule 13G, event date June 30, 2026, retrieved 2026-11-09 17:58 CST](https://www.sec.gov/Archives/edgar/data/1575515/000210012126000965/xslSCHEDULE_13G_X02/primary_doc.xml).

This updates and partially supersedes the proxy’s older ownership table, particularly its approximately 11.3% Vanguard figure. The proxy reported directors and executive officers as a group owning about 1.3% on March 23, 2026; it is not a valuation-date percentage.

Sprouts purchased approximately $8.5 million from Yerba Madre in 2025 while director Hari Avula served on that supplier’s board. The proxy states that Avula had no direct or indirect financial interest, and the transaction was subject to the audit committee’s related-party policy. [SEC, SFM 2026 Proxy Statement, ownership and related-party sections, pp. 60–63, retrieved 2026-11-09 17:57 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000013/sfm-20260407.htm)

PwC has served as auditor since 2011 and issued unqualified opinions on the 2025 financial statements and internal control. Its critical audit matter concerned lease classification. 2025 audit fees were approximately $1.55 million and non-audit fees were immaterial. No material weakness was disclosed.

### Litigation and regulation

The most important pending securities matter is *Singh Family Revocable Trust v. Sprouts Farmers Market, Inc.*, alleging misleading statements about customer resilience under Exchange Act Sections 10(b) and 20(a). Damages are unspecified. An amended complaint was due November 10, 2026, one day after the valuation date. Related derivative actions were consolidated and stayed. No loss accrual or estimable exposure was disclosed. These allegations remain unproven. [SEC, SFM Q3 2026 Form 10-Q, Note 6, pp. 13–14, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

The Harvest Sherwood supplier dispute was settled, court-approved and dismissed in 2026 for an immaterial payment.

SFM is subject to FDA, USDA, FTC, state food-safety and labeling regimes, including FSMA, the National Organic Program, PACA and the Modernization of Cosmetics Regulation Act. A federal law enacted in 2025 will, effective November 2026, limit finished hemp-derived products to 0.4 milligrams of total THC per package and prohibit synthetic cannabinoids. Management expects this to remove most current CBD edibles, beverages, oils and extracts from lawful sale, but the company does not quantify affected revenue.

A 2026 Cyclospora outbreak reduced Q3 comparable sales by an estimated 0.6 percentage points according to management. The FDA linked the outbreak to iceberg lettuce produced by Taylor Farms de Mexico and closed its investigation on October 2, 2026. Sprouts stated that it did not receive the implicated lettuce. Thus the observed sales effect was consumer reaction to the broader produce outbreak, not evidence that SFM sold contaminated product. [FDA, “Post-Outbreak Response Activities: Multistate Outbreaks of Cyclospora Illnesses,” outbreak section, retrieved 2026-11-09 17:59 CST](https://www.fda.gov/food/outbreaks-foodborne-illness/post-outbreak-response-activities-multistate-outbreaks-cyclospora-illnesses); [Sprouts Farmers Market, “Produce Safety,” updated September 2, 2026, retrieved 2026-11-09 17:59 CST](https://www.sprouts.com/about/produce-safety/)

## Outside views and contrary leads

Outside sources were used only to locate questions, not to set assumptions:

- Grocery Dive emphasized the third consecutive quarter of negative comparable sales and management’s affordability/pricing response. The underlying transaction, comparable-sales and guidance figures are confirmed by the Form 10-Q and company release. [Grocery Dive, “Sprouts leans into affordability as traffic pressure persists,” October 29, 2026, retrieved 2026-11-09 18:00 CST](https://www.grocerydive.com/news/sprouts-farmers-market-third-quarter-earnings-affordability-pricing-strategy/873111/)
- Glassdoor displayed approximately 3.2/5 across more than 6,000 reviews. This self-selected evidence is not reliable enough to establish labor quality, but it flags store-level staffing and execution for primary-evidence follow-up. [Glassdoor, Sprouts Farmers Market Reviews, retrieved 2026-11-09 18:00 CST](https://www.glassdoor.com/Reviews/Sprouts-Farmers-Market-Reviews-E134467.htm)
- Customer forum comments are mixed on produce freshness, price and weekly promotions. They are anecdotal and contradictory, so no factual or valuation assumption is drawn from them.

No analyst rating, target price, consensus forecast or market quotation enters this research.

## Competitive-advantage assessment

Two items meet the policy’s moat test, with significant qualifications.

The first is brand, trust and curation reputation. Sprouts obtains exclusive demand through its private-label assortment and appears to attract customers specifically seeking natural, organic and attribute-driven products. The barrier is accumulated specialist reputation, product curation and trust rather than a patent or contract. However, no measured price premium or independently verified retention advantage is disclosed, and the 2026 transaction decline directly challenges its durability. It is therefore outcome-dependent rather than structural.

The second is a narrow cost and freshness advantage against subscale specialty entrants. Six fresh-food distribution centers, nearly complete self-distribution of produce and a store network clustered around those facilities require time, capital, volume and operating know-how to reproduce. That can lower handling time and improve fresh-product control relative to small entrants. It is not an advantage over Walmart, Kroger or other large incumbents, and SFM does not quantify the savings. Its structural durability depends on maintaining density and utilization as the chain expands.

No protected IP, regulatory exclusivity, customer lock-in, network effect, exclusive scarce input, counter-positioned model or structural funding advantage was found.

## Required concluding tables

### Baseline

Amounts are USD millions. Working-capital figures use positive values for investment/cash use and negative values for cash release.

| Line | Latest fiscal year 2025 | Current YTD, 39 weeks 2026 | Prior-year YTD, 39 weeks 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $8,806.159 | $6,959.703 | $6,657.468 | **$9,108.394 (D)** |
| Net income attributable to common | $523.670 | $406.340 | $433.845 | **$496.165 (D)** |
| D&A | $157.722 | $137.671 | $116.003 | **$179.390 (D)** |
| Cash capex | $248.267 | $284.210 | $176.081 | **$356.396 (D)** |
| Working-capital investment | $(14.600) | $39.400 | $(23.200) | **$48.000 (D)** |
| SBC expense | $31.103 | $19.465 | $22.045 | **$28.523 (D)** |
| Store-closure and exit costs | $5.575 | $1.752 | $4.679 | **$2.648 (D)** |
| Net cash borrowing | $(1.017) | $(0.598) | $(0.793) | **$(0.822) (D)** |

Source: [SEC, SFM 2025 Form 10-K, Item 8, pp. 55–58, retrieved 2026-11-09 17:44 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm); [SEC, SFM Q3 2026 Form 10-Q, pp. 4–7 and MD&A, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Specialty natural-food brand, trust and product curation | Brand, trust and reputation | Customer preference and retained demand for a differentiated fresh, natural, organic and exclusive private-label assortment; possible support for mix and price | More than two decades of specialist positioning, accumulated fresh-food trust, exclusive own-brand assortment reaching 26% of 2025 sales, and demonstrated customer identification with attribute-driven products. No independently measured price premium was disclosed. | Ends if persistent traffic loss shows weak preference; mass and specialty rivals close the assortment/value gap; a food-safety or quality failure impairs trust; or the pricing reset shows customers will not pay the prior mix/price | **Outcome-dependent** |
| Installed fresh-food distribution network versus subscale specialty entrants | Cost advantage | Lower handling time and potentially lower unit distribution cost and fresher inventory than a small entrant can achieve; prospective benefit from denser store clusters | Six distribution centers, nearly all produce self-distributed, 80% of stores within 250 miles of a center, four-center meat/seafood network and accumulated operating relationships. Requires volume, sites, capital and time to replicate. Not a barrier to Walmart, Kroger and other scaled rivals. | Ends if store growth outruns network density; shrink, disruption or supplier concentration absorbs the benefit; large rivals match the assortment/logistics; or SFM fails to demonstrate lower unit cost | **Structural**, narrowly defined; expected to operate beyond year 10 only while network utilization and density are maintained |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Large and growing natural/organic food demand | Market opportunity; attractive demand also draws capable entrants | Market growth and outcome probability |
| 504 stores and recent unit growth | Result mistaken for cause; store count does not itself prevent entry | Revenue base, reinvestment and execution risk |
| 26% private-label sales | Result and product differentiation. It supports brand evidence but is not an independent barrier without measured loyalty, exclusive inputs or price premium | Brand-moat evidence and margin analysis |
| More than 7,000 product introductions/reformulations in 2025 | Capability claim; product iteration is imitable and no unique process result is quantified | Execution and assortment probability |
| Smaller 21,000–25,000 square-foot prototype | Product/process merit that competitors can copy | New-store economics and reinvestment |
| Rewards program and identified-customer data | Contingent or unproven; launched in 2025, short-lived points, no disclosed churn lift or proprietary prediction advantage | Customer-retention probability and marketing cost |
| More than 15% of sales through e-commerce | Distribution access available to rivals; delivery partners and online storefronts are not exclusive | Channel mix, fees and substitution risk |
| Local-farmer relationships | Support rivals can obtain; approximately 170 relationships but no exclusivity disclosed | Freshness, sourcing risk and execution |
| KeHE and UNFI relationships | Support rivals can obtain; KeHE concentration creates supplier dependence rather than protection | Supplier and disruption risk |
| High recent margins and company-defined ROIC | Results mistaken for causes | Baseline profitability and later normalization |
| Large addressable “whitespace” for stores | Market opportunity | Reinvestment runway and execution probability |
| Target-store low- to mid-30% year-five cash returns | Contingent company target, not disclosed achieved cohort economics | Reinvestment assumptions after validation |
| Strong balance sheet and unused revolver | Cushion/diversification; provides time but blocks no rival | Funding and financial-risk analysis |
| Organic and food-safety certifications | Regulatory requirements broadly available to compliant rivals | Operating risk and compliance cost |
| Experienced management and specialist culture | Capability claim without an evidenced result competitors cannot reproduce | Execution probability |
| Walmart/Kroger’s broader formats and potential focus elsewhere | Rival weakness or temporary strategic focus, not a barrier | Competitive-risk analysis |
| Geographic concentration around distribution centers | Supports the narrow logistics moat only; geography alone is not an additional moat | Cost structure and concentration risk |
| Recurring grocery demand | Cushion, not captive demand; customers can switch every visit | Demand resilience and outcome probability |
| No long-term customer contracts | Not an advantage; confirms absence of contractual lock-in | Customer-retention risk |
| Food assortment and perceived product quality | Product merit unless protected by brand, exclusive access or process advantage | Sales, traffic and brand-moat evidence |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Is the 2026 transaction decline temporary, price-driven or evidence of weakened differentiation? | First-39-week comparable sales fell 1.2%, transactions fell 3.4% and ticket rose 2.2%; management is changing pricing and affordability. Cyclospora explains only part of Q3. [SFM Q3 2026 Form 10-Q, MD&A, pp. 27–32](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm) | Several quarters of transactions, cohort retention, price-gap data and comparable sales after the pricing reset, separated from outbreak and calendar effects |
| Do actual new stores achieve management’s target returns? | Management targets $13 million first-year sales, EBITDA break-even in year one and low- to mid-30% cash-on-cash return by year five, but does not disclose realized vintage results. [July 2026 Investor Presentation, slide 22](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm) | Store-vintage sales, four-wall EBITDA, closure rate, maintenance capex and total cash investment for cohorts opened since 2022 |
| Does the brand create measurable price premium or retention? | Private label reached 26% of 2025 sales and company research says target customers drive farther and Rewards members visit and spend more; no controlled retention, elasticity or premium is disclosed. [July 2026 Investor Presentation, slides 14 and 19–21](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm) | Repeat-rate, churn and basket data by identified cohort; comparable-item price studies; private-label gross margin and repurchase rates |
| How large is the distribution cost advantage? | Six centers, nearly all produce self-distributed and 80% of stores within 250 miles, but no per-case cost, spoilage or delivery-time advantage is quantified. [SFM 2025 Form 10-K, Item 1, pp. 5–6](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm) | Distribution cost per case, shrink and in-stock comparisons against peers and before/after DC openings, adjusted for product mix |
| Can margins hold after affordability, supply-chain and technology investment? | Gross margin fell 0.5 percentage points in Q3 2026, including approximately 0.4 points from shrink and 0.1 from fuel; the full-year EBIT outlook remains below the prior growth trajectory. [SFM Q3 2026 Form 10-Q, MD&A, pp. 29–31](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm) | Gross-margin bridge separating price, mix, purchase cost, shrink, freight and loyalty investment over the next four quarters |
| What is the ultimate securities-litigation exposure? | The Singh action seeks unspecified damages; an amended complaint was due November 10, 2026. No accrual or estimate was disclosed. [SFM Q3 2026 Form 10-Q, Note 6, pp. 13–14](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm) | Amended complaint, dismissal ruling, class certification, insurance disclosure, settlement or a filed loss estimate |
| How much revenue and margin are exposed to the November 2026 hemp-product restrictions? | Management expects the new 0.4-milligram THC limit and synthetic-cannabinoid prohibition to remove most current CBD edibles, beverages, oils and extracts, but does not quantify sales. [SFM 2025 Form 10-K, Item 1 regulation discussion, pp. 12–14](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm) | Category revenue, gross profit, inventory write-downs and replacement-product sales after implementation |
| Is KeHE concentration economically benign or a source of supplier power? | KeHE rose from 47% of purchases in 2023 to 52% in 2025; contractual term, pricing benchmarks and switching cost are not disclosed. [SFM 2025 Form 10-K, Item 1 supply chain, pp. 5–6](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm) | Contract duration and termination terms, alternate-supplier capacity, price benchmarks and disruption-cost disclosure |

The research therefore supports a profitable, well-capitalized specialty grocer with genuine operating differentiation but only two defensible barriers, both narrower and less certain than its 2025 margins alone imply. The decisive evidence for the next stage is whether customer traffic and realized store-cohort returns validate those barriers after the 2026 pricing reset and accelerated expansion.