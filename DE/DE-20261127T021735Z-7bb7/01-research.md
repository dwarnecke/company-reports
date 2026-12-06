# Deere & Company (NYSE: DE) — Research

Valuation date: **November 26, 2026**, read from the system shell in America/Chicago.

Figures are in **USD millions** unless stated otherwise. Classification:

- **S** — directly sourced.
- **D** — derived from sourced inputs.
- **J** — judgment.
- **ND** — not disclosed.

FY2026 and the trailing twelve months are identical because Deere’s fiscal year ended November 1, 2026, 25 days before the valuation date. FY2026 results come from an unaudited earnings-release exhibit; Deere had not yet filed its FY2026 Form 10-K. FY2025 and FY2024 are audited.

## Security and reporting currency

The security to value is **Deere & Company common stock, $1 par value, ticker DE, listed on the New York Stock Exchange**. Deere is a U.S. issuer and does not have an ADR requiring conversion. Its 6.55% debentures also trade on the NYSE as DE28, but they are debt, not the valuation security. S3, cover lines 55–59.

Deere reports in U.S. dollars, so no foreign-exchange translation or valuation-date spot rate is required. S2, p.3, lines 105–110.

The best current diluted valuation denominator is **270.6 million shares**, Deere’s FY2026 fourth-quarter diluted weighted-average count. The FY2026 annual average was 270.8 million. The last point-in-time ordinary count was **269,625,412 shares at August 2, 2026**. Deere has not filed a November 2026 point-in-time fully diluted count; therefore 270.6 million is an informed denominator, not an exact valuation-date outstanding count. S1, lines 271–279; S3, lines 79–85.

## Financial baseline and cyclicality

Deere does not report a conventional consolidated GAAP “operating income” subtotal because Financial Services’ interest expense is an operating component. I use Deere’s **total segment operating profit**, defined as continuing-operations income before corporate expenses, certain external interest and foreign-exchange items, and taxes; Financial Services operating profit includes its interest expense and foreign exchange. S1, lines 215–229.

### Cycle history

The longer history is necessary: agriculture and construction equipment are cyclical, and three years alone would overemphasize the 2023 peak.

| Fiscal year | Revenue (S) | Net income attributable (S) |
|---|---:|---:|
| 2016 | $26,644 | $1,524 |
| 2017 | 29,738 | 2,159 |
| 2018 | 37,358 | 2,368 |
| 2019 | 39,258 | 3,253 |
| 2020 | 35,540 | 2,751 |
| 2021 | 44,024 | 5,963 |
| 2022 | 52,577 | 7,131 |
| 2023 | 61,251 | 10,166 |
| 2024 | 51,716 | 7,100 |
| 2025 | 45,684 | 5,027 |
| 2026 | 47,704 | 4,860 |

Sources: S2, p.46, lines 2543–2553; S1, lines 25–44. FY2023 was the highest revenue and net income in this disclosed history, while FY2025 revenue was 25% below that peak (D). FY2026 revenue recovered 4%, but net income fell 3%, showing that volume, mix, price, production costs, tariffs and financing conditions can move differently.

### Cash-flow and reinvestment definitions

Working-capital investment is calculated from equipment operations, not consolidated cash flow:

`investment = -(cash-flow change in sales receivables + inventories + accounts payable/accruals)`

This produces cash uses of **$382 million in FY2026, $846 million in FY2025 and $431 million in FY2024** (D). The measure deliberately excludes financing receivables and tax movements. Consolidated working capital is distorted by John Deere Financial, securitizations and intercompany eliminations.

Consolidated D&A includes depreciation on Financial Services’ lease equipment. For an industrial-equipment model, equipment-operations D&A—$1,365 million in FY2026, $1,280 million in FY2025 and $1,220 million in FY2024—is the cleaner input.

Other reinvestment includes:

- Cash acquisitions of $455 million, $101 million and $82 million in FY2026–FY2024. FY2026 included **Tenna LLC for $439 million**, assigned to Construction & Forestry, and $16 million of other acquisitions. Most purchase price was allocated to goodwill and intangibles. S1, lines 377–424; S2, p.51.
- Operating-lease equipment acquired for $2,684 million, $2,868 million and $3,162 million. This predominantly supports Financial Services and should not be treated as ordinary industrial capex if Financial Services is valued separately.
- R&D was expensed, not capitalized: $2,360 million, $2,311 million and $2,290 million.
- Capitalized-software additions are not separately disclosed. Net capitalized software was $470 million at FY2025 versus $504 million at FY2024, with $227 million and $180 million of amortization. The FY2026 release did not provide an equivalent software note. S2, pp.72–73.
- SBC is an economic cost even though it is added back in operating cash flow.

The repeatable calculations and decimal cross-check are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/DE/DE-20261127T021735Z-7bb7/workings/01-research-baseline.ps1:1).

## One-offs and normalization

### FY2026

Deere recorded **$383 million of tariff recoveries**, primarily reducing production costs. By the third quarter, it had recognized $382 million after the U.S. Supreme Court invalidated specified tariffs, with approximately 80% then received. S1, line 44; S3, lines 1650–1652.

I do not mechanically subtract all $383 million from FY2026 profit: the recoveries offset earlier tariff costs, and Deere did not disclose a clean full-year net tariff cost after all sourcing, pricing and recoveries. Treating the recovery alone as income would overstate sustainable profit, while removing it without restoring underlying tariff expense could understate profit. Normalization is therefore **unresolved judgment**, not a reported adjustment.

### FY2025

Reported special items were:

- $95 million pretax/$75 million after-tax litigation expense.
- $61 million pretax/$49 million after-tax battery-intangible impairment.
- $32 million pretax and after-tax Banco John Deere valuation-allowance reversal gain.
- $163 million of favorable discrete tax benefits.

Derived normalization:

- Segment operating profit: $6,020 + $95 + $61 − $32 = **$6,144 million**.
- Net income attributable: $5,027 + $75 + $49 − $32 − $163 = **$4,956 million**.

These are research judgments, not Deere non-GAAP measures. S2, pp.58–59.

### FY2024

Reported special items were:

- $57 million pretax/$45 million after-tax patent-settlement gain.
- $28 million pretax and after-tax investment impairment.
- $157 million pretax/$124 million after-tax employee-separation expense, of which $152 million reduced segment operating profit.
- $59 million pretax and after-tax Banco John Deere valuation loss.

Derived normalization:

- Segment operating profit: $9,039 − $57 + $28 + $152 + $59 = **$9,221 million**.
- Net income attributable: $7,100 − $45 + $28 + $124 + $59 = **$7,266 million**.

S2, p.59.

Management’s FY2027 forecast is evidence, not this stage’s prediction: net income attributable of **$4.50–$5.25 billion**, including an estimated **$250–$400 million one-time noncash pension-settlement charge**. S1, lines 28–31 and 134–144.

## Debt and financing structure

The consolidated debt number is misleading unless split between manufacturing and captive finance.

| November 1, 2026 | Equipment operations | Financial Services | Consolidated |
|---|---:|---:|---:|
| Short-term borrowings | $475 | $14,627 | $15,102 |
| Short-term securitization borrowings | 1 | 5,502 | 5,503 |
| Long-term borrowings | 8,840 | 31,772 | 40,612 |
| **Gross borrowings** | **$9,316** | **$51,901** | **$61,217** |

Equipment operations held $5,180 million of cash and $153 million of marketable securities, producing **$3,983 million of industrial net debt** (D). Financial Services debt principally funds **$49,241 million of net financing receivables** and **$7,517 million of operating-lease equipment**, rather than the industrial business. S1, lines 294–335 and 595–620.

At fiscal year-end, $20,605 million was classified as short-term borrowings or short-term securitization borrowings. The release does not provide a full maturity ladder. The latest detailed schedule is August 2, 2026:

| Maturity information at August 2, 2026 | Amount/principal |
|---|---:|
| Commercial paper, bank notes, current leases and long-term debt due within one year | $17,115 carrying value, including $9,659 of long-term debt due within one year |
| Short-term securitization borrowings | $6,095 carrying value |
| Medium-term notes | $31,191 principal, distributed through 2034; annual distribution not disclosed |
| 2028 | $200 at 6.55%; €600 at 1.85% carried at $692 |
| 2029 | $500 at 5.375% |
| 2030 | $700 at 3.10%; $250 at 8.10%; $500 principal at 4.15% |
| 2031 | $300 at 7.125%; $300 principal at 4.85% |
| 2032 | €600 at 2.20%, carried at $692 |
| 2035 | $1,250 at 5.45% |
| 2039 | €650 at 1.65%, carried at $749 |
| 2042 | $1,250 at 3.90% |
| 2049 | $500 at 2.875% |
| 2050 | $850 at 3.75% |
| 2055 | $750 at 5.70% |

Amounts above mix face principal and carrying values exactly as disclosed; they must not simply be summed with the current bucket because some medium-term notes are included in the current classification. All notes and debentures are senior unsecured and rank equally. S3, Note 13 and Note 15, lines 1176–1186 and 1223–1267.

At August 2, Deere had $5.201 billion of unused committed credit lines and reported compliance with facility covenants. Funding availability and spreads remain essential because Financial Services must continually refinance its receivable and lease portfolio. S3, lines 1841–1857.

## How the business works

### Production & Precision Agriculture

PPA sells large tractors, harvesters, cotton and sugarcane equipment, planters, tillage, application and crop-care equipment, attachments, parts and precision technology to production-scale grain, cotton and sugarcane growers.

Demand is driven by farm cash receipts, commodity and protein prices, grain stocks, planted acreage, crop yields, input costs, government support and trade policy, farmland values, farmer leverage, financing costs, weather, and the age and resale value of used equipment. S2, pp.3–6 and 82.

FY2026 net sales fell 9% and segment operating profit fell 33%. In the fourth quarter, Deere attributed the decline primarily to lower shipment volume and mix, partly offset by lower production costs and foreign exchange. S1, lines 46–65 and 208–220.

### Small Agriculture & Turf

SAT serves dairy and livestock producers, high-value and small-acreage growers, homeowners, commercial turf users and golf courses. It sells specialty, utility and compact tractors, forage and hay equipment, mowers, utility vehicles, golf equipment, attachments and service parts.

Demand includes agricultural conditions but also housing, consumer spending, weather, employment, interest rates and inflation. Some turf products are distributed through Home Depot and Lowe’s as well as Deere dealers.

FY2026 sales rose 15% and operating profit rose 47%. Fourth-quarter improvement reflected higher volume, favorable price, lower warranty expense and lower production costs. S1, lines 69–88 and 208–220.

### Construction & Forestry

CF sells earthmoving, compact construction, forestry and Wirtgen roadbuilding equipment, related attachments, parts and technology. Customers include contractors, forestry operators, governments, infrastructure builders and rental fleets.

Demand depends on residential and commercial building, public infrastructure, data-center construction, government spending, interest rates, forestry and pulp markets, oil and gas activity, and used-equipment values. S2, pp.6–8.

FY2026 sales rose 22% and operating profit rose 43%, including Tenna. Fourth-quarter sales rose 12% on volume and price, but operating profit fell 3% because higher production, selling, administrative and R&D costs more than offset pricing. S1, lines 90–105 and 208–220. This divergence is important for assessing whether the FY2026 growth represents durable incremental margin.

### Financial Services

Financial Services finances retail purchases and leases of new and used Deere equipment, dealer inventory, revolving parts/service/input accounts and extended warranties. Revenue is primarily interest, finance and lease income; economics depend on portfolio size, financing spreads, credit losses, funding access and lease residual values.

At FY2025, 89% of financing receivables were in the U.S. and Canada, with no disproportionate exposure to one customer or dealer; most receivables are secured by equipment. The portfolio is nevertheless concentrated in the agriculture, turf, construction and forestry cycles. S2, pp.67–70.

FY2026 revenue fell 5%, while operating profit rose 1%. Fourth-quarter net income fell 21% because of unfavorable financing spreads, a smaller average portfolio and higher credit-loss provision. S1, lines 107–111 and 208–220.

## Revenue composition, customers and distribution

FY2025 product-line revenue gives more economic detail than the segment labels:

| Product line | FY2025 revenue |
|---|---:|
| Production agriculture | $16,960 |
| Small agriculture | 7,215 |
| Turf | 2,731 |
| Construction | 4,570 |
| Compact construction | 1,922 |
| Roadbuilding | 3,552 |
| Forestry | 1,124 |
| Financial products | 6,296 |
| Other | 1,314 |

Equipment revenue is primarily recognized when equipment is transferred. Of FY2025 revenue, $39,193 million was recognized at a point in time and $6,491 million over time; most over-time revenue was Financial Services. Precision guidance, telematics and software are usually bundled with equipment, with future service or usage-based software deferred and recognized over its service period. Deere does not separately disclose paid software, precision attachment, parts or recurring digital revenue. S2, pp.54 and 60.

Geographically, FY2025 revenue was $23,974 million in the United States and $3,735 million in Canada, together **60.7% of consolidated revenue** (D). Western Europe contributed $6,550 million, Latin America $5,607 million, Central Europe/CIS $1,575 million and Asia/Africa/Oceania/Middle East $4,243 million. S2, p.60.

Deere marketed through approximately **2,050 independent dealer locations in the U.S. and Canada** at FY2025: about 1,600 agricultural and 450 construction-related locations, plus approximately 100 roadbuilding-only and 260 turf-only locations. Outside the U.S. and Canada, agriculture and turf equipment was sold through distributors and dealers in more than 100 countries. Deere also operates centralized parts warehouses. S2, p.9.

The filing reports no disproportionate single-customer concentration in trade receivables or financing receivables. Dealer inventory and dealer financial health remain indirect concentration risks because dealers carry seasonal inventory and provide the field service required for equipment uptime.

## Unit economics and operating levers

FY2026 segment operating margins derived from sourced revenue and operating profit were:

- PPA: **11.3%**
- SAT: **15.1%**
- CF: **10.6%**
- Financial Services: **20.5% of revenue**, not directly comparable because its operating profit includes interest expense.

Deere does not disclose machine unit shipments, average selling price, dealer retail price, parts gross margin, software revenue, per-acre revenue, customer retention, cost per machine or lifetime customer value. Price and volume effects are only partially disclosed through quarterly bridges. Therefore, segment margins and sales changes are the most defensible current unit-economic proxies.

Key operating levers are:

- Shipment volume and product mix against a large fixed manufacturing base.
- Price realization versus steel, electronics, freight, labor, tariff and warranty costs.
- Used-equipment values and dealer inventories, which influence new-equipment pricing and replacement demand.
- Precision-technology attachment, utilization and paid-service conversion.
- Financial Services’ borrowing spread, credit losses and lease residuals.
- Parts availability and dealer response time, which affect equipment uptime and repurchase behavior.

## Industry, position and competition

A reliable primary-source global equipment TAM was not located. Deere itself does not disclose precise market share. Assertions that it is “number one” in individual categories would therefore be unsupported here.

Current primary demand indicators show mixed-to-weak end markets:

- AEM preliminary member data show U.S. farm-tractor retail units of **152,306 through October 2026, down 11.6%**, including 100+ horsepower tractors down 13.1%, four-wheel-drive tractors down 19.0%, and combines down 9.1%. S6.
- U.S. Census reported September 2026 construction spending at a **$2.186 trillion seasonally adjusted annual rate**, down 2.7% year over year. Nonresidential spending was 1.8% above September 2025, while residential was 8.8% lower. This is a demand proxy, not construction-equipment TAM. S7, pp.1 and 3.
- Deere’s FY2027 industry outlook—not an independent forecast—was U.S./Canada large agriculture up 5–15%, small agriculture and turf approximately flat, Europe flat to down 5%, South American tractors and combines flat to up 5%, and construction/compact construction flat to up 5%. S1, lines 117–140.

Agriculture competitors named by Deere include AGCO, CLAAS, CNH Industrial, Kubota and Toro, alongside specialist and technology entrants. CF competitors include Caterpillar, CNH, Doosan/Bobcat, Hitachi, Komatsu, Kubota, SANY, Volvo, XCMG and others. Competition turns on product performance, technology, quality, distribution, financing, service and value. S2, pp.7–8.

Deere’s position is therefore best described as a globally scaled, broad-line competitor with a dense North American dealer network and captive finance capability. Exact category share and recent share movement remain unestablished.

## Suppliers, workforce and operations

Deere buys steel, castings, forgings, plastics, hydraulic and electronic components and ready-to-assemble systems from global suppliers. Some components are single-source or proprietary and cannot be replaced quickly. Deere mitigates this with selected multi-sourcing, longer-term contracts, allocation management and alternative freight, but does not disclose supplier concentration by spend. S2, pp.9 and 18.

At November 2, 2025, Deere had approximately **73,100 employees**. Unions represented about 77% of U.S. production and maintenance workers; approximately 7,600 were covered by the UAW agreement expiring November 1, 2027. Labor renewal is therefore a medium-term cost and disruption risk. S2, pp.11–12.

## Management and incentives

John C. May has been chairman, CEO and president since 2020; Joshua A. Jepsen is CFO. S4, lines 744–747 and 1506–1509.

Annual incentives use equipment-operations return on assets and return on sales plus Financial Services return on equity. Long-term performance shares for the 2024–2026 and 2025–2027 cycles use 50% relative revenue growth and 50% relative total shareholder return. S4, lines 1903–1906 and 2190–2206.

The return and margin metrics are reasonably aligned with cyclical capital efficiency (J). Relative revenue and TSR reduce dependence on the absolute cycle, although relative revenue can still reward size without proving incremental value. Combining chairman and CEO authority reduces formal board independence, while the incentive mix partly offsets that governance concern (J).

## Legal and regulatory matters

In July 2026, Deere settled the FTC and five states’ right-to-repair case. For ten years, Deere must provide farmers and independent repair providers repair resources equivalent to those available to authorized dealers on fair and reasonable terms, including fault-code functions, electronic-component pairing, emissions-shutdown restart capability and technical guidance. Future repair resources become available after deployment to more than 50% of Deere’s U.S. dealers. The settlement includes reporting and regulatory oversight. S3, lines 1653–1654 and 2235–2240; S5, lines 12–30.

The settlement reduces any moat based solely on dealer-exclusive diagnostic access. It does not eliminate the dealer network’s advantages in parts inventory, training, field presence, warranty support and equipment knowledge.

Other unresolved legal claims include product liability, asbestos, employment, patent, trademark and antitrust matters. At August 2, 2026, Deere believed accrued losses and the reasonably possible loss range were not material, but outcomes remain uncertain. S3, lines 2238–2240.

Engine-emissions, safety, data privacy, telematics, consumer-finance and environmental rules require ongoing engineering and compliance expenditure. These are barriers to all scaled manufacturers but do not constitute a Deere-specific regulatory moat. Right-to-repair and machine-data restrictions could directly affect parts, service and digital economics.

## Evidence limitations

- FY2026 statements are unaudited and omit the detailed notes expected in the FY2026 10-K.
- No exact November 2026 point-in-time diluted share count is available.
- FY2026 capitalized-software additions, acquired-intangible allocations and detailed debt maturities are not yet disclosed.
- Deere does not provide global TAM, category market share, machine unit volume, price per unit, parts profitability or paid digital/precision revenue.
- Dealer count comes from the FY2025 filing; a FY2026 update is unavailable.
- Financial Services operating margin is not comparable with manufacturing margins.
- Identified special-item normalization does not adjust for ordinary cycle effects, dealer incentives, warranty variability or an undetermined net tariff burden.

## Source register

All sources were retrieved **November 26, 2026**.

- **S1 — Deere & Company/SEC**, [“Deere Reports Net Income of $1.051 Billion for Fourth Quarter, $4.860 Billion for Fiscal Year,” Exhibit 99.1 to Form 8-K](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), especially release pp.4–14; HTML lines 25–144, 203–395 and 414–734.
- **S2 — Deere & Company/SEC**, [2025 Annual Report and Form 10-K](https://www.sec.gov/Archives/edgar/data/315189/000110465926003627/de-20251102xars.pdf), especially pp.3–19, 33–46, 48–51, 54–60, 67–75 and 82–84.
- **S3 — Deere & Company/SEC**, [Form 10-Q for quarter ended August 2, 2026](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm), cover lines 55–85; Notes 13 and 15, lines 1176–1267; tariff and legal discussion, lines 1650–1671 and 2235–2240; liquidity, lines 1841–1906.
- **S4 — Deere & Company/SEC**, [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/315189/000110465926003618/de-20260225xdef14a.htm), management lines 744–747 and 1506–1509; incentive metrics lines 1903–1906 and 2190–2206.
- **S5 — Federal Trade Commission**, [“FTC, States Secure Settlement with Deere & Company, Advancing Farmers’ Right to Repair”](https://www.ftc.gov/news-events/news/press-releases/2026/07/ftc-states-secure-settlement-deere-company-advancing-farmers-right-repair), lines 12–30.
- **S6 — Association of Equipment Manufacturers**, [“United States Ag Tractor and Combine Report — October 2026”](https://www.aem.org/getattachment/261c39e3-982c-4da8-af96-5a7e90e2b952/October-2026-Farm_Flash_Trade_Press_With_Chart_PreRelease-Unitied-States.pdf), p.1.
- **S7 — U.S. Census Bureau**, [“Monthly Construction Spending, September 2026,” release CB26-176](https://www.census.gov/construction/c30/pdf/release.pdf), pp.1–3.

## Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | Year ended Nov. 1, 2026 | FY2026, ended Nov. 1, 2026 | FY2025, ended Nov. 2, 2025 | FY2024, ended Oct. 27, 2024 |
| Audit status | Unaudited (S) | Unaudited (S) | Audited (S) | Audited (S) |
| Revenue | $47,704 (S) | $47,704 (S) | $45,684 (S) | $51,716 (S) |
| Total segment operating profit | 6,151 (S) | 6,151 (S) | 6,020 (S) | 9,039 (S) |
| Net income attributable | 4,860 (S) | 4,860 (S) | 5,027 (S) | 7,100 (S) |
| D&A, consolidated | 2,361 (S) | 2,361 (S) | 2,229 (S) | 2,118 (S) |
| D&A, equipment operations only | 1,365 (S) | 1,365 (S) | 1,280 (S) | 1,220 (S) |
| Property/equipment capex | 1,144 (S) | 1,144 (S) | 1,360 (S) | 1,640 (S) |
| Working-capital investment, equipment operations; cash use positive | 382 (D) | 382 (D) | 846 (D) | 431 (D) |
| Share-based compensation | 163 (S) | 163 (S) | 151 (S) | 208 (S) |
| Cash acquisitions | 455 (S) | 455 (S) | 101 (S) | 82 (S) |
| Operating-lease equipment acquired | 2,684 (S) | 2,684 (S) | 2,868 (S) | 3,162 (S) |
| R&D expense | 2,360 (S) | 2,360 (S) | 2,311 (S) | 2,290 (S) |
| Capitalized-software additions | ND | ND | ND; net asset $470 (S) | ND; net asset $504 (S) |
| Latest diluted valuation shares | 270.6 million (S; Q4 average) | 270.8 million annual average; 270.6 million Q4 average (S) | 271.7 million annual average (S) | Not required for current denominator |
| Identified one-offs | $383 tariff recoveries; net normalization unresolved (S/J) | Same | Litigation, impairment, BJD gain and tax benefits; normalized OP $6,144 and NI $4,956 (D/J) | Patent gain, impairment, separation and BJD loss; normalized OP $9,221 and NI $7,266 (D/J) |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Production & Precision Agriculture | Large tractors, harvesters, cotton/sugarcane, planting, tillage and application equipment; parts, attachments and precision technology. Revenue principally from equipment and lifecycle sales to production-scale growers. | $15,682 (S) | $17,311 (S) | $1,778 segment operating profit (S) |
| Small Agriculture & Turf | Specialty, utility and compact tractors; forage/hay equipment; mowers, utility vehicles and golf equipment; parts and attachments. Sold through dealers and selected mass retailers. | 11,739 (S) | 10,224 (S) | 1,771 (S) |
| Construction & Forestry | Earthmoving, compact construction, forestry and Wirtgen roadbuilding machinery, parts, attachments and jobsite technology. | 13,871 (S) | 11,382 (S) | 1,473 (S) |
| Financial Services | Retail and dealer-inventory finance, revolving accounts, leases and extended warranties; earns financing spreads and lease income while taking credit/residual risk. | 5,502 (S) | 5,821 (S) | 1,129 (S) |
| Other revenue and corporate/reconciling items, unallocated | Other external revenue plus corporate expenses, external interest, foreign exchange and non-service pension items not assigned to segments. | 910 (S) | 946 (S) | Not a segment operating-profit row; net pretax reconciling items were **+$293** (S) |
| **Total** |  | **$47,704 (S)** | **$45,684 (S)** | **$6,151 segment operating profit (S)** |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Dealer, parts and field-service network tied to the installed fleet | Equipment operations | Customer captivity | Uptime support, parts availability, trade-in knowledge and local service encourage repeat equipment, parts, upgrade and financing purchases. | About 2,050 independent U.S./Canada dealer locations, distribution in 100+ countries, centralized parts logistics, trained technicians and an installed fleet accumulated over decades. | Dealer economics or coverage deteriorate; competitors match support; open repair/interoperability makes switching materially easier. FTC settlement weakens diagnostic exclusivity but not physical service capacity. | Structural |
| Integrated machine, precision and Operations Center workflow | PPA/SAT; extending into CF | Strategic position | Can improve customer productivity and make machines, data, attachments and workflow tools more valuable together than separately. | Embedded hardware/software, machine telemetry, agronomic/jobsite workflow integration, dealer support and continuing R&D. | Customers do not pay or engage; interoperability or data rules commoditize the platform; rivals provide equal cross-brand workflow. Paid digital economics are not separately disclosed. | Outcome-dependent |
| Manufacturing, engineering and distribution scale | Whole equipment company | Cost and scale | Spreads $2.36 billion of annual R&D, emissions compliance, factories, purchasing and global parts infrastructure over $41.3 billion of equipment sales. | Capital-intensive product breadth, engineering capability, supplier relationships, factories and distribution infrastructure. | Prolonged underutilization erodes fixed-cost advantage, or competitors achieve equivalent scale/technology at lower cost. Deere does not disclose direct per-unit cost advantage. | Structural |
| Captive finance integrated with equipment dealers and collateral | Whole company/Financial Services | Strategic position | Reduces retail and dealer-inventory purchase friction, supports promotional financing and captures finance income. | Dealer-originated flow, equipment collateral and resale knowledge, diversified funding programs and large servicing infrastructure. | Funding-cost advantage disappears, credit/residual losses overwhelm spread, or banks and independent lessors disintermediate Deere. | Structural |
| Patent, trademark, trade-secret and engineering know-how portfolio | Equipment operations | Legal and regulatory position / scarce know-how | Protects selected precision, control, automation and machine technologies and supports differentiated products. | Continuing patent filings, trade secrets, engineering teams and product-integration knowledge. Deere states that no business depends on one patent or family. | Patent expiry, successful design-arounds, invalidation, employee/knowledge loss, or technology shifts outside Deere’s competence. | Time-boxed for individual rights; outcome-dependent for the replenished portfolio |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Is large agriculture at a durable replacement-cycle inflection or merely stabilizing after the 2023 peak? | PPA FY2026 sales fell 9%; U.S. tractor and combine units remained down through October, while Deere’s FY2027 outlook assumes U.S./Canada large-ag industry growth of 5–15%. | Retail orders, dealer and used-equipment inventory, combine/large-tractor utilization and age, farm cash receipts, commodity/input-price economics, and several quarters of retail share data. |
| How much of Deere’s precision platform becomes recurring, high-margin revenue rather than bundled equipment functionality? | Deere describes expanding digital engagement and bundled technology but does not disclose paid users, software revenue, attachment rates, churn or per-acre economics. | Audited disclosure of recurring digital/precision revenue, paid attachment and renewal rates, engaged acres, customer savings, and segment contribution margin. |
| Are FY2026 margins structurally improved after removing tariff timing and cycle mix? | Segment operating profit rose only 2% on 4% revenue growth and included $383 million of tariff recoveries; PPA profit fell sharply, while SAT and CF improved. | A full FY2026 10-K tariff reconciliation, normal-cycle volume/mix bridges, warranty and incentive disclosures, and margins through a recovery without one-time recoveries. |
| Can CF convert its growth and Tenna acquisition into attractive incremental margin? | FY2026 CF sales rose 22% and profit 43%, but Q4 sales rose 12% while profit fell 3% because production, SA&G and R&D costs increased. Tenna cost $439 million. | Organic versus acquired revenue, Tenna revenue/earnings, backlog conversion, price-cost bridges and post-integration return on invested capital. |
| Will Financial Services remain a support and profit advantage through the cycle? | The segment carries $49.2 billion of net financing receivables; Q4 earnings fell on weaker spreads, lower portfolio and higher credit provision. FY2025 non-performing and allowance ratios had risen. | Quarterly net financing spread, funding duration, delinquency/vintage loss data, lease residual outcomes and stress losses under weaker used-equipment prices. |
| How much service and parts economics will migrate away from authorized dealers under the FTC order? | The ten-year order requires equivalent repair resources for farmers and independents, removing an element of diagnostic exclusivity. Physical dealer coverage, parts stock and trained service capacity remain. | Independent-tool adoption, dealer service and parts revenue/margins, repair turnaround times, pricing changes and evidence of customer switching. |
| What are Deere’s actual category market shares and movements? | Deere names competitors and reports retail comparisons selectively, but its filings do not disclose precise category shares; available AEM data describe the industry, not Deere. | Audited or regulator/industry unit data by category and region with Deere and competitor shares, dealer inventories and price/mix separated. |