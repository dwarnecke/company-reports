# Baidu refutation

**Corrected fair value is $118.16 per diluted BIDU ADS as of December 16, 2026, up from $118.08.** The independent rebuild reproduced every original outcome value to the cent. Two corrections survived the challenge. The model overstated the cash committed to post-quarter buybacks, and it missed iQIYI tax in two years of the robotaxi outcome. The outcome probabilities are unchanged.

## Independent findings

### Starting figures and model mechanics

I rebuilt the forecasts from the reported balances and the stated operating drivers before opening outside estimates. I re-derived cash flow, debt, minority interest, taxes and terminal value without importing the original annual schedules. The 100 annual operating balance sheets balanced within $1 of capital, and the seven probabilities summed to exactly 1. The pre-fade tests also reproduced, using P7 for A and C, P10 for B, D and F, and P12 for E. All sources were retrieved December 16, 2026. [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/BIDU/BIDU-20261216T161538Z-bd7d/workings/03-refute-recompute.ps1)

- **Discount rate and shares.** The newest available nominal 10-year Treasury par yield at the cutoff was 4.84% on December 15. Damodaran's December 1 trailing-12-month adjusted-payout premium was 4.62%. Their decimal sum is 9.46%. The December return's 2,211,354,192 Class A shares already exclude 363,850 treasury shares, but still include the 17,214,732 shares awaiting cancellation. The denominator properly subtracts the latter once, adds 524,020,320 Class B shares and uses the September quarter's 19 million incremental ordinary shares as the dilution proxy. The result is **342,144,972.5 diluted ADS equivalents** at eight ordinary shares per ADS. [U.S. Treasury, December 2026 daily par yields, December 15 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?%3Bfield_tdr_date_value=2025&page=29&type=daily_treasury_yield_curve) · [Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Baidu, December 16 Form 6-K, Exhibit 99.4, Sections I–II and Note 6](https://www.sec.gov/Archives/edgar/data/1329099/000119312526498383/d135823dex994.htm) · [Baidu, Q3 2026 results, weighted-average shares](https://ir.baidu.com/news-releases/news-release-details/baidu-announces-third-quarter-2026-results)
- **Opening capital and P1.** The September filings support RMB105.149bn of financial borrowings. The lease split adds an estimated RMB2.239bn, using June's operating lease liabilities against September's combined lease balance. Debt of $16.013bn divided by $19.907bn of operating capital produces `L = 80.4399%`. The P1 convention correctly uses 15/92 of forecast Q4 2026 and 350/365 of fiscal 2027. The Q4 revenue input is $4.95bn against the filed Q3 $4.59bn. The sequential bridge assumes higher holiday ad demand and installed cloud capacity. Ad revenue stays below Q4 2025, and the November company materials give directional comments on demand and investment without a numerical consolidated Q4 forecast. Rebuilt P1 revenue ranges from $18.68bn to $20.04bn. P5 and P10 match the six research anchors to displayed precision. [Baidu, Q3 2026 results, operating highlights and consolidated balance sheet](https://ir.baidu.com/news-releases/news-release-details/baidu-announces-third-quarter-2026-results) · [Baidu, H1 2026 Interim Report, Note 8](https://www.sec.gov/Archives/edgar/data/1329099/000119312526394299/d152888dex991.pdf) · [Baidu, Q3 2026 presentation, pp. 3–4](https://ir.baidu.com/static-files/23cafbd4-dbc5-4c25-8e70-f00dbae0d7e2) · [Baidu, FY2025 results, Q4 online marketing](https://ir.baidu.com/news-releases/news-release-details/baidu-announces-fourth-quarter-and-fiscal-year-2025-results)
- **Cash flow and terminal arithmetic.** In C, P1 produces $1.083bn EBIT, $0.515bn interest, $0.134bn tax and $0.520bn common net income. After D&A, capex, working capital, other reinvestment, borrowing and the iQIYI minority adjustment, common owner cash flow is $0.045bn. I checked the same identity annually and built discount factors by repeated decimal multiplication. In all six operating outcomes, terminal reinvestment equals `0.03 / 0.0946 × terminal common NOPAT`. The terminal formula uses the resulting owner cash flow and the prescribed Gordon denominator. It treats future cash flow as growing at one rate even when the projected closing debt stock and terminal net borrowing imply a different initial debt growth rate. That is a limitation of the specified terminal convention. [Recomputed annual schedules](/C:/Users/Dylan/projects/company-reports/BIDU/BIDU-20261216T161538Z-bd7d/workings/03-refute-schedules.csv) · [Terminal workings](/C:/Users/Dylan/projects/company-reports/BIDU/BIDU-20261216T161538Z-bd7d/workings/03-refute-terminal.csv)

### Outcomes, moats and economics

**Outcome boundaries hold.** A–D distinguish two operating questions that can resolve independently. E represents a paid mobility network large enough to drive group economics, and uses specialist cloud and weaker search as its central background. That success could coexist with stronger search or cloud, but the observed rollout gives little basis for a separate joint probability and valuation at this stage. F isolates a loss of operating rights with surviving directly held operations. G requires a funding failure and creditor recovery. The sector cycle stays inside the going-concern outcomes. Kunlunxin financing, chip supply and the dividend were already in the possibilities review. The December 16 filing covers repurchases dated December 10–15, and the issuer and exchange records showed no subsequent development at this same-day cutoff that resolved an outcome. [Baidu, December 16 Form 6-K filing index](https://ir.baidu.com/sec-filings/sec-filing/6-k/0001193125-26-498383) · [Baidu, FY2025 Form 20-F, Item 3 VIE schedules and risks](https://www.sec.gov/Archives/edgar/data/1329099/000119312526109289/d38065d20f.htm) · [Baidu, HKEX Kunlunxin announcement, application and conditions](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0102/2026010200013.pdf)

**The moats support narrower claims than raw market share suggests.** M1 applies to direct commercial search use. The 22% Q3 drop in Baidu online marketing alongside Tencent's 19% marketing-services growth shows that competitors can capture the customer's underlying demand. That is consistent with preserving M1 in A/B and losing it in C/D. M2 applies to the deployed workloads that require revalidation or migration. Longer GPU contracts verify some repeat demand. They do not establish enduring pricing power across commodity compute. M3 was matched in Dubai's overlapping commercial areas when WeRide also received operating access. The earlier local lead can affect rollout economics, and the explicit E path already lets it expire. All six terminal returns remain 9.46%. [Baidu, Q3 2026 results, online marketing and cloud contract highlights](https://ir.baidu.com/news-releases/news-release-details/baidu-announces-third-quarter-2026-results) · [Tencent, Q3 2026 results, p. 2, Marketing Services](https://www.tencent.com/wp-content/uploads/2026/11/Tencent-Announces-2026-Third-Quarter-Results.pdf) · [Dubai RTA, March 30, 2026 commercial launch, participating operators and areas](https://www.rta.ae/wps/portal/rta/ae/home/news-and-media/all-news/NewsDetails/launching-commercial-operations-of-the-autonomous-taxi-service-in-umm-suqeim-and-jumeirah)

**The financing and equipment paths deserve the most scrutiny.** In B and D, the incremental P1-to-P20 EBIT per dollar of additional revenue is about $0.15 and $0.13 respectively. This depends on utilization and lower delivery and support costs. It also requires P20 financing debt of $113.18bn and $109.47bn. B's $110.12bn of closing net plant is large relative to final capex of $15.10bn. Baidu reports computer equipment lives of three to six years, alongside longer lives for buildings and facilities. The projected stock therefore depends on a future mix of longer-lived infrastructure or slower retirement than the present computer-heavy book would imply. A balance-sheet identity cannot validate that economic assumption. The filings establish recent commitments, customer prepayments and existing borrowing access. They do not identify the future asset mix, renewal prices or debt capacity needed to select a different middle case. The financing convention stays in the base and the sensitivity carries the numerical consequence. [Baidu, FY2025 Form 20-F, Notes 2 and 10, asset lives and fixed-asset mix](https://www.sec.gov/Archives/edgar/data/1329099/000119312526109289/d38065d20f.htm) · [Baidu, H1 2026 Interim Report, MD&A Borrowings and Capital Commitments](https://www.sec.gov/Archives/edgar/data/1329099/000119312526394299/d152888dex991.pdf) · [CoreWeave, Q3 2026 Form 10-Q, Note 8, equipment security and borrowing conditions](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

I checked SBC against the filed September-quarter RMB1.030bn charge and kept it in owner expense. The reconciling schedules distinguish content amortization and purchases, customer advances and supplier prepayments. Case F's nonrecourse debt exit remains a scenario estimate. The 20-F VIE table discloses the liabilities at risk but does not establish which future exposures transfer or accelerate under a rights break. Changing the capital or recovery assumptions to match competing estimates would require evidence on that perimeter. [Baidu, Q3 2026 results, SBC by expense line](https://ir.baidu.com/news-releases/news-release-details/baidu-announces-third-quarter-2026-results) · [Baidu, FY2025 Form 20-F, Item 3.A VIE financial table and Notes 6–9](https://www.sec.gov/Archives/edgar/data/1329099/000119312526109289/d38065d20f.htm)

## Corrections applied

**F1 — Separate the tax bases.** The old formula gated all tax on consolidated positive pretax income. In E P14 and P15, iQIYI earns $10.383m and $26.638m before tax while the rest of Baidu loses money. The stated no-cross-entity-offset rule requires applying the existing tax rate to each positive income base. The change costs **$0.00561 per E ADS** before rounding, or **$0.00028 per ADS weighted**. The two affected operating rows are below. The corrected tax flows through common earnings and owner cash flow. The balance-sheet roll, revenue, capital spending and terminal year reproduce after the change. [Baidu, FY2025 Form 20-F, Note 17, income taxes and loss carryforwards](https://www.sec.gov/Archives/edgar/data/1329099/000119312526109289/d38065d20f.htm) · [iQIYI, FY2025 Form 20-F, Notes 2 and 18, income taxes](https://www.sec.gov/Archives/edgar/data/1722608/000119312526107079/iq-20251231.htm)

| E period | Tax before → after, $bn | Common NI before → after, $bn | Owner cash flow before → after, $bn |
|---|---:|---:|---:|
| P14 | 0.000000 → 0.002027 | -0.982393 → -0.984420 | -1.767891 → -1.769918 |
| P15 | 0.000000 → 0.005222 | -0.448978 → -0.454200 | -1.211047 → -1.216269 |

**F2 — Use disclosed buybacks in the cash roll.** The November and December transactions after the September balance sheet total about **HKD398.663m plus USD10.852m**. The USD transaction entries are per underlying Class A share, which is why the calculation uses the ADS-equivalent ordinary-share quantities. At the December 16 CFETS rates, those commitments total **$61.741m**, versus the modeled **$89.471m** from RMB600m. I deducted the committed amounts as of the valuation date, including trades whose bank settlement may follow it. The dates and prices are sourced, the translation is derived, and the dollar total remains an estimate to the precision of the published weighted-average prices. This adds **$27.730m** to accessible excess assets in A–F. G's conditional recovery waterfall is separate. [Baidu, December 16 Form 6-K, Exhibits 99.3–99.4, repurchase prices and aggregate amounts](https://www.sec.gov/Archives/edgar/data/1329099/000119312526498383/d135823dex994.htm) · [Baidu, Exhibit 99.3, December 14 consideration](https://www.sec.gov/Archives/edgar/data/1329099/000119312526498383/d135823dex993.htm) · [CFETS, December 16, USD/CNY and HKD/CNY columns](https://www.chinamoney.org.cn/english/bmkcpr/)

| ID | PV explicit owner cash flow, $bn | PV terminal, $bn | Corrected excess assets, $bn | Unfloored $/ADS |
|---|---:|---:|---:|---:|
| A | 6.655 | 14.226 | 29.877 | 148.35 |
| B | 12.920 | 14.884 | 29.877 | 168.59 |
| C | 0.442 | 3.146 | 29.877 | 97.81 |
| D | 1.588 | 8.614 | 29.877 | 117.14 |
| E | -6.649 | 8.064 | 29.877 | 91.46 |
| F | -22.972 | 2.606 | 9.069 | -33.01 |

### Outside views after the corrections

I ranked the evidence by what it can establish. Baidu's filed statements, exchange returns and regulator records rank first for actuals and legal rights. The November **SPDB International, UOB Kay Hian and DBS** reports rank next for attributable analyst forecasts. SPDB provides a full forecast income statement and a cash-flow schedule, UOB distinguishes reported from adjusted profit and publishes a Bloomberg consensus snapshot, and DBS gives the assumptions behind its segment multiples. **MarketScreener** ranks below the disclosed reports for accounting detail, but has a December 16 RMB revenue and net-income series suitable for a dated consensus diagnostic. Business Quant and other summaries ranked lower for this comparison because I could not reconcile their differing coverage and earnings conventions to the same reported basis. News and AI summaries served as leads. [SPDB International, November 17 report, pp. 1–2](https://www.spdbi.com/getfile/index/action/images/name/%E7%99%BE%E5%BA%A6%EF%BC%88BIDU.US%E3%80%819888.HK%EF%BC%89%EF%BC%9AAI%E4%BA%91%E9%AB%98%E9%80%9F%E5%A2%9E%E9%95%BF%EF%BC%8C%E7%9F%AD%E6%9C%9F%E7%9B%88%E5%88%A9%E6%89%BF%E5%8E%8B_%E6%B5%A6%E9%93%B6%E5%9B%BD%E9%99%85%E7%A0%94%E7%A9%B6.pdf) · [UOB Kay Hian, November 17, Key Financials](https://uobkh.com.hk/strapi-uploads/Baidu_Inc_9888_HK_3fa42971c8.pdf) · [DBS, November 19, Investment Overview](https://www.dbs.com.sg/treasures-private-client/aics/templatedata/article/generic/data/en/GR/AXJ/9888_HK.xml) · [MarketScreener, BIDU Projected Income Statement](https://www.marketscreener.com/quote/stock/BAIDU-INC-8563/finances/) · [Business Quant, BIDU quarterly and annual estimates](https://businessquant.com/stocks/bidu/estimates/)

- **Cash generation and earnings basis.** SPDB's FY2027–28 operating margins are 6.9% and 9.0%, and its capex estimates are $5.96bn and $6.71bn, from RMB40bn and RMB45bn. Its reported-basis FY2027–28 parent income of $1.69bn and $2.09bn includes about $0.49bn and $0.44bn of forecast interest income after applying its own projected tax rate. The adjusted profit series is higher again. UOB's Bloomberg figures, RMB15.484bn and RMB18.229bn for FY2027 and FY2028, appear alongside its adjusted-profit comparison and are an earlier snapshot. The model removes income on separately valued financial assets and keeps SBC as expense. SPDB and MarketScreener also disagree on the capex profile. The filed September cash capex and disclosed commitments establish an elevated current run rate. They do not settle the future path between those two outside views. [SPDB International, November 17, income and cash-flow forecasts](https://www.spdbi.com/getfile/index/action/images/name/%E7%99%BE%E5%BA%A6%EF%BC%88BIDU.US%E3%80%819888.HK%EF%BC%89%EF%BC%9AAI%E4%BA%91%E9%AB%98%E9%80%9F%E5%A2%9E%E9%95%BF%EF%BC%8C%E7%9F%AD%E6%9C%9F%E7%9B%88%E5%88%A9%E6%89%BF%E5%8E%8B_%E6%B5%A6%E9%93%B6%E5%9B%BD%E9%99%85%E7%A0%94%E7%A9%B6.pdf) · [UOB Kay Hian, November 17, adjusted net profit and consensus lines](https://uobkh.com.hk/strapi-uploads/Baidu_Inc_9888_HK_3fa42971c8.pdf) · [Baidu, Q3 2026 results, income statement, non-GAAP bridge and cash flows](https://ir.baidu.com/news-releases/news-release-details/baidu-announces-third-quarter-2026-results)
- **Cloud self-funding and Kunlunxin.** DBS expects a faster route to GPU Cloud self-funding and assigns a standalone chip valuation. Its HKD112 November target translates to **$114.37 per ADS** at the run's cross-rate and eight-for-one ratio. It uses FY2027 sales multiples and a conglomerate haircut. The public note provides neither a DCF discount rate nor a denominator and cash-flow schedule that can be aligned to this run. Baidu confirms more prepayments and longer contracts, but its published Q3 materials give no fully allocated, replacement-capex-inclusive GPU cash flow with which to settle the timing. Management's reported cloud category already includes Kunlunxin activity and the listing remains conditional. The chip business and its possible funding were already in the possibilities table. A separate value would require an identifiable carve-out of its cash flows or binding transaction terms. [DBS, November 19, Investment Overview and valuation methodology](https://www.dbs.com.sg/treasures-private-client/aics/templatedata/article/generic/data/en/GR/AXJ/9888_HK.xml) · [Baidu, Q3 presentation, p. 4, AI Cloud Infra perimeter](https://ir.baidu.com/static-files/23cafbd4-dbc5-4c25-8e70-f00dbae0d7e2) · [Baidu, HKEX Kunlunxin announcement](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0102/2026010200013.pdf)

### Consensus normalization

For P1 and P2 I took 15/92 of MarketScreener's preceding Q4 estimate plus 350/365 of FY2027 or 351/366 of FY2028, respectively. The original inputs for revenue are RMB32.329bn and RMB35.380bn for the Q4 stubs, and RMB133.919bn and RMB147.911bn for the full years. The corresponding common income inputs are RMB1.148bn and RMB2.204bn, and RMB10.818bn and RMB12.750bn. These are distinct aggregate estimates, so quarter and annual totals can use different contributor sets. I translated at 6.7061 and derived EPS using the run's ADS count. MarketScreener shows 330.166 million ADS equivalents and separately aggregated EPS. Those EPS estimates do not exactly reconcile to its income series at its own share count, so I used the income series as the numerator. The model-weighted series assigns zero operating contribution to G. [MarketScreener, December 16, annual and quarterly Projected Income Statement and Items per Share](https://www.marketscreener.com/quote/stock/BAIDU-INC-8563/finances/) · [Consensus calculation](/C:/Users/Dylan/projects/company-reports/BIDU/BIDU-20261216T161538Z-bd7d/workings/03-refute-consensus.ps1)

Relative to C, higher revenue accounts for $0.0349bn of the P1 income gap and $0.0837bn of the P2 gap. Rebasing shares has **zero effect on net income**. The aggregator gives EBIT, interest paid and pretax income, but the implied residual outside EBIT after adding back interest paid is $1.335bn in FY2027 and $1.527bn in FY2028. Its composition and contributing forecast groups are undisclosed. The filed Q3 statements show why that matters. Interest income, equity-method income, investment fair-value changes and exchangeable-bond marks all contribute at different times. The separately documented SPDB interest estimate cannot serve as the consensus adjustment. The **basis and margin components are individually not computable**. Their combined residual is shown so the gap reconciles. [MarketScreener, Projected Income Statement, EBIT, interest paid and EBT](https://www.marketscreener.com/quote/stock/BAIDU-INC-8563/finances/) · [Baidu, Q3 2026 results, other income and GAAP-to-non-GAAP reconciliation](https://ir.baidu.com/news-releases/news-release-details/baidu-announces-third-quarter-2026-results)

## Final checks and tables

I reran both corrections from the drivers and checked the final table and JSON. The final weighted sum using the values printed below is **$118.1595 per ADS**, which rounds to **$118.16**. The two floored outcomes remain at zero. The probabilities total **1.000000000** and retain the original steps.

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Consolidated loss suppressed iQIYI tax in E P14–15 despite the separate-tax-base assumption. [Baidu 20-F, Note 17](https://www.sec.gov/Archives/edgar/data/1329099/000119312526109289/d38065d20f.htm) | Confirmed, applied | −$0.00028 |
| F2 | Assumption | Filed post-quarter buybacks use $61.741m of cash or commitments versus the modeled $89.471m. [Baidu December 16 6-K, Exhibit 99.4](https://www.sec.gov/Archives/edgar/data/1329099/000119312526498383/d135823dex994.htm) | Confirmed, applied | +$0.0770 |
| F3 | Assumption | Shared local permits and competing ad or cloud channels limit the moat claims to the explicit uses already modeled. [Dubai RTA, commercial operators](https://www.rta.ae/wps/portal/rta/ae/home/news-and-media/all-news/NewsDetails/launching-commercial-operations-of-the-autonomous-taxi-service-in-umm-suqeim-and-jumeirah) · [Tencent Q3, Marketing Services](https://www.tencent.com/wp-content/uploads/2026/11/Tencent-Announces-2026-Third-Quarter-Results.pdf) | Rejected | — |
| F4 | Assumption | The disclosed equipment lives and credit facilities do not establish a substitute for the long-run asset mix or prescribed financing policy. [Baidu 20-F, Notes 2, 10 and 12–14](https://www.sec.gov/Archives/edgar/data/1329099/000119312526109289/d38065d20f.htm) | Rejected | — |
| F5 | Outside discrepancy | MarketScreener, a data aggregator, projects higher earnings with an unreconciled earnings basis and a different ADS denominator. [Annual and quarterly estimates](https://www.marketscreener.com/quote/stock/BAIDU-INC-8563/finances/) | Rejected | — |
| F6 | Outside discrepancy | SPDB International and UOB Kay Hian, dated sell-side sources, include higher earnings and different investment or adjustment assumptions from the owner-cash-flow model. [SPDB FY2027–28 forecasts](https://www.spdbi.com/getfile/index/action/images/name/%E7%99%BE%E5%BA%A6%EF%BC%88BIDU.US%2F9888.HK%EF%BC%89%EF%BC%9AAI%E4%BA%91%E9%AB%98%E9%80%9F%E5%A2%9E%E9%95%BF%EF%BC%8C%E7%9F%AD%E6%9C%9F%E7%9B%88%E5%88%A9%E6%89%BF%E5%8E%8B_%E6%B5%A6%E9%93%B6%E5%9B%BD%E9%99%85%E7%A0%94%E7%A9%B6.pdf) · [UOB Key Financials](https://uobkh.com.hk/strapi-uploads/Baidu_Inc_9888_HK_3fa42971c8.pdf) | Rejected | — |
| F7 | Outside discrepancy | DBS, dated sell-side research, values Kunlunxin separately and expects earlier GPU Cloud self-funding without a disclosed comparable replacement-capex cash-flow bridge. [DBS November 19 Investment Overview](https://www.dbs.com.sg/treasures-private-client/aics/templatedata/article/generic/data/en/GR/AXJ/9888_HK.xml) | Rejected | — |

### Workings

The recomputed column reproduces the original assumptions before applying F1 and F2.

| Outcome | Modeled value | Independent recomputed value |
|---|---:|---:|
| A Search Retained | $148.27 | $148.27 |
| B Dual Engines | $168.50 | $168.50 |
| C Search Erosion | $97.73 | $97.73 |
| D Cloud Pivot | $117.06 | $117.06 |
| E Robotaxi Network | $91.38 | $91.38 |
| F Rights Disruption | $0.00 | $0.00 |
| G Financial Restructuring | $0.00 | $0.00 |

### Consensus

Revenue and net income are in USD billions. EPS is in USD per diluted ADS.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, Dec. 16, 2027 | Rebased consensus | 19.94 | 1.57 | 4.60 |
| P1, Dec. 16, 2027 | Probability-weighted model | 19.03 | 0.54 | 1.59 |
| P1, Dec. 16, 2027 | C Search Erosion, 30% | 18.68 | 0.52 | 1.52 |
| P2, Dec. 16, 2028 | Rebased consensus | 22.01 | 1.88 | 5.49 |
| P2, Dec. 16, 2028 | Probability-weighted model | 19.38 | 0.52 | 1.51 |
| P2, Dec. 16, 2028 | C Search Erosion, 30% | 18.22 | 0.40 | 1.18 |

### Gaps

| Period | Net income gap, consensus less C | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +$1.0548bn | Not computable. Share count effect on NI is $0. | +$0.0349bn | Not computable separately. Basis plus margin is +$1.0199bn. |
| P2 | +$1.4745bn | Not computable. Share count effect on NI is $0. | +$0.0837bn | Not computable separately. Basis plus margin is +$1.3908bn. |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $161.34 | $138.80 | $113.71 | $143.24 |
| B | $190.88 | $152.73 | $68.78 | $152.01 |
| C | $100.42 | $95.89 | $73.90 | $94.37 |
| D | $128.55 | $109.26 | $25.70 | $95.22 |
| E | $99.51 | $86.44 | $39.28 | $32.25 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |
| G | $0.00 | $0.00 | $0.00 | $0.00 |

### Change log

F1's effect on E is visible before rounding. F2 also raises F's unfloored value from −$33.10 to −$33.01, with common recovery still at zero.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | E | 5% → 5% | $91.38 → $91.38 |
| F2 | A | 20% → 20% | $148.27 → $148.35 |
| F2 | B | 15% → 15% | $168.50 → $168.59 |
| F2 | C | 30% → 30% | $97.73 → $97.81 |
| F2 | D | 25% → 25% | $117.06 → $117.14 |
| F2 | E | 5% → 5% | $91.38 → $91.46 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Search Retained | 20% | $148.35 |
| B | Dual Engines | 15% | $168.59 |
| C | Search Erosion | 30% | $97.81 |
| D | Cloud Pivot | 25% | $117.14 |
| E | Robotaxi Network | 5% | $91.46 |
| F | Rights Disruption | 4% | $0.00 |
| G | Financial Restructuring | 1% | $0.00 |

**Weighted fair value per diluted BIDU ADS — $118.16**

```json
[
  {"name": "Search Retained", "probability": 0.20, "fair_value": 148.35},
  {"name": "Dual Engines", "probability": 0.15, "fair_value": 168.59},
  {"name": "Search Erosion", "probability": 0.30, "fair_value": 97.81},
  {"name": "Cloud Pivot", "probability": 0.25, "fair_value": 117.14},
  {"name": "Robotaxi Network", "probability": 0.05, "fair_value": 91.46},
  {"name": "Rights Disruption", "probability": 0.04, "fair_value": 0.00},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```