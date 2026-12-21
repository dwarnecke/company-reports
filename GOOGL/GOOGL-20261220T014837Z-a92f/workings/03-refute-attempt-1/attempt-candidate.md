# Alphabet refutation

Four corrections reduced Alphabet’s probability-weighted value by **$10.16 per diluted GOOGL share**. The largest were straight-line depreciation for commissioned infrastructure and removal of unrelated Search and YouTube growth from the merchant-TPU outcome. The evidence supports retaining all seven outcome definitions and their probabilities.

The valuation date is December 19, 2026. The cost of equity is \(r=0.0498+0.0462=0.0960\), using Treasury’s December 18 nominal 10-year par yield and Damodaran’s December 1 U.S. implied premium with adjusted trailing-12-month payout. Perpetual growth is 3.60%, diluted common shares are 12.4550105 billion, the opening debt share is 26.6925%, and net excess assets are $363.456 billion. Amounts are in USD billions except per-share figures. Sources were retrieved December 19, local time. [U.S. Treasury, daily par yield curve, December 18 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Alphabet, Q3 Form 10-Q, cover and Notes 3–7 and 11–13](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)

## Challenge and independent working

The ten-year failure stories were written before searching. The independent findings were recorded before opening the outside valuations. The PowerShell rebuild started with the prior driver inputs and independently reconstructed product revenue, traffic acquisition and other operating costs, asset commissioning, working capital, interest, tax, and owner cash flow. It reproduced each original per-share value to the cent and the original weighted value of $139.21. Both the operating-capital roll-forward and the financing balance sheet reconcile in every going-concern year. [Pre-search futures](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261220T014837Z-a92f/workings/03-refute-futures-before-search.md) · [Independent findings](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261220T014837Z-a92f/workings/03-refute-own-findings-before-outside.md) · [PowerShell rebuild](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261220T014837Z-a92f/workings/03-refute-rebuild.ps1)

- **F1, depreciation.** The original calculation repeatedly divided remaining net PP&E by 4.4 or 17 years, allowing old assets to continue depreciating past their modeled lives. Alphabet depreciates in-service PP&E straight-line, generally over six years for servers and networking and seven to 40 years for buildings. The rebuild starts from $372.827 billion of September net PP&E, including $145.270 billion still under construction. It applies finite straight-line lives of 4.4 and 17 years to the estimated in-service opening groups and six and 22 years to new groups. It retains the original commissioning estimates and half-period convention. The filing does not give the vintage distribution or a separate land balance, so the remaining lives and blended slow-asset life are estimates. [Alphabet FY2025 Form 10-K, Note 1, Property and Equipment](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm) · [Alphabet Q3 Form 10-Q, Note 7, Property and Equipment](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)
- **F2, acquired intangibles.** The remaining balance had been amortized using a rolling one-fifth charge. The rebuild uses the filed $0.374 billion for the rest of 2026 and $1.310, $1.148, $1.100 and $1.056 billion for 2027–30, with calendar stubs allocated by days. It spreads the filed $3.562 billion thereafter bucket evenly across 2031–36 and uses six-year straight-line cohorts for future purchases. Those two allocations are judgments. [Alphabet Q3 Form 10-Q, Note 9, expected amortization table](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)
- **F3, merchant-TPU scope.** The 20-year model extended the faster Services growth rates alongside Cloud, although the outcome’s cause was external TPU adoption. That gave B02 $875.8 billion of P10 Services revenue versus $819.3 billion in B01. Applying B01’s Services volume and yield path brings it back to $819.3 billion, while preserving the separate Cloud path and associated operating assumptions. Oracle’s deployment and Anthropic’s multichip procurement show a route to external scale, with customer ownership and recurring hardware economics still uncertain. [Oracle, Google TPUs on OCI, deployment scope](https://www.oracle.com/uk/news/announcement/ai-world-oracle-brings-google-tpus-to-oracle-cloud-infrastructure-2026-10-27/) · [Anthropic final prospectus, MD&A, Compute Investments](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)
- **F4, Waymo interest.** The existing $5 billion nonrecourse loan pays Term SOFR plus 5.25% through October 2032. The corrected charge uses 9.58017%, based on the December 18 three-month CME Term SOFR observation of 4.33017% as a flat proxy. The exact reset tenor and future fixings are unavailable. The common cash flow bears 88% of the incremental coupon. The effects end at the modeled October 2032 maturity, after which the existing refinancing convention applies. [Alphabet Q3 Form 10-Q, Note 6, Debt](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) · [CME, Term SOFR benchmark](https://www.cmegroup.com/market-data/cme-group-benchmark-administration/term-sofr.html) · [CME Term SOFR observation series, December 18 row](https://www.global-rates.com/en/interest-rates/cme-term-sofr/)

The biggest unresolved issue is how much cash the infrastructure will produce after commissioning. TeraWulf’s disclosure confirms that an Anthropic demand shock could affect Alphabet’s utilization, investments and guarantees together. The guarantees have effectiveness triggers, limits and lease-assumption or termination provisions. Alphabet’s filing already shows $924.4 billion of purchase commitments, including $213.4 billion due within 12 months, and $75.7 billion of data-center financial support. Those exposures support B05’s capex retrenchment and B07’s separate financing failure. The disclosures do not establish a new immediate claim or a customer-specific loss rate. Oracle’s $11.9 billion of customer prepayments shows that alternative funding can matter, but Alphabet’s share and the obligations it would retain are unavailable. [Alphabet Q3 Form 10-Q, Notes 3 and 10 and MD&A, Future Cash Commitments](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) · [TeraWulf Q3 Form 10-Q, Subsequent Events](https://www.sec.gov/Archives/edgar/data/1083301/000162828026071671/R26.htm) · [Bank of England, November 2026 Financial Stability Report, AI financing](https://www.bankofengland.co.uk/financial-stability-report/2026/november-2026/) · [Oracle November Form 10-Q, cash flows and liquidity](https://www.sec.gov/Archives/edgar/data/1341439/000119312526497485/orcl-20261130.htm)

The outcomes distinguish changes in the source of value. Merchant TPU adoption, commercial-intent migration, forced opening of access, infrastructure retrenchment, and profitable fleet expansion each have a distinct cause. Recession and temporary capacity shortages remain conditions within those outcomes. Robotaxi scale can generate much more revenue while still consuming common cash through fleet replacement and financing. A capacity unwind can have a higher value than intent migration because management cuts capex early and retains Search economics. The post-cutoff filing and announcement check found no verified event requiring a valuation update. The December 18 Helium launch and the November backstop agreement were already within the cutoff.

### Moat and return checks

| Moat | Finding on durability |
|---|---|
| M1 Search access points | Outcome-dependent. Owned surfaces and default behavior preserve commercial access today. The U.S. judgment and appeals can change distribution terms, while direct assistant entry can bypass them. [DOJ, Search case record, final judgment and appeals](https://www.justice.gov/atr/case/us-and-plaintiff-states-v-google-llc) |
| M2 Search index and feedback | Outcome-dependent. Index breadth and query feedback still matter, while data sharing and syndication make replication easier. Commercial results after implementation are unavailable. [European Commission, Alphabet search-data specification proceedings](https://digital-markets-act.ec.europa.eu/businesses-portal/data-access/alphabet-specification-proceedings-sharing-google-search-data_en) |
| M3 YouTube viewer–creator network | Structural remains a judgment. Revenue sharing, accumulated catalog and audience relationships support persistence. Creators can distribute work elsewhere, and comparable churn and pricing data are unavailable. [YouTube, Partner Earnings](https://support.google.com/youtube/answer/72902) · [Nielsen, September–October 2026 Media Distributor Gauge](https://www.nielsen.com/news-center/2026/media-distributor-gauge-sep-oct-2026/) |
| M4 Play distribution | Outcome-dependent. Discovery and billing integration retain some economic value today. Steering and competing billing reduce the barrier, and realized switching remains uncertain. [Alphabet Q3 Form 10-Q, Note 10, Google Play matters](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) |
| M5 Open-web ad stack | Outcome-dependent. Existing publisher and buyer integrations retain liquidity, while remedies can lower switching barriers on both sides. This moat supplies no independent terminal return premium. [DOJ, advertising technology remedies](https://www.justice.gov/opa/pr/department-justice-again-wins-substantial-relief-against-google) |

The 12.0% terminal return on new capital in B01, B02 and B06 rests on Services, with 11.0% in B05 and 9.60% in B03 and B04. In B02, Services still contributes $467.9 billion of P20 segment EBIT on $1,234.0 billion of revenue, before central costs. That gives Services enough weight to support a group premium even though merchant hardware has yet to demonstrate one. Alphabet’s derived historical after-tax returns on average nonfinancial assets were 30.1%, 32.6%, 30.0% and 26.3% TTM. Those are book-asset returns on existing operations and do not measure incremental AI returns. Damodaran’s U.S. advertising and internet-software aggregates of 37.32% and 6.20% illustrate the economics of the mix. The resulting terminal NOPAT reinvestment shares are 30.0%, 32.7% and 37.5%, respectively. B03 and B04 retain positive margins based on their remaining sales and costs. [Alphabet FY2025 Form 10-K, statements and Note 15](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm) · [Alphabet Q3 Form 10-Q, financial statements and Note 14](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) · [Damodaran, U.S. Margins and ROIC by Sector, January 2026](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html)

### Forecast checks

Period 1 uses the last 12 days of Q4 FY2026 plus the first 353 days of FY2027. The modeled Q4 revenue of $146.64 billion follows Q3’s filed $127.577 billion, with holiday seasonality and Cloud capacity coming online. Q3 Cloud revenue and margin were $30.709 billion and 36.2%. The Q4 Cloud estimate is $38.95 billion, with a lower margin carried into P1 as third-party capacity and lease costs rise. The $200 billion FY2026 cash-capex midpoint less $131.953 billion reported through September gives $68.047 billion for Q4. The call signaled a significant FY2027 increase without a dollar target. The forecast’s FY2027 amounts remain judgments. Q3’s $40.576 billion operating income annualizes to $162.3 billion, above P1 EBIT in each case despite higher sales, chiefly because of early infrastructure cost, depreciation and shared AI spending. [Alphabet Q3 Form 10-Q, income and cash-flow statements and Note 14](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) · [Alphabet Q3 earnings call, Ashkenazi prepared remarks and Q&A](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx)

The $167.110 billion estimate of cash and debt securities at the valuation date rolls September’s $174.698 billion forward with estimated operating cash and capex, post-quarter debt proceeds, dividends and the Anthropic purchase. The excess-asset bridge includes restricted and tax-adjusted portfolio marks and leaves minimum operating cash in the business. Anthropic’s final prospectus and Google’s SpaceX Schedule 13G verify the major share positions. The existing 25% and 15% realization haircuts, cash timing and tax bases remain estimates. [Alphabet Q3 Form 10-Q, balance sheet and Notes 3 and 6](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) · [Anthropic final prospectus, concurrent private placement and ownership](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Google, SpaceX Schedule 13G, Item 4](https://www.sec.gov/Archives/edgar/data/1181412/000119312526352289/xslSCHEDULE_13G_X02/primary_doc.xml)

| ID | Research P5 / P10 revenue | Corrected P5 / P10 revenue | Deviation P5 / P10 |
|---|---:|---:|---:|
| B01 | 800 / 1,200 | 892.0 / 1,229.5 | +11.5% / +2.5% |
| B02 | 950 / 1,550 | 1,043.4 / 1,693.0 | +9.8% / +9.2% |
| B03 | 610 / 800 | 657.8 / 821.8 | +7.8% / +2.7% |
| B04 | 700 / 955 | 729.5 / 954.6 | +4.2% / 0.0% |
| B05 | 665 / 910 | 729.7 / 968.4 | +9.7% / +6.4% |
| B06 | 825 / 1,275 | 910.7 / 1,293.7 | +10.4% / +1.5% |

All deviations are within 25%. The closest comparison on the high-value side is B02’s Cloud acceleration, which still has 8.7% consolidated growth in P10 and supports a 20-year forecast. The early downturn remains in each going-concern path. The rebound reflects different economics in each case, including capacity utilization in B01 and B02, slower capital additions in B05, and a partial recovery in commercial yield from a lower base in B03 and B04.

## Outside views

| Finding | View and basis | Comparison with the evidence |
|---|---|---|
| F10 | MCH Analysis, Dec. 19, five fiscal years of unlevered FCF, 9.0% WACC and 12.62 billion forward diluted shares. $224 at 2.5% perpetual growth or $272 using a 20× exit. June net cash basis. | The disclosed bridge makes the gap testable. P5 sales of $979 billion are between B01 and B02, while its $323 billion EBIT and $218 billion FCF depend on faster margin and cash conversion. Alphabet’s filing verifies the capacity build and the segment starting points. It does not establish those commissioning, expense and cash conversion assumptions. [MCH, Model Appendix and Assumption Register](https://www.mchanalysis.com/research/googl-research-2026.html) · [Alphabet Q3 Form 10-Q, Notes 4, 7 and 14](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) |
| F11 | 2 Comma Investor, Oct. 31, first year ends Sept. 30, 2027. Ten years of unlevered operating cash after capex, 9.0% hurdle, 3.0% perpetual growth and 12.294 billion common shares. Working capital and Other Bets are excluded, with preferred deducted in the bridge. $214 base, $334 bull and $114 bear. | P10 base revenue of $1,246 billion is close to B01. The largest economic gap is capex falling to 17% of sales from year six, versus 23.3% in B01 at P10. Prior capex shares and the current spending guidance support testing that possibility. The commitments and immature AI replacement cycle leave a durable reduction unproven. [2 Comma Investor, Alphabet initiation, pp. 3–5 and Methodology](https://twocommainvestor.com/assets/reports/2CI_GOOG_Initiation_2026-10-31.pdf#page=3) · [Alphabet Q3 Form 10-Q, commitments and capital expenditure](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) |
| F12 | Bullseye Investing, Dec. 14, long-run bearish thesis on commercial clicks and AI-financing concentration. No cash-flow series, stated horizon, share count or rate. | The near-term commitments are verifiable. The claimed Anthropic share of Alphabet’s backlog lacks a matching primary numerator and denominator. Organic click losses and reported paid Search clicks measure different things. Alphabet’s paid clicks rose 8% in Q3. The causal exposures already sit in B03, B05 and B07. [Bullseye, Advertising Cannibalism and capex discussion](https://bullseyeinvesting.substack.com/p/why-i-turned-bearish-on-google) · [Alphabet Q3 Form 10-Q, Notes 2, 3 and 10 and MD&A monetization metrics](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) · [Anthropic final prospectus, Compute Investments](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) |
| F13 | GuruFocus, Dec. 14, $47.20 per share on an FCF basis with the path, discount rate, horizon and share basis undisclosed. Its $375.50 earnings case capitalizes adjusted EPS growing 25.4% for 10 years and 4% for years 11–20 at an 11% rate. | The filed income and cash-flow statements verify the earnings-to-cash wedge. The low valuation lacks a reproducible operating case. The high valuation carries earnings through to value without funding the associated reinvestment. [GuruFocus, earnings and FCF DCF sections](https://www.gurufocus.com/news/9254555/is-googl-undervalued-dcf-says-worth-376) · [Alphabet Q3 Form 10-Q, statements of income and cash flows](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) |

## Corrected schedules

Sales and EBIT are consolidated. Capex, D&A, net income, net investment, borrowing and owner cash are common-attributable. SBC remains an expense. Owner cash equals common net income less net investment plus borrowing. Net investment includes capex less D&A plus working-capital investment and other reinvestment. The detailed schedules show segment EBIT, working capital, taxes, interest, preferred dividends, and every annual balance-sheet roll-forward. [Detailed corrected schedules](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261220T014837Z-a92f/workings/03-refute-schedules.md)

### B01 Integrated Adaptation

| P | Sales | EBIT | Capex | D&A | Common NI | Net investment | New borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 617.5 | 148.3 | 276.8 | 62.9 | 114.0 | 199.7 | 53.3 | -32.4 |
| 2 | 675.3 | 142.0 | 259.5 | 94.9 | 106.6 | 168.4 | 44.9 | -16.8 |
| 3 | 708.3 | 121.1 | 258.2 | 127.2 | 88.6 | 131.6 | 35.1 | -7.9 |
| 4 | 803.5 | 134.5 | 273.8 | 160.2 | 98.0 | 118.9 | 31.7 | 10.9 |
| 5 | 892.0 | 168.5 | 281.7 | 166.2 | 123.8 | 122.6 | 32.7 | 33.9 |
| 6 | 964.0 | 174.5 | 280.1 | 194.2 | 127.1 | 92.6 | 24.7 | 59.2 |
| 7 | 1,042.2 | 195.0 | 276.3 | 209.6 | 142.4 | 73.8 | 19.7 | 88.3 |
| 8 | 1,114.1 | 222.8 | 264.9 | 215.8 | 163.5 | 56.2 | 15.0 | 122.2 |
| 9 | 1,177.4 | 248.1 | 268.0 | 221.4 | 182.7 | 49.7 | 13.3 | 146.2 |
| 10 | 1,229.5 | 271.1 | 286.7 | 227.1 | 200.0 | 60.0 | 16.0 | 156.0 |

### B02 Merchant TPU Standard

| P | Sales | EBIT | Capex | D&A | Common NI | Net investment | New borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 641.7 | 155.8 | 298.1 | 63.7 | 120.1 | 223.4 | 59.6 | -43.7 |
| 2 | 720.2 | 153.8 | 288.1 | 98.0 | 115.9 | 198.6 | 53.0 | -29.6 |
| 3 | 777.8 | 136.8 | 305.1 | 134.0 | 100.7 | 175.0 | 46.7 | -27.6 |
| 4 | 910.0 | 157.5 | 345.3 | 173.0 | 115.7 | 182.7 | 48.8 | -18.2 |
| 5 | 1,043.4 | 198.9 | 380.0 | 187.8 | 146.8 | 204.7 | 54.6 | -3.3 |
| 6 | 1,153.6 | 208.7 | 397.8 | 227.5 | 152.4 | 180.8 | 48.3 | 19.8 |
| 7 | 1,277.3 | 234.3 | 414.3 | 256.6 | 170.9 | 169.3 | 45.2 | 46.8 |
| 8 | 1,408.0 | 271.8 | 427.0 | 277.9 | 198.9 | 161.4 | 43.1 | 80.5 |
| 9 | 1,546.4 | 313.6 | 435.3 | 299.6 | 230.2 | 147.4 | 39.3 | 122.2 |
| 10 | 1,693.0 | 364.6 | 437.1 | 319.7 | 269.0 | 130.3 | 34.8 | 173.5 |
| 11 | 1,845.9 | 425.0 | 428.5 | 335.9 | 315.3 | 106.4 | 28.4 | 237.3 |
| 12 | 2,003.3 | 493.7 | 408.8 | 348.5 | 368.2 | 74.7 | 19.9 | 313.5 |
| 13 | 2,161.7 | 551.1 | 445.5 | 359.1 | 413.1 | 100.2 | 26.7 | 339.7 |
| 14 | 2,316.9 | 606.2 | 481.1 | 370.8 | 455.9 | 124.1 | 33.1 | 365.0 |
| 15 | 2,464.3 | 655.9 | 514.5 | 384.6 | 494.2 | 143.2 | 38.2 | 389.2 |
| 16 | 2,599.4 | 697.4 | 544.4 | 401.3 | 525.7 | 155.5 | 41.5 | 411.7 |
| 17 | 2,717.4 | 729.1 | 569.5 | 420.4 | 549.3 | 160.4 | 42.8 | 431.8 |
| 18 | 2,840.8 | 761.3 | 601.2 | 441.5 | 573.3 | 171.0 | 45.6 | 447.9 |
| 19 | 2,970.0 | 788.6 | 638.3 | 469.8 | 593.2 | 179.8 | 48.0 | 461.4 |
| 20 | 3,105.1 | 816.4 | 681.2 | 500.3 | 613.5 | 192.3 | 51.3 | 472.5 |

### B03 Intent Migration

| P | Sales | EBIT | Capex | D&A | Common NI | Net investment | New borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 594.4 | 140.8 | 261.3 | 62.3 | 107.1 | 184.8 | 49.3 | -28.3 |
| 2 | 604.8 | 112.9 | 228.7 | 92.3 | 82.3 | 137.6 | 36.7 | -18.6 |
| 3 | 600.1 | 76.2 | 217.7 | 121.1 | 51.6 | 95.3 | 25.4 | -18.3 |
| 4 | 630.5 | 61.7 | 218.2 | 149.1 | 38.9 | 69.5 | 18.5 | -12.0 |
| 5 | 657.8 | 70.5 | 213.7 | 148.4 | 45.0 | 68.9 | 18.4 | -5.6 |
| 6 | 687.1 | 59.9 | 211.2 | 168.7 | 35.5 | 46.4 | 12.4 | 1.6 |
| 7 | 718.5 | 61.7 | 202.4 | 176.2 | 36.4 | 30.8 | 8.2 | 13.9 |
| 8 | 751.7 | 72.8 | 191.4 | 175.3 | 44.8 | 20.9 | 5.6 | 29.5 |
| 9 | 786.4 | 84.2 | 190.5 | 174.7 | 53.5 | 17.8 | 4.8 | 40.4 |
| 10 | 821.8 | 96.6 | 199.7 | 174.8 | 63.0 | 25.7 | 6.9 | 44.1 |

### B04 Access Opens

| P | Sales | EBIT | Capex | D&A | Common NI | Net investment | New borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 605.0 | 144.6 | 270.0 | 62.6 | 110.4 | 193.0 | 51.5 | -31.0 |
| 2 | 630.2 | 125.2 | 238.1 | 93.5 | 92.3 | 146.3 | 39.0 | -14.9 |
| 3 | 636.2 | 94.2 | 230.0 | 123.4 | 66.2 | 105.4 | 28.1 | -11.1 |
| 4 | 685.5 | 88.9 | 234.8 | 153.0 | 60.7 | 84.6 | 22.6 | -1.3 |
| 5 | 729.5 | 105.2 | 233.8 | 154.3 | 72.6 | 84.0 | 22.4 | 11.0 |
| 6 | 774.4 | 100.9 | 234.4 | 176.9 | 68.0 | 61.9 | 16.5 | 22.7 |
| 7 | 822.5 | 109.4 | 227.6 | 187.0 | 74.0 | 45.9 | 12.3 | 40.3 |
| 8 | 869.0 | 126.2 | 218.2 | 188.4 | 86.5 | 35.2 | 9.4 | 60.7 |
| 9 | 913.5 | 141.8 | 220.5 | 190.2 | 98.1 | 32.5 | 8.7 | 74.3 |
| 10 | 954.6 | 157.0 | 234.8 | 192.7 | 109.4 | 42.6 | 11.4 | 78.2 |

### B05 Capacity Unwind

| P | Sales | EBIT | Capex | D&A | Common NI | Net investment | New borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 595.5 | 141.4 | 248.7 | 61.8 | 106.7 | 172.6 | 46.1 | -19.8 |
| 2 | 615.7 | 126.4 | 195.3 | 89.9 | 92.0 | 105.0 | 28.0 | 15.0 |
| 3 | 610.9 | 91.9 | 162.5 | 114.5 | 63.3 | 46.4 | 12.4 | 29.3 |
| 4 | 674.0 | 105.5 | 166.1 | 136.7 | 73.6 | 31.7 | 8.5 | 50.3 |
| 5 | 729.7 | 138.0 | 194.6 | 131.1 | 98.9 | 65.4 | 17.5 | 50.9 |
| 6 | 779.2 | 142.3 | 190.8 | 147.9 | 101.2 | 48.1 | 12.8 | 65.9 |
| 7 | 832.2 | 158.6 | 185.8 | 152.9 | 113.4 | 38.3 | 10.2 | 85.3 |
| 8 | 882.1 | 180.2 | 183.1 | 151.6 | 129.6 | 36.4 | 9.7 | 102.9 |
| 9 | 928.0 | 196.9 | 190.1 | 153.5 | 141.9 | 38.4 | 10.3 | 113.8 |
| 10 | 968.4 | 209.9 | 208.2 | 158.4 | 151.2 | 49.9 | 13.3 | 114.6 |

### B06 Robotaxi Scale

| P | Sales | EBIT | Capex | D&A | Common NI | Net investment | New borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 617.6 | 148.1 | 279.7 | 63.0 | 113.9 | 202.1 | 54.0 | -34.3 |
| 2 | 675.8 | 141.6 | 260.0 | 95.2 | 106.3 | 168.8 | 45.1 | -17.5 |
| 3 | 710.2 | 120.4 | 259.7 | 127.6 | 87.9 | 132.7 | 35.4 | -9.3 |
| 4 | 809.7 | 133.3 | 278.1 | 161.0 | 96.9 | 122.3 | 32.6 | 7.2 |
| 5 | 910.7 | 166.2 | 293.6 | 167.8 | 121.8 | 132.4 | 35.3 | 24.7 |
| 6 | 992.6 | 172.0 | 290.5 | 197.2 | 124.8 | 100.6 | 26.8 | 51.1 |
| 7 | 1,081.3 | 193.3 | 288.8 | 214.1 | 140.4 | 82.0 | 21.9 | 80.4 |
| 8 | 1,165.0 | 223.0 | 275.8 | 221.8 | 162.7 | 61.6 | 16.4 | 117.5 |
| 9 | 1,237.1 | 251.1 | 277.0 | 228.9 | 183.7 | 51.6 | 13.8 | 145.8 |
| 10 | 1,293.7 | 277.2 | 296.5 | 235.8 | 203.1 | 61.1 | 16.3 | 158.2 |

### Terminal reconciliation

| ID | Last P | Last sales growth | Last EBIT margin | Terminal NOPAT | Terminal net investment | Terminal borrowing | Terminal owner cash | PV explicit cash | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| B01 | 10 | 4.4% | 22.1% | 223.6 | 67.1 | 17.9 | 158.0 | 245.2 | 1,053.1 |
| B02 | 20 | 4.6% | 26.3% | 672.7 | 201.8 | 53.9 | 487.0 | 1,019.4 | 1,297.8 |
| B03 | 10 | 4.5% | 11.8% | 79.8 | 29.9 | 8.0 | 43.5 | -9.3 | 289.9 |
| B04 | 10 | 4.5% | 16.4% | 128.6 | 48.2 | 12.9 | 78.1 | 84.2 | 520.2 |
| B05 | 10 | 4.4% | 21.7% | 172.1 | 56.3 | 15.0 | 115.3 | 311.8 | 768.1 |
| B06 | 10 | 4.6% | 21.4% | 227.2 | 68.1 | 18.2 | 160.4 | 223.2 | 1,068.8 |

Terminal net investment is terminal NOPAT times \(g/R\). Terminal borrowing applies \(L\), and terminal owner cash is capitalized at \(r-g\), then discounted to December 19, 2026. In B01, terminal cash accounts for about 81% of the discounted operating cash flows before excess assets. The step from last-period net investment to formula-driven terminal investment remains a modeling convention, with maintenance requirements and useful lives as its largest uncertainties. The B07 independent test reproduced the unchanged year-three recovery. Stress proceeds of $485.00 billion less $440.25 billion of priority claims leave $44.75 billion for common equity. The unfloored and floored values both round to $2.73 per share. Disposal prices and negotiated claims are judgments. [Alphabet Q3 Form 10-Q, Notes 4, 6, 10 and 11](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| Assistants win checkout while Google retains informational queries | Query volume preserves commercial yield | Live commerce routes support both Google and rival assistants. [Google, UCP checkout](https://blog.google/products-and-platforms/products/shopping/ucp-checkout-expansion/) · [Shopify, ChatGPT checkout controls](https://changelog.shopify.com/posts/manage-whether-ai-agents-can-buy-your-products-for-shoppers-through-chatgpt) | B03 |
| Default access and publisher inputs become more expensive together | Distribution and feedback retain existing economics | U.S. remedies and European data-access proceedings affect two separate inputs. [DOJ case record](https://www.justice.gov/atr/case/us-and-plaintiff-states-v-google-llc) · [European Commission data-access proceedings](https://digital-markets-act.ec.europa.eu/businesses-portal/data-access/alphabet-specification-proceedings-sharing-google-search-data_en) | B04 |
| AI buyer distress hits demand, equity stakes and backstops together | Capacity orders and financial claims behave independently | The lease and backstop provisions establish the linkage. [TeraWulf Q3 Form 10-Q, Subsequent Events](https://www.sec.gov/Archives/edgar/data/1083301/000162828026071671/R26.htm) | B05 or B07, depending on solvency |
| TPU sales grow but buyers retain the inference relationship | Merchant hardware carries recurring platform economics | Anthropic discloses a multichip architecture and increasing direct procurement. [Anthropic final prospectus, Compute Investments](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) | B01 for commoditized sales, F3 for merchant-case scope |
| Waymo scales while fleet and insurance obligations stay with it | Operating partnerships transfer capital risk | Uber takes on fleet operations under the partnership. The available terms leave ultimate vehicle and insurance economics uncertain. [Uber and Waymo, Austin and Atlanta partnership](https://investor.uber.com/news-events/news/press-release-details/2024/Uber-and-Waymo-Expand-Partnership-to-Bring-Autonomous-Ride-Hailing-to-Austin-and-Atlanta/default.aspx) | B01 for retained burden, F4 for funding cost |
| Cheaper inference improves conversion and frees capital | Richer answers need proportionately more infrastructure | Helium verifies lower offered price points and AI Mode availability. Successful-task costs are unreported. [Google, Introducing Gemini Helium, pricing and availability](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/) | B01 upside tail, F6 |
| Google earns a toll on orders outside Search | Monetization stays in current Services and Cloud lines | Competing merchant and payment rails exist. A material Google take rate remains unverified. [Shopify checkout controls](https://changelog.shopify.com/posts/manage-whether-ai-agents-can-buy-your-products-for-shoppers-through-chatgpt) · [Visa and OpenAI, agentic commerce](https://corporate.visa.com/en/sites/visa-perspectives/newsroom/visa-openai-power-next-generation-commerce.html) | F6 |
| Customers fund hardware and power while Google keeps recurring sales | More Cloud revenue requires proportionate Alphabet capex | Oracle’s prepayments show the timing benefit can exist. [Oracle November Form 10-Q, liquidity and cash flows](https://www.sec.gov/Archives/edgar/data/1341439/000119312526497485/orcl-20261130.htm) | B02 upside tail |
| Grid hookups let Alphabet energize sites ahead of rivals | Competitors can match capacity delivery times | Intersect gives Alphabet access to co-located generation development. Sustained scarcity rents remain unverified. [Intersect, Alphabet transaction announcement](https://www.intersect.com/news/alphabet-announces-agreement-to-acquire-intersect-to-advance-u-s-energy-innovation) | B02 upside tail, B05 timing condition |
| Funding and security terms change what common holders receive | Modeled coupons and realization values are accurate | The Waymo coupon and major stake counts are verified. Restrictions and discounted proceeds remain sensitive to timing. [Alphabet Q3 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) · [Anthropic final prospectus, ownership and transfer restrictions](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) | F4 and F8 |

## Findings

Effects are sequential changes in the weighted result calculated from each stage’s printed cents.

| ID | Type | Finding and source | Disposition | Signed effect per share |
|---|---|---|---|---:|
| F1 | Calculation error | Declining opening-book charges conflicted with straight-line PP&E depreciation. [Alphabet FY2025 Form 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm) | Confirmed | −$5.12 |
| F2 | Calculation error | A generic amortization charge bypassed the dated schedule for acquired intangibles. [Alphabet Q3 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) | Confirmed | −$0.18 |
| F3 | Calculation error | B02’s longer forecast unintentionally extended Services growth beyond the case’s Cloud mechanism. [Model driver inputs](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261220T014837Z-a92f/workings/02-model-inputs.ps1) | Confirmed | −$4.81 |
| F4 | Calculation error | The parent borrowing rate obscured Waymo’s existing secured loan spread. [Alphabet Q3 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) | Confirmed | −$0.05 |
| F5 | Assumption | Linked exposures are real; timing and contractual caps support the existing unwind and default paths. [TeraWulf Q3 Form 10-Q, Subsequent Events](https://www.sec.gov/Archives/edgar/data/1083301/000162828026071671/R26.htm) | Partly confirmed | |
| F6 | Assumption | Lower API list prices and new checkout access are observable. Sustainable cost savings and a standalone toll are unverified. [Google Helium](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/) · [Shopify checkout](https://changelog.shopify.com/posts/manage-whether-ai-agents-can-buy-your-products-for-shoppers-through-chatgpt) | Partly confirmed | |
| F7 | Assumption | The P1 build respects 2026 capex guidance and the direction of 2027 guidance. The 2027 spending and margin levels are estimates. [Alphabet Q3 earnings call, CFO remarks and Q&A](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx) | Rejected | |
| F8 | Assumption | The strategic stake counts reconcile to ownership disclosures. Realization deductions lack a stronger replacement basis. [Anthropic final prospectus](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Google, SpaceX Schedule 13G](https://www.sec.gov/Archives/edgar/data/1181412/000119312526352289/xslSCHEDULE_13G_X02/primary_doc.xml) | Rejected | |
| F9 | Assumption | Remedies weaken several barriers. The retained Services moats still support the premiums in the outcomes that preserve them. [DOJ Search case](https://www.justice.gov/atr/case/us-and-plaintiff-states-v-google-llc) · [YouTube Partner Earnings](https://support.google.com/youtube/answer/72902) | Partly confirmed | |
| F10 | Outside discrepancy | Transparent unlevered bridge, with stronger margins and cash conversion than the primary disclosures establish. [MCH, Model Appendix](https://www.mchanalysis.com/research/googl-research-2026.html) | Rejected | |
| F11 | Outside discrepancy | Transparent scenario model. Its earlier capex normalization is possible, with weak evidence for persistence. [2 Comma Investor, pp. 3–5](https://twocommainvestor.com/assets/reports/2CI_GOOG_Initiation_2026-10-31.pdf#page=3) | Partly confirmed | |
| F12 | Outside discrepancy | Useful filing-based exposure analysis. The specific customer concentration and conversion-loss estimates are weakly supported. [Bullseye Investing, bearish thesis](https://bullseyeinvesting.substack.com/p/why-i-turned-bearish-on-google) | Partly confirmed | |
| F13 | Outside discrepancy | Earnings and cash do diverge. The low FCF output lacks reproducible assumptions, and the high EPS output omits reinvestment. [GuruFocus, two DCF sections](https://www.gurufocus.com/news/9254555/is-googl-undervalued-dcf-says-worth-376) | Partly confirmed | |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| B01 | $140.14 | $133.43 |
| B02 | $244.23 | $215.23 |
| B03 | $55.68 | $51.71 |
| B04 | $82.25 | $77.71 |
| B05 | $118.83 | $115.89 |
| B06 | $140.12 | $132.91 |
| B07 | $2.73 | $2.73 |

## Consensus

The consensus diagnostic uses quarterly estimates, with each period taking 12/92 of the prior December quarter, January through September in full, and 80/92 of the ending December quarter. Q4 FY2028 is the residual of FY2028 consensus less the first three quarterly estimates. Annual and quarterly contributor sets can differ. EPS divides rebased net income by this run’s diluted count. The weighted model conditions on the 99% going-concern probability because B07 has a recovery waterfall and no earnings forecast. [MarketScreener, Alphabet projected quarterly and annual income statements, Net Sales, EBIT and Net Income](https://www.marketscreener.com/quote/stock/ALPHABET-INC-24203373/finances/)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus, rebased | 630.95 | 183.37 | $14.72 |
| 1 | Weighted model, conditional on going concern | 615.64 | 113.14 | $9.08 |
| 1 | B01 Integrated Adaptation | 617.52 | 113.96 | $9.15 |
| 2 | Consensus, rebased | 779.35 | 227.70 | $18.28 |
| 2 | Weighted model, conditional on going concern | 663.75 | 102.02 | $8.19 |
| 2 | B01 Integrated Adaptation | 675.30 | 106.63 | $8.56 |

The near-term earnings gap mainly reflects EBIT margins of 34.00% and 34.85% in consensus versus 23.99% and 20.61% in the weighted model. In P2, consensus also has $115.60 billion more revenue. The model carries higher incremental serving, shared AI and infrastructure costs relative to sales, charges interest on opening debt, and excludes financial-asset income from normalized common earnings. These comparisons are diagnostic. Differences in estimate definitions limit the precision of the earnings bridge. [MarketScreener, projected income statements](https://www.marketscreener.com/quote/stock/ALPHABET-INC-24203373/finances/) · [Alphabet Q3 Form 10-Q, Note 3 and income statement](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)

## Sensitivities

Holding peak ratios preserves the first peak period’s margin, capex, D&A and working-capital ratios. In five cases the peak is P1, when high capex relative to sales makes the combined sensitivity less valuable despite the higher margin.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| B01 | $161.81 | $113.47 | $116.32 | $75.39 (P1) |
| B02 | $273.55 | $174.87 | $187.13 | $218.01 (P17) |
| B03 | $57.53 | $47.27 | $42.91 | $47.96 (P1) |
| B04 | $88.76 | $69.32 | $65.34 | $53.10 (P1) |
| B05 | $137.02 | $100.92 | $104.85 | $61.71 (P1) |
| B06 | $161.61 | $112.76 | $115.40 | $77.13 (P1) |
| B07 | $2.81 | $2.66 | $2.73 | N/A |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | B01 | 0.40 → 0.40 | $140.14 → $133.72 |
| F1 | B02 | 0.20 → 0.20 | $244.23 → $239.37 |
| F1 | B03 | 0.15 → 0.15 | $55.68 → $51.95 |
| F1 | B04 | 0.10 → 0.10 | $82.25 → $77.96 |
| F1 | B05 | 0.09 → 0.09 | $118.83 → $116.13 |
| F1 | B06 | 0.05 → 0.05 | $140.12 → $133.21 |
| F2 | B01 | 0.40 → 0.40 | $133.72 → $133.49 |
| F2 | B02 | 0.20 → 0.20 | $239.37 → $239.33 |
| F2 | B03 | 0.15 → 0.15 | $51.95 → $51.76 |
| F2 | B04 | 0.10 → 0.10 | $77.96 → $77.76 |
| F2 | B05 | 0.09 → 0.09 | $116.13 → $115.93 |
| F2 | B06 | 0.05 → 0.05 | $133.21 → $132.97 |
| F3 | B02 | 0.20 → 0.20 | $239.33 → $215.29 |
| F4 | B01 | 0.40 → 0.40 | $133.49 → $133.43 |
| F4 | B02 | 0.20 → 0.20 | $215.29 → $215.23 |
| F4 | B03 | 0.15 → 0.15 | $51.76 → $51.71 |
| F4 | B04 | 0.10 → 0.10 | $77.76 → $77.71 |
| F4 | B05 | 0.09 → 0.09 | $115.93 → $115.89 |
| F4 | B06 | 0.05 → 0.05 | $132.97 → $132.91 |

**Weighted fair value is $129.05 per diluted GOOGL share.** The printed probabilities sum to 1.00, and the printed per-share values give a weighted sum of $129.0484 before rounding.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| B01 | Integrated Adaptation | 0.40 | $133.43 |
| B02 | Merchant TPU Standard | 0.20 | $215.23 |
| B03 | Intent Migration | 0.15 | $51.71 |
| B04 | Access Opens | 0.10 | $77.71 |
| B05 | Capacity Unwind | 0.09 | $115.89 |
| B06 | Robotaxi Scale | 0.05 | $132.91 |
| B07 | Commitment Default | 0.01 | $2.73 |

```json
[
  {"name": "Integrated Adaptation", "probability": 0.40, "fair_value": 133.43},
  {"name": "Merchant TPU Standard", "probability": 0.20, "fair_value": 215.23},
  {"name": "Intent Migration", "probability": 0.15, "fair_value": 51.71},
  {"name": "Access Opens", "probability": 0.10, "fair_value": 77.71},
  {"name": "Capacity Unwind", "probability": 0.09, "fair_value": 115.89},
  {"name": "Robotaxi Scale", "probability": 0.05, "fair_value": 132.91},
  {"name": "Commitment Default", "probability": 0.01, "fair_value": 2.73}
]
```