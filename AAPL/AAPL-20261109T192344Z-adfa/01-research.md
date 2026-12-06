# Apple Inc. (NASDAQ: AAPL) — Research Stage

## Scope, security and valuation date

**Valuation date:** November 9, 2026, obtained with PowerShell `Get-Date` in America/Chicago.

**Security:** AAPL is Apple Inc.’s single class of common stock, par value $0.00001 per share, listed on the Nasdaq Stock Market. Each share has one vote. The analysis therefore attaches to the common stock traded as AAPL; there is no separate superior-voting class. **[Sourced fact]** [Apple FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), cover page; [Apple 2026 proxy](https://www.sec.gov/Archives/edgar/data/320193/000130817926000008/aapl014016-def14a.htm), p.14; retrieved November 9, 2026, 13:20–13:52 CST.

The latest financial statement is Apple’s audited Form 10-K for the 52 weeks ended September 26, 2026, filed November 3, 2026. There was no FY2027 10-Q by the valuation date. The latest interim reviewed was the quarter ended June 27, 2026; the subsequent 10-K supersedes it and revealed no conflicting historical amounts. **[Sourced fact]** [Apple FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm), pp.6–17; retrieved November 9, 2026, 13:52 CST.

Amounts below are USD millions unless specified. Labels are:

- **S:** sourced fact.
- **D:** derived from stated sourced inputs.
- **J:** judgment.

The calculations are reproduced in [01-research-aapl-baseline.ps1](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261109T192344Z-adfa/workings/01-research-aapl-baseline.ps1). The script first verifies decimal arithmetic using \(100/(1.10^2)=82.6446\).

## Baseline financial inputs

### Trailing twelve months

Because the newest filing is a fiscal-year report rather than an interim report, there is no newer FY2027 YTD period to append. The economically correct TTM is therefore FY2026 itself. To preserve and recheck the requested three-figure roll-forward, the calculation uses the last annual base before the current period:

\[
FY2025 + FY2026\ 52\ weeks - FY2025\ 52\ weeks = FY2026\ TTM
\]

This avoids inventing zero-valued FY2027 filing data.

| Line | FY2025 roll-forward base | FY2026 current 52 weeks | FY2025 comparable 52 weeks | TTM | Classification |
|---|---:|---:|---:|---:|---|
| Revenue | 416,161 | 478,834 | 416,161 | **478,834** | S inputs; D result |
| Net income | 112,010 | 132,175 | 112,010 | **132,175** | S; D |
| D&A | 11,698 | 13,423 | 11,698 | **13,423** | S; D |
| Capital expenditure | 12,715 | 9,041 | 12,715 | **9,041** | S; D |
| Broad working-capital/timing investment | 25,000 | 14,858 | 25,000 | **14,858** | S cash-flow components; D |

Sources: [Apple FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), Consolidated Statements of Operations p.32 and Cash Flows p.36; [Apple FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm), Statements of Operations and Cash Flows; retrieved November 9, 2026, 13:20–13:30 CST.

“Working-capital/timing investment” is broader than textbook receivables-plus-inventory-minus-payables. It includes the cash-flow statement changes in accounts receivable, vendor non-trade receivables, inventory, other operating assets, accounts payable and other operating liabilities. That is the most reproducible public-data bridge, but the FY2025 and FY2026 figures contain settlement and accrual timing that should not automatically be forecast as permanent reinvestment.

### Five-year profitability history

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | Effective tax rate |
|---|---:|---:|---:|---:|---:|
| 2022 | 394,328 | 43.31% | 30.29% | 25.31% | 16.2% |
| 2023 | 383,285 | 44.13% | 29.82% | 25.31% | 14.7% |
| 2024 | 391,035 | 46.21% | 31.51% | 23.97% | 24.1% |
| 2025 | 416,161 | 46.91% | 31.97% | 26.92% | 15.6% |
| 2026 | 478,834 | 48.79% | 33.01% | 27.60% | 17.0% |

All dollar figures are **S**; ratios are **D**. The apparent FY2024 net-margin decline was a tax event rather than operating deterioration. Sources: [Apple FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019324000123/aapl-20240928.htm), pp.22–23, 29 and 39–40; [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), pp.25–26 and 32; retrieved November 9, 2026, 13:20–13:32 CST.

Product gross margin rose from 36.3% in FY2022 to 39.3% in FY2026; Services gross margin rose from 71.7% to 76.2%. The FY2026 margins were 39.28% and 76.19% using exact reported amounts. Services mix increased from 19.81% of revenue in FY2022 to 25.75% in FY2026, although it fell from 26.23% in FY2025 because iPhone revenue grew faster. **[S and D]**

### Reinvestment, D&A, working-capital timing and SBC

| FY | Capex | Capex/revenue | D&A | D&A/revenue | WC/timing investment | WC/revenue | SBC | SBC/revenue | R&D/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 10,708 | 2.72% | 11,104 | 2.82% | (1,200) | (0.30%) | 9,038 | 2.29% | 6.66% |
| 2023 | 10,959 | 2.86% | 11,519 | 3.01% | 6,577 | 1.72% | 10,833 | 2.83% | 7.80% |
| 2024 | 9,447 | 2.42% | 11,445 | 2.93% | (3,651) | (0.93%) | 11,688 | 2.99% | 8.02% |
| 2025 | 12,715 | 3.06% | 11,698 | 2.81% | 25,000 | 6.01% | 12,863 | 3.09% | 8.30% |
| 2026 | 9,041 | 1.89% | 13,423 | 2.80% | 14,858 | 3.10% | 13,789 | 2.88% | 9.56% |

Sources: the cash-flow statements and operating-expense notes of Apple’s [FY2022](https://www.sec.gov/Archives/edgar/data/320193/000032019322000108/aapl-20220924.htm), [FY2023](https://www.sec.gov/Archives/edgar/data/320193/000032019323000106/aapl-20230930.htm), [FY2024](https://www.sec.gov/Archives/edgar/data/320193/000032019324000123/aapl-20240928.htm), [FY2025](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm) and [FY2026](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) Forms 10-K; retrieved November 9, 2026, 13:20–13:32 CST.

The FY2026 working-capital/timing investment reconciles as follows, with cash inflows positive:

| Cash-flow component | FY2026 |
|---|---:|
| Accounts receivable | (3,994) |
| Vendor non-trade receivables | (6,716) |
| Inventory | (8,905) |
| Other operating assets | (21,117) |
| Accounts payable | 12,171 |
| Other operating liabilities | 13,703 |
| Net cash effect | **(14,858)** |
| Investment convention | **14,858** |

The large other-assets and other-liabilities movements make a simple revenue-ratio forecast unreliable. More detailed public disaggregation is missing.

### Revenue by product and service category

| FY | iPhone | Mac | iPad | Wearables, Home & Accessories | Services |
|---|---:|---:|---:|---:|---:|
| 2022 | 205,489 | 40,177 | 29,292 | 41,241 | 78,129 |
| 2023 | 200,583 | 29,357 | 28,300 | 39,845 | 85,200 |
| 2024 | 201,183 | 29,984 | 26,694 | 37,005 | 96,169 |
| 2025 | 209,586 | 33,708 | 28,023 | 35,686 | 109,158 |
| 2026 | 254,098 | 37,929 | 27,929 | 35,577 | 123,301 |

**[Sourced facts]** Apple reports product categories but not product operating profit, units, ASPs, service ARPU, churn or service-category revenue. That prevents a reliable iPhone contribution margin, customer lifetime value or cohort-retention calculation.

### Geographic segments

Apple’s reportable segments are geographic, not product-based.

| FY | Americas | Europe | Greater China | Japan | Rest of Asia Pacific |
|---|---:|---:|---:|---:|---:|
| 2022 | 169,658 | 95,118 | 74,200 | 25,977 | 29,375 |
| 2023 | 162,560 | 94,294 | 72,559 | 24,257 | 29,615 |
| 2024 | 167,045 | 101,328 | 66,952 | 25,052 | 30,658 |
| 2025 | 178,353 | 111,032 | 64,377 | 28,703 | 33,696 |
| 2026 | 198,083 | 127,604 | 82,378 | 30,908 | 39,861 |

| Segment operating income/(loss) | FY2024 | FY2025 | FY2026 |
|---|---:|---:|---:|
| Americas | 67,656 | 72,480 | 86,008 |
| Europe | 41,790 | 47,739 | 58,098 |
| Greater China | 27,082 | 26,917 | 35,326 |
| Japan | 12,454 | 13,955 | 14,650 |
| Rest of Asia Pacific | 13,062 | 14,586 | 18,386 |
| Corporate | (38,828) | (42,627) | (54,405) |
| Consolidated operating income | **123,216** | **133,050** | **158,063** |

Corporate includes R&D and general and administrative expenses, so unallocated segment operating margins overstate fully burdened economics. **[Sourced fact and interpretation]** [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), Note 14, pp.51–53.

### Current management guidance

This is management’s December-quarter FY2027 guidance, not an assumption adopted for valuation:

| Metric | Management guidance |
|---|---:|
| Year-over-year revenue growth | 7%–10% |
| Services growth | 8%–9% |
| Gross margin | 45%–46% |
| Operating expenses | $20.4–$20.8 billion |
| Other income/(expense) | Approximately $300 million, excluding minority-investment mark-to-market |
| Tax rate | Approximately 17% |

**[Sourced management statement]** Apple FY2026 Q4 earnings call, CFO outlook remarks beginning “For the December quarter,” hosted in the [Q4 FY2026 transcript](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/); retrieved November 9, 2026, 13:35 CST. The transcript is not itself SEC-filed, so the exact guidance should be checked against the next filing before use.

## Non-recurring items and normalization record

| Period | Item | Reported amount and line | Treatment |
|---|---|---|---|
| FY2024 | EU State Aid tax decision | $10,246 tax charge in income-tax provision | Add back to reported NI of $93,736 for normalized NI of **$103,982**. S inputs; D normalization. |
| FY2025 | State Aid-related tax impact | $486 tax benefit in income-tax provision | Remove from reported NI of $112,010 for normalized NI of **$111,524**. S inputs; D normalization. |
| FY2025/FY2026 | EU DMA anti-steering fine | €500 million decision; Apple appealed | Fine amount is S, but Apple does not separately disclose the income-statement line, recognition period or tax effect. No numerical normalization applied. |
| FY2026 Q4 | Tariff refunds reducing product cost of sales | Company said roughly one percentage point of Q4 gross margin and about $0.05 of EPS; annual exact amount not disclosed | Approximately $1,145 pretax using $114.5 billion Q4 revenue, or approximately $730 million after tax using the diluted-share proxy. Both are D estimates, not filing facts, and are not substituted for the missing exact annual amount. |
| FY2026 | Legal settlements | Apple said Q4 settlements were not material individually or in aggregate | Amount and line undisclosed; no adjustment possible. |

State Aid sources: [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019324000123/aapl-20240928.htm), pp.39–40, including release of the €15.8 billion escrow and the tax reconciliation; [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm), p.40. DMA source: [European Commission, “Commission finds Apple and Meta in breach of the Digital Markets Act”](https://digital-strategy.ec.europa.eu/en/news/commission-finds-apple-and-meta-breach-digital-markets-act), anti-steering decision and €500 million fine. Tariff and settlement sources: FY2026 10-K, pp.20, 24 and 26, and the FY2026 Q4 call.

Review of the five annual filings found no separately quantified material restructuring, impairment, or gain/loss on a business sale requiring another adjustment. That means no separately disclosed amount was identified; it does not establish that no smaller such expense occurred within aggregated lines.

## Owner cash-flow bridge

The unnormalized FY2026 bridge required by policy is:

| Item | Amount |
|---|---:|
| Net income attributable to common | 132,175 |
| Add: D&A | 13,423 |
| Less: capex | (9,041) |
| Less: broad WC/timing investment | (14,858) |
| Less: other identified reinvestment | — |
| Add: net borrowing | (18,307) |
| **Owner cash before unidentified other investing** | **103,392** |

**[S inputs; D result]**

Net borrowing is negative because Apple repaid $12,396 of term debt and reduced commercial paper by a net $5,911, with no new term issuance. SBC is already expensed in net income and is not added back.

The investing statement contains a further $2,389 net “other” outflow whose composition is not sufficiently disclosed to identify it as operating reinvestment. A conservative sensitivity treating all of it as reinvestment produces **$101,003**, but this is not the central bridge. The tariff refund also means reported FY2026 owner cash is not fully normalized; its exact annual after-tax effect is missing.

## Balance sheet, excess assets and debt

At September 26, 2026:

| Item | Amount | Classification |
|---|---:|---|
| Cash and equivalents | 36,305 | S |
| Current marketable securities | 20,417 | S |
| Non-current marketable securities | 80,213 | S |
| Total cash and marketable securities | **136,935** | D |
| Minimum operating cash | **30,000** | J |
| Excess cash and securities | **106,935** | D from J |
| Commercial paper carrying amount | 1,997 | S |
| Term-debt carrying amount | 78,114 | S |
| Total debt carrying value | **80,111** | D |
| Excess assets net of debt | **26,824** | D |

The $30 billion operating-cash minimum is a judgment based on recent cash balances near $30–36 billion, Apple’s global scale, payroll, supplier commitments and working-capital volatility. It is not company guidance. No current restricted-cash balance is separately shown in the cash-flow reconciliation. Apple also does not quantify jurisdiction-by-jurisdiction legal or tax accessibility, so the excess calculation assumes the securities are economically fungible. Later valuation must add the $26,824 net amount once—not separately add gross excess assets and then ignore debt.

Term-debt principal maturities are:

| Period | Principal |
|---|---:|
| FY2027 | 9,991 |
| FY2028 | 9,300 |
| FY2029 | 5,175 |
| FY2030 | 4,956 |
| FY2031 | 3,750 |
| Thereafter | 45,506 |
| Total term-debt principal | **78,678** |

Commercial paper of approximately $2.0 billion had maturities under nine months. Future interest on term debt was $34.4 billion, including $2.4 billion within one year. Other fixed claims include $17.8 billion of lease payments, $89.7 billion of manufacturing purchase obligations and $27.3 billion of other purchase obligations. **[Sourced facts]** FY2026 10-K, Balance Sheet p.34 and Notes 3, 7, 9 and 12, pp.39–50.

### Diluted shares

The best-supported valuation-date diluted count is **14,590.553 million shares**. **[Derived]**

- 14,532.182 million common shares outstanding on October 23, 2026: FY2026 10-K cover page.
- Plus 58.371 million, the FY2026 GAAP difference between diluted and basic weighted-average shares: income statement/EPS note.
- Result: 14,590.553 million.

This is a proxy, not a point-in-time treasury-stock calculation. Apple had 142.405 million gross RSUs outstanding at year-end and $24.1 billion of unrecognized compensation cost to be expensed over 2.6 years, but adding all gross RSUs would overstate dilution because it ignores forfeitures, tax withholding and treasury-stock-method offsets.

## Company investigation

### Business model

Apple designs, manufactures through external partners, and markets iPhone, Mac, iPad, wearables, home products and accessories, together with an integrated operating-system and services platform. Customers include consumers, small and medium businesses, education, enterprise and government. Approximately 60% of FY2026 revenue passed through indirect channels such as cellular carriers and resellers; the balance came through Apple stores, online stores and direct sales. **[S]** FY2026 10-K, Business pp.1–4.

Hardware generally earns revenue and gross profit at sale, with a portion deferred for bundled software and service obligations. Services earns money through:

- Advertising on Apple platforms and third-party licensing arrangements.
- AppleCare fees.
- Cloud services.
- App Store and other digital-content transactions and subscriptions.
- Payment services.

Apple recognizes some third-party digital transactions net because it acts as agent. Total deferred revenue was $14.8 billion at FY2026; 65% was expected within one year, 22% in years one-to-two, 11% in years two-to-three and 2% thereafter. This does not represent all Services revenue because much is recognized immediately or ratably under other arrangements. **[S]** FY2026 10-K, Note 2, pp.39–41.

Apple does not disclose individual service revenue, commission rates by category, subscription renewal terms, churn, service ARPU or the economics of its search-licensing agreement. These are material disclosure gaps.

The principal owner-cash drivers are:

1. Device volume, product mix, pricing and upgrade cadence, especially iPhone.
2. Installed-base growth, service attachment, paid accounts, subscriptions and monetization.
3. Product and Services gross margins.
4. Semiconductor, memory, assembly, freight, tariff and foreign-exchange costs.
5. R&D and platform spending, which is expensed rather than capitalized.
6. Working-capital timing, manufacturing commitments, capex and debt retirement.

### Industry position and competitors

Apple itself says competition is intense, with aggressive pricing, rapid product cycles and increasing artificial-intelligence competition, and that it holds a minority share of global product markets. Its power within iOS can therefore coexist with a minority share of worldwide device shipments.

Outside market estimates provide scale but are not company facts:

- IDC estimated Q2 2026 smartphone shipments of 276.3 million, with Samsung at 22.7%, Apple at 20.2%, Xiaomi at 11.3%, Oppo at 10.5% and vivo at 7.7%. [IDC, “Smartphone Market Share”](https://www.idc.com/promo/smartphone-market-share/), Q2 2026 table; retrieved November 9, 2026, 13:42 CST.
- Omdia’s preliminary Q3 estimate placed Samsung at 23% and Apple at 22% in a market down 20%, with the two companies together at 45%. [Omdia, “Global smartphone market shrinks 20% in 3Q26”](https://omdia.tech.informa.com/pr/2026/oct/global-smartphone-market-shrinks-20percent-in-3q26-as-memory-crisis-reshapes-competition), market-share table; retrieved 13:43 CST.
- Gartner estimated Apple at 10.5% of Q3 2026 PC shipments, behind Lenovo, HP and Dell, while total PC shipments fell 22.4% amid component-cost inflation. [Gartner, Q3 2026 PC shipments](https://www.gartner.com/en/newsroom/press-releases/2026-10-12-gartner-says-worldwide-pc-shipments-declined-22-point-4-percent-in-third-quarter-of-2026-as-component-cost-inflation-raised-asps), Table 1.
- Omdia estimated Apple at 36% of Q3 2026 tablets versus Samsung at 16.9% and Lenovo at 12.7%; Apple’s shipments fell 28% in a weak replacement market. [Omdia, Q3 2026 tablets](https://omdia.tech.informa.com/pr/2026/nov/global-tablet-shipments-fall-23percent-to-32-million-in-q3-2026), vendor table.
- Omdia estimated Apple at 46% of Q2 smartwatch shipments, while Garmin, Samsung, Huawei and screenless trackers provide substitution. [Omdia, Q2 2026 wearables](https://omdia.tech.informa.com/pr/2026/aug/wearable-shipments-fall-2percent-as-consumers-shift-to-screenless-trackers-and-advanced-sports-watches), category discussion and tables.

The main hardware and platform rivals are Samsung, Google/Android, Xiaomi, Oppo, vivo and Huawei in phones; Lenovo, HP, Dell and Asus in PCs; Samsung, Lenovo, Xiaomi and Huawei in tablets; and Samsung, Garmin, Google and Huawei in wearables. Services face Google, Microsoft, Amazon, Spotify, Netflix, payment networks and numerous specialist providers. Because Apple aggregates Services, a defensible combined market share or competitor-margin comparison cannot be established.

Entry into individual devices or apps is possible. Entry into a full global hardware/OS/developer/payment/distribution system is harder because it requires large sunk R&D, developer support, distribution, regulatory compliance and a user base. Substitution threats include longer replacement cycles, used devices, cross-platform web services, cloud computing, AI agents and cheaper Android ecosystems.

### Customers, channels and suppliers

One customer represented 13% of trade receivables and cellular carriers collectively represented 33% at FY2026. These are receivable concentrations, not disclosed revenue shares. Apple does not disclose a customer above 10% of total revenue. **[S]** FY2026 10-K, Note 4, p.41.

Carriers and major retailers have bargaining power because they control financing, promotion and local distribution and can sell rival products. Apple counters this with direct stores, its online channel, customer preference and control of the iOS experience.

Apple relies on outsourced manufacturing concentrated in mainland China, India, Japan, Korea, Taiwan and Vietnam. Some components and custom parts come from single or limited sources; it also depends on a limited number of cloud-service providers. Apple does not name the economically critical suppliers or quantify their purchase shares. Vendor non-trade receivable concentration of 45% and 27% with two vendors relates to supplier-purchase arrangements and is not proof those vendors supply that share of components.

Supplier obligations are substantial: $89.7 billion of manufacturing purchase commitments, $82.7 billion due within one year, plus $27.3 billion of other purchase obligations. This provides supply reservation but also creates volume and component-price exposure.

### Unit economics and returns on capital

The most supportable public unit economics are portfolio gross margins:

- FY2026 product revenue $355,533; product gross profit $139,659; gross margin **39.28%**.
- Services revenue $123,301; Services gross profit $93,943; gross margin **76.19%**.
- Consolidated gross margin **48.79%**.

Apple disclosed more than 2.5 billion active devices and more than 1.5 billion paid subscriptions. Dividing annual Services amounts by the 2.5 billion device floor gives an upper bound of **$49.32 Services revenue and $37.58 Services gross profit per active device per year**. These are not ARPU figures: the installed-base disclosure is rounded down, is an ending balance and includes multiple devices per user.

A mechanical FY2026 reported-capital ROIC proxy is approximately **169%**:

- FY2025 invested capital: debt $98,657 + equity $73,733 − excess cash $102,420 = $69,970.
- FY2026 invested capital: debt $80,111 + equity $112,093 − excess cash $106,935 = $85,269.
- Average: $77,619.5.
- FY2026 NOPAT proxy: $158,063 × (1 − 17%) = $131,192.3.
- NOPAT/average capital = 169.02%.

This figure is mathematically reproducible but economically distorted. Apple expenses R&D, design, software development and brand-building; outsources much manufacturing; and has reduced book equity through repurchases. It should not be used as a sustainable return assumption without capitalizing relevant intangibles.

### Management and capital allocation

John Ternus became CEO and a director on September 1, 2026; Tim Cook became executive chair, and Arthur Levinson became lead independent director. Ternus joined Apple in 2001 and had led hardware engineering since 2021, but he has almost no public record yet as chief executive. **[S]** [Apple September 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/320193/000114036126015711/ef20071035_8k.htm), Item 5.02.

Ternus’s salary is $3 million. His FY2027 equity target is $55 million, with 75% performance-based relative to shareholder return and 25% time-based vesting over four years. **[S]** [Apple Form 8-K/A](https://www.sec.gov/Archives/edgar/data/320193/000114036126035325/ef20081427_8ka.htm), Item 5.02. The plan promotes retention and stock-price alignment, but relative TSR, net sales and operating income do not directly measure owner cash flow or return on incremental capital. **[J]**

FY2022–FY2026 capital deployment was:

| Use | Five-year total |
|---|---:|
| Share repurchases | 439,002 |
| Dividends | 76,242 |
| Capital expenditure | 52,870 |
| R&D expense | 167,851 |

Full-year diluted weighted-average shares declined from 16,325.819 million in FY2022 to 14,720.306 million in FY2026, a **9.83%** reduction. Repurchases therefore produced substantial per-share shrinkage, but their value creation cannot be assessed here because the policy excludes the market quote and intrinsic value has not yet been established.

R&D increased from $26.3 billion in FY2022 to $45.8 billion in FY2026. That is investment-like spending economically, but it remains expensed in reported net income and owner cash; no addback is made.

### Governance, ownership and audit

Apple has one voting class. At the proxy measurement date:

- Vanguard reported 1,415.826 million shares, 9.63%.
- BlackRock reported 1,043.713 million shares, 7.10%.
- Directors and executive officers as a group held 9.080 million shares, less than 1%.

The proxy notes that its BlackRock ownership information relied on an older Schedule 13G measurement, so that figure is less current than Vanguard’s. **[S]** 2026 proxy, p.81.

Apple’s related-party policy covers transactions above $120,000. The proxy disclosed that a family member of the former COO was employed with compensation exceeding that threshold under ordinary, comparable employment terms; it did not identify material director interests in other related-party transactions. **[S]** 2026 proxy, p.20.

Ernst & Young has served as auditor since 2009. It issued unqualified opinions on the FY2026 financial statements and internal controls; the critical audit matter was uncertain tax positions, including $22.5 billion of gross unrecognized tax benefits. FY2025 auditor fees totaled $34.277 million, including $24.703 million of audit fees. No auditor disagreement or correction was reported. **[S]** FY2026 10-K, pp.54–56; 2026 proxy, p.65.

### Litigation and regulation

The material exposures are business-model remedies, not merely cash fines:

- **EU DMA:** The European Commission found Apple’s anti-steering terms noncompliant and imposed a €500 million fine. Apple appealed. Further Article 6(4) noncompliance can expose a gatekeeper to fines of up to 10% of worldwide annual turnover. This directly attacks control over App Store distribution and payment steering. [European Commission decision](https://digital-strategy.ec.europa.eu/en/news/commission-finds-apple-and-meta-breach-digital-markets-act); Apple 10-K p.20.
- **United States antitrust:** The Justice Department alleges Apple maintains smartphone monopoly power through restrictions involving super apps, cloud streaming, messaging, smartwatches and wallets. These are allegations, not adjudicated facts. [U.S. DOJ, “Justice Department Sues Apple for Monopolizing Smartphone Markets”](https://www.justice.gov/archives/opa/pr/justice-department-sues-apple-monopolizing-smartphone-markets), complaint summary.
- **Epic litigation:** An injunction limits Apple’s ability to restrict link-outs and related fees. Supreme Court review remained pending at the filing date. Apple 10-K p.20.
- **United Kingdom:** The CMA designated Apple’s mobile platform as having strategic market status and is pursuing or accepting commitments involving interoperability, NFC access, steering and App Review. Its final decision found premium iOS users unlikely to switch materially over the next five years, evidence both of present captivity and regulatory risk. [CMA Apple mobile-platform case](https://www.gov.uk/cma-cases/apples-mobile-platform); [CMA final decision](https://assets.publishing.service.gov.uk/media/68fb86f430c331c88be6f0cb/Final_decision_report.pdf), p.116, ¶¶6.55–6.57.
- **Japan:** The Mobile Software Competition Act designates Apple’s operating system, app store and browser and restricts certain tying and self-preferencing conduct. [Japan Fair Trade Commission, March 31, 2025 designation](https://www.jftc.go.jp/en/pressreleases/yearly-2025/March/250331.html), designated-services and compliance sections.
- **Google search licensing:** U.S. remedies against Google restrict exclusivity, conditioning of revenue share and agreements exceeding one year. Apple does not disclose the revenue or profit tied to the arrangement, so the financial exposure cannot be quantified. [U.S. DOJ Google remedies announcement](https://www.justice.gov/opa/pr/department-justice-wins-significant-remedies-against-google).
- **Tariffs and trade:** FY2026 product costs benefited from refunds, while Section 301/232 tariffs and memory/component inflation remain recurring gross-margin variables. The refund amount was not fully disclosed.

Management states that it did not identify a reasonable possibility of loss above recorded accruals that would be material for asserted claims. That accounting conclusion does not measure the economic effect of prospective distribution, commission or interoperability remedies.

### Outside views and contrary evidence

Outside evidence was used as a lead or durability check, not to choose assumptions or probabilities:

- ACSI surveyed 26,963 customers between April 2025 and March 2026 and scored Apple phones 80, slightly below Samsung at 81; Apple and Samsung watches both scored 80. This supports strong satisfaction but contradicts a claim that Apple has unmatched customer satisfaction. [ACSI 2026 telecommunications study](https://theacsi.com/news-and-resources/press-releases/2026/05/19/press-release-telecommunications-cell-phone-and-smartwatch-study-2026/), methodology and brand tables.
- Indeed displayed 4.1/5 from 14,260 self-selected Apple employee reviews, with management at 3.6 and advancement at 3.7. The sample is unverified and heavily exposed to retail employment, so it is only a lead about management depth and retention. [Indeed Apple reviews](https://www.indeed.com/cmp/Apple/reviews), rating summary, updated November 5, 2026.
- Developer forum complaints about App Review opacity are anecdotal and cannot establish prevalence. CMA commitments concerning app review and interoperability independently confirm that process transparency is a regulatory issue, but not the forum claims’ frequency.
- Market trackers show high but not dominant device share, falling replacement volumes in some categories and credible rival ecosystems. This limits claims that installed base or current margins alone constitute a moat.

## Source record

All sources were retrieved November 9, 2026, approximately 13:20–13:52 CST.

| Publisher and document | Principal locator used |
|---|---|
| SEC/Apple, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) | Cover; Business pp.1–4; risks pp.5–19; legal p.20; MD&A pp.24–29; financial statements pp.32–36; Notes pp.39–53; audit pp.54–56 |
| SEC/Apple, [FY2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm) | Revenue and deferred revenue p.6; financial instruments/debt/RSUs pp.7–11; segment and MD&A pp.12–17 |
| SEC/Apple, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm) | Statements of operations/cash flows; State Aid tax reconciliation p.40 |
| SEC/Apple, [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019324000123/aapl-20240928.htm) | Product/geographic and margin tables pp.22–23; operations p.29; cash flows p.33; State Aid pp.39–40 |
| SEC/Apple, [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019323000106/aapl-20230930.htm) | Business, risk factors and audited FY2021–FY2023 statements |
| SEC/Apple, [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019322000108/aapl-20220924.htm) | Business, risk factors and audited FY2020–FY2022 statements |
| SEC/Apple, [2026 proxy](https://www.sec.gov/Archives/edgar/data/320193/000130817926000008/aapl014016-def14a.htm) | Voting p.14; related parties p.20; compensation pp.44–47; auditor fees p.65; ownership p.81 |
| SEC/Apple, [CEO-transition 8-K](https://www.sec.gov/Archives/edgar/data/320193/000114036126015711/ef20071035_8k.htm) and [8-K/A](https://www.sec.gov/Archives/edgar/data/320193/000114036126035325/ef20081427_8ka.htm) | Item 5.02 in each filing |
| Regulators | Exact decisions and sections cited in the litigation discussion |
| IDC, Gartner and Omdia | 2026 vendor shipment/share tables cited in the industry discussion |
| ACSI and Indeed | Survey methodology/rating tables cited under outside views |

## Required closing tables

### Baseline

“Latest fiscal year” below means the last annual base before the current 52-week roll-forward; the newest FY2026 annual filing itself is the TTM endpoint.

| Line | Latest fiscal year base: FY2025 | Current year-to-date: FY2026 52 weeks | Prior-year year-to-date: FY2025 52 weeks | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 416,161 | 478,834 | 416,161 | **478,834** |
| Net income | 112,010 | 132,175 | 112,010 | **132,175** |
| D&A | 11,698 | 13,423 | 11,698 | **13,423** |
| Capex | 12,715 | 9,041 | 12,715 | **9,041** |
| Working-capital/timing investment | 25,000 | 14,858 | 25,000 | **14,858** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| iOS/account/data/app ecosystem | Switching costs and lock-in | Retained upgrade and Services demand; lower customer reacquisition need | Current users have accumulated data, purchases, subscriptions, accessories, learned workflows and linked devices; CMA found premium iOS users unlikely to switch materially over five years | Interoperability, data portability, alternative stores or cross-platform cloud/AI agents reduce the cost of leaving | **Outcome-dependent:** persists beyond year 10 only if regulation and substitution do not neutralize the installed lock-in |
| App Store user/developer loop | Network effects | More apps improve device value; more users improve developer reach and monetization | More than 2.5 billion active devices, nearly one billion average weekly App Store visitors and more than 1.5 billion paid subscriptions create an operating two-sided network | Developer multi-homing, web/cloud delivery, alternative stores or mandated steering make Apple’s network non-exclusive | **Outcome-dependent:** current network is demonstrated, but regulatory erosion is active |
| Premium preference and trust | Brand, trust and reputation | Supports preference, retention and premium-tier pricing | Long-accumulated product, privacy, support, design and retail reputation; high measured satisfaction and observed reluctance of premium users to switch | Persistent quality/security/privacy failure, rival preference gains or technology making device brand less important | **Structural**, but ACSI’s Samsung lead shows the advantage is not unassailable |
| Control of integrated distribution and complements | Distribution and ecosystem control | Cross-selling, service attachment, commission revenue and control over customer experience | Proprietary iOS distribution, APIs, account system, hardware integration, installed devices, stores and complements are already deployed | DMA/Epic/CMA/Japan remedies, mandated NFC/API access, alternative distribution or agent-led disintermediation | **Outcome-dependent**, with regulation the named erosion channel |
| Issued IP and trade secrets | Protected IP | Limits exact copying and protects differentiated implementations | Broad existing portfolio of issued patents, copyrights, designs and trade secrets | Patent expiry, invalidation, design-around, leakage or mandatory access; Apple says no single right is sufficient | **Time-boxed** for individual rights; a rolling portfolio may renew protection but is not itself permanent |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Product quality, custom silicon, camera performance and design | Product merit unless evidence shows rivals cannot match the result | Product demand, margin and outcome probability |
| Generative AI, Siri improvements and unreleased products | Contingent or unproven | Outcome probabilities and reinvestment requirements |
| Large smartphone, service or emerging-market opportunity | Market opportunity attracts competitors | Addressable demand, not terminal advantage |
| R&D spending, talent, culture and management skill | Capability claim without a separately demonstrated rival-inaccessible result | Execution risk and operating expense |
| More than 2.5 billion devices, 1.5 billion subscriptions, market share and high margins | Result mistaken for cause | Evidence for switching/network mechanisms; not separate moats |
| Cash, securities, product breadth and recurring Services revenue | Cushion or diversification | Funding resilience and risk; excess assets valued separately |
| Outsourced manufacturing, cloud providers, carriers and supplier support | Support rivals can also obtain | Cost, continuity and bargaining-risk analysis |
| Scale purchasing and early component reservations | No durable inaccessible cost advantage established; suppliers can still exert power | Product margin and supply-risk analysis |
| First-mover status or a rival’s temporary stumble | Head start or rival weakness | Near-term demand and outcome probability |
| Premium device pricing by itself | Result, unless linked to measured brand preference or switching barriers | Brand evidence, not an independent moat |
| OS duopoly/large installed base as “efficient scale” | The demonstrated barrier is network effects and switching costs, not a separately proven natural-market capacity limit | Already classified under the mechanisms doing the work |
| Low physical capex ratio | Outsourcing/accounting result, not a barrier | Reinvestment and return-on-capital analysis |
| Structural funding advantage | No funding source inaccessible to other investment-grade global technology firms was established | Nowhere as a moat; liquidity remains a cushion |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much Services revenue and gross profit comes from search licensing and App Store commissions? | Services produced $123.3 billion revenue and $93.9 billion gross profit, but Apple aggregates all service categories; Google remedies and DMA/Epic directly affect these streams | Service-category revenue/profit disclosure, unredacted contracts or court records, and post-remedy commission data |
| How much of FY2026 margin was temporary tariff-refund benefit, and what is the recurring tariff/memory baseline? | Apple disclosed roughly one Q4 gross-margin point and $0.05 EPS but no annual audited amount; manufacturing commitments and component inflation are rising | Exact refund recognition, tariff schedule, component contracts and subsequent product-margin disclosures |
| What produced the $25.0 billion FY2025 and $14.9 billion FY2026 working-capital/timing investments? | Cash-flow statements show large other-asset, inventory, vendor-receivable and other-liability movements without sufficient subcategory detail | Disaggregated operating-asset/liability notes or a management cash-flow reconciliation |
| Are iPhone growth and premium economics volume-, price-, mix- or upgrade-cycle driven? | FY2026 iPhone revenue was $254.1 billion and Q3 growth was attributed partly to Pro models, but Apple stopped reporting units and ASP | Units, ASP, installed-base cohorts, switcher rates, upgrade intervals and retention by geography |
| Will the large increase in R&D produce protected economics? | R&D rose from $26.3 billion in FY2022 to $45.8 billion in FY2026, while AI and software competition intensified | Product-level R&D attribution, AI compute cost, adoption, monetization and evidence rivals cannot reproduce the result |
| How concentrated is critical component and assembly supply? | Apple acknowledges single/limited sources, regional manufacturing concentration and $89.7 billion of commitments but names no critical exposure shares | Supplier/component concentration, capacity reservations, alternate-source qualification and contract terms |
| How will regulatory remedies change switching costs, distribution control and Services margins? | EU, U.S., UK and Japan actions target steering, alternative stores, NFC, browsers, interoperability and search agreements | Final enforceable orders followed by disclosed commission, payment-routing, developer and gross-margin effects |
| Can John Ternus maintain operating discipline through the leadership transition? | He has deep hardware tenure but became CEO only on September 1, 2026; incentives emphasize TSR, sales and operating income | Several years of capital-allocation, product, retention and return-on-incremental-investment results |
| Is brand preference durable enough for a terminal moat? | CMA found premium iOS users reluctant to switch over five years, while ACSI placed Apple slightly behind Samsung in phone satisfaction | Longitudinal switching, price-elasticity, resale-value and independent preference data spanning device cycles |
| What is economic ROIC after capitalizing R&D and other intangibles? | Mechanical reported-capital ROIC is 169%, visibly distorted by expensed intangibles, outsourcing and buybacks | Defensible useful lives and amortization schedules for R&D, software, ecosystem acquisition and brand investment |