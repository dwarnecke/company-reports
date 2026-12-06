# 04 Refute — Eli Lilly and Company (NYSE: LLY)

**Corrected probability-weighted value is $671.27 per share**, down **$8.91** from the independently reproduced $680.18. I corrected the dividend reserve, removed a first-half rebate benefit from recurring sales, and reflected the Foundayo royalty as its share of sales grows. The seven outcomes and their probabilities are unchanged.

## Findings and independent checks

I rebuilt calendar sales from the price, volume and product inputs, apportioned them into November-ended periods, and calculated earnings, investment, debt, owner cash flow and terminal value. The audit uses the prior stage’s stated drivers and independently transcribed filing inputs. It imports no valuation functions or schedules. The original values and all six original pre-fade sensitivities reproduce to the cent. The opening balance sheet and every annual balance sheet reconcile, as do owner cash flow and the probability total of 1.00. All external sources were retrieved November 30, 2026, U.S. Central time. [Independent audit and corrected model](C:/Users/Dylan/projects/company-reports/LLY/LLY-20261201T022936Z-4f5d/workings/04-refute-audit.ps1).

**Trailing baseline and period 1.** FY2025 plus nine-month 2026 less nine-month 2025 independently gives $86.462 billion in revenue, $34.876 billion in EBIT and $27.580 billion in net income. D&A was $2.174 billion, SBC was $0.698 billion, broad capex was $11.834 billion, working-capital investment was $5.573 billion and cash acquisitions plus acquired R&D were $18.776 billion. Tirzepatide generated $55.438 billion, or 64.12% of sales. The $91.50 billion guidance midpoint and $67.17 billion nine-month actual imply $24.33 billion for Q4, versus a $23.497 billion Q3 reference after removing the disclosed approximate $0.900 billion benefit. The first period correctly uses December 2026 and January–November 2027. The first-half correction changes the recurring base for forecasting 2027 and leaves the Q4 guidance bridge intact. Corrected period-1 sales are $106.763 billion in A, B, C, E and F, and $104.218 billion in D. [Lilly FY2025 Form 10-K, Item 8 and Notes 2 and 17](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Lilly September 2026 Form 10-Q, statements and Item 2](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly Q3 results, opening highlights and guidance](https://investor.lilly.com/news-releases/news-release-details/lilly-reports-third-quarter-2026-financial-results-raises-full).

**Discounting, fade and terminal reinvestment.** Treasury’s November 30 nominal ten-year par yield was 4.93%. Damodaran’s newest posting visible at the valuation cutoff was 4.62% on the required adjusted-payout basis, labeled December 1. The specified newest-observation rule gives `r = 0.0955` exactly. Restricting the premium to the November-labeled observation gives a corrected cross-check of $691.41 per share. Period-10 revenue growth stays within two percentage points of each case’s `g`. Holding the pre-fade ratios in 2030 for A, 2031 for B and C, 2029 for D and E, and 2028 for F reproduces the original sensitivity. The corrected sensitivity also holds the royalty burden at its pre-fade share of sales. Each terminal investment independently equals `(g / R) × NOPAT`. [U.S. Treasury, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran Online, Equity Risk Premiums, current and prior month](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

| ID | Corrected period-10 sales growth | Terminal `g` | Corrected period-10 EBIT margin | Period-11 NOPAT | Period-11 net investment | Period-11 owner cash |
|---|---:|---:|---:|---:|---:|---:|
| A | 0.93% | 2.50% | 46.07% | 66.84 | 17.50 | 54.27 |
| B | 1.77% | 3.00% | 53.03% | 94.24 | 20.20 | 79.62 |
| C | 0.87% | 2.75% | 46.13% | 77.30 | 22.26 | 61.69 |
| D | 2.01% | 2.00% | 40.70% | 32.70 | 6.85 | 26.09 |
| E | 1.86% | 2.00% | 38.92% | 32.89 | 6.89 | 25.87 |
| F | 2.89% | 1.75% | 38.09% | 21.29 | 3.90 | 16.20 |

**Outcomes and dependencies.** A retains the franchise through the main patent window. B requires successful replacement by protected products. C requires durable funded coverage and persistent new patients after the temporary Bridge. D depends on payers and patients switching to branded competitors, E on effective early copy entry, and F on a safety action severe enough to change prescribing. Those mechanisms have different observable triggers. E’s value remains above D’s on recomputation because E keeps more early cash flow and international sales. G remains distinct because creditor action changes the equity claim. Its $58.28 billion recovery pool and $103.31 billion of claims and costs reproduce an unfloored **−$38.39 per share** and a floored **$0.00**. Searches of Lilly, EDGAR, FDA, EMA and CMS records and dated news through the audit cutoff found no post-valuation event that met an outcome trigger. The current CMS notice still ends the Bridge in December 2027. [Lilly investor releases](https://investor.lilly.com/), [EDGAR issuer filings](https://www.sec.gov/edgar/browse/?CIK=59478), [FDA Foundayo approval history](https://www.accessdata.fda.gov/scripts/cder/daf/index.cfm?event=overview.process&ApplNo=220934), [EMA Foundayo opinion](https://www.ema.europa.eu/en/medicines/human/EPAR/foundayo), [CMS Bridge and BALANCE status](https://www.cms.gov/files/document/status-update-bridge-demo-balance-model-part-d-cy2027-g-pdf.pdf).

**Moats and return on new capital.** The FDA records confirm the U.S. tirzepatide substance patent through May 2036 and Foundayo’s through September 2037. The pending ANDAs and narrower later claims leave actual U.S. entry timing uncertain. Foundayo’s dated patent and Lilly’s longer foreign compound rights carry product-specific protection. Manufacturing qualification can preserve supply and reduce unit cost while facilities are utilized. Payer switching limits repeat-fill protection, and public coverage remains open to rivals. These mechanisms support the different sales and margin paths. They leave A and C–F at `R = r`. For B, U.S. Patent 11,542,313 is an issued Lilly right that Lilly identifies in a later patent filing as covering retatrutide. Its recorded adjusted term reaches January 2039, past period 10. B is conditioned on commercial success, with successor products around one-third of period-10 sales. The regulatory pathway remains contested, and the likelihood of obtaining a commercially useful label and protected demand remains within B’s existing 0.20 probability. AbbVie’s **15.60%** FY2025 book ROIC and Lilly’s **27.65%, 39.65% and 39.11%** FY2024, FY2025 and trailing book ROIC reproduce. The AbbVie benchmark supports the model’s conditional **14.00%** return on new capital in B under the stated persistence rule. [FDA Orange Book, Zepbound](https://www.accessdata.fda.gov/scripts/cder/ob/patent_info.cfm?Appl_No=217806&Appl_type=N&Product_No=001), [FDA Orange Book, Foundayo](https://www.accessdata.fda.gov/scripts/cder/ob/patent_info.cfm?Appl_No=220934&Appl_type=N&Product_No=001), [Lilly September 2026 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [U.S. Patent 11,542,313, issued grant and term record](https://patents.google.com/patent/US11542313B2/en), [Lilly patent publication WO2026125238, paragraph 4](https://patents.google.com/patent/WO2026125238A1/en), [Seventh Circuit, case 26-1301](https://media.ca7.uscourts.gov/oralArguments/oar.jsp?casenumber=1301&caseyear=26&listCase=List+case), [AbbVie FY2025 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1551152/000155115226000008/abbv-20251231.htm).

**Margins, funding and working capital.** The corrected 2028 incremental EBIT per dollar of incremental sales is $0.62 in A and E, $0.55 in B, $0.44 in C, $0.06 in D and $0.54 in F before the modeled safety event. These differences trace to price, production absorption and the R&D and selling lines. They do not depend on the terminal moat test. The early capex burden and late replacement spending reconcile to the operating balance sheet. In weaker cases, working-capital releases follow reduced inventories and sales balances. The exact pace remains an assumption, particularly given rebates and tax timing. SBC stays expensed, dilution stays fixed, and owner cash is positive in each explicit going-concern period. The most exposed case, F, has minimum annual owner cash of $12.74 billion. I retained the stipulated lending share because published credit terms establish no case-specific ceiling. Forecast financing is material. Corrected P11 borrowing implies debt growth of about 2.9%–7.5%, ahead of sales growth in each case. The prescribed Gordon formula capitalizes P11 owner cash without projecting a separate debt glide path. The no-new-borrowing sensitivity exposes the dependence on that convention and future access to credit. The $1.0 billion Merida upfront estimate remains a cash-bridge uncertainty within A–F. Lilly discloses the aggregate cap, and the upfront amount is undisclosed. [Lilly September 2026 Form 10-Q, cash flows, Notes 4, 8 and 11 and Item 2](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly Debt Securities, ratings and maturities](https://investor.lilly.com/financial-information/debt-securities).

## Corrections

1. **R1 — Use dividend-entitled shares.** The $1.73 dividend applied to outstanding common stock on November 13. The model used the 892.245031 million diluted valuation shares for this cash obligation. The closest disclosed proxy for external dividend-entitled shares is 940.745031 million on the October 26 cover less 50 million employee benefit trust shares, whose dividend transactions eliminate on consolidation. Removing the 1.5 million dilution proxy reduces the reserve by $2.595 million and raises excess assets to **$4.400148 billion**. The exact record-date external share count is undisclosed. [Lilly September 2026 Form 10-Q, cover, earnings shares and Item 2 dividend disclosure](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly FY2025 Form 10-K, Note 13](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Lilly dividend declaration, record and payment dates](https://investor.lilly.com/news-releases/news-release-details/lilly-declares-fourth-quarter-2026-dividend).
2. **R2 — Remove the separately disclosed first-half rebate benefit.** The June filing says favorable estimates for prior shipments partly offset lower realized prices, primarily in Mounjaro, Zepbound and Trulicity. Note 2 puts first-half adjustments at 2% of U.S. revenue versus less than 1% a year earlier. Applying the rounded 2% to $26.532 billion estimates an additional **$0.53064 billion** of prior-shipment revenue. I allocated $0.48968 billion to U.S. tirzepatide and $0.04096 billion to Trulicity using those products’ filed U.S. sales. This is separate from the Q3 adjustment. The recurring FY2026 base becomes **$89.56936 billion**. The first-half benefit is sourced. Its exact size and product allocation are estimates. [Lilly June 2026 Form 10-Q, Note 2 rebate estimates and Item 2 U.S. revenue, product tables and price commentary](https://www.sec.gov/Archives/edgar/data/59478/000005947826000081/lly-20260630.htm).
3. **R3 — Scale Foundayo royalty expense with sales mix.** Lilly discloses Chugai’s tiered rights to worldwide net sales at mid-single-digit to low-teens rates. The original gross-margin curves were anchored to current mix and carried no explicit increase for the much larger Foundayo mix. I applied an **8.5%** blended judgment to Foundayo sales above the amount implied by its Q4 reference mix of $0.30 billion on $24.33 billion total sales. This preserves the royalty already embedded in the opening margin and adds the incremental cost. The period-10 deduction ranges from **$0.078 billion in F to $1.185 billion in C**. Published terms establish the cost. Tier thresholds and realized royalty rates are undisclosed. [Lilly FY2025 Form 10-K, Note 3, Chugai license](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Chugai, Foundayo approval and worldwide exclusive license](https://www.chugai-pharm.co.jp/english/news/detail/20260402083000_1238.html).

## Findings

Effects are sequential and calculated before rounding.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The opening dividend reserve used diluted valuation shares for a payment on outstanding common stock. [Lilly 10-Q, cover and dividend disclosure](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm) | Confirmed, applied | +$0.002879 |
| R2 | Assumption | The recurring sales base carried forward favorable first-half rebate adjustments for prior shipments. [Lilly June 10-Q, Note 2 and Item 2](https://www.sec.gov/Archives/edgar/data/59478/000005947826000081/lly-20260630.htm) | Partly confirmed, applied | −$2.920612 |
| R3 | Assumption | The margin build omitted the incremental royalty burden from a higher Foundayo sales mix. [Lilly FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm) | Partly confirmed, applied | −$5.997211 |
| R4 | Assumption | The December 1 label does not disqualify the newest Damodaran observation already accessible at the valuation cutoff under the specified rule. [Damodaran Online, current and previous ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | Rejected | $0.00 |
| R5 | Assumption | B’s conditional premium survives the moat test because the issued retatrutide right extends beyond period 10 and the scenario requires material commercial adoption. [U.S. Patent 11,542,313](https://patents.google.com/patent/US11542313B2/en), [Lilly WO2026125238, paragraph 4](https://patents.google.com/patent/WO2026125238A1/en) | Rejected | $0.00 |
| R6 | Assumption | Filed liquidity, maturities and ratings provide insufficient evidence to replace the prescribed lending share with a case-specific binding cap. [Lilly 10-Q, Note 8 and Item 2 liquidity](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm) | Rejected | $0.00 |

## Workings

Independent recomputation below uses the original stated drivers before applying R1–R3.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Protected Franchise | $704.72 | $704.72 |
| B — Successor Franchise | $965.01 | $965.01 |
| C — Durable Coverage | $790.22 | $790.22 |
| D — Branded Displacement | $371.52 | $371.52 |
| E — Early Generics | $392.36 | $392.36 |
| F — Safety Fracture | $249.68 | $249.68 |
| G — Balance Sheet Restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$680.18** | **$680.18** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $801.06 | $614.25 | $593.96 | $759.17 · 2030 |
| B | $1,135.19 | $820.40 | $829.66 | $959.71 · 2031 |
| C | $902.24 | $681.69 | $647.15 | $814.76 · 2031 |
| D | $414.60 | $330.71 | $326.90 | $395.24 · 2029 |
| E | $433.61 | $349.52 | $343.33 | $484.57 · 2029 |
| F | $275.85 | $225.85 | $223.16 | $319.55 · 2028 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Franchise | 0.40 | $695.52 |
| B | Successor Franchise | 0.20 | $953.62 |
| C | Durable Coverage | 0.15 | $777.14 |
| D | Branded Displacement | 0.15 | $367.58 |
| E | Early Generics | 0.06 | $386.53 |
| F | Safety Fracture | 0.03 | $247.91 |
| G | Balance Sheet Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$671.27** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.40 → 0.40 | $704.72 → $704.73 |
| R1 | B | 0.20 → 0.20 | $965.01 → $965.02 |
| R1 | C | 0.15 → 0.15 | $790.22 → $790.22 |
| R1 | D | 0.15 → 0.15 | $371.52 → $371.52 |
| R1 | E | 0.06 → 0.06 | $392.36 → $392.36 |
| R1 | F | 0.03 → 0.03 | $249.68 → $249.69 |
| R2 | A | 0.40 → 0.40 | $704.73 → $701.40 |
| R2 | B | 0.20 → 0.20 | $965.02 → $961.78 |
| R2 | C | 0.15 → 0.15 | $790.22 → $786.02 |
| R2 | D | 0.15 → 0.15 | $371.52 → $370.07 |
| R2 | E | 0.06 → 0.06 | $392.36 → $391.26 |
| R2 | F | 0.03 → 0.03 | $249.69 → $248.74 |
| R3 | A | 0.40 → 0.40 | $701.40 → $695.52 |
| R3 | B | 0.20 → 0.20 | $961.78 → $953.62 |
| R3 | C | 0.15 → 0.15 | $786.02 → $777.14 |
| R3 | D | 0.15 → 0.15 | $370.07 → $367.58 |
| R3 | E | 0.06 → 0.06 | $391.26 → $386.53 |
| R3 | F | 0.03 → 0.03 | $248.74 → $247.91 |