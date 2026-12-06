# ServiceNow, Inc. (NYSE: NOW) — research stage

## Scope, security and evidence

**Valuation date:** November 9, 2026. This was read from the shell at `2026-11-09 13:51:31 -06:00`. No market quote was used.

**Security:** ServiceNow, Inc., one class of common stock with $0.001 par value, listed on the New York Stock Exchange under `NOW`. All share figures in this report reflect the five-for-one split effective December 17, 2025. The valuation is tied to that publicly traded common stock. ([ServiceNow, Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), cover and Note 1, pp. i and 7.)

Unless marked **Derived** or **Judgment**, amounts are sourced facts. Dollar figures are USD millions except per-share amounts. Page references are printed filing pages. All linked sources were retrieved November 9, 2026, at approximately 13:55 CST.

The primary financial record comprises:

- [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm), accession 0001373715-26-000007, including the audited 2023–2025 statements and notes.
- [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000010/now-20241231.htm), accession 0001373715-25-000010, including 2022–2024 statements.
- [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371523000035/now-20221231.htm), accession 0001373715-23-000035, including 2020–2022 statements.
- [2023 Annual Report](https://www.sec.gov/Archives/edgar/data/1373715/000137371524000150/now2023ars.pdf), particularly the income-tax note.
- [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), accession 0001373715-26-000096.
- [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000039/now-20260406.htm).
- [Q3 2026 results and guidance](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx).

The calculations are reproduced in [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/NOW/NOW-20261109T192342Z-88e5/workings/01-research-baseline.ps1>). The required decimal-arithmetic test produced `1/3 = 0.3333333333333333333333333333`.

## Baseline financial inputs

### Five-year operating record

| Fiscal year | Revenue | Subscription GM | Consolidated GM | GAAP operating margin | Net margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $5,896 | 81.66% | 77.05% | 4.36% | 3.90% | $472 / 8.01% | $392 / 6.65% | $(352) / (5.97)% | $1,131 / 19.18% |
| 2022 | 7,245 | 82.77% | 78.29% | 4.90% | 4.49% | 433 / 5.98% | 550 / 7.59% | (532) / (7.34)% | 1,401 / 19.34% |
| 2023 | 8,971 | 81.50% | 78.59% | 8.49% | 19.30% | 562 / 6.26% | 694 / 7.74% | (358) / (3.99)% | 1,604 / 17.88% |
| 2024 | 10,984 | 81.76% | 79.18% | 12.42% | 12.97% | 564 / 5.13% | 852 / 7.76% | (485) / (4.42)% | 1,746 / 15.90% |
| 2025 | 13,278 | 80.06% | 77.53% | 13.74% | 13.16% | 738 / 5.56% | 868 / 6.54% | (650) / (4.90)% | 1,955 / 14.72% |

**Sources:** ServiceNow 2022 Form 10-K, consolidated statements pp. 49 and 51; 2024 Form 10-K, pp. 58 and 60; 2025 Form 10-K, pp. 71 and 73. **Derived:** all ratios and working-capital investments.

Working-capital investment is defined so that a negative number is a cash source. Deferred commissions require special treatment: the cash-flow statement separately adds back deferred-commission amortization and reports gross capitalization in the “change in deferred commissions” row. I added the amortization back to that row to obtain the net investment in the asset and avoid counting commission expense twice. Advance billing and deferred revenue therefore made working capital a cash source in every displayed year.

Revenue grew at a **22.50% derived CAGR** from 2021 through 2025. GAAP operating margin increased from 4.36% to 13.74%, while SBC remained economically substantial despite declining as a percentage of revenue. The 2023 net margin is not representative: it includes a $1.05 billion tax-valuation-allowance release.

### Trailing twelve months

TTM means fiscal 2025 plus the nine months ended September 30, 2026, less the comparable nine months of 2025.

- Revenue: `13,278 + 11,863 − 9,710 = $15,431`.
- Subscription revenue: `12,883 + 11,536 − 9,417 = $15,002`.
- Net income: `1,748 + 1,044 − 1,347 = $1,445`.
- D&A: `738 + 1,055 − 526 = $1,267`.
- Capex: `868 + 346 − 630 = $584`.
- P&L SBC expense: `1,955 + 1,846 − 1,461 = $2,340`, or 15.16% of revenue.

The TTM working-capital calculation is:

| Cash-flow component | FY2025 | 9M26 | 9M25 | TTM cash effect |
|---|---:|---:|---:|---:|
| Accounts receivable | $(312) | $442 | $740 | $(610) |
| Gross deferred-commission capitalization | (758) | (589) | (462) | (885) |
| Prepaids and other assets | (384) | (221) | (199) | (406) |
| Accounts payable | 55 | 81 | 48 | 88 |
| Deferred revenue | 1,179 | (845) | (713) | 1,047 |
| Accrued liabilities | 249 | (122) | (211) | 338 |
| Add: deferred-commission amortization | 621 | 519 | 454 | 686 |
| **Net cash effect / investment** | **$650** | **$(735)** | **$(343)** | **$258 cash source / $(258) investment** |

Sources are the 2025 Form 10-K cash-flow statement, p. 73, and September 2026 Form 10-Q cash-flow statement, p. 6.

TTM subscription gross margin was **75.86%**, consolidated gross margin **73.08%**, and GAAP operating margin **9.68%**, all derived. These are below 2025 because acquired-intangible amortization, transaction costs and severance rose after the Armis and Veza acquisitions. They should not be compared directly with management’s non-GAAP guidance.

### Owner cash flow

A precisely normalized net-income figure cannot yet be established because the tax effects of individual transaction, severance and impairment adjustments are not disclosed and because the exact TTM strategic-investment gain cannot be isolated. The transparent reported-NI bridge is:

| Owner-cash-flow bridge | TTM |
|---|---:|
| Reported net income attributable to common | $1,445 |
| Add: D&A | 1,267 |
| Less: capex | (584) |
| Less: working-capital investment | **+258** |
| **Before other identified reinvestment and financing** | **$2,386** |
| Cash acquisitions | (10,036) |
| Purchases of strategic investments | (227) |
| Net borrowing | 5,979 |
| **All-in reported-NI owner cash flow** | **$(1,898)** |

**Derived.** Net borrowing is `3,943` of note proceeds plus `3,991` of term-loan proceeds, less `4,000` of term-loan repayment, plus `4,529` of commercial-paper issuance less `2,484` of commercial-paper repayment.

SBC is already expensed in net income and is **not** added back. The $10.036 billion of acquisitions is not an ongoing run-rate assumption; it records the cash actually redeployed during the TTM period. Likewise, if the strategic investments are separately valued, their historical purchase outflows cannot also be deducted indefinitely without adding the resulting assets—each item must be counted once.

### Current guidance

ServiceNow’s Q3 2026 guidance was:

| Measure | Guidance |
|---|---:|
| Q4 subscription revenue | $4,245–$4,255 |
| Q4 subscription growth | 22.5%–23.0% |
| Q4 cRPO growth | 18.5% |
| Q4 non-GAAP operating margin | 32.0% |
| Q4 diluted shares | 1.05 billion |
| FY2026 subscription revenue | $15,780–$15,790 |
| FY2026 subscription growth | 22.5% |
| FY2026 non-GAAP subscription GM | 81.0% |
| FY2026 non-GAAP operating margin | 31.5% |
| FY2026 non-GAAP FCF margin | 36.0% |
| FY2026 diluted shares | 1.04 billion |

These are management’s guidance facts, not research-stage forecast assumptions. The margin measures exclude SBC and other items and are not comparable with the GAAP history without reconciliation. Source: ServiceNow, Q3 2026 results release, “Guidance” table.

## Non-recurring and acquisition-related items

| Period | Item | Pretax amount and line | Interpretation |
|---|---|---:|---|
| 2021 | Loss on debt extinguishment | $3, other income/expense | Non-recurring financing item. |
| 2022 | Acquisition-related costs | Disclosed as immaterial; exact amount not provided | Cannot quantify. No material restructuring, impairment or sale gain was identified. |
| 2023 | Deferred-tax valuation-allowance release | $1,050 tax benefit | Principal reason reported net income reached $1,731. Mechanical subtraction gives $681, but that is not a complete normalized figure. |
| 2023 | Business-combination and related costs | $38, operating expense | Transaction and acquisition-related compensation. |
| 2024 | Business-combination and related costs | $33, operating expense | Transaction-related. |
| 2024 | Legal settlement | $17, operating expense | Non-recurring settlement. |
| 2025 | Business-combination and related costs | $109 in non-GAAP reconciliation; Note 5 separately identifies $96 of aggregate acquisition costs | The broader $109 measure includes other related costs and compensation. |
| 2025 | Impairment | $30, operating expense | Non-recurring. |
| 2025 | Severance | $74, operating expense | Workforce actions. |
| 2025 | Contract termination | $37, operating expense | Non-recurring. |
| TTM | Business-combination and related costs | **$218 derived:** `109 + 153 − 44` | Acquisition wave, principally Moveworks, Armis and Veza. |
| TTM | Severance | **$188 derived:** `74 + 167 − 53` | The 2026 program was described as substantially complete by Q3. |
| TTM | Contract termination | $37 derived | Carried from Q4 2025. |
| TTM | Impairment | $0 derived | `30 + 0 − 30`. |
| TTM | Purchased-intangible amortization | **$535 derived:** `120 + 494 − 79` | Non-cash but an economic consequence of acquisition spending; it should not be removed while ignoring the acquired assets and replacement economics. |
| 9M26 versus 9M25 | Unrealized strategic-investment gain | $367 versus $27 in the cash-flow reconciliation | The known TTM roll-forward component is $340. The 2025 annual component was described as immaterial but not separately quantified, so the exact TTM gain cannot be established. |

Sources: 2025 Form 10-K, non-GAAP reconciliation p. 50, cash-flow statement p. 73, Notes 3, 5 and 16, pp. 82–86 and 100; September 2026 Form 10-Q, pp. 6, 11 and 32–33; 2023 Annual Report, income-tax note p. 100.

## Balance sheet and shares

### Cash, investments and excess assets

At September 30, 2026:

- Cash and equivalents: $2,393.
- Current marketable securities: $2,214.
- Long-term marketable securities: $2,354.
- Total cash and marketable securities: **$6,961**.
- Strategic investments: $2,050, mostly illiquid private-company investments accounted for under the measurement alternative or equity method.
- Restricted cash: $12, excluded from accessible excess assets.

**Judgment:** $1.5 billion is the minimum operating-cash reserve. This is a low-end reserve anchored to year-end cash of $1.470 billion in 2022, $1.897 billion in 2023, $2.304 billion in 2024 and $3.726 billion in 2025, adjusted for the company’s larger present scale, seasonality and $3 billion undrawn revolver. The later valuation should sensitivity-test a higher reserve.

Therefore:

- **Derived excess cash and marketable securities:** `6,961 − 1,500 = $5,461`.
- Add separately identified strategic investments at carrying amount: $2,050.
- **Derived separately identified excess assets before any valuation haircut:** $7,511.

The $2.050 billion strategic-investment carrying amount is not cash-equivalent: ServiceNow says the portfolio is exposed to partial or total loss and relies on observable private-market transactions and judgment. It should be valued separately rather than automatically accepted at book value. ServiceNow also says taxes on repatriation of foreign earnings have been immaterial, so no material trapped-cash adjustment is supported by the filings. Sources: September 2026 Form 10-Q, balance sheet p. 1 and Note 3; 2025 Form 10-K, liquidity discussion p. 65 and Note 3 p. 82.

### Debt and commitments

| Instrument | Principal | Coupon/rate | Maturity |
|---|---:|---:|---|
| Commercial paper | $2,100 | 4.05% weighted average; 62-day average remaining term | Short term/rolling |
| Senior notes | 750 | 4.25% | May 2028 |
| Senior notes | 1,500 | 1.40% | September 2030 |
| Senior notes | 600 | 4.70% | August 2031 |
| Senior notes | 650 | 5.05% | May 2033 |
| Senior notes | 1,250 | 5.40% | May 2036 |
| Senior notes | 750 | 6.30% | May 2056 |
| **Gross debt** | **$7,600** |  |  |

Carrying debt was approximately $7.524 billion. The acquisition term loan had been repaid. The $3 billion revolver due April 2031 was undrawn. Operating-lease liabilities of $891 are separate from this debt figure and must be treated consistently in valuation.

Contractual infrastructure commitments included $262 for the remainder of 2026, $432 in 2027, $606 in 2028, $737 in 2029 and $2.8 billion in 2030 for cloud services, plus $1.6 billion of IT-equipment purchases through 2030. These commitments make cloud utilization and supplier pricing economically important. Source: September 2026 Form 10-Q, Notes 9 and 13, pp. 18 and 27, and liquidity section, pp. 40–42.

### Diluted shares

- Exact common shares outstanding on September 30, 2026: **1,037.917 million**.
- Q3 treasury-stock-method incremental dilution: **8.069 million**.
- **Judgment/derived valuation-date diluted proxy:** **1,045.986 million**.

The Q3 weighted-average diluted count was 1,043.011 million. The proxy combines the exact period-end common count with the most recent treasury-stock-method increment. It is consistent with Q4 guidance of approximately 1.05 billion diluted shares.

Excluded anti-dilutive securities totaled 19.733 million. Outstanding RSUs were 41.808 million, of which 36.402 million were expected to vest, but adding all RSUs to the share count would ignore the treasury-stock method and double-count awards already represented in the incremental dilution. Options outstanding were 6.9 million at an $82.79 weighted-average exercise price. Source: September 2026 Form 10-Q, cover, EPS table p. 25 and equity-compensation tables pp. 23–24.

## Company investigation

### Business model

ServiceNow reports **one operating and reportable segment**; product-level revenue, profit and capital are not disclosed. Its products nevertheless fall into four commercial groups:

- Technology workflows, including IT service, operations, asset and security management.
- Customer and industry workflows, including customer service and industry-specific applications.
- Employee workflows, including HR service delivery and workplace products.
- Creator, automation and other workflows, including low-code development, integration, governance and AI capabilities.

Source: 2025 Form 10-K, “Products,” pp. 4–15, and segment note p. 103.

The principal economic model is a cloud subscription:

- Customer arrangements generally run 12–36 months and are commonly three years.
- Subscription fees are usually invoiced annually in advance and are generally non-cancellable.
- Hosted subscription revenue is recognized ratably.
- Certain self-hosted intellectual-property arrangements include upfront recognition; these contributed $492 in 2025.
- Professional services are sold on time-and-materials or fixed-fee terms, typically invoiced monthly with 30-day payment terms.
- ServiceNow increasingly uses consumption elements for AI products.

The company sells through a direct organization—78% of 2025 sales were classified as direct, although that definition includes transactions involving systems integrators and managed-service providers—and through resellers and government partners. It uses both proprietary/private-cloud infrastructure and public hyperscalers and offers distinct regulated environments.

2025 geographic revenue was $8,348 from North America, $3,402 from EMEA and $1,528 from Asia-Pacific and other regions. No product-group margin or geography-level profit is disclosed. Source: 2025 Form 10-K, pp. 15–17, 54–55 and segment/geographic note pp. 102–103.

The owner-cash-flow drivers are therefore:

1. Customer additions and expansion into additional workflows.
2. Renewal and downsell behavior, which the published renewal metric only partly captures.
3. Subscription pricing, user/consumption volume and mix.
4. Hosting, support and acquired-amortization costs.
5. Sales-and-marketing efficiency and deferred commissions.
6. SBC and the resulting dilution or buyback requirement.
7. Data-center, cloud and equipment spending.
8. Acquisition spending and the returns on acquired products.
9. Advance-billing and collection timing.
10. Debt used to fund acquisitions.

### Customers, contracts and concentration

ServiceNow reported approximately 8,700 customers at year-end 2025. At September 30, 2026, 680 customers had more than $5 million of ACV.

**Derived unit proxy:** 2025 revenue divided by 8,700 customers was approximately $1.526 million. This is not cohort ARPU because customers can have multiple production instances, the customer count is point-in-time, and acquired revenue is included.

The 680 large customers imply a strict minimum of **$3.4 billion of ACV**, equal to 22.66% of TTM subscription revenue. Actual ACV is higher because each is above, not equal to, $5 million.

RPO was $29.7 billion; 46% was expected to be recognized within 12 months and most of the balance in months 13–36. The reported renewal rate was 98%. However, the metric excludes price and user changes and ordinarily counts a customer that materially reduces its subscription as renewed unless most of its ACV disappears. It is thus evidence of logo retention, not evidence that gross retention including downsells is 98%. Source: September 2026 Form 10-Q, RPO note p. 17 and “Key Business Metrics” pp. 32–33.

One U.S. federal channel partner and systems integrator represented:

- 20% of accounts receivable at September 30, 2026.
- 12% of Q3 and nine-month revenue.
- 11% of revenue and receivables in the prior-year periods.

This is channel—not disclosed end-customer—concentration. The company reported no historical collection concern, but dependence on the partner creates bargaining, execution and government-contract exposure. Growing use of 12-month federal arrangements reduces contractual duration in this important channel. Source: September 2026 Form 10-Q, concentration note p. 8 and key metrics pp. 32–33.

Customer bargaining power is mixed. Large enterprises can negotiate multi-product pricing and switch at renewal, and Microsoft, Salesforce, Oracle and others can bundle adjacent products. Against that, customized workflows, data structures, integrations, training and governance increase the practical cost and risk of migration.

Practitioner discussion supports both sides but is not independently verified. In a Reddit thread titled [“Just an expensive ticketing tool”](https://www.reddit.com/r/servicenow/comments/1ov55py/just_an_expensive_ticketing_tool/), users described price pressure but also economically unattractive replacement efforts. Threads on [simplifying long-customized instances](https://www.reddit.com/r/servicenow/comments/1qdhfl7/has_anyone_successfully_simplified_servicenow/) and [upgrade governance](https://www.reddit.com/r/servicenow/comments/1qjqwy1/how_we_used_a_5step_governance_approach_to_keep/) describe accumulated integrations and technical debt. These are practitioner judgments, not representative customer statistics. They corroborate a real migration barrier but also an erosion channel: excessive customization can turn platform breadth into upgrade cost and dissatisfaction.

### Suppliers and partners

ServiceNow depends on:

- Colocation and hardware providers for its private infrastructure.
- AWS, Microsoft Azure and Google Cloud for public-cloud capacity.
- Systems integrators, consultants, resellers and managed-service providers for implementations and distribution.
- Microsoft Azure Government for the National Security Cloud.
- Skilled administrators and implementation professionals in the partner ecosystem.

No single infrastructure supplier’s revenue or expense concentration is quantified. The cloud and equipment commitments show that capacity is not costless, and the 10-K warns that insufficient qualified implementation partners can delay deployment or impair customer satisfaction.

The large hyperscalers and systems integrators multi-home across competing vendors. They expand reach and reduce ServiceNow’s need to employ every implementation consultant, but they are not exclusive inputs and can retain bargaining power. The concentrated federal channel creates a more specific dependence.

Source: 2025 Form 10-K, infrastructure and partner discussion pp. 15–18 and risk factors; September 2026 Form 10-Q, commitments p. 27.

### Unit economics

No true customer-cohort CAC, customer-level contribution margin, net revenue retention, product-level gross margin or implementation cost is disclosed. Available aggregate proxies are:

| TTM proxy | Amount |
|---|---:|
| Subscription revenue | $15,002 |
| Subscription cost | 3,621 |
| Subscription gross profit / margin | $11,381 / **75.86%** |
| Professional-services revenue | 429 |
| Professional-services cost | 533 |
| Professional-services gross loss / margin | $(104) / **(24.24)%** |
| Sales and marketing | $5,009 / **32.46% of revenue** |
| Capex | $584 / **3.78% of revenue** |
| D&A | $1,267 / **8.21% of revenue** |
| Working-capital investment | **$(258)**, a cash source |

The services loss supports the interpretation that implementation and adoption help generate and retain subscription revenue rather than earn standalone profit. Much implementation labor is also borne by partners or customers, so the reported services loss does not measure customers’ full implementation cost.

At September 30, 2026, ServiceNow carried $1.764 billion of deferred commissions, $2.145 billion of property and equipment, $3.594 billion of acquired intangibles and $10.012 billion of goodwill. The acquisition wave makes consolidated return-on-capital calculation particularly sensitive to acquisition contributions, tax normalization and the treatment of goodwill. ServiceNow does not disclose the organic revenue or profit attributable to Armis, Veza or Moveworks, so a reliable incremental or customer-level return on capital cannot yet be established.

### Industry and competition

ServiceNow calls its market fragmented and identifies low barriers to entry. Named competitors include Microsoft, Oracle, SAP, Salesforce, Workday, Atlassian, Broadcom, IBM, AI-native and point-product vendors, in-house software and consulting firms.

Gartner’s [“Market Share: IT Operations Management Software, Worldwide, 2024”](https://www.gartner.com/en/documents/6601902), abstract, reported a $51.7 billion ITOM market growing 9% in 2024. ServiceNow, Microsoft, Broadcom and IBM generated more than $13.9 billion collectively, implying a **derived combined share above 26.89%**. Exact individual vendor shares are behind the full research paywall and cannot be verified from the abstract. This is also a broader category than ServiceNow’s entire business.

Selected public-company economics illustrate the range of rivals but are not perfectly comparable:

| Company | Relevant overlap | Latest disclosed economics |
|---|---|---|
| ServiceNow | Enterprise workflows, ITSM/ITOM, security, HR, CRM and low-code | TTM revenue $15.431bn; derived GAAP gross margin 73.08% and operating margin 9.68%. |
| Salesforce | CRM, service, automation and platform | FY2026 revenue $41.525bn; derived gross margin 77.68%, operating margin 20.06%. ([Salesforce 2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), statement of operations p. 58.) |
| Atlassian | Jira Service Management, developer and collaboration workflows | FY2026 revenue $6.572bn; derived GAAP operating margin 0.15%; FCF margin 20.07%, but FCF adds back SBC through CFO. ([Atlassian FY2026 results exhibit](https://www.sec.gov/Archives/edgar/data/1650372/000165037226000031/ex991q4fy26.htm), financial highlights and pp. 8–11.) |
| Freshworks | Mid-market IT and customer service | FY2025 revenue $838.8m; derived gross margin 84.97%, operating margin 1.57%. ([Freshworks 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1544522/000154452226000036/frsh-20251231.htm), statement of operations p. 68.) |
| Microsoft, Broadcom and IBM | Bundled service management, operations and security | Public consolidated economics are available, but isolated competing-product economics are not. |

Entry and substitution threats are meaningful because:

- Customers can use point applications, build internally, or accept bundled offerings.
- AI-native vendors may lower workflow-building and migration costs.
- Large platform vendors can cross-subsidize and bundle.
- ServiceNow warns that competitors can block or degrade integrations.
- Professional-services and partner capacity can constrain implementation.

The principal counterweight is not an exclusive technology but the installed customer-specific system that must be replicated or unwound.

### Management and capital allocation

Bill McDermott has served as CEO since 2019 and is also board chair. Gina Mastantuono is President and CFO; Amit Zavery is President, Chief Product Officer and Chief Operating Officer. Susan Bostrom is lead independent director. Source: 2026 proxy, “Board Leadership” and executive-biography sections.

Capital allocation since 2023 has combined high internal spending, acquisitions and buybacks:

- 2025 R&D expense was $2.960 billion.
- Cash acquisitions totaled **$10.643 billion** from FY2023 through 9M26.
- Cash repurchases totaled **$5.299 billion** over the same period.
- Moveworks cost approximately $2.4 billion, comprising about $905 cash and $1.467 billion of stock.
- Armis, acquired April 2026, used approximately $7.6 billion cash and created $5.323 billion of goodwill and $2.530 billion of identifiable intangibles.
- Veza, acquired March 2026, used approximately $1.2 billion, mostly cash, and created $826 of goodwill and $356 of identifiable intangibles.
- Five other 2026 acquisitions consumed approximately $612 cash.
- The 2026 acquisitions were funded partly with $4 billion of notes and commercial paper.
- No dividend has been declared.

Revenue and GAAP operating margin improved substantially over the five-year record, but acquisition returns remain unproven because acquired revenue and operating profit are not disclosed separately. Goodwill increased from $3.578 billion at year-end 2025 to $10.012 billion at September 2026.

Despite $5.299 billion of repurchases since 2023, the valuation-date diluted proxy is **1.75% above** the split-adjusted 2023 diluted average of 1,027.953 million shares. Acquisitions and employee awards contributed to this result. Buybacks have therefore absorbed issuance without yet producing a durable reduction from the 2023 base.

The 2025 annual incentive was weighted 70% to net-new ACV and 30% to non-GAAP operating margin. Long-term awards were 60% performance RSUs—based principally on non-GAAP subscription revenue with a relative-total-shareholder-return modifier—and 40% time-based RSUs. Because the non-GAAP margin measure excludes SBC and acquired amortization, it can reward operating performance while underweighting real equity and acquisition costs; the rTSR modifier provides only partial counterbalance.

Reported 2025 compensation was approximately $51.6 million for McDermott and $18.5 million for Mastantuono. In October 2026 the board granted back-loaded service-based “Leadership Awards” through 2029 with target values of $50 million to McDermott, $25 million to Zavery, $22.5 million to Fipps, $17.75 million to Mastantuono and $11.3 million to Canney. These awards are retention instruments, not disclosed performance awards. Four of eight tranches under McDermott’s 2021 performance award had vested by September 2026. Sources: 2026 proxy, “Executive Compensation,” annual-incentive and long-term-incentive tables; September 2026 Form 10-Q, equity note and Part II, Item 5, “Leadership Awards.”

An outside employee lens is mixed and non-representative: [Glassdoor](https://www.glassdoor.com/Reviews/ServiceNow-Reviews-E403326.htm?filter.iso3Language=eng) showed 3.9/5 across 5,966 self-selected reviews and 3.4 for senior management. The primary evidence is the $167 million 9M26 severance charge and disclosed workforce program; review comments are judgments and were not used as factual evidence of employee-wide sentiment.

### Governance and ownership

ServiceNow has one common share class and one vote per share. There is no founder or dual-class voting control.

The 2026 proxy reported approximately 8.8% beneficial ownership for BlackRock and 8.7% for Vanguard based on their reported dates, subject to a Vanguard internal-realignment caveat described in the proxy. Directors and executive officers as a group owned less than 1%; McDermott’s reported beneficial ownership was approximately 2.213 million shares, including exercisable options, and founder Frederic Luddy’s was approximately 0.769 million. The exact current percentages may differ because the underlying ownership reports precede the valuation date.

Related-person disclosures included approximately $365,000 paid to director Jeff Miller and compensation above $120,000 to a daughter of Chief People Officer Jacqui Canney’s predecessor/covered executive relationship. These were disclosed and reviewed under the company’s related-person policy. No controlling-holder transaction was identified. Source: 2026 proxy, “Security Ownership” and “Related Person Transactions.”

PwC issued unqualified opinions on the 2025 financial statements and internal control over financial reporting. Critical audit matters were revenue recognition and valuation of Moveworks’ developed technology. ServiceNow reported no disagreements with accountants and effective disclosure controls; the latest 10-Q reported no material change in internal control. Sources: 2025 Form 10-K, auditor report pp. 67–69 and Item 9B p. 103; September 2026 Form 10-Q, controls section.

### Litigation, cybersecurity and regulation

The material disclosed proceeding is a U.S. Department of Justice investigation concerning government hiring practices. ServiceNow says it is cooperating with the DOJ and other government agencies. The timing and outcome cannot be determined, and no fine, accrual or debarment probability is disclosed. ServiceNow otherwise says it does not expect pending legal matters to have a material loss, but that general statement does not resolve the specific investigation. The federal-channel concentration and regulated-cloud authorizations make possible contracting, debarment or reputation consequences economically relevant even though no amount can be sourced. Source: September 2026 Form 10-Q, legal proceedings p. 27; 2025 Form 10-K, legal proceedings p. 102.

A primary company advisory records a separate cybersecurity issue. ServiceNow’s [TrustShare customer advisory](https://trust.servicenow.com/notifications), “What Happened?” and “How Did We Respond?”, says reports received June 4, 2026 identified circumstances in which an unauthenticated user could gain unintended access to information in ServiceNow instances. The company observed unattributed activity in a subset of instances beginning June 2, notified affected customers and applied an update June 5. It later said the observed activity appeared attributable to researchers or customers doing their own research, subject to ongoing validation. No amount of exposed data, customer loss or financial impact is disclosed. This is evidence of a trust-erosion channel, not evidence of a quantified financial loss.

Regulatory exposure includes:

- GDPR and other privacy, localization and cybersecurity laws.
- The EU Data Act.
- Sector and government security requirements.
- Export controls and anti-bribery rules.
- AI-specific transparency, documentation, risk-management and human-oversight requirements.

The [European Commission’s AI Act page](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai), “Risk-based Approach” and “Application timeline,” says transparency rules applied from August 2026, Annex III high-risk obligations apply from December 2, 2027, and regulated-product high-risk rules from August 2, 2028. ServiceNow’s HR, public-service and workflow products can place it or customers within sensitive-use requirements depending on the use case.

ServiceNow currently maintains FedRAMP High and DoD IL4 authorization for Government Community Cloud and DoD IL5 provisional authorization for National Security Cloud. Sources: ServiceNow [Compliance Center](https://www.servicenow.com/company/trust/compliance.html), FedRAMP/DoD sections, and the Department of Defense [Current Authorized Cloud Service Offerings](https://public.cyber.mil/dccs/cso/). These approvals enable access but require continuing compliance and do not prevent already certified large rivals from competing.

## Competitive-advantage assessment

The evidence supports one broad economic moat—embedded switching costs—and one narrower regulatory-access position. It does **not** presently support network effects, proprietary-data advantage, structural lower cost, counter-positioning, exclusive distribution or protected-IP dependence.

Evidence against durability includes:

- Bundling and integration control by Microsoft and other large vendors, attacking pricing and switching costs.
- AI-native tools and open interfaces that may reduce rebuilding and migration cost.
- Customer technical debt and upgrade friction, which can convert lock-in into dissatisfaction and replatforming pressure.
- Renewal reporting that omits ordinary downsells.
- Shorter government contract duration and federal-channel concentration.
- The DOJ investigation, which attacks regulated-market eligibility.
- The June 2026 security incident, which attacks trust and regulated-market standing.
- Dependence on non-exclusive partners and hyperscalers.
- Acquisition execution and integration risk, particularly given the increase in goodwill.

## Required concluding tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M26 | Prior-year YTD: 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $13,278 | $11,863 | $9,710 | **$15,431** |
| Subscription revenue | 12,883 | 11,536 | 9,417 | **15,002** |
| Net income attributable to common | 1,748 | 1,044 | 1,347 | **1,445** |
| D&A | 738 | 1,055 | 526 | **1,267** |
| Capital expenditures | 868 | 346 | 630 | **584** |
| Working-capital investment | **$(650)** | **$735** | **$343** | **$(258)** |
| P&L stock-based compensation | 1,955 | 1,846 | 1,461 | **2,340** |
| Cash acquisitions | 1,084 | 9,167 | 215 | **10,036** |
| Strategic-investment purchases | 1,056 | 191 | 1,020 | **227** |
| Net borrowing | 0 | 5,979 | 0 | **5,979** |
| Owner cash flow before other reinvestment and borrowing | — | — | — | **$2,386** |
| All-in reported-NI owner cash flow | — | — | — | **$(1,898)** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Embedded customer workflows, data models, integrations and organizational processes | Switching costs and lock-in | Retained demand, lower logo churn, cross-sell access and some pricing resilience | Customers have installed and customized workflows, integrations, data, controls and training. Replacing the platform requires migration, retraining, validation and implementation expenditure; multi-year non-cancellable contracts delay exit. The 98% renewal rate and practitioner migration evidence demonstrate the result, while the installed system is the mechanism. | Ends customer by customer when a rival or internal system can reproduce the workflows and migrate data at acceptable cost and risk. Erosion channels are AI-assisted migration, standard interfaces, pricing backlash, partner failure and technical debt severe enough to justify replatforming. | **Structural**—capable of operating beyond year 10 for deeply embedded customers, but not permanent. |
| Authorized U.S. government cloud environments | Regulatory and reimbursement standing | Eligibility to serve FedRAMP High, DoD IL4 and IL5 workloads that uncertified vendors cannot legally or practically serve | Current issued/provisional authorizations, dedicated environments and continuing compliance controls already exist. | Ends on revocation, debarment, security disqualification, rule change or rival certification that removes the eligibility differential. The DOJ investigation and cybersecurity failures are direct erosion channels. | **Outcome-dependent**—only while authorization and government-contract eligibility are maintained; narrow versus already certified incumbents. |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| More than 2,000 issued patents and 580 pending applications | Protected-IP benefit is not evidenced: ServiceNow says it is not materially dependent on any patent or group of patents. | Legal defense and risk; no growth, margin or terminal moat assumption. |
| AI agents, RaptorDB, workflow breadth and product quality | Product merit that rivals can imitate, license or bundle unless protected by another barrier. | Product adoption and competitive-risk evidence for the weigh stage. |
| $29.7bn RPO and 98% renewal | Result mistaken for cause. Renewal also excludes ordinary downsells. | Revenue visibility and liquidity; switching-cost mechanism assessed separately. |
| Approximately 8,700 customers and 680 above $5m ACV | Size and installed base are results. Only customer-specific migration costs qualify as the barrier. | Scale of current operations and customer concentration. |
| Partner ecosystem and hyperscaler relationships | Support rivals can obtain; major SIs and cloud providers multi-home. | Distribution capacity, supplier bargaining and execution risk. |
| High subscription gross margin | Result mistaken for cause; Salesforce and Freshworks also show high software gross margins, and no unmatchable unit-cost advantage is disclosed. | Margin baseline, not terminal protection. |
| Large R&D and sales expenditure | Capability claim without an evidenced result rivals cannot match. | Reinvestment requirement and execution assessment. |
| Brand and enterprise trust | No measured price premium or preference distinct from installed switching costs. The June incident is contrary durability evidence. | Customer-acquisition and security/reputation risk. |
| Proprietary customer data | Data are primarily isolated within customer instances; no evidence shows an exclusive cross-customer dataset that rivals cannot build or access. | Product capability or privacy risk; nowhere as a current moat. |
| Network effects | Additional ServiceNow customers do not directly raise value for other customers; partners and integrations are non-exclusive. | Nowhere as a current moat. |
| Cost advantage or efficient scale | ServiceNow itself describes fragmented competition and low entry barriers; infrastructure inputs are obtainable from common hyperscalers. | Margin execution and industry-entry risk. |
| Counter-positioning | Microsoft, Salesforce, Oracle, Atlassian and others are actively copying, bundling or extending into adjacent workflows. | Competitive-risk evidence. |
| Liquidity, recurring revenue and product diversification | Cushion or diversification: they buy time and reduce volatility but do not stop a rival. | Funding, resilience and balance-sheet analysis. |
| AI ACV target, acquisition pipeline and pending integrations | Contingent or unproven. Revenue, retention and return from the acquired or AI products are not separately disclosed. | Later-stage operating evidence, not a current moat. |
| ServiceNow’s early ITSM position | Head start unless preserved by switching costs; first arrival alone does not prevent entry. | Already captured only where installed switching costs are demonstrated. |
| Employee expertise and culture | Capability claim; rivals can hire talent, and self-selected employee reviews are mixed. | Execution and retention risk. |
| Buybacks | Capital allocation, not a barrier; dilution remains above the 2023 diluted-share base. | Share-count and capital-allocation analysis. |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What organic revenue, margin and retention do Armis, Veza and Moveworks contribute? | Armis used $7.6bn cash, Veza approximately $1.2bn and Moveworks approximately $2.4bn; goodwill reached $10.012bn. Results are not separately disclosed. September 2026 10-Q, business-combination note pp. 11–13; 2025 10-K, Note 5. | Acquisition-level revenue, gross profit, operating contribution, retention, organic-growth bridge and future impairment testing. |
| How much contraction is hidden by the 98% renewal metric? | The metric ordinarily excludes price, users and ordinary downsells. September 2026 10-Q, “Renewal rate,” pp. 32–33. | Gross dollar retention and net revenue retention including downsells, disclosed by cohort and product. |
| Are AI products incremental and economically attractive? | Management’s AI ACV target is $1.7bn, but recognized revenue, consumption, compute cost and cannibalization are not disclosed. Q3 2026 results release. | Recognized AI revenue, renewal, consumption, inference cost, gross margin and displacement of existing SKUs. |
| Why did TTM GAAP subscription margin fall to 75.86%? | Purchased-amortization expense rose to a derived $535m TTM, alongside acquisition and hosting costs. 2025 10-K and September 2026 10-Q reconciliations. | A subscription-cost bridge separating acquired amortization, cloud capacity, support, SBC and organic hosting cost. |
| Will the DOJ hiring investigation affect government eligibility? | The investigation is unresolved; one federal channel partner is 12% of revenue and 20% of receivables. September 2026 10-Q, pp. 8 and 27. | DOJ resolution, quantified fines or remediation, and explicit confirmation of continued contracting and authorization status. |
| How durable are switching costs after accounting for technical debt? | Multi-year contracts, integrations and renewal support lock-in; practitioner accounts also report upgrade and customization burden. Company filings and the cited practitioner threads. | Measured competitive win/loss data, migration time and cost, product-level churn and customer satisfaction by customization depth. |
| Are repurchases creating per-share value or mainly absorbing issuance? | $5.299bn of repurchases since FY2023, yet the valuation diluted-share proxy is 1.75% above the FY2023 diluted average. SEC cash-flow and EPS statements. | A fully diluted roll-forward separating employee awards, acquisition shares, option exercises, withholding and repurchases. |
| What is the true value of the $2.050bn strategic-investment portfolio? | Mostly private Level 3 or measurement-alternative assets; 9M26 included a $367m unrealized gain and the company warns of possible total loss. September 2026 10-Q, Note 3. | Investee-level cost, latest financing values, ownership stakes, liquidity restrictions and impairment sensitivities. |
| How concentrated are cloud suppliers and are minimum commitments economical? | Public-cloud and equipment commitments extend through 2030; supplier-level spending and utilization are undisclosed. September 2026 10-Q, commitments p. 27. | Supplier names and shares, unit pricing, minimum-take provisions, capacity utilization and exit rights. |
| What was the customer and financial impact of the June 2026 security issue? | ServiceNow observed activity in a subset of instances and patched the issue, but disclosed no affected-record count or financial impact. TrustShare advisory, “What Happened?” and “How Did We Respond?” | Final incident report, customer notifications, regulatory findings, insurance recoveries, churn and litigation disclosures. |
| What are ServiceNow’s exact market shares and product-level economics? | Gartner gives only a broad ITOM market and combined top-four revenue in its public abstract; ServiceNow reports one segment. | Full Gartner/IDC tables or procurement data plus ServiceNow product revenue, gross margin and capital allocation disclosures. |
| Can normalized owner cash flow be established without estimates? | TTM reported-NI owner cash flow before acquisitions and financing is $2.386bn, but tax effects of one-offs and the exact TTM strategic-investment gain are not separately disclosed. | Tax-effected reconciliation of transaction, severance and investment gains plus acquired-company contribution data. |