# Intel Corporation (INTC) — Refute

**The corrected probability-weighted value is $25.87 per share as of November 30, 2026**, down $0.1120 from the independently reproduced $25.9773. The largest correction removes the extra terminal return attributed to unproven foundry advantages in A and B. The five outcome definitions and probabilities still hold.

## Findings

### The original calculations reproduce

I rebuilt the income, cash flow, debt and operating balance sheets from the filed history and the stated forecast inputs. The recomputation uses its own calculation and takes no forecast schedule totals from the Model stage. It matched all five original values and all original sensitivities. The independent script checks every annual operating balance sheet, including the sensitivity runs, to a tolerance of $0.00000000001 billion. It reproduced `121 ÷ (1.10 × 1.10) = 100` using decimal discount factors built by multiplication. [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/workings/04-refute-recompute.ps1)

The common trailing baseline is FY25 less 9M25 plus 9M26. All dollar figures below are in USD billions except per-share amounts. The first three numeric columns are sourced and the TTM column is derived. External Foundry revenue uses the third-party sales disclosures. The consolidated sales bridge eliminates internal charges. All external sources were retrieved November 30, 2026. [Intel, FY2025 Form 10-K, pp. 60 and 63 and Note 3](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm), [Intel, Q3 2026 Form 10-Q, pp. 3 and 6–7, Note 2 and MD&A pp. 33–36](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

| Baseline input | FY25 | 9M25 | 9M26 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 52.853 | 39.179 | 46.218 | 59.892 |
| Gross profit | 18.375 | 13.432 | 18.952 | 23.895 |
| Operating income | -2.214 | -2.794 | 1.182 | 1.762 |
| Consolidated net income | 0.026 | 0.359 | -11.609 | -11.942 |
| Net income to Intel common | -0.267 | 0.324 | -11.441 | -12.032 |
| Depreciation | 10.757 | 7.971 | 8.933 | 11.719 |
| Intangible amortization | 0.949 | 0.708 | 0.659 | 0.900 |
| Cash PP&E additions, investing | 14.646 | 11.158 | 10.216 | 13.704 |
| Cash PP&E additions, financing | 3.026 | 2.493 | 1.618 | 2.151 |
| SBC | 2.434 | 1.896 | 1.894 | 2.432 |
| R&D | 13.774 | 10.555 | 10.233 | 13.452 |
| SG&A | 4.624 | 3.450 | 3.243 | 4.417 |
| Client revenue | 32.228 | 24.035 | 24.701 | 32.894 |
| Data Center and AI revenue | 16.919 | 12.182 | 18.632 | 23.369 |
| External Foundry revenue | 0.307 | 0.085 | 0.878 | 1.100 |
| Foundry operating income | -10.318 | -7.809 | -6.379 | -8.888 |

TTM D&A is $12.619, gross cash capex is $15.855, and gross margin is 39.90%. The four signed TTM cash-flow changes for receivables, inventory, payables and accrued compensation are −$0.892, −$1.579, +$1.399 and +$0.040. Reversing their sum gives $1.032 of core WC investment. Including the $1.576 net use from other operating assets and liabilities gives $2.608. Third-party revenue remaining after Client, Data Center and AI, and external Foundry is $2.529. The historical $2.432 SBC remains an economic expense in the valuation, with no add-back. [Intel, FY2025 Form 10-K, pp. 60 and 63](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm), [Intel, Q3 2026 Form 10-Q, pp. 3 and 6–7](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

I verified the **4.93%** nominal 10-year Treasury par yield on November 30 and **4.41%** November 1 implied U.S. equity premium, trailing 12 months with adjusted payout. Their exact decimal sum is **0.0934**. The five weights sum to 1.00. The share bridge reproduces **5.439 billion**, consisting of 5.315 billion issued shares, 66 million noncontingent escrow shares and a 58 million dilution proxy from the quarterly increment after removing five million contingent shares. Filed debt of **$50.134** divided by **$141.772** September operating invested capital reproduces `L = 0.3536241288829952317806054792`. E independently recovers $49 against $62 of prior claims and costs in P4. The unfloored result is **−$1.6723 per share**, and common recovery is zero. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1, 2026](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Intel, Q3 2026 Form 10-Q, cover, p. 5 and Notes 3–5 and 8–9](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

### Outcomes and odds

**A, B and C remain distinct.** Microsoft confirmed multiyear Xeon supply and selected Intel’s EMIB for its own silicon. This directly supports product sales and packaging. An external wafer program must still reach repeat volume and pay enough to support leading-edge reinvestment for A to occur. Intel attributed most of Q3’s external Foundry revenue increase to a non-recurring contract, and much of its year-to-date increase to Altera’s reclassification as a customer. Intel’s 14A development commitment supports B. The economics of keeping substantial production in-house remain the dividing line between B and C. TSMC’s November 24 workshop on A14 design flows reinforces the credibility of outside supply and competition for design wins. It supplies no observed Intel customer loss or firm relative good-die cost. The evidence supports retaining A, B and C and their probabilities. [Microsoft, Microsoft and Intel Deepen Collaboration to Deliver Differentiated Azure Infrastructure, November 18, opening announcement](https://news.microsoft.com/source/2026/11/18/microsoft-and-intel-deepen-collaboration-to-deliver-differentiated-azure-infrastructure/), [Intel, Q3 2026 Form 10-Q, MD&A pp. 31 and 34–35](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), [TSMC, 2026 Europe Open Innovation Platform Ecosystem Workshop, November 24, Next-Gen Silicon Leadership](https://tsmcoip.pl-marketing.biz/attendees/2026oip/eu/)

**D and E remain distinct.** AMD and captive Arm deployments give D an observable route through repeated client and server platform losses. Existing Xeon agreements limit how quickly that can occur. E requires a forced change to the common-equity claim. Intel’s $15 billion of undrawn revolvers and its access to senior notes support an ordinary refinancing case. Purchase commitments, Arizona minimum production obligations and the restriction on $20.6 billion of Arizona SCIP PP&E support a separate distress tail. The distress waterfall could improve by $13 billion before common first receives proceeds. Actual forced-sale and settlement values are unverified. A recession, a legally contested subsidy or an input shortage changes the odds within the existing paths according to whether it affects product economics, loading or funding. I found no distinct sixth cause. The valuation and refutation both fall on November 30. The issuer’s filing and release indexes and the same-day news check yielded no later operating results, binding wafer allocation or capital event that changed a path. [AMD, Q3 2026 Form 10-Q, Data Center and Client and Gaming MD&A](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), [AWS, Graviton5 EC2 General Availability, June 30, 2026](https://aws.amazon.com/about-aws/whats-new/2026/06/ec2-c9g-c9gd-instances-graviton5-processors-available/), [Intel, Q3 2026 Form 10-Q, Notes 3, 11 and 14 and MD&A pp. 43–44](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), [Intel, All SEC Filings, newest entries](https://www.intc.com/filings-reports/all-sec-filings), [Intel, Press Releases, newest entries](https://www.intc.com/news-events/press-releases)

### The terminal moat and operating economics

The x86 qualification barrier still supports a modest return premium in A–C. Revalidating drivers, certified workloads and fleet behavior takes work, even where an instruction set is shared. Azure’s system-level collaboration is specific to shipping Intel platforms. AMD can win x86 refreshes, and Windows on Arm emulation reduces migration friction for many applications. The premium therefore applies to the value of incumbent qualification in the paths where it persists. Client and Data Center and AI account for roughly 82%, 92% and 94% of P10 sales in A, B and C. Only a subset is protected, but those are the businesses carrying their earnings. The overall 20.53% semiconductor benchmark is a ten-year normalized industry book return. It supports a reasonableness check on an 11.00% judgment and cannot establish a distinct incremental return for Intel’s foundry. Intel’s recomputed TTM return on book operating capital is about 0.99%. [Microsoft, Azure collaboration announcement, system-level capabilities](https://news.microsoft.com/source/2026/11/18/microsoft-and-intel-deepen-collaboration-to-deliver-differentiated-azure-infrastructure/), [Microsoft Learn, How emulation works on Arm, Prism and driver requirements](https://learn.microsoft.com/en-us/windows/arm/apps-on-arm-x86-emulation), [Aswath Damodaran, Return on Capital by Sector, January 2026 U.S. data, Semiconductor row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), [Intel, Q3 2025 and Q3 2026 Forms 10-Q, balance sheets and equity notes](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

**R5 is partly confirmed.** Intel’s running fabs, in-house allocation and customer design work are real. The filing also reports an $8.888 billion derived TTM Foundry operating loss, an adverse mix from higher-cost 18A wafers and no disclosed recurring external load or pricing large enough to verify the merchant economics. The Weigh stage framed merchant customer captivity as something that could emerge and selective internal advantage as something Intel would have to renew. The Model stage converted those conditions into extra terminal return above its existing x86-based 11.00% in C. A and B keep their respective sales, utilization, margins and growth paths. The incremental terminal premium for the foundry is removed. Mobileye’s qualification holds within vehicle programs. Secure Enclave is a finite, performance-linked award. Neither supports a company-wide perpetual return premium. D retains `R = r`. [Intel, Q3 2026 Form 10-Q, Notes 2 and 4 and MD&A pp. 31 and 34–36](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), [Mobileye, Q3 2026 Results, Business Highlights](https://ir.mobileye.com/news-releases/news-release-details/mobileye-releases-third-quarter-2026-results-updates-guidance), [02-weigh.md, moat assumptions](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/02-weigh.md)

The original P1–P6 incremental EBIT per additional sales dollar was **$0.53 in A, $0.57 in B and $0.61 in C**. Those high transition rates require overhead absorption, better yields or the removal of stranded costs. They do not persist. From P6 to P10 the incremental rates are **$0.21, −$0.03 and −$0.02** as R&D continues, competitive pricing returns and gross margins fade. D’s P6–P10 incremental rate is about **$0.96** on just $1.72 of additional sales. Declining transition costs and better utilization explain the improvement. D then earns a 7.20% margin on incremental terminal sales. Direct price, mix, unit and good-die cost data are insufficient to revise these conditional margins. Low utilization and slow customer ramps remain downside within A and B. Supplier prices, asset-sale recoveries and capacity reservations remain the key spread of results within C. [Intel, Q3 2026 Form 10-Q, pp. 33–35, product and Foundry profit bridges](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), [GlobalFoundries and IBM, Microelectronics Acquisition Announcement, October 20, 2014, supply and payment terms](https://investors.gf.com/news-releases/news-release-details/globalfoundries-acquire-ibms-microelectronics-business), [03-model.md](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/03-model.md)

### Period 1, liquidity and the fade

P1 uses 26/91 of Q4 FY26, the first three FY27 quarters and 66/91 of Q4 FY27. The $15.50 Q4 midpoint and 37.1% GAAP gross margin reproduce the guidance. The projected Client decline and Server growth fit the CFO’s sequential directions and the Fab 28 impact is already in the guide. The original $8.166 Q4 gross capex is the $20 FY26 guide less $11.834 through September. It is nearly twice Q3’s $4.219. The CFO cited a near-40% sequential rise in firm equipment orders and accelerating cleanroom construction. Cash timing remains unverified. FY27 modeled sales of $67.44/$66.03/$64.95/$62.38 for A–D compare with $61.718 implied FY26 sales. The smaller FY27 gross capex increases in C and D reflect the outsourcing and demand-loss conditions, respectively. Intel’s strong spending direction describes its current plan. [Intel, Q3 2026 Earnings Release, Business Outlook and pp. 13–15](https://www.sec.gov/Archives/edgar/data/50863/000005086326000188/q326earningsrelease.htm), [Intel, Q3 2026 CEO/CFO Earnings Call Comments, pp. 5–7](https://d1io3yog0oux5.cloudfront.net/_ae41de1e3c92a2d70014908a6d92f612/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf#page=5)

I retain the prescribed borrowing rule. Management’s FY27 deleveraging objective does not specify a dollar change in gross debt or a limitation on new credit. Corrected P1 gross debt of **$52.09/$51.78/$51.23/$50.96** remains above the $50.134 opening amount. The divergence stays visible in the no-new-borrowing values. Access at modeled rates over ten years is conditional, particularly for A’s expansion and D’s refinancing. Related-party deposits of $1.7 were reported across current and long-term liabilities, with $1.2 specifically identified as long-term. That supports using the total as the starting proxy. Exact current balances and supplier prepayment runoff remain uncertain. The $10 operating cash minimum, 80% stake realization and owner funding of shortfalls are judgment or policy. D depends most on available excess cash. Secure Enclave proceeds depend on performance and are linked to share releases, so the 132 million unreleased shares are insufficient evidence to add certain net cash to the fixed-share case. [Intel, Q3 2026 Form 10-Q, Notes 4–5 and 11 and MD&A pp. 43–44](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), [Intel, Q3 2026 CEO/CFO Earnings Call Comments, p. 7](https://d1io3yog0oux5.cloudfront.net/_ae41de1e3c92a2d70014908a6d92f612/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf#page=7)

**R6 is a sensitivity formula correction.** The pre-fade freeze reproduces these P6 ratios for operating margin, capex, D&A and net WC, respectively. A **27.30/27.50/21.20/9.76%**, B **23.00/21.00/18.00/8.59%**, C **21.43/12.00/11.20/9.19%**, and D **4.34/12.60/14.90/9.91%**. Carrying all four literally into perpetuity reproduces the Model values and implies P11 investments of $9.70/$4.04/$1.66/−$0.78. D would permanently release capital while growing. The required sensitivity now holds the ratios through P10 and uses `(g/R) × P11 NOPAT` in P11 for every case. The corrected literal-freeze diagnostic is $35.01/$28.12/$28.65/$4.97. It has no effect on the base value. [03-model.md, Terminal and Equity Bridge and Sensitivities](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/03-model.md), [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/workings/04-refute-recompute.ps1)

## Corrections applied

1. **R1, Q4 operating expense.** Use Intel’s explicit **$4.90 GAAP** outlook, comprising $4.40 non-GAAP operating expense and $0.50 SBC. The Model used $4.65 including its cash transition allowance. The new basis takes Q4 normalized EBIT from $1.1005 to $0.8505 and reduces P1 EBIT by $0.07143. The model still excludes investment income and uses normalized cash tax. [Intel, Q3 2026 Earnings Release, p. 15, Supplemental Reconciliations of GAAP Operating Expenses to Non-GAAP Operating Expenses](https://www.sec.gov/Archives/edgar/data/50863/000005086326000188/q326earningsrelease.htm)
2. **R2, capitalized interest.** Remove **$0.264 per full quarter** from the guidance-anchored cash capex in the Q4 FY26 bridge and FY27 quarters because the model already charges full opening-debt interest. Intel disclosed $0.264 capitalized in Q3 and $0.806 through September. Using the Q3 run rate for the modeled quarters is a judgment. The accounting overlap is confirmed. Corrected Q4 operating cash capex is $7.902 and P1 capex falls $1.059 in all four cases. The independently specified P2–P10 operating capex inputs are already defined exclusive of financing interest. [FASB, Statement No. 95, paragraph 17(c) and footnote 7](https://storage.fasb.org/aop_fas95.pdf#page=7), [Intel, Q3 2026 Form 10-Q, Note 5, Interest and Other, Net](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
3. **R3, Altera settlement.** Put the **$0.169 current payable** in P1 and preserve the $0.046 long-term payable and $0.500 receipt in P2. Exact payment dates within the periods remain unverified. This reduces the present value of the net settlement by $0.0132 billion. Combined with R1 and R2, the estimated cash loss through November 30 is $3.999 and excess assets are **$44.7699** for A–D. [Intel, Q3 2026 Form 10-Q, Note 9, Altera Divestiture](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
4. **R4, existing tax receivable.** Align timing with the **$7.4 current and $2.5 long-term** classifications, moving $1.4 from P3 to P1. The credit is primarily AMIC. Realization may come through refund or tax offset. The corrected timing is an estimate based on classification, and neither total receipts nor the tax-rate assumptions change. Delays affect the early debt draw and liquidity in all four continuing paths, with greater consequences in D and the funding path into E. [Intel, Q3 2026 Form 10-Q, Notes 5 and 7, Government Incentives and Income Taxes](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
5. **R5 and R6, terminal and sensitivity.** Set A and B `R` to the existing x86-based **11.00%**. C remains at 11.00%, D at 9.34%. The correction flows through P10 capex, P11 reinvestment, net borrowing and interest. The fade sensitivity uses the same P11 investment formula as the base. The terminal convention discounts a single growing stream from P11. Its implied perpetual interest growth is an approximation when P11 debt additions as a share of opening debt differ from `g`. The instructed terminal formula and the separate funding sensitivity are retained. [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/workings/04-refute-recompute.ps1)

The following derived bridge uses `owner cash = common NI + D&A − capex − WC investment − other reinvestment + net borrowing`, borrowing at `L × net investment`, and interest on opening debt. The P11 investment check uses **NOPAT**, applying 22% operating tax to P11 EBIT, and matches the amount produced by the corrected base P10 ratios in each case. The discounting uses November 30 year-ends through 2036, with terminal value at P10. [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/workings/04-refute-recompute.ps1)

| ID | P1 sales | P1 EBIT | P1 capex | P1 owner cash | P10 capex | g | R | NOPAT reinvested | P11 NOPAT | P11 net investment | P11 owner cash | Terminal at P10 | PV P1–P10 | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 66.61 | 7.46 | 23.46 | -0.74 | 31.29 | 2.50% | 11.00% | 22.73% | 27.8441 | 6.3282 | 18.4712 | 270.05 | 44.00 | 110.57 |
| B | 65.43 | 6.53 | 22.83 | -1.00 | 19.19 | 2.30% | 11.00% | 20.91% | 16.2946 | 3.4070 | 9.8858 | 140.42 | 34.31 | 57.50 |
| C | 64.55 | 5.36 | 21.23 | -1.16 | 10.90 | 2.20% | 11.00% | 20.00% | 14.4688 | 2.8938 | 9.0877 | 127.28 | 37.05 | 52.12 |
| D | 62.40 | 4.02 | 20.39 | -1.94 | 6.94 | 1.20% | 9.34% | 12.85% | 3.1534 | 0.4051 | -0.2813 | -3.46 | -10.89 | -1.42 |

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The $4.65 billion Q4 operating-expense assumption falls short of the explicit $4.90 billion GAAP guidance bridge. [Intel Q3 release, p. 15](https://www.sec.gov/Archives/edgar/data/50863/000005086326000188/q326earningsrelease.htm) | Confirmed, applied | −$0.0433 |
| R2 | Calculation error | Guidance-based cash capex and full borrowing interest overlap on capitalized interest. [FASB, paragraph 17(c), footnote 7](https://storage.fasb.org/aop_fas95.pdf#page=7), [Intel Q3 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm) | Confirmed, applied | +$0.1805 |
| R3 | Assumption | The modeled P2-only Altera settlement defers the $0.169 billion payable that Intel classified as current. [Intel Q3 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm) | Partly confirmed, applied | −$0.0024 |
| R4 | Assumption | The projected P3 tax receipt defers $1.4 billion of the balance Intel classified as current, with actual cash timing still unverified. [Intel Q3 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm) | Partly confirmed, applied | +$0.0306 |
| R5 | Assumption | The additional A and B terminal return premium relies on foundry economics that the disclosed costs, utilization evidence and design commitments have yet to establish. [Intel Q3 10-Q, pp. 31 and 34–35](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), [Damodaran, U.S. Semiconductor benchmark](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) | Partly confirmed, applied | −$0.2774 |
| R6 | Calculation error | The reported pre-fade sensitivity substituted literal frozen ratios for the required P11 NOPAT investment formula. [03-model.md](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/03-model.md) | Confirmed, applied to sensitivity | $0.0000 |
| R7 | Assumption | The proposed merger of A with B is unsupported because Azure confirms packaging and Xeon commitments while independent wafer economics remain a separate test. [Microsoft, Azure collaboration, opening announcement](https://news.microsoft.com/source/2026/11/18/microsoft-and-intel-deepen-collaboration-to-deliver-differentiated-azure-infrastructure/) | Rejected | $0.0000 |
| R8 | Assumption | The CFO’s deleveraging objective supplies neither a gross-debt target nor a binding funding limit that displaces the prescribed borrowing share. [Intel Q3 CEO/CFO remarks, p. 7](https://d1io3yog0oux5.cloudfront.net/_ae41de1e3c92a2d70014908a6d92f612/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf#page=7) | Rejected | $0.0000 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Merchant Foundry | $37.3893 | $37.3893 |
| B — Selective Integration | $25.0571 | $25.0571 |
| C — Outsourced Roadmap | $24.4558 | $24.4558 |
| D — Franchise Erosion | $5.7895 | $5.7895 |
| E — Financial Restructuring | $0.0000 | $0.0000 |
| **Original weighted value** | **$25.9773** | **$25.9773** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $43.03 | $31.95 | $32.54 | $37.20 |
| B | $28.47 | $22.60 | $22.96 | $28.15 |
| C | $27.68 | $22.32 | $23.29 | $27.49 |
| D | $5.80 | $6.10 | $5.79 | $4.36 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Merchant Foundry | 0.25 | $36.65 |
| B | Selective Integration | 0.45 | $25.11 |
| C | Outsourced Roadmap | 0.20 | $24.63 |
| D | Franchise Erosion | 0.08 | $5.97 |
| E | Financial Restructuring | 0.02 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$25.87** |

### Change log

Effects are sequential. R3 changes all four unrounded values, with three of those changes smaller than the displayed cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | A | 0.25 → 0.25 | $37.39 → $37.35 |
| R1 | B | 0.45 → 0.45 | $25.06 → $25.01 |
| R1 | C | 0.20 → 0.20 | $24.46 → $24.41 |
| R1 | D | 0.08 → 0.08 | $5.79 → $5.74 |
| R2 | A | 0.25 → 0.25 | $37.35 → $37.53 |
| R2 | B | 0.45 → 0.45 | $25.01 → $25.19 |
| R2 | C | 0.20 → 0.20 | $24.41 → $24.60 |
| R2 | D | 0.08 → 0.08 | $5.74 → $5.94 |
| R3 | A | 0.25 → 0.25 | $37.53 → $37.53 |
| R3 | B | 0.45 → 0.45 | $25.19 → $25.19 |
| R3 | C | 0.20 → 0.20 | $24.60 → $24.59 |
| R3 | D | 0.08 → 0.08 | $5.94 → $5.94 |
| R4 | A | 0.25 → 0.25 | $37.53 → $37.56 |
| R4 | B | 0.45 → 0.45 | $25.19 → $25.22 |
| R4 | C | 0.20 → 0.20 | $24.59 → $24.63 |
| R4 | D | 0.08 → 0.08 | $5.94 → $5.97 |
| R5 | A | 0.25 → 0.25 | $37.56 → $36.65 |
| R5 | B | 0.45 → 0.45 | $25.22 → $25.11 |