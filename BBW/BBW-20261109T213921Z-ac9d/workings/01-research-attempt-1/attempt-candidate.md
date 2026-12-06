# Build-A-Bear Workshop, Inc. (NYSE: BBW) — Research stage

## Research conclusion

Build-A-Bear is a profitable, debt-free experiential specialty retailer whose economics come primarily from company-operated stores, with smaller but more capital-light wholesale, licensing, and franchise operations. The important present contradiction is that fiscal 2025 produced record revenue and sustained margins, while the first half of fiscal 2026 showed weaker existing-store sales, a 21.2% fall in e-commerce demand, greater promotion, and occupancy deleverage. New locations and wholesale volume partly offset that weakness, but the company does not disclose enough cohort or unit-level data to determine whether expansion returns exceed the erosion in mature channels.

No structural competitive advantage is established to the standard required here. The company has issued patents expiring in 2032–2033, but their contribution to present economics is undisclosed. Build-A-Bear’s brand, ritual, destination experience, installed store base, licensed products, and partner network may have strategic value, but there is no measured retention, price elasticity, exclusive distribution, or store-level return evidence sufficient to classify them as moats. Later valuation stages therefore should not assume superior terminal returns merely from historical margins or store growth.

**Correction:** a preliminary working note incorrectly reported TTM working-capital investment as $6.620 million. Direct summation of all seven cash-flow components gives **$10.620 million**. Reported TTM owner cash flow is consequently **$21.678 million**, not $25.678 million. The reproducible calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261109T213921Z-ac9d/workings/01-research-baseline.ps1).

Throughout this report:

- **Sourced fact** means directly reported by the company, regulator, or another identified primary source.
- **Derived** means arithmetic reproduced in the PowerShell script.
- **Judgment** means an analytical conclusion rather than a reported fact.
- Monetary amounts are USD millions unless otherwise noted.

## Valuation date and security

**Valuation date:** November 9, 2026, obtained from PowerShell `Get-Date`; local timestamp was `2026-11-09T15:57:53-06:00`. **Sourced fact.**

**Security:** Build-A-Bear Workshop, Inc., a Delaware corporation; common stock, $0.01 par value; ticker **BBW**; listed on the **New York Stock Exchange**. There is one traded common class, so the later per-share valuation is tied to that common stock. The company has 15 million authorized preferred shares but none issued. ([P1], cover and balance sheet.) **Sourced fact.**

## Filing review and sources

The review covered the latest Form 10-Q and the five most recent filed annual reports—fiscal 2021 through fiscal 2025—plus fiscal 2020 comparative data to capture the pandemic stress period. The 2025 Form 10-K/A only corrected incorporation by reference and did not change the financial statements.

### Primary and official sources

All sources below were retrieved November 9, 2026 at approximately 15:58 CST.

- **P1 — SEC, Build-A-Bear Workshop, Inc., [Form 10-Q for the 26 weeks ended August 1, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm)**, cover; Item 1, pp. 4–16; Item 2, pp. 17–26. Latest security, financial statements, revenue policies, segments, shares, tariff refund, liquidity, stores, and contingencies.
- **P2 — SEC, Build-A-Bear Workshop, Inc., [fiscal 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm)**, Items 1, 1A, 7, 8; consolidated statements, pp. 44–47; Notes 2–15. Fiscal years 2023–2025, business, competition, sourcing, accounting, leases, credit facility, and audit reports.
- **P3 — SEC, Build-A-Bear Workshop, Inc., [fiscal 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774925012234/bbw20241216_10k.htm)**, Items 7–8; Notes 4–6 and 15. Fiscal 2022–2024 comparisons and impairments.
- **P4 — SEC, Build-A-Bear Workshop, Inc., [fiscal 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774924012440/bbw20240123_10k.htm)**, Items 7–8; Notes 2, 6, and 10. Fiscal 2023 film impairment, litigation, and financial history.
- **P5 — SEC, Build-A-Bear Workshop, Inc., [fiscal 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774923010169/bbw20221214_10k.htm)**, Items 7–8; cash-flow statement and Notes 6, 9, and 10. Fiscal 2021–2022 financial history and capital allocation.
- **P6 — SEC, Build-A-Bear Workshop, Inc., [fiscal 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774922008972/bbw20220129_10k.htm)**, Items 7–8; Notes 2, 6, and 8. Fiscal 2020–2021 pandemic effects, grants, impairments, and tax items.
- **P7 — Build-A-Bear Workshop, [Fiscal Second Quarter 2026 Results and Outlook](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-reports-fiscal-second-quarter-2026-results)**, “Second Quarter,” “First Half,” and “2026 Outlook.”
- **P8 — SEC, Build-A-Bear Workshop, [March 10, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926007825/bbw20260311c_8k.htm)**, Item 5.02. CEO succession and compensation.
- **P9 — SEC, Build-A-Bear Workshop, [August 26, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/bbw20260826_8k.htm)**, Item 5.02. Chief Growth Officer termination and severance.
- **P10 — SEC, Build-A-Bear Workshop, [2026 definitive proxy](https://www.sec.gov/Archives/edgar/data/1113809/000143774926013976/bbw20260427_def14a.htm)**, “Security Ownership,” “Board Independence,” “Related Persons,” and “Executive Compensation.”
- **P11 — SEC ownership filings:** [Pacifica Capital, October 1, 2026 Schedule 13G](https://www.sec.gov/Archives/edgar/data/1486713/000110465926113252/primary_doc.xml), Item 4; [Paradigm Capital, June 30, 2026 Schedule 13G](https://www.sec.gov/Archives/edgar/data/1113809/000103779226000012/xslSCHEDULE_13G_X02/primary_doc.xml), Item 4; [T. Rowe Price, June 30, 2026 Schedule 13G](https://www.sec.gov/Archives/edgar/data/80255/000008025526000542/xslSCHEDULE_13G_X02/primary_doc.xml), Item 4.
- **P12 — Competitor filings:** Mattel, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/63276/000162828026010716/mat-20251231.htm), consolidated income statement and MD&A; Hasbro, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/46080/000004608026000011/has-20251228.htm), Consumer Products segment; Pop Mart, [2025 annual report](https://prod-out-res.popmart.com/cms/ANNUAL_REPORT_2025_bd4e173872.pdf), pp. 6 and 218.
- **P13 — U.S. Consumer Product Safety Commission, [Toy Safety Business Guidance](https://www.cpsc.gov/Business--Manufacturing/Business-Education/Toy-Safety?language=en)**, “Certification” and “Previous Versions.”
- **P14 — Federal Trade Commission, [COPPA Final Rule Amendments](https://www.ftc.gov/legal-library/browse/federal-register-notices/16-cfr-part-312-coppa-final-rule-amendments)** and [FTC summary](https://www.ftc.gov/news-events/news/press-releases/2025/01/ftc-finalizes-changes-childrens-privacy-rule-limiting-companies-ability-monetize-kids-data).
- **P15 — EUR-Lex, [Regulation (EU) 2025/2509 on toy safety](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32025R2509)**, Articles 19–25 and application provisions.

### Outside views used only as leads

These sources did not determine assumptions, outcomes, or probabilities.

- **O1 — Associated Press, [“Build-A-Bear continues to rack up market gains, despite tariffs and teetering mall traffic”](https://apnews.com/article/fb43ee7ffa62cb0c44da2e073100d922)**, September 23, 2025; retrieved November 9, 2026 at 15:58 CST. Practitioner view that the experience makes the store a destination and may support pricing.
- **O2 — Argus Research, [Build-A-Bear equity research report](https://www.argusresearch.com/PDFDownloader3.aspx?id=MDAwMDAxMTg3Nw%3D%3DaAB0AHQAcAA6AC8ALwByAGUAcwBvAHUAcgBjAGUAcwAuAGEAcgB1AHMAcgBlAHMAZQBhAHIAYwBoAC4AYwBvAG0ALwByAGUAcABvAHIAdABzAC8AMAAwAC8AMAAwAC8AMAA4ADMALwAxADUALwAwADAALQA5ADcAOQA5AEEAQQBDADYALQAyADAAMwAwAC0ANAAzADUANwAtADgAQwAwAEYALQA2AEEAMABDADgANQA4AEEARQA4ADMAQgAuAHAAZABmAA%3D%3D)**, January 2026; retrieved November 9, 2026 at 15:58 CST. Its expectation of a sixth record-revenue year is contradicted by the company’s subsequently reduced $500–$525 million fiscal 2026 guidance, below fiscal 2025’s $529.8 million.
- **O3 — Indeed, [Build-A-Bear employee reviews](https://www.indeed.com/cmp/Build--a--bear-Workshop/reviews)**, updated through September 2026; retrieved November 9, 2026 at 15:58 CST. Self-selected reviews rate pay and benefits below culture and repeatedly mention low pay and management variability.
- **O4 — Customer/community evidence:** [Trustpilot reviews](https://www.trustpilot.com/review/www.buildabear.com), and Reddit discussions on [stockouts](https://www.reddit.com/r/buildabear/comments/1vn25p2/please_stop_yelling_at_us/) and [product quality](https://www.reddit.com/r/buildabear/comments/1wiu7lf/has_babs_quality_deteriorated_or_am_i_just_unlucky/); retrieved November 9, 2026 at 15:58 CST. These are anecdotes, not representative samples.
- **O5 — Circana, [2025 U.S. toy-industry review](https://www.circana.com/post/u-s-toy-industry-returns-to-growth-in-2025-circana-reports)**; retrieved November 9, 2026 at 15:58 CST. It reports overall U.S. toy growth but identifies plush among weaker categories.

## Baseline financial inputs

### TTM construction and recheck

The TTM period is fiscal 2025 plus the 26 weeks ended August 1, 2026, less the 26 weeks ended August 2, 2025. Inputs come from P1 and P2.

Each line was independently rechecked as `(latest fiscal year − prior YTD) + current YTD`.

- Revenue: `529.832 + 240.561 − 252.642 = 517.751`. **Derived.**
- Gross profit: `295.629 + 142.361 − 144.498 = 293.492`. **Derived.**
- Pretax income: `67.227 + 35.511 − 34.949 = 67.789`. **Derived.**
- Net income: `52.203 + 27.059 − 27.686 = 51.576`. **Derived.**
- D&A: `14.952 + 8.114 − 7.368 = 15.698`. **Derived.**
- Capex: `25.545 + 15.421 − 6.328 = 34.638`. **Derived.**
- SBC: `2.930 − 0.189 − 1.172 = 1.569`. The negative current-YTD expense is reported; the filing does not isolate its cause. **Derived from sourced facts.**

### Working-capital investment

Working-capital investment reverses the sign of cash-flow-statement asset and liability changes. It includes inventory, receivables, prepaids, accounts payable and accrued expenses, operating-lease timing, gift cards/customer deposits, and deferred revenue.

| Component | FY2025 investment | Current YTD investment | Prior YTD investment | TTM investment |
|---|---:|---:|---:|---:|
| Inventory | 11.317 | (0.881) | 11.240 | (0.804) |
| Receivables | 5.433 | (5.066) | (2.928) | 3.295 |
| Prepaids/other assets | (3.340) | 1.730 | (2.950) | 1.340 |
| Payables/accrued expenses | (8.021) | 9.813 | (3.657) | 5.449 |
| Operating leases | 0.698 | 0.399 | 0.481 | 0.616 |
| Gift cards/customer deposits | 0.586 | 1.482 | 1.513 | 0.555 |
| Deferred revenue | (1.147) | 1.399 | 0.083 | 0.169 |
| **Total** | **5.526** | **8.876** | **3.782** | **10.620** |

All rows are **derived** from P1, cash-flow statement, pp. 5–6, and P2, cash-flow statement, p. 47.

### Owner cash flow

The policy bridge is:

`normalized net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

Reported, not normalized:

`51.576 + 15.698 − 34.638 − 10.620 − 0.338 + 0 = 21.678`.

- The $0.338 million is TTM film-cost investment: `0.272 + 0.066 − 0`. **Derived.**
- Net borrowing is zero because there was no financial debt borrowing or repayment. **Sourced fact.**
- SBC of $1.569 million is already expensed in net income and is **not added back**.
- Reported TTM owner cash flow is therefore **$21.678 million**. **Derived.**
- For comparison only, TTM CFO was `65.052 + 26.146 − 32.017 = 59.181`; CFO less capex was $24.543 million. That shortcut is not used because it incorporates SBC and other noncash adjustments inconsistently with the required bridge. **Derived.**

### Historical ratios

Fiscal 2023 contained 53 weeks; all other periods shown contained 52. Fiscal 2020 is included to show a full stress episode. Ratios are derived from P2–P6.

| Fiscal year | Gross margin | Pretax margin | Net margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2020 | 38.15% | (7.91%) | (9.00%) | 1.98% | 5.21% | (3.92%) | 0.60% |
| 2021 | 52.96% | 12.32% | 11.49% | 1.98% | 2.98% | 6.39% | 0.64% |
| 2022 | 52.54% | 13.23% | 10.25% | 2.91% | 2.67% | 3.43% | 0.55% |
| 2023 | 54.39% | 13.64% | 10.86% | 3.76% | 2.81% | 0.17% | 0.43% |
| 2024 | 54.90% | 13.53% | 10.43% | 3.89% | 2.98% | 4.77% | 0.44% |
| 2025 | 55.80% | 12.69% | 9.85% | 4.82% | 2.82% | 1.04% | 0.55% |
| TTM | 56.69% | 13.09% | 9.96% | 6.69% | 3.03% | 2.05% | 0.30% |

The TTM margins are inflated by a tariff refund discussed below. Removing only the identified $7.0 million related to prior-year costs produces a **55.33% gross margin and 11.74% pretax margin**. **Derived.**

### Current company guidance

The August 27, 2026 guidance is:

- Revenue of $500–$525 million.
- Pretax income of $60–$68 million, including approximately $13 million of IEEPA tariff refunds.
- Adjusted pretax income of $53–$61 million after removing the $7 million refund related to prior-year costs.
- Ongoing tariffs and related costs of $10–$11 million, assuming an approximately 12.5% tariff rate.
- Approximately $3 million of longer-term investments.
- Commercial revenue approximately flat with fiscal 2025.
- Capex approximately $25 million; D&A approximately $17 million.
- At least 50 net new global experience locations and an approximately 24% tax rate excluding discrete items. (P7, “2026 Outlook.”) **Sourced company guidance, not an adopted forecast.**

### One-offs and normalization candidates

| Period | Item and amount | Financial-statement location | Treatment for later stages |
|---|---|---|---|
| FY2020 | $7.346 million store/ROU impairment: approximately $3.5 million fixed assets and $3.8 million ROU assets | Separate impairment/retail expense; P6, Item 7 and Notes 4/6 | Clear non-recurring impairment |
| FY2020 | $0.8 million payroll grant and $4.2 million UK business/restart grants | Reductions of SG&A; P6, Note 2 | Non-recurring government assistance |
| FY2020 | $3.3 million initial North American tax valuation allowance plus approximately $3.7 million additional global allowance | Income-tax expense; P6, Note 8 | Tax normalization item; do not combine mechanically with later reversal |
| FY2021 | $0.9 million payroll grant and $1.4 million UK business/restart grants | Reductions of SG&A; P6, Note 2 | Non-recurring government assistance |
| FY2021 | $7.8 million valuation-allowance reversal benefit | Income-tax expense; P6, Item 7 and Note 8 | Clear tax benefit |
| FY2022 | $0.025 million store/ROU impairment | CFO reconciliation and COGS-retail; P5, cash flow and Note 6 | Immaterial non-recurring impairment |
| FY2022–FY2023 | TCPA matter produced a $4.1 million gross legal reserve at FY2022 year-end, but the final settlement involved an insurer and the company said it would not produce significant company expense | Accrued expenses and contingencies; P5/P4 | Gross reserve is not a supported net earnings adjustment; amount of any net expense is not disclosed |
| FY2023 | $0.6 million film impairment plus immaterial store impairments | SG&A/Commercial and COGS/DTC; P4, Note 2 | Non-recurring impairment; store amount unavailable |
| FY2023 | 53rd fiscal week; fiscal 2024 comparison identifies a $9.2 million revenue effect from its absence | Revenue; P2/P3, MD&A revenue bridge | Calendar comparability adjustment |
| FY2024 | $0.3 million film charge following an impairment test; filing labels it film amortization; two-store and ROU impairments were “immaterial” without amounts | SG&A/Commercial and COGS/DTC; P3, Notes 2, 4, 6 | $0.3 million identified; store amount unavailable |
| FY2024 | $0.290 million loss on asset disposals | CFO reconciliation; P2 | Non-recurring but immaterial |
| FY2025 | $1.8 million foreign-exchange gain in SG&A | P2, Note 2 | Volatile rather than necessarily non-recurring; later normalization should test it |
| FY2025 | $0.908 million prior-period tax adjustment benefit | Income-tax rate reconciliation; P2, Note 8 | Discrete tax item |
| FY2025 | No store or lease impairments; $0.001 million disposal gain | P2, Notes 4/6 and cash flow | No material impairment normalization |
| TTM | Approximately $13.2 million IEEPA tariff-refund entitlement; $10.4 million initially recorded in retail COGS, including $7.0 million relating to prior fiscal-year costs, with $2.8 million reducing inventory and recognized as that inventory sold | P1, Note 2 and MD&A “Tariffs” | Remove at least the $7.0 million prior-year portion from current pretax economics; exact after-tax amount is not separately filed |
| H1 FY2026 | Negative $0.189 million SBC expense versus positive $1.172 million in the prior YTD | SG&A/CFO reconciliation; P1, Notes 6 and cash flow | Unusual; cause not separately disclosed. Do not add SBC back |
| Post-TTM | Chief Growth Officer cash severance of $0.5015 million, benefits payment of $0.031724 million, and a performance-dependent prorated bonus | P9, Item 5.02 | Not in the August 1 TTM; future-period expense/cash item |

The filing supplies an adjusted H1 EPS excluding the $7 million refund, but not a sufficiently precise cash-tax bridge for owner cash flow. Therefore no “normalized” TTM net income or owner cash flow is asserted here.

## Balance sheet, debt, and excess assets

As of August 1, 2026:

- Cash, cash equivalents, and restricted cash were $14.004 million: $13.601 million unrestricted and $0.403 million restricted. Cash fell from $26.755 million at fiscal year-end, driven principally by buybacks and capex timing. (P1, balance sheet and cash-flow reconciliation.) **Sourced fact.**
- Financial debt was zero. The $40 million PNC revolving facility had no borrowings, a $0.5 million letter of credit, and $39.5 million available. It matures December 31, 2030. (P1, “Liquidity”; P2, Note 9.) **Sourced fact.**
- Operating-lease liabilities were $125.511 million, comprising $28.138 million current and $97.373 million long-term. Undiscounted payments were $15.887 million in the remainder of 2026, $33.912 million in 2027, $26.510 million in 2028, $20.987 million in 2029, $16.540 million in 2030, and $43.184 million thereafter. These are operating obligations reflected in occupancy economics, not financial debt to add again to the owner-cash-flow valuation. (P1, Note 3.) **Sourced fact and classification judgment.**
- Purchase obligations were $126.8 million, including $28.4 million within 12 months. (P1, “Liquidity.”) **Sourced fact.**

**Minimum operating cash:** $15 million. **Judgment.** This is slightly above the latest $13.601 million unrestricted trough, but well below recent fiscal year-end balances of $26–$44 million. It reflects a roughly $500 million seasonal retailer with more than $80 million of inventory, material purchase commitments, and substantial short-term leases. The revolver provides liquidity but is not an excess asset.

**Excess cash:** zero. **Derived from judgment.** The latest unrestricted cash is $1.399 million below the stated operating minimum. Restricted cash is excluded. The filing does not identify foreign cash as legally trapped; because no excess cash is recognized, no foreign cash is separately valued.

## Diluted shares

The best-supported point-in-time diluted count is:

`12.319335 million shares outstanding on September 8, 2026 + 0.011154 million quarterly incremental dilutive shares = 12.330489 million`.

This uses the latest cover-page count after post-quarter repurchases and the latest quarter’s treasury-stock-method dilution. **Derived from P1.**

There were no outstanding options. The quarter excluded 0.162065 million awards as anti-dilutive; including all of those as a conservative sensitivity produces **12.492554 million shares**. Time- and performance-based restricted-stock tables should not simply be added again without confirming whether the shares are already issued or represented in the dilution calculation. (P1, Notes 6, 8, and 9.)

Shares outstanding declined from 16.146028 million on January 22, 2022 to 12.319335 million on September 8, 2026, a **23.70% reduction**. **Derived.**

## Company investigation

### Business model and revenue mechanics

The customer chooses a plush “skin,” which is stuffed, dressed, accessorized, named, and given a Heart Ceremony. Revenue comes from three segments:

1. **Direct-to-consumer:** company stores, temporary formats, and owned e-commerce sites. This represented 92% of second-quarter revenue. Store revenue is recognized when merchandise transfers; e-commerce revenue generally on delivery. Personalized products have historically produced returns below 0.5%. (P1, Note 2.)  
2. **Commercial:** wholesale merchandise, fixtures and supplies, outbound licensing, and entertainment. Wholesale revenue is generally recognized on shipment. Sales-based licensing royalties are recognized as licensee sales occur; guaranteed minimums are recognized over the contract period. (P1, Note 2 and Note 11.)  
3. **International franchising:** development fees, royalties, product and fixture sales, and continuing support. Development fees are deferred over the initial franchise term, including renewal periods deemed reasonably certain; exact fee rates, contract durations, and renewal economics are not disclosed. (P1, Note 2.)

At August 1, 2026, the company had 674 global locations:

- 379 company-operated locations—337 in North America and 42 in the UK/Ireland.
- 177 partner-operated locations.
- 118 franchise locations under seven master agreements covering 12 countries. (P1, MD&A “Stores.”)

The partner model shifts workshop buildout, real estate, labor, and inventory ownership to the partner, which buys inventory wholesale from Build-A-Bear. Named relationships include Carnival, Great Wolf Lodge, Landry’s, and Girl Scouts of the USA. Thirteen partner locations opened and 14 closed in H1, leaving one fewer than fiscal year-end despite 20 more than the prior-year quarter. (P1, MD&A “Partner-Operated Locations.”)

The main owner-cash-flow drivers are therefore:

- traffic and transactions at existing stores;
- price, mix, accessory attachment, and promotional intensity;
- location openings, closures, and format mix;
- e-commerce traffic and conversion;
- commercial wholesale order size and timing;
- merchandise, freight, royalty, tariff, occupancy, and store-labor costs;
- capex per new or remodeled company location;
- inventory and commercial receivable requirements;
- the mix between capital-intensive company stores and partner/franchise formats.

### Segment economics and unit economics

| Period | Segment | Revenue | Contribution | Contribution margin |
|---|---|---:|---:|---:|
| FY2025 | DTC | 485.956 | 125.995 | 25.93% |
| FY2025 | Commercial | 38.750 | 20.589 | 53.13% |
| FY2025 | Franchise | 5.126 | 1.351 | 26.36% |
| H1 FY2026 | DTC | 220.010 | 59.843 | 27.20% |
| H1 FY2026 | Commercial | 19.034 | 10.142 | 53.28% |
| H1 FY2026 | Franchise | 1.517 | 0.133 | 8.77% |

Amounts are sourced from P1/P2; margins are **derived**. H1 DTC contribution excluding the $7 million prior-year tariff refund was $52.843 million, or **24.02%**. Corporate overhead is excluded from segment contribution.

Company stores open for the full year averaged approximately $1.2 million of annual retail revenue in fiscal 2023–2025. Fiscal 2025 net retail sales per square foot were $518 in North America and £735 in the UK, up from $492 and £729 respectively. (P2, Item 7.) These are useful productivity measures, but not unit returns.

A store-level return on invested capital cannot be established because the company does not disclose:

- initial and maintenance capital by store format;
- mature-store four-wall profit or cash flow;
- opening cohorts, payback periods, or closure rates by cohort;
- allocated inventory and working capital per store;
- partner contract duration, wholesale markup, or partner-level sales.

Consequently, outside claims that new stores earn exceptionally high cash returns remain unverified. Segment contribution is not a substitute because DTC combines stores and e-commerce, excludes corporate overhead and tax, and includes old and new locations.

### Recent operating contradiction

Fiscal 2025 revenue grew 6.7% to $529.8 million, with new and existing stores offsetting lower e-commerce. During H1 fiscal 2026:

- Revenue declined 4.8%.
- Existing-store retail sales reduced revenue by $18.450 million.
- Digital sales reduced revenue by $4.018 million.
- New stores added $7.679 million.
- Q2 gross margin fell because of occupancy deleverage and promotion.
- Commercial revenue increased 17.1% YTD but declined in Q2; management said certain wholesale opportunities were taking longer to realize.
- E-commerce demand declined 21.2% YTD. (P1, MD&A; P7.)

This evidence does not establish a future outcome, but it makes mature-channel demand and new-unit cohort economics the central unresolved operating issue.

### Industry structure and competitors

The company itself describes the industry as highly competitive with **low barriers to entry**. Direct “make your own” rivals are mostly small operators, but the economically relevant competitive set is broader:

- plush and collectibles from Ty, Jellycat, Jazwares/Squishmallows, Pop Mart, Mattel, and Hasbro;
- activity/construction toys such as Lego;
- Amazon, Target, mass merchants, and specialist toy retailers;
- parties, cinemas, restaurants, amusement parks, and other family-entertainment uses of time and discretionary spending. (P2, Item 1 “Competition” and Item 1A.)

No reliable, apples-to-apples market-share figure exists for Build-A-Bear’s experiential niche. The company says no other direct operator has equivalent national or international breadth, but it does not provide audited market-share data. That claim is therefore not used as a fact about share.

Competitor economics illustrate the breadth of substitution, not direct comparability:

| Company/segment | 2025 revenue | Reported economics | Relevance |
|---|---:|---|---|
| Build-A-Bear | $0.530bn | 55.8% gross margin; 12.7% pretax margin | Experiential specialty retail |
| Mattel | $5.348bn | 48.7% gross margin | Large global branded-toy producer |
| Hasbro Consumer Products | $2.438bn | Reported (38.7%) operating margin, distorted by $1.022bn noncash impairment | Large branded-toy/licensing competitor |
| Pop Mart | RMB37.120bn | 72.1% gross margin and 45.5% operating margin, derived | Fast-growing collectible and plush substitute |

Sources: P2 and P12. The firms have different wholesale/retail, licensing, IP, and geographic mixes, so these margins are not valuation comparables.

Outside industry evidence is mixed. Circana reported 2025 U.S. toy-industry growth but identified plush among weaker categories, while licensed products and higher price tiers performed better. That supports investigation of licensed/collector demand but does not establish Build-A-Bear’s share or future growth. (O5.)

### Customers and bargaining power

DTC sales are dispersed across consumers; no individual retail-customer concentration is disclosed. Approximately one-third of revenue is associated with birthdays or parties. Gift cards produce deferred revenue and breakage:

- about 80% are redeemed within three years;
- roughly 65% within the first year;
- fiscal 2025 breakage revenue was $6.2 million;
- a one-percentage-point change in the estimated breakage rate would have changed revenue by $1.3 million. (P1, Note 2; P2, Note 3.)

Commercial customer concentration, contract duration, minimum purchases, cancellation rights, and partner-specific revenue are not disclosed. This matters because individual wholesale programs can be large enough to make quarterly results uneven. The partner count’s H1 openings and closures also show that installed locations are not automatically captive.

Franchisees operate under master agreements, but royalty rates, renewal terms, termination economics, and concentration by master franchisee are not disclosed. The company states it expects both new agreements and terminations in the ordinary course.

Customers have low contractual switching costs: a plush purchase is usually a one-time event, loyalty points expire after 12 months without qualifying activity, and alternative plush, gifts, collectibles, and entertainment are plentiful. Repeat demand therefore depends on preference, gifting occasions, licensed launches, and the experience—not contractual lock-in.

### Suppliers, licensors, and bargaining power

Five Asian vendors supplied 75% of fiscal 2025 inventory purchases, up from 69%. China supplied 51% of received merchandise and Vietnam 44%. Vendor relationships are generally purchase-order based, with no long-term obligation to supply adequate volume or acceptable pricing; vendors can discontinue the relationship. (P2, Item 1A and Note 14.)

This creates supplier and geopolitical concentration rather than a cost moat. Build-A-Bear’s sourcing volume may provide negotiating leverage, but the company supplies no unit-cost benchmark demonstrating an advantage competitors cannot match.

Licensing relationships include Disney/Lucasfilm, Pokémon, Sanrio, BBC, NBCUniversal, Warner Bros., Paramount, Nintendo, and sports properties. Agreements are generally limited-term and terminable on specified notice. Licensors can grant rights elsewhere, and Build-A-Bear pays royalties. These relationships support demand but are not cornered resources on the disclosed evidence. (P2, Item 1.)

### Management and capital allocation

J. Christopher Hurt became CEO on June 11, 2026 following Sharon Price John’s planned retirement. He joined in 2015 and previously led retail operations, real estate, buildout, logistics, brand, merchandising, and licensing. His minimum salary is $700,000, target bonus at least 100% of salary, and the agreement initially runs three years. (P8.) Voin Todorovic has served as CFO since 2014.

The transition merits scrutiny:

- Q2 was the first reported quarter under the new CEO and fell below company expectations.
- The company lowered revenue and pretax guidance.
- On August 26, it terminated Chief Growth Officer David Henderson without cause, with at least $0.533 million in cash severance and benefits plus a prorated performance bonus. (P7/P9.)

These facts do not prove management failure, but the new CEO’s independent record is not yet observable.

Incentives are meaningfully performance-linked:

- Fiscal 2025 bonuses used revenue and EBITDA.
- CEO long-term awards were 70% performance-based and 30% time-based.
- The 2023–2025 long-term program paid only 19.5% of target because pretax-income CAGR of 2.8% missed its 7% threshold while revenue CAGR of 4.2% produced a partial payout.
- The company has ownership, clawback, anti-hedging, and anti-pledging requirements. (P10, “Executive Compensation.”)

Fiscal 2021–2025 capital allocation was:

- Capex: **$84.921 million**.
- Repurchases: **$108.031 million**.
- Dividends: **$64.844 million**.
- Cash acquisitions shown in the cash-flow statements: **zero**.

These totals are **derived** from P2–P6. The share-count reduction is tangible, but whether repurchases created value cannot be determined without comparing purchase prices with independently estimated intrinsic value; the market quote is excluded from this stage.

At August 26, 2026 the company reported $43.2 million remaining under its repurchase authorization. A $0.23 quarterly dividend was declared subsequently. Continued repurchases and dividends compete with rising capex, inventory, and the stated operating-cash requirement.

### Governance, ownership, and reporting

- There is one voting common class, one vote per share, and no controlling shareholder.
- The board expanded to eight directors when Hurt joined; six were classified as independent in the 2026 proxy. Sharon John remains a non-independent director.
- The board is classified, and the charter/bylaws contain anti-takeover provisions.
- The April 14 proxy reported current directors and officers as a group owning 4.0%; that figure predates the CEO transition and Henderson termination. (P8/P10.)
- More recent ownership filings report Pacifica at 1,261,481 shares/10.23%, Paradigm at 984,500/7.85%, and T. Rowe Price at 669,597/5.3%. Pacifica’s reported aggregate does not reconcile on its face with its separately reported sole voting and dispositive powers, so the aggregate should be used cautiously. (P11.)
- The proxy describes a related-party review policy; no reportable operating related-party transaction was identified. The CEO appointment filing specifically states no transaction over $120,000 involving Hurt.
- Ernst & Young has audited the company since 2011. It issued unqualified opinions on fiscal 2025 financial statements and internal control; management reported controls effective. The sole critical audit matter was gift-card breakage. No restatement or material weakness was disclosed. (P2, auditor reports.)

### Litigation and regulation

**Material proceedings.** The only individually described current contingency is a UK customs-duty dispute dating to 2012. After the UK Supreme Court declined further appeal, the company continued resolving amounts with HMRC. It received $0.6 million in H1 fiscal 2026 and now carries a $0.8 million gross receivable, $0.6 million reserve, and $0.2 million net receivable. Management does not expect a material adverse effect. (P1, Note 12.) **Sourced fact; management’s materiality view is not independently verified.**

The 2021 TCPA class action was settled with the plaintiff and an insurer and dismissed with prejudice in October 2023; the company said it produced no significant expense. The latest filing otherwise describes ordinary-course claims rather than another material proceeding.

An outside 2024 report described competing trade-dress claims between Jazwares and Build-A-Bear concerning Squishmallows and Skoosherz. The latest BBW filing does not identify it as a material proceeding; its present status and any exposure cannot be established from the reviewed company filings.

**Product safety.** U.S. children’s toys are subject to mandatory ASTM F963 requirements under 16 CFR Part 1250; products manufactured after April 20, 2024 must meet ASTM F963-23, with third-party testing and Children’s Product Certificates where applicable. Stuffed-toy seams and abuse testing are specifically covered. (P13.) Build-A-Bear says vendors must meet safety standards and products undergo independent testing, but it has voluntarily recalled six products in the last ten years. Vendors historically reimbursed some recall costs, although insurance and indemnities may not cover reputation or all liabilities. (P2, Item 1A.)

**European toy safety.** Regulation (EU) 2025/2509 generally applies from August 1, 2030 and will require digital product passports, strengthened documentation, and conformity information for toys. It directly affects Build-A-Bear’s European stores and imported products. (P15.)

**Children’s privacy and marketing.** The amended COPPA rule requires separate parental opt-in for certain third-party advertising disclosures and limits retention of children’s data. Build-A-Bear operates child-facing sites, loyalty, marketing, and data programs, but the reviewed filings do not disclose a material COPPA breach or quantify compliance cost. Applicability depends on the specific age targeting and data flows. (P14; P2, privacy risk factors.)

**Trade policy.** The company remains exposed to other tariffs after the IEEPA refund. Fiscal 2026 guidance assumes a 12.5% effective rate and $10–$11 million in tariff-related costs. With 95% of merchandise sourced from China and Vietnam, tariff, customs, and currency changes directly affect merchandise margin. (P1/P7.)

**Labor.** Retail performance depends on store employees delivering the ritual and upselling accessories, yet employee-review evidence repeatedly cites low pay, limited hours, and manager variability. These reviews are self-selected and cannot establish turnover, but they point to labor retention and execution questions that company disclosures do not answer. (O3.)

### Outside theses and contrary evidence

- **Bull thesis:** the partner model is capital-light and commercial contribution margins exceed 50%. Primary filings confirm both, but they do not disclose contract duration, customer concentration, partner sell-through, or cohort retention. The thesis is directionally supported but incomplete.
- **Experience/brand thesis:** AP’s practitioner commentary argues customers pay partly for entertainment, potentially supporting pricing. The filing confirms selective price increases and personalized returns below 0.5%, but Q2 promotion and occupancy deleverage show that price preference is not unlimited. (O1; P1.)
- **Record-growth thesis:** January 2026 sell-side commentary expected a sixth record-revenue year. The subsequent $500–$525 million guidance is below fiscal 2025’s $529.832 million, so that outside expectation is now contradicted by primary evidence. (O2; P7.)
- **Customer-affinity thesis:** collector communities show nostalgia, launch anticipation, and willingness to seek scarce products. The same communities and customer reviews report stockouts, order cancellations, quality complaints, and frustration with pricing. These anecdotes support investigation of both affinity and erosion but establish neither. (O4.)
- **Employee-experience thesis:** reviews often describe enjoyable customer interactions and supportive coworkers but lower satisfaction with pay and variable management. This may affect labor availability and execution; actual turnover and wage competitiveness are not disclosed. (O3.)

## Required concluding tables

### Baseline

USD millions except ratios and shares. Filing inputs are sourced facts; TTM amounts are derived.

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 529.832 | 240.561 | 252.642 | **517.751** |
| Gross profit | 295.629 | 142.361 | 144.498 | **293.492** |
| Pretax income | 67.227 | 35.511 | 34.949 | **67.789** |
| Net income | 52.203 | 27.059 | 27.686 | **51.576** |
| D&A | 14.952 | 8.114 | 7.368 | **15.698** |
| Capex | 25.545 | 15.421 | 6.328 | **34.638** |
| Working-capital investment | 5.526 | 8.876 | 3.782 | **10.620** |
| Other identified reinvestment—film | 0.272 | 0.066 | 0.000 | **0.338** |
| Net borrowing | 0.000 | 0.000 | 0.000 | **0.000** |
| SBC expense, already in net income | 2.930 | (0.189) | 1.172 | **1.569** |
| Reported owner cash flow | — | — | — | **21.678** |
| Gross margin | 55.80% | 59.18% | 57.19% | **56.69%** |
| Pretax margin | 12.69% | 14.76% | 13.83% | **13.09%** |
| Pretax margin excluding $7m prior-year tariff benefit | — | — | — | **11.74%** |
| Best-supported diluted shares | — | — | — | **12.330489m** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Issued patents | Protected IP | Prospective exclusive ability to use the covered functionality, potentially reducing direct imitation; present revenue and margin benefit is not quantified | Issued patent rights currently enforceable against covered copying | Statutory expiry in 2032–2033, earlier invalidation, successful challenge, or design-around; also economically ends if the protected functionality is not important to demand | **Time-boxed** |

No evidenced moat currently supports the core store, wholesale, or franchise economics beyond year 10. In particular, the patents’ scope and financial relevance are not disclosed, so they cannot support a superior terminal return without further evidence.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Build-A-Bear brand, Heart Ceremony, nostalgia, and trust | Brand preference is asserted and plausible, but no measured retention, price elasticity, NPS, or comparable price premium was disclosed; recent promotion and existing-store weakness are contrary evidence | Outcome evidence and demand risk until quantified |
| Personalized make-your-own experience | Product merit that competitors can imitate; company itself reports low industry entry barriers | Revenue and traffic assumptions |
| Approximately 674 locations/global footprint | Result mistaken for cause; location count does not itself prevent entry and partner locations can close | Scale, execution, and outcome evidence |
| Partner-operated network | Distribution relationships are installed but exclusivity, duration, switching cost, and partner economics are undisclosed; 14 partner locations closed in H1 | Capital intensity, commercial-revenue risk, and outcome evidence |
| International franchise network | Installed distribution, but master agreements can terminate and terms are undisclosed | Capital-light growth opportunity and concentration risk |
| Disney, Pokémon, Sanrio, and other licenses | Limited-term and terminable; rivals can obtain their own licensed properties | Product-demand assumptions and supplier/licensor bargaining risk |
| Loyalty program, gift cards, accessories, and existing plush ownership | No demonstrated monetary, data, or retraining cost of leaving; points expire and a plush sale is generally one-time | Repeat-purchase assumptions and working capital |
| First-party consumer data | Capability claim; the company does not demonstrate a proprietary predictive advantage or dataset competitors cannot build | Marketing execution and privacy risk |
| Five-vendor sourcing scale | No demonstrated lower unit cost competitors cannot match; purchase-order contracts and vendor concentration give suppliers bargaining power | Margin and supply risk |
| Commercial contribution margin above 50% | Result mistaken for cause; customer concentration, markup, duration, and required working capital are undisclosed | Segment economics and outcome evidence |
| Debt-free balance sheet and undrawn revolver | Cushion/diversification; it buys time but blocks no rival | Funding and liquidity |
| Adult, gifting, collector, and “kidult” demand | Market opportunity that also attracts Pop Mart, Jazwares, Mattel, Hasbro, Jellycat, and others | Outcome probability, not moat |
| Nearly 30 years of operation | Head start; it becomes a moat only if locked in by preference, switching cost, exclusive distribution, or process advantage, none yet measured | Evidence for brand investigation |
| Average $1.2m store revenue and high sales per square foot | Result mistaken for cause; no capital, cohort, or payback data | Unit economics |
| Historical gross and pretax margins | Result mistaken for cause; tariffs, sourcing, pricing, occupancy, and promotion explain the result but are not protected barriers | Starting margin evidence, not terminal advantage |
| Management experience, culture, and operating playbook | Capability claim without a demonstrated cost, cycle-time, quality, or yield advantage rivals have failed to match | Execution probability |
| New formats, entertainment projects, and owned characters | Contingent or unproven; no established demand or protected economics | Outcome evidence |
| Supplier diversification from China to Vietnam | Support rivals can obtain; Vietnam itself now represents 44% of sourcing | Supply and tariff risk |
| Lower returns from personalized products | Product merit/customer behavior, not a barrier preventing imitation or substitution | Returns and gross-margin assumptions |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Is the H1 decline a temporary assortment/traffic problem or erosion of mature-store demand? | H1 existing stores reduced revenue by $18.450m, digital sales by $4.018m, and e-commerce demand fell 21.2%; Q2 required more promotion and suffered occupancy deleverage. P1/P7. | Quarterly transactions, traffic, price/mix, accessory attachment, comparable sales, and mature-store cohort data through the holiday season |
| Do new company stores earn attractive incremental returns after all capital and working capital? | New stores added $7.679m of H1 revenue, but store capex, four-wall profit, inventory, cohort retention, and payback are undisclosed. P1/P2. | Openings by format, buildout and inventory per store, mature four-wall cash flow, closure rates, and cohort paybacks |
| Are partner locations durable and contractually defensible? | Partner model is capital-light, but H1 had 13 openings and 14 closures; contract terms and exclusivity are undisclosed. P1. | Contract duration, renewal/termination rights, partner concentration, unit sell-through, wholesale markup, and cohort closure data |
| Can commercial growth become repeatable rather than order-timed? | H1 commercial revenue rose, Q2 fell, and management reduced the outlook to approximately flat because wholesale opportunities were delayed. P1/P7. | Backlog, named-customer concentration, repeat orders, contractual minimums, and sell-through data |
| What is normalized merchandise margin after refunds and tariffs? | TTM contains a $13.2m refund, including $7.0m of prior-year cost; guidance still assumes $10–$11m ongoing tariff cost at a 12.5% rate. P1/P7. | Realized tariff rates by country/category, pricing retention, vendor concessions, freight, and a clean quarter without refund accounting |
| Does the brand command measurable preference or pricing power? | One-third of revenue is birthday-related, returns are below 0.5%, and the brand has operated for nearly 30 years; however, no retention or elasticity is disclosed and Q2 promotion increased. P1/P2; outside customer evidence O4. | Owned versus licensed sales, repeat rates, cohort purchase frequency, NPS, price tests, traffic conversion, and comparable product price elasticity |
| What are the true franchise economics and concentration? | Seven master agreements cover 12 countries and 118 locations, but royalty rates, master-franchisee concentration, term, renewal, and default history are absent. P1. | Agreement summaries, revenue by master franchisee, royalty and product margins, renewal dates, and closures by operator |
| Will the management transition improve execution? | Hurt is an experienced internal operator, but Q2 missed expectations and the Chief Growth Officer was terminated shortly after the CEO transition. P7–P9. | Delivery against revised guidance, stable commercial leadership, mature-store recovery, and disclosed milestones for capex and openings |
| Why has TTM capex reached $34.638m when full-year guidance is approximately $25m? | H1 capex was $15.421m versus $6.328m prior year; TTM capex/revenue is 6.69%. P1/P7. | Maintenance-versus-growth split, project timing, Orlando destination cost, systems spending, and store-format capital by cohort |
| How sensitive are reported earnings to gift-card estimates? | Fiscal 2025 breakage revenue was $6.2m and a one-point rate change would alter revenue by $1.3m; it is the auditor’s sole critical audit matter. P1/P2. | Actual redemption cohorts, breakage-rate history, and revenue excluding estimate changes |
| Is labor quality sustainable at current wages and hours? | SG&A rose partly from store-level compensation; self-selected employee reviews repeatedly cite low pay and management variation. P1 and O3. | Store turnover, vacancy, wage positioning, training time, customer-service scores, and labor hours per transaction |
| Is customer enthusiasm being offset by quality, fulfillment, or artificial-scarcity frustration? | Collector communities demonstrate attachment but also report stockouts, cancellations, shipping problems, and quality complaints. O4; none is a representative sample. | Company return/complaint rates by channel, fulfillment accuracy, stockout rates, repeat behavior, and third-party survey data |