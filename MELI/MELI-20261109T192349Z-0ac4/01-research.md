# MercadoLibre, Inc. (MELI) — Research stage

**Valuation date:** November 9, 2026, obtained from PowerShell `Get-Date` in America/Chicago.  
**Security:** MercadoLibre, Inc. common stock, $0.001 par value, ticker **MELI**, listed on the **Nasdaq Global Select Market**. The company has one publicly traded common-stock class. [Fact; Q3-26, cover page.]

This stage establishes evidence and baseline inputs. It deliberately does not assign outcomes, probabilities, growth forecasts, discount rates or per-share values.

## Evidence convention

- **Fact:** reported by a company, regulator or other primary source.
- **Derived:** reproduced from stated inputs using decimal PowerShell arithmetic.
- **Judgment:** an analytical choice not directly reported by the source.
- **Outside view:** a lead from news, practitioners, employees or analysts; it is not used as a valuation assumption unless verified against primary evidence.

Unless stated otherwise, monetary values are US dollars in millions. Figures may not sum because filings round to millions.

## 1. Security and share count

The November 4, 2026 cover-page count was **50,696,802 shares outstanding**. The 9M 2026 EPS calculation included exactly **119 incremental shares** from restricted stock units granted to non-employee directors: diluted weighted-average shares were 50,697,234 versus basic weighted-average shares of 50,697,115. [Fact; Q3-26, cover and pp. 2, 9–10.]

**Best-supported diluted count at the valuation date:**

\[
50,696,802 + 119 = 50,696,921
\]

This is a **derived estimate**, not a company-reported point-in-time diluted count: the 119 shares are a period-weighted treasury-stock-method effect, while 50,696,802 is the point-in-time outstanding count. No material employee option overhang is disclosed; executive long-term compensation is largely a cash liability whose value is partly linked to MELI stock.

## 2. Trailing-twelve-month baseline

The TTM period is FY2025 plus the nine months ended September 30, 2026 less the comparable nine months of 2025. Inputs come from the FY2025 statements and Q3-26 statements and cash-flow tables. [Facts; Q3-26, pp. 1–6 and 42–65; K25, consolidated statements and MD&A.]

### Owner-cash-flow bridge

Ordinary working-capital investment excludes loan receivables, restricted customer funds, card-settlement balances and leases. Loan-book growth is therefore shown as separate identified reinvestment. Net borrowing excludes lease liabilities.

\[
\begin{aligned}
\text{Owner cash flow}={}&1,890+1,082-1,642\\
&-1,524-8,285+5,259\\
={}&-\$3,220
\end{aligned}
\]

[Derived.]

The negative result is driven by the **$8.285 billion TTM loan-book investment** and other reinvestment, not by an operating loss. Net income is already after interest, minority claims and SBC expense; SBC is consequently not added back.

Ordinary working-capital investment was reproduced from the cash-flow effects:

- FY2025: receivables $(1,508), inventory $(235), other assets $(491), payables/accruals +$1,487 and other liabilities +$145 = $(602), or **$602 investment**.
- 9M 2026: $(2,173) − $444 − $434 + $1,612 − $33 = $(1,472), or **$1,472 investment**.
- 9M 2025: $(1,103) − $187 − $234 + $718 + $256 = $(550), or **$550 investment**.

[Facts for inputs; derived classifications and sums.]

The company’s differently defined adjusted free cash flow was **$1,206 million TTM**, calculated as $1,481 + $443 − $718. It treats some Fintech financing and restricted-cash movements differently and is not substituted for the prescribed owner-cash-flow bridge. [Fact for inputs; derived TTM.]

## 3. Five-year financial history

2021–2022 are shown as filed in those years. 2023–2025 use the latest recast presentation in K25. That creates a comparability limitation: 2021–2022 were not retrospectively reconstructed using every later presentation change.

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | Capex/revenue | D&A/revenue | Ordinary WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $7,069 | 42.5095% | 6.2385% | 1.1741% | 8.9122% | 2.8858% | 15.8155% | 0.0141% |
| 2022 | 10,537 | 48.9988% | 9.8130% | 4.5744% | 4.3181% | 3.8246% | 7.2222% | 0.0095% |
| 2023 recast | 15,107 | 50.2416% | 14.6091% | 6.5334% | 3.3693% | 3.4686% | 1.5357% | 0.0066% |
| 2024 | 20,777 | 46.0942% | 12.6630% | 9.1977% | 4.1392% | 2.9696% | 6.9211% | 0.0000% |
| 2025 | 28,893 | 44.5021% | 11.0788% | 6.9117% | 4.5928% | 2.8311% | 2.0835% | 0.0035% |

Revenue, gross profit, operating income, net income, capex, D&A, SBC and working-capital cash-flow inputs are sourced facts; every ratio is derived. [K21–K25, consolidated statements, cash-flow statements and segment notes.]

The history shows higher scale and profitability than in 2021, but not a monotonic margin improvement. Gross margin peaked in 2023 and fell in both 2024 and 2025. That is evidence against treating scale itself as a moat or assuming automatic margin expansion.

### Geographic segments

MercadoLibre reports geographic segments because Commerce and Fintech share users, data, payments, logistics and technology. Direct contribution is the company’s geographic segment-profit measure.

| Period | Brazil | Mexico | Argentina | Other | Total direct-contribution margin |
|---|---:|---:|---:|---:|---:|
| 2021 | 17.30% | 2.86% | 34.83% | 16.63% | 18.66% |
| 2022 | 16.75% | 15.29% | 40.48% | 5.13% | 21.56% |
| 2023 recast | 23.79% | 22.79% | 47.32% | 7.52% | 28.41% |
| 2024 | 20.04% | 18.31% | 43.87% | 13.16% | 23.74% |
| 2025 | 13.65% | 18.08% | 41.61% | 14.02% | 20.43% |
| 9M 2025 | 14.75% | 18.04% | 43.24% | 13.79% | 21.58% |
| 9M 2026 | 8.70% | 14.77% | 34.42% | 12.78% | 14.89% |

[Segment revenue and direct contribution are facts; margins are derived.]

Brazil supplied $16.305 billion of 9M 2026 revenue but only an 8.70% direct-contribution margin, versus 14.75% in 9M 2025. Consolidated operating margin likewise fell to **6.62%** from **11.48%**. The Q3 shareholder letter attributes approximately 200 basis points of year-over-year margin pressure to Brazil’s expanded free-shipping program, alongside heavier credit and marketing investment. [Fact; Q3-26, segment table and MD&A; SL-26, financial review.]

### Commerce and Fintech operating indicators

| Indicator | FY2023 | FY2024 | FY2025 | 9M 2025 | 9M 2026 |
|---|---:|---:|---:|---:|---:|
| Commerce revenue | $8,201 | $12,159 | $16,294 | $11,316 | $16,771 |
| Fintech revenue | 6,906 | 8,618 | 12,599 | 8,818 | 12,993 |
| GMV | 44,749 | 51,467 | 65,037 | 45,131 | 63,694 |
| Items sold, millions | 1,404 | 1,787 | 2,429 | 1,677 | 2,384 |
| Unique buyers, millions | 85 | 100 | 121 | 107 | 128 |
| TPV | 146,738 | 196,660 | 277,823 | 194,129 | 296,939 |
| Fintech MAU, millions | 46 | 61 | 78 | 72 | 93 |
| Payment transactions, millions | 7,595 | 11,355 | 15,470 | 10,964 | 15,477 |
| Credit NIMAL | 36.2% | 28.2% | 22.4% | 22.0% | 19.7% |

[Facts; K25 operating indicators and Q3-26 MD&A.]

MercadoLibre does **not** give traditional revenue or earnings guidance. Management discusses investment priorities and observed trends instead. [Fact; Q3-26, MD&A pp. 43–44.] Therefore no “current guidance” number can be responsibly inserted into a baseline.

## 4. One-offs and normalization candidates

These are separately disclosed, individually identifiable items. The list does not assume each should be normalized; recurring legal provisions, credit losses and tax effects may be part of normalized economics.

| Period | Item and amount | Income-statement location or treatment | Analytical treatment |
|---|---|---|---|
| 2021 | Digital-asset impairment approximately $9 | G&A | Non-recurring candidate |
| 2021 | $49.2 loss on partial repurchase of 2028 notes | Interest/other financial losses | Financing one-off candidate |
| 2022 | $12 digital-asset impairment | G&A | Non-recurring candidate |
| 2023 | $324 aggregate Brazilian IRRF impact: $261 product/technology, $58 cost, $1 G&A and $4 reversal in interest income | Multiple lines | Tax/legal event; preserve line allocation |
| 2023 | $31 ICMS-DIFAL provision | Cost/sales-tax effects | Legal/tax one-off candidate |
| 2023 | $14 digital-asset fair-value gain | G&A | Non-operating fair-value item |
| 2023 | $141 Mexican deferred-tax valuation-allowance reversal | Income tax | Tax benefit candidate |
| 2023 | $148 impairment of US foreign-tax credits | Income tax | Tax expense candidate; substantially offsets preceding item |
| 2024 | $25 digital-asset fair-value gain | G&A | Non-operating fair-value item |
| 2024 | $1 gain on loan sales | Financial/credit revenue presentation | Small, separately identifiable |
| 2025 | $10 digital-asset fair-value gain | G&A | TTM bridge produces a $3 loss after removing 9M 2025 gain |
| 2025 | $19 impairment of an equity investment carried at cost | Exact caption not separately disclosed | Retained in TTM; normalization location is uncertain |
| 2025 | $33 reversal of an ICMS-DIFAL provision | Favorable Q4 effect; exact statement line not separately quantified | Retained in TTM |
| 2025 | $2 gain on loan sales | Credit/financial results | Retained in TTM bridge |
| 9M 2026 | $28 loan-sale gains: $5 Mexico and $23 Argentina | Credit/financial results | Retained; sales are now recurring enough not to remove automatically |
| TTM | Digital-asset fair-value **loss $3** | $10 + $0 − $13 | Derived |
| TTM | Loan-sale gains **$29** | $2 + $28 − $1 | Derived |
| TTM | Aggregate provisions for contingencies **$161** | $106 + $126 − $71 | Derived, but heterogeneous and recurring; not an automatic add-back |

[Sources: K21–K25, relevant digital-asset, debt, income-tax and contingency notes; Q3-26, Notes 6, 12 and 13.]

No material goodwill or long-lived-asset impairment or restructuring program was identified in 2024–9M 2026. The IRRF balance remains material, but the filing does not isolate a clean TTM period expense from balance movements and interest accretion. That missing separation prevents a defensible TTM normalization beyond disclosed items.

## 5. Balance sheet, debt and excess assets

### Liquidity and excess assets

At September 30, 2026, eligible liquidity was derived as:

- eligible cash and equivalents: **$4,010**
- eligible short-term investments: **$2,740**
- eligible long-term investments: **$1,376**
- total eligible liquidity: **$8,126**

The calculation excludes restricted customer funds, guarantee/VIE balances and equity investments carried at cost. [Facts for balance inputs; derived eligibility classification.]

A **$3,000 minimum operating balance** is a judgment. It represents:

- 28.42 days of TTM revenue; and
- 0.9476 times TTM capex plus ordinary working-capital investment.

This is deliberately larger than a token cash reserve given multiple regulated subsidiaries, settlement timing, local-currency volatility, credit funding and the inability to move every subsidiary balance freely. It is not company guidance.

\[
\$8,126-\$3,000=\boxed{\$5,126\text{ excess assets}}
\]

[Derived from sourced balances and a labeled judgment.]

Approximately 88% of consolidated cash and investments was held by non-US subsidiaries, and more than 80% was held outside the United States. [Fact; Q3-26, liquidity discussion.] Those balances are not necessarily legally trapped, but remittance taxes, regulatory restrictions and currency exposure mean the entire $5.126 billion should not be treated as frictionless parent cash without further jurisdictional evidence.

Restricted cash and investments, including customer funds, are excluded. Loan receivables are operating assets whose growth is already counted as reinvestment; they must not be separately added to equity value.

### Debt

| September 30, 2026 | Carrying amount |
|---|---:|
| Bank loans | $2,361 |
| Secured loans | 233 |
| Financial bills/deposit certificates | 3,119 |
| Commercial paper | 586 |
| Finance-lease financial debt | 116 |
| Collateralized debt | 4,164 |
| 2031 senior note | 537 |
| 2033 senior note | 742 |
| 2036 senior note | 974 |
| Promissory notes | 325 |
| Other | 33 |
| **Financial debt** | **$13,190** |
| Operating and other lease liabilities | 2,964 |
| **Debt including leases** | **$16,154** |
| Less eligible liquidity | (8,126) |
| **Research net debt including leases** | **$8,028** |

[Facts for debt and lease balances; derived totals.]

Current financial debt was **$6.909 billion** and non-current financial debt $6.281 billion. Local bank loans, bills, certificates and commercial paper largely mature between late 2026 and 2031. The senior notes mature in January 2031, January 2033 and September 2036; collateralized SPE funding amortizes through at least 2030. The $367 million sustainability note principal and interest was repaid in January 2026. [Fact; Q3-26, Notes 10–11.]

Debt is counted once: net borrowing enters owner cash flow, while the ending debt balance enters the eventual equity bridge.

## 6. Business model and cash-flow drivers

### Commerce

MercadoLibre operates third-party and first-party commerce, logistics, advertising, classified listings and subscriptions.

- Marketplace revenue comes from percentage or fixed final-value fees when a transaction closes. There is no disclosed long-duration marketplace contract or locked renewal term; buyers and sellers can transact or cease using the platform transaction by transaction.
- Shipping revenue and costs depend on whether MercadoLibre is principal or agent, package distance, fulfillment use, subsidies and promised service level.
- Fulfillment and storage charge sellers while increasing the amount of inventory physically embedded in MercadoLibre’s network.
- Advertising is sold principally through click- and impression-based formats.
- MELI+ is subscription revenue with periodic renewal, but cancellation remains easy.
- First-party commerce recognizes product revenue and consumes inventory working capital.

[Facts; K25, Item 1 and revenue-recognition notes.]

The principal Commerce owner-cash-flow drivers are GMV, items and buyer frequency; revenue per GMV; advertising and fulfillment penetration; shipping subsidy and cost per shipment; first-party inventory; and fulfillment capex.

### Fintech

Mercado Pago earns revenue from merchant acquiring and off-platform payment commissions, installments, credit and debit cards, consumer and merchant loans, asset management, insurance distribution, POS devices, withdrawals and related financial services. Loans have terms ranging from approximately seven days to 60 months. [Fact; K25, Item 1 and credit notes.]

Fintech cash flow depends on TPV and transactions, MAU engagement, monetization, loan growth, NIMAL, expected-credit-loss provisions, funding cost and the amount of regulatory or customer cash that cannot be redeployed.

Commerce and Fintech reinforce each other operationally, but that does not make every revenue dollar recurring: users can multi-home, loans mature and marketplace purchases remain discretionary.

## 7. Industry structure and competitors

### Commerce

Principal competitors include Amazon, Shopee, AliExpress, Shein, Magalu, Americanas, Casas Bahia, local vertical sites, social commerce and merchants’ own websites. Marketplace software alone has relatively low entry barriers; the harder entry problems are seller/buyer liquidity, marketing, fulfillment density, working capital and trust. MercadoLibre itself identifies aggressive Asian entrants, low technical barriers and user multi-homing as risks. [Fact; K25, Risk Factors.]

Mexico’s competition authority found that the national seller-marketplace market lacked effective competition and that Amazon and MercadoLibre were the two high-share firms with tariff-setting capacity. It identified indirect network effects, scale, logistics investment and working-capital requirements as barriers. It also found that Buy Box rules favored use of each platform’s own logistics. The proposed corrective process did not receive the five votes required for remedies. [Fact; COFECE, IEBC-001-2022, sections 8.1–8.3.]

Brazil’s CADE published a 2022 third-party estimate showing MELI at 14.8% of broad online-commerce sales, Amazon 7.9%, Shopee 6.3%, Magalu 5.1%, AliExpress 3.6%, Shein 3.3%, Americanas 2.7%, Casas Bahia 2.7% and “other” 53.6%. This is **stale secondary data reproduced by a regulator**, not a current primary market-share measurement. [CADE, *Mercados de Plataformas Digitais*, p. 36, Chart 13.]

No reliable current, like-for-like primary-source market-share series was found across MELI’s countries. Company claims of regional GMV leadership are therefore reported as company claims, not independently established facts.

For economic context:

- Shopee reported Q2 2026 GMV of $38.3 billion, 4.2 billion orders, $5.6 billion revenue and $255.4 million adjusted EBITDA. Adjusted EBITDA/revenue was therefore **4.56%**. This is global, non-GAAP and not a Latin America segment margin. [Fact and derived ratio; Sea Q2-26 exhibit.]
- Amazon International reported Q3 2026 sales of $43.108 billion and operating income of $1.580 billion, a **3.67% operating margin**. The segment is far broader than Latin America, and Mexico is reported within Amazon’s North America segment. [Fact and derived ratio; Amazon Q3-26, segment note.]

These comparisons establish that well-funded rivals can tolerate low commerce margins; they do not supply a MELI forecast.

### Fintech

Competitors include Nu, incumbent banks, wallets, merchant acquirers, card issuers, card networks, cash and local financial applications.

Nu reported 139 million customers, including 118 million in Brazil, 15.8 million in Mexico and more than five million in Colombia at Q2 2026; it reported $39.4 billion of credit, $45.3 billion of deposits and a deposit cost equal to 88% of local interbank rates. [Fact; Nu Q2-26 operating highlights.] This demonstrates a large rival with substantial direct funding, but its economics are not directly comparable with Mercado Pago’s integrated marketplace, acquiring and credit model.

Fintech authorization, prudential capital, AML systems and funding make entry harder than launching marketplace software. They do not prevent banks, Nubank or other already regulated firms from competing.

## 8. Customers, suppliers and bargaining power

### Customers

No customer accounted for more than 5% of consolidated revenue in 2023–2025 or the latest interim period. [Fact; K25 and Q3-26 concentration notes.] Individual customers therefore have little direct bargaining power.

Collective user power is greater:

- buyers and sellers can multi-home;
- switching the next purchase or listing is easy;
- sellers can adjust prices to fees and shipping terms;
- regulators can intervene where platform rules impair competition.

Seller captivity is strongest where inventory sits in fulfillment, reputation and advertising history influence discovery, or loans are collected through platform sales.

MercadoLibre’s credit exposure is partly concentrated among a limited number of payment-processing and settlement entities—generally no more than ten material processing entities in a country. [Fact; K25 credit-risk note.] This is counterparty concentration even though end-customer revenue is dispersed.

### Suppliers and partners

AWS and Google Cloud are the largest named cloud providers. At September 2026, cloud and technology agreements carried minimum commitments of approximately **$3.522 billion**, of which **$1.695 billion remained**. A ten-year logistics agreement with Gol had approximately **$263 million remaining**. [Fact; Q3-26 commitments note.]

Card networks, processors and banks can alter fees, settlement terms and operating rules. These are not exclusive resources: rivals can procure similar cloud, card and logistics services, while supplier concentration can transfer value away from MELI.

Supplier-finance obligations were approximately **$616 million** at year-end 2025, typically tied to ordinary supplier payment terms. [Fact; K25 supplier-finance note.]

## 9. Unit economics

The filings do not disclose CAC, customer LTV, contribution by customer cohort, capital employed by Commerce versus Fintech or a unit-level ROIC. The following are operating proxies, not true take rates:

| Metric | FY2023 | FY2024 | FY2025 | 9M 2025 | 9M 2026 |
|---|---:|---:|---:|---:|---:|
| Commerce revenue/GMV | 18.3267% | 23.6248% | 25.0534% | 25.0737% | 26.3306% |
| Fintech revenue/TPV | 4.7063% | 4.3822% | 4.5349% | 4.5423% | 4.3756% |
| GMV/item | $31.87 | $28.80 | $26.78 | $26.91 | $26.72 |
| GMV/unique buyer | $526.46 | $514.67 | $537.50 | $421.79 | $497.61 |
| Items/unique buyer | 16.52 | 17.87 | 20.07 | 15.67 | 18.63 |
| TPV/Fintech MAU | $3,189.96 | $3,223.93 | $3,561.83 | $2,696.24 | $3,192.89 |
| Transactions/Fintech MAU | 165.11 | 186.15 | 198.33 | 152.28 | 166.42 |

[Derived from sourced operating indicators.]

Commerce revenue/GMV exceeds a conventional marketplace take rate because the numerator includes first-party sales, shipping, advertising, subscriptions and other services. Fintech revenue/TPV includes credit interest and services not proportional to payment value. The nine-month user figures are not annualized.

### Credit economics

| Credit indicator | 9M 2025 | 9M 2026 |
|---|---:|---:|
| Gross loans | $12,508 | $17,884 |
| Allowance | 3,143 | 4,844 |
| Allowance/gross loans | 25.1279% | 27.0857% |
| Credit revenue | 4,007 | 6,710 |
| Provision expense | 2,108 | 3,862 |
| Provision/credit revenue | 52.6079% | 57.5559% |
| NIMAL | 22.0% | 19.7% |

[Facts for balances and income; derived ratios.]

The 43% gross-loan expansion coincided with a higher allowance ratio, a higher provision burden and lower NIMAL. That is primary evidence against assuming the proprietary-data advantage automatically protects credit margins at every growth rate.

No defensible unit ROIC can be calculated because the company does not allocate fulfillment assets, technology, regulatory capital or financing by revenue stream. TTM owner cash flow of negative $3.220 billion describes current capital intensity, not the return of a mature customer cohort.

## 10. Management and capital allocation

Ariel Szarfsztejn became CEO on January 1, 2026. Founder Marcos Galperin became Executive Chairman. Szarfsztejn joined in 2017 and previously led strategy, Mercado Envios and Commerce. Martin de los Santos is CFO; Osvaldo Gimenez leads Fintech; Daniel Rabinovich leads technology and operations. [Fact; K25, Item 1 and P26.]

The annual incentive scorecard weights revenue 40%, operating income 35%, adjusted TPV 10% and NPS 15%, plus individual factors. The long-term retention program runs over six years, with part fixed and part tied to MELI’s share price; it is paid in cash. No material executive equity grant was made in 2025. [Fact; P26, executive-compensation section.]

**Judgment:** the 50% combined revenue/TPV weighting can reward expansion, while the 35% operating-income and 15% NPS weights provide partial profitability and customer-quality counterweights. Because the long-term plan is cash-settled, dilution is small but the compensation liability can rise with the stock price.

### Five-year use of capital, 2021–2025

| Use/source | Total |
|---|---:|
| Capex | $3,781 |
| Loan-book investment | 16,443 |
| Share repurchases | 991 |
| Acquisitions | 57 |
| Net borrowing | 8,659 |

[Derived from annual cash-flow statements.]

The company has not paid a dividend since the first quarter of 2018. Repurchases were concentrated in earlier years; only approximately $1 million was spent in each of 2024 and 2025. [Fact; K25, Item 5 and equity/cash-flow statements.]

Capital allocation has overwhelmingly favored organic logistics, technology and credit. Revenue and earnings rose substantially, but current returns on the latest investment wave remain unresolved: Brazil direct contribution and consolidated operating margin both deteriorated in 9M 2026.

## 11. Governance and ownership

Each common share carries one vote, subject to a charter provision under which shares above 20% held by one holder may be declared non-voting. [Fact; K25, Note 10.]

At the April 14, 2026 proxy measurement date:

- Baillie Gifford reported 3,784,477 shares, or 7.46%.
- The Galperin Trust reported 3,550,136 shares, or approximately 7.0%.
- Directors and executive officers as a group reported 129,974 shares, below 1%, excluding shares separately associated with the trust.

[Fact; P26, beneficial-ownership table.]

No holder controls a voting majority. Founder influence nevertheless remains material through the Executive Chairman role, history and trust ownership. [First sentence fact; second judgment.]

The Audit Committee must approve related-person transactions above $120,000. The proxy reports no transaction requiring disclosure for FY2025. [Fact; P26, related-person-transactions section.]

Pistrelli, Henry Martin y Asociados S.R.L., an Ernst & Young member firm, has served as auditor since 2021. It issued unqualified opinions on the FY2025 financial statements and internal control; management and the auditor concluded controls were effective. The principal critical audit matter was the expected-credit-loss allowance, which was approximately $3.179 billion at year-end. [Fact; K25, auditor report pp. 74–76.]

## 12. Litigation and regulation

### Litigation and tax

At September 30, 2026:

- reasonably possible additional losses from legal actions beyond accruals were estimated at up to **$768 million**;
- the Brazilian IRRF provision was **$664 million**, partly offset economically—but not netted for valuation—by approximately **$625 million** of judicial deposits;
- the Buyer Protection Program disclosed a theoretical maximum exposure of **$9.182 billion** against a **$22 million provision**. The company states the maximum is not representative of expected losses because it assumes every eligible transaction produces a full claim.

[Facts; Q3-26, contingencies and restricted-cash notes.]

The legal-loss maximum and BPP maximum are exposure ceilings, not expected-value estimates. No probability is assigned in this stage.

### Financial regulation

Mercado Pago entities are subject to payment, credit, prudential, AML, cybersecurity and consumer-protection rules in each jurisdiction.

- Brazil’s virtual-asset framework became effective in 2026. A MercadoLibre entity submitted an authorization application on July 30, 2026; it remained pending at the filing date.
- Brazilian eFX/virtual-asset rules effective October 1, 2026 restrict certain settlement uses, with further seller authorization requirements scheduled by May 2027.
- Argentina imposes PSP technology, cybersecurity, AML and prudential requirements.
- Chile and Uruguay operations depend on local financial authorizations.
- Bermuda digital-asset permissions were extended only through February 18, 2027.

[Facts; Q3-26, regulatory section.]

Pending Brazilian authorization is not an existing moat. Existing payment and financial licenses are barriers only while maintained; revocation, capital requirements, interchange controls, open-finance mandates and forced interoperability are erosion channels.

### Competition regulation

Mexico’s COFECE findings validate the existence of current network and logistics barriers, but the same proceeding identifies a route by which regulation could weaken them: neutral Buy Box treatment, logistics unbundling or other interoperability remedies. The absence of remedies in the cited decision is not permanent immunity.

## 13. Outside views and contrary evidence

Outside sources were used only to identify questions.

- Reuters reported that expanded free shipping in Brazil depressed margin. This was verified against the Q3-26 segment results and company shareholder letter; the underlying primary evidence, not the news framing, supports the finding.
- Anonymous seller discussions in Brazil, Mexico and Argentina complain about fees, automated suspensions, support and account recovery. These anecdotes are not representative or independently verified. They are directionally consistent with the filing’s BPP/customer-service risks and COFECE’s concern about opaque marketplace rules, so they weaken—but do not disprove—the brand and switching-cost case.
- Glassdoor displayed a 3.9/5 rating from 565 reviews, including 3.5 for work/life balance. These anonymous, self-selected reviews cannot establish company-wide culture. The contrary primary evidence is MercadoLibre’s reported employee survey: approximately 81,000 responses and 93% favorability.
- Sell-side discussion emphasized declining margin visibility after logistics and marketing investment. Its estimates, ratings and price targets were excluded. The issue itself was tested using company margins and shipping disclosures.
- The market quote, consensus estimates, analyst targets and any desired valuation result were not used.

## 14. Competitive-advantage assessment

The defensible advantages are the mechanisms below, not size, growth or historical margins.

### Durability evidence against the moats

- **Rival entry and imitation:** Amazon, Shopee, Nu and Asian commerce platforms already possess capital, technology or regulated infrastructure.
- **Multi-homing and substitution:** users can list, shop and pay on several platforms; MercadoLibre itself says software entry barriers are low.
- **Regulation:** COFECE specifically identified logistics/Buy Box arrangements that could be subjected to remedies.
- **Customer trust:** seller-support and account-suspension complaints, although anecdotal, identify an erosion route for the brand.
- **Credit-model execution:** the allowance ratio and provision burden rose while NIMAL fell in 9M 2026.
- **Supplier power:** cloud, card-network, processor and logistics dependencies can absorb cost advantages.
- **Technology change:** open finance, interoperable payments and rival AI/advertising systems can reduce data exclusivity.

## 15. Limitations

1. The company does not disclose CAC, LTV, customer-cohort contribution, business-line capital employed, current country-level market shares or a true marketplace take rate.
2. Geographic reporting combines Commerce and Fintech, obscuring separate segment margins and returns.
3. The $3.0 billion minimum operating balance is a judgment; jurisdiction-by-jurisdiction distributability is not reported.
4. The diluted share count is an estimate combining a point-in-time cover count with a period-weighted incremental-share figure.
5. Loan-sale gains, legal provisions and tax matters recur irregularly; classification as “one-off” does not prove they should be wholly normalized.
6. 2021–2022 segment presentation is not fully recast onto every later convention.
7. Current third-party market shares are unavailable from a sufficiently comparable primary source.

## 16. Reproducibility

All material calculations were run with PowerShell decimal arithmetic after simple arithmetic self-tests. The scripts state their inputs and print the results:

- `01-research-baseline.ps1`
- `01-research-unit-economics.ps1`
- `01-research-capital-balance.ps1`
- `01-research-one-offs.ps1`

## 17. Source register

All sources were last checked on **November 9, 2026 at 13:59 CST**.

| ID | Publisher and source | Precise locator |
|---|---|---|
| Q3-26 | SEC / MercadoLibre, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) | Cover; financial statements pp. 1–6; Notes 2, 4, 6, 8, 10–13, pp. 9–40; MD&A pp. 42–65 |
| SL-26 | MercadoLibre, [Q3 2026 Shareholder Letter, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) | Operating highlights, Commerce, Fintech and financial-review sections |
| K25 | SEC / MercadoLibre, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm) | Item 1 pp. 7–15; Risk Factors pp. 16–34; Item 5 p. 37; MD&A pp. 42–63; auditor report pp. 74–76; financial statements and Notes 2, 4, 6, 8, 10, 12, 15–18 and 22–24 |
| P26 | SEC / MercadoLibre, [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000010/meli-20260423.htm) | Beneficial ownership; related-person transactions; executive-compensation scorecard and LTRP, pp. 30–51 |
| K24 | SEC / MercadoLibre, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000007/meli-20241231.htm) | Consolidated statements; segment, cash-flow, digital-asset, tax, debt and contingency notes |
| K23 | SEC / MercadoLibre, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959024000008/meli-20231231.htm) | Consolidated statements; segment, IRRF, ICMS-DIFAL, digital-asset and income-tax notes |
| K22 | SEC / MercadoLibre, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959023000007/meli-20221231.htm) | Consolidated statements; segment, cash-flow and digital-asset notes |
| K21 | SEC / MercadoLibre, [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000156276222000049/meli-20211231x10k.htm) | Consolidated statements; segment, cash-flow, digital-asset and debt-repurchase notes |
| COFECE | Mexico Secretaría de Economía / COFECE, [Datos relevantes de la resolución IEBC-001-2022](https://sidof.segob.gob.mx/notas/docFuente/5768727) | Sections 8.1–8.3: relevant market, market power, barriers and proposed measures |
| CADE | Brazil CADE, [Mercados de Plataformas Digitais](https://cdn.cade.gov.br/Portal/centrais-de-conteudo/publicacoes/estudos-economicos/cadernos-do-cade/Caderno_Plataformas-Digitais_Atualizado_29.08.pdf) | p. 36, Chart 13; 2022 third-party Brazilian e-commerce share estimates |
| SEA | SEC / Sea Limited, [Q2 2026 Results, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1703399/000119312526344596/d120948dex991.htm) | Shopee operating metrics and adjusted EBITDA tables |
| AMZN | SEC / Amazon, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) | Note 8, segment sales and operating income |
| NU | SEC / Nu Holdings, [Q2 2026 Form 6-K](https://www.sec.gov/Archives/edgar/data/1691493/000129281426004222/nupr2q26_6k.htm) | Operating highlights: customers, credit, deposits, profitability and funding |
| Reuters | Reuters via Investing.com, [MercadoLibre misses profit estimates as Brazil free-shipping boost hurts margins](https://m.investing.com/news/stock-market-news/mercadolibre-misses-profit-estimates-as-brazil-freeshipping-boost-hurts-margins-4168753?ampMode=1) | Article dated August 4, 2025; used only as an outside lead |
| Glassdoor | Glassdoor, [Mercado Libre employee reviews](https://www.glassdoor.com/Reviews/Mercado-Libre-Reviews-E6563240.htm) | Aggregate review page; anonymous and non-representative |
| Seller view 1 | Reddit / r/mercadolivre, [Carta aberta ao Mercado Livre](https://www.reddit.com/r/mercadolivre/comments/1w4l9wl/carta_aberta_ao_mercado_livre/) | Practitioner anecdote; unverified |
| Seller view 2 | Reddit / r/mercadolibremx, [Cuenta suspendida discussion](https://www.reddit.com/r/mercadolibremx/comments/1x7olat/alguien_ha_recuperado_una_cuenta_suspendida/) | Practitioner anecdote; unverified |
| Seller view 3 | Reddit / r/NegociosArgentina, [Seller-experience discussion](https://www.reddit.com/r/NegociosArgentina/comments/1lmrzor/empec%C3%A9_a_vender_en_mercado_libre_hace_5_meses_y/) | Practitioner anecdote; unverified |

## Baseline

All inputs are sourced facts. TTM values are derived as FY2025 + 9M 2026 − 9M 2025.

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $28,893 | $29,764 | $20,134 | **$38,523** |
| Net income attributable to common | 1,997 | 1,331 | 1,438 | **1,890** |
| D&A | 818 | 844 | 580 | **1,082** |
| Capex | 1,327 | 1,215 | 900 | **1,642** |
| Ordinary working-capital investment | 602 | 1,472 | 550 | **1,524** |
| Loan-book investment | 6,659 | 6,212 | 4,586 | **8,285** |
| Net borrowing | 2,962 | 3,860 | 1,563 | **5,259** |
| **Owner cash flow** | — | — | — | **$(3,220)** |

## Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Two-sided marketplace and payment network | Network effects | Retained buyer/seller demand, greater transaction density and higher monetization opportunities | Each buyer raises seller value and assortment; each seller raises buyer value. COFECE found indirect network effects and scale barriers in Mexico | Rival reaches comparable liquidity; users multi-home enough to remove exclusivity; regulation mandates interoperability or neutral ranking | **Structural**, but vulnerable to subsidized entry and multi-homing |
| Installed logistics and integrated ecosystem | Distribution and ecosystem control | Faster delivery, lower unit handling cost, greater conversion, fulfillment/storage revenue and cross-selling into payments/ads | Sunk fulfillment network, inventory placement, last-mile connections, MELI Places and integration of discovery, payments and delivery; COFECE identified logistics capital as a barrier | Rival achieves route density/service parity; forced unbundling or neutral Buy Box; persistent execution failures | **Structural** |
| Proprietary commerce, payment and repayment history | Proprietary data and evidence base | Better credit selection, fraud control, advertising relevance and personalization | First-party transaction and repayment observations generated inside MELI’s ecosystem are not directly available to rivals; models improve from cumulative outcomes | Open-finance/data portability closes the gap; rivals accumulate comparable histories; model deterioration outweighs the benefit | **Structural**, with current credit deterioration as contrary evidence |
| Seller operational embeddedness | Switching costs and lock-in | Retained supply and recurring use of fulfillment, ads, payments and credit | Inventory in fulfillment, reputation and advertising history, integrations and loans collected through platform sales impose time and operational costs to leave | Inventory is withdrawn, integrations replaced and loans mature; portable reputation or mandated interoperability | **Time-boxed** to each inventory, integration and loan cycle, though cycles can renew |
| Mercado Libre/Mercado Pago trust | Brand, trust and reputation | Buyer preference, willingness to prepay, use stored value and accept platform protection | Long operating history, customer-protection infrastructure and company-measured competitive NPS; trust takes repeated successful transactions to build | Fraud, account-resolution failures, delivery failures or a rival establishes equal trust | **Structural**, subject to customer-service erosion |
| Existing payments, credit and investment permissions | Regulatory and reimbursement standing | Legal ability to offer regulated services and hold regulated customer relationships | Issued local authorizations plus accumulated AML, capital, technology and compliance infrastructure | Revocation, adverse prudential/interchange rules, open-finance displacement or failure to renew | **Structural** for existing core permissions |
| Bermuda digital-asset permissions | Regulatory and reimbursement standing | Present legal ability to provide the licensed digital-asset services | Issued licenses that an unlicensed rival cannot lawfully bypass | Expiry or non-renewal on February 18, 2027 | **Time-boxed** |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Revenue growth, GMV, TPV, installed users and market leadership | Result mistaken for cause | Starting scale and evidence bearing on network effects; not an independent growth assumption |
| Historical margins or NIMAL | Result mistaken for cause | Baseline profitability and evidence for or against underlying barriers |
| Latin American e-commerce and financial-inclusion growth | Market opportunity | Possible demand driver and incentive for new entry |
| Fast/free shipping by itself | Product merit | Volume, conversion, shipping cost and margin assumptions; only the installed distribution barrier is a moat |
| MELI+ content and subscriptions | Product merit | Engagement and monetization; users can cancel and rivals can buy content |
| Management, engineering culture, AI and R&D spending | Capability claim | Execution assessment until an exclusive, measured result is established |
| Balance-sheet liquidity and country diversification | Cushion or diversification | Funding resilience, risk and excess-asset bridge |
| Cloud, card-network, bank and airline relationships | Support rivals can obtain | Supplier dependence, cost and operational risk |
| First-mover status | Head start or rival weakness | Historical explanation only; value rests on barriers built since entry |
| First-party assortment | Product merit | Revenue, inventory investment and margin; competitors can buy inventory |
| Customer funds | Not a structural funding advantage | Restricted/settlement funding and liquidity analysis; not excess cash and not evidence of uniquely cheap credit funding |
| Deposit certificates, securitization and capital-market access | Support rivals can obtain | Funding cost, leverage and refinancing risk; no comparative cost advantage has been established |
| Pending Brazilian VASP authorization | Contingent or unproven | Regulatory outcome question; not a current barrier |
| Lower recent cost per shipment | Result mistaken for cause | Evidence supporting the installed logistics system; must not be counted as a second moat |
| Low acquisition spending | Cushion or capital-allocation characteristic | Management discipline assessment, not competitive protection |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Does expanded free shipping produce lifetime gross profit above its subsidy and fulfillment capital? | Brazil 9M 2026 direct-contribution margin fell to 8.70% from 14.75%; management reports lower cost per shipment and improved cohorts. [Q3-26; SL-26] | Cohort contribution after shipping, returns, ads and fulfillment depreciation; incremental capital and retention by cohort |
| Is rapid credit growth creating durable risk-adjusted value? | Gross loans rose to $17.884bn; allowance/gross loans increased to 27.09%, provision/credit revenue to 57.56%, and NIMAL fell to 19.7%. [Q3-26] | Vintage loss, repeat-borrower, funding-cost and risk-adjusted return data through a full cycle |
| How much marketplace share does MELI currently hold by country and category? | Mexico regulator found MELI and Amazon dominant; Brazil’s published shares are 2022 third-party estimates. [COFECE; CADE p. 36] | Current regulator, audited merchant-panel or transaction-level country data on a consistent GMV basis |
| What is the underlying marketplace take rate and incremental margin by revenue stream? | Reported Commerce revenue/GMV is contaminated by first-party sales, shipping, ads and subscriptions. [K25; Q3-26] | Disaggregated 3P fees, shipping, ads, subscriptions and 1P revenue with associated costs |
| How much of $8.126bn eligible liquidity can be remitted without material tax, capital or FX friction? | Most cash and investments are held outside the US and in regulated subsidiaries. [Q3-26] | Jurisdiction-level unrestricted balances, minimum regulatory capital and repatriation tax |
| Will the successor CEO’s investment discipline restore returns? | New CEO began January 2026; revenue/TPV dominate incentive weighting, while 9M margins deteriorated. [P26; Q3-26] | Multi-year incremental returns on logistics and credit, compensation outcomes and disclosed investment hurdles |
| Do regulatory changes weaken logistics ranking, payment economics or data advantages? | COFECE identified Buy Box/logistics concerns; Brazil VASP/eFX changes are active or pending. [COFECE; Q3-26] | Final remedies, authorization decisions, implementation rules and measurable economics after compliance |
| What is unit ROIC and customer lifetime value? | CAC, cohort contribution and capital by business line are not disclosed. | Audited or management-disclosed customer cohorts, acquisition cost, retention, credit losses and allocated capital |