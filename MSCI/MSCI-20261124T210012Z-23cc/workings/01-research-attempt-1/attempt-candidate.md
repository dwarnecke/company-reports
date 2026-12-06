# MSCI Inc. research

**Ticker:** MSCI  
**Security:** MSCI Inc. common stock, $0.01 par value, listed on the New York Stock Exchange  
**Valuation date:** November 24, 2026, read from the system clock  
**Financial period:** TTM ended September 30, 2026  
**Currency:** US dollars; financial figures are in millions unless stated otherwise

Evidence labels used below:

- **S — sourced:** directly reported by MSCI or another primary source.
- **D — derived:** calculated from sourced figures.
- **J — judgment:** analytical interpretation, including moat durability.
- **M — management measure:** non-GAAP measure defined by MSCI.

The reproducible calculations, inputs, TTM bridge and decimal-arithmetic check are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261124T210012Z-23cc/workings/01-research-baseline.ps1).

## 1. Baseline

### Financial reconstruction

TTM figures are derived as:

> FY2025 + nine months ended September 2026 − nine months ended September 2025.

The source periods are MSCI’s audited 2025 statements and September 2026 Form 10-Q. The TTM result is therefore derived from audited annual and unaudited interim figures. ([MSCI 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 8, statements of income and cash flows, pp. 64–67; [MSCI Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), financial statements, pp. 4–9; retrieved November 24, 2026.)

TTM operating cash flow was $1,614.846 million. After $39.619 million of property and equipment additions and $120.542 million of capitalized software, derived free cash flow was $1,454.685 million. After the additional $174.700 million of cash acquisitions, it was $1,279.985 million. These are cash-flow constructions, not company-defined free cash flow and not forecasts.

The working-capital calculation includes the cash-flow-statement movements in accounts receivable, prepaid and other current assets, accounts payable, accrued compensation, other accrued liabilities and deferred revenue. It excludes income-tax balances, leases and non-current operating accounts. Positive values denote a cash investment; negative values denote a cash source. This definition produced a $41.231 million TTM use of cash. Because MSCI bills many subscriptions in advance, deferred-revenue timing can materially move this figure between periods.

“Other reinvestment” is capitalized software plus cash business acquisitions, net of acquired cash. Acquired technology and customer intangibles are embedded in acquisition prices rather than separately added again. The filings do not provide a separate capitalized-R&D cash-flow line.

### Earnings normalization and one-offs

Reported TTM net income was $1,383.705 million. An illustrative normalization is $1,344.843 million, calculated as follows:

| Adjustment | Treatment | Amount |
|---|---:|---:|
| Reported TTM net income | Starting point [D] | $1,383.705 |
| 2026 restructuring-related discrete tax benefit | Remove [S] | $(88.000) |
| 2025 restructuring-related discrete tax expense | Reverse [S] | $38.124 |
| 2025 investee loss | Add back after a judgmental 20% tax rate [S/J] | $9.414 |
| 2026 acquisition costs | Add back after a judgmental 20% tax rate [S/J] | $1.600 |
| Illustrative normalized TTM net income | Derived | **$1,344.843** |

The tax expense and subsequent benefit arose from MSCI’s legal-entity restructuring. The $88 million benefit should not be treated as an ongoing tax-rate improvement. The normalization also removes the unusual investee loss and small acquisition cost, but does **not** add back acquired-intangible amortization: amortization is non-cash in the current period, but represents the consumption of assets MSCI paid to acquire. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 7 non-GAAP reconciliation and Note 10, pp. 57–59 and 87–89; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), Notes 5 and 10 and MD&A, pp. 13–14, 18–19 and 27–29; retrieved November 24, 2026.)

Earlier years also contain material unusual items:

- FY2023 net income included a $143.0 million non-cash, non-taxable remeasurement gain when MSCI obtained control of Burgiss, partly accompanied by $8.6 million of related tax expense. FY2023 GAAP net income is therefore not a clean operating comparison. **S**
- FY2024 included $6.951 million of acquisition and integration costs and a $1.510 million debt-extinguishment loss. **S**
- FY2025 contained $11.768 million of investee loss and the $38.124 million restructuring-related tax charge. **S**

### Debt and liquidity

At September 30, 2026, MSCI had $6.760 billion of debt principal, $6.7169 billion of carrying-value debt and $261.0 million of cash, for derived net debt of $6.499 billion measured using principal. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), balance sheet p. 4 and Note 7, pp. 15–16; retrieved November 24, 2026.)

| Instrument | Principal | Maturity | Rate |
|---|---:|---:|---:|
| Senior notes | $1,000m | November 15, 2029 | 4.000% |
| Senior notes | $900m | September 1, 2030 | 3.625% |
| Revolving credit facility | $810m | August 20, 2030 | Variable; 5.3% weighted at September 30 |
| Senior notes | $1,000m | February 15, 2031 | 3.875% |
| Senior notes | $600m | November 1, 2031 | 3.625% |
| Senior notes | $700m | August 15, 2033 | 3.250% |
| Senior notes | $1,250m | September 1, 2035 | 5.250% |
| Senior notes | $500m | March 15, 2036 | 5.150% |

There are no contractual principal maturities before November 2029. The maturity clusters are $1.0 billion in 2029, $1.71 billion in 2030 and $1.6 billion in 2031. MSCI had $790 million unused under its $1.6 billion revolver. Reported covenant leverage was 2.90 times versus a normal maximum of 4.25 times, or 4.50 times temporarily following a qualifying acquisition. **S**

TTM operating income covered TTM interest expense approximately 6.86 times. **D** The ratio is healthy on current earnings but does not eliminate refinancing and capital-allocation risk.

MSCI has used substantial borrowing capacity to return capital. During 2025 it spent $2.484 billion on repurchases and $556.5 million on dividends while generating $1.588 billion of operating cash flow. During the first nine months of 2026 it spent approximately $1.097 billion on repurchases. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), cash-flow statement p. 67; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), cash-flow statement p. 9 and issuer-purchases table, p. 48; retrieved November 24, 2026.)

### Share count

MSCI reported 71.5 million actual common shares outstanding on October 13, 2026. The latest diluted weighted-average count was 72.3 million for Q3 2026. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), cover and Note 12, p. 29; retrieved November 24, 2026.)

A literal current diluted count is unavailable: diluted shares are an income-statement weighted average rather than a point-in-time balance, and MSCI continued repurchasing shares after quarter-end. The next stage should use 72.3 million as the latest disclosed diluted base, then separately model subsequent repurchases and equity awards rather than treating 71.5 million actual shares as fully diluted.

## 2. How the business works

MSCI serves approximately 6,800 institutional clients in more than 100 countries. Customers include asset managers, asset owners, banks, broker-dealers, hedge funds, wealth managers, insurers, custodians and corporations. Revenue comes primarily from recurring subscriptions and fees linked to the assets in investment products using MSCI indexes. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 1, pp. 2–8; retrieved November 24, 2026.)

FY2025 revenue consisted of:

- Recurring subscriptions: $2,278.704 million. **S**
- Asset-based fees: $770.670 million. **S**
- Non-recurring revenue: $85.085 million. **S**

September 2026 annualized run rate was $3,571.9 million, comprising $2,596.3 million of subscription run rate and $975.6 million of asset-based run rate. Total run rate was up 12.1%; MSCI reported 12.0% organic growth. The annualized retention rate was 95.2%. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), MD&A run-rate tables, pp. 36–38; retrieved November 24, 2026.)

“Run rate” is a contract-based management metric, not GAAP revenue and not a guarantee that all contracts will convert to revenue. Asset-based run rate also moves with markets.

### Index

Index sells benchmarks, index data, constituent and corporate-action files, customized indexes and index-linked licensing. Customers use these products for portfolio construction, performance benchmarking, mandates, exchange-traded products, derivatives, research and regulatory reporting.

Revenue has two different drivers:

1. Subscription revenue depends on contracted products, client count, modules, data delivery, pricing, retention and new sales.
2. Asset-based fees depend on the AUM of linked ETFs and other investment products, net flows, market levels, product mix and contractual basis-point rates.

FY2025 Index revenue was $1,786.808 million. Of this, 43.1% was asset-based. September 2026 Index run rate was $2,082.7 million: $1,107.1 million subscriptions and $975.6 million asset-based fees. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 1 and Item 7, pp. 3–4 and 43–47; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), MD&A pp. 31–32 and 36; retrieved November 24, 2026.)

Average AUM in ETFs linked to MSCI indexes was $2.685 trillion for the first nine months of 2026, versus $1.924 trillion in the comparable 2025 period. The associated average fee rate declined. Thus recent asset-fee growth contains both a strong AUM tailwind and continuing price/mix compression. **S/J**

MSCI states that more than $22.8 trillion of global AUM was benchmarked to MSCI indexes as of June 30, 2026. This is a company-calculated measure and is not an audited market-share statistic. ([MSCI, Q3 2026 earnings presentation](https://ir.msci.com/static-files/fcc7e336-f745-41cd-9e2d-b9603fec41f5), p. 6; retrieved November 24, 2026.)

### Analytics

Analytics provides risk management, performance attribution, portfolio construction, optimization, stress testing, liquidity and climate-risk tools. Products include applications, data, models, APIs and integrated delivery into client systems. Revenue is predominantly subscription-based and depends on seats, modules, portfolio coverage, data consumption, price, retention and implementation success.

FY2025 revenue was $714.397 million and adjusted EBITDA was $342.530 million. During the first nine months of 2026, revenue increased 7.2%, but adjusted EBITDA declined 0.9% as expenses rose 14.8%. September 2026 run rate was $793.5 million, up 6.9%, and annualized retention was 94.6%. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 1 pp. 4–5 and Note 13 pp. 92–93; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), MD&A pp. 33 and 36–38; retrieved November 24, 2026.)

The evidence shows sticky revenue but a current investment/margin trade-off. It does not yet establish whether the extra spending is temporary platform investment or a higher enduring cost base.

### Sustainability and Climate

Sustainability and Climate provides ESG ratings and data, climate metrics, screening, regulatory datasets, geospatial analysis and portfolio tools covering more than 9,000 entities. Revenue is mainly subscription-based, driven by datasets, coverage, modules, users, regulatory demand, renewals and pricing.

FY2025 revenue was $353.915 million and adjusted EBITDA was $128.477 million. September 2026 run rate was $384.8 million, up 3.8% reported but only 2.4% organically. Annualized retention was 92.2%, the lowest of MSCI’s segments. First-nine-month net new recurring sales were $1.7 million, versus $9.5 million in the comparable period. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 1 pp. 5–6 and Note 13 pp. 92–93; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), MD&A pp. 34 and 36–38; retrieved November 24, 2026.)

This segment is exposed both to regulatory demand and to political, methodological and greenwashing disputes. Regulation may support demand for auditable data while simultaneously increasing MSCI’s compliance cost and liability.

### Private Assets

Private Assets combines private-capital benchmarking and analytics, real-asset transaction data and newer private-company valuation and climate products. Revenue comes from subscriptions, data licenses and analytical services. MSCI says the Burgiss data set draws from original general-partner documents supplied through limited partners, providing a harder-to-replicate history than public-data aggregation alone.

FY2025 revenue was $279.339 million and adjusted EBITDA was $69.437 million. September 2026 run rate was $310.9 million, up 8.9% reported and 9.2% organically. Annualized retention was 93.9%. During the first nine months of 2026, revenue rose 6.5%, but adjusted EBITDA declined 7.9% as expenses rose 11.4%. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 1 pp. 6–7 and Note 13 pp. 92–93; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), MD&A pp. 34 and 36–38; retrieved November 24, 2026.)

In 2026 MSCI acquired:

- Vantager, an AI-enabled private-markets platform;
- Compass, an index-services business;
- ApeVue and PM Insights, private-company pricing businesses; and
- First Street, a climate-risk data provider.

Cash used for acquisitions was $174.7 million in the first nine months. First Street had a $122.6 million accounting purchase price including contingent consideration, with up to another $130 million potentially payable under its arrangement. The three other transactions had an aggregate accounting purchase price of $95.4 million. Accounting purchase prices and reported cash acquisition spending differ because of contingent/non-cash consideration and acquired cash. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), Note 5, pp. 13–14; retrieved November 24, 2026.)

The acquired products broaden the addressable product set, but acquisitions themselves are not a moat. Their economics remain unproven while segment margins are under pressure.

## 3. Customers, suppliers and unit economics

### Customer concentration

BlackRock represented 10.8% of FY2025 consolidated revenue and 11.8% of revenue in the first nine months of 2026. It represented 19.8% of Index revenue in the latter period; 96.7% of that revenue was tied to BlackRock’s ETF and non-ETF AUM. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 1, p. 2; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), customer-concentration disclosures in Notes 2 and 13; retrieved November 24, 2026.)

Derived FY2025 BlackRock revenue was approximately $338.522 million. Using the disclosed 6,800 clients, consolidated revenue averaged approximately $460,950 per client, and operating expense averaged approximately $208,955 per client. Excluding BlackRock, the crude average was approximately $411,228 per remaining aggregated client. **D**

These are not true client unit economics: MSCI does not disclose customer-level servicing costs, sales costs, contract tenure or client definitions, and the customer distribution is highly skewed. The averages only establish scale and concentration.

BlackRock’s high switching cost supports MSCI, but the customer’s size gives it bargaining power over fee rates. MSCI also identifies basis-point pressure, client consolidation and self-indexing as risks.

### Suppliers and operating inputs

MSCI depends on third-party market data, exchange data, security identifiers, company information, cloud and technology services. Some data suppliers have exclusive rights or can raise prices, restrict use or compete downstream. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 1 pp. 7–8 and Item 1A, particularly data-supplier and technology risks, pp. 17–24; retrieved November 24, 2026.)

Research, data cleaning, model governance, client service, sales, infrastructure and cybersecurity are the main economic inputs. MSCI employed 6,268 people at year-end 2025, with 51% in Asia-Pacific. Approximately 16% of revenue was subject to direct foreign-currency exposure, while approximately 42% of operating expense was incurred in foreign currencies. **S**

Scale helps spread fixed research and infrastructure costs, but large competitors possess similar purchasing and technology scale. Scale is therefore a supporting barrier, not sufficient evidence of a moat by itself.

## 4. Industry and competitive position

### Indexed investing and ETFs

The Investment Company Institute reported:

- $95.202 trillion of worldwide regulated open-end fund assets at June 2026, including $22.433 trillion in ETFs.
- $22.137 trillion in US index mutual funds and ETFs in September 2026, equal to 54.5% of combined US long-term mutual-fund and ETF assets.
- $16.150 trillion of US ETF assets in September 2026, up 27.8% year over year, across 5,368 products.

These data demonstrate a large, growing index-product ecosystem but do not provide MSCI’s market share or separate market appreciation from organic inflows. ([Investment Company Institute, “Worldwide Regulated Open-End Fund Assets and Flows, Second Quarter 2026,”](https://www.ici.org/statistical-report/ww_q2_26) worldwide tables; [ICI, “Combined Estimated Long-Term Mutual Fund and ETF Assets and Net Issuance, September 2026,”](https://www.ici.org/research/stats/combined_active_index_0926) active/index tables; [ICI, “Exchange-Traded Fund Data, September 2026,”](https://www.ici.org/research/stats/etf/etfs-09-26) summary table; retrieved November 24, 2026.)

Primary-source data do not support a precise overall index-provider market share. MSCI’s $22.8 trillion benchmarked-AUM claim should therefore be treated as evidence of embedded scale, not as a directly comparable share of ICI assets.

Index competitors identified by MSCI include S&P Dow Jones Indices, FTSE Russell, Nasdaq, Bloomberg and Solactive, as well as clients developing indexes internally. The biggest structural competitive pressures are fee compression, self-indexing, rival bundling and concentration among major asset managers.

### Analytics and sustainability data

Analytics competitors include Bloomberg, BlackRock, FactSet, Axioma/SimCorp and clients’ internal systems. Sustainability competitors include Morningstar Sustainalytics, ISS, S&P Global, LSEG/Refinitiv and Bloomberg. Several competitors can bundle data, terminals, risk analytics and execution services.

AI can lower the cost of extracting and explaining data and accelerate software development. It may improve MSCI’s productivity, but it also lowers entry barriers for alternative analytics and data interfaces. MSCI expressly identifies AI-enabled competitors and technical debt as risks. The direction and net magnitude are not established by current evidence.

### Private markets

The SEC reported private-fund gross asset value of $29.995 trillion and net asset value of $19.248 trillion for 2026 Q1, versus $25.710 trillion and $16.250 trillion respectively one year earlier. The statistics cover Form PF filers rather than the entire private market, and gross asset value includes leverage; they are evidence of a large data domain, not a serviceable-market estimate for MSCI. ([US Securities and Exchange Commission, “Private Fund Statistics, First Calendar Quarter 2026,”](https://www.sec.gov/files/investment/private-funds-statistics-2026-q1.pdf), Table 2.1, p. 4; retrieved November 24, 2026.)

Private-assets competitors are fragmented across benchmarks, portfolio-monitoring software, transaction databases, valuation services and public-market-data vendors. MSCI has differentiated data access, but it has not established category dominance comparable with its flagship indexes.

## 5. Management, incentives and capital allocation

Henry A. Fernandez has been chief executive since 1998 and chair since 2007. Following President and COO Baer Pettit’s March 2026 retirement, Fernandez also assumed the president title. The board comprised Fernandez and ten independent directors, with an independent lead director. Fernandez beneficially owned approximately 3.08% of outstanding shares. ([MSCI 2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000023/msci-20260310.htm), board leadership pp. 20–24, ownership table pp. 75–76 and executive biographies; retrieved November 24, 2026.)

The CEO’s 2026 annual incentive is based on recurring net new sales, non-recurring sales, revenue and adjusted EPS. Long-term awards use cumulative revenue, adjusted EPS and absolute total shareholder return. Ownership requirements are 12 times salary for the CEO and eight times for other management-committee members, with a 25% net-share retention requirement.

Fernandez also received premium-priced options with a $15 million grant-date value and exercise prices of $1,000, $1,100 and $1,200, versus a $590.73 share price at grant. These options provide meaningful upside alignment. They may also reinforce a share-price and adjusted-EPS orientation. **J** Revenue and sales metrics partly offset that concern, but adjusted EPS can benefit from debt-funded repurchases without an equivalent improvement in enterprise value.

The combination of chair, CEO and president roles and Fernandez’s long tenure creates key-person and succession concentration. The independent lead director and largely independent board are counterweights, but not substitutes for a demonstrated operating succession.

CFO Andrew Wiechmann became interim principal accounting officer in August 2026 after the controller and chief accounting officer departed; Kristine Johnson became interim controller. MSCI did not report a related internal-control deficiency. This is a monitoring issue rather than evidence of accounting failure. ([MSCI Form 8-K dated August 7, 2026](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000049/msci-20260807.htm), Item 5.02; retrieved November 24, 2026.)

Capital allocation has favored acquisitions, dividends and aggressive repurchases. Repurchases shrink the claim count, but the combination of $6.499 billion net debt, rising interest cost and 2029–31 maturities makes purchase price and leverage central to whether those repurchases create value.

## 6. Regulation, litigation and operational risk

MSCI’s benchmark entities operate under UK and EU benchmark-administrator regimes. Regulation raises compliance costs but also makes benchmark governance, methodology controls and operational reliability necessary for participation. The US risk is different: MSCI discloses that a regulator could determine some index providers perform investment-adviser functions, which could impose new registration, fiduciary and compliance requirements. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Item 1 pp. 9–10 and Item 1A regulatory risks pp. 25–28; retrieved November 24, 2026.)

The EU ESG Ratings Regulation began applying on July 2, 2026. An ESMA list updated November 13, 2026 includes MSCI Solutions (Deutschland) GmbH among firms that made a transitional Article 51 notification. That permits transitional continuation but is **not** evidence of final authorization. ([ESMA, “ESG Rating Providers,”](https://www.esma.europa.eu/esmas-activities/investors-and-issuers/esg-rating-providers) authorization and transition information; [ESMA Article 51 notification list](https://www.esma.europa.eu/sites/default/files/2026-07/List_of_firms_that_have_notified_ESMA_under_Article_51_of_ESG_Ratings_Regulation.pdf), updated November 13, 2026, p. 1; retrieved November 24, 2026.)

MSCI reports ordinary-course lawsuits and regulatory matters for which losses cannot be estimated, but management does not expect any individual or aggregate matter to have a material adverse effect. That is management’s assessment, not assurance that no material claim can arise. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), Item 1, Legal Proceedings, p. 43; retrieved November 24, 2026.)

Other material risks are cyber incidents, benchmark or data errors, technology outages, model failures, methodology disputes, loss of vendor data rights and conflicts created by serving both benchmark and rated entities. Because MSCI products are embedded in investment mandates and regulated workflows, reliability failures can damage both current revenue and the switching-cost barrier.

## 7. Moat assessment

The strongest present barrier is the coordination and switching cost around established indexes. A benchmark becomes more valuable when asset owners write it into mandates, managers benchmark against it, product sponsors license it, liquidity accumulates in linked products and performance histories lengthen. Replacing it requires agreement across several parties and can cause trading, disclosure, tax and tracking costs.

Analytics has a related but weaker form of captivity: models and systems are integrated with holdings, risk limits, reports, APIs and governance processes. Migration is possible, but operational validation makes it costly.

MSCI’s longitudinal datasets, research and methodologies provide differentiated inputs. The barrier is strongest where the data are permissioned or tied to original documents, such as Burgiss private-capital data. It is weaker where rival vendors can buy similar public data or use AI to recreate interfaces and analytics.

Scale lowers average research, data, infrastructure and distribution cost, but Bloomberg, S&P Global, LSEG, Nasdaq and BlackRock also possess scale. MSCI’s scale supports its other barriers; it is not an independent guarantee of pricing power.

Regulatory permissions protect the ability to operate, but they are not exclusive. Competitors can obtain similar permissions, and MSCI’s ESG-rating status is currently transitional rather than a final ESMA authorization.

A large market, high recent growth, cash generation, acquisitions and product quality are not counted as moats by themselves.

## 8. Source and calculation limitations

- MSCI does not disclose GAAP operating income by segment. Its chief operating decision maker uses revenue and adjusted EBITDA. Segment “operating income” therefore cannot be reconstructed without arbitrary allocation of amortization and acquisition costs.
- The TTM period combines audited FY2025 data with unaudited interim data.
- A point-in-time diluted share count is not published.
- Customer-level revenue, direct cost, acquisition cost and lifetime value are unavailable.
- MSCI does not disclose the terms or fee schedules of its BlackRock contracts.
- Indexed-AUM statistics from MSCI and ICI use different universes and cannot support a reliable market-share calculation.
- Cash acquisition spending omits future contingent payments and non-cash consideration.
- Adjusted EBITDA excludes depreciation, acquired-intangible amortization and acquisition costs. It should not be treated as operating cash flow.
- The working-capital measure is definition-sensitive and affected by annual billing timing.

## Required end tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year (2025) | Prior fiscal year (2024) | Two fiscal years ago (2023) |
|---|---:|---:|---:|---:|
| Revenue | $3,432.359 [D] | $3,134.459 [S] | $2,856.128 [S] | $2,528.920 [S] |
| Operating income | $1,910.167 [D] | $1,713.567 [S] | $1,528.518 [S] | $1,384.609 [S] |
| Net income | $1,383.705 [D] | $1,202.305 [S] | $1,109.128 [S] | $1,148.592 [S] |
| Illustrative normalized net income | $1,344.843 [D/J] | — | — | — |
| D&A: acquired-intangible amortization plus PP&E depreciation; excludes ROU amortization | $197.885 [D] | $192.885 [D] | $181.015 [D] | $135.438 [D] |
| PP&E capex | $39.619 [D] | $39.319 [S] | $33.762 [S] | $22.757 [S] |
| Working-capital investment; positive is a use of cash | $41.231 [D] | $(7.369) [D] | $(67.661) [D] | $(44.713) [D] |
| Stock-based compensation | $126.143 [D] | $111.343 [S] | $95.204 [S] | $71.653 [S] |
| Other reinvestment: capitalized software plus cash acquisitions | $295.242 [D] | $90.542 [D] | $108.823 [D] | $795.436 [D] |
| — Capitalized software | $120.542 [D] | $90.542 [S] | $81.356 [S] | $68.094 [S] |
| — Cash acquisitions, net of acquired cash | $174.700 [D] | $0 [S] | $27.467 [S] | $727.342 [S] |
| Operating cash flow | $1,614.846 [D] | $1,588.446 [S] | $1,501.627 [S] | $1,236.029 [S] |
| FCF after PP&E and capitalized software | $1,454.685 [D] | $1,458.585 [D] | $1,386.509 [D] | $1,145.178 [D] |
| Debt principal | $6,760 at September 30, 2026 [S] | — | — | — |
| Cash | $261.0 at September 30, 2026 [S] | — | — | — |
| Net debt, using debt principal | $6,499.0 [D] | — | — | — |
| Latest diluted weighted-average shares | 72.3 million, Q3 2026 [S] | — | — | — |
| Latest actual shares outstanding | 71.5 million at October 13, 2026 [S] | — | — | — |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Index | Benchmarks, constituent data, custom indexes and licenses; subscription fees plus fees linked to product AUM | $1,786.808 [S] | $1,596.145 [S] | GAAP segment operating income not disclosed; CODM adjusted EBITDA was $1,366.008 [S/M] |
| Analytics | Risk, performance, portfolio construction and optimization applications, models, data and APIs; primarily subscriptions | $714.397 [S] | $675.089 [S] | Not disclosed; adjusted EBITDA was $342.530 [S/M] |
| Sustainability and Climate | ESG ratings, climate metrics, screens, regulatory and geospatial data; primarily subscriptions | $353.915 [S] | $326.601 [S] | Not disclosed; adjusted EBITDA was $128.477 [S/M] |
| Private Assets | Private-capital benchmarks, portfolio analytics, real-asset and private-company data; subscriptions and data licenses | $279.339 [S] | $258.293 [S] | Not disclosed; adjusted EBITDA was $69.437 [S/M] |
| Unallocated reconciling costs | FY2025 depreciation and amortization excluded from segment adjusted EBITDA; FY2025 acquisition costs were zero | — | — | $(192.885) [S/D] |
| Whole company | Segment total and GAAP reconciliation | **$3,134.459 [S]** | **$2,856.128 [S]** | **$1,713.567 GAAP [S]** |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Established benchmark coordination and switching costs | Index | Strategic position | Protects subscription and asset-based licensing revenue and the segment’s high margin | Benchmarks are embedded in mandates, product prospectuses, risk systems and linked-product liquidity; long performance histories and multi-party coordination make replacement costly | Major sponsors or asset owners migrate to rivals or self-indexing; severe methodology/reliability failure; fee compression removes the economics | **Structural [J]** |
| Embedded analytical workflows | Analytics | Customer captivity | Supports recurring revenue, retention and cross-selling | Integration with holdings, models, APIs, reports, limits and validation processes makes migration operationally risky | Interoperable cloud/AI tools make migration cheap; MSCI models lose trust; rivals bundle equivalent capabilities | **Structural, but weaker than Index [J]** |
| Longitudinal data, methodologies and research | Index, Analytics and Private Assets | Scarce resources and know-how | Differentiates models and benchmarks and permits reuse across multiple products | Long histories of cleaned data, model governance and, in private markets, original GP documents contributed through LP relationships | Comparable data become widely available; data rights are lost; AI or competitors reproduce equivalent quality | **Outcome-dependent [J]** |
| Shared research, technology and global distribution | Whole company | Cost and scale | Spreads fixed data, research, infrastructure and sales costs over a broad client base | 6,800 clients, global delivery and reuse of common content across products | Rival bundles become cheaper; vendor/cloud costs rise faster than revenue; operational complexity offsets scale | **Outcome-dependent [J]** |
| Private-capital document and benchmark network | Private Assets | Scarce resources and know-how | Supports differentiated performance benchmarking and portfolio analytics | Permissioned original documents, historic Burgiss observations and contributor relationships | Managers or competitors assemble equivalent datasets; contributors restrict use; acquisitions fail to integrate | **Outcome-dependent [J]** |
| Regulatory operating permissions and governance infrastructure | Index and Sustainability and Climate | Legal and regulatory position | Protects permission to provide regulated benchmarks and ratings and raises compliance requirements for entrants | Authorization, methodology controls, conflicts management, auditability and compliance infrastructure | Authorization is lost; regulation is relaxed; rivals obtain equivalent permissions; ESG transitional application fails | **Outcome-dependent [J]** |
| Sustainability data/workflow footprint | Sustainability and Climate | Other: candidate barrier not yet proven | Could create captivity through regulated reporting and historical datasets | Existing coverage, methodologies and client integrations | Low retention/new sales persist; regulation standardizes data; political or methodological challenges reduce demand | **Outcome-dependent; no standalone moat established [J]** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How much of Index growth is durable price/flow growth rather than market appreciation? | ETF AUM and asset-fee revenue rose strongly, but average basis-point fees declined; BlackRock supplies 19.8% of Index revenue and has substantial bargaining power | AUM bridge separating markets, flows and product mix; fee-rate cohorts; renewal pricing; major-client contract disclosures |
| Can Analytics convert current spending into stronger growth without permanently lowering margin? | Nine-month 2026 revenue rose 7.2%, while adjusted EBITDA declined 0.9% and expense rose 14.8%; retention remained 94.6% | Product-level adoption, implementation backlog, expense cohorts and evidence of margin stabilization after platform investment |
| Is Sustainability and Climate stabilizing or losing relevance? | Organic run-rate growth was 2.4%, retention 92.2% and nine-month net new recurring sales only $1.7m; EU regulation creates both demand and compliance burdens | Subsequent sales and retention, full ESMA authorization, customer wins/losses and product-level regulatory revenue |
| Will Private Assets acquisitions earn attractive returns? | Revenue rose 6.5%, but adjusted EBITDA fell 7.9%; four 2026 acquisitions added products and future contingent consideration | Acquired versus organic revenue, integration costs, customer overlap, purchase-price allocation and segment margin recovery |
| Is leveraged capital return creating value? | Net debt is $6.499bn; 2025 repurchases and dividends exceeded operating cash flow; principal maturities cluster in 2029–31 | Repurchase prices versus later intrinsic value, leverage policy, refinancing terms and acquisition-return disclosure |
| How resilient is the BlackRock relationship? | BlackRock is 11.8% of consolidated revenue and 19.8% of Index revenue, with 96.7% tied to AUM; embedded products create switching costs but concentration creates pricing power for the client | Contract duration, fee schedules, renewal results and evidence of sponsor diversification |
| Does MSCI have an executable leadership succession? | Fernandez is chair, CEO and president after Pettit’s retirement; the CFO is interim principal accounting officer and the controller role is interim | Permanent appointments, disclosed succession responsibilities and evidence that operating authority is distributed beyond the CEO |