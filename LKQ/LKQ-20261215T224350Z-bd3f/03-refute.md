# LKQ refutation | December 15, 2026

The corrected probability-weighted fair value is **$32.26 per Nasdaq LKQ common share**, up from $31.55. I reproduced all eight original values before applying two calculation fixes, two operating and terminal corrections, and the confirmed sale of LKQ’s Romanian business. The outcome probabilities still sum to 1.00. All sources below were retrieved December 15, 2026.

## Findings

### Independent challenge

**F1 · Depreciation in merchandise costs.** The model started with reported gross margins and then deducted total D&A. LKQ’s nine-month filing reports $305 million of total D&A and $268 million on the standalone income-statement line. Restructuring expense included another $4 million of D&A, leaving **$33 million already in cost of goods sold**. I removed that amount from the cash cost base before deducting total D&A. The filing does not give the split by segment. I allocated it using the filed PP&E balances of $649 million, $624 million and $123 million, then scaled it to each segment’s sales. Reported cost of goods sold remains the basis for inventory and supplier days. [LKQ September 2026 Form 10-Q, income statement and Notes 8 and 18](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm)

**F2 · Product mix.** North America and Specialty had starting product weights and distinct growth rates, but the forecast reset those weights annually. I rolled each product group forward at its stated rate and summed the groups before applying the cycle. In C, the shrinking collision business carries progressively less weight. In E, expanded insurer adoption has the opposite effect. The initial mix and unit drivers are judgments from the model. The compounding error is reproducible from those inputs. [LKQ September 2026 Form 10-Q, Note 18 and segment MD&A](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [Original model drivers](C:/Users/Dylan/projects/company-reports/LKQ/LKQ-20261215T224350Z-bd3f/workings/02-model-assumptions.md)

**F3 · Finance-lease investment.** The model included finance leases in debt and their amortization in D&A, but capex covered cash purchases only. LKQ acquired $31 million of assets through finance leases in FY2025 and $49 million in each of FY2024 and FY2023. I use the latest $31 million divided by the $13,381 million original forecast sales base, or **0.232% of sales**, as additional economic capex. That charge follows the retained operations through both segment exits. As the forecasts mature, some of this physical investment displaces the separate provision for renewal of customer books, parts rights and small operators. The existing debt-share rule funds total net investment. Operating rentals stay in operating expense. [LKQ FY2025 Form 10-K, Note 21, lease expense and supplemental cash-flow tables](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000012/lkq-20251231.htm)

**F4 · Terminal return on new capital.** Pooled salvage inventory and delivery routes give LKQ a credible operating advantage in North American salvage and alternative collision. A rival needs donor stock, inventory data and enough nearby orders to deliver uncommon parts economically. Copart identifies LKQ’s national scale, while Fenix’s expansion and access to shared procurement channels show how competitors can build or buy around parts of the barrier. The sources give no comparable delivered-cost or retention series, no dedicated salvage return and no evidence that the qualifying business is large enough to support an 11% group incremental return. LKQ’s reported book-capital return proxy was approximately 7.5% in FY2025 and 5.0% over the latest twelve months. AutoZone’s cited 35.8% is a historical, rent-capitalized return from a retail and commercial parts business with payables equal to 111.1% of inventory. I set **\(R=r=9.46\%\)** across the going concerns, with **21.14% of terminal-year NOPAT** reinvested at 2% growth. The cost and competitive assumptions continue to determine operating margins. [LKQ FY2025 Form 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000012/lkq-20251231.htm) · [LKQ September 2026 Form 10-Q, Note 18, segment assets](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [Copart FY2026 Form 10-K, Item 1, Competition](https://www.sec.gov/Archives/edgar/data/900075/000119312526405731/cprt-20260731.htm) · [Fenix Parts growth timeline](https://fenixparts.com/growth-timeline/) · [AutoZone FY2026 Form 10-K, Item 7, adjusted return and operating metrics](https://www.sec.gov/Archives/edgar/data/866787/000110465926118791/azo-20260829x10k.htm)

**Outcome challenge.** A requires shops to return after service improves. B requires the shops to keep buying elsewhere after service improves. LKQ’s pre-ERP weakness and Autodoc’s growth support B. Commercial demand at Genuine Parts and a named repair program support A. C turns on OEM-controlled fitment and procurement restricting eligible parts, while E turns on additional insurers or repair networks adopting certified alternatives. Both mechanisms are observable in parts policies and collision data. The stock and routing advantage can fail in C even if Europe recovers. D, F and H require different transactions, and G requires loss of credit access. The classification order G/F/H/D/C/E/B/A handles overlap. It gives precedence to the event that changes ownership or the operating perimeter when more than one development occurs. Joint operating stresses remain possible, but I found no evidence that supports a separate probability for one. The review suspension and November leadership changes support keeping the existing transaction probabilities. No post-valuation-date release was available as of the December 15 review. [LKQ September 2026 Form 10-Q, MD&A and subsequent events](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [LKQ FY2025 Form 10-K, Europe MD&A](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000012/lkq-20251231.htm) · [Genuine Parts Q3 2026, International Automotive](https://www.genpt.com/2026-10-20-Genuine-Parts-Company-Reports-Third-Quarter-2026-Results) · [Autodoc nine-month results and logistics plans](https://autodoc.group/en/news-room/press-releases/autodoc-with-solid-growth-in-the-first-nine-months-of-2026/) · [Ford collision parts statement](https://rts.i-car.com/images/pdf/oem-info/ford/statements/31012.pdf#page=1) · [State Farm replacement-parts policy](https://www.statefarm.com/claims/auto/replacement-parts) · [CCC Crash Course 2026, parts mix](https://www.cccis.com/reports/crash-course-2026)

**Starting point and margin path.** Filed Q3 sales were $3,319 million, segment EBITDA was $296 million, and total D&A was $103 million. That implies a $13,276 million sales run rate and $772 million of annualized EBIT before program costs, with quarterly seasonality. Corrected P1 sales and EBIT are $13,672 million and $848 million in A, and $13,441 million and $842 million in B. P1 combines 16 days of estimated Q4 2026 with 2027 through December 15. The original Q4 sales inputs were $1,375 million North America, $1,425 million Europe and $385 million Specialty, before the Romania adjustment. The October withdrawal superseded July’s FY2026 guidance of a 1%–3% decline in organic parts-and-services revenue and $2.60–$2.90 adjusted EPS. Those measures also differ from the P1 consolidated sales and normalized earnings basis. A’s P1 recovery rests on restored availability and modest account recapture. B allows less revenue and lower European margins as shop orders stay with competitors. [LKQ Q3 2026 Form 10-Q, Note 18 and segment MD&A](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [LKQ Q2 2026 release, updated outlook](https://investor.lkqcorp.com/news/news-details/2026/LKQ-Corporation-Announces-Results-for-Second-Quarter-2026/default.aspx) · [LKQ October 23 preliminary release, guidance withdrawal](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000047/exhibit991-q326earningsand.htm)

The early operating leverage warrants attention. From P1 to P2, A earns 33 cents of incremental EBIT per incremental sales dollar. B earns 79 cents over that interval because sales barely move and D&A and planned change costs together fall about $32 million. The remaining improvement relies on mix and lower expense as a share of sales. The filings establish a remediation effort and evidence of prior footprint reductions, with no binding savings schedule. In B, that improvement leaves a P10 group margin of 8.29%, below A’s 8.87%. From P5 to P10, incremental EBIT per added dollar of sales is **6.4¢ A/F, 6.5¢ B, 3.0¢ C, 7.5¢ D, 8.8¢ E and 9.9¢ H**. The P3 downturn takes retained core segment sales down 7% and retained Specialty down 26% from P2. The core shock is comparable to the historical broad-market declines used in research. The Specialty shock reflects the deeper Great Recession accessories decline. Trade investment rises in the downturn through six more inventory days and five fewer supplier days. The P5 margin lifts and working-capital improvements were also tested by holding the P5 ratios. Final P10 revenue growth is 1.96%–3.42% and the largest P5 or P10 size gap is E at **6.2%** in P10, within the 25% threshold. [LKQ September 2026 Form 10-Q, Europe operating initiatives](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [MEKO Q3 2026 presentation, p. 15](https://meko.com/media/nq4j4o4h/analyst-presentation-2026q3.pdf#page=15) · [Auto Care Association 2020–2021 aftermarket sales](https://www.autocare.org/news/latest-news/details/2021/06/08/total-u.s.-automotive-aftermarket-sales-forecasted-to-increase-11.2-in-2021) · [SEMA historical market study](https://www.sema.org/news-media/magazine/2013/35/2013-sema-annual-market-study-preview)

**Funding and equity bridge.** September principal was $3,743 million, carrying debt was $3,717 million, and available revolver capacity was $1,339 million. Covenant leverage was 2.8× against a 4.0× cap, and coverage was 6.7× against a 3.0× floor. The $450 million of supplier-financed payables, down from $481 million at FY2025, remains in trade working capital. Loss of that funding alongside refinancing stress belongs in G. The December opening debt of $3,635 million is an estimate using $100 million of earnings, $82 million of D&A, $36 million of capex, $38 million of working-capital release and the approximately $76 million declared dividend. Actual post-quarter operating flows and buybacks are unavailable. The valuation keeps the $319 million of filed cash operating, of which $287 million was overseas. The bridge adds $116 million of investment assets and subtracts the $80 million legacy pension obligation. The dilution estimate adds 0.300 million recent dilutive shares and 0.588958 million CEO RSUs to the October 22 filed basic count of 252.398077 million. Exact net award settlement is unknown. SBC stays in expense and no operating case requires a modeled shareholder cash injection. [LKQ September 2026 Form 10-Q, cover, Notes 6, 9, 11 and 12, and Liquidity](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [LKQ Q3 2026 release, dividend](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000050/exhibit991.htm) · [Abbate Form 4, Table I](https://www.sec.gov/Archives/edgar/data/1065696/000121465926014111/xslF345X06/marketforms-74304.xml) · [LKQ FY2025 Form 10-K, Note 22](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000012/lkq-20251231.htm)

### Outside views and consensus

The independent challenge ended after F4. I then reviewed outside sources in this order of evidentiary quality.

| Rank | Source and basis | Comparison after independent corrections |
|---:|---|---|
| 1 | LKQ and SEC filings, company releases, and regulator records | These establish the balance sheet, continuing earnings and Romania transaction. LKQ’s $262 million TTM continuing common income and $255 million total common income explain the different trailing earnings in Simply Wall St and Stock Analysis. [LKQ September 2026 Form 10-Q, income statement and Note 3](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [LKQ December 14 sale announcement](https://lkqeurope.com/article/company/lkq-corporation-divests-its-elit-romanian-business) |
| 2 | Named sell-side calls, available through published summaries | Roth MKM moved to $18 on October 26 and Barclays published $25, maintained in November. These are broker price targets on the U.S. common shares. The public summaries lack their timing-specific dividends, cash flows, discount rate and diluted share bridge. The European operating concerns are independently evidenced and covered by A and B. [Stock Analysis, LKQ analyst rating history](https://stockanalysis.com/stocks/lkq/ratings/) · [LKQ Q3 2026 release and operating results](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000050/exhibit991.htm) |
| 3 | S&P consensus feeds, Tenet and Stock Analysis data aggregators | The S&P operating figures have a December 14 snapshot and a December fiscal year end. They can be rebased to December 15 and 253.287035 million shares. Tenet’s December 9 estimates use a different earnings series. Stock Analysis reports $5.08 billion debt. The filed $3.717 billion carrying financing debt plus $1.361 billion of operating lease liabilities explains that headline. The model expenses operating rentals. [MarketScreener, Net Sales, Net Income and EPS rows](https://www.marketscreener.com/quote/stock/LKQ-CORPORATION-40328841/valuation/) · [Simply Wall St, dated Future Growth table](https://simplywall.st/stocks/us/retail/nasdaq-lkq/lkq/future) · [Tenet, annual estimates and methodology](https://tenetinvesting.com/stock/LKQ/analyst) · [Stock Analysis, Balance Sheet](https://stockanalysis.com/stocks/lkq/statistics/) |
| 4 | Published automated valuations | Undervaluable shows $81.40 using unlevered cash flow, 6.13% WACC, 2% terminal growth, 256 million shares, $4.74 billion net debt and a forecast ending in 2030. A share-count-only rebase of its stated $20.84 billion equity value gives $82.28. It models 2027 sales of $14.38 billion at 10.04% EBIT margin. Its FY2025 historical revenue of $13.92 billion exceeds LKQ’s $13.651 billion continuing figure. Its displayed zero explicit-period present value also does not reconcile to $25.58 billion of enterprise value less $21.00 billion of terminal PV. A common-date owner-cash-flow rebase is unavailable. [Undervaluable, DCF assumptions, equity bridge and Projection by Year](https://undervaluable.com/stock/lkq/forecast) · [LKQ FY2025 Form 10-K, consolidated income statement](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000012/lkq-20251231.htm) |
| 5 | News, local data transcriptions and automated summaries | The transaction wire was a lead. The issuer release and 10-Q establish the event and consideration structure. The local financial transcription estimates the size. Automated news and valuation summaries provide no additional underlying facts adopted here. [S&P Capital IQ transaction item](https://www.marketscreener.com/news/elit-car-ltd-acquired-elit-romania-automotive-parts-distribution-business-of-lkq-corporation-ce7850dede88f326) · [CautăFirme, entity 12058790, 2025 income statement](https://www.cautafirme.ro/12058790/elit-romania-piese-auto-originale-srl) |

**F5 · Romania closed before valuation.** On December 14 LKQ announced the sale of its Romanian parts distributor to Elit Kar, in which LKQ retains its existing 20% interest. The 10-Q specifies a purchase-price receivable, no cash at closing and a $23 million impairment already recorded. The original forecast excluded the impairment but still projected the operations. Romanian financial-data transcriptions show FY2025 turnover of RON 227,029,553 and a loss of RON 37,765,046. The local return was unavailable directly. The tax authority confirms the entity identifier, and multiple transcriptions show the same turnover and loss. Using the December 15 ECB USD/RON cross, `1.0733 ÷ 5.3463`, those figures are **$45.58 million of sales and $7.58 million of loss**. I use $45.58 million as the historical sales proxy removed from the annual Europe forecast and its pro rata amount from the remaining stub. I assume zero normalized EBIT for the sold unit. The FY2025 loss and near-break-even FY2024 result cannot establish sustainable standalone EBIT. The receivable amount, transaction-level working capital and intercompany eliminations are undisclosed, so the model credits no separate sale asset. This small completed disposal is a common operating fact. H still requires a broader Europe exit. [LKQ December 14 release, transaction terms and ownership](https://lkqeurope.com/article/company/lkq-corporation-divests-its-elit-romanian-business) · [LKQ September 2026 Form 10-Q, Note 2, Divestitures](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [Romanian tax authority, taxpayer 12058790](https://static.anaf.ro/static/10/MariContribuabili/Lista_mari_contribuabili_cu_aplicabilitate_din_2024.pdf#page=10) · [FirmeAPI, historical financial table](https://www.firmeapi.ro/cui/12058790/elit-romania-piese-auto-originale-srl) · [ECB December 15 reference rates, USD and RON rows](https://www.ecb.europa.eu/stats/exchange/eurofxref/shared/pdf/2026/12/20261215.pdf#page=1)

**Consensus reconciliation.** S&P’s FY2026–28 sales inputs are $13,383 million, $13,436 million and $13,397 million. Its earnings inputs are $254.9 million, $478.8 million and $592.0 million. I treat these as reported-style because the provider does not publish a contributor-level accounting bridge. The alternate Tenet series shows $564.0 million, $589.3 million and $681.8 million of earnings, with the same broad sales path. Its use of an adjusted-like basis is an inference. I remove 16 days of the ending year’s Q4 and add 16 days from the prior year. For Q4 2026, I subtract nine-month filed sales of $10,196 million and continuing common earnings of $187 million from the S&P calendar-year estimates. For Tenet I use the $468 million nine-month adjusted earnings as the available proxy. Subsequent Q4 weights are FY2025’s `3,312 ÷ 13,651` for sales and `150 ÷ 777` for earnings. EPS is rebased earnings divided by the run’s share count. The supplier EPS averages can reflect different contributors and share counts. [MarketScreener, December fiscal-year estimates](https://www.marketscreener.com/quote/stock/LKQ-CORPORATION-40328841/valuation/) · [Tenet, December 9 estimates](https://tenetinvesting.com/stock/LKQ/analyst) · [Insurance and revenue estimate detail, Undervaluable analyst estimates table](https://undervaluable.com/stock/lkq/forecast) · [LKQ FY2025 results, statements and adjusted earnings reconciliation](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000005/exhibit991.htm) · [LKQ Q3 2026, continuing and adjusted earnings reconciliation](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000050/exhibit991.htm)

On this basis, S&P has $248 million less P1 sales and $707 million less P2 sales than A. The difference is consistent with less assumed sales recovery, but its underlying segment forecasts and cost assumptions are unavailable. The two feeds’ earnings differ by $111.7 million in P1 and $90.5 million in P2. LKQ’s actual Q3 reconciliation includes $34 million of acquired-intangible amortization and $24 million of restructuring and transaction expense, both pretax. Those are observable potential basis items. The feeds give no forecast adjustment amounts, so basis and margin cannot be individually assigned. The denominator change has **zero** effect on net income. The gaps table supplies the scale effect and identifies the combined residual. The weighted operating comparison is conditional on the 98% with operating forecasts. I also show its contribution at the actual probabilities. G models a creditor recovery and has no specified pre-default P1 or P2 earnings series. [LKQ Q3 2026 adjusted net income reconciliation](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000050/exhibit991.htm)

## Corrections and changed schedules

The common inputs are **\(r=0.0484+0.0462=0.0946\)**, **\(g=0.0200\)**, **\(L=3,717/9,989=37.21093\%\)**, 253.287035 million diluted shares and a **+$36 million** net equity bridge. The 4.84% yield is the December 15 nominal 10-year par rate. The 4.62% premium is Damodaran’s December 1 trailing 12-month adjusted-payout implied U.S. premium. P1 ends December 15, 2027, and each subsequent period ends December 15. [U.S. Treasury, Daily Treasury Par Yield Curve, December 15 row and 10 Yr column](https://www.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) · [Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

The schedules use USD millions and are rounded to one decimal. **Other** is net of segment disposal receipts. **Capital** equals debt plus the $80 million pension obligation plus operating equity. NI is normalized common income after SBC and noncontrolling interests. Discounting uses repeated multiplication of \(1+r\), with cash at each period end. Full-precision checks recomputed segment sales, EBIT, net income, FCFE, investment, debt and both sides of the operating balance sheet in **70 annual schedules**. Terminal investment was checked directly as \((g/R)\times\mathrm{NOPAT}\). [Independent rebuild](C:/Users/Dylan/projects/company-reports/LKQ/LKQ-20261215T224350Z-bd3f/workings/03-refute-rebuild.ps1) · [Full schedules](C:/Users/Dylan/projects/company-reports/LKQ/LKQ-20261215T224350Z-bd3f/workings/03-refute-schedules.csv) · [Verification script](C:/Users/Dylan/projects/company-reports/LKQ/LKQ-20261215T224350Z-bd3f/workings/03-refute-verify.ps1)

#### A · European Repair

| P | Sales NA / EU / SP | COGS / OpEx / program | EBIT / interest / tax / NI | D&A / capex / ΔWC / other / Δdebt | FCFE / PV | WC / capital / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5833.7 / 6056.6 / 1781.3 | 8449.9 / 3905.4 / 52.3 | 848.0 / 199.9 / 171.7 / 475.4 | 415.9 / 340.4 / 55.5 / 0.0 / −7.5 | 487.9 / 445.8 | 2255.5 / 9885.0 / 3627.5 / 6177.4 |
| 2 | 5996.7 / 6289.3 / 1819.9 | 8690.3 / 3977.4 / 36.2 | 992.2 / 199.5 / 209.6 / 582.0 | 409.8 / 351.5 / 51.8 / 0.0 / −2.4 | 586.0 / 489.1 | 2307.3 / 9878.5 / 3625.1 / 6173.4 |
| 3 | 5577.0 / 5849.1 / 1346.7 | 7860.6 / 3781.7 / 25.5 | 749.0 / 199.4 / 146.2 / 402.5 | 355.9 / 249.0 / 63.4 / 0.0 / −16.2 | 429.7 / 327.7 | 2370.7 / 9835.1 / 3609.0 / 6146.1 |
| 4 | 6021.3 / 6442.9 / 1804.7 | 8733.3 / 3916.7 / 28.5 | 1215.2 / 198.5 / 269.4 / 746.2 | 375.3 / 330.5 / −78.3 / 0.0 / −45.8 | 823.5 / 573.6 | 2292.4 / 9712.0 / 3563.2 / 6068.8 |
| 5 | 6419.3 / 6937.0 / 1911.9 | 9313.8 / 4133.1 / 30.5 | 1410.3 / 196.0 / 320.6 / 892.6 | 380.5 / 353.9 / 137.6 / 0.0 / 41.3 | 822.9 / 523.7 | 2429.9 / 9823.0 / 3604.5 / 6138.5 |
| 6 | 6610.5 / 7182.5 / 1955.5 | 9617.4 / 4274.6 / 31.5 | 1441.9 / 198.2 / 327.1 / 915.4 | 383.1 / 365.2 / 78.3 / 38.7 / 36.9 | 853.1 / 496.0 | 2508.3 / 9922.1 / 3641.4 / 6200.7 |
| 7 | 6810.8 / 7407.1 / 2000.1 | 9915.2 / 4413.4 / 32.4 | 1472.3 / 200.3 / 334.6 / 936.3 | 384.8 / 376.2 / 76.9 / 74.9 / 53.3 | 846.4 / 449.6 | 2585.1 / 10065.3 / 3694.7 / 6290.7 |
| 8 | 7020.7 / 7608.6 / 2045.8 | 10205.7 / 4548.7 / 33.4 | 1501.7 / 203.2 / 341.5 / 955.7 | 385.7 / 386.8 / 75.1 / 108.4 / 68.7 | 839.8 / 407.5 | 2660.3 / 10249.9 / 3763.4 / 6406.6 |
| 9 | 7240.5 / 7784.4 / 2092.6 | 10487.8 / 4680.1 / 34.2 | 1529.7 / 207.0 / 347.9 / 973.5 | 385.7 / 397.0 / 73.1 / 138.8 / 83.0 | 833.4 / 369.5 | 2733.3 / 10473.1 / 3846.4 / 6546.7 |
| 10 | 7470.7 / 7932.5 / 2140.6 | 10760.4 / 4807.0 / 35.1 | 1556.4 / 211.6 / 353.7 / 989.8 | 384.9 / 406.8 / 70.8 / 165.6 / 96.1 | 827.6 / 335.2 | 2804.1 / 10731.4 / 3942.5 / 6708.9 |

#### B · European Attrition

| P | Sales NA / EU / SP | COGS / OpEx / program | EBIT / interest / tax / NI | D&A / capex / ΔWC / other / Δdebt | FCFE / PV | WC / capital / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5833.7 / 5826.6 / 1781.3 | 8306.7 / 3832.1 / 51.9 | 842.1 / 221.7 / 164.3 / 455.1 | 408.8 / 333.6 / 16.5 / 0.0 / −21.8 | 492.0 / 449.4 | 2216.5 / 9846.3 / 3613.2 / 6153.2 |
| 2 | 5996.7 / 5742.3 / 1819.9 | 8365.9 / 3828.7 / 35.1 | 935.5 / 220.4 / 188.9 / 525.1 | 393.6 / 335.5 / 2.2 / 0.0 / −20.8 | 560.3 / 467.6 | 2218.7 / 9790.4 / 3592.4 / 6118.0 |
| 3 | 5577.0 / 5340.4 / 1346.7 | 7571.5 / 3627.1 / 24.5 | 699.3 / 219.1 / 127.7 / 351.5 | 341.7 / 238.3 / 62.4 / 0.0 / −15.3 | 377.3 / 287.7 | 2281.0 / 9749.4 / 3577.1 / 6092.3 |
| 4 | 6021.3 / 5298.6 / 1804.7 | 8072.5 / 3636.6 / 26.2 | 1044.4 / 218.2 / 218.9 / 606.3 | 345.0 / 301.6 / −164.0 / 0.0 / −77.2 | 736.5 / 513.0 | 2117.0 / 9541.9 / 3499.9 / 5962.0 |
| 5 | 6419.3 / 5414.4 / 1911.9 | 8441.1 / 3773.2 / 27.5 | 1161.4 / 213.5 / 250.3 / 696.7 | 342.4 / 315.4 / 85.5 / 0.0 / 21.7 | 660.0 / 420.0 | 2202.4 / 9600.3 / 3521.6 / 5998.7 |
| 6 | 6610.5 / 5364.6 / 1955.5 | 8563.0 / 3827.1 / 27.9 | 1173.9 / 214.8 / 252.2 / 705.8 | 338.7 / 319.2 / 32.3 / 31.7 / 16.6 | 677.9 / 394.1 | 2234.7 / 9644.8 / 3538.2 / 6026.6 |
| 7 | 6810.8 / 5338.2 / 2000.1 | 8705.7 / 3891.1 / 28.3 | 1188.4 / 215.8 / 255.8 / 715.8 | 335.6 / 323.8 / 37.7 / 61.0 / 32.3 | 661.2 / 351.2 | 2272.4 / 9731.7 / 3570.5 / 6081.2 |
| 8 | 7020.7 / 5334.6 / 2045.8 | 8869.3 / 3965.2 / 28.8 | 1204.9 / 217.8 / 259.6 / 726.4 | 332.9 / 329.2 / 43.0 / 87.6 / 47.2 | 646.7 / 313.8 | 2315.5 / 9858.6 / 3617.7 / 6160.9 |
| 9 | 7240.5 / 5353.7 / 2092.6 | 9053.9 / 4049.7 / 29.4 | 1223.2 / 220.7 / 263.7 / 737.7 | 330.8 / 335.5 / 48.5 / 111.7 / 61.3 | 634.3 / 281.2 | 2363.9 / 10023.4 / 3679.1 / 6264.4 |
| 10 | 7470.7 / 5395.8 / 2140.6 | 9260.0 / 4144.6 / 30.0 | 1243.4 / 224.4 / 268.0 / 749.8 | 329.1 / 342.5 / 54.0 / 132.9 / 74.6 | 624.0 / 252.7 | 2418.0 / 10223.8 / 3753.6 / 6390.2 |

#### C · Collision Moat Erodes

| P | Sales NA / EU / SP | COGS / OpEx / program | EBIT / interest / tax / NI | D&A / capex / ΔWC / other / Δdebt | FCFE / PV | WC / capital / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5833.7 / 6056.6 / 1781.3 | 8449.9 / 3905.4 / 52.3 | 848.0 / 229.0 / 163.9 / 454.1 | 415.9 / 340.4 / 55.5 / 0.0 / −7.5 | 466.7 / 426.3 | 2255.5 / 9885.0 / 3627.5 / 6177.4 |
| 2 | 5732.2 / 6289.3 / 1819.9 | 8565.1 / 3923.2 / 35.7 | 915.9 / 228.5 / 181.5 / 504.8 | 401.5 / 345.6 / 13.7 / 0.0 / −15.7 | 531.3 / 443.4 | 2269.1 / 9842.7 / 3611.8 / 6150.9 |
| 3 | 5330.9 / 5849.1 / 1346.7 | 7767.0 / 3720.2 / 25.1 | 665.8 / 227.5 / 116.6 / 320.7 | 348.6 / 244.4 / 66.7 / 0.0 / −14.0 | 344.3 / 262.5 | 2335.8 / 9805.2 / 3597.9 / 6127.4 |
| 4 | 5295.5 / 6442.9 / 1804.7 | 8391.1 / 3770.3 / 27.1 | 999.5 / 226.7 / 204.8 / 567.0 | 355.1 / 314.3 / −147.2 / 0.0 / −69.9 | 685.0 / 477.2 | 2188.7 / 9617.3 / 3527.9 / 6009.3 |
| 5 | 5433.6 / 6937.0 / 1911.9 | 8850.3 / 3936.1 / 28.6 | 1112.6 / 222.3 / 235.1 / 654.2 | 354.8 / 331.9 / 101.1 / 0.0 / 29.1 | 605.2 / 385.1 | 2289.8 / 9695.4 / 3557.0 / 6058.4 |
| 6 | 5420.6 / 7182.5 / 1955.5 | 9036.4 / 4020.2 / 29.1 | 1119.9 / 224.1 / 235.6 / 659.1 | 352.8 / 338.6 / 45.1 / 28.6 / 22.1 | 621.8 / 361.5 | 2334.9 / 9754.9 / 3579.2 / 6095.8 |
| 7 | 5441.3 / 7407.1 / 2000.1 | 9231.0 / 4108.5 / 29.7 | 1128.5 / 225.5 / 237.5 / 664.4 | 350.8 / 345.6 / 47.7 / 53.7 / 35.8 | 604.0 / 320.8 | 2382.6 / 9851.1 / 3615.0 / 6156.2 |
| 8 | 5492.7 / 7608.6 / 2045.8 | 9430.7 / 4199.6 / 30.3 | 1137.7 / 227.7 / 239.3 / 669.5 | 348.7 / 352.7 / 49.4 / 75.4 / 47.9 | 588.7 / 285.6 | 2432.0 / 9979.9 / 3662.9 / 6237.0 |
| 9 | 5572.5 / 7784.4 / 2092.6 | 9632.9 / 4292.1 / 30.9 | 1147.3 / 230.8 / 241.0 / 674.3 | 346.4 / 359.8 / 50.4 / 93.3 / 58.5 | 575.6 / 255.2 | 2482.4 / 10137.0 / 3721.3 / 6335.7 |
| 10 | 5679.6 / 7932.5 / 2140.6 | 9835.6 / 4385.0 / 31.5 | 1156.9 / 234.4 / 242.6 / 678.7 | 343.7 / 366.8 / 50.9 / 107.5 / 67.5 | 564.7 / 228.7 | 2533.3 / 10318.5 / 3788.9 / 6449.7 |

#### D · Specialty Sale

| P | Sales NA / EU / SP | COGS / OpEx / program | EBIT / interest / tax / NI | D&A / capex / ΔWC / other / Δdebt | FCFE / PV | WC / capital / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5833.7 / 6056.6 / 1781.3 | 8449.9 / 3905.4 / 52.3 | 848.0 / 196.3 / 172.7 / 478.0 | 415.9 / 340.4 / 55.5 / 0.0 / −7.5 | 490.6 / 448.2 | 2255.5 / 9885.0 / 3627.5 / 6177.4 |
| 2 | 5996.7 / 6289.3 / 1819.9 | 8690.3 / 3977.4 / 36.2 | 992.2 / 195.9 / 210.6 / 584.6 | 409.8 / 351.5 / 51.8 / 0.0 / −2.4 | 588.7 / 491.3 | 2307.3 / 9878.5 / 3625.1 / 6173.4 |
| 3 | 5577.0 / 5849.1 / 0.0 | 6840.0 / 3480.9 / 40.9 | 736.0 / 195.8 / 143.7 / 395.7 | 328.3 / 228.2 / 98.7 / −721.0 / −721.5 | 396.5 / 302.3 | 2115.0 / 8662.3 / 2903.6 / 5678.6 |
| 4 | 6021.3 / 6442.9 / 0.0 | 7376.4 / 3592.3 / 38.4 | 1119.3 / 156.8 / 255.1 / 706.5 | 337.8 / 297.5 / −119.5 / 0.0 / −59.5 | 806.9 / 562.1 | 1995.4 / 8502.4 / 2844.1 / 5578.2 |
| 5 | 6419.3 / 6937.0 / 0.0 | 7878.3 / 3792.8 / 35.7 | 1309.2 / 153.6 / 305.1 / 849.6 | 340.3 / 318.9 / 115.5 / 0.0 / 35.0 | 790.5 / 503.1 | 2111.0 / 8596.5 / 2879.2 / 5637.3 |
| 6 | 6610.5 / 7182.5 / 0.0 | 8147.6 / 3925.4 / 32.1 | 1344.8 / 155.5 / 312.8 / 875.5 | 343.2 / 329.4 / 70.8 / 36.1 / 34.6 | 817.0 / 475.0 | 2181.7 / 8689.6 / 2913.8 / 5695.8 |
| 7 | 6810.8 / 7407.1 / 0.0 | 8410.2 / 4054.9 / 28.4 | 1379.3 / 157.3 / 321.4 / 899.5 | 345.2 / 339.5 / 69.2 / 70.6 / 49.9 | 815.3 / 433.0 | 2250.9 / 8823.7 / 2963.7 / 5780.0 |
| 8 | 7020.7 / 7608.6 / 0.0 | 8664.6 / 4180.9 / 29.3 | 1408.1 / 160.0 / 328.2 / 918.7 | 346.4 / 349.3 / 67.2 / 102.6 / 64.3 | 810.2 / 393.2 | 2318.1 / 8996.4 / 3028.0 / 5888.4 |
| 9 | 7240.5 / 7784.4 / 0.0 | 8909.8 / 4302.6 / 30.0 | 1435.6 / 163.5 / 334.6 / 936.4 | 346.8 / 358.7 / 65.0 / 132.1 / 77.7 | 805.3 / 357.0 | 2383.1 / 9205.3 / 3105.7 / 6019.6 |
| 10 | 7470.7 / 7932.5 / 0.0 | 9144.6 / 4419.6 / 30.8 | 1461.9 / 167.7 / 340.4 / 952.7 | 346.3 / 367.5 / 62.5 / 158.6 / 90.2 | 800.5 / 324.2 | 2445.6 / 9447.6 / 3195.9 / 6171.7 |

#### E · Insurer Adoption Broadens

| P | Sales NA / EU / SP | COGS / OpEx / program | EBIT / interest / tax / NI | D&A / capex / ΔWC / other / Δdebt | FCFE / PV | WC / capital / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5833.7 / 6056.6 / 1781.3 | 8449.9 / 3905.4 / 52.3 | 848.0 / 199.9 / 171.7 / 475.4 | 415.9 / 357.9 / 55.5 / 0.0 / −0.9 | 477.0 / 435.7 | 2255.5 / 9902.5 / 3634.1 / 6188.4 |
| 2 | 6175.8 / 6289.3 / 1819.9 | 8787.9 / 4021.5 / 36.6 | 1023.6 / 199.9 / 217.9 / 604.7 | 415.4 / 374.1 / 80.0 / 0.0 / 14.4 | 580.4 / 484.5 | 2335.4 / 9941.1 / 3648.4 / 6212.7 |
| 3 | 5743.5 / 5849.1 / 1346.7 | 7947.8 / 3840.3 / 25.9 | 764.5 / 200.7 / 150.0 / 412.9 | 360.8 / 266.3 / 64.1 / 0.0 / −11.3 | 432.0 / 329.4 | 2399.5 / 9910.7 / 3637.1 / 6193.6 |
| 4 | 6596.6 / 6442.9 / 1804.7 | 9046.3 / 4057.0 / 29.7 | 1320.0 / 200.0 / 296.8 / 822.1 | 391.2 / 363.2 / −17.0 / 0.0 / −16.8 | 850.3 / 592.3 | 2382.6 / 9865.6 / 3620.3 / 6165.3 |
| 5 | 7264.0 / 6937.0 / 1911.9 | 9773.0 / 4338.0 / 32.2 | 1567.2 / 199.1 / 361.2 / 1005.7 | 402.4 / 394.5 / 179.6 / 0.0 / 63.9 | 897.9 / 571.4 | 2562.1 / 10037.3 / 3684.2 / 6273.1 |
| 6 | 7707.3 / 7182.5 / 1955.5 | 10219.7 / 4548.2 / 33.7 | 1632.6 / 202.6 / 376.1 / 1052.7 | 410.9 / 389.7 / 118.9 / 44.6 / 52.9 | 963.3 / 560.1 | 2681.0 / 10179.6 / 3737.2 / 6362.4 |
| 7 | 8158.8 / 7407.1 / 2000.1 | 10660.4 / 4755.7 / 35.1 | 1696.6 / 205.5 / 392.1 / 1097.6 | 418.2 / 406.2 / 117.4 / 88.6 / 72.2 | 975.7 / 518.3 | 2798.5 / 10373.6 / 3809.4 / 6484.2 |
| 8 | 8614.8 / 7608.6 / 2045.8 | 11091.4 / 4958.7 / 36.5 | 1758.3 / 209.5 / 407.3 / 1140.1 | 424.3 / 422.4 / 114.9 / 131.3 / 90.9 | 986.7 / 478.8 | 2913.4 / 10617.9 / 3900.3 / 6637.6 |
| 9 | 9071.0 / 7784.4 / 2092.6 | 11508.8 / 5155.3 / 37.9 | 1817.2 / 214.5 / 421.5 / 1179.7 | 428.9 / 437.8 / 111.4 / 171.9 / 108.7 | 996.3 / 441.6 | 3024.8 / 10910.1 / 4009.0 / 6821.1 |
| 10 | 9522.9 / 7932.5 / 2140.6 | 11908.7 / 5343.6 / 39.2 | 1872.5 / 220.5 / 434.5 / 1216.1 | 432.1 / 452.6 / 106.8 / 209.9 / 125.4 | 1004.4 / 406.8 | 3131.5 / 11247.2 / 4134.5 / 7032.8 |

#### F · Whole Company Sale

F uses A’s operating schedule. The seller receives P1 and P2 FCFE plus P2 net sale proceeds. P2 enterprise value is **$11,984.7 million**, at 8.5× P2 EBIT plus D&A and the $8 million temporary change-cost add-back. After 2% transaction costs and repayment of $3,625.1 million of debt, seller equity proceeds are **$8,119.8 million** at P2. The combined present value of pre-close FCFE and equity proceeds is approximately $7,712 million before the $36 million bridge. The post-close operating continuation in the terminal table is for the buyer. The seller realizes **$30.59** per share.

#### H · Europe Exit

| P | Sales NA / EU / SP | COGS / OpEx / program | EBIT / interest / tax / NI | D&A / capex / ΔWC / other / Δdebt | FCFE / PV | WC / capital / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5833.7 / 6056.6 / 1781.3 | 8449.9 / 3905.4 / 52.3 | 848.0 / 189.0 / 174.6 / 483.3 | 415.9 / 340.4 / 55.5 / 0.0 / −7.5 | 495.9 / 453.1 | 2255.5 / 9885.0 / 3627.5 / 6177.4 |
| 2 | 5996.7 / 6289.3 / 1819.9 | 8690.3 / 3977.4 / 36.2 | 992.2 / 188.6 / 212.5 / 589.9 | 409.8 / 351.5 / 51.8 / 0.0 / −2.4 | 594.0 / 495.8 | 2307.3 / 9878.5 / 3625.1 / 6173.4 |
| 3 | 5577.0 / 0.0 / 1346.7 | 4229.8 / 1924.2 / 58.8 | 518.6 / 188.5 / 84.5 / 245.1 | 192.1 / 125.2 / 20.2 / −2931.8 / −2949.2 | 274.4 / 209.3 | 1283.9 / 5633.7 / 676.0 / 4877.8 |
| 4 | 6021.3 / 0.0 / 1804.7 | 4788.7 / 1999.8 / 49.4 | 783.6 / 35.1 / 191.6 / 556.3 | 204.5 / 167.4 / −13.1 / 0.0 / −18.7 | 587.8 / 409.4 | 1270.8 / 5583.5 / 657.3 / 4846.3 |
| 5 | 6419.3 / 0.0 / 1911.9 | 5090.9 / 2118.5 / 39.2 | 875.6 / 34.2 / 215.4 / 625.4 | 207.1 / 178.3 / 84.9 / 0.0 / 20.9 | 590.1 / 375.6 | 1355.7 / 5639.6 / 678.1 / 4881.5 |
| 6 | 6610.5 / 0.0 / 1955.5 | 5239.4 / 2184.3 / 28.4 | 906.1 / 35.3 / 222.9 / 647.2 | 207.8 / 183.3 / 39.4 / 27.9 / 16.0 | 620.3 / 360.6 | 1395.1 / 5682.5 / 694.1 / 4908.4 |
| 7 | 6810.8 / 0.0 / 2000.1 | 5394.3 / 2253.2 / 17.6 | 937.4 / 36.1 / 230.7 / 669.9 | 208.5 / 188.6 / 41.2 / 55.7 / 28.6 | 621.6 / 330.1 | 1436.2 / 5759.5 / 722.7 / 4956.7 |
| 8 | 7020.7 / 0.0 / 2045.8 | 5555.7 / 2325.2 / 18.1 | 958.3 / 37.6 / 235.7 / 684.3 | 209.2 / 194.2 / 42.9 / 82.1 / 40.9 | 615.3 / 298.5 | 1479.2 / 5869.4 / 763.7 / 5025.8 |
| 9 | 7240.5 / 0.0 / 2092.6 | 5724.2 / 2400.5 / 18.7 | 980.0 / 39.7 / 240.7 / 698.9 | 209.8 / 199.9 / 44.8 / 107.3 / 52.9 | 609.6 / 270.2 | 1524.0 / 6011.7 / 816.6 / 5115.1 |
| 10 | 7470.7 / 0.0 / 2140.6 | 5899.8 / 2479.2 / 19.2 | 1002.6 / 42.5 / 245.8 / 713.6 | 210.4 / 205.9 / 46.8 / 131.3 / 64.6 | 604.6 / 244.9 | 1570.8 / 6185.4 / 881.2 / 5224.2 |

#### Size and terminal bridge

| ID | P5 sales (vs. research size) | P10 sales (vs. research size) | P10 growth / EBIT margin | P11 NOPAT / NI / net investment / FCFE | Explicit FCFE PV / terminal PV |
|---|---:|---:|---:|---:|---:|
| A | 15268.2 (+0.4%) | 17543.8 (+3.7%) | 2.49% / 8.87% | 1170.0 / 1008.8 / 247.4 / 853.5 | 4417.5 / 4633.7 |
| B | 13745.6 (+1.1%) | 15007.1 (+0.2%) | 2.18% / 8.29% | 934.7 / 764.8 / 197.6 / 640.7 | 3730.8 / 3478.3 |
| C | 14282.5 (+1.7%) | 15752.7 (+4.5%) | 1.96% / 7.34% | 869.7 / 692.6 / 183.9 / 577.1 | 3446.4 / 3133.1 |
| D | 13356.3 (+0.0%) | 15403.2 (+3.5%) | 2.52% / 9.49% | 1099.0 / 970.6 / 232.3 / 824.7 | 4289.4 / 4477.3 |
| E | 16112.9 (+0.6%) | 19596.0 (+6.2%) | 3.42% / 9.56% | 1407.6 / 1238.6 / 297.6 / 1051.7 | 4818.9 / 5709.5 |
| F, buyer | 15268.2 (+0.4%) | 17543.8 (+3.7%) | 2.49% / 8.87% | 1170.0 / 1008.8 / 247.4 / 853.5 | 4417.5 / 4633.7 |
| H | 8331.2 (+2.0%) | 9611.3 (+4.0%) | 2.98% / 10.43% | 760.9 / 726.1 / 160.9 / 625.1 | 3447.5 / 3393.3 |

Terminal PV uses P11 FCFE divided by \(r-g\), discounted for ten periods. All going-concern equity values are positive before the floor. For G, the independent waterfall reproduced $3,912.96 million of realizable assets and $7,075 million of senior claims. The discounted unfloored equity value is **−$9.52 per share**, with zero common recovery.

## Findings table

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The model deducted twice the D&A already embedded in merchandise cost. [LKQ Q3 10-Q, Notes 8 and 18](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) | Confirmed, applied | +$1.55 |
| F2 | Calculation error | The model reset starting product weights annually even though its product groups grew at different rates. [Original driver assumptions](C:/Users/Dylan/projects/company-reports/LKQ/LKQ-20261215T224350Z-bd3f/workings/02-model-assumptions.md) | Confirmed, applied | +$0.11 |
| F3 | Assumption | Cash capex alone omitted recurring physical investment financed with finance leases. [LKQ FY2025 10-K, Note 21](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000012/lkq-20251231.htm) | Confirmed, applied | −$0.49 |
| F4 | Assumption | The salvage barrier and AutoZone benchmark did not establish an 11% consolidated incremental return. [LKQ Q3 10-Q, Note 18](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) · [AutoZone FY2026 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/866787/000110465926118791/azo-20260829x10k.htm) | Confirmed, applied | −$0.49 |
| F5 | Outside discrepancy | S&P Capital IQ’s transaction feed, an aggregator, identified the completed Romania exit that the issuer confirmed, with local sales estimated from available transcriptions. [LKQ sale release](https://lkqeurope.com/article/company/lkq-corporation-divests-its-elit-romanian-business) | Partly confirmed, applied | +$0.02 |
| F6 | Assumption | The case for a further operating or credit outcome is insufficient given the distinct causes already modeled and the filed covenant headroom. [LKQ Q3 10-Q, Strategic Review and Liquidity](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) | Rejected | — |
| F7 | Outside discrepancy | The S&P and Tenet aggregators show lower near-term sales and disagree on earnings, with insufficient segment and adjustment detail to replace the operating drivers. [S&P estimates](https://www.marketscreener.com/quote/stock/LKQ-CORPORATION-40328841/valuation/) · [Tenet estimates](https://tenetinvesting.com/stock/LKQ/analyst) | Rejected | — |
| F8 | Outside discrepancy | The Stock Analysis aggregator’s $5.08 billion debt figure includes operating leases and does not replace the filing’s rent-expensed financing-debt basis. [Stock Analysis Balance Sheet](https://stockanalysis.com/stocks/lkq/statistics/) · [LKQ Q3 10-Q, balance sheet and Note 12](https://www.sec.gov/Archives/edgar/data/1065696/000106569626000056/lkq-20260930.htm) | Rejected | — |
| F9 | Outside discrepancy | Public sell-side summaries for Roth MKM and Barclays lack the cash-flow and timing details needed to reconcile their targets to this valuation. [Stock Analysis, published analyst calls](https://stockanalysis.com/stocks/lkq/ratings/) | Rejected | — |
| F10 | Outside discrepancy | Undervaluable’s automated DCF uses a shorter unlevered forecast, a different balance-sheet basis and an unreconciled displayed explicit cash-flow PV. [Undervaluable, DCF bridge and projection](https://undervaluable.com/stock/lkq/forecast) | Rejected | — |

### Workings

The modeled column is the original valuation. It matched the independent rebuild before corrections in all eight outcomes. The recomputed column applies F1–F5.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A European Repair | $35.27 | $35.88 |
| B European Attrition | $28.05 | $28.60 |
| C Collision Moat Erodes | $24.69 | $26.12 |
| D Specialty Sale | $34.14 | $34.75 |
| E Insurer Adoption Broadens | $40.59 | $41.71 |
| F Whole Company Sale | $29.35 | $30.59 |
| G Creditor Restructuring | $0.00 | $0.00 |
| H Europe Exit | $26.65 | $27.15 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | S&P reported-style, rebased | 13,423.33 | 474.53 | $1.87 |
| P1 | Tenet alternate, rebased | 13,426.64 | 586.21 | $2.31 |
| P1 | Model, most likely outcome A | 13,671.55 | 475.37 | $1.88 |
| P1 | Model, probability-weighted conditional on operating | 13,624.60 | 469.88 | $1.86 |
| P1 | Model, known contribution at 98% total probability | 13,352.11 | 460.48 | $1.82 |
| P2 | S&P reported-style, rebased | 13,398.65 | 588.20 | $2.32 |
| P2 | Tenet alternate, rebased | 13,401.69 | 678.69 | $2.68 |
| P2 | Model, most likely outcome A | 14,105.93 | 581.97 | $2.30 |
| P2 | Model, probability-weighted conditional on operating | 13,976.43 | 564.47 | $2.23 |
| P2 | Model, known contribution at 98% total probability | 13,696.90 | 553.18 | $2.18 |

### Gaps

Consensus less outcome A, in USD millions. Scale uses A’s normalized net margin on the revenue difference. The combined basis and margin residual is the net income gap less scale, calculated before rounding.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 S&P | −0.83 | Not computable from published adjustments | −8.63 | Not separately computable. Basis plus margin +7.80 |
| P2 S&P | +6.23 | Not computable from published adjustments | −29.18 | Not separately computable. Basis plus margin +35.41 |
| P1 Tenet | +110.84 | Not computable from published adjustments | −8.52 | Not separately computable. Basis plus margin +119.36 |
| P2 Tenet | +96.73 | Not computable from published adjustments | −29.05 | Not separately computable. Basis plus margin +125.78 |

### Sensitivities

The rate cases use 8.46% and 10.46% and set \(R=r\) in each. The financing case disallows new draws and retains modeled repayments. The last column holds P5 margin, capex, D&A and working-capital ratios through the fade. F closes in P2, before the fade, and has no pre-close new draws at the corrected base assumptions.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $40.97 | $31.85 | $33.56 | $37.18 |
| B | $32.44 | $25.55 | $26.83 | $29.72 |
| C | $29.57 | $23.37 | $24.45 | $27.30 |
| D | $39.70 | $30.85 | $32.57 | $35.90 |
| E | $47.93 | $36.81 | $38.83 | $43.08 |
| F | $31.14 | $30.06 | $30.59 | $30.59 |
| H | $30.95 | $24.16 | $25.66 | $27.87 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | European Repair | 0.40 | $35.88 |
| B | European Attrition | 0.20 | $28.60 |
| C | Collision Moat Erodes | 0.10 | $26.12 |
| D | Specialty Sale | 0.15 | $34.75 |
| E | Insurer Adoption Broadens | 0.05 | $41.71 |
| F | Whole Company Sale | 0.03 | $30.59 |
| G | Creditor Restructuring | 0.02 | $0.00 |
| H | Europe Exit | 0.05 | $27.15 |

**Weighted fair value · $32.26 per share.** The printed probabilities sum to 1.00 and the printed values weight to $32.2572. The signed finding effects are independently rounded. The final JSON parses and matches the eight rows.

### Change log

Each row measures the change from the preceding calculation. F2 changed F by less than one cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.40 → 0.40 | $35.27 → $36.94 |
| F1 | B | 0.20 → 0.20 | $28.05 → $29.53 |
| F1 | C | 0.10 → 0.10 | $24.69 → $26.18 |
| F1 | D | 0.15 → 0.15 | $34.14 → $35.74 |
| F1 | E | 0.05 → 0.05 | $40.59 → $42.40 |
| F1 | F | 0.03 → 0.03 | $29.35 → $30.84 |
| F1 | H | 0.05 → 0.05 | $26.65 → $27.87 |
| F2 | A | 0.40 → 0.40 | $36.94 → $36.99 |
| F2 | B | 0.20 → 0.20 | $29.53 → $29.58 |
| F2 | C | 0.10 → 0.10 | $26.18 → $26.61 |
| F2 | D | 0.15 → 0.15 | $35.74 → $35.79 |
| F2 | E | 0.05 → 0.05 | $42.40 → $42.96 |
| F2 | F | 0.03 → 0.03 | $30.84 → $30.84 |
| F2 | H | 0.05 → 0.05 | $27.87 → $27.92 |
| F3 | A | 0.40 → 0.40 | $36.99 → $36.46 |
| F3 | B | 0.20 → 0.20 | $29.58 → $29.08 |
| F3 | C | 0.10 → 0.10 | $26.61 → $26.09 |
| F3 | D | 0.15 → 0.15 | $35.79 → $35.30 |
| F3 | E | 0.05 → 0.05 | $42.96 → $42.42 |
| F3 | F | 0.03 → 0.03 | $30.84 → $30.62 |
| F3 | H | 0.05 → 0.05 | $27.92 → $27.56 |
| F4 | A | 0.40 → 0.40 | $36.46 → $35.85 |
| F4 | B | 0.20 → 0.20 | $29.08 → $28.58 |
| F4 | D | 0.15 → 0.15 | $35.30 → $34.73 |
| F4 | E | 0.05 → 0.05 | $42.42 → $41.68 |
| F4 | H | 0.05 → 0.05 | $27.56 → $27.16 |
| F5 | A | 0.40 → 0.40 | $35.85 → $35.88 |
| F5 | B | 0.20 → 0.20 | $28.58 → $28.60 |
| F5 | C | 0.10 → 0.10 | $26.09 → $26.12 |
| F5 | D | 0.15 → 0.15 | $34.73 → $34.75 |
| F5 | E | 0.05 → 0.05 | $41.68 → $41.71 |
| F5 | F | 0.03 → 0.03 | $30.62 → $30.59 |
| F5 | H | 0.05 → 0.05 | $27.16 → $27.15 |

```json
[
  {"name": "European Repair", "probability": 0.40, "fair_value": 35.88},
  {"name": "European Attrition", "probability": 0.20, "fair_value": 28.60},
  {"name": "Collision Moat Erodes", "probability": 0.10, "fair_value": 26.12},
  {"name": "Specialty Sale", "probability": 0.15, "fair_value": 34.75},
  {"name": "Insurer Adoption Broadens", "probability": 0.05, "fair_value": 41.71},
  {"name": "Whole Company Sale", "probability": 0.03, "fair_value": 30.59},
  {"name": "Creditor Restructuring", "probability": 0.02, "fair_value": 0.00},
  {"name": "Europe Exit", "probability": 0.05, "fair_value": 27.15}
]
```