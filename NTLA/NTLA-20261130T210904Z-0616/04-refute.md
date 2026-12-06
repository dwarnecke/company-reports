# Intellia Therapeutics · Refute

The corrected probability-weighted fair value is **$15.74 per Nasdaq common share as of November 30, 2026**, down from the model’s $19.70. The largest adjustments allow the existing untreated patient pool to run off after year 10 and charge interest on debt raised after year 10. The 12 outcomes and their probabilities carry through from weigh. The combined weight on the two HAE-plus-cardiac outcomes remains 25%, and they contribute $11.06 per share to the corrected weighted value.

All public sources were retrieved November 30, 2026. Figures are in USD millions except per-share amounts, patient counts and rates. Filed amounts and contract terms are sourced. Recomputed amounts are derived. Forecast choices and probability assessments are judgments.

## Evidence and independent checks

**Filed baseline and discount rate.** I rebuilt the trailing twelve months through September 30, 2026 as FY 2025 plus the first nine months of 2026 less the first nine months of 2025. The derived results are revenue $52.887m, R&D $335.330m, G&A $151.884m, operating loss $434.327m, net loss $426.136m, D&A $8.587m, gross capex $2.902m, SBC $62.689m and operating cash outflow $355.174m. Working-capital investment is $33.871m, the negative of the five reported cash changes for receivables, prepaids and other assets, payables, accruals and deferred revenue. Those changes are +$3.551m, −$19.878m, −$2.208m, +$5.934m and −$21.270m. Historical ROIC also reproduces at −1,039.30% for FY 2024 and −599.35% for FY 2025 using operating losses and average modeled invested capital. Expensed R&D and the small operating-capital denominator limit the use of those returns as commercial benchmarks. Treasury’s November 30 nominal 10-year par yield of 4.93% plus Damodaran’s November 1 trailing-12-month adjusted-payout implied U.S. premium of 4.41% gives \(r=0.0934\) exactly. Probabilities sum to 1.00. [Intellia FY 2024 Form 10-K, consolidated balance sheets and Note 10](https://www.sec.gov/Archives/edgar/data/1652130/000095017025029007/ntla-20241231.htm), [Intellia FY 2025 Form 10-K, F-3 to F-6](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [Intellia Q3 2026 Form 10-Q, consolidated operations and cash flow statements](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [U.S. Treasury, Daily Treasury Par Yield Curve, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, NYU Stern, Implied ERP, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

**Cash flow and cross-checks.** The independent build starts from the model’s stated patient, price, cost, financing and tax inputs. It computes closing operating assets and debt, taxes and net income, then subtracts capex less D&A, working-capital investment and other reinvestment and adds net borrowing. SBC stays in earnings. I first checked that $121 discounted twice at 10% gives $100 using decimal multiplication. The rebuild reproduces every original unfloored value to within $0.000051 per share and every published P7 ratio-hold sensitivity to the same tolerance. Closing operating assets equal closing operating equity plus debt in all ten explicit periods, including the corrected sensitivities. P1 ends November 30, 2027 and P10 ends November 30, 2036. The script also checks the recurring terminal investment identity and the convergence of the discounted terminal cash flows. [Original model script](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/03-model-dcf.ps1), [Independent refute script](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/04-refute-dcf.ps1)

**Clinical branches and probabilities.** The HAE pivotal trial supports a usable product, with long-run safety, coverage and paid adoption still uncertain. Intellia reports a March 10, 2027 FDA target action date. The completed ATTR neuropathy enrollment and its 18-month endpoint are distinct from the event-driven cardiac study, whose sponsor registry estimates primary completion in April 2028. Ionis’s Wainua program provides direct evidence that a neuropathy franchise can continue after a failed cardiac efficacy study. Shared nex-z safety and regulatory exposure makes cardiac and neuropathy success dependent, so the existing outcomes work as conditional paths. Delayed uptake, a narrower label and costlier IP access remain variations within the affected paths. An inability to bridge funding has its own creditor outcome. The sponsor and SEC indexes showed no release or filing after the valuation date through the November 30 review cutoff. The evidence supports keeping the outcome set and its judgmental probabilities. [Cohn et al., *New England Journal of Medicine*, HAELO Methods and Results](https://pubmed.ncbi.nlm.nih.gov/42294842/), [Intellia September 8 Form 8-K, Exhibit 99.1, BLA acceptance](https://www.sec.gov/Archives/edgar/data/1652130/000119312526385194/ntla-ex99_1.htm), [Intellia November 4 release, MAGNITUDE-2 enrollment and endpoint](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-completes-enrollment-phase-3-magnitude-2), [Intellia sponsor record, MAGNITUDE, Study Overview and Outcome Measures](https://clinicaltrials.gov/study/NCT06128629), [Ionis July 9 Form 8-K, Exhibit 99.1, CARDIO-TTRansform results](https://www.sec.gov/Archives/edgar/data/874015/000114036126028092/ef20077664_ex99-1.htm), [Intellia press release index](https://ir.intelliatx.com/press-releases), [SEC EDGAR, Intellia filings](https://www.sec.gov/edgar/browse/?CIK=1652130&owner=exclude)

**Moats and operating margins.** Intellia’s licensed IP can protect use within covered claims. The Broad priority decision, subsequent appeal risk in Intellia’s filing and the Delaware court’s ruling at the motion stage leave scope and enforceability uncertain. The Editas–Vertex agreement supplies a precedent for licensed access. The evidence does not establish an exclusion barrier whose economic benefit persists after 2036 against both competing editing approaches and existing treatments. I retained the protected and exposed cases and kept \(R=r=9.34\%\) in every going concern. Their forecast margin differences still reflect the modeled royalties, price realization and launch economics. For example, in A at P10 the derived EBIT gained per incremental sales dollar before a capacity step is about $0.60 for HAE and $0.45 for cardiac ATTR, after variable manufacturing, commercial, R&D, SBC and D&A costs and, for ATTR, the partner share. This supports the scale mechanism behind A’s 39.8% P10 operating margin. The amounts remain conditional on manufacturing yields, net price and uptake. The mature 14% product working-capital assumption implies roughly 60 receivable days and inventories of 6% of sales, partly offset by operating accruals. Intellia has no commercial collections or unit cost history to validate those ratios. Alnylam’s cost and receivables disclosures provide a reasonableness check on the inputs. [Intellia FY 2025 Form 10-K, Item 1, Intellectual Property, Manufacturing and Competition](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [Intellia Q3 2026 Form 10-Q, Part II Item 1A, patent and commercialization risks](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Broad Institute, March 26 PTAB update](https://www.broadinstitute.org/crispr/journalists-statement-and-background-crispr-patent-process), [U.S. District Court for Delaware, BlueAllele opinion, analysis and conclusion](https://www.ded.uscourts.gov/sites/ded/files/opinions/24-791.pdf), [Editas Q3 2026 Form 10-Q, Vertex License Agreement](https://www.sec.gov/Archives/edgar/data/1650664/000165066426000103/edit-20260930.htm), [Alnylam Q3 2026 Form 10-Q, balance sheets and MD&A Cost of Goods Sold](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000076/alny-20260930.htm)

**P1, excess assets and funding.** December uses one month of the latest quarterly run rate. Filed quarterly R&D of $83.346m and G&A of $46.142m annualize to $517.952m. A’s P1 operating expense of about $568m reflects the assumed manufacturing and commercial build. Its $108m product revenue assumes 120 paid HAE doses at $0.9m each. The target action date and the sponsor’s launch sequence support the timing as a middle-case judgment. Paid volume, realized pricing and operating expense were outside the scope of management’s liquidity guidance. Corrected P1 owner cash flow is −$390.66m in A/B, −$390.10m in C/D, −$377.92m in E/F, −$466.30m in G/H, −$453.56m in I/J and −$345.77m in K. [Intellia Q3 2026 Form 10-Q, quarterly statement of operations and Note 11](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia Q3 results, Financial Results and Liquidity](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-announces-third-quarter-2026-financial), [Intellia November 12 presentation, slides 69–71](https://www.sec.gov/Archives/edgar/data/1652130/000119312526458422/ntla-ex99_1.htm)

The cash stub starts from $614.807m of filed September cash and marketable securities and subtracts two-thirds of Q3 operating cash use of $85.430m and gross capex of $0.888m. Estimated November liquidity is $557.262m. Excess assets are $507.001m after setting aside $60m of judgmental operating cash, adding the $7.982m public holding and adding $1.758m for half the filed private holding. Lease-related restricted cash stays in operating capital. September debt of $75m divided by $118.816m of operating invested capital gives \(L=0.6312281174\). The estimate of 146.913840m diluted shares is held constant. The November shelf’s ATM disclosure is current through November 18. The actual November 30 cash and diluted count remain estimates. [Intellia Q2 2026 Form 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm), [Intellia Q3 2026 Form 10-Q, cover, balance sheet, cash flows and Notes 8–12](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia November 20 Form S-3ASR, ATM prospectus cover and capital stock](https://www.sec.gov/Archives/edgar/data/1652130/000119312526470525/d150437ds3asr.htm)

The $75m P1 approval draw in A–F is conditional on traditional approval and other agreement terms, some of which are redacted. G and H reach peak cumulative economic owner-cash shortfalls of $1,451m and $1,527m, respectively, inclusive of modeled borrowing and SBC. K reaches $610m. These are economic funding requirements under the fixed-share convention. The evidence supports retaining financing as a condition of those outcomes. It provides limited visibility into who would supply that capital or on what terms. L’s unchanged recovery working gives $51.0m of proceeds against $151.5625m of senior claims and expenses. The P2 discounted deficit is $0.57 per share before the zero equity floor. [Intellia Q3 2026 Form 10-Q, Note 10 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia–OrbiMed Credit Agreement, §§1.1, 5.16 and 8.4 and Article IX](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-ex10_1.htm), [Independent recovery and funding workings](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/04-refute-dcf.ps1)

## Corrections applied

**R1 · Interest on terminal debt.** The original model grows its P11 owner cash flow at \(g\). Its formula therefore grows the interest on the P10 debt balance at \(g\) while also raising new debt every terminal year. In A, the original operating case borrows $178.49m in P11 on top of $150m of opening principal. At the modeled 9.5% coupon, P12 interest is about $31.21m. The original cash-flow perpetuity implies $14.54m. I carried principal forward and charged interest on each year’s opening debt, preserving the modeled coupon and borrowing policy. For A, before the subsequent tax and run-off corrections, the independent algebraic adjustment at P10 is \(-c(1-t)(B_{11}-gD_{10})/[r(r-g)]\), where \(c\) is the coupon, \(t\) is the tax rate, \(B_{11}\) is new P11 borrowing and \(D_{10}\) is closing P10 debt. It agrees with the annual recurrence. [Model terminal formula](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/03-model-dcf.ps1), [Refute debt roll and closed-form check](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/04-refute-dcf.ps1)

**R2 · Finite treatment backlog.** Under the model’s own inputs, 473 of A’s 815 P10 HAE doses come from the starting untreated cohort. The corresponding existing-cohort counts are 1,450 of 5,450 for cardiac ATTR with HAE and 365 of 850 for neuropathy with HAE before indication overlap. The sponsor describes both treatments as one-time therapies. The original terminal calculation grows the revenue from those existing cohorts indefinitely. I retained explicit-period doses, started recurring terminal revenue with P10 newly eligible patient sales plus collaboration, and carried the existing-cohort revenue at 85% of the preceding year’s level. The 85% is a judgment informed by the late forecast taper. Actual remaining treatable pools and replacement from future products are uncertain. In ATTR-only cases I applied the P10 cohort proportions from the corresponding HAE-plus-ATTR path to the standalone dose schedule, which lacks a cohort split. The finite run-off earns the modeled P10 operating margin, releases working capital at the modeled ratio and uses existing fixed capacity. This assumes operating costs can resize as that cohort falls away. P11 total revenue in A falls from $4,337.55m to about $4,186.23m during the transition. Recurring revenue grows at its original 2% rate. [Intellia November 12 HAE presentation, treatment profile and commercial population](https://www.sec.gov/Archives/edgar/data/1652130/000119312526458422/ntla-ex99_1.htm), [Intellia Q3 2026 Form 10-Q, lonvo-z and nex-z program descriptions](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Original cohort schedules and revised runoff calculation](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/04-refute-dcf.ps1)

**R3 · ATTR commercial loss sharing.** The model expressly assumes Regeneron shares only positive commercial contribution since development reimbursement already appears in collaboration revenue. Regeneron’s filing says it participates in 25% of profits or losses upon commercialization. I applied 25% to signed estimated contribution from the first modeled commercial year and kept prelaunch reimbursement. The original eligible-cost allocation proxy and reimbursement offset stay in use. The direction of the correction follows the disclosed terms. The actual definition and settlement timing of eligible costs remain undisclosed. [Regeneron Q3 2026 Form 10-Q, MD&A, Collaboration, License and Other Agreements, Intellia](https://www.sec.gov/Archives/edgar/data/872589/000087258926000034/regn-20260930.htm)

**R4 · Federal interest deduction.** The model assumes full coupon deductibility. Section 163(j) generally limits the deduction to 30% of adjusted taxable income, plus business interest income and applicable floor-plan interest, for businesses outside the small-business exception. I modeled the recurring coupon using EBITDA as an ATI proxy, a $32m 2026 gross receipts threshold indexed at a judgmental 2%, and a carryforward of disallowed interest through the explicit forecast. Opening receipts use $57.877m for 2024, $67.671m for 2025 and a 2026 proxy of $37.033m built from nine-month revenue plus a quarter at the Q3 rate. The product cases use the cap in the terminal calculation. K stays within the small-business threshold on the modeled path. Actual tax ATI, receipts by tax entity and credit and loss usage remain uncertain. Financing fee timing, regional taxes and the model’s normalized terminal treatment of temporary tax balances carry through. [IRS, Business Interest Expense Limitation FAQs, gross receipts exception, ATI and carryforward](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense), [IRS Form 8990 instructions, line 11](https://www.irs.gov/instructions/i8990), [Intellia FY 2025 Form 10-K, operations and Note 7](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm)

**R5 · Brookline lease settlement.** Note 9 discloses a $3.9m termination fee payable in two equal installments in July 2026 and January 2027. The January $1.95m installment was omitted from the P1 lease cash roll. I included it as settlement of an operating liability, increasing P1 other net investment by $1.95m. The original $4.7m annual prepayment release continues, and the settlement creates no additional P1 expense. L uses its own estimated recovery cash balance at the resolution date. [Intellia Q3 2026 Form 10-Q, Note 9, Brookline lease termination](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)

The corrected recurring terminal investment is \((g/R)\times\mathrm{NOPAT}\) in every going concern, with \(R=9.34\%\). The derived share of recurring NOPAT reinvested is 21.41% at \(g=2\%\) in A–D and G/H, 16.06% at \(g=1.5\%\) in E/F and I/J, and 10.71% at \(g=1\%\) in K. The formula applies to recurring growth. The finite cohort has a separate working-capital release. Terminal value is the P10 value of those cash flows after interest and tax. The sensitivity without new borrowing removes the approval draw and terminal debt additions while refinancing existing principal. The pre-fade sensitivity holds P7 operating margin, capex, D&A and closing working-capital ratios through P10 and uses those ratios in the terminal calculations. [Independent refute script, forecast, terminal and sensitivity formulas](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/04-refute-dcf.ps1)

| ID | P10 recurring / finite-cohort revenue | P11 recurring NOPAT | P11 recurring net investment | P11 new debt | PV of P1–P10 owner cash flow | Terminal value at P10 |
|---|---:|---:|---:|---:|---:|---:|
| A | 2,937.12 / 1,400.43 | 894.17 | 191.47 | 120.86 | 2,572.99 | 11,426.22 |
| B | 2,585.40 / 1,232.38 | 647.86 | 138.73 | 87.57 | 1,764.14 | 8,265.66 |
| C | 591.77 / 581.90 | 141.75 | 30.35 | 19.16 | 774.90 | 1,991.69 |
| D | 521.49 / 512.07 | 86.81 | 18.59 | 11.73 | 375.79 | 1,188.23 |
| E | 266.07 / 337.58 | 47.63 | 7.65 | 4.83 | 211.64 | 646.87 |
| F | 234.75 / 297.07 | 19.56 | 3.14 | 1.98 | −107.06 | 206.07 |
| G | 2,466.31 / 982.14 | 705.33 | 151.03 | 95.34 | 629.00 | 8,845.90 |
| H | 2,170.96 / 864.28 | 507.52 | 108.68 | 68.60 | 138.71 | 6,362.50 |
| I | 312.54 / 231.39 | 38.87 | 6.24 | 3.94 | −928.00 | 489.83 |
| J | 275.64 / 203.62 | 14.52 | 2.33 | 1.47 | −1,065.49 | 157.07 |
| K | 39.39 / 0.00 | 9.72 | 1.04 | 0.66 | −508.31 | 38.70 |

## Findings

Effects are sequential, in USD per share, applied in row order using unrounded values.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The terminal perpetuity omits interest on the principal accumulated from future borrowing, as reproduced in the [model and recalculation scripts](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/04-refute-dcf.ps1). | Confirmed and applied | −$1.364521 |
| R2 | Assumption | The model perpetuates revenue from the remaining untreated cohort of one-time therapies, whose replacement beyond the explicit period lacks evidence in [Intellia Q3 Form 10-Q, clinical program disclosures](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm). | Partly confirmed and applied | −$2.665317 |
| R3 | Assumption | The assumption of profit-only commercial participation conflicts with the disclosed 25% share of profits or losses in [Regeneron Q3 Form 10-Q, Intellia collaboration](https://www.sec.gov/Archives/edgar/data/872589/000087258926000034/regn-20260930.htm). | Partly confirmed and applied | +$0.091280 |
| R4 | Assumption | Full federal coupon deductibility in loss and low-ATI periods conflicts with the limitation and carryforward rules in [IRS Form 8990 instructions](https://www.irs.gov/instructions/i8990). | Partly confirmed and applied | −$0.004153 |
| R5 | Calculation error | The P1 operating lease roll omits the $1.95m January 2027 termination payment disclosed in [Intellia Q3 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm). | Confirmed and applied | −$0.010925 |
| R6 | Assumption | The clinical and regulatory evidence supports distinct HAE, cardiac and neuropathy paths and supplies insufficient grounds to revise the conditional probabilities, as shown in [Intellia Q3 Form 10-Q, clinical programs](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) and [Ionis cardiac trial results](https://www.sec.gov/Archives/edgar/data/874015/000114036126028092/ef20077664_ex99-1.htm). | Rejected | $0.000000 |
| R7 | Assumption | The case for a terminal return premium fails to establish durable commercial exclusion after P10 under the patent scope and litigation risks in [Intellia Q3 Form 10-Q, Part II Item 1A](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm). | Rejected | $0.000000 |
| R8 | Assumption | The proposed further reset of launch volume, commercial unit economics and P7 fade ratios lacks an observed unit-cost or pricing basis in [Intellia Q3 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) and [the November launch presentation](https://www.sec.gov/Archives/edgar/data/1652130/000119312526458422/ntla-ex99_1.htm). | Rejected | $0.000000 |
| R9 | Assumption | The public evidence supplies no basis for a further change to the opening equity bridge or committed funding in [Intellia’s November shelf, ATM cover](https://www.sec.gov/Archives/edgar/data/1652130/000119312526470525/d150437ds3asr.htm) and [the OrbiMed agreement, draw conditions](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-ex10_1.htm). | Rejected | $0.000000 |

## Workings

The independent recomputation in this table uses the original assumptions and formulas before corrections. The corrected unfloored values for I, J and L are −$1.50, −$3.36 and −$0.57 respectively.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $66.54 | $66.54 |
| B | $48.27 | $48.27 |
| C | $18.08 | $18.08 |
| D | $11.53 | $11.53 |
| E | $8.13 | $8.13 |
| F | $3.83 | $3.83 |
| G | $41.67 | $41.67 |
| H | $28.63 | $28.63 |
| I | $0.00, raw −$1.01 | $0.00, raw −$1.01 |
| J | $0.00, raw −$3.38 | $0.00, raw −$3.38 |
| K | $0.11 | $0.11 |
| L | $0.00, raw −$0.57 | $0.00, raw −$0.57 |
| **Probability-weighted** | **$19.70** | **$19.70** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $60.77 | $46.22 | $51.65 | $51.54 |
| B | $44.28 | $33.70 | $37.64 | $38.30 |
| C | $15.88 | $12.91 | $14.04 | $14.99 |
| D | $10.33 | $8.45 | $9.16 | $10.46 |
| E | $7.30 | $6.17 | $6.63 | $7.50 |
| F | $3.53 | $3.09 | $3.27 | $4.42 |
| G | $38.24 | $27.59 | $31.54 | $28.65 |
| H | $26.32 | $18.70 | $21.52 | $19.48 |
| I | $0.00 | $0.00 | $0.00 | $0.00 |
| J | $0.00 | $0.00 | $0.00 | $0.00 |
| K | $0.07 | $0.13 | $0.10 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected HAE Cardiac | 0.10 | $52.81 |
| B | Exposed HAE Cardiac | 0.15 | $38.50 |
| C | Protected HAE Neuropathy | 0.05 | $14.28 |
| D | Exposed HAE Neuropathy | 0.10 | $9.32 |
| E | Protected HAE Franchise | 0.15 | $6.69 |
| F | Exposed HAE Franchise | 0.25 | $3.30 |
| G | Protected Cardiac Franchise | 0.01 | $32.39 |
| H | Exposed Cardiac Franchise | 0.04 | $22.13 |
| I | Protected Neuropathy Franchise | 0.01 | $0.00 |
| J | Exposed Neuropathy Franchise | 0.04 | $0.00 |
| K | Funded Pipeline Pivot | 0.05 | $0.10 |
| L | Creditor Resolution | 0.05 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$15.74** |

## Change log

The table records movements in floored value using sequential corrections. Some movements round to the same cent. I and J have changes to unfloored values and stay at the zero floor.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.10 → 0.10 | $66.54 → $61.46 |
| R1 | B | 0.15 → 0.15 | $48.27 → $44.61 |
| R1 | C | 0.05 → 0.05 | $18.08 → $17.06 |
| R1 | D | 0.10 → 0.10 | $11.53 → $10.95 |
| R1 | E | 0.15 → 0.15 | $8.13 → $7.90 |
| R1 | F | 0.25 → 0.25 | $3.83 → $3.77 |
| R1 | G | 0.01 → 0.01 | $41.67 → $37.85 |
| R1 | H | 0.04 → 0.04 | $28.63 → $25.90 |
| R1 | K | 0.05 → 0.05 | $0.11 → $0.11 |
| R2 | A | 0.10 → 0.10 | $61.46 → $52.62 |
| R2 | B | 0.15 → 0.15 | $44.61 → $38.26 |
| R2 | C | 0.05 → 0.05 | $17.06 → $14.20 |
| R2 | D | 0.10 → 0.10 | $10.95 → $9.23 |
| R2 | E | 0.15 → 0.15 | $7.90 → $6.70 |
| R2 | F | 0.25 → 0.25 | $3.77 → $3.32 |
| R2 | G | 0.01 → 0.01 | $37.85 → $32.04 |
| R2 | H | 0.04 → 0.04 | $25.90 → $21.76 |
| R3 | A | 0.10 → 0.10 | $52.62 → $52.83 |
| R3 | B | 0.15 → 0.15 | $38.26 → $38.51 |
| R3 | C | 0.05 → 0.05 | $14.20 → $14.29 |
| R3 | D | 0.10 → 0.10 | $9.23 → $9.33 |
| R3 | G | 0.01 → 0.01 | $32.04 → $32.41 |
| R3 | H | 0.04 → 0.04 | $21.76 → $22.14 |
| R4 | A | 0.10 → 0.10 | $52.83 → $52.82 |
| R4 | B | 0.15 → 0.15 | $38.51 → $38.51 |
| R4 | C | 0.05 → 0.05 | $14.29 → $14.29 |
| R4 | D | 0.10 → 0.10 | $9.33 → $9.33 |
| R4 | E | 0.15 → 0.15 | $6.70 → $6.71 |
| R4 | F | 0.25 → 0.25 | $3.32 → $3.31 |
| R4 | G | 0.01 → 0.01 | $32.41 → $32.40 |
| R4 | H | 0.04 → 0.04 | $22.14 → $22.14 |
| R5 | A | 0.10 → 0.10 | $52.82 → $52.81 |
| R5 | B | 0.15 → 0.15 | $38.51 → $38.50 |
| R5 | C | 0.05 → 0.05 | $14.29 → $14.28 |
| R5 | D | 0.10 → 0.10 | $9.33 → $9.32 |
| R5 | E | 0.15 → 0.15 | $6.71 → $6.69 |
| R5 | F | 0.25 → 0.25 | $3.31 → $3.30 |
| R5 | G | 0.01 → 0.01 | $32.40 → $32.39 |
| R5 | H | 0.04 → 0.04 | $22.14 → $22.13 |
| R5 | K | 0.05 → 0.05 | $0.11 → $0.10 |