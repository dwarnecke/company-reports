# Vertiv Holdings Co — Research

Amounts are USD millions unless stated otherwise. `[S]` denotes a sourced fact, `[D]` a reproduced derivation, and `[J]` a judgment. Negative working-capital investment means a cash release. All cited online material was retrieved November 10, 2026, between 2:50 p.m. and 3:36 p.m. CST.

The calculations, including a decimal-arithmetic test, are reproducible in [01-research-calculations.ps1](/C:/Users/Dylan/projects/company-reports/VRT/VRT-20261110T211347Z-4e38/workings/01-research-calculations.ps1).

## Principal evidence

- `F22` — Vertiv Holdings Co, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1674101/000162828023005248/vrt-20221231.htm), especially MD&A and statements pp. 39–42 and 59–62; acquisitions and restructuring Notes 4–5, pp. 71–76; debt and other items Note 10, p. 89.
- `F25` — Vertiv Holdings Co, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), Business pp. 5–10; Risks pp. 11–27; MD&A pp. 38–40; financial statements pp. 60–63; revenue Note 1 pp. 65–66; acquisitions Note 2 pp. 68–69; restructuring Note 4 pp. 72–73; debt Note 6 pp. 76–77; equity Note 12 pp. 88–89; controls pp. 46–47; auditor reports pp. 57–59.
- `Q326` — Vertiv Holdings Co, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), cover and statements pp. 2–5; acquisitions Note 3 pp. 9–10; revenue Note 4 pp. 11–12; debt Note 6 pp. 13–14; fair value Note 9 pp. 18–19; equity Note 12 p. 23; MD&A pp. 30–35; legal proceedings p. 37; repurchases p. 38.
- `P26` — Vertiv Holdings Co, [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1674101/000119312526174898/d18663ddef14a.htm), directors pp. 13–16; executives p. 24; incentive design pp. 32–33; related parties p. 56; non-GAAP and tax reconciliations pp. 59–61.
- `E26` — Vertiv Holdings Co, [“Vertiv Reports Strong Third Quarter 2026…”](https://investors.vertiv.com/news/news-details/2026/Vertiv-Reports-Strong-Third-Quarter-2026-with-Net-Sales-Growth-of-61-Organic-Orders-Growth-over-100-and-Diluted-EPS-Growth-of-91-Adjusted-Diluted-EPS-Growth-of-78-Raises-Full-Year-2026-Guidance-Across-All-Key-Metrics/), October 28, 2026, “Updated Full Year and Fourth Quarter 2026 Guidance,” “Adjusted FCF and Liquidity,” and EPS reconciliation tables.
- `I26` — Vertiv Holdings Co, [2026 Investor Conference presentation](https://s205.q4cdn.com/554782763/files/doc_presentations/2026/05/19/Vertiv-2026-Investor-Conference_May-19-2026.pdf), slides 10, 19 and 50. This is company-supplied and unaudited.
- Ownership: BlackRock, [Schedule 13G/A](https://www.sec.gov/Archives/edgar/data/1674101/000201238326003859/primary_doc.xml), cover and Items 2, 6–7, position dated September 30, 2026; Vanguard Capital Management, [Schedule 13G](https://www.sec.gov/Archives/edgar/data/1674101/000210011926001190/primary_doc.xml), cover, position dated March 31, 2026.

## Valuation date and security

The valuation date is **November 10, 2026**, obtained from PowerShell at 3:36:12 p.m. CST. `[S]`

The security is **Vertiv Holdings Co Class A common stock, $0.0001 par value, listed on the New York Stock Exchange under VRT**. The latest filing’s cover page reports 385,060,421 shares outstanding on October 26, 2026. Vertiv has one outstanding common voting class; 5 million preferred shares are authorized but none were outstanding. `[S: Q326, cover and balance-sheet/equity disclosures]`

## Baseline financial inputs

### Trailing twelve months and owner-cash bridge

The final Baseline table shows every TTM input as fiscal 2025 plus nine months 2026 less nine months 2025. All lines reperform exactly. `[D from F25 and Q326, statements pp. 2–5 and 60–63]`

The raw, not-yet-normalized owner-cash bridge is:

| Bridge | Amount | Classification |
|---|---:|---|
| Reported net income attributable to common | 2,098.0 | `[D]` |
| Plus D&A | 419.7 | `[D]` |
| Less PP&E and capitalized-software capex | (525.3) | `[D]` |
| Less working-capital investment | +1,046.5 | `[D]`; a negative investment/cash release |
| Plus net borrowing | 6.8 | `[D]` |
| Mechanical cash before other identified reinvestment | **3,045.7** | `[D]` |
| Less cash acquisitions, before post-quarter UIG/KES | (1,267.2) | `[D]` |
| Less investments in affiliates | (29.0) | `[D]` |
| Cash after identified reinvestment | **1,749.5** | `[D]` |

This is not normalized owner cash. In particular:

- The $1,046.5 working-capital release includes substantial customer advances and should not be annualized. In nine months 2026, deferred revenue contributed $2,312.9 of cash, while receivables and inventory absorbed $1,276.1 and $1,814.9 respectively. `[S: Q326, cash-flow statement p. 5 and revenue Note 4 pp. 11–12]`
- SBC is already expensed in net income and is not added back.
- The bridge does not normalize the non-recurring items below.
- It excludes the October 2026 UIG and KES purchase payments because they occurred after the balance-sheet date; UIG is reflected separately in excess assets.

### Five-year operating history

Capex includes capitalized software. Working-capital investment is the cash impact of receivables, inventory, other current operating assets, accounts payable, deferred revenue, accrued expenses and taxes.

| Fiscal year | Revenue `[S]` | Gross margin `[D]` | Operating margin `[D]` | Net margin `[D]` | D&A/revenue `[D]` | Capex/revenue `[D]` | WC investment/revenue `[D]` | SBC/revenue `[D]` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 4,998.1 | 30.47% | 5.20% | 2.39% | 4.54% | 1.69% | 2.66% | 0.46% |
| 2022 | 5,691.5 | 28.39% | 3.93% | 1.35% | 5.31% | 1.95% | 7.89% | 0.43% |
| 2023 | 6,863.2 | 34.98% | 12.71% | 6.71% | 3.95% | 1.96% | (0.97)% | 0.36% |
| 2024 | 8,011.8 | 36.62% | 17.07% | 6.19% | 3.46% | 2.30% | (1.42)% | 0.43% |
| 2025 | 10,229.9 | 36.32% | 17.89% | 13.03% | 3.02% | 2.21% | (3.32)% | 0.45% |

Sources: `F22`, statements and MD&A pp. 39–42 and 59–62, for 2021–22; `F25`, MD&A and statements pp. 38–40 and 60–63, for 2023–25. Ratios are derived from those reported figures.

The history shows real margin improvement, but it also spans a sharp industry demand acceleration, acquisitions and increasingly favorable advance payments. It therefore establishes achieved economics, not their permanence. `[J]`

### Segment history

Vertiv’s reportable segments are regional rather than separate product businesses. Segment profit excludes central/corporate costs, foreign-exchange effects and acquired-intangible amortization, so it should not be compared directly with consolidated operating margin. `[S: F25, segment note; Q326, segment note]`

| Period | Americas sales / margin | Asia-Pacific sales / margin | EMEA sales / margin |
|---|---:|---:|---:|
| 2021 | 2,187.4 / 20.17% | 1,609.0 / 15.75% | 1,201.7 / 18.11% |
| 2022 | 2,728.6 / 15.62% | 1,601.3 / 17.14% | 1,361.6 / 17.23% |
| 2023 | 3,844.5 / 19.83% | 1,527.8 / 9.65% | 1,490.9 / 19.97% |
| 2024 | 4,500.6 / 24.39% | 1,717.8 / 10.20% | 1,793.4 / 24.50% |
| 2025 | 6,386.3 / 26.84% | 2,019.2 / 11.00% | 1,824.4 / 20.69% |
| 9M 2026 | 6,874.0 / 28.21% | 2,012.9 / 14.68% | 1,349.7 / 24.45% |

Margins are derived as segment profit divided by segment sales. `[D: F22, F25 and Q326 segment tables]`

### Current company guidance

Vertiv’s October 28 guidance is forward-looking and largely non-GAAP; it is recorded as a company baseline, not adopted as an outcome assumption. `[S: E26, guidance tables]`

| Period | Sales | Organic growth | Adjusted operating profit / margin | Adjusted diluted EPS | Adjusted FCF |
|---|---:|---:|---:|---:|---:|
| FY 2026 | 14,450–14,850 | 37%–39% | 3,475–3,555 / 23.5%–24.5% | $7.10–$7.20 | 2,600–2,800 |
| Q4 2026 | 4,313–4,513 | 49%–51% | 1,118–1,158 / 25.3%–26.3% | $2.22–$2.28 | Not separately given |

Management also guided to capital expenditure of approximately 4% of revenue. `[S: E26, “Adjusted FCF and Liquidity”]`

### Non-recurring and normalization items

These items are listed for later normalization; no adjustment has been applied here.

| Period | Item, amount and financial-statement location |
|---|---|
| 2021 | Restructuring expense **1.4**, restructuring line; asset impairment **8.7**, EMEA heavy-industrial UPS disposal; debt-extinguishment loss **0.4**; tax-receivable-agreement gain **59.2**; warrant fair-value loss **61.9**; litigation-settlement expense **18.7** in SG&A. `[S: F22, statements/MD&A pp. 39–42 and Notes 4–5, 10]` |
| 2022 | Restructuring expense **0.7**; warrant fair-value gain **90.9**; contingent-consideration fair-value gain **3.7**; PP&E-sale gain **3.7** reflected in the cash-flow reconciliation. M&A expense was said to have fallen $39.4 from 2021, but its absolute 2022 amount was not separately disclosed. `[S: F22, same locators]` |
| 2023 | Restructuring **28.6**; debt-extinguishment loss **0.5**; warrant fair-value loss **157.9**; non-recurring valuation-allowance tax benefit **115.0**. Business-sale cash proceeds were **11.9**, but the income-statement gain cannot be isolated from the disclosed net other-operating-income line. `[S: F25, MD&A and statements; P26 pp. 59–61]` |
| 2024 | Restructuring line **5.3**, comprising **11.8** current restructuring expense offset by a **6.5** non-current reserve revision; debt-extinguishment loss **2.4**; warrant fair-value loss **449.2**; identified tax benefit **27.1**. All public warrants were subsequently exercised and are no longer outstanding. `[S: F25, Notes 4 and 12; P26 pp. 59–61]` |
| 2025 | Restructuring **54.5**; debt-extinguishment loss **1.7**; term-loan-amendment gain of **6.2** within interest expense; PurgeRite acquisition cost **5.2** in SG&A; contingent-consideration remeasurement loss **4.9** in other operating expense; identified tax benefit **39.5**. `[S: F25, MD&A and Notes 2, 4 and 6; P26 pp. 59–61]` |
| 9M 2026 | Restructuring credit **(8.6)**; debt-extinguishment loss **6.2**; contingent-consideration remeasurement expense **96.1**, including **95.5** for PurgeRite; acquisition costs **6.9**; term-loan/swap settlement gain **22.9** in interest expense and related tax benefit **25.6**, for a net **42.3** benefit to GAAP net income; unrealized upward adjustment to nonmarketable securities **18.1**, within net other non-operating income of **16.9**. `[S: Q326 pp. 30–31 and Notes 3, 9; E26 EPS reconciliation]` |
| TTM | Restructuring **12.2**; debt-extinguishment loss **6.2**; contingent-consideration remeasurement expense **101.0**; acquisition expense **12.1**; current term-loan/swap item **22.9**; nonmarketable-security remeasurement **18.1**. Each is derived as FY25 + 9M26 − 9M25 where the corresponding comparative amount exists. `[D]` |

Acquired-intangible amortization was **275.9 TTM**. It is separately identifiable, but because Vertiv repeatedly acquires businesses it is not classified here as economically non-recurring. `[D: F25 and Q326]`

## Balance sheet, excess assets and share count

### Debt and liquidity

At September 30, 2026, principal debt was **2,955.2**, with a **2,928.5** carrying amount after **26.7** of discounts and issuance costs. `[S: Q326, Note 6 pp. 13–14]`

| Instrument | Principal | Maturity / terms |
|---|---:|---|
| Senior secured notes | 850.0 | 2028; 4.125% |
| Senior notes | 600.0 | 2036; 4.85% |
| Senior notes | 500.0 | 2046; 5.65% |
| Senior notes | 500.0 | 2056; 5.80% |
| Senior notes | 500.0 | 2066; 5.95% |
| Other notes | 5.2 | 2026–2030 |
| **Total principal** | **2,955.2** | |

The $2.5 billion revolver matures March 2031, had no drawings and had **2,484** of availability after $16 of letters of credit. `[S: Q326, Note 6 and MD&A pp. 34–35]`

Acquisition-related obligations are economically separate from funded debt: the balance sheet included **239.6** of current PurgeRite contingent consideration and **29.1** of other long-term acquisition obligations. The subsequent UIG transaction adds up to **1,150** of future cash earnout consideration, which was not a September 30 balance-sheet liability. `[S: Q326, Notes 3 and 9]`

### Excess assets

- September 30 unrestricted cash plus short-term investments: **3,711.7**. The investments were primarily Treasury bills and bank deposits. `[S: Q326, balance sheet, Note 9 and MD&A]`
- Restricted cash of **70.3** is excluded. `[S]`
- UIG closed after quarter-end for **1,450** upfront cash plus up to **1,150** of future cash consideration. `[S: Q326, Note 3, subsequent events]`
- King Environmental Services also closed October 26, but its consideration was undisclosed and described as not material. Therefore exact valuation-date cash cannot be established. `[S: Vertiv, “Vertiv Completes Acquisition of King Environmental Services Ltd.,” October 26, 2026](https://investors.vertiv.com/news/news-details/2026/Vertiv-Completes-Acquisition-of-King-Environmental-Services-Ltd--Expanding-Global-Fluid-Management-Services/), transaction-terms paragraph]`

A **$750 minimum operating cash balance** is used as a labeled judgment. It equals 5.7% of TTM revenue, exceeds two weeks of TTM sales of approximately $504.5, and is close to Vertiv’s $780.4 year-end 2023 cash balance despite the company now being larger. Revolver availability provides additional liquidity. `[J/D]`

Accordingly:

`3,711.7 − 1,450.0 UIG upfront − 750.0 operating cash = 1,511.7`

The **$1,511.7 excess-asset figure is an upper bound before the undisclosed KES payment**, not an exact valuation-date balance. It excludes restricted cash and any amount needed for the UIG earnout. `[D/J]`

### Diluted shares

The best-supported valuation-date count is:

`385,060,421 cover-page shares + 7,686,353 Q3 dilutive equity awards = 392,746,774 shares`

or **392.747 million diluted shares**. `[D: Q326, cover and Note 12 p. 23]`

This is close to Q3’s weighted-average diluted count of 392.682 million. Approximately 0.8 million anti-dilutive awards remain excluded. The count is a judgment because the filing does not publish a treasury-stock-method diluted count specifically for October 26. `[S/J]`

## Company investigation

### Business model and owner-cash drivers

Vertiv designs, manufactures, installs and services the physical infrastructure needed to power, cool, connect and monitor data centers, communications networks and selected commercial and industrial sites. Its products include UPS systems, switchgear, busbar, AC and DC power systems, thermal and liquid cooling, racks, power-distribution units, energy storage, modular systems and monitoring software. `[S: F25, Business pp. 5–9]`

Management’s unaudited portfolio description attributes approximately 35% of the portfolio to power, 30% to thermal, 20% to services and spares, 8% to infrastructure solutions and 7% to IT systems. It describes end-market exposure as approximately 85% data centers, 5% communications and 10% commercial/industrial. `[S: I26, slides 10, 19 and 50]`

Revenue economics:

- Standard products are usually recognized at shipment or delivery.
- Customized assets are recognized over time when the customer controls work in progress, using cost-to-cost progress.
- Field service is recognized as performed; stand-ready service is generally recognized straight-line.
- Software licences are generally point-in-time, while monitoring/service elements are recognized over time.
- Most contracts are short term; cancellation ordinarily requires breach, although backlog can include rescheduling or cancellation provisions with penalties.
- Standard warranties are assurance obligations; separately priced extended warranties are recognized over their coverage term. `[S: F25, revenue policy and Note 1 pp. 65–66]`

2025 offering revenue was **8,207.0 products and systems** and **2,022.9 services and spares** under Vertiv’s offering disclosure. The income-statement classification was **8,390.6 product** and **1,839.3 service**; the definitions are not identical. `[S: F25, revenue note and statements]`

Backlog was approximately **$15.0 billion** at December 31, 2025 versus $7.2 billion a year earlier, and management expected the majority to convert within 12–18 months. The contracts can include cancellation/rescheduling rights and performance obligations, so backlog is neither cash nor guaranteed revenue. `[S: F25, Business “Backlog” pp. 6–7 and Risk Factors pp. 15–16]`

The principal owner-cash drivers are therefore:

1. Data-center physical-infrastructure order volume and backlog conversion.
2. Power density and cooling architecture, which influence content per rack or project.
3. Price and mix versus copper, aluminum, steel, electronic components, freight, labor and tariffs.
4. Factory, engineering, testing and field-service capacity.
5. Product versus service mix.
6. Customer advances, receivable collection, inventory staging and cancellation/refund exposure.
7. Acquisition purchase prices, integration costs and earnouts.
8. Interest, tax and required capex.

### Industry structure and competitors

Vertiv names Schneider Electric, Eaton, Legrand and Huawei as broad global competitors, with Delta, Stulz, Johnson Controls, Socomec and other specialists competing in individual categories. Competition centers on reliability, technical performance, price, delivery, service capability and relationships. `[S: F25, Business “Competition” p. 8 and Risk Factors pp. 17–18]`

Vertiv’s presentation claims leading positions in thermal management and large three-phase UPS, referencing Dell’Oro and Omdia research. Neither the audited filings nor the presentation provides numerical market shares or the underlying studies. Reliable competitor shares therefore cannot be established from accessible primary evidence. `[S limitation: I26; F25]`

Public peer economics demonstrate both attractive industry margins and formidable incumbents:

- Schneider Electric’s 2025 Energy Management business reported **€33.130 billion** of sales and **€7.235 billion** of adjusted EBITA, a **21.8%** margin. `[S: Schneider Electric, “Full-Year 2025 Results,” appendix p. 18](https://www.se.com/ww/en/assets/564/document/528237/release-fy-results-2025.pdf)`
- Eaton’s 2025 Electrical Americas segment reported **$13.276 billion** of sales and **$3.972 billion** of operating profit, a **29.9%** margin. `[S: Eaton, 2025 Annual Report, “Business Segment Results,” pp. 84 and 92](https://www.eaton.com/content/dam/eaton/company/investor-relations/annual-report/eaton-2025-annual-report.pdf)`
- Vertiv’s TTM reported operating margin is **20.14%**. `[D]`

These are imperfect comparisons because Schneider and Eaton include different products and use different segment/allocation definitions. They nevertheless show that Vertiv does not face weak or capital-starved incumbents. `[J]`

Entry requires reliable manufacturing, test capacity, qualifications, engineering support, performance guarantees, field service and a reputation in failure-sensitive facilities. Those factors impede new entrants, but Schneider, Eaton, Huawei and Legrand already possess many of them. Multi-vendor sourcing and open technical standards limit lock-in on new projects. `[S/J: F25, competition and technology risks]`

Substitution risk comes less from data centers disappearing than from architecture changing: higher-voltage DC distribution, direct-to-chip liquid cooling, customer-designed systems and commoditized components can shift value among vendors or strand existing product designs. `[S: F25, technology/change risks]`

### Customers and suppliers

Vertiv does not name or quantify a major customer concentration in its latest filings. That is a disclosure limitation and is not treated as proof that concentration is immaterial. Large hyperscalers, neoclouds, colocation operators and telecom customers can demand multi-year pricing, service levels, delivery commitments and performance penalties. `[S: F25, customer and backlog risk factors pp. 15–16]`

The balance sheet shows substantial customer financing:

- Current deferred revenue: **4,120.5**
- Non-current deferred revenue: **125.2**
- Deferred revenue recognized in 9M26: **1,896.4**
- 9M26 cash contribution from additional deferred revenue: **2,312.9** `[S: Q326, balance sheet, Note 4 and cash-flow statement]`

This supports liquidity and production funding, but raises refund, cancellation and conversion questions and is not a permanent free source of cash. `[J]`

Vertiv uses a broad supplier base but acknowledges single-source dependencies arising from technology, availability, price or qualification. It sometimes makes non-cancellable commitments or strategic purchases and faces customer penalties if suppliers delay delivery. Copper, aluminum and steel hedges confirm economically meaningful raw-material exposure. `[S: F25, supplier risk p. 18; Q326, Note 9]`

Vertiv does not disclose enough supplier purchase data to quantify concentration or bargaining-power changes. `[S limitation]`

### Unit economics and return on capital

TTM financial-statement gross margins are:

- Product: `(10,780.1 − 6,774.1) / 10,780.1 = 37.16%`
- Service: `(2,336.5 − 1,343.1) / 2,336.5 = 42.52%` `[D: F25 and Q326]`

Service’s 5.36 percentage-point premium supports the economic value of lifecycle service, although the classification differs from management’s broader “service and spares” offering category. `[D/J]`

A reproducible 2025 GAAP ROIC cross-check is:

- 2024 net financial capital: debt 2,928.2 + equity 2,434.3 − cash 1,227.6 = **4,134.9**
- 2025 net financial capital: debt 2,913.0 + equity 3,941.3 − cash/investments 1,827.9 = **5,026.4**
- Average capital: **4,580.7**
- Effective tax rate: `409.1 / 1,741.9 = 23.49%`
- NOPAT: `1,829.7 × (1 − 23.49%) = 1,400.0`
- GAAP ROIC: `1,400.0 / 4,580.7 = 30.56%` `[D: F25]`

This measure is useful but not clean economic unit return: acquired capital entered at different times, customer advances reduce operating capital needs, and goodwill-heavy acquisitions obscure returns on internally invested tangible capital. `[J]`

Vertiv does not disclose customer-level contribution margin, installed-base counts, service attach/renewal/churn, project win rates, rack-level content, liquid-cooling revenue or price/volume decomposition. Consequently, customer LTV, renewal economics and price premium cannot be established. `[S limitation]`

### Management and capital allocation

Giordano Albertazzi has been CEO since January 2023 after leading operations and the Americas and EMEA regions. Craig Chamberlin became CFO in November 2025 after roles at Wabtec and GE. `[S: P26, director and executive biographies pp. 13 and 24]`

From 2023 through the TTM period, reported revenue rose from 6,863.2 to 13,116.6 and operating margin from 12.71% to 20.14%. This occurred during Albertazzi’s tenure but does not isolate management skill from data-center demand, pricing, customer advances or acquisitions. `[D/J]`

2025 annual incentive metrics emphasized adjusted operating profit and adjusted free cash flow. The CEO’s payout was 205% of target, approximately $4.0 million. Adjusted profit removes restructuring, acquired-intangible amortization, contingent-consideration and selected acquisition items; adjusted FCF includes working-capital advances. This creates some risk that incentives reward temporary advance funding or acquisition adjustments, though multi-year equity and ownership requirements provide partial alignment. `[S/J: P26 pp. 32–33 and compensation reconciliation]`

Capital deployment:

- The 2021 E&I acquisition had **1,780.7** gross consideration, including **1,168.7 cash** and **23.1 million shares** valued at 601.1. `[S: F22, acquisition note]`
- 2025 acquisition cash was **1,184.8**. PurgeRite gross consideration was **1,152.7**, including 1,003.5 cash and 139.2 initial contingent consideration; Great Lakes was 203.5. `[S: F25, Note 2]`
- Three 9M26 acquisitions had **336.5** gross consideration, including 278.1 cash and 28.5 contingent consideration; 260.1 was allocated to goodwill. `[S: Q326, Note 3 pp. 9–10]`
- PurgeRite’s recorded earnout reached **239.6**, close to its $250 maximum, after a **95.5** remeasurement expense. That indicates improved probability of the contractual performance trigger, not necessarily an attractive acquisition return. `[S/J: Q326, Notes 3 and 9]`
- UIG closed for 1,450 upfront plus a maximum 1,150 earnout. KES terms are undisclosed. `[S]`
- Repurchases were **599.9 in 2024**, with none in 2025 or 9M26. Approximately $2.4 billion remained under the $3 billion authorization through December 2027. `[S: F25 Item 5 p. 35; Q326 Item 2 p. 38]`
- Dividends rose from 9.5 in 2023 to 42.2 in 2024, 66.6 in 2025 and 71.8 in 9M26. `[S: statements of cash flows]`
- Capex rose from 84.6 in 2021 to 226.4 in 2025; current guidance is approximately 4% of revenue. `[S]`

Vertiv does not disclose acquired revenue, profit or invested-capital returns consistently enough to determine whether recent acquisition returns exceed their cost of capital. `[S limitation]`

### Governance and ownership

Vertiv has no dual-class voting structure or disclosed controlling shareholder. `[S: Q326 cover/equity note; P26 ownership table]`

Current large-holder filings identify:

- Vanguard Capital Management: **28,637,577 shares, 7.48%**, as of March 31, 2026. `[S: Vanguard Schedule 13G, cover]`
- BlackRock: **26,190,977 shares, 6.8%**, as of September 30, 2026. `[S: BlackRock Schedule 13G/A, cover]`
- Directors and named executives as a group: approximately **4.214 million beneficial shares, 1.10%**, as of the proxy measurement date, including specified exercisable or near-vesting awards. `[S: P26, beneficial-ownership table and notes]`

Nine of eleven directors were classified as independent. CEO Albertazzi and executive chairman David Cote were not. Cote’s daily involvement means the formal separation between chair and CEO does not eliminate concentrated senior influence. `[S/J: P26 pp. 15–16]`

Vertiv has a related-party transaction policy with a $120,000 review threshold and did not disclose a current material operating related-party transaction. `[S: P26, “Related Person Transactions,” p. 56]`

EY has served as auditor since 2016 and issued unqualified opinions on the 2025 statements and internal control. Controls were effective at year-end, but PurgeRite and Great Lakes were excluded from the 2025 controls assessment; the Q3 2026 assessment also excluded PurgeRite, BMarko, STL and ThermoKey. The exclusion is permitted for recent acquisitions but matters given the pace of M&A. `[S/J: F25 pp. 46–47 and 57–59; Q326 Item 4 p. 35]`

### Litigation and regulation

The principal disclosed litigation is a May 2022 securities class action alleging misleading inflation, supply-chain and pricing statements. Securities Act claims were dismissed in January 2024, while Exchange Act claims under Sections 10(b) and 20(a) remained pending at September 30, 2026. Related derivative proceedings in Delaware are stayed. Vertiv cannot estimate loss or outcome. `[S: Q326 Part II, Item 1 p. 37]`

Vertiv is subject to environmental and product-safety rules, RoHS/WEEE/REACH, privacy and cybersecurity requirements, anti-bribery laws, export controls, tariffs and sanctions. Data-center permitting, grid interconnection and power availability can delay customer projects. `[S: F25, Business regulation discussion and Risk Factors]`

Two concrete refrigerant transitions are relevant:

- The U.S. EPA’s AIM Act technology-transition table sets a **700 global-warming-potential limit from January 1, 2027** for data-center, computer-room and IT-equipment cooling. `[S: U.S. EPA, “Technology Transitions HFC Restrictions by Sector,” Data centers/CRAC/IT row](https://www.epa.gov/hfcs/technology-transitions-hfc-restrictions-sector)`
- EU Regulation 2024/573 restricts service use of high-GWP fluorinated gases and expands product prohibitions under Article 13 and Annex IV. `[S: European Union, Regulation (EU) 2024/573, Article 13(4) and Annex IV](https://eur-lex.europa.eu/legal-content/en/ALL/?uri=CELEX%3A32024R0573)`

These rules may require redesign, qualification and service-inventory changes and may also stimulate replacement demand. Vertiv does not quantify the net exposure. `[J/S limitation]`

### Outside evidence and contrary indications

Outside evidence was used only to locate questions; it did not set assumptions.

- A practitioner discussion reports good Vertiv support for older UPS systems and roughly 20-year equipment support, but also identifies third-party service firms able to maintain some systems. This supports service value while directly challenging complete aftermarket captivity. `[Unverified anecdote: Reddit, “Facility UPS; SE, Eaton and Vertiv,” practitioner comments](https://www.reddit.com/r/datacenter/comments/1vytchh/facility_ups_se_eaton_and_vertiv/)`
- Another self-identified industry salesperson argued that integrated rivals Eaton and Schneider can sometimes prioritize their own electrical components while Vertiv purchases more through the market. This is unverified, but Vertiv’s own single-source and component-availability risk disclosure confirms the underlying supplier exposure. `[Unverified anecdote: Reddit, “Vertiv, Schneider, Eaton,” comments](https://www.reddit.com/r/datacenter/comments/1e4qyvz/vertiv_schneider_eaton/); verified directionally against F25 p. 18]`
- A Schneider-authored trade article argues that 800VDC architectures will change facility power and cooling design. Its competitive framing is not independent, but Vertiv’s own technology-obsolescence risk supports investigating the transition. `[Outside lead: Data Center Dynamics, “800VDC data center cooling implications…”](https://www.datacenterdynamics.com/en/opinions/800vdc-data-center-cooling-implications-infrastructure-evolution-and-operational-impact/); verified against F25 technology risk]`
- Glassdoor showed 3.6/5 across roughly 1,345 self-selected reviews, with 72% recommending the company and 3.2/5 for senior management. This is too biased to establish culture or execution quality; it is only a prompt to monitor integration and retention. `[Unverified outside evidence: Glassdoor, “Vertiv Reviews,” ratings header](https://www.glassdoor.com/Reviews/Vertiv-Reviews-E1495357.htm)`

No external price target, consensus estimate, market quotation or reverse DCF entered this research.

## Competitive-advantage assessment

The strongest defensible advantage is not a general monopoly in data-center equipment. It is the combination of installed mission-critical equipment, customer requalification/downtime costs and a field-service footprint. That can retain service and replacement demand, but it is weaker on greenfield projects and against other global incumbents. `[J based on F25 and unit-economics evidence]`

Approximately 3,000 sales personnel and channel partners, more than 300 service centers and roughly 5,000 field engineers provide reach that a new entrant cannot reproduce quickly. The company’s claimed first-time-fix rate above 90% is management-supplied and not independently audited. `[S: F25, Business pp. 8–9]`

Vertiv reports roughly 3,000 registered patents and 1,900 applications. Issued patents and trade secrets are legal barriers for the specific claims they protect, but Vertiv does not disclose material patent numbers, expiration dates or revenue coverage. Pending applications are not current barriers. `[S: F25, “Intellectual Property,” p. 9]`

Evidence against durability includes:

- Schneider, Eaton, Huawei and Legrand already have scale, engineering and service networks.
- Customers can multi-source and use third-party maintenance.
- Major customers possess bargaining power.
- Technology changes can move value toward new architectures.
- Supplier dependency can offset scale advantages.
- Individual patents expire or can be invalidated or designed around.
- Installed-equipment lock-in ends when the asset is retired or replaced.

## Required concluding tables

### Baseline

| Line | Latest fiscal year 2025 | Current YTD 9M26 | Prior-year YTD 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 10,229.9 `[S]` | 10,236.6 `[S]` | 7,349.9 `[S]` | **13,116.6 `[D]`** |
| Net income attributable to common | 1,332.8 `[S]` | 1,652.4 `[S]` | 887.2 `[S]` | **2,098.0 `[D]`** |
| D&A | 308.6 `[S]` | 331.4 `[S]` | 220.3 `[S]` | **419.7 `[D]`** |
| PP&E capex | 220.0 `[S]` | 425.0 `[S]` | 126.7 `[S]` | **518.3 `[D]`** |
| Capitalized software | 6.4 `[S]` | 5.3 `[S]` | 4.7 `[S]` | **7.0 `[D]`** |
| Total capex | 226.4 `[D]` | 430.3 `[D]` | 131.4 `[D]` | **525.3 `[D]`** |
| Working-capital investment; negative is a release | (339.3) `[D]` | (540.5) `[D]` | 166.7 `[D]` | **(1,046.5) `[D]`** |
| Net borrowing | (20.9) `[D]` | 12.0 `[D]` | (15.7) `[D]` | **6.8 `[D]`** |
| Operating profit | 1,829.7 `[S]` | 2,061.8 `[S]` | 1,249.8 `[S]` | **2,641.7 `[D]`** |
| Reported operating margin | 17.89% `[D]` | 20.14% `[D]` | 17.00% `[D]` | **20.14% `[D]`** |
| Product revenue | 8,390.6 `[S]` | 8,419.6 `[S]` | 6,030.1 `[S]` | **10,780.1 `[D]`** |
| Product gross margin | 35.08% `[D]` | 36.96% `[D]` | 33.98% `[D]` | **37.16% `[D]`** |
| Service revenue | 1,839.3 `[S]` | 1,817.0 `[S]` | 1,319.8 `[S]` | **2,336.5 `[D]`** |
| Service gross margin | 41.96% `[D]` | 42.16% `[D]` | 41.25% `[D]` | **42.52% `[D]`** |

Sources: `F25`, financial statements pp. 60–63; `Q326`, financial statements pp. 2–5. TTM is FY25 + 9M26 − 9M25.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Installed mission-critical equipment and lifecycle service relationship | Switching costs and lock-in | Retained service, spares and replacement demand; reduced price sensitivity where downtime/requalification risk is high | Installed compatibility, site-specific engineering and records, customer training and qualification, and downtime risk. TTM service gross margin of 42.52% and a material service/spares business demonstrate economic benefit | Equipment retirement; open/interoperable replacements; successful third-party service; customer requalification of a competitor; architecture displacement | **Structural, but asset-specific**: some infrastructure has a greater-than-ten-year service life; no protection on all greenfield projects |
| Global service and channel footprint | Distribution and ecosystem control | Faster response, global deployment and access to aftermarket demand | More than 300 service centers, approximately 5,000 field engineers, local spare-parts capacity and established site/customer relationships require time and capital to reproduce | A rival or independent service network reaches equivalent coverage and qualifications; customers internalize support or consolidate on another vendor | **Structural against entrants, limited against global incumbents** |
| Issued patents and trade secrets | Protected IP | Exclusion of rivals from specifically claimed designs or processes and potential differentiation/price support | Approximately 3,000 registered patents, enforceable claims and undisclosed trade secrets | Individual statutory expiry, invalidation, legal challenge, disclosure, independent development or design-around | **Time-boxed**; expiry and revenue mapping are undisclosed, so it cannot support terminal economics by itself |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| AI/data-center demand, power scarcity and market growth | Market opportunity; attractive growth invites incumbent investment and entry | Outcome probability and industry-demand assumptions |
| Liquid cooling, high-density power systems, reliability and speed | Product merit unless protected by specific IP, qualification costs or installed lock-in | Revenue/mix assumptions and outcome probability |
| $15 billion backlog | Result mistaken for cause; subject to timing, cancellation and performance conditions | Near-term conversion, working capital and cancellation risk |
| Claimed No. 1 positions, revenue growth, margins and installed base size | Result mistaken for cause; numerical market shares and causal mechanisms are not fully disclosed | Evidence of achieved economics; not an independent terminal-value premise |
| NVIDIA and other technology partnerships or open reference architectures | Support rivals may also obtain; an open standard is not a network effect | Commercial adoption and outcome probability |
| Pending patents, future 800VDC/liquid systems and acquisition synergies | Contingent or unproven | Outcome probability and required reinvestment |
| Engineering talent, management quality, culture, R&D and factory capex | Capability claim without a quantified result competitors cannot match | Execution risk, capex and operating assumptions |
| Product breadth and recurring service revenue by themselves | Cushion/diversification or result; only the installed switching mechanism and service footprint qualify above | Revenue stability and funding risk |
| Cash, customer advances and undrawn revolver | Cushion; does not prevent competition and customer advances may reverse | Liquidity, excess assets and funding risk |
| Purchasing scale or cost advantage | Not established; peers have comparable or greater scale, and Vertiv discloses component/single-source exposure | Gross-margin sensitivity, supplier risk and outcome probability |
| Efficient scale | Not established; multiple large global rivals earn attractive margins | Nowhere as a moat; competitor-capacity risk instead |
| Brand/trust | Safety-critical reputation may matter, but no measured price premium or preference was disclosed | Potential customer-choice factor; not used to support margin |
| Proprietary data, network effects, cornered inputs, counter-positioning or structural funding advantage | No present evidence of a barrier fitting these categories | Nowhere unless later primary evidence establishes one |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How concentrated and cancellable is the $15 billion backlog? | Backlog more than doubled, usually converts over 12–18 months, and may include cancellation/rescheduling provisions; customers are not named. `[F25, Business pp. 6–7 and Risks pp. 15–16]` | Named/customer-band concentration, order aging, firm versus cancellable amounts, cancellation experience and related advance-refund terms |
| What is normalized working capital after the advance-payment surge? | TTM working capital released 1,046.5, driven by 2,312.9 of 9M26 deferred-revenue inflow while receivables and inventory absorbed 3,091.0. `[Q326, cash-flow statement and Note 4]` | Conversion/refund schedules for advances, future billing terms and evidence that inventory and receivables unwind without offsetting advance reversals |
| How much of the margin gain is durable rather than volume, pricing or mix? | Reported operating margin rose from 3.93% in 2022 to 20.14% TTM, but Vertiv does not disclose price/volume/mix or project win rates. `[F22; F25; Q326]` | Price-volume-mix bridges, factory utilization, customer bid data, competitor capacity additions and segment/product contribution margins |
| Do PurgeRite, UIG, KES and other acquisitions earn attractive returns? | Large purchase cash, goodwill and earnouts are disclosed, but acquired revenue, EBITDA, capex and cash returns are not consistently separated. PurgeRite’s earnout liability rose to 239.6. `[F25 Note 2; Q326 Notes 3 and 9]` | Acquired-business revenue, operating profit, cash conversion, final purchase accounting, earnout payments and integration capex by acquisition |
| How strong is the service moat? | Service gross margin is 42.52% TTM and Vertiv has more than 300 service centers and approximately 5,000 field engineers, but third-party maintenance exists. `[F25 pp. 8–9; outside practitioner evidence]` | Installed-base count, attach rate, renewal/churn, price premium, first-time-fix audit, third-party share and asset-age distribution |
| Will 800VDC and liquid cooling reinforce or erode Vertiv’s position? | Vertiv sells relevant systems and owns patents, but specific commercial revenue, patent coverage and customer commitments are undisclosed; the company itself lists technology displacement as a risk. `[F25; I26]` | Patent-to-product mapping, expiry dates, deployed capacity, customer qualifications, reference-design awards and competitor interoperability |
| What is the eventual securities-litigation exposure? | Securities Act claims were dismissed; Exchange Act claims and stayed derivative actions remained pending, with no estimable loss. `[Q326, Part II Item 1 p. 37]` | Dismissal, settlement, class certification, trial ruling or a disclosed loss range |
| What is the net refrigerant-transition cost and opportunity? | U.S. and EU rules require lower-GWP products and affect servicing, but Vertiv does not quantify installed-product exposure, redesign cost or replacement demand. `[EPA AIM table; EU Regulation 2024/573; F25]` | Product-level refrigerant inventory, compliance capex, certification timing, retrofit revenue and stranded inventory/service obligations |