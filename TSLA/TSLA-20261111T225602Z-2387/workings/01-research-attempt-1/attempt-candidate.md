# TSLA — research stage

All monetary figures are USD millions unless stated otherwise. Labels: **Fact** = directly sourced; **Derived** = reproduced from cited inputs; **Judgment** = analytical choice. No market quote, analyst estimate, price target, reverse DCF, outcome, or probability is used.

## Valuation date and security

- **Valuation date:** November 11, 2026, America/Chicago, obtained with PowerShell `Get-Date` at 17:11:14 CST.
- **Security:** Tesla, Inc. common stock, ticker **TSLA**, listed on the **Nasdaq Global Select Market**. Tesla is a Texas corporation. The cover page identifies one publicly traded common class; each common share has one vote. Preferred stock is authorized but none was outstanding. **Fact.** [Tesla, Form 10-Q for September 30, 2026, cover and p. 4](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm); [Tesla, 2026 Proxy Statement, “Questions and Answers”](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm). Retrieved November 11, 2026, 17:16 CST.
- The latest substantive financial filing was the September 2026 Form 10-Q, filed October 22, 2026. Subsequent filings through November 11 were proxy-soliciting materials rather than newer financial statements. **Fact.** [SEC, Tesla filing history](https://www.sec.gov/edgar/browse/?CIK=1318605). Retrieved November 11, 2026, 17:16 CST.

## Source and calculation basis

The five-year history comes from Tesla’s audited 2025 and 2023 Forms 10-K, which together contain fiscal 2021–2025 comparative statements, cross-checked against Tesla’s operational updates and the 2021 Form 10-K. The latest interim period comes from the September 2026 Form 10-Q.

Principal sources:

- [Tesla, 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), cover; financial statements pp. 4–9; Notes 2–13 pp. 13–29; MD&A pp. 30–39; controls and Item 5 pp. 40–41. Retrieved November 11, 2026, 17:16 CST.
- [Tesla, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm), Item 1 pp. 1–10; risk factors; audited statements pp. 46–53; Notes 2–17 pp. 54–93. Retrieved November 11, 2026, 17:16 CST.
- [Tesla, 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828024002390/tsla-20231231.htm), audited statements, cash-flow statement, Notes 7, 14 and 19. Retrieved November 11, 2026, 17:16 CST.
- [Tesla, 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1318605/000095017022000796/tsla-20211231.htm), audited statements and restructuring/digital-asset notes. Retrieved November 11, 2026, 17:16 CST.
- [Tesla, 2026 Q3 Update, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm), pp. 3–9 and 27–28. Retrieved November 11, 2026, 17:16 CST.
- [Tesla, 2025 Q4 and full-year update](https://ir.tesla.com/_flysystem/s3/sec/000162828026003837/tsla-20260128-gen.pdf), pp. 4–14 and 24–28. Retrieved November 11, 2026, 17:16 CST.
- [Tesla, 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm), pp. 7–23, 39–64 and beneficial-ownership section. Retrieved November 11, 2026, 17:16 CST.

The calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261111T225602Z-2387/workings/01-research-baseline.ps1). The script first verifies decimal arithmetic with `100 × 1.10 × 1.10 = 121.00`.

## Baseline inputs

### TTM bridge and owner cash flow

TTM equals fiscal 2025 plus the nine months ended September 2026 less the nine months ended September 2025. Every TTM result was recalculated line by line.

Working-capital investment includes cash-flow-statement changes in receivables, inventory, operating-lease vehicles, prepaid/other assets, accounts payable/accrued liabilities and deferred revenue. A negative investment denotes a cash source.

The filing’s reported noncash line is “depreciation, amortization and impairment”; Tesla does not disclose a fully separable consolidated D&A-only amount for these periods. Therefore the baseline uses that exact filing line and later normalization must avoid treating identified impairments as recurring D&A.

Raw, unnormalized TTM owner cash flow is:

\[
3{,}218 + 6{,}704 - 15{,}407 - (-4{,}154) + 1{,}486 = 155
\]

This follows the required owner-cash-flow bridge. SBC is already included in net income and is not added back. **Derived.**

The result is unusually dependent on a $4.154 billion working-capital cash source and $1.486 billion of net borrowing. It is not normalized earning power.

### Five-year history

| Fiscal year | Gross margin | Operating margin | Common NI margin | Automotive-and-services segment gross margin | Energy gross margin | Capex / revenue | D&A and impairment / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 25.28% | 12.12% | 10.25% | 26.91% | (4.63%) | 12.10% | 5.41% | (1.24%) | 3.94% |
| 2022 | 25.60% | 16.76% | 15.41% | 26.52% | 7.37% | 8.79% | 4.60% | 4.56% | 1.92% |
| 2023 | 18.25% | 9.19% | 15.50% | 18.21% | 18.91% | 9.20% | 4.82% | 2.32% | 1.87% |
| 2024 | 17.86% | 7.24% | 7.26% | 16.91% | 26.17% | 11.61% | 5.49% | (0.08%) | 2.05% |
| 2025 | 18.03% | 4.59% | 4.00% | 16.20% | 29.77% | 8.99% | 6.48% | (0.68%) | 2.98% |

**Derived** from the audited statements. Negative working-capital investment represents a source of cash. The 2023 net margin is not comparable because it includes a $6.54 billion tax-valuation-allowance release. [Tesla 2025 Form 10-K, pp. 50 and 53, Notes 16–17](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Tesla 2023 Form 10-K, statements and Note 14](https://www.sec.gov/Archives/edgar/data/1318605/000162828024002390/tsla-20231231.htm). Retrieved November 11, 2026, 17:16 CST.

Important historical findings:

- Automotive-and-services gross margin fell from 26.9% in 2021 to 16.2% in 2025, while energy gross margin rose from negative 4.6% to 29.8%. **Derived.**
- Common net income declined from $14.997 billion in 2023 to $3.794 billion in 2025, with 2023 materially inflated by the deferred-tax benefit. **Fact.**
- Five-year capex totaled $42.445 billion. **Derived.**
- SBC rose to $2.825 billion in 2025 and $4.300 billion TTM, but remains an expense in owner cash flow. **Fact/derived.**
- Tesla does not disclose segment assets, segment capex or complete segment working capital. Reliable automotive and energy ROIC therefore cannot be established from public filings. **Limitation.**

### Current guidance

Tesla gave no numerical 2026 delivery, revenue or earnings guidance. Its September 2026 10-Q says:

- deliveries and deployments depend on demand, supply-chain readiness and decisions between customer sales and Tesla-owned fleets;
- the company intends to maximize existing factory utilization;
- 2026 capex is expected to exceed **$20 billion**, driven by compute/data centers, manufacturing and R&D lines, company-operated SI assets, service and charging infrastructure.

**Fact.** [Tesla 2026 Q3 Form 10-Q, “2026 Outlook—Cash Flow and Capital Expenditure Trends,” pp. 32 and 38](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm); [Q3 Update, p. 9](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm). Retrieved November 11, 2026, 17:16 CST.

### Non-recurring, unusual and non-operating items

Amounts are pretax unless identified as tax items. Inventory write-downs and foreign-exchange effects recur; they are disclosed because their magnitude and volatility matter, not because they should automatically be removed.

| Period | Item and amount | Financial-statement location | Treatment for later normalization |
|---|---|---|---|
| 2021 | $27 net digital-asset gain: $101 impairment less $128 realized gain | Restructuring and other | Non-operating and non-recurring |
| 2021 | $140 inventory and purchase-commitment write-down, including $106 inventory write-down | Cost of revenue/CFO reconciliation | Recurring risk; normalize only if demonstrably abnormal |
| 2022 | $176 restructuring and other: $204 digital impairment less $64 realized gain plus $36 employee termination cost | Restructuring and other | Digital component non-operating; termination component non-recurring |
| 2022 | $177 inventory and purchase-commitment write-down, including $144 inventory write-down | Cost of revenue/CFO reconciliation | Recurring risk |
| 2023 | $6.54 billion deferred-tax valuation-allowance release | Income-tax benefit | Non-recurring; $5.93 billion related to future-period DTAs |
| 2023 | $463 inventory and purchase-commitment write-down | Cost of revenue/CFO reconciliation | Recurring risk |
| 2024 | $684 restructuring charge; Tesla specifically explains $583 of termination costs, leaving $101 not separately described | Restructuring and other | Non-recurring; disclosure gap on $101 |
| 2024 | $589 digital-asset fair-value gain | Other income | Non-operating |
| 2024 | $335 inventory and purchase-commitment write-down | Cost of revenue/CFO reconciliation | Recurring risk |
| 2025 | $494 restructuring charge; $390 attributed to AI-chip design convergence, supercomputer assets and contract/employee termination, leaving $104 not separately described | Restructuring and other | Non-recurring; disclosure gap on $104 |
| 2025 | $68 digital-asset loss | Other expense | Non-operating |
| 2025 | $362 inventory and purchase-commitment write-down | Cost of revenue/CFO reconciliation | Recurring risk |
| 2025 | Directors paid Tesla $277 and Tesla paid $176 of related legal fees, a net $101 financing cash inflow; returned awards also caused a $31 SBC reversal | Financing cash flow and litigation note | Settlement cash is outside operating earnings; $31 lowered reported expense |
| TTM | $162 restructuring expense | FY25 + 9M26 − 9M25 | Non-recurring |
| TTM | $447 net IEEPA tariff-refund benefit: $526 energy cost reduction + $260 auto cost reduction − $339 passed to energy customers | Cost of revenue and energy revenue | Non-recurring |
| TTM | $274 California DTA valuation-allowance release | Income tax | Non-recurring tax benefit |
| TTM | $863 unrealized SpaceX investment gain | Other income | Non-operating |
| TTM | $353 digital-asset fair-value loss | Other expense | Non-operating |
| TTM | $279 inventory/commitment write-down | Cost of revenue/CFO reconciliation | Recurring-risk item |
| TTM | $1.193 billion unrealized foreign-exchange loss | Other expense/CFO reconciliation | Volatile recurring exposure, not a strict one-off |

**Facts and derived TTM amounts.** [Tesla 2026 Q3 Form 10-Q, cash flows p. 9 and Notes 10–11 pp. 24–25](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm); [Tesla 2025 Form 10-K, pp. 40, 53, 69, 89 and 93](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Tesla 2023 Form 10-K, pp. 39, 53, 72 and Note 19](https://www.sec.gov/Archives/edgar/data/1318605/000162828024002390/tsla-20231231.htm). Retrieved November 11, 2026, 17:16 CST.

### Balance sheet, debt and excess assets

At September 30, 2026:

| Item | Amount | Classification |
|---|---:|---|
| Cash and short-term investments | $45,447 | Fact |
| Less insurance-restricted short-term investments | $(231) | Fact |
| Accessible cash and investments | $45,216 | Derived |
| Less minimum operating balance | $(10,000) | Judgment |
| Excess cash and investments | $35,216 | Derived |
| SpaceX investment | $2,865 | Fact; separately valued asset |
| Digital assets | $962 | Fact; separately valued asset |
| Total excess and separately valued assets | $39,043 | Derived |
| Restricted cash | $1,153 | Fact; excluded |
| Debt carrying amount | $9,267 | Fact |
| Finance-lease liabilities | $256 | Fact; separate from debt |

The $10 billion operating-cash floor is a **judgment**, not company guidance. It equals 1.16 months of TTM revenue and is only 56.5% of Tesla’s lowest year-end cash-and-investment balance during 2021–2026. Historical balances were $17.707 billion in 2021, $22.185 billion in 2022, $29.094 billion in 2023, $36.563 billion in 2024, $44.059 billion in 2025 and $45.447 billion in September 2026. This is intended as a conservative minimum required to fund payroll, inventories, global settlements and volatile capital spending; later stages should test it.

Tesla held $5.97 billion in foreign currencies, principally euros and Chinese yuan. The filing does not establish that these balances are trapped, so they remain included. Restricted cash and insurance-restricted investments are excluded. **Fact/judgment.** [Tesla 2026 Q3 Form 10-Q, pp. 13, 16 and 38](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm); [Tesla 2025 full-year update, p. 5](https://ir.tesla.com/_flysystem/s3/sec/000162828026003837/tsla-20260128-gen.pdf). Retrieved November 11, 2026, 17:16 CST.

Debt principal and maturities:

| Debt | Principal | Current carrying amount | Long-term carrying amount | Contractual maturity |
|---|---:|---:|---:|---|
| Automotive asset-backed notes | $2,665 | $1,241 | $1,414 | September 2027–June 2035 |
| China working-capital facility | $5,966 | — | $5,966 | October 2026–September 2027 |
| Energy asset-backed notes | $651 | $70 | $574 | June 2050–May 2052 |
| Other recourse debt | $2 | — | $2 | March 2030–January 2031 |
| **Total debt** | **$9,284** | **$1,311** | **$7,956** | — |

The China facility is classified long term because Tesla states it has the intent and ability to refinance it. All but $2 million of principal is non-recourse to Tesla’s general assets. Tesla also had undrawn $20 billion term and $10 billion revolving facilities; those commitments are funding capacity, not debt outstanding. **Fact.** [Tesla 2026 Q3 Form 10-Q, Note 8, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Retrieved November 11, 2026, 17:16 CST.

### Shares

- Cover-page shares outstanding on October 15, 2026: **3,952.758 million**. **Fact.**
- Q3 basic weighted shares: **3,240 million**.
- Incremental dilutive awards included in EPS: **301 million**.
- Baseline diluted share count: **3,541 million**. **Fact and derived sum.**
- An additional 17 million awards were anti-dilutive in Q3 and are excluded from the baseline.
- The legal outstanding count includes **423.744 million** restricted shares from the 2025 CEO Performance Award. None of its 12 tranches had been earned. The shares are voted proportionately through an irrevocable proxy and are excluded from diluted EPS until earned. They are therefore excluded from the baseline diluted count but remain scenario-specific potential dilution equal to approximately **12.0%** of the baseline count. **Fact/derived.**

This treatment reconciles the otherwise large difference between legal shares and diluted EPS shares and avoids counting the unearned award as both present and future dilution. [Tesla 2026 Q3 Form 10-Q, cover and Note 4 pp. 12–13](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm); [Tesla 2026 Proxy Statement, “Security Ownership” and CEO award tables](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm). Retrieved November 11, 2026, 17:16 CST.

## Company investigation

### Business model

Tesla reports two segments.

**Automotive and services**

Tesla designs, manufactures, sells and leases battery-electric vehicles. It generally sells directly through its website and company locations rather than franchised dealers.

- Automotive sales revenue is recognized on cash and financed deliveries and includes connectivity, FSD-related access and maintenance, OTA updates and certain Supercharging benefits.
- Regulatory-credit revenue is earned through negotiated arrangements with other manufacturers. It is exposed to regulatory change: Tesla reversed $475 million of previously recognized credit revenue in the first nine months of 2026.
- Leasing includes direct operating leases and sales-type lease revenue. Typical operating leases are up to 48 months.
- Services and other includes used vehicles, non-warranty repair and collision work, paid Supercharging, insurance, parts and merchandise.
- Owners can buy software features or subscriptions through the vehicle or Tesla app. Tesla was transitioning FSD access toward monthly subscriptions in 2026.
- Robotaxi currently uses Tesla vehicles, including Cybercab in Austin, but its economics are not separately reported.

**Energy generation and storage**

- Powerwall is sold or leased to residential and smaller commercial customers.
- Megapack is sold to commercial, industrial, utility and generation customers, often in large projects governed by billing and delivery milestones, capacity reservations and performance guarantees.
- Solar is sold directly and through partners. Under power-purchase agreements, customers pay a predefined rate for electricity actually generated.
- Autobidder and Powerhub provide dispatch and optimization software.
- Long-term unsatisfied energy performance obligations were $10.73 billion at September 30, 2026, of which $4.80 billion was expected within 12 months. This is contracted revenue, not profit, and is exposed to project execution, tariffs and incentive changes.

**Facts.** [Tesla 2025 Form 10-K, Item 1 pp. 1–10 and revenue-recognition notes](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Tesla 2026 Q3 Form 10-Q, Note 1 pp. 10–12](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Retrieved November 11, 2026, 17:16 CST.

TTM segment revenue was approximately $91.305 billion for automotive/services and $12.265 billion for energy; energy was 11.8% of total revenue. **Derived.**

The few owner-cash-flow drivers are:

1. Vehicle cash deliveries, average selling price and cost per delivered vehicle.
2. Regulatory-credit revenue and FSD/software attachment.
3. Energy GWh deployed, project pricing, battery cost and warranty/performance obligations.
4. Service and charging utilization and gross margin.
5. Capex required for factories, compute, batteries, charging, fleet and robotics.
6. SBC and other operating-expense growth.
7. Working-capital timing, particularly supplier payables, inventory and customer prepayments.
8. Debt raised to finance vehicle leases, energy receivables and the expanded investment program.

### Industry and competitors

#### Vehicles

The vehicle industry combines high fixed investment, long product cycles, safety regulation and large working-capital needs with intense price and model competition. Those requirements impede small-scale entry, but the presence of 630 BEV models in 2025 demonstrates that they have not created efficient-scale protection for Tesla.

The IEA reports that global electric-car sales exceeded 20 million in 2025 and that 65% were BEVs. Chinese-headquartered manufacturers represented more than half of global BEV sales. Model Y represented nearly 8% and Model 3 3.6% of global BEV sales. Tesla’s 1.636 million 2025 deliveries divided by the approximate 13 million global BEV total gives a rough 12.6% share; this is only a proxy because Tesla deliveries and IEA registrations are not identical measures. **Fact/derived.** [IEA, *Global EV Outlook 2026*, “Trends in electric cars,” Electric car sales and model availability](https://www.iea.org/reports/global-ev-outlook-2026/trends-in-electric-cars). Retrieved November 11, 2026, 17:16 CST.

Tesla deliveries fell 9.5% from 1.809 million in 2023 to 1.636 million in 2025. **Derived.** The principal competitors are BYD and other Chinese manufacturers, Volkswagen Group and its brands, and large incumbent and emerging automakers across BEV, plug-in hybrid and conventional vehicles. Ride-hailing, public transport and retention of existing vehicles are substitution threats.

Comparative 2025 economics are not directly equivalent but show the competitive range:

| Company | Volume | Revenue | Gross margin | Operating/net margin | Comparability limitation |
|---|---:|---:|---:|---:|---|
| Tesla | 1.636m deliveries | $94.827bn | 18.0% | 4.6% operating; 4.0% common NI | Includes energy and services |
| BYD | More than 4.6m NEVs, including PHEVs | RMB803.965bn | 17.7% derived | 4.1% common NI derived | Includes batteries/electronics and mixed powertrains |
| Volkswagen Group | 8.984m vehicles, including 0.983m BEVs | €321.9bn | 15.9% | 2.8% operating | Includes ICE, commercial vehicles and financial services |

[BYD, investor-relations financial summary, 2025 table](https://www.bydglobal.com/cn/investor-relations?scroll=true); [Volkswagen Group, 2025 Annual Report, “Deliveries”](https://annualreport2025.volkswagen-group.com/group-management-report/business-development/deliveries.html) and [“Results of Operations”](https://annualreport2025.volkswagen-group.com/group-management-report/results-of-operations-financial-position-and-net-assets/results-of-operations.html). Retrieved November 11, 2026, 17:16 CST.

#### Energy storage

Tesla competes with Sungrow, BYD, CRRC, Huawei, HyperStrong, Envision, NextEra and many regional integrators, plus utilities and substitute generation/grid investments.

Outside-industry research from Wood Mackenzie ranks Tesla and Sungrow first and second globally in 2025, with BYD third, but says the top three’s combined share fell to 30% and Chinese integrators captured 76%. This is a practitioner estimate, not a primary regulatory dataset, and ranking methodology can differ by AC/DC scope and project definition. It is useful evidence of fragmented, price-competitive supply rather than proof of a durable Tesla moat. [Wood Mackenzie, “Chinese integrators capture 76% of global BESS market,” June 29, 2026](https://www.woodmac.com/press-releases/2026-bess-market-share-chinese-integrators-76-percent-global-dominance-2025/). Retrieved November 11, 2026, 17:16 CST.

### Customers and suppliers

**Customers**

Vehicle purchasers are numerous consumers and fleet customers; Tesla does not report a vehicle-customer sales concentration. The direct model removes the dealer intermediary but leaves Tesla responsible for delivery, service and parts capacity.

Energy customers have greater contract-specific bargaining power because projects use negotiated milestones, reservations and guarantees. The 2026 tariff refund demonstrates this: $339 million of Tesla’s tariff recovery was contractually passed to energy customers.

SpaceX is a significant related-party customer:

- 9M26 Megapack revenue: $626 million.
- Associated cost: $478 million.
- Derived gross margin: 23.6%.
- September 2026 receivable: $729 million, including $588 million for undelivered Megapacks.
- Deferred revenue: $648 million.
- SpaceX receivable was 15.7% of Tesla’s total receivables. Tesla separately disclosed that one customer exceeded 10% of receivables but did not expressly identify that customer; SpaceX is the evident inference, not a stated fact.

[Tesla 2026 Q3 Form 10-Q, Notes 2 and 13 pp. 13 and 27](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Retrieved November 11, 2026, 17:16 CST.

**Suppliers**

Tesla uses hundreds of suppliers, including single-source suppliers. Battery cells remain the critical dependency: Tesla identifies Panasonic and CATL and states that it has fully qualified only a very limited number of cell suppliers, with limited ability to switch. Lithium, nickel and other input prices are volatile. Tesla’s internal cells, refining and cathode projects may reduce dependence, but their cost and yield advantages are not yet established in the filings. **Fact.** [Tesla 2025 Form 10-K, risk factors, “access to battery cells”](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm). Retrieved November 11, 2026, 17:16 CST.

Tesla’s Q3 update says battery availability remained a constraint on vehicle volume. That is a company statement, not independently verified supply data. [Tesla Q3 Update, pp. 3 and 7](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm).

### Unit economics

#### Automotive-sales proxy

This divides automotive-sales revenue and cost—excluding credits and leasing—by total deliveries less operating-lease deliveries.

| Year | Cash-delivery proxy | Revenue per delivery | Cost per delivery | Gross profit per delivery |
|---|---:|---:|---:|---:|
| 2021 | 875,310 | $50,411 | $37,033 | $13,378 |
| 2022 | 1,266,269 | $53,077 | $39,169 | $13,908 |
| 2023 | 1,736,355 | $45,215 | $37,504 | $7,710 |
| 2024 | 1,729,223 | $41,915 | $35,779 | $6,136 |
| 2025 | 1,594,512 | $41,280 | $35,288 | $5,992 |

**Derived.** This is not a pure vehicle-manufacturing unit margin: revenue includes connectivity and software, delivery mix changes, and sales-type leases may differ from the proxy. Nevertheless, the decline from roughly $13.9 thousand to $6.0 thousand per delivery demonstrates that lower selling price/mix and incentives have outrun cost reductions since 2022.

#### Energy deployment proxy

| Year | Storage deployed | Revenue per GWh | Gross profit per GWh |
|---|---:|---:|---:|
| 2021 | 4.0 GWh | $697.25m | $(32.25)m |
| 2022 | 6.5 GWh | $601.38m | $44.31m |
| 2023 | 14.7 GWh | $410.54m | $77.62m |
| 2024 | 31.4 GWh | $321.21m | $84.08m |
| 2025 | 46.7 GWh | $273.47m | $81.41m |

**Derived.** Energy revenue includes solar, leasing and software, so it is not pure Megapack revenue per GWh. The falling revenue proxy may reflect price, product and contract mix; the relatively stable 2024–2025 gross profit per GWh is more constructive but does not prove a protected price or cost advantage.

#### Warranty and capital requirements

At September 2026, the warranty reserve was $10.138 billion. During 9M26 Tesla incurred $1.614 billion of warranty costs, recorded $1.631 billion of new provision and increased the liability for pre-existing warranties by $1.514 billion. The pre-existing adjustment was 93.8% of costs incurred. It includes expirations and foreign exchange and therefore is not automatically an adverse claims revision, but its size makes warranty development a decisive diligence item. **Fact/derived.** [Tesla 2026 Q3 Form 10-Q, Note 2, pp. 13–14](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

Public filings do not allocate PP&E and other operating assets sufficiently by product or segment. A defensible vehicle-, FSD-, Robotaxi- or Megapack-level return on invested capital cannot yet be calculated. The observable substitutes are per-unit gross profit, asset intensity, capex/revenue and utilization.

### Management and capital allocation

- Elon Musk has been CEO since 2008 and also leads SpaceX and other ventures; Tesla identifies dependence on his services and the fact that he does not devote full time to Tesla as risks.
- Vaibhav Taneja has been CFO since August 2023 after serving in accounting and controller roles since 2017.
- Tom Zhu has been Senior Vice President, APAC and Global Vehicle Manufacturing since June 2025 and previously led the Shanghai factory.
- Executive incentives are heavily equity based. The 2025 CEO award has 12 market-capitalization and operational tranches; none was earned at the proxy date.
- Tesla recognized $802 million of CEO-award SBC in 9M26 and had $9.74 billion of unrecognized expense for the milestone it considered probable. Potential unrecognized expense for milestones not considered probable was $105.82–$120.37 billion. These amounts will affect later accounting earnings if milestones become probable. **Fact.**

[Tesla 2026 Proxy Statement, executive biographies and compensation tables](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm); [Tesla 2026 Q3 Form 10-Q, Note 9, p. 23](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Retrieved November 11, 2026, 17:16 CST.

Capital allocation evidence:

- Five-year capex was $42.445 billion; 2026 capex is guided above $20 billion.
- Tesla has never paid a cash dividend and reported no 2025 issuer repurchases.
- Tesla invested $2.002 billion in SpaceX stock in March 2026; fair value reached $2.865 billion by September, producing an $863 million unrealized gain.
- Tesla acquired assets of an unnamed SI-hardware company for $1.95 billion in Tesla stock and awards. Of that amount, $1.73 billion is conditional on service or performance and $222 million was assigned to a patent/developed-technology intangible. No related SBC had been recognized because the conditions were considered improbable.
- Net debt issuance less repayment was $40 million in 2025 and $880 million in 9M26. The large 2026 facilities materially expand available funding.
- Automotive unit economics and operating margin deteriorated while energy profitability expanded. Raw TTM owner cash flow was only $155 million after capex and net borrowing, despite favorable working-capital timing.

The record therefore demonstrates willingness and ability to reinvest, but not yet the return on the current compute, autonomy, robotics, battery and fleet program. That return is an open question, not an assumed capability.

### Governance and ownership

- Tesla has a single common class with one vote per share, not a dual-class structure.
- The board has nine directors in three staggered classes. Kimbal Musk, the CEO’s brother, is a director.
- The 2026 proxy reports Elon Musk beneficially owning 699.581 million shares, or 19.8%; Vanguard was reported at 210.797 million, or 5.3%. The 423.744 million unearned 2025 CEO shares are omitted from Musk’s beneficial ownership and voted proportionately.
- Directors and executive officers as a group were reported at approximately 20%.
- Tesla’s special committee of disinterested directors is exploring a deeper relationship with SpaceX, potentially including a business combination. No transaction is assured, and any agreed transaction may require shareholder approval.
- SpaceX sales, receivables and Tesla’s investment create material related-party conflicts requiring independent process scrutiny.
- PwC has audited Tesla since 2005. It issued unqualified opinions on the 2025 financial statements and internal control, and management reported effective controls through September 2026. Tesla reported no accountant disagreements or material control change. **Fact.**

[Tesla 2026 Proxy Statement, board, ownership and audit sections](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm); [Tesla 2025 Form 10-K, pp. 46–48 and 94](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Tesla 2026 Q3 Form 10-Q, Item 5 p. 41](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Retrieved November 11, 2026, 17:16 CST.

### Litigation and regulation

Material matters include:

- **FSD traffic violations:** NHTSA’s PE25-012 concerns red-light, wrong-way and improper-lane behavior with FSD engaged. It describes FSD as SAE Level 2 requiring continuous supervision. At opening, NHTSA identified 14 crashes, 23 injuries and no fatalities across its stated report categories; it specifically identified six red-light crashes, four involving injuries. The inquiry remains preliminary, so reports are not findings of defect or liability. [NHTSA, PE25-012 Opening Resume, pp. 1–3](https://static.nhtsa.gov/odi/inv/2025/INOA-PE25012-19171.pdf). Retrieved November 11, 2026, 17:16 CST.
- **Reduced visibility:** NHTSA escalated EA26-002 concerning camera-visibility degradation detection. The resume identifies nine crashes, one fatality and concerns about warning timing and possible underreporting caused by data/labeling limitations. This is an investigation, not a final defect conclusion. [NHTSA, EA26-002 Opening Resume, pp. 1–2](https://static.nhtsa.gov/odi/inv/2026/INOA-EA26002-10023.pdf). Retrieved November 11, 2026, 17:16 CST.
- **Cybercab compliance:** On September 4, 2026, NHTSA opened an audit query into Tesla’s self-certification of a control-less Cybercab against existing FMVSS. Existing standards remain in force while rulemaking continues. [NHTSA, “NHTSA Opens Investigation into Tesla Cybercab Self-Certification”](https://www.nhtsa.gov/press-releases/investigation-tesla-cybercab-self-certification). Retrieved November 11, 2026, 17:16 CST.
- **California marketing:** California DMV found Tesla’s use of “Autopilot” and “Full Self-Driving” misleading. Tesla stopped using Autopilot in California marketing and added supervised language, avoiding a 30-day dealer-license suspension; the manufacturing-license suspension was permanently stayed. [California DMV, “Tesla Takes Corrective Action to Avoid DMV Suspension,” February 17, 2026](https://www.dmv.ca.gov/portal/news-and-media/tesla-takes-corrective-action-to-avoid-dmv-suspension/). Retrieved November 11, 2026, 17:16 CST.
- **California AV rules:** New rules require progression from safety-driver testing to driverless testing, 50,000 light-duty test miles at each phase, a structured safety case, reporting and possible operational restrictions. [California DMV, “New Autonomous Vehicle Regulations…,” April 28, 2026, “Highlights”](https://www.dmv.ca.gov/portal/news-and-media/new-autonomous-vehicle-regulations-strengthen-oversight-and-enforcement-authorize-trucks-and-transit/). Retrieved November 11, 2026, 17:16 CST.
- **Benavides:** A jury awarded $129 million of compensatory damages, allocating 33% fault to Tesla, plus $200 million of punitive damages. Tesla appealed and recorded only an immaterial accrual. The eventual cash exposure cannot be established.
- **Employment:** California CRD’s systemic discrimination case entered a bench trial on September 21, 2026; the EEOC case remained in discovery. Tesla said losses could not be estimated. No final primary-source disposition was located by November 11.
- **FSD consumer and securities actions:** Consumer and shareholder cases alleging misrepresentation remain pending. The September 2022 consumer class was returned to district court in October 2026; a federal securities dismissal motion was fully briefed.
- **Investigations:** Tesla reports information requests and subpoenas from NHTSA, NTSB, SEC, DOJ and other authorities concerning vehicles, ADAS, Robotaxi, compliance, finance, privacy, personnel and related parties. Tesla states that no cited request itself establishes wrongdoing.

[Tesla 2026 Q3 Form 10-Q, Note 11 pp. 25–26](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Retrieved November 11, 2026, 17:16 CST.

### Outside views and contrary evidence

Outside evidence was used only to identify diligence questions, not to choose assumptions.

- Owner discussions contain both strong praise for FSD’s routine highway behavior and reports of curbs, incorrect lanes, traffic-signal errors and damage while supervised features were engaged. These reports are self-selected anecdotes and cannot establish incidence. The underlying traffic-signal, lane and intervention issue is independently corroborated as an open question by NHTSA, not as a proven defect rate. [Reddit, “3 week review of FSD”](https://www.reddit.com/r/TeslaFSD/comments/1wbb9g5/3_week_review_of_fsd/) and [“FSD reliance error”](https://www.reddit.com/r/TeslaLounge/comments/1us3i03/fsd_reliance_error/). Retrieved November 11, 2026, 17:16 CST.
- Glassdoor displayed 3.6/5 from 12,251 reviews, with 2.9 for work/life balance and 3.0 for senior management. Anonymous reviews are selection-biased and do not measure workforce-wide retention or productivity, but they reinforce the need to test execution and key-person risk rather than accepting “culture” as a moat. [Glassdoor, Tesla employee reviews](https://static.glassdoor.com/Reviews/Tesla-Reviews-E43129.htm). Retrieved November 11, 2026, 17:16 CST.
- Trade research ranks Tesla highly in BESS but simultaneously shows fragmentation and rapid Chinese entry. This supports examining energy margin durability, not assuming it.
- No outside price target, consensus estimate, rating or market quote enters this research.

## Competitive advantages assessment

The evidence supports a narrow set of present barriers. None is yet established as unquestionably structural beyond year 10.

Evidence against durability includes:

- NHTSA investigations and California’s marketing determination attack the safety/trust and regulatory value of Tesla’s autonomy data loop.
- Opening NACS and allowing third parties to own Superchargers make charging access broader but can commoditize the standard and reduce exclusivity.
- Direct sales avoids dealers, but franchise laws restrict Tesla and new EV entrants can adopt the same model.
- Automotive gross profit per cash delivery fell by more than half from 2022 to 2025, arguing against assuming an unassailable manufacturing cost or brand-price advantage.
- Tesla depends on a limited set of battery suppliers, attacking any claimed control over core inputs.
- Chinese manufacturers offer more than half of BEV models and sales, while Chinese BESS integrators have expanded rapidly.

## Required closing tables

### Baseline

All filing-period entries are sourced facts except working-capital investment, net borrowing and TTM amounts, which are derived. USD millions.

| Line | Latest fiscal year: 2025 | Current YTD: 9M26 | Prior-year YTD: 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 94,827 | 78,669 | 69,926 | **103,570** |
| Net income attributable to common | 3,794 | 2,378 | 2,954 | **3,218** |
| D&A and impairment | 6,148 | 5,061 | 4,505 | **6,704** |
| Capex | 8,527 | 13,014 | 6,134 | **15,407** |
| Working-capital investment; negative = cash source | (642) | (4,368) | (856) | **(4,154)** |
| SBC expense; not added back | 2,825 | 3,346 | 1,871 | **4,300** |
| Net borrowing | 40 | 880 | (566) | **1,486** |
| Raw, unnormalized owner cash flow | — | — | — | **155** |

Sources: [Tesla 2025 Form 10-K, pp. 50 and 53](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Tesla 2026 Q3 Form 10-Q, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Retrieved November 11, 2026, 17:16 CST.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Proprietary driving-data and autonomy evidence corpus | Proprietary data and evidence base | Supports faster model iteration, present FSD subscription sales and potentially lower long-tail data-acquisition cost; relative safety superiority is not established | Approximately 15.5bn proprietary supervised FSD miles, a 10.2m cumulative connected vehicle base and 1.74m active paid FSD subscriptions; rivals cannot directly access Tesla’s fleet data | Rival data/model parity; synthetic or simulation data removes scarcity; regulatory restriction; safety or execution failure; customer opt-out | **Outcome-dependent** |
| Installed Supercharger network and operation layer | Distribution and ecosystem control | Charging fees, route convenience and retained vehicle demand | 8,904 stations and 84,465 connectors at Q3 2026 plus Tesla-controlled software, network operations, maintenance and driver support | Rival coverage/reliability parity; charging commoditization; regulation or price control; service deterioration; insufficient reinvestment | **Outcome-dependent** |
| OTA and in-app monetization of installed vehicles | Distribution and ecosystem control | Low-friction sales of features and subscriptions after the vehicle sale | Proprietary vehicle hardware, operating software, app and payment interface already installed in Tesla vehicles | Vehicle disposal/retirement; customer churn; mandatory interoperability/right-to-repair; rival ecosystem parity | **Time-boxed** to each vehicle’s economic life; replenishment requires new deliveries |
| Direct-sales model against legacy franchised incumbents | Counter-positioning | Direct pricing, customer data, rapid software/service feedback and avoidance of dealer margin | Incumbents’ dealer contracts and franchise statutes make copying costly or conflictual; Tesla has no franchise network to cannibalize | Incumbents create clean direct channels; direct-sales entrants scale; laws force a dealer model; Tesla’s delivery/service costs erase the benefit | **Outcome-dependent** |

Moat evidence: [Tesla 2025 Form 10-K, pp. 4–5 and direct-sales risk pp. 23–24](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Tesla Q3 Update, pp. 5 and 8](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm). Retrieved November 11, 2026, 17:16 CST.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Vehicle range, acceleration, styling or current FSD quality | Product merit; rivals can match features absent a separate barrier | Demand, pricing and execution |
| Tesla brand | No measured durable price premium or preference was established; falling ASP/unit gross profit is contrary evidence | Demand and reputational risk |
| Patents generally | Protected scope and expiration are not disclosed, and Tesla irrevocably pledged not to sue good-faith EV-related infringers | Legal protection only where a specific enforceable patent is later identified |
| NACS standard | An open standard rivals can adopt is not a network effect | Supercharger utilization and ecosystem reach; the installed network is assessed separately |
| Delivery volume, market share and installed fleet | Result mistaken for cause | Scale inputs and data availability |
| FSD subscriptions or attachment rate | Result mistaken for cause; retention and unit economics are undisclosed | Software revenue and customer-demand evidence |
| Energy backlog/RPO | Result mistaken for cause; contract profitability and cancellation risk remain | Revenue visibility and working capital |
| Factory scale and vertical integration | Capability claim unless a protected unit-cost gap is demonstrated | Capex, utilization, cost and execution |
| 4680, internal LFP, cathode and lithium projects | Contingent/capability claim; comparative cost and yield are not established | Supply, capex and execution risk |
| Cybercab, Robotaxi, Optimus, Austin Fab and new inference chips | Contingent or unproven | Weigh-stage outcome definitions and probabilities |
| Regulatory approvals in nine EU countries | Regulatory standing without shown exclusivity; rivals can seek approvals | Geography-specific commercialization probability |
| Regulatory-credit revenue and manufacturing tax credits | Support competitors can also obtain and rules can change | Earnings normalization and policy risk |
| Cash balance and $30bn unused facilities | Cushion, not a barrier; capital markets and bank facilities are available to rivals | Funding and survival capacity |
| High BESS ranking | Result mistaken for cause; top-three share is only 30% and entry is active | Competitive position and energy-margin durability |
| Management, engineering talent and corporate culture | Capability claim without an evidenced result rivals cannot match | Execution and key-person risk |
| Recurring software or service revenue | Cushion unless contractual or switching costs prevent churn | Revenue mix and stability |
| EV and grid-storage market growth | Market opportunity, which attracts entry | Addressable demand |
| Falling battery/input costs | Support rivals can obtain | Industry cost assumptions |
| First-mover status | Head start; temporary without a protected mechanism | Timing and execution |
| Manufacturing and AI spending | Spending is an input, not a barrier | Reinvestment requirements and return on capital |

Patent source: [Tesla 2025 Form 10-K, “Intellectual Property,” p. 10](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm). Retrieved November 11, 2026, 17:16 CST.

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Does supervised FSD data convert into safe, permitable and profitable unsupervised autonomy? | 15.5bn supervised miles and 1.74m paid subscriptions, but FSD remains Level 2; NHTSA traffic/visibility investigations and the California marketing ruling remain material. [Q3 Update pp. 5 and 8](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm); [NHTSA PE25-012](https://static.nhtsa.gov/odi/inv/2025/INOA-PE25012-19171.pdf); [EA26-002](https://static.nhtsa.gov/odi/inv/2026/INOA-EA26002-10023.pdf) | Auditable disengagement/intervention, crash and liability data by operational domain; final regulatory orders; permit scope; Robotaxi revenue, utilization, insurance and contribution margin |
| Can automotive demand and per-unit gross profit stabilize without unusual credits or incentives? | Cash-delivery gross-profit proxy fell from $13,908 in 2022 to $5,992 in 2025; 2025 deliveries were 9.5% below 2023. Tesla reports a large backlog but does not disclose orders, cancellations or pricing. [2025 10-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Q3 Update p. 3](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm) | Deliveries, ASP, incentives, order/cancellation data and automotive gross profit excluding credits, software and tariff refunds |
| What return will the >$20bn 2026 capex program earn? | TTM capex is $15.407bn and raw owner cash flow only $155m; spending spans compute, factories, batteries, charging, owned fleets and robotics. [Q3 10-Q pp. 32 and 38](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | Project-level spend, capacity, utilization, incremental gross profit, asset turns and maintenance-versus-growth capex |
| Are energy margins durable as Chinese supply expands? | Energy margin reached 29.8% in 2025, but revenue/GWh fell, Tesla passed tariff refunds to customers, and outside research says Chinese integrators hold 76% of the market. [2025 10-K, segment note](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Wood Mackenzie](https://www.woodmac.com/press-releases/2026-bess-market-share-chinese-integrators-76-percent-global-dominance-2025/) | Contract price and battery-cost cohorts, backlog conversion, cancellation rates, software/service revenue and warranty/performance costs |
| How much of the $4.154bn TTM working-capital source is repeatable? | 9M26 benefited from $7.332bn of AP/accrued-liability growth and $1.746bn of deferred-revenue growth, partly offset by inventory and other-asset investment. [Q3 10-Q, cash flows p. 9](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | Normalized DPO, inventory days, customer-deposit/RPO conversion and supplier-payment cadence |
| What does the warranty-reserve movement imply for mature fleet economics? | $10.138bn reserve; 9M26 pre-existing-warranty changes were $1.514bn versus $1.614bn of claims paid. [Q3 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | Claim frequency/severity by model and cohort, recall cost, expiration/FX split and service turnaround data |
| Can Tesla remove the battery bottleneck at a competitive cost? | Limited qualified Panasonic/CATL alternatives and Tesla says battery availability constrained Q3 volume; internal cell/refining projects lack disclosed comparative yield and cost. [2025 10-K, supply risk](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Q3 Update pp. 3 and 7](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm) | Qualified-source shares, internal-cell yield, delivered $/kWh, capex per GWh and purchase commitments |
| Will SpaceX dealings transfer value fairly to Tesla common holders? | $2bn investment, $626m related-party Megapack revenue, $729m receivable and a special committee considering a deeper relationship or business combination. [Q3 10-Q, Note 13 and Item 5](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | Transaction terms, independent fairness opinion, special-committee record, shareholder approval and arm’s-length pricing evidence |
| How much dilution and future expense will the CEO award create? | 423.744m unearned shares equal about 12.0% of the baseline diluted count; $9.74bn probable and $105.82–$120.37bn currently improbable unrecognized SBC. [2026 Proxy](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm); [Q3 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | Milestone achievement, vesting/forfeiture, accounting-probability changes and incremental share issuance |
| What is the eventual legal and regulatory cash/operating exposure? | Autonomy, discrimination, consumer, securities and product-liability matters remain unresolved; most loss ranges are not estimable. [Q3 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | Final judgments, settlements, permit restrictions, recall orders, insurance recoveries and required operating changes |