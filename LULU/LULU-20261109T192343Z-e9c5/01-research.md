# LULU research stage

**Valuation date:** November 9, 2026, obtained from PowerShell `Get-Date`.  
**Evidence cutoff and retrieval time:** November 9, 2026 at 13:47 CST. All linked sources were checked by that time.  
**Units:** USD millions except per-share, store, square-foot and share-count data.  
**Labels:** **Fact** = directly reported; **Derived** = reproduced from reported inputs; **Judgment** = analytical classification or estimate. No market quote, analyst estimate, price target, consensus figure or reverse DCF enters this research.

The principal filings reviewed were lululemon’s fiscal 2025 Form 10-K, fiscal years 2023–2021 through the fiscal 2023 Form 10-K, and both fiscal 2026 interim filings, with the August 2, 2026 Form 10-Q as the latest interim report. The calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261109T192343Z-e9c5/workings/01-research-baseline.ps1).

## Research conclusion

lululemon remains a highly profitable, predominantly direct-to-consumer premium apparel company, but the evidence no longer supports treating all of its historic economics as structurally protected:

- **Fact:** TTM revenue is $11.094 billion and reported net income is $1.418 billion. TTM operating margin has fallen to 17.84% from 23.67% in fiscal 2024.
- **Fact:** Americas TTM revenue is $7.652 billion, below fiscal 2024 despite continued store investment, while China Mainland and Rest of World have expanded. In fiscal Q2 2026, Americas comparable sales fell 12%, with lower traffic, conversion and average order value.
- **Fact:** Reported TTM net income includes a $134.5 million tariff refund and $4.1 million associated interest. The company said these added $0.86 to Q2 diluted EPS, approximately $97.1 million after tax.
- **Derived:** Mechanical TTM owner cash flow is $1.552 billion before normalization and $1.455 billion after removing that tariff-refund benefit. Both figures benefit from a $222.0 million working-capital release, which should not be assumed permanent.
- **Judgment:** The only demonstrated present moat is accumulated brand, trust and community reputation, producing premium pricing and unusually high gross margin. It is **outcome-dependent**, not structural: weaker Americas traffic, conversion, average order value, rising markdown pressure, imitation and customer quality complaints are already attacking it.
- **Fact:** No funded debt was outstanding at August 2, 2026. Gross excess cash is approximately $889.7 million using a $500 million minimum operating balance, subject to foreign-cash tax and location limitations.
- **Judgment:** Store count, omnichannel capabilities, supplier relationships, technical fabrics, product quality, international opportunity, cash and historic margins are not separate moats. The filings explicitly say most product technology is supplier-controlled, only limited IP is exclusive, and competitors can manufacture similar products.

## Security

**Fact:** The security is the common stock of **lululemon athletica inc.**, a Delaware corporation, par value $0.005, traded as **LULU on the Nasdaq Global Select Market**. This is the class valued. [SEC, lululemon fiscal Q2 2026 Form 10-Q, cover page, pp. 1–2](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

At August 28, 2026 there were:

- 105.594064 million common shares;
- 5.115961 million exchangeable shares, economically equivalent one-for-one to common shares; and
- paired special-voting shares that carry votes but no separate economic claim and therefore must not be counted again.

The Q2 weighted-average diluted increment was 0.021 million shares. Accordingly, the best filing-supported valuation-date estimate is:

\[
105.594064+5.115961+(112.919-112.898)
=\mathbf{110.731025\ million}
\]

This is a **derived estimate** based on August 28 outstanding shares and Q2 dilution; exact November 9 shares and post-quarter award dilution are not disclosed. The filing states that exchangeable shares share equally in net income with common shares. [SEC, Q2 2026 Form 10-Q, cover page and Note 9, pp. 1–2 and 14–15](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

## Baseline financial inputs

### TTM reconciliation and owner cash flow

Fiscal 2025 ended February 1, 2026; current and prior YTD periods are the two quarters ended August 2, 2026 and August 3, 2025. The fiscal-year inputs come from the audited statements; the interim inputs come from the latest unaudited statements. [SEC, fiscal 2025 Form 10-K, Statements of Operations and Cash Flows, pp. 45–47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [SEC, Q2 2026 Form 10-Q, Statements of Operations and Cash Flows, pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

**Working-capital definition:** investment is the negative of cash-flow-statement changes in receivables, inventory, prepaid/current assets, accounts payable, accrued operating liabilities, compensation, gift cards and other operating liabilities. Tax-payment timing, lease-accounting changes and other non-current assets are excluded. Where older filings combine receivables with other current assets, the combined filed line is used.

- Fiscal 2025 working-capital investment: $25.261 million.
- H1 2026 investment: $129.817 million.
- H1 2025 investment: $377.031 million.
- TTM: $25.261 + $129.817 − $377.031 = **negative $221.953 million**, a cash release.

The reported, pre-normalization owner-cash-flow bridge is:

\[
1{,}417.977+539.651-627.697-(-221.953)-0+0
=\mathbf{1{,}551.884}
\]

Net borrowing is zero because there was no funded borrowing or repayment. No separate “other reinvestment” was identifiable beyond capex and the defined working-capital lines. SBC is already expensed in net income and is not added back.

The tariff-refund adjustment is:

\[
\$0.86 \times 112.919\text{ million diluted shares}
=\$97.110\text{ million after tax}
\]

Removing only this disclosed non-recurring benefit produces **$1,454.774 million**. This is not yet fully normalized because the TTM contains an abnormally favorable working-capital release and an unquantifiable portion of fiscal 2025 transition and proxy costs.

### Five-year history

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | D&A (% revenue) | Capex (% revenue) | WC investment (% revenue) | SBC (% revenue) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $6,256.617 | 57.68% | 21.31% | 15.59% | $224.206 (3.58%) | $394.502 (6.31%) | $7.693 (0.12%) | $69.137 (1.11%) |
| 2022 | 8,110.518 | 55.39% | 16.38% | 10.54% | 291.791 (3.60%) | 638.657 (7.87%) | 616.579 (7.60%) | 78.075 (0.96%) |
| 2023 | 9,619.278 | 58.31% | 22.17% | 16.12% | 379.384 (3.94%) | 651.865 (6.78%) | **(386.256)** (−4.02%) | 93.560 (0.97%) |
| 2024 | 10,588.126 | 59.22% | 23.67% | 17.14% | 446.524 (4.22%) | 689.232 (6.51%) | 157.365 (1.49%) | 90.011 (0.85%) |
| 2025 | 11,102.600 | 56.60% | 19.91% | 14.22% | 496.228 (4.47%) | 680.802 (6.13%) | 25.261 (0.23%) | 62.203 (0.56%) |
| TTM | **11,093.955** | **56.11%** | **17.84%** | **12.78%** | **539.651 (4.86%)** | **627.697 (5.66%)** | **(221.953) (−2.00%)** | **91.231 (0.82%)** |

Parentheses denote a working-capital release. Fiscal 2024 contained 53 weeks versus 52 in fiscal 2025; the extra week contributed $118.0 million Americas revenue, $23.6 million China Mainland and $21.7 million Rest of World, or $163.3 million combined. [SEC, fiscal 2025 Form 10-K, MD&A “Segment Results,” pp. 31–33](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

Fiscal 2021–2023 figures are from the audited fiscal 2023 statements and notes. [SEC, fiscal 2023 Form 10-K, Statements of Operations and Cash Flows, pp. 46–48; Notes 8 and 23, pp. 64–66 and 78](https://www.sec.gov/Archives/edgar/data/1397187/000139718724000010/lulu-20240128.htm).

### Segments

Segment income excludes corporate product design, sourcing, supply-chain, technology, brand, finance, HR, legal and other centrally managed costs, so it is not comparable with consolidated operating margin.

| Fiscal year | Americas revenue / segment margin | China Mainland revenue / segment margin | Rest of World revenue / segment margin |
|---|---:|---:|---:|
| 2021 | $5,299.906 / 35.23% | $434.261 / 38.53% | $522.450 / 12.95% |
| 2022 | 6,817.454 / 36.73% | 576.503 / 34.15% | 716.561 / 14.40% |
| 2023 | 7,631.647 / 38.49% | 963.760 / 35.00% | 1,023.871 / 19.71% |
| 2024 | 7,928.156 / 38.04% | 1,361.337 / 37.45% | 1,298.633 / 24.25% |
| 2025 | 7,847.044 / 32.63% | 1,754.799 / 39.95% | 1,500.757 / 23.05% |
| TTM, derived | **7,652.251 / 30.77%** | **1,879.290 / 39.87%** | **1,562.414 / 21.52%** |

TTM segment income was $2,354.826 million Americas, $749.337 million China Mainland and $336.198 million Rest of World, less $1,461.586 million corporate expense, reconciling to $1,978.775 million consolidated operating income.

In H1 2026 versus H1 2025, segment income changed by **−17.0% Americas, +15.8% China Mainland and −6.3% Rest of World**, while corporate expense rose 9.1%. The tariff refund was allocated to Americas product costs. [SEC, Q2 2026 Form 10-Q, Note 11, pp. 16–18](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

### Channels and categories

| Fiscal year | Company-operated stores | E-commerce | Other channels |
|---|---:|---:|---:|
| 2021 | $2,821.497 | $2,777.944 | $657.176 |
| 2022 | 3,648.127 | 3,699.791 | 762.600 |
| 2023 | 4,410.956 | 4,311.110 | 897.212 |
| 2024 | 5,007.872 | 4,570.446 | 1,009.808 |
| 2025 | 5,049.744 | 4,918.697 | 1,134.159 |
| H1 2026 | 2,366.587 | 1,932.072 | 588.575 |

In fiscal 2025, stores were 45.48%, e-commerce 44.30%, and other channels 10.22% of revenue. Women’s apparel was 63%, men’s 24%, and accessories/footwear/other 13%. [SEC, fiscal 2025 Form 10-K, Item 1 and Note 3, pp. 1–5 and 56–57](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [SEC, fiscal 2023 Form 10-K, Note 24](https://www.sec.gov/Archives/edgar/data/1397187/000139718724000010/lulu-20240128.htm).

### Current company guidance

This is a sourced management outlook, not an adopted forecast assumption:

- Fiscal 2026 revenue: **$10.350–$10.500 billion**, down 5%–7%.
- Fiscal 2026 diluted EPS: **$9.48–$9.73**, including the $0.86 tariff-refund benefit and no further refunds.
- Fiscal Q3 revenue: **$2.290–$2.320 billion**, down 10%–11%.
- Fiscal Q3 diluted EPS: **$0.93–$0.98**.
- Approximately 30% tax rate.
- The fiscal 2025 10-K separately indicated fiscal 2026 capex of **$725–$745 million**.

[Company, “lululemon athletica inc. Announces Second Quarter Fiscal 2026 Results,” 2026 Outlook](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733); [SEC, fiscal 2025 Form 10-K, Liquidity and Capital Resources, p. 36](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

## One-offs and normalization candidates

| Period | Amount | Filing line | Treatment |
|---|---:|---|---|
| FY2021 | $41.394 | Acquisition-related operating expense, largely MIRROR-related compensation and transaction/integration expense | Finite normalization candidate |
| FY2022 | 62.928 | lululemon Studio obsolescence in COGS | Finite normalization candidate |
| FY2022 | 407.913 | Studio goodwill, intangible and property impairment in operating expenses | Finite normalization candidate |
| FY2022 | **(10.180)** | Gain on disposal of administrative office in operating income | Remove gain when normalizing |
| FY2023 | 23.709 | Studio obsolescence in COGS | Finite normalization candidate |
| FY2023 | 44.186 | Studio asset impairments in operating expenses | Finite normalization candidate |
| FY2023 | 30.315 | Studio restructuring in operating expenses | Finite normalization candidate |
| FY2024 | 3.500 | Mexico acquisition expense in SG&A | Finite but immaterial |
| FY2025 | 15.200 | Executive-transition costs affecting operating income | Finite normalization candidate |
| FY2025 | 5.100 | Proxy-contest costs affecting operating income | Finite normalization candidate |
| FY2025 | 275.000 cost, partly offset by 7.900 vendor savings | Tariff/de-minimis effect on gross profit | **Not automatically a one-off:** trade policy and sourcing exposure continue |
| H1/TTM 2026 | **(134.500)** expense reduction | Tariff refund in COGS | Remove benefit when normalizing |
| H1/TTM 2026 | **(4.100)** expense reduction | Associated interest in other income | Remove benefit when normalizing |

The Studio amounts and their tax effects are itemized in Note 8. [SEC, fiscal 2023 Form 10-K, Note 8, pp. 64–66](https://www.sec.gov/Archives/edgar/data/1397187/000139718724000010/lulu-20240128.htm). Fiscal 2025 transition, proxy and tariff amounts come from the compensation reconciliation; GAAP operating income would have produced no executive bonus, whereas modified operating income produced a 35.7% target payout. [SEC, 2026 proxy, “Executive Bonus Plan and PSU Outcomes” and Appendix A, pp. 80–83 and 134–136](https://www.sec.gov/Archives/edgar/data/1397187/000121390026058095/ea0281698-04.htm).

The exact amount of fiscal 2025 transition and proxy expense remaining in the TTM period cannot be established because the company does not disclose their quarterly allocation. This prevents a complete TTM normalization.

## Balance sheet and excess assets

At August 2, 2026:

- Cash and cash equivalents: **$1,389.737 million**.
- Inventory: **$1,711.450 million**.
- Working capital excluding cash: **$754.199 million**.
- Funded debt: **zero**.
- Available committed revolver capacity: **$593.727 million**.
- The $600 million unsecured revolver matures October 15, 2030, subject to two requested one-year extensions. No borrowings were outstanding; $6.3 million supported letters of credit.
- The $44.4 million China facility also had no borrowings, with $13.7 million of letters of credit.
- Fiscal 2025 operating-lease commitments were $2.104 billion, plus $278.5 million of committed but not-yet-commenced distribution-center leases. Because rent is already expensed in owner cash flow, lease liabilities should not later be deducted as funded debt without a matching rent capitalization adjustment.

[SEC, Q2 2026 Form 10-Q, Note 4 and Liquidity and Capital Resources, pp. 10–11 and 32](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm); [SEC, fiscal 2025 Form 10-K, contractual commitments, pp. 37–38](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

**Minimum operating cash — judgment:** $500 million. This is about 4.5% of TTM revenue and materially below every fiscal year-end cash balance since fiscal 2021, whose low point was $1.155 billion. It leaves liquidity for seasonal inventory, payroll, rent and customs payments while avoiding the assumption that all reported cash is excess.

**Derived gross excess cash:** $1,389.737 − $500 = **$889.737 million**.

No restricted cash balance or separate investment securities were reported. However, at February 1, 2026, $935.1 million of cash was outside the United States, $1.6 billion of the Canadian net investment was designated indefinitely reinvested, and the unrecognized tax liability on indefinitely reinvested amounts was approximately $89.1 million. The latest filing does not disclose August cash by jurisdiction. Consequently:

- **Gross excess asset:** $889.7 million.
- **Conservative tax-bounded amount:** approximately **$800.6 million**, if the entire $89.1 million unrecognized foreign-investment tax were charged against it.
- The later valuation must choose the amount actually distributable and count the related tax liability once, not deduct both a gross cash haircut and the same deferred tax again.

[SEC, fiscal 2025 Form 10-K, Note 20 “Income Taxes,” pp. 68–71](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

## Company investigation

### Business model and operating drivers

lululemon designs and sells technical athletic apparel, footwear and accessories. It does not own manufacturing facilities. Revenue is primarily one-time retail transactions through stores and e-commerce; there is no material customer subscription or renewal stream after Studio hardware and new digital subscriptions ceased in 2023. Other revenue comes from outlets, temporary stores, wholesale, resale and country-specific license/supply arrangements. The company does not disclose the duration, royalty economics or renewal terms of those licensing agreements. [SEC, fiscal 2025 Form 10-K, Item 1 “Products,” “Markets and Segments,” and “Other channels,” pp. 1–6](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

The few drivers of owner cash flow are:

1. Guest traffic, conversion and average order value.
2. Comparable sales versus revenue from new stores and licensed locations.
3. Full-price sell-through versus markdowns and outlets.
4. Product cost, tariffs, freight, currency and supplier concessions.
5. Store occupancy, distribution and central product/technology/marketing expense.
6. Inventory purchasing and working-capital timing.
7. Store, distribution-center and technology capex.
8. International mix and tax/repatriation costs.

The Q2 filing explicitly attributed Americas weakness to lower traffic, conversion and average order value and said management planned greater reliance on full-price selling. [SEC, Q2 2026 Form 10-Q, MD&A “Market Conditions and Trends,” pp. 20–21](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

### Industry and competitors

The industry is fragmented, fashion-sensitive and highly substitutable. Competition is based on brand, design, quality, technical features, distribution and price. Product designs are readily imitated, consumer switching costs are negligible, and e-commerce and contract manufacturing allow entry without owning factories. Scale helps marketing, sourcing and distribution but does not prevent entry. The company itself says frequent new entrants and larger global competitors can produce similar products and may have greater resources. [SEC, fiscal 2025 Form 10-K, Item 1 “Competition” and Item 1A, pp. 6 and 9–12](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

No primary source provides a consistent global premium-athletic-apparel market denominator or audited private-company revenues. Exact market shares for lululemon, Alo Yoga and Vuori therefore cannot be established. The observable public-company scale and economics are:

| Company/brand | Latest annual revenue | Gross margin | Operating margin | Relevance |
|---|---:|---:|---:|---|
| lululemon FY2025 | $11.103bn | 56.6% | 19.9% | Premium, predominantly direct retail |
| Nike FY2026 | $46.398bn | 42.9% | 8.2% derived | Global scale; $13.4bn apparel and $17.7bn Nike Direct |
| adidas FY2025 | €24.811bn | 51.6% | 8.3% | Global athletic brand |
| Under Armour FY2026 | $4.966bn | 45.5% | −3.3% | Apparel-led competitor; 41% DTC |
| Athleta FY2025 | $1.219bn | Not separately disclosed | Not separately disclosed | Closest public brand disclosure; revenue fell 9.9% |

Sources: [SEC, Nike FY2026 Form 10-K, Statements of Income and MD&A, pp. 33–35 and 55](https://www.sec.gov/Archives/edgar/data/320187/000032018726000088/nke-20260531.htm); [adidas, 2025 Annual Report, Financial Highlights](https://report.adidas-group.com/2025/en/at-a-glance/financial-highlights-2025.html); [SEC, Under Armour FY2026 Form 10-K, MD&A, pp. 31–35](https://www.sec.gov/Archives/edgar/data/1336917/000133691726000073/ua-20260331.htm); [SEC, Gap FY2025 Form 10-K, Notes 3 and MD&A, pp. 27–28 and 54](https://www.sec.gov/Archives/edgar/data/39911/000162828026018573/gap-20260131.htm).

lululemon’s margin advantage is real, although product and channel mixes make the comparison imperfect. It indicates premium pricing and direct-distribution economics, not a manufacturing cost advantage: lululemon owns no factories and its suppliers also serve a competitive market.

### Customers and suppliers

Customers are individual discretionary consumers rather than a few contractual accounts. The filing does not identify a material customer or give retention/cohort data. Customers have substantial bargaining power collectively because purchases are discretionary, contracts and switching costs are absent, and alternatives range from commodity apparel through specialist premium brands.

Supply is more concentrated:

- Approximately 51 product manufacturers; top five produced 47% and the largest 15%.
- Approximately 65 fabric suppliers; top five supplied 48% and the largest 20%.
- Manufacturing by cost: Vietnam 40%, Cambodia 18%, Sri Lanka 11%, Indonesia 11%, Bangladesh 7%.
- Fabric origin: Taiwan 34%, China Mainland 29%, South Korea 10%, Vietnam 10%.
- No long-term contract with most suppliers or manufacturers.
- Replacing a supplier requires qualification, training and quality-control work, creating disruption risk for lululemon but not exclusive access against competitors.

[SEC, fiscal 2025 Form 10-K, “Sourcing and Manufacturing” and supply-chain risk, pp. 6 and 15–17](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

This concentration gives specialty-fabric suppliers meaningful bargaining power. Geographic concentration also exposes lululemon to tariffs, Taiwan disruption, forced-labor controls and shipping restrictions. It is a risk, not a cornered resource.

### Unit economics and return on capital

The company does not report store-level gross profit, four-wall EBITDA, store capex, cohort payback, customer acquisition cost, customer lifetime value or segment assets/capex. Regional returns and mature-store payback therefore cannot be calculated.

Available indicators are:

- 811 company-operated stores at fiscal 2025 year-end and 825 at August 2, 2026.
- Fiscal 2025 sales per square foot: **$1,426**, down 9.4% from $1,574.
- Fiscal 2025 average stores: 789.
- Store-channel revenue per average store: **$6.400 million**, but this is not four-wall revenue because omnichannel fulfillment and new-store timing blur attribution.
- Fiscal 2025 inventory turns: **3.066×**, derived from $4,818.468 million COGS and $1,571.417 million average inventory.
- A conservative fiscal 2025 return screen gives **31.6%**:

\[
NOPAT=2{,}210.615\times(1-659.784/2{,}238.967)=1{,}559.186
\]

\[
Capital=4{,}642.944\ average\ equity+1{,}687.116\ average\ leases
-1{,}395.769\ average\ excess\ cash=4{,}934.291
\]

This is a screening return, not formal lease-adjusted ROIC: leases are capitalized in the denominator but rent is not added back to operating profit, making it conservative. It also includes fiscal 2025 tariff effects and cannot separate mature-store returns from expansion investment.

[SEC, fiscal 2025 Form 10-K, Item 1 store table, MD&A sales-per-square-foot discussion and Note 24, pp. 4, 33–35 and 73–75](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

### Management and capital allocation

Heidi O’Neill became CEO on September 8, 2026 after a 27-year Nike career. Her initial package includes $1.4 million base salary, 200% target bonus, approximately $10 million annual equity—60% PSUs and 40% options—plus $7 million of initial RSUs/options and a $2 million 24-month retention bonus. [SEC, April 21, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000071/lulu-20260421x8kdefa14a.htm).

The leadership group remains in transition:

- Maggie Gauger became President and Chief Product Officer and Joseph Godsey COO on October 26.
- The prior brand/product-activation and supply-chain leaders departed November 6.
- Ben Hallam became Chief Brand Officer on the valuation date.
- Emily Sunderland is due to become Chief Strategy Officer November 23.

[Company, October 7 leadership announcement](https://corporate.lululemon.com/newsroom/press-releases/2026/10-07-2026-210554290); [Company, November 6 brand and strategy appointments](https://corporate.lululemon.com/newsroom/press-releases/2026/11-06-2026-210533141).

The new team is too recent to have a lululemon operating record. The prior allocation record is mixed:

- **Reinvestment:** capex ran 6.1%–7.9% of revenue over fiscal 2021–2025.
- **Buybacks:** $4.630 billion during fiscal 2021–2025, plus $695.1 million in H1 2026 and $118.8 million from August 2–28. Diluted average shares fell from 130.295 million in fiscal 2021 to 119.068 million in fiscal 2025, with the current estimate 110.731 million.
- **Dividends:** none anticipated in the foreseeable future.
- **MIRROR:** acquired for approximately $500 million cash in 2020, followed by $470.8 million of fiscal 2022 and $98.2 million of fiscal 2023 pretax Studio charges; hardware and new subscriptions ended in 2023. This was a material allocation failure. [SEC, July 7, 2020 Form 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1397187/000139718720000036/lulu-20200707x8k.htm).
- **Mexico:** acquired in 2024 for $176.1 million net consideration, creating $147.0 million goodwill. Fiscal 2025 Mexico revenue was $95.5 million, but profit and return are not separately disclosed. [SEC, fiscal 2025 Form 10-K, Note 7, pp. 58–59](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

A governance concern is that fiscal 2025 GAAP operating income would have produced no annual bonus, but the compensation committee added back $275 million of tariff costs and finite items, yielding modified operating income of $2.498 billion and a 35.7% bonus payout. The committee stated that future refunds would be considered to avoid double benefit, but actual treatment remains to be seen.

### Governance, voting and ownership

Common and special-voting shares vote together, one vote per share. Exchangeable shares carry the common stock’s economic rights; their paired special-voting shares provide voting rights but no second economic interest. No shareholder has majority control.

Latest identified holders include:

- Dennis Wilson group: **9.571 million economic-equivalent shares, 8.6%**, at September 1, 2026. [SEC, Schedule 13D/A filed September 3, 2026, Item 5](https://www.sec.gov/Archives/edgar/data/1397187/000119312526382473/xslSCHEDULE_13D_X02/primary_doc.xml).
- BlackRock: **6.122 million, 5.8%**, at September 30, 2026. [SEC, Schedule 13G/A filed October 2026, cover page](https://www.sec.gov/Archives/edgar/data/1397187/000201238326003920/xslSCHEDULE_13G_X02/primary_doc.xml).
- Vanguard: **7.985 million, 7.0%**, as reported in the April 30 proxy ownership table; a later position was not established.
- Directors and executive officers as a group owned less than 1% at the proxy record date.

[SEC, 2026 proxy, “Principal Stockholders,” pp. 129–131](https://www.sec.gov/Archives/edgar/data/1397187/000121390026058095/ea0281698-04.htm).

The proxy reports no related-party transaction requiring Item 404(a) disclosure. The board remained classified in 2026, though it supported a transition toward annual elections. Founder activism resulted in a cooperation agreement and board changes, creating useful oversight but also transition expense and strategic distraction.

PwC has audited the company since 2006 and issued unqualified opinions on both the fiscal 2025 financial statements and internal control. Management and PwC found internal control effective; no material weakness was reported. Inventory provisioning was a critical audit matter because demand, markdown and obsolescence estimates are judgmental. [SEC, fiscal 2025 Form 10-K, PwC report and Item 9A, pp. 42–43 and 75–76](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

### Litigation and regulation

- **Securities class action:** *Patel v. Lululemon*, alleging misleading statements about business, products and inventory allocation. A March 31, 2026 ruling granted dismissal in part and denied it in part. Damages remain unspecified.
- **Derivative actions:** Six complaints based mainly on the securities allegations and IDEA-program statements; one was dismissed and the remaining consolidated action is stayed pending *Patel*.
- **Tariff consumer actions:** Two 2026 purported class actions seek unspecified restitution or damages relating to tariff pricing and government refunds.
- The company recorded immaterial provisions and says current proceedings are not reasonably likely to have a material adverse effect, but acknowledges a particular period could still be materially affected.

[SEC, Q2 2026 Form 10-Q, Note 12, pp. 18–19](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

The Texas Attorney General’s PFAS inquiry ended October 22, 2026 with an Assurance of Voluntary Compliance. For three years, lululemon must maintain restricted-substance testing/certification and corrective-action controls. The company says the state identified no PFAS in submitted products, and the settlement involved no admission or financial penalty. The regulator’s release confirms the continuing three-year obligations; the no-PFAS/no-penalty details are the company’s statement. [Texas Attorney General, October 22 settlement release](https://www.texasattorneygeneral.gov/news/releases/attorney-general-paxton-secures-settlement-lululemon-enforce-chemical-safety-standards-and-protect); [lululemon, “Reaffirms Product Safety Standards”](https://corporate.lululemon.com/newsroom/our-stories/2026/lululemon-reaffirms-product-safety-standards).

Other material regulation includes product labeling and chemical restrictions, consumer protection, privacy, employment, anti-bribery, customs, the Uyghur Forced Labor Prevention Act and international tax/transfer pricing. The U.S. IRS withdrew from bilateral Canadian advance-pricing negotiations in August 2026; lululemon continues its transfer-pricing methodology subject to audit and is separately negotiating with China. [SEC, Q2 2026 Form 10-Q, Risk Factors, pp. 38–44](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

### Outside views and contradictions

These outside sources identify issues to investigate; they do not determine assumptions:

- Recent enthusiast discussions repeatedly allege thinner fabrics, inconsistent quality, loss of core styles and excessive trend-driven launches. These are self-selected anecdotes, not verified defect statistics. [Reddit r/lululemon, “Declining quality with each new drop”](https://www.reddit.com/r/lululemon/comments/1r27xln/declining_quality_with_each_new_drop/); [Reddit r/lululemon, “Mourning this brand”](https://www.reddit.com/r/lululemon/comments/1vgu3of/mourning_this_brand/).
- Employee review aggregates remain broadly positive—Indeed 4.1/5 and Glassdoor 3.9/5—but management ratings are lower at 3.6 and 3.3. These samples are anonymous and not controlled. [Indeed, lululemon employee reviews](https://www.indeed.com/cmp/Lululemon-e2ea86c4/reviews); [Glassdoor, lululemon reviews](https://www.glassdoor.com/Reviews/lululemon-Reviews-E42589.htm).
- Trade reporting attributes lost younger customers to Alo and Vuori and product/style missteps. Private-brand economics and causation cannot be verified from filings. [Reuters, “Lululemon CEO exit sparks hopes of reset at athleisure pioneer”](https://www.streetinsider.com/Reuters/Lululemon%2BCEO%2Bexit%2Bsparks%2Bhopes%2Bof%2Breset%2Bat%2Bathleisure%2Bpioneer/25732860.html).

Primary evidence confirms the symptom but not the anecdotes’ proposed cause: Americas comparable sales fell 12% in Q2, traffic, conversion and average order value declined, management cited shifting brand sentiment, and full-year Americas gross margin fell from 62.4% to 58.5% with increased markdowns. The filings do not establish whether quality deterioration, style assortment, competition, macroeconomics or some combination caused it.

## Required concluding tables

### Baseline

| Line | Latest fiscal year FY2025 | Current year-to-date H1 2026 | Prior-year year-to-date H1 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $11,102.600 | $4,887.234 | $4,895.879 | **$11,093.955** |
| Net income attributable to common/economic-equivalent shares | 1,579.183 | 524.271 | 685.477 | **1,417.977** |
| D&A | 496.228 | 277.667 | 234.244 | **539.651** |
| Capex | 680.802 | 277.056 | 330.161 | **627.697** |
| Working-capital investment | 25.261 | 129.817 | 377.031 | **(221.953)** cash release |

Each TTM amount is **latest fiscal year + current YTD − prior YTD**. Source: [SEC, fiscal 2025 Form 10-K, pp. 44–47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) and [SEC, Q2 2026 Form 10-Q, pp. 3–7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| lululemon premium brand, trust and community reputation | Brand, trust and reputation | Supports premium prices, full-price demand and a 56.6% FY2025 gross margin—above the disclosed public-peer range of approximately 40.8%–51.6%—and direct customer acquisition | Accumulated consumer recognition, product history, local ambassador/community relationships and an installed direct retail experience take time and sustained expenditure to reproduce; community activity is treated as part of the brand barrier, not a second moat | Ends or materially erodes if customers no longer perceive sufficient quality/style differentiation, full-price sell-through weakens, imitation compresses the price premium, or persistent traffic/conversion losses show preference has shifted | **Outcome-dependent**; erosion channels are rival imitation/entry, substitution, customer power, quality or style execution failure and technology/social-fashion change |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Technical fabrics and product innovation | **Product merit:** filings say most fabric/process IP is supplier-controlled, generally unpatented and imitable | Outcome probability, product success and margin risk |
| Patents, trademarks and trade secrets | **Contingent/insufficient protection:** trademarks support the brand, but limited exclusive product IP does not stop similar products; counting it separately would double-count brand | Brand durability and legal risk |
| 825 stores and omnichannel system | **Result/capability mistaken for cause:** substantial installed distribution, but Nike, adidas, Athleta, Alo and Vuori can access stores and digital channels; no exclusive channel was demonstrated | Reinvestment need, convenience, operating leverage and execution risk |
| Community ambassadors and events | Included in the brand barrier; not a separate network effect because each new customer does not mechanically increase value for all others | Brand durability |
| Customer feedback and data | **Capability claim:** no evidence of unique proprietary data, exclusive access, or a measured learning advantage rivals cannot reproduce | Product-development execution |
| High gross and operating margins | **Result mistaken for cause** | Evidence of brand benefit; historical margin baseline |
| Scale and market share | **Result mistaken for cause:** industry is fragmented and the filing says entry is frequent | Cost absorption and outcome probability |
| China and international runway | **Market opportunity:** attractive growth also draws rivals | Growth outcomes, reinvestment and execution risk |
| Specialty supplier relationships | **Support rivals can obtain:** no long-term contracts, supplier-controlled technology and significant concentration | Supply, tariff and gross-margin risk |
| No debt and excess cash | **Cushion/diversification:** buys time but blocks no competitor | Funding, excess-asset value and downside resilience |
| Culture, design talent and new management | **Capability claim:** no evidenced result that rivals cannot match; the new team has no lululemon record | Execution probability and management risk |
| MIRROR/Peloton content relationship | **One-time or curative product with no lock-in:** hardware and new subscriptions ended | Historical capital-allocation evidence |
| First-mover position in premium yoga apparel | **Head start:** newer and established rivals can imitate style, pricing and distribution | Brand-erosion probability |
| Product breadth across women, men, footwear and accessories | **Cushion/diversification:** broadens demand but does not prevent competition | Revenue mix and execution risk |
| Full-price strategy | **Capability/desired result:** whether it works is not yet demonstrated | Margin and demand outcomes |
| Licensed international partners | **Support rivals can obtain:** no exclusive scarce partner or favorable economics were disclosed | Market-entry speed and counterparty risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Is the Americas problem cyclical, assortment-driven or a durable loss of brand preference? | Q2 Americas comps −12%; traffic, conversion and AOV all lower; company cites shifting brand sentiment. Customer anecdotes allege quality/style deterioration, but are unverified. [Q2 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) | Several quarters of regional comps split into traffic, conversion and AOV; full-price sell-through, markdown rate, returns/defect data and retained-customer cohorts |
| Does the brand still command the same price premium? | Gross margin remains high but fell 260 bp in FY2025; Americas gross margin fell 390 bp with tariff and markdown pressure. [FY2025 10-K, pp. 28–32](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) | ASP/unit data, full-price mix and gross margin excluding refunds, tariffs and currency |
| What are mature-store returns and international paybacks? | Sales per square foot fell 9.4%; company does not disclose segment assets, capex or store-level profit. [FY2025 10-K, Item 1 and Note 24](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) | Cohort sales, four-wall margin, opening capex, cannibalization and cash payback by geography |
| How much international growth is mature comparable demand rather than store openings and FX? | H1 China revenue +16% but Q2 China comps −2%, −8% constant currency; Rest of World revenue +9% but Q2 comps −4%. Fifteen China and ten Rest-of-World stores opened over the prior year. [Q2 10-Q, pp. 20–21](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) | Mature-store comps and contribution margins separated from new stores, licensing and currency |
| What is the steady-state tariff/de-minimis cost? | $230 million IEEPA tariffs were paid; $134.5 million plus interest refunded; additional refunds and replacement tariffs remain uncertain. [Q2 10-Q, Note 12 and Risk Factors](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) | Final refund determinations, enacted tariff schedule, sourcing changes and company quantification of net mitigation |
| Can the new leadership team restore product relevance without sacrificing margin? | CEO started September 8; product, operations, brand and strategy roles were reorganized in October–November. [Company leadership releases](https://corporate.lululemon.com/newsroom/press-releases/2026/10-07-2026-210554290) | Product calendar execution, new-item productivity, core-item repeat rates, organization stability and incentive outcomes |
| How much current cash is distributable without incremental tax or operational constraint? | $1.390 billion current cash; February filing disclosed $935.1 million outside the U.S. and an $89.1 million unrecognized tax estimate on indefinitely reinvested amounts. [FY2025 10-K, Note 20](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) | Current cash by jurisdiction and management’s repatriation plan |
| What is the ultimate exposure from securities, derivative and tariff litigation? | Claims seek unspecified amounts; provisions are immaterial but the surviving *Patel* claims and stayed derivative cases remain open. [Q2 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) | Class certification, dispositive rulings, settlement terms and insurer coverage |
| Is reported working-capital cash release repeatable? | TTM contains a $222.0 million release after large fiscal 2022 investment and fiscal 2023 release; inventory remains $1.711 billion. | Normalized inventory units, purchase commitments, payables terms and cash conversion over a full demand cycle |
| How fast are private rivals gaining share and with what economics? | Reuters and customer discussion identify Alo and Vuori, but no audited revenue, margin or common category denominator exists. | Audited private-company disclosures or regulator-grade category sales and market-share data |