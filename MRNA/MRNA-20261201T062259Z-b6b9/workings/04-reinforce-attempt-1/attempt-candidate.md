## Moderna reinforcement — December 1, 2026

The probability-weighted value falls from **$9.99 to $2.51 per diluted share**. Two changes drive the revision. Observed prescribing supports fewer mature oncology starts, and Merck’s filing establishes that Merck would book worldwide third-party intismeran sales while the partners generally share expenses and profits equally. I revised Moderna’s modeled course receipts to reflect those economics. Broad Oncology and Melanoma Franchise fall below the equity floor, with unfloored values of **−$5.58** and **−$1.23** per share. The five operating paths and their probabilities are intact.

I tested **41 input ranges**, one at a time, against Model’s $9.988837 weighted value. The bounds reflect the evidence available before the new research and use the same assumption across affected outcomes. I recorded what evidence would move each of the five selected drivers before searching. The PowerShell script reproduces the screen, the separate and combined revisions, the schedules, and the four sensitivities. Dollar amounts are in nominal U.S. dollars, in millions unless otherwise indicated. All linked sources were retrieved December 1, 2026. [03-model.md](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/03-model.md), [04-reinforce-sensitivities.ps1](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/workings/04-reinforce-sensitivities.ps1)

## Findings

### N1 — Mature oncology starts

A 2026 National Cancer Database study of **7,039** stage IIB/IIC melanoma patients measured first-year adjuvant checkpoint inhibitor uptake of **32%**, with **27%** in IIB and **40%** in IIC. Its stage III benchmark was **58%** after approval. The higher stage III result supports a substantial melanoma franchise. The lower stage II results matter because any new add-on competes for starts within the broader group eligible for adjuvant treatment. In resected lung cancer before widespread immunotherapy, CancerLinQ data show **47.7%** of stage II and **63.5%** of stage III patients received systemic therapy around surgery. These are rates for an entire treatment category. Intismeran would compete for a portion of that category. The later treatment landscape and ten years of adoption leave room above the first-year melanoma observations. Moderna’s proxy confirms that its dedicated site began supplying clinical batches in September 2025, and Tempus confirms a multiyear collaboration to support potential commercialization. Neither gives contracted paid starts or demonstrated annual commercial throughput. [Jakub et al., *Real-World Adoption of Adjuvant Immune Checkpoint Inhibition in Stage IIB/IIC Melanoma*, Abstract, Results](https://mayoclinic.elsevierpure.com/en/publications/real-world-adoption-of-adjuvant-immune-checkpoint-inhibition-in-s/), [ASCO CancerLinQ RESECT study, Results, Treatment Patterns and Figure 2](https://pmc.ncbi.nlm.nih.gov/articles/PMC12174031/), [Moderna, 2026 Proxy Statement, Strategic Manufacturing Investments](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-courtesy-pdf.pdf#page=20), [Tempus, Q3 2026 Shareholder Letter, collaboration announcement, p. 2](https://investors.tempus.com/files/doc_financials/2026/q3/Q3-2026_Letter-to-Shareholders_vF_11-2-26.pdf#page=2)

**Decision.** Reduce P10 paid starts from **85,500 to 72,000 in A** and from **29,200 to 24,000 in B**. The revised judgments imply 24,000 melanoma starts, or 40% of Weigh’s 60,000 patient decisions, plus 48,000 lung starts in A, or 34.3% of its 140,000 incremental decisions. The comparables inform adoption. The market denominators remain Weigh judgments. P1 retains 1,000 starts in each case. P2–P10 retain the shape of each launch ramp and scale to the revised endpoints. A still requires pivotal lung success, approval and broad paid adoption. [02-weigh.md, Size table](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/02-weigh.md)

### N2 — Moderna receipts per oncology start

Merck’s September 10-Q says it would record **worldwide** intismeran product sales and related cost of sales as principal. Moderna would manufacture the product, and the parties would generally share expenses and profits or losses equally. This contradicts Model’s assumption that Moderna would directly book a share of third-party product sales by channel and geography. Moderna subsequently said a manufacturing-related revenue entry was possible and that its presentation was still under discussion with auditors. A transfer payment that reimburses costs could increase reported revenue and expense together. Its effect on owner cash would depend on any incremental manufacturing margin. [Merck, Q3 2026 Form 10-Q, Note 3, Collaborative Arrangements, Moderna subsection](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/R10.htm), [Moderna management, November 18 Jefferies conference, commercialization and accounting Q&A](https://stockanalysis.com/stocks/mrna/transcripts/799321-jefferies-global-healthcare-conference/)

The payer evidence leaves room in both directions. Merck published a September 2026 U.S. Keytruda list price of **$12,517.44** per three-week dose, supporting the possibility of higher course receipts for a differentiated oncology medicine. That figure is a list price for the companion drug. NICE’s evaluation of the same adjuvant melanoma comparator records a confidential access discount. The add-on’s own net price, treatment completion, geographic mix and any manufacturing markup remain unverified. These sources leave Model’s underlying end-market net course assumption plausible. [Merck, Keytruda Cost and Financial Support, Cost Information and September 2026 price footnote](https://www.keytruda.com/financial-support/), [NICE, Pembrolizumab for Adjuvant Stage IIB or IIC Melanoma, committee papers, Technology Details, p. 4](https://www.nice.org.uk/guidance/gid-ta10786/documents/1#page=5)

**Decision.** Replace the prior **60%** modeling share with **50%** of assumed end-market receipts before separately modeled shared costs. The original and revised P10 inputs imply the same end-market net course amounts of **$116,667 in A** and **$115,000 in B**. Moderna’s modeled revenue-equivalent per start falls from **$70,000 to $58,333 in A** and from **$69,000 to $57,500 in B**. I applied the same `50/60` conversion throughout P1–P10. The annual cost ratio updates mechanically to preserve Model’s dollar cost per start, including **$22,400 in A** and **$25,185 in B** at P10. SG&A and R&D still carry the original commercial and development expenses. The resulting revenue line is a valuation representation of receipts before modeled costs. Moderna’s final GAAP classification and actual cost settlement with Merck remain open.

### N3 — R&D spending

In September 2024 Moderna expected **$4.2–$4.5 billion** of FY2025 R&D. Actual expense was **$3.132 billion**, down from **$4.543 billion** in FY2024. The 2026 proxy reports approximately **$2.0 billion** in total cash-cost savings in 2025, which includes costs beyond R&D. These results support the ability to cut materially when programs wind down. The later evidence also shows spending that persists when a franchise works. Moderna booked **$293 million** of intismeran collaboration expense net of Merck reimbursements in the first nine months of 2026. Merck had **$223 million** of net shared facility costs capitalized at September 30. A retains multiple oncology programs. C and D still require vaccine updates and postmarketing work, including the confirmatory evidence specified in the mFLUSIVA approval. [Moderna, September 2024 R&D Day, Financial Framework](https://www.sec.gov/Archives/edgar/data/1682852/000168285224000049/exhibit991-09122024.htm), [Moderna, FY2025 Form 10-K, Item 7, Research and Development Expenses](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, 2026 Proxy Statement, Total Revenue and Operating Expenses](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-courtesy-pdf.pdf#page=20), [Moderna, Q3 2026 Form 10-Q, Note 5, Merck](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/R12.htm), [Merck, Q3 2026 Form 10-Q, Note 3, Moderna](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/R10.htm), [FDA, mFLUSIVA approval action, p. 4](https://www.fda.gov/media/194538/download#page=4)

**Decision.** Keep P10 R&D of **$2,320 million / $1,140 million / $620 million / $203 million** in A/B/C/D and the existing annual paths. Moderna has demonstrated large reductions. The filings do not establish the eventual annual costs of the specific portfolios in B–D or a cost reduction triggered by fewer paid starts in A.

### N4 — COVID net price per dose

The CDC’s 2026–27 adult schedule lists U.S. federal contract prices of **$96.26 for Spikevax** and **$121.32 for mNEXSPIKE**, with corresponding private-sector schedule prices of **$151.726** and **$221.25**. The same federal schedule includes a competing vaccine at **$78.414**. These observations support higher prices where Moderna preserves U.S. branded economics and demonstrate competition within a single channel. They describe U.S. procurement and listed prices. The Canadian award record establishes an active Moderna contract alongside a Pfizer award, but gives no matching dose denominator for a realized Moderna unit price. Global tender terms, channel deductions, and the future split between direct sales and lower-receipt partner sales remain unresolved. [CDC, September 18 Adult COVID-19 Vaccine Price List, p. 1, Cost/Dose columns](https://www.cdc.gov/vaccines-for-children/media/pdfs/2026/09/Adult-COVID-19-Vaccine-Price-List_SEP_18-update.pdf#page=1), [Public Services and Procurement Canada, COVID-19 Vaccines, CW2407275, Details and Related Awards](https://canadabuys.canada.ca/en/tender-opportunities/contract-history/cw2407275-001), [Moderna, Q3 2026 Form 10-Q, Note 3, Product Sales](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**Decision.** Keep P10 blended net prices of **$45 / $45 / $47 / $31.30** in A/B/C/D. Comparable net receipts and shipped doses across contracts and the U.S. channel would settle whether Model gives too much weight to lower-price business.

### N5 — COVID paid dose volume

UKHSA recorded **3.70 million** autumn 2026 vaccinations through November 22 across the two reported eligible cohorts in England. Comparable uptake declined from **60.4% to 56.1%** for people 75 and older and from **27.7% to 23.9%** among younger immunosuppressed people. Canada reported **23%** adult uptake in fall 2025, down from the previous season. These data support continuing category erosion. There is also a continuing repeat-dose market. CDC’s October 31 U.S. adult survey put uptake at **13.9%** early in the 2026–27 season, and UKHSA lists Moderna’s preparedness and supply agreement through December 2032 alongside awards to other COVID suppliers. The surveillance measures mix brands. Orders, shipments and administrations can differ substantially in a season. [UKHSA, November 26, 2026 National Flu and COVID-19 Surveillance, COVID-19 Vaccine Uptake, Figure 39](https://www.gov.uk/government/statistics/national-flu-and-covid-19-surveillance-reports-2026-to-2027-season/national-flu-and-covid-19-surveillance-report-26-november-2026-week-48), [UKHSA, November 27, 2025 report, Figure 38](https://www.gov.uk/government/statistics/national-flu-and-covid-19-surveillance-reports-2025-to-2026-season/national-flu-and-covid-19-surveillance-report-27-november-2025-week-48), [Public Health Agency of Canada, Seasonal Respiratory Vaccination Coverage Survey, COVID-19 coverage](https://health-infobase.canada.ca/vaccination/seasonal-respiratory-vaccination-coverage-survey/report.html), [CDC, COVID-19 Vaccination Dashboard, Adults 18+](https://www.cdc.gov/covidvaxview/weekly-dashboard/index.html), [UKHSA, Vaccine Prospectus, Contracted Vaccines table](https://assets.publishing.service.gov.uk/media/6a8ecd1a01bbff0bf8f97a04/Vaccine_Prospectus_-_The_National_Immunisation_Programme_and_vaccine_products.pdf#page=22)

**Decision.** Keep P10 paid COVID doses at **32 million / 27 million / 35.5 million / 13 million** in A/B/C/D. The data support the modeled declines in A, B and D and give evidence of current contracted access in C. They leave Moderna’s multinational commercial share, future orders and renewal volumes unsettled. C’s assumed successor contracts remain a condition of that outcome.

## Revised schedules

Cases A and B use each period’s revised paid starts multiplied by the revised receipts per start. The lower volume reduces absolute oncology production cost with the original unit cost. Lower revenue changes working capital, early draw timing, interest, taxes and operating equity. All years balance under Model’s operating balance-sheet convention. P1 ends December 1, 2027. P10 ends December 1, 2036. Starts and receipt per start are in thousands. The other schedule columns are USD millions except percentages.

### A — Broad Oncology

| P | Starts | Receipt/start | Oncology cost | Oncology receipts | Total revenue | Growth | Total cost of sales | EBIT | Margin | Interest | Cash tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1.00 | 58.33 | 36.4 | 58.3 | 2,515.8 | — | 985.5 | −2,324.6 | −92.4% | 56.9 | 25.0 | −2,406.5 |
| 2 | 6.74 | 60.00 | 232.8 | 404.2 | 2,905.2 | 15.5% | 1,142.8 | −2,077.6 | −71.5% | 65.3 | 25.0 | −2,167.9 |
| 3 | 13.47 | 60.83 | 413.1 | 819.6 | 3,367.6 | 15.9% | 1,325.9 | −1,788.3 | −53.1% | 79.7 | 25.0 | −1,893.0 |
| 4 | 19.79 | 60.83 | 549.0 | 1,203.9 | 3,752.9 | 11.4% | 1,447.7 | −1,549.8 | −41.3% | 84.8 | 25.0 | −1,659.6 |
| 5 | 29.47 | 60.83 | 763.8 | 1,793.0 | 4,379.0 | 16.7% | 1,671.7 | −1,162.7 | −26.6% | 84.8 | 25.0 | −1,272.5 |
| 6 | 42.11 | 60.00 | 970.1 | 2,526.3 | 5,109.3 | 16.7% | 1,873.7 | −634.4 | −12.4% | 233.8 | 25.0 | −893.2 |
| 7 | 54.74 | 60.00 | 1,182.3 | 3,284.2 | 5,915.2 | 15.8% | 2,099.0 | −23.8 | −0.4% | 290.0 | 25.0 | −338.8 |
| 8 | 64.00 | 59.17 | 1,363.2 | 3,786.7 | 6,445.7 | 9.0% | 2,301.5 | 294.2 | 4.6% | 290.0 | 25.1 | −20.9 |
| 9 | 69.47 | 58.33 | 1,507.6 | 4,052.6 | 6,670.6 | 3.5% | 2,442.1 | 358.5 | 5.4% | 290.0 | 27.2 | 41.2 |
| 10 | 72.00 | 58.33 | 1,612.8 | 4,200.0 | 6,860.0 | 2.8% | 2,561.8 | 398.2 | 5.8% | 290.0 | 30.0 | 78.2 |

| P | WC investment | Net borrowing | Owner cash flow | Closing WC | Fixed assets | Operating capital | Debt | Operating equity | Federal NOL |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 95.0 | 47.0 | −2,424.6 | −629.0 | 2,102 | 2,466.0 | 3,672.0 | −1,206.0 | 6,238.4 |
| 2 | 77.0 | 148.0 | −2,151.8 | −552.0 | 2,157 | 2,598.0 | 3,820.0 | −1,222.0 | 7,352.7 |
| 3 | 147.9 | 180.0 | −1,965.9 | −404.1 | 2,262 | 2,850.9 | 4,000.0 | −1,149.1 | 8,324.0 |
| 4 | 178.9 | 0.0 | −1,983.6 | −225.2 | 2,407 | 3,174.8 | 4,000.0 | −825.2 | 9,174.1 |
| 5 | 247.1 | 0.0 | −1,704.6 | 21.9 | 2,592 | 3,606.9 | 4,000.0 | −393.1 | 9,822.7 |
| 6 | 131.4 | 0.0 | −1,269.6 | 153.3 | 2,837 | 3,983.3 | 4,000.0 | −16.7 | 10,274.2 |
| 7 | 112.9 | 0.0 | −741.7 | 266.2 | 3,127 | 4,386.2 | 4,000.0 | 386.2 | 10,437.4 |
| 8 | 56.1 | 0.0 | −377.0 | 322.3 | 3,427 | 4,742.3 | 4,000.0 | 742.3 | 10,434.7 |
| 9 | 44.6 | 0.0 | −283.4 | 366.9 | 3,707 | 5,066.9 | 4,000.0 | 1,066.9 | 10,390.9 |
| 10 | 44.7 | 0.0 | −231.5 | 411.6 | 3,972 | 5,376.6 | 4,000.0 | 1,376.6 | 10,321.6 |

### B — Melanoma Franchise

| P | Starts | Receipt/start | Oncology cost | Oncology receipts | Total revenue | Growth | Total cost of sales | EBIT | Margin | Interest | Cash tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1.00 | 58.33 | 36.4 | 58.3 | 2,515.8 | — | 985.5 | −2,244.6 | −89.2% | 56.9 | 25.0 | −2,326.5 |
| 2 | 6.16 | 60.00 | 217.5 | 369.9 | 2,865.9 | 13.9% | 1,126.7 | −1,820.8 | −63.5% | 64.9 | 25.0 | −1,910.7 |
| 3 | 11.92 | 60.83 | 382.8 | 725.0 | 3,263.0 | 13.9% | 1,306.5 | −1,123.5 | −34.4% | 74.6 | 25.0 | −1,223.0 |
| 4 | 15.21 | 60.83 | 449.6 | 925.0 | 3,427.0 | 5.0% | 1,357.7 | −570.7 | −16.7% | 78.4 | 25.0 | −674.1 |
| 5 | 18.41 | 60.00 | 503.7 | 1,104.7 | 3,586.7 | 4.7% | 1,415.3 | −138.7 | −3.9% | 78.4 | 25.0 | −242.1 |
| 6 | 20.55 | 60.00 | 532.6 | 1,232.9 | 3,561.9 | −0.7% | 1,398.1 | 73.8 | 2.1% | 260.6 | 25.0 | −211.8 |
| 7 | 21.86 | 59.17 | 543.3 | 1,293.6 | 3,511.6 | −1.4% | 1,365.4 | 206.1 | 5.9% | 324.3 | 25.0 | −143.2 |
| 8 | 22.68 | 58.33 | 555.8 | 1,323.3 | 3,444.3 | −1.9% | 1,360.2 | 174.1 | 5.1% | 324.3 | 25.0 | −175.2 |
| 9 | 23.59 | 57.50 | 586.0 | 1,356.4 | 3,385.4 | −1.7% | 1,354.5 | 120.9 | 3.6% | 324.3 | 25.0 | −228.4 |
| 10 | 24.00 | 57.50 | 604.4 | 1,380.0 | 3,451.0 | 1.9% | 1,407.8 | 113.2 | 3.3% | 324.3 | 25.0 | −236.2 |

| P | WC investment | Net borrowing | Owner cash flow | Closing WC | Fixed assets | Operating capital | Debt | Operating equity | Federal NOL |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 95.0 | 42.0 | −2,344.6 | −629.0 | 2,097 | 2,461.0 | 3,667.0 | −1,206.0 | 6,196.8 |
| 2 | 55.8 | 79.0 | −1,902.5 | −573.2 | 2,112 | 2,531.8 | 3,746.0 | −1,214.2 | 7,177.4 |
| 3 | 116.4 | 178.5 | −1,203.9 | −456.8 | 2,155 | 2,691.2 | 3,924.5 | −1,233.3 | 7,800.3 |
| 4 | 182.7 | 0.0 | −926.7 | −274.2 | 2,225 | 2,943.8 | 3,924.5 | −980.7 | 8,137.9 |
| 5 | 166.6 | 0.0 | −488.6 | −107.6 | 2,305 | 3,190.4 | 3,924.5 | −734.1 | 8,250.8 |
| 6 | 107.6 | 0.0 | −409.4 | 0.0 | 2,395 | 3,388.0 | 3,924.5 | −536.5 | 8,347.9 |
| 7 | 52.7 | 0.0 | −305.9 | 52.7 | 2,505 | 3,550.7 | 3,924.5 | −373.8 | 8,409.4 |
| 8 | 16.2 | 0.0 | −296.4 | 68.9 | 2,610 | 3,671.9 | 3,924.5 | −252.6 | 8,487.5 |
| 9 | 15.7 | 0.0 | −344.2 | 84.6 | 2,710 | 3,787.6 | 3,924.5 | −136.9 | 8,593.3 |
| 10 | 1.6 | 0.0 | −332.8 | 86.3 | 2,805 | 3,884.3 | 3,924.5 | −40.2 | 8,703.1 |

### Valuation bridge

A’s revised revenue is **12.4% below Weigh in P5** and **23.8% below in P10**. B’s is **5.6%** and **9.2%** below. Owner cash flow stays negative in all ten explicit periods of both paths. With the operating plans, refinancing and $650 million litigation allowance modeled, the cumulative shortfall beyond opening excess cash is about **$6.36 billion in A** and **$1.78 billion in B**, before discounting. The implied financing need is particularly material in B, where P11 EBIT of $115.4 million covers only part of $324.3 million of interest. The values below carry through Weigh’s paths and Model’s financing convention. A new capital structure or a further operating reset would require its own underwriting.

A’s P11 owner cash flow turns positive when Model’s terminal reinvestment formula reduces net investment from **$309.7 million in P10 to $59.3 million in P11**. The corresponding step in B is **$96.6 million to $18.3 million**, with owner cash flow still negative. This discontinuity matters for persistence. The terminal margin is the revised P10 margin, and the terminal investment rate still uses Model’s `g/R` at the revised NOPAT.

| Valuation line | A | B |
|---|---:|---:|
| P10 operating margin | 5.80% | 3.28% |
| Long-run growth `g` | 2.50% | 2.00% |
| Return on new capital `R` | 13.00% | 9.55% |
| NOPAT reinvested | 19.23% | 20.94% |
| P11 revenue | 7,031.5 | 3,520.0 |
| P11 NOPAT | 308.6 | 87.3 |
| P11 interest | 290.0 | 324.3 |
| P11 normalized net income | 89.3 | −157.9 |
| P11 net investment | 59.3 | 18.3 |
| P11 owner cash flow | 30.0 | −176.2 |
| Terminal value at P10 | 425.3 | −2,334.0 |
| PV of P1–P10 cash flow | −9,484.6 | −6,420.7 |
| PV of terminal value | 170.8 | −937.5 |
| PV of finite post-P10 tax shields | 89.3 | 0.0 |
| Opening excess assets less litigation PV | 6,832.7 | 6,832.7 |
| Equity before floor | −2,391.8 | −525.5 |
| Per share before floor | **−$5.58** | **−$1.23** |
| Per share after floor | **$0.00** | **$0.00** |

### Other input ranges screened

These were the other 36 tests. Inputs are in case order, with A–D the default. The value columns follow the input order. The bounds are judgments based on Model’s filing, contract, historical cost and operating evidence. Dollar inputs are in millions unless a unit is specified. [03-model.md, Material Assumptions](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/03-model.md), [04-reinforce-sensitivities.ps1, range inputs and anchors](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/workings/04-reinforce-sensitivities.ps1)

| Assumption | Range tested | Weighted value at the two ends |
|---|---|---:|
| P10 oncology cost ratio, A/B | 24%/28% → 45%/52% | $12.70 / $5.17 |
| P10 SG&A | 1,240/620/575/140 → 1,940/1,050/960/300 | $13.16 / $5.67 |
| P10 vaccine cost ratio | 31%/32%/30%/33% → 47%/49%/47%/50% | $12.90 / $5.98 |
| P10 other vaccine volume, million doses | 16/12/21/6 → 35/25/40/15 | $7.29 / $12.86 |
| P10 other vaccine net price per dose | $25/$25/$25/$20 → $49/$49/$49/$36 | $7.47 / $12.54 |
| Oncology ramp, A/B | Middle years one year slower → one year faster | $7.94 / $11.84 |
| R&D cuts | Middle years one year earlier → one year later | $11.63 / $8.26 |
| Contingent litigation | 0 → 1,300 | $11.33 / $8.65 |
| Refinancing rates, secured/unsecured | A 5.5%/6.5%, B 6.5%/7.5%, C 7%/8.5%, D 8% secured → A 8.5%/10.5%, B 9.5%/11.5%, C 10.5%/13.5%, D 12.5% secured | $10.53 / $8.35 |
| P10 capex | 400/180/130/25 → 850/410/310/75 | $10.87 / $8.81 |
| P10 other revenue | 80/60/40/55 → 250/150/110/145 | $9.35 / $10.78 |
| P10 readiness revenue | 85/50/120/0 → 200/155/255/45 | $9.45 / $10.70 |
| Jan–Nov 2027 R&D plan | 2,300/2,250/1,760/1,620 → 2,850/2,800/2,500/2,350 | $10.54 / $9.31 |
| Opening operating reserve | 500 → 1,000 | $10.56 / $9.42 |
| P10 D&A | 300/160/90/15 → 495/285/185/45 | $9.57 / $10.58 |
| P10 closing operating WC/revenue | −2%/−4.5%/−20%/−2% → 14%/10%/−4.5%/12% | $10.47 / $9.47 |
| October–November operating cash use | 425 → 700 | $10.27 / $9.64 |
| Terminal new-capital return, A/C | 10%/10% → 16.95%/13% | $9.69 / $10.24 |
| P10 license and minor investment, A/B/C | 20/5/0 → 105/60/35 | $10.14 / $9.72 |
| December operating cost stub | 415 → 540 | $10.13 / $9.88 |
| Opening term interest rate | 7.25% → 10.5% | $10.06 / $9.86 |
| Long-run growth | 1.5%/1%/1%/0.5% → 3.5%/3%/3%/2.5% | $10.05 / $9.88 |
| Opening seasonal collections | 560 → 1,000 | $9.93 / $10.08 |
| Domestic taxable earnings share | 60% → 100% | $9.89 / $10.04 |
| December revenue stub | 96 → 166 | $9.92 / $10.06 |
| Eligible future federal/state loss shares | 40%/30% → 85%/70% | $9.91 / $10.04 |
| Delayed-draw capacity, A/B/C | 0 → 900 | $9.88 / $10.00 |
| Opening federal NOL | 4,100 → 6,000 | $9.95 / $10.02 |
| Licensed-vaccine asset proceeds, D | 150 → 500 | $9.97 / $10.01 |
| Opening state NOL | 600 → 2,600 | $9.98 / $10.00 |
| Restructuring legal payment, E | 0 → 1,300 | $10.01 / $9.99 |
| Opening federal credit realization | 0 → 111 | $9.97 / $9.99 |
| Restructuring timing, E | P3 → P5 | $10.01 / $9.99 |
| Restructuring proceeds, E | 600 → 2,100 | $9.99 / $10.00 |
| Restructuring annual cash burn, E | 900 → 1,450 | $10.00 / $9.99 |
| Restructuring other priority costs, E | 350 → 850 | $9.99 / $9.99 |

## Evidence

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after or kept, and why |
|---|---|---|---|---|---|---|
| N1 | P10 paid oncology starts, A/B | 85.5k/29.2k. Tested 58k/17k → 110k/39k. | $2.51 → $17.11 | Higher eligible uptake and demonstrated capacity raise it. Low adjuvant uptake, label limits or delivery attrition lower it. | [Jakub et al., Results](https://mayoclinic.elsevierpure.com/en/publications/real-world-adoption-of-adjuvant-immune-checkpoint-inhibition-in-s/), [CancerLinQ RESECT, Results](https://pmc.ncbi.nlm.nih.gov/articles/PMC12174031/), [Moderna, 2026 Proxy, Manufacturing](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-courtesy-pdf.pdf#page=20) | **72k/24k.** Prescribing supports an established franchise with lower adoption than the previous case centers. |
| N2 | P10 Moderna revenue-equivalent per oncology start, A/B | $70k/$69k. Tested $44k → $91k in both. | $2.51 → $17.08 in the screen. $2.51 → $20.75 at the same ends holding cost per start fixed. | Higher audited economic retention or higher net course receipts raise it. A narrower allocation, payer discounts or incomplete courses lower it. | [Merck, Q3 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/R10.htm), [Moderna, November 18 accounting Q&A](https://stockanalysis.com/stocks/mrna/transcripts/799321-jefferies-global-healthcare-conference/), [Merck, Keytruda U.S. WAC](https://www.keytruda.com/financial-support/), [NICE, committee papers, p. 4](https://www.nice.org.uk/guidance/gid-ta10786/documents/1#page=5) | **$58.33k/$57.50k.** Use the equal economic split and preserve unit costs. Final GAAP presentation and net price remain unsettled. |
| N3 | P10 R&D, A–D | 2,320/1,140/620/203. Tested 1,750/850/450/160 → 2,800/1,600/1,000/325. | $14.90 → $3.27 | Mandatory trials and recurring development raise it. Demonstrated cuts and partner reimbursement lower it. | [Moderna, September 2024 R&D Day, Financial Framework](https://www.sec.gov/Archives/edgar/data/1682852/000168285224000049/exhibit991-09122024.htm), [FY2025 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Q3 2026 Form 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/R12.htm) | **Kept.** Actual cuts and continuing commitments establish direction. Neither quantifies the eventual cost of the four portfolios. |
| N4 | P10 COVID net price per dose, A–D | $45/$45/$47/$31.30. Tested $35/$35/$35/$24 → $58/$58/$58/$38. | $6.16 → $14.35 | Durable branded net receipts raise it. Lower tender receipts and higher deductions lower it. | [CDC, Adult COVID-19 Vaccine Price List, p. 1](https://www.cdc.gov/vaccines-for-children/media/pdfs/2026/09/Adult-COVID-19-Vaccine-Price-List_SEP_18-update.pdf#page=1), [CanadaBuys, CW2407275, award details](https://canadabuys.canada.ca/en/tender-opportunities/contract-history/cw2407275-001) | **Kept.** Public U.S. prices do not establish the global net channel mix. |
| N5 | P10 COVID doses, A–D | 32m/27m/35.5m/13m. Tested 21m/18m/25m/8m → 42m/35m/45m/18m. | $5.64 → $13.77 | Growing uptake, proven market share and contracted orders raise it. Lower uptake, narrower eligibility and smaller realized orders lower it. | [UKHSA, 2026 week 48, Figure 39](https://www.gov.uk/government/statistics/national-flu-and-covid-19-surveillance-reports-2026-to-2027-season/national-flu-and-covid-19-surveillance-report-26-november-2026-week-48), [Canada, SRVCS, COVID-19 coverage](https://health-infobase.canada.ca/vaccination/seasonal-respiratory-vaccination-coverage-survey/report.html), [CDC, COVIDVaxView, Adults 18+](https://www.cdc.gov/covidvaxview/weekly-dashboard/index.html) | **Kept.** Declining use and retained access both have evidence. Brand-specific shipments and future orders are missing. |

## Sensitivities

Each cell shows the floored per-share value and, in parentheses, the unfloored value.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $0.00 (−$6.13) | $0.00 (−$5.02) | $0.00 (−$5.75) | $0.00 (−$10.50) |
| B | $0.00 (−$2.25) | $0.00 (−$0.39) | $0.00 (−$1.36) | $0.00 (−$0.34) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Broad Oncology | 25% | $0.00 |
| B | Melanoma Franchise | 45% | $0.00 |
| C | Contracted Vaccines | 20% | $10.64 |
| D | Licensed Vaccines | 7% | $5.41 |
| E | Creditor Restructuring | 3% | $0.00 |
| | **Probability-weighted value** | **100%** | **$2.51** |

## Change log

N1 is applied first. N2 is then applied to the revised starts. N2 alone would have produced **$2.01** per share in A and **$1.51** in B, with a weighted value of **$3.69**. Sequential attribution makes the effect of the equity floor visible.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| N1 | A | 25% → 25% | $16.35 → $7.34 |
| N1 | B | 45% → 45% | $7.54 → $3.50 |
| N2 | A | 25% → 25% | $7.34 → $0.00 |
| N2 | B | 45% → 45% | $3.50 → $0.00 |