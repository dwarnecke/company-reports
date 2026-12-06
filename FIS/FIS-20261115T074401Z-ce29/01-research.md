# FIS research

## Research conclusion

Fidelity National Information Services, Inc. (“FIS”) operates two mission-critical financial-technology businesses with genuine switching barriers: bank core/issuer processing and capital-markets workflow systems. Its domestic payment networks and proprietary risk databases add narrower network and data advantages. Those benefits are real, but they coexist with material contrary evidence:

- Banking Solutions’ 2026 impairment test used reduced projections and showed estimated fair value only about 7% above carrying value.
- Core-provider customers report high migration costs but also weak satisfaction, opaque pricing and growing interest in cloud/API alternatives.
- The trailing financial base is heavily distorted by the Worldpay sale, the $13.473 billion Issuer Solutions acquisition, related borrowing, integration costs and purchase-accounting amortization.
- FIS’s earlier $48.245 billion Worldpay acquisition was followed by very large impairments and an eventual exit, making acquisition discipline and realized returns central open questions.
- Acquired Issuer Solutions contributed a disclosed 5.73% pre-tax margin through September 2026, which cannot yet be reconciled to Banking Solutions’ 43%–44% adjusted EBITDA margin without standalone amortization, allocation and synergy data.

The strongest evidenced moat is retained demand created by the cost and operational risk of replacing embedded systems. Recurring revenue, market share, margins, product breadth and the installed base are results or cushions—not independent barriers.

All amounts are USD millions unless stated otherwise. `[S]` means sourced fact, `[D]` means derived from sourced figures, and `[J]` means judgment. All linked sources were retrieved on **2026-11-15 at 02:01 CT**.

The reproducible decimal calculations are in [01-research-calculations.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261115T074401Z-ce29/workings/01-research-calculations.ps1).

## Evidence reviewed

The financial history was reconstructed from FIS’s five most recent annual filings and latest interim filing:

- [FIS 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), filed February 24, 2026: Business, pp. 2–12; Risks, pp. 13–31; MD&A, pp. 42–59; financial statements, pp. 60–66; Notes 2, 6, 11, 13, 15, 20 and 22.
- [FIS 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689325000014/fis-20241231.htm), financial statements, cash-flow statement, discontinued operations, goodwill and non-GAAP reconciliation.
- [FIS 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689324000015/fis-20231231.htm), financial statements, cash-flow statement, Worldpay held-for-sale accounting and non-GAAP reconciliation.
- [FIS 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689323000028/fis-20221231.htm), financial statements, goodwill impairment and non-GAAP reconciliation.
- [FIS 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689322000038/fis-20211231.htm), financial statements, acquisition history and non-GAAP reconciliation.
- [FIS Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), cover; pp. 2–7 financial statements; Notes 2, 5, 8, 11, 12 and 15; MD&A and controls.
- [FIS 2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000026/fis-20260428.htm), corporate governance, ownership, executive compensation and related-party sections.
- [FIS Q3 2026 earnings release](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), “2026 Outlook” and segment tables.

Later filings revise historical continuing operations for the Worldpay disposition. The history below uses the latest comparable continuing-operation figures where available; older one-off disclosures are retained to show the capital-allocation record.

## Valuation date and security

The shell’s `Get-Date` returned **November 15, 2026**; this is the valuation date.

The security is **Fidelity National Information Services, Inc. common stock, $0.01 par value, listed on the New York Stock Exchange under ticker FIS**. FIS is a Georgia corporation. The cover page reports one publicly traded common class and 515,470,244 shares outstanding on November 2, 2026. [S: FIS September 2026 Form 10-Q, cover.]

A date-aligned diluted count is **516.470244 million shares** `[D]`: 515.470244 million cover-page shares plus the latest quarter’s approximately 1 million difference between basic and diluted weighted-average shares. This is an estimate, not an exact point-in-time treasury-stock calculation; award dilution changes with vesting, forfeitures and the share price. The quarter’s reported diluted weighted average was approximately 517 million. [S: FIS September 2026 Form 10-Q, cover and consolidated earnings statement, p. 3.]

## Baseline financial inputs

### Trailing twelve months

TTM is calculated as FY2025 plus the nine months ended September 2026 less the nine months ended September 2025. Revenue, earnings and D&A come from the earnings and cash-flow statements. Capex includes cash and financed hardware/software additions. [S: FIS 2025 Form 10-K, consolidated statements and Note 22; FIS September 2026 Form 10-Q, pp. 3, 7 and segment-capex tables.]

Working-capital investment excludes settlement receivables/payables because they are client-money timing balances and excludes deferred contract costs, which are shown separately as other identified reinvestment. Positive amounts represent a cash use:

- FY2025: `246 - 44 + 135 - 64 - 218 = 55`.
- YTD 2026: `76 - 39 + 169 + 88 + 238 = 532`.
- YTD 2025: `-59 - 50 + 1 + 37 + 101 = 30`.
- TTM: `55 + 532 - 30 = 557`. `[D]`

Deferred contract-cost investment was `469 + 292 - 304 = 457` TTM. `[D]` [S inputs: FIS 2025 Form 10-K and September 2026 Form 10-Q, cash-flow statements, “Changes in operating assets and liabilities” and “Additions to deferred contract costs.”]

The mechanical reported owner-cash bridge is:

`3,464 net income + 2,437 D&A - 1,454 capex - 557 working-capital investment - 457 deferred-contract-cost investment + 7,753 net borrowing = 11,186`. `[D]`

Before net borrowing, the same bridge is **$3,433 million**. Neither amount is normalized: net income includes the Worldpay transaction gain, while net borrowing primarily funded Issuer Solutions. Acquisition, transformation and impairment charges also remain inside reported earnings. SBC is already expensed in net income and is not added back.

### Five-year operating history

| Fiscal year | Revenue [S] | Operating margin [D] | Net margin attributable to FIS [D] | D&A / revenue [D] | Capex / revenue [D] | Working-capital investment / revenue [D] | Deferred-contract investment / revenue [D] | SBC / revenue [D] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 9,339 | 11.14% | 3.43% | 20.03% | 10.20% | Not separately comparable | Not separately comparable | 3.03% |
| 2022 | 9,720 | 12.10% | 5.93% | 19.32% | 10.90% | 3.23% | 4.27% | 1.94% |
| 2023 | 9,831 | 14.72% | 5.11% | 17.74% | 8.47% | (3.11)% | 4.25% | 1.22% |
| 2024 | 10,127 | 16.88% | 7.77% | 17.15% | 9.91% | 2.76% | 5.03% | 1.84% |
| 2025 | 10,677 | 16.31% | 3.58% | 17.64% | 11.00% | 0.52% | 4.39% | 1.70% |
| TTM Sep. 2026 | 12,938 | 16.38% | 26.77% | 18.84% | 11.24% | 4.31% | 3.53% | 1.48% |

Sources: the five FIS Forms 10-K listed above, consolidated statements and cash-flow statements; September 2026 Form 10-Q, pp. 3 and 7. The TTM net margin is transaction-distorted, not a run-rate margin. FY2021 comparable working-capital and deferred-contract cash-flow detail cannot be isolated reliably after the later Worldpay discontinued-operation recast.

### Current guidance—not a forecast assumption

FIS’s November 4 guidance for FY2026 is `[S]`:

- Revenue: **$13.445–$13.505 billion**.
- Adjusted EBITDA: **$5.565–$5.605 billion**.
- Adjusted EPS: **$5.82–$5.89**.
- Adjusted free cash flow excluding disposition-related cash taxes: **$2.15–$2.25 billion**.
- Pro-forma revenue growth: **3.1%–3.6%**; pro-forma adjusted EBITDA growth: **2.9%–3.6%**.

Source: [FIS, “FIS Reports Third Quarter 2026 Results,” November 4, 2026](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), “2026 Outlook.” These are management’s non-GAAP measures; the forward measures are not fully reconcilable without unavailable future items. They are reported here as current guidance, not adopted as later-stage assumptions.

## One-offs and normalization evidence

The table records material company-identified items. Repetition of “one-time” acquisition and transformation costs across years means they should not automatically be removed from normalized earnings. Purchase-accounting amortization is separately identified but is an ongoing accounting expense, not classified here as non-recurring. Any SBC embedded in management adjustments remains an owner expense.

| Period | Item and financial-statement line | Amount [S] | Interpretation |
|---|---|---:|---|
| 2021 | Acquisition, integration and other costs; operating expense reconciliation | 511 expense | Program-specific, but part of a recurring acquisition pattern |
| 2021 | Asset impairments; operating expenses | 194 expense | Non-cash impairment |
| 2021 | Indirect Worldpay integration/support costs | 153 expense | Worldpay-related |
| 2021 | Loss on debt extinguishment; other expense | 528 expense | Financing event |
| 2021 | Gains on equity securities and Cardinal sale; other income | 218 and 225 income | Non-operating gains |
| 2022 | Acquisition, integration and other costs | 581 expense | Program-specific |
| 2022 | Asset impairments | 103 expense | Non-cash impairment |
| 2022 | Indirect Worldpay support costs | 180 expense | Worldpay-related |
| 2022 | Gain on sales/investments | 49 income | Non-operating |
| 2022 | Worldpay/Merchant goodwill impairment, later discontinued operations | 17,606 expense | Central capital-allocation loss |
| 2023 | Acquisition, integration and other costs | 482 expense | Program-specific |
| 2023 | Asset impairments | 113 expense | Non-cash impairment |
| 2023 | Indirect Worldpay support costs | 167 expense | Worldpay-related |
| 2023 | Loss on sale/investments | 97 expense | Non-operating |
| 2023 | Worldpay impairment and held-for-sale loss, discontinued operations | 6,844 and 1,909 expense | Disposal-related |
| 2024 | Acquisition, integration and other costs | 624 expense | Includes separation/transformation activity |
| 2024 | Asset impairments | 52 expense | Non-cash impairment |
| 2024 | Indirect Worldpay support | 14 expense | Separation-related |
| 2024 | Debt-extinguishment loss | 174 expense | Financing event |
| 2024 | Loss on sales/investments | 62 expense | Non-operating |
| 2024 | Worldpay sale loss and related tax benefit, discontinued operations | 578 expense; 1,100 benefit | Disposal accounting |
| 2025 | Acquisition, integration and other costs | 689 expense | Includes acquisition, transformation, severance, separation and incremental compensation |
| 2025 | Asset impairments | 18 expense | Non-cash |
| 2025 | Loss on sales/investments | 119 expense | Includes a $108 million contingent-consideration write-off |
| 2025 | Equity-method loss | 526 expense | Principally Worldpay investment |
| 2025 | Purchase-accounting amortization | 668 expense | Identified, but not treated as a one-off |
| TTM Sep. 2026 | Asset impairments: `18 + 104 - 4` | 118 expense [D] | 2026 includes $72 million of software rationalization and a $16 million Corporate goodwill charge |
| TTM Sep. 2026 | Acquisition, integration and other: `689 + 532 - 503` | 718 expense [D] | YTD 2026 includes $180 million M&A, $342 million transformation and $154 million severance |
| TTM Sep. 2026 | Loss/(gain) on sales and investments: `119 - 2 - 97` | 20 expense [D] | Transaction-related |
| TTM Sep. 2026 | Equity-method income: `-526 + 2,214 - (-692)` | 2,380 income [D] | Dominated by the Worldpay-sale gain |
| TTM Sep. 2026 | Purchase-accounting amortization: `668 + 931 - 517` | 1,082 expense [D] | Ongoing accounting charge, not labeled non-recurring |

Sources: FIS 2021–2025 Forms 10-K, MD&A non-GAAP reconciliation and impairment/discontinued-operation notes; FIS September 2026 Form 10-Q, pp. 7, 10–17 and MD&A “Non-GAAP Measures.”

## Balance sheet, debt and excess assets

At September 30, 2026, FIS reported `[S]`:

- Cash and cash equivalents: **$740 million**.
- Restricted cash: **$25 million**, excluded from excess assets.
- Short-term borrowings/commercial paper: **$3.904 billion**.
- Current portion of long-term debt: **$1.732 billion**.
- Long-term debt: **$15.133 billion**.
- Total debt: **$20.769 billion**.
- Strategic equity securities: **$196 million**; these are not treated as cash or separately valued because liquidity, taxes and realizable value are not established.
- Foreign-held cash: **$392 million**; the filing does not identify a material legal repatriation restriction, but operating and tax needs remain.

Source: [FIS September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), balance sheet p. 2; Notes 8 and 11; liquidity section.

I use **$500 million as minimum operating cash** `[J]`, based on year-end cash of approximately $440 million in 2023, $834 million in 2024, $599 million in 2025, $740 million at September 2026, the company’s $12.9 billion TTM revenue scale, and recurring settlement/deposit-in-transit needs. Thus excess unrestricted cash is **$240 million** `[D]`. This is a valuation-stage input to revisit, not a company-stated requirement.

The October 2026 sale of a non-core prepaid business for gross proceeds above $100 million is excluded from excess cash because it occurred after the balance-sheet date and net proceeds, taxes and retained obligations are not yet quantified. [S: FIS September 2026 Form 10-Q, subsequent-events section.]

### Debt maturities

| Contractual principal maturity | Amount [S] |
|---|---:|
| Remainder of 2026 | 38 |
| 2027 | 1,710 |
| 2028 | 4,301 |
| 2029 | 3,457 |
| 2030 | 1,729 |
| Thereafter | 5,904 |
| Total long-term contractual principal | 17,139 |
| Short-term borrowings outside schedule | 3,904 |

The reported effective debt cost, including net-investment hedges, was approximately 3.9%; 78% of debt was fixed-rate and 22% variable-rate, with weighted-average maturity of 3.7 years. A 100-basis-point rate increase would raise annual interest by approximately $46 million. [S: FIS September 2026 Form 10-Q, Note 11 and market-risk section.]

Debt increased from **$12.982 billion at December 2025 to $20.769 billion at September 2026** `[D]`, principally reflecting acquisition financing. TTM net borrowing was **$7.753 billion** `[D]`.

## Company investigation

### Business model

**Banking Solutions.** FIS supplies core account processing, deposit and lending systems, card and issuer processing, EFT/debit/ATM networks, digital banking, fraud/risk tools, wealth systems and output services. Customers include global, regional and community banks, credit unions, government and corporate users. Revenue is earned through:

- Processing fees linked to transactions, cards, accounts, users or activity.
- Fixed recurring platform, hosting and maintenance charges.
- Software licenses, generally recognized when control transfers.
- Implementation, consulting and professional services.
- Hardware and other non-recurring delivery.

**Capital Market Solutions.** This segment supplies trading, lending, financing, treasury, risk, data, recordkeeping and front-, middle- and back-office systems. Delivery ranges from licensed customer-hosted software and maintenance to cloud/managed services and full process outsourcing. Revenue similarly combines usage or resource-based processing, fixed maintenance/hosting, licenses and professional services.

Source: [FIS 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Business, pp. 2–6; Note 6, “Revenue,” including disaggregation and performance obligations.

The few operating drivers of owner cash are client retention and implementation success; account, payment, trade and user volumes; contractual pricing and renewal concessions; license/project timing; platform and data-center efficiency; capitalized software and contract implementation costs; acquisition/integration spending; and interest/debt reduction.

In FY2025, **$8.543 billion, or 80.01%, of revenue was recurring** `[D]`, comprising $7.136 billion transaction processing, $998 million maintenance and $409 million other recurring revenue. Remaining performance obligations were **$23.5 billion**, about **2.20 times FY2025 revenue** `[D]`; 34% was expected in the next 12 months, 25% in months 13–24 and the remainder thereafter. RPO excludes unconstrained renewals and therefore is not total lifetime contracted demand. [S: FIS 2025 Form 10-K, Note 6, revenue-disaggregation and RPO tables.]

### Industry structure and competitors

Bank core processing is concentrated, but FIS is not the volume-share leader. A Federal Reserve Bank of Kansas City review found that Fiserv, Jack Henry and FIS collectively served more than 70% of surveyed banks in 2022. Estimated bank shares were Fiserv 42%, Jack Henry 21% and FIS 9%; credit-union shares were 31%, 12% and 3%. The institution-count data understate FIS’s economic presence because FIS skews toward larger banks; older large-bank data cited by the Fed placed it as the leader among banks above $10 billion of assets. [S: Federal Reserve Bank of Kansas City, “Market Structure of Core Banking Services Providers,” March 27, 2024, sections “Market concentration” and “Competition and switching costs.”](https://www.kansascityfed.org/research/payments-system-research-briefings/market-structure-of-core-banking-services-providers/)

Principal bank-technology rivals include Fiserv and Jack Henry, internal bank systems and alternative cores from firms such as Finastra, Oracle and other cloud/API providers. Capital-markets competition is more fragmented and product-specific, including internal development, Broadridge and specialist trading, treasury, lending, data and outsourcing vendors. FIS does not disclose defensible product-level Capital Markets shares, and no primary industry source reviewed supplied a like-for-like aggregate share.

Selected latest GAAP economics show the competitive set’s profitability but are not directly comparable because product mixes and fiscal year ends differ:

| Company | Relevant filing period | Revenue [S] | Operating income [S] | GAAP operating margin [D] | Qualification |
|---|---|---:|---:|---:|---|
| FIS | FY2025 | 10,677 | 1,741 | 16.31% | Banking and Capital Markets; pre-Issuer acquisition |
| Fiserv | FY2025 | 21,193 | 5,818 | 27.45% | Includes Merchant Solutions and product revenue |
| Jack Henry | FY ended Jun. 2026 | 2,544.339 | 635.033 | 24.96% | Primarily community/regional banks and credit unions |
| Broadridge | FY ended Jun. 2026 | 7,476.8 | 1,300.6 | 17.40% | Investor communications plus global technology |

Sources: [Fiserv 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), consolidated earnings and segment tables; [Jack Henry FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm), Business and consolidated earnings; [Broadridge FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1383312/000162828026052243/br-20260630.htm), consolidated earnings and segment revenue tables.

Entry is inhibited by the risk and cost of replacing mission-critical systems, customer reference requirements, regulation, data conversion and the integrations surrounding a core. Substitution threats include internal development, modular API products, cloud-native cores, real-time payment rails and customers moving specific functions away from an integrated suite. The Federal Reserve study notes both long customer tenure and dissatisfaction, so concentration should not be mistaken for unquestioned product superiority.

### Customers, contracts and bargaining power

No individual customer represented 10% or more of consolidated revenue in 2023–2025. `[S]` This reduces single-customer concentration but does not remove bargaining power: large financial institutions can demand renewal concessions, consolidate suppliers, insource functions or accept migration cost to replace FIS. [S: FIS 2025 Form 10-K, customer concentration and risk-factor sections.]

The Federal Reserve study found that 61% of surveyed Big Three customers had stayed with their provider for more than ten years, and 61% were somewhat or extremely likely to renew. Yet 46% of Big Three customers reported dissatisfaction versus 27% for smaller providers. Reported pain points included service, integrations, data access, implementation charges, upgrade/deconversion fees and opaque bundling. [S: Federal Reserve Bank of Kansas City study, “Customer satisfaction” and “Switching costs.”] This is direct evidence of both captivity and an erosion channel.

Some FIS arrangements are fixed multi-year contracts, while certain hosted contracts can be terminated on short notice without a material penalty. RPO therefore should not be treated as a legally locked lifetime revenue stream. [S: FIS 2025 Form 10-K, Note 6, “Contracts with customers” and “Remaining performance obligations.”]

### Suppliers and transitional dependencies

FIS reported about **$1.2 billion of vendor purchase obligations**, generally one to five years, covering software, maintenance, consulting, outsourcing, cloud and data-center services. It does not disclose top-vendor spend, cloud concentration or a supplier representing a material percentage of total expense. The absence of disclosure prevents a sourced claim that supplier concentration is immaterial. [S: FIS 2025 Form 10-K, contractual obligations and vendor-commitments note.]

The 2026 transactions created temporary operational dependencies. FIS provides and receives transition services connected to Worldpay and Global Payments; certain Worldpay arrangements run through June 30, 2027 and may extend to January 8, 2028. FIS also retained approximately $289 million of standby guarantees and a $378 million contingent-value-right liability due October 2027, although Worldpay indemnifies FIS and management judged loss under the guarantees remote. [S: FIS September 2026 Form 10-Q, Note 2, Worldpay transaction, guarantees and transition-services sections.]

### Unit economics and return on capital

FIS does not disclose client counts consistently by product, transactions per account, acquisition cost, implementation cost by contract, gross retention, net revenue retention or segment assets. True customer-level LTV/CAC and segment ROIC therefore cannot be established.

Available proxies are:

- FY2025 Banking adjusted EBITDA was **$3.165 billion on $7.285 billion revenue**, a **43.45% adjusted margin** `[D]`.
- Capital Markets adjusted EBITDA was **$1.657 billion on $3.196 billion revenue**, a **51.85% adjusted margin** `[D]`.
- Corporate and Other adjusted EBITDA was **negative $491 million**.
- FY2025 capex absorbed **11.00% of revenue**, and net deferred-contract-cost investment another **4.39%**.
- TTM capex and deferred-contract investment were **11.24% and 3.53% of revenue**.
- A simple GAAP pre-tax operating return was **6.78%** `[D]`: $2.119 billion TTM operating income divided by $31.273 billion simple average debt-plus-equity-minus-cash capital. Applying an illustrative 25% tax rate gives 5.08%, but that rate is not adopted as a forecast assumption.
- This return measure is rough: Issuer Solutions closed January 9, so the period contains acquisition capital but less than a full year of earnings; goodwill and purchase-accounting charges are substantial; and no segment capital allocation is available.

Issuer Solutions contributed **$1.920 billion revenue and $110 million pre-tax income** from January 9 through September 30, a **5.73% pre-tax margin** `[D]`. Q3 contribution was $662 million revenue and $38 million pre-tax income, or **5.74%**. These figures are not comparable to segment adjusted EBITDA because they include different allocation, interest and amortization effects, but they identify the central missing reconciliation. [S: FIS September 2026 Form 10-Q, Note 2, Issuer Solutions acquisition and pro-forma contribution.]

### Management and capital allocation

Stephanie Ferris has been CEO since December 2022 and president since February 2022, after serving as FIS chief operating officer and holding senior roles at Worldpay. Alexandra Brooks became interim CFO and remained chief accounting officer on November 5, 2026 after James Kehoe stepped down; the board is searching internally and externally for a permanent CFO. [S: FIS 2026 proxy, executive biographies; FIS Form 10-Q, “CFO Transition”; and [FIS, “FIS Announces Chief Financial Officer Transition,” November 4, 2026](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-announces-chief-financial-officer-transition-names-alexandra).]

The capital-allocation record is mixed and acquisition-heavy:

- FIS acquired Worldpay in 2019 for **$48.245 billion**. [S: FIS 2021 Form 10-K, acquisitions note.]
- It recorded a **$17.606 billion** Merchant/Worldpay goodwill impairment in 2022 and a further **$6.844 billion** impairment plus **$1.909 billion** held-for-sale loss in 2023.
- It sold 55% of Worldpay in 2024 at an $18.5 billion enterprise value, receiving about $12.8 billion cash and recording a $578 million sale loss.
- In January 2026 it sold the remaining Worldpay interest for approximately **$5.8 billion** and acquired Issuer Solutions for **$13.473 billion**, comprising approximately $7.695 billion cash, $5.762 billion of Worldpay consideration and $16 million equity consideration.
- Issuer Solutions’ preliminary purchase allocation included **$6.984 billion goodwill**, $3.615 billion other intangibles and $2.282 billion software. Management attributes goodwill to synergies, workforce and growth; those benefits remain to be demonstrated in cash returns. [S: FIS September 2026 Form 10-Q, Note 2.]
- FIS spent about $4.017 billion repurchasing 54 million shares in 2024 and $1.3 billion repurchasing 18 million shares in 2025. Repurchases were curtailed after the Issuer acquisition while management targets approximately 2.8 times gross leverage. [S: FIS 2024 and 2025 Forms 10-K, equity and liquidity sections; FIS Q3 2026 release.]
- Dividends were $1.231 billion in 2023, $800 million in 2024 and $847 million in 2025. [S: annual cash-flow statements.]

The CEO’s 2025 compensation was **$22.928 million**, of which $18.741 million was stock awards. Long-term incentives were 65% performance shares and 35% restricted shares; performance shares use adjusted revenue growth and adjusted EPS, modified by relative TSR. The design contains no explicit ROIC, leverage or cash-return measure, and adjusted EPS removes purchase-accounting amortization and selected costs. `[J]` This can reward adjusted growth without directly requiring satisfactory acquisition returns. [S: FIS 2026 proxy, compensation tables and performance-share terms.]

### Governance and ownership

FIS has one common class with one vote per share and no controlling shareholder. Eight of nine directors were classified as independent, and the chair was independent. [S: FIS 2026 proxy, corporate-governance section.]

Beneficial ownership reported April 13, 2026 was `[S]`:

- Vanguard: 69.380 million shares, 13.4%.
- Dodge & Cox: 49.113 million, 9.5%.
- JPMorgan: 44.622 million, 8.6%.
- BlackRock: 38.938 million, 7.5%.
- Capital Research: 28.350 million, 5.5%.
- Directors and executive officers as a group: 1.427 million including exercisable options, below 1%.

The proxy reports no reviewable related-party transaction since January 1, 2025. KPMG has audited FIS since 2004 and issued unqualified opinions on the 2025 financial statements and internal control. Critical audit matters concerned revenue evidence and uncertain tax positions. [S: FIS 2025 Form 10-K, auditor report; FIS 2026 proxy, ownership and related-party sections.]

FIS excluded the newly acquired Issuer Solutions controls from management’s September 2026 internal-control evaluation under the permitted acquisition exclusion. This is a temporary coverage gap, not a disclosed material weakness. [S: FIS September 2026 Form 10-Q, controls and procedures.]

### Litigation, operational resilience and regulation

A securities class action concerning Worldpay valuation, integration and synergy statements received final settlement approval in July 2026. FIS stated the settlement was substantially insured and not material. Related shareholder derivative actions remained unresolved, with dismissal motions pending. [S: FIS September 2026 Form 10-Q, Note 15, legal proceedings.]

A January 2025 power and hardware failure caused a partial outage affecting customer access. The contemporaneous filing disclosed indemnification demands and a proposed customer class action but did not expect a material financial effect. The latest filing does not provide client-loss, SLA-credit or retention data, so the commercial effect cannot be established. [S: [FIS Form 10-Q for March 31, 2025](https://www.sec.gov/Archives/edgar/data/1136893/000113689325000056/fis-20250331.htm), legal proceedings and operational-incident discussion.]

Material regulation includes:

- FFIEC multi-regional data-processing servicer supervision for mission-critical banking vendors.
- DORA oversight in Europe; FIS was designated a critical third-party provider in November 2025.
- SEC/FINRA regulation of broker-dealer and transfer-agent activities and FCA regulation in the UK.
- FCRA obligations for ChexSystems as a consumer reporting agency.
- Privacy, cybersecurity, anti-money-laundering, payments and money-transmission requirements.
- EU AI Act requirements, with additional provisions scheduled to apply by August 2027.

Source: FIS 2025 Form 10-K, “Regulation” and related risk factors. These regimes raise cost and execution risk but are not exclusive positions; qualified rivals can obtain the same licenses and certifications.

### Outside views and contrary leads

Outside material was used only to identify issues for primary verification:

- [Banking Dive, “Concerns mount over core provider issues,” April 2, 2026](https://www.bankingdive.com/news/banks-core-provider-issues-occ-rfi-fiserv-fis-jack-henry/816436/) reports bank trade-group calls for stronger oversight, implementation accountability and incident communication. This is a trade-press lead; the Federal Reserve study independently verifies dissatisfaction and switching friction.
- [Indeed FIS employee reviews](https://www.indeed.com/cmp/Fis-9/reviews) repeatedly allege restructuring, layoffs and weak job security. Reviews are anonymous and self-selected; they do not establish workforce quality or attrition. Primary filings do verify $154 million YTD 2026 severance, continuing transformation spending and the CFO transition.
- A [Reddit fintech discussion about FIS service problems](https://www.reddit.com/r/fintech/comments/1ins85z/fis_as_service_provider_for_a_banks_integrated/) is anecdotal and unverified as to each poster. The underlying January 2025 outage is verified by FIS’s filing, but broader claims about service quality are judgments.

No outside analyst rating, price target, consensus estimate or market quote was used to choose an assumption.

## Required deliverable tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: Sep. 2026 | Prior-year YTD: Sep. 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue [S inputs; D TTM] | 10,677 | 10,126 | 7,865 | **12,938** |
| Net income attributable to FIS [S/D] | 382 | 2,954 | (128) | **3,464** |
| Depreciation and amortization [S/D] | 1,883 | 1,969 | 1,415 | **2,437** |
| Capital expenditures, including financed additions [S/D] | 1,174 | 1,086 | 806 | **1,454** |
| Working-capital investment, excluding settlement and deferred-contract balances [D] | 55 | 532 | 30 | **557** |
| Deferred-contract-cost investment [S/D] | 469 | 292 | 304 | **457** |
| Stock-based compensation—already expensed, not added back [S/D] | 181 | 146 | 136 | **191** |
| Net borrowing, including acquisition financing [D] | 1,080 | 7,677 | 1,004 | **7,753** |

Source: FIS 2025 Form 10-K, consolidated earnings and cash-flow statements and Note 22; FIS September 2026 Form 10-Q, pp. 3 and 7 and segment capital-expenditure tables.

### Segments

The filing’s segment profit measure is adjusted EBITDA, not GAAP operating income.

| Segment | Revenue, latest fiscal year FY2025 [S] | Revenue, prior fiscal year FY2024 [S] | Adjusted EBITDA, FY2025 [S] | Adjusted EBITDA, FY2024 [S] |
|---|---:|---:|---:|---:|
| Banking Solutions | 7,285 | 6,892 | 3,165 | 3,032 |
| Capital Market Solutions | 3,196 | 2,979 | 1,657 | 1,519 |
| Corporate and Other/unallocated | 196 | 256 | (491) | (415) |
| Total | **10,677** | **10,127** | **4,331** | **4,136** |

Source: FIS 2025 Form 10-K, Note 22, segment revenue and adjusted EBITDA table.

### Moats

These classifications are judgments grounded in the cited present barriers; they are not outcome assumptions.

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Embedded core and processing systems | Banking Solutions | Switching costs and lock-in | Retained recurring demand and some renewal pricing power | Record-of-account data conversion, integrations, testing, retraining, regulatory validation, implementation risk and deconversion fees; long tenure is demonstrated by the Federal Reserve customer study | Completed migration or insourcing at renewal; erosion through bank consolidation, cloud/API substitutes, outages, implementation failure, pricing pressure or regulatory intervention | **Structural**: likely operating beyond year 10 for much of the installed cohort, but attacked by substitution, customer power and execution |
| Embedded trading, treasury, lending, risk and recordkeeping workflows | Capital Market Solutions | Switching costs and lock-in | Retained maintenance, processing and managed-service demand | Customized front/middle/back-office workflows, historical data, interfaces and operational retraining make replacement disruptive | Successful replatforming, internal build, modular substitute or service failure at contract renewal | **Structural**, with weaker independently quantified retention evidence than Banking |
| NYCE, CULIANCE and related domestic debit/ATM connectivity | Banking Solutions | Network effects | Greater transaction utility and demand from connected issuers, cards, ATMs and acceptance points | Existing two-sided links among issuers, cardholders, ATMs and merchant acceptance; FIS states that the networks connect millions of cards and points of sale | Participant migration to rival card networks, real-time rails or alternative routing; regulatory routing changes | **Outcome-dependent** because substitution and participant loss can reduce network value |
| ChexSystems and proprietary/shared fraud and risk data | Banking Solutions | Proprietary data and evidence base | Better risk/fraud decisioning and retained demand for screening tools | Accumulated consumer-reporting files, institution-contributed data, models and operating processes that a new entrant cannot reproduce immediately | Alternative bureau parity, open-data substitution, privacy/FCRA restrictions, data-quality failures or customer migration | **Outcome-dependent** because alternative bureaus and data sources exist |

Evidence: FIS 2025 Form 10-K, Business and Regulation; Federal Reserve Bank of Kansas City core-provider study, concentration, switching-cost and satisfaction sections.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 80% recurring revenue and $23.5 billion RPO | Result mistaken for cause; recurrence measures contract form, not why clients cannot leave | Baseline cash-flow stability and the evidence supporting—but not independently creating—switching costs |
| Market share, scale, installed base and adjusted margins | Results mistaken for cause | Competitive position, unit economics and evidence to test for a protected mechanism |
| Product breadth and cross-selling | Cushion or diversification | Revenue resilience and integration complexity |
| “Leading,” global brand or customer trust | Brand premium or preference is not measured | Nowhere as a moat; service reliability enters execution risk |
| Patents, trademarks and general intellectual-property language | No material issued patent, exclusive term, expiry schedule or demonstrated protected economics was disclosed | Legal risk; no terminal moat credit |
| AI products, modernization roadmap and new platforms | Product merit or contingent/unproven | Future execution evidence and later outcome definitions |
| Regulatory compliance, FFIEC supervision, DORA designation and licenses | Support rivals can obtain; requirements are not exclusive | Compliance cost, operational risk and entry friction |
| Talent, expertise, culture, R&D and transformation spending | Capability claim without a demonstrated result rivals cannot match | Execution risk and operating cost |
| Growth in digital payments, data or financial-technology demand | Market opportunity attracts entry | Industry growth evidence only |
| Cloud providers and technology partners | Support rivals can obtain | Supplier dependency and delivery economics |
| Liquidity, revolving credit and investment-grade access | Cushion; no demonstrated structural funding spread versus capable rivals | Funding and refinancing risk |
| Issuer Solutions synergies, data combination and cross-selling | Contingent or unproven | Integration evidence and later outcome probabilities |
| Rivals’ service failures or a temporary first-mover lead | Head start or rival weakness | Competitive monitoring, not terminal return |
| Worldpay/Global Payments transition services | Temporary contracted support, not customer advantage | Integration and separation risk through 2027–2028 |
| Banking’s 7% goodwill-test cushion | Accounting result, not an advantage | Impairment and execution risk |
| High segment adjusted EBITDA margins | Result mistaken for cause and not comparable to GAAP peer margins | Unit economics and normalization work |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Why were Banking projections reduced, and how close is impairment? | September 2026 Form 10-Q, goodwill note: Banking fair value was only about 7% above carrying value after reduced projections; Capital Markets exceeded carrying value by more than 50%. Banking goodwill was $19.917 billion. | Quantitative impairment assumptions, organic Banking growth excluding Issuer, churn, price/volume, bookings, conversion timing and a subsequent annual impairment test |
| What are Issuer Solutions’ real unit economics and realized return? | Acquisition note: $13.473 billion consideration, $6.984 billion goodwill; $1.920 billion revenue and $110 million pre-tax income through September, a 5.73% derived margin | Standalone EBITDA, amortization and interest allocation, maintenance capex, deferred contract costs, client retention, integration costs and realized—not projected—synergies |
| How strong is retention after pricing and service quality are considered? | 80% recurring revenue and long RPO; Federal Reserve evidence of long tenure but materially higher dissatisfaction among Big Three clients | Segment/product gross and net retention, renewal pricing, deconversions, wins/losses, implementation duration and cohort revenue |
| How much “transformation” cost is truly temporary? | TTM acquisition/integration/other costs were $718 million; similar adjustments recur annually; YTD 2026 included $342 million transformation and $154 million severance | Program completion dates, cash-versus-non-cash detail, headcount and platform run-rate savings, and cessation of recurring adjustments |
| What is normalized maintenance reinvestment? | TTM capex was 11.24% of revenue and deferred-contract investment 3.53%; FIS does not split maintenance from growth or acquisition integration | Product-level capitalized software, maintenance/growth split, amortization cohorts and contract implementation returns |
| Can FIS de-lever without impairing investment or distributions? | Debt rose to $20.769 billion; $4.301 billion matures in 2028 and $3.457 billion in 2029; repurchases were curtailed for a 2.8x target | Quarterly debt reduction, gross leverage calculation, cash interest, refinancing terms and post-integration cash conversion |
| Was the January 2025 outage fully remediated? | FIS’s Q1 2025 filing verifies a power/hardware failure, indemnification demands and proposed litigation; current filings do not quantify customer losses | Incident metrics, SLA credits, client retention, FFIEC/DORA findings, redundancy testing and subsequent severity-one incidents |
| Are there material supplier or cloud concentrations? | Approximately $1.2 billion vendor commitments are disclosed, but top vendors and exit costs are not | Top-vendor spend, cloud/data-center distribution, minimum commitments, migration rights and tested recovery arrangements |
| Will finance leadership and controls remain stable through integration? | CFO changed in November 2026; Issuer Solutions controls were temporarily excluded from the acquired-business ICFR scope | Permanent CFO appointment, 2026 auditor ICFR conclusion and completion of Issuer controls integration |
| What is Capital Markets’ defensible product-level position? | High adjusted EBITDA margin and embedded products are disclosed, but market share, renewal rate and segment capital are not | Product-level shares, retention and wins/losses; segment assets, capex and cash returns; independently verified client migration data |