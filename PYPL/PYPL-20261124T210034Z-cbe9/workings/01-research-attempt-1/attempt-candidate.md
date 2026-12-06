# PayPal Holdings, Inc. (PYPL) — Research stage

**Valuation date:** November 24, 2026, read from PowerShell as `2026-11-24 15:00:45 -06:00`.

**Evidence labels:** **S** = sourced directly; **D** = derived from sourced inputs; **J** = analytical judgment. Dollar figures are USD millions unless stated otherwise.

## Research conclusion—not a forecast

PayPal is a global payments, wallet, processing, P2P and credit platform operating as one reportable segment. Its economic scale is substantial—440 million active accounts, approximately $1.91 trillion of TTM payment volume and 26.8 billion payment transactions—but volume growth is currently translating into revenue more slowly. The blended transaction-revenue yield declined from 1.755% of TPV in 2023 to 1.617% in the TTM, while transaction-margin dollars per TPV declined from 0.896% to 0.822%. This mainly reflects lower-priced merchant/product mix, incentives and weaker PayPal-branded monetization, not rising processing cost. **D/S** [P1, P2]

The business has real barriers in regulatory permissions, global integrations, payment-risk data and consumer/merchant acceptance. Their ability to protect pricing is less certain: customers can multi-home, contracts are generally terminable, large merchants receive lower pricing and incentives, and two payment processors supplied 56% of 2025 transaction expense. I therefore judge PayPal’s moat as mixed: portions of the operating infrastructure are structural, while the customer-captivity and pricing benefits are outcome-dependent. **J/S** [P1]

## Security and current capitalization

- **Legal issuer:** PayPal Holdings, Inc., a Delaware corporation. **S**
- **Security:** common stock, $0.0001 par value, the only issued common or voting class. **S**
- **Ticker/exchange:** PYPL, Nasdaq Global Select Market. **S**
- **Actual shares outstanding:** 830,658,298 on October 21, 2026. **S**
- **Estimated current diluted shares:** approximately 839.7 million, comprising the October 21 basic shares plus the latest-quarter nine-million-share treasury-stock-method dilution. This is a valuation-oriented approximation; the actual dilution changes with PayPal’s share price, award vesting and repurchases, and excludes 14 million awards characterized as anti-dilutive or potentially dilutive in the latest quarter. **D**
- **Latest reported weighted-average diluted shares:** 858 million in Q3 2026 and 887 million for the nine months ended September 2026. **S** [P2, cover and Note 3]

PayPal repurchased $4.553 billion of stock in the first nine months of 2026 and paid $370 million of dividends. This reduced outstanding shares from 920 million at December 2025 to 837 million at September 2026, before further repurchases reflected in the October 21 cover count. SBC remained $977 million in the TTM, so gross repurchases overstate the reduction in economic capital if SBC is ignored. **S/D** [P2, statements of equity and cash flows]

## Financial baseline and calculation definitions

The TTM is calculated as:

> FY2025 + nine months ended September 2026 − nine months ended September 2025.

The complete decimal-arithmetic calculation, including a known-value check, is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/PYPL/PYPL-20261124T210034Z-cbe9/workings/01-research-baseline.ps1). The check `100 + 25 − 20 = 105` passed.

### Cash generation and reinvestment

TTM operating cash flow was $7.093 billion and gross property-and-equipment purchases were $794 million, giving $6.299 billion of conventional CFO-minus-capex free cash flow. This measure includes a $1.304 billion cash investment in receivables originated as held for sale; PayPal’s adjusted FCF methodology ordinarily removes the timing effect of these originations and subsequent sales. **D/S** [P1, P2]

For valuation, the reinvestment categories should not be double-counted:

- **Operating working-capital investment** is defined here as the negative of the cash-flow effects from accounts receivable, other operating assets, accounts payable and other operating liabilities. It excludes customer funds, credit receivables and transaction-loss cash utilization. The TTM figure is a $951 million cash release. This broad measure includes tax and other accrual timing and is volatile. **D/J**
- **Credit-receivable investment** is originations/purchases less repayments and sales. It was $2.507 billion in the TTM: $1.304 billion held for sale and $1.203 billion held for investment. This is economically important reinvestment even though its location is split between operating and investing cash flow. **D**
- **Capitalized internal software** is included within capex, not additional to it. PayPal disclosed $642 million in 2025, $509 million in 2024 and $445 million in 2023, but did not disclose an interim 2026 total. **S**
- **R&D** was expensed through operating income: approximately $1.5 billion in both 2025 and 2024 and $1.6 billion in 2023. No TTM amount was separately disclosed. **S**
- **Acquisitions:** the TTM cash outflow was $122 million, net of acquired cash, from a Q1 2026 acquisition with a $134 million purchase price. The $19 million Q2 2025 acquisition is outside the TTM period. **S/D** [P1 Note 4; P2 Note 4 and cash flows; P3 property-and-equipment policy]

### Earnings normalization

| Item | TTM | FY2025 | FY2024 | FY2023 | Treatment |
|---|---:|---:|---:|---:|---|
| Identified restructuring charges | 241 **D** | 138 **S** | 307 **S** | 122 **S** | Reasonable add-back for a mechanical normalization, but repeated restructuring since 2022 weakens the claim that all such costs are economically exceptional. |
| Loan-sale and held-for-sale valuation losses | 277 **D** | 193 **S** | 129 **S** | 74 **S** | Do not automatically add back: receivable sales and fair-value changes are increasingly part of the credit-funding model. |
| Strategic-investment net loss/(gain) | 88 loss **D** | (162) gain **S** | 285 loss **S** | (201) gain **S** | Below operating income and volatile; normally remove when assessing core earnings. |
| Happy Returns divestiture gain | — | — | — | 339 gain **S** | Nonrecurring; remove from 2023 normalization. |
| Facilities impairment | — | — | — | 61 **S** | Nonrecurring operating adjustment. |

A mechanical TTM operating-income adjustment for identified restructuring alone produces $6.069 billion, versus $5.828 billion GAAP. Adding back the $277 million loan-disposition/fair-value losses would produce $6.346 billion, but that is an aggressive normalization because such losses occurred in every displayed year. No after-tax normalized net income is presented because the recurrence and applicable tax treatment require modeling judgments. **D/J** [P1 Note 17; P2 Note 17]

## Liquidity and debt

At September 30, 2026:

- Cash, cash equivalents and non-strategic investments were $13.337 billion. **S**
- Strategic investments were approximately $1.7 billion, bringing the broader cash-and-investment presentation to about $15.1 billion. **S**
- Balance-sheet debt was $13.472 billion: $2.533 billion short-term and $10.939 billion long-term. **S**
- Loans and interest receivable were $9.305 billion before considering the allowance structure: $3.687 billion held for sale and $5.618 billion net held for investment. **S**
- Customer funds and settlement balances are not unrestricted corporate cash. PayPal states that regulatory requirements limit the availability of portions of its cash. **S** [P2, balance sheet and MD&A liquidity]

### Contractual debt maturity

| Maturity | Principal at September 30, 2026 |
|---|---:|
| Remaining 2026 | $1,250 |
| 2027 | 1,083 |
| 2028 | 1,797 |
| 2029 | 1,512 |
| 2030 | 1,011 |
| Thereafter | 6,700 |
| Long-term debt principal, including current portion | **$13,353** |
| Commercial paper, separately outstanding | **$200** |

The $1.250 billion 2.65% notes contractually matured October 1, 2026, one day after the balance-sheet date. There is no post-September balance sheet, so both September cash and debt should be rolled forward together rather than treating that payment as an enterprise-value change. The $572 million Paidy revolving agreement is due in February 2027; no capacity remained available under it at September 30. **S/J** [P2 Note 12]

## How the business works

### Transaction revenue

Transaction revenue comprised $30.863 billion, or 90.0%, of TTM revenue. PayPal generally charges merchants a fixed and/or percentage fee to receive payment. Revenue also comes from cross-border and foreign-exchange fees, instant transfers, cryptocurrency transactions and miscellaneous fees, net of merchant and consumer incentives. Contracts are generally open-ended and terminable after a notice period; high-volume customers may receive tiered pricing. **S/D** [P1 Note 2]

Products include:

- **PayPal and Venmo branded checkout:** consumers use stored credentials and funding sources; merchants pay for checkout, acceptance, conversion and associated protection/risk services.
- **Braintree/unbranded processing:** merchants accept cards, wallets, local methods and BNPL through PayPal’s processing stack. Large merchants generally bring high volume but lower pricing.
- **P2P and remittance:** PayPal, Venmo and Xoom drive engagement and account acquisition; direct revenue comes from instant transfer, foreign-exchange and other fees rather than every P2P transaction.
- **Merchant services:** payouts, orchestration, fraud/risk tools, point-of-sale products and merchant financing.

### Other value-added services

TTM other-value-added-services revenue was $3.432 billion. It includes credit interest and fees, revenue-sharing arrangements with a partner financial institution, interest on assets underlying customer balances, referrals, subscriptions and gateway services. This revenue is consequently sensitive to interest rates, customer balances, credit growth and partner economics as well as payment activity. **S/D** [P1 Note 2; P2 Note 2]

### Consumer and credit products

Consumers can fund payments with bank accounts, stored balances, cards, PayPal/Venmo cards, BNPL, selected cryptocurrencies and rewards. PayPal offers short-term BNPL, interest-bearing installment products, PayPal Credit, branded cards and Paidy in Japan. Some U.S. credit products are originated through an independent chartered financial institution, after which PayPal may purchase and service receivables. PayPal also holds international consumer and merchant credit exposure directly. **S** [P1 Item 1 and credit-policy notes]

Credit deepens engagement but is not costless ancillary revenue: the TTM required $2.507 billion of net credit-receivable funding, and transaction/credit losses remain part of transaction-margin economics. **D/J**

## Volume, monetization and unit economics

| Measure | TTM through Sep. 2026 | FY2025 | FY2024 | FY2023 |
|---|---:|---:|---:|---:|
| TPV | $1.909tn **D** | $1.79tn **S** | $1.68tn **S** | $1.53tn **S** |
| Payment transactions | 26.819bn **D** | 25.4bn **S** | 26.3bn **S** | 25.0bn **S** |
| Ending active accounts | 440m **S** | 439m **S** | 434m **S** | 426m **S** |
| Transaction-revenue yield on TPV | 1.617% **D** | 1.665% **D** | 1.717% **D** | 1.755% **D** |
| Transaction-expense rate | 0.893% **D** | 0.893% **D** | 0.934% **D** | 0.940% **D** |
| Transaction-and-credit-loss rate | 0.081% **D** | 0.096% **D** | 0.086% **D** | 0.110% **D** |
| Transaction-margin dollars/TPV | 0.822% **D** | 0.864% **D** | 0.873% **D** | 0.896% **D** |

The main factual tension is that PayPal is processing more dollars but capturing less revenue and transaction margin per dollar. During the first nine months of 2026, TPV rose 9%, payment transactions rose 8% and revenue rose 5%. PayPal attributed the transaction-revenue increase to approximately $1.1 billion of additional Braintree revenue and $230 million of additional Venmo revenue, partly offset by approximately $230 million less revenue from PayPal products because of incentives and lower foreign-exchange fees. These product contribution figures are approximate drivers, not separately audited product revenue totals. **S** [P2 MD&A pp. 50–53]

Blended TTM economics per payment transaction were:

- Average TPV: **$71.17**. **D**
- Transaction revenue: **$1.151**. **D**
- Transaction expense: **$0.636**. **D**
- Transaction and credit losses: **$0.058**. **D**
- Transaction-margin dollars: **$0.585**. **D**
- Revenue per ending active account: **$77.94**. **D**

These are portfolio averages, not the economics of a representative merchant or consumer. PayPal does not disclose separate branded-checkout, Braintree, Venmo or credit profitability.

## Industry and competitive position

The payments market remains large and growing, although no available primary source provides an apples-to-apples global market denominator for PayPal’s TPV:

- The Federal Reserve estimated 236.6 billion U.S. noncash payments worth $140.01 trillion in 2024. Payment count grew at a 4.9% annual rate and value at 2.6% from 2021–2024; cards were 79% of payment count. **S** [P6]
- U.S. retail e-commerce sales were a seasonally adjusted $347.3 billion in Q3 2026, up 10.4% year over year and representing 17.9% of retail sales. **S** [P7]
- The ECB reported 83.5 billion euro-area noncash payments in the second half of 2025, up 6.9% year over year; card payments were 57% of the count. **S** [P8]

PayPal’s 440 million active accounts, $1.91 trillion of TTM TPV, approximately 200 markets and 140 transaction currencies establish it as a large global participant. Its TPV includes merchant, P2P and partner-enabled activity, however, so it cannot be divided by the Federal Reserve, ECB or retail e-commerce totals to produce a valid market share. **S/J**

Competition operates at every layer:

- banks, ACH and real-time-payment systems;
- card networks and processors;
- browser, operating-system and merchant “card on file” products;
- wallets and mobile P2P services;
- merchant acquirers and payment processors;
- BNPL and credit providers;
- cryptocurrency and stablecoin systems;
- checkout, rewards and shopping-discovery tools.

PayPal often partners with the same networks, banks, processors and technology platforms that compete with portions of its offering. Two processors generated 56% of 2025 transaction expense, versus 48% in 2024, giving important suppliers negotiating leverage. No customer generated more than 10% of revenue or net loans receivable. **S** [P1 Item 1A and Note 1]

## Management and operating structure

Enrique Lores became president and CEO on March 1, 2026 after the board concluded that prior execution and pace of change were below its expectations. Jamie Miller remained chief financial and operating officer as of the latest quarter. PayPal announced Claire Bramley as successor CFO effective February 3, 2027, along with additional leadership appointments covering consumer financial services and Venmo, payment services and crypto, and AI/business transformation. **S** [P4, P5]

The CEO is the chief operating decision maker and monitors performance using consolidated net income. PayPal reports one segment and states there are no segment-to-consolidated reconciliation items. This limits external visibility into product-level economics. **S** [P1 Note 18; P2 Note 18]

An April 2026 reorganization targets at least $1.5 billion of gross annualized run-rate savings over two to three years, with a significant portion intended for reinvestment. The Q3 workforce action generated $152 million of charges and is associated with approximately $340 million of stated annualized employee-cost savings. These are management targets, not realized net-margin improvements. **S/J** [P2 MD&A and Note 17]

## Regulation, litigation and policy risks

PayPal operates under state money-transmitter licenses across the United States, a Luxembourg credit-institution license for the EEA, a U.K. electronic-money license, a Singapore major-payment-institution license and other local permissions. These licenses allow operation but bring capital, safeguarding, AML, reporting, governance and consumer-protection obligations. **S** [P1 Item 1]

Material current matters include:

- **Proposed PayPal Bank:** the Utah Department of Financial Institutions listed PayPal Bank’s industrial-bank application, received December 15, 2025, as pending on November 17, 2026. Approval could alter funding and regulatory economics, but is not established and is not counted as a current moat. **S/J** [P10]
- **FCA competition investigation:** the FCA is investigating PayPal, Visa and Mastercard for suspected anticompetitive conduct relating to funding and use of PayPal’s digital wallet. The FCA states it has reached no conclusion. **S** [P9]
- **FTC and CFPB:** PayPal has civil investigative demands covering merchant onboarding and unlawful activity, fees and purchase protection, Regulation E, linked-bank-account presentment and PayPal Credit. **S**
- **German Federal Cartel Office:** investigation of merchant terms concerning surcharging and PayPal’s presentation relative to other payment methods. **S**
- **Securities litigation:** consolidated litigation alleges that disclosures understated impediments to branded-checkout growth and the ability to reach prior 2027 targets. Claims and damages remain unresolved. **S**
- **Credit and crypto rules:** formerly exempt European short-term credit products became subject to broader consumer-credit rules in November 2026, while the GENIUS Act creates an evolving U.S. stablecoin framework. **S** [P1, P2]

At September 30, PayPal said accrued legal and regulatory liabilities were not material and direct monetary losses beyond accruals were not considered material based on available information. It could not estimate nonmonetary remedies, and warned that changed business practices or adverse outcomes could nevertheless be material. **S** [P2 Note 13]

## Limitations and evidence disagreements

- PayPal’s two revenue categories are not operating segments. No product-level revenue, operating income, customer-acquisition cost or retention data are disclosed.
- Capitalized software and R&D were not separately disclosed for the 2026 interim period.
- TTM figures combine rounded annual and interim figures and may differ slightly from unrounded company data.
- The current diluted-share estimate applies the latest quarter’s nine-million-share dilution to the October 21 basic count. It is not an official point-in-time fully diluted count.
- Active-account and payment metrics use company-defined internal data. PayPal may remove illegitimate activity without revising earlier periods unless the retrospective effect is considered material.
- The $951 million operating working-capital release includes broad “other” assets and liabilities and should not be assumed to recur.
- Management describes its network, brands, licenses and scale as strengths. Counterevidence includes declining revenue yield, merchant incentives, open-ended contracts, processor concentration, intense competition and only 1% active-account growth.
- The company’s assertion that litigation accruals are not material addresses currently estimable direct monetary exposure, not possible restrictions on products, merchant terms or operating practices.

## Primary sources

**P1.** [PayPal Holdings, Inc., FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm), filed February 3, 2026. Exact locations: Item 1, Business, pp. 4–12; Item 1A, pp. 13–33; Item 7, pp. 34–50; financial statements, pp. 57–63; Notes 1–5, 12, 13, 17 and 18, pp. 64–119. Retrieved November 24, 2026.

**P2.** [PayPal Holdings, Inc., Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm), filed October 27, 2026. Exact locations: cover; balance sheet and statements, pp. 3–10; Notes 2–5, pp. 11–15; Note 12, pp. 36–38; Note 13, pp. 38–41; Notes 15, 17 and 18, pp. 43–47; MD&A, pp. 48–61; Part II Item 1A, pp. 65–70. Retrieved November 24, 2026.

**P3.** [PayPal Holdings, Inc., FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391725000019/pypl-20241231.htm), filed February 4, 2025. Exact locations: Item 1, Research and Development, p. 9; Note 1, property and equipment/capitalized software; Note 17, pp. 117–118. Retrieved November 24, 2026.

**P4.** [PayPal Holdings, Inc., November 20, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1633917/000119312526469335/d196713d8k.htm) and [Exhibit 99.1, Executive Leadership Appointments](https://www.sec.gov/Archives/edgar/data/1633917/000119312526469335/d196713dex991.htm). Exact locations: Item 5.02 and Exhibit 99.1, “Key leadership appointments.” Retrieved November 24, 2026.

**P5.** [PayPal Holdings, Inc., February 3, 2026 Exhibit 99.1, CEO Appointment](https://www.sec.gov/Archives/edgar/data/1633917/000119312526035860/d68718dex991.htm). Exact location: announcement of Enrique Lores and board explanation of the transition. Retrieved November 24, 2026.

**P6.** [Federal Reserve Board, “National Payment Volumes, Top-Line Data (CY 2015–24)”](https://www.federalreserve.gov/paymentsystems/frps_cy2015_24_topline.htm), released July 2026. Exact location: “Key Findings.” Retrieved November 24, 2026.

**P7.** [U.S. Census Bureau, “Quarterly Retail E-Commerce Sales,” Q3 2026](https://www.census.gov/retail/eCommerce.html), released November 19, 2026. Exact location: release summary for adjusted Q3 2026 sales, growth and share. Retrieved November 24, 2026.

**P8.** [European Central Bank, “Payments statistics: second half of 2025”](https://www.ecb.europa.eu/press/stats/paysec/html/ecb.pis2025h2~23986fb4a6.mt.html), released July 22, 2026. Exact locations: highlights and Annex Table 1. Retrieved November 24, 2026.

**P9.** [U.K. Financial Conduct Authority, “Competition Act 1998 investigations”](https://www.fca.org.uk/news/press-releases/competition-act-1998-investigations), May 6, 2026. Exact location: investigation description and notes to editors. Retrieved November 24, 2026.

**P10.** [Utah Department of Financial Institutions, “Application Status”](https://dfi.utah.gov/general-information/application-status/). Exact location: New Charters table, PayPal Bank Industrial Bank, updated November 17, 2026. Retrieved November 24, 2026.

## Required concluding tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Net revenue | $34,295 **D** | $33,172 **S** | $31,797 **S** | $29,771 **S** |
| Transaction revenue | 30,863 **D** | 29,798 **S** | 28,842 **S** | 26,857 **S** |
| Other-value-added-services revenue | 3,432 **D** | 3,374 **S** | 2,955 **S** | 2,914 **S** |
| Operating income | 5,828 **D** | 6,065 **S** | 5,325 **S** | 5,028 **S** |
| Net income | 4,727 **D** | 5,233 **S** | 4,147 **S** | 4,246 **S** |
| Depreciation and amortization | 969 **D** | 963 **S** | 1,032 **S** | 1,072 **S** |
| Capex: gross property and equipment purchases | 794 **D** | 852 **S** | 683 **S** | 623 **S** |
| Operating working-capital investment; negative means release | (951) **D/J** | (254) **D/J** | (573) **D/J** | 126 **D/J** |
| Stock-based compensation | 977 **D** | 1,002 **S** | 1,230 **S** | 1,475 **S** |
| Credit-receivable cash investment: held for sale plus held for investment | 2,507 **D** | 1,818 **D** | 1,681 **D** | (787) **D** |
| Acquisition cash outflow/purchase consideration | 122 **S** | 19 **S** | — **S** | — **S** |
| Capitalized internal software, included in capex | Not separately disclosed | 642 **S** | 509 **S** | 445 **S** |
| R&D expense, included in operating income | Not separately disclosed | ~1,500 **S** | ~1,500 **S** | ~1,600 **S** |
| Operating cash flow | 7,093 **D** | 6,416 **S** | 7,450 **S** | 4,843 **S** |
| CFO less capex | 6,299 **D** | 5,564 **D** | 6,767 **D** | 4,220 **D** |
| Diluted shares: current estimate in TTM column; annual weighted averages otherwise | 839.7m **D** | 968m **S** | 1,039m **S** | 1,107m **S** |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| PayPal consolidated—only reportable segment | Global checkout, processing, wallets, P2P/remittance, credit and payment-adjacent services | $33,172 **S** | $31,797 **S** | $6,065 **S** |
| Transaction-revenue component—not a reportable segment | Merchant/consumer transaction fees, FX, cross-border, instant transfer and crypto fees, net of incentives | 29,798 **S** | 28,842 **S** | Not disclosed |
| Other-value-added-services component—not a reportable segment | Credit interest/fees, partner revenue share, interest on customer-balance assets, gateway, referral and subscription revenue | 3,374 **S** | 2,955 **S** | Not disclosed |
| Unallocated costs/reconciliation | None separately reported; all costs and profit are included in the one consolidated segment and there are no segment reconciliation items | — | — | — |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Global regulatory license and compliance footprint | Whole company | Legal and regulatory position | Permits regulated payment, wallet, remittance, credit and crypto activity across many jurisdictions | State money-transmitter licenses, Luxembourg credit-institution status, U.K./Singapore permissions and accumulated compliance systems are costly and slow to reproduce. This protects permission to operate more than pricing. **J/S** | Loss of licenses; standardized passporting or partner models lower entry cost; regulation materially restricts PayPal products; or large technology/financial rivals replicate the footprint | Structural |
| Stored credentials, merchant acceptance and branded checkout | PayPal/Venmo checkout | Customer captivity | Reduces checkout steps and can improve merchant conversion; stored credentials and purchase protection encourage reuse | Existing consumer accounts plus merchant integration and trust create convenience. Against: customers multi-home, merchant contracts are generally terminable, and transaction yield/incentives show limited pricing captivity. **J/S** | Competing browser, OS, bank or merchant checkouts become equally convenient; PayPal presentment or consumer selection declines; merchants no longer see incremental conversion | Outcome-dependent |
| Venmo P2P network and engagement loop | Venmo | Customer captivity | Supports frequent engagement, account acquisition, instant-transfer revenue and potential merchant monetization | Sender/receiver participation, brand familiarity and social use reinforce adoption. Against: P2P can be free, users can maintain several apps and PayPal discloses no Venmo profitability. **J/S** | Bank-led or competing P2P networks reduce engagement; merchant acceptance or monetization fails to deepen; user growth stalls | Outcome-dependent |
| Two-sided transaction data, protection and fraud/risk capability | Whole company | Scarce resources and know-how | Can lower fraud losses, improve authorization and support buyer/seller protection | Long transaction history across buyers, sellers, senders and receivers is difficult for a new entrant to reproduce quickly. Against: PayPal continues to experience fraud incidents and risk technology can diffuse through AI and specialist vendors. **J/S** | Fraud losses rise materially; regulators/card networks expand protection obligations; data access becomes commoditized; trust is damaged | Outcome-dependent |
| Global scale and local payment integrations | Checkout, processing, remittance | Cost and scale | Spreads platform, compliance, currency, security and network-integration costs across approximately 200 markets and $1.9tn of TTM TPV | Large fixed investment in network connections, local methods, currencies and regulatory operations. Against: two processors represented 56% of 2025 transaction expense, limiting supplier leverage. **J/S** | Global/local payment rails standardize access; third-party processors capture the scale economics; PayPal loses volume density | Structural |
| Merchant APIs, orchestration and workflow integration | Braintree and merchant services | Strategic position | Integration into checkout, payouts, risk and reconciliation can create switching cost and cross-sell opportunities | Technical integration, historical transaction data and operational dependence create friction in changing providers. Against: APIs ease migration, large merchants multi-source and demand lower pricing. **J/S** | Merchant migration costs fall; rival processors offer better authorization, pricing or local coverage; large merchants insource or multi-home away volume | Time-boxed |
| Platform-agnostic intermediary position | Whole company | Strategic position | Allows PayPal to connect consumers, merchants, banks, networks and alternative funding methods without relying on one merchant or device ecosystem | Broad partnerships and acceptance let PayPal intermediate several competing funding sources. Against: it also makes PayPal dependent on card networks, banks, processors, operating systems and cloud providers, including competitors. **J/S** | A dominant ecosystem disintermediates the wallet; network rules or partner terms materially worsen; direct account-to-account rails bypass PayPal | Outcome-dependent |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can PayPal-branded checkout regain monetization relative to TPV? | Nine-month 2026 PayPal-product revenue fell by approximately $230 million despite TPV and transaction growth; incentives and lower FX fees were identified causes. Blended transaction yield continues to decline. **S/D** | Separate branded TPV, revenue, presentment, conversion, consumer selection and transaction-margin disclosures over several quarters |
| Is Braintree growth economically accretive rather than only volume accretive? | Braintree contributed approximately $1.1 billion of nine-month transaction-revenue growth, but large merchants generally carry lower pricing and product-level profit is undisclosed. **S/J** | Braintree TPV, net take rate, direct processing cost, incentives, loss rate and transaction-margin dollars by merchant cohort |
| How much of the $1.5 billion gross savings reaches sustained operating profit? | Management plans significant reinvestment; the program has already produced $241 million of TTM restructuring charges. **S/D** | Quarterly disclosure of gross savings, reinvestment, net savings, headcount, cloud/migration costs and resulting GAAP expense run rates |
| Will transaction-margin yield stabilize? | TTM transaction-expense rate remained near 0.89% and losses improved, but falling transaction revenue per TPV reduced margin yield to 0.822%. **D** | Product/geography mix, incentive and funding-mix disclosure sufficient to separate structural pricing pressure from temporary mix |
| What is sustainable credit capital intensity? | TTM credit-receivable cash investment was $2.507 billion and receivables totaled $9.305 billion at September 30. PayPal relies on loan-sale arrangements and partner banks. **D/S** | Receivable-sale commitments, normalized origination/sale timing, product-level charge-offs, funding costs and target retained credit balances |
| Will PayPal Bank be approved, and what economics would it change? | Utah listed the industrial-bank application as pending as of November 17, 2026. **S** | Utah and FDIC final decisions plus PayPal’s capitalization, deposit-funding, affiliate-transaction and business plans |
| How profitable is Venmo beyond engagement? | Venmo contributed approximately $230 million of nine-month 2026 transaction-revenue growth and is described as an engagement/acquisition channel, but revenue and profit are not separately disclosed. **S** | Venmo TPV, merchant-payment volume, instant-transfer revenue, card economics, active users, retention and contribution margin |
| Will regulatory cases change merchant terms or wallet economics? | FCA, German, FTC and CFPB investigations remain open; accrued direct monetary exposure was not material, but nonmonetary remedies cannot be estimated. **S** | Final regulator decisions, settlements and any mandated changes to merchant parity, wallet funding, fees, onboarding or consumer-protection practices |
| Does management’s new three-year operating model improve execution? | The board changed the CEO after judging prior execution too slow, and further leadership appointments were announced in November 2026. The detailed three-year strategy has not yet been fully disclosed. **S** | Quantified strategy, accountable product KPIs, stable leadership and several quarters of results against those KPIs |