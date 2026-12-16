# BKV Corporation — refutation

**Corrected probability-weighted fair value is $1.90 per NYSE common share as of December 15, 2026, down from $3.38.** The largest correction was Eagle Ford operating expense. The seller’s audited costs imply $1.18 per Mcfe for lease operations and gathering, versus $0.89 in the model. I also added the independently contractable 400 MW modular power project as an outcome. None of the analyst targets or consensus estimates entered the DCF.

## Findings and corrections

I rebuilt production revenue, cash hedge settlements, operating expenses, tax, reinvestment, borrowing and common cash flow from the drivers and filings. The independent model reproduced all five original unfloored values and all 40 original annual revenue, cash flow, debt and balance sheet checks before I applied corrections. It uses Decimal arithmetic and repeated annual discount factors. Dollar amounts below are USD millions except prices and per-share values. All sources were retrieved December 15, 2026. [Independent DCF and reconciliation script](C:/Users/Dylan/projects/company-reports/BKV/BKV-20261215T224350Z-dfe5/workings/03-refute-dcf.ps1)

### Operating costs, hedges and ownership

- **F1 — Eagle Ford operating costs.** The seller filed lease and gathering costs of $100.746 million on 89.566 Bcfe in 2024 and $106.721 million on 86.547 Bcfe in 2025. Those are $1.125 and $1.233 per Mcfe. The pooled figures support $0.54 lease cost and $0.64 gathering cost. I used those amounts in place of $0.46 and $0.43. The most recent nine-month filing shows $87.930 million for the same two costs and provides no evidence of a structural step-down. In A and B, the correction adds approximately $27 million of P1 operating expense and $35 million by P10. [BKV, December 7 Form 8-K, Exhibit 99.7, Statements of Revenues and Direct Operating Expenses and reserve production roll](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex99-7.htm) · [BKV, Exhibit 99.8, nine-month direct operating expenses](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex99-8.htm)
- **F2 and F3 — Cash hedge timing and renewals.** P1 omitted 16 days of the remaining 2026 upstream swap. P2 omitted the same-calendar-year collar and option tail. I rebuilt the gas hedge settlements with filed notionals and exact calendar fractions, including leap-year 2028. Separately, the published power forward schedule ends in 2027. I retained P1’s $92 million power hedge estimate and approximately $4 million for the 2027 tail in P2. The original $35 million, $40 million and $10 million in P2–P4 assumed positive settlement cash beyond that schedule. Future renewals remain possible. The model now gives them zero net value until supported by terms. [BKV, September Form 10-Q, Note 6, power forwards, heat-rate calls and NYMEX derivative tables](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm) · [BKV, December 2026 Short-Term Energy Outlook input, EIA Table 2 Henry Hub](https://www.eia.gov/outlooks/steo/pdf/steo_full.pdf#page=33)
- **F4 and F5 — Terminal minority interest and 45Q tax.** The original terminal calculation grew P10 minority earnings, which incorporated P10 opening interest, while the parent calculation used P11 opening debt. I calculated minority earnings from P11 segment operating income and P11 opening project interest, and calculated minority unlevered profit directly for NOPAT. Separately, the code taxed $40 per tonne in P1–P7 even though the stated revenue driver for those years was monetized 45Q credits. I excluded those proceeds from taxable income and retained the modeled transition to taxable storage fees in later years. BKV’s September credit sales were at a 7% discount to face value. [BKV, September Form 10-Q, Notes 10 and 12, JV income allocation and transfer of Section 45Q credits](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm) · [IRS, Internal Revenue Bulletin 2024-25, §6418 transfer consideration](https://www.irs.gov/irb/2024-25_IRB)
- **F6 — CIP preferred redemption.** The model included the $25.488 million September carrying amount in minority equity but omitted the cash put. The filing gives an estimated redemption amount of $45.1 million and first exercisability on May 8, 2027. I model exercise in P1 because the forecast economics give CIP a reason to take the contractual amount. I remove the carrying amount and allocate a residual 10% of aggregate CCUS economics to remaining partners after P1, compared with the original blended 20%. The 10% is a judgment about the portfolio mix, including Cotton Cove’s 49% outside interest. The holder controls exercise and future contributions can change the redemption amount. [BKV, September Form 10-Q, Note 10, BKV-CIP agreement, Cotton Cove and noncontrolling interests](https://ir.bkv.com/financial-info/sec-filings/content/0001628280-26-070977/bkv-20260930.htm)
- **F7 — Escrow on failed financing.** C and D’s central non-close cause is BKV failing to finance closing with other conditions met. The purchase agreement has no financing out that protects the deposit in that case. I removed the $200 million P1 refund. A qualifying termination can still return it. The correction lowers C’s unfloored value from −$0.36 to −$2.08 and D’s from −$3.75 to −$5.47, leaving both floored values at zero at this step. [BKV, December 7 Form 8-K, Exhibit 10.1, PSA Articles VIII–IX and §§10.3, 14.2 and 15.17](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex10-1.htm)

### Outcome structure and persistence

**F8 adds Eagle Ford Modular.** The 400 MW Temple modular project and the approximately 1.2 GW combined-cycle project have separate equipment commitments and commercial gates. The December 7 release extended the modular reimbursement agreement through December 21 and increased the termination and assignment caps to $260 million and $462 million. The combined-cycle equipment agreement has its own March 31, 2027 convenience-termination provision if acceptable offtake is unavailable. The contracts and the ERCOT interconnection process permit the modular project to proceed even if the larger plant fails its investment gate. I allocated 0.05 from A and 0.10 from B to F. The combined probability of Eagle Ford closing stays at 0.70. The split is a judgment about the separate contract and funding requirements. [BKV, September Form 10-Q, October subsequent events and MD&A, power contracts](https://ir.bkv.com/financial-info/sec-filings/content/0001628280-26-070977/bkv-20260930.htm) · [BKV, December 7 Form 8-K, Exhibit 99.1, expanded reimbursement](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex99-1.htm) · [ERCOT, December 10 Batch Zero Audit and December 14 planning notice](https://www.ercot.com/services/comm/mkt_notices/M-A121426-01)

| ID | Outcome | Operating path | Resolved by |
|---|---|---|---|
| F | Eagle Ford Modular | Eagle Ford closes and refinancing succeeds. A bankable modular contract funds up to 400 MW at Temple. The separate combined-cycle investment is deferred after failing its offtake or financing gate. Legacy Temple remains merchant. | Eagle Ford close, modular PPA and project financing by year-end 2028, and a combined-cycle cancellation, deferral or missed financing gate over the same window. |

F brings 120 MW online in P2, 310 MW in P3 and 400 MW in P4. Its modeled incremental build spend is $871 million through P6, with the same $115/kW-year availability and fuel pass-through assumptions as the other contracted cases. Equipment commitments anchor the investment scale. Installed cost, actual availability payments and start dates remain judgments. Its rounded P5 and P10 physical revenue sizes are $2.2 billion and $2.45 billion. At P10 it supplies 358 Bcf of dry gas and about 11.5 TWh, or 0.77% of the research U.S. gas market and 1.67% of the research ERCOT energy market. The additional 200 MW of modular equipment identified by Banpu can raise output within an operating path if it receives funding and offtake. [BKV, September Form 10-Q, Note 16 and power equipment commitments](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm) · [Banpu, December 8 Special Analyst Meeting, pp. 11–12](https://www.banpu.com/wp-content/uploads/2026/11/Banpu_Special_Analyst_Meeting_8_December_2026_Final.pdf#page=11)

**The remaining outcome distinctions hold.** A relies on merchant dispatch, B on financing and commissioning the larger contracted build, C on the legacy merchant business after a failed acquisition, D on independently funded power development after a failed acquisition, and E on a corporate financing failure that impairs common. I retained E at 0.05. A post-close restructuring also supports a zero common recovery in a stressed sale. In that case, the incremental Eagle Ford estate value would need to exceed approximately $2.015 billion to cover the assumed $1.625 billion acquisition draw and the $390 million legacy shortfall. The seller’s FY25 standardized measure was $1.492 billion, a reserve reference under its own price, tax and timing assumptions. I found no BKV operating filing after the valuation date through the audit cutoff on December 15. [BKV, Exhibit 99.7, standardized measure](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex99-7.htm) · [BKV, SEC filing list](https://ir.bkv.com/financial-info/sec-filings) · [BKV, news releases](https://ir.bkv.com/news-events/latest-news)

**The moat supports a local cost advantage.** BKV’s 870 miles of Barnett gathering pipe and 61 compressors served roughly 202 MMcf/d, or 20% of its gross Barnett output. The physical connection limits the economics of duplicating pipe to those wells. ONEOK and Energy Transfer already offer gathering and processing at scale elsewhere in the basin. The benefit on connected wells fades if viable throughput falls or if an alternate route can serve them more cheaply. Its local durability does not support a company-wide return premium. I retained `R = r = 9.46%` in all going concerns. The original mark-normalized historical ROIC proxy of 0.57%, 5.16% and 5.71% provides no basis for an uplift. [BKV, FY25 Form 10-K/A, Item 1, Natural Gas Midstream](https://www.sec.gov/Archives/edgar/data/1838406/000110465926098821/bkv-20251231x10ka.htm) · [ONEOK, December 2026 Investor Update, p. 19](https://ir.oneok.com/~/media/Files/O/ONEOK-IR-V3/financial-reports/2026/12-26-investor-update.pdf#page=19) · [Energy Transfer, September 2025 Investor Presentation, p. 25](https://www.energytransfer.com/wp-content/uploads/2025/09/ET-September-2025-Investor-Presentation_Final.pdf#page=25)

### Recomputed numbers and economic checks

The December 15 Treasury par yield was 4.84%. Damodaran’s December 1 trailing-12-month adjusted-payout equity premium was 4.62%. Their exact sum is `0.0946`. The December 4 filed share count of 106.011321 million plus Q3’s 0.189 million time-based and 0.085 million performance-based dilution gives the retained 106.285321 million share proxy. September face debt was $2,037.751 million. The November draw and assumed quarterly amortization give $2,075.251 million at valuation. The reconstructed cash bridge gives $269.528 million parent cash and $169.528 million excess above the $100 million minimum. The $100 million minimum and post-September cash movements remain estimates. Debt share is $2,037.751 million divided by $3,930.913 million, or 51.839127%. [U.S. Treasury, December 15 daily par curve, 10-year column](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) · [NYU Stern, Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [BKV, December 7 Form 424B2, The Offering](https://www.sec.gov/Archives/edgar/data/1838406/000110465926135018/tm2630122-1_424b2.htm) · [BKV, September Form 10-Q, balance sheet and Notes 3, 6 and 13](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm)

P1 includes 16 days of 2026 and 349 of 2027. Legacy production remains approximately 1.02 Bcfe/d, within Q4 guidance of 1.01–1.03 and above the Q3 pace of 0.981 after the September Barnett purchase. A, B and F include Eagle Ford for 320 days, giving roughly 1.27 Bcfe/d against the company’s 1.30 full-year pro forma. Their $487 million upstream maintenance capex falls within the filed $475–500 million range. P2’s $4.50 Henry Hub assumption is the modeled cyclical high. P3 preserves the historical gas and ERCOT declines of 66.0% and 57.4%. [BKV, Q3 release, Q4 guidance and production](https://ir.bkv.com/financial-info/sec-filings/content/0001628280-26-070548/a3q26pressrelease.htm) · [BKV, December 7 Form 8-K, Exhibit 99.1, pro forma production and maintenance capital](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex99-1.htm) · [EIA, annual Henry Hub history](https://www.eia.gov/dnav/ng/hist/rngwhhdA.htm) · [Potomac Economics, 2024 ERCOT State of the Market Report, Table 1](https://www.potomaceconomics.com/wp-content/uploads/2025/06/2024-State-of-the-Market-Report.pdf#page=43)

| ID | P5 physical sales / size | P10 physical sales / size | P6 → P10 EBIT margin | P10 sales growth |
|---|---:|---:|---:|---:|
| A | 2,074 / 1,900 | 2,289 / 2,100 | 25.4% → 18.3% | 2.17% |
| B | 2,583 / 2,450 | 2,870 / 2,850 | 23.6% → 18.1% | 2.03% |
| C | 1,518 / 1,300 | 1,688 / 1,690 | 15.8% → 7.6% | 2.33% |
| D | 1,708 / 1,750 | 1,925 / 2,000 | 15.9% → 8.7% | 2.17% |
| F | 2,210 / 2,200 | 2,434 / 2,450 | 24.9% → 18.2% | 2.11% |

C’s P10 remains just over 25% above the **original** $1,350 million research size. The revised $1,690 million size remains supported by the newer Barnett perimeter and the FY27 run rate. P10’s 314 Bcf of gas at the modeled realizations generates $976 million, versus $790 million in the original sizing. The original size also assumed lower revenues from liquids and power. I kept the revised size. No other gap exceeds 25%.

The P6-to-P10 fade holds up directionally. P6 has higher gas and merchant power prices, and P10 has higher unit costs and lower carbon subsidy cash. Incremental scale by itself does not fix these economics. In P10, B adds about $587 million of consolidated revenue over A but produces less terminal cash to common, $27 million against $39 million. Project borrowing, interest and minority ownership absorb the additional operating cash. F sits between the two, with approximately $148 million of P10 incremental revenue over A and terminal common cash of $31 million. The pre-fade tests retain P6 margin, capex, D&A and working-capital ratios in P7–P10. Their materially higher values identify where sustained pricing and cost evidence would matter.

I retained SBC as an expense. The modeled P1 amounts of $20–24 million are supported by roughly $19 million TTM and $4–6 million quarterly guidance. The working-capital build still assumes trade receipts and supplier payments scale with revenue and cost. It cannot establish daily collateral calls. In P3, common must contribute $454 million in A, $826 million in B and $547 million in F. The filed RBL requires 3.25x maximum net leverage and a 1.00x minimum current ratio at the borrower. The forecast assumes a refinancing or waiver for the going concerns. The evidence supports keeping this as an explicit condition, without evidence of an agreed waiver or a basis to change E’s probability. [BKV, September Form 10-Q, cash flows, Notes 3, 6 and 9 and MD&A liquidity](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm) · [BKV, Q3 earnings release, Q4 guidance](https://ir.bkv.com/financial-info/sec-filings/content/0001628280-26-070548/a3q26pressrelease.htm)

The terminal calculation uses `g / R = 0.02 / 0.0946`, or 21.141649% of common-attributable NOPAT. It funds 51.839127% of that investment with debt and discounts P11 owner cash divided by `r − g` back ten years. For example, A has $353.886 million P11 NOPAT, $74.817 million net investment and $38.761 million owner cash. Its $210.427 million PV of terminal cash, $104.409 million explicit PV and $169.528 million excess cash yield $4.5572 per share before display rounding.

| ID | PV explicit | PV terminal | Terminal NOPAT | Terminal investment | Terminal common NI | Terminal owner cash | Unfloored/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 104.4 | 210.4 | 353.9 | 74.8 | 74.8 | 38.8 | $4.56 |
| B | −666.7 | 146.5 | 414.1 | 87.5 | 69.2 | 27.0 | −$3.30 |
| C | −255.3 | −135.6 | 120.0 | 25.4 | −12.8 | −25.0 | −$2.08 |
| D | −572.2 | −178.2 | 144.4 | 30.5 | −18.1 | −32.8 | −$5.47 |
| F | −125.2 | 168.9 | 368.9 | 78.0 | 68.7 | 31.1 | $2.01 |

### Outside views

I ranked sources by evidentiary quality and lined up their dates and scope before drawing conclusions.

| Rank | Source | Comparison and resolution |
|---:|---|---|
| 1 | BKV filings, agreement and Banpu issuer presentation | These establish debt, share count, transaction terms and the difference between capital committed, equipment ordered and a bankable PPA. Banpu shows up to 1.8 GW of additional potential capacity and 600 MW of modular equipment ordered. The extra 200 MW is a volume possibility within the construction paths. The filings substantiate the first 400 MW as a separate commercial gate. [BKV, December 7 filing and exhibits](https://www.sec.gov/Archives/edgar/data/1838406/000110465926135008/tm2630122d2_8k.htm) · [Banpu, December 8, p. 11](https://www.banpu.com/wp-content/uploads/2026/11/Banpu_Special_Analyst_Meeting_8_December_2026_Final.pdf#page=11) |
| 2 | Fitch’s original December 7 credit analysis | Fitch projects 3.3x standalone upstream midcycle leverage on closing, falling to 2.0–2.5x with revolver paydown. It assumes equity issuance for power capex. Its figures use creditor-defined EBITDA and its price deck, with no equity discount rate or diluted-share basis. The issuer’s longer-term leverage target supports an intent to deleverage. The filings leave the timing and funding path open. [Fitch, Key Rating Drivers and Key Assumptions](https://www.fitchratings.com/research/corporate-finance/fitch-revises-bkv-corporation-outlook-to-positive-affirms-idr-at-b-07-12-2026) · [BKV, Form 424B2, Recent Developments and Capital Allocation](https://www.sec.gov/Archives/edgar/data/1838406/000110465926135018/tm2630122-1_424b2.htm) |
| 3 | Asia Plus’s original December 8 Banpu research | The $555 million Eagle Ford annualized contribution reflects the issuer’s Q3 adjusted EBITDAX presentation. The note’s $1.1 billion characterization covers less than a consolidated common cash forecast. The filed nine-month seller contribution was $335.5 million before indirect expenses, or $447.4 million annualized. The research values Banpu shares in baht, excludes Eagle Ford upside from that target pending funding clarity, and discloses no BKV common discount rate. [Asia Plus, p. 1, Impact Insight and Execution](https://www.asiaplus.co.th/api/image?imageUrl=%2Fuploads%2FBANPU261208.pdf#page=1) · [BKV, December 7 Exhibit 99.8, filed seller statements](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex99-8.htm) |
| 4 | Public coverage of KeyBanc, Barclays and Mizuho notes | The December 15, 10 and 14 targets are $20, $20 and $30, respectively. Public coverage describes KeyBanc’s sum-of-the-parts method. It does not publish the cash flows, probability weights, terminal or multiple assumptions, discount rates or diluted denominators needed to normalize the targets. The reported February PPA deadline also lacks confirmation as a contractual trigger. The disclosed commercial gates are December 21 for modular coverage and March 31 for the combined-cycle convenience exit. [Investing.com, December 15 KeyBanc coverage](https://www.investing.com/news/analyst-ratings/bkv-stock-price-target-cut-to-20-from-27-by-keybanc-on-eagle-ford-pivot-93CH-5087516) · [Stock Analysis, Latest Forecasts](https://stockanalysis.com/stocks/bkv/forecast/) · [BKV, September Form 10-Q, subsequent-event contracts](https://ir.bkv.com/financial-info/sec-filings/content/0001628280-26-070977/bkv-20260930.htm) |
| 5 | S&P Global via Simply Wall St and Stock Analysis, and Tenet | The forward series have different analyst counts, income definitions and revenue coverage. For example, the S&P historical series shows about $1.4 billion TTM sales versus $1.817 billion filed operating revenue including derivatives and other operating items. S&P’s $215.9 million TTM earnings reconcile to common income after preferred accretion. Filed income attributable to BKV before that accretion was $219.175 million. The primary filings control both historical figures. [Simply Wall St, Raw Data, December 15](https://simplywall.st/stocks/us/energy/nyse-bkv/bkv/future) · [Tenet, December 14 annual estimates](https://tenetinvesting.com/stock/BKV/analyst) · [BKV, FY25 Form 10-K/A, statements and EPS note](https://www.sec.gov/Archives/edgar/data/1838406/000110465926098821/bkv-20251231x10ka.htm) · [BKV, September Form 10-Q, statements and Note 13](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm) |
| 6 | Secondary summaries and AI-assisted coverage | These provide leads to underlying research. Their disclosed inputs were insufficient to establish a new operating outcome or change a forecast. [QDD, Estimates and Valuation](https://www.qddresearch.com/us/bkv/) · [GuruFocus, December 10 Barclays coverage](https://www.gurufocus.com/news/9250421/bkv-price-target-lowered-by-barclays-to-20-from-33) |

For the consensus comparison, S&P’s displayed FY26/FY27/FY28 revenue is approximately $1,700/$1,400/$1,600 million and income $190.7/$102.5/$197.9 million. Tenet’s December 14 figures are approximately $1,800/$1,700/$1,800 million and $137.3/$204.0/$305.0 million. Tenet has only one or two analysts on several forward lines. I prorated the annual estimates by days across the December 15 boundaries, with no seasonal adjustment, and recomputed EPS from net income over **106.285321 million** shares. The vendors’ published EPS can cover a different set of analysts from their income series. The corrected weighted model uses normalized book common income and uses C as a pre-distress operating proxy for E in P1 and P2. E remains a recovery calculation in the DCF. Exact basis differences in projected hedge accounting, transaction inclusion, forecast dilution and normalized expenses are unavailable. The gaps table shows the calculable revenue-scale component and the residual shared by basis and margin. [Consensus rebase and JSON verification script](C:/Users/Dylan/projects/company-reports/BKV/BKV-20261215T224350Z-dfe5/workings/03-refute-report.ps1)

### Changed annual schedules

Amounts are rounded independently. **Cash NI** is common income on a cash-tax basis. **Other** is net other reinvestment after partner funding. Each balance cell is **assets / liabilities / equity**, including minority interests. E’s recovery schedule is unchanged.

| ID | P | Up/Mid | Power | CCUS | EBIT % | Book NI | Cash NI | DD&A | Capex | ΔWC | Other | Borrow | FCFE | Assets / liabilities / equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 1718 | 441 | 31 | 29.6% | 291 | 380 | 321 | 642 | 54 | 1673 | 1699 | 31 | 6942 / 4416 / 2526 |
| A | 2 | 2063 | 474 | 40 | 32.8% | 457 | 491 | 339 | 597 | 8 | −46 | 71 | 341 | 7182 / 4509 / 2673 |
| A | 3 | 984 | 227 | 48 | −15.2% | −462 | −462 | 329 | 386 | −74 | 2 | −8 | −454 | 7099 / 4463 / 2636 |
| A | 4 | 1424 | 319 | 53 | 10.5% | −82 | −82 | 338 | 445 | 23 | 13 | 74 | −151 | 7261 / 4556 / 2705 |
| A | 5 | 1714 | 389 | 60 | 20.7% | 142 | 157 | 348 | 473 | 16 | 14 | 80 | 82 | 7426 / 4647 / 2779 |
| A | 6 | 1895 | 437 | 66 | 25.4% | 254 | 293 | 358 | 489 | 10 | 15 | 80 | 218 | 7587 / 4734 / 2853 |
| A | 7 | 1805 | 425 | 69 | 21.6% | 162 | 149 | 365 | 471 | −11 | 17 | 57 | 94 | 7695 / 4789 / 2906 |
| A | 8 | 1768 | 405 | 64 | 18.1% | 84 | 61 | 374 | 481 | −9 | 17 | 58 | 5 | 7808 / 4847 / 2960 |
| A | 9 | 1830 | 428 | 53 | 18.6% | 96 | 76 | 382 | 490 | −1 | 17 | 63 | 15 | 7932 / 4913 / 3019 |
| A | 10 | 1880 | 441 | 40 | 18.3% | 91 | 71 | 391 | 497 | −3 | 18 | 62 | 13 | 8053 / 4976 / 3077 |
| B | 1 | 1718 | 441 | 31 | 29.6% | 291 | 380 | 321 | 925 | 54 | 1664 | 1901 | −41 | 7240 / 4618 / 2622 |
| B | 2 | 2063 | 518 | 40 | 32.5% | 451 | 483 | 344 | 1373 | 7 | −87 | 495 | 30 | 8314 / 5140 / 3174 |
| B | 3 | 984 | 309 | 48 | −12.9% | −491 | −491 | 346 | 1276 | −73 | −72 | 451 | −826 | 9147 / 5555 / 3593 |
| B | 4 | 1424 | 637 | 63 | 11.7% | −106 | −106 | 388 | 1006 | 21 | −49 | 337 | −358 | 9840 / 5934 / 3906 |
| B | 5 | 1714 | 897 | 70 | 19.9% | 132 | 139 | 420 | 618 | 13 | 5 | 116 | 39 | 10094 / 6080 / 4014 |
| B | 6 | 1895 | 1012 | 76 | 23.6% | 249 | 266 | 434 | 513 | 8 | 21 | 52 | 210 | 10208 / 6146 / 4062 |
| B | 7 | 1805 | 988 | 80 | 20.7% | 160 | 133 | 442 | 489 | −10 | 24 | 27 | 98 | 10256 / 6169 / 4087 |
| B | 8 | 1768 | 962 | 73 | 18.0% | 82 | 48 | 451 | 503 | −9 | 23 | 30 | 12 | 10313 / 6198 / 4115 |
| B | 9 | 1830 | 999 | 60 | 18.4% | 96 | 65 | 459 | 514 | −1 | 23 | 36 | 24 | 10386 / 6238 / 4149 |
| B | 10 | 1880 | 1022 | 46 | 18.1% | 92 | 63 | 468 | 522 | −3 | 24 | 35 | 23 | 10456 / 6275 / 4181 |
| C | 1 | 1080 | 441 | 31 | 16.5% | 86 | 127 | 238 | 398 | 23 | 14 | 44 | −26 | 4872 / 2719 / 2152 |
| C | 2 | 1367 | 470 | 40 | 22.4% | 241 | 290 | 246 | 362 | 5 | −49 | 42 | 259 | 4964 / 2784 / 2180 |
| C | 3 | 581 | 225 | 48 | −42.0% | −482 | −482 | 245 | 243 | −53 | −2 | −29 | −455 | 4847 / 2724 / 2123 |
| C | 4 | 929 | 315 | 53 | −4.7% | −183 | −183 | 251 | 268 | 17 | 10 | 22 | −203 | 4910 / 2767 / 2144 |
| C | 5 | 1165 | 378 | 60 | 9.7% | 20 | 20 | 259 | 285 | 13 | 11 | 25 | −5 | 4972 / 2805 / 2167 |
| C | 6 | 1302 | 424 | 66 | 15.8% | 124 | 135 | 265 | 292 | 7 | 12 | 23 | 113 | 5025 / 2836 / 2189 |
| C | 7 | 1232 | 413 | 69 | 11.4% | 46 | 46 | 270 | 282 | −9 | 13 | 7 | 37 | 5040 / 2845 / 2195 |
| C | 8 | 1198 | 394 | 64 | 7.0% | −31 | −31 | 276 | 291 | −8 | 13 | 9 | −41 | 5061 / 2857 / 2204 |
| C | 9 | 1247 | 417 | 53 | 7.9% | −12 | −12 | 282 | 296 | −1 | 13 | 13 | −25 | 5090 / 2874 / 2216 |
| C | 10 | 1288 | 429 | 40 | 7.6% | −13 | −13 | 289 | 300 | −3 | 14 | 11 | −25 | 5116 / 2890 / 2226 |
| D | 1 | 1080 | 441 | 31 | 16.5% | 86 | 127 | 238 | 586 | 23 | 16 | 197 | −64 | 5075 / 2872 / 2202 |
| D | 2 | 1367 | 503 | 40 | 22.3% | 236 | 283 | 250 | 723 | 5 | −40 | 252 | 98 | 5587 / 3150 / 2437 |
| D | 3 | 581 | 298 | 48 | −36.9% | −495 | −495 | 260 | 503 | −52 | 0 | 103 | −582 | 5758 / 3225 / 2533 |
| D | 4 | 929 | 451 | 63 | −2.2% | −193 | −193 | 274 | 399 | 16 | −3 | 78 | −252 | 5935 / 3331 / 2605 |
| D | 5 | 1165 | 568 | 70 | 10.5% | 13 | 13 | 287 | 390 | 12 | 2 | 65 | −39 | 6079 / 3414 / 2665 |
| D | 6 | 1302 | 658 | 76 | 15.9% | 124 | 132 | 297 | 332 | 6 | 11 | 27 | 107 | 6143 / 3453 / 2690 |
| D | 7 | 1232 | 642 | 80 | 12.2% | 43 | 43 | 302 | 292 | −8 | 16 | −4 | 41 | 6137 / 3450 / 2686 |
| D | 8 | 1198 | 621 | 73 | 8.3% | −33 | −33 | 308 | 303 | −8 | 16 | −1 | −36 | 6137 / 3451 / 2685 |
| D | 9 | 1247 | 649 | 60 | 9.0% | −14 | −14 | 314 | 310 | −1 | 16 | 3 | −21 | 6149 / 3460 / 2688 |
| D | 10 | 1288 | 665 | 46 | 8.7% | −16 | −16 | 321 | 315 | −3 | 16 | 2 | −21 | 6157 / 3467 / 2690 |
| F | 1 | 1718 | 441 | 31 | 29.6% | 291 | 380 | 321 | 775 | 54 | 1683 | 1824 | 13 | 7090 / 4540 / 2550 |
| F | 2 | 2063 | 518 | 40 | 32.5% | 454 | 489 | 344 | 888 | 7 | −29 | 244 | 210 | 7679 / 4811 / 2868 |
| F | 3 | 984 | 298 | 48 | −13.2% | −470 | −470 | 344 | 561 | −73 | 14 | 81 | −547 | 7799 / 4855 / 2944 |
| F | 4 | 1424 | 440 | 58 | 11.0% | −89 | −89 | 357 | 511 | 22 | 7 | 98 | −174 | 8012 / 4978 / 3034 |
| F | 5 | 1714 | 524 | 65 | 20.5% | 138 | 150 | 368 | 503 | 15 | 13 | 85 | 71 | 8189 / 5076 / 3113 |
| F | 6 | 1895 | 580 | 70 | 24.9% | 250 | 283 | 377 | 495 | 9 | 16 | 73 | 212 | 8337 / 5156 / 3181 |
| F | 7 | 1805 | 566 | 74 | 21.3% | 160 | 140 | 385 | 479 | −10 | 18 | 51 | 89 | 8433 / 5205 / 3228 |
| F | 8 | 1768 | 544 | 68 | 18.1% | 80 | 54 | 394 | 490 | −9 | 18 | 53 | 2 | 8535 / 5257 / 3278 |
| F | 9 | 1830 | 571 | 56 | 18.6% | 93 | 69 | 402 | 499 | −1 | 18 | 58 | 12 | 8650 / 5318 / 3332 |
| F | 10 | 1880 | 586 | 43 | 18.2% | 88 | 65 | 411 | 507 | −3 | 19 | 57 | 9 | 8761 / 5377 / 3384 |

## Final tables

### Findings

Effects are successive reruns at full precision, displayed to the cent.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | Eagle Ford lease and gathering costs were too low against the audited seller statements and production roll. [BKV Exhibit 99.7](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex99-7.htm) | Confirmed, applied | −$1.17 |
| F2 | Calculation error | The gas settlement calculation omitted filed calendar stubs and misstated annual day weights. [BKV Q3 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm) | Confirmed, applied | +$0.02 |
| F3 | Assumption | Positive P2–P4 hedge cash exceeded the evidence from the published power forward schedule. [BKV Q3 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm) | Partly confirmed, applied | −$0.24 |
| F4 | Calculation error | Terminal minority earnings used interest on the wrong opening debt balance. [BKV Q3 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1838406/000162828026070977/bkv-20260930.htm) | Confirmed, applied | −$0.01 |
| F5 | Calculation error | The tax formula treated part of the modeled P1–P7 credit-transfer proceeds as taxable storage fees. [IRS, §6418 transfer consideration](https://www.irs.gov/irb/2024-25_IRB) | Confirmed, applied | +$0.08 |
| F6 | Assumption | The CCUS minority forecast omitted CIP’s exercisable 1.65x redemption right and its effect on continuing ownership. [BKV Q3 10-Q, Note 10](https://ir.bkv.com/financial-info/sec-filings/content/0001628280-26-070977/bkv-20260930.htm) | Confirmed, applied | −$0.24 |
| F7 | Assumption | The full escrow refund in C/D conflicts with the central purchaser-financing-failure path under the sale agreement. [BKV PSA §§10.3 and 14.2](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex10-1.htm) | Confirmed, applied | $0.00 |
| F8 | Assumption | The original outcomes omitted the separate 400 MW modular contracting path after Eagle Ford closes. [BKV Q3 10-Q, Note 16](https://ir.bkv.com/financial-info/sec-filings/content/0001628280-26-070977/bkv-20260930.htm) · [BKV December 7 Exhibit 99.1](https://ir.bkv.com/financial-info/sec-filings/content/0001104659-26-135008/tm2630122d2_ex99-1.htm) | Confirmed, applied | +$0.07 |
| F9 | Outside discrepancy | Fitch’s original credit research assumes revolver paydown and equity-funded power, with no commitment establishing that funding path for this common-share model. [Fitch, December 7 Key Assumptions](https://www.fitchratings.com/research/corporate-finance/fitch-revises-bkv-corporation-outlook-to-positive-affirms-idr-at-b-07-12-2026) | Rejected | — |
| F10 | Outside discrepancy | Asia Plus’s original parent-company sell-side note uses a different segment, EBITDA and annualization basis for its run-rate figures. [Asia Plus, December 8, p. 1](https://www.asiaplus.co.th/api/image?imageUrl=%2Fuploads%2FBANPU261208.pdf#page=1) | Rejected | — |
| F11 | Outside discrepancy | Secondary reporting of KeyBanc’s SOTP and data-aggregator reports of Barclays and Mizuho targets provide insufficient inputs to normalize the valuations or substantiate a contractual February PPA deadline. [Investing.com, December 15](https://www.investing.com/news/analyst-ratings/bkv-stock-price-target-cut-to-20-from-27-by-keybanc-on-eagle-ford-pivot-93CH-5087516) · [Stock Analysis, Latest Forecasts](https://stockanalysis.com/stocks/bkv/forecast/) | Rejected | — |
| F12 | Outside discrepancy | Licensed S&P and thin Tenet forecast aggregations show lower revenue and earnings, with forecast perimeter and earnings definitions insufficient to adopt their inputs. [Simply Wall St, Raw Data](https://simplywall.st/stocks/us/energy/nyse-bkv/bkv/future) · [Tenet, fiscal estimates](https://tenetinvesting.com/stock/BKV/analyst) | Rejected | — |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Eagle Ford Merchant | $8.03 | $8.03 before corrections → $4.56 |
| B — Contracted Expansion | $0.18 | $0.18 before corrections → $0.00 |
| C — Barnett Merchant | $0.55 | $0.55 before corrections → $0.00 |
| D — Temple First | $0.00 | $0.00 before corrections → $0.00 |
| E — Financial Restructuring | $0.00 | $0.00, unchanged |
| F — Eagle Ford Modular | — | $2.01 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | S&P / Simply Wall St, rebased | 1,413.2 | 106.4 | $1.00 |
| P1 | Tenet, rebased | 1,704.4 | 201.1 | $1.89 |
| P1 | Probability-weighted model | 1,998.3 | 229.7 | $2.16 |
| P1 | A, most likely | 2,189.8 | 291.2 | $2.74 |
| P2 | S&P / Simply Wall St, rebased | 1,591.4 | 193.7 | $1.82 |
| P2 | Tenet, rebased | 1,795.8 | 300.6 | $2.83 |
| P2 | Probability-weighted model | 2,384.8 | 390.3 | $3.67 |
| P2 | A, most likely | 2,578.0 | 457.1 | $4.30 |

### Gaps

The sign is outside estimate less A. Scale applies A’s normalized book net margin to the revenue difference.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 S&P | −184.9 | Not computable | −103.3 | Not separately computable. Basis plus margin −81.6 |
| P1 Tenet | −90.2 | Not computable | −64.6 | Not separately computable. Basis plus margin −25.6 |
| P2 S&P | −263.3 | Not computable | −174.9 | Not separately computable. Basis plus margin −88.4 |
| P2 Tenet | −156.4 | Not computable | −138.7 | Not separately computable. Basis plus margin −17.7 |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $4.87 | $4.26 | $1.70 | $12.64 |
| B | $0.00 | $0.00 | $0.00 | $4.38 |
| C | $0.00 | $0.00 | $0.00 | $5.33 |
| D | $0.00 | $0.00 | $0.00 | $1.42 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| F | $2.14 | $1.84 | $0.00 | $10.07 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Eagle Ford Merchant | 0.35 | $4.56 |
| B | Contracted Expansion | 0.20 | $0.00 |
| C | Barnett Merchant | 0.20 | $0.00 |
| D | Temple First | 0.05 | $0.00 |
| E | Financial Restructuring | 0.05 | $0.00 |
| F | Eagle Ford Modular | 0.15 | $2.01 |

**Weighted fair value is $1.90 per share.** Probabilities sum to exactly 1.00. The printed values give `0.35 × $4.56 + 0.15 × $2.01 = $1.8975`, which rounds to $1.90. I reran all 50 corrected annual schedules, verified their balance sheets and parsed the final JSON against the table.

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.40 → 0.40 | $8.03 → $5.23 |
| F1 | B | 0.30 → 0.30 | $0.18 → $0.00 |
| F2 | A | 0.40 → 0.40 | $5.23 → $5.27 |
| F2 | C | 0.20 → 0.20 | $0.55 → $0.59 |
| F3 | A | 0.40 → 0.40 | $5.27 → $4.89 |
| F3 | C | 0.20 → 0.20 | $0.59 → $0.15 |
| F4 | A | 0.40 → 0.40 | $4.89 → $4.88 |
| F4 | C | 0.20 → 0.20 | $0.15 → $0.14 |
| F5 | A | 0.40 → 0.40 | $4.88 → $5.08 |
| F5 | C | 0.20 → 0.20 | $0.14 → $0.15 |
| F6 | A | 0.40 → 0.40 | $5.08 → $4.56 |
| F6 | C | 0.20 → 0.20 | $0.15 → $0.00 |
| F7 | C | 0.20 → 0.20 | $0.00 → $0.00, unfloored −$0.36 → −$2.08 |
| F7 | D | 0.05 → 0.05 | $0.00 → $0.00, unfloored −$3.75 → −$5.47 |
| F8 | A | 0.40 → 0.35 | $4.56 → $4.56 |
| F8 | B | 0.30 → 0.20 | $0.00 → $0.00 |
| F8 | F | 0.00 → 0.15 | — → $2.01 |

```json
[
  {"name": "Eagle Ford Merchant", "probability": 0.35, "fair_value": 4.56},
  {"name": "Contracted Expansion", "probability": 0.20, "fair_value": 0.00},
  {"name": "Barnett Merchant", "probability": 0.20, "fair_value": 0.00},
  {"name": "Temple First", "probability": 0.05, "fair_value": 0.00},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00},
  {"name": "Eagle Ford Modular", "probability": 0.15, "fair_value": 2.01}
]
```