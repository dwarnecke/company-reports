# 04 Refute — NVIDIA Corporation

The corrected probability-weighted value is **$286.14 per share**, down **$0.5834** before rounding from the independently reproduced Model value of $286.7250. The main corrections are NVIDIA’s completed Anthropic investment and the filed Hugging Face purchase consideration. Two smaller corrections affect tax and refinancing timing. The six outcomes and their probabilities survive the review.

## Findings

**The independent rebuild reproduces the original model.** I used the original filings for the historical inputs, read only the scenario assumptions from the Model script, and rebuilt the cash flows and operating balance sheets separately. The original six values and all four sensitivities reproduced. All 100 original income and cash-flow schedule rows matched within display rounding. I calculated owner cash first from the operating-equity roll-forward and then checked it against net income plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. The rebuilt schedules reconcile every year, including the no-new-borrowing and frozen-ratio runs. [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261130T211023Z-cc9a/workings/04-refute-recompute.ps1)

**The reported baseline, dates and discount rate hold.** FY26 plus nine months FY27 less nine months FY26 gives TTM revenue **$361.808 billion**, gross profit **$271.069 billion**, operating income **$239.090 billion**, net income **$226.257 billion**, R&D **$26.341 billion**, SG&A **$5.638 billion**, D&A **$4.190 billion**, SBC **$7.675 billion**, and cash capex **$10.291 billion** including asset principal. Five-line working-capital use is **$55.482 billion**, or **$51.082 billion** including other long-term liabilities. Acquisitions and other were **$3.196 billion** and separately identified Groq payments were **$15.944 billion**. Operating cash flow less cash capex was **$148.572 billion**, a reported-cash bridge distinct from the forecast owner-cash measure. The October operating capital of **$144.095 billion** and carrying debt of **$32.371 billion** give \(L=22.465040\%\) displayed. The **24.186 billion** share count is the October quarter’s diluted weighted average and remains the valuation proxy. Treasury’s November 30 nominal 10-year yield of **4.93%** plus Damodaran’s November 1 adjusted-payout implied premium of **4.41%** gives \(r=0.0934\) exactly. The six probabilities sum to **1.00**. [NVIDIA, FY26 Form 10-K, pp. 51 and 55](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [NVIDIA, Q3 FY27 Supplemental Financial Information, income, balance sheet and cash-flow statements](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm) · [U.S. Treasury, daily nominal par curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Damodaran, Equity Risk Premiums, November 1, 2026](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

**Period 1 and the fade hold under the stated assumptions.** Revenue of $115.844 billion in the latest 13-week quarter was **$8.911 billion per week**. The 14-week $130 billion Q4 guide implies **$9.286 billion per week**, up **4.20%**. Period 1 contains 62 of those 98 days and 303 days of FY28. This reproduces **$82.245 billion** of FY27 Q4 revenue after the cutoff and **$681.470 / $644.536 / $628.580 / $587.992 / $610.278 billion** of P1 sales for A–E. A’s full FY28 growth of **74.90%** matches management’s approximately 75% outlook. B–E make identifiable departures for custom silicon, merchant portability, funded deployment delays and restricted access. P10 growth is within two points of \(g\) in all five cases. Freezing the P5 cost and working-capital drivers improves A, B, C and E and lowers D because D still has stressed collections and margins at P5. [NVIDIA, Q3 FY27 CFO Commentary, Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [NVIDIA, November 17 earnings call, prepared FY28 outlook, pp. 3 and 7](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf)

**The outcome distinctions survive.** Custom silicon in B diverts purchases before they reach the merchant market. C puts merchant replacement purchases themselves up for bid, which changes pricing power on the remaining sales. Anthropic’s architecture supports both possibilities, as well as continued demand for NVIDIA. Its completed IPO and concurrent placement show access to substantial outside capital and weaken a claim that demand from this buyer depends entirely on NVIDIA. They do not settle financing at the project level. Nscale reported bringing a first Rubin system online, while its prospectus still described its separate Anthropic deployment financing as uncommitted. I found a planned date for NVIDIA’s separate $1 billion Nscale subscription and could not verify settlement, so it remains an exposure in the credit analysis rather than a booked November asset. SB Energy’s largest guarantees start on ready-for-service phases and can terminate on conditions including OpenAI achieving a satisfactory credit rating. These facts support a distinct D without requiring every financed project to fail. E still requires an actual, lasting restriction beyond the China assumptions already in guidance. F requires distress at NVIDIA itself and remains a separate recovery case. Shared shocks can operate inside these outcomes. The Weigh precedence handles overlaps without changing the probabilities. [Anthropic, final prospectus, Business, compute architecture](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic, November Form 8-K, Items 3.02 and 8.01](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm) · [Nscale, November 12 Form S-1/A, Anthropic Services Agreements and NVIDIA Sale](https://www.sec.gov/Archives/edgar/data/2110365/000119312526458722/ck0002110365-20261112.htm) · [Nscale, November 18, first Vera Rubin NVL72 deployment](https://www.nscale.com/blog/nscale-brings-up-its-first-nvidia-vera-rubin-nvl72) · [NVIDIA, Q2 FY27 Form 10-Q, MD&A, guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

**The moat evidence supports keeping the existing \(R\) choices, with a narrower claim for CUDA than for the whole platform.** The European Commission found switching friction for existing workloads and described multi-sourcing for new demand. AMD reports live workloads on early Helios racks, and Broadcom’s Google agreement extends custom silicon into networking and racks. Those are real routes around NVIDIA’s barriers. They do not yet establish equivalent replacement economics across the installed base. In the forecasts that retain an excess return, Compute & Networking is **90.63%–96.44% of P10 revenue**. Dedicated supplier capacity and project exclusivity apply to specified contracts and sites, and neither carries the terminal return. A’s 24% is above the normalized semiconductor benchmark of **20.53%** and below the lease- and R&D-adjusted **27.23%**. B’s 20% and D/E’s 18% recognize a smaller reach for the moat. C applies \(R=r\). I found evidence to challenge the durability of each premium, but no primary evidence that fixes a different marginal return. [European Commission, NVIDIA/Run:ai decision M.11766, recitals 136–158](https://ec.europa.eu/competition/mergers/cases1/202516/M_11766_10599589_2740_3.pdf) · [AMD, Q3 2026 earnings release, Helios and ROCm highlights](https://www.sec.gov/Archives/edgar/data/2488/000000248826000188/q32026991.htm) · [Broadcom, April 6 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1730168/000119312526144028/d87999d8k.htm) · [Damodaran, January 2026 Return on Capital by Industry, Semiconductor row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

**The economics are demanding and internally consistent.** In the original forecast, A’s incremental EBIT per added sales dollar falls from **64.18% in P2 to 32.62% in P10** as gross margin fades and engineering and selling costs rise. C’s P10 incremental EBIT margin is **–16.79%** because pricing and mix deteriorate while revenue still grows. D’s working-capital release follows its inventory and collections stress. These paths pass the arithmetic check and can coexist with different returns on new capital. Every P11 net-investment amount recomputes from **\((g/R)\times\mathrm{NOPAT}\)**. The late other-investment allowance is large and follows that economic requirement. NVIDIA’s prepayments establish that productive investment can extend beyond conventional capex, while the available filings leave the future composition and timing uncertain. The 5.50% refinancing assumption and 22.465040% funding share remain conventions supported by current issuer access, with no future lending commitment in any scenario. The no-new-borrowing sensitivity covers that dependence. SBC remains an expense, with the phased Hugging Face retention charge described below. [NVIDIA, Q3 CFO Commentary, margins, commitments and collections](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [NVIDIA, November 17 supply-chain announcement, substrate and packaging prepayments](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Expands-Commitments-With-Supply-Chain-Partners-to-Support-AI-Infrastructure-Buildout/default.aspx) · [NVIDIA, June 2026 offering term sheet, 2036 notes and spread](https://www.sec.gov/Archives/edgar/data/1045810/000119312526271326/d49394dfwp.htm)

The review date and valuation date are both **November 30, 2026**. I found no verified later-dated filing or result for the October Form 10-Q or the congressional interviews. The Senate lists Huang at its December 3 export-control hearing, an observation for E. A scheduled hearing leaves the market-access outcome unresolved. All cited sources were retrieved November 30. [NVIDIA, Financial Reports, latest reporting section](https://investor.nvidia.com/financial-info/financial-reports/) · [Senate Banking Committee, December 3 export-controls hearing notice](https://www.banking.senate.gov/hearings/protecting-americas-ai-advantage-oversight-of-us-export-controls)

## Corrections

**R1 · Include the completed Anthropic investment in the November bridge.** Anthropic’s prospectus specifies **120,481,927 Class N shares at $83** for NVIDIA, and its Form 8-K confirms the **November 20** close with NVIDIA among the purchasers. The transaction uses **$9.999999941 billion** of cash and adds a restricted, unlisted security with a path to conversion into listed Class A on qualifying transfers. I apply the Model’s existing **40% nonmarketable haircut** to the new position, a valuation judgment rather than a quoted price. The cash transfer and retained investment value reduce excess assets by **$4.000 billion**, from **$133.516 billion to $129.516 billion**. The operating balance sheet and \(L\) still use the same reported October basis. [Anthropic, November 18 final prospectus, The Offering, Class N placement table](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic, November Form 8-K, Item 3.02, closing and resale terms](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm)

**R2 · Schedule the disclosed Hugging Face consideration.** Weigh corrected the announcement date. The earlier research still missed the September filing that provides the economics, and Model’s ordinary reinvestment allowance did not schedule the acquisition. NVIDIA’s September 3 filing gives **approximately $11.9 billion payable to sellers**, subject to adjustments, and **up to $1 billion of employee retention equity**, with closing expected in the first half of 2027 subject to approvals. For each going concern, I assume closing at the end of that half and charge $11.9 billion of P1 economic reinvestment above the ordinary recurring allowance. The operating asset roll adds the purchase, and the established \(L\) rule supplies its modeled debt share. The filing leaves the payment mix and purchase-price allocation unknown. Economic cost is the relevant input under the constant-share convention. The retention judgment uses **$0.5 billion**, half the cap, over **48 months**, based on NVIDIA’s ordinary award vesting. It remains an expense. The filing supplies no standalone target cash-flow schedule, so the correction keeps the already modeled platform paths and adds zero separately quantified synergies. If approval fails, the cost falls away within the affected going concern. The distressed case uses a separate recovery pool. [NVIDIA, September 3 Form 8-K, Item 8.01, Hugging Face terms and timing](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm) · [NVIDIA, FY26 Form 10-K, stock-based compensation note, award vesting](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

**R3 · Apply tax to the pretax earnings of each stub.** Model blended rates using revenue weights. The FY27 and FY28 parts of P1 have different pretax margins. I applied each rate to its own pretax income using time-apportioned opening interest. A–D have the same rate across both stubs. For E, P1 tax after R2 falls from **$66.803221 billion to $66.796210 billion**. [NVIDIA, Q3 CFO Commentary, Income Tax and Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261130T211023Z-cc9a/workings/04-refute-recompute.ps1)

**R4 · Refinance on the filed maturity dates.** The calendar-year shortcut charged the original coupon for the entire annual period ending in the maturity year. The April and June maturities precede the November cash-flow dates. I allocate interest on opening debt between the original coupon through maturity and 5.50% thereafter. P2 interest in A, for example, rises from **$2.602951 billion to $2.645527 billion** after R2. Debt principal and the refinancing rate are unchanged. [NVIDIA, March 2020 notes prospectus, maturity terms](https://www.sec.gov/Archives/edgar/data/1045810/000119312520088971/d895732d424b5.htm) · [NVIDIA, June 2021 pricing term sheet, maturity terms](https://www.sec.gov/Archives/edgar/data/1045810/000119312521190194/d156173dfwp.htm) · [NVIDIA, June 2026 notes prospectus, maturity terms](https://www.sec.gov/Archives/edgar/data/1045810/000119312526273139/d118718d424b5.htm)

**R5 · Correct the tax-period label.** The 17.4% effective tax observation is for the quarter ended **October 25, 2026**. The numeric input already used the October quarter. [NVIDIA, Q3 FY27 CFO Commentary, Income Tax](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

The corrected cash and terminal checks below use USD billions. I discounted year-end owner cash and terminal value by repeated multiplication at \(r\), added corrected excess assets, and divided by 24.186 billion shares. F’s assumed $29.5 billion deficit at P4 independently discounts to **–$0.8534 per share unfloored** and **$0.00 floored**.

| ID | P1 net investment | P1 new debt | P1 owner cash | P10 owner cash | P11 NOPAT | P11 net investment | P11 owner cash | PV explicit | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 96.257 | 21.624 | 282.163 | 782.012 | 921.738 | 134.420 | 808.364 | 3701.750 | 5667.653 |
| B | 85.662 | 19.244 | 265.755 | 463.119 | 546.387 | 81.958 | 476.387 | 2596.981 | 3076.661 |
| C | 78.049 | 17.534 | 258.105 | 239.948 | 299.279 | 64.085 | 244.211 | 1931.305 | 1362.318 |
| D | 76.858 | 17.266 | 234.776 | 264.408 | 316.862 | 52.810 | 271.928 | 1477.367 | 1756.202 |
| E | 70.655 | 15.873 | 250.945 | 285.563 | 337.452 | 51.555 | 293.026 | 1737.689 | 1820.665 |

## Findings

Effects are sequential, probability-weighted USD per share before display rounding.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The November bridge omitted NVIDIA’s completed $10 billion Anthropic subscription. [Anthropic, November Form 8-K, Item 3.02](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm) | Confirmed, applied | –$0.163731 |
| R2 | Assumption | The P1 forecast omitted the filed Hugging Face consideration and separate capped retention program. [NVIDIA, September 3 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm) | Confirmed, applied | –$0.416245 |
| R3 | Calculation error | The P1 tax blend applied revenue weights to rates that belong on separate pretax bases. [Independent recomputation, P1 tax](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261130T211023Z-cc9a/workings/04-refute-recompute.ps1) | Confirmed, applied | +$0.000024 |
| R4 | Assumption | The year-end coupon convention missed the April and June refinancing dates inside forecast years. [NVIDIA, 2020 note prospectus and 2026 note prospectus, maturities](https://www.sec.gov/Archives/edgar/data/1045810/000119312526273139/d118718d424b5.htm) | Confirmed, applied | –$0.003428 |
| R5 | Calculation error | Model’s tax paragraph mislabeled the October 25 quarter as September. [NVIDIA, Q3 CFO Commentary, Income Tax](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) | Confirmed, applied | $0 |
| R6 | Assumption | Evidence supports both substitution by customer-owned chips and competition for merchant replacements, so it does not support merging B and C. [Anthropic, final prospectus, compute architecture](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) | Rejected | $0 |
| R7 | Assumption | Early Helios deployment and multi-sourcing do not establish that porting costs have disappeared across the installed base. [European Commission, NVIDIA/Run:ai decision, recitals 136–158](https://ec.europa.eu/competition/mergers/cases1/202516/M_11766_10599589_2740_3.pdf) | Rejected | $0 |
| R8 | Assumption | Peer-return differences and NVIDIA’s inflated historical book returns do not establish a replacement for the five terminal \(R\) inputs. [Damodaran, Semiconductor return on capital row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) | Rejected | $0 |
| R9 | Assumption | Verified customer funding and phased guarantees do not settle the broader project-credit exposure enough to change D or F. [NVIDIA, Q3 CFO Commentary, Guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) | Rejected | $0 |
| R10 | Assumption | The scheduled congressional hearing supplies no binding market-access result that changes E. [Senate Banking Committee, December 3 hearing notice](https://www.banking.senate.gov/hearings/protecting-americas-ai-advantage-oversight-of-us-export-controls) | Rejected | $0 |

## Workings

The recomputed column uses the original assumptions, before applying R1–R4.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Integrated Platform | $393.34 | $393.34 |
| B · Custom Silicon | $240.53 | $240.53 |
| C · Portable Workloads | $142.12 | $142.12 |
| D · Project Credit Losses | $139.64 | $139.64 |
| E · Restricted Market Access | $153.07 | $153.07 |
| F · Financial Restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$286.73** | **$286.73** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $476.41 | $333.59 | $382.52 | $421.34 |
| B | $283.52 | $208.17 | $233.89 | $259.32 |
| C | $158.42 | $128.11 | $137.16 | $168.88 |
| D | $163.78 | $121.05 | $135.27 | $133.76 |
| E | $177.77 | $133.81 | $148.73 | $156.95 |
| **Probability-weighted, including F at zero** | **$343.13** | **$245.39** | **$278.67** | **$306.93** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.50 | $392.74 |
| B | Custom Silicon | 0.20 | $239.94 |
| C | Portable Workloads | 0.10 | $141.53 |
| D | Project Credit Losses | 0.10 | $139.05 |
| E | Restricted Market Access | 0.09 | $152.48 |
| F | Financial Restructuring | 0.01 | $0.00 |
| | **Probability-weighted** | **1.00** | **$286.14** |

## Change log

Rows with the same displayed before and after value changed by less than one cent. R5 changed the reporting label only.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.50 → 0.50 | $393.34 → $393.17 |
| R1 | B | 0.20 → 0.20 | $240.53 → $240.36 |
| R1 | C | 0.10 → 0.10 | $142.12 → $141.95 |
| R1 | D | 0.10 → 0.10 | $139.64 → $139.47 |
| R1 | E | 0.09 → 0.09 | $153.07 → $152.90 |
| R2 | A | 0.50 → 0.50 | $393.17 → $392.75 |
| R2 | B | 0.20 → 0.20 | $240.36 → $239.94 |
| R2 | C | 0.10 → 0.10 | $141.95 → $141.54 |
| R2 | D | 0.10 → 0.10 | $139.47 → $139.05 |
| R2 | E | 0.09 → 0.09 | $152.90 → $152.48 |
| R3 | E | 0.09 → 0.09 | $152.48 → $152.48 |
| R4 | A | 0.50 → 0.50 | $392.75 → $392.74 |
| R4 | B | 0.20 → 0.20 | $239.94 → $239.94 |
| R4 | C | 0.10 → 0.10 | $141.54 → $141.53 |
| R4 | D | 0.10 → 0.10 | $139.05 → $139.05 |
| R4 | E | 0.09 → 0.09 | $152.48 → $152.48 |