# ExxonMobil Holdings Corporation (NYSE: XOM) — research stage

## Scope and evidence standard

Valuation date: **November 9, 2026**, read from the local shell with `Get-Date` at 17:59 CST.

Security: **ExxonMobil Holdings Corporation common stock, $0.001 par value, ticker XOM, listed on the New York Stock Exchange**. On July 1, 2026, the former New Jersey corporation reorganized under a Texas holding company. Each legacy share converted one-for-one, XOM continued trading without interruption, and the filing states that the transaction did not change the consolidated business, assets, liabilities, operations, or reporting basis. There is one publicly traded common class, not a dual-class structure. [Sourced fact: SEC, ExxonMobil Holdings, 2026 Q3 Form 10-Q, cover and Note 1, pp. 1–9](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

All dollar figures below are USD millions unless stated otherwise. Tags mean:

- **[S]** sourced fact.
- **[D]** calculation derived from cited inputs.
- **[J]** judgment, with the supporting evidence stated.

All linked sources were retrieved November 9, 2026, between 17:40 and 17:59 CST. No market quote, analyst rating, price target, consensus estimate, or reverse DCF was used.

The filing floor was met by reading the latest interim filing and the five most recent annual filings: [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/34088/000003408825000010/xom-20241231.htm), [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/34088/000003408824000018/xom-20231231.htm), [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/34088/000003408823000020/xom-20221231.htm), [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/34088/000003408822000011/xom-20211231.htm), and the [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm). Historical figures were reconciled to the later filings’ restated segment tables.

The calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261109T234035Z-9bb3/workings/01-research-baseline.ps1).

## Principal findings

ExxonMobil remains predominantly a commodity producer and processor. Its consolidated margins are therefore cyclical, not protected by corporate brand or aggregate size. The evidence supports narrower asset-level advantages: legally contracted access to Stabroek resources and fiscal terms, scarce contiguous Permian acreage, installed and co-located refining/chemical/logistics infrastructure, and an existing CO₂ pipeline network. Only those mechanisms pass the stated moat test.

The six-year record spans the 2020 downturn and impairment cycle, the 2022 commodity peak, and weaker refining and chemical conditions in 2024–2025. Net margin moved from negative 12.57% in 2020 to 13.98% in 2022 and back to 8.91% in 2025. Reported ROCE followed the cycle: negative 9.3%, 10.9%, 24.9%, 15.0%, 12.7%, and 9.3% from 2020 through 2025. [S: 2025 10-K, “Return on Average Capital Employed,” pp. 30–35; 2022 10-K, pp. 35–41](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

TTM results through September 2026 were materially stronger than 2025: $388.232 billion sales and other operating revenue and $40.622 billion attributable net income. The period also contains $3.650 billion of company-identified after-tax losses, including financial reserves and Middle East disruption effects, but the available disclosure is insufficient to mechanically normalize all of them without risking double counting against D&A or cash reinvestment.

## Baseline financial inputs

### Trailing twelve months

The TTM period is fiscal 2025 plus the nine months ended September 30, 2026, less the comparable nine months of 2025. Revenue means “sales and other operating revenue,” not the broader total that also includes equity income and other income. D&A includes impairments. Capex means cash additions to PP&E; other reinvestment is separately identified.

The fiscal inputs come from the [2025 10-K, consolidated statements of income and cash flows, pp. 71–75](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm). Interim inputs come from the [Q3 2026 10-Q, statements of income and cash flows, pp. 3–7](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

The raw owner-cash bridge, before normalization, is:

\[
40{,}622 + 29{,}978 - 27{,}625 - 4{,}369 - 214 + (-6{,}560)
= 31{,}832
\]

- Net income attributable to common: **$40.622 billion [D]**.
- D&A including impairments: **$29.978 billion [D]**.
- Cash PP&E additions: **$27.625 billion [D]**.
- Working-capital investment: **$4.369 billion [D]**. This is the negative of the cash-flow statement’s working-capital cash effect.
- Other identified reinvestment: **$0.214 billion [D]**, equal to company-reconciled TTM cash capex of $27.839 billion less cash PP&E additions. This uses ExxonMobil’s reconciliation, which removes non-capex advances and credits noncontrolling-interest project funding. [S: Q3 10-Q, “Cash Capital Expenditures,” pp. 22–23](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).
- Net borrowing: **negative $6.560 billion [D]**, meaning net debt repayment.
- Raw, unnormalized owner cash: **$31.832 billion [D]**.

SBC remains expensed in net income and is not added back. The historical SBC ratio below uses the consistently reported noncash stock-based-compensation line in the statements of cash flows. Note 18’s rounded restricted-award expense can differ because of scope and rounding.

### Six-year consolidated history

| Fiscal year | Revenue [S] | Net margin [D] | D&A / revenue [D] | Cash PP&E / revenue [D] | WC investment / revenue [D] | SBC / revenue [D] | Reported ROCE [S] |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2020 | 178,574 | (12.57%) | 25.76% | 9.68% | 0.93% | 0.39% | (9.3%) |
| 2021 | 276,692 | 8.33% | 7.45% | 4.36% | (1.50%) release | 0.19% | 10.9% |
| 2022 | 398,675 | 13.98% | 6.03% | 4.62% | 0.05% | 0.12% | 24.9% |
| 2023 | 334,697 | 10.76% | 6.17% | 6.55% | 1.27% | 0.17% | 15.0% |
| 2024 | 339,247 | 9.93% | 6.91% | 7.16% | 0.54% | 0.22% | 12.7% |
| 2025 | 323,905 | 8.91% | 8.02% | 8.76% | 2.39% | 0.25% | 9.3% |
| TTM September 2026 | 388,232 | 10.46% | 7.72% | 7.12% | 1.13% | Not disclosed on a comparable TTM basis | Not disclosed |

Sources: [2025 10-K, consolidated statements, Note 3, and ROCE reconciliation, pp. 30–35 and 71–85](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm); [2022 10-K, consolidated statements and ROCE reconciliation, pp. 35–41](https://www.sec.gov/Archives/edgar/data/34088/000003408823000020/xom-20221231.htm); [Q3 2026 10-Q, pp. 3–13](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

The 2020 D&A ratio includes the impairment cycle and should not be treated as a recurring depreciation rate. The 2021 negative working-capital investment is a cash release. The declining ROCE since 2022 reflects both lower commodity/product margins and a larger capital base, including Pioneer; it does not by itself prove that the acquisition destroyed value.

### Segment record

Attributable after-tax earnings, using the current segment definitions:

| Period | Upstream | Energy Products | Chemical Products | Specialty Products | Corporate & Financing | Total |
|---|---:|---:|---:|---:|---:|---:|
| 2020 | (20,030) | (2,572) | 2,257 | 1,201 | (3,296) | (22,440) |
| 2021 | 15,775 | (347) | 6,989 | 3,259 | (2,636) | 23,040 |
| 2022 | 36,479 | 14,966 | 3,543 | 2,415 | (1,663) | 55,740 |
| 2023 | 21,308 | 12,142 | 1,637 | 2,714 | (1,791) | 36,010 |
| 2024 | 25,390 | 4,033 | 2,577 | 3,052 | (1,372) | 33,680 |
| 2025 | 21,354 | 7,423 | 800 | 2,857 | (3,590) | 28,844 |
| 9M 2026 | 20,752 | 11,372 | 1,976 | 2,892 | (2,871) | 34,121 |

[S: 2025 10-K, Note 3 and MD&A segment tables, pp. 33–57 and 80–85](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm); [2022 10-K, segment tables, pp. 39–41](https://www.sec.gov/Archives/edgar/data/34088/000003408823000020/xom-20221231.htm); [Q3 2026 earnings release, “Earnings by Business Segment” and adjusting-item tables](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000018/livef8k3q26991.htm).

For 2025, reported segment revenue includes intersegment transactions priced at estimated market rates and other income. On that basis:

| Segment | After-tax earnings margin [D] | D&A / segment revenue [D] | PP&E additions / segment revenue [D] |
|---|---:|---:|---:|
| Upstream | 19.93% | 19.93% | 23.67% |
| Energy Products | 2.55% | 0.54% | 0.67% |
| Chemical Products | 2.43% | 4.11% | 4.01% |
| Specialty Products | 13.96% | 1.32% | 2.91% |

These ratios are descriptive, not directly comparable with consolidated margins: segment revenue double counts intersegment transfers, and segment PP&E additions include noncash additions. [S: 2025 10-K, Note 3, pp. 80–84](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

### One-offs and normalization ledger

Company-identified items are after tax and typically require a corporate earnings effect of at least $250 million in a quarter. Therefore, the table is the best filed inventory of significant one-offs, but it cannot establish that smaller non-recurring items do not exist.

| Period | Significant company-identified items, after tax [S] | Total |
|---|---|---:|
| 2020 | Impairments (20,060); inventory LCM (61); tax items (581); severance (326) | (21,028) |
| 2021 | Impairments (752); sale gains 1,081; severance (52); contractual provisions (250) | 27 |
| 2022 | Impairments (4,202); sale gains 886; tax items (1,501); other 1,456 | (3,361) |
| 2023 | Impairments (3,040); sale gains 305; tax items 348; other (175) | (2,562) |
| 2024 | Impairments (608); sale gains 415; tax items 409 | 216 |
| 2025 | Impairments (1,855); sale gains 720; tax items 288; restructuring (419) | (1,265) |
| 9M 2026 | Impairments (1,079); sale gains 675; other (2,491), comprising $1,570 of financial reserves and $921 of Middle East effects | (2,895) |
| 9M 2025 | Impairments (155); restructuring (355) | (510) |
| TTM [D] | FY25 + 9M26 − 9M25 | **(3,650)** |

Sources: [2025 10-K, “Earnings Excluding Identified Items,” pp. 33–35](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm); [2022 10-K, pp. 39–41](https://www.sec.gov/Archives/edgar/data/34088/000003408823000020/xom-20221231.htm); [Q3 2026 earnings release, “Key Figures: Adjusting Items,” pp. 9–10](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000018/livef8k3q26991.htm).

The TTM components reproduce as impairments (2,779), sale gains +1,395, restructuring (64), other (2,491), and a +289 tax/definition residual. Components can differ from totals by rounding and classification.

Impairments are included in D&A as well as net income. Consequently, a later normalization must not simply add the after-tax impairment charge to the $31.832 billion raw owner cash: much of the noncash charge has already been added back through D&A. Sale gains appear in other income and should be separated from recurring operations. Restructuring, financial reserves, and disruption costs require line-by-line cash-status evidence before normalization.

The company also reported estimated timing effects of negative $3.941 billion in 9M 2026 versus positive $396 million in 9M 2025, principally derivative mark-to-market and LIFO recognition differences expected to unwind. Exact Q4 2025 timing effects were not separately disclosed, so an exact TTM amount cannot be established.

### Balance sheet, debt, excess assets, and shares

At September 30, 2026:

- Cash and cash equivalents: **$12.153 billion [S]**.
- Notes and loans payable: **$4.523 billion [S]**.
- Long-term debt: **$29.727 billion [S]**.
- Total debt: **$34.250 billion [D]**, down from $43.537 billion at December 2025.
- Net debt-to-capital reported by the company: **7.5% [S]**.
- Undrawn committed facilities: $7.4 billion short-term and $0.3 billion long-term. [S: Q3 10-Q, balance sheet and liquidity, pp. 5–7 and 35](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

The last detailed maturity schedule, at December 2025, showed $6.234 billion due within one year, then—excluding finance leases—$2.5 billion in 2027, $1.7 billion in 2028, $1.7 billion in 2029, and $5.3 billion in 2030, with additional notes, industrial revenue bonds, and leases extending to 2051. The September 2026 aggregate debt balance supersedes that schedule for total debt, but the company did not publish a fully refreshed maturity ladder in the 10-Q. [S: 2025 10-K, Note 12, pp. 99–102](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

**Minimum operating cash: $5.000 billion [J].** This is supported by the company’s own $5 billion minimum-cash assumption in its 2030 plan and by historical year-end cash levels of $4.364 billion in 2020, $6.802 billion in 2021, $29.665 billion in 2022, $31.568 billion in 2023, $23.187 billion in 2024, and $10.681 billion in 2025. [S: ExxonMobil, “2030 Plan,” footnote 2](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation); annual cash-flow statements in the five Forms 10-K.

This produces:

- Excess cash: **$7.153 billion [D]**.
- Excess cash per share: **$1.7535 [D]**.

The cash-flow statement’s ending balance “including restricted” equals balance-sheet cash, so no separate material restricted-cash amount is disclosed. The company does not disclose how much cash is jurisdictionally trapped; this cannot be established. Equity-method investments and advances—$32.834 billion of equity-company investments at September 2026—are predominantly operating affiliates and are not treated as excess assets. [S: Q3 10-Q, Note 3 and balance sheet, pp. 5 and 9–13](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

Best-supported diluted count at the valuation date:

- Cover-page shares outstanding on September 30, 2026: **4,079,222,444 [S]**.
- Q3 and 9M weighted-average common shares, including unvested restricted shares: 4.140 billion and 4.172 billion.
- Basic and diluted EPS were identical, so no separate incremental dilution is evidenced.
- Valuation share count: **4,079.222444 million [J]**, using the latest actual outstanding count rather than an earlier-period weighted average. [S: Q3 10-Q, cover and Note 2, pp. 2 and 8](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

## Company investigation

### Business model and operating drivers

**Upstream.** ExxonMobil explores for and produces oil, NGLs, and natural gas, both directly and through joint ventures and production-sharing contracts. Cash generation is driven by production, realized commodity prices, government take and PSC entitlement mechanics, field decline, operating cost per boe, reserve development, and capital intensity. Under PSCs, the company’s reported entitlement can fall when prices rise because fewer barrels are required for cost recovery, even though economic value rises. [S: 2025 10-K, Item 1 and Upstream MD&A, pp. 3–12 and 44–47](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

**Energy Products.** It manufactures, trades, transports, and sells fuels, aromatics, catalysts, and licences. Economics depend on refining cracks, crude differentials, feedstock sourcing, throughput, yield, utilization, turnarounds, trading/optimization, and the ability to convert lower-value streams into higher-value products.

**Chemical Products.** It sells olefins, polyolefins, and intermediates. Earnings depend primarily on feedstock-to-product spreads, utilization, regional capacity additions, product mix, and the chemical cycle. The Q3 2026 filing described chemical margins in Europe and Asia as below the bottom of the 2010–2019 range because supply remained high and feed costs rose. [S: Q3 2026 10-Q, Overview, pp. 21–22](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

**Specialty Products.** It sells finished lubricants, basestocks, waxes, synthetics, elastomers, and resins. Its economics have been materially less volatile than commodity chemicals, reflecting product mix and differentiated applications, although no filing discloses customer retention or a measurable brand premium sufficient to establish customer captivity.

**Low Carbon Solutions.** CCS, hydrogen, lithium, lower-emission fuels, Proxxima systems, carbon materials, and related projects remain within Corporate and Financing while the business matures. Existing CO₂ infrastructure is real; most projected earnings from newer businesses remain policy-, permitting-, investment-, and market-formation-dependent. [S: 2025 10-K, segment organization, pp. 63 and 80; Q3 10-Q forward-looking statement, pp. 19–21](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

Revenue is generally earned under short-term agreements at prevailing market prices. Some natural-gas contracts are long term but periodically reset to market. Revenue is recognized on control/title transfer; payment is typically due within 30 days. Future delivery obligations are market-priced, and contract assets and liabilities were not significant. [S: 2025 10-K, Note 1, “Revenue Recognition,” pp. 76–77](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

### Current company guidance—not adopted forecast assumptions

The Q3 filing retained **$27–29 billion of 2026 cash capex**, subject to project timing. [S: Q3 10-Q, liquidity and capital resources, p. 35](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

The December 2025 corporate plan targets, relative to 2024 and generally at constant prices and 2010–2019 average product margins:

- $25 billion earnings growth and $35 billion CFO growth by 2030.
- ROCE above 17%.
- 5.5 million boe/day Upstream production in 2030.
- Approximately 65% of production from Permian, Guyana, and LNG.
- $20 billion cumulative structural cost savings versus 2019.
- Roughly $20 billion of lower-emission investment during 2025–2030.
- A $20 billion buyback pace through 2026, subject to market conditions.

These are management targets, not chosen assumptions. The company’s “surplus cash” presentation assumes $65 real Brent, 2010–2019 average downstream/chemical margins, a $5 billion minimum cash balance, and flat dividends from Q4 2025. [S: ExxonMobil, “ExxonMobil raises its 2030 Plan,” sections “Financial strength,” “Upstream,” and footnotes 1–9](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation).

### Industry structure and competitors

Oil, gas, fuels, and bulk chemicals are fundamentally commodity markets. ExxonMobil’s filing expressly identifies prices and margins as market-driven, with OPEC+, government resource owners, geopolitics, industry capacity, substitution, and demand conditions outside its control. Its corporate scale does not confer control over oil or refined-product prices. [S: 2025 10-K, Item 1A, “Supply and Demand,” pp. 4–6](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

There is no single meaningful firm-wide market-share denominator because the company competes in upstream production, refining, commodity chemicals, lubricants, LNG, and regional distribution. Comparable 2025 public-company scale and returns are:

| Company | Oil-equivalent production | Attributable net income | Reported return metric |
|---|---:|---:|---:|
| ExxonMobil | 4.736 million boe/day | $28.844bn | 9.3% ROCE |
| Chevron | 3.723 million boe/day | $12.299bn | 6.6% ROCE |
| Shell | 2.800 million boe/day available for sale | $17.837bn | 9.4% adjusted ROACE |

Sources: [ExxonMobil 2025 10-K, pp. 30–47](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm); [Chevron 2025 10-K, production and ROCE tables, pp. 7 and 52–53](https://www.sec.gov/Archives/edgar/data/93410/000009341026000078/cvx-20251231.htm); [Shell 2025 Form 20-F, performance summary and production, pp. 36–37](https://www.sec.gov/Archives/edgar/data/1306965/000162828026017024/shel-20251231.htm). The return definitions differ, so this is a scale and broad capital-productivity comparison, not a ranking precise to tenths of a percentage point.

National oil companies, independent producers, Chevron, Shell, TotalEnergies, BP, Marathon Petroleum, Valero, Dow, SABIC, and LyondellBasell compete across different portions of the chain. Capital and technology are available to many incumbents, but access to individual resource licences, prime acreage, pipeline rights-of-way, and permitted refinery/storage sites is scarce.

In U.S. refining, the Beaumont, Baytown, and Baton Rouge refineries alone have 1.700 million barrels/day of calendar-day capacity, 9.36% of the 18.160 million U.S. total. They ranked fourth, fifth, and sixth nationally at January 1, 2026. This is a floor based only on those three sites, not ExxonMobil’s complete U.S. share. [S: EIA, “Refinery Capacity Report,” Tables 1 and 3](https://www.eia.gov/petroleum/refinerycapacity/index.php); [EIA, “Top 10 U.S. refineries,” rows 4–6](https://www.eia.gov/energyexplained/oil-and-petroleum-products/refining-crude-oil-refinery-rankings.php).

Entry into upstream or refining requires very large sunk capital, permits, technical capability, and resource rights, but established rivals already possess these. Substitution threats include EVs, fuel efficiency, renewables, alternative materials, recycling mandates, and changes in climate and trade policy.

### Customers, suppliers, and partners

The filing identifies no firm-wide customer concentration, and contract assets and liabilities are insignificant. The best-supported conclusion is therefore **no disclosed material dependence on a single customer**, not proof that no material customer exists. Commodity customers have substantial bargaining power because liquid alternatives and market-index pricing are available. Specialty customers may value qualifications and performance, but the company does not disclose switching costs or retention sufficient to classify this as lock-in.

Suppliers include crude and feedstock markets, oilfield-service firms, drilling rigs, shipyards, equipment vendors, pipeline and terminal operators, host governments, and joint-venture partners. ExxonMobil states that products traded between segments can generally be bought or sold in liquid worldwide markets, limiting supplier captivity. [S: 2025 10-K, market risks, p. 63](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

At December 2025, take-or-pay and unconditional purchase obligations totaled **$54.1 billion**, with $6.3 billion and $6.2 billion expected in 2026 and 2027. These relate principally to pipeline, manufacturing-supply, and terminal agreements; related commodity purchases are ordinarily offset by product sales, but the fixed commitments can matter during operational disruption. [S: 2025 10-K, contractual obligations, pp. 59–60](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

Joint ventures and host governments are important. ExxonMobil operates and owns 45% of Stabroek; Chevron owns 30% following its Hess acquisition, and CNOOC owns 25%. [S: ExxonMobil Guyana, “Daily oil production hits 900,000 barrels,” ownership paragraph](https://corporate.exxonmobil.com/locations/guyana/news-releases/11122025-daily-oil-production-hits-900000-barrels-in-guyanas-stabroek-block). Dependence on governments and partners is project-specific rather than a disclosed single firm-wide dependency.

### Unit economics and capital intensity

These calculations divide reported attributable segment earnings by physical units. They are not contribution margins and include affiliate earnings, tax, and integrated transfer effects.

| Unit measure | 2024 [D] | 2025 [D] | Reading |
|---|---:|---:|---|
| Upstream earnings per produced boe | $16.01 | $12.35 | Lower realizations outweighed volume growth in 2025 |
| Energy Products earnings per barrel sold | $2.03 | $3.64 | Refining economics improved from weak 2024 levels |
| Chemical earnings per tonne sold | $132.89 | $37.55 | Severe cyclical margin compression |
| Specialty earnings per tonne sold | $398.12 | $366.71 | More stable, but not immune to mix/margin changes |

Production and sales inputs are from the [2025 10-K, operating results, pp. 44–57](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

Reported 2025 segment earnings divided by average reported segment assets were 7.40% Upstream, 9.55% Energy Products, 2.27% Chemical Products, and 26.09% Specialty Products. These are not ROIC: assets exclude some corporate capital, tax and financing treatment differs, and asset carrying values reflect impairments and acquisitions. They nevertheless show where reported asset productivity was concentrated.

### Management and capital allocation

Darren Woods has been CEO and chair since January 2017. Neil Hansen became CFO on February 1, 2026 after operating and services roles. Dan Ammann has led Upstream since February 2025 and previously led Low Carbon Solutions. [S: 2025 10-K, “Executive Officers,” pp. 22–23](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

From 2020 through 2025, ExxonMobil paid **$93.604 billion of common dividends** and used **$73.365 billion to acquire common stock [D]**. Repurchases were minimal in 2020–2021 and then rose to $15.155 billion in 2022, $17.748 billion in 2023, $19.629 billion in 2024, and $20.273 billion in 2025. An additional $15.110 billion was spent in 9M 2026. [S: annual and interim cash-flow statements].

Major acquisitions were:

- **Pioneer, May 2024:** 545 million ExxonMobil shares valued at $63 billion plus $5 billion assumed debt. The acquisition added 2.3 billion boe of proved reserves. Pioneer contributed $17.008 billion revenue and $1.710 billion attributable net income from May through December 2024. [S: 2025 10-K, Note 20, pp. 112–113 and reserve reconciliation pp. 114–122](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).
- **Denbury, November 2023:** 46 million shares valued at $4.8 billion, providing an existing CO₂ network and storage-development platform. [S: 2025 10-K, Note 17, p. 110](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

The company currently claims $4 billion of annual Pioneer synergies, twice the original deal estimate, but the figure is a management estimate rather than independently established realized earnings. It belongs in later execution analysis, not the baseline. [S: ExxonMobil 2030 Plan, Upstream section and footnote 3](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation).

Divestment proceeds were $4.1 billion in 2023, $5.0 billion in 2024, $3.2 billion in 2025, and $1.5 billion through September 2026, with after-tax gains of approximately $0.6 billion, $1.0 billion, $1.1 billion, and $0.8 billion. [S: 2025 10-K, Note 19, p. 112; Q3 10-Q, Note 8, p. 19](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

The record shows willingness to return cash and upgrade the portfolio, but the 9.3% 2025 ROCE and Chemical Products’ 2.7% reported segment ROCE show that large scale has not consistently produced high returns across the cycle. [S: 2025 10-K, Business Profile and ROCE tables, pp. 29–35](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

### Incentives and culture

More than 70% of executive direct compensation is delivered in restricted equity with five- and ten-year vesting. The annual bonus formula moderates commodity earnings changes through a two-thirds adjustment, while the board also evaluates safety, ROCE, cash flow from asset sales, TSR, spills, and emissions intensity. The long vesting is aligned with the duration of projects, but the program retains substantial board judgment and still uses cyclically affected earnings.

Woods’ 2025 direct compensation was $32.037 million versus $33.238 million in 2024; realized pay was $18.997 million. [S: ExxonMobil 2026 proxy, “Executive Compensation,” pp. 46–65 and pay-versus-performance table](https://www.sec.gov/Archives/edgar/data/34088/000119312526147614/d16317ddef14a.htm).

Practitioner discussions repeatedly allege forced ranking, subjective evaluation, and retention risk. Examples include [r/oilandgasworkers, “How do cultures at other O&G companies compare to ExxonMobil?”](https://www.reddit.com/r/oilandgasworkers/comments/1mt5zss) and [r/ChemicalEngineering, “Product Solutions at Exxon?”](https://www.reddit.com/r/ChemicalEngineering/comments/1ukxilk/product_solutions_at_exxon/). These are anonymous and unverifiable. The proxy confirms differentiated individual-performance compensation and long retention periods, but it neither confirms nor refutes the alleged fixed low-performer quota. The allegations are therefore a lead on execution and employee retention, not a sourced operating fact.

### Governance and ownership

The CEO is also board chair. Twelve of thirteen directors are classified as independent; all principal committees are independent; and the lead independent director has agenda, succession, and shareholder-engagement responsibilities. [S: 2026 proxy, board governance summary and lead-director discussion, pp. 10–35 and 117–118](https://www.sec.gov/Archives/edgar/data/34088/000119312526147614/d16317ddef14a.htm).

The Texas reorganization preserved the economic ownership but changed the governing law. The proxy states that some Texas-law effects may have anti-takeover implications. This is a governance consideration, not a change in operating assets. [S: 2026 proxy, redomiciliation proposal, pp. 78–114](https://www.sec.gov/Archives/edgar/data/34088/000119312526147614/d16317ddef14a.htm).

The proxy reported Vanguard at 10.4%, BlackRock at 6.5%, and State Street at 5.1%. These figures are not fully current: Vanguard subsequently reorganized reporting, BlackRock’s underlying filing was from 2023, and State Street’s was from 2025. Directors and executive officers owned 1,315,797 shares, approximately 0.03%, at February 28, 2026; Woods directly owned 374,437 shares and had no exercisable options. [S: 2026 proxy, “Certain Beneficial Owners” and “Director and Executive Officer Stock Ownership,” pp. 37–38](https://www.sec.gov/Archives/edgar/data/34088/000119312526147614/d16317ddef14a.htm).

Several executives’ relatives worked for ExxonMobil and earned $120,000–$500,000 in 2025; the committee reported compensation comparable with similar positions and no material reportable related-party transaction. [S: 2026 proxy, “Related Person Transactions,” pp. 38–40](https://www.sec.gov/Archives/edgar/data/34088/000119312526147614/d16317ddef14a.htm).

PwC issued unqualified financial-statement and internal-control opinions for 2025. The sole critical audit matter was the effect of estimated proved developed reserves on Upstream PP&E and unit-of-production depreciation. PwC has served as auditor since 1934; that tenure is a governance judgment to monitor, not evidence of a reporting failure. [S: 2025 10-K, auditor report, pp. 69–70](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

### Litigation and regulation

The latest 10-Q aggregates climate-related cases brought by governments and other entities. Management considers the likelihood of a material adverse aggregate outcome remote, but that is management’s legal judgment; the filing provides no loss range. Non-debt guarantees totaled **$7.107 billion**, of which $1.451 billion related to equity-company obligations and $5.656 billion to other third parties. [S: Q3 10-Q, Note 7, pp. 18–19](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

California’s attorney general sued ExxonMobil in September 2024 alleging deceptive plastics-recycling marketing and seeks abatement, disgorgement, and civil penalties. The allegations are disputed and no reliably measurable exposure is disclosed. [S: California DOJ, “Attorney General Bonta Sues ExxonMobil,” complaint summary and requested relief](https://www.oag.ca.gov/news/press-releases/attorney-general-bonta-sues-exxonmobil-deceiving-public-recyclability-plastic).

In Guyana, the government has disputed approximately **$214.4 million** of pre-2018 costs submitted for recovery. This is small relative to ExxonMobil but relevant to the durability and political legitimacy of Stabroek’s contract terms. [S: Guyana Revenue Authority, “Cost Oil Audit—1999 to 2017”](https://gra.gov.gy/cost-oil-audit-1999-to-2017/); [Guyana Petroleum Management Programme, March 2025 audit release](https://petroleum.gov.gy/article/media-release-first-and-second-audit/).

Other current regulatory evidence:

- The U.S. methane Waste Emissions Charge rule was disapproved and removed from the CFR in 2025; it is not currently in force. [S: EPA, “Waste Emissions Charge,” latest announcements](https://www.epa.gov/inflation-reduction-act/waste-emissions-charge).
- EU methane MRV-equivalence obligations start January 1, 2027 for relevant contracts concluded or renewed since August 2024, with first full-year evidence due May 31, 2028. These requirements add measurement, verification, and contractual burdens to EU-facing supply chains. [S: European Commission, “Methane Regulation import requirements,” Q10 and Q25–29](https://energy.ec.europa.eu/topics/carbon-management-and-fossil-fuels/methane-emissions/methane-regulation-import-requirements_en).
- The SEC proposed complete rescission of its 2024 climate-disclosure rules in May 2026. The earlier rules remain stayed; rescission was still a proposal at the valuation date. [S: SEC, Release 2026-49](https://www.sec.gov/newsroom/press-releases/2026-49-sec-proposes-rescission-climate-related-disclosure-rules).
- EPA issued three final Class VI permits for ExxonMobil’s Rose storage project in October 2025. They permit up to 5 million tonnes annually and 53 million tonnes over a 13-year injection period, subject to operating requirements. [S: EPA, “EPA Issues Three Class VI Permits to ExxonMobil”](https://www.epa.gov/newsreleases/epa-issues-three-class-vi-permits-exxonmobil-jefferson-county-texas).

ExxonMobil spent $7.633 billion on environmental prevention and remediation in 2025—$3.053 billion capital and $4.580 billion other expenditures—and expected approximately $9 billion annually in 2026 and 2027. [S: 2025 10-K, “Environmental Matters,” pp. 61–62](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm).

## Required concluding tables

### Baseline

| Line | Latest fiscal year: 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Sales and other operating revenue | 323,905 [S] | 308,193 [S] | 243,866 [S] | **388,232 [D]** |
| Net income attributable to ExxonMobil | 28,844 [S] | 34,121 [S] | 22,343 [S] | **40,622 [D]** |
| D&A, including impairments | 25,993 [S] | 22,263 [S] | 18,278 [S] | **29,978 [D]** |
| Cash additions to PP&E | 28,358 [S] | 20,175 [S] | 20,908 [S] | **27,625 [D]** |
| Working-capital investment | 7,728 [D from cash effect (7,728)] | 1,641 [D from cash effect (1,641)] | 5,000 [D from cash effect (5,000)] | **4,369 [D]** |
| Company-reconciled cash capex | 28,997 [S] | 19,976 [S] | 21,134 [S] | **27,839 [D]** |
| Other identified reinvestment: cash capex less cash PP&E | 639 [D] | (199) [D] | 226 [D] | **214 [D]** |
| Net borrowing | 53 [D] | (8,326) [D] | (1,713) [D] | **(6,560) [D]** |
| Company-identified items, after tax | (1,265) [S] | (2,895) [S] | (510) [S] | **(3,650) [D]** |
| Raw owner cash before normalization | — | — | — | **31,832 [D]** |

Sources: [2025 10-K, pp. 33–35 and 71–75](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm); [Q3 2026 10-Q, pp. 3–7 and 22–23](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm); [Q3 earnings release, pp. 9–10](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000018/livef8k3q26991.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Stabroek resource rights and fiscal terms | Cornered resource | Access to a very large producing resource under a 2% royalty, 75% cost-recovery ceiling, and 50/50 remaining profit split; favorable terms allow more value retention than Guyana’s newer PSA model. [S] | ExxonMobil is 45% operator under an existing PSA and project production licences; four FPSOs already operated in 2025 and gross production exceeded 900kbd. The Yellowtail licence was granted for 20 years from April 1, 2022. [S] | Individual licence/PSA expiry; depletion; negotiated or legislated fiscal change; cost-recovery disallowance; expropriation; border or operational disruption. Public pressure and the $214.4m cost dispute attack the contractual benefit. | **Structural**—installed production and licences extend beyond year 10, subject to named political and legal erosion channels. Sources: [Guyana Yellowtail licence, pp. 1–4](https://nre.gov.gy/wp-content/uploads/2022/04/Yellowtail-PPL.pdf); [Guyana Parliament, Stabroek terms discussion](https://parliament.gov.gy/documents/hansards/97th_sitting_-_twelfth_parliament.pdf); [ExxonMobil Guyana ownership and production](https://corporate.exxonmobil.com/locations/guyana/news-releases/11122025-daily-oil-production-hits-900000-barrels-in-guyanas-stabroek-block). |
| Contiguous Permian acreage and installed integrated takeaway | Cornered resource | Long-lived drilling inventory and the ability to use longer laterals, shared infrastructure, and Gulf Coast integration; the benefit sought is lower development and logistics cost per boe. Permian production reached 1.6mboe/day in 2025. [S] | Owned or leased contiguous acreage acquired through Pioneer, plus existing gathering, processing, pipeline, and downstream connections cannot be reproduced in the same locations without buying rights from incumbents. Pioneer also added 2.3bn boe of proved reserves. [S] | Resource depletion; lease expiry; adverse regulation; sustained commodity economics below development cost; service inflation; or competitors matching well productivity. | **Structural**—acreage inventory and infrastructure extend beyond year 10. The size of the claimed cost benefit still requires verification. Source: [2025 10-K, Permian discussion, pp. 44–47; acquisition and reserve notes, pp. 112–122](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm). |
| Co-located refining, chemical, lubricant, and logistics network | Cost advantage | Shared feedstocks, utilities, infrastructure, maintenance, and logistics reduce unit cost and permit molecules to be redirected toward higher-value products. [S/J: mechanism established; current benefit not separately quantified] | Approximately 80% of refining capacity is integrated with chemicals or lubricant basestocks; the plants, pipelines, ports, permits, and interconnections are already installed. Three ExxonMobil sites alone are among the six largest U.S. refineries. Reproduction requires large sunk capital and permitting. | Plant closures; loss of fuel/chemical demand; environmental or product regulation; operational unreliability; or rival construction/retrofit that matches the network. | **Structural**. Sources: [ExxonMobil, “A look inside Downstream,” manufacturing section](https://corporate.exxonmobil.com/who-we-are/our-global-organization/business-divisions/downstream/a-look-inside-downstream); [EIA refinery rankings](https://www.eia.gov/energyexplained/oil-and-petroleum-products/refining-crude-oil-refinery-rankings.php); [2025 10-K, Product Solutions assets and integration, Item 2](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm). |
| Denbury CO₂ pipeline, storage rights, contracts, and permits | Distribution and ecosystem control | Existing transport can aggregate industrial emitters and route CO₂ to storage at lower incremental network cost; ExxonMobil reports about 9m tonnes/year of third-party contracts. The storage benefit remains partly prospective. [S/J] | More than 1,300 miles of existing CO₂ pipelines, associated rights-of-way and operating knowledge, contracted customer volumes, and three final Rose Class VI permits. Rivals need pipelines, emitter connections, pore-space rights, and permits. | Contract expiry or counterparty failure; loss/change of 45Q or other policy; permit loss; leakage or integrity failure; competing pipelines; or failure of emitter/storage markets to form. | **Outcome-dependent**—the physical barrier exists now, but material storage economics require policy support and customer investment. Sources: [Denbury 2022 10-K, “CO₂ Pipelines”](https://www.sec.gov/Archives/edgar/data/945764/000094576423000028/den-20221231.htm); [EPA Rose permits](https://www.epa.gov/newsreleases/epa-issues-three-class-vi-permits-exxonmobil-jefferson-county-texas); [ExxonMobil 2030 Plan, Low Carbon Solutions section](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation). |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Aggregate production, revenue, market share, refinery count, or installed capacity | Result mistaken for cause. Size alone does not stop NOCs, majors, refiners, or chemical competitors. | Nowhere unless tied to a specific cost, resource, or distribution mechanism; operating scale informs cyclicality and risk. |
| Financial strength, liquidity, and diversification | Cushion or diversification. Other supermajors can access debt and equity markets, and the evidence does not establish a funding cost unavailable to peers. | Funding risk, minimum cash, debt capacity, and resilience. |
| Mobil 1 and other brands | Brand claim without disclosed price premium, retention, or preference measurement sufficient to establish customer captivity. | Product mix and margin evidence if future disclosures establish a premium. |
| “High-value products” | Product merit and management classification; competitors can formulate competing lubricants, resins, and chemicals. | Segment margins, product-mix assumptions, and execution evidence. |
| Proprietary lightweight proppant, cube development, AI, and recovery technology | Contingent/unproven at firm-value scale. The company reports early recovery gains but provides no issued-patent scope, independent benchmark, or sustained peer gap. | Permian execution and outcome probability; not terminal economics until demonstrated. |
| $4bn Pioneer synergy estimate and structural cost-savings claims | Capability claim or reported result, not a barrier. Savings can be copied, reversed by inflation, or offset by execution costs. | Normalized margins only after realized and reconciled to filed costs. |
| Management, talent, operating culture, and trading/optimization | Capability claim without a protected result rivals cannot match; outside employee commentary raises contrary retention evidence. | Execution risk and outcome probability. |
| Dividend history and buybacks | Capital-allocation result, not customer or competitive captivity. | Share count, balance-sheet policy, and management evaluation. |
| Commodity demand growth, LNG demand, and unmet lower-emission demand | Market opportunity that also attracts competitors. | Industry/outcome assumptions in the weigh stage. |
| Hydrogen, lithium, Proxxima, carbon materials, advanced recycling, and low-carbon data centres | Contingent or unproven; most require further investment, permits, technology progress, and market/policy formation. | Outcome definitions and probabilities. Advanced recycling also carries California litigation risk. |
| Generic short-term customer relationships | No switching cost: most sales use prevailing market prices, payment near 30 days, and insignificant contract assets/liabilities. | Revenue cyclicality and customer bargaining power. |
| Global partners, grants, commodity inputs, and capital markets | Support rivals can obtain. | Funding, project execution, counterparty, and supply risk. |
| First-mover status in Guyana or CCS | Head start by itself. The moat arises only from the contracted resource rights, installed FPSOs, pipelines, permits, and customer contracts listed above. | Outcome probability where the supporting rights or infrastructure are absent. |
| Operating reliability, product quality, and safety record | Product merit unless demonstrated as an enduring price, cost, or retention advantage. | Utilization, costs, regulatory exposure, and execution risk. |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Are Pioneer’s claimed $4bn annual synergies and Permian recovery gains realized, incremental, and durable? | Production reached 1.6mboe/day in 2025; company estimates doubled synergies and early lightweight-proppant gains. The 2025 Upstream reported return was 7.4% of average segment assets and corporate ROCE was 9.3%. [2025 10-K, pp. 29–47](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm); [2030 Plan, Upstream](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation). | Filed heritage-versus-Pioneer unit costs, well-level recovery and decline data, maintenance capex, realized synergy reconciliation, and returns on the $68bn acquisition basis. |
| How durable are Stabroek’s favourable fiscal terms and cost recovery? | The existing PSA uses 2% royalty, 75% cost recovery, and a 50/50 residual split; new Guyana PSAs use tougher terms. Government audit findings dispute $214.4m of costs, while OGGN and other civic critics continue to challenge tax and royalty arrangements. [Guyana Parliament](https://parliament.gov.gy/documents/hansards/97th_sitting_-_twelfth_parliament.pdf); [GRA audit statement](https://gra.gov.gy/cost-oil-audit-1999-to-2017/); outside lead: [OGGN](https://www.oggn.org/2025/03/30/oggn-urges-vp-to-exercise-his-responsibility-by-ending-practice-of-govt-paying-taxes-for-exxonmobil/). | Final resolution of cost audits, licence-by-licence terms and dates, court/arbitration outcomes, fiscal legislation, and evidence of government compliance with the existing PSA. |
| Does the integrated Product Solutions network earn a through-cycle return above its cost of capital? | Physical integration and sunk infrastructure are established, but Chemical Products earned only 2.7% reported ROCE in 2025 while Specialty earned 35.4%; Energy Products was 7.0%. [2025 10-K, Business Profile, pp. 29–30](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm). | Through-cycle site-level cash margins and capital employed, peer-adjusted utilization/yields, maintenance capex, and evidence that co-location creates a persistent cost gap. |
| Can the CO₂ network produce attractive returns without unstable subsidy dependence? | The pipeline and three Rose permits exist, and approximately 9m tonnes/year are contracted; the company itself says investment depends on permits and supportive policy. [EPA permits](https://www.epa.gov/newsreleases/epa-issues-three-class-vi-permits-exxonmobil-jefferson-county-texas); [2030 Plan, footnotes 6–9](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation). | Contract prices, duration, credit quality and termination terms; project capex/opex; actual injection volumes; 45Q eligibility; storage liabilities; and returns excluding subsidies. |
| What are the nature, cash timing, and recurrence of the 2026 financial reserves and Middle East losses? | 9M 2026 “other” identified items included $1.570bn financial reserves and $0.921bn Middle East effects; Middle East disruption also reduced Upstream earnings through volume. [Q3 earnings release, pp. 9–10](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000018/livef8k3q26991.htm); [Q3 10-Q, Upstream drivers, pp. 25–27](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm). | Note-level identification of the reserves, settlement schedules, recoveries/insurance, operating restoration, and later reversals or cash payments. |
| How large can climate, plastics, methane, and environmental liabilities become? | Management calls aggregate climate-case materiality remote but supplies no range. California seeks abatement, disgorgement, and penalties; EU methane verification begins in 2027. [Q3 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm); [California DOJ](https://www.oag.ca.gov/news/press-releases/attorney-general-bonta-sues-exxonmobil-deceiving-public-recyclability-plastic); [European Commission methane guidance](https://energy.ec.europa.eu/topics/carbon-management-and-fossil-fuels/methane-emissions/methane-regulation-import-requirements_en). | Court rulings, settlements, recognized reserves, statutory penalty formulas, remediation orders, and asset-level compliance cost. |
| Is the employee ranking system impairing retention and execution? | Anonymous practitioner accounts describe forced ranking and low morale; company filings confirm performance differentiation but do not disclose forced quotas, regretted attrition, or critical-role turnover. [2026 proxy, talent and pay sections](https://www.sec.gov/Archives/edgar/data/34088/000119312526147614/d16317ddef14a.htm); outside leads: [oil-and-gas worker discussion](https://www.reddit.com/r/oilandgasworkers/comments/1mt5zss), [chemical-engineering discussion](https://www.reddit.com/r/ChemicalEngineering/comments/1ukxilk/product_solutions_at_exxon/). | Audited attrition, engagement, critical-skill vacancy, safety/maintenance, and project-delay data compared with peers. |