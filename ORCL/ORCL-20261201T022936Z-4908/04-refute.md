# Oracle Corporation | Refute | 30 November 2026

**Corrected probability-weighted fair value is $96.92 per NYSE common share, up from $94.87.** The independent reconstruction reproduced all five original values before corrections. The largest changes come from repricing debt at its filed maturities and limiting the minority-interest charge attributable to the OCI build-out. The five outcomes and their probabilities still hold.

Unless otherwise indicated, financial amounts are in USD billions. Filed amounts are sourced, calculations are derived, and forecast inputs and probabilities are judgments. Public sources were retrieved on **30 November 2026 Central time**. The [independent PowerShell reconstruction](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/04-refute-recompute.ps1) prints the original and corrected values, each sequential adjustment, and the annual schedule. `-Full` prints the detailed annual rows.

## Findings and evidence

### The baseline, dates and discount rate tie

I independently rebuilt the trailing twelve months as FY2026 plus the August 2026 quarter less the August 2025 quarter. The August 2026 Form 10-Q remained the latest filed financial statement at the valuation cutoff. Oracle’s November 20 Form 8-K reports annual meeting votes. The separately published operating statement of that date was already available to the weigh and model stages. The issuer and EDGAR check through retrieval identified no post-valuation operating or financing disclosure that changes an outcome. [Oracle, FY2026 Form 10-K, Item 8, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, FY2027 Q1 Form 10-Q, Part I Item 1, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle, November 20 Form 8-K, Item 5.07](https://www.sec.gov/Archives/edgar/data/1341439/000119312526470351/orcl-20261118.htm), [SEC, Oracle filing index](https://www.sec.gov/edgar/browse/?CIK=0001341439)

| Baseline line | TTM Aug. 2026, derived | FY2026 | FY2025 | FY2024 |
|---|---:|---:|---:|---:|
| Revenue | 71.776 | 67.357 | 57.399 | 52.961 |
| Operating income | 23.057 | 20.606 | 17.678 | 15.353 |
| Net income available to common | 18.736 | 16.984 | 12.443 | 10.467 |
| D&A, derived from filed depreciation and amortization | 10.881 | 9.294 | 6.174 | 6.139 |
| Cash capex | 75.660 | 55.663 | 21.215 | 6.866 |
| Ordinary operating working-capital investment, derived | 0.205 | 0.201 | 0.841 | 0.361 |
| All-in working-capital investment, including advances and tax payables, derived | −16.431 | −4.135 | 1.500 | 0.488 |
| SBC | 4.814 | 4.811 | 4.674 | 3.974 |
| Expensed R&D | 10.182 | 10.272 | 9.860 | 8.915 |
| Combined securities and other investment purchases | 1.874 | 2.039 | 1.272 | 1.066 |
| Operating cash flow | 46.940 | 31.977 | 20.821 | 18.673 |
| Operating cash flow less cash capex and financing-component advances, derived | −44.675 | −28.278 | −0.394 | 11.807 |

The TTM working-capital check sums receivables, prepaids, payables and ordinary deferrals using their cash-flow signs, then reverses the sign to express investment. Including the **$15.955** of financing-component advances and **$0.681** of tax-payable cash movements gives **−$16.431**. TTM net income still includes the **$2.7** pretax Ampere disposal gain. The valuation starts from operating drivers and excludes that gain, investment income on excess assets and discrete tax benefits from forecast earnings. The combined investment-purchases line includes securities and cannot establish capitalized operating development on its own. [Oracle, FY2026 Form 10-K, Item 7, Non-Operating Income, and Item 8, cash flows and Notes 1 and 12](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, FY2027 Q1 Form 10-Q, cash flows and Note 1](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm)

**Discount rate:** the November 30 nominal 10-year Treasury par yield of **0.0493** plus Damodaran’s November trailing-12-month adjusted-payout premium of **0.0441** gives **`r = 0.0934`** exactly. Damodaran’s next observation is dated December 1. The probabilities sum to **1.00**. The denominator is **3.182946331bn** common-equivalent shares, comprising **3.031501149bn** at the proxy record date, **0.086206897bn** issued in November, **0.034bn** of latest quarterly dilution and **0.031238285bn** at the upper mandatory preferred conversion rate. November award dilution and the ultimate conversion rate remain estimates. [U.S. Treasury, November daily par yield table, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, NYU Stern, Equity Risk Premiums, previous-month adjusted-payout field beneath December 1](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Oracle, 2026 proxy, Voting Rights](https://www.sec.gov/Archives/edgar/data/1341439/000119312526402816/orcl-20260925.htm), [Oracle, November 4 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1341439/000119312526447507/d131790d8k.htm), [Oracle, FY2027 Q1 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle, FY2026 Form 10-K, Note 10, Mandatory Convertible Preferred Stock](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm)

### The outcomes represent different causes

- **A and B both require contract delivery and collections.** A additionally requires Oracle to retain paid database and applications workloads across clouds and capture some of the economics from that distribution. AWS and Google provide live routes to customers. AWS also demonstrates successful replacement of Oracle with Aurora PostgreSQL in a complex production workload. Faster delivery, better short-term utilization and temporary delays are variations within A or B. Paid renewals and enterprise attachment after partner costs distinguish the two outcomes. [AWS, Oracle Database@AWS availability announcement](https://aws.amazon.com/about-aws/whats-new/2026/05/oracle-database-aws-available-twenty-regions/), [Google Cloud, Oracle AI Database@Google Cloud, database and Gemini integrations](https://cloud.google.com/blog/products/databases/oracle-ai-databasegoogle-cloud-whats-new-at-oracle-ai-world), [AWS, The New York Times migration case, Solution and Results](https://aws.amazon.com/solutions/case-studies/nytimes-aurora/)
- **C requires a lasting break between site obligations and customer billings.** A permanent reduction, repurposing or commercial-window loss of capacity can occur while Oracle remains solvent. Abilene’s opening and Oracle’s funding statement support A and B. The filed **$288bn** of nominal uncommenced lease commitments and the Project Jupiter permit record support a distinct reset mechanism. Amazon’s OpenAI investment supports the customer’s funding while its cloud agreement gives OpenAI another capacity source. Neither the site docket nor the issuer statements establish contract cancellation or undisclosed remedies. [Oracle, FY2027 Q1 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [New Mexico Environment Department, Project Jupiter docket, permit application 10883](https://www.env.nm.gov/public-notices/yucca-growth-infrastructure-llc-ygi-microgrid/), [Crusoe, Abilene data center opening](https://www.crusoe.ai/resources/newsroom/crusoe-announces-flagship-abilene-data-center-is-live), [Oracle, November 20 statement, funding and site progress](https://www.oracle.com/news/announcement/oracle-statement-2026-11-20/), [Amazon, September 2026 Form 10-Q, Note 2, OpenAI](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm)
- **D requires repeated replacement of the core software engine and erosion of support economics. E requires a binding funding failure.** Individual migrations establish feasibility. Broader displacement requires evidence across renewal cohorts. Closed November financing and recurring software cash support survival. The simultaneous need to fund capex, lease commitments and debt service keeps the credit event credible. If causes overlap, the original order E, D, C, then A or B assigns the outcome once. The evidence supports retaining the weights. [AWS, The New York Times migration case, Challenge and Results](https://aws.amazon.com/solutions/case-studies/nytimes-aurora/), [Oracle, FY2026 Form 10-K, Items 1 and 1A, offerings and competitive risk](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, FY2027 Q1 Form 10-Q, Note 6 and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle, November 4 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1341439/000119312526447507/d131790d8k.htm)

### The terminal returns pass the moat test, with different support by case

Database migration, validation and cutover costs protect renewal cash flow. Embedded enterprise workflows add integration and retraining costs. Those barriers have no disclosed contractual expiry and can survive a move to a new delivery platform. Successful migrations and rival applications demonstrate how they can erode. Multicloud distribution contributes to A only if Oracle keeps the paid workloads and captures the economics through renewals. The evidence establishes a live route to market. Partner economics and durability are outcome-dependent. Current GPU supply, site capacity and cost-plus provisions support contract execution, with no independent case for persistent rents on competitive compute. [Oracle, FY2026 Form 10-K, Items 1 and 1A](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, Investor Day CFO slides 14–20](https://s23.q4cdn.com/440135859/files/doc_downloads/2026/10/Oracle-Investor-Day-Meeting/vFinal/2026-Investor-Day-CFO-presentation.pdf#page=14), [AWS, The New York Times migration case](https://aws.amazon.com/solutions/case-studies/nytimes-aurora/), [CoreWeave, September 2026 Form 10-Q, Item 1A, competition and customer commitments](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

In P10, applications, support and licenses generate **$57.7bn, $49.1bn and $44.7bn** of direct contribution before shared costs in A, B and C. Consolidated gross profit after rent and property depreciation is **$178.5bn, $101.1bn and $48.4bn**, respectively. These measures establish the scale of the software franchise and use different cost bases. A’s **14.0%** return on new capital also requires paid enterprise attachment within OCI. B’s **11.5%** allows for competitive compute dilution. C’s **10.5%** rests on the surviving software franchise and selective new investment after the reset. D’s displacement path leaves the company-wide return on new capital at **9.34%**. I independently reproduced Oracle’s historical book-capital returns of **14.50%, 14.87% and 13.40%** for FY2024–FY2026, and Microsoft’s **35.14%** FY2026 book measure. The historical measures benchmark the judgments and do not measure future marginal returns. [Oracle, FY2024 Form 10-K, consolidated balance sheets](https://www.sec.gov/Archives/edgar/data/1341439/000095017024075605/orcl-20240531.htm), [Oracle, FY2026 Form 10-K, consolidated financial statements and Note 13](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Microsoft, FY2026 Form 10-K, consolidated income statements and balance sheets](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm)

### Economics, timing and funding

P1 runs from December 2026 through November 2027. The **$21.300bn** Q2 nowcast is part of the opening bridge. Against filed prior-year Q2 revenue of **$16.058bn** and cloud revenue of **$7.977bn**, its **32.6%** total growth and **68.0%** cloud growth fall inside guidance of **30–34%** and **65–71%**. Annualizing the latest filed quarter gives **$77.380bn**. A and B accelerate as accepted capacity starts billing, consistent with live delivery and the August disclosure that roughly **13% of the $664bn** backlog was expected to be recognized over the following twelve months. That schedule gives revenue visibility. Collections still depend on delivery, acceptance and payment terms. C falls below the **$90bn** FY2027 guidance because its cause is a lasting interruption. D stays near guidance while software displacement builds over successive renewals. [Oracle, FY2027 Q1 release, Q2 outlook](https://investor.oracle.com/investor-news/news-details/2026/Oracle-Announces-Q1-Results-Driven-by-Triple-Digit-Growth-in-Cloud-Infrastructure-Revenues/default.aspx), [Oracle, FY2026 Q2 Form 10-Q, statement of operations](https://www.sec.gov/Archives/edgar/data/1341439/000119312525315925/orcl-20251130.htm), [Oracle, FY2027 Q1 Form 10-Q, Note 1, remaining performance obligations](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle, October 28 Investor Day release, FY2027 outlook](https://investor.oracle.com/investor-news/news-details/2026/Oracle-Investor-Day-2026-Accelerating-Value-Creation/default.aspx)

| ID | FY2027 revenue | FY2027 H2 + FY2028 H1 revenue | P1 margin | P6 margin | P10 margin | Incremental EBIT / revenue, P6–P10 | P1–P3 owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 95.545 | 54.900 + 65.700 | 28.73% | 32.28% | 31.56% | 28.49% | −103.28 |
| B | 91.695 | 51.050 + 60.950 | 25.81% | 24.62% | 22.30% | 9.63% | −110.35 |
| C | 87.495 | 46.850 + 50.350 | 19.42% | 10.79% | 14.74% | 41.02% | −97.48 |
| D | 90.595 | 49.950 + 56.650 | 22.07% | 8.74% | 7.93% | 0.60% | −108.81 |

A keeps more incremental profit as enterprise mix and selling-cost leverage offset rent and refresh. B’s late incremental margin is much lower because the assumed decline in OCI cash contribution and rising depreciation absorb much of the overhead leverage. C’s **41.02%** is a recovery slope from a depressed P6. Gross profit improves by **$8.73bn** on **$18.18bn** of added revenue, while rent rises by **$0.90bn** and sales, R&D, G&A and SBC rise by **$1.60bn** combined. D retains a positive operating margin while support erosion and competitive OCI economics absorb almost all late incremental revenue. The latest filing supports the direction of rising infrastructure costs and lower selling expense. It gives no standalone OCI margin, so these paths remain judgments. P10 revenue growth of **3.61%, 2.99%, 2.41% and 2.25%** is within 0.31 percentage points of each case’s terminal rate. P10 economic capex remains **24.30%–28.76%** of revenue. [Oracle, FY2027 Q1 Form 10-Q, MD&A, Cloud and Software Business and Operating Expenses](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle, FY2026 Form 10-K, Note 13, Segment Information](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm)

Oracle’s stated path to positive free cash flow in H2 FY2028 and self-funded growth from FY2029 is materially stronger than the modeled early owner cash flow. The model expenses SBC, includes financed equipment in investment and explicitly reduces cash flow when customer advances unwind. Management’s release uses operating cash flow less cash capex and relies on vendor financing, upfront customer cash and customer-owned hardware. Those distinctions explain part of the gap. The disclosed terms cannot reconcile it fully or establish that owners would supply the modeled deficits. The November funding statement supports delivery in A and B, while a lasting site mismatch or binding financing failure remains assigned to C or E. The **3.0×** revolver test uses contract-defined EBITDA and net interest. Model leverage limits are lending judgments. The August filing says accounting interest on customer financing components was immaterial in the quarter. The timing and cost of future advances remain uncertain given the contract terms available. [Oracle, October 28 Investor Day release, cash-flow timeline and financing](https://investor.oracle.com/investor-news/news-details/2026/Oracle-Investor-Day-2026-Accelerating-Value-Creation/default.aspx), [Oracle, November 20 statement](https://www.oracle.com/news/announcement/oracle-statement-2026-11-20/), [Oracle, FY2027 Q1 Form 10-Q, Note 1 and MD&A, liquidity and free cash flow](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle, FY2026 Form 10-K, Note 7, revolving credit facility](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm)

## Corrections and recomputation

**R1 — Opening cash.** The original November bridge used owner cash flow as a proxy for cash already moved. It therefore deducted estimated equity-settled compensation in the period before valuation. I used the latest filed quarterly noncash SBC of **$1.127bn** as the Q2 proxy, supported by **$1.124bn** in the comparative August quarter. Estimated Q2 cash movement before the common dividend and November offerings rises from **−$13.995bn** to **−$12.868bn**. Estimated November cash and marketable securities rise to **$42.499bn**. Deducting the **$6.000bn** operating reserve and adding the filed **$2.400bn** carrying amount of nonmarketable investments gives **$38.899325bn** of excess assets. The Q2 cash balance, minimum reserve and investment realizability remain estimates. SBC remains an expense in all forecast owner cash flows. [Oracle, FY2027 Q1 Form 10-Q, cash-flow statement and Note 1, nonmarketable investments and restricted cash](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm)

**R2 and R3 — Opening-debt interest.** The original roll repriced the November 2029 and 2031 notes but missed the **$2.250bn, 7.850%** note due November 4, 2033. It now reprices at the end of P7, affecting P8 onward by **`2.250 × (scenario refinancing rate − 0.07850)`** each year. That improves A and B and lowers C and D because their replacement rates exceed the old coupon. For pre-offering debt, I replaced the flat 4.5% assumption and approximate maturity buckets with filed face amounts and coupons by November year. The P1–P10 principal sequence is **9.600 / 4.750 / 6.250 / 7.500 / 6.750 / 6.500 / 4.500 / 3.500 / 7.000 / 6.250**. The P1 amount includes a **$4.6bn** term-loan proxy from the August current reclassification. The loan and floating notes use filed May effective rates as proxies. Unallocated short-term balances continue at their opening coupon. The schedule improves the mapping of known debt. The exact November legacy debt mix and refinancing terms remain unavailable. [Oracle, November final notes supplement, cover and Maturity Dates](https://www.sec.gov/Archives/edgar/data/1341439/000119312526445846/d181336d424b2.htm), [Oracle, FY2026 Form 10-K, Note 7, borrowing schedule and Term Loan Credit Agreement 2](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, FY2027 Q1 Form 10-Q, MD&A, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm)

**R4 — Minority interest.** Oracle identifies the principal minority interests as Oracle Financial Services Software and Oracle Corporation Japan. The original charge of **0.25% of all revenue** makes their claims scale with the whole OCI build. I use **0.459363% of non-OCI revenue**, derived as TTM minority income **`(0.222 + 0.053 − 0.047)`** divided by TTM non-OCI revenue **`(71.776 − 22.142)`**. This approximates the earnings base exposed to minority claims. Oracle Japan sells cloud services, and the filings give no subsidiary split for the projected OCI expansion. The adjustment therefore remains a proxy. [Oracle, FY2026 Form 10-K, Item 7, Non-Operating Income and cloud revenue disaggregation](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, FY2027 Q1 Form 10-Q, Note 1 and MD&A, Non-Operating Income and Revenues by Offerings](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle Corporation Japan, FY2026 full-year supplemental results, p. 2, revenue disaggregation](https://www.oracle.com/jp/a/ocom/docs/jp-investor-relations/fy26q4-supplemental.pdf#page=2)

**R5 and R6 — Sensitivity calculations.** The held-ratios run freezes P6 margin, economic capex, D&A and working-capital stock ratios through P10. P11 keeps the held margin and uses the required **`(g / R) × NOPAT`** formula. The original held-ratios calculation substituted **$42.775bn, $29.366bn, −$5.893bn and $1.567bn** for A–D. The corrected investments are **$23.447bn, $13.560bn, $2.780bn and $3.265bn**. For E’s no-new-borrowing test, removing the **$9bn** hypothetical stress draw reduces senior and preferred claims from **$189.822bn** to **$180.822bn**. The estimated **$157.929bn** estate still leaves common at zero. The original base waterfall uses **$10.5bn** legacy cash flow capitalized at **`r − 1.5%`**, **$16bn** of equipment and **$8bn** of residual liquidity. These recovery assumptions are scenario judgments. [Original model, terminal and recovery routines](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/03-model-dcf.ps1), [Oracle, FY2027 Q1 Form 10-Q, Note 6 and liquidity disclosures](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm)

The initial decimal check reproduced **`121 / (1.10 × 1.10) = 100`**. I rebuilt invested capital and the financing side separately, rolled equity as opening equity plus common earnings less owner cash flow, and checked all annual operating balance sheets in the base and sensitivity runs to within **$0.000001bn**. August invested capital is **$168.241bn**, including **$134.522bn** of debt and finance leases, so **`L = 134.522 / 168.241 = 0.7995791751…`**. November operating capital of **$188.106bn** ties to **$145.822bn** of debt plus **$42.284bn** of recast equity. Changes in capex payables enter both economic capex and working-capital investment with opposite signs. Operating leases, customer advances and pensions stay in operating accounts. The **$3.3bn** disclosed lessor guarantee is contingent, and its September disposition was unavailable. It remains a funding risk in C and E. [Independent reconstruction](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/04-refute-recompute.ps1), [Oracle, FY2027 Q1 Form 10-Q, balance sheets, cash flows and Notes 1 and 6](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle, FY2026 Form 10-K, Note 9, additional lease commitments and guarantee](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm)

Each year’s owner cash flow is common net income plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. At P1 in A, those inputs are **22.169 + 22.383 − 105.850 − (−6.822) − 0.142 + 6.000**, giving **−48.617**. I discounted each year-end flow by successive multiplication by **1.0934**. The P10 divisor is **2.44225325**. Terminal interest uses P10 closing debt and its coupon run rate. The required Gordon calculation then grows aggregate owner cash flow at `g`. That convention need not produce a stable debt-to-revenue ratio immediately, so the no-new-borrowing test is material. The tax rates rise from 19% to 21%, with the modeled tax-attribute benefit recognized once as cash savings. Oracle’s **12.6%** FY2026 book rate and approximately **18.9%** cash-tax rate support treating the reported book rate as affected by discrete items. [Independent reconstruction](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/04-refute-recompute.ps1), [Oracle, FY2026 Form 10-K, Note 12, tax reconciliation, carryforwards and cash taxes](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm)

| ID | `g / R` | P11 NOPAT | P11 common NI | P11 net investment | P11 borrowing | P11 owner CF | Terminal value | PV of terminal | PV of P1–P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 23.571% | 97.232 | 79.353 | 22.919 | 18.326 | 74.759 | 1,237.736 | 506.801 | 140.384 |
| B | 24.348% | 50.442 | 34.303 | 12.282 | 9.820 | 31.842 | 486.873 | 199.354 | 15.129 |
| C | 22.857% | 16.607 | 8.291 | 3.796 | 3.035 | 7.530 | 108.504 | 44.428 | −74.633 |
| D | 23.555% | 12.588 | 3.492 | 2.965 | 2.371 | 2.898 | 40.590 | 16.620 | −92.975 |

## Findings

Weighted effects are sequential and use unrounded values. A zero effect for a sensitivity correction refers to the weighted base value.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The November cash bridge treated estimated pre-valuation noncash SBC as a cash outflow. [Oracle, FY2027 Q1 Form 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm) | Partly confirmed, applied | +$0.301 |
| R2 | Calculation error | The interest roll omitted refinancing of the $2.250bn 7.850% note due November 4, 2033. [Oracle, November final notes supplement, cover](https://www.sec.gov/Archives/edgar/data/1341439/000119312526445846/d181336d424b2.htm) | Confirmed, applied | +$0.018 |
| R3 | Assumption | The approximate legacy maturity buckets and uniform prior coupon are superseded where filed maturities and coupons identify the debt. [Oracle, FY2026 Form 10-K, Note 7](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm) | Partly confirmed, applied | +$0.683 |
| R4 | Assumption | Scaling minority claims with all consolidated revenue overstates their participation in the OCI build-out. [Oracle, FY2027 Q1 Form 10-Q, Note 1, Non-Operating Income](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm) | Partly confirmed, applied | +$1.044 |
| R5 | Calculation error | The held-ratios sensitivity overrides the required terminal investment formula. [Original model, terminal routine](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/03-model-dcf.ps1) | Confirmed, applied | $0.000 |
| R6 | Calculation error | E’s no-new-borrowing result lacked a separate waterfall excluding the $9bn stress draw. [Original model, recovery routine](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/03-model-dcf.ps1) | Confirmed, applied | $0.000 |
| R7 | Assumption | Closed financing and Abilene delivery establish that the capacity reset and credit event can be removed. [Oracle, November 20 statement](https://www.oracle.com/news/announcement/oracle-statement-2026-11-20/), [Oracle, FY2027 Q1 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm) | Rejected | — |
| R8 | Assumption | Competitive multicloud distribution removes the installed software barriers that support above-hurdle returns in A–C. [AWS, Database@AWS availability](https://aws.amazon.com/about-aws/whats-new/2026/05/oracle-database-aws-available-twenty-regions/), [AWS, The New York Times migration case](https://aws.amazon.com/solutions/case-studies/nytimes-aurora/) | Rejected | — |
| R9 | Assumption | Oracle’s stated free-cash-flow timetable establishes a higher owner cash flow during the build. [Oracle, October 28 Investor Day release, free cash flow and funding](https://investor.oracle.com/investor-news/news-details/2026/Oracle-Investor-Day-2026-Accelerating-Value-Creation/default.aspx) | Rejected | — |

## Workings

The calculation in this table uses the original inputs. Parentheses show the unfloored value where common floors at zero.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A — Enterprise Platform | $212.6334 | $212.6334 |
| B — Contracted Compute | $77.2699 | $77.2699 |
| C — Capacity Reset | $1.1523 | $1.1523 |
| D — Software Displacement | $0.0000 (−$13.8976) | $0.0000 (−$13.8976) |
| E — Credit Event | $0.0000 (−$7.6654) | $0.0000 (−$7.6654) |
| **Probability-weighted** | **$94.870816** | **$94.870816** |

## Sensitivities

Corrected USD per share after flooring, with negative unfloored values in parentheses. E has no operating ratios to freeze.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $269.87 | $177.02 | $169.64 | $215.22 |
| B | $99.80 | $64.95 | $55.93 | $86.60 |
| C | $6.52 | $0.06 | $0.00 (−$2.63) | $0.00 (−$3.68) |
| D | $0.00 (−$10.94) | $0.00 (−$12.29) | $0.00 (−$17.06) | $0.00 (−$7.50) |
| E | $0.00 (−$3.04) | $0.00 (−$11.00) | $0.00 (−$5.50) | — |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Enterprise Platform | 0.30 | $215.55 |
| B | Contracted Compute | 0.40 | $79.61 |
| C | Capacity Reset | 0.15 | $2.73 |
| D | Software Displacement | 0.10 | $0.00 (−$11.77 unfloored) |
| E | Credit Event | 0.05 | $0.00 (−$7.67 unfloored) |
| **Total** | **Probability-weighted fair value** | **1.00** | **$96.92** |

## Change log

Values reflect each finding at the point it was applied. Parentheses show changes to unfloored values.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | A | 0.30 → 0.30 | $212.63 → $212.99 |
| R1 | B | 0.40 → 0.40 | $77.27 → $77.62 |
| R1 | C | 0.15 → 0.15 | $1.15 → $1.51 |
| R1 | D | 0.10 → 0.10 | $0.00 (−$13.90) → $0.00 (−$13.54) |
| R2 | A | 0.30 → 0.30 | $212.99 → $213.04 |
| R2 | B | 0.40 → 0.40 | $77.62 → $77.64 |
| R2 | C | 0.15 → 0.15 | $1.51 → $1.47 |
| R2 | D | 0.10 → 0.10 | $0.00 (−$13.54) → $0.00 (−$13.55) |
| R3 | A | 0.30 → 0.30 | $213.04 → $213.68 |
| R3 | B | 0.40 → 0.40 | $77.64 → $78.45 |
| R3 | C | 0.15 → 0.15 | $1.47 → $2.60 |
| R3 | D | 0.10 → 0.10 | $0.00 (−$13.55) → $0.00 (−$12.62) |
| R4 | A | 0.30 → 0.30 | $213.68 → $215.55 |
| R4 | B | 0.40 → 0.40 | $78.45 → $79.61 |
| R4 | C | 0.15 → 0.15 | $2.60 → $2.73 |
| R4 | D | 0.10 → 0.10 | $0.00 (−$12.62) → $0.00 (−$11.77) |
| R5 | A | 0.30 → 0.30 | $206.97 → $215.22, held ratios |
| R5 | B | 0.40 → 0.40 | $80.37 → $86.60, held ratios |
| R5 | C | 0.15 → 0.15 | $0.00 (−$0.46) → $0.00 (−$3.68), held ratios |
| R5 | D | 0.10 → 0.10 | $0.00 (−$6.88) → $0.00 (−$7.50), held ratios |
| R6 | E | 0.05 → 0.05 | $0.00 (−$7.67) → $0.00 (−$5.50), without new borrowing |