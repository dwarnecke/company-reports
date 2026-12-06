# 05 Refute — Moderna, Inc. (MRNA)

**Corrected probability-weighted fair value is $6.18 per share as of December 1, 2026, versus $5.89 in Reinforce.** The independent rebuild reproduced the prior values before corrections. The largest change removes a full Arbutus/Genevant payment that the model assigned only to Procurement Erosion, even though the contract ties that payment to a ruling on past vaccine sales. The audit also corrects loan mechanics, the federal interest deduction, and the treatment of unpaid equipment purchases. The five probabilities still total 1.00.

The valuation date remains December 1. Sources were retrieved December 1–2, 2026, U.S. Central time. Financial figures are USD millions unless otherwise stated. Filed amounts are sourced, forecasts are judgments, and valuation results are derived. The independent PowerShell rebuild re-enters the operating drivers and financial history, recomputes the cash flows and balance sheets, and applies each finding in sequence. [05-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/workings/05-refute-recompute.ps1)

## Findings and evidence

### R1–R6 | Corrections supported by the evidence

**R1 — Ares draws and interest timing.** The prior model allowed fractional draws outside the agreement’s permitted increments. The amended agreement requires an initial draw of at least $10 million in whole $1 million increments and subsequent draws of at least $5 million in $0.5 million increments. It uses actual days over 360 for SOFR interest and commitment fees. The 0.50%, 1.00% and 1.50% commitment-fee steps follow the November 9 amendment anniversaries and run only through facility expiry. The first draw rounds down to $84 million in A and $49 million in B, with second draws of $232 million and $164.5 million. I placed the period-3 draw immediately before the November 24, 2029 cutoff and retained period-end discounting. I also split the maturity periods at November 24, 2031 for the term loan and March 1, 2032 for the notes. The assumed new-credit rates and 1% issuance fee remain judgments. [Moderna, November 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm) · [Amended Credit and Guaranty Agreement, §§2.1(c), 2.8(d), 2.11 and 2.12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) · [Moderna, Q3 2026 Form 10-Q, Note 11, Convertible Notes](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**R2 — D’s facility-sale proceeds and secured debt.** Model treated the assumed $120 million and $90 million of period-3 and period-5 divestitures as freely available cash before the Ares maturity. The agreement generally requires prepayment of 100% of proceeds above the greater of $5 million or 0.25% of trailing revenue for covered dispositions. It also allows qualifying reinvestment, lender waivers and certain exceptions. The assets and sale dates are forecast judgments. D’s middle case now assumes covered sales of capacity it is exiting, with no qualifying reinvestment of the proceeds or waiver. I apply $114.125 million in period 3 and $85 million in period 5. The remaining $0.875 million pays down at maturity. This preserves the modeled $200 million total term paydown and $400 million replacement facility. The period-7 sale follows the original loan’s maturity. [Amended Credit and Guaranty Agreement, §§2.14(a), 2.15(b), 2.15(e)–(f) and 6.8(e)](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm)

**R3 — Federal interest deductions.** The forecast treated all financing interest as immediately deductible. Under §163(j), the ordinary limit is business interest income plus 30% of adjusted taxable income and any qualifying floor-plan interest. For years beginning after 2024, the calculation adds back tax depreciation and amortization. Disallowed interest carries forward. I apply the limit to an operating EBIT-plus-D&A proxy, preserve the existing state and foreign tax schedule, and carry unused federal interest deductions to years that can use them. The proxy is a judgment because Moderna’s projected domestic taxable income, tax depreciation and interest-income allocation are unavailable. The opening interest carryforward is modeled at zero. Interest on excess assets stays outside the operating forecast. B has the largest effect because its terminal interest of about $302 million exceeds roughly $205 million of modeled deduction capacity. A can use more of its previously suspended deductions as earnings recover. [IRS, *Questions and Answers About the Limitation on the Deduction for Business Interest Expense*, Topics A, C and D](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense) · [Moderna, Q3 2026 Form 10-Q, Notes 11 and 14](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**R4 — D’s assigned litigation payment.** The executed agreement ties the additional payment to judicial treatment of government-contract doses already sold. It permits zero payment, a prorated payment, or up to $1.3 billion of principal, with separate interim payment, interest and financial-assurance terms. The Federal Circuit docket establishes that the appeal was argued on November 5. I found no merits disposition through the audit cutoff. Moderna recorded no accrual for the additional payment at September 30. That is evidence about the reporting position, with limited weight in estimating the ruling. There is no contract term or court fact making full loss the middle case specifically when future procurement erodes. I removed D’s $1.3 billion period-1 charge and used the same contingent-payment assumption as the other going concerns. E retains the full claim in its creditor-impairment path. Even with that claim removed, E’s modeled assets fall $2.15 billion short of other senior claims. [Arbutus/Genevant settlement, §§3.2–3.3 and 3.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000060/exhibit10133126.htm) · [Federal Circuit, appeal 26-1581, November 5 argument record](https://www.cafc.uscourts.gov/11-05-2026-2026-1581-arbutus-biopharma-corporation-v-moderna-inc-audio-uploaded/) · [Moderna, Q3 2026 Form 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**R5 — Eligibility for the additional $500 million Ares tranche.** The earlier model treated FDA approval for a milestone product as outstanding. The executed agreement names **mRNA-1010 in flu** as a milestone product and defines marketing approval as the FDA approval necessary to sell the product in the U.S. The FDA approved the mFLUSIVA BLA on August 5, 2026 and authorized interstate sale. The available commitment therefore includes both tranches, subject to the agreement’s other borrowing conditions. I corrected the capacity from $400 million to $900 million. The modeled draws of $316 million in A and $213.5 million in B fit within the first tranche, and positive net investment does not call for a draw in C during the commitment window. D remains on its principal-reduction path. The eligibility correction therefore has zero effect on the modeled draws or values. The facility expires before the major maturities, so it does not settle replacement funding. [Amended Credit and Guaranty Agreement, §1.1 definitions of Marketing Approval and Milestone Product, and §§2.1(b) and 3.2](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) · [FDA, mFLUSIVA Approval Letter, August 5, 2026, p. 1](https://www.fda.gov/media/194121/download?attachment=#page=1)

**R6 — Capital payables counted in both cash capex and working capital.** The September cash-flow statement identifies **$32 million of equipment purchases included in accounts payable and accrued liabilities**. The prior balance-sheet bridge took those balances into working capital while the forecast deducted cash capex. I reclassified the $32 million out of working-capital liabilities and netted it against fixed operating assets, using the same cash-purchase basis in the stub and forecasts. September operating working capital moves from $127 million to $159 million and net fixed operating assets from $2,237 million to $2,205 million. Opening invested capital and excess assets tie to the same totals. Period-1 cash flow rises by $32 million per going concern. [Moderna, Q3 2026 Form 10-Q, p. 11, Non-cash Investing and Financing Activities, and Note 9, Accrued Liabilities](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

### R7–R10 | Challenges that did not warrant changes

**R7 — Outcome overlap, dependencies and probabilities.** A requires a separately successful and scalable lung indication. It is a distinct clinical event from high uptake within B’s melanoma franchise. The melanoma Phase 3 randomized **1,137 patients** and reported **82.2% versus 70.0%** recurrence-free survival at 24 months. Those results establish the basis for a launch path, while the lung trials and label are separate. Merck’s registration program and BioNTech’s colorectal futility finding provide evidence in opposite directions about extending the class to other tumors. The inferred probability of material lung success conditional on the two sustained oncology paths is **0.30 ÷ 0.65 = 46.2%**. That is an allocation judgment. An early efficacy benchmark does not establish that chance or the probability of a commercially viable label. [Moderna, Q3 2026 Form 10-Q, Item 2, INTerpath-001 and oncology clinical updates](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [Merck, Q3 2026 Form 10-Q, Note 3 and Key Pipeline](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/mrk-20260930.htm) · [BioNTech, August 28, 2026 Form 6-K exhibit, BNT122 update](https://www.sec.gov/Archives/edgar/data/1776985/000177698526000061/a991260828_bntxxcrcxenxfin.htm)

For the vaccine-led cases, the renewal or replacement of local procurement still separates C from D. The UK prospectus establishes the contract expiry and names rival suppliers. Novavax’s Australian amendment shows that scheduled orders can disappear before the end of a procurement relationship. Severe procurement losses could coincide with a viable oncology launch. In A and B that combination is a downside to the respiratory portion of the business, and the record provides no buyer-level basis for a separate probability. E requires creditor impairment. The Ares approval milestone helps bridge some earlier losses, while the dated maturities, refinancing needs and disputed claims preserve a separate route to impairment. The weights remain **30%, 35%, 20%, 10% and 5%**. They reflect the risk of failure to reach the clinical, procurement or financing conditions of the respective going concerns. [UKHSA, *Vaccine Prospectus*, p. 22](https://assets.publishing.service.gov.uk/media/6a8ecd1a01bbff0bf8f97a04/Vaccine_Prospectus_-_The_National_Immunisation_Programme_and_vaccine_products.pdf#page=22) · [Novavax, Q2 2026 Form 10-Q, Australia Advance Purchase Agreement](https://www.sec.gov/Archives/edgar/data/1000694/000100069426000018/nvax-20260630.htm) · [Moderna, Q3 2026 Form 10-Q, Notes 11–12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**R8 — Moat scope and duration.** The 2041 U.S. and 2036 European dates refer to selected latest patent expirations for products or components. They protect covered claims. Moderna and BioNTech both disclose the September revocation of European patent EP 3 590 949. The FDA’s reference-product rules can restrict a shortened filing route, and independently approved products compete for the same customers. Local agreements protect agreed readiness and supply economics for their terms. The UK date is December 19, 2032, between periods 6 and 7. Replacement awards are outcome-dependent and competitive. Tempus and Personalis provide launch capability. The Personalis agreement includes qualifying rights for Moderna to use or source equivalent services, and the license described there is non-exclusive. These facts support keeping \(R=r=9.68\%\) in all four going concerns. The moat test places no further restriction on the operating margins. [Moderna, FY2025 Form 10-K, Item 1, Intellectual Property, p. 28](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) · [BioNTech, Q3 2026 Quarterly Report, Legal Proceedings, Moderna patents](https://www.sec.gov/Archives/edgar/data/1776985/000177698526000081/bntxq32026ex991quarterlyre.htm) · [FDA, Purple Book Background, Reference Product Exclusivity](https://www.fda.gov/drugs/biosimilars/background-information-list-licensed-biological-products-reference-product-exclusivity-and) · [UKHSA, *Vaccine Prospectus*, p. 22](https://assets.publishing.service.gov.uk/media/6a8ecd1a01bbff0bf8f97a04/Vaccine_Prospectus_-_The_National_Immunisation_Programme_and_vaccine_products.pdf#page=22) · [Personalis, December 2024 Form 8-K, Item 8.01, Statement of Work No. 30](https://www.sec.gov/Archives/edgar/data/1527753/000119312524281696/d149682d8k.htm)

**R9 — Commercial pricing, competition and the fade.** I found no paid intismeran course or binding net-price schedule. Reinforce’s $150,000 worldwide net, 24,000 mature melanoma courses and 44,000 A lung courses remain conditional estimates. Merck’s filing confirms it will report worldwide product sales and cost of sales as principal, and that the companies generally split profit, loss and expenses equally. Model and Weigh sizes are compared on their common attributed sales-equivalent basis. Manufacturing and supplier records support a staged ramp. They establish neither contracted orders at scale nor a mature unit cost. For respiratory products, the historical respiratory gross margin was about 54% in FY2025 and about 62% trailing excluding the large settlement charge. The 60.5% mature core margin and D’s 52% use those actual costs and separate utilization assumptions. The presence of substitute vaccines, the buyer price dispersion and Moderna’s disclosed discounts support the modeled deterioration from peak gross margin. They do not establish a different company-wide margin or fade year. [Merck, Q3 2026 Form 10-Q, Note 3, Moderna agreement](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/mrk-20260930.htm) · [Moderna, FY2025 Form 10-K, Item 7, Cost of Sales](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) · [Moderna, Q3 2026 Form 10-Q, Notes 4, 5 and 7](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [CDC, October 2026 Combined Vaccine Price List, Adult Influenza and COVID tables](https://www.cdc.gov/vaccines-for-children/media/pdfs/2026/10/Combined-Vaccine-Price-List-10-01-26.pdf)

**R10 — Developments since the valuation date.** I checked Moderna’s releases and filings, FDA product records, the appellate opinions and orders, and relevant supplier filings through early December 2 Central time. Tempus’s acquisition of Personalis was completed December 1, as Weigh recorded. The closing confirms ownership of a supplier and establishes no intismeran approval, paid volumes or financing commitment to Moderna. The December 2 and 3 company events were listed on the calendar. I found no post-valuation filing, approval or merits ruling by the audit cutoff that warranted changing an outcome. [Tempus, December 1 Form 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1717115/000119312526483808/d165481d8k.htm) · [Moderna, Events & Presentations, Upcoming Events](https://investors.modernatx.com/events-presentations) · [Federal Circuit, Opinions & Orders](https://www.cafc.uscourts.gov/home/case-information/opinions-orders/) · [FDA, Purple Book](https://purplebooksearch.fda.gov/)

## Independent workings and corrected schedules

### Baseline, opening capital and period 1

The Treasury December 1 **nominal ten-year par yield was 5.06%** and Damodaran’s December 1 **trailing-12-month adjusted-payout implied U.S. premium was 4.62%**. Treated as decimals, \(r=0.0506+0.0462=0.0968\). Damodaran’s displayed Treasury input to his own premium estimate was 4.96%. The valuation uses the independently prescribed Treasury series. The script builds factors by multiplication and verifies that $121 discounted twice at 10% gives $100. One-year cash flows are dated each December 1 from 2027 to 2036 and terminal cash starts December 1, 2037. [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 1, 2026, 10 Year](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block) · [U.S. Treasury, Daily Treasury Rates, December 1 publication metadata](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_v=&page=4) · [Aswath Damodaran, Equity Risk Premiums, December 1, 2026 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

All four going concerns and the recovery case start from the same September trailing history. I recomputed each item as FY2025 plus nine months 2026 less nine months 2025. Working-capital cash investment is the negative of the sum of the six cash-flow changes in receivables, inventory, prepaids, payables, accruals and deferred revenue. Operating leases are included through operating expense and the net operating asset balance. Finance leases are financing. [Moderna, FY2025 Form 10-K, consolidated income and cash-flow statements, pp. 103 and 107](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) · [Moderna, Q3 2026 Form 10-Q, pp. 7 and 11 and Note 10](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

| Historical line | FY2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 1,944 | 1,847 | 1,266 | 2,525 |
| Net product sales | 1,818 | 1,719 | 1,172 | 2,365 |
| Other revenue | 126 | 128 | 94 | 160 |
| Cost of sales | 868 | 1,366 | 416 | 1,818 |
| R&D | 3,132 | 1,883 | 2,357 | 2,658 |
| SG&A | 1,018 | 671 | 710 | 979 |
| Operating income | −3,074 | −2,073 | −2,217 | −2,930 |
| Net income | −2,822 | −1,963 | −1,996 | −2,789 |
| D&A | 215 | 190 | 148 | 257 |
| SBC | 483 | 351 | 370 | 464 |
| Cash PP&E purchases | 192 | 146 | 153 | 185 |
| Working-capital investment | −222 | 1,208 | 1,202 | −216 |
| Purchased intangibles | 10 | 74 | 10 | 74 |
| Operating cash flow | −1,873 | −2,715 | −2,803 | −1,785 |

The $876 million exceptional expense takes the derived normalized trailing operating loss to **$2,054 million**, or **$2,087 million** reversing the $33 million Blackstone estimate benefit too. Operating cash after PP&E and purchased intangibles was **−$2,044 million**, or **−$1,094 million** excluding the full $950 million settlement already paid. The historical cash-flow figures serve as checks. The DCF expenses SBC and does not add it back. [Moderna, Q3 2026 Form 10-Q, pp. 11 and 39 and Notes 5 and 12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

September excess assets derive from cash and marketable investments of **$7,976 million**, less the **$600 million** operating reserve, plus **$45 million** accrued portfolio interest and **$2 million** quoted equity investments, less **$57 million** net legacy tax liabilities. This gives **$7,366 million**. The modeled **$184 million** October–November cash increase gives valuation-date excess assets of **$7,550 million**. The separate December increase of **$40 million** reconciles to the company’s **$8.2 billion** year-end guidance midpoint. The sources do not identify actual October and November collections separately. The stub uses seasonal collection estimates, and its working-capital movement is brought into the forecast opening balance rather than credited a second time. [Moderna, Q3 2026 Form 10-Q, balance sheet and Notes 6, 8 and 9](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [Moderna, November 6, 2026 Form 8-K exhibit, 2026 Financial Framework](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm)

After R6, September invested capital is **$600 million reserve + $159 million working capital + $2,205 million net fixed assets = $2,964 million**. Face debt plus finance leases is **$3,627 million**, giving \(L=3,627/2,964=1.2236842105263157894736842105\) before contractual limits. At the valuation date, operating capital is **$2,160 million**, face financing debt is **$3,622 million**, and operating equity is **−$1,462 million**. The denominator remains **428.620975 million common shares**, derived from the filed October 30 basic count and the 24 million Q3 award-dilution proxy. The convertible principal stays in the debt bridge. The precise future award dilution and any conversion are outside that fixed-share convention. [Moderna, Q3 2026 Form 10-Q, cover, pp. 6 and 11 and Notes 8–11 and 15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

Period 1 uses **$137 million of December 2026 revenue** and **$2,555 million of January–November 2027 respiratory and other revenue**, with **$30 million** of melanoma sales equivalent in A and B. The 2026 revenue guidance midpoint is **$1,944 million × 1.20 = $2,332.8 million**, or about $486 million for Q4 after the reported $1,847 million through September. Q3’s $1,313 million of sales and $130 million of operating income reflect fall demand and international delivery timing. A repeat of that quarter across the year would misstate the run rate. Period-1 cash costs under management’s definition are **$4.16 billion in A and B** and **$4.14 billion in C and D**, compared with its approximately **$4 billion** FY2027 framework. The forecast includes December’s separate cost and an early melanoma launch allocation in A and B. [Moderna, Q3 2026 Form 10-Q, Item 2, Revenue and Results of Operations](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [Moderna, November 2026 presentation, slides 51 and 54, growth and total cash costs](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=54)

### Size, returns and funding

| ID | Weigh P5 / P10 revenue | Recomputed P5 / P10 | P5 / P10 gap | P10 growth | P8 / P10 EBIT margin |
|---|---:|---:|---:|---:|---:|
| A | 5,300 / 8,400 | 4,883.5 / 7,750 | −7.86% / −7.74% | 3.23% | 12.67% / 10.13% |
| B | 4,500 / 4,700 | 4,246 / 4,450 | −5.64% / −5.32% | 2.48% | 13.18% / 10.16% |
| C | 3,000 / 2,650 | 3,046 / 2,650 | +1.53% / 0.00% | 2.42% | 19.81% / 15.03% |
| D | 2,000 / 1,400 | 1,965 / 1,365 | −1.75% / −2.50% | 2.06% | 6.10% / 5.11% |

The revenue gaps all pass the 25% test. A’s **$2,866.5 million** of net revenue growth from periods 5 to 10 adds **$1,679.4 million** of EBIT, an incremental 58.6%. It reflects expanding lung gross profit and lower R&D than in period 5. In B, EBIT rises **$288.7 million** on **$204 million** in incremental revenue because R&D and SG&A fall by a combined **$395 million** while gross profit falls. That operating reset cannot repeat indefinitely. C loses **$396 million** of revenue and **$237.1 million** of EBIT as less volume absorbs retained costs. In D, a **$600 million** revenue decline costs **$21.1 million** of EBIT as R&D and SG&A are cut by a combined **$340 million**. These are schedule-derived results. Actual development obligations, contract renewals and supply costs would determine whether the paths earn those margins.

The year-end working-capital history supports a negative seasonal position. Applying the same classification to the December 2025 balances before the capex-payable adjustment gives approximately **−$1.22 billion**, compared with **+$127 million** at September 2026 on the same basis. The model’s −20% mature respiratory ratio in A–C gives a **$530 million** closing respiratory working-capital benefit at $2.65 billion of revenue. D retains only −5.5%, or about **$75 million**. These are judgments about recurring provisions, accruals, receivables and advances. In the oncology cases the model also carries 12% of attributed oncology sales as net working capital. Merck’s principal role makes the timing of alliance cash settlements a better eventual check than wholesaler receivables alone. [Moderna, Q3 2026 Form 10-Q, comparative balance sheets and Notes 8–9](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [Merck, Q3 2026 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/mrk-20260930.htm)

The balances imply a **$3.06 billion owner funding gap in A** at the trough. B, C and D retain **$1.16 billion, $4.09 billion and $203 million** above the modeled reserve, respectively, at their troughs. The Ares liquidity tests and the settlement’s potential financial assurance can matter before debt maturity. Secured replacement financing and owner funding of losses therefore remain important conditions of the going concerns. The funding convention values owner contributions at the required rate with the share count held fixed. Refinancing terms, lender consent and capacity beyond the signed commitments remain judgments. [Amended Credit and Guaranty Agreement, financial covenant and §§2.1 and 2.12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) · [Arbutus/Genevant settlement, §3.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000060/exhibit10133126.htm)

**D’s operating path and resolution.** A solvent Moderna with insufficient oncology earnings loses or materially weakens key public vaccine awards, exits part of its capacity, and continues with a smaller partner-supported respiratory business. The path resolves through the terms and economics of actual replacement awards around the December 19, 2032 UK expiry and other procurement renewals, together with evidence that the resized business can fund the debt repayments. A court-triggered payment or restriction that causes creditor impairment belongs within E. [UKHSA, *Vaccine Prospectus*, p. 22](https://assets.publishing.service.gov.uk/media/6a8ecd1a01bbff0bf8f97a04/Vaccine_Prospectus_-_The_National_Immunisation_Programme_and_vaccine_products.pdf#page=22) · [Moderna, Q3 2026 Form 10-Q, Notes 11–12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

### Owner cash and terminal value

For each year I calculated owner cash as net income plus D&A less cash capex, the increase in operating working capital and other net investment, plus borrowing net of repayments, and less any separately modeled exceptional claim. I also calculated owner cash through the change in operating equity and checked the two figures against one another at full precision. Each balance sheet satisfies **reserve + operating working capital + net fixed assets = debt + operating equity**. The routine checks the original rebuild, each applied finding and all four sensitivities. Rounded rows can differ by $1 million. [05-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/workings/05-refute-recompute.ps1)

| Period | A owner cash | B owner cash | C owner cash | D owner cash |
|---:|---:|---:|---:|---:|
| 1 | −2,199 | −2,199 | −2,172 | −2,167 |
| 2 | −2,051 | −1,678 | −912 | −1,322 |
| 3 | −1,769 | −1,269 | −103 | −610 |
| 4 | −1,811 | −987 | 373 | −149 |
| 5 | −1,410 | −131 | 496 | −25 |
| 6 | −982 | −57 | −1,142 | −3,005 |
| 7 | −390 | −69 | 237 | −61 |
| 8 | 89 | 25 | 191 | −9 |
| 9 | 125 | −20 | 133 | 1 |
| 10 | 182 | −8 | 128 | 4 |

| ID | P10 working capital | P10 net fixed assets | P10 debt | P10 operating equity | P10 federal NOL | P10 interest carryforward |
|---|---:|---:|---:|---:|---:|---:|
| A | 82 | 4,509 | 3,916 | 1,275 | 10,231 | 339 |
| B | −314 | 3,315 | 3,814 | −213 | 8,354 | 552 |
| C | −530 | 2,504 | 2,100 | 474 | 5,461 | 24 |
| D | −75 | 1,664 | 400 | 1,789 | 8,032 | 138 |

All four final growth rates sit within two percentage points of **\(g=2.5\%\)**. Terminal net investment is **25.826% of NOPAT**, calculated as \(0.025/0.0968\) using the return on new capital. The independent rebuild also holds the period-8 ratios from period 9 in the specified sensitivity. The base fade is material. Relative to period 10, the formula implies a gross capex reduction from **$625 million to $523 million in A** and **$340 million to $308 million in B**. Those reductions rely on construction slowing after the capacity ramp. C and D move from **$215 million and $65 million** to **$231 million and $67 million**, respectively. The terminal values use normalized tax, with remaining usable federal shields valued separately. Historical return on book capital is a comparison only. [Moderna, November 2026 presentation, slide 38, phased production capacity](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=38)

| ID | Terminal EBIT | Terminal interest | Terminal tax | Terminal NI | NOPAT | Required net investment | Terminal owner cash | Terminal value at P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 804 | 291 | 128 | 385 | 603 | 156 | 229 | 3,195 |
| B | 464 | 302 | 75 | 87 | 348 | 90 | −3 | −37 |
| C | 408 | 178 | 66 | 164 | 306 | 79 | 85 | 1,184 |
| D | 72 | 38 | 18 | 16 | 54 | 14 | 2 | 30 |

| ID | PV of periods 1–10 | PV of terminal value | PV of finite tax shield | Excess assets | Unfloored $/share |
|---|---:|---:|---:|---:|---:|
| A | −7,789 | 1,268 | 358 | 7,550 | 3.24 |
| B | −5,194 | −15 | 205 | 7,550 | 5.94 |
| C | −2,578 | 470 | 173 | 7,550 | 13.10 |
| D | −5,416 | 12 | 32 | 7,550 | 5.08 |

E recovers **$600 million cash + $900 million asset proceeds + $200 million net working realizations**, against **$3,600 million debt + $250 million priority and wind-down claims + $1,300 million contingent litigation**. These are Model’s distress realization judgments, using filed debt and the statutory contract trigger for the claim. The **−$3,450 million** residual discounts from period 5 to **−$5.07 per share** before the common-equity floor. [Moderna, Q3 2026 Form 10-Q, Notes 11–12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [Arbutus/Genevant settlement, §§3.2–3.3 and 3.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000060/exhibit10133126.htm)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The financing calculation used fractional draws and annual approximations where the Ares agreement specifies discrete draws, daily fees and interest, and dated maturities. [Agreement, §§2.1, 2.8, 2.11–2.12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) | Confirmed, applied | −$0.00884 |
| R2 | Assumption | D’s covered capacity sales can require secured debt prepayment, subject to reinvestment, waiver and other exceptions. [Agreement, §§2.14–2.15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) | Partly confirmed, applied | −$0.00044 |
| R3 | Assumption | The forecast’s unrestricted current federal interest deduction omits the §163(j) cap and carryforward. [IRS, §163(j) guidance, Topics A, C and D](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense) | Confirmed, applied | −$0.04094 |
| R4 | Assumption | The settlement trigger concerns past government doses and gives no basis for assigning the full $1.3 billion payment specifically to D’s future procurement losses. [Executed settlement, §§3.2–3.3](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000060/exhibit10133126.htm) | Confirmed, applied | +$0.27653 |
| R5 | Assumption | FDA’s mFLUSIVA approval satisfied the product milestone for the second Ares tranche before the valuation date. [FDA approval letter, p. 1](https://www.fda.gov/media/194121/download?attachment=#page=1) · [Agreement, §§1.1 and 2.1(b)](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) | Confirmed, applied | $0.00000 |
| R6 | Calculation error | The forecast includes $32 million of unpaid equipment purchases in working capital while using cash capex. [Moderna Q3 Form 10-Q, p. 11 and Note 9](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Confirmed, applied | +$0.06467 |
| R7 | Assumption | The proposed consolidation or reweighting of outcomes lacks support given distinct lung, procurement and creditor events. [Moderna Q3 Form 10-Q, Item 2 and Notes 11–12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [UKHSA, p. 22](https://assets.publishing.service.gov.uk/media/6a8ecd1a01bbff0bf8f97a04/Vaccine_Prospectus_-_The_National_Immunisation_Programme_and_vaccine_products.pdf#page=22) | Rejected | — |
| R8 | Assumption | A premium terminal return lacks support because the scoped patents, finite procurement terms and oncology supplier rights do not protect enough new invested capital. [Moderna FY2025 Form 10-K, p. 28](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) · [Personalis Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1527753/000119312524281696/d149682d8k.htm) | Rejected | — |
| R9 | Assumption | Contracting, price and capacity disclosures do not establish a better middle case for the revised sales, operating margins or fade. [Moderna Q3 Form 10-Q, Notes 4–7](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [Merck Q3 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/mrk-20260930.htm) | Rejected | — |
| R10 | Assumption | The post-valuation review disclosed no event by the audit cutoff that supports incorporating a new regulatory, commercial or appellate outcome. [Moderna event calendar](https://investors.modernatx.com/events-presentations) · [Federal Circuit, Opinions & Orders](https://www.cafc.uscourts.gov/home/case-information/opinions-orders/) | Rejected | — |

## Workings

This table compares Reinforce’s values with the independent reconstruction before applying the findings. Amounts are USD per share.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $3.16 | $3.16 |
| B | $6.00 | $6.00 |
| C | $13.06 | $13.06 |
| D | $2.26 | $2.26 |
| E | $0.00 | $0.00 |
| Probability weighted | $5.89 | $5.89 |

## Sensitivities

The rate tests move terminal \(R\) with \(r\). The borrowing test removes incremental drawings and retains maturity repayments and assumed refinancing. The last column holds period-8 margin, capex, D&A and working-capital ratios from period 9 and applies the required terminal net-investment formula.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $3.42 | $3.14 | $3.16 | $5.05 |
| B | $5.62 | $6.19 | $5.96 | $7.47 |
| C | $13.28 | $12.95 | $13.10 | $14.45 |
| D | $4.72 | $5.42 | $5.08 | $5.28 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Multi-Tumor Oncology | 0.30 | $3.24 |
| B | Melanoma Franchise | 0.35 | $5.94 |
| C | Respiratory Refocus | 0.20 | $13.10 |
| D | Procurement Erosion | 0.10 | $5.08 |
| E | Financial Restructuring | 0.05 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$6.18** |

## Change log

Changes are sequential. Identical displayed values indicate a change smaller than one cent after rounding.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.30 → 0.30 | $3.16 → $3.15 |
| R1 | B | 0.35 → 0.35 | $6.00 → $6.00 |
| R1 | C | 0.20 → 0.20 | $13.06 → $13.05 |
| R1 | D | 0.10 → 0.10 | $2.26 → $2.25 |
| R2 | D | 0.10 → 0.10 | $2.25 → $2.25 |
| R3 | A | 0.30 → 0.30 | $3.15 → $3.17 |
| R3 | B | 0.35 → 0.35 | $6.00 → $5.87 |
| R3 | C | 0.20 → 0.20 | $13.05 → $13.03 |
| R3 | D | 0.10 → 0.10 | $2.25 → $2.25 |
| R4 | D | 0.10 → 0.10 | $2.25 → $5.01 |
| R6 | A | 0.30 → 0.30 | $3.17 → $3.24 |
| R6 | B | 0.35 → 0.35 | $5.87 → $5.94 |
| R6 | C | 0.20 → 0.20 | $13.03 → $13.10 |
| R6 | D | 0.10 → 0.10 | $5.01 → $5.08 |