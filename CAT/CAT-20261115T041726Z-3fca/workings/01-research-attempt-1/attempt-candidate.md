# Caterpillar Inc. (NYSE: CAT) — Research stage

All dollar amounts are USD millions unless stated otherwise. “Sourced” means reported by the issuer or another primary source; “derived” means arithmetic from cited inputs; “judgment” means an analytical classification or assumption. No market quote, consensus estimate, target price, reverse DCF, outcome, or probability is used.

No prior-stage findings existed to correct.

## Valuation date and security

The shell returned **November 14, 2026, 22:33 CST**. The valuation date is therefore **November 14, 2026**.

CAT identifies **Caterpillar Inc.**, a Delaware corporation. The security is its single class of **Common Stock, $1.00 par value**, trading under **CAT on the New York Stock Exchange**. Each share has one vote; there is no dual-class or controlling-shareholder structure. Caterpillar also has a separately listed 5.3% debenture under CAT35, which is not the valuation security. These are sourced facts from the latest 10-Q cover and proxy statement. [Q3 2026 10-Q, cover](https://www.sec.gov/Archives/edgar/data/18230/000001823026000057/0000018230-26-000057-index.htm); [2026 proxy, pp. 78–79](https://www.sec.gov/Archives/edgar/data/18230/000130817926000358/cat014496-def14a.htm).

## Evidence reviewed

The financial statements for all five latest fiscal years and the latest interim filing were reviewed:

- Caterpillar, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm), filed February 13, 2026: Item 1 pp. 1–8; MD&A pp. 27–49; Statements 1 and 5 pp. 57–63; Notes 2, 7, 14, 19, 22–24, pp. 67, 82–88, 103, 110 and 114–122.
- Caterpillar, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/18230/000001823025000008/cat-20241231.htm): financial statements and Note 24, pp. 58–63 and 121.
- Caterpillar, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/18230/000001823024000009/cat-20231231.htm): financial statements and Note 25, pp. 56–62 and 118–119.
- Caterpillar, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/18230/000001823023000011/cat-20221231.htm): financial statements, MD&A pp. 27–35 and Note 25 p. 121.
- Caterpillar, [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/18230/000001823022000050/cat-20211231.htm): financial statements and Note 25 pp. 130–131.
- Caterpillar, [Q3 2026 Form 10-Q, accession 0000018230-26-000057](https://www.sec.gov/Archives/edgar/data/18230/000001823026000057/0000018230-26-000057-index.htm), filed November 4, 2026: cover, financial statements pp. 3–18, MD&A pp. 52–84 and legal/risk updates p. 85.
- Caterpillar, [Q3 2026 earnings exhibit](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm), especially pp. 15–18 and supplemental consolidating data.
- Caterpillar, [Q3 2026 earnings-call transcript](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf), especially pp. 12–18.
- Caterpillar, [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/18230/000130817926000358/cat014496-def14a.htm), especially pp. 29–53 and 78–79.

External primary sources reviewed include competitor annual reports, EPA and EU regulations. Outside-view sources include the Yellow Table industry ranking and practitioner discussions. Unless otherwise indicated, all web sources were retrieved **November 14, 2026 at 22:33 CST**.

The reproducible calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/CAT/CAT-20261115T041726Z-3fca/workings/01-research-baseline.ps1). The script begins with a decimal sanity check, prints every input and result, and independently rechecks the TTM and working-capital calculations.

# Baseline inputs

## Trailing twelve months

TTM is fiscal 2025 plus the nine months ended September 30, 2026, less the nine months ended September 30, 2025.

- Revenue: **67,589 + 58,640 − 48,456 = 77,773**.
- Net income attributable to common: **8,884 + 9,429 − 6,482 = 11,831**.
- D&A: **2,262 + 1,826 − 1,664 = 2,424**.
- Filed capital expenditures, expressly excluding equipment leased to others: **2,821 + 2,012 − 1,923 = 2,910**.
- Working-capital investment: **348 + 1,678 − 806 = 1,220**.

Revenue, net income, D&A and capex are derived from the 2025 Form 10-K Statement 1/Statement 5 and Q3 2026 exhibit pp. 15 and 17. Net income is already after interest, minority claims and SBC expense; SBC must not be added back under the owner-cash-flow policy.

### Working-capital definition and recheck

Working capital is the negative of the aggregate cash impact of eight comparable operating-cash-flow lines: trade and other receivables, inventory, accounts payable, accrued expenses, accrued wages and benefits, customer advances, other assets and other liabilities.

- FY2025 cash impacts: **−2,138 − 1,477 + 1,179 + 438 + 187 + 1,933 − 176 − 294 = −348**, hence investment of **348**.
- 9M2026: **−3,761 − 4,118 + 1,752 + 354 + 107 + 4,002 − 251 + 237 = −1,678**, hence investment of **1,678**.
- 9M2025: **−788 − 2,015 + 1,086 + 51 − 296 + 1,649 − 138 − 355 = −806**, hence investment of **806**.
- TTM recheck: **−(−348 − 1,678 + 806) = 1,220**.

Finance-receivable investment and leased-fleet investment are deliberately excluded from working capital because Caterpillar reports them as separate investing lines. [2025 10-K, Statement 5 p. 63](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm); [Q3 2026 exhibit, p. 17](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm).

### Other owner-cash-flow inputs

These derived amounts should be kept separate from filed capex:

- Gross purchases of equipment leased to others: **1,465 + 1,214 − 1,021 = 1,658 TTM**.
- Disposal proceeds for leased assets and ordinary PP&E combined: **708 + 773 − 544 = 937 TTM**. Because the filing does not separate leased-asset proceeds from ordinary PP&E proceeds, pure net leased-fleet investment cannot be established. Gross leased-equipment spend less the combined proceeds is **721**, but that is only a mixed lower measure, not a clean leased-fleet figure.
- Net finance-receivable investment—additions less collections and sale proceeds: **1,743 + 918 − 1,048 = 1,613 TTM**.
- Net borrowing—new longer-term debt less repayments plus net short-term borrowing: **4,130 + 2,247 − 2,355 = 4,022 TTM**.

These belong in the later owner-cash-flow bridge as other reinvestment and net borrowing, rather than being hidden in working capital.

## Five-year history

All ratios are derived from the cited annual statements. Capex is the filed “capital expenditures—excluding equipment leased to others” line.

| Fiscal year | Revenue | Operating profit | Common net income | Operating margin | Common net margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 50,971 | 6,878 | 6,489 | 13.49% | 12.73% | 4.61% | 2.14% | 1.27% | 0.39% |
| 2022 | 59,427 | 7,904 | 6,705 | 13.30% | 11.28% | 3.73% | 2.18% | 3.03% | 0.32% |
| 2023 | 67,060 | 12,966 | 10,335 | 19.33% | 15.41% | 3.20% | 2.38% | −0.23% | 0.31% |
| 2024 | 64,809 | 13,072 | 10,792 | 20.17% | 16.65% | 3.32% | 3.07% | 1.33% | 0.34% |
| 2025 | 67,589 | 11,151 | 8,884 | 16.50% | 13.14% | 3.35% | 4.17% | 0.51% | 0.36% |

The series shows a material cycle: margins rose sharply in 2023–2024, then fell in 2025 while capex accelerated. The filing attributes 2025 pressure principally to tariffs, unfavorable manufacturing costs and price realization, not merely lower revenue. This historical pattern is evidence of cyclicality, not a forecast.

## Current company guidance

As of the Q3 2026 call, management guided to:

- Full-year 2026 sales and revenue growth in the **mid-to-high teens**.
- Full-year adjusted operating margin, excluding IEEPA tariff recoveries, near the **bottom of the target range**.
- Approximately **$2.2 billion** of 2026 tariff costs excluding IEEPA recoveries, with **$520 million** of recoveries recognized through September and no further Q4 recovery assumed.
- Approximately **$300 million** of 2026 restructuring cost.
- Approximately **23%** effective tax rate excluding discrete items.
- Approximately **$3.3 billion** of 2026 capex.
- MP&E free cash flow in the top half of its **$6–$15 billion** annual target range.
- A normal seasonal dealer-inventory reduction of about **$1.6 billion in Q4**, creating a roughly $1 billion year-over-year Construction Industries sales headwind.
- Q4 Construction Industries sales similar to the prior year, moderate Power & Energy growth and strong Resource Industries growth.

These are management’s guidance, not research assumptions. [Q3 2026 transcript, pp. 12–15](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf).

## Non-recurring and separately identifiable items

| Period | Item and financial-statement line | Amount | Treatment and evidence |
|---|---|---:|---|
| 2021 | Restructuring, principally employee separation and other costs, partly offset by a facility-sale gain; COGS/other operating expense | 90 pretax cost | Sourced, Note 25 p. 130. |
| 2021 | Pension/OPEB mark-to-market | 833 pretax gain | Sourced, other income/expense; annual non-GAAP reconciliation. |
| 2021 | Discrete tax benefits: prior-year estimates, excess SBC deductions and U.S. capital loss | 36, 63 and 38 benefits | Sourced; tax reconciliation. |
| 2022 | Rail goodwill impairment; operating expense/corporate items | 925 pretax cost | Sourced, MD&A pp. 27–28 and PwC critical-audit-matter discussion. |
| 2022 | Restructuring, including 193 of Rail inventory write-downs | 299 pretax cost | Sourced, Note 25 p. 121. |
| 2022 | Pension/OPEB mark-to-market | 606 pretax gain | Sourced. |
| 2022 | IRS CSARL settlement | 490 tax and 250 interest paid; 41 discrete tax benefit | Sourced. Cash settlement is not equivalent to an earnings adjustment. |
| 2023 | Restructuring, including Longwall divestiture | 780 pretax cost | Sourced, Note 25 p. 118. Includes a 586 divestiture loss, driven mainly by release of 494 accumulated currency translation. |
| 2023 | Pension/OPEB mark-to-market | 97 pretax gain | Sourced. |
| 2023 | Discrete tax benefits | 88 valuation allowance; 57 excess SBC | Sourced. |
| 2024 | Restructuring, including non-U.S. divestitures | 359 pretax cost | Sourced, Note 24 p. 121: 164 divestitures and 195 other. |
| 2024 | Pension/OPEB mark-to-market | 154 pretax gain | Sourced. |
| 2024 | Currency-translation tax-law change | 224 tax benefit | Sourced, MD&A non-GAAP reconciliation. |
| 2024 | Other discrete tax items | 47 prior-year-estimate benefit; 57 excess-SBC benefit | Sourced. |
| 2025 | Restructuring | 448 pretax cost | Sourced, Note 24 p. 122: 106 employee separation, 30 divestiture, 4 contract termination, 17 impairment and 291 other. Caterpillar’s non-GAAP PBT reconciliation uses 445 because of classification differences. |
| 2025 | Pension/OPEB mark-to-market | 294 pretax gain | Sourced, other income/expense. |
| 2025 | Prior-period dealer-discount estimate change | 497 revenue reduction | Sourced, Note 2 p. 67. Products sold in prior periods but still in dealer inventory became subject to new 2025 merchandising programs. |
| 2025 | Discrete tax items | 41 prior-year-estimate charge; 50 excess-SBC benefit | Sourced. |
| TTM | Restructuring | **603 pretax cost** | Derived: 448 FY2025 + 284 9M2026 − 129 9M2025. The 9M2026 amount includes a 139 divestiture loss. |
| TTM | Pension/OPEB mark-to-market | **294 pretax gain** | Sourced/derived: the annual remeasurement occurred in Q4 2025 and remains in the TTM period. |
| 9M2026/TTM | IEEPA tariff recoveries in COGS | **520 benefit** | Sourced: 392 through Q2 plus 128 in Q3. This is a government refund, distinct from ongoing tariff cost. |
| 9M2026/TTM | Excess-SBC discrete tax benefit | **97 benefit** | Sourced from interim tax reconciliations. |

The precise TTM portion of the 2025 $497 million dealer-discount adjustment cannot be established because Caterpillar did not separately disclose how much was recognized in Q4 versus the first nine months. Similarly, the filings do not present a clean like-for-like TTM total for all discrete tax items; later normalization should therefore work item by item rather than applying an unsupported aggregate adjustment.

# Balance sheet, debt and shares

## Debt and maturities

At September 30, 2026:

- MP&E debt: **36 current + 10,614 long-term = 10,650**.
- Financial Products debt: **4,855 short-term + 8,144 current long-term maturities + 21,552 long-term = 34,551**.
- Consolidated debt: **45,201**.

These are sourced balances from the Q3 exhibit p. 16. The debt is not economically homogeneous: most Financial Products debt funds secured finance receivables and leased equipment. It must not be subtracted as operating debt while also valuing the finance portfolio on an already leveraged earnings basis.

The last complete annual contractual maturity schedule, already reflecting a January 2026 refinancing of $1.75 billion, was:

| Maturity year | MP&E | Financial Products | Total |
|---|---:|---:|---:|
| 2026 | 35 | 7,085 | 7,120 |
| 2027 | 30 | 8,890 | 8,920 |
| 2028 | 219 | 7,528 | 7,747 |
| 2029 | 522 | 2,590 | 3,112 |
| 2030 | 805 | 456 | 1,261 |

Source: [2025 10-K, Note 14 p. 103](https://www.sec.gov/Archives/edgar/data/18230/000130817926000360/cat015318-ars.pdf). The table is not a valuation-date roll-forward because Cat Financial routinely issues and repays medium-term notes and commercial paper.

On November 13, 2026, one day before the valuation date, Cat Financial issued **$400 million floating-rate notes and $600 million 4.950% notes**, both due in 2028. Gross debt issued was **$1.0 billion**, with **$998.374 million** disclosed net proceeds. [Cat Financial November 13, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/764764/000110465926126947/tm2629723d1_8k.htm). Exact valuation-date debt remains unavailable because intervening commercial-paper changes and repayments after September 30 were not disclosed. Adding the new notes to September debt without recognizing possible repayments would be a pro forma assumption, not a sourced balance.

## Excess liquid assets

At September 30, Caterpillar had:

- **7,929** cash and cash equivalents.
- Approximately **1,600** of slightly longer-dated liquid marketable securities, disclosed by management on the Q3 call.
- **6** of restricted cash, excluded from excess assets.

A **$6.0 billion minimum operating balance** is a judgment. It is supported by Caterpillar’s scale—$77.8 billion TTM revenue—and year-end cash balances of approximately $9.25 billion, $7.00 billion, $6.98 billion, $6.90 billion and $9.98 billion from 2021 through 2025. It leaves little excess at the historical trough rather than treating all finance-company liquidity as distributable.

At September 30, excess liquid assets were therefore:

**7,929 cash + 1,600 liquid securities − 6,000 operating minimum = 3,529.**

This is not a defensible November 14 balance. Caterpillar acquired the 37-location Fabick dealership on November 2 but disclosed no purchase price or funding mix. [Caterpillar, “Acquires Fabick Cat Dealership,” November 2, 2026](https://www.caterpillar.com/en/news/corporate-press-releases/h/caterpillar-inc-acquires-fabick-cat-dealership.html). The November 13 debt offering added nearly $1.0 billion of proceeds, but those proceeds may refinance other obligations. Consequently, **$3.529 billion is the latest reported-date excess-liquid-asset estimate, while valuation-date excess assets are unresolved**.

## Diluted share count

The latest 10-Q cover reports **457,594,174 common shares outstanding at September 30, 2026**. Q3 weighted-average basic and diluted shares were **459.1 million and 460.9 million**, giving a current-quarter treasury-stock-method dilution increment of **1.8 million**.

Best-supported valuation denominator:

**457.594174 + (460.9 − 459.1) = 459.394174 million diluted shares.**

This is a derived estimate, not a company-reported spot diluted count. It combines the latest cover count with the current-quarter dilution increment because Caterpillar does not publish a valuation-date fully diluted count.

# Company investigation

## Business model and owner-cash-flow drivers

### Construction Industries

Construction Industries sells excavators, tractors, loaders, compact equipment, paving products and related parts and services to construction, infrastructure, forestry and building customers. Most machines move through independent dealers. Caterpillar earns at shipment or delivery to the dealer, while dealer discounts and merchandising programs affect realized price. Dealers are responsible for payment even before resale to the end customer.

Its principal cash drivers are end-user unit volume, geographic and product mix, realized price, dealer inventory loading or drawdown, tariffs/material/freight/labor costs, aftermarket utilization and plant capacity.

### Resource Industries

Resource Industries sells large mining trucks, loaders, shovels, drills, heavy-construction and quarry equipment, autonomy systems, rebuilds and related parts. Customer fleets are long lived, and rebuild/parts demand depends on machine hours, commodity economics and fleet age. Large mining orders can be lumpy and commissioning can delay revenue.

Its main drivers are mining and quarry capital spending, fleet utilization and age, rebuild cycles, commodity-project economics, large-equipment mix and execution of long-cycle deliveries.

### Power & Energy

Power & Energy supplies reciprocating engines, generator sets, turbines, gas compressors, marine and industrial engines, oil-and-gas equipment, rail products and aftermarket services. Turbines and locomotives are more often sold directly; engines and generators also use dealers and distributors. Large engine and turbine orders can extend several years, while smaller products have shorter lead times.

Capacity, backlog conversion, engine/turbine mix, project cancellation terms, services, manufacturing ramp costs and depreciation on capacity additions are the decisive cash drivers. Management said large-engine and turbine orders extend into 2029–2030, while smaller-product lead times are much shorter. At Q3 2026, approximately 58% of total backlog was expected to be sold within 12 months. [Q3 transcript, pp. 16–17](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf).

### Financial Products

Cat Financial provides retail loans, installment contracts, finance and operating leases, dealer inventory/rental-fleet finance, working-capital loans, revolving accounts and insurance. The average original customer-finance term was approximately **51 months**, with **28 months remaining**, at year-end 2025. It generally retains a security interest in financed equipment and can repossess and resell it through dealers or auctions.

Its economics depend on average earning assets, financing spread, funding access, delinquency/credit losses, residual values and the amount of debt required to grow the portfolio. At September 30, 2026, past dues were **1.31%**, net write-offs were **$28 million for Q3**, and the allowance was **$332 million or 0.91% of finance receivables**. [Cat Financial Q3 2026 release](https://www.caterpillar.com/en/news/corporate-press-releases/h/3q26-results-cat-financial.html).

## Distribution, customer terms and channel power

Caterpillar reported **41 U.S. and 109 non-U.S. Cat dealers serving 190 countries**, plus 86 Perkins distributors in 183 countries and 108 FG Wilson distributors in 159 countries. Dealers are independent and nonexclusive, although Caterpillar says its products are usually their principal business.

Dealer agreements grant specified geographic service territories and require sales personnel, service support, product-improvement work and financial/inventory records. Caterpillar sets dealer prices after receiving dealer input about transactional pricing. Either party generally may terminate on **90 days’ notice**. [2025 10-K, Item 1 pp. 5–6](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm).

This arrangement creates reach and service density, but not unilateral channel control. The **$497 million 2025 reduction of prior-period revenue** after new merchandising discounts were applied to equipment still held by dealers is concrete evidence that dealers, inventory age and end-customer pricing can force concessions.

No single dealer, end customer or Cat Financial customer represented a significant credit-risk concentration at year-end 2025. That reduces single-account exposure but does not eliminate correlated construction, mining or energy-cycle risk.

## Suppliers and inputs

Material inputs include steel, castings, forgings, engines/components, electronics, freight and labor. Caterpillar uses global sourcing and long-term commitments but acknowledges shortages, inflation and trade restrictions as risks. It does not disclose a single supplier whose loss would be independently material, so no supplier concentration can be established.

Supplier-finance programs had **$936 million** of confirmed obligations at year-end 2025, with typical supplier terms of 60–90 days. Caterpillar says supplier terms do not change with participation. [2025 10-K, Note 19 p. 110](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm).

The bargaining balance is mixed: Caterpillar’s purchasing scale helps, but tariffs, freight and material costs caused substantial margin pressure in 2025–2026. The evidence does not establish an input-cost advantage rivals cannot match.

## Backlog and contracts

Backlog believed firm was **$51.2 billion at December 31, 2025**, up from $30.0 billion, with $19.3 billion not expected to be filled in 2026. It reached approximately **$78 billion by Q3 2026**. Backlog is evidence of demand and production constraint, not a moat.

Caterpillar does not disclose backlog by customer, cancellation right, deposit, penalty or profitability. Frame agreements can convert into orders over time, and individual prime-power projects are negotiated separately. Therefore, order durability and customer concentration cannot be inferred from the headline backlog.

## Unit economics and capital intensity

Caterpillar does not disclose units shipped, average selling prices, product gross margins, service contribution margins, dealer economics or customer-cohort returns. A true profit per machine, contract or connected asset cannot be calculated.

The available operating proxies are:

| Segment | 2025 segment profit margin | 2024 segment profit margin |
|---|---:|---:|
| Construction Industries | 18.66% | 24.22% |
| Resource Industries | 15.94% | 20.35% |
| Power & Energy | 19.93% | 19.88% |
| Financial Products | 22.89% | 23.00% |

Margins use Caterpillar’s segment-profit measure, not a common GAAP operating-income definition. Construction and Resource margins fell sharply in 2025, while Power & Energy held near 20%.

Services revenue was **$24 billion in 2025**, and more than **1.6 million assets were connected**, but Caterpillar does not disclose service profit, dealer share, renewal rate or capital employed. [2026 proxy, pp. 44 and 53](https://www.sec.gov/Archives/edgar/data/18230/000130817926000358/cat014496-def14a.htm). These figures establish scale, not unit profitability.

Management’s internal OPACC metric charges MP&E and segment net assets at **13% pretax**, showing that management explicitly considers capital cost. Actual segment OPACC and accountable asset balances are not disclosed, so an independent segment return on capital cannot be reproduced.

## Industry structure and competitors

Construction and mining equipment are global, cyclical, capital-intensive markets with several full-line OEMs and many specialist or regional competitors. Entry is possible but difficult at full-line scale because manufacturing, safety/emissions compliance, inventory, parts logistics, dealer support and financing must be built together. Substitution is mainly competing OEM equipment, used equipment, rental and customer deferral—not elimination of the underlying earthmoving or power task.

An outside Yellow Table estimate placed Caterpillar first in 2025 construction-equipment sales at **$37.5 billion and 15.2%**, followed by Komatsu at 11%; this is an unaudited revenue ranking whose category does not match Caterpillar’s segments, so it is directional rather than a valuation input. [Equipment World, “10 Largest Construction Equipment Manufacturers of 2025,” lines 69–92](https://www.equipmentworld.com/market-pulse/article/15827092/worlds-largest-construction-equipment-manufacturers-in-2025).

Primary competitor disclosures show real rivalry:

- Deere Construction & Forestry reported **$11.382 billion** of 2025 sales and **9.0% operating margin**, down from 15.5%, citing volume, pricing incentives and tariffs. [Deere 2025 Annual Report, p. 36](https://s22.q4cdn.com/253594569/files/doc_financials/2025/ar/2025-Deere-Company-Annual-Report.pdf).
- Volvo Construction Equipment reported **SEK 81.641 billion** of sales and **13.3% adjusted operating margin**. [Volvo Group 2025 Annual Report, overview p. 7](https://www.volvogroup.com/content/dam/volvo-group/markets/master/news/2026/feb/5313699-volvo-group---annual-report-2025.pdf).
- Komatsu reported **JPY 4,132.8 billion** of consolidated sales and **13.7% operating margin** for the year ended March 2026. [Komatsu FY2025 results, paragraphs 1–4](https://www.komatsu.jp/en/newsroom/2026/20260428_1).
- Cummins Power Systems, a direct power-generation rival, reported **$7.463 billion** of 2025 sales and **$1.694 billion of segment EBITDA**, or 22.7%. [Cummins 2025 10-K, Power Systems results p. 45](https://investor.cummins.com/sec-filings/annual-reports/content/0000026172-26-000009/cmi-20251231.htm).

The metrics are not perfectly comparable, but they reject a thesis that Caterpillar operates without scaled and profitable competitors. Other important rivals include XCMG, Sany, Hitachi, Liebherr, Wabtec, GE Vernova, Baker Hughes, Rolls-Royce Power Systems and regional generator assemblers.

## Outside-view check

Practitioner commentary consistently named parts availability and dealer support as purchase factors, but also high parts prices, inconsistent dealer service and proprietary diagnostics as sources of dissatisfaction. One owner described Cat parts as easy to obtain but maintenance as expensive; another mining mechanic said local Cat support made a material difference. These are self-selected anecdotes, not verified population evidence. [Reddit r/Heavy_Equipment, “Owning equipment,” comment lines 48–63](https://www.reddit.com/r/Heavy_Equipment/comments/1w4kgw7/owning_equipment/); [Reddit r/caterpillar, “CAT thoughts/opinions,” comments lines 61–95](https://www.reddit.com/r/caterpillar/comments/1faj83f/cat_thoughtsopinions/).

A January 2026 practitioner thread alleged that proprietary diagnostic software and dealer-only fault clearing caused downtime and prompted one operator to move away from Cat. This is unverified, but it identifies right-to-repair and open-diagnostics rules as a plausible erosion channel for switching costs. [Heavy Equipment Forums, opening post and comments #1–3](https://www.heavyequipmentforums.com/threads/heavy-equipment-manufacturers-who-allow-customers-to-make-their-own-repairs.122642/).

## Management, incentives and capital allocation

Joseph Creed became CEO on May 1, 2025 and chairman on April 1, 2026 after a long Caterpillar career. Kyle Epley was CFO by the Q3 2026 call. The 2021–2024 operating record therefore should not be attributed to the current CEO/CFO team.

CEO compensation was approximately 92% variable or at risk. Long-term incentives were 50% performance RSUs, 25% ordinary RSUs and 25% options; performance units use ROIC and relative TSR. Annual incentives were principally enterprise operating profit, OPACC and services revenue. OPACC’s 13% capital charge is a useful discipline, while the exclusion of restructuring from incentive operating profit creates some incentive to classify costs as restructuring. This latter point is a judgment, not evidence of improper reporting. [2026 proxy, pp. 43–53](https://www.sec.gov/Archives/edgar/data/18230/000130817926000358/cat014496-def14a.htm).

Cash use:

- 2025: **2,821 capex, 2,749 dividends and 5,190 repurchases**.
- 9M2026: **2,012 capex, 2,148 dividends, 7,745 repurchases and 893 acquisitions**.
- Repurchases were 7,697 in 2024 and 4,975 in 2023.
- Management’s hierarchy is a mid-A financial position, operating and strategic investment, then dividends and repurchases.
- RPMGlobal was acquired in early 2026 for approximately $790 million; Fabick closed in November with no price disclosed.

Repurchases have materially reduced shares, but the current market quote is excluded by policy, so whether repurchases were made above or below intrinsic value is not assessed here. The returns from RPMGlobal, capacity expansion and Fabick are not yet separately disclosed.

## Governance and ownership

There is one voting class and no controlling holder. At December 31, 2025, reported holders above 5% were Vanguard **46.835 million/10.06%**, State Street **37.742 million/7.4%**, and BlackRock **33.510 million/6.6%**. Directors and executive officers collectively beneficially owned about **1.508 million** shares including near-term exercisable awards; each individual was below 1%, and none of the group’s shares was pledged. [2026 proxy, pp. 78–79](https://www.sec.gov/Archives/edgar/data/18230/000130817926000358/cat014496-def14a.htm).

The CEO also chairs the board, while Debra Reed-Klages serves as lead independent director. Holders of 25% may call a special meeting; shareholders do not have written-consent rights.

Related-party disclosures were quantitatively small: Creed’s brother-in-law received **$183,089** under a 2025 separation agreement, and another executive’s brother-in-law earned about **$210,000** as an employee. Transactions over $120,000 involving directors, officers or immediate family require advance Nominating and Governance Committee approval.

PwC has audited Caterpillar since 1925. PwC issued an unqualified 2025 opinion and management/PwC reported effective internal control with no disclosed material weakness. The century-long auditor tenure is a governance observation, but there is no sourced reporting or auditor concern requiring a financial adjustment.

## Litigation and regulation

Caterpillar reports that:

- Environmental-remediation accruals are not material, with no more than a remote chance of a material aggregate requirement.
- Brazil labor, tax, customs and export-related disputes cannot be reasonably estimated; management believes they will not materially affect consolidated results.
- Other unresolved product-liability, asbestos, contract, employment, environmental, IP, tax and securities matters have no material aggregate reasonably possible loss above accruals, while some ranges cannot be estimated.

These are company assessments, not guarantees. [2025 10-K, Note 22 pp. 114–115](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm). The Q3 2026 10-Q reported no material legal or risk-factor change.

Principal regulatory exposures include:

- U.S. nonroad diesel Tier 4 emissions certification and testing. EPA requires advanced emissions controls; Caterpillar says compliance requires continuing R&D and capital expenditure. [EPA, “Regulations for Emissions from Heavy Equipment,” overview and 40 CFR Parts 1039/1065/1068](https://www.epa.gov/regulations-emissions-vehicles-and-engines/regulations-emissions-heavy-equipment-compression).
- EU Machinery Regulation 2023/1230, applicable January 20, 2027, including safety obligations for machinery and certain software/learning systems. [EUR-Lex, Regulation 2023/1230, Article 54 and Annex III](https://eur-lex.europa.eu/eli/reg/2023/1230/en).
- EU Data Act 2023/2854, applicable from September 12, 2025, requiring access to certain connected-product and related-service data. This can weaken exclusive control of telematics data and service relationships. [EUR-Lex, Regulation 2023/2854, Chapter II and Article 50](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32023R2854).
- Credit, collection, interest-rate, insurance and consumer-disclosure regulation for Financial Products.
- Trade controls, sanctions, customs, tariffs, anti-corruption and environmental regulation across a large global footprint.

# Competitive-advantage assessment

Only two current mechanisms meet the stated moat test.

The worldwide distribution/service system is classified as distribution and ecosystem control because the relevant barrier is the installed dealer and parts-support infrastructure, not Caterpillar’s size itself. The contrary evidence is meaningful: dealers are independent, nonexclusive and terminable on 90 days’ notice, and the 2025 merchandising adjustment demonstrates dealer/channel power.

Fleet-level switching costs are classified separately. Customers operating long-lived Cat machines may hold Cat parts inventories, train technicians/operators, use Cat diagnostics and telematics, and rely on dealer service commitments. This supports repeated parts, repair, rebuild and finance demand. It is not permanent for an individual customer: replacement cycles, interoperable diagnostics, right-to-repair rules and data-access regulation can end it.

Brand, patents, backlog, market share, autonomy and Financial Products funding are not accepted as independent moats because Caterpillar has not supplied the necessary evidence of a protected premium, unique legal protection, unmatched cost or funding advantage, or data rivals cannot reproduce.

# Evidence limitations that matter later

1. No unit shipments, average prices, product gross margins or segment capital bases are disclosed.
2. Services revenue lacks profit, dealer-share, retention and contract-duration data.
3. Backlog lacks customer concentration, cancellation, deposit and penalty detail.
4. The Fabick purchase price and financing are undisclosed.
5. Valuation-date cash and debt cannot be exactly rolled forward from September 30.
6. Pure leased-fleet disposal proceeds cannot be separated from ordinary PP&E disposal proceeds.
7. The Q4 portion of the 2025 dealer-discount adjustment is not disclosed.
8. No current fully diluted spot share count is published.

# Required closing tables

## Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 67,589 sourced | 58,640 sourced | 48,456 sourced | **77,773 derived** |
| Net income attributable to common | 8,884 sourced | 9,429 sourced | 6,482 sourced | **11,831 derived** |
| D&A | 2,262 sourced | 1,826 sourced | 1,664 sourced | **2,424 derived** |
| Capex excluding equipment leased to others | 2,821 sourced | 2,012 sourced | 1,923 sourced | **2,910 derived** |
| Working-capital investment | 348 derived from filing lines | 1,678 derived | 806 derived | **1,220 derived** |

## Segments

The latest annual filing’s basis is shown. Corporate items and eliminations are a derived reconciliation line. Caterpillar subsequently moved Rail from Power & Energy to Resource Industries in 2026, so later interim segment comparisons require the recast data.

| Segment | Revenue, FY2025 | Revenue, FY2024 | Operating income/segment profit, FY2025 | Operating income/segment profit, FY2024 |
|---|---:|---:|---:|---:|
| Construction Industries | 25,060 | 25,455 | 4,675 | 6,165 |
| Resource Industries | 12,474 | 12,471 | 1,988 | 2,538 |
| Power & Energy | 32,201 | 28,854 | 6,418 | 5,736 |
| Financial Products | 4,220 | 4,053 | 966 | 932 |
| All Other | 327 | 344 | −8 | 43 |
| Corporate items and eliminations | −6,693 | −6,368 | −2,888 | −2,342 |
| **Consolidated** | **67,589** | **64,809** | **11,151** | **13,072** |

Source: [2025 10-K, Note 23 pp. 116–121](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm).

## Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Worldwide dealer, parts and service system | Whole company | Distribution and ecosystem control | Retained equipment and aftermarket demand; shorter downtime; supports financing and resale | 150 Cat dealers across 190 countries, territorial service obligations, dealer-specific investment, global parts centers and established service workflow cannot be replicated quickly at equivalent geographic density | Material dealer defections under 90-day termination rights; rivals match parts/service coverage; disintermediation or poor dealer economics erode customer preference | **Structural**, but attacked by dealer power, rival investment and execution failure |
| Installed-fleet service and workflow switching costs | Whole company | Switching costs and lock-in | Captive or retained parts, service, rebuild, telematics and some financing demand over machine life | Existing fleets use Cat-specific parts, technician/operator training, diagnostics, telematics and dealer support; changing brand can require retraining, parts/tool replacement and new service relationships | Individual asset/fleet replacement; open diagnostics/right-to-repair; EU Data Act access; third-party parts/service improvement; unacceptable Cat pricing or downtime | **Structural at the overlapping-fleet level**; each individual machine is time-boxed to replacement |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Caterpillar brand | Brand/trust benefit is plausible, but no measured price premium or preference was disclosed; 2025 price concessions are contrary evidence | Outcome probability only if later primary evidence measures willingness to pay |
| Product quality, reliability and autonomy | Product merit; capable competitors offer comparable equipment and autonomy | Revenue/margin assumptions and execution risk |
| Market leadership and 15.2% outside share estimate | Result mistaken for cause; the distribution/service mechanism is assessed separately | Industry position and scale context |
| $78 billion backlog | Result mistaken for cause; cancellation, concentration and profit are undisclosed | Near-term demand evidence and execution/cancellation risk |
| $24 billion services revenue and 1.6 million connected assets | Scale/results, not barriers by themselves | Supports distribution and switching-cost mechanisms only |
| Broad product portfolio and geographic diversification | Cushion/diversification | Cyclicality and funding resilience |
| Patent portfolio | No specific issued patent, economic benefit, expiry or design-around barrier was tied to material earnings | Nowhere until product-specific evidence exists |
| Emissions certifications | Regulatory compliance is available to qualified rivals | Required cost, execution and regulatory risk |
| Proprietary connected-machine data | Contingent/unproven: no evidence establishes that rivals cannot build comparable data; EU Data Act can compel access | Outcome probability and moat-erosion risk |
| Manufacturing scale or purchasing power | Size is a result; filings do not demonstrate a protected lower unit cost versus Komatsu, Deere, Volvo or Chinese rivals | Margin assumptions, not terminal moat |
| Cat Financial | Captive finance supports sales, but banks and rival OEM finance companies compete and no unmatched funding cost was established | Funding, credit-cycle and liquidity analysis |
| Power & Energy capacity lead | Head start; current capacity constraints and long lead times do not prevent rival investment or substitution | Execution and demand-conversion risk |
| Data-center, infrastructure and mining opportunity | Market opportunity attracts entry | Outcome construction, not terminal advantage |
| RPMGlobal and Fabick acquisitions | Contingent/unproven; purchase economics and integration results are unavailable | Capital-allocation and execution risk |
| Management culture, R&D and capex | Capability claim without quantified result rivals cannot match | Execution assumptions |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How firm and concentrated is the Power & Energy backlog? | Backlog reached about 78,000; large-engine/turbine orders extend into 2029–2030 and 58% of total backlog is expected within 12 months, but cancellation and customer concentration are undisclosed. [Q3 transcript pp. 16–17](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf) | Backlog by customer/application/year, deposits, cancellation rights, penalties and frame-agreement conversion history |
| What does the $24 billion services business earn? | Revenue and connected assets are disclosed, but margins, dealer share and retention are not. [2026 proxy pp. 44, 53](https://www.sec.gov/Archives/edgar/data/18230/000130817926000358/cat014496-def14a.htm) | Services gross/operating profit, attach and renewal rates, dealer economics and cohort revenue per installed asset |
| How durable is the independent dealer network? | Broad geographic coverage and required investment support the moat, but agreements are nonexclusive and terminable in 90 days; the 497 dealer-discount adjustment and Fabick acquisition show channel tension/transition risk. | Dealer concentration, churn, dealer return on capital, territory economics and the Fabick purchase terms |
| Can Caterpillar recover tariffs through price without losing share? | 2026 tariff-cost guidance is 2,200 excluding 520 recoveries; 2025 had unfavorable price realization and a 497 prior-period discount adjustment. | Segment price/cost bridge after refunds, order win/loss data and dealer/end-user elasticity |
| What return will Power & Energy capacity spending earn? | Capacity is the stated growth constraint; 2026 capex guidance is 3,300, but incremental capacity and capital by product are not disclosed. | Incremental output, product-level margin, capacity start dates and project capital |
| Is current Cat Financial credit performance through-cycle? | Past dues of 1.31% and allowance of 0.91% are low while the finance portfolio and debt are growing. | Vintage loss curves, stressed residual values, funding spread and performance through a construction/mining downturn |
| How much of the TTM working-capital investment reverses? | TTM WC investment is 1,220 despite 4,002 of 9M2026 customer-advance inflow; inventory and receivables grew materially. | Backlog-linked advances, dealer inventory by segment and delivery-related inventory unwind |
| What did Fabick cost and how was it financed? | The acquisition closed November 2 and covers 37 locations; no price, earnings or funding was disclosed. [Company release](https://www.caterpillar.com/en/news/corporate-press-releases/h/caterpillar-inc-acquires-fabick-cat-dealership.html) | Purchase-price allocation, cash/debt consideration and pro forma revenue/profit |
| What were valuation-date excess assets and debt? | September excess liquid assets are estimated at 3,529; Fabick and a November 13 note issuance occurred afterward, while other cash/debt movements are unavailable. | A post-closing balance sheet or next filing’s acquisition and debt roll-forward |