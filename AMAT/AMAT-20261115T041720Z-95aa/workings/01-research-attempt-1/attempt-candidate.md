# Applied Materials, Inc. (NASDAQ: AMAT) — Research stage

## Scope and evidence status

**Valuation date:** November 14, 2026, America/Chicago, read from the shell as `2026-11-14 22:17:31 -06:00`.

**Security:** Applied Materials, Inc. common stock, $0.01 par value, listed on the Nasdaq Global Select Market under **AMAT**. There is one publicly traded common class; the valuation therefore attaches to that class. [S2]

Applied had released FY2026 results for the year ended October 25, 2026 in a Form 8-K, but had not yet filed the FY2026 Form 10-K. Consequently:

- FY2021–FY2025 figures are from filed, audited annual reports.
- FY2026 figures are company-reported but unaudited.
- The latest full interim filing is the Form 10-Q for the quarter ended July 26, 2026.
- No market price, analyst target, consensus estimate or reverse DCF enters this research.

Unless otherwise stated, dollar amounts are **USD millions**. “Sourced fact,” “derived” and “judgment” indicate evidence status. Calculations are reproduced in [01-research-amat.ps1](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261115T041720Z-95aa/workings/01-research-amat.ps1).

## Baseline financial inputs

### Trailing twelve months

Because FY2026 had ended and full-year results had been released, current YTD and prior-year YTD are both twelve months. The required bridge is therefore audited FY2025 plus unaudited FY2026 minus audited FY2025. It algebraically equals FY2026 but preserves the filing bridge.

| Line | FY2025 annual filing | FY2026 current YTD | FY2025 prior-year YTD | TTM calculation | TTM |
|---|---:|---:|---:|---:|---:|
| Revenue | 28,368 | 34,446 | 28,368 | 28,368 + 34,446 − 28,368 | **34,446** |
| Net income attributable to Applied common shareholders | 6,998 | 10,088 | 6,998 | 6,998 + 10,088 − 6,998 | **10,088** |
| Depreciation and amortization | 435 | 571 | 435 | 435 + 571 − 435 | **571** |
| Capital expenditures | 2,260 | 2,672 | 2,260 | 2,260 + 2,672 − 2,260 | **2,672** |
| Working-capital investment | 200 | 1,936 | 200 | 200 + 1,936 − 200 | **1,936** |

These are sourced statement amounts except working-capital investment, which is derived as the negative of the cash-flow statement’s net change in operating assets and liabilities. The figures were separately re-added in decimal arithmetic. [S1][S3]

### Owner cash flow bridge

Reported, unnormalized TTM owner cash flow is:

\[
10{,}088 + 571 - 2{,}672 - 1{,}936 - (258-6) + 0
= \mathbf{5{,}799}
\]

Where:

- $10,088 net income is already after interest, minority claims and SBC expense.
- $571 D&A is added back.
- $2,672 capex and $1,936 working-capital investment are deducted.
- Other identified reinvestment is $258 cash acquisitions less $6 asset-sale proceeds.
- Net borrowing is zero: no term-debt issuance or repayment, and $500 of commercial-paper proceeds equaled $500 of repayments.
- SBC is **not** added back.
- Purchases of investments are not deducted here because cash and investments are separately considered as balance-sheet assets; deducting them and separately valuing them would count them twice. [S1]

The $5,799 is a **derived reported baseline, not normalized owner cash flow**. FY2026 net income includes a $253 export-control settlement expense, an $8 restructuring charge, a $296 unrealized strategic-investment gain, tax adjustments and recurring acquired-intangible amortization. Later stages must decide normalization item by item.

### Six-year financial history

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | Capex/revenue | D&A/revenue | Working-capital investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 23,063 | 47.32% | 29.87% | 25.53% | 2.90% | 1.71% | 5.83% | 1.50% |
| 2022 | 25,785 | 46.51% | 30.20% | 25.31% | 3.05% | 1.72% | 6.95% | 1.60% |
| 2023 | 26,517 | 46.70% | 28.86% | 25.86% | 4.17% | 1.94% | −2.92% | 1.85% |
| 2024 | 27,176 | 47.46% | 28.95% | 26.41% | 4.38% | 1.44% | −4.11% | 2.12% |
| 2025 | 28,368 | 48.67% | 29.22% | 24.67% | 7.97% | 1.53% | 0.71% | 2.33% |
| 2026 | 34,446 | 49.99% | 32.19% | 29.29% | 7.76% | 1.66% | 5.62% | 2.09% proxy |

Margins and ratios are derived from sourced filing amounts. FY2021–FY2025 SBC is expense disclosed in the annual reports; FY2026’s $719 is the cash-flow statement’s stock-compensation adjustment and is only a proxy until the FY2026 10-K provides the expense note. [S1][S3–S7]

What the history establishes without forecasting:

- Revenue rose 49.36% from FY2021 to FY2026, derived from $23,063 to $34,446.
- FY2026 contained an unusually large revenue and margin step-up: revenue increased $6,078 and operating income $2,798, a 46.03% consolidated incremental operating margin.
- Capex moved from 2.9%–4.4% of revenue in FY2021–FY2024 to about 8% in FY2025–FY2026, principally during a major infrastructure and capacity-investment period.
- Working capital is volatile enough to materially alter owner cash: FY2023 and FY2024 released $775 and $1,117, while FY2026 absorbed $1,936.
- FY2026 reported net margin is not a clean steady-state measure because of investment gains, the BIS settlement and tax items.

### Items requiring explicit normalization decisions

The following are the company’s signed adjustments from GAAP to its non-GAAP net income. Positive amounts increase non-GAAP income; negative amounts remove gains or tax benefits. They are disclosed items, not automatically accepted normalizations.

| FY | Signed items in company reconciliation | GAAP location and treatment |
|---|---|---|
| 2021 | Acquired-intangible amortization +47; integration/deal +46; temporary COVID compensation +24; severance +157; Kokusai deal termination fee +154; other +6; realized strategic-investment gain −43; unrealized gain −56; intra-entity transfer tax +64; prior-year tax +33; tax effect −33 | Operating costs; investment gains in interest/other income; tax items in provision. Severance, termination fee and temporary COVID cost are plausibly non-recurring. Amortization and integration had recurred. |
| 2022 | Amortization +39; integration +34; severance reversal −4; realized investment gain −3; unrealized gain −4; intra-entity transfer tax +252; prior-year tax benefit −80; tax effect −3 | Same lines. Recurring amortization should not be added again after D&A is already added in owner cash flow. |
| 2023 | Amortization +43; integration +22; realized loss/dividends/impairments +107; unrealized gain −134; earn-out gain −15; intra-entity tax benefit −40; prior-year tax benefit −31; tax effect −6 | Investment marks are non-operating but relate to assets that may be valued separately. |
| 2024 | Amortization +42; integration +12; long-lived asset impairment +3; realized investment loss/dividends/impairments +11; unrealized gain −31; intra-entity transfer tax +24; prior-year tax benefit −25; tax effect −3 | Impairment is identified separately; recurring amortization remains within D&A. |
| 2025 | Amortization +45; integration +6; goodwill impairment +41; restructuring +181; realized investment gain −66; unrealized gain −755; FX loss on strategic investment +23; asset-sale gain −44; intra-entity transfer tax +777; prior-year tax/other +313; tax effect +88 | Restructuring was principally a workforce-reduction plan. The $777 includes $118 of intangible-related tax and a $659 Singapore deferred-tax-asset remeasurement. The $313 includes a $403 CAMT-credit valuation allowance. |
| 2026 TTM | Amortization +51; integration +16; BIS settlement +253; restructuring +8; realized investment loss/dividends/impairments +4; unrealized investment gain −296; intra-entity transfer tax +145; prior-year tax/other −24; tax effect +56 | Legal settlement and restructuring are operating expenses; investment marks are in interest and other income; tax items are in the provision. |

[S1][S8–S12]

The later normalization should therefore:

1. remove the $253 legal settlement only if treating the underlying compliance failure and monitoring cost separately;
2. avoid adding acquired amortization twice because owner cash already adds total D&A;
3. remove investment gains or losses from normalized operations only if the underlying investments are valued separately;
4. use a sustainable cash-tax rate rather than mechanically accepting either GAAP or company non-GAAP tax rates.

### Current company guidance

For fiscal Q1 2027, Applied guided to revenue of **$11.1 billion ± $0.5 billion** and non-GAAP diluted EPS of **$4.35 ± $0.20**. The EPS guidance excludes about $0.01 per share of acquired-intangible amortization and includes about $0.04 per share of a tax benefit. This is a sourced company outlook, not a selected forecast assumption. [S1, pp. 1 and 6]

## Segment economics and presentation change

### Latest annual filing basis: FY2025 versus FY2024

The FY2025 10-K had two reportable segments. Display and other small operations, together with unallocated corporate costs, were in Corporate and Other.

| FY2025 annual-report basis | FY2025 revenue | FY2024 revenue | FY2025 operating income | FY2024 operating income |
|---|---:|---:|---:|---:|
| Semiconductor Systems | 20,798 | 19,911 | 7,379 | 6,981 |
| Applied Global Services | 6,385 | 6,225 | 1,792 | 1,812 |
| Corporate and Other, including unallocated costs | 1,185 | 1,040 | (882) | (926) |
| Total | **28,368** | **27,176** | **8,289** | **7,867** |

Corporate and Other included Display results plus unallocated management, finance, legal, HR, corporate RD&E, IT and occupancy costs. [S3, MD&A and Note 15]

### FY2026 recast basis

Beginning in FY2026, Applied:

- moved 200mm equipment from AGS to Semiconductor Systems; and
- fully allocated corporate support costs to the businesses.

It recast FY2025 for comparability. On the recast basis, FY2025 Semiconductor revenue was $643 higher and AGS revenue $643 lower than the prior annual presentation. Operating income shifted by −$470 in Semiconductor, −$245 in AGS and +$715 in Other, with no consolidated effect. Apparent segment-margin movements across unrecast and recast presentations are therefore partly accounting presentation, not economics. [S1, pp. 9 and 15]

On the comparable FY2026/FY2025 basis:

- Semiconductor Systems revenue rose $4,701 and operating income $2,368, a derived 50.37% incremental operating margin.
- AGS revenue rose $1,159 and operating income $492, a 42.45% incremental margin.
- Other revenue rose $218 while its operating loss widened by $62.

## Balance sheet, debt and shares

### Cash, investments and excess assets

At October 25, 2026, Applied reported:

| Item | Amount | Status |
|---|---:|---|
| Cash and cash equivalents | 7,239 | Sourced fact |
| Short-term investments | 2,100 | Sourced fact |
| Long-term investments | 4,756 | Sourced fact |
| Total cash and investments | **14,095** | Derived |
| Judgmental minimum operating balance | **3,000** | Judgment |
| Pre-commitment excess assets | **11,095** | Derived upper bound |
| Debt, carrying value | **6,532** | Sourced fact |
| Pre-Besi net excess after debt | **4,563** | Derived upper bound |

The $3,000 minimum is a judgment: it is approximately one month of FY2026 revenue and provides liquidity against working-capital volatility, supplier commitments and the capital-equipment cycle. It is not company guidance.

The $11,095 should not yet be used as freely distributable cash without adjustment:

- $57 of restricted cash held in deferred-compensation arrangements was excluded.
- At July 2026, investments included $2,421 of equity investments; tax, volatility and liquidity differ from cash.
- On October 26, 2026, Applied agreed to increase its Besi ownership from roughly 9% to approximately 20%. Consideration and shares to be purchased were not disclosed.
- As of the valuation date, Besi’s SEC filing indicated the HSR waiting period was scheduled to expire on November 19, 2026 unless terminated or extended. The commitment therefore post-dated the reported balance sheet and remained pending.

Accordingly, **$4,563 is a pre-Besi net-excess upper bound, not a final valuation adjustment**. The eventual Besi payment must reduce cash or increase another funding claim exactly once. [S1][S2][S19–S21]

### Debt

The latest detailed debt note disclosed $6,600 principal:

| Instrument | Principal | Coupon/maturity |
|---|---:|---|
| Commercial paper | 100 | Short term |
| Senior notes | 1,200 | 3.30%, 2027 |
| Senior notes | 700 | 4.80%, 2029 |
| Senior notes | 750 | 1.75%, 2030 |
| Senior notes | 550 | 4.00%, 2031 |
| Senior notes | 500 | 5.10%, 2035 |
| Senior notes | 450 | 4.60%, 2036 |
| Senior notes | 600 | 5.85%, 2041 |
| Senior notes | 1,000 | 4.35%, 2047 |
| Senior notes | 750 | 2.75%, 2050 |
| **Total principal** | **6,600** |  |

The FY2026 year-end carrying amount was $6,532, $68 below principal because of discounts and issuance costs. The $2 billion five-year revolver runs to 2030 and was undrawn at the latest interim date. The separate $2 billion 364-day facility expired in September 2026 and is not treated as valuation-date liquidity. [S1][S2, Note 9]

### Diluted share count

The latest filed cover page reported **793.597443 million shares outstanding on July 26, 2026**. FY2026 Q4 weighted-average shares were 793 million basic and 798 million diluted, implying about 5 million incremental dilutive shares.

The best-supported valuation-date diluted count is therefore **798 million shares**. This is a judgment using the latest-quarter diluted average because a valuation-date option-by-option treasury-stock calculation and an FY2026 10-K cover count were unavailable. [S1][S2]

## Company investigation

### Business model

| Business | What it sells | Customer and revenue model | Main cash-flow drivers |
|---|---|---|---|
| Semiconductor Systems | Deposition, etch, rapid thermal processing, CMP, metrology/inspection, ion implantation, wafer-level packaging and related systems | Direct sales to foundry/logic, DRAM and NAND manufacturers. Equipment revenue is generally recognized at transfer of control, usually shipment or acceptance depending on terms. | Wafer-fab-equipment spending, process steps per wafer, technology-node transitions, tool-of-record wins, system ASP and mix, material/manufacturing cost, R&D and working capital. |
| Applied Global Services | Spares, upgrades, maintenance, services and factory-automation software for the installed base | Transactional spares and upgrades plus subscription/service arrangements. Tangible products are recognized at a point in time and service over time; most service obligations are within 12 months. | Installed-base utilization and age, service attachment and renewal, spares consumption, upgrades, software mix and field-service productivity. |
| Other | Primarily display-manufacturing equipment and smaller businesses | Direct capital-equipment sales into a concentrated, cyclical display market | Display-fab investment, panel profitability and display-technology transitions. |

[S3, Item 1 and revenue-recognition note]

Contracts are generally purchase orders, master agreements or sales orders. Payment is usually due after shipment or service, with some amounts tied to technical acceptance; deposits may be required. There is generally no significant financing component. Configured systems create non-recoverable costs if orders are cancelled, but customers may delay or cancel subject to possible penalties. [S3]

At FY2025 year-end, backlog was $15,002: $7,105 Semiconductor Systems, $7,141 AGS and $756 Corporate and Other. Approximately 31% was not expected within 12 months. Backlog is evidence of commitments but not a moat or a forecast because amendments, cancellations, export rules and delivery changes can alter conversion. [S3, Item 1, “Backlog”]

### Operating drivers

The few variables most directly controlling owner cash are:

1. fab capital spending and process complexity;
2. Applied’s share of each process step and system ASP/mix;
3. gross margin, particularly materials, manufacturing and premium-product mix;
4. AGS service attachment, renewal and installed-base utilization;
5. R&D required to remain qualified at new nodes;
6. capex for EPIC and manufacturing infrastructure;
7. working-capital absorption around rapid shipment growth; and
8. export licenses, tax incentives and cash taxes.

FY2026 Semiconductor revenue mix was approximately 63% foundry/logic, 30% DRAM and 7% NAND. Geography was 27% China, 26% Taiwan, 18% Korea, 12% United States, 8% Japan, 5% Europe and 4% Southeast Asia. Geographic sales are not customer nationality and do not eliminate concentration risk. [S1, pp. 7–9]

### Customers and bargaining power

Two customers represented 19% and 15% of FY2025 revenue, versus 12% and 11% in FY2024 and 19% and 15% in FY2023. In the first nine months of FY2026, two customers represented 20% and 14%. Names were not disclosed. Thus the two largest customers accounted for roughly one-third of revenue, giving them substantial price, payment, qualification and intellectual-property bargaining leverage. [S2, revenue-concentration note; S3]

Applied itself warns that large customers seek price reductions and more favorable payment, warranty and IP terms. Customer qualification also cuts both ways: it can retain an incumbent tool, but major customers have resources and motivation to qualify second sources. [S3, Risk Factors]

### Suppliers

Manufacturing consists substantially of assembly, integration and test of proprietary and commercially sourced components. Applied uses contract manufacturers and qualified suppliers across the United States, Singapore, Japan, China, Korea, Taiwan, Israel and Europe. Some key parts have only one or a limited number of qualified suppliers. [S3, Item 1]

Supplier bargaining power is therefore uneven:

- commodity and multi-source parts are substitutable;
- specialized precision components and qualified subassemblies can constrain production;
- changing supplier often requires engineering and qualification work;
- rare-earth controls, tariffs, PFAS/HFC regulation and logistics can raise cost or delay shipments.

No exclusive input access was found that would qualify as a cornered-resource moat.

### Unit and incremental economics

Applied does not disclose shipments, average system prices, service attachment, subscription renewal, service gross profit by cohort, customer acquisition cost or profit per chamber. It is therefore impossible to establish reliable unit-, customer- or contract-level economics from public filings.

The nearest supported measures are segment margins and incremental economics:

| Segment, recast basis | FY2025 operating margin | FY2026 operating margin | Revenue change | Operating-income change | Incremental margin |
|---|---:|---:|---:|---:|---:|
| Semiconductor Systems | 32.22% | 35.49% | 4,701 | 2,368 | 50.37% |
| AGS | 26.94% | 29.55% | 1,159 | 492 | 42.45% |
| Other | −14.09% | −16.32% | 218 | (62) | −28.44% |
| Consolidated | 29.22% | 32.19% | 6,078 | 2,798 | 46.03% |

These derived figures show substantial operating leverage in FY2026, but do not establish how durable it is or whether price, product mix, utilization or temporarily favorable costs drove it.

A reported ROIC cross-check, using after-tax operating income divided by average equity plus debt less cash and investments, produced **46.22% for FY2025** and **59.45% for FY2026**. Those are derived, unnormalized figures: they use unusually affected GAAP tax rates, omit normalization of legal and investment items, and treat construction in progress and government incentives mechanically. They show high reported capital productivity, not a forecast return.

### Industry structure and competitors

Semiconductor equipment is an oligopoly by process category, but different vendors lead different steps. Applied’s 2026 investor presentation estimated the WFE spending pool as deposition 23%, etch 19%, materials modification/treatment 15%, metrology/inspection 15% and lithography 29%. Applied claimed roughly 2.5 times the nearest rival in deposition, leadership in conductor etch for advanced logic/DRAM, more than twice the nearest rival in materials modification excluding partnerships, and about twice the nearest rival in e-beam. These are company category claims, not independently verified market-share facts. [S13, p. 10]

A secondary Gartner table reproduced by DBS estimated 2025 total WFE shares of ASML 22.2%, Applied 17.0%, Lam 13.2%, Tokyo Electron 10.4% and KLA 8.1%. It is useful for structure but is not primary evidence and does not enter an assumption. [O1, p. 5]

Latest primary-source peer economics show the competitive quality of the group:

| Company | Period | Revenue | Derived/reported operating economics | Main overlap |
|---|---|---:|---|---|
| Applied Materials | FY2026 | $34.446bn | 32.2% operating margin | Deposition, etch, process control, CMP, implant, packaging, services |
| Lam Research | FY2026 | $23.233bn | $8.199bn derived operating income; 35.3% margin | Etch and deposition |
| KLA | FY2026 | $13.579bn | $5.660bn derived operating income; 41.7% margin | Metrology and inspection |
| ASML | 2025 | €32.7bn | 52.8% gross margin; €9.6bn net income | Lithography; indirect competition for fab-capex allocation |
| Tokyo Electron | FY2026 | ¥2.4435tn | ¥624.9bn operating income; 25.6% margin | Etch, deposition, coating/develop and thermal processing |

[S1][S14–S17]

Other relevant rivals include ASM International in ALD/epitaxy, Hitachi High-Tech in e-beam/process control, Ebara in CMP, and Chinese vendors including NAURA, AMEC, Piotech and ACM Research. The mapping is a judgment based on their disclosed product sets and Applied’s category descriptions.

Government research shows high supplier-country concentration in several equipment categories—North American suppliers represented an estimated 56.7% of CMP, 95.9% of ion implantation, 67.1% of deposition, 53.3% of etch/clean and 70.7% of diagnostic equipment in 2023. These are jurisdiction shares, not Applied-specific shares. [S18, p. 27]

Entry barriers include sustained R&D, precision manufacturing, process integration, customer qualification and near-site service. They are meaningful, but not absolute: Chinese industrial support and restrictions on U.S. vendors give local competitors protected opportunities to qualify tools. A trade-press report about record Chinese equipment-vendor revenue and pricing pressure is a lead consistent with this risk; the primary evidence is Applied’s own warning that controls and local incentives can benefit domestic and foreign rivals. [O2][S2][S3]

Substitution threats are mainly:

- new device architectures moving value between process steps;
- rival process integration eliminating or combining steps;
- customers qualifying competing platforms at node transitions;
- greater lithography spending crowding out other WFE categories; and
- domestically supported Chinese tools replacing restricted U.S. supply.

### Management and capital allocation

Gary Dickerson has served as CEO since 2013. Brice Hill is CFO, Prabu Raja leads Semiconductor Products and Timothy Deane leads AGS. [S3, executive-officer section]

From FY2021 through FY2026, Applied deployed:

| Use of cash | Six-year amount |
|---|---:|
| Share repurchases | 23,937 |
| Dividends | 6,833 |
| Capital expenditures | 8,683 |
| Cash acquisitions | 765 |

These are sourced cash-flow amounts summed in decimal arithmetic. Strategic equity-investment purchases are excluded because they remain assets rather than completed business acquisitions.

Over the same interval:

- revenue rose 49.36%, from $23,063 to $34,446;
- shares declined approximately 11.03%, from about 892 million at FY2021 year-end to 793.597 million on the latest cover page.

Those results show that buybacks reduced dilution materially, but do not establish whether repurchases created value because market prices are deliberately excluded.

Applied bought an initial approximately 9% Besi stake in April 2025 and then agreed in October 2026 to increase it to approximately 20%. The first announcement said Applied did not then intend to acquire more shares, so the later expansion is evidence that capital-allocation intent changed as the packaging partnership developed. The undisclosed cost prevents assessment of its return or effect on excess cash. [S19–S21]

CEO FY2025 compensation was $29.649 million. The CEO’s long-term incentive mix was 75% performance stock units and 25% restricted stock units; PSUs were weighted 50% to non-GAAP economic profit and 50% to relative TSR. The CEO share-ownership requirement was six times salary, versus three times for other named executives. These incentives align management with profit and shareholder return but may also encourage reliance on non-GAAP measures and buybacks. [S22, pp. 34, 47 and 60]

### Governance and ownership

There is one common class with one vote per share, no disclosed controlling shareholder and no dual-class control. Directors are subject to related-party transaction policies. No material related-party transaction was identified in the reviewed proxy. [S22]

The proxy listed BlackRock at 9.69% and Vanguard at 9.35%, but its underlying dates were stale. A later Vanguard Schedule 13G reported 59.459 million shares, or 7.49%, as of March 31, 2026. Directors and officers collectively held 2.406 million shares, less than 1%; Gary Dickerson held approximately 1.399 million. [S22][S23]

KPMG has audited Applied since 2004 and gave unqualified opinions on FY2025 financial statements and internal control. Its critical audit matter was whether sufficient audit evidence was obtained for revenue, reflecting the scale and geographic dispersion of transactions rather than a stated misstatement. The BIS export-control failure is a trade-compliance failure; it does not, by itself, contradict the auditor’s financial-reporting internal-control opinion. [S3, pp. 45–46]

### Litigation, regulation and tax

The most material current legal matter is the February 2026 BIS settlement:

- Applied agreed to pay approximately $252.5 million for 56 export-control violations involving ion-implant equipment shipped through Korea to an Entity List customer in China in 2021–2022.
- BIS described it as its second-largest administrative penalty.
- The settlement imposes compliance audits for 2026 and 2027, with reports due July 1, 2027 and July 1, 2028.
- A three-year suspended denial order can be activated, and licenses revoked or denied, if Applied fails to comply.
- Applied reported that DOJ and SEC inquiries concerning the matter were closed without action.

[S24–S26]

The financial exposure is therefore not limited to the paid settlement. The larger continuing risks are license availability, compliance cost, operational restrictions and possible activation of the denial order.

Other regulation with cash-flow relevance includes:

- expanding U.S. export controls, tariffs and retaliatory measures;
- China’s industrial support for domestic equipment vendors;
- the OECD global minimum tax, which began materially raising foreign taxes in FY2026, principally in Singapore;
- Singapore conditional reduced tax rates beginning to expire from FY2030;
- U.S. legislation allowing current R&D expensing and increasing the qualifying CHIPS investment credit to 35%, while potentially constraining use of corporate alternative minimum-tax credits;
- environmental, chemical and climate-reporting rules, including risks involving PFAS, HFCs and controlled inputs.

[S2, tax and risk sections]

No license, reimbursement position or government approval was identified that grants Applied an exclusive right to sell semiconductor equipment. Government incentives support funding but are also available to competitors and carry investment, employment, audit and clawback conditions.

## Competitive-advantage assessment

Three current barriers meet the policy definition of a moat.

### 1. Semiconductor Systems patent and trade-secret portfolio

Applied reported more than 23,500 active patents and applications and extensive trade secrets, while also stating that no single patent is material. The benefit is retained process positions and the ability to price differentiated equipment above unprotected commodity tools. The barrier is the portfolio, embedded recipes and trade-secret process knowledge—not simply R&D spending. [S3, Item 1]

This is structural at portfolio level if replenished, but not permanent at the individual-patent level. Design-around, invalidation, employee leakage and technological change are the erosion channels.

### 2. Semiconductor qualification switching costs

Tool selection occurs early in a customer’s technology development and requires process qualification, yield learning, engineering time and fab integration. Once a platform becomes the tool of record for a process generation, changing it can require downtime, retraining and renewed yield risk. The benefit is retained demand and reduced price-only switching. [S3]

This moat is **time-boxed per tool and process generation**. It can end at a node or architecture transition, when the customer deliberately qualifies another source, or when export rules force substitution. Customer concentration and sophisticated procurement weaken, but do not eliminate, it.

### 3. AGS installed-base service ecosystem

AGS has access to Applied’s proprietary installed equipment, parts, upgrades, service knowledge, automation software and trained field engineers located near fabs. The benefit is captive or retained demand for maintenance, spares, upgrades and software. The barrier is not installed-base size by itself; it is proprietary tool access and accumulated local service capability that independent rivals cannot immediately reproduce. [S3]

This is structural while Applied continues placing systems and supporting them. It ends for an individual unit at retirement or replacement and can erode through third-party or in-house service, customer bargaining power, export restrictions or poor service execution.

No supported network effect, structural cost advantage, counter-positioning, regulatory exclusivity, exclusive input resource or uniquely cheaper funding was found.

## Outside views and contrary leads

Outside evidence was used only to identify issues, not to set forecasts or assumptions.

- Trade press reports rising Chinese equipment-vendor revenue and pricing pressure. This is not independently sufficient evidence of share loss, but it directs attention to the primary filing risk that export controls and government support can accelerate local substitution. [O2]
- Glassdoor showed approximately 3.9/5 across about 4,694 reviews, with lower scores for senior management and work-life balance. Recent reviews praised learning opportunities but described business-unit inconsistency. [O3]
- Indeed’s installation-and-maintenance reviews showed roughly 3.8/5 overall, with lower work-life and management ratings. [O4]
- A semiconductor-industry Reddit discussion described high travel and burnout among field-service engineers but transferable technical skills. It is anecdotal and unverified. [O5]

The employee evidence is self-selected and cannot establish workforce quality or turnover. It does, however, identify execution risks for AGS’s near-site field-service barrier: burnout, inconsistent local management and retention of specialized engineers.

## Principal limitations

1. FY2026 statements are unaudited and the detailed annual tax, SBC, investment and commitment notes were not yet filed.
2. The amount and funding of the incremental Besi purchase were undisclosed, preventing a final excess-cash figure.
3. Applied does not disclose system shipments, ASPs, service attachment, renewals or cohort margins, preventing true unit economics.
4. Customer identities and customer-level profitability are undisclosed.
5. Independent category-level share evidence is limited; company leadership claims and secondary total-WFE shares should not be blended.
6. Segment presentation changed in FY2026, and unrecast FY2025 margins are not comparable with the recast presentation.
7. Reported ROIC and FY2026 owner cash are affected by investment gains, legal expense, tax items, infrastructure spending and working-capital timing.

## Source register

All links were retrieved or rechecked on **2026-11-14 between 22:17 and 22:33 CST**.

### Primary sources

- **S1 — Applied Materials**, [Fiscal 2026 Fourth Quarter and Full Year Results, Exhibit 99.1 to Form 8-K](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm), filed Nov. 12, 2026; pp. 1, 5–15: guidance, statements, cash flow, recast segments and non-GAAP reconciliations.
- **S2 — Applied Materials**, [Form 10-Q for quarter ended July 26, 2026](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm), filed Aug. 20, 2026; cover; pp. 3–8, 19–21, 26–27, 29–31, 32–43 and 47–58: shares, debt, concentration, contingencies, tax, segments and risks.
- **S3 — Applied Materials**, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm), filed Dec. 12, 2025; cover; Item 1 pp. 4–8; Risk Factors pp. 11–22; MD&A pp. 28–39; statements pp. 47–52; Note 15 pp. 80–83; KPMG pp. 45–46.
- **S4 — Applied Materials**, [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/6951/000000695124000044/amat-20241027.htm); Consolidated Statements of Operations and Cash Flows, FY2024 column; stock-compensation and segment notes.
- **S5 — Applied Materials**, [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/6951/000000695123000041/amat-20231029.htm); Consolidated Statements of Operations and Cash Flows, FY2023 column; stock-compensation and segment notes.
- **S6 — Applied Materials**, [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/6951/000000695122000043/amat-20221030.htm); Consolidated Statements of Operations and Cash Flows, FY2022 column; stock-compensation and segment notes.
- **S7 — Applied Materials**, [FY2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/6951/000000695121000043/amat-20211031.htm); Consolidated Statements of Operations and Cash Flows, FY2021 column; stock-compensation and segment notes.
- **S8 — Applied Materials**, [FY2021 fourth-quarter earnings release](https://www.sec.gov/Archives/edgar/data/6951/000000695121000038/exhibit991q42021earningsre.htm), pp. 10–11, twelve-month non-GAAP reconciliation.
- **S9 — Applied Materials**, [FY2022 fourth-quarter earnings release](https://www.sec.gov/Archives/edgar/data/6951/000000695122000037/exhibit991q42022earningsre.htm), pp. 10–11, twelve-month non-GAAP reconciliation.
- **S10 — Applied Materials**, [FY2023 fourth-quarter earnings release](https://www.sec.gov/Archives/edgar/data/6951/000000695123000035/exhibit991q42023earningsre.htm), pp. 10–11, twelve-month non-GAAP reconciliation.
- **S11 — Applied Materials**, [FY2024 fourth-quarter earnings release](https://www.sec.gov/Archives/edgar/data/6951/000000695124000037/exhibit991q42024earningsre.htm), pp. 10–11, twelve-month non-GAAP reconciliation.
- **S12 — Applied Materials**, FY2025 adjustments are the FY2025 twelve-month column in S1, pp. 12–14.
- **S13 — Applied Materials**, [2026 Investor Breakfast presentation](https://ir.appliedmaterials.com/static-files/bbcd46e8-4188-4b4b-918b-f572dcfb232d), p. 10, WFE category sizes and company leadership claims.
- **S14 — Lam Research**, [FY2026 Annual Report](https://www.sec.gov/Archives/edgar/data/707549/000114036126037568/ef20082688_ars.pdf), p. 33, revenue, gross profit and operating expenses.
- **S15 — KLA Corporation**, [FY2026 Form 10-K](https://ir.kla.com/sec-filings/annual-reports/content/0000319201-26-000027/klac-20260630.htm), pp. 39–41 and 50, revenue, cost of revenue, R&D, SG&A and net income.
- **S16 — ASML**, [2025 Annual Reports](https://investor.asml.com/annual-reports/2025), 2025 financial highlights: sales, gross margin and net income.
- **S17 — Tokyo Electron**, [Financial Highlights](https://www.tel.com/ir/finance/chart/), FY2026 net sales, gross margin, operating income and net income.
- **S18 — European Commission Joint Research Centre**, [Semiconductor supply-chain study](https://publications.jrc.ec.europa.eu/repository/bitstream/JRC141323/JRC141323_01.pdf), p. 27, Table 2.5, equipment-category shares by supplier jurisdiction.
- **S19 — Applied Materials**, [Strategic Investment in BE Semiconductor Industries](https://investors.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-strategic-investment-be), Apr. 14, 2025, initial approximately 9% ownership and stated intent.
- **S20 — Applied Materials**, [Form 8-K dated October 26, 2026](https://www.sec.gov/Archives/edgar/data/6951/000162828026067303/amat-20261026.htm), Item 8.01 and press-release exhibit, agreement to increase Besi ownership.
- **S21 — BE Semiconductor Industries**, [Schedule 14A additional materials](https://www.sec.gov/Archives/edgar/data/1681622/000110465926117963/tm2628039d2_defa14a.htm), HSR waiting-period disclosure.
- **S22 — Applied Materials**, [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/6951/000119312526027307/d71992ddef14a.htm), pp. 27–29, 34, 47, 60 and 66: ownership, compensation, incentives and governance.
- **S23 — Vanguard**, [Schedule 13G](https://www.sec.gov/Archives/edgar/data/6951/000210011926000140/xslSCHEDULE_13G_X02/primary_doc.xml), filed Apr. 29, 2026; Items 4(a)–(c), ownership as of Mar. 31, 2026.
- **S24 — U.S. Bureau of Industry and Security**, [Applied Materials to Pay $252 Million Penalty](https://www.bis.gov/press-release/applied-materials-pay-252-million-penalty-bis-illegally-exporting-semiconductor-manufacturing-equipment), Feb. 12, 2026.
- **S25 — U.S. Bureau of Industry and Security**, [Applied Materials settlement documents](https://www.bis.gov/media/documents/2026.02.11-amat-settlement-documents-combined.pdf), pp. 2, 15–17 and 33–35: violations, audits and suspended denial order.
- **S26 — Applied Materials**, [Form 8-K dated February 11, 2026](https://www.sec.gov/Archives/edgar/data/6951/000162828026007444/amat-20260211.htm), Items 7.01 and 8.01: settlement and closure of DOJ/SEC inquiries.

### Outside views and secondary leads

- **O1 — DBS Research**, [Singapore semiconductor-industry report](https://www.dbs.com/insightsdirect/api/s3/dbs-buffer/article_attachment/20260428/07-05-35_SG%20Semiconductor%20290426.pdf), Apr. 29, 2026, p. 5, Gartner-derived 2025 WFE shares.
- **O2 — Tom’s Hardware**, [Chinese chip tool makers booked record 2025 revenues](https://www.tomshardware.com/tech-industry/chinese-chip-tool-makers-booked-record-2025-revenues), Apr. 16, 2026; trade-press lead on Chinese competition and pricing.
- **O3 — Glassdoor**, [Applied Materials Reviews](https://www.glassdoor.com/Reviews/Applied-Materials-Reviews-E1139.htm), overall and category ratings and recent reviews.
- **O4 — Indeed**, [Applied Materials installation and maintenance reviews](https://www.indeed.com/cmp/Applied-Materials/reviews?fjobcat=install), ratings and filtered employee reviews.
- **O5 — Reddit r/Semiconductors**, [“Traveling FSE” discussion](https://www.reddit.com/r/Semiconductors/comments/1ulypr7/traveling_fse/), anecdotal field-service travel and burnout discussion.

## Required concluding tables

### Baseline

| Line | Latest fiscal year, FY2025 | Current year-to-date, FY2026 | Prior-year year-to-date, FY2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 28,368 | 34,446 | 28,368 | **34,446** |
| Net income attributable to common | 6,998 | 10,088 | 6,998 | **10,088** |
| Depreciation and amortization | 435 | 571 | 435 | **571** |
| Capital expenditures | 2,260 | 2,672 | 2,260 | **2,672** |
| Working-capital investment | 200 | 1,936 | 200 | **1,936** |
| Reported, unnormalized owner cash flow | — | — | — | **5,799 derived** |

### Segments

Comparable FY2026/FY2025 recast presentation:

| Segment | Revenue, latest fiscal year FY2026 | Revenue, prior fiscal year FY2025 | Operating income, latest fiscal year FY2026 | Operating income, prior fiscal year FY2025 |
|---|---:|---:|---:|---:|
| Semiconductor Systems | 26,142 | 21,441 | 9,277 | 6,909 |
| Applied Global Services | 6,901 | 5,742 | 2,039 | 1,547 |
| Other, after full corporate-cost allocation | 1,403 | 1,185 | (229) | (167) |
| **Total** | **34,446** | **28,368** | **11,087** | **8,289** |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Patent portfolio and trade-secret process knowledge | Semiconductor Systems | Protected IP | Supports differentiated pricing and retention of process positions | More than 23,500 active patents/applications plus proprietary recipes and trade secrets; no single patent is material | Individual patent expiry, invalidation, design-around, trade-secret leakage or a technology transition that makes the protected process obsolete | **Structural at portfolio level**, conditional on continued replenishment |
| Qualified tool-of-record position | Semiconductor Systems | Switching costs and lock-in | Retained demand and less price-only switching within a process generation | Requalification time, engineering cost, retraining, downtime and yield risk after tools are integrated into a fab process | Next node or architecture transition, successful second-source qualification, forced export substitution or material execution failure | **Time-boxed** by tool/process generation |
| Proprietary installed-base service ecosystem | Applied Global Services | Distribution and ecosystem control | Captive or retained spares, maintenance, upgrade and software demand | Access to proprietary systems and parts, service history, automation software and trained engineers near customer fabs | Tool retirement or replacement; effective in-house/third-party service; export block; customer bargaining or service-execution failure | **Structural** while the installed base is replenished |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Category leadership, market share, installed base, margin and backlog | Result mistaken for cause | Evidence of present position; only the protected IP, qualification or service-access mechanism may support durability |
| Product performance, co-optimization and materials-engineering quality | Product merit unless protected or costly to switch | Operating assumptions and outcome probabilities after independent evidence of sustained wins |
| AI, advanced packaging and growing WFE demand | Market opportunity | Industry demand and possible outcomes; growth also attracts entry |
| EPIC Center and announced customer partnerships | Contingent or unproven | Capex, execution risk and outcome probabilities until commercial returns are demonstrated |
| AIx/connected-equipment data | Proprietary-data advantage not demonstrated | Product merit or capability; no evidence that cross-customer data unavailable to rivals creates a durable benefit |
| R&D spending, engineers, culture and management expertise | Capability claim without a separately demonstrated protected result | Operating execution and probability assessment |
| Broad portfolio, liquidity, geographic diversity and recurring AGS revenue | Cushion or diversification | Funding resilience, cyclicality and risk; they do not themselves stop competition |
| Government incentives, grants and partnerships | Support rivals can obtain | Funding, tax and clawback risk |
| Chinese competitors’ current weakness or Applied’s head start | Head start or rival weakness | Near-term competitive position; export rules and subsidies can accelerate erosion |
| Brand and reputation | No measured price premium or preference established | Nowhere as a separate moat; safety and reliability may contribute to qualification costs |
| Industry concentration and large R&D requirements | Efficient-scale deterrence not established | Entry-risk assessment; Chinese-supported entry shows concentration alone is insufficient |
| Network effects | No evidence that one customer’s use increases value to another | Nowhere |
| Structural cost advantage | No comparative unit-cost evidence | Margin analysis only |
| Cornered input or partner | No exclusive scarce input or relationship identified | Supplier and execution risk |
| Regulatory or reimbursement standing | No exclusive approval, license or reimbursement position | Regulatory risk, not competitive advantage |
| Counter-positioning | No business model shown to be uneconomic for incumbents to copy | Nowhere |
| Structural funding advantage | Cash and public-market access are available to large rivals | Balance-sheet resilience, not moat |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What cash consideration and funding are required to increase Besi ownership to approximately 20% | Agreement announced after the FY2026 balance sheet; consideration undisclosed; HSR waiting period still pending at the valuation date [S20][S21] | Closing filing, purchase price, acquired share count and FY2027 cash-flow/investment note |
| How much of FY2026’s Semiconductor margin gain is sustainable price/mix rather than cycle or temporary cost | Recast incremental margin was 50.37%; management cited revenue, ASP, mix and lower material/manufacturing cost [S1][S2] | Audited FY2026 product disclosures, multi-year product margins, shipment/ASP data and FY2027 cost behavior |
| What are AGS renewal, attachment and subscription economics | AGS has transactional and subscription offerings and a proprietary installed base, but no renewal cohorts, attachment rate or subscription mix [S3] | Renewal/retention cohorts, service attachment, subscription ARR or mix, and service margin by product |
| How concentrated are tool positions and profits within the two largest customers | Two customers were 20% and 14% of FY2026 YTD revenue; identities and profit contributions are undisclosed [S2] | FY2026 10-K concentration note, customer disclosures and independently verifiable tool-of-record wins |
| Will export controls and BIS monitoring impair access to China or activate further penalties | China was 27% of FY2026 revenue; BIS imposed audits and a suspended denial order [S1][S24][S25] | New rules and licenses, July 2027/2028 audit outcomes, and geographic service/revenue disclosures |
| What return will EPIC and the elevated capex program earn | Capex rose to about 8% of revenue in FY2025–FY2026; commercial utilization and customer economics are not disclosed [S1][S3] | Facility utilization, customer commitments, incremental revenue/gross profit and post-completion maintenance capex |
| What is a normalized cash-tax rate after Pillar Two, Singapore incentive expiry, CAMT and CHIPS credits | FY2025 and FY2026 contain large discrete tax items; Pillar Two began raising foreign taxes; Singapore rates begin expiring in FY2030 [S1][S2] | FY2026 audited tax note, FY2027 cash taxes and a jurisdictional bridge excluding discrete items |
| What are true system-level unit economics and independent category shares | Public filings omit shipments and ASPs; company category claims and secondary total-WFE shares are not directly comparable [S3][S13][O1] | Shipments and ASPs, service economics, independent category-level share estimates and customer qualification data |