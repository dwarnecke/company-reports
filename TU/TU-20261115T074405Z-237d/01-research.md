# TELUS Corporation (NYSE: TU) — Research stage

All monetary amounts are C$ millions unless stated otherwise. Figures marked **S** are sourced facts, **D** are calculations from sourced inputs, and **J** are judgments. Electronic sources were retrieved or last checked on **2026-11-15 at 03:01 CT**.

> **Correction to earlier work:** FY2023 working-capital investment was **C$552 million**, not C$326 million. The corrected amount comes from the FY2024 cash-flow comparison and is used throughout this report and the calculation script.

## Required tables

### Baseline

TTM is the twelve months ended September 30, 2026: FY2025 + 9M2026 − 9M2025.

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Operating revenue | 20,346 S | 14,929 S | 15,116 S | **20,159 D** |
| Net income attributable to common shares | 1,113 S | (2,371) S | 821 S | **(2,079) D** |
| Depreciation and amortization | 4,059 S | 3,010 S | 3,007 S | **4,062 D** |
| Capital-expenditure additions | 2,566 S | 2,030 S | 1,917 S | **2,679 D** |
| Cash paid for capital assets | 2,515 S | 1,950 S | 1,886 S | **2,579 D** |
| Working-capital investment: positive is a cash use | 105 S | (507) S | (68) S | **(334) D** |
| Share-based compensation expense | 144 S | 131 S | 121 S | **154 D** |

Sources: TELUS FY2025 consolidated income and cash-flow statements and capital-expenditure reconciliation [S2]; Q3 2026 consolidated statements and Note 31 [S3]. Calculations were reproduced in [01-research-telus-baseline.ps1](C:/Users/Dylan/projects/company-reports/TU/TU-20261115T074405Z-237d/workings/01-research-telus-baseline.ps1).

The capex-addition figure is the primary economic measure; the cash-paid figure is shown because payment timing creates a C$100 million TTM difference.

### Segments

TELUS’s segment revenue measure includes other income and intersegment amounts. It therefore reconciles to C$20,506 million in FY2025, rather than C$20,346 million of consolidated operating revenue.

| Segment | Revenue, FY2025 | Revenue, FY2024 | Operating income, FY2025 | Operating income, FY2024 |
|---|---:|---:|---:|---:|
| TELUS Technology Solutions, or TTech | 15,614 S | 15,809 S | 3,243 S | 2,918 S |
| TELUS Health | 2,060 S | 1,790 S | (138) S | (218) S |
| TELUS Digital | 3,882 S | 3,724 S | (663) S | 154 S |
| Intersegment eliminations and unallocated amounts | (1,050) S | (937) S | (79) S | (50) S |
| **Consolidated segment measure** | **20,506 S** | **20,386 S** | **2,363 S** | **2,804 S** |

Source: TELUS FY2025 Annual Report, Note 31, “Segment information,” revenue and operating-income table [S2].

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Licensed Canadian spectrum | TTech | Legal and regulatory position — regulatory standing | Exclusive use of scarce frequencies supports network capacity, coverage and service revenue. | Issued ISED spectrum licences, Canadian-ownership restrictions and finite allocations prevent unlicensed replication. | Licence revocation or non-renewal, reallocation, materially more spectrum supply, or access rules that transfer the economics to rivals. | **Structural**, subject to licence and regulatory events |
| Dense regional fibre, radio, backhaul and access infrastructure | TTech | Cost and scale — efficient scale and entry deterrence | Existing traffic can share sunk network costs, lowering incremental unit cost and supporting bundled service. | Spectrum plus billions of dollars of installed PP&E, fibre connections, sites, rights-of-way and construction time must be replicated before a new operator can provide comparable facilities-based coverage. | Economic overbuild, mandated wholesale access at uneconomic rates, fixed-wireless/LEO substitution, or a technology discontinuity that strands the network. | **Structural**, but wholesale regulation and substitution are active erosion channels |
| Bundles, installed home services and device financing | TTech | Customer captivity — switching costs and lock-in | Installation, account migration, equipment replacement and repayment of financed devices can retain demand through a contract or device term. | Installed equipment, combined billing and unexpired financing or service arrangements exist now. | Contract/device expiry, number portability, eSIM, easier self-installation or CRTC switching protections. | **Time-boxed** |
| Embedded clinical, pharmacy, EMR and benefits workflows | TELUS Health | Customer captivity — switching costs and lock-in | Data migration, privacy review, workflow reconfiguration and staff retraining create friction when an organization changes platforms. | Existing integrations and installed workflows must be replaced and validated, particularly for regulated clinical information. | Contract renewal, interoperable standards, effective data portability, a successful competitor migration, or divestiture of the platform. | **Time-boxed**; strength is not quantified by disclosed retention data |
| TELUS master-services agreement | TELUS Digital | Customer captivity — contractual lock-in | Protects approximately US$200 million of annual segment revenue, subject to contractual adjustments. | Signed MSA with the parent extends to January 2031. | January 2031 expiry, contractual adjustment, or permitted termination/delay of specified services. | **Time-boxed** |
| TELUS Digital parent relationship — consolidated limitation | Whole company | Same contract, but limited scope | It stabilizes a segment revenue line but does **not** create consolidated external demand because intercompany revenue is eliminated. | Contractual barrier exists only between parent and subsidiary. | Same MSA conditions above. | **Time-boxed; segment-only benefit** |

Primary evidence: spectrum, network assets, fibre premises and licence terms [S2, S3]; CRTC wholesale and switching decisions [S12–S15]; Health product and workflow descriptions [S2]; TELUS Digital MSA and termination terms [S9].

Evidence against durability includes the fact that slightly more than half of 2024 net mobile subscriber additions went to carriers outside Bell, Rogers and TELUS; mandated wholesale fibre access; Quebecor’s continued subscriber gains; and the 2025–2026 TELUS Digital and Health impairments [S3, S11, S12, S18].

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Brand and “customer-first” awards | No measured price premium or preference sufficient to overcome the contemporaneous complaint increase was found. | Operating risk and customer-retention evidence |
| Low churn, subscriber count, market share, revenue growth, margins and backlog | Results mistaken for causes. Only an identified contract, switching cost or cost barrier can explain them. | Historical performance and later outcome assumptions |
| Network “effect” | Telecom interconnection does not establish a proprietary feedback loop in which each user uniquely raises value for other TELUS users. | Nowhere as a moat |
| Fibre or 5G head start by itself | A lead is temporary unless protected by spectrum, rights-of-way, sunk scale or switching costs. | The protected portion is included in the network-scale moat |
| TELUS Digital AI, Fuel iX and data capabilities | Product merit or contingent capability; the C$2.135 billion 2026 Digital impairment indicates that expected adoption and customer ramps did not materialize as planned. | Outcome probability and execution risk |
| Health “lives served” and addressable market | Market size and a reported scale result attract entrants; the lives metric also changed through acquisition and definition changes. | Demand evidence and metric-quality risk |
| Recurring revenue and business breadth | Cushion or diversification; it buys time but does not stop competition. | Cash-flow resilience and funding risk |
| Acquisitions and global delivery footprint | Scale alone is not a barrier, and material acquisition-related impairments weaken the claim that TELUS alone can assemble these assets successfully. | Capital-allocation record |
| Management talent, culture and R&D spending | Capability claim without a measured result that rivals cannot reproduce. | Execution assessment |
| NVIDIA, hyperscaler and equipment-vendor relationships | Support rivals can also obtain; in several cases vendors have bargaining power over TELUS. | Supplier risk and product execution |
| Bell–TELUS network sharing | Both counterparties benefit, and dependence on a rival is not exclusive control. | Cost sharing and counterparty risk |
| Investment-grade access and liquidity | No structural funding advantage is evident; leverage remains elevated and management reduced the dividend to deleverage. | Funding risk |
| Health regulation and licensed clinicians | Compliance is required but no exclusive approval, reimbursement position or formulary placement was identified. | Regulatory cost and execution risk |
| Customer or clinical data | TELUS did not establish exclusive access that demonstrably improves products in a way rivals cannot reproduce. | Privacy risk and possible future capability |
| Falling input or equipment costs | Support that rivals can obtain. | Industry economics |
| Large healthcare, AI and digitization markets | Market opportunity, not a barrier; growth invites entry. | Later outcome assumptions |

### Decisive open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can TTech maintain ARPU and contribution while regional carriers take more net additions? | CRTC reports that carriers outside the Big Three captured slightly more than half of 2024 net mobile additions; TELUS Q3 2026 phone ARPU was C$57.22 and churn 1.01% [S3, S11]. | Consistent 2027–2028 ARPU, churn and contribution trends; official carrier-level market shares; subscriber cohorts excluding loading and migration effects |
| How much of TELUS Digital’s external demand survives AI automation and client insourcing? | The 2026 impairment cited faster AI automation, slower AI-services adoption, customer churn, longer sales cycles and smaller deals; historical top-ten concentration was 67% [S3, S10]. | External-client revenue and volume disclosures, top-ten concentration after privatization, renewal terms and customer-level retention |
| Has TELUS Health created an adequate return on LifeWorks, Workplace Options and related investment? | Health recorded an C$800 million goodwill impairment; lives served fell by 6.1 million year over year, while prior acquisitions and definition changes affected that metric [S3, S4]. | Organic recurring revenue, retention, segment cash return, acquisition-level invested capital and signed divestiture terms, if any |
| Are the planned C$900 million annual cash savings genuinely incremental and durable? | Management guides to C$900 million of restructuring expense and C$650 million of related cash disbursements in 2026, while targeting annual savings on exit from 2028 [S5, S22]. | Gross-to-net savings reconciliation, timing, head-count and vendor actions, incremental implementation cost and service-quality effects |
| Can TELUS reach its leverage target without selling attractive assets at weak prices? | Net debt to adjusted EBITDA was 3.6× at Q3 2026 versus a goal of no more than 3.0× by the end of 2028; the dividend was reset and asset reviews are underway [S4, S22]. | Executed asset-sale agreements, proceeds and lost cash flow; refinancing costs; organic owner cash after restructuring |
| Is the rise in customer complaints beginning to damage retention or pricing? | CCTS reports TELUS was 21% of accepted complaints and that its complaint count increased 78%, the largest provider increase; online reviews report billing and support frustration but are anecdotal [S19, S23]. | Subscriber-normalized CCTS data, complaint root causes, resolution time and churn/ARPU by affected cohort |
| What are the economic effects of wholesale fibre access and the MVNO framework? | CRTC has set final FTTP access rates, ordered location disclosure and continued the MVNO framework through May 9, 2030 [S12–S15]. | Actual wholesale volumes, contribution margins, retail losses, appeals and contract renewal terms |
| Was the acquisition program value creating before subsequent impairments? | LifeWorks, Workplace Options, GTCR and TELUS Digital privatization consumed substantial capital; Digital and Health later recorded material impairments [S2, S3]. | Organic acquisition cohorts, cash returns relative to purchase price and a complete segment invested-capital bridge |

---

## Valuation date and security

**Valuation date:** **November 15, 2026**, obtained from the shell in America/Chicago at 03:01:37 −06:00.

**Security:** **TELUS Corporation Common Shares**, a British Columbia corporation, listed on the **New York Stock Exchange under TU**. TELUS’s Canadian common shares trade on the Toronto Stock Exchange under T. This analysis is tied to the common class represented by **TU**, not to a subsidiary security. Each TELUS common share carries one vote [S1, S8].

TELUS has one parent-level common voting class. TELUS Digital is now wholly owned by TELUS and is consolidated.

## Baseline inputs

### Owner-cash bridge

Using the required definition:

\[
\text{Owner cash} =
\text{normalized NI attributable to common}
+\text{D\&A}
-\text{capex}
-\text{working-capital investment}
-\text{other reinvestment}
+\text{net borrowing}
\]

The raw TTM bridge, before normalizing the large impairments and other one-offs, is:

| Item | TTM amount | Classification |
|---|---:|---|
| Net income attributable to common | (2,079) | S/D |
| Add: D&A | 4,062 | S/D |
| Less: capex additions | (2,679) | S/D |
| Less: working-capital investment | **+334** | D; negative investment means a cash source |
| Less: other identified reinvestment | (587) | D |
| Add: net borrowing | 198 | D |
| **Unnormalized owner cash** | **(751)** | **D** |

Other reinvestment comprises C$373 million spectrum purchases, C$67 million net acquisition spending, C$3 million joint-venture advances, C$223 million portfolio investments, less C$6 million of joint-venture receipts and C$73 million of disposition proceeds. Net borrowing comprises C$666 million from short-term borrowings plus C$7,108 million issued less C$7,576 million repaid.

Using cash paid for capex instead of additions would produce **negative C$651 million**. The capex-addition convention is retained because it better reflects capital placed into service and avoids treating supplier-payment timing as economic reinvestment.

This is explicitly **not normalized owner cash**. TTM net income contains C$2.935 billion of impairment expense and other non-recurring items whose tax and non-controlling-interest effects cannot be established from the reported gross amounts. SBC is already an expense in net income and is **not added back**.

### Five-year operating history

Ratios use consolidated operating revenue as the denominator.

| FY | Revenue | Operating margin | NI attributable to common | NI margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 16,838 | 18.26% D | 1,655 | 9.83% D | 19.10% D | 20.77% D | 0.49% D | 0.83% D |
| 2022 | 18,292 | 16.15% D | 1,615 | 8.83% D | 18.87% D | 18.98% D | 1.06% D | 0.67% D |
| 2023 | 20,005 | 11.81% D | 841 | 4.20% D | 20.34% D | 14.11% D | **2.76% D** | 0.58% D |
| 2024 | 20,139 | 13.92% D | 993 | 4.93% D | 20.04% D | 13.08% D | (0.10%) D | 0.75% D |
| 2025 | 20,346 | 11.61% D | 1,113 | 5.47% D | 19.95% D | 12.61% D | 0.52% D | 0.71% D |

Sources: TELUS FY2022, FY2024 and FY2025 annual reports, consolidated statements and cash-flow/capital-expenditure tables [S2, S6, S7].

The history shows a capital-intensive business: D&A remained around 19%–20% of revenue, while capex fell from about 21% in 2021 to 12.6% in 2025. Reported operating and net margins deteriorated materially after 2021, with restructuring, acquisition costs and impairments contributing to the decline.

### Current company guidance

TELUS’s Q3 2026 guidance is a sourced management plan, not this report’s forecast [S5]:

| 2026 measure | Company guidance |
|---|---:|
| Consolidated service-revenue growth | Flat to negative 2% |
| Adjusted EBITDA change | Negative 2% to negative 4% |
| Capital expenditures | Approximately C$2.6 billion, including about C$75 million of real-estate development |
| Company-defined free cash flow | Approximately C$1.8 billion |
| Restructuring expense | Approximately C$900 million |
| Restructuring cash disbursements | Approximately C$650 million |

### Non-recurring and normalization items

The following are gross reported amounts. A later stage should determine after-tax and common-share effects rather than mechanically adjusting net income.

| Period | Item | Amount | Direction in reported earnings | Statement line |
|---|---|---:|---|---|
| TTM Sep. 2026 | Goodwill/intangible impairment | 2,935 D | Expense | Impairment |
| TTM Sep. 2026 | Restructuring and other costs | 808 D | Expense | Operating expenses |
| TTM Sep. 2026 | Debt-purchase gain | 81 D | Gain | Financing costs |
| TTM Sep. 2026 | Real-estate JV contribution gain | 38 D | Gain | Other income |
| TTM Sep. 2026 | Debt-prepayment premium | 51 D | Expense | Financing costs |
| TTM Sep. 2026 | Real-estate rationalization impairment | 26 D | Expense | Depreciation |
| 2021 | Restructuring and other costs | 186 S | Expense | Operating expenses |
| 2021 | Financial-solutions disposition | 410 S | Gain | Other income |
| 2021 | Debt-prepayment premium | 10 S | Expense | Financing costs |
| 2022 | Restructuring and other costs | 240 S | Expense | Operating expenses |
| 2022 | Real-estate impairment | 9 S | Expense | Depreciation |
| 2022 | Virtual power purchase agreement fair-value change | 193 S | Gain | Financing costs |
| 2022 | LifeWorks control remeasurement | 15 S | Gain | Other income |
| 2023 | Restructuring and other costs | 718 S | Expense | Operating expenses |
| 2023 | Real-estate impairment | 73 S | Expense | Depreciation |
| 2023 | Real-estate JV contribution | 35 S | Gain | Other income |
| 2024 | Restructuring and other costs | 493 S | Expense | Operating expenses |
| 2024 | Real-estate impairment | 102 S | Expense | Depreciation |
| 2024 | Virtual power purchase agreement fair-value change | 231 S | Expense | Financing costs |
| 2024 | Real-estate JV contribution | 110 S | Gain | Other income |
| 2024 | TELUS Sky cessation | 30 S | Gain | Other income |
| 2025 | Restructuring and other costs | 432 S | Expense | Operating expenses |
| 2025 | Real-estate impairment | 21 S | Expense | Depreciation |
| 2025 | TELUS Digital goodwill impairment | 500 S | Expense | Impairment |
| 2025 | Debt-repurchase gain | 303 S | Gain | Financing costs |
| 2025 | Debt-prepayment premium | 48 S | Expense | Financing costs |
| 2025 | Real-estate JV contribution | 44 S | Gain | Other income |
| 2025 | VPPA transition | 3 S | Gain | Financing costs |

Sources: annual-report restructuring, other-income, financing-cost and impairment notes [S2, S6, S7]; Q3 2026 Notes 16 and 18 [S3].

The 2026 impairment comprised approximately **C$1.6 billion of TELUS Digital goodwill, C$500 million of Digital customer relationships, and C$800 million of TELUS Health goodwill**. Digital goodwill was reduced to nil. Management cited AI automation of legacy content moderation, slower AI-services adoption, client churn, longer sales cycles and smaller deals. The Health calculation used a C$2.6 billion recoverable amount and a 9% discount rate [S3].

### Balance sheet and excess assets

At September 30, 2026:

| Item | Amount | Treatment |
|---|---:|---|
| Cash and temporary investments | 1,308 S | Starting cash |
| Minimum operating cash | (750) J | Retained for operations |
| **Potential excess cash** | **558 D** | Subject to unrestricted-status confirmation |
| Portfolio investments: FVNI | 100 S | Potential excess asset |
| Portfolio investments: FVOCI | 673 S | Potential excess asset |
| **Total identified potential excess assets** | **1,331 D** | Before liquidity, tax or control discounts |
| Defined-benefit pension surplus | 1,486 S | Excluded: not treated as freely distributable cash |

The **C$750 million operating-cash floor is a judgment**. It is close to the C$723 million five-year cash minimum, below the C$869 million median, and equals 3.72% of TTM revenue or approximately 13.6 days of revenue. Historical year-end cash was C$723 million, C$974 million, C$864 million, C$869 million and C$2.621 billion from 2021 through 2025.

No separately quantified restricted or trapped component of the cash balance was located. Therefore, C$558 million is only **potential** excess cash; confirmation of unrestricted legal availability is still required. The C$773 million investment portfolio likewise requires instrument-level liquidity and tax analysis before being valued at par.

Source: Q3 2026 balance sheet and investment/pension notes [S3].

### Debt and maturities

| Debt item at September 30, 2026 | Amount |
|---|---:|
| Short-term borrowings | 1,576 S |
| Long-term notes and other debt, excluding leases | 26,546 S |
| Lease liabilities | 3,238 S |
| **Gross interest-bearing debt** | **31,360 D** |
| Company-defined net debt | 25,981 S |

The company-defined net-debt measure is not combined with the separately valued excess assets because that would risk counting cash twice.

| Contractual principal maturity | Amount |
|---|---:|
| Remainder of 2026 | 1,363 S |
| 2027 | 2,491 S |
| 2028 | 2,422 S |
| 2029 | 1,795 S |
| 2030 | 1,934 S |
| 2031–2035 | 6,951 S |
| Thereafter | 12,140 S |
| **Total scheduled principal cash outflows** | **29,096 D** |

Short-term borrowings include approximately C$920 million under the receivables securitization facility, whose committed term extends to May 2027, and C$650 million of bank-facility borrowing maturing in June 2027. Carrying amounts and contractual principal outflows differ because the debt table includes separate lease, discount and other measurement components [S3].

Net debt to adjusted EBITDA was 3.6× at Q3 2026. Management’s goal is no more than 3.0× by the end of 2028. The maturity tail is long, but the 2027 funding concentration and leverage make refinancing cost and asset-sale execution material.

### Shares

| Share input | Millions |
|---|---:|
| Common shares issued at September 30, 2026 | 1,590.000 S |
| Non-vested restricted/performance share units at one reported unit each | 22.920326 S/J |
| **Best-supported diluted base** | **1,612.920326 D/J** |
| Options outstanding | 3.523612 S |
| All-award upper bound, before treasury-stock adjustment | 1,616.443938 D |

The **1,612.920 million** count is the best-supported valuation-date base: issued shares plus all disclosed non-vested units at one share each. Performance units can ultimately settle above or below one-for-one. Options have a C$20.69 weighted-average exercise price; calculating their treasury-stock dilution would require the market quote, which this policy excludes. The all-award number is therefore an upper bound, not the selected count.

The 9M2026 GAAP diluted weighted average of 1,575 million excluded potentially dilutive awards because TELUS reported a net loss, making it less suitable for a forward per-share denominator [S3].

## Company investigation

### Business model and owner-cash drivers

#### TTech

TTech sells mobile connectivity and equipment; internet, IP, television and home-security services; business networking, cloud and security services; and agriculture and consumer-goods software. Customers include Canadian consumers, businesses and public-sector organizations.

Mobile and fixed-service revenue is driven by customer count, recurring prices, usage, bundles, churn and promotional activity. Equipment is generally recognized on delivery, while recurring services are recognized as supplied. Multiple-element contracts allocate consideration across equipment and service obligations. Customers can change service features, creating variable consideration, and most bills are payable within roughly 30 days [S2, S3].

Principal owner-cash drivers are:

- Mobile and fixed ARPU, churn and net additions.
- Direct network contribution after equipment, content, roaming and support costs.
- Fibre, wireless, spectrum and maintenance capex.
- Device financing, receivables and other working-capital timing.
- Network depreciation.
- Interest expense and refinancing caused by the debt load.

#### TELUS Health

TELUS Health supplies electronic medical records, pharmacy and provider software, benefits administration, employee and family assistance, virtual and in-person care and payer/employer services. Customers include employers, insurers, governments, healthcare professionals, pharmacies and consumers.

Revenue includes recurring software and administration fees, per-member or per-service arrangements and clinical services. Direct expense includes counsellors, clinicians, implementation staff, software delivery and support. Owner cash depends on contract renewals, utilization, clinical labor, platform integration and the return earned on acquired goodwill and intangibles [S2].

#### TELUS Digital

TELUS Digital provides customer-experience management, digital engineering, AI/data services, trust-and-safety work and related transformation services. Pricing is commonly by productive hour, transaction, time and materials, or negotiated contract.

Contracts may run three to five years, but many clients can terminate for convenience with limited notice and no material penalty. Therefore, nominal contract length does not equal protected backlog. The parent MSA provides a minimum annual amount subject to adjustment, but that revenue is intercompany from the consolidated owner’s perspective [S9].

Owner cash depends on billable volumes, wage and delivery-center costs, utilization, automation, client concentration and renewals.

### Industry structure and competitors

Canadian telecommunications remains concentrated, but the direction is toward more regional competition:

- CRTC identifies Bell, Rogers and TELUS as the Big Three.
- The Big Three account for more than 90% of wireless EBITDA.
- Three companies also account for more than 90% of wireline EBITDA.
- Fixed and mobile services together represented 84% of sector revenue in 2024.
- Slightly more than half of 2024 net mobile additions went to operators outside the Big Three.
- Wholesale fibre regulation, regional expansion and LEO satellite services increase access and substitution pressure [S11].

Main TTech rivals are Rogers, Bell, Quebecor/Videotron/Freedom, SaskTel, Eastlink, Cogeco and TekSavvy, plus Starlink and prospective satellite alternatives in less dense locations.

A reproducible Q3 2026 phone-base comparison—not an official national market-share calculation—is:

| Incumbent | Reported phone base | Share of these three bases |
|---|---:|---:|
| Rogers | 12.285 million S | 37.07% D |
| Bell | 10.434 million S | 31.49% D |
| TELUS | 10.419 million S | 31.44% D |
| **Total** | **33.138 million D** | **100.00%** |

Rogers reported wireless adjusted EBITDA margin of about 68%, C$55.22 ARPU and 17,000 net phone additions. Bell reported 53,689 net phone additions, including 24,110 postpaid, and 1.39% blended churn. TELUS reported C$57.22 mobile-phone ARPU, 1.01% churn and 84,000 net additions [S3, S16, S17]. Differences in definitions, flanker brands and wholesale customers prevent treating those bases as national shares.

Quebecor reported 4.621 million mobile lines, 136,700 quarterly net additions and 7.5% telecom adjusted-EBITDA growth on 4.2% revenue growth, evidence that the regional challenger is gaining scale [S18].

TELUS Health competes across fragmented submarkets. Named rivals include Omnimed, Familiprix and MEDFAR in health records/pharmacy; Dialogue, Maple and CloudMD in virtual care; ComPsych and Magellan in employee services; and Alight, WTW, Fidelity, Conduent, Aon and Mercer in benefits administration [S2]. No reliable primary-source total-market shares were found because these firms report different products and customer bases.

TELUS Digital competes with Endava, EPAM and Globant; Accenture, Cognizant, Infosys, Tata Consultancy Services and CGI; Concentrix, TaskUs, Teleperformance and TTEC; and clients’ in-house teams [S2, S9]. Customized contracts make a comparable market-share denominator unavailable.

### Customers and bargaining power

TTech reports a diverse consumer and business receivables base, with no material individual-customer concentration disclosed. Customer bargaining power is nevertheless meaningful because number portability, eSIM, promotional pricing, regional carriers and CRTC switching protections reduce friction.

TELUS Digital’s concentration is materially higher. At June 30, 2025, its ten largest clients accounted for 67% of revenue, TELUS for 26.1% and Google for 11.6% [S10]. The parent MSA runs through January 2031 and provides a US$200 million annual minimum subject to adjustment, but specified work can be reduced, delayed or terminated. Other client contracts generally do not contain comparable minimum commitments [S9].

TELUS Health does not disclose a comparable top-customer concentration. Large employers, payers and governments can negotiate price and service terms. Reported lives served were 154.5 million at Q3 2026, down 6.1 million year over year, but acquisitions and definition changes reduce comparability [S4].

### Suppliers and counterparties

Important suppliers include Amazon, Apple, Cisco, Ericsson, Google, Microsoft, Nokia and Samsung. TELUS discloses that some equipment and services have a limited supplier set, with lead times ranging from four to six months and, for some items, as long as eleven months. Vendors can influence prices, allocation and delivery [S2].

The multi-vendor 5G approach using Ericsson, Nokia and Samsung reduces single-vendor dependence but does not eliminate concentrated supplier power. Content rights are another exposure because some suppliers are owned by competing communications groups.

Bell–TELUS network sharing lowers duplicated infrastructure requirements but creates a counterparty dependency. Spectrum and municipal/provincial access permissions are scarce legal inputs rather than ordinary commodities.

### Unit economics and capital intensity

FY2025 segment proxies are:

| Segment | Revenue | Adjusted EBITDA | EBITDA margin | Capex | Capex / revenue | EBITDA less capex |
|---|---:|---:|---:|---:|---:|---:|
| TTech | 15,614 | 6,575 | 42.11% D | 2,225 | 14.25% D | 4,350 D |
| TELUS Health | 2,060 | 354 | 17.18% D | 243 | 11.80% D | 111 D |
| TELUS Digital | 3,882 | 504 | 12.98% D | 171 | 4.40% D | 333 D |

These figures are before interest, tax and unallocated amounts and are not owner cash or returns on invested capital.

TELUS also disclosed these direct-contribution proxies:

| Business unit | Revenue | Direct contribution | Direct-contribution margin |
|---|---:|---:|---:|
| TTech mobile | 9,131 | 6,074 | 66.52% D |
| TTech fixed | 6,313 | 4,386 | 69.48% D |
| TELUS Health | 2,041 | 1,071 | 52.47% D |

Direct contribution excludes substantial network depreciation, corporate costs, interest and tax. The measure is useful for understanding variable economics but overstates the return to common equity.

No reliable segment ROIC can be calculated because TELUS does not disclose a complete segment capital allocation, including goodwill, working capital and shared network assets. TELUS Digital also lacks one standardized “unit”: contracts can be based on hours, transactions, projects or outcomes.

### Management and capital allocation

Victor Dodig became President and CEO on July 1, 2026 after serving as a TELUS director and previously leading CIBC. He succeeded Darren Entwistle after approximately 26 years. Gopi Chande is CFO and previously held financial leadership roles at TELUS Health and TELUS Digital [S20, S21]. The new CEO/CFO combination has a limited public operating record in its present roles.

Capital allocation evidence is mixed:

- FY2025 CFO was C$4.866 billion and capex additions C$2.566 billion, leaving C$2.300 billion before dividends and other reinvestment.
- Dividends declared were C$2.532 billion, or **110.09%** of CFO less capex.
- Net cash dividends were C$1.656 billion, 75% of company-defined C$2.208 billion free cash flow, because the DRIP funded a substantial portion in shares.
- The DRIP issued approximately 42 million shares for C$861 million in 2025.
- Issued shares rose from roughly 1.504 billion at FY2024 to 1.549 billion at FY2025 and 1.590 billion by September 2026 [S2, S3].

Important acquisitions included LifeWorks for approximately C$2.2 billion in 2022, Workplace Options in 2025, GTCR’s interest in TELUS Digital and the remaining public TELUS Digital shares. Workplace Options contributed approximately C$132 million of revenue and a C$40 million net loss during its first eight months [S2].

The C$500 million Digital impairment in 2025, further C$2.135 billion Digital impairment in 2026 and C$800 million Health impairment are concrete evidence that acquisition and growth assumptions exceeded subsequent recoverable-value estimates.

In July 2026, TELUS reduced its annualized common dividend to C$0.75, from approximately C$1.6736, ended the DRIP discount, targeted C$2.7 billion of cash savings through 2028 and began reviewing assets including Health and real estate [S22]. These are deleveraging actions, not evidence that the leverage problem has already been resolved.

### Governance, ownership and incentives

The March 2026 information circular reported 1,561,348,884 shares outstanding, one vote per share and no known shareholder owning 5% or more. Canadian ownership rules require at least two-thirds Canadian ownership of the parent and 80% Canadian ownership of the operating carrier [S8].

The executive plan disclosed before the CEO transition placed most target compensation at risk. Performance-contingent share units used relative total shareholder return, customer connections and company free cash flow, each at one-third weight, with a three-year measurement period and possible 0%–200% payout. Beginning with 2026 awards, the performance-contingent portion was scheduled to rise to 60%. Share-ownership guidelines were seven times salary for the CEO and three times for other executive leadership [S8].

The customer-connection metric can reward subscriber loading that is not necessarily high-return; free cash flow and relative TSR partially counterbalance that risk. The next circular is needed to establish the new CEO’s finalized long-term package.

Deloitte has audited TELUS since 2002. It issued an unqualified FY2025 opinion and reported effective internal control over financial reporting, with no material weakness. Newly acquired Workplace Options was excluded from the first-year control assessment under the permitted acquisition accommodation [S2].

Related-party matters include the TELUS Digital parent MSA, pension-administration arrangements and real-estate/joint-venture transactions. The corporate-governance committee oversees related-party dealings [S2, S8, S9].

### Litigation and regulation

#### Litigation

TELUS’s Q3 2026 filing identifies several proceedings [S3]:

- A system-access-fee action was dismissed for delay; the plaintiff appealed.
- An Ontario per-minute-billing class was certified, with summary-judgment proceedings scheduled for February 1–19, 2027.
- A 911-fee proceeding has been dormant since 2016.
- Public Mobile proceedings in Quebec were discontinued, while an Ontario matter was dormant or moving toward discontinuance.

TELUS states that outcomes can differ materially from recorded estimates, but it does not provide enough information to quantify a reliable exposure. No amount is assigned here.

#### Telecom regulation

Material current rules include:

- CRTC Telecom Order 2026-77 established final wholesale FTTP rates and terms effective April 24, 2026 [S12].
- CRTC Decision 2026-29 required Bell and TELUS to disclose all FTTP locations to Quebecor and Rogers; CRTC did not impose an administrative monetary penalty [S13].
- Telecom and Broadcasting Regulatory Policy 2026-43 prohibits activation and plan-modification fees and permits cancellation without charge where no subsidized device balance remains, effective June 12, 2026 [S14].
- The mandatory MVNO framework currently ends on May 9, 2030 [S15].
- Spectrum licences carry ISED conditions, Canadian-ownership requirements and periodic renewal exposure.

These measures can reduce switching costs and transfer part of the fibre network’s economics to wholesale competitors, while potentially generating incremental wholesale volume. The net economic effect has not yet been disclosed.

TELUS Health and Digital are also exposed to Canadian and provincial privacy and health-information laws, GDPR and other international data requirements, employment regulation, online-content rules and sector-specific professional licensing. No exclusive approval or reimbursement position was identified.

### Outside evidence and contrary leads

Outside sources were used only to identify issues and were checked against primary evidence where possible:

- CCTS reported that Rogers/Shaw represented 27% of accepted complaints, TELUS 21% and Bell 17%. TELUS complaints rose 78%, the largest provider increase [S19]. Complaint share is not subscriber-adjusted, so it does not prove inferior underlying service, but it identifies billing and support as a material issue.
- A current Reddit billing thread reports confusing bills and support escalation [S23]. It is anecdotal and unverified; it reinforces the complaint topic but does not determine any assumption.
- Glassdoor displayed a 3.5/5 rating, 57% recommendation rate and 3.0/5 senior-management score, with reviews mentioning layoffs and workload [S24]. Reviews are self-selected. The primary filings confirm unusually high restructuring activity, but not a causal culture or productivity conclusion.
- Investor commentary frequently focuses on leverage and dividend sustainability. Primary filings confirmed elevated leverage and the July 2026 dividend reduction [S3, S22]. No analyst rating, price target, estimate, consensus figure or market quote entered this research.

## Source register

All links were retrieved or last checked on **2026-11-15 at 03:01 CT**.

- **[S1] TELUS Corporation**, [FY2025 Annual Report on Form 40-F](https://www.sec.gov/Archives/edgar/data/868675/000110465926013854/tu-20251231x40f.htm), cover page: legal name, jurisdiction, Common Shares and NYSE symbol TU.
- **[S2] TELUS Corporation**, [2025 Annual Report, Exhibit 99.4](https://www.sec.gov/Archives/edgar/data/868675/000110465926013854/tu-20251231xex99d4.htm), consolidated income and cash-flow statements; MD&A §§4–5 and §10.13; Notes 5, 14, 18, 28 and 31; segment-information, restructuring, financing, related-party and capital-expenditure tables.
- **[S3] TELUS Corporation**, [Interim Consolidated Financial Statements, September 30, 2026](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm), pp. 1–5; Note 5 pp. 22–24; Note 14 pp. 31–33; Note 16 pp. 36–37; Note 18 pp. 38–40; Note 22 p. 43; Note 26 pp. 46–51; Notes 28–29 pp. 52–55; Note 31 pp. 57–60.
- **[S4] TELUS Corporation**, [Q3 2026 MD&A](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-2.htm), “2026 targets,” operating indicators, TELUS Health lives served, leverage and liquidity sections.
- **[S5] TELUS Corporation**, [Q3 2026 Results Release](https://www.sec.gov/Archives/edgar/data/868675/000110465926123586/tm2624784d2_ex99-1.htm), pp. 5–7, 2026 targets and restructuring plan.
- **[S6] TELUS Corporation**, [2024 Annual Report, Exhibit 99.4](https://www.sec.gov/Archives/edgar/data/868675/000110465925012533/tu-20241231xex99d4.htm), consolidated statements; cash-flow comparison; restructuring, real-estate and financing notes; capital-expenditure table.
- **[S7] TELUS Corporation**, [2022 Annual Report, Exhibit 99.4](https://www.sec.gov/Archives/edgar/data/868675/000110465923014893/tu-20221231xex99d4.htm), 2021–2022 consolidated statements; LifeWorks acquisition, financing, restructuring and capital-expenditure notes.
- **[S8] TELUS Corporation**, [2026 Information Circular](https://www.sec.gov/Archives/edgar/data/868675/000110465926039250/tm2610149d1_ex99-1.htm), pp. 9 and 16–17, voting/ownership; pp. 81, 89, 93–94, 105 and 116, incentive design and ownership guidelines.
- **[S9] TELUS International (Cda) Inc.**, [2024 Form 20-F](https://www.sec.gov/Archives/edgar/data/1825155/000162828025005299/tixt-20241231.htm), Item 3.D pp. 16–17, customer and contract risk; Item 4.B, business model and competition; Note 22, TELUS MSA.
- **[S10] TELUS Digital**, [Q2 2025 MD&A, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1825155/000162828025037135/q22025exhibit992.htm), p. 6, top-ten, TELUS and Google revenue concentration.
- **[S11] Canadian Radio-television and Telecommunications Commission**, [Communications Market Report 2026](https://crtc.gc.ca/eng/publications/reports/policymonitoring/2026/ctmr.htm), §§2, 4 and 5, industry revenue, concentration, mobile additions, ARPU, broadband and satellite competition.
- **[S12] CRTC**, [Telecom Order CRTC 2026-77](https://crtc.gc.ca/eng/archive/2026/2026-77.htm), final FTTP wholesale access rates and April 24, 2026 effective date.
- **[S13] CRTC**, [Telecom Decision CRTC 2026-29](https://crtc.gc.ca/eng/archive/2026/2026-29.htm), §§6–30, FTTP location disclosure and administrative-penalty determination.
- **[S14] CRTC**, [Telecom and Broadcasting Regulatory Policy CRTC 2026-43](https://crtc.gc.ca/eng/archive/2026/2026-43.htm), summary and §§38–42, activation/modification fees and cancellation rules.
- **[S15] CRTC**, [October 13, 2026 MVNO framework letter](https://crtc.gc.ca/eng/archive/2026/lt261013b.htm), framework end date of May 9, 2030.
- **[S16] Rogers Communications**, [Q3 2026 Supplemental Information](https://www.sec.gov/Archives/edgar/data/733099/000073309926000019/rci-09302026xexhibit993.htm), wireless operating-statistics table: phone subscribers, ARPU, additions and adjusted EBITDA margin.
- **[S17] BCE Inc.**, [Q3 2026 MD&A](https://www.sec.gov/Archives/edgar/data/718940/000071894026000014/a2026-q3xmda.htm), Bell CTS operating-statistics table: mobile-phone base, additions and churn.
- **[S18] Quebecor Inc.**, [Third-quarter 2026 consolidated results](https://www.quebecor.com/en/-/quebecor-inc-reports-consolidated-results-for-third-quarter-2026-1439), Telecommunications segment highlights: mobile lines, net additions, revenue and adjusted EBITDA.
- **[S19] Commission for Complaints for Telecom-television Services**, [“Telecom and TV complaints continue to rise across Canada,” Annual Report release](https://www.ccts-cprst.ca/telecom-and-tv-complaints-continue-to-rise-across-canada-ccts-annual-report/), provider complaint shares and year-over-year changes.
- **[S20] TELUS Corporation**, [“Victor Dodig begins tenure as President and CEO of TELUS”](https://www.telus.com/en/about/news-and-events/media-releases/victor-dodig-begins-tenure-as-president-and-ceo-of-telus), executive transition and prior experience.
- **[S21] TELUS Corporation**, [Gopi Chande leadership biography](https://www.telus.com/en/about/leadership-team/gopi-chande), current position and prior TELUS roles.
- **[S22] TELUS Corporation**, [Q2 2026 capital-allocation and dividend announcement](https://www.sec.gov/Archives/edgar/data/868675/000110465926088975/tm2615221d2_ex99-1.htm), dividend reset, DRIP change, leverage target, cash-savings target and asset reviews.
- **[S23] Reddit, r/telus**, [“TELUS bills are a nightmare”](https://www.reddit.com/r/telus/comments/1vk24x4/telus_bills_are_a_nightmare/), customer anecdote; treated as an unverified lead only.
- **[S24] Glassdoor**, [TELUS employee reviews](https://static.glassdoor.ca/Reviews/TELUS-Reviews-E8006.htm?filter.searchCategory=MANAGEMENT), displayed aggregate rating and management-review excerpts; self-selected outside evidence.

The decisive research findings are that TELUS retains genuine spectrum and installed-network barriers, but customer captivity is mostly time-limited; regional and regulated-access competition is increasing; leverage and acquisition impairments are material; and the largest unresolved valuation inputs are the durability of TTech economics, Digital’s external demand after AI disruption, and the cash return ultimately realized from TELUS Health.