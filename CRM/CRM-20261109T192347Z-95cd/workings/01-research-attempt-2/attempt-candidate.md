# Salesforce, Inc. (NYSE: CRM) — Research stage

## Scope and evidence standard

This stage establishes the security, historical and trailing financial baseline, business economics, industry position, governance, legal exposure and competitive advantages. It deliberately does not assign valuation outcomes, probabilities or forecast assumptions. No market quote, analyst target, consensus estimate or reverse DCF was used.

All dollar figures are USD millions unless stated otherwise. “Fact” means directly reported; “derived” means arithmetic from reported figures; “judgment” means an analytical classification or estimate.

### Primary filing set reviewed

All sources were retrieved November 9, 2026, between 13:35 and 13:45 CST.

- **F26:** Salesforce, Inc., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), fiscal year ended January 31, 2026; particularly Business, pp. 7–16; MD&A, pp. 42–48; financial statements, pp. 57–61; Notes 3, 7–10 and 14.
- **Q27:** Salesforce, Inc., [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), six months ended July 31, 2026; cover, pp. 1–7; Notes 3 and 6–12, pp. 18–30; MD&A, pp. 37–45; Legal Proceedings and Risk Factors, pp. 46–62.
- **F25:** Salesforce, Inc., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852425000006/crm-20250131.htm), fiscal year ended January 31, 2025; Financial Statements and Supplementary Data and Notes 2–3.
- **F24:** Salesforce, Inc., [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm), fiscal year ended January 31, 2024; financial statements, pp. 59–63; Notes 2–3 and 10.
- **F23:** Salesforce, Inc., [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852423000011/crm-20230131.htm), fiscal year ended January 31, 2023; financial statements beginning p. 59 and restructuring and investment notes.
- **F22:** salesforce.com, inc., [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852422000013/crm-20220131.htm), fiscal year ended January 31, 2022; financial statements, pp. 60–64; Investments and Business Combinations notes.
- **Proxy:** Salesforce, Inc., [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000085/crm-20260416.htm), ownership, corporate governance, related-party transactions and Compensation Discussion and Analysis.
- **Guidance:** Salesforce, Inc., [Q2 FY2027 earnings exhibit](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm), Guidance and Additional Metrics sections.
- **Investor Day:** Salesforce, Inc., [September 2026 Investor Day exhibit](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm), capital allocation and FY2030 framework slides.
- **Subsequent acquisitions:** Salesforce’s [Fin completion announcement](https://www.salesforce.com/au/news/press-releases/2026/09/10/salesforce-completes-acquisition-of-fin/), September 10, 2026; [Braze transaction exhibit](https://www.sec.gov/Archives/edgar/data/1108524/000119312526425881/d516983dex991.htm), October 20, 2026; and Salesforce’s [M&A announcement archive](https://www.salesforce.com/news/topics/mergers-and-acquisitions/page/2/).

The reproducible decimal-arithmetic calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261109T192347Z-95cd/workings/01-research-baseline.ps1). Its arithmetic smoke test and full run passed.

## Valuation date and security

- **Valuation date:** November 9, 2026, read from the shell at 13:45:18 CST.
- **Legal issuer:** Salesforce, Inc., a Delaware corporation.
- **Security:** Common Stock, par value $0.001 per share.
- **Ticker and exchange:** CRM, New York Stock Exchange.
- **Class:** Salesforce has one outstanding common class, one vote per share. It also has authorized but unissued preferred stock; no preferred shares were outstanding at January 31, 2026. Therefore the eventual per-share valuation belongs to this NYSE-traded common class. **Fact.** [Q27, cover; F26, Note 9; Proxy, Voting Securities.]

## Findings that matter most

1. Salesforce is now a mature, one-segment enterprise software platform with high subscription gross margins and meaningful current switching costs, but not an exclusive technology position. Low point-product entry barriers, suite competition and AI interfaces attack the very workflow and user-seat mechanisms that historically reinforced its position. **Fact plus judgment.**

2. Five-year GAAP operating margin rose from 2.1% to 20.1%, while revenue rose from $26.5 billion to $41.5 billion. This improvement is real, but part of the earnings history remains burdened by recurring restructuring and acquisition amortization; SBC remains about 8%–10% of revenue. **Derived from F22–F26.**

3. TTM net income of $9.662 billion is not a normalized starting point. It contains $4.245 billion of pre-tax strategic-investment gains, predominantly a private-company Anthropic mark, and $720 million of restructuring expense. **Derived from F26 and Q27.**

4. Capital structure changed sharply: the company issued $25 billion of notes to finance an accelerated share repurchase, taking debt principal to $39.5 billion. The transaction reduces shares but does not improve enterprise owner cash generation and creates materially higher interest expense. **Fact.** [Q27, Notes 8–9 and cash-flow statement.]

5. Reported cash does not equal distributable excess cash. The known post-quarter Contentful and Fin cash acquisitions consume nearly all reported-date excess under a $6 billion operating-cash judgment, and announced Braze plus several smaller acquisitions create additional claims. **Derived plus judgment.**

6. The strongest evidenced moat is customer switching cost from configured workflows, data models, integrations, retraining and implementation expense. The AppExchange/partner/trained-administrator ecosystem adds distribution strength, but the record does not establish an exclusive network effect, protected IP moat or unmatchable cost advantage. **Judgment grounded in F26 and Q27.**

## Financial baseline

### TTM reconstruction and recheck

TTM is FY2026 plus the six months ended July 31, 2026, less the six months ended July 31, 2025.

| Line | Calculation | TTM | Classification |
|---|---:|---:|---|
| Revenue | 41,525 + 22,478 − 20,065 | **43,938** | Derived |
| Net income attributable to common | 7,457 + 5,633 − 3,428 | **9,662** | Derived |
| Operating income | 8,331 + 4,678 − 4,274 | **8,735** | Derived |
| D&A | 3,631 + 1,951 − 1,660 | **3,922** | Derived |
| Capex | 594 + 316 − 314 | **596** | Derived |
| SBC expense | 3,509 + 1,763 − 1,607 | **3,665** | Derived |
| Contract-cost amortization | 2,197 + 1,173 − 1,089 | **2,281** | Derived |
| Restructuring expense | 586 + 174 − 40 | **720** | Derived |
| Strategic-investment gain | 1,017 + 3,171 − (57 loss) | **4,245 gain** | Derived |

Sources: F26 consolidated statements of operations and cash flows, pp. 57–61; Q27 condensed statements of operations and cash flows, pp. 3–7.

The TTM gross margin was 77.3%, GAAP operating margin 19.9%, net margin 22.0%, D&A/revenue 8.9%, capex/revenue 1.4% and SBC/revenue 8.3%. Net margin exceeds operating margin because strategic-investment gains more than offset interest and tax. **Derived.**

### Working capital and other reinvestment

Core working-capital cash effect is the cash-flow-statement sum of accounts receivable, prepaids/other assets, accounts payable/accruals, lease liabilities and unearned revenue. A positive cash effect is shown below as negative investment.

| Period | Core WC cash effect | Core WC investment | Contract-acquisition-cost reinvestment | Combined investment |
|---|---:|---:|---:|---:|
| FY2026 | 2,030 source | (2,030) | 2,811 | 781 |
| Current six months | 1,678 source | (1,678) | 1,057 | (621) |
| Prior-year six months | 146 source | (146) | 771 | 625 |
| TTM | **3,562 source** | **(3,562)** | **3,097** | **(465)** |

All values are **derived** from the filed cash-flow statements. The large TTM source reflects annual-billing and renewal timing; it is not evidence that perpetual growth requires negative working capital investment.

Salesforce capitalizes incremental contract-acquisition costs. New-contract costs are generally amortized over four years and renewal costs over two years. This is an economically important reinvestment cost separate from conventional receivables/payables working capital. [F26, Note 1, “Costs Capitalized to Obtain Revenue Contracts”; Q27, cash-flow statement.]

### Raw owner cash flow bridge

Following the required owner-cash-flow definition:

| Component | TTM |
|---|---:|
| Net income attributable to common | 9,662 |
| Plus D&A | 3,922 |
| Less capex | (596) |
| Less core working-capital investment | **+3,562**, because investment was negative |
| Less contract-acquisition-cost reinvestment | (3,097) |
| Owner cash flow before borrowing | **13,453** |
| Plus net borrowing | 30,842 |
| Raw owner cash flow including borrowing | **44,295** |

This is a **derived, unnormalized bridge**, not sustainable cash generation. It retains SBC as an expense, as required. It also retains after-tax strategic gains inside net income and the debt proceeds used for the ASR. Normalization belongs in the model stage.

Net borrowing is $6.0 billion of FY2026 Informatica financing plus $24.842 billion net March 2026 note proceeds and no cash debt repayments in the relevant periods. The replacement of Informatica facilities with a $6 billion term loan was non-cash and is not counted twice. [F26, cash-flow statement, p. 61; Q27, cash-flow statement and Note 8.]

### Five-year history

| Fiscal year | Revenue | Gross margin | GAAP op. margin | Net margin | D&A/revenue | Capex/revenue | Core WC investment/revenue | Contract-cost reinvestment/revenue | Combined reinvestment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 26,492 | 73.48% | 2.07% | 5.45% | 12.45% | 2.71% | (2.36%) | 8.62% | 6.26% | 10.49% |
| 2023 | 31,352 | 73.34% | 3.29% | 0.66% | 12.08% | 2.55% | (0.88%) | 7.48% | 6.60% | 10.46% |
| 2024 | 34,857 | 75.50% | 14.38% | 11.87% | 11.36% | 2.11% | 2.81% | 5.37% | 8.18% | 8.00% |
| 2025 | 37,895 | 77.19% | 19.01% | 16.35% | 9.18% | 1.74% | (0.37%) | 5.60% | 5.23% | 8.40% |
| 2026 | 41,525 | 77.68% | 20.06% | 17.96% | 8.74% | 1.43% | (4.89%) | 6.77% | 1.88% | 8.45% |

Sources: F22–F26 consolidated statements of operations and cash flows. Figures and ratios are **derived**. The expanding gross and operating margins and falling capex intensity are demonstrated, but FY2026 working-capital release should not be extrapolated without renewal-season analysis.

### One-offs and normalization ledger

| Period | Restructuring line | Strategic-investment line: public mark | Private-company upward marks | Private impairments | Realized gains | Net strategic gain/(loss) | Other identified item |
|---|---:|---:|---:|---:|---:|---:|---|
| FY2022 | 0 | (241) | 1,210 | (51) | 293 | **1,211 gain** | None separately disclosed |
| FY2023 | 828 | 1 | 180 | (491) | 71 | **(239) loss** | Restructuring principally workforce/real estate |
| FY2024 | 988 | 29 | 119 | (466) | 41 | **(277) loss** | Restructuring included $541 workforce and $447 office exits |
| FY2025 | 461 | (16) | 358 | (582) | 119 | **(121) loss** | Includes approximately $40 remeasurement gain on the pre-existing Own interest |
| FY2026 | 586 | (4) | 1,470 | (496) | 47 | **1,017 gain** | Workforce, data-center and office actions |
| TTM | **720** | **(2)** | **4,632** | **(767)** | **382** | **4,245 gain** | H1 FY2027 includes a $3.0 billion Anthropic upward mark |

Sources: F24, Note 3 and Note 10; F26, Notes 3, 7 and 10; Q27, Note 3, “Gains (Losses) on Strategic Investments, Net.” TTM figures are **derived**.

The filing does not separately quantify every right-of-use-asset impairment embedded in D&A or restructuring, so those amounts cannot safely be removed twice. No probable litigation settlement or loss accrual with a disclosed amount was identified. Management said current legal matters were not expected to have a material adverse effect on the financial statements, while warning that a particular period could still be materially affected. [Q27, Note 12, pp. 27–30.]

### Current company guidance

As of the August 26, 2026 earnings release:

| FY2027 measure | Company guidance | Important composition |
|---|---:|---|
| Revenue | $46.1–$46.4 billion | 11%–12% growth; slightly more than 3 points from Informatica |
| Subscription/support growth | Slightly above 12% | Slightly more than 3 points from Informatica |
| GAAP operating margin | 20.1% | Company estimate |
| Non-GAAP operating margin | 34.3% | Adds back 4.4% purchased-intangible amortization, 9.0% SBC and 0.8% restructuring/acquisition costs |
| Operating cash-flow growth | Approximately 4%–5% | Company estimate |
| Capex | Approximately 1.5% of revenue | Company estimate |
| Q3 cRPO growth | Approximately 14% | Excluded then-pending Contentful and Fin |

The $200 million revenue-guidance increase comprised $100 million organic growth, $200 million for Contentful and Fin and a $100 million currency headwind. **Fact, company guidance rather than an achieved result.** [Guidance, lines 41–121.]

The Investor Day FY2030 target was at least $63 billion revenue and a “profitable growth framework” of 50, including Informatica and M&A announced through September. It is a management target, not a baseline fact or forecast assumption. [Investor Day, FY2030 framework slides.]

## Balance sheet, excess assets and shares

### Cash, investments and operating minimum

At July 31, 2026:

| Item | Amount | Treatment |
|---|---:|---|
| Cash and cash equivalents | 8,310 | Operating/non-operating split required |
| Marketable securities | 3,093 | Included with cash for liquidity |
| Cash plus marketable securities | **11,403** | Fact |
| Strategic investments | **11,324** | Separately valued non-operating assets; not cash |
| Of which Anthropic | Approximately 5,100 | Illiquid private position |
| Goodwill | 59,250 | Acquired-business capital, not an excess asset |
| Debt principal | 39,500 | Deduct once |
| Debt carrying value | 39,288 | Accounting balance |

Source: Q27 balance sheet and Notes 3, 7 and 8.

A **$6.0 billion minimum operating balance is a judgment**. It is below every fiscal year-end cash-plus-marketable-securities balance since FY2022—$10.537 billion, $12.508 billion, $14.194 billion, $14.032 billion and $9.565 billion—and is reasonable relative to more than $43 billion TTM revenue, seasonal collections, payroll, interest and acquisition commitments. That produces $5.403 billion of reported-date excess cash.

However:

- Contentful’s $1.5 billion transaction completed September 1, and Fin’s $3.6 billion transaction completed September 10. Deducting only those known amounts leaves approximately **$303 million**, a **derived upper bound** before post-quarter cash generation or other deal payments.
- Salesforce agreed to acquire Braze for approximately $5.66 billion enterprise value in cash, with closing expected in FY2028. [Salesforce, [Braze transaction exhibit](https://www.sec.gov/Archives/edgar/data/1108524/000119312526425881/d516983dex991.htm), transaction terms; retrieved November 9, 2026, 13:45 CST.]
- Listen Labs, Loops, Rune Technologies and Cresta were also announced after quarter-end; public announcements did not disclose consideration. Their cash impact therefore cannot be quantified.

Consequently, the reported-date $5.403 billion should not be treated as freely distributable without a post-acquisition balance sheet. No separately quantified restricted or trapped cash balance was found; absence of disclosure is not proof that all cash can be moved tax-free.

The $11.324 billion strategic portfolio comprised investments in more than 450 companies; $11.169 billion used the measurement alternative for private securities. The five largest private holdings represented $7.0 billion. Realization normally requires an IPO, sale or other liquidity event, and security preferences may differ from common-equity value. It should be valued separately with a liquidity and tax analysis. [Q27, Note 3 and MD&A “Strategic Investments,” pp. 44–45.]

### Debt and maturity schedule

| Calendar maturity | Principal | Instruments |
|---|---:|---|
| 2028 | 6,000 | $3,500 at 4.50%; $1,500 at 3.70%; $1,000 at 1.50% |
| 2029 | 4,250 | 4.65% notes |
| 2031 | 11,250 | $6,000 floating term loan, 4.24% period rate; $1,500 at 1.95%; $3,750 at 4.90% |
| 2033 | 2,750 | 5.20% notes |
| 2036 | 4,500 | 5.55% notes |
| 2041 | 1,250 | 2.70% notes |
| 2046 | 1,500 | 6.40% notes |
| 2051 | 2,000 | 2.90% notes |
| 2056 | 3,750 | 6.55% notes |
| 2061 | 1,250 | 3.05% notes |
| 2066 | 1,000 | 6.70% notes |
| **Total** | **39,500** | No current debt at July 31, 2026 |

The $25 billion March 2026 issue funded the ASR rather than productive investment. The $6 billion term loan refinanced acquisition borrowing. Interest expense was already $790 million in H1 FY2027 versus $135 million in the prior-year period. **Fact.** [Q27, Note 8, pp. 23–26; operations statement.]

### Shares

The **best-supported valuation-date diluted count is 789.6 million shares, a derived estimate**:

- 823 million common shares outstanding on August 20, 2026, from the Q27 cover page.
- Plus the one-million-share difference between Q2 basic and diluted weighted-average shares.
- Less an estimated 34.4 million final ASR shares: $25 billion divided by the company’s August 31 Investor Day expected average ASR price of $182 equals 137.4 million total shares, less 103 million initially delivered.

The company expected final settlement in October but had not published an actual settlement count by the valuation date. This is therefore superior to ignoring the expected settlement but remains an estimate that must be replaced by the next filing. The reported unvested-award pool—39 million restricted shares, of which 33 million were expected to vest, and seven million options—should not simply be added again because accounting dilution and future vesting/forfeiture must be modeled consistently. [Q27, cover and Note 9; Guidance, share-count footnotes; Investor Day capital-allocation slide.]

Using the stated denominator, reported-date excess cash is $6.84 per share, strategic investments are $14.34 per share and debt principal is $50.02 per share. These are **derived**, not valuations of the assets or debt.

## Company investigation

### Business model and operating drivers

Salesforce reports one segment. It sells cloud software that stores and coordinates customer data and workflows across:

- Sales;
- Service;
- Platform, Slack and other applications;
- Marketing and Commerce;
- Integration and Analytics, including MuleSoft and Tableau;
- Data 360, Informatica and related data management; and
- Agentforce and other AI agents.

FY2026 subscription and support revenue was $39.388 billion, or 94.8% of total revenue. Professional services and other revenue was $2.137 billion. Salesforce primarily sells directly, supplemented by systems integrators, consulting partners and referral partners. It pays certain referral fees against first-year subscription revenue. [F26, Business and MD&A “Sources of Revenues.”]

Most subscription arrangements are noncancelable and nonrefundable. Revenue is generally recognized ratably; contract terms are typically 12–36 months, often billed annually. Term licenses are recognized differently and represented about 6% of subscription revenue. As a result, reported revenue reacts to bookings and attrition with a delay. [F26, Revenue Recognition; Q27, Risk Factors, p. 61.]

Agentforce now mixes per-user licensing, Flex Credits and per-conversation pricing. The company’s [Agentforce pricing page](https://www.salesforce.com/agentforce/pricing/) describes those alternatives, while its April 2026 rate card assigns credit multipliers by action type. **Fact; retrieved November 9, 2026, 13:42 CST.** This moves part of the revenue driver from seats toward actions, conversations and consumed compute.

The few owner-cash-flow drivers are:

1. new and expansion annual order value;
2. attrition and renewal pricing;
3. seat versus usage/consumption volumes;
4. subscription delivery and AI inference costs;
5. sales efficiency and capitalized commissions;
6. SBC and acquisition-related amortization;
7. acquisition spending and debt interest; and
8. annual-billing working-capital timing.

### Product and revenue mix

FY2026 subscription/support revenue by offering was:

| Offering | Revenue | Share of subscription revenue | Growth |
|---|---:|---:|---:|
| Sales | 9,028 | 23% | 8% |
| Service | 9,818 | 25% | 8% |
| Platform, Slack and other | 8,882 | 22% | 23% |
| Marketing and Commerce | 5,428 | 14% | 3% |
| Integration and Analytics | 6,232 | 16% | 8% |
| Total | 39,388 | 100% | 10% |

In H1 FY2027, the new reporting presentation showed Agentforce Apps revenue of $14.102 billion, up 8%, and Data 360/Headless/Other revenue of $7.299 billion, up 22%. Informatica contributed $900 million to the six-month period and $456 million to Q2. Headline growth therefore cannot be treated as organic. [F26, MD&A subscription revenue table; Q27, revenue disaggregation.]

The company reported Agentforce and Data 360 ARR near $3.9 billion and Agentforce ARR above $1.5 billion, but changed the Agentforce definition in Q2 to include other AI offerings, Slackbot and Headless 360. These company-defined metrics are useful evidence of commercial activity but not a consistent, audited organic-growth series. [Guidance, Company Highlights.]

### Customers, contracts and bargaining power

- No customer represented more than 10% of revenue or accounts receivable. **Fact.**
- Customer size ranges from very small subscriptions to deployments with hundreds of thousands of users. **Fact.**
- The reported attrition rate was about 8%, measured by lost annualized order value; it excludes Slack self-service, Informatica and current-year acquisitions. It is neither logo churn nor a full net-retention measure. **Fact.**
- July 2026 RPO was $66.3 billion: $33.5 billion current and $32.8 billion noncurrent. Most noncurrent RPO is expected to be recognized over 13–36 months. The decline from January’s $72.4 billion reflects normal renewal seasonality as well as business activity. **Fact.**
- Large enterprises have procurement leverage and long sales cycles. Salesforce itself identifies price pressure, costly implementation and configuration challenges in large-enterprise selling. **Fact.**

The absence of concentration limits single-customer risk, but it does not prove pricing power. The best current evidence of retained demand is 8% attrition plus RPO; neither discloses renewal price realization or expansion by cohort.

### Suppliers and partners

Salesforce relies on third-party cloud platforms, data centers, hardware, licensed software, energy, data and large-language models. The filing does not name or quantify supplier concentration. It states that loss, restriction or repricing of third-party models or infrastructure could increase expense or interrupt products. [Q27, Risk Factors, pp. 50 and 57.]

The partner side is substantial: systems integrators implement Salesforce, and thousands of third-party applications and integrations are offered through AppExchange. Salesforce also refers to tens of millions of Trailblazer community members. Partners may multi-home, however, and open standards reduce exclusivity. The ecosystem strengthens distribution and switching cost but does not eliminate partner bargaining power.

### Unit economics

| Measure | FY2026 | TTM | Interpretation |
|---|---:|---:|---|
| Subscription gross margin | 82.75% | 82.03% | Strong software delivery economics, with recent pressure from acquired products and AI/infrastructure costs |
| Professional-services gross margin | (15.77%) | (16.20%) | Services support adoption rather than stand-alone profit |
| Reported attrition | Approximately 8% | Approximately 8% latest | Roughly 92% retained annual order value before expansion, subject to exclusions |
| Contract-cost cash reinvestment | 2,811 | 3,097 | Material acquisition/renewal cost |
| Contract-cost amortization | 2,197 | 2,281 | Cash investment currently exceeds amortization |
| Rough TTM NOPAT/end-capital return | — | 10.26% | Derived screening measure, not normalized ROIC |

The rough return uses TTM operating income taxed at the 22.16% TTM effective rate, divided by period-end debt plus equity less cash/marketable securities. It is distorted by the debt-funded repurchase, acquisition timing, $59.25 billion of goodwill and use of a period-end rather than average denominator.

Salesforce does not disclose a consistent paying-customer count, CAC, average contract value, expansion rate or cohort gross retention. Therefore credible per-customer LTV/CAC cannot be established. That missing disclosure matters because AI consumption pricing may change both revenue per deployment and inference cost.

### Industry structure and competitors

The CRM applications market is fragmented. Salesforce’s reproduction of IDC’s April 2026 tracker puts its 2025 worldwide revenue share at 20.0%. A secondary reproduction reports Oracle 4.1%, Microsoft 4.0%, Adobe 3.4%, SAP 3.1% and all others 65.4%. The full IDC dataset is paywalled, so only Salesforce’s 20.0% claim was independently visible on a company source; competitor shares remain **outside-source figures, not independently verified primary facts**. [Salesforce, “Salesforce Ranked #1 CRM Provider for 13th Consecutive Year,” market-share section](https://www.salesforce.com/news/stories/idc-crm-market-share-ranking-2026/); [CRM Switch, “CRM Market Share,” table lines 53–62](https://crmswitch.com/crm-industry/crm-market-share/); retrieved November 9, 2026, 13:44 CST.]

| Rival | Primary-source scale/economics | Competitive position |
|---|---|---|
| Microsoft | Dynamics products/cloud revenue $9.006 billion in FY2026, up 15%; Microsoft Cloud revenue $214.4 billion | Bundles Dynamics with Microsoft 365, Teams, Azure and Power Platform; Dynamics figure includes ERP, so it is not pure CRM. [Microsoft, FY2026 annual report, revenue table pp. 76–77](https://www.sec.gov/Archives/edgar/data/789019/000119312526427876/d62902dars.pdf) |
| Oracle | FY2026 total revenue $67.357 billion; Fusion suite joins ERP, HCM and CX on a common model | Can bundle front- and back-office data and applications. [Oracle, FY2026 Form 10-K, Business and revenue tables](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm) |
| Adobe | FY2025 Digital Experience revenue $5.86 billion, up 9% | Strong in marketing, content, analytics and commerce. [Adobe, FY2025 Form 10-K, Digital Experience section](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) |
| SAP | 2025 cloud revenue €21.023 billion, with broad ERP and business-suite control | Can attach customer experience to operational and ERP data. [SAP, 2025 Form 20-F, operating-results section](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) |
| HubSpot | 2025 revenue $3.1 billion, net income $45.9 million and 288,706 customers | Lower-complexity, mid-market platform; meaningful substitution threat below the largest enterprises. [HubSpot, 2025 Form 10-K, Business section](https://www.sec.gov/Archives/edgar/data/1404655/000119312526046646/hubs-20251231.htm) |
| ServiceNow | Q4 2025 subscription revenue $3.466 billion, up 21%; cRPO $12.85 billion, up 25% | Adjacent workflow platform moving into customer-facing processes and AI orchestration. [ServiceNow, FY2025 results exhibit](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000005/erq4fy25.htm) |
| AI-native and open-source entrants | Financial scale generally unavailable | Lower entry cost for agents and interfaces; strongest threat if they can sit above or extract data from the Salesforce system of record. |

The market simultaneously has low point-product entry barriers and high migration friction at complex enterprises. Suite rivals can subsidize CRM through broader cloud relationships; small vendors compete on simplicity and price; AI-native products may substitute for user interfaces without initially replacing the underlying database.

### Outside evidence and contrary leads

These items identify questions; they do not determine forecast assumptions.

- Capterra reviewers cite high licensing, add-on, implementation and storage costs and a need for specialist training or consultants. This is consistent with Salesforce’s own disclosure of costly enterprise implementations, but review samples cannot establish the prevalence or financial magnitude. [Capterra, “Salesforce Sales Cloud Software Pricing, Alternatives & More 2026,” review summary](https://www.capterra.com/p/61368/Salesforce/); retrieved November 9, 2026, 13:42 CST.]
- A Salesforce administrator described unexpectedly overlapping Agentforce/Data 360 credit consumption and paused further purchases. Official Salesforce material verifies consumption-based pricing, but not that this experience is typical. [Reddit r/salesforce, “PSA: Be Careful With Your Agentforce and Salesforce Credits”](https://www.reddit.com/r/salesforce/comments/1vsx4jj/psa_be_careful_with_your_agentforce_and/); retrieved November 9, 2026, 13:42 CST.]
- Public practitioner discussions contain both successful narrow deployments and skepticism about autonomous administration on messy customer data. This supports treating adoption quality and credit predictability as open questions rather than facts about the entire base.
- Glassdoor showed a 4.0/5 rating, 78% recommendation rate and 3.5/5 senior-management rating across 23,280 reviews. This does not support a broad employee-culture crisis, although layoff/job-security comments remain a retention lead. [Glassdoor, “Salesforce Reviews,” ratings summary](https://www.glassdoor.com/Reviews/Salesforce-Reviews-E11159.htm); retrieved November 9, 2026, 13:42 CST.]
- Trade press highlights a possible contradiction: AI agents can add consumption revenue while reducing customers’ human seats. Salesforce’s own support-headcount reductions demonstrate internal labor substitution, but do not establish net seat contraction across customers. This is a judgment requiring renewal and consumption cohorts to settle.

### Management and capital allocation

Marc Benioff is chair, CEO and co-founder and has served as CEO since 2001. Robin Washington became President and Chief Operating and Financial Officer in March 2025. Srini Tallapragada stepped down as President and Chief Engineering and Customer Success Officer effective August 6, 2026 and became an adviser through August 2027. [F26, Executive Officers; Salesforce, [August 5, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000160/crm-20260805.htm), Item 5.02; retrieved November 9, 2026, 13:40 CST.]

The record is mixed:

- **Positive demonstrated result:** FY2022–FY2026 revenue CAGR was 11.9%; GAAP operating margin expanded by 18 percentage points; subscription gross margin rose; capex intensity fell.
- **Unresolved acquisition result:** goodwill rose to $59.250 billion by July 2026. Informatica’s $9.636 billion consideration generated $399 million revenue for its partial FY2026 ownership period and $900 million in H1 FY2027, but Salesforce does not disclose acquired-business profit or return. Slack, Tableau, MuleSoft and newer acquisitions are not separately reported, so standalone acquisition returns cannot be reproduced.
- **Recent spending:** cash paid for business combinations was $9.268 billion in FY2026 and $1.504 billion in H1 FY2027. Known post-quarter Contentful and Fin consideration was another $5.1 billion, while Braze adds a $5.66 billion announced commitment.
- **Repurchases:** FY2024–FY2026 repurchases totaled $28.108 billion. H1 FY2027 repurchases were another $27.332 billion, dominated by the debt-funded ASR.
- **Dividends:** $1.537 billion in FY2025, $1.587 billion in FY2026 and $729 million in H1 FY2027.
- **SBC:** $3.665 billion TTM remains an owner expense and partly offsets the economic benefit of repurchases.

CEO FY2026 total compensation was approximately $49.4 million, with reported pay ratio 296:1. Benioff’s equity incentives were entirely performance-based and used ARR, revenue, margin and relative TSR measures. This aligns pay with scale and profitability but also raises a measurement risk because ARR definitions and non-GAAP margins can exclude economically recurring costs. [Proxy, Compensation Discussion and Analysis and Pay Ratio.]

### Governance and ownership

- One common class, one vote per share. No dual-class founder control. **Fact.**
- At the proxy record date, Vanguard owned 10.2%, BlackRock 8.9%, State Street 6.0%, Benioff 2.8%, and all directors/executive officers together 3.5%. **Fact.**
- Benioff combines chair and CEO. Approximately 77% of director nominees were independent, with an independent lead director. **Fact.**
- Related-party transactions included approximately $450,000 paid to TIME, $1.112 million reimbursed for Benioff’s personal-aircraft use, certain family employment and Foundation contributions subject to review. These were disclosed and reviewed but create continuing related-party oversight requirements. **Fact.**
- Ernst & Young issued unqualified opinions on the FY2026 financial statements and internal control. Management reported effective disclosure controls at July 31, 2026 and no material ICFR change during Q2. No auditor resignation, adverse opinion or disclosed material weakness was identified. [F26, Report of Independent Registered Public Accounting Firm; Q27, Item 4.]

### Litigation and regulation

**Slack litigation.** The federal direct-listing securities case concluded in defendants’ favor after the Supreme Court remand and denial of further review, but a consolidated California state action still sought unspecified damages. [Q27, Note 12, “Slack Litigation.”]

**Backpage litigation.** Salesforce faces numerous federal and state sex-trafficking actions alleging that its CRM services facilitated a former customer’s activities. Six Illinois actions alone include 244 plaintiffs, with additional cases in Texas, California, Washington and Florida. Several matters are stayed pending criminal proceedings; others remain at motion or discovery stages. Damages are unspecified. Management does not expect current matters collectively to materially affect the financial statements, but the plaintiff count, unsettled Section 230 questions and reputational exposure make the matter material to monitor. [Q27, Note 12, “Backpage Litigation,” pp. 28–30.]

**Cybersecurity.** Salesforce said it had not identified an incident involving its own systems with a material financial impact as of July 31, 2026. It nevertheless acknowledged prior attacks, third-party and customer-authorized access risk, required breach notifications and limited control over customers and vendors. [Q27, Risk Factors, pp. 48–50.]

**AI, privacy and data regulation.**

- EU AI Act transparency and enforcement provisions became applicable in August 2026; high-risk Annex III provisions are scheduled for December 2, 2027, and product-embedded high-risk rules for August 2, 2028. Applicable fines can reach €15 million or 3% of worldwide turnover for relevant violations. [European Commission, “AI Act—Application Timeline” and enforcement sections](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai); retrieved November 9, 2026, 13:43 CST.
- California’s CCPA cybersecurity, risk-assessment and automated-decision regulations became effective January 1, 2026; ADMT obligations for significant decisions begin January 1, 2027. [California Privacy Protection Agency, “CCPA Updates, Cybersecurity Audits, Risk Assessments and ADMT”](https://cppa.ca.gov/regulations/ccpa_updates.html); retrieved November 9, 2026, 13:43 CST.]
- GDPR, state privacy laws, cross-border transfer restrictions, sector regulation, government-procurement rules and export controls also apply. Salesforce may be both controller and processor depending on the activity.

These rules can increase documentation, testing, human-oversight and data-residency costs; restrict features; or delay deployment. They do not currently give Salesforce an exclusive regulatory license.

## Required concluding tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 41,525 | 22,478 | 20,065 | **43,938** |
| Net income attributable to common | 7,457 | 5,633 | 3,428 | **9,662** |
| Operating income | 8,331 | 4,678 | 4,274 | **8,735** |
| D&A | 3,631 | 1,951 | 1,660 | **3,922** |
| Capex | 594 | 316 | 314 | **596** |
| Core working-capital investment; negative means cash source | (2,030) | (1,678) | (146) | **(3,562)** |
| Other reinvestment: contract-acquisition costs | 2,811 | 1,057 | 771 | **3,097** |
| SBC expense; retained in net income | 3,509 | 1,763 | 1,607 | **3,665** |
| Restructuring expense | 586 | 174 | 40 | **720** |
| Strategic-investment gain/(loss) | 1,017 | 3,171 | (57) | **4,245 gain** |
| Net borrowing | 6,000 | 24,842 | 0 | **30,842** |
| Raw owner cash flow before net borrowing | — | — | — | **13,453** |
| Raw owner cash flow including net borrowing | — | — | — | **44,295** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Configured enterprise workflows, data models and integrations | Switching costs and lock-in | Retained demand, lower churn and ability to cross-sell additional applications | Customers incur migration, data-conversion, integration rebuilding, testing, retraining and operational-risk costs; Salesforce itself says customers devote substantial personnel and financial resources to incumbent systems and may resist migration | Ends or erodes when open data standards, integration tools or AI interface layers make the underlying CRM interchangeable; also attacked by service failures, security events and customer consolidation | **Structural**, with technology-change and execution-failure erosion channels |
| Salesforce-specific application, administrator and implementation ecosystem | Distribution and ecosystem control | Broader reach, lower product-discovery/implementation friction and more complements around the installed platform | Thousands of Salesforce-specific AppExchange applications, trained administrators, community resources and systems-integrator practices already exist and are costly to recreate at equivalent enterprise coverage | Ends or erodes if partners and developers shift effort to other platforms, AI bypasses Salesforce-specific interfaces, or an open cross-platform agent layer makes complements platform-neutral | **Outcome-dependent** on whether AI reinforces or abstracts the Salesforce platform |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 20% CRM market share and #1 rank | Result mistaken for cause | Evidence of current scale and market position; not itself a barrier |
| Recurring subscription revenue and RPO | Cushion or result mistaken for cause | Cash-flow visibility, renewal timing and funding resilience |
| Agentforce functionality, speed or claimed trust | Product merit unless a protected barrier is demonstrated | Customer adoption, revenue mix, inference cost and outcome probabilities |
| Broad product suite | Cushion or diversification | Cross-sell opportunity and lower single-product risk |
| CRM/AI market growth and unmet need | Market opportunity | Industry demand and entry incentive |
| Multi-tenant architecture | Support rivals can obtain; no demonstrated unmatchable unit cost | Subscription gross-margin and infrastructure assumptions |
| Patents, trademarks and trade secrets generally | No key issued patent, exclusivity period or protected economics was identified; company says patents may not create advantage | Legal risk and possible product protection only when specific rights are established |
| Trust brand and safety claims | No measured price premium or preference supplied | Adoption, churn and reputational-risk analysis |
| Data 360 and customer data | Customers own/control much of the data; no evidence rivals cannot access it with consent | Product efficacy, switching cost and privacy risk |
| Regulatory certifications and data residency | Rivals can obtain equivalent certifications; no exclusive approval | Compliance cost and sales eligibility |
| AppExchange as a network effect | Developers and customers can multi-home; no exclusive evidence that each user necessarily raises value in a way rivals cannot join | Captured under ecosystem distribution and switching cost |
| Large cash flows and strategic-investment portfolio | Cushion/diversification, not structural funding advantage; debt increased sharply | Liquidity and separately valued assets |
| Management talent, culture and R&D spending | Capability claim without a demonstrated result rivals cannot match | Execution quality and outcome probabilities |
| Partnerships with clouds, model providers and systems integrators | Support rivals can obtain | Supplier dependency, distribution and product capability |
| First-mover cloud-CRM position | Head start; not permanent without a current barrier | Historical scale and ecosystem evidence |
| Agentforce/Data 360 ARR growth | Result mistaken for cause and definition changed | Commercial traction, mix and adoption evidence |
| Acquisition pipeline | Contingent or unproven | Capital allocation, integration risk and future product capability |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Is AI consumption incremental to seat revenue, or does automation reduce paid human seats faster than usage grows? | Agentforce ARR exceeded $1.5 billion, but its definition expanded; official pricing now mixes seats and consumption. Salesforce’s own support automation demonstrates labor substitution. [Guidance, Company Highlights; Salesforce Agentforce pricing page.] | Renewal cohorts showing seats, consumption, gross retention, expansion and gross margin before and after Agentforce deployment |
| What is underlying organic growth after acquisitions? | FY2027 guidance includes slightly more than three points from Informatica plus $200 million from Contentful and Fin; H1 Informatica revenue was $900 million. [Guidance; Q27 revenue disaggregation.] | A constant-scope revenue bridge excluding all acquisition contribution and currency for each product family |
| Can AI revenue preserve subscription gross margin? | TTM subscription gross margin was 82.0%, below FY2026’s 82.8%; the filing cites third-party model, cloud, power and inference costs. | Product-level gross margin or disclosed inference cost per work unit/credit and realized pricing per unit |
| Is the reported 8% attrition rate stable and representative? | The rate excludes Slack self-service, Informatica and current-year acquisitions and is based on annual order value, not logos. [F26 and Q27 attrition definitions.] | Consistent gross and net retention by product, customer size and cohort, including acquired products |
| Do recent acquisitions earn acceptable returns? | Goodwill reached $59.25 billion; acquired-business profit and capital returns are not reported. Informatica revenue is disclosed, but not standalone margin. [F26/Q27 Business Combinations and Goodwill notes.] | Acquired-company revenue, operating profit, retained customers, integration spending and incremental cash return versus consideration |
| What is the actual post-ASR diluted share count? | The company expected October settlement and indicated an expected average ASR price at Investor Day, but had not filed the final count by November 9. | Q3 FY2027 10-Q or a settlement 8-K stating total shares and settlement consideration |
| How much cash remains after completed and announced M&A? | Known Contentful and Fin cash consideration nearly consumes judged excess cash; Braze adds $5.66 billion and several private-deal prices are undisclosed. | The October 31, 2026 balance sheet, purchase-price footnotes and financing disclosures |
| What is the realizable value of the strategic portfolio? | $11.324 billion carrying value, mostly private measurement-alternative securities; Anthropic alone was about $5.1 billion, and $3.0 billion of H1 gains came from an observable private mark. [Q27, Note 3.] | Security-level cost, class/preferences, tax basis, subsequent financing terms and liquidity events |
| Does the ecosystem remain Salesforce-specific under cross-platform AI agents? | Current apps, skills and integrations reinforce switching costs, but partners can multi-home and Salesforce itself supports open standards. [F26 Business; Q27 ecosystem risk factor.] | Evidence that third-party agent layers can or cannot reproduce workflows and data access without continued Salesforce application spend |
| What is the ultimate Backpage litigation exposure? | Hundreds of plaintiffs and unspecified damages; several cases are stayed, while management does not expect collective material financial-statement impact. [Q27, Note 12.] | Class decisions, surviving claims, trial outcomes, settlements, insurance coverage and any disclosed accrual |
| Can management’s non-GAAP margin framework translate to owner cash flow? | FY2027 non-GAAP margin excludes 9.0% SBC, 4.4% acquired-intangible amortization and 0.8% restructuring/acquisition costs. [Guidance reconciliation.] | Sustained GAAP margin, stable or falling SBC/revenue, lower restructuring, and owner cash flow excluding borrowing and investment marks |