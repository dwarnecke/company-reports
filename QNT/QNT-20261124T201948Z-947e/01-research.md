# QNT research — Quantinuum Inc.

**Valuation date:** November 24, 2026, read from the shell at 14:28 CST.  
**Reporting convention:** USD millions unless stated otherwise. **(S)** = directly sourced; **(D)** = derived from sourced inputs; **(J)** = judgment; **N/D** = not disclosed or not determinable from the filings reviewed. TTM means the twelve months ended September 30, 2026.

## Research conclusion

Quantinuum is a recently public, full-stack quantum-computing company with technically credible trapped-ion hardware, integrated software and substantial intellectual property, but it remains an early commercial-stage business. TTM revenue was only **$29.308m (D)** against a **$830.446m GAAP operating loss (D)**. The loss was distorted by **$484.699m (S)** of IPO-triggered stock compensation, yet operating loss before that reported SBC was still approximately **$345.747m (D)**. TTM operating cash outflow was **$293.326m (D)** and cash flow from operations less capex was **negative $362.087m (D)** before the cash cost of other acquired technology.

The balance sheet is unusually well funded: cash was **$1,936.114m (S)** at September 30, 2026, with no disclosed bank, bond or convertible debt following the IPO. There are nonetheless material debt-like commitments: a **$59.952m (S)** recorded license payable, **$3.974m (S)** of accrued license interest and **$31.995m (S)** of operating-lease liabilities.

Commercial evidence is mixed. Enforceable remaining performance obligations were **$149.4m (S)**, but revenue remains concentrated, contract timing is variable, and the company has not disclosed customer acquisition economics, renewal rates, revenue per cloud user, system-level manufacturing costs or contract contribution margins. The 2025 revenue increase largely reflected a single **$16.526m (S)** sales-type hardware lease rather than broad hardware volume.

The strongest current barriers are intellectual-property and engineering know-how, a field-exclusive Leonardo DRS license, and a six-year ion-trap supply exclusivity with Honeywell Aerospace. None is yet demonstrably structural because their economic value depends on trapped-ion/QCCD technology becoming commercially useful and remaining competitive. Customer captivity is plausible but not established. There is no demonstrated cost or scale moat.

## Security and capital structure

Quantinuum Inc. is a Delaware corporation. QNT denotes its **Class A common stock, $0.0001 par value**, registered on the Nasdaq Stock Market LLC. The IPO closed June 5, 2026, issuing **28.5m Class A shares at $60 (S)** and producing **$1,628.8m net proceeds (S)**. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), cover and Note 1, retrieved 2026-11-24.)

The corporate structure matters for per-share valuation:

- Quantinuum Inc. is the managing member of Quantinuum Holdings LLC. Class A shares carry economic and voting rights. Class B shares carry voting rights but no economic rights and are paired one-for-one with economic Common Units of Quantinuum Holdings. A Common Unit and corresponding Class B share may be exchanged for a Class A share or cash. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Notes 11–12.)
- At November 9, 2026, there were **45,555,575 Class A shares and 220,260,482 Class B shares (S)**. The current basic economic-equivalent denominator is therefore **265,816,057 (D)**: Class A shares plus the Common Units represented by Class B.
- Adding **5,774,180 unvested RSUs (S)** reported at September 30 gives an estimated diluted economic denominator of **271,590,237 shares (D)**. The company also had **122,791 options at a $60 exercise price (S)**; including them without a treasury-stock adjustment produces **271,713,028 shares (D)**.
- This is only the best filed estimate of “today’s” dilution. RSU data are dated September 30 while legal share counts are dated November 9. Performance awards for 2027–2029 had no accounting grant date and were excluded from the award tables. The 2026 plan authorizes as many as **40,899,555 shares (S)**, but authorization is not the same as an outstanding award. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Notes 15–16.)
- The **2,369,528 Class A shares (S)** legally issued to the Department of Commerce under the CHIPS arrangement are reflected in company stock records, although they remained subject to a repurchase right and were excluded from accounting EPS at September 30. The November cover-page share count is the appropriate legal-count starting point. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Note 11.)

Honeywell and its affiliates held approximately **47.4% of combined voting power (S)** at September 30. Honeywell can nominate two directors while it retains at least 40% of its IPO ownership interest and one while it retains at least 20%; a Honeywell director generally sits on each board committee while nomination rights remain. Honeywell also has observer rights at lower ownership levels. This supplies industrial continuity but creates potential conflicts with public Class A owners. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Risk Factors pp. 94–97; [Stockholder Agreement](https://www.sec.gov/Archives/edgar/data/2110105/000162828026056743/exhibit104.htm), Sections 1–3, retrieved 2026-11-24.)

The Up‑C tax receivable agreement requires Quantinuum Inc. to pay pre-IPO holders **85% of specified tax savings (S)** generated by exchanges or redemptions. No TRA liability was recognized at September 30 because the related deferred tax assets had a full valuation allowance, but future profitability and unit exchanges could create a material liability. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Note 14.)

## Financial baseline and calculation method

Quantinuum’s fiscal year ends December 31. The TTM calculations use:

> FY2025 + nine months ended September 30, 2026 − nine months ended September 30, 2025.

The nine-month bridge inputs, in millions, were:

| Line | 9M 2026 (S) | 9M 2025 (S) |
|---|---:|---:|
| Revenue | $22.285 | $23.908 |
| Operating income/(loss) | $(764.992) | $(133.841) |
| Net income/(loss) | $(850.964) | $(139.442) |
| D&A | $27.868 | $22.442 |
| Capex | $64.705 | $61.021 |
| SBC | $484.699 | $0 |
| Operating cash flow | $(229.912) | $(96.859) |

The calculation record is [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261124T201948Z-947e/workings/01-research-baseline.ps1). It uses PowerShell `[decimal]` arithmetic and begins with a known **1.2 + 3.4 = 4.6** check.

The SEC prospectus contains audited consolidated statements only for FY2025 and FY2024. Consolidated FY2023 figures were not provided, consistent with the issuer’s emerging-growth-company and smaller-reporting-company presentation. FY2023 is therefore N/D rather than reconstructed from non-consolidated subsidiary accounts. This missing year limits assessment of cyclicality and pre-2024 spending trends. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), audited financial statements F‑6–F‑10, retrieved 2026-11-24.)

### Working capital and cash reinvestment

Working-capital investment is defined as the negative of the cash-flow-statement changes in accounts receivable, related-party balances, other current and non-current operating assets, net investment in leases, accounts payable and accrued/other operating liabilities. A positive value means cash was used.

- FY2025 working capital released **$5.549m (D)** of cash.
- FY2024 working capital consumed **$18.544m (D)**.
- 9M 2026 consumed **$14.612m (D)**, including increased vendor deposits and a **$15.7m (S)** non-current prepayment under the Honeywell Aerospace supply agreement.
- 9M 2025 released **$19.315m (D)**.
- TTM working-capital investment was therefore **$28.378m (D)**.

The measure includes contract and sales-type-lease timing and should not be extrapolated mechanically as a stable percentage of revenue.

FY2025 also included acquisition of a perpetual technology license valued at **$69.952m (S)**: **$10m cash and $59.952m non-cash consideration (S)**. Capitalized internal-use software was **$1.262m net (S)** at FY2025 versus **$0.829m (S)** at FY2024, with **$0.3m (S)** FY2025 amortization. A simple net roll-forward implies approximately **$0.733m (D)** of additions before foreign-exchange effects, but additions were not separately disclosed and may overlap another cash-flow classification. External-use software costs had not been capitalized through FY2025. No business acquisition was disclosed in the FY2024–TTM investing statements. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), cash-flow statement and Notes 5–6.)

### One-offs and normalization

The following items materially distort current GAAP comparability:

- **IPO-triggered SBC:** TTM SBC was **$484.699m (S)**. The company recorded IPO-related cumulative adjustments of **$103.8m under the 2023 plan and $327.9m under the 2026 plan (S)**. This explains most of the TTM operating-loss spike. However, it is not valid to remove all future SBC: another **$22.6m and $183.3m (S)** was unrecognized under the two plans, and 2027–2029 performance awards were not included because grant dates were not established. The company also paid **$130.8m (S)** of cash withholding taxes for equity awards in 9M 2026. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Note 16 and MD&A pp. 37–42.)
- Removing only reported SBC from the TTM operating loss produces an operating loss of **$345.747m (D)**. This is a diagnostic, not normalized profit: it still contains employer payroll tax on equity awards, transaction costs and substantial ongoing R&D.
- **Warrant remeasurement:** TTM contained a **$104.815m loss (D)** from warrant fair-value changes: $2.900m FY2025 + $111.815m 9M 2026 − $9.900m 9M 2025. The warrants were net exercised at the IPO, leaving no warrant liability. Excluding this extinguished item would change TTM net loss from **$904.083m to $799.268m (D)** before any other adjustment.
- **IPO/public-company costs:** Management identified **$24.738m (S)** in 9M 2026 IPO, legal, transaction and public-company-readiness costs and **$0.353m (S)** of severance. These figures come from an unaudited non-GAAP reconciliation and should not automatically be treated as fully non-recurring because public-company compliance costs continue. ([Q3 earnings exhibit](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), reconciliation table.)
- **Litigation recovery:** Other income included a **$1.9m non-recurring recovery (S)** in 9M 2026, which reduced the GAAP loss. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), MD&A p. 42.)
- **Service-provider settlement:** The company estimated a **$21m total settlement obligation (S)** arising from a contract with an IPO-contingent equity component; **$8.2m remained accrued (S)** at September 30. The filing does not disclose enough to assign the whole $21m to a single income-statement period. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Note 10.)
- **Lumpy hardware revenue:** The **$16.526m FY2025 hardware revenue (S)** came from one sales-type lease and was recognized at commencement. This is commercial revenue, not an accounting one-off, but it makes year-over-year revenue and margins poor measures of underlying volume.
- **Acquired-intangible amortization:** This is noncash but ongoing. The company expected acquired-intangible amortization to remain material, so it should not be dismissed as a one-time charge.

## Debt, liquidity and contractual obligations

At September 30, 2026:

- Cash and equivalents were **$1,936.114m (S)**.
- No funded bank, bond or convertible debt was disclosed. Pre-IPO convertible preferred securities had converted in the reorganization.
- The DRS technology license payable comprised **$4.607m current and $55.345m non-current (S)**, plus **$3.974m accrued interest (S)**. The license contract calls for **$10m annual payments for ten years (S)**. Exact individual payment dates were not disclosed.
- Operating-lease liabilities had a present value of **$31.995m (S)**. Nominal payments were **$1.180m for the remainder of 2026, $4.652m in 2027, $4.311m in 2028, $4.105m in 2029, $3.686m in 2030 and $27.784m thereafter (S)**.
- Software commitments were **$1.4m in 2027 and $1.3m in 2028 (S)**.
- TTM operating cash flow was **negative $293.326m (D)** and CFO less capex was **negative $362.087m (D)** before the FY2025 $10m cash license payment.
- The Department of Commerce award provides up to **$100m (S)**: $56m initially available and $32m/$12m milestone tranches. No amount had been drawn at September 30. The award is restricted to eligible project costs and includes clawback provisions; it is neither unrestricted cash nor debt at the reporting date. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), balance sheet and Notes 7, 9–11.)

## How the business works

Quantinuum combines Honeywell-origin trapped-ion hardware with Cambridge Quantum-origin software. It commercially deployed H1 in 2020, H2 in 2023 and Helios in 2025. The company uses a quantum charge-coupled-device, or QCCD, architecture in which trapped ions move among storage, measurement and operational zones. Its full-stack offering includes:

- **Hardware and system access:** H-series and Helios quantum processors, private or public cloud access, on-premises deployments, maintenance and support.
- **Developer platform:** Guppy programming tools, the TKET compiler and Nexus orchestration/workflow services.
- **Applications:** InQuanto for computational chemistry and materials workflows, cybersecurity products including Quantum Origin, and customer-specific research, algorithms and intellectual property.
- **Government and sovereign work:** Funded research, system access, national-laboratory collaboration, system deployment and workforce/ecosystem programs.

The issuer reports one operating and reportable segment; product categories are revenue disaggregation rather than autonomous segments. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), Business pp. 150–173; [SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Note 17.)

### Revenue mechanics and drivers

Revenue is driven by several different units, none of which is fully disclosed:

- Cloud access may be fixed-fee or credit/usage based. Revenue is recognized as credits are consumed, milestones are met or ratably across the service period.
- Research and support contracts can be milestone-, time- or usage-driven.
- A hardware arrangement can be recognized at a point in time as a sales-type lease, or over the contract term when treated as a service.
- Contracts often bundle hardware, cloud access, maintenance and support, with consideration allocated among obligations.
- Some projects are fixed-price, which exposes Quantinuum to cost overruns.
- The company does not disclose prices per cloud credit, utilization, renewal rates, annual recurring revenue, customer acquisition cost or contract contribution margin.

In FY2025, hardware generated **$16.526m (S)** and cloud/research/support generated **$14.780m (S)**. In 9M 2026, hardware revenue was **zero (S)** while cloud/research/support rose to **$22.102m (S)**. The resulting TTM revenue is almost entirely cloud, research and support rather than delivered hardware. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), Note 14; [SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Note 13.)

The closest disclosed unit economics concern the 2025 on-premises system:

- One 45-month agreement for exclusive on-premises access to a QPU produced **$16.526m revenue (S)** at commencement.
- The initial net investment in that lease was **$21.6m (S)**.
- Remaining lease receivables were **$11.546m (S)** at September 30, 2026.
- The filing does not provide the system’s complete bill of materials, labor, allocated R&D, support costs or contract contribution margin, so this cannot be treated as a representative system margin. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Note 9.)

GAAP gross margin was **negative 3.8% for 9M 2026 and positive 33.3% in Q3 2026 (S)**. The nine-month result included acquired-intangible amortization and equity compensation, but the sharp quarterly variability also reflects the early scale and contract mix. Management’s adjusted gross margin removes D&A as well as equity compensation and therefore does not describe cash unit margin by itself. ([Q3 earnings exhibit](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), gross-profit reconciliation.)

### Customers and contracted demand

Customer concentration is severe:

- RIKEN represented **60% of FY2025 revenue and 63% of FY2024 revenue (S)**.
- In 9M 2026, Customer A, Customer B and the U.S. government represented **24%, 17% and 30% respectively (S)**.
- Customer B represented **76% of 9M 2025 revenue (S)**.
- The company’s enterprise and government sales cycles require lengthy technical evaluation, procurement and acceptance. Revenue therefore can move materially between quarters.

At September 30, 2026, enforceable remaining performance obligations were **$149.4m (S)**. Management expected **46.9% within one year, 82.6% within two years and 94.1% within three years (S)**, but explicitly cautioned that estimates and contract modifications can change timing. RPO is stronger evidence than a pipeline or non-binding booking, but it is not cash, gross profit or guaranteed timing. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Notes 2 and 13.)

Management reported Nexus adoption by **215 organizations and tenfold year-over-year growth in submitted jobs (S)** through August 2026. Those are platform-activity measures, not disclosed paying-customer counts, retention measures or revenue volumes. ([Q3 earnings exhibit](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), Software highlights.)

## Industry and competitive position

QED-C estimated the global quantum-computing market at **$1.4bn in 2025 (S-estimate)** and forecast approximately **30% annual growth to more than $3bn in 2028 (S-estimate)**. That is a consortium survey/forecast encompassing hardware, software and services, not audited industry revenue. The same research identified government-funding dependence and a meaningful probability of an industry investment contraction. It should guide market framing, not be used as a precise total-addressable-market input. ([QED-C, 2026 Market Forecast](https://quantumconsortium.org/publication/2026-market-forecast-quantum-computing/), April 2026, retrieved 2026-11-24.)

Commercial maturity is still low. NIST says current machines are used mainly to explore physics, chemistry and mathematics and as test beds; machines capable of error-free code-breaking workloads remain much further away. GAO similarly reports that current quantum computers cannot break modern public-key cryptography and that expert timelines vary widely. DARPA’s Quantum Benchmarking Initiative is attempting to verify whether any approach can provide computational value above cost by 2033, underscoring that economic utility has not been established today. ([NIST, Quantum Computing Explained](https://www.nist.gov/quantum-information-science/quantum-computing-explained), “Where are we headed?”, updated May 28, 2026; [GAO‑26‑107759](https://files.gao.gov/reports/GAO-26-107759/index.html), Background and pp. 18–24; [GAO‑27‑108740](https://files.gao.gov/reports/GAO-27-108740/index.html), Highlights, retrieved 2026-11-24.)

Quantinuum nevertheless has meaningful technical evidence:

- Helios has **98 physical qubits (S)** with all-to-all connectivity.
- A company/Sandia-authored preprint reported average two-qubit infidelity of **7.9×10⁻⁴ (S)**, equivalent to **99.921% fidelity (D)**.
- This is credible experimental evidence of hardware quality, but it is a preprint with company-affiliated authors and is not evidence that a customer earns an economic return from a production workload. ([Ransford et al., “Helios: A 98-qubit trapped-ion quantum computer”](https://arxiv.org/abs/2511.05465), abstract, submitted November 7, 2025, retrieved 2026-11-24.)

Competition is both architectural and commercial. The company identifies Alphabet, Amazon, IBM and Microsoft, sovereign research programs and specialist public/private companies. Competing modalities include superconducting circuits, other trapped-ion systems, neutral atoms and photonics. Hyperscalers can also control customer access, integration and procurement even when they do not supply the underlying QPU. The winning modality and economically useful workload remain unsettled. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), Risk Factors pp. 44–54 and Business pp. 160–169.)

## Suppliers, manufacturing and reinvestment

Quantinuum depends on specialized ion traps, sensors, lasers, optical and acousto-optical components, fiber, cryogenic equipment, isotopically enriched material and specialized software.

The most important disclosed arrangements are:

- **Honeywell Aerospace/AERO:** AERO fabricates ion traps at direct labor and material cost plus **15% (S)**. The initial term is ten years with automatic five-year renewals, no minimum purchase commitment, and a six-year restriction preventing AERO from supplying ion traps to another quantum-computing company. Quantinuum owns process-flow, product-design and device-control IP; AERO owns manufacturing-control IP, with reciprocal field-limited perpetual licenses. AERO completed its Honeywell spin-off on June 29, 2026 and is no longer a related party. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), related-party transactions pp. 202–204; [SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Note 18.)
- **Leonardo DRS:** The company says future quantum products depend on DRS-licensed patents, know-how and other IP. The license is field-exclusive, worldwide and perpetual unless terminated, but DRS controls patent prosecution. It can terminate following uncured material breach, insolvency or a patent challenge by Quantinuum. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), Risk Factors pp. 74–77.)
- **Atomic isotope:** Quantinuum buys an enriched isotope through the Department of Energy’s National Isotope Development Center under standard ordering procedures and has no supply agreement. That creates a single-source timing risk even if the material quantity required is modest. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), Risk Factors pp. 52–54.)

Capex rose from **$13.982m in FY2024 to $65.077m in FY2025 (S)** and was **$68.761m TTM (D)**. At September 30, property and equipment included **$74.892m construction in progress (S)**, and **$8.057m (S)** had been reclassified to work-in-process inventory for a contracted system sale. The filings do not disclose systems-per-year capacity, build hours, yield, uptime, direct system cost or maintenance burden. These are central missing inputs for any manufacturing-scale case.

## Management and governance

Dr. Rajeeb Hazra has been CEO since February 2023 and previously held senior compute, networking and strategy roles at Micron and Intel. Nitesh Sharan is CFO, Larry Stack is chief commercial officer and Kevin Dehoff is chief strategy officer. The company reported approximately **800 employees (S)** in November 2026, up from **679 full-time and 25 part-time (S)** in March. ([SEC final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), Management pp. 173–181; [Q3 earnings exhibit](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), About Quantinuum.)

Governance risks include Honeywell’s large voting position and director rights, the classified board, Up‑C conflicts between Class A owners and continuing unitholders, the TRA and the corporate-opportunity waiver disclosed in the IPO documents. Offsetting factors include a transaction committee for covered transactions and a board with several directors deemed independent under Nasdaq rules. These protections mitigate but do not remove the control conflict. **(J)**

## Regulation, government and litigation

Quantum technology is affected by export controls, foreign-investment review, government procurement, security requirements and country-specific restrictions.

- A CFIUS national-security agreement dating to the Honeywell/Cambridge combination was terminated on November 3, 2026 **(S)**. Quantinuum remains subject to export controls, CHIPS security/domestic-production requirements, and possible CFIUS review of future foreign investments.
- The CHIPS award can fund up to **$100m (S)** over as long as five years. It requires domestic production, research security, domestic control of project IP and reporting. Material non-compliance can result in withholding, termination or clawback of up to all disbursed funds. Certain restrictions can continue for ten years after the project period.
- Government generated **30% of 9M 2026 revenue (S)**. This creates procurement access and funding but also exposure to appropriations, policy changes, security restrictions and long payment/approval cycles.
- Management reported ordinary-course legal proceedings and did not expect currently known proceedings to have a material adverse effect. That is management’s assessment, not assurance. The separate service-provider settlement and litigation recovery described above are the only quantified legal-related items found. ([SEC Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Notes 10–11, Legal Proceedings and Risk Factors pp. 73–79.)

## Moat assessment

There is no proven structural economic moat today **(J)**. Quantinuum has barriers that could become valuable if its architecture wins commercially, but current revenue, customer diversification and economic-unit evidence are too limited to show that competitors, customers or suppliers cannot capture the value.

What does **not** qualify as a moat:

- The **$1.936bn cash balance**, historical R&D spending and a large patent count do not themselves prove excess returns.
- The CHIPS award supports development but is milestone-dependent, restricts the business and does not grant exclusive access to government demand.
- High fidelity and a strong product roadmap are product attributes until they produce defensible customer economics.
- No purchasing, fabrication-yield, facility-utilization or per-system data establishes a cost or scale advantage.
- Market growth does not protect Quantinuum from competing modalities or hyperscaler bargaining power.

## Source record

All web sources were retrieved November 24, 2026.

- **S1 — SEC, [Quantinuum Inc. Form 10‑Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm):** cover; financial statements pp. 3–9; Notes 2–19 pp. 13–33; MD&A pp. 34–44; Legal Proceedings and Risk Factors pp. 49–108.
- **S2 — SEC, [Quantinuum final IPO prospectus, Form 424B4](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), filed June 5, 2026:** Risk Factors pp. 34–85; Business pp. 150–173; Management pp. 173–181; related-party agreements pp. 202–204; audited statements F‑6–F‑10; Notes 4–14.
- **S3 — SEC Exhibit 99.1, [Quantinuum Reports Third Quarter 2026 Results](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), November 5, 2026:** financial and operating highlights; Appendix GAAP statements and non-GAAP reconciliations.
- **S4 — SEC Exhibit 10.4, [Quantinuum–Honeywell Stockholder Agreement](https://www.sec.gov/Archives/edgar/data/2110105/000162828026056743/exhibit104.htm), dated June 3, 2026:** Sections 1–3.
- **S5 — QED-C, [2026 Market Forecast: Quantum Computing](https://quantumconsortium.org/publication/2026-market-forecast-quantum-computing/), April 2026:** market estimate, forecast and survey findings.
- **S6 — NIST, [Quantum Computing Explained](https://www.nist.gov/quantum-information-science/quantum-computing-explained), updated May 28, 2026:** “Where are we headed?”
- **S7 — U.S. GAO, [GAO‑26‑107759, Quantum Computing: Updating the National Strategy Could Promote U.S. Leadership](https://files.gao.gov/reports/GAO-26-107759/index.html), March 18, 2026:** Highlights, Background and discussion of direct economic advantage.
- **S8 — U.S. GAO, [GAO‑27‑108740, Quantum Computing: Federal Actions Needed to Prepare for Emerging Cyber Threat](https://files.gao.gov/reports/GAO-27-108740/index.html), October 6, 2026:** Highlights and expert timeline discussion.
- **S9 — Ransford et al., [Helios: A 98-qubit trapped-ion quantum computer](https://arxiv.org/abs/2511.05465), arXiv:2511.05465:** abstract and reported benchmark results; preprint with company-affiliated authors.
- **S10 — Local calculation record, [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261124T201948Z-947e/workings/01-research-baseline.ps1):** decimal checks, TTM bridge, working capital, cash flow and share-count calculations.

## Baseline

| Line | Trailing twelve months | Latest fiscal year: FY2025 | Prior fiscal year: FY2024 | Two fiscal years ago: FY2023 |
|---|---:|---:|---:|---:|
| Revenue | **$29.308 (D)** | $30.931 (S) | $22.979 (S) | N/D |
| Operating income/(loss) | **$(830.446) (D)** | $(199.295) (S) | $(152.754) (S) | N/D |
| Net income/(loss) | **$(904.083) (D)** | $(192.561) (S) | $(144.071) (S) | N/D |
| Depreciation and amortization | **$35.201 (D)** | $29.775 (S) | $32.225 (S) | N/D |
| Capital expenditures | **$68.761 (D)** | $65.077 (S) | $13.982 (S) | N/D |
| Working-capital investment; positive = use of cash | **$28.378 (D)** | $(5.549) (D) | $18.544 (D) | N/D |
| Stock-based compensation | **$484.699 (D)** | $0 (S) | $0.363 (S) | N/D |
| Bought intangibles/other identified reinvestment | **At least $69.952 (D)**; 2026 additions not separately disclosed | $69.952 license (S): $10 cash + $59.952 non-cash | $0 disclosed (S) | N/D |
| Capitalized software/R&D | N/D; not separately disclosed for 9M periods | Approximately $0.733 additions before FX (D); classification overlap possible | N/D | N/D |
| Operating cash flow | **$(293.326) (D)** | $(160.273) (S) | $(120.910) (S) | N/D |
| Operating cash flow less capex | **$(362.087) (D)**, before cash license purchase | $(225.350) (D) | $(134.892) (D) | N/D |
| Cash and equivalents | **$1,936.114 (S), Sep. 30, 2026** | $762.642 (S) | $172.343 (S) | N/D |
| Funded debt | **$0 disclosed (S)** | $0 disclosed (S) | $0 disclosed (S) | N/D |
| Debt-like license payable | **$59.952 payable + $3.974 accrued interest (S)** | $59.952 payable (S) | $0 (S) | N/D |
| Operating-lease liabilities | **$31.995 (S)** | $10.456 (S) | N/D | N/D |
| Basic economic-equivalent shares | **265.816m as of Nov. 9, 2026 (D)** | N/A—pre-IPO structure | N/A—pre-IPO structure | N/D |
| Estimated diluted economic-equivalent shares | **271.590m (D)**; gross including $60 options 271.713m (D) | N/A—pre-IPO structure | N/A—pre-IPO structure | N/D |

## Segments

The three product rows below are revenue categories within the company’s single reportable segment; they should not be treated as separately managed GAAP segments.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year FY2025 | Revenue, prior fiscal year FY2024 | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Single reportable segment — Quantinuum | Full-stack trapped-ion quantum hardware, access, software, research and support; revenue recognized by usage, milestones, ratably or at hardware-lease commencement | **$30.931 (S)** | **$22.979 (S)** | **$(199.295) (S)** |
| Specialized quantum-computing hardware | On-premises system access, hardware arrangements and sales-type leases | $16.526 (S) | $0 (S) | N/D |
| Cloud platform, research and support | Cloud credits/access, contracted research, implementation, maintenance and support recognized over time or at milestones | $14.780 (S) | $23.256 (S) | N/D |
| Prioritization incentive | Contra-revenue paid under the former Honeywell supply arrangement, based on H-series revenue | $(0.375) (S) | $(0.277) (S) | N/D |
| Unallocated costs | Issuer does not allocate R&D, sales, G&A, amortization or operating income to product categories; these are included in the consolidated segment result above | — | — | N/D; consolidated loss shown above |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Field-exclusive Leonardo DRS license | Trapped-ion hardware / whole company | Legal and regulatory position | Protects access to patents, know-how and subsystem IP the company says is important to current and future products | Worldwide field exclusivity, selected sublicensing rights and a perpetual contract | Uncured material breach, insolvency, Quantinuum patent challenge, DRS failure to maintain patents, claims narrowing, design-around or loss of relevance of trapped-ion technology | **Outcome-dependent** |
| Owned patents, trade secrets and multi-generation QCCD know-how | Hardware and full stack | Scarce resources and know-how | Protects high-fidelity system architecture, control, optics, software and application methods; may reduce replication speed | **248 issued patents and 578 pending/allowed applications (D)** as of March 19, 2026; tacit engineering knowledge from H1, H2 and Helios; employee invention/confidentiality agreements | Patents expire during 2033–2044, are invalidated or designed around; staff/know-how loss; rival modality provides better economics; technology fails to scale | **Outcome-dependent** |
| AERO ion-trap fabrication exclusivity | Hardware | Strategic position | Preserves access to a specialized manufacturing partner and blocks that partner from supplying a direct quantum-computing rival | Six-year contractual exclusivity; shared process/manufacturing IP and perpetual field-limited cross-licenses | Exclusivity expires around March 2032 (D), supply agreement terminates, AERO performance is inadequate, or competitors use other suppliers/processes | **Time-boxed** |
| Stable software interfaces and reusable customer workflows | Software and full stack | Customer captivity | Can preserve customer development investment and allow workflows/IP to carry across hardware generations | Nexus/Guppy/TKET integration, stable APIs, hybrid workflows, customer-specific IP and multi-year contracts | Open-source portability, hardware-agnostic tooling, hyperscaler control, poor roadmap execution, customer-owned IP or lack of measurable advantage | **Outcome-dependent; currently nascent** |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can Quantinuum produce repeatable economic quantum advantage for customers? | Strong reported hardware fidelity and growing experimental usage, but NIST and GAO still describe the industry as a test-bed stage; no disclosed customer ROI | Independently repeatable workloads with measured cost, speed or accuracy advantages and customers renewing at commercial prices without research subsidies |
| Will the next hardware generations scale without sacrificing accuracy, speed, uptime or cost? | Helios has 98 physical qubits and high fidelity; later systems remain roadmap items, and the company itself warns of execution risk | Delivered systems with independently verified benchmarks, customer acceptance, uptime, logical error rates and total cost per useful computation |
| How much of the $149.4m RPO converts to revenue and gross profit? | RPO is enforceable but timing is management-estimated and contracts can be modified; no margin by contract is disclosed | Subsequent filings showing recognized revenue, cancellations/modifications, cash collections and contract-level or category gross margins |
| Is customer captivity real? | Multi-year agreements, workflow continuity and 215 Nexus organizations indicate engagement, but revenue remains concentrated and paying users, retention and NRR are undisclosed | Cohort retention, renewal/expansion rates, paid-customer counts, net revenue retention and evidence customers cannot switch without material cost |
| What is the steady-state revenue and cost of one system? | One 2025 lease produced $16.526m revenue; complete build, installation, support and allocated engineering costs are not disclosed | Bill of materials, labor hours, yield, installation cost, system capacity, maintenance expense, uptime and contribution margin per deployed system |
| Can manufacturing scale beyond bespoke builds? | Capex and construction in progress have risen; one $8.1m system was transferred to inventory; capacity and yield are not disclosed | Systems-per-year capacity, cycle times, supplier lead times, fabrication yields, direct system cost and capex required per unit of capacity |
| How defensible and broad is the DRS license? | It is field-exclusive and perpetual but critical, terminable and controlled by a third-party patent owner | Unredacted license scope, patent schedules, remaining patent lives, alternatives and evidence that competitors cannot design around it |
| Which quantum modality wins commercially? | Quantinuum has strong trapped-ion fidelity, but superconducting, neutral-atom, photonic and other trapped-ion systems are advancing | Comparable application-level benchmarks measuring useful work, reliability, operating cost and scaling across modalities |
| What is the true diluted share count over the valuation horizon? | Current estimate is 271.590m; 2027–2029 performance awards are omitted and the plan has substantial unused authorization | Updated award tables, grant conditions, vesting probabilities, future employee issuance policy and treasury-stock treatment of the $60 options |
| What was the consolidated FY2023 baseline, and how much software/R&D is capitalized? | SEC filings provide only FY2024–FY2025 audited statements; software additions are not separately presented in cash flow | Consolidated FY2023 financial statements and complete capitalized-software roll-forwards for 2024–2026 |
| Does government support become an advantage or a constraint? | Government was 30% of 9M revenue and CHIPS provides up to $100m, but imposes milestones, clawbacks, domestic-production and IP restrictions | Funding draws, milestone completion, follow-on procurement, project economics and evidence that restrictions do not block valuable foreign business or partnerships |