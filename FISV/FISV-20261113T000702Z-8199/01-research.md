# Fiserv, Inc. (NASDAQ: FISV) — research stage

All dollars are USD millions unless stated otherwise. “Fact” means directly reported; “derived” means calculated from cited filing inputs; “judgment” is explicitly labeled. All linked sources were retrieved or last checked on November 12, 2026 at 18:25 CST.

I reviewed Fiserv’s latest interim filing and six fiscal years of annual filings: the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835425000047/fi-20241231.htm), [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835424000037/fi-20231231.htm), [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835423000004/fisv-20221231.htm), [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835422000004/fisv-20211231.htm), and [2020 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835421000004/fisv-20201231.htm), principally Items 1, 7, and 8 and their notes. The latest interim source is Fiserv’s [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), including Notes 6, 8, 10, 15, 17, and 18.

The reproducible decimal-arithmetic workings are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/FISV/FISV-20261113T000702Z-8199/workings/01-research-baseline.ps1).

## Valuation date and security

- **Valuation date:** November 12, 2026. This is the date returned by PowerShell `Get-Date`; the timestamp used was `2026-11-12T18:25:25-06:00`.
- **Security:** Fiserv, Inc. common stock, $0.01 par value, ticker **FISV**, listed on the **Nasdaq Stock Market LLC**. These are facts from the latest 10-Q cover and the current [June 2026 Form 8-K, cover](https://www.sec.gov/Archives/edgar/data/798354/000119312526270336/d153349d8k.htm).
- Fiserv transferred the common-stock listing from NYSE, where it had traded as `FI`, to Nasdaq under `FISV` on November 11, 2025. [2025 Form 10-K, Item 5](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).
- Only common shares were outstanding at the 2026 proxy record date; they voted as one class with one vote per share. Preferred shares are authorized but none are issued. [Fiserv 2026 proxy, “Who Can Vote,” pp. 86–87](https://www.sec.gov/Archives/edgar/data/798354/000114036126013003/ny20062579x1_def14a.htm).

## Research conclusions

1. Fiserv contains two economically different businesses. Financial Solutions supplies mission-critical bank-core, issuer, debit-network, and digital-payment processing, where customer conversion costs support retention. Merchant Solutions combines acquiring, enterprise commerce, reseller processing, and Clover; it has more visible volume growth but also more price, service, channel, and substitution pressure.

2. The TTM GAAP loss is not an operating run-rate. It includes a $6,452 non-cash goodwill impairment, net of a $50 tax benefit. But the deterioration is not purely accounting: nine-month 2026 organic revenue fell 3%, Merchant margin fell to 28.4% from 35.3%, Financial margin fell to 38.3% from 46.3%, and operating cash flow fell to $3,094 from $4,118. [Fiserv Q3 2026 release, pp. 1–2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

3. The raw TTM owner-cash bridge is negative $6,452, primarily because it includes the impairment-laden loss, $3,457 of net debt repayment, and $451 of acquisition cash reinvestment. A mechanical application of Fiserv’s own non-GAAP adjustments—without double-adding acquisition amortization—produces only $189 after net borrowing and acquisitions. Neither amount is a forecast or a normalized estimate.

4. Fiserv’s defensible advantages are narrower than its scale claims. I find demonstrated switching costs in Financial Solutions and contract/workflow switching costs in the integrated Clover base. Scale, installed base, recurring revenue, regulatory registrations, partnerships, brand assertions, and data claims do not independently qualify as moats without evidence that rivals cannot obtain or replicate them.

5. Capital allocation has been aggressive: $23,852 of cash share repurchases in 2020–2025 versus $8,259 of cash capex. At September 30, 2026, debt remained $27,063 and cash available to the parent was $545. The $6,452 impairment and 2024 WFMS impairment are evidence that historical acquisition and alliance capital did not all earn the originally recorded carrying values.

## Baseline inputs

### TTM construction and owner cash

The TTM calculation is FY2025 + nine months 2026 − nine months 2025. The income-statement and cash-flow inputs come from the [2025 Form 10-K, Consolidated Statements of Income and Cash Flows, pp. 47 and 51](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm) and the [Q3 2026 Form 10-Q, pp. 1 and 4–5](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Important definitions:

- Reported D&A includes financing-cost and debt-discount amortization. Operating D&A used in owner cash excludes that financing component.
- Working-capital investment is the negative of the cash-flow contributions from trade receivables, prepaid and other assets, contract costs, accounts payable and other liabilities, and contract liabilities.
- Settlement assets and obligations are excluded from working capital because they were equal at $16,339 at September 30, 2026.
- Other reinvestment includes merchant/Clover Capital and settlement-anticipation advances plus cash business acquisitions.
- SBC remains an expense in net income and is not added back.

The raw bridge is:

\[
-3{,}932 + 3{,}321 - 1{,}880 - 258 - 246 - 3{,}457
= -6{,}452
\]

This is a **derived, unnormalized** amount.

Fiserv’s company-defined TTM adjusted net income is derived as $4,745 FY2025 + $2,876 YTD2026 − $3,679 YTD2025 = $3,942. That measure adds back $1,233 of acquired-intangible amortization. Because the owner-cash formula already adds operating D&A, combining $3,942 with full D&A would double-count that amortization. Removing the $1,233 duplication produces mapped net income of $2,709 and:

\[
2{,}709 + 3{,}321 - 1{,}880 - 258 - 246 - 3{,}457
= 189
\]

The $189 is only a **derived mapping of management’s adjustments**, not my normalized owner-cash judgment. In particular, later stages must decide how much transformation, severance, acquisition, and merchant-advance investment recurs.

If owner cash including net borrowing is used as equity cash flow, the $27,063 debt must not also be subtracted from value. Alternatively, later stages may exclude net borrowing from cash flow and subtract net debt separately.

### Six-year operating history

These are derived ratios from the audited annual statements. D&A includes depreciation, other amortization, acquired-intangible amortization, and financing-cost amortization. Net margin uses income attributable to Fiserv.

| Fiscal year | Revenue | GAAP operating margin | Attributable net margin | D&A / revenue | Cash capex / revenue | Working-capital investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2020 | $14,852 | 12.47% | 6.45% | 21.93% | 6.06% | 1.42% | 2.48% |
| 2021 | 16,226 | 14.10% | 8.22% | 20.02% | 7.15% | 3.05% | 1.47% |
| 2022 | 17,737 | 21.09% | 14.26% | 18.11% | 8.34% | 4.19% | 1.82% |
| 2023 | 19,093 | 26.26% | 16.07% | 16.56% | 7.27% | 4.78% | 1.79% |
| 2024 | 20,456 | 28.74% | 15.31% | 15.34% | 7.67% | 1.65% | 1.79% |
| 2025 | 21,193 | 27.45% | 16.42% | 15.13% | 8.32% | 0.04% | 1.68% |

The rising GAAP operating margin through 2024 largely reflects falling First Data integration and acquisition-amortization burdens, not a comparable rise in segment margins. Acquisition amortization remains substantial, and 2026 segment margins subsequently contracted.

### Current guidance

Fiserv’s current 2026 guidance is:

- Organic revenue change of **(1%) to 0%**.
- Adjusted EPS of **$7.20–$7.40**.
- A Project Elevate savings target of **$1 billion**, raised from $500 million.
- An expected $500 share repurchase in Q4 2026.

These are sourced facts, not forecast inputs selected here. Fiserv does not provide a GAAP EPS reconciliation because of the stated variability of excluded items. [Fiserv Q3 2026 earnings release, “Outlook for 2026” and pp. 2–3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

The current revenue and EPS ranges replaced the initial FY2026 guidance of 1%–3% organic growth and $8.00–$8.30 adjusted EPS. [Fiserv Q4 2025 release, “Outlook for 2026”](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm).

### One-offs and normalization candidates

Amounts below are facts unless explicitly marked derived. Acquired-intangible amortization is shown because management excludes it, but it is not economically a one-time item and must not be added twice in owner cash.

| Period | Item and amount | Financial-statement location and interpretation |
|---|---|---|
| 2020 | Merger/integration $902; severance $108 | SG&A/cost lines; primarily First Data integration. |
| 2020 | Net business-sale gain $464 | Gain on sale of businesses; included $428 from Investment Services and $36 from the BAMS dissolution. |
| 2020 | Facility impairment $124; accelerated vendor-asset amortization $118 | SG&A/cost lines; non-recurring facility/vendor decisions. |
| 2020 | Acquired-intangible amortization $2,024 in management’s reconciliation | Recurring finite-lived acquisition-accounting expense; not a one-off owner-cash add-back because D&A is already added. |
| 2021 | Merger/integration $865; severance $81; facility impairment $15; discrete tax charge $118 | Merger/severance and SG&A/tax lines. |
| 2021 | Acquired-intangible amortization $1,982 | Same double-counting caution. |
| 2022 | Merger/integration $173; severance $209; facility impairment $14 | SG&A/cost lines. |
| 2022 | Net sale gain $54 | $137 merchant-contract gain plus $44 Costa Rica/SIS gains, less $127 Korea disposal loss. |
| 2022 | Acquired-intangible amortization $1,814 | Recurring acquisition-accounting expense. |
| 2023 | Merger/integration $158; severance $74 | Operating expenses. |
| 2023 | Net asset/business-sale gain $167; Argentine-peso devaluation $71; Canadian tax-law charge $27 | Sale-gain, other-expense, and tax lines. |
| 2023 | Acquired-intangible amortization $1,623 | Recurring acquisition-accounting expense. |
| 2024 | Merger/integration $81; severance $157 | Operating expenses. |
| 2024 | WFMS equity-method impairment $595; total company-defined equity-method impairment adjustment $635 | Loss from unconsolidated affiliates. WFMS’s April 2025 non-renewal caused the principal charge. |
| 2024 | Terminated-pension settlement charge $147 | Other expense; non-cash settlement. |
| 2024 | Acquired-intangible amortization $1,420 in the adjusted reconciliation; $1,423 on the cash-flow statement | Difference reflects the scope of management’s non-GAAP definition. |
| 2025 | Merger/integration $59; One Fiserv $86; severance $79; incremental CEO-transition compensation $52 | Operating expenses. |
| 2025 | Net business/distribution gain $120; investment gain $74 on the cash-flow statement, of which management adjusted $68 | Gain lines. |
| 2025 | Argentine non-cash FX loss $159; management adjusted only the $39 one-day devaluation | Other expense. The distinction should be retained. |
| 2025 | Acquired-intangible amortization $1,304 | Recurring acquisition-accounting expense. |
| TTM | Goodwill impairment $6,452, net of a $50 tax benefit | Separate operating-expense line; $6,402 net adjustment. Merchant reporting units were impaired $3,692 and Financial units $2,760. |
| TTM | Facility impairment $68 | SG&A. Management’s broader disposition adjustment described an $85 facility impairment and other charge. |
| TTM | Merger/integration $95; One Fiserv $560; severance $219 | Derived from FY + current YTD − prior YTD management reconciliations. |
| TTM | GAAP net disposition gain $194 | Derived as $120 + $191 − $117. Management’s narrower selected non-GAAP disposition adjustment was negative $98. |
| TTM | Gross early-debt-extinguishment gain $183; $156 net management adjustment after related hedge amounts | Non-operating income and interest expense. |
| TTM | Argentine FX loss $65 | Derived as $159 + $23 − $117. |
| TTM | Acquired-intangible amortization adjustment $1,233 | Derived as $1,304 + $923 − $994; do not add again to an owner-cash bridge containing D&A. |
| 2026 YTD | $293 valuation-allowance tax benefit, partly offset by $39 of unrecognized-tax-benefit expense, $35 of SBC tax expense, and $39 of foreign valuation allowances | Income-tax provision; discrete items. |

Historical adjustment amounts come from Fiserv’s [2023 annual report, adjusted-income reconciliation](https://www.sec.gov/Archives/edgar/data/798354/000114036124017625/ny20017254x3_ars.pdf), [2024 Form 10-K, WFMS impairment note](https://www.sec.gov/Archives/edgar/data/798354/000079835425000047/fi-20241231.htm), [2025 earnings reconciliation](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm), and [Q3 2026 reconciliation, pp. 6–8](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

The 2026 impairment used reporting-unit discount rates of 14%–18%, revenue CAGRs of 1%–8%, and terminal growth of 0%–4%. The impaired units retained $13,065 of goodwill, while another Financial reporting unit with $1.8 billion of goodwill had only about a 10% fair-value cushion. [Q3 2026 10-Q, Note 6, pp. 8–10](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## Balance sheet, debt, and shares

### Debt and maturity structure

At September 30, 2026:

- Current debt: $1,254.
- Long-term debt: $25,809.
- Total carrying debt: **$27,063**.
- Senior-note amounts before discounts and hedge adjustments: $22,392.
- Commercial paper: $1,610.
- Revolver: $240.
- Foreign credit lines: $641.
- Finance leases and other financing obligations: $2,421.
- Unamortized discounts and hedge adjustments: negative $241.

Fiserv reported compliance with all debt covenants. The principal covenant permits consolidated leverage up to 3.75 times. Variable-rate debt was approximately $2,491, with a 7.082% weighted rate at September 30. [Q3 2026 10-Q, Note 10, pp. 21–24 and Item 3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

| Senior-note maturity year | Amount |
|---|---:|
| 2027 | $1,803 |
| 2028 | 3,452 |
| 2029 | 3,000 |
| 2030 | 2,988 |
| 2031 | 3,106 |
| 2032 | 880 |
| 2033 | 2,200 |
| 2034 | 2,219 |
| 2035 | 1,000 |
| 2036 | 738 |
| 2049 | 1,006 |
| **Total** | **$22,392** |

Fiserv also guarantees Sagent facilities through March 2030. Sagent had a $219 term loan and $29 drawn revolver against $43 of revolver capacity, making maximum current exposure approximately $262 before recoveries. Fiserv recognized $2 of non-contingent and $2 of contingent guarantee liabilities. This guarantee is not included in Fiserv’s $27,063 debt. [Q3 2026 10-Q, “Debt Guarantees”](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Excess assets

- Unrestricted balance-sheet cash was $545.
- Settlement cash of $713 is held for merchants or other payees and is matched by settlement obligations; it is not an excess corporate asset.
- Restricted cash was $68 and is excluded.
- Investments in unconsolidated affiliates were $1,122, including merchant alliances, lending ventures, and strategic investments. They contribute operating income and are not treated as excess assets.
- Other equity securities without readily determinable fair values were $109 and described as strategic/operating investments; they are not treated as excess without a separable valuation and removal of their income.

**Judgment:** minimum operating cash is $500, approximately 2.4% of TTM revenue and close to the current $545 balance. Historical year-end unrestricted cash was $902 in 2022, $1,204 in 2023, $1,236 in 2024, and $798 in 2025, while the company continued operating with $545 in September 2026. This produces **$45 of excess cash**. The filing does not give enough jurisdictional detail to establish how much cash is trapped abroad, so no additional amount is assumed. [Q3 2026 10-Q, balance sheet and cash reconciliation, pp. 3 and 6](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Diluted shares

- Fact: 532,047,720 common shares were outstanding on October 30, 2026. [Q3 2026 10-Q, cover](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).
- Fact: Q3 GAAP diluted shares were 531.8 million because the loss made potential shares anti-dilutive; 7.1 million RSUs were excluded. Fiserv’s adjusted Q3 calculation used 533.6 million shares, or 1.8 million more than GAAP. [Q3 2026 release, adjusted-income reconciliation](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).
- **Derived valuation-date proxy:** 532.047720 + 1.8 = **533.847720 million diluted shares**.

This is preferable to adding every unvested award because not every RSU, PSU, or option will vest or be dilutive. It remains an estimate because no treasury-stock calculation exists for November 12 itself.

## Company investigation

### Business model

Fiserv generated 80% of FY2025 revenue from processing and services and 20% from products. Processing revenue is generally account- or transaction-based under multi-year contracts with generally high renewal rates. Product revenue includes software licenses, data and analytics, print/card production, and POS hardware. [2025 Form 10-K, Business and “Components of Revenue and Expenses,” pp. 1–5 and 34](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Contracts use fixed, declining per-unit, transaction, account, and monthly-minimum pricing. At year-end 2025, disclosed fixed or minimum remaining performance obligations totaled a derived $7,568 through 2029 and thereafter. That amount excludes most variable transaction revenue recognized under the as-invoiced practical expedient, so it is not total backlog. [2025 Form 10-K, Note 3, “Transaction Price Allocated to Remaining Performance Obligations,” pp. 63–64](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Merchant Solutions comprises:

- **Small Business:** Clover POS, payments, and business-management software sold to merchants and through ISVs and resellers.
- **Enterprise:** acquiring, e-commerce, security, fraud, omnichannel, and commerce-orchestration services for larger merchants.
- **Processing:** services supplied through financial institutions, alliances, ISOs, and resellers that own the merchant relationship.

Financial Solutions comprises:

- **Digital Payments:** debit processing and networks, bill payment, P2P and account-to-account payments, and fraud/security.
- **Issuing:** credit, debit, and prepaid issuer processing, card production, statements, and government payments.
- **Banking:** deposit and loan account processing, core systems, digital banking, risk, consulting, and check processing.

Corporate and Other contains postage reimbursements, acquired-intangible amortization, unallocated corporate cost, transformation expenses, impairments, and disposition gains and losses. [Q3 2026 10-Q, Note 18, pp. 30–34](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

The principal owner-cash drivers are:

- Merchant count, merchant retention, GPV and transactions.
- Clover software and value-added service attachment.
- Financial-institution accounts, cards, and transactions processed.
- Renewal, pricing, and attrition in Banking and Issuing.
- Product and license timing, especially data and analytics.
- Network, distribution-partner, technology, and personnel cost.
- Capex and capitalized software, currently around 8%–9% of revenue.
- Acquisition spending, merchant advances, working capital, interest, and net debt repayment.

### Industry and competitors

Payments and bank technology are fragmented at the product level but concentrated among a few scaled processors at the infrastructure level. Fiserv competes with traditional processors, banks’ in-house systems, card networks, merchant acquirers, ISOs, ISVs, cloud/software providers, fintechs, and large technology companies. Entry is easiest in software and merchant front ends; it is harder in regulated processing, settlement, issuer platforms, and bank cores because of certification, reliability, integration, and migration requirements. Fiserv itself describes the market as highly dynamic and increasingly competitive. [2025 Form 10-K, “Competition” and risk factors](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Comparable shares cannot be placed on one denominator: companies disclose GPV, transactions, merchants, locations, institutions, or revenue on inconsistent scopes. The most useful primary operating comparisons are:

| Market | Fiserv position | Selected rivals and economics |
|---|---|---|
| Merchant acquiring and commerce | Company-reported $4.6 trillion GPV and approximately 35% of U.S. GPV; FY2025 Merchant revenue $10,140 and operating income $3,502, a 34.5% margin. The 35% figure is Fiserv’s own analysis, not independently audited. [Fiserv 2026 Investor Day materials](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm) | Global Payments completed Worldpay and the FIS issuer acquisition in January 2026; company materials describe more than six million merchant locations and approximately $3.7 trillion of volume. Pre-transaction FY2025 GPN Merchant revenue was $7,706 and operating income $2,735. [Global Payments 2025 Form 10-K, Business and segment note](https://www.sec.gov/Archives/edgar/data/1123360/000112336026000008/gpn-20251231.htm). Square reported 4.5 million sellers and $250 billion GPV; Toast reported 164,000 locations and $195.1 billion GPV. [Block 2025 Form 10-K, business metrics](https://www.sec.gov/Archives/edgar/data/1512673/000162828026012254/xyz-20251231.htm); [Toast 2025 Form 10-K, KPIs](https://www.sec.gov/Archives/edgar/data/1650164/000165016426000057/tost-20251231.htm). |
| Bank core, digital, and issuer processing | FY2025 Financial revenue $9,664 and operating income $4,380, a 45.3% margin. Scope includes issuer and debit-network activities, so it is broader than a pure bank-core comparison. | FIS Banking Solutions reported $7,285 revenue and $3,165 adjusted EBITDA, a 43.4% margin, before including the acquired issuer business. [FIS 2025 Form 10-K, segment note](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm). Jack Henry reported $2,544 revenue and $635 operating income, a 25.0% margin, and said it serves over 900 of roughly 4,300 sub-$55 billion U.S. banks and over 700 of roughly 4,400 credit unions. [Jack Henry 2026 Form 10-K, Business and financial statements](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm). |

Fiserv sits among the largest merchant processors and bank-technology vendors, but this position does not eliminate substitution. Cloud-native platforms, modular cores, Stripe/Adyen-style gateways, Square, Toast, Global Payments/Worldpay, FIS, Jack Henry, and in-house processing constrain pricing and can reduce migration costs over time.

### Customers and suppliers

- No customer is disclosed as contributing 10% or more of consolidated revenue. That supports low disclosed consolidated concentration but does not establish low concentration within individual products, countries, alliances, or reporting units.
- Customer contracts are normally multi-year and often contain fixed or monthly minimums, but large banks, merchants, government clients, and alliance partners can demand pricing concessions, switch modules, insource, or decline renewal.
- The clearest concentration warning is WFMS: Wells Fargo’s 2024 non-renewal caused a $595 impairment and ended the joint venture on April 1, 2025, although a separate processing agreement continued.
- Distribution uses Fiserv’s direct sales force, financial institutions, joint ventures, agent sales forces, ISVs, ISOs, revenue-sharing alliances, and referral partners. The breadth diversifies the channel but also leaves economics partly controlled by partners.
- Merchant-alliance related-party processing and service fees were $90 in 2025, $140 in 2024, and $177 in 2023. [2025 Form 10-K, Note 18, “Transactions with Related Parties”](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).
- Key suppliers and counterparties include Visa, Mastercard, other card and debit networks, acquiring and sponsoring banks, ACH operators, hosting and technology providers, and suppliers of POS devices, chips, cards, paper, and communications services.
- Card networks can change fees, rules, and capital requirements. Fiserv states it may have to absorb some network-fee increases rather than pass them fully to customers—direct evidence of supplier and customer bargaining pressure. [2025 Form 10-K, Risk Factors, “Changes in card association and debit network fees”](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

### Unit economics and capital returns

Fiserv does not disclose merchant cohorts, customer acquisition cost, gross profit per Clover merchant, churn, lifetime value, or segment invested capital. It also states that management does not allocate asset data to reportable segments. Therefore, precise segment or customer-level ROIC cannot be established.

Available proxies are:

- Fiserv reported approximately $3.3 billion of 2025 Clover revenue, about 0.9 million merchants, and rounded GPV of approximately $300 billion. Derived proxies are about **$3,667 revenue per merchant** and **1.10% revenue/GPV**. These are not a take rate or contribution margin because Clover revenue includes software, processing, equipment, and other services, and all three inputs are rounded.
- FY2025 Merchant segment operating margin was 34.5%; Financial was 45.3%. Corporate and Other absorbs most acquired-intangible amortization, so these are not fully burdened returns.
- Fiserv capitalized $481 of sales commissions and $558 of conversion/implementation cost at year-end 2025, and amortized $228 during the year. These amounts show the cost and duration of onboarding but do not disclose the customer’s own migration cost. [2025 Form 10-K, Note 3, “Contract Costs,” p. 64](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).
- **Derived rough group GAAP ROIC:** 2025 effective tax rate = $811 / $4,264 = 19.02%; NOPAT = $5,818 × (1 − 19.02%) = $4,711.43. Book invested capital was $51,290 at year-end 2024 and $54,008 at year-end 2025, defined as debt + total equity − cash. Average capital was $52,649, producing **8.95% ROIC**. This is a judgmental group-level check that includes acquisition goodwill and is not a segment or cohort return.

### Management and capital allocation

Takis Georgakopoulos became CEO on June 14, 2026 after Michael Lyons resigned immediately on June 12. Georgakopoulos previously led JPMorgan’s payments business and joined Fiserv in 2024. His package includes $1.3 million salary, 200% target cash incentive, and expected annual equity of $18.6 million, with 60% PSUs and 40% RSUs for 2027 awards. Paul Todd is CFO. [Fiserv June 15, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/798354/000119312526270336/d153349d8k.htm).

The record contains both successful integration and capital-allocation concerns:

- The 2019 First Data acquisition had an accounting purchase price of $46.5 billion and transformed Fiserv’s merchant and issuer exposure. [2020 Form 10-K, Note 1 and Note 4](https://www.sec.gov/Archives/edgar/data/798354/000079835421000004/fisv-20201231.htm).
- Cash repurchases totaled a derived **$23,852** in 2020–2025, compared with **$8,259** of cash capex. Diluted weighted-average shares fell from 683.4 million in 2020 to 549.0 million in 2025.
- Fiserv has never paid a common dividend and directs cash principally to capex, merchant/settlement advances, repurchases, acquisitions, and debt repayment. [2025 Form 10-K, Items 5 and 7](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).
- Fiserv spent $820 cash on acquisitions in 2025, including StoneCastle, CCV, Payfare, TD Merchant Canada, CardFree, Money Money, Pinch Payments, and SCG.
- The 2024 WFMS impairment, $6,452 2026 goodwill impairment, management turnover, and reduction in 2026 guidance are contrary evidence to the claim that all historical acquisition and buyback capital was allocated at attractive returns.
- Management restarted repurchases in Q4 2026 while debt remained $27,063. Whether that is prudent depends on normalized cash generation and future refinancing needs, not on the share price, which is outside this stage.

### Governance and ownership

- Fiserv has one common voting class and no controlling shareholder.
- As of February 27, 2026, Vanguard beneficially owned 11.9%, Dodge & Cox 9.3%, and BlackRock 7.5%. All current directors and executive officers as a group owned 324,298 shares, less than 1%. [Fiserv 2026 proxy, “Common Stock Ownership,” pp. 85–86](https://www.sec.gov/Archives/edgar/data/798354/000114036126013003/ny20062579x1_def14a.htm).
- Gordon Nixon is independent board chair.
- Fiserv has a formal audit-committee approval policy for related-person transactions. The disclosed 2025 related-person item was compensation of $306,000 plus RSUs valued at $458,049 for an in-law of former CEO Frank Bisignano. [2026 proxy, “Review, Approval or Ratification of Transactions with Related Persons,” pp. 26–27](https://www.sec.gov/Archives/edgar/data/798354/000114036126013003/ny20062579x1_def14a.htm).
- Deloitte issued unqualified opinions on the 2025 financial statements and internal control. Its critical audit matters were revenue recognition and goodwill valuation. [2025 Form 10-K, auditor’s report, pp. 93–96](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).
- The 2026 10-Q states that disclosure controls remained effective. That conclusion coexists with—but does not resolve—the SEC and DOJ information requests concerning 2025 guidance.

### Litigation and regulation

Fiserv had $14 accrued for legal proceedings at September 30, 2026, down from $25 at year-end 2025. This is not a bound on possible securities or regulatory exposure.

- An amended securities complaint filed June 12, 2026 alleges that statements concerning Clover growth and Argentina’s effect on organic growth were false or misleading. The defendants moved to dismiss on August 11, 2026. These are allegations, not established facts.
- Federal and state derivative actions based on related allegations are stayed pending the dismissal decision.
- Since November 2025, Fiserv has responded to information requests from the SEC Enforcement Division and the U.S. Attorney’s Office for the Southern District of New York concerning 2025 earnings guidance. The filing does not disclose a resolution or estimate of exposure. [Q3 2026 10-Q, Note 17, pp. 29–30](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Fiserv is subject to:

- Bank Service Company Act supervision by the Federal Reserve, FDIC, and OCC and related FFIEC standards.
- Money-transmission, lending, payments, privacy, cybersecurity, AML, sanctions, consumer-protection, and escheat laws across multiple jurisdictions.
- Card-network membership, operating, capital, and security rules.
- Regulation II debit interchange and routing rules. The current covered-issuer cap is $0.21 plus 0.05% of transaction value plus an eligible $0.01 fraud adjustment. [Federal Reserve, “Regulation II—Average Debit Card Interchange Fee,” Background](https://www.federalreserve.gov/paymentsystems/regii-average-interchange-fee.htm).
- The Federal Reserve’s proposal to reduce and automatically update that cap remains a proposal on the Board’s rulemaking page; comments closed May 12, 2024. [Federal Reserve, Regulation II proposal R-1818](https://www.federalreserve.gov/apps/proposals/FR-0000-0095-01/details).
- CFPB Section 1033 personal-financial-data rights. Compliance dates were stayed by a federal court on October 29, 2025, and the CFPB is reconsidering portions of the rule. [CFPB, “Personal financial data rights,” lines 28–49](https://www.consumerfinance.gov/compliance/compliance-resources/other-applicable-requirements/personal-financial-data-rights/).
- EU PSD2, instant-payments rules, and the pending PSD3/Payment Services Regulation package. Political agreement on the PSD2 review was reached November 27, 2025, but implementation details remain pending. [European Commission, “Payment services,” policy timeline](https://finance.ec.europa.eu/consumer-finance-and-payments/payment-services/payment-services_en).

These rules enter funding and operating risk, not moat value, unless Fiserv can demonstrate a regulatory privilege unavailable to comparable licensed rivals.

### Outside views and contrary leads

Outside sources were used only to identify questions; they did not determine assumptions or outcomes.

- BBB complaints and Fiserv’s own responses repeatedly mention contract cancellation, device subscriptions, account fees, and early-termination provisions. These individual cases support the existence of contractual switching costs but also flag service and disclosure risk. The sample is self-selected and cannot establish population-level churn or satisfaction. [Better Business Bureau, Fiserv complaints, 2026 cases](https://www.bbb.org/us/wi/milwaukee/profile/information-processing/fiserv-inc-0694-15001347/complaints?page=1).
- Clover and merchant-processing forum posts similarly emphasize reseller complexity, fees, device locking, and support. These anecdotes are unverified. They are directionally consistent with the primary evidence that Fiserv depends on ISOs and resellers and is spending heavily to improve client experience, but they cannot establish the frequency or financial magnitude.
- Glassdoor showed a 3.0/5 employee rating from 10,904 self-selected reviews, with weaker scores for senior management and work/life balance. This is a lead on execution and retention, not representative workforce evidence. [Glassdoor, Fiserv reviews](https://www.glassdoor.com/Reviews/Fiserv-Reviews-E1384.htm).
- Trade coverage highlighted the guidance reset and litigants’ claims. The verifiable facts are the lower guidance, margin decline, impairment, filed litigation, and government requests; press characterizations are not used as evidence for probabilities. [Payments Dive, “Fiserv reset bolsters case, litigants say”](https://www.paymentsdive.com/news/fiserv-reset-bolsters-case-litigants-say/833076/).

## Required closing tables

### Baseline

All amounts are sourced facts except the TTM column, which is derived. Parentheses indicate negative values or a release of investment.

| Line | Latest fiscal year: FY2025 | Current year-to-date: 9M2026 | Prior-year year-to-date: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $21,193 | $15,515 | $15,909 | **$20,799** |
| Net income attributable to Fiserv/common | 3,480 | (4,743) | 2,669 | **(3,932)** |
| D&A including financing-cost amortization | 3,207 | 2,554 | 2,392 | **3,369** |
| Operating D&A used in owner cash | 3,161 | 2,518 | 2,358 | **3,321** |
| Cash capex, including capitalized software and intangibles | 1,763 | 1,438 | 1,321 | **1,880** |
| Working-capital investment | 9 | 959 | 710 | **258** |
| Merchant/settlement advance reinvestment | 636 | (227) | 614 | **(205)** |
| Cash acquisition reinvestment | 820 | — | 369 | **451** |
| Other identified reinvestment, total | 1,456 | (227) | 983 | **246** |
| SBC expense, already included in net income | 357 | 345 | 302 | **400** |
| Net borrowing | 2,179 | (2,066) | 3,570 | **(3,457)** |
| Raw, unnormalized owner cash |  |  |  | **$(6,452)** |
| Company-adjustment-mapped owner-cash illustration |  |  |  | **$189** |

### Segments

Facts from [Fiserv 2025 Form 10-K, Note 19, segment table, pp. 88–91](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Merchant Solutions | $10,140 | $9,631 | $3,502 | $3,561 |
| Financial Solutions | 9,664 | 9,477 | 4,380 | 4,485 |
| Corporate and Other / unallocated | 1,389 | 1,348 | (2,064) | (2,167) |
| **Total** | **$21,193** | **$20,456** | **$5,818** | **$5,879** |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Mission-critical bank-core, issuer, and digital-payment platform switching costs | Financial Solutions | Switching costs and lock-in | Captive/retained processing demand and ability to sell additional modules across long customer lives | Conversion requires data migration, integration, testing, regulatory and operational validation, staff retraining, and assumption of outage risk; contracts are multi-year and Fiserv carries $558 of conversion/implementation assets. The installed systems and contracts exist now. | Contract expiry plus successful migration, insourcing, or adoption of modular/cloud alternatives. Fiserv’s support for third-party peripheral devices explicitly reduces initial conversion expense, and current Banking attrition shows the barrier is not absolute. | **Structural**, with erosion from cloud/modular substitution, poor service, pricing pressure, bank consolidation, and execution failure |
| Integrated Clover payment, POS, and business-workflow switching costs for merchants using multiple Clover functions | Merchant Solutions | Switching costs and lock-in | Retained processing and software demand; opportunity to attach additional merchant services | Installed devices, payment credentials, transaction history, employee training, inventory/loyalty/workflow configuration, app integrations, and multi-year merchant or equipment agreements impose time and monetary cost to leave. | Merchant contract expiry or termination, device replacement, business closure, or migration to another integrated POS/acquirer. Reseller fragmentation and service/fee complaints can accelerate that event. | **Time-boxed** to the customer’s contract/device/workflow cycle; erosion through rival integrated platforms, price competition, service failures, and easier data portability |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Revenue, GPV, merchant count, market share, installed base, high margin, and retention | Result mistaken for cause. The protected mechanism is switching cost, not size or the resulting metric itself. | Evidence about present scale, unit economics, and the durability of the switching-cost moat |
| Recurring revenue and business diversification | Cushion or diversification; it reduces volatility but does not stop a customer or rival from switching or competing. | Funding resilience and downside risk |
| Clover product quality, speed, omnichannel capability, or all-in-one functionality | Product merit that rivals such as Square, Toast, Global Payments/Worldpay, and vertical ISVs can attempt to match. | Merchant retention, volume, and outcome assumptions |
| Finxact, VisionNext, embedded finance, FIUSD, AI, and new commerce platforms | Contingent or unproven; availability, adoption, economics, and defensibility have not yet been demonstrated at scale. | Outcome probabilities and reinvestment requirements |
| Fiserv’s licenses, registrations, bank oversight status, and card-network memberships | Necessary regulatory standing, but comparable scaled rivals can obtain and maintain it; no exclusive franchise was identified. | Entry friction, compliance expense, and regulatory risk |
| Bank alliances, ISOs, ISVs, agents, resellers, and referral partners as a group | Support rivals can obtain. No portfolio-wide exclusivity was established, and WFMS demonstrates that a major alliance can decline renewal. | Distribution reach, customer-acquisition cost, partner concentration, and renewal risk |
| STAR, Accel, app ecosystems, and network participation | No demonstrated exclusive network effect: competing networks exist, participation is not shown to become uniquely more valuable with each Fiserv user, and MoneyPass control was sold. | Product reach and transaction volume |
| Patents, trademarks, trade secrets, and proprietary technology | No material issued-IP schedule, exclusivity period, or measured benefit that rivals cannot design around was disclosed. | Product merit or nowhere until evidenced |
| Customer and transaction data | No evidence that exclusive data presently produces a measured quality or cost advantage rivals lack the access or time to reproduce. | Contingent product improvement and outcome probability |
| Brand, trust, and reputation | No measured price premium or customer preference was supplied; current litigation and customer-service leads are contrary evidence. | Retention, customer acquisition, and execution risk |
| Scale economies | Fiserv has scale, but no comparable unit-cost evidence establishes a cost advantage that other scaled processors cannot match. | Margin and reinvestment assumptions, not a separate moat |
| Management, talent, culture, R&D, and transformation spending | Capability claim without a demonstrated result unavailable to rivals; management turnover and margin contraction are contrary evidence. | Execution probability and cost assumptions |
| Access to debt and capital markets | Support rivals can obtain; current variable debt is not unusually cheap and leverage creates refinancing exposure. | Funding and financial risk |
| Large payments market and secular digitization | Market opportunity attracts new entrants and does not protect returns. | Industry growth inputs and outcome probability |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Is Financial Solutions’ revenue and margin pressure temporary license/data timing or persistent customer attrition and service weakness? | Nine-month organic revenue fell 4% and margin fell to 38.3% from 46.3%; management says banking net attrition improved more than 25%, but gives no starting level or ARR retention. [Q3 2026 release, pp. 1–2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm) | Quarterly gross and net core wins, lost annualized revenue, renewal pricing, recurring versus license/data revenue, and segment retention by product |
| What are Clover’s true cohort economics? | Rounded 2025 disclosures imply about $3,667 revenue per merchant and 1.10% revenue/GPV, but Fiserv does not disclose cohort GPV, gross profit, CAC, churn, support cost, or lifetime value. [Fiserv 2026 Investor Day materials](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm) | Merchant cohorts showing net adds, churn, GPV, revenue, gross profit, software attachment, support expense, CAC, and payback |
| How much of One Fiserv/Project Elevate is net recurring savings rather than shifted cost, higher capex, or deferred service investment? | TTM One Fiserv expense is $560; nine-month adjusted margin fell 730 basis points; the savings target was raised to $1 billion. [Q3 2026 release, reconciliation and outlook](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm) | Gross and net cash savings, timing, cash restructuring cost, capitalized versus expensed technology spend, headcount effects, and customer-service measures |
| Are additional goodwill impairments likely, and which acquired businesses are under-earning? | $6,452 was impaired, $30,953 goodwill remains, and one unimpaired Financial unit had only about a 10% fair-value cushion. [Q3 2026 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm) | Reporting-unit revenue, margin, cash flow, carrying value, current discount rates, and annual impairment-test headroom |
| How concentrated are profit and renewals among major banks, alliances, resellers, and government clients? | No consolidated customer exceeds the disclosed threshold, but WFMS non-renewal caused a $595 impairment and material partner fees continue. [2025 Form 10-K, acquisitions/dispositions and related-party notes](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm) | Top-20 revenue and operating-profit concentration, alliance expiration schedule, renewal rights, pricing resets, and client-level attrition |
| What is the final financial and governance exposure from the securities cases and government investigations? | Securities and derivative cases remain pending; SEC Enforcement and the SDNY U.S. Attorney are requesting information about 2025 guidance; only $14 is accrued across legal proceedings. [Q3 2026 10-Q, Note 17](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm) | Court rulings, investigation closure or enforcement action, quantified defense/settlement cost, and any required control or disclosure remediation |
| How will pending debit, open-banking, and European payment rules affect revenue, network economics, and required investment? | Regulation II revision remains proposed, CFPB 1033 dates are stayed, and the EU PSD3/PSR package awaits implementation. [Federal Reserve proposal](https://www.federalreserve.gov/apps/proposals/FR-0000-0095-01/details); [CFPB 1033 page](https://www.consumerfinance.gov/compliance/compliance-resources/other-applicable-requirements/personal-financial-data-rights/); [European Commission payment-services timeline](https://finance.ec.europa.eu/consumer-finance-and-payments/payment-services/payment-services_en) | Final rules, implementation dates, Fiserv’s affected revenue and expense, pass-through rights, and customer repricing evidence |