# Nu Holdings Ltd. — research stage

## Research conclusion

Nu is a rapidly scaled, profitable digital financial institution whose economics depend mainly on four linked drivers: customer engagement, revenue per active customer, deposit funding cost, and credit losses. Its strongest evidenced advantages are a low-cost operating system, a large direct deposit franchise, customer preference, and accumulated underwriting data. None is invulnerable: open-finance rules, digital competitors, weak switching costs, rising delinquency, service failures, and regulation provide identifiable erosion channels.

A critical modeling warning is that Nu is economically a bank. The filed cash-flow statement’s “working-capital” movements are dominated by loan, card-receivable, securities, deposit, and card-network balances. Applying the required owner-cash formula mechanically produces negative TTM owner cash of US$15.054 billion, but that is not an economically meaningful distributable-cash measure. Later stages should retain the bridge for auditability while replacing aggregate bank working capital with required capital and incremental capital supporting asset growth.

No outcome, probability, terminal return, or market quote is used here.

Unless marked **Derived** or **Judgment**, figures below are sourced facts. Dollar amounts are US dollars; financial-statement amounts are US$ millions unless specified. Primary filings use IFRS.

## Valuation date and security

- **Valuation date:** November 15, 2026, obtained from the shell in America/Chicago at `2026-11-15T01:58:39-06:00`.
- **Legal issuer:** Nu Holdings Ltd., a Cayman Islands exempted company.
- **Security:** Class A ordinary shares, par value US$0.000006666666667, listed on the New York Stock Exchange under **NU**.
- Class A shares carry one vote each; Class B shares carry 20 votes, convert one-for-one into Class A shares, and otherwise have the same economic rights. The eventual per-share valuation therefore attaches to the publicly traded Class A share. ([S1](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm), cover and Item 9.C p.208; Item 10.B pp.209–210.)

## Baseline financial inputs

### Five-year history

| Fiscal year | Revenue | Gross margin **Derived** | Net income attributable to parent | Parent net margin **Derived** | D&A / revenue **Derived** | Capex / revenue **Derived** | Filed WC investment / revenue **Derived** | SBC / revenue **Derived** |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 1,698.000 | 43.16% | (164.993) | (9.72%) | 1.02% | 1.68% | 219.08% | 13.28% |
| 2022 | 4,792.200 | 34.70% | (364.634) | (7.61%) | 0.74% | 2.39% | 38.62% | 13.40% |
| 2023 | 8,028.976 | 43.48% | 1,030.530 | 12.84% | 0.78% | 2.20% | 58.60% | 3.18% |
| 2024 | 11,517.075 | 45.61% | 1,972.112 | 17.12% | 0.67% | 1.52% | 64.18% | 3.24% |
| 2025 | 15,774.741 | 42.00% | 2,868.892 | 18.19% | 0.62% | 2.16% | 70.23% | 2.09% |

Sources: 2023–2025 statements of income and cash flows in [S1](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm), pp.F-7 and F-14–F-15; 2021–2022 statements in [S4](https://www.sec.gov/Archives/edgar/data/1691493/000129281423001671/nuform20f_2022.htm), pp.F-7 and F-13–F-14. Capex equals purchases of PP&E plus purchases of intangible assets. SBC comes from Note 10; 2022 includes US$286.450 million of ordinary SBC plus the US$355.573 million CSA-termination charge.

The rising “working-capital” ratio is principally growth in lending and card receivables funded by deposits and network payables—not evidence that the operating business consumes nearly all revenue in conventional corporate working capital.

### TTM bridge and owner cash

TTM covers the twelve months ended September 30, 2026:

- Revenue: `15,774.741 + 16,301.539 − 11,088.875 = 20,987.405`.
- Parent net income: `2,868.892 + 3,023.091 − 1,976.514 = 3,915.469`.
- D&A: `97.968 + 120.553 − 69.962 = 148.559`.
- Capex: `340.769 + 344.728 − 278.162 = 407.335`.
- Working-capital investment: `11,078.669 + 16,636.040 − 7,364.267 = 20,350.442`.
- SBC: `329.456 + 330.852 − 253.074 = 407.234`.
- Net borrowing: `2,290.717 + 357.965 − 1,009.417 = 1,639.265`.

The mechanical required bridge is:

`3,915.469 + 148.559 − 407.335 − 20,350.442 + 1,639.265 = (15,054.484)`

No SBC is added back. This calculation is arithmetically correct but economically unsuitable for a deposit-funded lender because lending assets, deposits, card-network settlements, and securities are part of its operating model. ([S1](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm), pp.F-14–F-15; [S2](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm), pp.11–12 and Note 24 pp.55–56.)

The reproducible PowerShell calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NU/NU-20261115T074123Z-66a0/workings/01-research-baseline.ps1).

### Current guidance

Nu’s only specific FY2026 financial guidance located was an efficiency ratio of **19.0%–19.5%**, improved from its prior expectation of approximately 20%. Management also warned that costs deferred from Q3 would produce a sequential Q4 increase. No current IFRS revenue, net-income, credit-growth, or country-profit guidance was disclosed. ([S5](https://nu.com/en/newsroom/company/nu-holdings-ltd-reports-third-quarter-2026-financial-results), “Efficiency and outlook.”)

## One-offs and normalization inventory

| Period | Item | Amount | Filed line and interpretation |
|---|---|---:|---|
| TTM / 9M26 | ECL on merchant-acquirer receivables after payment institutions entered extrajudicial liquidation | **133.551 expense** | Expected credit losses. Note 16’s US$132.822 million is the related allowance balance, not the P&L charge. The company stopped acquiring these receivables in August 2026. [S2], p.21 and Note 16 p.40. |
| 2025 | CSLL tax-rate remeasurement benefit | 58.464 | Income-tax reconciliation, “changes in income tax rate,” following Complementary Law 224/2025. [S1], Note 30 pp.F-81–F-82. |
| 2025 | Managerial Q1 deferred-tax remeasurement shown in operating expenses | 47.000 | Company’s non-IFRS managerial presentation. It may be a presentation/reclassification of related tax economics; the filings do not establish that it is incremental to the US$58.464 million IFRS benefit. It must not be normalized a second time without reconciliation. [S3], p.20. |
| 2025 | Level-3 financial-asset valuation losses in P&L | 9.254 | Fair-value Note 29, p.F-80. Volatile investment item, not labeled nonrecurring by Nu. |
| 2024 | Level-3 financial-asset valuation gains in P&L | 5.644 | Fair-value Note 29, p.F-80. |
| 2023 | Level-3 financial-asset valuation losses in P&L | 36.771 | Fair-value Note 29, p.F-80. |
| 2022 | Termination of 2021 contingent share award | 355.573 | G&A/SBC; one-time, noncash, no dilution after cancellation. [S4], pp.F-7, F-54. |
| 2022 | Jupiter investment revaluation loss | 28.500 | Other income/expense. [S4], MD&A p.212. |
| 2021 | NuSócios IPO customer program | 11.180 | Reduction of fee and commission revenue; specific IPO marketing program. [S4], Note 1 and p.F-47. |
| 2021 | Jupiter investment revaluation gain | 19.500 | Other income/expense. [S4], MD&A. |

No material restructuring charge, disposal gain/loss, settlement, or goodwill/intangible impairment was separately identified for 2023–2025. The 2025 annual impairment test produced no impairment, and the September 2026 interim filing reported no new impairment indicator. This is a filing-review result, not a claim that every recurring line is normalized.

## Balance sheet, debt, and excess assets

At September 30, 2026, the consolidated balance sheet contained US$13.772 billion cash and cash equivalents, US$21.152 billion of securities, US$10.220 billion of compulsory central-bank deposits, US$22.361 billion of card receivables, US$12.209 billion of loans, US$47.487 billion of customer deposits, and US$16.854 billion of card-network payables. These balances are operating assets and liabilities of the financial institution, not automatically distributable cash or debt. ([S2], balance sheet pp.7–8 and Notes 11–12, 23.)

### Borrowings and maturities

| Borrowing at September 30, 2026 | Up to 3 months | 3–12 months | Over 12 months | Total |
|---|---:|---:|---:|---:|
| Financial bills | 123.950 | 1,103.130 | 1,854.158 | 3,081.238 |
| Margin-loan credit facility | 758.963 | 688.938 | 450.983 | 1,898.884 |
| **Total** | **882.913** | **1,792.068** | **2,305.141** | **4,980.122** |

Financial bills mature from October 2026 through August 2029; the margin facility matures from November 2026 through March 2028 and is collateralized by government and sovereign securities. The agreements had no restrictive financial covenants, and Nu Holdings was not guarantor. ([S2], Note 24 pp.55–56.)

A further US$1.005 billion of repurchase agreements is collateralized operating funding. Its change is already included with operating-balance movements and is not also counted in the net-borrowing bridge. Customer deposits and card-network payables likewise are not treated as separately valued debt.

### Excess-asset judgment

Nu’s Q3 presentation divided a US$9.9 billion capital position into:

- US$4.2 billion regulatory capital requirement;
- US$3.6 billion capital above that requirement at regulated entities; and
- US$2.1 billion of Nu Holdings cash and securities. ([S3], p.25.)

**Judgment:** separately valued excess assets are set to **zero** at this stage. The apparent US$5.7 billion pool above disclosed regulatory requirements is retained as the minimum operating and expansion balance because:

- regulated-entity capital supports credit growth, stress losses, and country requirements;
- the holding-company pool is funding Mexico, Colombia, U.S./Global expansion, repurchases, and potential recapitalization;
- the filings do not disclose how much regulated surplus can be dividended to the Cayman parent; and
- treating the same capital as both growth funding and a separate asset would double count it.

Compulsory central-bank balances, pledged securities, dedicated payment-system reserves, and the US$4.2 billion regulatory requirement are expressly excluded from excess assets. A later stage may revise zero only with entity-level distributability and stress-capital evidence.

## Share count

The best-supported diluted count at the valuation date is **4,884.941 million shares**, derived from:

- 4,838.534315 million Class A and Class B shares issued and outstanding at September 30, 2026;
- plus 44.299 million dilutive share-payment instruments in Q3 EPS;
- plus 2.108 million acquisition-related dilutive shares;
- excluding 8.515 million antidilutive instruments.

This combines point-in-time outstanding shares with the latest quarter’s treasury-stock-method dilution, so it is the best filing-supported estimate rather than an exact November 15 register. Class B is included because it is economically equivalent and convertible one-for-one. ([S2], Notes 9 p.23 and 31 pp.68–70.)

## Company investigation

### Business model

Nu has one reportable operating segment. The CEO, as CODM, evaluates the consolidated group rather than separately reported country or product segments. That makes country-level economics a major disclosure gap. ([S1], Note 34 pp.F-97–F-98.)

Products include:

- no-annual-fee credit and prepaid cards;
- current/payment accounts and customer deposits;
- unsecured personal lending, payroll-deductible lending and other secured credit;
- investment brokerage and funds;
- insurance, marketplace products, loyalty, and related services.

In 2025, 85.2% of revenue came from interest income and gains on financial instruments, with 14.8% from fees and commissions. Credit-card interest represented 29.1% and card-related fees 10.9% of total revenue, so approximately 40% of revenue remained directly card-related. Interchange is substantially governed by Mastercard rules and local caps. ([S1], Item 4 and Item 5, including pp.10–25, 112, 158.)

Contracts are mostly transactional or at-call rather than long-duration subscriptions. Deposits are withdrawable or short-term; loans amortize under their own terms; rewards points do not expire. Card-network settlement is typically up to 27 days for non-installment Brazilian transactions, monthly for Brazilian installments up to roughly 12 months, and one business day in Mexico and Colombia. ([S2], Notes 23 and 26.)

The principal owner-cash drivers are:

- active customers and the share using Nu as their primary institution;
- ARPAC and product penetration by cohort;
- deposit cost and deposit retention;
- credit volume, yield, underwriting losses, and collections;
- interchange and network economics;
- cost to serve and compliance/technology overhead;
- capital required per dollar of credit assets;
- country mix, taxes, and foreign exchange; and
- internally developed software capex.

### Customers, pricing, and concentration

Nu reported 142.6 million customers at Q3 2026, rounded to 143 million in its release, including approximately 120 million in Brazil, 16.6 million in Mexico, and 6.1 million in Colombia. The company reported an 83.6% activity rate, Brazil customer penetration equal to 65% of adults, 17% in Mexico, and 15% in Colombia. These are company-defined customer counts, not independently verified banking market shares. ([S3], pp.6–9; [S5], business highlights.)

No customer generated 10% or more of revenue in 2025. Customer bargaining power nevertheless is meaningful because Pix, open finance, competing free accounts, and simple digital onboarding make product-level switching inexpensive.

The company disclosed that 62% of active Brazil customers with more than twelve months’ tenure considered Nu their primary financial institution, monthly net churn was 0.1% in 2025, and 71% of new Brazil customers were organic. These figures support preference and engagement but do not establish contractual lock-in. ([S1], Item 4.)

### Suppliers and channels

Material dependencies include:

- **Mastercard:** nonexclusive licenses in Brazil, Mexico, and Colombia; Mastercard rules, interchange rates, and performance incentives affect economics.
- **Cloud and data-center providers:** Nu’s core is cloud-based, but the company acknowledges that changing important technology providers can be difficult.
- **Credit bureaus and collection agencies:** necessary for underwriting and collections.
- **Payment institutions and acquirers:** the 2026 liquidation-related ECL illustrates counterparty risk.
- **Deposit customers:** the central source of operating funding.
- **Lead Bank in the United States:** Nu is not currently a U.S. bank and offers products through this FDIC-insured partner while its charter remains conditional.

These relationships are not exclusive resources; most are also available to rivals, and several give the supplier or partner bargaining power. ([S1], pp.92, 112 and 222; [S2], Notes 16–17; [S6](https://www.sec.gov/Archives/edgar/data/1691493/000129281426004518/nu20260909_6k.htm), exhibit 99.1.)

### Unit economics

For Q3 2026, Nu disclosed:

- monthly ARPAC of US$17.70;
- monthly cost to serve of US$1.10; and
- **Derived:** US$16.60 per active customer per month after direct servicing cost, with cost to serve equal to 6.21% of ARPAC.

This is not unit profit. It precedes funding cost, expected credit losses, customer acquisition, marketing, product development, G&A, taxes, capital, and capex. Nu’s cohort chart showed ARPAC increasing with tenure—from US$0.90 at month one to US$30.20 at month 96—but does not hold product, country, credit risk, or survivor composition constant. It is evidence of monetization with tenure, not proof of causal lifetime value. ([S3], pp.25–26.)

The Q3 portfolio was US$41.6 billion and deposits US$47.5 billion. Nu reported a 57% net-credit-to-available-funding ratio, 87% deposit cost relative to local interbank benchmarks, 12.1% risk-adjusted NIM, and 19.3% efficiency ratio. These are management measures with definitions that differ from competitors’ ratios. ([S3], pp.10–25.)

Credit quality is the offsetting economic variable: total 15–90-day NPLs were 4.9% and 90+ NPLs 7.3% in Q3, versus 4.8% and 6.9% in Q2. Management attributes part of the headline level to expansion in interest-earning products, but the reported deterioration remains factual. ([S5], financial highlights.)

### Industry structure and competitors

Brazil remains concentrated. Banco Central do Brasil reported 2025 CR4 shares of:

| Measure | CR4 |
|---|---:|
| Banking assets | 54.1% |
| Deposits | 55.3% |
| Credit | 57.1% |
| Card market | 58.1% |
| Non-payroll personal credit | 51.0% |

The four largest balance-sheet institutions were Caixa, Banco do Brasil, Itaú, and Bradesco, in differing order by measure. Traditional banking segments still represented 85.8% of assets, 87.8% of deposits, and 83.5% of credit. ([S7](https://www.bcb.gov.br/content/publications/financialstabilityreport/202605/fsrFullRep.pdf), pp.68–69, Tables 2.2.1–2.2.2.)

Nu’s principal competitors include:

- Itaú, Bradesco, Santander Brasil, Caixa, and Banco do Brasil in deposits and credit;
- Inter, C6, BTG/PAN, Mercado Pago, PicPay, PagBank, and Stone in digital banking and payments;
- XP and BTG in investments;
- cash, open Pix rails, embedded finance, and marketplace credit as substitutes.

Itaú’s Q3 2026 presentation reported R$1.544 trillion of credit, 23.6% ROE, 37.5% efficiency, and 12.7% CET1. Inter reported a 41.9% efficiency ratio. These reinforce the scale of incumbent and digital competition, but their definitions are not directly comparable with Nu’s managerial 19.3% ratio. ([S8](https://filemanager-cdn.mziq.com/published/42787847-4cf6-4461-94a5-40ed237dca33/ab92a7fe-f54b-42f6-831c-eafbd3ab79a9), p.2; [S9](https://s3.amazonaws.com/sec.irpass.cc/2728/0001864163-26-000089.htm), slide 28.)

Mercado Pago reported 93 million fintech monthly active users and almost US$18 billion of credit, while highlighting commerce data and lower acquisition costs from Mercado Libre’s marketplace. In Mexico it claimed more than 18 million MAUs and the position of largest digital bank. Nu claims that distinction with 16.6 million “customers.” The metrics differ, so neither claim establishes an apples-to-apples share lead. ([S10](https://investor.mercadolibre.com/open-file/pdf?file=aHR0cHM6Ly9odHRwMi5tbHN0YXRpYy5jb20vc3RvcmFnZS9tbC1jbXMtYmFja2VuZC9jbXMtZG9jdW1lbnRzLXByb2QvNWRiYmE5MTktNzIxYy00OTE2LWJiOTEtYzc2YTg3MTNmN2YwL2U4NTk0MzRjLTVkZDQtNGVhMi05ODljLWFkMjdhYjU4ZjRhYi9MZXR0ZXJfdG9fU2hhcmVob2xkZXJzLnBkZg%3D%3D), p.3; [S3], p.7.)

Entry requires licenses, capital, fraud controls, funding, risk data, compliance infrastructure, and customer trust. However, entry is demonstrably possible, and Pix/Open Finance reduce payment and data barriers. The market is therefore concentrated but contestable, not an uncontested efficient-scale market.

### Country position

- **Brazil:** Nu is a major consumer financial platform but does not disclose regulator-consistent shares of deposits, credit, or assets in its filings.
- **Mexico:** Nu began operating as a multiple bank on August 6, 2026. CNBV reported its August capital adequacy ratio at 16.09%, below the system’s 20.77% but above the minimum; capital adequacy is not market share. ([S2], Note 3; [S11](https://www.cnbv.gob.mx/SECTORES-SUPERVISADOS/BANCA-MULTIPLE/Prensa%20%20Sector%20Bancario/Comunicado%2021%20ICAP%20agosto%202026.pdf), p.2.)
- **Colombia:** Nu reported 3.0 million cardholders and the fourth-largest individual deposit base. Colombia’s financial regulator separately lists Nu among eight institutions with over 1.5 million active demand-deposit products, confirming scale but not the company’s precise rankings. ([S12](https://www.superfinanciera.gov.co/publicaciones/10115956/entidades-sujetas-a-prestar-el-servicio-de-ordenes-de-pago-o-transferencias-de-fondos-inmediatas/), entity list.)
- **United States/Global:** U.S. products launched through Lead Bank; the national-bank charter is only preliminary/conditional. Nu Global uses a stablecoin-based multicurrency model. These are early initiatives without disclosed unit economics.

## Management, capital allocation, governance, and ownership

### Current leadership

David Vélez remains founder, board chair, and global CEO. Robert Livingston became CFO in July 2026; Livia Chanes became CEO for Latin America; Cristina Junqueira leads growth and the U.S. business. CTO Eric Young resigned effective November 12, 2026; Vélez assumed interim oversight of Global Platforms while Nu searches for a successor. Any reliance on the 2025 20-F’s CFO/CTO list without these updates would be wrong. ([S3], p.4; [S13](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005000/nu20261023_6k.htm), exhibit 99.1.)

Management’s operating record includes revenue growth from US$1.698 billion in 2021 to US$15.775 billion in 2025 and a transition from losses to US$2.869 billion of parent net income. The unresolved record concerns credit performance through a full downturn and returns on newer countries and investments, which are hidden by one-segment reporting.

### Capital allocation

- Internal development capex rose to US$333.554 million in 2025 and US$305.881 million in 9M26; software is the majority of capex.
- Nu has not paid dividends and states an intention to retain earnings.
- In June 2026 the board authorized a US$1 billion repurchase program through June 2027. Through September, Nu bought 40.6596 million shares for US$500.393 million.
- **Derived:** average repurchase cost was US$12.3069 per Class A share. This is reported without comparison to the current market quote.
- Nu’s 18% Tyme investment had a US$89.620 million carrying amount at September 2026 and contributed a US$14.039 million share of loss in 9M26. Positive realized returns have not been demonstrated.
- Nu Invest-related goodwill and other goodwill totaled roughly US$409 million; no impairment was recorded.

The record is therefore strong on organic scale and profitability but not yet demonstrably successful for all acquisitions, venture investments, or geographic expansion. ([S1], cash flow, dividends, and acquisition notes; [S2], Notes 18 and 31.)

### Control and incentives

At year-end 2025, Vélez held approximately 903.124 million Class B shares, 88.3% of the Class B class, and 74.4% of total voting power. Cristina Junqueira held approximately 119.476 million Class B shares. A shareholder agreement grants founder approval rights over major debt, related-party transactions, strategy, dividends, M&A, asset dispositions, issuances, and senior compensation while the founder group retains the contractual voting threshold. ([S1], pp.193 and 203–205.)

Nu is a controlled company and foreign private issuer and uses Cayman governance practices in place of some NYSE requirements, including majority-independent-board and independent compensation/nominating provisions. This gives founders long-term decision continuity but weakens minority shareholders’ ability to change strategy or management. ([S1], Item 16G pp.242–243.)

Executive compensation is substantially equity-based, and 88% of employees had received equity awards by year-end 2025. This aligns employees with equity value but creates the filed SBC expense and dilution that must remain in owner earnings.

### Reporting and auditor

KPMG has audited Nu since 2018 and issued an unmodified opinion on the 2025 financial statements and internal control over financial reporting. The sole critical audit matter was the US$5.022 billion expected-credit-loss allowance, reflecting model and parameter judgment. The September 2026 statements received a review conclusion under IAS 34 rather than a full audit. No restatement or clawback issue was identified. ([S1], pp.F-3–F-6 and Item 15; [S2], p.2.)

Related-party customer cards, loans, and deposits are stated to be on ordinary terms. A director-linked incentive liability had fallen from US$0.926 million at December 2025 to nil at September 2026. ([S2], Note 28.)

## Regulation, litigation, and operating risk

### Regulation

Material constraints include:

- Brazil’s cap on total interest and charges for revolving and installment card debt at 100% of the original financed principal;
- regulation of interchange rates and Pix participation;
- mandatory Open Finance data sharing for large institutions;
- capital, leverage, liquidity, recovery-plan, conduct, anti-money-laundering, and deposit-insurance requirements;
- Mexico bank-capital and consumer-credit requirements;
- Colombia’s interest-rate ceiling;
- LGPD and corresponding Mexican, Colombian, U.S., and European privacy laws; GDPR penalties can reach the higher of €20 million or 4% of worldwide turnover;
- partner-bank and conditional-charter risk in the United States.

Because card interest and card fees were approximately 40% of 2025 revenue, card pricing regulation is economically material. Open Finance is double-edged: it aids customer acquisition while weakening proprietary-data and switching barriers. ([S1], pp.65–66, 108, 116, 120–121; [S2], Note 3.)

### Litigation and contingencies

At September 2026 Nu recorded US$44.032 million of provisions: US$29.155 million civil, US$9.594 million tax, and US$5.283 million labor. Possible but unprovided losses were US$9.898 million civil and US$5.195 million labor. Civil claims mainly concern NuAccount products and alleged damages, fees, and charges. These amounts are not currently material relative to TTM earnings, but customer-conduct claims can be leading indicators rather than merely settlement costs. ([S2], Note 25 pp.57–58.)

The US$133.551 million payment-institution ECL is more material as evidence of counterparty and control risk. The US$175.113 million advance to Brazil’s credit guarantee fund is an asset and not a current earnings charge. ([S2], Notes 16–17.)

## Outside views and contrary evidence

Outside evidence was used only to locate risks; it does not set assumptions or probabilities.

- Banco Central do Brasil’s Q3 2026 complaint ranking did not place Nubank among the ten highest complaint indices for institutions with more than four million customers—a favorable signal, although methodology and institution perimeter matter. ([S14](https://www.bcb.gov.br/meubc/registrar_reclamacao?nonamp=1%2F), Q3 2026 ranking.)
- São Paulo’s Procon recorded 2,277 Nubank complaints in 2024, up 110%, with a 21.8% solution rate versus 27.9% previously. Problems included charges, fraud, service, and app instability. The data are not normalized for Nubank’s customer growth, so they show an issue rather than a prevalence rate. ([S15](https://www.procon.sp.gov.br/wp-content/uploads/2025/03/Fundacao-Procon-SP-CRF-2024-Cadastro-Procon-SP.pdf), p.32.)
- A June 2026 erroneous customer notice referring to liquidation was denied by both Nu and the central bank as an operational mistake. No financial loss was established, but it is relevant to trust and operational controls. ([S16](https://elpais.com/america/2026-06-12/nubank-niega-que-este-en-proceso-de-cierre-tras-enviar-por-error-un-mensaje-con-esa-informacion-a-clientes.html), June 12, 2026.)
- Reddit complaints about fraud disputes and bot-driven support corroborate the topic identified by Procon but are anecdotes, not verified incidence data. ([S17](https://www.reddit.com/r/investimentos/comments/1tus56n/quero_sair_do_nubank_qual_banc%C3%A3o_escolher/), thread retrieved below.)
- Indeed’s 44 self-selected reviews averaged 4.3/5 overall but only 3.6 for management and 3.9 for job security. The sample is too small and selected to establish culture or retention. ([S18](https://www.indeed.com/cmp/Nubank/reviews?fcountry=ALL), review summary.)
- Safra’s sell-side preview raised cost-of-credit and operating-cost pressure as topics. No estimate or price target was used. The subsequent filed data independently confirm higher Q3 ECL and operating expense, while also showing continued profitability. ([S19](https://apiext-bi.safra.com.br/apl-api-download-documentos-rdv/documento/PROSPECT-37125.PDF), pp.2–3; [S2], income statement.)

## Source register

Every source was read beyond search snippets. Retrieval times are America/Chicago on November 15, 2026.

| ID | Publisher and document | Precise locator | Retrieved |
|---|---|---|---|
| S1 | Nu Holdings/SEC, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm), filed Apr. 8, 2026 | Cover; Items 4, 5, 6, 9.C, 10, 15, 16G; pp.F-3–F-15; Notes 10, 29, 30, 34 | 01:42 CST; rechecked 02:00 |
| S2 | Nu Holdings/SEC, [9M 2026 interim financial statements](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm), filed Nov. 12, 2026 | pp.2–12; Notes 3, 9–12, 16–18, 23–26, 28, 31, 33 | 01:43 CST; rechecked 02:01 |
| S3 | Nu Holdings/SEC, [Q3 2026 earnings presentation](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005275/nu20261112_6k.htm) | pp.4, 6–26 and non-IFRS appendix | 01:44 CST; rechecked 02:01 |
| S4 | Nu Holdings/SEC, [2022 Form 20-F](https://www.sec.gov/Archives/edgar/data/1691493/000129281423001671/nuform20f_2022.htm) | MD&A pp.210–213; pp.F-7, F-13–F-14; Notes 1, 6, 10 | 01:45 CST; rechecked 02:00 |
| S5 | Nu Holdings, [Q3 2026 financial-results release](https://nu.com/en/newsroom/company/nu-holdings-ltd-reports-third-quarter-2026-financial-results) | Financial and business highlights | 02:02 CST |
| S6 | Nu Holdings/SEC, [U.S. launch Form 6-K](https://www.sec.gov/Archives/edgar/data/1691493/000129281426004518/nu20260909_6k.htm) | Exhibit 99.1 | 01:48 CST |
| S7 | Banco Central do Brasil, [Financial Stability Report, May 2026](https://www.bcb.gov.br/content/publications/financialstabilityreport/202605/fsrFullRep.pdf) | pp.68–69, Tables 2.2.1–2.2.2 | 01:49 CST |
| S8 | Itaú Unibanco, [Q3 2026 presentation](https://filemanager-cdn.mziq.com/published/42787847-4cf6-4461-94a5-40ed237dca33/ab92a7fe-f54b-42f6-831c-eafbd3ab79a9) | p.2 | 01:50 CST |
| S9 | Banco Inter/SEC, [Q3 2026 presentation](https://s3.amazonaws.com/sec.irpass.cc/2728/0001864163-26-000089.htm) | Slide 28 | 01:50 CST |
| S10 | MercadoLibre, [Q3 2026 shareholder letter](https://investor.mercadolibre.com/open-file/pdf?file=aHR0cHM6Ly9odHRwMi5tbHN0YXRpYy5jb20vc3RvcmFnZS9tbC1jbXMtYmFja2VuZC9jbXMtZG9jdW1lbnRzLXByb2QvNWRiYmE5MTktNzIxYy00OTE2LWJiOTEtYzc2YTg3MTNmN2YwL2U4NTk0MzRjLTVkZDQtNGVhMi05ODljLWFkMjdhYjU4ZjRhYi9MZXR0ZXJfdG9fU2hhcmVob2xkZXJzLnBkZg%3D%3D) | p.3 | 01:50 CST |
| S11 | Mexico CNBV, [Capitalization index, August 2026](https://www.cnbv.gob.mx/SECTORES-SUPERVISADOS/BANCA-MULTIPLE/Prensa%20%20Sector%20Bancario/Comunicado%2021%20ICAP%20agosto%202026.pdf) | p.2 institution table | 01:51 CST |
| S12 | Colombia Superintendencia Financiera, [Immediate-payment participant list](https://www.superfinanciera.gov.co/publicaciones/10115956/entidades-sujetas-a-prestar-el-servicio-de-ordenes-de-pago-o-transferencias-de-fondos-inmediatas/) | Entities exceeding 1.5 million active products | 01:51 CST |
| S13 | Nu Holdings/SEC, [CTO transition Form 6-K](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005000/nu20261023_6k.htm) | Exhibit 99.1 | 01:55 CST |
| S14 | Banco Central do Brasil, [Complaint ranking](https://www.bcb.gov.br/meubc/registrar_reclamacao?nonamp=1%2F) | Q3 2026, institutions over four million customers | 01:52 CST |
| S15 | Fundação Procon-SP, [2024 complaint register](https://www.procon.sp.gov.br/wp-content/uploads/2025/03/Fundacao-Procon-SP-CRF-2024-Cadastro-Procon-SP.pdf) | p.32 | 01:52 CST |
| S16 | El País, [Nu denies liquidation after erroneous notice](https://elpais.com/america/2026-06-12/nubank-niega-que-este-en-proceso-de-cierre-tras-enviar-por-error-un-mensaje-con-esa-informacion-a-clientes.html) | June 12, 2026 article | 01:53 CST |
| S17 | Reddit r/investimentos, [customer-support discussion](https://www.reddit.com/r/investimentos/comments/1tus56n/quero_sair_do_nubank_qual_banc%C3%A3o_escolher/) | Thread and comments; anecdotal | 01:53 CST |
| S18 | Indeed, [Nubank employee reviews](https://www.indeed.com/cmp/Nubank/reviews?fcountry=ALL) | Aggregate ratings and recent reviews | 01:53 CST |
| S19 | Banco Safra, [Nu Q3 2026 preview](https://apiext-bi.safra.com.br/apl-api-download-documentos-rdv/documento/PROSPECT-37125.PDF) | pp.2–3; used only as an outside lead | 01:53 CST |

## Required consolidated tables

### Baseline

US$ millions. **D** means derived as FY2025 + 9M26 − 9M25. Working capital is presented as a positive investment/use of cash.

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 15,774.741 | 16,301.539 | 11,088.875 | **20,987.405 D** |
| Net income attributable to parent/common | 2,868.892 | 3,023.091 | 1,976.514 | **3,915.469 D** |
| D&A | 97.968 | 120.553 | 69.962 | **148.559 D** |
| Capex: PP&E plus intangibles | 340.769 | 344.728 | 278.162 | **407.335 D** |
| Filed working-capital investment | 11,078.669 | 16,636.040 | 7,364.267 | **20,350.442 D** |
| SBC expense | 329.456 | 330.852 | 253.074 | **407.234 D** |
| Net borrowing | 2,290.717 | 357.965 | 1,009.417 | **1,639.265 D** |
| Mechanical owner cash | — | — | — | **(15,054.484) D; not economically suitable without replacing bank WC** |

Sources: S1 pp.F-7, F-14–F-15 and Note 10; S2 pp.3–12 and Notes 10 and 24.

### Segments

Nu reports one operating and reportable segment. Profit before income tax is the closest filed segment-profit measure; no unallocated-cost line exists.

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Consolidated Nu—one reportable segment | 15,774.741 | 11,517.075 | 3,868.419 PBT | 2,795.198 PBT |
| Unallocated costs | Not separately disclosed | Not separately disclosed | Not separately disclosed | Not separately disclosed |

Source: S1, Note 34 pp.F-97–F-98 and statements of income p.F-7.

### Moats

All apply to the whole company because Nu has one reportable segment. “Outcome-dependent” means the barrier exists now, but durability beyond ten years depends on resisting the named erosion channels.

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Direct deposit franchise | Whole company | Structural funding advantage | Funding at 87% of local interbank benchmarks and sufficient available funding to support the credit book | US$47.5bn installed direct deposit base, regulated deposit-taking entities, primary-account relationships, and customer trust; 62% primary-bank rate in mature Brazil cohorts | Deposit repricing or run, trust loss, rivals matching rates/service, insurance or capital-rule change | Outcome-dependent |
| Branchless operating system | Whole company | Cost advantage | US$1.10 monthly cost to serve and 19.3% efficiency, freeing more revenue before credit/funding costs | Installed NuCore/cloud architecture, automated processes, no legacy branch estate, and demonstrated operation at over 140m customers | Digital rivals reproduce the economics; compliance, service, country, or technology complexity raises unit cost | Outcome-dependent |
| Nubank customer preference | Whole company | Brand, trust and reputation | Organic acquisition, low churn, engagement, deposits, and cross-sell without equivalent paid acquisition | Demonstrated preference: 71% organic Brazil acquisition, 0.1% monthly net churn, mature-customer primary-bank usage | Fraud/service failures, complaints, operational errors, credit conduct problems, or rival preference parity | Outcome-dependent |
| Customer repayment and transaction histories | Whole company | Proprietary data and evidence base | Better limit setting, pricing, collections, and “low-and-grow” underwriting for thin-file customers | Longitudinal proprietary behavior across a very large customer base and time required to observe repayment through cycles | Open Finance commoditizes data; Mercado Pago/incumbents build equal datasets; model failure or technology change | Outcome-dependent |
| Existing banking/payment licences | Whole company | Regulatory and reimbursement standing | Legal ability to accept deposits, issue cards, lend, and participate directly in regulated systems | Granted licences, capital, compliance systems, and regulatory operating history | Revocation, material rule change, price control, or migration to a model where the licence no longer matters | Structural, but narrow: incumbents already possess equivalent standing |

The moats are related and must not be valued independently without controlling for overlap. Brand helps create the deposit franchise; deposits contribute to funding economics; data and cost systems support engagement and credit economics.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 142.6m customers, growth, retention, margins, and market rankings | Result mistaken for cause | Evidence for the underlying brand, cost, data, or funding mechanisms; otherwise scale/probability inputs |
| Product breadth and recurring account usage | Cushion or diversification | Earnings resilience and outcome assumptions |
| No annual fee, fast app, product design, and service quality | Product merit that competitors can match | Acquisition, retention, and execution assumptions |
| Switching costs | Monetary and contractual switching costs are low; Pix and Open Finance facilitate multi-banking | Retention risk and outcome probability |
| Network effects | Nu uses Mastercard and Pix networks open to other institutions; adding a Nu user does not uniquely improve the network for other Nu users | Nowhere as a terminal moat |
| Brazil/Mexico/Colombia TAM and unmet need | Market opportunity attracts entrants | Outcome probability and growth assumptions |
| U.S., Nu Global, and further country expansion | Contingent or unproven; U.S. charter is conditional and unit economics are undisclosed | Outcome probability, capital needs, and execution risk |
| AI, engineering talent, culture, and R&D spending | Capability claims without a separately demonstrated result rivals cannot match | Execution assumptions |
| US$9.9bn capital position and liquidity | Cushion that buys time but does not block competitors | Funding and downside resilience; not a separate asset under the current judgment |
| Mastercard, cloud providers, Lead Bank, deposit insurance, and government payment rails | Support rivals can obtain; several are supplier dependencies | Supplier and operational risk |
| First-mover status and incumbents’ legacy systems | Head start or rival weakness; digital rivals and incumbent investment already exist | Outcome probability |
| “Largest digital bank” claims | Definition-dependent result; Nu customers and Mercado Pago MAUs are not comparable | Open question, not a moat |
| Nu’s low credit-card NPL relative to selected peer income bands | Current product result, partly management-selected and not a protected mechanism | Underwriting evidence and credit-risk assumptions |
| Counter-positioning against branch banks | Incumbents and other digital banks are already copying digital/no-fee products; no continuing inability to respond is evidenced | Nowhere unless later evidence establishes incumbent self-cannibalization |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can Nu deepen credit without sacrificing through-cycle returns? | Q3 total 15–90 NPL rose to 4.9% and 90+ to 7.3%; risk-adjusted NIM was 12.1%; ECL is the auditor’s critical audit matter. S1, S3, S5. | Regulator-consistent vintage losses, recoveries, pricing, risk-adjusted margin, and capital returns through recession and normalization |
| What do Mexico and Colombia earn after credit losses, funding, overhead, tax, and capital? | Customer and product growth is disclosed, but the company reports one segment and no country P&L. S1 Note 34; S3 pp.7–9. | Audited country P&Ls, CAC, ARPAC, ECL, deposits, allocated overhead, and regulatory capital |
| Is the cost advantage durable during global expansion and the CTO transition? | Cost to serve and efficiency are low, but Q4 costs are expected to rise and the CTO departed. S3, S5, S13. | Comparable cost definitions by country/product, service-quality data, platform uptime, and post-transition delivery |
| Is 87%-of-benchmark deposit funding durable? | Large direct deposit base and primary usage support it; switching is easy and competitors can pay higher rates. S1, S3. | Cohort deposit retention, beta/rate sensitivity, stress outflows, and competitor-adjusted pricing |
| Is proprietary data still differentiated under Open Finance? | Nu has long customer histories, but data portability is mandated and Mercado Pago has commerce data. S1; S10. | Matched-cohort approval, default, loss, and pricing performance versus peers after controlling for borrower mix |
| How much of regulatory capital and holdco cash is truly distributable? | Company reports US$3.6bn regulatory excess and US$2.1bn holdco assets but no entity-level dividend capacity. S2; S3 p.25. | Entity capital ratios, stress buffers, local dividend restrictions, planned growth capital, and upstream history |
| Who actually leads Mexico digital banking? | Nu reports 16.6m customers; Mercado Pago reports over 18m MAUs. Definitions conflict. S3; S10. | CNBV-consistent active accounts, deposits, assets, credit, and primary-account shares |
| Will card-price regulation materially compress economics? | Card interest and fees were about 40% of 2025 revenue; Brazil caps total revolving/installment charges. S1. | Product-level yields, balances, fees, losses, and customer behavior after full rule seasoning |
| Are U.S. and Nu Global launches scalable without consuming the current cost/funding advantage? | Partner-bank launch and stablecoin account are live, but no unit economics are disclosed and the U.S. charter is conditional. S5; S6. | Final charter outcome, partner economics, CAC, engagement, credit losses, compliance cost, and capital requirements |
| Are customer-service and fraud-resolution weaknesses becoming structural brand erosion? | Procon complaints and operational incidents identify the topic; BCB’s large-institution complaint ranking is more favorable. S14–S17. | Complaints per active customer, resolution time, fraud loss, ombudsman outcomes, churn after incidents, and consistent regulator datasets |