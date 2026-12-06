# CoreWeave, Inc. (Nasdaq: CRWV) — Research Stage

**Valuation date:** November 24, 2026  
**Latest reported period:** Quarter and nine months ended September 30, 2026  
**Latest fiscal year:** December 31, 2025  

This stage establishes the operating, financial and competitive facts needed for later scenario work. It does not assign scenario probabilities or estimate fair value.

Notation:

- **S** — sourced directly from a primary source.
- **D** — derived from sourced inputs.
- **J** — judgment based on the cited evidence.
- Monetary amounts are USD millions unless otherwise stated.
- TTM equals FY2025 plus nine months ended September 30, 2026, less the comparable 2025 period.
- Calculations are reproducible in [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261124T201944Z-6196/workings/01-research-baseline.ps1>).

## 1. Security and corporate baseline

CoreWeave, Inc. is a Delaware corporation. CRWV represents its **Class A common stock**, par value $0.000005, listed on the Nasdaq Global Select Market. Class A has one vote per share. Class B has ten votes per share, the same economic rights, and converts one-for-one into Class A; automatic conversion is required no later than May 31, 2032, subject to earlier triggers. Class C has no votes except where required by law and none was outstanding at the latest date. [SEC 2025 Form 10-K, cover; SEC Q3 2026 Form 10-Q, cover; 2026 proxy, “Voting Securities” and governance sections]

As of October 30, 2026, there were 465.847732 million Class A shares and 90.277992 million Class B shares outstanding **[S]**, or 556.125724 million basic shares **[D: A+B]**. Based on those counts, Class B holders possessed 65.96% of total votes **[D: 90.277992×10 ÷ (465.847732+90.277992×10)]**. The proxy shows that the super-voting ownership is concentrated among the co-founders. This provides stable founder control but limits the influence of Class A shareholders **[J]**. [Q3 2026 Form 10-Q, cover; 2026 proxy, “Security Ownership”]

The valuation date, November 24, 2026, was read from the local shell with `Get-Date` **[S]**.

## 2. Financial baseline and accounting quality

### Reported economics

TTM revenue was $9.886 billion **[D]**, while operating loss was $76 million **[D]** and net loss was $2.527 billion **[D]**. The gap between operating and net results was principally financing-related: TTM net interest expense was $2.410 billion **[D]**. [Q3 2026 Form 10-Q, condensed statements of operations, p. 7; 2025 Form 10-K, statements of operations, p. 85]

The reported cost presentation requires care:

- TTM cost of revenue was $3.287 billion **[D]**. It includes data-center rent, power, certain depreciation and operating personnel.
- TTM technology and infrastructure expense was another $5.756 billion **[D]**. It includes depreciation of servers, network equipment and software as well as engineering and R&D personnel.
- Consequently, reported gross profit of $6.599 billion **[D: $9.886b−$3.287b]** is not a useful stand-alone measure of compute-unit margin because much of the cost of the computing assets appears below reported gross profit.
- Total TTM operating expenses were $9.962 billion **[D: $3.287b+$5.756b+$0.239b sales and marketing+$0.680b G&A]**, producing the $76 million operating loss.

CoreWeave does not disclose revenue per GPU, GPU-hour, active customer, average MW, customer cohort or contract; nor does it disclose customer-level gross margin, utilization, power cost, or depreciation. Therefore, revenue and cost per customer or unit cannot be established from public primary evidence. Dividing revenue by the period-end active-GW figure would be misleading because the denominator is neither average capacity nor utilized capacity **[J]**. [Q3 2026 Form 10-Q, pp. 45–47 and Note 2]

### Reinvestment and cash flow

TTM cash from operations was $7.197 billion **[D]**, but cash purchases of property and equipment, including capitalized internal-use software, were $27.618 billion **[D]**. Cash flow after capex was therefore negative $20.421 billion **[D: $7.197b−$27.618b]**.

Operating cash flow was materially supported by customer financing. The defined operating working-capital calculation produced a $2.846 billion TTM release **[D]**, principally because deferred revenue increased faster than receivables and prepayments. The calculation is the inverse of the cash-flow-statement changes in accounts receivable, prepaid/current assets, accounts payable/accruals and deferred revenue; lease liabilities are excluded. Deferred revenue reached $10.002 billion at September 30, 2026 **[S]**, compared with $8.239 billion at December 31, 2025 **[S]**. [Q3 2026 Form 10-Q, balance sheet p. 6, cash flows pp. 11–12, Note 2 p. 16]

Cash capex understates commitments entered into during the period but should not simply be added to the following non-cash figures because cash settlement timing can cause overlap:

- TTM non-cash PP&E additions recorded through liabilities: $18.147 billion **[D]**.
- TTM operating-lease right-of-use additions: $14.378 billion **[D]**.
- TTM finance-lease right-of-use additions: $775 million **[D]**.
- Operating lease liabilities at September 30, 2026: $18.697 billion **[S]**.
- Finance lease liabilities: $649 million **[S]**.

These amounts show the scale of contracted asset deployment and fixed commitments; they are not additive measures of one period's economic capex **[J]**. [Q3 2026 Form 10-Q, pp. 6, 12 and Note 8]

TTM R&D expense was $484 million **[D]** and is included in technology and infrastructure expense. The company does not disclose total capitalized internal-use software additions separately from PP&E purchases. It disclosed $59 million of stock compensation capitalized into internal-use software in FY2025 **[S]**, but that is not a proxy for total capitalized software. [2025 Form 10-K, cash-flow statement pp. 89–90 and Notes 5 and 13]

TTM cash acquisitions were $52 million **[D]**, but cash outlay is not representative of acquisition economics:

- FY2025 gross acquisition consideration was approximately $1.377 billion **[D: Weights & Biases $1.029b plus other acquisitions $348m]**.
- The May 2025 Weights & Biases acquisition included $96 million cash, approximately $929 million of equity/replacement awards, $208 million of identifiable intangibles and $793 million of goodwill **[S]**.
- Other 2025 acquisitions included cash, equity, convertible notes and contingent consideration.
- TTM JV/VIE and strategic cash investments were another $1.098 billion **[D]**.

Accordingly, the cash-acquisition line alone materially understates reinvestment through acquisitions and strategic structures **[J]**. [2025 Form 10-K, Note 4; Q3 2026 Form 10-Q, cash flows and investment notes]

### Items relevant to normalization

The following should be treated separately in later normalization:

- FY2025 stock compensation was $630 million **[S]**, including $177 million of IPO-triggered expense net of capitalization **[S]**. The IPO trigger is unusual, but recurring SBC should not be removed wholesale.
- FY2025 included $29 million of Weights & Biases acquisition costs **[S]**.
- Changes in fair value of convertible-note and warrant liabilities were a $27 million gain in FY2025, losses of $756 million in FY2024 and $534 million in FY2023 **[S]**. These were below operating income and are financing/valuation effects rather than operating performance.
- FY2025 included a $19 million debt-extinguishment loss **[S]**.
- FY2025 tax expense reflected a one-time benefit from the 2025 tax legislation, but CoreWeave did not separately quantify the benefit; no unsupported adjustment should be made **[S/J]**.
- In 2023, changing the estimated useful life of certain compute equipment from five to six years reduced depreciation expense by $20 million **[S]**. This was a change in estimate rather than cash income.
- D&A, interest and the working-capital benefit from customer prepayments are economically recurring features of the current business model and should not be characterized as one-offs **[J]**.
- No material PP&E impairment was reported for 2023–2025 **[S]**.

[2025 Form 10-K, statements of operations p. 85, cash flows pp. 89–90, Note 4, Note 5 and stock-compensation and income-tax notes]

## 3. Debt, leases and dilution

### Debt position

At September 30, 2026, gross debt principal was $47.505 billion **[S]**. Carrying debt after unamortized discounts and issuance costs was $46.873 billion **[D: $41.600b recourse+$5.273b non-recourse]**. The company reported compliance with all debt covenants **[S]**. [Q3 2026 Form 10-Q, Note 10, pp. 30–35]

| Debt category | Gross principal | Maturity | Effective rate shown in filing | Recourse |
|---|---:|---|---|---|
| DDTL 1/2/2.1/3/5/5.5 facilities | $13,056m **[D]** | 2028–2031 | Approximately 9%–15% **[S]** | Yes |
| Fixed-rate senior notes | $10,022m **[D]** | 2030–2032 | Approximately 9%–10% **[S]** | Yes |
| Convertible senior notes | $10,788m **[D]** | Dec. 2031, Oct. 2032, Apr. 2033 | Approximately 2%–3% effective **[S]** | Yes |
| Revolving credit facility | $1,200m **[S]** | Nov. 2029 | 7% **[S]** | Yes |
| OEM/software financing | $6,891m **[S]** | Dec. 2026–Jul. 2030 | 10% **[S]** | Yes |
| Magnetar loan | $195m **[S]** | Jan. 2029 | 12% **[S]** | Yes |
| DDTL 4.0 | $4,583m **[S]** | Mar. 2032 | 7% **[S]** | Non-recourse, except carve-outs |
| OEM/software financing | $770m **[S]** | Oct. 2026–Aug. 2028 | 9% **[S]** | Non-recourse |
| **Total** | **$47,505m [S]** |  |  |  |

Future principal payments were:

| Due period | Principal |
|---|---:|
| Remaining 2026 | $2,433m **[S]** |
| 2027 | $10,974m **[S]** |
| 2028 | $5,479m **[S]** |
| 2029 | $4,727m **[S]** |
| 2030 | $4,247m **[S]** |
| Thereafter | $19,645m **[S]** |
| **Total** | **$47,505m [S]** |

Cash was $4.122 billion and marketable securities were $62 million **[S]**. Unrestricted net debt before lease liabilities was therefore $43.321 billion **[D: $47.505b−$4.122b−$0.062b]**. Restricted cash of $2.282 billion **[D: $1.405b current+$0.877b noncurrent]** was not netted because it is unavailable for general debt repayment. Operating and finance lease liabilities add $19.346 billion of contractual obligations **[D: $18.697b+$0.649b]**.

The $10.974 billion of 2027 principal payments, continuing asset deployment and $2.410 billion TTM interest expense make refinancing terms, customer prepayments and deployment-linked financing central valuation variables **[J]**.

### Shares and convertible treatment

The Q3 2026 GAAP weighted-average diluted count was 559 million shares **[S]**. Because the company was loss-making, potentially dilutive securities were excluded from that count:

- Convertible notes: 100 million shares **[S]**
- Options: 23 million, weighted-average exercise price $1.85 **[S]**
- RSUs and restricted shares: 31 million **[S]**
- Warrants: 4 million **[S]**
- Total excluded: 158 million **[S]**

Using the rounded September 30 basic count of 554 million and all 158 million excluded instruments gives a gross, fully converted proxy of approximately 712 million shares **[D]**. Combining the October 30 basic count with the September potential instruments would give approximately 714.1 million, but the dates do not match and neither figure is a GAAP diluted count.

The convertible notes can be settled in cash, stock or a combination. Their initial conversions account for most of the 100 million potential shares. Capped-call arrangements are intended to reduce dilution within specified price ranges, including initial strike/cap prices of $119.60/$230.00 for the 2032 notes and $97.85/$199.70 for the 2033 notes **[S]**.

A valuation must use a consistent treatment:

- Debt method: retain the convertible principal as debt and do not add the associated 100 million shares; or
- Conversion method: remove the converted principal and add the net shares after settlement terms and capped-call effects.

Counting both the full $10.788 billion principal and all 100 million conversion shares would double-count the claim **[J]**. [Q3 2026 Form 10-Q, Notes 10 and 13, pp. 30–35 and 43]

## 4. Business model and revenue mechanics

CoreWeave operates one reportable segment: a specialized cloud platform designed primarily for compute-intensive AI and high-performance-computing workloads.

The platform combines:

- GPU and CPU compute infrastructure
- Network backbone
- Data and object storage
- Infrastructure-control and orchestration software
- Mission Control observability and support
- Runtime acceleration
- Model- and agent-development tools

Customers purchase capacity through committed contracts or on-demand arrangements. Committed contracts are generally take-or-pay; on-demand usage is billed as consumed. Approximately 98% of revenue in both the three- and nine-month periods ended September 30, 2026 came from committed arrangements **[S]**. Customer prepayments have typically been 15%–25% of total contract value **[S]**. [Q3 2026 Form 10-Q, Note 2 p. 16 and Business/MD&A pp. 45–47; 2025 Form 10-K, revenue-recognition and customer-contract discussion]

Revenue is principally driven by:

1. Capacity delivered and available for use.
2. The quantity and generation of contracted accelerators.
3. Contract price and term.
4. Deployment timing and customer acceptance.
5. On-demand utilization for the small uncommitted portion.

The filing says switching costs are relatively low once a contract expires. The strongest customer barrier is therefore the unexpired contractual commitment, not permanent technological lock-in **[S/J]**.

Remaining performance obligations were $132.3 billion at September 30, 2026 **[S]**. CoreWeave expected to recognize:

- 36% within the 24 months ending September 2028 **[S]**
- 38% in months 25–48 **[S]**
- The remaining 26% in months 49–86 **[D: 100%−36%−38%]**

RPO is evidence of contracted demand, not evidence that capacity has been delivered, revenue recognized, cash collected or economic returns earned. Its conversion depends on energization, equipment delivery, customer acceptance, service levels and counterparty performance **[J]**. [Q3 2026 Form 10-Q, Note 2 p. 16]

## 5. Customers, suppliers and operating footprint

### Customers

Customer concentration remains exceptional:

- Microsoft generated 67% of FY2025 revenue **[S]**.
- Anonymous customers A and B generated 33% and 26%, respectively, of nine-month 2026 revenue **[S]**, or 59% combined **[D]**. The filing does not map the anonymous labels to named customers, so they should not be assumed to be Microsoft, OpenAI or Meta.
- At September 30, four customers separately represented 18%, 33%, 12% and 14% of receivables **[S]**.

CoreWeave separately disclosed:

- A March 2025 OpenAI commitment of up to approximately $11.9 billion through October 2030 **[S]**.
- An additional OpenAI order of up to approximately $6.5 billion through May 31, 2031 **[S]**.
- A March 2026 Meta commitment of up to approximately $21 billion, including capacity through December 20, 2032 and exercise of an option through April 10, 2032 **[S]**.

These amounts should not be added mechanically to RPO because overlap, recognition timing and inclusion in RPO are not fully reconciled in the filings.

The customer relationships validate CoreWeave's ability to win very large deployments, but they also create counterparty and negotiating concentration. Several customers—including Microsoft, Google, Amazon, Oracle and potentially large AI developers—own or can build competing infrastructure **[S/J]**.

### Suppliers and physical inputs

All GPUs then used in CoreWeave's infrastructure were NVIDIA GPUs because current customer contracts specified NVIDIA hardware **[S]**. Three suppliers accounted for 23%, 20% and 17% of FY2025 purchases **[S]**. Most components are ordered through individual purchase orders, and CoreWeave has only a limited number of long-term supplier agreements guaranteeing capacity or continued commercial terms **[S]**.

NVIDIA also purchased approximately 23 million CoreWeave Class A shares for $2.0 billion in January 2026 **[S]**. That aligns the parties financially but does not create a disclosed guaranteed GPU supply right **[J]**. Supplier dependence therefore remains a risk rather than a demonstrated moat.

Other critical inputs are:

- Energized data-center capacity
- Power and interconnection rights
- Third-party data-center landlords
- Network and storage equipment
- Debt and asset-backed financing
- Personnel capable of deploying and operating large clusters

[Q3 2026 Form 10-Q, Risk Factors pp. 59–60 and private-placement note]

### Footprint

As of the Q3 results release, CoreWeave reported more than 1.7 GW of active power and more than 4.6 GW of contracted power, including more than 1.3 GW outside the United States **[S]**. “Contracted” capacity is not the same as energized or revenue-producing capacity.

For the first nine months of 2026, U.S. revenue was $7.726 billion of $8.314 billion total **[S]**, or approximately 93% **[D]**. Approximately 89% of long-lived assets were in the United States **[S]**. [Q3 2026 Form 10-Q, geographic information p. 45; CoreWeave Q3 2026 results release, “Operational Highlights”]

## 6. Industry and competitive position

The primary-source industry evidence supports a rapidly expanding physical market but does not establish a reliable revenue TAM or CoreWeave market share.

The U.S. Department of Energy/Lawrence Berkeley National Laboratory estimated that U.S. data centers consumed 192 TWh in 2024, or 4.7% of U.S. electricity **[S]**. Its reference scenario reaches 649 TWh and 11.8% in 2030, with a 521–843 TWh uncertainty range **[S]**. These are sector electricity scenarios, not revenue forecasts and not a CoreWeave forecast. [DOE/LBNL, *United States Data Center Energy Usage Report: 2025 Update*, Executive Summary p. 5 and Total Energy Use p. 8]

The market structure includes:

- General-purpose hyperscalers: AWS, Microsoft Azure, Google Cloud and Oracle Cloud.
- Other specialized GPU and AI infrastructure providers.
- Customers building their own clusters.
- Hardware vendors and data-center owners potentially moving into adjacent layers.

CoreWeave's current position is that of a scaled, specialized AI infrastructure provider capable of winning very large contracts **[J]**. Its disclosed active capacity and RPO indicate meaningful scale, but no primary source supplies a consistent market denominator. A defensible market-share percentage cannot be established.

Competitive disadvantages include the hyperscalers' larger balance sheets, broader cloud-product bundles, existing enterprise distribution and ability to cross-subsidize services. CoreWeave's narrower focus may permit faster integration of new accelerator systems and more specialized operations, but the economic benefit is not separately quantified **[S/J]**. [Q3 2026 Form 10-Q, Competition and Risk Factors]

## 7. Management, governance and incentives

Michael Intrator is co-founder, chief executive officer, president and board chair. Brian Venturo is co-founder and chief strategy officer; Brannin McBee is co-founder and chief development officer. Nitin Agrawal is CFO and previously served in finance leadership at Google Cloud. Jonathan Jones is chief revenue officer and Kristen McVeety is general counsel. [2026 proxy, p. 25]

The continuing board identified in the 2026 proxy consisted of Intrator, Venturo and independent directors Karen Boone, Glenn Hutchins and Margaret Whitman, with Hutchins serving as lead independent director. The board is classified and the CEO and chair roles are combined. Committees were composed of independent directors **[S]**. [2026 proxy, pp. 3–6]

The proxy identifies revenue and stock price as the most important measures linking 2025 company performance to compensation actually paid. Cash generation and capital efficiency were not listed in that table **[S]**. Given the scale of capex, lease commitments and debt, this is a relevant incentive-design limitation for later scenario analysis **[J]**. [2026 proxy, “Pay Versus Performance,” pp. 46–49]

Founder voting control supports long-duration decision-making but weakens ordinary-shareholder checks on capital allocation **[J]**.

## 8. Litigation, controls and regulation

### Litigation

A putative securities class action was filed on January 12, 2026, followed by derivative actions in February, March and May. The derivative actions were stayed pending the securities case. CoreWeave had not recorded a material accrual and said any potential loss could not be reasonably estimated **[S]**. The absence of an accrual is not evidence that the exposure is zero. [Q3 2026 Form 10-Q, Note 9]

### Internal controls

Disclosure controls remained ineffective at September 30, 2026 because of material weaknesses involving:

- IT general controls
- Segregation of duties
- An insufficient complement of accounting and finance personnel with appropriate expertise

The company reported no resulting material misstatement and described ongoing remediation **[S]**. The weaknesses raise execution and financial-reporting risk during extremely rapid asset and financing growth **[J]**. [Q3 2026 Form 10-Q, Controls and Procedures, pp. 56–57]

### Regulation

Material regulatory exposures include:

- Export controls, tariffs and restrictions affecting advanced semiconductors.
- Data privacy, cybersecurity and developing AI rules.
- Power, water, environmental and utility-reporting requirements.
- Local interconnection and construction permitting.
- Restrictions or delays affecting very large power projects, including measures directed at facilities of 50 MW or more in certain jurisdictions.

CoreWeave has no disclosed exclusive license or regulatory right that prevents competitors from offering comparable compute services. Regulation is principally a deployment constraint and cost/risk factor, not a current legal moat **[J]**. [Q3 2026 Form 10-Q, Risk Factors and regulatory discussion]

## 9. Source ledger

1. **U.S. Securities and Exchange Commission**, CoreWeave, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), filed November 12, 2026, accession 0001769628-26-000465. Relevant locations: cover; financial statements pp. 6–12; Note 2 p. 16; PP&E pp. 23–24; Note 10 pp. 30–35; Note 13 p. 43; MD&A/business pp. 45–47; controls pp. 56–57; risk factors pp. 59–102. Retrieved November 24, 2026.

2. **U.S. Securities and Exchange Commission**, CoreWeave, Inc., [Form 10-K for the year ended December 31, 2025](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), filed March 2, 2026, accession 0001769628-26-000104. Relevant locations: cover; customer and supplier concentration in Business/Risk Factors; statements of operations p. 85; cash flows pp. 89–90; Notes 2, 4 and 5, including PP&E p. 107; stock-compensation, debt and income-tax notes. Retrieved November 24, 2026.

3. **U.S. Securities and Exchange Commission**, CoreWeave, Inc., [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm), filed April 22, 2026, accession 0001769628-26-000191. Relevant locations: board and governance pp. 3–6; executive officers p. 25; compensation pp. 27–49; security ownership table. Retrieved November 24, 2026.

4. **CoreWeave, Inc.**, [“CoreWeave Reports Strong Third Quarter 2026 Results”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/), November 10, 2026. Relevant locations: financial and operational highlights. Retrieved November 24, 2026. Company-reported capacity claims are identified as such.

5. **U.S. Department of Energy and Lawrence Berkeley National Laboratory**, [*United States Data Center Energy Usage Report: 2025 Update*](https://www.energy.gov/documents/united-states-data-center-energy-usage-report-2025-update), June 2026. Relevant locations: Executive Summary p. 5 and Total Energy Use p. 8. Retrieved November 24, 2026.

6. **Local shell and calculation record**, `Get-Date` and [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261124T201944Z-6196/workings/01-research-baseline.ps1>). The script places inputs at the top, uses `[decimal]` arithmetic, verifies `2×3=6`, and prints all derived figures. Run November 24, 2026.

## Required ending tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | Ended Sep. 30, 2026 | FY2025 | FY2024 | FY2023 |
| Revenue | $9,886m **[D]** | $5,131m **[S]** | $1,915m **[S]** | $229m **[S]** |
| Cost of revenue | $3,287m **[D]** | $1,453m **[S]** | $493m **[S]** | $69m **[S]** |
| Technology and infrastructure | $5,756m **[D]** | $2,929m **[S]** | $961m **[S]** | $131m **[S]** |
| Sales and marketing | $239m **[D]** | $144m **[S]** | $18m **[S]** | $13m **[S]** |
| General and administrative | $680m **[D]** | $651m **[S]** | $119m **[S]** | $30m **[S]** |
| Operating income/(loss) | $(76)m **[D]** | $(46)m **[S]** | $324m **[S]** | $(14)m **[S]** |
| Net income/(loss) | $(2,527)m **[D]** | $(1,167)m **[S]** | $(863)m **[S]** | $(594)m **[S]** |
| Depreciation and amortization | $5,250m **[D]** | $2,454m **[S]** | $863m **[S]** | $103m **[S]** |
| Cash capex, including capitalized internal-use software | $27,618m **[D]** | $10,309m **[S]** | $8,702m **[S]** | $2,943m **[S]** |
| Working-capital investment/(release), defined above | $(2,846)m **[D]** | $(894)m **[D]** | $(1,766)m **[D]** | $(1,712)m **[D]** |
| Stock-based compensation | $635m **[D]** | $630m **[S]** | $31m **[S]** | $15m **[S]** |
| Cash acquisitions, net | $52m **[D]** | $108m **[S]** | $0m **[S]** | $0m **[S]** |
| R&D expense | $484m **[D]** | $352m **[S]** | $56m **[S]** | $21m **[S]** |
| JV/VIE and strategic cash investments | $1,098m **[D]** | $0m **[S]** | $0m **[S]** | $0m **[S]** |
| Separately disclosed total capitalized software/R&D | Not disclosed; included within capex where capitalized **[S]** | Not disclosed **[S]** | Not disclosed **[S]** | Not disclosed **[S]** |
| Cash from operations | $7,197m **[D]** | $3,058m **[S]** | $2,749m **[S]** | $1,833m **[S]** |
| Cash FCF: CFO less cash capex | $(20,421)m **[D]** | $(7,251)m **[D]** | $(5,953)m **[D]** | $(1,110)m **[D]** |
| Net interest expense | $(2,410)m **[D]** | $(1,229)m **[S]** | $(361)m **[S]** | $(28)m **[S]** |
| Capitalized interest | $314m **[D]** | $182m **[S]** | $159m **[S]** | $41m **[S]** |
| Non-cash PP&E liability additions | $18,147m **[D]** | $11,151m **[S]** | $893m **[S]** | $482m **[S]** |
| Operating-lease ROU additions | $14,378m **[D]** | $5,836m **[S]** | $2,222m **[S]** | $481m **[S]** |
| Finance-lease ROU additions | $775m **[D]** | $343m **[S]** | $142m **[S]** | $0m **[S]** |
| Gross debt principal | $47,505m at Sep. 30, 2026 **[S]** | — | — | — |
| Unrestricted net debt before leases | $43,321m at Sep. 30, 2026 **[D]** | — | — | — |
| Latest basic shares outstanding | 556.125724m at Oct. 30, 2026 **[D]** | — | — | — |
| Latest GAAP diluted weighted-average shares | 559m for Q3 2026 **[S]** | 475m **[S]** | 318m **[S]** | 284m **[S]** |
| Gross fully converted proxy | Approximately 712m at Sep. 30, 2026 **[D]** | — | — | — |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| CoreWeave Cloud Platform — single reportable segment | Integrated GPU/CPU compute, networking, storage, orchestration, observability and AI development services. Revenue is principally earned from take-or-pay committed capacity, with a small on-demand component. | $5,131m **[S]** | $1,915m **[S]** | $(46)m **[S]** |
| Unallocated costs | None reported separately; all expenses and the CODM measure are consolidated within the single segment. | — | — | — |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Unexpired committed customer contracts | Whole company | Customer captivity | Protects contracted revenue and helps absorb deployed capacity during the contract term. | Take-or-pay commitments, customer prepayments, capacity configured for contracted requirements and $132.3b RPO. | Contract expiry; customer nonperformance; service-level failures; delivery delays; renegotiation or valid termination. Filing says switching costs are relatively low after expiry. | **Time-boxed** — disclosed RPO extends at most 86 months, inside period 10. |
| Large-cluster delivery and power pipeline | Whole company | Cost and scale | Can support deployments too large or fast for smaller specialist providers and spread platform operations across a large asset base. | More than 1.7 GW active and 4.6 GW contracted; power interconnections, sites, liquid cooling, networking, hardware procurement and financing take time to assemble. | Contracted capacity fails to energize; demand does not absorb it; financing or customer backing fails; competitors add equivalent capacity; asset utilization or pricing is inadequate. | **Outcome-dependent** — physical scale exists, but its economic advantage and returns are unproven. |
| Integrated AI-infrastructure operating know-how | Whole company | Scarce resources and know-how | Potentially improves cluster deployment speed, performance, reliability and utilization; supports adoption of new accelerator generations. | Combined infrastructure, networking, storage, orchestration, Mission Control, runtime software and engineering experience; $484m TTM R&D. | Hyperscalers or specialists match the operating stack; key staff leave; performance fails to create pricing or renewal advantages; standardized software lowers replication cost. | **Outcome-dependent** — capability is evidenced, but durable excess economics are not. |
| Legal or regulatory exclusivity | Whole company | Legal and regulatory position | None established. | No exclusive license, franchise or regulatory right was disclosed. | Not applicable. | **No moat established** |
| NVIDIA and major-customer relationships | Whole company | Other: rejected moat candidate | Relationships provide credibility, capital and access to demand. | NVIDIA owns shares and customers have signed large commitments, but there is no disclosed exclusive supply right and customers can compete directly. | Supplier allocation changes, individual purchase-order terms change, customers insource or competing clouds offer capacity. | **Not presently a moat** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How much of the $132.3b RPO converts into revenue on time and at an attractive cash margin? | 36% is scheduled within 24 months and 38% in months 25–48; only 98% of current revenue is committed, not necessarily delivered from the future RPO. | Quarterly reconciliation of opening RPO, additions, recognized revenue, cancellations/credits, delivery delays, customer cash receipts and contract-level cash margins. |
| What are the unit economics and true maintenance/replacement capex of a GPU cluster? | TTM revenue was $9.886b, D&A $5.250b and cash capex $27.618b. Compute equipment uses a six-year accounting life, but utilization, revenue per GPU/MW, maintenance capex and residual values are not disclosed. | Cohort data by GPU generation showing utilization, price, power/rent, support cost, depreciation, replacement capex, disposal proceeds and post-contract reuse. |
| Does customer captivity survive contract expiry? | Customers A and B supplied 59% of nine-month 2026 revenue; Microsoft supplied 67% of FY2025 revenue. The filing says switching costs are relatively low after expiry. | Renewal rates, renewal pricing, contract extensions, customer churn, workload migration evidence and customer mix after current commitments expire. |
| How much of 4.6 GW contracted power becomes active, on schedule and within budget? | More than 1.7 GW was active. Contracted capacity includes sites not yet energized and may precede firm customer demand. | Site-level energization dates, permitting/interconnection status, cost per MW, customer backing, delay penalties and active-versus-contracted reconciliation. |
| Can the capital structure be refinanced without impairing equity value? | Gross debt is $47.505b, unrestricted net debt $43.321b, operating leases $18.697b, 2027 principal maturities $10.974b and TTM interest expense $2.410b. | Refinancing rates and covenants, asset-level cash generation, customer deposits, future debt draws, debt repayment and liquidity after committed construction. |
| What is the correct diluted share count under different stock-price outcomes? | Basic shares were 556.126m; 158m potential shares were excluded from GAAP dilution, including 100m from converts. Capped calls partly offset conversion dilution within price ranges. | Current award roll-forward, settlement elections, note conversions, treasury-stock calculations, capped-call counterparties' performance and price-dependent net-share schedules. |
| Will the operating and financial-control environment keep pace with expansion? | Material weaknesses in IT controls, segregation of duties and qualified personnel remained at September 30, 2026, although no resulting material misstatement was reported. | Completed remediation, effective-management testing, clean external auditor attestation and no subsequent restatement or significant deficiency. |