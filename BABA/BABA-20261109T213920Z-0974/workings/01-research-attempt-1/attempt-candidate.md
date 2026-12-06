# Alibaba Group Holding Limited — Research stage

**Valuation date:** November 9, 2026, 15:57:46 CST, obtained with `Get-Date`.  
**Security:** NYSE-listed American depositary shares under **BABA**. Each ADS represents eight ordinary shares of Alibaba Group Holding Limited, a Cayman Islands holding company. The same ordinary class trades on the Hong Kong Stock Exchange under 9988 (HKD) and 89988 (RMB). The ADS—not the Hong Kong share—is the valuation unit. [Alibaba FY2026 Form 20-F, cover and Item 9.A](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

Amounts are RMB millions unless identified otherwise. “Fact” means directly disclosed; “derived” means calculated from disclosed inputs; “judgment” means an analytical choice. Calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261109T213920Z-0974/workings/01-research-baseline.ps1).

The latest available financial statements are for June 30, 2026. Alibaba announced that September-quarter results will not be released until November 19, 2026, ten days after this valuation date. Consequently, the June balance sheet and TTM are stale by more than four months; only specifically disclosed subsequent events have been bridged. [Alibaba investor-relations news and filings page, November 6 announcement](https://www.alibabagroup.com/en-US/ir-news-filings)

## Research conclusions

- Alibaba remains primarily an e-commerce monetization business funding a much more capital-intensive AI/cloud buildout and losses in quick commerce and consumer AI. June-quarter e-commerce adjusted EBITA was RMB39,749 million, versus RMB5,628 million in AI Cloud and Compute, a RMB13,861 million loss in AI Labs and Applications, and a RMB3,343 million loss in All Others.
- TTM accounting earnings and cash economics point in opposite directions. Common net income was RMB73,325 million, supported by RMB66,652 million of company-identified investment, disposal and revaluation gains. Meanwhile, capex reached RMB155,065 million. The raw policy-defined owner-cash-flow bridge is only RMB1,134 million after adding RMB46,750 million of net borrowing.
- That RMB1,134 million is not normalized cash earning power. The D&A input includes impairment and land-use lease cost; net income contains investment gains and impairments; the quarterly working-capital figure is a balance-sheet proxy; and Alibaba does not allocate maintenance versus growth capex.
- The strongest defensible advantages are conditional marketplace network effects, proprietary commerce data, cloud switching costs, and long-term contractual payment access through Alipay. Market share, liquidity, Qwen model quality, scale and management claims are not themselves moats.
- The June balance sheet was liquid, but the exact November balance is unknown. After the August placement, scheduled July dividend and Alibaba’s portion of the July DOJ resolution, derived liquid assets are approximately RMB524,561 million. A RMB150,000 million operating reserve produces provisional excess liquidity of RMB374,561 million before unknown post-June operations.
- The post-filing compliance record is material: the European Commission imposed a €550 million DSA fine; Alibaba admitted marketplace-control failures under a U.S. non-prosecution agreement and agreed to pay $325 million; and the U.S. Defense Department designated Alibaba a “Chinese military company.” An October 26 preliminary injunction restrained one lobbying-related consequence but did not remove the designation.

## Baseline financial inputs

### Trailing twelve months

TTM equals FY2026 plus the June 2026 quarter less the June 2025 quarter. All arithmetic was rerun with PowerShell decimal values.

| Line | Calculation | TTM | Classification and limitation |
|---|---:|---:|---|
| Revenue | 1,023,670 + 268,953 − 247,652 | **1,044,971** | Derived |
| Net income attributable to ordinary shareholders | 105,904 + 10,537 − 43,116 | **73,325** | Derived; already after interest, minority claims and SBC |
| Depreciation, impairment and land-use lease-cost line | 37,067 + 11,814 − 6,891 | **41,990** | Derived; not clean depreciation |
| Amortization of intangibles and licensed copyrights | 10,051 + 665 − 807 | **9,909** | Derived |
| Filing-defined D&A-like total | 41,990 + 9,909 | **51,899** | Derived; includes impairments and operating lease cost |
| Capex | 126,063 + 67,678 − 38,676 | **155,065** | Derived; company’s reported land/PPE capex |
| Operating working-capital investment | 14,272 − 8,734 − (−10,237) | **15,775** | Derived balance-sheet proxy |
| Net borrowing | 39,032 + 11,005 − 3,287 | **46,750** | Derived; new debt less repayment |

Sources are the [FY2026 20-F, cash-flow statement and non-GAAP reconciliations, pp. F-12–F-14 and Item 5](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), [June 2026 results, pp. 13 and 17–23](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), and [June 2025 results, financial statements and reconciliations](https://www.sec.gov/Archives/edgar/data/1577552/000110465925085638/tm2524743d1_ex99-1.htm).

The working-capital proxy is:

> prepayments, receivables and other operating assets − income-tax payable − accrued expenses/accounts payable/other liabilities − merchant deposits − deferred revenue/customer advances.

It excludes cash, investments, restricted cash and debt. The four balance-sheet observations were negative RMB210,609 million at March 2025, negative RMB196,337 million at March 2026, negative RMB220,846 million at June 2025 and negative RMB205,071 million at June 2026. Quarterly condensed cash-flow statements do not disclose the underlying working-capital cash-flow lines, so this proxy is less reliable than the audited annual history.

### Raw owner cash flow

Following the prescribed bridge:

| Component | RMB million |
|---|---:|
| TTM common net income | 73,325 |
| Plus filing-defined D&A-like amount | 51,899 |
| Less capex | (155,065) |
| Less working-capital investment | (15,775) |
| Less separately identified other reinvestment | — |
| Plus net borrowing | 46,750 |
| **Raw, unnormalized owner cash flow** | **1,134** |

SBC is not added back: common net income already bears the expense. The figure is a reproducible starting point, not normalized earning power, because:

- RMB51,899 includes property impairment, intangible impairment and land-use lease cost that are not all depreciation.
- Capex cannot be split between maintenance and expansion; current spending is heavily influenced by the AI/cloud program.
- Common net income includes gains and losses on investments and disposals.
- TTM working capital uses a balance-sheet approximation.
- The later valuation must normalize individual one-offs with their tax and minority-interest effects, rather than substituting Alibaba’s non-GAAP income.

### Five-year history

| Fiscal year | Revenue | Operating margin | Common NI margin | D&A-like | D&A-like/revenue | Capex | Capex/revenue | WC investment | WC/revenue | SBC | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 853,062 | 8.16% | 7.26% | 48,065 | 5.63% | 53,309 | 6.25% | 18,150 | 2.13% | 23,971 | 2.81% |
| 2023 | 868,687 | 11.55% | 8.35% | 46,938 | 5.40% | 34,330 | 3.95% | (13,482) | (1.55%) | 30,831 | 3.55% |
| 2024 | 941,168 | 12.04% | 8.47% | 44,504 | 4.73% | 32,087 | 3.41% | 13,749 | 1.46% | 18,546 | 1.97% |
| 2025 | 996,347 | 14.14% | 12.99% | 42,459 | 4.26% | 85,972 | 8.63% | 23,988 | 2.41% | 15,577 | 1.56% |
| 2026 | 1,023,670 | 4.90% | 10.35% | 47,118 | 4.60% | 126,063 | 12.31% | 22,547 | 2.20% | 14,821 | 1.45% |

FY2022–FY2024 come from the [FY2024 Form 20-F, pp. 132 and F-12–F-14](https://www.sec.gov/Archives/edgar/data/1577552/000095017024063767/baba-20240331.htm). FY2025–FY2026 come from the [FY2026 Form 20-F, financial summary, Item 5 and pp. F-12–F-14](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm). Annual working-capital investment is derived from the five audited operating-asset/liability cash-flow lines and is therefore not definitionally identical to the TTM proxy.

Total SBC expense differs from the equity-settled non-cash cash-flow adjustment. For example, FY2025 total SBC was RMB15,577 million versus a RMB13,970 million cash-flow adjustment; FY2026 was RMB14,821 million versus RMB11,180 million. The full income-statement expense remains in owner cash flow.

The history shows a genuine regime change: capex rose from 3.4% of revenue in FY2024 to 12.3% in FY2026, while operating margin fell from 14.1% in FY2025 to 4.9% in FY2026. Investment gains kept common-net-income margin above operating margin.

### One-offs and normalization flags

The table lists disclosed non-recurring or valuation-sensitive categories. Amortization and SBC are recurring economic expenses and should not be automatically removed.

| Period | Item | Amount | Statement line and treatment |
|---|---|---:|---|
| FY2022 | Investment disposal/revaluation losses, company aggregate | 21,671 | Non-GAAP reconciliation; inspect before normalizing |
| FY2022 | Investment impairments and other, company aggregate | 40,264 | Includes RMB8,922 investment impairment and RMB25,886 goodwill/intangible impairment |
| FY2022 | SAMR antitrust fine cash payment | 18,228 | Expensed in FY2021 but paid in FY2022; an identified settlement cash outflow when reconstructing FY2022 cash |
| FY2022 | Subsidiary-disposal gain | 1,163 | Cash-flow reconciliation |
| FY2022 | PPE disposal loss | 132 | Cash-flow reconciliation |
| FY2023 | Investment disposal/revaluation losses, aggregate | 13,857 | Includes RMB14,911 investment loss |
| FY2023 | Investment impairments and other, aggregate | 24,862 | Includes RMB13,327 investment impairment and RMB6,658 goodwill/intangible impairment |
| FY2023 | Equity-settled donation | 511 | Cash-flow reconciliation; non-recurring |
| FY2023 | Subsidiary-disposal gain | 14 | Cash-flow reconciliation |
| FY2023 | PPE disposal gain | 163 | Cash-flow reconciliation |
| FY2024 | Investment disposal/revaluation losses, aggregate | 21,659 | Includes RMB23,480 investment loss and RMB1,550 subsidiary-disposal gain |
| FY2024 | Investment impairments and other, aggregate | 33,679 | Includes RMB12,244 investment impairment and RMB22,610 goodwill/intangible impairment |
| FY2024 | PPE disposal gain | 107 | Cash-flow reconciliation |
| FY2025 | Investment/disposal/revaluation gain, aggregate | 8,764 | Investment gain RMB28,652, offset by RMB21,509 subsidiary-disposal loss and other items |
| FY2025 | Impairments and other, aggregate | 22,435 | Includes RMB8,801 investment and RMB6,805 goodwill/intangible impairment |
| FY2025 | Shareholder class-action provision | $433.5 million; RMB amount not separated | One-time G&A provision; court approved settlement March 28, 2025 |
| FY2025 | PPE disposal gain | 784 | Cash-flow reconciliation |
| FY2026 | Investment/disposal/revaluation gain, aggregate | 74,416 | Includes RMB66,089 investment gain and RMB8,387 subsidiary-disposal gain |
| FY2026 | Impairments and other, aggregate | 17,746 | Includes RMB7,724 investment and RMB11,244 goodwill/intangible impairment |
| FY2026 | PPE disposal gain | 1,848 | Cash-flow reconciliation |
| TTM | Investment/disposal/revaluation gain, aggregate | **66,652** | 74,416 + 5,364 − 13,128; screening aggregate, not an incremental item |
| TTM | Impairment and other excluded items | **25,935** | 17,746 + 9,202 − 1,013; includes June goodwill impairment and fine provision |
| June 2026 quarter | Goodwill impairment | 4,458 | Separate operating-expense line |
| June 2026 quarter | European Commission DSA fine provision | €550 million decision; exact RMB provision not separated | Included with other G&A/adjustment items; do not estimate a second expense |
| Post-quarter | Alibaba DOJ penalty and forfeiture | $325 million | July 1 NPA; not identified in the June release and therefore not inserted into June TTM |
| Post-quarter | AUS Merchant Services/Ant portion of DOJ resolution | $275 million | Ant subsidiary’s obligation, not Alibaba debt or expense |

The annual aggregates and components come from the [FY2024 Form 20-F, pp. 132 and F-12](https://www.sec.gov/Archives/edgar/data/1577552/000095017024063767/baba-20240331.htm) and [FY2026 Form 20-F, Item 5 and pp. F-12–F-13](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm). The fine payment is disclosed in [Alibaba’s FY2022 results, cash-flow discussion](https://www.sec.gov/Archives/edgar/data/1577552/000110465922065269/tm2217018d1_ex99-1.htm). The current regulatory amounts come from the [European Commission’s July 20, 2026 decision](https://digital-strategy.ec.europa.eu/en/news/commission-fines-aliexpress-eu550-million-breaching-digital-services-act) and the [U.S. Department of Justice’s July 1, 2026 resolution](https://www.justice.gov/opa/pr/alibaba-group-and-aus-merchant-services-agree-pay-600-million-resolve-allegations-they).

## Balance sheet, debt and excess assets

### Debt

June 30 debt carrying amount was **RMB266,530 million**:

| Instrument | Carrying amount | Maturity information |
|---|---:|---|
| Current bank borrowings | 30,614 | Within one year |
| Non-current bank borrowings | 56,007 | Beyond one year; detailed quarterly ladder not disclosed |
| Unsecured senior notes | 115,716 | Principal ladder: RMB17,617 in years 1–2; RMB8,400 in years 2–3; RMB5,000 in years 3–4; RMB17,271 in years 4–5; RMB69,922 thereafter |
| Convertible senior notes | 54,905 | $5.0bn due June 1, 2031, holder put June 1, 2029; $3.2bn due September 15, 2032, holder put September 15, 2030 |
| Exchangeable bonds | 9,288 | HK$12bn due July 9, 2032, holder put July 9, 2030 |
| **Total** | **266,530** | Carrying amounts differ from principal |

Sources: [June 2026 results, balance sheet pp. 18–20](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm) and [FY2026 20-F, Notes 22–24, pp. F-68–F-70](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

Convertible and exchangeable securities must be treated consistently. The selected diluted share count leaves them in debt and excludes their conversion shares. An all-converted alternative must add the shares and remove the relevant debt and capped-call effects.

### Liquid and separately valued assets

At June 30, unrestricted cash, short-term investments and treasury investments were **RMB474,505 million**. Restricted cash and escrow receivables of **RMB42,585 million** are excluded. [June 2026 results, pp. 13 and 18](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm)

Known post-quarter bridge:

| Item | RMB million | Basis |
|---|---:|---|
| June unrestricted liquid assets | 474,505 | Fact |
| August placement proceeds | +69,223 | Derived: HK$79.7bn × RMB0.86855/HKD |
| FY2026 dividend paid in July | (16,963) | Derived: $2.5bn × RMB6.7851/USD |
| Alibaba portion of DOJ resolution | (2,205) | Derived: $325m × RMB6.7851/USD |
| **Pro-forma liquid assets** | **524,561** | Derived |
| Minimum operating balance | (150,000) | Judgment |
| **Provisional excess liquidity** | **374,561** | Derived judgment |

The placement issued 710 million new ordinary shares at HK$112.70 and generated HK$79.7 billion net proceeds. Alibaba allocated 60%, HK$47.871 billion, to global computing infrastructure and 40%, HK$31.914 billion, to hyperscale AI data centers and cloud upgrades. [Alibaba placement completion announcement, August 26, 2026](https://www.sec.gov/Archives/edgar/data/1577552/000119312526365894/baba-ex99_1.htm)

The dividend’s expected payment dates were July 6 for ordinary shares and July 13 for ADSs. [Alibaba FY2026 results, “Dividend,” lines 84–87](https://home.alibabagroup.com/zh-HK/document-1991237455038119936)

The **RMB150,000 million minimum operating balance is a judgment**, equal to approximately 52.4 days of TTM revenue. It reflects the scale and volatility of marketplace settlements, logistics, inventory-owning retail, legal obligations and the AI buildout. It is not company guidance.

The pro-forma amount is not an actual November balance. It omits July–November operating cash flow, capex, taxes, acquisitions, investment purchases and sales, award settlements, further borrowing, exchange movements and the eventual cash timing of the EU fine.

Other separately valued assets at June 30 were:

- Current and non-current equity securities and other investments: RMB431,148 million.
- Less treasury investments already included in liquid assets: RMB176,938 million.
- **Non-treasury equity and other investments: RMB254,210 million**, derived.
- **Equity-method investments: RMB203,207 million**, including Alibaba’s 33% fully diluted interest in Ant Group.
- Restricted cash: RMB42,585 million, excluded from excess assets.

These investments require asset-by-asset valuation. Carrying amount is not assumed to equal realizable value. If Ant or another holding is separately valued, its income must be removed from operating cash flow to prevent double counting.

PRC cash mobility cannot be quantified from the filing. At March 2026, RMB344.6 billion of subsidiary net assets were legally restricted from distribution, and RMB278.9 billion of earnings were designated for permanent reinvestment. Those figures are not cash balances, so they cannot be mechanically deducted from liquid assets. This unresolved transferability and tax issue belongs in later asset valuation. [FY2026 20-F, Item 3 and Note 26](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

## Shares

The October 31, 2026 HKEX monthly return supports:

| Component | Ordinary shares |
|---|---:|
| Issued shares excluding treasury shares | 19,901,959,514 |
| Outstanding options | 27,424,000 |
| Outstanding 2014-plan RSUs | 84,019,208 |
| Outstanding 2024-plan RSUs | 108,244,861 |
| **Debt-consistent diluted count** | **20,121,647,583** |
| **ADS equivalent, divided by eight** | **2,515,205,947.875** |

This conservatively assumes every outstanding option and RSU becomes a share because strike-price and forfeiture information is insufficient for a valuation-date treasury-stock calculation. It is preferable to the June GAAP weighted diluted count of 19,324 million ordinary shares, which predates the 710 million-share placement.

The convertible notes and exchangeable bonds could add at most 692,857,552 ordinary shares. An all-converted count would be 20,814,505,135 ordinary shares, or 2,601,813,141.875 ADSs, but only after removing corresponding debt and considering capped calls. [HKEX, Alibaba October 2026 Monthly Return, pp. 1–6](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501539.pdf)

## Business model

### Revenue sources

FY2026 revenue by economic type was:

| Revenue type | FY2026 |
|---|---:|
| Customer management services | 459,917 |
| Membership fees and value-added services | 47,638 |
| Logistics services | 139,864 |
| Cloud services | 112,077 |
| Sales of goods | 227,747 |
| Other | 36,427 |
| **Total** | **1,023,670** |

[Alibaba FY2026 20-F, Note 5, p. F-39](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

Alibaba is therefore not a pure marketplace. Customer-management revenue has high incremental economics, but direct retail, logistics, cloud infrastructure and newer consumer businesses carry inventory, delivery or capital costs.

### How each activity earns money

- **Taobao/Tmall and China commerce:** merchants buy CPC, CPM, time-based and cost-per-sale marketing, software and data services. Tmall also charges category-dependent commissions generally ranging from 0.1% to 5%, and Alibaba introduced a GMV-based software-service fee in September 2024. Direct retail recognizes gross merchandise revenue and inventory cost.
- **Quick commerce:** earns merchant commissions, logistics/delivery charges and direct-sales revenue. Consumer and merchant subsidies can be sales-and-marketing expense or contra revenue, so reported revenue growth is sensitive to program accounting.
- **1688 and Alibaba.com wholesale:** sellers pay annual membership, premium membership, storefront, data, CRM, trade-assurance, logistics and pay-for-performance marketing fees. Alibaba.com had more than 47 million buyers across over 190 countries during FY2026; the filing elsewhere reports approximately 240,000 paying members.
- **International retail:** AliExpress, Lazada, Trendyol and Daraz earn marketplace commission, marketing, logistics and direct-sales revenue. Economics vary materially by local fulfillment and subsidies.
- **Cloud:** public cloud is generally consumption or subscription based; non-public offerings include packaged hardware/software, licenses, installation, application development and maintenance. Contracts longer than one year generated immaterial prior-period performance-obligation revenue, indicating little disclosed long-term backlog.
- **Other businesses:** include Freshippo, Cainiao, Alibaba Health, entertainment, Amap, Qwen consumer applications, DingTalk and games, with a mix of merchandise, logistics, advertising, subscription and service revenue.

Pricing and contract descriptions come from [FY2026 20-F, Item 4.B, pp. 78–121, and Note 5](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

### Owner-cash-flow drivers

The few variables that matter most are:

1. China commerce GMV, traffic and merchant advertising/software take rate.
2. Merchant and consumer subsidy intensity and quick-commerce order density.
3. Cross-border order volume, logistics cost and local fulfillment efficiency.
4. Cloud workload, AI-token consumption, utilization, selling price and chip/server cost.
5. Cloud and data-center capex versus useful life and replacement requirement.
6. Marketing and user-acquisition cost for Qwen and commerce.
7. Working-capital movements in inventory-owning and settlement businesses.
8. Disposals, investment gains, investment cash needs and net borrowing.

## Segments and unit economics

Alibaba reorganized segment reporting for June 2026, breaking comparability with FY2026’s China E-commerce, AIDC, Cloud and All Others structure.

| June 2026 segment | Revenue | Adjusted EBITA | Adjusted EBITA margin |
|---|---:|---:|---:|
| Alibaba E-commerce Group | 205,862 | 39,749 | 19.31% |
| AI Cloud and Compute Services | 48,437 | 5,628 | 11.62% |
| AI Labs and Applications | 3,338 | (13,861) | (415.25%) |
| All Others | 28,803 | (3,343) | (11.61%) |

Unallocated revenue of RMB783 million and intersegment eliminations of negative RMB18,270 million reconcile the segment total to RMB268,953 million. [June 2026 results, segment tables pp. 6–10](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm)

These are not complete unit economics:

- Adjusted EBITA excludes SBC, amortization, impairments and certain provisions.
- Segment capex, working capital and invested capital are not disclosed.
- The 11.62% cloud margin cannot be compared with the quarter’s RMB67,678 million group capex to calculate a cloud return.
- Alibaba does not disclose current Taobao/Tmall GMV, take rate, consumer or merchant cohorts, quick-commerce orders/contribution per order, cloud retention, committed backlog, utilization or segment ROIC.
- Management reports improving quick-commerce unit economics and average order value, but not the absolute contribution per order.
- Freshippo reported positive adjusted EBITA for a second year and more than 490 stores, but store profit and capital per store are absent.

Exact customer, order, store or workload returns therefore cannot be established. This missing information is decisive rather than a reason to substitute management adjectives.

## Industry and competitors

### E-commerce

A U.S. Department of Agriculture report using Euromonitor data estimated 2024 China retail e-commerce value shares of Alibaba 27.9%, JD 22.1%, ByteDance 21.3% and PDD 16.7%; the four together represented nearly 90%. The definitions differ from company GMV and are an outside estimate, but they show both concentration and Alibaba’s erosion versus social commerce. [USDA Foreign Agricultural Service, *China E-Commerce Report*, October 24, 2025, market overview/chart](https://apps.fas.usda.gov/newgainapi/api/Report/DownloadReportByFileName?fileName=China+E-Commerce+Report+-+Strategic+Insights+for+US+Food+Agricultural+and+Beverage+Exporters_Shanghai+ATO_China+-+People%27s+Republic+of_CH2025-0146.pdf)

Principal rivals are PDD/Temu, JD, Douyin/ByteDance and Meituan; quick commerce also faces JD and Meituan. Their economics demonstrate that “scale” alone is not a common advantage:

- PDD reported FY2025 revenue of RMB431,846 million and operating profit of RMB93,102 million, a 21.6% margin, with 16.8 million active merchants. [PDD FY2025 20-F, Items 4 and 5](https://www.sec.gov/Archives/edgar/data/1737806/000110465926050727/pdd-20251231x20f.htm)
- JD reported FY2025 revenue of RMB1,309.1 billion; JD Retail’s operating margin was 4.6%, while consolidated operating margin was 0.2%. [JD FY2025 results](https://www.sec.gov/Archives/edgar/data/1549802/000119312526092445/d150586dex991.htm)
- Meituan’s FY2025 report said cost of revenue reached 69.6% and sales/marketing 28.2% amid courier incentives, promotions and intensified competition. [Meituan FY2025 annual report, pp. 29–30](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0424/2026042400179.pdf)

Storefront software is easy to replicate; the harder barriers are consumer attention, marketplace liquidity, logistics integration and subsidy capacity. Sellers and consumers can multi-home, while livestream and social commerce substitute for search-led marketplaces.

### Cloud and AI

Omdia estimated Alibaba at 34% of mainland China cloud-infrastructure-services spending in Q2 2025, followed by Huawei at 17% and Tencent at 10%. Alibaba’s filing separately cites a 35.8% share of China’s AI-cloud market. These are outside market estimates, not audited company facts. [Omdia, *Mainland China’s cloud infrastructure market returns to over 20% growth in Q2 2025*](https://omdia.tech.informa.com/pr/2025/nov/mainland-chinas-cloud-infrastructure-market-returns-to-over-20percent-growth-in-q2-2025); [Alibaba FY2026 20-F, Item 4.B, Cloud Intelligence](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

Cloud entry requires large sunk data-center, network, chip, engineering and sales investment, but Huawei, Tencent and state-linked telecommunications companies already possess those resources. Open-source models, multi-cloud deployment, price competition and export controls reduce lock-in and create substitution risk.

## Customers and suppliers

### Customers

No customer-concentration schedule or single-customer percentage is disclosed. The fragmented merchant and consumer base suggests broad exposure, but the absence of a schedule means concentration cannot be proven.

Merchant bargaining power is mixed:

- Alibaba supplies traffic, advertising, payment integration, logistics and data.
- Merchants can multi-home across PDD, JD, Douyin, Meituan and private channels.
- PRC rules limiting compulsory exclusivity and excessive platform fees reduce Alibaba’s ability to impose terms.
- Historical advertising and transaction data, ratings, storefront configuration and customer-service workflows impose time costs when moving, but Alibaba does not disclose merchant retention.

Enterprise cloud customers face potentially greater migration costs because of data transfer, APIs, databases, security certification, retraining and application redesign. Yet no renewal, retention or committed-backlog metric quantifies the benefit.

### Suppliers and partners

- Alibaba depends on advanced chips, servers, storage, network equipment, power and data-center construction. The June filing attributed higher capex partly to higher chip-component prices and anticipated CPU demand.
- U.S. export controls and remote-access restrictions can limit supply or performance of advanced compute.
- The significant majority of China marketplace payments depend on Alipay. Alibaba owns 33% of Ant but does not control it.
- The commercial agreement provides preferential payment-processing terms; standard payment processing is generally free to Alibaba and merchants, subject to annual fee adjustment. The agreement began with a 50-year term, automatically renews for another 50 years and can be terminated by Alibaba on one year’s notice.
- Alibaba paid Ant and affiliates RMB18,019 million in FY2026 for payment and related services. Conversely, Ant generated RMB19,134 million of Alibaba cloud revenue and RMB5,402 million of marketplace-software and other revenue.
- Services bought from logistics investees were RMB19,267 million, approximately 2% of total costs and expenses.
- No single chip, equipment or logistics supplier concentration is quantified.

[Alibaba FY2026 20-F, Item 3.D, Item 4 and Item 7.B, especially pp. 171–180](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

## Management and capital allocation

Joe Tsai is chairman; Eddie Wu has been CEO since September 2023 and also leads major AI/cloud initiatives; Toby Xu is CFO; Fan Jiang leads the combined e-commerce group. [FY2026 20-F, Item 6.A](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

FY2026 director and executive compensation comprised approximately RMB250 million of cash/benefits plus awards over 28.088 million shares. Annual incentive pools are tied partly to adjusted pre-tax operating profit, while long-term awards create share-price and retention incentives. Individual economic exposure is not disclosed with enough consistency to calculate a clean pay-for-performance relationship.

Capital allocation record:

| Fiscal year | Repurchases | Dividends paid | Purchases of subsidiary minority interests |
|---|---:|---:|---:|
| 2024 | 88,745 | 17,946 | 5,821 |
| 2025 | 86,662 | 29,077 | 21,949 |
| 2026 | 7,638 | 33,732 | 16,768 |
| **Three-year total** | **183,045** | **80,755** | **44,538** |

The company subsequently issued 710 million new shares for HK$79.7 billion net after repurchasing RMB183.0 billion over three years. This is not inherently value destructive, but it creates a capital-allocation question because disclosed segment returns do not yet establish whether the new AI investments exceed the cost of equity.

Management’s current quantified commitments and targets are not baseline forecasts:

- At least RMB380 billion of AI/cloud infrastructure investment over three years, announced February 2025. [Alibaba announcement](https://home.alibabagroup.com/en-US/document-1830678592242057216)
- In September 2025 Alibaba said investment would rise beyond that previously disclosed plan, without a revised total. [Apsara 2025 announcement](https://home.alibabagroup.com/en-US/document-1911884625546838016)
- A goal of more than $100 billion in combined external cloud and AI revenue over five years; AI-related product revenue was targeted to exceed 50% of cloud external revenue within approximately one year. These are management forward-looking targets, not independent evidence. [Alibaba May 13, 2026 update, lines 17–23](https://www.alibabagroup.com/en-US/document-1991364841188622336)
- The June release supplied no consolidated near-term revenue or profit range.

## Governance and ownership

- There is one ordinary-share class with one vote per share. BABA ADS holders vote through the depositary.
- The Alibaba Partnership has the exclusive right to nominate or appoint up to a simple majority of directors. Amending these rights generally requires a 95% shareholder vote. The current ten-member board has four partnership nominees and six independent directors.
- As of the 20-F ownership date, Joe Tsai held approximately 1.5%, Eddie Wu approximately 0.1%, and all directors and executive officers approximately 1.9%. No outside beneficial owner above 5% was listed under the filing’s disclosure standard.
- The Cayman holding company does not directly own all regulated Chinese internet operations. VIEs owned by PRC citizens hold ICP and other restricted licenses. Contractual control may be less effective than equity ownership, although the filing says a significant majority of group revenue and operations is captured directly by subsidiaries rather than VIEs.
- PwC Zhong Tian issued an unqualified opinion and found internal control effective at March 31, 2026. No company material weakness was disclosed. The auditor had previously undergone a six-month Chinese regulatory suspension related to Hengda, not an Alibaba misstatement.
- Related-party governance warrants attention: Eddie Wu has interests in Vision Plus Capital funds to which Alibaba committed approximately $170 million and RMB500 million; Alibaba also co-invests with Yunfeng funds associated with Jack Ma.
- Ant payment, cloud and software transactions are individually material enough to monitor even though Alibaba owns only a non-controlling 33%.

[Alibaba FY2026 20-F, Items 3, 6, 7 and 15, and auditor report pp. F-2–F-4](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

## Litigation and regulation

1. **PRC antitrust.** SAMR imposed an RMB18.228 billion fine in 2021 for “choose one of two” exclusivity. The fine was paid in FY2022. In 2024 SAMR said Alibaba completed its three-year rectification, but regulation of platform fees, below-cost pricing, algorithms and merchant treatment remains. [SAMR penalty decision](https://www.samr.gov.cn/zt/qhfldzf/art/2021/art_a10f74fa09cd49ee8db7804ba834db2a.html); [SAMR rectification conclusion](https://www.samr.gov.cn/xw/zj/art/2024/art_df43b84d3f9f4dc6ba9c99b4195b3770.html)

2. **European DSA.** On July 20, 2026 the European Commission fined AliExpress €550 million for failures concerning illegal, unsafe and counterfeit goods and ordered remediation. Failure to comply can lead to periodic penalties. Alibaba recognized a June-quarter provision but did not disclose the exact RMB expense separately. [European Commission decision](https://digital-strategy.ec.europa.eu/en/news/commission-fines-aliexpress-eu550-million-breaching-digital-services-act)

3. **U.S. product-compliance resolution.** On July 1, 2026 Alibaba admitted that controls failed to prevent approximately 80,000 unlawful U.S.-bound transactions between 2016 and 2024, with more than $200 million of GMV. Alibaba agreed to a $125 million penalty and $200 million forfeiture; Ant subsidiary AUS Merchant Services separately owes $275 million. The NPA requires stronger compliance and continued cooperation. [U.S. Department of Justice release and linked NPAs](https://www.justice.gov/opa/pr/alibaba-group-and-aus-merchant-services-agree-pay-600-million-resolve-allegations-they)

4. **U.S. military-company designation.** The Defense Department placed Alibaba on its Section 1260H list, alleging indirect SASAC and MIIT affiliation. Alibaba disputes the allegations. On October 26, 2026, the Northern District of California preliminarily enjoined enforcement of the new restriction preventing Defense Department contractors from sharing a lobbyist with Alibaba. The injunction is temporary and limited; the designation remains. [Defense Department 1260H list](https://media.defense.gov/2026/Jun/08/2003945537/-1/-1/1/ENTITIES-IDENTIFIED-AS-CHINESE-MILITARY-COMPANIES-OPERATING-IN-THE-UNITED-STATES-IN-ACCORDANCE-WITH-SECTION-1260H.PDF); [N.D. Cal. preliminary-injunction order, October 26, 2026, pp. 5 and 26](https://law.justia.com/cases/federal/district-courts/california/candce/5%3A2026cv06227/472746/51/)

5. **Shareholder litigation.** The $433.5 million consolidated U.S. securities settlement received final approval on March 28, 2025 without admission of wrongdoing. The related FY2025 provision is non-recurring. [FY2026 20-F, Item 8.A, pp. 182–183](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

6. **VIE, data and AI rules.** Foreign-ownership restrictions require VIE contracts for regulated services. Cybersecurity review, personal-information, cross-border-data, algorithm and generative-AI labeling rules can constrain data use, model deployment and monetization.

7. **Export controls.** Semiconductor and remote-access controls can limit compute supply, raise cost and reduce the performance available to Chinese cloud customers.

No reliable maximum monetary exposure can be assigned to future DSA penalties, designation consequences, data enforcement or export restrictions.

## Outside views tested against primary evidence

Outside commentary was used only to identify questions, not to choose assumptions:

- Practitioner discussion correctly warned that the 11.6% cloud figure is adjusted EBITA, not free cash flow or return on AI capital. The primary filing confirms that segment capex and working capital are absent and group capex was RMB67,678 million. [Reddit practitioner discussion](https://www.reddit.com/r/ChinaStocks/comments/1xjaids/revisiting_alibabas_june_2026_cloud_results_116/); [June results](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm)
- Investor concern about dilution is factual: the placement was new primary stock equal to approximately 3.57% of enlarged issued shares. Claims about whether it will earn an adequate return remain judgment because segment return data are absent. [Reddit discussion](https://www.reddit.com/r/baba/comments/1vwq0uy/dilution_hits_different_when_its_alibaba/); [placement filing](https://www.sec.gov/Archives/edgar/data/1577552/000119312526361715/baba-ex99_4.htm)
- Trade reporting framed the June profit decline primarily as AI spending. The filing shows a broader mix: technology investment, quick commerce, consumer acquisition, goodwill impairment and lower investment gains all affected earnings. [Associated Press, August 20, 2026](https://apnews.com/article/8a30302d23a96fc7b9aab664b9c1897d); [June results, income statement and management discussion](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm)
- Market-share estimates identify PDD, JD, Douyin and Meituan as serious threats, but do not prove a future share path. No outside rating, target, consensus estimate or market quote entered this research.

All linked evidence was retrieved November 9, 2026, approximately 15:58 CST. Filing locators are identified above; the principal financial statements reviewed were FY2022–FY2026 and the June 2025 and June 2026 interim releases.

## Required closing tables

### Baseline

| Line | Latest fiscal year FY2026 | Current YTD, June 2026 | Prior-year YTD, June 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 1,023,670 fact | 268,953 fact | 247,652 fact | **1,044,971 derived** |
| Common net income | 105,904 fact | 10,537 fact | 43,116 fact | **73,325 derived** |
| Depreciation/impairment/land-use line | 37,067 fact | 11,814 fact | 6,891 fact | **41,990 derived** |
| Intangible/licensed-copyright amortization | 10,051 fact | 665 fact | 807 fact | **9,909 derived** |
| Combined D&A-like amount | 47,118 derived | 12,479 derived | 7,698 derived | **51,899 derived** |
| Capex | 126,063 fact | 67,678 fact | 38,676 fact | **155,065 derived** |
| Operating-WC investment | 14,272 derived | (8,734) derived | (10,237) derived | **15,775 derived** |
| Net borrowing | 39,032 derived | 11,005 fact | 3,287 fact | **46,750 derived** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Taobao/Tmall marketplace liquidity | Network effects | More merchants improve assortment and advertising inventory; more consumers improve merchant conversion, lowering acquisition cost and supporting monetization | Installed participation on both sides, transaction history, merchant tools and integrations reinforce each other | Sustained traffic/GMV loss, multi-homing, social-commerce substitution, regulation of fees or exclusivity, or failure to retain consumers and merchants | **Outcome-dependent** |
| First-party commerce records | Proprietary data and evidence base | Better search, recommendation, advertising targeting, fraud control and conversion; benefit is real but not separately quantified | Alibaba possesses its own historical transaction, behavior, merchant and fulfillment records, which rivals cannot copy exactly or recreate immediately | Privacy/data-use restrictions, data portability, falling engagement, superior rival datasets/models or ineffective model execution | **Outcome-dependent** |
| Installed Alibaba Cloud workloads | Switching costs and lock-in | Retained workloads and opportunity to sell databases, storage, security, AI inference and related services | Migration of data, APIs, databases, security controls and application architecture requires time, testing and retraining | Open standards, multi-cloud design, price/performance substitution, state procurement, export controls or security/regulatory displacement | **Outcome-dependent** |
| Long-term Alipay payment agreement | Cost advantage | Preferential payment access and generally free standard processing support marketplace economics and continuity | Current contract fixes access and preferential terms for an initial 50 years with automatic 50-year renewal, constraining supplier withdrawal | Annual fee reset removes benefit, regulation changes terms, Alipay loses required standing or service quality, or Alibaba terminates with one-year notice | **Structural**, subject to supplier and regulatory erosion |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Qwen model quality and benchmark performance | Product merit that competitors can imitate; open sourcing also facilitates diffusion | Product adoption and execution evidence |
| T-Head/Zhenwu chip claims | Capability claim; deployment is disclosed, but no independently comparable yield, cost or performance advantage proves rivals cannot match it | Compute-supply and execution risk |
| RMB380bn-plus AI investment | Spending and capital access are not barriers; major rivals and state-backed firms can also fund infrastructure | Reinvestment, funding and capital-allocation analysis |
| Alibaba’s e-commerce or cloud market share | Result mistaken for cause | Evidence supporting or attacking the underlying network and switching-cost mechanisms |
| Scale, installed base and broad ecosystem | Result mistaken for cause unless tied to network effects, data or switching costs | Diversification, operating leverage and downside cushion |
| Brand and trust | No measured price premium or preference; DOJ and EU findings provide contrary compliance evidence | Customer acquisition, regulatory and reputation risk |
| VIE-held licenses and ICP approvals | Necessary regulatory standing shared by licensed rivals; the structure adds enforceability risk | Corporate-structure and regulatory risk |
| Cainiao/logistics reach | Distribution capability, but no evidence of exclusive channel access rivals cannot obtain | Fulfillment cost, service quality and capex |
| 88VIP membership and claimed retention focus | Installed cohort/operating result; retention economics are undisclosed | Commerce engagement and monetization evidence |
| Quick-commerce unit-economic improvement | Unquantified management claim and operating result | Profitability evidence once contribution per order is disclosed |
| Alibaba.com buyer and paying-member counts | Scale/result; multi-homing remains possible | Marketplace liquidity and revenue-driver evidence |
| AI and cloud market growth | Market opportunity, which attracts Huawei, Tencent, state telecoms and new entrants | Industry demand, not moat |
| Liquidity and investment holdings | Cushion and funding capacity; they do not block competition | Balance-sheet resilience and separate asset value |
| Management, talent and “full-stack” positioning | Capability claim without a demonstrated rival-unmatched economic result | Execution and capital-allocation assessment |
| Open-source ecosystem participation | Rivals can participate in the same open standards | Distribution/adoption evidence, not exclusivity |
| China market leadership/head start | Head start and rival position are temporary without a protected mechanism | Competitive-position evidence |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can quick commerce earn positive contribution without continuing subsidies? | Management says unit economics and average order value improved, but discloses no orders, contribution per order, courier incentive or cohort data. [FY2026 results, business update](https://home.alibabagroup.com/zh-HK/document-1991237455038119936) | Orders, GMV, gross profit and fully allocated contribution per order, subsidy and courier cost, repeat rate and geographic cohorts |
| Can AI Cloud earn returns above its infrastructure cost? | June revenue was RMB48,437m and adjusted EBITA RMB5,628m, while group capex was RMB67,678m; no segment capex, utilization or FCF exists. [June results, pp. 6–23](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm) | Cloud capex, depreciation lives, utilization, pricing, renewal, backlog, GAAP operating profit and segment owner cash flow |
| Is China commerce share and monetization stable on a comparable basis? | FY2026 CMR grew 5% reported and 7% like-for-like; March-quarter CMR was affected by contra-revenue accounting, while outside estimates show strong PDD/Douyin/JD positions. | Consistent GMV, take rate, traffic, active merchant/customer, retention and cohort disclosures |
| How durable and economical is domestic AI compute supply? | Alibaba reports more than 100,000 Zhenwu PPUs deployed, but June capex reflected higher component prices and export controls remain. | Independent cost/performance/yield benchmarks, foundry capacity, replacement cycle and externally realized gross margin |
| What is normalized owner cash flow after separating growth investment and one-offs? | Raw TTM bridge is RMB1,134m; net income contains RMB66,652m of investment/disposal gains and capex is RMB155,065m. | Maintenance/growth capex split, clean depreciation, quarterly working-capital cash-flow lines, and taxed one-off reconciliation |
| What is Ant’s realizable value and cash-transfer capacity? | Alibaba owns 33%; equity-method investments total RMB203,207m, but current audited Ant economics and exit liquidity are not supplied. [FY2026 20-F, Item 7.B and investments note](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm) | Current Ant audited statements, dividends, capital requirements, ownership restrictions, valuation transaction and disposal taxes |
| What is the actual November liquid balance? | June unrestricted liquidity was RMB474,505m; known placement, dividend and DOJ items give RMB524,561m pro forma, but four months of operations are absent. | September-quarter balance sheet and cash-flow statement on November 19 |
| What further cost follows the EU, DOJ and U.S. designation matters? | €550m EU fine, $325m Alibaba DOJ obligation and a continuing Section 1260H designation are established; further compliance and commercial effects are not quantified. | Paid amounts, remediation capex/opex, regulator closure, final court decision and disclosed customer/contract effects |
| Why was equity issued after large repurchases and borrowing? | FY2024–FY2026 repurchases totaled RMB183,045m; August 2026 then raised HK$79.7bn for AI infrastructure. | Board hurdle rates, expected asset utilization/payback, financing alternatives and realized segment ROIC |
| How much cash and investment value is transferable to ADS holders? | RMB344.6bn of subsidiary net assets is restricted and RMB278.9bn of earnings is reserved for PRC reinvestment, but neither is mapped to cash. | Jurisdictional cash schedule, remittance capacity, withholding tax and regulatory approvals |