# SAP SE — Research Stage

All amounts are € millions unless stated otherwise. “Fact” means directly reported; “Derived” means calculated from cited inputs; “Judgment” means an analytical choice. All linked sources were retrieved on **2026-11-15 between 01:45 and 02:03 CST**. No market quote, sell-side estimate, rating, price target, consensus forecast, reverse DCF, outcome, or outcome probability was used.

The calculations reproduce in [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/SAP/SAP-20261115T074403Z-000a/workings/01-research-baseline.ps1>); the script begins with the known decimal test `10 / 4 = 2.5`.

## Evidence reviewed

The filing floor was met by reading the financial statements and relevant business, risk, remuneration, legal, segment, tax, investment, and capital notes in:

- [SAP SE, 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm), cover page, Items 3–7, and audited financial statements and Notes A–G.
- [SAP SE, 2024 Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465925017815/sap-20241224x20f.htm), Items 4–7 and audited statements and notes.
- [SAP SE, 2023 Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465924029038/sap-20231231x20f.htm), Items 4–7 and audited statements and notes.
- [SAP SE, 2022 Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465923027626/sap-20221231x20f.htm), Items 4–7 and audited statements and notes.
- [SAP SE, 2021 Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465922029675/sap-20211231x20f.htm), Items 4–7 and audited statements and notes.
- [SAP SE, Q3 2026 Statement](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf), pp. 1–4, 8–11 and 14–21.
- [SAP SE, H1 2026 Interim Report](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm), pp. 14–15 and Notes E.2–G, particularly pp. 39–42.

## Valuation date and security

**Valuation date — Fact:** **2026-11-15**, obtained from PowerShell with `Get-Date`; local timestamp was `2026-11-15 01:57:57 -06:00`, America/Chicago.

**Security — Fact:** The issuer is **SAP SE**, a German European Company. Ticker **SAP** denotes its **American Depositary Shares listed on the New York Stock Exchange**. Each ADS represents **one SAP ordinary share**. SAP has one ordinary share class; accordingly, the eventual per-share value for this exercise is an ADS-equivalent value. [SAP 2025 Form 20-F, cover page](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

## Baseline financial inputs

### Trailing twelve months through 2026-09-30

The calculation is:

`FY 2025 + nine months 2026 − nine months 2025`

| Line | FY 2025 fact | 9M 2026 fact | 9M 2025 fact | TTM derived |
|---|---:|---:|---:|---:|
| Revenue | 36,800 | 29,703 | 27,116 | **39,387** |
| Net income attributable to owners of SAP SE | 7,161 | 6,360 | 5,481 | **8,040** |
| Depreciation and amortization | 1,311 | 954 | 986 | **1,279** |
| Purchases of intangibles and PP&E | 739 | 521 | 559 | **701** |
| Share-based compensation | 1,695 | 1,227 | 1,379 | **1,543** |
| Operating working-capital investment | 675 | (610) | (130) | **195** |

Sources: [SAP 2025 Form 20-F, consolidated income and cash-flow statements, pp. F-6–F-9](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [SAP Q3 2026 Statement, pp. 14–17](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

Working-capital investment is the negative of the cash effects from trade receivables, other operating assets, payables/provisions/other operating liabilities, and contract liabilities:

- FY 2025: `−[−388 − 1,315 − 308 + 1,336] = 675`.
- 9M 2026: `−[−142 − 55 − 564 + 1,371] = −610`.
- 9M 2025: `−[679 − 365 − 1,676 + 1,492] = −130`.
- TTM: `675 − 610 − (−130) = 195`.

This is a cash-flow definition of operating working capital; it is broader than receivables less payables because it includes contract liabilities and the filing’s other operating asset/liability categories.

### Owner-cash bridge

| TTM component | Amount | Classification |
|---|---:|---|
| Net income attributable to owners | 8,040 | Fact |
| Plus D&A | 1,279 | Fact |
| Less capex | (701) | Fact |
| Less working-capital investment | (195) | Derived |
| Net borrowing before lease principal | 1,300 | Derived |
| Less lease-liability principal, a debt repayment | (277) | Derived |
| Net borrowing including leases | **1,023** | Derived |
| Owner cash before other identified reinvestment | **9,446** | Derived |
| Less subsidiary acquisitions, net of cash acquired | (1,831) | Derived |
| **Owner cash after identified reinvestment** | **7,615** | **Derived** |

Supporting calculations:

- Net borrowing before leases: `(2 − 3,191) + (4,663 − 2,278) − (2 − 2,106) = 1,300`.
- Lease principal: `299 + 182 − 204 = 277`.
- Acquisitions: `702 + 1,829 − 700 = 1,831`.

SBC remains an expense inside net income and is **not added back**. Acquisitions are treated as identified reinvestment because SAP has made acquisitions repeatedly; acquisition-related amortization should not automatically be normalized away without also recognizing the acquisition spending required to replenish the acquired assets. [SAP 2025 Form 20-F, cash-flow statements and Notes B.3, C.4 and E.3](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [Q3 2026 Statement, pp. 14–21](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

Because this is an equity cash-flow bridge containing net borrowing, a later valuation must not also deduct the same debt as though the cash flow were unlevered.

### Five-year history

Operating margin is IFRS operating profit divided by revenue. Net margin is continuing-operations profit after tax divided by revenue. Capex comprises purchases of intangible assets and PP&E. Total 2024 SBC includes €309 million of accelerated SBC classified in restructuring rather than the ordinary cash-flow SBC line.

| Fiscal year | Revenue | Operating margin | Continuing net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 26,953 | 23.40% | 25.32% | 5.70% | 2.60% | (0.82)% | 4.95% |
| 2022 | 29,520 | 20.03% | 10.39% | 5.32% | 2.97% | 0.75% | 4.85% |
| 2023 | 31,207 | 18.58% | 11.54% | 4.40% | 2.52% | 0.05% | 7.11% |
| 2024 | 34,176 | 13.65% | 9.22% | 3.75% | 2.33% | (1.74)% | 7.88% |
| 2025 | 36,800 | 26.13% | 19.91% | 3.56% | 2.01% | 1.83% | 4.61% |

Facts and derived ratios from [SAP, 2025 Five-Year Summary](https://www.sap.com/integrated-reports/2025/en/datahub/financial-data/five-year-summary.html), financial-performance table, and the five Forms 20-F listed above. Predictable revenue rose from 75% in 2021 to 86% in 2025, while customer NPS moved 10, 7, 9, 12 and 9 and employee engagement moved 83%, 80%, 80%, 74% and 76%. Those figures establish mix and stakeholder trends, not competitive barriers.

### Current guidance

SAP’s Q3 2026 company guidance, all non-IFRS where indicated, was:

- 2026 cloud revenue of €25.8–€26.2 billion at constant currencies, expected toward the upper end.
- Cloud and software revenue of €36.3–€36.8 billion at constant currencies, expected toward the upper end.
- Non-IFRS operating profit of €11.8–€12.2 billion at constant currencies.
- Approximately €10 billion of free cash flow at actual currencies.
- Approximately 29% non-IFRS effective tax rate.
- Q3 current cloud backlog of €24.144 billion, up 28% reported and 26% constant currency.
- Management continued to expect total revenue growth in 2026 broadly similar to the 2025 constant-currency rate and to accelerate in 2027; it also expected the software-support decline to accelerate.

These are management statements, not baseline facts beyond the period already reported and not independent forecast assumptions. [SAP Q3 2026 Statement, outlook and financial highlights, pp. 1–4 and 8–11](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

## Segment results

SAP has two reportable segments. “Segment profit” is management’s measure and is not IFRS operating profit.

| Segment | 2025 revenue | 2024 revenue | 2025 segment profit | 2024 segment profit |
|---|---:|---:|---:|---:|
| Applications, Technology & Services | 32,847 | 30,248 | 13,345 | 11,253 |
| SAP Signavio, LeanIX and related Core Services | 3,953 | 3,927 | 432 | 283 |
| Unallocated/reconciliation | 0 | 1 rounding | (4,160) | (6,871) |
| **IFRS total** | **36,800** | **34,176** | **9,617 operating profit** | **4,665 operating profit** |

The reconciliation includes R&D and selling expenses excluded from segment profit, acquisition-related charges, restructuring, regulatory items and litigation. [SAP 2025 Form 20-F, Note C.1 “Segment Information” and Note C.2 “Operating Expenses,” pp. F-31–F-37](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

## Non-recurring and separately analyzed items

| Period | Item | Amount and financial-statement location | Treatment implication |
|---|---|---|---|
| TTM | Teradata litigation | **€416 expense**: €387 in FY 2025 plus €29 in 9M 2026; operating expense/reconciliation | Legal settlement; paid €408 in 2026. Separate from recurring operations. |
| TTM | Restructuring | **€19 expense**: €3 + €16 − €0 | Separately analyze; small in this TTM after the 2024 program. |
| TTM | Acquisition-related operating charges | **€379**: €411 + €281 − €313 | Mostly acquired-intangible amortization and integration charges; economically recurrent while acquisitions recur. |
| TTM | Net equity-security gains | **€889 gain**: €764 + €680 − €555; finance income/expense | Exclude from normalized operating earnings; value investments separately. |
| 2025 | Workforce optimization termination benefits outside restructuring | €191 within €238 total termination benefits | Separate personnel optimization cost; not presented as restructuring. |
| 2024 | Restructuring | **€3,144 expense**, including €309 accelerated SBC | Material one-off program; SBC component is still a real expense. |
| 2024 | Acquisition-related charges | €356 expense | Recurring-acquisition caveat applies. |
| 2024 | Regulatory provision reversal | €11 benefit | Separate. |
| 2024 | Net equity-security gains | €461 gain | Non-operating investment result. |
| 2023 | Restructuring | €215 expense | Separate. |
| 2023 | Acquisition-related charges | €345 expense | Recurring-acquisition caveat applies. |
| 2023 | Regulatory expense | €155 | Primarily resolved anti-bribery matters. |
| 2023 | Net equity-security losses | €145 loss | Non-operating investment result. |
| 2023 | Qualtrics disposal/discontinued operations | €2,363 total after-tax gain; €2,505 attributable to SAP owners | Remove from continuing normalized income. |
| 2022 | Russia/Belarus exit | Approximately €410 adverse operating effect, including about €120 restructuring | Do not add both the total and its restructuring component. |
| 2022 | Acquisition-related charges | €610 expense | Recurring-acquisition caveat applies. |
| 2022 | Restructuring | €138 total, partly included in exit costs above | Separate without double counting. |
| 2022 | Litmos disposal | €175 gain | Remove from recurring earnings. |
| 2022 | Net equity-security losses | €1,194 loss | Non-operating investment result. |
| 2022 | Qualtrics discontinued operations | €1,359 after-tax loss; €993 attributable to SAP owners | Remove from continuing normalized income. |
| 2021 | Acquisition-related charges | Approximately €623 expense | Recurring-acquisition caveat applies. |
| 2021 | Restructuring | €157 expense | Separate. |
| 2021 | Net equity-security gains | €2,413 gain | Non-operating investment result. |
| 2021 | Qualtrics discontinued operations | €1,447 after-tax loss; €1,173 attributable to SAP owners | Remove from continuing normalized income. |

Sources: respective annual statements and Notes B.2, B.3, C.2, C.4 and D.6 in the [2025](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm), [2024](https://www.sec.gov/Archives/edgar/data/1000184/000110465925017815/sap-20241224x20f.htm), [2023](https://www.sec.gov/Archives/edgar/data/1000184/000110465924029038/sap-20231231x20f.htm), [2022](https://www.sec.gov/Archives/edgar/data/1000184/000110465923027626/sap-20221231x20f.htm) and [2021](https://www.sec.gov/Archives/edgar/data/1000184/000110465922029675/sap-20211231x20f.htm) Forms 20-F; [Q3 2026 Statement, notes to operating expenses and litigation, pp. 18–21](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

Two roughly €0.1 billion Q3 2025 charges—a workforce-transformation charge and an effect from changed case law on other taxes—are in FY 2025 but cancel out of the TTM arithmetic because both also appear in 9M 2025.

## Balance sheet

### Funded debt and maturities

**Fact:** As of 2026-09-30, SAP’s disclosed nominal funded debt consisted of **€8.05 billion of bonds and €0.50 billion of commercial paper**, or **€8.55 billion**. The latest precise carrying amount was €8.205 billion at 2026-06-30. [SAP Fixed Income, debt overview and bond table](https://www.sap.com/investors/en/stock/fixed-income.html); [SAP H1 2026 Interim Report, Note E.2, pp. 38–40](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm).

| Nominal maturity | Amount |
|---|---:|
| Commercial paper, less than one year | 500 |
| 2027 bonds | 1,000 |
| 2028 bonds | 1,800 |
| 2029 bonds | 1,650 |
| 2030 bonds | 500 |
| 2031 bonds | 2,100 |
| 2033 bonds | 1,000 |
| **Total** | **8,550** |

SAP’s ratings were A1/A+ with stable outlooks on its fixed-income page. This supports access to capital but does not establish a funding cost unavailable to similarly rated large software rivals.

At 2025 year-end, lease liabilities were €1.684 billion, comprising €254 million current and €1.430 billion non-current. Contractual lease cash flows were €302 million in 2026, €291 million in 2027, €234 million in 2028, €185 million in 2029, €158 million in 2030 and €812 million thereafter. The majority relate to facilities and data centers. [SAP 2025 Form 20-F, Notes D.5 and F.1, pp. F-55–F-56 and F-79–F-81](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

### Cash, investments and excess assets

- **Fact:** Cash and cash equivalents were **€9,364 million** at 2026-09-30. [Q3 2026 Statement, consolidated balance sheet, p. 14](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).
- **Fact:** At 2026-06-30, SAP separately identified **€896 million** of current time deposits and debt securities. [H1 2026 Interim Report, Note E.2, pp. 38–40](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm).
- **Judgment:** A **€4,000 million minimum operating cash balance** is retained. It reflects SAP’s approximately €39 billion revenue scale, global payroll/hosting obligations, seasonal collections, acquisition activity and historical €8–€10 billion cash holdings. It is roughly seven weeks of operating cash costs, not a company-designated minimum.
- **Derived:** Excess cash is therefore `9,364 − 4,000 = €5,364 million`.
- **Derived lower bound:** Adding only the specifically identified €896 million of liquid deposits/securities gives **€6,260 million of established excess liquid assets**. The dates differ by one quarter, so this is an auditable lower-bound construction rather than a synchronized total.
- **Limitation:** SAP reported €1,633 million of current “other financial assets” at September, but that category includes instruments that are not all clearly excess liquid securities. It is excluded pending instrument-level disclosure.
- **Fact:** At 2025 year-end SAP held **€6,716 million of equity investments**, of which €6,324 million were unlisted Level 3 securities. These are separately valued assets, not operating cash. Their valuation was an auditor critical audit matter because it depends on unobservable inputs and illiquidity. [SAP 2025 Form 20-F, Note D.6 and auditor report, pp. F-56–F-59 and F-3–F-5](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).
- Restricted or trapped cash could not be quantified from the filings; no amount has been treated as freely distributable without evidence.

### Diluted share count

The 2025 cover disclosed 1,228.504 million issued ordinary shares including 60.945 million treasury shares, hence **1,167.559 million outstanding at 2025-12-31**. [SAP 2025 Form 20-F, cover page and Note E.1](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

Through 2026-11-06:

- Tranche 1 repurchases: 16.280 million shares.
- Tranche 2 repurchases: 9.602 million shares.
- H1 treasury-share reissuances for employee awards: approximately 3.000 million.
- Q3 diluted-minus-basic average share increment: 7.000 million.

Calculation:

`1,167.559 − 16.280 − 9.602 + 3.000 + 7.000 = 1,151.677 million`

**Best-supported valuation-date diluted count — Derived:** **approximately 1,151.7 million ADS-equivalent shares**. [SAP 2026 Share Buyback, weekly disclosure through November 6](https://www.sap.com/investors/en/stock/share-buy-back/2026.html); [H1 2026 Interim Report, treasury-share note](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm); [Q3 2026 Statement, earnings-per-share table, p. 16](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

This remains an estimate: SAP had not disclosed exact treasury-share reissuances after June or purchases after November 6 by the valuation date.

## Company investigation

### Business model

The Applications, Technology & Services segment sells:

- Cloud ERP and the broader SAP Business Suite, including S/4HANA Cloud.
- Business Technology Platform, databases, integration, analytics and Business Data Cloud.
- Human-capital management through SuccessFactors.
- Procurement, spend and workforce management through Ariba, Concur and Fieldglass.
- Supply-chain and customer-experience applications.
- Process transformation and architecture products including Signavio, LeanIX and WalkMe.
- On-premise software licences and related support.
- Consulting, implementation and premium-support services.

RISE with SAP is the principal installed-base transformation offering; GROW with SAP addresses newer cloud ERP customers. Core Services primarily earns consulting and premium-support revenue. [SAP 2025 Form 20-F, Item 4 “Information About SAP” and Note A.1, pp. 25–34 and F-12–F-21](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

Revenue mechanics are:

- Cloud subscriptions are generally recognized ratably; consumption- and transaction-based services are recognized as used.
- Perpetual licences are recognized when control of the software passes.
- Support is normally sold in one-year renewable periods.
- Cloud contracts are commonly multi-year.
- Consulting is sold through time-and-materials or fixed/predefined service engagements and recognized as delivered.
- Remaining performance obligations were €90.5 billion at 2025 year-end, including €77.3 billion of cloud obligations; 39% was expected to be recognized during the next 12 months.

Contract-cost assets were €5.094 billion. Sales commissions are amortized over 18 months to seven years and cloud fulfillment costs over five to seven years. These disclosed accounting lives support the existence of long customer relationships, but they are not direct retention or churn measures. [SAP 2025 Form 20-F, Notes A.1 and A.3, pp. F-12–F-25](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

The few owner-cash drivers are customer wins and renewals; on-premise-to-cloud migration; cloud and support mix; hosting and hyperscaler cost; sales and R&D efficiency; receivable, contract-liability and prepaid-hosting movements; capex and leases; acquisition spending; and debt-funded buybacks or acquisitions.

### Industry and competitors

Enterprise software is divided by functional layer—ERP, finance, human capital, procurement, CRM, workflow, data and analytics—but large vendors increasingly sell overlapping suites. High implementation and data-migration costs favor incumbent vendors in core systems, while open APIs, cloud infrastructure, specialist applications and AI agents make individual functions contestable.

SAP identifies competition from Oracle, Microsoft Dynamics, Workday, Salesforce, ServiceNow, Infor and numerous best-of-breed and data-platform providers. Hyperscalers are simultaneously suppliers, partners and potential substitutes at the infrastructure/data layer.

No primary filing provides a consistent, auditable market-share series across these different category definitions. Therefore, no numerical category share is reported. That missing evidence matters: vendor-reported “market leadership” cannot establish pricing power or a moat.

Latest annual company economics, in each rival’s reporting currency, are:

| Company | Period | Revenue | Operating income | Derived operating margin | Comparability |
|---|---|---:|---:|---:|---|
| Oracle | FY ended May 2026 | US$67,357m | US$20,606m | 30.59% | Includes database, infrastructure and applications |
| Microsoft | FY ended June 2026 | US$331,839m | US$155,237m | 46.78% | Dynamics economics not separately disclosed |
| Salesforce | FY ended January 2026 | US$41,525m | US$8,331m | 20.06% | Primarily CRM/platform |
| Workday | FY ended January 2026 | US$9,552m | US$721m | 7.55% | Primarily HCM/financial management |
| ServiceNow | FY ended December 2025 | US$13,278m | US$1,824m | 13.74% | Workflow/platform, not core ERP |

Sources: [Oracle FY2026 Form 10-K, consolidated operations](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm); [Microsoft FY2026 Form 10-K, consolidated statements and segment note](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [Salesforce FY2026 Form 10-K, consolidated operations](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm); [Workday FY2026 Form 10-K, consolidated operations](https://www.sec.gov/Archives/edgar/data/1327811/000132781126000014/wday-20260131.htm); [ServiceNow FY2025 Form 10-K, consolidated operations](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

These margins show financially capable rivals; they do not measure product-level economics or market shares on a common basis.

### Customers, suppliers and bargaining power

SAP says its customer base is geographically and industrially diversified, but it does not disclose top-customer or top-ten-customer revenue shares. Accordingly, exact customer concentration cannot be established. [SAP 2025 Form 20-F, Note F.1 and risk factors](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

Customer bargaining power differs by lifecycle:

- Before a new installation or major S/4HANA migration, customers can run competitive tenders and have substantial bargaining power.
- After implementation, data conversion, integrations, custom processes, training and business-interruption risk raise the cost of changing vendors.
- Annual support renewals create recurring decision points; multi-year cloud terms reduce near-term repricing frequency.
- Large integrators and consultants can lower migration friction, but can also deepen an existing SAP implementation.

SAP operates its own data centers and uses hyperscalers and other hosting providers. It also depends on third-party software, licences and implementation partners. The filing notes infrastructure prepayments extending up to three years. It does not quantify spend concentration by hyperscaler or provider, so supplier concentration and the degree of supplier bargaining power remain unresolved. [SAP 2025 Form 20-F, supplier/infrastructure risk factors and Notes A.3 and F.1](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

### Unit economics and return on capital

2025 gross profit per €1 of revenue was:

| Revenue stream | Revenue | Gross profit | Derived gross profit per €1 |
|---|---:|---:|---:|
| Cloud | 21,023 | 15,543 | **€0.739** |
| Software licences and support | 11,515 | 10,202 | **€0.886** |
| Services | 4,262 | 1,069 | **€0.251** |

Source inputs: [SAP 2025 Form 20-F, revenue and cost-of-revenue tables, Note C.2](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

The service business is materially less gross-profitable than cloud or support. Cloud gross profit must absorb hosting, depreciation and third-party infrastructure that do not burden legacy support to the same degree.

A consolidated reported-earnings ROIC check, retaining goodwill but removing cash and separately valued liquid/equity investments, gives:

- 2024 operating invested capital: `45,806 equity + 8,937 debt − 9,609 cash − 2,161 debt investments − 6,545 equity investments = 36,428`.
- 2025 operating invested capital: `45,073 + 5,792 − 8,220 − 2,032 − 6,716 = 33,897`.
- Average: €35,163.
- 2025 NOPAT: `9,617 × (1 − 28.7%) = 6,857`.
- **Derived 2025 reported ROIC: 19.50%.**

This is not normalized for restructuring, litigation, acquired-intangible amortization or investment gains, and it says nothing about acquisition-cohort returns. SAP does not disclose customer acquisition cost, churn, net revenue retention, customer-level contribution margins or product-level invested capital, so LTV/CAC and incremental cloud ROIC cannot be established.

### Management, incentives and capital allocation

The current Executive Board consists of Christian Klein, CEO; Dominik Asam, CFO; Thomas Saueressig, Customer Services & Delivery/CCO; Muhammad Alam, Product Engineering/Product Experience & Advisory; Sebastian Steinhaeuser, COO; and Gina Vargiu-Breuer, Chief People Officer. Klein joined SAP in 1999, joined the Executive Board in 2018 and has been sole CEO since 2020. [SAP, Executive Board](https://www.sap.com/about/company/leadership.html), Executive Board section.

During Klein’s tenure the cloud and predictable-revenue mix rose, but customer NPS ended 2025 at 9 against a company target range of 12–16 and employee engagement fell from 83% in 2021 to 74% in 2024 before recovering to 76%. Those are record indicators, not proof of causation.

Annual short-term incentives were weighted 80% to financial measures—free cash flow, current cloud backlog and cloud/software growth—and 20% to customer NPS and employee engagement. Long-term awards use four-year measures including revenue, operating profit, relative TSR and ESG measures. [SAP 2025 Form 20-F, Item 6 “Directors, Senior Management and Employees,” remuneration sections](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

Capital allocation evidence:

- Acquisition cash was approximately €1.1 billion in 2021, €0.7 billion in 2022, €1.2 billion in 2023, €1.114 billion in 2024, €0.702 billion in 2025 and €1.829 billion in 9M 2026.
- Goodwill increased from €29.015 billion at 2025 year-end to €31.216 billion at 2026-09-30, principally reflecting Reltio and Dremio. Reltio cash consideration was €1.076 billion and Dremio €515 million.
- Reltio and Dremio together contributed €49 million of Q3 revenue and a €59 million operating loss in the acquisition accounting presented.
- FY2025 dividends were €2.50 per share, or €2.883 billion, a 40.2% payout of IFRS profit; SAP’s stated minimum is 40% of non-IFRS profit after tax. [SAP Dividend Policy and History](https://www.sap.com/investors/en/stock/dividends.html).
- The 2026–27 repurchase authorization is €10 billion. SAP had repurchased 25.882 million shares through 2026-11-06, partly offset by employee-award reissuances.
- 2026 debt issuance helped fund acquisitions and capital returns.

SAP does not disclose acquisition-cohort cash flows or returns against purchase prices. Therefore, the realized return on its acquisition program cannot be established from primary evidence.

### Governance, ownership and reporting

SAP has a German two-tier board structure with codetermined Supervisory Board representation. Each ordinary share has one vote; each NYSE ADS represents one ordinary share. There is no superior-vote founder class.

Disclosed major holders were BlackRock at 6.3% and co-founder Dietmar Hopp at 5.1%. Executive Board members collectively held only 83,326 shares at the filing’s measurement date. No holder had voting control. [SAP 2025 Form 20-F, Items 6 and 7](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

Related-party transactions were described as immaterial. BDO has audited SAP since 2023 and issued unqualified opinions on the 2025 financial statements and internal control; management also found internal control effective. Critical audit matters were cloud-revenue recognition, €1.187 billion of contingent liabilities for uncertain tax positions and valuation of €6.324 billion of unlisted equity securities. [SAP 2025 Form 20-F, auditor report and Notes G.3 and G.6](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

Adverse control history remains relevant. In January 2024 the SEC and DOJ resolved foreign-bribery matters involving conduct during 2014–2022 in South Africa, Malawi, Kenya, Tanzania, Ghana, Indonesia and Azerbaijan. The SEC ordered approximately $98 million of disgorgement and interest as part of coordinated resolutions exceeding $220 million. [SEC, “SAP SE Agrees to Pay $98 Million…,” January 10, 2024](https://www.sec.gov/newsroom/press-releases/2024-4), settlement summary; [SEC Administrative Order 34-99308](https://www.sec.gov/files/litigation/admin/2024/34-99308.pdf), Sections II–IV.

### Litigation and regulation

- **Teradata — Fact:** SAP settled the long-running matter in February 2026. TTM expense was €416 million and SAP paid €408 million. It no longer represents an open merits risk but establishes a real cost from past competitive conduct. [Q3 2026 Statement, litigation note](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).
- **Celonis — Fact:** Pending US and German matters concern alleged anticompetitive data-access restrictions, trade secrets and patents. The US trial was scheduled for September 13, 2027; disclosed US damages were approximately US$70 million/€61 million, while other claims were not quantifiable. SAP was also in dialogue with Germany’s Federal Cartel Office. [H1 2026 Interim Report, legal contingencies, pp. 41–42](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm).
- **EU support commitments — Fact:** In July 2026 the European Commission accepted ten-year binding commitments addressing SAP’s on-premise ERP support practices. SAP implemented them globally effective July 10, 2026. Customers can split landscapes, select third-party support or no support, obtain capped back-maintenance terms and avoid some reinstatement restrictions. [European Commission, “Commission accepts binding commitments by SAP,” July 9, 2026](https://competition-policy.ec.europa.eu/about/news/commission-accepts-binding-commitments-sap-address-competition-concerns-about-services-its-popular-2026-07-09_en), commitment summary; [SAP Support, implementation details](https://support.sap.com/en/release-upgrade-maintenance/maintenance-information/on-premise-maintenance-and-support.html), “European Commission Commitments” section.
- **Tax — Fact:** €1.187 billion of uncertain-tax-position contingent liabilities was an auditor critical audit matter. Timing and amount remain uncertain.
- **EU AI Act — Fact:** General application began August 2, 2026, with some high-risk obligations applying later, including December 2, 2027 for certain Annex III systems and August 2, 2028 for regulated-product integrations. SAP’s HR, decision-support and general-purpose AI offerings create documentation, transparency, risk-management and customer-allocation obligations. [European Commission, AI Act enforcement timeline](https://digital-strategy.ec.europa.eu/en/policies/enforcement-ai-act); [European Commission, AI regulatory framework](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai).
- GDPR, cybersecurity, localization, export controls and public-sector procurement rules remain operating exposures. No source reviewed established a presently material, separately quantifiable loss beyond the proceedings above.

### Outside evidence and contrary leads

Outside evidence was used only to locate tensions, not to choose assumptions.

- A 2026 DSAG customer survey reported medium/high planned investment among respondents of 42% for S/4HANA on-premise, 22% for private cloud, 6% for public cloud and 10% for ECC. Respondents emphasized compatibility, investment protection, migration effort and freedom of deployment choice. This is directional practitioner evidence, not a representative revenue forecast; sample selection and category definitions limit inference. [DSAG, “Investment Report 2026,” investment priorities and cloud sections](https://impulsant.dsag.de/formate/pressemeldung/dsag-investment-report-2026-companies-are-investing-more-selectively-ai-is-becoming-established-cloud-computing-is-being-put-to-the-test/).
- Reviews of S/4HANA frequently identify implementation complexity, customization and change management. This is consistent with switching-cost mechanics, but self-selected reviews cannot quantify average cost, satisfaction or retention. [G2, SAP S/4HANA Cloud reviews](https://www.g2.com/products/sap-cloud-erp-sap-s-4hana-cloud/reviews), review summaries.
- Glassdoor displayed approximately 4.2/5 overall across roughly 25,000 reviews and 3.7 for senior management. Self-selection makes this unsuitable as a factual measure of workforce quality. SAP’s audited engagement series provides the primary internal trend. [Glassdoor, SAP reviews](https://www.glassdoor.com/Reviews/SAP-Reviews-E10471.htm), ratings summary.

## Competitive-advantage assessment

Only two mechanisms presently meet enough of the benefit-barrier-end-condition test to be classified as potential moats.

### Operational switching costs

**Benefit:** Retained cloud, support and application demand; cross-selling opportunities; reduced propensity to replace SAP at ordinary renewal points.

**Existing barrier:** SAP software is embedded in mission-critical finance, supply-chain, workforce and procurement workflows. Leaving can require data conversion, rebuilding custom code and integrations, user retraining, process redesign and business-interruption risk. Multi-year cloud contracts and the disclosed five-to-seven-year fulfillment-cost life reinforce the installed operational relationship. The European Commission’s intervention also confirms that SAP possessed contractual/commercial leverage in the on-premise support aftermarket.

**End condition:** Successful customer replatforming; standard interfaces that reduce migration cost; AI or integration layers that abstract the underlying ERP; regulation or litigation that forces wider interoperability; or failed S/4HANA/cloud migrations that make replacement preferable.

**Durability:** **Structural** for operational/data/process switching costs because each new core implementation recreates them and they can persist beyond year 10. The support-contract component is less durable: the July 2026 commitments directly weaken it through July 2036.

### SAP Business Network network effects

SAP reports that its Business Network connects commerce across approximately 190 countries, 824 million annual B2B transactions and US$7.4 trillion of annual commerce. These are company marketing metrics and were not audited. [SAP Business Network customer overview](https://www.sap.com/estonia/products/business-network/customer-stories.html), network-statistics panel.

**Benefit:** More connected buyers can attract suppliers and more connected suppliers can make procurement and transaction workflows more useful, supporting transaction/subscription revenue and retention.

**Existing barrier:** Established buyer-supplier connections, catalogues, transaction histories and integrations. Value can rise as relevant counterparties join.

**End condition:** Broad multi-homing, mandated interoperability, buyers moving transactions to rival networks, or a rival attaining comparable density in the customer’s relevant trading community.

**Durability:** **Outcome-dependent**. SAP discloses network volume but not active counterparties, multi-homing, retention, pricing premium or incremental margin; the volume alone is a result, not proof of a durable network barrier.

## Required closing tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 36,800 | 29,703 | 27,116 | **39,387 derived** |
| Net income attributable to owners | 7,161 | 6,360 | 5,481 | **8,040 derived** |
| D&A | 1,311 | 954 | 986 | **1,279 derived** |
| Purchases of intangibles and PP&E | 739 | 521 | 559 | **701 derived** |
| Working-capital investment | 675 | (610) | (130) | **195 derived** |

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Applications, Technology & Services | 32,847 | 30,248 | 13,345 segment profit | 11,253 segment profit |
| Core Services | 3,953 | 3,927 | 432 segment profit | 283 segment profit |
| Unallocated/reconciliation | 0 | 1 rounding | (4,160) derived | (6,871) derived |
| **IFRS total** | **36,800** | **34,176** | **9,617** | **4,665** |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Operational/data/process switching costs | Applications, Technology & Services | Switching costs and lock-in | Retained cloud/support demand and cross-sell opportunity | Installed mission-critical workflows, data, custom code, integrations, retraining and interruption cost; multi-year contracts | Replatforming, standard interoperability, AI abstraction, regulation, or failed migrations | **Structural**, although the support-contract component is eroded by the 2026–36 EU commitments |
| SAP Business Network | Applications, Technology & Services | Network effects | More useful buyer-supplier connectivity, supporting retention and transaction/subscription revenue | Existing connected trading relationships, catalogues, histories and integrations | Multi-homing, interoperability, rival density or transaction migration | **Outcome-dependent** because active-user, multi-homing and pricing evidence is missing |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Installed base, backlog and 86% predictable revenue | Result mistaken for cause; switching costs are the possible cause | Baseline visibility and outcome evidence |
| High software/support gross margin and scale | Result mistaken for cause; rivals also possess large scale and high margins | Operating assumptions and competitive pressure |
| Integrated suite, Business Data Cloud and AI capabilities | Product merit unless a barrier prevents imitation or substitution | Outcome probability and product execution |
| Generic patents, copyrights and trade secrets | No specific issued right, protected economics, expiry or rival exclusion was disclosed | Legal risk; nowhere as a terminal moat without better evidence |
| Regulatory certifications and cloud compliance | Rivals can obtain them; no exclusive licence or reimbursement position | Cost and execution risk |
| SAP brand and trust | No measured price premium or protected preference; NPS was 9 and below target | Customer retention evidence, not terminal return |
| Partner ecosystem and hyperscaler relationships | Major rivals can obtain the same partners and infrastructure | Distribution execution and supplier risk |
| Management, talent, culture and R&D spending | Capability claim without a demonstrated rival-unmatched result | Execution probability |
| Cash, equity investments and A1/A+ ratings | Cushion/funding; no demonstrated cost unavailable to peers | Balance-sheet value and funding risk |
| Cloud/AI market growth and unmet demand | Market opportunity attracts entry | Outcome probability |
| Acquisitions and first-mover position | Head start unless converted into switching costs or network density | Capital-allocation and integration risk |
| Business Network transaction volume by itself | Result mistaken for cause; the two-sided connection mechanism is the proposed moat | Evidence supporting or refuting network effects |
| Recurring revenue | Cushion and contract structure; recurrence alone does not prevent switching | Cash-flow stability |
| Broad product diversification | Cushion; does not block competitors in any individual category | Risk and resilience |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What are the economics and timing of ECC/S/4HANA cloud migrations? | Cloud mix and backlog are rising, but DSAG respondents still report meaningful on-premise investment; SAP does not disclose migration cohorts or churn. [SAP 2025 20-F, Note A.1](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [DSAG 2026 survey](https://impulsant.dsag.de/formate/pressemeldung/dsag-investment-report-2026-companies-are-investing-more-selectively-ai-is-becoming-established-cloud-computing-is-being-put-to-the-test/) | Cohort-level migration rates, renewal/churn, cloud ACV, implementation cost and post-migration contribution margin |
| How much operational switching cost survives the EU support remedies and data-access challenges? | The Commission required global support-policy changes for ten years; Celonis litigation attacks data-access restrictions. [EC commitments](https://competition-policy.ec.europa.eu/about/news/commission-accepts-binding-commitments-sap-address-competition-concerns-about-services-its-popular-2026-07-09_en); [H1 2026, pp. 41–42](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm) | Support cancellation/splitting rates, third-party-support adoption, competitor wins and final Celonis/FCO outcomes |
| What are mature-cloud unit economics? | Cloud gross profit was €0.739 per €1 revenue versus €0.886 for licence/support; hosting concentration and cohort economics are not disclosed. [2025 20-F, Note C.2](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) | Gross margin by offering and cohort, renewal rates, compute cost per workload, hyperscaler concentration and capacity commitments |
| Does AI add paid usage or commoditize the application layer? | SAP is integrating AI across the suite, but paid attach, incremental compute cost and independently verified customer returns are not disclosed. | Paid AI attach/usage, incremental gross profit, customer ROI and evidence of application displacement |
| Have acquisitions earned their cost of capital? | Acquisition cash is recurrent; goodwill reached €31.216 billion and Reltio/Dremio initially contributed an operating loss. [Q3 2026, pp. 18–21](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf) | Acquisition-cohort revenue, cash contribution, retention, impairment and returns against purchase price |
| What is the realizable value of SAP’s unlisted equity portfolio? | €6.324 billion was Level 3 at 2025 year-end and an auditor critical audit matter. [2025 20-F, Note D.6 and auditor report](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) | Exits, secondary transactions, updated financing rounds or security-level valuation disclosure |
| What is the exact valuation-date diluted share count? | Buybacks are disclosed through November 6, but award reissuances after June and purchases after November 6 were not yet reported. | A valuation-date treasury-share ledger or the next issued/outstanding-share filing |
| Is there hidden customer or hyperscaler concentration? | SAP calls customers diversified but gives no top-customer or top-supplier shares. | Top-one/top-ten customer revenue and spend by infrastructure provider |
| What is the remaining legal/tax exposure? | Celonis claims and €1.187 billion of uncertain-tax contingent liabilities remain incompletely quantified. | Final court/regulator decisions, settlements and tax-audit resolutions |
| Is Business Network density a genuine network effect? | SAP reports large transaction volume, but not active buyer/supplier counts, multi-homing, retention, price premium or incremental margin. [SAP Business Network statistics](https://www.sap.com/estonia/products/business-network/customer-stories.html) | Audited active counterparties, same-side and cross-side retention, multi-homing rates, take rate and pricing evidence |