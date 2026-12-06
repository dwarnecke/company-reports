## Findings

The corrected probability-weighted fair value of NVIDIA common stock is **$127.58 per share as of December 4, 2026**. The largest revision was incorporating NVIDIA’s fiscal 2028 shipment outlook where the outcome’s operating assumptions support it. The audit also corrected fixed-note interest, reserved the dividend payable to December 2 holders, included the pending Hugging Face purchase, and moved the assumed recovery date in the restructuring case. The six probabilities remain at 40%, 30%, 15%, 10%, 4% and 1%.

All source retrievals below were on December 4, 2026. Financial amounts are in billions of U.S. dollars unless marked per share or otherwise specified. Reported figures come from the cited sources. Forecasts, recoveries, and market shares are judgments. Reconciliations and valuations are derived.

### Independent reconstruction

I rebuilt each outcome from the original driver inputs and re-entered the opening balances, coupon tranches, fiscal calendar and guidance from primary sources. This reproduced all six original per-share values to the cent before corrections. Repeated decimal multiplication discounted $121 due in two years at 10% to exactly $100. The latest published nominal Treasury 10-year par yield was **5.08%**, dated December 3 and published December 4. The December 1 trailing-12-month adjusted-payout implied equity premium was **4.62%**. The exact sum is **0.0970**. The terminal growth rate is **3.50%**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 3 row and publication notice](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, December 1 adjusted-payout series](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

The October balance sheet supports **$32.371** of debt and **$141.109** of invested capital on the model’s operating classification, giving `L = 32.371 / 141.109 = 22.94042%`. The independent capital bridge starts with $266.666 of book equity and $32.371 of debt and deducts $157.928 of nonoperating assets at book. The latest available diluted-share proxy is **24.186 billion**, the October quarter weighted average on Nasdaq-listed common stock. The exact December 4 diluted count cannot be established from the available disclosures. I kept the latest reported proxy and the model’s constant-share policy. [NVIDIA, November 17 Form 8-K, Exhibits 99.1 and 99.3, income statement and balance sheet](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/0001045810-26-000088-index.htm)

Adding the latest nine months to fiscal 2026 and subtracting the comparable nine months gives trailing revenue **$361.808**, operating income **$239.090**, reported net income **$226.257**, SBC **$7.675**, D&A **$4.190**, and cash capex **$10.140**. Trailing net gains on equity securities were **$30.966**. The model expenses SBC and removes gains and earnings on the investment portfolio from normalized income. NVIDIA itself began retaining SBC in its non-GAAP results in fiscal 2027. Its reported free cash flow starts with operating cash flow and therefore has a different SBC treatment from this valuation’s owner cash flow. [NVIDIA, FY2026 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), [NVIDIA, November 17 earnings release, statements of income and cash flows and GAAP reconciliation](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx), [NVIDIA, Q3 CFO Commentary, Non-GAAP Measures](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

The latest reported quarter’s $115.844 annualizes to **$463.376** at four quarters. The guided fourth quarter’s $130 midpoint over 98 days annualizes to **$484.184** on a 365-day basis. Period 1 includes **$76.939** from the 58 days remaining in that quarter at December 4, followed by 307 days of FY2028. The earlier 40 days enter the opening asset bridge. On the original assumptions, that interval generates $27.634 in normalized income and $19.054 in owner cash before an estimated $9.724 of repurchases. Daily proration and interim repurchases are estimates. The November release supplies the quarterly sales, margin, expense and tax anchors, and the subsequent call supplies the FY2028 outlook applied below. [NVIDIA, Q3 CFO Commentary, Balance Sheet and Cash Flow and Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm), [NVIDIA, November 17 earnings call, pp. 3 and 7–8](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf#page=3)

### Outcomes and barriers

- **A and B are distinct.** Both have customers able to fund deployments. A retains a paid premium on complex production workloads and integrated systems. In B, customers can move enough production workloads to alternative software and processors to erode that premium and NVIDIA’s share. AWS announced both NVIDIA Rubin instances and its own Trainium inference hardware at re:Invent. Anthropic has also committed to multiple gigawatts of TPU capacity while continuing to use NVIDIA and other platforms. The announcements establish genuine alternatives and continuing demand for NVIDIA. They do not quantify how much production can move at comparable lifecycle cost. The 40% and 30% judgments survive that test. [Amazon, AWS re:Invent 2026, Build agents at scale](https://www.aboutamazon.com/news/aws/aws-re-invent-2026-ai-news-updates), [Amazon, TorchNeuron portability announcement](https://www.aboutamazon.com/news/innovation-at-amazon/torchneuron-pytorch-aws-trainium-chips-ai), [Anthropic, Google and Broadcom compute partnership, April 6](https://www.anthropic.com/news/google-broadcom-partnership-compute)
- **C requires a lasting funding or end-customer payback shortfall.** CoreWeave reported $9.837 of liquidity including available facilities, substantial capital needs and dependence on external fundraising. Its November outlook also raised the low end of annual capex guidance to $37. Those disclosures support both funding fragility and ongoing deployment. All five operating paths already include a P3 inventory cycle. The 12% broad reduction and 27% exposed-cohort reduction produce a 22.5% cut to modeled Data Center units at the 70% exposure weight. The calibration is drawn from prior semiconductor and GPU contractions. The historical analogy supplies a stress depth, with limited evidence on the timing or elasticity of an AI equipment downturn. [CoreWeave, September Form 10-Q, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave, Q3 earnings release, Business Outlook](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm), [Research cycles table and source notes](/C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261204T205447Z-704e/workings/01-research-cycles.md)
- **D requires an enforceable and durable loss of access beyond the baseline.** The November remote-access rule reaches qualifying use of certain offshore capacity, and the December 3 hearing establishes active scrutiny. The December 4 late-filing notice confirms material control weaknesses and a review of some Taiwan shipments. It withdraws reliance on certain conclusions about control effectiveness, says the weaknesses caused no misstatement in previously issued consolidated financial statements, and points back to the November results. It supplies neither a replacement set of accounts nor a quantified restriction or penalty. I kept the financial base provisional and retained D at 10%. The shipment review now directly informs the existing access-loss trigger. A later licensing restriction, material receivable impairment, or enforceable penalty could settle part of that uncertainty. [BIS, Remote Access Rule, November 16 release and December 1 FAQ](https://media.bis.gov/press-release/bis-issues-rule-addressing-remote-access-american-super-intelligence-technology), [U.S. Senate Banking Committee, December 3 export-control hearing and testimony](https://www.banking.senate.gov/hearings/protecting-americas-ai-advantage-oversight-of-us-export-controls), [NVIDIA, December 4 Form 12b-25, Parts III–IV](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000095/q3fy27nt10-q.htm)
- **E requires a multiyear physical delivery interruption.** NVIDIA’s dependence on outsourced leading-edge capacity and the time needed to qualify alternatives create this exposure. TSMC’s operating results and expanding manufacturing footprint are evidence against giving a sustained loss the same weight as ordinary production delays. Its expansion is not a published one-for-one replacement plan for NVIDIA systems. The 4% remains a judgment. [NVIDIA, FY2026 Form 10-K, Item 1A, manufacturing and supply risks](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), [TSMC, Q3 2026 earnings call, manufacturing footprint and node mix](https://investor.tsmc.com/english/quarterly-results/2026/q3)
- **F requires a funding failure at NVIDIA.** I tested creditor recovery ahead of E, D and C so that a linked series of defaults enters the restructuring case once. There is evidence of large contingent exposures and fixed supplier obligations. The phase-in of guarantees, assignment and remedies, upfront liquidity, and cash generation make actual default remote. A shortfall in customer financing can therefore produce C without producing F. China reopening, an ordinary board transition, and an edge or robotics acceleration continue to affect the relevant operating cases through the existing possibilities. The evidence did not establish a different probability for the separate default case. [NVIDIA, Q3 CFO Commentary, Commitments, Additional Commitments and Guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm), [SB Energy, amended Form S-1, NVIDIA Residual Value Guaranties, pp. 205–206](https://www.sec.gov/Archives/edgar/data/2133037/000162828026062846/sbenergy-sx1a2.htm)

**The barriers support different terminal returns.** M1, CUDA software and production workflows, protects paid migration costs and continuity. M2, systems and fabric integration, protects useful throughput and the amount of hardware sold into a cluster. Both exist today and are outcome-dependent. Oracle’s rollout verifies customer adoption and shows how a hyperscaler can substitute its own scale-out fabric. NVIDIA and Cerebras now plan a combined inference system in which NVIDIA handles prompt processing and Cerebras handles generation. This gives NVIDIA a route to retain some workload value and customers a route to buy fewer NVIDIA components per workload. Both facts fit the existing A/B split. Reserved supply M3 lasts through contracted generations. RTX integration M4 protects some graphics sales but is too small to carry company-wide excess returns. M5 gives enforceable exclusivity at specific energized sites subject to contractual conditions and counterparty quality. It cannot carry the company-wide return by itself. [Oracle, OCI Vera Rubin and Vera CPU availability, infrastructure and networking](https://blogs.oracle.com/cloud-infrastructure/nvidia-vera-rubin-vera-cpus-oci), [NVIDIA and Cerebras, December 1 collaboration, reference design](https://nvidianews.nvidia.com/news/cerebras-and-nvidia-collaborate-to-accelerate-agentic-inference), [SB Energy, amended Form S-1, PORTS-Pike Leases and NVIDIA Residual Value Guaranties](https://www.sec.gov/Archives/edgar/data/2133037/000162828026062846/sbenergy-sx1a2.htm)

I re-derived Cisco’s FY2026 **20.75%** book operating-return benchmark from $15.368 in operating income, the reported $2.742 of tax on $16.009 of pre-tax income, and average operating capital of $61.363. It supplies a mature integrated-platform reference for A’s **17%**, C’s **14%** and D’s **13%** returns on new capital. The discounts reflect lower scale or narrower access in C and D. Cisco’s mix and book capital make the comparison approximate. NVIDIA’s own modeled book returns of **189.8%** in FY2025 and **173.1%** in FY2026 include the effects of exceptional growth, expensed R&D and a fabless balance sheet. B and E use **9.70%**, with positive margins supported by their own prices and costs. [Cisco, FY2026 Form 10-K, Item 8, consolidated statements and income-tax note](https://www.sec.gov/Archives/edgar/data/858877/000085887726000132/csco-20260725.htm), [NVIDIA, FY2026 Form 10-K, Items 7–8](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

### Economics, fade and terminal checks

The audited model retains the Compute, Networking, other Compute and Graphics revenue drivers, with R&D and SG&A applied separately from direct costs. Mature Data Center vendor proceeds per deployed MW are $18 million in A and $15 million in B–E. Direct cost including provisions is about $6.05 million, $7.41 million, $6.03 million, $6.95 million and $6.90 million, respectively. Those are model inputs inferred from product mix, supplier costs and price pressure. HIVE’s disclosed $165 million for 2,303 GB200 GPUs and associated cluster equipment supports the order of magnitude of system costs but does not isolate NVIDIA’s invoices. AWS’s own silicon and Oracle’s fabric support price and attach pressure, while the alternatives’ capacity and unit economics remain incomplete. The case-specific P10 operating margins remain **54.94%, 36.90%, 46.21%, 39.65% and 39.53%**. [HIVE, October 27 Form 8-K Exhibit 99.1, equipment and customer contract](https://www.sec.gov/Archives/edgar/data/1720424/000106299326005585/exhibit99-1.htm), [NVIDIA, Mission Control Administration Guide, GB200 rack power](https://docs.nvidia.com/mission-control/docs/systems-administration-guide/2.0.0/prs/faq.html), [Oracle, OCI Vera Rubin, Acceleron networking](https://blogs.oracle.com/cloud-infrastructure/nvidia-vera-rubin-vera-cpus-oci)

Receivables, inventory, payables, other working capital and investment were independently rolled. October’s $81.033 of receivables, 64 days sales outstanding, and $39.724 of inventory support considerable near-term cash use. The cycle releases some working capital as sales fall while higher inventory days and provisions slow that release. The margin recovery in C and E comes from the decline in excess-inventory and transition charges and better absorption of operating costs. Cash claims remain separate from recoverable support assets. The current disclosures give gross exposure and selected terms. They do not settle the precise overlap between inventory provisions, supplier claims and the eventual cash settlements, so those modeled loss amounts remain judgments. Model capex and D&A at maturity run about 2.8%–3.2% and 2.5%–3.0% of sales. The operating lease liability offsets its operating right-of-use asset. The owner backstop and the borrowing fraction are valuation conventions. All explicit going-concern owner cash flows are positive, including E at the trough. [NVIDIA, Q3 CFO Commentary, Commitments and Balance Sheet and Cash Flow](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm), [NVIDIA, Q3 Supplemental Financial Information, Financial Statement Components](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm)

The P10 sales growth rates are **4.474%, 4.304%, 3.773%, 4.198% and 3.736%**. Each is within one percentage point of `g`. Holding P5 operating margin, capex, D&A and working-capital ratios from P6 raises value in A–D and cuts it in E, where it blocks part of the assumed recovery. P10 explicit net investment is $18.36, $11.44, $7.67, $9.34 and $9.19. The implied year-over-year NOPAT gain per dollar of incremental capital in that final explicit year is roughly **$0.81, $0.34, $0.75, $0.42 and $0.48**. The terminal formula requires materially more reinvestment in every case. That is the economic cost of moving to the prescribed mature returns rather than extrapolating unusually high explicit-year capital productivity. For example, A’s terminal debt draw is about $22.75. Growing that draw at 3.5% would imply a steady-state opening debt base of about $650, well above A’s modeled $94.43 at P10. This exposes a limitation of capitalizing terminal equity cash flow with first-terminal-year interest under the prescribed method. The no-new-borrowing sensitivity shows the value impact of removing that funding assumption.

| ID | P5 model / research | P10 model / research | P5 / P10 gap |
|---|---:|---:|---:|
| A | 677.78 / 690 | 1,058.95 / 1,100 | −1.8% / −3.7% |
| B | 470.99 / 480 | 550.60 / 570 | −1.9% / −3.4% |
| C | 373.89 / 380 | 491.17 / 510 | −1.6% / −3.7% |
| D | 394.24 / 400 | 403.76 / 420 | −1.4% / −3.9% |
| E | 247.47 / 250 | 453.05 / 470 | −1.0% / −3.6% |

The phased capacity reduction from the original research sizes explains most of the P10 differences. The prior model’s lower funded capacity reflects power availability and server-life evidence. The FY2028 shipment correction falls away by P5. [PJM and Charles River Associates, November 2 data-center forecast review, slides 14–15 and 28](https://www.pjm.com/-/media/DotCom/committees-groups/subcommittees/las/2026/20261102/20261102-item-03---charles-river-associates-review-of-data-center-forecast.pdf), [Microsoft, FY2026 Form 10-K, Note 1, server and network useful lives](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm)

### Outside views

I completed the independent reconstruction and challenge before consulting forecasts or analyst values. I ranked issuer and counterparty filings first for reported balances and executed obligations, followed by dated company and regulator disclosures for operating developments. Original named-analyst reports ranked next for their authors’ forecasts, then forecast aggregators. Secondary coverage with an unreleased broker note and AI-generated forecasts had lower evidentiary weight.

- **Argus, November 11, original equity research.** Its discussion of 70% FY2028 growth pointed back to management’s August guidance and identified an omission in the model. The November call supersedes that guidance at approximately 75%, off a higher base. Argus’s fiscal-year adjusted EPS and market valuation use a different earnings basis and horizon, and its note supplies no comparable DCF rate or share roll. The correction uses the company’s disclosure and the paths’ own operating assumptions. [Argus Market Update, pp. 3–5, NVIDIA](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261111&feedID=1463&versionTag=48835MU), [NVIDIA, August 26 call, FY2028 outlook](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf), [NVIDIA, November 17 call, pp. 3 and 7–8](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf#page=7)
- **Morningstar, November 23, original named-analyst DCF.** The report retains a $250 fair value set November 12. The November 17 technical appendix uses free cash flow to the firm at **10.9% WACC**, a fade with **8%** earnings-before-interest growth and **30%** reinvestment, and perpetuity in year **20**. It publishes about 24 billion diluted shares at valuation and a falling forecast share count. Its published DCF equity bridge gives $5,534.343, or **$228.82** using this run’s stated share count. That mechanical division does not reconcile to the published $250 or address the date, cash-flow, financing, fade, or probability differences. Its $8.468 debt and $62.556 cash and equivalents in the appendix are the annual-date figures. For this run the later October release gives $32.371 of debt and $53.512 of cash plus marketable debt securities before adjustments. The appendix also takes a $105 deduction in other adjustments. The counterparty filing supports a phased contingent residual guarantee, with meaningful remedies, so the run prices potential cash calls through the outcomes. The remaining valuation difference provides no basis to import the outside forecast or assign its wide-moat view to B and E. [Morningstar Equity Analyst Report, November 23, pp. 1, 15–16 and 20](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/202597.pdf?_t=1794240037), [NVIDIA, October 25 balance sheet, November 17 Exhibit 99.1](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx), [SB Energy, amended Form S-1, pp. 205–206](https://www.sec.gov/Archives/edgar/data/2133037/000162828026062846/sbenergy-sx1a2.htm)
- **UBS, November 16, secondary coverage of sell-side work.** The available article discloses AI assistance and editorial review. It reports $885 of calendar 2028 sales and a $240 target based on 12 times $20.01 calendar 2028 EPS. This is a calendar-year earnings multiple, with no comparable discount rate, annual owner cash flows or diluted-share roll in the article. The specific Singapore and Malaysia concern belongs under D’s existing access-loss trigger. The primary rule targets defined access and conduct. It does not establish the wholesale geographic loss suggested by the secondary account’s worst case. [Investing.com, November 16 report on UBS, methodology and regional discussion](https://www.investing.com/news/analyst-ratings/ubs-cuts-nvidia-stock-price-target-to-240-on-2028-revenue-concerns-93CH-5028877), [BIS, EAR Part 744, advanced computing remote-access provisions](https://www.bis.gov/regulations/ear/744)
- **MarketScreener, data aggregator.** The forecast income statements yield a materially higher P2 revenue path after calendar rebasing. The published consensus offers no separate operating units or executable customer commitments to settle the difference. Its estimates of cash capex use an undisclosed contributor mix. The verified $4.422 latest quarter of property, equipment and intangible purchases, and the issuer’s $6 of remaining-FY2027 capex commitments, support the model’s higher near-term investment intensity. **PricedIn**, by comparison, identifies seven AI forecasters and reports $1,020 of FY2029 revenue with adjusted EPS. Its FY2029 figure lacks primary support for additional shipments and does not enter the consensus bridge. [MarketScreener, Projected Income Statement and Cash Flow Forecast](https://www.marketscreener.com/quote/stock/NVIDIA-CORPORATION-57355629/finances/), [NVIDIA, November 17 earnings release, cash-flow statement](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx), [NVIDIA, Q3 CFO Commentary, Commitments](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm), [PricedIn, November 22 cutoff and forecast methodology](https://pricedin.markets/nvda/fq4-2027/forecast/)

## Corrections

**F1 · Fixed-note interest.** The original repriced the entire opening debt balance in P2. The July filings report $33.5 of note face value, including $1.0 repaid during Q3. The remaining **$32.5** has a derived annual coupon of **$1.41925**, and the first $4.75 of remaining notes mature in calendar 2028, during P2. I charge the actual coupon on each tranche still outstanding at the period opening and use case-specific rates for incremental debt and debt rolled after maturity. This uses the same annual opening-balance convention as the model. It also preserves the actual coupons in all four sensitivity runs. [NVIDIA, July Form 10-Q, Note 9, Debt](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), [NVIDIA, Q3 CFO Commentary, note repayment](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

**F2 · Published weighted result.** The prior result of $125.94 rounded the sum of unrounded outcome values. Multiplying the prior printed values by their probabilities gives **$125.946600**, or **$125.95**. I use the printed-value convention throughout the findings bridge and the final result.

**F3 · Restructuring timing.** SB Energy’s filing schedules the last ready-for-service milestone for the first nine covered buildings in 2031. Each guarantee becomes effective by phase, and a tenant insolvency or uncured payment default triggers NVIDIA’s remedies. NVIDIA can take or assign a lease, seek reletting or sale, and defer the remedy election for up to a year. Those rights make December 2032, P6, a better point estimate for a final common recovery involving near-full exposure than December 2030. The contractual dates do not set the date of an actual NVIDIA insolvency. The severe conditional waterfall retains $265.0 of realizations against $285.5 of claims and costs. The **−$20.5** residual changes from **−$0.59** to **−$0.49** per share before flooring. The revised operating path is a phased crystallization of tenant guarantees and supplier claims during lost sell-through, followed by failed NVIDIA refinancing and a creditor-led resolution. It is resolved by actual covered-building activation and defaults, NVIDIA’s payment default or distressed exchange, and the court or contractual recovery determination. [SB Energy, amended Form S-1, contracted capacity table and pp. 205–206](https://www.sec.gov/Archives/edgar/data/2133037/000162828026062846/sbenergy-sx1a2.htm), [NVIDIA, Q3 CFO Commentary, guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm), [Nortel, FY2010 Form 10-K, creditor protection and asset sales](https://www.sec.gov/Archives/edgar/data/72911/000119312511056204/d10k.htm)

**F4 · Declared dividend.** NVIDIA declared $0.25 a share payable December 23 to holders of record December 2. The shares were already ex-dividend on the valuation date. Using the latest disclosed 24.106 billion quarterly basic shares as a proxy for entitled shares gives **$6.0265** of committed cash. I deduct that from the opening excess asset amount, giving **$122.410** in A–E. This is a nonoperating payable already committed to earlier holders. The original haircuts on investments still apply. The remaining uncertainty is the exact record-date share count and the amounts ultimately recoverable on the investment portfolio. [NVIDIA, November 17 earnings release, dividend declaration and weighted-average basic shares](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx), [CIBC, NVIDIA underlying-share dividend notice, ex-date](https://cdr.cibc.com/documents/corporate-actions/2367/en/nvda-dividend-prelim.pdf#page=1), [NVIDIA, Supplemental Financial Information, securities values and lockups](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm)

**F5 · FY2028 shipment outlook.** The FY2027 base is $293.681 reported through October plus $130 guided for Q4. At 75% growth, that implies **$741.442** in FY2028, compared with **$643.000** in the previous full-year A build. I increase forecast FY2028 Data Center shipments 16.34% in the portion of P1 after FY2027 for A, B and E. The increase is the $98.442 gap divided by A’s original $602.300 Data Center sales. This preserves the differences between the cases. C assumes earlier funded-order losses, and D assumes earlier incremental access losses beyond the current rules. E retains its sharp physical delivery break in P2. In A and B, the subsequent carry adds about 9.4% to Data Center volume in P2–P3 and 3.1% in P4. The P2 carry uses the full incremental rate for the 57 remaining FY2028 days and half the rate for the following 309 days. The later taper is judgment. NVIDIA’s $203 of supply and capacity commitments for FY2028 and $92 for FY2029 support a near-term increase with a more cautious carry. The forecast retains the P3 cycle and uses existing unit costs and product mix. A’s P1 blended gross margin is about 72.4%, within the FY2028 call’s 72%–73% range and inclusive of the weaker Q4 FY2027 stub. [NVIDIA, November 17 call, pp. 3 and 7–8, FY2028 outlook](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf#page=7), [NVIDIA, Q3 CFO Commentary, future supply commitments by fiscal year](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

**F6 · Hugging Face consideration.** The September 8-K discloses an approximately **$11.9** purchase price payable to stockholders and an expected first-half 2027 closing, subject to approvals. The original reinvestment inputs cover recurring partner support and operating assets but contain no separate closing payment for this deal. I treat the $11.9 as a P1 cash-equivalent operating acquisition in A–E and add the acquired amount to operating assets pending a purchase-price allocation. Applying `L` adds **$2.730** of P1 borrowing and reduces P1 owner cash flow by **$9.170**. The filing gives up to $1.0 of equity retention awards without a vesting schedule. The forecast’s ongoing SBC expense remains in operating costs. The value and timing of commercial benefits and the cash versus equity mix of the stockholder consideration are uncertain. I use the purchase price as an owner cost under the constant-share convention and retain the existing software operating assumptions. The filing’s commitment to keep the platform open also limits the case for a new exclusivity moat. [NVIDIA, September 3 Form 8-K, Item 8.01, purchase consideration, timetable and open-platform commitment](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm)

### Revised operating and cash-flow schedules

Periods end on December 4 of the corresponding year, beginning in 2027. The first table contains the periods with revised revenue and operating cost inputs. COGS, R&D and SG&A are shown in that order.

| ID / P | Compute / Network / Other Compute / Graphics | Sales | COGS / R&D / SG&A | EBIT | Capex / D&A | Working-capital use |
|---|---:|---:|---:|---:|---:|---:|
| A/1 | 539.49 / 110.50 / 6.74 / 32.34 | 689.06 | 190.04 / 49.95 / 12.26 | 436.81 | 28.94 / 7.92 | 26.85 |
| A/2 | 564.49 / 117.44 / 5.80 / 29.05 | 716.78 | 198.43 / 56.63 / 13.62 | 448.11 | 31.54 / 10.75 | 3.64 |
| A/3 | 417.27 / 88.17 / 5.70 / 19.77 | 530.91 | 163.27 / 46.72 / 12.21 | 308.72 | 22.30 / 9.56 | −12.42 |
| A/4 | 524.73 / 112.59 / 6.27 / 28.42 | 672.02 | 196.91 / 55.11 / 13.44 | 406.56 | 26.88 / 14.11 | 4.68 |
| B/1 | 510.52 / 104.57 / 6.46 / 31.63 | 653.18 | 185.75 / 49.06 / 12.19 | 406.18 | 27.43 / 7.51 | 23.29 |
| B/2 | 512.58 / 102.11 / 5.30 / 27.40 | 647.39 | 199.06 / 55.03 / 13.60 | 379.71 | 27.84 / 9.71 | 6.14 |
| B/3 | 341.07 / 66.04 / 5.20 / 18.58 | 430.90 | 157.29 / 45.24 / 11.63 | 216.73 | 17.67 / 7.76 | −16.89 |
| B/4 | 384.16 / 72.27 / 5.83 / 25.62 | 487.88 | 189.45 / 52.20 / 13.66 | 232.57 | 18.54 / 10.25 | 1.22 |
| E/1 | 498.20 / 102.04 / 6.22 / 31.02 | 637.48 | 184.99 / 49.55 / 13.01 | 389.92 | 26.77 / 7.33 | 23.46 |

P1 other reinvestment including Hugging Face is **$24.22, $23.46, $19.74, $21.28 and $22.13** in A–E. Other reinvestment from the revised sales and minimum cash balances is $8.58, $5.08 and $10.97 in A/2–4 and $6.88, $4.44 and $8.20 in B/2–4. E/2 has $10.12 of other reinvestment after the change in the prior year’s operating cash balance. Net investment below includes capex less D&A, working-capital use and other reinvestment. Owner cash flow is normalized net income less net investment plus net borrowing. Operating capital equals debt plus operating equity before rounding in all 50 rows.

| ID / P | Interest | Tax | Net income | Net investment | Net borrowing | Owner cash flow | PV | Operating capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A/1 | 1.42 | 75.20 | 360.19 | 72.08 | 16.54 | 304.64 | 277.70 | 221.77 | 48.91 | 172.87 |
| A/2 | 2.33 | 79.27 | 366.51 | 33.01 | 7.57 | 341.07 | 283.42 | 254.78 | 56.48 | 198.30 |
| A/3 | 2.84 | 55.93 | 249.95 | 5.40 | 1.24 | 245.79 | 186.18 | 258.19 | 57.72 | 200.47 |
| A/4 | 2.94 | 75.88 | 327.74 | 28.42 | 6.52 | 305.84 | 211.19 | 285.60 | 64.24 | 221.37 |
| A/5 | 3.34 | 77.42 | 325.80 | 10.85 | 2.49 | 317.44 | 199.81 | 296.45 | 66.73 | 229.72 |
| A/6 | 3.56 | 89.35 | 366.52 | 32.45 | 7.44 | 341.51 | 195.96 | 328.90 | 74.17 | 254.73 |
| A/7 | 3.97 | 100.98 | 403.93 | 29.32 | 6.73 | 381.33 | 199.46 | 358.23 | 80.90 | 277.33 |
| A/8 | 4.37 | 108.99 | 435.96 | 23.06 | 5.29 | 418.19 | 199.40 | 381.29 | 86.19 | 295.10 |
| A/9 | 4.66 | 111.67 | 446.69 | 17.57 | 4.03 | 433.15 | 188.27 | 398.86 | 90.22 | 308.64 |
| A/10 | 4.88 | 115.37 | 461.49 | 18.36 | 4.21 | 447.34 | 177.25 | 417.22 | 94.43 | 322.79 |
| B/1 | 1.42 | 69.90 | 334.85 | 66.67 | 15.29 | 283.48 | 258.41 | 216.36 | 47.67 | 168.69 |
| B/2 | 2.32 | 67.09 | 310.29 | 31.15 | 7.15 | 286.29 | 237.90 | 247.51 | 54.81 | 192.69 |
| B/3 | 2.85 | 39.09 | 174.78 | −2.54 | −0.58 | 176.74 | 133.88 | 241.96 | 54.23 | 187.73 |
| B/4 | 2.87 | 43.18 | 186.51 | 17.71 | 4.06 | 172.86 | 119.36 | 257.67 | 58.29 | 199.38 |
| B/5 | 3.16 | 40.96 | 172.37 | −1.13 | −0.26 | 173.24 | 109.05 | 256.54 | 58.03 | 198.51 |
| B/6 | 3.25 | 41.82 | 171.55 | 16.29 | 3.74 | 159.00 | 91.23 | 272.83 | 61.77 | 211.06 |
| B/7 | 3.47 | 42.61 | 170.42 | 13.01 | 2.99 | 160.39 | 83.90 | 285.84 | 64.75 | 221.09 |
| B/8 | 3.68 | 41.63 | 166.52 | 9.86 | 2.26 | 158.92 | 75.78 | 295.70 | 67.01 | 228.69 |
| B/9 | 3.82 | 38.92 | 155.69 | 3.53 | 0.81 | 152.97 | 66.49 | 299.23 | 67.82 | 231.41 |
| B/10 | 3.86 | 39.86 | 159.45 | 11.44 | 2.62 | 150.63 | 59.68 | 310.67 | 70.45 | 240.22 |
| C/1 | 1.42 | 52.61 | 252.20 | 42.35 | 9.71 | 219.56 | 200.15 | 192.03 | 42.09 | 149.95 |
| C/2 | 2.08 | 45.45 | 210.34 | 32.97 | 7.56 | 184.93 | 153.68 | 221.00 | 49.65 | 171.35 |
| C/3 | 2.75 | 20.08 | 89.91 | 13.08 | 3.00 | 79.83 | 60.47 | 218.08 | 52.65 | 165.43 |
| C/4 | 3.04 | 27.64 | 119.37 | 21.83 | 5.01 | 102.54 | 70.81 | 226.92 | 57.66 | 169.26 |
| C/5 | 3.44 | 32.90 | 138.45 | −2.90 | −0.67 | 140.68 | 88.55 | 218.02 | 56.99 | 161.02 |
| C/6 | 3.54 | 36.85 | 151.14 | 6.42 | 1.47 | 146.19 | 83.89 | 222.43 | 58.46 | 163.97 |
| C/7 | 3.64 | 40.62 | 162.47 | 5.98 | 1.37 | 157.86 | 82.57 | 228.42 | 59.84 | 168.58 |
| C/8 | 3.81 | 42.48 | 169.90 | 6.67 | 1.53 | 164.76 | 78.56 | 235.09 | 61.37 | 173.72 |
| C/9 | 3.91 | 43.18 | 172.71 | 6.14 | 1.41 | 167.98 | 73.01 | 241.23 | 62.78 | 178.45 |
| C/10 | 4.01 | 44.59 | 178.36 | 7.67 | 1.76 | 172.45 | 68.33 | 248.90 | 64.54 | 184.36 |
| D/1 | 1.42 | 56.80 | 272.20 | 47.63 | 10.93 | 235.49 | 214.67 | 197.32 | 43.30 | 154.02 |
| D/2 | 2.14 | 47.82 | 221.30 | 34.88 | 8.00 | 194.42 | 161.56 | 229.20 | 51.30 | 177.90 |
| D/3 | 2.81 | 22.64 | 101.35 | 16.12 | 3.70 | 88.93 | 67.36 | 230.32 | 55.00 | 175.32 |
| D/4 | 3.13 | 30.25 | 130.66 | 24.96 | 5.73 | 111.42 | 76.94 | 248.28 | 60.72 | 187.56 |
| D/5 | 3.57 | 31.53 | 132.70 | −1.39 | −0.32 | 133.77 | 84.20 | 243.89 | 60.40 | 183.48 |
| D/6 | 3.69 | 32.46 | 133.15 | 4.16 | 0.96 | 129.94 | 74.56 | 248.05 | 61.36 | 186.69 |
| D/7 | 3.75 | 33.36 | 133.44 | 5.87 | 1.35 | 128.92 | 67.43 | 253.92 | 62.71 | 191.21 |
| D/8 | 3.90 | 32.89 | 131.55 | 4.47 | 1.03 | 128.10 | 61.08 | 258.39 | 63.73 | 194.66 |
| D/9 | 3.97 | 30.25 | 121.02 | 1.23 | 0.28 | 120.07 | 52.19 | 259.62 | 64.01 | 195.61 |
| D/10 | 3.99 | 31.22 | 124.88 | 9.34 | 2.14 | 117.68 | 46.63 | 268.96 | 66.16 | 202.81 |
| E/1 | 1.42 | 67.09 | 321.41 | 65.03 | 14.92 | 271.30 | 247.31 | 214.72 | 47.29 | 167.43 |
| E/2 | 2.52 | 22.14 | 102.67 | 3.33 | 0.76 | 100.11 | 83.19 | 213.05 | 48.05 | 165.00 |
| E/3 | 2.76 | 6.65 | 29.96 | 21.85 | 5.01 | 13.12 | 9.94 | 215.90 | 53.07 | 162.83 |
| E/4 | 3.24 | 11.95 | 51.62 | 30.90 | 7.09 | 27.80 | 19.20 | 237.80 | 60.16 | 177.65 |
| E/5 | 3.83 | 15.64 | 65.80 | 12.80 | 2.94 | 55.94 | 35.21 | 245.60 | 63.09 | 182.51 |
| E/6 | 4.23 | 21.44 | 87.93 | 17.19 | 3.94 | 74.69 | 42.86 | 261.79 | 67.03 | 194.76 |
| E/7 | 4.52 | 27.29 | 109.15 | 14.54 | 3.34 | 97.94 | 51.23 | 276.33 | 70.37 | 205.96 |
| E/8 | 4.86 | 32.02 | 128.08 | 14.68 | 3.37 | 116.76 | 55.67 | 291.02 | 73.74 | 217.28 |
| E/9 | 5.11 | 33.71 | 134.83 | 10.92 | 2.51 | 126.42 | 54.95 | 301.94 | 76.24 | 225.69 |
| E/10 | 5.30 | 34.76 | 139.05 | 9.19 | 2.11 | 131.97 | 52.29 | 311.13 | 78.35 | 232.77 |

| ID | Terminal interest | NOPAT | `R` | Reinvested NOPAT | Net investment | Terminal net income | Terminal owner cash flow | Terminal value | Explicit PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 5.13 | 481.68 | 17.00% | 20.59% | 99.17 | 477.58 | 401.16 | 6,470.27 | 2,118.64 | 2,563.63 |
| B | 4.06 | 168.23 | 9.70% | 36.08% | 60.70 | 164.98 | 118.21 | 1,906.58 | 1,235.68 | 755.42 |
| C | 4.20 | 187.92 | 14.00% | 25.00% | 46.98 | 184.56 | 148.36 | 2,392.88 | 960.01 | 948.10 |
| D | 4.20 | 132.55 | 13.00% | 26.92% | 35.69 | 129.20 | 101.70 | 1,640.24 | 906.62 | 649.89 |
| E | 5.55 | 148.30 | 9.70% | 36.08% | 53.51 | 143.86 | 102.63 | 1,655.30 | 651.84 | 655.86 |

Terminal investment was checked as `g / R × terminal NOPAT` in every case. The two present values plus $122.410 of excess assets, divided by 24.186 billion shares, give the five positive going-concern values. F uses the P6 creditor waterfall alone. The recomputation checks annual revenue and cash-flow totals, operating balance sheets to within $0.0000001 billion, ten years of end-period discounting, all allowed probability steps, and the parsed final JSON against the printed outcome values. [Recomputation script](/C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261204T205447Z-704e/workings/03-refute-recompute.ps1), [Full-precision schedule](/C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261204T205447Z-704e/workings/03-refute-schedules.csv)

### Consensus rebasing

I used MarketScreener’s net sales and net income columns. P1 uses `58/98` of FY2027 Q4, all of FY2028 Q1–Q3 and `34/91` of FY2028 Q4. P2 uses `57/91` of FY2028 Q4, all of FY2029 Q1–Q2 and `127/182` of the residual FY2029 second half. The published FY2029 annual totals are $924.106 in revenue and $492.960 in net income. The second-half residual removes the two published first-half quarters and is allocated at a uniform daily rate because the individual Q3 and Q4 estimates were unavailable. The FY2028 annual and quarterly aggregates also differ by $1.292 in revenue and $1.535 in net income. I used the quarterly observations where available. Every EPS below uses 24.186 billion shares. The weighted contributions use the original probabilities without rescaling. F is valued from a recovery waterfall, so a six-outcome operating-income or revenue average cannot be computed. The conditional A–E averages show the same contributions divided by 0.99. [MarketScreener, Projected Income Statement, annual and quarterly tables](https://www.marketscreener.com/quote/stock/NVIDIA-CORPORATION-57355629/finances/), [Consensus rebasing script](/C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261204T205447Z-704e/workings/03-refute-consensus.ps1)

The gap is consensus minus A. Scale is the revenue gap times A’s normalized net margin. The share denominator contributes zero to the net income gap. NVIDIA’s historical nine-month $25.474 of equity gains establishes one relevant basis difference, but the aggregator does not publish forecast investment income, equity marks, the contributors’ SBC treatment, or their tax normalization at the required dates. Thus the basis and margin components are individually not computable. Their combined residual is **$11.05** in P1 and **$23.39** in P2. The P2 scale component is **$100.67** on a **$196.88** sales gap, calculated before display rounding. [NVIDIA, November 17 earnings release, GAAP reconciliation](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx), [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/NVIDIA-CORPORATION-57355629/finances/)

## Findings table

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The model repriced fixed-rate debt before the maturities in [NVIDIA’s July 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm). | Confirmed, applied | +$0.07 |
| F2 | Calculation error | The original weighted result differs by one cent from the sum of the published model values times their probabilities. | Confirmed, applied | +$0.01 |
| F3 | Assumption | Period 4 is too early as the middle recovery date for the severe guarantee exposure given [SB Energy’s filed phase-in and remedies](https://www.sec.gov/Archives/edgar/data/2133037/000162828026062846/sbenergy-sx1a2.htm). | Partly confirmed, applied | +$0.00 |
| F4 | Calculation error | The opening excess-asset bridge omitted the dividend already payable to earlier holders under [NVIDIA’s November 17 declaration](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx). | Confirmed, applied | −$0.25 |
| F5 | Outside discrepancy | [Argus, original analyst research](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261111&feedID=1463&versionTag=48835MU), exposed a missing near-term shipment anchor subsequently raised in [NVIDIA’s November earnings call](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf#page=7). | Confirmed, applied | +$2.21 |
| F6 | Assumption | The reinvestment forecast omitted the pending purchase price disclosed in [NVIDIA’s September 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm). | Partly confirmed, applied | −$0.40 |
| F7 | Assumption | The claim that the late notice invalidates the numerical opening base is unsupported by [NVIDIA’s December 4 Form 12b-25](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000095/q3fy27nt10-q.htm). | Rejected | — |
| F8 | Assumption | The claim that production alternatives have already resolved the A/B split is unsupported by [AWS’s concurrent Trainium and Rubin deployments](https://www.aboutamazon.com/news/aws/aws-re-invent-2026-ai-news-updates). | Rejected | — |
| F9 | Outside discrepancy | [Morningstar, original named-analyst DCF](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/202597.pdf?_t=1794240037), reports a higher value and a company-wide moat using different financing, horizon and cash-flow assumptions and an older balance-sheet bridge. | Rejected | — |
| F10 | Outside discrepancy | [UBS as reported by Investing.com, AI-assisted secondary coverage](https://www.investing.com/news/analyst-ratings/ubs-cuts-nvidia-stock-price-target-to-240-on-2028-revenue-concerns-93CH-5028877), raises a regional access risk already covered by D under the [BIS rule](https://www.bis.gov/regulations/ear/744). | Rejected | — |
| F11 | Outside discrepancy | [MarketScreener, forecast aggregator](https://www.marketscreener.com/quote/stock/NVIDIA-CORPORATION-57355629/finances/), implies materially greater P2 scale without publishing the deployment or net vendor pricing needed to support a further change. | Rejected | — |
| F12 | Outside discrepancy | [PricedIn, AI-generated forecast](https://pricedin.markets/nvda/fq4-2027/forecast/), reports higher FY2029 revenue without primary evidence of sufficient additional shipments. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Platform Standard | $195.93 | $198.66 |
| B · Substitutable Compute | $85.23 | $87.39 |
| C · Funding Retrenchment | $84.50 | $83.95 |
| D · Export Fragmentation | $69.97 | $69.42 |
| E · Foundry Interruption | $58.34 | $59.13 |
| F · Creditor Restructuring | $0.00 | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 · ends Dec. 4, 2027 | Rebased consensus | 667.98 | 360.22 | 14.89 |
| P1 | Probability-weighted model, A–E contribution | 630.63 | 322.44 | 13.33 |
| P1 | Conditional weighted mean, A–E | 637.00 | 325.69 | 13.47 |
| P1 | A · Platform Standard | 689.06 | 360.19 | 14.89 |
| P2 · ends Dec. 4, 2028 | Rebased consensus | 913.67 | 490.57 | 20.28 |
| P2 | Probability-weighted model, A–E contribution | 616.41 | 297.48 | 12.30 |
| P2 | Conditional weighted mean, A–E | 622.64 | 300.48 | 12.42 |
| P2 | A · Platform Standard | 716.78 | 366.51 | 15.15 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +0.03 | Not computable | −11.02 | Not computable individually. Basis plus margin is +11.05. |
| P2 | +124.06 | Not computable | +100.67 | Not computable individually. Basis plus margin is +23.39. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P5 from P6 |
|---|---:|---:|---:|---:|
| A | $235.42 | $172.05 | $191.96 | $210.40 |
| B | $97.10 | $79.76 | $83.28 | $97.74 |
| C | $97.73 | $73.95 | $80.84 | $84.15 |
| D | $79.15 | $62.28 | $66.94 | $71.67 |
| E | $66.90 | $53.12 | $55.63 | $53.15 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Standard | 0.40 | $198.66 |
| B | Substitutable Compute | 0.30 | $87.39 |
| C | Funding Retrenchment | 0.15 | $83.95 |
| D | Export Fragmentation | 0.10 | $69.42 |
| E | Foundry Interruption | 0.04 | $59.13 |
| F | Creditor Restructuring | 0.01 | $0.00 |

**Weighted fair value · $127.58 per share.** The printed values produce $127.580700 before rounding. The probabilities sum to exactly 1.00.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.40 → 0.40 | $195.93 → $195.97 |
| F1 | B | 0.30 → 0.30 | $85.23 → $85.30 |
| F1 | C | 0.15 → 0.15 | $84.50 → $84.62 |
| F1 | D | 0.10 → 0.10 | $69.97 → $70.08 |
| F1 | E | 0.04 → 0.04 | $58.34 → $58.50 |
| F2 | All | 1.00 → 1.00 | Published original weighted result $125.94 → $125.95 |
| F3 | F | 0.01 → 0.01 | $0.00 → $0.00, unfloored −$0.59 → −$0.49 |
| F4 | A | 0.40 → 0.40 | $195.97 → $195.72 |
| F4 | B | 0.30 → 0.30 | $85.30 → $85.05 |
| F4 | C | 0.15 → 0.15 | $84.62 → $84.37 |
| F4 | D | 0.10 → 0.10 | $70.08 → $69.83 |
| F4 | E | 0.04 → 0.04 | $58.50 → $58.25 |
| F5 | A | 0.40 → 0.40 | $195.72 → $199.06 |
| F5 | B | 0.30 → 0.30 | $85.05 → $87.79 |
| F5 | E | 0.04 → 0.04 | $58.25 → $59.55 |
| F6 | A | 0.40 → 0.40 | $199.06 → $198.66 |
| F6 | B | 0.30 → 0.30 | $87.79 → $87.39 |
| F6 | C | 0.15 → 0.15 | $84.37 → $83.95 |
| F6 | D | 0.10 → 0.10 | $69.83 → $69.42 |
| F6 | E | 0.04 → 0.04 | $59.55 → $59.13 |

```json
[
  {"name": "Platform Standard", "probability": 0.40, "fair_value": 198.66},
  {"name": "Substitutable Compute", "probability": 0.30, "fair_value": 87.39},
  {"name": "Funding Retrenchment", "probability": 0.15, "fair_value": 83.95},
  {"name": "Export Fragmentation", "probability": 0.10, "fair_value": 69.42},
  {"name": "Foundry Interruption", "probability": 0.04, "fair_value": 59.13},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```