# KLAR — Research stage

Valuation date: **24 November 2026**, taken from the shell with `Get-Date` at 14:29:45 CST.

Financial figures are USD millions unless stated otherwise. Trailing-twelve-month (“TTM”) figures cover the twelve months ended 30 September 2026 and are derived as FY2025 plus 9M2026 less 9M2025.

Evidence labels:

- **S** — directly sourced.
- **D** — derived from sourced figures.
- **J** — judgment.
- **MC** — management claim that cannot be independently established from the primary record.

The calculations, including a decimal-arithmetic check, are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261124T201932Z-001a/workings/01-research-baseline.ps1).

## Identity and security

Klarna Group plc is a public limited company incorporated in England and Wales. The security represented by KLAR is its ordinary share, nominal value $0.0001, listed on the New York Stock Exchange. Each ordinary share has one vote and the full ordinary economic rights. (S1)

The economic security should not be confused with the voting-only Class B shares:

- At 30 September 2026, Klarna had 380.350 million ordinary shares, 160.588 million Class B shares, and 167.549 million deferred shares outstanding. (S2)
- Class B shares have ten votes but no effective dividend or economic rights; deferred shares have no effective voting or economic rights. No Class C shares were reported outstanding. (S1)
- The Class B shares therefore supplied approximately **80.85% of combined ordinary-plus-Class-B votes** at 30 September 2026. This is derived and excludes unissued Class C shares. (D:S1,S2)
- Class B shares are generally redesignated into deferred shares when the associated holder disposes of ordinary shares. The structure concentrates voting power in remaining long-term pre-IPO holders. (S1)
- Founder and CEO Sebastian Siemiatkowski also held fully vested options that can settle in Class C shares or ordinary shares. Class C shares would have ten votes apiece and half the ordinary-share economics per share. (S2)

### Diluted share count

The latest accounting diluted weighted-average count was 379.645 million for Q3 2026, identical to basic shares because the loss made all potential shares anti-dilutive. That is an EPS denominator, not a current valuation share count. (S2)

The best provisional current valuation count is:

- Ordinary shares at 30 September: **380.350 million**. (S)
- Parent-company RSUs: **3.696 million**. (S)
- Legacy RSUs, stated ordinary-share equivalent: **1.995 million**. (S)
- **RSU-diluted valuation count: 386.041 million.** (D)

Potential options and warrants not included in that 386.041 million are:

- Parent ordinary options/warrants: 30.663 million, weighted-average exercise price $57.40.
- Class C options: 27.809 million options, equivalent to 13.904 million ordinary shares, with a weighted-average ordinary-equivalent exercise price of $68.20.
- Subsidiary warrants: 24.453 million ordinary-share equivalent, weighted-average equivalent exercise price $52.70.
- Gross shares if every instrument were counted without exercise proceeds or forfeiture: **455.061 million**. This is not an appropriate treasury-stock count but establishes the outer dilution inventory. (S2,D)

The next modeling stage should begin with **386.041 million** and apply a valuation-price-dependent treasury-stock calculation to each option tranche. A precise “today” count cannot be established because the last public register date is 30 September and the filing does not provide the exercise-price distribution within each weighted average.

## Financial baseline

### TTM earnings

For the TTM period:

- Revenue was **$4,145 million**. Revenue components calculate to $2,804 million of transaction and service revenue, $252 million of gains on consumer-receivable sales, and $1,090 million of interest income; the $1 million excess over reported revenue is rounding. (D:S1,S2)
- Operating loss was **$21 million** and consolidated net loss was **$82 million**. (D:S1,S2)
- Management’s adjusted operating income was **$227 million**. It excludes approximately $97 million of D&A/impairment adjustments and $151 million of SBC. The adjustment therefore removes costs equivalent to roughly 6% of revenue; SBC should not be treated as economically free. (D:S1,S2,S4)
- Transaction margin dollars—revenue less processing, credit provisions and funding costs—were **$1,579 million**, or approximately 1.09% of $145.09 billion of TTM GMV. (D)
- Revenue yield was approximately **2.86% of GMV**. (D)

The most consequential accounting issue is the rapid growth in Fair Financing. Expected credit losses are provisioned at origination, while interest is earned over the loan’s life. Loan-sale gains can be recognized much earlier when receivables are transferred. Period earnings therefore mix upfront losses, subsequent interest, and sale gains from different loan cohorts. (S1)

### Cash flow and reinvestment

Reported TTM operating cash flow was an outflow of **$3,421 million**, but a conventional industrial-company free-cash-flow interpretation would be misleading. Klarna is a bank whose consumer loans, deposits, loan-originator payables and liquidity investments are classified largely within operating cash flow. (D:S1,S2)

The TTM cash-flow uses separate into:

- **$1,223 million** of working-capital investment excluding consumer receivables, deposits and liquidity securities. This includes the settlement of notes payable to the U.S. originating bank; 9M2025 had temporarily generated a $1,267 million cash inflow from that payable, making the TTM comparison unusually volatile. (D)
- **$2,727 million** invested in consumer receivables net of deposit growth. (D)
- **$568 million** invested in other financial assets, primarily a $287 million senior loan to a forward-flow purchasing entity and $231 million of reverse repos at quarter-end. (S2,D)
- **$1,149 million** invested in debt securities and treasury bills with original maturities over 90 days. (D)
- Direct physical capex was only **$3 million**, and capitalized development/software expenditure was **$31 million**. (D)
- No cash acquisitions occurred in the TTM period or in FY2023-FY2025. Klarna made $11 million of equity investments in 2024. (S1,S2)

Klarna’s cash-flow statement added back $87 million of TTM D&A, versus approximately $97 million excluded from management’s adjusted operating result. The former is the baseline table’s D&A measure; the difference reflects the different accounting and adjusted-measure definitions.

### Balance sheet and capital

At 30 September 2026:

- Cash and debt securities were **$6,332 million**.
- Consumer receivables at amortized cost, FVOCI and FVTPL totaled **$10,001 million**.
- Consumer deposits were **$12,733 million**.
- Notes payable and borrowings were **$1,728 million**.
- Total equity was $2,594 million, including $231 million of non-controlling interests.
- Deducting NCI, $659 million of goodwill and $323 million of intangibles gives approximately **$1,381 million of tangible common equity**. (S2,D)

At 31 December 2025, Klarna reported a 15.7% CET1 ratio against an 8.6% requirement, a 19.4% total-capital ratio against a 12.5% requirement, a 9.4% leverage ratio, an 891.9% LCR and a 192.6% NSFR. These were well above stated requirements, but no equivalent 30 September 2026 capital-ratio table was included in the SEC interim report. (S1)

Klarna Group plc is a holding company. Capital and liquidity held in the regulated banking group may not be freely distributable to the listed parent; regulatory capital is therefore not automatically excess cash available to ordinary shareholders. (S1)

### Debt and contractual maturity

The latest carrying value of notes payable and other borrowings was $1,728 million at 30 September 2026:

- Warehouse facility: $569 million.
- Liabilities to financial institutions: $352 million, including $218 million of credit-linked notes.
- Senior unsecured bonds: $457 million.
- Subordinated liabilities: $177 million.
- Commercial paper: $100 million.
- Derivatives: $73 million. (S2)

Commercial paper issued during 2026 had maturities from April 2026 through January 2027. Klarna also issued approximately $300 million of senior floating-rate bonds, repurchased $68 million and redeemed $71 million at maturity during the first nine months. (S2)

The latest full contractual maturity table, dated 31 December 2025 and including undiscounted interest, showed:

- Consumer deposits: $11,043 million due within 12 months and $2,294 million in one to five years.
- Notes and borrowings: $450 million within 12 months, $876 million in one to five years and $240 million after five years.
- Leases: $26 million, $54 million and $5 million in the same maturity buckets. (S1)

The December 2025 note schedule included senior debt due in 2026-2028, Tier 2 instruments due in 2033-2034, and $192.9 million of perpetual AT1 instruments. Because bonds were issued, repurchased and redeemed during 2026, that schedule is not an exact statement of the debt outstanding on the valuation date. The Q3 filing did not provide an updated instrument-by-instrument maturity schedule.

On 5 October 2026 Klarna added a committed secured warehouse facility of up to $150 million for U.S. device-financing receivables; the first draw occurred after quarter-end, but the amount drawn was not disclosed. (S2)

## Normalization items

### TTM period

1. **Receivable-sale gains: $252 million.** These were reported as revenue. Mechanically excluding them would change the $21 million TTM operating loss to a **$273 million loss**. That is not a complete economic normalization because the sales also transfer funding and credit exposure and Klarna retains servicing and customer relationships. The durability of the gains and sale terms require separate cohort analysis. (S2,D)

2. **FTC matter: $16 million.** Klarna recognized a proposed settlement related to its Buyer Protection Policy in Q3 even though it was proposed in November and remained subject to approval. Adding it back mechanically would improve TTM operating income from a $21 million loss to a $5 million loss, before any other adjustments. (S2,D)

3. **SBC: $151 million.** This is non-cash in the period but economically represented by RSUs, options, warrants and direct share awards. Management excludes it from adjusted operating income. (S1,S2,D)

4. **D&A and impairments:** cash-flow-statement D&A was $87 million; management’s adjusted reconciliation excluded approximately $97 million. Capitalized software expenditure was only $31 million, so current amortization substantially exceeds new capitalized development expenditure. (D)

### Fiscal-year comparability

- FY2025 adjusted operating income of $65 million excluded $106 million of D&A and impairments, $156 million of SBC, $15 million of severance restructuring and $17 million of IPO costs. Reported operating loss was $230 million. (S1)
- FY2024 pre-tax income of $33 million included a $171 million KCO disposal gain and $18 million currency-translation recycling, partly offset by a $47 million SFSA fine. Removing those three identified items gives a mechanical **$109 million normalized pre-tax loss**, before considering smaller residual other-income items or tax effects. KCO also contributed $240 million of 2024 transaction margin dollars before its October sale, reducing comparability with 2025. (S1,D)
- FY2023 other income included a $13 million gain on convertible-note repurchases. Adjusted operating loss was $49 million versus a reported $323 million loss, principally because the adjusted measure excluded $227 million of D&A/impairments and $43 million of SBC. (S1)

## How the business earns

Klarna reports one operating segment, but it has economically distinct products.

### Payment and credit products

**Pay in Full.** Klarna immediately settles the transaction, charges the merchant after a successful purchase and generally charges the consumer no fee. It includes bank-account, card and digital-wallet payments. (S1)

**Pay Later.** Pay in 30, Pay in 3 and Pay in 4 products are designed to be interest- and fee-free to the consumer, other than optional payment-flexibility features and possible reminder fees. The merchant pays a transaction fee, while Klarna pays the merchant and collects from the consumer later. This exposes Klarna to processing, funding, fraud and credit costs. (S1)

**Fair Financing.** Consumers repay over three to 48 months and typically pay interest; merchants also pay a transaction fee. It has a higher revenue take rate but a longer balance duration and higher absolute credit exposure. (S1)

The TTM GMV mix was approximately:

- Pay Later: **$112.199 billion, 77.3%**.
- Fair Financing: **$18.537 billion, 12.8%**.
- Pay in Full: **$14.355 billion, 9.9%**. (D:S4)

In Q3 alone, Fair Financing reached $5.2 billion and 15% of GMV, including 43% of U.S. GMV but only 6% outside the U.S. This product difference is central to the geographic margin gap. (S3)

### Additional revenue

Klarna earns:

- Merchant fees and card interchange.
- Consumer service revenue, including subscriptions, payment flexibility and reminder fees. Reminder fees supplied 66% of consumer service revenue in 2025, down from 83% in 2023.
- Advertising revenue through sponsored search, affiliate programs and brand advertising. Advertising revenue was $190 million in 2025.
- Interest on Fair Financing, payment-flexibility features and liquidity securities.
- Gains and servicing income from sales of consumer receivables.
- Deposit spreads and other banking income. (S1)

Subscriptions were becoming material in Q3 2026: management reported $43 million of quarterly subscription revenue and 2.6 million paying card subscribers. These are management-reported operating figures, not separately audited revenue lines. (MC:S3)

### Revenue and unit drivers

Revenue is driven by:

1. GMV: purchasing consumers × purchase frequency × average order value.
2. Product and geographic take rates.
3. The proportion of longer-duration Fair Financing.
4. Consumer service, advertising and subscription adoption.
5. Loan-sale volume and pricing.
6. Deposit, funding and credit costs. (S1)

The principal recent operating measures were:

- TTM GMV: $145.09 billion. (D)
- Q3 active consumers: 122 million.
- Q3 merchants: 1.35 million.
- Q3 ARPAC: $34, up 21% year over year.
- Q3 provision for credit losses: 0.56% of GMV versus 0.72% in Q3 2025.
- Q3 TMD: $371 million, or 1.03% of GMV. (S3)

“Active consumer” is a broad measure: it includes someone who made a purchase or payment or merely logged into the app during the past twelve months. It is therefore not equivalent to a paying or transacting customer. (S1)

Purchase frequency demonstrates maturity differences but not necessarily contractual captivity. In 2025, consumers transacted approximately 33 times per year in Sweden versus six times in the United States, up from 30 and five respectively in 2023. (S1)

At the end of 2025, management reported an average consumer balance of $124 and average duration of approximately 40 days. The short duration lets Klarna change underwriting standards quickly, but the current growth of longer-duration Fair Financing makes the historical average progressively less representative. (S3)

### Geography and profitability

Derived TTM revenue by consumer geography was:

- United States: **$1,582 million**.
- Germany: **$882 million**.
- United Kingdom: **$489 million**.
- Other countries: **$1,192 million**. (D:S1,S2)

The U.S. earns higher take rates but currently has lower transaction margins. In Q3 2026:

- U.S. revenue was $395 million and TMD was $70 million, an 18% TMD margin.
- Ex-U.S. revenue was $614 million and TMD was $301 million, a 49% margin. (S3)

This difference reflects product age, processing costs, Fair Financing growth and provisioning timing. Klarna does not disclose operating profit by geography or product, so the full cost of technology, marketing, customer support and administration cannot be allocated reliably.

## Customers, distribution and suppliers

### Customers

Klarna has two principal customer constituencies:

- Merchants pay for payment acceptance, customer conversion, advertising and financing options.
- Consumers generate GMV, interest, subscription and service revenue and provide deposits.

No individual customer generated more than 10% of revenue in FY2023-FY2025, and no individual merchant represented more than 10% of GMV in a major market in 2025. (S1)

The merchant base is diversified by count, but economic bargaining power is not necessarily diversified because payment service providers can act as merchant of record and control access to large groups of merchants.

### Distribution

Klarna distributes through:

- Direct merchant API integrations.
- PSPs and merchants of record such as Stripe, Adyen, Worldpay, Nexi and J.P. Morgan Payments.
- Visa cards and one-time cards.
- Apple Pay and Google Pay integrations.
- Klarna’s app, browser extension, shopping search and advertising inventory. (S1)

PSP integrations lower merchant-acquisition friction. They are not wholly controlled by Klarna: MoRs own the direct merchant relationship, and Klarna stated that its 2025 GMV was less than 1% of its PSP partners’ aggregate GMV. Partners can therefore change placement, standards or economics without suffering a comparable loss of their own volume. (S1)

### Critical suppliers and counterparties

- AWS is the primary cloud infrastructure provider.
- Visa supports Klarna card issuance in selected markets.
- WebBank originates U.S. Fair Financing loans that Klarna then purchases and services and supports Klarna Balance in the U.S.
- Stripe and other MoRs connect Klarna to merchants.
- Credit bureaus, banks, payment networks and forward-flow investors support underwriting, processing and funding. (S1)

Visa and AWS are described as sole or limited-source providers for their respective services. WebBank arrangements are generally renegotiated every three years, are non-exclusive and can be terminated. Replacing WebBank could require additional U.S. state licences and substantial time. These are material supplier and regulatory dependencies, not moat evidence. (S1)

## Industry, competition and market position

Reliable public primary data do not establish a single global addressable market comparable with all of Klarna’s payment, financing, banking, advertising and subscription activities.

For U.S. interest-free pay-in-four only, the CFPB’s six-company sample—including Klarna—reported 335.8 million loans and $45.2 billion of inflation-adjusted originations in 2023, compared with 273.8 million and $35.8 billion in 2022. Unique users rose from 48.0 million to 53.6 million. The CFPB expressly excludes longer point-of-sale financing and credit-card installments and says public market-size data remain minimal. These figures cannot be compared directly with Klarna’s total GMV. (S5)

In the U.K., the FCA reported deferred-payment credit growing from £0.06 billion in 2017 to more than £13 billion in 2024. Third-party lenders became FCA-regulated on 15 July 2026, with information, affordability and consumer-support requirements. (S6)

Sweden is a mature digital-payment market: the Riksbank’s 2025 survey found that 80% of respondents had shopped online in the prior month and identified BNPL, including Klarna, as one of the most commonly used online payment methods. This supports high category penetration in Klarna’s home market but also leaves less unpenetrated demand there. (S7,J)

Competitors include:

- Issuing banks and card companies such as JPMorgan Chase, Citi, Bank of America, HSBC, Barclays and American Express.
- Visa, Mastercard and other traditional card networks.
- PayPal, Block/Afterpay and Affirm.
- Neobanks including Revolut and Nubank.
- Commerce platforms including Shopify, Amazon and Walmart.
- Local banks, payment firms and alternative lenders in each market. (S1)

Klarna’s 122 million active consumers and 1.35 million merchants demonstrate reach, but neither provides an independently comparable market share. The loose “active” definition, multi-homing by merchants and consumers, and absence of retention or net-revenue-retention disclosure prevent a firm conclusion that reach already translates into pricing power. (J)

## Management, governance and execution

Sebastian Siemiatkowski co-founded Klarna and has been CEO and a director since 2005. Niclas Neglén has been CFO since March 2021 and remained the Q3 2026 filing signatory. Sir Michael Moritz chaired the board at the annual-report date, and former Goldman Sachs controller and compliance officer Sarah Smith chaired the audit committee. (S1,S2)

Executive officers as a group serve as the chief operating decision-maker, explaining the single reported segment. (S1)

Governance has both alignment and control risks:

- The founder has long tenure and a meaningful ordinary stake.
- Class B and potential Class C voting rights separate control from economic ownership.
- The board granted the founder 7.362 million fully vested Class C options during 9M2026 and granted two other executives 3.531 million fully vested ordinary options.
- Management and employee SBC expense was $151 million TTM, and additional awards remain a material dilution channel. (S1,S2,D)

Employee count declined from 4,352 in 2023 to 2,831 in 2025, of whom about 53% worked in engineering and data science. Management attributes productivity gains to centralization, AI and cost control. Revenue per period-end employee rose from a management-calculated $344,000 in 2022 to $1.24 million in 2025. This indicates higher measured efficiency but is not by itself evidence of a durable cost advantage because outsourcing, SBC and partner commissions can shift costs outside headcount. (S1,MC,J)

## Legal and regulatory matters

Klarna Bank is licensed and supervised by the Swedish Financial Supervisory Authority. Its Swedish banking licence has no expiration date and can be passported across the EEA, but it can be revoked. This gives Klarna access to deposits and European banking operations while imposing capital, liquidity, AML, consumer-credit and resolution requirements. (S1)

Material current matters include:

- In December 2024, the SFSA fined Klarna SEK500 million, approximately $47 million, after finding shortcomings in KYC, customer due diligence, risk classification and AML processes. The investigation did not identify transactions violating AML laws, but remediation remained an important control issue. (S1)
- The U.S. FTC has investigated Klarna’s Buyer Protection Policy. Klarna proposed a $16 million settlement in November 2026 and recognized it in Q3, but approval was not assured. (S2)
- Across pending proceedings and inquiries, Klarna disclosed possible outcomes aggregating to a range of **$100 million-$200 million** if future obligations arise. This is not a booked provision or a probability-weighted estimate. (S2)
- The U.S. Fair Financing model relies on WebBank. A successful legal or regulatory challenge to the originating-bank model could require more licences or constrain lending. (S1)
- U.K. DPC regulation became effective in July 2026, increasing underwriting, disclosure and customer-support obligations. (S6)

## Moat judgments

These judgments concern barriers already present, not market size or product quality.

1. **Banking licence and deposit access — a real but shared structural barrier.** The no-expiry Swedish licence, EEA passport and $12.7 billion deposit base support funding and product breadth. The barrier is costly authorisation, compliance, capital and deposit gathering. Against it, incumbent banks possess similar or stronger licences and funding, and Klarna’s 2024 AML fine shows that compliance can be a liability as well as an asset. (J)

2. **Consumer habit and merchant density — evidence of a network, but captivity remains unproven.** Sweden’s 33 annual transactions, 122 million active consumers and 1.35 million merchants can reinforce relevance. Against it, payment selection has low switching friction, merchants and consumers multi-home, “active” includes app logins, and no retention or net-revenue-retention series is disclosed. (J)

3. **Underwriting data and rapid feedback — potentially differentiated know-how.** Klarna makes transaction-level decisions on short-duration loans and reports having underwritten more than $0.8 trillion since inception. Against it, the claim is management-generated, competitors use similar credit-bureau and transaction data, and loan sales obscure like-for-like retained credit performance. (J,MC)

4. **PSP and wallet placement — strategically valuable distribution, not controlled infrastructure.** Default integrations can place Klarna at many checkouts without direct merchant sales. Against it, PSPs own the merchant relationship, Klarna represented less than 1% of partner PSP GMV in 2025, and Visa, AWS and WebBank are important dependencies. (J)

5. **Centralized operating and regulatory scale — possible but not yet demonstrated as a durable cost moat.** A single platform can spread engineering, compliance and support costs across countries and products. Against it, IFRS operations remain loss-making TTM, SBC is substantial, and the company has not disclosed mature fully allocated product or geographic margins. (J)

Brand, AI spending, cash, merchant count and category growth are not counted separately as moats.

## Source register

- **S1 — SEC, Klarna Group plc, “Form 20-F for the fiscal year ended 31 December 2025,” filed 26 February 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm). Exact locations used: cover and registered security; Risk Factors—third-party providers, bank partners, funding and multi-class control; Item 4.B, Business Overview—products, competition, employees and regulation; Item 5, Operating and Financial Review—key metrics, revenue drivers, transaction margin, liquidity, indebtedness and capital; Item 6—directors and major shareholders; audited consolidated profit-and-loss and cash-flow statements; Notes 4, 6, 10, 11, 14, share capital/share-based payments, operating expenses and financial risk/maturity tables. Retrieved 24 November 2026.
- **S2 — SEC, Klarna Group plc, “Q3 Interim Report 2026,” Exhibit 99.1 to Form 6-K, filed 17 November 2026.** [Interim report](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm). Exact locations used: unaudited interim statements of profit or loss, financial position and cash flows, pp. 4-8; Note 4 geographical revenue; Notes 6-8 consumer receivables and other financial assets; Note 9 borrowings; Note 10 provisions and contingent liabilities; Note 11 structured entities; Notes 14-15 share capital and SBC; Note 18 EPS; Note 19 post-period warehouse facility. Retrieved 24 November 2026.
- **S3 — SEC, Klarna Group plc, “Third Quarter 2026 Earnings Release,” Exhibit 99.2 to Form 6-K, filed 17 November 2026.** [Earnings release](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm). Exact locations used: pp. 3-8, business areas, consumer/merchant metrics, GMV mix, geographic TMD, credit metrics, deposits and adjusted operating reconciliation. Management operational claims are identified as such. Retrieved 24 November 2026.
- **S4 — SEC, Klarna Group plc, “Q3 2026 Supplementary Materials,” Exhibit 99.4 to Form 6-K, filed 17 November 2026.** [Supplement](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno994supplementar.htm). Exact locations used: slides 1-3, quarterly income statements, adjusted operating reconciliation, GMV/product data and U.S./ex-U.S. results from Q1 2024 through Q3 2026. Retrieved 24 November 2026.
- **S5 — Consumer Financial Protection Bureau, “The Buy Now, Pay Later Market,” December 2025.** [Report](https://files.consumerfinance.gov/f/documents/cfpb_bnpl-market-report_2025-12.pdf). Exact locations used: Introduction, p. 3; §4.1 Market Trends, Table 1; Appendix Tables 5-7. Retrieved 24 November 2026.
- **S6 — Financial Conduct Authority, “PS26/1: Regulation of Deferred Payment Credit,” published 11 February 2026.** [Policy statement page](https://www.fca.org.uk/publications/policy-statements/ps26-1-regulation-deferred-payment-credit). Exact locations used: “What we are changing,” “Next steps” and “Background,” page lines 276-314. Retrieved 24 November 2026.
- **S7 — Sveriges Riksbank, “Payments Report 2026 — Payment habits in Sweden,” March 2026.** [Report page](https://www.riksbank.se/en-gb/payments--cash/payments-in-sweden/payments-report-2026/developments-in-the-payments-market/payment-habits-in-sweden/). Exact location used: “More people have shopped online,” including Figure 6 and accompanying text. Retrieved 24 November 2026.

## Baseline

| Line | Trailing twelve months | Latest fiscal year (2025) | Prior fiscal year (2024) | Two fiscal years ago (2023) |
|---|---:|---:|---:|---:|
| Revenue | $4,145 [D:S1,S2] | $3,509 [S1] | $2,811 [S1] | $2,276 [S1] |
| Operating income/(loss) | $(21) [D:S1,S2] | $(230) [S1] | $(121) [S1] | $(323) [S1] |
| Net income/(loss), consolidated | $(82) [D:S1,S2] | $(273) [S1] | $21 [S1] | $(244) [S1] |
| D&A and impairments, cash-flow-statement addback | $87 [D:S1,S2] | $125 [S1] | $189 [S1] | $227 [S1] |
| D&A and impairments excluded from adjusted operating result | $97 [D:S4] | $106 [S1] | $189 [S1] | $227 [S1] |
| Physical capex | $3 [D:S1,S2] | $3 [S1] | $1 [S1] | $1 [S1] |
| Working-capital investment excluding consumer receivables, deposits and liquidity securities; negative means release | $1,223 [D] | $204 [D] | $(104) [D] | $(68) [D] |
| SBC expense | $151 [D:S1,S2] | $156 [S1] | $93 [S1] | $43 [S1] |
| Capitalized development/software | $31 [D:S1,S2] | $27 [S1] | $44 [S1] | $84 [S1] |
| Cash acquisitions | $0 [S1,S2] | $0 [S1] | $0 [S1] | $0 [S1] |
| Equity investments | $0 [D:S1,S2] | $0 [S1] | $11 [S1] | $0 [S1] |
| Banking balance-sheet investment: consumer receivables net of deposits, other financial assets, and >90-day liquidity securities; negative means release | $4,444 [D] | $2,282 [D] | $269 [D] | $(299) [D] |
| Cash flow from operations | $(3,421) [D:S1,S2] | $(1,032) [S1] | $587 [S1] | $808 [S1] |
| Transaction margin dollars | $1,579 [D] | $1,238 [S1] | $1,217 [S1] | $1,085 [S1] |
| Adjusted operating income/(loss) | $227 [D:S4] | $65 [S1] | $181 [S1] | $(49) [S1] |
| Gain on consumer-receivable sales | $252 [D:S1,S2] | $73 [S1] | $0 [S1] | $0 [S1] |
| Period-end ordinary shares | 380.350m at 30 Sep 2026 [S2] | 377.508m [S1] | 365.297m [S1] | 364.019m [S1] |
| Current diluted valuation count | 386.041m RSU-diluted; 455.061m gross potential before exercise proceeds [D:S2] | Not comparable | Not comparable | Not comparable |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Klarna consolidated—sole reportable segment | Pay in Full, Pay Later and Fair Financing; merchant transaction fees, consumer interest and service fees, interchange, advertising, subscriptions, interest on liquidity, servicing and gains on receivable sales | $3,509 [S1] | $2,811 [S1] | $(230) [S1] |
| Unallocated/corporate costs | No separately reported unallocated row; technology, marketing, customer operations, G&A, D&A and corporate costs are included in the single segment | Not separately reported [S1] | Not separately reported [S1] | Not separately reported [S1] |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Swedish banking licence, EEA passport and deposit platform | Whole company | Legal and regulatory position | Supports broad European banking products and deposit-funded lending; deposits were $12.7bn at Sep 2026 | No-expiry licence, regulatory systems, capital, liquidity, AML and deposit-gathering infrastructure; against it, incumbent banks have comparable authorisations and Klarna has already incurred an AML fine | Licence loss, passport restriction, deposit flight or pricing, capital constraint, or regulation eliminating the funding/product benefit | Structural |
| Consumer habit and merchant availability | Payments and consumer services | Customer captivity | Higher frequency can increase ARPAC, advertising inventory and merchant conversion | 122m active consumers, 1.35m merchants and high Swedish purchase frequency; against it, active includes app logins, switching is easy, multi-homing is common and retention is undisclosed | Consumer frequency or retention fails to deepen, merchants remove or deprioritise Klarna, or competing wallets/cards capture the relationship | Outcome-dependent |
| Short-duration underwriting data and feedback | Pay Later and Fair Financing | Scarce resources and know-how | Can protect approval rates and credit costs while adapting limits quickly | Long transaction history and transaction-level risk decisions; against it, competitors use comparable bureau/transaction data and Klarna’s claimed $0.8tn underwriting history is management-supplied | Loss rates cease outperforming, model governance fails, regulation limits data use, or external buyers dictate underwriting standards | Outcome-dependent |
| PSP, MoR, wallet and card integrations | Whole company | Strategic position | Adds checkout and off-network distribution without individual merchant integrations | Technical and commercial integrations across large payment platforms; against it, PSPs own the merchant relationship, Klarna was under 1% of partner PSP volume and Visa/WebBank are important dependencies | Partners change default status, placement, pricing or access; merchants opt out; wallet/card networks launch preferred alternatives | Outcome-dependent |
| Central platform and regulatory operating scale | Whole company | Cost and scale | Can spread engineering, compliance, support and risk infrastructure across countries and products | Billions of revenue and a centralized platform; against it, IFRS operations remain loss-making, SBC is material and fully allocated product/geographic margins are not disclosed | Costs grow with regulation/product complexity, third-party charges absorb scale gains, or reported operating profitability remains dependent on adjustments and loan-sale gains | Outcome-dependent |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What are the fully seasoned cash returns on Pay Later and Fair Financing by geography and origination vintage? | Klarna discloses period provisions, some delinquency curves and aggregate TMD, but upfront provisions, later interest and loan-sale gains relate to different cohorts | Vintage-level principal, interest, merchant fee, funding, processing, servicing, charge-off and capital data through final repayment or sale |
| How durable are receivable-sale gains and how much economics or risk does Klarna retain? | $252m of TTM revenue came from sale gains; sales transfer substantial credit/funding exposure but Klarna may retain servicing, senior funding or exposure through structured arrangements | Forward-flow pricing, eligibility, first-loss position, retained servicing margin, capital treatment, purchaser termination rights and gain sensitivity by cohort |
| Does the consumer and merchant network create measurable captivity? | 122m active consumers, 1.35m merchants and high mature-market frequency, but active includes app logins and no retention series is disclosed | Purchasing-consumer retention, cohort frequency, app-to-purchase conversion, merchant renewal, net revenue retention, checkout share and take-rate history |
| What is normalized profitability after SBC, loan-sale gains and the Fair Financing timing mismatch? | TTM operating loss was $21m, adjusted income $227m, SBC $151m and sale gains $252m | Several quarters of cohort-consistent revenue/cost disclosure, cash compensation and SBC run-rate, fully allocated product margins and realized credit losses |
| How much current capital is genuinely distributable to ordinary shareholders? | Sep 2026 tangible common equity was about $1.38bn; Dec 2025 CET1 and liquidity ratios were strong, but interim regulatory ratios and parent-bank transfer capacity were not disclosed | Sep/Dec 2026 Pillar 3 data, regulatory buffers, RWA by product, stress losses and legal-entity distributable-capital analysis |
| What is the exact current debt maturity and deposit repricing profile? | Q3 gives $1.728bn of borrowings and issuance/redemption activity; the only full maturity table is Dec 2025 | Instrument-level Sep/Nov 2026 maturity schedule, warehouse termination dates, deposit term/beta data and stressed withdrawal assumptions |
| What will be the final cost of legal and regulatory matters? | $16m FTC proposal, $100m-$200m aggregate possible outcomes, prior $47m AML fine and new UK DPC regulation | Final FTC order, case-by-case contingent-liability disclosure, completed AML remediation review and post-July UK approval/compliance evidence |
| What is the economic dilution at the eventual valuation price? | 386.041m RSU-diluted shares and 455.061m gross potential shares, but only weighted-average option prices and changing subsidiary exchange ratios are disclosed | Grant-level strikes, expiries, vesting/forfeiture assumptions, tax withholding, subsidiary exchange ratios and the valuation-stage share price |