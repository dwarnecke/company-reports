# Veeva Systems Inc. | Refute | 30 November 2026

**Corrected probability-weighted fair value is $165.54 per Class A share**, down from $165.57. The independent rebuild reproduced all six published values. Veeva’s August prepared remarks support two changes. The full-year subscription and services guidance raises value by **$0.479872** per share on a weighted basis, while the operating cash-flow guidance reduces it by **$0.506150**. The six outcomes and their probabilities stand.

## Findings and independent checks

**Baseline, timing and arithmetic.** I rebuilt the trailing period from FY2026 plus H1 FY2027 less H1 FY2026. In USD millions, the result is revenue **3,458.098**, EBIT **1,034.859**, net income **1,014.772**, D&A **40.482**, cash capex proxy **26.691**, operating working-capital investment **−51.620**, SBC **494.589**, acquisition cash outflow **81.833** and net deferred commission investment **1.936**. The four product revenue lines reconcile to **1,329.889** Commercial subscriptions, **1,557.293** Development and Quality subscriptions, **212.352** Commercial services and **358.564** Development and Quality services. The FY2026 settlement charge drops out of the trailing bridge. [Veeva, FY2026 Form 10-K, pp. 57, 59 and Note 15][k] · [Veeva, Q2 FY2027 Form 10-Q, pp. 5, 7, Note 14 and Item 2 reconciliation][q]

Treasury’s November 30 nominal 10-year par yield is **4.93%**, and Damodaran’s November 1 trailing-12-month adjusted-payout premium is **4.41%**. The exact sum is **`r = 0.0934`**. Probabilities sum to **1.00**. I reproduced the December 2026–November 2027 first period, the ten year-end discount factors, the four sensitivities and the terminal and equity reconciliations using decimal arithmetic. The independent rebuild matched **600 annual model figures at six decimal places**. All 50 original and 50 corrected operating balance sheets balance. All going concerns generate positive owner cash flow in every forecast year. The [independent PowerShell rebuild](<C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261130T211347Z-41d6/workings/04-refute-dcf.ps1>) prints the annual workings, original and corrected runs, and incremental effects. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column][treasury] · [Aswath Damodaran, November 1, 2026 implied U.S. ERP, Equity Risk Premiums section][erp]

**Outcome boundaries and probabilities.** Salesforce’s AstraZeneca selection and Veeva’s September 1, 2030 legacy sales cutoff support C, where Commercial fragments while Development and Quality hold. IQVIA’s enterprise clinical selection and Medidata’s competing deployment with Worldwide Clinical Trials show why clinical competition can develop on a different timetable. The stronger event in D is repeated replacement of validated installations. Falcon’s ability to work with rival safety systems supports B’s separate labor-spending mechanism. Aspen’s early-customer status supports retaining E as a low-probability path into a new market. On the corrected numbers, E is worth **$5.27 less than A** because of its incremental engineering and distribution costs. That resolves the Model’s apparent tension with Weigh. E describes successful diversification, and its resulting value follows from the cost of achieving it. B remains modestly above A. F still requires a company-specific loss of liquidity and leaves zero modeled common recovery. The outcome hierarchy in Weigh handles overlap, and the evidence supplies no basis to add, merge or reweight the cases. [Veeva, FY2026 Form 10-K, Item 1A, Salesforce wind-down][k] · [Salesforce, AstraZeneca selection, opening and scope][az] · [IQVIA, October 2026 clinical operations selection, opening paragraphs][iq] · [Medidata and Worldwide Clinical Trials, April 2026 partnership, scope][med] · [Veeva, Falcon Safety announcement, interoperability][falcon] · [Veeva, Q2 FY2027 Prepared Remarks, Aspen CRM][remarks] · [Veeva, Q2 FY2027 Form 10-Q, balance sheet and Note 12][q]

**Moats and terminal return.** FDA guidance calls for risk-based, documented validation of electronic systems. Replacing a mature installation can require revalidation, transfer of audit history and reintegration into customer processes. The requirement applies to competing vendors as well. It reinforces an installed-workflow switching barrier, with the strongest support in Development and Quality. The legacy Salesforce contract has a finite expiry, and the reciprocal IQVIA arrangement permits mixed-vendor deployments. Those facts support the conditional treatment of Commercial captivity and data access. CRO familiarity and templates support adoption where they are in use, with competing CRO deployments limiting their reach. I found no basis for an independent terminal return premium on Falcon, Aspen or standalone datasets. [FDA, Electronic Systems, Electronic Records, and Electronic Signatures in Clinical Investigations, Q7–Q8][fda] · [Veeva, FY2026 Form 10-K, Items 1 and 1A][k] · [IQVIA and Veeva, August 2025 partnership, reciprocal access and clinical terms][iqdata] · [Medidata and Worldwide Clinical Trials, competing CRO deployment][med]

The corrected P10 Development and Quality sales shares are **62.7% in A, 56.8% in B, 72.0% in C and 57.6% in E**. As a scale check, allocating new capital in proportion to sales and assigning the rest of the business a **9.34%** return would require the protected group to earn **23.16%, 24.59%, 21.37% and 24.38%**, respectively, to produce the modeled consolidated **18.00%**. Sales weights are a proxy because Veeva does not disclose product-level capital. Those required returns are below Damodaran’s **50.17%** historical U.S. system and application software benchmark. Veeva’s independently recalculated FY2026 normalized book ROIC is **89.24%**, with a small denominator influenced by advance billing and expensed development. Neither historical measure directly observes returns on future investments. The scale check supports retaining 18.00% as a judgment in A, B, C and E. D loses the protected workflows and earns **9.34%** on terminal new capital. Its margin still follows its own cost and pricing assumptions. [Aswath Damodaran, Margins and ROC, January 2026 U.S. System & Application Software row][roc] · [Veeva, FY2026 Form 10-K, pp. 56–57, Note 7 and Item 7 reconciliation][k]

**Margins, incremental earnings and reinvestment.** Corrected P1 EBIT margins range from **29.04% to 30.77%**, against **29.64%** in the July quarter and **29.72%** from FY2027 non-GAAP EBIT guidance after the Model’s SBC and purchased amortization bridge. The largest positive annual incremental EBIT margin is **66.4%** in A at P5, when subscription mix strengthens and R&D, sales and overhead fall as percentages of sales. It declines to **28.1%** by P10. B’s P10 incremental margin is **35.3%** with higher delivery costs. C’s **45.4%** late incremental margin reflects mix and retention-cost recovery. E’s **40.2%** follows upfront distribution spending. In D, EBIT already falls between P2 and P3 despite higher sales, then revenue and EBIT both decline around the displacement. Ratios during those declining-sales years measure the profit lost as sales contract. The P5 freeze makes A more valuable and C, D and E less valuable, consistent with A giving up peak margin and the latter cases recovering after P5. B’s higher post-P5 margin also outweighs the effects of freezing its investment ratios. [Veeva, Q2 FY2027 Form 10-Q, Item 2, cost and compensation discussion][q] · [Veeva, August 2026 Prepared Remarks, Financial Update and Guidance][remarks]

Corrected P10 sales growth is **3.99%, 4.21%, 3.94%, 2.25% and 4.76%** in A–E. Each is within two percentage points of its perpetual rate. P10 net investment rises to **3.94%–5.24% of sales**, chiefly through other investment. That is a substantial assumption relative to Veeva’s recent cash spending, favorable working capital and low physical capex. Guidewire’s disclosed capitalized software shows a comparable investment mechanism but does not establish Veeva’s required amount. The model’s explicit late-stage cash investment funds the transition to terminal growth, and P11 independently uses `(g / R) × NOPAT` in each case. No source establishes a different amount or demonstrates that the same spending was already included in EBIT. The fade sensitivity holds the specified ratios at P5 and preserves the explicit other-investment path. [Veeva, FY2026 Form 10-K, p. 59 and Note 1, Internal-Use Software][k] · [Veeva, Q2 FY2027 Form 10-Q, p. 7 and Note 2][q] · [Guidewire, FY2026 Form 10-K, consolidated cash flows and Note 1, software development costs][gw]

**Funding, taxes, and the evidence cutoff.** Funded debt is zero, and office rent is already an expense with the leases treated as operating. Zero incremental borrowing therefore reproduces the base values. SBC remains expensed, operating equity reconciles, and the portfolio is added once with its income outside operating earnings. The **164.621850 million** shares are a proxy using reported August basic shares and July-quarter incremental dilution. Exact November dilution and actual post-July buybacks were unavailable. The full **$102 million** foreign-cash holdback is a conservative bound, since Veeva identifies only selected jurisdictions as indefinitely reinvested. The disclosure cannot support a more precise reserve, and the entire holdback is worth **$0.62 per going-concern share**. California’s **$5 million** credit limit applies to taxable years beginning before January 1, 2027. P1 includes both the end of FY2027 and part of FY2028, so the limit cannot be applied to the entire modeled P1 credit. The timing and utilization of the modeled **$40 million** remain uncertain. Removing all of those credits would reduce each going concern by **$0.20 per share**. These limits affect A–E and give no basis to change their probabilities. The EDGAR and issuer checks found July remained the latest reported period as of November 30. The October-quarter results were scheduled for December 3. All linked sources were retrieved on **30 November 2026**. [Veeva, Q2 FY2027 Form 10-Q, cover, Notes 7 and 9–11 and Item 2, Liquidity][q] · [Veeva, FY2026 Form 10-K, Note 7, state carryforwards and valuation allowance][k] · [California Franchise Tax Board, Form FTB 3523 instructions, Credit Limitation][ftb] · [SEC, Veeva EDGAR filing index][edgar] · [Veeva, Q3 results scheduling announcement, opening paragraph][date]

## Applied corrections

**R1 — Use Veeva’s FY2027 product guidance in the P1 bridge.** The August prepared remarks give about **$1,405 million** of Commercial subscriptions and **$1,675 million** of Development and Quality subscriptions, and **$602–607 million** of services. The Model implied **$610.561 million** of services, above the range. This was an input assumption based on incomplete guidance, and the arithmetic using that input was correct. At the unchanged **$3,684.500 million** total revenue midpoint, the corrected service estimate is **$604.500 million**. With Q3 revenue at **$935 million** and Q3 subscriptions at **$782 million**, Q4 is still **$938.589 million** in total, now split into **$801.061 million** of subscriptions and **$137.528 million** of services. I carried the guided full-year subscription split through the December–January stub and into the FY2028 product growth bases. I kept the existing service mix allocation because the company did not guide services by product group. [Veeva, August 26, 2026 Prepared Remarks, Guidance for Fiscal Year and Third Quarter 2027, pp. 5–6][remarks] · [Veeva, November Investor Day Form 8-K, Exhibit 99.1][nov]

**R2 — Anchor the valuation-date cash bridge to the operating cash-flow outlook.** Veeva guided to about **$1,600 million** of FY2027 non-GAAP operating cash flow. Filed H1 non-GAAP operating cash flow was **$1,366.649 million**, leaving **$233.351 million** in H2. The prior-year Q3 and Q4 non-GAAP operating cash flows were **$185.095 million** and **$104.876 million**, with Q4 derived as **$1,389.952 million** full year less **$1,285.076 million** through Q3. Applying the Model’s corresponding revenue-scale factors gives seasonal weights of **$213.334 million and $117.753 million**. Q3 plus one-third of Q4 therefore accounts for **76.2896%** of H2, or **$178.023 million** through November. This replaces **$262.188 million**. Unknown H2 equity-tax windfalls and deficiencies receive zero adjustment. Capex and equity financing still use the prior proxies. Corrected excess assets are **$6,799.705 million**, down **$84.165 million**. This changes the opening equity valuation and leaves December-onward operating cash flows free of any duplication with the bridge. [Veeva, August 26, 2026 Prepared Remarks, cash-flow guidance, p. 6][remarks] · [Veeva, Q2 FY2027 Form 10-Q, Item 2, GAAP reconciliation][q] · [Veeva, FY2026 Q3 Form 10-Q, Item 2, GAAP reconciliation][q3old] · [Veeva, FY2026 Form 10-K, Item 7, GAAP reconciliation][k]

**R3 — Update the management record.** Dan Rizzo became EVP, Sales, Consulting, and Services effective October 2, 2026, succeeding Thomas D. Schwenger, who resigned to lead a Veeva partner. The change belongs in the assessment of commercial execution. The filing provides no basis for a quantifiable change to retention, spending or odds. [Veeva, August 20, 2026 Form 8-K, Item 5.02][exec]

For a cross-check, corrected A P1 owner cash flow is **$997.311 million** from **$975.194 million** of normalized net income, plus **$49.420 million** D&A, less **$35.006 million** capex, less **−$36.531 million** of working-capital investment and less **$28.828 million** of other investment. Its P1 present value is **$912.119 million**. The corresponding corrected terminal reconciliations are below. Amounts are USD millions.

| ID | PV P1–10 | P11 NOPAT | P11 required investment | P11 owner cash flow | Terminal value | PV terminal |
|---|---:|---:|---:|---:|---:|---:|
| A | 10,145.829 | 2,411.885 | 435.479 | 1,976.406 | 32,453.303 | 13,288.263 |
| B | 9,734.943 | 2,546.163 | 459.724 | 2,086.439 | 34,260.088 | 14,028.065 |
| C | 7,824.276 | 1,939.300 | 323.217 | 1,616.083 | 25,490.276 | 10,437.196 |
| D | 4,485.971 | 792.062 | 169.606 | 622.455 | 8,480.316 | 3,472.333 |
| E | 9,134.238 | 2,438.038 | 440.201 | 1,997.837 | 32,805.197 | 13,432.349 |

[k]: https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm
[q]: https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm
[q3old]: https://www.sec.gov/Archives/edgar/data/1393052/000139305225000078/veev-20251031.htm
[remarks]: https://s206.q4cdn.com/200001835/files/doc_financials/2027/q2/Veeva-Q2-27-Earnings-Prepared-Remarks.pdf
[nov]: https://www.sec.gov/Archives/edgar/data/1393052/000139305226000039/a2026veevainvestordayexv.htm
[exec]: https://www.sec.gov/Archives/edgar/data/1393052/000121390026092096/ea0302765-8k_veeva.htm
[treasury]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[erp]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[roc]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html
[az]: https://investor.salesforce.com/news/news-details/2025/Salesforces-Agentforce-Life-Sciences-Selected-by-AstraZeneca-as-Its-Unified-Global-Platform-to-Help-Transform-Customer-Engagement/default.aspx
[iq]: https://www.iqvia.com/newsroom/2026/10/iqvia-selects-veeva-clinical-operations-applications
[med]: https://www.medidata.com/en/about-us/news-and-press/worldwide-clinical-trials-and-medidata-announce-strategic-partnership-to-embed-medidata-ai-across-the-full-trial-lifecycle-bolstering-study-execution-and-delivery-excellence/
[falcon]: https://ir.veeva.com/news/news-details/2026/Veeva-Falcon-Safety-to-Work-with-All-E2B-Compliant-Safety-Systems-Across-Any-Intake-Channels/default.aspx
[fda]: https://www.fda.gov/media/166215/download
[iqdata]: https://ir.veeva.com/news/news-details/2025/IQVIA-and-Veeva-Announce-Long-term-Clinical-and-Commercial-Partnerships-and-Resolution-of-All-Disputes/default.aspx
[gw]: https://www.sec.gov/Archives/edgar/data/1528396/000152839626000046/gwre-20260731.htm
[ftb]: https://www.ftb.ca.gov/forms/2025/2025-3523-instructions.html
[edgar]: https://www.sec.gov/edgar/browse/?CIK=CIK0001393052
[date]: https://ir.veeva.com/news/news-details/2026/Veeva-to-Release-Fiscal-2027-Third-Quarter-Results-on-December-3-2026/default.aspx

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The FY2027 revenue mix used in the stub misses Veeva’s published subscription split and services range. [Veeva, August Prepared Remarks, pp. 5–6][remarks] | Confirmed, applied | **+$0.479872** |
| R2 | Assumption | The historical cash bridge overstates the implied H2 build relative to Veeva’s operating cash-flow guidance. [Veeva, August Prepared Remarks, p. 6][remarks] · [Veeva, Q2 10-Q, Item 2][q] | Confirmed, applied | **−$0.506150** |
| R3 | Assumption | The management record omits Dan Rizzo’s October 2 appointment to lead Sales, Consulting, and Services. [Veeva, August Form 8-K, Item 5.02][exec] | Confirmed, applied | +$0.000000 |
| R4 | Calculation error | The baseline, discount inputs, ten annual schedules, terminal formulas and all four sensitivities reproduce from the original assumptions. [Veeva, FY2026 10-K][k] · [Veeva, Q2 10-Q][q] · [Treasury, November daily rates][treasury] · [Damodaran, monthly ERP][erp] | Rejected | — |
| R5 | Assumption | The proposed mergers or reweighting lack evidence because the customer, competitive and product disclosures support distinct outcome causes. [IQVIA, clinical operations selection][iq] · [Salesforce, AstraZeneca selection][az] · [Veeva, Falcon Safety announcement][falcon] · [Veeva, Prepared Remarks, Aspen CRM][remarks] | Rejected | — |
| R6 | Assumption | The proposed removal of the terminal return premium lacks support because the validated core remains large in each case that carries it. [FDA, electronic systems guidance, Q7–Q8][fda] · [Damodaran, U.S. software return on capital][roc] | Rejected | — |
| R7 | Assumption | The cost lines, reinvestment and P5 ratio freeze support the modeled margin paths, with no source establishing a duplicate cash charge or a different late-stage investment requirement. [Veeva, Q2 10-Q, cost and cash-flow disclosures][q] · [Guidewire, FY2026 10-K, software investment][gw] | Rejected | — |
| R8 | Assumption | The California cap, foreign cash disclosure and public share data bound the estimates without establishing a replacement amount or denominator. [California FTB, Credit Limitation][ftb] · [Veeva, Q2 10-Q, cover, Note 11 and Liquidity][q] | Rejected | — |
| R9 | Assumption | The available filings and releases supply no post-valuation-date update that changes an outcome. [SEC, Veeva filing index][edgar] · [Veeva, Q3 results release schedule][date] | Rejected | — |

## Workings

Recomputed values in this table use the original stated inputs. The applied corrections appear in the outcome table and change log.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Suite Expansion | $183.63 | $183.63 |
| B — Labor Automation | $185.64 | $185.64 |
| C — Commercial Fragmentation | $152.32 | $152.32 |
| D — Workflow Displacement | $89.86 | $89.86 |
| E — Horizontal CRM | $178.36 | $178.36 |
| F — Liquidity Failure | $0.00 | $0.00 |
| **Probability-weighted** | **$165.57** | **$165.57** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $211.92 | $163.33 | $183.66 | $188.48 |
| B | $215.29 | $164.39 | $185.65 | $182.69 |
| C | $173.73 | $136.61 | $152.23 | $142.81 |
| D | $95.57 | $84.90 | $89.65 | $86.66 |
| E | $206.68 | $158.11 | $178.39 | $173.11 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Suite Expansion | 0.45 | $183.66 |
| B | Labor Automation | 0.15 | $185.65 |
| C | Commercial Fragmentation | 0.25 | $152.23 |
| D | Workflow Displacement | 0.09 | $89.65 |
| E | Horizontal CRM | 0.05 | $178.39 |
| F | Liquidity Failure | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$165.54** |

## Change log

Effects were applied in order using unrounded values. Displayed per-share values are rounded to cents.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.45 → 0.45 | $183.63 → $184.17 |
| R1 | B | 0.15 → 0.15 | $185.64 → $186.17 |
| R1 | C | 0.25 → 0.25 | $152.32 → $152.75 |
| R1 | D | 0.09 → 0.09 | $89.86 → $90.16 |
| R1 | E | 0.05 → 0.05 | $178.36 → $178.90 |
| R2 | A | 0.45 → 0.45 | $184.17 → $183.66 |
| R2 | B | 0.15 → 0.15 | $186.17 → $185.65 |
| R2 | C | 0.25 → 0.25 | $152.75 → $152.23 |
| R2 | D | 0.09 → 0.09 | $90.16 → $89.65 |
| R2 | E | 0.05 → 0.05 | $178.90 → $178.39 |