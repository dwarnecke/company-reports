# MP Materials | Refute | December 16, 2026

The corrected probability-weighted fair value is **$5.44 per NYSE common share**, down from **$6.74**. The largest correction was to carry a full rare-earth price cycle into the terminal year. The original model used prices from a recovered year in perpetuity. The evidence supports keeping all seven outcome probabilities.

## Findings and evidence

Source locations below refer to documents retrieved December 16, 2026. Filing and contract amounts are sourced. Forecast timing, cycle averages, margins and probabilities are judgments. Financial schedules and valuation effects are derived. Amounts are in USD millions unless indicated.

### Futures and outcome structure

I wrote the six 2036 stories before searching for evidence. The strongest challenge was that a competing supply chain already has several of the pieces it needs. Lindian produced first concentrate at Kangankunde on December 7 and identified an export route and processing partners. Neo has made commercial shipments of sintered magnets to a Tier 1 traction-motor customer. USA Rare Earth announced a 2027 capital plan and staged US magnet capacity on December 14. These developments give buyers credible alternatives on origin and qualification. The public records establish neither a sustained low clearing price for separated NdPr nor displacement of a named MP contract. They strengthen the mechanism for B and the competitive pressure inside A. They also weaken the case for a permanent return premium on MP’s new capital. [Lindian, *First Rare Earth Concentrate Produced at Kangankunde*, pp. 1–2](https://announcements.asx.com.au/asxpdf/20261208/pdf/077l925581hqd5.pdf), [Neo, *Advances to Commercial Production at its European Magnet Facility*, operating milestones](https://www.neomaterials.com/neo-advances-commercial-production-magnet-facility/), [USA Rare Earth, December 14 Form 8-K, Exhibit 99.2, capital plan and magnet capacity](https://www.sec.gov/Archives/edgar/data/1970622/000121390026129151/ea031537401ex99-2.htm)

The outcomes remain distinct. A, B and C depend on different sources of marginal NdPr supply and different long-run clearing prices. Each includes a downturn. D requires a separately funded, qualified expansion beyond current nameplate. E loses federal operating support. F retains a willing federal partner and fails industrially. G requires the financing window to close and creditors to take control. The paths depend on continued access to Mountain Pass, qualified buyers and refinancing or owner funding. The current mine permits and contracts support continuity, and the public evidence did not establish a separate likely permit-loss event. The latest issuer filings and release index available during this review contained no operating disclosure after the valuation cutoff. [MP September 2026 Form 10-Q, Notes 8, 12 and 14 and Item 2](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [SEC, MP Materials filing history](https://www.sec.gov/edgar/browse/?CIK=1801368&owner=exclude), [MP Materials, *Investor News*, 2026 index](https://investors.mpmaterials.com/investor-news/)

### F1 and F2 | Near-term sales and the cheap-feed formula

**F1.** MP had collected all required GM precursor prepayments by September 30. Its remaining delivery obligation was **$27.6m**, expected to be satisfied within a year, and MP says it anticipates no further precursor sales to GM upon fulfillment. I used the Q3 **$18.623m** precursor sales as the estimated Q4 precursor component of the existing **$22m** total Magnetics forecast. That leaves **$8.977m** for fiscal 2027 and zero for fiscal 2028. The old run used $49m in fiscal 2027 before period weighting and $24m in P2. No disclosed replacement contract supports those amounts. After calendar weighting, P1 revenue falls by **$38.01m** and P2 by **$24.00m** across all going concerns. The Q4 split between precursor and finished magnets remains an estimate. [MP September 2026 Form 10-Q, Note 14 and Item 2, Magnetics revenue](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [MP Q3 earnings release, Magnetics segment](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000056/mpmcq32026er.htm)

**F2.** The Model’s PowerShell expression `(MinD 6 ($year-5)*2)` passed the multiplication outside the second argument. The executed savings were $1, $2, $3, $4 and $5 per kg in P6–P10. The corrected expression applies $2, $4, $6, $6 and $6. The $6 cap remains a judgment. The low-cost project studies substantiate the possibility of cheaper feed, with differences in processing stage and by-product credits limiting comparability to MP’s finished oxide. [Original model script](/C:/Users/Dylan/projects/company-reports/MP/MP-20261216T194729Z-acfd/workings/02-model-dcf.ps1:175), [Meteoric, *Caldeira Definitive Feasibility Study*, p. 14, Table 5](https://announcements.asx.com.au/asxpdf/20260731/pdf/0727x27kg8sksr.pdf#page=14)

### F3 and F4 | Terminal economics and the moat test

**F3.** The model’s P3 and P4 NdPr prices are 70% and 44% of their respective centers, followed by a recovery. The earlier terminal calculation took P10’s unshocked merchant prices. USGS shows NdPr falling from about **$124/kg in 2022 to $55/kg in 2024**. The four-exporter trade measure in Research fell **44%**. That measure covers several rare-earth compounds and is sensitive to export mix. The earlier 2011–16 downturn also supports treating recurrent price stress as material, although the peak and trough product quotes differ. The public series does not establish the exact frequency of future downturns. I use the modeled ten-year cycle as the terminal averaging window. [USGS, *Mineral Commodity Summaries 2026*, Rare Earths, price table](https://pubs.usgs.gov/periodicals/mcs2026/mcs2026.pdf#page=156), [World Bank WITS and UN Comtrade, HS 284690, 2022 exporter table](https://wits.worldbank.org/trade/comtrade/en/country/ALL/year/2022/tradeflow/Exports/partner/WLD/product/284690), [2024 exporter table](https://wits.worldbank.org/trade/comtrade/en/country/ALL/year/2024/tradeflow/Exports/partner/WLD/product/284690), [Molycorp, Chapter 11 Disclosure Statement, business history and liquidation analysis](https://www.sec.gov/Archives/edgar/data/1489137/000110465916120339/a16-11036_1ex99d1.htm)

The terminal benchmark is **91.4%** of the recovered NdPr price and **97.2%** of recovered specialty-material sales, calculated from the existing cycle factors. The model carries the lower NdPr price into magnet realizations at its existing 0.36 kg/kg linkage and into D’s purchased feed cost. It carries the lower specialty sales into costs at the existing 56% direct-cost ratio. Terminal receivables, inventory and trade payables follow the adjusted bases. Saleable volumes and the finite 10X payments follow the operating paths already modeled. In B, the lower-price operator stops the residual launch spending and lets legacy PP&E depreciation fall toward the modeled physical sustaining requirement as excess book value runs off. That leaves **$13.7m of terminal EBIT** and about **$7.8m** of operating cash after tax and net investment, before financing. The replacement requirement and timing are judgments. The lender and preferred claims still absorb most of the operating economics.

**F4.** Mountain Pass’s grade, infrastructure and tenure are advantages in Materials. Its principal county permits extend to **2042**. The technical plan contemplates further mine life subject to additional permitting and development. The record supports a benefit on the installed asset. Replacement ore, competing qualified separation and finite permits leave insufficient evidence for an **11.50%** perpetual return on incremental capital. The prior **12.74%** Lynas benchmark is derived from one year’s after-tax segment EBIT divided by average segment assets less liabilities. It reflects the existing asset base and that year’s realizations. MP’s comparable book operating-return proxies were **25.44% in FY2022**, **−13.16% in FY2024**, **−7.36% in FY2025** and **−1.62% in the September 2026 TTM**. The last two exclude the PPA upfront asset and its amortization on a consistent basis. There is no demonstrated excess return at the consolidated scale through a cycle. A, C, E and F now use **`R = r = 9.46%`**, as B and D already did. The moat finding leaves each operating margin as determined by its operating costs and prices. [SRK, *Mountain Pass Mine Technical Report Summary*, §§1.11, 18 and 22 and the county permit table](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000008/mpmcexhibit961123125.htm), [Lynas FY2026 Annual Report, Note A.2](https://cdn-api.markitdigital.com/apiman-gateway/ASX/asx-research/1.0/file/2924-03126303-6A1340354), [MP FY2022 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1801368/000180136823000009/mp-20221231.htm), [MP FY2025 Form 10-K, consolidated statements and Notes 6–8](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000008/mp-20251231.htm)

The other two barriers are finite contractual rights. The NdPr price protection ends on **December 31, 2035** and includes a 30% upside share after the production milestone. The 10X exhibit specifies the purchase, facilitation and true-up mechanisms, with upside sharing tied to syndicated sales. Its public schedules have redactions, and eligible costs and payment dates cannot be reconstructed precisely. Six thousand saleable tonnes can coexist with capability at nameplate. I retained the contract ramp and the two-year post-P10 run-off in A–D. The terminal merchant margin in every outcome excludes both forms of support. [MP September 2026 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [Price Protection Agreement, §§1–6](https://www.sec.gov/Archives/edgar/data/1801368/000119312525157310/d43796dex106.htm), [10X Offtake Agreement, §§2, 3 and 6](https://www.sec.gov/Archives/edgar/data/1801368/000119312525157310/d43796dex105.htm)

### Operating, funding and timing checks

- **Period 1.** December 17, 2026–December 16, 2027 uses 15/92 of Q4 2026 and 350/365 of FY2027. The **$131m** Q4 sales judgment compares with Q3’s **$147.655m** reported revenue, which included a **$31.6m** mixed heavy-rare-earth sale. The Q4 judgment allows for shipment growth and the first finished-magnet sales. P1 oxide production is **5.05 kt**, with **5.10 kt** in FY2027, consistent with management’s outlook of more than 5 kt and a later-weighted magnet ramp. The **$136.25m** Q4 net capex estimate comes from the midpoint of $500–600m guidance less **$413.75m** spent through September. I kept the estimated stub cash use because no December balance sheet was available. [MP September 2026 Form 10-Q, cash-flow statement and Item 2](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [MP Q3 2026 earnings call, management production and magnet outlook](https://stockanalysis.com/stocks/mp/transcripts/726799-q3-2026/)

- **Margin recovery and reinvestment.** In A, merchant EBIT recovers from **−$330.1m in P4 to $119.1m in P5** as oxide prices recover, 10X sales rise and plant overhead is spread across more output. Merchant EBIT rises by a further **$176.5m** on **$381.2m** of added P5–P10 sales, before the cycle normalization. D’s P10 merchant EBIT is only about **9 cents higher per dollar of sales above A** because the additional module buys feed at market and has its own capital and conversion costs. The 115 inventory days plus the strategic buffer and the 64 payable days remain approximations of working capital at commercial scale. SBC stays in operating expense. P1 A SBC is **$46.8m**, versus **$45.2m** in the reported TTM. The **$37m** forecast grant total remains an estimate. Texas disclosed **$43.4m** of its $53.5m capital grant still unrecognized after September, subject to eligible costs and approvals. That award ceiling does not establish new cash receipt timing. [MP September 2026 Form 10-Q, Notes 5, 6 and 13–16](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [MP Northlake announcement, investment and commissioning](https://mpmaterials.com/news/mp-materials-selects-northlake-texas-as-the-site-of-10x-a-new-us-rare-earth-magnet-manufacturing-campus/)

- **Financing and tax.** September liquidity was **$1,337.911m**. The estimated stub gives **$1,232.747m** at valuation, of which **$732.747m** adds to value after holding **$500m** for the covenant. The switch to leverage and interest-coverage tests occurs by the June 2027 test, or earlier on reaching the contractual EBITDA threshold. The ongoing $150m operating reserve and the model’s covenant EBITDA and coverage calculations are proxies. Positive borrowing is capped in the stress years, interest is charged on opening principal, and the March 2030 note maturity is refinanced at the applicable rate. Owner cash fills cash deficits with the share count held fixed. That convention is particularly important in E and F, where terminal operations still earn positive NOPAT but fixed financial claims and interim losses leave the current common with zero in the model. The cash-tax projection uses federal and estimated state NOLs, available credits and the scheduled 45X phaseout. Actual credit eligibility, state loss usage and refinancing spreads remain uncertain. [MP September 2026 Form 10-Q, Notes 4, 8, 10, 12 and 15](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [MP FY2025 Form 10-K, income taxes note](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000008/mp-20251231.htm), [26 U.S.C. §45X](https://uscode.house.gov/us/usc/119-124/t26/s45X/)

- **Constants, size and fade.** The December 15 Treasury 10-year nominal par yield of **4.84%** was the latest available at the valuation cutoff. Damodaran’s December 1 trailing-12-month adjusted-payout premium was **4.62%**. This gives exactly **`r = 0.0946`**. `g = 0.0225`, and `L = $966.593m / $2,315.633m = 0.4174206361716213`. The $966.593m is September book debt including equipment notes. Opening face debt after the stub is **$1,041.968m**. The denominator of **180.420821m** includes **178.267976m** filed common shares and **2.152845m** outstanding RSUs and PSUs. P5/P10 nominal sales stay within 25% of Research’s sizes for each outcome, even before converting those sizes from their 2026-dollar price basis. P10 sales growth runs **2.1%–3.7%** across the six paths. The P8 freeze sensitivity carries the four prescribed ratios forward and retains dated support. The base perpetuity reinvests **23.78%** of terminal NOPAT. [US Treasury, *Daily Treasury Par Yield Curve Rates*, December 15 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?data=daily_treasury_yield_curve&page=20), [Damodaran, *Equity Risk Premiums*, December 1 adjusted-payout series](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [MP September 2026 Form 10-Q, cover and Notes 8, 12, 16 and 18](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm)

### Outside views and consensus

The source ranking for this review was **issuer filings and executed exhibits**, then **attributed sell-side research with its method available and detailed independent research**, then **estimate and rating aggregators**, then **commentary and automated summaries**. The public Penmark initiation had a usable forecast and valuation bridge. The public D.A. Davidson, BofA and BMO records were target and rating recaps. I could verify their dates and stated ratings, with conflicting coverage of the direction of one revision, but could not verify their cash-flow schedules, diluted denominators or discount rates. I used MarketScreener and S&P Global displays for consensus diagnostics. The lower-ranked summaries supplied no underlying cash flows to reconcile. [Penmark, *MP Materials Initiation*, December 5, Tables 9–12](https://penmarkresearch.com/reports/mp-initiation-2026-12-05/read), [Benzinga, *MP Analyst Ratings*, December 14 entry](https://www.benzinga.com/analyst-stock-ratings?tickers=MP), [Stock Analysis, *MP Materials Analyst Ratings*, November entries](https://stockanalysis.com/stocks/mp/ratings/), [GuruFocus, December 14 D.A. Davidson recap](https://www.gurufocus.com/news/9255429/mp-lowered-by-da-davidson-to-65-price-target)

**F5.** Penmark’s cash bridge led me back to MP’s Apple deferred-revenue footnote. The **$200m** prepayment agreement is milestone-dependent, **$80m** had been received or was due at September, and **$4.2m** of that balance was current. The old aggregate liability concealed the possible timing and unwind of the remaining funding. I used milestone receipts of **$45m / $45m / $30m** in P1–P3 for A–D and F, timed to qualification, shipments and the targeted 2028 recycling commissioning. E’s slower path collects **$25m / $25m / $15m / $15m** in P1–P4. These are my timing judgments from the primary agreement disclosures and each path’s operations. In A–D and F, the Apple liability releases **$8m / $32m / $35m / $35m / $30m / $25m / $20m / $15m** over P1–P8. E releases **$4m / $15m / $20m / $25m / $26m / $25m / $25m / $20m**. The release changes cash conversion on product sales already forecast. D retains the advances for its separate hypothetical module. I also netted the disclosed **$7.9m** matched DoW contract-fulfillment asset and deferred reimbursement at opening. MP’s noncash Apple financing accretion and matching later revenue do not add net owner cash. The exact milestone dates and future collections are undisclosed. [Penmark initiation, Table 10 and customer-prepayment discussion](https://penmarkresearch.com/reports/mp-initiation-2026-12-05/read), [MP September 2026 Form 10-Q, Notes 9, 13 and 14](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [MP Fall 2026 Overview, p. 13, recycling commissioning](https://s25.q4cdn.com/570172628/files/doc_downloads/2026/11/MP-Materials-Overview-Fall-2026.pdf#page=13)

**F7–F8.** Penmark’s **$14.13** base DCF is dated December 4. A 12-day roll using its published 13.02% merchant cost of equity gives **$14.19** as a date-only diagnostic. Its final share denominator of 180.42m matches this run to its reported precision. It discounts unlevered segment cash flows at **12.22% merchant, 9.52% magnets and 7.02% DoW**, runs to FY2040, uses **2.00%** terminal growth and separately values tax shields, working capital and fixed claims. This run discounts owner cash flow at 9.46%, uses P10 as its last explicit operating year and values the support tail separately. The public report lacks the complete schedules to rebase its value on all those terms. Its $134/kg real oxide assumption is a different operating premise from A’s $105/kg and closer to C’s restricted-supply branch. Its quoted oxide cost includes fixed site costs and reflects 45X, and its magnet conversion fee differs from this model’s finished-magnet sales price. SRK’s reserve price deck and the filed 10X contract do not establish a replacement price or cost path. Penmark’s commercial syndication upside is a credible prospect inside the existing 10X footprint. The primary record shows a reservation program with undisclosed volumes, fees and returns. Binding prices and quantities above the contractual earnings threshold would support reassessment. [Penmark initiation, Tables 9 and 11–12, 10X and syndication sections](https://penmarkresearch.com/reports/mp-initiation-2026-12-05/read), [SRK Technical Report, §§16 and 18](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000008/mpmcexhibit961123125.htm), [MP September 2026 Form 10-Q, Item 2, Project Swarm](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [10X Offtake Agreement, §§3.2 and 6.3](https://www.sec.gov/Archives/edgar/data/1801368/000119312525157310/d43796dex105.htm)

**F9–F10.** The public MarketScreener snapshot shows FY2027/FY2028 sales of **$666.6m/$951.4m** and consolidated net income of **$6.119m/$147.2m**. Its Q4 FY2026 estimates were **$120.3m/−$29.71m** for sales and net income, and Q4 FY2027 was **$195.7m/$27.08m**. I anchored to the annual series, added 15/92 of the preceding December quarter and removed 15/92 of the ending December quarter. Q4 FY2028 was unavailable, so I removed 15/366 of FY2028. Separately published quarterly and annual means aggregate different submissions and do not sum reliably. The EPS column is derived from date-aligned net income on **180.420821m** shares. Published EPS means use differing earnings definitions and denominators and cannot be reliably re-based directly. MarketScreener’s displayed **178.268m** shares match the filed basic count. The share-count correction needed for comparison is the disclosed stock awards. [MarketScreener, *Projected Income Statement*, annual and quarterly, and *Financial Ratios*, EPS and share count](https://www.marketscreener.com/quote/stock/MP-MATERIALS-CORP-108730348/finances/), [Stock Analysis, S&P Global *Financial Forecast*, revenue and EPS](https://stockanalysis.com/stocks/mp/forecast/), [MP September 2026 Form 10-Q, cover and Notes 16 and 18](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm)

The gaps are **consensus consolidated net income minus A’s normalized common net income**. The model deducts **$30.94m** each year for the 7% economic preferred charge on its rolled opening claim. That is a quantified basis difference against consolidated net income. MP also reported **$10.8m** of PPA upfront amortization in Q3 and **$32.9m** through nine months, and earned income on cash investments. The aggregate consensus gives no component forecasts for those items, taxes, qualifying SBC adjustments or the timing of 10X reimbursements. The full basis and thus the pure margin residual are **not computable**. The reported scale effect multiplies the revenue gap by A’s negative net margin. The rest of the gap, after that scale effect and the known preferred basis, is **$80.46m** in P1 and **$224.03m** in P2. The model series covers 98% of outcome probability and is shown conditional on the paths with operating schedules. G has only a recovery forecast, so its P1/P2 earnings are unavailable. [MP September 2026 Form 10-Q, Notes 3, 4, 9, 12 and 18 and Item 2](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [MarketScreener, *Projected Income Statement* and *Financial Ratios*](https://www.marketscreener.com/quote/stock/MP-MATERIALS-CORP-108730348/finances/)

## Corrections and recheck

I rebuilt the original values from the input drivers before reading the outside research. The independent PowerShell calculation reproduced **60 annual rows, six terminals, seven original values and all 28 original sensitivities**. After the five applied findings, I reran the paths, checked each operating balance and recalculated terminal net investment as `(g / R) × NOPAT`. Discounting multiplies `1 + r` once per year, with cash at period end. The original G waterfall still has **$1,070m** of proceeds against approximately **$1,629m** of senior claims in P4, for **−$2.16** per share before the zero floor. It receives no going-concern schedule. [Independent recomputation](/C:/Users/Dylan/projects/company-reports/MP/MP-20261216T194729Z-acfd/workings/03-refute-recompute.ps1), [Table and JSON checks](/C:/Users/Dylan/projects/company-reports/MP/MP-20261216T194729Z-acfd/workings/03-refute-diagnostics.ps1)

### Changed operating schedules

Periods end December 16 in 2027–36. Figures are rounded to the nearest $1m. EBIT includes the dated support and credits earned in the period. Common income deducts the preferred charge. To reconcile end assets to end claims, add **$442.0m** of preferred to end debt and common book equity. The full-precision balances reconcile.

| ID/P | Materials / Magnetics | EBIT | Interest / tax / common NI | Capex / DD&A / ΔWC / other | Δ debt | Owner CF | PP&E / WC / other assets | End debt / common book |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A/1 | 512 / 47 | −31 | 36 / 0 / −98 | 580 / 128 / −386 / −10 | 0 | −154 | 2241 / 358 / −6 | 1042 / 1109 |
| A/2 | 591 / 131 | −17 | 36 / 0 / −84 | 536 / 158 / −14 / −6 | 0 | −442 | 2620 / 344 / −12 | 1042 / 1468 |
| A/3 | 393 / 233 | −2 | 36 / 0 / −68 | 330 / 181 / 18 / −4 | 0 | −231 | 2768 / 362 / −16 | 1042 / 1631 |
| A/4 | 242 / 363 | 68 | 60 / 0 / −23 | 206 / 191 / 59 / −1 | 31 | −66 | 2783 / 422 / −16 | 1073 / 1674 |
| A/5 | 493 / 692 | 244 | 68 / 1 / 144 | 166 / 192 / 13 / 4 | −4 | 149 | 2757 / 435 / −12 | 1069 / 1669 |
| A/6 | 527 / 773 | 299 | 68 / 15 / 185 | 166 / 191 / 28 / 5 | 3 | 181 | 2732 / 463 / −7 | 1072 / 1673 |
| A/7 | 555 / 833 | 322 | 68 / 22 / 201 | 169 / 190 / 11 / 5 | −2 | 204 | 2711 / 474 / −3 | 1070 / 1670 |
| A/8 | 578 / 886 | 338 | 68 / 54 / 185 | 177 / 189 / 25 / 5 | 7 | 175 | 2699 / 499 / 2 | 1077 / 1680 |
| A/9 | 598 / 924 | 355 | 69 / 73 / 182 | 188 / 189 / 6 / 5 | 4 | 177 | 2698 / 505 / 7 | 1082 / 1686 |
| A/10 | 613 / 953 | 397 | 69 / 84 / 213 | 201 / 189 / 9 / 5 | 11 | 198 | 2710 / 514 / 12 | 1093 / 1702 |
| B/1 | 512 / 47 | −31 | 36 / 0 / −98 | 580 / 128 / −386 / −10 | 0 | −154 | 2241 / 358 / −6 | 1042 / 1109 |
| B/2 | 411 / 121 | −23 | 36 / 0 / −89 | 536 / 158 / 10 / −6 | 0 | −473 | 2620 / 369 / −12 | 1042 / 1493 |
| B/3 | 275 / 208 | −13 | 36 / 0 / −80 | 330 / 181 / 9 / −4 | 0 | −234 | 2768 / 378 / −16 | 1042 / 1647 |
| B/4 | 174 / 325 | 55 | 60 / 0 / −36 | 206 / 191 / 53 / −1 | 28 | −75 | 2783 / 431 / −16 | 1070 / 1686 |
| B/5 | 349 / 588 | 189 | 68 / 0 / 90 | 166 / 192 / 22 / 4 | 0 | 90 | 2757 / 452 / −12 | 1070 / 1686 |
| B/6 | 372 / 659 | 254 | 68 / 8 / 147 | 166 / 191 / 24 / 5 | 1 | 145 | 2732 / 476 / −7 | 1071 / 1687 |
| B/7 | 390 / 711 | 278 | 68 / 16 / 163 | 169 / 190 / 6 / 5 | −4 | 169 | 2711 / 482 / −3 | 1067 / 1681 |
| B/8 | 405 / 748 | 295 | 68 / 20 / 176 | 177 / 189 / 18 / 5 | 4 | 170 | 2699 / 500 / 2 | 1071 / 1688 |
| B/9 | 417 / 782 | 299 | 68 / 52 / 148 | 188 / 189 / 2 / 5 | 2 | 145 | 2698 / 502 / 7 | 1074 / 1691 |
| B/10 | 427 / 798 | 149 | 68 / 21 / 29 | 201 / 189 / −32 / 5 | −6 | 38 | 2710 / 470 / 12 | 1068 / 1682 |
| C/1 | 512 / 47 | −31 | 36 / 0 / −98 | 580 / 128 / −386 / −10 | 0 | −154 | 2241 / 358 / −6 | 1042 / 1109 |
| C/2 | 802 / 148 | 201 | 36 / 0 / 134 | 536 / 158 / 10 / −6 | 160 | −89 | 2620 / 368 / −12 | 1202 / 1332 |
| C/3 | 532 / 269 | 19 | 40 / 0 / −53 | 330 / 181 / −23 / −4 | 0 | −175 | 2768 / 346 / −16 | 1202 / 1455 |
| C/4 | 322 / 402 | 82 | 69 / 1 / −18 | 206 / 191 / 66 / −1 | 34 | −65 | 2783 / 412 / −16 | 1235 / 1502 |
| C/5 | 670 / 827 | 526 | 79 / 36 / 380 | 166 / 192 / 59 / 4 | 15 | 358 | 2757 / 470 / −12 | 1251 / 1523 |
| C/6 | 718 / 931 | 527 | 80 / 106 / 310 | 166 / 191 / 32 / 5 | 5 | 304 | 2732 / 503 / −7 | 1256 / 1530 |
| C/7 | 754 / 1011 | 564 | 80 / 123 / 330 | 169 / 190 / 14 / 5 | −1 | 331 | 2711 / 517 / −3 | 1255 / 1529 |
| C/8 | 781 / 1083 | 592 | 80 / 130 / 350 | 177 / 189 / 27 / 5 | 8 | 339 | 2699 / 544 / 2 | 1263 / 1540 |
| C/9 | 805 / 1128 | 615 | 81 / 136 / 367 | 188 / 189 / 7 / 5 | 5 | 361 | 2698 / 552 / 7 | 1268 / 1547 |
| C/10 | 826 / 1160 | 749 | 81 / 170 / 466 | 201 / 189 / 11 / 5 | 12 | 450 | 2710 / 563 / 12 | 1279 / 1563 |
| D/1 | 512 / 47 | −31 | 36 / 0 / −98 | 580 / 128 / −386 / −10 | 0 | −154 | 2241 / 358 / −6 | 1042 / 1109 |
| D/2 | 591 / 131 | −17 | 36 / 0 / −84 | 536 / 158 / −14 / −6 | 0 | −442 | 2620 / 344 / −12 | 1042 / 1468 |
| D/3 | 393 / 233 | −2 | 36 / 0 / −68 | 351 / 181 / 18 / −4 | 0 | −252 | 2789 / 362 / −16 | 1042 / 1652 |
| D/4 | 242 / 363 | 67 | 60 / 0 / −24 | 292 / 192 / 19 / −1 | 50 | −94 | 2890 / 382 / −16 | 1092 / 1722 |
| D/5 | 469 / 768 | 250 | 70 / 2 / 148 | 397 / 198 / −36 / 4 | 70 | 50 | 3089 / 346 / −12 | 1162 / 1819 |
| D/6 | 496 / 961 | 324 | 74 / 16 / 202 | 422 / 211 / 14 / 5 | 96 | 68 | 3300 / 360 / −7 | 1258 / 1953 |
| D/7 | 535 / 1155 | 350 | 80 / 23 / 215 | 391 / 224 / 69 / 5 | 100 | 76 | 3467 / 429 / −3 | 1358 / 2093 |
| D/8 | 576 / 1381 | 370 | 87 / 64 / 189 | 299 / 235 / 99 / 5 | 70 | 91 | 3530 / 528 / 2 | 1428 / 2191 |
| D/9 | 620 / 1615 | 409 | 91 / 81 / 206 | 263 / 239 / 86 / 5 | 48 | 139 | 3554 / 614 / 7 | 1476 / 2258 |
| D/10 | 636 / 1682 | 462 | 95 / 94 / 243 | 284 / 241 / 32 / 5 | 33 | 196 | 3597 / 647 / 12 | 1509 / 2304 |
| E/1 | 512 / 47 | −31 | 36 / 0 / −98 | 521 / 128 / −370 / −10 | 0 | −111 | 2182 / 374 / −6 | 1042 / 1067 |
| E/2 | 555 / 66 | −52 | 36 / 0 / −118 | 219 / 154 / −31 / −6 | 0 | −146 | 2247 / 343 / −12 | 1042 / 1094 |
| E/3 | 393 / 77 | −274 | 36 / 0 / −340 | 109 / 158 / −35 / −4 | −37 | −289 | 2198 / 308 / −16 | 1005 / 1043 |
| E/4 | 229 / 74 | −315 | 68 / 0 / −414 | 96 / 156 / −36 / −1 | −40 | −358 | 2138 / 272 / −16 | 965 / 987 |
| E/5 | 526 / 121 | 9 | 71 / 0 / −94 | 92 / 153 / 44 / 4 | −5 | −86 | 2077 / 316 / −12 | 960 / 980 |
| E/6 | 556 / 144 | 35 | 71 / 0 / −67 | 94 / 149 / 16 / 5 | −14 | −47 | 2022 / 333 / −7 | 946 / 960 |
| E/7 | 586 / 163 | 57 | 70 / 0 / −44 | 101 / 146 / 9 / 5 | −13 | −26 | 1977 / 342 / −3 | 933 / 942 |
| E/8 | 625 / 183 | 82 | 69 / 0 / −18 | 108 / 144 / 26 / 5 | −2 | −15 | 1941 / 368 / 2 | 930 / 939 |
| E/9 | 679 / 225 | 128 | 69 / 0 / 28 | 115 / 142 / 13 / 5 | −4 | 34 | 1913 / 381 / 7 | 926 / 933 |
| E/10 | 694 / 233 | 136 | 69 / 0 / 37 | 121 / 141 / 6 / 5 | −4 | 42 | 1893 / 387 / 12 | 922 / 928 |
| F/1 | 512 / 47 | −31 | 36 / 0 / −98 | 580 / 128 / −386 / −10 | 0 | −154 | 2241 / 358 / −6 | 1042 / 1109 |
| F/2 | 591 / 118 | −21 | 36 / 0 / −87 | 510 / 158 / −17 / −6 | 0 | −417 | 2594 / 341 / −12 | 1042 / 1439 |
| F/3 | 425 / 122 | −43 | 36 / 0 / −110 | 298 / 179 / 3 / −4 | 0 | −227 | 2712 / 344 / −16 | 1042 / 1556 |
| F/4 | 254 / 107 | −149 | 71 / 0 / −251 | 150 / 187 / 9 / −1 | −12 | −235 | 2675 / 353 / −16 | 1030 / 1540 |
| F/5 | 616 / 173 | 51 | 77 / 0 / −57 | 124 / 185 / −1 / 4 | −24 | −23 | 2614 / 351 / −12 | 1006 / 1506 |
| F/6 | 651 / 211 | 83 | 75 / 0 / −22 | 124 / 182 / 20 / 5 | −14 | −3 | 2556 / 372 / −7 | 992 / 1486 |
| F/7 | 685 / 245 | 111 | 74 / 0 / 6 | 128 / 179 / 8 / 5 | −16 | 29 | 2504 / 379 / −3 | 975 / 1463 |
| F/8 | 726 / 277 | 140 | 72 / 0 / 37 | 137 / 176 / 24 / 5 | −4 | 43 | 2465 / 403 / 2 | 971 / 1457 |
| F/9 | 751 / 307 | 164 | 72 / 2 / 58 | 149 / 174 / 6 / 5 | −6 | 66 | 2440 / 409 / 7 | 965 / 1449 |
| F/10 | 775 / 318 | 178 | 72 / 5 / 70 | 158 / 173 / 8 / 5 | −1 | 71 | 2425 / 418 / 12 | 965 / 1448 |

The valuation adds **$732.747m** of excess assets to each going concern. Incremental conversion and warrant claims are zero at the base modeled values under the existing intrinsic-value convention. The securities retain contractual optionality, and the model excludes option time value. Terminal other reinvestment is approximately **$5.0m** in each path.

| ID | P11 sales | EBIT | NOPAT | R | Net investment | DD&A / capex / ΔWC | Net borrowing | Common NI | Owner CF | Forecast PV / terminal PV / 10X tail PV | Unfloored value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1522.5 | 226.3 | 168.6 | 9.46% | 40.1 | 193.2 / 220.3 / 8.0 | 16.7 | 86.0 | 62.6 | −180.3 / 351.7 / 55.5 | 5.32 |
| B | 1199.1 | 13.7 | 10.2 | 9.46% | 2.4 | 161.9 / 152.3 / 7.0 | 1.0 | −71.2 | −72.6 | −372.3 / −407.8 / 65.0 | 0.10 |
| C | 1923.2 | 603.2 | 449.4 | 9.46% | 106.9 | 193.2 / 286.1 / 9.0 | 44.6 | 357.7 | 295.5 | 693.0 / 1659.7 / 33.1 | 17.29 |
| D | 2265.9 | 291.1 | 216.8 | 9.46% | 51.6 | 246.6 / 282.3 / 10.9 | 21.5 | 114.1 | 84.0 | −470.1 / 471.9 / 55.5 | 4.38 |
| E | 882.6 | 75.6 | 56.3 | 9.46% | 13.4 | 144.3 / 147.5 / 5.2 | 5.6 | −25.2 | −33.0 | −764.5 / −185.5 / 0.0 | −1.20 |
| F | 1044.4 | 111.2 | 82.9 | 9.46% | 19.7 | 177.1 / 186.0 / 5.8 | 8.2 | −1.1 | −12.6 | −746.7 / −70.8 / 0.0 | −0.47 |

| ID | P5 size → forecast | P10 size → forecast | P10 vs size | P10 operating / merchant margin | P10 growth | P11 normalized margin |
|---|---:|---:|---:|---:|---:|---:|
| A | 1,131 → 1,185 | 1,353 → 1,566 | +15.8% | 25.3% / 18.9% | 2.8% | 14.9% |
| B | 906 → 937 | 1,073 → 1,224 | +14.2% | 12.2% / 1.9% | 2.1% | 1.1% |
| C | 1,413 → 1,496 | 1,698 → 1,986 | +17.0% | 37.7% / 34.8% | 2.8% | 31.4% |
| D | 1,185 → 1,238 | 2,022 → 2,319 | +14.7% | 19.9% / 15.6% | 3.7% | 12.8% |
| E | 596 → 646 | 778 → 927 | +19.1% | 14.7% / 14.7% | 2.6% | 8.6% |
| F | 729 → 788 | 921 → 1,093 | +18.7% | 16.3% / 16.3% | 3.3% | 10.6% |

## Futures

| Angle | Story | Strongest evidence today, cited | Outcome that covers it |
|---|---|---|---|
| Trend | By 2036 MP sells more separated oxides and finished magnets, with qualification costs and working capital delaying cash returns. | Commercial GM magnet qualification, greater NdPr production, and the transition out of precursor sales. [MP Q3 2026 results, operating highlights](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000056/mpmcq32026er.htm) | A, with the precursor transition corrected by F1 |
| Downside | 10X is built, but cheap qualifying supply wins orders after protections end and lenders and preferred holders absorb the remaining economics. | The 2022–24 NdPr drawdown, new concentrate supply, and the filed 2030 note maturity. [USGS price table](https://pubs.usgs.gov/periodicals/mcs2026/mcs2026.pdf#page=156), [Lindian first concentrate, p. 1](https://announcements.asx.com.au/asxpdf/20261208/pdf/077l925581hqd5.pdf), [MP September Form 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm) | B if the company finances through it, G if creditors take control |
| Attacker | An allied supply chain combines Brazilian feed and local magnets. Qualified buyers dual-source and use their second supplier in renewal negotiations. | USA Rare Earth’s funded expansion plan and Neo’s first commercial Tier 1 deliveries. [USA Rare Earth December 14 Form 8-K, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1970622/000121390026129151/ea031537401ex99-2.htm), [Neo, Narva commercial shipments](https://www.neomaterials.com/neo-advances-commercial-production-magnet-facility/) | Conditions A, drives B if it changes clearing prices |
| Break | Either federal support fails or Northlake misses a qualification milestone. MP stops construction and the smaller operating footprint carries the existing debt. | Offtake conditions, scheduled funding and MP’s stated appropriation and operating risks. [10X Offtake Agreement, §§2, 6 and 10](https://www.sec.gov/Archives/edgar/data/1801368/000119312525157310/d43796dex105.htm), [MP September Form 10-Q, forward-looking risks and Item 2](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm) | E for funding withdrawal, F for industrial failure |
| Upside | 10X qualifies, another customer pays to underwrite expansion, or slow allied capacity keeps regional prices high after the next cycle. | Apple shows the underwriting mechanism. Swarm provides access to existing 10X slots, with future prices and volumes undisclosed. [MP September Form 10-Q, Note 14 and Item 2](https://www.sec.gov/Archives/edgar/data/1801368/000180136826000057/mp-20260930.htm), [Apple, July 2025 supply announcement](https://www.apple.com/newsroom/2025/07/apple-expands-us-supply-chain-with-500-million-dollar-commitment-to-mp-materials/) | D for separate financing, C for sustained scarcity |
| Other | A Saudi partner funds a refinery and MP provides technology, or a rare-earth-free magnet takes enough uses to lower NdPr clearing prices. | The Saudi term sheet and Niron’s 1,500-ton Sartell plan and Honda investment establish real development paths. The public disclosures leave JV economics, funding and replacement volumes unsettled. [Maaden, Saudi Exchange binding term sheet announcement](https://www.saudiexchange.sa/wps/portal/saudiexchange/newsandreports/issuer-news/issuer-announcements/issuer-announcements-details/?anCat=61&anId=91640&cs=1211&locale=en), [Niron, Sartell construction milestone and Honda investment](https://nironmagnetics.com/niron-magnetics-marks-steel-raising-at-sartell-manufacturing-site/) | Saudi participation conditions A–D, broad substitution can drive B |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The forecast continued GM precursor sales beyond the remaining $27.6m commitment disclosed in MP’s September Form 10-Q, Note 14 and Item 2. | Confirmed, applied | −$0.04 |
| F2 | Calculation error | The original PowerShell argument grouping applied a $1/kg annual cheap-feed increment in B in place of the $2/kg expression in the Model script. | Confirmed, applied | +$0.03 |
| F3 | Assumption | The terminal formula carried a recovered P10 price year into perpetuity despite the cycle documented by USGS and UN Comtrade. | Confirmed, applied | −$1.26 |
| F4 | Assumption | MP’s permitted mine life and Lynas’s single-year segment return fail to support an 11.50% return on new terminal capital in A, C, E and F. | Confirmed, applied | −$0.11 |
| F5 | Outside discrepancy | Penmark’s detailed independent research exposed the missing milestone schedule for Apple prepayments, and MP’s Form 10-Q Notes 9 and 14 support an explicit schedule with different timing. | Partly confirmed, applied | +$0.08 |
| F6 | Assumption | USA Rare Earth, Lindian and Neo establish alternate supply routes without disclosed displacement of MP’s contracted buyers at scale. | Rejected | — |
| F7 | Outside discrepancy | Penmark’s independent SOTP uses different oxide and plant economics whose use as replacement inputs is unsupported by the SRK report and the filed 10X agreement. | Rejected | — |
| F8 | Outside discrepancy | Aggregated sell-side recaps and Penmark’s independent syndication case provide no binding commercial prices or quantities beyond the Swarm reservation program disclosed in MP’s Form 10-Q. | Rejected | — |
| F9 | Outside discrepancy | MarketScreener’s consensus aggregator implies higher near-term sales and profits, with MP’s guidance and filings insufficient to establish the estimated difference. | Rejected | — |
| F10 | Outside discrepancy | MarketScreener’s aggregator shows 178.268m outstanding shares, which MP’s cover identifies as basic shares and Note 16 supplements with the separately counted awards. | Rejected | — |

## Workings

“Modeled” is the original value, and “recomputed” is the independent result before applying findings. The corrected results follow in the outcome table.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $6.96 | $6.96 |
| B | $0.00 | $0.00 |
| C | $19.75 | $19.75 |
| D | $5.90 | $5.90 |
| E | $0.13 | $0.13 |
| F | $1.00 | $1.00 |
| G | $0.00 | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | MarketScreener consolidated, date-aligned | 654.31 | −3.14 | −0.02 |
| 1 | Consensus after model preferred charge | 654.31 | −34.08 | −0.19 |
| 1 | Model probability-weighted, conditional on paths with operating forecasts | 558.30 | −97.74 | −0.54 |
| 1 | A, Managed Diversification | 558.30 | −97.74 | −0.54 |
| 2 | MarketScreener consolidated, date-aligned | 944.32 | 145.58 | 0.81 |
| 2 | Consensus after model preferred charge | 944.32 | 114.64 | 0.64 |
| 2 | Model probability-weighted, conditional on paths with operating forecasts | 718.89 | −54.24 | −0.30 |
| 2 | A, Managed Diversification | 722.19 | −83.66 | −0.46 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | +94.60 | +30.94 preferred. Full basis not computable. | −16.81 | Not computable. Residual including unidentified basis +80.46. |
| 2 | +229.24 | +30.94 preferred. Full basis not computable. | −25.73 | Not computable. Residual including unidentified basis +224.03. |

## Sensitivities

All amounts are floored USD per share. In B, the lower discount rate gives more weight to early losses and the negative terminal cash flow to common.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $5.91 | $4.84 | $4.74 | $6.74 |
| B | $0.00 | $0.46 | $0.03 | $0.00 |
| C | $19.90 | $15.25 | $15.48 | $20.18 |
| D | $5.02 | $3.87 | $3.18 | $4.37 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| F | $0.00 | $0.00 | $0.00 | $1.21 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Managed Diversification | 0.45 | $5.32 |
| B | Abundant Feedstock | 0.15 | $0.10 |
| C | Restricted Supply | 0.15 | $17.29 |
| D | Commercial Replication | 0.10 | $4.38 |
| E | Federal Withdrawal | 0.08 | $0.00 |
| F | Industrial Bottleneck | 0.05 | $0.00 |
| G | Balance Sheet Restructuring | 0.02 | $0.00 |

**Weighted fair value | $5.44 per share.** The printed probabilities sum to **1.00** and the printed values give **$5.4405** before final rounding.

## Change log

Each row is the before and after for that finding, in application order. For rows held at the floor, the parentheses give the unfloored change.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.45 → 0.45 | $6.96 → $6.91 |
| F1 | B | 0.15 → 0.15 | $0.00 → $0.00 (raw −$0.07 → −$0.11) |
| F1 | C | 0.15 → 0.15 | $19.75 → $19.71 |
| F1 | D | 0.10 → 0.10 | $5.90 → $5.85 |
| F1 | E | 0.08 → 0.08 | $0.13 → $0.07 |
| F1 | F | 0.05 → 0.05 | $1.00 → $0.94 |
| F2 | B | 0.15 → 0.15 | $0.00 → $0.19 |
| F3 | A | 0.45 → 0.45 | $6.91 → $5.35 |
| F3 | B | 0.15 → 0.15 | $0.19 → $0.00 |
| F3 | C | 0.15 → 0.15 | $19.71 → $17.56 |
| F3 | D | 0.10 → 0.10 | $5.85 → $4.28 |
| F3 | E | 0.08 → 0.08 | $0.07 → $0.00 |
| F3 | F | 0.05 → 0.05 | $0.94 → $0.00 |
| F4 | A | 0.45 → 0.45 | $5.35 → $5.22 |
| F4 | C | 0.15 → 0.15 | $17.56 → $17.21 |
| F4 | E | 0.08 → 0.08 | $0.00 → $0.00 (raw −$1.24 → −$1.28) |
| F4 | F | 0.05 → 0.05 | $0.00 → $0.00 (raw −$0.52 → −$0.58) |
| F5 | A | 0.45 → 0.45 | $5.22 → $5.32 |
| F5 | B | 0.15 → 0.15 | $0.00 → $0.10 |
| F5 | C | 0.15 → 0.15 | $17.21 → $17.29 |
| F5 | D | 0.10 → 0.10 | $4.28 → $4.38 |
| F5 | E | 0.08 → 0.08 | $0.00 → $0.00 (raw −$1.28 → −$1.20) |
| F5 | F | 0.05 → 0.05 | $0.00 → $0.00 (raw −$0.58 → −$0.47) |

```json
[
  {"name": "Managed Diversification", "probability": 0.45, "fair_value": 5.32},
  {"name": "Abundant Feedstock", "probability": 0.15, "fair_value": 0.10},
  {"name": "Restricted Supply", "probability": 0.15, "fair_value": 17.29},
  {"name": "Commercial Replication", "probability": 0.10, "fair_value": 4.38},
  {"name": "Federal Withdrawal", "probability": 0.08, "fair_value": 0.00},
  {"name": "Industrial Bottleneck", "probability": 0.05, "fair_value": 0.00},
  {"name": "Balance Sheet Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```