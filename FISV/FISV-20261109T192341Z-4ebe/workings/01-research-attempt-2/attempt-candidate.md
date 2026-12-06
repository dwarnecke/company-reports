# Fiserv, Inc. — Research Stage

**Valuation date:** November 9, 2026, obtained with PowerShell `Get-Date` in America/Chicago.  
**Security:** Fiserv, Inc. common stock, $0.01 par value, ticker **FISV**, listed on the **Nasdaq Stock Market LLC**. The latest filing reports one voting common class; the 2026 proxy says no other class was outstanding. [Fiserv Form 10-Q, cover and p.1](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm); [Fiserv Form 8-K, cover](https://www.sec.gov/Archives/edgar/data/798354/000119312526270336/d153349d8k.htm); [2026 proxy, pp.85–86](https://www.sec.gov/Archives/edgar/data/798354/000114036126013003/ny20062579x1_def14a.htm).

## Scope and evidence convention

I reviewed the audited 2021–2025 Forms 10-K, the September 30, 2026 Form 10-Q, earnings exhibits, proxy filings, investor-day materials, competitor filings, government research, trade coverage, merchant discussion and employee reviews. All linked sources were retrieved November 9, 2026, approximately 13:41–13:55 CST.

Figures are USD millions unless otherwise stated:

- **F** — sourced fact.
- **D** — derived from cited inputs.
- **J** — judgment.
- Parentheses indicate a reduction, loss or cash outflow as context requires.

The PowerShell calculation and every input are preserved in [01-research-fisv-baseline.ps1](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261109T192341Z-4ebe/workings/01-research-fisv-baseline.ps1). Its SHA-256 hash is `AB548864FA250DC18D79736CD8F2664AF1E4AEC741A7DE7D6AD36E242BE310D1`.

Primary financial sources:

- [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm): financial statements pp.1–5; Notes 14–18 pp.28–34; MD&A pp.35–52; controls p.53.
- [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm): business pp.2–10; MD&A pp.27–44; financial statements and notes pp.46–97.
- [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835425000047/fi-20241231.htm), [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835424000037/fi-20231231.htm), [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835423000004/fisv-20221231.htm), and [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835422000004/fisv-20211231.htm): audited historical financial statements, cash flows, segment notes and restructuring notes.

## Research conclusion

Fiserv is two economically different businesses sharing processing infrastructure:

1. **Merchant** earns transaction, acquiring, software, hardware and value-added-service revenue from SMBs, large enterprises, financial-institution alliances, ISOs and ISVs.
2. **Financial** earns account-, transaction-, license- and service-based revenue from bank core processing, debit networks, digital payments and issuer processing.

Its strongest evidenced advantages are customer conversion costs in core and issuer processing, sunk regulatory infrastructure, concentrated core-processing scale, and contracted distribution relationships. They support retention, but they have not prevented recent erosion. Management says core attrition doubled from roughly 75 to 150 basis points of Financial revenue; Wells Fargo did not renew its merchant alliance; and both segment margins fell sharply in 2026. [Fiserv 2026 Investor Day materials, pp.9, 21–22](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm); [2025 Form 10-K, Item 7 and Note 4](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Claims based only on size, share, transaction data, AI, product breadth, uptime or recurring revenue are not treated as moats without a demonstrated barrier and benefit.

## Baseline financial inputs

### Trailing twelve months

The required formula is FY2025 + 9M2026 − 9M2025. Revenue and income come from the statements of income; D&A, SBC and working capital come from the cash-flow reconciliations; capex includes property, equipment, capitalized software and other intangibles. [2025 Form 10-K, pp.38–40 and statements of cash flows](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, pp.1 and 4–5](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

- Revenue: `21,193 + 15,515 − 15,909 = 20,799` **D**.
- Net income attributable to Fiserv common: `3,480 − 4,743 − 2,669 = (3,932)` **D**.
- D&A: `3,207 + 2,554 − 2,392 = 3,369` **D**.
- Capex: `1,763 + 1,438 − 1,321 = 1,880` **D**.
- Working-capital cash effect: `(22) + (968) − (720) = (270)` **D**, equivalent to a $270 working-capital investment.
- SBC expense: `357 + 345 − 302 = 400` **D**.
- Net borrowing: `2,179 + (2,066) − 3,570 = (3,457)` **D**.

The TTM net-borrowing calculation uses debt proceeds less repayments plus/minus finance-lease and other financing changes:

- FY2025: `6,504 − 3,955 − 370 = 2,179`.
- 9M2026: `3,101 − 5,586 + 419 = (2,066)`.
- 9M2025: `5,753 − 3,352 + 1,169 = 3,570`.

### Unadjusted owner-cash starting bridge

Using the prescribed definition and without adding SBC back:

`(3,932) + 3,369 − 1,880 − 270 − 3,457 = (6,170)` **D**.

This is not a normalized run rate. It contains a $6,452 goodwill impairment and unusually large debt repayment. It also does not yet deduct separately identifiable merchant-advance reinvestment because a consistent TTM net-originations figure is not disclosed. The impairment must be assessed in earnings normalization, while net borrowing remains a financing-flow item; combining them into one adjustment would double count.

### Five-year history and ratios

| Fiscal year | Revenue F | Net income attributable F | Net margin D | D&A F / revenue D | Capex F / revenue D | WC cash effect F | WC investment / revenue D | SBC F / revenue D |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 16,226 | 1,334 | 8.22% | 3,248 / 20.02% | 1,160 / 7.15% | (543) | 3.35% | 239 / 1.47% |
| 2022 | 17,737 | 2,530 | 14.26% | 3,212 / 18.11% | 1,479 / 8.34% | (754) | 4.25% | 323 / 1.82% |
| 2023 | 19,093 | 3,068 | 16.07% | 3,162 / 16.56% | 1,388 / 7.27% | (939) | 4.92% | 342 / 1.79% |
| 2024 | 20,456 | 3,131 | 15.31% | 3,138 / 15.34% | 1,569 / 7.67% | (355) | 1.74% | 367 / 1.79% |
| 2025 | 21,193 | 3,480 | 16.42% | 3,207 / 15.13% | 1,763 / 8.32% | (22) | 0.10% | 357 / 1.68% |

**Working-capital correction:** the 2024 Form 10-K MD&A showed “net changes in working capital and other” of $(263) million for 2024 and $(863) million for 2023 because noncash foreign-exchange losses were folded into “other.” The latest comparative cash-flow presentation separates $92 million and $76 million of noncash FX, producing cash-only working-capital effects of $(355) million and $(939) million. Those later-presented cash figures are used here. This is an analytical presentation correction, not an accounting restatement. [2024 Form 10-K, MD&A pp.39–40](https://www.sec.gov/Archives/edgar/data/798354/000079835425000047/fi-20241231.htm); [2025 Form 10-K, p.39 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

### Segment history

For 2021–2022, **Merchant** is the former Acceptance segment and **Financial** combines the former Fintech and Payments segments; that mapping is derived rather than an audited current-segment recast. From 2023 onward the figures use the company’s current reportable segments. Corporate and Other contains acquisition-intangible amortization and unallocated items, so segment margins should not be read as consolidated margins. [2022 Form 10-K, Item 7 pp.32–33 and Note 19](https://www.sec.gov/Archives/edgar/data/798354/000079835423000004/fisv-20221231.htm); [2025 Form 10-K, Note 19 pp.88–91](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, Note 18 pp.30–34](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

| Period | Merchant revenue | Merchant operating income / margin | Financial revenue | Financial operating income / margin | Corporate revenue / operating income |
|---|---:|---:|---:|---:|---:|
| 2021 D | 6,479 | 2,116 / 32.66% | 8,855 | 3,464 / 39.12% | 892 / (3,292) |
| 2022 D | 7,883 | 2,441 / 30.97% | 8,681 | 3,806 / 43.84% | 1,173 / (2,507) |
| 2023 F/D | 8,722 | 2,974 / 34.10% | 9,101 | 4,178 / 45.91% | 1,270 / (2,138) |
| 2024 F/D | 9,631 | 3,561 / 36.97% | 9,477 | 4,485 / 47.33% | 1,348 / (2,167) |
| 2025 F/D | 10,140 | 3,502 / 34.54% | 9,664 | 4,380 / 45.32% | 1,389 / (2,064) |
| 9M2026 F/D | 7,502 | 2,131 / 28.41% | 6,988 | 2,676 / 38.29% | 1,025 / (8,368) |

The 2026 deterioration is not solely the goodwill impairment. Merchant margin fell from 35.3% to 28.4%, driven by lower Argentina anticipation revenue, higher distribution payments and service costs. Financial margin fell from 46.3% to 38.3%, driven by lower high-margin data, analytics and license sales and higher personnel/professional costs. [2026 Q3 Form 10-Q, MD&A pp.43–45](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Non-recurring and normalization candidates

The following are company-identified adjustments, GAAP unusual items and relevant footnote items. Costs are positive; gains are parenthesized. Company exclusions are evidence of location and amount, not automatic normalization decisions.

| Item | 2021 | 2022 | 2023 | 2024 | 2025 | TTM | GAAP line / treatment |
|---|---:|---:|---:|---:|---:|---:|---|
| Merger/integration costs F/D | 865 | 173 | 158 | 81 | 59 | 95 | Various operating expense lines; company adjustment |
| Severance costs F/D | 81 | 209 | 74 | 157 | 79 | 219 | Processing/service and SG&A; company adjustment |
| One Fiserv transformation F/D | — | — | — | — | 86 | 560 | Primarily SG&A and technology infrastructure; multi-year, so recurrence must be tested |
| Acquired-intangible amortization F/D | 1,982 | 1,814 | 1,623 | 1,420 | 1,304 | 1,233 | D&A/Corporate; recurring noncash expense, **not** treated as a one-off and already included in the owner-cash D&A add-back |
| Equity-method impairment F | — | — | — | 635 | — | — | Income/loss from unconsolidated affiliates, principally WFMS |
| Pension termination charge F | — | — | — | 147 | — | — | Other expense; noncash |
| Net business/asset sale gains F/D | — | (54) | about (172) | — | (120) | (194) | Operating net gain on sales/distribution; TTM is `120 + 191 − 117` |
| Investment sale gain F | — | — | — | — | (74) | (74) | Other expense/income; company adjusted $68 |
| Canadian tax-law change F | — | — | 27 | — | — | — | Income-tax provision |
| Argentina peso devaluation F | — | — | 71 | — | 39 | — | Company adjustment; 2025 amount was within 9M2025 and therefore exits TTM |
| Incremental executive compensation F | — | — | — | — | 52 | — | Company adjustment; within 9M2025 and exits TTM |
| Facility-exit impairment F | 15 | 14 | not separately identified | not separately identified | not separately identified | 85 total charge; 68 noncash | SG&A; 2026 amount includes impairment and another facility charge |
| Goodwill impairment F | — | — | — | — | — | 6,452 pretax; 6,402 net of tax | Corporate and Other operating expense |
| Early debt-extinguishment gain F | — | — | — | — | — | (183) | Separate non-operating line; company adjustment is $156 plus $26 treasury-lock release, with rounding/classification explaining the difference |
| 2026 discrete tax items F | — | — | — | — | — | $293 benefit, partly offset by $39 UTP expense, $35 SBC tax expense and $39 foreign valuation-allowance expense | Income taxes |

Sources: [2022 earnings reconciliation, pp.6–8](https://www.sec.gov/Archives/edgar/data/798354/000079835423000002/fisv4q22earningsrelease.htm); [2023 reconciliation, pp.6–8](https://www.sec.gov/Archives/edgar/data/798354/000079835424000021/fi4q23earningsrelease.htm); [2024 reconciliation, pp.6–8](https://www.sec.gov/Archives/edgar/data/798354/000079835425000018/fi4q24earningsrelease.htm); [2025 reconciliation, pp.6–8](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm); [2026 Q3 reconciliation, adjustment table and footnotes](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm); [2026 Q3 Form 10-Q, Notes 1 and 14 and MD&A](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## Balance sheet, debt and excess assets

### Debt

At September 30, 2026:

- Current debt: $1,254 **F**.
- Long-term debt: $25,809 **F**.
- Total carrying debt: $27,063 **D**.
- Senior-note principal: $22,392 **D**.
- Commercial paper and revolver: $1,850 **D**.
- Foreign credit facilities: $641 **F**.
- Finance leases and other financing: $2,421 **D**.
- Unamortized discounts, issuance costs and hedge adjustments: $(241) **D**.

Grouped senior-note principal maturities are:

| Year | Principal D |
|---|---:|
| 2027 | 1,803 |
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

Fiserv also has an $8.0 billion revolver maturing in August 2030 and a leverage covenant of no more than 3.75 times the agreement’s adjusted earnings measure. It reported compliance through September 30, 2026. [2025 Form 10-K, Note 12 pp.78–81](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, MD&A pp.48–51](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Fiserv guarantees Sagent debt through March 2030: $219 million term debt and $29 million revolver borrowing were outstanding at September 30, 2026. This is contingent exposure rather than debt included in the $27,063 million balance. [2026 Q3 Form 10-Q, p.51](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Cash and excess assets

- Consolidated cash: $545 **F**.
- Available for general use: $193 **F**.
- Unavailable: $352 **F**, because it relates to settlement advances, regulated entities, cash in transit or joint ventures requiring board approval.
- Restricted cash: $68 **F**.
- Settlement assets and obligations were both approximately $16.3 billion and must not be valued as excess cash.

**Minimum operating cash:** $500 **J**. This is deliberately conservative relative to more than $20 billion of annual revenue, more than $4 billion of quarterly operating expenses and historical consolidated cash balances. More importantly, accessible cash is only $193 million, so any minimum above $193 million produces the same result.

**Excess cash:** $0 **J**. The maximum possible excess if no minimum were required would be $193 million; that is not a plausible operating assumption.

Investments in unconsolidated affiliates were $1,122 million **F** at September 30, 2026, but they are primarily merchant alliances and strategic operating investments whose income is already included in net income. No filing provides sufficient entity-level cash-flow and ownership data to classify part of that balance as a separately valued excess asset. It is therefore excluded from excess assets pending such evidence. [2026 Q3 Form 10-Q, balance sheet p.3 and cash discussion pp.51–52](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## Shares

The best-supported valuation-date diluted count is **533.848 million shares D**:

- 532.047720 million outstanding on October 30, 2026 **F**.
- Q3 adjusted diluted shares of 533.6 million less Q3 basic shares of 531.8 million implies 1.8 million incremental treasury-method dilution **D**.
- `532.047720 + 1.8 = 533.847720 million`.

Reported GAAP diluted shares equal basic shares during the loss period and therefore are not economically useful. The filing says 7.1 million RSUs were excluded in Q3 as antidilutive. The 533.848 million estimate captures the company’s own profitable adjusted-share calculation, but later valuation should test greater dilution because the treasury method changes with profitability and share price. [2026 Q3 Form 10-Q, cover and Note 15 pp.28–29](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm); [Q3 earnings exhibit, adjusted-share table](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

## Company investigation

### Business model

Fiserv generated 80% of 2025 revenue from processing and services under multi-year contracts that management says generally have high renewal rates. Pricing is generally a fixed or declining per-account or per-transaction rate, with some fixed charges or monthly minimums; invoicing is typically monthly. Product revenue consists of software licenses, data and analytics, print/card production and POS hardware. [2025 Form 10-K, pp.2 and 33–35; Note 3 pp.61–64](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Disclosed fixed or minimum remaining performance obligations at year-end 2025 were $2,537 million in 2026, $1,952 million in 2027, $1,411 million in 2028, $842 million in 2029 and $826 million thereafter **F**. This excludes much of the company’s account- and transaction-based revenue because the ASC 606 as-invoiced exemption applies. It is therefore not a complete backlog measure.

**Merchant**

- **Small Business:** Clover POS and business-management software, acquiring, hardware, SaaS, vertical applications, Clover Capital and other value-added services.
- **Enterprise:** omnichannel acceptance, gateways, orchestration, security and fraud products.
- **Processing:** services to banks, joint ventures, ISOs and other resellers that own the merchant relationship.

**Financial**

- **Digital Payments:** debit processing and networks, bill pay, P2P, account-to-account payments, security and fraud.
- **Issuing:** credit/prepaid processing, card production and government payments.
- **Banking:** deposit and loan-account processing, core banking, digital banking, risk systems and professional services.

The principal owner-cash drivers are transaction/account volume, merchant GPV, retained customers, average revenue per customer, value-added-service penetration, license/data mix, partner revenue sharing, service and technology costs, capitalized software, capex, merchant credit losses, working capital and merchant-advance funding.

### Industry and competitors

The merchant market is fragmented and includes Global Payments/Worldpay, Block/Square, Adyen, Stripe, PayPal/Braintree, bank acquirers, ISOs and integrated software providers. The core and issuer-processing market is more concentrated and includes FIS, Jack Henry, ACI Worldwide, in-house systems and newer cloud/API vendors.

A Federal Reserve Bank of Kansas City survey review found that Fiserv, FIS and Jack Henry collectively served more than 70% of surveyed banks and nearly half of surveyed credit unions. The reported survey shares were Fiserv 42% of banks and 31% of credit unions; Jack Henry 21% and 12%; and FIS 9% and 3%. These are survey estimates, not audited company shares. [Federal Reserve Bank of Kansas City, “Market Structure of Core Banking Services Providers,” March 27, 2024, pp.1–3](https://www.kansascityfed.org/pdf/article/articlepage/15020/).

Competitor economics demonstrate both the size and profitability of the field:

- **FIS:** 2025 Banking revenue was $7,285 million and adjusted EBITDA $3,165 million, a 43.4% non-GAAP margin. [FIS 2025 Form 10-K, Item 1 and Item 7](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm).
- **Jack Henry:** FY2026 revenue was $2,544 million and GAAP operating income $635 million, a 24.96% derived margin. [Jack Henry FY2026 Form 10-K, statements and segment Note](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm).
- **Global Payments:** after acquiring Worldpay and selling Issuer Solutions, 9M2026 continuing revenue was $9,597 million; Worldpay contributed $4.0 billion of revenue and a $225 million operating loss during acquisition accounting and integration. SMB segment revenue was $4,816 million and segment margin 37.7%, before centralized costs. [Global Payments Q3 2026 Form 10-Q, Notes 2–3 and MD&A pp.40–43](https://www.sec.gov/Archives/edgar/data/1123360/000112336026000093/gpn-20260930.htm).
- **Block/Square:** 4.5 million sellers generated $250 billion of Square GPV and $3.9 billion of Square gross profit in 2025. [Block 2025 Form 10-K, Business pp.5–6 and MD&A](https://www.sec.gov/Archives/edgar/data/1512673/000162828026012254/xyz-20251231.htm).

Fiserv’s investor-day figures—$4.6 trillion global merchant GPV and 35% of U.S. GPV—are management estimates based partly on proprietary methodology, not independently audited market shares. Clover’s disclosed $0.3 trillion GPV is slightly above Square’s reported $0.25 trillion, but definitions, geographies and merchant mixes differ. [Fiserv 2026 Investor Day, pp.10, 30 and 38](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm).

Substitution threats include in-house systems, cloud-native cores, direct payment-network services, payment orchestration and software providers bundling payments. The annual report expressly says large technology companies, networks, ISVs and clients’ in-house systems compete with Fiserv. [2025 Form 10-K, Competition pp.6–7](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

### Customers, partners and suppliers

No explicit customer-revenue concentration table or named customer representing 10% or more of revenue was found. Therefore exact customer concentration cannot be established from the filings. The absence of a disclosed concentration is not evidence that large partners lack bargaining power.

Evidence of partner power includes:

- Higher distribution-partner payments reduced 2025 margin by roughly 60 basis points.
- Wells Fargo did not renew WFMS, leading to a $595 million impairment and $453 million cash separation payment, although Fiserv retained a separate processing agreement.
- Merchant-alliance processing fees fell from $177 million in 2023 to $140 million in 2024 and $90 million in 2025.
- Merchant alliances operate under long-term agreements, but the WFMS experience demonstrates that they expire and can be renegotiated or terminated. [2025 Form 10-K, MD&A pp.36–40 and Notes 4 and 18](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Fiserv relies on payment and telecommunications networks, data centers, servers and mainframes, microchips, third-party POS manufacturers, card materials, outsourced support and licensed software. It does not manufacture Clover hardware. No individual supplier concentration or contractual exclusivity is disclosed, so a supplier-specific dependency cannot be quantified. [2025 Form 10-K, Resources p.6, Risk Factors and Note 3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

### Unit economics and capital intensity

Fiserv disclosed for 2025:

- Clover revenue: $3.3 billion **F**.
- Clover merchants: 0.9 million **F**.
- Clover GPV: $0.3 trillion **F**.
- Revenue per merchant: `$3.3bn / 0.9m = $3,667` **D**.
- Revenue/GPV: `$3.3bn / $300bn = 1.10%` **D**.

These figures measure revenue intensity, not contribution profit, because Clover revenue includes different processing, software, hardware and service mixes. [Fiserv 2026 Investor Day, p.38](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm).

Merchant credit-loss expense increased from $80 million in 2023 to $108 million in 2024 and $128 million in 2025. At September 30, 2026, Clover Capital future receivables were approximately $378 million with a $28 million allowance; collection is generally tied to merchant receipts over six to twelve months. [2025 Form 10-K, Note 1 pp.53–54](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 Q3 Form 10-Q, Note 1](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

2025 capex was $570 million for Merchant, $682 million for Financial and $511 million for Corporate and Other. The company does not allocate segment assets and does not disclose CAC, merchant cohorts, gross retention, customer-level contribution margin or product-level invested capital. Segment ROIC and payback therefore cannot be established.

### Management and incentives

Takis Georgakopoulos became CEO on June 14, 2026 after Michael Lyons resigned. Georgakopoulos joined Fiserv in September 2024 after leading payments at JPMorgan, so he has payments experience but a short Fiserv operating record. His annual compensation opportunity is $22.5 million, including $1.3 million salary and $18.6 million annual equity opportunity; 2027 equity is 60% PSUs and 40% RSUs. He also received a $6 million promotion award. [Fiserv June 12–14, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/798354/000119312526270336/d153349d8k.htm); [CEO offer letter](https://www.sec.gov/Archives/edgar/data/798354/000119312526270336/d153349dex101.htm).

Paul Todd became CFO on October 31, 2025 after previously serving as Global Payments’ CFO. The 2026 management-committee PSU design weights relative TSR 30%, adjusted EPS 30%, adjusted revenue growth 20% and free-cash-flow conversion 20%. The mix aligns incentives with shareholders, but three measures are adjusted or management-defined, making reconciliation discipline important. [2026 proxy, pp.6 and 36](https://www.sec.gov/Archives/edgar/data/798354/000114036126013003/ny20062579x1_def14a.htm).

### Capital allocation

From 2021 through 2025:

- Cash paid for treasury stock totaled $22,026 million **D**.
- Diluted weighted-average shares fell from 671.6 million to 549.0 million, an 18.25% decline **D**.
- Cumulative net borrowing was $5,381 million **D**.
- Fiserv used cash for capex, merchant advances, acquisitions, buybacks and debt repayment rather than common dividends.

Acquisition spending was substantial in 2021–2022—aggregate disclosed purchase prices of $882 million and $994 million—and resumed in 2025 with $856 million of business acquisitions plus purchases of minority interests. [2022 Form 10-K, Business pp.27–29](https://www.sec.gov/Archives/edgar/data/798354/000079835423000004/fisv-20221231.htm); [2025 Form 10-K, Note 4 pp.65–67](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

The buybacks demonstrably reduced the share count, but the combination of $5.4 billion of net borrowing, a $6.45 billion 2026 goodwill impairment and a large earnings-guidance reset makes the economic return from the broader allocation record unresolved rather than demonstrably superior.

### Governance and ownership

As of the 2026 proxy ownership date:

- Vanguard: 63.409 million shares, 11.9%.
- Dodge & Cox: 49.475 million, 9.3%.
- BlackRock: 39.891 million, 7.5%.
- Current directors and executives as a group: 324,298 shares, less than 1%.
- CEO Georgakopoulos: 42,039 shares at that date.

There is no controlling shareholder. Gordon Nixon has served as independent chair since January 1, 2026. [2026 proxy, pp.6, 85–86](https://www.sec.gov/Archives/edgar/data/798354/000114036126013003/ny20062579x1_def14a.htm).

Related-party disclosures include:

- A $500 million privately negotiated 2023 repurchase from ValueAct at $121.98 per share while a ValueAct affiliate employed a director.
- An in-law of former CEO Frank Bisignano received $306,000 salary and $458,049 grant-date-value RSUs in 2025.
- Merchant alliances generated related processing fees, but no current director or officer was reported to own an interest in those alliances. [2025 Form 10-K, Note 18 pp.87–88](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [2026 proxy, p.26](https://www.sec.gov/Archives/edgar/data/798354/000114036126013003/ny20062579x1_def14a.htm).

Deloitte has audited Fiserv since 1985 and issued unqualified opinions on the 2025 statements and internal control. Management and Deloitte found internal control effective at December 31, 2025, and the Q3 filing reported no material control change. Revenue recognition and goodwill valuation were critical audit matters. [2025 Form 10-K, audit reports pp.92–97](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

### Litigation and regulatory exposure

At September 30, 2026, Fiserv had a $14 million accrual for legal proceedings, down from $25 million at year-end 2025. Management said currently known proceedings were not expected to have a material adverse effect, but that is not a quantified maximum-loss estimate.

Material matters include:

- A federal securities action covering purchasers from February 6, 2024 through October 28, 2025, alleging misleading statements concerning Clover and Argentina. Fiserv moved to dismiss on August 11, 2026.
- Related derivative litigation and shareholder demands.
- Information requests from the SEC Enforcement Division and the U.S. Attorney’s Office for the Southern District of New York concerning 2025 earnings guidance. Fiserv says it is cooperating. [2026 Q3 Form 10-Q, Note 17 pp.29–30](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

Fiserv is a significant service provider under the Bank Service Company Act and is examined by the Federal Reserve, FDIC and OCC under FFIEC standards. It is also subject to:

- Regulation II debit-routing and network rules.
- State and foreign money-transmitter, payment-institution and e-money licenses.
- Visa, Mastercard, Nacha and other network rules.
- GLBA, FCRA, HIPAA where applicable, FTC and state privacy laws.
- GDPR, with maximum penalties up to the greater of €20 million or 4% of consolidated global revenue.
- The EU Digital Operational Resilience Act and other critical-infrastructure rules.
- AML/BSA, OFAC and anti-bribery requirements.
- The GENIUS Act, effective on the earlier of January 18, 2027 or 120 days after final implementing regulations. [2025 Form 10-K, Government Regulation pp.7–10](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

Regulation can protect licensed incumbents but also attacks network economics. Regulation II requires at least two unaffiliated debit networks and restricts network exclusivity, directly limiting the durability of debit-network effects.

### Current company guidance

Fiserv’s November 3, 2026 guidance is:

- 2026 organic revenue growth of **(1%) to 0% F**.
- Adjusted EPS of **$7.20–$7.40 F**.
- Project Elevate savings target of **$1.0 billion F**.
- Expected Q4 2026 repurchases of **$500 million F**.

Organic revenue, adjusted EPS and projected savings are company-defined non-GAAP or forward-looking measures and are reported here only as current guidance, not adopted as forecast assumptions. [Fiserv Q3 2026 earnings release, Outlook and non-GAAP notes](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

### Outside views and contrary leads

Outside material was used only to find questions; it did not determine an assumption or probability.

- Payments Dive reported that bank customers had complained about service, delivery and the attempted reduction from 16 core platforms to five. This lead is supported by Fiserv’s primary investor-day admission that core attrition doubled and by its increased client-service spending. [Payments Dive, “Fiserv prunes non-core assets,” May 21, 2026](https://www.paymentsdive.com/news/fiserv-prunes-non-core-assets/820872/); [Fiserv Investor Day transcript, attrition and service discussion](https://www.sec.gov/Archives/edgar/data/798354/000119312526226797/d150338ddefa14a.htm).
- Banking Dive reported community-bank concern over delayed core updates and difficult conversions. The evidence is consistent with the government’s description of market concentration and switching difficulty, but individual consultant allegations are not treated as verified Fiserv-specific failures. [Banking Dive, “Concerns mount over core provider issues,” April 2, 2026](https://www.bankingdive.com/news/banks-core-provider-issues-occ-rfi-fiserv-fis-jack-henry/816436/).
- An anonymous Merchant One/Clover discussion alleged unclear fees and contract terms. It is anecdotal and cannot establish prevalence; it merely identifies pricing transparency, reseller conduct and cancellation friction as issues to test. [Reddit r/smallbusiness, “Merchant One/Clover,” thread and comments](https://www.reddit.com/r/smallbusiness/comments/1miaudk/merchant_oneclover/).
- Glassdoor showed a 3.0/5 employee rating, 44% recommendation rate and 2.5/5 senior-management rating across 10,898 anonymous reviews. These data are self-selected and unverified and therefore do not support a financial assumption, but they reinforce the need to test execution and organizational disruption during One Fiserv. [Glassdoor, Fiserv reviews, rating summary](https://www.glassdoor.com/Reviews/Fiserv-Reviews-E1384.htm).

## Required closing tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 21,193 F | 15,515 F | 15,909 F | 20,799 D |
| Net income attributable to common | 3,480 F | (4,743) F | 2,669 F | (3,932) D |
| Depreciation and amortization | 3,207 F | 2,554 F | 2,392 F | 3,369 D |
| Capital expenditures | 1,763 F | 1,438 F | 1,321 F | 1,880 D |
| Working-capital cash effect | (22) F | (968) F | (720) F | (270) D |
| Working-capital investment | 22 D | 968 D | 720 D | 270 D |
| Share-based compensation expense | 357 F | 345 F | 302 F | 400 D |
| Net borrowing | 2,179 D | (2,066) D | 3,570 D | (3,457) D |
| Unadjusted owner cash | — | — | — | `(3,932)+3,369−1,880−270−3,457 = (6,170)` D |
| Diluted share count for valuation | — | — | — | 533.848 million D |
| Excess cash/assets | — | — | — | $0 J |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Bank core, issuer and embedded-processing relationships | Switching costs and lock-in | Retained demand, high renewal and lower replacement selling cost | Multi-year contracts; account and transaction data; custom code; interfaces; testing, conversion, retraining and regulatory risk when changing systems | Contract expiry plus successful conversion; service failure, cloud/API substitution, forced interoperability or client consolidation. Core attrition rising to 1.5% of Financial revenue is active erosion evidence | Structural |
| Clover merchant operating stack | Switching costs and lock-in | Retained processing and software demand and opportunity to sell additional services | Installed devices, merchant data, applications, workflows and processor/lease contracts | Each contract or lease expiry; merchant failure, poor support, interoperable hardware/software or easier rival migration | Time-boxed |
| STAR/Accel and related debit-network participation | Network effects | Broader routing utility and retained transaction volume as issuer and merchant participation rises | Existing network acceptance, issuer integrations and transaction-routing infrastructure | Regulation II routing, volume migration to competing networks, price control or technology substitution reduces network reach or economics | Structural |
| Money-transmission, payment-institution, e-money, bank-service and network standing | Regulatory and reimbursement standing | Legal ability to process regulated payments and a compliance-based entry filter | Issued licenses, examinations, capital/compliance systems and network memberships | Revocation, loss of network membership, rule change or compliance failure; incumbent peers can obtain comparable standing | Structural |
| Bank, ISO, ISV and merchant-alliance distribution | Distribution and ecosystem control | Lower acquisition cost, merchant flow and access to integrated complements | Active long-term alliances, referral agreements and installed integrations that require time and expense to reproduce | Contract nonrenewal, partner disintermediation or direct rival integration; WFMS is demonstrated erosion | Time-boxed |
| Large-scale core-processing infrastructure | Efficient scale and entry deterrence | Spreads the sunk cost of regulated, resilient processing across many clients and helps retain mission-critical workloads | Concentrated market, sunk compliant infrastructure, conversion risk and high reliability requirements; three vendors serve most surveyed banks | Cloud-native substitution, regulatory portability/interoperability, service failure or sustained client migration | Structural |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| $4.6 trillion GPV, 35% U.S. GPV, 3.9 million SMBs, 6,000 financial institutions and installed-base counts | Result mistaken for cause | Evidence of scale only; the protected mechanisms are classified separately |
| 80% processing revenue and generally high renewals | Result mistaken for cause / cushion | Revenue visibility and cash-flow risk, not a barrier by itself |
| Clover product quality, Commerce Hub breadth, omnichannel capability and 99.999% uptime | Product merit | Revenue retention and execution analysis; rivals can build or buy comparable functionality |
| Patents, copyrights and trade secrets generally | Capability claim | No material patent, exclusivity period, protected economics or expiry schedule was disclosed; no Protected IP moat established |
| 125 billion transaction “commerce graph,” AI and proprietary-data claims | Contingent or unproven | Later outcome probabilities and product economics; no comparative evidence yet shows durable improvement that rivals cannot reproduce |
| “Trusted” brand or operating history | Capability claim | Customer-retention evidence only; no measured price premium or preference was disclosed |
| High Merchant and Financial segment margins | Result mistaken for cause | Baseline margin evidence; margins fell materially in 2025–2026 |
| Claimed scale-based cost advantage | Result mistaken for cause | No comparative unit-cost evidence establishes a Cost Advantage moat |
| Digital-payments TAM and secular growth | Market opportunity | Market growth can support industry demand but also attracts entrants |
| Stablecoin, agentic commerce, FIUSD, Vision Next and new AI products | Contingent or unproven | Later outcome probabilities after commercial evidence |
| Management expertise, culture, R&D, modernization and Project Elevate | Capability claim | Execution risk and operating expense; savings are not yet demonstrated |
| Liquidity, breadth across Merchant and Financial, and recurring revenue | Cushion or diversification | Funding resilience and downside risk, not competitive exclusion |
| Bank, card-network, technology and consulting partners generally | Support rivals can obtain | Supplier/partner dependency unless a specific exclusive contract is demonstrated |
| First-mover status or rivals’ integration problems | Head start or rival weakness | Temporary competitive context only |
| Buybacks and investment-grade financing access | Cushion or funding | Capital allocation and financing, not operating advantage |
| Argentina settlement-anticipation economics | Support rivals can obtain / regulatory exposure | Country, rate and funding risk; no protected funding advantage was established |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is the normalized cost and margin after service remediation, One Fiserv and Project Elevate? | TTM One Fiserv cost is $560 million D; 9M2026 segment margins fell to 28.4% and 38.3%; company targets $1 billion of savings. [Q3 2026 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm) and [earnings release](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm) | Quarterly GAAP personnel, vendor and infrastructure run rates; cash restructuring payments; completion dates; independently reproducible gross and net savings |
| Will core attrition return from roughly 1.5% to the historical 0.75% of Financial revenue? | Management acknowledges the doubling and earlier service/platform decisions. [Investor Day materials pp.21–22](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm) | Audited product-level gross and net revenue retention, contract renewal calendar, client wins/losses and deconversion revenue |
| What are Clover’s organic cohort economics? | $3,667 revenue per merchant and 1.10% revenue/GPV are derived, but no contribution margin, CAC, churn, subsidy or cohort disclosure exists | Merchant cohorts showing new versus migrated outlets, GPV, retention, CAC, hardware subsidy, credit loss and value-added-service gross profit |
| How much of Argentina revenue and profit is sustainable? | 2026 Merchant margin declined partly because anticipation revenue fell; foreign lines fund Latin American advances at high local rates. [2025 10-K, debt Note](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Q3 2026 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm) | Country-level GAAP revenue, operating profit, cash remittance, advance balances, funding cost and constant-currency history |
| Which transformation costs are truly temporary and which are deferred operating expense? | One Fiserv includes technology modernization, consulting, retention compensation and process reengineering over multiple years | Project-level cash costs, capitalization policy, end dates and expense run rate after completion |
| What assumptions led to the $6.45 billion goodwill impairment, and is further impairment plausible? | The impairment occurred alongside a guidance reset; Deloitte previously identified goodwill valuation as a critical audit matter | Reporting-unit carrying/fair values, discount rates, terminal assumptions, sensitivity cushions and future impairment tests |
| What are the alliance-renewal schedule and partner economics? | Higher partner payments hurt margins and WFMS did not renew; no complete partner concentration table is disclosed | Material-contract list, expiration schedule, revenue/profit by alliance and renewal economics |
| What is the correct normalized merchant-advance reinvestment requirement? | 2025 net merchant and settlement anticipation advances were $636 million; consistent TTM net originations are not disclosed | Quarterly originations, collections, sales, funding source, credit loss and balance-sheet reconciliation by program |
| How much refinancing and variable-rate risk is embedded in the $27.1 billion debt balance? | Large maturities begin in 2027; $641 million foreign facilities carry high local rates; the company currently complies with covenants | Actual refinancing rates, hedge terms, covenant EBITDA calculation and accessible cash after settlement restrictions |
| How will Regulation II and final GENIUS Act rules affect revenue and capital needs? | Regulation II limits debit-network exclusivity; GENIUS becomes effective by January 2027 at the latest or earlier after final rules | Final regulations plus disclosed revenue, operating profit, capital and compliance expense by affected product |
| Can the SEC/USAO investigations or securities litigation establish a reporting-control problem? | Information requests concern 2025 guidance; suit alleges misleading Clover and Argentina statements; controls remain reported effective | Regulatory closure, court rulings, any restatement or control finding, and detailed board/remediation disclosure |
| What is segment or product ROIC? | Segment capex is disclosed, but assets, CAC, customer contribution, software capitalization and working capital are not allocated | Segment balance sheets and product-level incremental revenue, margin, retention and invested-capital disclosures |