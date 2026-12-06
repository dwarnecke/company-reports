# Aurora Innovation, Inc. (Nasdaq: AUR) — Research

## Research basis

Valuation date: **November 12, 2026**. PowerShell `Get-Date` returned `2026-11-12T18:22:28-06:00`.

Security: **Aurora Innovation, Inc. Class A common stock**, par value $0.00001, trading as **AUR on Nasdaq**. Class B is unlisted, carries ten votes per share versus one vote for Class A, but has the same economic rights and converts one-for-one into Class A. The eventual per-share valuation should therefore include both classes in the economic denominator and be stated for the traded Class A security. [SEC, Aurora 2026 Q3 Form 10-Q, cover and Note 5, pp. 1 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

Evidence labels:

- **[F]** sourced fact.
- **[D]** amount derived from sourced inputs.
- **[J]** judgment.
- **[O]** outside opinion or unverified observation.
- All dollar amounts are USD millions unless otherwise indicated.
- All linked sources were retrieved November 12, 2026, between 18:07 and 18:22 CST. The calculations, including a known arithmetic test, are reproducible in [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/AUR/AUR-20261113T000704Z-2ea7/workings/01-research-baseline.ps1:1>).

## Central findings

Aurora remains a pre-scale autonomous-trucking developer rather than an established transportation business. Commercial driverless service began in April 2025. TTM revenue is only **$7 million**, against a **$1.005 billion operating loss**, **$208 million of SBC**, and **negative $984 million of owner cash flow**. [F/D]

Management’s September 2026 guidance was materially contradicted one month later. The September Investor Day forecast **$14–16 million of 2026 revenue** and more than 200 trucks by year-end. The October 28 shareholder letter cut revenue guidance to approximately **$9 million**, roughly 40% below the former midpoint, and moved the 200-truck target to the end of February 2027 because the production ramp was about six weeks late. This is the most relevant demonstrated evidence about near-term execution; the September forecast is superseded where it conflicts with the October update. [SEC, Analyst & Investor Day, slides 39–45](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm); [SEC, Q3 2026 shareholder letter, slides 4, 8 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm).

Liquidity is substantial but not clearly excessive relative to present burn. Aurora had **$1.034 billion of unrestricted cash and short-term investments**, no interest-bearing debt, and $17 million of restricted cash at September 30. Annualized Q3 operating cash use plus annualized 9M capex is approximately **$803 million**. Using an $800 million minimum operating balance leaves only **$234 million of excess assets**. This operating minimum is a judgment, not a company figure. [F/D/J]

Two present barriers merit moat classification, but neither has yet produced demonstrated positive economics: the existing issued-IP/trade-secret portfolio and the limited AUMOVIO exclusive hardware relationship. Customer savings, autonomous performance, installed vehicles, partners, regulatory authorizations and the trucking opportunity are not themselves moats.

## Baseline financial inputs

### TTM construction and owner cash flow

TTM is fiscal 2025 plus the nine months ended September 30, 2026, less the comparable 2025 nine-month period. Inputs come from the audited 2025 statements and the latest interim filing. [SEC, 2025 Form 10-K, statements of operations and cash flows, pp. 59–63](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [SEC, 2026 Q3 Form 10-Q, statements of operations and cash flows, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

Working-capital investment includes the cash-flow effects of other current/noncurrent operating assets and liabilities. A negative number is a cash release. Operating lease changes are excluded because lease expense is already reflected in net income.

Owner cash flow follows the required bridge:

\[
-933\ NI + 31\ D\&A - 100\ capex - (-18)\ WC\ investment + 0\ net\ borrowing = -984
\]

No separate “other reinvestment” was identified: R&D is already expensed through net income. SBC is also already expensed and is **not added back**.

The TTM derivative remeasurement gain was **$13 million**: $29 million in FY2025 plus a $4 million 9M26 loss less a $12 million 9M25 gain. Removing it produces normalized net income of **negative $946 million** and normalized owner cash flow of **negative $997 million**. [D]

TTM gross profit was **negative $20 million** and gross margin **negative 285.7%**. Operating margin was **negative 14,357.1%**. These ratios are arithmetically correct but economically immature because the revenue base is negligible.

### Five-year history

| Fiscal year | Revenue | Operating income and margin | Capex and % revenue | D&A and % revenue | Working-capital investment and % revenue | SBC and % revenue | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 82 | (731); (891.5%) | 48; 58.5% | 16; 19.5% | 84; 102.4% | 220; 268.3% | (755) |
| 2022 | 68 | (1,852); (2,723.5%) | 15; 22.1% | 22; 32.4% | (37); (54.4%) | 156; 229.4% | (1,723) |
| 2023 | — | (835); N/M | 15; N/M | 21; N/M | (23); N/M | 160; N/M | (796) |
| 2024 | — | (786); N/M | 34; N/M | 21; N/M | 25; N/M | 144; N/M | (748) |
| 2025 | 3 | (901); (30,033.3%) | 31; 1,033.3% | 30; 1,000.0% | (58); (1,933.3%) | 188; 6,266.7% | (816) |

Sources: [SEC, 2021 Form 10-K, pp. 65 and 68](https://www.sec.gov/Archives/edgar/data/1828108/000162828022005886/aur-20211231.htm); [SEC, 2022 Form 10-K, pp. 59 and 62](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000020/aur-20221231.htm); [SEC, 2023 Form 10-K, pp. 62–66](https://www.sec.gov/Archives/edgar/data/1828108/000182810824000028/aur-20231231.htm); [SEC, 2024 Form 10-K, pp. 63 and 66](https://www.sec.gov/Archives/edgar/data/1828108/000182810825000028/aur-20241231.htm); [SEC, 2025 Form 10-K, pp. 59–63](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).

Important interpretation:

- 2021–22 revenue was principally collaboration revenue rather than recurring commercial trucking revenue. The $150 million Toyota collaboration plan was fully recognized by the end of 2022. Commercial revenue then fell to zero in 2023–24. [SEC, 2022 Form 10-K, revenue recognition and MD&A, pp. 51 and 59](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000020/aur-20221231.htm).
- Aurora expensed **$3.511 billion of R&D during 2021–25**. [D]
- Outstanding shares increased from approximately 1.166 billion at December 2022 to approximately 2.015 billion at September 2026, a **72.8% increase**. [D] Dilution, dollar cash burn and deployment progress are more informative than revenue ratios at this stage.

### Non-recurring and normalization items

| Period | Item and statement line | Amount | Interpretation |
|---|---|---:|---|
| 2021 | Derivative-liability fair-value loss, other expense | 20.116 | Non-operating remeasurement; normalize. |
| 2021 | Transaction costs, separate operating line | 4.516 | SPAC/warrant transaction cost; non-recurring. |
| 2021 | Loss/other expense primarily from disposal of IT equipment | 5.184 | Non-recurring; cash-flow reconciliation reported a $3.338 million disposal loss. |
| 2021 | Non-cash ATG severance in operating expenses | Approximately 7.9 | Acquisition-related severance; non-recurring. |
| 2021 | Income-tax benefit from release of valuation allowance following OURS acquisition | 4.501 | Non-recurring tax item. |
| 2022 | Goodwill impairment, operating expenses | 1,114 | Full write-off triggered by the share-price/market-cap decline; normalize but retain as capital-allocation evidence. |
| 2022 | Derivative-liability fair-value gain, other income | 114 | Non-operating remeasurement; normalize. |
| 2022 | Toyota collaboration revenue | 68 in 2022; $150 plan total | Non-recurring collaboration revenue, fully recognized by December 2022. |
| 2023 | Derivative-liability fair-value loss | 20 | Normalize. |
| 2024 | Derivative-liability fair-value loss | 24 | Normalize. |
| 2025 | Derivative-liability fair-value gain | 29 | Normalize. |
| TTM | Derived derivative-liability gain | 13 | Normalize; changes TTM owner cash flow from $(984) to $(997). |

Sources: respective annual statements and notes above, particularly [2021 Form 10-K, pp. 65, 68 and acquisition notes](https://www.sec.gov/Archives/edgar/data/1828108/000162828022005886/aur-20211231.htm) and [2022 Form 10-K, pp. 51, 59, 62 and goodwill note](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000020/aur-20221231.htm).

No material restructuring charge, settlement, business-sale gain or impairment was identified in the TTM period. SBC is recurring compensation and remains in earnings and owner cash flow.

### Balance sheet, debt and excess assets

At September 30, 2026:

- Cash: **$141 million**.
- Short-term investments: **$893 million**, consisting of $518 million of U.S. Treasury securities and $375 million of corporate bonds.
- Unrestricted cash and investments: **$1.034 billion**.
- Restricted cash: **$17 million**, excluded from excess assets.
- Interest-bearing debt: **zero**; consequently, there are no debt maturities or net borrowing in the owner-cash-flow bridge.
- Operating-lease liabilities: $10 million current and $70 million noncurrent. These are contractual claims but not treated as debt in the stated owner-cash-flow bridge. At year-end 2025, undiscounted lease payments ran through 2035: $24 million in 2026, $21 million in 2027, $19 million in each of 2028 and 2029, $12 million in 2030 and $19 million thereafter. [SEC, Q3 2026 Form 10-Q, balance sheet and Notes 4 and 8, pp. 4, 11 and 15](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm); [SEC, 2025 Form 10-K, lease table, p. 73](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).

Excess assets:

- Q3 operating cash use: $170 million; annualized: **$680 million**. [D]
- 9M26 capex: $92 million; annualized: **$122.7 million**. [D]
- Combined run-rate liquidity need: approximately **$802.7 million**. [D]
- Minimum operating liquidity: **$800 million [J]**.
- Excess unrestricted assets: **$1.034 billion − $800 million = $234 million [D/J]**.

The minimum approximates one year of present operating cash use and capex and is supported by management’s approximately $250 million Q4 cash-use guidance. It is not a fixed reserve requirement. A $500 million minimum would instead imply $534 million of excess assets; this sensitivity matters because cash flow remains sharply negative.

### Shares

The October 21, 2026 cover-page count was:

- Class A: **1,730,329,427**.
- Class B: **290,118,430**.
- Total basic economic shares: **2,020,447,857**.

At September 30 the company also reported approximately 109 million RSUs, 77 million options, 5 million earnout shares and 21 million warrants as potentially issuable securities. The warrants expired November 3, 2026, and Nasdaq filed to remove them from listing. [SEC, Q3 2026 Form 10-Q, Note 10 and Part II Item 5, pp. 15 and 24](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm); [Nasdaq/SEC, Form 25-NSE, November 2, 2026](https://www.sec.gov/Archives/edgar/data/1828108/000135445726001046/primary_doc.xml).

Best-supported valuation-date diluted-equivalent count:

\[
2,020.448 + 109 + 77 + 5 = \mathbf{2,211.448\ million}
\]

This is a fully diluted-equivalent planning count, not GAAP diluted weighted-average shares; all potential shares are anti-dilutive under present losses. It excludes the expired warrants. A precise count of warrant exercises between October 21 and November 3 and post-cover-date ATM issuance is not available, so the number must be updated from the next filing before final valuation.

### Current management guidance

The latest October 28 update guides to or targets:

- FY2026 revenue of approximately **$9 million**, replacing the September $14–16 million range.
- Production reaching approximately 20 trucks per week in early December.
- More than 200 driverless trucks by the end of February 2027, rather than year-end 2026.
- More than 1,000 trucks by year-end 2027, which management maintained.
- Approximately **$250 million of cash use in Q4 2026**.
- A 500-truck Charger Logistics DaaS opportunity remains a **nonbinding MOU**, subject to definitive agreements.

The September Investor Day’s longer-term targets—more than $200 million revenue and positive gross margin in 2027, positive free-cash-flow run-rate exiting 2028, and more than $5 billion revenue at roughly 60% gross margin in 2030—were not expressly withdrawn, but have not been demonstrated. They are management targets, not baseline forecast assumptions. [SEC, Q3 shareholder letter, slides 4, 8 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm); [SEC, Investor Day, slides 39–45](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm).

## Company investigation

### Business model

Aurora develops the **Aurora Driver**, a hardware, software, sensing, mapping and data platform intended to drive multiple vehicle types. The current commercial focus is long-haul trucking under **Aurora Horizon**; ride-hailing under Aurora Connect is a later application. Aurora reports one segment.

There are two intended commercial models:

1. **Transportation as a Service, or TaaS.** Aurora owns or controls the fleet, provides origin-to-destination transportation, recognizes revenue over the trip and bears truck, fuel, maintenance, support and fleet-capital costs. Current invoices are generally net 30 days. Each shipment is treated as one performance obligation.

2. **Driver as a Service, or DaaS.** Customers or third parties buy, own and maintain trucks equipped with the Aurora Driver and subscribe to the hardware/software, maps, updates and services. Management has discussed per-mile pricing or comparable usage fees. This model would shift truck capital expenditure to customers, but binding pricing, minimum-volume, renewal and cancellation terms have not been disclosed.

[SEC, 2025 Form 10-K, Business, pp. 8–23](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [SEC, Q3 2026 Form 10-Q, revenue Note 3, pp. 10–11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

The principal owner-cash-flow drivers are therefore:

- Trucks in revenue service and the timing of factory integration.
- Paid miles and utilization per truck.
- Revenue per mile and customer mix between TaaS and DaaS.
- Fuel, vehicle, insurance, remote support, maintenance and hardware-as-a-service costs.
- Aurora-owned fleet capex versus customer-owned deployment.
- Continued R&D, validation and corporate expense.
- Cash financing and equity dilution before self-funding.

### Unit economics

Management’s Investor Day illustrations—not audited realized economics—assume:

- DaaS: about 250,000 annual miles and at least $0.85 per mile, implying **at least $212,500 annual revenue per truck [D]**.
- TaaS: about 200,000 annual miles and approximately $2 per mile including fuel, implying **approximately $400,000 annual gross revenue per truck [D]**.
- A sample Fort Worth–Phoenix comparison claimed $680,000 revenue and $190,000 margin for an Aurora truck versus $340,000 and $30,000 for a conventional truck. This is a company illustration, not observed fleet disclosure. [SEC, Investor Day, slides 22–24 and 39–42](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm).

Actual economics remain negative:

- TTM revenue: $7 million.
- TTM cost of revenue: $27 million.
- TTM gross profit: negative $20 million.
- TTM gross margin: negative 285.7%.
- 9M26 revenue/cost of revenue: $6 million/$21 million.

McLane’s own release reports approximately 280,000 autonomous miles, 1,400 loads, 100% on-time delivery and approval for driverless Dallas–Houston operations, corroborating service activity but not cost or margin. It is also a partner announcement rather than an independent audit. [McLane, “Aurora and McLane Company Partner…,” May 6, 2026](https://www.mclaneco.com/aurora-and-mclane-company-partner-to-bring-autonomous-trucks-to-u-s-restaurant-supply-chain/).

No positive return on deployed capital can yet be established. The company had a **$5.901 billion accumulated deficit** at September 30, and neither truck-level capital nor full customer-level contribution economics are disclosed. Aggregate return is plainly negative, but a meaningful normalized ROIC denominator is unavailable.

### Industry structure and competitors

The market is still forming, and no authoritative revenue-share denominator exists. Texas’s October 2026 authorization report offers a regulatory-footprint proxy, not market share: Aurora had 91 authorized automated vehicles; Gatik 64; Atlas 38; Kodiak 36; Torc 32; Stack 31; Bot Auto 13; Waabi 13; and Plus 12. The counts include different vehicle classes, testing stages and operating models, and should not be summed into commercial shares. [Texas Department of Motor Vehicles, Automated Vehicle Authorization Program report, October 29, 2026, p. 1](https://www.txdmv.gov/sites/default/files/body-files/AV_Program_Report_10292026.pdf).

**Kodiak** is the most useful public financial comparison, with important domain differences:

- 9M26 revenue: $8.298 million versus Aurora’s $6 million.
- 9M26 operating loss: approximately $131.907 million versus Aurora’s $767 million. [D]
- Kodiak reported 37 customer-owned driverless vehicles, 58,000 paid driverless hours and 29,000 loads, mainly through Atlas in the Permian Basin.
- Atlas represented 67% of Kodiak’s 9M revenue and was its sole DaaS customer, with $88.1 million of remaining performance obligations through June 2031.
- Kodiak’s on-highway long-haul safety case remains under expansion, so its current economics are not directly comparable with Aurora’s highway model.

[SEC, Kodiak AI Q3 2026 Form 10-Q, statements and business discussion](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm).

Other principal competitors include:

- **Torc**, a Daimler Truck subsidiary, which says first driverless public-road operations are scheduled for 2026, commercial applications for 2027 and scaling for 2028. [Daimler Truck, IAA Transportation 2026 release](https://www.daimlertruck.com/en/newsroom/pressrelease/iaa-transportation-2026-daimler-truck-celebrates-130-years-of-trucks-and-drives-transportation-forward-53589108).
- **Waabi**, operating Volvo VNL autonomous trucks with an observer on Dallas–Houston. Volvo publicly identifies both Aurora and Waabi as integration partners, demonstrating that Aurora’s Volvo relationship is not exclusive. [Volvo Group, “Volvo and Waabi kick off customer operations in Texas,” October 2026](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html).
- **Plus**, working with International/Ryder and OEM groups including TRATON, Hyundai and Iveco, with a 2027 factory-launch target. [Plus Automation, SEC-filed company release](https://www.sec.gov/Archives/edgar/data/2033991/000110465926104858/tm2619716d3_ex99-1.htm).
- Gatik, Stack AV and Bot Auto are credible private competitors, but sufficient audited economics are unavailable.

Entry requires substantial safety validation, OEM integration, capital, regulatory authorization, sensor supply and operating infrastructure. These are real frictions, but the number of funded competitors, OEM multi-sourcing and modular hardware/software approaches argue against treating the industry as efficient scale today.

Substitutes include human solo or team drivers, rail/intermodal, improved driver-assistance systems, platooning and OEM-owned autonomy programs.

### Customers and suppliers

Known customers or commercial partners include Hirschbach, Uber Freight, McLane, Werner, FedEx, Schneider and Charger Logistics. Customer concentration is not disclosed. Current contracts are shipment-based, generally invoiced net 30; renewal, termination, minimum-volume and backlog terms have not been disclosed. The Charger 500-truck opportunity is a nonbinding MOU, so it is neither backlog nor a current contracted revenue stream.

Customer bargaining power is high at this stage:

- Aurora’s revenue base remains small.
- Major fleets can pilot several providers or continue using human drivers.
- Volvo’s Waabi program demonstrates OEM multi-sourcing.
- There is no disclosed switching cost, exclusive customer commitment or renewal record.

Supplier and partner dependencies include:

- PACCAR and Volvo for vehicle platforms.
- International for the second-generation production-intent truck.
- Roush as an upfitter and Fabrinet for generation-two hardware.
- AUMOVIO for the generation-three hardware kit and planned hardware-as-a-service model.
- Single or limited sources for GPUs, lidar, electronic-control units and radar.

The AUMOVIO agreement has limited exclusivity and runs to March 31, 2031, subject to exclusions and early termination. This provides access to a dedicated automotive-grade hardware path, but also creates supplier execution and bargaining exposure. [SEC, 2025 Form 10-K, Business and supply-chain risk factors](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).

In May 2025, PACCAR requested that a front-seat observer be placed in trucks because of prototype base-vehicle parts; Aurora said the person was not required to operate the autonomous system. Aurora subsequently launched International-based second-generation trucks with an empty driver’s seat in July 2026. The episode is resolved operationally but demonstrates OEM influence over deployment. [Aurora, “Updating our driverless operations,” May 2025](https://aurora.tech/newsroom/updating-our-driverless-operations); [Aurora, “Your questions about our latest driverless launch, answered,” July 22, 2026](https://aurora.tech/newsroom/your-questions-about-our-latest-driverless-launch-answered).

### Management, incentives and capital allocation

Leadership consists of co-founder, CEO and chair **Chris Urmson**, CFO **David Maday**, President **Ossa Fisher**, and Chief Legal Officer **Shelley Webb**. Urmson’s autonomous-vehicle experience and large equity holding align him with long-term equity value, but the combined CEO/chair role and super-voting ownership concentrate control. [SEC, 2026 proxy, management and ownership tables](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000044/aur-20260402.htm).

The CEO’s 2025 reported compensation was approximately $879,000, low relative to other named executives because of his existing ownership. Average non-CEO named-executive compensation was approximately $6.36 million, predominantly equity. Urmson owned approximately 5.8 million Class A and 140.8 million Class B shares as of the proxy date and controlled 29.9% of voting power.

Capital allocation record:

- 2021–25 cumulative R&D expense: **$3.511 billion [D]**.
- Aurora acquired Uber ATG in 2021 for approximately **$1.916 billion in stock**, recognizing approximately $1.060 billion of goodwill and $545.5 million of in-process R&D.
- It wrote off all **$1.114 billion of goodwill in 2022**, a concrete adverse acquisition-result indicator.
- Remaining acquired technology was approximately $617 million at September 2026; it entered service in Q2 2025, with amortization tied to revenue and therefore still small.
- Equity financing provided approximately $831 million in 2023, $492 million in 2024, $834 million net in 2025 and $270 million net through the ATM in 9M26.
- Aurora has paid no dividend, repurchased no meaningful common stock and incurred no interest-bearing debt.
- In October 2026 it expanded the ATM authorization to **$1 billion**, preserving funding access while increasing potential dilution.

The record shows successful access to capital and eventual commercial launch, but not yet an economic return on acquired technology or accumulated R&D. [SEC, 2021 Form 10-K, acquisition notes](https://www.sec.gov/Archives/edgar/data/1828108/000162828022005886/aur-20211231.htm); [SEC, 2022 Form 10-K, goodwill note](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000020/aur-20221231.htm); [SEC, Q3 2026 Form 10-Q, Notes 5 and Item 5](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

### Governance and ownership

Class B has ten votes per share and Class A one, with equal economic rights. Founders controlled approximately 46% of voting power at the 2026 proxy date. The eight-member board had seven directors classified as independent, but Urmson serves as both CEO and chair and the board is staggered.

Holder snapshots are not all measured on the same date:

- Urmson: 29.9% voting power at March 23, 2026.
- Officers and directors collectively: 30.5% voting power at that date.
- T. Rowe Price Investment Management: 299.5 million shares, or 18.1% of the reported class, at June 30. [SEC, Schedule 13G/A, Item 4](https://www.sec.gov/Archives/edgar/data/1828108/000189761226000612/xslSCHEDULE_13G_X02/primary_doc.xml).
- Uber/Neben sold 29.37 million Class A shares on September 15 at $6.205 and retained **157.10 million**. [SEC, Uber Form 4, Table I and explanatory notes](https://www.sec.gov/Archives/edgar/data/1543151/000155278126000495/xslF345X06/ownership.xml).
- Capital International Investors reported 148.99 million shares at September 30. [SEC, Schedule 13G, Item 4](https://www.sec.gov/Archives/edgar/data/1828108/000156223026000130/primary_doc.xml).
- Index Ventures, co-founder James Bagnell, former co-founder Sterling Anderson and Amazon were major Class B holders in the March proxy; their respective voting power was approximately 8.0%, 7.9%, 7.7% and 7.5%.

Related-party dealings include:

- $76.7 million spent with Amazon affiliates in 2025 and $13.8 million in January–February 2026, principally cloud services and goods.
- $6.7 million paid to Uber for data labeling in 2025 and $1.3 million in January–February 2026.
- Uber/Neben granted an irrevocable voting proxy to Aurora’s CEO for most matters, subject to stated limitations.

[SEC, 2026 proxy, beneficial ownership and “Transactions with Amazon/Uber,” pp. 50–54](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000044/aur-20260402.htm).

PwC reported effective internal control for 2025, and management reported no material control change in Q3 2026. Aurora’s 2023 Form 10-K/A corrected typographical omissions in PwC’s audit report; it did not change the audit opinion or financial statements. [SEC, 2023 Form 10-K/A, explanatory note](https://www.sec.gov/Archives/edgar/data/1828108/000182810824000112/aur-20231231.htm).

### Litigation and regulation

Aurora reported ordinary-course proceedings but no proceeding it considered material and no material litigation contingency in the latest 10-Q. Law-firm “investigation” announcements following guidance changes are not filed material proceedings.

Principal regulation includes:

- Since May 28, 2026, Texas requires commercial driverless operators to obtain TxDMV authorization. TxDMV may restrict, suspend or revoke authorization; Aurora had 91 authorized vehicles in the October report. [TxDMV, Automated Vehicle Program, “Authorization Requirements”](https://www.txdmv.gov/AVprogram).
- NHTSA’s Standing General Order requires reporting of certain ADS crashes. NHTSA cautions that the data are incomplete, not normalized for mileage, operating domain or fleet size, and not sufficient by themselves for safety comparisons. [NHTSA, Standing General Order on Crash Reporting, “Data and Limitations”](https://www.nhtsa.gov/laws-regulations/standing-general-order-crash-reporting).
- FMCSA granted a five-year exemption, October 7, 2026 through October 7, 2031, allowing Aurora and other qualifying Level-4 carriers to use alternative warning beacons in specified circumstances. Because competitors can use it, it is regulatory support, not an Aurora moat. [FMCSA, Federal Register exemption, pp. 1–5](https://public-inspection.federalregister.gov/2026-20734.pdf).
- The federal automated-vehicle strategy is a policy program, not product approval or pre-emption of all state operating requirements. [U.S. Department of Transportation, “America Leads: DOT’s National Strategy for Automated Vehicles”](https://www.transportation.gov/policy-initiatives/automated-vehicles/america-leads-dots-national-strategy-automated-vehicles).

Regulatory exposure includes authorization revocation, changes to crash-reporting or vehicle standards, inconsistent state rules, liability allocation after a crash, and future requirements that increase vehicle or remote-support costs.

## Outside views and contrary evidence

Outside evidence was used only to identify issues; no analyst price target, rating, consensus estimate or market quote was used.

- The Associated Press reported in late 2024 that launch had slipped from 2024 to April 2025. Actual April 2025 launch confirmed the schedule slip. This history makes the 2026 production delay more than an isolated forecasting error. [AP, “Aurora delays driverless truck launch,” November 2024](https://apnews.com/article/aurora-driverless-trucks-launch-delayed-14a5b990ef808e90c1ea28cd94a9aa4a). [O, subsequently verified]
- Practitioner/investor discussion argues that Aurora’s highway lead may be only about a year and that OEMs can wait or multi-source. The claimed one-year interval cannot be verified, but Kodiak’s filing and the Torc, Waabi and Plus programs verify credible alternatives and OEM bargaining power. [Reddit, r/AuroraInnovation competition discussion](https://www.reddit.com/r/AuroraInnovation/comments/1q1iylz/aurora_and_her_competition_discussion/). [O, partly verified]
- A 2025 short thesis emphasized burn, dilution, OEM disagreement and Kodiak’s leaner spending. Filings verify high burn, dilution and the PACCAR observer episode. They do not establish that Aurora’s architecture is structurally higher cost, and the later International observer-free launch resolved the immediate PACCAR operating constraint. [Bleecker Street/Sohn, 2025 presentation, p. 48](https://cdnc.heyzine.com/files/uploaded/37d67ed36a7f7aeaed7b1b555d5e2d658cadb640.pdf). [O, partly verified]
- A Glassdoor snapshot showed 3.6/5 across 272 anonymous reviews, 53% recommending the employer and 2.9/5 for senior management. Reviews mention strong technology and compensation alongside leadership and cost-pressure concerns. Anonymous reviews cannot establish execution quality or forecast inputs. [Glassdoor, Aurora Innovation reviews](https://www.glassdoor.com.au/Reviews/Aurora-Innovation-Reviews-E1834014.htm). [O, unresolved]
- Sell-side earnings-call discussion focused on the production delay, cash use and MOU-to-contract conversion. Those topics are verified in filings; associated estimates and ratings are excluded. [Investing.com, Q3 2026 earnings-call transcript](https://au.investing.com/news/stock-market-news/earnings-call-transcript-aurora-innovation-posts-flat-eps-stock-falls-on-q3-2026-93CH-4723200). [O, topic only]

## Required concluding tables

### Baseline

USD millions. Negative working-capital investment represents a cash release.

| Line | Latest fiscal year: 2025 | Current YTD: 9M26 | Prior-year YTD: 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue [F/D] | 3 | 6 | 2 | **7** |
| Net income attributable to common [F/D] | (816) | (727) | (610) | **(933)** |
| Operating income [F/D] | (901) | (767) | (663) | **(1,005)** |
| D&A [F/D] | 30 | 18 | 17 | **31** |
| Capex [F/D] | 31 | 92 | 23 | **100** |
| Working-capital investment [D] | (58) | — | (40) | **(18)** |
| SBC, retained in net income [F/D] | 188 | 160 | 140 | **208** |
| Cost of revenue [F/D] | 17 | 21 | 11 | **27** |
| Derivative gain/(loss) [F/D] | 29 | (4) | 12 | **13** |
| Owner cash flow before normalization [D] | — | — | — | **(984)** |
| Owner cash flow excluding derivative gain [D] | — | — | — | **(997)** |

### Segments

Aurora has one reportable segment. The CODM uses net loss, rather than operating income, as the segment profit measure; there is no separate unallocated-cost line. [SEC, 2025 Form 10-K, Note 14, p. 77](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).

| Segment | Revenue, latest FY | Revenue, prior FY | Operating income/segment profit, latest FY | Operating income/segment profit, prior FY |
|---|---:|---:|---:|---:|
| Aurora Driver / whole company | 3 | — | **Net loss (816)** | **Net loss (748)** |
| Unallocated costs | N/A | N/A | None separately reported | None separately reported |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Existing issued patents and protected trade secrets covering elements of the Aurora Driver, sensing and development methods | Whole company | Protected IP | Prospective ability to preserve differentiated functionality, support pricing or reduce validation/development cost | Issued patent rights and legally protected nonpublic know-how; Aurora reports more than 2,000 awarded and pending patents, although it does not disclose the issued/pending split or economically essential claims | Patent expiry, invalidation, successful challenge, design-around, trade-secret leakage or technology substitution | **Outcome-dependent**: the barrier exists, but no price premium, lower unit cost or blocked rival has yet been demonstrated |
| Limited exclusive AUMOVIO generation-three hardware and hardware-as-a-service relationship | Whole company | Cornered resource | Prospective access to automotive-grade hardware and a per-mile model that could reduce upfront unit capital and manufacturing burden | Signed strategic agreement with defined, limited exclusivity and lifecycle support | March 31, 2031, early termination, contractual exclusions, supplier nonperformance or rival access to equivalent alternative systems | **Time-boxed** |

Evidence against durability: multiple competitors have alternative OEM and Tier-1 relationships; Volvo multi-sources Aurora and Waabi; key patent claims and expiries are undisclosed; AUMOVIO economics are not yet in reported revenue or cost.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| FirstLight lidar, Verifiable AI and claimed safety/performance advantages | **Product merit** unless protected by specific enforceable IP; rivals can attempt alternative sensing and validation architectures | Product performance and execution evidence; later outcome assumptions |
| 500,000 commercial driverless miles, 100% on-time delivery and 91 Texas-authorized vehicles | **Result mistaken for cause**; installed units and performance do not identify what prevents imitation | Operational execution and safety evidence |
| Virtual Testing Suite, engineering team, culture and R&D spending | **Capability claim** without quantified, rival-unmatched cost, yield or validation-cycle evidence | R&D efficiency and execution |
| PACCAR, Volvo, International, Roush, Fabrinet, Uber, NVIDIA and customer partnerships | **Support rivals can obtain**; most are nonexclusive, and Volvo also works with Waabi | Supply, OEM, channel and execution risk |
| Data from Uber, fleet operations and simulations | **Contingent or unproven proprietary-data claim**; exclusive access and measurable product improvement versus rivals are not disclosed | Product-validation assumptions |
| Texas authorization and FMCSA warning-beacon exemption | **Support rivals can obtain**; both are regulatory permissions available to qualifying competitors | Regulatory risk and operating eligibility |
| Large freight TAM, driver shortages and unmet need | **Market opportunity**; attractive demand also invites entry | Demand assumptions, not terminal competitive returns |
| DaaS recurring revenue, Charger 500-truck MOU, 30,000-truck target | **Contingent or unproven**; the MOU is nonbinding and scale is not deployed | Commercial adoption, funding and execution |
| $1.034 billion unrestricted liquidity and no debt | **Cushion**; funding buys time but prevents no rival from competing | Runway and dilution risk |
| First commercial highway launch and current route head start | **Head start**; competitors have active programs and the lead is not contractually locked in | Adoption timing and execution |
| Claimed 20% shipper savings and higher utilization | **Product merit/company illustration**; not yet demonstrated in reported margins | Unit-economics assumptions |
| Brand, safety trust and customer reputation | No measured premium, preference or retention advantage has been disclosed | Customer adoption evidence; currently nowhere in terminal return |
| Scale, network effects and lower unit cost | Current revenue and gross margin do not demonstrate them; fleet size is a **result**, not the barrier | Prospective unit economics only |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can production reach 20 trucks weekly and more than 200 deployed trucks by February 2027? | Ramp was six weeks late because of material availability, component quality and end-of-line testing; 200-truck target moved from year-end to February. [Q3 shareholder letter, slides 4 and 8](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm) | Q4/2026 10-K production and deployed-truck disclosure corroborated by OEM output or updated TxDMV fleet data |
| Will nonbinding customer interest convert to enforceable DaaS revenue? | Charger’s 500-truck arrangement is an MOU requiring definitive documents; customer minimums, termination and renewal terms are undisclosed | Signed contracts, binding purchase commitments, remaining performance obligations, pricing and cancellation disclosures |
| What does one mature truck actually earn? | Management illustrations imply $212,500+ DaaS or about $400,000 TaaS revenue per year, but TTM gross margin is negative 285.7% | Audited revenue, hardware/support/fuel/insurance/remote-operations cost, miles, uptime and contribution margin per truck and model |
| Is driverless safety superior after adjusting for exposure and operating domain? | Aurora reports operational milestones, but NHTSA says raw SGO reports are not normalized and cannot support direct comparisons | Independently verified driverless miles, crashes, tow-aways, injuries, interventions and ODD-adjusted human benchmarks |
| Will AUMOVIO generation-three hardware arrive at the stated cost and timing? | The agreement is signed and limited-exclusive, but generation-three economics are not yet reported | Production validation, OEM acceptance, 2H27 deployment, per-mile hardware charge, warranty and failure-rate disclosure |
| How much OEM and supplier bargaining power will Aurora face? | Volvo also integrates Waabi; PACCAR’s prototype-part request affected Aurora’s deployment; several components are single-sourced | Firm OEM volume commitments, exclusivity scope, manufacturing allocation, liability terms and second-source qualification |
| How much additional dilution is required before self-funding? | Negative $984 million TTM owner cash flow, approximately $1.034 billion unrestricted liquidity and a $1 billion ATM authorization | Quarterly cash burn, fleet capex, ATM issuance, updated diluted share count and demonstrated positive gross margin |
| Can the operating domain expand beyond limited Texas routes without reliability loss? | Current activity is concentrated in Texas freight corridors; weather, endpoints and construction complicate expansion | Route-level autonomous miles, weather/ODD coverage, intervention data, permits and customer service metrics in new geographies |
| Are current customers retained and diversified? | Customer concentration, contract duration and renewal rates are undisclosed; present revenue is only $7 million TTM | Customer-level revenue concentration, contract duration, repeat-load/renewal rates, churn and binding backlog |