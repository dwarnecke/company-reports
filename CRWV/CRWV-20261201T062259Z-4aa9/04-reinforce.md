# CRWV Reinforce | 1 December 2026

**Probability-weighted value rises from $12.61 to $15.97 per Class A share.** Two changes account for the increase. Signed renewals and comparable contracts support a modest increase in fleet yield through period 5 in A and B. CoreWeave’s cost disclosures and regional electricity data support a slower rise in cash site costs per MW in A. A rises from **$63.05 to $79.84 per share**. B improves from **−$27.27 to −$24.02 unfloored** and remains at the common-equity floor. The Weigh probabilities total 100%.

The rerun uses Model’s 9.55% discount rate, 612.110 million diluted shares, $1.362 billion of excess assets and 93.8706% debt share of invested capital. All money is in nominal U.S. dollars. Sources were retrieved on 1 December 2026. Contract disclosures and historical figures are sourced, unit conversions and valuation outputs are derived, and forecast inputs and bounds are judgments.

## Selection

I reproduced the $12.6097 Model value and reran its script at both ends of 53 input ranges. Each run moved one assumption and preserved the other inputs. Where an assumption applied across outcomes, I used one test with outcome-specific endpoints. I ranked the absolute spread in probability-weighted, floored value. Capacity and yield rank first and second partly because their upper endpoints bring additional outcomes above the equity floor. The ranges test individual drivers. In particular, the capacity test holds capex fixed, so its endpoints do not represent fully funded expansion plans.

The five selected spreads were $46.2019 for capacity, $40.2961 for yield, $11.1381 for replacement capex, $9.6057 for site costs and $7.9972 for platform delivery costs. Rent was effectively tied at $7.9918. The next-largest spreads were R&D at $5.94, cash interest at $5.06, SBC at $4.34, sales expense at $4.11, build capex at $3.69, G&A at $3.42, terminal growth at $3.17 and customer advances at $2.98. Each remaining spread was below $2.00. Every tested restructuring input left common recovery at zero. The complete screen, its range inputs and the final rerun are in [04-reinforce-ranges.ps1](<C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T062259Z-4aa9/workings/04-reinforce-ranges.ps1>). The script calls [03-model-owner-cash-flow.ps1](<C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T062259Z-4aa9/workings/03-model-owner-cash-flow.ps1>), whose default inputs reproduce the original valuation. The discount, unit conversion, balance-sheet and investment roll-forward checks passed.

## Research on the five assumptions

### N1 | Billable capacity

Applied Digital reached ready-for-service on a second 75 MW phase on 1 October, bringing its CoreWeave campus to **250 of 400 critical IT MW**, or **62.5%** of contracted capacity. Its November filing still placed the remaining 150 MW in the first half of 2027. IREN reported that Microsoft accepted its first Horizon tranche, while a customer design change and supplier timing moved IREN’s wider $4 billion contracted ARR activation target from year-end to January or possibly February. Nebius also began earning revenue at four sites while shifting its remaining Microsoft New Jersey tranches into Q2 2027 during a power transition. These projects show that landlords and operators can deliver at scale and that energization, acceptance and billing can fall in different periods. Their MW definitions also differ. The evidence supports keeping Model’s conditional capacity paths until there is a fleet-wide reconciliation of energized capacity, accepted customer capacity and MW actually billed. [Applied Digital, fiscal Q1 2027 results, HPC Hosting Update](https://content.equisolve.net/sec/0001144879-26-000057/apldq127earningsrelease.htm), [Applied Digital, November 27 Form 8-K investor presentation, slides 19 and 27](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm), [IREN, fiscal Q1 2027 results, pp. 1 and 3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), [Nebius, Q3 2026 shareholder letter, Capacity section](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)

### N2 | Blended revenue per billable MW

IREN disclosed a signed five-year deal at about **$22 million per critical IT MW-year** and an H100 recontract at twice the prior price at that site. Nebius reported **more than $25 million** of annual contract value per MW across selected new one- to five-year deals and said renewed capacity earned fresh prepayments. CoreWeave itself reported **30%–50%** sequential increases on earlier-generation pricing in Q3 and roughly **130,000 and 170,000 GPUs** rolling off initial contracts in 2027 and 2028, respectively. Its illustrative renewal opportunity is outside reported backlog. The lower-priced evidence is also material. IREN’s five-year NVIDIA contract works out to about **$11.33 million per announced site MW-year**, derived from $3.4 billion, five years and 60 MW. The contracts have different workloads, vintage mixes and power denominators. CoreWeave publishes materially lower hourly prices for older A100 nodes than for eight-GPU B200 nodes, with the published prices covering different hardware and spot terms. [IREN, fiscal Q1 2027 results, pp. 1 and 3, nn. 6–7](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), [Nebius, Q3 2026 shareholder letter, Customers section](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm), [CoreWeave, Q3 2026 earnings call, prepared remarks on older GPUs and closing Q&A on renewals](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf), [IREN, fiscal Q3 2026 results, p. 1, NVIDIA terms](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000025/irenreportsq3fy26results.htm), [CoreWeave Cloud Pricing, GPU instances, A100 and B200 rows](https://www.coreweave.com/pricing)

I raised A and B’s blended yield by **$0.15, $0.40, $0.50, $0.30 and $0.10 million per MW-year in periods 1–5**. A roughly 10% effective exposure to favorable repricing on a $12.5 million blended base, at the disclosed 30%–50% increase, gives **$0.38–$0.63 million** per fleet MW-year before timing. The 10% exposure and the fade are judgments. They allow for partial-year acceptance, the existing contracted mix and competitive repricing as the renewals age. C’s runoff case has fewer paid renewals and retains its yield path. The new disclosures cover current vintages and contract terms, leaving period-10 blended pricing unsettled.

### N3 | Replacement capex

IREN’s filed purchase agreement gives **$29 million per critical IT MW** of GPU-related equipment and services for a new Microsoft deployment, derived from $5.8 billion over 200 MW. Applied Digital’s **$11 million–$13 million per critical IT MW** schedule is a separate landlord estimate for buildings and infrastructure at Polaris Forge. A mature fleet can reuse facilities and some equipment, as Nebius’s renewed capacity demonstrates. Hardware obsolescence cuts the other way. Amazon shortened the useful life of a subset of servers and networking equipment from six to five years because of faster AI and machine-learning development. Nebius took its server and networking life from four to five years based on utilization commitments. Those accounting decisions give evidence about equipment turnover, with purchase orders and paid reuse providing more direct cash evidence. Model’s period-10 gross budgets imply about **$4.98 million, $5.27 million and $4.11 million per billable MW-year** in A, B and C. The disclosures leave the mature vintage mix, replacement prices and extent of cash-generating reuse unresolved, so the capex paths stay at Model levels. [IREN, September 2025 Form 10-Q, Note 20 and MD&A, Hardware Purchases](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000081/iren-20250930.htm), [Applied Digital, November 27 Form 8-K investor presentation, slide 27](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm), [Amazon, FY 2025 Form 10-K, Note 1, Property and Equipment](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), [Nebius, Q3 2026 shareholder letter, Customers and Financial Update sections](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)

### N4 | Cash site operating costs

CoreWeave’s June 10-Q disclosed an **$87 million** year-over-year increase in quarterly data-center utilities and power expense. Its September 10-Q showed a **$146 million** increase, equal to **6.36%** of the $2.296 billion increase in revenue. Average September industrial electricity prices were **6.99¢/kWh in Texas, 8.35¢ in North Dakota and 9.86¢ in Virginia**, or about **$0.61 million–$0.86 million per continuously consumed MW-year**. These are regional averages. CoreWeave’s contract tariffs, actual load, cooling, maintenance, security and staffing determine its full cost. U.S. industrial prices rose from 8.90¢ to 9.52¢ over the same year, while CoreWeave describes automating fleet testing, provisioning and remediation. The evidence supports room for operating savings alongside higher power bills. [CoreWeave, June 2026 Form 10-Q, MD&A, Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm), [CoreWeave, September 2026 Form 10-Q, Note 8 and MD&A, Revenue and Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [EIA, November 2026 Electric Power Monthly, Table 5.6.A, Industrial columns](https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_a), [CoreWeave, ClusterMAX operations account, provisioning and fleet automation sections](https://wf.coreweave.com/blog/coreweave-becomes-the-only-provider-to-earn-three-consecutive-platinum-clustermax-tm-ratings)

A’s original site-cost path increased from **$1.214 million to $1.901 million per MW-year**, about **5.1% annually**. I used **4.0%** as a judgment for the nine-year rise from the original period-1 unit cost. It preserves a material increase for energy and physical operations while allowing the denser sites and documented automation to absorb some of the cost. That yields **$1.728 million per MW-year**, or **12.0%** of A’s $14.40 million mature yield. The revision phases in from period 2. B and C start with smaller implied dollar increases per MW, and C’s utilization and fixed commitments still pressure site costs. Their paths remain within the evidence. This calculation uses CoreWeave’s own modeled starting costs and published energy data. The exact portfolio tariff and mature staffing cost remain open.

### N5 | Platform delivery costs

CoreWeave’s published Forge pricing offers self-service, usage-based billing and customer-hosted storage. It also sells enterprise support and embeds specialists with some field-engineering customers through production deployment. On the lower-cost side, the product can use a shared deployment environment, and some customers operate the finished applications themselves. Nebius attributes part of its own cost growth to outsourced services, data-center utilities and additional operations staff, while also reporting expansion from post-training into managed inference. The evidence supports both substantial support work and savings from reuse. Neither company supplies the paid product mix, staff hours or incremental delivery cost needed to estimate this expense separately from physical site operations, R&D and overhead. Model’s platform delivery ratios are kept. A’s workflow moat still depends on paid renewals through hardware refreshes. [CoreWeave, Forge Pricing, plan features and hosting options](https://coreweave.com/forge-pricing), [CoreWeave, Physical AI Field Engineering launch, delivery and operating responsibilities](https://coreweave.com/news/coreweave-launches-physical-ai-field-engineering-to-turn-proprietary-data-into-production-ai), [Nebius, FY 2025 Form 20-F, Item 5, Cost of Revenues](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm), [Nebius, Q3 2026 shareholder letter, customer deployments](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)

## Revised drivers and schedules

Yield is USD millions per billable MW-year. In period 1 the yield applies to January–November 2027 and the forecast includes the $1.708 billion December 2026 stub. Site costs are a percentage of sales. Starting in period 6, A’s and B’s yield vectors return to the original paths. Period-5 and period-10 revenue are **$73.645 billion and $98.640 billion** for A, versus Weigh’s $65 billion and $105 billion, and **$56.070 billion and $67.130 billion** for B, versus $48 billion and $65 billion. All four comparisons are within 25%.

| Period | A yield before → after | B yield before → after | A site cost before → after |
|---|---:|---:|---:|
| 1 | 13.20 → 13.35 | 12.70 → 12.85 | 9.2% → 9.2% |
| 2 | 13.50 → 13.90 | 12.80 → 13.20 | 9.9% → 9.7% |
| 3 | 13.70 → 14.20 | 12.80 → 13.30 | 10.6% → 10.2% |
| 4 | 14.00 → 14.30 | 12.65 → 12.95 | 11.3% → 10.7% |
| 5 | 14.20 → 14.30 | 12.50 → 12.60 | 11.9% → 11.1% |
| 6 | 14.40 | 12.40 | 12.3% → 11.3% |
| 7 | 14.40 | 12.35 | 12.6% → 11.4% |
| 8 | 14.40 | 12.30 | 12.8% → 11.6% |
| 9 | 14.40 | 12.25 | 13.0% → 11.8% |
| 10 | 14.40 | 12.25 | 13.2% → 12.0% |

The following schedules are in USD billions. Other delivery combines fixed rent and platform delivery. Net income to common includes SBC and uses modeled cash tax. Negative working-capital investment releases cash. Net draws include repayments. Invested capital equals debt plus modeled book equity plus $0.618 billion of accrued financing interest. Other operating assets combine restricted cash, goodwill, intangible assets and other net operating assets.

### A | Workflow Franchise

| P | Revenue | Site | Other delivery | R&D | Sales + G&A | SBC | D&A | EBIT | Margin | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 28.63 | 2.63 | 6.07 | 0.97 | 1.37 | 1.23 | 12.94 | 3.41 | 11.91% | 4.20 | 0.06 | −0.85 |
| 2 | 43.09 | 4.18 | 9.39 | 1.55 | 2.11 | 1.72 | 19.15 | 4.98 | 11.56% | 6.04 | 0.09 | −1.14 |
| 3 | 55.38 | 5.65 | 12.35 | 2.10 | 2.82 | 2.05 | 24.53 | 5.87 | 10.60% | 7.10 | 0.11 | −1.34 |
| 4 | 65.07 | 6.96 | 14.83 | 2.60 | 3.51 | 2.28 | 29.49 | 5.39 | 8.28% | 7.51 | 0.13 | −2.25 |
| 5 | 73.65 | 8.17 | 17.16 | 3.09 | 4.12 | 2.50 | 33.10 | 5.49 | 7.46% | 7.57 | 0.15 | −2.22 |
| 6 | 81.36 | 9.19 | 19.20 | 3.58 | 4.64 | 2.77 | 34.58 | 7.41 | 9.10% | 7.36 | 0.16 | −0.11 |
| 7 | 87.12 | 9.93 | 20.82 | 4.01 | 5.14 | 2.96 | 33.61 | 10.65 | 12.23% | 7.10 | 0.17 | 3.38 |
| 8 | 92.16 | 10.69 | 22.21 | 4.33 | 5.53 | 3.13 | 32.87 | 13.40 | 14.54% | 6.89 | 0.31 | 6.20 |
| 9 | 95.76 | 11.30 | 23.17 | 4.60 | 5.84 | 3.26 | 32.13 | 15.46 | 16.15% | 6.83 | 1.24 | 7.40 |
| 10 | 98.64 | 11.84 | 23.97 | 4.83 | 6.12 | 3.35 | 32.01 | 16.53 | 16.75% | 6.85 | 2.32 | 7.35 |

| P | Capex | WC investment | Other investment | Net investment | Net draws | Owner CF | PV of owner CF | Closing NOL |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40.50 | −3.89 | 0.84 | 24.51 | 23.01 | −2.35 | −2.14 | 5.09 |
| 2 | 38.00 | −3.64 | 0.86 | 16.07 | 15.09 | −2.13 | −1.77 | 6.14 |
| 3 | 35.00 | −3.06 | 0.67 | 8.08 | 7.58 | −1.83 | −1.39 | 7.37 |
| 4 | 33.00 | −0.62 | 0.58 | 3.47 | 3.26 | −2.47 | −1.71 | 9.49 |
| 5 | 32.00 | 0.47 | 0.49 | −0.15 | −0.14 | −2.21 | −1.40 | 11.56 |
| 6 | 31.00 | 0.73 | 0.55 | −2.29 | −2.15 | 0.03 | 0.02 | 11.52 |
| 7 | 30.00 | 1.42 | 0.52 | −1.67 | −1.57 | 3.48 | 1.84 | 8.68 |
| 8 | 30.50 | 2.45 | 0.45 | 0.53 | 0.50 | 6.16 | 2.97 | 3.48 |
| 9 | 32.20 | 1.41 | 0.35 | 1.84 | 1.73 | 7.28 | 3.20 | 0.00 |
| 10 | 34.10 | 1.33 | 0.28 | 3.71 | 3.48 | 7.12 | 2.86 | 0.00 |

| P | Cash | Receivables + prepaids | Op. payables | Customer funding | PP&E | Lease asset / liability | Other op. assets | Capital | Debt | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.00 | 7.59 | 7.73 | 20.00 | 87.84 | 30.02 / 29.89 | 6.37 | 77.19 | 73.61 | 2.96 |
| 2 | 3.00 | 10.99 | 10.77 | 24.00 | 106.73 | 45.34 / 45.24 | 7.23 | 93.27 | 88.70 | 3.95 |
| 3 | 3.32 | 13.57 | 12.74 | 28.00 | 117.24 | 58.21 / 58.15 | 7.88 | 101.34 | 96.28 | 4.44 |
| 4 | 3.90 | 15.29 | 13.66 | 30.00 | 120.78 | 68.75 / 68.71 | 8.46 | 104.81 | 99.54 | 4.65 |
| 5 | 4.42 | 16.57 | 13.99 | 31.00 | 119.69 | 78.68 / 78.65 | 8.95 | 104.67 | 99.40 | 4.65 |
| 6 | 4.88 | 17.49 | 14.64 | 31.00 | 116.13 | 86.91 / 86.89 | 9.50 | 102.37 | 97.25 | 4.51 |
| 7 | 5.23 | 18.73 | 14.81 | 31.00 | 112.53 | 93.58 / 93.57 | 10.01 | 100.70 | 95.68 | 4.40 |
| 8 | 5.53 | 19.81 | 14.75 | 30.00 | 110.17 | 99.54 / 99.53 | 10.46 | 101.23 | 96.18 | 4.44 |
| 9 | 5.75 | 20.59 | 15.32 | 29.00 | 110.24 | 103.43 / 103.42 | 10.81 | 103.07 | 97.90 | 4.55 |
| 10 | 5.92 | 21.21 | 15.78 | 28.00 | 112.33 | 106.54 / 106.53 | 11.10 | 106.78 | 101.39 | 4.78 |

### B | Independent Supplier

| P | Revenue | Site | Other delivery | R&D | Sales + G&A | SBC | D&A | EBIT | Margin | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26.44 | 2.54 | 5.69 | 0.87 | 1.27 | 1.14 | 12.79 | 2.15 | 8.12% | 4.30 | 0.05 | −2.21 |
| 2 | 38.28 | 3.94 | 8.35 | 1.26 | 1.84 | 1.53 | 18.60 | 2.76 | 7.20% | 6.09 | 0.08 | −3.41 |
| 3 | 47.22 | 5.15 | 10.43 | 1.61 | 2.27 | 1.75 | 23.53 | 2.49 | 5.27% | 7.15 | 0.09 | −4.76 |
| 4 | 52.45 | 5.98 | 11.70 | 1.78 | 2.52 | 1.78 | 28.02 | 0.67 | 1.28% | 7.65 | 0.10 | −7.08 |
| 5 | 56.07 | 6.62 | 12.67 | 1.91 | 2.75 | 1.79 | 31.02 | −0.68 | −1.22% | 7.63 | 0.11 | −8.43 |
| 6 | 58.90 | 7.13 | 13.43 | 2.00 | 2.89 | 1.83 | 31.80 | −0.17 | −0.29% | 7.24 | 0.12 | −7.52 |
| 7 | 61.38 | 7.61 | 14.12 | 2.09 | 3.01 | 1.84 | 30.17 | 2.55 | 4.15% | 6.76 | 0.12 | −4.33 |
| 8 | 63.47 | 7.93 | 14.66 | 2.16 | 3.11 | 1.84 | 28.92 | 4.84 | 7.63% | 6.42 | 0.13 | −1.70 |
| 9 | 65.17 | 8.21 | 15.12 | 2.22 | 3.19 | 1.82 | 27.75 | 6.86 | 10.52% | 6.21 | 0.13 | 0.51 |
| 10 | 67.13 | 8.53 | 15.57 | 2.28 | 3.29 | 1.88 | 27.18 | 8.40 | 12.51% | 6.15 | 0.13 | 2.12 |

| P | Capex | WC investment | Other investment | Net investment | Net draws | Owner CF | PV of owner CF | Closing NOL |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 37.30 | −2.88 | 0.74 | 22.37 | 21.00 | −3.58 | −3.27 | 6.45 |
| 2 | 34.00 | −1.68 | 0.66 | 14.38 | 13.50 | −4.29 | −3.57 | 9.78 |
| 3 | 32.00 | −1.48 | 0.57 | 7.56 | 7.10 | −5.22 | −3.97 | 14.44 |
| 4 | 29.00 | 0.75 | 0.43 | 2.17 | 2.03 | −7.22 | −5.01 | 21.42 |
| 5 | 27.00 | 0.87 | 0.34 | −2.81 | −2.64 | −8.26 | −5.23 | 29.74 |
| 6 | 26.00 | 0.27 | 0.29 | −5.24 | −4.92 | −7.20 | −4.17 | 37.14 |
| 7 | 25.00 | 1.35 | 0.24 | −3.57 | −3.35 | −4.12 | −2.17 | 41.35 |
| 8 | 25.70 | 1.35 | 0.20 | −1.68 | −1.57 | −1.60 | −0.77 | 42.93 |
| 9 | 27.10 | 0.70 | 0.18 | 0.22 | 0.21 | 0.50 | 0.22 | 42.41 |
| 10 | 28.90 | 0.23 | 0.15 | 2.09 | 1.96 | 1.99 | 0.80 | 40.61 |

| P | Cash | Receivables + prepaids | Op. payables | Customer funding | PP&E | Lease asset / liability | Other op. assets | Capital | Debt | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.00 | 7.01 | 7.14 | 19.00 | 84.78 | 28.69 / 28.56 | 6.27 | 75.05 | 71.60 | 2.83 |
| 2 | 3.00 | 9.76 | 9.57 | 21.00 | 100.22 | 41.67 / 41.57 | 6.93 | 89.43 | 85.10 | 3.71 |
| 3 | 3.00 | 11.57 | 10.86 | 23.00 | 108.74 | 51.34 / 51.28 | 7.48 | 96.99 | 92.20 | 4.18 |
| 4 | 3.15 | 12.33 | 11.01 | 23.00 | 109.74 | 57.00 / 56.96 | 7.91 | 99.16 | 94.23 | 4.31 |
| 5 | 3.36 | 12.62 | 10.65 | 23.00 | 105.74 | 61.26 / 61.23 | 8.25 | 96.34 | 91.59 | 4.14 |
| 6 | 3.53 | 12.66 | 10.60 | 23.00 | 99.95 | 64.69 / 64.67 | 8.54 | 91.11 | 86.67 | 3.81 |
| 7 | 3.68 | 13.20 | 10.43 | 22.50 | 94.79 | 67.78 / 67.76 | 8.78 | 87.53 | 83.32 | 3.60 |
| 8 | 3.81 | 13.65 | 10.15 | 22.00 | 91.57 | 70.46 / 70.45 | 8.97 | 85.86 | 81.75 | 3.49 |
| 9 | 3.91 | 14.01 | 10.43 | 21.50 | 90.93 | 72.35 / 72.34 | 9.15 | 86.08 | 81.96 | 3.51 |
| 10 | 4.03 | 14.43 | 10.74 | 21.50 | 92.65 | 74.52 / 74.51 | 9.30 | 88.17 | 83.92 | 3.64 |

### Terminal and equity bridge

A’s period-10 EBIT margin rises from **15.55% to 16.75%**. A uses its modeled tax losses sooner, so its period-10 cash tax rises from $1.03 billion to $2.32 billion. In B, higher early earnings reduce the period-10 NOL from $43.29 billion to $40.61 billion and slightly reduce the finite terminal tax benefit. Period-10 growth is approximately 3.0% in both outcomes. Long-run growth, reinvestment and owner-funded shortfalls follow Model conventions.

| Terminal and equity calculation | A | B |
|---|---:|---:|
| \(g\) / \(R\) / NOPAT reinvestment share | 3.00% / 12.00% / 25.00% | 2.50% / 9.55% / 26.18% |
| Period-11 revenue / EBIT / NOPAT | 101.60 / 17.02 / 12.94 | 68.81 / 8.61 / 6.54 |
| Period-11 D&A / interest | 32.97 / 7.10 | 27.86 / 6.29 |
| Period-11 recurring / equivalent tax | 2.38 / 2.38 | 0.56 / 0.27 |
| Finite tax benefit at period 10 | 0.00 | 4.11 |
| Period-11 normalized NI | 7.54 | 2.05 |
| Period-11 capex / WC investment / other investment | 36.40 / −0.50 / 0.30 | 29.71 / −0.34 / 0.20 |
| Period-11 net investment / net borrowing | 3.23 / 3.04 | 1.71 / 1.61 |
| Period-11 owner cash flow | 7.34 | 1.94 |
| Terminal value at period 10 | 112.12 | 27.57 |
| PV of terminal value | 45.04 | 11.07 |
| PV of periods 1–10 | 2.47 | −27.14 |
| Excess assets | 1.36 | 1.36 |
| **Unfloored / floored value per share** | **$79.84 / $79.84** | **−$24.02 / $0.00** |

## Evidence

Ranges are period-10 endpoints in A / B / C order. Weighted values are USD per share, at the low input and high input respectively.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | Billable capacity, A–C | GW **6.85 / 5.48 / 2.63**, ranges **5.60–8.00 / 4.60–6.30 / 2.00–3.10** | $0.00 / $46.20 | Raise on accepted, billable handovers and funded follow-on projects. Lower on delivery slips, rejected handovers or cancellations. | Direct landlord handovers coexist with operator commissioning delays. [Applied Digital, November Form 8-K, slide 27](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm), [Nebius, Q3 letter, Capacity](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm) | **Kept.** Evidence covers particular sites and handover dates, leaving billable fleet conversion unsettled. |
| N2 | Blended fleet yield, A–C | USDm/MW-year **14.40 / 12.25 / 10.35**, ranges **12.00–16.50 / 9.70–14.00 / 8.50–12.00** | $0.00 / $40.30 | Raise on comparable realized prices and paid renewals of older GPUs. Lower on renewal discounts, weak utilization or a shift toward cheaper vintages and workloads. | Signed older-vintage repricing and five-year awards support a window of higher realizations. Contract and site denominators vary widely. [IREN, fiscal Q1 2027 results, pp. 1 and 3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), [CoreWeave, Q3 call, older fleet and renewal discussion](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf) | **A and B P1–P5 raised by $0.15 / $0.40 / $0.50 / $0.30 / $0.10 million per MW-year.** Period-10 yields kept. |
| N3 | Replacement capex, A–C | USD bn **34.10 / 28.90 / 10.80**, ranges **30.50–38.00 / 26.50–32.00 / 9.70–12.00** | $17.95 / $6.81 | Raise on larger installed refresh orders or faster retirements. Lower on paid reuse, cheaper equipment per delivered unit or reuse of cooling and power fit-out. | The installed-equipment benchmark, older-capacity renewals and shorter useful lives for selected servers point to different parts of the replacement cycle. [IREN, September 2025 10-Q, Note 20](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000081/iren-20250930.htm), [Amazon, FY 2025 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm) | **Kept.** The mature mix of retired, reused and replaced equipment remains unsettled. |
| N4 | Cash site costs, A–C | **13.2% / 12.7% / 13.4%** of sales, ranges **11.1%–15.3% / 10.8%–15.1% / 11.5%–16.0%** | $17.39 / $7.79 | Raise on sustained utility tariff increases, denser power draw or higher physical staffing costs. Lower on measured power efficiency, lower-cost sites or verified operating savings. | CoreWeave’s incremental utility disclosures, published tariffs and automation support a smaller real escalation than the A schedule implied. [CoreWeave, September 2026 10-Q, MD&A, Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [EIA, Electric Power Monthly, Table 5.6.A](https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_a) | **A to 12.0% by P10**, with the revision phased in from P2. B and C kept. |
| N5 | Platform delivery costs, A–C | **6.3% / 4.7% / 5.0%** of sales, ranges **4.5%–8.0% / 3.8%–6.0% / 4.0%–6.4%** | $16.71 / $8.71 | Raise on heavier paid support and integration workloads per contract. Lower on demonstrated self-service adoption, lower metered serving costs or less staff time per deployment. | Self-service and shared tools coexist with embedded specialists and enterprise support. [CoreWeave, Forge Pricing, plan and hosting details](https://coreweave.com/forge-pricing), [CoreWeave, Field Engineering launch, engagement responsibilities](https://coreweave.com/news/coreweave-launches-physical-ai-field-engineering-to-turn-proprietary-data-into-production-ai) | **Kept.** Product-level usage, delivery cost and support hours are undisclosed. |

## Sensitivities

USD per share. Parentheses show unfloored values where the common-equity floor applies. The pre-fade test locks period-7 ratios.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $102.54 | $63.55 | $29.75 | $51.05 |
| B | $0.00 (−$21.03) | $0.00 (−$25.90) | $0.00 (−$50.96) | $0.00 (−$70.79) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Franchise | 0.20 | $79.84 |
| B | Independent Supplier | 0.40 | $0.00 |
| C | Contract Runoff | 0.20 | $0.00 |
| D | Creditor Restructuring | 0.20 | $0.00 |
| | **Probability-weighted** | **1.00** | **$15.97** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| N2 | A | 0.20 → 0.20 | $63.05 → $66.17 |
| N2 | B | 0.40 → 0.40 | $0.00 → $0.00, unfloored −$27.27 → −$24.02 |
| N4 | A | 0.20 → 0.20 | $66.17 → $79.84 |