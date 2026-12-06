# NTLA research — Intellia Therapeutics, Inc.

## Scope and evidence convention

Valuation date: **November 12, 2026**, read from the shell at `2026-11-12 18:22:43 -06:00` in America/Chicago.

I read Intellia’s five most recent annual filings—[2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000095017025029007/ntla-20241231.htm), [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000095017024018736/ntla-20231231.htm), [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000095017023004097/ntla-20221231.htm), and [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000095017022001981/ntla-20211231.htm)—and the latest [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm). Locators below refer to the filing page, item, note, or named table. All linked materials were retrieved November 12, 2026, between 18:07 and 18:23 CST.

Throughout:

- **Fact** means reported by a cited primary source.
- **Derived** means arithmetic from cited facts.
- **Judgment** means an analytical choice not stated by the company.
- Dollar figures are USD millions unless noted.
- No market quote, analyst estimate, price target, consensus forecast, reverse DCF, outcome value, or probability enters this research.

The decimal calculations, including a `2 + 3 = 5` control test, are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261113T000652Z-40e9/workings/01-research-baseline.ps1).

## Security identified

**Fact.** The security is the common stock of **Intellia Therapeutics, Inc.**, a Delaware corporation. The class is “Common Stock, par value $0.0001 per share,” traded under **NTLA on the Nasdaq Global Market**. The company reported 140,358,512 shares outstanding on October 30, 2026. There is no separate publicly traded or super-voting class; each common share has one vote. Sources: Intellia, 2026 Form 10-Q, cover page, pp. 1–2; [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1652130/000119312526197283/ntla-20260430.htm), “Voting Rights” and “Security Ownership.”

## Baseline financial inputs

### Trailing twelve months

The filing amounts and calculation are:

\[
TTM=FY2025+9M2026-9M2025
\]

| Line | Calculation | TTM result | Classification |
|---|---:|---:|---|
| Revenue | 67.671 + 29.870 − 44.654 | **52.887** | Derived |
| Net income attributable to common | (412.694) + (330.350) − (316.908) | **(426.136)** | Derived |
| D&A | 9.767 + 6.207 − 7.387 | **8.587** | Derived |
| Capex | 1.129 + 2.776 − 1.003 | **2.902** | Derived |
| SBC expense | 80.219 + 45.950 − 63.480 | **62.689** | Derived |
| Working-capital investment | 54.698 + 28.769 − 49.596 | **33.871** | Derived |
| CFO cross-check | (394.736) + (285.889) − (325.451) | **(355.174)** | Derived |

Sources: Intellia, 2025 Form 10-K, financial statements pp. F-5–F-8; 2026 Form 10-Q, financial statements pp. 3–6 and Note 11.

Working-capital investment includes changes in receivables, current prepaid and other current assets, accounts payable, accrued expenses, and deferred revenue. It excludes operating-lease assets and liabilities and noncurrent other assets so that lease exit cash can be identified separately.

| Period | A/R | Current prepaid/other | A/P | Accrued expenses | Deferred revenue | Cash effect | Investment |
|---|---:|---:|---:|---:|---:|---:|---:|
| FY2025 | (0.951) | (26.352) | 5.987 | (5.271) | (28.111) | (54.698) | **54.698** |
| 9M2026 | 1.969 | (11.188) | (9.167) | (3.093) | (7.290) | (28.769) | **28.769** |
| 9M2025 | (2.533) | (17.662) | (0.972) | (14.298) | (14.131) | (49.596) | **49.596** |

### Mechanical owner-cash bridge

This is deliberately unnormalized:

\[
\begin{aligned}
Owner\ cash =&\ Net\ income + D\&A - capex\\
&- WC\ investment - other\ identified\ cash\ outflows\\
&+ net\ borrowing
\end{aligned}
\]

| Bridge | Amount |
|---|---:|
| TTM net income attributable to common | (426.136) |
| Add D&A | 8.587 |
| Less capex | (2.902) |
| Less working-capital investment | (33.871) |
| Add new debt principal, with no repayment | 75.000 |
| Mechanical subtotal | **(379.322)** |
| Lender and debt-issuance fees paid | (1.543) |
| Winter Street exit payment in January 2026 | (14.000) |
| Brookline lease-amendment payment in July 2026 | (1.950) |
| **Raw TTM owner cash** | **(396.815)** |

**Derived.** SBC is already an expense in net income and therefore is not added back. The $75 million is principal borrowing; the separate $1.543 million adjustment reconciles it to $73.457 million of net cash received after $1.242 million of lender fees and $0.301 million of issuance costs. Source: 2026 Form 10-Q, cash-flow statement p. 6 and Note 10, pp. 13–15.

This is not normalized owner cash. It still contains noncash investment remeasurement losses and non-recurring revenue and expenses described below. The facility payments are separately identified because the working-capital calculation excludes lease liabilities.

### Five-year history

There is no commercial product cycle in the available history: every year is pre-product and loss-making.

| FY | Revenue | Operating income | Net income | D&A | Capex | WC investment | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 33.053 | (267.850) | (267.892) | 6.891 | 12.756 | 23.265 | 47.009 |
| 2022 | 52.121 | (458.164) | (474.186) | 7.572 | 13.558 | 56.021 | 91.400 |
| 2023 | 36.275 | (515.291) | (481.192) | 8.976 | 13.985 | 54.088 | 134.050 |
| 2024 | 57.877 | (534.263) | (519.021) | 10.285 | 5.778 | (7.464) | 154.273 |
| 2025 | 67.671 | (440.990) | (412.694) | 9.767 | 1.129 | 54.698 | 80.219 |

**Facts**, except working-capital investment, which is derived from the cash-flow statement components. Sources: the five annual filings listed above, consolidated statements of operations and cash flows and stock-compensation notes.

| FY | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | (810.37%) | (810.49%) | 20.85% | 38.59% | 70.39% | 142.22% |
| 2022 | (879.04%) | (909.78%) | 14.53% | 26.01% | 107.48% | 175.36% |
| 2023 | (1,420.51%) | (1,326.51%) | 24.74% | 38.55% | 149.11% | 369.54% |
| 2024 | (923.10%) | (896.77%) | 17.77% | 9.98% | (12.90%) | 266.55% |
| 2025 | (651.67%) | (609.85%) | 14.43% | 1.67% | 80.83% | 118.54% |

**Derived.** The ratios are economically unusual because collaboration revenue is small and episodic rather than a measure of clinical activity or commercial scale.

### Reportable segment

Intellia reports one segment, “development of gene-editing-based therapies.” Management’s segment-profit measure is consolidated net loss, not operating income. All long-lived assets and reported revenue are attributed to the United States. Source: 2025 Form 10-K, Note 16, “Segment Information,” p. F-31.

There are no separately reported product, geography, or asset-level segment results and no separately allocated corporate cost line. Lonvo-z and nex-z are programs within the single segment.

### One-offs and normalization register

These items should be considered individually later rather than applying one blanket adjustment.

| Period | Item and amount | Statement line / treatment | Classification and caution |
|---|---|---|---|
| 2021 | $10.000 Novartis amendment payment | R&D expense | Fact; contractual, non-recurring |
| 2021 | $6.072 AvenCell-related revenue | Collaboration revenue | Fact; non-product and related to a contributed business |
| 2021 | $1.325 AvenCell equity loss | Other income/expense | Fact; noncore investment result |
| 2022 | $55.990 Rewrite acquired IPR&D | R&D expense | Fact; acquisition-related |
| 2022 | $13.485 contingent-consideration remeasurement loss | Other income/expense | Fact; noncash valuation |
| 2022 | $11.079 AvenCell equity loss | Other income/expense | Fact; noncore investment result |
| 2022 | $0.162 gain on property disposition | Operating expense offset | Fact |
| 2023 | $15.633 AvenCell equity loss | Other income/expense | Fact |
| 2023 | $0.100 contingent-consideration remeasurement loss | Other income/expense | Fact |
| 2023 | $0.072 property-disposition loss | Operating expense | Fact |
| 2023 | $25.026 Rewrite milestone settlement | $0.900 cash plus $24.126 common shares | Fact; settlement of an existing liability. Only the $0.100 remeasurement was a new P&L charge, so the $25.026 must not be normalized as expense again |
| 2024 | $32.565 net fair-value investment loss | Other income/expense; approximately $27.0 AvenCell and $5.6 Kyverna | Fact; noncore and principally noncash |
| 2024 | $21.000 one-time AvenCell collaboration revenue | Revenue | Fact; non-product |
| 2024 | $0.076 property-disposition gain | Operating expense offset | Fact |
| 2025 | $6.500 restructuring charge | R&D/G&A | Fact; workforce and portfolio reorganization |
| 2025 | $3.600 right-of-use asset impairment | G&A | Fact; noncash real-estate exit |
| 2025 | $2.521 accelerated ROU amortization | G&A | Fact; real-estate exit |
| 2025 | $0.527 property-disposition loss | Operating expense | Fact |
| 2025 | $0.899 fair-value investment loss | Other income/expense | Fact; noncore/noncash |
| 2025 | $9.000 SparingVision termination revenue | Collaboration revenue | Fact; one-time termination |
| 2025 | $1.800 Regeneron milestone revenue | Collaboration revenue | Fact; milestone-dependent |
| 2025 program | Approximately $65 million expected non-recurring cash outlay from portfolio, workforce, and real-estate actions | Multiple cash-flow and balance-sheet lines | Fact from management estimate; overlaps the individual charges and lease payments and must not be added to them wholesale |

Sources: Intellia 2021–2025 Forms 10-K, collaboration, acquisition, investments, leases, restructuring, other income, and cash-flow notes.

Items still present in the TTM window include:

- **$14.513 million net investment fair-value loss**, derived as $0.899 million FY2025 loss + $10.961 million 9M2026 loss − a $2.653 million 9M2025 gain.
- **$3.600 million ROU impairment** recorded in the fourth quarter of 2025.
- **Approximately $0.459 million net property-disposition loss.**
- **$9.000 million SparingVision termination revenue** and **$1.800 million Regeneron milestone revenue**.
- **$15.950 million facility-exit cash** and **$1.543 million loan-financing cash cost**, which are cash adjustments rather than additional income-statement normalization.

The 2025 restructuring expense and $2.521 million of accelerated lease amortization were already in 9M2025 and therefore roll out of the TTM calculation.

### Balance sheet, debt, and excess assets

At September 30, 2026:

| Item | Amount | Treatment |
|---|---:|---|
| Cash and cash equivalents | 156.098 | Unrestricted |
| Current marketable securities | 318.012 | Unrestricted |
| Noncurrent marketable securities | 140.697 | Unrestricted |
| **Unrestricted liquid assets** | **614.807** | Derived |
| Restricted cash | 15.404 | Excluded |
| Kyverna and other nonmarket investments | 11.497 | Separately valued at carrying amount |
| Minimum operating-liquidity requirement | (200.000) | Judgment |
| **Excess unrestricted liquid assets** | **414.807** | Derived |
| **Excess assets including nonmarket investments** | **426.304** | Derived |

Source: 2026 Form 10-Q, balance sheet p. 3, Notes 3 and 5.

**Judgment.** The $200 million minimum is approximately six months of the $355.174 million TTM CFO burn—$177.587 million—plus a modest buffer for launch and clinical-payment volatility. It is not management guidance and is much larger than the $50 million loan covenant minimum. A later valuation should retest it against launch inventory, commercialization commitments, and trial-payment timing.

Debt consists of a **$75.000 million principal term loan due September 4, 2031**, with a $73.731 million balance-sheet carrying value. Interest is the greater of 3% or one-month SOFR plus 6.15%; the effective rate at issuance was 11.1%. The recorded exit fee was $3.563 million. The debt is first-priority secured by substantially all assets, including IP. Until FDA approval of lonvo-z, Intellia must maintain at least $50 million in controlled accounts. The facility also restricts additional debt, liens, acquisitions, licensing, dividends, and other transactions. Conditional delayed-draw capacity of $225 million and an uncommitted $100 million are not current debt; unused committed amounts carry a 0.5% fee and expire no later than March 31, 2029. Source: 2026 Form 10-Q, Note 10, pp. 13–15.

Operating-lease obligations are not counted again as debt. They nevertheless matter to cash needs: the filing reports a $156.413 million lease liability and $270.753 million of undiscounted future lease payments, plus approximately $33.9 million for an uncommenced fifth-floor lease. The Technology Square term extends to November 2038. Source: 2026 Form 10-Q, Note 7, “Leases.”

### Shares

**Best-supported conservative count: 152.357158 million shares.**

| Component | Shares, millions | Date |
|---|---:|---|
| Common stock outstanding | 140.358512 | October 30, 2026 |
| Unvested RSUs excluded from loss-period GAAP diluted EPS | 6.298156 | September 30, 2026 |
| Options excluded from loss-period GAAP diluted EPS | 5.700490 | September 30, 2026 |
| **Conservative fully diluted count** | **152.357158** | Derived |

The options’ weighted-average exercise price was $36.57. Because the market quote is excluded from this analysis, I do not apply the treasury-stock method; including every option is a conservative ceiling. GAAP basic and diluted counts are otherwise identical in a loss period because potential shares are anti-dilutive. Source: 2026 Form 10-Q, cover and Note 11.

For capital-allocation context, shares outstanding rose from approximately 74.486 million at December 31, 2021 to 140.359 million by October 30, 2026, an **88.44% derived increase**. The April 2026 follow-on issued 19.256 million shares for $194.6 million net, and 2026 ATM activity through September issued 2.612 million shares for $33.6 million net. Source: 2021 Form 10-K, balance sheet; 2026 Form 10-Q, equity and cash-flow statements.

### Current company guidance and milestones

As of the valuation date:

- Intellia says cash, cash equivalents, and marketable securities should fund operations **at least into 2028**, excluding potential milestones, strategic uses, and lonvo-z commercial revenue. This is company liquidity guidance, not a profitability forecast.
- The lonvo-z biologics-license application was accepted for priority review with a **March 10, 2027 PDUFA date**; FDA had not planned an advisory committee at filing. Intellia was building for a possible first-quarter 2027 U.S. launch.
- MAGNITUDE-2 enrollment was complete at more than 60 patients; the larger MAGNITUDE trial was advancing.
- Management expected lower R&D expense during 2026, mostly offset by pre-commercial investment.

Source: Intellia, 2026 Form 10-Q, MD&A pp. 22–32 and “Business Updates.”

## Company investigation

### Business model

Intellia is a precommercial biotechnology company developing one-time, in-vivo CRISPR gene-editing treatments. It has one reportable segment and no approved product or product revenue.

The economic models within that segment differ:

1. **Lonvoguran ziclumeran, or lonvo-z, for hereditary angioedema.** Intellia owns worldwide development and commercialization economics. It is intended as a one-time 50 mg intravenous outpatient treatment that edits `KLKB1` in the liver. There is no contractual renewal or recurring dose. If approved, revenue depends on newly treated patients multiplied by net price; treating a patient consumes that patient’s future demand.

2. **Nexiguran ziclumeran, or nex-z, for ATTR amyloidosis.** It is a one-time 55 mg intravenous treatment targeting `TTR`. Intellia and Regeneron share worldwide development costs and profits approximately 75%/25%, with Regeneron holding a U.S. co-promotion option. Intellia therefore does not retain the whole program’s economics.

3. **Collaborations and platform work.** Historical revenue consists of licenses, research reimbursements, materials, milestones, and termination payments. It is not evidence of commercial gene-editing demand. The broad Regeneron technology collaboration expired in April 2026, while the product-specific ATTR and other co-development arrangements continue.

Sources: 2025 Form 10-K, Item 1, “Our Pipeline,” “Regeneron Collaboration,” and Note 9; 2026 Form 10-Q, Notes 8–9 and MD&A.

The few operating drivers of future owner cash are regulatory approval and label; addressable diagnosed patients; treatment-center capacity; payer coverage and realized net price; patient and physician adoption; duration and safety; manufacturing yield and unit cost; clinical/commercial expenditure; and the Regeneron cost-and-profit share.

### Clinical and product evidence

In the randomized HAELO Phase 3 trial, 80 patients were randomized 52 to lonvo-z and 28 to placebo. The reported monthly attack rate was 0.26 versus 2.10 through week 28, an **87% reduction**, with no lonvo-z serious or grade 3-or-higher adverse events through that period. The trial was funded by Intellia. Source: Intellia investigators, “Phase 3 Trial of Lonvoguran Ziclumeran for Hereditary Angioedema,” [New England Journal of Medicine 2026;395:1471–1482](https://www.nejm.org/doi/full/10.1056/NEJMoa2600931), Methods and Results.

On November 12, Intellia reported pooled follow-up for 93 patients receiving the proposed 50 mg dose, with an 89% overall attack reduction and follow-up extending to four years for the earliest cohorts. Later-year samples are necessarily much smaller than the pooled cohort. This is company-reported follow-up, not yet a complete long-duration randomized comparison. Source: Intellia, [“Lonvo-z Data Demonstrate Sustained Efficacy…”](https://ir.intelliatx.com/node/13006/pdf), November 12, 2026, results section.

The company’s current commercial deck estimates approximately 7,500 treated U.S. adult HAE patients, 65% using long-term prophylaxis and 35% on-demand treatment. It cites commissioned claims data showing more than $6 million of ten-year prophylaxis cost and a $641,000 annual cost, plus a survey in which 88% of 151 physicians said they would prescribe. These are management-commissioned market-development data and are not independent market-size, price, or uptake facts. Source: Intellia, [November 12, 2026 corporate presentation](https://www.sec.gov/Archives/edgar/data/1652130/000119312526458422/ntla-ex99_1.htm), HAE commercial slides.

Nex-z has a more complicated safety record. Trials were placed on hold in October 2025 after grade 4 liver-test and bilirubin abnormalities; the patient subsequently died after septic shock and a perforated ulcer with acute liver injury. Holds were lifted in January and March 2026. Intellia’s analysis of more than 600 samples associated the highest liver-test elevations with one HLA allele and shared a genotyping approach, but the allele’s prevalence, predictive value, and resulting addressable population have not been disclosed. Source: 2026 Form 10-Q, “Business Updates,” “Risk Factors,” and nex-z clinical-program discussion.

### Industry structure and competitors

HAE and ATTR are specialist rare-disease markets with high-priced chronic therapies, concentrated prescriber networks, significant payer control, and multiple modalities. Existing therapies create an adoption benchmark but not a permanent barrier. A one-time treatment can differentiate on burden and lifetime cost while simultaneously creating upfront payer exposure, concerns about irreversible editing, and a finite pool of untreated patients.

#### HAE

Principal alternatives include Takeda’s Takhzyro, CSL’s Andembry/Berinert/Haegarda, BioCryst’s Orladeyo, and Chiesi/KalVista’s Ekterly, as well as acute therapies and additional pipeline programs.

Primary-source revenue scale—not directly comparable market share—includes:

- Takeda reported FY2026 Takhzyro revenue of **¥223.9 billion**. Source: Takeda, [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1395064/000139506426000177/tak-20260331.htm), product-revenue table.
- CSL reported FY2026 HAE portfolio revenue of **$884 million**, including **$240 million of Andembry** in its first full year. Source: CSL, [2026 Annual Report](https://investors.csl.com/annualreport/2026/100/), Note 2, product-revenue table.
- BioCryst reported 2025 Orladeyo revenue of **$601.839 million**. Its total product COGS was $19.075 million, but the filing does not allocate all product costs specifically to Orladeyo. Source: BioCryst, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/882796/000162828026012240/bcrx-20251231.htm), revenue and cost-of-product-sales notes.
- Ekterly is an approved oral on-demand alternative; Chiesi acquired KalVista on June 11, 2026. Source: Chiesi/KalVista, [SEC-filed acquisition and product description](https://www.sec.gov/Archives/edgar/data/1348911/000114036126024885/ny20075902x1_exa5j.htm).

These figures span different periods, geographies, indications, and product bundles. A defensible product market-share table cannot be derived from them. Intellia currently has **zero commercial share** because it has no approved product.

#### ATTR

Nex-z would compete with established stabilizers and RNA-silencing products rather than entering an untreated market:

- Pfizer reported **$1.773 billion** of Vyndaqel-family revenue in Q3 2026. Source: Pfizer, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/78003/000007800326000127/pfe-20260927.htm), selected product-revenue table.
- Alnylam reported Q3 2026 TTR product sales of approximately **$1.150 billion**, comprising $1.130 billion of Amvuttra and $19.6 million of Onpattro. Source: Alnylam, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000076/alny-20260930.htm), product-revenue table.
- BridgeBio reported Q3 U.S. Attruby revenue of **$253.2 million**. Total company revenue was $353.2 million and total cost of revenue $20.45 million, neither wholly allocable to Attruby. Source: BridgeBio, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1743881/000174388126000034/bbio-20260930.htm), statements and revenue note.
- Ionis and AstraZeneca commercialize Wainua under a partnership; Ionis’s 9M2026 joint-development revenue was $37.6 million, which is not an appropriate proxy for end-market product sales. Source: Ionis, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm), collaboration-revenue note.

Nex-z therefore faces substitution by therapies with large installed prescriber, evidence, reimbursement, and patient bases. Its one-time administration is product merit, not in itself an entry barrier.

### Customers and bargaining power

**Today.** Regeneron generated approximately $27.6 million of Intellia’s $29.87 million 9M2026 revenue—**92.4% derived concentration**—and accounted for the collaboration receivable and contract liability. This gives Regeneron material bargaining and timing power over near-term reported revenue, although revenue recognition does not equal cash profitability. Source: 2026 Form 10-Q, Note 9 and revenue tables.

**If lonvo-z launches.** The economic customer set will include specialist physicians, treatment centers, patients, commercial insurers, government payers, and specialty distribution/service providers. Physicians determine clinical suitability, but payers determine coverage, prior authorization, and realized net price. The company expects commercial policies to develop over roughly three to twelve months, but this is a launch-planning estimate rather than contracted coverage. The company’s November deck says approximately 68% of target adults have commercial insurance; it does not disclose signed payer contracts or net pricing.

A one-time product creates no repeat-purchase lock-in. It must continually recruit new eligible patients, while each successful treatment reduces the remaining untreated pool.

### Suppliers and manufacturing

Intellia relies on contract manufacturing organizations, clinical research organizations, and specialized suppliers for components and services. The company states that some suppliers possess unique technical skills, that alternatives may not be readily available on acceptable terms, and that it can face capacity, quality, timing, and priority risks. Supplier names, concentration percentages, contracted capacity, commercial yield, and per-dose manufacturing costs are not disclosed. Source: 2025 Form 10-K, Item 1, “Manufacturing,” and Item 1A, manufacturing and third-party risks.

This makes supplier bargaining power meaningful. There is no evidence yet that Intellia has a lower manufacturing unit cost than rivals; management cautions that gene-editing COGS may exceed conventional therapies.

### Unit economics and return on capital

No product-level unit economics can yet be established:

- No approved product, product revenue, list price, gross-to-net rate, commercial COGS, gross margin, customer-acquisition cost, treatment-center throughput, or inventory requirement has been reported.
- The $641,000 annual HAE prophylaxis cost and ten-year cost exceeding $6 million are commissioned claims analyses, not lonvo-z price guidance.
- Lonvo-z is one treatment with no recurring revenue from the same patient.
- Nex-z leaves Intellia with approximately 75% of development costs and profits after Regeneron’s share.
- Intellia reports one segment, so program-level operating expenses and invested capital cannot be reconstructed.

The company had an accumulated deficit of approximately **$2.920 billion** at September 30, 2026. Accordingly, no demonstrated positive return on invested capital exists. The relevant later-stage question is whether eventual per-patient net revenue exceeds manufacturing, launch, medical-affairs, postmarketing, and continued-R&D cost sufficiently to recover past and future financing.

### Management, incentives, and capital allocation

John Leonard has served as chief executive officer since January 2018 and joined Intellia in 2014. He has more than 30 years of biotechnology and pharmaceutical experience. Source: 2026 proxy, “Director Nominees” and executive biography.

His 2025 total compensation was **$5.064 million**, including a $708,000 salary and $529,230 annual incentive. The board paid 115% of target after weighting 65% of annual objectives to developing medicines, citing early HAELO enrollment completion and progress on MAGNITUDE. Long-term awards combine service, clinical milestones, and total-shareholder-return features. This creates useful clinical-development alignment but can reward milestone progress before commercial value or safety is established. Source: 2026 proxy, “Executive Compensation,” compensation tables and performance-goal discussion.

Capital allocation has primarily been:

- Internal clinical and platform R&D.
- The 2022 Rewrite acquisition: approximately $44.832 million cash net of cash acquired, plus contingent payments that can reach another $130 million.
- The 2025 portfolio and workforce restructuring, including discontinuation of NTLA-3001 and a 27% workforce reduction.
- Commercial infrastructure and payer/treatment-center preparation for lonvo-z.
- Equity issuance and, in 2026, secured debt financing.

There have been no dividends or buybacks. Dilution has been the dominant external financing mechanism. Rewrite has not yet produced disclosed commercial returns, and neither lead product has generated revenue.

### Governance and ownership

There is one voting common-stock class and a classified board. Based on 120.448 million shares outstanding on March 31, 2026, the proxy reported ARK at 11.8%, Vanguard at 10.8%, BlackRock at 7.0%, State Street at 5.3%, Leonard at 1.6%, and all directors and executives as a group at 3.5%. These percentages predate the April follow-on and should not be applied to the October share count. Source: 2026 proxy, “Security Ownership.”

The proxy reported no related-party transaction exceeding $120,000 since January 1, 2025 other than compensation arrangements. Deloitte has audited Intellia since 2015, issued an unqualified opinion on the 2025 financial statements and internal control, and was paid $1.198 million in audit fees plus a small audit-related database fee. Management reported disclosure controls effective at September 30, 2026. Sources: 2025 Form 10-K, Deloitte reports on pp. F-2–F-4; 2026 proxy, audit and related-party sections; 2026 Form 10-Q, Item 4.

No current primary evidence indicates an auditor dispute, restatement, or material weakness.

### Litigation and intellectual-property disputes

Material current proceedings include:

- **BlueAllele v. Intellia**, alleging patent infringement involving bidirectional insertion technology and seeking unspecified damages and injunctive relief. No loss can be reasonably estimated.
- **Aiello derivative litigation**, challenging director compensation. No loss estimate is available.
- A securities case concerning NTLA-3001 disclosures was dismissed on June 18, 2026 with no appeal reported.

Sources: 2026 Form 10-Q, Note 6 and Part II, Item 1, “Legal Proceedings”; Q2 2026 Form 10-Q, legal-proceedings update.

Intellia’s core CRISPR/Cas9 rights depend partly on an exclusive Caribou sublicense to intellectual property originating with the University of California, University of Vienna, and Emmanuelle Charpentier. Relevant patent families include issued patents and pending applications. Intellia says its wholly owned product patent applications, if issued, would expire no earlier than 2037. Foundational CRISPR ownership remains contested through proceedings involving Broad, ToolGen, and Sigma; after a May 2025 Federal Circuit decision, a central interference was remanded to the Patent Trial and Appeal Board. Source: 2025 Form 10-K, Item 1, “Intellectual Property,” and Item 1A, IP risks.

Thus issued licensed IP is a current barrier, but pending product claims are not. Patent expiry, invalidation, license termination, adverse interference decisions, non-infringing design-arounds, and alternative editing technologies are all identified erosion channels.

### Regulation and reimbursement

In-vivo gene editing is subject to the ordinary biologics framework plus gene-therapy-specific CMC, off-target, nonclinical, shedding, long-term follow-up, and clinical requirements. FDA’s current genome-editing guidance addresses product design, manufacturing and testing, nonclinical safety, and clinical-trial design. Source: FDA, [Human Gene Therapy Products Incorporating Human Genome Editing](https://www.fda.gov/regulatory-information/search-fda-guidance-documents/human-gene-therapy-products-incorporating-human-genome-editing), final guidance, January 2024, sections III–VI.

A priority-review acceptance is not approval. Orphan-drug and RMAT designations do not themselves produce revenue or block competitors; orphan exclusivity would arise only after qualifying approval and remains indication-specific.

**Important correction.** Intellia’s 2025 10-K discussed the then-proposed CMS GLOBE model as potentially beginning in October 2026 and creating Part B exposure. The final rule instead begins **January 1, 2027** and excludes orphan-only drugs and certain cell and gene therapies. Whether a future lonvo-z claim would fall within or outside the final model cannot be established before approval, coding, and final payment classification. Sources: CMS, [GLOBE Model](https://www.cms.gov/priorities/innovation/innovation-models/globe), “Model Overview”; CMS, [final-rule release](https://www.cms.gov/newsroom/press-releases/cms-finalizes-new-mandatory-drug-payment-model-deliver-lower-drug-prices-beneficiaries-original), final scope and timing.

### Outside views used only as leads

Outside material was not used to choose forecasts or probabilities:

- HAE patient discussions show both enthusiasm for avoiding lifelong prophylaxis and concern about an irreversible one-time edit, unknown durability, and social-media influence. These are anonymous anecdotes, not representative adoption evidence. Sources: Reddit r/HAE, [“Pills vs cure” discussion](https://www.reddit.com/r/HAE/comments/1rz3ept/curious_pills_vs_cure/) and [lonvo discussion](https://www.reddit.com/r/HAE/comments/1vh3r85/what_do_you_think_about_lonvoz_onetime_treatment/).
- Investor forums raise HAE competition, payer “free-rider” risk when members switch insurers, and capital needs. Crowding and capital needs are verified by filings; the proposed payer behavior remains an unresolved judgment. Sources: Reddit [Intellia discussion](https://www.reddit.com/r/biotech_stocks/comments/1vk7ezt/intellia_theraputics_pt_2/) and [earlier biotech discussion](https://www.reddit.com/r/Biotechplays/comments/1dy7uxf).
- Glassdoor showed 3.5/5 overall and 3.0/5 senior-management ratings across 118 reviews. Reviews are anonymous, self-selected, and cannot establish operating quality. The workforce reduction itself is independently verified. Source: [Glassdoor, Intellia reviews](https://www.glassdoor.co.uk/Reviews/Intellia-Therapeutics-Reviews-E1410664.htm).

## Competitive-advantage assessment

No current evidence supports a **structural moat lasting beyond forecast year 10**. Two current barriers merit moat classification, but both are conditional or time-limited.

1. **Exclusive issued CRISPR/Cas9 rights and trade secrets.** The potential benefit is retained demand, pricing, or licensing economics if a covered product reaches market. The barrier is the exclusive human-therapeutics sublicense to issued foundational patents plus internal trade secrets. It ends with relevant patent expiry, invalidation, adverse ownership proceedings, license termination, or a non-infringing design-around. This moat is outcome-dependent because pending product patents and unapproved products do not yet protect commercial cash flow.

2. **Lonvo-z regulatory-grade evidence and dossier.** The prospective benefit is faster regulatory entry and prescriber confidence. The barrier is a completed randomized Phase 3 program, nonpublic patient-level and manufacturing data, and up to four years of follow-up that a new entrant cannot reproduce immediately. It ends if FDA rejects or materially restricts the product, safety or durability deteriorates, or rivals generate comparable pivotal and long-duration evidence. It is time-boxed rather than structural.

The first barrier is attacked by legal challenge, expiry, design-around, and technological substitution. The second is attacked by competitive trial completion, safety findings, reimbursement restrictions, and patient reluctance toward irreversible editing.

## Required closing tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 67.671 fact | 29.870 fact | 44.654 fact | **52.887 derived** |
| Net income attributable to common | (412.694) fact | (330.350) fact | (316.908) fact | **(426.136) derived** |
| D&A | 9.767 fact | 6.207 fact | 7.387 fact | **8.587 derived** |
| Capex | 1.129 fact | 2.776 fact | 1.003 fact | **2.902 derived** |
| Working-capital investment | 54.698 derived | 28.769 derived | 49.596 derived | **33.871 derived** |
| SBC expense, not added back | 80.219 fact | 45.950 fact | 63.480 fact | **62.689 derived** |

Source: Intellia 2025 Form 10-K, financial statements pp. F-5–F-8; 2026 Form 10-Q, financial statements pp. 3–6 and Note 11.

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Development of gene-editing-based therapies | 67.671 | 57.877 | **(412.694) net loss** | **(519.021) net loss** |
| Unallocated costs | — | — | 0 | 0 |

The filing uses consolidated **net loss** as the segment-profit measure; it does not report segment operating income or an unallocated corporate line. Source: 2025 Form 10-K, Note 16, “Segment Information.”

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Exclusive licensed, issued CRISPR/Cas9 patents and trade secrets | Whole company | Protected IP | Prospective retained demand, pricing, and licensing economics for covered approved products | Exclusive Caribou human-therapeutics sublicense to issued foundational patents, plus nonpublic trade secrets | Relevant expiry, invalidation, adverse PTAB/court result, license termination, or non-infringing design-around | **Outcome-dependent**; no evidence it necessarily survives beyond year 10 |
| Lonvo-z clinical, CMC, patient-level, and long-term evidence base | Whole company | Proprietary data and evidence base | Prospective faster entry and greater regulatory/prescriber confidence | Completed randomized Phase 3 dossier and nonpublic manufacturing/patient data that require years to reproduce | FDA rejection or restrictive label, adverse safety/durability evidence, or rival completion of comparable pivotal and long-duration evidence | **Time-boxed** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Lonvo-z’s 87% randomized attack-rate reduction and one-time outpatient administration | Product merit; a rival can offer comparable efficacy or convenience unless protected by another barrier | Approval, adoption, and competitive outcome evidence |
| BLA acceptance, priority review, RMAT, and orphan designation | Contingent/pre-approval standing; designation is not approval or indication exclusivity | Regulatory outcome and timing |
| Potential orphan exclusivity | Contingent; exists only after qualifying approval | Outcome probability and duration of approved exclusivity |
| Being first or among the first in-vivo CRISPR products | Head start | Launch timing and outcome probability |
| Pending product patents expiring no earlier than 2037 if issued | Contingent or unproven | IP outcome probability |
| Approximately 7,500 treated U.S. HAE adults and high chronic-therapy spending | Market opportunity; attracts entrants and does not block them | Addressable-market analysis |
| Regeneron relationship, genetics center, and mouse models | Support rivals can obtain through other partners; product economics are shared | Funding, execution, and nex-z unit economics |
| CRISPR expertise, culture, R&D spending, and a database of more than 600 samples | Capability/head start without comparative evidence of a cost, yield, quality, or speed rivals cannot match | Execution and clinical-risk assessment |
| Field force, payer outreach, and treatment-center planning | Capability claim; no exclusive channel or contract was disclosed | Commercial execution |
| Cash runway into at least 2028 | Cushion, not a barrier | Funding and dilution risk |
| Collaboration revenue | Cushion/diversification, and highly concentrated in Regeneron | Baseline cash and concentration risk |
| Current company size, historical revenue, clinical enrollment, or installed evidence volume by themselves | Result mistaken for cause | Nowhere unless tied to the evidence-base barrier |
| One-time treatment of a patient | No switching-cost moat: it produces no repeat revenue and consumes its own future demand | Demand depletion and unit economics |
| Manufacturing relationships | Support rivals can obtain; no exclusive capacity, lower cost, or superior yield is demonstrated | Supplier and execution risk |
| Commercial biotechnology financing access | Support rivals can obtain; Intellia has incurred heavy dilution and now secured debt | Funding risk |
| Pipeline programs and preclinical editing modalities | Contingent or unproven | Outcome probabilities, not terminal return |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Will FDA approve lonvo-z by March 10, 2027, and with what label, monitoring, contraindications, or postmarketing requirements? | BLA accepted for priority review; no advisory committee planned at filing. Phase 3 showed an 87% attack-rate reduction through week 28. Sources: 2026 Form 10-Q, Business Updates; NEJM 2026;395:1471–1482, Results | FDA action letter, final label, review documents, REMS decision, and postmarketing commitments |
| What price, gross-to-net rate, coverage conditions, and payment model will lonvo-z obtain? | Company reports commissioned chronic-treatment costs and payer outreach but no price, signed coverage, or net-revenue guidance. Source: November 12 company presentation, HAE commercial slides | Published WAC, payer policies, CMS coding/payment decisions, contracts, and first commercial revenue disclosures |
| How many eligible patients will accept irreversible one-time editing, and how fast can treatment centers process them? | Company estimates about 7,500 treated U.S. adults and reports strong commissioned physician intent; patient forums show both enthusiasm and hesitation. No center throughput or contracted capacity is disclosed | Launch prescriptions, referral-to-infusion conversion, center activation, cancellations, and management disclosure of treated patients |
| Will lonvo-z efficacy and safety remain durable beyond the currently mature follow-up? | Company reports pooled results in 93 patients and up to four years for early cohorts, but later-year sample sizes are smaller and the randomized comparison is short. Source: November 12 Intellia release; NEJM trial | Complete annual long-term-follow-up datasets, denominators by year, retreatment/failure rates, and delayed adverse-event reporting |
| How much does HLA genotyping reduce nex-z’s addressable population, and is it an adequate risk-control mechanism? | Highest liver-test elevations were associated with one HLA allele in company analysis; allele prevalence, sensitivity, specificity, and remaining eligibility are undisclosed. Source: 2026 Form 10-Q, nex-z discussion | Prospective validation, allele prevalence by intended population, FDA agreement, revised protocols/label, and observed post-screening safety |
| Can nex-z demonstrate benefit and commercial relevance against large stabilizer and RNAi franchises? | Pfizer, Alnylam, BridgeBio, and Ionis/AstraZeneca already have established products; exact comparable shares cannot be derived from filings. Sources: cited Q3 2026 competitor filings | MAGNITUDE and MAGNITUDE-2 results, head-to-head or background-therapy evidence, final label, pricing, and actual switching data |
| What will commercial manufacturing yield, per-dose cost, release-cycle time, capacity, and inventory investment be? | Intellia relies on specialized third parties and warns of capacity, quality, and potentially higher COGS; no per-dose figures or supplier concentration are disclosed. Source: 2025 Form 10-K, Manufacturing and Risk Factors | Validated commercial batches, disclosed capacity commitments, inventory, COGS, gross margin, and supplier concentration |
| Will the licensed CRISPR estate survive ownership disputes and BlueAllele’s claims, and will product patents issue with useful scope? | Foundational patents are licensed but challenged; product applications are pending; BlueAllele seeks damages and injunction. Source: 2025 Form 10-K, Intellectual Property; 2026 Form 10-Q, Legal Proceedings | PTAB and appellate decisions, issued product claims, license amendments, BlueAllele disposition, and freedom-to-operate opinions |
| Is current liquidity sufficient through approval and launch without another material equity issuance? | $614.807 million unrestricted liquidity at September 30, $75 million secured principal debt, substantial lease commitments, raw TTM owner cash of $(396.815) million, and management runway guidance into at least 2028. Shares have risen 88.44% since 2021 year-end | Quarterly burn after launch build, actual inventory and payer-timing needs, milestone receipts, debt-draw conditions, and future financing disclosures |
| What is the correct minimum operating-liquidity reserve and therefore true excess cash? | This analysis uses a $200 million judgment versus $177.587 million of six-month TTM CFO burn; the debt covenant requires only $50 million, while launch volatility may require more | Launch working-capital plan, contracted manufacturing payments, quarterly cash guidance, and demonstrated commercial collection cycle |