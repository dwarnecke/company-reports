# Domino’s Pizza (Nasdaq: DPZ) — Refute

The independent rebuild reproduced all six original values to the cent before corrections. The largest correction removes the extra week that the model carried from fiscal 2026 into ten years of 52-week forecasts. The other corrections affect capital spending, franchise support, supply-chain rebates and the DPC Dash investment. The evidence supports retaining all six outcome probabilities.

**Valuation date December 19, 2026.** The discount rate is `0.0498 + 0.0462 = 0.0960`. The model uses 32,975,279 diluted common shares and $107.105M in excess assets after correction. Dollar amounts are USD millions except per-share figures. Sources were retrieved December 20, 2026. Filed and quoted amounts are sourced, model and rebase outputs are derived, and scenario inputs and probabilities are judgments. [U.S. Treasury, December 18 daily nominal par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Damodaran, December 1 implied U.S. premium, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Domino’s Q3 2026 Form 10-Q, cover and Note 3](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) · [Domino’s December 18 Form 144, p. 1](https://ir.dominos.com/static-files/42e98974-4c3e-4b14-817b-d346166e9750#page=1)

## Challenge

I recorded the two-sided premortem before searching and saved the primary-source findings before opening outside valuations. I rebuilt the cash flows from filed segment revenue and costs, order and store assumptions, lease balances and note coupons. Every annual operating balance sheet balanced before rounding. The annual calculations and printed-value checks are reproducible in [03-refute-rebuild.ps1](C:/Users/Dylan/projects/company-reports/DPZ/DPZ-20261220T034640Z-d4b3/workings/03-refute-rebuild.ps1) and [03-refute-tables.ps1](C:/Users/Dylan/projects/company-reports/DPZ/DPZ-20261220T034640Z-d4b3/workings/03-refute-tables.ps1).

| Story | Assumption it breaks | Strongest evidence today, cited | Outcome that covers it or finding ID |
|---|---|---|---|
| Individual pizzas become a repeat lunch or snack and raise plant throughput. | Promotions mostly shift existing occasions. | The national one-person launch was included in the $6.99-per-item offer with a two-item minimum. Repeat demand and displacement remain undisclosed. [Domino’s August 11 launch announcement, offer terms](https://ir.dominos.com/node/24841) | B |
| Asian master franchisees replicate profitable stores across new cities. | Ordinary development and mature-store gains set the growth rate. | DPC Dash reached 1,550 mainland stores in June. Its first-half store-level operating margin fell from 14.6% to 12.5%, leaving the profitability of expansion open. [DPC Dash 2026 Interim Report, operating highlights and Note 1](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0924/2026092400307.pdf) | C |
| Partner-funded openings and denser routes let Domino’s distribute more cash for the same growth. | The terminal model requires too much capital from DPZ. | Fiscal 2025 cash capex was $120.6M. DPZ also recorded $69.1M of noncash finance-lease additions in the first 36 weeks of 2026, which makes cash capex alone an incomplete benchmark. [Domino’s FY2025 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1286681/000119312526062321/dpz-20251228.htm) · [Q3 2026 Form 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) | F6 |
| Smaller baskets and persistent discounts squeeze franchisees, leading to closures and thinner delivery and supply routes. | Profitable outlet density sustains the North American supply advantage. | DPZ lowered its opening outlook. Papa Johns closed 146 North American restaurants in nine months and reported franchise incentives and food-cost subsidies. [Domino’s October 13 call, CFO outlook](https://stockanalysis.com/stocks/dpz/transcripts/710470-q3-2026/) · [Papa Johns Q3 2026 Form 10-Q, Note 9 and MD&A](https://ir.papajohns.com/financials/sec-filings/content/0001628280-26-070540/pzza-20260927.htm) | D |
| Marketplaces replace profitable direct orders while stores and routes remain viable. | The direct and third-party channels can coexist profitably. | The DoorDash agreement preserves delivery by Domino’s drivers. The announcement leaves commissions and order displacement undisclosed. [DoorDash and Domino’s joint announcement, partnership terms](https://about.doordash.com/en-us/news/dominos-doordash-partnership) | F8 |
| A master franchisee needs lasting fee relief or closes stores faster than Domino’s can reassign the territory. | International royalties are resilient across counterparties. | DPE reported a 4.6% year-to-date group comparable-sales decline, with sequential improvement and renewed France and Belgium agreements. [DPE November AGM, slides 4 and 9](https://announcements.asx.com.au/asxpdf/20261111/pdf/076h84lcj2wfb5.pdf) | E |
| Tighter credit and a prolonged operating downturn block the July 2027 refinancing, triggering a cash sweep and creditor sale. | The notes refinance at par in the going concerns. | The first anticipated repayment is $1.319B. A missed anticipated date can sweep cash and increase interest before legal maturity. [Domino’s Q3 Form 10-Q, Note 6 and Liquidity](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) · [FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/1286681/000119312526062321/dpz-20251228.htm) | F |
| Dietary substitution permanently reduces multi-item pizza occasions. | Basket size recovers as household conditions improve. | Management observed fewer items per order. Its available research showed no meaningful GLP-1 effect on the business and had limited coverage of newer oral products. [Domino’s October 13 call, prepared remarks and Q&A](https://stockanalysis.com/stocks/dpz/transcripts/710470-q3-2026/) | F8 |

### What the evidence changed

- **F1.** Fiscal 2026 ends January 3, 2027 and contains 53 weeks. The original model handled the P1 date boundary but used the full fiscal-year revenue to calibrate 52-week per-store sales, supply volumes and related cost anchors. I removed one seventeenth of estimated Q4 from each affected annual anchor. The $1,668.2M Q4 estimate and the 15 days of Q4 entering P1 retain the actual calendar. The resulting comparable 52-week FY2026 base is $5,100.7M of revenue and $1,015.5M of normalized EBIT. [Domino’s Q3 2026 Form 10-Q, Note 1 and MD&A](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) · [FY2025 Q4 release, quarterly income statement](https://ir.dominos.com/node/24181)
- **F2 and F3.** In Windows PowerShell, `[Math]::Max(0,0.4)` returns `0` and `[Math]::Max(0,0.6)` returns `1`. Using `0.0` restores the fractional taper of up to $12M of E’s franchise support and the fractional capex increases in P8–P10. I also used the same software allocation in the opening balance sheet and the P1 stub. Both now apply the model’s 43% judgment to the same $59.171M Q4 capex pool, giving $25.444M of software capex for that quarter. [Domino’s Q3 2026 Form 10-Q, cash flows and segment note](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) · [FY2025 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1286681/000119312526062321/dpz-20251228.htm)
- **F4.** Domino’s generally shares 50% of eligible center pretax profit and records the payment as a reduction in supply revenue. The original formula canceled the rebate out of the forecast and left the explicit depot cost shocks entirely with DPZ. I used `193.0 / (193.0 + 320.070) = 37.62%` as a portfolio proxy for the rebate response to identified center-cost changes, including D’s later savings. The $193.0M rebate and $320.070M segment income are filed figures. Center-level eligibility and the precise profit base are undisclosed, so the proxy applies only to the separately modeled shocks. [Domino’s FY2025 Form 10-K, Note 1, Supply Chain Revenues, and Note 11, Segment Information](https://www.sec.gov/Archives/edgar/data/1286681/000119312526062321/dpz-20251228.htm)
- **F5.** DPZ disclosed 3,901,019 DPC Dash shares at September 6, the same count shown after the prior sale. The December 18 closing quote was HK$34.56. The ECB cross is HK$8.3868 per euro divided by US$1.0704 per euro, or HK$7.83520179 per dollar. This gives a $17.207M stake. Subsequent small disposals remain possible at this ownership level. Estimated excess cash is $89.898M after the operating reserve and the dividend already owed to December 15 holders. The actual December cash balance and repurchases remain undisclosed. [Domino’s Q3 Form 10-Q, Notes 4–5 and cash flows](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) · [HKEX corporate shareholder disclosure, boxes 18–22](https://di.hkex.com.hk/di/NSForm2.aspx?ed=16%2F06%2F2025&fn=CS20250616E00293&lang=EN&sa1=cl&sa2=ns&sc=01405&sced=16%2F06%2F2025&scsd=16%2F06%2F2024&sd=16%2F06%2F2024&sid=431478&src=Main&tk=ds) · [HKEX December 18 Daily Quotations, stock 1405](https://www.hkex.com.hk/chi/stat/smstat/dayquot/d261218c.htm) · [ECB December 18 reference rates, USD and HKD rows](https://www.ecb.europa.eu/stats/exchange/eurofxref/shared/pdf/2026/12/20261218.pdf)

### What held up

**The moat and marginal return.** Papa Johns already operates regional dough and distribution centers. Its 2025 commissary adjusted EBITDA margin was 7.45% on segment sales including transfers. DPZ’s supply segment reported 10.71% on external sales under a different cost definition. These figures establish viable competing operations and give limited information about delivered costs. The barrier in M1 remains route density and the economics of switching from approved supplies and profit sharing. I retain it beyond P10 in A, B, C and E, conditional on those paths maintaining the network. DPZ’s historical core book ROIC was about 100% on $742.376M of average capital, which excludes franchisee investment. The 18.50% return on new capital is closer to the restaurant benchmark of 18.80% lease-adjusted after-tax ROIC and 22.92% normalized ten-year ROIC. Holding A’s terminal operating profit fixed, reducing `R` to `r` alone would lower its value by $27.54 per share through higher terminal reinvestment. D already uses `R = r` and keeps positive margins as depots resize. [Domino’s Franchise Disclosure Document, Items 7–8 and 19](https://storage.googleapis.com/franchiseindx_fdds/Food-Beverage/Domino%27s_2026_AZ7IKgbZ#page=1) · [Domino’s FY2025 Form 10-K, Items 1 and 7 and Notes 1 and 11](https://www.sec.gov/Archives/edgar/data/1286681/000119312526062321/dpz-20251228.htm) · [Papa Johns FY2025 Form 10-K, Note 22](https://www.sec.gov/Archives/edgar/data/901491/000162828026011965/R32.htm) · [Damodaran, January 2026 U.S. Return on Capital by Sector, Restaurant/Dining row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)

**Outcome boundaries and probabilities.** B requires incremental purchase occasions, C requires profitable new-city replication, D requires loss of domestic supply economics, E requires a master-franchise break and F requires a creditor-led restructuring. A covers ordinary compounding with the next downturn inside the path. Q3 ticket pressure and the smaller-format launch support testing both sides of U.S. demand. DPC’s China contract specifies 3% royalties plus opening and software fees, and DPC reported that renewal conditions for June 2027 had been met. That supports continued rights and leaves new-store returns uncertain. The portfolio’s approximately 3.34% modeled take includes fees and other countries. Public evidence supplies neither a separate, persistent marketplace profit loss at current route density nor a lasting dietary shift of comparable size. Both remain uncertainties within the existing paths. I found no material filing or announcement after the December 19 cutoff through retrieval on December 20. [Domino’s Q3 earnings release, U.S. and international results](https://ir.dominos.com/news-releases/news-release-details/dominos-pizzar-announces-third-quarter-2026-financial-results) · [DPC Dash FY2025 Annual Report, pp. 44–45](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0429/2026042902262.pdf#page=45) · [DPC Dash 2026 Interim Report, Note 1](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0924/2026092400307.pdf#page=51) · [Domino’s SEC filings](https://ir.dominos.com/financial-information/sec-filings) · [HKEX DPC Dash announcements](https://www1.hkexnews.hk/search/titlesearch.xhtml?category=0&lang=EN&market=SEHK&stockId=1000176932)

**P1 and the downturn.** The Q3 52-week run rate was $5,137.6M of revenue and $1,047.7M of EBIT. The corrected A forecast uses 15 days of FY2026 Q4 plus 350 days of FY2027. Its higher run rate comes from the holiday stub, more franchise stores and modeled recovery in realized tickets, partly offset by the smaller owned-store network. The FY2026 bridge implies 6.90% comparable normalized EBIT growth before isolating currency, somewhat above management’s mid-single-digit outlook. The gap rests on supply profitability and year-end mix. FY2027 guidance was unavailable, and the assumed rebound in ticket is a judgment given Q3 delivery comps of −0.3%, carryout comps of +1.0% and menu pricing of +1.2%. Every going concern keeps the P3 delivery volume shock of 13.9% before recovery, against the 12.6% industry delivery sales decline in the 2021–22 comparison. Positive parts of B and C offset some consolidated damage. [Domino’s October 13 call, CFO prepared remarks and Q&A](https://stockanalysis.com/stocks/dpz/transcripts/710470-q3-2026/) · [Domino’s Q3 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) · [Domino’s FY2022 Form 10-K, Industry and MD&A](https://www.sec.gov/Archives/edgar/data/1286681/000095017023006317/dpz-20230101.htm)

**Financing.** Gross financing debt of $4,907.354M divided by $697.906M of latest invested capital produces the 703.154% book `L`. The going concerns retain the evidence-based override of par note refinancing, asset-level lease funding and zero terminal net borrowing. The 5× modeled leverage trigger is a proxy. The indenture uses its own adjusted EBITDA and catch-up provisions. The company disclosed $90.7M of undiscounted future payments on uncommenced supply-chain leases. Their timing and operating-versus-financing mix are insufficiently detailed to add a separate debt or capex amount without risking duplication. The stipulated Gordon formula grows aggregate owner cash after P11. Keeping terminal interest dollars flat in isolation would add $11.20 per share in A, which shows the importance of the terminal funding convention. [Domino’s Q3 2026 Form 10-Q, Notes 6 and 8 and Liquidity](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) · [FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/1286681/000119312526062321/dpz-20251228.htm)

## Outside views

| View | Alignment with this run | Evidence check |
|---|---|---|
| **Sure Analysis, August 17, $475 fair value and $731 five-year price target.** | Fiscal 2026 EPS of $19.00 at 25× gives the current estimate. The 2031 target uses $29.23 EPS and 31M shares versus 33M in 2026. The five-year EPS approach has no explicit cash-flow discount rate. | The filings confirm substantial buybacks. The October outlook weakened the August growth premise, and buying back stock does not by itself increase total owner cash. The London Company’s fund note makes the stronger operating bull case through rival closures and store economics. Rival closures are filed, but franchise payback and relative delivered costs remain hard to verify. A and B already capture gains supported by profitable density and new occasions. [Sure Analysis, pp. 1–2](https://www.suredividend.com/wp-content/uploads/2026/08/DPZ-2026-08-17.pdf) · [The London Company, Why We Own, p. 4](https://www.westernsouthern.com/-/media/files/touchstone/fund-literature/mid-cap-fund-why-we-own.pdf#page=4) · [DPZ Q3 Form 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) |
| **Hedgeye’s short thesis and Ryan Canady’s December 15 sell case.** | Hedgeye’s June newsletter and September replay focus on promotional dependence. An October IRF digest attributes a $260–$270 near-term valuation to $19.99 of FY2027 EPS at 13–13.5×. Canady’s accessible summary gives an operating thesis. An explicit cash-flow discount rate and diluted share bridge are unavailable. | Management corroborated smaller baskets, more competitive promotions and pressure on openings. It reported company-wide U.S. order growth and +0.3% U.S. comps in Q3, which weakens the bearish inference from selected traffic and card measures. Papa Johns’s closures and aid show how the adverse feedback can work. The single-quarter DPZ evidence supports near-term ticket risk and the D pathway without establishing a second durable U.S. contraction. [Hedgeye, June 1 newsletter, DPZ section](https://app.hedgeye.com/samples/investing-ideas-newsletter.html) · [Hedgeye, September 2 replay, Restaurants](https://app.hedgeye.com/e/w2K/aks3-0/the-call-hedgeye-replay-09-02-2026) · [IRF, The Cut, Hedgeye digest](https://www.independentresearchforum.com/cut/239?search_cut=Reliance) · [Canady, Seeking Alpha, public summary](https://seekingalpha.com/article/4978085-dominos-pizza-order-counts-are-growing-but-franchisees-are-under-enormous-pressure-sell) · [DPZ Q3 management remarks](https://stockanalysis.com/stocks/dpz/transcripts/710470-q3-2026/) |
| **DCF cross-checks, $390.46 high view and roughly $170 low case.** | Intrinsic Alpha’s opened December 5 snapshot uses Q3 trailing cash flow, two stages, an 8.3% rate and 3.0% terminal growth. Its calculator describes an initial five-year stage and a fade through year 10. Exact diluted shares are unavailable. Fundamentalytics’s November 11 firm cash-flow model starts from $731M after stock pay and with after-tax interest added back, discounts at 8.5%, fades after five years to 2.5%, subtracts claims and reports roughly $270 central and $170 low. Its public methodology uses period diluted shares without a separate DCF share bridge. WallStreetZen’s older public snapshot gives $229.53 with insufficient inputs to align the estimate. | The filings support positive free cash flow but show its sensitivity to restricted-ad cash timing, capex and SBC. The higher DCF combines a lower rate, higher perpetual growth and a different cash-flow base. The low firm-value sensitivity has a similar magnitude to D but supplies no new operating cause. The model keeps the prescribed rate, fiscal stub and explicit reinvestment. [Intrinsic Alpha, DCF methodology and FAQ](https://intrinsicalpha.com/stocks/nasdaq/dpz/restaurants/dominos-pizza-inc-intrinsic-value/dcf) · [Fundamentalytics, valuation models and basis](https://fundamentalytics.com/stocks/dpz/) · [WallStreetZen, DCF valuation section](https://www.wallstreetzen.com/stocks/us/nasdaq/dpz) · [DPZ Q3 Form 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) |

## Corrections and schedules

Sales are shown in the order **owned stores / U.S. franchise fees / restricted advertising / external supply / international fees**. Cash costs are **U.S. / supply / international / corporate**, with advertising expense equal to advertising revenue and SBC and D&A shown separately. Closing liabilities equal closing assets less equity. Each row balances before rounding. The first period ends December 19, 2027.

| ID | P5 revenue | Gap to Research | P10 revenue | Gap to Research | P10 revenue growth | P10 EBIT margin |
|---|---:|---:|---:|---:|---:|---:|
| A | 6,227.1 | +3.8% | 7,491.2 | +5.5% | 3.47% | 20.41% |
| B | 6,833.6 | +6.8% | 8,928.4 | +7.6% | 3.86% | 21.36% |
| C | 6,272.0 | +4.5% | 7,596.7 | +5.5% | 3.52% | 21.25% |
| D | 5,190.1 | +3.8% | 5,650.5 | +2.7% | 2.84% | 18.14% |
| E | 6,140.7 | +4.1% | 7,408.7 | +5.8% | 3.48% | 19.66% |

All size gaps are within 25%. All P10 growth rates are within two points of their perpetual rates.

### A — Franchise Compounding

| P | Sales by segment | Revenue | Cash costs by segment | SBC / D&A | EBIT | Interest / tax / NI | Capex / change in WC / other | Net inv. | Net borrowing | Owner CF | PV | Closing assets / debt / equity |
|---:|---|---:|---|---|---:|---|---|---:|---:|---:|---:|---|
| 1 | 284.5 / 740.8 / 597.0 / 3330.6 / 379.2 | 5332.2 | 393.6 / 2950.8 / 50.2 / 124.1 | 46.3 / 87.6 | 1082.6 | 208.3 / 194.1 / 680.3 | 117.3 / -9.1 / 1.1 | 21.6 | -4.3 | 654.3 | 597.0 | 1348.4 / 4901.6 / -4148.6 |
| 2 | 290.7 / 769.3 / 620.0 / 3474.2 / 398.8 | 5553.0 | 404.7 / 3072.9 / 52.6 / 129.5 | 47.6 / 92.5 | 1133.1 | 229.2 / 200.7 / 703.3 | 117.6 / 3.6 / 1.1 | 29.8 | -4.3 | 669.1 | 557.0 | 1402.9 / 4897.3 / -4114.4 |
| 3 | 273.3 / 731.3 / 589.4 / 3405.9 / 405.3 | 5405.1 | 419.5 / 3045.1 / 57.1 / 131.6 | 49.0 / 96.9 | 1016.5 | 255.1 / 169.0 / 592.4 | 104.4 / -2.0 / 1.9 | 7.4 | -5.3 | 579.6 | 440.3 | 1396.0 / 4892.0 / -4101.7 |
| 4 | 297.7 / 806.1 / 649.7 / 3702.6 / 431.4 | 5887.4 | 428.7 / 3275.1 / 56.9 / 139.4 | 50.5 / 98.6 | 1188.5 | 270.0 / 203.9 / 714.6 | 124.4 / 7.5 / 0.6 | 34.0 | -4.0 | 676.6 | 468.9 | 1482.4 / 4888.0 / -4063.7 |
| 5 | 309.7 / 852.9 / 687.4 / 3919.7 / 457.6 | 6227.1 | 442.3 / 3452.8 / 59.9 / 146.2 | 51.9 / 102.9 | 1283.7 | 292.8 / 220.0 / 770.9 | 128.2 / 5.6 / 1.0 | 31.9 | -3.8 | 735.3 | 464.9 | 1551.9 / 4884.1 / -4028.1 |
| 6 | 316.8 / 886.3 / 714.3 / 4088.0 / 480.4 | 6485.9 | 455.9 / 3594.7 / 62.7 / 152.6 | 53.4 / 107.1 | 1345.1 | 304.2 / 231.1 / 809.8 | 131.3 / 4.2 / 1.2 | 29.7 | -3.7 | 776.4 | 448.0 | 1610.5 / 4880.4 / -3994.7 |
| 7 | 323.8 / 918.7 / 740.4 / 4253.3 / 502.8 | 6739.1 | 469.5 / 3734.3 / 65.6 / 179.4 | 55.0 / 111.1 | 1383.8 | 306.7 / 239.1 / 838.0 | 134.5 / 4.2 / 1.3 | 28.8 | -3.6 | 805.6 | 424.1 | 1667.6 / 4876.9 / -3962.3 |
| 8 | 330.9 / 950.9 / 766.4 / 4419.3 / 524.7 | 6992.3 | 483.6 / 3874.5 / 68.5 / 186.9 | 56.6 / 115.0 | 1440.9 | 306.5 / 251.8 / 882.5 | 180.9 / 4.1 / 1.3 | 71.3 | -0.9 | 810.3 | 389.2 | 1767.2 / 4875.9 / -3890.1 |
| 9 | 337.9 / 982.2 / 791.6 / 4582.6 / 545.9 | 7240.2 | 497.8 / 4012.6 / 71.5 / 194.5 | 58.2 / 125.6 | 1488.4 | 306.4 / 262.4 / 919.6 | 235.7 / 4.1 / 1.4 | 115.6 | 2.2 | 806.2 | 353.3 | 1910.5 / 4878.1 / -3776.7 |
| 10 | 345.0 / 1013.8 / 817.1 / 4748.5 / 566.8 | 7491.2 | 512.3 / 4153.0 / 74.6 / 202.4 | 59.9 / 143.0 | 1528.9 | 306.6 / 271.4 / 951.0 | 304.7 / 4.1 / 1.4 | 167.2 | 6.2 | 790.0 | 315.9 | 2105.8 / 4884.3 / -3615.7 |

### B — Solo Meals

| P | Sales by segment | Revenue | Cash costs by segment | SBC / D&A | EBIT | Interest / tax / NI | Capex / change in WC / other | Net inv. | Net borrowing | Owner CF | PV | Closing assets / debt / equity |
|---:|---|---:|---|---|---:|---|---|---:|---:|---:|---:|---|
| 1 | 286.9 / 745.6 / 600.8 / 3348.0 / 379.2 | 5360.5 | 402.9 / 2964.8 / 50.2 / 124.2 | 46.3 / 87.6 | 1083.6 | 208.3 / 194.3 / 681.0 | 124.7 / -8.8 / 1.0 | 29.2 | -4.3 | 647.5 | 590.8 | 1359.1 / 4901.7 / -4141.0 |
| 2 | 299.2 / 788.4 / 635.4 / 3554.5 / 398.8 | 5676.4 | 420.1 / 3137.7 / 52.6 / 130.3 | 47.6 / 94.0 | 1158.6 | 229.2 / 206.3 / 723.1 | 127.3 / 4.9 / 0.9 | 39.1 | -4.1 | 679.9 | 566.0 | 1433.6 / 4897.5 / -4097.8 |
| 3 | 287.9 / 767.0 / 618.2 / 3570.4 / 405.3 | 5648.8 | 440.9 / 3178.2 / 57.1 / 133.1 | 49.0 / 99.9 | 1072.4 | 255.1 / 181.4 / 635.9 | 115.1 / -0.2 / 1.7 | 16.6 | -5.0 | 614.2 | 466.5 | 1449.5 / 4892.5 / -4076.1 |
| 4 | 321.4 / 866.6 / 698.5 / 3987.8 / 431.4 | 6305.7 | 457.9 / 3505.4 / 56.9 / 142.0 | 50.5 / 103.0 | 1291.6 | 270.1 / 226.8 / 794.7 | 136.4 / 10.0 / 0.3 | 43.7 | -3.6 | 747.3 | 517.9 | 1565.4 / 4888.9 / -4028.8 |
| 5 | 343.1 / 941.0 / 758.4 / 4333.6 / 457.6 | 6833.6 | 477.7 / 3786.8 / 59.9 / 150.2 | 51.9 / 108.7 | 1440.2 | 292.8 / 254.7 / 892.6 | 141.1 / 8.2 / 0.6 | 41.3 | -3.4 | 847.9 | 536.2 | 1665.5 / 4885.4 / -3984.1 |
| 6 | 360.0 / 1002.4 / 807.9 / 4644.4 / 480.4 | 7295.1 | 497.7 / 4043.5 / 62.7 / 157.9 | 53.4 / 114.1 | 1557.9 | 304.3 / 278.3 / 975.3 | 138.5 / 7.2 / 0.8 | 32.4 | -3.2 | 939.7 | 542.2 | 1749.7 / 4882.2 / -3948.5 |
| 7 | 376.5 / 1062.4 / 856.2 / 4952.6 / 502.8 | 7750.6 | 517.9 / 4298.2 / 65.6 / 189.1 | 55.0 / 117.9 | 1650.8 | 306.8 / 298.4 / 1045.6 | 142.2 / 7.1 / 0.8 | 32.3 | -3.1 | 1010.2 | 531.8 | 1833.2 / 4879.1 / -3913.0 |
| 8 | 392.7 / 1118.9 / 901.8 / 5244.5 / 524.7 | 8182.5 | 538.0 / 4539.6 / 68.5 / 198.5 | 56.6 / 121.7 | 1757.9 | 306.6 / 322.2 / 1129.1 | 198.9 / 6.7 / 0.9 | 84.9 | 0.1 | 1044.3 | 501.6 | 1966.7 / 4879.2 / -3828.3 |
| 9 | 408.4 / 1172.2 / 944.7 / 5525.5 / 545.9 | 8596.7 | 558.1 / 4772.4 / 71.5 / 207.9 | 58.2 / 134.0 | 1849.8 | 306.6 / 342.6 / 1200.6 | 269.1 / 6.5 / 1.0 | 142.6 | 4.1 | 1062.1 | 465.5 | 2155.9 / 4883.3 / -3689.7 |
| 10 | 420.1 / 1212.1 / 976.9 / 5752.5 / 566.8 | 8928.4 | 576.5 / 4961.7 / 74.6 / 216.7 | 59.9 / 155.3 | 1906.9 | 306.9 / 355.2 / 1244.8 | 357.2 / 5.3 / 1.2 | 208.5 | 9.2 | 1045.4 | 418.0 | 2401.8 / 4892.4 / -3490.4 |

### C — Asian Buildout

| P | Sales by segment | Revenue | Cash costs by segment | SBC / D&A | EBIT | Interest / tax / NI | Capex / change in WC / other | Net inv. | Net borrowing | Owner CF | PV | Closing assets / debt / equity |
|---:|---|---:|---|---|---:|---|---|---:|---:|---:|---:|---|
| 1 | 284.5 / 740.8 / 597.0 / 3330.6 / 381.5 | 5334.5 | 393.6 / 2950.8 / 51.3 / 124.1 | 46.3 / 87.6 | 1083.7 | 208.3 / 197.8 / 677.6 | 119.3 / -9.0 / 1.0 | 23.6 | -4.3 | 649.6 | 592.7 | 1350.6 / 4901.6 / -4146.6 |
| 2 | 290.7 / 769.3 / 620.0 / 3474.2 / 407.5 | 5561.6 | 404.7 / 3072.9 / 55.1 / 129.9 | 47.6 / 92.9 | 1138.4 | 229.2 / 205.5 / 703.8 | 119.6 / 3.8 / 1.1 | 31.6 | -4.3 | 667.8 | 555.9 | 1407.4 / 4897.3 / -4110.6 |
| 3 | 273.3 / 731.3 / 589.4 / 3405.9 / 422.1 | 5421.9 | 419.5 / 3045.1 / 61.1 / 132.3 | 49.0 / 97.6 | 1027.8 | 255.1 / 174.6 / 598.1 | 106.4 / -1.7 / 1.9 | 9.0 | -5.3 | 583.8 | 443.5 | 1402.8 / 4892.0 / -4096.4 |
| 4 | 297.7 / 806.1 / 649.7 / 3702.6 / 460.4 | 5916.4 | 428.7 / 3275.1 / 62.8 / 140.6 | 50.5 / 99.6 | 1209.5 | 270.0 / 212.3 / 727.2 | 126.4 / 7.9 / 0.6 | 35.4 | -4.0 | 687.8 | 476.7 | 1491.7 / 4888.0 / -4057.0 |
| 5 | 309.7 / 852.9 / 687.4 / 3919.7 / 502.4 | 6272.0 | 442.3 / 3452.8 / 67.7 / 148.2 | 51.9 / 104.1 | 1317.4 | 292.8 / 231.6 / 793.1 | 130.2 / 6.1 / 1.0 | 33.2 | -3.8 | 756.1 | 478.1 | 1563.9 / 4884.2 / -4020.0 |
| 6 | 316.8 / 886.3 / 714.3 / 4088.0 / 541.0 | 6546.4 | 455.9 / 3594.7 / 71.7 / 155.4 | 53.4 / 108.5 | 1392.6 | 304.2 / 246.0 / 842.4 | 131.4 / 4.8 / 1.2 | 28.8 | -3.7 | 809.9 | 467.3 | 1623.0 / 4880.5 / -3987.5 |
| 7 | 323.8 / 918.7 / 740.4 / 4253.3 / 578.4 | 6814.6 | 469.5 / 3734.3 / 75.6 / 183.1 | 55.0 / 112.2 | 1444.4 | 306.7 / 257.1 / 880.6 | 134.6 / 4.6 / 1.2 | 28.2 | -3.6 | 848.8 | 446.8 | 1680.8 / 4876.9 / -3955.7 |
| 8 | 330.9 / 950.9 / 766.4 / 4419.3 / 612.9 | 7080.5 | 483.6 / 3874.5 / 79.6 / 191.4 | 56.6 / 115.9 | 1512.6 | 306.5 / 272.6 / 933.5 | 183.4 / 4.6 / 1.3 | 73.3 | -0.8 | 859.4 | 412.8 | 1783.6 / 4876.1 / -3881.6 |
| 9 | 337.9 / 982.2 / 791.6 / 4582.6 / 644.0 | 7338.4 | 497.8 / 4012.6 / 83.4 / 199.6 | 58.2 / 126.7 | 1568.5 | 306.4 / 285.2 / 976.8 | 241.5 / 4.4 / 1.3 | 120.6 | 2.6 | 858.8 | 376.4 | 1932.8 / 4878.7 / -3763.6 |
| 10 | 345.0 / 1013.8 / 817.1 / 4748.5 / 672.2 | 7596.7 | 512.3 / 4153.0 / 87.1 / 208.1 | 59.9 / 144.8 | 1614.4 | 306.6 / 295.6 / 1012.2 | 314.7 / 4.3 / 1.4 | 175.6 | 6.8 | 843.4 | 337.2 | 2137.2 / 4885.4 / -3594.7 |

### D — Network Erosion

| P | Sales by segment | Revenue | Cash costs by segment | SBC / D&A | EBIT | Interest / tax / NI | Capex / change in WC / other | Net inv. | Net borrowing | Owner CF | PV | Closing assets / debt / equity |
|---:|---|---:|---|---|---:|---|---|---:|---:|---:|---:|---|
| 1 | 277.1 / 727.3 / 586.1 / 3294.5 / 379.2 | 5264.3 | 392.4 / 2925.0 / 50.2 / 123.5 | 46.3 / 87.6 | 1053.1 | 211.8 / 186.8 / 654.5 | 115.2 / -9.9 / 1.2 | 18.9 | -4.5 | 631.2 | 575.9 | 1338.4 / 4901.4 / -4151.2 |
| 2 | 269.4 / 728.2 / 586.9 / 3332.3 / 398.8 | 5315.7 | 397.9 / 2965.4 / 52.6 / 127.9 | 47.6 / 92.2 | 1045.2 | 238.9 / 179.0 / 627.4 | 110.6 / 1.4 / 1.5 | 21.2 | -4.9 | 601.2 | 500.5 | 1365.7 / 4896.5 / -4125.0 |
| 3 | 243.4 / 669.4 / 539.5 / 3143.9 / 405.3 | 5001.5 | 408.3 / 2843.6 / 57.1 / 129.0 | 49.0 / 95.7 | 879.3 | 269.9 / 135.3 / 474.2 | 98.4 / -4.7 / 2.3 | 0.4 | -5.8 | 468.0 | 355.5 | 1332.9 / 4890.8 / -4118.9 |
| 4 | 252.1 / 699.3 / 563.6 / 3200.9 / 431.4 | 5147.3 | 409.7 / 2884.1 / 56.9 / 134.7 | 50.5 / 96.7 | 951.2 | 289.5 / 146.9 / 514.8 | 105.2 / 2.3 / 1.4 | 12.2 | -5.6 | 497.1 | 344.5 | 1359.5 / 4885.2 / -4101.8 |
| 5 | 251.2 / 704.3 / 567.7 / 3209.4 / 457.6 | 5190.1 | 416.0 / 2893.6 / 59.9 / 139.6 | 51.9 / 98.6 | 962.8 | 318.2 / 143.1 / 501.5 | 107.3 / 1.2 / 1.6 | 11.4 | -5.5 | 484.5 | 306.4 | 1374.9 / 4879.7 / -4084.3 |
| 6 | 247.3 / 705.4 / 568.5 / 3208.2 / 480.4 | 5209.9 | 422.2 / 2899.0 / 62.7 / 144.4 | 53.4 / 100.5 | 959.1 | 333.0 / 139.0 / 487.1 | 109.3 / 0.7 / 1.7 | 11.2 | -5.4 | 470.5 | 271.5 | 1387.9 / 4874.4 / -4067.7 |
| 7 | 244.3 / 712.7 / 574.4 / 3223.3 / 502.8 | 5257.5 | 426.9 / 2898.9 / 65.6 / 165.3 | 55.0 / 102.4 | 969.1 | 337.3 / 140.3 / 491.6 | 112.4 / 2.2 / 1.7 | 13.9 | -5.2 | 472.4 | 248.7 | 1405.7 / 4869.1 / -4048.6 |
| 8 | 242.0 / 724.6 / 584.0 / 3282.4 / 524.7 | 5357.6 | 432.1 / 2953.3 / 68.5 / 171.1 | 56.6 / 104.4 | 987.8 | 337.0 / 144.5 / 506.3 | 159.1 / 2.0 / 1.6 | 58.4 | -2.5 | 445.4 | 213.9 | 1475.1 / 4866.6 / -3987.6 |
| 9 | 240.0 / 740.0 / 596.4 / 3372.0 / 545.9 | 5494.2 | 437.7 / 3032.3 / 71.5 / 177.3 | 58.2 / 113.3 | 1007.5 | 336.8 / 148.9 / 521.7 | 210.7 / 2.7 / 1.6 | 101.7 | 0.5 | 420.6 | 184.3 | 1592.1 / 4867.1 / -3886.4 |
| 10 | 238.2 / 757.9 / 610.8 / 3476.9 / 566.8 | 5650.5 | 443.7 / 3123.9 / 74.6 / 183.9 | 59.9 / 128.8 | 1024.9 | 336.9 / 152.7 / 535.3 | 273.7 / 3.0 / 1.6 | 149.5 | 4.2 | 390.0 | 155.9 | 1759.2 / 4871.3 / -3741.1 |

### E — Master Retrenchment

| P | Sales by segment | Revenue | Cash costs by segment | SBC / D&A | EBIT | Interest / tax / NI | Capex / change in WC / other | Net inv. | Net borrowing | Owner CF | PV | Closing assets / debt / equity |
|---:|---|---:|---|---|---:|---|---|---:|---:|---:|---:|---|
| 1 | 284.5 / 740.8 / 597.0 / 3330.6 / 367.7 | 5320.6 | 393.6 / 2950.8 / 54.4 / 123.6 | 46.3 / 87.6 | 1067.4 | 209.6 / 190.4 / 667.3 | 119.2 / -9.5 / 1.1 | 23.2 | -4.3 | 639.8 | 583.7 | 1348.9 / 4901.6 / -4147.0 |
| 2 | 290.7 / 769.3 / 620.0 / 3474.2 / 363.1 | 5517.2 | 404.7 / 3072.9 / 58.3 / 128.1 | 47.6 / 92.9 | 1092.7 | 232.9 / 190.9 / 668.9 | 119.6 / 2.8 / 1.2 | 30.7 | -4.3 | 633.9 | 527.7 | 1402.1 / 4897.3 / -4112.0 |
| 3 | 273.3 / 731.3 / 589.4 / 3405.9 / 346.9 | 5346.7 | 419.5 / 3045.1 / 64.2 / 129.1 | 49.0 / 97.6 | 952.7 | 260.8 / 153.6 / 538.3 | 106.3 / -2.7 / 2.0 | 8.0 | -5.3 | 525.0 | 398.8 | 1393.8 / 4892.0 / -4098.7 |
| 4 | 297.7 / 806.1 / 649.7 / 3702.6 / 354.5 | 5810.5 | 428.7 / 3275.1 / 65.5 / 136.0 | 50.5 / 99.5 | 1105.4 | 277.5 / 183.8 / 644.1 | 126.3 / 6.9 / 0.7 | 34.4 | -4.0 | 605.8 | 419.8 | 1479.0 / 4888.0 / -4060.4 |
| 5 | 309.7 / 852.9 / 687.4 / 3919.7 / 371.2 | 6140.7 | 442.3 / 3452.8 / 65.4 / 142.4 | 51.9 / 104.1 | 1194.4 | 302.6 / 198.0 / 693.8 | 130.1 / 5.2 / 1.0 | 32.3 | -3.8 | 657.6 | 415.8 | 1548.1 / 4884.1 / -4024.2 |
| 6 | 316.8 / 886.3 / 714.3 / 4088.0 / 392.7 | 6398.1 | 455.9 / 3594.7 / 65.5 / 148.6 | 53.4 / 108.5 | 1257.2 | 315.4 / 209.1 / 732.8 | 131.3 / 4.2 / 1.2 | 28.2 | -3.7 | 700.8 | 404.3 | 1605.1 / 4880.4 / -3992.3 |
| 7 | 323.8 / 918.7 / 740.4 / 4253.3 / 416.4 | 6652.7 | 469.5 / 3734.3 / 65.7 / 175.1 | 55.0 / 112.2 | 1300.4 | 318.6 / 218.0 / 763.8 | 134.5 / 4.2 / 1.2 | 27.7 | -3.6 | 732.5 | 385.6 | 1661.2 / 4876.8 / -3957.1 |
| 8 | 330.9 / 950.9 / 766.4 / 4419.3 / 440.7 | 6908.3 | 483.6 / 3874.5 / 66.1 / 182.6 | 56.6 / 115.8 | 1362.7 | 318.4 / 231.8 / 812.5 | 178.2 / 4.2 / 1.3 | 67.9 | -1.1 | 743.5 | 357.1 | 1757.7 / 4875.7 / -3892.0 |
| 9 | 337.9 / 982.2 / 791.6 / 4582.6 / 465.0 | 7159.3 | 497.8 / 4012.6 / 66.5 / 190.3 | 58.2 / 125.8 | 1416.5 | 318.3 / 243.8 / 854.4 | 230.5 / 4.2 / 1.4 | 110.2 | 1.9 | 746.0 | 326.9 | 1895.9 / 4877.7 / -3783.7 |
| 10 | 345.0 / 1013.8 / 817.1 / 4748.5 / 484.3 | 7408.7 | 512.3 / 4153.0 / 69.4 / 198.0 | 59.9 / 142.4 | 1456.6 | 318.4 / 252.7 / 885.5 | 296.2 / 4.0 / 1.4 | 159.3 | 5.7 | 731.9 | 292.7 | 2083.2 / 4883.4 / -3630.1 |

### Terminal values and F recovery

A, B, C and E use `g = 2.60%` and `R = 18.50%`, reinvesting 14.05% of terminal NOPAT. D uses `g = 1.80%` and `R = 9.60%`, reinvesting 18.75%. All use zero terminal net borrowing.

| ID | P11 revenue | EBIT | Interest | NOPAT | Net income | Net investment | Owner CF | PV of P1–P10 | PV of terminal | Value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 7,686.0 | 1,568.6 | 306.9 | 1,220.4 | 981.6 | 171.5 | 810.1 | 4,458.6 | 4,627.3 | $278.78 |
| B | 9,160.6 | 1,956.4 | 307.4 | 1,522.1 | 1,282.9 | 213.9 | 1,069.0 | 5,136.4 | 6,106.2 | $344.19 |
| C | 7,794.2 | 1,656.3 | 307.0 | 1,282.0 | 1,044.4 | 180.2 | 864.2 | 4,587.4 | 4,936.4 | $292.06 |
| D | 5,752.3 | 1,043.4 | 337.1 | 811.7 | 549.5 | 152.2 | 397.3 | 3,157.1 | 2,036.5 | $160.75 |
| E | 7,601.3 | 1,494.5 | 318.8 | 1,162.7 | 914.7 | 163.4 | 751.3 | 4,112.6 | 4,291.5 | $258.11 |

**F — Creditor Restructuring.** The P2 waterfall is $4,687.500M of sale proceeds from $750M of stressed EBIT at 6.25×, plus $107.105M of excess assets and a $49.800M interest reserve, less $4,905.954M of financing claims and $210.000M of priority costs and working-capital cures. F5 improves the unfloored residual to **−$271.549M**, or **−$6.86 per share** discounted to the valuation date. Common recovery after the floor is **$0.00**. The 6.25× judgment is below the approximately 7.9× indicated by Yum’s Pizza Hut sales and reported 2025 division profit. Transaction perimeters, buyer conditions and the creditor timetable limit comparability. [Yum Q3 2026 earnings filing, Pizza Hut disposition note](https://www.sec.gov/Archives/edgar/data/1041061/000104106126000195/a8kex9919302026.htm) · [Yum FY2025 results, Pizza Hut Division](https://investors.yum.com/news-events/financial-releases/news-details/2026/Yum-Brands-Reports-Fourth-Quarter-and-Full-Year-2025-Results/default.aspx)

### Findings

Signed effects are the sequential changes in the weighted value calculated from displayed outcome cents.

| ID | Type | Finding and source | Disposition | Signed effect per share on the weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The 53-week anchor raised recurring forecasts for 52-week years. [Domino’s Q3 10-Q, Note 1](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) | Confirmed | −$13.53 |
| F2 | Calculation error | PowerShell rounded E’s support taper and positive capex convergence gaps through an integer overload. [Rebuild script, stage 2](C:/Users/Dylan/projects/company-reports/DPZ/DPZ-20261220T034640Z-d4b3/workings/03-refute-rebuild.ps1) | Confirmed | +$0.01 |
| F3 | Calculation error | The same Q4 capital pool had inconsistent software allocations across the cutoff. [Rebuild script, stage 3](C:/Users/Dylan/projects/company-reports/DPZ/DPZ-20261220T034640Z-d4b3/workings/03-refute-rebuild.ps1) | Confirmed | +$0.01 |
| F4 | Assumption | Eligible-profit sharing cushions separately identified depot costs and shares later savings. Effective exposure is estimated. [Domino’s FY2025 10-K, Notes 1 and 11](https://www.sec.gov/Archives/edgar/data/1286681/000119312526062321/dpz-20251228.htm) | Partly confirmed | +$0.18 |
| F5 | Assumption | A verified December close supersedes the September DPC Dash carrying mark. [HKEX 1405 closing row](https://www.hkex.com.hk/chi/stat/smstat/dayquot/d261218c.htm) · [ECB December 18 rates](https://www.ecb.europa.eu/stats/exchange/eurofxref/shared/pdf/2026/12/20261218.pdf) | Confirmed | +$0.06 |
| F6 | Assumption | A rival replicates basic commissary functions. Available disclosures leave relative delivered costs and perpetual marginal returns uncertain. [Papa Johns FY2025 10-K, Note 22](https://www.sec.gov/Archives/edgar/data/901491/000162828026011965/R32.htm) | Partly confirmed | |
| F7 | Assumption | China’s contract and renewal evidence do not warrant a lower portfolio royalty or a change in C or E. [DPC Dash FY2025 Annual Report, pp. 44–45](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0429/2026042902262.pdf#page=45) · [DPC Dash Interim Report, Note 1](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0924/2026092400307.pdf#page=51) | Rejected | |
| F8 | Assumption | Marketplace substitution and smaller meals create distinct risks and opportunities. Available data leave standalone cash-flow effects unmeasured. [DoorDash agreement](https://about.doordash.com/en-us/news/dominos-doordash-partnership) · [DPZ Q3 call, Q&A](https://stockanalysis.com/stocks/dpz/transcripts/710470-q3-2026/) | Partly confirmed | |
| F9 | Assumption | The July refinancing is material. Filed contractual provisions and current trading give insufficient evidence to raise default probability. [Domino’s Q3 10-Q, Liquidity and Note 6](https://www.sec.gov/Archives/edgar/data/1286681/000128668126000040/dpz-20260906.htm) | Rejected | |
| F10 | Outside discrepancy | The bull case identifies franchise advantages but its $475 estimate rests on EPS and a 25× multiple. Moderate thesis evidence and limited owner-cash-flow comparability. [Sure Analysis](https://www.suredividend.com/wp-content/uploads/2026/08/DPZ-2026-08-17.pdf) · [The London Company](https://www.westernsouthern.com/-/media/files/touchstone/fund-literature/mid-cap-fund-why-we-own.pdf#page=4) | Partly confirmed | |
| F11 | Outside discrepancy | The short and sell cases correctly flag ticket and franchise pressure. Reported order growth weakens the broad transaction-decline claim. Moderate near-term evidence and limited long-run profit evidence. [Hedgeye](https://app.hedgeye.com/samples/investing-ideas-newsletter.html) · [Canady](https://seekingalpha.com/article/4978085-dominos-pizza-order-counts-are-growing-but-franchisees-are-under-enormous-pressure-sell) | Partly confirmed | |
| F12 | Outside discrepancy | External DCFs use different cash bases, discount rates and terminal growth. Moderate transparency for disclosed inputs and limited evidence for alternative unit economics. [Intrinsic Alpha](https://intrinsicalpha.com/stocks/nasdaq/dpz/restaurants/dominos-pizza-inc-intrinsic-value/dcf) · [Fundamentalytics](https://fundamentalytics.com/stocks/dpz/) · [WallStreetZen](https://www.wallstreetzen.com/stocks/us/nasdaq/dpz) | Rejected | |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $292.40 | $278.78 |
| B | $359.59 | $344.19 |
| C | $305.96 | $292.06 |
| D | $170.83 | $160.75 |
| E | $271.31 | $258.11 |
| F | $0.00 | $0.00 |

### Consensus

The published FY2026–28 consensus inputs are revenue of $5,187M, $5,272M and $5,426M and net income of $636.8M, $667.2M and $694.4M. For P1 I added 15/119 of FY2026 Q4 and removed 14/112 of FY2027 Q4. For P2 I added 14/112 of FY2027 Q4 and removed 12/112 of FY2028 Q4. FY2028 Q4 is derived from the annual forecast less published Q1–Q3 forecasts. Quarterly and annual analyst panels can differ. Rebased EPS is rebased net income divided by this run’s fixed diluted shares, so it omits expected repurchase accretion. The weighted comparison includes F’s pre-sale trading on a diagnostic basis, using $4.8B of revenue in both years, $750M of stressed EBIT, the outstanding coupons plus the prorated July step-up, and the 22.2% tax assumption. Those operating estimates do not enter F’s recovery value. [MarketScreener, Domino’s Projected Income Statement, annual and quarterly estimates](https://www.marketscreener.com/quote/stock/DOMINO-S-PIZZA-INC-12338/finances/) · [S&P Global Market Intelligence via Simply Wall St, December 18 analyst snapshot](https://simplywall.st/stocks/us/consumer-services/nasdaq-dpz/dominos-pizza/future)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Rebased consensus | 5,277.3 | 667.7 | $20.25 |
| P1 | Probability-weighted model | 5,318.4 | 670.9 | $20.35 |
| P1 | A, Franchise Compounding | 5,332.2 | 680.3 | $20.63 |
| P2 | Rebased consensus | 5,454.6 | 697.5 | $21.15 |
| P2 | Probability-weighted model | 5,531.2 | 689.5 | $20.91 |
| P2 | A, Franchise Compounding | 5,553.0 | 703.3 | $21.33 |

The weighted gaps are small. By P2 the model has higher revenue and lower net income than consensus, reflecting the heavier refinancing cost and earnings drag in D, E and F. A’s EBIT is $46.2M above rebased P2 consensus EBIT, while its $229.2M interest expense is above the roughly $192M annual consensus interest line. The near-term comparison is a diagnostic.

### Sensitivities

All figures are dollars per share. The peak column shows the first period with the highest unrounded operating margin. The no-new-borrowing case retains par refinancing of existing notes.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | 324.29 | 244.61 | 278.29 | 285.60 (P6) |
| B | 403.60 | 299.70 | 343.65 | 346.77 (P9) |
| C | 340.46 | 255.74 | 291.56 | 293.86 (P9) |
| D | 176.31 | 147.59 | 160.27 | 181.92 (P1) |
| E | 300.23 | 226.49 | 257.61 | 268.03 (P1) |
| F | 0.00 | 0.00 | 0.00 | 0.00 |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.50 → 0.50 | $292.40 → $278.54 |
| F1 | B | 0.15 → 0.15 | $359.59 → $343.95 |
| F1 | C | 0.15 → 0.15 | $305.96 → $291.82 |
| F1 | D | 0.10 → 0.10 | $170.83 → $160.33 |
| F1 | E | 0.08 → 0.08 | $271.31 → $257.82 |
| F2 | A | 0.50 → 0.50 | $278.54 → $278.55 |
| F2 | B | 0.15 → 0.15 | $343.95 → $343.95, sub-cent gain |
| F2 | C | 0.15 → 0.15 | $291.82 → $291.83 |
| F2 | D | 0.10 → 0.10 | $160.33 → $160.32 |
| F2 | E | 0.08 → 0.08 | $257.82 → $257.87 |
| F3 | A | 0.50 → 0.50 | $278.55 → $278.56 |
| F3 | B | 0.15 → 0.15 | $343.95 → $343.96 |
| F3 | C | 0.15 → 0.15 | $291.83 → $291.84 |
| F3 | D | 0.10 → 0.10 | $160.32 → $160.33 |
| F3 | E | 0.08 → 0.08 | $257.87 → $257.88 |
| F4 | A | 0.50 → 0.50 | $278.56 → $278.72 |
| F4 | B | 0.15 → 0.15 | $343.96 → $344.13 |
| F4 | C | 0.15 → 0.15 | $291.84 → $292.00 |
| F4 | D | 0.10 → 0.10 | $160.33 → $160.68 |
| F4 | E | 0.08 → 0.08 | $257.88 → $258.04 |
| F5 | A | 0.50 → 0.50 | $278.72 → $278.78 |
| F5 | B | 0.15 → 0.15 | $344.13 → $344.19 |
| F5 | C | 0.15 → 0.15 | $292.00 → $292.06 |
| F5 | D | 0.10 → 0.10 | $160.68 → $160.75 |
| F5 | E | 0.08 → 0.08 | $258.04 → $258.11 |

**Weighted fair value is $271.55 per diluted share**, down $13.27 from $284.82. The probabilities sum to 1.00. The printed outcome values and the JSON each recompute to $271.55130 before rounding.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Franchise Compounding | 0.50 | $278.78 |
| B | Solo Meals | 0.15 | $344.19 |
| C | Asian Buildout | 0.15 | $292.06 |
| D | Network Erosion | 0.10 | $160.75 |
| E | Master Retrenchment | 0.08 | $258.11 |
| F | Creditor Restructuring | 0.02 | $0.00 |

```json
[
  {"name": "Franchise Compounding", "probability": 0.50, "fair_value": 278.78},
  {"name": "Solo Meals", "probability": 0.15, "fair_value": 344.19},
  {"name": "Asian Buildout", "probability": 0.15, "fair_value": 292.06},
  {"name": "Network Erosion", "probability": 0.10, "fair_value": 160.75},
  {"name": "Master Retrenchment", "probability": 0.08, "fair_value": 258.11},
  {"name": "Creditor Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```