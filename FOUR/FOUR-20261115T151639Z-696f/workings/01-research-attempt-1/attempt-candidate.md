# Shift4 Payments, Inc. (NYSE: FOUR) — Research stage

**Valuation date:** November 15, 2026, obtained from PowerShell `Get-Date` at `2026-11-15T09:36:49-06:00` (CST).

**Security:** Shift4 Payments, Inc. Class A common stock, par value $0.0001 per share, trading as **FOUR on the New York Stock Exchange**. Shift4 also has listed 6.00% Series A mandatory convertible preferred stock, but FOUR denotes the Class A common. [Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), cover page.

Unless stated otherwise, monetary figures are USD millions. Evidence labels are:

- **[S]** sourced fact.
- **[D]** derived from cited inputs.
- **[J]** analytical judgment.

All linked sources were retrieved November 15, 2026, between 09:17 and 09:40 CST. Calculations reproduce in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261115T151639Z-696f/workings/01-research-baseline.ps1).

## Evidence reviewed and accounting cautions

I read the five latest annual filing sets and the latest interim filing:

- [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), especially Item 1, Item 7, financial statements, and Notes 2, 5, 11, 13, 17–19.
- [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466925000011/four-20241231.htm), statements, cash-flow reclassification, income-tax note, and non-GAAP reconciliation.
- [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466924000007/four-20231231.htm), statements and Notes covering the 2021–2023 history.
- [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466923000006/four-20221231.htm), statements, revenue and acquisition notes.
- [Restated 2021 Form 10-K/A](https://www.sec.gov/Archives/edgar/data/1794669/000179466922000058/four-20211231.htm), Background and Effect of Restatement, Note 3, and Item 9A.
- [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), cover; pp. 6–9; Notes 5–6, 10, 19–20; and MD&A.

Four comparability issues matter:

1. **The original 2021 statements cannot be used.** Shift4 restated 2021 and several interim periods after determining that capitalized customer-acquisition costs had been misclassified as investing rather than operating cash flow. The Audit Committee said the original filings should not be relied on, and management identified a material weakness. The SEC had specifically questioned the classification in its [May 13, 2022 comment letter](https://www.sec.gov/Archives/edgar/data/1794669/000000000022005162/filename1.pdf), comment 8. I use the restated and subsequently recast figures. **[S]**

2. Beginning in Q4 2024, Shift4 reclassified settlement activity from operating to financing cash flow. The current filings recast the comparative cash-flow figures, so older reported CFO figures—particularly 2023—are not directly comparable. [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466925000011/four-20241231.htm), Consolidated Statements of Cash Flows and settlement-activity footnote. **[S]**

3. Gross revenue is not a clean measure of economic revenue. Core payment revenue includes large card-network pass-through fees, while acquired Global Blue tax-free-shopping revenue is recognized net of the traveler refund and merchant revenue share. Global Blue entered Shift4’s results only from July 3, 2025. Consequently, gross-revenue margins and GRLNF/volume cannot be interpreted as pure prices or take rates after the acquisition. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Revenue and Global Blue acquisition notes; [Global Blue 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm), Note 4, Revenue Recognition. **[S]**

4. The audited 2025 statements and EBITDA reconciliation report a **$9 million intangible impairment**, but the 2026 proxy footnote says **$11 million** for the same acquisition-related impairment. I use the audited $9 million and leave the unexplained $2 million discrepancy unresolved. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Statements of Operations and EBITDA reconciliation; [2026 proxy](https://www.sec.gov/Archives/edgar/data/1794669/000119312526197191/d34878ddef14a.htm), Appendix A, footnote (c). **[S]**

## Baseline financial inputs

### TTM and owner-cash starting point

The required TTM calculation is FY2025 + nine months ended September 30, 2026 − nine months ended September 30, 2025. The closing Baseline table gives every component.

Ordinary operating working-capital investment is defined here as the negative of cash-flow changes in receivables, prepaid and other operating assets, inventory, accounts payable, accrued liabilities and deferred revenue. It excludes capitalized customer-acquisition costs, residual-commission buyouts, sponsor-bank deposits, leases, acquisition consideration and settlement flows because these are separately identified. **[J definition; D amounts]**

The resulting TTM operating working-capital investment is:

`$6 + $40 − $18 = $28 million`. **[D]**

A mechanical, deliberately unnormalized owner-cash bridge under the required policy is:

`Common net income 53 + D&A 537 − capex 271 − operating WC 28 − capitalized CAC 76 − residual buyouts 11 − sponsor-bank deposits 2 + net borrowing 809 = $1,011 million`. **[D]**

Important qualifications:

- Common net income is already after interest, minority claims, $62 million of preferred/redeemable-NCI dividends, and $91 million of SBC expense. SBC is **not** added back.
- The $1,011 million is not normalized earning power: $809 million came from net borrowing.
- Acquisition spending is treated separately as capital allocation. A later model must decide whether some recurring acquisition spending is economically necessary reinvestment; it cannot both capitalize acquisitions separately and subtract them again.
- No one-off earnings adjustment is made at this research stage.

Sources: [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Statements of Operations and Cash Flows; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Condensed Statements of Operations and Cash Flows.

### Five-year operating history

| Year | Gross revenue [S] | GRLNF [S] | Payment volume, $bn [S] | Operating margin [D] | Common-net-income margin [D] | Capex/revenue [D] | D&A/revenue [D] | Operating WC/revenue [D] | SBC/revenue [D] | GRLNF/volume [D], bps |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 1,367.5 | 529.0 | 46.663 | (3.60%) | (3.52%) | 5.49% | 7.63% | 4.19% | 2.98% | 113.37 |
| 2022 | 1,993.6 | 727.5 | 71.588 | 4.75% | 3.77% | 5.24% | 7.48% | (2.44%) | 2.49% | 101.62 |
| 2023 | 2,564.8 | 940.4 | 109.034 | 4.48% | 3.36% | 5.30% | 8.37% | 1.68% | 2.24% | 86.25 |
| 2024 | 3,331.0 | 1,355.0 | 165.000 | 7.42% | 6.90% | 5.19% | 8.92% | 0.75% | 1.95% | 82.12 |
| 2025 | 4,180.0 | 1,981.0 | 209.000 | 8.40% | 1.89% | 5.60% | 10.33% | 0.14% | 1.96% | 94.78 |

A negative WC ratio means a cash release. D&A is the cash-flow-statement amount, including leased-equipment depreciation; capex includes equipment acquired for lease, capitalized software and PP&E. Sources: [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466924000007/four-20231231.htm), statements and GRLNF reconciliation; [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), statements and key metrics.

The falling GRLNF/volume ratio through 2024 does not, by itself, establish deteriorating pricing: mix, larger merchants and network-fee presentation all affect it. The 2025 increase is additionally distorted by Global Blue’s net revenue and only six months of its contribution. **[J]**

### Current company guidance

On November 5, Shift4 revised FY2026 guidance to:

| Metric | FY2026 company guidance [S] |
|---|---:|
| Payment volume | $240–250 billion |
| Gross revenue less network fees | $2.450–2.460 billion |
| Adjusted EBITDA | $1.110–1.130 billion |
| Non-GAAP diluted EPS | $5.05–5.15 |
| Adjusted free cash flow | $465–475 million |

Management described GRLNF guidance as approximately 4% below its original outlook and adjusted EBITDA approximately 6% below, while retaining approximately 42% adjusted-FCF conversion. These are management’s non-GAAP measures and are not forecast assumptions adopted here. [Shift4 Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), “2026 Outlook,” slide 12 and reconciliation tables. **[S]**

### Non-recurring and unusual items

Positive figures are expenses; parentheses are gains. Acquisition/restructuring amounts generally appear inside G&A or professional expense rather than as a separate GAAP line.

| Year/period | Item and amount [S/D] | GAAP line or location |
|---|---|---|
| 2021 | TSYS outage $26.3: $23.1 merchant credits, $2.8 partner payments and $0.4 other costs | $23.1 contra-revenue; partner and associated costs in cost of sales |
| 2021 | Acquisition, restructuring and integration $36.9; contingent remeasurement $0.2 | Embedded mainly in G&A/professional expense; remeasurement separately presented |
| 2022 | Acquisition/restructuring $28.2; contingent remeasurement gain $(36.6); investment gain $(15.1); TRA expense $1.7 | G&A/professional; remeasurement; gain on investments; change in TRA |
| 2023 | Acquisition/restructuring $28.3; contingent expense $23.1; impairment $18.6; investment gain $(12.2); TRA expense $3.4; FX/other $5.3 | G&A/professional; remeasurement; impairment; investment gain; TRA; other expense |
| 2024 | Acquisition/restructuring $38.8; contingent expense $4.0; investment gain $(66.7); TRA expense $289.0; FX/other $21.3 | Relevant separately presented lines except acquisition costs and FX/other |
| 2024 | Deferred-tax benefit $322.0, producing total tax benefit $296.1 | Income-tax benefit; largely valuation-allowance release and TRA-related tax accounting |
| 2025 | Acquisition/restructuring $84; contingent gain $(4); subsidiary-sale gain $(19); impairment $9; debt-extinguishment loss $12; TRA expense $4; FX/other $41 | Relevant separately presented lines except acquisition costs and FX/other |
| TTM | Acquisition/restructuring $82; contingent expense $2; subsidiary-sale gain $(19); impairment $9; investment gain $(2); TRA expense $7; FX/other $25 | Q4 2025 plus Q1–Q3 2026 reconciliation; **[D]** |

Sources: annual statements and non-GAAP reconciliations in the [restated 2021 10-K/A](https://www.sec.gov/Archives/edgar/data/1794669/000179466922000058/four-20211231.htm), [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466924000007/four-20231231.htm), [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466925000011/four-20241231.htm), [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), and [Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), quarterly reconciliation.

Acquisition and integration expense has appeared every year and rose with the acquisition program. It is therefore economically quasi-recurring while the strategy remains acquisition-intensive, even if management excludes it from adjusted earnings. **[J]** Acquired-intangible amortization was $309 million TTM; it is included in D&A and is not called a one-off here. **[D]**

## Balance sheet, debt and shares

### Debt and excess assets

At September 30, 2026, Shift4 reported $1,242 million cash, $650 million current debt and $4,833 million long-term debt on a carrying-value basis. Principal debt was $5,539 million. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Balance Sheet and Note 5. **[S]**

| Instrument | Principal [S] | Maturity | Rate/effective cost [S] |
|---|---:|---|---|
| 2027 convertible notes | 633 | August 1, 2027 | Effective interest approximately 0.90% |
| Term Loan B | 1,990 | July 3, 2032 | Floating; effective approximately 6.35% at quarter-end |
| 2032 senior notes | 1,650 | August 15, 2032 | 6.75% coupon; approximately 6.90% effective |
| 2033 euro senior notes | 1,266 | May 15, 2033 | 5.50% coupon; approximately 5.55% effective |
| **Total** | **5,539** |  |  |

Contractual principal maturities were $5 million in the remainder of 2026, $653 million in 2027, $20 million in each of 2028–2030, and $4,821 million thereafter. The $550 million revolving facility was undrawn. Shift4 was in compliance with its financial covenants. **[S]**

A $500 million minimum operating-cash requirement is my judgment, informed by cash of $455 million at December 2023, $1,212 million at December 2024, $964 million at December 2025, $473 million at March 2026, and the larger, seasonal TFS working-capital requirement. **[J]**

That produces:

- Cash: $1,242 million **[S]**
- Minimum operating cash: $(500) million **[J]**
- **Excess cash: $742 million [D]**
- Principal debt less excess cash: **$4,797 million [D]**

The result changes dollar-for-dollar with the minimum-cash judgment.

Settlement assets of $720 million are excluded from excess assets because they support $710 million of settlement liabilities with merchant-payment cycles measured in days. The company also had $8 million of nonmarketable investments without readily determinable fair value, which I exclude from readily realizable excess assets. The current filing does not quantify cash that is legally trapped or subject to foreign regulatory capital rules; the 2025 10-K disclosed $365 million held outside the United States, but “foreign” is not necessarily “trapped.” **[S/J]**

Other claims that must remain separate in a later valuation are:

- 10.253 million Series A preferred shares with approximately $1.0 billion liquidation preference and an estimated $61 million of cash dividends over the next twelve months.
- $227 million TRA liability.
- $5 million redeemable and approximately $122 million nonredeemable NCI.
- Acquisition contingent consideration; its fair value and maximum contractual payment are not equivalent.

### Diluted shares

The October 31, 2026 cover-page count was 74,943,944 Class A shares. September 30 unvested RSUs and performance awards totaled 2,897,424. Therefore, the best current, conservative diluted common count is:

`74.943944 + 2.897424 = 77.841368 million shares`. **[D/J]**

For comparison, the company’s September 30 “fully diluted common shares outstanding” presentation was 77.761480 million. [Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), “Reconciliation of Class A Common Shares & RSUs.” **[S]**

The preferred converts on May 1, 2028 at 0.9780–1.2224 common shares per preferred share, implying 10.028–12.534 million common shares. A later valuation must either treat the preferred as a claim or include its conversion dilution, not both. [Shift4 Series A preferred prospectus](https://www.sec.gov/Archives/edgar/data/1794669/000119312525111674/d914743d424b5.htm), “Description of Mandatory Convertible Preferred Stock.” **[S/D]**

## Company investigation

### Business model

Shift4 has one reportable segment but several distinct economic revenue streams:

1. **Payments and gateway services.** Shift4 receives percentage-of-volume, per-transaction, fixed and minimum fees. Its payment revenue is reported gross of interchange and card-network fees in many arrangements. Gateway, tokenization and data-security products can be priced per transaction or monthly. **[S]**

2. **POS, software and subscription services.** SkyTab and other systems combine hardware, order and inventory workflows, reporting, loyalty, online ordering and payment acceptance. Subscription revenue is generally per device or location. Hardware is often subsidized or leased, so merchant acquisition consumes equipment capex and capitalized contract-acquisition spending before later processing revenue arrives. **[S]**

3. **Tax-free shopping and currency services.** Global Blue refunds VAT to eligible travelers net of a commission, later collects VAT from merchants or tax authorities, and shares part of the commission with the merchant. Revenue is recognized net. Dynamic currency conversion and related payment services earn transaction commissions. **[S]**

4. **Post-purchase solutions.** Global Blue provides returns, digital receipts and post-purchase software, principally on subscription or transaction pricing. **[S]**

2025 revenue disaggregation was $3,471 million payments, $255 million TFS and $454 million subscription and other revenue. The TFS figure contains only post-acquisition activity. Global Blue contributed $338 million revenue and $45 million net income from July 3 through year-end, but the stated net income excludes some acquisition financing and professional costs. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Revenue and Business Combination notes. **[S]**

The few operating drivers that matter most to owner cash are payment volume; GRLNF per unit of volume and mix; merchant retention and new-location economics; software attachment; TFS traveler transactions and commission; network and sponsor-bank costs; support and sales expense; leased-equipment and software capex; capitalized CAC; TFS working capital; cash interest; and acquisition/integration spending. **[J based on filing mechanics]**

### Contract and renewal economics

Shift4 says typical merchant agreements are nonexclusive and average about three years. Most software-partner arrangements are also nonexclusive. Global Blue’s TFS merchant agreements are generally nonexclusive and average about three years. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Item 1, Customers, Distribution and Competition; [Global Blue 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm), Item 4.B and risk factors. **[S]**

SkyTab’s current standard service agreement is more restrictive:

- During use of Shift4-provided hardware, the merchant must use Shift4 for processing.
- The service agreement and merchant-processing agreement are co-terminous.
- After the trial, termination is principally available for an uncured Shift4 material breach and can trigger stated debit/termination charges.
- Shift4 can amend fees on notice, and the agreement permits annual increases subject to its formula.

[Shift4, SkyTab POS System Service Agreement](https://www.shift4.com/pdf/SkyTab-POS-System-Service-Agreement.pdf?refresh=20240830), §§2.1–2.4, 3.1–3.3 and 5.1. **[S]**

Authorized SkyTab partners are nonexclusive, but the program terms restrict moving enrolled merchants to another processor, require SkyTab to be the partner’s primary offered solution in the covered category, and leave ownership of merchant agreements with Shift4. [Shift4 Authorized SkyTab Partner Program Terms](https://www.shift4.com/pdf/Authorized-SkyTab-Partner-Program-Terms-and-Conditions.pdf?refresh=20240830), §§2, 5 and 11. **[S]**

### Customers and suppliers

No individual merchant represented more than 3% of revenue, and no VAR represented more than 2%, limiting direct customer concentration. Shift4 nevertheless serves several verticals exposed to discretionary spending, tourism, restaurant traffic, events and travel. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Item 1 and concentration disclosures. **[S]**

Supplier bargaining power is less favorable:

- Card networks and issuers determine substantial pass-through fees and can change their rules and prices.
- Shift4 depends on one sponsor bank for a significant portion of North American settlement services.
- It identifies one important processing vendor whose disruption can affect service; the 2021 TSYS outage demonstrates that this risk has occurred.
- Some hardware components come from a limited set of suppliers without firm long-term purchase commitments.

Shift4 warns it may not always be able to pass higher network and partner costs to merchants. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Item 1A, Network, Sponsor Bank, Vendor and Supply-Chain risks. **[S]**

Global Blue also depends on merchants, airports, acquirers, POS providers, customs authorities and governments. Its airport concessions account for more than 35% of refund-point volume and generally average about three years; merchants and concessions can exert pricing or revenue-share pressure. [Global Blue 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm), Item 4.B and risk factors. **[S]**

### Unit economics and capital intensity

Shift4 does not disclose merchant count consistently across the enlarged group, cohort retention, payment churn, same-store organic volume, CAC payback, customer lifetime value, contribution margin per merchant, or acquired-business ROIC. Therefore, a defensible core merchant LTV/CAC calculation cannot be produced. **[S limitation]**

Available indicators are:

- GRLNF per processed volume fell from 113.37 bps in 2021 to 82.12 bps in 2024, then rose to 94.78 bps in 2025; the acquisition and accounting-mix issues prevent treating this as a price series. **[D]**
- Capitalized CAC was $76 million TTM, residual-commission buyouts $11 million and capex $271 million. **[D]**
- Capex remained about 5.2%–5.6% of gross revenue throughout 2021–2025, while D&A rose from 7.6% to 10.3%, reflecting acquired intangibles and leased equipment. **[D]**
- Global Blue reported €384.5 million TFS revenue and approximately 41 million TFS transactions in FY2025, or **€9.38 revenue per TFS transaction**. Payments revenue of €93.2 million across approximately 43 million transactions was about **€2.17 per transaction**. These are revenue, not contribution-profit, measures. [Global Blue 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm), Item 4.B, revenue table and operating statistics. **[D]**
- Global Blue typically refunds the traveler first, collects the VAT after about 30 days and pays the merchant’s share after about 127 days. This makes rapid travel-volume growth a temporary cash use and creates seasonal liquidity needs. Same source, Liquidity and Net Working Capital, pp. 57–60. **[S]**
- At September 2026, goodwill plus intangible assets were $5,503 million, or **58.11% of $9,470 million total assets**. This heightens the importance of acquisition returns and impairment testing. **[D]**

### Industry structure and competitors

Shift4 competes across several overlapping markets:

- Large nonintegrated processors and acquirers: JPMorgan, Elavon, Worldpay, Fiserv and Global Payments.
- Integrated POS/payment platforms: Toast, Square, Shopify, Lightspeed and Adyen.
- Gateways and enterprise orchestration: Elavon and FreedomPay, among others.
- Tax-free shopping: Planet, Global Tax Free, local providers, merchant/government in-house systems and mobile entrants.

[2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Item 1, “Competition”; [Global Blue 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm), Item 4.B and risk factors. **[S]**

No common, current and independently audited U.S. acquiring market-share series exists in the filings. A Congressional Research Service compilation of 2022 Nilson transaction counts placed JPMorgan, Fiserv and Worldpay at the top, followed by Global Payments, Wells Fargo, Bank of America, Elavon and Paysafe; Shift4 did not appear in that top-eight table. Transaction-count definitions can overlap and are not comparable with Shift4’s reported payment volume. [Congressional Research Service, “Credit Card Swipe Fees and Routing Restrictions,” October 8, 2024](https://crsreports.congress.gov/product/pdf/R/R48216), pp. 1–5 and Figure 2. **[S/J]**

Current primary-filing scale comparisons illustrate competitive intensity, not equivalent margins:

| Company/scope | 2025 operating evidence [S] |
|---|---|
| Shift4 | $209 billion payment volume; $1.981 billion GRLNF; $351 million consolidated operating income |
| Toast | 164,000 locations; $195.1 billion GPV; $1.818 billion subscription/fintech gross profit; $292 million operating income |
| Block/Square | $259.6 billion Square GPV |
| Fiserv Merchant | $10.140 billion revenue; $3.502 billion operating income; 34.5% margin |
| Global Payments Merchant Solutions | $7.706 billion revenue; $2.735 billion operating income |

Sources: [Toast 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1650164/000165016426000057/tost-20251231.htm), Key Business Metrics and statements; [Block 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1512673/000162828026012254/xyz-20251231.htm), Key Operating Metrics; [Fiserv 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), segment table; [Global Payments 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1123360/000112336026000008/gpn-20251231.htm), Merchant Solutions table.

Global Blue estimates that it has approximately 70% of tax-free-shopping sales-in-store and more than three times the share of its next-largest rival. This is a company estimate, but the installed network provides supporting evidence: more than 300,000 TFS merchant stores, roughly 41 million FY2025 TFS transactions, and integrations with acquirers, POS systems and customs authorities. [Global Blue 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm), Item 4.B; [Shift4 tender-offer document](https://www.sec.gov/Archives/edgar/data/1799983/000119312525059711/d916665dex99a1a.htm), p. 32. **[S]**

### Management and capital allocation

Taylor Lauber is CEO and Chairman; he became CEO in June 2025 and Chairman in December 2025. Christopher Cruz has been CFO since September 2025 after serving as a Searchlight Capital partner and Shift4 director. Jared Isaacman resigned from management and the board in 2025. [2026 proxy](https://www.sec.gov/Archives/edgar/data/1794669/000119312526197191/d34878ddef14a.htm), pp. 12–18 and Executive Officers. **[S]**

Compensation relies heavily on equity and annual metrics tied to volume, GRLNF and adjusted EBITDA. The program has no explicit ROIC or acquisition-return metric, and much of the equity is service-based. This can favor scale and adjusted earnings without directly penalizing acquisition capital consumed. **[S/J]**

Capital use has been aggressive:

- Cash acquisitions were $170 million in 2023, $555 million in 2024 and $2,745 million in 2025.
- Global Blue’s net purchase consideration was approximately $2.612 billion; acquired identifiable intangible assets included approximately $1.816 billion of merchant relationships and $265 million of technology.
- Smartpay cost approximately $186 million in November 2025.
- Bambora North America cost approximately $91 million in March 2026 and added about 140,000 merchants.
- The pending Paramount Commerce agreement calls for about $143 million initially plus up to $174 million contingent consideration, for $317 million maximum. As of the latest SEC filing it had not closed and remained subject to approvals.
- Shift4 repurchased $453 million of common stock in 2025 at an average $73.23 and $511 million in the first nine months of 2026 at $49.52.
- The Board authorized a further $1 billion common/preferred repurchase program effective after the remaining $175 million of the prior program is used or January 1, 2027.
- Debt and preferred issuance financed a substantial part of this activity.

Sources: [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Cash Flows, Note 2 and repurchase disclosure; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Notes 2, 5, 6 and 20. **[S]**

Operating margins improved through 2025, but Shift4 does not disclose acquisition-level invested capital, organic profit, or realized acquisition returns. Consequently, the economic result of this capital-allocation record cannot yet be established. **[J based on missing disclosure]**

### Governance, ownership and reporting

The February 7, 2026 simplification collapsed the Up-C structure and eliminated the Class B and Class C common shares. Rook/Isaacman exchanged 20.924 million LLC/Class B/Class C interests into Class A. Shift4 paid the founder approximately $192 million in cash, preferred stock and award-related consideration in exchange for, among other things, waiving rights to an estimated $440 million of future TRA payments. [Shift4 February 10, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1794669/000119312526043740/d39143d8k.htm), Item 1.01 and Transaction Agreement; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Note 1. **[S]**

At the April 13 proxy record date:

| Holder | Beneficial ownership [S] |
|---|---:|
| Jared Isaacman/Rook | 22.736 million; 28.66% |
| BlackRock | 8.79% |
| Durable Capital | 8.33% |
| Darlington Partners | 7.02% |
| Wasatch Advisors | 5.30% |

Isaacman had pledged 15 million shares under a margin-loan arrangement. Subsequent repurchases reduce the denominator, but no later comprehensive beneficial-ownership table was filed, so the current percentage cannot be established. [2026 proxy](https://www.sec.gov/Archives/edgar/data/1794669/000119312526197191/d34878ddef14a.htm), “Security Ownership,” notes 5–9. **[S]**

Shift4 ceased to qualify as a controlled company in December 2025 but can use NYSE transition periods through December 2026. Related-party transactions include founder-affiliated aircraft services of about $1 million in 2025 and an expected approximately $2 million annual arrangement beginning in 2026 with a company 50%-owned by the founder. Same proxy, Corporate Governance and Related-Person Transactions. **[S]**

In January 2025, the SEC found that Shift4 had failed to disclose certain related-person compensation and residual arrangements in FY2020–2022 reports and proxies. Without admitting or denying the findings, Shift4 agreed to cease-and-desist relief and a $750,000 penalty; the SEC credited remedial policies and cooperation. [SEC, “In the Matter of Shift4 Payments, Inc.,” Release 34-102146](https://www.sec.gov/files/litigation/admin/2025/34-102146.pdf), pp. 2–4. **[S]**

PwC issued an unqualified 2025 financial-statement and ICFR opinion. Its internal-control audit excluded recently acquired Global Blue and Smartpay operations from scope, as permitted for recent acquisitions. That exclusion matters because the acquired assets represented a large part of the enlarged balance sheet. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Item 8, Auditor’s Reports and Item 9A. **[S/J]**

### Litigation and regulation

As of September 30, 2026, Shift4 said no pending or threatened proceeding was expected to have a material effect and recorded no legal-contingency reserve. This does not eliminate unasserted claims or regulatory exposure. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Note 19. **[S]**

Material regulatory exposures include:

- Card-network rules, PCI standards, money-transmission/payment-services requirements and sponsor-bank oversight.
- Regulation II’s current U.S. debit-interchange cap of $0.21 plus five basis points, plus a possible $0.01 fraud-prevention adjustment. The Federal Reserve’s 2023 lower-cap proposal had not replaced the current standard as of the valuation date. [Federal Reserve, “Regulation II—2023 Interchange Fee Revenue, Covered Issuer Costs, and Covered Issuer and Merchant Fraud Losses”](https://www.federalreserve.gov/paymentsystems/files/debitfees_costs_2023.pdf), Executive Summary and note 32. **[S]**
- Global Blue/Shift4 regulated entities include a Malta financial institution, a UK authorized payment institution and an Italian payment institution. Licenses can be conditioned, restricted or withdrawn. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Item 1, Regulation. **[S]**
- GDPR and UK GDPR penalties can reach the higher of specified euro/sterling amounts or 4% of worldwide revenue, while DORA increases operational-resilience obligations. Same source, Data Protection and European Regulation. **[S]**
- Tax-free-shopping programs exist by government choice. The UK abolished its retail export scheme in 2021, demonstrating demand can disappear through rule change. Japan changed to a refund method effective November 1, 2026: tourists pay tax-inclusive prices and receive the refund after customs confirmation, normally within 90 days. [Japan National Tax Agency, “Revision of the Tax-Free Shopping System”](https://www.nta.go.jp/publication/pamph/shohi/menzei/202506/pdf/0025006-106.pdf), pp. 1–4. **[S]**

### Outside views and contrary leads

Outside sources are useful only as leads:

- Current Capterra and Software Advice reviews describe both straightforward setup/integration and complaints about pricing changes, contract understanding, cancellation billing and support. [Capterra, “Shift4 Software Reviews 2026”](https://www.capterra.com/p/70936/Shift4/) and [Software Advice, “Shift4 Reviews”](https://www.softwareadvice.com/online-payment/dollars-on-the-net-profile/reviews/). These are small, self-selected samples.
- 2026 Reddit merchant posts allege annual charges of roughly $325 to $2,000 and high cancellation amounts. Examples include [r/restaurateur](https://www.reddit.com/r/restaurateur/comments/1vekuz0/omg_fuck_you_shift4_check_you_bill/) and [r/BarOwners](https://www.reddit.com/r/BarOwners/comments/1us6n83/new_shift4_annual_fee_consolidation/). Individual amounts and account circumstances cannot be verified.
- Glassdoor showed 3.2/5 from 442 reviews and contained mixed comments about expansion, systems and layoffs. [Glassdoor, Shift4 reviews](https://www.glassdoor.ca/Reviews/Shift4-Reviews-E2013706.htm). Employee reviews are self-selected and do not establish operating facts.

The underlying contract does verify the mechanism behind some complaints—processing exclusivity while using SkyTab hardware, termination charges, fee amendments and annual increases—but not the amount or prevalence of any particular merchant charge. Thus the reviews are evidence for an open retention/pricing question, not proof of company-wide churn. **[J]**

## Required closing tables

### Baseline

Source for all filing figures: [Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Statements of Operations and Cash Flows; [Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Condensed Statements of Operations and Cash Flows. TTM is independently rechecked as `(FY − prior YTD) + current YTD`.

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Gross revenue [D] | 4,180 | 3,735 | 2,991 | **4,924** |
| Net income, consolidated [D] | 147 | 76 | 94 | **129** |
| Net income attributable to Shift4 [D] | 119 | 75 | 79 | **115** |
| Net income attributable to common [D] | 79 | 28 | 54 | **53** |
| Depreciation and amortization [D] | 432 | 403 | 298 | **537** |
| Capital expenditures [D] | 234 | 203 | 166 | **271** |
| Operating working-capital investment [D/J definition] | 6 | 40 | 18 | **28** |
| Equity-based compensation—expense, no add-back [D] | 82 | 66 | 57 | **91** |
| Capitalized customer-acquisition costs [D] | 61 | 56 | 41 | **76** |
| Residual-commission buyouts [D] | 27 | 4 | 20 | **11** |
| Sponsor-bank deposits, net [D] | 16 | 13 | 27 | **2** |
| Net borrowing [D] | 1,689 | 983 | 1,863 | **809** |
| Preferred/redeemable-NCI dividends [D] | 40 | 47 | 25 | **62** |

### Segments

Shift4 has one reportable segment. The CODM is the CEO, and the segment profit measure is consolidated net income; operating income below is the requested closest GAAP operating measure. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Note 20, Segment Information.

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Consolidated company—only reportable segment [S] | 4,180 | 3,331 | 351 | 247 |
| Unallocated costs | None separately reported | None separately reported | None separately reported | None separately reported |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| SkyTab processing/equipment contract lock-in | Whole company | Switching costs and lock-in | Retained/captive processing demand during the equipment and service term | Installed Shift4 hardware plus contractual processing exclusivity, co-terminous agreements and termination charges, evidenced in current contract §§2–5 | Trial cancellation, contract expiry/termination, legal challenge, merchant paying switching cost, or Shift4 breach | **Time-boxed** |
| Installed POS/workflow integration | Whole company | Switching costs and lock-in | Prospective retention and software/payment attachment from avoiding migration, retraining and data/workflow disruption | Installed devices, menus, reporting, loyalty, online-ordering and hundreds of software integrations already in merchant workflows | Standardized interoperability, easy data portability, rival-funded migration, poor service or technology change; benefit is not quantified by churn data | **Outcome-dependent** |
| Global Blue regulated access | Whole company | Regulatory and reimbursement standing | Ability to provide tax-refund/payment services in regulated jurisdictions and remain connected to government refund schemes | Existing payment-institution licenses and government/customs relationships across multiple countries | License revocation, rule change, price control, scheme abolition or government/merchant insourcing | **Structural** |
| Global Blue TFS distribution and ecosystem | Whole company | Distribution and ecosystem control | Retained access to merchant/refund volume and lower integration burden; cross-selling access | Installed network of 300,000+ TFS stores, acquirer/POS/customs integrations and refund infrastructure built over decades; current approximately 70% company-estimated share supports demonstrated use | Merchant or government insourcing, loss of customs/airport integrations, mobile substitution, partner repricing or rival replication | **Structural** |
| Global Blue aggregated international-shopper data | Whole company | Proprietary data and evidence base | Prospective improvement in fraud control, merchant analytics and targeted marketing | Proprietary transaction, refund and customs-linked data accumulated across the installed TFS network | Data-portability/privacy restrictions, government control of data, rival aggregation or failure to demonstrate merchant benefit | **Outcome-dependent** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Payment volume, growth, margins and installed locations | Result mistaken for cause | Baseline operating evidence and later outcome assumptions |
| Global Blue’s approximately 70% share | Result mistaken for cause; the ecosystem and regulatory integrations, not share itself, are the barrier | Evidence supporting the TFS distribution moat and erosion analysis |
| A payments “network effect” | No evidence that each additional merchant or shopper necessarily makes Shift4 more valuable to all other users; card standards are open to competitors | Nowhere unless a measurable reinforcing loop is demonstrated |
| Broad software-partner network | Most arrangements are nonexclusive; partner access can be obtained by rivals | Distribution probability and customer-acquisition economics |
| Certain exclusive software integrations | Scope, term and economic contribution are undisclosed | Outcome probability until materiality and duration are shown |
| Product speed, security, reliability, unified commerce and end-to-end design | Product merit that competitors can imitate absent a separate barrier | Customer win/retention assumptions |
| Brand and trust | No measured pricing premium or preference; outside reviews are mixed | Retention and execution risk |
| Patents, trademarks and trade secrets | Filing does not establish issued claims, expiry, enforceable scope or a demonstrated economic benefit rivals cannot design around | Nowhere until specific protected economics are identified |
| Global/international market opportunity | Market opportunity attracts competitors | Outcome size, not terminal return |
| Acquisitions and pending Paramount deal | Contingent or unproven | Capital allocation, integration risk and outcome probabilities |
| Management, culture, R&D and engineering expertise | Capability claim without a measured result rivals have failed to match | Execution probability |
| Scale and processing volume | Result mistaken for cause; no evidence of a unit-cost advantage competitors at larger scale cannot match | Cost assumptions only |
| Recurring revenue and customer diversification | Cushion/diversification; neither prevents switching or price competition | Risk and cash-flow stability |
| Cash, revolver and access to debt | Cushion or support rivals can obtain; current borrowing is costly and encumbered by claims | Funding and solvency risk |
| Free/subsidized hardware | Support rivals can offer and a source of capex/CAC | Unit economics and retention assumptions |
| First-mover history in TFS | Head start unless protected by the identified regulatory and installed-integration barriers | Evidence only for the TFS ecosystem moat |
| Network/card relationships and sponsor bank | Support rivals can obtain; also creates supplier dependence | Supplier and operational risk |
| Acquisition-driven revenue synergies | Contingent/unproven management claim | Later outcome probabilities, not baseline economics |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is core organic volume, GRLNF and gross-profit growth after removing Global Blue, Smartpay, Bambora and FX? | Reported growth mixes acquisitions and unlike revenue-recognition models. [2025 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Revenue and Acquisition notes; [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), MD&A | Acquired-versus-organic revenue, volume, gross profit and FX bridge by product |
| Do SkyTab’s switching costs produce attractive retention rather than merely contractual friction? | Contract proves exclusivity and termination mechanisms; reviews raise unverified fee/cancellation complaints; no churn disclosure | Cohort gross/net retention, cancellations by reason, renewal pricing and post-contract retention |
| What are merchant CAC, payback and lifetime contribution? | TTM capitalized CAC was $76 million, residual buyouts $11 million and capex $271 million, but merchant additions and contribution margins are undisclosed | Merchant cohorts by channel, hardware/CAC outlay, gross profit, churn and payback |
| What return is Global Blue earning on the approximately $2.6 billion purchase price? | Six-month contribution was $338 million revenue and $45 million net income, but financing/integration costs are excluded; goodwill/intangibles now dominate assets | Standalone Global Blue EBITDA, owner cash flow, integration costs, invested capital and realized cross-sell contribution |
| Will the TFS ecosystem remain valuable under changing refund rules? | UK abolished its scheme; Japan changed to a post-customs refund method November 1, 2026; merchant and government contracts are nonexclusive | Transaction, conversion, refund cost and market-share data after the Japanese change, plus government-policy updates |
| Are acquisitions a discretionary use of surplus cash or necessary reinvestment? | Acquisition/integration expense recurs annually, cash acquisitions accelerated, and company does not disclose acquisition ROIC | Organic plan without acquisitions and post-close cash-return scorecards for each material deal |
| Can the capital structure be reduced without weakening operating liquidity? | $5.539 billion principal debt, approximately $1 billion preferred claim, $227 million TRA and seasonal TFS working capital coexist with continuing repurchases | Debt/preferred repayment plan, minimum regulated cash by jurisdiction and stress liquidity under peak TFS volumes |
| How much cash is genuinely excess and freely upstreamable? | $1.242 billion consolidated cash; $365 million was outside the U.S. at year-end 2025; current trapped/regulatory amount is undisclosed | Legal-entity cash, regulatory-capital, tax and upstreaming schedule |
| How resilient are sponsor-bank, processor and hardware dependencies? | One significant sponsor-bank relationship, an important processing vendor and limited hardware suppliers; the 2021 outage caused $26.3 million of costs | Failover architecture, secondary-provider capacity, recovery-time tests and supplier concentration data |
| Does management’s compensation framework produce adequate acquisition discipline? | Incentives emphasize volume, GRLNF, adjusted EBITDA and service-based equity rather than ROIC; acquisition returns are not disclosed | Board-approved ROIC hurdles, post-acquisition scorecards and compensation tied to owner cash after all reinvestment |
| Will Paramount close, and at what final economic cost? | Latest filing still calls it pending: $143 million initial and up to $174 million contingent consideration | Closing filing, purchase-price allocation, earnout thresholds and standalone cash-flow disclosure |
| What explains the $9 million versus $11 million 2025 impairment discrepancy? | Audited statements/reconciliation say $9 million; proxy footnote says $11 million | Company correction or reconciliation identifying the missing $2 million |