# Microsoft valuation refutation

**The revised fair value is $376.21 per diluted MSFT share, down from $387.56.** Two corrections to the opening balance sheet and cash bridge account for $0.25 of the reduction. A new outcome in which accelerator replacement stays expensive despite healthy demand accounts for $11.10.

**Valuation date December 19, 2026, U.S. Central time.** The discount rate is exactly `0.0498 + 0.0462 = 0.0960`, and perpetual growth is `0.0325`. The model uses 7.446194552 billion diluted Nasdaq common shares, a debt share of 20.892792%, and $69.423 billion of common excess assets plus the outcome-specific OpenAI interest. Dollar amounts are USD billions unless shown per share. Sources were retrieved December 20, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve, December 18 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_=&type=daily_treasury_yield_curve) · [Aswath Damodaran, December 1 implied U.S. premium, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Microsoft, September 2026 Form 10-Q, cover and EPS note](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

## Challenge and independent rebuild

The ten-year pre-mortem was written before the audit searches. The largest downside stories involved replacement spending that outlasted the initial AI build, weaker pricing despite high utilization, a lab funding failure that left lease obligations behind, and agents that took over the customer interface. The largest upside stories involved paid workflow automation, much cheaper fleet renewal, and customers taking on more of the capital bill. The independent findings were recorded before reading outside appraisals or consensus.

I rebuilt quarterly and annual product revenue, segment delivery and operating costs, asset-vintage depreciation, working capital, taxes, opening-debt interest, financing and equity cash flow in PowerShell. The rebuild used the original model’s declared inputs and separately calculated its own schedules. It reproduced all eight original per-share values to the cent. F1 and F2 then changed the starting balance sheet and financing bridge. The forecast passed the following operating checks.

- **Period 1.** September recorded $92.279 billion of revenue and $45.915 billion of operating income. The model uses 12 days of the December 2026 quarter, three full intervening quarters and 80 days of the December 2027 quarter. Its December 2026 base inputs are the $96.55 billion revenue midpoint, $32.8 billion of COGS, $18.55 billion of operating expense and $52 billion of capex against guidance above $50 billion. A’s $441.59 billion for period 1 is above September’s $369.12 billion annualized run rate because the forecast includes additional capacity and several quarters of growth. Its 42.3% operating margin is below the December guide’s implied 46.8% as new equipment enters depreciation. The December shareholder meeting supported positive FY27 company-defined free cash flow and disclosed that roughly three-quarters of September capex went to short-lived assets. The company’s cash-flow measure and this run’s financing-inclusive owner cash flow have different capex and SBC treatment. [Microsoft, September 2026 Form 10-Q, income statement](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [Microsoft, FY27 Q1 call, CFO outlook](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) · [Microsoft, December 8 annual meeting, CFO Q&A](https://www.microsoft.com/en-us/investor/events/fy-2027/2026-annual-shareholder-meeting)
- **Sales and cycle.** Every original period-5 and period-10 forecast is within 8.8% of its research size. The widest gap is C’s period-10 revenue of $606.69 billion against $665 billion. Its lower realized prices and utilization explain the gap. The forecast also retains the PC downturn and partial recovery in the going concerns. Management’s December-quarter guidance for a mid-thirties decline in Windows OEM and Devices and continued pressure through FY27 supports the near-term decline. [Microsoft, FY27 Q1 call, Devices and Consumer outlook](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1)
- **Commitments, tax and funding.** The $364.6 billion of leases that had yet to commence spans FY27–34 and includes conditional arrangements. The operating cases carry staged investment and rent, with a separate financing and priority-claims waterfall in H. Microsoft’s September filing also reports $28.9 billion of proposed IRS adjustments plus penalties and interest, and $30.6 billion of unrecognized tax benefits and other income tax liabilities. The model’s $12 billion period-5 settlement is a judgment against that existing reserve. The filing establishes the amount sought and the dispute, while the timing and cash settlement remain open. The December bridge estimates the other post-balance-sheet movements. The diluted count combines the latest verified October basic count with September treasury-stock-method dilution, since the December net share movement was unavailable. [Microsoft, September 2026 Form 10-Q, cover, Notes 10, 12–14 and EPS note](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

### Opening cash and historical returns

For **F1**, the filed $7.279 billion September dividend payable was a shareholder distribution. The model carried it in operating liabilities and deducted an estimated $7.277 billion payment in December. Reclassifying it raises September invested capital from $502.246 billion to $509.525 billion against $106.454 billion of carrying debt and finance leases. The December operating balance opens at $751.680 billion of assets, $202.473 billion of operating liabilities, $138.114 billion of financing debt and $411.093 billion of book equity. [Microsoft, September 2026 Form 10-Q, balance sheet and Notes 9, 12 and 14, September 15 declaration and December 10 payment](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

For **F2**, the prospectus cover implies $24.911915 billion of proceeds after underwriting discounts. Estimated issuer expenses of $0.0347 billion reduce cash proceeds to $24.877215 billion. With the filed dividend and the original estimates for other December movements, unrestricted opening liquidity is $70.976780 billion. The common excess asset figure deducts the $15 billion operating minimum and adds 80% of the $16.808 billion unrestricted residual investment pool. The separately estimated OpenAI interest is carried by outcome. [Microsoft, November 2026 Form 424B2, cover and Underwriting, PDF p. 37](https://microsoft.gcs-web.com/static-files/bc43092e-acb1-49d2-8dc5-14ed656f24d0) · [Microsoft, September 2026 Form 10-Q, Notes 1 and 4, investment and restriction disclosures](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

The dividend classification also overstated historical ROIC. The corrected calculation adds each fiscal year-end distribution payable to invested capital before averaging it with the prior year. Latest comparative dividend figures are used where available. [Microsoft FY24 Annual Report, dividends and equity](https://www.microsoft.com/investor/reports/ar24/) · [Microsoft FY25 Annual Report, dividends and equity](https://www.microsoft.com/investor/reports/ar25/) · [Microsoft FY26 Annual Report, Note 15 and consolidated statements](https://www.microsoft.com/investor/reports/ar26/)

| Fiscal year | Year-end dividend payable | NOPAT | Average corrected invested capital | Original ROIC | Corrected ROIC |
|---|---:|---:|---:|---:|---:|
| 2024 | 5.574 | 89.482 | 220.800 | 41.53% | 40.53% |
| 2025 | 6.168 | 105.869 | 310.844 | 34.71% | 34.06% |
| 2026 | 6.759 | 125.127 | 413.698 | 30.73% | 30.25% |

### New outcome I — Accelerator Replacement Burden

**Operating path.** Conventional migration and paid software attach follow A. Accelerator fleets remain busy, but economic lifetimes shorten and memory, networking and refresh costs keep dollar replacement spending high. Customers continue to pay for capacity. Microsoft can defer uneconomic expansion, and the model retains positive owner cash flow. **Resolved by FY29–32**, when several deployed accelerator cohorts have run long enough to compare utilization and paid demand with useful lives and like-for-like replacement outlays.

Amazon shortened the useful life of a subset of servers and network gear from six years to five, raising annual depreciation by $1.4 billion, chiefly at AWS. It had previously lengthened server lives, which shows both directions are possible. CoreWeave’s September disclosures show the speed at which technology equipment and depreciation can accumulate. On the upside, Microsoft expects Maia 300 to deliver 40% more tokens per megawatt than leading GPU-based systems, and up to seven times Maia 200’s rack throughput in the specified configuration. These are system and workload measures. Fleet-wide dollar savings also depend on component prices, useful life and the share of work that can move onto the new systems. The evidence supports assigning I a 0.10 probability from A’s former 0.35, with the exact probability a judgment. [Amazon FY25 Form 10-K, Note 1, Use of Estimates](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm) · [CoreWeave September 2026 Form 10-Q, Note 5, technology equipment and depreciation](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q3/CoreWeave-Inc-10-Q-Q3-2026.pdf#page=26) · [Microsoft, October 12 Maia deployment announcement, system comparisons and deployment](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/)

| I driver | Judgment used | Basis |
|---|---|---|
| Revenue | P5 $647.41 billion, P10 $907.79 billion. Growth is 7.4% in P10 and 4.1% in P20. | Same demand and pricing as A. The research market proxy rises from $2.126 trillion to $5.70 trillion. Modeled Agents and Infra penetration grows from about 13.3% to 14.3%. The proxy includes legacy software, self-hosted infrastructure and outsourced workflows. |
| Replacement and expansion | 4.3-year life for new compute versus A’s 5.1. Mature replacement is 89% of prior compute depreciation versus 65%. Mature new-capacity cost factor is 94% versus 70%. | The part of the fleet affected and Microsoft’s equipment prices are unpublished. The life reduction is similar in proportion to Amazon’s actual change for the affected equipment. The cost factors are middle-case judgments about the fleet assembled from several vendors and vintages. |
| Delivery and margin | Add 1.4 percentage points to the relevant AI delivery cost rate and 0.9 points to the agent delivery rate relative to A. P20 operating margin is 34.4%. | Faster depreciation drives the decline through P5. The initial build cohorts roll off and revenue spreads sales and administration over a larger base. The recurring replacement burden keeps late margins below A. |
| Financing and excess assets | 4.6% effective opening-debt interest, common `L`, and the same lab-equity realization as A. | The November bond pricing and existing financing leases inform the coupon judgment. The fleet evidence gives no separate basis for reducing the expected proceeds from the OpenAI interest. |
| Persistence | 20 periods, then `R = 12.1%` and reinvestment of 26.86% of terminal NOPAT. | M1, with M3 and M4, supports a positive return premium. The return is below A’s 13.5% because more ongoing capital buys the same demand and revenue. |

### Moats and returns on new capital

**M1** survives where permissions, workflows and training make migration expensive. The CMA evidence concerns existing buyers, and Google’s packaged Gemini offering limits the inference about an AI price premium. **M2** depends on license terms that regulators can change and on customers retaining legacy workloads. **M3** protects some Windows-dependent work and OEM distribution while the device cycle still moves units. **M4** retains its strongest economic case in recruiting, where a current professional graph improves matching. Privacy limits and the absence of cohort retention data constrain its advertising and price claims. **M5** receives time-limited credit because the amended agreement permits broader distribution and the first-shipment provision has exceptions. No case relies on a durable OpenAI exclusivity premium. [CMA, Microsoft business-software ecosystem case, evidence and chronology](https://www.gov.uk/cma-cases/microsofts-business-software-ecosystem) · [Google Workspace, Gemini Agent announcement, availability](https://workspace.google.com/blog/product-announcements/introducing-the-gemini-agent-and-minis-in-google-workspace) · [Irish Data Protection Commission, LinkedIn decision, scope and penalty](https://www.dataprotection.ie/en/news-media/press-releases/irish-data-protection-commission-fines-linkedin-ireland-eu310-million) · [OpenAI, amended Microsoft partnership, commercial terms](https://openai.com/index/next-phase-of-microsoft-partnership/)

The modeled returns above `r` range from 11.5% to 15.5%, all below Microsoft’s corrected historical corporate ROIC. Adobe’s approximately 62.2% derived FY26 book operating return reflects an asset-light business. AWS’s 38.7% September operating margin measures profit per sales dollar, and its disclosure does not supply the segment capital needed to calculate ROIC. The comparisons support room for a return above `r` on some retained software and distribution advantages. The exact case rates remain judgments. F keeps its 29.9% operating margin and uses `R = r` because the remaining durable advantages are too small to carry the consolidated outcome. [Adobe FY26 results, consolidated statements](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) · [Amazon Q3 2026 results, AWS segment table](https://ir.aboutamazon.com/news-release/news-release-details/2026/Amazon-com-Announces-Third-Quarter-Results/)

The prescribed terminal formula also smooths a financing transition. In A, for example, period-20 closing debt is about $300 billion, so debt growing at `g` would add about $9.8 billion. The prescribed terminal formula lends about $30 billion against year-21 net investment. A debt and interest path that takes longer to reach equilibrium could produce a different value.

## Outside views

| Outside view | Alignment with this run | Evidence test |
|---|---|---|
| **VertexUno, November 12.** Weighted $656.76, bull $1,000.15, and $593.46 weighted when it charges SBC. | September balance-sheet vintage and 7.446 billion shares. Ten years of operating cash flows, 1% terminal growth and a 5% discount rate. It values unlevered operating earnings and then bridges debt and cash. | Its headline assigns $337.74 per share to the standing business alone. Applying this run’s rate to that same $125.742 billion no-growth operating-profit base gives $175.90 before the asset and debt bridge. The different rate and cash treatment account for much of the disagreement. Its franchise upside is already represented in B. [VertexUno, Microsoft Company Research, pp. 12–13 and valuation appendix](https://www.vertexuno.com/research-pdf/msft-report.pdf#page=12) |
| **Eninvs Frontier, December 15.** $300 demand bear and $430 central. | FY27–36 plus terminal, 9.5% cost of equity, 3.0–4.0% terminal growth, and finance leases included in capex with SBC charged. The reported market capitalization and price imply about 7.43 billion shares. Its exact DCF denominator and working-capital and interest bridges are unpublished. | C covers demand disappointment and the later capital pullback. Oracle’s December 14 disclosure that it rerented Microsoft’s returned cluster at a 12% premium weighs against immediate glut. The September filing verifies $10 billion of OpenAI revenue, while it gives no current OpenAI share of the $677 billion commercial backlog. E addresses the collection risk. [Eninvs Frontier, Microsoft review, §§2–5](https://frontier.eninvs.com/region/us/article/msft-review-dec-2026?lang=en) · [Oracle, Q2 FY27 call, p. 5](https://s23.q4cdn.com/440135859/files/content_files/Oracle_Q2_FY2027_Transcript.pdf#page=5) · [Microsoft, September 2026 Form 10-Q, Note 1 and MD&A](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) |
| **GuruFocus, December 14.** $150.23 on free cash flow and $583.72 on earnings. | TTM starting point and 11% rate. The published earnings case grows EPS at 23.1% for ten years and 4% for ten more. It discloses starting EPS but gives neither the exact share denominator nor a reproducible growth, lease and cash bridge for the low estimate. | Microsoft’s FY26 cash flow and lease disclosures confirm the cash conversion pressure. They leave the subsequent recovery rate and maintenance cost open. C and I carry the operating risks underlying the low estimate. [GuruFocus, Microsoft DCF, earnings and free-cash-flow sections](https://www.gurufocus.com/news/9254557/is-msft-undervalued-dcf-says-worth-584) · [Microsoft FY26 Annual Report, cash-flow statement and Note 14](https://www.microsoft.com/investor/reports/ar26/) |
| **Pershing Square, November shareholder letter.** Data-center economics imply 15–25% pretax incremental returns. | The letter uses $40–50 billion of build cost and $15–20 billion of sales per gigawatt at a 50% incremental EBIT margin. The demand illustration runs through 2029 and provides no per-share DCF, share count or discount rate. | Its range converts to 11.85–19.75% after this run’s 21% terminal tax rate, bracketing B. Microsoft’s Maia benchmarks omit fully loaded dollar costs, and IREN’s $9.7 billion agreement requires Microsoft to prepay 20% of each tranche. Either higher returns or persistently high capital needs remain credible. [Pershing Square Holdings, Q3 2026 shareholder letter, pp. 14–16](https://www.pershingsquareinc.com/wp-content/uploads/2026/11/Q3-26-PS-Inc-Letter-to-Shareholders.pdf#page=15) · [IREN, September 2025 Form 10-Q, subsequent events, Microsoft GPU agreement](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000081/iren-20250930.htm) |

## Revised schedules

For A–G, each cell shows **net income / new borrowing / owner cash flow / closing debt / closing book equity**. The operating build is the one independently reproduced from the model inputs. Interest is opening financing debt times the case coupon. Operating liabilities reconcile to operating assets less financing debt and book equity. The annual rows show amounts to one decimal, with unrounded cash flows used for valuation.

| Period | A | B | C | D | E | F | G |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 144.5/31.3/25.9/169.4/529.6 | 141.4/32.5/18.4/170.6/534.1 | 142.5/29.7/30.1/167.8/523.5 | 140.7/31.3/22.3/169.4/529.5 | 142.3/31.2/24.3/169.3/529.1 | 139.8/31.3/21.4/169.4/529.5 | 139.0/28.0/32.8/166.1/517.2 |
| 2 | 133.9/19.5/60.0/188.9/603.6 | 135.2/29.5/23.4/200.1/645.9 | 108.9/14.0/55.9/181.8/552.4 | 122.2/18.3/52.8/187.7/598.9 | 106.0/14.7/50.3/184.0/565.8 | 114.8/17.7/47.8/187.1/596.6 | 122.9/17.0/58.5/183.2/581.6 |
| 3 | 129.4/9.7/92.8/198.6/640.2 | 134.0/22.4/49.2/222.5/730.7 | 99.1/−1.2/103.6/180.6/538.9 | 108.2/7.6/79.5/195.3/627.7 | 106.5/3.6/92.9/187.6/575.4 | 95.7/6.1/72.8/193.2/615.5 | 113.4/8.5/81.1/191.7/613.9 |
| 4 | 127.5/9.2/92.7/207.8/674.9 | 137.3/23.8/47.3/246.3/820.7 | 91.6/−6.8/117.3/173.8/513.2 | 101.8/3.1/90.1/198.4/639.3 | 107.4/0.8/104.2/188.4/578.5 | 85.0/−1.0/88.7/192.2/611.8 | 108.7/4.8/90.3/196.5/632.2 |
| 5 | 123.7/8.9/90.0/216.7/708.7 | 141.6/26.3/42.2/272.5/920.1 | 84.5/−5.7/106.3/168.1/491.5 | 93.1/2.0/85.3/200.4/647.1 | 104.4/3.9/89.6/192.3/593.2 | 72.0/−0.8/75.2/191.3/608.6 | 102.4/5.5/81.6/202.0/653.0 |
| 6 | 155.1/0.0/154.9/216.7/708.8 | 181.0/8.2/150.0/280.7/951.1 | 124.9/−6.3/148.6/161.8/467.8 | 125.3/−3.0/136.6/197.5/635.8 | 136.4/−2.1/144.2/190.2/585.5 | 100.1/−4.9/118.7/186.4/590.1 | 134.5/3.1/122.9/205.1/664.6 |
| 7 | 176.9/−1.5/182.4/215.3/703.3 | 211.9/5.6/190.8/286.3/972.2 | 143.9/−2.6/153.7/159.2/458.1 | 142.9/−0.7/145.7/196.7/633.0 | 159.1/−2.0/166.7/188.2/577.8 | 114.5/−2.0/122.0/184.4/582.5 | 153.8/2.2/145.5/207.3/672.9 |
| 8 | 199.9/−0.8/202.8/214.5/700.4 | 252.2/7.0/225.6/293.3/998.8 | 157.4/1.4/152.0/160.7/463.5 | 158.2/3.1/146.7/199.8/644.6 | 179.6/−2.4/188.7/185.8/568.8 | 125.5/2.1/117.7/186.5/590.3 | 173.5/3.1/161.8/210.3/684.6 |
| 9 | 225.9/−1.4/231.1/213.2/695.2 | 304.6/6.7/279.3/300.0/1024.2 | 168.5/5.4/147.9/166.1/484.1 | 169.8/6.2/146.5/205.9/667.9 | 201.5/−3.0/212.7/182.9/557.6 | 133.1/5.6/111.8/192.1/611.6 | 194.7/2.8/184.2/213.1/695.1 |
| 10 | 259.2/0.6/257.0/213.7/697.3 | 374.9/10.2/336.3/310.2/1062.7 | 177.9/10.5/138.3/176.6/523.7 | 179.8/11.1/137.9/217.0/709.8 | 229.6/−1.3/234.4/181.6/552.8 | 139.8/10.4/100.3/202.5/651.0 | 221.0/4.3/204.7/217.4/711.4 |
| 11 | 294.4/1.8/287.7/215.5/704.0 | 446.2/12.8/397.9/323.0/1111.0 | — | — | 258.3/−0.3/259.5/181.3/551.6 | — | 249.4/5.1/230.1/222.5/730.6 |
| 12 | 326.1/1.9/318.7/217.4/711.4 | 514.3/13.6/463.0/336.5/1162.4 | — | — | 285.3/−0.1/285.8/181.2/551.1 | — | 276.5/5.0/257.4/227.5/749.7 |
| 13 | 363.9/2.5/354.4/219.9/720.9 | 591.9/14.7/536.3/351.2/1218.0 | — | — | 318.4/0.4/316.9/181.5/552.5 | — | 310.0/5.5/289.2/233.0/770.5 |
| 14 | 402.8/2.9/391.8/222.8/731.8 | 671.9/15.0/615.2/366.2/1274.7 | — | — | 351.9/0.8/349.0/182.3/555.4 | — | 344.7/5.7/323.0/238.8/792.2 |
| 15 | 436.0/2.8/425.2/225.7/742.6 | 746.2/14.1/693.0/380.3/1328.0 | — | — | 379.5/0.8/376.5/183.1/558.4 | — | 374.3/5.5/353.4/244.3/813.1 |
| 16 | 470.3/2.6/460.6/228.2/752.3 | 822.0/12.2/775.9/392.4/1374.1 | — | — | 408.4/0.7/405.9/183.8/561.0 | — | 405.7/5.1/386.4/249.4/832.3 |
| 17 | 504.0/7.9/473.9/236.2/782.4 | 896.4/17.0/832.2/409.4/1438.3 | — | — | 436.8/6.0/414.1/189.8/583.7 | — | 436.9/9.2/402.1/258.5/867.1 |
| 18 | 532.3/14.0/479.3/250.2/835.5 | 961.8/23.9/871.5/433.3/1528.6 | — | — | 460.0/11.8/415.2/201.6/628.4 | — | 463.8/14.1/410.4/272.7/920.5 |
| 19 | 554.1/21.0/474.7/271.2/914.8 | 1013.7/33.5/886.8/466.8/1655.5 | — | — | 476.8/18.2/407.8/219.8/697.5 | — | 484.9/20.1/408.9/292.7/996.5 |
| 20 | 567.5/29.0/457.6/300.2/1024.7 | 1046.6/46.6/870.1/513.4/1832.0 | — | — | 486.3/25.5/389.9/245.3/793.9 | — | 498.4/27.3/395.2/320.0/1099.6 |

For I, the segment order is **Agents and Infra / Devices and Consumer**. SBC is included in expenses and remains charged in owner cash flow. Working-capital and other investment are signed uses of cash.

| Period | Sales A/D | COGS A/D | OpEx A/D | EBIT margin | Interest/tax/SBC/NI | Capex A/D/total D&A | WC/other/net investment | Borrowing/owner cash | Operating assets/liabilities/debt/equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 378.6/63.0 | 141.9/26.0 | 78.1/11.8 | 41.6% | 6.4/35.5/15.0/141.9 | 234.8/2.8/80.0 | −3.2/−7.6/146.9 | 30.7/25.7 | 926.7/230.6/168.8/527.3 |
| 2 | 417.8/66.5 | 186.7/27.6 | 91.0/12.5 | 34.4% | 7.8/32.3/16.4/126.5 | 204.1/2.9/122.2 | −4.0/3.8/84.5 | 17.7/59.6 | 1035.0/254.4/186.5/594.2 |
| 3 | 463.2/70.3 | 231.4/29.2 | 104.5/13.2 | 29.1% | 8.6/30.3/18.0/116.4 | 199.1/3.1/162.6 | −4.6/6.5/41.4 | 8.6/83.6 | 1097.7/275.7/195.1/626.9 |
| 4 | 516.2/74.1 | 282.8/30.8 | 120.0/13.9 | 24.2% | 9.0/28.1/19.9/105.8 | 249.2/3.3/208.7 | −5.3/9.8/48.2 | 10.1/67.7 | 1167.5/297.3/205.2/665.0 |
| 5 | 568.9/78.5 | 335.5/31.5 | 135.6/14.4 | 20.1% | 9.4/25.4/21.7/95.6 | 291.5/3.5/255.4 | −5.3/20.0/54.2 | 11.3/52.7 | 1231.5/307.0/216.5/707.9 |
| 6 | 609.3/81.5 | 327.4/31.8 | 138.1/14.7 | 25.9% | 10.0/35.5/23.1/133.5 | 245.3/3.6/233.5 | −3.4/4.6/16.6 | 3.5/120.4 | 1263.7/322.7/220.0/721.1 |
| 7 | 651.0/84.7 | 349.1/32.0 | 146.2/15.0 | 26.3% | 10.1/38.5/24.5/144.8 | 256.3/3.7/247.0 | −3.4/3.4/12.9 | 2.7/134.5 | 1293.0/339.0/222.7/731.3 |
| 8 | 699.7/88.0 | 373.3/32.7 | 155.6/15.4 | 26.8% | 10.2/42.1/26.2/158.5 | 281.5/3.9/261.7 | −4.0/3.0/22.7 | 4.7/140.5 | 1335.5/358.8/227.4/749.3 |
| 9 | 753.5/91.4 | 393.4/33.9 | 164.5/15.9 | 28.1% | 10.5/47.6/28.0/179.2 | 296.1/4.0/270.7 | −4.3/1.9/27.0 | 5.6/157.8 | 1384.7/381.0/233.1/770.6 |
| 10 | 812.8/95.0 | 412.3/35.1 | 173.7/16.4 | 29.8% | 10.7/54.5/30.0/205.0 | 309.0/4.2/276.8 | −4.6/10.5/42.3 | 8.8/171.5 | 1451.3/405.4/241.9/804.0 |
| 11 | 874.9/98.7 | 440.2/36.5 | 184.8/16.9 | 30.3% | 11.1/59.7/32.1/224.4 | 326.1/4.3/292.8 | −4.7/11.0/44.0 | 9.2/189.6 | 1520.6/430.7/251.1/838.8 |
| 12 | 939.4/102.7 | 469.9/37.9 | 196.1/17.5 | 30.8% | 11.5/64.9/34.2/244.2 | 342.9/4.5/309.5 | −6.9/11.5/42.5 | 8.9/210.6 | 1593.5/461.0/260.0/872.4 |
| 13 | 1005.6/106.9 | 492.7/39.4 | 206.2/18.1 | 32.0% | 12.0/72.3/36.4/271.8 | 351.2/4.7/317.6 | −7.1/11.9/43.1 | 9.0/237.7 | 1666.9/491.3/269.0/906.6 |
| 14 | 1072.9/111.2 | 515.8/41.0 | 216.1/18.7 | 33.1% | 12.4/79.8/38.6/300.3 | 358.4/4.9/325.8 | −7.2/12.3/42.6 | 8.9/266.6 | 1739.5/521.4/277.9/940.2 |
| 15 | 1140.7/115.8 | 545.2/42.7 | 227.1/19.3 | 33.6% | 12.8/86.0/40.9/323.4 | 370.8/5.1/341.3 | −7.3/12.5/39.8 | 8.3/291.9 | 1810.0/552.1/286.2/971.7 |
| 16 | 1208.0/120.7 | 571.8/44.4 | 237.4/20.0 | 34.2% | 13.2/92.8/43.1/349.1 | 379.2/5.3/353.8 | −7.3/12.7/36.1 | 7.5/320.5 | 1876.8/582.8/293.7/1000.3 |
| 17 | 1274.2/125.7 | 597.1/46.3 | 247.0/20.7 | 34.9% | 13.5/99.8/45.2/375.4 | 402.9/5.8/365.2 | −7.1/12.7/49.1 | 10.3/336.6 | 1956.7/613.6/304.0/1039.2 |
| 18 | 1338.3/131.0 | 625.5/48.3 | 256.9/21.5 | 35.2% | 14.0/105.7/47.3/397.6 | 435.4/6.4/381.0 | −6.9/12.7/66.6 | 13.9/344.9 | 2054.4/644.6/317.9/1091.8 |
| 19 | 1399.6/136.6 | 657.7/50.5 | 267.0/22.3 | 35.1% | 14.6/110.1/49.3/414.1 | 478.6/7.2/402.6 | −6.7/12.5/89.0 | 18.6/343.6 | 2174.7/675.9/336.5/1162.3 |
| 20 | 1457.1/142.5 | 695.7/52.8 | 277.6/23.1 | 34.4% | 15.5/112.3/51.2/422.5 | 535.0/8.2/432.3 | −6.3/12.3/116.8 | 24.4/330.2 | 2322.9/707.4/360.9/1254.7 |

The terminal bridge takes `g/R` times terminal NOPAT as net investment and lends `L` times that investment. Terminal owner cash flow is net income less net investment plus borrowing. It is capitalized at `r − g = 6.35%`, discounted back through the explicit period and added to forecast cash flow PV and excess assets.

| ID | Last period | R | g/R | Terminal NOPAT | Terminal NI | Terminal investment | Terminal borrowing | Terminal owner cash | Forecast PV | Terminal PV | Excess assets |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 20 | 13.5% | 24.07% | 595.88 | 585.21 | 143.45 | 29.97 | 471.73 | 1,741.30 | 1,187.69 | 196.54 |
| B | 20 | 15.5% | 20.97% | 1,098.49 | 1,079.43 | 230.33 | 48.12 | 897.22 | 2,309.13 | 2,258.99 | 196.54 |
| C | 10 | 12.0% | 27.08% | 190.69 | 183.44 | 51.65 | 10.79 | 142.58 | 660.92 | 897.82 | 150.78 |
| D | 10 | 11.5% | 28.26% | 193.54 | 185.48 | 54.69 | 11.43 | 142.21 | 586.37 | 895.47 | 186.37 |
| E | 20 | 13.2% | 24.62% | 511.08 | 501.39 | 125.83 | 26.29 | 401.84 | 1,584.34 | 1,011.75 | 77.05 |
| F | 10 | 9.6% | 33.85% | 151.98 | 144.14 | 51.45 | 10.75 | 103.44 | 501.95 | 651.35 | 176.20 |
| G | 20 | 12.7% | 25.59% | 526.25 | 513.87 | 134.67 | 28.14 | 407.33 | 1,466.04 | 1,025.57 | 182.56 |
| I | 20 | 12.1% | 26.86% | 448.90 | 435.79 | 120.57 | 25.19 | 340.41 | 1,245.48 | 857.06 | 196.54 |

For H, indicative year-four realizations of $237 billion less $282 billion of priority and administration claims leave a $45 billion shortfall. Discounted to the valuation date, the unfloored common value is **−$4.19 per share**. The equity recovery floor gives $0.00.

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome or finding |
|---|---|---|---|
| Demand held, but each fleet refresh stayed costly. | Cheaper compute reduces aggregate replacement cash needs. | Actual shortening of some AWS asset lives and promising Microsoft system efficiency with incomplete fleet-cost disclosure. [Amazon FY25 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm) · [Microsoft Maia 300, benchmark and deployment](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/) | F3, added I |
| Strong usage growth coexisted with weak infrastructure pricing. | Utilization protects yield. | Oracle’s 98% reported GPU utilization and successful re-rental limit the case for a glut already under way. [Oracle December 14 call, p. 5](https://s23.q4cdn.com/440135859/files/content_files/Oracle_Q2_FY2027_Transcript.pdf#page=5) | C |
| A major lab stopped financing purchases while Microsoft’s leases still ran. | Committed orders convert to cash and displaced tenants can be replaced quickly. | Related-party sales and receivables, alongside multiyear lease obligations. [Microsoft September 10-Q, Notes 1 and 12](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) | E. H requires a Microsoft-level financing break. |
| Neutral agents took the interface, or regulators opened legacy licenses. | Workflow and license frictions protect renewal and attachment. | Rivals now offer agent interfaces, and the CMA is examining the business-software ecosystem. [Google Workspace, Gemini Agent](https://workspace.google.com/blog/product-announcements/introducing-the-gemini-agent-and-minis-in-google-workspace) · [CMA case chronology](https://www.gov.uk/cma-cases/microsofts-business-software-ecosystem) | F for customer substitution and D for regulatory action |
| Power connections failed after equipment and leased facilities were committed. | Delivery delays can be absorbed without a large idle period. | Continued regional load-planning and connection work. [PJM, December 18 Load Analysis Subcommittee agenda, item 5](https://www.pjm.com/-/media/DotCom/committees-groups/subcommittees/las/2026/20261218/20261218-agenda.pdf) | G |
| Sovereignty requirements fragmented the fleet or favored Microsoft’s bundled offer. | Shared infrastructure economics carry into sovereign deployments. | Buyers raised control and resilience requirements. Public evidence gives no regional bookings or incremental cash margin. [Microsoft Azure, December 16 customer sovereignty discussions](https://techcommunity.microsoft.com/blog/azureinfrastructureblog/what-customers-asked-of-sovereignty-in-2026/4582776) | A/B for migration upside. F5 for a separate fragmentation case. |
| Paid agents opened labor budgets and materially expanded prices and usage. | Copilot remains primarily a measured extension of existing seats. | Microsoft reported more than 30 million paid seats and described a shift toward consumption billing. [Microsoft annual meeting, CEO product remarks](https://www.microsoft.com/en-us/investor/events/fy-2027/2026-annual-shareholder-meeting) | B |
| Cheaper inference and customer-funded hardware drove further upside. | Microsoft funds most incremental owned capacity. | Maia improves task efficiency and some vendor deals shift ownership, though the IREN contract leaves Microsoft funding part of the build. [Microsoft Maia 300 announcement](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/) · [IREN 10-Q, subsequent events](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000081/iren-20250930.htm) | A/B for evidenced savings and flexibility. F5 for a separate upside regime. |
| The OpenAI stake fetched more than modeled, or a tax or reliability event consumed more cash. | Asset haircuts and contingent outlays are adequate. | The filing leaves realization and adjudication open. The December storage incident confirms disruption and subsequent remediation, with no disclosed recurring cash loss. [Microsoft September 10-Q, Notes 1, 10 and 13](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [Azure status history, preliminary review YG6T-SK8](https://azure.status.microsoft/en-us/status/history/) | F4 and F5 |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Dividend payable was included in operating liabilities and historical ROIC denominators. [Microsoft September 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) | Confirmed | −$0.24 |
| F2 | Calculation error | Bond cash proceeds omitted issuer expenses. [Microsoft 424B2, cover and Underwriting](https://microsoft.gcs-web.com/static-files/bc43092e-acb1-49d2-8dc5-14ed656f24d0) | Confirmed | −$0.01 |
| F3 | Assumption | Short economic lives and expensive replacements can depress cash returns under healthy demand. [Amazon FY25 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm) · [Microsoft Maia update](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/) | Confirmed | −$11.10 |
| F4 | Assumption | Lab collection exposure is real and E captures it. Deal disclosures leave an independent stake revaluation unverified. [Microsoft September 10-Q, Note 1](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [OpenAI partnership terms](https://openai.com/index/next-phase-of-microsoft-partnership/) | Rejected | |
| F5 | Assumption | Sovereignty, third-party funding, reliability and tax evidence leave the case for separate enduring paths unresolved. [Microsoft sovereignty discussions](https://techcommunity.microsoft.com/blog/azureinfrastructureblog/what-customers-asked-of-sovereignty-in-2026/4582776) · [IREN 10-Q](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000081/iren-20250930.htm) · [Azure incident review](https://azure.status.microsoft/en-us/status/history/) | Rejected | |
| F6 | Assumption | Moat evidence supports specific switching and network advantages with more limited evidence on pricing and incremental returns. [CMA case](https://www.gov.uk/cma-cases/microsofts-business-software-ecosystem) · [OpenAI contract update](https://openai.com/index/next-phase-of-microsoft-partnership/) | Partly confirmed | |
| F7 | Calculation error | Independent replication, quarterly bridge and revenue sizing checks passed. [Microsoft FY27 Q1 call, outlook](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) | Rejected | |
| F8 | Assumption | The prescribed Gordon convention smooths the transition between opening debt and terminal borrowing. | Partly confirmed | |
| F9 | Outside discrepancy | Issuer releases and SEC records through December 20 supplied no verified post-valuation event that changed an outcome. [Microsoft investor filings](https://www.microsoft.com/en-us/Investor/sec-filings.aspx) · [SEC issuer filings](https://www.sec.gov/edgar/browse/?CIK=789019&owner=exclude) | Rejected | |
| F10 | Outside discrepancy | VertexUno provides a transparent upside model. Its 5% rate and upkeep and SBC assumptions drive a large valuation difference. [VertexUno, valuation chapter](https://www.vertexuno.com/research-pdf/msft-report.pdf#page=12) | Rejected | |
| F11 | Outside discrepancy | Frontier is informative on depreciation and capex, with weaker lab-backlog sourcing. Its demand and credit concerns fit C and E. [Frontier, §§2–5](https://frontier.eninvs.com/region/us/article/msft-review-dec-2026?lang=en) | Partly confirmed | |
| F12 | Outside discrepancy | GuruFocus’s automated FCF estimate discloses too little about the cash-flow path to establish an additional downside mechanism. [GuruFocus, FCF DCF section](https://www.gurufocus.com/news/9254557/is-msft-undervalued-dcf-says-worth-584) | Rejected | |
| F13 | Outside discrepancy | Pershing offers explicit unit economics. Its returns remain an estimate, with no public company cash bridge to substantiate higher weights. [Pershing Square letter, pp. 14–16](https://www.pershingsquareinc.com/wp-content/uploads/2026/11/Q3-26-PS-Inc-Letter-to-Shareholders.pdf#page=15) | Partly confirmed | |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A | $419.99 | $419.75 |
| B | $640.30 | $639.88 |
| C | $229.75 | $229.58 |
| D | $224.24 | $224.04 |
| E | $359.18 | $358.99 |
| F | $178.73 | $178.55 |
| G | $359.36 | $359.13 |
| I | — | $308.76 |
| H | $0.00 | $0.00 |

The PowerShell checks reconciled each outcome’s value to its forecast and terminal cash flows and verified all 130 annual balance sheets. The probabilities in both the table and JSON total exactly 1.00. Multiplying the displayed per-share values by the printed probabilities gives $376.2148, which rounds to $376.21.

## Consensus

Periods 1 and 2 end December 19, 2027 and 2028. The diagnostic uses MarketScreener’s quarterly sales and net-income estimates at the same December day weights as the model. For December 2028, the quarter is estimated from FY29 annual consensus less its published September quarter, allocating the remaining three quarters by the December quarter’s share of the same FY28 remainder. That implies December 2028 quarterly revenue of $143.363 billion and net income of $54.170 billion. EPS is rebased by dividing net income by the run’s diluted count. The feed does not document uniform treatment of nonoperating gains across contributors. H has a recovery waterfall and contributes zero to the weighted earnings diagnostic. [MarketScreener, Microsoft Projected Income Statement, Annual and Quarterly, net sales and net income rows](https://www.marketscreener.com/quote/stock/MICROSOFT-CORPORATION-4835/finances/)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 431.65 | 161.76 | $21.72 |
| 1 | Probability-weighted model | 437.11 | 140.73 | $18.90 |
| 1 | Most likely outcome, A | 441.59 | 144.47 | $19.40 |
| 2 | Rebased consensus | 523.47 | 199.34 | $26.77 |
| 2 | Probability-weighted model | 472.23 | 123.32 | $16.56 |
| 2 | Most likely outcome, A | 484.29 | 133.92 | $17.98 |

In period 1, the model’s higher sales coexist with lower earnings because delivery and depreciation rise as newly installed capacity enters service. In period 2, even A has rolled $113.13 billion of D&A into costs and carries a 36.3% operating margin. Weaker utilization, lab demand and software prices in other cases widen the weighted revenue gap. The consensus comparison measures the disagreement and did not set any scenario input or probability.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $513.71 | $352.38 | $403.55 | $425.24 |
| B | $808.75 | $520.65 | $611.36 | $644.32 |
| C | $270.71 | $199.62 | $218.47 | $157.98 |
| D | $264.68 | $194.50 | $210.31 | $180.15 |
| E | $440.10 | $300.65 | $346.43 | $364.88 |
| F | $203.35 | $159.21 | $166.13 | $143.76 |
| G | $439.48 | $301.65 | $343.83 | $363.71 |
| I | $375.98 | $260.65 | $292.61 | $173.72 |

I reaches its highest operating margin in period 1, when capex is about 54% of sales. Holding that period’s capex, depreciation and working-capital ratios keeps the initial build economics in place and explains the low value in the last sensitivity.

## Change log

F2 also lowers A, B, D and F by about $0.0047 each before rounding. Their displayed values do not cross a cent boundary. Signed finding effects come from successive weighted totals calculated on the printed scenario values.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.35 → 0.35 | $419.99 → $419.75 |
| F1 | B | 0.20 → 0.20 | $640.30 → $639.88 |
| F1 | C | 0.15 → 0.15 | $229.75 → $229.59 |
| F1 | D | 0.10 → 0.10 | $224.24 → $224.04 |
| F1 | E | 0.07 → 0.07 | $359.18 → $359.00 |
| F1 | F | 0.07 → 0.07 | $178.73 → $178.55 |
| F1 | G | 0.05 → 0.05 | $359.36 → $359.14 |
| F2 | C | 0.15 → 0.15 | $229.59 → $229.58 |
| F2 | E | 0.07 → 0.07 | $359.00 → $358.99 |
| F2 | G | 0.05 → 0.05 | $359.14 → $359.13 |
| F3 | A | 0.35 → 0.25 | $419.75 → $419.75 |
| F3 | I | 0.00 → 0.10 | — → $308.76 |

**Weighted fair value: $376.21 per diluted MSFT share.**

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Enterprise Cloud Migration | 0.25 | $419.75 |
| B | Paid Agent Workflows | 0.20 | $639.88 |
| C | AI Capacity Glut | 0.15 | $229.58 |
| D | Forced Licensing Parity | 0.10 | $224.04 |
| E | Lab Credit Break | 0.07 | $358.99 |
| F | Agent Platform Bypass | 0.07 | $178.55 |
| G | Power Connection Delays | 0.05 | $359.13 |
| I | Accelerator Replacement Burden | 0.10 | $308.76 |
| H | Corporate Debt Restructuring | 0.01 | $0.00 |

```json
[
  {"name": "Enterprise Cloud Migration", "probability": 0.25, "fair_value": 419.75},
  {"name": "Paid Agent Workflows", "probability": 0.20, "fair_value": 639.88},
  {"name": "AI Capacity Glut", "probability": 0.15, "fair_value": 229.58},
  {"name": "Forced Licensing Parity", "probability": 0.10, "fair_value": 224.04},
  {"name": "Lab Credit Break", "probability": 0.07, "fair_value": 358.99},
  {"name": "Agent Platform Bypass", "probability": 0.07, "fair_value": 178.55},
  {"name": "Power Connection Delays", "probability": 0.05, "fair_value": 359.13},
  {"name": "Accelerator Replacement Burden", "probability": 0.10, "fair_value": 308.76},
  {"name": "Corporate Debt Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```