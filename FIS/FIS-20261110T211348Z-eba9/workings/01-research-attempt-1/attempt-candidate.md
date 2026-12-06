# FIS research stage

All monetary amounts are USD millions unless stated otherwise. Labels: **S** = sourced fact; **D** = derived from cited inputs; **J** = judgment. All linked sources were retrieved on November 10, 2026, between 15:14 and 15:24 CST. No market quote, analyst target, consensus estimate, outcome probability, reverse DCF, or valuation result was used.

## Principal findings

- **FIS’s strongest present advantage is customer switching cost.** Core banking, issuer-processing and capital-markets systems are embedded in clients’ data, workflows, controls and regulatory processes. Multi-year contracts, $24.5 billion of remaining performance obligations, and “high-90s” recurring-ACV renewal support retention. This does not eliminate customer power: large clients negotiate price reductions, consolidate, insource and deconvert.
- **Reported TTM earnings and cash generation are not a forecast base.** TTM net income includes the Worldpay disposal gain, and the owner-cash bridge includes $7.753 billion of net borrowing used principally for the Issuer acquisition. After identified cash acquisition reinvestment, the bridge falls from $11.199 billion to $3.341 billion; after the known $5.778 billion of noncash Issuer consideration, it is negative $2.437 billion before additional noncash consideration in two smaller deals.
- **“One-time” costs are recurring in aggregate.** Acquisition, integration, transformation, separation and severance costs were $511 million, $581 million, $482 million, $624 million and $689 million in 2021-2025, then $532 million in the first nine months of 2026. Later normalization should not automatically add all of these back.
- **The balance sheet has materially less tolerance for execution errors.** Debt was $20.769 billion at September 30, 2026, versus $10.353 billion of long-term debt plus $2.729 billion of short-term borrowings at year-end 2025. Banking goodwill was $19.917 billion and its estimated fair-value cushion was only approximately 7%.
- **Capital allocation has a poor major-acquisition precedent.** FIS recorded a $48.245 billion purchase price for Worldpay in 2019, later recognized $24.45 billion of Worldpay impairments and held-for-sale losses in 2022-2023, and sold 55% at an $18.5 billion enterprise valuation in 2024. The comparison is not a like-for-like return calculation, but the impairments and subsequent divestiture establish that the original integration/value thesis failed.
- **There is a reporting-governance ambiguity.** The 2025 10-K cover says prior-period error corrections required a compensation-recovery analysis, but the filing does not identify the corrected accounts or amounts. The proxy only says no clawbacks occurred in 2025. KPMG nevertheless issued unqualified financial-statement and internal-control opinions.
- **Near-term organizational risk increased.** James Kehoe stepped down as CFO on November 5, 2026; Chief Accounting Officer Alexandra Brooks is interim CFO while the board searches for a permanent successor.

## Valuation date and security

**Valuation date — S:** November 10, 2026, obtained with PowerShell `Get-Date` as required.

**Security — S:** Fidelity National Information Services, Inc., Georgia corporation; common stock, $0.01 par value; ticker **FIS**; listed on the **New York Stock Exchange**. FIS has one common-equity class with one vote per share. The latest 10-Q reported 515,470,244 shares outstanding on November 2, 2026. [SEC, FIS Form 10-Q for September 30, 2026, cover](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), cover page. [FIS 2026 proxy](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000026/fis-20260428.htm), pp. 12 and 98.

**Diluted share count — D:** **516.470 million**, comprising 515.470 million cover-page shares plus the Q3 difference of approximately 1 million between basic and diluted weighted-average shares. Roughly 4 million options were anti-dilutive in Q3 and are not added. This is the best current supported proxy; it is not a treasury-stock-method calculation using a valuation-date quote. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), cover and Note 10, p. 25.

## Baseline financial inputs

### TTM construction and owner-cash bridge

The TTM is FY2025 plus nine months ended September 2026 minus nine months ended September 2025. FY inputs come from the audited statements; interim inputs come from the latest 10-Q. Capex includes cash additions and financed hardware/software, because financing the asset does not remove the reinvestment. Working-capital investment is the negative of the disclosed cash-flow changes in receivables, related-party balances, settlement activity, prepaids/other assets, deferred contract costs, deferred revenue and payables/other liabilities. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), pp. 52, 55 and Note 22, pp. 92-96. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), pp. 3, 7 and Note 11, pp. 26-31.

**TTM results — D:**

- Revenue: **$12,938**
- Net income attributable to FIS common: **$3,464**
- D&A: **$2,437**
- Capex including financed assets: **$1,454**
- Working-capital investment: **$1,001**
- SBC expense: **$191**, already inside net income and therefore not added back
- Operating income: **$2,119**
- Net borrowing: **$7,753**

The policy owner-cash bridge before other identified reinvestment is:

\[
3{,}464 + 2{,}437 - 1{,}454 - 1{,}001 + 7{,}753 = 11{,}199
\]

That is not owner earning power because it includes acquisition financing. Cash acquisitions were:

\[
573 + 7{,}859 - 574 = 7{,}858
\]

Therefore the bridge after cash acquisition reinvestment is:

\[
11{,}199 - 7{,}858 = 3{,}341
\]

The Issuer purchase price also included $5,762 of Worldpay equity and $16 of FIS share consideration. After that known noncash reinvestment:

\[
3{,}341 - 5{,}762 - 16 = -2{,}437
\]

This negative amount remains an **upper bound**, because two other 2026 acquisitions included 1.3 million FIS shares and $110 million of acquisition-date contingent consideration whose share-value component was not separately disclosed. Net income also contains the Worldpay disposal gain and therefore remains unnormalized. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Notes 2-3, pp. 8-13, and cash-flow statement p. 7.

The reproducible decimal calculation is in [01-research-fis-baseline.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261110T211348Z-eba9/workings/01-research-fis-baseline.ps1).

### Five-year operating history

The 2021-2022 continuing-operation statements were recast after Worldpay became discontinued operations. FIS did not recast the operating cash-flow working-capital components separately; therefore those two working-capital ratios use consolidated cash-flow changes and consolidated revenue including Worldpay. They are not comparable with 2023-2025.

| Year | Revenue | Operating margin | Net margin attributable to FIS, continuing | Capex/revenue | D&A/revenue | Working-capital investment/revenue | SBC/revenue | WC scope |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| 2021 | 9,339 | 11.14% | 3.43% | 10.20% | 20.03% | 3.34% | 3.03% | Consolidated including Worldpay |
| 2022 | 9,719 | 12.53% | 6.26% | 10.90% | 19.33% | 3.83% | 1.94% | Consolidated including Worldpay |
| 2023 | 9,831 | 14.72% | 5.11% | 8.47% | 17.74% | 1.17% | 1.22% | Continuing operations |
| 2024 | 10,127 | 16.88% | 7.77% | 9.91% | 17.15% | 7.77% | 1.84% | Continuing operations |
| 2025 | 10,677 | 16.31% | 3.58% | 11.00% | 17.64% | 4.78% | 1.70% | Continuing operations |
| TTM Sep. 2026 | 12,938 | 16.38% | 26.77% | 11.24% | 18.84% | 7.74% | 1.48% | Includes Issuer from Jan. 9 and Worldpay gain |

**D:** The 2024-2026 working-capital burden is concentrated in deferred contract costs, receivables and prepaid/other assets. This may partly reflect contract implementations and the acquired Issuer perimeter; it cannot yet be separated into recurring growth investment, acquisition-related timing and recoverable temporary movements. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), cash-flow statement p. 55. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), cash-flow statement p. 7.

Historical 2021-2022 inputs and discontinued-operation information come from [FIS 2023 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689324000015/fis-20231231.htm), pp. 52-55, Note 3 and Note 23, pp. 87-89.

### Segment history and current economics

| Period | Banking revenue | Capital Markets revenue | Corporate & Other revenue | Total revenue | Adjusted EBITDA |
|---|---:|---:|---:|---:|---:|
| 2021 | 6,361 | 2,495 | 483 | 9,339 | 3,769 |
| 2022 | 6,624 | 2,631 | 464 | 9,719 | 3,961 |
| 2023 | 6,743 | 2,766 | 322 | 9,831 | 3,952 |
| 2024 | 6,892 | 2,979 | 256 | 10,127 | 4,136 |
| 2025 reported | 7,285 | 3,196 | 196 | 10,677 | 4,331 |
| 2025 pro forma including Issuer | 9,463 | 3,267 | 467 | 13,197 | 5,431 |
| 9M 2025 reported | 5,163 | 2,370 | 332 | 7,865 | 3,134 |
| 9M 2026 reported | 7,405 | 2,456 | 265 | 10,126 | 4,195 |

The 2025 pro-forma adjusted EBITDA margins were 44.0% for Banking, 53.5% for Capital Markets and 41.2% consolidated; Issuer alone had $2,509 million of revenue and $1,100 million of adjusted EBITDA, a 43.8% margin. [FIS Q3 2026 earnings presentation](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), pp. 21 and 23.

Recurring revenue represented 79.8%, 80.1% and 80.0% of revenue in 2023-2025 and 82.0% in Q3 2026. Q3 Banking was 84% recurring and Capital Markets 75%. Recurrence improves visibility but is not itself a competitive barrier. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Note 6, pp. 73-75. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Note 4, pp. 14-16.

### Current company guidance

These are management’s ranges, not research forecasts.

**2026 guidance — S:**

- Revenue: **$13,445-$13,505**
- Adjusted EBITDA: **$5,565-$5,605**
- Adjusted EPS: **$5.82-$5.89**
- Free cash flow excluding cash taxes on divestitures: **$2,150-$2,250**
- Pro-forma revenue growth: **3.1%-3.6%**
- Banking pro-forma growth: **3.5%-4.0%**
- Capital Markets growth: **2.0%-2.5%**
- Adjusted EBITDA margin: **41.4%-41.5%**, up 20-30 basis points pro forma

**Preliminary 2027 framework — S:**

- Consolidated pro-forma revenue growth: **-0.5% to +1.0%**
- Banking: **0% to +1.5%**
- Capital Markets: **-1.5% to +0.5%**
- Banking recurring revenue: approximately **3%** growth
- Capital Markets recurring revenue: **mid-single-digit** growth
- Non-recurring/professional-services mix: **2.5-3.0 percentage-point headwind**
- Adjusted EBITDA margin: **down 100 basis points to flat**
- Adjusted EPS: **high-single-digit to low-double-digit decline**
- Free cash flow: approximately flat

The stated 2027 causes include lapping strategic deals and termination fees, exiting an equipment-reseller activity and shifting toward recurring revenue. [FIS Q3 2026 earnings presentation](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), pp. 15-20. [FIS Q3 2026 release](https://fisglobal.gcs-web.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), “Full-Year Outlook.”

### Non-recurring and normalization items

| Period | Item, amount and financial-statement location |
|---|---|
| 2021 | **S:** $511 acquisition/integration/other expense in Corporate & Other, including $155 accelerated stock compensation; $194 asset impairments; $153 indirect Worldpay support cost; $528 loss on debt extinguishment in other expense; $227 net gain on sales/investments, principally the $225 Cardinal Holdings gain. |
| 2022 | **S:** $581 acquisition/integration/other; $103 continuing-operation impairments; $180 indirect Worldpay support; $17,606 Worldpay discontinued-operation impairment; $53 net gain on sales/investments. |
| 2023 | **S:** $482 acquisition/integration/other; $113 continuing-operation impairments; $167 indirect Worldpay support; $6,844 Worldpay goodwill impairment and $1,909 held-for-sale loss in discontinued operations; $97 loss on businesses/investments. |
| 2024 | **S:** $624 acquisition/integration/other; $52 impairments; $174 debt-extinguishment loss; $62 loss on businesses/investments; $578 Worldpay disposal-group loss and $1,062 tax benefit in discontinued operations. |
| 2025 | **S:** $689 acquisition/integration/other: acquisition/integration $136, transformation $157, severance $247, Worldpay separation $54, program-specific SBC $33 and other $62; $18 impairments; $119 loss on businesses/investments, including the $108 Worldpay contingent-consideration write-off; $526 equity-method loss, materially affected by Worldpay investor-level tax. |
| 9M 2026 | **S:** $532 acquisition/integration/other: M&A $180, transformation $342 and other $10, including $154 severance; $104 impairments comprising $72 software, $16 goodwill, $14 deferred contract costs and $2 other; $15 contingent-consideration remeasurement loss; $2 sale gain; $2,214 net equity-method gain, principally the Worldpay disposal. |
| TTM Sep. 2026 | **D:** $718 acquisition/integration/other; $118 impairments; $20 net loss on businesses/investments; and a $2,380 positive TTM equity-method line. The latter includes the Worldpay disposal and tax/intra-entity effects and should not be removed wholesale without the detailed Q4 2025 Worldpay contribution. |

Sources: [FIS 2023 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689324000015/fis-20231231.htm), Notes 3 and 23; [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), pp. 39-40, 55 and Note 22; [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Notes 2, 5-6, 8 and 11.

**J:** Because this cost category has persisted for six years, later normalization should distinguish genuinely terminating Worldpay separation costs from recurring restructuring, platform rationalization, acquisition and severance spending.

## Balance sheet, debt and excess assets

### Debt

At September 30, 2026:

- **S:** Short-term borrowings were **$3,904**, comprising $3,791 of U.S. commercial paper and $113 of euro commercial paper.
- **S:** Long-term debt including current maturities was **$16,865**.
- **D:** Total debt was therefore **$20,769**.
- **S:** Effective weighted-average interest cost was 3.9%, weighted-average maturity 3.7 years; 78% was fixed and 22% variable. A 100-basis-point increase on variable debt would add approximately $46 million of annual interest.
- **S:** Long-term principal maturities were $38 in the remainder of 2026, $1,710 in 2027, $4,301 in 2028, $3,457 in 2029, $1,729 in 2030 and $5,904 thereafter.
- **S:** Revolver availability was approximately $3.0 billion.

[FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Note 7, pp. 20-21; Liquidity, p. 41; Market Risk, p. 43.

### Cash and excess assets

- **S:** Cash and equivalents were **$740**. Restricted cash of $25 is excluded. Settlement assets of $587 are operational and substantially offset by $638 of settlement payables; they are not excess assets.
- **S:** Approximately $392 of cash was held by foreign entities, but FIS did not describe it as legally trapped. A portion of domestic cash represented deposits in transit.
- **J:** Minimum operating cash is **$600**, based on FIS’s historical year-end cash of $440 in 2023, $834 in 2024 and $599 in 2025, its $12.938 billion revenue scale, settlement timing and commercial-paper dependence.
- **D/J:** Excess cash is therefore **$140**.
- **J:** The $13 equity-method investment is not treated as an excess asset because its nature and separability are not sufficiently disclosed. No other latest-quarter investment is identified as readily saleable excess capital.
- **Limitation:** FIS sold its prepaid business on October 20, 2026 for gross proceeds above $100 million, but net proceeds, tax, transaction costs and the resulting valuation-date cash balance were not disclosed; no amount is added.

[FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), balance sheet p. 2, Note 5 pp. 16-17, and Liquidity p. 41. [FIS Q3 2026 release](https://fisglobal.gcs-web.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), “Portfolio actions.”

## Company investigation

### Business model and operating drivers

**Banking Solutions.** FIS sells core-account processing, digital banking, issuer processing, payments, fraud, card, wealth/retirement, item-processing and output services to global, regional and community banks, credit unions, commercial lenders, governments and other organizations. Products are sold bundled or stand-alone, typically under multi-year processing arrangements. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Business, pp. 6-8 and Note 22.

**Capital Markets.** FIS supplies recordkeeping, trading, data/analytics, financing, treasury, risk, lending, asset-management and brokerage technology to asset managers, private-equity firms, brokers, insurers, asset/auto financiers and multinational corporations. Delivery ranges from licensed customer-managed software and consulting to fully outsourced end-to-end operations. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Business, pp. 8-9 and Note 22.

**Revenue mechanics — S:**

- Transaction-processing and services revenue varies with payments, transactions, accounts, trades, users, service hours or computing resources. Tiered pricing often includes monthly minimums; processing contracts usually last at least one year, although distinct hosting may be cancellable on 30 days’ notice.
- Maintenance is generally fixed-fee, paid in advance monthly, quarterly or annually, and may span multiple years.
- Software licences are normally non-recurring and recognized at delivery unless bundled with significant updates/customization.
- Professional services run from weeks to years and are billed by fixed fee, milestones or time and materials.
- Early termination fees are non-recurring and recognized over the remaining performance-obligation period.

[FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Revenue Recognition, Note 2(p), pp. 63-66.

**Owner-cash-flow drivers:**

1. Accounts, transactions, users and trading activity processed.
2. Contract renewal, price and deconversion rates.
3. Mix between recurring processing/maintenance and licences, professional services, hardware and termination fees.
4. Segment operating leverage and service reliability.
5. Software, equipment and implementation spending.
6. Deferred contract costs, receivables and customer prepayments.
7. Interest expense and debt repayment after the Issuer financing.
8. Transformation, integration and severance cash costs.

### Industry structure, rivals and substitution

The industry has several scaled horizontal processors, specialist capital-markets vendors, cloud-native entrants and customers capable of running systems internally. FIS’s filing describes competition on functionality, integration, service, price, experience and technology and identifies in-house processing and newer technology providers as substitutes, but does not name rivals or disclose product-level market shares. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Business and Risk Factors, pp. 9-17.

**Main-rival identification is a judgment based on overlapping products.** Public primary sources do not provide a consistent denominator from which comparable core-banking, issuer-processing or capital-markets market shares can be established. Reported company economics are useful scale proxies, not market shares:

| Company | Relevant overlap and latest primary-source economics |
|---|---|
| FIS | Banking/core/issuer and capital markets. TTM revenue $12.938bn; 16.38% GAAP operating margin. Over 90m core-bank accounts, over 1bn issuer accounts on file and over 52bn YTD card transactions. |
| Fiserv | Core, issuer, account processing and payments. 2025 revenue $21.193bn, operating income $5.818bn and 27.5% GAAP operating margin; Financial Solutions GAAP margin 45.3%. |
| Jack Henry | U.S. community/regional bank and credit-union core, digital and payments; approximately 7,400 clients. FY2026 revenue $2.544bn and operating income $635m, a derived 24.96% margin. |
| Broadridge | Capital-markets and wealth/investment-management technology and operations. FY2026 total revenue $7.477bn, GTO recurring revenue $1.916bn and operating income $1.301bn, a derived 17.40% margin. |
| Other specialists | **J:** Temenos, Finastra, Oracle, SS&C, Nasdaq/Adenza and multiple cloud-native or product-specific firms overlap with individual FIS products; comparable primary-source share data were not established. |

Sources: [FIS Q3 2026 presentation](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), p. 5; [Fiserv 2025 results filed with the SEC](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm), financial tables; [Jack Henry FY2026 10-K](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm), Business and financial statements; [Broadridge FY2026 10-K](https://www.sec.gov/Archives/edgar/data/1383312/000162828026052243/br-20260630.htm), Business and pp. 38-41.

**Entry and substitution threats:**

- New entrants can initially target a module rather than replace an entire core.
- Open APIs and cloud delivery can reduce integration and infrastructure barriers over time.
- Banks can insource selected functions, particularly after consolidation increases scale.
- Large customers can force price concessions at renewal.
- Technology failure, cyber incidents or poor service can overcome otherwise high switching costs.
- FIS’s 2027 plan to exit equipment resale and accept lower non-recurring work shows that parts of the current revenue base carry no durable barrier.

### Customers and suppliers

**Customer concentration — S/J:** FIS does not report a customer representing 10% or more of revenue and describes trade receivables as spread across a large, geographically diverse client base. This supports low single-customer concentration, but segment-level top-ten concentration is not disclosed. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Note 21, p. 92.

**Contracted demand — S:** At September 30, 2026, remaining performance obligations were approximately **$24.5 billion**: about 34% expected within 12 months, another 25% in months 13-24 and the balance thereafter. The figure excludes renewals not yet contracted and variable Issuer consideration whose future volume cannot be estimated. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Note 4, p. 16.

**Customer power — S:** Large institutions can demand price cuts, reduce services, insource or merge into customers of competitors. Smaller customers also exert renewal pressure. Thus switching costs create retention but do not confer unrestricted pricing power. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Risk Factors, pp. 15-16.

**Suppliers — S/J:** FIS depends on third-party software, hardware, data processing, market data, connectivity, cloud/infrastructure, outsourced labor and financial institutions used in settlement and treasury operations. The company does not disclose a supplier exceeding a material concentration threshold. Commodity hardware and cloud services are available to rivals, so supplier relationships are operating dependencies rather than moats. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Risk Factors and Note 22 expense categories.

### Unit economics and capital returns

FIS does not disclose customer acquisition cost, matched customer revenue and processing volume, gross/net revenue retention, deconversion cost, customer-level implementation capital or segment invested capital. It explicitly does not allocate resources based on segment assets. Consequently, a defensible customer-level lifetime value, segment ROIC or incremental return on new processing volume cannot be established. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Note 22.

Available proxies:

- **S:** 2025 pro-forma Banking revenue/adjusted EBITDA was $9,463/$4,162; Capital Markets was $3,267/$1,747.
- **S:** Issuer’s 2025 revenue/adjusted EBITDA was $2,509/$1,100.
- **D:** The $13,473 Issuer purchase price equals **5.37× revenue**, **12.25× adjusted EBITDA**, or an **8.16% pre-capex, pre-tax adjusted-EBITDA yield**. That is not ROIC.
- **S:** FIS had $1,306 of deferred contract costs at September 30, 2026 and invested $292 through the 9M cash-flow working-capital bridge.
- **D:** TTM capex was 11.24% of revenue and D&A 18.84%. Purchase-accounting amortization makes D&A exceed current capex; economic maintenance capex cannot be inferred by equating the two.

### Management, incentives and capital allocation

**Leadership — S:** Stephanie Ferris has been CEO and president since December 2022. James Kehoe stepped down as CFO on November 5, 2026; Alexandra Brooks, Chief Accounting Officer since October 2024, became interim CFO. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Item 5, pp. 45-46. [FIS 2026 proxy](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000026/fis-20260428.htm), executive biographies.

**Major allocation record:**

- **S:** FIS recorded a **$48,245 million** Worldpay purchase price in 2019: $3,423 cash, $38,635 shares, $5,738 debt payoff and $449 converted awards. [FIS Q2 2020 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689320000200/fis-20200630.htm), Note 3.
- **S:** Worldpay then generated $17,606 of discontinued impairment in 2022 and $6,844 of goodwill impairment plus $1,909 of held-for-sale loss in 2023.
- **S:** In January 2024 FIS sold 55% at an $18.5 billion enterprise value and received over $12 billion of net proceeds. [FIS Worldpay disposition 8-K](https://www.sec.gov/Archives/edgar/data/1136893/000119312524021392/d761353d8k.htm), Item 2.01.
- **S:** The remaining Worldpay interest was exchanged in January 2026 as part of acquiring Issuer for $13,473 total consideration, including $7,695 cash.
- **D:** Issuer was bought at 12.25× its disclosed 2025 adjusted EBITDA before synergies.
- **S:** 2023-2025 financing cash flows show $8,022 of cumulative net debt repayment, $5,992 of treasury-stock activity and $2,878 of dividends. In 9M 2026 FIS borrowed a net $7,677, paid $687 of dividends and spent $142 on treasury stock.
- **S:** Repurchases and tuck-in M&A are temporarily curtailed while FIS targets gross leverage of approximately 2.8×; dividends are intended to grow with adjusted EPS. [FIS Q3 2026 release](https://fisglobal.gcs-web.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), capital-allocation discussion.

**Incentives — S:** The 2025 annual cash incentive weighted revenue 40%, adjusted EBITDA 30%, adjusted EPS 20% and Net Promoter Score 10%. PSUs weighted adjusted revenue growth and adjusted EPS growth equally, with a relative-TSR modifier. CEO target compensation was 94.5% at risk; 82% was long-term incentive and 65% of that was PSUs. These align management with adjusted growth and shareholder returns, but reliance on adjusted metrics creates an incentive to exclude persistent integration and restructuring costs. [FIS 2026 proxy](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000026/fis-20260428.htm), pp. 50-68.

### Governance, ownership and reporting

- **S:** One capital-stock class, one vote per share; no controlling shareholder.
- **S:** At April 13, 2026, Vanguard owned 13.4%, Dodge & Cox 9.5%, JPMorgan 8.6%, BlackRock 7.5% and Capital Research 5.5%. Directors and officers owned 1.427 million shares/options, less than 1%; Ferris beneficially owned 929,708 including exercisable options.
- **S:** CEO/CFO/other-executive/director ownership guidelines are 10×/3×/2× salary and 5× annual cash retainer; hedging and pledging are prohibited.
- **S:** No related-person transaction requiring review or disclosure had occurred since January 1, 2025.
- **S:** KPMG has audited FIS since 2004 and issued unqualified 2025 financial-statement and internal-control opinions.
- **Unresolved:** The 2025 10-K cover checked both the “correction of an error” and “recovery analysis” boxes, but no explanatory correction table or amount was found. The proxy says there were no clawbacks in 2025. This prevents assessing whether the correction affected the historical ratios used here.
- **S:** The Q3 2026 control assessment excluded Issuer during the permitted first year after acquisition. Issuer represented approximately 19% of Q3 revenue and 33% of consolidated assets, principally goodwill, software and intangibles.

Sources: [FIS 2026 proxy](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000026/fis-20260428.htm), pp. 12, 33, 68, 92-95; [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), cover and auditor reports pp. 48-50; [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Controls, pp. 44-45.

### Litigation, guarantees and regulation

**Worldpay litigation — S:** A federal securities class action alleged misleading disclosures about Worldpay valuation, integration and synergies. The parties settled in late 2025; insurance is expected to pay substantially all of the settlement, and the court granted final approval on July 9, 2026. Related shareholder derivative actions remain subject to FIS’s November 2025 dismissal motion following the board committee’s recommendation to reject shareholder demands. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Note 9, pp. 24-25.

**Worldpay guarantees — S:** FIS guarantees Worldpay standby letters of credit through December 31, 2026; capacity was $289 million at September 2026 and undrawn. The $378 million CVR obligation matures in October 2027. Other guarantees have no estimable maximum, although Worldpay must indemnify FIS and management considers loss remote. [FIS Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Note 2, pp. 10-11.

**Regulatory perimeter — S:**

- FIS is examined through the FFIEC Multi-Regional Data Processing Servicer program by banking regulators including the FDIC, OCC, Federal Reserve, NCUA and CFPB.
- Brokerage and transfer-agent activities are subject to SEC, FINRA, FCA and other national regulators.
- Payment, money-transmission, privacy, credit-reporting, AML, sanctions, consumer-credit and cybersecurity laws apply across jurisdictions.
- FIS was designated an EU DORA critical ICT third-party provider in November 2025, subjecting it to direct European oversight, information requests, investigation, inspection, recommendations and potential penalties. The designation evidences systemic scale but also raises compliance cost and outage scrutiny. [FIS 2025 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Government Regulation, pp. 10-13. [European Banking Authority, “ESAs designate critical ICT third-party providers”](https://www.eba.europa.eu/publications-and-media/press-releases/european-supervisory-authorities-designate-critical-ict-third-party-providers-under-digital), November 18, 2025.
- CFPB Section 1033 open-banking compliance dates were stayed by a federal court on October 29, 2025, while the CFPB considers amendments. The eventual rule can change API, data-access, privacy and implementation obligations but its timing and content remain unsettled. [CFPB, Personal financial data rights](https://www.consumerfinance.gov/compliance/compliance-resources/other-applicable-requirements/personal-financial-data-rights/), “Featured topic.”

### Outside-view cross-check

A practitioner discussion highlighted the tension between FIS’s high recurring-revenue percentage and its weak preliminary 2027 growth, as well as possible distortion from termination fees. Another questioned the Issuer price and added leverage. These are outside judgments, not inputs. The primary presentation confirms the termination-fee/non-recurring headwind, the 12.25× pre-synergy EBITDA purchase multiple and the debt increase; it does not establish that the acquisition will destroy value. [Reddit, “FIS dropped 24% after earnings…”](https://www.reddit.com/r/ValueInvesting/comments/1xohwgn/fis_dropped_24_after_earnings_i_think_theres_more/) and [Reddit, “Fidelity National Information Services”](https://www.reddit.com/r/HiddenValueStocks/comments/1vca95y/fidelity_national_information_services_fis/).

## Required closing tables

### Baseline

| Line | Latest fiscal year 2025 | Current YTD 9M 2026 | Prior-year YTD 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue — S/D | 10,677 | 10,126 | 7,865 | **12,938** |
| Net income attributable to FIS — S/D | 382 | 2,954 | (128) | **3,464** |
| D&A — S/D | 1,883 | 1,969 | 1,415 | **2,437** |
| Capex including financed assets — S/D | 1,174 | 1,086 | 806 | **1,454** |
| Working-capital investment — D | 510 | 821 | 330 | **1,001** |
| SBC expense, not added back — S/D | 181 | 146 | 136 | **191** |
| Operating income — S/D | 1,741 | 1,590 | 1,212 | **2,119** |
| Net borrowing — D | 1,080 | 7,677 | 1,004 | **7,753** |
| Pre-acquisition owner-cash bridge — D | 1,661 | 10,693 | 1,155 | **11,199** |
| Cash acquisition reinvestment — S/D | 573 | 7,859 | 574 | **7,858** |
| Owner cash after cash acquisitions — D | 1,088 | 2,834 | 581 | **3,341** |
| Known Issuer noncash consideration — S | — | 5,778 | — | **5,778** |
| Owner cash after known economic reinvestment — D | 1,088 | (2,944) | 581 | **(2,437), upper bound** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Embedded core, issuer and capital-markets systems | Switching costs and lock-in | Retained/captive demand, high renewal and some renewal pricing power | Data migration, implementation expense, retraining, workflow redesign, regulatory validation, operational risk and multi-year contracts; evidenced by high-90s recurring-ACV renewal and $24.5bn RPO | Contract deconversion; service/cyber failure; bank consolidation or insourcing; cloud/open APIs making migration materially cheaper and safer | **Structural**, but erosion can occur through technology change, customer power and execution failure |
| Scaled regulated processing infrastructure | Efficient scale and entry deterrence | Spreads infrastructure, security, compliance and product-development costs across large volumes and lets FIS serve large/global institutions | Sunk platform investment, continuous regulatory/security spending and the operating credibility required to process over 90m core accounts, over 1bn issuer accounts and over 52bn YTD card transactions | Cloud or third-party infrastructure commoditizes the fixed-cost requirement; specialist entrants win modules; volume loss raises unit cost | **Structural**, with rival entry and substitution as erosion channels |
| Existing licences, registrations and supervisory standing | Regulatory and reimbursement standing | Eligibility and client trust to provide regulated processing, brokerage, transfer-agent and critical EU ICT services | Existing licences, registrations, FFIEC/MDPS examination, SEC/FINRA/FCA oversight and DORA designation | Revocation, material adverse examination, rule change, customer migration to an equally approved rival or operational failure | **Structural**, but confers limited differentiation against already regulated peers |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Approximately 82% recurring revenue | Cushion/diversification and result mistaken for cause | Cash-flow visibility and funding resilience; renewal economics still depend on switching costs |
| High-90s renewal | Result mistaken for cause | Evidence supporting switching costs; not a separate moat |
| 90m core accounts, 1bn issuer accounts, 52bn transactions | Result mistaken for cause | Scale evidence only where sunk regulatory/infrastructure cost is the barrier |
| Broad integrated product suite | Product merit unless rivals cannot match access | Cross-sell potential and outcome execution |
| “Most comprehensive data set” and prospective AI products | Contingent or unproven proprietary-data advantage | Product/outcome probability; rights, exclusivity and demonstrated economic uplift are not disclosed |
| Patents, trade secrets and copyrights | Capability claim; no material patent, exclusivity period or protected economic benefit disclosed | Legal risk protection, not terminal moat |
| Open APIs, cloud, machine learning and modernization spending | Capability claim/product merit | Required reinvestment and technology-substitution risk |
| Approximately 40% fewer service incidents YTD | Product merit/capability claim without peer comparison or durable barrier | Execution quality and customer-retention evidence |
| Brand and trust | No measured price premium or customer preference disclosed | Customer-retention judgment only |
| Partnerships, cloud providers and capital-market access | Support rivals can obtain | Supplier/funding analysis |
| Cash liquidity and investment-grade objective | Cushion, not a rival-blocking mechanism | Debt/refinancing risk |
| Digital-finance market growth | Market opportunity that attracts entrants | Industry demand, not margins or terminal returns |
| Worldpay/Global Payments TSA and commercial agreements | Time-limited contractual support, not inaccessible distribution | Transition risk through June 2027/January 2028 |
| Management experience and transformation culture | Capability claim without an unmatched evidenced result | Execution and capital-allocation assessment |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can recurring growth offset the 2027 non-recurring decline? | Management guides to ~3% Banking recurring and mid-single-digit Capital Markets recurring growth, but consolidated growth of -0.5% to +1.0% because services, licences, reseller revenue and termination fees decline. [Q3 presentation, pp. 16-17](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418) | Quarterly recurring revenue, new-sales implementation, termination-fee and reseller-exit disclosures through 2027 |
| Will the Issuer acquisition earn above its cost of capital after capex, tax and integration? | $13.473bn price; 12.25× 2025 adjusted EBITDA; $1.920bn revenue but only $110m pretax income from Jan. 9-Sep. 30; preliminary PPA includes $6.984bn goodwill. [Q3 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm) | Issuer-specific capex, cash tax, retention, synergy and invested-capital reporting after integration |
| Is Banking goodwill impaired? | Banking goodwill $19.917bn; only ~7% fair-value cushion after reduced management projections. [Q3 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm) | 2026 annual impairment test, updated projections/discount rate and disclosed sensitivity |
| How quickly can leverage fall without suppressing product investment? | Debt $20.769bn, 3.7-year weighted maturity, $4.301bn due 2028 and $3.457bn in 2029; repurchases/M&A curtailed toward ~2.8× gross leverage. [Q3 10-Q, Note 7 and Liquidity](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm) | Quarterly gross/net leverage, cash interest, debt retirement and capex/software-development progress |
| What are true retention, pricing and customer unit economics? | High-90s ACV renewal and $24.5bn RPO, but no matched gross/net retention, customer acquisition cost, deconversion rate, segment capital or volume/revenue cohort data | Customer-cohort disclosure, segment invested capital and matched volume/revenue/pricing data |
| How much of the working-capital increase is temporary? | TTM investment is $1.001bn, driven by receivables, prepaids/other assets and deferred contract costs; acquisition and implementation effects are not separated | 2026 10-K bridge separating organic, Issuer/acquisition, contract implementation and timing movements |
| What exactly was corrected in the 2025 financial statements? | 10-K cover says error corrections required a compensation-recovery analysis; no correction table or amount was located; proxy says no 2025 clawbacks. [2025 10-K cover](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm) | Identification of the affected accounts, periods and amounts in a filing, amendment or auditor clarification |