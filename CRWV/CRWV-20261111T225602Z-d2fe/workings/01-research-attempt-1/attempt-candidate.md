# CoreWeave, Inc. (CRWV) — Research stage

**Valuation date:** November 11, 2026. The local shell returned `2026-11-11 17:09:13 -06:00` in America/Chicago.

**Security:** CoreWeave, Inc. Class A common stock, par value $0.000005, ticker **CRWV**, listed on **The Nasdaq Stock Market LLC**. Class A has one vote per share; Class B has ten and generally converts to Class A upon transfer or automatically no later than May 31, 2032; Class C has no vote. The later valuation should therefore be expressed per CRWV Class A share. The economic rights of the three classes are otherwise the same. [CoreWeave 2025 Form 10-K, cover](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [September 2026 Form 424B5, “Description of Capital Stock,” pp. S-11 and following](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm).

All online sources were retrieved November 11, 2026 at approximately 17:09 CST. Figures are marked:

- **[F]** sourced fact.
- **[D]** derived from cited inputs.
- **[J]** judgment.

No market quote, analyst estimate, rating, price target, consensus forecast, or reverse DCF enters this research.

## Evidence limitation at the valuation date

CoreWeave furnished its third-quarter results on November 10, 2026, but the referenced September 30 Form 10-Q had not appeared in the SEC filing index by the retrieval time. The earnings release itself says that the 10-Q “will be filed … on or about” its date. Consequently:

- September income-statement, cash-flow, and aggregate balance-sheet data below come from the company’s unaudited Exhibit 99.1.
- The June 30, 2026 Form 10-Q remains the latest available filing with complete debt, customer-concentration, commitments, litigation, and internal-control footnotes.
- Exact September debt maturities, period-end shares, dilutive awards, customer concentration, RPO, related parties, litigation developments, and internal-control status cannot yet be established.

This is the report’s most important evidence constraint. [CoreWeave November 10, 2026 Form 8-K filing index](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/0001769628-26-000461-index.htm); [Exhibit 99.1, “CoreWeave Reports Strong Third Quarter 2026 Results”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

The reproducible decimal calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261111T225602Z-d2fe/workings/01-research-baseline.ps1).

## Source register

Principal primary sources and locators:

- SEC, **CoreWeave 2025 Form 10-K**, filed March 2, 2026: cover; Business pp. 5–16; Risk Factors pp. 17–54; MD&A pp. 66–80; Deloitte report pp. 80–84; financial statements pp. 85–89; Notes 1–14 pp. 90–125. [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm).
- SEC, **CoreWeave Form S-1**, filed March 3, 2025: MD&A and audited statements for 2022–2024, especially pp. F-6–F-10 and the non-GAAP reconciliations. [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000119312525044231/d899798ds1.htm).
- SEC, **CoreWeave June 30, 2026 Form 10-Q**, filed August 12, 2026: cover; statements pp. 7–11; Notes 1–10 pp. 13–28; MD&A pp. 42–49; controls pp. 49–51; Risk Factors. [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).
- SEC, **CoreWeave Q3 2026 earnings release**, Exhibit 99.1 to the November 10, 2026 Form 8-K: financial highlights, outlook, consolidated statements, cash flows, and GAAP/non-GAAP reconciliations. [Release](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).
- SEC, **2026 proxy statement**, filed April 22, 2026: governance, executive compensation, beneficial ownership, related parties, and auditor. [Proxy](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm).
- SEC, **September 17, 2026 Form 424B5**: ATM program, share count and excluded securities, capital structure, recent developments, and risk factors. [Prospectus](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm).

## Baseline financial inputs

### Trailing twelve months

The TTM bridge is fiscal 2025 plus the nine months ended September 30, 2026 minus the comparable 2025 period. All amounts are USD millions.

- **Revenue:** $5,131 + $8,314 − $3,559 = **$9,886 [D]**.
- **Net loss attributable to common stockholders, diluted:** $(1,223) + $(2,075) − $(771) = **$(2,527) [D]**.
- **D&A:** $2,454 + $4,429 − $1,633 = **$5,250 [D]**.
- **Cash capex:** $10,309 + $23,558 − $6,249 = **$27,618 [D]**.
- **Working-capital investment:** $(632) + $(1,623) − $215 = **$(2,470) [D]**. A negative investment means working capital supplied cash, principally through customer prepayments and deferred revenue.
- **SBC:** $630 + $478 − $473 = **$635 [D]**.
- **Net borrowing:** ($11,829 − $3,399) + ($27,048 − $7,563) − ($7,517 − $2,979) = **$23,377 [D]**.

The source statements are CoreWeave’s 2025 Form 10-K, consolidated statements of operations and cash flows, pp. 85 and 89, and the Q3 release, consolidated statements and cash flows.

A purely mechanical, unnormalized owner-cash bridge before other reinvestment is:

\[
-2{,}527 + 5{,}250 - 27{,}618 - (-2{,}470) + 23{,}377 = 952
\]

or **$952 million [D]**. This is **not yet owner cash flow** because:

- Nine-month 2026 cash investment in unconsolidated JVs/VIEs was $960 million and strategic investments were $173 million, but the annual filing aggregates the comparable historical amounts, preventing a reliable TTM “other reinvestment” bridge.
- Cash capex excludes equipment additions initially financed through payables, OEM financing, leases, and other non-cash arrangements.
- Net income still requires item-by-item normalization.
- SBC remains an expense under the owner-cash policy and is not added back.

The 2025 cash-flow statement disclosed **$11.151 billion [F]** of liabilities associated with property additions, including OEM-financed additions, in addition to $10.309 billion of cash capex. At September 2026, net PP&E had increased by $26.221 billion since year-end while nine-month cash capex was $23.558 billion. Cash capex alone therefore materially understates the assets deployed in some periods. [2025 Form 10-K, cash-flow statement and supplemental non-cash disclosures, p. 89](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q3 release, balance sheet and cash flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

### Filed history

Only four completed fiscal years are available. The registration statement begins with 2022, so the “all years if fewer than five” requirement produces 2022–2025.

| Year | Revenue, $m | Revenue less cost-of-revenue margin | Operating margin | Net margin | D&A / revenue | Cash capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 15.830 | 23.42% | (144.54)% | (196.18)% | 73.88% | 457.38% | (49.94)% | 9.41% |
| 2023 | 228.943 | 69.96% | (6.31)% | (259.34)% | 45.08% | 1,285.53% | (742.85)% | 6.62% |
| 2024 | 1,915.426 | 74.24% | 16.93% | (45.08)% | 45.08% | 454.32% | (87.60)% | 1.64% |
| 2025 | 5,131 | 71.68% | (0.90)% | (22.74)% | 47.83% | 200.92% | (12.32)% | 12.28% |
| TTM | 9,886 | 66.75% | (0.77)% | (25.56)% | 53.11% | 279.36% | (24.98)% | 6.42% |

All percentages are **[D]**. The 2022–2025 net margins use consolidated net loss; TTM uses diluted loss attributable to common stockholders. “Revenue less cost-of-revenue margin” should not be mistaken for a full economic gross margin: substantial compute-equipment D&A is reported in technology and infrastructure rather than cost of revenue. [CoreWeave S-1, statements of operations and cash flows, pp. F-6–F-10](https://www.sec.gov/Archives/edgar/data/1769628/000119312525044231/d899798ds1.htm); [2025 Form 10-K, MD&A and statements, pp. 68–78 and 85–89](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm).

The history shows a business whose recognized revenue has scaled much faster than installed capital can be paid for from earnings. Reported operating economics reached profitability in 2024, but a surge in D&A, SBC, and infrastructure expense returned GAAP operating income to approximately break-even in 2025 and the TTM period. This is evidence about the current financial architecture, not a forecast.

### Current company guidance

Management’s November 10 outlook—not an independently selected assumption—was:

| Fiscal 2026 item | Management guidance |
|---|---:|
| Revenue | $13.0–$13.3bn |
| Adjusted operating income | $1.275–$1.375bn |
| Cash capex | $37–$39bn |
| Year-end active power | More than 1.85 GW |
| Exit annualized run-rate revenue | $20–$21bn |
| Q4 interest expense | $1.05–$1.15bn |

The company did not provide a GAAP reconciliation for adjusted operating-income guidance because of uncertainty in reconciling items. “ARR” is the final month’s revenue multiplied by twelve and is not contracted revenue or GAAP RPO. [Q3 release, “Business Outlook” and footnotes 2–3](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

### Non-recurring and normalization items

| Period | Item, line, and amount | Treatment for later work |
|---|---|---|
| 2022 | Fair-value adjustment loss **$2.884m [F]**, principally derivatives and warrants; discontinued crypto-mining net loss approximately **$0.189m [F]** | Non-operating fair-value loss and discontinued operation are candidates for normalization. |
| 2023 | Fair-value adjustment loss **$533.952m [F]** | Non-operating legacy financing-instrument remeasurement. |
| 2023 | Compute-equipment useful life changed from five to six years, reducing 2023 expense by **$20m [F]** | Accounting-estimate change, not a cash one-off; later work must test the six-year economic life rather than simply add it back. |
| 2024 | Fair-value adjustment loss **$755.929m [F]**; debt-extinguishment loss **$11.708m [F]** | Candidates for normalization. |
| 2025 | Fair-value adjustment gain **$27m [F]**; debt-extinguishment loss **$19m [F]** | Legacy warrant remeasurement ended after equity classification; debt-extinguishment item is non-recurring. |
| 2025 | Acquisition-related costs **$58m [D]**, from $47m through nine months plus $11m in Q4 company reconciliations | Candidate for normalization, with tax effect separately estimated. |
| 2025 | IPO-triggered SBC **$177m [F]**, within reported SBC | Unusual timing, but SBC remains compensation and is not added back under the stated owner-cash policy. |
| 9M 2026 | Acquisition costs **$2m [F]**; net realized and unrealized investment gains **$120m [F]** | Acquisition costs are candidates for normalization; investment gains are removed from operating earnings. |
| 9M 2026 | Acquired-intangible amortization **$34m [F]** | A recurring consequence of consideration paid, not automatically a one-off. |
| TTM | Acquisition costs: $58 + $2 − $47 = **$13m [D]** | Candidate for normalization. |
| TTM | Net investment gains approximately **$120m [D]** because the $23m FY2025 and 9M2025 amounts cancel in the bridge | Remove from normalized operating earnings. |
| TTM | Fair-value adjustment: $27 + $0 − $27 = **$0 [D]** | No TTM adjustment. |

The Q3 reconciliation reports a $25 million debt-extinguishment loss for nine months 2025, while the audited full-year cash-flow reconciliation reports $19 million. Their differing presentations make a mechanical TTM extinguishment adjustment of negative $6 million nonsensical. It remains **unresolved**, and the absent Q3 Form 10-Q matters. The Q3 2025 tax adjustment also included the effect of the One Big Beautiful Bill Act on earlier quarters, but the company did not isolate an amount that can be normalized. [S-1, statements and non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1769628/000119312525044231/d899798ds1.htm); [2025 Form 10-K, cash flow and Notes 1 and 3](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q3 release, GAAP/non-GAAP reconciliations](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

No material goodwill or long-lived-asset impairment was reported for 2023–2025. That absence is not proof that deployed GPU infrastructure will realize its six-year accounting life.

## Balance sheet, debt, and excess assets

At September 30, 2026:

| Item | Amount, $bn | Classification |
|---|---:|---|
| Cash and cash equivalents | 4.122 | [F] Unrestricted balance |
| Marketable securities | 0.062 | [F] Short-term investments |
| Restricted cash, current and non-current | 2.282 | [F] Excluded from excess assets |
| Recourse debt, carrying value | 41.600 | [F] |
| Non-recourse debt, carrying value | 5.273 | [F] |
| Total debt | 46.873 | [D] |
| Operating lease liabilities | 18.697 | [D] Shown separately; not double-counted in debt |
| Finance lease liabilities | 0.649 | [D] Shown separately |
| Minimum operating cash | 2.000 | [J] |
| Excess cash and securities | 2.184 | [D] |
| Debt less excess assets | 44.689 | [D] |

The **$2.0 billion minimum operating-cash balance [J]** is approximately 0.58 times Q3 operating expenses of $3.454 billion, below both the December 2025 cash balance of $3.127 billion and September 2026’s $4.122 billion, and recognizes CoreWeave’s large settlement, payroll, power, rent, and debt-service requirements. Restricted cash is excluded; strategic investments, JV interests, notes receivable, and operational deposits are not treated as excess because they are illiquid or support infrastructure. No evidence of foreign “trapped cash” was identified. [Q3 release, consolidated balance sheets](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

The last complete maturity schedule is June 30, before the subsequent DDTL 5.5 facility and September convertible notes:

| Principal maturity | $bn |
|---|---:|
| Remaining 2026 | 4.413 |
| 2027 | 6.184 |
| 2028 | 4.416 |
| 2029 | 2.421 |
| 2030 | 3.221 |
| Thereafter | 14.896 |
| Total at June 30 | 35.551 |

June debt included facilities with effective rates ranging from about 7% to 15% and senior notes at stated rates of 8.5%–9.75%. After June, CoreWeave added a $2.6 billion DDTL 5.5 facility maturing in 2031 and approximately $4.2 billion of 2.875% convertible notes due 2033. September debt carrying value reached $46.873 billion, but the missing September debt note prevents a reliable updated maturity table. [Q2 Form 10-Q, Note 10, pp. 26–28](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm); [August 7 DDTL 5.5 Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm); [2033 convertible-note indenture](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/ex41-indenture.htm).

In addition, the June filing disclosed $16.319 billion of recognized operating-lease liabilities, $35.5 billion of undiscounted leases not yet commenced, and significant leases whose payments could not yet be reliably quantified. One site had 393 MW undelivered with contractual rent capped at $14.7 billion over sixteen years; other sites had 355 MW undelivered; associated lessee-owned equipment commitments were estimated at $0.5–$1.2 billion. These are essential economic obligations even though they are not all in debt. [Q2 Form 10-Q, Note 8, pp. 23–24](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

## Shares

The best-supported valuation-date count is provisional:

- July 31 Class A outstanding: **458,871,690 [F]**.
- July 31 Class B outstanding: **92,664,912 [F]**.
- Total basic shares: **551,536,602 [D]**.
- Excluded options: 23,641,274; 2019-plan RSUs: 14,221,812; 2025-plan RSUs: 15,106,561; warrants: 11,864,667.
- Gross potentially dilutive securities: **64,834,314 [D]**.
- Selected gross diluted count: **616,370,916 shares [D]**.

This deliberately uses a gross count rather than a treasury-stock-method benefit from an unknown valuation price. It excludes equity-plan reserves not yet awarded and contingent dilution from convertible notes.

The selected count may be low. Q3’s basic weighted-average count was already 559 million, and the company authorized an ATM program for up to 35 million Class A shares on September 17. Actual ATM sales and the September period-end cover-page count are not disclosed in the available materials. The later valuation should update this count when the Q3 Form 10-Q appears. [September 2026 Form 424B5, pp. S-7 and S-11](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm); [Q3 release, consolidated operations](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

## Company investigation

### Business model

CoreWeave reports **one operating and reportable segment [F]**. Its cloud platform provides GPU compute, networking, storage, Kubernetes orchestration, managed services, and AI-development software. The Weights & Biases acquisition added experiment tracking, model evaluation, and developer tooling. The CEO, as chief operating decision maker, evaluates the business using consolidated net loss. [Q2 Form 10-Q, Note 1, “Segment Information”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

Customers buy capacity through:

- **Committed contracts**, generally take-or-pay, commonly one to six years, with a weighted-average duration of approximately five years at December 2025. Service starts on a fixed date or delivery of specified capacity; revenue is generally recognized as service is provided.
- **On-demand service**, billed on usage, typically hourly and invoiced monthly.
- Customer prepayments and deposits, historically about 15%–25% of total contract value on a weighted-average basis, help finance construction but create delivery obligations and deferred revenue.

Committed arrangements generated 98% of Q2 2026 revenue; comparable annual shares were more than 98% in 2025, 96% in 2024, and 88% in 2023. [2025 Form 10-K, Business and Revenue Recognition](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q2 Form 10-Q, Note 2 and Risk Factors](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

December 2025 GAAP RPO was $60.7 billion; June 2026 RPO was $103.7 billion, with 41% expected in the first 24 months, 39% in months 25–48, and the balance in months 49–78. September’s **$132.5 billion “revenue backlog” is not disclosed as RPO**: it includes RPO plus management estimates of other future revenue under committed contracts, subject to delivery and service availability. It should not be treated as a fully enforceable receivable or current revenue. [Q2 Form 10-Q, Note 2, “Remaining Performance Obligations”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm); [Q3 release, “Additional Third Quarter Financial Highlights,” footnote 1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

### Operating drivers of owner cash

The few variables that govern owner cash are:

1. Active MW delivered on time and the utilization and contract price of those MW.
2. Contract duration, customer prepayments, availability credits, termination rights, and the conversion of backlog into GAAP RPO and revenue.
3. GPU purchase cost, useful life, maintenance expense, resale or redeployment value, and price achieved when older hardware is recontracted.
4. Power, rent, network, and data-center operating cost.
5. Cash and non-cash capex per MW and the timing gap between construction and customer payments.
6. Customer and supplier concentration.
7. Debt rates, amortization, refinancing availability, and lease commitments.
8. Whether Weights & Biases and the broader software layer create measurable higher retention or margins.

### Capacity and unit economics

At September 30 CoreWeave reported 52 active data centers, more than 1.7 GW of active power, more than 4.6 GW contracted, and more than 1.3 GW contracted internationally. Thus roughly 2.9 GW was contracted but not yet active **[D]**. Contracted power is not installed capacity and depends on utilities, landlords, construction, GPUs, financing, and customer delivery. [Q3 release, operational highlights](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

The prospectus disclosed recent three-to-six-month contracts at approximately **$40 million of annualized revenue per MW [F]**. This is the only useful disclosed unit-revenue datapoint, and it concerns short-duration capacity, not the whole portfolio. CoreWeave does not disclose by cohort:

- capex per active MW;
- power, rent, maintenance, and support per MW;
- utilization;
- contribution margin;
- residual GPU value;
- customer-acquisition cost;
- renewal price; or
- unlevered return on deployed capital.

Consequently, contract- or MW-level return on capital cannot be established. Aggregate adjusted EBITDA is particularly incomplete because it adds back the depreciation of the assets required to provide the service.

### Customers and bargaining power

Customer concentration remains high:

- In 2025, Customer A—identified elsewhere as Microsoft—was 67% of revenue; the corresponding concentration was 62% in 2024 and 35% in 2023.
- Q2 2026’s top three customers were 36%, 26%, and 10% of quarterly revenue, or 72% combined. For the six months, the two disclosed customers were 40% and 23%.
- Two customers each accounted for 32% of June accounts receivable.
- Approximately 93% of first-half 2026 revenue growth came from existing customers.

The filing warns that customer letters may identify different customers across periods, so identities cannot be inferred from “A/B/C” alone. [2025 Form 10-K, Note 1, “Customer Concentration”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q2 Form 10-Q, Note 2 and MD&A](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

Material disclosed commitments include:

- OpenAI: up to approximately $11.9 billion through October 2030.
- Meta: approximately $21 billion of capacity through December 2032 after the April 2026 expansion.
- NVIDIA: a $6.3 billion residual-capacity order through April 13, 2032, subject to delivery, availability, breach, and insolvency provisions.

[2025 Form 10-K, customer risk factor](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [CoreWeave–Meta April 2026 release filed as Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000154/ex991.htm); [NVIDIA residual-capacity Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962825000047/crwv-20250909.htm).

Take-or-pay terms, prepayments, migration work, and reserved clusters restrain customers from leaving immediately. Against that, a handful of sophisticated buyers represent most revenue and receivables; contracts contain delivery and availability adjustments; several buyers operate their own clouds; and the commitments expire well before a perpetual valuation horizon. Customer power is therefore high despite contractual protection.

### Suppliers and infrastructure partners

All GPUs currently deployed are NVIDIA GPUs because of customer-contract requirements. NVIDIA represented 17% of 2025 supplier purchases; the three largest suppliers accounted for 23%, 20%, and 17%. In earlier years the largest supplier represented as much as 57%. NVIDIA is simultaneously supplier, customer, shareholder, and contractual residual-capacity buyer. [2025 Form 10-K, Note 1, “Supplier Concentration”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [2026 proxy, “Supplier Arrangement” and NVIDIA financing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm).

CoreWeave generally relies on third-party data-center landlords, utilities, developers, equipment manufacturers, and lenders. It does not own or control many underlying facilities and generally cannot compel utilities or landlords to deliver power early. Limited guaranteed capacity, construction delays, interconnection queues, and NVIDIA allocations give suppliers substantial bargaining power. Diversifying sites reduces single-location outage risk but does not eliminate dependence on these inputs.

### Industry and competitors

CoreWeave identifies AWS, Microsoft Azure, Google Cloud, and Oracle Cloud as principal competitors. Those firms possess internally funded data centers, established enterprise distribution, proprietary accelerators, broad software ecosystems, and the ability to bundle AI compute with other services. Specialist competitors include Lambda, Crusoe, Nebius, and other “neoclouds,” but no reliable primary-source market-share series exists for specialist AI infrastructure.

The UK Competition and Markets Authority’s 2025 general IaaS analysis—not specialist AI cloud—estimated AWS at 40%–50%, Microsoft at 30%–40%, Google at 5%–10%, IBM and Oracle at 0%–5% each, and others at 10%–20%. The CMA says accelerated compute is too small or inadequately separable for a reliable specialist share. These figures indicate hyperscaler structure, not CoreWeave’s global AI-compute share. [UK CMA, *Cloud services market investigation*, Appendix D, Table D.1 and ¶¶D.5–D.6](https://assets.publishing.service.gov.uk/media/688b7ffafc784fa12a08906e/Appendix_D_-_Market_structure_and_concentration_methodology_and_UK_share_of_supply_by_revenue.pdf).

Disclosed rival economics illustrate their funding advantage but are not perfectly comparable:

| Rival disclosed segment | Revenue | Operating income | Derived operating margin |
|---|---:|---:|---:|
| AWS, calendar 2025 | $128.725bn | $45.606bn | 35.43% |
| Google Cloud, calendar 2025 | $58.705bn | $13.910bn | 23.69% |
| Microsoft Intelligent Cloud, FY2026 | $137.791bn | $56.972bn | 41.35% |
| Oracle Cloud, FY2026 | $33.989bn, including $18.101bn OCI | Not separately disclosed | Not derivable |

Google Cloud includes Workspace; Microsoft Intelligent Cloud includes server products; Oracle does not disclose pure-cloud operating income. AWS is the closest disclosed comparison. [Amazon 2025 Form 10-K, Note 10 and segment operating income](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm); [Alphabet 2025 Form 10-K, Note 15](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Microsoft 2026 Annual Report, segment results](https://www.microsoft.com/investor/reports/ar26/); [Oracle 2026 Form 10-K, revenue by offering](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm).

Entry is constrained by capital, grid interconnections, data-center construction, and access to new accelerators, but these are not exclusive to CoreWeave. Well-funded hyperscalers, chip suppliers, infrastructure funds, sovereign capital, and specialist entrants are adding capacity. Substitutes include customer-owned infrastructure, general-purpose clouds, alternative accelerators, more efficient models, workload optimization, and software that reduces compute per task.

### Management and capital allocation

Michael Intrator is co-founder, chairman, president, and CEO; Brian Venturo is co-founder and chief strategy officer; Brannin McBee is co-founder and chief development officer. Nitin Agrawal is CFO and Jonathan Jones is CRO.

The record is one of exceptionally rapid infrastructure deployment funded primarily by debt, leases, customer deposits, and equity:

- Cash capex rose from $72 million in 2022 to $2.943 billion in 2023, $8.702 billion in 2024, $10.309 billion in 2025, and $27.618 billion TTM.
- TTM net borrowing was $23.377 billion.
- The 2025 IPO produced approximately $1.491 billion of net cash; private placements produced $2.982 billion in nine months 2026.
- No common dividend or share-repurchase program was identified.
- Debt covenants restrict distributions and other uses of capital.

The $1.029 billion Weights & Biases acquisition included $793 million of goodwill and $208 million of identifiable intangibles. Its post-acquisition results were not material enough for separate pro-forma disclosure, so acquisition returns and platform cross-selling cannot yet be measured. [Q2 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

For 2025, Intrator received $748,932 salary, a $750,000 bonus, and total summary compensation of $3.454 million. SEC “compensation actually paid” was $146.696 million because of equity-value changes; the proxy explicitly says this is not necessarily compensation earned, realized, or received. Revenue and stock price were the most important performance measures identified. [2026 proxy, “Executive Compensation,” pp. 36–49](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm).

Management owns substantial equity, but its revenue-oriented incentives, multi-class control, and dependence on continuous financing can favor scale and contracted backlog over per-share returns. Whether capital deployment earns more than its full debt, lease, and equity cost remains unproven because cohort returns are undisclosed.

### Governance, ownership, related parties, and reporting

As of the April 15, 2026 proxy record date, executives and directors controlled 72.32% of voting power. Intrator controlled 38.70%, Venturo 20.30%, and McBee 14.59%. Major Class A holders included Magnetar at 17.07% of Class A and 5.34% of voting power, NVIDIA at 10.66% and 3.27%, and Jane Street at 6.53% and 2.00%. Later ownership changes are possible. [2026 proxy, “Security Ownership,” pp. 50–55](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm).

Intrator combines chairman and CEO. Glenn Hutchins serves as lead independent director; the proxy states that a majority of directors and all standing committees are independent. The Class B sunset limits but does not eliminate founder control through 2032.

Material related-party relationships include:

- NVIDIA as supplier, customer, residual-capacity buyer, and shareholder; it invested another $2 billion in January 2026.
- Magnetar as major shareholder, lender, and investor. A $230 million refundable capacity deposit was reclassified as debt; the related balance including premiums was $273 million at December 2025 and carried a 12% return.
- Jane Street as a more-than-5% shareholder, customer, and participant in financing transactions.
- Data-center JV/VIE arrangements with associated leases, financing, guarantees, and capital commitments.

CoreWeave’s disclosure controls remained ineffective at June 30 because of material weaknesses in IT general controls, segregation of duties, and insufficient qualified accounting, finance, and operations personnel. No material misstatement was identified, but remediation testing was expected to continue through 2026. The missing Q3 filing prevents an update. [Q2 Form 10-Q, Item 4, pp. 49–51](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

Deloitte has served as auditor since 2024 and issued an unqualified opinion on the 2025 financial statements. Its critical audit matters were revenue recognition for certain customer arrangements and the consolidation conclusion for a VIE. The proxy reports no accounting disagreement with predecessor auditor RSM. These matters merit attention because reported backlog, revenue credits, VIEs, leases, and financing structures are central to valuation.

### Litigation and regulation

A putative securities class action was filed in the U.S. District Court for New Jersey on January 12, 2026, alleging violations of Exchange Act Sections 10(b) and 20(a) and Rule 10b-5. Related derivative actions were consolidated in New Jersey and stayed pending the securities action; another derivative action was filed in Delaware. Damages are unspecified, no material loss had been accrued at June 30, and the possible loss range could not be estimated. [Q2 Form 10-Q, Note 9, pp. 25–26](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

The business is subject to:

- U.S. advanced-computing, supercomputer, end-user, and end-use export controls.
- Sanctions and anti-boycott rules.
- GDPR, UK GDPR, CCPA and other privacy and data-localization requirements.
- Cybersecurity, government-contracting, critical-infrastructure, workplace-safety, environmental, zoning, and energy rules.
- Evolving regulation of AI models, data centers, power usage, and foreign IaaS customers.

The January 2025 AI Diffusion Rule was rescinded, but current EAR provisions still restrict advanced-computing exports, transfers, and certain IaaS access for model training. Current License Exception AIA includes country, certification, and downstream-use conditions. A 2024 Commerce proposal would require U.S. IaaS customer-identification programs; the primary sources reviewed did not establish a final rule, so its status and compliance cost remain unresolved. [BIS, current EAR Part 740, §740.27 and Supplement 5](https://www.bis.gov/regulations/ear/740); [BIS, current EAR Part 744, §744.23](https://www.bis.gov/regulations/ear/744); [Commerce, proposed IaaS customer-identification rule](https://public-inspection.federalregister.gov/2024-01580.pdf).

No regulatory approval or licence presently grants CoreWeave an exclusive right to serve the AI-compute market.

### Outside evidence and contrary leads

These sources informed questions, not outcomes or assumptions:

- Axios highlighted refinancing and funding pressure. The article’s market-yield and analyst conclusions were not used; the primary filings independently confirm the underlying concern through $46.873 billion of September debt, $846 million of Q3 net interest expense, $1.05–$1.15 billion Q4 interest guidance, and $27.618 billion TTM cash capex. [Axios, “Why CoreWeave’s woes matter to the market,” October 16, 2026](https://www.axios.com/2026/10/16/coreweave-ai-borrowing-yields).
- Tom’s Hardware reported that the CEO said A100 capacity was contracted into 2029. This is a useful lead that older GPUs can retain economic value, but a filed contract, cohort pricing, maintenance costs, and realized margin were not located. It remains unverified for valuation. [Tom’s Hardware, “CoreWeave proves Nvidia’s aging AI GPUs…”](https://www.tomshardware.com/tech-industry/coreweave-ceo-mike-intrator-says-it-has-signed-an-a100-contract-running-into-2029).
- G2 lists only 21 reviews specifically for CoreWeave, too few and selection-biased to establish brand or service quality. A Reddit customer thread includes both good performance/support reports and reports of downtime or weak support. Anonymous employee comments range from talented and demanding to micromanaged and poor work-life balance. These are anecdotes, not sourced facts about retention or execution. [G2 CoreWeave seller page](https://www.g2.com/sellers/coreweave); [Reddit customer discussion](https://www.reddit.com/r/cloudcomputing/comments/1jg92iy/any_dev_or_user_experience_with_coreweave_or/); [Reddit employee-culture discussion](https://www.reddit.com/r/CRWV/comments/1uo6swe/anybody_know_what_the_work_culture_is_like_at/).
- CoreWeave’s own status page showed recent storage-service degradation in US-EAST-13 and US-EAST-04. This confirms that availability risk is operationally real, but it does not disclose affected revenue, SLA credits, or customer churn. [CoreWeave status page, active incidents retrieved November 11, 2026](https://status.coreweave.com/).

## Competitive-advantage assessment

No **structural** moat demonstrably operating beyond forecast year ten is established. The defensible advantages found are contractual or tied to currently controlled sites and therefore time-boxed.

The principal erosion channels are:

- contract expiry, delivery failure, availability credits, or customer renegotiation;
- hyperscaler and specialist capacity additions;
- customers’ own infrastructure and alternative accelerators;
- NVIDIA and data-center supplier power;
- GPU obsolescence and workload-efficiency improvements;
- inability to finance contracted infrastructure economically;
- power or construction delays; and
- export, privacy, energy, or AI-rule changes.

## Required closing tables

### Baseline

Amounts are USD millions. Working-capital investment uses cash use as positive; negative values mean working capital supplied cash.

| Line | Latest fiscal year: 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 5,131 [F] | 8,314 [F] | 3,559 [F] | **9,886 [D]** |
| Net income attributable to common, diluted | (1,223) [F] | (2,075) [F] | (771) [F] | **(2,527) [D]** |
| Depreciation and amortization | 2,454 [F] | 4,429 [F] | 1,633 [F] | **5,250 [D]** |
| Cash capital expenditures | 10,309 [F] | 23,558 [F] | 6,249 [F] | **27,618 [D]** |
| Working-capital investment | (632) [D] | (1,623) [D] | 215 [D] | **(2,470) [D]** |
| Stock-based compensation | 630 [F] | 478 [F] | 473 [F] | **635 [D]** |
| Operating income | (46) [F] | 14 [F] | 44 [F] | **(76) [D]** |
| Cost of revenue | 1,453 [F] | 2,778 [F] | 944 [F] | **3,287 [D]** |
| Net borrowing | 8,430 [D] | 19,485 [D] | 4,538 [D] | **23,377 [D]** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Existing customer take-or-pay commitments | Switching costs and lock-in | Captive revenue, customer-financed construction through prepayments, and reduced near-term utilization risk | Binding one-to-six-year reserved-capacity contracts, migration time, workload integration, prepaid balances, and customer-specific clusters | Each contract’s expiry; termination for breach; delivery failure; service-availability credits; latest major disclosed commitments end in 2032 | **Time-boxed** |
| NVIDIA residual-capacity order | Switching costs and lock-in | Contracted buyer for qualifying residual unsold capacity, reducing utilization risk | $6.3bn binding order under the MSA through April 13, 2032, subject to contractual delivery and availability | April 13, 2032; earlier breach or insolvency termination; failure to deliver qualifying capacity | **Time-boxed** |
| Installed active power and committed site/interconnection rights | Cornered resource | Ability to offer large clusters sooner than an entrant starting without powered sites; prospective benefit for contracted but inactive capacity | More than 1.7 GW already active plus leases, power agreements, interconnections, fit-outs, and site commitments that take time and capital to reproduce | Lease or power-right expiry; utility or landlord non-delivery; technology obsolescence; competing capacity additions; failure to finance or commission the remaining capacity | **Time-boxed**; prospective for the approximately 2.9 GW not yet active |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| MLPerf results, Vera Rubin deployment, ClusterMAX ratings, speed and flexibility | Product merit; no barrier shown that prevents imitation or use of the same NVIDIA stack | Execution, pricing, retention, and outcome probability |
| First-to-market access to new NVIDIA hardware | Head start; hyperscalers and other customers can obtain subsequent allocations | Timing of capacity delivery and outcome probability |
| 52 data centers, 1.7 GW active power, growth, gross margin, and $132.5bn backlog | Result mistaken for cause; the relevant barriers are site rights and binding contracts, assessed separately | Capacity, revenue conversion, funding need, and risk |
| 4.6 GW contracted power and 1.3 GW international contracted power | Contingent or unproven until commissioned and matched with economic customer demand | Execution and funding requirements |
| Weights & Biases and full-stack platform breadth | Product merit/capability claim; no disclosed cross-sell, retention uplift, network effect, or comparative margin | Unit economics and outcome probability |
| Weights & Biases experiment data | No evidence that customer data is reusable to improve the product or unavailable to rivals; much data is private to each customer | Nowhere as a moat; possible future product capability |
| NVIDIA partnership, equity ownership, and GPU supply | Support rivals can obtain and a source of supplier dependence; only the residual order is separately classified as a moat | Supplier risk, funding, and outcome probability |
| Solidigm priority access and other supplier partnerships | No demonstrated exclusivity or economic benefit rivals cannot obtain | Supply-chain execution |
| AI demand, inference growth, and total-addressable-market claims | Market opportunity, which attracts hyperscalers, specialist entrants, and capital | Industry growth and outcome probability |
| Capex scale, engineering talent, culture, and R&D | Capability claim without disclosed comparative unit-cost, yield, or quality advantage | Execution and operating cost |
| Reported gross margin and adjusted EBITDA | Result mistaken for cause; adjusted EBITDA omits required asset depreciation | Unit economics and normalization |
| Existing scale as a cost advantage | No comparative cost per GPU-hour, MW, token, or workload proving a lower protected unit cost | Unit economics; no terminal moat |
| Efficient scale | The market is large and expanding, supporting hyperscalers and multiple specialists rather than deterring entry | Industry structure |
| Financing platform and asset-backed borrowing | No structural funding advantage; debt and leases carry substantial rates and require continued market access | Funding risk and owner-cash bridge |
| Customer prepayments and recurring revenue | Cushion and contract feature, not a separate barrier beyond the contracts already classified | Working capital, liquidity, and demand visibility |
| Diversification across sites and customers | Cushion; lowers single-point failure but does not block competition | Operational risk |
| Patents, trade secrets, and proprietary software | No issued patent portfolio or measurable protected economic exclusivity identified; pending IP is contingent | Outcome probability until issued and shown economically material |
| Brand and trust | No measured price premium or statistically credible preference evidence | Nowhere as a current moat |
| Network effects | No evidence that each additional customer or developer increases value for other users in a way rivals cannot reproduce | Nowhere as a current moat |
| Regulatory standing | Ordinary compliance is required, but no exclusive licence, approval, reimbursement position, or standard-of-care status exists | Compliance cost and risk |
| Customer names and “9 of 10 foundation model providers” | Result mistaken for cause; customer concentration can also increase bargaining risk | Customer concentration and commercial validation |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is unlevered return on a deployed MW or customer contract after all capex, power, rent, support, and residual-value effects? | Only approximately $40m annualized revenue/MW for recent short contracts is disclosed; no cost, utilization, or cohort return. [September 2026 424B5, “Recent Developments”](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm) | Cohort capex/MW, utilization, price, power/rent/maintenance, SLA credits, renewal price, and realized GPU residual value |
| Can the company fund delivery and debt service without permanently increasing leverage or dilution? | September debt was $46.873bn; TTM cash capex $27.618bn; Q3 interest was $846m; Q4 interest guidance is $1.05–$1.15bn. Q3 release lacks maturity detail. | Filed September debt note; committed funding and prepayment schedule; cash capex and lease schedule by contract; refinancing terms; covenant headroom |
| What are September customer and receivable concentrations? | Q2 top three were 72% of revenue and two customers were 64% of receivables; FY2025 Microsoft was 67% of revenue. | Q3 Form 10-Q Note 2 with identities or consistent concentration tables and subsequent collection data |
| How firm is $132.5bn of backlog relative to GAAP RPO? | June RPO was $103.7bn; September backlog adds management-estimated amounts subject to delivery and availability. | September RPO, variable-consideration assumptions, prepayments, cancellation/termination terms, SLA-credit history, and delivery schedule |
| What is the actual economic life and recontracting value of each GPU generation? | Accounting life is six years; an outside report attributes an A100-through-2029 statement to the CEO, but no cohort economics are filed. | Contracted and realized price/utilization by GPU generation, maintenance cost, disposals, impairment history, and residual value |
| Will the approximately 2.9 GW gap between contracted and active power be commissioned on time and within contracted economics? | More than 4.6 GW contracted versus more than 1.7 GW active; June disclosures included 748 MW of specific undelivered site capacity and large lease/equipment commitments. | Quarterly site-level MW commissioned, cost/MW, delay history, utility milestones, customer delivery dates, and penalties |
| Are current contracts long enough to cover the assets and leases used to serve them? | Weighted-average customer contract duration was about five years; data-center leases commonly run five to fifteen years and uncommenced leases seven to sixteen years. | Asset- and site-level matching of contract cash flows, debt amortization, lease term, hardware life, and renewal commitments |
| Are the internal-control material weaknesses remediated? | Controls were ineffective at June 30 due to ITGC, segregation-of-duties, and staffing weaknesses; Q3 update is unavailable. | Filed Q3 controls disclosure and the 2026 Form 10-K management and auditor ICFR assessments |
| Does Weights & Biases produce measurable cross-selling, retention, or higher-margin revenue? | $1.029bn purchase price, $793m goodwill, and results described as immaterial after acquisition. | W&B revenue, gross margin, retention, cross-sell, customer overlap, and acquisition-cohort return |
| Does the NVIDIA relationship create durable benefit or circular concentration? | NVIDIA is sole GPU source under current customer requirements, 17% of FY2025 purchases, shareholder, customer, and $6.3bn residual buyer. | Independent-customer utilization, contract margin, GPU purchase terms, residual-order usage, and customer demand excluding NVIDIA |
| What dilution occurred after July 31? | Exact basic count was 551.537m; Q3 weighted average was 559m; a 35m-share ATM was authorized; convertible and award balances changed. | Q3 cover-page count, ATM sales, updated award roll-forward, option exercise data, and convertible-note if-converted shares |
| What is the outcome and quantified exposure of the securities and derivative litigation? | Unspecified damages, no accrual, and no estimable range at June 30. [Q2 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | Court rulings, amended complaints, settlement demands, insurance coverage, and an estimable loss range |
| How will current export and IaaS identification rules affect international deployment? | Current EAR controls apply to advanced compute and certain IaaS model training; the 2024 customer-identification rule located remains a proposal. | Final regulations, licences, customer screening requirements, restricted-country revenue/capacity, and compliance-cost disclosure |