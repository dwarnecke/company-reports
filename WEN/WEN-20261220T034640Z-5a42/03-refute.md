# Wendy’s valuation refutation

**Valuation date December 19, 2026. Evidence checked through December 20, 2026, U.S. Central time.** Amounts are in USD millions except per-share figures. The audit retains 192.242899 million diluted WEN shares, a 9.60% equity discount rate and 2.75% terminal growth. The largest correction was to terminal interest. The original model grew interest at the operating growth rate even when its own borrowing schedule implied a different debt balance.

## Challenge and corrections

Before searching, I wrote downside stories about lost dining occasions, cascading franchisee failures, restricted cash and a blocked takeover. The upside stories were sustained traffic recovery, funded international expansion and independent monetization of the property estate. I rebuilt the sales, operating costs, reinvestment, debt and cash flows from the unit, price, cost and funding inputs before comparing the results with the saved schedules. The rebuild reproduced all six published values to the cent under the original calculations.

The primary-source review found no material issuer filing dated after December 19 that could be verified by the cutoff. The most consequential older item uncovered was the December 18 Meritage auction notice. The docket index establishes that a notice of successful and backup bidders was filed. The underlying notice and sale order were unavailable in the accessible primary record, so the selected purchaser, consideration, cure payments and closing stayed unverified. The announced Holiday Box and December 17 value offer establish actions management took. Their profitability and effect on repeat visits remain unverified. All links below were retrieved December 20, 2026. [Wendy’s news releases, December 17 entry](https://www.irwendys.com/news/default.aspx), [Wendy’s SEC filings index](https://www.irwendys.com/financials/sec-filings/default.aspx), [W.D. Michigan bankruptcy court, Meritage case calendar](https://www.miwb.uscourts.gov/content/meritage-hospitality-group-inc-26-2947), [InForuptcy, case 26-02947, docket entry 785](https://www.inforuptcy.com/browse-filings/michigan-western-bankruptcy-court/1:26-bk-02947/bankruptcy-case-meritage-hospitality-group-inc).

- **F1 · Cash taxes.** PowerShell selected its integer overload when the original model floored cash taxes with `Max(0, …)`. This rounded taxes to whole millions before credits and affected the credit calculation as well. The rebuild uses floating-point floors, retains the 27.5% normalized tax assumption and limits credits to cash tax otherwise payable. The original period-by-period outputs reproduced when I restored the integer calls. [Wendy’s FY25 Form 10-K, Note 14, income taxes](https://www.sec.gov/Archives/edgar/data/30697/000003069726000009/wen-20251228.htm).
- **F2 · Opening debt and cash.** The quarterly principal payment was scheduled for December 15, before valuation. I applied the full $7.4375 million scheduled amount instead of the elapsed-quarter fraction. That lowers both opening gross debt and excess cash by $1.138 million, to $2,759.406 million and $267.701 million. The cash bridge still estimates operating receipts and disbursements between the last balance sheet and valuation. The trustee’s December balances were unavailable. [Wendy’s Funding base indenture, §5.12 and Annex A, Quarterly Payment Date](https://www.sec.gov/Archives/edgar/data/30697/000119312525321131/d561958dex41.htm), [Wendy’s Q3 2026 Form 10-Q, Note 7 and MD&A Liquidity](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm).
- **F3 · Terminal interest.** I kept the operating perpetuity and the same discount rate. With P10 debt `D₁₀`, first terminal net borrowing `B`, and subsequent net borrowing growing at `g`, opening debt in terminal year `t` is `(B/g) × (1+g)^(t−1) + D₁₀ − B/g`. At the modeled coupon `k`, `k × (D₁₀ − B/g)` plus the fixed commitment fee is the level component of interest. The adjustment at P10 is that level amount after tax times `[1/(r−g) − 1/r]`. It is negative when the original model understated future interest and positive when it overstated it. A 500-year debt and cash roll agreed with the closed form in each base case and sensitivity. The assumed long-run coupons remain judgments.
- **F4 · C’s terminal borrowing.** The franchise-fracture outcome explicitly assumes replacement-only lending for ten years, yet the original terminal year introduces $51.08 million of net new debt. P10 rent-adjusted EBIT plus D&A is about $388.5 million against cash financing interest and scheduled principal of about $217.8 million, or 1.78× before capex and taxes. This is a screening ratio. The indenture’s 2.00× pro forma test for additional notes uses pledged cash flow and defined debt service, with separate leverage tests and provisions for permitted refinancings. Actual trustee headroom is unavailable. I carried replacement-only debt into C’s terminal period. [Wendy’s Funding base indenture, §2.2(b)(vi), §9.1 and Annex A](https://www.sec.gov/Archives/edgar/data/30697/000119312525321131/d561958dex41.htm).

**C’s revised path and resolution.** Additional operator failures impair rent and royalties. Wendy’s transfers viable sites, relinquishes weaker ones, cuts discretionary spending and survives on retained cash and replacement financing. The annual cash cushion reaches $81.87 million above the modeled reserve. The indenture directs certain disposal proceeds into eligible reinvestment or the secured waterfall, with exceptions that depend on the assets sold. Holding back half the modeled $168 million of proceeds without any offset would exhaust that cushion. The collateral mix is unavailable, so I keep the proceeds conditional. **Resolved by** additional material operator defaults or failed transfers and continued parent refinancing without common-equity impairment through the 2028–29 repayments. A failed refinancing or creditor-imposed balance-sheet restructuring belongs in F. [Wendy’s Funding base indenture, §§5.10(e) and 8.6](https://www.sec.gov/Archives/edgar/data/30697/000119312525321131/d561958dex41.htm), [Meritage FY25 audited financial statements, Notes 2, 6 and 9](https://meritagehospitality.com/documents/67/Fiscal_2025_OTCQX_Annual_Report_12.28.2025.pdf).

### Forecast and outcome checks

The Q4 stub rebuild gives $559.41 million revenue and $46.31 million cash-rent EBIT. Reported Q3 revenue and EBIT were $546.993 million and $55.807 million. Prior Q4 was approximately $543.0 million and $64.0 million. The added fiscal week makes the forecast Q4 revenue higher year over year even as weekly sales fall about 4%. At A’s P1 revenue of $2,238.22 million, company-store conversions and gross advertising collections cushion weak U.S. retail sales. P1 EBIT of $193.13 million reflects cash rent, franchise support and launch spending. The company withdrew its FY26 outlook in August. Its November release reported early tests and an opportunity of up to $200 million in **system restaurant-level** breakfast EBITDA. I kept that benefit in store economics, where it can help preserve royalties and rent. [Wendy’s Q3 Form 10-Q, statements, Notes 4–5 and 19](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm), [Wendy’s FY25 Q4 results, Financial Highlights](https://www.sec.gov/Archives/edgar/data/30697/000119312526049816/d81721dex991.htm), [Wendy’s Q2 2026 results, outlook](https://www.sec.gov/Archives/edgar/data/30697/000119312526339132/d130352dex991.htm), [Wendy’s Q3 results, CEO and CFO discussion](https://www.irwendys.com/news/news-details/2026/THE-WENDY-S-COMPANY-REPORTS-THIRD-QUARTER-2026-RESULTS/default.aspx).

The P5/P10 gaps from the research sizes are A **−9.47%/+0.10%**, B **−7.09%/+1.74%**, C **−18.30%/−2.95%** and D **−10.90%/−1.93%**. The common P5 downturn accounts for much of the first gap. C also loses stores and rental collections. Every standalone case includes the 10.8% U.S. retail sales downturn. No size change met the 25% test.

The six probabilities still distinguish different causes. A recovers through pruning and transfers. B requires sustained, profitable gains in visits. C loses operator cash flow and sites while the parent survives. D requires several funded international cohorts. E requires a negotiated close. F requires impairment of the parent’s financing. I found insufficient evidence for a separate category-substitution outcome or a stand-alone property recapitalization. The distinction between C and F depends on financing and recovery rather than the depth of an otherwise identical sales decline.

The operator contracts and specific parcels still provide conditional advantages. The 20-year typical U.S. franchise term and controlled sites protect performing locations, while Meritage’s defaults show how the same contracts can cease producing collectible cash. Wendy’s reported 442 owned sites leased to franchisees and 1,085 subleases at Q3. A site can be valuable without the next site earning a premium. Historical after-tax operating returns were approximately 8.85% in FY24, 7.93% in FY25 and 6.25% TTM on Research’s book-capital basis. I kept both moat classifications outcome-dependent and `R = r` in every standalone case. [Wendy’s FY25 Form 10-K, Business and Note 5](https://www.sec.gov/Archives/edgar/data/30697/000003069726000009/wen-20251228.htm), [Wendy’s Q3 Form 10-Q, Notes 5 and 16 and Part II Item 1A](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm), [Meritage FY25 audited financial statements, Notes 2 and 9](https://meritagehospitality.com/documents/67/Fiscal_2025_OTCQX_Annual_Report_12.28.2025.pdf).

### Outside views

- **Undervaluable’s $84.61 DCF** was the largest reproducible upside discrepancy. Its December 16 snapshot uses unlevered cash flow through 2030, a 4.66% WACC, 3.00% growth and 194.0 million diluted shares. Its $16.42 billion equity numerator would be $85.41 on this run’s denominator. The denominator explains little. The site projects 2030 unlevered cash flow of $377.78 million with $192.24 million of D&A and $86.41 million of capex, while revenue shrinks in the explicit forecast. Wendy’s spent $101.93 million on FY25 cash capex, with further development and cloud spending. The outside model provides insufficient operating support for its cash conversion or the transition to perpetual growth. A WACC on unlevered cash and an equity rate on owner cash measure different cash-flow claims. The 4.66% figure was therefore compared on its own basis. [Undervaluable, DCF assumptions, bridge and projections](https://undervaluable.com/stock/wen/forecast), [Wendy’s FY25 Form 10-K, cash-flow statement and Capital Expenditures](https://www.sec.gov/Archives/edgar/data/30697/000003069726000009/wen-20251228.htm).
- **Northcoast’s December 17 $13 target** and **Morgan Stanley’s August 10 $5.50 target** bracket the corrected valuation from opposite operating views. The public summaries give price targets and operating rationale. Their share counts, complete cash-flow bases and discount rates are unavailable. On a one-year price-only convention, discounting at 9.60% gives $11.86 and $5.02, respectively, before distributions. Northcoast’s seasonal-traffic explanation fits B, but the issuer confirms the offer rather than sustained incremental visits or profit. Morgan Stanley’s weak-comp argument is borne out in Q3, although Wendy’s published U.S. comps improved from −7.0% in Q2 to −5.7% in Q3. McDonald’s −0.2% U.S. comp in Q3 also argues against applying all of Wendy’s decline to the category. [Oninvest, December 18, upgrade rationale](https://en.oninvest.com/article/analyst-flags-35-upside-in-upgrade-on-wendy-s-as-turnaround-gains-traction), [MT Newswires, August 10 Morgan Stanley note summary](https://finance.yahoo.com/markets/stocks/articles/wendy-apos-us-comps-remain-153457229.html), [Wendy’s Holiday Box release](https://www.irwendys.com/news/news-details/2026/Wendys-Invites-Fans-to-Unfreeze-the-Season-With-Its-New-Holiday-Box/default.aspx), [McDonald’s Q3 2026 results, U.S. comps](https://corporate.mcdonalds.com/corpmcd/our-stories/article/Q3-2026-results.html).
- **IWA Research’s takeover and China thesis** cited a $9–$12 transaction range and the announced China agreement, with no public cash schedule, discount rate or share count. Trian subsequently offered $7.35 cash using 194.0 million fully diluted shares for its transaction estimate. It proposed sponsor equity and continued securitization funding, with equity commitments to come at signing. The committee rejected the offer. The rights plan can be terminated early and is scheduled to expire November 3, 2027. Wendy’s also disclosed a China termination window through December 12. Its outcome remains unverified. These facts leave E and D conditional. A search for a public short report with a replicable Wendy’s valuation yielded no usable additional case. [IWA Research, Seeking Alpha, introduction and Quick Insights](https://seekingalpha.com/article/4904503-wendys-renewed-takeover-hopes-yet-shares-still-trade-at-a-deep-discount), [Trian October 28 Schedule 13D/A Exhibit 46, footnote 1 and Financing](https://www.sec.gov/Archives/edgar/data/1345471/000093041326003164/c117910_ex46.htm), [Wendy’s November 5 Form 8-K Exhibit 99.1, rejection and rights plan](https://www.sec.gov/Archives/edgar/data/30697/000119312526448576/d305992dex991.htm), [Wendy’s Q3 Form 10-Q, Executive Overview](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm).

### Corrected schedules

Interest includes refinancing fees where applicable. Net investment includes capex, D&A, working capital and other investment. Net borrowing includes scheduled amortization and refinancing paydowns. The rebuild checked the operating balance and debt roll at full precision every year. E independently recomputed to $7.621327. F’s unfloored residual was −$590 million in P3, or −$2.331149 per share at valuation.

| ID | P | Revenue | EBIT | Interest and fees | Tax | Net income | Net investment | Net borrowing | Owner cash | PV | Ending debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 2238.22 | 193.13 | 106.38 | 22.36 | 64.40 | 55.45 | −29.75 | −20.80 | −18.98 | 2729.66 |
| A | 2 | 2268.33 | 256.34 | 110.84 | 38.51 | 106.99 | −23.13 | −74.75 | 55.37 | 46.10 | 2654.91 |
| A | 3 | 2332.65 | 302.79 | 125.24 | 47.83 | 129.73 | −8.64 | −93.72 | 44.64 | 33.91 | 2561.18 |
| A | 4 | 2420.86 | 339.13 | 137.78 | 54.37 | 146.97 | 13.21 | −13.72 | 120.04 | 83.19 | 2547.46 |
| A | 5 | 2172.73 | 191.69 | 145.32 | 12.00 | 34.37 | 5.91 | −66.72 | −38.26 | −24.19 | 2480.74 |
| A | 6 | 2393.80 | 306.62 | 167.46 | 37.77 | 101.38 | 23.17 | −55.59 | 22.63 | 13.05 | 2425.15 |
| A | 7 | 2586.47 | 395.30 | 166.71 | 62.86 | 165.73 | 44.56 | 10.64 | 131.80 | 69.38 | 2435.79 |
| A | 8 | 2732.61 | 434.59 | 167.43 | 73.47 | 193.69 | 59.65 | 30.64 | 164.67 | 79.09 | 2466.42 |
| A | 9 | 2847.96 | 460.90 | 169.52 | 80.13 | 211.26 | 75.54 | 40.64 | 176.36 | 77.29 | 2507.06 |
| A | 10 | 2952.94 | 460.29 | 172.28 | 79.20 | 208.81 | 90.55 | 50.64 | 168.89 | 67.53 | 2557.69 |
| B | 1 | 2293.65 | 199.55 | 106.38 | 24.12 | 69.05 | 84.66 | −29.75 | −45.36 | −41.39 | 2729.66 |
| B | 2 | 2398.07 | 279.58 | 111.14 | 44.82 | 123.62 | 8.76 | −46.75 | 68.11 | 56.70 | 2682.91 |
| B | 3 | 2562.70 | 351.07 | 125.26 | 60.85 | 164.96 | 31.75 | −28.92 | 104.29 | 79.21 | 2653.98 |
| B | 4 | 2726.65 | 413.02 | 136.53 | 74.79 | 201.71 | 61.46 | 31.73 | 171.97 | 119.18 | 2685.71 |
| B | 5 | 2462.15 | 261.03 | 147.17 | 30.31 | 83.55 | 32.60 | −22.27 | 28.68 | 18.14 | 2663.44 |
| B | 6 | 2774.04 | 418.37 | 168.89 | 67.61 | 181.87 | 65.64 | −1.34 | 114.90 | 66.29 | 2662.10 |
| B | 7 | 3065.80 | 524.96 | 166.85 | 98.48 | 259.63 | 94.11 | 49.69 | 215.21 | 113.29 | 2711.79 |
| B | 8 | 3288.84 | 585.34 | 169.93 | 114.24 | 301.17 | 109.30 | 64.69 | 256.56 | 123.23 | 2776.47 |
| B | 9 | 3477.69 | 631.60 | 173.94 | 125.86 | 331.80 | 123.65 | 74.69 | 282.84 | 123.95 | 2851.16 |
| B | 10 | 3611.69 | 633.24 | 178.57 | 125.03 | 329.64 | 131.94 | 79.69 | 277.38 | 110.91 | 2930.84 |
| C | 1 | 2068.19 | 108.58 | 106.38 | 0.31 | 1.90 | 12.86 | −29.75 | −40.71 | −37.14 | 2729.66 |
| C | 2 | 1916.95 | 96.01 | 110.54 | 0.00 | −14.53 | −88.94 | −94.75 | −20.33 | −16.93 | 2634.91 |
| C | 3 | 1841.35 | 113.05 | 128.93 | 0.00 | −15.88 | −108.44 | −108.52 | −15.96 | −12.13 | 2526.38 |
| C | 4 | 1792.68 | 146.73 | 152.42 | 0.00 | −5.69 | −109.62 | −26.37 | 77.55 | 53.75 | 2500.01 |
| C | 5 | 1593.14 | 34.22 | 159.07 | 0.00 | −124.85 | −85.51 | −61.37 | −100.71 | −63.68 | 2438.64 |
| C | 6 | 1690.95 | 122.00 | 189.69 | 0.00 | −67.69 | −56.49 | −55.34 | −66.54 | −38.39 | 2383.30 |
| C | 7 | 1797.57 | 192.87 | 199.61 | 0.00 | −6.74 | −28.34 | −24.26 | −2.66 | −1.40 | 2359.04 |
| C | 8 | 1886.45 | 229.44 | 197.60 | 8.36 | 23.49 | −3.69 | −24.26 | 2.91 | 1.40 | 2334.77 |
| C | 9 | 1967.21 | 251.50 | 195.59 | 14.98 | 40.94 | 17.17 | −24.26 | −0.49 | −0.22 | 2310.51 |
| C | 10 | 2038.07 | 250.22 | 193.57 | 15.18 | 41.47 | 36.09 | −24.26 | −18.89 | −7.55 | 2286.24 |
| D | 1 | 2241.57 | 191.65 | 106.38 | 21.95 | 63.33 | 60.01 | −29.75 | −26.43 | −24.11 | 2729.66 |
| D | 2 | 2283.43 | 255.50 | 110.91 | 38.26 | 106.33 | −13.73 | −69.75 | 50.31 | 41.88 | 2659.91 |
| D | 3 | 2359.83 | 301.15 | 125.27 | 47.11 | 128.76 | 4.81 | −83.77 | 40.18 | 30.52 | 2576.13 |
| D | 4 | 2462.39 | 338.95 | 137.62 | 54.12 | 147.21 | 29.06 | 1.18 | 119.33 | 82.70 | 2577.31 |
| D | 5 | 2227.42 | 192.96 | 146.22 | 11.85 | 34.89 | 20.43 | −56.82 | −42.37 | −26.79 | 2520.49 |
| D | 6 | 2468.20 | 311.23 | 168.57 | 38.23 | 104.42 | 41.30 | −35.74 | 27.39 | 15.80 | 2484.75 |
| D | 7 | 2679.26 | 402.85 | 168.28 | 64.51 | 170.07 | 65.63 | 20.39 | 124.83 | 65.71 | 2505.14 |
| D | 8 | 2842.10 | 445.70 | 169.64 | 75.92 | 200.14 | 82.85 | 35.39 | 152.68 | 73.33 | 2540.52 |
| D | 9 | 2973.13 | 476.09 | 172.01 | 83.62 | 220.46 | 100.67 | 45.39 | 165.18 | 72.39 | 2585.91 |
| D | 10 | 3089.20 | 479.15 | 175.06 | 83.63 | 220.47 | 114.46 | 60.39 | 166.40 | 66.53 | 2646.29 |

| ID | P11 NOPAT | P11 interest | P11 net investment | P11 net borrowing | P11 owner cash | Gordon value at P10 | Interest adjustment at P10 | PV of terminal | PV of P1–P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 342.89 | 168.05 | 98.22 | 93.96 | 216.79 | 3164.76 | −163.82 | 1199.92 | 426.37 |
| B | 471.73 | 180.58 | 135.13 | 129.26 | 334.94 | 4889.62 | −321.83 | 1826.42 | 769.51 |
| C | 186.40 | 177.84 | 53.40 | 0.00 | 4.07 | 59.42 | +539.19 | 239.35 | −122.29 |
| D | 356.94 | 173.81 | 102.25 | 97.81 | 226.49 | 3306.37 | −173.95 | 1252.49 | 397.95 |

## Futures

| Story | Assumption it breaks | Strongest evidence today, cited | Outcome that covers it or finding |
|---|---|---|---|
| Faster service and a simpler menu restore repeat visits, operator investment and refinancing. | Improvements stop at stabilization of the smaller footprint. | Early operational tests and the seasonal offer demonstrate execution. Repeat visits and store-level contribution are still unverified. [Wendy’s Q3 results, Dave’s Way](https://www.irwendys.com/news/news-details/2026/THE-WENDYS-COMPANY-REPORTS-THIRD-QUARTER-2026-RESULTS/default.aspx) | B, F7 |
| Several master partners create a second growth engine. | The international network follows its ordinary opening pace. | Flynn’s Australia agreement targets 200 stores by 2034. The China amendment illustrates implementation risk. [Australia development agreement](https://www.irwendys.com/news/news-details/2023/The-Wendys-Company-and-Flynn-Restaurant-Group-Announce-New-Master-Franchise-Agreement-for-Australia/default.aspx), [Wendy’s Q3 Form 10-Q, Executive Overview](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm) | D |
| Selling owned sites releases enough cash to recapitalize the parent independently. | The property estate principally earns rents and provides control over specific sites. | Meritage completed 18 FY25 sale-leasebacks and used most proceeds to pay debt. Wendy’s own indenture controls specified proceeds. [Meritage FY25, Note 6](https://meritagehospitality.com/documents/67/Fiscal_2025_OTCQX_Annual_Report_12.28.2025.pdf), [Wendy’s indenture, §§5.10(e) and 8.6](https://www.sec.gov/Archives/edgar/data/30697/000119312525321131/d561958dex41.htm) | F5. Monetization can condition A or C. An independent windfall lacks evidence. |
| Cash trapping and tighter issue terms cut off funding before reported cash runs out. | A nominal facility limit and improving EBIT assure new funding. | Contractual issuance and cash-trap tests apply to pledged cash and debt service. [Wendy’s indenture, §2.2 and Annex A](https://www.sec.gov/Archives/edgar/data/30697/000119312525321131/d561958dex41.htm) | F if replacement fails. F4 if C survives with replacement only. |
| Operator failures cause a feedback loop of closures, arrears and stranded leases. | Losses stay confined to Meritage or retenanting proceeds promptly. | Meritage’s auditor documented substantial doubt and the borrower disclosed credit defaults. Wendy’s reported wider deferrals and guarantees. [Meritage FY25, Notes 2 and 9](https://meritagehospitality.com/documents/67/Fiscal_2025_OTCQX_Annual_Report_12.28.2025.pdf), [Wendy’s Q3 Form 10-Q, Notes 2 and 16 and Item 1A](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm) | C, or F if the parent is impaired |
| Consumers permanently move meal occasions out of burgers. | Lost traffic is principally company-specific or recoverable through the cycle. | Q3 U.S. comps diverged materially at two burger chains. That supports company-specific loss. Persistent category substitution at the scale needed for a separate case remains unverified. [McDonald’s Q3 results](https://corporate.mcdonalds.com/corpmcd/our-stories/article/Q3-2026-results.html), [Wendy’s Q3 results](https://www.irwendys.com/news/news-details/2026/THE-WENDY-S-COMPANY-REPORTS-THIRD-QUARTER-2026-RESULTS/default.aspx) | F12. Competition conditions A and C. |
| An unapproved deal lapses and shareholders absorb the turnaround and maturities. | The first proposal supplies an executable cash floor. | The proposal was nonbinding and rejected, and the rights plan constrains an unapproved approach. [Trian Exhibit 46](https://www.sec.gov/Archives/edgar/data/1345471/000093041326003164/c117910_ex46.htm), [Wendy’s November 5 Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/30697/000119312526448576/d305992dex991.htm) | A–D or F if talks fail. E requires consummation. |
| Financing costs compound differently from operating cash flow. | Interest can grow at `g` while debt rolls by a different amount. | Independent cash and debt roll, checked against the opening principal and secured financing terms. | F3 |

## Findings

Effects are increments on the probability-weighted value calculated from the per-share outcomes displayed to cents at each stage.

| ID | Type | Finding and source | Disposition | Signed effect per share |
|---|---|---|---|---:|
| F1 | Calculation error | Integer cash-tax and credit rounding in the original PowerShell engine. | Confirmed, applied | −$0.0005 |
| F2 | Calculation error | December scheduled principal was prorated across the valuation date despite the quarterly payment terms. [Base indenture, §5.12 and Annex A](https://www.sec.gov/Archives/edgar/data/30697/000119312525321131/d561958dex41.htm) | Confirmed, applied | −$0.0045 |
| F3 | Calculation error | Interest in the original perpetuity diverged from the debt roll implied by terminal borrowing. | Confirmed, applied | −$0.2720 |
| F4 | Assumption | C’s switch to new growth credit lacked coverage or financing evidence. [Base indenture, §2.2(b)(vi)](https://www.sec.gov/Archives/edgar/data/30697/000119312525321131/d561958dex41.htm) | Confirmed as an unsupported case assumption, applied | −$0.0975 |
| F5 | Assumption | Eligible disposals and facility extensions are conditional. Asset-level proceeds, lender headroom and the live renewal election remain unverified. [Indenture, §§5.10(e) and 8.6](https://www.sec.gov/Archives/edgar/data/30697/000119312525321131/d561958dex41.htm), [2021-1 supplement, §3.6](https://www.sec.gov/Archives/edgar/data/30697/000119312521196835/d182510dex41.htm) | Partly confirmed | — |
| F6 | Outside discrepancy | Stretto reports a $45.918m stalking-horse bid plus $6m real estate. The detailed docket trail is useful, but underlying settlement and auction terms remain unverified. [Stretto, settlement terms and docket 604 link](https://chapter11cases.com/blogs/news/restaurant-franchisee-operators-three-current-cases-and-six-prior-outcomes) | Partly confirmed | — |
| F7 | Outside discrepancy | Northcoast’s upside rests on improving traffic. The public secondary summary is specific about timing but gives limited evidence on repeat purchase and profitability. [Oninvest, upgrade rationale](https://en.oninvest.com/article/analyst-flags-35-upside-in-upgrade-on-wendy-s-as-turnaround-gains-traction) | Partly confirmed | — |
| F8 | Outside discrepancy | Morgan Stanley’s low target reflects prolonged weak comps. The secondary summary captures the August argument and predates Q3’s sequential improvement. [MT Newswires, August 10](https://finance.yahoo.com/markets/stocks/articles/wendy-apos-us-comps-remain-153457229.html) | Partly confirmed | — |
| F9 | Outside discrepancy | Undervaluable publishes enough inputs to expose how its narrow terminal spread and projected cash conversion drive the $84.61 result. It supplies little evidence for those operating assumptions. [Undervaluable, DCF model](https://undervaluable.com/stock/wen/forecast) | Rejected | — |
| F10 | Outside discrepancy | IWA’s public thesis correctly identifies deal and China optionality but precedes the rejection and termination window. [IWA Research, Quick Insights](https://seekingalpha.com/article/4904503-wendys-renewed-takeover-hopes-yet-shares-still-trade-at-a-deep-discount) | Partly confirmed | — |
| F11 | Assumption | Contracts and parcels fail to establish above-`r` returns on new capital after P10. The evidence supports conditional protection and the existing forecast profit margins. [Wendy’s FY25 Form 10-K, Business and Note 5](https://www.sec.gov/Archives/edgar/data/30697/000003069726000009/wen-20251228.htm) | Challenge rejected | — |
| F12 | Assumption | P1 can be reconciled to seasonality, the extra week and cash rent. P5/P10 differences fall within 25%, and the category-substitution evidence is insufficient for a new outcome. [Wendy’s Q3 Form 10-Q, statements and MD&A](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm) | Challenge rejected | — |
| F13 | Outside discrepancy | Trian uses a different award-count basis. The point-in-time basic count plus latest reported incremental dilution remains the better estimate for this run. The earlier model’s EPS note reference should be **Note 10**. [Trian Exhibit 46, footnote 1](https://www.sec.gov/Archives/edgar/data/1345471/000093041326003164/c117910_ex46.htm), [Wendy’s Q3 Form 10-Q, cover and Note 10](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm) | Denominator challenge rejected, citation corrected | — |

## Workings

| Outcome | Modeled value | Independently rebuilt before corrections | Recomputed value |
|---|---:|---:|---:|
| A · Portfolio Stabilization | $10.20 | $10.195185 | $9.85 |
| B · Traffic Recapture | $15.58 | $15.579617 | $14.90 |
| C · Franchise Network Fracture | $2.42 | $2.419054 | $2.00 |
| D · International Franchise Breakout | $10.34 | $10.335045 | $9.98 |
| E · Negotiated Takeover | $7.62 | $7.621327 | $7.62 |
| F · Parent Debt Restructuring | $0.00 | $0.000000 | $0.00 |

## Consensus

I rebased MarketScreener’s published annual sales and net income with quarter-end stubs. P1 adds `15/98` of FY26 Q4 to FY27 and removes `14/91` of FY27 Q4. P2 adds that FY27 stub to FY28 and removes `12/91` of implied FY28 Q4. I calculated EPS from rebased net income using 192.242899 million shares. The weighted model normalizes A–D’s combined 85% weight because E and F pay through a transaction or recovery schedule. This is a comparison of continuing earnings. The P1 earnings gap is larger than the revenue gap because the model carries cash rent, franchise assistance and lower operating leverage. The P2 gap narrows in A as those costs lessen. C continues to depress the weighted earnings forecast. The consensus is a diagnostic only. [MarketScreener, annual and quarterly Projected Income Statement](https://www.marketscreener.com/quote/stock/THE-WENDY-S-COMPANY-9691436/finances/), [Wendy’s Q3 Form 10-Q, fiscal calendar and Note 10](https://www.sec.gov/Archives/edgar/data/30697/000003069726000179/wen-20260927.htm).

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 2,225.13 | 92.54 | $0.481 |
| 1 | Weighted continuing model | 2,221.46 | 54.40 | $0.283 |
| 1 | A · Portfolio Stabilization | 2,238.22 | 64.40 | $0.335 |
| 2 | Rebased consensus | 2,266.89 | 111.42 | $0.580 |
| 2 | Weighted continuing model | 2,237.73 | 89.42 | $0.465 |
| 2 | A · Portfolio Stabilization | 2,268.33 | 106.99 | $0.557 |

## Sensitivities

Peak ratios hold the first highest-margin period, P9 in A–D, through P10. The rate sensitivities reset both the discount rate and terminal `R`. The no-new-borrowing sensitivity permits refinancing of existing principal.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $11.46 | $8.58 | $8.07 | $10.24 |
| B | $17.42 | $12.91 | $11.98 | $15.39 |
| C | $2.25 | $1.81 | $2.00 | $2.22 |
| D | $11.65 | $8.66 | $8.04 | $10.32 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A/B/C/D | 45/20/15/5% → 45/20/15/5% | $10.20/$15.58/$2.42/$10.34 → $10.20/$15.57/$2.43/$10.34 |
| F2 | A/B/C/D | 45/20/15/5% → 45/20/15/5% | $10.20/$15.57/$2.43/$10.34 → $10.19/$15.57/$2.43/$10.34 |
| F3 | A/B/C/D | 45/20/15/5% → 45/20/15/5% | $10.19/$15.57/$2.43/$10.34 → $9.85/$14.90/$2.65/$9.98 |
| F4 | C | 15% → 15% | $2.65 → $2.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Portfolio Stabilization | 45% | $9.85 |
| B | Traffic Recapture | 20% | $14.90 |
| C | Franchise Network Fracture | 15% | $2.00 |
| D | International Franchise Breakout | 5% | $9.98 |
| E | Negotiated Takeover | 10% | $7.62 |
| F | Parent Debt Restructuring | 5% | $0.00 |

**Weighted fair value is $8.97 per WEN share.** The displayed outcomes and JSON both sum to 100% probability and recompute to $8.9735 before rounding. The full-precision schedules give $8.973844.

```json
[
  {"name": "Portfolio Stabilization", "probability": 0.45, "fair_value": 9.85},
  {"name": "Traffic Recapture", "probability": 0.20, "fair_value": 14.90},
  {"name": "Franchise Network Fracture", "probability": 0.15, "fair_value": 2.00},
  {"name": "International Franchise Breakout", "probability": 0.05, "fair_value": 9.98},
  {"name": "Negotiated Takeover", "probability": 0.10, "fair_value": 7.62},
  {"name": "Parent Debt Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```