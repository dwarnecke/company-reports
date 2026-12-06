# 04 Reinforce — Quantinuum Inc. (Nasdaq: QNT)

The revised probability-weighted value is **$1.820 per diluted Class A equivalent**, down from **$2.528** in the model stage. The change comes from reducing Protected Platform’s period-10 access realization from **$3.85 million to $3.25 million per procurement equivalent**. Holding direct fulfillment cost per equivalent at the modeled level also reduces its period-10 access gross margin from **68.00% to 62.09%**. The outcome’s value falls from **$6.211 to $1.485 per share**. All five outcome probabilities remain as set by weigh.

The valuation date is December 1, 2026. The rerun uses the model’s 9.55% discount rate, 269.3435 million diluted Class A equivalents, $1,751.877 million of excess cash and 5.5702% financing debt share of invested capital. Financial amounts are in USD millions except where stated. All external sources below were retrieved December 1, 2026. Forecast inputs and ranges are judgments. Published figures are identified as such, and schedule and valuation figures are calculated.

## Selection and research

I ran 105 one-at-a-time endpoint tests on the original model, counting shared inputs once and flooring each outcome’s equity before weighting. The ranges reflect the evidence available at the start of the stage, from observed contracts and current spending to the scale each outcome requires. They represent individually plausible inputs conditional on the outcome. The range endpoints are not joint forecasts. For most operating drivers, the screen phases the endpoint change in from P2. The R and P spending resets use separate annual paths to test their timing. The five largest effects were all in Protected Platform. The next three were its software price, its system deliveries and Research Supplier’s R&D reset, with weighted per-share spans of **$0.934, $0.869 and $0.798**, respectively.

The screen reproduces the original weighted value of $2.528452. The rerun uses decimal arithmetic, reproduces the $64 present-value control for $100 discounted twice at 25%, and checks that the operating balance sheet balances each year. The research tests were recorded in the workspace before opening new sources. The script prints the endpoints in `Screen` mode, all schedules in `Final` mode and valuations and sensitivities in `Summary` mode. [Screen and rerun script](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T062259Z-e123/workings/04-reinforce-sensitivity.ps1), [Pre-search evidence tests](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T062259Z-e123/workings/04-reinforce-prior-evidence.md)

### N1 — Paid access volume

**Keep 380 P10 procurement equivalents, with the scale unsettled.** IBM reports more than 325 Quantum Network members, including more than 70 industry clients and more than 65 commercial partners and startups. Qualifying Flex, Premium and On-Prem contracts confer membership. The network also admits startups and includes research institutions and hubs. D-Wave reported over 125 customers in the first nine months of 2026, across a business that includes hardware and professional services. It disclosed $5.784 million of nine-month quantum computing as a service revenue. These figures establish that quantum providers can reach customers in the hundreds. They leave recurring access contract counts and spend per buyer unverified. [IBM, IBM Quantum Network, “Meet the world’s largest network of quantum innovators” and “Join the IBM Quantum Network”](https://www.ibm.com/quantum/ibm-quantum-network), [D-Wave, Q3 2026 presentation, slides 14 and 40](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000180/d-wavequantum3q26earning.htm), [D-Wave, Q3 2026 Form 10-Q, Note 4, “Disaggregation of revenue”](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000186/qbts-20260930.htm)

At the customer level, RIKEN and SoftBank selected 20 proposals in their third test-user round. Participants receive both Quantinuum Reimei and IBM System Two accounts through the program. IBM also says it will contribute up to $50 million equivalent in access over five years to the U.S. Genesis Mission. Oracle’s preview offers eligible participants no-cost access. These programs show how platform reach can grow while purchasing remains concentrated or shared across vendors. Helios launched with four named customers, and its cloud and on-premises formats offer distinct ways to reach more. The evidence still leaves open how many independent production workloads would commit recurring capacity in 2036 if Quantinuum maintains its lead. A procurement equivalent can cover several teams inside a buyer or a portion of a larger commitment. [RIKEN Center for Computational Science, October 9 test-user announcement, selection and account terms](https://www.r-ccs.riken.jp/en/outreach/topics/20261009-1/index.html), [IBM Research, Genesis Mission announcement, five-year access contribution](https://research.ibm.com/blog/ibm-us-genesis-mission-quantum-ai), [Oracle, “Explore quantum computing with Oracle and register for a free preview,” eligibility and access terms](https://blogs.oracle.com/cloud-infrastructure/explore-quantum-computing-oracle-free-preview), [Quantinuum, Helios commercial launch, opening paragraphs](https://www.quantinuum.com/press-releases/quantinuum-announces-commercial-launch-of-new-helios-quantum-computer-that-offers-unprecedented-accuracy-to-enable-generative-quantum-ai-genqai)

### N2 — Access realization

**Reduce P10 realization to $3.25 million per equivalent.** AWS posts **$7,000 per reserved hour** for IonQ Forte and **$4,800** for AQT IBEX-Q1, two trapped-ion systems. Dedicated reservations are sold in one-hour increments and can be cancelled without charge up to 48 hours in advance. IBM starts its annual Premium plan at **5,200 minutes at $48 per minute**, or **$249,600** at the posted minimum. Its Flex plan starts at **400 minutes at $72**, or **$28,800**. Dedicated on-premises pricing is quoted separately. The posted prices support a substantial premium for reserved hardware, alongside a wide range of smaller commitments. Quantinuum’s H2 premium tariff, already in the model evidence, is **$175,000 per month** or **$2.10 million annualized**. The platforms meter different services and have different hardware performance. Their tariffs establish a price bracket, with negotiated realization and net channel economics still undisclosed. [AWS, Amazon Braket Pricing, “Braket Direct Program” and “Reservation Mode”](https://aws.amazon.com/braket/pricing/), [IBM, Quantum Products & Services, “Flex Plan” and “Premium Plan”](https://www.ibm.com/quantum/products), [Microsoft, Azure Quantum pricing, Quantinuum H2 subscriptions](https://learn.microsoft.com/en-us/azure/quantum/pricing#quantinuum)

For the new estimate, I express the original $3.85 million as **550 illustrative reserved hours at the upper AWS tariff**. At the **$5,900 hourly midpoint** of the two trapped-ion tariffs, the same normalization gives **$3.245 million**, rounded to **$3.25 million**. The 550 hours are a valuation normalization. Public records establish neither a Quantinuum contract of that size nor a conversion between billed hours and Quantinuum credits. The revised figure still assumes recurring production work and premium availability. The new tariff comparison makes the upper posted rate a weaker basis for the blended realization across 380 equivalents. The price adjustment begins in P4 and reaches its full amount in P9, a judgment that keeps the early contract assumptions anchored to the original model.

### N3 — Access gross margin

**Keep the direct cost path. The margin falls mechanically with N2.** The technical case for utilization gains has substance. Quantinuum’s Helios engineering paper describes parallel operation, shared optical control resources and barium transitions that allow use of more mature optics. Its 10-Q identifies system depreciation, reliability and support staff, facilities and third-party service costs. Those costs remain relevant when the same capacity earns a lower rate. D-Wave’s Q3 consolidated gross margin was **52.87%**, calculated from $2.386 million of gross profit and $4.513 million of revenue. Its filing attributes most of the year-over-year cost increase to staff for paid research projects. CoreWeave’s FY2025 reported revenue and cost of revenue imply a **71.68%** line-item gross margin, while its server depreciation and some infrastructure staffing appear in a separate technology and infrastructure expense. Both comparables have different cost and revenue mixes. Neither establishes a mature Quantinuum service margin. [Quantinuum researchers, *Helios: A 98-qubit trapped-ion quantum computer*, §§ I and II.1–II.2](https://arxiv.org/html/2511.05465v1), [Quantinuum, Q3 2026 Form 10-Q, Item 2, “Cost of revenue,” pp. 36–37](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), [D-Wave, Q3 2026 Form 10-Q, condensed statement of operations and Item 2, “Cost of Revenue”](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000186/qbts-20260930.htm), [CoreWeave, FY2025 Form 10-K, Item 7 expense definitions and FY2025 results](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm)

The original P10 assumptions imply **$1.232 million of direct cost per access equivalent**, from $3.85 million × 32%. Retaining 68% at the new price would imply a separate **$72.96 million** reduction in aggregate P10 direct costs. Public evidence does not quantify a discount-linked drop in fulfillment cost at the same workload. I held the per-equivalent cost constant in each affected year as a modeling judgment. This yields **62.09%** at $3.25 million. Quantinuum’s channel fees, paid utilization and cost per workload remain missing. They would determine how much of a price change flows through to gross profit.

### N4 — R&D spending

**Keep $520 million annually in P10, with the sustainable budget unsettled.** The Helios team describes major changes from H2 to the ion species, optical system and real-time classical controller. It also describes the continued use of the same broad quantum charge-coupled device architecture, resource sharing and a new junction that adds connections without increasing electrical control or fabrication complexity relative to H2. This supports continued engineering work and a path to reuse. IonQ’s FY2025 R&D grew from **$136.827 million to $305.705 million**, including a **$111.1 million** increase in SBC tied in part to acquisition replacement awards. D-Wave’s nine-month 2026 R&D increased to **$85.575 million from $37.057 million**, with added personnel, D&A and SBC. These filings show how team scope and concurrent development can increase expense. They provide limited evidence about the steady budget needed for Quantinuum’s single protected stack. The model still assumes that reuse supports a reduction from the buildout peak, followed by renewed spending on replacement generations. [Quantinuum researchers, *Helios*, §§ I and II.1–II.4](https://arxiv.org/html/2511.05465v1), [IonQ, FY2025 Form 10-K, Item 7, “Research and development”](https://www.sec.gov/Archives/edgar/data/1824920/000119312526071562/ionq-20251231.htm), [D-Wave, Q3 2026 Form 10-Q, Item 2, nine-month “Research and Development”](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000186/qbts-20260930.htm)

### N5 — Separately paid software volume

**Keep 240 P10 software equivalents, with paid adoption unsettled.** Quantinuum’s Nexus terms explicitly contemplate a separate InQuanto subscription. Its original InQuanto release offered a standalone commercial platform and an option to include hardware access. Keyfactor describes Quantum Origin as a distinct software module. These sources support a route to separate monetization. They do not disclose the number or renewal rate of paying software buyers. On the other side, Q-CTRL provides some Fire Opal features as part of IBM pay-as-you-go access, offers free trials to plan customers, and also operates a separate cloud service. These arrangements show how real software usage can be paid through an access contract, through a separate subscription, or supplied during a trial. The model counts only separate commercial value in the software line. Current evidence cannot determine the share of P10 workloads that will generate it. [Quantinuum, Nexus Terms and Conditions, §7 “Independent Components Licenses”](https://nexus.quantinuum.com/auth/terms_and_conditions/current/), [Quantinuum, InQuanto launch, commercial availability and license scope](https://www.quantinuum.com/press-releases/quantinuum-introduces-inquanto-to-explore-industrially-relevant-chemistry-problems-on-todays-quantum-computers), [Keyfactor, Quantinuum technology partner, Quantum Origin description](https://www.keyfactor.com/partners/quantinuum/), [Q-CTRL, Fire Opal on Qiskit Functions, “Where to find Fire Opal” and FAQ](https://q-ctrl.com/fire-opal/qiskit-functions)

The new sources weaken the inference from platform activity to monetized demand. They leave Protected Platform’s causal path possible. The valuation continues to assume that path occurs in U, including persistent engineering and workflow-switching advantages. Its odds remain 15%.

## Revised Protected Platform schedules

P1 through P3 precede the price adjustment. Their results carry forward from the original model. Each row below is calculated for the revised P4–P10. Access, systems and software are revenue streams within Quantinuum’s one reportable segment. Gross profit includes direct costs. SBC remains in expenses.

| P | Access equivalents | Price per equivalent, before → after | Direct cost per equivalent | Access gross margin, before → after | Access / systems / software revenue | Total revenue | Gross profit | EBIT | EBIT margin | Interest / cash tax | NI to common |
|---:|---:|---|---:|---|---|---:|---:|---:|---:|---|---:|
| 4 | 130 | 2.20 → 2.14 | 0.902 | 59.00% → 57.85% | 278.2 / 120.0 / 40.8 | 439.0 | 241.6 | −678.4 | −154.5% | 7.4 / 0.4 | −686.2 |
| 5 | 167 | 2.55 → 2.40 | 0.918 | 64.00% → 61.75% | 400.8 / 189.0 / 70.0 | 659.8 | 388.1 | −561.9 | −85.2% | 8.4 / 0.4 | −570.7 |
| 6 | 215 | 2.90 → 2.63 | 0.928 | 68.00% → 64.71% | 565.5 / 290.0 / 120.8 | 976.2 | 602.5 | −342.5 | −35.1% | 9.4 / 0.4 | −352.3 |
| 7 | 263 | 3.30 → 2.88 | 0.957 | 71.00% → 66.77% | 757.4 / 403.0 / 182.0 | 1,342.4 | 857.9 | −47.1 | −3.5% | 10.4 / 0.4 | −57.8 |
| 8 | 310 | 3.65 → 3.11 | 1.022 | 72.00% → 67.14% | 964.1 / 512.0 / 268.3 | 1,744.4 | 1,134.0 | 247.0 | 14.2% | 11.5 / 16.1 | 219.4 |
| 9 | 367 | 3.80 → 3.20 | 1.140 | 70.00% → 64.38% | 1,174.4 / 627.0 / 366.4 | 2,167.8 | 1,368.4 | 438.4 | 20.2% | 12.5 / 28.9 | 397.1 |
| 10 | 380 | 3.85 → 3.25 | 1.232 | 68.00% → 62.09% | 1,235.0 / 646.0 / 396.0 | 2,277.0 | 1,392.7 | 419.7 | 18.4% | 13.6 / 27.6 | 378.5 |

P5 revenue is **$659.8 million**, 10.0% above weigh’s $600 million. P10 revenue is **$2.277 billion**, 45.8% below weigh’s $4.2 billion. The price revision accounts for $228 million of the P10 gap. The rest reflects the original model’s lower attainable penetration and revenue per purchasing relationship in the same market. Period-10 growth is **5.04%** against **4.00%** terminal growth. EBIT turns positive in P8, one year later than in the original model. P10 gross profit of $1,392.7 million supports $973 million of R&D, selling and G&A, yielding **18.43%** operating margin versus **25.86%** before the change.

| P | D&A / capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Ending NWC | Ending depreciable assets | Invested capital | Debt / operating equity |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 4 | 112 / 255 | 32.2 | 7.0 | 182.3 | 10.2 | −858.3 | 79.0 | 729.2 | 1,677.9 | 92.9 / 1,585.0 |
| 5 | 150 / 292 | 46.3 | 10.6 | 198.9 | 11.1 | −758.5 | 125.4 | 881.7 | 1,876.8 | 103.9 / 1,772.8 |
| 6 | 184 / 317 | 60.1 | 15.6 | 208.7 | 11.6 | −549.4 | 185.5 | 1,030.4 | 2,085.5 | 115.6 / 1,970.0 |
| 7 | 213 / 342 | 62.9 | 21.5 | 213.4 | 11.9 | −259.3 | 248.4 | 1,180.8 | 2,298.9 | 127.5 / 2,171.4 |
| 8 | 226 / 350 | 48.2 | 27.9 | 200.1 | 11.1 | 30.5 | 296.5 | 1,332.7 | 2,499.0 | 138.6 / 2,360.4 |
| 9 | 231 / 335 | 82.8 | 34.7 | 221.5 | 12.3 | 187.9 | 379.4 | 1,471.4 | 2,720.5 | 150.9 / 2,569.5 |
| 10 | 225 / 306 | 30.5 | 36.4 | 147.9 | 8.2 | 238.8 | 409.9 | 1,588.9 | 2,868.4 | 159.2 / 2,709.2 |

Lower sales reduce the dollars invested in working capital and capitalized tools at the existing ratios. The lower funding requirement for those items offsets part of the operating shortfall. Peak cumulative owner funding nevertheless rises from **$4,508 million to $4,683 million**, before applying excess cash. The outcome retains the model’s assumption that existing holders supply the necessary capital. That funding has not been established as committed.

| Revised U terminal bridge | Amount |
|---|---:|
| P11 revenue / EBIT / NOPAT | 2,368.08 / 436.47 / 330.62 |
| P11 interest / normalized NI | 14.33 / 319.74 |
| Return on new capital `R` / reinvestment share `g/R` | 14.00% / 28.57% |
| P11 D&A / implied capex / WC investment / other reinvestment | 234.00 / 274.18 / 16.39 / 37.89 |
| P11 net investment / borrowing / owner cash flow | 94.46 / 5.26 / 230.53 |
| Terminal value / present value of terminal value | 4,153.767 / 1,668.470 |
| Present value of P1–P10 owner cash flows | −3,207.734 |
| Finite loss asset present value | 187.281 |
| Excess cash | 1,751.877 |
| Unfloored and floored value per share | **$1.485** |

The loss asset rises from $175.834 million as weaker earnings leave more deductions for the post-P10 years. Its recovery depends on deductible losses and taxable profits in the right jurisdictions. Without it, revised U is **$0.789 per share**. The 14% marginal return remains conditional on the moat. The implied $274.18 million of P11 capex is below P10’s $306 million under the prescribed terminal reinvestment formula. Fleet replacement economics still matter to whether that terminal investment is sufficient.

## Endpoint ranges used in the screen

These are the pre-research brackets. Prices and budgets are in USD millions. The full script records the anchors and calculates the weighted value at both ends of every range. The N2 screen varies only price under the original margin convention to rank it against the other assumptions. The final decision uses fixed direct cost per equivalent because it reprices the same modeled workload.

| Shared assumptions | Endpoint ranges |
|---|---|
| Opening cash and financing | Reserve 75–160. Operating cash-use proxy 197–274, capex proxy 59–74 and D&A proxy 26–30, each in nine-month-equivalent units so it can replace the existing extrapolation input. Refinancing interest 7%–12%. |
| FY2026 close | Full-year revenue 31–34. Q4 R&D 97.482–122.5, selling 12.5–19.5, G&A 18.75–27.75, capex 20–35, D&A 8–13.25 and other investment 0–0.8. |
| FY2027 and P1 | FY2027 access 46–65, systems 0–33, software 0–6, R&D 360–490, selling 50–78, G&A 75–111, capex 81–161, D&A 36–53 and other investment 0.6–3.2. P1 access, system and software margins 33%–52%, 15%–42% and 50%–77%. P1 core NWC 7%–24% of sales and ending customer lease receivable 0–11.546. |
| Taxes | U.S. share of profit 60%–88%, U.S. rate 21%–27%, opening U.K. losses 150–218, cash-tax floor 0–0.65 and post-P10 finite loss asset realization 0%–100%. |
| F recovery | Distress in P3–P6, cash 20–90, other proceeds 10–70, financing claims 52–90, and operating claims and costs 28–75. |

| Forward assumptions | R | C | U | P |
|---|---|---|---|---|
| P10 access volume / price | 49–112 / 0.90–2.10 | 155–345 / 1.35–2.85 | 215–540 / 2.10–5.20 | 8–25 / 0.60–1.40 |
| P10 system volume / price | 1–3 / 13–22 | 6–15 / 17–32 | 11–28 / 23–46 | Exit path. Low has no deliveries. High has two deliveries in each of P2 and P3 and one in P4. P2–P3 unit price 12–21. |
| P10 software volume / price | 20–60 / 0.30–0.85 | 85–240 / 0.45–1.10 | 140–355 / 0.85–2.40 | 60–150 / 0.45–1.25 |
| Access / system / software gross margin | 43%–64% / 20%–48% / 58%–82% | 47%–68% / 25%–49% / 62%–85% | 53%–77% / 31%–57% / 69%–89% | 39%–65% / 12%–38% in P2–P3 / 61%–85% |
| P10 R&D / selling / G&A | R&D reset path / 10–23 / 14–30 | 170–350 / 58–125 / 54–114 | 390–690 / 175–340 / 135–270 | R&D reset path / 8–22 / 11–25 |
| P10 capex / D&A | 20–40 / 20–32 | 68–137 / 64–113 | 210–470 / 165–290 | 5–13 / 7–15 |
| Core NWC / other reinvestment as % of revenue | 7.5%–20% / 0.5%–2.5% | 9%–23% / 0.5%–2.4% | 11%–28% / 0.7%–3.7% | 3.5%–15% / 2.2%–7% |
| Terminal growth | 2.4%–3.5% | 2.0%–3.75% | 3.0%–4.75% | 2.0%–3.5% |
| Marginal return | `r` | `r` | 11.0%–18.5% | `r` |

The R&D reset bounds span P2–P10. R runs from **190, 80, 48, 36, 33, 32, 32, 32, 33** to **330, 220, 135, 89, 68, 58, 55, 55, 56**. P runs from **140, 55, 23, 22, 21, 21, 22, 23, 24** to **260, 130, 64, 44, 37, 34, 34, 35, 37**.

## Evidence

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---|---|---|---|
| N1 | U paid access volume | 380 P10 equivalents. Range 215–540. | $1.597 / $3.872 | Raise with hundreds of recurring paid workloads. Lower with predominantly trial access or split purchasing. | IBM separates industry clients from broader membership. D-Wave has a broad customer base and a smaller service revenue pool. RIKEN gives test users access to both architectures. [IBM, Network membership](https://www.ibm.com/quantum/ibm-quantum-network), [D-Wave, Q3 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000186/qbts-20260930.htm), [RIKEN, test-user accounts](https://www.r-ccs.riken.jp/en/outreach/topics/20261009-1/index.html) | **380 kept, unsettled.** Present customer program counts do not measure 2036 paid capacity. |
| N2 | U access price | $3.85 million P10. Range $2.10–$5.20 million. | $1.597 / $3.596 | Raise with repeat dedicated commitments above the H2 tariff. Lower with graded pricing and lower repeat realizations. | AWS lists trapped-ion reservations at $4,800 and $7,000 per hour. IBM publishes annual entry plans and quotes dedicated systems. [AWS, Reservation Mode](https://aws.amazon.com/braket/pricing/), [IBM, Quantum access plans](https://www.ibm.com/quantum/products) | **$3.25 million.** At illustrative unchanged workload, a blended tariff is better supported than the top posted tariff. |
| N3 | U access gross margin | 68.00% P10. Range 53%–77%. | $1.844 / $2.933 | Raise with documented paid utilization and lower cost per workload. Lower with persistent depreciation, support and delivery costs. | Quantinuum discloses the cost drivers. D-Wave’s actual results show the labor burden, while CoreWeave places server depreciation in a separate expense line. [Quantinuum, Q3 Form 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), [D-Wave, Q3 Form 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000186/qbts-20260930.htm), [CoreWeave, FY2025 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) | **$1.232 million P10 unit cost kept, unsettled.** N2 implies a **62.09%** margin at that cost. |
| N4 | U R&D | $520 million P10. Range $390–$690 million. | $2.995 / $1.908 | Raise with parallel development and repeated redesign. Lower with documented reuse or lower continuing development costs. | Helios shows both substantial redesign and architectural reuse. IonQ’s reports show expense growth with scope, headcount and acquisition awards. [Quantinuum researchers, *Helios*, §§ I–II](https://arxiv.org/html/2511.05465v1), [IonQ, FY2025 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1824920/000119312526071562/ionq-20251231.htm) | **$520 million kept, unsettled.** Neither mechanism establishes the sustainable net R&D budget. |
| N5 | U separately paid software volume | 240 P10 equivalents. Range 140–355. | $2.084 / $3.033 | Raise with repeat, separately paid workflow licenses. Lower with bundled, free or pilot usage. | Quantinuum terms allow separate subscriptions. Q-CTRL supports standalone, trial and access-bundled delivery. [Quantinuum, Nexus Terms, §7](https://nexus.quantinuum.com/auth/terms_and_conditions/current/), [Q-CTRL, Fire Opal availability and FAQ](https://q-ctrl.com/fire-opal/qiskit-functions) | **240 kept, unsettled.** No disclosed recurring paid volumes establish a better center. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| U | $3.338 | $0.317 | $1.370 | $0.000, from −$0.568 unfloored using P8 ratios |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| R | Research Supplier | 0.45 | $2.822 |
| C | Competitive Utility | 0.20 | $0.000 |
| U | Protected Platform | 0.15 | $1.485 |
| P | Software Pivot | 0.10 | $3.269 |
| F | Financial Failure | 0.10 | $0.000 |
| | **Probability-weighted value** | **1.00** | **$1.820** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| N2 | U | 0.15 → 0.15 | $6.211 → $1.485 per share. Includes the resulting margin change at the retained unit cost. |