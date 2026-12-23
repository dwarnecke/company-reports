# Pegasystems refute | December 21, 2026

**Probability-weighted fair value is $25.40 per Nasdaq common share, up from $25.39.** The independent rebuild reproduced the original values and isolated a PowerShell rounding error in cash taxes, reinvestment and excess assets. Correcting it changed four valuations before rounding. The evidence supports retaining all five outcomes and their probabilities.

The rebuild uses 168.548545 million diluted shares, a 9.60% discount rate, 2.75% terminal growth, zero ordinary borrowing and corrected excess assets of $40.37875 million. The latest verified official 10-year Treasury par rate was 4.98% on December 18. Damodaran’s December 1 trailing-12-month adjusted-payout premium was 4.62%. Financial amounts are in USD millions except per-share amounts. Filed and published inputs are sourced, calculations are derived, and forecasts, probabilities and recovery assumptions are judgments. All sources were retrieved December 21, 2026. [U.S. Treasury daily nominal par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Damodaran, Implied Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Challenge and independent rebuild

I wrote the upside and downside failure stories before searching, then recorded the independent findings before reading outside valuations. The rebuild starts with Cloud, maintenance and license contract balances, separately calculates migration, price, retention and paid new demand, and converts the balances to recognized revenue. It builds consulting separately, applies stream gross margins, and deducts selling, R&D and G&A with SBC included. It separately rolls operating assets, liabilities, debt and equity. For the funded legal loss, the settlement payable reconciles the $475 million accrual and staged payments. The owner cash flow agrees whether calculated from net income and working capital or directly from the cash payments. [Premortem](/C:/Users/Dylan/projects/company-reports/PEGA/PEGA-20261221T202740Z-1ae0/workings/03-refute-premortem.md) · [Independent findings](/C:/Users/Dylan/projects/company-reports/PEGA/PEGA-20261221T202740Z-1ae0/workings/03-refute-independent-findings.md) · [PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/PEGA/PEGA-20261221T202740Z-1ae0/workings/03-refute-rebuild.ps1)

**F1. Calculation.** With an integer `0` as its first argument, Windows PowerShell chose the integer overload of `Math.Max` for three calculations. The cash bridge should contribute $114.394 million less the $90 million operating reserve, plus 75% of $21.313 million of venture assets. The corrected amounts are $24.394 million and $15.98475 million, respectively. Using floating-point precision also corrects annual tax and the growth spending phased in from P7. The weighted effect before display rounding is **+$0.00600 per share**. [Pega Q3 2026 Form 10-Q, Notes 4 and 8 and Item 2, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000058/pega-20260930.htm)

**F2 and F6. Opening year, costs and cycle.** The $502.0 million Q4 bridge implies FY2026 sales of $1,746.05 million and approximately $438.83 million of company-style FCF. February’s $2.0 billion sales guide would have required $755.95 million in Q4, versus $504.32 million a year earlier. Annualizing Q3 alone gives $1,573.44 million and misses the year-end concentration of license revenue. The model gives $65.26 million to December 22–31, 2026, and builds the rest of P1 from FY2027. The precise license closing dates remain undisclosed. The opening margin across the four operating outcomes falls 6.4–9.3 percentage points from FY2025’s comparable 16.3%, exceeding the 5.61-point comparable contraction in Research’s latest downturn. The deeper historical trough coincided with a shift from upfront license recognition to ratable Cloud sales. A deeper recurrence would require evidence of a comparable disruption. [Pega FY2025 release, 2026 guidance and quarterly statements](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000015/q42025_ex-991.htm) · [Pega Q3 2026 Form 10-Q, Item 2, Revenue and Operating Expenses](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000058/pega-20260930.htm)

The October CFO expected FY2026 ACV growth below 10%, called for headcount of about 5,000 in early 2027, and described a path to more than $600 million of **adjusted** 2027 FCF. At Barclays on December 10, he said two years of single-digit ACV growth would make the $700 million 2028 target difficult and explained that the target assumed little exceptional legal or restructuring cash spending. The company-style FCF proxy adds embedded SBC back to owner cash flow for this comparison. Before exceptional legal cash, it gives C and B $347 million and $336 million in P1, and $411 million and $386 million in P2. The gaps reflect slower modeled sales productivity, continued selling and engineering spending, and weaker cash conversion. Customer-level collections and the size and timing of payroll savings remain undisclosed. The newer management evidence changes how the guidance is described and leaves the forecast inputs as judgments. [Pega Q3 earnings call, CFO remarks and Citi Q&A](https://stockanalysis.com/stocks/pega/transcripts/712447-q3-2026/) · [Pega at Barclays, CFO cash-flow and organization Q&A](https://stockanalysis.com/stocks/pega/transcripts/821547-barclays-24th-annual-global-technology-conference/) · [Pega Q3 earnings release, FCF reconciliation](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000057/q32026_ex-991.htm)

| ID | P1 sales | P1 core operating margin | Research P5 to rebuilt P5 revenue | Research P10 to rebuilt P10 revenue |
|---|---:|---:|---:|---:|
| C | 1,911.86 | 9.85% | 2,450 to 2,566.17 (+4.74%) | 3,300 to 3,445.45 (+4.41%) |
| B | 1,926.19 | 8.25% | 3,150 to 3,364.65 (+6.81%) | 5,300 to 5,550.60 (+4.73%) |
| E | 1,865.82 | 7.03% | 1,450 to 1,508.35 (+4.02%) | 1,400 to 1,395.61 (−0.31%) |
| A | 1,893.84 | 8.52% | 2,150 to 2,248.40 (+4.58%) | 2,900 to 3,024.24 (+4.28%) |

**F3. Moat and terminal economics.** The single qualifying moat remains outcome-dependent switching costs on live, complex workflows. The customer evidence supports the effort required to reconstruct and validate an operating process. It does not establish a Pega price premium or comparable gross renewal rates. AWS can help Pega win migrations through Surveyor and can also support migrations to other destinations. ServiceNow’s AWS agent-governance offering weakens the case for a separate Pega control layer with durable pricing. Public evidence has yet to put a material standalone paid business behind that possibility. Government approval and product capability provide access to competitions with other qualified suppliers. [Pega, Allianz case study, legacy rules and implementation](https://www.pega.com/customers/allianz-platform) · [Pega, Surveyor launch, legacy modernization workflow](https://www.pega.com/about/news/press-releases/pega-accelerates-path-legacy-transformation-end-end-aws) · [AWS, Mainframe Build Agent preview](https://aws.amazon.com/about-aws/whats-new/2026/11/aws-transform-mainframe-build-agent/) · [ServiceNow, December 1 AWS agent governance announcement](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-brings-real-time-governance-and-management-to-AI-agents-built-on-AWS/)

Capitalizing R&D over three years and taxing adjusted EBIT at 25% yields approximate historical ROIC of **8.5%, 10.8% and 22.4%** in FY2023–25. This uses beginning and ending cash-adjusted invested capital plus unamortized R&D. It is a more demanding comparison than book ROIC and remains sensitive to why customers prepay and to the assumed useful life of R&D. Damodaran’s normalized system and application software ROIC was 22.95%. The model’s **13.00%** incremental return remains conditional in C, B and A. Setting their returns to **9.60%** while retaining their margins lowers their values to **$25.62, $40.28 and $18.11**. E already uses 9.60% with a profitable smaller core. The terminal accounts for 44%–59% of going-concern equity value. Its additional investment in deployment capabilities is an explicit forecast judgment with no disclosed company spending plan. [Pega FY2022 and FY2025 Forms 10-K, consolidated operating statements and balance sheets](https://www.sec.gov/Archives/edgar/data/1013857/000101385723000020/pega-20221231.htm) · [Pega FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000017/pega-20251231.htm) · [Damodaran, January 2026 U.S. industry returns, Software (System & Application)](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)

**F4. Billing, cash and shares.** The 10-K allows annual or more frequent billing. Pega’s flat per-case AI pricing transfers some usage-cost risk to the vendor, but disclosed gross margins and cash collections give no basis to estimate a separate shock in which retention holds while billing and margins deteriorate. That mechanism remains an unresolved forecast risk. September’s $208.011 million of foreign cash and marketable securities was a location disclosure. The company reports intended indefinite reinvestment of certain foreign earnings and a tax provision on others. The distributable amount is unknown, so the model’s exclusion of estimated foreign balances remains a conservative judgment. The December 14 Form 144 repeats the October count of 163,663,545 basic shares. The Q3 dilution proxy adds 4.885 million. The December filing strengthens the basic count check, while the timing and net effect of any subsequent buybacks and award activity remain uncertain. [Pega FY2025 Form 10-K, Note 2, Revenue Recognition](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000017/pega-20251231.htm) · [Pega Q3 2026 Form 10-Q, cover, diluted EPS note and liquidity discussion](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000058/pega-20260930.htm) · [Stillwell December 14 Form 144, Securities Information, filed text](https://www.stocktitan.net/sec-filings/PEGA/144-pegasystems-inc-sec-filing-dd2163bc6add.html)

**F5. Litigation and recovery.** In 2022 a $25 million letter of credit secured a stay of the earlier roughly $2.06 billion judgment. The credit agreement’s amended judgment clause also allows time after appeal rights have expired or been extinguished. Those facts reduce the chance that a verdict alone triggers a liquidity crisis. The December 9 Fairfax opinion and Q3 filing still support a live retrial scheduled for January 11, 2027. I found no later public ruling or issuer filing through the valuation cutoff that settles liability, damages, financing or a product remedy. A requires binding funding or payment terms. D requires enforcement and the failure of those routes. D’s modeled estate has $1,835 million available against $2,420 million of claims and costs. Common starts to recover above $2,235 million of sale proceeds, or **1.35×** assumed distressed sales. The assumed sale at **1.0×** produces an unfloored **−$2.89 per share** and a floored **$0.00**. No verified bid fixes the sale multiple. [Pega FY2022 Form 10-K, Note 20 and indebtedness risk factors](https://www.sec.gov/Archives/edgar/data/1013857/000101385723000020/pega-20221231.htm) · [PNC Fifth Amendment, judgment clause §1.05](https://www.sec.gov/Archives/edgar/data/1013857/000101385722000137/q22022_ex-101.htm) · [Fairfax Circuit Court, CL-2020-7216, December 9 opinion, sections II–III](https://www.fairfaxcounty.gov/circuit/node/246) · [Pega Q3 2026 Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000058/pega-20260930.htm)

## Outside views

| View | Date and valuation basis | Primary-source test |
|---|---|---|
| **F7. Simply Wall St, $41.57** | November 11, 2026. Analyst-based forward valuation at **8.60%**. The article does not disclose the annual forecast horizon, full cash-flow bridge or diluted share count. At that same rate this run’s C is worth $31.84. [Simply Wall St, Army contract and valuation narrative](https://simplywall.st/stocks/us/software/nasdaq-pega/pegasystems/news/pegasystems-pega-wins-army-contract-is-the-stock-still-24-un) | The Army vehicle provides a **$419 million ten-year ceiling**. Appian also has a vehicle with a $500 million ceiling. Pega verifies flat pricing per resolved case and the product demonstration describes faster implementation. Neither provides paid conversion or contracted margins at scale. B already covers new paid modernization at scale. [Pega, Army award announcement, opening terms](https://www.pega.com/about/news/press-releases/us-army-awards-pega-10-year-enterprise-contract-accelerate-business) · [Appian, Army enterprise agreement, opening terms](https://appian.com/about/explore/press-releases/2026/us-army-awards-appian-enterprise-agreement) · [Pega, Infinity 26 launch, pricing section](https://www.pega.com/about/news/press-releases/pega-infinity-26-now-available-deliver-predictable-outcomes-predictable) |
| **F8. Undervaluable, −$0.46** | Undated calculation retrieved December 21, based on FY2025 history. Enterprise DCF for FY2026–30, **9.36% WACC**, **2.00% terminal growth**, and **184.8 million** diluted shares. It displays zero explicit PV beside an enterprise value that fails to reconcile to the reported terminal PV. [Undervaluable, discount rate, valuation bridge and annual projection](https://undervaluable.com/stock/pega/forecast) | Its flat **2.27%** modeled operating margin is below the **5.52%** reported 9M2026 margin even with the settlement and restructuring charges. The public model gives no cost or customer mechanism to sustain that lower margin, and its share count exceeds the current filing-based estimate. E covers actual erosion of switching costs. [Pega Q3 2026 Form 10-Q, consolidated operations and diluted EPS](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000058/pega-20260930.htm) |
| **F9. Loop Capital, $25 target** | July 23, 2026, after Q2. The accessible brokerage summary gives a target and forecast critique. Cash-flow basis, horizon, share count and discount rate are undisclosed. No public company-specific short report or investor letter I could verify supplied a stronger operating case. [Investing.com, Loop Capital downgrade](https://www.investing.com/news/analyst-ratings/loop-capital-downgrades-pegasystems-stock-rating-on-weak-acv-fcf-93CH-4807548) | Slower bookings, cash conversion and large-deal scrutiny are corroborated by quarterly results and issuer remarks. These affect the downturn across the scenarios. They do not establish that customers have started replacing installed workflows at scale. [Pega Q3 release, ACV and FCF reconciliation](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000057/q32026_ex-991.htm) · [Pega at Barclays, CFO on pipeline and win rates](https://stockanalysis.com/stocks/pega/transcripts/821547-barclays-24th-annual-global-technology-conference/) |

## Corrected schedules

Only affected annual lines are shown. Revenue, operating costs, borrowing and terminal assumptions carry through from the independent rebuild. Tax and reinvestment are calculated at full precision before display. Operating equity reconciles to assets less operating liabilities and debt each year. The funded legal loss includes the $150 million draw in P2. Without that draw, the P2 funding requirement is about $133 million.

### C · Cloud Conversion

| P | Tax | Common NI | Other reinvestment | Net investment | Owner CF | PV owner CF | Operating assets | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40.068 | 114.203 | 8.831 | −41.949 | 156.152 | 142.475 | 1,077.230 | 135.321 |
| 2 | 55.529 | 156.586 | 8.266 | −52.568 | 209.154 | 174.118 | 1,122.329 | 82.753 |
| 3 | 73.524 | 238.572 | 9.477 | −66.944 | 305.517 | 232.061 | 1,169.740 | 15.809 |
| 4 | 91.025 | 293.074 | 10.060 | −65.617 | 358.691 | 248.587 | 1,222.170 | −49.808 |
| 5 | 109.830 | 345.490 | 10.711 | −62.597 | 408.086 | 258.047 | 1,281.320 | −112.405 |
| 6 | 130.081 | 398.242 | 11.107 | −57.632 | 455.873 | 263.015 | 1,347.204 | −170.036 |
| 7 | 149.244 | 447.731 | 30.931 | −34.266 | 481.997 | 253.729 | 1,432.174 | −204.302 |
| 8 | 165.382 | 496.146 | 60.472 | 0.709 | 495.436 | 237.960 | 1,546.167 | −203.593 |
| 9 | 167.790 | 503.369 | 94.689 | 47.631 | 455.738 | 199.719 | 1,691.629 | −155.962 |
| 10 | 166.510 | 499.531 | 121.860 | 77.267 | 422.264 | 168.841 | 1,859.236 | −78.695 |

### B · Modernization Breakout

| P | Tax | Common NI | Other reinvestment | Net investment | Owner CF | PV owner CF | Operating assets | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 31.738 | 93.215 | 9.383 | −48.638 | 141.853 | 129.428 | 1,078.452 | 128.632 |
| 2 | 33.553 | 94.658 | 12.667 | −72.660 | 167.319 | 139.291 | 1,160.626 | 55.972 |
| 3 | 55.492 | 184.476 | 19.204 | −103.647 | 288.123 | 218.850 | 1,284.816 | −47.675 |
| 4 | 87.620 | 282.859 | 22.909 | −119.784 | 402.644 | 279.048 | 1,430.572 | −167.460 |
| 5 | 128.622 | 397.866 | 25.443 | −125.454 | 523.320 | 330.914 | 1,591.905 | −292.914 |
| 6 | 173.997 | 525.990 | 27.984 | −136.329 | 662.319 | 382.124 | 1,767.263 | −429.243 |
| 7 | 222.081 | 666.243 | 61.356 | −104.390 | 770.633 | 405.671 | 1,987.600 | −533.633 |
| 8 | 268.878 | 806.633 | 115.221 | −46.578 | 853.210 | 409.800 | 2,265.768 | −580.211 |
| 9 | 297.859 | 893.576 | 179.273 | 65.952 | 827.624 | 362.692 | 2,567.891 | −514.259 |
| 10 | 300.693 | 902.078 | 224.730 | 155.450 | 746.628 | 298.537 | 2,863.865 | −358.809 |

### E · Switching Barriers Erode

| P | Tax | Common NI | Other reinvestment | Net investment | Owner CF | PV owner CF | Operating assets | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27.796 | 54.388 | 6.607 | −45.079 | 99.467 | 90.755 | 1,030.333 | 132.191 |
| 2 | 27.119 | 53.357 | 0.349 | −25.717 | 79.073 | 65.828 | 1,007.169 | 106.474 |
| 3 | 31.834 | 98.502 | −4.974 | −19.549 | 118.051 | 89.668 | 942.660 | 86.925 |
| 4 | 36.100 | 118.300 | −6.914 | −7.743 | 126.043 | 87.352 | 869.641 | 79.182 |
| 5 | 39.371 | 130.114 | −6.674 | −4.031 | 134.145 | 84.824 | 804.824 | 75.151 |
| 6 | 42.589 | 139.766 | −4.516 | −3.708 | 143.474 | 82.777 | 761.032 | 71.443 |
| 7 | 47.776 | 151.329 | 6.639 | 4.347 | 146.982 | 77.373 | 745.176 | 75.790 |
| 8 | 51.881 | 159.643 | 20.278 | 15.430 | 144.213 | 69.266 | 753.038 | 91.219 |
| 9 | 50.377 | 151.132 | 33.970 | 31.078 | 120.054 | 52.612 | 783.248 | 122.297 |
| 10 | 48.775 | 146.324 | 45.170 | 35.800 | 110.524 | 44.193 | 832.415 | 158.097 |

### A · Funded Legal Loss

| P | Tax | Common NI | Other reinvestment | Net investment | Owner CF | PV owner CF | Operating assets | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34.324 | 76.972 | 7.842 | −38.778 | 115.750 | 105.612 | 1,065.390 | 138.492 |
| 2 | 35.799 | −353.602 | 3.914 | −220.790 | 17.188 | 14.309 | 1,067.603 | −232.298 |
| 3 | 45.446 | 156.339 | 3.634 | 7.653 | 113.686 | 86.353 | 1,069.712 | −189.645 |
| 4 | 59.521 | 198.562 | 5.884 | 3.741 | 149.820 | 103.831 | 1,092.519 | −140.904 |
| 5 | 78.086 | 250.258 | 8.426 | −3.113 | 183.371 | 115.952 | 1,136.313 | −74.017 |
| 6 | 97.832 | 305.495 | 9.555 | −27.870 | 333.365 | 192.334 | 1,190.669 | −101.887 |
| 7 | 116.649 | 349.948 | 25.145 | −37.217 | 387.165 | 203.809 | 1,265.431 | −139.104 |
| 8 | 131.059 | 393.176 | 49.028 | −10.793 | 403.969 | 194.028 | 1,363.683 | −149.897 |
| 9 | 133.806 | 401.417 | 76.152 | 27.375 | 374.042 | 163.918 | 1,485.075 | −122.522 |
| 10 | 134.381 | 403.143 | 98.873 | 58.279 | 344.864 | 137.893 | 1,624.772 | −64.243 |

| ID | P11 net investment | P11 owner CF | PV P1–10 | PV terminal | Equity including excess assets |
|---|---:|---:|---:|---:|---:|
| C | 108.576 | 404.692 | 2,178.553 | 2,362.265 | 4,581.196 |
| B | 196.072 | 730.813 | 2,956.354 | 4,265.895 | 7,262.628 |
| E | 43.068 | 107.279 | 744.648 | 626.210 | 1,411.236 |
| A | 87.625 | 326.604 | 1,318.037 | 1,906.451 | 3,264.866 |

## Futures

| Story | Assumption it breaks | Strongest evidence today, cited | Outcome that covers it or finding ID |
|---|---|---|---|
| Integrators standardize on Pega for paid migrations and reuse delivery work. | Most Cloud growth comes from the installed base. | Surveyor connects discovery to Blueprint and production. [Pega, November 30 launch, legacy workflow](https://www.pega.com/about/news/press-releases/pega-accelerates-path-legacy-transformation-end-end-aws) | B |
| Customers buy Pega to govern outside agents without migrating their workflows. | New demand depends on Pega workflow and decisioning deployments. | Process Fabric can oversee outside agents. ServiceNow offers another route. [PegaWorld session, Process Fabric demonstration](https://www.pega.com/insights/resources/pegaworld-2026-beyond-buy-vs-build-making-agentic-ai-work-scale) · [ServiceNow, AWS agent governance announcement](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-brings-real-time-governance-and-management-to-AI-agents-built-on-AWS/) | F3 |
| AI lowers delivery and support costs faster than buyers capture the savings. | Growth in margins and sales productivity is gradual. | Product release and CFO remarks document the mechanism. [Pega Infinity 26, design-time pricing and delivery](https://www.pega.com/about/news/press-releases/pega-infinity-26-now-available-deliver-predictable-outcomes-predictable) · [Barclays, forward-deployment and cost discussion](https://stockanalysis.com/stocks/pega/transcripts/821547-barclays-24th-annual-global-technology-conference/) | F2, F7 |
| Reconstruction tools and bundles make live workflows economical to replace. | The renewal base retains its switching costs. | AWS ships a build agent for mainframe replacement. The scope establishes a competing migration route. [AWS, Transform Mainframe Build Agent](https://aws.amazon.com/about-aws/whats-new/2026/11/aws-transform-mainframe-build-agent/) | E |
| Customers keep their applications but pay for fewer cases and demand shorter payment terms. | Retention preserves spend, margins and cash conversion. | Per-case pricing and flexible billing expose the mechanism. Usage-cost and payment-term distributions remain unavailable. [Pega Infinity 26, pricing](https://www.pega.com/about/news/press-releases/pega-infinity-26-now-available-deliver-predictable-outcomes-predictable) · [Pega FY2025 Form 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000017/pega-20251231.htm) | F4 |
| Repatriation or advance payments free more cash than modeled. | The forecast captures accessible cash and sustainable advance billing. | The filing identifies foreign balances and distinguishes reinvestment and repatriation tax treatment. [Pega Q3 2026 Form 10-Q, liquidity discussion](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000058/pega-20260930.htm) | F4 |
| An enforceable award diverts money and management time, while binding terms preserve the existing equity. | Legal costs stay bounded. | The royalty dispute remains open and a past stay shows an avenue to buy time. [Fairfax, December 9 opinion](https://www.fairfaxcounty.gov/circuit/node/246) · [Pega FY2022 Form 10-K, Note 20](https://www.sec.gov/Archives/edgar/data/1013857/000101385723000020/pega-20221231.htm) | A |
| An enforceable award and failed financing push the franchise into creditor control. | The company can fund or defer its obligation. | Prior judgment size and timing conditions for final judgment default. [Pega FY2022 Form 10-K, Note 20](https://www.sec.gov/Archives/edgar/data/1013857/000101385723000020/pega-20221231.htm) · [PNC Fifth Amendment, §1.05](https://www.sec.gov/Archives/edgar/data/1013857/000101385722000137/q22022_ex-101.htm) | D |
| A product remedy blocks deployments, or a clean legal win releases deferred orders quickly. | Most financial effects run through legal cost, payment or financing. | Available court and issuer disclosures establish the dispute and retrial. They provide no measured order releases or interrupted deployments. [Fairfax, December 9 opinion](https://www.fairfaxcounty.gov/circuit/node/246) · [Pega Q3 2026 Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000058/pega-20260930.htm) | F5 |
| Large customers defer projects together, or a founder exit disrupts execution. | The current procurement stress is temporary and management can execute the reset. | The CFO identifies scrutiny at financial institutions. Trefler’s large ownership makes a change of control consequential. I found no pending transaction or succession event. [Pega Q3 call, CFO on procurement](https://stockanalysis.com/stocks/pega/transcripts/712447-q3-2026/) · [SEC, Pega ownership filings](https://www.sec.gov/edgar/browse/?CIK=1013857&owner=include) | F2, F6 |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per share on the weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Integer overload rounded domestic excess cash, annual cash tax and growth investment. [PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/PEGA/PEGA-20261221T202740Z-1ae0/workings/03-refute-rebuild.ps1) | Confirmed | +$0.00600 |
| F2 | Assumption | The cost plan and newer guidance commentary are stronger evidence than February guidance for the opening period, but cannot quantify replacement cash flows. [Pega CFO, December 10 Barclays Q&A](https://stockanalysis.com/stocks/pega/transcripts/821547-barclays-24th-annual-global-technology-conference/) | Partly confirmed | |
| F3 | Assumption | Migration and governance alternatives put pressure on installed-workflow protection. The conditional terminal return remains within historical and industry evidence. [AWS build agent](https://aws.amazon.com/about-aws/whats-new/2026/11/aws-transform-mainframe-build-agent/) · [Damodaran, industry ROIC](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) | Partly confirmed | |
| F4 | Assumption | Billing cadence and accessible foreign cash remain uncertain. The December Form 144 corroborates the basic denominator. [Pega FY2025 Form 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000017/pega-20251231.htm) · [Stillwell Form 144, filed Securities Information](https://www.stocktitan.net/sec-filings/PEGA/144-pegasystems-inc-sec-filing-dd2163bc6add.html) | Partly confirmed | |
| F5 | Assumption | A verdict and a forced realization are separate events. The amended credit terms and earlier stay support keeping the funded and restructuring outcomes distinct. [Pega FY2022 Form 10-K, Note 20](https://www.sec.gov/Archives/edgar/data/1013857/000101385723000020/pega-20221231.htm) · [PNC Fifth Amendment, §1.05](https://www.sec.gov/Archives/edgar/data/1013857/000101385722000137/q22022_ex-101.htm) | Partly confirmed | |
| F6 | Assumption | No P5 or P10 revenue exceeds the 25% tolerance. The procurement stress is embedded. The evidence does not justify another control or cost outcome. [Independent forecast check](/C:/Users/Dylan/projects/company-reports/PEGA/PEGA-20261221T202740Z-1ae0/workings/03-refute-forecast-check.md) | Rejected | |
| F7 | Outside discrepancy | Simply Wall St’s $41.57 narrative identifies credible modernization upside. Commercial synthesis with limited valuation disclosure. Verified award terms and pricing leave paid delivery economics uncertain. [Simply Wall St, November 11 Army award narrative](https://simplywall.st/stocks/us/software/nasdaq-pega/pegasystems/news/pegasystems-pega-wins-army-contract-is-the-stock-still-24-un) | Partly confirmed | |
| F8 | Outside discrepancy | Undervaluable’s −$0.46 automated screen exposes its inputs, but the margin and share assumptions lack supporting operating evidence and its PV bridge fails to reconcile. [Undervaluable, DCF inputs and outputs](https://undervaluable.com/stock/pega/forecast) | Rejected | |
| F9 | Outside discrepancy | Loop Capital’s July downgrade flags slower bookings and cash conversion. The available secondary report provides a target with limited detail. Its verified operating mechanism was already modeled. [Investing.com, July 23 brokerage summary](https://www.investing.com/news/analyst-ratings/loop-capital-downgrades-pegasystems-stock-rating-on-weak-acv-fcf-93CH-4807548) | Partly confirmed | |

## Workings

The modeled column recovers the prior model’s unrounded outputs. The recalculated column uses floating-point amounts throughout.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| Cloud Conversion | $27.17284 | $27.18028 |
| Modernization Breakout | $43.08186 | $43.08923 |
| Switching Barriers Erode | $8.37017 | $8.37288 |
| Funded Legal Loss | $19.36648 | $19.37048 |
| Judgment Forces Restructuring | $0.00000 | $0.00000 |

## Consensus

The diagnostic starts with MarketScreener’s FY2026–28 sales of $1,784 million, $1,898 million and $2,032 million, and net income of $181.6 million, $254.7 million and $298.2 million. For each period, add 10/92 of the preceding Q4 and subtract 10/92 of the current Q4. FY2028 Q4 is the residual of the annual estimate less the first three quarterly estimates, which may reflect different analyst samples. EPS divides the rebased net income by 168.548545 million diluted shares. The weighted model divides the four operating weights by 0.95 because D models estate proceeds and has no P1–P2 income statement. [MarketScreener, projected annual and quarterly income statements and forecast financial ratios](https://www.marketscreener.com/quote/stock/PEGASYSTEMS-INC-10434/finances/) · [Rebasing and validation script](/C:/Users/Dylan/projects/company-reports/PEGA/PEGA-20261221T202740Z-1ae0/workings/03-refute-diagnostics.ps1)

Revenue differs by less than 1% from the weighted operating model in both periods. The income gap survives the removal of exceptional legal expenses. Weighted core net income would be $134.47 million in P1 and $160.18 million in P2. The model has lower operating margins because it carries more selling and product spending against the forecast revenue, includes SBC, and applies normalized cash taxes. The consensus feed does not disclose a common line-item bridge or litigation assumptions for its contributors, so the gap cannot be allocated precisely. The comparison did not set any valuation input.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener consensus, re-based | 1,896.49 | 254.07 | $1.51 |
| P1 | Weighted operating outcomes | 1,905.71 | 96.42 | $0.57 |
| P1 | C, Cloud Conversion | 1,911.86 | 114.20 | $0.68 |
| P2 | MarketScreener consensus, re-based | 2,025.97 | 297.51 | $1.77 |
| P2 | Weighted operating outcomes | 2,031.42 | 73.54 | $0.44 |
| P2 | C, Cloud Conversion | 2,050.36 | 156.59 | $0.93 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| C | $31.84 | $23.69 | $27.18 | $28.49 |
| B | $51.30 | $36.98 | $43.09 | $43.91 |
| E | $9.38 | $7.56 | $8.37 | $8.78 |
| A | $23.05 | $16.64 | $19.30 | $20.15 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | C | 0.50 → 0.50 | $27.17284 → $27.18028 |
| F1 | B | 0.20 → 0.20 | $43.08186 → $43.08923 |
| F1 | E | 0.15 → 0.15 | $8.37017 → $8.37288 |
| F1 | A | 0.10 → 0.10 | $19.36648 → $19.37048 |

The probabilities sum to **1.00**. The printed prices and probabilities multiply to $25.4005 before rounding. The unrounded schedules and the JSON independently reconcile to **$25.40 per share**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| C | Cloud Conversion | 0.50 | $27.18 |
| B | Modernization Breakout | 0.20 | $43.09 |
| E | Switching Barriers Erode | 0.15 | $8.37 |
| A | Funded Legal Loss | 0.10 | $19.37 |
| D | Judgment Forces Restructuring | 0.05 | $0.00 |

```json
[
  {"name": "Cloud Conversion", "probability": 0.50, "fair_value": 27.18},
  {"name": "Modernization Breakout", "probability": 0.20, "fair_value": 43.09},
  {"name": "Switching Barriers Erode", "probability": 0.15, "fair_value": 8.37},
  {"name": "Funded Legal Loss", "probability": 0.10, "fair_value": 19.37},
  {"name": "Judgment Forces Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```