# Bloom Energy (NYSE: BE) | Refute | December 21, 2026

`r = 0.0498 + 0.0462 = 0.0960` (sourced inputs, December 18 Treasury 10-year par yield and December 1 Damodaran U.S. implied equity premium, trailing 12 months with adjusted payout). `g = 2.50%` (judgment), 309,955,589 diluted common shares, $2,134.839m of excess assets, and `L = 95.217561%` (derived). Amounts are USD millions except MW, USD/kW, percentages and per-share values. Sources were retrieved December 21, 2026. The latest Treasury observation I could verify was December 18. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_=&type=daily_treasury_yield_curve) [NYU Stern, Damodaran, Current Implied Equity Risk Premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) [Bloom September 2026 Form 10-Q, cover, balance sheet and Notes 8–10](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

## Challenge and corrections

I wrote the failure stories before searching and recorded the independent findings before reading the outside valuations. I rebuilt the cash flows from accepted MW, equipment price, the active service fleet, cost lines, working-capital balances and financing terms. I used the earlier model’s inputs for the initial replication and checked the consequential inputs against filings and contracts. The two stages are recorded in the [pre-search futures](</C:/Users/Dylan/projects/company-reports/BE/BE-20261221T202741Z-c306/workings/03-refute-futures-before-search.md>) and [findings before outside views](</C:/Users/Dylan/projects/company-reports/BE/BE-20261221T202741Z-c306/workings/03-refute-findings-before-outside.md>).

**F1 — Terminal balances.** The original Gordon formula grew first-terminal-year FCFE at `g`. Interest in that year came from opening debt `D₀`, while the model issued `b = L × terminal net investment`. Those two inputs yield debt growing at `g` immediately only when `b = g × D₀`. In A, the first draw is about $423m against about $117m of growth implied by opening debt. The same stock-flow test applies to affiliate investments. The original formula also grew a fixed financing fee.

The corrected terminal value starts with `FCFE₁ / (r − g)` and adds:

\[
(1-\tau)\left[-k(b/g-D_0)+j(a/g-J_0)+f\right]
\left[\frac{1}{r-g}-\frac{1}{r}\right]
\]

Here `k` is the refinancing coupon, `a` is first-year affiliate investment, `J₀` is opening affiliate capital, `j` is its modeled yield of 3.5%, and `f` is the $2m annual financing fee. The calculation keeps the specified terminal borrowing share and prices both the growing cash flows and the starting balance differences. An independent 800-period roll reproduced the closed-form result before the separate tax adjustment. Refinancing and the long-run borrowing share remain judgments. There are no public lender commitments supporting that share indefinitely. [Independent PowerShell rebuild](</C:/Users/Dylan/projects/company-reports/BE/BE-20261221T202741Z-c306/workings/03-refute-rebuild.ps1>)

**F10 — Federal interest deduction.** The explicit forecast limited the deduction, while the original terminal formula allowed the full interest charge. Once terminal borrowing is carried through the debt balance, the limit can bind even if the opening terminal year has sufficient deduction capacity. The corrected forecast carries forward disallowed interest and models federal deductibility at 30% of the existing adjusted taxable income proxy, EBIT plus D&A. It uses the 21% federal rate for the incremental tax and retains the 4% state and other tax proxy. All base going concerns exhaust their modeled NOL balances by their last explicit year. Actual deductible interest will depend on the taxable entities, jurisdiction and future rules. [IRS, Questions and Answers About the Limitation on the Deduction for Business Interest Expense, Topics A, C and D](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense)

**F3 — Fractional inputs.** The original PowerShell implementation could send a fractional warranty-accrual fade, dollar balances used in interest, and a fee fade in the GAAP proxy through integer overloads. The rebuild uses floating-point arithmetic. F is the only original scenario whose explicit-period correction moves the independently reproduced value by a cent as displayed. The revised F cash schedule is below.

**F2 — H, Fuel Cell Price War.** Onsite demand continues and grid queues persist. Qualified fuel-cell alternatives start winning repeat orders, which drives down Bloom’s equipment prices and weakens M2, its lead in production and operating know-how. M1 remains relevant to service on equipment already installed. FuelCell Energy booked $13.9m from seven delivered Fit modules, or approximately $1,589 per delivered kW on 8.75 MW. Its first committed phase was 30 MW and the balance of the up-to-380 MW agreement was optional. Fit-related inventory and commitment charges were $26.8m net for the year. The rival price demonstrates a bid customers will accept. The charges and small delivery base leave lifetime cost parity unproved. The signed non-exclusive Ceres licence and Doosan’s export order supply independent evidence of a route to competition at larger scale. [FuelCell Energy FY2026 Form 10-K, Items 1 and 7 and Note 3, Fit agreement and product revenue](https://www.sec.gov/Archives/edgar/data/886128/000110465926138447/fcel-20261031x10k.htm) [Ceres, European SOFC Manufacturing Licence, November 16, agreement terms](https://www.ceres.tech/newsroom/news-and-insights/ceres-signs-european-sofc-manufacturing-licence/) [Ceres H1 2026 Interim Report, p. 4](https://ceres.tech/media/cphlmrui/interim-report-ceres-power-30-june-2026-statement-final.pdf#page=4)

H takes **0.05** from A. It has its own mechanism. C depends on grid and conventional generation substituting for onsite fuel cells, F depends on Bloom fleet defects, and H earns thin margins on a sizable, functioning fleet. The middle case includes the 11.6-point cyclical drawdown, then limits low-margin projects and factory expansion after the P4 refinancing. Equipment price falls to $2,280/kW and direct cost to $1,750/kW by P10. At P10, replacement and approved-project spending drive capex, D&A is $169m, and R&D is $319m. These costs and the pace of service retention are judgments. Public bids provide limited evidence about what Bloom can collect after installation or earn after stack exchanges. **Resolved by** repeat deployments from independent customers with published bid or contract economics and credible field-performance data by 2030–33. Pilots, monthly output announcements and factory openings are earlier tests.

H uses the central demand market, which includes electricity from conventional generation and the grid. That market is approximately 550 TWh in 2026 and 1,350 TWh in P10. At an assumed 85% utilization, Bloom’s estimated share rises from 1.1% to 4.5%, with 8.22 GW of live data-center capacity in P10. H grows revenue 11.7% annually through P5 and 2.2% from P5 to P10. Bloom’s FY2023–25 revenue grew 23.2% annually. The P10 gap from H’s rough size comes from lower accepted volume after Bloom curtails thin-margin work. Actual data-center-only metered share is unavailable. [IEA, Key Questions on Energy and AI, executive summary](https://www.iea.org/reports/key-questions-on-energy-and-ai/executive-summary) [Bloom March 27 Form 8-K, investor materials, installed base](https://www.sec.gov/Archives/edgar/data/1664703/000162828026021732/be-20260327.htm) [Bloom FY2025 Form 10-K, statements of operations](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm)

**F4–F6 — Evidence that survived the challenge.** The December 17 FERC certificate advances Jupiter’s gas lateral. Its description of turbines follows the pipeline applicant’s original project description. Oracle subsequently announced fuel cells for Jupiter, and the certificate requires further steps before construction. This evidence supports site progress while leaving the generation mix, equipment acceptance and local permitting exposed. I found no subsequent filing through the valuation cutoff that established a changed purchase commitment. The competing paths in B, C and D retain their probabilities. [FERC, CP26-80-000, ¶¶1–6 and ordering paragraphs](https://www.ferc.gov/sites/default/files/2026-12/CP26-80-000.pdf) [Oracle, April 27 Jupiter announcement, project description](https://www.oracle.com/news/announcement/oracle-borderplex-and-bloom-energy-to-power-project-jupiter-with-fuel-cell-technology-2026-04-27/) [Oracle, December 17 statement, Green Chile Lateral](https://www.oracle.com/news/announcement/oracle-statement-2026-12-17/)

For G, the independent waterfall yields $2,279.5m of asset proceeds and $3,675.0m of senior, trade, lease and administration claims. Those are modeled recovery judgments. The shortfall is $1,395.5m, or **−$3.12/share** discounted to the valuation date. Common recovery floors at zero. The filed $510m of available revolver capacity helps near-term liquidity, while the face value of the November 2030 zero-coupon maturity is $2.5bn. Collateral values and lender behavior in a distressed sale are unobservable. [Bloom September 2026 Form 10-Q, Notes 7–9 and 12](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

M1, installed-system maintenance, remains outcome-dependent by cohort. Renewal history supports incumbent service, while annual cancellation rights and historical service profitability constrain the economic benefit. M2 remains outcome-dependent, especially once qualified rivals can bid and deliver. The historical return check is 2.0% in FY2024, 6.2% in FY2025 and 31.5% TTM, calculated as pretax EBIT on average book invested capital. It is sensitive to the small net capital base and convertible accounting. It does not establish an incremental terminal return premium. Every going concern uses `R = r = 9.60%` and reinvests **26.04% of terminal NOPAT**. The modeled margins depend on unit economics and competition. [Bloom FY2024 Form 10-K, consolidated financial statements](https://www.sec.gov/Archives/edgar/data/1664703/000162828025008747/be-20241231.htm) [Bloom FY2025 Form 10-K, purchase and financing options, service revenue and consolidated financial statements](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm) [Bloom September 2026 Form 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

### First-period and size checks

The filed Q3 revenue annualizes to $4.943bn. The FY2026 guidance midpoint of $4.5bn less filed nine-month revenue implies a $5.791bn Q4 annualized pace. The first period runs to December 21, 2027 and uses the remaining 10 days of FY2026 and the first 355 days of FY2027. The P1 range reflects different unit acceptances and product mix. I found no FY2027 company revenue guidance as of the cutoff. The cash bridge estimates $2,707.954m on the valuation date from reported unrestricted cash, the elapsed Q4 operating and investing forecast and expected debt payments. The excess asset figure reserves $650m of operating cash and includes modeled exercise proceeds on the options counted in dilution. Subsequent collections and the December 21 basic share count were unavailable. [Bloom October 22 earnings release, 2026 Outlook](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066890/ex991_q326financialresults.htm) [Bloom September 2026 Form 10-Q, cover, statements of operations and cash flows and Note 10](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

| ID | P1 reported revenue proxy | P5 revenue / size | P10 revenue / size | Last EBIT margin | Last growth |
|---|---:|---:|---:|---:|---:|
| A | 6,282 | 9,238 / 10,000 (−7.6%) | 12,416 / 13,000 (−4.5%) | 17.9% | 3.5% |
| B | 6,673 | 15,365 / 16,000 (−4.0%) | 24,189 / 24,000 (+0.8%) | 19.8% | 4.0% |
| C | 5,966 | 5,969 / 6,500 (−8.2%) | 6,563 / 7,000 (−6.2%) | 11.0% | 3.2% |
| D | 5,529 | 4,755 / 5,000 (−4.9%) | 4,877 / 5,000 (−2.5%) | 11.1% | 3.0% |
| E | 5,614 | 4,341 / 4,500 (−3.5%) | 5,903 / 6,000 (−1.6%) | 11.3% | 4.1% |
| F | 5,775 | 4,580 / 5,000 (−8.4%) | 5,364 / 5,500 (−2.5%) | 7.6% | 4.1% |
| H | 6,043 | 6,651 / 7,600 (−12.5%) | 7,420 / 9,000 (−17.6%) | 3.5% | 3.0% |

## Outside views

**F7 — Higher valuation.** Beating the Bull’s December 1 report gives $178 weighted, $192 in its base case and $287 in its bull case. Base applies 30× to 2028 EPS of $7.04 on 330m shares, discounts one year at 10%, and assumes 16% tax, non-GAAP operating margins and $40m of interest income. Keeping its total earnings and multiple, using this run’s shares and carrying its estimate forward 20 days produces a mechanical $205.49 base comparison. The report gives clear arithmetic and little basis for equating that earnings multiple to owner cash after growth investment. The SpaceX permit application supports a proposed site of roughly 4.3 GW. I could verify neither the report’s assumed 0.5 GW firm base purchase nor the 1.2 GW 2028 delivery in its bull case. The Oracle master agreement identifies an initial 1.2 GW contracted inside an up-to-2.8 GW framework. AEP’s unconditional equipment order and NTT’s announced program support B’s repeat-procurement mechanism. They leave the outside delivery speed and 25%–28% non-GAAP margin judgments open. [Beating the Bull, Bloom Energy Equity Research Report, December 1, pp. 4–7](https://beatingthebull.com/reports/BE_Bloom_Energy_Report_1_December_2026.pdf#page=4) [SpaceX, Starmind permit application, project and equipment descriptions](https://assets.bwbx.io/documents/users/iqjWHBFdfxIU/rH57J6twEXVQ/v0) [Bloom and Oracle, April 13 announcement, contract terms](https://investor.bloomenergy.com/press-releases/press-release-details/2026/Bloom-Energy-and-Oracle-Expand-Strategic-Partnership-to-Deploy-up-to-2-8-GW-to-Accelerate-AI-Infrastructure-Build-Out/default.aspx) [AEP September 2026 Form 10-Q, Customer Demand](https://www.sec.gov/Archives/edgar/data/92487/000000490426000072/aep-20260930.htm)

**F8 — Lower published case.** Penmark’s November 20 DCF values are $22.52 bear, $76.63 base and $160.98 bull, with $81.48 weighted. Carrying them 31 days at its own 15.32% equity rate gives $22.79, $77.56, $162.94 and $82.47. Its ten-year unlevered DCF uses a WACC that falls from 14.74% to 10.21%, 3.0% terminal growth and treats customer deposits as financing. The public methodology leaves its precise diluted-share reconciliation unavailable. The company filings support the case for turbine substitution and cash-conversion risk. GE Vernova plans 30 GW of turbine output by 2030, and its reservations show why delivery timing still matters. Bloom’s $754.4m closing deferred revenue and deposit balance contains $661.4m of customer deposits. The nine-month combined cash-flow movement was $610.6m. Reported cash from operations after cash capex was $41.6m, or −$569.0m if the entire combined cash-flow contribution is removed. That derived check uses a different basis from Penmark’s −$790m unlevered figure. The balance and flow disclosures support stress-testing milestones and retaining customer advances in operating working capital under the filed terms. Penmark combines causes that this run treats separately in C, D, E and G. [Penmark Research, November 24 initiation, valuation and cash sections](https://penmarkresearch.com/reports/be-initiation-2026-11-24) [Penmark, December 7 valuation and estimates](https://penmarkresearch.com/stocks/be/valuation) [GE Vernova Q2 2026 Form 8-K, Gas Power output; Q3 release, backlog and reservations](https://www.sec.gov/Archives/edgar/data/1996810/000199681026000147/gev2q2026form8-k.pdf#page=4) [Bloom September 2026 Form 10-Q, cash-flow statement and Note 3 Contract Balances](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

**F9 — Short thesis.** Hunterbrook’s July report and November follow-up give a potentially severe downside without a published price, cash-flow horizon, discount rate or share denominator. The supplier prospectus confirms raw-material flows to the Thai subsidiary and the Chinese announcement confirms export licensing. These support China-linked sourcing exposure. They leave Bloom’s qualified alternative supply, input per MW and allotments unverified. Bloom’s own 25 GW supply claim is also unverified. On demand quality, Note 3 confirms the RPO exclusions for short-duration and right-to-invoice contracts. Note 7 documents affiliated sales and a $63.4m maximum Fund JV loss exposure under its definition, including $14.5m unfunded. The short report establishes legitimate concentration and collection questions. The disclosed figures do not substantiate fictitious sales or a supply cutoff. The supported financing risk is already in G. [Hunterbrook Media, Bloom’s Big Lie, July 8, supply and financing sections](https://newsletter.hntrbrk.com/p/blooms-big-lie) [Hunterbrook Media, Chinese Scandium Supply Route Restarts, shipment and supplier sections](https://newsletter.hntrbrk.com/p/bloom-chinese-scandium-supply-route) [Three Circle HKEX draft prospectus, p. 186, group flows](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0709/sehk26060802220_c.pdf#page=195) [MOFCOM Announcement No. 18 of 2025, scandium controls](https://english.mofcom.gov.cn/Policies/AnnouncementsOrders/art/2025/art_0dd87cbee7b045bf93fabe6ab2faceee.html) [Bloom July 9 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/1664703/000162828026047734/be-20260709.htm) [Bloom September 2026 Form 10-Q, Notes 3 and 7](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

## Corrected schedules

### Terminal and valuation bridge

Explicit PV and terminal PV are discounted to December 21, 2026. Add excess assets to those two columns and divide by diluted shares. The three adjustment columns are already included in terminal PV. NOPAT excludes borrowing costs and the resulting tax shield.

| ID | Terminal year | Revenue | EBIT | NOPAT | Opening debt | First interest | Common NI | Net investment | Draw | First FCFE | Debt interest PV Δ | JV/fee PV Δ | Tax PV Δ | Explicit PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 11 | 12,726 | 2,273 | 1,705 | 4,688 | 341 | 1,439 | 444 | 423 | 1,418 | −972 | 48 | −24 | 6,242 | 7,040 |
| B | 21 | 41,884 | 8,274 | 6,206 | 19,131 | 1,289 | 5,273 | 1,616 | 1,539 | 5,196 | −1,256 | 73 | −16 | 20,903 | 10,501 |
| C | 11 | 6,727 | 743 | 557 | 2,763 | 211 | 393 | 145 | 138 | 386 | −231 | 17 | −19 | 2,856 | 1,940 |
| D | 11 | 4,999 | 554 | 416 | 1,990 | 167 | 286 | 108 | 103 | 281 | −194 | 10 | −23 | 1,945 | 1,374 |
| E | 11 | 6,051 | 681 | 511 | 1,591 | 129 | 408 | 133 | 127 | 402 | −305 | 12 | −12 | 1,764 | 1,957 |
| F | 11 | 5,498 | 419 | 314 | 1,219 | 112 | 225 | 82 | 78 | 221 | −187 | 10 | −13 | 874 | 1,054 |
| H | 11 | 7,606 | 269 | 202 | 1,357 | 109 | 114 | 53 | 50 | 112 | −56 | 23 | −1 | 658 | 593 |

### F — Corrected explicit cash schedule

| P | Warranty and accrual balance | Interest | Cash tax | Common NI | WC investment | Net investment | Net borrowing | Owner cash | Closing debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 660.2 | 5.9 | 16.2 | 942.6 | 683.0 | 759.7 | 510.0 | 692.9 | 3,068.2 |
| 2 | 703.6 | 51.7 | 99.5 | 754.7 | −60.2 | 24.4 | 0.0 | 730.3 | 3,068.2 |
| 3 | 503.5 | 52.3 | 29.9 | 83.5 | −395.8 | −351.8 | −335.0 | 100.3 | 2,733.2 |
| 4 | 486.3 | 47.5 | 42.6 | 121.5 | −196.4 | −153.3 | −1,506.9 | −1,232.1 | 1,226.3 |
| 5 | 515.2 | 112.1 | 55.1 | 158.5 | −38.7 | 9.1 | 0.0 | 149.4 | 1,226.3 |
| 6 | 514.3 | 112.1 | 61.3 | 176.8 | −16.8 | 32.4 | 0.0 | 144.3 | 1,226.3 |
| 7 | 508.9 | 112.1 | 61.5 | 177.3 | −30.3 | 19.8 | 0.0 | 157.5 | 1,226.3 |
| 8 | 519.4 | 112.1 | 61.9 | 178.3 | −57.9 | −7.2 | −6.8 | 178.6 | 1,219.5 |
| 9 | 541.0 | 111.5 | 66.7 | 192.3 | 43.0 | 129.8 | 0.0 | 62.4 | 1,219.5 |
| 10 | 563.2 | 111.5 | 75.1 | 217.2 | 36.8 | 122.8 | 0.0 | 94.4 | 1,219.5 |

### H — Operations

Costs in the product, installation, service, and electricity columns are shown after the slash. Each cost line includes its allocated compensation. SBC is displayed as a memorandum item and stays in income.

| P | Accepted MW | USD/kW | Product rev/cost | Install rev/cost | Service rev/cost | Power rev/cost | Revenue | R&D | Sales | G&A | SBC | EBIT | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,775 | 3,130 | 5,544 / 3,648 | 260 / 266 | 300 / 246 | 33 / 24 | 6,137 | 305 | 265 | 318 | 288 | 1,064 | 17.3% |
| 2 | 2,210 | 2,970 | 6,564 / 4,451 | 304 / 311 | 414 / 338 | 32 / 24 | 7,314 | 331 | 299 | 344 | 327 | 1,216 | 16.6% |
| 3 | 1,840 | 2,570 | 4,729 / 3,706 | 239 / 245 | 533 / 434 | 32 / 24 | 5,533 | 276 | 250 | 281 | 235 | 318 | 5.7% |
| 4 | 2,020 | 2,460 | 4,969 / 3,993 | 247 / 253 | 640 / 520 | 32 / 24 | 5,889 | 270 | 253 | 273 | 237 | 302 | 5.1% |
| 5 | 2,350 | 2,380 | 5,593 / 4,548 | 269 / 276 | 757 / 612 | 32 / 24 | 6,651 | 292 | 283 | 293 | 252 | 323 | 4.9% |
| 6 | 2,420 | 2,340 | 5,663 / 4,654 | 259 / 266 | 883 / 712 | 32 / 24 | 6,837 | 297 | 295 | 294 | 244 | 295 | 4.3% |
| 7 | 2,470 | 2,310 | 5,706 / 4,722 | 245 / 252 | 1,011 / 813 | 32 / 24 | 6,994 | 302 | 307 | 295 | 234 | 279 | 4.0% |
| 8 | 2,490 | 2,290 | 5,702 / 4,736 | 229 / 234 | 1,135 / 910 | 32 / 24 | 7,098 | 306 | 318 | 295 | 221 | 276 | 3.9% |
| 9 | 2,510 | 2,270 | 5,698 / 4,783 | 221 / 226 | 1,256 / 1,005 | 32 / 24 | 7,207 | 310 | 326 | 297 | 216 | 236 | 3.3% |
| 10 | 2,540 | 2,280 | 5,791 / 4,845 | 223 / 229 | 1,373 / 1,099 | 32 / 24 | 7,420 | 319 | 336 | 306 | 223 | 263 | 3.5% |

### H — Cash flow and financing

| P | Interest | Cash tax | Minority income | Common NI | Capex | D&A | WC investment | JV investment | Net investment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5.9 | 21.6 | 9.2 | 1,028.8 | 168.4 | 72.1 | 482.2 | 14.7 | 593.3 | 510.0 | 945.5 | 862.7 |
| 2 | 45.9 | 194.2 | 11.0 | 966.4 | 312.7 | 88.9 | 336.9 | 17.6 | 578.2 | 0.0 | 388.1 | 323.1 |
| 3 | 46.3 | 68.4 | 8.3 | 197.0 | 159.3 | 108.0 | −295.2 | 13.3 | −230.7 | −219.6 | 208.0 | 158.0 |
| 4 | 51.1 | 63.5 | 8.8 | 181.7 | 168.6 | 113.9 | −145.8 | 14.1 | −77.0 | −1,481.9 | −1,223.2 | −847.8 |
| 5 | 109.7 | 54.2 | 10.0 | 152.6 | 232.8 | 122.3 | −1.8 | 16.0 | 124.6 | 0.0 | 28.0 | 17.7 |
| 6 | 109.7 | 47.3 | 10.3 | 131.7 | 221.1 | 134.0 | −56.6 | 16.4 | 47.0 | 0.0 | 84.7 | 48.9 |
| 7 | 109.7 | 43.5 | 10.5 | 120.1 | 224.6 | 143.7 | −74.6 | 16.8 | 23.0 | 0.0 | 97.0 | 51.1 |
| 8 | 109.7 | 42.9 | 10.6 | 118.0 | 223.2 | 152.5 | −97.5 | 17.0 | −9.8 | −9.4 | 118.4 | 56.9 |
| 9 | 109.0 | 33.1 | 10.8 | 88.5 | 231.5 | 160.6 | 13.4 | 17.3 | 101.5 | 0.0 | −13.0 | −5.7 |
| 10 | 109.0 | 40.0 | 11.1 | 108.9 | 244.6 | 168.9 | 32.9 | 17.8 | 126.3 | 0.0 | −17.4 | −7.0 |

### H — Operating balance sheet

Equity includes noncontrolling interests. The unrounded operating balance sheets balance in every period. The early negative book equity is on the operating basis, with excess assets excluded.

| P | Net working capital | PP&E | JV capital | Closing debt | Assets | Liabilities | Equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,366.7 | 715.4 | 51.9 | 3,068.2 | 5,687.0 | 5,750.4 | −63.4 |
| 2 | 2,703.6 | 939.1 | 69.4 | 3,068.2 | 6,700.2 | 6,185.4 | 514.8 |
| 3 | 2,408.4 | 990.4 | 82.7 | 2,848.6 | 5,844.1 | 5,340.3 | 503.8 |
| 4 | 2,262.6 | 1,045.1 | 96.8 | 1,366.7 | 5,886.1 | 3,977.4 | 1,908.7 |
| 5 | 2,260.8 | 1,155.5 | 112.8 | 1,366.7 | 6,273.8 | 4,240.5 | 2,033.3 |
| 6 | 2,204.2 | 1,242.7 | 129.2 | 1,366.7 | 6,353.5 | 4,273.2 | 2,080.3 |
| 7 | 2,129.5 | 1,323.6 | 146.0 | 1,366.7 | 6,392.6 | 4,289.2 | 2,103.3 |
| 8 | 2,032.0 | 1,394.2 | 163.0 | 1,357.3 | 6,374.0 | 4,271.1 | 2,102.8 |
| 9 | 2,045.4 | 1,465.1 | 180.3 | 1,357.3 | 6,523.2 | 4,318.9 | 2,204.4 |
| 10 | 2,078.3 | 1,540.7 | 198.1 | 1,357.3 | 6,725.0 | 4,394.3 | 2,330.7 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome or finding |
|---|---|---|---|
| Permanent microgrids become standard utility procurement | Bridge use dominates repeat awards | Signed equipment procurement and long-term offtake at Cheyenne, and a separate NTT primary-power program. [AEP September Form 10-Q, Customer Demand](https://www.sec.gov/Archives/edgar/data/92487/000000490426000072/aep-20260930.htm) [NTT DATA and Bloom, November 5, agreement terms](https://www.bloomenergy.com/news/ntt-data-announces-agreement-with-bloom-energy-for-900-mw-of-onsite-power-generation-across-multiple-data-center-projects/) | B |
| Bridge units move to repeat users after connection | Fleet economics end at the first site | Modular systems support staged installation. Public disclosures provide insufficient evidence of realized resale prices or repeat redeployment. [Bloom September Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) | A covers repeat bridge and service. A separate resale path remains unsupported |
| Gas access or air approvals decide which projects energize | All initially announced sites advance on schedule | Jupiter has a conditional pipeline certificate, while separate state proceedings contest the project’s permitting. [FERC CP26-80-000, ordering paragraphs](https://www.ferc.gov/sites/default/files/2026-12/CP26-80-000.pdf) [New Mexico DOJ, Project Jupiter permitting proceedings](https://nmdoj.gov/press-release/attorney-general-raul-torrez-files-responses-backing-emergency-petitions-challenging-project-jupiter-permitting-decisions/) | B, D and F4 |
| Engines or faster utility connections take the premium | Users lack timely conventional alternatives | Caterpillar’s 2 GW engine order has scheduled deliveries. ERCOT’s Batch Zero notice sets January 29 for application adjustments. [Caterpillar and AIP, delivery schedule](https://investors.caterpillar.com/news/news-details/2026/American-Intelligence--Power-Forms-Strategic-Alliance-with-Caterpillar-and-Boyd-CAT-to-Deploy-2-Gigawatts-of-Dedicated-Power-for-Hyperscale-AI-Infrastructure/default.aspx) [ERCOT M-E121826-01, §2](https://www.ercot.com/services/comm/mkt_notices/M-E121826-01) | C |
| Rival fuel cells win the same onsite loads | Bloom preserves a scarce qualified product and its price premium | An executed manufacturing licence and paid alternative-unit deliveries. [Ceres, November 16 licence terms](https://www.ceres.tech/newsroom/news-and-insights/ceres-signs-european-sofc-manufacturing-licence/) [FuelCell Energy FY2026 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/886128/000110465926138447/fcel-20261031x10k.htm) | H, F2 |
| Efficiency gains outrun demand for more compute | Energized load follows token growth | The CoreWeave Vera Rubin benchmark showed 10× throughput per MW for one workload. Aggregate usage response remains uncertain. [NVIDIA July 21 Vera Rubin update, CoreWeave benchmark](https://blogs.nvidia.com/blog/vera-rubin/) | E |
| Replacements and outages cause fleet cancellations | Service renewal and warranty costs remain predictable | A $42.5m specific assurance reserve and $21.3m in nine-month performance expenditures. [Bloom September Form 10-Q, Note 6, accrued warranty](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) | F |
| Late collections collide with the 2030 maturity | Projects pay in time to refinance | Receivables are concentrated and acceptances govern milestone billings. [Bloom September Form 10-Q, Notes 2–3 and 8](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) | G |
| Ceramics licensing or sourcing stops production | Qualified substitutes can be sourced quickly | The export licence requirement and a documented China-to-Thailand materials route show exposure. USGS identifies production outside China. [MOFCOM Announcement 18, scandium provisions](https://english.mofcom.gov.cn/Policies/AnnouncementsOrders/art/2025/art_0dd87cbee7b045bf93fabe6ab2faceee.html) [Three Circle HKEX draft prospectus, p. 186](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0709/sehk26060802220_c.pdf#page=195) [USGS Mineral Commodity Summaries 2026, Scandium](https://pubs.usgs.gov/periodicals/mcs2026/mcs2026.pdf#page=171) | F9. An actual cutoff remains unproved |
| Stack life and project funding make growth more capital-light | Service costs and reinvestment stay high | Externally funded projects coexist with warranty obligations and continuing JV exposure. [Bloom September Form 10-Q, Notes 6–7](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) | B for scale and service economics, F6 for durability |
| Terminal borrowing boosts value without its full costs | First-year interest and deductions can grow as a fixed share of FCFE | Independent balance roll and the statutory limit on business interest. [IRS, Section 163(j) FAQs, Topics A and D](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense) | F1, F10 |

## Findings

Signed effects use the displayed scenario prices and the sequence in the change log.

| ID | Type | Finding and source | Disposition | Signed effect per share |
|---|---|---|---|---:|
| F1 | Calculation error | Terminal debt and JV balances require transition cash flows, and the fixed fee requires level treatment. Independent terminal roll. | Confirmed | −$2.0910 |
| F2 | Assumption | Qualified fuel-cell alternatives warrant a distinct pricing outcome. Ceres licence and FuelCell Energy FY2026 Form 10-K, Items 1 and 7. | Confirmed | −$1.9405 |
| F3 | Calculation error | Integer overloads rounded intended fractional inputs in the earlier PowerShell implementation. Independent explicit rebuild. | Confirmed | +$0.0005 |
| F4 | Assumption | The latest grid, engine and gas evidence requires no new mechanism. ERCOT M-E121826-01, Caterpillar AIP announcement and FERC CP26-80-000. | Rejected | — |
| F5 | Assumption | Filed collection and refinancing risks are consistent with the modeled restructuring waterfall. Bloom September Form 10-Q, Notes 7–9 and 12. | Rejected | — |
| F6 | Assumption | The evidence provides no basis for a terminal return premium. Bloom FY2025 Form 10-K, service terms, and Ceres manufacturing disclosures. | Rejected | — |
| F7 | Outside discrepancy | Beating the Bull, December 1, pp. 4–7, has transparent multiple math and limited primary support for assumed awards, pace and margins. | Partly confirmed | — |
| F8 | Outside discrepancy | Penmark’s public DCF identifies real substitution and cash risks. Its grouped bear causes and cash-flow treatment limit direct comparability. | Partly confirmed | — |
| F9 | Outside discrepancy | Hunterbrook contributes shipment leads and verifiable JV figures. Concentration of qualified supply and manipulated revenue remain unproved. | Partly confirmed | — |
| F10 | Calculation error | The terminal roll omitted the federal interest cap already applied in explicit years. IRS Section 163(j) FAQs, Topics A and D. | Confirmed | −$0.0600 |

## Workings

The middle column of the rebuild reproduces the original economic terms before fixing terminal mechanics. The final column applies the verified corrections. The [PowerShell correction run](</C:/Users/Dylan/projects/company-reports/BE/BE-20261221T202741Z-c306/workings/03-refute-corrections.ps1>) checks the annual balance sheets and reconciles the change log, printed table and JSON.

| Outcome | Modeled value | Rebuilt on original terms | Recomputed value |
|---|---:|---:|---:|
| A | $52.80 | $52.80 | $49.74 |
| B | $112.07 | $112.07 | $108.21 |
| C | $23.11 | $23.11 | $22.36 |
| D | $18.27 | $18.27 | $17.60 |
| E | $19.87 | $19.87 | $18.89 |
| F | $13.71 | $13.72 | $13.11 |
| G | $0.00 | $0.00 | $0.00 |
| H | — | — | $10.93 |

## Consensus

MarketScreener’s December 18 snapshot gives FY2026–28 revenue of $4,526m, $7,231m and $10,629m, and net income of $830.7m, $1,510m and $2,235m. I used filed nine-month revenue of $3,052.256m and common net income of $517.214m to derive the FY2026 Q4 residual. P1 uses 10/92 of that residual plus 355/365 of FY2027. P2 uses 10/365 of FY2027 plus 356/366 of FY2028. EPS uses rebased net income divided by the run share count because the vendor’s EPS series has its own diluted inputs. The weighted forecast is conditional on the 95% going-concern probability, and model net income uses the GAAP proxy. [MarketScreener, Bloom Energy Financials, annual Projected Income Statement and EPS](https://www.marketscreener.com/quote/stock/BLOOM-ENERGY-CORPORATION-45031987/finances/) [Bloom September 2026 Form 10-Q, statements of operations, nine-month column](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 7,193.1 | 1,502.7 | $4.85 |
| 1 | Weighted going concerns | 6,125.7 | 946.9 | $3.05 |
| 1 | A Recurring Bridge | 6,282.2 | 999.7 | $3.23 |
| 2 | Rebased consensus | 10,536.7 | 2,215.3 | $7.15 |
| 2 | Weighted going concerns | 7,651.4 | 1,009.3 | $3.26 |
| 2 | A Recurring Bridge | 8,176.0 | 1,114.0 | $3.59 |

The gap widens in P2 because modeled equipment acceptances rise more slowly and the forecast pays for operating costs, milestone working capital and financing during expansion. The vendor’s FY2028 estimates imply a 24.8% EBIT margin and about $45m of annual interest expense. Higher volume alone would leave an earnings gap. The rebased figures are a diagnostic. [MarketScreener, Projected Income Statement, FY2028 EBIT and interest rows](https://www.marketscreener.com/quote/stock/BLOOM-ENERGY-CORPORATION-45031987/finances/)

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $55.68 | $44.83 | $44.61 | $52.02 |
| B | $126.77 | $93.63 | $94.06 | $116.34 |
| C | $23.96 | $21.01 | $20.90 | $30.74 |
| D | $18.64 | $16.69 | $16.88 | $24.58 |
| E | $20.36 | $17.66 | $17.95 | $26.34 |
| F | $13.78 | $12.52 | $12.63 | $23.65 |
| G | $0.00 | $0.00 | $0.00 | $0.00 |
| H | $11.31 | $10.61 | $10.45 | $31.78 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F3 | F | 0.05 → 0.05 | $13.71 → $13.72 |
| F1 | A | 0.35 → 0.35 | $52.80 → $49.82 |
| F1 | B | 0.20 → 0.20 | $112.07 → $108.26 |
| F1 | C | 0.15 → 0.15 | $23.11 → $22.42 |
| F1 | D | 0.10 → 0.10 | $18.27 → $17.67 |
| F1 | E | 0.10 → 0.10 | $19.87 → $18.93 |
| F1 | F | 0.05 → 0.05 | $13.72 → $13.15 |
| F10 | A | 0.35 → 0.35 | $49.82 → $49.74 |
| F10 | B | 0.20 → 0.20 | $108.26 → $108.21 |
| F10 | C | 0.15 → 0.15 | $22.42 → $22.36 |
| F10 | D | 0.10 → 0.10 | $17.67 → $17.60 |
| F10 | E | 0.10 → 0.10 | $18.93 → $18.89 |
| F10 | F | 0.05 → 0.05 | $13.15 → $13.11 |
| F2 | A | 0.35 → 0.30 | $49.74 → $49.74 |
| F2 | H | 0.00 → 0.05 | — → $10.93 |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Recurring Bridge | 0.30 | $49.74 |
| B | Permanent Microgrids | 0.20 | $108.21 |
| C | Grid Catches Up | 0.15 | $22.36 |
| D | Gas Permits Tighten | 0.10 | $17.60 |
| E | Compute Efficiency Wins | 0.10 | $18.89 |
| F | Fleet Reliability Breaks | 0.05 | $13.11 |
| G | Creditor Restructuring | 0.05 | $0.00 |
| H | Fuel Cell Price War | 0.05 | $10.93 |

**Weighted fair value is $44.77 per share.** Probabilities sum to 1.00. The printed prices and probabilities give $44.7690 before rounding, and the unrounded schedules give $44.7673.

```json
[
  {"name": "Recurring Bridge", "probability": 0.30, "fair_value": 49.74},
  {"name": "Permanent Microgrids", "probability": 0.20, "fair_value": 108.21},
  {"name": "Grid Catches Up", "probability": 0.15, "fair_value": 22.36},
  {"name": "Gas Permits Tighten", "probability": 0.10, "fair_value": 17.60},
  {"name": "Compute Efficiency Wins", "probability": 0.10, "fair_value": 18.89},
  {"name": "Fleet Reliability Breaks", "probability": 0.05, "fair_value": 13.11},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00},
  {"name": "Fuel Cell Price War", "probability": 0.05, "fair_value": 10.93}
]
```