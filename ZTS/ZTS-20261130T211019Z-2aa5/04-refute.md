# 04 Refute — Zoetis Inc. (NYSE ZTS)

**Corrected probability-weighted value: $85.43 per share.** One calculation error raised the unrounded value from **$85.425188 to $85.426568**, a gain of **$0.001379 per share**. The five outcomes and their probabilities stand.

## Findings and evidence

All external sources were retrieved November 30, 2026. Financial amounts are USD millions except per-share values. The [independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/04-refute-recompute.ps1) takes the published assumptions as inputs. After calculating the values independently, it compared **40 original annual rows across 20 fields** with the original implementation, matching to its printed precision. The corrected operating balance sheets also balance in every period.

**R1 — December’s sales mix entered the first-year gross-profit calculation twice.** The model correctly combined December 2026 revenue with January–November 2027 revenue. It then used that combined mix to calculate the gross margin for January–November and added December gross profit separately. Let \(J_i\) be January–November sales in bucket \(i\), \(d_i\) December sales, and \(m_i\) the FY2027 gross margin assumption for the bucket. The first calculation in the model was \(\sum (J_i+d_i)m_i\), scaled by \(\sum J_i/\sum(J_i+d_i)\). The corrected calculation is \(\sum J_i m_i\). Both add the same December gross profit of **487.23**. This is a formula error in Model. The Weigh assumptions and underlying revenue bridge are unchanged. [Original gross-profit calculation](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/03-model-dcf.ps1:252), [Zoetis November 5, 2026 Exhibit 99.1, FY2026 guidance and 9M reconciliation][guide], [Zoetis September 2026 Form 10-Q, Note 4 sales by species][q]

**Outcomes and new disclosures.** The audit ran on the valuation date, November 30. I checked EDGAR and Zoetis’s investor and company news archives for subsequent disclosures and found no later-dated item available at retrieval. One relevant release predates the cut-off and was missing from the earlier discussion. On **November 25**, Zoetis announced a **conditional USDA license for the first equine Lyme vaccine labeled for horses**. It adds evidence of vaccine development capability. The release supplies no commercial uptake or economics that would warrant a separate outcome or a change in odds. Its adoption risk sits within the existing companion and vaccine paths. [SEC EDGAR, Zoetis filing history][edgar], [Zoetis press-release archive][news], [Zoetis November 25 equine Lyme vaccine announcement][equine]

- **A and B remain distinct.** A requires newly treated patients and repeat paid use from longer-acting products. B is driven by direct substitution and replacement of mature-product earnings by the rest of the portfolio. The Cytopoint Plus license establishes availability for launch. Elanco’s reported adoption of Zenrelia and Credelio Quattro supports substitution, and Zoetis’s filings separately show livestock and international offsets. Varying the pace of generic erosion belongs inside B. [Zoetis November 11 Cytopoint Plus license announcement][cyto], [Elanco September 2026 10-Q, Item 2 Pet Health][elan], [Zoetis September 2026 10-Q, Item 2 segment analysis][q]
- **C requires a different cause from B.** The deciding event is persistent loss of bargaining power across multiple franchises on renewal or through alternate dispensing. The largest distributor represented about **16%** of FY2025 sales, management describes multiyear clinic contracts, and the UK medicines rules create a route to purchase prescriptions elsewhere. These establish a mechanism. Manufacturer discount and payment-term effects remain unknown and sit within C’s current odds. [Zoetis FY2025 10-K, Item 1 Customers][k], [Zoetis November 5 call, p. 18][call], [UK CMA compliance guidance, medicines section][cma]
- **D and E retain their separate triggers.** The UK VMD review continued to find a positive benefit-risk balance for most treated dogs, and EMA called for label changes and monitoring. That supports keeping a binding access restriction at a low probability. E requires a forced exchange, payment failure or restructuring, with covenant compliance and undrawn liquidity weighing against it. Its recovery pool of **8,297.81** falls below even **9,156.00** of modeled debt and finance lease claims. Total claims and costs of **12,562.85** leave a **−$8.03** unfloored present residual per share and **$0.00** to common after the floor. [UK VMD February 2026 Librela assessment][vmd], [EMA CVMP March 2026 meeting highlights][ema], [Zoetis September 2026 10-Q, Notes 8–9 and 15 and liquidity discussion][q]

**Moats and return on new capital.** The FDA listings confirm expiry in **2030–2033** for relevant original Apoquel and core Simparica Trio claims, with selected formulation patents to **2041**. These dates cover specific claims, and current competitor adoption demonstrates that therapeutically different products can take share today. The durable case rests on existing shared production and commercial infrastructure and proprietary vaccine know-how. Zoetis describes proprietary master seeds and adjuvants, and filed FY2025 vaccine sales of **1,959** were **20.7%** of company sales, an upper bound on the revenue protected by those vaccine barriers. In A, B and D, the retained scale benefit extends across the unaffected portfolio. In C, buyer capture weakens the commercial return on scale and the protected vaccine subset alone is insufficient to establish a consolidated premium. IDEXX’s installed instruments support the diagnostic switching-cost mechanism as a precedent, while Zoetis-specific retention remains undisclosed. The cited Damodaran benchmark is correctly **16.95% lease- and R&D-adjusted after-tax ROIC** for U.S. pharmaceuticals. The A/B/D marginal returns of **15.50% / 12.50% / 11.50%** are judgments below that benchmark and Zoetis’s rebuilt **27.34%** FY2025 historical ROIC. C stays at **9.34%**. The moat test produced no change to margins. [FDA Green Book, Section 3, NADAs 141-345, 141-521 and 141-555][patents], [Zoetis FY2025 10-K, Item 1, Note 4 and pp. 58 and 60][k], [IDEXX Q3 2026 release, Companion Animal Group][idexx], [Damodaran January 2026 ROIC, Drugs (Pharmaceutical) row][roc]

**Baseline, dates and funding.** I rebuilt the common trailing baseline using the September filings and the company’s fiscal alignment supplement. Revenue **7,121 + 2,259 = 9,380**, attributable net income **1,883 + 534 = 2,417**, and operating cash flow **1,880 + 2,900 − 2,056 = 2,724** reconcile on the aligned basis. The trailing operating-income estimate is **3,307**, from 9M2026 EBIT of **2,585**, aligned Q4 2025 pretax income of **674**, and original-basis Q4 interest and other deductions of **57** and **−9**. Original-basis Q4 detail gives modeled trailing D&A **478**, capex **495**, SBC **100**, trade WC investment **425**, broader asset and liability investment **524**, and net acquisitions **169**. The absence of full recast Q4 cost and investment detail is a limitation in Research that Model carried through explicitly. [Zoetis FY2025 10-K, pp. 58 and 62][k], [Zoetis September 2025 Form 10-Q, pp. 1 and 6][q25], [Zoetis September 2026 Form 10-Q, pp. 1 and 6][q], [Zoetis fiscal alignment supplement, pp. 3 and 5][recast]

The Treasury row gives **4.93%** for November 30 and Damodaran gives **4.41%** for November 1, so `r = 0.0934` exactly. Weigh’s probabilities add to **1.00**. The **9,270** FY2026 guidance midpoint less **7,121** reported revenue implies **2,149** for Q4, against **2,391** in Q3. The estimated normalized Q4 net income of **439.59** falls within the **417–457** Q4 income range implied by reported guidance. All four period-1 paths end November 30, 2027. I reproduced `L = 9,055 / 11,208.4`, the **406.316147 million** share proxy, and excess assets of **1,089.51**. The October 30 record-date dividend deduction reconciles to **215.35**. The **180** post-quarter buyback allowance, the operating cash floor and foreign retention remain estimates. The tax reserve settlement and loss-asset use likewise depend on timing the filings do not establish. These uncertainties remain in A–D cash conversion and in E’s recovery conditions. [Treasury daily par yields, November 30 row][tsy], [Damodaran November 1 implied ERP][erp], [Zoetis guidance exhibit][guide], [Zoetis September 2026 10-Q, cover, balance sheet and Notes 8–9][q], [Zoetis October 8 dividend release][div]

**Operating and terminal economics.** I recomputed owner cash from net income after SBC, D&A, capex, changes in working capital, other reinvestment and net borrowing. All going-concern periods are cash-positive. Period-10 incremental EBIT per additional dollar of sales is **40.5¢ / 35.8¢ / 35.9¢ / 43.8¢** in A/B/C/D, versus operating margins of **39.58% / 36.66% / 31.28% / 35.40%**. D’s higher increment reflects the last year of cost and mix recovery, while the terminal calculation holds its margin flat. A retains R&D spending and benefits from premium mix and overhead absorption. B recovers selling expense efficiency despite weaker gross economics. C retains the cost of servicing larger accounts at lower net realization. These are scenario assumptions consistent with the filed cost lines and competitive evidence. [Zoetis FY2025 10-K, p. 58 and geographic segment earnings][k], [Zoetis September 2026 10-Q, Item 2 Cost of Sales and segment results][q], [Zoetis November 5 call, p. 15][call]

Period-10 growth is **3.00% / 2.50% / 2.00% / 2.25%**, equal to the respective `g`. The reconstructed terminal reinvestment below uses **new-capital `R`**, and it reconciles to the P10 capex, D&A, WC and other investment ratios. The required other investment of roughly **3.5%–3.7% of sales** is demanding. FY2022 acquisition spending of **312 on 8,080** sales shows capacity to spend at that scale in an individual year. The filings do not establish a recurring pipeline at that pace. The model funds the requirement rather than assuming growth without the cash cost. I reran all sensitivities with the P5 margin, capex, D&A and WC ratios held through P10 in the pre-fade test. [Zoetis FY2022 10-K, consolidated income and cash-flow statements][k22], [Zoetis FY2025 10-K, Note 3 cloud implementation and p. 62][k]

| ID | P11 NOPAT | `g / R` | P11 net investment | P11 borrowing | P11 owner cash | End-P10 terminal value | Terminal PV | Corrected P1–10 PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 4,561.21 | 19.35% | 882.82 | 713.21 | 3,790.92 | 59,793.76 | 24,483.03 | 18,860.55 |
| B | 3,453.54 | 20.00% | 690.71 | 558.01 | 2,778.10 | 40,615.50 | 16,630.34 | 15,741.19 |
| C | 2,551.91 | 21.41% | 546.45 | 441.46 | 1,879.08 | 25,600.60 | 10,482.37 | 11,877.63 |
| D | 3,075.54 | 19.57% | 601.74 | 486.13 | 2,407.87 | 33,961.50 | 13,905.80 | 13,312.63 |

**Terminal borrowing is the largest financing limitation.** The explicit periods peak at modeled net debt/EBITDA of **2.40× / 2.45× / 3.04× / 2.87×**, below the **3.50×** covenant proxy. Continuing to lend `L` times terminal reinvestment every year would grow P11 debt by **5.08% / 4.56% / 3.84% / 4.11%**, faster than `g`. With constant terminal operating ratios, that mechanical path tends toward gross debt/EBITDA of about **3.64× / 4.49× / 5.89× / 4.86×**. Those are diagnostics, with gross and net leverage on different bases. The disclosed revolver matures in 2031 and cannot establish lender capacity in perpetuity. The requested terminal formula passes its arithmetic check. The financing exposure remains in A–D, especially C, and is visible in the no-new-borrowing sensitivity. The evidence does not supply a replacement terminal debt share. [Zoetis September 2026 10-Q, Note 9 and Item 2 credit facility][q]

## Corrections applied

R1 now applies FY2027 bucket margins to the January–November sales of each bucket, then adds December’s gross profit separately. With all P1 costs and interest held to their stated drivers, the change flows through **21% tax** to owner cash, discounted once at **9.34%**. P2–P10 cash flows, the terminal bridge and the distress recovery are unaffected. All four corrected sensitivities are below. The original model remains reproducible alongside the applied correction in the [refute calculation script](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/04-refute-recompute.ps1).

| ID | P1 revenue | P1 EBIT, before → after | P1 owner cash, before → after |
|---|---:|---:|---:|
| A | 9,363.27 | 3,243.19 → 3,244.09 | 2,317.37 → 2,318.08 |
| B | 9,238.67 | 3,187.40 → 3,188.20 | 2,287.76 → 2,288.39 |
| C | 9,150.12 | 2,988.20 → 2,988.73 | 2,112.33 → 2,112.75 |
| D | 9,176.52 | 3,041.70 → 3,042.35 | 2,158.33 → 2,158.85 |

[q]: https://www.sec.gov/Archives/edgar/data/1555280/000155528026000050/zts-20260930.htm
[q25]: https://www.sec.gov/Archives/edgar/data/1555280/000155528025000274/zts-20250930.htm
[k]: https://www.sec.gov/Archives/edgar/data/1555280/000155528026000011/zts-20251231.htm
[k22]: https://www.sec.gov/Archives/edgar/data/1555280/000155528023000074/zts-20221231.htm
[guide]: https://www.sec.gov/Archives/edgar/data/1555280/000155528026000048/exhibit99q32026.htm
[recast]: https://s203.q4cdn.com/620628704/files/doc_financials/2025/sr/Zoetis-Supplemental-Financial-Information.pdf
[div]: https://www.sec.gov/Archives/edgar/data/1555280/000155528026000042/exhibit9914q2026dividendpr.htm
[tsy]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[erp]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
[roc]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html
[call]: https://s203.q4cdn.com/620628704/files/content_files/3Q2026-Zoetis-Earnings-Call-Transcript.pdf
[edgar]: https://www.sec.gov/edgar/browse/?CIK=1555280&owner=exclude
[news]: https://news.zoetis.com/press-releases/default.aspx
[equine]: https://news.zoetis.com/press-releases/press-release-details/2026/Zoetis-Receives-USDA-Conditional-License-for-the-First-and-Only-Lyme-Disease-Vaccine-Developed-for-Horses/default.aspx
[cyto]: https://investor.zoetis.com/news/news-details/2026/Zoetis-Receives-USDA-License-for-Cytopoint-Plus-The-First-and-Only-Long-Acting-Monoclonal-Antibody-Providing-75-Days-of-Allergic-Itch-Relief-in-Dogs-with-Allergic-Dermatitis/default.aspx
[elan]: https://www.sec.gov/Archives/edgar/data/1739104/000173910426000057/elan-20260930.htm
[cma]: https://www.gov.uk/guidance/large-veterinary-businesses-complying-with-the-cmas-order
[vmd]: https://www.gov.uk/government/news/regulator-completes-in-depth-assessment-of-osteoarthritis-pain-relief-injections-for-dogs
[ema]: https://www.ema.europa.eu/en/news/meeting-highlights-committee-veterinary-medicinal-products-cvmp-10-12-march-2026
[patents]: https://animaldrugsatfda.fda.gov/adafda/app/search/public/patentInformationPdf/Section3PatentInformation
[idexx]: https://ir.idexx.com/news-events/press-releases/detail/420/idexx-laboratories-announces-third-quarter-results

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Model used December’s revenue mix in January–November gross profit before adding December gross profit separately. [Model formula](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/03-model-dcf.ps1:252) | Confirmed and applied | **+$0.001379** |
| R2 | Assumption | The conditional equine vaccine license provides pipeline evidence within the existing outcomes without commercial data that would support a probability change. [Zoetis November 25 release][equine] | Rejected | — |
| R3 | Assumption | The evidence supports distinct clinical adoption, product substitution, buyer repricing, regulatory restriction and forced financing triggers at the existing judgmental odds. [Zoetis 10-Q, Item 2 and Notes 9 and 15][q], [Elanco 10-Q, Item 2][elan], [CMA medicines guidance][cma], [VMD assessment][vmd] | Rejected | — |
| R4 | Assumption | The existing vaccine and shared infrastructure barriers support a marginal premium in A, B and D, while buyer capture leaves C at `r`. [Zoetis 10-K, Item 1 and Note 4][k], [FDA Green Book][patents], [Damodaran ROIC benchmark][roc] | Rejected | — |
| R5 | Assumption | The published rate inputs, aligned trailing baseline, Q4 guidance bridge and ex-dividend adjustment support the existing inputs apart from R1. [Treasury][tsy], [Damodaran ERP][erp], [Zoetis guidance][guide], [Zoetis dividend][div] | Rejected | — |
| R6 | Assumption | The fade and terminal reinvestment reconcile to the specified growth and marginal returns, with the high residual investment requirement remaining an explicit assumption. [Independent rebuild](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/04-refute-recompute.ps1), [Zoetis FY2022 10-K cash flows][k22] | Rejected | — |
| R7 | Assumption | The current covenant supports the explicit-period borrowing check and supplies no evidence for replacing the prescribed terminal financing formula. [Zoetis 10-Q, Note 9 and Item 2][q] | Rejected | — |
| R8 | Assumption | The distressed recovery remains below funded debt claims alone under the stated recoveries. [Independent rebuild](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/04-refute-recompute.ps1), [Zoetis 10-Q, balance sheet and Note 9][q] | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Clinical Expansion | $109.35 | $109.36 |
| B — Portfolio Rotation | $82.35 | $82.35 |
| C — Channel Repricing | $57.71 | $57.71 |
| D — Safety Restriction | $69.67 | $69.67 |
| E — Financial Restructuring | $0.00 | $0.00 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $129.82 | $94.48 | $95.04 | $108.58 |
| B | $95.79 | $72.33 | $72.28 | $82.50 |
| C | $65.73 | $51.54 | $50.32 | $57.25 |
| D | $80.66 | $61.40 | $61.20 | $68.23 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Clinical Expansion | 0.30 | $109.36 |
| B | Portfolio Rotation | 0.50 | $82.35 |
| C | Channel Repricing | 0.15 | $57.71 |
| D | Safety Restriction | 0.04 | $69.67 |
| E | Financial Restructuring | 0.01 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$85.43** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | A | 0.30 → 0.30 | $109.35 → $109.36 |
| R1 | B | 0.50 → 0.50 | $82.35 → $82.35 |
| R1 | C | 0.15 → 0.15 | $57.71 → $57.71 |
| R1 | D | 0.04 → 0.04 | $69.67 → $69.67 |