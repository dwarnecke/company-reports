# PulteGroup, Inc. (NYSE: PHM) — Research foundation

**Valuation date:** November 10, 2026, determined with `Get-Date` at 15:29 CST.

Amounts are USD millions unless stated otherwise.

- **Sourced fact:** directly reported by the cited source.
- **Derived:** reproduced from cited inputs using decimal arithmetic.
- **Judgment:** analytical classification or estimate, not a company-reported fact.
- No market quotation, price target, consensus forecast, or reverse DCF was used.

The reproducible calculations, including a `2 + 2 = 4` decimal-arithmetic test, are in [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/PHM/PHM-20261110T211347Z-7d1a/workings/01-research-baseline.ps1>).

## Security

**Sourced fact:** PHM identifies **PulteGroup, Inc.**, a Michigan corporation. The valued security is its single publicly traded class of **Common Shares, $0.01 par value**, listed on the **New York Stock Exchange under PHM**. The company has authorized preferred shares but none outstanding; there is no dual-class or founder-control structure. [PulteGroup, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), cover page, p.1.

**Best-supported diluted count:** **185.291754 million shares**. This is a **derived point-in-time proxy**, consisting of 184.086754 million common shares outstanding on October 15, 2026, plus the Q3 2026 average diluted-over-basic effect of 1.205 million. The limitation is that treasury-stock dilution is reported as a period average, not at October 15. The latest filing does not provide a better point-in-time fully diluted count. [Q3 2026 10-Q, cover and income statement, pp.1 and 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

## Evidence base

The primary financial record reviewed was:

- [PulteGroup 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm): Item 1, pp.3–7; risks, pp.9–20; MD&A, pp.26–41; financial statements, pp.42–71; Notes 2–4 and 11, pp.52–59 and 65–66.
- [PulteGroup 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241625000007/phm-20241231.htm): financial statements, MD&A, land, segment, insurance, and other-income notes.
- [PulteGroup 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241624000010/phm-20231231.htm): financial statements, pp.41–47; revenue presentation change and comparative history; land, segment, debt, and insurance notes.
- [PulteGroup 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241623000007/phm-20221231.htm): financial statements and accompanying land, segment, debt, and insurance notes.
- [PulteGroup 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241622000007/phm-20211231.htm): financial statements and accompanying notes.
- [PulteGroup Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm): financial statements, pp.3–7; Notes 2–4, pp.11–17; reserves and commitments, pp.20–22; MD&A, pp.24–36; controls and proceedings, pp.40–42.
- [PulteGroup Q3 2026 guidance deck](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf): PDF pp.4, 6–9 and 11.
- [PulteGroup 2026 proxy statement](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm): compensation, pp.34–45; related parties, p.62; ownership, pp.68–69.

All were retrieved or rechecked November 10, 2026 at approximately 15:30 CST.

### Comparability correction

**Sourced fact—not an accounting error:** the original 2021 and 2022 filings reported total revenue of $13,926.882 million and $16,228.995 million. The 2023 filing recast them to **$13,736.995 million and $16,002.979 million** after reclassifying $189.887 million and $226.016 million of closing-cost incentives from home-sale expense to reductions in revenue. The recast series is used below because it is comparable across years. [2023 10-K, revenue-recognition note and comparative income statements, pp.41 and 47](https://www.sec.gov/Archives/edgar/data/822416/000082241624000010/phm-20231231.htm).

## Baseline financial history

### Five-year ratios

All amounts are sourced; all percentages are derived. Working-capital investment includes changes in inventories, payables, customer deposits, and other operating assets and liabilities. Land purchases therefore enter working capital rather than property-and-equipment capex.

| Fiscal year | Revenue | Net income | Home gross margin | Net margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 recast | $13,736.995 | $1,946.320 | 26.81% | 14.17% | 0.51% | 0.53% | 8.51% | 0.27% |
| 2022 recast | $16,002.979 | $2,617.317 | 30.10% | 16.36% | 0.44% | 0.70% | 13.97% | 0.27% |
| 2023 | $16,061.578 | $2,602.372 | 29.29% | 16.20% | 0.50% | 0.57% | 4.24% | 0.30% |
| 2024 | $17,946.950 | $3,083.262 | 28.91% | 17.18% | 0.50% | 0.66% | 9.34% | 0.30% |
| 2025 | $17,311.953 | $2,218.730 | 26.29% | 12.82% | 0.65% | 0.71% | 4.22% | 0.32% |

Sources: respective Forms 10-K, consolidated income and cash-flow statements, homebuilding revenue/cost disclosures, and stock-compensation notes. The cycle is visible: home gross margin peaked in 2022, while working-capital needs fluctuated with land and inventory deployment.

### TTM operating checks

**Derived:** TTM home-sale revenue was $15,451.541 million, home-sale cost $11,631.953 million, and closings 27,796. Therefore:

- Home gross margin: **24.72%**
- Average selling price: **$555,900**
- Home gross profit per closing: **$137,400**

The calculation is FY2025 plus nine months ended September 2026 minus nine months ended September 2025. The three filing inputs for every required baseline line appear in the closing Baseline table.

Working-capital recheck from filing components:

- 9M26: `-[-1,149.355 inventory + 179.718 payables - 127.060 customer deposits + 244.207 other operating changes] = $852.490 million`.
- 9M25: `-[-635.860 + 143.516 - 203.007 - 161.132] = $856.483 million`.

The result reconciles to the TTM working-capital investment of **$727.079 million**.

### Owner-cash-flow bridge

The filings do not disclose item-level after-tax effects for every normalization item. Consequently, this is a **reported-income owner-cash-flow bridge before normalization**, not a claim that reported net income is normalized:

| Component | TTM amount |
|---|---:|
| Reported net income attributable to common | $1,796.341 |
| Plus D&A | 113.584 |
| Less capex | (109.536) |
| Less working-capital investment | (727.079) |
| Less net investment in unconsolidated entities | (12.708) |
| Plus net borrowing | 145.770 |
| **Reported-input owner cash flow** | **$1,206.372** |

**Derived:** `$1,796.341 + 113.584 − 109.536 − 727.079 − 12.708 + 145.770 = $1,206.372 million`.

SBC is not added back because it was already expensed in net income. Net borrowing includes both homebuilding and Financial Services borrowing and repayment. Later normalization should adjust net income only after determining the tax effects and recurrence of the items below.

### Identified one-offs and estimate changes

These are pretax amounts. Land charges and insurance reserve releases have recurred and should not automatically be removed; they are separated so later stages can decide what is economically normal.

| Period | Item and reported line | Amount | Treatment issue |
|---|---|---:|---|
| 2021 | Land-related charges, home-sale/land cost | $12.302 | Recurring cyclical land risk |
| 2021 | Debt-retirement loss, other expense | 61.469 | Financing event |
| 2021 | Favorable prior-year insurance adjustment, SG&A | 81.131 benefit | Estimate change, not current-period operating production |
| 2022 | Land-related charges | 66.656 | Includes deposit write-offs and impairments |
| 2022 | Gain on unconsolidated-venture property sale, equity income | 49.100 benefit | Asset-sale event |
| 2022 | Favorable insurance adjustment, SG&A | 64.965 benefit | Estimate change |
| 2023 | Land-related charges | 43.115 | Recurring cyclical risk |
| 2023 | Debt-retirement gain, other income | 0.663 benefit | Financing event |
| 2023 | Favorable insurance adjustment, SG&A | 130.841 benefit | Estimate change |
| 2024 | Land-related charges | 34.572 | Recurring cyclical risk |
| 2024 | Gain on sale of joint-venture interest, equity income | 39.500 benefit | Asset-sale event |
| 2024 | Gain on non-homebuilding property, miscellaneous other income | 17.500 benefit | Asset-sale event |
| 2024 | Debt-retirement loss | 0.222 | Financing event |
| 2024 | Favorable insurance adjustment, SG&A | 333.853 benefit | Material estimate change |
| 2025 | Land-related charges | 126.914 | Recurring cyclical risk |
| 2025 | Goodwill impairment | 28.553 | Noncash impairment |
| 2025 | Property and equipment impairment | 49.629 | Primarily manufacturing-related assets |
| 2025 | Favorable insurance adjustment, SG&A | 42.298 benefit | Estimate change |
| TTM Sep. 2026 | Land charges: 126.914 + 65.030 − 69.811 | **122.133** | Derived |
| TTM Sep. 2026 | Insurance benefit: 42.298 + 13.514 − 8.666 | **47.146 benefit** | Derived |
| TTM Sep. 2026 | Goodwill impairment | 28.553 | Included because it occurred in Q4 2025 |
| TTM Sep. 2026 | Property/equipment impairment | 49.629 | Included because it occurred in Q4 2025 |
| TTM Sep. 2026 | Debt-retirement loss | 2.637 | Financing event |
| TTM Sep. 2026 | Manufacturing-asset divestiture gain | 21.400 benefit | Asset-sale event |

Sources: 2021–2025 Forms 10-K, land-inventory and insurance notes, and Q3 2026 10-Q, Note 2 and other-income discussion. No separate material restructuring charge or settlement was identified in the reviewed period.

### Balance sheet, debt, and excess assets

At September 30, 2026:

- **Sourced fact:** unrestricted cash and equivalents were **$1,369.902 million**. Restricted cash of $38.125 million is excluded from excess assets.
- **Judgment:** minimum operating cash is **$1.0 billion**. This is anchored to the roughly $1.095 billion low in reported year-end total cash during 2022, current $14.091 billion inventory, land commitments, seasonal closings, and the mortgage warehouse operation.
- **Derived excess cash:** `$1,369.902 − $1,000.000 = $369.902 million`.
- No separately disclosed marketable-investment portfolio was identified. Mortgage loans held for sale and unconsolidated land investments are operating assets, not excess assets.

Debt:

| Instrument | Principal/carrying amount | Maturity |
|---|---:|---|
| Senior note | $400 million principal | March 2031 |
| Senior note | 300 million | June 2032 |
| Senior note | 400 million | May 2033 |
| Senior note | 300 million | February 2035 |
| Senior note | 400 million | March 2036 |
| Senior notes after unamortized issuance costs | $1,783.504 million carrying value | As above |
| Other homebuilding notes | 25.392 million | Up to four years; secured/nonrecourse, rates up to 9% |
| **Homebuilding debt** | **$1,808.896 million** | 2030–2036 plus other notes |
| Financial Services warehouse debt | 383.245 million | August 10, 2027 |
| **Total consolidated debt** | **$2,192.141 million** | Derived |

The $1.4 billion homebuilding revolving facility had no outstanding borrowing. The Financial Services line had $625 million capacity and approximately $241.8 million unused. Mortgage warehouse debt is paired with mortgage loans held for sale and should not be counted again as ordinary homebuilding leverage. [Q3 2026 10-Q, Note 4, pp.16–17](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

## Business model and owner-cash-flow drivers

**Sourced fact:** homebuilding generated approximately 98% of 2025 revenue. Pulte sells under the Pulte Homes, Centex, Del Webb, DiVosta, American West, and John Wieland brands across 47 markets in 26 states. It closed 29,572 homes in 2025 from 1,014 active communities; 83% were detached. Buyer mix was approximately 38% first-time, 40% move-up, and 22% active-adult. [2025 10-K, Item 1, pp.3–7](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm).

Homebuilding earns money from:

1. Acquiring or optioning land and obtaining entitlements.
2. Installing infrastructure and opening communities.
3. Selling homes at a base price plus lot, elevation, and option premiums, less financing and closing-cost incentives.
4. Recognizing revenue when the completed home closes.
5. Recycling cash into the next land and construction cohort.

Most customer contracts require deposits, but financing contingencies and other contractual or legal rights allow cancellations. Backlog therefore represents contracted demand, not guaranteed revenue.

Financial Services originates mortgages, provides title and settlement services, and sells insurance products. Pulte Mortgage generally sells loans within about 30 days and does not retain servicing. Earnings depend on origination volume, capture rate, gain-on-sale economics, hedging, title fees, and credit/repurchase obligations rather than a long-lived loan portfolio.

The few decisive owner-cash-flow drivers are:

- Home closings and community absorption.
- Net selling price after incentives.
- Lot, labor, material, and construction-cycle cost.
- SG&A relative to closings.
- Land inventory, option deposits, and development spending.
- Mortgage capture, gain-on-sale economics, and warehouse funding.
- Reserve changes for land, warranty, and long-tail construction claims.

## Unit economics

### Per home and per loan

| Measure | FY2025 | TTM Sep. 2026 |
|---|---:|---:|
| Average home-sale revenue per closing | $566,200 | $555,900 |
| Direct home-sale cost per closing | $417,300 | $418,500 |
| Gross profit per closing | $148,900 | $137,400 |
| Home gross margin | 26.29% | 24.72% |
| SG&A per FY2025 closing | $53,200 | Not recomputed for TTM |
| Financial Services pretax income per originated FY2025 loan | $8,300 | Not recomputed |

The $8,300 figure is a rough division of total Financial Services pretax income by mortgages originated. It also includes title and insurance economics and is not a pure mortgage contribution margin.

**Sourced fact:** at September 30, 2026, Pulte controlled 224,275 lots, 45% owned and 55% controlled through options or other arrangements. Only 37% were developed. Pulte had 16,381 homes in production. [Q3 2026 10-Q, inventory note and MD&A, pp.11–12 and 31–33](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

**Derived:** controlled lots equal about 8.1 times TTM closings. This is not eight years of certain production: optioned lots can be abandoned, development takes capital and approvals, and geographic/product mix can make nominally controlled lots uneconomic.

Pulte’s Q3 presentation reported TTM return on equity of approximately 14%, down from 18% in 2025 and 28% in 2024. This is a sourced company metric, not a forecast. The declining gross margin and return measure show that scale by itself has not prevented economic pressure.

## Segment evidence

Each entry is reported revenue in millions followed by reported segment pretax margin. These are segment measures and do not necessarily include every corporate allocation.

| Period | Northeast | Southeast | Florida | Midwest | Texas | West | Financial Services |
|---|---|---|---|---|---|---|---|
| 2021 | $1,112.8 / 19.3% | $2,208.3 / 18.9% | $3,108.0 / 18.8% | $1,959.8 / 14.7% | $1,768.9 / 18.3% | $3,189.7 / 18.6% | $389.5 / 56.9% |
| 2022 | 1,063.6 / 23.0% | 2,764.9 / 25.0% | 3,930.8 / 23.9% | 2,292.9 / 15.8% | 2,193.3 / 21.2% | 3,445.8 / 19.9% | 311.7 / 42.4% |
| 2023 | 969.1 / 21.7% | 2,669.1 / 22.6% | 4,650.4 / 25.7% | 2,084.8 / 17.0% | 2,040.2 / 18.2% | 3,182.9 / 11.9% | 320.8 / 41.5% |
| 2024 | 1,068.2 / 21.5% | 2,880.9 / 21.9% | 4,706.0 / 23.8% | 2,590.3 / 18.9% | 2,140.7 / 16.1% | 3,933.4 / 14.1% | 433.0 / 48.5% |
| 2025 | 1,242.5 / 23.7% | 2,959.1 / 18.9% | 4,264.5 / 19.3% | 2,727.7 / 19.8% | 1,675.5 / 9.7% | 3,876.8 / 9.8% | 388.7 / 40.7% |
| 9M26 | 666.1 / 17.2% | 2,002.1 / 15.8% | 3,070.5 / 17.8% | 1,827.8 / 18.6% | 1,089.5 / 7.1% | 2,316.2 / 6.1% | 275.7 / 34.6% |

The deterioration is broad rather than isolated. For 9M26, reported revenue/pretax income changes included Northeast −26%/−47%, Texas −15%/−46%, and West −18%/−54%. Higher incentives and higher lot costs were principal explanations in management’s Q3 discussion.

## Current company guidance

These are company statements, not research assumptions.

| Metric | Q4 2026 guidance | FY2026 guidance |
|---|---:|---:|
| Closings | 7,000–7,500 | 27,000–27,500 |
| Average selling price | $550,000–$560,000 | $550,000–$560,000 |
| Home gross margin | 24.0%–24.5% | 24.5%–25.0% |
| SG&A / home-sale revenue | Not separately stated | 10.3%–10.5% |
| Community count growth | 3%–5% year over year | Not stated |
| Land investment | — | Approximately $5.3 billion |
| Operating cash flow | — | Approximately $1.0 billion |

Source: [PulteGroup Q3 2026 guidance deck, PDF pp.4 and 8–9](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf), retrieved November 10, 2026. No segment-level guidance was provided.

## Industry structure and competitors

The U.S. homebuilding market is fragmented locally but has several national builders with purchasing, land, finance, and marketing scale. Entry requires land, approvals, development capital, local execution, and subcontractor relationships, but these barriers have not limited the industry to a few firms. Existing homes and rentals are direct substitutes.

The Census Bureau’s revised estimate was **678,000 new single-family homes sold in 2025**. September 2026 ran at a 676,000 seasonally adjusted annual rate, with 8.4 months of supply and a $400,400 median price. [U.S. Census Bureau, *New Residential Sales*, Table 1 and September 2026 release](https://www.census.gov/construction/nrs/pdf/newressales.pdf), retrieved November 10, 2026 at 15:30 CST.

The following is a scale check, not an official market-share series. Builder closings can include attached homes, fiscal year-ends differ, and Census measures signed sales contracts rather than closings:

| Builder | FY2025 closings | Closings / Census 2025 sales | Reported ASP | Reported home gross margin |
|---|---:|---:|---:|---:|
| D.R. Horton | 84,863 | 12.52% | $370,400 | 21.5% |
| Lennar | 82,583 | 12.18% | $391,000 | 17.7% |
| **PulteGroup** | **29,572** | **4.36%** | **$566,200** | **26.29%** |
| NVR | 21,915 | 3.23% | $460,600 | 21.2% |
| Toll Brothers | 11,292 | 1.67% | $960,000 | 25.6% |

Primary sources:

- [D.R. Horton 2025 Annual Report, operating statistics and MD&A, p.33](https://www.sec.gov/Archives/edgar/data/882184/000088218425000116/DHI2025ARS.pdf).
- [Lennar 2025 Annual Report, financial highlights and homebuilding MD&A](https://www.sec.gov/Archives/edgar/data/920760/000119312526073519/d50263dars.pdf).
- [NVR 2025 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm).
- [Toll Brothers 2025 Form 10-K, Item 1 and MD&A](https://www.sec.gov/Archives/edgar/data/794170/000079417025000112/tol-20251031.htm).

Reported gross margins are not perfectly comparable because product, geography, land accounting, incentives, and company definitions differ. Still, the evidence establishes:

- D.R. Horton and Lennar operate at materially greater volume and lower selling prices.
- Toll demonstrates that a higher gross margin can reflect luxury mix rather than a unique Pulte process.
- NVR’s finished-lot, relatively asset-light structure is an alternative model that competes without copying Pulte’s large owned-land inventory.
- Pulte’s own 10-K estimates its national share at about 4%, confirming that it does not control the overall market.

## Customers and suppliers

### Customers

Pulte sells predominantly to individual buyers, so there is no disclosed customer concentration. Buyer power is nevertheless meaningful:

- Purchases are large and frequently financing-dependent.
- Existing homes, rentals, and competing new-home communities are substitutes.
- Contracts can cancel under financing or other contingencies.
- Incentives increased to **10.4% of gross sales price in Q3 2026 from 8.9% a year earlier**, confirming the need to use price or financing concessions to clear demand.
- Q3 cancellation rate was 16%; the nine-month rate was 13%.

At September 30, 2026, backlog was 10,298 homes valued at $6.444 billion. Backlog aids production planning but is not captive repeat demand.

### Suppliers, land sellers, and municipalities

Construction is performed largely by independent subcontractors under negotiated scopes and prices. Pulte also buys lumber, concrete, appliances, fixtures, and other materials from numerous suppliers. National and regional purchasing can lower procurement friction, but larger rivals have comparable access.

Labor availability and supplier consolidation can raise costs. More importantly, desirable land sellers and municipalities control site availability, zoning, entitlement timing, and development requirements. Pulte’s $9.436 billion of remaining purchase price under land-option arrangements demonstrates exposure to future land-seller economics even where deposits have secured contractual access. [Q3 2026 10-Q, Note 2, pp.11–12](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

## Management, incentives, and capital allocation

Ryan Marshall has served as CEO since September 2016. James Ossowski became CFO in February 2025, and Matthew Koart became COO in May 2023. The company reported an average tenure of approximately 17 years among its executive, area, and division presidents and 6,506 employees at the end of 2025. [2025 10-K, Item 1 and executive-officer section](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm).

The 2025 annual incentive weighted adjusted pretax income and adjusted operating margin at 50% each. Equity awards, ownership requirements, clawback provisions, and anti-hedging rules provide longer-term alignment, although annual pretax and margin targets can still encourage near-term cycle earnings. CEO total reported 2025 compensation was $15.393 million. [2026 proxy, pp.34–45](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm).

Capital allocation record:

- **Derived:** 2021–2025 buybacks of $5,371.971 million plus dividends of $778.799 million equal **$6,150.770 million** returned to shareholders, reconciling the company’s rounded $6.2 billion statement.
- **Sourced fact:** the company states it invested more than $25 billion in land during that period. [PulteGroup investor overview](https://www.pultegroup.com/investor-relations/investor-overview/default.aspx), capital-allocation section.
- Common shares declined from 249.326 million at year-end 2021 to 184.086754 million on October 15, 2026, a **derived 26.17% reduction**.
- In 9M26, Pulte spent $1,031.567 million on repurchases and $150.780 million on dividends.
- In February 2026 it issued longer-dated debt and retired 2026/2027 maturities, leaving no senior-note principal due until March 2031.
- Book equity grew from approximately $7.49 billion at year-end 2021 to $13.096 billion at September 2026, while recent gross margin and reported ROE declined.

The buybacks clearly reduced the claim count. Their value creation cannot be established in this stage without comparing repurchase prices with an independently derived contemporaneous value; the market quote is excluded by policy.

## Governance and ownership

The 2026 proxy reported:

- Vanguard: 24.793 million shares, 12.94%.
- BlackRock: 21.338 million, 11.14%.
- Franklin Resources: 12.900 million, 6.73%.
- State Street: 10.039 million, 5.24%.
- CEO Ryan Marshall: 656,721 shares.
- All directors and executive officers as a group: 1.441 million, less than 1%.

These are large institutional holdings but do not provide operating control. Directors other than the CEO were classified as independent, and directors are elected annually.

The proxy identifies one related-party employment arrangement: the chairman’s son-in-law, Quinten Payne, was an employee receiving less than $250,000 on terms described as comparable to peers. No other material related-party transaction was disclosed for the period beginning January 1, 2025. [2026 proxy, pp.62 and 68–69](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm).

Ernst & Young issued unqualified opinions on the 2025 financial statements and internal control. No restatement or material weakness was reported. The audit’s critical audit matter was the judgment involved in the self-insured construction-defect incurred-but-not-reported reserve. [2025 10-K, auditor reports, pp.68–71](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm).

## Litigation, warranties, and regulation

At September 30, 2026:

- Warranty reserve was **$123.618 million**.
- Self-insurance reserves were approximately **$259.810 million**.
- Approximately **71%** of self-insurance reserves represented incurred-but-not-reported claims.
- Construction-defect claims can emerge more than ten years after closing.
- Pulte reported no material legal-proceeding development in Q3 and said ultimate liability from ordinary proceedings was not expected to be material, while warning that individual outcomes can exceed recorded amounts.

These are company assessments, not guarantees. Reserve releases materially benefited past reported earnings, especially the $333.853 million 2024 adjustment.

### Outside-source checks

Outside evidence was used only to find issues to test against filings:

- News coverage identified widespread builder incentives as an industry concern. Pulte’s own Q3 filing and deck verified the relevant company fact: incentives rose to 10.4% and gross margin fell. [Associated Press, report on homebuilder incentives](https://apnews.com/article/70ae4e5c64e81cbcf0f381ae47dd507c), retrieved November 10, 2026.
- Homeowners at Del Webb Lake Las Vegas publicly alleged cracking and soil-related defects; a court directed the dispute to arbitration. The merits and potential loss are unverified. The filing-level evidence remains Pulte’s $259.8 million aggregate self-insurance reserve and statement that no material proceeding update occurred. [FOX5 Las Vegas, “Lake Las Vegas homeowners ordered to arbitration in construction-defect lawsuit”](https://www.fox5vegas.com/2026/05/16/lake-las-vegas-homeowners-ordered-arbitration-construction-defect-lawsuit/), retrieved November 10, 2026.
- Customer forum reports are mixed and nonrepresentative; they provide no reliable defect rate or brand premium. [Reddit, “Pulte Homes pros and cons” practitioner discussion](https://www.reddit.com/r/RealEstate/comments/1ppemv5/pulte_homes_pros_and_cons/), retrieved November 10, 2026.
- Glassdoor showed a 4.0/5 employee rating from roughly 1,004 reviews at retrieval, but self-selection prevents treating this as evidence of a process moat. [Glassdoor, PulteGroup reviews](https://static.glassdoor.com/Reviews/PulteGroup-Reviews-E506.htm), retrieved November 10, 2026.
- Analyst questions on the Q3 call focused on incentives, existing-home competition, and regional margin pressure. The primary filing subsequently supplied the figures used here. [StockAnalysis, PulteGroup Q3 2026 earnings-call transcript](https://stockanalysis.com/stocks/phm/transcripts/712426-q3-2026/), retrieved November 10, 2026.

### Regulatory exposure

Pulte depends on local zoning, entitlement, environmental, building-code, sales, contractor, and labor rules. Financial Services is subject to CFPB, HUD, FHA, VA, USDA, FHFA, Fannie Mae, Freddie Mac, Ginnie Mae, state licensing, fair-lending, disclosure, capital, and mortgage-repurchase requirements.

Current federal items reviewed:

- HUD’s policy-draft page listed proposed modernization of FHA minimum property requirements; the comment period ended November 6, 2026, and no final rule was identified at retrieval. Effects on PHM cannot be quantified without final standards and effective dates. [HUD, Single Family Housing Policy Drafts](https://www.hud.gov/program_offices/housing/sfh/sfh_policy_drafts).
- HUD rescinded the prior FHA/USDA 2021 energy-code mandate in April 2026. It is therefore not treated as a pending incremental cost. [HUD, Release No. 26-029](https://www.hud.gov/news/hud-no-26-029).
- The CFPB’s July 2026 mortgage-credit request for information was exploratory, not a final rule. [CFPB, Notices and Opportunities to Comment](https://www.consumerfinance.gov/rules-policy/notice-opportunities-comment/).

## Competitive-advantage assessment

The evidence supports **one narrow, time-boxed moat candidate**: contractual or owned control of entitled and developed lots in particular supply-constrained submarkets. Its protection is site-specific; it does not establish a company-wide structural moat.

Pulte’s scale, brands, finance subsidiary, internal quality scores, buyer diversification, liquidity, and backlog are useful capabilities or cushions. The reviewed evidence does not show that rivals cannot reproduce them or that they create a measured durable price premium, exclusive demand, or unmatchable unit-cost advantage.

The company’s internal 2025 measures—97/100 quality score, 75 net promoter score, and approximately 105 working days of build-cycle time—indicate product and process merit, but there is no comparable independent peer series showing that competitors cannot match those results. [PulteGroup 2025 Annual Report, CEO letter, p.5](https://www.sec.gov/Archives/edgar/data/822416/000082241626000018/pultegroupinc2025_ars.pdf).

Evidence against durability includes:

- TTM land charges of $122.133 million.
- $9.436 billion of remaining option purchase commitments.
- Gross margin falling from 30.10% in 2022 to 24.72% TTM.
- Large competitors with greater volume and alternative land models.
- Rising incentives, cancellations, and weak Texas/West profitability.
- Land rights being consumed with each closing and requiring continuing reinvestment.

## Required closing tables

### Baseline

All monetary amounts are $ millions except closings. Each TTM figure is derived as FY2025 + 9M26 − 9M25.

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $17,311.953 | $11,365.375 | $12,701.205 | **$15,976.123** |
| Net income attributable to common | 2,218.730 | 1,294.726 | 1,717.115 | **1,796.341** |
| D&A | 112.507 | 76.626 | 75.549 | **113.584** |
| Property/equipment capex | 122.716 | 78.221 | 91.401 | **109.536** |
| Working-capital investment | 731.072 | 852.490 | 856.483 | **727.079** |
| SBC expense, already included in net income | 54.823 | 44.718 | 43.221 | **56.320** |
| Home-sale revenue | 16,743.522 | 10,973.638 | 12,265.619 | **15,451.541** |
| Home-sale cost | 12,341.421 | 8,258.644 | 8,968.112 | **11,631.953** |
| Closings | 29,572 | 19,975 | 21,751 | **27,796** |

Sources: [2025 10-K, consolidated statements, pp.42–44](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) and [Q3 2026 10-Q, consolidated statements, pp.3–7](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), retrieved November 10, 2026 at 15:30 CST.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Owned or contractually controlled entitled/developed lots in specific constrained submarkets | Cornered resource | Site-specific captive supply; avoids rebidding and re-entitling the exact lots and can preserve access to scarce locations. Benefit is prospective where lots are not yet developed. | Recorded ownership, option contracts, local entitlement work, and installed development that a rival cannot use on the same parcel | Lot is sold or built, option expires or is abandoned, approval changes, demand makes the parcel uneconomic, or competing nearby supply removes scarcity | **Time-boxed**; current controlled lots are about 8.1 times TTM closings, but 55% are optioned and replenishment requires new capital |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Pulte, Centex, Del Webb and other brands | Product merit/brand claim without a measured peer-relative price premium or preference | Buyer mix, pricing execution, and outcome evidence |
| Internal quality score, NPS and 105-day build cycle | Capability claim; company measures show merit but not an unmatched barrier | Execution and operating assumptions |
| National purchasing and builder scale | Result/support rivals can obtain; D.R. Horton and Lennar are materially larger | Cost sensitivity and funding |
| Approximately 4% national share | Result mistaken for cause | Industry position only |
| Backlog and annual home-sale recurrence | Result/cushion; each home is a one-time sale and backlog can cancel | Near-term revenue visibility and risk |
| 84.9% mortgage capture in 9M26 | Distribution convenience, but customers can use outside lenders and large peers operate captive finance | Financial Services unit economics |
| Financial Services licences and agency access | Regulatory support rivals can obtain | Operating eligibility and regulatory risk |
| Geographic and buyer diversification | Cushion/diversification; does not block competitors | Volatility and risk |
| Cash, revolver capacity, and distant debt maturities | Funding cushion, not a structural funding advantage | Liquidity and financing risk |
| Housing shortage, household formation, or market size | Market opportunity that attracts capital and entrants | Industry demand |
| Manufacturing/offsite-construction initiatives | Contingent/unproven; related assets were impaired and partly divested | Execution and capital-allocation evidence |
| High historical gross margin or ROE | Result mistaken for cause; both have declined and are affected by mix and reserve changes | Starting economics and normalization |
| Management tenure and culture | Capability claim without an evidenced rival-excluding result | Execution and governance |
| Number of controlled lots by itself | Result mistaken for cause; only site-specific property or contract rights provide the barrier | Land supply, reinvestment, and risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much of current margin compression comes from temporary incentives versus embedded land cost and market mix? | Q3 incentives were 10.4%; TTM gross margin was 24.72%; Texas and West margins were 7.1% and 6.1%. Q3 10-Q MD&A and guidance deck | Community-level net prices, land vintages, incentive costs, and gross margin before land charges by buyer and geography |
| How many controlled lots remain economically viable at current net selling prices? | 224,275 lots controlled, 55% optioned; $9.436 billion remaining purchase price; TTM land charges $122.133 million. Q3 10-Q Note 2 | Option expiry and strike schedules, entitlement status, expected development cost, deposit exposure, and impairment sensitivities |
| Are favorable construction-insurance reserve releases repeatable or masking underlying claims inflation? | $259.810 million reserve, 71% IBNR; releases ranged from $42.298 million to $333.853 million in recent years. 10-K/10-Q insurance notes | Paid/incurred claim triangles, claim counts and severity by construction cohort, recoveries, and independent actuarial assumptions |
| Do the Lake Las Vegas allegations indicate a wider soil or defect cohort? | Outside reports identify allegations and arbitration; no merits determination or quantified filing exposure. Latest 10-Q reports no material proceeding change | Court/arbitration records, affected-home count, engineering reports, insurance coverage, and reserve allocation |
| Does Del Webb or another brand earn a durable price, cancellation, or absorption advantage? | Internal NPS and quality measures are favorable, but no peer-relative price-premium evidence is disclosed | Matched-market net ASP, margin, absorption, and cancellation comparisons versus local peer communities |
| How elastic are orders after accounting for incentives and mortgage buydowns? | 9M26 orders rose 1%, Q3 orders fell 6%, and Q3 cancellation reached 16% while incentives rose | Weekly traffic, net-order, cancellation, mortgage-lock, and net-price data by market |
| Are land purchases earning more than repurchases or other uses of capital? | More than $25 billion invested in land and $6.151 billion returned in 2021–2025; recent reported ROE declined | Project-level expected and realized land ROIC, option-abandonment results, and contemporaneous buyback price/value analysis |
| Is Pulte’s process advantage independently measurable? | Company reports 97/100 quality and 105-day build time, but peer definitions are unavailable | Independent warranty incidence, cycle time, rework, customer satisfaction, and cost comparisons on matched product |
| Will pending housing and mortgage rules change cost or eligible demand? | HUD property standards remained at proposal stage and CFPB mortgage work remained exploratory at retrieval | Final rule text, effective dates, implementation guidance, and PHM’s affected closing/origination share |
| Can the current systems and ERP transition be completed without reporting or operating disruption? | Latest controls were effective and no material weakness was reported | Completion milestones, post-implementation error rates, control testing, and future auditor conclusions |

**Research-stage finding:** PHM is a large, financially liquid homebuilder with meaningful site-specific land rights, but the present evidence supports only a narrow, consumable, time-boxed land-position advantage—not a demonstrated company-wide structural moat.