# JFrog Ltd. refutation | December 4, 2026

## Findings

The independent rebuild reproduced all four published outcome values before corrections. Three calculation fixes and a revision to near-term selling and engineering costs reduce the weighted fair value from **$30.52 to $30.05 per ordinary share**. The four outcomes and their probabilities are unchanged. All external sources below were retrieved December 4, 2026.

### What held up

**The starting figures and discount rate reconcile.** FY2025 revenue of $531.840 million plus the difference between the two reported nine-month periods gives $642.225 million of trailing revenue. The September balance sheet gives $880.888 million of cash and short-term investments and no funded debt. The opening cash bridge gives $914.801 million of estimated December 4 liquidity and $843.700 million of going-concern excess assets after operating cash, the tax reserve and option exercise proceeds. The December balance is an estimate between reporting dates. Adding the filed options, unvested RSUs and acquisition shares to September ordinary shares outstanding gives 133.685092 million diluted shares. The October 30 basic count of 124.622515 million is consistent with retaining the September award snapshot. The latest verified official nominal 10-year par observation was 5.08% on December 3. Adding Damodaran’s December 1 adjusted-payout premium of 4.62% gives **r = 0.0970**. [JFrog FY2025 Form 10-K, statements of operations](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), [JFrog Q3 2026 Form 10-Q, cover, balance sheet, Note 11 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), [U.S. Treasury, December 2026 daily nominal par curve, 10-year column](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [Damodaran, December 1 implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

**The outcome distinctions survive.** A depends on customers paying JFrog to authorize releases across environments. B depends on repository renewals and selective attachment. C requires repeatable migrations to alternative repositories, and D requires a persistent trust failure that forces restructuring. Cloudsmith’s November 30 appointment of Datadog’s chief revenue officer to its board shows investment in enterprise sales. Its ConstructConnect case demonstrates an actual switch. Neither disclosure measures the rate of portfolio-wide displacement. I found no new issuer filing or release after the valuation date through the check on December 4 that establishes a new outcome or changes the probability rationale. A takeover remains possible, with no identified JFrog sale process. [Cloudsmith, November 30 board appointment](https://cloudsmith.com/company/press/cloudsmith-appoints-sean-walters-to-board-of-directors), [Cloudsmith and ConstructConnect, migration case](https://cloudsmith.com/customers/cloudsmith-and-constructconnect), [JFrog SEC filing index](https://investors.jfrog.com/financials/sec-filings/default.aspx?page=0), [JFrog investor releases](https://investors.jfrog.com/news/)

**The moat protects installed workflows.** OCI Distribution 1.1 allows registries to discover associated artifacts through referrers, and its conformance work expressly pursues portability. This weakens any claim of exclusivity over artifact formats. It does not remove the work of moving production permissions, replication, pipeline dependencies and release evidence. Cisco’s implementation describes those dependencies, and ConstructConnect’s migration shows they can be overcome. A’s 15% return on new capital therefore remains conditional on JFrog becoming the paid approval and evidence layer through period 20 and beyond. B and C use **R = r**. Damodaran’s 22.95% normalized software-sector ROIC bounds the A assumption, with an important limitation. It is a historical sector return, whereas A needs a future incremental return. JFrog’s own trailing operating ROIC was approximately −20% under the model’s capital definition. [OCI Distribution 1.1 release, referrers and associated artifacts](https://opencontainers.org/posts/blog/2024-03-13-image-and-distribution-1-1/), [OCI 2026 conformance redesign, portability](https://opencontainers.org/posts/blog/2026-04-04-distribution-spec-conformance/), [Cisco Artifactory deployment, architecture and provisioning](https://jfrog.com/usecase/first-5-million-hardest-cisco-went-0-to-5-million-artifacts/), [Damodaran, January 2026 U.S. Return on Capital by Sector, System and Application Software](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

**Revenue and terminal investment passed independent checks.** Period 1 covers the December 2026 stub and January 1 to December 4, 2027. The $184.081 million full-Q4 anchor is inside JFrog’s $183–185 million range. Period-1 revenue remains $818.573 million. Periods 5 and 10 are within 25% of research in each going concern. Final-period growth remains 4.56% in A, 4.09% in B and 3.64% in C against 2.75% perpetual growth. The terminal investment calculations use \(g/R\) times terminal NOPAT. The downside unwind of deferred revenue produces owner contributions in C in periods 2–5 after correction. These are discounted at the common rate with no share issuance. [JFrog Q3 2026 results, Q4 and FY2026 outlook](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm), [Independent PowerShell rebuild](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261204T205447Z-3282/workings/03-refute-recompute.ps1)

| ID | P5 revenue vs. research | P10 revenue vs. research | Terminal NOPAT | \(g/R\) | Terminal net investment |
|---|---:|---:|---:|---:|---:|
| A | $1,745.51m vs. $1,900m | $3,588.86m vs. $4,060m | $1,792.94m | 18.33% | $328.71m |
| B | $1,361.64m vs. $1,400m | $1,879.99m vs. $2,090m | $292.18m | 28.35% | $82.84m |
| C | $839.57m vs. $840m | $729.59m vs. $690m | $83.48m | 28.35% | $23.67m |

A’s incremental EBIT margin is 32.9% from periods 5 to 10 and 31.3% from periods 15 to 20. B’s is 36.8% from periods 5 to 10, relying particularly on SBC falling from 17.7% to 13.0% of revenue. Those are demanding forecasts. The conditions doing the work are recurring purchases from existing organizations, spending growth below revenue growth, and fewer incremental commissions and subsidies as the business matures. C’s EBIT rises as revenue falls between periods 5 and 10 because it sheds costs, the largest migration wave ends, and the remaining buyers use the more complex deployments. It retains a higher hosted cost per dollar of revenue than B. The frozen-ratio tests use A period 15, B period 7 and C period 8. [JFrog Q3 2026 Form 10-Q, Item 2, expense bridges](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), [Independent results and sensitivity checks](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261204T205447Z-3282/workings/03-refute-recompute-results.txt)

### What failed

- **Period-1 operating cash was set before applying the stub costs.** The code used eight weeks of operating expenses under the standard cost ratios, then changed the December stub expenses without updating the reserve. Applying the same rule to the final expense schedule shifts cash investment from period 2 into period 1 and lowers weighted value by $0.000206 per share. [Prior model and independent reproduction](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261204T205447Z-3282/workings/03-refute-recompute.ps1)
- **The legacy intangible schedule used a 365-day denominator for 2028.** The December 4 cut falls after 339 days in 2028, leaving 27 days to carry into period 3. I allocated the filed $9.733 million 2028 charge over 366 days. The changes in timing offset to less than $0.000001 per weighted share. [JFrog Q3 2026 Form 10-Q, Note 8, future amortization](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm)
- **A’s five-year amortization assumption was implemented as declining balance.** Charging 20% of opening book value leaves about 33% of an individual purchase unamortized after five years. I charged each purchase over five years on a straight-line basis, starting the following period. This preserves purchase timing and spend, follows the stated useful-life assumption and matches JFrog’s accounting method. A’s terminal operating margin becomes 28.24%, and the weighted value falls $0.007003 per share. [JFrog FY2025 Form 10-K, Note 2, Intangible Assets, and Note 9, Qwak](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm)
- **Early expense leverage was too fast.** The outside earnings comparison prompted an adjusted-basis bridge back to the issuer’s filings. The original first period implied about **27.4% adjusted operating margin**, above Q3’s 22.7%, the Q4 guidance midpoint of 20.2% and the 21–23% FY2027 long-range target in the May deck. The Q3 reconciliation shows selling expense of $47.922 million and engineering expense of $44.493 million on the company-adjusted basis, or **26.75% and 24.83% of sales**. The original FY2027 build used 23.5% and 22.9%. I reset those two ratios to **26.0% and 23.9%**, allowing some leverage as revenue grows. I also solved for the Q4 stub selling ratio, approximately 28.0%, using management’s $37.2 million adjusted operating income midpoint, the other modeled costs and organic depreciation of 0.5% of Q4 revenue. The additional expense tapers through periods 1–4 into the existing period-5 drivers. Revised first-period adjusted operating margin is **23.9%**. GAAP-style operating income falls from $35.93 million to $7.43 million, and normalized net income falls to a loss of $2.39 million. The remaining improvement over the Q3 adjusted margin comes from modest selling and engineering leverage and the modeled delivery-cost mix. This finding reduces weighted value by **$0.461245 per share**. [JFrog Q3 2026 earnings release, line-item non-GAAP reconciliations and Q4 outlook](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm), [JFrog May 2026 investor presentation, p. 49, long-term target model](https://s21.q4cdn.com/528621000/files/doc_financials/2026/q1/IR_May2026_FINAL.pdf#page=49)

### Outside views and consensus

For company facts I ranked issuer filings and original Treasury data first. I used management’s adjusted reconciliation as the bridge between cash expense projections and reported performance. For investment views, the original EHS Investments interview provides more detail than reported sell-side rating actions. MarketScreener and S&P Global’s published consensus are useful for fiscal-period estimates. Morningstar’s quantitative report is a published statistical estimate with limited transparency into the company-specific assumptions. News and AI summaries supplied leads.

- **EHS Investments, January 2026.** The manager gave a $78 DCF target based on a view that Security Core and AI usage would accelerate growth and cash generation. The interview describes CY2026 FCF multiples but does not publish its cash-flow treatment of SBC, diluted share base, discount rate or explicit horizon. The early-2026 valuation date also predates several quarterly reports. The economic argument is substantive. It is represented in A and in near-term hosted demand across all going concerns. JFrog’s trailing CFO less capex was $207.38 million, while charging the filed $161.94 million of SBC leaves $45.44 million before further owner-cash-flow normalizations. That illustrates why an unbridged FCF comparison can be misleading. The difference in valuations remains unresolved on a common basis. [Hedge Fund Alpha interview with Eric Su, SEC-filed exhibit, pp. 41–43](https://www.sec.gov/Archives/edgar/data/2098601/000092189526000101/ex991dfan14a14520002_012026.pdf#page=43), [JFrog Q3 2026 Form 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm)
- **Reported sell-side views.** The November actions span KeyBanc Overweight, Morgan Stanley Equal-Weight and Piper Sandler Neutral. The public summaries emphasize cloud commitment conversion and AI-generated binary volumes, with competing infrastructure vendors and execution risk on the other side. The reported targets are 12-month equity prices. The summaries do not provide matched share counts, owner cash flows, forecast lengths or discount rates. The underlying growth claims are tested using issuer contracts and customer adoption. A larger commitment demonstrates spending over its term and does not isolate recurring governance revenue. [Aries, JFrog analyst actions and thesis summaries](https://www.aries.com/us/en/stocks/FROG/analysts), [JFrog Q3 2026 call, analyst Q&A and customer commitments](https://s21.q4cdn.com/528621000/files/content_files/JFrog-Third-Quarter-2026-Financial-Results-Conference-Call_Transcript_Corrected.pdf)
- **Morningstar Quantitative Equity Research, November 6.** The report published fair value of $77.79 and a quantitative moat rating of None. Its disclosures identify the estimate and moat rating as statistical outputs, with the valuation input dated November 3. There is no JFrog-specific cash-flow, share-count, horizon or hurdle-rate bridge. The moat assessment challenges an unconditional premium. This model assigns a premium return only in A and retains the independently documented workflow switching costs. [Morningstar quantitative report, pp. 1 and 6, Valuation and Methodology](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/quantitative/79508434802207.pdf?_t=1793949663#page=1)
- **Consensus earnings.** I used the MarketScreener *Financial Data* annual and quarterly tables carrying the November 5 actual results. They show FY2026–28 revenue of $681.5 million, $819.2 million and $973.1 million and net income of −$12.65 million, −$12.51 million and $21.87 million. An older calendar snapshot omits the latest quarter’s actuals, so I excluded it. The revenue and earnings series below retain the fiscal-year totals and add or remove 27/92 of the applicable Q4 estimate. FY2028 Q4 is the annual forecast less the first three published quarters, yielding $266.3 million revenue and $6.57 million net income. EPS is net income divided by 133.685092 million shares throughout. D supplies a recovery value but no pre-distress earnings schedule. The weighted figures therefore show both the A–C contribution to the full probability distribution and the normalized mean conditional on the going concerns. [MarketScreener, Forecast Income Statement, annual and quarterly](https://www.marketscreener.com/quote/stock/JFROG-LTD-112440355/finances/), [MarketScreener, older calendar snapshot, quarterly results](https://www.marketscreener.com/quote/stock/JFROG-LTD-112440355/calendar/), [Consensus rebase calculation](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261204T205447Z-3282/workings/03-refute-consensus.ps1)

The earnings gap is consensus minus B. The scale term uses B’s net margin. MarketScreener’s EBIT series is adjusted, as shown by FY2025 EBIT of $92.06 million versus a filed GAAP operating loss of $91.853 million. Its net-income history follows the filed bottom line. Forecast SBC, investment income and adjustments needed to bridge that bottom line to the model’s normalized net income are not separately published. The model removes treasury income, which was $8.091 million net of other items in reported Q3 2026, but that actual does not establish the consensus forecast amount. The separate **basis and margin effects are not computable**. The combined residual can be computed and is shown in the gaps table. Adjusted consensus EBIT for period 1 is $173.61 million, or 21.45% of its rebased revenue, versus $195.58 million and 23.89% for the corrected model on the comparable adjusted basis. That remaining difference is a forecast disagreement. The near-term adjustment above uses the company’s cost disclosures and guidance. [MarketScreener, EBIT, EBT and net-income rows](https://www.marketscreener.com/quote/stock/JFROG-LTD-112440355/finances/), [JFrog FY2025 10-K, statements of operations](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), [JFrog Q3 2026 Form 10-Q, statement of operations and interest discussion](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm)

## Corrections and revised schedules

The corrected runs retain revenue, capex, net borrowing and the contract-acquisition investment drivers. The affected operating and balance-sheet lines are below, in USD millions. Each balance sheet balances before rounding. D’s recovery waterfall is unchanged.

### A — Release Governance Standard

| P | EBIT | Tax | NI | D&A | WC investment | Owner CF | Assets / liabilities / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.43 | 9.82 | −2.39 | 15.73 | −52.94 | 36.74 | 923.85 / 766.52 / 157.33 |
| 2 | 42.68 | 11.84 | 30.84 | 18.09 | −65.75 | 78.54 | 985.57 / 875.93 / 109.64 |
| 3 | 95.08 | 14.31 | 80.77 | 16.73 | −79.16 | 126.34 | 1,073.54 / 1,009.47 / 64.07 |
| 4 | 167.77 | 22.04 | 145.73 | 16.31 | −95.21 | 195.71 | 1,185.04 / 1,170.95 / 14.09 |
| 5 | 259.03 | 37.74 | 221.29 | 21.45 | −113.94 | 281.62 | 1,336.20 / 1,382.44 / −46.24 |
| 6 | 336.91 | 64.52 | 272.39 | 27.76 | −101.25 | 326.62 | 1,483.63 / 1,584.10 / −100.47 |
| 7 | 433.10 | 82.94 | 350.16 | 34.66 | −110.54 | 411.09 | 1,643.01 / 1,804.41 / −161.41 |
| 8 | 550.44 | 105.41 | 445.03 | 42.29 | −120.49 | 513.11 | 1,815.26 / 2,044.74 / −229.48 |
| 9 | 693.40 | 132.79 | 560.62 | 49.59 | −131.13 | 635.17 | 2,002.46 / 2,306.49 / −304.03 |
| 10 | 864.75 | 165.60 | 699.15 | 57.65 | −142.48 | 780.52 | 2,205.75 / 2,591.15 / −385.40 |
| 11 | 980.12 | 187.69 | 792.43 | 66.04 | −117.85 | 851.40 | 2,395.92 / 2,840.29 / −444.37 |
| 12 | 1,107.88 | 212.16 | 895.72 | 74.30 | −122.76 | 958.22 | 2,595.35 / 3,102.22 / −506.88 |
| 13 | 1,248.87 | 239.16 | 1,009.72 | 82.56 | −127.79 | 1,075.45 | 2,804.91 / 3,377.52 / −572.61 |
| 14 | 1,404.06 | 268.88 | 1,135.18 | 90.90 | −132.95 | 1,203.93 | 3,025.40 / 3,666.76 / −641.36 |
| 15 | 1,574.50 | 301.52 | 1,272.98 | 99.36 | −138.22 | 1,344.54 | 3,257.62 / 3,970.53 / −712.91 |
| 16 | 1,684.23 | 322.53 | 1,361.70 | 107.59 | −86.24 | 1,397.40 | 3,428.72 / 4,177.33 / −748.61 |
| 17 | 1,799.80 | 344.66 | 1,455.14 | 115.23 | −85.98 | 1,491.91 | 3,601.97 / 4,387.35 / −785.38 |
| 18 | 1,921.28 | 367.92 | 1,553.35 | 122.43 | −85.63 | 1,590.63 | 3,777.94 / 4,600.60 / −822.66 |
| 19 | 2,048.77 | 392.34 | 1,656.43 | 129.30 | −85.19 | 1,693.76 | 3,957.10 / 4,817.09 / −859.99 |
| 20 | 2,158.26 | 413.31 | 1,744.95 | 135.70 | −59.51 | 1,765.70 | 4,102.71 / 4,983.45 / −880.74 |

### B — Embedded Artifact Platform

| P | EBIT | Tax | NI | D&A | WC investment | Owner CF | Assets / liabilities / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.43 | 9.82 | −2.39 | 15.73 | −52.94 | 36.74 | 923.85 / 766.52 / 157.33 |
| 2 | 33.30 | 11.16 | 22.14 | 17.84 | −32.77 | 47.32 | 953.98 / 821.83 / 132.15 |
| 3 | 68.40 | 12.68 | 55.72 | 15.73 | −34.99 | 78.23 | 992.21 / 882.56 / 109.65 |
| 4 | 113.40 | 14.40 | 99.00 | 12.79 | −37.45 | 118.01 | 1,039.74 / 949.09 / 90.65 |
| 5 | 160.92 | 22.13 | 138.79 | 14.50 | −39.79 | 158.59 | 1,096.17 / 1,025.31 / 70.85 |
| 6 | 198.17 | 29.89 | 168.28 | 16.44 | −10.46 | 164.45 | 1,150.37 / 1,075.69 / 74.69 |
| 7 | 241.45 | 46.24 | 195.21 | 18.13 | −7.65 | 188.98 | 1,206.07 / 1,125.15 / 80.93 |
| 8 | 276.31 | 52.91 | 223.40 | 19.68 | −10.79 | 225.31 | 1,242.55 / 1,163.54 / 79.01 |
| 9 | 314.63 | 60.25 | 254.38 | 21.16 | −9.98 | 255.78 | 1,279.30 / 1,201.69 / 77.61 |
| 10 | 351.72 | 67.35 | 284.36 | 22.55 | −1.50 | 280.43 | 1,303.53 / 1,221.99 / 81.54 |

### C — Portable Artifact Repositories

| P | EBIT | Tax | NI | D&A | WC investment | Owner CF | Assets / liabilities / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.43 | 9.82 | −2.39 | 15.73 | −52.94 | 36.74 | 923.85 / 766.52 / 157.33 |
| 2 | 16.17 | 10.30 | 5.86 | 17.64 | 24.53 | −15.87 | 922.19 / 743.12 / 179.07 |
| 3 | 27.74 | 10.82 | 16.92 | 14.97 | 27.82 | −11.02 | 923.32 / 716.32 / 207.00 |
| 4 | 37.78 | 10.43 | 27.35 | 10.97 | 53.14 | −20.16 | 889.86 / 635.34 / 254.52 |
| 5 | 39.73 | 10.07 | 29.65 | 11.07 | 49.25 | −13.62 | 857.34 / 559.55 / 297.79 |
| 6 | 39.69 | 9.45 | 30.24 | 11.13 | 34.40 | 6.07 | 815.44 / 493.48 / 321.96 |
| 7 | 39.88 | 8.88 | 31.00 | 10.88 | 30.53 | 10.29 | 777.17 / 434.50 / 342.67 |
| 8 | 40.21 | 8.36 | 31.84 | 10.46 | 27.18 | 13.94 | 750.93 / 390.35 / 360.57 |
| 9 | 68.84 | 9.47 | 59.38 | 10.05 | 4.13 | 58.32 | 741.78 / 380.15 / 361.63 |
| 10 | 100.49 | 13.82 | 86.67 | 9.83 | 1.82 | 85.86 | 741.82 / 379.38 / 362.44 |

### Findings

Effects are signed dollars per weighted share, computed before rounding. Rejected rows record the challenge without applying it.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The period-1 operating cash reserve omitted the final December stub costs. [Independent reproduction](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261204T205447Z-3282/workings/03-refute-recompute-results.txt) | Confirmed, applied | −$0.000206 |
| F2 | Calculation error | The legacy intangible schedule allocated calendar 2028 over 365 days. [JFrog Q3 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm) | Confirmed, applied | −$0.00000034 |
| F3 | Calculation error | A’s declining-balance charge failed to implement the stated five-year acquired-technology life. [JFrog FY2025 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm) | Confirmed, applied | −$0.007003 |
| F4 | Assumption | Early selling and engineering ratios assumed materially more leverage than the filing’s run rate and the company’s Q4 adjusted guidance support. [JFrog Q3 earnings release, expense reconciliation and outlook](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm) | Partly confirmed, applied | −$0.461245 |
| F5 | Assumption | The November expansion of Cloudsmith’s enterprise sales effort raises the displacement question but supplies no measured change in the migration rate already represented in C. [Cloudsmith board appointment](https://cloudsmith.com/company/press/cloudsmith-appoints-sean-walters-to-board-of-directors) | Rejected | $0.00 |
| F6 | Outside discrepancy | EHS Investments’ dated buy-side DCF gives $78 and emphasizes AI and security monetization without publishing its owner-cash-flow or discount-rate bridge. [Original interview, SEC-filed exhibit](https://www.sec.gov/Archives/edgar/data/2098601/000092189526000101/ex991dfan14a14520002_012026.pdf#page=43) | Rejected | $0.00 |
| F7 | Outside discrepancy | Reported sell-side targets on Aries use a 12-month price horizon with insufficient published inputs to compare with this run’s owner DCF. [Aries, broker actions and summaries](https://www.aries.com/us/en/stocks/FROG/analysts) | Rejected | $0.00 |
| F8 | Outside discrepancy | Morningstar’s quantitative report assigns no moat and $77.79 fair value, while the customer evidence supports installed-workflow captivity under specified outcomes. [Morningstar quantitative report, Valuation and Methodology](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/quantitative/79508434802207.pdf?_t=1793949663#page=1) | Rejected | $0.00 |
| F9 | Outside discrepancy | MarketScreener’s rebased aggregator consensus has lower net income than corrected B in both periods, with incomplete disclosure of the forecast accounting bridge. [MarketScreener, annual and quarterly income statement estimates](https://www.marketscreener.com/quote/stock/JFROG-LTD-112440355/finances/) | Rejected | $0.00 |

### Workings

These are the published model values and the independent reproduction **before** applying findings. The final outcome table contains the values after corrections.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A | $67.8391 | $67.8391 |
| B | $21.9768 | $21.9768 |
| C | $9.8187 | $9.8187 |
| D | $0.0000 | $0.0000 |

### Consensus

Revenue and net income are USD millions. EPS is USD per ordinary share. The 95% subtotal is the contribution from A–C at their original weights. An unconditional earnings forecast including D is not computable from the recovery-only outcome.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 809.22 | −12.85 | −0.0961 |
| 1 | Model probability-weighted subtotal, 95% | 777.64 | −2.27 | −0.0170 |
| 1 | Model weighted conditional on a going concern | 818.57 | −2.39 | −0.0179 |
| 1 | B, most likely outcome | 818.57 | −2.39 | −0.0179 |
| 2 | Rebased consensus | 959.10 | 18.17 | 0.1359 |
| 2 | Model probability-weighted subtotal, 95% | 886.93 | 20.77 | 0.1554 |
| 2 | Model weighted conditional on a going concern | 933.61 | 21.86 | 0.1635 |
| 2 | B, most likely outcome | 929.92 | 22.14 | 0.1656 |

### Gaps

USD millions. The EPS denominator is held equal, so share count contributes zero to the net-income gap. Basis plus margin is the arithmetic remainder after scale.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | −10.459 | Not computable from published forecast components | +0.027 | Not separately computable. Basis plus margin is −10.487. |
| 2 | −3.973 | Not computable from published forecast components | +0.695 | Not separately computable. Basis plus margin is −4.668. |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $81.65 | $56.79 | $67.30 | $66.46 |
| B | $23.85 | $19.61 | $21.49 | $19.53 |
| C | $9.97 | $8.88 | $9.36 | $7.68 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Release Governance Standard | 0.25 | $67.30 |
| B | Embedded Artifact Platform | 0.55 | $21.49 |
| C | Portable Artifact Repositories | 0.15 | $9.36 |
| D | Trust Failure Restructuring | 0.05 | $0.00 |

**Weighted fair value is $30.05 per ordinary share.** The probabilities sum to 1.00 in permitted steps. Multiplying the displayed prices by their weights gives $30.04850, which rounds to $30.05. The unrounded model gives $30.05135660 and rounds to the same cent. The final JSON was round-trip parsed and checked against the table. [Independent recomputation and JSON check](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261204T205447Z-3282/workings/03-refute-recompute-results.txt)

### Change log

The cent-level display hides the sub-cent effects in F1 and F2. The findings table and calculation results retain those effects.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.25 → 0.25 | $67.84 → $67.84 |
| F1 | B | 0.55 → 0.55 | $21.98 → $21.98 |
| F1 | C | 0.15 → 0.15 | $9.82 → $9.82 |
| F2 | A | 0.25 → 0.25 | $67.84 → $67.84 |
| F3 | A | 0.25 → 0.25 | $67.84 → $67.81 |
| F4 | A | 0.25 → 0.25 | $67.81 → $67.30 |
| F4 | B | 0.55 → 0.55 | $21.98 → $21.49 |
| F4 | C | 0.15 → 0.15 | $9.82 → $9.36 |

```json
[
  {"name": "Release Governance Standard", "probability": 0.25, "fair_value": 67.30},
  {"name": "Embedded Artifact Platform", "probability": 0.55, "fair_value": 21.49},
  {"name": "Portable Artifact Repositories", "probability": 0.15, "fair_value": 9.36},
  {"name": "Trust Failure Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```