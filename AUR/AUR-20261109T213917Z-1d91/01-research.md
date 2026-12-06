# Aurora Innovation, Inc. (AUR) — research stage

All dollars are U.S. dollars. Figures are in millions unless stated otherwise. **SF** means sourced fact, **D** derived amount, **J** judgment, and **MG** management guidance—not an adopted forecast. Every linked source was retrieved or rechecked on **2026-11-09 at 15:58 CST**.

The filing set reviewed was Aurora’s SEC-filed [2021 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1828108/000162828022005886/aur-20211231.htm), [2022 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000020/aur-20221231.htm), [2023 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1828108/000182810824000028/aur-20231231.htm), [2024 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1828108/000182810825000028/aur-20241231.htm), [2025 10-K, Items 1, 1A, 7 and 8](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), and the latest [September 2026 10-Q, financial statements, notes and MD&A, pp. 4–24](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

## Principal findings

- **SF:** Aurora has moved beyond a pure development company: it launched driverless commercial freight service in April 2025 and says it surpassed 500,000 commercial driverless miles by September 2026. But the financial scale remains experimental: TTM revenue was only **$7 million**, versus a **$933 million net loss** and **$1.005 billion operating loss**.
- **D:** TTM reported owner cash flow under the required bridge was **negative $984 million**. Removing the non-operating $13 million derivative gain makes it at least **negative $997 million**; an unquantified gain from remeasuring nonmarketable equity securities means fully normalized cash loss cannot yet be established.
- **SF:** The September 23 guidance is already wrong and superseded. Aurora reduced 2026 revenue guidance from $14–$16 million to approximately $9 million and moved the 200-truck milestone from year-end 2026 to the end of February 2027, attributing the change to a production ramp about six weeks behind plan.
- **J:** Aurora does not yet have an evidenced structural moat. Its defensible assets are limited to granted IP and trade secrets, proprietary Uber data, and a narrow AUMOVIO arrangement whose limited exclusivity ends no later than March 31, 2031. Fleet size, mileage, OEM relationships and safety claims are promising evidence or head starts, not yet barriers that rivals cannot reproduce.
- **SF/J:** Liquidity is substantial but not surplus in the ordinary sense. September unrestricted cash and investments were $1.034 billion, only about one year of current owner-cash consumption. Using a $1.0 billion minimum operating-liquidity judgment leaves just **$34 million of excess assets**.
- **SF/D:** Serial equity funding is central to the business. Common-stock proceeds were $2.546 billion from 2023 through September 2026, while basic shares rose approximately 79.9% from year-end 2021 to the latest disclosed count. Another $1.0 billion ATM authorization was put in place on October 28, 2026.

The reproducible arithmetic is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261109T213917Z-1d91/workings/01-research-baseline.ps1).

## Valuation date and security

- **Valuation date:** **2026-11-09**, obtained from `Get-Date`; the observed shell time was 15:57:55 CST.
- **Security:** **Aurora Innovation, Inc. Class A common stock, par value $0.00001, ticker AUR, listed on the Nasdaq Stock Market LLC.** This is the listed class named on the latest 10-Q cover. Class B is unlisted and carries ten votes per share; Class A carries one. Both classes have identical dividend and liquidation rights, and Class B generally converts to Class A upon transfer or holder election. [SEC, Aurora September 2026 Form 10-Q, cover and Note 5](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)
- No market quote, price target, consensus estimate or reverse DCF was used.

## Baseline financial inputs

### TTM construction

TTM equals fiscal 2025 plus the nine months ended September 30, 2026, less the corresponding 2025 nine-month period. The source tables are Aurora’s [2025 Form 10-K, Consolidated Statements of Operations and Cash Flows](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) and [September 2026 Form 10-Q, pp. 5 and 8–9](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

Working-capital investment is the negative of cash-flow-statement movements in operating assets and other operating liabilities. The separately disclosed operating-lease-liability movement is excluded because it is not ordinary working capital; lease expense remains in net income.

| Line | FY 2025 SF | 9M 2026 SF | 9M 2025 SF | TTM D |
|---|---:|---:|---:|---:|
| Revenue | $3 | $6 | $2 | **$7** |
| Net income attributable to common | (816) | (727) | (610) | **(933)** |
| D&A | 30 | 18 | 17 | **31** |
| Capex | 31 | 92 | 23 | **100** |
| Working-capital investment | (58) | 0 | (40) | **(18)** |
| SBC expense | 188 | 160 | 140 | **208** |
| Cost of revenue | 17 | 21 | 11 | **27** |
| Operating income | (901) | (767) | (663) | **(1,005)** |
| Derivative gain/(loss) | 29 | (4) | 12 | **13** |

Recheck:

- **D:** Revenue = $3 + $6 − $2 = **$7**.
- **D:** Net loss = −$816 − $727 + $610 = **−$933**.
- **D:** D&A = $30 + $18 − $17 = **$31**.
- **D:** Capex = $31 + $92 − $23 = **$100**.
- **D:** Working-capital investment = −$58 + $0 − (−$40) = **−$18**, a cash release.
- **D:** SBC = $188 + $160 − $140 = **$208**.

### Owner cash flow

Reported owner cash flow:

\[
-\$933+\$31-\$100-(-\$18)+\$0=\mathbf{-\$984}
\]

- Normalized net loss after removing the $13 million derivative gain: **−$946 million**.
- Corresponding partially normalized owner cash flow: −$946 + $31 − $100 − (−$18) = **−$997 million**.
- SBC is already an expense in net income and is not added back.
- Net borrowing is zero because Aurora reports no funded debt.
- Aurora says 9M 2026 other income included unrealized gains from remeasuring nonmarketable equity securities but does not quantify the gain. Therefore **−$997 million is not a complete normalization** and the normalized deficit may be larger. [September 2026 10-Q, MD&A “Other income, net,” p. 20](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

### Five-year history and ratios

Amounts are SF; ratios are D. “n/m” means revenue was zero. The 2021–22 revenue was Toyota collaboration revenue, not commercial trucking revenue, so its ratios are not comparable with the current business. Commercial cost of revenue first appeared after the April 2025 launch. [2023 Form 10-K/A, Consolidated Statements of Operations and Cash Flows](https://www.sec.gov/Archives/edgar/data/1828108/000182810824000112/aur-20231231.htm); [2025 Form 10-K, pp. 60 and 63](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

| Fiscal year | Revenue | Operating loss / margin | Net loss / margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $82 | $(731) / −891.463% | $(755) / −920.732% | $16 / 19.512% | $48 / 58.537% | $84 / 102.439% | $220 / 268.293% |
| 2022 | 68 | (1,852) / −2,723.529% | (1,723) / −2,533.824% | 22 / 32.353% | 15 / 22.059% | (37) / −54.412% | 156 / 229.412% |
| 2023 | 0 | (835) / n/m | (796) / n/m | 21 / n/m | 15 / n/m | (23) / n/m | 160 / n/m |
| 2024 | 0 | (786) / n/m | (748) / n/m | 21 / n/m | 34 / n/m | 25 / n/m | 144 / n/m |
| 2025 | 3 | (901) / −30,033.333% | (816) / −27,200.000% | 30 / 1,000.000% | 31 / 1,033.333% | (58) / −1,933.333% | 188 / 6,266.667% |
| TTM | 7 | (1,005) / −14,357.143% | (933) / −13,328.571% | 31 / 442.857% | 100 / 1,428.571% | (18) / −257.143% | 208 / 2,971.429% |

- **D:** 2025 commercial gross margin was ($3 − $17) / $3 = **−466.667%**.
- **D:** TTM gross loss was $7 − $27 = **−$20 million**, or **−285.714%**.
- **J:** These ratios show the cost of operating a pre-scale service, not steady-state margins. Extrapolating them would be inappropriate.

### Non-recurring and comparability items

| Period | Amount and income-statement line | Treatment |
|---|---|---|
| 2021 | SF: $20 derivative-liability expense; $15 ATG transaction costs in SG&A; $8 noncash severance; $5 tax benefit/valuation-allowance movement | Remove derivative expense, acquisition costs and severance when normalizing. Tax item is noncash and unusual. |
| 2022 | SF: $1.114 billion goodwill impairment; $114 million derivative-liability gain | Remove both. The goodwill charge is the dominant reason for the 2022 net loss. |
| 2023 | SF: $20 million derivative-liability expense | Remove when normalizing. |
| 2024 | SF: $24 million derivative-liability expense | Remove when normalizing. |
| 2025 | SF: $29 million derivative-liability gain | Remove when normalizing. |
| TTM | D: $13 million derivative-liability gain | Remove; partially normalized owner cash flow becomes −$997 million. |
| 9M 2026 | SF: other income included an unrealized nonmarketable-equity remeasurement gain, amount undisclosed | Unresolved; a full TTM normalization cannot be calculated. |
| 2021–22 revenue | SF: $82 million and $68 million were Toyota collaboration revenue; the project produced no revenue after 2022 | Do not treat as recurring commercial trucking revenue. |

Aurora recorded no additional material impairment, restructuring, settlement or sale gain/loss from 2023 through September 2026. No material loss contingencies were recorded. [2025 10-K, Notes 2, 7 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

### Current guidance and the superseded guidance

The earlier guidance is materially wrong as a current baseline.

| Date | Management statement | Status |
|---|---|---|
| Sep. 23, 2026 | MG: FY2026 revenue $14–$16 million, $80 million exit revenue run rate, 200 driverless trucks at year-end | **Superseded.** [SEC-filed Investor Day presentation, slides 39–40](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm) |
| Oct. 28, 2026 | MG: FY2026 revenue approximately $9 million; exceed 200 trucks by end-February 2027; production rate approximately 20 trucks/week by early December | Current, but production is about six weeks behind the prior plan. [Q3 shareholder letter, pp. 8 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm) |
| Oct. 28, 2026 | MG: approximately $250 million Q4 cash use and more than 1,000 driverless trucks at year-end 2027 | Current management target, not an observed result. |
| Sep.–Oct. 2026 | MG: gross-margin run-rate breakeven in 1H 2027 at about 500 trucks; positive free-cash-flow run rate at exit 2028; 2030 revenue $5 billion+, gross margin about 60%, 30,000+ trucks and capex below 1% of revenue | Long-range targets, not baseline assumptions. [Investor Day slides 42–46](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm) |
| Oct. 28, 2026 | SF/MG: Charger Logistics MOU contemplates 500 customer-owned DaaS trucks in 2027–28 | Explicitly **non-binding** and subject to definitive documentation. [Q3 shareholder letter, pp. 2–3 and 13](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm) |

## Balance sheet, debt, excess assets and shares

### Liquidity and obligations

At September 30, 2026:

- **SF:** Cash and equivalents were **$141 million** and short-term investments **$893 million**, for **$1.034 billion unrestricted liquidity**.
- **SF:** Restricted cash was **$17 million**, comprising $4 million current and $13 million long-term; it is excluded from excess assets.
- **SF:** Investments were primarily $518 million of Treasury securities and $375 million of corporate bonds.
- **SF:** Aurora had **no funded debt** and therefore no debt maturities. The $80 million operating-lease liability is not treated as debt in the owner-cash bridge.
- **SF:** December 2025 undiscounted lease payments were $24 million in 2026, $21 million in 2027, $19 million in each of 2028 and 2029, $12 million in 2030 and $19 million thereafter; present lease liability was $84 million.
- **SF:** Non-cancellable purchase commitments at December 2025 were $79 million for 2026 and $13 million for 2027. [2025 10-K, Notes 8 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

**J — minimum operating balance:** $1.0 billion. This is approximately one year of partially normalized TTM owner-cash consumption and is consistent with management’s statement that current liquidity covers at least twelve months while further capital will be needed.

**D — excess assets:** $1.034 billion unrestricted liquidity − $1.0 billion minimum = **$34 million**. The $17 million restricted cash, $617 million acquired technology asset and tax attributes are excluded. The NOLs are not a separately valued asset at this stage: Aurora had a $1.297 billion deferred-tax valuation allowance, and use is subject to taxable income and ownership-change limitations. [2025 10-K, Note 11, income taxes](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

### Share count

- **SF:** October 21, 2026 cover-page count: 1,730,329,427 Class A plus 290,118,430 Class B = **2,020,447,857 basic shares**.
- **SF:** September 30 instruments included approximately 109 million unvested RSUs, 77 million options with a $2.26 weighted-average strike, and 5 million contingent earnout shares.
- **D:** Gross fully diluted count = 2,020,447,857 + 109,000,000 + 77,000,000 + 5,000,000 = **2,211,447,857 shares**.
- **D:** Potential option exercise proceeds are approximately **$174.02 million**; these are not counted as cash before exercise. A later valuation should use the treasury-stock method where appropriate.
- **SF:** Twelve million public and nine million private warrants expired at 5 p.m. New York time on November 3, 2026; they are excluded at the valuation date.
- **Limitation:** The exact November 9 basic count cannot be established because ATM issuance after the October 21 cover-page date has not yet been disclosed. The 2.020 billion figure is therefore the best-supported—not necessarily exact—current count. [September 2026 10-Q, cover, Notes 5–7 and Item 5, pp. 12–16 and 24](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

GAAP diluted weighted-average shares are not useful because the losses make the awards antidilutive.

## Company investigation

### Business model

Aurora has one reportable segment centered on the Aurora Driver, a Level 4 system comprising software, lidar, radar, cameras, compute, maps and operational services. Its first commercial application is highway freight; passenger mobility and local delivery remain future applications. [2025 10-K, Business, pp. 1–12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

There are two intended operating models:

1. **Transportation as a Service, or TaaS.** Aurora owns or leases the truck, hardware and some terminal infrastructure, operates the service and charges for transportation. Current contracts generally contain one performance obligation, with revenue determined per mile or by a comparable mechanism and recognized as freight travels from origin to destination. Invoices are normally due in 30 days. [September 2026 10-Q, revenue-recognition policy, pp. 10–11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

2. **Driver as a Service, or DaaS.** The carrier is expected to buy, finance, own and operate the truck while paying Aurora a per-mile software/service fee. OEMs and partners would manufacture the truck and hardware and provide maintenance, financing, terminals and roadside support. This is the intended asset-light model, but the large-scale transition has not yet occurred.

The owner-cash drivers are therefore:

- deployed driverless trucks;
- paid and loaded miles per truck;
- revenue per mile and fuel-surcharge treatment;
- truck, sensor and compute cost;
- fuel, terminal, maintenance, remote-support and insurance expense;
- route and customer-site coverage inside the approved operational design domain;
- the share of fleet capex borne by Aurora rather than customers;
- continuing R&D needed for safety validation, additional weather and route capabilities;
- equity issuance and SBC needed to finance losses.

### Unit economics

Observed economics remain negative:

- **D:** TTM revenue per dollar of cost of revenue was $7 / $27 = **$0.259**.
- **D:** TTM gross loss was **$20 million** and gross margin **−285.714%**.
- **SF:** Vehicles in PP&E rose from $42 million at December 2025 to $126 million at September 2026 while TTM capex reached $100 million, demonstrating that current TaaS scaling is capital-intensive. [2025 10-K, Note 9](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [September 2026 10-Q, Note 9 and cash flows](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

Management’s Investor Day illustration was:

- **D/MG:** TaaS: approximately $2.00/mile × 200,000 miles = **$400,000 annual revenue per fully utilized truck**, including fuel surcharge.
- **D/MG:** DaaS: at least $0.85/mile × 250,000 miles = **at least $212,500 annual revenue per fully utilized truck**.
- **MG:** Run-rate gross-margin breakeven at roughly 500 trucks in 1H 2027. [Investor Day slides 41–43](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm)

These are targets, not measured unit economics. Aurora does not disclose the purchase price borne by DaaS customers, AUMOVIO’s per-mile hardware charge, support labor per truck, endpoint expense, insurance allocation, route deadhead miles or maintenance cost by truck cohort. Consequently, contribution margin, customer payback and mature return on capital cannot yet be established.

A contrary customer signal is important but not decisive: Werner CFO Christopher Wikoff told a conference that the technology was credible but that the economics were not currently favorable and that the allocation of accident liability remained gray. This is an outside view, not a company-wide fact; it is consistent with Aurora’s current gross loss and the absence of disclosed binding DaaS economics. [Trucking Dive, “Werner backs autonomous trucks, but economic and liability hurdles remain,” paragraphs 51–63](https://www.truckingdive.com/news/werner-backs-autonomous-trucks-but-economic-and-liability-hurdles-remain/832549/)

### Customers and suppliers

**Customers and channels.** Aurora launched with Hirschbach and Uber Freight and has disclosed supervised or commercial work with FedEx, Schneider, Volvo Autonomous Solutions, Werner, McLane, Detmar and others. Uber Freight and McLeod provide network or transportation-management-system integration; Ryder is being used for maintenance support. [2025 10-K, Business, pp. 2–3](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

The financial statements do not disclose customer revenue concentration, remaining performance obligations, cancellation terms or binding truck orders. Given only $7 million TTM revenue, the absence of concentration data is material. Carrier bargaining power is currently high because carriers can continue using human-driven trucks and can test multiple developers; Werner works with both Aurora and Kodiak.

**Suppliers.** Aurora depends on PACCAR and Volvo for redundant autonomous-ready platforms; Roush for current upfitting; Fabrinet for the second-generation hardware kit; and AUMOVIO for the planned third-generation hardware and fallback system. It also identifies single-source GPUs, lidar, electronic-control units and radar. [2025 10-K, Risk Factors, pp. 27–29](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

This supplier power is already visible operationally. Aurora said its fall 2026 ramp was constrained by material availability, component quality and end-of-line testing issues, causing the six-week delay. AUMOVIO is intended to be the sole supplier and full-lifecycle provider of the next-generation system, making its limited exclusivity both an asset and a dependency.

### Industry and competitors

The relevant structure has two layers:

- **Truck OEMs are concentrated.** PACCAR had 29.9% of 2025 U.S./Canada Class 8 retail sales; Daimler had 39.6% of North American Class 8; Volvo and Mack held 8.4% and 8.0% respectively. [PACCAR 2025 10-K, Business—market share](https://www.sec.gov/Archives/edgar/data/731288/000119312526057047/pcar-20251231.htm); [Daimler Truck 2025 Annual Report, Table B.05](https://www.daimlertruck.com/fileadmin/user_upload/documents/investors/reports/annual-reports/2025/daimler-truck-ir-annual-report-2025-incl-combined-management-report-dth-ag.pdf); [Volvo Group Q4 2025 presentation, heavy-duty market-share table](https://www.volvogroup.com/content/dam/volvo-group/markets/master/investors/reports-and-presentations/interim-reports/2025/volvo-group-25q4-presentation-material.pdf)
- **D:** PACCAR plus the Volvo brand represent approximately **38.3%** of the reported 2025 heavy-truck market, a useful proxy for Aurora’s partner-platform reach. It is not autonomous-trucking share and excludes Mack.
- **Autonomy-provider market shares are not measurable.** Revenue and vehicle counts are too small, operating domains differ, and companies report incompatible measures such as supervised miles, paid hours, loads and vehicles.

| Provider | Current evidence and economics |
|---|---|
| **Aurora** | SF/D: $7 million TTM revenue, $1.005 billion operating loss; company says 500,000+ commercial driverless miles and 20+ trucks built/entering the fleet. |
| **Kodiak AI** | SF: 2025 revenue $3.8 million, operating loss $112.625 million and operating cash use $94.442 million. Atlas was its sole customer with driverless vehicles in March 2026. By autumn 2026 it reported 37 Atlas-owned driverless trucks, 40,000+ paid driverless hours and a binding initial 100-truck order, primarily in constrained Permian Basin industrial service. [Kodiak 2025 10-K, financial statements and customer concentration](https://www.sec.gov/Archives/edgar/data/1853138/000162828026016910/kdk-20251231.htm); [Kodiak, Atlas delivery announcement](https://kodiak.ai/news/kodiak-delivers-western-star-49x-trucks-atlas) |
| **Torc/Daimler** | SF: Daimler-owned Torc still tests public-road vehicles with safety drivers and states commercial availability is planned for 2027. Daimler’s redundant Freightliner platform and 39.6% Class 8 share give it a powerful OEM channel. No stand-alone Torc economics are disclosed. [Torc FAQ, commercial timing and testing sections](https://torc.ai/frequently-asked-questions/) |
| **Waabi/Volvo** | SF: Waabi and Volvo began Dallas–Houston customer operations for Warp in October 2026, but an observer remains in the driver’s seat. Volvo’s willingness to integrate both Aurora and Waabi shows that Aurora’s Volvo relationship is not exclusive distribution control. No public stand-alone economics. [Waabi, “Volvo and Waabi Kick Off Customer Operations,” operations section](https://waabi.ai/insights/volvo-and-waabi-kick-off-customer-operations-in-texas-starting-with-warp) |
| **PlusAI** | SF: Factory-integration programs cover TRATON’s Scania, MAN and International, plus IVECO and Hyundai. Its current Texas trial uses International trucks and Ryder; commercial driverless launch remains targeted for 2027. [PlusAI SuperDrive product page, partnerships and Texas trial](https://www.plus.ai/solutions/superdrive) |
| **Others** | Aurora identifies Waymo, Tesla, Zoox/Amazon, Motional, Stack and Mobileye as competitors. Some have much larger parents and adjacent passenger-vehicle data, but comparable autonomous-truck economics are unavailable. [2025 10-K, Risk Factors, pp. 17–18](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) |

Entry requires large R&D expenditure, safety validation, redundant hardware and OEM integration. Those are formidable costs, but numerous well-funded firms have already entered, so they do not establish efficient-scale protection. Substitutes include human-driven trucking, rail/intermodal freight and OEM-owned autonomy systems.

### Management, incentives and capital allocation

Chris Urmson, a co-founder, has been CEO since 2017 and is also chairman. David Maday has been CFO since June 2023; Ossa Fisher is president and Shelley Webb chief legal officer. Sterling Anderson left his executive role in June 2025 and the board in August 2025. [2026 proxy, directors and executive officers, pp. 8–12 and 29–40](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000044/aur-20260402.htm)

- **SF:** Urmson’s 2025 reported compensation was $879,048: $479,167 salary, $168,081 stock awards and $231,800 incentive compensation.
- **SF:** Incentive goals included technology, product and operational milestones. Despite acknowledging areas needing improved execution, the board used a 100% company performance multiplier for 2025.
- **J:** Management deserves credit for reaching commercial driverless operation and retaining a debt-free balance sheet, but the six-week production delay shortly after issuing the September targets is negative evidence about short-horizon forecasting and manufacturing execution.

Capital allocation:

- **SF:** Aurora acquired Uber ATG in 2021 for $1.916 billion of equity consideration and OURS Technology for approximately $41 million. ATG brought $311 million cash, $546 million IPR&D and $1.060 billion goodwill.
- **SF:** Aurora impaired $1.114 billion of goodwill in 2022. The remaining acquired technology asset was put into service in Q2 2025, has a ten-year estimated life and remained at $617 million at September 2026 because amortization is proportional to recognized revenue.
- **D:** Common-stock proceeds were $840 million in 2023, $497 million in 2024, $916 million in 2025 and $293 million through September 2026: **$2.546 billion total**.
- **D:** Shares rose from approximately 1.123 billion at December 2021 to 2.020 billion at the latest cover-page date, an increase of **79.915%**.
- **SF:** Aurora has paid no dividends, repurchased no meaningful shares and taken on no funded debt. Cash has gone primarily to R&D, fleet hardware, acquisitions and operating losses.
- **J:** The balance-sheet outcome of the acquisitions is mixed: the goodwill was fully impaired, but the remaining acquired technology and staff may have contributed to the driverless launch. A return on those acquisitions cannot be isolated from public disclosure.

### Governance and ownership

- **SF:** Class B carries ten votes per share. As of December 31, 2025, the three founders controlled approximately 46% of voting power.
- **SF:** At March 23, 2026, Urmson beneficially owned 5.756 million Class A and 140.832 million Class B shares, representing 29.9% of voting power. All directors and executives together held 30.5%.
- **SF:** Other disclosed holders included Uber affiliate Neben Holdings with 325.973 million Class A shares, T. Rowe Price with 257.919 million, Morgan Stanley with 143.446 million, Baillie Gifford with 82.132 million, Index Ventures with 37.912 million Class B and Amazon with 35.240 million Class B. Holder dates vary and the percentages predate later ATM issuance. [2026 proxy, beneficial ownership table, pp. 49–52](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000044/aur-20260402.htm)
- **SF:** Seven of eight directors were independent, but Urmson combines chairman and CEO roles.
- **J:** The dual-class structure, combined CEO/chair role and large remaining equity authorization reduce outside shareholders’ control over dilution and strategic decisions.

Related parties:

- Aurora spent $76.7 million with Amazon affiliates in 2025 for cloud services and goods and another $13.8 million in January–February 2026.
- It paid Uber $6.7 million in 2025 for outsourced data-labeling services.
- Uber’s affiliate granted an irrevocable proxy over certain shares, generally requiring proportional voting except above a specified threshold. [2026 proxy, Related Person Transactions, pp. 53–55](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000044/aur-20260402.htm)

PwC issued unqualified opinions on the 2025 financial statements and internal control; R&D was the critical audit matter. September 2026 disclosure controls were effective. The 2023 10-K/A corrected typographical errors and an omitted audit-report sentence and explicitly did not change PwC’s opinion. KPMG’s 2023 replacement involved no reported disagreement or reportable event. [2025 10-K, PwC report, pp. 57–58](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [2023 10-K/A, Explanatory Note](https://www.sec.gov/Archives/edgar/data/1828108/000182810824000112/aur-20231231.htm); [March 2023 auditor-change filing, Item 4.01](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000049/prospectussupplement-8xkau.htm)

### Litigation and regulation

Aurora reported no individually or collectively material pending proceeding and no material loss contingency at September 30, 2026. Product liability, recalls, cybersecurity, privacy, lidar radiation rules and accident-reporting obligations remain material operating exposures rather than presently accrued cases. [September 2026 10-Q, Note 11 and Part II Item 1](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

Key regulation:

- **Federal crash reporting:** NHTSA’s third amended Standing General Order, effective June 16, 2025, requires specified ADS crashes to be reported when ADS was active within 30 seconds of the event. Serious reports are due within five days and less severe qualifying crashes monthly. NHTSA warns that public counts are not normalized for mileage, vehicle count or operational domain, so raw crash counts cannot support a safety comparison. [NHTSA, Standing General Order crash-reporting overview, “Data and Limitations”](https://www.nhtsa.gov/es/node/103486)
- **FMCSA exemption:** Aurora and other qualifying Level 4 carriers may use cab-mounted warning beacons instead of manually placed roadside devices from October 7, 2026 through October 7, 2031. Because other carriers can use it with notice, it is regulatory support rather than an Aurora moat. [FMCSA, “Grant of Application for Exemption From Aurora Operations, Inc.,” Summary and Dates](https://www.fmcsa.dot.gov/safety/carrier-safety/grant-application-exemption-aurora-operations-inc)
- **Texas:** Commercial Level 4/5 operators have needed active TxDMV authorization since May 28, 2026. TxDMV can suspend, revoke or restrict authorization for unsafe operation. Aurora’s individual authorization was not located in the public materials reviewed, although its continued Texas operation implies compliance; that inference is not treated as a sourced fact. [TxDMV, Automated Vehicles Regulatory Program, authorization and enforcement sections](https://www.txdmv.gov/AVprogram)
- **California:** New rules permit heavy-duty AV applications but require staged testing and 500,000 miles for heavy-duty vehicles in each phase plus a safety case. As of October 22–23, 2026, Aurora appeared only on the testing-with-a-driver list—not the driverless-testing or deployment lists. [California DMV, April 28 regulations announcement](https://www.dmv.ca.gov/portal/news-and-media/new-autonomous-vehicle-regulations-strengthen-oversight-and-enforcement-authorize-trucks-and-transit/); [California DMV permit holders](https://qr.dmv.ca.gov/portal/vehicle-industry-services/autonomous-vehicles/autonomous-vehicle-testing-permit-holders/)

### Outside views

Outside material was used only to identify questions:

- Werner’s comments raise the unresolved carrier economics, endpoint-labor and liability allocation questions. Those questions are supported independently by the SEC-filed negative gross margin and lack of disclosed DaaS contract economics.
- Retail discussion concentrates on dilution, $0.85-per-mile DaaS margin and the importance of a binding first DaaS order. The dilution and non-binding-order concerns are verified by the ATM and Charger disclosures; retail valuation opinions were not used. [Reddit AURstock, 2026 retail-investor thread](https://www.reddit.com/r/AURstock/comments/1vtkj21/retail_investor_town_hall_2026_main_thread/)
- Glassdoor reported 3.6/5 from 272 anonymous reviews. Because of selection bias and the inability to verify individual accounts, this is only a weak employee-sentiment lead and changes no analytical input. [Glassdoor, Aurora Innovation reviews](https://www.glassdoor.com/Reviews/Aurora-Innovation-Reviews-E1834014.htm)
- Sell-side ratings, price targets, consensus estimates and the market quote were excluded.

## Required ending tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | SF: $3 | SF: $6 | SF: $2 | D: **$7** |
| Net income attributable to common | SF: $(816) | SF: $(727) | SF: $(610) | D: **$(933)** |
| D&A | SF: $30 | SF: $18 | SF: $17 | D: **$31** |
| Capex | SF: $31 | SF: $92 | SF: $23 | D: **$100** |
| Working-capital investment | D: $(58) | D: $0 | D: $(40) | D: **$(18)** |
| SBC expense | SF: $188 | SF: $160 | SF: $140 | D: **$208** |
| Reported owner cash flow | — | — | — | D: **$(984)** |
| Partially normalized owner cash flow | — | — | — | D: **at least $(997)** after removing the $13 derivative gain; nonmarketable-equity remeasurement remains unquantified |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Awarded patents and trade secrets covering Aurora Driver, FirstLight and related technology | Protected IP | J: Potential product differentiation, defensive leverage and ability to retain pricing or demand | SF: Legally granted patent claims and nonpublic technical know-how. Aurora reports more than 2,000 awarded and pending patents combined, but does not separate the issued count or give expiry dates. [2025 10-K, “Aurora’s Competitive Advantages” and IP section](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) | Patent expiry, invalidation, design-around, trade-secret leakage or technology displacement | **Outcome-dependent**; a time-boxed schedule cannot be assigned without the patent register |
| Limited exclusivity and dedicated next-generation hardware arrangement with AUMOVIO | Cornered resource | SF/J: Contracted access to industrialized hardware, fallback integration and lifecycle service on a per-mile basis, potentially reducing Aurora’s manufacturing and upfront-capital burden | SF: Strategic Partnership Agreement has defined, limited mutual exclusivity and makes AUMOVIO the planned sole supplier of the future-generation system | March 31, 2031, earlier termination, contractual exclusion, supplier failure or successful rival/alternative sourcing | **Time-boxed** |
| Proprietary anonymized Uber trip-demand and trip-economics data | Proprietary data and evidence base | SF/J: Improves market selection and capability-roadmap prioritization | SF: Aurora receives nonpublic Uber data under its strategic relationship; rivals do not have that same dataset | Agreement or access ends, data becomes stale, Uber changes strategy, or rivals build comparable route/economics data | **Outcome-dependent** |

No moat is presently classified as structural beyond year 10. Principal erosion channels are rival entry and imitation, OEM and carrier multi-sourcing, supplier power, regulation, patent challenge, technology change and production-execution failure.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 500,000+ commercial driverless miles, 100% on-time delivery and 20+ trucks | Head start or result mistaken for cause; company-reported and not normalized against rivals | Evidence for product validation and execution; later outcome probability |
| FirstLight range, Verifiable AI, virtual testing, maps and claimed safety/reliability | Product merit unless protected by a specific granted claim; no measured price premium or unmatched rival result | Product capability and technical-risk assessment |
| Pending patents | Contingent or unproven | Outcome probability until granted and shown relevant |
| PACCAR, Volvo, Uber Freight, McLeod, Ryder, Roush and customer logos | Support rivals can obtain or a head start; relationships are not generally exclusive and Volvo also works with Waabi | Execution probability, channel access and supplier/customer risk |
| Founders, 1,900-person team, engineering talent and culture | Capability claim; no quantified result rivals cannot match | Execution risk and operating expense |
| Driver shortage, freight TAM and unmet need | Market opportunity that also attracts entry | Demand/outcome probability |
| $1.034 billion liquidity and debt-free balance sheet | Cushion, not a barrier | Funding runway and dilution risk |
| Charger 500-truck MOU, 30,000-truck objective and future OEM line production | Contingent or unproven; Charger is explicitly non-binding | Outcome probability |
| DaaS recurring per-mile model | Business model, not switching costs; customers have not demonstrated lock-in | Unit economics and reinvestment need |
| Common platform across trucking, passenger mobility and local delivery | Cushion/diversification and product merit | Potential R&D leverage, not terminal protection |
| FMCSA warning-beacon exemption and favorable federal strategy | Support rivals can obtain; exemption is industry-accessible | Regulatory risk and rollout timing |
| Fleet size, revenue growth, installed integrations and R&D spending | Result mistaken for cause | Operating evidence only |
| High fixed R&D and safety-validation cost | Entry burden, but not efficient-scale protection because numerous well-funded rivals already entered | Competitive intensity and funding risk |
| Current single-source components | Not an advantage; supplier dependency | Funding, production and margin risk |
| Brand and safety reputation | No measured preference or price premium | Adoption probability until demonstrated |
| Cost advantage, switching costs, network effects, counter-positioning and structural funding advantage | Not presently evidenced | Nowhere until primary evidence demonstrates the required benefit and barrier |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Will non-binding DaaS interest become binding, diversified orders? | Charger’s 500-truck MOU is explicitly non-binding; customer concentration and RPO are undisclosed. [Q3 shareholder letter, pp. 2–3 and 13](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm) | Executed contracts showing truck count, price, cancellation rights, delivery schedule, minimum miles and customer concentration |
| What does one mature DaaS truck actually earn? | Management illustrates $0.85+/mile and 250,000 miles, but discloses no hardware HaaS rate, support, insurance, endpoint or maintenance cost. Current TTM gross margin is −285.714%. | Cohort disclosure of paid/loaded miles, revenue, variable cost, support headcount, downtime and contribution margin |
| Can the production ramp recover from the latest miss? | The ramp was six weeks late due to material, component-quality and end-of-line issues; 20 trucks/week is targeted for early December and 200+ trucks for end-February. [Q3 shareholder letter, pp. 8 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm) | Quarterly builds, accepted deliveries, yield, rework, active trucks and utilization against the revised dates |
| Is safety performance superior after normalizing exposure and ODD? | Aurora reports 500,000 driverless miles and 100% on-time delivery. NHTSA warns its crash data are not normalized for miles, fleet or ODD. | Independently auditable miles, interventions, immobilizations, reportable crashes and severity by route/weather, compared on like-for-like exposure |
| How exclusive and economic are the OEM and AUMOVIO relationships? | AUMOVIO has limited exclusivity through March 2031 and is the planned sole next-generation supplier; Volvo also works with Waabi. | Full economics, exclusivity scope, minimum volumes, termination rights, hardware yield/cost and alternative-source qualification |
| Which routes and states can Aurora operate driverlessly? | Texas requires active authorization; California lists Aurora only for testing with a driver. | Official authorization records and driverless/deployment permits by state, route, weather and vehicle platform |
| How much more dilution is required? | TTM partially normalized owner cash loss is at least $997 million; unrestricted liquidity is $1.034 billion; another $1.0 billion ATM program is available. [September 2026 10-Q, Liquidity and Item 5](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) | Quarterly cash use, fleet capex, ATM issuance, customer-funded trucks and credible gross-margin evidence |
| Can Aurora retain its head start as Kodiak, Torc, Waabi and Plus scale? | Kodiak has a binding 100-truck Atlas order; Torc and Plus target 2027; Waabi is already running Volvo customer freight with an observer. | Comparable paid driverless highway miles, customer-owned trucks, binding orders, operating domains and unit economics |
| Who ultimately bears accident and insurance liability? | Werner describes unresolved gray areas between software-provider and carrier fault; Aurora does not disclose standard DaaS indemnity or premiums. | Executed customer contracts, insurer terms, claims history and regulatory/legal precedents |
| Will the $617 million acquired-technology asset be recovered? | It entered service in Q2 2025, amortizes in proportion to revenue and has not yet generated significant amortization; revenue remains only $7 million TTM. | Revenue-linked amortization, cash-flow contribution and future impairment testing by the relevant asset group |