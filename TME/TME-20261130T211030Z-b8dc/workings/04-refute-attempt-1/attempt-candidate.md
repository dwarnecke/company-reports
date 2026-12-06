# TME — Refute

**Corrected probability-weighted value is $13.25 per ADS**, down from $13.26. The independent rebuild reproduced the original $13.256592 before corrections. Two implementation fixes slightly increased value. Removing the additional terminal return premium in Audio Integration more than offset those increases. The four outcomes and their probabilities are unchanged.

## Findings and evidence

**The baseline and valuation arithmetic reproduced.** I rebuilt the trailing period as FY2025 less 9M2025 plus 9M2026. It gives revenue of **$5,172.34 million** (RMB34,410 million), core EBIT of **$1,487.37 million** (RMB9,895 million), common net income of **$1,340.66 million** (RMB8,919 million), D&A of **$243.96 million** (RMB1,623 million) and SBC of **$107.17 million** (RMB713 million). Reported operating profit reconciles to core EBIT after removing RMB989 million of deposit interest and RMB358 million of other gains. September operating invested capital reconciles from both sides of the balance sheet at RMB32,334.7 million. Funded debt of RMB22,096 million gives **L = 68.335256%**. The latest disclosed weighted diluted ordinary count divided by two gives **1,579.933851 million ADSs**. Treasury’s November 30 yield of 4.93% plus Damodaran’s November 1 premium of 4.41% gives **9.34%** exactly. The weights sum to **1.00**. Sources were retrieved November 30, 2026. [TME FY2025 Form 20-F, pp. F-4 and F-10 and Notes 8 and 29](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2026 Form 6-K, Exhibit 99.1, financial statements and reconciliations](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [Treasury daily par curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

**The near-term revenue build holds. December’s cost and cash treatment needed correction.** Estimated Q4 revenue of **$1,376.88 million** (RMB9,160 million) is 2.4% above Q3 and 6.0% above Q4 2025. Estimated Q4 core EBIT margin of 25.5% is close to Q3’s 25.6%. Management described SVIP and IP sales momentum, audio integration progress and advertising pressure. Those directions support the shared quarter estimate. The original model correctly included December 2026 and January–November 2027 in period one, but applied the scenario-year rates to December gross profit, operating expenses, capex and D&A. The corrected build uses the shared Q4 inputs for December and the scenario rates from January. The estimated October–November cash remains in the opening bridge. [TME FY2025 release, Q4 income statement](https://www.sec.gov/Archives/edgar/data/1744676/000095010326003848/dp243494_ex9901.htm), [TME Q3 2026 Form 6-K, Financial Review](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [TME Q3 2026 call, outlook and advertising Q&A](https://stockanalysis.com/quote/hkg/1698/transcripts/729927-q3-2026/), [Original model](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/03-model-dcf.ps1)

**The outcomes have distinct causes and the odds still have support.** A captures continued paid-music retention and ordinary audio economics. B requires a separately measurable cash contribution from integrating Ximalaya. Management reported better audio retention, listening and ad monetization, while the June filing described the effect on H1 net profit of an earlier close as immaterial. Together those facts support keeping B as a separate possibility and keeping a lower weight than A. Soda Music’s distribution gains and NetEase’s viable paid offering support C. TME’s reported SVIP retention gains weigh against treating paid displacement as established. Stronger audio could soften C, which already covers futures where the main music advantage erodes. D still requires a legal or credit event. The evidence supports those distinctions without a probability revision. I checked SEC, HKEX and issuer releases through the audit cutoff and found no publication after the valuation cutoff that changed an outcome. [TME H1 2026 interim statements, Note 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [TME Q3 2026 call, Ximalaya Q&A](https://stockanalysis.com/quote/hkg/1698/transcripts/729927-q3-2026/), [QuestMobile H1 2026 report, § VIII](https://www.questmobile.com.cn/research/report/2084487578531254273/), [NetEase Cloud Music H1 2026 report, MD&A](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0924/2026092400333.pdf#page=14), [TME EDGAR issuer filings](https://www.sec.gov/edgar/browse/?CIK=0001744676), [HKEX issuer announcements](https://www1.hkexnews.hk/search/titlesearch.xhtml?category=0&lang=EN&market=SEHK&stockId=1000167021)

**The existing music advantage survives in A and B. The extra premium in B fails the moat test.** Music listening history, fan privileges, shared scale and Tencent promotion offer present advantages. Their continued effectiveness is conditional. Customers can cancel, many royalties depend on usage, contracts with minimum guarantees typically last one to three years, and the selected Q3 release windows last 30 days. These facts limit the breadth of the advantage while leaving a conditional music-franchise return in A and B. Legacy membership is more than half of P10 revenue in both cases. B’s additional 100 bp relied on extending that advantage across audio. SAMR found low audience overlap and different rights and operating requirements across music and spoken audio. Its approval requires creator multi-homing and restricts exclusive rights and auto tying. The documented integration benefits support B’s operating margin. Those protections and market boundaries undermine an additional enduring return premium from audio. B therefore uses A’s **12.50% R**, with its margins and growth intact. C still uses **R = r**. The cited 14.27% U.S. Entertainment benchmark is accurate on Damodaran’s **Margins and ROC** page. The original link led to a different table. The sector average provides a broad reference for 12.50%. [TME FY2025 Form 20-F, Item 3.D and licensing accounting policy](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2026 Form 6-K, Business Highlights](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [SAMR Ximalaya decision, §§ III–VI](https://www.samr.gov.cn/fldes/tzgg/ftj/art/2026/art_871d4600a487446587a93e044216a5e5.html), [Damodaran January 2026 Margins and ROC, U.S. Entertainment row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html)

**The operating economics are demanding in identifiable places.** From P1 to P5, the corrected A and B paths earn **$0.42** and **$0.44** of additional EBIT per dollar of additional revenue. From P5 to P10 they earn **$0.25** and **$0.31**, respectively. Early leverage requires paid mix improvement and absorption of shared costs. Q3’s margin decline makes that requirement material, while FY2025’s stronger margins demonstrate that the group has operated near the modeled mature levels. In C, EBIT falls about **$0.80** per dollar of revenue lost through P5 as promotion rises and gross margin contracts. The later flattening requires the modeled overhead and selling-cost reductions. No evidence supports overriding these paths. The accounts also show actual working-capital reversals. FY2024 released **$233.89 million** (RMB1,556 million), and FY2025 used **$155.28 million** (RMB1,033 million). The September prospectus identifies **$172.86 million** (RMB1,150 million) of combined use in two H1 2026 working-capital categories. This supports keeping the C cash-use path and treating A’s and B’s advance-financing benefits as conditional. June trailing itemized capex is **$159.63 million** (RMB1,062 million). September trailing capex and cash working capital remain unverified. [TME FY2025 Form 20-F, Item 5.A and Note 29(a)](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME H1 2026 interim cash-flow statement](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [TME September 2026 prospectus, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm)

**The equity bridge reconciles. Access to cash and credit remains judgmental.** I reproduced **$7,921.07 million** of estimated November liquidity and **$8,393.37 million** of net excess assets. September debt proceeds and disclosed repurchases are already reflected in the starting balance. The audited bridge has no verified October–November repurchase amount or point-in-time diluted count to substitute. The model retains a 25% reserve on liquidity above minimum operating cash and discounts investment carrying amounts. The filings establish remittance restrictions and borrowing at subsidiaries, while leaving entity-level access to the November cash and investment pools unverified. That limits what can be inferred about debt capacity in C and asset recovery in D. D’s consolidated recovery stress reproduces **−$0.2870 unfloored**. Structural subordination makes the actual legal waterfall entity-specific. Available evidence does not establish a positive common recovery or an alternative dollar amount. [TME Q3 2026 Form 6-K, balance sheet and repurchases](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [TME FY2025 Form 20-F, Items 3.D and 4.C](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME September 2026 prospectus, Risk Factors and Liquidity](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm)

## Corrections and numerical verification

I applied the capex fade correction first, the December correction second and the B terminal-return correction third. The model’s capex interpolation originally used each intervening year’s EBIT margin to compute a moving target. The correction fixes the target at the actual P10 ratios and interpolates from P5. P10 capex and D&A ratios then reconcile to the terminal formula. After B’s `R` correction, its P10 capex ratio is **8.66% of revenue**, up from 8.31%. This is the additional investment required by the lower return for the same growth. It is above observed capex and remains an assumption about future rights and platform spending.

Corrected P1 owner cash flow is **$1,104.09 million in A, $1,086.52 million in B and $918.19 million in C**. The independent calculation checks that each operating balance sheet balances and that the owner cash formula reconciles in every year and sensitivity. It carries SBC as expense, refinances opening debt and charges interest on opening debt. None of the final going concerns needs a common capital contribution. The P5 ratio freeze and the rate and borrowing sensitivities were rerun with the corrections. [Independent audit and full schedules](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/04-refute-audit.ps1)

| ID | P11 NOPAT | g / R | Required net investment | P11 common NI | P11 net borrowing | P11 owner CF | PV of explicit CF | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1,673.19 | 16.00% | 267.71 | 1,504.60 | 182.94 | 1,419.83 | 7,992.83 | 7,920.45 |
| B | 2,084.21 | 20.00% | 416.84 | 1,889.41 | 284.85 | 1,757.42 | 8,968.32 | 10,520.30 |
| C | 733.67 | 10.71% | 78.55 | 574.11 | 53.68 | 549.24 | 4,241.13 | 2,696.53 |

The P11 investment check uses `(g / R) × NOPAT` and independently reconciles to the capex, D&A and working-capital roll at base ratios. The dollar schedules are in USD millions. The terminal perpetuity uses the prescribed P11 owner flow and `r − g` denominator. The equity bridge is added once.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The capex fade used a moving endpoint in P6–P9 instead of the stated P10 endpoint. [Original model](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/03-model-dcf.ps1) | Confirmed, applied | +$0.000201 |
| R2 | Calculation error | P1 applied scenario-year cost and reinvestment rates to December 2026 despite the shared Q4 operating assumptions. [Original model](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/03-model-dcf.ps1) | Confirmed, applied | +$0.001572 |
| R3 | Assumption | Separate audience and rights markets and binding remedies undermine B’s incremental terminal return premium while leaving the shared music moat intact. [SAMR decision, §§ III–VI](https://www.samr.gov.cn/fldes/tzgg/ftj/art/2026/art_871d4600a487446587a93e044216a5e5.html) | Partly confirmed, applied | −$0.007852 |
| R4 | Assumption | The 14.27% benchmark is on Damodaran’s Margins and ROC page and the model cited a different table. [Correct sector table](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html) | Confirmed, applied | $0.000000 |
| R5 | Assumption | The objection to separate A and B outcomes fails because repeat audio cash earnings have a distinct mechanism and remain uncertain in the filed economics. [TME H1 2026 interim statements, Note 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm) | Rejected | — |
| R6 | Assumption | Rival audience gains establish competitive exposure while current SVIP retention evidence leaves the balance between A and C intact. [QuestMobile H1 2026 report, § VIII](https://www.questmobile.com.cn/research/report/2084487578531254273/), [TME Q3 2026 Business Highlights](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm) | Rejected | — |
| R7 | Assumption | The documented variability in working capital and creditor access supports scenario and sensitivity treatment without establishing a replacement cash-conversion or debt assumption. [TME September 2026 prospectus, Liquidity and Risk Factors](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm) | Rejected | — |
| R8 | Assumption | Subsidiary creditor priority is documented, but current asset location and available proceeds are insufficient to establish a positive D common recovery. [TME September 2026 prospectus, Structural Subordination](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm) | Rejected | — |

## Workings

Like-for-like independent replay before corrections, in USD per ADS.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Music Retention | 15.3845 | 15.3845 |
| B — Audio Integration | 17.6988 | 17.6988 |
| C — Competitive Erosion | 9.6984 | 9.6984 |
| D — Forced Restructuring | 0.0000 | 0.0000 |
| **Weighted** | **13.2566** | **13.2566** |

## Sensitivities

Corrected USD per ADS.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 16.97 | 14.18 | 14.61 | 15.57 |
| B | 19.82 | 16.03 | 16.35 | 17.69 |
| C | 10.22 | 9.29 | 9.41 | 9.65 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Music Retention | 0.50 | $15.38 |
| B | Audio Integration | 0.15 | $17.65 |
| C | Competitive Erosion | 0.30 | $9.70 |
| D | Forced Restructuring | 0.05 | $0.00 |
| | **Probability-weighted** | **1.00** | **$13.25** |

## Change log

Values are sequential and shown to the cent. Some corrections are smaller than one cent per outcome. The weighted result uses unrounded values.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | A | 0.50 → 0.50 | $15.38 → $15.39 |
| R1 | B | 0.15 → 0.15 | $17.70 → $17.70 |
| R1 | C | 0.30 → 0.30 | $9.70 → $9.70 |
| R2 | A | 0.50 → 0.50 | $15.39 → $15.38 |
| R2 | B | 0.15 → 0.15 | $17.70 → $17.70 |
| R2 | C | 0.30 → 0.30 | $9.70 → $9.70 |
| R3 | B | 0.15 → 0.15 | $17.70 → $17.65 |