# Matador Resources | Refutation

**Revised fair value is $75.09 per diluted MTDR share, up from $73.40.** The independent rebuild reproduced all seven original values before corrections. The largest change is the opening trade working-capital estimate. The hedge premium, December operating costs and arithmetic corrections are small. The evidence supports keeping all seven outcomes and their probabilities.

The valuation remains dated December 19, 2026. It uses 123.827774 million diluted NYSE common shares, no excess assets, a 43.9415% debt share of net investment and a 9.60% discount rate. The rate is the December 18 Treasury 10-year nominal par yield of 4.98% plus Damodaran’s December 1 trailing-12-month adjusted-payout premium of 4.62%. All sources were retrieved December 19, 2026 Central time. Financial schedules are in nominal USD millions except per-share values. [U.S. Treasury, Daily Treasury Par Yield Curve, December 18](https://home.treasury.gov/) · [Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Matador, Q3 Form 10-Q, cover and Note 2](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm)

## Challenge

The December 2036 premortem was recorded before searching. On the downside, cheaper oil supply could strand acquired inventory, or water restrictions could cut drilling, processing volumes and collateral together. On the upside, expensive replacement barrels could support higher prices for years, or repeatable Woodford wells could fund more drilling and bring in additional fee revenue. Faster debt repayment could compound either operating improvement. The distinct stories and their coverage are in the Futures table.

**Oil prices explain the largest spread.** The $55, $67 and $83 long-run real WTI cases represent different marginal sources of supply. The Dallas Fed’s Q1 survey put the average Delaware new-well breakeven at $63, with responses from $50 to $85. EIA’s long-run supply cases and IEA’s demand and disruption scenarios support testing both ends of that range. Each going concern still takes a roughly 39–43% real oil-price decline in P2. The 2018–20 annual WTI fall was about 40%. The timing is a model judgment. L cuts drilling and uses cash to pay down debt before the trough. I and M cut affected activity and preserve what can be developed economically. D requires a failed cure or refinancing, which changes who owns the business. These are distinct causes with distinct cash consequences. [Dallas Fed, Q1 2026 Energy Survey, Special Questions and regional breakeven chart](https://www.dallasfed.org/research/surveys/des/2026/2601) · [EIA, AEO 2026, Oil and Gas Supply, pp. 23–24](https://www.eia.gov/outlooks/aeo/pdf/AEO_Narrative.pdf#page=24) · [EIA, Annual WTI Spot Price, 2018–20 rows](https://www.eia.gov/dnav/pet/hist/LeafHandler.ashx?f=A&n=PET&s=RWTC) · [IEA, World Energy Outlook 2026, Executive Summary](https://www.iea.org/reports/world-energy-outlook-2026/executive-summary)

**Replacement capital and the two moats hold up under the original classifications.** Contiguous Delaware acreage protects access to specific rock. The federal primary lease term is generally ten years, with continuation through qualifying production. The cost advantage can erode as the best locations are depleted, and EIA documents industry-wide adoption of longer laterals. San Mateo’s fixed-fee dedications protect connected volumes for their terms, while renewals, drilling pace and usable disposal capacity remain conditional. The third-party fee and minimum-volume terms are private. The model keeps \(R=r\) in every going concern. Historical consolidated ROIC was 16.8%, 14.2% and 10.1% in FY23–25, derived from tax-adjusted EBIT and average reported debt plus equity. Those returns include commodity and acquisition effects. The forecast preserves margins justified by each case’s prices and costs. B’s terminal cash flow includes $301 million of annual net investment, and its terminal value contributes about 52% of equity PV. Maintaining economic replacement inventory and refinancing capacity after P10 remains a material assumption. [Matador, FY25 Form 10-K, Item 1 and Notes 6 and 14](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000002/mtdr-20251231.htm) · [Matador, FY22 Form 10-K, F-4–F-5](https://www.sec.gov/Archives/edgar/data/1520006/000152000623000056/mtdr-20221231.htm) · [Matador, FY24 Form 10-K, F-4–F-5](https://www.sec.gov/Archives/edgar/data/1520006/000152000625000066/mtdr-20241231.htm) · [BLM, General Leasing, Expiration](https://www.blm.gov/programs/energy-and-minerals/oil-and-gas/leasing/general-leasing) · [EIA, Longer Wells Boost Permian Production, well-length series](https://www.eia.gov/TODAYinEnergy/detail.php?id=67984) · [Matador, November 2 San Mateo Expansion, Agreement Terms](https://www.matadorresources.com/news-releases/news-release-details/matador-resources-company-announces-expansion-san-mateos-0)

**The opening debt and minority claims matter more than the announced repayment target.** The issuer confirmed $150 million of the planned $350–400 million parent paydown by November 3. I found no later confirmation by the cutoff for the remainder. The rebuild charges interest on the opening debt, attributes Five Point’s 49% interest in San Mateo before arriving at common cash flow and keeps the revolver covenant distinct from the leverage proxy. San Mateo’s November refinancing repaid the $650 million term loan and about $160 million of revolver borrowings, and extended the facility to 2031. The December 4 dividend was paid before the valuation date. The December 17 Paloma 8-K/A was the latest operating filing I found through the cutoff. It gives a better opening trade-balance proxy and leaves December collections, disbursements and debt balances unobserved. [Matador, Q3 Form 10-Q, Notes 6 and 8 and Item 2, Liquidity](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm) · [Matador, November 19 San Mateo Financing, Highlights](https://www.matadorresources.com/news-releases/news-release-details/matador-resources-company-announces-closing-san-mateo-midstream) · [Matador, Dividends & Splits, December 4 payment](https://www.matadorresources.com/stock-information/dividends-splits) · [Matador, December 17 Form 8-K/A, Explanatory Note and Item 9.01](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000062/mtdr-20261001.htm)

### Independent rebuild

I rebuilt production from decline on opening volumes and output per net well, then priced crude, residue gas and liquids separately. Midstream throughput drives fees and utilization costs. Purchased gas is gross in revenue and earns a modeled spread. The rebuild eliminates internal fees at consolidation, applies cash taxes and opening-debt interest, and carries stock compensation as an expense. It reconstructs the operating balance sheet and values common cash after attributed capital and borrowing. The 60 corrected annual balance sheets reconcile to within $0.00001 million. The rebuilt baseline matches the original unrounded values to within $0.00000001 per share. [Independent PowerShell rebuild](C:/Users/Dylan/projects/company-reports/MTDR/MTDR-20261220T014837Z-0f63/workings/03-refute-rebuild.ps1)

P1 uses 12 days of the December stub and 353 days of 2027. B averages 244.7 thousand BOE/d, 2.0% above the post-deal Q4 guidance midpoint of 240 thousand and 6.2% above Q3 actual. Its oil volume stays close to the Q4 midpoint and gas supplies most of the increase. Across the cases, 238.7–252.0 thousand BOE/d ranges from slightly below the Q4 midpoint to 5.0% above it. Management’s FY27 outlook was mid-single-digit growth or better against FY26, whose midpoint was 223.5 thousand BOE/d. The full-period effect of the October deals helps explain the model’s higher comparison with FY26. B’s nominal 2027 WTI input of $79.56 is close to EIA’s $78.85. The $84 stub WTI is a judgment close to the December 17 Cushing print of $83.67. [Matador, November 3 Results, FY26 Guidance and Q4 Production Comparison](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000055/a20260930mtdr8ker-ex991.htm) · [EIA, December 2026 STEO, Table 2](https://www.eia.gov/outlooks/steo/archives/dec26.pdf#page=33) · [EIA, Spot Petroleum Prices, December 17 WTI row](https://www.eia.gov/petroleum/prices/)

| ID | P5 research / rebuild, real USDm | Gap | P10 research / rebuild, real USDm | Gap | P10 operating margin |
|---|---:|---:|---:|---:|---:|
| B | 5,200 / 5,235 | +0.7% | 5,000 / 5,250 | +5.0% | 33.3% |
| L | 3,700 / 3,497 | −5.5% | 3,000 / 3,179 | +6.0% | 19.8% |
| H | 6,100 / 6,784 | +11.2% | 6,400 / 7,303 | +14.1% | 42.8% |
| U | 5,700 / 5,691 | −0.2% | 6,200 / 6,488 | +4.6% | 32.6% |
| I | 4,300 / 4,416 | +2.7% | 3,100 / 3,290 | +6.1% | 22.3% |
| M | 4,600 / 4,403 | −4.3% | 4,100 / 4,385 | +7.0% | 28.8% |

The largest size gap is H in P10, where the high replacement-cost price deck and additional drilling raise sales. All gaps are within 25%. For D, $3,381.984 million for producing reserves, $500 million for undeveloped acreage, $70 million of other recovery and $88.230 million for the parent’s San Mateo interest give $4,040.214 million of assets against $5,495.604 million of claims. Unfloored equity is −$1,455.390 million, or −$9.78 per share discounted from P2. The common floor is zero. Whiting’s 2020 plan initially offered old shareholders a 3% stake and warrants. That precedent shows a negotiated residual is possible, while Matador’s modeled middle-case waterfall supports the floor. The sale multiples and claims beyond debt are judgments. [Whiting, April 1, 2020 Form 8-K, Item 1.03, Restructuring Term Sheet](https://www.sec.gov/Archives/edgar/data/1255474/000119312520093737/d899645d8k.htm)

## Outside views

I recorded the independent findings before consulting outside valuations. The strongest accessible higher case was Aries’ October 23 bull summary, alongside a $106.05 high 12-month target in its public panel. Its argument is that improved wells, acquired inventory and San Mateo growth release cash for deleveraging. The target’s linked cash-flow basis, share count and discount rate are undisclosed. A separate December 18 S&P Global panel had a $94 high 12-month target, also without its underlying model. The FY25 filing identifies 1,599 **net operated** locations within 2,492 gross operated locations, which differs from Aries’ roughly 1,600 gross locations. The acreage and acquisition evidence support inventory depth and Woodford optionality. I could not verify Aries’ 21% vintage productivity gain on a comparable basis. The issuer’s newer November outlook also put year-end leverage near 1.5× and confirmed only part of the planned Q4 paydown. These checks support the existing upside mechanisms. They leave the size and timing of an incremental upside case unproven. [Aries, Matador Analyst Ratings & Price Target, 12-month panel and October Bull Case](https://www.aries.com/us/en/stocks/MTDR/analysts) · [Stock Analysis, S&P Global December 18 forecast, Price Target](https://stockanalysis.com/stocks/mtdr/forecast/) · [Matador, FY25 Form 10-K, Item 1, Delaware Basin](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000002/mtdr-20251231.htm) · [Matador, Q3 Results, Debt Repayment and Acquisitions](https://www.matadorresources.com/news-releases/news-release-details/matador-resources-company-reports-third-quarter-2026-results)

The most reproducible lower case was Metal Pilot’s October 15 spot valuation of $45.78. It weights finite proved-reserve NAV at 50%, forward EV/EBITDA at 30% and forward P/CF at 20%. It uses $80 WTI, $3 Henry Hub, 125.057 million shares and a 10% real after-tax NAV discount rate, equivalent to 12.20% nominal at this run’s 2% inflation. Its proved NAV alone is $21.03. The difference from the December model is largely the treatment of unbooked future drilling, continuing operations and risk, alongside a different date and financing bridge. The later Paloma filing confirms October 1 as the closing date and gives 82.737 million BOE of Paloma proved reserves on its FY25 pro forma basis. Metal Pilot uses 55 million BOE from an earlier estimate. The estimates use different measurement bases, and neither establishes the economics of all unbooked locations. The finite-inventory objection is strongest where developed volumes can no longer be replaced economically, which I tests. [Metal Pilot, *Matador Resources Analysis*, §§4.3, 6 and 7](https://blog.metalpilot.com/analyses/matador-resources-mtdr/) · [Matador, December 17 8-K/A, Explanatory Note and Exhibit 99.3, Note 4](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000062/mtdr-ex993paloma_proformaf.htm)

I retained the original share estimate. It adds the Q3 reported 80,000 incremental diluted units to 123.747774 million common shares outstanding on November 3. Metal Pilot’s share count includes target performance awards. The FY25 filing discloses 630,000 unvested performance units at year-end and the Q3 filing discloses 392,000 new target units. Actual equity delivery can range from zero to twice target and depends on peer-relative returns, service and forfeitures. The 392,000 new cash-settled units are compensation liabilities. December award delivery and repurchases are unavailable. This makes the Q3 incremental count a reproducible proxy and leaves share dilution as a small uncertainty. [Matador, FY25 Form 10-K, Note 9, Non-vested Equity Awards](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000002/mtdr-20251231.htm) · [Matador, Q3 Form 10-Q, cover and Notes 2 and 8](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm)

## Corrections and changed schedules

- **F1.** The contract shows a deferred premium of $5.16 per barrel on 6.118 million covered barrels, or $31.569 million for Q4. The model used the $20.884 million September fair-value mark. Applying 12/92 of the difference raises the remaining pretax cash payment by $1.394 million. [Matador, November 3 Earnings Presentation, p. 23, Hedge Summary](https://matadorresources.gcs-web.com/static-files/4df50bd3-1a55-49ea-a8f1-da7a151bd8ef#page=23) · [Matador, Q3 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm)
- **F2.** The Paloma pro forma gives $1,238.275 million of combined current assets. Subtracting $19.339 million of cash, $58.357 million of restricted cash and $6.815 million of derivative assets gives $1,153.764 million of trade and other operating current assets. From $2,322.390 million of current liabilities I subtract $647.266 million of current financing, $198.376 million of derivatives, $80.386 million of accrued interest, $69.242 million of accrued derivative payments, $180.994 million of upstream capital accruals, $27.804 million of midstream capital accruals and $4.470 million of current retirement accruals. That leaves $1,113.852 million of operating current liabilities and **+$39.912 million** of opening trade capital versus the prior **−$260.000 million**. This isolates trade balances from spending and settlements forecast on other lines. The September pro forma is a proxy for December, and the filing does not show every acquired accrual or subsequent cash movement. The result raises P1’s modeled working-capital release and lowers P1 borrowing. [Matador, Paloma 8-K/A, Exhibit 99.3, Pro Forma Combined Balance Sheet](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000062/mtdr-ex993paloma_proformaf.htm) · [Matador, Q3 Form 10-Q, Note 12, Accounts Payable and Accrued Liabilities](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm)
- **F3.** The 12-day stub now uses $1.40/BOE for transport and processing and 9% of upstream sales for production and ad valorem taxes. The previous $1.02 inflated transport rate and 7.9% tax rate came from the outyear assumptions. The update adds $2.903 million of stub costs and leaves outyear rates in place. [Matador, November 3 Earnings Presentation, p. 24, Updated 2026 Guidance](https://matadorresources.gcs-web.com/static-files/4df50bd3-1a55-49ea-a8f1-da7a151bd8ef#page=24)
- **F4.** The legacy PowerShell calculation could select integer overloads in the collar payoffs and cash-tax limits. A simple reproduction gives `[Math]::Max(0, 4.4)` as `4` and `[Math]::Max(0.0, 4.4)` as `4.4`. The corrected calculation preserves decimals and uses the same tax rates and loss limits. [Rebuild and staged calculation](C:/Users/Dylan/projects/company-reports/MTDR/MTDR-20261220T014837Z-0f63/workings/03-refute-rebuild.ps1)

The annual schedule shows consolidated revenue and EBIT, then cash income, net investment and financing attributable to common. Cash NI includes opening-debt interest, settlements and cash taxes. Net investment includes capex, depletion and depreciation, trade working capital and acreage spending. Negative borrowing represents debt repayment. Values below are rounded independently. [Annual and terminal schedule workings](C:/Users/Dylan/projects/company-reports/MTDR/MTDR-20261220T014837Z-0f63/workings/03-refute-tables.md)

| ID | P | Revenue | EBIT | Cash NI | Common net investment | Net borrowing | Owner cash | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| B | 1 | 5,280 | 2,072 | 1,224 | −28 | −12 | 1,240 | 1,131 |
| B | 2 | 3,310 | 386 | −117 | 21 | 9 | −129 | −107 |
| B | 3 | 4,309 | 1,126 | 518 | 293 | 129 | 354 | 269 |
| B | 4 | 5,219 | 1,735 | 964 | 373 | 164 | 755 | 524 |
| B | 5 | 5,780 | 2,066 | 1,190 | 353 | 155 | 992 | 627 |
| B | 6 | 5,860 | 2,000 | 1,114 | 312 | 137 | 940 | 542 |
| B | 7 | 5,766 | 1,816 | 958 | 279 | 123 | 802 | 422 |
| B | 8 | 6,236 | 2,159 | 1,204 | 218 | 96 | 1,082 | 519 |
| B | 9 | 6,243 | 2,079 | 1,137 | 244 | 107 | 1,000 | 438 |
| B | 10 | 6,399 | 2,131 | 1,167 | 226 | 100 | 1,040 | 416 |
| L | 1 | 5,097 | 1,974 | 1,130 | −146 | −764 | 511 | 467 |
| L | 2 | 2,999 | 219 | −229 | −128 | −56 | −157 | −131 |
| L | 3 | 3,368 | 539 | 61 | −37 | −16 | 82 | 62 |
| L | 4 | 3,780 | 869 | 324 | 87 | 38 | 276 | 191 |
| L | 5 | 3,860 | 894 | 337 | 97 | 42 | 283 | 179 |
| L | 6 | 3,703 | 718 | 196 | 78 | 34 | 153 | 88 |
| L | 7 | 3,645 | 654 | 145 | 53 | 23 | 115 | 61 |
| L | 8 | 3,884 | 853 | 294 | 41 | 18 | 271 | 130 |
| L | 9 | 3,820 | 762 | 229 | 78 | 34 | 185 | 81 |
| L | 10 | 3,875 | 768 | 232 | 79 | 35 | 188 | 75 |
| H | 1 | 5,590 | 2,285 | 1,415 | 144 | 63 | 1,334 | 1,217 |
| H | 2 | 3,634 | 565 | 41 | 178 | 78 | −59 | −49 |
| H | 3 | 4,942 | 1,479 | 813 | 500 | 220 | 533 | 405 |
| H | 4 | 6,430 | 2,520 | 1,565 | 527 | 232 | 1,270 | 880 |
| H | 5 | 7,490 | 3,241 | 2,078 | 528 | 232 | 1,782 | 1,127 |
| H | 6 | 7,891 | 3,403 | 2,165 | 491 | 216 | 1,890 | 1,090 |
| H | 7 | 7,989 | 3,341 | 2,092 | 454 | 200 | 1,837 | 967 |
| H | 8 | 8,489 | 3,669 | 2,316 | 385 | 169 | 2,101 | 1,009 |
| H | 9 | 8,652 | 3,699 | 2,325 | 390 | 172 | 2,107 | 923 |
| H | 10 | 8,902 | 3,807 | 2,392 | 368 | 162 | 2,186 | 874 |
| U | 1 | 5,300 | 2,073 | 1,229 | −2 | −1 | 1,230 | 1,122 |
| U | 2 | 3,343 | 381 | −122 | 57 | 25 | −154 | −128 |
| U | 3 | 4,450 | 1,138 | 540 | 402 | 177 | 315 | 239 |
| U | 4 | 5,503 | 1,781 | 1,006 | 492 | 216 | 730 | 506 |
| U | 5 | 6,283 | 2,191 | 1,290 | 522 | 229 | 997 | 631 |
| U | 6 | 6,618 | 2,207 | 1,268 | 513 | 225 | 981 | 566 |
| U | 7 | 6,738 | 2,076 | 1,140 | 469 | 206 | 878 | 462 |
| U | 8 | 7,473 | 2,538 | 1,459 | 367 | 161 | 1,253 | 602 |
| U | 9 | 7,622 | 2,490 | 1,400 | 357 | 157 | 1,200 | 526 |
| U | 10 | 7,909 | 2,581 | 1,448 | 300 | 132 | 1,280 | 512 |
| I | 1 | 5,310 | 2,103 | 1,250 | −15 | −7 | 1,259 | 1,148 |
| I | 2 | 3,319 | 410 | −102 | −2 | −1 | −101 | −84 |
| I | 3 | 4,230 | 1,057 | 459 | 243 | 107 | 323 | 245 |
| I | 4 | 4,777 | 1,405 | 682 | 129 | 57 | 610 | 423 |
| I | 5 | 4,876 | 1,494 | 732 | 83 | 36 | 686 | 434 |
| I | 6 | 4,533 | 1,240 | 528 | 28 | 12 | 512 | 295 |
| I | 7 | 4,142 | 954 | 320 | 37 | 16 | 300 | 158 |
| I | 8 | 4,201 | 1,058 | 409 | 45 | 20 | 384 | 184 |
| I | 9 | 4,034 | 923 | 319 | 110 | 48 | 258 | 113 |
| I | 10 | 4,011 | 893 | 302 | 134 | 59 | 227 | 91 |
| M | 1 | 5,270 | 2,069 | 1,228 | 2 | 1 | 1,226 | 1,119 |
| M | 2 | 3,288 | 380 | −117 | 17 | 8 | −127 | −106 |
| M | 3 | 4,051 | 929 | 372 | 220 | 97 | 249 | 189 |
| M | 4 | 4,590 | 1,339 | 673 | 267 | 117 | 524 | 363 |
| M | 5 | 4,861 | 1,518 | 803 | 322 | 141 | 623 | 394 |
| M | 6 | 4,855 | 1,425 | 724 | 356 | 157 | 524 | 302 |
| M | 7 | 4,770 | 1,267 | 592 | 349 | 153 | 396 | 209 |
| M | 8 | 5,177 | 1,554 | 794 | 298 | 131 | 627 | 301 |
| M | 9 | 5,204 | 1,495 | 732 | 292 | 128 | 569 | 249 |
| M | 10 | 5,346 | 1,539 | 755 | 276 | 121 | 600 | 240 |

| ID | P11 NOPAT | P11 common NI | Net investment | Borrowing | Owner cash | PV P1–10 | PV terminal | Value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| B | 1,447 | 1,144 | 301 | 132 | 975 | 4,782 | 5,129 | $80.04 |
| L | 447 | 218 | 47 | 20 | 192 | 1,203 | 892 | $16.92 |
| H | 2,699 | 2,362 | 562 | 247 | 2,047 | 8,444 | 10,771 | $155.17 |
| U | 1,740 | 1,414 | 363 | 159 | 1,210 | 5,037 | 6,368 | $92.11 |
| I | 550 | 277 | 57 | 25 | 245 | 3,008 | 1,139 | $33.49 |
| M | 1,010 | 706 | 158 | 69 | 617 | 3,261 | 3,046 | $50.93 |

P11 reinvestment is 20.83% of NOPAT in B, H and U, 10.42% in L and I, and 15.63% in M. Peak-margin sensitivity holds the margin, capex, D&A and working-capital ratios from P1 in five cases and from P5 in H. In H, holding P5 also holds that period’s higher relative investment, which slightly reduces value.

## Audit tables

### Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| Cheaper supply and fuel substitution permanently displace higher-cost wells. | Average-cost shale sets the marginal barrel. | EIA models a higher-supply path, and IEA models faster substitution. [EIA, AEO 2026, pp. 23–24](https://www.eia.gov/outlooks/aeo/pdf/AEO_Narrative.pdf#page=24) · [IEA, WEO 2026, Executive Summary](https://www.iea.org/reports/world-energy-outlook-2026/executive-summary) | L |
| Delayed development and depletion make scarce replacement barrels expensive. | Supply responds fast enough to restore the central price. | Surveyed high-end Delaware breakevens and the EIA low-supply case support this mechanism. [Dallas Fed, Q1 Special Questions](https://www.dallasfed.org/research/surveys/des/2026/2601) · [EIA, AEO 2026, pp. 23–24](https://www.eia.gov/outlooks/aeo/pdf/AEO_Narrative.pdf#page=24) | H |
| New wells yield less oil, so drilling shrinks and fixed costs weigh more heavily. | The core inventory replaces depleted oil at similar economics. | Engineered locations are prospective. Permian gas output has grown faster than oil as the gas-to-oil ratio has risen. [Matador, FY25 Form 10-K, Item 1, Delaware Basin](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000002/mtdr-20251231.htm) · [EIA, Permian Natural Gas Production Increased Faster Than Crude Oil, June 18](https://www.eia.gov/TODAYinEnergy/detail.php?id=67785) | I |
| Disposal restrictions cut drilling and throughput while rerouting costs rise. | Permits and alternative disposal infrastructure remain usable. | New Mexico canceled pending Class II applications in the County Line Seismic Response Area. Matador’s substitute capacity remains uncertain. [New Mexico OCD, July 11, 2024 Cancellation Notice](https://www.emnrd.nm.gov/ocd/wp-content/uploads/sites/6/2024-07-11-County-Line-Cancel-Notice-final.pdf) | M |
| Low cash generation, reduced collateral and a failed cure force a sale or reorganization. | Parent funding survives the downturn. | The revolver has borrowing-base exposure and a 3.5× debt-to-EBITDA covenant. [Matador, Q3 Form 10-Q, Note 6, Credit Agreement](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm) | D |
| Repeatable Woodford wells earn attractive returns and fill additional processing capacity. | Woodford stays small. | Rae’s Creek averaged over 1,000 oil b/d over its first 100 producing days. Up to 15 gross wells were planned by year-end 2027. Multi-well recovery and actual cost savings remain unproven. [Matador, October Ridge Runner Closing, Highlights](https://www.matadorresources.com/news-releases/news-release-details/matador-resources-company-closes-ridge-runner-acquisition-and) | U |
| Fee-backed gas grows independently of Matador drilling, or San Mateo is sold and proceeds retire parent debt. | Midstream follows the modeled contract ramp and ownership continues. | Marlan’s 300 MMcf/d addition has dedicated acreage and a fixed-fee agreement. The separate financing establishes funding access. Public disclosures leave the contract volumes and any sale terms open. [Matador, November 2 Agreement Terms](https://www.matadorresources.com/news-releases/news-release-details/matador-resources-company-announces-expansion-san-mateos-0) · [Matador, November 19 Financing Highlights](https://www.matadorresources.com/news-releases/news-release-details/matador-resources-company-announces-closing-san-mateo-midstream) | Existing paths cover the contracted ramp. F7 tests the additional gain. |

### Findings

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The negotiated call premium supersedes the fair-value cash proxy. [Matador, Q3 Presentation, p. 23](https://matadorresources.gcs-web.com/static-files/4df50bd3-1a55-49ea-a8f1-da7a151bd8ef#page=23) | Confirmed | −$0.0093 |
| F2 | Assumption | The combined pro forma supports a revised opening trade classification. The actual December balance is unknown. [Matador, 8-K/A Exhibit 99.3, Combined Balance Sheet](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000062/mtdr-ex993paloma_proformaf.htm) | Partly confirmed, proxy applied | +$1.7100 |
| F3 | Assumption | The identifiable December cost lines should use the issuer’s Q4 rates. [Matador, Q3 Presentation, p. 24](https://matadorresources.gcs-web.com/static-files/4df50bd3-1a55-49ea-a8f1-da7a151bd8ef#page=24) | Confirmed | −$0.0145 |
| F4 | Calculation error | Integer overloads affected collars and cash-tax calculations. [PowerShell rebuild](C:/Users/Dylan/projects/company-reports/MTDR/MTDR-20261220T014837Z-0f63/workings/03-refute-rebuild.ps1) | Confirmed | +$0.0003 |
| F5 | Outside discrepancy | Metal Pilot’s transparent proved NAV and multiples identify finite reserve risk. Its share count includes contingent units, and its asset and debt cutoffs differ. [Metal Pilot, §§4.3 and 7](https://blog.metalpilot.com/analyses/matador-resources-mtdr/) · [Matador, Q3 Form 10-Q, Notes 2 and 8](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm) | Partly confirmed | |
| F6 | Outside discrepancy | Aries’ public bull summary supports optionality, with opaque target mechanics and a gross/net inventory discrepancy. [Aries, October Bull Case and Target Panel](https://www.aries.com/us/en/stocks/MTDR/analysts) · [Matador, FY25 Form 10-K, Item 1, Delaware Basin](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000002/mtdr-20251231.htm) | Partly confirmed | |
| F7 | Assumption | Disclosed contracts and financing support the modeled expansion. A separate sale or a substantially larger external fee ramp lacks evidence of terms or scale. [Matador, November 2 Agreements](https://www.matadorresources.com/news-releases/news-release-details/matador-resources-company-announces-expansion-san-mateos-0) · [Matador, November 19 Financing](https://www.matadorresources.com/news-releases/news-release-details/matador-resources-company-announces-closing-san-mateo-midstream) | Rejected as a new outcome | |
| F8 | Assumption | Finite acreage and conditional dedications support keeping terminal \(R=r\). Continued economic reserve replacement remains a judgment. [Matador, FY25 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000002/mtdr-20251231.htm) | Rejected as an error | |
| F9 | Assumption | A negotiated default residual is possible, but the Matador middle-case waterfall and the evidence on credit availability support retaining D’s recovery and probability. [Matador, Q3 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm) · [Whiting, April 1, 2020 Form 8-K, Item 1.03](https://www.sec.gov/Archives/edgar/data/1255474/000119312520093737/d899645d8k.htm) | Rejected as a change | |
| F10 | Assumption | The P1 volume bridge and constant-dollar size comparisons support the existing operating paths. [Matador, Q3 Presentation, p. 24](https://matadorresources.gcs-web.com/static-files/4df50bd3-1a55-49ea-a8f1-da7a151bd8ef#page=24) · [Rebuilt size checks](C:/Users/Dylan/projects/company-reports/MTDR/MTDR-20261220T014837Z-0f63/workings/03-refute-tables.md) | Rejected as an error | |
| F11 | Outside discrepancy | The dated consensus feed shows materially higher P2 earnings than the cycle model. The feed discloses aggregate forecasts and leaves contributor assumptions private. [MarketScreener, Projected Income Statement, annual and quarterly](https://www.marketscreener.com/quote/stock/MATADOR-RESOURCES-COMPANY-9931249/finances/) | Confirmed as a diagnostic gap | |

### Workings

| Outcome | Modeled value | Independently recomputed baseline value |
|---|---:|---:|
| B | $78.30 | $78.30 |
| L | $15.23 | $15.23 |
| H | $153.44 | $153.44 |
| U | $90.37 | $90.37 |
| I | $31.79 | $31.79 |
| M | $49.22 | $49.22 |
| D | $0.00 | $0.00 |

### Consensus

I aligned MarketScreener’s December 18 annual and quarterly estimates to each December 19 period end. For each period I replaced 12/92 of the ending calendar year’s Q4 with the same fraction of the preceding Q4. Q4 2028 was derived from FY28 less its three published quarters, so it inherits any contributor or rounding differences between the annual and quarterly panels. EPS uses rebased common net income divided by the run’s diluted shares. The weighted operating diagnostic gives D the B proxy before failure in P1 and zero continuing metrics attributable to old common in P2. The model comparison uses book-tax net income. [MarketScreener, Projected Income Statement, annual and quarterly, and Per-Share Data](https://www.marketscreener.com/quote/stock/MATADOR-RESOURCES-COMPANY-9931249/finances/)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 4,827.8 | 1,193.3 | $9.64 |
| 1 | Weighted model | 5,293.0 | 1,157.3 | $9.35 |
| 1 | B, Marginal Shale | 5,279.8 | 1,147.4 | $9.27 |
| 2 | Rebased consensus | 4,788.5 | 964.7 | $7.79 |
| 2 | Weighted model | 3,233.2 | −81.6 | −$0.66 |
| 2 | B, Marginal Shale | 3,310.0 | −85.9 | −$0.69 |

In P1, B’s revenue is $452.0 million above rebased consensus while common NI is $45.9 million lower. The model’s gross purchased-gas sales and close-to-Q4 production run rate contribute to modeled sales. The feed does not disclose the corresponding presentation, realized prices or hedge lines, so the gap cannot be allocated reliably. In P2, the model explicitly cuts real WTI to $44–49 and reduces drilling while fixed costs and interest persist. Consensus revenue falls by less than 1% from rebased P1, which explains why the earnings paths diverge so sharply. The projected depression of P2 is a cycle assumption and the consensus comparison is diagnostic. [Matador, Q3 Form 10-Q, Note 2, Revenues, and Item 2, Production](https://www.sec.gov/Archives/edgar/data/1520006/000152000626000058/mtdr-20260930.htm) · [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/MATADOR-RESOURCES-COMPANY-9931249/finances/)

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| B | $91.78 | $70.78 | $72.38 | $104.99 |
| L | $18.93 | $15.29 | $16.16 | $59.62 |
| H | $179.82 | $135.86 | $140.96 | $154.00 |
| U | $106.46 | $80.85 | $82.23 | $125.79 |
| I | $36.43 | $31.06 | $31.76 | $69.93 |
| M | $57.74 | $45.51 | $45.97 | $85.62 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

### Change log

Values are shown to three decimals to expose changes smaller than one cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | B | 0.45 → 0.45 | 78.305 → 78.295 |
| F1 | L | 0.20 → 0.20 | 15.227 → 15.217 |
| F1 | H | 0.15 → 0.15 | 153.443 → 153.432 |
| F1 | U | 0.10 → 0.10 | 90.374 → 90.371 |
| F1 | I | 0.05 → 0.05 | 31.788 → 31.778 |
| F1 | M | 0.03 → 0.03 | 49.216 → 49.206 |
| F2 | B | 0.45 → 0.45 | 78.295 → 80.051 |
| F2 | L | 0.20 → 0.20 | 15.217 → 16.928 |
| F2 | H | 0.15 → 0.15 | 153.432 → 155.190 |
| F2 | U | 0.10 → 0.10 | 90.371 → 92.118 |
| F2 | I | 0.05 → 0.05 | 31.778 → 33.510 |
| F2 | M | 0.03 → 0.03 | 49.206 → 50.948 |
| F3 | B | 0.45 → 0.45 | 80.051 → 80.037 |
| F3 | L | 0.20 → 0.20 | 16.928 → 16.914 |
| F3 | H | 0.15 → 0.15 | 155.190 → 155.176 |
| F3 | U | 0.10 → 0.10 | 92.118 → 92.097 |
| F3 | I | 0.05 → 0.05 | 33.510 → 33.496 |
| F3 | M | 0.03 → 0.03 | 50.948 → 50.934 |
| F4 | B | 0.45 → 0.45 | 80.037 → 80.037 |
| F4 | L | 0.20 → 0.20 | 16.914 → 16.918 |
| F4 | H | 0.15 → 0.15 | 155.176 → 155.170 |
| F4 | U | 0.10 → 0.10 | 92.097 → 92.106 |
| F4 | I | 0.05 → 0.05 | 33.496 → 33.490 |
| F4 | M | 0.03 → 0.03 | 50.934 → 50.930 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| B | Marginal Shale | 0.45 | $80.04 |
| L | Abundant Barrels | 0.20 | $16.92 |
| H | Scarce Replacement | 0.15 | $155.17 |
| U | Woodford Repeatability | 0.10 | $92.11 |
| I | Core Inventory Loss | 0.05 | $33.49 |
| M | Disposal Bottleneck | 0.03 | $50.93 |
| D | Borrowing Base Failure | 0.02 | $0.00 |

**Weighted fair value is $75.09 per share.** The probabilities sum to 1.00. The products of the printed probabilities and printed share values sum to $75.0909.

```json
[
  {"name": "Marginal Shale", "probability": 0.45, "fair_value": 80.04},
  {"name": "Abundant Barrels", "probability": 0.20, "fair_value": 16.92},
  {"name": "Scarce Replacement", "probability": 0.15, "fair_value": 155.17},
  {"name": "Woodford Repeatability", "probability": 0.10, "fair_value": 92.11},
  {"name": "Core Inventory Loss", "probability": 0.05, "fair_value": 33.49},
  {"name": "Disposal Bottleneck", "probability": 0.03, "fair_value": 50.93},
  {"name": "Borrowing Base Failure", "probability": 0.02, "fair_value": 0.00}
]
```