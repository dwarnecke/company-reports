# Adobe Inc. (ADBE) | Refute

**The independent rebuild reproduces the $374.34 probability-weighted value per diluted share.** I corrected the evidence record for Figma’s competitive history, Adobe’s credit facility and the timing of settlement benefits. I also verified the limitation in the terminal interest calculation. The evidence supports carrying forward all five outcomes, their probabilities and their modeled values.

## Findings and working

### Source and arithmetic checks

I checked public sources through November 30, 2026, the valuation date. Adobe’s same-day announcement scheduled FY2026 results for December 9. I found no subsequent filing, release or news available at the audit cutoff that changed an outcome. The August 28 Form 10-Q therefore remains the latest reported balance sheet, and the Q4 bridge remains an estimate. All public sources below were retrieved November 30, 2026. [Adobe, November 30 earnings-date release, opening paragraph, distributed by Business Wire and reproduced by KTTC](https://kttc.marketminute.com/article/bizwire-2026-11-30-adobe-to-announce-q4-and-fy2026-earnings-results-on-dec-9-2026) · [SEC EDGAR, Adobe filings index](https://www.sec.gov/edgar/browse/?CIK=796343&owner=exclude)

The November 30 Treasury row gives **4.93%** in the nominal 10-year column. Damodaran’s latest posted monthly adjusted-payout observation was **4.41%** on November 1. The decimal sum is **0.0934**. The weights sum to **1.00**. Repeated multiplication gives a period-10 discount factor of **0.4094579469**. The independent PowerShell run compared **120 annual rows and 1,240 displayed amounts**, with every amount within its printed rounding. I also rolled gross operating assets, operating liabilities, debt and retained equity independently. Every annual balance sheet balances to the cent in the base runs and the four sensitivities. [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, November 1 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/04-refute-recompute.ps1)

All cases share the same filed history. I rebuilt the trailing period as FY2025 plus 9M FY2026 less 9M FY2025. In USD millions, this gives **25,970 revenue**, **23,179 gross profit**, **9,271 EBIT**, **7,284 net income**, **766 D&A and accretion**, **2,071 SBC**, **214 capex**, **1,560 cash acquisitions net of acquired cash** and **10,806 operating cash flow**. The five non-tax operating asset and liability lines yield **−498 of working-capital investment**, with the negative sign denoting a cash source. Net debt cash issuance was **243**. Adding back the separately identified **92** of contingencies, **70** of goodwill impairment and **25** of deal costs gives **9,458** adjusted EBIT and a **36.42%** margin. The mixed long-term investment and intangible cash-flow line again splices to **−2** on an outflow basis. Its composition remains too broad to measure standalone intangible purchases. Forecast owner cash retains SBC expense. The reported **$4.03 billion** of unrecognized stock compensation over a weighted average **2.50 years** also supports treating equity awards as a continuing cost. [Adobe, FY2025 Form 10-K, pp. 48 and 51 and Note 8](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, pp. 4 and 8, Note 9, Stock-Based Compensation, and Note 15](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

### Period 1, cash and lending

FY2026 ended November 27. Applying management’s **$6.825 billion** Q4 midpoint to reported nine-month revenue gives **$26.601 billion** for FY2026, including **$18.257 billion Creative**, **$7.480 billion Business** and **$0.864 billion Other**. The $6.825 billion midpoint is **10.19%** above prior Q4 and slightly above Q3 actual revenue of **$6.760 billion**, a **$27.040 billion** annualized run rate. Management’s Q4 **34.0%** GAAP margin is below the Q3 actual **34.82%**. The first forecast year contains **365 of FY2027’s 371 days**. The rebuild applies the stated group drivers to the 52-week base and makes the calendar adjustment before discounting the cash at November 30, 2027. The contract base supports growth in all four paths initially. C slows as customers move new work, while D takes an early margin hit from serving costs. [Adobe, FY2025 Form 10-K, Note 1, fiscal calendar](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, p. 4 and Item 2, Subscription Revenue](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Adobe, Q3 FY2026 earnings release, Q4 targets and GAAP margin reconciliation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm)

The following period-1 amounts are independently derived in USD billions. Other reinvestment combines capitalized commissions and cash acquisitions. Owner cash equals net income plus D&A, less capex, working-capital investment and other reinvestment, plus net debt.

| ID | Revenue | EBIT margin | Net income | D&A | Capex | WC investment | Other reinvestment | Net debt | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 29.196 | 35.26% | 7.807 | 0.815 | 0.277 | −0.581 | 0.496 | −0.294 | 8.136 |
| B | 29.545 | 34.09% | 7.633 | 0.830 | 0.325 | −0.295 | 0.635 | −0.078 | 7.719 |
| C | 28.314 | 34.13% | 7.314 | 0.802 | 0.269 | 0.173 | 0.368 | 0.004 | 7.309 |
| D | 29.067 | 33.43% | 7.357 | 0.819 | 0.305 | −0.487 | 0.509 | −0.232 | 7.617 |

The cash bridge starts at **$5,639 million** of August liquidity and adds **$3,095.575 million** of estimated Q4 operating cash. It deducts **$55 million** capex, **$340 million** Topaz consideration, **$2,200 million** repurchases and **$100 million** of award withholding. This reproduces **$6,039.575 million** of opening liquidity and **$5,039.575 million** of excess after the **$1,000 million** operating reserve. The comparable prior-Q4 cash figures are **$3,160 million** operating cash, **$2,474 million** repurchases and **$94 million** award withholding. These anchors support the scale of the bridge. Actual post-August cash movements, the minimum reserve, any trapped cash and the realizable value of private investments remain estimates or unquantified. Operating lease and employee compensation balances remain in operating capital, and the debt share reproduces as **6,363 / 13,488**. [Adobe, FY2025 Form 10-K, p. 51 and Benefit Plans note](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, pp. 3 and 8, Note 14 and Item 2, Liquidity](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Adobe, Topaz close announcement, opening paragraph](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs)

**The revolver expires before C’s peak borrowing.** Adobe’s undrawn **$1.5 billion** facility runs through **June 30, 2027**. It establishes near-term access only. In C, peak annual net borrowing of **$164 million** comes in period 5, when debt is **$6.815 billion** against **$7.959 billion** of EBIT, or **0.86×**. That supports the judgment that a profitable, smaller Adobe can obtain ordinary financing. Future access is assumed, including terminal borrowing. The explicit cash flows are positive in every going-concern year, and the zero-new-borrowing runs quantify reliance on future funding. [Adobe, Q3 FY2026 Form 10-Q, Note 14 and Item 2, Revolving Credit Agreement](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

### Outcomes, competition and the moat test

**C’s competitive precedent needs narrower wording.** The CMA found that Sketch was the first purpose-built product-design tool, that Figma Design and XD went into general release in 2016, and that some designers had used Photoshop and Illustrator for the task before dedicated tools emerged. That supports Figma winning the product-design category against Adobe XD. It does not measure how many paid Adobe editing seats Figma displaced. C retains direct evidence of a migration mechanism from Canva’s native InDesign import and Figma’s browser-based editing. Those mechanisms support the outcome without the stronger historical inference. [UK CMA, Adobe/Figma full provisional findings, paragraphs 5.24–5.26 and Chapters 6 and 8](https://assets.publishing.service.gov.uk/media/656f3c941104cf000dfa7563/Provisional_findings_report_3.pdf#page=40) · [Canva, ProSuite announcement, Affinity native INDD import](https://www.canva.com/newsroom/news/canva-prosuite-launch/) · [Figma, Q3 2026 Form 10-Q, Item 2, Figma Weave](https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm)

The alternatives still have distinct drivers. A monetizes the installed workflow. B wins a separate recurring production budget. Disney shows a real deployment and Figma shows that incremental AI use can be billed. Adobe’s own deployment profitability remains unmeasured, which belongs in the uncertainty around B. C loses workflow control and paid demand. D keeps paid demand while supplier economics weaken gross profit. Higher Adobe hosting costs and Snowflake’s disclosed provider dependence make D distinct from competitive churn. E requires failure to refinance after a severe company-specific cash shock. Under its modeled claims and non-franchise proceeds, franchise proceeds would need to exceed **$5.654 billion** for the first dollar to reach common. The assumed **$3.000 billion** yields an unfloored **−$6.24 per share** in present value and a **$0.00** common recovery. A recession, a delayed product launch and stronger or weaker conversion fit within these paths. I found no basis to add an outcome or change a weight. [Adobe and Disney, November alliance release, Imagineering deployment](https://news.adobe.com/news/2026/11/adobe-and-the-walt-disney-company-alliance) · [Figma, Q3 2026 Form 10-Q, Item 2, AI credit billing](https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm) · [Adobe, Q3 FY2026 Form 10-Q, Subscription Cost, Risk Factors and Note 14](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Snowflake, July 2026 Form 10-Q, Contractual Obligations and Provider Risk](https://www.sec.gov/Archives/edgar/data/1640147/000164014726000037/snow-20260731.htm)

The **return gate** rests on professional files, libraries, trained users and team handoffs in A and D. Those barriers are present today in a material business. The FY2024 Creative product line alone was **$12.68 billion**, though the filing does not isolate the captive professional portion. B assumes that the same switching costs extend to implemented brand, approval and delivery workflows. A single Disney deployment supports the mechanism and leaves its breadth conditional. Open PDF standards, rivals’ rights protections, better interoperability and continued model competition limit the scope of all three moat claims. C’s surviving niches do not carry a premium `R`. I reproduced Adobe’s **56.66%** FY2025 book ROIC and checked the cited peer data of **22.95%** ten-year normalized and **29.32%** lease- and R&D-adjusted after-tax ROIC. The **16%, 19% and 12%** new-capital returns in A, B and D are scenario judgments below both peer figures. The moat gate does not alter modeled margins. [Adobe, FY2024 earnings release, Fiscal Year Business Segment Highlights](https://www.sec.gov/Archives/edgar/data/796343/000079634324000250/adbeex991q424.htm) · [UK CMA, provisional findings summary, paragraphs 24–29](https://assets.publishing.service.gov.uk/media/6565c3e262180b000dce82c1/Summary_of_provisional_findings_pdfa.pdf) · [Adobe, PDF Specification, ISO 32000](https://www.adobe.com/accessibility/pdf.html) · [Google Cloud, November 18 Service Specific Terms, generative-AI indemnification](https://cloud.google.com/legal/archive/terms/service-terms/index-20261118) · [Damodaran, January 2026 Return on Capital by Industry, System & Application Software row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

### Economics, fade and terminal check

The latest reported quarter earned **23.45 cents of incremental EBIT per additional revenue dollar** year over year, well below the **44.94 cents** in A and **43.63 cents** in B from periods 1 to 10. The forecast difference comes from lower R&D and selling expense per sales dollar after the initial investment, along with the assumed ability to charge for paid usage. That makes B particularly dependent on repeatable deployment and makes A dependent on continued retention and selling efficiency. D’s **26.42 cents** reflects ongoing supplier costs. C’s EBIT recovers after period 5 partly because operating expenses fall by **$0.498 billion** as the cost base resets. These are consequential judgments, visible in the period-5 freeze test. Each final growth rate is within **0.88 percentage points** of its terminal growth rate, and capex finishes at **1.00%–1.10% of sales**. I found no primary evidence that proves a different fade, expense ratio or tax rate. The filing supports C’s **22.5%** as a scenario tax-rate judgment within observed rates. It does not establish that lower profit itself reduces the relative benefit of credits. [Adobe, Q3 FY2026 Form 10-Q, p. 4 and Item 2, Cost of Revenue, Operating Expenses and Provision for Income Taxes](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/04-refute-recompute.ps1)

Advance billings provide real operating funding. The filing identifies refundable deposits and limits the **67%** expected next-year recognition figure to qualifying RPO. This supports the direction of working-capital financing and leaves the modeled ratios sensitive to billing and product mix. The rebuilt terminal charge uses **`g/R × NOPAT`** exactly, even though negative book net investment persists through period 10. The positive step into terminal investment is the prescribed economic reinvestment charge. It is included once in owner cash. [Adobe, Q3 FY2026 Form 10-Q, Note 2, Deferred Revenue and Remaining Performance Obligations](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/04-refute-recompute.ps1)

| ID | Period-11 NOPAT ($bn) | `g / R` | Net investment ($bn) | Net borrowing ($bn) | Owner cash ($bn) | Terminal PV ($bn) | Explicit PV ($bn) |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 14.045 | 17.1875% | 2.414 | 1.139 | 12.571 | 78.106 | 66.629 |
| B | 20.916 | 17.1053% | 3.578 | 1.688 | 18.837 | 126.647 | 81.317 |
| C | 7.291 | 21.4133% | 1.561 | 0.736 | 6.145 | 34.281 | 40.673 |
| D | 11.055 | 20.8333% | 2.303 | 1.086 | 9.599 | 57.463 | 53.570 |

**The terminal interest limitation is real.** In A, rolling the first terminal borrowing into period-12 opening debt gives **$318 million** of interest. Growing the period-11 interest component at `g` within the Gordon formula implies **$262 million**. The same direction holds across A–D. Thus the prescribed shortcut can overstate tail owner cash relative to a perpetuity that explicitly rolls every year’s debt and interest. I retain the specified Gordon formula and treat this as a limitation of the convention. The zero-new-borrowing sensitivity provides the prescribed financing cross-check. [03-model.md](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/03-model.md) · [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/04-refute-recompute.ps1)

## Corrections applied

1. **R1.** Use Figma’s lead over Adobe XD as evidence of competitive entry and category leadership. Use file portability and rival workflow capability as the evidence for potential migration from Adobe’s core tools.
2. **R2.** Date the confirmed revolver capacity through June 30, 2027. Treat C’s subsequent borrowing as assumed ordinary refinancing and new credit, supported by its cash generation.
3. **R3.** Carry settlement-credit timing into the consumer conversion and cash-realization assumptions for A–D. The April order separates the **$75 million civil penalty due within 14 days** from **$75 million of offered services**. Adobe’s April 30 FAQ says eligible active annual prepaid customers receive the credit at renewal and eligible former customers can redeem through **December 31, 2027**. Benefits can therefore extend into the forecast. The disclosures give no remaining uptake, incremental cost or forgone revenue that can be deducted separately from a base that already includes part of the program. [U.S. District Court, *United States v. Adobe*, April 10, 2026, Order, § V, docket 126](https://docs.justia.com/cases/federal/district-courts/california/candce/5%3A2024cv03630/431152/126) · [Adobe, *Settlement Benefit FAQ*, active and former subscriber timing](https://helpx.adobe.com/x-productkb/policy-pricing/adobe-settlement-benefit-faq.html)
4. **R4–R5.** Carry the terminal debt limitation explicitly and describe C’s **22.5%** tax rate as a scenario judgment supported by the observed range. The filings identify foreign mix, stock compensation, state taxes and research credits as tax-rate drivers. [Adobe, Q3 FY2026 Form 10-Q, Item 2, Provision for Income Taxes](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The CMA supports Figma’s category lead over Adobe XD and leaves the extent of paid Adobe seat displacement unmeasured. [CMA, provisional findings, paragraphs 5.24–5.26 and Chapter 8](https://assets.publishing.service.gov.uk/media/656f3c941104cf000dfa7563/Provisional_findings_report_3.pdf#page=40) | Partly confirmed, applied | +$0.00 |
| R2 | Assumption | Adobe’s confirmed revolver commitment ends in June 2027, before C’s period-5 peak borrowing. [Adobe, Q3 10-Q, Item 2, Revolving Credit Agreement](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) | Confirmed, applied | +$0.00 |
| R3 | Assumption | Customer settlement benefits can extend into forecast periods, with the remaining economic cost undisclosed. [Adobe, Settlement Benefit FAQ, renewal and redemption timing](https://helpx.adobe.com/x-productkb/policy-pricing/adobe-settlement-benefit-faq.html) | Partly confirmed, applied | +$0.00 |
| R4 | Assumption | The prescribed Gordon tail implies less post-period-11 interest than rolling the modeled terminal borrowing at the same debt cost. [Independent debt-tail check](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/04-refute-recompute.ps1) | Confirmed, applied | +$0.00 |
| R5 | Assumption | The reported tax drivers support a range around C’s rate and do not establish the model’s proposed link to lower profit. [Adobe, Q3 10-Q, Item 2, Provision for Income Taxes](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) | Partly confirmed, applied | +$0.00 |
| R6 | Calculation error | The proposed baseline, discounting, timing, balance and valuation arithmetic objections fail the independent recomputation. [Independent schedule and sensitivity check](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/04-refute-recompute.ps1) | Rejected | — |
| R7 | Assumption | The evidence does not establish a contradiction that requires merging outcomes or changing their probabilities. [Adobe and Disney, deployment](https://news.adobe.com/news/2026/11/adobe-and-the-walt-disney-company-alliance) · [Canva, migration support](https://www.canva.com/newsroom/news/canva-prosuite-launch/) · [Snowflake, provider commitments](https://www.sec.gov/Archives/edgar/data/1640147/000164014726000037/snow-20260731.htm) | Rejected | — |
| R8 | Assumption | The evidence does not establish that the modeled margin fade or benchmarked returns exceed what the specified outcomes can sustain. [Adobe, Q3 10-Q, operating costs](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Damodaran, software return benchmark](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) | Rejected | — |

## Workings

USD per diluted share.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Workflow Retention | $385.02 | $385.02 |
| B · Paid AI Platform | $547.57 | $547.57 |
| C · Workflow Displacement | $205.64 | $205.64 |
| D · Supplier Squeeze | $298.39 | $298.39 |
| E · Creditor Restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$374.34** | **$374.34** |

## Sensitivities

The period-5 freeze independently holds margin, capex, D&A and net working-capital ratios from period 6 onward. Amounts are USD per diluted share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 452.22 | 335.49 | 368.18 | 374.70 |
| B | 660.27 | 466.86 | 519.63 | 513.15 |
| C | 232.20 | 184.91 | 194.83 | 191.88 |
| D | 346.96 | 262.16 | 282.59 | 282.30 |
| E | 0.00 | 0.00 | 0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Retention | 0.55 | $385.02 |
| B | Paid AI Platform | 0.20 | $547.57 |
| C | Workflow Displacement | 0.20 | $205.64 |
| D | Supplier Squeeze | 0.04 | $298.39 |
| E | Creditor Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$374.34** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| No applied finding changed a probability or value | — | — | — |