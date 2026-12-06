# ExxonMobil Holdings Corporation (NYSE: XOM) — Research stage

The research baseline is a raw trailing-twelve-month owner cash flow of **$31.832 billion, or $7.80 per September 30 share**. Mechanically removing ExxonMobil’s disclosed identified items raises this to **$35.483 billion, or $8.70 per share**, but an exact commodity-timing normalization cannot be established from the quarterly disclosures.

No outcome, probability, market quote, analyst estimate, or reverse DCF enters this research stage.

## Evidence conventions and filing set

- **[S]** sourced fact.
- **[D]** derived from disclosed inputs using the linked [calculation script](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261115T074405Z-b4ae/workings/01-research-baseline.ps1).
- **[J]** judgment.
- **[U]** outside lead not verified as a fact.

All linked material was retrieved **November 15, 2026, 02:25 CST**. Monetary amounts are USD unless stated otherwise.

The financial-statement floor was met by reading the latest interim filing and all five latest annual filings:

- SEC, *ExxonMobil Holdings Corporation Form 10-Q, quarter ended September 30, 2026*, filed November 2, 2026: cover pp. 1–2; statements pp. 3–6; Notes 1, 7 and 8; MD&A pp. 22–35 ([filing](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm)).
- SEC, *Exxon Mobil Corporation Form 10-K, year ended December 31, 2025*, filed February 18, 2026: Business, Properties, MD&A pp. 35–62; financial statements pp. 68–74; Notes 1, 3, 11, 12, 18–20 ([filing](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm)).
- SEC, *Exxon Mobil Corporation Form 10-K, year ended December 31, 2024* ([filing](https://www.sec.gov/Archives/edgar/data/34088/000003408825000010/xom-20241231.htm)).
- SEC, *Exxon Mobil Corporation Form 10-K, year ended December 31, 2023* ([filing](https://www.sec.gov/Archives/edgar/data/34088/000003408824000018/xom-20231231.htm)).
- SEC, *Exxon Mobil Corporation Form 10-K, year ended December 31, 2022*, particularly financial statements pp. 77–79 and Note 15 pp. 102–103 ([filing](https://www.sec.gov/Archives/edgar/data/34088/000003408823000020/xom-20221231.htm)).
- SEC, *Exxon Mobil Corporation Form 10-K, year ended December 31, 2021* ([filing](https://www.sec.gov/Archives/edgar/data/34088/000003408822000011/xom-20211231.htm)).

## Valuation date and security

**Valuation date:** November 15, 2026, read from the shell in America/Chicago as `2026-11-15 02:25:27 -06:00`.

**Security:** [S] ExxonMobil Holdings Corporation, Texas, common stock with $0.001 par value, ticker **XOM**, listed on the **New York Stock Exchange**. There is one publicly traded common class. On July 1, 2026, the former New Jersey Exxon Mobil Corporation reorganized beneath the new Texas public parent; each former share was exchanged one-for-one and the filing says the reorganization did not change the consolidated business, assets, liabilities, or financial reporting. Source: 2026 Q3 10-Q, cover pp. 1–2 and Note 1 p. 8.

## Baseline financial inputs

### Trailing-twelve-month bridge

The period is the twelve months ended September 30, 2026. Working-capital investment is the sign-inverted cash-flow statement line for changes in operational working capital. “Net borrowing” is debt proceeds/additions less repayments/reductions from the financing statement.

| USD millions | FY 2025 | 9M 2026 | 9M 2025 | TTM calculation |
|---|---:|---:|---:|---:|
| Revenue and other income | 332,238 | 314,319 | 249,930 | **396,627** |
| Net income attributable to ExxonMobil | 28,844 | 34,121 | 22,343 | **40,622** |
| D&A | 25,993 | 22,263 | 18,278 | **29,978** |
| PP&E additions | 28,358 | 20,175 | 20,908 | **27,625** |
| Cash capex | 28,997 | 19,976 | 21,134 | **27,839** |
| Operational working-capital investment | 7,728 | 1,641 | 5,000 | **4,369** |
| Net borrowing | 53 | (8,326) | (1,713) | **(6,560)** |

Sources: [S] 2025 10-K, Statements of Income and Cash Flows, pp. 71 and 74, and MD&A cash-capex table p. 35; [S] 2026 Q3 10-Q, Statements of Income and Cash Flows pp. 3 and 6, and MD&A cash-capex table pp. 22–23. Each TTM amount is [D] `FY25 + 9M26 – 9M25`.

Cash capex exceeded reported PP&E additions by a derived $214 million over the TTM period:

- FY 2025: $28,997 − $28,358 = $639 million.
- 9M 2026: $19,976 − $20,175 = $(199) million.
- 9M 2025: $21,134 − $20,908 = $226 million.
- TTM: $639 − $199 − $226 = **$214 million**.

### Owner-cash-flow bridge

Using the required equity owner-cash-flow definition:

\[
40{,}622+29{,}978-27{,}625-4{,}369-214-6{,}560
=\mathbf{31{,}832}
\]

Thus:

- **[D] Raw TTM owner cash flow: $31.832 billion.**
- **[D] Per September 30, 2026 share: $31.832 billion ÷ 4.079222444 billion = $7.80.**
- SBC is already expensed in net income and is **not** added back.
- Because net borrowing is included, this is an equity cash-flow measure; a later valuation must not subtract debt again from a value capitalized from this cash flow.
- The bridge independently checks as FY 2025 $18.165 billion + 9M 2026 $26.441 billion − 9M 2025 $12.774 billion = $31.832 billion.

### Five-year history

| Fiscal year | Revenue | Net income attributable | Net margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $285.640bn | $23.040bn | 8.066% | 4.228% | 7.214% | (1.457)% | 0.214% |
| 2022 | 413.680 | 55.740 | 13.474% | 4.450% | 5.811% | 0.047% | 0.157% |
| 2023 | 344.582 | 36.010 | 10.450% | 6.361% | 5.990% | 1.235% | 0.177% |
| 2024 | 349.585 | 33.680 | 9.634% | 6.953% | 6.706% | 0.522% | 0.229% |
| 2025 | 332.238 | 28.844 | 8.682% | 8.535% | 7.824% | 2.326% | 0.301% |

[S] Revenue, attributable net income, D&A, capex, and working capital come from the comparative statements in the 2025 and 2022 10-Ks. [S] SBC expense was $612 million in 2021, $648 million in 2022 and $611 million in 2023; 2024 and 2025 were disclosed rounded to $0.8 billion and $1.0 billion. Ratios are [D].

The sequence captures an unusually profitable 2022 commodity year followed by falling consolidated margins and increasing capital intensity. It should not be interpreted as a stable trend without separating price, volume, acquisition, and project-cycle effects.

### Current company guidance

- [S] 2026 cash capex is expected to be **$27–29 billion**, depending on project progress. Source: 2026 Q3 10-Q, *Liquidity and Capital Resources*, p. 35.
- [S] Environmental spending was $7.633 billion in 2025 and was expected to be approximately **$9 billion in each of 2026 and 2027**, about 44% capital. Source: 2025 10-K, *Environmental Matters*, p. 61.
- [S] ExxonMobil announced an intended **$20 billion of 2027 share repurchases**, assuming reasonable market conditions, and a $1.07 fourth-quarter dividend. This is capital-allocation guidance, not operating guidance. Source: SEC, *ExxonMobil announces third-quarter 2026 results*, p. 1 ([8-K attachment](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000018/livef8k3q26991.htm)).
- No company-wide commodity-price, revenue, or earnings guidance was located.

## One-offs and normalization limits

ExxonMobil’s “identified items” are after-tax earnings effects, generally subject to a quarterly significance threshold. They do not capture every timing or cyclical effect.

| Fiscal year | Impairment | Sale gains | Tax | Restructuring/severance | Other | Company total |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | $(752)m | $1,081m | — | $(52)m | $(250)m | **$27m** |
| 2022 | (4,202) | 886 | (1,501) | — | 1,456 | **(3,361)** |
| 2023 | (3,040) | 305 | 348 | — | (175) | **(2,562)** |
| 2024 | (608) | 415 | 409 | — | — | **216** |
| 2025 | (1,855) | 720 | 288 | (419) | — | **(1,265)** |

Sources: [S] 2022 10-K, MD&A *Frequently Used Terms/Corporate Total*, p. 41; [S] 2025 10-K, MD&A *Corporate and Financing*, p. 35. Component sums may differ from company totals by $1 million because of rounding.

TTM identified items comprise:

| TTM item | After-tax earnings effect |
|---|---:|
| Impairments | $(2,779)m |
| Sale gains | 1,395 |
| Tax items | 288 |
| Restructuring | (64) |
| Other | (2,491) |
| **Derived total** | **$(3,651)m** |

The TTM bridge consists of 4Q 2025 plus 9M 2026:

- [S] 4Q 2025: $1.700 billion impairment charge, $720 million sale gain, $288 million tax benefit and $64 million restructuring charge. The impairment included approximately $640 million related to material and supply inventory optimization. Source: SEC, *ExxonMobil announces fourth-quarter 2025 results*, Attachment II-b pp. 16–17 ([8-K attachment](https://www.sec.gov/Archives/edgar/data/34088/000003408826000033/livef8k4q25991.htm)).
- [S] 9M 2026: $1.079 billion impairments, $675 million sale gains and $2.491 billion of other adverse items, including $1.570 billion of financial-reserve additions and $921 million of Middle East impacts. Source: 2026 Q3 earnings release, earnings-adjustment table pp. 8–9.

[D] Removing the $(3.651) billion identified-item total produces:

- Net income excluding identified items: $40.622 − $(3.651) = **$44.273 billion**.
- Owner cash flow excluding identified items: $31.832 − $(3.651) = **$35.483 billion**, or **$8.70 per September 30 share**.

This is a mechanical reconciliation, not a claim that every item will never recur. Impairments and restructuring occurred in multiple years.

A second normalization cannot be completed precisely. [S] ExxonMobil estimated commodity-timing effects of **$(3.941) billion in 9M 2026 versus +$396 million in 9M 2025**, primarily derivatives and LIFO effects expected to reverse over time. The company did not publish a standalone 4Q 2025 amount on the same basis, so the exact TTM timing adjustment is **not established**. Source: 2026 Q3 earnings release, p. 9.

Broader divestment gains also exceed identified items: [S] all divestments generated $1.1 billion of gains on $3.2 billion of proceeds in 2025, versus $1.0 billion/$5.0 billion in 2024 and $0.6 billion/$4.1 billion in 2023. Source: 2025 10-K, Note 19 pp. 111–112. These broader figures must not be added to the identified-item adjustment.

## Balance sheet, excess assets, debt and shares

### Cash and investments

At September 30, 2026:

- [S] Cash and cash equivalents: **$12.153 billion**.
- [S] Current notes and loans payable: **$4.523 billion**.
- [S] Long-term debt: **$29.727 billion**.
- [D] Total debt: **$34.250 billion**.
- [S] Investments, advances and long-term receivables: **$44.293 billion**.

Source: 2026 Q3 10-Q, balance sheet p. 5.

[J] A minimum operating cash balance of **$8.0 billion** is used. The judgment reflects ExxonMobil’s scale, $90.209 billion of current liabilities, commodity and collateral needs, and historical cash as low as $6.802 billion at year-end 2021.

Therefore [D] excess cash is:

\[
\$12.153bn-\$8.000bn=\mathbf{\$4.153bn}
\]

This excludes restricted cash.

The $44.293 billion investments/advances/receivables line is **not treated as an excess asset**. At year-end 2025, its components included $38.783 billion of equity-method investments and advances, only $271 million of equity securities, and $6.263 billion of long-term receivables. Equity-method businesses are operating assets whose income already enters net income; current-quarter composition was not separately disclosed. Source: 2025 10-K, Note 11 p. 99.

### Debt maturities

The latest detailed annual schedule, at December 31, 2025, showed:

| Due | Amount |
|---|---:|
| 2026/current | $6.234bn |
| 2027 | 2.5bn |
| 2028 | 1.7bn |
| 2029 | 1.7bn |
| 2030 | 5.3bn |

[S] Source: 2025 10-K, Note 12 p. 100. The schedule excludes finance leases. By September 30, 2026, total reported debt had fallen to $34.250 billion and the current classification to $4.523 billion, so the annual schedule is not a current debt-balance reconciliation.

### Share count

[S] The best supported valuation-date denominator is **4,079,222,444 common shares outstanding at September 30, 2026**, from the latest 10-Q cover.

The EPS note says restricted shares are included in weighted-average shares and basic and diluted weighted-average counts were the same; no additional dilution is supported. Repurchases after September 30 could make the November 15 count lower, but no later exact count had been filed.

## Company investigation

### Business model and operating drivers

ExxonMobil reports four operating segments:

- **Upstream:** explores for, develops and produces crude oil and natural gas. Revenue depends on realized prices, production, production-sharing entitlements, royalties and taxes; owner cash flow also depends on decline rates, finding/development cost, project timing and working capital.
- **Energy Products:** manufactures and sells fuels, aromatics and catalysts, and licenses refining technology. Earnings depend on throughput, utilization, reliability, feedstock/product spreads, logistics, mix and operating cost.
- **Chemical Products:** produces olefins, polyolefins and intermediates. Earnings depend on chemical spreads, feedstock advantage, utilization and new industry capacity.
- **Specialty Products:** sells lubricants, basestocks, waxes, synthetic products, elastomers and resins. Mix, formulation, distribution, brand and customer qualification matter more here than in undifferentiated fuels.
- Low Carbon Solutions remains within Corporate and Financing while maturing rather than constituting a reportable segment.

Source: 2025 10-K, Note 3 pp. 80–83.

[S] Revenue is generally earned under short-term arrangements at prevailing market prices when product control or title transfers; payment is usually due within 30 days. Some natural-gas sales use longer contracts with periodic price resets. This is primarily transaction and commodity exposure, not subscription revenue or contractual renewal lock-in. Source: 2025 10-K, Note 1, *Revenue Recognition*, p. 76.

Of 2025 sales and other operating revenue, [S] $226.909 billion came from customer contracts and $96.996 billion was outside ASC 606, mainly physical commodity derivatives. Source: 2025 10-K, Note 3 p. 83.

The principal owner-cash-flow drivers are commodity prices, production and entitlement volumes, refinery and chemical margins, utilization and reliability, unit costs, capital intensity and decline replacement, working capital, taxes/royalties and financing. ExxonMobil’s disclosed 2026 sensitivities illustrate the exposure: approximately $700 million of annual after-tax Upstream earnings per $1/bbl Brent change, $90 million per $0.10/MMBtu Henry Hub, and $20 million per $0.10/MMBtu TTF. These are sensitivities, not forecasts. Source: 2025 10-K, *Market Risks*, p. 62.

### Operating scale and unit-economics proxies

2025 operating volumes were [S] 4.736 million boe/day of total production, including 3.329 million barrels/day of liquids; Energy Products sales of 5.593 million barrels/day; Chemical volume of 21.303 million tonnes; and Specialty volume of 7.791 million tonnes. Source: 2025 fourth-quarter earnings release, Attachments III–IV pp. 18–19.

| Segment | 2025 profit/unit proxy | Profit/ending segment assets | Interpretation |
|---|---:|---:|---|
| Upstream | $12.35 per produced boe | 7.43% | Mixed commodity prices, geographies, fiscal systems and asset ages |
| Energy Products | $3.64 per sales barrel | 9.29% | Not a refining crack spread; includes fuels and related businesses |
| Chemical Products | $37.55 per tonne | 2.26% | Indicates weak 2025 cycle economics |
| Specialty Products | $366.71 per tonne | 26.02% | Higher-value mix, but aggregate tonnes are heterogeneous |

All are [D]: 2025 segment earnings divided by disclosed volume; asset ratios divide earnings by year-end segment assets. They are rough accounting proxies, not incremental economics or cash returns.

[S] Year-end 2025 proved reserves were 19.311 billion boe. [D] Dividing by 2025 production gives **11.17 years** of static reserve life. This is not a forecast: reserves are revised, acquired, developed and depleted, and 7.0 billion boe remained undeveloped. Source: 2025 10-K, supplemental oil-and-gas reserve tables.

### Industry structure and competition

This is a global commodity industry with:

- Resource owners and national oil companies controlling a large portion of low-cost reserves.
- A small number of large integrated international companies.
- Specialized exploration and production companies.
- Independent refiners and petrochemical producers.
- Government-supported substitutes and renewable technologies.

Principal integrated peers include Chevron, Shell, BP and TotalEnergies; national-oil-company competition includes Saudi Aramco and others; downstream competitors include Valero and Marathon Petroleum; chemical rivals include Dow, LyondellBasell and SABIC.

A directional 2025 comparison is:

| Company | Production, million boe/day | Company-defined return metric |
|---|---:|---:|
| ExxonMobil | 4.736 | ROCE 9.3% |
| Chevron | 3.700 | ROCE 6.6% |
| Shell | 2.932 | ROACE 9.4% |
| BP | 2.300 | ROACE 13.9% |
| TotalEnergies | 2.529 | ROACE 12.6% |

Sources: ExxonMobil 2025 10-K and fourth-quarter release; Chevron, *2025 Form 10-K*, Operations and ROCE table ([SEC filing](https://www.sec.gov/Archives/edgar/data/93410/000009341026000078/cvx-20251231.htm)); Shell, *Annual Report 2025*, key metrics and ROACE ([report](https://www.shell.com/investors/results-and-reporting/annual-report/_jcr_content/root/main/section/promo/links/item0.stream/1773292272508/5e49e127579b77081f032b6088b348694aac0d14/shell-annual-report-2025.pdf)); BP, *Annual Report 2025*, “2025 at a glance” ([annual-report page](https://www.bp.com/investors/results-reporting-and-presentations/annual-report)); TotalEnergies, *Universal Registration Document 2025*, operational statistics and pp. 63–64 ([report](https://totalenergies.com/system/files/documents/totalenergies_universal-registration-document-2025_2026_en.pdf)). Definitions differ and the return metrics are not strictly comparable.

[D] The five companies produced 16.197 million boe/day; ExxonMobil represented 29.24% of this selected IOC sample. That is not global market share. [D] ExxonMobil’s 3.329 million barrels/day of liquids equaled approximately **3.13%** of 2025 world liquids supply of 106.29 million barrels/day. Source for world supply: U.S. EIA, *Short-Term Energy Outlook, November 2026*, Table 3a ([report](https://www.eia.gov/outlooks/steo/pdf/steo_full.PDF)). This scale does not confer control over global commodity pricing.

Entry requires resource rights, large sunk capital, permitting, technical capability and infrastructure. Those barriers protect particular assets but do not prevent existing incumbents or state-backed competitors from expanding. Substitution comes from efficiency, electrification, renewable power and fuels, recycled materials and alternative feedstocks.

### Customers, suppliers and partner dependence

ExxonMobil sells to refiners, wholesalers, utilities, industrial users, chemical converters, retailers, resellers and lubricant customers.

- [D] No customer accounting for 10% or more of consolidated revenue is disclosed in the segment note. Given the accounting requirement to disclose major customers, this supports—but does not conclusively prove—the absence of a single company-wide customer concentration.
- Most commodity customers have meaningful bargaining power because products are benchmark-priced and alternative suppliers exist.
- Specialty formulations, approvals and supply reliability can raise customer switching friction, but ExxonMobil provides no retention, price-premium or customer-lifetime data sufficient to establish a company-wide captivity moat.
- [S] ExxonMobil had 18,533 retail sites at year-end 2025, but only 525 were company-owned or leased. The network is therefore mainly dealer/distributor access, not wholly controlled retail demand. Source: 2025 10-K, *Properties*, pp. 21–22.

Supplier power is strongest where governments, mineral owners and scarce resource-right holders control access. Other important suppliers include joint-venture partners, drilling and engineering contractors, shipping, pipelines, terminals and feedstock providers.

[S] Year-end 2025 take-or-pay and unconditional purchase obligations totaled $54.1 billion, including $6.3 billion due in 2026 and $6.2 billion in 2027. They principally cover pipelines, manufacturing supply, terminals, LNG, gas and refinery products, often at market-related prices. Source: 2025 10-K, *Contractual Obligations*, p. 60.

Guyana is a material partner and sovereign dependency. ExxonMobil operates the Stabroek Block at 45%, Chevron owns 30%, and CNOOC 25%. Sources: Chevron, *Chevron and Hess merger delivering value one year later* ([company release](https://www.chevron.com/newsroom/2026/q3/chevron-and-hess-merger-delivering-value-one-year-later)); ExxonMobil, *500 million barrels produced from Guyana’s Stabroek Block* ([company release](https://corporate.exxonmobil.com/locations/guyana/news-releases/11132024_500-million-barrels-of-oil-produced-from-guyanas-stabroek-block)). Host-government licenses, production-sharing terms and cost recovery are therefore central to project economics.

### Management, incentives and capital allocation

[S] Darren Woods has served as chief executive since 2017 and remains chairman and CEO. Neil Hansen became CFO on February 1, 2026. Source: ExxonMobil, *Corporate officers and affiliated companies* ([company page](https://corporate.exxonmobil.com/corporate-governance/corporate-officers-and-affiliated-companies)); 2025 10-K, Item 10 pp. 22–23.

From 2021 through 2025 ExxonMobil returned:

- [D] Dividends: **$78.739 billion**.
- [D] Repurchases: **$72.960 billion**.
- [D] Total: **$151.699 billion**.

Inputs are the annual cash-flow statements.

Major acquisitions were funded substantially with shares:

- [S] Pioneer closed May 3, 2024. ExxonMobil issued approximately 545 million shares valued at $63 billion and assumed $5 billion of debt. Pioneer contributed $17.008 billion of revenue and $1.710 billion of net income from closing through year-end 2024.
- [S] Denbury closed in November 2023 for approximately $5.1 billion, including 46 million shares worth $4.8 billion and about $0.3 billion of cash.

Source: 2025 10-K, Note 20 pp. 112–113.

[J] The available consolidated disclosures do not yet establish whether either acquisition earned its cost of capital. Pioneer increased near-term production and acreage scale, while subsequent repurchases reduced outstanding shares from 4.353 billion at year-end 2024 to 4.079 billion at September 2026, but that reduction used substantial cash and is not proof of value creation.

[S] The 2026 proxy reported CEO total direct compensation of approximately $29.9 million for 2025. About 94% was variable and 81% was performance shares; half of performance shares vest after five years and half after ten. Measures include safety, ROCE, cash flow from operations and asset sales, relative TSR, emissions and strategic objectives. Source: SEC, *ExxonMobil 2026 Proxy Statement*, Compensation Discussion and Analysis pp. 50–60 ([proxy](https://www.sec.gov/Archives/edgar/data/34088/000119312526147614/d16317ddef14a.htm)). Long vesting is directionally aligned with durability, although discretionary and relative metrics do not remove commodity-cycle exposure.

### Governance and ownership

- [S] One common class, one vote per share.
- [S] At the proxy’s measurement date: Vanguard held 436.662 million shares/10.4%, BlackRock 272.499 million/6.5%, and State Street 214.815 million/5.1%.
- [S] Directors and executive officers collectively owned 1.316 million shares, about 0.03%, at February 28, 2026.
- [S] Twelve of thirteen directors were independent. Woods combines chair and CEO; an independent lead director provides counterweight.
- [S] The related-party policy disclosed ordinary-course employment of some family members at comparable compensation but no reportable transaction involving a nonemployee director or greater-than-5% holder.

Source: 2026 Proxy, pp. 21, 37–40 and 136.

PwC gave unqualified opinions on the 2025 financial statements and internal control; management concluded controls were effective. The only critical audit matter was proved-developed oil-and-gas reserve estimates. PwC has served since 1934. Source: 2025 10-K, Items 8–9 and auditor report pp. 68–70. [J] That very long tenure is an independence-governance consideration, but no reporting defect or auditor disagreement was found.

The July 2026 Texas reorganization changed the legal and shareholder-litigation framework, including venue and liability presumptions, while leaving consolidated economics unchanged.

### Litigation and regulation

- [S] State and local climate cases allege consumer-protection, nuisance and related claims. ExxonMobil characterizes them as novel and says a material adverse effect is remote; that is management’s assessment, and no reliable loss range is disclosed. Louisiana coastal-restoration claims also remain outstanding. Source: 2026 Q3 10-Q, Note 7 p. 18; 2025 10-K, litigation footnotes.
- [S] Non-debt guarantees were $7.107 billion at September 30, 2026, and management did not expect material payments. Source: 2026 Q3 10-Q, Note 7.
- [S] Environmental liabilities were approximately $0.9 billion at year-end 2025; 2025 environmental provision expense was about $0.4 billion. Source: 2025 10-K, *Environmental Matters*, p. 61.
- Oil and gas operations remain subject to leases, production-sharing contracts, royalties, permitting, methane and air rules, water and waste rules, shipping standards, product specifications and chemical/plastics regulation.

Selected current rule status:

- EPA’s methane NSPS/Emissions Guidelines apply to new and existing oil-and-gas sources. Source: U.S. EPA, *Final Rule to Reduce Methane and Other Harmful Pollution* ([rule page](https://www.epa.gov/controlling-air-pollution-oil-and-natural-gas-operations/epas-final-rule-reduce-methane-and-other)).
- The federal Waste Emissions Charge rule was disapproved on March 14, 2025, and removed from the CFR on May 12, 2025. Source: U.S. EPA, *Waste Emissions Charge* ([program page](https://www.epa.gov/inflation-reduction-act/waste-emissions-charge)).
- The SEC climate-disclosure rule remained stayed, and the SEC proposed full rescission on May 29, 2026; the proposal was not treated as a final rule. Source: SEC, *S7-2026-19* ([proposal](https://www.sec.gov/rules-regulations/2026/05/s7-2026-19)).
- California reported that SB 261 enforcement was enjoined pending appeal; broader state climate and emissions reporting remained fragmented. Source: California Air Resources Board, *Corporate GHG Reporting and Climate-Related Financial Risk* ([program page](https://ww2.arb.ca.gov/our-work/programs/corporate-ghg-reporting/climate-related-financial-risk)).
- The FTC reopened and set aside the prior Exxon-Pioneer consent order in July 2025, so that order is not a current operating restriction. Source: FTC, *FTC reopens and sets aside Exxon-Pioneer final order* ([release](https://search.ftc.gov/news-events/news/press-releases/2025/07/ftc-reopens-sets-aside-exxon-pioneer-final-order)).

### Outside views tested against primary evidence

- [U] McKinsey’s *Chemicals in Q3 2026* highlighted negative industry returns, uneven demand and China export pressure ([trade analysis](https://www.mckinsey.com/industries/energy-and-materials/our-insights/blog/chemicals-in-q3-2026-where-the-industry-stands)). The direction is verified by ExxonMobil’s filings: 2025 Chemical earnings fell 69% to $800 million, and the 2026 Q3 filing said margins were below the bottom of the prior ten-year range. The duration of that condition is not established.
- [U] Axios reported an HSBC view that Permian production may approach a peak sooner than ExxonMobil’s plans imply ([article](https://www.axios.com/2025/12/10/exxon-mobil-gas-oil-plan-stock)). The analyst judgment is not used. It identifies the need to test well-level decline, spacing and parent-child interference.
- [U] Practitioner posts allege operating bureaucracy, morale problems and integration friction ([example discussion](https://www.reddit.com/r/oilandgasworkers/comments/1xridqv/working_in_ops_at_exxonmobil_is_terrible/)). These are anonymous anecdotes. No primary evidence presently links them to measurable turnover, downtime, maintenance deferral or unit-cost deterioration.
- ExxonMobil’s cumulative “structural cost savings” claim is not classified as a moat. The filing does not demonstrate that rivals cannot reproduce the processes, and reported cash operating expense also moves with volumes, acquisitions and market factors.

## Competitive-advantage assessment

The strongest current barriers attach to specific resources, legal rights and installed infrastructure—not to ExxonMobil’s overall size. Commodity pricing and sophisticated, well-funded rivals limit company-wide price power and customer captivity.

Material erosion channels are:

- Sovereign or fiscal change, contract challenge and depletion for Guyana.
- Well interference, decline, lease loss and rival technology imitation for the Permian.
- Regulatory and tax-credit change, permitting delay and underutilization for CO₂ infrastructure.
- Patent expiry, invalidation and design-around.
- Import competition, electrification, regulatory cost and asset obsolescence for refining and chemical sites.

## Required hand-off tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue and other income | $332,238m | $314,319m | $249,930m | **$396,627m [D]** |
| Net income attributable to ExxonMobil | 28,844 | 34,121 | 22,343 | **40,622 [D]** |
| D&A | 25,993 | 22,263 | 18,278 | **29,978 [D]** |
| Capex—PP&E additions | 28,358 | 20,175 | 20,908 | **27,625 [D]** |
| Cash capex | 28,997 | 19,976 | 21,134 | **27,839 [D]** |
| Operational working-capital investment | 7,728 | 1,641 | 5,000 | **4,369 [D]** |
| Other reinvestment—cash capex less PP&E additions | 639 | (199) | 226 | **214 [D]** |
| Net borrowing | 53 | (8,326) | (1,713) | **(6,560) [D]** |
| Raw owner cash flow | 18,165 | 26,441 | 12,774 | **31,832 [D]** |
| Identified-item earnings effect | (1,265) FY total | (2,895) | 510 | **(3,651) [D; rounding-limited]** |
| Owner cash flow excluding identified items | — | — | — | **35,483 [D]** |

Sources: 2025 10-K, statements pp. 71 and 74 and MD&A p. 35; 2026 Q3 10-Q, statements pp. 3 and 6 and MD&A pp. 22–23; 2025 fourth-quarter and 2026 third-quarter earnings-release adjustment tables.

### Segments

Segment revenue includes intersegment sales; operating income is ExxonMobil’s segment measure, “net income attributable to ExxonMobil.”

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Upstream | $107,151m | $110,746m | $21,354m | $25,390m |
| Energy Products | 291,616 | 311,034 | 7,423 | 4,033 |
| Chemical Products | 32,982 | 34,911 | 800 | 2,577 |
| Specialty Products | 20,460 | 21,400 | 2,857 | 3,052 |
| **Reportable-segment total [D]** | **452,209** | **478,091** | **32,434** | **35,052** |
| Corporate and Financing/other | 1,034 | 1,853 | (3,590) | (1,372) |
| Intersegment eliminations | (121,005) | (130,359) | — | — |
| **Consolidated** | **332,238** | **349,585** | **28,844** | **33,680** |

Source: 2025 10-K, Note 3 pp. 80–83. Segment-revenue amounts are [D] sums of disclosed U.S. and non-U.S. revenue; other amounts are [S].

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Stabroek Block rights and installed Guyana developments | Upstream | Cornered resource | Lower-unit-cost barrels; company/project filings cite roughly $25–35/bbl breakeven for sanctioned developments | Exclusive 45% participating interest, operatorship, existing production systems and government-granted production licenses; exact resource cannot be replicated elsewhere | Reserve depletion, license/PSC expiry or revocation, adverse fiscal renegotiation, territorial disruption or sustained execution failure; Whiptail license runs 20 years from 2024 ([Guyana license, p. 6](https://petroleum.gov.gy/wp-content/uploads/2024/10/Whiptail-Petroleum-Production-Licence-11-April-2024-ExxonMobil-Guyana-Limited-CNOOC-Petroleum-Guyana-Limited-HESS-Guyana-Exploration-Limited.pdf)) | **Structural**; present licenses extend beyond year 10, subject to sovereign and depletion risk |
| Contiguous Permian leasehold and multi-bench inventory acquired with Pioneer | Upstream | Cornered resource | Prospective lower drilling, infrastructure and logistics cost through longer laterals and coordinated development | Exclusive owned/leased acreage and held-by-production rights across a contiguous footprint unavailable in identical form to rivals | Depletion, lease loss, weaker well productivity, parent-child interference, higher service cost or rival process imitation | **Outcome-dependent**; resource rights persist, but the claimed cost benefit requires well-level validation |
| Denbury CO₂ pipeline, rights-of-way and storage position | Whole company | Distribution and ecosystem control | Prospective lower connection and transport cost and more convenient access for captured-CO₂ customers | Approximately 1,300 miles of installed dedicated CO₂ pipeline, rights-of-way and associated storage sites acquired with Denbury | Competing networks, inadequate contracted volumes, storage/transport permit failure, 45Q or other policy change, or technical underperformance | **Outcome-dependent**; infrastructure exists, commercial utilization and return do not yet establish a durable benefit |
| Large co-located U.S. Gulf Coast refining and chemical complexes | Whole company | Efficient scale and entry deterrence | Potentially lower logistics, intermediate-feedstock and conversion cost through co-location and optimization | Large sunk and permitted complexes at Baytown, Beaumont and Baton Rouge; replacement requires very large capital, permitting and construction lead time | Closure, asset obsolescence, persistent import competition, electrification, regulation or rivals’ comparable expansion | **Structural**, but relative unit-cost benefit is not separately quantified |
| Issued patent estate covering products and processes | Whole company | Protected IP | Prospective licensing income, price protection or lower proprietary process cost | More than 8,000 active issued patents according to the 2025 10-K | Individual patent expiry, invalidation or design-around; the company says no segment depends materially on any single patent | **Time-boxed**; narrow protection only, not support for a company-wide terminal premium |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Overall size, production, market share and integrated earnings | Result mistaken for cause; the mechanism must be a specific protected resource, site or process | Operating scale, cyclicality and capital requirements |
| $16.9bn cumulative structural cost-savings claim | Capability/result claim; no evidence that rivals cannot imitate the process, and acquisition/volume effects complicate comparison | Unit-cost assumptions and execution risk |
| Mobil, Esso and Mobil 1 brand names | Product merit/brand claim without a disclosed price premium or measured customer preference sufficient to show captivity | Specialty mix and margin evidence if later quantified |
| 18,533 retail sites | Installed-base result; most sites are dealer/distributor locations and competitors have broad channel access | Distribution reach and volume, not terminal moat |
| Vertical integration and business diversity | Cushion/diversification; it reduces some volatility but does not stop rivals | Risk, capital allocation and working-capital analysis |
| Strong balance sheet and public debt access | Cushion/support rivals can obtain; major peers also access capital markets | Funding risk and minimum-cash judgment |
| 44-year dividend-growth record and share repurchases | Capital-allocation result, not a barrier to competition | Management record and per-share capital allocation |
| Low-carbon hydrogen, lithium, Proxxima and unbuilt CCS projects | Contingent or unproven; projects, approvals, contracts and returns remain incomplete | Later outcome definitions and probabilities |
| Management expertise, culture, R&D and capital spending | Capability claim without a demonstrated result rivals cannot match | Execution assumptions and risk |
| Growing global energy or chemicals demand | Market opportunity that attracts supply and substitutes | Industry demand assumptions |
| Short-term commodity customer relationships | No switching-cost evidence; transactions are generally market-priced and short term | Revenue cyclicality and customer bargaining power |
| First-mover status in Guyana | Head start or rival weakness by itself | Only granted licenses, resource rights and installed assets qualify as the barrier |
| Refining and chemical product quality | Product merit unless protected by IP, qualification costs or measured brand premium | Segment pricing and utilization |
| Proved reserves, backlog or retained acreage totals alone | Result mistaken for cause | Depletion, production and reinvestment inputs |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Normalized commodity prices and refining/chemical margins after 2026 disruptions | 9M 2026 contained $(3.941)bn of timing effects; Chemical margins fell below the prior ten-year range. 2026 Q3 earnings release pp. 8–9 and 10-Q MD&A | Post-disruption filings, government price and utilization data, and margin disclosures after derivative/LIFO effects unwind |
| Exact TTM commodity-timing adjustment | Nine-month effects are disclosed, but no comparable standalone 4Q 2025 amount was found | A company reconciliation for 4Q 2025 or a full-quarter timing table |
| Permian well productivity and capital efficiency after Pioneer | Production reached record levels, but company totals do not separate acreage quality, spacing, decline or parent-child interference | Cohort-level production, decline, lateral, spacing and capital data reconciled to state records |
| Guyana net cash economics and durability of fiscal terms | Exclusive licenses and low stated project breakevens support resource value; ExxonMobil retains 45% and operatorship | Audited field cash flows, cost-recovery audits, reserve revisions, production-license compliance and stable PSC/fiscal treatment |
| Duration of the Chemical downturn | 2025 Chemical income fell 69%; trade commentary cites excess capacity and China export pressure | Industry closures, utilization, regional trade flows and several quarters of segment unit margins |
| Commercial return on Denbury’s CO₂ network | Installed pipeline and storage rights exist; binding system-wide utilization, price and standalone returns are not disclosed | Executed take-or-pay contracts, permitted storage, injected volumes, customer concentration and project-level cash returns |
| Sustainability of structural savings | The company reports large cumulative savings, while absolute expense also moves with acquisitions, volumes and market factors; employee anecdotes allege bureaucracy and morale issues but are unverified | Unit operating cost, reliability, maintenance, safety, turnover and downtime data on a consistent asset basis |
| Return on Pioneer and Denbury acquisition consideration | Purchase prices and partial-period contributions are disclosed, but not complete post-close incremental cash returns | Acquisition-specific invested capital, synergies, sustaining capex, free cash flow and ROCE reconciliation |
| Climate and coastal-litigation exposure | Claims remain contested; management says material loss is remote and provides no estimable range | Final judgments, settlements, insurance recoveries or an accounting reserve with a disclosed range |
| Valuation-date diluted share count after continuing repurchases | 4.079222444bn shares were outstanding September 30; no later exact count was filed | The next cover-page count and equity-compensation dilution disclosure |