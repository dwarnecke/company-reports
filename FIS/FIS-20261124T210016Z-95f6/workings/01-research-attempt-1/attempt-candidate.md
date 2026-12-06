# FIS research

**Valuation date:** November 24, 2026, read from the shell.  
**Latest financial period:** September 30, 2026.  
**Security:** Fidelity National Information Services, Inc., a Georgia corporation; NYSE ticker **FIS** identifies its $0.01-par-value common stock. FIS also has separately listed notes, but they are not the ticker security being valued. [S1]

No forecast, scenario probability, or valuation is assigned in this stage. Dollar amounts are USD millions unless stated otherwise.

## Evidence and calculation conventions

- **Sourced** means directly reported in a filing or company exhibit.
- **Derived** means arithmetic from sourced figures.
- **Judgment** identifies an analytical conclusion.
- TTM means FY2025 plus nine months 2026 less nine months 2025.
- Calculations use PowerShell `[decimal]` arithmetic and are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261124T210016Z-95f6/workings/01-research-baseline.ps1).

### Primary-source register

- **S1 — Fidelity National Information Services, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), filed with the SEC November 4, 2026.** Exact locations: cover; financial statements pp. 2–7; Notes 3–11 pp. 11–31; MD&A pp. 32–43; Part II Item 5 pp. 45–46. Retrieved November 24, 2026.
- **S2 — Fidelity National Information Services, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), filed with the SEC February 24, 2026.** Exact locations: Item 1, pp. 3–10; Item 7, pp. 31–45; financial statements pp. 51–55; Notes 2–4, 6–11, 18–22, particularly pp. 63–67, 73–81 and 92–95. Retrieved November 24, 2026.
- **S3 — Fidelity National Information Services, Inc., [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000026/fis-20260428.htm), filed April 28, 2026.** Exact locations: director biographies pp. 20–31; Board Leadership Structure pp. 35–36; Compensation Discussion and Analysis pp. 50–70. Retrieved November 24, 2026.
- **S4 — FIS, [FIS Investor Day 2024, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1136893/000119312524133216/d832826dex991.htm).** Exact locations: slides 53–65 for Banking and slides 74–78 for Capital Markets. Retrieved November 24, 2026. TAM figures in this source are management-presented estimates attributed to Ernst & Young, not independently verified primary market data.
- **S5 — FIS, [“FIS Reports Third Quarter 2026 Results,” SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000061/q32026ex991.htm), November 4, 2026.** Exact locations: “Capital Allocation,” “Strategic Portfolio Review Update” and segment results. Retrieved November 24, 2026.
- **S6 — Jack Henry & Associates, Inc., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm).** Exact location: Item 1, “Competition,” including the named core-processing competitors. Retrieved November 24, 2026.
- **S7 — Fiserv, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).** Exact locations: Item 1, Financial segment and Competition. Retrieved November 24, 2026.
- **S8 — Broadridge Financial Solutions, Inc., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1383312/000162828026052243/br-20260630.htm).** Exact location: Item 1, Global Technology and Operations and Capital Markets Solutions. Retrieved November 24, 2026.
- **S9 — SS&C Technologies Holdings, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1402436/000119312526076745/ssnc-20251231.htm).** Exact locations: Item 1, business, products, clients and competition. Retrieved November 24, 2026.

## Baseline and comparability

### TTM construction

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM calculation and result |
|---|---:|---:|---:|---:|
| Revenue | 10,677 | 10,126 | 7,865 | **12,938** |
| Operating income | 1,741 | 1,590 | 1,212 | **2,119** |
| Net income attributable to FIS | 382 | 2,954 | (128) | **3,464** |
| D&A | 1,883 | 1,969 | 1,415 | **2,437** |
| Cash property/equipment additions | 154 | 142 | 135 | **161** |
| Cash software additions | 835 | 657 | 530 | **962** |
| Cash capex | 989 | 799 | 665 | **1,123** |
| Total capex including financed purchases | 1,174 | 1,086 | 806 | **1,454** |
| Working-capital investment, excluding deferred contract costs | 41 | 529 | 26 | **544** |
| Deferred contract-cost investment | 469 | 292 | 304 | **457** |
| SBC | 181 | 146 | 136 | **191** |
| Cash acquisitions, net of acquired cash | 573 | 7,859 | 574 | **7,858** |
| Cash from operations | 2,608 | 2,183 | 1,850 | **2,941** |
| Raw FCF: CFO less cash capex | 1,619 | 1,384 | 1,185 | **1,818** |
| Acquisition/integration/other charges | 689 | 532 | 503 | **718** |
| Asset impairments | 18 | 104 | 4 | **118** |
| Worldpay equity-method result, net of tax | (526) | 2,214 | (692) | **2,380** |

Sources: S1, statements of earnings and cash flows and Note 11; S2, statements of earnings and cash flows and Note 22. TTM results are derived.

Working-capital investment is defined as the negative of cash-flow-statement changes in trade/other receivables, related-party receivables, settlement activity, prepaid/other assets, deferred revenue and payables/other liabilities. For example, FY2025 is `−[(−246)+44+14+(−135)+64+218] = 41`. Deferred contract costs are separated because they represent capitalized customer-acquisition and fulfillment spending rather than ordinary short-term working capital.

Cash capex includes cash property/equipment and software additions. “Total capex” is the segment disclosure and additionally includes financed hardware/software purchases. Internally developed versus purchased software is not separately disclosed. FIS also does not report a separate R&D expense line. [S1, cash flows and Note 11; S2, cash flows and Notes 7, 8 and 22]

### Earnings normalization and one-offs

The most important comparability issue is Worldpay. The TTM Worldpay equity-method result is a derived **$2,380 million gain**, dominated by the 2026 sale of FIS’s remaining 45% interest. Removing the whole TTM equity-method result from reported net income gives **$1,084 million**, but this is only a bridge—not normalized earnings—because it does not adjust taxes, integration charges, impairments or the higher interest burden. [S1, Note 1 and MD&A]

The mechanical addition of TTM acquisition/integration/other charges and impairments to operating income gives `2,119 + 718 + 118 = $2,955 million`. This is an **upper-bound pre-charge operating figure**, not a defensible normalized number by itself:

- Such charges have repeated at $482 million in 2023, $624 million in 2024, $689 million in 2025 and $718 million TTM.
- FY2025’s $689 million comprised $136 million acquisition/integration, $157 million transformation, $247 million severance, $54 million Worldpay separation, $33 million program-specific SBC and $62 million other costs.
- Nine-month 2026 charges included $180 million M&A/integration, $342 million enterprise transformation and $10 million other costs. FIS stated that additional severance was expected in Q4. [S1, Note 11; S2, Note 22]

The $118 million TTM impairment bridge includes 2026 product rationalization and non-strategic-business impairments. More consequentially, FIS’s September 2026 impairment test found that Banking’s estimated fair value exceeded carrying value by only about **7%**, versus more than 50% for Capital Markets. No Banking impairment was recorded, but management stated modest adverse changes could produce a material charge. This is an accounting signal about reduced Banking projections, not a cash outflow. [S1, Note 5]

Historical total net income is also distorted by the Worldpay discontinued operation:

- FY2023’s $6,655 million attributable loss included a $7,157 million discontinued-operation loss, including $6,844 million of asset impairments and a $1,909 million held-for-sale loss.
- FY2024’s $1,450 million attributable income included $663 million of discontinued-operation income. That arose despite a $578 million sale loss because FIS recorded approximately $1.1 billion of tax benefit.
- Continuing attributable income was $502 million in 2023, $787 million in 2024 and $382 million in 2025. [S2, statements of earnings and Note 3]

### Issuer acquisition and reinvestment

On January 9, 2026, FIS acquired Global Payments’ Issuer Solutions business, now branded Total Issuing Solutions. The **$13,473 million** purchase price comprised $7,695 million cash, $5,762 million of Worldpay-interest consideration and $16 million share-based consideration. FIS funded the cash portion with $7.7 billion of new debt, later refinanced with senior notes. [S1, Note 3 and Note 7]

The provisional allocation included $6,984 million goodwill, $3,615 million identifiable intangibles and $2,282 million software. Customer relationships had a provisional $3,580 million value and 10-year weighted life; developed technology was $2,020 million with a seven-year life. These purchased assets are part of acquisition consideration, not additional capex, and their amortization will recur. The acquired business contributed $1,920 million revenue and only $110 million pretax income from January 9 through September 30, although that pretax figure includes purchase-accounting and transaction effects and is not a standalone operating-margin disclosure. [S1, Note 3]

Two other 2026 acquisitions had approximately $505 million aggregate consideration and $110 million acquisition-date contingent consideration. Potential cash payments range from zero to $834 million through Q2 2033; the liability’s September fair value was $125 million. [S1, Notes 3 and 8]

### Debt, liquidity and shares

| Debt item at September 30, 2026 | Amount | Timing/terms |
|---|---:|---|
| Commercial paper | 3,904 | €113 million equivalent and $3,791 million U.S. paper; stated maturities up to 183/397 days; revolvers backstop the programs |
| Long-term principal due in 2026 | 38 | Reported maturity schedule |
| 2027 | 1,710 | Reported maturity schedule |
| 2028 | 4,301 | Reported maturity schedule |
| 2029 | 3,457 | Reported maturity schedule |
| 2030 | 1,729 | Reported maturity schedule |
| Thereafter | 5,904 | Reported maturity schedule |
| Total long-term principal | 17,139 | Before $274 million of discounts, issuance costs and swap-basis adjustments |
| Long-term debt carrying amount | 16,865 | Including current portion |
| Total debt carrying amount | **20,769** | Derived: 16,865 + 3,904 |
| Cash | 740 | Reported |
| Net debt | **20,029** | Derived: debt less cash |

Debt’s effective weighted-average cost was 3.9%, weighted maturity 3.7 years, and mix 78% fixed/22% variable. A 100-basis-point increase on the reported variable balance would add approximately $46 million annual interest. Available liquidity was $3.8 billion—$740 million cash plus $3.0 billion revolver capacity after commercial-paper backstops and an $83 million revolver balance. [S1, Note 7 and MD&A pp. 41–43]

After the Issuer acquisition, FIS curtailed repurchases and paused tuck-in M&A to deleverage. Management’s stated threshold for resuming meaningful repurchases is approximately **2.8× gross leverage**. This is a management target, not a covenant or achieved level. [S5, “Capital Allocation”]

FIS still had Worldpay-related contingent exposure at September 30: $289 million standby capacity with no drawings and a $378 million CVR liability due October 2027. The guarantees were scheduled to remain through December 31, 2026; Worldpay indemnifies FIS, and FIS assessed loss as remote. [S1, Notes 1 and 9]

There is no point-in-time GAAP “diluted share count.” The latest useful pair is:

- **515.470244 million actual shares outstanding** on November 2, 2026.
- **517 million weighted-average diluted shares** for Q3 and nine-month 2026.
- About four million options were excluded as antidilutive, so the diluted count is not a ceiling. [S1, cover and Note 10]

## How the business earns money

FIS is now principally a two-segment financial-infrastructure provider. Merchant acquiring is no longer a segment; Worldpay was sold. Total Issuing has been included in Banking, and prior segment figures were recast. [S1, Note 11; S2, Item 1]

Revenue comes from:

- Recurring transaction processing and services, generally priced by payments, transactions, accounts, trades, users, service hours or computer resources, often with monthly minimums.
- Fixed recurring maintenance and dedicated-resource fees.
- Non-recurring software licences, generally recognized at delivery.
- Implementation, conversion, programming and other professional services.
- Hardware, card production and termination fees. [S2, Note 2, “Revenue Recognition”]

TTM recurring revenue was **$10,526 million**, or **81.4%** of revenue. Banking’s recurring mix was 84.7% and Capital Markets’ 72.0%, both derived. At September 2026, remaining performance obligations were $24.5 billion, with 34% expected within 12 months and another 25% in months 13–24. That amount excludes uncommitted renewals and variable Total Issuing volume, so it is neither ARR nor a complete backlog. [S1, Note 4]

### Banking

Banking provides core deposit and lending systems, digital/mobile banking, fraud and compliance, credit/debit issuer processing, money rails and networks, wealth/retirement recordkeeping, item processing and print/output. Clients range from global banks through regional/community banks and credit unions to commercial lenders, governments and companies. Core products maintain primary customer-account records; Total Issuing added large-scale issuer processing and payments capabilities. [S1, Notes 3 and 11; S2, Item 1]

Revenue is driven by account, payment and transaction volumes; new client wins and implementations; pricing; cross-sell; and episodic licences and professional services. Card volumes also depend on card accounts and transaction frequency/value. FY2025 Banking revenue rose 6%, with recurring revenue also up 6%, led by core, digital and payments. Nine-month 2026 reported growth was 43% because of Total Issuing; excluding that acquisition, management reported 6% growth. Q3 ex-acquisition growth was 4%. [S1, MD&A pp. 39–40; S2, MD&A pp. 40–41]

### Capital Markets

Capital Markets supplies trading and asset-servicing systems, investment accounting and recordkeeping, data/analytics, treasury and risk applications, commercial and syndicated lending, leasing and auto-finance technology. Customers include asset managers, private-equity firms, brokers, insurers, banks, asset financiers and multinationals. Delivery ranges from on-premise licences to SaaS/BPaaS/cloud, consulting and fully outsourced operations. [S1, Note 11; S2, Item 1]

Revenue drivers are new sales and implementations, pricing, transaction/activity levels, licences, acquisitions and currencies. FY2025 revenue grew 7%: recurring revenue contributed four percentage points, non-recurring revenue two and currencies one. Nine-month 2026 revenue grew 4%, with recurring revenue growth, pricing, implementations and acquisitions partly offset by lower professional services. [S1, MD&A pp. 39–40; S2, MD&A pp. 41–42]

### Corporate and Other

This segment includes non-strategic businesses, TSA/rTSA income and centrally held corporate, infrastructure and transformation costs. Its revenue fell from $322 million in 2023 to $256 million in 2024, $196 million in 2025 and $129 million TTM as non-strategic operations ran off or were sold. [S1, Note 11 and MD&A; S2, Note 22]

FIS divested a non-core prepaid business on October 20, 2026 for gross proceeds exceeding $100 million, after the TTM cutoff. The strategic portfolio review remained ongoing. The TTM baseline therefore still contains the divested business through September. [S5, “Strategic Portfolio Review Update”]

## Unit economics and cost structure

FIS does not disclose revenue, gross profit, CAC, support expense, churn or lifetime value per customer, bank account, card or transaction. Client and product counts overlap, making a revenue-per-client calculation misleading.

The best public unit proxy is cost and adjusted EBITDA per $100 of segment revenue. For FY2025, derived from S2 Note 22:

| Per $100 FY2025 segment revenue | Banking | Capital Markets |
|---|---:|---:|
| Direct costs | 16.4 | 5.6 |
| Personnel | 24.4 | 25.6 |
| Infrastructure | 3.7 | 3.5 |
| Allocated shared costs | 9.9 | 12.5 |
| Other costs | 2.1 | 0.9 |
| Adjusted EBITDA | **43.4** | **51.8** |

TTM adjusted EBITDA margins were 45.0% Banking and 52.6% Capital Markets. These measures exclude D&A, acquisition/integration costs and impairments, so they are operating-contribution proxies rather than cash returns on invested capital.

## Market, position, customers and suppliers

FIS’s 2024 Investor Day presented a **2023 U.S. Banking TAM of $74 billion** growing at a 4% 2024–2026 CAGR: $15 billion core/digital at 3%, $53 billion payments at 5%, and $6 billion wealth/retirement at 3%. It presented a **$119 billion Capital Markets TAM** growing 6%: $66 billion trading/asset services at 5%, $30 billion treasury/risk at 7%, and $23 billion commercial lending at 12%. These are management-presented estimates attributed to Ernst & Young, are now dated, predate Total Issuing and have not been independently verified. They should not be treated as current audited market size. [S4, slides 54 and 74]

Evidence of position, rather than a current independent market-share estimate, includes management’s 2023 metrics:

- 58% of large and regional U.S. banks used an FIS core.
- More than 17 billion transactions processed annually.
- More than 350 community banks used Horizon; FIS cited five of the top 20 U.S. banks and two of the top four Canadian banks using its Modern Banking Platform.
- Capital Markets reported more than 6,000 clients in about 150 countries, $50 trillion traditional-manager AUM, $4 trillion private-equity AUM and 17 of the top 25 loan-syndication agents. [S4, slides 53, 55, 62 and 75]

These figures are management claims and some customer counts overlap. They support a large installed base but do not establish pricing power or current market share.

No individual customer accounted for 10% or more of revenue in 2023–2025. FY2025 North American revenue was $8,306 million and other geographies $2,371 million. FIS nevertheless says it earns a significant amount from large customers. [S2, Notes 6 and 21]

Major suppliers are not named. FIS disclosed approximately $1.2 billion of remaining commitments, generally one to five years, principally for software, maintenance, consulting, outsourcing, cloud hosting and data centers. It also relies on market data, telecommunications, financial networks, third-party systems and settlement banks. Supplier concentration therefore cannot be quantified from public filings. [S2, Item 1 and Note 18]

Competition is product-specific:

- In U.S. bank core/digital/payments, Jack Henry explicitly identifies FIS, Fiserv, Corelation and Finastra as core competitors. Fiserv’s filings describe overlapping account processing, card issuer processing, payments and digital capabilities. [S6, Item 1 “Competition”; S7, Item 1]
- In Capital Markets, Broadridge overlaps in trade processing, back-office recordkeeping, asset servicing and wealth/investment operations; SS&C overlaps in asset-management, alternatives, fund administration, accounting and risk software. Calling them competitors is a **judgment based on product overlap**, not an FIS-provided ranking. [S8; S9]
- FIS itself identifies in-house systems, global/regional software firms, banks, exchanges, networks, internet companies and funded technology entrants. Open architecture and cloud delivery can unbundle incumbent suites. [S2, Item 1 and Risk Factors]

## Management, governance and capital allocation

Stephanie Ferris has been CEO since December 2022 and President since February 2022. Jeffrey Goldstein is independent Board Chair. Alexandra Brooks became interim CFO on November 5, 2026 after James Kehoe stepped down; she remains Chief Accounting Officer while the Board searches internally and externally for a permanent CFO. [S1, Part II Item 5; S3, director biographies and Board Leadership Structure]

For 2025, the CEO’s target annual incentive was 225% of salary and measured revenue 40%, adjusted EBITDA 30%, adjusted EPS 20% and Net Promoter Score 10%. CEO/CFO annual equity was 65% performance units and 35% restricted units; performance units used equal-weighted adjusted-revenue and adjusted-EPS growth with a relative-TSR modifier. For 2026, the committee replaced the annual EPS component with free cash flow and made relative TSR a standalone 20% PSU measure for the CEO and direct reports. [S3, Compensation Discussion and Analysis]

**Judgment:** the move toward FCF and relative TSR improves cash/shareholder alignment. However, no disclosed headline incentive directly measures ROIC, acquisition returns or leverage, important omissions after the $13.5 billion Issuer purchase. Adjusted revenue and EPS can also benefit from acquisitions. Independent chairmanship is positive governance evidence, but the recent CFO transition and the historical Worldpay integration disclosures make execution and capital discipline material open issues.

## Regulation, litigation and operational risk

FIS operates under extensive bank-service, payment, securities, money-transmission, sanctions, privacy and cybersecurity regimes. It is examined under the FFIEC Multi-Regional Data Processing Servicer program because it supplies mission-critical technology to many regulated institutions. FIS is also a designated critical third-party ICT provider under the EU Digital Operational Resilience Act, effective since January 2025. This regulatory qualification creates experience and compliance barriers, but also direct oversight, remediation expense and severe consequences for service or control failures. [S2, Item 1 “Government Regulation”]

Privacy requirements include GDPR, GLBA and numerous state regimes. Some subsidiaries are SEC/FINRA-regulated, and payment activities face network and regulatory rules. Cyber outages, data loss, operational failures or unsuccessful modernization can cause client loss, penalties and reputational damage. [S2, Item 1 and Risk Factors]

The securities class action concerning disclosures about the former Merchant segment’s valuation, integration and synergies received final settlement approval on July 9, 2026. FIS expected insurance to pay substantially all of the settlement and no material financial impact. Related shareholder derivative actions and demands remained described in the Q3 filing, with the Board having moved for dismissal after its review committee recommended rejection. The class settlement therefore reduces direct financial uncertainty but does not erase the governance evidence from the failed Worldpay integration. [S1, Note 9]

## Moat judgments

The strongest present barriers are embedded system-of-record positions and mission-critical workflow switching costs. Scale, regulatory qualification, software know-how, networks and distribution provide secondary support but are not exclusive.

No moat credit is assigned merely for FIS’s size, market TAM, cash generation or technology spending. Management’s proposed data/AI advantage and Total Issuing cross-sell synergies remain unproven outcomes rather than existing barriers.

## Required tables

### Baseline

Figures are sourced from S1/S2 except lines marked derived. Parentheses indicate losses or cash sources.

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | **12,938** derived | 10,677 | 10,127 | 9,831 |
| Operating income, GAAP | **2,119** derived | 1,741 | 1,709 | 1,447 |
| Net income attributable to FIS, total | **3,464** derived | 382 | 1,450 | (6,655) |
| Net income attributable from continuing operations | 3,464 | 382 | 787 | 502 |
| D&A | **2,437** derived | 1,883 | 1,737 | 1,744 |
| Cash property/equipment additions | **161** derived | 154 | 97 | 115 |
| Cash software additions | **962** derived | 835 | 720 | 665 |
| Cash capex | **1,123** derived | 989 | 817 | 780 |
| Total capex including financed hardware/software | **1,454** derived | 1,174 | 1,004 | 833 |
| Working-capital investment excluding deferred contract costs | **544** derived | 41 | 278 | **(303)** cash source |
| Deferred contract-cost investment | **457** derived | 469 | 509 | 418 |
| Total operating asset/liability investment | **1,001** derived | 510 | 787 | 115 |
| SBC | **191** derived | 181 | 186 | 120 |
| Cash acquisitions, net of acquired cash | **7,858** derived | 573 | 514 | 202 |
| Cash from operations | **2,941** derived | 2,608 | 2,175 | 2,078 |
| Raw FCF: CFO less cash capex | **1,818** derived | 1,619 | 1,358 | 1,298 |
| Acquisition/integration/other costs | **718** derived | 689 | 624 | 482 |
| Asset impairments in continuing operations | **118** derived | 18 | 52 | 113 |
| Recurring revenue | **10,526; 81.4%** derived | 8,543; 80.0% | 8,109; 80.1% | 7,847; 79.8% |
| Weighted-average diluted shares | **517 latest Q3; not a TTM average** | 525 | 555 | 591 |
| Actual shares outstanding | **515.470 million at Nov. 2, 2026** | — | — | — |

### Segments

FIS reports adjusted EBITDA, not GAAP operating income by segment. The final column is a derived operating contribution: Banking `3,165 − 740 = 2,425`; Capital Markets `1,657 − 426 = 1,231`; Corporate/Other `−491 − 717 − 689 − 18 = −1,915`. These sum to consolidated operating income of $1,741 million. Prior-year revenue has been recast for the 2026 segment presentation.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Banking Solutions | Core deposit/lending systems; digital banking; fraud/compliance; issuer processing; cards, networks and money rails; wealth/retirement; output. Primarily recurring account-, transaction- and volume-based processing, fixed maintenance and stand-ready fees, plus licences and implementation. | 7,285 | 6,892 | **2,425 derived operating contribution** |
| Capital Market Solutions | Front-, middle- and back-office trading/asset servicing; investment accounting; treasury/risk; commercial and syndicated lending; leasing. Earns recurring SaaS/BPaaS/cloud, outsourcing and maintenance revenue plus licences and professional services. | 3,196 | 2,979 | **1,231 derived operating contribution** |
| Corporate and Other / unallocated | Non-strategic businesses, TSA/rTSA income, corporate overhead, central infrastructure, acquisition/integration/transformation costs, impairments and acquisition-related amortization. | 196 | 256 | **(1,915) derived operating contribution** |

### Moats

All entries are judgments based on the evidence above.

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Core system-of-record entrenchment | Banking | Customer captivity | Supports retention, recurring processing revenue and ancillary-product cross-sell | Multi-year contracts; cores hold primary account records; conversion is operationally risky, costly and regulator-sensitive. Evidence includes the large installed base and management-reported >90% large-FI renewal win rate. Counterpoint: open APIs and bank consolidation can shift workloads. | Material outages, poor modernization, repeated failed implementations, consolidations selecting rivals, or modular/cloud architectures making conversion materially easier | **Structural** |
| Embedded capital-markets workflows | Capital Markets | Customer captivity | Protects high recurring mix and 50%+ adjusted EBITDA margin | Trading, accounting, lending, risk and reporting systems sit inside complex regulated workflows and data histories. Counterpoint: many clients can build in-house or adopt specialist modules. | Standardized data and modular SaaS reduce migration cost, or a rival displaces FIS through a superior integrated workflow | **Structural** |
| Regulatory qualification and institutional trust | Whole company | Legal and regulatory position | Narrows the credible supplier set for mission-critical regulated workloads | FFIEC/MDPS examinations, DORA critical-provider oversight, licences, control reports and accumulated compliance processes are costly to replicate. They are not exclusive and impose continuing expense. | A major control, cyber or compliance failure damages qualification or trust; regulation becomes easier for smaller vendors to satisfy | **Outcome-dependent** |
| Processing, security and compliance scale | Whole company | Cost and scale | Spreads infrastructure, resilience, compliance and product costs across many clients and transactions | Large installed base, shared processing infrastructure, global distribution and recurring revenue support fixed-cost absorption. Counterpoint: Fiserv is also large, and public cloud can reduce entrants’ infrastructure burden. | Cloud/platform modularization removes fixed-cost advantage, or legacy complexity and integration expense outweigh scale benefits | **Outcome-dependent** |
| Domain software and operating know-how | Whole company | Scarce resources and know-how | Supports complex features, regulatory updates and implementation capability | Proprietary code, workflow knowledge, customer data mappings and 26,000-technologist organization are difficult to recreate quickly. Spending itself is not the moat; embedded domain knowledge is. | Technical debt, talent loss, failed modernization, or commoditized AI/cloud components make the knowledge readily replicable | **Outcome-dependent** |
| Debit/payment network participation | Banking | Strategic position | Can reinforce issuer-processing relationships and routing volume | Owned U.S. debit/ATM/payment networks connect issuers and acceptance points, producing a two-sided participation barrier. Larger networks and regulatory routing rules limit its strength. | Routing regulation, client loss or competing networks reduce transaction density below a self-reinforcing level | **Outcome-dependent** |
| Installed-base distribution and cross-sell | Whole company | Strategic position | Potentially lowers customer-acquisition cost and expands products per client | Broad product catalogue, over 1,500 sales/relationship managers and entrenched core/capital relationships provide access that standalone entrants lack. Counterpoint: clients often choose best-of-breed products, and Total Issuing synergies are not yet proven. | Integration failures, weak product quality or customer preference for independent modular vendors prevents cross-sell | **Outcome-dependent** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What are Total Issuing’s normalized organic growth, margin and free-cash-flow economics? | It added $1,920 million revenue and $110 million reported pretax income from Jan. 9–Sep. 30, but acquisition accounting obscures standalone economics; purchase price was $13,473 million. | Standalone/pro-forma revenue, adjusted and GAAP operating profit, capex, working capital, retention and cash conversion over several quarters |
| Are the $13.5 billion purchase price and claimed cross-sell/integration benefits earning an adequate return? | $6,984 million goodwill and long-lived customer/software assets embody expected synergies; no disclosed acquisition ROIC measure exists. | Realized cost and revenue synergies, customer retention, incremental cash flow and an explicit return-on-invested-capital bridge |
| Why did Banking’s impairment-test cushion fall to only about 7%? | Management reduced Banking operating/financial projections and performed a quantitative test at September 2026; no impairment was recorded. | Updated long-range Banking revenue, margin, retention and cash-flow assumptions; subsequent impairment tests |
| What are true customer and transaction unit economics? | No public CAC, churn, revenue per account/transaction, customer gross margin or cost-to-serve. Segment cost per $100 revenue is the closest public proxy. | Cohort disclosures by product, retention/churn, pricing, transaction/account volumes, CAC and service/support cost |
| How much software and contract-cost spending is maintenance versus growth? | TTM cash software additions were $962 million and deferred contract-cost investment $457 million; FIS does not separate internally developed from purchased software or maintenance from expansion. | Product-level capitalization, useful-life, maintenance/growth and post-implementation return disclosures |
| How quickly can leverage fall without impairing product investment or shareholder returns? | Debt was $20.8 billion, net debt $20.0 billion, and 2028–2029 long-term maturities total $7.8 billion. Buybacks and tuck-in M&A are curtailed until roughly 2.8× gross leverage. | Quarterly debt repayment, interest, gross leverage and cash-conversion disclosures, plus refinancing terms |
| What businesses will the portfolio review remove, and what stranded costs remain? | A prepaid business was sold after quarter-end for more than $100 million; Corporate/Other revenue is running off; TSA/rTSA arrangements remain. | Sale agreements, segment recasts, stranded-cost actions and TSA/rTSA revenue/cost roll-offs |
| Are recurring transformation charges truly temporary? | Acquisition/integration/other costs rose from $482 million in 2023 to $718 million TTM, with more severance expected. | A charge roll-forward showing cash payments, remaining commitments and a sustained decline after integration |
| Can FIS maintain regulatory and cyber resilience while integrating Total Issuing? | FFIEC/MDPS and DORA oversight are barriers but also impose direct operational obligations; Issuer controls were still being integrated at September 2026. | Audit/regulatory outcomes, control integration milestones, material incident disclosure and DORA remediation status |
| Will management and capital-allocation discipline remain stable? | Stephanie Ferris has led since 2022; the CFO changed to an interim appointment in November 2026. Incentives now include FCF and TSR but no explicit ROIC or leverage measure. | Permanent CFO appointment, revised long-term incentives and consistent acquisition/deleveraging reporting |
| How large will contingent acquisition payments become? | September liability was $125 million, but contractual payments from two 2026 acquisitions can range from zero to $834 million through Q2 2033. | Revenue-target achievement, quarterly fair-value changes and actual cash payments |
| When are Worldpay-related guarantees and derivative actions fully extinguished? | Standby capacity was undrawn and scheduled through Dec. 31, 2026; the $378 million CVR liability is due in 2027 and indemnified. The class case settled, but derivative matters remained in the filing. | Confirmation that guarantees were released, CVR exposure transferred or discharged, and final court disposition of derivative actions |