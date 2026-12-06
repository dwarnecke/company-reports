# Moderna, Inc. (Nasdaq: MRNA) — Research stage

## Research conclusion

Moderna remains economically dependent on its COVID-19 franchise despite having five approved products. The central tension is between a large funded development platform and weak present commercial economics:

- 2025 product revenue was $1.818 billion, of which $1.810 billion came from COVID-19 vaccines; RSV contributed only $8 million. In the first nine months of 2026, COVID-19 still generated $1.680 billion of $1.719 billion product sales. These are sourced facts.
- Trailing-twelve-month revenue through September 2026 was $2.525 billion and the net loss was $2.789 billion. These are derived amounts.
- Reported product-sales deductions were approximately 45% of gross sales in 2025 and 44% in the first nine months of 2026. Cost of sales was burdened by inventory, unused-capacity and patent-settlement charges, but even after removing identified charges, the disclosures do not support a durable per-dose cost advantage.
- Moderna had $7.976 billion of unrestricted cash and investments at September 30, 2026, but also $3.600 billion of face-value debt. Using a judgmental $2.000 billion minimum operating balance leaves $5.976 billion of excess financial assets before debt.
- The strongest present barriers are issued patents, regulatory approvals, installed government-partnership infrastructure and the executed Merck oncology collaboration. Each is time-boxed or dependent on continued regulatory, contractual or clinical success. I found no demonstrated structural moat that can presently support superior returns beyond year ten.
- The most consequential unresolved issues are whether non-COVID products can achieve meaningful commercial adoption, whether Moderna can operate its manufacturing base economically at lower volumes, and whether the oncology platform can be delivered and priced at commercially viable cycle times.

No market price, sell-side estimate, reverse DCF, valuation outcome or probability was used.

## Evidence convention and scope

- **F — sourced fact:** reported directly by a primary source.
- **D — derived:** reproduced from sourced inputs using decimal arithmetic.
- **J — judgment:** an analytical classification or assumption, explicitly labeled.
- Dollar amounts are millions unless stated otherwise.

I reviewed Moderna’s five latest filed fiscal years—2021 through 2025—and the latest interim filing, the quarter ended September 30, 2026. Core filings were:

- Moderna, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), particularly cover page; Items 1 and 1A; MD&A, pp. 91–107; financial statements and Notes 1–14, pp. 108–137.
- Moderna, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), cover; financial statements, pp. 6–11; notes, pp. 12–32; MD&A, pp. 33–43; legal proceedings, pp. 44–47.
- Moderna, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285225000022/mrna-20241231.htm), MD&A, financial statements and cash-flow footnotes.
- Moderna, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285224000015/mrna-20231231.htm), MD&A, pp. 93 onward; statements and Note 7.
- Moderna, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285223000011/mrna-20221231.htm), financial statements and inventory/commitment notes.
- Moderna, [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm), beneficial ownership, compensation, related-party and governance sections.

All internet sources were retrieved November 9, 2026, between 15:39 and 15:51 CST. The principal calculations can be rerun from [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261109T213928Z-2637/workings/01-research-baseline.ps1).

## Valuation date and security

**Valuation date:** November 9, 2026. The shell returned `2026-11-09 15:50:40 -06:00`. **F**

The security is **Moderna, Inc. common stock**, par value $0.0001 per share, traded under **MRNA on the Nasdaq Stock Market LLC**. Moderna had 404,620,975 common shares outstanding on October 30, 2026. No preferred shares were outstanding. [Q3 2026 Form 10-Q, cover page and balance sheet, pp. 1, 8](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm). **F**

### Diluted planning count

A best-supported valuation-date proxy is **442.621 million shares**:

| Component | Shares | Nature |
|---|---:|---|
| Common shares outstanding, October 30, 2026 | 404.621 | F |
| Q3 incremental dilutive equity awards | 24.000 | F; dependent on average share price |
| Initial conversion shares for $3 billion convertibles | 14.000 | F |
| **Planning count** | **442.621** | **D** |

The Q3 GAAP diluted count was 430 million: 401 million basic shares, 24 million incremental awards and 5 million conversion shares for the portion of the quarter the notes were outstanding. The notes initially convert into approximately 14 million shares, with a maximum of approximately 21 million; capped calls cover the initial 14 million shares between initial and cap prices of $210.58 and $392.62. [Q3 2026 Form 10-Q, Note 10 and EPS note, pp. 23–27](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm). **F**

This count is a planning proxy, not a prediction. A later valuation must treat the convertibles consistently: it must not both subtract the full debt principal and assume full conversion without separately recognizing the corresponding debt extinguishment and capped-call economics.

## Baseline financial inputs

### Trailing twelve months

The TTM calculation is 2025 fiscal year plus nine months ended September 30, 2026, less the comparable nine months of 2025.

Operating working-capital investment is the negative of the aggregate cash-flow-statement changes in receivables, inventories, prepayments and other operating assets, payables, accruals, deferred revenue, lease balances and other operating liabilities, including separately presented current-tax balances. A negative result means a cash release.

The historical 2023 calculation uses Moderna’s original 2023 cash-flow presentation. Later comparative filings reclassified an approximately $828 million deferred-tax adjustment into prepaids and other assets; treating that noncash tax reclassification as operating working capital would materially distort the series.

### Five-year history

Dollar lines below are sourced facts; percentages are derived.

| Fiscal year | Revenue | Net income | Operating income | Net margin | Operating margin | D&A | D&A/revenue | Capex | Capex/revenue | WC investment | WC/revenue | SBC | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 18,471 | 12,202 | 13,296 | 66.1% | 72.0% | 232 | 1.3% | 284 | 1.5% | (1,308) | (7.1%) | 142 | 0.8% |
| 2022 | 19,263 | 8,362 | 9,420 | 43.4% | 48.9% | 348 | 1.8% | 400 | 2.1% | 3,455 | 17.9% | 226 | 1.2% |
| 2023 | 6,848 | (4,714) | (4,239) | (68.8%) | (61.9%) | 621 | 9.1% | 707 | 10.3% | 139 | 2.0% | 305 | 4.5% |
| 2024 | 3,236 | (3,561) | (3,945) | (110.0%) | (121.9%) | 189 | 5.8% | 1,051 | 32.5% | 78 | 2.4% | 429 | 13.3% |
| 2025 | 1,944 | (2,822) | (3,074) | (145.2%) | (158.1%) | 215 | 11.1% | 192 | 9.9% | (233) | (12.0%) | 483 | 24.8% |

Sources: statements of operations and cash flows in the [2022](https://www.sec.gov/Archives/edgar/data/1682852/000168285223000011/mrna-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1682852/000168285224000015/mrna-20231231.htm) and [2025](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) Forms 10-K.

The cycle is unusually stark: revenue fell 90% from $19.263 billion in 2022 to $1.944 billion in 2025 while the expanded R&D and manufacturing base remained. This is a derived historical comparison, not a forecast.

### Current company guidance

Moderna’s November 6, 2026 guidance calls for:

- 2026 revenue of **15%–25% growth over 2025**, mechanically equivalent to approximately **$2.236–$2.430 billion**. **F/D**
- Cost of sales of approximately **$1.7 billion**, including approximately **$900 million** from the Arbutus settlement. **F**
- R&D expense of approximately **$2.7 billion** and SG&A of approximately **$1.0 billion**. **F**
- Year-end cash and investments of **$8.1–$8.3 billion**. **F**
- Approximately half of annual revenue from the United States and half internationally. **F**

Source: Moderna, [Third Quarter 2026 financial results, SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm), “2026 Financial Framework.” Its last explicit 2026 capex guidance was $200–$300 million in the first-quarter release. Moderna has one reportable segment and therefore provides no separate segment guidance.

### Identified unusual or non-recurring items

These amounts sit inside GAAP earnings. Manufacturing write-offs recur often enough that later normalization should not automatically remove them in full.

| Period | Item and income-statement line | Amount | Treatment and source |
|---|---|---:|---|
| 2022 | Inventory write-downs, cost of sales | 1,300 | F; [2022 10-K, cost-of-sales MD&A and inventory note](https://www.sec.gov/Archives/edgar/data/1682852/000168285223000011/mrna-20221231.htm) |
| 2022 | Unused capacity and wind-down, cost of sales | 677 | F; same source |
| 2022 | Firm purchase commitments/cancellations | 725 MD&A; 617 firm-commitment note | F; overlapping disclosures, so not additive |
| 2022 | NIAID catch-up royalty within royalties | 400 | F; part of approximately $1.1 billion total royalty expense |
| 2023 | Inventory write-downs, cost of sales | 2,200 | F; [2023 10-K, MD&A and Note 7](https://www.sec.gov/Archives/edgar/data/1682852/000168285224000015/mrna-20231231.htm) |
| 2023 | Unused capacity/wind-down | 981 | F |
| 2023 | Firm purchases/cancellations | 205 MD&A; 141 note | F; overlapping |
| 2024 | Inventory write-downs | 495 | F; [2024 10-K, cost-of-sales MD&A](https://www.sec.gov/Archives/edgar/data/1682852/000168285225000022/mrna-20241231.htm) |
| 2024 | Wind-down expense, including $238 terminated CMO expense | 263 | F |
| 2024 | Unused manufacturing capacity | 105 | F |
| 2024 | Purchase commitments | 60 | F |
| 2025 | Inventory write-downs | 291 | F; [2025 10-K, pp. 96–97 and inventory note](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) |
| 2025 | Unused capacity/wind-down | 93 | F |
| 2025 | Firm purchase commitments | 24 | F |
| 9M 2026 | Arbutus settlement, cost of sales | 876 | F; part of $950 cash settlement, with $74 recorded as an intangible asset |
| 9M 2026 | Inventory write-downs | 133 | F |
| 9M 2026 | Unused manufacturing capacity | 54 | F |
| TTM | Inventory write-downs: 291 + 133 − 147 | 277 | D |
| TTM | Arbutus settlement | 876 | F/D; no comparable-period charge |

The first-nine-month 2025 filing did not separately disclose unused-capacity expense in a way that permits a reliable TTM subtraction. Consequently, TTM unused-capacity charges cannot be established.

For perspective, 2025 product sales were $1.818 billion and reported cost of sales was $868 million. Removing the disclosed $291 million inventory, $93 million unused-capacity and $24 million commitment charges gives an **illustrative**, not normalized, gross-margin proxy of 74.7%. For 9M 2026, removing the $876 million settlement, $133 million inventory charge and $54 million unused-capacity charge from $1.366 billion cost of sales gives an illustrative 82.4%. Both are derived ceilings; they do not prove sustainable economics because they retain royalties and fixed costs while excluding recurring forecast errors and capacity underutilization.

## Balance sheet and funding

At September 30, 2026:

| Item | Amount | Nature |
|---|---:|---|
| Cash and equivalents | 1,195 | F |
| Marketable securities | 3,976 | F |
| Non-current investments | 2,805 | F |
| **Unrestricted cash and investments** | **7,976** | **D** |
| Restricted cash excluded | 1 | F |
| Judgmental minimum operating balance | 2,000 | J |
| **Excess financial assets before debt** | **5,976** | **D/J** |

Source: [Q3 2026 Form 10-Q, balance sheet and cash-flow reconciliation, pp. 6–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

The $2 billion minimum is a judgment, approximately one quarter of current operating cash costs plus room for seasonal receivables; September receivables alone were $1.367 billion. It is deliberately above the credit agreement’s $500 million minimum-liquidity covenant. There is no disclosed trapped cash; only $1 million was restricted.

### Debt and maturities

| Instrument | Face / carrying amount | Terms and maturity |
|---|---:|---|
| Senior secured term loan | 600 / 591 | SOFR + 5.5% or base + 4.5%; 9.23% at September 30; bullet maturity November 24, 2030; first lien on substantially all assets |
| Zero-coupon convertible senior notes | 3,000 / 2,958 | Senior unsecured; due March 1, 2032; initial conversion into approximately 14 million shares |
| **Total** | **3,600 / 3,549** | D |

The credit facility also included a $900 million delayed-draw facility: $400 million available through November 24, 2027, and $500 million contingent through November 24, 2028. The minimum-cash covenant rises to $750 million if drawings exceed $1 billion. Source: [Q3 2026 Form 10-Q, Note 10, pp. 23–26](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

Lease liabilities totaled approximately $680 million. Undiscounted payments were $21 million for the remainder of 2026, $97 million in 2027, $81 million in 2028, $82 million in 2029, $80 million in 2030 and $679 million thereafter. **F**

A mechanical TTM owner-cash bridge is:

`-2,789 net income + 257 D&A - 185 capex - (-280 WC investment) + 3,600 net borrowing = 1,163`

This **$1.163 billion** result is derived but not normalized owner cash flow: it is dominated by the convertible financing and contains the Arbutus settlement and manufacturing charges. It should not be treated as recurring cash generation.

## Company investigation

### Business model and operating drivers

Moderna reports one operating segment. Its commercial products at September 30, 2026 were:

- Spikevax and mNEXSPIKE for COVID-19;
- mRESVIA for RSV;
- mCOMBRIAX in Europe and mCOFLU in Canada, combining COVID and influenza protection;
- mFLUSIVA for influenza in the United States and Canada.

The combination products had not generated meaningful commercial sales by September 30, and mFLUSIVA sales were immaterial because of launch timing. [Q3 2026 Form 10-Q, Business Update and Revenue Note, pp. 29, 36–38](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm). **F**

Revenue comes from:

1. Product sales to governments and international organizations, and through US wholesalers, distributors, retailers and healthcare providers.
2. Collaboration and licensing arrangements.
3. Grants and government partnerships.
4. Stand-ready or pandemic-preparedness services.

Revenue is recognized when control transfers, generally on delivery, with payment terms commonly 30–60 days. Gross revenue is reduced for chargebacks, governmental and commercial rebates, discounts, returns and distribution fees. [2025 10-K, Revenue Recognition Note, pp. 110–114](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). **F**

The few decisive owner-cash drivers are:

- administered doses, realized net price and gross-to-net deductions;
- product mix and official vaccination recommendations;
- manufacturing utilization, batch yield, obsolescence and unused-capacity charges;
- R&D spending and regulatory conversion of pipeline programs;
- seasonal receivables and deferred government revenue;
- litigation/royalty burdens;
- debt and equity dilution.

### Product and geographic concentration

| Period | COVID product sales | RSV product sales | Other revenue | Total revenue |
|---|---:|---:|---:|---:|
| 2025 | 1,810 | 8 | 126 | 1,944 |
| 9M 2026 | 1,680 | 39 | 128 | 1,847 |

Other 2025 revenue included $80 million of stand-ready revenue, $22 million of grants, $13 million of collaboration revenue and $11 million of license revenue. [2025 10-K, Revenue Note](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). **F**

First-nine-month 2026 product sales were geographically split $914 million United States, $569 million Europe and $236 million rest of world. [Q3 2026 10-Q, revenue tables, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm). **F**

### Industry and competitors

The vaccine market combines substantial technical and regulatory barriers with powerful incumbents and concentrated public purchasers.

- BioNTech reported that Pfizer/BioNTech’s Comirnaty held more than 50% of the global COVID-19 vaccine market in fall 2025. This is a competitor-reported market-share estimate, not independently verified. [BioNTech, 2025 Form 20-F, pp. 105–106](https://www.sec.gov/Archives/edgar/data/1776985/000177698526000017/bntx-20251231.htm).
- Pfizer reported $4.367 billion of 2025 Comirnaty revenue and $1.033 billion from Abrysvo, compared with Moderna’s $1.810 billion COVID and $8 million RSV product sales. [Pfizer, 2025 Form 10-K, product-revenue table](https://www.sec.gov/Archives/edgar/data/78003/000007800326000026/pfe-20251231.htm). **F**
- GSK reported £593 million of 2025 Arexvy sales. [GSK, 2025 Annual Report/Form 20-F, p. 180](https://www.gsk.com/media/0t2lqb2w/2025-annual-report-on-form-20-f.pdf). **F**
- Influenza is served by established producers including Sanofi, GSK, CSL Seqirus and Pfizer/BioNTech development programs.

The CDC does not prefer one RSV vaccine over another and recommends a single RSV dose—not annual vaccination—for covered adult populations. This creates demand depletion and limits recurring revenue from each vaccinated patient. [CDC, “RSV Vaccine Guidance for Adults”](https://www.cdc.gov/rsv/hcp/vaccine-clinical-guidance/adults.html), recommendation and dosing sections. **F**

COVID recommendations, annual strain selection, labeling and payer coverage remain material demand gates. The 2026–27 CDC guidance recommends vaccination for adults but product labels and risk-based eligibility constrain younger populations; no manufacturer has preferential status. [CDC, “Staying Up to Date with COVID-19 Vaccines”](https://www.cdc.gov/covid/vaccines/stay-up-to-date.html). **F**

Entry requires clinical evidence, regulatory approval, validated cGMP manufacturing and pharmacovigilance. Nevertheless, Pfizer/BioNTech already competes directly in mRNA, and traditional protein, viral-vector and other vaccine technologies remain substitutes. Market growth by itself is therefore not a barrier.

### Customers, contracts and bargaining power

Customer concentration in 2025 included:

- Federal Office of Bundeswehr Equipment, Information Technology and In-Service Support: 15% of revenue;
- Government of Canada: 13%;
- Cardinal Health: 11%.

At year-end, Canada represented 33% of receivables, Mexico 29% and Boryung 17%. In 2024, the UK accounted for 16% of revenue and 65% of receivables. [2025 10-K, concentration note, pp. 118–119](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). **F**

Government agreements support access but often permit modification or termination, and annual procurement volumes are exposed to policy and appropriations. The large gross-to-net deductions and concentration show meaningful government, payer and channel bargaining power. **J based on F**

Moderna has installed long-term domestic-manufacturing partnerships:

- A ten-year UK partnership announced in December 2022, including an innovation and manufacturing center. [UK Government, “UK cements 10-year partnership with Moderna”](https://www.gov.uk/government/news/uk-cements-10-year-partnership-with-moderna-in-major-boost-for-vaccines-and-research).
- An Australian partnership centered on a domestic mRNA facility, opened in December 2024. [Australian Government, “Australia’s first end-to-end mRNA facility”](https://www.health.gov.au/ministers/the-hon-mark-butler-mp/media/australias-first-end-to-end-mrna-facility).
- A Canadian long-term manufacturing partnership; the commercially sensitive contract term is not publicly established. [Government of Canada, “Government of Canada announces agreement with Moderna”](https://www.canada.ca/en/innovation-science-economic-development/news/2021/08/government-of-canada-announces-agreement-with-leading-covid-19-vaccine-developer-moderna-inc-to-build-mrna-vaccine-facility-in-canada.html).

UK and Australian facilities were licensed and operational during 2025, while the Canadian facility produced vaccine in September 2025. **F**

### Suppliers and commitments

Moderna depends on single-source or limited-source materials and processes for which alternatives may require lengthy qualification and regulatory work. [2025 10-K, Item 1A, “We rely on third parties…” risk factor](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). **F**

At December 31, 2025, Moderna disclosed:

- $411 million of noncancelable raw-material and manufacturing commitments through 2029;
- approximately $1.0 billion of R&D and other commitments through 2032;
- approximately $1.8 billion of cancelable purchase orders.

These obligations provide supply but do not confer exclusive input access. Supplier concentration also transfers bargaining and execution risk to Moderna.

### Unit economics and returns on capital

Moderna does not disclose administered doses, realized revenue per dose, direct cost per dose, product-level contribution margin, plant utilization or government minimum purchase volumes. Consequently, true unit economics cannot be established.

The available aggregate evidence shows that cost of sales did not flex smoothly with declining volume:

| Year | Cost of sales as percentage of product sales |
|---|---:|
| 2022 | 29% |
| 2023 | 70% |
| 2024 | 47% |
| 2025 | 48% |

These are derived from the filings. The 2023 result includes unusually large inventory and capacity charges, but the repeated write-offs demonstrate that demand forecasting, shelf life and capacity loading are core economics rather than incidental accounting noise.

From 2021 through 2025, Moderna spent:

- **$17.806 billion on R&D**; and
- **$2.634 billion on capital expenditures**.

Both are derived sums. The investment has built multiple approved products and a broad pipeline, but by 2025 the approved non-COVID products had not yet generated commercially material revenue. Historical incremental returns have therefore been negative since 2023; the development cycle remains incomplete. **J based on F/D**

### Management and capital allocation

Stéphane Bancel is CEO, Stephen Hoge is President, James Mock is CFO, and Juan Andres became COO effective October 5, 2026 in a newly created position. [Moderna 2026 proxy](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm), executive-officer section; [October 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000181/mrna-20261005.htm). **F**

At least 68% of target executive compensation is equity-based. The 2022 performance stock units vested at 55% and 2023 units at 50%; the proxy states that all executive options granted from 2021 through 2024 were underwater at the measurement date. Salaries and target bonuses were frozen for 2026. Revenue is the most heavily weighted annual bonus measure, supplemented by pipeline goals. [2026 proxy, Compensation Discussion and Analysis, pp. 36–61](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm). **F**

Capital allocation record:

| Use/source | Amount | Assessment |
|---|---:|---|
| 2021–23 share repurchases | 5,339 for approximately 34 million shares | Approximate derived average $157.03 per share; based on rounded disclosed share counts |
| Remaining repurchase authorization | 1,667 | F |
| Repurchases in 2024 through 9M 2026 | 0 | F |
| 2021–25 R&D | 17,806 | D |
| 2021–25 capex | 2,634 | D |
| 2025 secured borrowing | 600 | F |
| 2026 convertible borrowing | 3,000 | F |

Despite the repurchases, shares outstanding rose from approximately 382 million at December 2023 to 404.6 million in October 2026, principally through employee equity issuance and exercises. The buyback therefore did not produce a lasting reduction in reported share count. That is an ex-post capital-allocation judgment; no current market quote was used.

Moderna has never paid a dividend, and its credit documents restrict distributions. It also completed an approximately $85 million acquisition in 2023, immaterial relative to R&D and repurchases.

### Governance and ownership

Moderna has one common voting class and no preferred stock outstanding. Beneficial ownership disclosed in the March 2026 proxy was:

| Holder | Ownership |
|---|---:|
| FMR | 10.4% |
| Vanguard | 9.8% |
| Stéphane Bancel | 7.6% |
| BlackRock | 6.4% |
| Baillie Gifford | 5.2% |
| All directors and executive officers | 10.8% |

Chair Noubar Afeyan held approximately 1.8% and is affiliated with Flagship Pioneering. [2026 proxy, beneficial ownership table, pp. 72–74](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm). **F**

The proxy reported no transaction exceeding $120,000 with a related person since January 1, 2025 other than normal compensation and indemnification. Ernst & Young has served as auditor since 2014 and issued unqualified opinions on the financial statements and internal control. No restatement or material weakness was disclosed. The 2025 critical audit matter concerned estimation of product returns. [2025 10-K, auditor’s report and critical audit matter](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). **F**

### Litigation and regulation

The most material current proceedings are:

- **Arbutus:** Moderna paid $950 million, recognized $876 million in cost of sales and recorded a $74 million intangible asset. Depending on appeal results, up to a further $1.3 billion could become payable; no additional liability was accrued. **F**
- **Pfizer/BioNTech patent litigation:** In September 2026 the European Patent Office revoked EP3590949 in all designated states. Related actions were dismissed in Belgium, Ireland and the Netherlands; Germany and UK matters and a newer UPC claim involving EP3981437 remained. **F**
- Other disclosed claims include Northwestern, Bayer/Monsanto, mNG Bio, BioNTech, CureVac, Sanofi and Translate Bio matters. Moderna had not recognized a material contingent liability for these claims at September 30, 2026. **F**
- GSK and Moderna settled their patent dispute in October 2026 through cross-licenses without a disclosed payment. **F**
- A securities class action was dismissed with prejudice on October 13, 2026, subject to possible appeal. **F**

Source: [Q3 2026 Form 10-Q, contingencies and legal proceedings, pp. 27–31 and 44–47](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

Commercial exposure also depends on FDA and foreign approvals, annual vaccine formulations, cGMP compliance, postmarketing studies, CDC/ACIP recommendations, payer coverage and government price controls. mFLUSIVA’s indication for adults 65 and older received accelerated approval and requires confirmatory evidence. **F**

### Outside evidence and contrary leads

Employee reviews are mixed: Glassdoor displayed approximately 3.2/5, 41% recommending the company and weak senior-management and work-life ratings as of November 6, 2026. These are anonymous, self-selected opinions and are not verified facts. They are relevant only as an execution-risk lead; the primary evidence supporting further investigation is repeated restructuring, spending reductions and the creation of a COO role. [Glassdoor, “Moderna Reviews”](https://www.glassdoor.com/Reviews/Moderna-Reviews-E453959.htm).

Practitioner and investor discussions alternately emphasize Moderna’s purpose-built manufacturing base and criticize cash burn and the complexity of patient-specific oncology manufacturing. Those views were not used as assumptions. The filings independently confirm the large fixed manufacturing footprint, ongoing cash losses and an approximately six-week patient-specific intismeran manufacturing cycle; they do not disclose a viable commercial price or unit margin.

## Required concluding tables

### Baseline

| Line | Latest fiscal year: 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 1,944 F | 1,847 F | 1,266 F | **2,525 D** |
| Net income attributable to common | (2,822) F | (1,963) F | (1,996) F | **(2,789) D** |
| D&A | 215 F | 190 F | 148 F | **257 D** |
| Capital expenditures | 192 F | 146 F | 153 F | **185 D** |
| Operating working-capital investment | (233) F | 1,279 F | 1,326 F | **(280) D** |

Sources: [2025 Form 10-K, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 6–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Issued patents covering approved COVID and RSV products | Protected IP | Legal exclusion can preserve price and product volume | Issued patent families and licensed IP; disclosed principal US protection runs to approximately 2041 and European protection to approximately 2036 | Patent expiry, invalidation, non-infringing design-around or successful compulsory-license/competition challenge | **Time-boxed** |
| Approved-product licenses and manufacturing authorizations | Regulatory and reimbursement standing | Legal market access and eligibility for government and payer coverage | FDA, European, Canadian and other approvals plus validated cGMP manufacturing and product-specific evidence | Revocation, failed confirmatory study, noncompliance, label/recommendation or coverage loss, or displacement by superior evidence | **Outcome-dependent**: benefit persists only while approval and recommendation remain |
| Installed UK, Australian and Canadian government partnerships | Distribution and ecosystem control | Local supply access, preparedness revenue and preferential participation in domestic procurement | Executed long-term agreements plus installed, licensed domestic facilities that a rival cannot immediately replicate | Government termination or modification, appropriation failure or contract expiry—UK approximately 2032 and Australia approximately 2034; Canada term undisclosed | **Time-boxed** |
| Merck intismeran/Keytruda collaboration | Cornered resource | If approved, shared development and commercial economics with access to Merck’s specific Keytruda combination and oncology organization | Executed 2016/2018 collaboration; Merck exercised its option for $250 million and costs/profits are shared equally | Program failure, agreement termination, Keytruda displacement or loss of commercial relevance | **Outcome-dependent** |
| Issued influenza and combination-vaccine patent estate | Protected IP | Can exclude exact claimed formulations and combinations | Granted product/formulation patents and proprietary manufacturing know-how | First material expiry, invalidation, design-around or competitor evidence that avoids the claims; complete expiry schedule was not disclosed | **Time-boxed; duration not quantifiable from current disclosure** |

Evidence against durability is material: the European revocation demonstrates patent-challenge risk; annual recommendations and price negotiations attack regulatory standing; governments can change or terminate procurement; rival vaccines substitute readily; and single-dose RSV vaccination depletes rather than locks in demand. No item is presently classified as structural beyond year ten.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Large respiratory and oncology markets | Market opportunity | Addressable demand and competitive-entry intensity |
| mRNA platform breadth and pipeline count | Contingent or unproven | Program-level technical and regulatory risk |
| Positive intismeran Phase 3 evidence and proprietary patient algorithm | Contingent or unproven until approval; product-specific evidence is promising but no commercial barrier or economics are established | Oncology program feasibility and commercial adoption |
| mNEXSPIKE’s lower dose or product attributes | Product merit | Adoption and possible cost/price economics if competitors do not match it |
| Scientific talent, culture and management experience | Capability claim | Execution risk; no demonstrated cost, yield or cycle-time result rivals cannot match |
| R&D spending and manufacturing capex | Capability claim/result mistaken for cause | Reinvestment requirement and operating leverage |
| Large cash balance | Cushion or diversification | Funding runway and excess-asset valuation |
| Government grants and general pandemic support | Support rivals can obtain | Funding and program risk; specific installed contracts are separately classified as a moat |
| Manufacturing scale and installed capacity | Result mistaken for cause | Fixed-cost leverage and execution risk; repeated unused-capacity charges contradict a proven cost advantage |
| COVID market share or first-mover status | Head start or result mistaken for cause | Commercial-position evidence, not a barrier |
| Product portfolio breadth | Cushion or diversification | Revenue-mix risk; non-COVID products remain commercially small |
| Wholesaler and government relationships | Support rivals can obtain | Distribution execution and customer concentration; the specific long-term domestic-facility contracts are separately classified |
| Vaccine brand and safety reputation | Brand claim without demonstrated premium | Adoption risk; no disclosed price premium or controlled evidence of preference |
| Patient or provider switching costs | No retained demand | Vaccines are chosen each season or administered once; RSV’s single-dose schedule consumes rather than locks in demand |
| Network effects | No user-to-user value mechanism | Nowhere |
| Structural low-cost position | No demonstrated barrier or result | Margin assumptions must reflect royalties, excess capacity, write-offs and rival scale |
| Efficient scale | Not established | Rival incumbents are large and Moderna has excess capacity |
| Supplier access | Support rivals can obtain and some inputs are single-source risks | Supply continuity and bargaining-power risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can non-COVID products become commercially material? | 2025 RSV sales were $8 million; 9M 2026 RSV sales were $39 million, while flu sales were immaterial. [2025 10-K, revenue note](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Product-level doses, net prices, market shares, repeat purchasing and contribution margins over at least two full respiratory seasons |
| What are normalized vaccine unit economics? | No doses, realized net price per dose, direct cost per dose or plant utilization are disclosed; gross-to-net deductions were 44%–45% and manufacturing charges recurred | Product-level net price, variable cost, royalty, batch yield, capacity utilization and write-off disclosure |
| Can the manufacturing base operate economically at post-pandemic volume? | Cost-of-sales ratios rose sharply as COVID volume declined; 2022–26 contain repeated inventory and unused-capacity charges | Stable utilization, reduced write-offs, positive product contribution after fixed manufacturing costs and disclosure of facility-level capacity |
| Is intismeran commercially manufacturable at scale? | The Merck collaboration is real and Phase 3 evidence is advanced, but the individualized process takes approximately six weeks and no price or unit cost is disclosed | Regulatory approval, validated commercial cycle time, capacity, reimbursement, price and per-patient contribution economics |
| How durable are Moderna’s core patent claims? | Principal patents extend into the 2030s/2040s, but the EPO revoked EP3590949 and several infringement/counterclaims remain | Final appellate decisions, claim-by-claim freedom-to-operate analysis and a complete product/patent expiry map |
| How much of the international government revenue is contractually protected? | UK and Australian facilities have long-term agreements, but governments retain modification/termination power and Canadian commercial terms are undisclosed | Minimum-volume, price, termination-compensation and renewal terms for each agreement |
| Will official recommendations widen or narrow demand? | COVID and RSV demand depends heavily on CDC/ACIP and foreign policy; RSV is a single dose and no product is preferred | Final annual recommendations, reimbursement rules, labeled populations and observed vaccination rates |
| What is a defensible minimum operating cash balance? | September cash/investments were $7.976 billion, receivables $1.367 billion and current annual cash costs remain several billion; $2.0 billion is a judgment | A stable post-restructuring expense base, seasonal working-capital data and management liquidity targets |
| Will cost reductions impair pipeline execution? | R&D fell from $4.845 billion in 2023 to $3.132 billion in 2025; management has restructured and installed a COO | Program-level spending, timelines, employee retention, trial enrollment and manufacturing-quality metrics |
| What is the ultimate liability from remaining patent disputes? | Arbutus can add up to $1.3 billion on appeal; numerous other cases seek unspecified damages and no material liability is accrued | Final judgments or settlements and quantified royalty/damages terms |
| Will equity issuance continue to offset repurchases? | Shares rose from approximately 382 million at December 2023 to 404.6 million in October 2026 despite earlier buybacks; SBC was $483 million in 2025 | Annual grant, vesting, forfeiture and exercise data plus the future repurchase policy |
| Are the combination-vaccine and flu patent estates economically protective? | Issued patents exist, but the filing does not provide a complete claim and expiry schedule and launches are too recent for commercial proof | Product-by-product patent mapping, competitor design-around analysis, launch share, price and margin evidence |