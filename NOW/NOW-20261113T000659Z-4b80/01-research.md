# ServiceNow, Inc. (NYSE: NOW) — Research

**Valuation date:** November 12, 2026, from PowerShell `Get-Date` at 18:19 CST.  
**Units:** USD millions unless stated otherwise.  
**Evidence labels:** **[F]** sourced fact; **[D]** derived from stated inputs; **[J]** judgment; **[U]** unverified outside evidence. No market quote, analyst estimate, price target, reverse DCF, outcome, or probability was used.

All linked sources were retrieved November 12, 2026 between 18:15 and 18:22 CST.

## Security and filing set

**[F]** NOW identifies **ServiceNow, Inc. common stock, $0.001 par value**, listed on the **New York Stock Exchange**. ServiceNow has one publicly traded common-stock class; the valuation therefore attaches to that class. A five-for-one split became effective December 17, 2025, and filing share figures were retroactively adjusted. [ServiceNow 2026 Q3 Form 10-Q, cover and Note 2, pp. cover and 7](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

The filing floor reviewed was:

- [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm), especially Business pp.1–18, Risk Factors pp.23–35, MD&A pp.49–65, financial statements and Notes pp.67–103.
- [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000010/now-20241231.htm), especially financial statements and cash flows pp.57–60.
- [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371524000030/now-20231231.htm), especially pp.53–56 and income taxes in Note 16.
- [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371523000035/now-20221231.htm), especially pp.54–57.
- [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371522000024/now-20211231.htm), especially pp.53–56.
- [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), financial statements pp.1–6, Notes 3, 5, 11 and 15–19, and MD&A pp.30–44.
- [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm), governance, ownership and compensation sections.

## Baseline financial inputs

### TTM construction and recheck

The period is the twelve months ended September 30, 2026:

\[
TTM = FY2025 + 9M2026 - 9M2025
\]

The current and prior interim inputs come from the income and cash-flow statements on pp.2 and 6 of the [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm); FY2025 inputs come from pp.71 and 73 of the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

**Working-capital investment definition:** negative of the sum of filing cash-flow changes in accounts receivable, deferred commissions, prepaids and other assets, accounts payable, deferred revenue, and accrued liabilities. Thus a positive number is a use of owner cash.

The reproducible calculations and decimal test are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261113T000659Z-4b80/workings/01-research-baseline.ps1). The script independently reproduced all bridges and passed `100 + 50 - 25 = 125`.

**[D] TTM owner-cash diagnostic:**

\[
1{,}445 + 1{,}267 - 584 - 428 + 5{,}979 = 7{,}679
\]

That is mechanical owner cash before identified acquisition reinvestment. Subtracting $10,036 of TTM cash acquisitions produces **$(2,357) million**. Neither figure is normalized: the period contains acquisition borrowing and acquisition spending on an exceptional scale. SBC is already expensed in net income and is not added back.

### Five-year operating history

| Fiscal year | Gross margin | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 77.05% | 4.36% | 3.90% | 8.01% | 6.65% | (0.98%) | 19.18% |
| 2022 | 78.29% | 4.90% | 4.49% | 5.98% | 7.59% | (2.40%) | 19.34% |
| 2023 | 78.59% | 8.49% | 19.30% | 6.26% | 7.74% | 1.13% | 17.88% |
| 2024 | 79.18% | 12.42% | 12.97% | 5.13% | 7.76% | 0.59% | 15.90% |
| 2025 | 77.53% | 13.74% | 13.16% | 5.56% | 6.54% | (0.22%) | 14.72% |

All ratios are **[D]** from the five annual filings listed above. Revenue grew from $5,896 million in 2021 to $13,278 million in 2025, a **22.50% four-year CAGR [D]**. GAAP operating leverage improved materially, while SBC remained a large economic cost. The unusual 2023 net margin does not represent ordinary operations: that year included a $723 million income-tax benefit, principally from a $1.05 billion valuation-allowance release. [ServiceNow 2023 Form 10-K, MD&A and Note 16](https://www.sec.gov/Archives/edgar/data/1373715/000137371524000030/now-20231231.htm)

TTM operating margin was **9.68% [D]**, below FY2025’s 13.74%, principally amid acquisition amortization, transaction costs and severance. TTM SBC expense was $2,340 million, or **15.16% of revenue [D]**.

### Current guidance

ServiceNow’s October 28, 2026 guidance was:

- **[F] Q4 subscription revenue:** $4,245–$4,255 million, 22.5%–23% GAAP growth; 21.5% constant currency.
- **[F] Q4 cRPO growth:** 18.5%.
- **[F] Q4 non-GAAP operating margin:** 32%.
- **[F] FY2026 subscription revenue:** $15,780–$15,790 million; 22.5% GAAP and 21% constant-currency growth.
- **[F] FY2026 non-GAAP subscription gross margin:** 81%.
- **[F] FY2026 non-GAAP operating margin:** 31.5%.
- **[F] FY2026 non-GAAP free-cash-flow margin:** 36%.
- **[F] FY2026 diluted share guidance:** approximately 1.04 billion.

The company’s reconciliation implied approximately 10% FY2026 GAAP operating margin, with adjustments including 15% of revenue for SBC and 4% for acquired-intangible amortization. [ServiceNow, “Third Quarter 2026 Financial Results,” Financial Outlook and reconciliation](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx)

### Non-recurring and normalization items

| Period | Item | Amount | Financial-statement location and interpretation |
|---|---|---:|---|
| TTM | Business-combination and related expense | 218 **[D]** | FY25 $109 + 9M26 $153 − 9M25 $44; spread across operating expenses. Deal-specific, but repeated acquisitions make a zero normalized assumption questionable. |
| TTM | Severance | 188 **[D]** | FY25 $74 + 9M26 $167 − 9M25 $53. Management calls the 2026 program one-time, but severance occurred in consecutive periods. |
| TTM | Contract termination | 37 **[D]** | FY2025 amount, with no corresponding interim adjustment disclosed. Likely non-recurring. |
| TTM | Asset impairment | 0 **[D]** | FY25 $30 + 9M26 $0 − 9M25 $30. |
| TTM | Acquired-intangible amortization | 535 **[D]** | FY25 $120 + 9M26 $494 − 9M25 $79. Not treated as a one-off while acquisitions remain part of strategy; it is included in D&A. |
| 9M26 | Unrealized strategic-investment gain | 367 **[F]** | Other income; prior-year nine-month amount was $27. The exact TTM gain cannot be isolated because a matching FY/Q4 breakdown is unavailable. |
| 9M26 | California valuation-allowance release | 51 **[F]** | Discrete income-tax benefit. |
| 2025 | Impairment; severance; contract termination | 30; 74; 37 **[F]** | Operating expenses. |
| 2024 | Legal settlement | 17 **[F]** | Operating expenses. |
| 2023 | Income-tax benefit | 723 **[F]** | Primarily the $1.05 billion valuation-allowance release, partly offset by other tax items. |
| 2021–22 | Acquisition costs | Not quantified | The 2022 filing described aggregate acquisition-related costs as immaterial; no supportable normalization amount is available. |
| 2021 | Debt-discount/early-conversion effects | 7 and approximately 3 **[F]** | Debt amortization and early-conversion loss; these ceased after the convertible-note cycle. |

Sources: [2025 Form 10-K, MD&A pp.49–50](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [2026 Q3 Form 10-Q, MD&A pp.32–33 and Note 15](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm); [2023 Form 10-K, income-tax Note](https://www.sec.gov/Archives/edgar/data/1373715/000137371524000030/now-20231231.htm); [2022 Form 10-K, Notes 5–6 and cash flows](https://www.sec.gov/Archives/edgar/data/1373715/000137371523000035/now-20221231.htm).

SBC is recurring compensation, not a normalization item. Acquired-intangible amortization may be non-cash in the current period, but repeated acquisition spending is real reinvestment.

### Balance sheet, debt and shares

At September 30, 2026:

- **[F] Cash:** $2,393 million.
- **[F] Current and long-term marketable securities:** $2,214 million and $2,354 million.
- **[D] Liquid assets:** $6,961 million.
- **[J] Minimum operating cash:** $1,500 million, based on the historical 2022 year-end cash low of approximately $1,470 million and roughly five weeks of TTM revenue.
- **[D] Excess liquid assets:** $5,461 million.
- **[F] Restricted cash:** $12 million, excluded from excess assets.
- **[F] Strategic investments:** $2,050 million, separately identified and not treated as cash. They are predominantly non-marketable/Level 3 investments.
- **[F] Gross debt principal:** $7,600 million.
- **[D] Debt less excess liquid assets:** $2,139 million, before separately valuing strategic investments.

[ServiceNow 2026 Q3 Form 10-Q, balance sheet pp.1 and 9–10](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

| Principal maturity | Amount | Coupon/rate |
|---|---:|---:|
| Commercial paper, weighted-average 62-day remaining term | 2,100 | 4.05% weighted average |
| May 2028 notes | 750 | 4.25% |
| September 2030 notes | 1,500 | 1.40% |
| August 2031 notes | 600 | 4.70% |
| May 2033 notes | 650 | 5.05% |
| May 2036 notes | 1,250 | 5.40% |
| May 2056 notes | 750 | 6.30% |

A $3 billion revolver, expandable by $2 billion, was undrawn and matures in April 2031. Separate from debt, operating-lease liabilities had an $891 million present value. Non-cancellable cloud commitments were approximately $4.837 billion through 2030, and IT-equipment commitments were approximately $1.6 billion. [ServiceNow 2026 Q3 Form 10-Q, Notes 11 and 18, pp.18 and 27](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

**Diluted share count:** the best valuation-date proxy is **1,045.986 million [D]**, comprising September 30 balance-sheet shares outstanding of 1,037.917 million plus the Q3 treasury-stock-method dilutive effect of 8.069 million. The filing’s Q3 weighted average was 1,043.011 million; company FY guidance of about 1.04 billion corroborates the scale. A further 19.733 million securities were antidilutive in Q3 and could become dilutive under different prices or performance conditions. [ServiceNow 2026 Q3 Form 10-Q, Note 16 p.26](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

## Company investigation

### Business model and owner-cash drivers

ServiceNow sells a cloud workflow and automation platform to large enterprises and governments. Products are grouped into Technology, CRM and Industry, Core Business, and Creator and Other, but these are **not reportable segments**. The company reports one consolidated segment. [ServiceNow 2026 Q3 Form 10-Q, Notes 1 and 19, pp.7 and 28](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

FY2025 revenue was 97% subscription:

- Subscription revenue: $12,883 million.
- Professional services and other: $395 million.
- Subscription gross margin: approximately 80%.
- Professional-services gross margin: approximately **(5%) [D]**.

The professional-services activity is therefore an implementation/adoption enabler rather than a standalone profit center. During 9M26, acquisition amortization, public-cloud spending and partner delivery costs reduced GAAP subscription gross margin to 75% from 80%; professional-services gross margin fell to (27%). [2025 Form 10-K, MD&A pp.54–57](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [2026 Q3 Form 10-Q, MD&A pp.36–37](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

Commercial terms:

- Cloud subscription revenue is generally recognized ratably.
- Contracts generally contain fixed consideration and are non-cancellable and non-refundable.
- Typical subscription duration is 12–36 months; management describes the average arrangement as approximately three years.
- Customers normally pay annual subscription invoices in advance, usually within 30 days.
- Self-hosted software has an upfront revenue component.
- Professional services are primarily time-and-materials, billed monthly in arrears, with some fixed-fee contracts.
- Initial and expansion commissions are generally amortized over five years; renewal commissions over the average renewal term.
- Some AI and data products include consumption charges above contracted credits.

[2025 Form 10-K, Critical Accounting Policies and MD&A pp.52–55 and Note 2 pp.74–76](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm)

The principal owner-cash drivers are customer additions, module expansion, usage/consumption, price, retention and downsell; subscription gross margin and cloud/AI inference cost; sales efficiency and deferred commissions; SBC; capex versus third-party cloud substitution; advance billing; and acquisition reinvestment.

### Customers, channels and suppliers

ServiceNow had approximately 8,700 customers at December 31, 2025 and 680 customers with more than $5 million of ACV at September 30, 2026. The company sells through direct sales, managed-service providers, resellers, hyperscalers and global systems integrators. “Direct” revenue represented 78% in FY2025, although the company includes systems integrators and managed-service providers in that definition. [2025 Form 10-K, Customers and Partner Ecosystem pp.15–16; MD&A p.54](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm)

The customer base is not economically unconcentrated:

- One unnamed U.S. federal channel partner and systems integrator represented **11% of FY2025 revenue** and 11% of year-end receivables.
- In 9M26 it represented **12% of revenue and 20% of receivables**.
- The company reported no historical collection concern, but federal contract, partner and receivable dependency is material.

[2025 Form 10-K, Note 2 p.80](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [2026 Q3 Form 10-Q, Note 2 p.8](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

Supplier exposure consists primarily of public-cloud providers, colocation/data-center capacity, IT hardware, software and implementation partners. The filing names AWS, Google, Microsoft and NVIDIA as important partners but does not disclose spending by supplier. The $4.837 billion cloud commitment and $1.6 billion equipment commitment demonstrate real dependency, but no supportable single-supplier concentration can be established.

### Unit economics

Public disclosures do not permit a reliable customer-level LTV/CAC or incremental return-on-capital calculation.

Available proxies are:

- **[D] FY2025 revenue per year-end customer:** about **$1.526 million**, but the numerator is a full-year flow while the denominator is an end-period customer count.
- **[D] ACV floor:** 603 FY2025 customers × $5 million = at least $3,015 million, or 23.4% of FY2025 subscription revenue. This is only a floor, not actual ACV.
- **[F] RPO:** $28.2 billion at FY2025, 46% current; at Q3 2026, RPO was $29.7 billion and cRPO $13.65 billion.
- **[F] Renewal rate:** 98%, but the definition excludes price and user changes and usually counts a downsell as retained unless the reduction is a majority of that customer’s ACV.

The narrow renewal definition means it cannot establish net revenue retention, pricing power or module-level churn. [2025 Form 10-K, Key Business Metrics pp.49–50](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [2026 Q3 Form 10-Q, MD&A pp.30–33](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

### Industry and competitors

The company itself describes its market as fragmented, rapidly evolving and having low entry barriers. Alternatives include Microsoft, Oracle, SAP, Salesforce and Workday suites; Atlassian, Freshworks and other point platforms; AI entrants; internal development; consulting firms; systems integrators and resellers. [2025 Form 10-K, Competition p.18](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm)

The competitors overlap only partly, so company-wide revenue is not market share:

| Company / latest FY | Revenue | Gross margin | GAAP operating margin | Relevant position |
|---|---:|---:|---:|---|
| ServiceNow FY2025 | 13,278 | 77.5% | 13.7% | Enterprise workflow/ITSM platform |
| Atlassian FY2026 | 6,572 | 84.8% | 0.2% | Jira Service Management, developer/team workflows |
| Workday FY2026 | 9,552 | approximately 75.7% | 7.5% | HR/finance system and workflows |
| Salesforce FY2026 | 41,525 | 77.7% | 20.1% | CRM, service and enterprise platform |
| Freshworks FY2025 | 839 | 85.0% | 1.6% | Simpler, product-led IT/customer service |

Competitor figures are **[F]/[D]** from [Atlassian FY2026 Form 10-K, statements of operations](https://www.sec.gov/Archives/edgar/data/1650372/000165037226000036/team-20260630.htm), [Workday FY2026 Form 10-K, financial overview and statements](https://www.sec.gov/Archives/edgar/data/1327811/000132781126000014/wday-20260131.htm), [Salesforce FY2026 Form 10-K, statements of operations](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), and [Freshworks FY2025 Form 10-K, MD&A and statements](https://www.sec.gov/Archives/edgar/data/1544522/000154452226000036/frsh-20251231.htm).

A secondary compilation claims ServiceNow held 44.4% of 2024 global ITSM revenue and Atlassian 18.5%, based on proprietary Gartner/IDC material. **[U]** Those shares cannot be reproduced from public primary filings and cover ITSM, not ServiceNow’s wider workflow platform. [Aggregation Theory, “ITSM / Endpoint Mgmt,” refreshed August 2026](https://aggregationtheory.world/market/sw-itsm). Gartner’s public summary separately says ServiceNow, Microsoft, Broadcom and IBM led the $51.7 billion 2024 IT-operations-management market, without publishing individual shares. [Gartner, “Market Share: IT Operations Management Software, Worldwide, 2024,” summary](https://www.gartner.com/en/documents/6601902)

The high gross margins of smaller competitors and the company’s admission of low entry barriers argue against a protected unit-cost advantage. ServiceNow’s defensible position is more customer-specific: integrated workflows, data, permissions and implementation effort make established installations costly to replace.

### Outside evidence and contrary indications

Practitioner discussions are anecdotal and are not used as forecast assumptions:

- Customers and consultants describe accumulated customizations, integrations and technical debt that can make cleanup or replacement a multi-month or multi-year project. This supports switching costs but also shows that complexity can impair customer value. **[U]** [Reddit r/servicenow, “Has anyone successfully simplified ServiceNow after years of customization?”, January 15, 2026](https://www.reddit.com/r/servicenow/comments/1qdhfl7/has_anyone_successfully_simplified_servicenow/)
- One practitioner described a replacement estimate of $30 million and three years; others called the product expensive. **[U]** [Reddit r/servicenow, “Just an expensive ticketing tool,” November 12, 2025](https://www.reddit.com/r/servicenow/comments/1ov55py/just_an_expensive_ticketing_tool/)
- Renewal discussions report attempted AI bundling, price increases, negotiation and module carve-outs. **[U]** The claims are not contract-level verified and responses vary widely, so they establish a question about pricing power and customer resistance, not a fact about company-wide pricing. [Reddit r/servicenow, renewal discussion, June 16, 2026](https://www.reddit.com/r/servicenow/comments/1u7e5aq/how_are_you_all_handling_servicenow_renewals_with/)

Primary filings corroborate that implementations can be costly, partners may perform poorly, customers have alternatives, and the reported renewal rate omits ordinary downsell. They do not verify the anecdotal price increases.

### Management and capital allocation

Current leadership is Bill McDermott, Chairman and CEO; Gina Mastantuono, President and CFO; and Amit Zavery, President, Chief Product Officer and COO. [2026 proxy, Executive Leadership pp.46–48](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm)

The operating record includes 22.5% FY2021–25 revenue CAGR and GAAP operating-margin expansion from 4.36% to 13.74%. Capital allocation has become more acquisition- and debt-intensive:

- **[D] Cash acquisitions, FY2021–9M26:** $11,519 million.
- **[F] Armis:** approximately $7.6 billion cash.
- **[F] Veza:** approximately $1.2 billion, substantially cash.
- **[F] Five other 2026 acquisitions:** $612 million.
- **[F] Moveworks 2025 purchase consideration:** approximately $2.407 billion, including about $905 million cash and $1.467 billion stock.
- Goodwill rose from $3,578 million at FY2025 to $10,012 million at September 2026; acquired intangibles rose from $1,121 million to $3,594 million.
- Gross debt rose from $1.5 billion at FY2025 to $7.6 billion.

[2026 Q3 Form 10-Q, Notes 5, 6 and 11](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

Acquired revenue, operating profit and cash flow are not separately disclosed, so acquisition returns cannot yet be established.

From FY2023 through 9M26, repurchases totaled **$5,299 million [D]**. SBC expense from FY2021 through 9M26 totaled **$9,683 million [D]**, and split-adjusted outstanding shares rose approximately **4.00% [D]** from FY2021 to September 2026. Buybacks have partly, not fully, offset equity issuance. No dividend is paid.

Executive incentives emphasize scale and adjusted profitability:

- 2025 annual cash incentive: NNACV 70%, non-GAAP operating margin 30%, plus a ±10% non-financial adjustment.
- Long-term awards: 60% performance RSUs and 40% time RSUs; performance RSUs use three-year non-GAAP subscription revenue with a relative-TSR modifier.
- CEO 2025 reported compensation was $51.551 million.
- On October 26, 2026 the committee granted five executives $126.55 million **[D]** of additional time-based “Leadership Awards,” including $50 million to the CEO, vesting through 2029.

[2026 proxy, Compensation Discussion pp.55–73 and Summary Compensation Table p.82](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm); [2026 Q3 Form 10-Q, Item 5 pp.49–50](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

**[J]** The use of NNACV and adjusted margins encourages growth and operating efficiency, but the adjusted measure excludes SBC, acquired-intangible amortization, severance and deal costs. That makes dilution and acquisition discipline necessary counterchecks.

### Governance and ownership

- One common-stock class; one-share/one-vote structure and no founder voting control.
- CEO and chair roles are combined. Susan Bostrom has served as lead independent director since May 2024, and all principal board committees are independent.
- Insider/director beneficial ownership was less than 1% as a group at February 28, 2026.
- The proxy listed BlackRock at 8.8% based on December 2024 data. It listed Vanguard at 8.7% based on older data but explicitly noted a March 2026 internal realignment after which Vanguard no longer reported deemed ownership on the same basis. These figures are not reliable valuation-date ownership percentages.
- Related-party matters consisted of $365,000 paid to former director Jeff Miller for a one-year ServiceNow University role and employment of executive Paul Fipps’s daughter at peer-based compensation above $120,000.
- PwC has audited the company since 2011. The FY2025 audit and ICFR opinion were unqualified; latest disclosure controls were effective. FY2025 PwC fees were $10.678 million, including $8.648 million of audit fees.

[2026 proxy, Governance pp.25–40, Related Parties p.40, Ownership pp.100–101 and Auditor pp.103–105](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm); [2025 Form 10-K, auditor report pp.67–69](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm)

### Litigation and regulation

The most company-specific legal exposure is the federal-contract investigation:

- An internal complaint concerned the March 2023 hiring of the U.S. Army CIO as ServiceNow’s Head of Global Public Sector.
- The board found that the former President/COO and the hire violated company conflict policy; both departed in July 2024.
- ServiceNow informed the DOJ, DoD Inspector General and Army Suspension and Debarment Office.
- DOJ commenced an investigation and requested documents; timing and impact remain unpredictable.
- Exposure is amplified by the federal channel partner representing 12% of 9M26 revenue and 20% of receivables.

[2026 Q3 Form 10-Q, Note 18 pp.27–28](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

Potential consequences include fines, contract termination, lost profits, suspension or debarment. The filing does not quantify a loss or say that one is probable.

Other material regimes include privacy and data-residency laws, cybersecurity obligations, government procurement, export controls, intellectual-property/open-source rules, global minimum taxation and emerging AI regulation including the EU AI Act. The principal economic exposures are added compliance/cloud cost, regional feature limitations, customer indemnity, contract loss and slower product release. [2025 Form 10-K, Risk Factors pp.23–35](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm)

## Competitive-advantage conclusion

Two current barriers satisfy the moat test.

First, **switching costs** protect retained enterprise demand. The benefit is retention and the opportunity to expand pricing, users and modules. The barrier is the installed configuration of workflows, integrations, data, permissions, employee training and process governance, reinforced by multi-year non-cancellable contracts. The end condition is customer migration and reimplementation at contract expiry. The same customization that deepens switching costs can create technical debt and dissatisfaction, so complexity cuts both ways.

Second, **regulatory standing** protects access to certain government and regulated workloads. ServiceNow’s Government Community Cloud has FedRAMP High and DoD IL4 standing; its National Security Cloud first received IL5 authorization in 2022 and contract terms require annual third-party assessment. [ServiceNow Trust Center, DoD IL5 certification](https://trust.servicenow.com/certifications/dod_il5); [ServiceNow National Security Cloud Addendum, §3](https://www.servicenow.com/content/dam/servicenow-assets/public/en-us/doc-type/legal/servicenow-national-security-cloud-addendum.pdf)

This moat is outcome-dependent. Authorization can be lost or matched, the federal investigation could impair procurement access, and some AI products remain unavailable in FedRAMP/IL5 or other regulated environments. [ServiceNow product documentation, “AI Admin Center,” availability limitations](https://www.servicenow.com/docs/r/intelligent-experiences/now-assist-center-landing-page.html)

Patents, AI claims, scale, partnerships, high retention and product breadth do not independently meet the required barrier test.

## Required ending tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 13,278 **[F]** | 11,863 **[F]** | 9,710 **[F]** | 15,431 **[D]** |
| Net income attributable to common | 1,748 **[F]** | 1,044 **[F]** | 1,347 **[F]** | 1,445 **[D]** |
| D&A | 738 **[F]** | 1,055 **[F]** | 526 **[F]** | 1,267 **[D]** |
| Capex | 868 **[F]** | 346 **[F]** | 630 **[F]** | 584 **[D]** |
| Working-capital investment | (29) **[D]** | 1,254 **[D]** | 797 **[D]** | 428 **[D]** |
| Net borrowing | 0 **[F]** | 5,979 **[D]** | 0 **[F]** | 5,979 **[D]** |
| Cash acquisitions | 1,084 **[F]** | 9,167 **[F]** | 215 **[F]** | 10,036 **[D]** |
| SBC expense | 1,955 **[F]** | 1,846 **[F]** | 1,461 **[F]** | 2,340 **[D]** |

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| ServiceNow consolidated — sole reportable segment | 13,278 **[F]** | 10,984 **[F]** | Segment profit measure is net income: 1,748 **[F]** | Segment profit measure is net income: 1,425 **[F]** |
| Unallocated costs | None separately reported | None separately reported | — | — |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Installed enterprise workflow estate | Whole company | Switching costs and lock-in | Retained demand and ability to expand modules, users and pricing | Configured workflows, integrations, customer data, permissions, retraining, governance and costly reimplementation; reinforced by multi-year non-cancellable contracts | Contract expiry followed by completed migration/reimplementation; erosion through poor implementation, technical debt, pricing resistance, AI-assisted migration, substitution or security failure | **Structural**, while individual customers can still exit |
| Government and regulated-market authorizations | Whole company | Regulatory and reimbursement standing | Access to and retention of sensitive government and regulated workloads | Existing FedRAMP High, DoD IL4 and National Security Cloud IL5 authorizations, continuing controls and annual assessment | Revocation or lapse, suspension/debarment, rule change, rival authorization parity, or inability to certify important AI features | **Outcome-dependent**, particularly on the federal investigation and regulated-AI availability |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| More than 2,000 issued patents and 580 pending applications | Protected assets exist, but the company says it is not materially dependent on any patent or group; no demonstrated price, cost or retention benefit was established | IP and litigation risk; probability of continued product differentiation |
| AI products and $1.7 billion 2026 AI ACV target | Product merit and contingent commercial evidence; model providers and competing platforms are broadly available | Adoption, pricing, gross-margin and execution questions |
| Approximately 8,700 customers, 680 customers above $5 million ACV, RPO and 98% renewal | Result mistaken for cause; the underlying mechanism is switching cost, and renewal excludes ordinary downsell | Baseline demand, concentration and outcome evidence |
| 77%–80% historical gross margins | Result, not barrier; smaller rivals report comparable or higher gross margins | Operating-margin assumptions and competitive intensity |
| Scale, revenue growth and installed base | Result mistaken for cause; filing acknowledges low entry barriers | Funding capacity, execution and probability |
| Partner ecosystem, hyperscalers and systems integrators | Support rivals can also obtain; the concentrated federal channel creates dependency as well as distribution | Sales execution, supplier/channel risk and probability |
| Product breadth and one platform | Product merit/cushion unless protected by customer-specific switching costs | Cross-sell and retention evidence |
| Brand and enterprise trust | No measured price premium or preference sufficient to establish a present barrier | Customer adoption and regulatory-risk judgment |
| Proprietary data / claimed workflow volume | No evidence that inaccessible cross-customer data produces an advantage rivals cannot recreate; privacy boundaries may limit reuse | AI-product performance question |
| R&D spending, talent, culture and “Now on Now” | Capability claims without an evidenced unmatched result | Execution probability |
| Professional services and implementation partners | Necessary support, but substitutable and currently loss-making | Adoption cost, gross margin and customer-success risk |
| Cash, recurring revenue and RPO | Cushion, not exclusionary barrier | Funding and downside resilience |
| Market size, digital transformation and AI opportunity | Market opportunity that attracts entrants | Industry growth and outcome probability |
| First-mover position in enterprise ITSM | Head start unless locked in by customer-specific switching costs or authorizations | Probability and competitive erosion |
| Cost advantage or efficient scale | Not established; competitors have similar/higher gross margins and the company states entry barriers are low | Nowhere as a terminal moat; scale may still fund R&D and sales |
| Network effect, counter-positioning, cornered resource or structural funding advantage | No present primary evidence meeting the required mechanism test | Nowhere unless later evidence establishes the mechanism |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much 2026 growth and margin comes from Armis, Veza and Moveworks rather than the pre-acquisition business? | Cash acquisitions were $10.036 billion TTM; goodwill reached $10.012 billion, but acquired revenue and profit are not separately disclosed. [Q3 10-Q, Notes 5–6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) | Acquired versus organic revenue, ACV, gross profit, retention and operating cash flow |
| Is AI ACV incremental usage or mainly repricing/bundling of existing workflows? | Company raised its target to $1.7 billion; practitioners allege bundling, but claims are unverified. [Q3 results](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx) | Cohort-level AI ACV, consumption, renewal, cannibalization and gross-margin data |
| How strong is customer captivity after downsells? | Reported renewal is 98% but excludes most reductions in price/users/ACV. [Q3 10-Q, renewal definition pp.32–33](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) | Gross and net dollar retention, churn and downsell by cohort and module |
| Do recent acquisitions earn more than their cost of capital? | Purchase prices, goodwill and debt are disclosed; acquired cash flow is not. | Acquired-business revenue, operating cash, integration cost and post-acquisition invested capital |
| What is normalized infrastructure reinvestment? | TTM capex fell to $584 million while D&A rose to $1.267 billion and cloud/equipment commitments exceed $6 billion. | Steady-state capex, cloud expense, hardware replacement, acquired amortization and unit compute/inference costs |
| What is the federal investigation’s likely economic scope? | DOJ, DoD IG and Army Suspension and Debarment Office are involved; the federal channel partner is 12% of 9M26 revenue and 20% of receivables. [Q3 10-Q, Notes 2 and 18](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) | DOJ disposition, debarment-office decision, affected contracts and ability to move business to another partner |
| Will buybacks offset future SBC dilution? | $5.299 billion of repurchases since 2023 versus $9.683 billion of SBC expense since 2021; shares still rose 4%. | Grant, vesting and forfeiture schedules; realized repurchase price; future diluted share count |
| Where does ServiceNow earn category-level returns outside ITSM? | The four product groups are not reportable segments; no category revenue or profit is disclosed. | Product-group revenue, growth, gross margin, retention and reproducible primary market shares |
| Will government certifications protect or constrain AI adoption? | IL5/FedRAMP standing enables sensitive workloads, but company documentation says some AI products are unavailable in regulated environments. | Feature-by-feature authorization dates, regulated AI adoption and competitor certification parity |