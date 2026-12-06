# 04 Reinforce — Moderna, Inc. (MRNA)

**Probability-weighted fair value is $5.89 per share as of December 1, 2026, down from $10.51 in Model.** The rerun uses $150,000 worldwide net per intismeran course, a slower early melanoma rollout, and higher R&D in periods 3 and 4 of the melanoma-only outcome. The outcome probabilities carry forward. The largest change comes from net course pricing, which reduces both cash flow during the launch and profit at scale.

All sources were retrieved December 1, 2026, U.S. Central time. Historical figures and management disclosures are identified as sourced. Forecast inputs and ranges are judgments. Valuation and schedule results are derived. The model retains the 9.68% discount rate, 2.5% terminal growth rate, 428.620975 million diluted shares, $7,550 million of opening excess assets, and the lender limits on the 122.37% opening book debt share. It expenses SBC and uses a 9.68% return on new terminal capital, implying reinvestment of 25.83% of terminal NOPAT. [03 Model](/abs/path/placeholder)

## Evidence on the five largest assumptions

I reran the original DCF at both ends of 46 input ranges and ranked the inputs by the absolute difference in weighted value. The five selected ranges and the evidence that would raise or lower them were recorded before the new searches. Each run changes one driver from the original $10.51 base. Shared inputs move together across the applicable outcomes. Price tests hold the corresponding manufacturing cost per course or dose constant, with working capital and financing recalculated. The results are sensitivity endpoints in the stated input order. The scripts reproduce the original five values and verify the annual operating balance sheets. [Sensitivity script](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/workings/04-reinforce-sensitivity.ps1) · [Revision script](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/workings/04-reinforce-revisions.ps1)

### N1 — Respiratory net price, A–D

The new U.S. payment schedule supports a premium channel. CMS lists a 2026–27 national payment allowance of **$171.211 per dose for mFLUSIVA**, versus **$122.522** for high-dose Fluzone and **$23.889** for the listed preservative-free standard-dose Fluzone. The allowance for the adult mNEXSPIKE presentation is **$252.225**, versus **$201.913** in the prior season. These are sourced provider payment allowances. CMS generally calculates these vaccine allowances at 95% of average wholesale price. Moderna also reported that mNEXSPIKE made up 94% of its own U.S. retail COVID sales mix over the disclosed fall 2026 measurement window. [CMS, Vaccine Pricing, 2026–27 influenza and COVID-19 tables, codes 90616, 90656, 90662 and 91323](https://www.cms.gov/medicare/payment/part-b-drugs/vaccine-pricing) · [CMS, Medicare Part B Vaccine Pricing Overview, p. 1](https://www.cms.gov/files/document/medicare-part-b-vaccine-pricing-overview-fact-sheet.pdf#page=1) · [Moderna, November 2026 Analyst Day, slide 17 and footnote 1](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=17)

Buyer prices and product mix pull in the other direction. The CDC’s October list shows **$14.707** for a standard adult Fluzone presentation and **$54.85** for high-dose Fluzone under government contracts. Moderna’s nine-month 2026 provision for discounts, rebates, returns and other deductions was **$1,350 million against $3,069 million of gross product sales**, or **44.0% derived**. The reporting periods and channels differ, and that provision cannot convert a CMS payment allowance into a manufacturer net price. The broader flu market and international tenders can grow volume while lowering the blended return per indication-dose equivalent. A combination dose also counts as two indication equivalents in the forecast. **Keep the $56 early and $55 mature blend**, with D at $55 after period 2. Matched manufacturer net sales and shipped units by product and buyer would settle the blend. [CDC, October 2026 Combined Vaccine Price List, Adult Influenza table, p. 11](https://www.cdc.gov/vaccines-for-children/media/pdfs/2026/10/Combined-Vaccine-Price-List-10-01-26.pdf#page=11) · [Moderna, Q3 2026 Form 10-Q, Note 4, Product Sales Provision Adjustments](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

### N2 — Worldwide net intismeran course price, A and B

There is evidence for a premium. The sponsor’s five-year Phase 2b follow-up found a recurrence-or-death hazard ratio of **0.51** and a distant metastasis-or-death hazard ratio of **0.411**, versus pembrolizumab alone. The exploratory overall survival confidence interval included 1. Iovance’s disclosed **$515,000 U.S. launch price** for lifileucel shows that a personalized product can command a high price in melanoma. Its later-line indication, U.S. launch price and intensive treatment setting limit its relevance to worldwide net pricing for an adjuvant add-on. [Merck and Moderna, June 2026 ASCO five-year KEYNOTE-942 release, efficacy results](https://www.merck.com/news/moderna-and-merck-present-5-year-data-for-intismeran-autogene-in-combination-with-keytruda-pembrolizumab-in-patients-with-high-risk-stage-iii-iv-melanoma-following-complete-resection-at-the-20/) · [National Cancer Institute, Lifileucel First Cellular Therapy Approved for Cancer, cost and access section](https://www.cancer.gov/news-events/cancer-currents-blog/2024/fda-amtagvi-til-therapy-melanoma?app=true)

The lower evidence is more relevant to the worldwide blend. The Delaware Chancery record documents **$93,000** as Provenge’s 2010 U.S. launch price for a personalized course. CMS granted national on-label coverage for the defined metastatic population. The older launch and different indication limit its use as a current price anchor. In the same adjuvant melanoma setting as intismeran, NICE assessed pembrolizumab after a period of managed access and addressed the uncertainty around translating recurrence-free and distant metastasis-free survival into overall survival. Its recommendation incorporated confidential discounts. Canada’s Drug Agency likewise assessed the cost and survival-evidence uncertainty of a perioperative melanoma combination. RAND’s analysis found a substantial branded-drug price gap between the U.S. and other OECD countries after an estimated U.S. rebate adjustment. That study measures a broad drug basket. [Delaware Court of Chancery, *Silverberg v. Gold*, C.A. 7646-VCP, p. 6](https://courts.delaware.gov/opinions/download.aspx?ID=199270#page=7) · [CMS, Provenge National Coverage Analysis CAG-00422N, Final Decision](https://www.cms.gov/medicare-coverage-database/view/ncacal-decision-memo.aspx?NCAId=247&proposed=N) · [NICE, TA766, §§3.2–3.3 and 3.11–3.12](https://www.nice.org.uk/guidance/ta766/resources/pembrolizumab-for-adjuvant-treatment-of-completely-resected-stage-3-melanoma-pdf-82611439262917#page=8) · [Canada’s Drug Agency, Nivolumab and Ipilimumab Reimbursement Recommendation, pp. 5–8](https://www.cda-amc.ca/sites/default/files/DRR/2025/PX0371_FMEC_Recommendation.pdf#page=8) · [RAND, International Prescription Drug Price Comparisons, 2022 data, pp. 23–27](https://www.rand.org/content/dam/rand/pubs/research_reports/RRA700/RRA788-3/RAND_RRA788-3.pdf#page=33)

**Use $150,000 worldwide net per intismeran course**, excluding pembrolizumab. The bridge is a judgment of **40% U.S. courses at $205,000 net and 60% at $113,000 net**, deriving $149,800 before rounding. It allows a U.S. premium and a narrower international gap than RAND’s broad branded-drug basket, while recognizing that international volume matters to both successful launch cases. At 24,000 mature melanoma courses, the mix implies 9,600 U.S. courses, roughly 44% of Moderna’s estimated 22,000 eligible U.S. patients. The actual launch price, rebates, country mix and willingness to fund the add-on remain unverified. I used the same net-price convention for A’s lung courses. The price revision leaves modeled manufacturing dollars per course intact. [Moderna, November 2026 Analyst Day, slides 22–23, Commercial Partnership and Eligible U.S. Market](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=23)

**Correction to Model’s commercial accounting discussion.** Merck’s Q3 filing explicitly says **Merck will record worldwide intismeran product sales and related cost of sales as principal**, while the companies generally share expenses and profits or losses equally. Moderna manufactures the product if approved. The schedules below show Moderna’s 50% **economic sales equivalent** and the corresponding costs. These figures measure the economics being valued and can differ materially from the eventual line items on Moderna’s income statement. The exact Moderna line-item presentation remains unverified. The DCF applies the split once. [Merck, Q3 2026 Form 10-Q, Note 3, Moderna collaboration, pp. 11–12](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/mrk-20260930.htm)

### N3 — Respiratory volume where procurement is retained or replaced, A–C

The upside has both shipments and access. Moderna’s November deck discloses **4 million initial doses shipped to Mexico** and **1 million to Taiwan** in September 2026. It says the five-year Mexican agreement has annual minimum thresholds, with quantities undisclosed. It also reports **more than 110,000 mFLUSIVA vaccinations** in the limited launch through October 30, using IQVIA data. The European Commission’s signed frameworks open access to **up to 146 million Moderna COVID doses** across 17 countries and **up to 24 million Moderna RSV doses** across six countries, each over up to four years. Both frameworks have zero minimum purchases. [Moderna, November 2026 Analyst Day, slides 18 and 20, launch and initial shipments](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=20) · [European Commission HERA, January 2025 COVID procurement announcement, opening terms](https://health.ec.europa.eu/latest-updates/commission-signs-joint-procurement-contract-covid-19-vaccines-ensure-preparedness-and-continued-2025-01-24_en) · [European Commission HERA, July 2026 RSV procurement announcement, opening terms](https://health.ec.europa.eu/latest-updates/commission-signs-joint-procurement-contract-vaccines-strengthen-protection-ahead-2026-2027-winter-2026-07-09_en)

Actual public delivery is narrower than framework access. Canada reports over **12.5 million** COVID doses delivered under its 2024–25 agreements with **Pfizer and Moderna combined**. By November 1, 2026, England had administered autumn boosters to **2.84 million** people aged 75 or older and **0.31 million** younger immunocompromised people, across the program’s suppliers. Coverage was 47.7% and 20.5%, respectively. These are sourced observations. The Canadian total spans two suppliers, and the English snapshot covers part of one season. Both leave individual supplier volumes open. **Keep 51 million period-5 and 45 million period-10 indication-dose equivalents** in A–C, corresponding to 4.8% of the 945 million mature market in Weigh. Awarded annual quantities and flu or combination sell-through could change the middle. The opened routes and firm initial deliveries support the current path, while optional tenders and restricted eligibility cap the inference. [Public Services and Procurement Canada, 2024–25 Departmental Results Report, COVID-19 procurement results](https://www.canada.ca/en/public-services-procurement/corporate/transparency/departmental-results-report/2024-25.html) · [UKHSA, November 5, 2026 National Flu and COVID-19 Surveillance Report, Vaccine Coverage, Figure 39](https://www.gov.uk/government/statistics/national-flu-and-covid-19-surveillance-reports-2026-to-2027-season/national-flu-and-covid-19-surveillance-report-5-november-2026-week-45)

### N4 — R&D in oncology outcomes, A and B

Moderna’s detailed November slides show oncology at **22% of R&D investment in 2025** and an expected **37% in 2026**. They show about **$1 billion** for the 2026 oncology and emerging-pipeline investment reference point, with subsequent spending conditioned on clinical readouts. The total cash-cost framework is about **$4 billion in 2027** and **$4–$4.5 billion annually through 2030**, including cost of sales and excluding SBC and D&A. Merck separately recorded **$272 million** of collaboration R&D in the first nine months of both 2025 and 2026, including allocated facility amortization. Its separate R&D disclosure supports a continuing cost base across the trials. I used it to check the timing of spending already embedded in Moderna’s model. [Moderna, November 2026 Analyst Day, slides 46, 52 and 54, R&D Allocation and Cash Costs](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=54) · [Merck, Q3 2026 Form 10-Q, Note 3, Moderna collaboration table and footnote 1](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/mrk-20260930.htm)

Spending can fall materially once programs finish or responsibility shifts. Iovance’s nine-month R&D fell **$58.4 million**, including **$19.6 million less clinical-trial cost** and **$16.1 million less manufacturing fees**. BioNTech’s analogous Genentech collaboration shifted to a royalty structure with future R&D generally assigned to Genentech from January 2027. That required the exercise of a contractual option. Moderna and Merck’s disclosed economics support continued sharing. The sponsor’s first resected lung Phase 3 has a June 2030 estimated primary-completion date in the planning record used by Model. A materially smaller oncology franchise becomes visible after trial evidence, so B’s larger savings fit better after that point. [Iovance, Q3 2026 Form 10-Q, Item 2, R&D expense variance](https://www.sec.gov/Archives/edgar/data/1425205/000119312526448809/iova-20260930.htm) · [BioNTech, Q3 2026 Quarterly Report, Subsequent Events, Roche/Genentech collaboration](https://www.sec.gov/Archives/edgar/data/1776985/000177698526000081/bntxq32026ex991quarterlyre.htm) · [Merck, INTerpath-002, NCT06077760, Study Overview and Primary Completion](https://clinicaltrials.gov/study/NCT06077760)

**Raise B’s period-3 and period-4 R&D to $2,300 million and $2,100 million**, from $2,120 million and $1,850 million. These judgments place total modeled cash operating costs near $4.0 billion in each period, under the company’s definition, with the larger expense reset beginning in period 5. A’s existing budget fits the broader ongoing program. Mature R&D stays at **$2,200 million in A and $1,190 million in B**, given the absence of a disclosed recurring program budget at maturity. The higher B spending is continuing development expense in the schedule. It carries no separate milestone or capex charge.

### N5 — Completed melanoma courses, A and B

Routine adjuvant care supports substantial eventual use, with marked differences by stage. A new U.S. National Cancer Database and Mayo registry study found that **32%** of stage IIB/IIC patients at NCDB sites received adjuvant checkpoint therapy in the first post-approval year, ranging from **27% for IIB to 40% for IIC**. In the study’s historical stage III comparison, uptake reached **58%** in the first year. The Dutch Cancer Registry study found **45.8%** of stage III patients received checkpoint inhibitors and **48.7%** received no adjuvant systemic therapy. Those figures cover established checkpoint drugs in their eligible populations. Intismeran’s positive pivotal results and Merck’s commercial network support meaningful uptake, while the add-on decision, tissue eligibility and new logistics reduce the initial conversion rate. [Jakub et al., *Real-World Adoption of Adjuvant Immune Checkpoint Inhibition*, Methods and Results](https://mayoclinic.elsevierpure.com/en/publications/real-world-adoption-of-adjuvant-immune-checkpoint-inhibition-in-s/) · [Aldenhoven et al., *Insights into Adjuvant Systemic Treatment Selection*, Results §§3.1–3.3](https://link.springer.com/article/10.1007/s11523-024-01090-9) · [Moderna Q3 2026 Form 10-Q, Item 2, INTerpath-001](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

The personalized launch analogue favors a slower ramp. Iovance disclosed **more than 1,000 commercial patients treated** and a network of **more than 100 authorized treatment centers** as of November 2026. Its later-line indication, care setting and reachable population differ. NICE’s managed-access review separately recorded **1,324 adjuvant pembrolizumab patients over two years** in England. Moderna’s deck identifies one operational Marlborough production unit for launch, with six additional units to activate as demand develops. This is a plan for adding capacity. It gives no paid-course throughput by year. Taken together, the records support staging site and payer conversion over several years while leaving room for a material specialist franchise. [Iovance, November 2026 Form 8-K, Exhibit 99.1, slide 12](https://www.sec.gov/Archives/edgar/data/1425205/000119312526450084/iova-ex99_1.htm) · [NICE, TA766, §3.2, Cancer Drugs Fund experience](https://www.nice.org.uk/guidance/ta766/resources/pembrolizumab-for-adjuvant-treatment-of-completely-resected-stage-3-melanoma-pdf-82611439262917#page=8) · [Moderna, November 2026 Analyst Day, slide 38, Modular Production Units](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=38)

**Use 0.4, 2.5, 7.0, 11.5, 16.0, 19.0, 21.5, 22.5, 23.4 and 24.0 thousand completed courses** in periods 1–10 in both outcomes. Model had 3.8, 9.0, 13.5, 17.5 and 19.5 thousand in periods 2–6. The revised period-2 2,500 courses allow for U.S. conversion in a small fraction of the 22,000 eligible pool and some early international starts. The 24,000 mature courses represent approximately 25% of the global serviceable market and remain credible in a case conditional on a viable launch. Commercial referral-to-paid-course conversion, launch geography and plant throughput remain unverified. The course ramp affects conditional cash flows. The studies provide no new event that changes the probability of A or B.

## Revised schedules

The revised attributed revenue is **$4.884 billion and $7.750 billion in A** in periods 5 and 10, and **$4.246 billion and $4.450 billion in B**. Relative to the rounded Weigh figures, these are 7.9% and 7.7% lower for A, and 5.6% and 5.3% lower for B. The differences come from net price and the early melanoma ramp. The period-10 course and respiratory market shares use the same market denominators. Period-10 growth is **3.23% in A** and **2.48% in B**. The first period ends December 1, 2027. Amounts below are derived USD millions, rounded independently.

The price cut translates directly into lower unit contribution because the case still has to make and deliver each course. The mature worldwide manufacturing and fulfillment costs remain **$68,000 per melanoma course** and **$63,750 per lung course**, both Model judgments. At $150,000 net they imply mature oncology gross margins of **54.7%** and **57.5%**. Attributed revenue per course is **$75,000**. The start-of-forecast cash and debt, respiratory revenue, annual SG&A, SBC, capex, D&A and other reinvestment use the Model inputs. The onsite and patent economics carry the same scope. [03 Model](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/03-model.md) · [Revised schedules script](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/workings/04-reinforce-revisions.ps1)

| ID | P | Melanoma revenue | Lung revenue | Total revenue equivalent | Gross profit | R&D | EBIT | EBIT % | Interest and fees | Cash tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 30 | 0 | 2,722 | 1,704 | 2,797 | −2,153 | −79.1% | 56 | 35 | −2,245 |
| A | 2 | 188 | 0 | 3,010 | 1,907 | 2,800 | −1,973 | −65.6% | 60 | 32 | −2,065 |
| A | 3 | 525 | 0 | 3,459 | 2,188 | 2,780 | −1,712 | −49.5% | 70 | 28 | −1,811 |
| A | 4 | 863 | 0 | 3,853 | 2,450 | 2,750 | −1,450 | −37.6% | 78 | 26 | −1,554 |
| A | 5 | 1,200 | 638 | 4,884 | 2,955 | 2,640 | −895 | −18.3% | 87 | 24 | −1,005 |
| A | 6 | 1,425 | 1,425 | 5,820 | 3,456 | 2,375 | −219 | −3.8% | 266 | 22 | −507 |
| A | 7 | 1,613 | 2,325 | 6,746 | 4,004 | 2,160 | 494 | 7.3% | 291 | 24 | 179 |
| A | 8 | 1,688 | 2,925 | 7,272 | 4,312 | 2,070 | 922 | 12.7% | 291 | 52 | 579 |
| A | 9 | 1,755 | 3,165 | 7,508 | 4,398 | 2,120 | 828 | 11.0% | 291 | 44 | 494 |
| A | 10 | 1,800 | 3,300 | 7,750 | 4,485 | 2,200 | 785 | 10.1% | 291 | 41 | 453 |
| B | 1 | 30 | 0 | 2,722 | 1,704 | 2,797 | −2,153 | −79.1% | 56 | 35 | −2,245 |
| B | 2 | 188 | 0 | 3,010 | 1,907 | 2,420 | −1,593 | −52.9% | 60 | 32 | −1,685 |
| B | 3 | 525 | 0 | 3,459 | 2,188 | 2,300 | −1,202 | −34.8% | 68 | 28 | −1,298 |
| B | 4 | 863 | 0 | 3,853 | 2,450 | 2,100 | −700 | −18.2% | 69 | 26 | −795 |
| B | 5 | 1,200 | 0 | 4,246 | 2,694 | 1,530 | 164 | 3.9% | 77 | 26 | 61 |
| B | 6 | 1,425 | 0 | 4,395 | 2,758 | 1,340 | 448 | 10.2% | 274 | 26 | 149 |
| B | 7 | 1,613 | 0 | 4,421 | 2,733 | 1,280 | 503 | 11.4% | 302 | 24 | 177 |
| B | 8 | 1,688 | 0 | 4,347 | 2,613 | 1,130 | 573 | 13.2% | 302 | 31 | 240 |
| B | 9 | 1,755 | 0 | 4,343 | 2,561 | 1,160 | 476 | 11.0% | 302 | 27 | 147 |
| B | 10 | 1,800 | 0 | 4,450 | 2,587 | 1,190 | 452 | 10.2% | 302 | 26 | 124 |

ΔWC is working-capital investment. Net investment includes capex, D&A, working capital and other reinvestment. Owner cash flow is net income less net investment plus net borrowing. Closing operating capital is $600 million of operating cash plus working capital and net fixed assets. The balance sheet also ties to debt plus operating equity.

| ID | P | ΔWC | Net investment | Net borrowing | Owner cash flow | PV of owner cash | Closing WC | Net fixed assets | Operating capital | Debt | Operating equity | Federal NOL |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | −55 | −37 | −22 | −2,230 | −2,033 | −723 | 2,246 | 2,123 | 3,600 | −1,477 | 6,857 |
| A | 2 | −16 | 69 | 84 | −2,049 | −1,704 | −739 | 2,331 | 2,192 | 3,684 | −1,493 | 8,382 |
| A | 3 | 40 | 190 | 232 | −1,768 | −1,340 | −700 | 2,481 | 2,381 | 3,916 | −1,535 | 9,719 |
| A | 4 | 56 | 256 | 0 | −1,809 | −1,250 | −644 | 2,681 | 2,637 | 3,916 | −1,279 | 10,865 |
| A | 5 | 133 | 403 | 0 | −1,409 | −888 | −511 | 2,951 | 3,040 | 3,916 | −876 | 11,601 |
| A | 6 | 169 | 474 | 0 | −982 | −564 | −341 | 3,256 | 3,515 | 3,916 | −401 | 11,965 |
| A | 7 | 224 | 569 | 0 | −390 | −204 | −117 | 3,601 | 4,084 | 3,916 | 168 | 11,802 |
| A | 8 | 139 | 494 | 0 | 85 | 41 | 22 | 3,956 | 4,578 | 3,916 | 662 | 11,297 |
| A | 9 | 51 | 371 | 0 | 122 | 53 | 73 | 4,276 | 4,949 | 3,916 | 1,033 | 10,867 |
| A | 10 | 9 | 274 | 0 | 179 | 71 | 82 | 4,541 | 5,223 | 3,916 | 1,307 | 10,472 |
| B | 1 | −55 | −37 | −22 | −2,230 | −2,033 | −723 | 2,246 | 2,123 | 3,600 | −1,477 | 6,857 |
| B | 2 | −16 | 41 | 50 | −1,676 | −1,393 | −739 | 2,303 | 2,164 | 3,650 | −1,486 | 8,097 |
| B | 3 | 40 | 135 | 165 | −1,268 | −961 | −700 | 2,398 | 2,298 | 3,815 | −1,516 | 9,050 |
| B | 4 | 56 | 191 | 0 | −986 | −681 | −644 | 2,533 | 2,489 | 3,815 | −1,326 | 9,626 |
| B | 5 | 57 | 192 | 0 | −131 | −83 | −587 | 2,668 | 2,681 | 3,815 | −1,134 | 9,557 |
| B | 6 | 75 | 205 | 0 | −56 | −32 | −512 | 2,798 | 2,886 | 3,815 | −929 | 9,418 |
| B | 7 | 116 | 245 | 0 | −67 | −35 | −396 | 2,927 | 3,131 | 3,815 | −684 | 9,256 |
| B | 8 | 67 | 212 | 0 | 28 | 13 | −329 | 3,072 | 3,343 | 3,815 | −472 | 9,039 |
| B | 9 | 22 | 162 | 0 | −16 | −7 | −307 | 3,212 | 3,505 | 3,815 | −310 | 8,900 |
| B | 10 | −7 | 128 | 0 | −4 | −1 | −314 | 3,347 | 3,633 | 3,815 | −182 | 8,780 |

Smaller revenue reduces working-capital investment and the Ares draws to **$316 million in A** and **$215 million in B**, from $351 million and $249 million. A first requires owner funding in period 4 and reaches a **$3,087 million** funding trough in period 7, versus $1,536 million in Model. B retains **$1,136 million** above the operating reserve at its trough, versus $2,274 million. Full refinancing at maturity remains conditional on financing access in these going-concern paths. Period-10 EBIT covers modeled interest and fees **2.70× in A** and **1.50× in B**. A’s funding gap is material before the secured maturity, and B’s coverage gives lenders less room for error. The model includes ownership funding through the negative cash flows under the fixed-share convention. The filed Ares amendment provides existing commitments and terms through stated dates. Replacement lenders and terms are assumptions. [Moderna, Q3 2026 Form 10-Q, Note 11, Debt](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) · [Moderna, November 9, 2026 Form 8-K and Exhibit 10.1, Ares facility](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm)

The lower earnings reduce formula-driven terminal investment. Implied gross capex goes from **$625 million to $523 million** in A and from **$340 million to $308 million** in B between periods 10 and 11. This is a material terminal assumption, especially for A. It depends on capacity additions slowing after the rollout. The terminal cash-tax schedule uses normalized taxes, with remaining usable loss shields valued separately. The modeled remaining shields take 20 years in A and 41 in B to exhaust under the terminal assumptions. Their present values are $354 million and $140 million.

| ID | P11 revenue | P11 EBIT | Interest | Normalized tax | Net income | NOPAT | Net investment | D&A | Capex | ΔWC | Owner cash flow | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 7,944 | 804 | 291 | 128 | 385 | 603 | 156 | 390 | 523 | 2 | 229 | 3,195 |
| B | 4,561 | 464 | 302 | 54 | 107 | 348 | 90 | 220 | 308 | −8 | 18 | 244 |

| ID | PV of periods 1–10 | PV of terminal value | PV of finite tax shield | Excess assets | Unfloored $/share | Floored $/share |
|---|---:|---:|---:|---:|---:|---:|
| A | −7,817 | 1,268 | 354 | 7,550 | 3.16 | 3.16 |
| B | −5,213 | 97 | 140 | 7,550 | 6.00 | 6.00 |

## Other inputs screened

Ranges below use the pre-search evidence and Model’s conventions. Multi-year dollar ranges are period 5/period 10 in USD millions, in the outcome order shown. Shifts in margins and interest rates are in percentage points. Probability tests transfer the stated amount to the first outcome from the second. One-time cash, tax, program capacity and recovery ranges are USD millions. The script prints each bound’s prior evidence rationale. [Sensitivity script](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/workings/04-reinforce-sensitivity.ps1)

| Driver | Lower input | Upper input | Weighted value at lower / upper |
|---|---|---|---:|
| Intismeran gross margin shift at launch / maturity | −20 / −14 pp | +11 / +10 pp | $5.21 / $13.87 |
| Lung courses in A, P5/P10, thousands | 3 / 23 | 14 / 65 | $6.76 / $14.35 |
| Respiratory gross margin shift A–C / D | −8 / −8 pp | +6 / +7 pp | $6.40 / $13.56 |
| SG&A A / B | 970/1,180 · 820/720 | 1,480/1,930 · 1,280/1,270 | $13.40 / $6.32 |
| R&D C / D | 530/460 · 320/230 | 1,100/930 · 780/620 | $11.81 / $8.84 |
| Patent contingency A–D | 0 | 1,300 | $10.78 / $8.16 |
| Readiness and other revenue A–C / D | 90/75 · 55/35 | 275/285 · 205/160 | $9.32 / $11.65 |
| Refinance rate shifts, term / notes | −1.9 / −1.8 pp | +2.5 / +3.0 pp | $11.35 / $9.16 |
| Capex A / B | 390/450 · 245/255 | 740/840 · 520/480 | $11.39 / $9.23 |
| SG&A C / D | 500/425 · 310/190 | 785/715 · 620/440 | $11.28 / $9.60 |
| Probability D versus C | −0.05 | +0.10 | $11.05 / $9.43 |
| Period-1 Jan–Nov respiratory volume, millions | 35 | 49 | $9.66 / $11.26 |
| D&A A / B / C / D | 267/315 · 193/169 · 125/98 · 78/32 | 374/454 · 315/290 · 231/181 · 157/76 | $9.97 / $11.14 |
| Period-1 Jan–Nov R&D | 2,290 | 2,760 | $10.97 / $10.04 |
| Mature respiratory working capital A–C / D | −35% / −15% | −8% / +4% | $10.97 / $10.08 |
| Operating cash reserve | 500 | 900 | $10.73 / $9.84 |
| Oncology working capital / sales equivalent | 3% | 25% | $10.81 / $10.07 |
| Respiratory volume D, P5/P10, millions | 27 / 16 | 38 / 29 | $10.28 / $10.89 |
| Perpetual nominal growth | 1.5% | 3.5% | $10.72 / $10.20 |
| Period-1 Jan–Nov respiratory cost | 795 | 1,040 | $10.69 / $10.20 |
| Period-1 Jan–Nov SG&A | 835 | 1,080 | $10.74 / $10.25 |
| Capex C / D | 142/145 · 45/45 | 270/300 · 135/120 | $10.68 / $10.27 |
| Mature cash tax floor | 8 | 40 | $10.58 / $10.20 |
| Blackstone one-time payment test in P4 | 0 | 250 | $10.51 / $10.13 |
| Probability B versus C | −0.10 | +0.10 | $10.69 / $10.32 |
| Probability A versus B | −0.10 | +0.10 | $10.38 / $10.64 |
| Federal NOL, opening / eligible loss creation | 4,100 / 50% | 6,080 / 100% | $10.36 / $10.61 |
| Normalized state and foreign income tax rate | 2% | 7% | $10.58 / $10.33 |
| Mature other investment A–C | 3 | 55 | $10.54 / $10.36 |
| Probability E versus D | −0.03 | +0.03 | $10.58 / $10.44 |
| October–November cash movement | −100 | +330 | $10.45 / $10.56 |
| Note paydown at maturity A / B / C / D | 0 / 0 / 600 / 2,400 | 900 / 1,200 / 2,450 / 3,000 | $10.47 / $10.39 |
| Disposal proceeds D, cumulative | 90 | 420 | $10.48 / $10.53 |
| Available credit commitment tested | 0 | 900 | $10.46 / $10.51 |
| Federal credits available | 0 | 111 | $10.48 / $10.51 |
| Term paydown at maturity A / B / C / D | 0 / 0 / 0 / 50 | 250 / 280 / 300 / 450 | $10.50 / $10.49 |
| E, five independent recovery tests | Cash 500, asset sales 450, WC realizations 30, cleanup and priority claims 175, patent claim 0 | Cash 1,100, asset sales 1,900, WC realizations 350, cleanup and priority claims 400, patent claim 1,300 | $10.51 / $10.51 for each |

## Evidence

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | Respiratory net price, A–D | Base $56/$55 early/mature. Range $45/$42 to $73/$71. | $0.08 / $25.53 | Higher with premium COVID and combination realization or stronger tenders. Lower with standard flu mix, international procurement and deductions. | [CMS, Vaccine Pricing, 2026–27 tables](https://www.cms.gov/medicare/payment/part-b-drugs/vaccine-pricing) · [CDC, October 2026 Price List, p. 11](https://www.cdc.gov/vaccines-for-children/media/pdfs/2026/10/Combined-Vaccine-Price-List-10-01-26.pdf#page=11) · [Moderna Q3 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | **Kept.** The premium channel has observable payment levels and selection. Net prices and volumes by country, buyer and product remain unsettled. |
| N2 | Intismeran worldwide net course price, A and B | Base $170,000. Range $110,000–$230,000. | $2.84 / $21.71 | Higher with payer recognition of durable incremental efficacy and a larger U.S. mix. Lower with tighter add-on budgets, established options and discounted foreign access. | [NICE TA766, §§3.2–3.3 and 3.11–3.12](https://www.nice.org.uk/guidance/ta766/resources/pembrolizumab-for-adjuvant-treatment-of-completely-resected-stage-3-melanoma-pdf-82611439262917#page=8) · [RAND, International Prescription Drug Price Comparisons, pp. 23–27](https://www.rand.org/content/dam/rand/pubs/research_reports/RRA700/RRA788-3/RAND_RRA788-3.pdf#page=33) · [Delaware Chancery, *Silverberg v. Gold*, p. 6](https://courts.delaware.gov/opinions/download.aspx?ID=199270#page=7) · [NCI, Lifileucel, cost and access](https://www.cancer.gov/news-events/cancer-currents-blog/2024/fda-amtagvi-til-therapy-melanoma?app=true) | **$150,000 judgment.** The blended price reflects the foreign course volume needed at maturity and the cost of adding a treatment to existing care. |
| N3 | Respiratory volume, A–C | Base 51m/45m P5/P10. Range 40m/34m to 60m/58m. | $3.60 / $16.95 | Higher with paid orders, conversion of flu and combination access, and durable booster demand. Lower with limited uptake and substitution. | [Moderna November 2026 slides 18 and 20](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=20) · [HERA, RSV framework](https://health.ec.europa.eu/latest-updates/commission-signs-joint-procurement-contract-vaccines-strengthen-protection-ahead-2026-2027-winter-2026-07-09_en) · [UKHSA, Week 45 report, Figure 39](https://www.gov.uk/government/statistics/national-flu-and-covid-19-surveillance-reports-2026-to-2027-season/national-flu-and-covid-19-surveillance-report-5-november-2026-week-45) | **51m/45m kept.** Initial deliveries support scale and optional purchases leave mature volume unsettled. |
| N4 | Oncology outcome R&D, A and B | A P5/P10 base $2,640m/$2,200m, range $2,150m/$1,650m to $3,200m/$2,800m. B base $1,530m/$1,190m, range $1,140m/$800m to $1,960m/$1,700m. | $15.97 / $3.59 | Higher with overlapping trials, postmarketing expense and ongoing shared R&D. Lower with program stops, deferral or contractual cost transfers. | [Moderna November 2026 slides 46 and 54](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=54) · [Merck Q3 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/mrk-20260930.htm) · [Iovance Q3 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/1425205/000119312526448809/iova-20260930.htm) | **B P3/P4 raised to $2,300m/$2,100m.** The portfolio remains funded through the first major lung trial’s expected readout window. Mature budgets carry forward. |
| N5 | Completed melanoma courses, A and B | Base 17.5k/24k P5/P10. Range 9k/13k to 23k/33k. | $4.44 / $14.70 | Higher with broad coverage, conversion and mature center throughput. Lower with tissue or payer exclusions, slow site starts and alternatives. | [Jakub et al., Methods and Results](https://mayoclinic.elsevierpure.com/en/publications/real-world-adoption-of-adjuvant-immune-checkpoint-inhibition-in-s/) · [Dutch Cancer Registry study, §§3.1–3.3](https://link.springer.com/article/10.1007/s11523-024-01090-9) · [Iovance 8-K exhibit, slide 12](https://www.sec.gov/Archives/edgar/data/1425205/000119312526450084/iova-ex99_1.htm) · [Moderna November 2026 slide 38](https://docs.publicnow.com/viewDoc?filename=178244%5CEXT%5CBE30DCA6A1EBAD5B10C57D354064ABFE8165B757_379E2CD359D32405C0CA6688BA53E37FF1CB86A9.PDF#page=38) | **16k P5 and 24k P10.** A slower early rollout and eventual scale fit the clinical uptake and specialist launch evidence. |

## Sensitivities

Values are USD per share. The rate cases change terminal \(R\) with \(r\). The borrowing case removes incremental draws and keeps modeled maturity refinancing. The ratios case holds period-8 operating margin, capex, D&A and working-capital ratios from period 9 forward, with terminal reinvestment calculated under the Model formula. In B, the higher discount rate reduces the present cost of the early losses by more than it reduces the present value of the later cash flows.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $3.34 | $3.06 | $3.08 | $4.97 |
| B | $5.73 | $6.22 | $6.00 | $7.50 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Multi-Tumor Oncology | 0.30 | $3.16 |
| B | Melanoma Franchise | 0.35 | $6.00 |
| C | Respiratory Refocus | 0.20 | $13.06 |
| D | Procurement Erosion | 0.10 | $2.26 |
| E | Financial Restructuring | 0.05 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$5.89** |

## Change log

Values are sequential so the incremental effect of each finding adds to the rerun. The unrounded weighted values produce the displayed totals.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| N2 | A | 0.30 → 0.30 | $12.49 → $3.60 |
| N2 | B | 0.35 → 0.35 | $11.21 → $7.17 |
| N4 | B | 0.35 → 0.35 | $7.17 → $6.45 |
| N5 | A | 0.30 → 0.30 | $3.60 → $3.16 |
| N5 | B | 0.35 → 0.35 | $6.45 → $6.00 |