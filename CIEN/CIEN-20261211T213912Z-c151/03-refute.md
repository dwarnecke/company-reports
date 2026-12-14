# Ciena refutation

**Corrected fair value is $231.18 per NYSE common share as of December 11, 2026**, up $0.02 from the Model part. The independent rebuild reproduced all seven published values before correcting the fiscal calendar, an omitted interest payable and the restructuring waterfall. The seven outcome probabilities are retained.

## Findings and independent checks

I rebuilt the forecasts from the published drivers and re-derived the opening accounts before reading the outside research. The rebuild matched 3,300 numerical entries across the six going-concern schedules. It also reproduced the restructuring waterfall’s original unfloored value of −$9.74 per share. The decimal arithmetic check discounted $121 due in two years at 10% to $100. All 60 rebuilt closing operating balance sheets balanced within $1 on unrounded inputs. [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-audit.ps1)

**Starting figures and discount rate.** The latest published 10-year nominal Treasury observation I could verify on December 11 was **4.93% for December 10**. The Treasury interactive table did not expose its rows in the browser, and the Federal Reserve’s December 11 release and DGS10 confirmed the date and value. Damodaran’s December 1 trailing-12-month adjusted-payout premium was **4.62%**. The exact sum is **0.0955**. Ciena reported **$6.466491bn revenue, $965.486m operating income and $848.611m net income** for the twelve months ended October 31. The December 4 basic count of 141.751120m plus Q4 incremental dilution of 3.326m gives the fixed model count of **145.077120m**. Face notes of $3.275bn and finance leases of $38.703m give **$3.313703bn** of financing debt and **73.37522636%** funding share on $4.516106bn invested capital. Sources were retrieved December 11, 2026. [U.S. Treasury, December nominal par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612), [Federal Reserve H.15, December 11 release](https://www.federalreserve.gov/releases/h15/), [FRED DGS10, December 10 observation](https://fred.stlouisfed.org/series/DGS10), [Damodaran, December 1 monthly estimate](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Ciena FY26 Form 10-K, cover, consolidated statements and Notes 17–20](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm), [Ciena FY26 results, GAAP EPS table](https://www.sec.gov/Archives/edgar/data/936395/000162828026078279/ex9912026q4earningspressre.htm)

**Outcome coverage.** A, C, D and E vary two distinct causes, the spread of multi-site training and the renewal of Ciena’s systems advantage. B and F require repeat inside-data-center production orders across unrelated buyers. Campus concentration could coexist with those wins and is a lower-WAN-demand condition within B or F. A shorter inventory cycle, a delayed customer order and a broader recession affect cash-flow timing within the going concerns. The restructuring path requires a separate financing break. The 10-K reported **$4.1bn of noncancellable remaining performance obligations** against **$6.6bn of purchase obligations**, supporting both delivery visibility and inventory or funding risk. I found no filing or company release after the valuation date through the review cutoff that settled an outcome. The audited 10-K was filed on the valuation date. [Research outcomes and possibilities](../01-research.md), [Ciena FY26 Form 10-K, Items 1A and 7 and Note 2](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm), [Ciena SEC filings index](https://investor.ciena.com/financials/sec-filings/)

**Moats and return on new capital.** Telstra’s September test carried 1.6 Tb/s over approximately 1,100 km on a live production route using Ciena’s WaveLogic 6 Extreme and its matched line system. That supports a current performance and qualification barrier on demanding integrated routes. It gives limited information about bid economics on other routes. The European Commission’s merger investigation recorded sophisticated buyer procurement, multi-sourcing and pluggable substitution. Nokia’s roadmap shows an alternative supplier can qualify successive generations. Those are credible mechanisms for the M1 failure in C, E and F. M1 remains outcome-dependent in A, B and D, where integrated WAN systems account for about **46%, 33% and 43%** of P10 revenue before related support. M2 remains time-boxed. The latest 10-K reports more than 2,600 issued patents as of December 1, 2026. The evidence establishes no separately valued blocking patent family or expiry-linked earnings stream. [Telstra and Ciena, September 8 production-route trial, results and equipment configuration](https://www.ciena.com/about/newsroom/press-releases/telstra-and-ciena-achieve-record-1.6-tbs-transmission-over-1%2C100km), [European Commission M.11663, paragraphs 79–82 and competitive assessment](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A32025M11663), [Nokia, March 2026 optical product roadmap](https://www.nokia.com/newsroom/nokia-launches-suite-of-applicationoptimized-optical-solutions-for-ai-era-networks/), [Ciena FY26 Form 10-K, Item 1, Intellectual Property](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm)

Ciena’s FY25 and FY26 book returns of **5.26% and 22.99%** span a sharp operating recovery. Damodaran’s **25.47%** lease- and R&D-adjusted equipment ROIC measures returns on existing capital across 57 firms. Those figures support a range and leave the incremental return uncertain. The **14.00%** assumption is retained for A, B and D conditional on continued qualification wins. B has the least systems exposure of the three. Its interconnect business earns merchant economics in the forecast. C, E and F use **\(R=r=9.55\%\)**. The moat rule governs \(R\). Competitive mix, pricing and costs independently determine operating margins. [Ciena FY25 and FY26 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/936395/000162828025056698/cien-20251101.htm), [Damodaran, January 2026 U.S. sector ROIC, Telecom Equipment row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)

**Operating economics.** FY27 revenue assumptions of **$8.51bn–$8.65bn** sit inside the company’s **$8.40bn–$8.80bn** fiscal guidance. The $1.85bn FY27 Q1 midpoint anchors the opening stub. Corrected P1 revenue of **$8.623bn–$8.993bn** exceeds the latest quarter’s annualized **$7.19bn** as more contracted capacity ships and the annual window includes the beginning of FY28. Adding back modeled SBC and acquired amortization gives a rough **23.86%–25.12%** P1 operating margin on that adjusted basis, below management’s **26%–28%** fiscal range. The model carries launch and inventory costs and allows less early operating leverage. [Ciena FY26 earnings presentation, slides 14–20](https://www.sec.gov/Archives/edgar/data/936395/000162828026078279/ex9922026q4earningsprese.htm), [Ciena fiscal Q4 call, prepared remarks and order and supply discussion](https://investor.ciena.com/events-and-presentations/event-details/2026/Ciena-Fiscal-Q4-2026-and-Year-End-Financial-Results-Call/default.aspx)

P4 optical-market revenue falls **13%** in every going concern. Company revenue falls **8.45%–9.78%**, inventory moves to **125 days**, and working capital absorbs **$0.123bn–$0.232bn** despite lower shipments. In D, the P5 EBIT gain is about **95%** of incremental sales because the trough’s utilization and gross-margin losses partly reverse on existing revenue. Over P7–P10 the same calculation gives **20%**. For A–F, the P3–P6 revenue-weighted EBIT margins are **27.52%, 28.38%, 19.72%, 18.79%, 11.34% and 22.32%**. P10 margins are **28.90%, 30.89%, 19.55%, 20.47%, 9.15% and 24.28%**. P10 capex runs **2.65%–3.85%** of sales versus **3.77%–4.32%** over P3–P6. The difference depends on capacity built during the ramp, fewer exceptional investments and, especially in B and F, a larger production base spreading fixed costs. The current cycle supports testing those assumptions. It does not establish that a mature cycle will have the same mix or capacity needs. Competitive yield and cost gains required by the higher margins remain uncertain. [Research cycles table](../01-research.md), [Ciena FY26 Form 10-K, Item 7, Gross Margin and Liquidity](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm)

P5 and P10 sales deviations from Research’s conditional sizes are **−2.3%/−1.3% A, −0.4%/+2.2% B, +1.9%/+5.8% C, +3.7%/+1.0% D, +6.0%/−0.1% E and +4.2%/+3.9% F**. All are within the 25% review band. P10 growth is **2.23%–3.77%** against \(g=2.75\%\). I reran each fade by holding P7 EBIT margin, capex, D&A and working-capital ratios from P8 forward. I also recalculated terminal reinvestment as \(g/R\) times NOPAT. It consumes **19.64%** of NOPAT in A, B and D and **28.80%** in C, E and F. After keeping P10 capex, D&A and working-capital ratios, the formula implies **$0.145bn–$0.993bn** of further annual investment across the cases. The prescribed terminal borrowing and Gordon formula leave future leverage implicit. [Research size table](../01-research.md), [Independent rebuild and terminal formulas](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-audit.ps1)

**Funding and taxes.** Each base going concern earns positive owner cash flow in every period after modeled borrowing. P1 incremental borrowing of **$0.571bn–$0.680bn** exceeds the **$259.5m** available under the filed revolver after letters of credit. The going concerns therefore require separate funding access. E’s minimum modeled EBIT interest coverage is **3.15×**, with credit-agreement coverage measured under its own definition. The no-new-borrowing test retains refinancing of existing principal and removes incremental draws and repayments. SBC stays expensed and shares stay constant. The fixed share convention leaves warrant settlement conditional. I verified the **$215.217m** year-end tax asset related to the convertible hedge and the tax election underlying it. Using up to $207m of that benefit over P1–P5 and $85m of other credits remains a forecast judgment. The deferred tax asset receives no separate equity credit. The $450m operating cash minimum and $250m unavailable foreign cash are also judgments. [Ciena FY26 Form 10-K, Item 7 and Notes 14, 18–20 and 22](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm)

## Corrections

**F1 — Fiscal calendars and recovery timing.** Ciena ends its fiscal year on the Saturday nearest October 31. FY27 ends October 30, 2027, so P1 excludes **41** days of FY27 and includes **42** days of FY28. I rebuilt P1 as FY27 revenue less \(41/91\) of FY27 Q1 revenue plus \(42/91\) of FY28 Q1 revenue. That adds **$22.5m–$28.0m** to P1 sales across the going concerns. I also allocated the filed acquired-amortization amounts to the actual valuation windows using the 364- or 371-day fiscal years. The original bridge used part of FY28 in P1 and then used the full FY28 amortization in P2. Correcting the overlap also changes how much older technology remains to be amortized in P7. I discounted G to its stated September 15, 2031 recovery date, **87 days before** P5 ends, moving its raw value from −$9.74 to −$9.96 before the waterfall correction. The weighted effect is **+$0.05 per share**. [Ciena FY26 Form 10-K, FY calendar in Note 1, amortization schedule in Note 13 and maturity in Note 18](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm)

**F2 — Opening interest payable.** Note 14 reports **$3.978m of interest payable**. The prior bridge removed that balance from operating accruals and left it out of the equity bridge. The $9.241m stub cash-use estimate already included interest attributable to the 41 days after fiscal close. Deducting the opening financing payable once moves excess assets from **$1.883155628bn to $1.879177628bn**. Principal debt and its funding ratio retain their original definition. The weighted effect is **−$0.03 per share**. [Ciena FY26 Form 10-K, Note 14, Accrued Liabilities table](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm)

**F3 — Goodwill in the restructuring waterfall.** The prior PowerShell expression put goodwill in a separate array entry without a recovery multiplier. Its stated 20% recovery therefore applied only to acquired intangibles. Applying the 20% to the combined bucket adds **$109.772m**, bringing gross recovery to **$2.736643bn** against **$4.857211bn** of priority claims. The resulting shortfall is **$2.120568bn**, with a **−$9.47** dated unfloored value and **$0.00** common recovery. The goodwill percentage is the existing portfolio-recovery assumption. It represents potential sale value of the operating business. The weighted effect is **$0.00 per share**. [Ciena FY26 Form 10-K, Consolidated Balance Sheets and Notes 13–14](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm), [Nortel optical asset sale, Form 8-K/A, Item 2.01](https://www.sec.gov/Archives/edgar/data/72911/000119312510066812/d8ka.htm)

### Corrected going-concern schedules

USD billions. Periods end December 11, 2027 through 2036. The investment column lists **D&A / capex / change in working capital / other reinvestment / net borrowing**. Owner cash flow equals income plus D&A, less the three investment uses, plus net borrowing. Debt plus funding equity equals closing net operating assets on unrounded inputs. For example, A P1 has **$7.460695bn assets**, **$6.031459bn liabilities** and **$1.429237bn funding equity**. The account-level schedules retain the segment and cost lines used in the rebuild. [A](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-schedule-A.csv), [B](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-schedule-B.csv), [C](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-schedule-C.csv), [D](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-schedule-D.csv), [E](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-schedule-E.csv), [F](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-schedule-F.csv)

| ID | P | Revenue | EBIT / net income | Investment and borrowing | Owner cash flow / PV | Debt / funding equity |
|---|---:|---:|---:|---|---:|---:|
| A | 1 | 8.897 | 1.896 / 1.560 | .216 / .335 / .660 / .098 / .644 | 1.326 / 1.211 | 3.958 / 1.429 |
| A | 2 | 10.921 | 2.843 / 2.290 | .266 / .524 / .473 / .121 / .625 | 2.063 / 1.719 | 4.583 / 1.563 |
| A | 3 | 13.107 | 3.899 / 3.043 | .362 / .629 / .473 / .129 / .638 | 2.811 / 2.138 | 5.221 / 1.751 |
| A | 4 | 11.976 | 2.677 / 2.035 | .417 / .443 / .208 / .045 / .205 | 1.961 / 1.361 | 5.426 / 1.782 |
| A | 5 | 13.674 | 3.851 / 2.906 | .424 / .533 / −.135 / −.115 / −.103 | 2.944 / 1.866 | 5.323 / 1.710 |
| A | 6 | 14.794 | 4.308 / 3.122 | .451 / .533 / .078 / −.005 / .114 | 3.081 / 1.782 | 5.437 / 1.751 |
| A | 7 | 15.775 | 4.607 / 3.352 | .478 / .536 / .082 / .010 / .111 | 3.312 / 1.749 | 5.548 / 1.791 |
| A | 8 | 16.939 | 4.959 / 3.625 | .490 / .559 / .170 / .040 / .205 | 3.551 / 1.712 | 5.752 / 1.865 |
| A | 9 | 18.079 | 5.266 / 3.857 | .514 / .579 / .174 / .054 / .215 | 3.779 / 1.663 | 5.967 / 1.943 |
| A | 10 | 18.760 | 5.421 / 3.967 | .536 / .591 / .121 / .043 / .161 | 3.909 / 1.570 | 6.127 / 2.001 |
| B | 1 | 8.993 | 1.926 / 1.584 | .218 / .339 / .685 / .120 / .680 | 1.337 / 1.220 | 3.993 / 1.442 |
| B | 2 | 11.731 | 3.110 / 2.500 | .278 / .571 / .656 / .176 / .827 | 2.200 / 1.833 | 4.820 / 1.648 |
| B | 3 | 15.461 | 4.613 / 3.593 | .397 / .769 / .862 / .234 / 1.077 | 3.202 / 2.436 | 5.897 / 1.996 |
| B | 4 | 14.071 | 3.266 / 2.464 | .481 / .558 / .232 / .081 / .286 | 2.361 / 1.639 | 6.183 / 2.056 |
| B | 5 | 17.923 | 5.221 / 3.949 | .521 / .768 / .285 / −.037 / .364 | 3.817 / 2.419 | 6.546 / 2.153 |
| B | 6 | 20.252 | 6.117 / 4.486 | .595 / .821 / .297 / .059 / .427 | 4.331 / 2.506 | 6.973 / 2.308 |
| B | 7 | 22.262 | 6.821 / 5.020 | .673 / .874 / .256 / .076 / .391 | 4.878 / 2.576 | 7.365 / 2.450 |
| B | 8 | 24.150 | 7.466 / 5.509 | .735 / .941 / .290 / .111 / .445 | 5.348 / 2.578 | 7.810 / 2.612 |
| B | 9 | 25.809 | 8.021 / 5.924 | .808 / .994 / .255 / .130 / .418 | 5.772 / 2.540 | 8.228 / 2.764 |
| B | 10 | 26.573 | 8.209 / 6.051 | .875 / 1.023 / .128 / .110 / .283 | 5.948 / 2.389 | 8.511 / 2.866 |
| C | 1 | 8.822 | 1.859 / 1.530 | .215 / .333 / .640 / .090 / .623 | 1.304 / 1.190 | 3.936 / 1.422 |
| C | 2 | 10.142 | 2.313 / 1.863 | .260 / .487 / .304 / .086 / .452 | 1.699 / 1.416 | 4.388 / 1.503 |
| C | 3 | 11.302 | 2.572 / 2.015 | .342 / .542 / .240 / .076 / .379 | 1.877 / 1.428 | 4.768 / 1.586 |
| C | 4 | 10.308 | 1.596 / 1.205 | .382 / .381 / .188 / .033 / .162 | 1.146 / .796 | 4.930 / 1.602 |
| C | 5 | 11.207 | 2.238 / 1.658 | .377 / .437 / −.280 / −.122 / −.251 | 1.749 / 1.109 | 4.679 / 1.476 |
| C | 6 | 11.949 | 2.422 / 1.667 | .390 / .430 / .018 / −.014 / .033 | 1.655 / .957 | 4.711 / 1.488 |
| C | 7 | 12.533 | 2.517 / 1.740 | .404 / .426 / .015 / −.003 / .025 | 1.731 / .914 | 4.736 / 1.497 |
| C | 8 | 13.284 | 2.673 / 1.861 | .403 / .438 / .093 / .021 / .109 | 1.822 / .878 | 4.845 / 1.536 |
| C | 9 | 13.973 | 2.794 / 1.951 | .416 / .447 / .091 / .030 / .112 | 1.910 / .841 | 4.957 / 1.577 |
| C | 10 | 14.285 | 2.793 / 1.944 | .427 / .450 / .046 / .021 / .066 | 1.920 / .771 | 5.024 / 1.601 |
| D | 1 | 8.732 | 1.804 / 1.485 | .214 / .329 / .618 / .084 / .599 | 1.268 / 1.157 | 3.913 / 1.415 |
| D | 2 | 9.860 | 2.263 / 1.824 | .257 / .468 / .251 / .075 / .394 | 1.681 / 1.400 | 4.307 / 1.475 |
| D | 3 | 9.555 | 2.052 / 1.610 | .326 / .447 / −.130 / .008 / −.001 | 1.610 / 1.225 | 4.306 / 1.419 |
| D | 4 | 8.747 | 1.229 / .939 | .349 / .307 / .163 / .027 / .109 | .900 / .625 | 4.415 / 1.415 |
| D | 5 | 9.333 | 1.788 / 1.330 | .331 / .338 / −.272 / −.110 / −.275 | 1.429 / .906 | 4.140 / 1.280 |
| D | 6 | 9.807 | 1.967 / 1.335 | .329 / .321 / −.016 / −.018 / −.031 | 1.346 / .779 | 4.109 / 1.269 |
| D | 7 | 10.277 | 2.107 / 1.447 | .330 / .311 / .012 / −.005 / −.009 | 1.450 / .766 | 4.100 / 1.266 |
| D | 8 | 10.736 | 2.213 / 1.531 | .317 / .309 / .045 / .010 / .034 | 1.519 / .732 | 4.133 / 1.278 |
| D | 9 | 11.220 | 2.312 / 1.608 | .317 / .307 / .059 / .019 / .050 | 1.590 / .700 | 4.184 / 1.296 |
| D | 10 | 11.619 | 2.379 / 1.658 | .316 / .308 / .070 / .017 / .058 | 1.637 / .658 | 4.242 / 1.317 |
| E | 1 | 8.623 | 1.738 / 1.432 | .213 / .325 / .590 / .077 / .571 | 1.225 / 1.118 | 3.885 / 1.406 |
| E | 2 | 8.967 | 1.752 / 1.413 | .251 / .426 / .058 / .039 / .200 | 1.340 / 1.117 | 4.085 / 1.405 |
| E | 3 | 8.417 | 1.358 / 1.083 | .309 / .393 / −.182 / −.007 / −.077 | 1.111 / .845 | 4.008 / 1.311 |
| E | 4 | 7.613 | .636 / .487 | .324 / .267 / .123 / .016 / .060 | .465 / .323 | 4.068 / 1.289 |
| E | 5 | 7.418 | .751 / .529 | .299 / .269 / −.420 / −.120 / −.418 | .680 / .431 | 3.650 / 1.102 |
| E | 6 | 7.543 | .770 / .415 | .287 / .247 / −.074 / −.023 / −.100 | .452 / .261 | 3.549 / 1.066 |
| E | 7 | 7.752 | .771 / .422 | .280 / .235 / −.026 / −.010 / −.060 | .443 / .234 | 3.490 / 1.044 |
| E | 8 | 7.984 | .776 / .428 | .259 / .230 / .007 / .002 / −.015 | .434 / .209 | 3.475 / 1.039 |
| E | 9 | 8.242 | .775 / .429 | .252 / .225 / .021 / .009 / .003 | .428 / .188 | 3.478 / 1.040 |
| E | 10 | 8.488 | .776 / .429 | .247 / .225 / .040 / .009 / .020 | .422 / .170 | 3.498 / 1.047 |
| F | 1 | 8.911 | 1.876 / 1.543 | .217 / .336 / .665 / .112 / .657 | 1.305 / 1.191 | 3.971 / 1.434 |
| F | 2 | 10.965 | 2.597 / 2.091 | .271 / .534 / .491 / .140 / .656 | 1.853 / 1.544 | 4.627 / 1.584 |
| F | 3 | 13.356 | 3.292 / 2.565 | .374 / .664 / .545 / .161 / .731 | 2.300 / 1.749 | 5.357 / 1.800 |
| F | 4 | 12.050 | 2.141 / 1.604 | .439 / .478 / .183 / .058 / .205 | 1.530 / 1.062 | 5.563 / 1.831 |
| F | 5 | 14.069 | 3.175 / 2.365 | .457 / .603 / −.090 / −.084 / −.021 | 2.372 / 1.503 | 5.542 / 1.789 |
| F | 6 | 15.745 | 3.716 / 2.643 | .501 / .638 / .194 / .035 / .268 | 2.546 / 1.473 | 5.810 / 1.886 |
| F | 7 | 17.091 | 4.089 / 2.924 | .551 / .671 / .147 / .045 / .229 | 2.841 / 1.500 | 6.039 / 1.969 |
| F | 8 | 18.503 | 4.498 / 3.234 | .586 / .721 / .211 / .075 / .309 | 3.122 / 1.505 | 6.348 / 2.081 |
| F | 9 | 19.692 | 4.812 / 3.467 | .634 / .758 / .175 / .087 / .284 | 3.364 / 1.480 | 6.632 / 2.184 |
| F | 10 | 20.253 | 4.917 / 3.534 | .679 / .780 / .091 / .074 / .195 | 3.464 / 1.391 | 6.826 / 2.255 |

Terminal cash flow is \(NI - (g/R)\times NOPAT + L\times (g/R)\times NOPAT\). The capitalization spread is **6.80%** and the resulting terminal value is discounted ten periods. Each of A–F adds excess assets of **$1.879178bn** once.

| ID | Terminal revenue | NOPAT | Net income | Net investment | Net borrowing | Owner cash flow | Explicit PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 19.276 | 4.400 | 4.077 | .864 | .634 | 3.847 | 16.771 | 22.722 |
| B | 27.303 | 6.664 | 6.214 | 1.309 | .960 | 5.866 | 22.136 | 34.649 |
| C | 14.678 | 2.267 | 2.001 | .653 | .479 | 1.828 | 10.299 | 10.796 |
| D | 11.939 | 1.931 | 1.707 | .379 | .278 | 1.606 | 8.947 | 9.487 |
| E | 8.721 | .630 | .445 | .181 | .133 | .397 | 4.897 | 2.345 |
| F | 20.810 | 3.992 | 3.631 | 1.149 | .843 | 3.325 | 14.400 | 19.641 |

## Outside views and consensus

I ranked audited filings and regulator decisions highest for facts, followed by company guidance and operating disclosures for forward evidence. Full sell-side research would rank next for an attributed investment view. The public sell-side summaries disclose selected conclusions and multiples. The Krause Fund academic report discloses a fuller model, with an earlier information cutoff. I used S&P Global’s public aggregator tables for consensus. News summaries, blogs and AI output received less weight and contributed no forecast inputs. Sources were read December 11, 2026.

**Sell-side reports.** Investing.com attributed BofA’s $440 target to **31.5× estimated CY27 earnings** and Rosenblatt’s $365 target to **20× estimated FY28 EPS**. It reported that Raymond James emphasized record orders and improved supply visibility. The available summaries do not disclose a comparable owner-cash-flow horizon, share-count bridge or discount rate. On the operating evidence, Ciena’s fourth-quarter inventory charge was concentrated in legacy optical and routing products. That supports a recovery off the quarter’s reported gross margin, alongside recurring obsolescence expense. The reported **127%** ratio of $10.9bn backlog to $8.6bn FY27 guidance measures relative size. Ciena said scheduled deliveries extend into FY28, and the $4.1bn in noncancellable obligations is about **38%** of the reported backlog. I retained the model’s fiscal delivery and cost assumptions. [Investing.com, December 11 summary, target-methodology and backlog paragraphs](https://ph.investing.com/news/stock-market-news/ciena-stock-price-target-cut-to-440-by-bofa-on-margin-miss-multiple-compression-93CH-2748839), [Ciena FY26 results, gross-margin note](https://investor.ciena.com/news/news-details/2026/Ciena-Reports-Fiscal-Fourth-Quarter-2026-and-Year-End-Financial-Results/), [Ciena FY26 Form 10-K, Item 7 and Note 2](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm)

**Krause Fund.** The November 28 report’s **$137.10** is a firm-cash-flow DCF through FY2035, using **10.68% WACC, 2.5% terminal growth, 37.8% continuing return, 141.8m shares** and a **$1.4bn award deduction**. It holds debt flat. This run uses owner cash flow through December 2036, 9.55% equity discounting, 2.75% growth, 145.077120m diluted shares, SBC as an expense and borrowing tied to investment. The audited share count, debt and FY26 results supersede the paper’s earlier inputs for this valuation date. [University of Iowa Tippie Krause Fund, *Ciena Corporation*, November 28, pp. 1 and 15–17](https://students.tippie.uiowa.edu/sites/students.tippie.uiowa.edu/files/2026-12/f26-Ciena-Corporation.pdf#page=15), [Ciena FY26 Form 10-K, cover, consolidated statements and Note 18](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm)

I tested the paper’s operating claims separately. Its **$10.6bn FY29 sales** case extrapolates the company-defined WAN market’s **12.6%** growth and assumes little further share gain. Its market definition is broader than the transport equipment denominator used here. Its earlier digestion risk fits the existing cycle and procurement possibilities. Ciena’s stated supply constraints through at least 2028, commitments into 2029 and simultaneous purchase obligations support both continued shipments and a later contraction. They do not settle the trough date. The paper’s **$3.35bn** three-year R&D forecast compares with **$2.96bn–$3.30bn** of modeled P1–P3 direct R&D before allocated SBC and on shifted dates. Open procurement and parallel engineering programs already enter the model. The paper’s disclosed absence of interconnect upside leaves out the B and F revenue paths. Its personnel lead checks out in the November 16 Form 8-K, which also identifies Greg Friesen as the same-day Chief Product Officer appointee. The filing gives no evidence of program discontinuation. [Krause Fund, pp. 3–4 and 15–17](https://students.tippie.uiowa.edu/sites/students.tippie.uiowa.edu/files/2026-12/f26-Ciena-Corporation.pdf#page=3), [Ciena Q4 FY26 call, supply discussion](https://investor.ciena.com/events-and-presentations/event-details/2026/Ciena-Fiscal-Q4-2026-and-Year-End-Financial-Results-Call/default.aspx), [Ciena November 16 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/936395/000162828026074023/cien-20261116.htm)

**Consensus rebasing.** I used the December 10 S&P Global series published by Simply Wall St. It exposes FY27–29 revenue of **$8.5bn, $11.0bn and $13.2bn** and earnings of **$1.5bn, $2.3bn and $3.0bn**. I treated its earnings line as the net-income proxy and prorated the rounded fiscal aggregates by day because a consistent set of quarter-level earnings estimates was unavailable. P1 uses **323/364 of FY27 plus 42/364 of FY28**. P2 uses **322/364 of FY28 plus 44/371 of FY29**. Rebased EPS divides by 145.077120m shares. The weighted model diagnostics assign G zero operating contribution because its only forecast is the recovery waterfall. The vendor does not disclose the forward adjustments for SBC, interest income, amortization or tax needed to identify basis and margin separately. The identified scale effects and the joint residuals are shown below. A second public S&P display includes an adjusted EPS series and gates later fiscal years, so I did not splice it into the diagnostic. [Simply Wall St, S&P Global forecasts as of December 10, fiscal revenue and earnings table](https://simplywall.st/stocks/us/tech/nyse-cien/ciena/future), [Stock Analysis, forecast table and provider notes](https://stockanalysis.com/stocks/cien/forecast/), [Consensus calculations](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-consensus.ps1)

## Final tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The original model used the wrong FY28 stub length, overlapped fiscal-year amortization and treated G’s stated maturity-date recovery as a P5-end cash flow. [Ciena FY26 Form 10-K, Notes 1, 13 and 18](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm) | Confirmed, applied | +$0.05 |
| F2 | Calculation error | The equity bridge omitted $3.978m of opening financing interest payable after removing it from working capital. [Ciena FY26 Form 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm) | Confirmed, applied | −$0.03 |
| F3 | Calculation error | The G waterfall’s array expression omitted the stated recovery on $548.860m of goodwill. [Original model script](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/02-model-dcf.ps1), [Ciena FY26 Form 10-K, balance sheet](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm) | Confirmed, applied | $0.00 |
| F4 | Assumption | A proposed higher default probability or separate general-cycle outcome lacks evidence of an additional operating or financing mechanism beyond the modeled paths. [Ciena FY26 Form 10-K, Items 1A and 7 and Notes 18–19](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm) | Rejected | — |
| F5 | Assumption | Rival entry and multi-sourcing support the modeled M1 failure paths without establishing parity across the demanding integrated routes in the renewal paths. [European Commission M.11663, competitive assessment](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A32025M11663), [Telstra and Ciena field results](https://www.ciena.com/about/newsroom/press-releases/telstra-and-ciena-achieve-record-1.6-tbs-transmission-over-1%2C100km) | Rejected | — |
| F6 | Assumption | The observed cycle supports testing mature margin and capex but does not establish that the scaled systems and interconnect cost bases must repeat the ramp-period ratios. [Ciena FY26 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm), [Research cycles table](../01-research.md) | Rejected | — |
| F7 | Outside discrepancy | The November Krause Fund academic model’s slower FY28–29 growth and earlier digestion use a narrower set of operating paths than Ciena’s disclosed shipping and customer commitments support testing. [Krause Fund, pp. 3 and 15–17](https://students.tippie.uiowa.edu/sites/students.tippie.uiowa.edu/files/2026-12/f26-Ciena-Corporation.pdf#page=3), [Ciena Q4 call](https://investor.ciena.com/events-and-presentations/event-details/2026/Ciena-Fiscal-Q4-2026-and-Year-End-Financial-Results-Call/default.aspx) | Rejected | — |
| F8 | Outside discrepancy | The Krause Fund academic report’s flat hardware margin and higher R&D case capture merchant pressure but do not establish common margins across the integrated and merchant procurement outcomes. [Krause Fund, pp. 4 and 15](https://students.tippie.uiowa.edu/sites/students.tippie.uiowa.edu/files/2026-12/f26-Ciena-Corporation.pdf#page=4), [Ciena FY26 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm) | Rejected | — |
| F9 | Outside discrepancy | The Krause Fund academic DCF’s earlier balance sheet, basic denominator, award deduction and firm-cash-flow discount rate cannot substitute for the dated owner-cash-flow inputs. [Krause Fund, pp. 15–17](https://students.tippie.uiowa.edu/sites/students.tippie.uiowa.edu/files/2026-12/f26-Ciena-Corporation.pdf#page=15), [Ciena FY26 Form 10-K, cover and Notes 18–20](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm) | Rejected | — |
| F10 | Outside discrepancy | Public Investing.com summaries of BofA, Rosenblatt and Raymond James give forward multiples or order commentary, and Ciena’s split between total backlog and noncancellable commitments limits the claimed FY27 order coverage. [Investing.com, December 11 sell-side summary](https://ph.investing.com/news/stock-market-news/ciena-stock-price-target-cut-to-440-by-bofa-on-margin-miss-multiple-compression-93CH-2748839), [Ciena FY26 Form 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/936395/000162828026078523/cien-20261031.htm) | Rejected | — |
| F11 | Outside discrepancy | The S&P Global aggregator’s rebased P2 earnings are above A and its revenue explains part of the gap, while the earnings detail needed to replace the model’s cost or tax assumptions is unavailable. [Simply Wall St, December 10 S&P Global forecast](https://simplywall.st/stocks/us/tech/nyse-cien/ciena/future) | Rejected | — |

### Workings

These are the published values and the independent reproduction **before** corrections. The corrected values follow in the outcome table.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A Systems Franchise | $285.15 | $285.15 |
| B Dual Franchise | $404.35 | $404.35 |
| C Open Procurement | $158.34 | $158.34 |
| D Concentrated Clusters | $140.00 | $140.00 |
| E Merchant Squeeze | $62.86 | $62.86 |
| F Merchant Interconnects | $247.57 | $247.57 |
| G Credit Restructuring | $0.00 | $0.00 |

### Consensus

Revenue and net income in USD billions, EPS in dollars on 145.077120m shares. Consensus precision is limited by the rounded fiscal source.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 8.812 | 1.596 | $11.00 |
| 1 | Probability-weighted model | 8.759 | 1.518 | $10.47 |
| 1 | A Systems Franchise | 8.897 | 1.560 | $10.75 |
| 2 | Rebased consensus | 11.296 | 2.390 | $16.48 |
| 2 | Probability-weighted model | 10.445 | 2.054 | $14.16 |
| 2 | A Systems Franchise | 10.921 | 2.290 | $15.79 |

### Gaps

Consensus minus A, in USD millions. Scale applies A’s net margin to the revenue difference. The combined residual is the amount left for basis and margin together.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | +36.5 | Not computable from disclosed earnings adjustments | −15.0 | Not computable separately, with a combined basis and margin residual of +51.5 |
| 2 | +100.3 | Not computable from disclosed earnings adjustments | +78.6 | Not computable separately, with a combined basis and margin residual of +21.7 |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $335.89 | $247.58 | $254.76 | $286.40 |
| B | $481.02 | $347.70 | $357.62 | $400.39 |
| C | $181.86 | $140.59 | $135.76 | $160.39 |
| D | $161.48 | $124.04 | $126.75 | $139.71 |
| E | $68.32 | $58.64 | $56.58 | $65.08 |
| F | $289.52 | $216.07 | $207.84 | $243.97 |
| G | $0.00 | $0.00 | $0.00 | $0.00 |
| **Weighted** | **$270.93** | **$201.61** | **$204.46** | **$231.39** |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Systems Franchise | 0.35 | $285.17 |
| B | Dual Franchise | 0.15 | $404.37 |
| C | Open Procurement | 0.20 | $158.36 |
| D | Concentrated Clusters | 0.15 | $140.02 |
| E | Merchant Squeeze | 0.09 | $62.87 |
| F | Merchant Interconnects | 0.05 | $247.59 |
| G | Credit Restructuring | 0.01 | $0.00 |

**Weighted fair value is $231.18 per share.** The probabilities sum to exactly 1.00 and the printed values produce $231.1778 before rounding. The JSON parses and matches all seven rows. [Validated outcome data](/C:/Users/Dylan/projects/company-reports/CIEN/CIEN-20261211T213912Z-c151/workings/03-refute-outcomes.json)

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.35 → 0.35 | $285.15 → $285.20 |
| F1 | B | 0.15 → 0.15 | $404.35 → $404.40 |
| F1 | C | 0.20 → 0.20 | $158.34 → $158.39 |
| F1 | D | 0.15 → 0.15 | $140.00 → $140.04 |
| F1 | E | 0.09 → 0.09 | $62.86 → $62.89 |
| F1 | F | 0.05 → 0.05 | $247.57 → $247.62 |
| F1 | G | 0.01 → 0.01 | $0.00 → $0.00, raw −$9.74 → −$9.96 |
| F2 | A | 0.35 → 0.35 | $285.20 → $285.17 |
| F2 | B | 0.15 → 0.15 | $404.40 → $404.37 |
| F2 | C | 0.20 → 0.20 | $158.39 → $158.36 |
| F2 | D | 0.15 → 0.15 | $140.04 → $140.02 |
| F2 | E | 0.09 → 0.09 | $62.89 → $62.87 |
| F2 | F | 0.05 → 0.05 | $247.62 → $247.59 |
| F3 | G | 0.01 → 0.01 | $0.00 → $0.00, raw −$9.96 → −$9.47 |

```json
[
  {"name": "Systems Franchise", "probability": 0.35, "fair_value": 285.17},
  {"name": "Dual Franchise", "probability": 0.15, "fair_value": 404.37},
  {"name": "Open Procurement", "probability": 0.20, "fair_value": 158.36},
  {"name": "Concentrated Clusters", "probability": 0.15, "fair_value": 140.02},
  {"name": "Merchant Squeeze", "probability": 0.09, "fair_value": 62.87},
  {"name": "Merchant Interconnects", "probability": 0.05, "fair_value": 247.59},
  {"name": "Credit Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```