# ServiceNow, Inc. (NYSE: NOW) — Research

**Valuation date:** November 24, 2026, read from the shell in America/Chicago.  
**Security:** ServiceNow, Inc. common stock, $0.001 par value, ticker NOW, listed on the New York Stock Exchange. This is a U.S. ordinary common share, not an ADR or ADS, and is the security to value.  
**Reporting and valuation currency:** U.S. dollars. No currency translation is required.

Unless stated otherwise, monetary figures are USD millions. `[S]` means sourced directly, `[D]` derived from cited inputs, and `[J]` judgment.

## Core findings

ServiceNow sells a broad enterprise workflow platform rather than a single application. Approximately 97.2% of TTM revenue was subscription revenue `[D]`, contracts are generally non-cancellable and commonly run 12–36 months, and the last disclosed ACV renewal rate was 98% `[S]`. These characteristics make the installed base and expansion within it central to the business.

The reported financial baseline is materially affected by three items:

- Stock-based compensation was $2.340 billion, or 15.16% of TTM revenue `[D]`.
- Cash paid for acquisitions was $10.036 billion TTM `[D]`, mainly Armis and Veza, in addition to the stock consideration used for Moveworks.
- Acquisition amortization, combination costs and severance reduced GAAP operating income, while unrealized strategic-investment gains increased TTM non-operating income.

Consequently, neither GAAP operating income nor the company’s adjusted operating income should be used unexamined. GAAP includes substantial acquisition amortization and combination costs; the adjusted measure excludes the recurring economic cost of equity compensation.

## Financial baseline and calculations

The TTM period ends September 30, 2026. Every TTM figure uses FY2025 plus 9M2026 less 9M2025:

- Revenue: $13,278 + $11,863 − $9,710 = **$15,431** `[D]`.
- Operating income: $1,824 + $1,050 − $1,381 = **$1,493** `[D]`.
- Net income: $1,748 + $1,044 − $1,347 = **$1,445** `[D]`.
- D&A: $738 + $1,055 − $526 = **$1,267** `[D]`.
- Capex: $868 + $346 − $630 = **$584** `[D]`.
- SBC expense: $1,955 + $1,846 − $1,461 = **$2,340** `[D]`. The cash-flow statement reports $1,829 million for 9M2026, $17 million below expense in the operating-income reconciliation; the expense measure is used for economic earnings.
- Acquisition cash: $1,084 + $9,167 − $215 = **$10,036** `[D]`.
- Purchased-intangible cash: $43 + $0 − $43 = **$0** `[D]`.
- Strategic-investment purchases: $1,056 + $191 − $1,020 = **$227** `[D]`.

These inputs come from the consolidated statements of income and cash flows in the [2025 Form 10-K, pp. 70–73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) and [Q3 2026 Form 10-Q, pp. 1–6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Working-capital investment is defined as the negative of cash-flow-statement changes in accounts receivable, deferred commissions, prepaid and other assets, accounts payable, deferred revenue, and accrued and other liabilities. This definition includes deferred commissions because they are a recurring cash investment in subscription acquisition.

- FY2025: −(−312 − 758 − 384 + 55 + 1,179 + 249) = **$(29)**, a working-capital release `[D]`.
- FY2024: −(−254 − 713 − 332 − 52 + 1,179 + 107) = **$65** `[D]`.
- FY2023: −(−300 − 717 − 203 − 142 + 1,085 + 176) = **$101** `[D]`.
- 9M2026 cash contribution: 442 − 589 − 221 + 81 − 845 − 122 = **$(1,254)** `[D]`.
- 9M2025 cash contribution: 740 − 462 − 199 + 48 − 713 − 211 = **$(797)** `[D]`.
- TTM investment: −(29 − 1,254 + 797) = **$428** `[D]`.

TTM cash from operations was $5.334 billion; less $584 million capex gives **$4.750 billion**, or 30.78% of revenue, before acquisitions `[D]`. This is not equity-owner free cash flow because it adds back SBC through the operating cash-flow reconciliation and excludes acquisition capital.

ServiceNow reports that software development costs after technological feasibility have been immaterial and that all product software-development costs were charged to R&D. No separate capitalized product R&D adjustment is therefore available. Purchases of property and equipment may include computer software, but the filing does not disaggregate it. [2025 Form 10-K, Note 2, p. 78](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

The calculations are reproducible in:

- [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261125T035121Z-19c3/workings/01-research-baseline.ps1)
- [01-research-customer-economics.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261125T035121Z-19c3/workings/01-research-customer-economics.ps1)
- [01-research-capital.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261125T035121Z-19c3/workings/01-research-capital.ps1)

Each script uses decimal arithmetic, begins with its inputs and performs a known arithmetic check.

### Normalization and one-off items

The company-defined TTM adjusted operating income is:

- FY2025 $4,150 + 9M2026 $3,710 − 9M2025 $3,048 = **$4,812**, or 31.18% of revenue `[D]`.

The disclosed TTM adjustments are:

| Item | TTM amount | Assessment |
|---|---:|---|
| GAAP operating income | $1,493 `[D]` | Reported baseline |
| SBC | $2,340 `[D]` | Recurring economic dilution; not a one-off |
| Purchased-intangible amortization | $535 `[D]` | Non-cash in the period, but follows real acquisition expenditure |
| Business-combination and related costs | $218 `[D]` | Acquisition-specific, but acquisitions have become a material capital-allocation practice |
| Impairment | $0 `[D]` | No TTM adjustment |
| Severance | $188 `[D]` | Partly non-recurring, although severance occurred in consecutive periods |
| Contract termination | $37 `[D]` | More plausibly non-recurring |
| Company-defined adjusted operating income | $4,812 `[D]` | Components sum to $4,811; the $1 million difference is filing rounding |

Sources: [Q3 2026 10-Q, MD&A pp. 32–33](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) and [2026 Proxy, Appendix B, pp. B-1–B-2](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm).

There is a $1 million filing disagreement for FY2024 adjusted operating income. The 2025 proxy reports $3,254 million, and its components sum to that amount. The 2026 proxy prints $3,255 million. This appears to be rounding or a presentation change, not an economic difference. [2025 Proxy, Appendix C, pp. C-1–C-2](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000110/now-20250404.htm).

Net income also requires caution:

- TTM other income was $332 million: FY2025 $(14) + 9M2026 $357 − 9M2025 $11 `[D]`. The filing says the 9M2026 increase was primarily unrealized gains on strategic investments. It is non-operating and volatile. [Q3 2026 10-Q, MD&A p. 41](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).
- FY2023’s $1.731 billion net income included a $723 million tax benefit and a $1.05 billion release of federal and state deferred-tax valuation allowances `[S]`. It is not a representative tax year. [2025 10-K, Note 17, pp. 97–99](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).
- The 9M2026 tax provision was affected by release of a California valuation allowance, but the filing does not separately quantify that release. [Q3 2026 10-Q, Note 17, p. 26](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

## Capital structure and diluted shares

At September 30, 2026:

- Cash was $2.393 billion, current marketable securities $2.214 billion, and long-term marketable securities $2.354 billion `[S]`.
- Liquid cash and securities therefore totaled **$6.961 billion** `[D]`. Strategic investments are excluded from this liquidity figure.
- Debt principal was **$7.600 billion**: $2.100 billion commercial paper plus $5.500 billion senior notes `[D]`.
- Principal debt less cash and marketable securities was **$639 million net debt** `[D]`.
- Carrying debt was $7.524 billion: $2.086 billion short term and $5.438 billion long term `[S]`.

Debt maturities are:

| Instrument | Principal | Maturity |
|---|---:|---|
| Commercial paper | $2,100 `[S]` | Weighted-average remaining term 62 days at September 30, 2026; individual maturity no longer than 397 days |
| 4.25% notes | $750 `[S]` | May 2028 |
| 1.40% notes | $1,500 `[S]` | September 2030 |
| 4.70% notes | $600 `[S]` | August 2031 |
| 5.05% notes | $650 `[S]` | May 2033 |
| 5.40% notes | $1,250 `[S]` | May 2036 |
| 6.30% notes | $750 `[S]` | May 2056 |

ServiceNow also had a $3 billion revolver maturing April 1, 2031, with a potential $2 billion increase and no amount drawn at quarter-end `[S]`. The short commercial-paper maturity makes access to cash and refinancing important despite modest net debt. [Q3 2026 10-Q, Note 11, pp. 18–19](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Operating-capacity commitments are also material. Remaining cloud-provider payments were $262 million for the rest of 2026, $432 million in 2027, $606 million in 2028, $737 million in 2029 and $2.8 billion in 2030. A further $1.6 billion was committed to an IT-equipment provider through 2030 `[S]`. These are not debt, but they reduce future infrastructure flexibility. [Q3 2026 10-Q, Note 18, p. 27](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

### Share count

The board approved a 5-for-1 stock split effective December 17, 2025; all cited share counts and per-share figures are post-split or retroactively adjusted `[S]`. [Q3 2026 10-Q, Note 2, p. 7](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The best current valuation count is **1,043.011 million diluted shares**, the Q3 2026 diluted weighted-average count `[S/J]`. It is used because it is the latest GAAP diluted count, but it is not a fully diluted “as of today” count.

Supporting disclosures are:

- 1,037.917 million common shares outstanding at September 30, 2026 `[S]`.
- 1,043.011 million Q3 diluted weighted-average shares and 1,038.593 million 9M diluted shares `[S]`.
- 19.733 million options, RSUs and ESPP obligations excluded from Q3 diluted EPS as antidilutive `[S]`.
- 41.808 million RSUs/PRSUs outstanding, of which 36.402 million were expected to vest, plus 6.900 million options outstanding `[S]`.
- The point share count declined 9.361 million from December 2025 to September 2026 `[D]`. During 9M2026, the company repurchased approximately 20.1 million shares for $2.225 billion while issuing 10.8 million shares through employee plans `[S]`.

After quarter-end, the compensation committee approved additional leadership RSUs on October 26, 2026. The filing gives dollar target values but not unit counts, so their exact dilution is absent from the September share data. [Q3 2026 10-Q, Notes 13–16, pp. 20–26, and Item 5, p. 49](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

## How the business earns money

### Product groups

All products run on the ServiceNow AI Platform and are presented in four groups, but ServiceNow does not disclose revenue or profit by product group:

- **Technology:** IT service management, IT operations, asset management, security operations, risk and resilience. It helps IT organizations run services and infrastructure and identify vulnerabilities.
- **CRM and Industry:** customer service, field service, sales and order workflows, and industry-specific workflows for sectors such as public services, retail, technology and telecommunications.
- **Core Business:** HR, legal and contract processes, finance, supply chain, workplace and facilities workflows.
- **Creator and Other:** low-code application development, Workflow Data Fabric, data integration and semantic-layer capabilities, privacy and platform security.

[2025 10-K, Item 1, pp. 4–14](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

The company is a **single operating and reportable segment**. The CEO manages it using consolidated net income and functional expenses. Product-level revenue, ACV, gross margin and operating profit are not disclosed. [2025 10-K, Note 19, p. 103](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

### Revenue mechanics and drivers

Subscription revenue gives access to cloud or self-hosted offerings, updates and support. Cloud revenue is generally recognized ratably; a substantial portion of self-hosted software revenue is recognized on delivery. Customers are usually invoiced annually, contracts are generally non-cancellable, and cloud contract terms are commonly 12–36 months. Certain AI and data products have consumption pricing when usage exceeds included service credits. Professional services are billed on time-and-materials or fixed-fee bases. [2025 10-K, Item 1 p. 16 and MD&A pp. 53–54](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

TTM subscription revenue was $15.002 billion and professional-services revenue $429 million, making subscription revenue **97.22%** of total revenue `[D]`.

Revenue growth has been driven by purchases from both new and existing customers; the company does not disclose a clean price-versus-seat-versus-usage bridge. FY2025 revenue grew 20.88% and FY2024 revenue 22.44%; subscription revenue grew 21.01% and 22.65%, respectively `[D]`.

Subscription gross margin fell from 82% in FY2024 to 80% in FY2025 and then 75% in 9M2026 `[S]`. Management attributed the latest change to acquisition amortization, third-party cloud usage, infrastructure, and support for regulated markets. Professional services had a $19 million gross loss in FY2025 and an $89 million gross loss in 9M2026 `[D]`, supporting the view that services are primarily an adoption and ecosystem tool rather than a standalone profit center. [2025 10-K, MD&A pp. 56–57](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [Q3 2026 10-Q, MD&A pp. 36–37](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

### Customer economics and retention

The 2025 10-K reports approximately 8,700 customers, while the 2026 proxy reports approximately 8,800 for the same year-end `[S]`. The filings do not reconcile the difference; it may reflect rounding or differing compilation timing.

Using the 10-K count, FY2025 revenue divided by year-end customers was **$1.526 million per customer**; using the proxy count gives **$1.509 million** `[D]`. This is not cohort economics because the denominator is a point-in-time customer count, customer sizes vary greatly, and federal agencies receive special treatment in the customer definition.

Other disclosed demand indicators are:

- 680 customers had more than $5 million ACV at September 2026 versus 553 a year earlier, a 22.97% increase `[S/D]`.
- RPO was $29.7 billion, up 22%, and cRPO was $13.65 billion, up 20.5% `[S]`.
- RPO equaled 1.98 times TTM subscription revenue `[D]`; most non-current RPO is expected to be recognized over 13–36 months.
- ACV renewal was 98% for Q3 and 9M2026 `[S]`.

The renewal metric excludes price and user changes and ordinarily does not count a downsizing customer as lost unless the decrease represents most of its ACV. It therefore evidences customer continuity, but not net retention or pricing power. [Q3 2026 10-Q, MD&A pp. 30–33](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm); [Q3 2026 earnings release](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx).

A U.S. federal channel partner and systems integrator represented 12% of Q3 and 9M2026 revenue and 20% of accounts receivable at quarter-end `[S]`. The same party represented 11% of FY2025 revenue. There have been no disclosed collection problems, but this is a material route-to-market and public-sector concentration. [Q3 2026 10-Q, Note 2, p. 8](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

### Geographic mix

FY2025 revenue by user location was:

| Geography | FY2025 revenue | FY2024 revenue |
|---|---:|---:|
| North America | $8,348 `[S]` | $6,909 `[S]` |
| EMEA | $3,402 `[S]` | $2,834 `[S]` |
| Asia Pacific and other | $1,528 `[S]` | $1,241 `[S]` |

Sales outside North America were 37% of FY2025 revenue `[S]`. [2025 10-K, Note 19, p. 103](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

## Industry position and competition

ServiceNow’s market is not one consistently measured category. It spans IT operations, employee workflows, customer service, low-code development, cybersecurity, data integration and AI orchestration. Management estimates a **$600 billion 2028 total addressable market** `[S, management estimate]`; the estimate combines Gartner research, management analysis and successive category expansion, so it should not be treated as audited market size or a revenue forecast. [ServiceNow 2026 Financial Analyst Day presentation, slide 8](https://s205.q4cdn.com/916135447/files/doc_presentation/2026/ServiceNow-FAD-2026.pdf).

The company claims more than 85% of Fortune 500 companies as customers and reports 8,700–8,800 total customers `[S, company claim]`. That establishes large-enterprise penetration but does not establish market share because no comparable category denominator is disclosed. [2026 Proxy, p. 3](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm).

Named competitors include Microsoft, Oracle, SAP, Salesforce and Workday, along with AI point products and platforms, internal development, consulting firms, systems integrators and software resellers. The 10-K itself describes the market as fragmented and having low barriers to entry. Larger rivals can bundle workflow functionality with systems of record, cloud infrastructure, identity, productivity and AI products. [2025 10-K, Item 1, pp. 17–18](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

## Suppliers, partners and operating dependencies

ServiceNow runs a multi-instance architecture in which each customer has a dedicated application and database layer. It uses its private cloud and public cloud providers, with paired environments for replication, redundancy and availability. Data centers or hosted environments operate across North America, South America, Europe, Asia and Australia. [2025 10-K, Item 1, pp. 16–17](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

Technology relationships include AWS, Google, Microsoft and NVIDIA. Global systems integrators include Accenture, Cognizant, Deloitte, EY, Infosys and KPMG. These partners extend implementation capacity and distribution, but they generally support competing enterprise platforms as well. ServiceNow warns that an insufficient supply of qualified implementation partners could slow adoption. The ecosystem is valuable, but partner multi-homing argues against treating it as an independent moat.

Infrastructure dependence is increasing: in 9M2026 third-party cloud expense rose $183 million year over year `[S]`. Large non-cancellable cloud and equipment commitments create capacity and utilization risk if customer demand or deployment choices diverge from those commitments.

## Acquisitions and capital allocation

Recent acquisitions materially changed the balance sheet and operating cost base:

- **Armis:** acquired April 20, 2026 for approximately $7.6 billion cash. Preliminary allocation included $2.530 billion intangibles and $5.323 billion goodwill `[S]`.
- **Veza:** acquired March 2, 2026 for approximately $1.2 billion, substantially cash. Preliminary allocation included $356 million intangibles and $826 million goodwill `[S]`.
- **Five other 2026 acquisitions:** $612 million consideration, of which $474 million was allocated to goodwill `[S]`.
- **Moveworks:** acquired December 15, 2025 for $2.407 billion: $1.467 billion ServiceNow shares, $905 million cash, $31 million loan settlement and $4 million pre-combination compensation. Goodwill was $1.748 billion `[S]`.

[Q3 2026 10-Q, Note 5, pp. 11–14](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Armis extends cyber-exposure and physical-device security; Veza adds identity security; Moveworks adds enterprise search and virtual-agent technology. The strategic logic is adjacent to the workflow platform, but ServiceNow does not disclose acquired-company revenue, retention, organic growth, gross margin or return on invested capital. The large goodwill balances make acquisition execution one of the most important unresolved valuation issues `[J]`.

Strategic-investment purchases are separately disclosed because they are capital allocation, not operating capex. Their fair-value movements can produce volatile non-operating earnings, as occurred in 2026.

## Management and governance

Bill McDermott is Chairman and CEO; Gina Mastantuono is President and CFO; Amit Zavery is President, Chief Product Officer and COO; Paul Fipps leads Global Customer Operations; Jacqueline Canney is Chief People and AI Enablement Officer; and Hossein Nowbar is President, Chief Legal Officer and Secretary `[S]`. McDermott’s amended agreement provides for service through at least December 31, 2030, potentially as CEO, co-CEO, executive chair or non-executive chair at the board’s discretion. [2026 Proxy, Executive Officers and CD&A, pp. 46–81](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm).

Six of nine board nominees were independent; McDermott, founder Frederic Luddy and Eric Yuan were not classified as independent. Combining the chair and CEO roles concentrates leadership authority `[S/J]`.

The 2025 executive incentive framework placed:

- 70% of annual cash incentive funding on net new ACV;
- 30% on company-defined non-GAAP operating margin;
- a possible ±10% non-financial modifier;
- a maximum payout increased from 150% to 200%;
- most long-term incentive value in performance RSUs based on non-GAAP subscription revenue and relative shareholder return.

CEO target compensation was $1.55 million salary, $3.5 million cash incentive and $40 million equity `[S]`. The design strongly rewards growth and shareholder return, but NNACV and non-GAAP margin can favor acquisition-supported expansion and exclude SBC from the profitability measure `[J]`. The offsetting protections are multi-year equity, relative TSR, clawbacks, anti-hedging rules and ownership guidelines of six times salary for the CEO and three times for other executives. [2026 Proxy, CD&A pp. 56–77](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm).

Management and directors together beneficially owned less than 1% as of the proxy measurement date. McDermott’s reported 2.213 million shares included substantial exercisable-option ownership. Actual economic ownership is therefore considerably smaller than the headline value of annual equity grants. [2026 Proxy, Security Ownership table](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm).

## Legal and regulatory matters

### Government-contract investigation

ServiceNow received a complaint concerning potential compliance issues in a government contract and the March 2023 hiring of the U.S. Army CIO as its public-sector head. The board concluded that the former President and COO and the hired individual violated company policy concerning a possible conflict; both departed. ServiceNow informed the Department of Justice, DoD Inspector General and Army Suspension and Debarment Office. The DOJ opened an investigation and demanded documents. ServiceNow says timing, outcome and impact cannot be predicted. [Q3 2026 10-Q, Note 18, p. 27 and Part II Item 1, p. 47](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Possible consequences of government-contract violations include contract termination, fines, profit forfeiture, suspension or debarment. The risk is amplified by the single federal channel partner’s revenue and receivables concentration `[J]`.

### AI, data and cloud regulation

The EU AI Act generally applies from August 2, 2026. Enforcement powers and Article 50 transparency rules are now active; Annex III high-risk-system requirements begin December 2, 2027 and regulated-product high-risk requirements August 2, 2028 `[S]`. Compliance creates product, documentation and monitoring costs, but it can also increase demand for governance and workflow controls `[J]`. [EUR-Lex, Regulation (EU) 2024/1689, Articles 6–13 and 113](https://eur-lex.europa.eu/eli/reg/2024/1689/2026-07-27/eng); [European Commission enforcement summary](https://digital-strategy.ec.europa.eu/en/policies/enforcement-ai-act).

The EU Data Act has applied since September 12, 2025. It imposes data-processing service switching requirements and eliminates switching and egress charges from January 12, 2027 `[S]`. This can reduce contractual friction for customers moving cloud services and weakens one element of captivity, although complex workflow reconfiguration and integration remain separate switching costs `[J]`. [EUR-Lex, Regulation (EU) 2023/2854, Articles 23–29](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32023R2854).

ServiceNow also faces evolving privacy, data-residency, sector-specific security and government-procurement requirements. These increase cost and can constrain data movement, but certifications can also create temporary access advantages in regulated markets.

### Public-sector qualification

ServiceNow Government Community Cloud is listed as FedRAMP Certified, Class D/High, with 101 agency authorizations `[S]`. This provides qualified access to federal workloads and evidences operational controls. It is not exclusive: other vendors can and do obtain FedRAMP authorization. [FedRAMP Marketplace, Government Community Cloud](https://marketplace.fedramp.gov/products/F1305072116/).

### Intellectual property

ServiceNow reported more than 2,000 issued U.S. and foreign patents and more than 580 pending applications, but expressly said it is not materially dependent on any single patent or related group `[S]`. Patent count and R&D spending are therefore not treated as standalone moats. [2025 10-K, Item 1, p. 17](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

## Moat assessment

The strongest present barrier is customer captivity created by deeply configured workflows, integrations, data models and operating procedures. The 98% renewal rate, multi-year contracts and $29.7 billion RPO support its existence, although the renewal definition understates downsell and does not prove price power.

ServiceNow may also occupy a valuable strategic layer between systems of record, data and AI agents. That position is less certain than the installed-base switching costs because Microsoft, Salesforce, Oracle, SAP, Workday and cloud providers can bundle competing orchestration and agent capabilities. Its durability is therefore outcome-dependent rather than assumed.

Regulated-market qualifications create a real but time-boxed barrier. They require audit, control and operating investment, but competitors can achieve the same certifications, and adverse government-contract findings could damage the benefit.

Cost and scale are not counted as a moat. ServiceNow is large, but several competitors are larger; the company depends increasingly on third-party clouds, and subscription gross margin has recently declined. The partner ecosystem is also not counted separately because major partners support multiple platforms. Patents, the cash balance, AI spending, the size of the claimed TAM and current market penetration are not moats by themselves.

## Source register and limitations

All sources were retrieved November 24, 2026.

- **U.S. SEC, ServiceNow 2025 Form 10-K**, accession 0001373715-26-000007, filed January 29, 2026. Relevant locations: cover; Item 1 pp. 3–18; Item 1A; MD&A pp. 48–63; financial statements pp. 70–73; Notes 2, 3, 12, 15, 17–19. [Filing](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).
- **U.S. SEC, ServiceNow Q3 2026 Form 10-Q**, accession 0001373715-26-000096, filed October 28, 2026. Relevant locations: pp. 1–8; Notes 5, 10–19 pp. 11–28; MD&A pp. 30–44; Legal Proceedings p. 47; Item 5 p. 49. [Filing](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).
- **U.S. SEC, ServiceNow 2026 Proxy**, filed April 6, 2026. Relevant locations: pp. 3–4, executive officers, CD&A pp. 56–81, security ownership, Appendix B pp. B-1–B-2. [Filing](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm).
- **U.S. SEC, ServiceNow 2025 Proxy**, filed April 4, 2025. Relevant location: Appendix C pp. C-1–C-2. [Filing](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000110/now-20250404.htm).
- **ServiceNow, Q3 2026 results**, October 28, 2026. Relevant locations: headline metrics and GAAP/non-GAAP tables. [Release](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx).
- **ServiceNow, 2026 Financial Analyst Day presentation**, relevant location: slide 8 for management TAM. [Presentation](https://s205.q4cdn.com/916135447/files/doc_presentation/2026/ServiceNow-FAD-2026.pdf).
- **FedRAMP Marketplace**, Government Community Cloud product record, current status and authorizations. [Record](https://marketplace.fedramp.gov/products/F1305072116/).
- **European Union**, consolidated AI Act, Article 113 and high-risk provisions. [EUR-Lex](https://eur-lex.europa.eu/eli/reg/2024/1689/2026-07-27/eng).
- **European Union**, Data Act, Articles 23–29 and application provisions. [EUR-Lex](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32023R2854).

Important limitations are the absence of product-level revenue and margins, acquired-company operating results, net revenue retention, price/volume decomposition, customer-level contribution margin, and an exact post-quarter diluted share count. The two disclosed FY2025 customer counts and the $1 million FY2024 adjusted-income discrepancy are unresolved filing differences.

## Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period ended | Sep. 30, 2026 | Dec. 31, 2025 | Dec. 31, 2024 | Dec. 31, 2023 |
| Revenue | $15,431 `[D]` | $13,278 `[S]` | $10,984 `[S]` | $8,971 `[S]` |
| Operating income | $1,493 `[D]` | $1,824 `[S]` | $1,364 `[S]` | $762 `[S]` |
| Net income | $1,445 `[D]` | $1,748 `[S]` | $1,425 `[S]` | $1,731 `[S]` |
| D&A | $1,267 `[D]` | $738 `[S]` | $564 `[S]` | $562 `[S]` |
| Capex: purchases of property and equipment | $584 `[D]` | $868 `[S]` | $852 `[S]` | $694 `[S]` |
| Working-capital investment; negative is a release | $428 `[D]` | $(29) `[D]` | $65 `[D]` | $101 `[D]` |
| Stock-based compensation expense | $2,340 `[D]` | $1,955 `[S]` | $1,746 `[S]` | $1,604 `[S]` |
| Acquisition cash, net of cash acquired | $10,036 `[D]` | $1,084 `[S]` | $113 `[S]` | $279 `[S]` |
| Purchased-intangible cash | $0 `[D]` | $43 `[S]` | $40 `[S]` | $3 `[S]` |
| Strategic-investment purchases | $227 `[D]` | $1,056 `[S]` | $181 `[S]` | $75 `[S]` |
| Capitalized product software/R&D outside capex | Not material/disclosed as zero `[S]` | Not material `[S]` | Not material `[S]` | Not material `[S]` |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| ServiceNow consolidated — single reportable segment | Cloud and self-hosted subscriptions, support, consumption above included AI/data credits, professional services and training. Products span Technology, CRM & Industry, Core Business, and Creator & Other. | $13,278 `[S]` | $10,984 `[S]` | $1,824 `[S]` |
| Unallocated costs | None separately reported. The CEO reviews cost of revenue, sales and marketing, R&D and G&A only at the consolidated level. | — | — | None separately disclosed `[S]` |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Embedded workflow switching costs | Whole company | Customer captivity | Protects renewals, cross-selling and the economics of expanding customers across more workflows | Customer-specific configurations, integrations, data models, approvals, controls, trained users and implementation work; supported by 98% ACV renewal and $29.7bn RPO | Migration and interoperability become materially easier; AI agents bypass configured workflows; renewal or expansion deteriorates; Data Act portability materially lowers switching effort | Structural |
| Cross-enterprise orchestration layer | Whole company | Strategic position | Can make ServiceNow the action and governance layer across systems of record, data and AI agents | Unified workflow platform, integrations, single data fabric, installed enterprise processes and a large implementation ecosystem | Systems-of-record vendors or hyperscalers supply equivalent bundled orchestration; third-party access is restricted; customers standardize on rival agent platforms | Outcome-dependent |
| Regulated/public-sector operating qualification | Technology and public-sector offerings | Legal and regulatory position | Access to sensitive federal and regulated workloads and reduced qualification time for customers | FedRAMP High/Class D operating controls, 101 agency authorizations, data-residency capabilities and regulated-market support | Rivals obtain equivalent approvals; certification is lost; procurement standards change; suspension or debarment follows the government investigation | Time-boxed |
| Enterprise workflow and reliability know-how | Whole company | Scarce resources and know-how | Protects implementation speed, platform reliability and ability to encode cross-functional enterprise processes | Years of workflow schemas, multi-instance operations, paired infrastructure, customer feedback and regulated deployments | Workflow design becomes standardized or commoditized; public-cloud and AI tooling reproduce the capabilities; acquisition integration or talent loss erodes execution | Outcome-dependent |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Is AI revenue incremental, or does it repackage and cannibalize existing workflow spend? | ServiceNow raised its 2026 AI ACV target to $1.7bn, while total RPO grew 22%; no AI revenue, gross margin, consumption or renewal series is disclosed | Audited AI revenue/ACV cohorts, attach rates, renewal and expansion, consumption revenue, and AI-specific gross margin |
| What organic return will Armis, Veza and Moveworks earn on the capital committed? | More than $10bn TTM acquisition cash, substantial stock consideration and large goodwill balances; acquired-company operating results are not separately disclosed | Acquired versus organic revenue and ACV, retention, gross margin, integration costs, cash flow and acquisition-level ROIC |
| Can the strategic orchestration position survive platform competition from Microsoft, Salesforce, Oracle, SAP, Workday and cloud providers? | High renewal, multi-year RPO and embedded workflows support incumbency; the company itself describes low entry barriers and powerful bundled competitors | Competitive win/loss data, displacement rates, cross-platform agent usage, net retention and product-level share |
| Where does subscription gross margin settle after acquisition amortization, increased cloud use and regulated-market support? | Subscription gross margin declined from 82% in FY2024 to 80% in FY2025 and 75% in 9M2026 | Organic versus acquired cost bridge, cloud-compute and AI-inference unit costs, amortization schedule and steady-state support costs |
| What is the outcome of the DOJ government-contract investigation, and can federal concentration be diversified? | One federal channel partner represents 12% of revenue and 20% of receivables; DOJ and debarment authorities are involved | DOJ resolution, any settlement or sanctions, continued FedRAMP status, and reduced partner concentration |
| Will buybacks sustainably offset SBC and post-quarter equity awards without diverting capital from operations? | TTM SBC is 15.16% of revenue; 41.808m RSUs/PRSUs were outstanding; shares fell in 9M2026 only after $2.225bn buybacks; October leadership grants are not in the quarter-end unit count | Updated fully diluted share count, grant and vesting schedules, repurchase policy, SBC/revenue progression and per-share cash-flow reconciliation |
| Which products and customer cohorts create value? | ServiceNow reports one segment and no product revenue, margin, pricing or customer contribution data; crude FY2025 revenue/customer is $1.509m–$1.526m | Product-level ACV, revenue, gross margin, net retention, pricing/usage bridge, customer acquisition cost and cohort contribution margin |