# Quantinuum Inc. (Nasdaq: QNT) — Research

**Valuation date:** November 26, 2026, America/Chicago, read from the shell.  
**Security valued:** Quantinuum Inc. Class A common stock, par value $0.0001, Nasdaq ticker QNT.  
**Reporting and valuation currency:** U.S. dollars; no translation is required.

Figure labels: **[S]** directly sourced; **[D]** derived from sourced inputs; **[J]** judgment. Dollar figures are millions unless stated otherwise.

## Research conclusion

Quantinuum has demonstrated technically strong trapped-ion quantum hardware, including a peer-reviewed 98-qubit QCCD system with all-to-all connectivity and 99.921% average two-qubit gate fidelity. It has also assembled hardware, compilers, cloud orchestration and application software into a genuine full-stack platform. These are substantive achievements, not merely a proposed technology.

The economic business remains much less proven. Trailing revenue was only $29.3 million [D], customer relationships still include pilots and grant-funded research, no customer-level economics or retention measures are disclosed, and the company has not validated high-volume manufacturing. Revenue is concentrated, volatile and sensitive to a few large government or research customers. Technical performance therefore establishes a plausible competitive position, but not yet a durable economic moat.

The June 2026 IPO substantially reduced financing risk: September 30 cash was $1.936 billion [S], with no funded debt. Nevertheless, trailing operating cash outflow was $293.3 million [D], cash capex was $68.8 million [D], and even after removing clearly IPO-triggered stock compensation, the trailing operating loss was about $398.7 million [D]. The future valuation will turn primarily on whether technical progress converts into repeatable commercial workloads, acceptable manufacturing economics and revenue growth far beyond the present base.

No moat qualifies as structural today. The patent estate and AERO ion-trap exclusivity are time-boxed; QCCD know-how, workflow continuity and the full-stack ecosystem are outcome-dependent because commercial advantage and switching costs have not yet been demonstrated at scale.

## Security, organization and share denominator

Quantinuum Inc. is a Delaware corporation. Its Class A common stock is registered on Nasdaq under QNT. Class A has economic and voting rights. Class B has voting but no meaningful economic rights; every Class B share is paired one-for-one with an operating-company common unit that can be redeemed or exchanged for cash or one Class A share. Consequently, a per-Class-A valuation must divide the economic value of the whole operating company by all Class A-equivalent economic interests, not just publicly traded Class A shares. ([SEC, Quantinuum Q3 2026 Form 10-Q, cover and Note 11, pp. 1 and 20–23, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

As of November 9, 2026:

- Class A outstanding: 45,555,575 [S].
- Class B/paired operating units: 220,260,482 [S].
- Current economic-equivalent units: **265,816,057 [D]**.
- September 30 unvested RSUs: 5,774,180 [S], comprising 5,584,728 under the 2026 plan and 189,452 under the 2023 plan.
- Options: 122,791 [S], with a $60 exercise price.
- Potential units before applying the treasury-stock method to options: **271,713,028 [D]**, or 2.22% potential dilution [D].

Restricted shares are already legally issued and therefore are not added again. The RSU balance is dated September 30 while the basic share count is dated November 9, so the exact current fully diluted count is not disclosed. Awards tied to 2027–2029 performance conditions are also omitted because their grant dates and compensation costs had not been established. ([SEC, Q3 2026 Form 10-Q, Notes 15–16, pp. 26–30, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

The Department of Commerce received 2,369,528 Class A shares [S] in connection with an award of up to $100 million, using a contractual $42.20 share price. Those shares are legally outstanding and included above, although the company had drawn none of the award as of September 30. Depending on termination and undrawn funding, a portion may be repurchased for $1. ([SEC, Q3 2026 Form 10-Q, Note 11 and MD&A, pp. 21–23 and 35, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

## Financial baseline and normalization

The trailing period is October 1, 2025 through September 30, 2026 and is calculated as FY2025 plus nine months 2026 less nine months 2025. The reproducible calculations, including the required decimal-arithmetic check, are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261127T021714Z-69f5/workings/01-research-baseline.ps1).

The audited prospectus contains only FY2025 and FY2024 statements because Quantinuum elected emerging-growth-company reporting that permits two audited years. Honeywell separately disclosed $12 million of 2023 Quantinuum revenue, but Quantinuum’s 2023 operating income, net income and cash-flow detail were not publicly disclosed. The resulting third-year baseline is necessarily incomplete. ([SEC, Quantinuum IPO prospectus, “Emerging Growth Company,” pp. 26–27 and audited statements F-5–F-30, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm); [Honeywell 2023 Annual Report, Note 28 “Segment Financial Data,” Corporate and All Other row, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/773840/000077384024000034/honeywellannualreport12312.pdf))

### Cash flow and reinvestment

Trailing operating cash flow was negative $293.3 million [D]. After $68.8 million [D] of cash capex, free cash flow before the licensed-technology payment was negative $362.1 million [D]. This is more representative of cash consumption than the reported net loss, because most IPO-triggered stock compensation was noncash. ([SEC, Q3 2026 Form 10-Q, cash-flow statement pp. 5–6; SEC IPO prospectus, F-9–F-10, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

The other major reinvestment was a perpetual technology license acquired in 2025 for a $69.952 million recognized asset [S]. Of that amount, $10 million was paid in cash during FY2025 and $59.952 million was initially noncash. External-use software development has not been capitalized because technological feasibility generally occurs only shortly before release. Internal-use capitalized software was $1.262 million net at FY2025, but additions were not separately disclosed. ([SEC, IPO prospectus, Notes 2, 5 and cash flows, F-9, F-15–F-16 and F-22–F-23, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm))

Working-capital investment is defined here as the negative of the cash-flow-statement changes in operating assets and liabilities. It therefore captures receivables, lease investment, prepayments, payables and accrued liabilities, but is volatile and should not be treated as a steady revenue percentage.

### One-offs and normalization

The principal identifiable nonrecurring items are:

- **$431.7 million IPO-triggered cumulative SBC [S]**: $103.8 million under the 2023 plan and $327.9 million under the 2026 plan. Removing it reduces the trailing operating loss from $830.4 million to **$398.7 million [D]**. This is not a cash-flow adjustment and does not eliminate ongoing equity compensation.
- **$111.815 million warrant fair-value loss [S]**: the warrants were exercised at the IPO and the liability was zero afterward, making this accounting loss nonrecurring. Removing it and cumulative IPO SBC reduces the trailing net loss to **$360.6 million [D]**.
- **$8.2 million service-provider settlement accrual [S]**: a probable remaining contract settlement associated with an IPO-contingent equity arrangement. Removing it in addition to cumulative SBC would produce a $390.5 million trailing operating loss [D].
- **Ongoing SBC remains material**: total nine-month 2026 SBC was $484.699 million [S], while third-quarter SBC alone was $37.239 million [S]. At September 30 there was $205.9 million [S] of recognized-but-unamortized compensation associated with established awards, plus performance awards whose grant dates and costs were not yet established.
- FY2025 contained a $2.9 million warrant loss and $1.298 million asset-disposal/write-down loss [S]; FY2024 contained $0.7 million and $0.693 million, respectively. These are comparatively minor.

([SEC, Q3 2026 Form 10-Q, Notes 8, 10 and 16, pp. 17, 20 and 27–30, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

### Debt and obligations

Quantinuum reported **no funded debt [S]** at September 30, 2026. It did have:

- $59.952 million carrying value of current and noncurrent license payable [S], plus $3.974 million accrued interest [S]. The underlying agreement calls for $10 million annually for ten years; after the FY2025 payment, nine nominal annual payments remain [D].
- $31.995 million operating-lease liability [S], representing $45.718 million of undiscounted payments: $1.180 million during the remainder of 2026, $4.652 million in 2027, $4.311 million in 2028, $4.105 million in 2029, $3.686 million in 2030 and $27.784 million thereafter.
- $1.936 billion cash [S]. Cash less funded debt, the license payable and accrued interest, and lease liabilities was **$1.840 billion [D]**.
- The undrawn CHIPS award is not cash or debt and should not be included in net cash.

([SEC, Q3 2026 Form 10-Q, balance sheet and Notes 6–9, pp. 3 and 16–20, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

## How the business earns revenue

Accounting reports one operating and reportable segment, managed by the CEO using consolidated net loss. For economic analysis, revenue separates into two meaningful streams. ([SEC, Q3 2026 Form 10-Q, Note 17, p. 31, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

### Specialized quantum-computing hardware

Quantinuum designs, constructs, sells and leases trapped-ion systems. Revenue is generally recognized on delivery and commissioning when control transfers, including sales-type leases. If hardware and support are highly interdependent, revenue is recognized over the support period instead.

FY2025 hardware revenue was $16.526 million [S], versus zero in FY2024. No specialized-hardware revenue was recorded during the first nine months of 2026. This makes reported growth sensitive to the timing of individual system transactions rather than a smooth volume curve.

A customer system was under construction in the third quarter of 2026, when $8.1 million [S] of construction-in-progress cost was reclassified to work-in-process inventory. System price, manufacturing hours, yield, contribution margin and production capacity are not disclosed.

### Cloud platform, research and support

Customers receive hosted or on-premise system access, support, research services and co-development of algorithms and applications. Contract consideration can include:

- Fixed fees for a defined service period.
- Usage above contractual minimums.
- Consumption of quantum-computing credits.
- Milestone-based research revenue.
- Straight-line recognition for stand-ready access or support.

The prospectus describes four intended levers: infrastructure access, software/tool licensing, research and application-development services, and selective monetization of application IP. The financial statements currently combine most of these into one revenue category, preventing separate assessment of software, compute and consulting economics. ([SEC, IPO prospectus, “Business Growth Strategy,” pp. 158–159; Q3 2026 Form 10-Q, MD&A pp. 36–37, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm))

Nine-month 2026 cloud, research and support revenue was $22.102 million [S], up 186.6% [D] from $7.712 million. Total revenue nevertheless fell 6.8% [D] to $22.285 million because the comparable period included the $16.526 million hardware transaction. This mix shift is more informative than the total-revenue decline. ([SEC, Q3 2026 Form 10-Q, Note 13, pp. 24–25, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

Remaining performance obligations increased from $80.7 million at FY2025 to $149.4 million at September 30, 2026 [S]. Management expected 46.9%, or approximately **$70.1 million [D]**, within twelve months. The filing cautions that timing depends on management estimates and contract modifications. RPO should therefore inform contracted demand but not be treated as unconditional near-term revenue. FY2025 bookings were $79.3 million [S], but only $1.3 million [S] in the first quarter of 2026, and subsequent quarterly bookings were not disclosed. ([SEC, IPO prospectus, pp. 10 and 132 and Note 14, F-30; Q3 2026 Form 10-Q, Note 13, pp. 24–25, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm))

### Unit economics

Trailing gross profit was $13.688 million [D], a 46.7% gross margin [D]. The margin is not yet a reliable normalized unit-economic measure because product mix changed radically and cost of revenue includes system operation, depreciation, cloud infrastructure, support staff and contractors.

The company does not disclose:

- Revenue or gross profit per system, compute-hour or customer.
- Average contract value, utilization or price trends.
- Customer acquisition cost, renewal rate, expansion rate or churn.
- Hardware bill of materials, labor hours, manufacturing yield or service cost per installation.
- Paying customers separately from research institutions, partners and free or exploratory users.

The prospectus reported 31 customers, institutions and partners in 2025 versus 26 in 2024 [S], and cumulative use-case projects rising from roughly 20 to 105 between 2021 and 2025 [S]. These counts do not establish recurring commercial adoption. Nexus had more than 150 user organizations and 750 active users as of March 9, 2026 [S], but paying-user conversion was not disclosed. ([SEC, IPO prospectus, Business pp. 163 and 168, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm))

## Technology and roadmap

Quantinuum’s hardware uses trapped atomic ions in a quantum charge-coupled-device architecture. Ions are physically transported among storage, measurement and processing zones, permitting flexible all-to-all connectivity. The software stack includes Guppy, TKET, Nexus and the InQuanto chemistry platform.

The peer-reviewed Helios paper reports a 98-qubit QCCD processor, all-to-all connectivity and average two-qubit error of approximately \(7.9\times10^{-4}\), equivalent to 99.921% fidelity [S]. This supports the existence of a current technical-performance advantage, particularly in fidelity and connectivity. It does not by itself prove economic utility, production cost or scalable manufacturing. ([Ransford et al., “A 98-qubit trapped-ion quantum computer with all-to-all connectivity,” Nature 655, abstract, architecture and outlook, retrieved November 26, 2026](https://www.nature.com/articles/s41586-026-10676-4))

Management’s roadmap targets Sol in 2027 with up to 100 logical qubits and Apollo in 2029 with hundreds of logical qubits [J—management targets]. These systems are not yet available and should be scenario variables, not baseline capabilities. Quantinuum itself identifies slower gate speed, integrated photonics, packaging density, fidelity at scale and multi-QPU architecture as unresolved challenges. ([SEC, Q3 2026 Form 10-Q, MD&A pp. 34–35 and Risk Factors pp. 55–60, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

DARPA selected Quantinuum and ten other companies for Stage B of its Quantum Benchmarking Initiative. Stage B is a one-year review of R&D plans and risk-reduction prototypes; DARPA explicitly says the program is not a competition and that multiple, one or no participants may demonstrate a credible utility-scale path by 2033. Selection is independent evidence that the approach merits further evaluation, not validation of commercial success. ([DARPA, “Quantum Benchmarking Initiative—Stage B Selection,” selections and program description, retrieved November 26, 2026](https://www.darpa.mil/research/programs/quantum-benchmarking-initiative/stage-b-selection))

## Industry position and competition

There is no current, auditable primary-source measure of global quantum-computing vendor revenue in the filings. The prospectus cites a BCG forecast of $5–10 billion of **end-user value** in 2030 and up to $850 billion in 2040 [J—third-party forecast]. Those figures are value creation rather than revenue addressable by Quantinuum, and should not be used directly as a TAM or revenue forecast. The company’s $29.3 million trailing revenue and DARPA’s continued utility-scale validation program better describe the industry’s present commercial maturity. ([SEC, IPO prospectus, “Quantum Computing Value Across Key End Markets,” pp. 153–154, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm))

Competition spans several modalities:

- Large technology companies including Alphabet, Amazon, IBM and Microsoft.
- Trapped-ion competitor IonQ.
- Neutral-atom companies such as Atom Computing and QuEra.
- Superconducting, photonic and silicon-spin developers.
- Sovereign and university research programs.
- Classical computing and AI improvements that may solve workloads before quantum systems become economical.

Quantinuum’s performance appears strong in fidelity and connectivity, but competitors may win through faster gates, more scalable fabrication, larger qubit counts, superior cloud distribution or a different error-correction architecture. There is no settled winning modality.

## Customers, concentration and suppliers

RIKEN represented 60% of FY2025 revenue, 63% of FY2024 revenue and 17% of nine-month 2026 revenue [S]. The U.S. government represented 16% of FY2025 revenue and 30% of nine-month 2026 revenue [S]. Many customer arrangements remain pilots, research collaborations or grant-funded projects rather than production commitments. ([SEC, Q3 2026 Form 10-Q, Risk Factors pp. 64–66; IPO prospectus, Note 2 F-17, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

Important suppliers and dependencies include:

- **AERO ion traps:** a ten-year supply agreement uses direct labor and materials plus a 15% markup. For six years from March 2026, AERO cannot supply ion traps to another quantum-computing party, while Quantinuum may use alternative suppliers. AERO retains manufacturing-control and unit-process IP, subject to Quantinuum’s perpetual field-specific license. This is both a barrier to rivals and a supplier dependency.
- **Enriched isotope:** Quantinuum purchases a critical enriched atomic isotope from the Department of Energy’s National Isotope Development Center through ordinary orders, without a supply contract. Suppliers are limited.
- **Commercial components:** lasers, optics, microcontrollers, cryogenic equipment and other components are commercially available, but integration and precision requirements remain specialized.
- **Manufacturing:** an additional 17,000 square feet in Broomfield has been dedicated to production. Management intends to manufacture multiple systems per year, but the company states that it has not validated a high-volume process or acquired all necessary production tools and support functions.

([SEC, IPO prospectus, “Manufacturing and Supply-Chain Readiness” p. 168 and “Strategic Services and Supply Agreements” pp. 202–203; Q3 2026 Form 10-Q, Risk Factors pp. 57 and 66, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm))

## Management, control and capital allocation

Rajeeb Hazra has been CEO since February 2023 and previously held senior computing and strategy roles at Intel and Micron. CFO Nitesh Sharan and Chief Commercial Officer Larry Stack joined in April 2026, so the current commercialization and public-company leadership team has a short operating record together. ([SEC, IPO prospectus, Management pp. 173–175, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm))

Honeywell and affiliates controlled approximately 47.4% of combined voting power at September 30 [S]. Honeywell has board nomination rights while retaining specified ownership thresholds, and enumerated major transactions require review by a transaction committee and the affirmative vote of at least one Honeywell-designated director. This provides industrial continuity but creates potential conflicts and limits the influence of public Class A holders. ([SEC, Q3 2026 Form 10-Q, Risk Factors pp. 95–100; IPO prospectus, Stockholder Agreement pp. 198–201, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

Under the tax receivable agreement, Quantinuum retains 15% and pays pre-IPO holders 85% of specified tax savings realized from exchanges and related tax attributes. No liability was recognized because the company maintains a full valuation allowance, but the agreement could redirect material future cash once profitability makes tax assets realizable. ([SEC, Q3 2026 Form 10-Q, Note 14, pp. 25–26, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

## Regulation and legal matters

The Department of Commerce award provides up to $100 million for U.S. scaling work: $56 million initially available and $32 million and $12 million tied to milestones [S]. Funds are restricted to eligible project costs. Domestic production, research-security and IP-control obligations apply, with potential withholding, termination and clawback. No amount had been drawn at September 30. ([SEC, Q3 2026 Form 10-Q, Note 11 and MD&A pp. 21–23 and 35, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

The 2021 CFIUS national-security agreement terminated on November 3, 2026, but export controls and CHIPS-related domestic-production and research-security obligations remain. Quantum hardware, software and technical data can require export authorization, potentially restricting non-U.S. customers even though most revenue currently comes from outside the United States. ([SEC, Q3 2026 Form 10-Q, Risk Factors pp. 74 and 80–81, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

The company disclosed ordinary-course legal proceedings but did not believe any current matter was reasonably likely to have a material adverse effect. The separate $8.2 million service-provider settlement accrual is already reflected in the accounts. ([SEC, Q3 2026 Form 10-Q, Note 10 p. 20 and Legal Proceedings p. 49, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm))

## Moat assessment

The strongest present barrier is accumulated QCCD implementation knowledge across ion transport, control systems, compilation and error correction. The Nature results and multiple deployed generations show that this capability exists. Against it, other modalities can bypass the architecture, the company has not scaled manufacturing, and the technical advantage has not yet produced strong unit economics.

The patent estate—86 issued U.S. patents, 210 U.S. pending or allowed applications, 162 issued foreign patents and 368 pending or allowed foreign applications as of March 19, 2026 [S]—supports protection but does not establish scope, validity or freedom from design-arounds. Issued patents expire between 2033 and 2044, making the formal protection time-boxed. ([SEC, IPO prospectus, Intellectual Property pp. 159–160, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm))

Customer captivity is not established. Reusable code, workflow continuity and application IP could create switching costs, but current disclosure shows concentrated pilots and research work rather than retention, expansion or production-use evidence.

The developer platform could become a strategic position, especially if TKET, Guppy and Nexus become a standard workflow layer across hardware. Today, parts are open-source, the user base is modest, and cloud/platform companies control important customer interfaces. The position is therefore outcome-dependent.

There is no demonstrated cost-and-scale moat. The business has a small revenue base, no validated high-volume manufacturing process, and several concentrated inputs. A large cash balance and more than $2 billion of historical R&D spending are resources, not moats.

## Sources and calculation notes

- [SEC — Quantinuum Inc., Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), filed November 10, 2026. Locations used: cover; financial statements pp. 3–6; Notes 5–19 pp. 15–33; MD&A pp. 34–47; Legal Proceedings p. 49; Risk Factors pp. 49–109. Retrieved November 26, 2026.
- [SEC — Quantinuum Inc., final IPO prospectus, Form 424B4](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), filed June 5, 2026. Locations used: prospectus summary pp. 10–27 and 132; risk factors pp. 42–103; business pp. 150–173; management pp. 173–177; organizational and Honeywell agreements pp. 194–203; audited financial statements F-5–F-30. Retrieved November 26, 2026.
- [Honeywell International Inc., 2023 Annual Report](https://www.sec.gov/Archives/edgar/data/773840/000077384024000034/honeywellannualreport12312.pdf), Note 28, “Segment Financial Data,” Corporate and All Other revenue. Retrieved November 26, 2026.
- [Ransford et al., “A 98-qubit trapped-ion quantum computer with all-to-all connectivity,” Nature 655, 81–86](https://www.nature.com/articles/s41586-026-10676-4), abstract, architecture, benchmarks and outlook. Retrieved November 26, 2026.
- [DARPA, “Quantum Benchmarking Initiative—Stage B Selection”](https://www.darpa.mil/research/programs/quantum-benchmarking-initiative/stage-b-selection), program description and participant list. Retrieved November 26, 2026.
- [PowerShell calculation file](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261127T021714Z-69f5/workings/01-research-baseline.ps1). All arithmetic uses `[decimal]`; the script first verifies that 1.20 + 2.30 = 3.50.

## Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | Ended Sep. 30, 2026 | FY ended Dec. 31, 2025 | FY ended Dec. 31, 2024 | FY ended Dec. 31, 2023 |
| Revenue | $29.308 [D] | $30.931 [S] | $22.979 [S] | $12 [S; Honeywell disclosure] |
| Operating income/(loss) | $(830.446) [D] | $(199.295) [S] | $(152.754) [S] | Not disclosed |
| Net income/(loss) | $(904.083) [D] | $(192.561) [S] | $(144.071) [S] | Not disclosed |
| D&A | $35.201 [D] | $29.775 [S] | $32.225 [S] | Not disclosed |
| Capex, cash | $68.761 [D] | $65.077 [S] | $13.982 [S] | Not disclosed |
| Working-capital investment; negative denotes release | $28.378 [D] | $(5.549) [D] | $18.544 [D] | Not disclosed |
| SBC | $484.699 [D] | $0 [S] | $0.363 [S] | Not disclosed |
| Other reinvestment: licensed-technology asset | $69.952 [D] | $69.952 [S] | $0 [S] | Not disclosed |
| R&D expense, as reported | $567.032 [D] | $165.421 [S] | $122.242 [S] | Not disclosed |
| Operating cash flow | $(293.326) [D] | $(160.273) [S] | $(120.910) [S] | Not disclosed |
| Current cash | $1,936.114 at Sep. 30, 2026 [S] | $762.642 [S] | $172.343 [S] | $167.269 [S] |
| Funded debt | $0 at Sep. 30, 2026 [S] | $0 [S] | $0 [S] | Not disclosed |
| Current economic Class A-equivalent units | 265,816,057 at Nov. 9, 2026 [D] | — | — | — |
| Potential units before option treasury-stock adjustment | 271,713,028 [D; mixed Sep. 30/Nov. 9 dates] | — | — | — |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Specialized quantum-computing hardware | On-premise systems, delivery and commissioning, sales-type leases, and hardware combined with support when interdependent | $16.526 [S] | $0 [S] | Not disclosed |
| Cloud platform, research and support services | Fixed-period or consumption-based compute access, support, research milestones, consulting and application co-development | $14.780 [S] | $23.256 [S] | Not disclosed |
| Prioritization incentive payment | Contra-revenue under historical Honeywell supply arrangement | $(0.375) [S] | $(0.277) [S] | Not disclosed |
| Unallocated platform and corporate costs | Centralized hardware/software R&D, amortization, sales, administration and public-company costs; the company does not allocate these to revenue streams | — | — | Not separately disclosed; consolidated operating loss was $(199.295) [S] |
| Consolidated single reportable segment | All products and services | $30.931 [S] | $22.979 [S] | $(199.295) [S] |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| QCCD implementation knowledge and full-stack integration | Whole company | Scarce resources and know-how | Supports high fidelity, connectivity, lower error-correction overhead and coordinated hardware/software optimization | Tacit expertise across ion traps, transport, optics, controls, compilers and error correction accumulated through multiple deployed generations | Rival modality delivers better commercial performance; talent or know-how disperses; QCCD fails to scale economically | Outcome-dependent |
| Patent estate | Whole company | Legal and regulatory position | Can block or tax copying of protected hardware, controls, photonics and application methods | 86 issued U.S. and 162 issued foreign patents, with additional pending applications [S] | Expiration in 2033–2044, invalidation, narrow claims or effective design-around | Time-boxed |
| AERO ion-trap exclusivity | Hardware | Legal and regulatory position | Prevents AERO from supplying competing quantum companies while allowing Quantinuum to multi-source | Six-year contractual restriction beginning March 2026 | Restriction expires around March 2032, agreement terminates, or rivals use different traps/processes | Time-boxed |
| Workflow continuity and reusable application IP | Software and services | Customer captivity | Existing code, domain libraries and co-developed workflows may lower repeat-development cost and encourage expansion | Integration into customer workflows and continuity across hardware generations | Customers remain in pilots, port to hardware-agnostic/open tools, or competing platforms offer better economics | Outcome-dependent |
| Full-stack developer and application platform | Whole company | Strategic position | Could attract workloads across hardware, software and high-value vertical applications | Guppy, TKET, Nexus, InQuanto, developer community and feedback across the full stack | Cloud distributors or open standards commoditize the layer; user growth fails to become paid recurring demand | Outcome-dependent |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can Helios performance scale into Sol and Apollo without losing fidelity, speed or economic efficiency? | Helios demonstrates 98 physical qubits and 99.921% two-qubit fidelity; Sol 2027 and Apollo 2029 remain management targets [S/J] | Independent benchmarks of larger systems, logical-operation error rates, circuit speed, uptime and reproducible customer workloads |
| Will technical performance create commercially relevant quantum advantage? | Most engagements remain pilots or research collaborations; the company acknowledges broad commercial advantage has not yet been achieved [S] | Independently verified customer savings or capabilities unavailable economically on classical systems, followed by repeat production contracts |
| How much of the $149.4 million RPO will become durable recurring revenue? | Management expects $70.1 million within twelve months [D], but contracts and timing can be modified [S] | Quarterly RPO conversion, cancellations, renewals, bookings and disclosure of recurring versus milestone/hardware obligations |
| Can revenue diversify after the RIKEN hardware transaction? | RIKEN fell from 60% of FY2025 to 17% of nine-month 2026 revenue; the U.S. government rose to 30% [S] | Sustained growth from multiple unrelated commercial customers and no customer above roughly 10% of revenue |
| What are system and customer unit economics? | TTM gross margin was 46.7% [D], but system ASP, utilization, retention, manufacturing cost and customer contribution are undisclosed | Hardware cost/yield data; compute pricing and utilization; customer-level gross margin, renewal, expansion and churn metrics |
| Can Quantinuum manufacture economically at volume? | Dedicated production space and an AERO arrangement exist, but no high-volume process has been validated [S] | Units produced annually, cycle time, yield, bill of materials, installation cost, warranty/service burden and gross margin by generation |
| What is the sustainable post-IPO expense and SBC base? | Reported loss includes $431.7 million cumulative IPO SBC, but Q3 SBC was still $37.2 million and future performance awards are unmeasured [S] | Several quarters of normalized functional expense, cash payroll, SBC grants, vesting and headcount disclosures |
| What is the exact fully diluted share count? | 265.816 million current economic units [D], 5.774 million Sep. 30 RSUs and 122,791 options, with additional unmeasured performance awards | A current capitalization table including all vested/unvested awards, performance awards, treasury-stock treatment and any further government shares |
| Will CHIPS funding be received without costly restrictions or clawbacks? | Up to $100 million is available, but nothing had been drawn at Sep. 30 and $44 million depends on milestones [S] | Draws received, milestone certifications, eligible-cost disclosures and confirmation of continuing compliance |
| How much economic protection do the patents and co-developed application IP provide? | A large patent portfolio and reusable application IP are claimed, but claim scope, licensing revenue and successful enforcement are undisclosed [S] | Patent mapping to products, remaining lives, challenges, royalty revenue, freedom-to-operate analysis and customer IP ownership terms |
| What is the addressable vendor-revenue market rather than projected end-user value? | The cited $5–10 billion 2030 figure is a third-party end-user-value estimate, not vendor revenue [J] | Auditable industry revenue, paid production workloads and procurement budgets by hardware, cloud access, software and services |