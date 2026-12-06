# Walmart Inc. (WMT) — Research Stage

**Valuation date:** November 15, 2026, as returned by PowerShell at 02:01 CST.  
**Currency:** USD millions unless stated otherwise.  
**Evidence labels:** **S** = sourced fact; **D** = derived from sourced figures; **J** = analytical judgment.  
**Fiscal convention:** FY2026 ended January 31, 2026. “Current YTD” means the six months ended July 31, 2026; “prior YTD” means the six months ended July 31, 2025.

The latest available filing is Walmart’s July 31, 2026 Form 10-Q, filed August 28, 2026. No quarter ended October 31, 2026 had been filed by the valuation date.

## Research conclusion

Walmart’s evidence-supported competitive advantages are its installed physical distribution network and its scale-linked procurement and logistics economics. Both produce lower unit costs or faster local fulfillment and require a rival to reproduce enormous purchasing volume, store density, distribution assets and throughput. They are real but contestable: Amazon challenges the digital channel, Costco demonstrates comparable buying scale and customer loyalty, and regulation can limit Walmart’s leverage over suppliers, workers and data.

The evidence does not presently support separate moats for the Walmart brand, membership programs, advertising platform, proprietary data, patents, regulatory standing or financing. These may add value, but Walmart does not disclose enough price-premium, retention, platform-density or rival-comparison evidence to establish the required benefit and barrier independently.

## Security identification

- **Legal issuer:** Walmart Inc., a Delaware corporation. **S**
- **Security:** Common stock, $0.10 par value; Walmart has one publicly traded common class, with one vote per share. **S**
- **Ticker and exchange:** WMT, listed on the Nasdaq Stock Market LLC; the annual report describes the market as the Nasdaq Global Select Market. **S**
- **Valuation security:** The common shares traded under WMT. There is no separate listed super-voting class. **S**
- **Latest cover-page shares:** 7,933.746241 million shares outstanding on August 26, 2026. **S**  
  Sources: P1, cover and Note 14; P2, cover.

## Baseline financial inputs

### Trailing-twelve-month bridge

| Line | FY2026 | Current YTD | Prior YTD | Calculation | TTM |
|---|---:|---:|---:|---|---:|
| Revenue | 713,163 S | 365,688 S | 343,011 S | 713,163 + 365,688 − 343,011 | **735,840 D** |
| Net income attributable to Walmart | 21,893 S | 11,696 S | 11,513 S | 21,893 + 11,696 − 11,513 | **22,076 D** |
| D&A | 14,203 S | 7,746 S | 6,856 S | 14,203 + 7,746 − 6,856 | **15,093 D** |
| Capital expenditures | 26,642 S | 14,181 S | 11,409 S | 26,642 + 14,181 − 11,409 | **29,414 D** |
| Working-capital investment | (752) D | 2,663 D | 1,149 D | (752) + 2,663 − 1,149 | **762 D** |

Sources: P1, Consolidated Statements of Income and Cash Flows, pp. 52 and 56; P2, Consolidated Statements of Income and Cash Flows, pp. 3 and 7.

Working-capital investment is the negative of the cash-flow-statement contributions from receivables, inventories, accounts payable, accrued liabilities and accrued income taxes. Positive means cash invested; negative means a cash release.

| Cash-flow component | FY2026 | Current YTD | Prior YTD |
|---|---:|---:|---:|
| Receivables | (1,136) | 9 | (405) |
| Inventories | (1,443) | (2,660) | (659) |
| Accounts payable | 1,611 | 1,648 | 1,302 |
| Accrued liabilities | 1,607 | (1,449) | (1,453) |
| Accrued income taxes | 113 | (211) | 66 |
| Net cash contribution | 752 | (2,663) | (1,149) |
| **Working-capital investment** | **(752) D** | **2,663 D** | **1,149 D** |

This narrow definition excludes acquisition/disposition cash flows and other operating assets and liabilities so that separately identified reinvestment can be treated explicitly.

### Mechanical owner-cash-flow bridge

Net borrowing is short-term borrowing plus long-term debt issued less debt repaid:

- FY2026: 3,523 + 3,983 − 2,625 = **4,881 D**
- Current YTD: 3,923 + 4,230 − 2,303 = **5,850 D**
- Prior YTD: 759 + 3,983 − 875 = **3,867 D**
- TTM: 4,881 + 5,850 − 3,867 = **6,864 D**

Using the prescribed definition:

> 22,076 net income + 15,093 D&A − 29,414 capex − 762 working-capital investment − 53 identified acquisition reinvestment + 6,864 net borrowing = **13,804 D**

This is a **mechanical, unnormalized owner-cash-flow baseline**, not a forecast or normalized earning-power estimate. The $53 acquisition cash use is separately disclosed for FY2026; the two interim cash-flow statements do not present an equivalent separate acquisition line. SBC is already included in net income and is therefore not added back. Sources: P1, p. 56; P2, p. 7.

The calculations and decimal-arithmetic check are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261115T074405Z-1637/workings/01-research-baseline.ps1).

### Five-year history

| Fiscal year | Revenue | Net income margin | D&A / revenue | Capex / revenue | WC investment | WC / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| FY2022 | 572,754 S | 2.387% D | 1.861% D | 2.288% D | 6,597 D | 1.152% D | 0.203% D |
| FY2023 | 611,289 S | 1.911% D | 1.790% D | 2.758% D | (2,553) D | (0.418)% D | 0.258% D |
| FY2024 | 648,125 S | 2.393% D | 1.829% D | 3.179% D | (1,943) D | (0.300)% D | 0.323% D |
| FY2025 | 680,985 S | 2.854% D | 1.905% D | 3.492% D | (181) D | (0.027)% D | 0.407% D |
| FY2026 | 713,163 S | 3.070% D | 1.992% D | 3.736% D | (752) D | (0.105)% D | 0.505% D |

Revenue CAGR from FY2022 through FY2026 was **5.63% D**. Capital intensity rose from 2.29% to 3.74% of revenue, while SBC rose from 0.20% to 0.51%. Those facts identify reinvestment and compensation issues for later modeling; they do not by themselves establish future returns. Sources: P1 and P4–P7, respective Consolidated Statements of Income and Cash Flows.

### Identified unusual and non-recurring items

| Period | Amount | Financial-statement location | Evidence and normalization issue |
|---|---:|---|---|
| FY2022 | 2,410 S | Loss on extinguishment of debt | Included approximately 2,317 of debt-repurchase premiums. Financing one-off. |
| FY2022 | Approximately 3,000 S | Interest and other, net | Included approximately 2,400 of investment fair-value losses and 400 of incremental UK/Japan divestiture losses. |
| FY2023 | 3,300 S | SG&A | Opioid-related legal charge. |
| FY2023 | 800 S | Walmart International SG&A | Restructuring and reorganization charge. |
| FY2023 | 1,538 S | Interest and other, net | Included approximately 1,700 of investment fair-value losses, partly offset by a Brazil divestiture gain and dividend income. |
| FY2024 | 3,027 S | Interest and other, net | Investment valuation was the principal driver; the cash-flow statement separately shows 3,193 of net investment losses. |
| FY2025 | 794 S | Interest and other, net | Principally investment fair-value losses. Included an approximately 300 realized loss on the JD.com sale; proceeds were 3,600. |
| FY2026 | (2,075) S | Interest and other, net | Principally investment fair-value gains; cash-flow reconciliation reports 2,016 of net gains. |
| FY2026 | 700 S | Walmart International SG&A/SBC | Noncash PhonePe option-modification charge, with no associated tax benefit. |
| FY2026 | 100 judgment / 37 accrued S | Legal contingencies | Spark settlement order; 63 was suspended and 37 accrued. The filing does not establish that all 100 is a current-period expense. |
| Current YTD | (2,900) S | Cost of sales | Tariff-refund benefit, primarily Walmart U.S. |
| Current YTD | (400) tax and (500) interest S | Income-tax provision and interest | Benefit from resolution of a tax matter; combined benefit 900. |
| Current YTD | 925 expense S | Interest and other, net | Principally investment valuation; cash-flow reconciliation shows 947 of net investment losses. |
| Current YTD | 181 S | Operating income reconciliation | Business-reorganization charge. |
| Prior YTD | 440 legal and 150 reorganization S | Operating income reconciliation | Items excluded from the company’s adjusted operating income. |
| Prior YTD | (2,111) S | Interest and other, net | Investment-related gain included in the TTM replacement period. |

The TTM reported “interest and other, net” bridge is:

> (2,075) + 925 − (2,111) = **961 expense D**

No single “adjusted net income” is reported here because the items have different tax, segment, cash and recurrence characteristics. Higher self-insured claims of approximately $900 million in FY2026 are also not automatically removed: claims may recur even if a particular year is unusually costly. Sources: P1, Notes 3, 9 and MD&A; P2, Notes 4–5 and MD&A; P3, adjusted-results reconciliations.

## Segment record

| Segment | FY2026 revenue | FY2025 revenue | FY2026 operating income | FY2025 operating income |
|---|---:|---:|---:|---:|
| Walmart U.S. | 485,599 S | 465,009 S | 25,158 S | 23,882 S |
| Walmart International | 131,988 S | 123,363 S | 5,103 S | 5,501 S |
| Sam’s Club U.S. | 95,540 S | 92,561 S | 2,442 S | 2,404 S |
| Corporate/support and eliminations | 36 D | 52 D | (2,878) D | (2,439) D |
| **Total** | **713,163 S** | **680,985 S** | **29,825 S** | **29,348 S** |

The corporate/support line is derived as the consolidated total less the three reportable segments; it includes corporate costs and immaterial support revenue. Source: P1, Note 11, pp. 76–79.

## Balance sheet, debt and shares

### Debt and liquidity

At July 31, 2026:

| Item | Amount |
|---|---:|
| Short-term borrowings | 10,479 S |
| Current long-term debt | 3,470 S |
| Noncurrent long-term debt | 36,462 S |
| **Debt excluding finance leases** | **50,411 D** |
| Current finance-lease obligations | 880 S |
| Noncurrent finance-lease obligations | 5,952 S |
| **Finance-lease obligations** | **6,832 D** |
| **Debt including finance leases** | **57,243 D** |
| Cash and cash equivalents | 11,529 S |

Approximately $5.0 billion of cash was not freely transferable across jurisdictions. After excluding it, only $6.529 billion was eligible for the excess-cash test. I use **$8.5 billion J** as minimum operating cash, based on Walmart’s size and year-end cash balances of $8.625–$10.727 billion over FY2023–FY2026. Therefore:

> max(0, 11,529 − 5,000 − 8,500) = **zero excess cash D**

This is deliberately conservative and is a judgment, not management guidance.

At January 31, 2026, contractual long-term debt maturities were $3,542 in FY2027, $3,237 in FY2028, $3,389 in FY2029, $2,143 in FY2030, $2,600 in FY2031 and $23,255 thereafter. The July 10-Q did not restate the complete schedule. It disclosed $4,230 of issuance, $2,303 of repayment and other/FX changes after year-end. April issuances included floating-rate and fixed-rate notes maturing from 2029 through 2036. Sources: P1, Note 5, pp. 66–67; P2, Note 3, pp. 9–10.

Walmart also disclosed $6.4 billion of supplier-finance obligations at July 31, 2026, versus $6.0 billion at January 31. Supplier participation is optional, but the arrangement is relevant to working-capital durability. Source: P2, Note 7.

### Investments

Fair-valued investments totaled **$4,867 million S**: $860 million of Level 1 equity, $2,781 million of Level 2 equity and $1,226 million of Level 3 debt investments. These are potential separately valued assets, subject to liquidity, tax, noncontrolling-interest and double-counting review. Source: P2, Note 4, p. 10.

### Supported diluted share count

- Cover-page shares on August 26, 2026: 7,933.746241 million S.
- Incremental dilution in the latest EPS calculation: 24 million S.
- **Supported valuation-date diluted count: 7,957.746241 million D.**

This combines the most recent spot basic count with the latest disclosed incremental dilution. It is better supported than using a historical weighted average, but it is not a fresh treasury-stock calculation and may not capture awards issued or exercised after July. Source: P2, cover and Note 2, p. 9.

## Current company guidance

On August 20, 2026, Walmart guided to:

- FY2027 constant-currency net-sales growth of 4.0%–5.0%;
- adjusted operating-income growth of 7.0%–8.5%;
- adjusted net interest expense approximately $200–$300 million above the prior year;
- adjusted effective tax rate of 23.5%–24.5%;
- adjusted EPS of $2.80–$2.87;
- capital expenditures of approximately 4% of sales.

For the third quarter, the company guided to 3.0%–3.75% constant-currency sales growth, 2%–4% adjusted operating-income growth and adjusted EPS of $0.62–$0.64. These are management’s non-GAAP expectations, not research-stage forecast assumptions. Source: P3, pp. 1–5 and 14–17.

## Company investigation

### Business model and operating drivers

**Walmart U.S.** operates 4,611 retail units and generates about 68% of consolidated revenue. It sells grocery, general merchandise, health and wellness products, fuel and services through stores and ecommerce. Substantially all stores offer same-day pickup or delivery. Additional economics come from marketplace commissions, fulfillment, advertising, data and financial services. FY2026 category sales were $285.482 billion grocery, $115.060 billion general merchandise, $69.547 billion health and wellness and $12.886 billion other. **S**

**Walmart International** operates 5,743 units in 18 countries through wholly owned and majority-owned businesses. Its formats include retail, wholesale and ecommerce; it also earns advertising, marketplace, fulfillment, financial-services and healthcare revenue. **S**

**Sam’s Club U.S.** operates 601 clubs. Its basic Club membership costs $50 annually and Plus costs $110, with some monthly options. It earns merchandise, fuel, membership, advertising and service revenue. Membership fees are recognized over the membership period, generally one year. **S**

Consolidated membership and other income was $4.4 billion in FY2026, $3.8 billion in FY2025 and $3.1 billion in FY2024. Supplier allowances—volume, warehouse, markdown, margin, advertising and fixture programs—generally reduce inventory cost and cost of sales as inventory is sold. Revenue is otherwise recognized at point of sale, delivery or service performance. Sources: P1, Business, pp. 6–9, and Notes 1 and 11.

The principal owner-cash-flow drivers are:

1. transactions, ticket and merchandise mix;
2. gross margin and supplier terms;
3. high-margin membership, advertising and marketplace revenue;
4. ecommerce fulfillment and last-mile cost;
5. labor, healthcare and self-insurance costs;
6. capex, D&A and automation utilization;
7. inventory turns and payable terms; and
8. debt issuance and repayment.

### Industry structure and competitors

U.S. food retail is concentrated but still contains many national, regional and local formats. USDA’s latest cited concentration series shows the 20 largest food retailers accounting for **65.2% of U.S. food sales in 2022 S**. The age of the series and differing category definitions prevent a reliable current Walmart-specific share from being calculated. Source: P9, “Market concentration.”

| Company/period | Revenue | Operating income | Operating margin |
|---|---:|---:|---:|
| Walmart FY2026 | 713,163 | 29,825 | 4.18% D |
| Costco FY2026 | 303,154 | 11,685 | 3.85% D |
| Target FY2025 | 104,780 | 5,117 | 4.88% D |
| Kroger FY2025 GAAP | 147,642 | 1,890 | 1.28% D |
| Kroger FY2025 adjusted FIFO | 147,642 | 4,905 | 3.32% D |
| Amazon North America, nine months 2026 | 333,172 | 26,113 | 7.84% D |
| Amazon International, nine months 2026 | 125,094 | 4,721 | 3.77% D |

Amazon’s segments include advertising, subscriptions and other non-retail revenue; Kroger’s GAAP result includes a $2.497 billion fulfillment-network impairment. The margins are therefore scale and economic context, not directly comparable retail profitability.

Costco operated 939 warehouses and reported $5.907 billion of membership fees, 92.3% U.S./Canada renewal and average sales of approximately $292 million per warehouse. This is direct evidence that a rival can match substantial purchasing scale and exceed Walmart’s disclosed membership evidence. Sources: P10–P13.

Other material competitors include Aldi, Lidl, dollar stores, regional grocers, pharmacies, specialist retailers and, internationally, local retailers and platforms such as Alibaba and MercadoLibre. Reliable apples-to-apples current format shares are not available from the primary sources reviewed; calendar/fiscal periods and grocery, ecommerce and total-retail definitions differ materially.

Entry is easiest in narrow online or specialty categories and hardest in broad low-price assortment combined with same-day local fulfillment. Substitution threats include pure ecommerce, direct-to-consumer brands, restaurant delivery and specialist retailers.

### Customers and suppliers

Walmart serves approximately 280 million customers and members weekly across more than 10,900 units in 19 countries. No individual customer is material, so customer concentration is low. Consumer bargaining power is nevertheless high because switching costs are minimal and prices are transparent. Walmart does not disclose Walmart+ or Sam’s Club member counts, churn, cohort retention or lifetime value. Sources: P1, Business; P3, introductory operating statistics.

Suppliers are geographically and categorically diversified, and Walmart does not disclose a material single-supplier dependency. The absence of disclosure does not prove that every brand or category is unconcentrated. Must-have consumer brands, constrained commodities and shortages can increase supplier power.

Walmart moves a majority of merchandise through 192 U.S. and 179 international distribution facilities. Less than one-third of Walmart U.S. merchandise is imported; China, Vietnam, Mexico, India and Canada are the largest import sources. Tariffs, trade rules and currency therefore remain material even though domestic sourcing dominates. Source: P1, Business and Risk Factors.

Walmart’s scale strengthens bargaining power through large volume, demand certainty and lower supplier selling costs. Its power is not unlimited: Mexico’s competition authority has imposed supplier-conduct remedies, and $6.4 billion of supplier-finance obligations warrants monitoring for dependence on extended terms.

### Unit economics and capital returns

Walmart does not disclose store contribution margins, customer-acquisition costs, membership retention or ecommerce contribution profit. Segment-level proxies are therefore the best reproducible unit evidence:

| Segment | FY2026 revenue per unit | Operating income per unit | Capex per unit | Operating income / average segment assets |
|---|---:|---:|---:|---:|
| Walmart U.S. | $105.31m D | $5.46m D | $4.37m D | 15.94% D |
| Walmart International | $22.98m D | $0.89m D | $0.56m D | 6.14% D |
| Sam’s Club U.S. | $158.97m D | $4.06m D | $1.52m D | 14.34% D |

These are not literal store economics: segments contain ecommerce, advertising, support operations and different retail formats. Segment capex is one-period investment, not economic depreciation.

Walmart’s company-defined ROI was 15.1% in FY2026 and ROA 8.2%. ROI was 14.9% in FY2022. The roughly stable reported return alongside rapidly rising capex does not reveal the return on recent incremental investment; the required cohort data are absent. Source: P1, MD&A and Note 11.

### Management and capital allocation

John Furner became president and CEO in February 2026 after serving as Walmart U.S. CEO from November 2019. John David Rainey has served as CFO since June 2022. **S**

Annual cash incentives are weighted equally between sales and operating income. Performance share units are weighted equally between total sales and ROI, use a one-year performance period and vest after two additional years. FY2026 company performance paid at 112% of target and Furner’s applicable performance at 117%. The structure aligns management with operating growth and returns, but selected-item exclusions and the short measurement period reduce protection against long-payback or adjusted-metric decisions. Sources: P8, pp. 65–72.

Five-year cash deployment was:

| Fiscal year | Capex | Dividends | Buybacks | Net borrowing |
|---|---:|---:|---:|---:|
| FY2022 | 13,106 | 6,152 | 9,787 | (5,872) |
| FY2023 | 16,857 | 6,114 | 9,920 | 2,318 |
| FY2024 | 20,606 | 6,140 | 2,779 | 1,262 |
| FY2025 | 23,783 | 6,688 | 4,494 | (1,256) |
| FY2026 | 26,642 | 7,507 | 8,088 | 4,881 |
| **Five-year total** | **100,994 D** | **32,601 D** | **35,068 D** | **1,333 D** |

Split-adjusted diluted weighted-average shares fell from 8,415 million in FY2022 to 8,022 million in FY2026, a **4.67% D** reduction.

Material portfolio actions included:

- Vizio acquisition for approximately $2.3 billion; FY2025 net cash use was $1.896 billion.
- Approximately $3.5 billion to purchase Flipkart noncontrolling interests and $0.9 billion to settle a PhonePe-related liability in FY2024.
- JD.com shares sold for $3.6 billion, with an approximately $0.3 billion realized loss in FY2025.
- UK and Japan divestitures producing $7.935 billion of net proceeds in FY2022.

These actions expanded advertising/data and Indian exposure while simplifying exited markets, but the filings do not isolate acquisition returns.

### Governance and ownership

Walmart has one common voting class. Walton Enterprises and associated trusts reported voting control over 3,516,197,849 shares, or **44.11% S** of 7,970,990,515 outstanding shares on April 10, 2026. The total includes 513,524,456 trust shares and must not be added twice. The Walton position provides strong influence and practical blocking power but is below an outright majority. Source: P8, pp. 98–100.

Greg Penner is nonexecutive chair; Randall Stephenson is lead independent director. Two Walton family members sit on the board. Related-party disclosures include:

- a Home Office land transaction with an entity associated with Steuart Walton and his brother, with an aggregate agreement value of approximately $60 million and a FY2026 closing of $19.9 million based on third-party appraisals;
- FY2026 payments of $25.780 million to and $2.194 million received from Walton-family-related entities; and
- approximately $48.1 million of purchases from Mahco, associated with former CEO Doug McMillon’s sister.

EY issued unqualified opinions on the financial statements and internal control; management and the auditor found internal control effective at January 31, 2026. EY has served since 1969. Long auditor tenure is a governance consideration, but no material weakness or qualified opinion was disclosed. Sources: P1, pp. 49–51; P8, pp. 44–45.

### Litigation and regulation

| Exposure | Current primary evidence | Financial significance established? |
|---|---|---|
| Opioids | Most U.S. national settlement obligations have been paid; Canadian and other proceedings remain. | No additional range disclosed. |
| Asda equal-pay litigation | Approximately 77,000 claimants; Walmart’s indemnity is capped but the cap is undisclosed. Phase-three hearing scheduled for November 23, 2026. | Cannot quantify. |
| Money-transfer controls | DOJ subpoenas and related proceedings concern fraud/AML controls. | No loss range disclosed. |
| Spark driver case | Entered order on March 3, 2026; $100m judgment, $63m suspended, $37m accrued, plus ten-year operating/reporting requirements. | $37m accrued; broader driver classification/payment risk remains unquantified. |
| Mexico competition matter | Fine of 93.4m pesos, roughly $5m, plus supplier-practice remedies; appeal/stay underway. | Fine is small relative to Walmart, but remedies can affect supplier economics. |
| India foreign-direct-investment matters | Notices concern pre-2018 and 2009–2015 conduct. | Early stage; no range. |
| Vizio viewing data | Earlier FTC/New Jersey order governs collection and consent practices; Walmart identifies privacy compliance as a continuing risk. | Constraint on data use, not a disclosed loss estimate. |
| EPA refrigeration/Clean Air matter | Potential penalties could exceed $1m; company does not expect material effect. | No material amount established. |
| Drug reimbursement | Medicare maximum-fair-price rules effective January 2026 caused an approximately 125-basis-point Q2 Walmart U.S. comparable-sales headwind. | Revenue/mix effect disclosed; longer economics not isolated. |
| Personalized pricing/driver compensation | FTC issued October 2026 Section 6(b) information orders, including to Walmart. | Study/information demand, not an enforcement finding. |

Sources: P1, Note 9; P2, Note 5; P14–P16. Other persistent regulatory exposures include food/product safety, pharmacy and controlled substances, PBM/reimbursement rules, wage and scheduling law, worker classification, privacy and AI, payments/AML, tariffs, antitrust and India FDI rules.

### Outside evidence and contrary leads

Outside sources were used only to identify issues, not to choose assumptions:

- Recent anonymous Indeed reviews describe demanding workloads and understaffing. These are selection-biased anecdotes, but they identify labor execution and service quality for verification. O1.
- A November 2026 Reddit thread alleges delayed, incorrect and unreliable Walmart+ deliveries and cancellation intent. It is anecdotal and does not establish churn or systemwide deterioration. O2.
- Business Insider reporting carried by Yahoo described worker complaints that the “Smart Path” grocery-picking application creates confusion, delays and cold-chain concerns; Walmart said its processes comply with safety requirements. This is an operational lead, not verified systemwide evidence. O3.
- The FTC Spark order independently verifies earlier representations and app/payment practices involving driver earnings, tips and account access. P15.

No probability, terminal assumption or forecast was changed from these outside views.

## Source register

All sources were retrieved November 15, 2026, between 01:45 and 02:01 CST.

- **P1 — Walmart Inc., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm):** cover; Business and Risk Factors, pp. 6–25; audited statements, pp. 49–63; Notes 3, 5, 7, 9 and 11, pp. 64–79.
- **P2 — Walmart Inc., [Form 10-Q for quarter ended July 31, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm):** cover; statements, pp. 3–7; Notes 2–5 and segment note, pp. 9–16; MD&A, pp. 17–27.
- **P3 — Walmart Inc., [FY2027 second-quarter earnings release](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm):** results and guidance, pp. 1–5; adjusted reconciliations, pp. 14–17.
- **P4 — Walmart Inc., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416925000021/wmt-20250131.htm):** income statement p. 53; cash flows p. 57; share compensation and segment notes, pp. 64–78.
- **P5 — Walmart Inc., [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416924000056/wmt-20240131.htm):** income statement p. 53; cash flows p. 57; relevant notes beginning p. 64.
- **P6 — Walmart Inc., [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416923000020/wmt-20230131.htm):** income statement p. 54; cash flows p. 58; relevant notes beginning p. 65.
- **P7 — Walmart Inc., [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416922000012/wmt-20220131.htm):** audited income, cash-flow and equity statements and accompanying unusual-item notes, pp. 50–72.
- **P8 — Walmart Inc., [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/104169/000119312526173673/wmt-20260423.htm):** related parties pp. 44–45; compensation pp. 65–72; beneficial ownership pp. 98–100.
- **P9 — USDA Economic Research Service, [Retail Trends](https://ers.usda.gov/topics/food-markets-prices/retailing-wholesaling/retail-trends):** “Market concentration,” 2022 concentration chart and accompanying text.
- **P10 — Costco Wholesale Corp., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm):** warehouses and membership pp. 5 and 20–22; financial statements p. 26 onward.
- **P11 — Target Corp., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/27419/000002741926000016/tgt-20260131.htm):** MD&A and financial statements, pp. 28–34.
- **P12 — Kroger Co., [FY2025 annual report](https://www.sec.gov/Archives/edgar/data/56873/000110465926060267/tm2614116d1_ars.pdf):** MD&A, impairment and non-GAAP reconciliation, pp. 31–35; audited statements.
- **P13 — Amazon.com Inc., [Form 10-Q for quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm):** Note 8, segment sales and operating income.
- **P14 — FTC, [Personalized Pricing and Compensation Inquiry](https://www.ftc.gov/news-events/news/press-releases/2026/10/ftc-launches-personalized-pricing-compensation-inquiry):** October 2026 announcement and Section 6(b) orders.
- **P15 — FTC, [Walmart/Spark Driver case](https://www.ftc.gov/legal-library/browse/cases-proceedings/232-3055-walmart-inc-ftc-et-al-v-walmart-spark-driver):** case summary and March 2026 disposition; [entered order](https://www.ftc.gov/system/files/ftc_gov/pdf/2323055walmartsparkdriverenteredorder.pdf), §V, pp. 9–10.
- **P16 — FTC, [Vizio viewing-history settlement](https://search.ftc.gov/news-events/news/press-releases/2017/02/vizio-pay-22-million-ftc-state-new-jersey-settle-charges-it-collected-viewing-histories-11-million):** consent requirements and covered data practices.
- **O1 — Indeed, [Walmart employee reviews](https://www.indeed.com/cmp/Walmart/reviews?fcountry=US&ftext=Demanding+):** recent U.S. reviews displayed through October 30, 2026.
- **O2 — Reddit, [Walmart+ cancellation discussion](https://www.reddit.com/r/Walmartcustomer/comments/1xpxjvg/thinking_of_canceling_walmart_membership_anyone/):** post dated November 7, 2026 and discussion.
- **O3 — Business Insider/Yahoo, [Walmart grocery-delivery worker report](https://finance.yahoo.com/small-business/articles/walmart-grocery-delivery-workers-issue-200424670.html):** July 15, 2026 report.

# Required terminal tables

## Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 713,163 S | 365,688 S | 343,011 S | **735,840 D** |
| Net income attributable to Walmart | 21,893 S | 11,696 S | 11,513 S | **22,076 D** |
| D&A | 14,203 S | 7,746 S | 6,856 S | **15,093 D** |
| Capital expenditures | 26,642 S | 14,181 S | 11,409 S | **29,414 D** |
| Working-capital investment | (752) D | 2,663 D | 1,149 D | **762 D** |
| Net borrowing | 4,881 D | 5,850 D | 3,867 D | **6,864 D** |
| Identified other reinvestment | 53 S | Not separately disclosed | Not separately disclosed | **53 D, known minimum** |
| Mechanical owner cash flow | — | — | — | **13,804 D, unnormalized** |

## Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Walmart U.S. | 485,599 S | 465,009 S | 25,158 S | 23,882 S |
| Walmart International | 131,988 S | 123,363 S | 5,103 S | 5,501 S |
| Sam’s Club U.S. | 95,540 S | 92,561 S | 2,442 S | 2,404 S |
| Corporate/support and eliminations | 36 D | 52 D | (2,878) D | (2,439) D |
| **Total** | **713,163 S** | **680,985 S** | **29,825 S** | **29,348 S** |

## Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Installed store, club and distribution density | Whole company | Distribution and ecosystem control | Lower last-mile distance and time, broad pickup access and the ability to fulfill digital demand from existing local inventory. **J**, supported by P1 | 10,955 operating units and 371 disclosed distribution facilities are already installed and process most merchandise; reproducing comparable local density requires substantial sunk capital, sites, inventory and throughput. **S/J** | Ends if rival physical/digital networks reach equivalent local economics, stores become burdens rather than fulfillment assets, or execution/service failure drives customers elsewhere. | **Structural J** |
| Volume-based procurement and integrated logistics | Whole company | Cost advantage | Lower merchandise acquisition, replenishment and distribution cost, supporting low prices while retaining a positive operating margin. **J** | Existing purchasing volume, supplier demand certainty, distribution throughput and private/contract transport cannot be matched by a new entrant before it has comparable demand; supplier allowances and logistics assets demonstrate the mechanism. **S/J** | Ends if Amazon, Costco or another rival equals relevant buying and delivery scale; supplier consolidation, tariffs or competition remedies remove the terms; or network utilization falls. | **Structural J** |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Walmart/EDLP brand | Product merit. The record supports a low-price positioning but does not quantify a price premium, preference or acquisition-cost advantage that rivals cannot reproduce. | Demand and outcome execution, not terminal moat. |
| Walmart+, Sam’s Club membership and recurring fees | Result/cushion, not demonstrated lock-in. Memberships are cancellable and Walmart does not disclose member counts, renewal, churn or LTV. Costco’s disclosed renewal evidence is stronger. | Revenue quality, unit economics and open questions. |
| Marketplace and advertising growth | Result mistaken for cause. A two-sided mechanism exists, but sellers and advertisers can multihome and Walmart discloses no density, retention or return-on-ad-spend evidence proving captive demand. | Outcome probability and margin mix. |
| First-party transaction and Vizio viewing data | Contingent or unproven. Walmart has data, but the incremental benefit over rival datasets is not quantified and privacy orders constrain use. | Advertising execution, regulation and risk. |
| Ecommerce growth | Market opportunity/result. Growth attracts Amazon, delivery platforms, grocers and specialists. | Revenue mix, fulfillment cost and outcome execution. |
| Patents, trademarks and private labels | Product merit/protected-IP evidence insufficient. No material exclusivity period or identified patent estate was shown to protect consolidated economics. | Product mix; nowhere as a terminal moat without further evidence. |
| Pharmacy and retail licences | Regulatory standing rivals can obtain; licences permit operation but do not confer exclusivity. | Compliance, reimbursement and legal risk. |
| Automation, AI, management talent and culture | Capability claim. Spending and expertise are not a barrier until lower unit cost, faster cycles or better quality that rivals have not matched is demonstrated. | Capex returns and execution. |
| Scale, market share, store count and sales growth alone | Result mistaken for cause. Only the procurement and installed-distribution mechanisms behind scale qualify above. | Descriptive baseline. |
| Cash, ratings and diversified operations | Cushion/support rivals can obtain. They improve resilience but do not block competition; major rivals also have investment-grade access. | Funding and risk. |
| Flipkart, PhonePe and Vizio ownership | Head start or contingent capability. Acquisition alone does not prove a protected benefit or return. | Capital allocation and execution. |
| Negative working capital/supplier finance | Funding benefit but not yet a structural funding moat; large peers can use similar programs and regulatory/supplier power may reverse it. | Owner cash flow and funding sensitivity. |
| Large addressable market and omnichannel adoption | Market opportunity, which also attracts entrants. | Industry growth and outcome probability. |
| Efficient-scale claim | Not established. Grocery, general merchandise and ecommerce support numerous scaled and local competitors. | Nowhere unless local-market entry economics are demonstrated. |
| Counter-positioning | Not established. Incumbents are actively copying omnichannel retail, advertising, memberships and marketplaces despite cannibalization. | Nowhere. |
| Cornered resources or irreplaceable partners | No exclusive input, site, talent pool, in-licence or partner dependency was identified. | Supply and operating risk only. |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is normalized TTM earning power after tariffs, investments, legal items and tax matters? | TTM includes a $2.9b tariff refund, $0.9b tax/interest benefit, $0.961b net other expense and reorganization/legal replacements; P1–P3. | Item-level tax and segment treatment, evidence on recurrence and a reconciled normalized-income bridge. |
| What return is Walmart earning on the acceleration in capex? | Capex/revenue rose from 2.29% to 3.74%, while company ROI was 15.1% versus 14.9% in FY2022; P1, P7. | Cohort-level store, automation, fulfillment and remodel investment with incremental cash profit and capital employed. |
| Are ecommerce, marketplace and advertising independently profitable? | Ecommerce and advertising are growing, but segment reporting does not disclose revenue or contribution profit for these activities; P1 and P3. | Revenue, gross profit, fulfillment cost and allocated-capital disclosure by activity. |
| Do Walmart+ or Sam’s Club create captive demand? | Membership income is disclosed, but counts, renewal, churn and LTV are not; Costco reports 92.3% U.S./Canada renewal; P1 and P10. | Cohort retention, cancellation, purchase-frequency and contribution-profit data. |
| How much growth is unit/traffic rather than price or drug-reimbursement distortion? | Q2 sales benefited from operating growth but Medicare pricing created a 125bp U.S. comp headwind; P3. | Consistent transaction, unit-volume, price/mix and reimbursement bridges by category. |
| How exposed is gross margin to tariffs and sourcing changes? | Less than one-third of U.S. merchandise is imported, but the latest period contains a $2.9b tariff refund; P1–P3. | Import cost and tariff sensitivity by origin/category, plus supplier and consumer pass-through. |
| Can supplier-finance and negative working capital persist? | Supplier-finance obligations rose to $6.4b and four of five fiscal years showed WC releases; P1–P2. | Payment-term, supplier-participation and program-maturity data, including stress-period behavior. |
| How large are the unquantified legal tails? | Asda indemnity cap, opioid residual claims, money-transfer proceedings, India notices and worker-classification exposures lack ranges; P1–P2 and P15. | Settlement ranges, court rulings, indemnity cap disclosure and updated accruals. |
| Will the CEO transition preserve operating discipline? | John Furner became CEO in February 2026; incentives emphasize sales, operating income and ROI but use adjusted metrics and a one-year performance period; P8. | Multi-year capital-return, service, retention and cash-flow results under the new leadership team. |
| Is marketplace/ad scale a defensible network or merely another multihoming channel? | Walmart has customers, sellers, transaction data and ad growth, but no disclosed seller retention, exclusive inventory or advertiser returns; P1–P3. | Active-seller density, multihoming, ad return, repeat advertiser spend and marketplace contribution profit relative to rivals. |