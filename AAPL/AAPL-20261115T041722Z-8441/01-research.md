# Apple Inc. research dossier — AAPL

All dollar amounts are US dollars. Financial-statement amounts are in millions unless stated otherwise. “Fact” means directly reported; “derived” means reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261115T041722Z-8441/workings/01-research-baseline.ps1); “judgment” identifies an analytical choice. All linked sources were retrieved November 14, 2026, 22:18–22:30 CST.

## Valuation date and security

- **Valuation date:** November 14, 2026, read from the shell with `Get-Date`.
- **Security:** Apple Inc. common stock, $0.00001 par value, ticker **AAPL**, listed on **The Nasdaq Stock Market LLC**. Apple has one common-share class; each share carries one vote. [SEC, Apple FY2026 Form 10-K, cover and p. 22](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [Apple 2026 proxy statement, pp. 14 and 86](https://www.sec.gov/Archives/edgar/data/320193/000130817926000008/aapl014016-def14a.htm).

## Evidence base

I read Apple’s five latest annual filings and the latest interim filing:

- [SEC, Apple FY2026 Form 10-K, filed November 3, 2026](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm)
- [SEC, Apple FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm)
- [SEC, Apple FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019324000123/aapl-20240928.htm)
- [SEC, Apple FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019323000106/aapl-20230930.htm)
- [SEC, Apple FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019322000108/aapl-20220924.htm)
- [SEC, Apple Q3 FY2026 Form 10-Q, quarter ended June 27, 2026](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm)

The Q3 filing is the latest interim report but is superseded for TTM purposes by the subsequently filed FY2026 annual statements. It remains useful for checking the nine-month trajectory: net income was $101.464 billion, D&A $9.973 billion, SBC $10.523 billion, and capex $6.799 billion. It also documented rising memory, storage and advanced-semiconductor costs before the full-year filing confirmed the trend. [SEC, Q3 FY2026 10-Q, pp. 1, 5 and 13](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm).

## Baseline financial inputs

### TTM construction and recheck

The valuation date follows Apple’s September 26, 2026 fiscal year-end, and Apple has not filed a post-year-end quarterly report. Therefore:

\[
TTM = FY2026 + 0\ current\ YTD - 0\ prior\ YTD
\]

The income-statement and cash-flow inputs agree to Apple’s audited statements. Working-capital investment is the negative of the cash-flow-statement effects from accounts receivable, vendor non-trade receivables, inventories, other current and non-current assets, accounts payable, and other current and non-current liabilities:

\[
-\left(-3{,}994-6{,}716-8{,}905-21{,}117+12{,}171+13{,}703\right)
=14{,}858.
\]

This is a broad owner-cash measure: Apple combines current and non-current tax, lease, contract and other balances in two of those lines, so it is not a pure inventory-plus-trade-receivables measure. [SEC, FY2026 10-K, pp. 32 and 36](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

### Five-year history

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | $394,328 | 43.31% | 30.29% | 25.31% | 2.72% | 2.82% | (0.30%) | 2.29% |
| 2023 | 383,285 | 44.13% | 29.82% | 25.31% | 2.86% | 3.01% | 1.72% | 2.83% |
| 2024 | 391,035 | 46.21% | 31.51% | 23.97% | 2.42% | 2.93% | (0.93%) | 2.99% |
| 2025 | 416,161 | 46.91% | 31.97% | 26.92% | 3.06% | 2.81% | 6.01% | 3.09% |
| 2026 | 478,834 | 48.79% | 33.01% | 27.60% | 1.89% | 2.80% | 3.10% | 2.88% |

Figures are facts; ratios are derived. FY2023 contained 53 weeks versus 52 in the other four years. The history is taken from the audited statements in [Apple’s FY2026 10-K, pp. 32 and 36](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [FY2024 10-K, pp. 29 and 33](https://www.sec.gov/Archives/edgar/data/320193/000032019324000123/aapl-20240928.htm), and [FY2023 10-K, pp. 29–32](https://www.sec.gov/Archives/edgar/data/320193/000032019323000106/aapl-20230930.htm).

The direction is clear but not wholly organic: reported gross and operating margins reached five-year highs in 2026, while working-capital investment was unusually high in both 2025 and 2026. FY2026 margins also include tariff refunds discussed below.

### Current company guidance

For the December 2026 quarter, management guided to:

- total revenue growth of 7%–10% year over year;
- Services revenue growth of 8%–9%;
- gross margin of 45%–46%;
- operating expenses of $20.4–$20.8 billion;
- other income and expense of about $300 million; and
- a tax rate near 17%.

The guidance assumes tariff policies and their application remain as of the call and that the global macroeconomic outlook does not worsen. Management said constrained supply, higher memory costs and Siri AI ramp costs were incorporated. These are management facts, not research-stage forecast assumptions. [Apple Q4 FY2026 earnings call, CFO outlook and Q&A, transcript lines corresponding to prepared remarks and memory discussion](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/).

## Non-recurring items and normalization

| Period | Item and income-statement line | Sourced or derived amount | Normalization treatment |
|---|---|---:|---|
| FY2024 | European Commission State Aid Decision; provision for income taxes | **$10,246 charge**, fact | Add back to reported net income for a normalized FY2024 net income of $103,982 |
| FY2025 | Subsequent State Aid currency/tax effect; provision for income taxes | **$486 benefit**, fact | Remove, producing normalized net income of $111,524 |
| Q3 FY2026 | Tariff refunds; reduction of product cost of sales | About **$2,188 pretax** and **$1,619 after tax**, derived estimates | Remove from TTM normalized earnings |
| Q4 FY2026 | Tariff refunds; reduction of product cost of sales | About **$1,145 pretax** and **$732 after tax**, derived estimates | Remove from TTM normalized earnings |
| FY2026 total | Q3 plus Q4 tariff refunds | About **$3,333 pretax** and **$2,350 after tax**, derived estimates | Normalized FY2026 net income approximately $129,825 |

The State Aid amounts are exact tax-reconciliation figures. Apple described the FY2024 charge as one-time. [SEC, FY2026 10-K, Note 8, pp. 43–46](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

Apple disclosed that Q3 gross margin included approximately two percentage points and EPS $0.11 from tariff refunds; Q4 included approximately one point and EPS $0.05. The estimates multiply those rounded disclosures by quarterly revenue and diluted shares, so they are not exact refund receipts. [Apple, “Apple reports third quarter results,” July 30, 2026](https://www.apple.com/newsroom/2026/07/apple-reports-third-quarter-results/); [Apple, “Apple reports fourth quarter results,” November 2, 2026](https://www.apple.com/newsroom/2026/11/apple-reports-fourth-quarter-results/).

Apple also settled unspecified legal matters in Q4 FY2026, but said they were not material individually or in aggregate and did not disclose amounts. No defensible normalization is possible. No other material impairment, restructuring, disposal gain or settlement was separately quantified in the five-year statements. [SEC, FY2026 10-K, Item 3, p. 21](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

### Owner-cash bridge

Applying the prescribed bridge without adding back SBC:

\[
\begin{aligned}
Reported\ owner\ cash &= 132{,}175 + 13{,}423 - 9{,}041\\
&\quad -14{,}858 -0 -18{,}307\\
&= \$103{,}392.
\end{aligned}
\]

Net borrowing of negative $18.307 billion equals no term issuance less $12.396 billion of term repayments and $5.911 billion of net commercial-paper repayments.

Removing the estimated after-tax tariff refund gives **normalized owner cash of approximately $101.042 billion**. SBC remains inside net income and is not added back. Apple reported $2.389 billion of “other” investing outflows but did not identify their transaction composition; treating them as reinvestment would be unsupported, so zero is included as “other identified reinvestment.” That omission remains a limitation. [SEC, FY2026 10-K, cash-flow statement, p. 36](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

## Balance sheet, excess assets and debt

At September 26, 2026 Apple held:

- cash and cash equivalents: $36.305 billion;
- current marketable securities: $20.417 billion;
- non-current marketable securities: $80.213 billion;
- total cash and marketable securities: **$136.935 billion**.

The cash-flow statement’s ending cash including restricted cash equals the balance-sheet cash amount, so no separately quantified restricted balance is evident. Apple does not identify a “trapped cash” amount; jurisdictional or tax friction may exist, but cannot be quantified from the filing. [SEC, FY2026 10-K, balance sheet p. 34 and Note 4 pp. 39–41](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

**Minimum operating liquidity: $30 billion, judgment.** This is slightly above Apple’s September 2022 cash trough of $24.977 billion and equals approximately 1.12 months of FY2026 cash operating costs. It is deliberately separate from marketable investments available to fund operations or capital returns.

Thus, as of fiscal year-end:

\[
Excess\ assets = 136{,}935-30{,}000=\mathbf{106{,}935}.
\]

Fiscal year-end principal debt was $80.675 billion: $78.678 billion of term notes and $1.997 billion of commercial paper. Carrying debt was $80.111 billion. [SEC, FY2026 10-K, Note 10, pp. 48–49](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

On November 9 Apple issued $7.5 billion of additional senior unsecured notes. Assuming the proceeds remained in cash through the valuation date—an explicitly labeled judgment because subsequent use is undisclosed—pro forma cash and investments are about $144.435 billion, excess assets $114.435 billion, and principal debt $88.175 billion. Net excess after principal debt remains approximately **$26.260 billion** before issuance costs. Later valuation stages should count the gross excess assets and debt once, not add the $26.260 billion again. [SEC, Apple November 9, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/320193/000114036126042798/ef20085077_8k.htm).

Pro forma principal maturities, including commercial paper in 2027, are:

| Calendar maturity | Principal |
|---|---:|
| 2027 | $11,988 |
| 2028 | 10,800 |
| 2029 | 6,925 |
| 2030 | 4,956 |
| 2031 | 4,750 |
| Thereafter | 48,756 |
| **Total** | **$88,175** |

Apple separately has $14.368 billion of lease liabilities, $89.7 billion of manufacturing purchase obligations—$82.7 billion within twelve months—and $27.3 billion of other purchase obligations, of which $9.9 billion is within twelve months. These are operating commitments, not included in the debt principal above. [SEC, FY2026 10-K, Liquidity and Capital Resources p. 28 and Note 9 p. 47](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

## Diluted share count

- Common shares issued and outstanding on October 23, 2026: **14,532.182 million**, fact.
- Q4 FY2026 weighted-average basic shares: 14,570.195 million.
- Q4 weighted-average diluted shares: 14,630.318 million.
- Incremental dilution: **60.123 million**, derived.
- Best-supported valuation-date diluted count: **14,592.305 million**, derived as cover-page shares plus recent incremental dilution.

Apple also had 142.405 million RSUs outstanding at fiscal year-end, but adding all RSUs would ignore the treasury-stock method and vesting/forfeiture effects. The estimate cannot capture repurchases or issuances after October 23. [SEC, FY2026 10-K, cover and Note 12 pp. 49–50](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [SEC, Apple Q4 results exhibit, statement of operations](https://www.sec.gov/Archives/edgar/data/320193/000032019326000024/a8-kex991q4202609262026.htm).

## Company investigation

### Business model and operating drivers

Apple sells integrated hardware, software and services. FY2026 revenue mix was:

- iPhone: $254.098 billion, 53.07%;
- Mac: $37.929 billion, 7.92%;
- iPad: $27.929 billion, 5.83%;
- Wearables, Home and Accessories: $35.577 billion, 7.43%;
- Services: $123.301 billion, 25.75%.

Products generally generate one-time revenue when control transfers, usually at shipment. Part of the device price is allocated to bundled iCloud, Maps, Siri and Siri AI services, deferred and recognized over the expected service period. Services encompass advertising, cloud, digital content and subscriptions, payment services, AppleCare and licensing. App Store third-party sales are recorded net: Apple reports only its retained commission. Deferred revenue was $14.8 billion, 65% expected within one year. [SEC, FY2026 10-K, Business pp. 1–2, revenue recognition pp. 37–39](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

Standard App Store commissions are 30%, 15% for eligible small developers and certain programs, and 15% for qualifying subscriptions after one paid year. Current EU, China and Taiwan terms differ, demonstrating both Apple’s platform pricing power and its regulatory exposure. [Apple Developer, “Membership Details—Pricing and fees”](https://developer.apple.com/programs/whats-included); [Apple Developer Program License Agreement, Schedules and Attachments](https://developer.apple.com/support/terms/apple-developer-program-license-agreement/).

Apple sells to consumers, small and medium businesses, education, enterprise and governments. It uses its stores, website and direct sales force, plus carriers, wholesalers and other resellers; indirect channels represented about 60% of FY2026 revenue. [SEC, FY2026 10-K, Markets and Distribution, p. 2](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

The few drivers that connect operations to owner cash are:

1. device upgrades and new users;
2. product price and model mix;
3. service attachment, paid accounts, transactions, subscriptions and licensing;
4. product and service gross margins;
5. memory, advanced-node semiconductor, cloud-compute and logistics costs;
6. inventory and supplier/customer working capital;
7. R&D, data-center and tooling reinvestment; and
8. net debt repayment and capital returns.

### Segment economics

Apple’s reportable segments are geographic, not product-based. They sell broadly similar products and services, so product economics cannot be assigned to one geographic segment.

Products generated $139.659 billion of gross profit at a 39.3% margin. Services generated $93.943 billion at 76.2%, meaning Services supplied 40.21% of gross profit from 25.75% of revenue. Product margin benefited from tariff refunds and mix, while Services’ economics depend partly on licensing and platform commissions that are under active legal challenge. [SEC, FY2026 10-K, Products and Services Performance, pp. 26–27](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

The United States generated $167.746 billion, 35.03% of revenue; China, including Hong Kong and Taiwan, generated $82.378 billion, 17.20%. [SEC, FY2026 10-K, Note 14, p. 53](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

### Industry and competitors

Apple acknowledges substantial competition, aggressive pricing, rapid product cycles, imitation, competing integrated solutions and minority global unit share across smartphones, PCs, tablets and wearables. [SEC, FY2026 10-K, Competition, pp. 2–3](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

Current independent shipment evidence shows:

| Market | Latest comparable unit shares | Position and implication |
|---|---|---|
| Worldwide smartphones, Q2 2026 | Samsung 22.7%; Apple 20.2%; Xiaomi 11.3%; OPPO 10.5%; vivo 7.7% | Apple is a leading premium vendor but does not control global units; Android alternatives remain extensive |
| China smartphones, Q2 2026 | Huawei 22.6%; Apple 18.1%; OPPO and vivo 16.0% each; Xiaomi 12.4% | Huawei’s recovery demonstrates material local substitution and brand competition |
| Combined PCs and tablets, Q2 2026 | Lenovo 20.1%; Apple 18.2%; HP 12.7%; Dell 9.1%; Samsung 6.2% | Apple is second overall; it held 55.3% of detachable tablets |
| Wearables, Q2 2026 | Apple 15.5%; Xiaomi 11.7%; Huawei 10.9%; Samsung 6.8% | Apple leads the broad category, but Huawei led smartwatches 18.8% to Apple’s 17.2% |

Sources: [IDC, “Smartphone Market Insights,” Q2 2026 final historical results](https://www.idc.com/promo/smartphone-market-share/market-share/); [IDC, “Why Huawei and Apple Grew While China’s Smartphone Market Fell,” Q2 2026](https://www.idc.com/resource-center/blog/china-smartphone-market-decline-q2-2026/); [IDC, “WW Personal Computing Device Market,” Q2 2026](https://www.idc.com/promo/pcdforecast/); [IDC, “Wearable Devices Market Insights,” Q2 2026](https://www.idc.com/promo/wearablevendor/).

The categories differ economically:

- Apple’s 39.3% product gross margin compares with Xiaomi’s reported 10.9% smartphone gross margin in 2025, evidence consistent with premium pricing but not a like-for-like product or accounting comparison. [Xiaomi, 2025 Annual Report, smartphone section p. 12](https://ir.mi.com/system/files-encrypted/nasdaq_kms/assets/2026/04/28/5-29-08/Xiaomi%202025%20AR_EN.pdf).
- Samsung’s Mobile eXperience and Networks businesses reported a combined KRW 0.6 trillion operating loss in Q3 2026 amid component pressure, showing how abruptly hardware economics can move; the period and scope differ from Apple’s annual product gross margin. [Samsung, “Third Quarter 2026 Results,” MX and Networks](https://news.samsung.com/global/samsung-electronics-announces-third-quarter-2026-results).
- Microsoft’s broad More Personal Computing segment earned $14.386 billion of operating income on $54.052 billion of FY2026 revenue, while Alphabet reported a 40.7% Google Services operating margin in Q3. Both segments include businesses beyond direct Apple equivalents, but they demonstrate the funding and distribution scale of Apple’s operating-system, services and AI rivals. [Microsoft FY2026 Annual Report, segment results](https://www.microsoft.com/investor/reports/ar26/); [Alphabet Q3 2026 earnings call, Google Services results](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/).

Entry is feasible in lower-priced hardware using Android, contract manufacturing and common components; premium entry is harder because a rival must assemble hardware, operating system, applications, distribution, support and developer complements. Substitution remains real: Huawei’s China share, Android’s broad price range, Windows PCs, streaming and payment alternatives, AI agents, web applications and longer device replacement cycles all attack demand.

### Customers, suppliers and bargaining power

Apple discloses no customer responsible for 10% or more of revenue. It did have one customer representing 13% of trade receivables, and carriers represented 33% of trade receivables. These are credit exposures, not revenue concentration. Sixty percent indirect distribution gives carriers and resellers channel importance, although Apple’s direct stores and website provide an alternative. [SEC, FY2026 10-K, pp. 2 and 42](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

On the supplier side:

- certain components come from single or limited sources;
- substantially all hardware is outsourced across China mainland, India, Japan, South Korea, Taiwan and Vietnam;
- Apple relies on a limited number of cloud providers capable of meeting its compute requirements;
- two manufacturing vendors represented 45% and 27% of vendor non-trade receivables.

The vendor-receivable percentages measure components Apple sells to assemblers, not total procurement share, but they demonstrate concentrated operating flows. The $89.7 billion manufacturing commitment helps secure near-term supply while creating forecast and obsolescence risk. Memory suppliers currently have greater bargaining power: Apple says prices and constraints are intensifying and management increased manufacturing commitments by $33 billion between June and September. [SEC, FY2026 10-K, pp. 3, 28, 42 and 51](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [Apple Q4 FY2026 earnings call, memory and supply discussion](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/).

### Unit economics and return on capital

Apple does not disclose device units, ASPs, gross profit by device category, churn, service attachment, acquisition cost or cohort retention. True device or customer unit economics therefore cannot be established.

Two scale-intensity ceilings can be calculated from management’s “more than” denominators:

- Services revenue divided by more than 2.5 billion active devices: **less than $49.32 per active device**.
- Services revenue divided by more than 1.5 billion paid subscriptions: **less than $82.20 per subscription**.

Neither is ARPU: one person can own several devices and subscriptions, and Services revenue includes licensing, advertising and payments. [Apple Q4 FY2026 earnings call, installed base and subscription remarks](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/).

A company-level capital-return proxy is nonetheless informative:

- 2025 invested capital: $69.970 billion;
- 2026 invested capital: $85.269 billion;
- average: $77.620 billion;
- normalized NOPAT: $128.426 billion, using 17% tax and removing estimated pretax tariff refunds;
- derived ROIC: **165.46%**.

Invested capital is equity plus carrying debt less excess assets based on the $30 billion cash floor. This is a judgment-sensitive, upper-end proxy: Apple’s outsourced manufacturing, supplier financing and negative operating working capital compress the denominator, and operating leases are not capitalized in the calculation. It is not a forecast or a store/customer-level return.

### Management and capital allocation

John Ternus became CEO on September 1, 2026; Tim Cook became executive chair and Arthur Levinson lead independent director. Ternus joined Apple in 2001 and led hardware engineering, but he has only a short record as CEO. [Apple, “Tim Cook to become Apple Executive Chairman; John Ternus to become Apple CEO,” April 20, 2026](https://www.apple.com/newsroom/2026/04/tim-cook-to-become-apple-executive-chairman-john-ternus-to-become-apple-ceo/); [Apple leadership and governance roster](https://investor.apple.com/leadership-and-governance/default.aspx).

Ternus receives a $3 million salary and a target FY2027 equity award of $55 million: 75% performance RSUs based on relative total shareholder return versus the S&P 500 and 25% time-based RSUs vesting over four years. Long vesting supports retention, but relative-TSR incentives can also reward financial engineering; that is a judgment, not a sourced fact. [SEC, Apple September 1, 2026 Form 8-K/A, Item 5.02](https://www.sec.gov/Archives/edgar/data/320193/000114036126035325/ef20081427_8ka.htm).

Cumulative FY2022–FY2026 cash deployment was:

- repurchases: **$439.002 billion**;
- dividends: **$76.242 billion**;
- capex: **$52.870 billion**;
- R&D expense: **$167.851 billion**;
- net borrowing: **negative $42.812 billion**, meaning net repayment.

Over the same span, net income grew 32.44% while diluted weighted-average shares fell 9.83%. These figures establish the size and effect of capital returns but do not establish whether repurchases created value, which requires a later intrinsic-value comparison. FY2026 R&D increased 32% to $45.765 billion, primarily from AI infrastructure and headcount-related costs. [SEC, FY2026 10-K, MD&A pp. 27–28 and cash-flow statement p. 36](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

A material unresolved reinvestment signal is licensed intangible assets: gross licensed assets rose from $16.061 billion to $29.582 billion, while net licensed assets rose from $9.179 billion to $20.943 billion. Apple does not identify the counterparties or economics. Expected amortization is $6.617 billion in FY2027 and $6.044 billion in FY2028. [SEC, FY2026 10-K, Note 6, pp. 42–43](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

### Governance, ownership and reporting quality

Apple has a single voting class, annual director elections and majority voting. The succession replaced an independent chair with executive chair Tim Cook, partly offset by Arthur Levinson’s lead-independent role. [Apple 2026 proxy, Governance pp. 14–20](https://www.sec.gov/Archives/edgar/data/320193/000130817926000008/aapl014016-def14a.htm); [Apple current governance roster](https://investor.apple.com/leadership-and-governance/default.aspx).

The latest proxy available before the valuation date reports:

- Vanguard: 1,415.826 million shares, 9.63%, based on a June 30, 2025 filing;
- BlackRock: 1,043.713 million shares, 7.10%, based on December 31, 2023 data;
- current directors and executives as a group: 9.080 million shares, under 1%, as of January 2, 2026.

These dates are stale; the FY2027 proxy was not yet filed, so current beneficial ownership cannot be established more precisely. [Apple 2026 proxy, Security Ownership, pp. 80–81](https://www.sec.gov/Archives/edgar/data/320193/000130817926000008/aapl014016-def14a.htm).

Apple reported no material director interest in commercial relationships. A family member of the former COO earned more than $120,000 on terms Apple said were comparable to similarly qualified employees. [Apple 2026 proxy, Related Party Policy and Transactions, pp. 20–21](https://www.sec.gov/Archives/edgar/data/320193/000130817926000008/aapl014016-def14a.htm).

Ernst & Young, auditor since 2009, issued unqualified opinions on the FY2026 financial statements and internal control. Apple reported no unresolved SEC staff comments, restatement or material weakness. The audit’s critical matter concerned uncertain tax positions, not a qualification. [SEC, FY2026 10-K, cover and auditor report pp. 53–57](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

### Litigation and regulation

The material exposures are primarily business-model remedies rather than presently quantified damages:

- **EU Digital Markets Act:** the European Commission fined Apple €500 million and ordered steering restrictions removed. Apple appealed. A second investigation can produce a cease-and-desist order and fines up to 10% of annual worldwide sales. [SEC, FY2026 10-K, Legal Proceedings p. 20](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [European Commission decision summary, Case DMA.100109](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A52025DMA100109).
- **U.S. DOJ:** the March 2024 action alleges monopolization or attempted monopolization in smartphone markets and seeks equitable relief. [SEC, FY2026 10-K, p. 20](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).
- **Epic Games:** the current injunction restricts commissions and interference with external purchasing links; the Ninth Circuit allowed the possibility of some commission, and the Supreme Court is reviewing the civil-contempt standard. [SEC, FY2026 10-K, pp. 15–16 and 20–21](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).
- **Google search distribution:** Apple earns licensing revenue from Google and others. Both DOJ and Google appealed the search-remedy order; a reversal could revive a prohibition on Google paying Apple for search distribution. Apple does not quantify the revenue. [SEC, FY2026 10-K, Risk Factors p. 16](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).
- **Tax:** gross unrecognized tax benefits were $22.487 billion; $10.6 billion would affect the effective tax rate if recognized. [SEC, FY2026 10-K, Note 8 p. 46](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).
- **Privacy, AI, health and payments:** expanding into regulated data and AI uses increases privacy, copyright, safety, cybersecurity, financial-services and online-safety obligations. DMA interoperability can also weaken ecosystem control while raising security costs. [SEC, FY2026 10-K, Risk Factors pp. 13–17](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

Management stated that asserted loss contingencies did not present at least a reasonable possibility of a material loss beyond recorded accruals, but that opinion does not quantify business-model revenue at risk. [SEC, FY2026 10-K, Note 13 p. 51](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

### Outside views and contrary leads

Outside evidence was used only to route primary-source checks:

- Customer discussions describe family sharing, Apple Watch compatibility, shared calendars, data and cross-device continuity as real switching friction; other users report relatively easy migration when they use cross-platform services. This supports heterogeneous switching costs, not universal lock-in. [Reddit, “Could you really move from the Apple ecosystem?”](https://www.reddit.com/r/AppleEcosystem/comments/1xo4otu/could_you_really_move_from_the_apple_ecosystem/); [Reddit, “Experience staying within Apple ecosystem but switching from iPhone”](https://www.reddit.com/r/Android/comments/1fk9ji1).
- Developer discussions complain that alternative-distribution fee schedules remain complex and expensive. The anecdotes are unverified, but the substantive conflict is confirmed by Apple’s current agreements and DMA proceedings. [Reddit r/appledevelopers discussion of August 2026 EU terms](https://www.reddit.com/r/appledevelopers/comments/1vs0ie0/apple_announced_new_eu_app_store_terms_today_new/).
- Employee-review sources repeatedly mention secrecy, bureaucracy and slow cross-team information flow. These are unverified judgments and do not establish impaired output, but they identify execution and retention questions under a new CEO. [Built In, “What’s It Like to Work at Apple 2026?”](https://builtin.com/company/apple/faq/workplace-perception); [Jointaro, Apple software-engineer work experience, June 2026](https://www.jointaro.com/interviews/companies/apple/work-experiences/software-engineer-cupertino-ca-june-29-2026-3-ce00c269/).
- Practitioner and forum commentary highlighted tariff-refund quality, memory pressure and Siri cloud costs. Those leads were verified against Apple’s releases, filings and call; no outside estimates, ratings, price targets, market quote or consensus entered the analysis.

## Required closing tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $478,834 | $0 | $0 | **$478,834** |
| Net income attributable to common | 132,175 | 0 | 0 | **132,175** |
| D&A | 13,423 | 0 | 0 | **13,423** |
| Capex | 9,041 | 0 | 0 | **9,041** |
| Working-capital investment | 14,858 | 0 | 0 | **14,858** |

Source: [SEC, Apple FY2026 Form 10-K, statements of operations and cash flows, pp. 32 and 36](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm). TTM and working-capital investment are derived as described above.

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Americas | $198,083 | $178,353 | $86,008 | $72,480 |
| Europe | 127,604 | 111,032 | 58,098 | 47,739 |
| Greater China | 82,378 | 64,377 | 35,326 | 26,917 |
| Japan | 30,908 | 28,703 | 14,650 | 13,955 |
| Rest of Asia Pacific | 39,861 | 33,696 | 18,386 | 14,586 |
| Corporate/unallocated | — | — | **(54,405)** | **(42,627)** |
| **Total** | **$478,834** | **$416,161** | **$158,063** | **$133,050** |

Corporate/unallocated contains R&D and general and administrative expense. Source: [SEC, FY2026 10-K, Note 14, pp. 51–52](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Cross-device and household switching friction | Whole company | Switching costs and lock-in | Retained device and service demand; lower friction for cross-selling | Purchased apps/content, photos and other data, iCloud, Watch compatibility, family services, accessories and workflows create time and coordination costs when leaving; customer evidence shows the cost rises with ecosystem depth | Interoperability and portability mandates, better migration tools, cross-platform services, or AI/web layers making the OS less relevant | **Structural**, but heterogeneous; erosion channel is substitution and regulation |
| Developer–user–accessory complement loop | Whole company | Network effects | More useful devices and greater service monetization | A large active device audience attracts developers and accessories; more complements raise device utility. Apple controls iOS distribution, APIs and monetization, rather than merely participating in an open standard | Material developer migration, web/AI substitution, alternative stores reaching scale, or regulation opening equal platform access | **Outcome-dependent** because DMA, Epic and DOJ remedies directly attack the barrier |
| Premium brand and trust | Whole company | Brand, trust and reputation | Higher realized pricing and retained preference, consistent with Apple’s product margin versus mass-market rivals | Long-accumulated reputation for design, reliability, privacy, security, service and resale support cannot be replicated immediately with advertising spend | Sustained inferior products, major privacy/security/safety failure, falling measured price premium, or local-brand displacement | **Structural**; erosion channels are technology change, imitation and reputational failure |
| Control of operating systems, App Store and integrated distribution | Whole company | Distribution and ecosystem control | Access to customers, default placement, commissions, licensing and cross-selling | Apple owns the device OS, App Store review/distribution channel, key APIs, default settings, direct stores and a large installed-device channel that rivals cannot access on equal terms | Court or regulatory mandates requiring alternative distribution, payments, defaults, free interoperability or platform unbundling | **Outcome-dependent**; active legal proceedings name the end events |
| Portfolio of issued patents, copyrights, designs, trademarks and trade secrets | Whole company | Protected IP | Limits exact copying and protects differentiated implementations | Issued and registered legal rights plus protected know-how; Apple reports a large existing portfolio rather than only applications | Patent expiry, invalidation, design-around, leakage or loss of relevance as product cycles change | **Structural as a replenished portfolio**, although individual rights are time-boxed; Apple says no single right is decisive |

Primary support: [SEC, FY2026 10-K, Competition and Intellectual Property pp. 2–4](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [Apple Q4 FY2026 call, installed-base and services remarks](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/); [Apple Developer current terms](https://developer.apple.com/support/terms/apple-developer-program-license-agreement/); and the litigation sources above. The brand classification is partly judgment because Apple does not publish a controlled price-premium study.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Installed base, market share, subscription count and margins | Result mistaken for cause | Evidence for switching, network and brand mechanisms; never a standalone terminal return |
| Apple silicon and hardware/software integration | Product merit unless Apple demonstrates protected rival-unmatched cost, yield or learning economics | Product demand, margins and later outcome assumptions |
| Siri AI, iPhone Duo, HomeView and new health features | Contingent or unproven; current products may have merit, but adoption and monetization are not established barriers | Later outcome probabilities and reinvestment |
| Privacy and on-device processing | Product merit by itself; it supports the brand moat only where customers attach measured preference or trust | Brand evidence and regulatory/product risk |
| Scale, purchase commitments and procurement volume | Size is a result; other large vendors can sign supply contracts, and current memory suppliers retain pricing power | Supply availability, working capital and margin risk |
| Outsourced manufacturing and low capex ratio | Replicable operating model rather than an exclusive barrier | Reinvestment and supply-chain risk |
| R&D spending, talent, culture and management | Capability claim without a demonstrated rival-unmatched output mechanism | Execution risk and later outcome probabilities |
| Broad products and recurring Services revenue | Cushion or diversification; breadth buys time but does not itself prevent competition | Cash-flow stability and funding |
| Cash and marketable securities | Cushion, not a competitive barrier | Excess assets, liquidity and funding |
| Supplier, cloud and licensing partners | Support rivals can obtain; Apple also faces renewal, concentration and bargaining risk | Cost, availability, reinvestment and legal risk |
| Emerging-market, health, enterprise and AI opportunity | Market opportunity attracts rivals | Later outcome probabilities, not terminal moat |
| Custom components and early product launches | Head start unless protected by IP, switching or ecosystem control | Product-cycle execution and supply risk |
| Broad IP applications and employee expertise alone | Pending rights and capability claims; only issued rights and existing trade-secret protection enter the moat table | Product differentiation and legal risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much of FY2026 iPhone growth came from units, price, mix and channel fill, and how elastic is demand after price increases? | iPhone revenue rose 21% to $254.098 billion, driven by Pro models, but Apple does not disclose units or ASPs. Management raised several product prices amid memory pressure. [FY2026 10-K, p. 26](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [Q4 call, pricing and memory Q&A](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/) | Units, ASP, geographic mix, upgrade cohorts and channel inventory by model; subsequent quarterly volume and demand evidence |
| How concentrated are Services revenue and gross profit in Google search licensing and App Store commissions? | Services revenue was $123.301 billion at 76.2% gross margin; Apple identifies advertising and cloud as growth drivers and confirms Google licensing exposure but does not quantify either stream. [10-K pp. 16, 26 and 39](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) | Disaggregated revenue and gross profit, material contract terms, or court remedies that quantify affected economics |
| Can pricing and procurement offset continuing memory, advanced-node and cloud-compute costs? | Inventory rose from $5.718 billion to $14.541 billion; manufacturing commitments reached $89.7 billion; management expects memory purchase prices to keep rising and guided to a 45%–46% gross margin. [10-K pp. 28, 43 and 51](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [Q4 call](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/) | Contract pricing, supply allocation, inventory utilization and several quarters of product gross margin excluding refunds |
| What did the $13.521 billion increase in gross licensed intangible assets purchase, and what returns will it earn? | Gross licensed assets rose from $16.061 billion to $29.582 billion; FY2027 amortization is scheduled at $6.617 billion. Counterparties and economics are undisclosed. [10-K Note 6, pp. 42–43](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) | Counterparty, contract duration, revenue rights, cash commitments and attributable revenue or cost savings |
| Will Siri AI’s service revenue cover cloud inference, licensing and deferred hardware-service costs? | R&D rose 32%; management says Siri cloud costs enter Services cost of sales and additional bundled revenue is deferred over device life. [10-K p. 27](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [Q4 call, Siri accounting Q&A](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/) | Active usage, inference cost per user, paid conversion, hardware deferral amounts and incremental revenue |
| Is Greater China’s FY2026 rebound durable against Huawei and regulatory/localization pressures? | Greater China revenue rose 28% to $82.378 billion, while IDC measured Huawei at 22.6% and Apple at 18.1% of Q2 China smartphone units. [10-K p. 25](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [IDC China Q2 2026](https://www.idc.com/resource-center/blog/china-smartphone-market-decline-q2-2026/) | Local units, ASPs, upgrade cohorts, channel inventory, government restrictions and market shares after launch effects |
| How much ecosystem control survives App Store, search-default and interoperability remedies? | DMA, Epic, DOJ and Google-search proceedings each target a different part of distribution, commissions, defaults or interoperability. [10-K pp. 15–16 and 20–21](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) | Final judgments, implemented fee schedules, alternative-store adoption, developer behavior and affected Services revenue |
| Can John Ternus sustain execution while changing Apple’s secrecy and cross-team coordination costs, if those reported frictions are real? | Ternus has 25 years of Apple hardware experience but only a short CEO record; employee accounts raise unverified bureaucracy and information-flow concerns. [Apple succession announcement](https://www.apple.com/newsroom/2026/04/tim-cook-to-become-apple-executive-chairman-john-ternus-to-become-apple-ceo/); [Built In employee-review synthesis](https://builtin.com/company/apple/faq/workplace-perception) | Product cadence, senior retention, employee disclosures, operational performance and capital-allocation decisions under Ternus |
| What are Apple’s true device and customer unit economics? | Apple does not disclose units, ASP, churn, cohort retention, service attachment or customer-acquisition cost; per-device and per-subscription calculations are only intensity ceilings | Consistent unit, cohort, churn, attach-rate and gross-profit disclosures |