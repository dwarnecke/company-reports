# Costco | Refute

**Corrected probability-weighted fair value is $356.43 per share as of December 4, 2026, up $0.87 from the model.** The independent rebuild reproduced the original valuations and found a geographic input error. Costco’s filing supplies different depreciation, capital additions and property balances for Canada and Other International. Correcting those inputs changes three values. The outcomes and probabilities are unchanged.

## Findings

### Independent challenge

I finished the independent rebuild before reviewing analyst reports or consensus. It reads the prior model’s input declarations, reconstructs the forecasts and valuations with separate calculations, and compares the results with the old schedules only after computing them. It reproduced the four original values and reconciled annual segment revenue, earnings, owner cash flow, debt and equity. [Independent challenge record](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-independent.md) · [Independent rebuild script](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-rebuild.ps1)

**The error was in the geographic inputs.** The model used $293 million of D&A for Canada and $299 million for Other International. The filed amounts are **$219 million and $373 million**. It used $660 million and $653 million of property additions, versus filed amounts of **$673 million and $640 million**. The original allocation of opening property also displaced the reported segment balances. The totals reconciled in the original model, which is why the consolidated checks missed the error. The correction matters most in B, where Other International grows to a larger share of the business. [Costco FY26 Form 10-K, Note 11, depreciation, additions and property by segment][cost]

**The cutoff, discount rate and first forecast period hold.** The latest official Treasury 10-year par yield I could verify was **5.08% for December 3**. Damodaran’s December 1 trailing-12-month adjusted-payout premium was **4.62%**. Their decimal sum is **9.70%**. The issuer had published November sales on December 2 and still scheduled full Q1 results for December 10. I found no intervening filing or release that changed an outcome. The 10-K’s 443.129 million exact September basic shares and 444.427 million FY26 weighted-average diluted shares support retaining **444.4 million** as the valuation proxy. The exact December diluted count is unavailable. [U.S. Treasury, December 2026 nominal par curve][treasury] · [Damodaran, December 1 implied ERP update][erp] · [Costco November Sales Results][nov] · [Costco Events & Presentations, Q1 FY27 results date][events] · [Costco FY26 Form 10-K, cover and statements of income][cost]

The first forecast year independently rebuilds to **$340.185 billion of revenue**. Estimated FY27 merchandise sales of $327.873 billion less the $84.623 billion elapsed stub leave $243.250 billion. The $90.534 billion FY28 opening stub and $6.400 billion of fees complete the year. The preliminary Q1 sales increase of 12.7% included fuel and currency effects. The 7.7% adjusted comp and the opening plan give a firmer basis for the remainder. Period-1 investment of $7.67 billion reconciles to the $7.50 billion FY27 cash plan after the two stub adjustments and finance-lease additions. Estimated cutoff liquidity is $10.245 billion after the regular and special dividends. Subtracting operating cash, card settlements and the foreign access reserve leaves **$3.5063 billion** of excess assets. The cash bridge remains an estimate because full current-quarter cash flows were unavailable. [Costco November Sales Results, adjusted comps and footprint][nov] · [Costco FY26 Form 10-K, capital expenditure plans, balance sheet and Notes 1 and 5][cost] · [Costco FY26 Q1 Form 10-Q, seasonal cash flows][q1] · [Costco special dividend, Form 8-K Exhibit 99.1][div] · [OCC Memo 60200, ex-date][occ]

### Outcomes, moat and economics

**The scenarios describe distinct mechanisms.** A extends the established warehouse model. B depends on multiple overseas clusters developing enough local buying and route density to produce high throughput. Costco added only two net Other International warehouses in FY26, which weighs against assigning B more probability. Walmart’s November release showed continued club momentum in China and Mexico and 28% constant-currency sales growth in China overall. That establishes demand in a competing network while also showing that Costco may face an established local rival. C requires sustained loss of trips and renewal economics in existing catchments. Sam’s Club reported 2.2% membership fee growth and a 15.8% decline in quarterly operating income, with fuel, rewards breakage, LIFO and bundle allocations affecting that comparison. The bundle is a credible competitive lever. Its reported economics do not establish Costco member diversion. D remains a separate failure of liquidity and financing. I found evidence for all four mechanisms and no primary evidence strong enough to move their probabilities. [Costco FY26 Form 10-K, properties and operating results][cost] · [Walmart November 2026 results, International commentary][wmtnews] · [Walmart FY27 Q3 presentation, Sam’s Club U.S. slide 21][wmtdeck]

**The barrier supports a higher marginal return in A and B.** Concentrated purchasing, rapid stock turns, depot density and a paid customer base reinforce one another in the same network. Costco’s filed Q3 FY26 presentation shows that it passed savings through on individual Kirkland items. That supports the price-and-volume mechanism and limits the case for higher retained markups. The barrier has no contract expiry. It weakens when repeat orders and trips fall below the density needed to preserve delivered costs. B still derives a majority of its last-year revenue from the U.S. and Canada and assumes replication where foreign clusters succeed. Damodaran’s **12.29%** ten-year normalized grocery retail ROIC supports **12.30%** as a benchmark judgment. The much lower current lease-adjusted sector measure of **7.53%** underscores the accounting and comparability limits. The forecast keeps rent operating and gives no credit for the much higher return measured on Costco’s seasoned estate. C uses **`R = r = 9.70%`** while keeping the profits its store economics support. [Costco FY26 Form 10-K, Item 1 and Note 11][cost] · [Costco FY26 Q3 filed presentation, everyday price cuts, slide 8][costdeck] · [Damodaran, January 2026 Return on Capital by Sector, Retail Grocery and Food row][roc]

**The incremental economics make the scenario differences visible.** In A, each added dollar of sales earns about **3.94 cents of incremental EBIT** from P1 to P5 and **4.09 cents** from P5 to P10, with $12.61 billion and $17.30 billion of added operating capital in those intervals. B earns **4.16 cents** from P1 to P10 and **4.75 cents** from P10 to P20 as the modeled overseas sites mature, adding $38.91 billion and $48.25 billion of operating capital. That late margin improvement depends on the local-network premise. In C, EBIT initially falls despite nominal sales growth. From P6 to P10, each additional dollar earns about **1.25 cents** of EBIT, and the total EBIT margin finishes at **2.54%**. The starting reported SBC expense was **$924 million** and remains an expense in the forecast. The rebuilding checks preserve refinancing on opening debt, the working-capital releases in A and B, weaker supplier terms in C, and the existing owner-funding policy. [Costco FY26 Form 10-K, cash-flow statement and Notes 4, 5, 7 and 11][cost] · [Economic and cash-flow calculations](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-consensus.ps1)

| Outcome | P5 revenue versus research | P10 revenue versus research | Last-year growth versus 3.50% `g` |
|---|---:|---:|---:|
| A | $458.78bn vs $435bn, +5.5% | $613.54bn vs $586bn, +4.7% | 5.10% |
| B | $471.19bn vs $458bn, +2.9% | $680.36bn vs $674bn, +0.9% | 4.13% in P20 |
| C | $361.40bn vs $347bn, +4.2% | $409.42bn vs $389bn, +5.2% | 3.23% |

All size comparisons pass the 25% rule. B still grows 7.05% in P10, supporting its 20-year forecast. I reran the pre-fade cases with margin, capex, D&A and working-capital ratios held from P5 for A, P10 for B and P1 for C. The C result increases substantially because the early margin survives in that test, even with the earlier investment ratios. The terminal check uses **`(g / R) × NOPAT`** independently in every going concern. D’s $33.54 billion conditional recovery remains below $39.38 billion of claims. Owned land and the timing of any sale could change proceeds, but the evidence does not establish a positive middle-case recovery in the specified liquidity failure. [Corrected terminals](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-terminal.csv) · [Costco FY26 Form 10-K, Item 2 and Notes 4–5][cost]

### Outside views

I ranked the sources by what can be verified. The filings and releases control reported facts. Morningstar’s own dated research provides the clearest outside methodology. A sell-side target relayed by a ratings service has less disclosure. MarketScreener and S&P-derived feeds supply useful consensus observations with incomplete contributor-level detail. The self-published scenario report is a lower-quality valuation comparison because its conclusion depends on assumed market multiples. I used the outside figures only to diagnose differences.

- **Morningstar, direct equity research.** The September 30 Q4 outlook lists **$770** of fair value. It does not publish the matching cash-flow schedules, share count or discount rate. The fully readable January analyst report documents an earlier December 22, 2025 three-stage **firm** DCF with a **7.40% WACC**, **7.50% cost of equity**, **444 million** projected diluted shares and perpetuity in year 20. It lists $14.161 billion of cash and $9.935 billion of debt. The latter reconciles to FY25 funded debt plus both classes of leases, while this run treats operating leases through rent and operating cash flow. The January display’s equity bridge divided by its shares gives about $632.68, while the report displays a $650 fair value. The report does not reconcile the difference. Those older dated inputs explain why the public figures cannot reproduce or rebase the September estimate. Morningstar’s older discussion also allowed for a 4.8% FY35 operating margin, above A’s corrected 3.93%. Costco’s filed prices and costs support productivity gains, with no primary evidence of the sustained retained spread needed to adopt that margin. [Morningstar Q4 2026 U.S. Market Outlook, Costco row on PDF p. 39][msnew] · [Morningstar Equity Analyst Report, valuation discussion and December 22 DCF table][msold] · [Costco FY25 Form 10-K, balance sheet and Notes 4–5][cost25]
- **Sell-side targets and self-published analysis.** Benzinga’s target log reports Truist moving to **$1,027** on December 3. The public entry does not disclose forecast cash flows, discount rate or diluted share basis, so it cannot be restated as a December 4 owner-cash DCF. Moschovakis Capital’s September 18 report is more explicit. Its base depends on **8% EPS growth, a 35× year-ten exit multiple and a 7% hurdle**. It includes dividends and a terminal sale price and predates the special dividend. Its share count and operating-finance bridge cannot be reconstructed from those inputs. The high terminal market multiple is a different valuation premise, with no evidence for changing the long-run capital or margin assumptions here. [Benzinga, Costco analyst target history, December 3 entry][benz] · [Moschovakis Capital, Costco Equity Research Report, pp. 6–7 and methodology][mosch]
- **MarketScreener, financial aggregator.** Its FY26 **−$17.387 billion net debt** equals the filed $3.914 billion noncurrent funded debt minus $21.301 billion of cash and short-term investments. That is a numerical reconciliation. The public table does not state all components of its definition. Filed funded debt including current maturities was **$6.162 billion**, plus **$1.413 billion** of finance leases. That gives **−$13.726 billion** before operating cash exclusions and the December dividend bridge. The vendor’s FY27 capex estimate of **$7.305 billion** is also below management’s **$7.50 billion** cash plan. I retained the issuer’s figures for both. The vendor calls its sales row “Net sales,” but the FY26 figure is **$303.154 billion**, which is filed *total revenue including dues*. The separately filed $297.247 billion merchandise number and the November merchandise roll are different bases. [MarketScreener, Projected Income Statement, Forecast Balance Sheet and Cash Flow Forecast][market] · [Costco FY26 Form 10-K, Item 7 capital plans, income statement, balance sheet and Notes 4–5][cost]
- **Retail media and personalization.** The outside work prompted a closer look at the research possibilities for digital adoption and fulfillment. Yahoo and Moloco confirm distinct media partnerships, and Costco’s CFO described an existing supplier-ad stream as several hundred million dollars, with the incremental value intended to support members and shopping engagement. I added retail media explicitly as a condition within the going concerns. Its existence is supported. The incremental retained profit, partner economics and competitive barrier are unverified. Existing supplier advertising is already embedded in the filed starting economics, so the new evidence supplies no separate cash-flow increment or outcome. [Yahoo DSP and Costco partnership announcement, April 2025][yahoo] · [Moloco, Costco selection for onsite commerce media][moloco] · [Costco FY25 Q2 earnings call, CFO response on retail media][call]

### Consensus and gap method

I used one public aggregator’s U.S. financial tables, retrieved December 4, for all revenue and profit lines in the primary comparison. It provides three annual forecasts and two first-quarter forecasts on a common format. StockAnalysis’s December 4 S&P-sourced FY27 snapshot gives $329.87 billion of revenue and $10.15 billion of net income, but hides the later net-income estimates and labels its EPS adjusted. Simply Wall St’s December 3 snapshot covers all three years and reports coarser earnings figures. I used those two snapshots as checks on coverage and basis, and used MarketScreener’s published annual and quarterly estimates to build the numerical bridge. [MarketScreener, annual and quarterly Projected Income Statement][market] · [StockAnalysis, forecast table and December 4 data sources][stock] · [Simply Wall St, December 3 fiscal consensus series][sws]

The FY27/FY28/FY29 annual MarketScreener inputs are **$329.826/$355.195/$380.369 billion of revenue** and **$10.149/$11.185/$12.275 billion of net income**. For each December-ended period I subtract the elapsed fiscal-year stub and add the next one. The stubs use 96, 97 and 92 days, respectively, from the prior fiscal close. FY27 and FY28 use published Q1 estimates prorated from 84 days. FY29 uses each line’s FY26 Q1 share of FY26 annual results to estimate a missing quarter, then applies the calendar adjustment. This assumes a common within-quarter pace around the holiday boundary. The vendor’s $74.808 billion FY27 Q1 revenue estimate is only $448 million above Costco’s already published $74.36 billion **merchandise** figure, versus $1.329 billion of fees in the prior Q1. Earnings and dues for the current quarter were still pending. I retain the vendor’s own stub for the consensus rebase and give it limited weight as a timely Q1 operating estimate. EPS in the table is net income divided by **444.4 million**, with no basis effect from share count. [MarketScreener, annual and quarterly forecasts][market] · [Costco November Sales Results][nov] · [Costco FY26 Q1 Form 10-Q, net sales and membership fees][q1] · [Costco FY26 Form 10-K, fiscal calendar and annual financial statements][cost]

For the gap, positive means consensus net income exceeds A. The basis is the after-tax difference in below-EBIT income and modeled interest. The aggregator implies **$0.660 billion** and **$0.742 billion** of other pretax income in P1 and P2, calculated as EBT minus EBIT plus its stated interest expense. It shows interest expense of **$0.141 billion** and **$0.136 billion**, versus **$0.193 billion** and **$0.270 billion** in A. I apply the model’s 25.5% tax convention to these differences. The vendor does not separately identify investment interest, currency gains or each analyst’s other-income assumptions. Costco’s FY26 filing confirms the accounting category and reports $711 million of actual interest income and other income, net. The margin residual includes the difference in operating and effective-tax margins and any mismatch among independently averaged analyst lines. The probability-weighted lines show the contribution of A–C and the conditional going-concern average. D has no dated operating schedule, so its P1/P2 sales and earnings contribution is uncomputable. [MarketScreener, EBIT, interest, EBT and net income rows][market] · [Costco FY26 Form 10-K, statements of income and other-income discussion][cost] · [Consensus and JSON check script](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-consensus.ps1)

## Corrections

I substituted the filed FY26 geographic D&A, additions and net PP&E in the forecast. FY26 net PP&E is **$25.714 billion U.S., $3.395 billion Canada and $6.524 billion Other International**. The unreported geographic allocation of the consolidated lease and cutoff-stub additions uses the filed capex shares. The correction changes geographic cash SG&A and depreciation and their contribution to projected EBIT. Consolidated revenue, explicit-period reinvestment, borrowing and the operating balance-sheet totals carry through at their previous values. Retail media is recorded as an operating condition with no numerical adjustment. [Costco FY26 Form 10-K, Note 11, segment assets and additions][cost] · [Refute handoff](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-findings.md)

### Changed annual schedules

Each block shows **EBIT / tax / net income / owner cash flow / PV of owner cash flow**, in USD billions. The complete corrected geographic schedules retain the separate revenue, cost and capex components. [Corrected annual schedule](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-annual.csv) · [Corrected segment schedule](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-segments.csv)

| Period | A | B | C |
|---:|---|---|---|
| 1 | 13.135 / 3.300 / 9.641 / 6.925 / 6.313 | 13.135 / 3.300 / 9.641 / 6.925 / 6.313 | 13.135 / 3.300 / 9.641 / 6.925 / 6.313 |
| 2 | 14.169 / 3.544 / 10.355 / 8.101 / 6.732 | 14.172 / 3.545 / 10.357 / 7.838 / 6.513 | 12.704 / 3.171 / 9.263 / 7.887 / 6.554 |
| 3 | 15.391 / 3.846 / 11.236 / 9.006 / 6.822 | 15.441 / 3.858 / 11.270 / 8.590 / 6.507 | 12.054 / 2.998 / 8.757 / 7.373 / 5.585 |
| 4 | 16.583 / 4.130 / 12.065 / 9.725 / 6.715 | 16.736 / 4.166 / 12.172 / 9.331 / 6.443 | 11.319 / 2.793 / 8.161 / 6.853 / 4.732 |
| 5 | 17.803 / 4.427 / 12.934 / 10.510 / 6.615 | 18.168 / 4.515 / 13.192 / 10.278 / 6.470 | 10.579 / 2.595 / 7.582 / 6.377 / 4.014 |
| 6 | 19.118 / 4.747 / 13.869 / 11.310 / 6.490 | 19.840 / 4.925 / 14.388 / 11.050 / 6.341 | 9.864 / 2.403 / 7.020 / 5.765 / 3.308 |
| 7 | 20.358 / 5.047 / 14.745 / 12.234 / 6.399 | 21.518 / 5.333 / 15.579 / 12.224 / 6.394 | 9.898 / 2.401 / 7.015 / 5.969 / 3.122 |
| 8 | 21.640 / 5.358 / 15.654 / 13.070 / 6.232 | 23.344 / 5.779 / 16.883 / 13.376 / 6.378 | 9.995 / 2.417 / 7.062 / 6.036 / 2.878 |
| 9 | 22.925 / 5.671 / 16.569 / 14.068 / 6.115 | 25.290 / 6.256 / 18.277 / 14.689 / 6.384 | 10.159 / 2.452 / 7.163 / 6.140 / 2.669 |
| 10 | 24.134 / 5.963 / 17.421 / 14.892 / 5.900 | 27.281 / 6.741 / 19.695 / 15.907 / 6.303 | 10.391 / 2.502 / 7.309 / 6.280 / 2.488 |
| 11 | — | 29.357 / 7.254 / 21.193 / 17.645 / 6.373 | — |
| 12 | — | 31.609 / 7.813 / 22.825 / 19.251 / 6.338 | — |
| 13 | — | 34.020 / 8.411 / 24.574 / 21.044 / 6.316 | — |
| 14 | — | 36.424 / 9.009 / 26.319 / 22.744 / 6.223 | — |
| 15 | — | 38.917 / 9.629 / 28.130 / 24.606 / 6.137 | — |
| 16 | — | 41.350 / 10.233 / 29.897 / 26.374 / 5.996 | — |
| 17 | — | 43.768 / 10.834 / 31.653 / 28.164 / 5.837 | — |
| 18 | — | 46.141 / 11.424 / 33.375 / 29.825 / 5.635 | — |
| 19 | — | 48.457 / 11.998 / 35.054 / 31.551 / 5.434 | — |
| 20 | — | 50.654 / 12.543 / 36.645 / 33.083 / 5.194 | — |

### Changed terminal schedules

USD billions except ratios. Owner cash in the terminal year uses net income less net investment plus borrowing. Discounting uses successive annual factors of 1.0970. Excess assets of $3.5063 billion are added once to each going concern.

| ID | Terminal year | Last EBIT margin | Terminal NOPAT | Terminal net income | `g / R` | Terminal investment | Terminal borrow | Terminal owner cash | PV terminal | PV explicit cash |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | December 2037 | 3.93% | 18.609 | 18.017 | 28.46% | 5.295 | 1.413 | 14.135 | 90.328 | 64.333 |
| B | December 2047 | 4.32% | 39.058 | 37.919 | 28.46% | 11.114 | 2.965 | 29.771 | 75.382 | 123.528 |
| C | December 2037 | 2.54% | 8.012 | 7.567 | 36.08% | 2.891 | 0.771 | 5.447 | 34.811 | 41.663 |

I reran all changed outcomes after the outside review. The final table’s printed inputs sum to **$356.4303** before rounding, and the probabilities sum to **1.00**. The JSON check passed against the displayed names, probabilities and per-share values. [Rebuild and corrected outcomes](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-values.csv) · [Final verification script](/C:/Users/Dylan/projects/company-reports/COST/COST-20261204T205442Z-f241/workings/03-refute-consensus.ps1)

[cost]: https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm
[cost25]: https://www.sec.gov/Archives/edgar/data/909832/000090983225000101/cost-20250831.htm
[q1]: https://www.sec.gov/Archives/edgar/data/909832/000090983225000169/cost-20251123.htm
[treasury]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve
[erp]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
[roc]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html
[nov]: https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Reports-November-Sales-Results/
[events]: https://investor.costco.com/events-and-presentations/
[div]: https://www.sec.gov/Archives/edgar/data/909832/000090983226000134/costex9918-k111026.htm
[occ]: https://infomemo.theocc.com/infomemos?number=60200#page=1
[wmtnews]: https://corporate.walmart.com/news/2026/11/walmart-releases-q3-fy27-earnings
[wmtdeck]: https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningspresentationfy27.htm
[costdeck]: https://www.sec.gov/Archives/edgar/data/909832/000090983226000046/costex9928-k52826.htm
[msnew]: https://arc2.morningstar.com.au/Document/Preview/291853#page=39
[msold]: https://invest.firstrade.com/ms/equity_reports/sr/2026/0P000001IK_20260108_RT.pdf
[benz]: https://www.benzinga.com/quote/COST/price-targets?nid=42488201
[mosch]: https://moschovakiscapital.com/wp-content/uploads/2026/09/COST_research.pdf#page=6
[market]: https://www.marketscreener.com/quote/stock/COSTCO-WHOLESALE-CORPORAT-4866/finances/
[stock]: https://stockanalysis.com/stocks/cost/forecast/
[sws]: https://simplywall.st/stocks/us/consumer-retailing/nasdaq-cost/costco-wholesale/future
[yahoo]: https://www.yahooinc.com/blog/yahoo-dsp-and-costco-partner-to-deliver-value-for-costco-members
[moloco]: https://www.moloco.com/de/blog/costco-chooses-moloco
[call]: https://files-scs.pstatic.net/2025/03/07/olbg8KVPKA/%28%EC%9B%90%EB%AC%B8%29%20Costco%20Wholesale%20Corporation%2C%20Q2%202025%20Earnings%20Call%2C%20Mar%2006%2C%202025.pdf#page=14

### Findings

All cited evidence was retrieved December 4, 2026.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The model’s Canada and Other International D&A and additions differ from the filed inputs, and its opening property allocation overlooks filed segment balances. [Costco FY26 Form 10-K, Note 11][cost] | **Confirmed, applied** | **+$0.87** |
| F2 | Assumption | Sam’s Club’s expansion makes B and C worth testing, but the latest disclosed rival results establish neither Costco overseas replication nor erosion of its North American member economics. [Walmart FY27 Q3 results][wmtnews] · [Costco FY26 Form 10-K, Item 7][cost] | Rejected | $0.00 |
| F3 | Assumption | The lower lease-adjusted peer return challenges the precision of `R`, while Costco’s operating-rent convention, current purchasing barrier and the normalized sector measure support retaining 12.30% in A and B. [Damodaran, Grocery and Food sector row][roc] · [Costco FY26 Form 10-K, Items 1 and 7][cost] | Rejected | $0.00 |
| F4 | Outside discrepancy | Morningstar, direct equity research, publishes a higher fair value with a different documented DCF basis and no comparable September cash-flow bridge that establishes a model correction. [Q4 outlook][msnew] · [January analyst report][msold] | Rejected | $0.00 |
| F5 | Outside discrepancy | Truist’s December 3 target, relayed by Benzinga’s ratings aggregator, lacks the cash-flow, share and discount inputs needed to compare it with this dated DCF. [Benzinga target history][benz] | Rejected | $0.00 |
| F6 | Outside discrepancy | Moschovakis Capital’s self-published September valuation depends on a year-ten exit multiple and a 7% hurdle, which supply no evidence for a different Costco operating path. [Moschovakis report, valuation methodology][mosch] | Rejected | $0.00 |
| F7 | Outside discrepancy | MarketScreener, a financial aggregator, displays FY26 net debt on a basis that omits amounts captured by the filed current funded debt and finance-lease balances used in this DCF. [MarketScreener balance table][market] · [Costco FY26 Form 10-K, balance sheet and Notes 4–5][cost] | Rejected | $0.00 |
| F8 | Outside discrepancy | MarketScreener consensus implies higher December-rebased earnings on lower revenue, with identifiable aggregate below-EBIT differences and an operating and tax residual that does not establish an error in A. [MarketScreener income statements][market] · [Costco FY26 Form 10-K, income statement][cost] | Rejected | $0.00 |
| F9 | Outside discrepancy | MarketScreener, a financial aggregator, shows lower FY27 capex than the issuer’s $7.50 billion cash plan. [MarketScreener Cash Flow Forecast][market] · [Costco FY26 Form 10-K, Capital Expenditure Plans][cost] | Rejected | $0.00 |
| F10 | Assumption | Retail media is a documented member and merchandising lever omitted from the explicit possibilities table, and the evidence supports recording it as a condition without a separate increment to retained profits. [Yahoo partnership][yahoo] · [Moloco selection][moloco] · [Costco CFO, FY25 Q2 call][call] | Partly confirmed, applied | +$0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---|
| A. Disciplined Expansion | $355.60 | $355.60 replay, **$355.91 corrected** |
| B. Overseas Replication | $452.17 | $452.17 replay, **$455.48 corrected** |
| C. Advantage Erosion | $180.05 | $180.05 replay, **$179.97 corrected** |
| D. Liquidity Failure | $0.00 | **$0.00** floored, −$13.12 unfloored |

### Consensus

Revenue and net income are USD billions. EPS uses the same 444.4 million diluted shares throughout.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1, December 4, 2027 | MarketScreener consensus, rebased | 337.059 | 10.380 | $23.36 |
| 1 | Most likely outcome A | 340.185 | 9.641 | $21.70 |
| 1 | Probability-weighted modeled contribution, A–C | 336.783 | 9.545 | $21.48 |
| 1 | Probability-weighted, conditional on going concern | 340.185 | 9.641 | $21.70 |
| 2, December 4, 2028 | MarketScreener consensus, rebased | 354.961 | 11.361 | $25.56 |
| 2 | Most likely outcome A | 368.275 | 10.355 | $23.30 |
| 2 | Probability-weighted modeled contribution, A–C | 363.160 | 10.153 | $22.85 |
| 2 | Probability-weighted, conditional on going concern | 366.829 | 10.256 | $23.08 |

### Gaps

Consensus less A, USD billions. Basis is the supportable aggregate below-EBIT difference at the model tax rate. Its individual other-income components are uncomputable from published consensus.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | +0.7382 | +0.5304 | −0.0886 | +0.2964 |
| 2 | +1.0060 | +0.6529 | −0.3743 | +0.7274 |

### Sensitivities

Corrected per-share values. The pre-fade hold applies after P5 in A, P10 in B and P1 in C.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $425.64 | $305.62 | $329.18 | $349.30 |
| B | $556.44 | $383.40 | $425.94 | $424.24 |
| C | $203.42 | $161.73 | $165.03 | $217.64 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Disciplined Expansion | 0.70 | $355.91 |
| B | Overseas Replication | 0.20 | $455.48 |
| C | Advantage Erosion | 0.09 | $179.97 |
| D | Liquidity Failure | 0.01 | $0.00 |

**Weighted fair value $356.43 per share**

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.70 → 0.70 | $355.60 → $355.91 |
| F1 | B | 0.20 → 0.20 | $452.17 → $455.48 |
| F1 | C | 0.09 → 0.09 | $180.05 → $179.97 |

```json
[
  {"name": "Disciplined Expansion", "probability": 0.70, "fair_value": 355.91},
  {"name": "Overseas Replication", "probability": 0.20, "fair_value": 455.48},
  {"name": "Advantage Erosion", "probability": 0.09, "fair_value": 179.97},
  {"name": "Liquidity Failure", "probability": 0.01, "fair_value": 0.00}
]
```