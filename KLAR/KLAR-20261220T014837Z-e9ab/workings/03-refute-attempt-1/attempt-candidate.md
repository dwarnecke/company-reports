# KLAR refute · December 19, 2026

**Probability-weighted fair value is $17.34 per NYSE ordinary share**, up from $16.91. The rebuild reproduced the original result under its original inputs. The largest corrections were to Swedish resolution funding and the terminal return on new capital. The evidence also supports a separate outcome in which Klarna repeatedly sells term loans without retaining their credit risk.

The calculation uses \(r=0.0498+0.0462=0.0960\), \(g=0.035\), 386.2880395 million diluted ordinary shares, no ADS conversion, zero excess assets and a financing share of \(792/3,386=23.390431\%\). Amounts are USD millions unless stated otherwise. Source retrieval was December 19, 2026, U.S. Central time. Filed amounts and source estimates are identified as such. Forecasts, currency conversions and values are derived from the assumptions described below. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, Dec. 18 nominal 10-year](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_=&type=daily_treasury_yield_curve), [Aswath Damodaran, Dec. 1 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Klarna, December share filing, p. 3](https://d18rn0p25nwr6d.cloudfront.net/CIK-0002003292/35e37cff-2985-45eb-aa32-24ffc885bb26.pdf#page=3), [Klarna Q3 interim report, balance sheet and Notes 8–15](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

## Challenge and corrections

The ten-year failure scenarios and independent findings were recorded before opening outside valuations. The main upside failures were durable card use after rewards fell, and lending growth that required much less of shareholders’ capital. The main downside failures were a loan-buyer retreat coinciding with deposit repricing, distributors capturing Klarna’s economics, and accounting gains failing to turn into recurring cash. The filing and issuer release check through the cutoff found the December 18 MREL decision and December product and legal developments relevant to those tests. [Klarna SEC filing index](https://www.sec.gov/edgar/browse/?CIK=2003292), [Klarna investor news archive](https://investors.klarna.com/News--Events/news/default.aspx)

### What moved the valuation

- **F1, Swedish MREL.** The Debt Office set minimums of 21.04% of risk-weighted exposure and 6.00% of leverage exposure, effective December 31, 2029. Its methodology requires the combined CET1 buffer above risk-weighted MREL. Klarna Bank reported 2.5% conservation and 1.0% countercyclical buffers. That gives 24.54% before the model’s 0.75-point headroom, or **25.29%** including it. The leverage test remains separate. The corrected P3 eligible debt balance is $536m in A and $685m in B. The value effect is positive because earlier debt proceeds exceed the present value of subsequent incremental interest under the model’s financing convention. The 7.5% coupon, 30% eligibility of other debt and ability to place the modeled issuance are judgments. The no-new-borrowing values show that exposure. [Swedish Debt Office, Dec. 18 resolution decisions, bank table](https://www.riksgalden.se/en/press-and-publications/press-releases-and-news/press-releases/2026/decisions-on-resolution-plans-for-2027--three-additional-banks-deemed-systemically-important), [Swedish Debt Office, Q3 2026 MREL Compliance, pp. 9–10](https://www.riksgalden.se/contentassets/b5ee6490e7f945139d2aeb50ec39749b/mrel-report-q3-2026.pdf#page=10), [Klarna Bank, Q3 capital adequacy, p. 1](https://s205.q4cdn.com/644747736/files/doc_earnings/2026/q3/supplemental-info/Q3-26-Klarna-Group-plc-Capital-Adequacy-Eng.pdf#page=1)
- **F2, terminal return.** The sole moat previously credited was access to European retail deposits. Qliro already funds competing checkout credit with public deposits in Sweden and Germany. Its reported SEK 2,553m balance translates to **$242.2m** at SEK 10.54092 per dollar, with 98.8% insured. Klarna has a larger existing franchise and may retain a funding spread. Comparable all-in costs and deposit behavior at scale remain unverified. Klarna’s derived FY24 and FY25 operating returns on invested capital of **−2.93% and −5.94%** give no basis for the prior 11% terminal incremental return. Set \(R=r=9.60\%\) in A and B, as in the other continuing outcomes. Terminal reinvestment is \(3.50\%/9.60\%=36.46\%\) of NOPAT. Operating funding spreads and margins still follow each outcome’s own economics. [Qliro, Q3 interim report, pp. 6–7 and Note 10, p. 23](https://storage.mfn.se/a32f73cf-06a3-40c0-9029-619258f095cc/qliro-interim-report-q3-2026.pdf#page=23), [Klarna FY25 20-F, operating results and financing notes](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Riksbank, Dec. 18 exchange-rate observation](https://www.riksbank.se/sv/statistik/rantor-och-valutakurser/sok-rantor-och-valutakurser/?a=D&fs=3&s=g130-SEKUSDPMI)
- **F3, F10 and F11, cash and calculation.** The prior forecast funded other financial assets but omitted reverse-repo interest. Klarna reported $231m of repos in the $518m balance and $5m interest in nine months. The rebuild applies the existing 2.35% treasury yield to \(231/518\) of average modeled other financial assets. It retains the structured-loan economics within Fair Financing. The PowerShell rebuild also removes integer rounding from equity claim calculations and affected funding and earnings lines. The December 15 FTC stipulation says counsel already held the $16m monetary payment in dedicated escrow. The valuation opening bridge nets that restricted amount against the matched accrued operating claim, removing interest on the escrowed cash. Opening operating net assets stay at $3,586m and opening financing debt at $839m, both estimates. No second settlement expense enters P1. Court entry and transfer of the escrow balance to the FTC remain distinct from the restriction on the cash. [Klarna Q3 interim report, Notes 8, 10 and 11](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), [FTC, proposed stipulated order, § III.B, pp. 3–4](https://www.ftc.gov/system/files/ftc_gov/pdf/Klarna-StipulatedOrder.pdf#page=3)
- **F4, G · Capital Light Lending.** Klarna retains the merchant-led volume path and repeatedly places qualifying term loans with institutional buyers. The signed German program runs for 24 months from July 2026 and leaves first losses with the buyer, while Klarna earns a market-rate servicing fee. Its commitment is about **$963m** at spot, filed as €900m. The U.S. arrangement is a counterexample to assuming every sale is capital-light. Klarna had advanced $287m of senior financing under it. Affirm’s filing also documents funder redemption pressure, fixed terms and risk sharing in some deals. I assigned G **0.10** from A because broader replication has a different cause and can occur without everyday card adoption. The modeled retained Fair Financing balance moves from 24.2% of annual originations in P1 to 17.5% in P5 and 15.0% in P10, versus 23.0% in A at P10. Per point of released portfolio intensity, the forecast gives up 0.075 points of Fair Financing revenue yield and saves 0.040 points of credit cost. It adds one point of supporting finance assets per eight points released. These are judgments because purchase discounts, servicing margins and renewal terms are private. By P10 G carries $22.27bn of loans versus $28.63bn in A on the same $350.31bn of modeled GMV. **Resolved by** comparable renewals across core markets in 2028–30, with retained Fair Financing balances trending toward 15–17% of annual production and funded senior or first-loss exposure growing more slowly than sales. [Klarna Q3 interim report, Note 11, U.S. and German forward flow](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), [Affirm FY26 10-K, funding risk and forward-flow arrangements](https://investors.affirm.com/static-files/1cba8462-bfcd-40e9-9b7a-7674cb7162b8#page=121), [Banque de France, Dec. 18 daily parities, EUR/USD 1.0704](https://www.banque-france.fr/index.php/en/statistics/rates-and-prices/exchange-rates-daily-parities-2026-12-18)

### Forecast tests

The rebuild starts with the filed September balance sheet and product disclosures. It calculates volume from buyers, purchase frequency and ticket, then applies separate Pay Later, Pay in Full and Fair Financing economics. Paid memberships, ads and treasury income complete revenue. It charges processing, credit and asset funding separately from overhead, expenses recurring SBC, and normalizes financing income and loan-sale gains across the relevant cohorts. Deposits and asset-specific funding offset the assets they fund. General debt and eligible resolution debt are financing, with interest charged on opening balances. Lease costs and liabilities remain operating. Annual assets, claims and the common equity roll-forward reconcile independently. [Klarna FY25 20-F, operating results and accounting policies](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna Q3 interim report, Notes 6–15](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

P1 ends December 19, 2027. It combines 12/92 of Q4 2026 with FY27 through December 19. The Q4 anchor is $43.6bn GMV and $1.057bn revenue, the published range midpoints. The reported Q3 run rate was $36.1bn GMV, $1.009bn revenue, $21m adjusted operating income and a $53m IFRS operating loss. Q4 guidance implies $110m adjusted operating income at midpoint, which the model bridges to $47m operating income after recurring costs and financing reclassification. A’s $4.866bn calendar 2027 revenue is 18.1% above the $4.120bn FY26 guidance midpoint, supported by modeled checkout, buyer and ticket growth. B adds card use. C–E use weaker product mixes, funding or channel economics. The reported 32% U.S. November GMV increase is regional and does not supersede group guidance. [Klarna Q3 earnings release, financial highlights, reconciliation and outlook](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm), [Klarna, U.S. November Sales, release body](https://investors.klarna.com/News--Events/news/news-details/2026/Klarna-U-S--Sales-Up-32-in-November-on-Strong-Black-Friday/default.aspx)

| ID | CY27 revenue | P5 rebuilt / size | P10 rebuilt / size | Largest gap |
|---|---:|---:|---:|---:|
| A | 4,866 | 6,857 / 7,000 | 10,201 / 10,500 | 2.8% |
| B | 5,200 | 9,509 / 10,000 | 17,185 / 18,000 | 4.9% |
| C | 4,554 | 5,490 / 5,800 | 7,381 / 7,800 | 5.4% |
| D | 4,376 | 4,452 / 4,800 | 5,609 / 5,800 | 7.3% |
| E | 4,392 | 4,830 / 5,200 | 6,493 / 7,000 | 7.2% |
| G | 4,866 | 6,666 / 6,600 | 9,676 / 9,800 | 1.3% |

P3 GMV falls **1.5%–8.2%** from P2 across the continuing outcomes. Contribution margin after processing, credit and operating funding falls **9.3–13.1 percentage points**, against the observed 2024–25 transaction-margin decline of about 8 points. The older U.S. revolving-credit contraction is a more severe volume analogue and measures loan balances across the sector. It is an imperfect proxy for Klarna’s purchase flow. The 2022 expansion losses included spending Klarna subsequently cut. Today’s downside combines credit, funding and fee pressure, and makes an exit available if continued operation fails to cover its cost. In D, the P3 runoff yields $17,444.58m against $17,445.38m of prior claims and costs. Continuing is worth $411.44m at P3 before the separate legal claim, so the rebuild continues. In F, $15,171m of recoveries against $16,896m of claims leave common at zero, with unfloored value of **−$3.25 per share** after weighting the legal branches. [Klarna FY25 20-F, GMV, financial results and transaction margin](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna F-1/A, 2022 comparative financials](https://www.sec.gov/Archives/edgar/data/2003292/000162828025026990/klarnagroupplcf-1a.htm), [Federal Reserve, revolving consumer credit historical observations](https://fred.stlouisfed.org/data/REVOLSL)

B remains the largest upside exposure. The December update establishes reach, with four million program members and nearly eight million card users. The Q3 disclosure of 2.6 million paying subscribers and $43m subscription revenue is the comparable basis for monetization. Renewal rates and fully loaded contribution after rewards are still missing. B reaches 17.76% operating margin by P20 through higher financing and paid-member mix plus operating leverage, with processing costs rising and the margin falling from its P11 peak. A reaches 13.62% through more modest take rates and scale. C keeps weaker funding spreads, D concedes distribution economics, and E narrows credit approvals while shedding unprofitable volume. Those distinct causes support retaining their probabilities. [Klarna Q3 earnings release, spend-centric model and subscription results](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm), [Klarna, Dec. 10 membership release](https://investors.klarna.com/News--Events/news/news-details/2026/Klarnas-Global-Membership-Program-Reaches-4-Million-Members/default.aspx), [Klarna, Dec. 17 cashback terms](https://www.klarna.com/international/press/klarna-launches-earn-like-a-max-member-with-up-to-4x-cashback-on-december-17/)

The PriceRunner branch uses the original judgment of 65% collection and 35% nil, conditional on every operating outcome. The $403m modeled net cash in P4 derives from $1,450m gross realization times 35% retained after seller and funder participation times one minus 20.6% tax. Its success-case present value is $279m before warrant allocation. The court award and Alphabet’s provision establish gross exposure. The appeals, net entitlement and distribution timing remain uncertain. The option waterfall allocates existing strike claims separately from recurring SBC. Its largest approximation is the use of strike groups and intrinsic value with limited award-level timing data. [Stockholm District Court, July 2026 PriceRunner judgment announcement](https://www.domstol.se/stockholms-tingsratt/nyheter/2026/07/google-ska-betala-skadestand-till-pricerunner/), [Alphabet Q3 Form 10-Q, legal matters](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [Klarna Q2 interim, legal contingencies, p. 75](https://d18rn0p25nwr6d.cloudfront.net/CIK-0002003292/6ed50811-70fb-4466-ba55-86886e238dc1.pdf#page=75), [Klarna Q3 interim, Note 15](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

## Outside views

| View and date | Basis aligned to this run | Evidence test |
|---|---|---|
| Morningstar, Aug. 19, $38.30 fair value, with $31.20 and $44.50 cases in the reproduced analysis | USD NYSE ordinary share. Explicit credit stress in 2031 and a ten-year subscriber and moat thesis. Discount rate, diluted denominator and full cash-flow bridge unavailable. The $38.30 is close to this run’s B, which requires everyday adoption. | The higher value relies on sustained default placement, 15% five-year GMV growth and 7% paying penetration by year 10. Klarna confirmed major default-on integrations, but Woo documents that merchants can offer multiple providers and Stripe can choose which option to surface. Reach supports A and B. The evidence does not establish protected pricing or durable subscriber economics. [Morningstar, Aug. 19 report landing page](https://www.morningstar.com/company-reports/1495691-klarna-earnings-top-line-guidance-cut-overshadows-operationally-strong-quarter-reduce-fve-by-15), [StockVane, reproduced analysis, Fair value and Economic moat](https://www.stockvane.com/quote/klar/valuation/), [WooCommerce, Optimized Checkout Suite, payment methods](https://woocommerce.com/product-update/stripe-for-woocommerce-optimized-checkout-suite-now-available/) |
| BMO, Nov. 18, $13 target. B. Riley, Dec. 3, $14 target | Short-horizon USD NYSE ordinary-share targets. B. Riley reportedly used 25× FY27 EPS, implying $0.56. BMO’s earnings basis is unavailable. Assuming 12-month target dates, mechanical present values at the run rate are $11.95 and $12.83. The broker share counts and discount rates are unavailable. | BMO flags softer Q4 guidance and changed funding mechanics. B. Riley flags immature U.S. monetization. Klarna reported an 18% U.S. transaction margin against roughly 60% in its mature markets. The run uses the issued Q4 range and allows a slow U.S. ramp or pressure on funding and distribution. A one-year target provides limited evidence for the eventual return to common. [The Fly, BMO Nov. 18 target](https://www.tipranks.com/news/the-fly/klarna-price-target-lowered-to-13-from-14-at-bmo-capital-thefly-news), [Invezz, Dec. 3 coverage, B. Riley section](https://invezz.com/sg/news/2026/12/03/klarna-stock-why-is-jefferies-bullish-on-the-company/), [Klarna Q3 release, U.S. transaction margin and outlook](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm) |
| Bob Hammel, Oct. 12, low-margin thesis and about $20 midpoint | End-2028 exit at 11–18× 2029 adjusted operating income after SBC, plus about $1bn of assumed net cash, discounted at 10%. His $7.12bn and $11.03bn exit equities translate to $15.30–$23.70 on 386.288m shares at the run date and rate, before any changes to his cash treatment. | Thin merchant economics are plausible. Comparing headline take rates across loan terms and recognition bases is weak evidence for future fee convergence. The claimed cash uplift is not demonstrated by parent liquidity and the regulated asset/liability disclosures. His explicit multiple bridge is useful, with shorter horizon and different reinvestment treatment. [Hammel, *Buy Now, Pay Later, Profit When?*, Valuation and Thoughts on the Stock](https://bobhammel.substack.com/p/klarna-buy-now-pay-later-profit-when), [Klarna Q3 interim, balance sheet and Notes 6–12](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm) |
| Aries, Dec. 15, downside underwriting and Pagaya dispute | Qualitative view. No cash-flow basis, price, rate, share count or valuation horizon published for the argument. | The public Delaware docket confirms the suit. It does not establish an operating injunction or measurable underwriting impairment. Klarna’s interim filing gives a $100m–$200m possible aggregate range for pending matters if future obligations arise, without a case-level allocation. A separable cash loss or underwriting shutdown could not be sized from this record. [Aries, Bear case](https://www.aries.com/us/en/stocks/KLAR/analysts), [District of Delaware docket 1:26-cv-00557, complaint and motion entries](https://dockets.justia.com/docket/delaware/dedce/1%3A2026cv00557/93152), [Klarna Q3 interim, Note 10, contingent liabilities](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm) |

## Recomputed schedules

Only changed going concerns are printed. P1 revenue mix is Pay Later / Pay in Full / Fair Financing / other. Operating costs are processing / credit / asset funding / overhead including SBC and D&A. The common bridge is financing interest / tax / minority and AT1. All terminal returns are 9.60%. Conditional legal proceeds and option claims enter after the operating present values.

| ID | P1 revenue mix | P1 operating costs | P1 common bridge | Last margin | Terminal revenue / NOPAT / NI | Terminal investment / borrowing / owner CF | PV explicit / terminal / tax tail |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 2,561/172/1,423/663 | 1,231/1,207/504/1,658 | 50/29/23 | 13.62% | 10,558/1,093/906 | 398/93/601 | 1,431/3,939/0 |
| B | 2,632/209/1,581/718 | 1,291/1,265/522/1,757 | 50/40/24 | 17.76% | 32,127/4,337/3,762 | 1,581/370/2,550 | 7,861/6,685/0 |
| C | 2,455/159/1,288/617 | 1,164/1,111/499/1,577 | 57/27/23 | 8.31% | 7,639/482/342 | 176/41/207 | 482/1,356/0 |
| D | 2,355/152/1,250/591 | 1,165/1,098/478/1,509 | 56/26/23 | 5.80% | 5,805/256/135 | 93/22/64 | −216/418/35 |
| E | 2,384/161/1,216/603 | 1,152/1,064/474/1,593 | 55/26/23 | 9.67% | 6,721/494/371 | 180/42/233 | 371/1,526/0 |
| G | 2,561/172/1,423/663 | 1,231/1,207/504/1,658 | 50/29/23 | 14.94% | 10,015/1,137/985 | 415/97/667 | 2,304/4,372/0 |

Investment below is capex / D&A / working-capital investment / other reinvestment. Balance is assets / operating claims / financing debt including MREL / common equity. Minority and AT1 claims are $231m in each closing balance. Figures are independently rounded. The annual workbook retains the separate cost, interest, tax, liquidity and funding lines. [Annual calculation output](/C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261220T014837Z-e9ab/workings/03-refute-annual.csv)

| ID · P | Revenue | EBIT | Common NI | Investment inputs | Net borrowing | Owner CF | PV | Balance |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A · 1 | 4,819 | 219 | 117 | 62/90/−117/604 | 108 | −235 | −215 | 23,546/19,500/946/2,868 |
| A · 2 | 5,462 | 385 | 252 | 72/97/−101/423 | 279 | 233 | 194 | 26,335/21,991/1,225/2,887 |
| A · 3 | 5,326 | −176 | −310 | 72/93/17/84 | 346 | −45 | −34 | 26,287/21,863/1,571/2,622 |
| A · 4 | 6,141 | 348 | 180 | 84/105/−134/439 | 169 | 64 | 45 | 29,676/24,968/1,740/2,737 |
| A · 5 | 6,857 | 740 | 498 | 96/116/−119/374 | 149 | 411 | 260 | 32,722/27,780/1,888/2,823 |
| A · 6 | 7,640 | 898 | 599 | 110/127/−143/624 | 212 | 347 | 200 | 36,648/31,242/2,101/3,075 |
| A · 7 | 8,394 | 1,044 | 653 | 124/139/−138/629 | 212 | 389 | 205 | 40,526/34,643/2,313/3,339 |
| A · 8 | 9,096 | 1,180 | 743 | 138/149/−128/589 | 201 | 494 | 237 | 44,182/37,848/2,514/3,588 |
| A · 9 | 9,693 | 1,295 | 818 | 151/158/−108/507 | 175 | 601 | 263 | 47,352/40,627/2,689/3,805 |
| A · 10 | 10,201 | 1,389 | 879 | 163/166/−91/435 | 153 | 689 | 276 | 50,105/43,038/2,842/3,994 |
| B · 1 | 5,140 | 305 | 191 | 72/96/−141/845 | 159 | −330 | −301 | 24,847/20,581/998/3,037 |
| B · 2 | 6,524 | 599 | 428 | 96/116/−189/1,130 | 469 | −24 | −20 | 31,377/26,190/1,467/3,489 |
| B · 3 | 6,724 | −11 | −172 | 104/117/1/515 | 548 | −126 | −96 | 33,254/27,564/2,015/3,443 |
| B · 4 | 8,176 | 722 | 467 | 133/140/−170/1,075 | 385 | −45 | −31 | 39,927/33,340/2,401/3,955 |
| B · 5 | 9,509 | 1,332 | 897 | 162/161/−138/992 | 364 | 405 | 256 | 46,141/38,699/2,764/4,447 |
| B · 6 | 11,032 | 1,719 | 1,129 | 192/184/−189/1,274 | 439 | 475 | 274 | 53,597/45,062/3,203/5,101 |
| B · 7 | 12,638 | 2,118 | 1,406 | 225/209/−202/1,390 | 479 | 681 | 359 | 61,700/51,962/3,682/5,825 |
| B · 8 | 14,294 | 2,543 | 1,701 | 260/235/−200/1,440 | 501 | 937 | 450 | 70,137/59,134/4,183/6,589 |
| B · 9 | 15,911 | 2,971 | 1,996 | 296/260/−186/1,409 | 497 | 1,233 | 541 | 78,441/66,178/4,680/7,352 |
| B · 10 | 17,185 | 3,321 | 2,234 | 326/279/−127/1,098 | 397 | 1,613 | 645 | 84,989/71,708/5,077/7,973 |
| B · 11 | 18,502 | 3,587 | 2,412 | 350/300/−164/1,137 | 400 | 1,790 | 653 | 91,731/77,427/5,478/8,596 |
| B · 12 | 19,894 | 3,848 | 2,587 | 374/321/−182/1,231 | 432 | 1,917 | 638 | 99,031/83,625/5,909/9,266 |
| B · 13 | 21,340 | 4,114 | 2,763 | 399/344/−189/1,285 | 451 | 2,063 | 627 | 106,664/90,106/6,361/9,966 |
| B · 14 | 22,761 | 4,364 | 2,926 | 424/366/−184/1,265 | 446 | 2,234 | 619 | 114,201/96,505/6,807/10,658 |
| B · 15 | 24,183 | 4,600 | 3,079 | 448/389/−184/1,274 | 450 | 2,380 | 602 | 121,807/102,962/7,257/11,357 |
| B · 16 | 25,572 | 4,815 | 3,216 | 471/411/−178/1,248 | 443 | 2,529 | 583 | 129,282/109,307/7,700/12,045 |
| B · 17 | 26,959 | 5,016 | 3,342 | 494/433/−177/1,255 | 446 | 2,650 | 558 | 136,818/115,704/8,146/12,738 |
| B · 18 | 28,336 | 5,201 | 3,456 | 516/454/−175/1,252 | 446 | 2,764 | 531 | 144,353/122,100/8,592/13,430 |
| B · 19 | 29,694 | 5,366 | 3,555 | 538/476/−171/1,240 | 443 | 2,868 | 503 | 151,838/128,455/9,035/14,117 |
| B · 20 | 31,040 | 5,513 | 3,641 | 559/497/−169/1,236 | 443 | 2,955 | 472 | 159,317/134,805/9,478/14,803 |
| C · 1 | 4,520 | 169 | 61 | 54/84/−57/228 | 33 | −47 | −42 | 21,223/17,496/872/2,624 |
| C · 2 | 4,854 | 240 | 128 | 59/87/−47/200 | 194 | 196 | 163 | 22,501/18,648/1,065/2,557 |
| C · 3 | 4,613 | −293 | −419 | 58/80/39/−2 | 265 | −168 | −128 | 21,896/18,028/1,330/2,306 |
| C · 4 | 5,123 | 102 | −49 | 65/88/−74/239 | 91 | −100 | −69 | 23,723/19,713/1,421/2,357 |
| C · 5 | 5,490 | 341 | 176 | 71/93/−53/159 | 64 | 155 | 98 | 25,055/20,961/1,485/2,378 |
| C · 6 | 5,908 | 410 | 228 | 79/99/−69/289 | 95 | 123 | 71 | 26,828/22,534/1,580/2,483 |
| C · 7 | 6,338 | 471 | 272 | 87/105/−72/308 | 100 | 153 | 81 | 28,686/24,172/1,680/2,602 |
| C · 8 | 6,744 | 529 | 313 | 96/111/−67/286 | 94 | 203 | 97 | 30,425/25,707/1,774/2,712 |
| C · 9 | 7,056 | 569 | 334 | 103/115/−49/208 | 70 | 256 | 112 | 31,721/26,857/1,844/2,790 |
| C · 10 | 7,381 | 613 | 330 | 111/120/−51/216 | 73 | 248 | 99 | 33,073/28,053/1,917/2,872 |
| D · 1 | 4,348 | 99 | −6 | 52/81/−18/187 | 33 | −113 | −104 | 20,766/17,040/872/2,623 |
| D · 2 | 4,387 | 132 | 23 | 53/78/8/−4 | 137 | 181 | 151 | 20,893/17,188/1,008/2,465 |
| D · 3 | 3,901 | −373 | −490 | 47/68/81/−204 | 183 | −162 | −123 | 19,283/15,723/1,191/2,138 |
| D · 4 | 4,174 | −67 | −200 | 50/71/−37/116 | 51 | −206 | −143 | 20,395/16,777/1,243/2,144 |
| D · 5 | 4,452 | 124 | −15 | 53/75/−43/160 | 64 | −46 | −29 | 21,726/18,012/1,307/2,175 |
| D · 6 | 4,772 | 176 | 29 | 59/80/−58/262 | 87 | −68 | −39 | 23,363/19,467/1,393/2,272 |
| D · 7 | 5,017 | 216 | 60 | 64/83/−46/207 | 68 | −14 | −8 | 24,655/20,617/1,461/2,346 |
| D · 8 | 5,239 | 254 | 90 | 69/86/−42/187 | 62 | 24 | 11 | 25,849/21,681/1,524/2,412 |
| D · 9 | 5,438 | 291 | 120 | 74/89/−37/167 | 57 | 62 | 27 | 26,936/22,654/1,580/2,471 |
| D · 10 | 5,609 | 325 | 148 | 78/91/−32/143 | 49 | 100 | 40 | 27,894/23,514/1,630/2,519 |
| E · 1 | 4,364 | 81 | −23 | 61/81/−30/142 | 21 | −93 | −85 | 20,439/16,762/860/2,586 |
| E · 2 | 4,525 | 141 | 34 | 64/81/−21/48 | 143 | 167 | 139 | 20,835/17,147/1,003/2,454 |
| E · 3 | 4,112 | −343 | −459 | 60/72/66/−185 | 187 | −139 | −106 | 19,336/15,780/1,191/2,134 |
| E · 4 | 4,515 | 9 | −124 | 67/77/−65/151 | 60 | −139 | −97 | 20,628/16,997/1,250/2,150 |
| E · 5 | 4,830 | 238 | 97 | 72/82/−55/115 | 47 | 94 | 59 | 21,687/18,005/1,298/2,154 |
| E · 6 | 5,193 | 318 | 165 | 78/87/−64/243 | 81 | 76 | 44 | 23,235/19,382/1,379/2,243 |
| E · 7 | 5,565 | 398 | 227 | 83/92/−64/257 | 85 | 128 | 67 | 24,844/20,807/1,464/2,342 |
| E · 8 | 5,915 | 479 | 288 | 89/97/−59/236 | 79 | 199 | 96 | 26,352/22,147/1,543/2,431 |
| E · 9 | 6,218 | 555 | 346 | 93/102/−50/197 | 67 | 275 | 120 | 27,645/23,301/1,611/2,502 |
| E · 10 | 6,493 | 628 | 392 | 97/106/−44/172 | 60 | 333 | 133 | 28,806/24,343/1,671/2,561 |
| G · 1 | 4,819 | 219 | 117 | 62/90/−117/604 | 108 | −235 | −215 | 23,546/19,500/946/2,868 |
| G · 2 | 5,448 | 401 | 266 | 72/97/−101/293 | 242 | 341 | 284 | 25,642/21,428/1,189/2,794 |
| G · 3 | 5,268 | −150 | −282 | 71/92/17/−79 | 279 | 80 | 60 | 24,757/20,626/1,467/2,432 |
| G · 4 | 6,028 | 386 | 217 | 83/103/−134/216 | 86 | 241 | 167 | 26,883/22,690/1,553/2,409 |
| G · 5 | 6,666 | 784 | 546 | 93/112/−119/114 | 50 | 619 | 392 | 28,400/24,232/1,602/2,335 |
| G · 6 | 7,372 | 936 | 633 | 106/123/−143/431 | 140 | 501 | 289 | 31,223/26,783/1,743/2,467 |
| G · 7 | 8,066 | 1,086 | 703 | 119/133/−138/435 | 140 | 560 | 295 | 33,995/29,272/1,883/2,610 |
| G · 8 | 8,704 | 1,227 | 801 | 132/143/−128/383 | 124 | 680 | 326 | 36,470/31,501/2,006/2,731 |
| G · 9 | 9,235 | 1,346 | 883 | 144/151/−108/298 | 96 | 796 | 349 | 38,436/33,284/2,103/2,818 |
| G · 10 | 9,676 | 1,446 | 951 | 155/157/−91/225 | 73 | 893 | 357 | 39,966/34,683/2,176/2,877 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| The card gains habitual spending and renewals | Checkout remains the main source of purchase frequency | Paying subscriptions and recognized fees rose in Q3. [Klarna Q3 earnings release, spend-centric model](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm) | B |
| Rewards acquire accounts without lasting spend | Sign-ups predict profitable repeat use | Klarna advertised higher rewards in December and has yet to publish comparable paid retention cohorts. [Klarna, December cashback release](https://www.klarna.com/international/press/klarna-launches-earn-like-a-max-member-with-up-to-4x-cashback-on-december-17/) | F5. A captures ordinary monetization without the card breakthrough. |
| Repeat loan sales separate distribution from portfolio capital | Retained balances grow with loan volumes | The signed German deal transfers first loss and pays a servicing fee. [Klarna Q3 interim, Note 11](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm) | F4, G |
| Loan buyers pull back as depositors reprice | Available funding survives a joint labor and credit shock | Affirm reports investor liquidity and renewal risks. [Affirm FY26 10-K, liquidity and funding risk factors](https://investors.affirm.com/static-files/1cba8462-bfcd-40e9-9b7a-7674cb7162b8) | C if funding stays open at higher cost. F if markets close and common is impaired. |
| Rivals match insured funding for checkout credit | Deposits protect incremental returns | Qliro already raises insured funding in two relevant markets. [Qliro Q3 interim, Note 10](https://storage.mfn.se/a32f73cf-06a3-40c0-9029-619258f095cc/qliro-interim-report-q3-2026.pdf#page=23) | F2, C |
| Large gateways control routing and take a larger fee | Merchant selection confers lasting checkout control | Woo’s checkout supports competing providers through the same distribution channel. [WooPayments, BNPL documentation](https://woocommerce.com/document/woopayments/payment-methods/buy-now-pay-later/) | D |
| Rules constrain approvals, fees or refunds | Longer credit maintains the same yield opportunity | Active rules address affordability and disclosures. [FCA PS26/1, final rules](https://www.fca.org.uk/publications/policy-statements/ps26-1-regulation-deferred-payment-credit), [EU Directive 2023/2225, Arts. 18 and 48](https://eur-lex.europa.eu/eli/dir/2023/2225/oj/eng) | E |
| Large legal proceeds reach common, or creditors absorb them | Gross recovery reliably passes through to ordinary shares | Award and appeals are documented, net entitlement remains uncertain. [Stockholm District Court, judgment announcement](https://www.domstol.se/stockholms-tingsratt/nyheter/2026/07/google-ska-betala-skadestand-till-pricerunner/), [Alphabet Q3 10-Q, legal matters](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) | Conditional legal branches, F8 |

## Findings

Effects are sequential and use unrounded outcome values.

| ID | Type | Finding and source | Disposition | Signed effect per share |
|---|---|---|---|---:|
| F1 | Assumption | Add the standalone combined CET1 buffer above risk-weighted MREL. [Swedish Debt Office, Q3 compliance pp. 9–10](https://www.riksgalden.se/contentassets/b5ee6490e7f945139d2aeb50ec39749b/mrel-report-q3-2026.pdf#page=10), [Klarna Bank, Q3 capital p. 1](https://s205.q4cdn.com/644747736/files/doc_earnings/2026/q3/supplemental-info/Q3-26-Klarna-Group-plc-Capital-Adequacy-Eng.pdf#page=1) | Confirmed | +0.40660 |
| F2 | Assumption | Competing insured deposits undercut the case for 11% terminal \(R\). [Qliro Q3 interim, Note 10](https://storage.mfn.se/a32f73cf-06a3-40c0-9029-619258f095cc/qliro-interim-report-q3-2026.pdf#page=23) | Confirmed | −0.54833 |
| F3 | Calculation error | Recurring reverse repos were funded without forecast interest. [Klarna Q3 interim, Note 8](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm) | Confirmed | +0.24099 |
| F4 | Assumption | Add the distinct renewal and replication path for nonrecourse loan sales. [Klarna Q3 interim, Note 11](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm) | Confirmed | +0.33818 |
| F5 | Assumption | Higher membership reach is established. Paid retention and contribution after rewards remain unverified. [Klarna, Dec. 10 membership release](https://investors.klarna.com/News--Events/news/news-details/2026/Klarnas-Global-Membership-Program-Reaches-4-Million-Members/default.aspx) | Partly confirmed | |
| F6 | Assumption | Apple Upgrade adds a channel, with insufficient disclosed net economics for a separate outcome. [Klarna, Apple Upgrade investor message](https://investors.klarna.com/News--Events/news/news-details/2026/A-Message-To-Investors-The-Apple-Upgrade-Partnership-2026-bTI_m8IbFs/default.aspx) | Rejected | |
| F7 | Assumption | U.S. November growth alone does not justify raising the group Q4 or P1 assumptions. [Klarna Q3 release, outlook](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm), [Klarna, November U.S. sales release](https://investors.klarna.com/News--Events/news/news-details/2026/Klarna-U-S--Sales-Up-32-in-November-on-Strong-Black-Friday/default.aspx) | Rejected | |
| F8 | Assumption | The court award and the defendant’s provision do not establish higher net proceeds to Klarna common. [Stockholm District Court](https://www.domstol.se/stockholms-tingsratt/nyheter/2026/07/google-ska-betala-skadestand-till-pricerunner/), [Alphabet Q3 10-Q, legal matters](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) | Rejected | |
| F9 | Calculation error | Terminal investment follows the required marginal-return convention. D’s continued operation exceeds its runoff value. [PowerShell diagnostics](/C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261220T014837Z-e9ab/workings/03-refute-diagnostics.ps1) | Rejected | |
| F10 | Calculation error | Integer overloads rounded amounts stated in millions before later calculations. [PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261220T014837Z-e9ab/workings/03-refute-dcf.ps1) | Confirmed | +0.00022 |
| F11 | Assumption | The FTC stipulation identifies $16m as already restricted in escrow before the cutoff. [FTC proposed order, § III.B](https://www.ftc.gov/system/files/ftc_gov/pdf/Klarna-StipulatedOrder.pdf#page=3) | Confirmed | −0.00029 |
| F12 | Outside discrepancy | Morningstar’s reproduced report discloses useful drivers but an incomplete DCF. Merchant reach is supported, durable exclusivity is unverified. [Morningstar analysis reproduced by StockVane](https://www.stockvane.com/quote/klar/valuation/), [WooPayments, BNPL documentation](https://woocommerce.com/document/woopayments/payment-methods/buy-now-pay-later/) | Partly confirmed | |
| F13 | Outside discrepancy | BMO and B. Riley press summaries have incomplete valuation inputs. The softer guidance interpretation and U.S. margin gap are testable within existing outcomes. [The Fly, BMO target](https://www.tipranks.com/news/the-fly/klarna-price-target-lowered-to-13-from-14-at-bmo-capital-thefly-news), [Invezz, B. Riley coverage](https://invezz.com/sg/news/2026/12/03/klarna-stock-why-is-jefferies-bullish-on-the-company/), [Klarna Q3 release](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm) | Partly confirmed | |
| F14 | Outside discrepancy | Hammel’s multiple bridge is explicit. The corporate cash add-on has weak support from the disclosed operating balance sheet. [Hammel, Valuation](https://bobhammel.substack.com/p/klarna-buy-now-pay-later-profit-when), [Klarna Q3 interim, balance sheet and Notes 8–12](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm) | Partly confirmed | |
| F15 | Outside discrepancy | Aries identifies real litigation with limited valuation detail. The public record does not establish an operating restriction or an attributable loss. [Aries, Bear case](https://www.aries.com/us/en/stocks/KLAR/analysts), [District of Delaware docket](https://dockets.justia.com/docket/delaware/dedce/1%3A2026cv00557/93152) | Partly confirmed | |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| A | 14.52 | 14.37 |
| B | 37.64 | 37.94 |
| C | 4.88 | 5.23 |
| D | 0.81 | 1.08 |
| E | 5.08 | 5.38 |
| F | 0.00 | 0.00 |
| G | — | 17.75 |

## Consensus

MarketScreener’s NYSE snapshot at the December 18 close gives CY27 and CY28 revenue of $4,779m and $5,511m and net income of $190.4m and $365.8m. The rebase adds 12/92 of the prior Q4 and removes 12/92 of the current Q4. It uses published Q4 revenue and earnings estimates through 2027 and derives Q4 2028 as the annual estimate less the three published quarterly estimates. Quarterly and annual panels may cover different contributors. EPS divides rebased net income by 386.288m shares. The published consensus line does not verify each broker’s treatment of minority interests, SBC or adjustments. The weighted model gives F zero revenue and income in this comparison because F is a recovery calculation with no earnings schedule. [MarketScreener, Projected Income Statement, annual and quarterly panels](https://www.marketscreener.com/quote/stock/KLARNA-GROUP-PLC-194892731/finances/)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Consensus, rebased | 4,746.5 | 183.8 | 0.48 |
| P1 | Weighted model | 4,697.3 | 108.2 | 0.28 |
| P1 | A, most likely | 4,819.1 | 116.9 | 0.30 |
| P2 | Consensus, rebased | 5,474.0 | 357.7 | 0.93 |
| P2 | Weighted model | 5,390.0 | 244.2 | 0.63 |
| P2 | A, most likely | 5,461.9 | 251.8 | 0.65 |

Weighted sales are within 2% of consensus, while common income is lower by $76m in P1 and $114m in P2. A shows almost the same earnings gap despite higher sales than consensus in P1. The modeled gap is in margins and the common-income bridge. The rebuild keeps recurring SBC, financing interest, local taxes and minority or AT1 claims, and carries operating losses in D and E in P1. The consensus detail is too sparse to assign the difference to specific broker cost lines. [MarketScreener, projected operating income, pretax income and net income rows](https://www.marketscreener.com/quote/stock/KLARNA-GROUP-PLC-194892731/finances/)

## Sensitivities

The rate cases move \(R\) with \(r\). The peak-ratio case begins in P11 for B and P10 for the other continuing outcomes. F remains zero across the tested recoveries.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | 17.05 | 12.29 | 11.96 | 14.37 |
| B | 46.71 | 31.32 | 32.17 | 40.48 |
| C | 6.08 | 4.54 | 4.15 | 5.23 |
| D | 1.25 | 0.92 | 0.49 | 1.08 |
| E | 6.36 | 4.60 | 4.39 | 5.38 |
| F | 0.00 | 0.00 | 0.00 | 0.00 |
| G | 20.87 | 15.33 | 15.55 | 17.75 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.45 → 0.45 | 14.52025 → 14.81369 |
| F1 | B | 0.25 → 0.25 | 37.63707 → 38.54597 |
| F1 | C | 0.15 → 0.15 | 4.87810 → 5.07484 |
| F1 | D | 0.10 → 0.10 | 0.80859 → 0.93712 |
| F1 | E | 0.03 → 0.03 | 5.08261 → 5.24829 |
| F2 | A | 0.45 → 0.45 | 14.81369 → 14.16132 |
| F2 | B | 0.25 → 0.25 | 38.54597 → 37.52691 |
| F3 | A | 0.45 → 0.45 | 14.16132 → 14.37269 |
| F3 | B | 0.25 → 0.25 | 37.52691 → 37.94457 |
| F3 | C | 0.15 → 0.15 | 5.07484 → 5.22758 |
| F3 | D | 0.10 → 0.10 | 0.93712 → 1.08300 |
| F3 | E | 0.03 → 0.03 | 5.24829 → 5.38031 |
| F4 | A | 0.45 → 0.35 | 14.37269 → 14.37269 |
| F4 | G | 0.00 → 0.10 | — → 17.75450 |
| F10 | A | 0.35 → 0.35 | 14.37269 → 14.37259 |
| F10 | B | 0.25 → 0.25 | 37.94457 → 37.94508 |
| F10 | C | 0.15 → 0.15 | 5.22758 → 5.22834 |
| F10 | D | 0.10 → 0.10 | 1.08300 → 1.08356 |
| F10 | E | 0.03 → 0.03 | 5.38031 → 5.38101 |
| F10 | G | 0.10 → 0.10 | 17.75450 → 17.75387 |
| F11 | A | 0.35 → 0.35 | 14.37259 → 14.37230 |
| F11 | B | 0.25 → 0.25 | 37.94508 → 37.94481 |
| F11 | C | 0.15 → 0.15 | 5.22834 → 5.22800 |
| F11 | D | 0.10 → 0.10 | 1.08356 → 1.08321 |
| F11 | E | 0.03 → 0.03 | 5.38101 → 5.38067 |
| F11 | G | 0.10 → 0.10 | 17.75387 → 17.75358 |

**Weighted fair value is $17.34 per share.** The displayed probabilities sum to 1.00 and the displayed outcome values give $17.3434 before rounding. Full-precision path values give $17.345806, a difference of $0.0024 per share that crosses a rounding boundary. The headline follows the printed table and JSON.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Merchant Led Growth | 0.35 | 14.37 |
| B | Everyday Card Adoption | 0.25 | 37.94 |
| C | Deposit Advantage Erodes | 0.15 | 5.23 |
| D | Gatekeeper Capture | 0.10 | 1.08 |
| E | Credit Rule Reset | 0.03 | 5.38 |
| F | Funding Led Resolution | 0.02 | 0.00 |
| G | Capital Light Lending | 0.10 | 17.75 |

```json
[
  {"name": "Merchant Led Growth", "probability": 0.35, "fair_value": 14.37},
  {"name": "Everyday Card Adoption", "probability": 0.25, "fair_value": 37.94},
  {"name": "Deposit Advantage Erodes", "probability": 0.15, "fair_value": 5.23},
  {"name": "Gatekeeper Capture", "probability": 0.10, "fair_value": 1.08},
  {"name": "Credit Rule Reset", "probability": 0.03, "fair_value": 5.38},
  {"name": "Funding Led Resolution", "probability": 0.02, "fair_value": 0.00},
  {"name": "Capital Light Lending", "probability": 0.10, "fair_value": 17.75}
]
```