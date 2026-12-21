# Bath & Body Works | Refutation | December 19, 2026

**Revised probability-weighted fair value is $30.37 per NYSE BBWI common share, down from $34.39.** The largest correction is the interest cost of debt issued after period 10. The revised model also carries the interest-deduction limit into the terminal years, requires more reinvestment in the two recovery cases, and assigns 5% to a completed strategic sale.

The valuation uses **198.824759 million estimated diluted shares**, **$376.93 million of estimated excess assets**, \(g=2.50\%\), and \(L=3{,}391/2{,}184=155.265567765568\%\). The equity discount rate remains \(r=0.0498+0.0462=0.0960\), using the December 18 Treasury 10-year nominal par yield and Damodaran’s December 1 implied U.S. premium, trailing 12 months with adjusted payout. Amounts are U.S. dollars in millions except per-share figures and where stated. All sources were retrieved December 19, 2026. Filed figures are sourced, model arithmetic is derived, and scenario probabilities and unreported commercial terms are judgments. [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 18, 10-year column](https://home.treasury.gov/), [Damodaran, Equity Risk Premiums, December 1 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), [BBWI Q3 FY2026 Form 10-Q, cover, balance sheet and Notes 3 and 7](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

## Challenge and corrections

I wrote the failure stories before searching and recorded F1–F7 before reading outside valuations. I rebuilt revenue from store space, traffic and basket, direct orders and ticket, and partner doors and invoice receipts. I rebuilt merchandise, occupancy, selling, marketing and G&A costs from their drivers, then rolled working capital, PP&E, financing principal, tax and common equity. With the original valuation rules, the separate calculation reproduced all five published outcomes to the cent. [Pre-search futures](03-refute-pre-search.md), [Independent findings](03-refute-own-findings.md), [PowerShell rebuild](03-refute-rebuild.ps1).

**F1 and F2. Terminal debt and taxes.** The original P11 net borrowing grew closing debt by 5.91%, 7.28%, 4.31% and 5.14% in A through D, respectively. The original perpetuity nevertheless grew owner cash flow at 2.50% from that first terminal cash flow, including an interest charge based on the lower opening debt. I retained the prescribed P11 investment and \(L\), added each year’s net borrowing to principal, and charged the modeled rate on the resulting opening balance in the following year. I also continued the annual model’s §163(j) calculation and rolled forward unused interest and loss deductions. The limit already binds in P11 in C and D under the original terminal inputs. The correction is the P11 Gordon value plus the discounted differences between its implied cash flows and the rolled cash flows in each subsequent year. The script sums 550 terminal years, which is sufficient for the displayed precision. The domestic adjusted-taxable-income proxy is still a judgment. The ABL agreement limits advances against eligible collateral and expires in May 2030. The base case’s borrowing beyond that agreement remains a financing assumption, with zero incremental borrowing tested below. [BBWI May 2025 revolving credit agreement, Borrowing Base, maturity definition and §5.18](https://www.sec.gov/Archives/edgar/data/701985/000095010325006354/dp229149_ex1001.htm), [IRS Instructions for Form 8990, adjusted taxable income and business-interest carryforwards](https://www.irs.gov/instructions/i8990).

**F3. Replenishment and marginal returns.** Beauty Park’s co-location and quick manufacturing reorders support an operating advantage in A–C through the forecast. The issuer’s four-week claim concerns quick reorders, and the program’s reported 12% figure relates to the fast-reorder subset. Alene sells contract manufacturing and packing to other brands and operates outside Ohio as well. Interparfums’ third-party fillers and rapid shipment of stocked goods show another supply model, with no equivalent manufacturing lead time disclosed. BBWI’s 32.60% recent return on seasonal net operating capital, 22.0% trailing return on gross selected operating assets, and the 21.70% specialty-retail benchmark measure returns on deployed capital. They do not establish returns on new BBWI capital after year 10. I use \(R=r\) in A and B, increasing terminal reinvestment from 17.24% to 26.04% of NOPAT. The four operating margins remain the cost-build outputs. D still requires a material loss of existing replenishment capability and carries the cost of replacement and inventory buffers. [BBWI Beauty Park investor presentation, slide 6](https://investors.bbwinc.com/static-files/bc20dc26-914d-459d-a435-fa0f122db5c0#page=8), [Alene, About Us, operations and facilities](https://www.alene.com/about-us), [Interparfums FY2025 Form 10-K, Item 1, Manufacturing and Distribution](https://www.sec.gov/Archives/edgar/data/822663/000175392626000464/ipar-20251231.htm), [Damodaran, Return on Capital by Sector, U.S. Specialty Retail](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html).

**F4 and F5. Cutoff and first-period check.** FY2027 ends January 29, 2028, leaving 41 days after P1 ends. The prior capex and D&A split used 42 days. The corrected split leaves the holiday sales and EBIT allocations intact. November guidance implies $2,621.85 million of FY2026 Q4 sales and $456.20 million of adjusted operating profit at the midpoint. The December 19 cutoff leaves $948.47 million and $155.11 million, respectively, in the FY2026 piece of P1. Q3 reported $1,577 million of sales, down 1%, and $108 million of EBIT, a 6.8% margin. A and B assume full-fiscal FY2027 growth of 2.2% and 4.5% as store productivity and distribution improve. C and D incorporate weaker sales or margins. These are judgments after the guided holiday quarter. The December cash bridge includes the declared dividend and an estimated $100.74 million working-capital release before valuation. The November buyback authorization establishes capacity. The December Form 4 reports 3,399 shares withheld for taxes. Neither supplies the aggregate December share or cash ledger. No material issuer update after the valuation cutoff was available on the valuation date. [BBWI FY2025 Form 10-K, Note 1, fiscal year](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), [BBWI Q3 FY2026 presentation, pp. 26–28 and 38](https://investors.bbwinc.com/static-files/931530e7-e71b-43ed-a88a-e2eba9e06905#page=26), [BBWI Q3 FY2026 Form 10-Q, Item 2, liquidity and operating results](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm), [Maly Bernstein Form 4, Table I and footnote 1](https://www.sec.gov/Archives/edgar/data/701985/000122520826009658/xslF345X06/doc4.xml), [BBWI SEC filing index](https://investors.bbwinc.com/financial-reporting/sec-filings/).

**F6 and F7. Size and scenario boundaries.** Rebuilt P5/P10 revenue versus research is A $7.754B/$9.532B versus $7.7B/$9.3B, B $8.801B/$12.717B versus $9.2B/$13.2B, C $5.707B/$6.218B versus $5.8B/$6.2B, and D $6.783B/$8.061B versus $6.6B/$7.6B. The largest gap is 6.1%, within the 25% review threshold. In B, 1,575 mature Ulta doors are physically plausible against 1,553 U.S. stores already open, but $390,000 per door at roughly $10.60 per equivalent unit requires about 100 units per door per day. Current evidence establishes distribution and leaves repeat economics unresolved. The 20% weight makes that hurdle conditional on a successful breakout. P3 sales fall 8.4%–8.6% in A–D, with 9.3–10.3 points of margin compression. C reflects customer migration and fleet contraction, D a failure of the supplier network, and E withdrawal of financing after operating mitigations. The separate rebuild of E gives $1,805 million available against $3,617 million of claims, or **−$6.32 per share** in present value before the equity floor. [Ulta Q3 FY2026 Form 10-Q, Note 1, store count](https://www.sec.gov/Archives/edgar/data/1403568/000110465926134326/ulta-20261031x10q.htm), [BBWI Ulta launch release, June 23, rollout and assortment](https://www.globenewswire.com/news-release/2026/06/23/3315997/0/en/Bath-Body-Works-Expands-Reach-with-Nationwide-Launch-at-Ulta-Beauty.html), [Limited Brands FY2009 Form 10-K, Item 7 and Note 21](https://www.sec.gov/Archives/edgar/data/701985/000119312510068571/d10k.htm), [Pier 1 Form 8-K, Item 1.03, confirmed plan](https://www.sec.gov/Archives/edgar/data/278130/000156459020046418/pir-8k_20201009.htm).

## Outside views

- **Morningstar, December 2026.** The $52 estimate uses an 8% WACC and projects 34% average ROIC excluding goodwill over the next decade. It assumes 2.5% annual sales growth and 7% international growth. This run discounts equity cash flow and fixes the share count. Morningstar’s public note gives no comparable share or net-debt bridge. BBWI’s new storefronts and product program support the operating case. The original sources provide less evidence of incremental returns after year 10. A and B already model the turnaround mechanisms. [Morningstar, Equity Best Ideas, p. 9](https://arc2.morningstar.com.au/Document/Preview/291920#page=9), [BBWI Q3 FY2026 presentation, Consumer First Formula](https://investors.bbwinc.com/static-files/931530e7-e71b-43ed-a88a-e2eba9e06905).
- **JPMorgan, December 7, reported by Benzinga.** The $16 target accompanies FY2027 EPS of $2.43 and an 11.6% operating margin. This is a short-horizon price target, with no published share bridge, discount rate or cash-flow schedule in the account. The proprietary promotion tracker was unavailable. BBWI’s own $9.95 Candle Day release and Q3 sell-through weakness verify the risk of promotion pressure. C captures a persistent version and A/B allow for near-term promotion pressure. [Benzinga, JPMorgan Turns Cautious on Fiscal 2027 Outlook](https://www.benzinga.com/analyst-stock-ratings/downgrades/26/12/63932089/bath-body-works-stock-slides-as-analyst-cuts-earnings-forecast), [BBWI Candle Day release, December 2, offer terms](https://www.globenewswire.com/news-release/2026/12/02/3413849/0/en/bath-body-works-celebrates-15-years-of-candle-day-with-50-new-and-returning-fragrances.html).
- **MCH Analysis, November 28 appendix.** Its five-year enterprise DCF gives $16.73 using 8.5% WACC and an 8× exit FCF multiple. Its own Gordon cross-check gives $40.54. The 206 million share base is older, and its $3.89 billion July net-debt estimate has an unresolved lease adjustment. The October 10-Q gives $3.382 billion of note principal and $318 million of cash, or $3.064 billion net before leases. The shorter horizon, exit convention and debt bridge account for material differences. [MCH Analysis, Model Appendix and Inputs, Sources & Confidence](https://www.mchanalysis.com/research/bbwi-research-2026.html), [BBWI Q3 FY2026 Form 10-Q, balance sheet and Note 7](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).
- **Grassfield Capital, October 2.** The $46 target is a 2028 price based on 12× $3.83 EPS, with dividends included in the return calculation. It gives no DCF rate or December share bridge. Its $650 million FY2026 free cash flow input matches the August outlook. November’s issuer outlook is $600 million. The store and assortment mechanism is already in A. [Grassfield Capital, Valuation and Key Risks](https://grassfieldcapital.substack.com/p/bath-and-body-works-is-too-cheap), [BBWI Q3 FY2026 presentation, p. 27, current and prior guidance](https://investors.bbwinc.com/static-files/931530e7-e71b-43ed-a88a-e2eba9e06905#page=27).

**F11 adds Strategic Sale.** FrontierPicks led to Barington’s November 12 Form 13F, which confirms 1.1 million shares as of September 30, about 0.56% of the run’s share count. Barington posted the September 10 reporting on its push for a sale. In 2019 the same corporate issuer appointed Barington special adviser on strategy and board composition. That history supports a route to board consideration. The public filings reviewed supply no bidder, signed agreement or board-authorized sale process, so I assign 5%, transferred from A, the operating path used until closing. [FrontierPicks, BBWI dossier, research through October 30](https://frontierpicks.com/dossiers/BBWI/), [Barington Companies Management Form 13F, information table, CUSIP 070830104](https://www.sec.gov/Archives/edgar/data/887762/000088776226000011/0000887762-26-000011.txt), [Barington Capital Group, Recent News, September 10 entry](https://www.barington.com/news), [L Brands April 2019 Form 8-K, Item 1.01 and Exhibit 10.1 §2](https://investors.bbwinc.com/static-files/cdcb355f-0f18-42c8-b55d-86ca60a29e0e#page=2).

- **Operating path.** BBWI follows A for two periods. A funded buyer takes control at P2 end, before the modeled P3 downturn, which remains in the operating business the buyer acquires. Common receives the sale proceeds and the modeled pre-close owner cash flows. I use 7.75× P2 EBITDA and a 1.5% enterprise-value allowance for fees and potential refinancing premiums, both judgments. Jarden paid $1.75 billion for Yankee Candle against $205 million of adjusted EBITDA, or 8.54× before any earnout. Yankee Candle’s 23.8% adjusted EBITDA margin exceeded BBWI’s modeled P2 16.4%. BBWI’s ABL treats a change in control as a default event, and the 2030 notes carry a conditional repurchase offer. Closing debt is deducted at principal and the deal assumes required repayment, refinancing or lender consent. [Jarden September 2013 Form 8-K, Exhibit 99.1, price and EBITDA reconciliation](https://www.sec.gov/Archives/edgar/data/895655/000119312513354771/d591320dex991.htm), [BBWI ABL, Change in Control definition and §7.01(h)](https://www.sec.gov/Archives/edgar/data/701985/000095010325006354/dp229149_ex1001.htm), [L Brands 2030 note indenture, Change of Control Offer](https://investors.bbwinc.com/node/7306/html).
- **Resolved by.** A funded acquisition closes by December 19, 2028, after the required approvals and financing conditions. A prior distressed exchange or creditor-controlled sale belongs to E. If the deadline passes without a funded closing, the operating and financing paths determine the outcome.

## Revised schedules

All periods end December 19. `WC investment` is the change in operating working capital. Figures are rounded for display. F shares A’s first two rows. E’s original schedule is unchanged.

### A. Core Fleet Repair

| P | Sales | EBIT | Interest / tax / common NI | Capex / D&A / WC investment | Net borrowing | Closing debt | Owner flow / PV |
|---:|---:|---:|---|---|---:|---:|---|
| 1 | 7,213 | 791 | 230 / 141 / 419 | 246 / 247 / 15 | 23 | 3,427 | 427 / 390 |
| 2 | 7,579 | 991 | 232 / 192 / 567 | 273 / 250 / 12 | 54 | 3,481 | 586 / 488 |
| 3 | 6,932 | 241 | 239 / 21 / −19 | 187 / 236 / 150 | 158 | 3,639 | 37 / 28 |
| 4 | 7,221 | 562 | 260 / 86 / 215 | 238 / 246 / −81 | −137 | 3,502 | 166 / 115 |
| 5 | 7,754 | 893 | 258 / 152 / 483 | 302 / 256 / −46 | 1 | 3,502 | 483 / 305 |
| 6 | 8,170 | 1,093 | 258 / 194 / 642 | 351 / 261 / −23 | 104 | 3,606 | 678 / 391 |
| 7 | 8,573 | 1,242 | 262 / 252 / 728 | 394 / 266 / 0 | 200 | 3,806 | 799 / 421 |
| 8 | 8,948 | 1,315 | 276 / 267 / 771 | 429 / 268 / 0 | 250 | 4,056 | 860 / 413 |
| 9 | 9,250 | 1,332 | 294 / 267 / 771 | 444 / 278 / 4 | 265 | 4,322 | 866 / 379 |
| 10 | 9,532 | 1,335 | 313 / 263 / 759 | 467 / 286 / 5 | 288 | 4,610 | 862 / 345 |

### B. Partner Distribution Breakout

| P | Sales | EBIT | Interest / tax / common NI | Capex / D&A / WC investment | Net borrowing | Closing debt | Owner flow / PV |
|---:|---:|---:|---|---|---:|---:|---|
| 1 | 7,357 | 820 | 230 / 151 / 439 | 265 / 252 / 57 | 109 | 3,513 | 478 / 436 |
| 2 | 7,992 | 1,091 | 237 / 220 / 633 | 336 / 264 / 52 | 193 | 3,705 | 702 / 584 |
| 3 | 7,318 | 247 | 254 / 21 / −28 | 249 / 249 / 160 | 249 | 3,954 | 60 / 46 |
| 4 | 7,827 | 691 | 279 / 112 / 299 | 321 / 258 / −49 | 21 | 3,975 | 307 / 213 |
| 5 | 8,801 | 1,154 | 284 / 205 / 664 | 387 / 282 / −15 | 140 | 4,115 | 714 / 451 |
| 6 | 9,724 | 1,439 | 290 / 292 / 857 | 447 / 301 / 20 | 257 | 4,372 | 948 / 547 |
| 7 | 10,616 | 1,671 | 308 / 356 / 1,007 | 499 / 318 / 18 | 308 | 4,680 | 1,116 / 588 |
| 8 | 11,476 | 1,866 | 325 / 402 / 1,138 | 539 / 333 / 30 | 367 | 5,048 | 1,269 / 610 |
| 9 | 12,213 | 2,000 | 350 / 431 / 1,219 | 574 / 354 / 17 | 367 | 5,415 | 1,349 / 591 |
| 10 | 12,717 | 2,079 | 376 / 445 / 1,258 | 598 / 369 / 15 | 379 | 5,794 | 1,393 / 557 |

### C. Customer Migration

| P | Sales | EBIT | Interest / tax / common NI | Capex / D&A / WC investment | Net borrowing | Closing debt | Owner flow / PV |
|---:|---:|---:|---|---|---:|---:|---|
| 1 | 6,906 | 616 | 230 / 96 / 289 | 217 / 242 / 61 | 56 | 3,460 | 309 / 282 |
| 2 | 6,730 | 487 | 234 / 70 / 182 | 175 / 236 / 39 | −34 | 3,426 | 170 / 142 |
| 3 | 6,161 | −124 | 238 / 0 / −363 | 129 / 228 / 148 | 77 | 3,503 | −336 / −255 |
| 4 | 5,798 | 84 | 268 / 0 / −185 | 139 / 215 / −95 | −264 | 3,239 | −279 / −193 |
| 5 | 5,707 | 239 | 271 / 5 / −38 | 171 / 200 / −78 | −165 | 3,074 | −97 / −61 |
| 6 | 5,735 | 346 | 257 / 35 / 54 | 201 / 189 / −38 | −41 | 3,033 | 39 / 23 |
| 7 | 5,796 | 403 | 248 / 59 / 97 | 232 / 185 / −7 | 61 | 3,094 | 118 / 62 |
| 8 | 5,918 | 446 | 250 / 68 / 129 | 260 / 178 / 3 | 134 | 3,228 | 176 / 85 |
| 9 | 6,065 | 475 | 260 / 73 / 142 | 279 / 182 / 5 | 158 | 3,386 | 198 / 87 |
| 10 | 6,218 | 496 | 273 / 76 / 147 | 286 / 187 / 5 | 162 | 3,548 | 205 / 82 |

### D. Supplier Network Fracture

| P | Sales | EBIT | Interest / tax / common NI | Capex / D&A / WC investment | Net borrowing | Closing debt | Owner flow / PV |
|---:|---:|---:|---|---|---:|---:|---|
| 1 | 7,085 | 681 | 230 / 113 / 338 | 242 / 249 / 91 | 132 | 3,536 | 384 / 351 |
| 2 | 7,169 | 634 | 239 / 99 / 296 | 258 / 244 / 58 | 112 | 3,647 | 336 / 280 |
| 3 | 6,556 | −34 | 254 / 0 / −288 | 249 / 229 / 133 | 237 | 3,885 | −204 / −155 |
| 4 | 6,532 | 108 | 293 / 1 / −187 | 229 / 229 / −62 | −97 | 3,788 | −221 / −153 |
| 5 | 6,783 | 300 | 305 / 18 / −23 | 237 / 231 / −57 | −77 | 3,710 | −50 / −32 |
| 6 | 7,060 | 470 | 299 / 67 / 104 | 268 / 233 / −29 | 9 | 3,720 | 107 / 62 |
| 7 | 7,336 | 617 | 292 / 97 / 228 | 308 / 235 / −18 | 86 | 3,806 | 258 / 136 |
| 8 | 7,586 | 682 | 295 / 109 / 277 | 349 / 235 / −6 | 168 | 3,973 | 336 / 162 |
| 9 | 7,830 | 715 | 308 / 115 / 292 | 376 / 243 / 3 | 211 | 4,185 | 367 / 161 |
| 10 | 8,061 | 738 | 324 / 118 / 295 | 395 / 250 / 7 | 236 | 4,421 | 379 / 152 |

### Operating balance sheet

Each cell gives closing operating working capital / net PP&E / operating book equity. Closing debt is above. Other net operating assets are $771 million. Unrounded balances reconcile in each period.

| P | A | B | C | D |
|---:|---|---|---|---|
| 1 | 224 / 1,102 / −1,329 | 267 / 1,115 / −1,360 | 270 / 1,078 / −1,341 | 301 / 1,096 / −1,368 |
| 2 | 236 / 1,125 / −1,349 | 319 / 1,187 / −1,429 | 309 / 1,017 / −1,329 | 359 / 1,110 / −1,408 |
| 3 | 387 / 1,076 / −1,405 | 479 / 1,187 / −1,517 | 457 / 918 / −1,356 | 492 / 1,130 / −1,492 |
| 4 | 306 / 1,069 / −1,356 | 430 / 1,250 / −1,525 | 362 / 843 / −1,263 | 429 / 1,130 / −1,458 |
| 5 | 260 / 1,116 / −1,356 | 415 / 1,355 / −1,574 | 285 / 814 / −1,204 | 373 / 1,136 / −1,430 |
| 6 | 237 / 1,205 / −1,393 | 434 / 1,501 / −1,666 | 247 / 826 / −1,189 | 343 / 1,172 / −1,434 |
| 7 | 237 / 1,334 / −1,464 | 452 / 1,682 / −1,776 | 240 / 872 / −1,211 | 325 / 1,245 / −1,464 |
| 8 | 237 / 1,495 / −1,553 | 482 / 1,888 / −1,906 | 243 / 955 / −1,259 | 320 / 1,359 / −1,524 |
| 9 | 241 / 1,662 / −1,648 | 499 / 2,108 / −2,037 | 248 / 1,052 / −1,315 | 323 / 1,492 / −1,599 |
| 10 | 246 / 1,843 / −1,751 | 514 / 2,337 / −2,172 | 253 / 1,152 / −1,372 | 330 / 1,637 / −1,683 |

### Terminal bridge and F sale bridge

All continuing cases reinvest 26.04% of terminal NOPAT. The additional P11 investment in A and B is the cash investment required by the revised marginal return. Its split between physical capex and other growth investment is undisclosed. The model displays it in capex after allowing for D&A and working capital.

| ID | P11 sales | EBIT / NOPAT | Interest / tax / common NI | Capex / D&A / WC investment | Net investment / borrowing | P11 owner flow | PV explicit | PV terminal |
|---|---:|---|---|---|---|---:|---:|---:|
| A | 9,770 | 1,369 / 1,017 | 334 / 266 / 769 | 552 / 293 / 6 | 265 / 411 | 915 | 3,276 | 4,070 |
| B | 13,035 | 2,131 / 1,575 | 402 / 451 / 1,277 | 775 / 378 / 13 | 410 / 637 | 1,504 | 4,622 | 6,818 |
| C | 6,373 | 509 / 378 | 286 / 78 / 145 | 283 / 191 / 6 | 98 / 153 | 199 | 253 | 836 |
| D | 8,262 | 757 / 562 | 342 / 121 / 293 | 394 / 256 / 8 | 146 / 227 | 374 | 963 | 1,602 |

| F P2 EBITDA | Enterprise value | Fees | Principal at closing | Common at closing | PV of closing proceeds | PV of pre-close owner flow |
|---:|---:|---:|---:|---:|---:|---:|
| 1,241 | 9,615 | 144 | 3,481 | 5,990 | 4,987 | 878 |

The per-share bridge adds opening excess assets to each continuing case and to F. The sale price assumes the buyer takes the operating assets and liabilities needed to run the business.

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it |
|---|---|---|---|
| An assortment reset and off-mall moves restore traffic and store productivity | Weak transactions persist even as the fleet improves | The company has moved space and refreshed product, with own stores still down in Q3. [BBWI Q3 Form 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm) | A |
| Domestic wholesale recruits new buyers, and overseas franchises compound reorders | Wholesale mostly transfers current customers | Ulta’s live rollout and the growth of an international scented body and home business support the route. [BBWI Ulta launch release](https://www.globenewswire.com/news-release/2026/06/23/3315997/0/en/Bath-Body-Works-Expands-Reach-with-Nationwide-Launch-at-Ulta-Beauty.html), [Rituals FY2025 results, international expansion](https://www.rituals.com/newsroom/en-WW/264980-rituals-cosmetics-marks-25-years-with-over-2-4bn-in-revenue-driving-global-expansion-and-positive-impact/) | B, F6 |
| Customers wait for deals and rivals take gifting and routine purchases | A full-price recovery restores own-channel contribution | Victoria’s Secret’s consolidated comps rose 10%. It did not quantify Beauty’s separate gain or customer overlap with BBWI. [VS&Co Q3 earnings release, Third Quarter Results](https://www.sec.gov/Archives/edgar/data/1856437/000185643726000029/ex991vsxyq32026earningsrel.htm) | C |
| A vendor shock forces larger preorders, then clearance erodes cash | Fast replenishment keeps ordinary availability and inventory discipline | The largest vendor accounted for about 12% of purchases and the top five about 40%. Contract manufacturing outside Ohio helps explain eventual recovery. [BBWI FY2025 Form 10-K, Merchandise Vendors](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), [Alene, operations and facilities](https://www.alene.com/about-us) | D, F3 |
| A weak holiday cuts cash and collateral together, then lenders refuse a rollover | The business can refinance through the cycle | Availability moves with eligible collateral, and notes and the ABL converge on the 2030 window. [BBWI Q3 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm) | E |
| A buyer acquires the franchise before shareholders collect the recovery | Shareholders retain the standalone cash-flow stream | A confirmed stake, reposted advocacy and earlier formal engagement establish an avenue to a transaction. [Barington 13F, BBWI row](https://www.sec.gov/Archives/edgar/data/887762/000088776226000011/0000887762-26-000011.txt), [L Brands 2019 Form 8-K, Item 1.01](https://investors.bbwinc.com/static-files/cdcb355f-0f18-42c8-b55d-86ca60a29e0e#page=2) | F, F11 |
| Early debt-funded payouts lead to higher interest and less tax relief | P11 owner cash flow immediately grows at a single rate | Loan principal and statutory interest limits each have their own roll-forward. [BBWI revolving credit agreement](https://www.sec.gov/Archives/edgar/data/701985/000095010325006354/dp229149_ex1001.htm), [IRS Form 8990 instructions](https://www.irs.gov/instructions/i8990) | F1, F2 |
| Low-ticket gifting cushions a recession enough to avoid the expected trough | The modeled downturn occurs while the current owners hold the business | BBWI experienced a 9% comparable-sales fall in FY2008. Current evidence gives limited support for recession immunity. [Limited Brands FY2009 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/701985/000119312510068571/d10k.htm) | Downturn retained in A–E and in the acquired business in F |
| A labeling shock forces product withdrawals before substitutes arrive | Reformulation is manageable within ordinary operations | The EU rules require additional allergen disclosure. BBWI’s filing gives no evidence of a large unresolved company-specific withdrawal. [EU Regulation 2023/1545, Article 2 and Annex](https://eur-lex.europa.eu/eli/reg/2023/1545/oj), [BBWI Q3 Form 10-Q, Part II Item 1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm) | Conditions the operating cases. D or E if it causes lasting supply failure or distress. |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per share |
|---|---|---|---|---:|
| F1 | Calculation error | The one-line perpetuity understates interest on cumulative debt. Roll opening principal at the stipulated financing ratio. [BBWI revolving credit agreement, Borrowing Base and maturity](https://www.sec.gov/Archives/edgar/data/701985/000095010325006354/dp229149_ex1001.htm) | Confirmed | −$2.30 |
| F2 | Calculation error | Terminal taxes omit the interest-deduction limit and carryforwards used in the forecast. [IRS Form 8990 instructions](https://www.irs.gov/instructions/i8990) | Confirmed | −$0.46 |
| F3 | Assumption | Fast reorders support the forecast operating benefit. Evidence for above-\(r\) company-wide marginal returns after P10 is insufficient. [BBWI Beauty Park presentation, slide 6](https://investors.bbwinc.com/static-files/bc20dc26-914d-459d-a435-fa0f122db5c0#page=8), [Alene, operations and facilities](https://www.alene.com/about-us) | Partly confirmed | −$0.88 |
| F4 | Calculation error | FY2027 has 41 post-cutoff days for capex and D&A, one fewer than originally used. The weighted effect is below one cent. [BBWI FY2025 Form 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) | Confirmed | +$0.00 |
| F5 | Assumption | The available filings support the bridge starting point and dividend. Exact cutoff cash and dilution remain estimates. [BBWI Q3 Form 10-Q, cover and liquidity](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm), [Bernstein Form 4, footnote 1](https://www.sec.gov/Archives/edgar/data/701985/000122520826009658/xslF345X06/doc4.xml) | Rejected | |
| F6 | Assumption | B’s door count is plausible. Its retail sell-through and contribution hurdle are unverified, with no evidence for a different conditional midpoint. [Ulta Q3 Form 10-Q, Note 1](https://www.sec.gov/Archives/edgar/data/1403568/000110465926134326/ulta-20261031x10q.htm) | Partly confirmed | |
| F7 | Assumption | Demand migration, lost manufacturing coordination and denied refinancing retain separate causes and recoveries. [BBWI FY2025 Form 10-K, Competition and Merchandise Vendors](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), [BBWI Q3 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm) | Rejected | |
| F8 | Outside discrepancy | Direct analyst research supports the plausibility of recovery. Its WACC and forward average ROIC do not resolve terminal marginal return. [Morningstar, December Best Ideas, p. 9](https://arc2.morningstar.com.au/Document/Preview/291920#page=9) | Rejected | |
| F9 | Outside discrepancy | Secondary reporting identifies promotion pressure consistent with C. The underlying tracker and target bridge were unavailable. [Benzinga, JPMorgan FY2027 outlook](https://www.benzinga.com/analyst-stock-ratings/downgrades/26/12/63932089/bath-body-works-stock-slides-as-analyst-cuts-earnings-forecast) | Rejected | |
| F10 | Outside discrepancy | An inspectable five-year DCF uses an exit multiple and an older debt and share bridge. Its own Gordon result is materially higher. [MCH, Model Appendix](https://www.mchanalysis.com/research/bbwi-research-2026.html) | Rejected | |
| F11 | Outside discrepancy | A secondary dossier led to primary evidence of a distinct, low-probability sale path. [FrontierPicks, BBWI dossier](https://frontierpicks.com/dossiers/BBWI/), [Barington 13F, BBWI row](https://www.sec.gov/Archives/edgar/data/887762/000088776226000011/0000887762-26-000011.txt) | Confirmed | −$0.37 |
| F12 | Outside discrepancy | A transparent investor blog’s 2028 earnings target uses an operating recovery already covered and earlier FY2026 cash-flow guidance. [Grassfield Capital, Valuation](https://grassfieldcapital.substack.com/p/bath-and-body-works-is-too-cheap) | Rejected | |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| A | $42.88 | $38.84 |
| B | $65.57 | $59.44 |
| C | $9.39 | $7.37 |
| D | $17.73 | $14.80 |
| E | $0.00 | $0.00 |
| F | — | $31.39 |

## Consensus

The rebase starts from MarketScreener’s fiscal-year-end 2027–29 annual sales of 7,123 / 7,208 / 7,353 and net income of 607.7 / 526.6 / 594.3. For each period I take the later fiscal year, add the tail of the preceding Q4 and subtract the tail of the later Q4. The model puts 36.18% of Q4 sales and 34% of Q4 earnings after December 19. I derive fiscal-year-end 2029 Q4 from the full year less the first three quarters. Annual and quarterly consensus are separate sets of estimates and can differ in aggregate. EPS uses the run’s fixed diluted share count. E contributes its pre-event operating earnings to the comparison. [MarketScreener, BBWI Projected Income Statement, annual and quarterly Net Sales and Net Income rows](https://www.marketscreener.com/quote/stock/BATH-BODY-WORKS-INC-125041257/finances/).

| Period | Series | Revenue | Net income | EPS |
|---:|---|---:|---:|---:|
| 1 | Consensus rebased | 7,191.4 | 516.6 | $2.60 |
| 1 | Weighted model | 7,141.3 | 385.6 | $1.94 |
| 1 | Most likely, A | 7,212.8 | 419.4 | $2.11 |
| 2 | Consensus rebased | 7,328.0 | 580.8 | $2.92 |
| 2 | Weighted model | 7,374.4 | 448.2 | $2.25 |
| 2 | Most likely, A | 7,578.7 | 566.5 | $2.85 |

Weighted revenue is within 1% of consensus in both periods. Weighted net income is about $131 million lower in P1 and $133 million lower in P2. Lower operating leverage and markdowns in C and D account for much of the gap, alongside modeled interest on opening debt. A earns nearly the P2 consensus income on about $251 million more revenue, which implies a lower net margin. The rebased comparison is a diagnostic.

## Sensitivities

The zero-borrowing case refinances existing principal. Peak operating ratios use P8 for A, P9 for B, P1 for C and D, and P2 for F. E uses the original recovery waterfall and pre-event margins in its peak sensitivity.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $43.77 | $34.60 | $33.10 | $44.89 |
| B | $67.85 | $52.35 | $48.72 | $66.28 |
| C | $8.05 | $6.69 | $6.42 | $14.38 |
| D | $16.42 | $13.31 | $12.23 | $22.17 |
| E | $0.00 | $0.00 | $0.00 | $1.03 |
| F | $31.92 | $30.88 | $31.39 | $31.81 |

## Change log

Value changes are sequential. F4 also changes A’s first-period capex and D&A by offsetting amounts, leaving A’s value unchanged.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.40 → 0.40 | $42.88 → $40.41 |
| F1 | B | 0.20 → 0.20 | $65.57 → $61.41 |
| F1 | C | 0.25 → 0.25 | $9.39 → $8.27 |
| F1 | D | 0.10 → 0.10 | $17.73 → $15.76 |
| F2 | A | 0.40 → 0.40 | $40.41 → $40.17 |
| F2 | B | 0.20 → 0.20 | $61.41 → $61.19 |
| F2 | C | 0.25 → 0.25 | $8.27 → $7.37 |
| F2 | D | 0.10 → 0.10 | $15.76 → $14.80 |
| F3 | A | 0.40 → 0.40 | $40.17 → $38.84 |
| F3 | B | 0.20 → 0.20 | $61.19 → $59.44 |
| F4 | B / C / D | 0.20 / 0.25 / 0.10 → same | $59.44 / $7.37 / $14.80 → same to the cent |
| F11 | A | 0.40 → 0.35 | $38.84 → $38.84 |
| F11 | F | 0.00 → 0.05 | — → $31.39 |

**Weighted fair value is $30.37 per share.** The printed probabilities sum to 1.00. The printed values and weights recompute to $30.3740 before rounding.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Fleet Repair | 0.35 | $38.84 |
| B | Partner Distribution Breakout | 0.20 | $59.44 |
| C | Customer Migration | 0.25 | $7.37 |
| D | Supplier Network Fracture | 0.10 | $14.80 |
| E | Distressed Recapitalization | 0.05 | $0.00 |
| F | Strategic Sale | 0.05 | $31.39 |

```json
[
  {"name": "Core Fleet Repair", "probability": 0.35, "fair_value": 38.84},
  {"name": "Partner Distribution Breakout", "probability": 0.20, "fair_value": 59.44},
  {"name": "Customer Migration", "probability": 0.25, "fair_value": 7.37},
  {"name": "Supplier Network Fracture", "probability": 0.10, "fair_value": 14.80},
  {"name": "Distressed Recapitalization", "probability": 0.05, "fair_value": 0.00},
  {"name": "Strategic Sale", "probability": 0.05, "fair_value": 31.39}
]
```