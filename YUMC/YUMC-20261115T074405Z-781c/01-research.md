# YUMC research

## Research conclusion

Yum China Holdings, Inc. operates China’s largest disclosed restaurant network, with 19,989 stores at September 30, 2026. KFC is the economic core: in 2025 it produced 75% of external revenue and 88% of segment operating income before corporate costs. Pizza Hut contributed another 20% of revenue and 13% of segment operating income. Other concepts remain immaterial or loss-making.

The strongest defensible advantages are the exclusive, long-dated KFC rights in mainland China, ownership of the mainland Pizza Hut intellectual property acquired in August 2026, and accumulated customer preference for those two brands. Signed franchise agreements create time-boxed switching costs. The restaurant count, logistics network, loyalty membership, digital sales, menu innovation and purchasing scale are important operating capabilities, but the available evidence does not establish that competitors cannot reproduce them or that they create a durable comparative unit-cost advantage.

The principal unresolved issues are whether transaction growth can offset continuing ticket pressure, whether rapid lower-tier and franchised expansion preserves store-level returns, whether the $1.2 billion Pizza Hut IP acquisition earns an adequate return after financing, and how much bargaining power delivery platforms acquire as delivery exceeds half of sales.

No outcomes, probabilities or valuation assumptions are chosen in this research stage.

### Evidence convention

- **F — sourced fact:** reported directly by a primary source.
- **D — derived:** reproduced from disclosed inputs.
- **J — judgment:** an explicitly identified analytical choice.
- Unless stated otherwise, financial figures are US dollars in millions.
- Sources were retrieved November 15, 2026 at approximately 1:53 a.m. America/Chicago.
- All material calculations were rerun in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261115T074405Z-781c/workings/01-research-baseline.ps1).

## Security and valuation date

**Valuation date — F:** November 15, 2026, read from PowerShell as `2026-11-15 01:53:08 -06:00`.

**Security — F:** Yum China Holdings, Inc., common stock, $0.01 par value. The same fungible common shares trade under ticker **YUMC on the New York Stock Exchange** and **9987 on the Hong Kong Stock Exchange**. There is one common-stock class, with one vote per share. The valuation therefore pertains to the NYSE-traded common share represented by YUMC. [Yum China, Q3 2026 Form 10-Q, cover page and “Dual Primary Listing,” p.42](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

## Baseline financial inputs

### Trailing twelve months

The trailing period is the fiscal year ended December 31, 2025 plus the nine months ended September 30, 2026 less the corresponding 2025 nine-month period.

| Line | Calculation | TTM result | Classification |
|---|---:|---:|---|
| Revenue | 11,797 + 9,886 − 8,974 | **12,709** | D |
| Net income attributable to Yum China | 929 + 864 − 789 | **1,004** | D |
| Depreciation and amortization | 448 + 358 − 333 | **473** | D |
| Capital expenditure | 626 + 417 − 385 | **658** | D |
| Working-capital investment | 109 − 93 − 8 | **8** | D |
| Share-based compensation expense | 42 + 33 − 32 | **43** | D |
| Operating profit | 1,290 + 1,246 − 1,103 | **1,433** | D |

Sources: [Yum China 2025 Form 10-K, consolidated statements, pp.90–92](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm); [Yum China Q3 2026 Form 10-Q, statements of income and cash flows, pp.3–5](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

The working-capital measure adds the cash-flow changes in receivables, inventories, prepaid expenses and VAT assets, and accounts payable/current operating liabilities. It excludes income taxes, lease liabilities and undifferentiated “other” changes. Positive investment means a use of cash:

- 2025: `−11 −14 −51 −33 = −109` cash effect, hence **109 investment**.
- 9M26: `−19 +22 +69 +21 = +93` cash effect, hence **−93 investment**, or a release.
- 9M25: `−5 +25 −19 −9 = −8` cash effect, hence **8 investment**.
- TTM: `109 −93 −8 = 8`.

Reported TTM operating margin was **11.28%** and net margin attributable to Yum China was **7.90%**. TTM SBC was **0.34% of revenue**. These are derived from unadjusted reported results.

### Owner-cash-flow bridge

Applying the specified definition without adding back SBC:

| Bridge | Amount | Classification |
|---|---:|---|
| Net income attributable to Yum China | 1,004 | D from filings |
| Plus D&A | 473 | D |
| Less capex | (658) | D |
| Less working-capital investment | (8) | D |
| Owner cash before other identified reinvestment and borrowing | **811** | D |
| Less Pizza Hut mainland IP acquisition | (1,202) | F |
| Plus net borrowing | 1,510 | D |
| Period owner cash after acquisition and borrowing | **1,119** | D |

Net borrowing is `1,561 debt proceeds − 51 repayments = 1,510` for 9M26. The equivalent FY25 and 9M25 amounts were both negative $100 million, so the TTM amount remains $1,510 million.

The **$811 million** figure is the useful unadjusted operating baseline. The **$1,119 million** result is heavily affected by one-off acquisition financing and is not a normalized run rate. The $1.2 billion Pizza Hut IP purchase is counted as other identified reinvestment and must not also be embedded in a separately valued asset. [Yum China Q3 2026 Form 10-Q, cash flows p.5 and Note 3, pp.10–11](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

### Five-year operating history

| Fiscal year | Revenue | Operating margin | Net margin attributable | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 9,853 | 14.07% | 10.05% | 6.99% | 5.24% | −0.25% | 0.42% |
| 2022 | 9,569 | 6.57% | 4.62% | 7.10% | 6.29% | −2.12% | 0.44% |
| 2023 | 10,978 | 10.07% | 7.53% | 6.47% | 4.13% | −0.22% | 0.58% |
| 2024 | 11,303 | 10.28% | 8.06% | 6.24% | 4.21% | 0.27% | 0.36% |
| 2025 | 11,797 | 10.93% | 7.87% | 5.31% | 3.80% | 0.92% | 0.36% |

Sources: [2021 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/1673358/000156459022007640/yumc-10k_20211231.htm); [2023 Form 10-K, pp.89–91 and related notes](https://www.sec.gov/Archives/edgar/data/1673358/000095017024023147/yumc-20231231.htm); [2025 Form 10-K, pp.90–92](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm).

Two comparability cautions matter:

- **2021 operating profit contained a $628 million remeasurement gain** from consolidating Hangzhou KFC and the Lavazza joint venture. The raw 14.07% margin is therefore not a normal restaurant margin.
- The unusually large 2022 working-capital release included approximately **$207 million from prepaids and VAT assets**, substantially reflecting VAT refunds rather than permanently negative working-capital needs.

### Identified non-recurring and non-comparable items

| Period | Item and financial-statement location | Amount | Treatment issue |
|---|---|---:|---|
| 2021 | Hangzhou KFC and Lavazza remeasurement gain, other income | 628 gain | Clearly non-recurring; inflated operating profit |
| 2021 | Equity-method income before consolidation, other income | 43 income | No longer comparable after consolidation |
| 2021 | Reacquired franchise-right amortization, other expense | 43 expense | Acquisition accounting; subsequently declined |
| 2022 | Reacquired franchise-right amortization | 97 expense | Acquisition accounting |
| 2023 | Reacquired franchise-right amortization | 2 expense | Final residual amount |
| 2021 / 2022 / 2023 | Special Partner PSU compensation expense | 8 / 4 / 15 | Company-designated special item; remains SBC expense and is not added back to owner cash |
| 2021–2025 | Store closure and impairment expense | 34 / 32 / 29 / 39 / 37 | Non-recurring store by store, but recurring in aggregate; should not automatically be fully removed |
| 2021–2025 | Investment gain/(loss) | 54 loss / 26 loss / 49 loss / 40 gain / 24 loss | Volatile non-operating investment remeasurement |
| TTM | Store closure and impairment expense | **31 expense** | D: `37 +16 −22` |
| TTM | Investment loss | **11 expense** | D: `24 +12 −25`; includes an $18 million TTM loss associated with Meituan |
| 9M26 | Pizza Hut mainland IP acquisition | **1,202 cash** | Capitalized asset acquisition, not an immediate income-statement charge |

Sources: relevant notes in the [2021 10-K](https://www.sec.gov/Archives/edgar/data/1673358/000156459022007640/yumc-10k_20211231.htm), [2023 10-K, Note 6 and MD&A](https://www.sec.gov/Archives/edgar/data/1673358/000095017024023147/yumc-20231231.htm), [2025 10-K](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm), and [Q3 2026 10-Q, pp.5 and 10–11](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

### Balance sheet, debt and excess assets

At September 30, 2026:

| Item | Amount | Classification |
|---|---:|---|
| Cash and equivalents | 535 | F |
| Short-term investments | 1,132 | F |
| Long-term bank deposits and notes | 670 | F |
| Less restricted cash | (21) | F |
| Available cash-like assets | **2,316** | D |
| Minimum operating cash balance | (500) | J |
| Excess cash and cash-like investments | **1,816** | D |
| Debt | (1,549) | F |
| Net excess cash after debt | **267** | D |
| Equity investments, separately identified | 390 | F |

The **$500 million minimum operating balance is a judgment**, based on cash of $506 million at December 2025, $535 million at September 2026, the size of the store network, payroll, supplier settlement and daily restaurant cash needs. A later valuation should test this amount rather than assume all reported liquidity is distributable.

Debt comprised:

- **$1,252 million bridge facility**, average rate about 1.9%, due within twelve months.
- **$297 million other short-term bank debt**, also due within one year.
- Average rate on total short-term borrowing was approximately 1.8%.
- The company reported compliance with covenants and was evaluating longer-term financing.

The maturity concentration is material even though gross liquid assets exceed debt. Most cash generation and assets are in mainland China, where currency conversion and transfers are regulated. Statutory reserve requirements also restrict distribution: subsidiaries generally allocate at least 10% of after-tax profit to reserves until those reserves reach 50% of registered capital. Yum China disclosed approximately **$1.5 billion of restricted net assets** at the latest annual reporting date. [Q3 2026 10-Q, balance sheet p.6, Notes 9 and 13, and liquidity discussion pp.40–42](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

The $390 million of equity investments is not included in cash-like excess assets. It should be analyzed separately for liquidity and value. One warning is the Sunner investment: its carrying value was **$244 million**, while its disclosed quoted market value was approximately **$141 million** at September 30, 2026.

### Shares

The best-supported valuation-date diluted count is:

- **336,860,181 shares outstanding on October 30, 2026 — F**, from the latest 10-Q cover.
- Plus approximately **1.0 million incremental dilutive securities — F**, based on the latest quarter’s 343 million diluted versus 342 million basic weighted-average shares.
- **337.860 million diluted shares — D**.

The nine-month averages were 348 million diluted and 347 million basic. Continued repurchases after October 30, if any, are not established by a filed share count and therefore are not assumed. [Q3 2026 10-Q, cover and Note 5, p.15](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

### Current company guidance

For full-year 2026, management’s current published targets were:

- More than **20,500 total stores**.
- More than **2,400 net new stores**.
- **40%–50%** of new KFC and Pizza Hut openings in franchise form.
- Capital expenditure of **$600–$700 million**.
- Approximately **$1.5 billion** returned to shareholders.

These are management targets, not research-stage assumptions. [Yum China, “Third Quarter 2026 Results,” Outlook, p.3](https://www.sec.gov/Archives/edgar/data/1673358/000119312526444429/yumc-ex99_1.htm).

## Company investigation

### Business model and operating drivers

Yum China runs and franchises restaurants in mainland China under KFC, Pizza Hut, Taco Bell, Lavazza, Huang Ji Huang and Little Sheep, while also operating food, logistics and e-commerce activities. At September 30, 2026, it had **19,989 restaurants in more than 2,800 cities**, including **14,307 KFCs** and **4,740 Pizza Huts**; approximately 19% of the total system was franchised. [Q3 2026 results, operational highlights and store table](https://www.sec.gov/Archives/edgar/data/1673358/000119312526444429/yumc-ex99_1.htm).

The operating models are:

- **Company-operated restaurants:** Yum China collects the full customer sale and bears food, labor, occupancy, delivery and capital costs.
- **Franchised restaurants:** franchisees generally fund premises, equipment, inventory and local labor. Yum China receives initial fees recognized over the contract term, continuing fees averaging approximately **6% of system sales**, and revenue from selected products and services. Standard KFC and Pizza Hut franchise terms are generally ten years.
- **Other revenue:** supply-chain services, e-commerce, retail products, Lavazza packaged products and other brand-related activities.

Consumers normally pay at purchase or delivery, limiting receivables. Loyalty points and similar incentives create deferred revenue until redeemed or expired. Delivery is fulfilled through Yum China’s own channels and third-party aggregators.

The few drivers most directly controlling owner cash flow are:

1. Same-store transactions and average ticket.
2. Store openings, closures and cannibalization.
3. Company-owned versus franchised mix.
4. Food, labor, occupancy, delivery and platform costs.
5. Store-level capital cost and time to maturity.
6. Franchise fee collections and supply-chain revenue.
7. Corporate expense, KFC licensing cost and taxes.
8. Maintenance/remodeling expenditure and working capital.
9. Acquisition spending, repurchases, dividends and borrowing.

In Q3 2026, system sales grew despite **same-store sales declining 3%**, because transaction growth of approximately 3% and net unit growth offset lower ticket. KFC ticket declined approximately 5%. Delivery reached **54% of KFC company sales** and **53% of Pizza Hut company sales**. This shows that reported growth is currently being carried by traffic, units and digital convenience rather than pricing. [Q3 2026 results, pp.1 and 7–9](https://www.sec.gov/Archives/edgar/data/1673358/000119312526444429/yumc-ex99_1.htm).

### Segment economics

In 2025, KFC operated 11,032 company stores and 1,965 franchised stores. Pizza Hut operated 3,830 company stores and 338 franchised stores.

Derived 2025 unit indicators:

| Indicator | KFC | Pizza Hut | Limitation |
|---|---:|---:|---|
| Company sales | 8,717 | 2,282 | F |
| Average company stores | 10,609.5 | 3,677.5 | D from beginning/end counts |
| Company sales per average store | **$0.822m** | **$0.621m** | D; not same-store AUV |
| Restaurant profit | 1,514 | 292 | F |
| Restaurant profit per average store | **$0.143m** | **$0.079m** | D; before segment/corporate costs |
| Restaurant margin | 17.4% | 12.8% | F |
| Segment operating profit | 1,285 | 183 | F |
| Operating profit / average segment assets | **23.6%** | **19.6%** | D; rough GAAP efficiency measure, not ROIC |

Management reported average new-store capital requirements of approximately **RMB1.3 million for KFC** and **RMB1.0 million for Pizza Hut** in 2025. The filing does not provide audited opening-cohort sales, cash returns, cannibalization or closure rates, so a reliable new-unit payback cannot be independently derived. [2025 10-K, Item 1, MD&A and segment Note 15](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm).

KFC therefore has both higher sales and higher restaurant profit per unit. Pizza Hut’s lower unit profit makes the return on its newly acquired $1.2 billion mainland IP especially dependent on sustained brand economics and royalty savings.

### Industry and competitors

China’s restaurant market remains large and fragmented. The National Bureau of Statistics reported **RMB5,798.2 billion of catering revenue in 2025, up 3.2%**. Yum China’s 10-K cited approximately RMB5,756 billion; I use the later NBS final communiqué. The RMB42.2 billion, or approximately 0.7%, discrepancy likely reflects publication timing or classification, but the filings do not reconcile it. [National Bureau of Statistics of China, “Statistical Communiqué … 2025,” Section V](https://www.stats.gov.cn/english/PressRelease/202602/t20260228_1962661.html).

Competition is based on price, perceived value, taste, menu innovation, convenience, delivery, location and food-safety trust. Small restaurant entry remains easy, while building a nationwide branded chain requires more capital and operational infrastructure. Substitution is high because consumers can move among Western fast food, Chinese quick service, coffee/tea, convenience foods, casual dining and home delivery.

Important disclosed competitors include:

- **McDonald’s China:** more than 8,000 restaurants by November 2026, versus 14,307 KFC locations. Its rapid expansion demonstrates that Yum China does not have exclusive access to attractive cities or scalable franchise capital. [McDonald’s China, November 9, 2026 corporate news](https://www.mcdonalds.com.cn/news/20261109-XIAOFANG).
- **Burger King China:** approximately 1,250 restaurants when RBI and CPE completed their joint venture in February 2026. CPE invested $350 million, and the venture targets more than 4,000 restaurants by 2035. [Restaurant Brands International, February 2, 2026 release](https://www.rbi.com/English/news/news-details/2026/RBI-and-CPE-Complete-Previously-Announced-Joint-Venture-to-Reignite-Growth-at-Burger-King-in-China/default.aspx).
- **Domino’s China / DPC Dash:** 1,550 stores in 75 cities at June 30, 2026. First-half revenue was RMB3.134 billion, store operating margin 12.5%, same-store sales −4.8%, average ticket −9.6%, and new-store payback reported at 14.8 months. Its 235 first-half openings show that Pizza Hut faces a scaled, well-capitalized delivery-focused entrant. [DPC Dash, 2026 Interim Report, HKEX filings](https://www1.hkexnews.hk/search/titlesearch.xhtml?category=0&lang=EN&market=SEHK&stockId=1000176932).
- **Haidilao:** 1,383 restaurants, 2025 revenue of RMB43.225 billion, profit of RMB4.042 billion and 3.9 table turns per day. It competes for casual-dining occasions rather than directly replicating Pizza Hut. [Haidilao, 2025 Annual Results, HKEX, March 24, 2026](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0324/2026032400912.pdf).
- **Luckin Coffee:** 38,909 stores at Q3 2026, quarterly revenue of RMB17.892 billion and 15.4% operating margin. It is primarily an adjacent beverage and breakfast competitor, but its scale, delivery integration and pricing affect KCOFFEE and KFC’s snack occasions. [Luckin Coffee, Q3 2026 results filed with SEC](https://www.sec.gov/Archives/edgar/data/1767582/000110465926121665/tm2628441d1_ex99-1.htm).

Yum China calls KFC the leading quick-service restaurant brand and Pizza Hut the leading casual-dining restaurant brand in China by system sales. No audited, current primary-source market-share percentage was found. Store count and company claims should not be substituted for verified market share.

### Customers, channels and suppliers

No single end customer is material; the customer base consists predominantly of individual restaurant and delivery transactions. The more relevant concentration risks are channels and brands:

- KFC supplies most of group profit.
- Delivery now represents more than half of KFC and Pizza Hut company sales.
- Third-party platforms can influence customer acquisition cost, delivery economics, promotions and access to consumer traffic.
- Franchisees are bound by brand standards and generally ten-year agreements but have bargaining power over whether to renew or fund continued openings.

The company’s supply network includes more than 850 principally China-based independent suppliers, 34 logistics centers and approximately 1,000 supply-chain employees. It uses centralized sourcing, bulk purchasing, quality audits and alternative suppliers. The network served more than 2,500 cities and was designed for expansion toward 5,000 cities. These facts show capability and reach, but the company does not disclose comparative cost per meal, service levels or supplier pricing sufficient to prove an unmatchable cost advantage. [2025 10-K, Item 1, supply-chain discussion](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm).

Fujian Sunner Development is a significant poultry supplier and investee. In 9M26 Yum China purchased **$320 million** from Sunner versus $272 million a year earlier and owed it $44 million at quarter-end. The relationship provides supply familiarity but not disclosed exclusive access. It also exposes Yum China to supplier performance and investment-value risk. [Q3 2026 10-Q, Note 3, pp.10–11](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

Yum China leased more than **16,100 properties**, commonly under 10–20 year terms. Some leases allow termination when restaurants sustain losses, but renewal is generally not assured. Landlords therefore retain site-specific bargaining power.

### Brand and IP relationships

KFC operates under an exclusive mainland China master licence from Yum! Brands. The initial term runs for 50 years from October 31, 2016 and automatically renews for additional 50-year terms if Yum China remains in good standing. Yum China pays a continuing fee of approximately **3% of KFC net system sales** and is subject to operating and development obligations.

In August 2026, Yum China paid approximately **$1.2 billion** to acquire the mainland China Pizza Hut intellectual property from Yum! Brands. The asset was recorded as an indefinite-lived brand asset; the prior royalty obligation ceased. Yum China still licenses Taco Bell and is renegotiating development arrangements after the concept did not reach prior store milestones. [Q3 2026 10-Q, Note 1 p.9 and Note 3 pp.10–11](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm); [amended KFC and Taco Bell master licence agreement](https://www.sec.gov/Archives/edgar/data/1673358/000119312526339048/yumc-ex10_1.htm).

The Pizza Hut purchase price was about **7.86 times 2024 Pizza Hut operating profit**, calculated as `$1,202m ÷ $153m`. This is only a crude pretax comparison: it does not isolate the acquired royalty savings, financing cost, tax effects or brand maintenance requirements.

### Management and capital allocation

Joey Wat has served as chief executive since March 2018. Adrian Ding became CFO in March 2025. Warton Wang has led KFC since 2022, and Jeff Kuai has led Pizza Hut since 2017. [2025 10-K, executive officers, pp.20–21](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm).

From 2023 through 2025, the company deployed:

| Use of cash | 2023–2025 total | Classification |
|---|---:|---|
| Capital expenditure | 2,041 | D |
| Share repurchases, cash-flow statement | 3,006 | D |
| Dividends | 817 | D |

Diluted weighted-average shares declined from **420 million in 2023 to 390 million in 2024, 371 million in 2025 and 348 million in 9M26**. Repurchases therefore materially reduced the denominator rather than merely offsetting SBC.

In 9M26, capital allocation changed sharply: capex was $417 million, repurchases $793 million, dividends $302 million and the Pizza Hut IP purchase $1.202 billion, supported by $1.510 billion of net borrowing. The strategic issue is no longer only the price paid for repurchased stock; it now includes the return on the IP acquisition and refinancing of short-term bridge debt.

The compensation program uses operating-profit growth, same-store sales, new-store development, innovation, relative shareholder return, system sales and ROIC measures. CEO 2025 reported compensation was approximately **$19.6 million**, including $10.7 million of stock awards. The framework incorporates both growth and returns, but management’s less-than-1% beneficial ownership and the scale of annual compensation reduce direct owner alignment. This last sentence is a judgment. [Yum China 2026 proxy, compensation tables and plan metrics](https://www.sec.gov/Archives/edgar/data/1673358/000119312526138943/d97158dpre14a.htm).

### Governance and ownership

The 2026 proxy presented a 12-member board with 11 independent directors and independent chair Fred Hu. Material reported holders included:

- JPMorgan Chase: approximately **28.419 million shares, 8.1%**.
- Principal Financial Group: approximately **20.170 million shares, 5.7%**.
- Joey Wat: **784,850 shares**, less than 1%.
- All directors and executive officers as a group: approximately **1.536 million shares**, less than 1%.

The proxy reported no SEC-defined related-person transaction requiring disclosure from January 1, 2025 through filing. Operational relationships remain important even if they do not meet that definition: KFC pays Yum! Brands its continuing licence fee, and CFO Adrian Ding is a director of supplier/investee Sunner.

KPMG Huazhen issued unqualified opinions on the 2025 financial statements and internal control over financial reporting. Its critical audit matters were restaurant long-lived-asset impairment and transfer pricing. The company disclosed no disagreement with its auditor. [2025 10-K, audit report pp.87–89 and Item 9](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm).

### Litigation and regulation

The material identifiable exposures are:

- **Transfer pricing:** Chinese tax authorities have examined historical 2006–2015 related-party franchise arrangements since 2016. Management cannot reasonably estimate the exposure and says an adverse result could be material.
- **Separation transaction tax:** PRC Bulletin 7 could impose a 10% tax on an indirect transfer associated with the 2016 separation from Yum! Brands. Responsibility is shared under separation agreements, subject to caps. No liability is recorded because management does not consider payment probable and cannot estimate it.
- **Ordinary litigation:** management says other proceedings are not expected to have a material adverse effect, but that is a company assessment rather than a guarantee.
- **Food safety:** national and local food-safety laws permit substantial administrative and criminal penalties, closures and reputational damage.
- **VAT:** the VAT law became effective January 1, 2026. Relevant rates include 13%, 9% and 6%; changes to refund policy have already caused working-capital volatility.
- **Data and cybersecurity:** the PIPL, Data Security Law, Cybersecurity Law and cross-border data rules apply to loyalty, payment, delivery and employee information. Amendments to the Cybersecurity Law became effective January 1, 2026.
- **Employment:** approximately 290,000 employees make wage, benefits and social-insurance compliance financially significant.
- **US listing:** the PCAOB vacated its prior China inspection determination in December 2022, so there is no current HFCAA trading prohibition; the risk would re-emerge if inspection access again failed. The Hong Kong primary listing provides a market-access cushion, not an operating moat.
- **Disclosure:** FASB ASU 2024-03 on expense disaggregation becomes applicable to Yum China’s annual reporting beginning January 1, 2027 and interim reporting in 2028, which should improve cost disclosure.

Source: [Q3 2026 10-Q, Note 15 and Risk Factors/MD&A, pp.27 and 40–47](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

### Outside evidence and contrary leads

Outside sources were used only to identify issues; they did not determine assumptions or probabilities.

- Restaurant-industry reporting describes intensifying local burger/chicken competition and aggressive value pricing. Primary competitor disclosures verify rapid network expansion, but not all press-reported pricing comparisons. [CKGSB, “Fast Food Wars: China’s Battle for Burgers and Chicken”](https://english.ckgsb.edu.cn/knowledge/article/fast-food-wars-chinas-battle-for-burgers-and-chicken/).
- Trade and news reports describe restaurants’ concern about delivery-platform commissions and subsidy campaigns. Yum China’s own 53%–54% delivery mix, declining ticket and platform-linked competitors confirm the relevance of the issue, but Yum China does not disclose channel contribution margins. [Le Monde, October 21, 2026](https://www.lemonde.fr/en/economy/article/2026/10/21/in-china-more-and-more-restaurants-push-back-against-the-dominance-of-delivery-apps_6760591_19.html).
- An anonymous Reddit discussion complained that KFC ordering can be difficult without a Chinese phone number or app flow. This is an unrepresentative lead about digital friction, not established customer evidence. [Reddit, “Why is KFC so hard to order?”](https://www.reddit.com/r/chinalife/comments/1s9lgpy/why_is_kfc_so_hard_to_order/).
- The available public Glassdoor page contained only four anonymous Yum China reviews, too few to establish employee sentiment. [Glassdoor, Yum China reviews](https://www.glassdoor.co.uk/Reviews/Yum-China-Holdings-Reviews-E5416770.htm).

## Required closing tables

### Baseline

| Line | Latest fiscal year 2025 | Current YTD 9M26 | Prior-year YTD 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 11,797 F | 9,886 F | 8,974 F | **12,709 D** |
| Net income attributable to Yum China | 929 F | 864 F | 789 F | **1,004 D** |
| D&A | 448 F | 358 F | 333 F | **473 D** |
| Capital expenditure | 626 F | 417 F | 385 F | **658 D** |
| Working-capital investment | 109 D | (93) D | 8 D | **8 D** |
| SBC expense | 42 F | 33 F | 32 F | **43 D** |
| Operating profit | 1,290 F | 1,246 F | 1,103 F | **1,433 D** |

Source: [2025 10-K, pp.90–92](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm) and [Q3 2026 10-Q, pp.3–5](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm). TTM equals latest fiscal year plus current YTD less prior-year YTD.

### Segments

| Segment | Revenue, 2025 | Revenue, 2024 | Operating income, 2025 | Operating income, 2024 |
|---|---:|---:|---:|---:|
| KFC | 8,871 | 8,509 | 1,285 | 1,192 |
| Pizza Hut | 2,324 | 2,260 | 183 | 153 |
| All Other | 184 | 181 | (1) | (15) |
| Corporate and unallocated | 418 | 353 | (177) | (168) |
| **Consolidated** | **11,797** | **11,303** | **1,290** | **1,162** |

Figures are sourced facts. Revenue is external revenue; All Other also generated intersegment revenue of $750 million in 2025 and $608 million in 2024, eliminated in consolidation. Source: [2025 10-K, Note 15, pp.123–127](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm).

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Exclusive mainland China KFC licence | KFC | Protected IP | Sole lawful use and sublicensing of KFC identity and system in mainland China; supports retained demand and franchise fees | Executed exclusive master licence, trademarks, recipes and operating system; rivals cannot legally offer KFC | Breach, termination, legal invalidation, or non-renewal after the initial term ending October 2066; substitution can erode the benefit without ending the legal right | **Structural**, subject to brand substitution and licence compliance |
| Owned mainland China Pizza Hut IP | Pizza Hut | Protected IP | Sole mainland monetization and removal of the former continuing royalty | Acquired registered IP and associated rights, recorded as an indefinite-lived asset | Invalidation, sale, legal challenge, design-around or destruction of consumer relevance | **Structural**, with brand and concept substitution as erosion channels |
| KFC accumulated brand preference and trust | KFC | Brand, trust and reputation | Retained customer demand and traffic; evidence supports preference but not a quantified price premium | Decades of accumulated customer experience, food-safety trust, localized menu and protected brand identity, reflected in network reach and loyalty participation | Major food-safety failure, local-brand substitution, sustained value disadvantage or consumer-taste change | **Structural**, but economic strength is outcome-sensitive to substitution and execution |
| Pizza Hut accumulated brand preference | Pizza Hut | Brand, trust and reputation | Retained casual-dining and delivery demand; no quantified premium established | Long operating history, accumulated customer familiarity and protected brand identity | Concept aging, superior local pizza/delivery substitutes, food-safety event or sustained value disadvantage | **Structural**, with stronger current imitation/substitution risk than KFC |
| Signed KFC and Pizza Hut franchise agreements | KFC and Pizza Hut | Switching costs and lock-in | Retained continuing fees and product/service purchases during the term | Ten-year contracts, brand-specific store capital, training, processes and standards create monetary and operational exit costs | Contract expiry, non-renewal, default, permitted termination or franchisee failure | **Time-boxed** by each contract; expiry ladder is not disclosed |

Source basis: [2025 10-K, business and franchising discussion](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm); [Q3 2026 10-Q, Notes 1 and 3](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm); [amended master licence agreement](https://www.sec.gov/Archives/edgar/data/1673358/000119312526339048/yumc-ex10_1.htm).

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 19,989-store footprint and claimed system-sales leadership | Result mistaken for cause; scale is an observed result, while well-funded competitors continue to add stores | Unit-growth capacity, cannibalization, occupancy and competitive-risk analysis |
| Central procurement, 34 logistics centers and 850-plus suppliers | Capability claim; no comparative unit-cost evidence shows rivals cannot match it | Restaurant margins, capex, service reliability and supply-chain risk |
| Loyalty membership, digital ordering, AI and customer data | Proprietary-data advantage is unproven; rivals have large apps, delivery data and loyalty systems | Retention, ticket, promotion efficiency, privacy and cybersecurity assumptions |
| Localized menu and flexible store formats | Product merit and operating capability that rivals may imitate | Same-store demand, format economics and execution |
| Large and growing China restaurant market | Market opportunity; attractive growth also draws entrants | Industry-demand and entry assumptions |
| Cash, investments, dual listings and multi-brand breadth | Cushion or diversification; buys time but does not block competition | Funding, liquidity and risk |
| Supplier investments and relationships, including Sunner | Support rivals can generally obtain; no exclusive input right is disclosed | Input reliability, poultry pricing, concentration and investment value |
| First major international QSR position in China | Head start; only the protected licence and accumulated brand preference constitute barriers | Historical explanation and brand durability |
| Food licences and quality-control systems | Regulatory compliance broadly required of competitors, not preferential standing | Operating and regulatory risk |
| Taco Bell, KCOFFEE, Lavazza and other developing concepts | Contingent or unproven; present economics do not demonstrate protected returns | Later outcome probabilities and reinvestment needs |
| 2025 commodity benefits and cost-saving programs | Temporary input support or capability without a proven rival-excluding mechanism | Normalized margins |
| Little Sheep and Huang Ji Huang trademarks | Legal exclusion exists, but no evidence establishes material consumer benefit or superior returns | All Other segment economics, not terminal moat support |
| Reported margins, active members, system sales and retention | Results mistaken for causes unless tied to a protected mechanism | Evidence for operating performance, not independent moat claims |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can same-store sales recover without sacrificing transactions or margin? | Q3 2026 same-store sales declined 3%, transactions rose about 3%, and KFC ticket fell about 5%; delivery exceeded half of sales. [Q3 results, pp.1 and 7–9](https://www.sec.gov/Archives/edgar/data/1673358/000119312526444429/yumc-ex99_1.htm) | Four to six quarters of transactions, ticket, same-store sales, promotion and restaurant-margin data |
| Do lower-tier and franchised openings earn adequate incremental returns without cannibalization? | More than 2,400 net openings are targeted for 2026, with 40%–50% of new KFC/PH units franchised; cohort economics are not disclosed | Opening-cohort AUV, cash-on-cash returns, maturity curves, closure rates, cannibalization and franchisee renewal/default data |
| Will the Pizza Hut IP acquisition earn an adequate return? | $1.202 billion purchase financed during a period of heavy short-term borrowing; price equals about 7.86× 2024 segment operating profit before separating royalty savings. [Q3 10-Q, Notes 1, 3 and 9](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm) | Disclosed royalty savings, incremental tax effects, financing cost, Pizza Hut profit growth, impairment tests and refinancing terms |
| What is the contribution margin of delivery, and how much bargaining power do platforms hold? | Delivery was 54% of KFC and 53% of Pizza Hut company sales, but channel fees, rider expense and promotion economics are undisclosed | Channel-level gross profit, platform commissions, subsidy funding and customer-acquisition/retention data |
| Does the logistics and procurement network create a true comparative cost advantage? | Scale and reach are documented, but comparative cost, fill-rate and waste data are absent | Audited cost per meal, inventory turns, waste, fulfillment reliability and capex comparisons with scaled rivals |
| What is the ultimate tax exposure from transfer pricing and the 2016 separation? | Both matters remain unresolved and cannot be reasonably estimated; adverse transfer-pricing resolution could be material. [Q3 10-Q, Note 15](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm) | Tax-authority settlement, court ruling, reserve, or a disclosed reasonably possible range |
| How much cash is practically available outside mainland China, and on what terms will bridge debt be refinanced? | Cash-like assets exceed debt, but the $1.252 billion bridge facility matures within a year and PRC transfer controls apply | Geographic cash schedule, completed refinancing, covenant package, maturity ladder and after-tax remittance capacity |
| What is Yum China’s current audited market share by category? | Company claims leadership, and store counts support scale, but no audited current percentage was found | Current regulator, industry-association or audited category system-sales data with consistent definitions |
| How durable are KFC and Pizza Hut brand advantages against local value competitors? | Large networks and continued transactions demonstrate preference; falling ticket and rapid competitor expansion show erosion pressure | Independent preference/price-premium data, repeat behavior by cohort, market share and traffic through a full promotional cycle |
| What normalized margin should follow pandemic disruption, commodity changes and the Pizza Hut royalty change? | Five-year operating margins range from 6.57% to 14.07%, but 2021 contains a $628 million gain and 2022 was disrupted; 2026 removes the Pizza Hut royalty only partway through the year | A quarterly bridge separating ticket, commodity, labor, delivery, franchise mix, closures, KFC royalties and Pizza Hut royalty savings |