# CrowdStrike — Reinforce

**Revised probability-weighted value is $31.56 per share, down from $34.70.** CrowdStrike’s own filings support a slower decline in stock-based compensation and more ongoing R&D than the model assumed. The new evidence did not establish a better figure for Falcon deployment growth, selling costs or subscription delivery margins. All five outcome probabilities are retained.

The valuation date is **December 1, 2026**. Sources were retrieved on that date. The model uses the same **9.68% discount rate**, **3.50% perpetual growth**, **1.056955521 billion diluted shares**, **$4.769596 billion opening excess assets** and **41.14498% debt share of invested capital**. Dollar amounts are U.S. dollars. Forecast schedules are in billions, except per-share values and ratios.

## Research on the five largest assumptions

The screen reran the model at both ends of **47 input ranges**, changing one assumption per run. The ranges are judgments based on the earlier stages’ filed history, contract terms and operating evidence. They are conditional on each outcome, so each test preserves its cause and leaves its probability fixed. The five selected assumptions had the largest absolute differences between endpoint values. The original script reproduces the $34.70 value with no overrides. The tests for what would raise or lower the five figures were recorded before the new source research. [Model stage](</C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/03-model.md>) · [Evidence tests](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/04-reinforce-evidence-tests.md) · [Screen and revised model](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/04-reinforce-sensitivity.ps1)

### N1 — Falcon deployments and paid usage

Muskegon’s signed 36-month agreement lists **220 Falcon Endpoint Protection Enterprise bundles** at **$66.48** each and **300 Identity Threat Protection accounts** at **$45.65** each, both sourced line prices for the contract term. The **$61,013.29** contract also lists Prevent and Insight at zero incremental line price, and the city expected **$32,202** of grant reimbursement. This establishes that a buyer pays separately for some additional coverage and gets other modules within the bundle. It gives limited evidence on renewal demand at an unsubsidized price. The New York State Comptroller also records a **$2,369,744.40** CrowdStrike Identity Module contract, with **$0** of expenditures shown in the retrieved record. That supports the purchase mechanism, while actual recognized sales are unverified. [City of Muskegon, signed contract 012063, pricing summary and initial term](https://www.muskegon-mi.gov/documents/view/63/6548/) · [City of Muskegon, January 27 minutes, consent agenda item H](https://muskegon-mi.gov/documents/view/1/6463/) · [New York State Comptroller, Open Book New York, contract OC0003314](https://wwe2.osc.state.ny.us/transparency/contracts/contracttransactions.cfm?Contract=0000000000000000000173962)

The UK Competition and Markets Authority’s October proposed decision records a customer moving to Defender for Endpoint because it was already paid for. Its footnote also records a customer choosing CrowdStrike despite having Defender in its bundle. The first buyer’s previous endpoint vendor is unspecified. These are observed purchasing mechanisms for both continued Falcon attachment and bundle displacement. The evidence does not establish their frequency or the change in paid seats across renewals. I kept the model’s deployment paths and the weigh-stage probabilities. [UK Competition and Markets Authority, *Microsoft’s business software ecosystem, Proposed decision*, §4.246 and footnote 467](https://assets.publishing.service.gov.uk/media/6ad1dfa3e5db84746b4796dd/Proposed_decision__1_.pdf#page=99)

### N2 — Stock-based compensation

CrowdStrike’s filed P&L SBC rose from **$149.675 million** in FY21 to **$309.952 million** in FY22 and **$526.504 million** in FY23. Against filed revenues of **$874.438 million**, **$1,451.594 million** and **$2,241.236 million**, those were **17.12%, 21.35% and 23.49%**, derived. The July 2026 filing shows the same pressure at a larger scale. In H1 FY27, expense was **$674.617 million** on **$2,856.526 million** of revenue, or **23.62%**, up from **23.20%** a year earlier. The filing also disclosed **$2.3 billion** of unrecognized RSU expense over a weighted-average **2.5 years**. That last figure anchors near-term persistence and does not determine mature expense. [CrowdStrike FY23 Form 10-K, Item 7 results and Stock-Based Compensation Expense table](https://www.sec.gov/Archives/edgar/data/1535527/000153552723000008/crwd-20230131.htm) · [CrowdStrike July 2026 Form 10-Q, operations and Note 9, Restricted Stock Units and Stock-Based Compensation Expense](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000031/crwd-20260731.htm)

ServiceNow demonstrates that dilution expense can grow more slowly than revenue at scale. Its derived P&L SBC ratio declined from **15.90%** in 2024 to **14.72%** in 2025, using **$1.746 billion / $10.984 billion** and **$1.955 billion / $13.278 billion**, respectively. Zscaler’s employee FAQ confirms that its existing compensation and equity arrangements remain operative through closing, subject to the merger agreement, and says decisions about the combined organization are pending. CrowdStrike’s own history supports retaining more recurring compensation expense. ServiceNow checks the plausibility of a continued long-term decline. I raised the P10 SBC ratio by **1.25 percentage points** in A–C and **0.50 points** in D. D already assumed the highest mature ratio and a smaller operation. The increments are judgments and leave cash compensation assumptions unchanged. [ServiceNow 2025 Form 10-K, Item 7 revenue and operating income reconciliation](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) · [Zscaler November 2026 Rule 425 employee FAQ, Q5 and Q7–Q10](https://www.sec.gov/Archives/edgar/data/1713683/000119312526472549/d130590d425.htm)

### N3 — Selling costs apart from the SBC revision

CrowdStrike’s selling expenses excluding SBC fell from **36.30% to 33.57%** of revenue from FY22 to FY23, derived. Cash outlays for deferred contract acquisition costs fell from **16.14% to 13.33%** of sales over that interval, although the research-stage TTM ratio was back at **13.88%**. The July 2026 filing shows a more recent decline in selling expenses excluding SBC, from **32.97% to 29.34%** in the first-half comparison. The two measures matter because reported selling expense amortizes deferred commissions, while the current outlay affects working capital. [CrowdStrike FY23 Form 10-K, Item 7 operating expenses and operating cash flows and Stock-Based Compensation Expense table](https://www.sec.gov/Archives/edgar/data/1535527/000153552723000008/crwd-20230131.htm) · [CrowdStrike July 2026 Form 10-Q, operations, Note 9 and Item 2 Selling and Marketing](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000031/crwd-20260731.htm) · [CrowdStrike FY26 Form 10-K and October 2026 Form 10-Q, cash-flow statements](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm)

The Microsoft Marketplace agreement lets eligible buyers use existing Azure commitments for Falcon, reducing procurement friction. CrowdStrike’s binding partner terms permit multiple levels of resale and reference discounts governed by its partner guide. The public terms give no net commission or channel margin. Zscaler says existing sales commission plans continue through closing, leaving the post-close economics unsettled. The filed cost trend supports some future selling leverage. It does not show a repeatable savings rate for joint sales or the net burden from resellers. I kept the selling-cost paths before the mechanical allocation of incremental SBC. [Microsoft and CrowdStrike, February 18, 2026 Marketplace announcement, customer purchasing provisions](https://ir.crowdstrike.com/news-releases/news-release-details/microsoft-and-crowdstrike-announce-falcon-platform-now-available/) · [CrowdStrike Partner Program Terms, §§4.2–5.2](https://www.crowdstrike.com/en-us/legal/partner-program-terms/) · [Zscaler November 2026 Rule 425 employee FAQ, Q8](https://www.sec.gov/Archives/edgar/data/1713683/000119312526472549/d130590d425.htm)

### N4 — Subscription delivery margins

AWS and CrowdStrike’s infrastructure director document a deployed system for rightsizing, utilization reporting and managing cloud commitments. It supports a mechanism for reducing delivery cost. They disclose no savings, effective rates or delivery cost per workload. CrowdStrike’s own derived subscription gross margin fell from **76.98% in FY21 to 75.77% in FY23** during strong growth. More recent quarters show recovery, including **79.11%** in October 2026. Scale has helped in some periods, with room for infrastructure and workload mix to offset it in others. [AWS Cloud Financial Management, *How Dedicated Account Delegation Helped CrowdStrike Manage Costs*, business challenge and implementation](https://aws.amazon.com/blogs/aws-cloud-financial-management/how-dedicated-account-delegation-helped-crowdstrike-manage-costs/) · [CrowdStrike FY23 Form 10-K, Item 7 subscription revenue and cost of revenue](https://www.sec.gov/Archives/edgar/data/1535527/000153552723000008/crwd-20230131.htm) · [CrowdStrike October 2026 Form 10-Q, subscription revenue and cost](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm)

Cloudflare’s filed gross margin declined from **77% to 75%** in 2025. The company identified higher network and capacity costs and **$45.2 million** of additional depreciation from server acquisitions and deployments. Datadog reported **$149.8 million** of higher third-party cloud hosting and software costs in 2025. These are checks on the downside mechanism, with different offerings and delivery mixes. CrowdStrike’s supplier arrangements lack the unit rates and utilization data needed to establish a better midpoint. I kept the underlying delivery margins across A–D and included the separately estimated gross-profit share of incremental SBC. [Cloudflare 2025 Form 10-K, Item 7 Cost of Revenue and Gross Margin](https://www.sec.gov/Archives/edgar/data/1477333/000147733326000016/cloud-20251231.htm) · [Datadog 2025 Form 10-K, Item 7 Cost of Revenue and Gross Margin](https://www.sec.gov/Archives/edgar/data/1561550/000162828026008819/ddog-20251231.htm)

### N5 — R&D apart from the SBC revision

CrowdStrike’s **R&D excluding SBC** grew from **$269.256 million in FY22** to **$433.653 million in FY23**, or from **18.55% to 19.35%** of sales. The July filing shows **$457.711 million** and **$575.373 million** in the first-half comparison, both **20.14%** of sales. These derived ratios isolate the spend tested here from the change under N2. The July quarter’s MD&A separately attributes expense growth to **17%** higher average R&D headcount, **$12.5 million** more cloud hosting and related costs, and other items. The FY25 efficiency plan affected approximately **500 roles**, with hiring still focused on product engineering and customer-facing roles. The plan describes potential productivity from AI and a common platform. The realized spending through July supports a slower decline in non-SBC engineering costs than the model implied. [CrowdStrike FY23 Form 10-K, Item 7 and Stock-Based Compensation Expense table](https://www.sec.gov/Archives/edgar/data/1535527/000153552723000008/crwd-20230131.htm) · [CrowdStrike July 2026 Form 10-Q, operations, Note 9 and Item 2 R&D](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000031/crwd-20260731.htm) · [CrowdStrike May 2025 Form 8-K Exhibit 99.1, workforce and operating-model sections](https://www.sec.gov/Archives/edgar/data/1535527/000110465925045244/tm2514190d1_ex99-1.htm)

CrowdStrike’s congressional testimony documents broader validation and two independent engineering reviews following the outage. FedRAMP’s 2026 rules also set continuing monitoring and assessment requirements. These sources establish continuing work, with no dollar allocation. Zscaler’s filed R&D grew from **$499.8 million** in FY24 to **$903.4 million** in FY26. I added **1.00 / 1.50 / 1.25 / 0.75 percentage points** to mature R&D before the N2 allocation in A/B/C/D. The largest increase is in B, where the outcome requires maintaining parallel products. A allows shared engineering. C still funds Falcon’s adjacent products independently. D retains the scope reductions already in its operating path. The figures are judgments from the company’s cost trajectory and the work each case requires. [U.S. House Homeland Security subcommittee hearing, September 24, 2024, CrowdStrike written statement, remediation items 2–6](https://www.govinfo.gov/content/pkg/CHRG-118hhrg60030/html/CHRG-118hhrg60030.htm) · [FedRAMP, *Consolidated Rules for 2026*, Rev5 deadlines and ongoing certification](https://www.fedramp.gov/2026/providers/updating/deadlines/rev5/) · [Zscaler FY26 Form 10-K, Item 1 Research and Development](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm)

## Revised drivers and schedules

The N2 and N5 increments follow the same fractions of the mature change from P2 to P10: **12%, 22%, 34%, 48%, 62%, 75%, 85%, 94%, 100%**. P1 is unchanged. Incremental SBC is allocated **11% to cost of revenue, 27% to sales and marketing, 42% to R&D, and 20% to G&A**, a judgment informed by the two companies’ filed functional breakdowns. It is expensed once. The N5 increase affects R&D separately. P10 required net investment and capex are recalculated from the new operating margin, with the terminal return on new capital unchanged. In D, lower earnings reduce borrowing capacity in P5 under the existing lender screen. [CrowdStrike July 2026 Form 10-Q, Note 9 functional SBC table](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000031/crwd-20260731.htm) · [Zscaler October 2026 earnings exhibit, statements of operations, footnote 1](https://www.sec.gov/Archives/edgar/data/1713683/000119312526470942/d255961dex991.htm)

| ID | P10 SBC / revenue, before → after | P10 R&D / revenue, before → after including both findings | P10 operating margin, before → after | P10 capex, before → after |
|---|---:|---:|---:|---:|
| A | 12.00% → 13.25% | 22.10% → 23.63% | 25.37% → 23.12% | 3.60 → 3.48 |
| B | 14.30% → 15.55% | 23.20% → 25.23% | 18.87% → 16.12% | 2.60 → 2.46 |
| C | 12.80% → 14.05% | 22.20% → 23.98% | 22.74% → 20.24% | 1.89 → 1.81 |
| D | 14.50% → 15.00% | 22.70% → 23.66% | 9.33% → 8.08% | 1.14 → 1.10 |

Revenue, D&A, working capital, other reinvestment and event costs retain their original paths. The updated rows below show the affected income, cash flow, operating balance sheet and tax attribute schedules. **Operating costs** are gross profit / sales and marketing / R&D / G&A / SBC memorandum. **Cash flow** is capex / net borrowing / owner cash flow / PV to legacy holders. **Operating balances** are productive fixed assets and intangibles / invested capital / face debt / operating common equity. **Tax balances** are federal loss / credit carryforwards. All figures are derived.

| ID | P | Operating costs | EBIT / margin | Interest / tax / net income | Cash flow | Operating balances | Tax balances |
|---|---:|---|---|---|---|---|---|
| A | 2 | 10.48 / 4.64 / 3.77 / 1.52 / 3.08 | 0.04 / 0.32% | 0.07 / 0.11 / −0.14 | 1.60 / 0.18 / −0.40 / −0.28 | 4.50 / 3.65 / 2.83 / 0.82 | 2.60 / 0.23 |
| A | 3 | 12.59 / 5.29 / 4.31 / 1.66 / 3.44 | 0.98 / 6.05% | 0.17 / 0.13 / 0.68 | 1.78 / 0.05 / 0.61 / 0.39 | 5.24 / 3.76 / 2.88 / 0.89 | 2.30 / 0.23 |
| A | 4 | 14.82 / 5.87 / 4.83 / 1.79 / 3.78 | 2.16 / 11.45% | 0.18 / 0.25 / 1.73 | 1.92 / −0.01 / 1.75 / 1.02 | 5.94 / 3.73 / 2.86 / 0.87 | 1.27 / 0.21 |
| A | 5 | 17.20 / 6.48 / 5.38 / 1.93 / 4.08 | 3.34 / 15.38% | 0.18 / 0.45 / 2.71 | 2.08 / −0.06 / 2.79 / 1.48 | 6.61 / 3.58 / 2.80 / 0.78 | 0.00 / 0.17 |
| A | 6 | 19.66 / 7.03 / 5.98 / 2.09 / 4.31 | 4.54 / 18.40% | 0.18 / 0.90 / 3.46 | 2.29 / −0.08 / 3.57 / 1.73 | 7.33 / 3.40 / 2.73 / 0.67 | 0.00 / 0.02 |
| A | 7 | 22.11 / 7.58 / 6.61 / 2.23 / 4.43 | 5.68 / 20.56% | 0.17 / 1.30 / 4.21 | 2.51 / −0.05 / 4.28 / 1.88 | 8.11 / 3.29 / 2.68 / 0.61 | 0.00 / 0.00 |
| A | 8 | 24.41 / 8.15 / 7.21 / 2.38 / 4.52 | 6.69 / 21.99% | 0.17 / 1.56 / 4.95 | 2.74 / 0.00 / 4.95 / 1.99 | 8.99 / 3.29 / 2.68 / 0.61 | 0.00 / 0.00 |
| A | 9 | 26.39 / 8.66 / 7.75 / 2.54 / 4.58 | 7.45 / 22.74% | 0.17 / 1.75 / 5.54 | 2.95 / 0.12 / 5.37 / 1.97 | 9.99 / 3.57 / 2.80 / 0.78 | 0.00 / 0.00 |
| A | 10 | 27.72 / 9.00 / 8.13 / 2.63 / 4.56 | 7.96 / 23.12% | 0.18 / 1.87 / 5.91 | 3.48 / 0.44 / 5.28 / 1.76 | 11.48 / 4.65 / 3.24 / 1.41 | 0.00 / 0.00 |
| B | 2 | 10.12 / 4.62 / 3.72 / 1.51 / 3.06 | −0.14 / −1.03% | 0.07 / 0.11 / −0.32 | 1.53 / 0.31 / −0.76 / −0.53 | 4.45 / 3.96 / 2.96 / 1.01 | 2.60 / 0.23 |
| B | 3 | 11.60 / 5.09 / 4.12 / 1.62 / 3.36 | 0.52 / 3.44% | 0.18 / 0.12 / 0.22 | 1.66 / 0.17 / −0.03 / −0.02 | 5.15 / 4.38 / 3.13 / 1.25 | 2.60 / 0.23 |
| B | 4 | 13.06 / 5.50 / 4.48 / 1.72 / 3.59 | 1.24 / 7.36% | 0.20 / 0.14 / 0.91 | 1.78 / 0.16 / 0.69 / 0.40 | 5.82 / 4.76 / 3.28 / 1.47 | 2.06 / 0.23 |
| B | 5 | 14.52 / 5.87 / 4.86 / 1.80 / 3.78 | 1.95 / 10.43% | 0.21 / 0.22 / 1.53 | 1.87 / 0.11 / 1.37 / 0.73 | 6.49 / 5.02 / 3.39 / 1.63 | 1.15 / 0.21 |
| B | 6 | 15.94 / 6.23 / 5.23 / 1.88 / 3.93 | 2.59 / 12.63% | 0.21 / 0.31 / 2.06 | 2.01 / 0.15 / 1.84 / 0.89 | 7.20 / 5.40 / 3.55 / 1.85 | 0.00 / 0.19 |
| B | 7 | 17.29 / 6.57 / 5.61 / 1.97 / 4.02 | 3.13 / 14.14% | 0.22 / 0.60 / 2.31 | 2.15 / 0.19 / 2.04 / 0.90 | 7.99 / 5.86 / 3.74 / 2.12 | 0.00 / 0.09 |
| B | 8 | 18.58 / 6.91 / 5.99 / 2.05 / 4.06 | 3.63 / 15.25% | 0.24 / 0.72 / 2.67 | 2.28 / 0.22 / 2.35 / 0.95 | 8.85 / 6.39 / 3.96 / 2.43 | 0.00 / 0.00 |
| B | 9 | 19.67 / 7.24 / 6.33 / 2.12 / 4.06 | 3.98 / 15.85% | 0.25 / 0.90 / 2.84 | 2.41 / 0.30 / 2.41 / 0.88 | 9.79 / 7.11 / 4.25 / 2.86 | 0.00 / 0.00 |
| B | 10 | 20.54 / 7.51 / 6.62 / 2.19 / 4.08 | 4.23 / 16.12% | 0.27 / 0.95 / 3.01 | 2.46 / 0.31 / 2.56 / 0.86 | 10.73 / 7.87 / 4.57 / 3.31 | 0.00 / 0.00 |
| C | 2 | 6.76 / 2.98 / 2.44 / 0.96 / 1.95 | 0.22 / 2.48% | 0.03 / 0.07 / 0.11 | 0.95 / 0.09 / −0.02 / −0.02 | 3.14 / 2.53 / 1.02 / 1.52 | 2.60 / 0.23 |
| C | 3 | 7.94 / 3.35 / 2.75 / 1.04 / 2.13 | 0.73 / 7.17% | 0.06 / 0.08 / 0.59 | 1.07 / 0.10 / 0.45 / 0.34 | 3.62 / 2.78 / 1.12 / 1.66 | 2.25 / 0.22 |
| C | 4 | 9.10 / 3.65 / 3.01 / 1.09 / 2.29 | 1.32 / 11.35% | 0.07 / 0.16 / 1.10 | 1.15 / 0.09 / 0.97 / 0.67 | 4.09 / 3.00 / 1.21 / 1.79 | 1.60 / 0.21 |
| C | 5 | 10.24 / 3.94 / 3.30 / 1.18 / 2.43 | 1.83 / 14.00% | 0.08 / 0.22 / 1.54 | 1.24 / 0.10 / 1.39 / 0.87 | 4.57 / 3.25 / 1.31 / 1.94 | 0.69 / 0.20 |
| C | 6 | 11.40 / 4.22 / 3.56 / 1.22 / 2.51 | 2.39 / 16.54% | 0.08 / 0.37 / 1.94 | 1.33 / 0.08 / 1.83 / 1.05 | 5.07 / 3.44 / 1.39 / 2.05 | 0.00 / 0.16 |
| C | 7 | 12.49 / 4.49 / 3.83 / 1.28 / 2.56 | 2.89 / 18.27% | 0.09 / 0.58 / 2.22 | 1.42 / 0.09 / 2.09 / 1.09 | 5.60 / 3.66 / 1.48 / 2.18 | 0.00 / 0.06 |
| C | 8 | 13.48 / 4.75 / 4.09 / 1.33 / 2.60 | 3.32 / 19.47% | 0.09 / 0.71 / 2.51 | 1.52 / 0.12 / 2.35 / 1.12 | 6.17 / 3.94 / 1.60 / 2.35 | 0.00 / 0.00 |
| C | 9 | 14.34 / 4.96 / 4.34 / 1.40 / 2.62 | 3.63 / 20.07% | 0.10 / 0.85 / 2.69 | 1.61 / 0.16 / 2.46 / 1.07 | 6.80 / 4.32 / 1.75 / 2.57 | 0.00 / 0.00 |
| C | 10 | 15.03 / 5.19 / 4.55 / 1.45 / 2.67 | 3.84 / 20.24% | 0.11 / 0.90 / 2.83 | 1.81 / 0.26 / 2.46 / 0.98 | 7.58 / 4.96 / 2.01 / 2.95 | 0.00 / 0.00 |
| D | 2 | 9.29 / 4.39 / 3.46 / 1.46 / 2.90 | −0.59 / −4.78% | 0.09 / 0.10 / −0.78 | 1.26 / 0.00 / −2.21 / −1.54 | 4.20 / 4.63 / 2.65 / 1.98 | 2.60 / 0.23 |
| D | 3 | 9.15 / 4.47 / 3.40 / 1.50 / 2.85 | −0.62 / −5.00% | 0.20 / 0.10 / −0.93 | 1.17 / 0.00 / −2.05 / −1.30 | 4.54 / 5.75 / 2.65 / 3.10 | 2.60 / 0.23 |
| D | 4 | 8.81 / 4.29 / 3.22 / 1.43 / 2.69 | −0.32 / −2.64% | 0.21 / 0.10 / −0.63 | 1.04 / 0.00 / −1.57 / −0.91 | 4.79 / 6.69 / 2.65 / 4.04 | 2.60 / 0.23 |
| D | 5 | 8.73 / 4.20 / 3.11 / 1.37 / 2.51 | −0.05 / −0.45% | 0.21 / 0.10 / −0.36 | 0.88 / 0.06 / −0.69 / −0.37 | 4.87 / 7.08 / 2.71 / 4.37 | 2.60 / 0.23 |
| D | 6 | 8.86 / 4.17 / 3.07 / 1.30 / 2.35 | 0.27 / 2.17% | 0.22 / 0.10 / −0.05 | 0.89 / 0.09 / −0.18 / −0.09 | 5.02 / 7.30 / 2.80 / 4.50 | 2.60 / 0.23 |
| D | 7 | 9.12 / 4.21 / 3.09 / 1.26 / 2.24 | 0.54 / 4.26% | 0.22 / 0.10 / 0.21 | 0.92 / 0.05 / 0.14 / 0.06 | 5.22 / 7.43 / 2.85 / 4.58 | 2.60 / 0.23 |
| D | 8 | 9.43 / 4.27 / 3.13 / 1.24 / 2.14 | 0.80 / 6.12% | 0.23 / 0.10 / 0.46 | 0.98 / 0.06 / 0.37 / 0.15 | 5.47 / 7.59 / 2.92 / 4.67 | 2.45 / 0.23 |
| D | 9 | 9.78 / 4.37 / 3.20 / 1.22 / 2.10 | 0.99 / 7.33% | 0.23 / 0.11 / 0.65 | 1.05 / 0.08 / 0.53 / 0.19 | 5.79 / 7.79 / 3.00 / 4.79 | 2.10 / 0.23 |
| D | 10 | 10.15 / 4.48 / 3.30 / 1.24 / 2.09 | 1.13 / 8.08% | 0.24 / 0.11 / 0.78 | 1.10 / 0.12 / 0.61 / 0.20 | 6.14 / 8.07 / 3.12 / 4.95 | 1.64 / 0.22 |

The terminal \(R\) is **17.00%, 14.00%, 15.00% and 9.68%** for A–D, and the reinvested share of NOPAT is **20.59%, 25.00%, 23.33% and 36.16%**, respectively. The PV of acquired excess assets remains **$2.753678 billion** in A, B and D. D’s lower earnings leave more federal tax attributes unutilized at P10. The original convention of using unshielded steady-state terminal tax still applies. All going-concern equity values remain above zero. E retains **−$0.76 per share** unfloored and **$0.00** floored.

| ID | P11 revenue / EBIT / NOPAT | P11 interest / tax / net income | P11 capex / net investment / borrowing / owner cash flow | Terminal value before ownership allocation / PV of explicit cash flow / PV of terminal | Value per share |
|---|---|---|---|---|---:|
| A | 35.63 / 8.24 / 6.26 | 0.20 / 1.93 / 6.10 | 3.60 / 1.29 / 0.53 / 5.35 | 86.51 / 11.72 / 28.88 | $45.53 |
| B | 27.14 / 4.38 / 3.33 | 0.29 / 0.98 / 3.11 | 2.55 / 0.83 / 0.34 / 2.62 | 42.36 / 4.84 / 14.14 | $25.08 |
| C | 19.64 / 3.97 / 3.02 | 0.13 / 0.92 / 2.92 | 1.87 / 0.70 / 0.29 / 2.51 | 40.61 / 6.97 / 16.12 | $26.36 |
| D | 14.43 / 1.17 / 0.89 | 0.25 / 0.22 / 0.70 | 1.13 / 0.32 / 0.13 / 0.51 | 8.22 / −3.81 / 2.74 | $6.11 |

The decimal reruns passed the known discount calculation, the opening and annual balance checks, the terminal reinvestment check and the probability-total check. The model script accepts optional input configurations. Run the reinforce script with `-Screen` for the original endpoint tests, with no arguments for the revised model, and with `-Log` for the sequential change bridge. [Reinforce model and screen](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/04-reinforce-sensitivity.ps1) · [Evidence calculations](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/04-reinforce-evidence-metrics.ps1)

## Other screened assumptions

The table shows the other **42** tests against the original model. A range marked **pp** is a percentage-point change to the modeled path. A range marked **%** is an input level. Growth adjustments fade toward P10. Mature operating ratios phase in. The timing test models the shift in PV of target cash and approximates the short operating stub as neutral, consistent with the model’s closing convention. These tests retain the underlying sourced balances and contractual amounts except where a range explicitly tests their realization. [Model stage, Material assumptions and evidence](</C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/03-model.md>) · [Screen inputs, evidence anchors and exact outputs](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/04-reinforce-sensitivity.ps1)

| Assumption | Tested input endpoints | Weighted value at low input / high input |
|---|---|---:|
| G&A intensity | −1.6 to +1.9 pp | 36.811 / 32.199 |
| Falcon realized-price growth | −1.8 to +1.2 pp | 32.270 / 36.451 |
| P1 February–November sales | $5.78bn to $6.61bn | 33.111 / 36.114 |
| Explicit cash capex through P9 | −1.6 to +2.4 pp | 35.806 / 33.049 |
| Perpetual growth | 3.05% to 4.10% | 33.662 / 36.356 |
| Zscaler deployment growth | −3.8 to +3.0 pp | 33.341 / 35.926 |
| Blended income tax | 21.5% to 27.5% | 35.646 / 33.381 |
| New-capital returns, A/B/C | 12.0% / 10.5% / 11.0% to 21.0% / 17.0% / 19.0% | 33.385 / 35.357 |
| D&A intensity | −1.1 to +1.3 pp | 33.944 / 35.600 |
| Zscaler P2 sales change | −$0.37bn to +$0.40bn | 34.014 / 35.449 |
| Deferred revenue ratio | −6.5 to +6.0 pp | 34.025 / 35.330 |
| Recurring bolt-on spending | 0.55× to 1.55× | 35.209 / 34.086 |
| Positive modeled draws lenders fund | 60% to 100% | 33.707 / 34.704 |
| Zscaler realized-price growth | −1.4 to +1.0 pp | 34.136 / 35.129 |
| Legacy ownership after closing | 83.334% to 86.50% | 34.471 / 35.431 |
| Zscaler pre-close cash movement | −$0.65bn to +$0.78bn | 34.331 / 35.151 |
| Trade receivables ratio | −2.6 to +3.3 pp | 34.975 / 34.359 |
| FY27 Q4 recognized after valuation date | 61% to 72% | 34.412 / 34.978 |
| Finite event charges | 0.62× to 1.65× | 34.908 / 34.352 |
| CRWD opening minimum cash | $0.42bn to $0.78bn | 34.927 / 34.375 |
| Deferred commissions ratio | −2.7 to +2.5 pp | 34.985 / 34.443 |
| Services gross margin | 12% to 24% | 34.486 / 35.008 |
| P1 February–November services sales | $0.267bn to $0.318bn | 34.930 / 34.468 |
| Refinancing coupon | −0.8 to +1.3 pp | 34.877 / 34.422 |
| Services growth | −2.2 to +3.3 pp | 34.867 / 34.427 |
| Diluted shares | 1.052189bn to 1.064490bn | 34.861 / 34.458 |
| Other operating net asset ratio | −1.5 to +1.9 pp | 34.860 / 34.505 |
| CRWD November cash movement | −$0.17bn to +$0.20bn | 34.544 / 34.891 |
| Fiddler purchase cash | $0 to $0.43bn | 34.985 / 34.682 |
| Forecast minimum operating cash ratio | −1.3 to +1.6 pp | 34.839 / 34.537 |
| Zscaler share-cap cash fallback | $0 to $0.40bn | 34.704 / 34.474 |
| Minimum cash tax / sales | 0.48% to 1.07% | 34.765 / 34.642 |
| Usable federal loss carryforwards | $1.35bn to $2.60bn | 34.587 / 34.704 |
| Closing cash timing around P1 end | −0.33 to +0.17 years | 34.771 / 34.670 |
| Usable federal tax credits | $0 to $0.227bn | 34.607 / 34.704 |
| Zscaler minimum operating cash | $0.23bn to $0.43bn | 34.712 / 34.688 |
| U.S. share of taxable income | 57% to 73% | 34.698 / 34.708 |
| E platform sale proceeds | $0.55bn to $2.55bn | 34.704 / 34.705 |
| D lender leverage limit | 2.5× to 5.5× | 34.703 / 34.704 |
| D lender interest coverage requirement | 2.5× to 4.0× | 34.704 / 34.703 |
| E resolution timing | P2 to P7 | 34.704 / 34.704 |
| E uninsured claims | 0.65× to 1.55× | 34.704 / 34.704 |

## Evidence

Endpoints are isolated reruns of the original $34.70 model. The low input is presented first, including for cost assumptions where it produces the higher value.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---|---|---|---|
| N1 | Falcon deployments and paid usage, A–D | P2 growth **19.0% / 16.1% / 17.9% / 10.5%** in A/B/C/D. Test **−4.5 to +3.6 pp** early, with 60% of the move in D and all moves tapering through P10 | **$29.53 / $39.67** | Paid expansions across successive renewals raise it. Seat losses, bundled replacements or expiring subsidies lower it | Paid identity coverage, grant support and competing buyer choices appear in [Muskegon contract and minutes](https://www.muskegon-mi.gov/documents/view/63/6548/), [New York contract OC0003314](https://wwe2.osc.state.ny.us/transparency/contracts/contracttransactions.cfm?Contract=0000000000000000000173962) and the [CMA proposed decision, §4.246 and n.467](https://assets.publishing.service.gov.uk/media/6ad1dfa3e5db84746b4796dd/Proposed_decision__1_.pdf#page=99) | **Kept.** Both adoption and displacement are observed. Comparable paid renewal cohorts are missing |
| N2 | Mature SBC, A–D | P10 **12.0% / 14.3% / 12.8% / 14.5%**. Test **−2.5 to +5.0 pp** | **$38.00 / $28.10** | Persistent refreshes and equity-intensive hiring raise it. Slower grant expense with stable hiring lowers it | CrowdStrike’s ratio stayed above 23% in the latest first half and was about 23.5% in FY23. ServiceNow achieved a decline at scale. [CRWD July 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000031/crwd-20260731.htm) · [CRWD FY23 10-K, Stock-Based Compensation Expense](https://www.sec.gov/Archives/edgar/data/1535527/000153552723000008/crwd-20230131.htm) · [ServiceNow 2025 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) | **13.25% / 15.55% / 14.05% / 15.00%.** The prior decline was steeper than the observed expense history supports |
| N3 | Mature selling cost at unchanged SBC, A–D | P10 modeled S&M **25.8% / 28.3% / 27.0% / 32.0%**. Test **−3.2 to +4.2 pp** | **$38.92 / $29.17** | Duplicate sales capacity or higher commissions raise it. Repeatable lower acquisition and paid renewal costs lower it | Selling costs excluding SBC have fallen. Channel terms disclose the route to market and omit net economics. [CRWD July 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000031/crwd-20260731.htm) · [CrowdStrike Partner Program Terms, §§4.2–5.2](https://www.crowdstrike.com/en-us/legal/partner-program-terms/) · [Zscaler FAQ, Q8](https://www.sec.gov/Archives/edgar/data/1713683/000119312526472549/d130590d425.htm) | **Kept before the N2 allocation.** The observed efficiency fits the modeled direction, and post-close commission economics are unknown |
| N4 | Mature subscription delivery margin, A–D | P10 Falcon **82.5% / 80.5% / 81.5% / 74.5%**. Zscaler **81.0% / 79.0% / — / 74.5%**. Test **−3.2 to +2.1 pp** | **$30.59 / $37.40** | Falling delivery costs per protected or ingested unit raise it. Unused committed capacity or costlier workloads lower it | AWS documents implemented cost controls. Issuer filings show hosting and equipment can absorb scale savings. [AWS, CrowdStrike cost-management case](https://aws.amazon.com/blogs/aws-cloud-financial-management/how-dedicated-account-delegation-helped-crowdstrike-manage-costs/) · [CRWD FY23 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1535527/000153552723000008/crwd-20230131.htm) · [Cloudflare 2025 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1477333/000147733326000016/cloud-20251231.htm) | **Kept before the N2 allocation.** No disclosed workload economics settle the balance between savings and capacity costs |
| N5 | Mature R&D at unchanged SBC, A–D | P10 modeled R&D **22.1% / 23.2% / 22.2% / 22.7%**. Test **−2.2 to +2.8 pp** | **$37.60 / $31.01** | Parallel engineering, assurance and staffing needs raise it. Demonstrated engineering reuse or sustained productivity gains lower it | Non-SBC R&D held at **20.14%** in the latest first-half comparison. CrowdStrike’s workforce plan prioritized continued product engineering hiring. [CRWD July 10-Q, Item 2 and Note 9](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000031/crwd-20260731.htm) · [May 2025 workforce exhibit](https://www.sec.gov/Archives/edgar/data/1535527/000110465925045244/tm2514190d1_ex99-1.htm) · [FedRAMP Rev5 deadlines](https://www.fedramp.gov/2026/providers/updating/deadlines/rev5/) | **23.10% / 24.70% / 23.45% / 23.45%** before the N2 allocation. Retained engineering and assurance needs support a slower decline in cost intensity |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $54.74 | $38.95 | $42.66 | $34.13 |
| B | $29.57 | $21.86 | $22.99 | $18.94 |
| C | $31.50 | $22.68 | $24.37 | $20.17 |
| D | $6.72 | $5.67 | $5.39 | $0.86 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.40 | $45.53 |
| B | Parallel Platforms | 0.30 | $25.08 |
| C | Independent Falcon | 0.20 | $26.36 |
| D | Bundle Displacement | 0.09 | $6.11 |
| E | Forced Restructuring | 0.01 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$31.56** |

## Change log

The bridge first applies N2 and then applies N5 on top of it. Values are calculated before presentation rounding.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| N2 | A | 0.40 → 0.40 | $49.25 → $47.19 |
| N2 | B | 0.30 → 0.30 | $28.53 → $26.96 |
| N2 | C | 0.20 → 0.20 | $29.06 → $27.71 |
| N2 | D | 0.09 → 0.09 | $6.99 → $6.64 |
| N2 | Weighted | 1.00 → 1.00 | $34.70 → $33.10 |
| N5 | A | 0.40 → 0.40 | $47.19 → $45.53 |
| N5 | B | 0.30 → 0.30 | $26.96 → $25.08 |
| N5 | C | 0.20 → 0.20 | $27.71 → $26.36 |
| N5 | D | 0.09 → 0.09 | $6.64 → $6.11 |
| N5 | Weighted | 1.00 → 1.00 | $33.10 → $31.56 |