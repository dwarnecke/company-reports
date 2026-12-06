# Aurora Innovation, Inc. (NASDAQ: AUR) — research stage

## Scope, date and evidence convention

Valuation date: **November 11, 2026**, obtained with PowerShell `Get-Date` at 16:56 CST.

Security: **Aurora Innovation, Inc. Class A common stock**, par value $0.00001, listed on the Nasdaq Stock Market under **AUR**. Class B is unlisted, has ten votes per share versus one for Class A, converts one-for-one into Class A, and has the same dividend and liquidation rights. The later per-share valuation should therefore use the economics of all Class A and B shares while reporting value for the traded Class A security. [P1, P2]

I read the 2021–2025 Forms 10-K and the latest Form 10-Q for the nine months ended September 30, 2026. No market quote, analyst target, consensus forecast or reverse DCF was used.

Notation:

- **[S]** sourced fact.
- **[D]** derived from cited inputs.
- **[J]** analytical judgment.
- Dollar amounts are millions unless stated otherwise.

The calculations are reproduced in [01-research-calculations.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261111T225602Z-c458/workings/01-research-calculations.ps1).

## Baseline financial inputs

### Trailing twelve months

The TTM period is October 1, 2025 through September 30, 2026, calculated as FY2025 + 9M2026 − 9M2025. The filing figures and results appear in the required Baseline table at the end.

Principal results:

- Revenue was **$7 [D]**, against cost of revenue of **$27 [D]**, producing a **$20 gross loss [D]** and **−285.7% gross margin [D]**.
- Net loss attributable economically to common was **$933 [D]**.
- D&A was **$31 [D]**, capex **$100 [D]**, and working-capital investment **−$18 [D]**, meaning working capital released $18 of cash.
- SBC expense was **$208 [D]**. It remains inside net income and is not added back.
- There was no funded-debt borrowing or repayment.

The unnormalized owner-cash-flow bridge required by the policy is:

`−$933 net income + $31 D&A − $100 capex − (−$18 working-capital investment) − $0 other identified reinvestment + $0 net borrowing = −$984 [D]`.

This is not normalized for the derivative gain or other possible one-offs and is not a forecast. [P1, P2]

Working-capital investment is defined here as the negative of the cash-flow contribution from changes in other current/non-current assets and liabilities, excluding operating-lease liabilities because leases are analyzed separately.

### Five-year history

| Fiscal year | Revenue | Net loss | Commercial gross margin | Operating margin | D&A; % revenue | Capex; % revenue | WC investment; % revenue | SBC; % revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $82 [S] | $(755) [S] | NM—collaboration revenue | −891.5% [D] | $16; 19.5% [S/D] | $48; 58.5% [S/D] | $84; 102.4% [D] | $220; 268.3% [S/D] |
| 2022 | $68 [S] | $(1,723) [S] | NM—collaboration revenue | −2,723.5% [D] | $22; 32.4% [S/D] | $15; 22.1% [S/D] | $(37); −54.4% [D] | $156; 229.4% [S/D] |
| 2023 | $0 [S] | $(796) [S] | NM | NM | $21; NM [S] | $15; NM [S] | $(23); NM [D] | $160; NM [S] |
| 2024 | $0 [S] | $(748) [S] | NM | NM | $21; NM [S] | $34; NM [S] | $25; NM [D] | $144; NM [S] |
| 2025 | $3 [S] | $(816) [S] | −466.7% [D] | −30,033.3% [D] | $30; 1,000.0% [S/D] | $31; 1,033.3% [S/D] | $(58); −1,933.3% [D] | $188; 6,266.7% [S/D] |

Sources: [P2–P6]. The revenue ratios are arithmetically correct but economically poor forecasting anchors: 2021–2022 revenue was a Toyota collaboration, 2023–2024 had no revenue, and recurring transportation revenue began only in the second quarter of 2025.

Aurora has one operating and reportable segment: autonomous-vehicle technology and transportation services. There are therefore no separate segment margins to reconcile. [P2]

### Current guidance and an important revision

Aurora currently guides to:

- approximately **$9 [S-guidance]** of FY2026 revenue;
- approximately **$250 [S-guidance]** of fourth-quarter cash use;
- a production rate of **20 trucks per week [S-guidance]** by early December 2026;
- more than **200 trucks [S-guidance]** by the end of February 2027; and
- more than **1,000 driverless trucks in operation [S-guidance]** by the end of 2027. [P7]

The latest revenue guidance implies approximately **$3 of Q4 revenue [D]** after $6 in the first nine months.

This is a material revision. In February and May 2026, management guided to $14–$16 of 2026 revenue and more than 200 trucks by year-end. The revenue midpoint has therefore fallen **40% [D]**, and the 200-truck milestone moved approximately two months. Management attributes the production delay to material availability, component quality and end-of-line testing problems. [P7, P8, O1]

### Non-recurring and normalization items

| Period | Item | Amount and accounting location | Research treatment |
|---|---|---|---|
| 2021 | Derivative-liability fair-value expense | $20 expense [S], change in fair value of derivative liabilities | Non-operating and noncash; remove when later normalizing earnings. |
| 2021 | Public-transaction costs | Approximately $5 expense [S] | Non-recurring transaction expense. |
| 2021 | Disposal/intangible charges | Approximately $5 other expense [S], including $3.3 disposal loss and $1.7 intangible impairment | Non-recurring. |
| 2021 | Noncash severance | $8 cash-flow reconciliation adjustment [S] | Non-recurring employment charge. |
| 2021 | Deferred-tax valuation adjustment | $(5) cash-flow reconciliation adjustment [S] | Tax-accounting item, not operating reinvestment. |
| 2022 | Goodwill impairment | $1,114 operating expense [S] | Full goodwill carrying amount written off; noncash and the principal reason for the unusually large 2022 operating loss. |
| 2022 | Derivative-liability fair-value gain | $114 gain [S] | Non-operating and noncash. |
| 2023 | Derivative-liability fair-value expense | $20 expense [S] | Non-operating and noncash. |
| 2024 | Derivative-liability fair-value expense | $24 expense [S] | Non-operating and noncash. |
| 2025 | Derivative-liability fair-value gain | $29 gain [S] | Non-operating and noncash. |
| 2025 | Employee bonus settled in RSUs | $55 reduction in current liabilities [S] | Explains part of the unusually large 2025 working-capital release; the filing does not locate the settlement precisely enough to determine how much remains in TTM working capital. |
| TTM | Derivative-liability fair-value gain | $13 gain [D] = $29 FY25 − $4 9M26 loss − $12 9M25 gain | Remove in later normalization, subject to tax treatment. |
| 9M2026 | “Other operating activities” | $(9) cash-flow reconciliation adjustment [S] | Nature is not separately explained; unresolved for normalization. |

No material restructuring, settlement, disposal gain or long-lived-asset impairment was identified in 2023–2025. The company reports no material current legal loss contingency. [P1–P6]

## Balance sheet, debt and shares

### Liquidity and excess assets

At September 30, 2026:

- Cash and equivalents: **$141 [S]**.
- Short-term investments: **$893 [S]**.
- Unrestricted liquid assets: **$1,034 [D]**.
- Restricted cash: **$17 [S]**, excluded from excess assets.
- Funded debt: **$0 [D]**; the complete balance sheet contains no borrowing.
- Operating-lease liabilities: **$80 [S]**, comprising $10 current and $70 long-term.
- Derivative liabilities: **$23 [S]**. [P1]

I use a **$300 minimum operating-liquidity balance [J]**, approximately one quarter of current guided cash use plus a buffer. That gives **$734 of excess liquidity [D]**. This is an enterprise-to-equity bridge judgment, not a claim that $734 is currently distributable: Aurora remains loss-making, is scaling hardware production and says it will need opportunistic additional capital. Every $100 change in the minimum balance changes excess assets by $100.

Aurora has no debt maturities. Its December 2025 operating-lease payment schedule was $24 in 2026, $21 in 2027, $19 in 2028, $19 in 2029, $12 in 2030 and $19 thereafter, totaling $114 before $30 of imputed interest and an $84 recorded liability. [P2]

### Diluted share count

The latest cover page reports **1,730,329,427 Class A shares** and **290,118,430 Class B shares** outstanding on October 21, 2026, or **2,020.447857 million [D]** total. At September 30, potentially dilutive securities comprised 109 million RSUs, 77 million options, 21 million public/private warrants and 5 million earnout shares. The warrants expired unexercised on November 3, 2026 and are excluded. [P1]

The best-supported conservative valuation-date denominator is therefore **2,211.447857 million shares [D]**: October 21 common shares + 109 million RSUs + 77 million options + 5 million earnout shares. It is a gross-dilution count rather than a treasury-stock-method count and may modestly double-count awards that vested between September 30 and October 21; the filing does not provide a post-quarter award roll-forward. It also does not assume option exercise proceeds or use the prohibited market quote.

## Company investigation

### Business model and owner-cash-flow drivers

The Aurora Driver is a Level 4 hardware, software and data platform intended to perform the complete driving task within a defined operational design domain. Trucking is the current commercial focus; passenger mobility with Uber/Toyota remains a future application. [P2]

Aurora has two commercial structures:

1. **Transportation as a Service (TaaS).** Aurora owns or leases trucks and hardware, provides transportation, and generally recognizes revenue as freight moves. Customer agreements establish per-mile or comparable pricing, contain one combined transportation performance obligation, and generally have 30-day payment terms. Aurora bears truck, fuel, terminal, insurance, telecommunications, maintenance, support, hardware-depreciation and intangible-amortization costs.

2. **Driver as a Service (DaaS).** The fleet customer is intended to buy and operate the truck and pay Aurora a recurring per-mile subscription for the Aurora Driver and supporting services. AUMOVIO is intended to manufacture and supply hardware under a per-mile Hardware-as-a-Service arrangement. This structure is intended to reduce Aurora’s truck and hardware capital requirements, but mature DaaS revenue and cost data do not yet exist. [P1, P2]

The few operating drivers that matter are:

- commercial driverless miles × realized revenue per mile;
- deployed trucks, utilization and the number of commercially usable routes;
- hardware/service gross cost per mile, including remote and roadside support;
- the rate at which customers rather than Aurora fund trucks and hardware;
- hardware lifetime, reliability, maintenance and insurance;
- ongoing R&D, SBC and corporate spending;
- capex during the TaaS-to-DaaS transition; and
- further equity financing and dilution before positive owner cash flow.

### Customers and contracts

Aurora launched recurring driverless transportation in April 2025 with Hirschbach and Uber Freight and has since named Value Truck, McLane, Detmar and Charger Logistics among customers or prospective customers. It reported more than 500,000 commercial driverless miles and 100% on-time delivery since launch as of September 2026; these are company-reported operating measures, not independently audited safety or profitability measures. [P7]

Charger’s plan to own and operate 500 trucks in 2027–2028 is a non-binding memorandum of understanding, described by Aurora as representing possible revenue in the “hundreds of millions.” Hirschbach also has a 500-truck intention. Neither establishes an enforceable order, price, cancellation protection or minimum utilization in the public record. [P7, P8]

Customer concentration percentages are not disclosed. With only $7 of TTM revenue, the named-customer roster does not demonstrate diversified economic demand. Customers retain substantial bargaining power because they can continue using human-driven freight, delay autonomous adoption or negotiate among Aurora, Kodiak, Torc, PlusAI, Waabi and other systems.

### Suppliers, OEMs and channel partners

Important relationships include:

- PACCAR/Peterbilt/Kenworth for truck-platform integration and service;
- Volvo Autonomous Solutions for the Volvo VNL Autonomous;
- International/Roush for current upfitted trucks;
- AUMOVIO for future industrialized hardware;
- Uber for freight/customer access and acquired data;
- Toyota and Denso for passenger-vehicle work. [P2, P7]

Aurora depends on single- or limited-source GPUs, lidar, radar and electronic-control components. Its latest production miss demonstrates that component quality, availability and end-of-line testing are current constraints rather than boilerplate risks. [P1, P7]

The AUMOVIO agreement contains limited bilateral exclusivity periods, component and per-mile purchase commitments, early-termination provisions and a March 31, 2031 contractual end date. It could reduce Aurora’s capital burden, but it also concentrates industrialization risk in one supplier. [P2]

### Unit economics and returns on capital

Unit economics are not yet established:

- TTM revenue of $7 against $27 of cost of revenue gives a **$20 gross loss and −285.7% gross margin [D]**.
- Q3 2026 revenue of $3 against $8 of cost of revenue gives a **$5 gross loss and −166.7% gross margin [D]**.
- TTM capex was **$100 [D]**; vehicle-related PP&E rose materially as the TaaS fleet was built.
- Aurora has not disclosed realized revenue per driverless mile, gross cost per mile, remote-assistance sessions per mile, roadside-support cost, hardware life, customer savings, or a cohort contribution margin.
- Dividing reported revenue by 500,000 driverless miles would be invalid because the revenue and mileage periods do not match and revenue includes services beyond the disclosed cumulative driverless-mile cohort.

Return on invested capital is therefore negative and not meaningfully measurable at a steady-state unit level. The central open issue is whether DaaS removes enough truck, hardware and support capital to produce attractive per-mile owner cash flow.

### Industry structure and competitors

The autonomy-stack market has no reliable current market-share series: companies use different domains, deployment definitions and revenue sources, and most have negligible commercial revenue. OEM truck shares are observable and matter because factory integration and dealer/service coverage determine access.

In 2025:

- PACCAR held **29.9% [S]** of U.S./Canadian Class 8 retail sales.
- Volvo held **8.4% [S]** and Mack **8.0% [S]** of North American heavy-duty sales.
- Aurora’s announced PACCAR and Volvo/Mack relationships therefore touch OEMs representing approximately **46.3% [D]** of comparable 2025 heavy-truck sales, but the relationships are not demonstrated to be exclusive. [P16, P17]

Principal trucking competitors include:

- **Kodiak:** deployed customer-owned driverless trucks with Atlas in December 2024 and reported 35 driverless trucks by June 2026. Its 2025 revenue was $3.8, operating loss $112.6 and operating cash use $94.4. Forty-six percent of revenue was DaaS, but defense and freight activity make direct comparison imperfect. Kodiak demonstrates that Aurora does not have exclusive possession of either paid driverless operations or the customer-owned DaaS model. [P15]
- **Torc/Daimler Truck:** a captive OEM-backed stack in product validation, targeting U.S. commercialization in 2027 on an autonomous-ready Freightliner Cascadia. Daimler supplies manufacturing, service and balance-sheet support. [P18]
- **PlusAI:** working with TRATON, International, IVECO and Hyundai and targeting factory-built deployment from 2027. Its SEC filing says significant operating losses are expected until scale and commercialization may take longer or fail. [P19]
- **Waabi and Stack AV:** privately financed competitors developing long-haul systems, with no comparable audited unit economics publicly available.
- Broader substitutes include continued human driving, advanced driver assistance and rail/intermodal freight.

The industry therefore combines capital-intensive software development with OEM-controlled manufacturing and service channels. Entry requires safety validation, redundant vehicles, regulatory compliance and capital, but the number of credible well-funded entrants shows that these requirements have not created an efficient-scale moat for Aurora.

### Management and capital allocation

Chris Urmson, co-founder and CEO, previously led Google’s self-driving project. Ossa Fisher is president and David Maday CFO. The co-founder and technical background is relevant capability, but capability is not itself a moat. [P2, P9]

Management’s record is mixed:

- It achieved commercial driverless launch in April 2025.
- The launch had previously moved from year-end 2024 to April 2025.
- The 2026 revenue and fleet-production targets were subsequently reduced or delayed.
- The company has nevertheless expanded routes and reported 500,000 commercial driverless miles without a person behind the wheel. [P7, O2]

Capital allocation has overwhelmingly funded R&D and operating losses:

- R&D expense was $697, $677, $716, $676 and $745 in 2021–2025. [P2–P6]
- The Uber ATG and earlier technology acquisitions produced valuable technology and intangibles, but the entire **$1,114 goodwill balance was impaired in 2022 [S]**. Acquired intangible assets of $617 remained at September 2026.
- Gross financing proceeds from the 2021 public transaction through 9M2026 were approximately **$4,099 [D]**, including $2,546 raised from 2023 through 9M2026.
- Common shares increased from about 1,123 million in December 2021 to 2,015 million in September 2026, an increase of **892 million or 79.4% [D]**.
- Aurora has paid no dividend, repurchased no material shares and incurred no funded debt. [P1–P6]

Executive compensation is primarily salary, annual milestone bonuses and long-term equity. The compensation committee considers launch, customer value, scaling and financial-strength milestones. This creates equity alignment but also substantial dilution, and annual milestone scoring remains partly discretionary. [P9]

### Governance and ownership

Chris Urmson beneficially controlled approximately **29.9% [S]** of total voting power in the 2026 proxy. All directors and executive officers together controlled approximately **30.5% [S]**. Other significant holders included Uber, T. Rowe Price, Amazon, Index Ventures and co-founders Drew Bagnell and Sterling Anderson. [P9]

The dual-class structure protects founder control beyond economic ownership and reduces the ability of Class A investors to change the board.

Related-party transactions disclosed in the proxy included $6.7 paid to Uber for data-labeling services in 2025 and $1.3 in January–February 2026, plus smaller transactions with Morgan Stanley affiliates. Founder-employees Bagnell and Anderson also received employee compensation. [P9]

PricewaterhouseCoopers has audited Aurora since 2023. Its 2025 opinions were unqualified, it found internal control effective, and the critical audit matter concerned capitalization versus expensing of R&D costs. No auditor disagreement, restatement or current material weakness was identified. [P2]

### Regulation, safety and litigation

Aurora is regulated principally by NHTSA, FMCSA, state transportation/vehicle agencies and local authorities. Vehicle design is largely federal while commercial deployment and road operation also depend on state law. The company identifies Texas, Arizona, Florida, New Mexico, Nevada and Pennsylvania as comparatively permissive jurisdictions; California’s treatment of autonomous heavy trucks remains a possible constraint. [P2]

Current material points:

- FMCSA granted Aurora and other motor carriers that opt in a five-year exemption allowing cab-mounted warning beacons instead of manually placed roadside warning devices on Level 4 trucks. FMCSA found likely equivalent or greater safety. Because other operators can use it after notice, it is an industry enabler, not an Aurora-exclusive regulatory moat. [P10]
- USDOT’s FY2026–2030 AV strategy calls for safety standards, regulatory certainty, expanded commercial operation and interoperable corridors. It is a strategy, not a binding commercial approval. [P11]
- NHTSA’s Standing General Order requires specified ADS operators to report qualifying crashes. NHTSA explicitly warns that reported counts are not exposure-normalized and should not be used for simple company comparisons. [P12]
- Aurora told Senator Markey that U.S.-based remote-assistance employees provide advice or context but cannot steer, brake, accelerate or tele-drive. Aurora did not disclose assistance frequency, and the Senate investigation found that none of seven surveyed AV companies disclosed intervention frequency. This prevents independent measurement of the human-support burden and true autonomous operating rate. [P13, P14]
- Aurora’s 2025 10-K and latest 10-Q report no material legal proceedings or material legal-loss contingency. [P1, P2]
- Trade press reports a pending challenge to the beacon exemption. I did not independently locate and review the court docket, so this remains an outside-source lead rather than a verified material Aurora proceeding. [O5]
- The proposed BUILD America 250 Act and potential California autonomous-truck rules are pending policy matters, not current law or competitive advantages.

Other exposures include product liability, recall or service interruption after a serious incident; cybersecurity of connected trucks; FDA electronic-radiation requirements for lidar; state-by-state operating restrictions; insurance cost; and labor or political efforts to require a human operator.

### Outside views checked

Outside evidence was used to identify issues, not to set assumptions:

- Trucking Dive emphasized the six-week production slip and supplier-quality problems; these were confirmed in Aurora’s Q3 shareholder letter. [O1, P7]
- AP documented the earlier year-end-2024-to-April-2025 launch delay, consistent with the company’s own timeline. [O2]
- Investor and trucker discussions questioned whether onboard roadside-support personnel and remote assistance weaken the claimed labor savings. The exact economics remain unverified, but Aurora’s Senate response confirms remote assistance exists and does not disclose intervention frequency. [O3, P13]
- Anonymous employee reviews raised both strong technical/safety culture and cost-pressure/leadership concerns. Anonymous reviews cannot establish turnover, technical quality or misconduct and therefore do not change any baseline input. [O4]
- No sell-side rating, target, estimate or market-price inference entered the analysis.

## Source register

All sources were retrieved November 11, 2026, CST.

- **P1 — SEC, Aurora Innovation, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)**, cover page; Condensed Consolidated Balance Sheets, Statements of Operations and Cash Flows; Notes 2, 4, 8, 9 and 10; MD&A liquidity and supplier-risk sections. Retrieved 17:00 CST.
- **P2 — SEC, Aurora Innovation, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)**, cover; Items 1, 1A, 3, 7 and 9A; Consolidated Statements of Operations and Cash Flows; Notes 2, 4–6, 8–9 and 14. Retrieved 16:58 CST.
- **P3 — SEC, Aurora Innovation, Inc., [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810825000028/aur-20241231.htm)**, Items 1, 7 and 9A; financial statements pp. 62–66; notes. Retrieved 16:58 CST.
- **P4 — SEC, Aurora Innovation, Inc., [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810824000028/aur-20231231.htm)**, Item 1; financial statements pp. 63–66; financing and AUMOVIO exhibits. Retrieved 16:58 CST.
- **P5 — SEC, Aurora Innovation, Inc., [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000020/aur-20221231.htm)**, financial statements pp. 58–62; Note 5, Goodwill and Acquired Intangibles; goodwill impairment discussion. Retrieved 16:58 CST.
- **P6 — SEC, Aurora Innovation, Inc., [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810822000102/aur-20211231.htm)**, Consolidated Statements of Operations and Cash Flows; Notes 3, 5 and 8; reverse recapitalization and acquisition sections. Retrieved 16:58 CST.
- **P7 — Aurora/SEC, [Third Quarter 2026 Shareholder Letter](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm)**, pp. 2–12: commercial miles, Charger MOU, regulation, production, OEM/AUMOVIO progress and guidance. Retrieved 17:01 CST.
- **P8 — Aurora/SEC, [Fourth Quarter 2025 Shareholder Letter](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000014/finalaurora25q4sharehold.htm)**, 2026 revenue, fleet, cash-use and capex guidance. Retrieved 17:01 CST.
- **P9 — SEC, Aurora Innovation, Inc., [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000044/aur-20260402.htm)**, Beneficial Ownership table; Executive Compensation; Certain Relationships and Related Transactions; Audit Committee Report. Retrieved 16:59 CST.
- **P10 — FMCSA, [Parts and Accessories Necessary for Safe Operation; Aurora Exemption](https://www.fmcsa.dot.gov/regulations/federal-register-documents/2026-20734)**, “Action” and “Summary.” Retrieved 17:02 CST.
- **P11 — U.S. Department of Transportation, [America Leads: DOT’s National Strategy for Automated Vehicles](https://www.transportation.gov/policy-initiatives/automated-vehicles/america-leads-dots-national-strategy-automated-vehicles)**, FY2026–2030 strategy and four objectives. Retrieved 17:02 CST.
- **P12 — NHTSA, [Standing General Order on Crash Reporting](https://www.nhtsa.gov/laws-regulations/standing-general-order-crash-reporting)**, Reporting Requirements and Data and Limitations. Retrieved 17:02 CST.
- **P13 — Aurora response filed by Senator Markey, [Company Responses to Remote Assistance Letter](https://www.markey.senate.gov/imo/media/doc/company_responses_to_rao_letter.pdf)**, Aurora response pp. 1–5, especially questions 1(a)–(c). Retrieved 17:02 CST.
- **P14 — Office of Senator Edward Markey, [Remote Assistance Investigation Report](https://www.markey.senate.gov/imo/media/doc/remote_assistance_investigation_report.pdf)**, Findings 1–5. Retrieved 17:02 CST.
- **P15 — SEC, Kodiak AI, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1853138/000162828026016910/kdk-20251231.htm)**, Business; Consolidated Statements of Operations; MD&A; Note 15, Revenues. Retrieved 17:01 CST.
- **P16 — SEC, PACCAR Inc, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/75362/000119312526057025/pcar-20251231.htm)**, Business—U.S./Canada Class 8 market share and 2025 industry sales. Retrieved 17:01 CST.
- **P17 — Volvo Group, [Q4 and Full Year 2025 Report](https://www.volvogroup.com/content/dam/volvo-group/markets/master/investors/reports-and-presentations/interim-reports/2025/volvo-group-q4-2025-eng.pdf)**, Trucks—North American heavy-duty market shares. Retrieved 17:01 CST.
- **P18 — Daimler Truck, [2025 Annual Report](https://www.daimlertruck.com/fileadmin/user_upload/documents/investors/reports/annual-reports/2025/daimler-truck-ir-annual-report-2025-incl-combined-management-report-dth-ag.pdf)**, Corporate Profile, autonomous-ready Cascadia/Torc product-validation discussion. Retrieved 17:01 CST.
- **P19 — SEC, PlusAI, [October 2026 Form S-4](https://www.sec.gov/Archives/edgar/data/2086744/000119312526418671/ck0002033991-20261009.htm)**, Business, TRATON partnership and Risks Related to Technology, Business Model and Industry. Retrieved 17:01 CST.
- **O1 — Trucking Dive, [“Aurora’s truck production schedule delayed by supply, quality issues”](https://www.truckingdive.com/news/auroras-truck-production-schedule-delayed-by-supply-quality-issues/873378/)**, Nov. 6, 2026, Dive Brief and Insight. Retrieved 17:01 CST.
- **O2 — Associated Press, [“Autonomous truck company Aurora delays hauling freight without human drivers until April”](https://apnews.com/article/14a5b990ef808e90c1ea28cd94a9aa4a)**, Oct. 30, 2024. Retrieved 17:01 CST.
- **O3 — Reddit r/AURstock, [“Observer out clarification: team member may be on rear seat”](https://www.reddit.com/r/AURstock/comments/1v474rg/observer_out_clarification_team_member_may_be_on/)**, discussion of roadside-support labor and economics. Unverified practitioner/investor discussion; retrieved 17:01 CST.
- **O4 — Glassdoor, [Aurora Innovation Reviews](https://www.glassdoor.com/Reviews/Aurora-Innovation-Reviews-E1834014.htm)**, recent anonymous employee reviews. Unverified; retrieved 17:04 CST.
- **O5 — FreightWaves, [“Autonomous truck beacon waiver moves closer to October renewal amid legal challenge”](https://www.freightwaves.com/news/fmcsa-aurora-beacon-waiver-reissue-challenge)**, legal-challenge and beacon-study discussion. Primary docket not independently verified; retrieved 17:02 CST.

## Required concluding tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $3 [S] | $6 [S] | $2 [S] | **$7 [D]** |
| Cost of revenue | $17 [S] | $21 [S] | $11 [S] | **$27 [D]** |
| Net income attributable to common | $(816) [S] | $(727) [S] | $(610) [S] | **$(933) [D]** |
| D&A | $30 [S] | $18 [S] | $17 [S] | **$31 [D]** |
| Capex | $31 [S] | $92 [S] | $23 [S] | **$100 [D]** |
| Working-capital investment | $(58) [D] | $0 [D] | $(40) [D] | **$(18) [D]** |
| SBC expense | $188 [S] | $160 [S] | $140 [S] | **$208 [D]** |
| Operating income | $(901) [S] | $(785) [S] | $(668) [S] | **$(1,018) [D]** |
| Derivative-liability gain | $29 [S] | $(4) loss [S] | $12 gain [S] | **$13 gain [D]** |

Sources: [P1, P2]. TTM rechecked in the calculation script.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Issued patents and trade secrets covering portions of the Aurora Driver, FirstLight lidar and related stack | Protected IP | Prospective ability to preserve differentiated functionality or avoid direct copying; no measured price premium or cost advantage yet | Awarded patents and protected trade secrets exist now within a portfolio described as more than 2,000 awarded patents and pending applications | Patent expiry, invalidation, design-around, trade-secret leakage, or technology substitution; issued count and expiry schedule are not disclosed | **Outcome-dependent**—legal protection exists, but its commercial benefit and duration cannot yet support a structural terminal return |
| AUMOVIO hardware-industrialization relationship with limited bilateral exclusivity | Cornered resource | Prospective access to industrialized hardware on a per-mile HaaS basis, potentially reducing Aurora-owned manufacturing capital | Contractual, limited exclusivity and dedicated development relationship | Earlier termination triggers, supplier nonperformance, expiry on March 31, 2031, or equivalent rival supply | **Time-boxed**—no later than 2031 and vulnerable to supplier power and execution failure |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Long-range FirstLight lidar, common platform and Verifiable AI | Product merit until a protected, measured customer or cost advantage is demonstrated | Product/technical execution evidence and later outcome assumptions |
| 500,000 driverless miles, 100% on-time delivery and 20+ trucks built/coming | Result mistaken for cause; small exposure and company-reported measures do not prevent imitation | Commercial validation and safety open question |
| PACCAR, Volvo, International/Roush, Uber and Toyota relationships | Support rivals can obtain; most relationships are not shown to be exclusive | Distribution access, supplier dependency and outcome execution |
| Hirschbach and Charger 500-truck intentions | Contingent or unproven; public documents describe non-binding MOUs | Demand/conversion assumptions, not backlog |
| FMCSA beacon exemption | Regulatory support available to other qualifying carriers after notice | Regulation and operating-risk reduction |
| Existing cash and investments | Cushion, not a competitive barrier | Funding runway and dilution risk |
| Large freight market and driver shortage | Market opportunity that attracts entrants | Market-size and adoption assumptions |
| Founder experience, employees, culture and large R&D expenditure | Capability claim without a measured result that rivals cannot match | Execution assessment |
| Shared data platform and simulation | No evidence that each customer raises value for others or that rivals cannot assemble comparable evidence | Technical-development efficiency and outcome probability |
| Customer integration and recurring per-mile model | Switching costs are not yet demonstrated; current agreements and MOUs do not establish long-term lock-in | Retention, pricing and contract assumptions |
| Brand and safety reputation | No measured price premium or preference; normalized independent safety evidence is unavailable | Adoption and regulatory risk |
| Early commercial launch | Head start; Kodiak already has customer-owned paid driverless operations | Execution timing, not terminal return |
| OEM share touched by partners | Result mistaken for cause; partnerships do not give Aurora exclusive access to those OEM customers | Distribution opportunity |
| Revenue recurrence | Prospective business-model property, not a barrier | Revenue quality if binding DaaS contracts emerge |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Will the 500-truck MOUs become binding DaaS orders? | Charger and Hirschbach intentions are non-binding and omit public pricing, minimum use and cancellation terms. [P7, P8] | Executed contracts, purchase orders, deposits, cancellation protection and customer acceptance data |
| What are revenue, gross cost and owner cash flow per driverless mile? | TTM gross margin is −285.7%; price, support cost and hardware life are not disclosed. [P1, P2] | Cohort revenue/mile, hardware and support cost/mile, utilization, hardware life and maintenance capex |
| Can production scale without repeated quality delays? | The 200-truck target moved to February after material, component-quality and end-line-test problems. [P7, O1] | Sustained audited or customer-confirmed weekly deliveries, acceptance rates, rework and uptime |
| How much human assistance does commercial operation require? | Aurora says remote staff cannot drive, but it withholds assistance frequency; onboard roadside personnel have also been discussed. [P13, P14, O3] | Sessions and human inputs per 1,000 miles, roadside events, response time and cost per mile |
| Is Aurora safer than human or rival trucking on comparable exposure? | Aurora reports 500,000 driverless miles and 100% on-time delivery; NHTSA says its crash data are unnormalized. [P7, P12] | Independently verified miles, at-fault incidents, injury severity and matched-domain human/rival benchmarks |
| Can the operational domain expand beyond favorable Sunbelt lanes? | Current use remains corridor- and condition-specific; weigh-station and customer-site capabilities are still being added. [P2, P7] | Recurring commercial operations across weather, construction, urban access, customer sites and multiple states |
| What are the AUMOVIO economics and exclusivity scope? | The contract has limited exclusivity and ends no later than March 2031, but pricing/minimums and much scope are confidential. [P2] | Disclosed per-mile HaaS economics, committed capacity, quality metrics and exclusivity boundaries |
| How much more equity capital will be required? | TTM owner cash flow is −$984, current unrestricted liquidity $1,034, and management says additional capital will be raised opportunistically. [P1] | A funded path through positive owner cash flow, binding customer funding and lower capex/support burden |
| Is the IP portfolio commercially blocking? | Awarded patents exist, but issued counts, expiry dates, claim scope and competitor workarounds are not disclosed. [P2] | Patent schedule, infringement/licensing evidence, upheld challenges and demonstrated protected economics |
| Will regulation remain permissive across corridors? | Federal policy is supportive, but the beacon exemption is industry-wide, state rules remain fragmented and a legal challenge has been reported. [P2, P10–P12, O5] | Final rules, resolved litigation, multistate operating approvals and stable insurance requirements |
| How concentrated is actual revenue? | Named customer breadth is growing, but revenue-by-customer and binding backlog are not disclosed. [P1, P7] | Customer concentration, renewal, utilization and contractual backlog disclosure |
| Bottom-line finding | Aurora has achieved genuine commercial driverless operation, but current evidence establishes no structural moat, mature unit economics, normalized safety advantage or binding large-scale demand. | Until those four gaps close, terminal-return support must not be inferred from the technology, partner roster, market size or management’s scale targets. |