# 04 Reinforce — Aurora Innovation (NASDAQ: AUR)

**The probability-weighted value is $1.2216 per share as of December 1, 2026, down from $1.3147.** Full-year carrier utilization and shipper detention data support lowering mature paid miles per active Driver as a Service truck from 220,000 to 210,000 in A and from 200,000 to 190,000 in B. These are revised modeling judgments. Aurora has yet to disclose a full-year paid-mile series by fleet cohort. The four outcome probabilities still sum to 1.00.

## Selection

I reran the Stage 03 DCF at both ends of 55 evidence-based ranges. Each run changed one economic assumption. Where that assumption was shared, the run applied the corresponding low or high input across A, B and C together. For an annual series, the endpoint adjustment increased from zero in P1 to its full effect in P7. Activity was scaled proportionally, and per-mile rates were adjusted in dollars. The ranking uses the spread in probability-weighted, floored equity value. Flooring can conceal material changes in the funding and operating economics of B and C.

The original inputs reproduced $1.314668657888 per share. The 110 endpoint runs passed, and the updated model passed its decimal arithmetic, annual balance-sheet and growth checks. I added optional input overrides and structured output to the Stage 03 script so the screen and revised valuation use the same forecast and valuation functions. The five selected ranges are in the Evidence table. The prior bounds and the evidence that would move each selected input were recorded before the new source searches. [Stage 03 DCF](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T062259Z-e555/workings/03-model-dcf.ps1) · [Stage 04 rerun script](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T062259Z-e555/workings/04-reinforce-assumptions.ps1) · [Evidence tests recorded before research](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T062259Z-e555/workings/04-reinforce-evidence-plan.md)

The other 50 tested ranges are below. Slash-separated values follow A/B/C. Dollars and shares are in millions unless indicated. Bounds are judgments from the evidence available before reinforcement. Variable SG&A and A’s return on incremental capital were sixth and seventh, with spreads of $0.1769 and $0.1767 per share. Every other unselected input moved weighted value by $0.0969 or less between endpoints.

| Inputs | Low to high |
|---|---|
| Transportation as a Service activity and rates | Active trucks 250/80/2,000 to 500/420/4,000. Paid miles per truck 145/135/130 to 215/205/194 thousand. Price $1.76/1.76/1.80 to $2.50/2.50/2.65 per paid mile. Direct cost $1.34/1.42/1.27 to $1.88/1.98/1.72 per paid mile. |
| Delivery and corporate overhead | Fixed delivery $55/43/18 to $160/130/55. Fixed SG&A $120/80/38 to $300/190/100. Variable SG&A 3.5%/4.5%/3.0% to 7.8%/9.5%/7.5% of sales. SBC 11%/11%/9% to 25%/25%/22% of the applicable budget. |
| Reinvestment and operating liquidity | Cash capex $75/60/65 to $230/160/170. Trade capital before accruals 4.5%/5%/6% to 12%/14%/16% of sales. Overhead accrual 3% to 10% of applicable expense. Opening and current-purchase depreciation rates 18% to 30% and 6% to 14%. Delivery share of depreciation 40% to 78%. Final IP amortization weighting 25% to 75%. Opening operating cash $75 to $155. Mature operating cash 1% to 4% of sales. |
| Opening cash and December 2026 bridge | October–November share of Q4 spend 52% to 82%. December revenue $0.65 to $2.25. Q4 revenue $2 to $4, direct costs $8 to $19, R&D $185 to $235, SG&A $43 to $63, SBC $44 to $68, D&A $6 to $14, portfolio income $5 to $14, capex $45 to $105, WC investment −$25 to $16, and award tax remittances $12 to $35. Unreported ATM proceeds $0 to $85. Gross diluted shares 2,158 to 2,248. |
| Terminal and tax assumptions | Mature growth 2.85%/2.30%/1.60% to 4.00%/3.60%/3.20%. A’s incremental return 10.5% to 18%. State tax 2% to 6%. Usable federal and state legacy losses 40% to 100% and 10% to 70%. Usable federal and state legacy credits 15% to 85% and 0% to 60%. Usable pre-valuation 2026 loss 40% to 95%. Future state loss eligibility 20% to 85%. Annual state attribute expiry 5% to 35%. Opening corporate alternative minimum tax financial-statement loss $1,500 to $3,300. |
| Workout | Remaining unrestricted cash $45 to $220. PP&E recovery 12% to 45%. IP and business proceeds $15 to $170. Supplier and employee payables $80 to $125. Lease settlements $35 to $80. Purchase claims $10 to $55. Wind-down expense $35 to $125. Recovery in P1 to P3. |

## Research and decisions

All external sources below were retrieved December 1, 2026. Filed and reported figures are sourced. Calculations from them are identified as derived. Forecast inputs are judgments.

### N1 — DaaS realized price per paid mile

Kodiak’s Atlas agreement earns an annual fee for each accepted customer-owned truck, with a four-year term starting at acceptance. Kodiak reported $2.969 million of Q3 revenue, 70% from Driver as a Service (DaaS). Annualizing that share and dividing by the simple average of 35 opening and 37 closing Atlas trucks gives roughly **$231,000 per truck-year**, derived. Delivery dates and billing mix limit the estimate. It shows that an industrial customer will pay a substantial recurring fee for useful autonomy, with the customer supplying the tractor. The service is priced per vehicle and runs on a different duty cycle from highway freight. [Kodiak AI, November 2026 Form 424B3, Business, Atlas MSA](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071727/kodiakai424b3290832.htm) · [Kodiak AI, Q3 2026 Form 10-Q, statements of operations and Note 14](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) · [Kodiak AI, Q2 2026 results, business highlights](https://investors.kodiak.ai/news-releases/news-release-details/kodiak-ai-reports-second-quarter-2026-results-and-advances) · [Kodiak AI, Q3 2026 results, business highlights](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071058/exhibit991_financialresults.htm)

The highway evidence leaves room for lower fees. Covenant’s Expedited business earned **$2.10 of freight revenue per total mile** in FY2025, compared with **$3.13** in Dedicated. These are carrier revenues before operating costs and show how much the economics vary by service mix. The competitive Kodiak–DTL award establishes that carriers can buy a competing per-mile service. The public terms leave its effective fee, mileage minimums, and rebates unknown. The evidence cannot settle an Aurora unit price, so I kept **$0.92/$0.69/$0.77** in A/B/C. A signed highway renewal with realized invoices and a paid-mile denominator would resolve the largest uncertainty in the screen. [Covenant Logistics, FY2025 Form 10-K, Item 1, Expedited and Dedicated operating metrics](https://www.sec.gov/Archives/edgar/data/928658/000143774926006086/cvti20251231_10k.htm) · [Kodiak AI and DTL Transport, 75-truck agreement, commercial terms](https://investors.kodiak.ai/news-releases/news-release-details/kodiak-ai-and-dtl-transport-reach-historic-agreement-deploy-75)

### N2 — Installed DaaS truck path

Kodiak disclosed an August commitment for additional tractors on an agreed delivery schedule. At September 30 it had **$88.1 million** of remaining performance obligations through June 2031, entirely from one long-duration DaaS customer. Atlas ended Q3 with **37** Kodiak-equipped trucks, up from **35** in Q2 after its first two Western Star deliveries. These disclosures establish repeat buying and a second vehicle platform. They also show that progress on a committed program can be incremental and concentrated. Volvo Group separately reported **12,223** North American truck deliveries in Q2 2026 across its truck business. That shows the scale of an existing production system, with autonomous slot allocation and conversion rates still undisclosed. I kept **52,800/29,300/1,440** P10 installed trucks. Allocated production slots and sustained paid activations across several customers would provide a basis to move the path. [Kodiak AI, Q3 2026 Form 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/R20.htm) · [Kodiak AI, Q3 2026 results, business highlights](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071058/exhibit991_financialresults.htm) · [Volvo Group, Q2 2026 Report, p. 9, North America orders and deliveries](https://www.volvogroup.com/content/dam/volvo-group/markets/master/investors/reports-and-presentations/interim-reports/2026/volvo-group-q2-2026-eng.pdf.coredownload.pdf#page=9)

### N3 — DaaS direct cost per paid mile

Kodiak’s Q3 truck and freight operations expense rose to **$11.5 million** from **$6.6 million**. It attributed **$3.1 million** of the increase to infrastructure and **$2.2 million** to headcount supporting DaaS and long-haul development. Its expense includes hardware depreciation and remote and on-site support. The filing gives neither a paid-mile denominator for those activities nor a split between recurring delivery and the rollout. On the lower-cost side, MicroVision’s independently supplied long-range lidar is integrated into Kodiak’s sixth-generation platform. Hesai reported that lidar units sold rose from about **502,000** to **1.62 million** from 2024 to 2025. That demonstrates serial production capacity for a component category. Neither source gives Aurora’s supplier charge, maintenance burden, intervention labor or insured loss cost. I kept **$0.373/$0.371/$0.470** per paid mile. The revised forecasts therefore scale variable delivery expense with miles. Per-truck support obligations could make some of that expense less responsive. [Kodiak AI, Q3 2026 Form 10-Q, Item 2, Truck and Freight Operations](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) · [MicroVision and Kodiak AI, November 16, 2026 release, IRIS integration](https://investors.kodiak.ai/news-releases/news-release-details/microvision-lidar-powers-commercial-driverless-trucking-scale) · [Hesai Group, July 31, 2026 Form 6-K, p. 49, lidar shipments](https://investor.hesaitech.com/static-files/bbf62c8b-4e8c-4673-9786-2d1e68289a93#page=49)

### N4 — DaaS paid miles per active truck

Aurora reported **more than 225,000 annualized miles per truck** on selected operations, with its Q1 letter giving a weekly Werner operating example. Kodiak reported **64 consecutive days of system uptime** on one Atlas truck and more than **40,000 cumulative paid operating hours** in that fleet by June 30. These observations support high achievable use. System uptime includes time when a truck can operate, and selected-route miles give limited information about year-round fleet-average billable miles. [Aurora Innovation, Q1 2026 Shareholder Letter, Werner example](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000050/aurora26q1shareholderlet.htm) · [Aurora Innovation, September 2026 Investor Day, slide 16](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Kodiak AI, October 20, 2026 uptime release, operating results](https://investors.kodiak.ai/news-releases/news-release-details/kodiak-driver-sets-new-uptime-record-running-64-consecutive-days)

Covenant’s Expedited tractors averaged **177,114 total miles** in 2025 versus **185,340** in 2024. Its FY2025 filing describes the effects of non-revenue miles and temporarily unproductive tractors. Its Q3 2026 filing reported another **4.5%** year-over-year reduction in Expedited miles per unit for the first nine months. ATRI’s 2023 data found **117–209 hours of annual detention** by trucking sector for stops exceeding two hours. Removing the driving shift constraint improves achievable utilization. Loading, trailer availability, uneven dispatch, and repositioning still consume time or miles. Driver-based detention observations and Covenant’s fleet mix limit any direct numerical transfer to Aurora. [Covenant Logistics, FY2025 Form 10-K, Item 1, Expedited operating metrics and asset productivity](https://www.sec.gov/Archives/edgar/data/928658/000143774926006086/cvti20251231_10k.htm) · [Covenant Logistics, Q3 2026 Form 10-Q, Item 2, Expedited results](https://www.sec.gov/Archives/edgar/data/928658/000143774926035431/cvti20260930_10q.htm) · [American Transportation Research Institute, September 10, 2024, detention research findings](https://truckingresearch.org/2024/09/new-research-documents-substantial-financial-and-safety-impacts-from-truck-driver-detention/)

I revised A to **210,000** and B to **190,000**. At the 225,000 reference point, A’s original estimate left about 2% between selected-route annualized miles and mature fleet paid miles. The revision leaves about 7%. B’s allowance rises from about 11% to 16%, reflecting its less coordinated, multi-provider path. Both revised values still allow Aurora to outperform the reported conventional Expedited fleet on annual paid miles. I retained C at **175,000**. Its smaller repeat-route DaaS operation already carries a larger allowance and the new comparables give little information about utilization under those specific contracts. The decisive evidence would be customer invoices matched to a year of truck-level dispatched, loaded and billable miles and inactive days.

### N5 — R&D budget before plant depreciation

Mobileye’s nine-month net R&D was **$814 million** in 2026 and **$861 million** in 2025. The 2026 amount includes a **$162 million** government incentive and **$76 million** of customer engineering reimbursement. The 2025 nine-month period included **$61 million** of customer reimbursement. Adding the disclosed offsets produces a derived **$1,052 million** versus **$922 million** before those offsets. This shows the ongoing development burden in a multi-platform program and how verified cost sharing can reduce the amount the supplier bears. Kodiak’s nine-month R&D was **$65.7 million**, up from **$35.8 million** as it expanded its program. It shows a smaller current engineering footprint. Aurora’s maintenance budget for a scaled platform or a regional-only operation, and the corresponding cost sharing, remain unknown. I kept **$1,250/$840/$150 million**. Mobileye has different products, geographic incentives and accounting scope. Kodiak’s developing footprint is a weak guide to a mature budget. [Mobileye Global, Q3 2026 Form 10-Q, accounting policy for R&D incentives and reimbursements and Item 2, results of operations](https://www.sec.gov/Archives/edgar/data/1910139/000110465926120226/mbly-20260926x10q.htm) · [Kodiak AI, Q3 2026 Form 10-Q, statements of operations and Item 2, R&D](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm)

## Revised drivers and schedules

A’s P10 mileage revision scales the prior annual path toward **210/220** and B’s toward **190/200**, with the fraction of the adjustment increasing by one-sixth per year from P2 to P7. `T` means Transportation as a Service and `D` means Driver as a Service. P1 mileage per truck below covers the eleven modeled 2027 months. The P1 annual input is 180,000 for A and 155,000 for B. Freight rates, installed truck counts and TaaS miles retain the Stage 03 inputs. The dollar schedules are USD millions. They use the Stage 03 **9.55%** discount rate, **2,206.447857 million** diluted shares, **$754 million** of excess assets and **0%** financing debt share. Forecast outputs below are derived using the judgments above. [Stage 03 model](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T062259Z-e555/03-model.md) · [Stage 04 rerun script](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T062259Z-e555/workings/04-reinforce-assumptions.ps1)

| P | A paid miles per D truck before → after | A total D paid miles (m) | B paid miles per D truck before → after | B total D paid miles (m) |
|---:|---:|---:|---:|---:|
| 1 | 165,000 → 165,000 | 38.0 | 142,083 → 142,083 | 19.2 |
| 2 | 188,000 → 186,576 | 303.2 | 168,000 → 166,600 | 141.6 |
| 3 | 195,000 → 192,045 | 998.6 | 178,000 → 175,033 | 442.0 |
| 4 | 200,000 → 195,455 | 2,306.4 | 185,000 → 180,375 | 1,046.2 |
| 5 | 205,000 → 198,788 | 4,035.4 | 190,000 → 183,667 | 1,873.4 |
| 6 | 210,000 → 202,045 | 5,940.1 | 195,000 → 186,875 | 2,840.5 |
| 7 | 215,000 → 205,227 | 7,798.6 | 198,000 → 188,100 | 3,809.0 |
| 8 | 218,000 → 208,091 | 9,364.1 | 200,000 → 190,000 | 4,626.5 |
| 9 | 220,000 → 210,000 | 10,395.0 | 200,000 → 190,000 | 5,187.0 |
| 10 | 220,000 → 210,000 | 10,899.0 | 200,000 → 190,000 | 5,491.0 |

### Operating income

| ID | P | T sales | D sales | Revenue | Growth | Cost of revenue | R&D | SG&A | EBIT | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 107.5 | 32.6 | 140.1 | — | 226.4 | 864.6 | 208.0 | −1,158.8 | −827.1% |
| A | 2 | 162.8 | 269.8 | 432.6 | 208.8% | 464.4 | 913.8 | 228.8 | −1,174.4 | −271.4% |
| A | 3 | 178.4 | 918.7 | 1,097.1 | 153.6% | 808.4 | 968.8 | 265.3 | −945.4 | −86.2% |
| A | 4 | 182.1 | 2,168.0 | 2,350.1 | 114.2% | 1,355.1 | 1,022.3 | 329.3 | −356.6 | −15.2% |
| A | 5 | 180.9 | 3,793.3 | 3,974.2 | 69.1% | 2,011.6 | 1,063.5 | 413.6 | 485.5 | 12.2% |
| A | 6 | 175.6 | 5,524.3 | 5,699.9 | 43.4% | 2,706.7 | 1,103.0 | 503.5 | 1,386.7 | 24.3% |
| A | 7 | 169.2 | 7,174.7 | 7,343.9 | 28.8% | 3,374.4 | 1,142.7 | 588.9 | 2,237.9 | 30.5% |
| A | 8 | 166.7 | 8,615.0 | 8,781.7 | 19.6% | 3,944.9 | 1,192.7 | 663.0 | 2,981.1 | 33.9% |
| A | 9 | 164.2 | 9,563.4 | 9,727.6 | 10.8% | 4,243.3 | 1,243.0 | 710.0 | 3,531.3 | 36.3% |
| A | 10 | 165.7 | 10,027.1 | 10,192.8 | 4.8% | 4,339.1 | 1,293.6 | 735.6 | 3,824.5 | 37.5% |
| B | 1 | 87.9 | 15.3 | 103.2 | — | 187.6 | 808.6 | 195.0 | −1,088.1 | −1,054.0% |
| B | 2 | 122.1 | 114.7 | 236.8 | 129.4% | 320.3 | 816.2 | 198.4 | −1,098.1 | −463.7% |
| B | 3 | 138.0 | 353.6 | 491.6 | 107.6% | 490.0 | 835.1 | 210.0 | −1,043.5 | −212.3% |
| B | 4 | 133.9 | 816.0 | 949.9 | 93.2% | 759.5 | 842.6 | 221.7 | −873.9 | −92.0% |
| B | 5 | 116.8 | 1,423.8 | 1,540.6 | 62.2% | 1,086.1 | 848.6 | 246.1 | −640.3 | −41.6% |
| B | 6 | 98.7 | 2,102.0 | 2,200.7 | 42.9% | 1,447.4 | 848.4 | 276.0 | −371.2 | −16.9% |
| B | 7 | 80.9 | 2,742.5 | 2,823.4 | 28.3% | 1,796.6 | 852.5 | 303.5 | −129.3 | −4.6% |
| B | 8 | 68.0 | 3,284.8 | 3,352.9 | 18.8% | 2,093.7 | 856.6 | 332.9 | 69.6 | 2.1% |
| B | 9 | 63.0 | 3,630.9 | 3,693.9 | 10.2% | 2,199.6 | 866.0 | 352.1 | 276.2 | 7.5% |
| B | 10 | 63.3 | 3,788.8 | 3,852.1 | 4.3% | 2,208.4 | 875.8 | 362.4 | 405.4 | 10.5% |

A’s P5 revenue is **10.4% above** weigh and P10 is **7.3% below**. B’s are **14.1% above** and **8.3% below**. Lower sales spread the same engineering budgets across fewer paid miles. A reaches a **57.4%** P10 gross margin and **37.5%** EBIT margin. B reaches **42.7%** and **10.5%**, with a lower fee and a higher engineering burden per sales dollar.

### Owner cash flow

SBC is included in costs. NI is normalized net income to common after cash tax. WC investment includes the change in required operating cash. Forecast interest, net borrowing and separate other reinvestment are zero. Sales-weighted acquired-IP amortization shifts slightly even in years where the underlying operating driver has little or no change.

| ID | P | SBC in costs | Cash tax | NI | D&A | Capex | WC investment | Owner CF | PV of owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 220.1 | 0.0 | −1,158.8 | 68.7 | 159.2 | −22.0 | −1,227.4 | −1,120.4 |
| A | 2 | 232.8 | 0.0 | −1,174.4 | 92.3 | 143.0 | 11.6 | −1,236.8 | −1,030.5 |
| A | 3 | 239.1 | 0.0 | −945.4 | 116.6 | 140.0 | 38.1 | −1,006.9 | −765.9 |
| A | 4 | 261.9 | 0.0 | −356.6 | 147.6 | 132.0 | 79.0 | −420.0 | −291.6 |
| A | 5 | 272.4 | 7.0 | 478.5 | 179.4 | 104.0 | 96.9 | 457.1 | 289.7 |
| A | 6 | 297.1 | 20.1 | 1,366.6 | 208.9 | 102.0 | 128.5 | 1,345.0 | 778.1 |
| A | 7 | 304.0 | 41.6 | 2,196.3 | 237.3 | 106.0 | 141.6 | 2,186.0 | 1,154.4 |
| A | 8 | 326.3 | 244.0 | 2,737.1 | 263.0 | 108.0 | 135.4 | 2,756.7 | 1,328.9 |
| A | 9 | 324.7 | 717.5 | 2,813.8 | 193.9 | 112.0 | 78.3 | 2,817.4 | 1,239.8 |
| A | 10 | 337.6 | 956.1 | 2,868.4 | 109.0 | 118.0 | 36.6 | 2,822.8 | 1,133.9 |
| B | 1 | 205.9 | 0.0 | −1,088.1 | 68.5 | 135.3 | −18.2 | −1,136.8 | −1,037.7 |
| B | 2 | 206.5 | 0.0 | −1,098.1 | 88.8 | 125.0 | 6.8 | −1,141.1 | −950.8 |
| B | 3 | 202.0 | 0.0 | −1,043.5 | 110.2 | 119.0 | 15.8 | −1,068.1 | −812.4 |
| B | 4 | 205.3 | 0.0 | −873.9 | 137.2 | 112.0 | 35.8 | −884.5 | −614.1 |
| B | 5 | 200.7 | 0.0 | −640.3 | 166.8 | 99.0 | 47.0 | −619.5 | −392.7 |
| B | 6 | 195.5 | 0.0 | −371.2 | 196.3 | 88.0 | 51.8 | −314.7 | −182.1 |
| B | 7 | 201.3 | 0.0 | −129.3 | 222.4 | 83.0 | 54.1 | −44.0 | −23.3 |
| B | 8 | 196.0 | 1.0 | 68.6 | 244.2 | 84.0 | 39.9 | 188.9 | 91.0 |
| B | 9 | 201.0 | 4.0 | 272.2 | 174.2 | 86.0 | 25.2 | 335.1 | 147.5 |
| B | 10 | 204.4 | 5.9 | 399.6 | 89.5 | 89.0 | 11.2 | 388.8 | 156.2 |

### Operating balance sheet and tax attributes

ROU is the operating lease right-of-use asset. Total assets include $17 million of restricted collateral. Other net WC excludes cash. The tax attributes are modeled ending usable balances. NOL is net operating loss.

| ID | P | Required cash | PP&E | Acquired IP | ROU | Lease liability | Other net WC | Assets | Operating liabilities | Equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 100.0 | 319.3 | 614.5 | 82.2 | 81.2 | −67.6 | 1,133.0 | 148.8 | 984.2 |
| A | 2 | 100.0 | 377.8 | 606.8 | 85.5 | 84.5 | −56.0 | 1,187.1 | 140.5 | 1,046.6 |
| A | 3 | 100.0 | 420.7 | 587.3 | 86.3 | 85.3 | −17.8 | 1,211.2 | 103.1 | 1,108.1 |
| A | 4 | 100.0 | 446.9 | 545.5 | 86.3 | 85.3 | 61.1 | 1,256.8 | 85.3 | 1,171.5 |
| A | 5 | 100.0 | 442.2 | 474.8 | 85.8 | 84.8 | 158.0 | 1,277.8 | 84.8 | 1,193.0 |
| A | 6 | 114.0 | 436.7 | 373.4 | 85.2 | 84.2 | 272.4 | 1,298.8 | 84.2 | 1,214.6 |
| A | 7 | 146.9 | 436.0 | 242.7 | 84.6 | 83.6 | 381.2 | 1,308.4 | 83.6 | 1,224.8 |
| A | 8 | 175.6 | 437.3 | 86.5 | 84.3 | 83.3 | 487.8 | 1,288.6 | 83.3 | 1,205.3 |
| A | 9 | 194.6 | 441.9 | 0.0 | 84.0 | 83.0 | 547.2 | 1,284.7 | 83.0 | 1,201.7 |
| A | 10 | 203.9 | 450.9 | 0.0 | 84.0 | 83.0 | 574.5 | 1,330.2 | 83.0 | 1,247.2 |
| B | 1 | 100.0 | 297.9 | 612.3 | 81.3 | 80.3 | −63.8 | 1,108.5 | 144.1 | 964.4 |
| B | 2 | 100.0 | 344.9 | 601.5 | 83.3 | 82.3 | −57.0 | 1,146.6 | 139.2 | 1,007.4 |
| B | 3 | 100.0 | 376.1 | 579.1 | 84.0 | 83.0 | −41.2 | 1,156.2 | 124.2 | 1,032.0 |
| B | 4 | 100.0 | 394.1 | 535.9 | 83.3 | 82.3 | −5.4 | 1,130.3 | 87.6 | 1,042.6 |
| B | 5 | 100.0 | 396.5 | 465.7 | 81.6 | 80.6 | 41.6 | 1,102.4 | 80.6 | 1,021.8 |
| B | 6 | 100.0 | 388.5 | 365.4 | 81.0 | 80.0 | 93.4 | 1,045.4 | 80.0 | 965.4 |
| B | 7 | 100.0 | 377.7 | 236.8 | 81.0 | 80.0 | 147.6 | 960.1 | 80.0 | 880.1 |
| B | 8 | 100.0 | 370.2 | 84.1 | 81.0 | 80.0 | 187.5 | 839.9 | 80.0 | 759.9 |
| B | 9 | 100.0 | 366.2 | 0.0 | 81.0 | 80.0 | 212.8 | 776.9 | 80.0 | 696.9 |
| B | 10 | 100.0 | 365.7 | 0.0 | 81.0 | 80.0 | 224.0 | 787.7 | 80.0 | 707.7 |

| P | A/B plant D&A | A/B acquired-IP amortization | A/B federal NOL | A/B state NOL | A/B federal credit | A/B state credit |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 66.2 / 63.8 | 2.5 / 4.7 | 3,984.0 / 3,913.2 | 2,357.0 / 2,314.5 | 124.0 / 124.0 | 15.8 / 15.8 |
| 2 | 84.6 / 78.0 | 7.7 / 10.8 | 5,158.4 / 5,011.3 | 3,061.6 / 2,973.4 | 124.0 / 124.0 | 15.8 / 15.8 |
| 3 | 97.1 / 87.8 | 19.5 / 22.4 | 6,103.8 / 6,054.8 | 3,440.3 / 3,410.9 | 124.0 / 124.0 | 15.8 / 15.8 |
| 4 | 105.7 / 93.9 | 41.8 / 43.3 | 6,460.4 / 6,928.7 | 3,494.0 / 3,775.0 | 124.0 / 124.0 | 15.8 / 15.8 |
| 5 | 108.7 / 96.6 | 70.7 / 70.2 | 6,071.9 / 7,569.0 | 2,969.4 / 4,023.0 | 108.7 / 124.0 | 13.8 / 15.8 |
| 6 | 107.5 / 96.0 | 101.4 / 100.2 | 4,962.6 / 7,940.2 | 1,802.5 / 4,129.9 | 65.0 / 124.0 | 6.2 / 13.4 |
| 7 | 106.7 / 93.8 | 130.6 / 128.6 | 3,172.3 / 8,069.4 | 12.2 / 4,109.1 | 0.0 / 124.0 | 0.0 / 11.4 |
| 8 | 106.7 / 91.5 | 156.2 / 152.7 | 787.4 / 8,013.8 | 0.0 / 3,969.7 | 0.0 / 121.8 | 0.0 / 9.4 |
| 9 | 107.4 / 90.1 | 86.5 / 84.1 | 0.0 / 7,792.8 | 0.0 / 3,686.1 | 0.0 / 113.1 | 0.0 / 6.9 |
| 10 | 109.0 / 89.5 | 0.0 / 0.0 | 0.0 / 7,468.5 | 0.0 / 3,341.5 | 0.0 / 100.3 | 0.0 / 4.2 |

### Terminal value and funding

A retains its conditional platform integration and requalification moat and **14%** incremental return. B earns **9.55%** on incremental capital. At the existing terminal tax convention and zero debt share, P11 NI equals NOPAT. B’s first positive owner cash flow moves from P7 to **P8**. Its cumulative economic funding deficit peaks at **$5,208.8 million** in P7, or **$4,454.8 million above excess assets**, increasing the tension with weigh’s assumption that equity remains available through the ramp. A’s deficit peaks at **$3,891.1 million** in P4, or **$3,137.1 million above excess assets**. These are modeled owner cash flow deficits, including SBC as an owner cost. The new evidence establishes neither funding capacity nor a different outcome probability.

| Valuation component | A | B |
|---|---:|---:|
| \(r\) / \(g\) / \(R\) | 9.55% / 3.25% / 14.00% | 9.55% / 2.75% / 9.55% |
| P11 revenue | 10,524.0 | 3,958.0 |
| P11 EBIT | 3,948.8 | 416.6 |
| P11 NOPAT and NI | 2,961.6 | 312.4 |
| Share of NOPAT reinvested | 23.21% | 28.80% |
| P11 net investment | 687.5 | 90.0 |
| P11 owner cash flow | 2,274.1 | 222.5 |
| Terminal value at P10 | 36,096.5 | 3,271.7 |
| PV of terminal value | 14,499.1 | 1,314.2 |
| PV of P1–P10 owner cash flow | 2,716.3 | −3,618.3 |
| Excess assets | 754.0 | 754.0 |
| Equity before floor | 17,969.4 | −1,550.2 |

## Evidence

Ranges and figures are P10 inputs in A/B/C order. The endpoint values use the original model and probabilities, in dollars per AUR share.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---|---|---|---|
| N1 | DaaS fee, A/B/C | $0.92/0.69/0.77. Low $0.68/0.48/0.60, high $1.10/0.86/0.95 | $0.3448 / $2.6062 | Higher binding fees or carrier savings would raise it. Rebates, lower bids or weaker carrier economics would lower it. | Recurring industrial fees and wide differences in highway yields. [Kodiak 424B3, Atlas MSA](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071727/kodiakai424b3290832.htm) · [Covenant FY2025 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/928658/000143774926006086/cvti20251231_10k.htm) | **Kept, unsettled.** Highway paid fee and renewal terms are undisclosed. |
| N2 | Installed DaaS trucks, A/B/C | 52,800/29,300/1,440. Low 34,000/16,000/850, high 76,000/46,000/2,350 | $0.5871 / $2.7561 | Accepted reorders and allocated slots would raise it. Activation slips, concentration or binding capacity constraints would lower it. | Repeat commitment and 35-to-37 deliveries, plus existing OEM throughput. [Kodiak Q3 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/R20.htm) · [Kodiak Q3 results, commercial highlights](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071058/exhibit991_financialresults.htm) · [Volvo Q2 report, p. 9](https://www.volvogroup.com/content/dam/volvo-group/markets/master/investors/reports-and-presentations/interim-reports/2026/volvo-group-q2-2026-eng.pdf.coredownload.pdf#page=9) | **Kept, unsettled.** Paid activations by OEM, customer and date are needed to calibrate the ramp. |
| N3 | DaaS variable direct cost, A/B/C | $0.373/0.371/0.470 per paid mile. Low $0.28/0.29/0.37, high $0.51/0.51/0.63 | $1.9181 / $0.7355 | Higher recurring hardware, support or insurance costs would raise it. Lower realized serial costs or measured intervention needs would lower it. | Rising near-term support cost and evidence of industrializing sensor supply. [Kodiak Q3 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) · [MicroVision/Kodiak, November 16 integration release](https://investors.kodiak.ai/news-releases/news-release-details/microvision-lidar-powers-commercial-driverless-trucking-scale) · [Hesai July Form 6-K, p. 49](https://investor.hesaitech.com/static-files/bbf62c8b-4e8c-4673-9786-2d1e68289a93#page=49) | **Kept, unsettled.** Public figures cannot isolate Aurora’s recurring cost per paid mile. |
| N4 | Paid DaaS miles per truck, A/B/C | 220/200/175 thousand. Low 165/145/130, high 240/225/198 | $0.8019 / $1.5004 | Sustained paid cohort utilization or billing for empty miles would raise it. Dwell, unpaid miles or downtime would lower it. | High selected-route capacity, weaker full-year fleet mileage and persistent shipper detention. [Aurora Q1 letter, Werner example](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000050/aurora26q1shareholderlet.htm) · [Kodiak October uptime release](https://investors.kodiak.ai/news-releases/news-release-details/kodiak-driver-sets-new-uptime-record-running-64-consecutive-days) · [Covenant FY2025 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/928658/000143774926006086/cvti20251231_10k.htm) · [ATRI detention findings](https://truckingresearch.org/2024/09/new-research-documents-substantial-financial-and-safety-impacts-from-truck-driver-detention/) | **210/190/175 thousand.** A and B receive more allowance between selected-route and fleet-wide paid mileage. C already carries a larger allowance for its narrower scope. |
| N5 | Annual R&D before plant D&A, A/B/C | $1,250/840/150m. Low $850/650/105m, high $1,800/1,150/300m | $1.4990 / $1.0845 | More ongoing platform obligations would raise it. Demonstrated lower recurring expense or signed cost sharing would lower it. | Multi-platform gross spend, real offsets and a smaller competing program. [Mobileye Q3 10-Q, R&D accounting and Item 2](https://www.sec.gov/Archives/edgar/data/1910139/000110465926120226/mbly-20260926x10q.htm) · [Kodiak Q3 10-Q, statements and Item 2](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) | **Kept, unsettled.** Aurora’s recurring engineering scope and attributable partner contributions remain uncertain. |

## Sensitivities

The rates are 8.55% and 10.55%. The last column freezes the P7 operating margin, capex, D&A and other net working-capital ratios. Values are floored, with B’s unfloored figures in parentheses.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |
|---|---:|---:|---:|---:|
| A | $10.3105 | $6.5906 | $8.1441 | $6.7390 |
| B | $0.0000 (−$0.6000) | $0.0000 (−$0.7754) | $0.0000 (−$0.7026) | $0.0000 (−$1.7395) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Preferred Platform | 0.15 | $8.1441 |
| B | Competitive Licensing | 0.35 | $0.0000 (−$0.7026 unfloored) |
| C | Dedicated Freight | 0.20 | $0.0000 (−$0.5311 unfloored) |
| D | Forced Restructuring | 0.30 | $0.0000 (−$0.0100 unfloored) |
| | **Probability-weighted** | **1.00** | **$1.2216** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| N4 | A | 0.15 → 0.15 | $8.7645 → $8.1441 |
| N4 | B | 0.35 → 0.35 | $0.0000 → $0.0000 floored. −$0.5151 → −$0.7026 unfloored. |