# NVIDIA Corporation — Equity Valuation Report

**Security:** NVIDIA Corporation common stock, \$0.001 par value, ticker NVDA, Nasdaq Global Select Market  
**Valuation date:** November 9, 2026  
**Latest quote date:** November 9, 2026  
**Currency:** U.S. dollars

The valuation measures owner cash flow after stock-based-compensation expense over ten annual periods plus a terminal value where going-concern economics apply, discounted at the equity hurdle $r$ in Section 1. Diluted shares remain constant, while operating outcomes hold debt at its 35.1825% share of invested capital; the restructuring path instead values pre-event owner funding and common recovery.

## 1. Valuation Summary

The probability-weighted fair value is **\$250 per share**, calculated from the following complete, mutually exclusive outcomes:

| Outcome | Probability | Value per share | Resolved by |
|---|---:|---:|---|
| Platform compounds | 32.0% | \$484 | Two consecutive platform-test passes beginning at P3; earliest resolution November 9, 2030, subject to higher-priority triggers through November 9, 2036 |
| Contested standard | 41.0% | \$205 | Provisionally observable around P4–P6; final residual assignment on November 9, 2036 |
| Open-stack displacement | 16.0% | \$50 | Two consecutive deployment and economic-damage tests, normally P3–P6; final determination by November 9, 2036 |
| Financed overbuild | 10.5% | \$31 | Both the crystallized-loss and Data Center decline tests at any period end through November 9, 2036 |
| Solvency break | 0.5% | \$0.00 | Bankruptcy, compelled restructuring, liquidation or 90-day uncured default; otherwise rejected November 9, 2036 |

The common discount rate is $r=9.29\%$: the [U.S. Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) 10-year nominal par yield of 4.88% on November 9, 2026 plus [Damodaran’s](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) trailing-12-month adjusted-payout implied U.S. equity risk premium of 4.41% on November 1, 2026, applied to every outcome.

NVDA’s latest completed regular-session close was **\$179 USD on November 9, 2026**, according to [StockAnalysis historical data](https://stockanalysis.com/stocks/nvda/history/). The quote lies inside the modeled \$0–\$484 range, between Open-stack displacement and Contested standard, and below the weighted fair value. It did not influence the outcomes, probabilities or cash-flow assumptions. Differences can reflect the analysis’s 9.29% equity hurdle, ten-year explicit horizon, constant 24.242 billion diluted shares without buyback accretion, leverage tied to invested capital and owner funding of any shortfall.

The valuation is driven by whether NVIDIA converts its accelerator leadership into durable CPU, networking, systems, software and usage-linked economics, or instead remains a highly profitable but increasingly contested merchant standard. The downside paths distinguish competitive displacement from a demand-and-financing break: CUDA can remain technically preferred while excess supported capacity becomes uneconomic. Near-term paths all recognize substantial Rubin-supported deployment, but their longer-run revenue, margins and reinvestment diverge sharply. The main limitation is disclosure. NVIDIA does not report accelerator units, ASPs, product-layer margins, software renewal economics, deployment shares, customer utilization or customer-level links among revenue, investments, extended credit and guarantees. Consequently, volume/price splits and several observable partition variables remain judgments. Terminal value is especially important in the two favorable outcomes and depends on CUDA switching costs, network effects and integrated scale continuing beyond year ten.

## 2. Business Overview

NVIDIA designs accelerated-computing platforms using a fabless manufacturing model. Its offerings combine GPUs, CPUs, DPUs, network adapters and switches, interconnects, complete systems, CUDA, domain-specific libraries, models and software. Revenue remains predominantly product and system sales recognized when control transfers. Support, extended warranties, NVIDIA AI Enterprise, virtual-GPU software, cloud services and license arrangements add recurring or ratable revenue, but NVIDIA does not disclose software ARR, churn, renewal rates or a standalone software margin.

Data Center dominates the company. Its owner-cash economics depend principally on data-center systems and networking volume, price and mix; manufacturing yield and memory or packaging costs; CUDA retention; customer ability to port workloads; advanced-package, HBM and power availability; customer utilization and credit quality; export controls; and working-capital and ecosystem-support requirements.

The industry includes merchant competitors AMD, Intel and Huawei, custom-ASIC suppliers, and hyperscalers developing TPUs, Trainium and other internal accelerators. The European Commission found NVIDIA held 90%–100% of worldwide discrete data-center GPU value during 2021 through the first half of 2024, but no comparable primary source establishes a combined 2026 share across merchant GPUs, custom silicon, complete systems and cloud services.

Customer power is material. Two direct customers represented 22% and 14% of FY2026 revenue, and five customers represented 70% of July 2026 receivables. Certain large investment-grade customers receive payment terms of 90 days to one year, while most orders remain cancellable purchase orders rather than long-duration backlog. NVIDIA also bears growing ecosystem risk through investments, cloud commitments, third-party infrastructure and guarantees.

The supply chain relies heavily on Asian foundries, HBM suppliers and advanced packaging. NVIDIA’s scale secures capacity, but access is not exclusive and qualification cycles leave it exposed to supplier power and product-transition mistakes.

Jensen Huang has led NVIDIA since its 1993 founding. Incentives emphasize revenue, non-GAAP operating income and relative shareholder return rather than owner cash or counterparty risk. NVIDIA has one voting common class, no controlling shareholder, a predominantly independent board and clean FY2026 financial-statement and internal-control opinions. Value-relevant legal exposures include export controls, antitrust investigations, securities litigation with no estimable loss range, tax examinations and the unresolved November 2026 board investigation concerning the reported foreign-intelligence targeting of Huang.

## 3. Competitive Moat

The analysis establishes four structural moats. Broad cloud and OEM availability is not separately classified as distribution control because competing accelerators reach the same channels; its evidentiary value lies in current qualification, installed complements and switching friction.

| Bucket | Moat | Benefit | Barrier | Durability class | End condition |
|---|---|---|---|---|---|
| Switching costs | CUDA code, libraries, tools and trained workforce | Retained demand, reduced price sensitivity and lower cost of selling successive generations | Porting requires code changes, validation, retraining and sometimes parallel stacks | Structural | Multi-backend frameworks, automated porting or rival stacks reduce switching costs to immaterial levels |
| Network effects | CUDA developer and complement ecosystem | More developers, libraries, models and systems increase platform utility | Proprietary compatibility directs developers and complements toward NVIDIA’s installed base | Structural | Open or rival ecosystems achieve comparable complement breadth without NVIDIA-specific dependence |
| Efficient scale | Integrated accelerator, networking and software development | Spreads fixed architecture, compiler, library, systems and support costs across a large base | Entry requires competitive chips plus drivers, compilers, libraries, networking, system qualification and developer support | Structural | Custom and merchant rivals gain sufficient volume and portability to amortize an equivalent full stack |
| Protected IP | Issued patents and trade secrets | Exclusion, licensing leverage and protection of design and software know-how | Issued rights, NDAs, trade-secret controls and licensing arrangements exist today | Structural as a portfolio | Patent expiry, invalidation, non-enforcement, leakage or design-around; current disclosed patent expiries extend to June 2045 |

Durability is challenged by several identifiable erosion channels. Software abstraction attacks CUDA switching costs and developer-network effects. Custom silicon and improving ROCm or TPU stacks attack both network effects and integrated scale, particularly when concentrated customers port their largest repetitive workloads first. Antitrust interoperability remedies could reduce bundling advantages. Export controls transfer ecosystem-building opportunity to non-U.S. rivals. Patent expiry and design-around attack protected IP, while rapid inference specialization can make current know-how less valuable.

Section 7 assigns returns above the 9.29% hurdle only to Platform compounds and Contested standard, where these structural moats remain operative. No excess terminal return is assigned after displacement or financed overbuild.

## 4. Financial Analysis

The trailing baseline is calculated as FY2026 plus H1 FY2027 less H1 FY2026. Amounts are USD billions.

| Line | Latest fiscal year FY2026 | Current YTD H1 FY2027 | Prior-year YTD H1 FY2026 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | \$215.94 | \$177.84 | \$90.81 | \$302.97 |
| Net income attributable to common | 120.07 | 118.01 | 45.20 | 192.88 |
| Depreciation and amortization | 2.84 | 2.12 | 1.28 | 3.69 |
| Capex purchases | 6.04 | 4.43 | 3.12 | 7.35 |
| Working-capital investment | 15.95 | 27.16 | 2.37 | 40.75 |

Earnings quality requires substantial adjustment. Reported TTM net income includes \$30.55 billion of pretax equity-security gains. Those gains are excluded from forecast operating income because the underlying financial assets are separately valued. The item-specific tax is unavailable; applying management’s 16%–18% tax guidance produces a debt-neutral normalized owner-cash anchor of approximately \$106.74–\$107.35 billion, or 35.23%–35.43% of revenue.

Working-capital investment rose to 13.45% of TTM revenue as receivables, inventory and extended payment terms expanded. Accounts receivable reached \$63.06 billion and inventory \$31.58 billion in July 2026. This is economically important because growth is not converting to cash at reported net-income margins.

TTM capex purchases were \$7.35 billion, with another \$0.12 billion of financed-property and intangible principal payments included in the owner-cash bridge. NVIDIA’s fabless model keeps reported capex low, but this understates total system capital: manufacturing assets sit with suppliers, R&D is expensed and substantial cloud, lease and supply commitments remain outside recognized operating assets.

SBC remains an operating expense and is never added back. FY2026 SBC equaled 2.96% of revenue; constant diluted shares preclude forecast buyback accretion.

Debt comprised \$33.50 billion principal and \$33.37 billion carrying value at July 26, 2026, with \$1.00 billion due within one year and \$25.00 billion of undrawn commercial-paper capacity. Operating leverage is set at:

$$
L=\frac{\$33.366\text{bn}}{\$94.837\text{bn}}=35.1825\%.
$$

The operating outcomes use this lender-supported share of net investment. Separately valued excess assets total \$133.78 billion, but their valuation-date balance is limited by the unpublished post-July cash allocation discussed in R5.

## 5. Outcomes

### Partition rule

Every future is assigned once under this ordered rule:

1. **Solvency break** overrides every operating outcome upon bankruptcy, liquidation, compelled restructuring or an uncured payment or cross-default lasting at least 90 days.
2. **Financed overbuild** applies, absent solvency failure, when cumulative credit losses, guarantee payments, ecosystem impairments or unavoidable unused-capacity charges reach at least \$15.15 billion and Data Center TTM revenue falls at least 20% from its prior peak for utilization, monetization or financing reasons.
3. **Open-stack displacement** applies, absent the first two triggers, after two consecutive period ends in which at least three of AWS, Microsoft, Alphabet, Meta, OpenAI and Anthropic make non-NVIDIA accelerators a majority of new capacity, while Compute & Networking revenue falls at least 10% from peak or its segment margin falls below 50% because of substitution.
4. **Platform compounds** applies, absent adverse triggers, after two consecutive period ends beginning at P3 with material NVIDIA deployment at four of the six demand complexes, non-GPU platform-layer revenue of at least \$30.30 billion or 10% of Data Center revenue, and a debt-neutral owner-cash margin of at least 35%.
5. **Contested standard** receives every residual future. If evidence is insufficient to establish a higher-priority test, that test is not met.

Macroeconomic, regulatory, export-control, cyber, geopolitical, supplier and leadership shocks are assigned by realized mechanism: default to Solvency break; capacity or counterparty losses to Financed overbuild; sustained substitution to Open-stack displacement; successful broader monetization to Platform compounds; otherwise to Contested standard.

### Platform compounds — 32.0%

Rubin and successor systems remain broadly deployed while NVIDIA captures a larger share of each installation through CPUs, networking, racks, software, inference products and usage-linked revenue. The path is supported by current Rubin production, strong Compute & Networking economics, hyperscaler deployments, AWS’s announced million-plus GPU expansion and NVLink Fusion’s potential to preserve networking and systems revenue around third-party processors. The strongest contrary evidence is that NVIDIA does not separately disclose the economics of these platform layers, while customers have operating custom silicon and the scale to build competing stacks. Memory cost, customer concentration and supplier dependence also constrain returns. Financing follows the common leverage rule rather than assuming the path is wholly self-funded.

### Contested standard — 41.0%

NVIDIA remains the leading merchant platform and CUDA retains meaningful switching costs, but large customers increasingly allocate workloads among NVIDIA, internal ASICs, TPUs, Trainium and AMD. This is a coexistence mechanism, not a midpoint case. Current evidence already shows customers deploying Rubin while developing or procuring alternatives, and nearly half of latest Data Center revenue came from AI clouds, industrial and enterprise buyers that generally lack hyperscaler-scale internal chip programs. Contrary evidence runs in both directions: custom stacks could take high-volume workloads faster than modeled, while CUDA friction and broad qualification could keep NVIDIA’s share and pricing stronger. The outcome receives every future that does not meet a higher-priority observable test and uses the common leverage convention.

### Open-stack displacement — 16.0%

Custom and alternative stacks capture sustained majority deployment share at several major demand complexes. Portability and customer engineering scale erode CUDA’s economic lock-in, reducing accelerator pricing, fixed-cost absorption and Compute & Networking margins. Evidence includes working OpenAI custom inference silicon, Anthropic’s multi-gigawatt TPU and AMD commitments, reported TPU contribution at Alphabet and NVIDIA’s own warning that customers can replace its products. Contrary evidence is substantial: OpenAI and Anthropic continue using NVIDIA, Rubin remains widely deployed, and alternative stacks face integration, software and supply constraints. The path initially benefits from current commitments before contracting and stabilizing. Debt follows invested capital, including later repayments as working capital unwinds.

### Financed overbuild — 10.5%

NVIDIA remains technically preferred, but profitable token demand, customer balance sheets or power deployment fail to absorb installed capacity. Utilization and rental pricing weaken, crystallizing receivable, investment, supply, cloud and guarantee exposure. The mechanism is supported by \$366 billion of scheduled commitments, \$36 billion of AI-cloud commitments, extended credit, ecosystem investments and maximum guarantees of \$108.50 billion. Contrary evidence includes rapid current cloud revenue growth, large customer backlogs, phased guarantees and contractual provisions allowing third-party capacity use to reduce NVIDIA commitments. Liquidity and lender-supported borrowing initially finance the stress, followed by repayment as invested capital contracts. Technical moats support a recovery margin but cannot make excess capacity economically productive.

### Solvency break — 0.5%

An extreme combination of guarantees, supply obligations, litigation, geopolitical disruption, leadership or IP compromise and funding loss causes a payment default, compelled restructuring, bankruptcy or liquidation. Present evidence does not show financial distress: current operating cash generation is strong, cash and marketable debt securities exceed near-term debt, and only \$1.00 billion of principal is due within one year. The outcome exists to keep default separate from operating impairment over a ten-year horizon. It departs from the going-concern convention: owners fund a modeled \$20.00 billion shortfall in P2, incremental lenders stop funding, common recovery is zero and the common-equity floor binds.

### Decisive questions

| Question | How it was settled, and in which outcome |
|---|---|
| How much demand is independent of NVIDIA investment, credit and committed capacity? | A material utilization and financing failure plus crystallized support losses assigns the future to Financed overbuild; otherwise it remains in the relevant operating outcome |
| Can CUDA switching costs survive custom silicon and portable software? | Sustained majority alternative deployment plus economic damage assigns Open-stack displacement; persistent coexistence assigns Contested standard; broader monetization can assign Platform compounds |
| Can \$279 billion of supply commitments become excess obligations? | Material losses combined with a 20% Data Center decline activate Financed overbuild |
| What is normalized earnings after separately valued investment gains? | All operating outcomes exclude financial-asset income; the exact item-specific tax remains unresolved |
| How will export controls and antitrust remedies reshape the ecosystem? | Assigned by realized effect: manageable restrictions to Contested standard, substitution to Open-stack displacement, stranded capacity to Financed overbuild, and default to Solvency break |
| What are the board investigation’s succession or IP implications? | No separate outcome; assigned by the resulting operating or solvency mechanism |
| What does a unit of hardware or software earn after full-stack costs? | Not settled by disclosure; represented through outcome-specific margins and reinvestment assumptions |

## 6. Risks and Findings

Principal risks and contrary evidence are:

- Customer-designed accelerators and portable software can erode CUDA economics before the installed code base disappears.
- \$279 billion of supply commitments magnifies product-transition, export-control and demand-estimation errors.
- Receivable concentration, extended terms, ecosystem investments and guarantees expose NVIDIA to customer economics that reported product revenue alone does not show.
- HBM, foundry and advanced-packaging concentration create supplier power and execution risk.
- The two favorable outcomes depend heavily on terminal excess returns despite missing product-level capital and unit-economics disclosure.
- Export controls, antitrust remedies, securities litigation, tax examinations and the unresolved leadership investigation can affect several mechanisms.
- Q3 FY2027 financial assets were unpublished at the valuation date, limiting the excess-asset estimate.

The review added no further ledger rows. The complete findings from the review and external comparison are:

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Platform compounds was initially resolved after P2–P3 passes, although qualifying periods could begin no earlier than P3; earliest resolution is P4 | Confirmed | Yes | Included: Platform compounds \$0.00; weighted \$0.00 |
| R2 | Calculation error | Financed overbuild retained \$108.50bn of losses in operating assets after the support cash had already been invested; P10 other assets were corrected to \$15.01bn and operating equity to \$6.04bn | Confirmed | Yes | Included: Financed overbuild \$0.00; weighted \$0.00 because the write-off is noncash |
| R3 | Assumption | Cloud and OEM availability is not exclusive distribution control because Azure offers AMD, AWS offers Trainium/Inferentia and Google offers TPUs | Confirmed | Yes | Included: affected operating outcomes \$0.00; weighted \$0.00 |
| R4 | Assumption | Earlier self-funding descriptions and owner-cash bands did not match the completed financing schedules; the filed evidence supports the common 35.1825% leverage convention | Confirmed | Yes | Included: all operating outcomes \$0.00; weighted \$0.00 |
| R5 | Assumption | The valuation-date excess-asset balance cannot be established because post-July cash generation, repurchases, investments and other allocations were unpublished | Unresolved | No | Amount and sign unknown; each additional \$1bn would add about \$0.04 to each operating outcome and \$0.04 weighted |
| R6 | Assumption | Deployment counts, non-GPU platform share and Compute & Networking margin premiums are judgment arrays rather than company-disclosed forecast variables | Unresolved | No | Per-path \$0.00; weighted effect cannot be computed without future disclosure and probability reassignment |
| R7 | Calculation error | A displayed calculation transcribed the Open-stack displacement and Financed overbuild values incorrectly below the cent | Confirmed | No | Open-stack displacement −<\$0.01; Financed overbuild +<\$0.01; weighted −<\$0.01; no reported change |
| C1 | Outside discrepancy | Aggregator consensus rebases to P1/P2 revenue of \$614.80bn/\$885.60bn versus Contested standard’s \$529.47bn/\$655.49bn; management’s outlook partly supports the scale but not the complete path | Partly confirmed | No | Cannot compute without P3–P10, reinvestment, financing and terminal assumptions |
| C2 | Outside discrepancy | Street-basis earnings differ from owner cash; estimated basis differences were \$3.26bn in P1 and \$3.84bn in P2 | Partly confirmed | No | Every outcome and weighted value \$0.00; diagnostic comparison only |
| C3 | Outside discrepancy | Morningstar’s \$310 fair value assumes a wide moat, more than 70% gross margins and about 68% accelerator share in 2030, but its full cash-flow schedule and NVIDIA-specific WACC were unavailable | Unresolved | No | Cannot compute from the published operating summary |
| C4 | Outside discrepancy | Morningstar fades marginal ROIC to WACC; imposing that convention is a method diagnostic, not primary company evidence | Rejected as correction | No | Platform compounds −\$58; Contested standard −\$16; Open-stack displacement +\$0.16; Financed overbuild +\$0.04; Solvency break \$0.00; weighted −\$25 estimate |
| C5 | Outside discrepancy | The outside-topic register omitted the pending Hugging Face acquisition for \$11.90bn plus up to \$1.00bn retention awards; the platform must remain open to competing silicon and no operating economics were disclosed | Confirmed | Yes | Included: Platform compounds, Contested standard, Open-stack displacement and weighted value \$0.00 |

### Rate and borrowing sensitivities

| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing |
|---|---:|---:|---:|
| Platform compounds | \$584 | \$411 | \$478 |
| Contested standard | 240 | 179 | 203 |
| Open-stack displacement | 54 | 47 | 50 |
| Financed overbuild | 34 | 29 | 31 |
| Solvency break | \$0.00 | \$0.00 | \$0.00 |

### Unsettled questions

The remaining material gaps are the valuation-date financial-asset balance; customer-level connections among revenue, investments, receivables and guarantees; hardware units and ASPs; product and software margins; software renewal and churn data; capacity utilization; enforceable customer commitments against the \$279 billion supply obligation; final export-control and antitrust outcomes; and the board investigation’s findings. The exact tax attributable to separately valued investment gains is also unavailable.

Outside evidence included primary company and regulator documents, a method-disclosed Morningstar report and lower-quality aggregators. Direct current bank reports were not publicly accessible. Rebased consensus exceeded Contested standard’s net income by \$57.41 billion in P1 and \$152.58 billion in P2, driven by higher revenue scale, a modest basis difference and higher implied margins. The gap was not adopted because two years of consensus do not supply an owner-cash reinvestment, financing or terminal path. Morningstar provided a useful terminal-convention disagreement, but its current NVIDIA-specific WACC and complete forecast were unavailable.

## 7. Sources and Calculations

### Source register

| Publisher | Title or filing | Locator | Retrieval date |
|---|---|---|---|
| U.S. Treasury | [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 9, 2026 row; 10-year nominal par yield | November 9, 2026, 15:56–16:18 CST |
| Aswath Damodaran | [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 trailing-12-month adjusted-payout U.S. ERP | November 9, 2026, 15:56–16:18 CST |
| StockAnalysis | [NVIDIA Stock Price History](https://stockanalysis.com/stocks/nvda/history/) | November 9, 2026 regular-session close, 4:00 p.m. ET | November 9, 2026, after session close |
| NVIDIA / SEC | [FY2027 Q2 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | Cover; statements pp. 3–8; Notes 5–14 pp. 12–23; MD&A and risks pp. 25–39 | November 9, 2026, 15:40–15:50 CST; rechecked 16:36 and 16:53 CST |
| NVIDIA / SEC | [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) | Business; MD&A pp. 40–43; statements pp. 51–55; Notes 5–16 pp. 64–80 | November 9, 2026, 15:40–15:50 CST |
| NVIDIA / SEC | [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm) | Consolidated statements; inventory and tax notes | November 9, 2026, 15:40–15:50 CST |
| NVIDIA / SEC | [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581024000029/nvda-20240128.htm) | Consolidated statements; inventory and tax notes | November 9, 2026, 15:40–15:50 CST |
| NVIDIA / SEC | [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm) | MD&A; statements; segment reconciliation | November 9, 2026, 15:40–15:50 CST |
| NVIDIA / SEC | [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581022000036/nvda-20220130.htm) | MD&A; statements; income-tax note | November 9, 2026, 15:40–15:50 CST |
| NVIDIA / SEC | [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm) | Governance and ownership pp. 33–34; compensation pp. 38 and 44–46 | November 9, 2026, 15:40–15:50 CST |
| NVIDIA | [Second Quarter Fiscal 2027 Results](https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-second-quarter-fiscal-2027) | Outlook, Data Center highlights and GAAP/non-GAAP reconciliation | November 9, 2026, 15:56–16:18 CST; rechecked 16:36 CST |
| NVIDIA | [Q2 FY2027 corrected earnings-call transcript](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf) | Revenue, supply and margin pp. 3–9; financing pp. 5–6; inference pp. 8–9 | November 9, 2026, 15:56–16:02 CST |
| NVIDIA / SEC | [September 2, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm) | Item 8.01, Hugging Face acquisition, p. 2 | November 9, 2026, 16:44–16:50 CST; rechecked 16:55 CST |
| European Commission | [Case M.11766 NVIDIA/Run:ai](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A32024M11766) | Tables 1–2; recitals 140–158 and 223–228 | November 9, 2026, 15:40–16:02 CST |
| OpenAI | [Jalapeño’s first results](https://openai.com/index/jalapeno-first-results/) | Results and appendix | November 9, 2026, 15:56–16:02 CST |
| Anthropic | [Google and Broadcom partnership](https://www.anthropic.com/news/google-broadcom-partnership-compute) | Multi-gigawatt TPU capacity beginning in 2027 | November 9, 2026, 15:56–16:02 CST |
| AMD and Anthropic | [Strategic partnership](https://ir.amd.com/news-events/press-releases/detail/1292/amd-and-anthropic-announce-strategic-partnership-to-deploy-up-to-2-gigawatts-of-amd-instinct-mi450-series-gpus) | Up to two gigawatts of MI450 deployment | November 9, 2026, 15:56–16:02 CST |
| AWS | [AWS and NVIDIA deepen strategic collaboration](https://aws.amazon.com/blogs/machine-learning/aws-and-nvidia-deepen-strategic-collaboration-to-accelerate-ai-from-pilot-to-production/) | Scaling AI infrastructure; million-plus GPU plan | November 9, 2026, 15:56–16:02 CST |
| Microsoft Azure, AWS and Google Cloud | [Azure VM series](https://azure.microsoft.com/en-us/pricing/details/virtual-machines/series/); [AWS accelerated computing](https://aws.amazon.com/ec2/instance-types/accelerated-computing/); [Google TPU locations](https://docs.cloud.google.com/compute/docs/regions-zones/tpu-regions-zones) | AMD MI300X, Trainium/Inferentia and TPU availability | November 9, 2026, 16:53–16:55 CST |
| NVIDIA Board | [Statement from NVIDIA Board of Directors](https://www.globenewswire.com/news-release/2026/11/08/3398017/0/en/statement-from-nvidia-board-of-directors.html) | November 8 investigation announcement | November 9, 2026, 15:40–16:02 CST |
| Tenet Investing / FMP / Intrinio | [NVDA analyst consensus](https://tenetinvesting.com/stock/NVDA/analyst) | FY2027–FY2029 consensus and contributor counts | November 9, 2026, 16:44–16:50 CST |
| TGMCharts / FMP | [NVDA analyst estimates](https://tgmcharts.com/stocks/NVDA) | Quarterly and annual estimate tables | November 9, 2026, 16:44–16:50 CST |
| Morningstar | [NVIDIA fair-value analysis](https://global.morningstar.com/en-eu/stocks/after-earnings-is-nvidia-stock-buy-sell-or-fairly-valued-3) | Fair value, moat, margin and 2030 share assumptions | November 9, 2026, 16:44–16:50 CST |
| Morningstar | [Fair-value methodology](https://admainnew.morningstar.com/webhelp/glossary_definitions/stocks/stocksglossary_Morningstar_Fair_Value.html) | Three-stage DCF and moat-fade methodology | November 9, 2026, 16:44–16:50 CST |

### Valuation bridge

USD billions except per-share amounts.

| Outcome | PV of periods 1–10 | PV of terminal value | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| Platform compounds | \$4,372.52 | \$7,223.03 | \$133.78 | \$11,729.34 | \$484 |
| Contested standard | 2,279.06 | 2,566.54 | 133.78 | 4,979.38 | 205 |
| Open-stack displacement | 802.84 | 279.73 | 133.78 | 1,216.35 | 50 |
| Financed overbuild | 440.98 | 183.69 | 133.78 | 758.45 | 31 |
| Solvency break | −\$16.74 pre-event funding | \$0 common recovery | — | −\$16.74 unfloored; \$0 floored | \$0.00 |

For Solvency break, the first two columns show the present value of pre-event funding and common recovery rather than an operating DCF.

### Terminal economics

| Outcome | Terminal growth | Reinvestment rate | Return on new capital | Moat supporting return above hurdle |
|---|---:|---:|---:|---|
| Platform compounds | 3.0% | 3.19% | 93.96% | CUDA switching costs, developer network effects, integrated scale and protected IP |
| Contested standard | 2.5% | 3.87% | 64.54% | Same structural moats, with erosion from multi-sourcing and customer bargaining power |
| Open-stack displacement | 0% | 2.08% | 0% | None; no terminal excess return assigned |
| Financed overbuild | 0% | 0.85% | 0% | None; technical advantages support margin recovery but not excess incremental return |
| Solvency break | — | — | — | No going-concern terminal |

The unusually high returns in the favorable outcomes partly reflect expensed R&D and supplier-owned manufacturing capital. They are therefore less comparable with conventional balance-sheet returns and are sensitive to moat durability.

### Key-year schedules

Owner-cash margin equals owner cash divided by revenue. The terminal column’s present-value row is the present value of the terminal value; other columns show the present value of that period’s owner cash. Amounts are USD billions.

#### Platform compounds

| Metric | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | \$616.80 | \$1,499.42 | \$2,212.61 | \$2,278.98 |
| Owner-cash margin | 46.6% | 51.2% | 48.5% | 48.5% |
| Owner cash | \$287.58 | \$767.62 | \$1,074.01 | \$1,104.52 |
| Present value | \$263.13 | \$492.32 | \$441.78 | \$7,223.03 |

#### Contested standard

| Metric | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | \$529.47 | \$912.32 | \$1,050.93 | \$1,077.20 |
| Owner-cash margin | 46.9% | 43.1% | 39.7% | 39.3% |
| Owner cash | \$248.23 | \$393.54 | \$417.44 | \$423.66 |
| Present value | \$227.13 | \$252.40 | \$171.71 | \$2,566.54 |

#### Open-stack displacement

| Metric | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | \$471.92 | \$306.63 | \$273.74 | \$273.74 |
| Owner-cash margin | 44.7% | 30.5% | 23.0% | 23.1% |
| Owner cash | \$210.86 | \$93.56 | \$63.02 | \$63.18 |
| Present value | \$192.94 | \$60.01 | \$25.92 | \$279.73 |

#### Financed overbuild

| Metric | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | \$453.84 | \$107.68 | \$124.86 | \$124.86 |
| Owner-cash margin | 42.9% | 31.7% | 33.5% | 33.2% |
| Owner cash | \$194.74 | \$34.10 | \$41.80 | \$41.49 |
| Present value | \$178.18 | \$21.87 | \$17.20 | \$183.69 |

#### Solvency break

| Metric | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | — | — | — | — |
| Owner-cash margin | — | — | — | — |
| Owner cash | \$0.00 | Post-default | Post-default | — |
| Present value | \$0.00 | — | — | \$0 recovery |

The defining event occurs in P2: owners provide \$20.00 billion, whose present value is negative \$16.74 billion, followed by zero common recovery.

### Discount and terminal workings

For operating outcomes:

$$
OCF_t
=NI_t+D\&A_t-Capex_t-\Delta NWC_t-OtherReinvestment_t+NetBorrowing_t.
$$

$$
NetBorrowing_t
=L\left(Capex_t-D\&A_t+\Delta NWC_t+OtherReinvestment_t\right).
$$

$$
PV(OCF_t)=\frac{OCF_t}{(1+r)^t}.
$$

$$
TV_{10}=\frac{OCF_{11}}{r-g},
\qquad
PV(TV)=\frac{TV_{10}}{(1+r)^{10}}.
$$

$$
V_{\text{equity}}
=\sum_{t=1}^{10}PV(OCF_t)+PV(TV)+ExcessAssets.
$$

The diluted share count is **24.242 billion**, derived from 24.147 billion common shares outstanding on July 26, 2026 plus the latest quarter’s 95 million dilutive effect. The source is NVIDIA’s Q2 FY2027 Form 10-Q cover page, shareholders’ equity statement and EPS note.

Using Platform compounds as the full-precision worked example:

$$
TV_{10}
=\frac{1{,}104.5222960951597}{0.0929-0.03}
=17{,}559.97291089284.
$$

$$
PV(TV)
=\frac{17{,}559.97291089284}{(1.0929)^{10}}
=7{,}223.032716452535.
$$

$$
V_{\text{equity}}
=4{,}372.522673254632
+7{,}223.032716452535
+133.783
=11{,}729.338389707167.
$$

$$
V_{\text{per share}}
=\frac{11{,}729.338389707167}{24.242}
=483.843675839748.
$$

The weighted fair value is calculated only from the Section 1 outcomes:

$$
WeightedFairValue=\sum_i p_iV_i=\$250\text{ per share after report rounding}.
$$

### Checks

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| Platform compounds | \$484 | \$484 |
| Contested standard | 205 | 205 |
| Open-stack displacement | 50 | 50 |
| Financed overbuild | 31 | 31 |
| Solvency break | \$0.00 | \$0.00 |

The probability total is **1.000000000**, every operating balance sheet balances, and the weighted calculation reproduces **\$250 per share** after report rounding.

The complete annual schedules for every outcome are part of the valuation model and are not reprinted.