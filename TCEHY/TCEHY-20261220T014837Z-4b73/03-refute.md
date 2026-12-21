# Tencent Holdings (TCEHY) — Refute

**Revised fair value is $67.26 per ADS as of December 19, 2026, down from $68.25.** Tencent’s November earnings call indicated that quarterly **cash** capex could fluctuate around RMB65 billion through 2027. The prior model missed that outlook and used RMB184.37 billion of equipment cash spending in period 1 for the most likely outcome. I raised it to RMB260.40 billion, kept lease additions and compute advances separate, and rolled the additional capital, depreciation, debt and interest through the forecasts. No outcome or probability changed. [Tencent, Q3 2026 results, pp. 12 and 17](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=17), [Tencent November 18 earnings call, Bernstein Q&A, transcript hosted by ROIC AI](https://www.roic.ai/quote/TCEHY/transcripts/2026-year/3-quarter).

## Challenge and evidence

I wrote the ten-year failure stories before searching and recorded my initial findings before reading outside valuations. The independent PowerShell build starts with filed nine-month revenue and balance-sheet inputs, then applies the stated product volume, price, costs and capital drivers. It calculates cash investment from changes in net operating assets and independently rebuilds owner cash flow and the DCF. It reproduced all nine original per-ADS values before the capex correction. This checks the implementation against its inputs. The primary-source work tests the inputs themselves. [Pre-mortem](<C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261220T014837Z-4b73/workings/03-refute-premortem.md>), [Findings recorded before outside valuation review](<C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261220T014837Z-4b73/workings/03-refute-findings-before-outside.md>), [Independent rebuild](<C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261220T014837Z-4b73/workings/03-refute-rebuild.ps1>).

Period 1 ends December 19, 2027. Its fiscal splice and revenue drivers still hold. In A, the resulting $135.13 billion of sales is above the annualized Q3 run rate. The build allows FY2027 advertising and cloud growth below their latest year-on-year readings of 19% and 35%, while carrying forward the group’s larger late-2026 sales base. Corrected first-period EBIT margin is 29.49%, against 28.53% filed in Q3. P2 falls to 22.08% as the modeled demand downturn coincides with depreciation on the larger fleet. The model retains the existing cost and depreciation policies. The timing of individual deployments is private. The largest P5 or P10 revenue difference from Research is E’s P10 at **20.58%**. [Tencent, Q3 2026 results, MD&A and income statement](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf), [Tencent, Q3 results presentation summary, cloud growth](https://www.youtube.com/watch?v=Q3vKnXnpl1g).

The most consequential remaining assumption is funding. The **92.769710851%** financing share recomputes from the specified September operating capital base. Tencent demonstrated access to debt in October. The amount it could borrow against future investment is uncertain, especially in B, which reaches **$464.9 billion** of financing debt by P20. Setting ordinary net new borrowing to zero drops the weighted value to **$55.30**. In comparison, removing the terminal return premium alone, with explicit investments and margins held fixed, reduces weighted value by **$0.24**. The financing convention matters considerably more than the premium. [Tencent, September financial position, pp. 20–21](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=20), [Tencent, October pricing supplements and capital structure](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200202.pdf).

The moat tests support keeping **M1**, the private communications network, and the conditional **M2**, native merchant and ad distribution. The customer evidence for M2 is the performance of native conversion and ad placements. Interoperable wallets and Alibaba’s agent shopping show where its reach ends. **M3**, accumulated progression and social groups in existing games, remains title-specific. Supercell’s ability to improve retention in one title and end another supports that treatment. The **16%** terminal return in A, B, D, F and I is below the model’s **34.3%** latest TTM and **57.3%** FY2025 operating book-return estimates. These are historical accounting returns, with expensed development and different capital vintages. They bound the judgment without establishing the marginal return. In C, E and G, setting \(R=r\) leaves the surviving businesses’ operating margins intact. [Tencent, Q3 operating metrics and strategic review](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=4), [Alibaba, Taobao and Qwen shopping workflow](https://home.alibabagroup.com/en-US/document-1991231293551017984), [Supercell, Brawl Stars 2025 review](https://supercell.com/brawlstars/en/blog/community/2025-in-review-franks-blog-post/), [Supercell, studio review and Squad Busters](https://supercell.com/en/news/the-best-games-havent-been-made-yet/), [Tencent, Annual Report 2025, financial statements](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0409/2026040901231.pdf).

C is a competitive loss of customer discovery, E a mandated change in access, F a change in permitted game economics, and I a migration of player communities. The causes differ even where the cash-flow effects overlap. If an external or contractual shock ends in parent default, its recovery belongs in H. D and G describe solvent separations with different assets and cash rights. I found no verified change in Tencent’s filing record after the valuation date through this review’s cutoff, which is also December 19 local time. The newest HKEX entry was the December 18 board-meeting notice. [HKEX, Tencent disclosure history through December 19](https://www1.hkexnews.hk/search/titlesearch.xhtml?category=0&market=SEHK&stockId=7609), [Tencent, December 18 board notice](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1218/2026121801473.pdf), [Tencent, October pricing supplement, corporate structure and default terms](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200202.pdf).

## Futures

All source checks below were retrieved December 19, 2026, U.S. Central time.

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| The fleet build lasts longer. Low returns and committed spending cause lenders to ration new money. | Near-term capex and the ability to fund nearly all net investment with debt. | The earnings call places peak cash capex through 2027. October note issuance demonstrates access today, while the public terms give no commitment to future advances. [Tencent, call Q&A](https://www.roic.ai/quote/TCEHY/transcripts/2026-year/3-quarter), [Tencent, October note terms](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200202.pdf). | **F1, F4.** H covers loss of access that ends in default. |
| Imported accelerator restrictions delay frontier training and degrade products together. | Compute prepaid or ordered will arrive at adequate cost and quality. | BIS limits certain remote access. DeepSeek used both NVIDIA and Ascend to train its December update, showing partial substitution. [BIS, Remote Access Rule FAQ](https://www.bis.gov/media/documents/faq-12.1.2026.pdf), [DeepSeek, December 14 API changelog](https://api-docs.deepseek.com/updates/). | **D** if restrictions cause a lasting market separation. **F6** tests a broad capacity shortfall without separation. |
| Efficient domestic compute earns scarcity rents, or Tencent buys more inference as a service and needs less owned capacity. | Efficiency gains largely pass through to buyers and mature gross capital remains high. | Huawei published a faster chip roadmap. CXMT names Tencent among customers, but also names its rivals. A Tencent customer’s cloud framework requires comparison with other suppliers. [Huawei, September 17 keynote](https://www.huawei.com/en/news/2026/9/hc-wang-keynote), [CXMT, 2026 interim report, business review](https://static.cninfo.com.cn/finalpage/2026-08-29/1225529543.PDF#page=12), [Chenqi Technology, November circular, cloud pricing and caps](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1116/2026111601505.pdf#page=30). | **B** covers monetized utilization. **F6, F16** test a distinct lower-capital or scarcity-rent path. |
| Weixin agent commerce drives higher ad yield and fees without enterprise compute becoming a major profit pool. | Existing ad and merchant yields omit a new source of earnings. | Native closed-loop tools are operating. The Visa agent-commerce agreement is exploratory and discloses no transaction yield. [Tencent, Q3 Marketing Services and strategy](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf), [Tencent and Visa, October 29 agreement](https://www.tencent.com/tencent-and-visa-announce-strategic-partnership-to-enhance-global-payment-and-commerce-experiences/). | **A** covers ongoing closed-loop monetization. **F5** tests a separate upside. |
| Other agents become the starting point for shopping. Users still chat in Weixin, while Tencent loses paid conversion. | Messaging activity protects commerce yield. | Alibaba’s Qwen integration provides another route to discovery, decisions and checkout. [Alibaba, Taobao and Qwen launch](https://home.alibabagroup.com/en-US/document-1991231293551017984). | **C.** |
| Bank wallets displace Weixin’s payment routing without a Tencent-specific order. | Open payment rails preserve enough processor volume and yield. | The e-CNY programme adds interest on eligible wallet balances and broadens connections to banks. Tencent can still process merchants reached through other wallets. [Hong Kong Government, March 25 LegCo reply](https://www.info.gov.hk/gia/general/202603/25/P2026032500231p.htm), [PBoC, China Financial Stability Report 2026, p. 82](https://www.gdjr.gov.cn/attachment/0/0/902/48961.pdf#page=90), [Tencent, inbound payment initiatives](https://www.tencent.com/en-us/articles/2202338.html). | **F7.** Different cause from E. |
| Commercial restrictions cascade into inaccessible assets and parent acceleration. Conversely, documented normal remittances release cash over time. | Group asset marks proxy for cash available to the parent. | Note 48(e) describes restrictions and normal channels. SAFE specifies documentation for dividend remittances. Bond terms describe acceleration. [Tencent, Annual Report 2025, note 48(e)](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0409/2026040901231.pdf#page=272), [SAFE, remittance Q&A, pp. 2–3](https://www.safe.gov.cn/qingdao/file/file/20260811/2524d8d5a8ff443b9d2deed34abb526d.pdf#page=2), [Tencent, October prospectus, default terms](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200202.pdf#page=121). | **G or H** according to which rights survive. **F3** tests accessible surplus. |
| Creator platforms win social play, or cheaper production and localization refill incumbent franchises faster. | Lost payer groups can be replaced at the modeled cost. | Creator economics are visible in Roblox’s filings. Supercell’s results show that retention improvements and title exits can coexist. [Roblox, Q3 2026 Form 10-Q, operating metrics and expenses](https://www.sec.gov/Archives/edgar/data/1315098/000162828026068253/rblx-20260930.htm), [Supercell, studio review](https://supercell.com/en/news/the-best-games-havent-been-made-yet/). | **I** covers migration. Better title replacement is an upside within **A**. |

## Findings

The outside appraisals span both sides of this run. The strongest high case assigns more value to protected core earnings and discretionary AI spending. The strongest low case assigns less value to fleet returns and a longer cash drain. Neither gives a fully reconcilable forecast and share bridge in its accessible version. The more transparent low DCF shows how its choice of discount rate alone moves its value by nearly $20 per ADS. The outside arguments were checked against the company and counterparty evidence before deciding whether any additional changes were warranted.

| ID | Type | Finding and source | Disposition | Signed effect per ADS on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The original P1 cash capex fell materially below the November management outlook. Re-anchored FY2027 cash spending, the Q4 2026 stub and all affected ledger balances using the issuer’s cash basis. [Tencent Q3 filing, p. 17](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=17), [Tencent call, Bernstein Q&A](https://www.roic.ai/quote/TCEHY/transcripts/2026-year/3-quarter). | **Confirmed** | **−$0.99560** |
| F2 | Calculation error | RMB86.0 billion is derived Q3 compute prepayment flow, separate from cash capex. The original forecast’s RMB100 billion closing stock was an estimate. Possible refunds are disclosed in the call without amounts or dates. [Tencent Q3 filing, p. 17](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=17), [Tencent call Q&A](https://www.roic.ai/quote/TCEHY/transcripts/2026-year/3-quarter). | Rejected | — |
| F3 | Assumption | Mainland restrictions are real and qualified remittances are possible. The estimated exclusion would add at most $2.70 per ADS if fully accessible before tax or delay. No current cash-location and distributable-surplus schedule supports that add-back. [Tencent Annual Report 2025, note 48(e)](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0409/2026040901231.pdf#page=272), [SAFE remittance Q&A](https://www.safe.gov.cn/qingdao/file/file/20260811/2524d8d5a8ff443b9d2deed34abb526d.pdf#page=2). | Partly confirmed | — |
| F4 | Assumption | Treating the September debt fraction as marginal funding has a large valuation effect. The September ratio and October issuance verify the arithmetic and access at that date. Evidence is insufficient to set a different lender advance rate. [Tencent Q3, pp. 20–21](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=20), [October issue](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200033.pdf). | Partly confirmed | — |
| F5 | Assumption | Internal agent commerce and external shopping agents are both credible. Signed exploratory work and a functioning native channel leave the size of an incremental consumer-only profit pool unproven. A and C remain the pertinent paths. [Tencent–Visa agreement](https://www.tencent.com/tencent-and-visa-announce-strategic-partnership-to-enhance-global-payment-and-commerce-experiences/), [Alibaba Qwen shopping launch](https://home.alibabagroup.com/en-US/document-1991231293551017984). | Partly confirmed | — |
| F6 | Assumption | Measurable domestic chip substitution weakens a permanent inference-shutdown thesis. Rival access to the same chips also weakens a Tencent-specific scarcity rent. Group shipment terms remain private. [DeepSeek December 14 release](https://api-docs.deepseek.com/news/news261214/), [Huawei roadmap](https://www.huawei.com/en/news/2026/9/hc-wang-keynote), [CXMT 2026 interim report](https://static.cninfo.com.cn/finalpage/2026-08-29/1225529543.PDF#page=12). | Partly confirmed | — |
| F7 | Assumption | Bank-run e-CNY adoption is a distinct route to disintermediation. There is evidence of adoption and changed wallet economics, with insufficient evidence of lost Tencent processor volume or fees at material scale. [Hong Kong Government, LegCo reply](https://www.info.gov.hk/gia/general/202603/25/P2026032500231p.htm), [PBoC, Financial Stability Report, p. 82](https://www.gdjr.gov.cn/attachment/0/0/902/48961.pdf#page=90). | Partly confirmed | — |
| F8 | Assumption | The case for removing all terminal premiums fails. Native ad and transaction economics support a modest premium where control persists, while game progression and new cloud activity lack comparable persistence evidence. [Tencent FY2025 Marketing Services MD&A](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0318/2026031800388.pdf#page=9), [Tencent Annual Report 2025](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0409/2026040901231.pdf). | Rejected | — |
| F9 | Calculation error | The share proxy, 9.60% rate, timing, balance-sheet roll, owner cash flows and original per-ADS results survived the rebuild. Point-in-time dilution remains estimated. [Tencent Q3, note 6(b)](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=33), [U.S. Treasury, December 18 10-year par yield](https://home.treasury.gov/), [Damodaran, December 1 adjusted payout ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). | Rejected | — |
| F10 | Assumption | Commercial restrictions and parent cash access can fail together. The existing outcomes already cover the affected operating perimeter and the terminal claim waterfall. The HKEX record supplies no trigger requiring a probability change. [HKEX, Tencent disclosures](https://www1.hkexnews.hk/search/titlesearch.xhtml?category=0&market=SEHK&stockId=7609), [Tencent, October prospectus](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200202.pdf). | Rejected | — |
| F11 | Outside discrepancy | Morningstar’s **HKD780**, or **$99.60 per ADS** at run FX, uses October 20 data. Its equity-research deck supports the protected-core thesis qualitatively. Its accessible page gives no forecast horizon, share denominator or rate, and the company call keeps spending high through P1. [Morningstar, slide 31](https://morningstar-reports.pitchbook.com/G7PA2CIQDNEXFHL2P42IP6AR3Y.pdf#page=31), [Tencent Q3 call](https://www.roic.ai/quote/TCEHY/transcripts/2026-year/3-quarter). | Partly confirmed | — |
| F12 | Outside discrepancy | Astrada’s post-Q3 **$35–$40 per TCEHY ADS** bear case accurately identifies cash pressure and export risk. Its public summary omits the horizon, rate and denominator. The filing identifies a large advance within Q3 cash outflow and domestic inference has evidence of substitution. [Astrada Advisors, public summary](https://seekingalpha.com/article/4970684-tencent-q3-2026-ai-capex-burn-and-export-control-cloud-roi-visibility-downgrade-to-sell), [Tencent Q3 filing, p. 17](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=17), [DeepSeek API changelog](https://api-docs.deepseek.com/updates/). | Partly confirmed | — |
| F13 | Outside discrepancy | IWA gives **$45.55 at 12.5%** and **$65.39 at 10.0%** per TCEHY ADS, with FY2027 and FY2030 FCF of $7.5 billion and $37 billion. Its public summary gives partial cash-flow and rate disclosure, with no complete share, lease, funding or terminal bridge. Corrected A produces only **$1.21 billion** of P1 owner cash before incremental borrowing, so the apparent near-term optimism depends on the cash-flow definition. [IWA Research, DCF quick insights](https://seekingalpha.com/article/4974853-tencent-a-strong-margin-of-safety-amid-an-expensive-ai-race), [Tencent Q3 filing, liquidity](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=17). | Partly confirmed | — |
| F14 | Outside discrepancy | DBS’s November 27 **HKD580**, or **$74.06 per ADS**, combines 16× FY2027 adjusted earnings with HKD64 for listed investments. This is a transparent multiple-based target with no long-term rate or diluted share bridge. Its RMB165 billion FCF is before lease payments. Prosus corroborates the cited $500 million WorkBuddy annualized gross rate over seven days. The short measurement window leaves recurring cash margins open. [DBS, Tencent company update](https://www.dbs.com.sg/treasures-private-client/aics/templatedata/article/generic/data/en/GR/AXJ/700_HK.xml), [Prosus HY2027 results presentation, p. 40](https://www.prosus.com/~/media/Files/P/prosus-corp-v2/results-reports-and-events-archive/latest-results/hy2027/hy2027-results-presentation.pdf#page=40). | Partly confirmed | — |
| F15 | Outside discrepancy | Fidelity’s December 15 half-year investor letter gives first-party portfolio rationale for Weixin’s network and core earnings with no stand-alone horizon, discount rate, share count or cash valuation. The issuer confirms ad traction, while its cash statement shows how much of those earnings the build presently consumes. [Fidelity, Half-year Financial Report, Tencent spotlight](https://markets.ft.markitdigital.com/data/announce/full?dockey=600-202612150200PR_NEWS_PRUKDSCL_0009-1), [Tencent Q3 results](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf). | Partly confirmed | — |
| F16 | Outside discrepancy | Rhodium’s December industry report identifies supply constraints and a shift toward domestic chips. It is detailed industry research without a Tencent cash appraisal, and its Tencent procurement figures cannot be verified in the supplier disclosures. Chenqi’s sourcing terms support competition on prices for cloud capacity. [Rhodium, *Winter Is Coming*, pp. 9–11](https://rhg.com/wp-content/uploads/2026/12/Winter-Is-Coming-The-Diminishing-Edge-of-Chinese-AI-Models.pdf#page=10), [Chenqi, November circular, pricing terms](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1116/2026111601505.pdf#page=30). | Partly confirmed | — |

## Workings

These are the independent values before applying F1. The corrected values appear in the change log and final outcome table.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $74.76 | $74.76 |
| B | $73.68 | $73.68 |
| C | $61.75 | $61.75 |
| D | $67.81 | $67.81 |
| E | $58.74 | $58.74 |
| F | $65.44 | $65.44 |
| G | $15.14 | $15.14 |
| H | $0.00 | $0.00 |
| I | $60.37 | $60.37 |

### Corrected schedules

I used RMB65.1 billion as the midpoint for Q4 2026 cash capex and four times that figure as A’s P1 physical cash spending. This is a forecast interpretation of management’s quarterly outlook. Across continuing cases, the incremental P1 spending preserves their original differences in equipment needs. A’s P1 capex including new leases is **$40.68 billion**. The Q4 change reduces eligible excess assets by **$0.40 billion**. The existing downturn, cash-advance paths and product revenue schedules carry through the rebuild.

USD billions. NI is normalized profit to common. Owner cash excludes D’s $10.50 billion of after-tax P3 sale proceeds, which is included in its explicit PV below. G’s $55.00 billion dedicated P3 repayment is separate from ordinary net borrowing. Net operating assets reconcile to debt, minority capital and common capital. The unchanged H recovery remains floored at zero. [Corrected, unrounded annual ledger](<C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261220T014837Z-4b73/workings/03-refute-corrected-annual.csv>).

| ID | P | Sales | EBIT / NI | Capex / D&A / ΔWC / content | Net borrowing / owner cash | Net op assets / debt / minority / common |
|---|---:|---:|---:|---:|---:|---:|
|A|1|135.1|39.9/29.8|40.7/14.7/−1.4/4.0|26.6/27.8|126.0/115.7/12.9/−2.6|
|A|2|131.0|28.9/20.4|27.0/20.4/−1.7/3.9|8.2/19.8|134.8/123.9/12.9/−2.0|
|A|3|153.7|39.1/28.1|28.0/23.0/−1.5/4.6|7.5/27.5|142.8/131.4/12.9/−1.4|
|A|4|175.4|48.8/35.4|29.0/25.4/−3.9/5.3|4.5/35.0|147.7/135.9/12.9/−1.1|
|A|5|189.5|53.3/38.6|29.3/27.5/−4.6/5.7|2.6/38.4|150.6/138.6/12.9/−0.9|
|A|6|203.7|58.2/42.2|32.6/29.4/−3.4/6.1|5.5/41.8|156.6/144.1/12.9/−0.4|
|A|7|217.3|62.6/45.4|36.3/31.6/−1.3/6.5|9.1/44.7|166.4/153.2/12.9/0.3|
|A|8|230.0|66.4/48.1|39.5/34.1/−1.3/6.9|10.1/47.3|177.3/163.4/12.9/1.1|
|A|9|241.4|69.6/50.1|43.5/36.8/−1.3/7.2|11.7/49.2|189.9/175.0/12.9/2.0|
|A|10|251.2|71.9/51.5|47.0/39.8/−1.3/7.5|12.5/50.5|203.3/187.5/12.9/3.0|
|B|1|136.7|38.0/28.2|47.1/14.7/1.6/4.1|35.3/25.4|135.4/124.5/12.9/−2.0|
|B|2|133.7|26.1/17.8|33.7/21.6/0.5/4.0|15.5/16.6|152.1/140.0/12.9/−0.8|
|B|3|159.6|36.4/25.4|35.7/25.3/2.3/4.8|16.2/24.2|169.6/156.2/12.9/0.5|
|B|4|187.5|47.2/33.4|38.4/28.9/1.2/5.6|15.2/32.2|185.9/171.4/12.9/1.7|
|B|5|208.2|52.9/37.3|40.8/32.4/−1.5/6.2|12.3/36.3|199.2/183.6/12.9/2.6|
|B|6|227.3|58.1/41.0|44.8/35.7/0.0/6.8|14.8/39.8|215.1/198.4/12.9/3.8|
|B|7|246.3|63.2/44.5|50.6/39.2/−0.2/7.4|17.3/43.1|233.7/215.7/12.9/5.1|
|B|8|264.7|67.7/47.4|55.5/43.3/−0.3/7.9|18.4/46.0|253.5/234.0/12.9/6.6|
|B|9|281.9|71.7/49.9|58.4/47.5/−0.5/8.5|17.5/48.5|272.3/251.5/12.9/7.9|
|B|10|297.4|75.3/52.1|60.6/51.6/−0.7/8.9|15.9/50.9|289.5/267.4/12.9/9.2|
|B|11|315.2|78.6/54.3|66.2/55.5/−0.1/9.5|18.6/52.8|309.6/286.1/12.9/10.6|
|B|12|333.9|81.8/56.2|71.3/59.8/−0.2/10.0|19.8/54.7|331.0/305.9/12.9/12.2|
|B|13|353.4|85.0/58.2|76.6/64.4/−0.2/10.6|21.0/56.6|353.6/326.9/12.9/13.8|
|B|14|373.9|88.3/60.2|82.0/69.2/−0.3/11.2|22.0/58.5|377.3/348.9/12.9/15.5|
|B|15|390.8|90.3/61.2|82.9/74.1/−0.4/11.7|18.6/59.7|397.4/367.5/12.9/17.0|
|B|16|408.2|93.1/62.9|87.1/78.4/−0.5/12.2|18.9/61.4|417.8/386.5/12.9/18.5|
|B|17|426.1|96.0/64.6|91.3/82.8/−0.5/12.8|19.2/63.1|438.5/405.7/12.9/20.0|
|B|18|444.4|99.0/66.5|95.5/87.3/−0.6/13.3|19.5/65.0|459.5/425.1/12.9/21.5|
|B|19|463.1|102.1/68.4|99.9/91.8/−0.7/13.9|19.7/66.8|480.7/444.9/12.9/23.0|
|B|20|482.1|105.3/70.3|104.2/96.4/−0.7/14.5|20.0/68.8|502.3/464.9/12.9/24.6|
|C|1|134.3|38.7/28.7|38.7/14.7/−1.4/4.0|24.7/26.8|123.9/113.8/12.9/−2.8|
|C|2|130.2|28.1/19.6|25.0/20.0/−1.7/3.9|6.7/19.0|131.1/120.5/12.9/−2.3|
|C|3|146.4|34.8/24.6|25.2/22.2/−1.5/4.4|5.5/24.1|137.0/126.0/12.9/−1.8|
|C|4|161.0|41.4/29.4|25.3/24.0/−3.9/4.8|2.1/29.3|139.3/128.1/12.9/−1.7|
|C|5|169.0|43.5/30.8|24.9/25.5/−4.3/5.1|0.1/30.8|139.4/128.2/12.9/−1.7|
|C|6|180.0|47.3/33.7|28.7/26.8/−3.2/5.4|3.8/33.4|143.5/132.0/12.9/−1.4|
|C|7|190.3|50.5/35.9|32.3/28.5/−0.5/5.7|8.4/35.3|152.6/140.4/12.9/−0.7|
|C|8|199.6|52.9/37.5|35.5/30.7/−0.4/6.0|9.7/36.7|163.0/150.1/12.9/0.0|
|C|9|207.7|54.7/38.5|39.5/33.0/−0.3/6.2|11.5/37.6|175.5/161.6/12.9/0.9|
|C|10|214.3|55.7/38.8|43.3/35.7/−0.2/6.4|12.8/37.8|189.3/174.5/12.9/1.9|
|D|1|134.9|39.3/29.0|39.0/14.7/−1.4/4.0|25.0/27.0|124.3/114.2/12.9/−2.8|
|D|2|130.7|28.5/19.6|25.4/20.1/−1.7/3.9|6.9/19.1|131.8/121.1/12.9/−2.2|
|D|3|141.0|35.0/24.4|24.4/19.5/−1.2/4.2|7.4/23.8|121.5/128.5/11.3/−18.3|
|D|4|160.8|44.7/31.5|24.9/21.8/−3.1/4.8|4.4/31.2|126.3/132.9/11.3/−18.0|
|D|5|173.5|48.5/34.1|24.6/23.7/−3.7/5.2|2.3/33.9|128.7/135.2/11.3/−17.8|
|D|6|186.4|52.8/37.3|27.3/25.3/−2.5/5.6|4.7/36.9|133.9/140.0/11.3/−17.4|
|D|7|198.6|56.7/40.0|30.3/27.1/−0.8/6.0|7.8/39.4|142.2/147.7/11.3/−16.8|
|D|8|210.0|60.1/42.3|33.0/29.2/−0.8/6.3|8.7/41.6|151.6/156.4/11.3/−16.2|
|D|9|220.3|63.0/44.0|36.5/31.4/−0.7/6.6|10.1/43.3|162.5/166.5/11.3/−15.4|
|D|10|229.2|65.1/45.2|39.6/33.9/−0.7/6.9|11.0/44.3|174.3/177.5/11.3/−14.5|
|E|1|135.1|39.3/29.1|39.4/14.7/−1.4/4.0|25.4/27.1|124.7/114.5/12.9/−2.7|
|E|2|130.7|28.3/19.7|25.8/20.2/−1.7/3.9|7.2/19.1|132.5/121.8/12.9/−2.2|
|E|3|142.8|32.9/23.0|25.8/22.4/−1.5/4.3|5.7/22.5|138.7/127.5/12.9/−1.7|
|E|4|157.1|39.1/27.5|26.1/24.3/−3.4/4.7|2.9/27.2|141.8/130.4/12.9/−1.5|
|E|5|166.2|41.1/28.8|25.9/25.9/−3.8/5.0|1.1/28.7|143.0/131.5/12.9/−1.4|
|E|6|177.2|44.7/31.5|29.4/27.2/−2.7/5.3|4.5/31.1|147.9/136.0/12.9/−1.1|
|E|7|187.4|47.5/33.5|33.0/29.0/−0.5/5.6|8.5/32.8|157.1/144.6/12.9/−0.4|
|E|8|196.6|49.7/34.8|36.0/31.1/−0.4/5.9|9.6/34.1|167.4/154.2/12.9/0.4|
|E|9|204.5|51.3/35.7|39.7/33.5/−0.3/6.1|11.1/34.8|179.5/165.4/12.9/1.2|
|E|10|211.0|52.2/35.9|42.9/36.0/−0.2/6.3|12.0/35.0|192.4/177.4/12.9/2.2|
|F|1|135.1|39.9/29.6|39.3/14.7/−1.4/4.0|25.2/27.6|124.6/114.4/12.9/−2.7|
|F|2|130.1|28.6/19.9|25.6/20.1/−1.7/3.9|7.1/19.3|132.2/121.5/12.9/−2.2|
|F|3|142.9|33.5/23.4|25.9/22.2/−1.5/4.1|5.8/23.0|138.5/127.3/12.9/−1.7|
|F|4|160.6|41.0/29.0|26.5/24.1/−3.4/4.5|3.3/28.7|142.0/130.6/12.9/−1.5|
|F|5|172.8|44.5/31.4|26.6/25.8/−4.0/4.8|1.6/31.3|143.7/132.1/12.9/−1.4|
|F|6|185.9|48.9/34.7|29.5/27.2/−2.9/5.2|4.2/34.4|148.2/136.3/12.9/−1.0|
|F|7|198.4|52.9/37.5|32.5/29.0/−0.6/5.5|7.8/36.9|156.6/144.1/12.9/−0.4|
|F|8|210.0|56.3/39.8|35.2/31.1/−0.5/5.8|8.7/39.2|166.0/152.9/12.9/0.3|
|F|9|220.4|59.2/41.7|38.4/33.3/−0.4/6.1|10.0/40.9|176.7/162.8/12.9/1.0|
|F|10|229.3|61.3/42.9|41.0/35.7/−0.4/6.3|10.5/42.1|188.1/173.3/12.9/1.8|
|G|1|135.1|39.3/28.5|38.1/14.7/−1.4/4.0|24.1/26.6|123.3/113.3/12.9/−2.8|
|G|2|131.0|27.6/18.5|24.4/19.9/−1.7/3.9|6.2/18.0|130.1/119.5/12.9/−2.3|
|G|3|28.2|1.8/−1.5|4.0/6.8/−1.4/0.8|−3.1/−1.2|38.4/61.4/4.6/−27.7|
|G|4|34.4|6.3/2.4|5.0/6.6/−0.1/1.0|−0.7/2.5|37.7/60.8/4.6/−27.7|
|G|5|39.6|7.9/3.7|5.9/6.6/−0.1/1.2|0.3/3.7|38.0/61.1/4.6/−27.7|
|G|6|44.4|9.4/4.8|7.9/6.9/−0.1/1.3|2.1/4.6|40.3/63.2/4.6/−27.6|
|G|7|49.4|10.4/5.5|9.9/7.5/−0.1/1.5|3.5/5.2|44.1/66.7/4.6/−27.3|
|G|8|54.3|11.2/6.0|11.7/8.3/−0.1/1.6|4.5/5.6|49.0/71.2/4.6/−26.9|
|G|9|57.1|11.2/5.8|11.2/9.4/−0.1/1.7|3.2/5.5|52.4/74.4/4.6/−26.7|
|G|10|59.5|11.3/5.7|11.9/10.1/−0.1/1.8|3.3/5.5|55.9/77.7/4.6/−26.4|
|I|1|134.7|39.0/28.9|39.2/14.7/−1.4/4.0|25.2/27.0|124.5/114.4/12.9/−2.7|
|I|2|130.6|28.0/19.5|25.6/20.1/−1.7/3.9|7.1/19.0|132.2/121.5/12.9/−2.2|
|I|3|143.8|32.9/23.0|25.9/22.2/−1.5/4.1|5.8/22.6|138.5/127.4/12.9/−1.7|
|I|4|157.8|38.5/27.2|26.3/24.0/−3.3/4.5|3.1/26.9|141.8/130.5/12.9/−1.5|
|I|5|166.2|40.2/28.2|26.1/25.6/−3.7/4.6|1.3/28.1|143.2/131.7/12.9/−1.4|
|I|6|177.9|43.9/31.0|28.4/26.9/−2.7/4.9|3.4/30.7|146.9/135.1/12.9/−1.1|
|I|7|189.0|47.3/33.4|30.9/28.5/−0.6/5.5|6.6/32.9|154.0/141.7/12.9/−0.6|
|I|8|199.1|50.1/35.3|33.1/30.3/−0.5/5.8|7.6/34.7|161.8/149.0/12.9/−0.1|
|I|9|208.0|52.4/36.8|35.5/32.1/−0.5/5.7|8.0/36.2|170.4/157.0/12.9/0.6|
|I|10|215.3|54.0/37.7|37.4/34.1/−0.4/5.9|8.2/37.1|179.2/165.1/12.9/1.2|

The terminal and equity bridge uses \(r=9.60\%\), \(g=3.00\%\) and **9.124333544 billion diluted ADS equivalents**. Each terminal flow is in the year after its last explicit period.

| ID | Last P | Terminal NI | Terminal investment | Terminal borrowing | Terminal owner cash | PV explicit and sale | PV terminal | Net excess |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 10 | 52.87 | 11.15 | 10.34 | 52.07 | 223.37 | 315.44 | 133.67 |
| B | 20 | 72.25 | 16.43 | 15.24 | 71.06 | 358.60 | 172.14 | 133.67 |
| C | 10 | 39.78 | 14.30 | 13.27 | 38.75 | 185.48 | 234.75 | 133.67 |
| D | 10 | 46.37 | 9.93 | 9.22 | 45.65 | 208.35 | 276.58 | 124.67 |
| E | 10 | 36.81 | 13.35 | 12.39 | 35.85 | 175.67 | 217.18 | 133.67 |
| F | 10 | 44.00 | 9.41 | 8.73 | 43.32 | 191.27 | 262.45 | 133.67 |
| G | 10 | 5.86 | 2.80 | 2.59 | 5.65 | 55.07 | 34.25 | 41.67 |
| I | 10 | 38.76 | 8.33 | 7.72 | 38.15 | 176.33 | 231.14 | 133.67 |

## Consensus

MarketScreener’s December 19 annual estimates for FY2027 and FY2028 are **RMB889.275 billion and RMB971.928 billion of revenue** and **RMB221.852 billion and RMB242.029 billion of parent net income**. For each December 19 period, I added 12/92 of the prior fiscal Q4 consensus and removed 12/92 of the current fiscal Q4 consensus. FY2028 Q4 sales and FY2027–28 Q4 net income use the published FY2025 Q4 share of each annual line because the future quarters are missing. I translated native amounts at RMB6.70269/USD and calculated EPS from aggregate income using the run’s diluted share count. For this diagnostic only, H uses A’s operating lines through the end-P2 acceleration. [MarketScreener, Tencent Projected Income Statement, annual and quarterly tables](https://hk.marketscreener.com/quote/stock/TENCENT-HOLDINGS-LIMITED-3045861/finances/).

The main P1 income difference comes from basis. The model excludes investing, associates and excess-cash income, which are present in reported earnings. In P2, the model also has a sales downturn and committed capacity costs, with the larger P1 fleet increasing depreciation. The consensus series carries rising annual sales through the same interval. These comparisons are diagnostic. [Tencent Q3 2026 results, income statement and non-IFRS reconciliation](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=18).

| Period | Series | Revenue, $bn | Net income, $bn | EPS, $ |
|---|---|---:|---:|---:|
| 1 | Consensus, reported basis | 132.21 | 32.93 | 3.61 |
| 1 | Weighted model, normalized | 135.32 | 29.18 | 3.20 |
| 1 | A, normalized | 135.13 | 29.83 | 3.27 |
| 2 | Consensus, reported basis | 144.64 | 36.01 | 3.95 |
| 2 | Weighted model, normalized | 131.34 | 19.56 | 2.14 |
| 2 | A, normalized | 131.02 | 20.40 | 2.24 |

## Sensitivities

USD per ADS. Rate tests use 8.60% and 10.60%. The no-new-borrowing case refinances existing principal and retains G’s dedicated debt repayment. The peak case includes the associated early capex, D&A and working-capital ratios. In B this compounds the near-term build intensity across a long horizon, so its peak-ratio value declines even with a higher operating margin.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | 85.06 | 65.36 | 62.22 | 68.39 |
| B | 84.29 | 64.41 | 56.61 | 67.57 |
| C | 69.12 | 54.49 | 48.01 | 59.42 |
| D | 76.80 | 59.47 | 56.79 | 61.28 |
| E | 65.50 | 51.95 | 45.40 | 59.05 |
| F | 73.83 | 57.43 | 54.68 | 63.29 |
| G | 15.61 | 13.42 | 10.71 | 16.97 |
| H | 0.00 | 0.00 | 0.00 | 0.00 |
| I | 67.65 | 53.17 | 50.49 | 60.06 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 40% → 40% | $74.76 → $73.70 |
| F1 | B | 20% → 20% | $73.68 → $72.82 |
| F1 | C | 10% → 10% | $61.75 → $60.71 |
| F1 | D | 8% → 8% | $67.81 → $66.81 |
| F1 | E | 7% → 7% | $58.74 → $57.70 |
| F1 | F | 7% → 7% | $65.44 → $64.38 |
| F1 | G | 2% → 2% | $15.14 → $14.36 |
| F1 | I | 5% → 5% | $60.37 → $59.31 |

**Weighted fair value is $67.26 per ADS.** The probabilities sum to **1.00**. The final table and JSON both recompute to **$67.25810** before rounding. The weighted sum using unrounded scenario values is **$67.25754**, which rounds to the same cent. [PowerShell reconciliation](<C:/Users/Dylan/projects/company-reports/TCEHY/TCEHY-20261220T014837Z-4b73/workings/03-refute-report-checks.ps1>).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Platforms Compound | 40% | $73.70 |
| B | Enterprise AI Scales | 20% | $72.82 |
| C | Rival Agents Intercept | 10% | $60.71 |
| D | External Market Separation | 8% | $66.81 |
| E | Platform Access Mandated | 7% | $57.70 |
| F | Game Spending Curbed | 7% | $64.38 |
| G | Contractual Control Breaks | 2% | $14.36 |
| H | Parent Debt Restructuring | 1% | $0.00 |
| I | Game Communities Migrate | 5% | $59.31 |

```json
[
  {"name": "Core Platforms Compound", "probability": 0.4, "fair_value": 73.70},
  {"name": "Enterprise AI Scales", "probability": 0.2, "fair_value": 72.82},
  {"name": "Rival Agents Intercept", "probability": 0.1, "fair_value": 60.71},
  {"name": "External Market Separation", "probability": 0.08, "fair_value": 66.81},
  {"name": "Platform Access Mandated", "probability": 0.07, "fair_value": 57.70},
  {"name": "Game Spending Curbed", "probability": 0.07, "fair_value": 64.38},
  {"name": "Contractual Control Breaks", "probability": 0.02, "fair_value": 14.36},
  {"name": "Parent Debt Restructuring", "probability": 0.01, "fair_value": 0.00},
  {"name": "Game Communities Migrate", "probability": 0.05, "fair_value": 59.31}
]
```