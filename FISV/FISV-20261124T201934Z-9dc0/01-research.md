# Fiserv, Inc. (NASDAQ: FISV) — research stage

**Valuation date:** November 24, 2026, read from the local shell.  
**Financial cutoff:** September 30, 2026; TTM means the twelve months then ended.  
**Units:** USD millions unless stated otherwise.

This stage establishes facts and valuation-relevant uncertainties; it does not assign scenarios, probabilities, or fair value.

## Method and evidence conventions

- **Sourced:** reported directly in a filing, regulator record, or company filing exhibit.
- **Derived:** calculated from sourced inputs.
- **Judgment:** interpretation where the primary evidence is incomplete.
- TTM values equal FY2025 plus 9M2026 less 9M2025.
- The calculations, including a decimal-arithmetic check, TTM bridge, debt aggregation, and approximate unit economics, are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/FISV/FISV-20261124T201934Z-9dc0/workings/01-research-baseline.ps1).

## Security and share count

The legal issuer is **Fiserv, Inc.**, a Wisconsin corporation. The security denoted by FISV is its single class of **common stock, $0.01 par value**, listed on the **Nasdaq Stock Market**. The company transferred from the NYSE, where it had traded as FI, to Nasdaq under FISV effective November 11, 2025. [Fiserv 2026 Q3 Form 10-Q, cover and p. 1](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm); [Fiserv October 28, 2025 Form 8-K, Item 3.01](https://www.sec.gov/Archives/edgar/data/798354/000119312525254670/d17957d8k.htm).

There were **532.048 million legal shares outstanding on October 30, 2026**. Because the Q3 GAAP loss made equity awards anti-dilutive, GAAP diluted weighted-average shares were only 531.8 million and excluded 7.1 million restricted-stock units. Management’s adjusted diluted count was **533.6 million**. I use **533.6 million as the current economically diluted modeling count**—a judgment—while retaining 532.048 million as the legal count. A precise point-in-time treasury-stock-method calculation is not disclosed. [2026 Q3 Form 10-Q, cover and Note 15, pp. 28–29](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm); [Q3 2026 earnings release, p. 7](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

## Financial baseline and normalization

Fiserv’s reported history through 2025 was profitable and cash-generative, but its 2026 results are materially weaker:

- Nine-month 2026 revenue fell 2% to $15.515 billion; organic revenue fell 3%.
- Merchant revenue fell 1% and Financial revenue fell 4%.
- Merchant operating margin declined from 35.3% to 28.4%; Financial declined from 46.3% to 38.3%.
- Operating cash flow fell 25% to $3.094 billion, while capex rose to $1.438 billion.
- TTM GAAP operating loss was $2.270 billion and TTM net loss was $3.923 billion, principally because of a $6.452 billion noncash goodwill impairment. [2026 Q3 Form 10-Q, MD&A pp. 42–47](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm); [Q3 2026 earnings release, pp. 1–2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

### Operating normalization

The exact TTM company-adjusted operating-income bridge is:

| Bridge | Amount |
|---|---:|
| GAAP operating loss | $(2,270) |
| Goodwill impairment | +6,452 |
| One Fiserv expenses | +560 |
| Severance | +219 |
| Merger and integration | +95 |
| Acquired-intangible amortization | +1,233 |
| Net disposition and other asset activity | −98 |
| **Company-adjusted operating income** | **$6,191** |

TTM adjusted revenue was $19.390 billion, implying a **31.9% adjusted operating margin**, down from 37.4% in FY2025 and 39.4% in FY2024. These are derived from company-reported periods. [FY2025 earnings release, financial-results reconciliation pp. 8–10](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm); [Q3 2026 earnings release, pp. 8–10](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

That $6.191 billion is a useful management-defined proxy, not a conclusion about sustainable earnings:

- Acquired-intangible amortization is noncash but relates to assets that generate current revenue and must eventually be replaced.
- Transformation, merger, and severance exclusions have recurred for several years.
- The adjusted measure does not remove all unusual costs: for example, the $68 million leased-facility impairment remained in 2026 operating expense.
- Lower high-margin data, analytics, and license sales and higher distribution-partner payments may be persistent mix or competitive effects rather than one-offs.

Other significant historical normalization items were:

- **2025:** $59 million merger/integration, $86 million One Fiserv, $79 million severance, $1.304 billion acquired-intangible amortization, $52 million incremental executive compensation, $39 million Argentine-peso devaluation, a $120 million operating gain on asset/business dispositions, and a $68–74 million investment-sale gain.
- **2024:** $81 million merger/integration, $157 million severance, $1.420 billion adjusted acquired-intangible amortization, a $635 million equity-method impairment, and a $147 million pension-settlement charge.
- **2023:** a $167 million operating gain on sale/distribution of assets.

The annual values and adjusted reconciliations are sourced from the 2025 10-K and FY2025 earnings release. [Fiserv 2025 Form 10-K, financial statements pp. 47–51](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [FY2025 earnings release, pp. 7–9](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm).

### Goodwill impairment as operating evidence

The $6.452 billion impairment was triggered by sustained share-price and market-capitalization declines. It comprised $3.692 billion in Merchant and $2.760 billion in Financial, leaving $30.953 billion of goodwill. The impairment models used discount rates of 14%–18%, revenue CAGRs of 1%–8%, and terminal growth of 0%–4%. One unimpaired Financial reporting unit had only about a 10% fair-value cushion, and management states that further deterioration could cause additional impairment. The charge is noncash, but the assumptions and remaining cushions are evidence that prior acquisition economics and expected future cash flows were revised downward. [2026 Q3 Form 10-Q, Note 1 pp. 8–10 and Note 6 p. 15](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Reinvestment and cash conversion

Capex includes purchased and internally developed software and other intangibles. Gross software-development costs capitalized were approximately $1.1 billion in 2025, $942 million in 2024, and $870 million in 2023; these amounts are already included in capex and must not be added again. Fiserv does not separately disclose total expensed R&D or split capex into maintenance and growth. [2025 Form 10-K, Note 6 p. 67 and segment footnote pp. 90–91](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Additional software and intangibles obtained through financing arrangements were $578 million in 2025, $151 million in 2024, $188 million in 2023, and a derived $194 million TTM. These are noncash at initial recognition but create future financing cash requirements. [2025 Form 10-K, supplemental cash-flow information p. 59](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, Note 16 p. 29](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Merchant and settlement-anticipation advances consumed $636 million in 2025 and $801 million in 2024. The derived TTM figure is a $205 million net release, reflecting repayments, receivable sales, and a change from net to gross presentation. It is therefore not a clean indicator of normalized reinvestment. Fiserv also began selling merchant-cash-advance receivables to third parties in May 2026; those arrangements can be terminated at the purchasers’ discretion. [2026 Q3 Form 10-Q, Note 1 pp. 6–7 and MD&A pp. 47–48](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## Debt and capital structure

At September 30, 2026, Fiserv had:

- $1.254 billion of current debt and finance obligations;
- $25.809 billion of long-term debt and financing obligations;
- $545 million of unrestricted balance-sheet cash; and
- **$26.518 billion derived net debt**.

Settlement cash is excluded from net debt because it is held for merchants and matched by settlement obligations. [2026 Q3 Form 10-Q, balance sheet p. 3 and Note 1 p. 6](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Contractual debt profile

The senior-note amounts below are the filing’s USD translated/carrying face amounts:

| Maturity or instrument | Amount | Relevant timing |
|---|---:|---|
| Current foreign lines of credit | $641 | Various short-term maturities |
| Current finance/other financing obligations | 613 | Within one year |
| Senior notes due 2027 | 1,803 | March, June, July |
| Senior notes due 2028 | 3,452 | March, June, August, October |
| Senior notes due 2029 | 3,000 | July |
| Senior notes due 2030 | 2,988 | March, June, July, October |
| Senior notes due 2031 | 3,106 | February, March, May, July |
| Senior notes due 2032 | 880 | June |
| Senior notes due 2033 | 2,200 | March, August |
| Senior notes due 2034 | 2,219 | March, June, August |
| Senior notes due 2035 | 1,000 | August |
| Senior notes due 2036 | 738 | June |
| Senior notes due 2049 | 1,006 | July |
| USD and euro commercial paper | 1,610 | Normally one day to four months; classified long-term because of refinancing intent and revolver capacity |
| Revolver borrowing | 240 | Facility matures August 2030 |
| Long-term finance/other obligations | 1,808 | Various |

The three 2027 note issues are contractually due in 2027 even though Fiserv classifies them as long-term based on intent and ability to refinance. Fiserv’s $8 billion revolver had $4.3 billion available after designated backstops and commitments. Reported variable-rate borrowings were $2.491 billion at a 7.082% weighted rate; another $1.5 billion of fixed-rate notes had been economically converted to floating through swaps. The revolver covenant limits adjusted consolidated indebtedness to 3.75 times the defined earnings measure, and Fiserv reported compliance. [2026 Q3 Form 10-Q, Note 10 pp. 21–24 and MD&A pp. 48–50](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Fiserv also guarantees $262 million of Sagent debt through March 2030. The booked guarantee liability is small, but the full guaranteed amount is a contingent claim. [2026 Q3 Form 10-Q, Note 8 pp. 19–20](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## How the business works

Eighty percent of 2025 revenue was processing and services revenue, principally account- and transaction-based fees under multi-year contracts; product revenue comprised the remaining 20%. Company filings characterize renewals as generally high but do not disclose a consolidated gross or net retention rate. Corporate and Other revenue is mainly postage reimbursement and is excluded from adjusted revenue. [2025 Form 10-K, Business pp. 1–5 and Note 3 p. 63](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

### Merchant

**Small Business** provides merchant acquiring, Clover POS hardware, payment processing, SaaS and vertical business-management tools, merchant working capital, and value-added services. Revenue is driven by merchant locations, payment volume and transactions, processing price/take rate, software and service attachment, hardware sales, and financing income.

**Enterprise** provides Commerce Hub, gateways and orchestration, e-commerce and omnichannel acceptance, authorization optimization, fraud and chargeback services, stored value, gift and loyalty programs, bill collection, and pay-by-bank. Revenue depends on processed volume, new enterprise clients, approval/fraud products, and value-added-service penetration.

**Processing** serves banks, joint ventures, ISOs, and resellers that own the merchant relationship. Its economics depend on partner portfolios, volume, contract pricing, and revenue-sharing terms. Distribution is through direct sales, banks, ISVs, ISOs, agents, joint ventures, and referral/revenue-sharing alliances. [2025 Form 10-K, Business pp. 2–3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Small Business generated $6.795 billion in 2025 revenue, Enterprise $2.256 billion, and Processing $1.089 billion. Small Business increased by $438 million from 2024; Enterprise by $93 million; Processing declined by $22 million. In 9M2026, Merchant revenue declined $100 million. Management attributed the decline principally to $128 million less Argentina anticipation revenue, lower data/analytics and hardware sales, partly offset by global volume and Clover growth. Higher distribution-partner payments also reduced margin. [2025 Form 10-K, Note 3 pp. 62–63](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, MD&A pp. 43–45](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Financial

**Digital Payments** supplies debit processing, STAR and Accel network services, ACH, wire and instant payments, turnkey Zelle, account-to-account transfers, bill pay, card controls, and fraud/security services. Revenue drivers include accounts, transaction volume, payment-rail mix, and attached services. Electronic bill pay is declining while account-to-account payments are growing.

**Issuing** supplies credit and prepaid processing, authorization and posting, card production, government payments, digital wallets/tokenization, and other cardholder services. Revenue depends on accounts on file, transactions, platform and license sales, and value-added attachment.

**Banking** provides core loan and deposit processing, digital banking, risk/financial management, professional services, and check processing. Revenue is driven by core clients and accounts, retention, product attachment, conversions, and license and implementation activity. Financial-institution consolidation can eliminate clients or cause an acquired bank to migrate to another core.

Digital Payments generated $3.945 billion in 2025 revenue, Issuing $3.284 billion, and Banking $2.435 billion. In 9M2026, Financial revenue declined $314 million; management attributed the decline to lower data/analytics and license revenue across Digital Payments and Banking. [2025 Form 10-K, Business pp. 3–5 and Note 3 pp. 62–63](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, MD&A pp. 43–45](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Approximate unit economics

The following are derived from rounded, company-reported 2025 Investor Day statistics and are directional rather than true contribution economics:

| Approximate measure | Derived result |
|---|---:|
| Clover revenue per merchant | $3,667 |
| Clover GPV per merchant | $333,333 |
| Clover revenue / GPV | 1.10% |
| Total Fiserv SMB revenue per merchant | $2,519 |
| Total Fiserv SMB GPV per merchant | $370,370 |
| Total Financial revenue per disclosed client | $1.61 million |
| Banking revenue per disclosed client | $0.70 million |

The inputs were approximately 0.9 million Clover merchants, $300 billion Clover GPV and $3.3 billion revenue; 2.7 million total Fiserv SMB merchants, $1.0 trillion GPV and $6.8 billion revenue; more than 6,000 Financial clients; and more than 3,500 Banking institutions. The ratios mix processing, hardware, SaaS, financing, license, and service revenue. Fiserv does not disclose per-client contribution margin, acquisition cost, cohort retention, or support cost, so genuine unit profitability cannot be established. [Fiserv 2026 Investor Day, slides “Clover and SMB,” “Financial Solutions—Who We Serve,” and “Banking at a Glance”](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm).

## Industry and competitive position

The addressable transaction base is growing, though at a slower rate in some rails. The Federal Reserve estimates that U.S. noncash payments reached **236.6 billion transactions in 2024**, growing 4.9% annually from 2021. Cards represented 187.7 billion transactions; debit reached 120.6 billion and grew 4.1% annually. ACH handled $104.06 trillion and grew 3.3% by transaction count and 3.5% by value. [Federal Reserve Board, *2025 Federal Reserve Payments Study—National Payment Volumes, Key Findings and Table 1*](https://www.federalreserve.gov/paymentsystems/frps_cy2015_24_topline.htm).

Fiserv estimates a $290 billion Merchant TAM and $140 billion Financial TAM using a proprietary methodology combining internal data and McKinsey data. These are company estimates, not independently reproducible market measurements. It also reports:

- $4.6 trillion annual merchant GPV and more than 300 billion transactions;
- 3.9 million SMB ecosystem locations;
- more than 1,000 merchant-bank, 3,000 ISO, and approximately 2,000 ISV partners;
- 1.8 billion issuer accounts and 339 million deposit and loan accounts;
- approximately 35% of U.S. GPV; and
- more than 6,000 Financial clients.

These scale and market-position assertions are self-reported and partly based on Fiserv analysis. [Fiserv 2026 Investor Day, slides “Who We Are,” “Unmatched Scale,” and “Merchant Solutions—Scale”](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm).

Competition is fragmented and includes integrated payment processors, merchant acquirers, bank-technology providers, card networks, ISOs, ISVs, fintech and large technology companies, cooperative processors, and client-built systems. Scale alone is not proof of a moat: 2026 margins fell despite Fiserv’s scale, and clients can renegotiate, insource, consolidate, or switch at renewal. [2025 Form 10-K, Business pp. 6–7 and Risk Factors pp. 11–13](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

## Customers, distribution, and suppliers

Fiserv serves merchants, banks, credit unions, fintechs, enterprises, governments, and public-sector entities. In 2025, 84% of revenue came from the U.S. and Canada and 16% internationally. The filing does not quantify the revenue share of its largest customer, so customer concentration cannot be established from the current disclosure. [2025 Form 10-K, Business pp. 1–2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Important dependencies include:

- bank, ISO, ISV, agent, and joint-venture distribution partners;
- Visa, Mastercard, Nacha, and other network memberships and rules;
- financial and telecommunications networks;
- data centers, hosting, servers, mainframes, microchips, and third-party POS-device manufacturing;
- third-party capital purchasers for some merchant advances.

Alliance contracts are fixed term and may terminate early. The Wells Fargo Merchant Services joint venture, for example, was not renewed and expired in April 2025. Network-fee increases may have to be absorbed if Fiserv cannot reprice customers, directly pressuring margin. [2025 Form 10-K, Resources p. 6 and Risk Factors pp. 12–17](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, MD&A p. 48](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## Management, incentives, and capital allocation

Takis Georgakopoulos became CEO on June 14, 2026 after Michael Lyons resigned. Georgakopoulos joined Fiserv in 2024 after leading J.P. Morgan’s global payments business. Dhivya Suryadevara is President and Paul Todd has been CFO since October 31, 2025. Lyons had served as CEO only since May 2025, so Fiserv had three CEO holders across approximately thirteen months—material execution and continuity evidence. [2025 Form 10-K, executive officers pp. 24–25](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Fiserv June 12, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/798354/000119312526270336/d153349d8k.htm).

The current CEO’s package includes $1.3 million base salary, a cash target equal to 200% of salary, and a $18.6 million target annual equity award. The planned 2027 equity mix is 60% three-year PSUs and 40% three-year RSUs. This provides partial performance alignment, although the filing does not yet disclose the 2027 PSU metrics or thresholds. [June 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/798354/000119312526270336/d153349d8k.htm).

The One Fiserv program targets improved service, Clover development, platform modernization, AI-enabled productivity, and capital discipline. Project Elevate’s claimed savings target was raised from $500 million to $1 billion in November 2026, but no audited gross-to-net savings bridge is available. During 9M2026 Fiserv had already excluded $487 million of One Fiserv expense from adjusted earnings. [Q3 2026 earnings release, pp. 1–2 and 8–10](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

Capital allocation has been aggressive:

- 2025 repurchases were $5.6 billion versus $6.062 billion CFO and $4.44 billion company-defined free cash flow.
- Eight 2025 acquisitions cost $857 million in aggregate consideration; cash acquisitions were $820 million.
- Purchases of remaining noncontrolling interests consumed another $436 million.
- Only $300 million of shares were repurchased in 9M2026, with none in Q3; management planned $500 million in Q4.
- The company does not pay a regular dividend and says operating cash is directed primarily to capex, advances, acquisitions, debt repayment, and repurchases.

This history makes the balance between repurchases, deleveraging, and operational reinvestment important. [2025 Form 10-K, cash flows pp. 51 and 59](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, MD&A pp. 47–48](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## Regulation, litigation, and investigations

Fiserv is a significant service provider under the Bank Service Company Act and is examined by the Federal Reserve, FDIC, OCC, and FFIEC agencies. Regulation II affects debit interchange and routing. Subsidiaries hold payment-institution, e-money, trust, and money-transmitter permissions, including a Georgia Merchant Acquirer Limited Purpose Bank. Visa, Mastercard, Nacha, PCI, privacy, cybersecurity, GLBA, HIPAA, FCRA, state privacy, GDPR, and related international rules can change permissible pricing, require investment, impose capital obligations, or suspend processing rights. GDPR penalties can reach the greater of the specified statutory amount or 4% of global revenue. [2025 Form 10-K, Government Regulation pp. 7–9](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

At September 30, 2026, Fiserv had a $14 million accrual for legal proceedings. Management does not expect current proceedings to have a material effect, but that is management’s assessment, not an independently established maximum loss. [2026 Q3 Form 10-Q, Note 17 pp. 29–30](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Material unresolved proceedings include:

- An amended securities class complaint covering February 6, 2024–October 28, 2025 alleges misleading statements concerning Clover growth and Argentina’s effect on organic growth. Defendants moved to dismiss in August 2026. The allegations are not established facts.
- Federal and state derivative cases and shareholder demands track similar allegations; the filed cases are stayed pending the class-action dismissal decision.
- Since November 2025, the SEC Enforcement Division and the U.S. Attorney’s Office for the Southern District of New York have requested information concerning 2025 earnings guidance. Fiserv says it is cooperating.
- Fiserv states that the outcome and potential liability cannot presently be predicted.

[2026 Q3 Form 10-Q, Note 17 pp. 29–30](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## Current management benchmark, not a forecast

In February 2026 management expected 1%–3% organic growth and $8.00–$8.30 adjusted EPS. By November, guidance was **(1)% to 0% organic growth and $7.20–$7.40 adjusted EPS**. The reset, together with the goodwill impairment and margin decline, is primary evidence that the operating baseline changed during 2026. The next stage should not automatically revert to the earlier Investor Day medium-term targets. [FY2025 earnings release, pp. 1–2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm); [Q3 2026 earnings release, pp. 1–2](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

## Source register

All sources below were retrieved November 24, 2026.

1. **SEC / Fiserv, *Form 10-Q for quarter ended September 30, 2026*** — cover; financial statements pp. 1–5; Notes 1, 3, 6, 8, 10, and 15–18; MD&A pp. 42–50. [Filing](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).
2. **SEC / Fiserv, *2025 Form 10-K*** — Business pp. 1–9; Risk Factors pp. 10–23; MD&A pp. 28–45; financial statements pp. 47–93; Notes 3, 6, 10, and 17; segment note pp. 88–91. [Filing](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).
3. **SEC / Fiserv, *Third Quarter 2026 Results*** — operating results pp. 1–2; GAAP and non-GAAP reconciliations pp. 6–15. [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).
4. **SEC / Fiserv, *Fourth Quarter and Full Year 2025 Results*** — pp. 1–3 and financial reconciliations pp. 6–15. [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm).
5. **SEC / Fiserv, *2026 Investor Day Presentation*** — slides headed “Who We Are,” “Unmatched Scale,” “Clover and SMB,” “Financial Solutions—Who We Serve,” and Banking, Digital Payments, and Issuing “At a Glance.” Company market/TAM and operating statistics remain self-reported. [DEFA14A exhibit](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm).
6. **SEC / Fiserv, *June 12, 2026 Form 8-K*** — Item 5.02, CEO appointment and compensation. [Filing](https://www.sec.gov/Archives/edgar/data/798354/000119312526270336/d153349d8k.htm).
7. **SEC / Fiserv, *October 28, 2025 Form 8-K*** — Items 3.01 and 5.02, exchange transfer and executive appointments. [Filing](https://www.sec.gov/Archives/edgar/data/798354/000119312525254670/d17957d8k.htm).
8. **Federal Reserve Board, *2025 Federal Reserve Payments Study—National Payment Volumes*** — Key Findings and Table 1. [Primary regulator data](https://www.federalreserve.gov/paymentsystems/frps_cy2015_24_topline.htm).

Tags below: **S** = sourced, **D** = derived, **J** = judgment. Positive working-capital and advance figures mean cash invested; a negative figure is a release.

## Baseline

| Line | Trailing twelve months | Latest fiscal year (2025) | Prior fiscal year (2024) | Two fiscal years ago (2023) |
|---|---:|---:|---:|---:|
| Revenue | $20,799 D | $21,193 S | $20,456 S | $19,093 S |
| Operating income (loss) | $(2,270) D | $5,818 S | $5,879 S | $5,014 S |
| Net income (loss), consolidated | $(3,923) D | $3,490 S | $3,180 S | $3,129 S |
| Net income (loss) attributable to Fiserv | $(3,932) D | $3,480 S | $3,131 S | $3,068 S |
| Depreciation and amortization | $3,369 D | $3,207 S | $3,138 S | $3,162 S |
| Cash from operations | $5,038 D | $6,062 S | $6,631 S | $5,162 S |
| Capex, including capitalized software/intangibles | $1,880 D | $1,763 S | $1,569 S | $1,388 S |
| CFO less capex | $3,158 D | $4,299 D | $5,062 D | $3,774 D |
| Working-capital investment and other | $270 D | $22 S | $355 S | $939 D |
| Stock-based compensation | $400 D | $357 S | $367 S | $342 S |
| Cash acquisitions of businesses, net | $451 D | $820 S | $0 S | $13 S |
| Purchases of noncontrolling interests | $0 D | $436 S | $0 S | $56 S |
| Merchant/settlement advance investment | $(205) D | $636 D | $801 S | Not comparable |
| Gross software-development cost capitalized; included in capex | Not disclosed | ≈$1,100 S | $942 S | $870 S |
| Software/intangibles obtained under financing arrangements | $194 D | $578 S | $151 S | $188 S |
| Company-adjusted operating income | $6,191 D | $7,398 S | $7,537 S | Not presented on the same basis |
| Diluted shares: current proxy / annual weighted average, millions | 533.6 J | 549.0 S | 582.1 S | 615.9 S |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Merchant | Merchant acquiring, Clover POS/SaaS/hardware, e-commerce and enterprise orchestration, fraud, stored value, pay-by-bank, and partner processing. Earns transaction/account fees, software/service fees, hardware revenue, financing income, and partner-processing fees. | $10,140 S | $9,631 S | $3,502 S |
| Financial | Core banking, digital banking, debit and payment networks, ACH/instant/A2A payments, bill pay, issuer and prepaid processing, licenses, card production, fraud and value-added services. Earns account/transaction fees, maintenance, license, implementation, product, and service revenue. | $9,664 S | $9,477 S | $4,380 S |
| Corporate and Other / unallocated | Mainly postage reimbursement revenue. Costs include acquired-intangible amortization, unallocated corporate functions, acquisition/divestiture costs, transformation expense, and disposition gains/losses. | $1,389 S | $1,348 S | $(2,064) S |
| Total | Consolidated Fiserv. | $21,193 S | $20,456 S | $5,818 S |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Core banking system-of-record embedding | Financial—Banking | Customer captivity | Renewal revenue and opportunity to attach digital payments, issuing, and other services | Core systems hold deposit/loan records and are deeply integrated with bank operations, compliance, data, and customer channels; conversion risk and multi-year contracts make replacement difficult | Ends if modular/cloud platforms materially reduce conversion risk or service failures and bank consolidation outweigh switching costs. Counterevidence: company disclosed roughly 1.5% annual core-related revenue attrition in 2023–2025. | Structural |
| Processing infrastructure, data, and volume density | Whole company | Cost and scale | Spreads resiliency, authorization, fraud, compliance, and product costs across very large volumes; improves data availability | Company reports $4.6T merchant GPV, 300B+ transactions, broad bank/merchant connectivity, and high-availability infrastructure | Ends if volumes migrate to competing networks/platforms, regulation fragments the data, or outages/service shortcomings eliminate the operating leverage. 2026 margin compression argues that scale benefits are not automatically retained by shareholders. | Structural |
| Clover installed operating workflow | Merchant—Small Business | Customer captivity | Supports retention and cross-selling of software, payments, capital, savings, and vertical services | POS hardware, payment credentials, staff workflows, reporting, apps, and merchant history become integrated into daily operations | Ends if hardware-agnostic and embedded competitors make migration easy, ISVs abstract payment processing, or service/pricing problems drive merchant churn. Fiserv does not disclose cohort retention. | Outcome-dependent |
| Bank, ISO, agent, ISV, and joint-venture distribution | Merchant and whole company | Strategic position | Broad reach and lower direct customer-acquisition burden | Long-standing integrations, referrals, revenue-sharing arrangements, and some exclusive alliances | Individual contracts expire or terminate; partners can demand more economics, consolidate, switch, or compete. The Wells Fargo alliance nonrenewal is direct counterevidence. | Time-boxed |
| Issuer-processing contracts and integration | Financial—Issuing | Customer captivity | Visibility and attached value-added-service revenue | Complex authorization, account, tokenization, fraud, and posting integration; Fiserv says over 60% of North American issuer clients were contracted through 2030 or later | Contracts expire, clients insource, or modern competitors make conversion sufficiently attractive. | Time-boxed |
| Regulatory permissions and network memberships | Whole company | Legal and regulatory position | Legal ability to acquire, settle, issue, transmit money, and process on major rails | Licenses, capital, compliance systems, examiner relationships, and Visa/Mastercard/Nacha registrations require time and expense | Ends for Fiserv through suspension, loss of registration, or rule change; many well-capitalized rivals can obtain equivalent permissions, so this is a narrow barrier rather than a standalone wide moat. | Structural |
| Transaction data and payments know-how | Whole company | Scarce resources and know-how | Fraud detection, authorization improvement, identity, personalization, and product development | Large cross-merchant and financial-institution transaction datasets plus embedded processing expertise | Ends if privacy/data-portability rules constrain use, clients or networks restrict access, AI commoditizes analysis, or Fiserv cannot convert data into products. Current data/analytics sales weakness is counterevidence. | Outcome-dependent |
| Merchant-plus-bank product adjacency | Whole company | Other: unproven strategic adjacency; not counted as a present moat | Could support pay-by-bank, embedded finance, deposits, and “on-us” transaction economics | Breadth exists, but exclusive cross-side network effects and realized incremental economics have not been demonstrated | Remains unproven unless adoption, retention, and incremental unit economics are disclosed; product announcements and large share alone are insufficient. | Outcome-dependent |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How much of the 2026 margin and revenue deterioration is temporary versus persistent? | Adjusted TTM operating margin fell to 31.9%; filings identify One Fiserv spending, personnel/professional fees, Argentina, lower high-margin license/data sales, and higher partner payments. Several are not obviously temporary. | Quarterly organic revenue, gross retention, pricing, license/data recurring-versus-project detail, partner-payment trends, and segment margins after transformation spending declines. |
| Is core-banking attrition stabilizing? | Banking revenue fell in 2025 and 9M2026. Investor Day disclosed roughly 1.5% annual core-related revenue attrition for 2023–2025 and substantial service/resiliency investment. | Absolute client, account and recurring-revenue retention by core platform; signed conversions; consolidation losses; implementation backlog; and independently measured service-level trends. |
| What is the underlying quality of Clover growth? | Clover has meaningful scale and workflow integration, but Fiserv does not disclose same-store revenue, merchant churn, cohort contribution, or CAC. Litigation allegations concern prior Clover-growth statements; they remain unproven. | Consistent GPV definitions, same-store GPV and revenue, net outlet additions, gross and net retention, ARPC/take rate by channel, CAC/payback, and resolved litigation/investigation findings. |
| What savings will Project Elevate produce after reinvestment and cash costs? | Target savings rose from $500M to $1B while 9M2026 excluded $487M of One Fiserv expense. No audited gross-to-net bridge exists. | Headcount/vendor/platform milestones; cash restructuring cost; gross savings; service and product reinvestment; and resulting reported—not merely adjusted—margin. |
| How much capex and capitalized development is maintenance? | Capex is about 9% of 9M2026 revenue; 2025 capitalized software development was about $1.1B, plus financed software/intangibles. Fiserv does not split maintenance and growth. | Product-level development spending, capitalization policy changes, maintenance/growth split, project retirements and impairments, and returns from major platform investments. |
| How will leverage and refinancing interact with weaker earnings? | Net debt is $26.5B; $1.8B of notes mature in 2027, $3.45B in 2028, and $3.0B in 2029, alongside short-dated commercial paper. Liquidity is currently substantial and covenants were met. | Debt-rating actions, refinancing coupons, commercial-paper access, covenant headroom under lower operating earnings, and an explicit debt-versus-repurchase allocation plan. |
| Will goodwill or other acquired assets require further impairment? | $6.452B was impaired in Q3; $30.953B remains, and one unimpaired unit had only a 10% cushion. | Updated reporting-unit forecasts, discount rates, margin assumptions, annual impairment testing, and performance of the acquired customer and technology assets. |
| What financial or operating consequences will arise from investigations and litigation? | Securities and derivative cases are pending; SEC and SDNY inquiries concern 2025 guidance. Outcomes and potential liability cannot be predicted. | Court rulings, settlements, regulator closure or enforcement, revised controls, insurance recoveries, and disclosure of any customer or employee consequences. |