# PayPal Holdings, Inc. — Research Stage

All dollar figures are USD millions unless stated otherwise. “Fact” means directly reported; “derived” means calculated from disclosed inputs; “judgment” means an analytical classification or assumption. All linked sources were last retrieved November 15, 2026, at approximately 09:40 CST. Calculations were performed with decimal arithmetic and are reproducible in [01-research-calculations.ps1](C:/Users/Dylan/projects/company-reports/PYPL/PYPL-20261115T151639Z-2338/workings/01-research-calculations.ps1).

No market quote, price target, consensus estimate, analyst rating, desired result or reverse DCF entered this research.

## Valuation date and security

- **Valuation date:** November 15, 2026, read from the shell as `2026-11-15T09:39:51-06:00`.
- **Issuer:** PayPal Holdings, Inc.
- **Security:** Common stock, $0.0001 par value, ticker **PYPL**, listed on the Nasdaq Global Select Market.
- **Share class:** The October 21, 2026 cover-page count is the only issued class of common or voting stock. There is no dual-class voting control. [PayPal, Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).
- **Valuation share count:** 830.658298 million shares outstanding on October 21 plus the latest quarter’s 9 million treasury-stock-method incremental shares = **839.658298 million diluted shares** (derived judgment). The 14 million anti-dilutive awards are excluded. This is better aligned with the valuation date than the nine-month weighted-average count. [Q3 2026 Form 10-Q, cover and Note 3, “Net Income per Share,” filing p. 13](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

## Evidence base

The five latest annual filings and latest interim filing were read, including their financial statements and footnotes:

- [PayPal, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm): Part I business and risk factors; Part II Item 8, Consolidated Statements of Income, Balance Sheets and Cash Flows; Notes 1–2 and 7–18; Schedule II.
- [PayPal, 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391725000019/pypl-20241231.htm): Part II Item 8 financial statements, restructuring, taxes, SBC and Schedule II.
- [PayPal, 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391724000024/pypl-20231231.htm): Part II Item 8 financial statements, Happy Returns divestiture, restructuring and Schedule II.
- [PayPal, 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391723000033/pypl-20221231.htm): Part II Item 8 financial statements, IP transfer tax item, restructuring and Schedule II.
- [PayPal, 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391722000027/pypl-20211231.htm): Part II Item 8 financial statements, acquisitions, restructuring and Schedule II.
- [PayPal, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm): condensed statements pp. 4–8; Notes 3, 7, 12, 13 and segment information; MD&A pp. 52–61.
- [PayPal, Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm): guidance pp. 1–3 and financial tables.
- [PayPal, 2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1633917/000119312526145721/d59508ddef14a.htm): governance, incentives and related-person transactions, especially pp. 42–43 and compensation discussion.
- [PayPal, amended 2026 proxy ownership disclosure](https://www.sec.gov/Archives/edgar/data/1633917/000119312526151613/d275331ddefa14a.htm): beneficial-ownership table.
- [PayPal, CEO appointment announcement](https://www.sec.gov/Archives/edgar/data/1633917/000119312526035860/d68718dex991.htm) and [September 2026 operating reorganization announcement](https://www.sec.gov/Archives/edgar/data/1633917/000119312526197533/d128781dex991.htm).
- [PayPal, Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000082/pypl-20260630.htm), MD&A p. 51, for the restructuring-savings program.
- SEC correspondence: [May comment letter](https://www.sec.gov/Archives/edgar/data/1633917/000000000025004741/filename1.pdf), [June comment letter](https://www.sec.gov/Archives/edgar/data/1633917/000000000025006142/filename1.pdf), [July comment letter](https://www.sec.gov/Archives/edgar/data/1633917/000000000025007253/filename1.pdf), and [PayPal response](https://www.sec.gov/Archives/edgar/data/1633917/000163391725000151/filename1.htm), concerning revenue disaggregation and the relationship between TPV and revenue.

## Baseline financial inputs

### Trailing twelve months

TTM is FY2025 plus nine months ended September 30, 2026 less the comparable nine months of 2025. Revenue and net income come from the income statements; D&A and capex come from cash-flow statements; working capital uses the method described below.

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM | Status |
|---|---:|---:|---:|---:|---|
| Revenue | 33,172 | 25,619 | 24,496 | **34,295** | Derived |
| Net income attributable to common/consolidated net income | 5,233 | 3,290 | 3,796 | **4,727** | Derived |
| Depreciation and amortization | 963 | 735 | 729 | **969** | Derived |
| Capital expenditures—property and equipment | 852 | 600 | 658 | **794** | Derived |
| Working-capital investment | (256) | (177) | 408 | **(841)** | Derived; negative is a cash release |

Sources: [2025 Form 10-K, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm); [Q3 2026 Form 10-Q, condensed statements pp. 4–8 and transaction-loss allowance Note 13](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

### Working-capital correction

A material methodological correction is necessary. The cash-flow statement’s gross “transaction loss allowance for cash losses” line cannot simply be included as working-capital investment: transaction-loss expense has already reduced net income, so subtracting the gross cash-loss line would double-count the loss.

The bridge instead uses:

1. The cash effects of accounts receivable, other operating assets, accounts payable and other operating liabilities; and
2. The **change in the transaction-loss allowance**, representing realized losses relative to the provision already included in net income.

| Period | Core cash effect | Core investment | Allowance investment | Total WC investment |
|---|---:|---:|---:|---:|
| 2021 | (467) | 467 | 59 | **526** |
| 2022 | 776 | (776) | 77 | **(699)** |
| 2023 | (126) | 126 | (4) | **122** |
| 2024 | 573 | (573) | (60) | **(633)** |
| 2025 | 254 | (254) | (2) | **(256)** |
| 9M 2026 | 212 | (212) | 35 | **(177)** |
| 9M 2025 | (485) | 485 | (77) | **408** |

For example, the nine-month 2026 allowance began at $344 million, received a $927 million provision and incurred $962 million of net realized losses, ending at $309 million; realized losses therefore exceeded the already-expensed provision by $35 million. The comparable 2025 allowance increased by $77 million, a cash/expense timing benefit. TTM working-capital investment is consequently **$(841) million**, a cash release.

### Five-year history

| Year | Revenue | Operating income | Net income | D&A | Capex | WC investment | SBC expense |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 25,371 | 4,262 | 4,169 | 1,265 | 908 | 526 | 1,421 |
| 2022 | 27,518 | 3,837 | 2,419 | 1,317 | 706 | (699) | 1,315 |
| 2023 | 29,771 | 5,028 | 4,246 | 1,072 | 623 | 122 | 1,530 |
| 2024 | 31,797 | 5,325 | 4,147 | 1,032 | 683 | (633) | 1,293 |
| 2025 | 33,172 | 6,065 | 5,233 | 963 | 852 | (256) | 1,084 |

| Year | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 16.799% | 16.432% | 4.986% | 3.579% | 2.073% | 5.601% |
| 2022 | 13.944% | 8.791% | 4.786% | 2.566% | (2.540)% | 4.779% |
| 2023 | 16.889% | 14.262% | 3.601% | 2.093% | 0.410% | 5.139% |
| 2024 | 16.747% | 13.042% | 3.246% | 2.148% | (1.991)% | 4.066% |
| 2025 | 18.283% | 15.775% | 2.903% | 2.568% | (0.772)% | 3.268% |

These are derived from the five annual filings’ income and cash-flow statements and Schedule II allowance tables. The pattern shows declining D&A and SBC ratios, modest capex intensity, and volatile working-capital timing. It does not by itself establish a lasting margin or cost advantage.

### Current company guidance

The October 2026 release reaffirmed FY2026 GAAP EPS of approximately **$5.07**, raised non-GAAP EPS guidance to approximately **$5.60** from approximately $5.38, and guided Q4 to approximately $1.37 GAAP and $1.43 non-GAAP EPS. Estimated full-year non-GAAP adjustments were approximately $570 million. This is company guidance, not an independent forecast assumption. [PayPal, Q3 2026 earnings release, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm).

Q3 revenue was $8.584 billion, up 2%; transaction-margin dollars were $3.950 billion, up 2%; transaction-margin dollars excluding interest on customer balances were $3.661 billion, up 3%; and GAAP operating margin fell 173 basis points to 16.3%. These figures show that volume growth is not translating mechanically into operating leverage.

## One-offs and normalization items

“Restructuring and other” is a stated operating-expense line. Strategic-investment gains and losses are in other income/expense. HFS loan-sale losses arise from credit funding and sales; their recurrence means they should not automatically be treated as economically irrelevant merely because PayPal excludes them from some non-GAAP measures.

| Period | Item | Amount | Financial-statement location | Status/normalization issue |
|---|---|---:|---|---|
| 2021 | Workforce actions | 27 | Restructuring and other | Fact; non-recurring plan |
| 2021 | Lease impairments | 26 | Restructuring and other | Fact |
| 2021 | Other/residual | 9 | Restructuring and other | Derived |
| 2022 | Workforce actions | 121 | Restructuring and other | Fact |
| 2022 | Lease impairments | 81 | Restructuring and other | Fact |
| 2022 | Other/residual | 5 | Restructuring and other | Derived |
| 2022 | Intra-group IP transfer tax charge | ~337 | Income-tax expense | Derived as 10% of $3.366bn pretax income; discrete |
| 2022 | Strategic-investment loss | 304 | Other income/expense | Fact; fair-value volatility |
| 2023 | Workforce actions | 122 | Restructuring and other | Fact |
| 2023 | Lease impairments | 61 | Restructuring and other | Fact |
| 2023 | HFS loan losses | 74 | Restructuring and other | Fact; credit/funding economics |
| 2023 | Happy Returns divestiture gain | (339) | Restructuring and other | Fact; one-time gain |
| 2023 | Property gain/loss and rounding | ~1 net | Restructuring and other | Derived |
| 2023 | Strategic-investment gain | (201) | Other income/expense | Fact |
| 2024 | Workforce restructuring | 307 | Restructuring and other | Fact; includes $100 SBC |
| 2024 | HFS loan losses | 129 | Restructuring and other | Fact |
| 2024 | Other/residual | 2 | Restructuring and other | Derived |
| 2024 | Strategic-investment loss | 285 | Other income/expense | Fact |
| 2025 | Q1 and Q2 restructuring plans | 138 | Restructuring and other | Fact |
| 2025 | HFS loan losses | 193 | Restructuring and other | Fact |
| 2025 | Strategic-investment gain | (162) | Other income/expense | Fact |
| 2025 | Legal-entity restructuring tax benefit | 219 net | Income-tax expense | Derived: $518m gross less $299m offset |
| TTM | Restructuring actions | **241** | Restructuring and other | Derived |
| TTM | HFS loan losses | **277** | Restructuring and other | Derived |
| TTM | Residual | **4** | Restructuring and other | Derived |
| TTM | Total restructuring and other | **522** | Operating expense | Derived/reconciles |
| TTM | Strategic-investment loss | **88** | Other income/expense | Derived |

Sources: annual filings’ restructuring, investments and tax notes; [Q3 2026 Form 10-Q, restructuring and commitments notes](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

Adding back the entire TTM $522 million “restructuring and other” line would raise the derived operating margin from **16.994% to 18.516%**, but this is not a full normalized margin: recurring execution costs, reinvestment promised alongside savings, strategic-investment volatility, credit losses and the 2025 tax benefit remain.

## Owner-cash bridge boundary

Under the required definition, the presently available TTM inputs are:

| Owner-cash component | TTM |
|---|---:|
| Net income attributable to common | 4,727 |
| Plus D&A | 969 |
| Less capex | (794) |
| Less working-capital investment; investment is negative | +841 |
| Plus net borrowing | 2,023 |
| Mechanical subtotal before other reinvestment | **7,766** |

This is **not owner cash flow**. Two unresolved items prevent a defensible normalized amount:

- Net income still contains the one-offs above.
- PayPal originated and funded credit assets while also selling and collecting loans. The gross TTM cash-timing measure—HFI originations less repayments/sales plus HFS originations less sale proceeds—is **$2.507 billion**. It is not a clean “other reinvestment” deduction because net income already includes credit-loss provisions and HFS sale losses, while HFS proceeds and originations can cross reporting periods.

Later modeling should calculate normalized net growth in credit assets by vintage and disposition, not mechanically deduct $2.507 billion. SBC remains an expense and is **not** added back.

## Segment reporting

PayPal has one reportable segment. The CEO/CODM evaluates it using consolidated net income, so net income—not operating income—is the reported segment profit measure. There are no separately reported segment-level or unallocated-cost reconciliations. [2025 Form 10-K, “Segment Information,” filing pp. 118–119](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm).

In April–September 2026, management reorganized operations into Checkout Solutions & PayPal, Consumer Financial Services & Venmo, and Payment Services & Crypto, but those management groups had not become separate reportable segments in the latest filing. [PayPal September 2026 reorganization announcement](https://www.sec.gov/Archives/edgar/data/1633917/000119312526197533/d128781dex991.htm).

## Balance sheet and excess assets

### Liquidity and operating assets

At September 30, 2026:

- Proprietary cash and short- and long-term investments available for general corporate purposes were **$13.337 billion** (fact).
- Strategic investments were **$1.728 billion** (fact), including illiquid private investments and therefore not cash-equivalent.
- Customer assets of **$38.424 billion** and the related **$40.924 billion** funds-payable/customer-account liability are operating and safeguarding balances, not excess corporate assets.
- Loans held for investment and sale totaled approximately **$9.305 billion** and are operating credit assets.
- Approximately 53% of proprietary liquidity was held by foreign subsidiaries. Repatriation generally is not expected to incur significant U.S. federal income tax, but state and foreign taxes can apply.

A **$5.0 billion minimum operating-liquidity balance** is a judgment, supported by PayPal’s historical year-end cash floor—$5.197 billion in 2021—its current quarterly transaction-expense scale, credit funding, regulatory capital and operational-risk requirements. It is not company guidance.

This gives:

| Excess-asset bridge | Amount |
|---|---:|
| September proprietary liquidity | 13,337 |
| Less minimum operating liquidity judgment | (5,000) |
| September liquid excess | **8,337** |
| Strategic investments, separately valued | 1,728 |

The $1.250 billion 2.65% note was contractually due October 1, 2026. No subsequent filing located by the valuation date independently confirms settlement. Assuming repayment at par from proprietary liquidity:

- Pro forma proprietary liquidity: **$12.087 billion**
- Pro forma liquid excess: **$7.087 billion**
- Pro forma strategic investments: **$1.728 billion**
- Total potential excess assets: **$8.815 billion**

This is a pro forma judgment. If the note was refinanced rather than repaid, both debt and liquidity would be $1.250 billion higher; net debt would be essentially unchanged. A 10% adverse revaluation of strategic investments would reduce value by approximately $173 million.

### Debt and maturities

At September 30, 2026, book debt was **$13.472 billion** and principal debt including $200 million of commercial paper was **$13.553 billion**. Contractual principal maturities were:

| Maturity | Principal |
|---|---:|
| Remaining 2026 | 1,250 |
| 2027 | 1,083 |
| 2028 | 1,797 |
| 2029 | 1,512 |
| 2030 | 1,011 |
| Thereafter | 6,700 |
| Long-term notes including current portion | **13,353** |
| Commercial paper, maximum 397-day maturity | **200** |

Source: [Q3 2026 Form 10-Q, Note 12, “Debt,” filing pp. 36–38](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

## Company investigation

### Business model

PayPal operates a two-sided payments and financial-services platform.

Consumers use PayPal and Venmo wallets, branded checkout, P2P transfers, Xoom, debit and credit products, Pay Later/BNPL and cryptocurrency services. Merchants use branded PayPal/Venmo checkout, Braintree enterprise processing, small-business/POS products, fraud and risk tools, payouts, orchestration and merchant loans.

Revenue has two principal categories:

- **Transaction revenue:** fixed and percentage-based payment fees, foreign-exchange and cross-border fees, instant-transfer fees, contractual merchant and partner compensation, and cryptocurrency transaction revenue.
- **Other value-added services:** interest and fees on loans, interest on assets underlying customer balances, partnership and referral fees, subscription and gateway revenue and other services.

Most payment contracts are transaction-level performance obligations. Merchant arrangements are generally open-ended or automatically renewed and can ordinarily be terminated after notice without a material penalty. Large customers receive negotiated and volume-tiered prices. This structure makes volume and product mix important but also gives merchants meaningful bargaining and switching power. [2025 Form 10-K, Notes 1–2, filing pp. 68–76](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm).

Current standard U.S. prices illustrate rather than determine realized economics: PayPal/Venmo checkout is listed at 3.49% plus $0.49, ordinary card acceptance at 2.99% plus $0.49, advanced card acceptance at 2.89% plus $0.29, Pay Later at 4.99% plus $0.49, and ACH at 0.8% capped at $5; enterprise rates are negotiated. [PayPal, “Merchant Fees,” last updated November 4, 2026, domestic payments tables](https://www.paypal.com/us/business/paypal-business-fees).

The primary owner-cash drivers are:

- TPV and payment-transaction growth;
- branded versus unbranded/Braintree and domestic versus cross-border mix;
- merchant pricing, incentives and co-marketing;
- funding mix among cards, debit, banks and PayPal balances;
- fraud, transaction and credit-loss rates;
- interest rates and average customer balances;
- technology, customer-service and regulatory costs;
- credit-asset growth and sale/collection timing;
- SBC, restructuring, capex and capital allocation.

### Revenue quality and product mix

For 9M 2026, management attributed approximately **$1.1 billion** of transaction-revenue growth to Braintree and approximately **$230 million** to Venmo, offset by an approximately **$230 million decline in PayPal-product revenue**. Transaction revenue lagged TPV partly because of product mix, merchant incentives and lower FX revenue. [Q3 2026 Form 10-Q, MD&A, “Net revenue analysis,” filing p. 52](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

This is the clearest current tension: enterprise processing and Venmo are growing, but the higher-value branded PayPal franchise is not demonstrably growing. Because product-level TPV, contribution margin and customer retention are not reported, consolidated growth cannot reveal whether lower-yield processing volume is substituting for branded checkout economics.

The SEC’s 2025 correspondence asked for clearer revenue disaggregation and discussion of why TPV and transaction revenue diverge. PayPal responded that it manages and reports one segment and does not prepare the requested product-level information for external reporting. This is a transparency limitation, not an identified accounting restatement.

### Unit economics

TTM operating scale:

| Metric | TTM value | Status |
|---|---:|---|
| TPV | $1.913 trillion | Derived |
| Payment transactions | 26.774 billion | Derived |
| Endpoint active accounts | 440 million | Fact |
| Transactions per active account, company metric | 60.8 | Fact |
| Average payment size | $71.44 | Derived |
| Total revenue/TPV | 1.793% | Derived |
| Transaction revenue/TPV | 1.614% | Derived |
| Transaction expense/TPV | 0.891% | Derived |
| Transaction and credit losses/TPV | 0.081% | Derived |
| Revenue per transaction | $1.281 | Derived |
| Transaction revenue per transaction | $1.153 | Derived |
| Transaction expense per transaction | $0.637 | Derived |
| Transaction and credit loss per transaction | $0.058 | Derived |
| Payment spread before support and corporate overhead | $12.262bn; 0.641% of TPV; $0.458/transaction | Derived |
| GAAP operating margin | 16.994% | Derived |
| D&A/revenue | 2.825% | Derived |
| Capex/revenue | 2.315% | Derived |

“Payment spread” here is transaction revenue less transaction expense and transaction/credit losses. It is not a company-defined profit measure and excludes customer service, technology, sales, G&A and restructuring.

TPV per endpoint active account is approximately $4,347, but this combines a twelve-month flow with an endpoint count and should not be treated as cohort revenue or customer lifetime value.

Product-level contribution margins, customer-acquisition cost, retention, branded-checkout conversion, Braintree client profitability, and capital employed by product are not disclosed. Consequently, product ROIC cannot be established. At the consolidated level the processing platform is capex-light, but credit assets, regulatory liquidity and customer-protection obligations require material financial capital.

### Industry and competitors

The industry has overlapping layers:

1. Bank accounts, card networks and alternative rails;
2. Acquirers/processors and gateways;
3. Payment service providers and orchestration;
4. Wallets and branded checkout;
5. P2P, BNPL, lending and merchant/consumer financial services.

PayPal sits between consumers and merchants but depends on upstream banks, processors and Visa/Mastercard rules. Its partners can simultaneously be suppliers, distribution partners and competitors. Merchants and consumers can multi-home.

Comparable market shares cannot be established responsibly. PayPal does not disclose product-level TPV; competitors use different definitions; and card acquiring, wallets, P2P and BNPL overlap. Scale indicators—not market shares—include:

- PayPal TTM TPV of **$1.913 trillion** and 440 million endpoint active accounts.
- Stripe reported **$1.9 trillion** of 2025 business volume, up 34%, and more than five million businesses, but did not publish comparable revenue or audited product profitability. [Stripe, “2025 annual letter” release, operating-volume section](https://stripe.com/newsroom/news/stripe-2025-update).
- Adyen reported €1.3943 trillion of 2025 processed volume, €2.3642 billion net revenue and €1.2457 billion EBITDA, a 53% EBITDA margin. Its net-revenue accounting is not comparable with PayPal’s gross transaction revenue. [Adyen, “H2 2025 Financial Results,” full-year metrics](https://www.adyen.com/press-and-media/adyen-publishes-h2-2025-financial-results-3pgu2).
- Block reported 2025 gross profit of approximately $10.4 billion, including about $6.3 billion for Cash App and $3.9 billion for Square. [Block, 2025 Form 10-K, MD&A gross-profit table](https://www.sec.gov/Archives/edgar/data/1512673/000162828026012254/xyz-20251231.htm).
- Zelle reported more than $1.2 trillion and 4.2 billion transactions in 2025 across 100 million monthly bank and credit-union accounts. Its operator does not disclose comparable profitability. [Early Warning, “Zelle Posts 20% Growth,” 2025 metrics](https://www.earlywarning.com/press-release/zelle-posts-20-growth-12-trillion-sent-far-outpacing-consumer-spending-and-cementing).

Other material rivals or substitutes include Apple Pay, Google Pay, Shop Pay, banks and cards for checkout; Visa, Mastercard and bank/A2A rails upstream; Stripe, Adyen, Worldpay and merchant acquirers for processing; Cash App and Zelle for P2P; and Affirm, Klarna and issuer installment products for BNPL.

Entry at global regulated scale is expensive, but the presence and growth of these competitors rejects an industry-wide claim that PayPal enjoys efficient-scale protection.

### Customers, suppliers and bargaining power

- No single customer accounted for more than 10% of 2025 net revenue.
- U.S. revenue was $18.868 billion of $33.172 billion, or **56.88%** (derived); no other country exceeded 10%.
- One customer and one partner financial institution represented approximately 12% and 23% of year-end net accounts receivable. The same partner represented approximately 18% of other assets through a note/contract asset.
- Two processors represented approximately 56% of 2025 transaction expense, versus 48% in 2024; one processor represented approximately 60% in 2023.

These concentrations show limited end-customer revenue concentration but meaningful infrastructure and financial-partner concentration. Large merchants can negotiate volume pricing and incentives, while processors, networks and funding institutions can exert supplier power. Card-funded transactions cost more than debit-funded transactions; bank and PayPal-balance funding is generally cheaper.

Sources: [2025 Form 10-K, Note 1, concentration and revenue-disaggregation tables, pp. 71–72](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm).

### Management, incentives and capital allocation

Enrique Lores became President and CEO on March 1, 2026, replacing Alex Chriss. The board said that the pace of change and execution under the prior leadership did not meet expectations. Jamie Miller serves as CFO and COO. [PayPal CEO appointment announcement](https://www.sec.gov/Archives/edgar/data/1633917/000119312526035860/d68718dex991.htm).

Lores’s disclosed package includes a $1.45 million base salary, 200% target annual incentive, 2026 RSUs and performance awards of $16.5 million each, a $20 million make-whole award and a $25 million stock-price performance award. Ongoing performance awards use revenue growth, non-GAAP EPS and relative total shareholder return. These metrics encourage growth and earnings, but owner cash, product mix and returns on incremental capital are not direct performance measures. [2026 proxy, “CEO compensation arrangements” and performance-award discussion](https://www.sec.gov/Archives/edgar/data/1633917/000119312526145721/d59508ddef14a.htm).

Capital allocation:

- Gross common-stock repurchases totaled **$24.673 billion** in 2021–2025.
- Reported average repurchase prices were approximately $219.75, $103.47, $67.72, $65.55 and $69.94 in those years.
- PayPal repurchased another $4.553 billion/94 million shares in 9M 2026, averaging approximately $47.78, with $9.4 billion remaining authorized.
- A $0.14 quarterly dividend began in late 2025; cash dividends totaled approximately $376 million in 9M 2026.
- PayPal spent approximately $3.1 billion on five 2021 acquisitions, including $2.7 billion for Paidy. Paidy’s standalone results and return on invested capital are not disclosed.
- Happy Returns was subsequently sold for $466 million, generating a $339 million net gain.
- Goodwill remained approximately $10.968 billion at September 2026.

The shrinking share count is factual, but the wide repurchase-price dispersion and absence of disclosed intrinsic-value or return hurdles prevent a conclusion that buybacks created value. Likewise, the return on Paidy cannot be measured from public product-level results.

Management estimates that the broader operating program can produce at least $1.5 billion of gross annualized run-rate savings over two to three years, with significant reinvestment. Separate disclosed programs include approximately $340 million of annual employee-cost savings and $310 million from cloud actions, with implementation extending into 2028. These are management estimates, not net savings or forecast assumptions. [Q2 2026 Form 10-Q, MD&A p. 51](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000082/pypl-20260630.htm); [Q3 2026 Form 10-Q, restructuring note](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

### Governance and ownership

- One common share carries one vote; no founder or dual-class control exists.
- BlackRock reported 71.769 million shares, or 8.1%, as of June 30, 2026. [BlackRock Schedule 13G/A, cover and Item 4](https://www.sec.gov/Archives/edgar/data/1633917/000201238326002851/primary_doc.xml).
- Vanguard Capital Management reported approximately 64.4 million shares, or 6.99%, as of March 31, 2026. [Vanguard Capital Management Schedule 13G filing index and ownership filing](https://www.sec.gov/Archives/edgar/data/1633917/000210011926000879/0002100119-26-000879-index.htm).
- Directors and executive officers as a group held 704,989 shares, less than 1%, after PayPal amended the original proxy ownership table. [Amended 2026 proxy ownership disclosure](https://www.sec.gov/Archives/edgar/data/1633917/000119312526151613/d275331ddefa14a.htm).
- PayPal’s policy requires review of related-person transactions over the applicable disclosure threshold. The proxy reported no transactions since the start of FY2025 in which a reportable transaction escaped required review or the policy was not followed; this is not the same as saying no related-party dealings existed. [2026 proxy, “Related Person Transactions,” pp. 42–43](https://www.sec.gov/Archives/edgar/data/1633917/000119312526145721/d59508ddef14a.htm).
- PwC has audited PayPal since 2000 and issued an unmodified 2025 opinion on the statements and internal controls. The principal critical audit matter was the consumer-loan allowance, approximately $369 million. No material weakness was reported. [2025 Form 10-K, auditor report, pp. 55–58](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm).

The SEC correspondence identifies disclosure granularity as a weakness for external analysis, not an auditor qualification or demonstrated misstatement.

### Litigation and regulation

PayPal is regulated as a money transmitter in U.S. states, holds a New York virtual-currency licence, operates a Luxembourg credit institution and UK electronic-money institution, and is subject to lending, consumer-credit, privacy, AML, sanctions and payments rules.

Material developments include:

- The revised EU Consumer Credit Directive becomes effective in November 2026 and brings more BNPL products into primary consumer-credit regulation.
- The U.S. GENIUS Act established a federal stablecoin framework in July 2025, relevant to PYUSD.
- PayPal filed applications in December 2025 for a Utah industrial bank and FDIC insurance; no approval was disclosed in the latest filing.
- A Luxembourg regulator permits PayPal to designate up to $2.5 billion of eligible European customer-balance assets for credit funding. The amount remains regulated operating funding, not unrestricted excess cash.
- FTC civil investigative demands concern merchant aggregators, scheme/onboarding practices, fees and purchase protection.
- Germany’s Federal Cartel Office is investigating parity and no-surcharge terms.
- CFPB matters concern Regulation E presentment and PayPal Credit/backup-payment practices.
- The UK FCA is investigating Visa/Mastercard provisions affecting wallet funding and use.
- Securities litigation concerning branded-checkout disclosures remains pending; a separate NNA action was dismissed with prejudice in March 2026 and appealed in April.
- An August 2025 coding incident disrupted German service and enabled fraudulent activity, illustrating operational risk rather than a quantified recurring loss rate.
- An IRS Revenue Agent report relating to 2015–2018 was received in September 2026 and is being contested.

PayPal says accrued probable and estimable litigation amounts are not material and that reasonably possible incremental direct monetary exposure is not material except as separately disclosed. Non-monetary remedies cannot be estimated and could require changes in business practice. That makes regulatory restrictions potentially more important than the currently accrued cash amounts. [Q3 2026 Form 10-Q, Note 13, “Commitments and Contingencies,” pp. 38–43](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm); [2025 Form 10-K, regulation and risk factors pp. 9–22](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm).

### Outside views and contrary evidence

Outside material was used only to identify issues, not to select assumptions or probabilities.

- PayPal’s [Trustpilot profile](https://www.trustpilot.com/review/www.paypal.com) showed approximately 1.5/5 from roughly 42,000 reviews, with frequent complaints about account restrictions, disputes and customer support. Trustpilot notes that PayPal has not invited reviews; the sample is self-selected and does not establish incidence or causation.
- A [July 2026 Reddit merchant post](https://www.reddit.com/r/paypal/comments/1v0uq33/help_paypal_just_locked_20k_from_our_small/) alleged that approximately $20,000 was held and later released after a CFPB complaint. It is one unverifiable anecdote, useful only as a lead on merchant-funds availability.
- A recent [Glassdoor employee review](https://www.glassdoor.com/Reviews/Employee-Review-PayPal-E9848-RVW105645771.htm) alleged C-suite turbulence, repeated restructuring and bureaucracy. It is self-selected and unverified. Primary filings independently confirm CEO turnover and repeated workforce/reorganization programs, but not the review’s broader cultural claims.

These sources reinforce the need to test trust, customer-service quality and execution stability. They do not measure churn, conversion or competitive advantage.

## Required concluding tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 33,172 | 25,619 | 24,496 | **34,295** |
| Net income attributable to common | 5,233 | 3,290 | 3,796 | **4,727** |
| Depreciation and amortization | 963 | 735 | 729 | **969** |
| Capital expenditures | 852 | 600 | 658 | **794** |
| Working-capital investment | (256) | (177) | 408 | **(841)** |

Negative working-capital investment is a cash release. Sources: 2025 Form 10-K and Q3 2026 Form 10-Q financial statements, cash-flow statements and allowance notes. All TTM values are derived as FY2025 + 9M2026 − 9M2025.

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| PayPal Holdings, Inc.—one reportable segment | 33,172 | 31,797 | **5,233 CODM segment profit measure: consolidated net income** | **4,147 CODM segment profit measure: consolidated net income** |
| Unallocated costs | None separately reported | None separately reported | None; included in consolidated net income | None; included in consolidated net income |

Source: 2025 Form 10-K, “Segment Information,” pp. 118–119. PayPal does not report segment operating income; substituting operating income for the CODM’s disclosed measure would misstate the filing.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Two-sided branded payments network | Whole company | Network effects | Retained consumer demand and merchant willingness to offer PayPal/Venmo; potentially higher checkout selection and conversion | Each additional credentialed consumer/P2P participant raises merchant acceptance value, while acceptance raises consumer utility; the interaction history and reach are already installed | Ends if multihoming, device wallets, open banking/card rails or declining branded selection make incremental PayPal users or acceptance immaterial | **Structural**, but attacked by substitution and merchant/consumer multihoming |
| PayPal/Venmo consumer trust and brand | Whole company | Brand, trust and reputation | Consumer preference and merchant willingness to pay for recognizable checkout and protection; standard branded-checkout pricing is above advanced card pricing, though the isolated brand premium is not measurable | Accumulated recognition, buyer/seller protection expectations and transaction history are costly to reproduce quickly | Ends if service failures, holds, security events or competing wallets provide equivalent trust and convenience | **Structural**, with current erosion evidence from PayPal-product revenue decline and unverified service complaints |
| Proprietary two-sided transaction and repayment data | Whole company | Proprietary data and evidence base | Lower fraud/credit loss and better authorization/risk decisions | PayPal possesses buyer, seller, sender, recipient, device, dispute and repayment histories unavailable in identical form to a new entrant | Ends if privacy/data-portability rules restrict use, fraud changes faster than models adapt, or scaled rivals match authorization and loss performance | **Structural**, subject to technology change, regulation and rival scale |
| Existing global regulatory licences and compliance estate | Whole company | Regulatory and reimbursement standing | Legal access to money movement, e-money, lending and crypto services without starting each approval process anew | Issued state money-transmitter licences, NY virtual-currency licence, Luxembourg credit-institution status, UK e-money status and local lending permissions require time, capital and compliance systems | Ends upon revocation, rule change, withdrawal from a market or rivals obtaining equivalent standing | **Time-boxed to an event**, not a permanent exclusion of established rivals |
| Customer-balance funding and regulated float | Whole company | Structural funding advantage | Interest income on assets underlying balances and limited low-cost funding of credit assets | Installed customer balances, safeguarding infrastructure and Luxembourg permission to designate up to $2.5bn of eligible balance assets for credit funding | Ends or weakens if balances migrate, regulation requires interest/tighter segregation, the designation is withdrawn or market rates fall | **Structural**, but benefit is rate-, balance- and regulation-sensitive |

The “structural” label means the current barrier has no known contractual expiry and can still operate beyond year 10; it does not guarantee a terminal excess return. The principal erosion evidence is the 9M 2026 decline in PayPal-product revenue, open-ended merchant contracts, strong scaled competitors, multi-homing, privacy regulation and rate sensitivity.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 440 million active accounts, $1.9tn TPV, transaction count or historical market presence | Result mistaken for cause; scale alone does not prevent switching | Operating drivers and evidence for or against the underlying network/data mechanisms |
| Consolidated revenue growth, margin or retention claims | Result mistaken for cause; product-level mix and retention are not disclosed | Forecast starting point and open-question risk |
| Fast, secure checkout, BNPL convenience or product quality | Product merit that rivals can imitate unless protected by another barrier | Competitive execution and future operating performance |
| Digital-payments and e-commerce growth | Market opportunity; attracts entry | Industry demand, not terminal return |
| Fastlane, agentic commerce, PYUSD expansion, PayPal World and the proposed PayPal Bank | Contingent or unproven; adoption, approval and economics are not established | Future execution and regulatory questions |
| $1.5bn restructuring-savings target, AI use, engineering expertise and reorganization | Capability claim; gross savings and reinvestment are not yet evidenced as an unmatched result | Cost assumptions and execution risk |
| Braintree volume scale | Result mistaken for cause; current growth has not demonstrated an unmatchable unit-cost advantage and transaction-expense rates face mix pressure | Revenue mix, contribution margin and supplier-power questions |
| Global product breadth, recurring transaction activity and liquidity | Cushion or diversification; buys time but does not prevent customer switching | Funding and downside resilience |
| Card-network, bank, processor and technology partnerships | Support rivals can also obtain; several partners are also competitors | Supplier concentration and operating risk |
| First-mover history | Head start; not durable without network, brand, data or legal protection | Only evidence for the separately classified barriers |
| Patents, applications, trademarks and domain names as a group | No material issued exclusivity periods, claim scope or demonstrated exclusion of payment rivals was disclosed | Trademarks support brand; other IP claims enter nowhere until specific protection and expiry are established |
| Cash balance, buybacks and dividend | Capital-allocation capacity, not competitive exclusion | Balance-sheet value and management record |
| Recent competitor difficulties or payment outages | Rival weakness is temporary and does not create a PayPal barrier | Near-term competitive conditions only |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Is branded PayPal checkout stabilizing or losing economically valuable selection? | 9M 2026 PayPal-product revenue declined about $230m while Braintree and Venmo grew; mix and incentives reduced revenue conversion. Q3 2026 10-Q, MD&A p. 52 | Audited branded TPV, checkout-selection/conversion, cohort retention, take rate and contribution margin |
| What contribution margin does Braintree earn after processing, incentives, support and losses? | Braintree added roughly $1.1bn of 9M transaction revenue, but PayPal discloses no product P&L; two processors are 56% of transaction expense | Braintree revenue, transaction expense, losses, support cost and client-concentration disclosures |
| Is Venmo creating incremental owner cash rather than shifting P2P or checkout activity? | Venmo revenue increased about $230m in 9M 2026, but Venmo TPV, active users and contribution profit are not separately reported | Venmo monetized-user cohorts, TPV, revenue, funding mix, loss rate and contribution profit |
| How much of the restructuring target becomes net savings? | At least $1.5bn gross run-rate savings is paired with “significant reinvestment”; repeated plans produced $241m TTM restructuring expense | GAAP expense run rates before and after actions, reinvestment amounts, service metrics and completion dates |
| What is normalized credit-asset reinvestment for owner cash? | $9.305bn loan assets and $2.507bn TTM gross funding-timing measure; provisions, HFS sale losses and sale timing overlap | Loan-vintage originations, repayments, charge-offs, sales proceeds, gains/losses and period-end balances on a consistent basis |
| Can PayPal’s data deliver better authorization/fraud economics than scaled rivals? | 9M transaction-loss rate improved from 0.08% to 0.06%, but no comparable authorization or false-decline data exist | Like-for-like authorization, fraud, false-decline and recovery rates versus Stripe, Adyen, networks and wallets |
| How durable is consumer and merchant trust? | Brand pricing and installed usage support trust; outside reviews allege holds/support failures but are self-selected | Representative satisfaction, dispute outcomes, involuntary holds, merchant churn and branded-checkout conversion |
| What remedies will the FTC, CFPB, German FCO and UK FCA require? | Direct monetary exposure is not presently reported as material, but non-monetary remedies are unestimable | Final orders, settlements, rule changes and quantified operating effects |
| Will PayPal Bank be approved, and what capital/economic burden would it impose? | Utah ILC/FDIC applications were filed in December 2025; no approval disclosed | Regulator decisions, capital requirements, permitted activities, funding plan and standalone economics |
| How sensitive is other-value-added-service revenue to rates and customer balances? | Interest on customer-balance assets is material; Q3 results noted lower-rate pressure despite higher balances | Average balance, yield, duration, hedging and rate-sensitivity tables |
| Did Paidy and other acquisitions earn an acceptable return? | Paidy cost $2.7bn; standalone results and ROIC are not disclosed; goodwill remains $10.968bn | Acquisition-cohort revenue, profit, capital, impairments and cash return |
| Are repurchases disciplined by intrinsic value? | $24.673bn was repurchased in 2021–2025 at widely varying disclosed average prices; no return hurdle is reported | Board capital-allocation framework, intrinsic-value ranges and subsequent per-share owner-cash results |