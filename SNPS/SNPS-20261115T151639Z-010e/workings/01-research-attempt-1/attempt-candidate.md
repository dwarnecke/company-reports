# Synopsys, Inc. (SNPS) — research-stage report

All amounts are USD millions unless stated otherwise. Labels used throughout:

- **Sourced fact (S):** directly reported by a primary source.
- **Derived (D):** calculated from cited filing inputs.
- **Judgment (J):** an analytical classification or estimate, not a reported fact.

The reproducible decimal-arithmetic workbook is [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/SNPS/SNPS-20261115T151639Z-010e/workings/01-research-baseline.ps1:1). Its control calculation confirms `0.1 + 0.2 = 0.3`.

No prior-stage research document was available to correct. This report does not use market quotations, analyst targets, consensus estimates, reverse DCF results, valuation outcomes or outcome probabilities.

## Valuation date and security

**Valuation date:** November 15, 2026, obtained from PowerShell `Get-Date` as `2026-11-15T09:30:42-06:00`.

**Security:** common stock, $0.01 par value, of **Synopsys, Inc.**, traded as **SNPS** on the **Nasdaq Global Select Market**. Synopsys has one publicly traded common class; each share carries one vote. The latest filing cover reported 191,636,646 shares outstanding on August 24, 2026. [S1]

The latest published financial statements are for the nine months ended July 31, 2026. Fiscal 2026 ended October 31, but Synopsys said results would not be published until December 8, 2026. Therefore, this report does not treat the elapsed fourth quarter as reported fact. [S18]

## Baseline financial inputs

### Trailing twelve months

TTM is FY2025 plus nine months FY2026 less nine months FY2025. The required table appears again at the end.

| Line | Calculation | TTM | Classification |
|---|---:|---:|---|
| Revenue | 7,054.178 + 7,161.605 − 4,799.318 | **9,416.465** | D |
| Net income attributable to Synopsys | 1,332.220 + 627.863 − 883.524 | **1,076.559** | D |
| D&A | 660.430 + 1,362.021 − 211.307 | **1,811.144** | D |
| Capital expenditure | 169.454 + 156.089 − 134.908 | **190.635** | D |
| Narrow working-capital investment | −92.035 + (−167.460) − (−69.743) | **−189.752** | D; negative is a cash source |
| Stock compensation expense | 893.294 + 712.631 − 655.909 | **950.016** | D |
| CFO, diagnostic only | 1,518.608 + 2,298.603 − 878.870 | **2,938.341** | D |

Sources are the consolidated statements of operations and cash flows in the latest 10-K and 10-Q. [S1][S2]

“Narrow working-capital investment” is the negative of the cash-flow-statement changes in receivables, inventory, prepaid/current assets, accounts payable/accruals and deferred revenue. It excludes the broad “other long-term assets” line. Adding that line produces an expanded operating-investment sensitivity of **−10.865**, versus narrow working-capital investment of **−189.752**. Other long-term assets include capitalized contract costs but are not limited to them, so the expanded figure is a sensitivity, not a precise measure of identified reinvestment. [S1][S2]

### Owner-cash bridge

The required owner-cash definition produces:

| Bridge | TTM amount |
|---|---:|
| Net income attributable to common | 1,076.559 |
| Plus D&A | 1,811.144 |
| Less capex | (190.635) |
| Less narrow working-capital investment | **+189.752** |
| Plus net borrowing | **(4,324.784)** |
| Mechanical owner cash before other identified reinvestment | **(1,437.964)** |
| Sensitivity using expanded operating investment | **(1,616.851)** |

All values are D. Net borrowing is debt issuance less repayments, calculated from the same TTM construction. It is exceptionally negative because the Ansys term-loan financing entered the prior comparative period and the subsequent repayment entered the current period. This is financing activity, not a normalized operating run rate.

SBC is already expensed in net income and is therefore not added back. Acquired-intangible amortization is included in D&A; whether later stages normalize it must be decided explicitly rather than treating all amortization as automatically non-recurring.

### Five-year operating history

| Fiscal year | Gross margin | Operating margin | D&A/revenue | Capex/revenue | Narrow WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 79.50% | 17.48% | 4.84% | 2.23% | −8.01% | 8.21% |
| 2022 | 79.07% | 22.87% | 4.49% | 2.69% | −0.79% | 9.03% |
| 2023 | 80.62% | 23.94% | 3.67% | 3.50% | 6.61% | 9.65% |
| 2024 | 79.68% | 22.13% | 4.55% | 2.25% | 6.02% | 10.74% |
| 2025 | 76.98% | 12.97% | 9.36% | 2.40% | −1.30% | 12.66% |

All ratios are D from [S2][S3]. FY2021-22 include the subsequently divested Software Integrity business. FY2023-25 revenue and operating income are presented on the later continuing-operations basis. Disclosed Software Integrity D&A and capex were removed from FY2023-24; its working-capital movements could not be isolated.

The history shows:

- Gross margin was near 79%-81% before falling to 77.0% in FY2025, partly reflecting acquired Ansys and hardware/product mix.
- GAAP operating margin fell much more sharply in FY2025 because of acquisition costs, acquired-intangible amortization and regulatory divestitures.
- SBC/revenue rose each year, from 8.2% to 12.7%. That is an economic cost borne by shareholders.
- Working capital is volatile because of large negotiated contracts, billings, deferred revenue and collection timing. A one-year cash release should not be projected mechanically.

### Current management guidance—not forecast assumptions

| Management measure | FY2026 latest guidance | FY2027 initial framework |
|---|---:|---:|
| Revenue | $9.690-$9.740bn | $11.1-$11.2bn |
| GAAP operating margin | about 10.4% midpoint | about 20.7% midpoint |
| Non-GAAP operating margin | about 41.5% | about 44% |
| Diluted shares | 192-194m | 190-192m |
| Operating cash flow | about $2.8bn | about $3.6bn |
| Free cash flow | about $2.6bn | about $3.1bn |
| Capex | about $225m | about $500m |

FY2026 guidance includes approximately $2.98 billion of Ansys revenue and estimated divestiture effects of $110 million from optics/PowerArtist and $40 million from Processor IP. [S5] The FY2027 and FY2030 statements are management targets, not baseline facts or forecast assumptions. [S6]

## One-offs and normalization inventory

| Period | Item and financial-statement line | Amount | Treatment |
|---|---|---:|---|
| FY2021 | Restructuring, operating expenses | 33.405 | S; potentially normalizable |
| FY2022 | Restructuring, operating expenses | 12.057 | S; potentially normalizable |
| FY2023 | Restructuring | 77.0 total: 53.1 continuing operations and 23.9 discontinued Software Integrity | S |
| FY2024 | OpenLight intangible impairment, cost of revenue | 53.5 | S; non-cash impairment |
| FY2024 | Strategic-investment gain, other income | 55.077 | S |
| FY2024 | Building-sale gain, other income | 1.906 | S |
| FY2024 | Software Integrity sale gain, discontinued operations | 868.830 | S |
| FY2024 | Ansys transaction costs, primarily G&A | 161.8 | S |
| FY2024 | Bridge-financing amortization, interest expense | 33.677 | S |
| FY2025 | Ansys transaction costs, operating expenses | 267.1 | S |
| FY2025 | Regulatory divestiture gain, other income | 548.9 | S |
| FY2025 | Associated divestiture expenses, operating expenses | 32.6 | S |
| FY2025 | Software Integrity gain true-up, discontinued operations | (8.299) reduction | S |
| FY2025 | Building-sale gain, other income | 51.385 | S |
| FY2025 | Strategic-investment loss, other expense | 3.635 | S |
| FY2025 | Bridge-financing amortization, interest expense | 41.996 | S |
| 9M FY2026 | Processor IP divestiture gain, other income | 425.4 | S |
| 9M FY2026 | Processor IP divestiture expenses, operating expenses | 44.9 | S; subset of acquisition/divestiture costs |
| 9M FY2026 | Restructuring, operating expenses | 236.340 | S |
| TTM | Acquisition/divestiture operating costs | 98.166 | D |
| TTM | Net divestiture-gain cash-flow adjustment | 896.870 | D from exact filing amounts |
| TTM | Acquired-intangible amortization | 1,615.482 | D; recurring acquisition consequence, not automatically a one-off |

Sources: restructuring, acquisition, divestiture and other-income notes in [S1][S2][S3]. The rounded gross divestiture gains of $974.3 million less rounded direct costs of $77.5 million equal $896.8 million; the filing-based cash-flow reconciliation using unrounded amounts is $896.870 million.

The current restructuring program is expected to cost approximately $425-$500 million in total and run into FY2027. That makes the remaining charge economically relevant even though the exact later-stage normalization should distinguish cash severance, continuing savings and execution damage. [S1]

## Balance sheet, debt and shares

### Cash and excess assets

At July 31, 2026:

- Cash: **$3,606.286 million**.
- Short-term investments: **$1.383 million**.
- Restricted cash: **$4.490 million**, excluded from excess assets.
- Approximately $1.7 billion of cash was held by foreign subsidiaries; the filing does not identify a separate amount that is legally trapped. [S1]

I use a **$1.5 billion minimum operating-cash balance (J)**. Synopsys held roughly $1.4 billion of cash before Ansys in FY2021-23, while the combined company is now substantially larger and has a $1 billion note maturity in FY2027. The resulting excess cash and investments are:

`$3,606.286 + $1.383 − $1,500.000 = $2,107.669 million (D)`

Every $500 million change in the operating-cash judgment changes excess assets dollar for dollar.

### Debt and maturities

| Instrument | Face principal | Coupon | Due |
|---|---:|---:|---|
| Senior notes | 1,000 | 4.55% | April 2027 |
| Senior notes | 1,000 | 4.65% | 2028 |
| Senior notes | 2,000 | 4.85% | 2030 |
| Senior notes | 1,500 | 5.00% | 2032 |
| Senior notes | 2,400 | 5.15% | 2035 |
| Senior notes | 2,100 | 5.70% | 2055 |

Senior-note carrying amount was $9,926.911 million. Including other borrowings, total short- and long-term debt was **$10,037.360 million**. [S1]

Contractual principal maturities reported in the latest filing were:

| Period | Principal |
|---|---:|
| Remainder FY2026 | 11.057 |
| FY2027 | 1,024.848 |
| FY2028 | 1,024.848 |
| FY2029 | 24.848 |
| FY2030 | 2,024.848 |
| 2031 and later | 6,000.000 |
| Total | 10,110.449 |

The $4.3 billion acquisition term loan was fully repaid and terminated in July 2026. No revolving-credit balance was outstanding, and Synopsys reported covenant compliance. [S1]

Debt less the defined excess cash is **$7,929.691 million (D)**. A later valuation must count debt and excess cash only once and must not also capitalize the historic acquisition financing separately.

### Diluted share count

The best-supported valuation-date estimate is **190.685 million diluted shares (J/D)**:

`191.636646m August 24 cover shares − 1.735m October ASR initial delivery + 0.783m latest-quarter common-equivalent dilution = 190.684646m`

Synopsys entered a $1 billion accelerated repurchase on October 5, initially receiving 1.735 million shares. Final settlement, based on volume-weighted prices, was due by January 5, 2027 and was unknown on the valuation date. [S7] The estimate cross-checks against management’s FY2027 guide of 190-192 million diluted shares. It can still change with final ASR settlement and post-August employee issuances.

## Company investigation

### Business model and revenue mechanics

Synopsys now combines three principal product families, reported in two segments. [S1][S2]

**Design Automation segment**

- Electronic design automation software helps customers design and verify integrated circuits.
- Ansys simulation and analysis software, acquired July 17, 2025, is included in this segment.
- EDA and Ansys software commonly use time-based, subscription or network licenses. Traditional EDA time-based licenses generally span two to three years, with revenue recognized ratably when the license and support are bundled.
- Hardware-assisted verification is sold or leased. Hardware revenue is more upfront, carries lower gross margin and requires inventory and sole-source components.
- Ansys products use subscription and perpetual-license-plus-maintenance structures.
- Pricing depends on product mix, licensed copies, term, support, customer scale and negotiated portfolio arrangements. Some contracts contain hundreds of products, making allocation and timing material audit issues.

**Design IP segment**

- Customers license non-exclusive IP for specific semiconductor designs.
- Economics combine per-design license/customization fees with support and, in some contracts, royalties based on customers’ later product sales.
- IP-license revenue is generally recognized when control transfers; support is recognized over time and royalties when the customer’s relevant sales occur.
- Because each design win can be a new decision and the rights are non-exclusive, an earlier IP sale does not automatically lock in the next design.

**Customers**

EDA and Design IP customers are semiconductor and electronics companies. Simulation customers also span aerospace, automotive, energy, industrial equipment, materials, healthcare and construction. Sales are predominantly direct, with additional channel distribution for simulation products. [S2]

The few operating drivers that matter most are:

1. Licensed-seat/copy volume, product mix, renewal rates and pricing.
2. The timing of large upfront license and hardware acceptances.
3. IP design wins, delivery/customization milestones and end-product royalties.
4. Ansys subscription and perpetual/support mix.
5. R&D, sales and support labor costs.
6. Hardware volume, inventory and supplier economics.
7. Receivable collection, billings and deferred revenue.
8. SBC, acquired-intangible amortization and restructuring.
9. Debt interest and repayment.
10. Capex, which management expects to step up materially in FY2027.

Backlog was $10.9 billion at July 31, 2026, including a $1.9 billion non-cancellable flexible spending agreement. Excluding that agreement, approximately 49% was expected within 12 months and most of the remainder during the following three years. Future IP royalties are generally excluded. Backlog therefore supplies visibility but is not itself a barrier to competition. [S1]

### Unit economics and capital intensity

Synopsys does not disclose a standardized seat, contract or customer unit, and bespoke portfolio contracts make customer-level unit economics unavailable. The best reported proxies are segment revenue and adjusted segment operating income:

| Metric | FY2025 | FY2024 |
|---|---:|---:|
| Design Automation adjusted segment margin | 41.7% | 38.7% |
| Design IP adjusted segment margin | 23.9% | 38.3% |
| Consolidated GAAP operating margin | 13.0% | 22.1% |

The segment measure excludes acquired-intangible amortization, SBC, restructuring and acquisition/divestiture costs. It should not be confused with GAAP profitability. [S2]

Design IP’s deterioration is notable: FY2025 revenue fell 8.1% and adjusted operating income fell 42.6%; in the first nine months of FY2026, revenue was still about 1% lower and adjusted operating income about 17% lower year over year. Management attributed pressure partly to a major foundry customer and design-start timing. [S1][S2]

Reported capex has historically been only 2%-4% of revenue, but R&D is the larger economic reinvestment. FY2025 R&D was $2.479 billion, or 35.1% of revenue. Most is expensed, so conventional accounting returns understate the internally created technical asset while acquisition goodwill and intangibles remain capitalized.

Segment assets are not disclosed, preventing a defensible segment ROIC calculation. The Ansys acquisition cost **$34.858 billion**, equal to **13.70 times** Ansys’s FY2024 revenue of $2.545 billion. Ansys’s standalone FY2024 operating margin was 28.2%. Purchase accounting initially recorded $23.461 billion of goodwill and $12.990 billion of identifiable intangibles. The holding period is too short to establish the acquisition’s return on invested capital. [S1][S4]

### Industry structure and competitive position

The EDA industry is highly concentrated but is composed of narrower tool markets rather than one uniform market. The European Commission’s Ansys investigation supplied useful 2023 worldwide revenue-share ranges: [S8]

| Product market | Synopsys | Cadence | Siemens | Other material rivals |
|---|---:|---:|---:|---|
| Simulation verification | 30%-40% | 30%-40% | 20%-30% | Small remainder |
| Debug verification | 70%-80% | 10%-20% | 10%-20% | Small remainder |
| Hardware-assisted verification | 40%-50% | 40%-50% | 10%-20% | Small remainder |
| Circuit simulation | 30%-40% | 30%-40% | 5%-10% | MathWorks 10%-20% |
| Characterization | 40%-50% | 40%-50% | 10%-20% | Small remainder |
| Ansys HFSS electromagnetic simulation | 50%-60% | 30%-40% | — | Keysight 10%-20%; Dassault 0%-5% |

The Commission also reported an 80%-90% 2023 share for Synopsys PrimeTime timing analysis, while identifying strong incumbent positions for Cadence Innovus in place-and-route and Siemens Calibre in physical verification. These are product-market shares, not company-wide market shares.

Customers commonly use five to twenty tools, select best-in-class products from several vendors and depend on tool interoperability. The Commission found open or industry-standard formats and customer pressure sufficient to constrain foreclosure after the merger. Thus, concentrated shares coexist with multi-vendor purchasing and meaningful buyer power. [S8]

Competitor economics provide imperfect but useful context:

- Cadence reported FY2025 revenue of $5.297 billion, a 28.2% GAAP operating margin and R&D equal to 33.4% of revenue. Its mix was approximately 70% core EDA, 14% IP and 16% systems. [S13]
- Siemens Digital Industries reported FY2025 revenue of €17.788 billion, including €6.174 billion of software, and a 14.9% segment profit margin. It does not disclose EDA as a standalone P&L, so this margin is not directly comparable. [S14]
- Additional competitors and substitutes include Keysight, Dassault Systèmes, MathWorks, Arm, customer-developed tools, specialist vendors and open-source tools.

The economic structure is therefore an oligopoly in several advanced-design categories, but not a single-vendor closed system. Entry barriers are greatest where new tools must support complex customer models, advanced foundry processes, existing design data and high-stakes verification.

### Customers and bargaining power

One unnamed customer represented 12.6% of FY2024 revenue and 13.5% of FY2023 revenue; no customer exceeded 10% of year-end receivables in FY2024 or FY2025. No FY2025 revenue customer exceeded the disclosure threshold. [S2]

Customer power is substantial because:

- Large semiconductor companies negotiate portfolio-wide, multi-year agreements.
- Many combine tools from Synopsys, Cadence and Siemens.
- A major foundry customer materially affected Design IP performance.
- Product compatibility and foundry qualification constrain vendors but also allow customers to demand interoperability.
- Advanced customers can develop some internal tools.

Switching still carries cost where customers have embedded scripts, models, verification environments, trained engineers and qualified design flows. The evidence supports product-specific retention, not universal customer captivity.

China supplied $706.951 million, or **9.87%**, of 9M FY2026 revenue, down from $578.742 million, or **12.06%**, in the comparative period. Export restrictions were imposed and then rescinded in 2025, demonstrating that government action can interrupt design starts and access even when underlying demand exists. [S1]

### Suppliers and partners

Certain hardware-assisted verification products depend on a sole supplier for important components. This supplier dependence, hardware inventory and longer acceptance cycles reduce bargaining power and increase execution risk in that product line. [S2]

Foundries and ecosystem partners are important because tool certification against advanced manufacturing processes makes products usable in customer flows. TSMC’s EDA Alliance lists Synopsys alongside Cadence, Siemens and other partners and shows all three participating in advanced-node enablement. Certification is commercially necessary, but it is shared rather than exclusive. [S12]

NVIDIA’s $2 billion private placement, Amazon’s multi-year IP agreement and other strategic relationships provide capital or commercial validation. They are not exclusive inputs unavailable to rivals and therefore are not classified as moats. [S1][S19]

### Management, incentives and capital allocation

Sassine Ghazi has been CEO since January 2024 and has worked at Synopsys since 1998. Shelagh Glaser is CFO. Mike Ellow, formerly of Siemens EDA, became chief revenue officer in November 2025. [S17]

The FY2025 cash incentive was based equally on revenue and non-GAAP operating margin, with a 74.5% resulting corporate factor. The long-term plan added relative total shareholder return and shifted toward three-year performance awards. No explicit ROIC, acquisition-return or debt-reduction measure was identified in the disclosed core metrics; that absence is a governance judgment, not a filing violation. [S15]

Capital allocation record:

- Repurchases were $753.1 million in FY2021, approximately $1.135 billion in FY2022 and $1.161 billion in FY2023: **$3.049 billion combined (D)**.
- No repurchases occurred in FY2024-25 while the Ansys transaction was pending.
- Synopsys repurchased $300 million in 9M FY2026 and entered the $1 billion October 2026 ASR.
- No common dividend is paid.
- Acquisitions before Ansys consumed approximately $296 million in FY2021, $422 million in FY2022, $298 million in FY2023 and $159 million in FY2024.
- Ansys used approximately $17.6 billion of cash and $17.1 billion of stock.
- Divestiture proceeds included the Software Integrity business, regulatory divestitures and Processor IP.
- Management’s long-term framework contemplates returning up to 50% of free cash flow, but that is a target rather than an obligation. [S1][S2][S3][S6]

The record shows strong historic cash generation and willingness to repurchase stock, but the Ansys acquisition transformed the balance sheet and remains unproven on returns.

### Governance and ownership

Synopsys has no controlling shareholder or dual-class structure. The post-meeting board was expected to be approximately 80% independent, with an independent lead director. [S15]

The latest proxy’s institutional ownership data were already stale: it listed Vanguard at 7.1% and BlackRock at 6.2% using positions dated in 2023. Those figures should not be treated as valuation-date holdings. The proxy listed CEO Ghazi with approximately 0.201 million shares and founder/executive chair Aart de Geus with approximately 0.590 million, also subject to the proxy’s record dates. [S15]

Synopsys entered a cooperation agreement with Elliott Investment Management and appointed Jesse Cohn to the board effective June 2026. Elliott’s permitted beneficial ownership was capped at 4.9% and broader economic exposure at 7.5% under the agreement. [S16]

KPMG issued clean opinions on the FY2025 statements and internal controls. The control audit excluded Ansys because it was newly acquired; Ansys represented approximately 21% of consolidated assets and 11% of FY2025 revenue. Revenue allocation for complex contracts and valuation of Ansys acquired intangibles were critical audit matters. No material weakness was disclosed, but the acquisition-control exclusion remains an integration gap to monitor. [S2]

A former Ansys CEO who joined Synopsys’s board had separation-related compensation disclosed in the proxy. No broader material related-party pattern was identified. [S15]

### Litigation and regulation

The principal exposures are:

1. **Merger remedies.** US regulators required divestiture of overlapping optical, photonic and RTL power-analysis businesses. The FTC approved its final divestiture order in October 2025. [S9][S10]

2. **Chinese behavioral conditions.** SAMR required Synopsys to honor existing Chinese contracts and service terms, avoid tying or discriminatory renewals, maintain industry-standard formats and continue interoperability arrangements. The behavioral provisions run for ten years from July 14, 2025, or approximately through July 14, 2035. They directly constrain attempts to extract closed-ecosystem economics in China. [S11]

3. **Export controls.** Restrictions affecting China can prevent product delivery, delay design starts or require licenses. The 2025 imposition and later rescission demonstrate abrupt policy risk. [S1][S2]

4. **Securities litigation.** Putative securities cases were consolidated. The latest 10-Q said the consolidated complaint was due September 23, 2026, Synopsys’s response was due November 4, and related derivative litigation was stayed. No accrual or reasonably estimable loss was disclosed. A secondary docket mirror indicates defendants later filed a dismissal motion, but no primary-source ruling was located by the valuation date; liability therefore remains unresolved rather than established. [S1][S24]

5. **FTC process criticism.** An FTC commissioner—not the Commission as an adjudicative body—accused the transaction parties and counsel of bad faith concerning divestiture timing and referred to possible civil-penalty authority. No penalty or formal violation was located. This is a governance/compliance warning, not an adjudicated liability. [S23]

No other material proceeding requiring a quantified reserve was disclosed in the latest 10-Q.

### Outside views used only as leads

Practitioner discussions describe commercial EDA licenses and compute as expensive for small chip-design teams and report that open-source tools such as OpenROAD, xschem and KLayout can cover parts of the workflow but often lack the qualified PDK support and integrated commercial service expected in advanced professional flows. These posts are self-selected and unverified; the Commission and TSMC evidence, rather than the anecdotes, supports the conclusion about qualification and interoperability. [S20][S21]

Trade reporting cited employee posts describing restructuring and integration anxiety following Ansys. Employee sentiment was not independently verifiable. The filings confirm the restructuring charges and timetable but not the anecdotal morale claims. [S22]

No sell-side rating, price target or consensus estimate entered any assumption or classification.

## Source register

All sources were retrieved November 15, 2026, approximately 09:16-09:40 CST.

- **S1 — Synopsys, Inc., “Quarterly Report on Form 10-Q for the quarter ended July 31, 2026.”** Cover; Part I, Item 1, statements of operations, balance sheets and cash flows; Notes 2, 4, 6, 7, 9, 10 and 15; Part I, Item 2; Part II, Item 1. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm).
- **S2 — Synopsys, Inc., “Annual Report on Form 10-K for the fiscal year ended October 31, 2025.”** Cover; Part I, Items 1 and 1A; Part II, Items 7 and 8; Notes 2, 4, 6-8, 12, 13, 15 and 18; KPMG reports and critical audit matters. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm).
- **S3 — Synopsys, Inc., “Annual Report on Form 10-K for the fiscal year ended October 31, 2022.”** Part II, Items 7 and 8; consolidated statements of income and cash flows; restructuring and repurchase notes. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000088324122000017/snps-20221031.htm).
- **S4 — Ansys, Inc., “Annual Report on Form 10-K for the year ended December 31, 2024.”** Part II, Item 8, statements of income and revenue notes. [SEC filing](https://www.sec.gov/Archives/edgar/data/1013462/000101346225000009/anss-20241231.htm).
- **S5 — Synopsys, “Synopsys Posts Financial Results for Third Quarter Fiscal Year 2026.”** FY2026 guidance table and divestiture assumptions. [Company release](https://investor.synopsys.com/news/news-details/2026/Synopsys-Posts-Financial-Results-for-Third-Quarter-Fiscal-Year-2026/default.aspx).
- **S6 — Synopsys, “Synopsys Details Growth Strategy and Long-term Financial Model at 2026 Investor Day.”** FY2027 outlook and FY2030 long-term model. [Company release](https://investor.synopsys.com/news/news-details/2026/Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day/default.aspx).
- **S7 — Synopsys, Inc., October 5, 2026 Form 8-K.** Item 8.01 and Exhibit 99.1, $1 billion ASR, initial delivery and settlement terms. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000119312526413359/d830308d8k.htm).
- **S8 — European Commission, “Case M.11481 — Synopsys/Ansys.”** Tables 24-27 and 33-34; paragraphs 524-530 and foreclosure/interoperability analysis. [Commission decision PDF](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=celex%3A32025M11481).
- **S9 — US Federal Trade Commission, “In the Matter of Synopsys, Inc. and Ansys, Inc., Complaint.”** Paragraphs 10-19, overlapping product markets, shares, switching costs and entry requirements. [FTC complaint PDF](https://search.ftc.gov/system/files/ftc_gov/pdf/2410059synopsysansyscomplaint.pdf).
- **S10 — US Federal Trade Commission, “FTC Approves Final Divestiture Order in Synopsys/Ansys Deal.”** Final remedy status. [FTC release](https://www.ftc.gov/news-events/news/press-releases/2025/10/ftc-approves-final-divestiture-order-synopsys-ansys-deal).
- **S11 — State Administration for Market Regulation, conditional approval of Synopsys/Ansys.** Remedy conditions, interoperability, contracting and ten-year duration. [SAMR decision, Chinese](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2025/art_6e9724001cf04f778f76346c223a423f.html).
- **S12 — Taiwan Semiconductor Manufacturing Co., “EDA Alliance.”** Alliance members and advanced-node certifications, including Cadence, Siemens and Synopsys. [TSMC OIP page](https://www.tsmc.com/english/dedicatedFoundry/oip/eda_alliance).
- **S13 — Cadence Design Systems, Inc., “2025 Annual Report on Form 10-K.”** Statements of operations and revenue/product-mix notes. [SEC filing](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm).
- **S14 — Siemens AG, “Annual Report 2025.”** Page 8, Digital Industries revenue, software revenue, profit and margin. [Siemens report PDF](https://assets.new.siemens.com/siemens/assets/api/uuid:428ea18a-e7ab-4f93-a160-33908f1c3540/Siemens-Annual-Report-2025.pdf).
- **S15 — Synopsys, Inc., 2026 proxy statement.** Corporate governance, beneficial ownership, related parties, incentive metrics and executive holdings. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000088324126000007/snps-20260219.htm).
- **S16 — Synopsys, Inc., board cooperation Form 8-K.** Board appointment and Elliott cooperation agreement, ownership and standstill conditions. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000119312526241920/d96543d8k.htm).
- **S17 — Synopsys, management biographies and “Synopsys Appoints Mike Ellow as Chief Revenue Officer.”** Current leadership roles and employment histories. [Management page](https://www.synopsys.com/company/management-team.html); [CRO release](https://news.synopsys.com/2025-11-19-Synopsys-Appoints-Mike-Ellow-as-Chief-Revenue-Officer).
- **S18 — Synopsys, “Synopsys Announces Earnings Release Date for Fourth Quarter and Fiscal Year 2026.”** December 8, 2026 publication date. [Company release](https://investor.synopsys.com/news/news-details/2026/Synopsys-Announces-Earnings-Release-Date-For-Fourth-Quarter-and-Fiscal-Year-2026/default.aspx).
- **S19 — Synopsys and Amazon, “Strategic Multi-year IP Agreement for Custom Silicon Collaboration.”** Nature and stated size of the relationship. [Company release](https://investor.synopsys.com/news/news-details/2026/Synopsys-and-Amazon-Announce-Strategic-Multi-year-IP-Agreement-for-Custom-Silicon-Collaboration-Also-Extends-to-Cloud-and-AI-Powered-Engineering/default.aspx).
- **S20 — r/chipdesign, “Startup EDA cost.”** Practitioner anecdotes on license and compute costs; unverified. [Discussion](https://www.reddit.com/r/chipdesign/comments/1jen7o9/startup_eda_cost/).
- **S21 — r/ECE, “What are some good open source EDA tools?”** Practitioner discussion of open-source substitutes and limitations; unverified. [Discussion](https://www.reddit.com/r/ECE/comments/1bny2y9/what_are_some_good_open_source_eda_tools/).
- **S22 — ITPro, “Synopsys layoffs: Ansys merger restructuring.”** Trade-reporting summary of layoffs and self-reported employee reactions. [Article](https://www.itpro.com/business/synopsys-layoffs-ansys-merger-restructuring).
- **S23 — FTC Commissioner Mark Meador, statement concerning Synopsys/Ansys.** Commissioner’s compliance criticism and civil-penalty discussion; not an adjudicated Commission finding. [FTC statement PDF](https://search.ftc.gov/system/files/ftc_gov/pdf/meador-synopsys-statement.pdf).
- **S24 — Docket Nexus, Synopsys party docket index.** Secondary index showing post-10-Q consolidated complaint and dismissal motion; no merits ruling verified. [Docket index](https://docketnexus.com/party/synopsys-inc/).

## Required concluding tables

### Baseline

| Line | Latest fiscal year FY2025 | Current YTD 9M FY2026 | Prior-year YTD 9M FY2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 7,054.178 | 7,161.605 | 4,799.318 | **9,416.465** |
| Net income attributable | 1,332.220 | 627.863 | 883.524 | **1,076.559** |
| D&A | 660.430 | 1,362.021 | 211.307 | **1,811.144** |
| Capex | 169.454 | 156.089 | 134.908 | **190.635** |
| Narrow working-capital investment | −92.035 | −167.460 | −69.743 | **−189.752** |
| SBC expense | 893.294 | 712.631 | 655.909 | **950.016** |
| CFO, diagnostic only | 1,518.608 | 2,298.603 | 878.870 | **2,938.341** |

Negative working-capital investment denotes a cash source. All TTM values are D from [S1][S2].

### Segments

| Segment | Revenue, FY2025 | Revenue, FY2024 | Operating income, FY2025 | Operating income, FY2024 |
|---|---:|---:|---:|---:|
| Design Automation | 5,302.340 | 4,221.122 | 2,213.526 | 1,631.885 |
| Design IP | 1,751.838 | 1,906.314 | 419.325 | 730.174 |
| Unallocated reconciling costs | — | — | (1,717.924) | (1,006.348) |
| Consolidated | **7,054.178** | **6,127.436** | **914.927** | **1,355.711** |

Segment income is Synopsys’s adjusted segment measure; unallocated costs reconcile it to GAAP operating income. [S2]

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Issued patent portfolio and protected source code/trade secrets | Whole company | Protected IP | Supports licensing economics and impedes direct copying | More than 3,800 issued US/foreign patents, source-code secrecy and copyright; some patent expiries extend through 2044 | Patent expiry or invalidation, successful design-around, trade-secret leakage, or non-infringing substitute; filing says no single right is material | **Structural**: issued rights and trade secrets operate beyond year 10, although individual patents expire |
| Embedded design-flow switching costs | Design Automation | Switching costs and lock-in | Retained demand, renewal resilience and some pricing power | Customer scripts, models, design databases, trained engineers, qualification work, verification history and two-to-three-year licenses make migration costly and risky | Contract expiry plus completed migration; open standards, AI-enabled conversion, customer-developed tools, regulatory interoperability mandates or technology replacement reduce the cost | **Structural**, but eroded by multi-vendor buying and SAMR conditions through 2035 |
| Fixed R&D, validation and support requirements in advanced EDA | Design Automation | Efficient scale and entry deterrence | Spreads high development and advanced-node support costs across a large revenue base and limits full-suite entry | Multi-year capital, specialist engineering, product breadth, customer qualification and foundry validation; concentrated regulator-defined markets demonstrate few scaled suppliers | Open-source/cloud/AI sharply lowers development or validation costs; foundries commoditize interfaces; regulation forces access; or a funded entrant reaches comparable qualification and support | **Structural**, subject to technological and regulatory erosion |

Evidence against durability is significant: customers combine multiple vendors, standards are deliberately interoperable, TSMC certifies several rivals, and SAMR requires continued compatibility. The moats therefore support retention and entry deterrence, not an assumption of a closed ecosystem or unrestricted pricing.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Product quality, silicon accuracy, speed and “AI-powered” features | Product merit unless protected by a separate barrier | Product competitiveness and outcome probability |
| AI, custom-silicon and simulation market growth | Market opportunity that attracts rivals | Demand assumptions and outcome probability |
| Amazon agreement, OpenAI relationship and announced AI products | Contingent or unproven; commercial benefit may exist, but an exclusive barrier is not evidenced | Backlog/revenue evidence and execution probability |
| R&D spending, engineering talent and culture | Capability claim; spending and expertise alone do not prove a rival-inaccessible result | Operating expense, execution risk and product cadence |
| Ansys breadth and cross-selling potential | Cushion/diversification; no demonstrated exclusionary mechanism | Integration economics and outcome probability |
| Cash balance and strategic investors | Cushion or support rivals can obtain | Funding and balance-sheet risk |
| TSMC/foundry certifications | Support rivals can obtain; Cadence and Siemens also participate | Product eligibility and execution risk |
| NVIDIA investment and ecosystem partnerships | Support rivals can obtain; no exclusive scarce input established | Funding, customer validation and concentration risk |
| First-mover position in individual tools | Head start unless locked in by switching costs or IP | Outcome probability |
| Design IP installed base | Result mistaken for cause; licenses are non-exclusive and often design-specific | Repeat-win probability and royalty assumptions |
| Market share, margins, backlog, scale and installed base | Results mistaken for causes; only switching and efficient-scale mechanisms qualify separately | Baseline economics and evidence strength |
| “Network effects” from interoperable flows | Rivals can join the standard and customers deliberately mix tools; each additional user is not shown to increase product value for others | Nowhere as a moat; interoperability affects switching costs |
| Brand and trust | No measured price premium or preference isolated from technical merit and switching | Product-selection evidence if later established |
| Proprietary data advantage | No evidence that exclusive accumulated data improves products in a way rivals cannot replicate | Nowhere unless later evidence establishes access and product effect |
| Structural funding advantage | Synopsys uses ordinary capital markets and acquisition debt; rivals have similar access | Funding risk, not terminal advantage |
| Regulatory approval or reimbursement standing | EDA software has no exclusive regulatory licence or reimbursement status | Compliance and export risk, not a moat |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Does Ansys generate returns commensurate with its $34.858bn purchase price? | Price was 13.70× Ansys FY2024 revenue; purchase accounting created $36.451bn of initial goodwill and identifiable intangibles. Integration is only about 16 months old. [S1][S4] | FY2027-28 organic simulation growth, retention, segment margins, realized cost/cross-sell synergies, cash conversion and any impairment |
| Was Design IP weakness cyclical, customer-specific or structural? | FY2025 revenue fell 8.1% and adjusted segment income fell 42.6%; 9M FY2026 revenue and income remained lower. A major foundry customer and design timing were cited. [S1][S2] | Customer-concentration disclosure, new design wins, royalty growth, segment-margin recovery and evidence on internal/customer alternatives |
| Will AI engineering agents add consumption or cannibalize licensed seats and pricing? | Management has launched partnerships and AI products, but paid usage, incremental ASP and seat effects are not disclosed. [S6][S19] | Paid consumption metrics, renewal/seat data, gross-margin effect and evidence of differentiated proprietary data |
| How durable is China revenue under export controls and behavioral remedies? | China was 9.87% of 9M FY2026 revenue; export restrictions changed abruptly, and SAMR remedies run through July 2035. [S1][S11] | Stable licensing rules, geographic revenue, renewal/pricing disclosures and SAMR compliance reports |
| What is normalized cash conversion after acquisition working-capital and contract-cost movements? | TTM CFO was $2.938bn, but narrow WC supplied $0.190bn and the broad other-long-term-asset line cannot isolate capitalized commissions. [S1][S2] | FY2026 10-K cash flow, contract-cost additions/amortization and a full-year combined-company working-capital cycle |
| What is the final diluted share base after the ASR and ongoing SBC? | Initial ASR delivery is known, final settlement was not; SBC/revenue reached 12.7% in FY2025. [S2][S7] | January 2027 ASR settlement, FY2026 10-K cover count and updated option/RSU dilution |
| Will restructuring savings outweigh employee, sales and roadmap disruption? | $236.3m was charged through July against an expected $425-$500m program; external morale anecdotes are unverified. [S1][S22] | Headcount and operating-expense trajectory, customer retention, product delivery and remaining cash charges |
| Will securities or FTC compliance matters create a material liability? | Securities claims remain unresolved with no accrued or estimable loss; commissioner criticism was not an adjudicated violation and no penalty was located. [S1][S23][S24] | Court ruling or settlement, regulator order, quantified reserve or disclosed penalty |

**Closing finding:** Synopsys has evidenced switching-cost and efficient-scale barriers in advanced Design Automation, but its baseline is presently dominated by the unseasoned Ansys capital commitment, high acquisition amortization, elevated SBC, substantial debt and unresolved Design IP recovery; those facts—not market expectations—are the decisive starting point for the weigh stage.