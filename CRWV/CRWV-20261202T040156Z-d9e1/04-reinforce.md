# CoreWeave · Stage 04 · Reinforce

**Probability-weighted fair value is $32.63 per diluted share**, down from $52.70. The Embedded Platform outcome falls from $263.48 to $163.17 per share. CoreWeave’s rate cards confirm that it charges separately for some platform services. Its contracts and product terms also show that some of the activity counted as managed services already includes compute or is bundled with it. The revised forecast gives B $38.5 billion of incremental service revenue in P10, down from $55.0 billion, and preserves depreciation on its planned fleet. The four outcome probabilities remain 0.50, 0.20, 0.15 and 0.15.

Model conventions are December 1, 2026 valuation date, USD, 614.125724 million diluted Class A equivalents, $0.851667 billion of excess assets, \(r=9.68\%\), \(g=3.00\%\), and \(L=47.522/48.257\). B retains \(R=15.00\%\) and reinvests 20% of terminal NOPAT. All public sources cited below were retrieved December 1, 2026, America/Chicago. Forecast figures and range endpoints are judgments unless described as sourced or derived. [Stage 03 model](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/03-model.md)

## What the new evidence supports

I reran the original DCF at both ends of 51 input ranges, varying one assumption at a time. A shared driver was one test across the affected outcomes. The ranges reflect the evidence available entering this stage, including contracts, accounting history, guidance, and the outcome definitions. The source tests for increases and decreases were written before the new searches. I ranked the inputs by the absolute difference between the two probability-weighted, floored values. The top five displaced the weighted valuation by $30.76–$50.79 across their original ranges. B’s service delivery cost was next at $30.11. The script reproduces the Stage 03 base, reruns the annual balance checks, and independently checks the revised D&A amounts and the values of A, C and D. [04-reinforce-dcf.ps1](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/workings/04-reinforce-dcf.ps1)

### N1 · Incremental platform revenue in B

CoreWeave has several ways to get paid for software and services. Forge Pro starts at $60 per month, Enterprise is custom-priced, and Weave ingestion, inference, sandboxes and storage accrue usage charges. ARIA has a published $0.50 per million token agent fee above model API pricing after its introductory period. The August call identified production inference users and disclosed more than $400 million of Q2 annualized run-rate revenue from storage, CPU, networking and software combined. CoreWeave also announced a multi-year Perplexity agreement for inference and service pilots. These disclosures establish commercial use and multiple billing mechanisms. The $400 million is a company-reported run rate across several products, with no standalone software revenue or renewal breakdown. Perplexity’s fee split is undisclosed. [CoreWeave, Forge Pricing, plan cards and billing FAQ](https://www.coreweave.com/forge-pricing), [CoreWeave, Forge Inference, Sandboxes and ARIA Pricing, ARIA section](https://www.coreweave.com/forge-pricing/inference-agents), [CoreWeave, Q2 2026 earnings call, management remarks, pp. 5–7](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf#page=5), [CoreWeave, Agreement to Power Perplexity’s AI Inference Workloads, opening paragraphs](https://coreweave.com/news/coreweave-announces-agreement-to-power-perplexitys-ai-inference-workloads)

The billing terms constrain how much of that activity belongs above a separately modeled compute line. CoreWeave runs the GPUs behind its serverless inference API, and native tracing and evaluations are included in the service. Model Distillation has no separate charge, although the constituent services can be metered. The filed OpenAI master agreement defines the service as bare-metal infrastructure supplied by CoreWeave. Nscale’s filed Rubin order form for Anthropic shows an all-in GPU-hour price covering associated resources, with Anthropic controlling its software stack. Conversely, Boost Run’s filed Cohere agreement provides for supplemental services to be invoiced separately. These are examples of both contractual structures. None quantifies CoreWeave’s fleet-wide incremental fees. [CoreWeave, Serverless Inference, product and observability sections](https://www.coreweave.com/products/coreweave-forge/serverless-inference), [CoreWeave, Post-Training Pricing, Model Distillation and FAQ](https://www.coreweave.com/forge-pricing/post-training), [CoreWeave, OpenAI Master Services Agreement, 8-K Exhibit 10.1, §§1–2](https://www.sec.gov/Archives/edgar/data/1769628/000119312525216497/d17274dex101.htm), [Nscale, Anthropic Order for GPU Services, S-1 Exhibit 10.25, §§1 and 5](https://www.sec.gov/Archives/edgar/data/2110365/000119312526395475/ck0002110365-ex10_25.htm), [Boost Run, Cohere Service Agreement, 8-K Exhibit 10.1, §§3–4](https://www.sec.gov/Archives/edgar/data/2090646/000149315226045861/ex10-1.htm)

I lower the P10 allowance from **$5.00 million to $3.50 million per billable MW-year**. The judgment treats $1.50 million per MW of the previous allowance as usage or functionality economically included in the compute charge or provided without a separate fee. At 11 GW, the revised allowance still produces $38.50 billion, or 21.2% of B’s P10 sales. It assumes a substantial paid platform across inference, software, storage and related services. The evidence establishes the direction of the change. The precise amount remains a judgment because paid cohort retention, realized fees net of compute, and economics on customer-owned infrastructure are undisclosed. P1 stays at $0.35 billion. From P2 onward I scale the existing attachment ramp to the new P10 endpoint and retain its dollar depreciation schedule. At the same $2.00 and $7.50 endpoints used for the original screen, holding fleet depreciation dollars fixed gives weighted values of **$12.46 and $86.07**.

### N2 · Depreciation and economic replacement

The August call identifies a signed A100 contract running into 2029, on a GPU architecture introduced in 2020. That supports useful revenue beyond a standard accounting life for some deployments. There is evidence in the other direction. In the same CoreWeave MLPerf submission, Rubin was 2.7× faster than GB200 at equal GPU count on the cited DeepSeek training test. That can accelerate economic obsolescence for workloads that need the latest performance. The result is workload-specific and provides no fleet retirement curve. Nebius extended its server and network life from four to five years, and Meta extended most of its corresponding assets to 5.5 years. These disclosures check the plausibility of CoreWeave’s six-year convention, but neither measures the weighted economic life of its assets. [CoreWeave, Q2 2026 earnings call, CFO remarks, p. 8](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf#page=8), [MLCommons, *MLPerf Training v6.1 Supplemental Results Discussion*, CoreWeave submission, p. 5](https://mlcommons.org/wp-content/uploads/2026/11/MLPerf-Training-v6.1-Supplemental.pdf#page=5), [Nebius, August 2026 Form 6-K Exhibit 99.1, Depreciation and Amortization Expenses](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d1.htm), [Meta, FY2025 Form 10-K, Notes 1 and 6](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm)

I keep the fleet D&A paths in dollars. An isolated reduction in fees on the same deployment does not change the assets already in that plan. B’s P10 D&A therefore stays at **$50.49 billion** and becomes **27.8% of revised sales**, compared with 25.5% of the original sales forecast. A and C retain D&A at 30.0% and 28.0% of P10 sales. The economic replacement timing remains unsettled because the company does not disclose capex, utilization, retirement and resale proceeds by fleet vintage. B still spends $57.65 billion in the terminal year against $52.00 billion of D&A.

### N3 · Billable capacity

Counterparties corroborate delivery at several large sites. At September 30, Core Scientific had commenced billing on 485 MW of 590 MW leased to CoreWeave, with 105 MW still in construction or commissioning. Galaxy delivered 133 MW of critical IT at Helios on schedule and reported 200 MW of gross power supporting that phase. Applied Digital’s November filing showed 250 MW of critical IT energized at Polaris Forge 1 with the final 150 MW under construction. CoreWeave’s 240 MW AdaniConneX plan begins in phases, with initial availability expected in mid-2028. The August CEO target of at least 8 GW by 2030 is evidence of management’s planned scale. Energized landlord capacity, available facility power, and average capacity accepted and paid for by compute customers measure different points in the delivery process. The Nscale–Anthropic form explicitly starts GPU fees upon written acceptance. FERC’s June large-load orders and the November consumer-advocate complaint concerning PJM also show that connection and procurement rules are still being resolved. The complaint is a party filing. [Core Scientific, September 2026 Form 10-Q, Strategic Transition and 2026 Highlights](https://investors.corescientific.com/sec-filings/all-sec-filings/content/0001839341-26-000030/core-20260930.htm), [Galaxy, Q3 2026 Form 8-K investor presentation, Contracted Capacity, slide 16](https://investor.galaxy.com/static-files/040b6ab8-8c2b-42d9-8355-c073517953e1#page=27), [Applied Digital, November 27 Form 8-K investor presentation, slide 27](https://ir.applieddigital.com/sec-filings/all-sec-filings/content/0001144879-26-000069/apldpresentation11232026.htm), [CoreWeave, AdaniConneX announcement, deployment timetable](https://coreweave.com/news/coreweave-enters-india-expanding-ai-cloud-platform-with-adaniconnex), [CoreWeave, Q2 2026 earnings call, CEO remarks, p. 3](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf#page=3), [Nscale, S-1 Exhibit 10.25, §5](https://www.sec.gov/Archives/edgar/data/2110365/000119312526395475/ck0002110365-ex10_25.htm), [FERC, Large Load Integration, June 18 order summary](https://www.ferc.gov/news-events/news/ferc-launches-aggressive-targeted-action-speed-large-load-integration), [Joint Consumer Advocates, November 27 FERC complaint, Executive Summary](https://www.pjm.com/-/media/DotCom/documents/ferc/filings/2026/20261127-el27-xxx-000.pdf#page=15)

I keep **9.0, 11.0 and 1.50 GW** in P10 for A, B and C. These projects establish a credible delivery mechanism through the first part of the forecast. The 11 GW in B would still represent about **8.5%** of the weigh-stage estimate of 130 GW of worldwide facility-equivalent capacity in P10. The public sources leave unverified how much accepted, billable capacity CoreWeave can add and keep in the second half of the decade, including at customer-owned sites. [Stage 02 weigh, Size and market definition](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/02-weigh.md)

### N4 · Realized compute price

CoreWeave’s U.S. card listed $115.04 per hour on demand and $40.08 spot for an eight-GPU HGX B200 instance, equivalent to **$14.38 and $5.01 per GPU-hour**, respectively. Its HGX H100 on-demand rate was **$8.07 per GPU-hour**, while Runpod posted **$4.39** for a Secure Cloud H100 SXM and **$8.99** for a B200. The offers have different network, cluster, purchase and SLA terms. A signed wholesale comparison supplies a separate check. IREN disclosed a $3.4 billion, five-year managed Blackwell contract for 60 MW of air-cooled capacity for NVIDIA, implying **$11.33 million per quoted MW-year** before timing differences. The quoted MW basis and managed scope limit comparability. CoreWeave’s August CFO discussion also reported higher July list prices and some strong legacy renewals, while the Rubin benchmark demonstrates how sharply buyers’ cost per unit of useful training can fall. [CoreWeave, Cloud Pricing, North America GPU instances](https://www.coreweave.com/pricing), [Runpod, GPU Cloud Pricing, Secure Cloud rates and FAQ](https://www.runpod.io/pricing), [IREN, May 2026 results transcript furnished to SEC, p. 4](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000028/irentranscript.htm), [CoreWeave, Q2 2026 earnings call, CFO remarks, pp. 7–8](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf#page=7), [MLCommons, *MLPerf Training v6.1 Supplemental Results Discussion*, p. 5](https://mlcommons.org/wp-content/uploads/2026/11/MLPerf-Training-v6.1-Supplemental.pdf#page=5)

I keep **$11 million, $13 million and $8 million per MW-year** for A, B and C. The $11.33 million signed-deal reference fits the order of magnitude. The higher posted rates and much lower spot or rival rates are consistent with substantial variation by term, vintage and deployment. They do not resolve the realized, utilization-weighted wholesale prices in 2036. B’s higher compute yield remains conditional on retaining more valuable workloads through successive renewal cycles.

### N5 · Direct compute delivery costs

CoreWeave’s own leases clarify costs per unit of capacity. Applied Digital’s $10.71 billion base-term Polaris Forge 1 contracted value, 15 years and 400 MW of critical IT imply **$1.785 million of average base rent per critical IT MW-year**, excluding passed-through power. The filed Ellendale lease provides for separately billed electricity. Galaxy’s Helios Phase I and II disclosed base revenues imply approximately **$1.58 million and $1.69 million per gross MW-year**, or **$2.37 million and $2.60 million per critical IT MW-year**. These are derived from contractual or anticipated base revenues, including applicable escalators. EIA’s September industrial averages of 6.99¢/kWh in Texas and 8.35¢/kWh in North Dakota imply about **$0.49 million and $0.59 million per gross MW-year** at an illustrative 80% load factor. These averages are a check on scale. Actual large-load tariffs and procurement terms can differ. In Pennsylvania, PPL’s LP-6 tariff imposes minimum monthly demand billing of about 80% of contracted capacity, declining to 50% in years six through ten. CoreWeave’s own June filing attributed approximately $335 million of the year-on-year quarterly cost increase to rent and $87 million to utility and power spending. [Applied Digital, November 27 Form 8-K investor presentation, slides 20 and 27](https://ir.applieddigital.com/sec-filings/all-sec-filings/content/0001144879-26-000069/apldpresentation11232026.htm), [Applied Digital, Ellendale data-center lease, Exhibit 10.1, §§3.4 and 6.6](https://www.sec.gov/Archives/edgar/data/1144879/000164117225013199/ex10-1.htm), [Galaxy, Q3 2026 Form 8-K investor presentation, slide 16 and footnotes 3–5](https://investor.galaxy.com/static-files/040b6ab8-8c2b-42d9-8355-c073517953e1#page=27), [EIA, *Electric Power Monthly*, Table 5.6, September 2026 industrial rows](https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_a), [PPL, Q3 2026 Investor Update, Large-Load Tariffs table](https://filecache.investorroom.com/mr5ir_pplweb2/1367/PPL_2026_Q3_Investor_Update_vFINAL.pdf#page=33), [CoreWeave, June 2026 Form 10-Q, MD&A, Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm)

I keep **46.5%, 44.0% and 53.0%** of compute revenue as P10 direct delivery costs before D&A in A, B and C. Those percentages imply **$5.12 million, $5.72 million and $4.24 million per modeled MW-year**. The source figures put meaningful floors under occupancy and power costs. The gap includes network, support, site operations and labor, for which the company does not give a mature per-MW schedule. CoreWeave’s early contract margins and signed power leases are more directly relevant than importing another operator’s margin. C retains the highest ratio because lower realizations spread fixed commitments over less revenue.

## Revised B schedules

B’s P5 and P10 sales are **$90.16 billion and $181.50 billion**, 5.1% and 9.3% below weigh’s $95 billion and $200 billion. The change comes from service pricing and attachment. P10 growth of 3.3% is consistent with the ten-period horizon. P10 operating margin falls from 22.8% to 19.4%. The lower service sales feed the existing delivery, operating expense, tax and working-capital formulas. The lending caps and debt coupons are the same inputs, while eligible net investment and actual borrowings recalculate. Gross capex through P9 follows the installed fleet plan. P10 and terminal capex follow the model’s sustainable reinvestment formula on lower earnings.

Dollar amounts below are derived and in billions except per-MW yield and percentages. SBC is included in expenses and shown as a memo.

| Period | Service yield, $m per MW | Compute | Services | Sales | Growth | Direct costs | Gross profit | R&D | Selling | G&A | SBC memo | EBIT | Margin | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | $0.35bn in Jan–Nov | 26.37 | 0.35 | 26.72 | 103.2% | 9.59 | 5.78 | 1.28 | 0.51 | 1.60 | 1.15 | 2.38 | 8.9% | 4.37 | 0.03 | −2.01 |
| P2 | 0.700 | 39.33 | 2.00 | 41.33 | 54.7% | 14.30 | 9.64 | 2.02 | 0.87 | 2.19 | 1.74 | 4.56 | 11.0% | 6.04 | 0.04 | −1.52 |
| P3 | 1.260 | 53.20 | 4.79 | 57.99 | 40.3% | 20.44 | 14.13 | 2.90 | 1.33 | 2.90 | 2.38 | 7.00 | 12.1% | 7.64 | 0.06 | −0.70 |
| P4 | 1.575 | 67.20 | 7.56 | 74.76 | 28.9% | 26.91 | 19.38 | 3.81 | 1.87 | 3.51 | 2.99 | 10.19 | 13.6% | 9.24 | 0.08 | 0.86 |
| P5 | 2.100 | 78.40 | 11.76 | 90.16 | 20.6% | 33.36 | 24.43 | 4.69 | 2.52 | 3.97 | 3.52 | 13.25 | 14.7% | 10.57 | 0.17 | 2.51 |
| P6 | 2.660 | 93.84 | 18.09 | 111.93 | 24.1% | 42.14 | 31.49 | 5.93 | 3.36 | 4.59 | 4.25 | 17.61 | 15.7% | 11.71 | 0.72 | 5.18 |
| P7 | 3.010 | 113.03 | 24.83 | 137.86 | 23.2% | 52.71 | 40.90 | 7.44 | 4.27 | 5.38 | 5.10 | 23.80 | 17.3% | 12.67 | 2.61 | 8.52 |
| P8 | 3.080 | 130.95 | 29.88 | 160.83 | 16.7% | 63.07 | 49.14 | 8.85 | 4.99 | 6.11 | 5.79 | 29.20 | 18.2% | 13.46 | 3.76 | 11.98 |
| P9 | 3.255 | 141.11 | 34.67 | 175.78 | 9.3% | 70.04 | 54.84 | 9.67 | 5.62 | 6.50 | 6.15 | 33.04 | 18.8% | 14.19 | 4.64 | 14.21 |
| P10 | 3.500 | 143.00 | 38.50 | 181.50 | 3.3% | 73.32 | 57.69 | 9.98 | 5.81 | 6.72 | 6.35 | 35.19 | 19.4% | 14.78 | 5.10 | 15.31 |

| Period | D&A | Gross capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 11.35 | 38.20 | −4.00 | 1.10 | 23.95 | 20.49 | −5.47 | −4.98 |
| P2 | 17.38 | 46.00 | −2.93 | 1.40 | 27.09 | 23.03 | −5.58 | −4.64 |
| P3 | 23.42 | 52.00 | −2.64 | 1.50 | 27.44 | 23.49 | −4.65 | −3.53 |
| P4 | 28.47 | 55.00 | −1.12 | 1.60 | 27.01 | 21.77 | −4.38 | −3.03 |
| P5 | 32.37 | 56.00 | −0.17 | 1.50 | 24.96 | 18.88 | −3.56 | −2.25 |
| P6 | 38.30 | 58.00 | −1.92 | 1.35 | 19.14 | 17.40 | 3.44 | 1.98 |
| P7 | 44.25 | 60.00 | −3.37 | 1.20 | 13.58 | 13.37 | 8.31 | 4.35 |
| P8 | 48.62 | 62.00 | −4.16 | 1.10 | 10.32 | 10.16 | 11.82 | 5.64 |
| P9 | 50.90 | 61.00 | −2.80 | 1.00 | 8.30 | 8.17 | 14.09 | 6.13 |
| P10 | 50.49 | 55.97 | −1.54 | 0.95 | 4.89 | 4.81 | 15.23 | 6.05 |

| Period | PP&E | Ordinary WC incl. minimum cash | Customer funding liabilities | Other operating assets, net | Invested capital | Financing debt | Operating book equity | Federal NOLs |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 87.12 | 0.18 | 19.00 | 6.85 | 75.15 | 69.01 | 6.14 | 6.04 |
| P2 | 115.75 | 1.25 | 23.00 | 8.25 | 102.24 | 92.04 | 10.21 | 7.76 |
| P3 | 144.33 | 2.61 | 27.00 | 9.75 | 129.69 | 115.53 | 14.16 | 8.41 |
| P4 | 170.86 | 4.49 | 30.00 | 11.35 | 156.69 | 137.30 | 19.40 | 7.65 |
| P5 | 194.49 | 6.31 | 32.00 | 12.85 | 181.65 | 156.18 | 25.47 | 5.50 |
| P6 | 214.19 | 8.39 | 36.00 | 14.20 | 200.79 | 173.58 | 27.20 | 1.94 |
| P7 | 229.94 | 11.03 | 42.00 | 15.40 | 214.37 | 186.96 | 27.41 | 1.14 |
| P8 | 243.32 | 12.87 | 48.00 | 16.50 | 224.69 | 197.12 | 27.57 | 0.34 |
| P9 | 253.43 | 14.06 | 52.00 | 17.50 | 232.99 | 205.29 | 27.69 | 0.00 |
| P10 | 258.90 | 14.52 | 54.00 | 18.45 | 237.87 | 210.10 | 27.77 | 0.00 |

| B terminal and equity reconciliation | Revised |
|---|---:|
| P11 sales | 186.945 |
| EBIT / NOPAT | 36.245 / 27.184 |
| Interest / tax / net income to common | 15.127 / 5.279 / 15.838 |
| D&A / capex | 52.005 / 57.647 |
| WC investment / other reinvestment | −1.184 / 0.979 |
| Net investment / net borrowing | 5.437 / 5.354 |
| Owner cash flow | 15.755 |
| Terminal value at P10 | 235.855 |
| PV of explicit owner cash flows | 5.733 |
| PV of terminal value | 93.620 |
| Excess assets | 0.852 |
| Equity value, floored and unfloored | 100.205 |
| Per diluted share | $163.17 |

B still contributes all of the floored weighted value. Its terminal PV is **93.4%** of its equity value, so the result remains sensitive to mature fees, fleet replacement and financing. The P7 inputs to the frozen-ratio sensitivity are 17.27% operating margin, 43.52% gross capex to sales, 32.10% D&A to sales, 8.00% ordinary WC to sales including minimum cash, and 30.47% customer funding liabilities to sales. A, C and D still have unfloored values of −$51.74, −$66.99 and −$36.01 per share. One Stage 03 transcription correction matters for carrying the schedules forward. The displayed A P7 net income should be **−$1.01 billion**. The script and valuation already used that amount.

## Remaining screen results

Entries with three figures are ordered A/B/C. Dollar inputs are billions unless specified. End values are weighted dollars per share at the input low and high, respectively. The ranges were based on the prior evidence for operating costs, capital needs, lending and recoveries. For probabilities, one five-point step is transferred to or from A so the outcomes still sum to 1.00. Moving that step between B and C or D would have the same effect as moving it between B and A at the original floor. [CoreWeave, September 2026 Form 10-Q, Notes 2, 5, 8 and 10 and Liquidity](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave, Q3 2026 Outlook, p. 3](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf#page=3), [CoreWeave, FY2025 Form 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), [CoreWeave, DDTL 5.5 credit agreement, §6.12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/ex101creditagreement.htm), [Federal Reserve, September 2026 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Stage 02 weigh, financing and distress evidence](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/02-weigh.md)

| Input | Low → high | Weighted value at low / high |
|---|---|---:|
| B service direct cost | 18% → 45% | 62.73 / 32.61 |
| B probability | 0.15 → 0.25 | 39.52 / 65.87 |
| P9 gross capex | 29/43/2.9 → 47/76/4.6 | 64.19 / 42.52 |
| P10 debt coupon | 6.2%/5.1%/6.7% → 10.2%/9.5%/11.5% | 61.36 / 43.20 |
| Terminal nominal growth | 2% → 4% | 46.54 / 61.01 |
| P10 R&D, selling, G&A | R&D 2.6%/4.0%/1.7% → 5.0%/7.3%/3.6%. Selling 1.2%/1.9%/1.3% → 3.6%/5.0%/3.9%. G&A 2.9%/2.8%/4.0% → 5.7%/5.3%/7.7%. | 58.42 / 45.82; 57.66 / 45.82; 56.13 / 46.59 |
| P10 customer funding | 15/32/1.8 → 38/72/5.4 | 48.85 / 55.82 |
| Other reinvestment | 0.4× → 2× stage base | 54.13 / 50.30 |
| Annual debt amortization | 8.5% → 19% | 53.78 / 50.28 |
| State and foreign tax increment | 2.5% → 7.0% | 53.86 / 50.37 |
| P10 ordinary WC before minimum cash | 1%/1%/2% → 10%/10%/11% of sales | 53.99 / 51.40 |
| 2027 gross capex | 33/34/28 → 42/43/39 | 53.88 / 51.74 |
| Equipment advance; eligible capex at P10 | Advance 75% → 90%. Eligible fraction 61%/56%/38% → 88%/87%/63%. | 51.79 / 53.71; 51.76 / 53.15 |
| Minimum cash and sales-linked floor | 0.75 and 1.5% → 2.25 and 4.0% | 53.25 / 51.95 |
| 2027 Jan–Nov compute yield and capacity | Yield $12m/$12m/$11.5m → $16m/$16m/$15m per MW-year. Capacity 1.8/1.8/1.7 → 2.3/2.3/2.1 GW. | 52.30 / 53.39; 52.33 / 53.25 |
| 2026 capex guidance; B terminal \(R\) | Capex 37 → 39. \(R\) 10.5% → 18.0%. | 53.00 / 52.45; 52.30 / 52.85 |
| October–November net debt, D&A and EBIT | Net debt −0.75 → 3.00. D&A 1.18 → 1.72. EBIT 0.10 → 0.43. | 53.01 / 52.80; 52.62 / 52.80; 52.65 / 52.75 |
| Annual legacy U.S. and state NOL use limits | U.S. 0 → 1.60. State 0 → 0.30. | 52.53 / 52.71; 52.69 / 52.70 |
| Strategic assets and diluted count | Proceeds 0× → 1.25× book. Shares 613.126m → 614.126m. | 52.58 / 52.72; 52.78 / 52.70 |
| Explicit cash tax floor; B 2027 Jan–Nov fees | Cash tax 0% → 0.20% of sales. B fees 0.18 → 0.55. | 52.72 / 52.65; 52.67 / 52.73 |
| Q4 interest; December exit ARR; October–November deposits | Interest 1.05 → 1.15. Exit ARR 20 → 21. Deposits 0 → 2. | 52.71 / 52.68; 52.69 / 52.70; 52.74 / 52.73 |
| FY2026 sales guidance | 13.0 → 13.3 | 52.70 / 52.70 |
| C runoff and asset sales | Retained-fleet DSCR 1.25× → 1.65×. P6 legacy refinance allowance 20 → 37. Gross assets disposed 36 → 50. Proceeds 45% → 90% of book. | 52.70 / 52.70 for each |
| D recoveries | PP&E 35% → 85%. Receivables 65% → 99%. Other operating assets 20% → 70% and strategic investments 20% → 85%, varied together. | 52.70 / 52.70 for each |
| D claims and costs | Deposit claims 10% → 55%. Lease claims 2 → 8. Exit costs 0.75 → 2.50. | 52.70 / 52.70 for each |
| C and D probabilities, each vs. A | 0.10 → 0.20 | 52.70 / 52.70 for each |

## Evidence

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | P10 incremental service yield, B | $5.00m per MW-year. $2.00m–$7.50m. | $24.76 / $75.55 in original screen. $12.46 / $86.07 holding fleet D&A dollars fixed. | Raise for independently priced services and retention through compute moves. Lower for bundled GPU sales, included functionality or pass-through. | Paid usage and add-ons coexist with embedded compute and included features. [CoreWeave Forge Pricing](https://www.coreweave.com/forge-pricing), [CoreWeave Serverless Inference](https://www.coreweave.com/products/coreweave-forge/serverless-inference), [Nscale Exhibit 10.25, §5](https://www.sec.gov/Archives/edgar/data/2110365/000119312526395475/ck0002110365-ex10_25.htm) | **$3.50m**, with the initial paid-services ramp preserved in shape. The split supports a smaller incremental fee. The exact amount remains a judgment. |
| N2 | P10 D&A as share of original forecast sales, A/B/C | 30.0%/25.5%/28.0%. Ranges 25–35%/20–34%/23–35%. | $68.83 / $26.76 | Raise for early retirements, rapid obsolescence or larger owned fleets. Lower for paid life extensions or verified asset-light delivery. | A signed A100 renewal supports reuse. Faster Rubin performance and shorter accounting lives elsewhere support continuing refresh. [CoreWeave Q2 call, p. 8](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf#page=8), [MLCommons, CoreWeave results, p. 5](https://mlcommons.org/wp-content/uploads/2026/11/MLPerf-Training-v6.1-Supplemental.pdf#page=5), [Nebius 6-K Exhibit 99.1, D&A](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d1.htm) | **Fleet D&A dollars kept**. B’s P10 $50.49bn becomes 27.8% of lower sales under N1. Fleet-wide economic life remains unsettled. |
| N3 | P10 average billable GW, A/B/C | 9.0/11.0/1.50. Ranges 8–10/9–12.5/1.2–1.8. | $29.27 / $69.78 | Raise for completed, accepted delivery or repeatable customer-owned capacity. Lower for grid delivery delays, unaccepted sites or low utilization. | Landlord delivery supports the build, with remaining phases and customer acceptance still material. [Core Scientific Q3 10-Q, 2026 Highlights](https://investors.corescientific.com/sec-filings/all-sec-filings/content/0001839341-26-000030/core-20260930.htm), [Galaxy Q3 presentation, slide 16](https://investor.galaxy.com/static-files/040b6ab8-8c2b-42d9-8355-c073517953e1#page=27), [Applied Digital November presentation, slide 27](https://ir.applieddigital.com/sec-filings/all-sec-filings/content/0001144879-26-000069/apldpresentation11232026.htm) | **9.0/11.0/1.50 GW kept**. Delivery evidence does not settle 2036 paid capacity. |
| N4 | P10 compute yield per MW-year, A/B/C | $11m/$13m/$8m. Ranges $8.5m–$14m/$10m–$16.5m/$6.5m–$9.5m. | $37.24 / $73.46 | Raise for binding multi-year prices and comparable renewal yields. Lower for comparable committed alternatives or lower realized prices on mature fleets. | Posted rates diverge across products, and the IREN–NVIDIA term deal gives an $11.33m unit check. [CoreWeave Cloud Pricing](https://www.coreweave.com/pricing), [Runpod Secure Cloud pricing](https://www.runpod.io/pricing), [IREN Q3 FY26 results transcript, p. 4](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000028/irentranscript.htm) | **$11m/$13m/$8m kept**. Neither current list prices nor one wholesale deal settles the mature fleet mix. |
| N5 | P10 compute direct cost before D&A, A/B/C | 46.5%/44.0%/53.0%. Ranges 42.0–51.5%/39.0–50.0%/49.0–58.0%. | $66.67 / $35.91 | Raise for higher binding rent, power and support cost. Lower for durable procurement savings and better utilization at similar service levels. | Lease base rent and electricity pass-through establish the relevant unit costs. Demand billing and remaining network and staffing costs constrain the benefit of lower utility prices. [Applied Digital Ellendale lease, §3.4](https://www.sec.gov/Archives/edgar/data/1144879/000164117225013199/ex10-1.htm), [Galaxy Q3 presentation, slide 16](https://investor.galaxy.com/static-files/040b6ab8-8c2b-42d9-8355-c073517953e1#page=27), [CoreWeave June 10-Q, Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | **46.5%/44.0%/53.0% kept**. There is no complete, comparable CoreWeave cost per MW at mature occupancy. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| B | $209.63 | $129.63 | $60.90 | $112.16 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Merchant Compute | 0.50 | $0.00 |
| B | Embedded Platform | 0.20 | $163.17 |
| C | Capacity Harvest | 0.15 | $0.00 |
| D | Credit Restructuring | 0.15 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$32.63** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| N1 | B | 0.20 → 0.20 | $263.48 → $163.17 |