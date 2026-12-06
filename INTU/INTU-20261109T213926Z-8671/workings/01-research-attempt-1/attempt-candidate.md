# Intuit Inc. (NASDAQ: INTU) — Research stage

## Scope and evidence conventions

Valuation date: **November 9, 2026**, from PowerShell `Get-Date`, America/Chicago. No market quotation, sell-side estimate, reverse DCF, outcome, probability, or valuation assumption was used.

Security: **Intuit Inc. common stock, $0.01 par value, ticker INTU, listed on the Nasdaq Global Select Market**. Intuit has one publicly traded common class; each share has one vote. [S] ([Intuit FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), cover page and Note 11.)

Evidence labels:

- **[S]** sourced fact.
- **[D]** derived from sourced inputs.
- **[J]** judgment.
- **[O]** outside view or anecdotal lead, not used as a sourced fact.

All linked sources were retrieved November 9, 2026, approximately 15:40–15:53 CST. Dollar amounts are USD millions unless stated otherwise. Calculations were rerun successfully in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/INTU/INTU-20261109T213926Z-8671/workings/01-research-baseline.ps1).

I reviewed the financial statements and notes in all five latest annual filings:

- [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), filed September 9, 2026.
- [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687825000035/intu-20250731.htm), filed September 4, 2025.
- [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687824000039/intu-20240731.htm), filed September 4, 2024.
- [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687823000034/intu-20230731.htm), filed September 1, 2023.
- [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687822000028/intu-20220731.htm), filed September 2, 2022.

The latest interim filing available by the valuation date was the [Form 10-Q for the nine months ended April 30, 2026](https://www.sec.gov/Archives/edgar/data/896878/000089687826000025/intu-20260430.htm), filed May 20, 2026. It had been superseded by the July 2026 annual filing; no post-FY2026 10-Q had yet been filed.

## Principal research findings

Intuit has a high-margin, increasingly service-oriented software and transaction business: FY2026 service revenue was $18,911, or **88.17%** of total revenue [D]. The strongest evidenced competitive barrier is the accumulated data, reconciliations, integrations, training, and accountant workflow embedded in QuickBooks and professional tax products. Its platform ecosystem and Credit Karma data may strengthen that barrier, but both are more contestable.

The most important qualifications are:

- Reported segment margins are not economic margins. Intuit assigns $10,311 of FY2026 corporate, technology, selling, and other costs outside segment profit. GBS and Consumer margins of 76.86% and 73.49% therefore cannot be used as product contribution margins. [S/D]
- SBC remains material at $2,056, or 9.59% of revenue. It is already expensed in net income and must not be added back to owner cash flow. [S/D]
- The $12 billion Mailchimp acquisition cannot yet be shown to have earned an adequate return because Intuit did not report a separate fully allocated Mailchimp profit or invested-capital measure. FY2027 guidance of approximately flat Mailchimp revenue is contrary evidence to a strong current acquisition return. [S/J]
- Capital intensity is understated by physical capex alone. Intuit expensed $3,376 of R&D in FY2026, carries $18,623 of goodwill and acquired intangibles, and finances an operating loan book. [S]
- The tax franchise remains large—TurboTax’s 39.0 million federal units equal roughly 59.3% of IRS-reported self-prepared e-files—but the definitions and dates are not homogeneous enough to call this audited market share. [D]
- AI can improve Intuit’s products while also lowering software entry and migration barriers. Intuit itself identifies generative AI as a source of new competition. Whether AI reinforces or erodes switching costs remains unresolved. [S/J]

## Baseline financial inputs

### Trailing twelve months

Because the last filed fiscal year ended July 31, 2026 and no post-year-end 10-Q existed by November 9, 2026, the current- and prior-year YTD periods in the TTM bridge are both **zero-length periods**. This does not mean the October quarter generated no activity; it means no comparable post-year-end actuals had been filed.

Definitions:

- D&A = depreciation plus acquired-intangible amortization.
- Capex = purchases of property and equipment plus capitalized internal-use software.
- Working-capital investment = the negative of the cash-flow statement’s total change in operating assets and liabilities.
- Values come from the FY2026 consolidated statements of operations and cash flows. ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), Item 8, Consolidated Statements of Operations and Cash Flows.)

The April 2026 10-Q reported nine-month revenue of $17,094, net income of $4,203, depreciation of $133, acquired-intangible amortization of $495, and a $139 operating-working-capital investment. Those figures corroborate the annual filing but cannot be added to it because they are contained within FY2026. [S] ([April 2026 10-Q](https://www.sec.gov/Archives/edgar/data/896878/000089687826000025/intu-20260430.htm), pp. 4 and 9.)

### Five-year history

| Fiscal year | Revenue [S] | Operating margin [D] | Net margin [D] | D&A [S] | D&A/revenue [D] | Capex [S] | Capex/revenue [D] | WC investment [D] | WC/revenue [D] | SBC [S] | SBC/revenue [D] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 12,726 | 20.20% | 16.23% | 746 | 5.86% | 229 | 1.80% | 436 | 3.43% | 1,308 | 10.28% |
| 2023 | 14,368 | 21.86% | 16.59% | 806 | 5.61% | 260 | 1.81% | (601) | (4.18%) | 1,712 | 11.92% |
| 2024 | 16,285 | 22.29% | 18.19% | 789 | 4.84% | 250 | 1.54% | 429 | 2.63% | 1,940 | 11.91% |
| 2025 | 18,831 | 26.14% | 20.55% | 809 | 4.30% | 124 | 0.66% | 206 | 1.09% | 1,968 | 10.45% |
| 2026 | 21,448 | 27.43% | 21.29% | 846 | 3.94% | 221 | 1.03% | 4 | 0.02% | 2,056 | 9.59% |

Sources: FY2022–FY2026 Forms 10-K listed above, Item 8, Consolidated Statements of Operations and Cash Flows. The FY2024–FY2026 values were taken from the current annual filing; older filings were used to extend and cross-check the series.

Revenue grew throughout the period, while reported operating margin rose from 20.20% to 27.43% [D]. D&A and physical/software capex fell as percentages of revenue. This does not establish falling total reinvestment: FY2026 R&D was $3,376, or 15.74% of revenue [D], and acquisition goodwill and intangibles remained substantial. ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), Consolidated Statements of Operations and Balance Sheets.)

### Owner cash-flow bridge

This applies the required definition:

`net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`

“Other reinvestment” here includes net QuickBooks Capital loan-book reinvestment and cash acquisitions. The figures are reported rather than normalized. SBC is not added back.

| FY | Net income | D&A | Capex | WC investment | Loan-book reinvestment | Acquisitions | Net borrowing | Reported owner cash flow [D] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 2,066 | 746 | (229) | (436) | (414) | (5,682) | 4,882 | 933 |
| 2023 | 2,384 | 806 | (260) | 601 | (256) | (33) | (810) | 2,432 |
| 2024 | 2,963 | 789 | (250) | (429) | (236) | (83) | (89) | 2,665 |
| 2025 | 3,869 | 809 | (124) | (206) | (724) | (184) | (71) | 3,369 |
| 2026 | 4,566 | 846 | (221) | (4) | (292) | — | 1,692 | 6,587 |

The FY2026 result is not a normalized run rate because it includes $1,692 of net borrowing. Conversely, FY2022 was depressed by the Mailchimp acquisition and partly financed with new debt. Acquisition spending is episodic, while loan-book reinvestment is an operating capital requirement. [D/J]

### One-off and normalization items

| Year | Item and accounting line | Amount | Treatment for later normalization |
|---|---|---:|---|
| 2022 | Multistate attorney-general settlement, operating expense/unallocated corporate costs | 141 expense [S] | Non-recurring settlement; tax effect not separately disclosed. |
| 2023 | Net losses on other long-term investments, interest and other income/expense | 6 expense [S] | Investment remeasurement rather than core operating profit. |
| 2024 | Restructuring charge, restructuring line; included $25 SBC | 223 expense [S] | Plan-specific employee-exit and site-closure cost; do not separately add back the embedded SBC twice. |
| 2024 | Upward adjustment on long-term investments | 4 gain [S] | Non-operating investment remeasurement. |
| 2025 | Remaining restructuring charges | 15 expense [S] | Continuation of the 2024 plan. |
| 2025 | Long-term investment adjustments: $51 downward less $11 upward | 40 net expense [S/D] | The current filing resolves the gross and net amounts; use $40 net if normalizing. |
| 2026 | Restructuring charge; total plan estimate $315, substantially complete by Q1 FY2027 | 293 expense [S] | Plan-specific employee exits and site closures. |
| 2026 | Net realized and unrealized gains on long-term investments | 180 gain [S] | Non-operating investment remeasurement. |

Sources: [FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), restructuring and investments notes; [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687825000035/intu-20250731.htm), restructuring and investments notes; [FY2024 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687824000039/intu-20240731.htm), restructuring note; [FY2022 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687822000028/intu-20220731.htm), legal proceedings and segment reconciliation.

No material goodwill, acquired-intangible, or property impairment was reported for FY2022–FY2026. Acquired-intangible amortization and SBC are recurring reported expenses, not one-offs. A tax-effected normalized earnings amount cannot be established from the filings because item-specific tax effects were not supplied.

### Balance sheet, debt, and excess assets

At July 31, 2026, Intuit had $4,705 cash, $2,495 current investments, $248 long-term nonmarketable investments, and $7,720 debt principal, with $7,669 carrying value. [S] ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), balance sheet and Note 7, pp. 75–78.)

Intuit repaid $750 of September 2026 notes after year-end. Therefore:

- Pro forma debt principal: `$7,720 − $750 = $6,970` [D].
- Liquid excess assets: `$4,705 cash + $2,495 current investments − $750 repayment − $3,000 operating cash = $3,450` [D/J].
- Separately valued nonmarketable investments: $248 at carrying value [S].
- Total identified excess assets at carrying value: `$3,450 + $248 = $3,698` [D].

The **$3,000 minimum operating-cash balance is a judgment**, based on annual cash balances of $2,796, $2,848, $3,609, $2,884, and $4,705 during FY2022–FY2026, Intuit’s larger current scale, tax-season liquidity needs, and credit operations. It is not company guidance.

Excluded from excess assets:

- $5,038 of funds receivable and customer funds held, matched by $5,038 of funds payable; these support payroll/payment customers. [S]
- QuickBooks Capital notes receivable, because they are operating assets that generate lending revenue and require funding.
- Any amount needed for the operating-cash minimum.
- No additional repatriation haircut was applied: approximately 7% of cash and investments was held outside the United States, and Intuit said repatriation would not create significant incremental tax. [S]

Remaining pro forma principal maturities after the August repayment are $500 in FY2027, $400 in FY2028, $1,100 in FY2029, $720 in FY2030, $750 in FY2031, and $3,500 thereafter [S/D]. Of the $6,970:

- $6,000 is senior unsecured notes.
- $970 is secured, nonrecourse debt of a special-purpose lending subsidiary, supported only by its assets.
- No commercial paper or unsecured revolver borrowing was outstanding at year-end; available unsecured revolving capacity was $2.2 billion. [S]

### Share count

The cover page reported **267.236 million shares outstanding on August 31, 2026** [S]. FY2026 diluted EPS used approximately 276 million weighted-average basic shares plus 1 million incremental dilutive awards; 4 million awards were anti-dilutive. At July 31, 2026, Intuit also had 13.459 million unvested RSUs and 1.240 million options outstanding, but gross awards should not simply be added because vesting, forfeiture, and the treasury-stock method matter. ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), cover page, EPS note, and stock-compensation note.)

Best-supported valuation-date estimate:

`267.236 cover-page shares + 1.000 recent incremental dilution = 268.236 million diluted shares` [D].

This is an estimate, not a point-in-time diluted count disclosed by Intuit. It is preferable to adding every outstanding award gross, but the later valuation should sensitivity-test it.

### Current company guidance

Intuit issued FY2027 guidance on August 25 and reaffirmed it on September 17, 2026. [S] ([FY2026 earnings release](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000029/fy26q4earningspressrelease.htm), guidance tables; [Investor Day release](https://investors.intuit.com/news-events/press-releases/detail/1323/intuit-hosts-investor-day-reaffirms-first-quarter-and-fiscal-2027-guidance).)

| FY2027 item | Company guidance [S] |
|---|---:|
| Total revenue | $23,279–$23,512; growth 9%–10% |
| Global Business Solutions | $13,068–$13,158; growth 13%–14% |
| Consumer | $8,955–$9,088; growth 4%–6% |
| TurboTax | $5,377–$5,453; growth 2%–3% |
| Credit Karma | $2,919–$2,973; growth 11%–13% |
| ProTax | $659–$662; growth about 2% |
| Mailchimp | $1,256–$1,266; growth (1%)–0% |
| GAAP operating income | $7,408–$7,490; growth 26%–27% |
| GAAP diluted EPS | $20.12–$20.36; growth 22%–24% |

Q1 guidance was revenue of $4,294–$4,313, GAAP operating income of $716–$729, and GAAP diluted EPS of $1.71–$1.75. Actual Q1 results had not been filed by the valuation date.

Starting FY2027, Intuit’s non-GAAP presentation includes SBC because management acknowledges it is recurring. This supports treating SBC as a continuing economic cost. [S]

## Company investigation

### Business model and revenue mechanics

FY2026 had two reportable segments. Starting August 1, 2026, Mailchimp became a separate third segment.

#### Global Business Solutions

GBS serves small and mid-market businesses, self-employed workers, and accounting professionals. Its principal products are QuickBooks Online, QuickBooks Desktop, Enterprise Suite, payroll, payments, bill pay, checking, QuickBooks Capital, and Mailchimp. [S] ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), Item 1, pp. 4–8.)

Revenue mechanisms include:

- Monthly or annual accounting and payroll subscriptions recognized ratably.
- Consumption-based payment, bill-pay, and payroll services recognized when used.
- Desktop subscriptions allocated across software, support, updates, and connected services.
- QuickBooks Capital interest over the loan term and gains when loans are sold.
- Mailchimp subscriptions based principally on contacts, messaging, and product tier.

FY2026 GBS revenue was $12,864 and reported segment income was $9,887. [S] Revenue composition was:

| GBS product | FY2026 revenue [S] |
|---|---:|
| QuickBooks Online Accounting | 5,051 |
| Online Services | 4,867 |
| Total Online Ecosystem | 9,918 |
| Desktop ecosystem | 2,946 |

Online Accounting revenue rose 23%; Online Services rose 16%. Management attributed the increase to pricing, customer growth, and mix. Online ecosystem average revenue per customer rose 15%, while paying customers rose 3%; desktop revenue rose 6%, principally through price. [S] ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), Item 7, GBS results.)

These figures identify the main owner-cash-flow drivers: paying customers, price/mix, attachment and usage of payroll/payments/credit, retention, credit losses and funding needs, and the corporate/R&D costs required to support the ecosystem.

#### Consumer

Consumer includes TurboTax assisted and do-it-yourself tax preparation, Credit Karma personal-finance services, and related money offerings. ProTax supplies professional preparers.

Revenue mechanisms include:

- TurboTax product, filing, assisted-preparation, and ancillary money-service fees during the November–April tax season.
- Credit Karma fixed cost-per-action fees for approved cards or loans, and cost-per-click or lead fees in other verticals.
- ProTax desktop/cloud subscriptions, tax-form updates, electronic filing, and bank-product services.

FY2026 Consumer revenue was $8,584 and reported segment income was $6,308. [S] Product revenue was TurboTax $5,296, Credit Karma $2,641, and ProTax $647. ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), revenue-disaggregation and segment tables.)

TurboTax processed 39.0 million federal units, down from 39.9 million, while TurboTax revenue rose approximately 7.4% [S/D]. This indicates positive price, service, or mix effects despite lower units. The principal Consumer drivers are tax units, paid/free mix, assisted-service adoption, price, conversion from Credit Karma recommendations, partner economics, and annual customer reacquisition.

Most product performance obligations are completed within twelve months, which limits contractual backlog visibility. Consumer tax demand is seasonal rather than subscription-like. [S]

### Segment economics caution

| FY2026 segment | Revenue | Management-basis segment income | Apparent margin [D] |
|---|---:|---:|---:|
| GBS | 12,864 | 9,887 | 76.86% |
| Consumer | 8,584 | 6,308 | 73.49% |
| Unallocated costs | — | (10,311) | — |
| Consolidated operating income | 21,448 | 5,884 | 27.43% |

The apparent segment margins exclude substantial selling, technology, R&D, general, restructuring, and acquisition-related costs. Intuit also does not track assets by segment except certain goodwill and intangibles. Consequently, neither fully allocated product margins nor segment ROIC can be derived. [S/J]

### Industry structure and competitors

Intuit competes in several related but economically distinct markets. The company describes competition as intense and fragmented and identifies accounting software, tax preparers, banks, personal-finance marketplaces, credit bureaus, marketing platforms, and general AI systems as competitors or substitutes. It also states that generative AI may lower barriers to entry. [S] ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), Item 1, “Competition,” and risk factors.)

#### Tax preparation

The IRS reported 65.730 million self-prepared e-filed returns and 75.316 million professionally prepared e-filed returns through May 8, 2026. [S] ([IRS filing-season statistics](https://www.irs.gov/newsroom/filing-season-statistics-for-week-ending-may-8-2026), e-filing table.)

TurboTax’s 39.0 million U.S. federal units divided by the IRS’s 65.730 million self-prepared e-files equals **59.33%** [D]. This is a scale proxy, not a precise market share: Intuit’s units and IRS returns differ in reporting cutoff and potentially in included filing categories.

H&R Block reported 22.3 million returns worldwide, including 11.3 million U.S. assisted returns and 3.6 million paid U.S. DIY online returns; FY2026 revenue was approximately $3.95 billion and net income $736 million. [S] ([H&R Block FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/12659/000001265926000026/hrb-20260630.htm), Item 1 and Item 8.) Its physical expert network is a strong substitute for TurboTax Live, while its DIY scale remains materially smaller than TurboTax’s reported federal units.

The IRS Direct File pilot accepted 140,563 returns in 2024 and 295,889 in 2025. Treasury then suspended and closed it for the 2026 filing season. [S] ([GAO Direct File decision](https://www.gao.gov/products/b-337954), background and decision; [GAO 2026 filing-season preliminary report](https://www.gao.gov/assets/890/888247.pdf), p. 17.) The immediate federal-product threat has receded, but Free File, future policy changes, tax simplification, and state filing programs remain substitutes and regulatory risks.

#### Accounting and business software

Xero reported NZD 2.753 billion FY2026 revenue, 4.92 million customers, NZD 55.44 average monthly revenue per customer, monthly churn of 1.14%, EBITDA of NZD 789.5 million, and operating income of NZD 316.1 million. U.S. revenue was approximately NZD 331.7 million, including Melio. [S] ([Xero FY2026 annual results](https://company-announcements.afr.com/asx/xro/6d3a4e5c-4f18-11f1-9a59-22f46d81edf8.pdf), key financial metrics and regional revenue tables.)

Xero verifies that a global subscription/payments rival has meaningful scale, but its U.S. revenue remains much smaller than Intuit’s GBS revenue. No primary source supplies a homogeneous U.S. small-business accounting market denominator, so a defensible QuickBooks market share cannot be reported.

Other substitutes include Sage, Oracle/NetSuite, Microsoft, specialist payroll and payments providers, accountants’ own software stacks, spreadsheets, and AI-native bookkeeping. Entry is easier at the basic bookkeeping layer than at the integrated accounting, payroll, payments, tax, and compliance layer.

#### Marketing automation

HubSpot reported approximately $3.1 billion of 2025 revenue, $45.9 million net income, and 288,706 customers. [S] ([HubSpot 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1404655/000119312526046646/hubs-20251231.htm), Item 1 and financial statements.)

Klaviyo reported approximately $1.234 billion revenue, up 32%, about 193,000 customers, and a $67.8 million operating loss. [S] ([Klaviyo 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1835830/000183583026000007/kvyo-20251231.htm), Item 1 and financial statements.)

These companies verify substantial innovation and competitive investment around Mailchimp. Intuit’s FY2027 Mailchimp revenue guidance of $1,256–$1,266, or negative 1% to flat growth, is evidence that Mailchimp’s current competitive position is not producing category-level growth. [S/J]

#### Personal-finance marketplaces

Credit Karma competes with banks, card issuers, lenders, credit bureaus, and marketplaces. NerdWallet reported 2025 revenue of $836.6 million, growth of 22%, net income of $48.7 million, and millions of monthly users. [S] ([NerdWallet 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1625278/000162527826000014/nrds-20251231.htm), Item 1 and Item 8.)

Credit Karma is larger by revenue, but partners can distribute directly and financial institutions can use alternative marketplaces. Its economics depend on consumer traffic, approval/conversion rates, lender demand, credit conditions, and per-action pricing.

### Customers, suppliers, and bargaining power

No single customer represented 10% or more of revenue or accounts receivable. This limits direct customer-concentration risk. [S] ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), concentration note.)

Customer bargaining power differs by product:

- Individual small businesses and taxpayers are fragmented, limiting coordinated bargaining.
- They remain price-sensitive and can switch before another tax season or move basic accounting to a rival.
- Accountants, larger mid-market customers, and multi-product businesses have greater implementation leverage.
- Credit Karma users generally pay no direct fee; banks, lenders, insurers, and card issuers supply the monetization. Those partners can lower cost-per-action terms or shift distribution.

Supplier and partner dependencies include:

- Intuit uses two major public-cloud providers, including AWS and Google Cloud, for much of its computing, storage, networking, and database infrastructure. [S]
- Credit Karma depends on credit bureaus, lenders, banks, card issuers, and insurers for data and monetizable offers. [S]
- QuickBooks Checking and QuickBooks Capital depend on regulated bank and loan-origination partners. Intuit does not disclose enough concentration data to measure the loss of a single partner. [S]
- Intuit identifies one key single-source supplier for most financial supplies. [S]
- These providers possess operational or regulatory bargaining power, even though none is disclosed as a 10%-of-revenue supplier.

### Unit economics and returns on capital

Intuit does not disclose acquisition cost, cohort retention, product-level churn, fully allocated product contribution margin, or segment assets. Therefore, true customer lifetime value, acquisition payback, segment ROIC, and Mailchimp acquisition ROIC cannot be established.

Available proxies are:

- FY2026 gross profit: `$21,448 − $4,253 cost of revenue = $17,195`, or **80.17% gross margin** [D].
- Online ecosystem ARPC grew 15% while paying customers grew 3% [S]. This demonstrates monetization and pricing, but without churn or cohort data it cannot distinguish durable value creation from harvesting an installed base.
- TurboTax revenue divided by 39.0 million federal units is approximately **$135.79 per unit** [D]. This is not true ARPU because revenue includes Canada, assisted preparation, and ancillary money services.
- Management-basis segment margins exclude $10,311 of costs and are unsuitable for unit economics.
- A consolidated ROIC proxy using FY2026 operating income, a 24% normalized cash-tax judgment, and average invested capital retaining the $3 billion operating-cash minimum is:

`$5,884 × (1 − 24%) = $4,471.84 NOPAT`

`$4,471.84 / $23,125 average invested capital = 19.34%` [D/J].

- If all cash and investments are netted, the denominator falls to $20,125 and the proxy rises to 22.22% [D]. This is an upper bound because it assumes none of the cash is operational.
- The calculation includes acquisition goodwill and intangibles but expenses R&D rather than capitalizing it. It is therefore useful as a consolidated accounting proxy, not a product-level economic return.

QuickBooks Capital originated or purchased $6,755 of loans, sold $2,210, and received $4,253 of repayments in FY2026, producing $292 of net loan-book reinvestment [S/D]. The year-end loan book included approximately $1,468 held for investment and $179 held for sale, supported partly by $970 of nonrecourse SPV debt. Provision expense was $237. The filings do not provide sufficient vintage loss, net-yield, or customer-cohort detail to calculate lending unit economics.

### Management and incentives

Sasan Goodarzi has been CEO and a director since January 2019 and became board chair in January 2026. Sandeep Aujla has been CFO since August 2023. [S] ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), executive officers.)

The latest proxy reported FY2025 CEO total direct compensation of approximately $36.84 million: $1.3 million salary, $2.6 million annual cash incentive, approximately $8.65 million options, $8.65 million RSUs, and $15.64 million performance shares. Roughly 96.5% was incentive or equity compensation [S/D]. Performance shares emphasize three-year relative total shareholder return, with a 60th-percentile target and an additional one-year holding period for the CEO. The CEO ownership requirement is ten times salary, and clawback policies apply. ([2025 proxy statement](https://www.sec.gov/Archives/edgar/data/896878/000089687825000057/intu-20251126.htm), executive-compensation tables and “Compensation Program Elements.”)

This promotes long-term shareholder alignment but leaves two concerns:

- Relative-TSR incentives can reward capital returns even where acquisition returns are hard to verify. [J]
- Cash incentives historically used non-GAAP operating measures that excluded SBC; Intuit’s FY2027 decision to include SBC improves the measure. [S/J]

### Capital allocation record

| FY | Cash buybacks [S] | Dividends [S] | Ending shares, millions [S] |
|---|---:|---:|---:|
| 2022 | 1,861 | 774 | 281.932 |
| 2023 | 1,967 | 889 | 280.421 |
| 2024 | 1,988 | 1,034 | 280.268 |
| 2025 | 2,772 | 1,189 | 279.129 |
| 2026 | 5,412 | 1,347 | 268.384 |

Intuit repurchased 13.366 million shares in FY2026 for $5,463 on an accounting basis, approximately $408.7 per share [S/D]. Ending shares fell 10.745 million, less than the gross repurchase because employee issuance and vesting offset some retirement. Approximately $7.9 billion remained authorized. No conclusion about repurchase value is drawn because the market quote and a valuation result are excluded from this stage.

Major acquisitions:

- Credit Karma: approximately $8.1 billion stated transaction consideration and $7.2 billion purchase-accounting value, consisting principally of about $3.4 billion cash and $3.8 billion stock. [S]
- Mailchimp: approximately $12.0 billion consideration, including about $5.7 billion cash and 10.1 million Intuit shares valued around $6.3 billion. [S] ([FY2022 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687822000028/intu-20220731.htm), business-combination notes.)

Credit Karma revenue was $1,805 in FY2022, $1,634 in FY2023, approximately $1,645 in FY2024, $2,200 in FY2025, and $2,641 in FY2026 [S]. That shows a post-acquisition contraction followed by recovery, but not its return after allocated costs and capital.

Mailchimp’s standalone earnings and capital were not disclosed. FY2027 flat-to-negative growth guidance and the decision to make it a separate segment are the strongest available indicators; they do not establish its acquisition return. [S/J]

At July 2026, goodwill of $13,981 plus acquired intangibles of $4,642 totaled $18,623, or approximately 50.6% of total assets [S/D]. Absence of impairment is not proof that those acquisitions earned their cost of capital.

### Governance and ownership

Intuit has no dual-class structure or controlling shareholder. Every common share has one vote. [S]

The October 31, 2025 proxy ownership table reported:

| Holder | Shares, millions | Ownership [S] |
|---|---:|---:|
| Vanguard | 28.621 | 10.28% |
| BlackRock | 23.375 | 8.39% |
| Founder Scott Cook | 6.163 | 2.21% |
| Directors and executive officers as a group | 6.943 | 2.49% |

A later Vanguard Capital Management Schedule 13G reported 20.832 million shares, or 7.53%, as of March 31, 2026, following internal ownership/reporting changes. [S] ([Vanguard Schedule 13G](https://www.sec.gov/Archives/edgar/data/896878/000210011926000722/xslSCHEDULE_13G_X02/primary_doc.xml), cover and ownership table.) The proxy and 13G have different dates and reporting entities, so they should not be combined.

The proxy reported no related-person transaction exceeding $120,000 since the start of FY2025. [S] ([2025 proxy](https://www.sec.gov/Archives/edgar/data/896878/000089687825000057/intu-20251126.htm), “Related Person Transactions.”)

Ernst & Young issued unqualified opinions on the FY2026 financial statements and internal control over financial reporting. The 10-K did not disclose a restatement or error correction. [S] ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), audit reports, pp. 52–54.)

Combining the CEO and chair roles concentrates authority [J]. The one-share/one-vote structure, institutional ownership, related-party policy, and clean audit opinions are counterweights, but not substitutes for evaluating acquisition returns and executive performance.

### Litigation and regulation

Material proceedings from the FY2026 legal-contingencies note include:

- The FTC’s January 2024 TurboTax free-marketing order was vacated by the Fifth Circuit on March 20, 2026. The appeal deadline passed. Intuit moved on August 31 to dismiss the related federal case as moot, and the FTC agreed not to oppose; court action was still pending. [S]
- The 2022 settlement with all 50 states and the District of Columbia cost $141 million, involved no admission, and imposed advertising commitments. [S]
- An Ontario consumer class action filed in 2022 was certified on July 24, 2026; Intuit expected to appeal. [S]
- Shareholder class actions filed July 10 and August 17, 2026 alleged misleading FY2025–FY2026 statements under Securities Exchange Act Sections 10(b) and 20(a). A lead plaintiff had not yet been selected. [S]
- Intuit said it could not estimate a loss or range for these matters and did not expect existing proceedings, beyond accruals, to have a material effect. That is management’s assessment, not a resolution. [S/J]

Source: [FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), Note 13, pp. 90–91.

Applicable regulatory areas include:

- Federal and state tax e-filing, tax-preparer, disclosure, advertising, and consumer-protection rules.
- Lending, payments, money transmission, banking-partner, fair-lending, and credit-reporting requirements.
- Privacy and cybersecurity laws, including GDPR and expanding state privacy statutes.
- AI-specific rules, including provisions of the EU AI Act taking effect during 2025–2026.
- The FTC Credit Karma data-security order, which continues through 2034. [S]

The primary risks are rule change, loss or restriction of licenses/partner access, mandated free or simplified tax filing, price or disclosure restrictions, privacy limits on data use, and remediation or litigation following security failures.

### Outside-view checks

These sources were used only to locate possible erosion channels:

- A practitioner discussion about leaving QuickBooks describes migration, historical-data access, and change management as difficult, while other users report that they did switch. [O] ([Reddit practitioner discussion](https://www.reddit.com/r/quickbooksonline/comments/1sl1xnm/anyone_actually_switched_off_qbo_recently/).)
- A separate discussion of a 2026 QuickBooks price increase includes users investigating or moving to Xero. [O] ([Reddit price discussion](https://www.reddit.com/r/QuickBooks/comments/1va6t6d/41_price_increase/).)
- TurboTax had very low unsolicited ratings on [BBB](https://www.bbb.org/us/ca/mountain-view/profile/computer-hardware/turbo-tax-intuit-1296-14002736/customer-reviews) and [Trustpilot](https://www.trustpilot.com/review/turbotax.intuit.com), with recurring complaints about fees and support. [O] These samples are self-selected and not representative.
- J.D. Power’s 2025 tax-preparation study put TurboTax at 708, behind TaxSlayer at 712 and just ahead of H&R Block at 706, based on 1,969 customers. [O] ([J.D. Power study](https://www.jdpower.com/business/press-releases/2025-us-tax-preparation-satisfaction-study).)

The evidence supports real QuickBooks switching friction but also shows price and service quality as plausible erosion channels. It does not establish that TurboTax currently commands a measurable brand premium.

## Competitive-advantage assessment

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $21,448 [S] | $0: no filed post-FY period | $0: matching zero-length period | $21,448 [D] |
| Net income attributable to Intuit | $4,566 [S] | $0 | $0 | $4,566 [D] |
| D&A | $846 = $187 depreciation + $659 acquired-intangible amortization [S] | $0 | $0 | $846 [D] |
| Capex | $221 = $175 PP&E + $46 internal-use software [S] | $0 | $0 | $221 [D] |
| Working-capital investment | $4 [D] | $0 | $0 | $4 [D] |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| QuickBooks accounting, payroll, payments, and accountant workflow | Switching costs and lock-in | Retained demand, pricing/mix gains, and cross-sell of payroll, payments, bill pay, and credit. FY2026 online ARPC rose 15% and paying customers 3%. [S] | Years of ledger and payroll data, reconciliations, rules, integrations, employee training, accountant familiarity, and the operational risk of changing a financial system. Practitioner reports are consistent with migration pain but are anecdotal. | Reliable one-click migration that preserves history, reconciliations and integrations; accountants support rivals at parity; AI removes retraining and implementation work; or price/service deterioration outweighs switching cost. | **Structural**, with technology, imitation and customer-power erosion channels. |
| ProTax professional preparation workflow | Switching costs and lock-in | Retains professional preparers and e-file/service revenue. | Prior-year returns, forms, office procedures, staff training, bank-product and e-file integration, and the seasonal risk of changing systems. | Rival migration reaches verified parity, common data standards remove historical-data friction, or regulatory/tax simplification makes current workflows obsolete. | **Structural**, attacked by substitution and technology change. |
| TurboTax prior-return data and filing familiarity | Switching costs and lock-in | Improves annual return and assisted-service conversion; supports mix and price even when units decline. [S/D] | Stored prior returns, imported tax data, identity/e-file credentials, household familiarity, and perceived filing-error risk. | Prefilled government/private filing, portable tax records, or rival/AI tools make migration and verification effectively frictionless; trust erosion can also overcome the barrier. | **Outcome-dependent**, because tax policy and AI can materially change the friction. |
| QuickBooks accountant/developer ecosystem | Network effects | A broader set of accountants and integrations makes QuickBooks more useful to businesses; the installed business base attracts complementors. | Platform-specific integrations, certified-accountant workflows, application interfaces, and complement development already exist. | Accountants and developers multihome at equal cost, open APIs make integrations portable, or AI/common data layers make platform-specific complements irrelevant. | **Outcome-dependent**; multihoming and open standards weaken exclusivity. |
| Credit Karma permissioned and partner data, including Lightbox | Proprietary data and evidence base | Potentially improves approval certainty, offer matching, conversion, and partner economics. | Longitudinal member attributes, credit-bureau data, observed responses, and participating lenders’ underwriting information are combined in an operating system already in use. | Loss of bureau/lender access, privacy or portability rules, data degradation, or banks/bureaus/rivals building an equivalent evidence set. Intuit has not disclosed enough measured incremental lift to prove the benefit’s size. | **Outcome-dependent**; regulation, supplier power and rival data are direct erosion channels. |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Intuit Assist, GenOS, AI agents, expert-assistance quality | Product merit unless protected by a proven data or switching barrier; rivals also have access to foundation models. | Product adoption, execution evidence, and whether AI strengthens or erodes the identified switching/data moats. |
| Large addressable markets and digitization of small businesses | Market opportunity attracts entrants rather than deterring them. | Industry demand and weigh-stage evidence. |
| Pending AI capabilities, Enterprise Suite expansion, and new pilots | Contingent or unproven. | Execution milestones and future evidence; no current growth or margin support until demonstrated. |
| Management expertise, culture, “durable innovation,” and R&D spending | Capability claim without a separately demonstrated result rivals cannot match. | Execution quality and reinvestment requirement. |
| 88% service revenue, breadth across tax/accounting/credit/marketing, and liquidity | Cushion or diversification; it reduces volatility but does not block rivals. | Funding resilience and business-risk analysis. |
| AWS, Google Cloud, bank partners, credit bureaus, and capital markets | Support rivals can also obtain; several suppliers have bargaining power. | Supplier, continuity, regulatory and funding risk. |
| More than 40 years in tax/accounting and early entry | Head start, not a barrier by itself. | Evidence only where it has produced data, workflow switching costs, or ecosystem effects. |
| Scale, installed base, revenue growth, high margin, retention, and TurboTax unit share | Result mistaken for cause. The relevant causes are workflow/data switching cost and ecosystem participation. | Evidence of benefit, never the barrier itself. |
| Patent portfolio and trademarks | Protected IP not established as a material exclusionary moat: Intuit says it is not materially dependent on any individual patent or group. | Legal defense and product-risk analysis. |
| E-file, lending, payments, and money-transmission licenses | Necessary regulatory standing, but competitors can obtain comparable approvals; no exclusive allocation was identified. | Compliance cost, operating risk, and possible entry friction—not a moat. |
| TurboTax brand and trust | No primary evidence of a durable price premium or preference; outside satisfaction evidence shows little separation and review sites show trust complaints. | Customer acquisition, conversion, litigation and regulatory risk. |
| Mailchimp contact data and automation | Some customer switching friction exists, but HubSpot/Klaviyo scale and flat Mailchimp guidance prevent classifying it as an evidenced durable barrier. | Open acquisition-return and competitive-position question. |
| Credit Karma consumer reach | Installed base is a result; users are not contractually captive, and banks, bureaus and marketplaces can reach similar consumers. | Traffic, conversion and partner-bargaining evidence. |
| Customer-fund balances and lending SPV finance | Funding support, but payment/payroll rivals can obtain analogous structures and the funds are matched by obligations. | Liquidity, credit and funding analysis. |
| Low physical capex | Result mistaken for low total reinvestment; R&D, SBC, acquisition capital and loan-book funding are substantial. | Owner-cash-flow reinvestment and return-on-capital analysis. |
| IRS Direct File suspension | Rival weakness or policy reversal, not a locked-in barrier. | Regulatory/substitution risk; the program could be replaced or revived. |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Is QuickBooks ARPC growth durable value capture or harvesting of switching costs ahead of churn? | Online ARPC rose 15% and paying customers 3%; desktop growth was price-led. Outside practitioner reports show both migration pain and price-driven switching. ([FY2026 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), GBS MD&A.) | Cohort retention and churn by tier, gross additions, price/mix bridge, attachment rates, and competitive win/loss data. |
| Can Mailchimp earn an acceptable return on its approximately $12 billion purchase price? | FY2027 guidance is negative 1% to flat; Intuit has not disclosed a fully allocated standalone margin or capital base and is only now separating the segment. | Separate Mailchimp revenue, fully allocated operating profit, cash flow, customer retention, acquisition cost, and impairment-test assumptions. |
| Does AI reinforce Intuit’s data/workflow position or reduce switching costs faster? | Intuit has deployed AI capabilities but also says generative AI lowers entry barriers. The current filings contain no controlled migration-accuracy or churn evidence. | Verified data-conversion accuracy, AI product adoption, customer win/loss and churn measures, and evidence on whether platform-specific integrations remain necessary. |
| What is the true incremental return by product after corporate costs, R&D and SBC? | FY2026 segment income excludes $10,311 of unallocated costs, and Intuit does not report segment assets. Consolidated ROIC proxy is 19.34%, but product returns cannot be derived. | Fully allocated product P&Ls, customer acquisition and retention cohorts, segment capital, and a reconciliation of shared R&D/infrastructure. |
| Will QuickBooks Capital’s credit and funding costs remain attractive as volume grows? | FY2026 loan originations/purchases were $6,755, net loan-book reinvestment $292, provision $237, and secured SPV debt $970. Vintage net yields and losses are not disclosed. | Vintage loss curves, average balances, net interest and sale yields, funding costs, concentrations, recoveries, and stress performance. |
| Can TurboTax maintain trust and paid conversion under pricing, free-file and regulatory pressure? | Revenue rose despite lower units; the FTC order was vacated, but the state settlement, pending litigation, weak unsolicited reviews, and close J.D. Power scores show erosion channels. | Paid/free mix, returning-customer retention, assisted-service conversion, complaint and refund trends, court dispositions, and future federal/state filing policy. |
| Can Enterprise Suite move upmarket without materially higher acquisition and implementation costs? | Intuit identifies mid-market expansion as a strategy, but does not disclose Enterprise Suite customers, ARR, implementation cost, churn, or contribution margin. | Customer count and ARR, implementation time and cost, partner capacity, gross retention, expansion rate, sales payback, and fully allocated contribution margin. |

The closing research finding is that Intuit’s defensible advantage is concentrated in embedded financial workflows and accumulated customer data—not its size, reported segment margins, brand assertions, or low physical capex.