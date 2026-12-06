# Micron Technology, Inc. (NASDAQ: MU) — Research stage

All amounts are USD millions unless stated otherwise. Labels used throughout:

- **Sourced fact** — reported by the cited source.
- **Derived** — reproduced from cited inputs in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261111T060749Z-94d2/workings/01-research-baseline.ps1).
- **Judgment** — an analytical classification or assumption, not a company-reported fact.

No market quote, analyst estimate, price target, reverse DCF, outcome, or probability enters this research stage.

## Source register

Sources were retrieved on **2026-11-11 between 00:10 and 00:24 CST**.

| ID | Publisher and document | Precise locator |
|---|---|---|
| S1 | SEC, [Micron Technology 2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), filed 2026-10-09 | Cover; Item 1, pp. 6–21; Item 1A; MD&A, pp. 55–65; financial statements, pp. 67–70; Notes 1, 9, 15–17 and 21; legal proceedings |
| S2 | SEC, [Micron Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/723125/000072312526000015/mu-20260528.htm), filed 2026-06-25 | Consolidated statements of operations and cash flows for the nine months ended 2026-05-28 and 2025-05-29 |
| S3 | SEC, [Micron 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312525000028/mu-20250828.htm) | Statements of operations and cash flows; restructuring, patent, inventory, PP&E-disposition and debt-extinguishment disclosures |
| S4 | SEC, [Micron 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312524000027/mu-20240829.htm) | Statements of operations and cash flows; inventory write-down, restructuring, goodwill, litigation and insurance notes |
| S5 | SEC, [Micron 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312522000048/mu-20220901.htm) | Statements of operations and cash flows; Lehi/3D XPoint restructuring, patent, tax and debt-extinguishment disclosures |
| S6 | SEC, [Micron 2025 proxy statement](https://www.sec.gov/Archives/edgar/data/723125/000072312525000038/mu-20251125.htm) | Beneficial ownership; board leadership; related-person transactions; executive compensation; auditor ratification |
| S7 | Micron, [Fiscal Q4 and FY2026 results](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Fiscal-Fourth-Quarter-and-Full-Year-2026-Results/) | FQ1 2027 GAAP guidance table |
| S8 | TrendForce, [2Q26 DRAM industry revenue and market share](https://www.trendforce.com/presscenter/news/20260907-13219.html) | Manufacturer revenue and market-share table |
| S9 | Counterpoint Research, [Global NAND market share](https://counterpointresearch.com/key-takeaways-from-counterpoint-researchs-global-nand-flash-market-share-q2-2026-cinsights/insights/global-nand-memory-market-share) | Q2 2026 vendor-share chart |
| S10 | Samsung Electronics, [Third-quarter 2026 results](https://news.samsung.com/global/samsung-electronics-announces-third-quarter-2026-results) | Device Solutions divisional results |
| S11 | SK hynix, [Q3 2026 business results](https://news.skhynix.com/en/q3-2026-business-results/) | Consolidated revenue, operating profit and long-term-agreement discussion |
| S12 | Kioxia, [FY2025 annual securities report](https://www.kioxia-holdings.com/content/dam/kioxia-hd/en-jp/ir/library/securities/asset/Annual-Securities-Report-FY2025-EN.pdf) | Consolidated results for year ended 2026-03-31 |
| S13 | Sandisk, [Fiscal fourth-quarter and FY2026 results](https://www.sandisk.com/company/newsroom/press-releases/2026/2026-08-05-sandisk-reports-fiscal-fourth-quarter-2026-financial-results) | FY2026 consolidated results |
| S14 | Reuters, republished by Investing.com, [Memory producers pitch long-term AI supply agreements](https://www.investing.com/news/stock-market-news/micron-joins-rivals-pitching-ai-deals-as-cure-for-memorys-boombust-cycle-4761079) | Industry comments concerning durability and renegotiation risk |
| S15 | Glassdoor, [Micron employee reviews](https://www.glassdoor.com/Reviews/Micron-Technology-Reviews-E1648.htm) | Aggregate employee ratings displayed on retrieval date |
| S16 | Tom’s Hardware, [Report on Micron’s Taoyuan construction labor dispute](https://www.tomshardware.com/tech-industry/semiconductors/microns-usd4-5-billion-taoyuan-plant-construction-halted-amidst-labor-dispute-company-and-union-still-havent-reached-agreement-as-latter-asks-for-clearer-profit-sharing-terms) | 2026-11-05 report; not confirmed in a company or regulator filing |

## Valuation date and security

- **Valuation date:** **2026-11-11**; shell time **00:24:23 CST**. **Sourced fact** from `Get-Date`.
- **Legal issuer:** Micron Technology, Inc. **Sourced fact**, S1 cover.
- **Security:** common stock, $0.10 par value, ticker **MU**, listed on the **Nasdaq Global Select Market**. **Sourced fact**, S1 cover.
- The filing identifies one registered common-stock class; there is no disclosed superior-vote founder class. The research and later valuation therefore attach to the common shares traded as MU.
- Shares outstanding were **1,131.423 million on 2026-10-02**. **Sourced fact**, S1 cover.
- The best current diluted denominator is approximately **1,150 million**, Micron’s diluted-share guidance for FQ1 2027. **Sourced fact**, S7 guidance table. It implies **18.577 million** shares above the cover count. **Derived.** Exact valuation-date treasury-method dilution by security is not disclosed, so 1.150 billion is more supportable than pretending to have a security-by-security current count.

## Baseline financial inputs

### TTM construction and subsequent audited update

The mechanical interim TTM is FY2025 plus nine months FY2026 less nine months FY2025. Working-capital investment is:

> −(cash-flow change in receivables + inventory + accounts payable/accruals + other current liabilities)

It excludes customer deposits because those are closer to customer financing than recurring trade working capital; the deposits are instead deducted from excess liquidity. Gross capital expenditure is used without netting government grants.

| Line | FY2025 | 9M FY2026 | 9M FY2025 | TTM to 2026-05-28 |
|---|---:|---:|---:|---:|
| Revenue | 37,378 | 78,959 | 26,063 | **90,274** |
| Net income attributable to Micron/common | 8,539 | 47,268 | 5,338 | **50,469** |
| D&A | 8,352 | 6,862 | 6,203 | **9,011** |
| Gross capex | 15,857 | 19,602 | 10,199 | **25,260** |
| Working-capital investment | 666 | 14,697 | 618 | **14,745** |

The three columns are **sourced facts**, S1–S3 financial statements; each TTM result is **derived**.

The nine-month working-capital consumption is dominated by a **$19,953 million receivables cash outflow**, partly offset by $3,329 million from payables/accruals and $2,139 million from other current liabilities. **Sourced facts**, S2 cash-flow statement. This is consistent with the extraordinary revenue increase rather than an inventory build.

FY2026 was filed before the valuation date and supersedes the interim TTM as the current audited baseline:

| FY2026 audited line | Amount | Classification |
|---|---:|---|
| Revenue | **133,188** | Sourced fact |
| Net income | **84,969** | Sourced fact |
| D&A | **9,503** | Sourced fact |
| Gross capex | **30,712** | Sourced fact |
| Working-capital investment | **15,375** | Derived from S1 cash-flow components |
| Debt issuance | **0** | Sourced fact |
| Debt repayment | **10,043** | Sourced fact |

S1, statements of operations and cash flows, pp. 67–70. FY2026 contained **53 weeks**, compared with 52 in FY2025 and FY2024; comparisons therefore include an extra week. **Sourced fact**, S1 Note 1.

### Owner-cash bridge check

Under the prescribed policy—no SBC add-back, gross capex, and net borrowing included once:

| Period | Net income | + D&A | − capex | − working-capital investment | + net borrowing | Owner cash flow |
|---|---:|---:|---:|---:|---:|---:|
| TTM to 2026-05-28 | 50,469 | 9,011 | (25,260) | (14,745) | (10,395) | **9,080** |
| FY2026 audited | 84,969 | 9,503 | (30,712) | (15,375) | (10,043) | **38,342** |

All results are **derived**. Customer-deposit inflows and government capex grants are not added, avoiding treatment of financing/subsidies as repeatable operating owner cash.

### Six-year history and ratios

| FY | Revenue | Gross margin | Operating margin | Net margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 27,705 | 37.62% | 22.68% | 21.16% | 36.20% | 22.43% | 1.59% | 1.43% |
| 2022 | 30,758 | 45.18% | 31.54% | 28.24% | 39.23% | 23.14% | 4.08% | 1.61% |
| 2023 | 15,540 | (9.11%) | (36.97%) | (37.54%) | 49.40% | 49.91% | 18.73% | 3.58% |
| 2024 | 25,111 | 22.35% | 5.19% | 3.10% | 33.40% | 30.98% | 4.64% | 3.27% |
| 2025 | 37,378 | 39.79% | 26.14% | 22.84% | 42.42% | 22.34% | 1.78% | 2.61% |
| 2026 | 133,188 | 80.72% | 74.59% | 63.80% | 23.06% | 7.14% | 11.54% | 0.96% |

Amounts are **sourced facts** from S1 and S3–S5; ratios are **derived**. The sequence spans a peak, severe memory downturn, and extraordinary shortage/upcycle. It establishes that a single-year margin is not a normalized baseline.

### Current company guidance

For FQ1 2027, Micron guided to:

- Revenue of **$61.5 billion ± $1.5 billion**.
- GAAP gross margin of **85.95%**.
- GAAP operating expense of **$2.31 billion**.
- GAAP diluted EPS of **$37.84 ± $1.00**.
- Approximately **1.15 billion diluted shares**.

These are **company guidance, not research forecasts**, from S7. Micron also expected roughly **$11.5 billion net PP&E capex in FQ1**, about **$25 billion in the first half**, and higher capex in the second half. **Sourced fact**, S1 MD&A p. 59. The company did not publish segment-level guidance.

### Identified unusual and non-recurring items

Positive amounts below are gains or benefits; parenthesized amounts are charges/losses. No normalization is applied in this stage.

| FY | Item and line | Amount | Classification and source |
|---|---|---:|---|
| 2021 | Lehi/3D XPoint restructuring, operating expense/COGS | **(488)** | Sourced fact; includes approximately $435 impairment and $49 inventory charge, S5 restructuring note |
| 2021 | Patent charge, other operating expense | **(128)** | Sourced fact, S5 |
| 2021 | PP&E disposition gain | **24** | Sourced fact, S5 |
| 2021 | Discrete tax benefit | **104** | Sourced fact, S5 tax note |
| 2022 | Restructuring, including Lehi sale loss | **(48)** | Sourced fact, S5 |
| 2022 | PP&E disposition gain | **41** | Sourced fact, S5 |
| 2022 | Debt prepayment/extinguishment loss | **(83)** | Sourced fact, S5 |
| 2023 | Inventory net-realizable-value charges, COGS | **(1,831)** | Sourced fact, S4 inventory note |
| 2023 | Restructuring | **(171)** | Sourced fact; mainly $163 severance and $14 asset charges less other adjustments, S4 |
| 2023 | Goodwill impairment | **(101)** | Sourced fact, S4 |
| 2023 | Litigation settlement | **(68)** | Sourced fact, S4 |
| 2023 | PP&E disposition gain | **54** | Sourced fact, S4 |
| 2023 | Insurance settlements | **228** | Sourced fact; $186 recognized as revenue, S4 |
| 2023 | Manufacturing underutilization costs, COGS | **(382)** | Sourced fact, S4; cyclical rather than necessarily non-recurring |
| 2024 | Lower COGS from sale of previously written-down inventory | **987** | Sourced fact, S3/S4 |
| 2024 | Patent cross-license gain, operating income | **200** | Sourced fact, S3 |
| 2024 | PP&E disposition gain | **59** | Sourced fact, S3 |
| 2024 | Restructuring | **(1)** | Sourced fact, S3 |
| 2024 | Debt prepayment loss | **(1)** | Sourced fact, S3 |
| 2025 | Restructuring | **(39)** | Sourced fact; $30 severance and $9 asset charges, S3 |
| 2025 | Patent charge, other operating expense | **(57)** | Sourced fact, S3 |
| 2025 | Debt prepayment loss | **(59)** | Sourced fact, S3 |
| 2026 | Patent-license charge, other operating expense | **(500)** | Sourced fact, S1 Note 17 |
| 2026 | Debt-prepayment loss, non-operating expense | **(510)** | Sourced fact, S1 debt note |
| 2026 | Conditional government-incentive operating benefit | **901** | Sourced fact, S1 Note 15; recurring eligibility is uncertain, so later normalization must distinguish milestone-linked benefits from permanent unit economics |

The current audited TTM therefore contains at least the **$500 million patent charge**, **$510 million debt loss**, and **$901 million incentive benefit**. Other recurring tax incentives are considered separately rather than called one-offs.

## Balance sheet and excess assets

### Liquidity judgment

| Item | Amount |
|---|---:|
| Cash | 38,364 |
| Short-term marketable investments | 5,070 |
| Long-term marketable investments | 30,019 |
| Total cash and marketable investments | **73,453** |
| Less: customer deposits/contract liabilities | (12,895) |
| Less: noncurrent income taxes payable | (9,820) |
| Less: minimum operating liquidity | (10,000) |
| **Excess liquid assets** | **40,738** |
| Less: debt carrying value | (5,179) |
| **Excess liquidity after debt** | **35,559** |

Cash, investments, deposits, taxes payable and debt are **sourced facts**, S1 balance sheet and Notes 9, 15 and 16. Arithmetic is **derived**.

The **$10 billion minimum operating balance is a judgment**. It is anchored to historical cash plus marketable securities of approximately $10.398 billion in FY2021, $10.978 billion in FY2022, $10.438 billion in FY2023, $9.152 billion in FY2024 and $11.936 billion in FY2025. Micron is now much larger, so this is a floor rather than an assertion that only $10 billion is needed under stress.

Further qualifications:

- Approximately **$5.12 billion** of cash was held by foreign subsidiaries. **Sourced fact**, S1 liquidity note. Excluding all of it as an intentionally severe accessibility stress would reduce excess liquid assets to **$35.618 billion**. **Derived.** It is not established that all foreign cash is trapped.
- **$27 million restricted cash** is already outside the $73.453 billion liquid-asset total.
- Approximately **$1.30 billion nonmarketable equity investments**, mainly AI/technology holdings without readily determinable fair values, are excluded from liquid excess. Their carrying value is not treated as assured realizable value.
- Customer deposits are expected to be repaid primarily during **2029–2031** and cannot simultaneously be treated as excess cash and free funding.

### Debt and commitments

Debt carrying value was **$5.179 billion**, comprising **$2.792 billion notes payable** and **$2.387 billion finance leases**. **Sourced fact**, S1 Note 9.

- Notes payable: no contractual principal maturities in 2027–2031; approximately **$2.808 billion** due in 2032 and later, before $16 million unamortized discount.
- Finance-lease payments: $577 million, $560 million, $500 million, $349 million, $130 million and $659 million for 2027, 2028, 2029, 2030, 2031 and thereafter, less approximately $388 million imputed interest.
- The **$2 billion revolving credit facility due March 2030 was undrawn**.
- Purchase obligations totaled approximately **$10.8 billion**, including $1.3 billion in 2027, $1.8 billion in 2028, $1.4 billion in 2029, $1.1 billion in 2030, $0.8 billion in 2031 and $4.4 billion thereafter.

All are **sourced facts**, S1 Note 9 and commitments note.

## Company investigation

### Business model and operating drivers

Micron sells DRAM, NAND and NOR memory and storage products as components, modules, high-bandwidth memory, managed NAND, multichip packages, client and data-center SSDs, wafers and embedded solutions. Customers include cloud operators, server and storage OEMs, mobile-device makers, PC OEMs, automotive and industrial customers, distributors and retailers. **Sourced facts**, S1 Item 1, pp. 6–13.

Its four current business units are:

| FY2026 segment | Principal customers/products | Revenue | Operating income | Operating margin |
|---|---|---:|---:|---:|
| Cloud Memory Business Unit | Cloud/server DRAM and HBM | 43,085 | 31,225 | **72.47%** |
| Core Data Center Business Unit | Enterprise/data-center storage and SSDs | 37,592 | 29,539 | **78.58%** |
| Mobile and Client Business Unit | Mobile and PC memory/storage | 36,601 | 29,208 | **79.80%** |
| Automotive and Embedded Business Unit | Automotive, industrial and embedded memory | 15,886 | 11,217 | **70.61%** |

Revenue and operating income are **sourced facts**, S1 MD&A; margins are **derived**. Micron announced in December 2025 that it was exiting the consumer portion of its Crucial business while retaining client and channel activities serving strategic customers. **Sourced fact**, S1 segment discussion.

FY2026 product revenue was **$100.679 billion DRAM**, **$31.785 billion NAND**, and **$724 million other**. **Sourced fact**, S1 Note 16. DRAM therefore supplied approximately 75.6% and NAND 23.9% of revenue. **Derived.**

The principal owner-cash drivers are:

1. Bit shipments and product mix, particularly HBM and data-center products.
2. ASP per bit: FY2026 DRAM ASP rose approximately **180%** with bit shipments up in the mid-20% range; NAND ASP rose approximately **200%**, also with mid-20% bit growth. **Sourced facts**, S1 MD&A.
3. Manufacturing cost per bit, driven by node transitions, layer count, wafer yield, fab utilization, materials, labor, assembly and advanced packaging.
4. Capital intensity and timing: fabs operate continuously and carry high fixed costs, making underutilization especially costly.
5. Receivable conversion, customer deposits and inventory discipline.
6. Debt repayment, because net borrowing is part of owner cash under the prescribed definition.

This is fundamentally a price-sensitive, fixed-cost manufacturing model. FY2026 profitability reflects both shipment growth and an exceptional price cycle, not simply a change in physical productivity.

### Contracting, pricing and renewal mechanics

Micron generally sells through direct sales, distributors and retailers. Distributor customers can also carry competing products. Ordinary business commonly uses short-term purchase arrangements; Micron also has strategic multi-year take-or-pay agreements containing binding volumes, fixed or periodically negotiated prices, and in many cases floors or ceilings. It may require customer deposits or letters of credit. **Sourced facts**, S1 pp. 11–13 and Note 16.

At fiscal year-end:

- Remaining performance obligations under these contracts were approximately **$134 billion**.
- Contract liabilities were about **$13 billion**.
- Approximately one-fourth of the performance obligation was expected within the next 12 months, and all within five years.
- Micron held approximately **$7 billion of letters of credit**.
- Variable-price contracts not meeting the accounting definition are excluded from the reported obligation.

These are **sourced facts**, S1 Note 16. The $134 billion is not a forecast or guaranteed accounting revenue: Micron explicitly says the measure is based on committed volume and minimum price, excludes some variable consideration, and is not necessarily indicative of future revenue.

### Industry structure and competition

Memory is concentrated but intensely cyclical:

- TrendForce estimated Q2 2026 DRAM shares of **39.4% Samsung, 24.9% SK hynix and 23.3% Micron**—87.6% combined. **Outside estimate**, S8.
- Counterpoint estimated Q2 2026 NAND shares of approximately **28% Samsung, 19% SK hynix, 15% Micron, 14% Kioxia, 14% YMTC and 11% Sandisk**, subject to rounding. **Outside estimate**, S9.
- Micron identifies Samsung, SK hynix, Kioxia, Sandisk, CXMT and YMTC among its main competitors. Some have greater resources, lower reported costs, government support or broader product portfolios. **Sourced fact**, S1 competition section.
- Micron reports annual ASP changes over the last five years ranging from an increase of about **200%** to a decline of about **50%**. **Sourced fact**, S1 risk factors.

Competitor results confirm that FY2026’s economics were not unique to Micron. Samsung’s Device Solutions division and SK hynix reported record Q3 2026 profitability, while Kioxia and Sandisk reported very strong FY2026 results. **Sourced facts**, S10–S13. Cross-company margins are not perfectly comparable—Samsung’s division includes non-memory operations and accounting periods/currencies differ—but the simultaneous surge is strong evidence of an industry pricing event rather than a Micron-only margin moat.

Entry is difficult because leading-edge fabs, process development and customer qualification require very large sunk investment. It is not impossible: Micron itself identifies government-supported Chinese suppliers and new capacity as threats. Substitution includes HDDs for less latency-sensitive storage, product redesign that reduces memory content, and alternative architectures if elevated pricing persists. DRAM and NAND are standards-based enough that customers often qualify more than one supplier.

### Customers and bargaining power

- No customer represented 10% or more of FY2026 revenue. One customer represented **17% in FY2025**, primarily in CMBU, and one represented **10% in FY2024**. **Sourced fact**, S1 Note 21.
- The top ten customers collectively represented approximately half of FY2026 revenue.
- Approximately **60% of FY2026 revenue was associated with the data-center end market**. **Sourced fact**, S1 risk factors.
- Historically, Micron reported no material receivable-credit losses. That does not eliminate future counterparty risk given the much larger FY2026 receivable balance.
- Customers ordinarily possess material bargaining power through standardized interfaces, large-volume procurement, multi-sourcing and distributors that carry rivals. Scarcity and the new take-or-pay agreements shifted some power toward Micron, but only for the contractual terms and periods actually enforceable.
- Micron discloses risks from customer over-ordering, elevated channel inventory, inability to meet contracted supply, customer default and litigation over contractual remedies. **Sourced fact**, S1 risk factors.

Reuters reported industry skepticism that long-term memory agreements will fully eliminate the cycle because stressed counterparties can seek renegotiation or abandon commitments. **Outside judgment**, S14. The filing verifies that the agreements are binding and supported by deposits/letters of credit, but it also verifies enforcement and default risks. The contracts reduce exposure; they do not make the obligations equivalent to cash.

### Suppliers and geography

Micron generally seeks multiple suppliers but identifies limited or sole sources for some chemicals, silicon wafers, gases, photoresists, equipment, controllers, foundry services, assembly services and utilities. Photolithography equipment can effectively depend on one supplier. Many supply arrangements do not guarantee long-term capacity or price. **Sourced facts**, S1 supply-chain and risk sections.

This creates supplier bargaining power in advanced lithography, packaging, specialty materials and utilities. Customer deposits improve funding but do not solve bottlenecks in equipment or labor.

FY2026 geography:

- Revenue by customer headquarters included approximately **$91.323 billion United States**, $16.950 billion Taiwan, $8.338 billion mainland China and $6.289 billion Hong Kong.
- Major long-lived assets included approximately **$27.613 billion Taiwan**, $14.463 billion United States, $12.345 billion Singapore and $7.247 billion Japan.
- About **70% of products were shipped outside the United States**, while approximately one-third of revenue came from customers headquartered outside the United States.

These are **sourced facts**, S1 geographic note and risk factors. The difference between shipment destination and customer-headquarters geography matters; neither measure alone captures operational exposure.

### Unit economics and returns on capital

Micron does not disclose enough per-bit ASP, cost, wafer yield, packaging yield or installed-capacity data to calculate reliable physical-unit economics. This is a material limitation.

For each FY2026 revenue dollar, Micron generated:

| Measure per $1 revenue | Amount |
|---|---:|
| Gross profit | **$0.8072** |
| Operating income | **$0.7459** |
| Net income | **$0.6380** |
| Gross capex | **$0.2306** |
| Working-capital investment | **$0.1154** |
| D&A | **$0.0714** |
| SBC expense | **$0.0096** |

All are **derived** from S1. These figures describe the extraordinary FY2026 price environment, not normalized unit margins.

A reproducible pretax operating-return proxy uses average:

> net PP&E + receivables + inventory + other current assets − payables/accruals − other current liabilities.

| FY | Average net operating capital | Operating income | Pretax return proxy |
|---|---:|---:|---:|
| 2024 | 46,144.5 | 1,304 | **2.83%** |
| 2025 | 50,714.0 | 9,770 | **19.26%** |
| 2026 | 69,092.5 | 99,340 | **143.78%** |

Amounts come from S1 and S3; returns are **derived**. This is not a company-reported ROIC and omits tax, capitalized R&D distinctions, government-funded PP&E and other adjustments. Its main use is to demonstrate how price overwhelms returns on approximately the same manufacturing base during the cycle.

System products can have higher controllers, firmware, qualification and support costs than commodity components. Micron states that these products need adequate premiums to compensate for longer design cycles and greater support requirements. **Sourced fact**, S1 risk factors.

### Management and capital allocation

Sanjay Mehrotra has served as CEO since 2017 and as chair since 2025; he previously co-founded and led SanDisk. Manish Bhatia became president and COO in August 2026, Scott DeBoer president and chief technology/product officer, and Mark Murphy has served as CFO since 2022. **Sourced facts**, S1 executive-officer section.

| FY | Capex | Debt issued | Debt repaid | Buybacks | Dividends |
|---|---:|---:|---:|---:|---:|
| 2021 | 10,030 | 1,188 | 1,520 | 1,200 | 0 |
| 2022 | 12,067 | 2,000 | 2,032 | 2,432 | 461 |
| 2023 | 7,676 | 6,716 | 761 | 425 | 504 |
| 2024 | 8,386 | 999 | 1,897 | 300 | 513 |
| 2025 | 15,857 | 4,430 | 4,619 | 0 | 522 |
| 2026 | 30,712 | 0 | 10,043 | 650 | 610 |

**Sourced facts**, S1 and S3–S5 cash-flow statements.

The record is mixed:

- Micron invested heavily throughout the cycle, including $7.676 billion of capex during loss-making FY2023.
- The largest six-year repurchase, **$2.432 billion**, occurred in profitable FY2022 before the FY2023 downturn. **Judgment:** this is evidence that repurchase timing has not been demonstrably countercyclical.
- Micron issued **$6.716 billion debt in FY2023**, then repaid a combined $16.559 billion in FY2025–2026. **Derived.** FY2026 deleveraging was substantial.
- The company acquired the Tongluo fab for approximately **$1.8 billion** in March 2026. **Sourced fact**, S1 acquisitions/PP&E discussion.
- In October 2026 the board increased the remaining repurchase authorization to approximately **$35.16 billion**, effective December 9, without an expiration. Execution remains subject to CHIPS Act restrictions. **Sourced fact**, S1 equity note.

FY2025 CEO compensation was approximately **$30.94 million**, including $25.36 million stock awards. Performance shares weighted 25% to HBM3E measures, 25% to data-center SSD measures and 50% to relative total shareholder return, with a cap if absolute TSR is negative. **Sourced facts**, S6 compensation tables.

**Judgment:** product-share and bit-shipment targets align management with strategic ramps but can reward volume independent of through-cycle return. The TSR component adds an owner-oriented check but does not directly measure normalized return on invested capital.

### Government support and taxes

Micron had received or earned capital incentives that reduced PP&E by approximately **$10.93 billion**, including $6.43 billion related to FY2026 activity. FY2026 operating income included a **$901 million** government-incentive benefit. **Sourced facts**, S1 Note 15.

The U.S. CHIPS award provides up to approximately **$6.4 billion direct grants**, of which around $4.9 billion remained unrecognized. It is conditional on milestones and contains clawbacks, foreign-expansion restrictions, buyback limitations and upside-sharing provisions. Micron also benefits from a 35% investment tax credit and has incentive commitments associated with India and Japan. **Sourced facts**, S1 Note 15.

These programs lower Micron’s effective capital cost, but competitors receive comparable state support. They are therefore funding support, not by themselves a competitive moat.

FY2026’s effective tax rate was approximately **14.8%**. Singapore incentives reduced tax by approximately $11.22 billion, substantially offset by roughly $9.03 billion of Pillar Two tax, for a net benefit around $2.21 billion. Incentive periods expire at various dates through 2034. **Sourced facts**, S1 tax note. Later normalization must not treat the gross Singapore benefit without the offsetting minimum-tax obligation.

### Governance and ownership

The latest filed proxy predates the FY2026 annual meeting cycle, so ownership figures are stale relative to the valuation date:

- Vanguard: **8.4%**.
- BlackRock: **7.6%**.
- Capital World Investors: **6.3%**.
- Sanjay Mehrotra: approximately **1.084 million shares**, under 1%.
- All directors and executive officers: approximately **2.686 million shares**, under 1%.

**Sourced facts as of 2025-10-31**, S6 ownership table.

At the latest proxy, nine of ten directors were independent. CEO and chair roles were combined, with a lead independent director. The company reported no related-person transaction requiring disclosure since the beginning of FY2025. **Sourced facts**, S6.

PwC issued unqualified opinions on the FY2026 financial statements and internal control over financial reporting. The 10-K cover discloses no correction of a material error or required recovery analysis. **Sourced facts**, S1 auditor report and cover. PwC has served as auditor since 1984; **judgment:** long tenure is a governance-monitoring item, not evidence of a reporting defect.

### Litigation, regulation and unresolved outside leads

Material current matters include:

- Micron settled the Netlist disputes and entered a license on **2026-10-05**. **Sourced fact**, S1 subsequent legal disclosure.
- In the BeSang matter, a 2025 finding of no infringement is on appeal.
- YMTC has actions in the United States, China, the United Kingdom and Germany. On 2026-10-06 a Munich court issued a cease-and-desist ruling concerning accused 3D NAND products in Germany; Micron appealed. **Sourced fact**, S1 legal proceedings. This is direct evidence that patent portfolios are contested rather than absolute.
- Private DRAM antitrust cases filed in June and July 2026 allege supply restriction and price coordination. Micron contests the claims; exposure is not presently quantifiable. **Sourced fact**, S1.
- Challenges to environmental permits for the proposed New York fab were filed in January and July 2026. **Sourced fact**, S1.
- China’s CAC restriction announced in 2023 continues to prevent Chinese critical-information-infrastructure operators from purchasing Micron products and can affect indirect sales. **Sourced fact**, S1.
- Export controls, sanctions, tariffs, chemical/environmental rules, power and water regulation can alter fab economics or access to customers.

Micron’s 10-K also says unions were in formal mediation and had publicly demanded changes to incentive structures; a strike could interrupt fabs and contractual delivery. **Sourced fact**, S1 labor risk. S16 subsequently reported that construction at a Taoyuan expansion was paused while existing operations continued. That report had no company filing or regulator confirmation located by the valuation date, so the construction stoppage remains an **unverified outside lead**, not a sourced operating fact.

Glassdoor displayed an aggregate rating around **3.8/5** from roughly 8,000 reviews, including approximately 3.5 for work-life balance and management. **Outside, self-selected evidence**, S15. It can point toward retention or management questions but cannot establish productivity, culture quality or labor-turnover economics.

## Competitive-advantage assessment

Only four current mechanisms meet the requested moat test. None eliminates the memory cycle.

The strongest evidence against durability is:

- Rival entry and state support attack efficient scale.
- Standardized interfaces, multi-sourcing and open industry standards attack customer captivity.
- Contract default, renegotiation, over-ordering and Micron’s own delivery risk attack the take-or-pay barrier.
- Patent expiry, design-around, cross-licensing and adverse litigation attack protected IP.
- Product transitions and rival qualification attack platform-specific switching costs.

No separate moat is assigned to FY2026 margins, market share, AI demand, technology-node claims, government grants, management expertise, liquidity, product breadth or current shortages.

## Required concluding tables

### Baseline

The table preserves the required mechanical TTM while showing that the later audited FY2026 filing is the current valuation-date baseline.

| Line | Latest fiscal year FY2025 | Current YTD 9M FY2026 | Prior-year YTD 9M FY2025 | TTM to 2026-05-28 | Current audited FY2026 |
|---|---:|---:|---:|---:|---:|
| Revenue | 37,378 | 78,959 | 26,063 | **90,274** | **133,188** |
| Net income | 8,539 | 47,268 | 5,338 | **50,469** | **84,969** |
| D&A | 8,352 | 6,862 | 6,203 | **9,011** | **9,503** |
| Gross capex | 15,857 | 19,602 | 10,199 | **25,260** | **30,712** |
| Working-capital investment | 666 | 14,697 | 618 | **14,745** | **15,375** |

Columns through TTM use S1–S3. The final column uses S1. Filing inputs are **sourced facts**; working-capital investment and TTM results are **derived**.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Binding strategic take-or-pay agreements | Switching costs and lock-in | Retained demand, volume commitment and minimum/fixed-price protection; prospective reduction in spot-cycle exposure | Legally binding volumes, deposits of about $12.9bn, about $7bn letters of credit and contractual remedies; S1 Note 16 | Contract expiry—reported obligations are due within five years and deposits mainly 2029–2031—or default, renegotiation, unenforceability, litigation, over-ordering or Micron delivery failure | **Time-boxed** |
| Customer-qualified and co-designed HBM, SSD, automotive and managed-NAND platforms | Switching costs and lock-in | Retained platform demand and reduced price-only procurement; possible premium where performance/support matters | Customer design work, firmware/controller integration, testing, qualification time and system-validation cost; S1 Item 1 and risk factors | Next product/platform generation, requalification, open-standard commoditization, rival qualification or customer redesign | **Time-boxed by platform** |
| Leading-edge fab scale in a concentrated memory market | Efficient scale and entry deterrence | Ability to spread fab, process-development, R&D and qualification costs across high bit volume; lower unit cost than a subscale entrant and greater ability to survive downturns | Large sunk 300mm-fab investment, continuous node spending, fixed-cost utilization needs and lengthy yield/qualification ramps; S1 manufacturing section; outside concentration checks S8–S9 | Subsidized CXMT/YMTC or another entrant reaches comparable scale/yield; new architecture reduces fab advantage; chronic oversupply destroys scale returns | **Structural, but contested** |
| Issued patent and trade-secret portfolio | Protected IP | Freedom to operate, exclusion/cross-license leverage and lower risk of paying all third-party royalties | More than 62,000 granted patents, including about 15,500 active U.S. and 8,000 active foreign patents, plus documented trade-secret controls; S1 IP section | Individual expiries through 2045, invalidation, adverse judgment, design-around, theft, employee leakage or replacement technology; current litigation shows active challenge | **Time-boxed/rolling** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| HBM4, HBM4E, 1-gamma and other current performance claims | Product merit that rivals can match; future qualifications are contingent | Product-specific evidence and later outcome probability, only after customer qualification/yield evidence |
| Planned 1-delta nodes and new U.S./Asia fabs | Contingent or unproven | Capital needs, execution risk and later outcome probability |
| Process expertise, talent, manufacturing culture and $5.65bn R&D spending | Capability claim without public comparative proof that rivals cannot match cost, yield or cycle time | Execution risk; nowhere in terminal economics until comparative results exist |
| AMBYX manufacturing/test data | Proprietary tool, but no evidence rivals lack comparable factory data or that it creates a measured durable cost gap | Possible process-efficiency evidence if comparative results become available |
| AI and data-center demand | Market opportunity that attracts capacity and entrants | Industry demand and outcome probability, not a barrier |
| FY2026 80.7% gross margin and 74.6% operating margin | Result mistaken for cause; competitors also reported extraordinary profits | Baseline/cycle evidence only |
| Revenue growth, market share, installed capacity and $134bn RPO | Result mistaken for cause | Contract terms support the lock-in moat; the numerical result itself does not |
| Current memory shortage and competitor delays | Head start or rival weakness | Near-term industry conditions, not terminal advantage |
| Cash, investments, low net debt and segment breadth | Cushion or diversification | Funding resilience and balance-sheet adjustment |
| CHIPS grants, investment credits, Japan/India support and customer financing | Support rivals can obtain; also conditional and subject to clawback | Funding and capex burden; customer deposits additionally support contractual lock-in |
| Micron name and automotive reputation | Brand claim without a measured price premium or preference independent of qualification costs | Possible customer evidence; currently nowhere as a separate moat |
| Direct sales and distributors | Rivals access similar OEM and distributor channels; distributors carry competing products | Customer concentration and bargaining power |
| JEDEC/industry standards and ecosystem participation | Open standards allow rivals and customer multi-sourcing; no network effect demonstrated | Reduces integration friction but also weakens lock-in |
| Product breadth and geographic diversification | Cushion/diversification, not an exclusionary barrier | Risk distribution and funding resilience |
| Government restrictions on rivals | Head start/support rather than a proprietary barrier; rules can change | Regulatory and geopolitical risk |
| Declining input cost or accessible capital markets | Support rivals can obtain | Industry cost and funding assumptions |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What volumes, products, counterparties, annual price floors/ceilings and termination rights sit inside the $134bn obligation? | S1 discloses aggregate RPO, deposits, letters of credit and broad terms but not customer-level economics | Contracts or customer filings; annual realized price/volume; deposit allocation; disclosure of defaults, amendments and damages |
| How much of Micron’s cost per bit and yield advantage is real relative to Samsung, SK hynix, CXMT and YMTC? | S1 describes process progress and cost drivers but does not publish comparable per-bit cost, wafer yield or packaging yield | Audited product-level cost/bit and yield data or reliable comparable technical/teardown evidence |
| Do long-term agreements preserve floors during a true oversupply/downturn? | Agreements are legally binding, but S1 identifies default, over-ordering, litigation and delivery risks; S14 raises renegotiation as an outside concern | Performance through the next industry downcycle, including collections, amendments and enforcement outcomes |
| How much HBM4/HBM4E capacity is customer-qualified, at what packaging yield and economic premium? | Company disclosures establish product development and demand but not sufficient customer-by-customer volume/yield economics | Named customer qualifications, shipped mix, packaging yields, ASP/bit and incremental capex disclosures |
| What returns will the New York, Idaho, Taiwan, Japan and India investments earn after grants? | S1 reports major commitments, grants, restrictions and milestone conditions but not project-level returns | Ramp dates, utilization, grant receipts/clawbacks, capex per bit and project-level operating contribution |
| How quickly can Chinese DRAM/NAND competitors reach comparable scale, yield and customer qualification? | S1 identifies CXMT/YMTC and state support as risks; S9 estimates YMTC already has meaningful NAND share | Verified capacity, node, yield, customer-qualification and unit-cost data |
| How durable is approximately 60% data-center exposure, and who are the economically significant customers below the 10% threshold? | S1 reports end-market concentration, top-ten concentration and prior single-customer dependence but not identities or credit profiles | Named-customer and contract disclosures, customer inventories, receivable aging and counterparty financial condition |
| Will Taiwan labor mediation affect construction, production or contract delivery? | S1 confirms mediation and incentive disputes; S16 reports a construction pause but no primary confirmation was located | Micron or regulator filing, union settlement, verified construction restart and production-volume data |
| How accessible is the $5.12bn foreign cash and when is the $9.82bn Pillar Two obligation payable? | S1 quantifies the balances but does not provide a complete cash-by-jurisdiction or annual payment schedule | Jurisdictional cash/repatriation disclosure and a dated minimum-tax payment schedule |
| Can Micron sustain returns without treating conditional subsidies and deposits as recurring owner earnings? | Gross capex was $30.712bn; FY2026 included a $901m incentive benefit and substantial customer deposits, S1 | Multi-year owner cash calculated before new deposits and conditional grants, paired with actual capital required per incremental bit |

The decisive research finding is that Micron now has stronger contractual customer captivity and a substantially improved balance sheet, but its extraordinary current margins remain dominated by industry pricing and fixed-cost operating leverage. Only contractual lock-in, platform qualification, efficient-scale entry deterrence and issued IP satisfy the present-tense moat test; each has identifiable erosion channels that the weigh stage must test.