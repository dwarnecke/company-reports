# AUR · Stage 04 Reinforce

**Probability-weighted value falls from $1.76267 to $1.37862 per Class A share.** Factory Standard falls from $8.81333 to $6.89310 per share after reducing its period-10 average active DaaS fleet from 72,000 to 64,000 trucks. Volvo’s deployment of a second autonomy supplier on the same factory platform supports a lower Aurora share even if repeat factory programs succeed. The four outcome probabilities remain 20%, 35%, 20%, and 25%.

Valuation date is December 1, 2026. The rerun uses Stage 03’s 9.68% discount rate, 3.00% perpetual nominal growth, 2,206.447857 million diluted shares, $750.021739 million of excess assets, and zero funded-debt share. Financial schedules are in USD millions unless indicated. Primary sources cited below were retrieved December 1, 2026, local time. Published figures are identified as reported, forecast inputs and endpoints are judgments, and schedules and valuations are derived. [Stage 03 Model](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/03-model.md)

## Sensitivity screen and evidence

I reran the Stage 03 script at both ends of 56 assumption ranges, one at a time, applying changes shared across outcomes together. I ranked the assumptions by the absolute difference between their two probability-weighted values after the equity floors. I recorded what would raise or lower each of the five leading assumptions before searching for new evidence. In the final fleet test, I held periods 1–4 fixed and phased the period-10 change in from period 5 to distinguish mature factory share from early delivery timing. All five assumptions retained their ranks. The next largest spreads were B’s period-10 active fleet at $0.45505 per share, A’s period-5 adoption timing at $0.37342, and A’s mature SG&A at $0.31334. The PowerShell script prints the full screen and its range bases. Running it with `-Updated` prints the revised forecasts and valuation. Its decimal discount check reconciles $121 in two years at 10% to $100 today. [Reinforce calculation script](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/04-reinforce-assumption-ranges.ps1)

### N1 · Active DaaS trucks in Factory Standard

Volvo reported in October that the **Volvo VNL Autonomous fitted with the Waabi Driver was carrying Warp customer freight directly to third-party facilities on Dallas–Houston**, with an observer in the driver’s seat. Volvo designed that platform to accept partner driving systems. The July Oklahoma launch supplies evidence in Aurora’s favor. Volvo was integrating Aurora hardware on its Virginia production line and delivering freight to customer endpoints, with manual handling in the yards. PACCAR also gives Aurora a route to factory scale outside Volvo. PACCAR reported 29.3% of the 170,800 U.S. and Canadian heavy-duty retail units sold in the first nine months of 2026. That figure measures PACCAR’s existing channel. Aurora’s future allocation and binding order volumes are undisclosed. [Volvo Group, *Volvo and Waabi kick off customer operations in Texas, starting with Warp*, October 5, customer operation and platform sections](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html) · [Volvo Autonomous Solutions, *Autonomous freight expands to Oklahoma with deliveries directly to customers*, July 2026, partnership and lane sections](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/insights/articles/2026/jul/autonomous-freight-expands-to-oklahoma-with-deliveries-directly-to-customers.html) · [PACCAR, Q3 2026 Form 10-Q, MD&A, Truck, heavy-duty retail sales](https://www.sec.gov/Archives/edgar/data/75362/000119312526436124/pcar-20260930.htm)

The evidence supports **64,000 average active trucks in P10**, a judgment that allows for competing fitments on a major platform and continued Aurora growth through multiple factory programs. The 8,000-truck reduction is a sizing judgment because platform allocations remain private. Factory qualification still supports repeat business inside A, so its 12.00% return on new capital continues to apply. The observed rivalry changes A’s conditional share. The information needed to revise the probability of repeat factory adoption would be production allocations and follow-on carrier orders across platforms.

### N2 · DaaS fee

The executed Kodiak–Atlas agreement establishes a license-fee obligation for each accepted tractor and a service-level mechanism that can reduce subsequent bills. It also provides for transition to an alternate supplier and prorated fees after qualifying termination. The agreement supports carriers’ willingness to pay contractually for the driving system, and it shows how gross fees can differ from realized fees. Rates, key thresholds and fee duration are redacted, and the industrial deployment has a different operating profile from Aurora’s highway service. Aurora’s **$0.85 per mile** remains a judgment based on its own illustrative carrier economics. The missing evidence is a highway agreement disclosing net rate, eligible mileage, minimum volume and credits together. [Kodiak AI, Q2 2026 Form 10-Q Exhibit 10.1, *Amended and Restated Autonomous Vehicle Master Solutions Agreement*, §§16.1–16.3 and 28.3, service-level agreement §§7–9](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm) · [Aurora, September 23, 2026 Form 8-K Exhibit 99.2, Investor Day, slide 22, comparative cost per mile](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm)

### N3 · Direct DaaS cost per paid mile

The Atlas contract allocates maintenance and insurance responsibilities across customer and licensor. Volvo coordinates vehicle uptime in its Aurora service, and Kodiak’s supplier release describes a modular lidar installation designed for serviceability. Those arrangements give the developer ways to limit its own field burden. In the other direction, Kodiak reported quarterly truck and freight operations expense of **$11.5 million versus $6.6 million**, driven mainly by infrastructure and staffing for both DaaS and long-haul development. The expense includes hardware depreciation and covers several activities. The sources give no delivered hardware price, warranty cost, claims cost or comparable paid-mile denominator. I retained **$0.36 per paid mile before D&A** for A in P10. [Kodiak AI, Q2 2026 Form 10-Q Exhibit 10.1, Atlas agreement, maintenance and insurance provisions](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm) · [Volvo Autonomous Solutions, July 2026 Oklahoma launch, division of operating responsibilities](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/insights/articles/2026/jul/autonomous-freight-expands-to-oklahoma-with-deliveries-directly-to-customers.html) · [Kodiak AI and MicroVision, *MicroVision Lidar Powers Commercial Driverless Trucking at Scale*, November 16, hardware and serviceability paragraphs](https://investors.kodiak.ai/news-releases/news-release-details/microvision-lidar-powers-commercial-driverless-trucking-scale) · [Kodiak AI, Q3 2026 Form 10-Q, MD&A, Truck and Freight Operations](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm)

### N4 · Paid miles per active truck

Kodiak reported more than **58,000 cumulative paid driverless hours** through September and disclosed one industrial truck with **64 consecutive days of uptime**. These observations support sustained availability. The mileage that earns a fee also depends on load matching, yard handling and contract terms. Werner reported **15.83% empty miles** in its FY2025 One-Way Truckload operation, and Volvo’s Oklahoma route still involves manual yard moves. Werner’s empty-mile percentage cannot be assigned to Aurora’s invoices without knowing the billing terms. Aurora’s reported run rate above 225,000 miles on selected long-haul deployments gives useful context. An observed fleet-wide annual paid-mile figure is still missing, so I retained **235,000 paid miles per active truck** in A’s P10. [Kodiak AI, Q3 2026 Form 10-Q, MD&A, Key Operating Metrics](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) · [Kodiak AI, *Kodiak Driver Sets New Uptime Record*, October 20, deployment results](https://kodiak.ai/news/kodiak-driver-uptime-record) · [Werner Enterprises, FY2025 Form 10-K, MD&A, One-Way Truckload operating statistics](https://www.sec.gov/Archives/edgar/data/793074/000079307426000071/wern-20251231.htm) · [Volvo Autonomous Solutions, July 2026 Oklahoma launch, lane section](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/insights/articles/2026/jul/autonomous-freight-expands-to-oklahoma-with-deliveries-directly-to-customers.html) · [Aurora, September 23, 2026 Form 8-K Exhibit 99.2, Investor Day, slide 16, utilization](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm)

### N5 · Development expense

Mobileye reported net R&D of **$889 million in FY2023, $1,083 million in FY2024, and $1,151 million in FY2025**. A supplier supplying multiple vehicle programs can face rising absolute engineering budgets as it expands. There is also evidence of cost sharing. The executed TRATON–PlusAI agreement specifies **$25 million** of OEM consideration for defined deliverables, subject to its milestone payment schedule. Its scope includes driver assistance and specified long-haul Level 4 work. Volvo reported that Aurora’s prior work shortened development for the Oklahoma lane, with new endpoint work still required. These sources establish mechanisms that can lower Aurora’s burden, while Aurora’s actual reimbursements, spending per factory program and cost of new operating domains remain unknown. I retained A’s **$2,600 million P10 development expense before allocated tangible D&A**, implying $2,674 million of reported R&D in the income schedule. [Mobileye Global, FY2025 Form 10-K, MD&A and consolidated statements, Research and Development, Net](https://www.sec.gov/Archives/edgar/data/1910139/000110465926014300/mbly-20251227x10k.htm) · [TRATON and PlusAI, *Acceleration Agreement*, SEC Exhibit 10.22, Articles I, III, IV and VI](https://www.sec.gov/Archives/edgar/data/2086744/000119312526418671/ck0002033991-ex10_22.htm) · [Volvo Autonomous Solutions, July 2026 Oklahoma launch, lane development section](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/insights/articles/2026/jul/autonomous-freight-expands-to-oklahoma-with-deliveries-directly-to-customers.html)

## Revised Factory Standard forecast

The only input change is the average active DaaS fleet. The reduction increases from 1,333⅓ trucks in P5 to 8,000 in P10 in six equal annual steps. P1–P4 retain the Stage 03 forecasts. At 64,000 trucks × 235,000 paid miles, P10 DaaS covers **15.040 billion priced miles**, down from 16.920 billion. Against the Weigh denominator of 224.796 billion U.S. combination-truck miles including conventional service, the DaaS share moves from **7.53% to 6.69%**. Including Aurora’s 66 million TaaS miles puts the new figure at **6.72%**. The denominator compounds 192.520 billion actual 2024 miles for 12 years at FHWA’s 20-year baseline rate of 1.3%. Priced miles as a share of physical mileage remain an approximation because contract treatment of empty miles is unknown. [FHWA, *Highway Statistics 2024*, VM-1, combination-truck total](https://www.fhwa.dot.gov/policyinformation/statistics/2024/pdf/vm1.pdf) · [FHWA, *2026 Forecasts of Vehicle Miles Traveled*, Table 1, combination trucks and baseline 2024–2044](https://highways.dot.gov/media/287391)

### Revenue and earnings

DaaS revenue equals average active trucks × paid miles per truck × $0.85. Direct DaaS cost per paid mile is $0.350, $0.340, $0.337, $0.337, $0.353 and $0.360 in P5–P10. TaaS follows Stage 03, as do the R&D, SG&A and SBC expense paths. SBC is included in expenses. The smaller fleet absorbs less of the development and service expense base, bringing P10 operating margin from 28.82% to **25.26%**. P5 and P10 consolidated revenue of **$4.468 billion and $12.934 billion** are 0.72% and 7.61% below Weigh’s $4.5 billion and $14 billion anchors. P10 growth is 3.09%. [Stage 02 Weigh, Factory Standard sizing](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/02-weigh.md) · [Reinforce calculation script](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/04-reinforce-assumption-ranges.ps1)

| Period | Avg. DaaS trucks | Paid miles per truck | TaaS revenue | DaaS revenue | Total revenue | Growth | Cost of revenue | Gross profit | R&D | SG&A | EBIT | EBIT margin | Cash tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 22,666.67 | 220,000 | 228.98 | 4,238.67 | 4,467.64 | 60.76% | 2,077.78 | 2,389.86 | 1,106 | 360 | 923.86 | 20.68% | 40.86 | 883.00 |
| 6 | 36,333.33 | 225,000 | 211.90 | 6,948.75 | 7,160.65 | 60.28% | 3,130.31 | 4,030.34 | 1,474 | 550 | 2,006.34 | 28.02% | 85.51 | 1,920.83 |
| 7 | 51,000.00 | 230,000 | 192.72 | 9,970.50 | 10,163.22 | 41.93% | 4,309.49 | 5,853.73 | 1,860 | 760 | 3,233.73 | 31.82% | 236.72 | 2,997.01 |
| 8 | 58,666.67 | 233,000 | 170.94 | 11,618.93 | 11,789.87 | 16.01% | 4,955.55 | 6,834.33 | 2,126 | 930 | 3,778.33 | 32.05% | 934.64 | 2,843.69 |
| 9 | 62,333.33 | 234,000 | 148.50 | 12,398.10 | 12,546.60 | 6.42% | 5,485.02 | 7,061.58 | 2,410 | 1,130 | 3,521.58 | 28.07% | 872.78 | 2,648.80 |
| 10 | 64,000.00 | 235,000 | 150.48 | 12,784.00 | 12,934.48 | 3.09% | 5,643.54 | 7,290.94 | 2,674 | 1,350 | 3,266.94 | 25.26% | 784.07 | 2,482.87 |

### Owner cash flow and operating balance sheet

Physical capex and D&A follow Stage 03. The same 5% mature operating working-capital ratio produces a smaller dollar balance on lower sales. Other investment in P9–P10 is the residual deployment investment implied by the model’s return on new capital, after tangible reinvestment and working capital. The lower operating profit reduces that allowance. The modeled federal tax pools are used up by the end of P7. Net borrowing is zero. [Stage 03 Model, physical capex, tax and reinvestment assumptions](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/03-model.md) · [Reinforce calculation script](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/04-reinforce-assumption-ranges.ps1)

| Period | D&A | Physical capex | Ending operating WC | WC investment | Other investment | Total net investment | Owner cash flow | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 200.00 | 240.00 | 220.72 | 93.98 | 0.00 | 133.98 | 749.02 | 471.91 |
| 6 | 240.00 | 235.00 | 346.03 | 125.31 | 0.00 | 120.31 | 1,800.52 | 1,034.27 |
| 7 | 266.00 | 238.00 | 508.16 | 162.13 | 0.00 | 134.13 | 2,862.88 | 1,499.38 |
| 8 | 281.00 | 240.00 | 589.49 | 81.33 | 0.00 | 40.33 | 2,803.36 | 1,338.62 |
| 9 | 290.00 | 240.00 | 627.33 | 37.84 | 303.84 | 291.68 | 2,357.13 | 1,026.21 |
| 10 | 185.00 | 240.00 | 646.72 | 19.39 | 546.88 | 621.28 | 1,861.60 | 738.94 |

| Period | Filed NOL remaining, modeled usable | Forecast NOL remaining | Federal credits remaining |
|---:|---:|---:|---:|
| 5 | 1,275.43 | 2,827.78 | 126.75 |
| 6 | 0.00 | 2,414.15 | 60.24 |
| 7–10 | 0.00 | 0.00 | 0.00 |

| Period | Net plant | Acquired technology | Current operating assets | Other operating assets | Current operating liabilities | Total operating assets | Total operating liabilities | Operating equity | Owner transfer to business |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 1,056.79 | 452.00 | 551.12 | 42.00 | 330.40 | 2,282.91 | 418.40 | 1,864.51 | −749.02 |
| 6 | 1,156.79 | 347.00 | 874.28 | 42.00 | 528.25 | 2,601.07 | 616.25 | 1,984.83 | −1,800.52 |
| 7 | 1,244.79 | 231.00 | 1,234.59 | 42.00 | 726.43 | 2,933.38 | 814.43 | 2,118.96 | −2,862.88 |
| 8 | 1,319.79 | 115.00 | 1,429.78 | 42.00 | 840.29 | 3,087.58 | 928.29 | 2,159.29 | −2,803.36 |
| 9 | 1,384.79 | 0.00 | 1,520.59 | 345.84 | 893.26 | 3,432.23 | 981.26 | 2,450.96 | −2,357.13 |
| 10 | 1,439.79 | 0.00 | 1,567.14 | 892.72 | 920.41 | 4,080.65 | 1,008.41 | 3,072.24 | −1,861.60 |

The balance sheets reconcile before rounding. Total assets include $100 million of operating cash and $81 million of lease assets. Total liabilities include $88 million of fixed operating liabilities. Negative owner transfers are distributions.

### Terminal year and valuation

A carries the P10 operating margin into 2037. Its 12.00% incremental return implies reinvestment of **25.00% of terminal NOPAT** at 3.00% growth. Terminal net investment comprises $247.20 million of physical capex, less $190.55 million of D&A, plus $19.40 million of working-capital investment and $563.29 million of other investment. P10 physical capex and D&A are 1.86% and 1.43% of revenue. The higher ratios reflect lower revenue over the same spending and depreciation base. [Stage 03 Model, return on new capital and reinvestment](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/03-model.md) · [Reinforce calculation script](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/04-reinforce-assumption-ranges.ps1)

| A valuation line | Stage 03 | Revised |
|---|---:|---:|
| Terminal revenue | 14,968.45 | 13,322.51 |
| Terminal EBIT | 4,313.78 | 3,364.95 |
| Terminal NOPAT and net income to common | 3,278.48 | 2,557.36 |
| Terminal net investment | 819.62 | 639.34 |
| Terminal owner cash flow | 2,458.86 | 1,918.02 |
| Terminal value | 36,809.24 | 28,712.88 |
| Present value of terminal value | 14,611.08 | 11,397.31 |
| Present value of P1–P10 owner cash flow | 4,085.04 | 3,061.92 |
| Excess assets | 750.02 | 750.02 |
| Common equity value | 19,446.14 | 15,209.25 |
| Unfloored and floored value per share | $8.81333 | $6.89310 |

## Evidence

Endpoint values are USD per share for the probability-weighted set of outcomes, shown in low-input then high-input order. The ranges are judgments anchored to the evidence available before the new research.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after or kept and why |
|---|---|---|---|---|---|---|
| N1 | A · P10 average active DaaS trucks | 72,000. Range 45,000–95,000, anchored to factory ramp plans and the national adoption cases in Weigh. | $0.46510 / $2.86680 | Raise on binding deliveries and repeat platform orders. Lower on shared factory platforms, scarce allocations or persistent supply limits. | Waabi is hauling on the same factory platform with an observer. Aurora has lineside installation and live customer lanes. [Volvo Group, October Warp operations](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html) · [Volvo Autonomous Solutions, July Oklahoma launch](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/insights/articles/2026/jul/autonomous-freight-expands-to-oklahoma-with-deliveries-directly-to-customers.html) | **64,000.** Actual competing factory fitment supports a lower conditional share. The size of the reduction is a judgment. |
| N2 | A · DaaS fee | $0.85/mile. Range $0.65–$0.95, bounded by the modeled competitive fee and conventional labor costs available to share with carriers. | $0.17719 / $2.55010 | Raise on realized highway fees, minimums and verified customer savings. Lower on competitive bids, tiers, credits or weak customer savings. | Tractor-level fees and service credits are enforceable. Net prices are redacted. [Kodiak–Atlas agreement, §16 and service-level agreement §8](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm) | **$0.85 kept.** Realized highway fee remains unsettled. |
| N3 | A · P10 direct DaaS cost before D&A | $0.36/mile. Range $0.30–$0.46, informed by Aurora’s gross-margin illustration and support-cost uncertainty. | $2.19069 / $1.04894 | Raise on higher priced hardware, liability or remote support. Lower on binding low hardware charges and observed service costs. | Responsibilities can move to partners. Early infrastructure and staffing costs have risen. [Kodiak–Atlas agreement, maintenance and insurance](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm) · [Kodiak Q3 10-Q, Truck and Freight Operations](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) | **$0.36 kept.** Comparable supplier-borne costs per paid highway mile remain unsettled. |
| N4 | A · P10 paid miles per active truck | 235,000/year. Range 175,000–250,000, spanning the modeled launch level and Aurora’s mature illustration. | $0.86793 / $1.98614 | Raise on recurring billed cohort miles or contracted minimums. Lower on unpaid repositioning, yard constraints or sustained route interruptions. | Industrial uptime supports availability. Carrier empty-mile figures and manual yards leave the billing conversion open. [Kodiak uptime release, deployment results](https://kodiak.ai/news/kodiak-driver-uptime-record) · [Werner 10-K, One-Way Truckload](https://www.sec.gov/Archives/edgar/data/793074/000079307426000071/wern-20251231.htm) | **235,000 kept.** Fleet-wide annual paid highway miles remain unsettled. |
| N5 | A · P10 development expense before allocated tangible D&A | $2,600m. Range $2,075m–$3,300m, from management’s at-scale spending illustration through expanded multi-platform development and validation. | $2.01967 / $1.41936 | Raise on sustained independent staffing and validation budgets. Lower on demonstrated reuse or contracted OEM reimbursement. | Supplier R&D can keep growing. Defined OEM-funded engineering also exists. [Mobileye 10-K, R&D](https://www.sec.gov/Archives/edgar/data/1910139/000110465926014300/mbly-20251227x10k.htm) · [TRATON–PlusAI agreement, Articles I, III, IV and VI](https://www.sec.gov/Archives/edgar/data/2086744/000119312526418671/ck0002033991-ex10_22.htm) | **$2,600m kept.** Aurora’s mature platform costs and reimbursements remain unsettled. |

## Sensitivities

The pre-fade case holds P8 recurring operating ratios through P9 and P10, with the finite acquired-technology amortization run-off carried through as in Stage 03. Values are floored USD per share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $8.56023 | $5.67044 | $6.89310 | $8.65112 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Factory Standard | 20% | $6.89310 |
| B | Competitive Licensing | 35% | $0.00000, unfloored −$0.65266 |
| C | Regional Carrier | 20% | $0.00000, unfloored −$0.21957 |
| D | Financial Distress | 25% | $0.00000, unfloored −$0.00867 |
| **Total** | **Probability-weighted value** | **100%** | **$1.37862** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| N1 | A | 20% → 20% | $8.81333 → $6.89310 |