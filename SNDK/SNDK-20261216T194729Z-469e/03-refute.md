# Sandisk refutation — December 16, 2026

**Corrected probability-weighted fair value is $137.30 per post-split share**, down from $137.79. The independent calculation reproduced all six original values. The corrections update the Nanya investment to its valuation-date price and actual lock-up clock, include the contractual fee on the undrawn revolver, and fix a historical invested-capital figure. The evidence supports retaining the six operating outcomes and their probabilities.

I used the December 16 valuation snapshot, **9.46%** for `r`, **3.50%** for terminal growth, **1.183914920 billion** diluted shares, and **0%** for `L`. The rate is the December 15 Treasury 10-year par yield of 4.84% plus Damodaran’s December 1 trailing-12-month adjusted-payout premium of 4.62%. December 15 was the latest official Treasury row available at the snapshot and on recheck. Dollar figures are in U.S. billions unless specified. Sources were retrieved December 16, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 15 row](https://www.treas.gov/) · [Aswath Damodaran, Equity Risk Premiums, December 1 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Findings

### Futures and operating claims

I wrote the six 2036 stories before searching and finished the independent operating and arithmetic challenge before reading analyst forecasts. The strongest challenge was whether contracted Datacenter demand makes the modeled downturn too early or too deep. Kioxia and Sandisk’s proposed investment of more than **$31 billion through 2032** supports the capacity response in A, while its dependence on government support and the time needed to qualify output leave room for B. Samsung’s PM1763 mass production and YMTC’s 122.88 TB PE501 establish competing enterprise products. They leave open the volume, pricing, and customer qualifications that would make low-cost supply decisive in C. [Kioxia and Sandisk, August 27 joint investment release](https://apac.kioxia.com/en-apac/about/news/2026/20260827-3.html) · [Samsung, July 8 PM1763 production release](https://news.samsung.com/global/samsung-begins-mass-production-of-pm1763-ssd-optimized-for-next-generation-ai-infrastructure) · [YMTC, PE501 product specifications](https://www.ymtc.com/en/products/57.html?cat=36)

Sandisk’s FY28–30 plan projects approximately **75% non-GAAP operating margin**, above even B’s forecast in the overlapping years. At UBS on December 2, the CFO said the pricing floors support approximately **80% gross margin across the contracted portfolio** at expected costs. At Barclays on December 10, management described mostly fixed initial pricing, later floor-and-ceiling bands, and about two-thirds of FY28 bits under contract. The October filing supports enforceability with **$88.9 billion** of remaining performance obligations and up to **$12.8 billion** of third-party collateral on customer default or breach. The public terms leave contract cost, price and coverage by grade and delivery year unresolved. [Sandisk, 2026 Investor Day financial framework](https://investor.sandisk.com/news-releases/news-release-details/sandisk-details-growth-strategy-and-long-term-financial-model) · [Sandisk CFO, December 2 UBS Q&A, pricing-floor discussion](https://equibles.com/stocks/sndk/documents/d014d2ad-8e30-456d-996f-0b82bb7f3726) · [Sandisk management, December 10 Barclays Q&A, contract components and coverage](https://stockanalysis.com/stocks/sndk/transcripts/803764-barclays-24th-annual-global-technology-conference/) · [Sandisk, FY27 Q1 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)

I tested those floors against the modeled costs. FY28 accounts for **197 of P2’s 366 days**. Applying the disclosed two-thirds coverage to Datacenter and Edge in that slice gives a **35.9% covered fraction** of those markets’ P2 volume as a diagnostic. I priced those bits at five times their modeled production cost, including allocated fixed cost and depreciation at normal utilization. I priced the rest at variable cost and added modeled Consumer sales. This gives estimated revenue thresholds of **$20.41 billion in A**, **$26.64 billion in B** and **$15.97 billion in C**, against modeled P2 revenues of $28.15 billion, $39.81 billion and $16.07 billion. C clears by only **$0.10 billion**. That makes C sensitive to coverage or cost allocation, but the test did not establish a different central price. Management’s December disclosures strengthen the contract-protection rationale in F5 without establishing a full-company floor. [Contract floor calculation](/C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261216T194729Z-469e/workings/03-refute-contract-floor.ps1)

The scenarios still turn on distinct causes. A, B and C differ in which source of NAND supply sets the long-run price. D needs commercial high-bandwidth flash adoption and uses A’s conventional NAND economics. Sandisk has taped out its first HBF die and targets inference product samples in 2027. The open specification and competing approaches leave production sockets, economics and Sandisk’s share uncertain. E requires loss of economical wafer access, and F requires a liquidity failure. A temporary disruption, contract dispute or recession can worsen one of these paths without becoming a separate outcome. The strength of the balance sheet and the partners’ incentive to renew support the low E and F probabilities. [Sandisk, 2026 Investor Day HBF roadmap](https://investor.sandisk.com/static-files/cf296cec-371c-4773-9280-7e591e9cf026#page=20) · [Sandisk and SK hynix, August 3 HBF specification release](https://www.sandisk.com/company/newsroom/press-releases/2026/2026-08-03-Sandisk-and-sk-hynix-advance-global-standardization-of-hbf) · [Sandisk, FY27 Q1 Form 10-Q, Notes 8 and 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)

The Flash Ventures wafer rights are a contractual barrier through **December 31, 2034**. Integrated rivals can match products without access to those specific wafers, and qualification delays do not show a durable pricing premium or customer lock-in. Continued wafer access in A–D is an operating assumption. The signed rights end before P10, so `R = r` in all five going concerns. That test leaves the margin forecast to cost, price and utilization evidence. I found no disclosed ownership transaction that warrants a separate outcome. Cache compression and recomputation can reduce bits per request, while storage-backed inference can increase the workload served by flash. The implementation evidence leaves the industry-wide effect unresolved. [Sandisk, FY26 Form 10-K, Item 1A, Flash Ventures and change-of-control provisions](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) · [Sandisk, FY27 Q1 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) · [NVIDIA, TensorRT-LLM KV cache compression](https://nvidia.github.io/TensorRT-LLM/features/kv-cache-compression.html) · [MiniMax, MFlashKV implementation](https://github.com/MiniMax-AI/MFlashKV)

### Independent numerical checks

I rebuilt the sales and cost paths from the quarterly and indexed drivers, then reconstructed taxes, reinvestment, owner cash flow, annual balance sheets and terminal cash before reading the prior output schedules. The comparison reproduced **21 fields in each of 50 annual rows**, all six original equity values, and the rate and pre-fade sensitivities. Every annual balance sheet balanced within $1 of the model’s unrounded dollar amounts. The filing and release index showed no subsequent earnings release or balance sheet by the recheck. [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261216T194729Z-469e/workings/03-refute-recompute.ps1) · [Sandisk, SEC filing index](https://investor.sandisk.com/financial-information/sec-filings) · [Sandisk, news release index](https://investor.sandisk.com/news-events/news-releases)

- **Period 1.** The overlap is 16/91 of FY27 Q2, three full quarters and 76/91 of FY28 Q2. All five going concerns use the reported **$12.40 billion** guidance midpoint for the initial quarter. Latest quarterly revenue was **$11.031 billion**, or $44.124 billion annualized. P1 revenue is **$40.87 billion in A/D/E, $49.99 billion in B and $31.75 billion in C**. The divergence is in the quarters after guidance. A/D/E assume Edge repricing and Datacenter volume growth, B sustains qualified demand, and C brings forward repricing and destocking. [Sandisk, FY27 Q1 release, results and Business Outlook](https://investor.sandisk.com/news-releases/news-release-details/sandisk-reports-fiscal-first-quarter-2027-financial-results)
- **Scale and fade.** P5/P10 revenue recomputes to **$40.00/$55.88 billion** in A, **$63.04/$97.10 billion** in B, **$24.01/$32.03 billion** in C, **$48.00/$76.96 billion** in D, and **$40.00/$27.27 billion** in E. Against research, the largest departure is **8.1%**, in P5 A and E. P10 growth is **4.97%, 4.07%, 2.49%, 5.37% and 4.87%**, respectively. Holding P5 ratios makes A–D more valuable. Holding E at P9 carries forward the weaker margin in its first merchant-supply year, including the cash transition burden, and reduces its value. [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261216T194729Z-469e/workings/03-refute-recompute.ps1)
- **Investment and competition.** A’s P10 revenue of $55.88 billion supports $18.73 billion EBIT after $26.38 billion of variable production costs, $3.00 billion of fixed and idle cost, $2.68 billion of D&A and $5.08 billion of R&D, SG&A and SBC. C’s COGS and idle-cost path leave less operating leverage, and B funds more qualified capacity. The August joint investment includes both firms and multiple spending categories. It gives no separate amount to add to Sandisk’s forecast. The **$200 million December 1 collaboration installment** fits within the **$240 million** estimated elapsed-quarter other spending. The subsequent $230 million, $260 million and $300 million installments fit within modeled operating and investment outlays. The exact allocation between expense and prepayments remains estimated. [Kioxia and Sandisk, August 27 joint investment release](https://apac.kioxia.com/en-apac/about/news/2026/20260827-3.html) · [Sandisk, Agreement to Enhance Collaboration, §2(a), payment schedule](https://www.sec.gov/Archives/edgar/data/2023554/000162828026004407/ex101agreementtoenhancecol.htm)
- **Cash and financing.** The filing shows **$5.136 billion cash**, no drawn funded debt, an undrawn **$1.5 billion** revolver and covenant compliance. I kept the modeled minimum operating cash and the operating treatment of leases, customer advances and JV obligations. Collateral available only after customer breach stays outside excess cash. Before the fee correction, the lowest annual owner cash flow among the going concerns was C’s **$1.21 billion** in P2, so the owner-funding convention is unused in the central schedules. The share proxy is the filed October 26 basic count plus October 2 outstanding awards, times eight. Actual December repurchases, award settlement and performance vesting are unpublished. This limits precision in both the estimated **$6.034 billion** valuation-date cash and the share count. [Sandisk, FY27 Q1 Form 10-Q, cover, balance sheet, Notes 4, 8, 10 and 12, and Part II Item 2](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) · [Sandisk, November 19 Form 8-K, Item 5.03](https://www.sec.gov/Archives/edgar/data/2023554/000162828026075127/sndk-20261119.htm)
- **Terminal and recovery.** For A–E, `(g / R) × NOPAT` is **37.00% of terminal NOPAT**. Terminal net investment recomputes to **$5.738, $12.118, $2.569, $9.010 and $1.544 billion**. With `R = r` and `L = 0`, the terminal value also reconciles independently to terminal NOPAT divided by `r`. In F, modeled proceeds of **$7.529 billion** fall short of **$8.500 billion** in senior claims and **$0.750 billion** in costs. The unfloored value is **−$1.11 per share** and common recovery remains zero. The proceeds and claim amounts are scenario judgments. [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261216T194729Z-469e/workings/03-refute-recompute.ps1)

### Outside views and consensus

I ranked filings, executed terms and exchange records first. Named analysts’ reports came next for their published forecasts and methods, followed by aggregators for consensus and commentary for leads. The principal outside disagreements are the duration of the pricing boom, the reinvestment needed to sustain it, and the accounting basis for cash and earnings.

| Outside source and quality | Alignment and discrepancy |
|---|---|
| **Morningstar, October 30 Equity Analyst Report**, professional independent research | Its $870 pre-split fair value is **$108.75** post-split. Its separately displayed $118.763 billion equity value gives **$100.31** on the run’s shares. Its displayed 141 million pre-split diluted shares and equity value do not reconcile to its own quoted fair value. It uses firm cash flow, **10.7% WACC**, year-15 perpetuity and $3.081 billion of Stage III PV. It forecasts stronger FY28–29 revenue than the central case and heavier compression later. The dated cash flows needed to recast its full valuation to December 16 and the run’s owner-cash basis are unavailable. [Morningstar, Key Valuation Drivers and Discounted Cash Flow Valuation, pp. 14–15](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/86509231477310.pdf?_t=1793329244#page=14) |
| **Argus, November 3 Market Update**, named analyst research | Its 12-month target converts to **$200** post-split. Its separately cited discounted cash-flow estimate converts to about **$625**. The report provides neither the DCF discount rate and horizon nor a share bridge suitable for recasting it. Its reported latest $1.21 billion of total debt cannot be adopted as funded debt. The filed term loan is retired, the revolver undrawn, and the run accounts for operating lease and JV obligations in their own cash-flow lines. [Argus, Earnings & Growth, Financial Strength, and Valuation, pp. 16–18](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261103&feedID=1463&versionTag=48749MU#page=17) · [Sandisk, FY27 Q1 Form 10-Q, Notes 8 and 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) |
| **VertexUno, November 12 company report**, transparent independent publication | Its quoted value converts to **$142.47** post-split, and its disclosed $171.290 billion equity gives **$144.68** on the run’s shares. It starts with trailing free cash, fades on a straight line to 2036, discounts at **5%** and uses a **20×** terminal multiple. The starting cash base and SBC schedule differ. It identifies $1.370 billion in trailing cash taxes on vested awards, which reconciles to filed cash flows. These are real financing disbursements associated with net-settled awards. The run recognizes stock compensation annually and includes estimated withholding in the pre-valuation cash bridge. The available evidence does not establish a second recurring charge of the same size beyond that compensation treatment. [VertexUno, Balance Sheet and Valuation, pp. 11–14](https://www.vertexuno.com/research-pdf/sandisk-report.pdf#page=13) · [Sandisk, FY26 Form 10-K and FY27 Q1 Form 10-Q, financing cash-flow statements](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) · [Sandisk, FY27 Q1 filing](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) |
| **MarketScreener and Stock Analysis/S&P Global**, data aggregators | MarketScreener provides the quarterly revenue and net income used below. Stock Analysis independently displays FY27 revenue of roughly **$49.14 billion**, although the pages may draw on overlapping analyst coverage. MarketScreener projects FY28 capex of **$1.023 billion** on a series whose FY26 actual of **$0.177 billion** matches filed property and equipment purchases. The company separately reports cash funding for Flash Ventures, which the economic model follows in its capex and other spending. Commentary that repeats consensus targets adds no comparable valuation inputs. [MarketScreener, Projected Income Statement and Cash Flow Forecast](https://www.marketscreener.com/quote/stock/SANDISK-CORPORATION-182801077/finances/) · [Stock Analysis, December 16 financial forecast and data sources](https://stockanalysis.com/stocks/sndk/forecast/) · [Sandisk, FY26 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) |

**Consensus alignment.** P1 uses the same 16/91 and 76/91 quarterly weights as the operating model. P2 uses 15/91 of FY28 Q2, all of FY28 Q3 and Q4 and FY29 Q1, and 78/91 of FY29 Q2. The public series stops at FY29 Q1. For the missing Q2 I spread the FY29 annual estimate less Q1 over the three remaining quarters, giving **$13.865 billion revenue and $9.717 billion net income** for that quarter. Carrying Q1 forward instead gives rebased P2 revenue of **$62.796 billion** and net income of **$35.255 billion**. Both reconstructions leave the main disagreement intact. Rebased EPS uses published net income divided by the same 1.183914920 billion shares as the model. The restructuring case contributes zero operating earnings to the probability-weighted comparison. [MarketScreener, Quarterly Results and Annual Forecasts](https://www.marketscreener.com/quote/stock/SANDISK-CORPORATION-182801077/calendar/) · [Consensus rebase and gap calculation](/C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261216T194729Z-469e/workings/03-refute-consensus.ps1)

The scale effect holds A’s margin constant and explains **$8.636 billion** of the P1 net income gap and **$14.414 billion** of the P2 gap. The remaining amounts combine margin and accounting basis. The aggregator’s historical EBIT series uses Sandisk’s non-GAAP $7.104 billion in FY26 Q4 and GAAP $8.780 billion in FY27 Q1. The forecast does not supply matching adjustments or contributors by line. For comparison, the FY27 Q1 filing separately identifies a **$513 million** equity gain, **$51 million** of interest income and **$91 million** of SBC. These are known historical items outside or differently treated in the model, but their amounts cannot be carried into the consensus periods. A stand-alone basis adjustment and a residual margin therefore cannot be computed from the public panel. [MarketScreener, quarterly EBIT, EBT, net income and EPS](https://www.marketscreener.com/quote/stock/SANDISK-CORPORATION-182801077/calendar/) · [Sandisk, FY27 Q1 release, GAAP statements and reconciliations](https://investor.sandisk.com/news-releases/news-release-details/sandisk-reports-fiscal-first-quarter-2027-financial-results)

## Corrections and recheck

**F1 and F2 — Nanya.** Sandisk received **138,685,000 shares on April 28, 2026**. The statutory transfer restriction runs three years from delivery, leaving **864 days** from the valuation date to ordinary eligibility. Applying that timing to the original mark first raises the weighted value by **$0.07 per share**. The December 16 Taiwan Stock Exchange close was **NT$300** and the official exchange rate was **NT$33.098 per US$1**, which imply a gross value of **$1.2570 billion** against the October carrying mark of **$2.289 billion**. Applying the existing 21% tax proxy to the gain over the $0.970 billion basis and discounting to the end of the restriction gives **$0.9662 billion** for the stake. The re-mark lowers weighted value by **$0.55 per share**. The sale date and realized tax remain estimates. [Sandisk, FY26 Q3 Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/2023554/000162828026029401/sndk-20260403.htm) · [Sandisk, FY26 Form 10-K, Notes 6 and 11](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) · [Taiwan Stock Exchange, December 16 Daily Quotes, row 2408](https://www.twse.com.tw/en/exchangeReport/MI_INDEX?response=html&type=ALLBUT0999) · [Central Bank of Taiwan, December 16 NT$/US$ closing rate](https://www.cbc.gov.tw/en/lp-700-2.html)

**F3 — Revolver.** The filed **0.175%** undrawn fee on **$1.5 billion** gives $2.625 million per full year. I included it at the current contractual rate through **September 9, 2031**, with proration in the elapsed-quarter stub and P5 and the model’s tax treatment. The corrected excess asset bridge is **$6.0342 billion** in estimated cash, plus **$0.0700 billion** in deposits, **$0.9662 billion** for Nanya and **$0.1030 billion** for the Shanghai sale receivable at its latest filed present value, less the **$3.0000 billion** operating reserve. Total excess assets are **$4.1734 billion**. F3 lowers the weighted value by **$0.01 per share**. [Sandisk, FY27 Q1 Form 10-Q, Notes 6, 8 and 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)

**F4 — Historical ROIC.** FY25 net book capital omitted **$20 million** of current funded debt. Including it raises FY25 capital from **$9.564 billion to $9.584 billion** and yields comparable ROIC of **4.18% in FY25** and **104.89% in FY26**. The correction affects the historical comparison. `L` uses the latest balance sheet and remains zero, and terminal `R` follows the moat evidence. [Sandisk, FY26 Form 10-K, consolidated balance sheet and Note 8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm)

The affected owner-cash and balance-sheet lines are below. Deltas apply to **each of A–E** and are in **USD millions**. Closing equity increases by the amount that closing tax payable decreases, so operating assets continue to equal liabilities plus equity. The explicit cash-flow PV falls by approximately **$7.97 million** in each going concern. The fee ends before the terminal year. [Corrected schedule deltas](/C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261216T194729Z-469e/workings/03-refute-change-schedule.csv)

| Period | Revolver fee | Δ tax provision | Δ net income | Δ working-capital investment | Δ owner cash | Δ closing tax payable | Δ closing equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2.625 | −0.394 | −2.231 | +0.047 | −2.279 | −0.047 | +0.047 |
| P2 | 2.625 | −0.446 | −2.179 | +0.006 | −2.185 | −0.054 | +0.054 |
| P3 | 2.625 | −0.473 | −2.153 | +0.003 | −2.156 | −0.057 | +0.057 |
| P4 | 2.625 | −0.499 | −2.126 | +0.003 | −2.129 | −0.060 | +0.060 |
| P5 | 1.920 | −0.384 | −1.536 | −0.014 | −1.522 | −0.046 | +0.046 |
| P6 | 0.000 | 0.000 | 0.000 | −0.046 | +0.046 | 0.000 | 0.000 |

I recomputed A–E with the corrected inputs. For example, A’s P1 owner cash is **$24.557 billion**, discounted by **1.0946**, and its corrected explicit and terminal PVs are **$79.144 billion** and **$66.401 billion**. Adding **$4.173 billion** in excess assets and dividing by the diluted count gives **$126.46**. The checked outcome probabilities total exactly **1.00**. The weighted sum from the values as printed is **$137.3043**, which rounds to $137.30. The final JSON parsed and matched all six rows. [Recomputation and JSON check](/C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261216T194729Z-469e/workings/03-refute-recompute.ps1)

## Futures

| Angle | Story in 2036 | Strongest evidence today | Outcome that covers it |
|---|---|---|---|
| Trend | Datacenter is Sandisk’s main business. Fabs and node transitions eventually restore normal price competition. | BiCS10 production at Kitakami and proposed additional investment through 2032. [Kioxia, Integrated Report 2026, p. 35](https://www.kioxia-holdings.com/content/dam/kioxia-hd/en-jp/ir/library/integrated-report/2026/asset/Integrated-Report-2026-all-en.pdf#page=35) | A, or B if qualified capacity stays scarce |
| Downside | Sandisk ships more bits but low-cost NAND and fewer stored GB per request squeeze the spread. | Commercial QLC competition and implemented cache compression. [YMTC, PE501](https://www.ymtc.com/en/products/57.html?cat=36) · [NVIDIA, KV Cache Compression](https://nvidia.github.io/TensorRT-LLM/features/kv-cache-compression.html) | C |
| Attacker | A rival takes premium SSD sockets by qualifying drives and firmware for the same large buyers. | Samsung has started producing a competing AI enterprise drive. [Samsung, PM1763 production release](https://news.samsung.com/global/samsung-begins-mass-production-of-pm1763-ssd-optimized-for-next-generation-ai-infrastructure) | Conditions C and A |
| Break | Loss of Japanese wafer access forces merchant sourcing. In the extreme, lost revenue and customer claims exhaust liquidity. | The JVs share a 2034 expiry. An April earthquake tested site exposure, and Kioxia reported no facility damage. [Sandisk, FY27 Q1 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) · [Kioxia, April 21 earthquake update](https://www.kioxia-holdings.com/en-jp/news/2026/20260421-1.html) | E, or F if it triggers restructuring |
| Upside | HBF wins multiple accelerator platforms, or conventional buyers keep paying for scarce qualified supply. | First HBF die taped out, with inference samples planned for 2027. Commercial volumes are still unverified. [Sandisk, 2026 Investor Day HBF roadmap](https://investor.sandisk.com/static-files/cf296cec-371c-4773-9280-7e591e9cf026#page=20) | D and B, respectively |
| Other | Data minimization changes storage intensity, or a producer combination transfers capacity and control. | Flash-backed inference and compression both exist. JV agreements create acquisition constraints, and no transaction was identified. [MiniMax, MFlashKV](https://github.com/MiniMax-AI/MFlashKV) · [Sandisk, FY26 Form 10-K, Item 1A](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) | Demand condition in A/C. F7 for consolidation |

## Findings table

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | Nanya’s lock-up runs from April 2026 delivery. [Sandisk, FY26 Q3 Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/2023554/000162828026029401/sndk-20260403.htm) | Confirmed | +$0.07 |
| F2 | Assumption | The October Nanya mark is stale relative to the December 16 quote and official exchange rate. [TWSE, row 2408](https://www.twse.com.tw/en/exchangeReport/MI_INDEX?response=html&type=ALLBUT0999) · [Central Bank of Taiwan, December 16 row](https://www.cbc.gov.tw/en/lp-700-2.html) | Confirmed | −$0.55 |
| F3 | Assumption | The model omitted the signed undrawn revolver commitment fee. [Sandisk, FY27 Q1 Form 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) | Confirmed | −$0.01 |
| F4 | Calculation error | FY25 invested capital omitted $20 million of current funded debt. [Sandisk, FY26 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) | Confirmed | $0.00 |
| F5 | Assumption | The evidence for temporary price protection omitted the CFO’s December floor disclosure, which supports revising the rationale. [Sandisk CFO, December 2 UBS Q&A](https://equibles.com/stocks/sndk/documents/d014d2ad-8e30-456d-996f-0b82bb7f3726) | Partly confirmed | $0.00 |
| F6 | Assumption | The challenge that qualification or the wafer rights warrant terminal excess returns fails the competition and expiry tests. [Sandisk, FY27 Q1 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) · [Samsung, PM1763](https://news.samsung.com/global/samsung-begins-mass-production-of-pm1763-ssd-optimized-for-next-generation-ai-infrastructure) | Rejected | $0.00 |
| F7 | Assumption | Current evidence does not establish an additional company outcome driven by compression or consolidation. [NVIDIA, KV cache compression](https://nvidia.github.io/TensorRT-LLM/features/kv-cache-compression.html) · [Sandisk, FY26 Form 10-K, Item 1A](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) | Rejected | $0.00 |
| F8 | Outside discrepancy | Morningstar’s professional research uses different discounting, horizon and terminal economics, and its reported equity and share figures do not reconcile to its quote. [Morningstar, pp. 14–15](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/86509231477310.pdf?_t=1793329244#page=14) | Rejected | $0.00 |
| F9 | Outside discrepancy | The $1.21 billion debt figure in Argus’s named analyst research cannot be reconciled to drawn funded debt in the filing. [Argus, p. 17](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261103&feedID=1463&versionTag=48749MU#page=17) · [Sandisk, FY27 Q1 Form 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) | Rejected | $0.00 |
| F10 | Outside discrepancy | Argus’s named analyst research publishes a 12-month target and a separate DCF with insufficient disclosed inputs for a like-for-like valuation. [Argus, Valuation, p. 18](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261103&feedID=1463&versionTag=48749MU#page=18) | Rejected | $0.00 |
| F11 | Outside discrepancy | VertexUno’s independent research uses a lower discount rate, a cash multiple and a different compensation and cash-flow basis. [VertexUno, Valuation, pp. 13–14](https://www.vertexuno.com/research-pdf/sandisk-report.pdf#page=13) | Rejected | $0.00 |
| F12 | Outside discrepancy | MarketScreener’s aggregated consensus forecasts substantially higher earnings in both periods, with no evidence sufficient to substitute those earnings for the modeled trough. [MarketScreener, Quarterly Results](https://www.marketscreener.com/quote/stock/SANDISK-CORPORATION-182801077/calendar/) | Rejected | $0.00 |
| F13 | Outside discrepancy | MarketScreener’s aggregated capex series uses a narrower spending measure than the model’s economic reinvestment. [MarketScreener, Cash Flow Forecast](https://www.marketscreener.com/quote/stock/SANDISK-CORPORATION-182801077/finances/) · [Sandisk, FY26 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Independently recomputed value before corrections |
|---|---:|---:|
| A | $126.95 | $126.95 |
| B | $222.32 | $222.32 |
| C | $65.38 | $65.38 |
| D | $168.35 | $168.35 |
| E | $80.16 | $80.16 |
| F | $0.00 | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Consensus, rebased | 54.968 | 36.566 | $30.89 |
| P1 | Probability-weighted model | 40.916 | 25.059 | $21.17 |
| P1 | A, Capacity Catches Up | 40.868 | 25.031 | $21.14 |
| P2 | Consensus, rebased with FY29 Q2 estimated | 60.988 | 36.416 | $30.76 |
| P2 | Probability-weighted model | 28.390 | 12.345 | $10.43 |
| P2 | A, Capacity Catches Up | 28.152 | 12.358 | $10.44 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +11.534 | Not computable | +8.636 | Not computable separately. Basis plus margin is +2.898. |
| P2 | +24.057 | Not computable | +14.414 | Not computable separately. Basis plus margin is +9.643. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $141.85 | $114.14 | $126.46 | $160.09 |
| B | $252.87 | $197.18 | $221.84 | $274.79 |
| C | $71.99 | $59.18 | $64.89 | $81.34 |
| D | $191.20 | $149.29 | $167.86 | $192.82 |
| E | $85.28 | $74.96 | $79.67 | $73.50 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Capacity Catches Up | 0.50 | $126.46 |
| B | Scarce Qualified Capacity | 0.20 | $221.84 |
| C | Low Cost Supply | 0.15 | $64.89 |
| D | Inference Flash Adoption | 0.10 | $167.86 |
| E | Wafer Access Erodes | 0.04 | $79.67 |
| F | Creditor Restructuring | 0.01 | $0.00 |

**Weighted fair value is $137.30 per share.**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.50 → 0.50 | $126.95 → $127.02 |
| F1 | B | 0.20 → 0.20 | $222.32 → $222.40 |
| F1 | C | 0.15 → 0.15 | $65.38 → $65.46 |
| F1 | D | 0.10 → 0.10 | $168.35 → $168.43 |
| F1 | E | 0.04 → 0.04 | $80.16 → $80.23 |
| F2 | A | 0.50 → 0.50 | $127.02 → $126.47 |
| F2 | B | 0.20 → 0.20 | $222.40 → $221.84 |
| F2 | C | 0.15 → 0.15 | $65.46 → $64.90 |
| F2 | D | 0.10 → 0.10 | $168.43 → $167.87 |
| F2 | E | 0.04 → 0.04 | $80.23 → $79.68 |
| F3 | A | 0.50 → 0.50 | $126.47 → $126.46 |
| F3 | B | 0.20 → 0.20 | $221.84 → $221.84 |
| F3 | C | 0.15 → 0.15 | $64.90 → $64.89 |
| F3 | D | 0.10 → 0.10 | $167.87 → $167.86 |
| F3 | E | 0.04 → 0.04 | $79.68 → $79.67 |

```json
[
  {"name": "Capacity Catches Up", "probability": 0.50, "fair_value": 126.46},
  {"name": "Scarce Qualified Capacity", "probability": 0.20, "fair_value": 221.84},
  {"name": "Low Cost Supply", "probability": 0.15, "fair_value": 64.89},
  {"name": "Inference Flash Adoption", "probability": 0.10, "fair_value": 167.86},
  {"name": "Wafer Access Erodes", "probability": 0.04, "fair_value": 79.67},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```