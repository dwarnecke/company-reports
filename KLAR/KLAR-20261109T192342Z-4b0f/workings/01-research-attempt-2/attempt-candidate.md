# KLAR research

## Research conclusion

Klarna Group plc is a global, regulated payments-and-consumer-credit business, not a capital-light software company. The critical economic variables are transaction margin after funding and credit costs, consumer-receivable growth, deposit funding, regulatory capital, and credit losses—not revenue growth alone.

Three findings matter most for later valuation:

- Klarna’s clearest present advantages are its regulated banking position, installed deposit franchise, and proprietary repayment history. Merchant count, consumer count, brand awareness, AI claims, partnerships, and GMV are results or capabilities—not established barriers.
- Reported trailing-twelve-month (“TTM”) operating performance improved to a $50 million operating loss and $192 million of adjusted operating income, but the policy owner-cash bridge before normalization was negative $3.959 billion because the credit book required $2.167 billion of net reinvestment, other financial assets required $565 million, and deposits plus notes produced $820 million of net repayment.
- The June 2026 balance sheet contained an apparent $2.001 billion liquid surplus above a $3.0 billion minimum operating-liquidity judgment, but that is not yet a separately distributable excess asset. Klarna Bank’s regulatory capital, liquidity requirements, asset pledges, and upstreaming restrictions must be respected.

Amounts below are USD millions unless stated. **F** means sourced fact, **D** derived from sourced figures, and **J** judgment. All linked sources were retrieved November 9, 2026 at approximately 13:50 CST. Calculations reproduce from [01-research-baseline-calculations.ps1](/C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261109T192342Z-4b0f/workings/01-research-baseline-calculations.ps1).

## Required tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: H1 2026 | Prior-year YTD: H1 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 3,509 F | 2,054 F | 1,524 F | **4,039 D** |
| Net income attributable to ordinary shareholders | (294) F | (1) F | (153) F | **(142) D** |
| Consolidated net income, context only | (273) F | 10 F | (152) F | (111) D |
| D&A and impairment | 125 F | 44 F | 77 F | **92 D** |
| Capex: intangible assets plus PP&E | 30 F | 16 F | 14 F | **32 D** |
| Operating working-capital investment | 172 D | (12) D | (165) D | **325 D** |
| SBC, already expensed in net income | 157 F | 67 F | 85 F | **139 D** |
| Operating income/(loss) | (230) F | 44 F | (136) F | **(50) D** |

The formula is FY2025 + H1 2026 − H1 2025. Revenue, earnings, D&A and cash-flow inputs come from Klarna’s [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), “Consolidated statements of profit or loss” and “Consolidated statements of cash flows,” and [H1 2026 interim statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), corresponding statements.

Operating working capital excludes consumer receivables, customer deposits, debt securities and borrowing. It is the sign-reversed cash effect of settlement/trade receivables plus other operating assets and liabilities:

- FY2025: cash effects `(32) + (140) = (172)`, hence $172 million investment.
- H1 2026: `23 − 11 = 12`, hence negative $12 million investment.
- H1 2025: `(178) + 343 = 165`, hence negative $165 million investment.
- TTM: `172 − 12 − (−165) = 325`.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Klarna Bank licence and EEA passport | Regulatory and reimbursement standing | Legal ability to accept deposits and originate/provide regulated credit and payments; helps provide lower-cost funding and broader products | Swedish banking licence granted in 2017, prudential capital/compliance infrastructure and supervisory record already installed | Revocation, material licence restriction, regulatory redesign, or competitors reaching equivalent regulated distribution | **Structural**, while authorization and compliance are maintained |
| Installed deposit franchise | Structural funding advantage | Funding availability and modestly cheaper funding: deposits funded roughly 90%–95% of the credit book and FY2025 deposit cost was 2.4% versus approximately 2.5% xIBOR | More than $13 billion of FY2025 deposits, direct savings distribution, third-party platform connections, and the regulated-bank infrastructure required to hold them | Deposit repricing or flight, loss of platform access, capital/liquidity constraints, or rival funding reaching comparable cost and stability | **Structural**, but exposed to deposit competition and platform bargaining power |
| Proprietary credit and repayment history | Proprietary data and evidence base | Potentially higher approvals at a given loss rate, or lower loss at a given approval rate | Transaction, repayment, merchant and purchase-level outcomes accumulated over roughly 20 years and billions of transactions; rivals cannot immediately recreate the longitudinal outcomes | Privacy/data-use restrictions, model drift, new product/geography mix overwhelming old data, or rivals assembling equivalent evidence | **Outcome-dependent**: the data exists now, but incremental predictive benefit has not been independently quantified |

Evidence: [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), “Regulation,” “Funding and liquidity,” “Credit underwriting,” and Notes “Deposits” and “Capital adequacy.” The filing reports FY2025 CET1 capital of $1.583 billion, a 15.7% CET1 ratio versus an 8.6% requirement, $4.543 billion of HQLA, 891.9% liquidity coverage, and 192.6% net stable funding. Those buffers support resilience but are also evidence that apparent cash cannot simply be distributed.

The legal and deposit entries describe different barriers but must produce only one funding benefit in valuation; they cannot both be credited as separate margin enhancements.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 120 million active consumers, more than 1.2 million merchants and $141.7 billion TTM GMV | Result mistaken for cause; users and merchants can multi-home | Scale evidence and operating assumptions only |
| Merchant/consumer “network effects” | Klarna has not shown that each incremental participant creates an inaccessible benefit; merchants routinely offer competing tenders and PSP integrations are non-exclusive | Product adoption and outcome probabilities |
| Brand and Trustpilot rating | No demonstrated merchant fee premium, lower acquisition cost, or captive demand; independent satisfaction evidence is mixed | Customer-acquisition cost, retention and execution risk |
| Merchant integrations and PSP relationships | Distribution partners can and do support rivals; Klarna said less than 1% of partner PSP GMV used Klarna in FY2025 | Distribution execution, not terminal moat |
| Apple, Stripe, Visa, WooCommerce, AWS and WebBank relationships | Contract duration, economics and exclusivity are not sufficiently disclosed; most support is available to competitors | Contract/partner concentration and outcome probability |
| AI-enabled productivity and underwriting claims | Capability claim unless independently demonstrated as persistent cost or loss-rate superiority | Margin execution and operational risk |
| Pay Later convenience, short duration and flexible repayment | Product merit competitors can imitate | Demand and credit-risk assumptions |
| First-mover status and 20-year operating history | Head start unless protected by data, contracts or regulation; only the proprietary-data mechanism qualifies above | Historical evidence and execution confidence |
| Patent portfolio | Klarna says its patent portfolio is not large; no material issued exclusivity was shown | Nowhere as a moat; legal defence only |
| PriceRunner product catalogue | Existing asset, but no evidence that rivals cannot license, crawl or develop comparable shopping data or that it produces protected pricing | Commerce/advertising opportunity |
| Revenue growth, market share, retention, installed base and adjusted margin | Results, not barriers | Model inputs only after identifying their causes |
| Cash, liquidity and product/geographic breadth | Cushion or diversification | Funding resilience and failure risk |
| BNPL market growth and unmet consumer need | Market opportunity that attracts card issuers, wallets, banks and platforms | Industry demand and competitive intensity |
| Consumer-receivable sales | Funding support counterparties can provide to rivals; economics depend on renewals and pricing | Funding and liquidity |
| Regulatory change bringing BNPL inside authorization regimes | Market condition; it can burden weaker firms but also increases Klarna’s compliance costs | Industry structure and risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Are mature US and Fair Financing cohorts profitable after full credit, funding, servicing and capital costs? | Provision loss/GMV increased from 0.38% in 2023 to 0.47% in 2024 and 0.63% in 2025; Pay Later and Fair Financing have different durations and economics. [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), KPI and credit-risk tables | Vintage contribution by geography/product through a full credit cycle, including allocated capital |
| Is the deposit advantage durable? | Funding is largely deposit-based, but Germany supplied about 78.5% of FY2025 deposits and third-party platforms supplied about 41%. [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), Note “Deposits” | Deposit beta, renewal/withdrawal data, channel pricing, concentration limits and stressed liquidity behaviour |
| How much bargaining power do large merchants and PSPs have? | No merchant exceeded 10% of major-market GMV, but contracts include value-based pricing, fixed fees, volume rebates and performance measures; PSP activation is limited | Merchant cohort take rates, gross retention, top-five GMV concentration and contract duration/renewal terms |
| Does proprietary data create measurable underwriting superiority? | Klarna reports billions of historical transactions and internal predictive comparisons, but these are company estimates and loss rates rose as mix shifted | Matched approval/default curves against bureau-only models and peers, independently validated |
| What is the full cost of UK/EU credit regulation and the FTC matter? | UK regulation became effective July 15, 2026; CCD2 applies from November 20, 2026; the FTC had circulated a draft complaint concerning Buyer Protection | Final orders/rules, remediation scope, approval-rate effects, complaint outcomes and incremental compliance cost |
| Is customer service quality becoming an economic constraint? | Review sites and Reddit contain both convenience praise and recurring refund, fraud-dispute and approval complaints; these are self-selected leads. The FTC matter and buyer-protection exposure make the topic material | Complaint rates per transaction, resolution time, FOS/CFPB outcomes, merchant churn and repeat-use cohorts |
| Will the Google/PriceRunner judgment create value? | Klarna reports an approximately $2.1 billion first-instance judgment; both parties appealed, and litigation funders, insurance, former owners and tax may share proceeds. No asset was recognized. [H1 2026 statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), Note “Contingent assets” | Final non-appealable judgment or settlement and disclosure of the net amount retained |
| What are the economics of Apple Pay integration? | Launch and operating responsibility are disclosed, but fee, credit loss, capital, duration and exclusivity terms are not | Volume, take rate, losses, funding requirement and contract terms |
| What is true customer LTV/CAC and return on capital? | Revenue and transaction-margin-per-transaction can be approximated, but cohort acquisition cost, full servicing cost and allocated regulatory capital are not disclosed | Cohort contribution, retention, acquisition spend and capital attribution |
| How much June liquidity can legally be upstreamed? | Regulatory ratios were strong, but Klarna Bank distributions remain subject to capital compliance and supervisory constraints | Current SFSA headroom, legal-entity liquidity and explicit dividend/upstreaming capacity |
| What is the exact November 9 diluted count? | June 30 ordinary shares and Q2 incremental dilution are available, but the later exercise/vesting status is not | Registrar count and treasury-method dilution in the next filing |

## Valuation date and security

**Valuation date:** November 9, 2026, established with `Get-Date`; execution time was 13:50:27 CST.

**Security:** Klarna Group plc ordinary shares, par value $0.0001, listed on the New York Stock Exchange under **KLAR**. This is the economically participating class to which a later per-share valuation must apply. The security identification comes from the cover of the [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

Klarna also has Class B and deferred shares. Class B shares carry ten votes, no dividend/economic entitlement, are not transferable, and convert into deferred shares upon a related ordinary-share transfer. Deferred shares likewise do not represent the traded economic interest. At June 30, 2026 there were 379,160,066 ordinary shares, 187,794,148 Class B shares and 140,342,441 deferred shares. [H1 2026 statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), Note 13, “Share capital.”

## Baseline inputs

### Filing history limitation

Klarna has only **four comparable audited fiscal years available in its SEC filings: 2022–2025**. The [amended Form F-1](https://www.sec.gov/Archives/edgar/data/2003292/000200329225000024/klarnagroupplcf-1a3.htm) supplies 2022–2024, and the 2025 Form 20-F supplies 2023–2025. A fifth comparable filed USD/IFRS year does not exist; therefore the required five-year minimum cannot be met without introducing a differently presented pre-registration series.

Klarna reports one operating segment, so segment history equals consolidated history. [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), Note “Segment information.”

### Financial history

| Period | Revenue | Operating margin | D&A and impairment / revenue | Capex / revenue | Operating WC investment / revenue | SBC / revenue | Transaction-margin dollars / revenue | Adjusted operating margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 1,904 F | (51.47%) D | 8.51% D | 5.51% D | 26.26% D* | 2.94% D | 36.08% D | (38.13%) D |
| 2023 | 2,276 F | (14.19%) D | 9.97% D | 3.73% D | (8.04%) D | 1.89% D | 47.67% D | (2.15%) D |
| 2024 | 2,811 F | (4.30%) D | 6.72% D | 1.60% D | (4.27%) D | 3.27% D | 43.29% D | 6.44% D |
| 2025 | 3,509 F | (6.55%) D | 3.56% D | 0.85% D | 4.90% D | 4.47% D | 35.28% D | 1.85% D |
| TTM June 2026 | 4,039 D | (1.24%) D | 2.28% D | 0.79% D | 8.05% D | 3.44% D | 36.82% D | 4.75% D |

\*2022 working capital is less comparable: the older cash-flow presentation grouped investment/debt-security movements with other assets and liabilities. The resulting $500 million investment should not anchor normalized working capital.

Source facts: [Form F-1/A](https://www.sec.gov/Archives/edgar/data/2003292/000200329225000024/klarnagroupplcf-1a3.htm), audited financial statements and non-IFRS reconciliations, especially the 2022–2024 profit/loss and cash-flow tables; and [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), corresponding FY2023–FY2025 tables.

The fall in reported D&A/impairment and capex ratios partly reflects past restructuring and asset impairments; it is not independently proof of durable operating leverage.

### TTM operating and financing bridge

| Item | FY2025 | H1 2026 | H1 2025 | TTM |
|---|---:|---:|---:|---:|
| GMV | 127,862 | 70,339 | 56,505 | **141,696 D** |
| Transaction-margin dollars | 1,238 | 835 | 586 | **1,487 D** |
| Adjusted operating income | 65 | 159 | 32 | **192 D** |
| Net credit-book reinvestment | 3,578 D | 74 D | 1,485 D | **2,167 D** |
| Other-financial-assets reinvestment | — | 565 D | — | **565 D** |
| Net notes borrowing | 817 D | 141 D | 167 D | **791 D** |
| Net deposit borrowing | 2,148 D | (604) D | 3,155 D | **(1,611) D** |
| Combined notes and deposit net borrowing | 2,965 D | (463) D | 3,322 D | **(820) D** |

The credit-book figures combine the net cash effect of consumer receivables at FVOCI, FVTPL and amortized cost. Other financial assets are shown separately so that later owner-cash calculations do not hide reinvestment inside banking cash-flow classifications.

**Reported owner cash before normalization:**

`(142) common NI + 92 D&A − 32 capex − 325 operating WC − 2,167 credit-book reinvestment − 565 other reinvestment + (820) net borrowing = (3,959) D.`

This is a diagnostic, not normalized earning power. It includes unusual items and a large deposit outflow. SBC is already expensed in net income and is **not** added back.

### Current company guidance

Management’s August 2026 FY2026 guidance was:

- GMV: $149–$151 billion.
- Revenue: $4.08–$4.16 billion.
- Transaction-margin dollars: $1.62–$1.65 billion.
- Adjusted operating income: $280–$300 million.

These are company guidance facts, not forecast assumptions. Source: [Klarna Q2 2026 earnings release](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm), “Outlook.”

### Non-recurring and normalization items

| Period | Item and reported line | Amount | Treatment for later work |
|---|---|---:|---|
| 2022 | Severance/restructuring in operating expenses | 36 F | Examine for normalization; workforce adjustment |
| 2022 | Unrealized loss on equity investment, finance result | 51 F | Non-operating valuation movement |
| 2023 | Severance/restructuring | 4 F | Potential normalization item |
| 2023 | Intangible and PP&E impairment within D&A/impairment | 67 F | Non-cash impairment: 32 intangibles plus 35 PP&E |
| 2023 | Convertible-note repurchase gain, finance result | 13 F | Non-recurring financing gain |
| 2024 | Severance/restructuring | 6 F | Potential normalization item |
| 2024 | IPO preparation costs | 14 F | Non-recurring transaction cost |
| 2024 | Intangible and PP&E impairment | 55 F | 49 intangibles plus 6 PP&E |
| 2024 | Klarna Checkout sale gain and currency recycling | 189 F | 171 disposal gain plus 18 translation adjustment |
| 2024 | Swedish FSA fine in operating expenses | 47 F | Non-recurring penalty, though compliance spending may recur |
| 2025 | Severance/restructuring | 15 F | Potential normalization item |
| 2025 | IPO costs | 17 F | Non-recurring transaction cost |
| 2025 | Intangible and PP&E impairment | 23 F | 2 intangibles plus 21 PP&E |
| 2025 | Gain on consumer-receivable sales, included in revenue | 73 F | Recurrence depends on loan-sale strategy; do not automatically remove |
| 2025 | Partner-warrant service expense/deferred value | 27 expense; 75 deferred F | Economic partner compensation; not a free add-back |
| H1 2025 | Restructuring expense | 29 F | Already included within FY2025 |
| H1 2026 | Net restructuring expense | 2 F | Q1 benefit of 2 and Q2 expense of 4 |
| H1 2026 | Gain on consumer-receivable sales | 126 F | Q1 57 plus Q2 69; TTM gain is 199 D |

Sources: [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), Notes “Intangible assets,” “Property and equipment,” “Revenue,” “Share-based payments,” and non-IFRS reconciliation; [F-1/A](https://www.sec.gov/Archives/edgar/data/2003292/000200329225000024/klarnagroupplcf-1a3.htm), pp. 169–171 and audited notes; and [H1 supplementary statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/financialstatementsandsu.htm), quarterly reconciliation tables.

The exact TTM impairment normalization cannot be established because the interim filing does not give a fully comparable quarterly impairment split. This missing detail matters because the reported D&A line expressly includes impairment.

### Balance sheet, debt and excess assets

At June 30, 2026:

| Item | Amount | Classification |
|---|---:|---|
| Cash | 2,672 F | Liquid asset |
| Debt securities | 2,593 F | Liquid/investment asset |
| Less pledged securities | (171) F | Unavailable |
| Less mandatory deposits | (93) F | Unavailable |
| Apparent unencumbered liquid pool | **5,001 D** | Before operating/regulatory reserve |
| Minimum operating-liquidity balance | **(3,000) J** | Judgment |
| Apparent surplus | **2,001 D** | Not yet distributable excess |
| Customer deposits | 11,673 F | Core bank funding |
| Notes and borrowings | 1,687 F | Debt funding |

The $3.0 billion minimum is a judgment based on cash/equivalent balances of approximately $1.694 billion in 2022, $2.391 billion in 2023, $3.243 billion in 2024, $3.803 billion in 2025 and $2.672 billion at June 2026, plus the current scale and regulated-liquidity needs.

The liquid pool is therefore **not assigned as an excess asset at this stage**. Evidence of legal-entity headroom and supervisory permission is missing.

June 2026 notes and borrowings comprised:

- Warehouse facilities: $573 million.
- Financial institutions: $372 million.
- Senior bonds: $399 million.
- Subordinated debt: $179 million.
- Commercial paper: $92 million.
- Derivatives classified with borrowings: $72 million.

The latest complete contractual maturity table is FY2025 rather than June 2026:

| Liability including contractual interest | Under 1 year | 1–5 years | Over 5 years | Total |
|---|---:|---:|---:|---:|
| Consumer deposits | 11,043 | 2,294 | — | 13,337 |
| Notes and borrowings | 450 | 876 | 240 | 1,565 |

Source: [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), Notes “Liquidity risk,” “Deposits,” “Notes and borrowings,” and “Capital adequacy”; [H1 2026 statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), statement of financial position and corresponding notes.

### Shares

Best-supported diluted proxy at the valuation date:

- 379,160,066 ordinary shares outstanding at June 30, 2026: F.
- Plus 200,155 incremental diluted shares in Q2’s diluted EPS calculation: F.
- **Diluted proxy: 379,360,221 shares: D.**

The cover of the 2025 Form 20-F showed 377,507,910 ordinary shares on February 19, 2026, confirming subsequent issuance.

A further **67,733,290 gross ordinary-equivalent securities** were identifiable at June 30:

- PLC RSUs: 1,340,808.
- PLC warrants/options: 27,535,121.
- Class C options: 23,242,172 options, with two required per ordinary share = 11,621,086 ordinary equivalents.
- Legacy RSUs: 2,497,915.
- Subsidiary warrants: 24,738,360 ordinary equivalents.

This gross overhang is not added wholesale because vesting, performance and exercise-price conditions are material, and the filing’s diluted EPS calculation admitted only 200,155 incremental shares for Q2. The next filing is needed for an exact November 9 treasury-method count.

## Company investigation

### Business model

Klarna operates one segment connecting consumers, merchants and funding providers.

Its principal products are:

- **Pay in Full:** immediate payment; Klarna earns merchant and related service fees.
- **Pay Later:** Pay in 30 days or three/four installments, generally interest-free to the consumer and merchant-funded.
- **Fair Financing:** three- to 48-month interest-bearing consumer financing.

FY2025 GMV mix was approximately 11% Pay in Full, 80% Pay Later and 9% Fair Financing. [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), “Our products” and KPI tables.

FY2025 revenue comprised approximately $2.500 billion of transaction and service revenue, $73 million of receivable-sale gains and $936 million of interest income. Merchant fees were about 74% of transaction/service revenue, advertising about 7%, and consumer service revenue about 15%. Merchant arrangements include fixed and value-linked pricing, volume rebates and performance conditions. Reminder fees supplied about 66% of consumer service revenue, creating regulatory and reputational sensitivity.

The few drivers of owner cash are:

1. GMV, purchase frequency and average order value.
2. Merchant take rate and product/geographic mix.
3. Credit approvals, provisions, charge-offs and recoveries.
4. Funding cost and deposit pricing.
5. Processing, servicing, fraud and buyer-protection costs.
6. Non-transaction operating expense.
7. Consumer-receivable growth and the regulatory capital it requires.
8. Loan-sale timing and proceeds.

At Q2 2026, Klarna reported about 120 million active consumers, 1.208 million merchants, $36.6 billion quarterly GMV and roughly 3.4 million daily transactions. Q2 revenue was $1.042 billion, transaction-margin dollars $446 million, adjusted operating income $91 million, operating income $27 million and net income $9 million. [Q2 2026 earnings release](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm), operating and financial highlights.

### Industry and competitors

The industry is a mix of short-duration interest-free installment loans, longer installment credit, cards, digital wallets, merchant financing and commerce platforms. Entry at a narrow product level is not especially difficult; underwriting, distribution, compliance and stable funding at global scale are harder.

The US Consumer Financial Protection Bureau’s six-firm study covered Affirm, Afterpay, Klarna, PayPal, Sezzle and Zip. In 2023 those firms originated 335.8 million loans representing $45.2 billion, with an average loan around $135. The report’s 2023 charge-off rate was approximately 1.83% of originations and 0.92% of GMV. [CFPB, *The Buy Now, Pay Later Market*, December 2025](https://files.consumerfinance.gov/f/documents/cfpb_bnpl-market-report_2025-12.pdf), executive summary and Tables 1–3.

No reliable global market-share table exists. Klarna’s global GMV cannot be divided by the CFPB’s US pay-in-four sample, and rival definitions and fiscal periods differ. Therefore company shares cannot be sourced responsibly.

Comparable disclosed scale includes:

- Affirm reported FY2026 GMV of $50.2 billion and 27.8 million active consumers. [Affirm FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1820953/000162828026059279/afrm-20260630.htm), “Key operating metrics.”
- PayPal reported 2025 TPV of $1.79 trillion and 439 million active accounts, while later proxy materials said BNPL TPV exceeded $40 billion. Its much larger wallet/merchant distribution is a substitution and distribution threat. [PayPal FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm), Item 1 and KPI table.
- Block/Afterpay reported $2.910 billion of consumer receivables at December 2025 but does not separately disclose a complete Afterpay revenue/profit series. [Block FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1512673/000162828026012254/xyz-20251231.htm), Note 6.
- Card issuers, bank installment products, merchant financing and platform wallets are direct substitutes and may have cheaper existing distribution.

This structure argues against treating network effects or efficient scale as established moats. Large banks, wallets and platforms can enter or partner, while specialist competitors already have meaningful volume.

### Customers, merchants and suppliers

No customer represented more than 10% of revenue in 2023–2025, and no merchant represented more than 10% of GMV in a major market. Apparel and accessories nevertheless represented approximately 41% of FY2025 GMV, creating category exposure. [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), customer concentration and GMV-by-category tables.

Large merchants retain bargaining power because they can offer multiple payment methods and negotiate rebates. PSP distribution is also partner-controlled: Klarna said its service was generally opt-in and represented less than 1% of partner PSP GMV in FY2025. Default-on placement could improve distribution, but the present statistic demonstrates limited channel control.

Important supplier/partner dependencies include:

- AWS as the primary cloud provider.
- Visa for Klarna Card.
- WebBank for parts of US credit origination/financing.
- Stripe and WooCommerce for distribution.
- Consumer-receivable purchasers and warehouse providers for credit funding.
- Third-party deposit platforms, which held roughly 41% of FY2025 deposits.

These relationships can accelerate distribution but create renewal, concentration and bargaining risks. Klarna expressly warns that some technology and financial suppliers are sole- or limited-source and costly to replace. [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), “Third-party relationships” risk factor.

Germany supplied about $10.209 billion of $13.003 billion FY2025 deposits, approximately 78.5%. Direct Klarna deposits were $7.679 billion and third-party-platform deposits $5.324 billion. The funding franchise is substantial but geographically and channel concentrated.

### Unit economics

For 2025:

- GMV: $127.862 billion F.
- Average order value: $103 F.
- Implied transactions: `127,862 / 103 = 1,241.38 million D`.
- Revenue per transaction: `$3,509 / 1,241.38 = $2.827 D`.
- Transaction-margin dollars per transaction: `$1,238 / 1,241.38 = $0.997 D`.
- Revenue/GMV: 2.74% D.
- Transaction-margin dollars/GMV: 0.97% D.
- Average consumer receivables: approximately $9.3 billion F.
- GMV/average receivables: 13.75 times D.
- Transaction-margin dollars/average receivables: 13.31% D.

The last percentage is **not ROIC**: transaction-margin dollars include economics from Pay in Full, advertising and services; they exclude non-transaction operating expense and do not assign regulatory capital.

Average weighted life was about 39 days—27 days for Pay Later and 109 days for Fair Financing—and 86% of orders were $500 or less. Short duration helps reprice and observe credit quickly but is product merit, not a barrier.

Provision loss/GMV rose from 0.38% in 2023 to 0.47% in 2024 and 0.63% in 2025. At December 2025 the allowance was about 4.5% of gross consumer receivables, while net charge-offs were approximately 6.4% of average balances. These figures show why product/geographic mix and cohort maturity matter more than aggregate GMV.

A defensible unit-level return on capital cannot be calculated because Klarna does not disclose fully allocated CAC, servicing cost, retention contribution, or regulatory capital by product/cohort.

### Management and capital allocation

Founder Sebastian Siemiatkowski has been chief executive since 2005. CFO Niclas Neglén has held the role since March 2021 and previously worked at HSBC and GE Capital. [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), “Directors and senior management.”

The record is mixed:

- Klarna built global volume, a banking licence, deposits and broad merchant distribution.
- Rapid expansion produced large losses through 2022.
- Cost reductions and operating leverage improved adjusted results, but GAAP operating income remained negative in FY2025 and TTM June 2026.
- The 2022 PriceRunner acquisition used approximately $354 million of cash.
- The 2024 Klarna Checkout sale produced approximately $188 million of net proceeds and a $171 million gain.
- The 2025 IPO produced about $169 million of net primary proceeds.
- Klarna made no 2025 ordinary-share repurchases and has not paid dividends; it has said it intends to retain earnings.

Aggregate executive/director remuneration for 2025 was about $103.7 million, including share-based awards. The CEO held 17.506 million Class C options, with two options required per ordinary share, four-year vesting and transfer/voting constraints. H1 2026 added 2.795 million fully vested Class C options plus other management awards. Incentives are therefore materially equity-linked, but the size and complexity of awards create dilution and governance considerations.

### Governance and ownership

The 2025 Form 20-F major-holder table reported approximately:

- Sequoia: 76.672 million ordinary shares and about 23% voting power.
- Heartland: 29.653 million and about 9%.
- Victor Jacobsson interests: 24.960 million and about 6%.
- Sebastian Siemiatkowski interests: 24.652 million and about 7%.
- Commonwealth Bank of Australia: 17.407 million and about 5%.

The multi-class structure separates economics and voting. A November 2025 founder Schedule 13G reported 28.556 million beneficially owned ordinary shares plus 24.652 million Class B shares, each Class B carrying ten votes. Transfers can cause Class B conversion, so voting power can change without matching economic issuance.

Eight of ten directors were identified as independent and the audit committee was independent. Nevertheless, founder voting rights and a long executive tenure concentrate influence.

Related-party dealings include payments to Milkywire, associated with the CEO’s spouse: about $0.9 million of services in 2025 and $0.3 million in H1 2026, plus carbon-removal/foundation payments. The board approved the arrangements without the CEO participating. [H1 2026 statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), “Related-party transactions.”

Management reported that an IT-general-control material weakness involving user access, change management and third-party controls was remediated by December 31, 2025. As a newly public/emerging-growth company, Klarna’s first 20-F did not include a management SOX effectiveness assessment or auditor ICFR attestation. EY issued an unqualified financial-statement opinion, with expected-credit-loss and merchant-fee recognition as critical audit matters. That is not evidence of a remaining material misstatement, but the first full SOX cycle remains an open control test.

### Litigation and regulation

Klarna Bank has held a Swedish banking licence since 2017 and passports services in the EEA. It also operates under US state lending/payment licences and UK FCA permissions.

Material developments include:

- **United Kingdom:** BNPL regulation became effective July 15, 2026, bringing authorization, disclosures, affordability assessment, Consumer Duty and Financial Ombudsman access. [UK FCA, *Regulating Buy Now Pay Later*](https://www.fca.org.uk/firms/regulating-buy-now-pay-later), implementation section.
- **European Union:** Directive (EU) 2023/2225 brings much third-party deferred-payment credit within consumer-credit rules from November 20, 2026. [EUR-Lex, Directive 2023/2225](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=celex%3A32023L2225), Articles 2 and 48.
- **United States:** the CFPB withdrew its 2024 BNPL interpretive rule on May 12, 2025. This reduced that particular federal interpretation but did not remove state, FTC or general consumer-protection exposure. [CFPB BNPL resources](https://www.consumerfinance.gov/compliance/compliance-resources/consumer-cards-resources/buy-now-pay-later-bnpl-products/), “Featured topic.”
- **FTC:** in August 2026 Klarna disclosed a draft complaint relating to Buyer Protection. No provision was recognized because the matter was early-stage; management estimated aggregate reasonably possible losses for unprovided contingent matters at $100–$200 million. [H1 2026 statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), “Provisions and contingent liabilities.”
- **Buyer Protection:** gross covered transaction exposure was about $1.104 billion at June 2026 versus $889 million at December 2025, although this is not an expected-loss estimate.
- **Google/PriceRunner:** a first-instance judgment was approximately $2.1 billion, but both sides appealed on July 22, 2026. Litigation funders, after-the-event insurance, former PriceRunner owners and tax claims may absorb part of any recovery. No asset belongs in valuation until recovery and Klarna’s net share are established.
- **Swedish FSA:** Klarna incurred a $47 million fine in 2024. The fine is non-recurring earnings-wise, but the compliance weakness it addressed cannot simply be normalized away.

### Outside views and contrary evidence

Outside evidence was used only to identify questions, not to select assumptions:

- The 2026 JD Power US BNPL satisfaction study scored Klarna 596 against a 606 study average, behind several card issuers and specialists. [JD Power, *2026 U.S. Buy Now Pay Later Satisfaction Study*](https://www.jdpower.com/sites/default/files/file/2026-03-12/2026014%20U.S.%20Buy%20Now%20Pay%20Later%20Satisfaction%20Study.pdf), ranking chart.
- At retrieval, [Trustpilot’s Klarna page](https://www.trustpilot.com/review/klarna.com) displayed roughly 629,000 reviews and a high overall rating, but also a meaningful one-star tail. Review populations and company invitation practices make the result self-selected.
- [Glassdoor](https://www.glassdoor.com/Reviews/Klarna-Reviews-E389854.htm) displayed 3.2/5 from 1,861 employee reviews. Recurring themes include pace, reorganization and AI-related workforce pressure, but anonymous employment reviews are not verified operating evidence.
- Reddit reports alternate between convenience/loyal use and abrupt approval changes, refund delays and fraud-dispute frustration. They are anecdotes, not facts.

These sources reject a simple “trusted consumer brand” moat assertion. They instead direct attention to complaint resolution, approval consistency and service quality—issues that should be settled with regulator and company operating data.

## Research-stage findings

Klarna has a real regulated funding and data foundation, but no evidence supports adding brand, merchant scale, partnerships, AI, market growth or network effects as separate moats. Its core analytical challenge is converting high GMV and short-duration lending into owner cash after credit-book reinvestment, deposit movements and regulatory capital. Until distributable bank liquidity, mature-cohort returns, complaint/regulatory outcomes and exact diluted shares are established, the conservative baseline is 379.360 million diluted shares, no separately valued excess cash, and full recognition of SBC and lending reinvestment.