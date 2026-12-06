# Cadence Design Systems, Inc. — research stage

**Ticker:** CDNS  
**Valuation date:** November 24, 2026, read from the local shell  
**Latest financial period:** September 30, 2026  
**Currency:** USD  
**Figure labels:** **S** = sourced; **D** = derived from sourced inputs; **J** = judgment. Parentheses indicate cash outflow only where stated.

## Research conclusion

Cadence is an engineering-software, semiconductor-IP and verification-hardware company, not a pure SaaS business. Its central economic engine is the installed base of chip-design workflows: engineers use Cadence tools over multi-year design programs, foundries validate the tools against manufacturing processes, and customers face retraining, flow-revalidation and tape-out risk if they switch. That captivity is supported by accumulated technical know-how, foundry/IP relationships and the scale needed to keep tools current at each process node.

The financial baseline is strong but needs four qualifications:

- TTM revenue was **$6.132 billion [D]**, operating income **$1.774 billion [D]**, operating cash flow **$1.968 billion [D]**, and capex-adjusted cash flow before acquisitions **$1.764 billion [D]**. The latter is not owner earnings because it adds back **$543 million [D] of SBC** and excludes **$2.322 billion [D] of acquisition cash spending**.
- **78% [S] of TTM revenue was recurring**, but the remaining 22% includes hardware, long-term IP and some SD&A licenses recognized up front. Revenue therefore retains delivery and product-mix volatility despite the subscription base.
- Reported TTM results contain only a partial year of Hexagon D&E, acquired February 23, 2026 for **$3.124 billion [S]**, including **$902 million of Cadence shares [S]**. The acquisition added structural-analysis assets but also substantial goodwill and acquired-intangible amortization.
- The clearest external cash-flow risk is export control: China represented **15% [S] of nine-month 2026 revenue**, and Cadence remains under audit and compliance obligations from its 2025 export-control settlement. Current rules are still changing.

Three fiscal years are sufficient for the baseline because Cadence’s licensing is predominantly recurring and normally spans two to three years. The company remains exposed to semiconductor design cycles, but its reported financials are less conventionally cyclical than semiconductor manufacturing or equipment.

The calculations are reproducible in [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261124T202029Z-45fa/workings/01-research-baseline.ps1>).

## Security and reporting entity

The legal issuer is **Cadence Design Systems, Inc.**, a Delaware corporation. CDNS represents its single class of publicly traded **common stock, $0.01 par value**, listed on the **Nasdaq Global Select Market**. The proxy states that Cadence has no dual-class structure. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), cover; [S4](https://www.sec.gov/Archives/edgar/data/813672/000119312526124264/d932644ddef14a.htm), Corporate Governance Highlights.)

Cadence reports one operating segment. Its three product categories—Core EDA, Semiconductor IP and System Design & Analysis—are revenue categories, not separately managed reportable segments, and management does not disclose their operating income. The CEO is the chief operating decision maker and assesses performance from consolidated results. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 17.)

## Current financial position

### Earnings and cash conversion

TTM revenue through September 2026 was **$6.132 billion [D]**, calculated as FY2025 revenue of $5.297 billion plus nine-month 2026 revenue of $4.692 billion less nine-month 2025 revenue of $3.857 billion. The same bridge produces operating income of **$1.774 billion [D]**, net income of **$1.381 billion [D]**, D&A of **$384.7 million [D]**, and operating cash flow of **$1.968 billion [D]**. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), pp. 2 and 6; [S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), pp. 59 and 62.)

The resulting TTM operating margin was **28.92% [D]**. Product-and-maintenance gross margin was approximately **88.46% [D]**, while services gross margin was **56.47% [D]**. These are portfolio averages, not software-only margins: product cost includes accelerated-verification hardware, customer support, acquired-technology amortization and third-party royalties. Hardware has a materially higher cost percentage than software and IP. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), MD&A “Cost of Revenue.”)

TTM working-capital investment was **$311.7 million [D]**. This is the inverse of the aggregate cash-flow-statement changes in receivables, inventory, prepayments and other assets, payables/accruals, deferred revenue and other long-term liabilities. The largest nine-month 2026 uses were inventory growth of $172.9 million and a $263.0 million reduction in payables/accruals, partly offset by $148.8 million of deferred-revenue inflow. It should not be extrapolated mechanically because hardware delivery timing and customer billing can reverse these movements. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), p. 6.)

### Earnings normalization

The following items should be explicit in the model rather than hidden in a generic non-GAAP margin:

- **Export settlement:** Cadence recorded a **$128.5 million [S]** operating charge in 2025 and paid the DOJ and BIS **$140.6 million [S]** of net penalties and forfeitures. The charge has rolled completely out of the current TTM bridge, but the audit and compliance obligations continue. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 15.)
- **Restructuring:** TTM restructuring expense was **$43.7 million [D]**. Cadence has recorded restructuring in every presented fiscal year, so treating all of it as permanently non-recurring would be aggressive. The September 2026 program was principally severance and had a $42.4 million liability remaining at quarter-end. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 9.)
- **Investment/divestiture gains:** The cash-flow reconciliation identifies **$135.6 million [D]** of net investment and divestiture gains in the TTM period. These are outside operating income and are unsuitable as a recurring operating-profit assumption. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), p. 6; [S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), p. 62.)
- **Acquisition amortization:** Acquired-intangible amortization increased sharply after Hexagon D&E. It is noncash in the current period but represents the consumption of acquired technology and customer relationships; it should not automatically be treated as costless where acquisitions are a recurring growth channel.
- **SBC:** TTM SBC was **$543.0 million [D]**, or **8.86% [D] of revenue**. It is recurring compensation and dilution, not an operating one-off.
- **Acquisition expenses:** Transaction expenses were $10.9 million in nine-month 2026 versus $23.0 million in the comparable period. Post-acquisition employee-retention amounts are expensed over service periods and are not fully isolated in the GAAP income statement. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 2.)

### Reinvestment and acquisitions

Cadence expenses most product R&D because technological feasibility is normally achieved shortly before release. Capitalized product and internal-use software costs were immaterial in 2023–2025; the 2026 amount is not separately disclosed. TTM expensed R&D was **$2.042 billion [D]**, equal to one-third of revenue. This is economically significant reinvestment even though it appears above operating income. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Note 2 “Software Development Costs”; [S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), income statement.)

The largest recent reinvestment was Hexagon D&E:

- Total consideration was **$3.124 billion [S]**, comprising approximately $2.2 billion cash and **3.2 million Cadence shares valued at $902.2 million**.
- Preliminary purchase accounting assigned **$2.170 billion to goodwill**, or 69% of purchase consideration, and **$1.248 billion to definite-lived intangibles**.
- Acquired intangibles included $723 million of technology and $507 million of customer agreements and relationships. Cadence assumed 90%–98% customer retention when valuing those relationships.
- Pro-forma nine-month 2026 revenue was $4.756 billion versus $4.692 billion reported, showing that only about $63.6 million of additional pre-close revenue was missing from the 2026 period. Nine-month 2025 pro-forma revenue exceeded reported revenue by $216.6 million. The filing does not disclose standalone operating profit or organic growth for the acquired business. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 2 and Note 13.)

Earlier major transactions included BETA CAE in 2024, with $1.231 billion total consideration including $501.8 million of stock, and smaller 2025 acquisitions including Arm Artisan foundation IP, Secure-IC and VLAB Works. The combined strategy is extending Cadence from chip design into structural, thermal, fluid and broader system simulation. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Note 6 “Business Combinations.”)

### Debt, liquidity and diluted shares

At September 30, 2026, Cadence had:

- **$1.452 billion [S] cash**.
- **$2.500 billion [S] senior-note principal**: $500 million at 4.20% due September 10, 2027; $1 billion at 4.30% due September 10, 2029; and $1 billion at 4.70% due September 10, 2034.
- **$150 million [S] drawn on its revolver**, due August 14, 2029, unless repaid or extended.
- **$1.198 billion [D] net debt**, using principal debt and cash and excluding lease liabilities.
- Compliance with all reported debt covenants. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), balance sheet and Note 5.)

The latest basic shares outstanding were **274.379 million [S]** at September 30. The best public diluted “today” proxy is the Q3 weighted-average diluted count of **275.278 million [S/J]**; a true November 24 spot diluted count is unavailable. TTM weighted-average diluted shares were approximately **274.5 million [D]**.

Cadence spent exactly **$1.000 billion [D]** on repurchases in the TTM period, but acquisition-share issuance and employee equity meant the September basic count remained above the 271.799 million outstanding at December 2025. The board added $2.5 billion to the authorization in October 2026. Repurchases therefore need to be evaluated against SBC and acquisition issuance rather than treated as gross capital return. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), cover, Note 8 and EPS statement; [S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), pp. 58–62.)

## How the business works

### Core EDA

Core EDA comprised **69% of nine-month 2026 revenue [S]** and 70% of FY2025 revenue. It includes:

- Virtuoso for custom, analog, RF, memory, mixed-signal and photonics design.
- Innovus digital implementation and sign-off.
- Xcelium simulation and Jasper formal verification.
- Palladium emulation and Protium FPGA prototyping.
- AI-assisted optimization and verification products.

Customers are chip companies, systems companies, hyperscalers and engineering teams in automotive, aerospace, consumer, data-center, industrial, medical and mobile markets. The tools optimize performance, power and area, verify functionality and check that a physical design meets foundry manufacturing rules. Cadence works with foundries to create process-design kits and sign-off flows. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Item 1 “Core EDA.”)

Revenue is principally two-to-three-year, time-based software licensing and maintenance. Volume is best understood as licensed capacity, product adoption and design activity rather than physical units. Up-front hardware delivery also matters: Palladium and Protium reduce very large verification workloads from impractical software runtimes to usable engineering cycles. Cadence does not disclose seats, average selling prices, renewal rates or price/volume decomposition.

Management reported Q3 2026 Core EDA growth of 20%, including 16 digital/sign-off full-flow wins, plus record hardware activity. These are company statements rather than audited category financial statements. ([S3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cdns10262026ex9901.htm), “Business Highlights.”)

### Semiconductor IP

Semiconductor IP was **15% of nine-month 2026 revenue [S]** and 14% of FY2025 revenue. Cadence licenses reusable blocks and subsystems such as PCIe, CXL, UALink, HBM and other memory interfaces, SerDes, USB, foundation IP, configurable Tensilica DSPs, embedded-security IP and verification IP. Customers incorporate these blocks into SoCs and chiplets. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Item 1 “Semiconductor IP.”)

Revenue comes from design-specific nonexclusive licenses, non-cancelable purchasing commitments and, for some IP, royalties tied to customers’ product shipments. Nine-month 2026 revenue from previously satisfied performance obligations—principally shipment royalties—was $86.2 million. Revenue drivers are design wins, the number and complexity of customer programs, interface-standard transitions, leading-node availability and eventual chip shipment volume. Cadence does not disclose royalty rates or revenue per design win. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 3.)

Management reported Q3 2026 IP growth of 24%, driven by interface, memory and foundation IP demand. ([S3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cdns10262026ex9901.htm), “Business Highlights.”)

### System Design & Analysis

SD&A was **16% of nine-month 2026 and FY2025 revenue [S]**. It includes PCB and packaging design, signal/power integrity, electromagnetic and thermal analysis, computational fluid dynamics, digital twins and structural/multibody simulation. Main products include Allegro, OrCAD, Sigrity, AWR, Fidelity, Celsius, Clarity, Integrity 3D-IC, Millennium, BETA CAE and the acquired Hexagon D&E tools. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Item 1 “System Design and Analysis”; [S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 2.)

Revenue comes from time-based and up-front software licenses, hardware-assisted simulation, cloud access, technical support and engineering services. The customer set is broader than traditional semiconductors, including aerospace and defense, automotive OEMs and suppliers, robotics, data centers and life sciences. Management reported Q3 2026 SD&A growth of 30%, but the increase includes Hexagon D&E and is not disclosed on an organic basis. ([S3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cdns10262026ex9901.htm), “Business Highlights.”)

### Revenue visibility

Software licenses generally last two to three years and may permit customers to remix products during the contract. Hardware is sold, leased or accessed remotely. Cloud arrangements can contain time- and usage-based terms. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Item 1 “Product Arrangements.”)

TTM recurring revenue was **78% [S]**, down from 80% for FY2025, while up-front revenue increased to 22%. Up-front revenue primarily comprises hardware, individual IP licenses and certain long-term SD&A licenses. At September 2026, remaining performance obligations were **$8.2 billion [S]**, including $0.9 billion of non-cancelable commitments whose final product selection remained open. Excluding those commitments, 58% was expected to be recognized within 12 months. Actual timing remains subject to installations, deliveries, contract changes and product selections. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 3 and MD&A “Revenue Mix.”)

## Customers, suppliers and unit economics

Customers are concentrated economically in semiconductor and electronic-systems design, but not by disclosed account: no customer contributed 10% or more of revenue or receivables in the latest periods. Large semiconductor and systems customers nevertheless possess meaningful bargaining power, often use tools from multiple suppliers and may develop internal tools or IP. The sales cycle can exceed six months because customers evaluate complex tools in their own design environments. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Item 1 “Marketing and Sales” and Risk Factors.)

Geographically, nine-month 2026 revenue was 41% United States, 15% China, 20% other Asia, 16% EMEA, 6% Japan and 2% other Americas. China revenue grew 35% in that period, making export-control exposure financially material. ([S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), MD&A “Revenue by Geography.”)

Software distribution is electronic, but verification hardware is outsourced. Cadence depends on single or limited suppliers for some components and on contract manufacturers for production, and it has previously experienced delivery delays. Cloud infrastructure is also substantially outsourced to third-party hosting providers. These are supplier risks rather than moat sources. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Item 1 “Hardware Manufacturing” and Risk Factors.)

Cadence does not disclose revenue, gross profit, acquisition cost, renewal rate or support cost per customer, seat, chip design or hardware system. The closest public unit economics are the 88.46% TTM product-and-maintenance gross margin, 56.47% service gross margin, two-to-three-year contract duration and $8.2 billion RPO. A model that assumes SaaS-style net retention or per-seat economics would therefore be unsupported.

## Industry and competitive position

SEMI’s Electronic Design Market Data series reported $5.566 billion, $5.466 billion, $5.748 billion and $5.711 billion of industry revenue from Q3 2025 through Q2 2026, respectively: **$22.491 billion [D]** over the latest four reported quarters. The Q2 2026 four-quarter moving average grew 11.2%. In that quarter, CAE grew 7.7%, IC physical design and verification 16.6%, semiconductor IP 20.4%, services 25.1%, while PCB/MCM declined 15.4%. ([S5a](https://www.semi.org/en/semi-press-release/esd-alliance-reports-electronic-system-design-industry-posts-5.6-billion-dollars-in-revenue-in-q3-2025), [S5b](https://www.semi.org/en/semi-press-release/esd-alliance-reports-electronic-system-design-industry-posts-5.5-billion-dollars-in-revenue-in-q4-2025), [S5c](https://www.semi.org/en/taxonomy/term/45726), [S5d](https://www.semi.org/en/semi-press-release/electronic-system-design-industry-posts-%245.7-billion-in-revenue-in-q2-2026-esd-alliance-reports).)

That $22.491 billion is useful industry context, not a precise Cadence TAM or market-share denominator. It ends three months before Cadence’s TTM period and does not align perfectly with Cadence’s newer structural analysis, digital-twin, molecular-modeling and hardware businesses. An exact market-share claim cannot be established from the available primary evidence.

Cadence identifies Synopsys/Ansys and Siemens EDA as broad competitors; Keysight, Schrödinger, CEVA, Renesas/Altium, Zuken and specialist firms compete in narrower categories. Chinese competitors include Huada Empyrean, Xpeedic, X-EPIC, Primarius, Univista and Giga Design Automation. Customers’ internal design teams are also competitors. Competition is based on tool accuracy, integration, technological pace, customer relationships, engineering talent, price and geopolitical access. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Item 1 “Competition.”)

Cadence’s position is that of one of the few broad silicon-to-systems platforms. That is a judgment from product breadth and named competitors, not proof of a particular market share. Synopsys’s acquisition of Ansys strengthens the competing integrated-platform proposition and is important counterevidence to any claim that Cadence’s breadth is unique.

## Management, governance and capital allocation

Anirudh Devgan has been CEO since December 2021 and president since 2017; before that, he led Cadence R&D and had prior EDA management experience. John Wall has been CFO since 2017 and has worked at Cadence since 1997. This gives the top team deep product and company-specific experience. ([S2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), “Executive Officers.”)

The board has an independent chair, Tina Seelig Krakauer, and ten of eleven directors were classified as independent. Executive compensation is heavily equity-based: the proxy says more than 80% of executive opportunity is tied to long-term equity. For the CEO, 50% of the annual long-term incentive moved to PSUs, with half of those tied to one-year operating-income growth and half to relative TSR over one-, two- and three-year periods. The five-year LTP award can reach maximum only after more than 200% company-valuation growth and passing a relative-TSR gate. ([S4](https://www.sec.gov/Archives/edgar/data/813672/000119312526124264/d932644ddef14a.htm), pp. 1–6 and 53–72.)

CEO 2025 reported compensation was **$56.684 million [S]**, mostly stock awards and including a five-year LTP grant. Management’s annualized alternative was $36.505 million. The structure aligns management with equity value, but the high SBC burden and explicit share-price hurdles also create incentives to emphasize growth, acquisitions and repurchases. The CEO ownership guideline is only three times base salary and permits unvested equity to count, so it is weaker than direct long-term share ownership. ([S4](https://www.sec.gov/Archives/edgar/data/813672/000119312526124264/d932644ddef14a.htm), pp. 71, 75 and 95–96.)

Capital allocation combines heavy internal R&D, acquisitions and repurchases. Given $2.322 billion of TTM acquisition cash spending, $543 million of SBC and $1.000 billion of repurchases, acquisition returns and per-share dilution control are more consequential than the gross buyback authorization.

## Legal and regulatory position

The most material specific legal matter has been resolved financially but remains operationally relevant. In July 2025, Cadence pleaded guilty to conspiracy to commit export-control violations and settled with BIS concerning sales and transfers between 2015 and 2021. BIS’s order describes 56 violations involving EDA hardware, software and semiconductor-design technology supplied to an Entity List party through an alias. Cadence remains subject to audit, compliance and other obligations. ([S8](https://www.bis.gov/media/documents/cadence-design-systems-final-order-7.28.2025.pdf), pp. 2–18; [S1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 15.)

The September 2025 BIS “Affiliates Rule,” which would automatically extend Entity List restrictions to entities at least 50% owned by listed parties, is currently stayed through **January 10, 2027** after a November 9, 2026 extension. What follows that date is unresolved at the valuation date. ([S6](https://www.govinfo.gov/content/pkg/FR-2026-11-09/html/2026-22793.htm), Federal Register pp. 70789–70790.)

A separate November 19, 2026 rule imposed licensing and customer-diligence requirements around remote access to large amounts of advanced computing power for entities tied to Macau or Country Group D:5 destinations. This primarily regulates computing hardware and data-center access rather than ordinary EDA licensing, but it can affect Cadence’s cloud, hardware and customer ecosystem indirectly. ([S7](https://www.govinfo.gov/content/pkg/FR-2026-11-19/html/2026-23529.htm), Federal Register pp. 74970 onward, §§742.6, 744.23 and 744.24.)

The Q3 10-Q identifies no other specific material pending proceeding beyond ordinary-course disputes and regulatory inquiries. That does not establish that no claims exist; it means no additional matter was separately disclosed as material.

## Source register

All sources were retrieved November 24, 2026.

- **S1:** U.S. SEC, Cadence Design Systems, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), filed October 28, 2026. Locations: cover; pp. 1–6 financial statements; Notes 2–5, 8–9, 13, 15 and 17; MD&A pp. 25–37.
- **S2:** U.S. SEC, Cadence Design Systems, Inc., [Form 10-K for the year ended December 31, 2025](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), filed February 2026. Locations: cover; Item 1 pp. 1–9; Item 1A pp. 11–30; MD&A pp. 38–47; financial statements pp. 58–62; Notes 2–6, 13 and 21.
- **S3:** U.S. SEC, Cadence Design Systems, Inc., [Q3 2026 earnings release, Exhibit 99.01 to Form 8-K](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cdns10262026ex9901.htm), filed October 26, 2026. Locations: financial results, business highlights and financial schedules.
- **S4:** U.S. SEC, Cadence Design Systems, Inc., [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/813672/000119312526124264/d932644ddef14a.htm), filed March 25, 2026. Locations: Corporate Governance; Compensation Discussion and Analysis pp. 53–72; compensation tables pp. 75–84; Pay Ratio pp. 95–96.
- **S5a–d:** SEMI/ESD Alliance, Electronic Design Market Data releases for [Q3 2025](https://www.semi.org/en/semi-press-release/esd-alliance-reports-electronic-system-design-industry-posts-5.6-billion-dollars-in-revenue-in-q3-2025), [Q4 2025](https://www.semi.org/en/semi-press-release/esd-alliance-reports-electronic-system-design-industry-posts-5.5-billion-dollars-in-revenue-in-q4-2025), [Q1 2026](https://www.semi.org/en/taxonomy/term/45726) and [Q2 2026](https://www.semi.org/en/semi-press-release/electronic-system-design-industry-posts-%245.7-billion-in-revenue-in-q2-2026-esd-alliance-reports). Locations: total revenue and product/application category sections.
- **S6:** U.S. Department of Commerce/BIS, [Extension of the Suspension of Expansion of End-User Controls for Affiliates of Certain Listed Entities](https://www.govinfo.gov/content/pkg/FR-2026-11-09/html/2026-22793.htm), Federal Register, November 9, 2026, pp. 70789–70790.
- **S7:** U.S. Department of Commerce/BIS, [Addressing Remote Access to Advanced Semiconductors](https://www.govinfo.gov/content/pkg/FR-2026-11-19/html/2026-23529.htm), Federal Register, November 19, 2026, pp. 74970 onward.
- **S8:** U.S. Department of Commerce/BIS, [Cadence Design Systems Final Order](https://www.bis.gov/media/documents/cadence-design-systems-final-order-7.28.2025.pdf), July 28, 2025, especially pp. 2–18.

## Required findings tables

### Baseline

USD millions except per-share or share figures. TTM is the twelve months ended September 30, 2026.

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | 6,132.096 **D** | 5,296.759 **S** | 4,641.264 **S** | 4,089.986 **S** |
| Operating income | 1,773.695 **D** | 1,492.042 **S** | 1,350.763 **S** | 1,251.225 **S** |
| Operating margin | 28.92% **D** | 28.17% **D** | 29.10% **D** | 30.59% **D** |
| Net income | 1,380.619 **D** | 1,108.888 **S** | 1,055.484 **S** | 1,041.144 **S** |
| Depreciation and amortization | 384.718 **D** | 227.828 **S** | 196.935 **S** | 145.292 **S** |
| Capex | 204.295 **D** | 141.871 **S** | 142.542 **S** | 102.337 **S** |
| Working-capital investment; positive = cash use | 311.745 **D** | 73.251 **D** | 208.975 **D** | 98.778 **D** |
| Stock-based compensation | 543.000 **D** | 455.175 **S** | 391.219 **S** | 325.611 **S** |
| Expensed R&D | 2,041.833 **D** | 1,768.772 **S** | 1,549.093 **S** | 1,441.796 **S** |
| Operating cash flow | 1,967.931 **D** | 1,728.781 **S** | 1,260.551 **S** | 1,349.176 **S** |
| Operating cash flow less capex, before acquisitions | 1,763.636 **D** | 1,586.910 **D** | 1,118.009 **D** | 1,246.839 **D** |
| Cash paid for acquisitions, net of cash acquired | 2,322.272 **D** | 429.538 **S** | 737.574 **S** | 198.351 **S** |
| Direct purchases of intangible assets | 6.975 **D** | — **S** | — **S** | 0.166 **S** |
| Capitalized product/internal-use software | Not separately disclosed **S** | Not material **S** | Not material **S** | Not material **S** |
| Restructuring expense | 43.664 **D** | 29.194 **S** | 23.765 **S** | 11.013 **S** |
| Diluted weighted-average shares | ≈274.5 **D** | 273.312 **S** | 273.833 **S** | 272.748 **S** |
| Latest diluted-share modeling proxy | 275.278 at Q3 2026 **S/J** | — | — | — |

### Segments

Product-category revenue is approximate because Cadence discloses rounded percentages. The three categories are not reportable segments.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Cadence consolidated; one reportable segment | Computational software, verification hardware, IP, cloud and engineering services | $5,296.759m **S** | $4,641.264m **S** | $1,492.042m **S** |
| Core EDA product category | Custom/digital IC implementation, simulation, formal verification, emulation and prototyping; mainly time-based licenses and maintenance, plus hardware sales/leases/cloud | ≈$3,707.731m **D** | ≈$3,295.297m **D** | Not disclosed |
| Semiconductor IP product category | Interface, memory, foundation, DSP, security and verification IP; design licenses, commitments and some shipment royalties | ≈$741.546m **D** | ≈$603.364m **D** | Not disclosed |
| System Design & Analysis product category | PCB/package, electromagnetic, thermal, fluid, structural and digital-twin software/hardware/services | ≈$847.481m **D** | ≈$742.602m **D** | Not disclosed |
| Unallocated/corporate costs | Management does not allocate operating expenses or profit among product categories; consolidated operating costs include R&D, sales, G&A, amortization, legal and restructuring | — | — | Not disclosed separately; included in consolidated result |

### Moats

All moat classifications are **judgments** based on the cited present evidence, not forecasts.

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Embedded design workflows and switching risk | Core EDA / whole company | Customer captivity | Supports renewals, cross-selling and some pricing resilience | Customer scripts, trained engineers, multi-year projects, foundry-qualified flows and the cost of revalidating designs; 78% recurring revenue and $8.2bn RPO support but do not prove retention | Portable workflows, open-source or AI automation materially reduce retraining and revalidation; a competing full flow delivers equal sign-off confidence. Counterevidence: customers use multiple vendors and large accounts have bargaining power | Structural |
| Foundry, process-design-kit and IP ecosystem relationships | Core EDA and IP | Strategic position | Keeps tools usable at advanced nodes and improves distribution into customer flows | Repeated co-development and qualification with major foundries and IP suppliers; manufacturing sign-off requires process-specific accuracy | Loss of access to leading process data, foundry insourcing, or competitors achieving earlier/better qualification. Counterevidence: relationships are not exclusive | Structural |
| Accumulated algorithms, code and engineering know-how | Whole company | Scarce resources and know-how | Supports accuracy, capacity, product pace and integration across complex flows | Decades of accumulated software and domain knowledge, 13,800 employees with a substantial engineering majority, and $2.042bn TTM R&D | Talent loss, a discontinuous architecture or AI/open-source tools that commoditize core algorithms. Counterevidence: spending and headcount are inputs, and major rivals possess comparable talent | Structural |
| R&D and support scale | Whole company | Cost and scale | Spreads very high fixed development and global-support costs across a $6.1bn revenue base | A new entrant must support many process nodes, verification methods, operating environments and global customers before reaching efficient scale | Cloud/AI sharply lowers development and support costs or customer consolidation transfers most economics to buyers. Counterevidence: Synopsys and Siemens also have large scale | Structural |
| Semiconductor-IP design-ins | Semiconductor IP | Customer captivity | Produces license revenue, potential royalties and follow-on standard/node opportunities | Replacing qualified IP can require redesign, re-verification and foundry requalification | Each chip generation ends, standards change, or a customer internalizes/replaces the block. The portfolio can renew, but each individual design-in is finite | Time-boxed |
| Silicon-to-systems portfolio breadth | Whole company, especially SD&A | Strategic position | Enables bundling and cross-domain flows from chip through package, board and physics simulation | Integrated tools, common customer relationships and acquired structural/CFD assets are difficult to assemble quickly | Integration fails, customers retain best-of-breed tools, or Synopsys/Ansys or Siemens provides a better integrated platform. Large Hexagon goodwill and absent standalone margins are counterevidence | Outcome-dependent |
| Patents, copyright, trade secrets and restrictive agreements | Whole company | Legal and regulatory position | Raises the cost of direct copying and protects parts of the code/IP portfolio | Enforceable IP rights, confidentiality controls and contracts | Patent expiry, leakage, weak enforcement or lawful reimplementation; many products also depend on third-party IP | Time-boxed |
| No regulatory franchise | Whole company | Other: absence of moat | None; regulation primarily constrains access rather than excluding competitors for Cadence’s benefit | No evidence of an exclusive license or protected regulatory position | Not applicable; export and AI rules are operating risks, not a present moat | Outcome-dependent |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How much of 2026 growth is organic rather than Hexagon D&E and other acquisitions? | Hexagon closed February 23, 2026; pro-forma nine-month data are available, but category growth and margins are not split between acquired and organic operations | FY2026 10-K disclosure of acquisition contribution, organic category growth and standalone/acquired margins |
| What are renewal, retention, seat and price/volume economics? | 78% recurring revenue, two-to-three-year licenses and $8.2bn RPO demonstrate visibility; no customer exceeds 10% of revenue | Renewal rates, gross/net retention, licensed-capacity or seat counts, cohort data and disclosed price/volume bridges |
| Does Hexagon D&E earn an adequate return on $3.124bn of consideration? | 69% of consideration was assigned to goodwill; acquired-customer valuation assumed 90%–98% retention; standalone profit and synergies are undisclosed | Retained-customer revenue, organic growth, operating margin, cash conversion, realized synergies and future impairment testing |
| How durable is Cadence’s advantage against Synopsys/Ansys, Siemens and emerging Chinese tools? | Product breadth, foundry relationships and new full-flow wins support the position; customers use multi-vendor environments and exact market share is unavailable | Independent category share, competitive win/loss data, renewal displacement rates and foundry qualification by node |
| What happens to China access after January 10, 2027? | China was 15% of nine-month revenue; the Affiliates Rule is stayed only through January 10, 2027; Cadence remains under settlement compliance obligations | Final BIS rule, Cadence license outcomes, restricted-customer exposure and geographic bookings/revenue after implementation |
| Are buybacks creating per-share value after SBC and acquisition issuance? | TTM repurchases were $1.0bn, while SBC was $543m and Hexagon issued 3.2m shares; basic shares increased from year-end 2025 | Quarter-end fully diluted share count, grant/vesting schedule, average repurchase price and acquisition returns measured per share |