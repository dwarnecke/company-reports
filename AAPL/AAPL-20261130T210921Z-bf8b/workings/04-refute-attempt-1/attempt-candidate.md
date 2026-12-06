# 04 Refute | Apple Inc. (AAPL)

The corrected probability-weighted value is **$142.21 per share**, down **$3.44** from Model’s $145.65. The independent rebuild reproduced all six original values and the four sensitivity calculations before corrections. The material error was in terminal interest. The perpetuity grew owner cash at a constant rate even though the model’s own borrowing schedule made interest grow faster. The correction preserves the 9.34% discount rate, the stipulated debt share, all six outcomes and their probabilities.

I transcribed the filed balances and quarterly sales independently and used Model’s literal forecast inputs without running its valuation functions. The audit script checks both the original and corrected calculations. All linked sources were retrieved November 30, 2026. [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261130T210921Z-bf8b/workings/04-refute-recompute.ps1).

## Findings and evidence

### Baseline, timing and operating economics

The September 26, 2026 fiscal year is the latest reported trailing twelve months for every outcome, including the starting point for F. I re-summed the quarterly product and geographic sales and reconstructed operating cash flow from its signed components. The working-capital figures below are calculated from the cash-flow statement. Other amounts are filed. Operating cash flow is shown as a historical reconciliation. The forecast uses owner cash flow with SBC retained as an expense. [Apple, FY2026 Form 10-K, consolidated statements of operations and cash flows and Note 14](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

| USD bn | FY2026 / TTM | FY2025 | FY2024 |
|---|---:|---:|---:|
| Revenue | 478.834 | 416.161 | 391.035 |
| Operating income | 158.063 | 133.050 | 123.216 |
| Net income | 132.175 | 112.010 | 93.736 |
| D&A | 13.423 | 11.698 | 11.445 |
| Cash capex | 9.041 | 12.715 | 9.447 |
| Core working-capital investment | 7.444 | 4.727 | 0.170 |
| Broad operating-balance investment | 14.858 | 25.000 | −3.651 |
| SBC | 13.789 | 12.863 | 11.688 |
| Expensed R&D | 45.765 | 34.550 | 31.370 |
| Net other investing cash outflow | 2.389 | 1.480 | 1.308 |
| Reconciled operating cash flow | 145.097 | 111.482 | 118.254 |

The Treasury’s November 30 nominal 10-year par yield was **4.93%**, and Damodaran’s November 1 trailing-12-month adjusted-payout implied U.S. premium was **4.41%**. Adding the published decimals gives **0.0934**. Probabilities of 0.50, 0.15, 0.15, 0.10, 0.09 and 0.01 sum to **1.00**. The opening bridge also reproduces **14,592.305 million diluted shares**, **$86.725 billion** of September invested capital, **$81.567 billion** of September financing debt, and **$110.48131086 billion** of modeled valuation-date excess assets. The November offering establishes approximately $7.47 billion of proceeds. The amount still held at November 30 and the exact November share count remain estimates. The filing supplies no replacement for the $30 billion operating-cash reserve judgment or the neutral assumption for undisclosed net cash movements. [U.S. Treasury, November 2026 daily par yield curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1, 2026 implied ERP](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Apple, FY2026 Form 10-K, cover, balance sheet and Notes 4, 9 and 10](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple, FY2026 Q4 statements, p. 1, basic and diluted shares](https://www.apple.com/newsroom/pdfs/fy2026q4/FY26_Q4_Consolidated_Financial_Statements.pdf), [Apple, November pricing term sheet, net proceeds](https://www.sec.gov/Archives/edgar/data/320193/000114036126042173/ny20084621x3_fwp.htm).

Period 1 is a November-to-November forecast. The rebuild produces **$155.975 billion** for the full guided December quarter, with **$70.969 billion** gross profit and **$50.369 billion** EBIT. Its 8.5% revenue and Services growth, 45.5% gross margin, and $20.60 billion operating expenses sit at the midpoints of management’s ranges. The September quarter reported $114.477 billion sales and $35.631 billion EBIT. Four times those figures would give $457.908 billion and $142.524 billion. The higher period-1 levels are supported by the two included holiday-quarter portions. The December gross margin falls below September’s reported 47.9%, consistent with the loss of the refund benefit and management’s discussion of memory and Siri costs. The C, D and E shocks enter after the guided quarter. [Apple, FY2026 Q4 statements, p. 1](https://www.apple.com/newsroom/pdfs/fy2026q4/FY26_Q4_Consolidated_Financial_Statements.pdf), [Apple, November 2 earnings call, CFO December-quarter outlook and margin Q&A](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/).

The period-10 margin on the last dollar of incremental sales is **32.34% A, 34.64% B, 29.40% C, 30.43% D and 49.24% E**. The E figure comes from a narrow comparison during the assumed recovery in utilization and cost absorption. E’s total operating margin is 23.16%, and its return on new capital falls to \(r\) in the terminal period. The product and service gross margins remain consistent with the direction of each outcome. B bears paid-service delivery and engineering costs, C and D remove high-contribution revenue, and E carries more inventory and less supplier credit as the franchise weakens. These are forecast judgments. Apple’s filings show historically variable working capital, sharply higher component inventories in FY2026, and growing intangible assets. They do not provide stronger evidence for specific cash rights payments or a different cost path. The forecast also retains normalized tax below the 21% U.S. statutory rate and assigns no separate value to the California and Irish carryforwards covered by valuation allowances. [Apple, FY2026 Form 10-K, Item 7 gross margin, and Notes 6–8 and 12–13](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

All five continuing outcomes pass the operating balance-sheet and geographic revenue checks in every year. For example, A’s corrected period-10 gross operating assets and operating liabilities plus financing debt and operating equity both equal **$438.301 billion**. The audit checks those equalities before rounding, within $1. It also reproduces the period-5 ratio hold in all five cases. In E the hold cuts value below the corrected base because it removes the benefit of later cost rationalization. The corrected owner-cash bridge for period 1 is below. Negative working-capital investment represents a release.

| ID | Net income | D&A | Capex | Δ working capital | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 122.911 | 15.759 | 12.588 | −1.839 | 6.439 | 1.344 | 122.826 |
| B | 122.911 | 15.759 | 12.588 | −1.839 | 6.439 | 1.344 | 122.826 |
| C | 122.261 | 15.742 | 12.565 | −1.753 | 6.395 | 1.377 | 122.174 |
| D | 121.810 | 15.733 | 12.553 | −1.709 | 6.372 | 1.394 | 121.721 |
| E | 121.667 | 15.693 | 12.498 | 0.685 | 6.415 | 3.673 | 121.434 |

### Outcomes, competitive response and moats

- **The six outcome definitions hold.** B requires incremental paying customers and contribution after AI delivery costs, beyond the ordinary replacement and attachment in A. Apple has announced paid expanded access, but has not disclosed the conversion or economics needed to establish the modeled payer count. C and D have separate cash-flow mechanisms. Apple’s EU and Brazil terms show how app distribution and billing can open while some fees survive. The Google final judgment permits qualifying paid defaults with one-year limits, and Alphabet reports pending appeals. The two losses can co-occur under Weigh’s dominant-effect rule. E requires recurring customer switching. F requires creditor intervention. E remains profitable and covers modeled interest throughout the explicit forecast, supporting the distinction. [Apple, Siri AI launch, availability and fee notes](https://www.apple.com/newsroom/2026/09/siri-ai-a-profoundly-more-capable-and-personal-assistant-is-here/), [Apple Developer, EU business terms](https://developer.apple.com/news/?id=gmws0jgp), [Apple Developer, Brazil distribution, payment and commission terms](https://developer.apple.com/support/app-distribution-in-brazil), [U.S. District Court, Google Search Final Judgment §§ III.K–M](https://www.justice.gov/atr/media/1421546/dl), [Alphabet, Q3 2026 Form 10-Q, Note 10 “Search”](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).
- **I found no post-valuation-date evidence that changes the odds.** The shell date remained November 30. I checked Apple’s EDGAR issuer page, Newsroom and the Epic docket. The November 30 publisher partnerships were already part of Weigh’s Siri evidence. Apple’s November HomeView launch expands device attachment, and the health AI announcement is a research study about usage and trust. Neither establishes a new material cash engine. The Epic docket still schedules argument for January 11, 2027. The commissioned App Store study distinguishes digital commerce from spend that pays Apple a commission. It leaves C’s $110 billion eligible pool and 20.5% effective rate as scenario inputs. Their uncertainty belongs to the fee-migration outcome. [SEC, Apple issuer filings](https://www.sec.gov/edgar/browse/?CIK=320193&owner=exclude), [Apple, November 2026 Newsroom archive](https://www.apple.com/newsroom/archive/?month=11&year=2026), [Apple, Health AI Usage Study, purpose and design](https://www.apple.com/newsroom/2026/11/apple-launches-research-study-to-explore-the-use-of-ai-for-health/), [Supreme Court, *Apple v. Epic*, docket 25-1311](https://www.supremecourt.gov/docket/docketfiles/html/public/25-1311.html), [Analysis Group for Apple, 2025 App Store ecosystem study, Appendix Table 1](https://www.apple.com.cn/newsroom/pdfs/Apples_Global_App_Store_Ecosystem_and_Its_Growth_2025.pdf#page=13).
- **Device switching costs pass the moat test for A–D.** The CMA’s purchaser research found low switching from iOS and identified other owned devices, familiar operating-system use and data transfer as barriers. That protects replacement economics in a Products business large enough to carry the return premium. App discovery is a Services advantage, with fee capture exposed to remedies and actual migration. Search payments rely on a valuable entry point and commercial renewals. Custom silicon supports differentiation, and procurement supports access to capacity, while foundry dependence and finite supplier commitments limit standalone durability. None of those narrower mechanisms independently carries terminal \(R\). B’s extension rests on the existing device barrier and is conditional on successful paid use. E loses the group-wide barrier and retains \(R=r\). [UK CMA, Mobile Ecosystems Market Study final report, §§ 3.82–3.91 and 8.38](https://assets.publishing.service.gov.uk/media/63f61bc0d3bf7f62e8c34a02/Mobile_Ecosystems_Final_Report_amended_2.pdf), [Apple, FY2026 Form 10-K, Items 1 and 1A](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple, Broadcom multiyear agreement, July 2026 release](https://www.apple.com/newsroom/2026/07/apple-to-increase-spend-with-broadcom-to-produce-billions-more-us-chips/).
- **The return comparison and reinvestment formula hold.** Independently calculated FY2026 Apple normalized book ROIC is **162.65%** and the cited Microsoft comparison is **31.02%** using Microsoft’s rounded 19% effective rate and the stated capital definition. Apple’s small book capital base makes its historical figure a poor incremental benchmark. The **22% / 25% / 20% / 20% / 9.34%** terminal returns remain defensible scenario judgments. Period-10 growth converges within two points of each \(g\). The step-up in P11 investment is real and comes from applying \(g/R\) to P11 NOPAT. It cannot be reconciled by substituting historical book ROIC or simply extending P10 cash reinvestment. [Apple, FY2026 Form 10-K, financial statements and Notes 8–10](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Microsoft, FY2026 Form 10-K, operating results, effective-tax discussion, balance sheets and lease note](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm).

## Corrections applied

**R1 — FY2028 holiday calendar.** Apple ends its fiscal year on the last Saturday of September and places the extra week in the first quarter of a 53-week year. FY2028 ends September 30, 2028, 371 days after September 25, 2027. Its first quarter therefore ends **January 1, 2028**, after 98 days. Period 1 contains **66/98** of that quarter. At Model’s assumed daily rates, full-quarter revenue becomes **$176.207 billion**, up from the 91-day equivalent of $163.620 billion. The additional week is after November 30, 2027, so the included sales and costs are identical. [Apple, FY2026 Form 10-K, Note 1 “Basis of Presentation and Preparation”](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple Investor Relations FAQ, fiscal-year dates](https://investor.apple.com/faq/default.aspx).

**R2 — Calendar alignment of existing rights amortization.** Model used the fiscal-year expense buckets as a proxy for the November years. I apportioned the Note 6 amounts over their fiscal days. For P1, the calculation is \((299/364)\times \$6.617\text{bn}+(66/371)\times \$6.044\text{bn}=\$6.511\text{bn}\). The **$1.182 billion** estimated from September 26 through November 30 reduces opening book intangibles and operating equity. It is outside forecast expense. I kept pre-amortization operating economics fixed, dated both the expense and add-back, and rerolled borrowing, tax and balances. New rights assumptions are retained. The filed annual schedule supports this timing change, while daily expense remains an estimate. [Apple, FY2026 Form 10-K, Notes 1 and 6](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

**R3 — Terminal interest on rolled debt.** Define \(B=L(g/R)\mathrm{NOPAT}_{11}\), \(D=D_{10}\), and \(a\) as the terminal debt coupon after tax. Let \(K\) be P11 NOPAT less investment plus borrowing, before interest. In terminal year \(11+k\), opening debt is \(D+(B/g)((1+g)^k-1)\). Only the part proportional to \(B/g\) grows at \(g\). Model capitalized \((K-aD)/(r-g)\), which implicitly required \(B=gD\). The corrected value at period 10 is:

\[
TV_{10}
=\frac{K-aB/g}{r-g}-\frac{a(D-B/g)}{r}
=\frac{CF_{11}}{r-g}-\frac{a(B-gD)}{r(r-g)}.
\]

This keeps the stipulated \(L\), \(g/R\) reinvestment, operating margins, tax and opening-debt interest. I checked it against 650 years of independently rolled and discounted terminal cash flows, including in the sensitivity runs. In A, corrected P10 debt is **$139.780 billion**, while P11 borrowing is **$23.275 billion**. Debt growing at 2.75% from that opening balance would add only **$3.844 billion** in P11. The formula corrects the interest consequence of that difference without adopting Model’s alternative debt-to-sales diagnostic. The offering establishes access to capital today. It supplies no commitment to perpetual incremental funding at the implied pace, particularly in E, where the terminal debt path approaches **1.94×** EBIT interest coverage. That exposure remains visible in the corrected no-new-borrowing sensitivity. [Apple, November note pricing term sheet](https://www.sec.gov/Archives/edgar/data/320193/000114036126042173/ny20084621x3_fwp.htm), [refute terminal roll and reconciliation](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261130T210921Z-bf8b/workings/04-refute-recompute.ps1).

| ID | P11 NOPAT | P11 investment | P11 borrowing | P11 owner cash | PV P1–10 | Corrected PV terminal |
|---|---:|---:|---:|---:|---:|---:|
| A | 197.975 | 24.747 | 23.275 | 190.877 | 960.130 | 1,133.954 |
| B | 221.856 | 26.623 | 25.039 | 213.271 | 1,007.353 | 1,322.210 |
| C | 183.020 | 25.165 | 23.669 | 175.979 | 909.945 | 1,040.183 |
| D | 181.209 | 24.916 | 23.434 | 174.195 | 895.233 | 1,029.704 |
| E | 85.952 | 13.804 | 12.983 | 79.064 | 556.141 | 380.905 |

**R4 — Distress claim basis.** F originally used financing carrying amounts in the creditor waterfall. I replace the two term-note carrying amounts with disclosed principal, retaining the modeled commercial paper and finance lease claims. The September term notes were **$78.678 billion principal** versus $78.114 billion carrying value. The November issue was **$7.500 billion principal** versus approximately $7.470 billion net proceeds. Revised total claims are **$244.871 billion** against **$173.476 billion** of modeled recoveries. The unfloored discounted residual goes from **−$3.71 to −$3.74** per share. Common recovery stays at zero. The term principal correction applies without changing the carrying-value convention for going concerns. [Apple, FY2026 Form 10-K, Note 10 “Term Debt”](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple, November 9 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/320193/000114036126042798/ef20085077_8k.htm).

## Findings

Weighted effects use unrounded values and are applied sequentially.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | FY2028 Q1 should have 98 days under Apple’s [fiscal calendar policy, FY2026 Form 10-K Note 1](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm). | Confirmed, applied | $0.00000 |
| R2 | Assumption | Using fiscal amortization buckets without dating them includes pre-valuation expense in the November forecast under [Apple’s disclosed Note 6 schedule](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm). | Confirmed, applied | +$0.01514 |
| R3 | Calculation error | A single after-interest growth stream understates the interest expense generated by the [modeled terminal debt roll](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261130T210921Z-bf8b/workings/04-refute-recompute.ps1). | Confirmed, applied | −$3.45513 |
| R4 | Assumption | F’s term-note claims were understated relative to principal in [Apple’s term-debt note](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) and [November offering filing](https://www.sec.gov/Archives/edgar/data/320193/000114036126042798/ef20085077_8k.htm). | Confirmed, applied | $0.00000 |
| R5 | Calculation error | A source or arithmetic defect in the starting baseline, rate, share bridge or odds was absent in the [independent re-performance](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261130T210921Z-bf8b/workings/04-refute-recompute.ps1). | Rejected | — |
| R6 | Assumption | The period-1 growth and cost path outside the calendar correction is consistent with the [December guidance and reported September results](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/). | Rejected | — |
| R7 | Assumption | The [Apple disclosures](https://www.apple.com/newsroom/archive/?month=11&year=2026) and [Epic docket](https://www.supremecourt.gov/docket/docketfiles/html/public/25-1311.html) support distinct outcome triggers and give no basis to change the odds. | Rejected | — |
| R8 | Assumption | Eliminating the incremental return premium for A–D would disregard the device switching barriers observed in the [CMA’s mobile ecosystems study](https://assets.publishing.service.gov.uk/media/63f61bc0d3bf7f62e8c34a02/Mobile_Ecosystems_Final_Report_amended_2.pdf). | Rejected | — |
| R9 | Calculation error | The [audit](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261130T210921Z-bf8b/workings/04-refute-recompute.ps1) reproduced the declining growth paths, period-5 ratio holds and P11 \(g/R\) investment calculations. | Rejected | — |

## Workings

The middle column is Model as published. The recomputed column shows the independent reproduction before changes, followed by the corrected amount.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $154.63 | $154.63 → $151.08 |
| B | $170.98 | $170.98 → $167.21 |
| C | $144.84 | $144.84 → $141.21 |
| D | $143.08 | $143.08 → $139.49 |
| E | $73.97 | $73.97 → $71.79 |
| F | $0.00 | $0.00 → $0.00 |
| **Probability-weighted** | **$145.65** | **$145.65 → $142.21** |

## Sensitivities

All values are corrected USD per share. In E, \(R\) moves with \(r\). The no-new-borrowing run allows existing debt to refinance and correctly treats its terminal interest as level when no net debt is added. The ratio hold uses the corrected period-5 ratios. F shows zero across the checks because its common recovery stays below the floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $176.46 | $132.24 | $144.26 | $149.64 |
| B | $197.40 | $145.13 | $158.91 | $163.25 |
| C | $164.50 | $123.90 | $134.35 | $140.97 |
| D | $162.52 | $122.37 | $132.68 | $138.50 |
| E | $79.22 | $65.75 | $69.00 | $68.44 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Continuity | 0.50 | $151.08 |
| B | Siri Monetization | 0.15 | $167.21 |
| C | App Fee Reset | 0.15 | $141.21 |
| D | Search Payment Reset | 0.10 | $139.49 |
| E | Ecosystem Unbundles | 0.09 | $71.79 |
| F | Financial Restructuring | 0.01 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$142.21** |

## Change log

R1 changes the calendar presentation and R4 changes the unfloored residual. The per-share values in the outcome table are unaffected by either finding.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R2 | A | 0.50 → 0.50 | $154.63 → $154.64 |
| R2 | B | 0.15 → 0.15 | $170.98 → $170.99 |
| R2 | C | 0.15 → 0.15 | $144.84 → $144.86 |
| R2 | D | 0.10 → 0.10 | $143.08 → $143.09 |
| R2 | E | 0.09 → 0.09 | $73.97 → $73.98 |
| R3 | A | 0.50 → 0.50 | $154.64 → $151.08 |
| R3 | B | 0.15 → 0.15 | $170.99 → $167.21 |
| R3 | C | 0.15 → 0.15 | $144.86 → $141.21 |
| R3 | D | 0.10 → 0.10 | $143.09 → $139.49 |
| R3 | E | 0.09 → 0.09 | $73.98 → $71.79 |