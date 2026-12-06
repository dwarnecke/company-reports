**NTLA model constants** — Valuation date December 4, 2026. `r = 0.0508 + 0.0462 = 0.0970` exactly. The 5.08% is Treasury’s December 3 nominal 10-year par yield, the latest published observation I could verify on the valuation date. The 4.62% is Damodaran’s December 1 U.S. implied premium, trailing 12 months with adjusted payout. `g = 0.0200`, diluted common shares **146.656668 million**, excess assets **$490.3185 million**, and `L = 75.000 / 135.516 = 55.34402%`. Schedules use USD millions except prices per treatment and per-share values. [U.S. Treasury daily par yield curve, December 2026, 10 Yr column](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [Damodaran Online, Equity Risk Premiums, December 1, 2026](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

## 2. Outcome schedules and values

The probability-weighted model value is **$21.27 per common share**. Dual Franchise contributes **$14.83** of that value. Cardiac Rescue and Patent Interruption have positive conditional equity values, but they require substantially more capital before generating cash than the HAE-led paths do.

### Opening balances and forecast conventions

- **Cash moved since the filing.** September 30 cash and marketable securities were $614.807 million. I used $85.430 million of Q3 operating cash use and $0.888 million of Q3 gross capex, each derived by subtracting the June six-month amount from the September nine-month amount. Applying 65/92 of that quarterly burn estimates **$553.822 million** of usable cash and securities on December 4. I found no intervening financing proceeds disclosed in the filings reviewed. Excess assets are that estimate less the **$75 million** operating cash reserve, plus **$11.497 million** of investment carrying values. The **$15.404 million** of restricted cash stays on the operating balance sheet and contributes nothing to excess assets. Investment marks and treasury income are excluded from forecast earnings. The December cash mark and current realizable values of the holdings remain estimates. [Intellia June 2026 Form 10-Q, cash flow statement](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm), [Intellia September 2026 Form 10-Q, balance sheet, cash flows and Note 8](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia SEC filing history](https://www.sec.gov/edgar/browse/?CIK=1652130&owner=exclude)
- **Period 1.** The first forecast runs from December 4, 2026 to December 4, 2027. The remaining 27 days of 2026 use 27/92 of the latest quarter’s $7.163 million of collaboration revenue and $129.488 million of operating expenses, with those expenses assigned to the model cost rows. The next 338 days use the path’s 2027 operating budget and paid starts through December 4. A, B and C include 125 HAE infusions following the anticipated regulatory decision and launch. Forecasts with a blocked product begin closing or redirecting that program’s spending. Intellia guided to a potential Q1 2027 HAE launch and cash runway into 2028, with the runway measure excluding prospective commercial sales and additional term-loan draws. Period 1 forecasts include the economic cost of SBC, so their owner funding requirements differ from that cash-runway measure. [Intellia September 2026 Form 10-Q, operations statement and MD&A](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia Q3 2026 results, launch and Cash Position](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-announces-third-quarter-2026-financial)
- **Operating balance sheet.** The opening $135.516 million of operating invested capital comprises $75.000 million operating cash, $15.404 million restricted cash, $7.499 million receivables, $24.741 million prepaids, $13.919 million PP&E, $2.204 million other operating assets and $212.489 million right-of-use assets, less $59.327 million payables and accruals and $156.413 million of operating lease liabilities. Lease expense is operating, as are the lease assets and liabilities. The change in their net balance goes through other reinvestment to reconcile expense with cash. There is no separately modeled pension liability. OrbiMed principal is financing. Opening forecast operating equity is $60.516 million. Equity rolls forward by normalized net income less owner distributions, with negative owner cash flow treated as a contribution at the same share count. The script checks all 80 forecast balance sheets. [Intellia September 2026 Form 10-Q, balance sheet and Notes 8–10](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)
- **Funding and discounting.** A, B, C and F draw the contractual $75 million approval tranche in period 1. The remaining draw conditions are partly redacted or require additional equity or lender agreement. I assume no proceeds from those tranches. Interest is charged on opening debt at an 11.1% effective-cost proxy, with applicable commitment fees modeled through period 3. Existing debt is refinanced in period 5 without a net principal inflow. From period 6, A, B, C, D and I borrow `L × net investment`, or repay as investment unwinds. The smaller E, F and G businesses have no assumed incremental explicit-period funding beyond the approval draw in F and refinancing of existing debt. Owner shortfalls are discounted at `r` with shares fixed. Negative cash flows are economically material. D and I reach peak cumulative owner funding of roughly **$1.60 billion** and **$1.95 billion** before applying opening excess assets. These sums include SBC as a cash-equivalent economic cost. The two paths require real access to substantial external capital. [Intellia September 2026 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [OrbiMed credit agreement, funding, pricing and financial covenants](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-ex10_1.htm), [BridgeBio FY2025 Form 10-K, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1743881/000174388126000009/bbio-20251231.htm)

### Schedule key

All figures below are rounded to the nearest $1 million or percentage point. A dash denotes zero. `H/C/P/K` gives HAE, cardiac ATTR, hereditary neuropathy and collaboration sales. The cost tuple gives **COGS / cash R&D / commercial field expense / cash corporate expense / SBC / Regeneron commercial profit share**. D&A is separate. `ΔWC` and `other` are investments when positive. `FCFE` is owner cash flow. The balance tuple gives operating assets, operating liabilities, financing debt and operating equity at each year-end. P1 ends December 4, 2027 and P10 ends December 4, 2036. The linked model retains unrounded figures, paid starts and prices, and the individual balance-sheet and tax-account rows. [DCF script](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/02-model-dcf.ps1), [Path inputs](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/02-model-path-inputs.ps1), [Detailed schedules](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/02-model-schedules.csv)

### A. Dual Franchise — $42.37 per share

HAE backlog conversion and the first neuropathy starts produce positive operating income in P3. Cardiac starts enter in P4 and become the main source of growth from P6. The operating margin peaks around 41%. The later mix shift toward ATTR adds Regeneron profit sharing, and normalized pricing and supply costs bring the margin to 38%.

| P | Sales H/C/P/K | Costs | EBIT / margin | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/FCFE | Operating balance |
|--:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 115/–/–/31 | 22/273/66/96/61/– | −380 / −261% | 9/–/−389 | 8/6/16/−6 | 75/−322 | 340/196/150/−7 |
| 2 | 404/–/–/34 | 73/298/98/101/63/– | −198 / −45% | 18/–/−216 | 3/7/41/−6 | –/−255 | 379/197/150/32 |
| 3 | 755/–/66/32 | 137/300/132/106/72/– | 102 / 12% | 18/3/82 | 4/9/61/−6 | –/22 | 438/196/150/92 |
| 4 | 988/234/132/21 | 210/287/172/110/83/46 | 461 / 34% | 17/16/429 | 5/12/76/−6 | –/351 | 513/194/150/170 |
| 5 | 950/800/193/8 | 292/266/216/116/95/173 | 785 / 40% | 17/27/741 | 7/20/85/−1 | –/644 | 612/195/150/267 |
| 6 | 842/1,188/223/3 | 337/267/242/120/105/256 | 918 / 41% | 17/32/870 | 10/25/44/−4 | 30/845 | 666/194/180/291 |
| 7 | 733/1,551/219/1 | 373/274/264/123/114/326 | 1,016 / 41% | 20/47/949 | 13/32/35/−5 | 27/927 | 714/193/208/313 |
| 8 | 627/1,835/201/– | 400/280/274/125/120/378 | 1,069 / 40% | 23/240/806 | 17/35/24/−4 | 21/789 | 751/192/229/330 |
| 9 | 500/2,001/171/– | 417/288/277/127/123/400 | 1,019 / 38% | 25/241/752 | 20/38/3/−3 | 10/744 | 768/191/239/338 |
| 10 | 510/2,040/175/– | 426/294/283/130/125/408 | 1,036 / 38% | 27/252/758 | 24/39/7/−2 | 11/749 | 789/192/250/348 |

### B. HAE and Neuropathy — $12.52 per share

Ending the cardiac program reduces costs in P2–P4, while HAE uptake and the PN launch spread the cost of the field organization. After P5, fewer previously untreated HAE patients remain. The PN product adds recurring new-patient flow, but its smaller market and profit share leave the combined margin near 23%.

| P | Sales H/C/P/K | Costs | EBIT / margin | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/FCFE | Operating balance |
|--:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 115/–/–/31 | 22/273/66/96/61/– | −380 / −261% | 9/–/−389 | 8/6/16/−6 | 75/−322 | 340/196/150/−7 |
| 2 | 404/–/–/25 | 73/254/98/98/63/– | −159 / −37% | 18/–/−177 | 3/7/44/−6 | –/−219 | 377/191/150/36 |
| 3 | 755/–/66/18 | 137/206/127/90/61/– | 214 / 26% | 18/7/190 | 4/8/67/−6 | –/125 | 433/181/150/101 |
| 4 | 988/–/132/9 | 171/167/148/85/58/14 | 480 / 43% | 17/16/448 | 5/11/45/−6 | –/402 | 464/167/150/147 |
| 5 | 950/–/193/3 | 164/147/154/82/60/31 | 501 / 44% | 17/17/467 | 6/16/2/−3 | –/458 | 457/151/150/156 |
| 6 | 842/–/223/1 | 150/139/153/81/58/38 | 438 / 41% | 17/15/407 | 8/17/−12/−5 | −5/410 | 434/137/145/152 |
| 7 | 733/–/219/– | 133/130/145/79/56/38 | 361 / 38% | 16/12/333 | 10/15/−16/−5 | −9/340 | 404/122/137/145 |
| 8 | 627/–/201/– | 116/126/136/78/54/34 | 274 / 33% | 15/17/241 | 10/13/−18/−4 | −11/250 | 374/111/126/137 |
| 9 | 500/–/171/– | 97/124/125/78/53/28 | 155 / 23% | 14/9/131 | 11/12/−22/−3 | −13/142 | 340/102/113/126 |
| 10 | 510/–/175/– | 99/127/128/80/54/29 | 157 / 23% | 13/10/135 | 11/12/1/−2 | 0/135 | 340/101/113/126 |

### C. HAE Franchise — $11.65 per share

The ATTR shutdown and strong HAE conversion lift margins through P4. From P5, falling first infusions and gradual price erosion outrun savings in field and corporate costs. New eligible patients and a smaller organization stabilize the margin near 26% by P10.

| P | Sales H/C/P/K | Costs | EBIT / margin | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/FCFE | Operating balance |
|--:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 115/–/–/31 | 22/273/66/96/61/– | −380 / −261% | 9/–/−389 | 8/6/16/−6 | 75/−322 | 340/196/150/−7 |
| 2 | 404/–/–/18 | 73/207/96/93/60/– | −110 / −26% | 18/–/−127 | 3/7/49/−6 | –/−174 | 374/184/150/40 |
| 3 | 755/–/–/7 | 125/130/120/77/49/– | 258 / 34% | 18/8/232 | 4/8/60/−6 | –/173 | 417/168/150/99 |
| 4 | 988/–/–/– | 148/97/135/74/44/– | 485 / 49% | 17/16/452 | 5/10/35/−6 | –/417 | 436/152/150/133 |
| 5 | 950/–/–/– | 133/102/137/74/46/– | 452 / 48% | 17/15/420 | 6/13/−9/−3 | –/425 | 417/138/150/129 |
| 6 | 842/–/–/– | 115/103/126/71/45/– | 374 / 44% | 17/13/345 | 7/12/−16/−5 | −9/352 | 385/123/141/121 |
| 7 | 733/–/–/– | 99/101/116/68/43/– | 298 / 41% | 16/10/272 | 8/11/−15/−5 | −10/280 | 354/109/131/113 |
| 8 | 627/–/–/– | 85/98/106/65/41/– | 224 / 36% | 15/14/196 | 8/10/−14/−4 | −9/203 | 326/98/122/106 |
| 9 | 500/–/–/– | 70/94/94/64/39/– | 130 / 26% | 14/8/108 | 9/9/−17/−3 | −11/117 | 297/89/111/97 |
| 10 | 510/–/–/– | 71/96/96/65/40/– | 133 / 26% | 12/8/113 | 9/9/1/−2 | 0/113 | 295/88/111/97 |

### D. Cardiac Rescue — $14.94 per share

Without HAE proceeds, development and cardiac launch preparation keep owner cash flow negative through P5. The margin reaches 31% as paid cardiac starts cover the fixed clinical and commercial organization. This path still pays the ATTR profit share and funds follow-up.

| P | Sales H/C/P/K | Costs | EBIT / margin | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/FCFE | Operating balance |
|--:|---:|---:|---:|---:|---:|---:|---:|
| 1 | –/–/–/31 | –/257/54/93/59/– | −439 / −1,426% | 9/–/−449 | 8/5/0/−6 | –/−440 | 316/189/75/52 |
| 2 | –/–/–/34 | –/253/40/84/53/– | −399 / −1,191% | 9/–/−408 | 2/5/4/−6 | –/−409 | 299/172/75/52 |
| 3 | –/–/66/32 | 12/254/60/83/56/– | −371 / −380% | 9/–/−380 | 3/6/8/−6 | –/−385 | 294/161/75/57 |
| 4 | –/143/132/22 | 47/240/87/90/61/15 | −247 / −83% | 8/–/−256 | 4/9/29/−6 | –/−284 | 313/152/75/85 |
| 5 | –/550/193/8 | 119/213/131/98/70/115 | −1 / 0% | 8/–/−10 | 5/14/68/−4 | –/−83 | 386/152/75/159 |
| 6 | –/922/223/3 | 180/218/161/104/79/198 | 200 / 17% | 8/6/185 | 7/19/58/−4 | 36/156 | 454/155/111/188 |
| 7 | –/1,269/219/1 | 231/228/190/107/85/266 | 373 / 25% | 12/13/348 | 10/23/49/−4 | 32/322 | 514/157/143/214 |
| 8 | –/1,558/201/– | 273/235/207/110/88/320 | 514 / 29% | 16/33/465 | 12/25/40/−3 | 27/444 | 565/159/170/236 |
| 9 | –/1,744/171/– | 306/240/216/112/89/348 | 589 / 31% | 19/38/532 | 15/27/25/−3 | 19/517 | 601/160/189/251 |
| 10 | –/1,785/175/– | 314/245/220/114/90/357 | 603 / 31% | 21/38/544 | 17/28/6/−2 | 8/537 | 616/161/198/258 |

### E. Neuropathy Rescue — $0.00 per share, unfloored −$1.64

A narrow PN launch and a smaller field team support a positive operating margin from P6. The opening cash and the resulting small franchise fail to cover the full economic cost of reaching that point. This is a viable operating business in the modeled middle case with no residual value to today’s common shares under the prescribed funding rule.

| P | Sales H/C/P/K | Costs | EBIT / margin | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/FCFE | Operating balance |
|--:|---:|---:|---:|---:|---:|---:|---:|
| 1 | –/–/–/31 | –/248/50/91/56/– | −422 / −1,369% | 9/–/−431 | 8/5/2/−6 | –/−424 | 316/188/75/53 |
| 2 | –/–/–/20 | –/161/27/60/41/– | −271 / −1,339% | 9/–/−281 | 2/4/14/−6 | –/−290 | 294/156/75/63 |
| 3 | –/–/40/10 | 7/88/31/42/28/– | −149 / −300% | 9/–/−159 | 3/4/14/−6 | –/−168 | 278/131/75/72 |
| 4 | –/–/95/4 | 16/51/33/29/16/8 | −57 / −58% | 8/–/−65 | 3/4/13/−6 | –/−73 | 228/73/75/80 |
| 5 | –/–/143/2 | 23/35/32/23/11/20 | −3 / −2% | 8/–/−11 | 3/4/10/−5 | –/−17 | 224/63/75/86 |
| 6 | –/–/154/1 | 24/27/30/20/9/25 | 17 / 11% | 8/0/8 | 3/4/3/−5 | –/10 | 215/55/75/85 |
| 7 | –/–/160/– | 25/23/29/19/8/26 | 26 / 16% | 8/0/17 | 3/4/1/−5 | –/20 | 205/48/75/82 |
| 8 | –/–/157/– | 24/22/29/18/8/26 | 26 / 17% | 8/1/17 | 4/4/0/−4 | –/20 | 197/44/75/78 |
| 9 | –/–/149/– | 24/22/29/18/8/24 | 21 / 14% | 8/1/11 | 4/4/−1/−3 | –/15 | 190/41/75/74 |
| 10 | –/–/152/– | 24/22/29/18/8/25 | 22 / 15% | 8/1/13 | 4/4/0/−2 | –/14 | 187/39/75/73 |

### F. Restricted HAE — $0.00 per share, unfloored −$1.05

Restricted coverage limits paid starts even after approval. Closing ATTR and outsourcing much of the specialist commercial footprint restores operating profitability in P5. Narrow HAE revenue leaves little annual cash after debt service and cannot repay the earlier economic outlay.

| P | Sales H/C/P/K | Costs | EBIT / margin | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/FCFE | Operating balance |
|--:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25/–/–/29 | 5/250/54/94/56/– | −413 / −773% | 9/–/−423 | 8/5/4/−6 | 75/−343 | 320/189/150/−19 |
| 2 | 66/–/–/16 | 12/164/44/71/45/– | −257 / −315% | 18/–/−274 | 2/4/17/−6 | –/−287 | 305/161/150/−6 |
| 3 | 99/–/–/7 | 16/78/32/47/28/– | −99 / −94% | 18/–/−117 | 3/4/17/−6 | –/−129 | 288/132/150/6 |
| 4 | 119/–/–/– | 18/31/27/32/18/– | −10 / −9% | 17/–/−27 | 3/3/9/−6 | –/−30 | 229/70/150/9 |
| 5 | 117/–/–/– | 16/23/23/25/12/– | 15 / 12% | 17/–/−2 | 3/3/2/−5 | –/1 | 216/60/150/6 |
| 6 | 112/–/–/– | 15/20/21/22/10/– | 21 / 19% | 17/0/4 | 3/3/0/−5 | –/9 | 203/52/150/1 |
| 7 | 105/–/–/– | 14/18/19/20/8/– | 24 / 22% | 17/0/7 | 3/3/0/−5 | –/12 | 191/45/150/−4 |
| 8 | 101/–/–/– | 14/17/18/18/8/– | 24 / 24% | 17/0/7 | 3/3/0/−4 | –/11 | 182/40/150/−8 |
| 9 | 94/–/–/– | 13/17/17/18/8/– | 18 / 19% | 17/0/1 | 3/3/−1/−3 | –/5 | 175/37/150/−12 |
| 10 | 96/–/–/– | 13/17/17/18/8/– | 19 / 20% | 17/0/2 | 3/3/0/−2 | –/4 | 173/36/150/−13 |

### G. Partner Pivot — $0.00 per share, unfloored −$0.05

Partner funding gradually replaces launch activity with contracted research. The business first earns positive operating income in P7 as licensing and services cover a small laboratory and headquarters. Existing shareholders are close to break-even before flooring, with material exposure to the timing of partner receipts.

| P | Sales H/C/P/K | Costs | EBIT / margin | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/FCFE | Operating balance |
|--:|---:|---:|---:|---:|---:|---:|---:|
| 1 | –/–/–/25 | –/178/40/85/48/– | −333 / −1,305% | 9/–/−342 | 8/4/10/−6 | –/−342 | 313/177/75/61 |
| 2 | –/–/–/27 | –/71/10/55/30/– | −141 / −528% | 9/–/−151 | 2/3/19/−6 | –/−165 | 292/142/75/75 |
| 3 | –/–/–/29 | –/25/–/29/13/– | −40 / −139% | 9/–/−50 | 2/2/10/−6 | –/−53 | 270/117/75/79 |
| 4 | –/–/–/32 | –/21/–/18/8/– | −17 / −54% | 8/–/−25 | 2/2/2/−6 | –/−22 | 211/61/75/75 |
| 5 | –/–/–/35 | –/22/–/15/7/– | −11 / −32% | 8/–/−19 | 2/2/1/−5 | –/−15 | 199/53/75/71 |
| 6 | –/–/–/42 | –/23/–/14/6/– | −3 / −7% | 8/–/−11 | 2/2/2/−5 | –/−8 | 189/47/75/67 |
| 7 | –/–/–/50 | –/24/–/14/6/– | 4 / 8% | 8/–/−4 | 2/2/2/−5 | –/−1 | 179/41/75/64 |
| 8 | –/–/–/56 | –/25/–/14/6/– | 9 / 16% | 8/0/1 | 2/2/1/−4 | –/3 | 173/37/75/61 |
| 9 | –/–/–/59 | –/25/–/14/6/– | 12 / 20% | 8/0/3 | 2/2/1/−3 | –/6 | 167/34/75/58 |
| 10 | –/–/–/60 | –/25/–/14/6/– | 13 / 22% | 8/0/4 | 2/2/0/−2 | –/6 | 164/32/75/57 |

### H. Capital Failure — $0.00 per share, unfloored −$0.36

| Period-3 recovery waterfall | USDm |
|---|---:|
| Usable cash remaining, judgment | 115.000 |
| Restricted cash available against claims, filed opening amount | 15.404 |
| Recoveries on receivables, equipment, investments and rights, judgment | 14.000 |
| Secured loan and exit costs | (79.000) |
| Trade, payroll and other priority claims | (48.000) |
| Lease settlement | (60.000) |
| Wind-down and continuing patient obligations | (27.000) |
| Residual before common-equity floor | **(69.596)** |

The opening excess assets are already reflected in the forecast residual cash. The assumed lease settlement is below the filed lease liability and supposes partial mitigation. Even $160 million of remaining usable cash, the high end screened, leaves a deficit. Timing and resale amounts are judgments, and the liens make the allocation of any unexpectedly large IP recovery decisive. [Intellia September 2026 Form 10-Q, Notes 8–10](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [OrbiMed credit agreement, security and default provisions](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-ex10_1.htm)

### I. Patent Interruption — $5.04 per share

Foreign HAE starts begin in P3. The model funds a prolonged period of low utilization and assumes rights clearance permits U.S. market entry and first cardiac treatments in P7. Sales growth and lower legal and development costs per dollar of revenue restore margins. The mature cost structure still includes a six-point rights charge and cardiac profit sharing.

| P | Sales H/C/P/K | Costs | EBIT / margin | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/FCFE | Operating balance |
|--:|---:|---:|---:|---:|---:|---:|---:|
| 1 | –/–/–/31 | –/262/53/98/58/– | −448 / −1,453% | 9/–/−457 | 8/5/−1/−6 | –/−447 | 316/191/75/51 |
| 2 | –/–/–/28 | –/246/44/91/49/– | −404 / −1,445% | 9/–/−414 | 2/5/3/−6 | –/−413 | 298/173/75/50 |
| 3 | 53/–/–/24 | 12/231/48/90/49/– | −356 / −464% | 9/–/−366 | 3/6/10/−6 | –/−372 | 290/158/75/57 |
| 4 | 128/–/–/17 | 27/198/61/91/52/– | −288 / −199% | 8/–/−296 | 4/7/13/−6 | –/−306 | 284/141/75/67 |
| 5 | 225/–/–/13 | 45/194/75/95/57/– | −233 / −98% | 8/–/−241 | 4/9/13/−5 | –/−255 | 288/133/75/81 |
| 6 | 373/–/–/10 | 74/191/91/97/63/– | −138 / −36% | 8/–/−146 | 5/11/22/−5 | 13/−156 | 306/127/88/91 |
| 7 | 500/163/–/6 | 133/190/119/102/71/19 | 30 / 4% | 10/1/20 | 7/14/45/−4 | 26/−1 | 356/129/114/112 |
| 8 | 583/381/–/3 | 196/190/142/104/80/58 | 189 / 20% | 13/12/165 | 8/18/48/−3 | 30/141 | 414/134/144/136 |
| 9 | 616/741/–/2 | 286/190/169/107/84/120 | 393 / 29% | 16/25/352 | 10/20/65/−2 | 40/319 | 498/145/184/169 |
| 10 | 640/760/–/– | 295/187/173/109/86/125 | 413 / 30% | 20/26/367 | 12/20/7/−2 | 7/361 | 510/144/191/174 |

### Size reconciliation and terminal cash flow

Every P5 and P10 forecast is within 25% of its research size. P10 matches in all eight going-concern paths. P5’s small differences come from remaining ATTR reimbursements. I’s $237.5 million includes $225 million of foreign HAE sales and $12.5 million of ATTR reimbursements. The adoption revision affects only the first two years. Period-10 growth is 1.9%–3.0%. The launches, backlog conversion and known addressable markets support that moderation, so each path uses ten periods. The long-run rate is a 2% nominal assumption with flat real volume at maturity, consistent with the Fed’s published long-run inflation anchor. [Federal Reserve September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)

Past TTM ROIC is approximately **−341.56%**, using the $434.327 million operating loss with zero modeled tax benefit divided by average operating capital of $127.159 million from the FY2025 and September 2026 snapshots. This proxy reflects expensed development and excludes treasury assets. **Each path uses `R = r = 9.70%` and reinvests `g/R = 20.61856%` of terminal NOPAT.** Candidate-specific rights can protect an approved product for a time. The forecasts assume no transferable advantage on perpetual new investment. Terminal reinvestment therefore exceeds the last explicit year’s incremental capital in several paths. That is a renewal allowance in addition to ongoing expense for the existing research organization. [Intellia FY2025 Form 10-K, balance sheets, tax notes and IP](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [Intellia September 2026 Form 10-Q, balance sheet and expense discussion](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)

| ID | P5 revenue | P10 revenue | PV of P1–P10 cash flow | Terminal NI | Terminal NOPAT | Terminal investment | Terminal net borrowing | Terminal owner cash flow | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1,950.0 | 2,724.8 | 2,125.4 | 772.3 | 793.2 | 163.5 | 90.5 | 699.3 | 3,598.4 |
| B | 1,145.5 | 684.8 | 832.2 | 110.9 | 120.3 | 24.8 | 13.7 | 99.8 | 513.4 |
| C | 950.0 | 510.0 | 790.2 | 92.6 | 101.8 | 21.0 | 11.6 | 83.2 | 428.4 |
| D | 750.3 | 1,959.8 | −373.5 | 445.5 | 462.0 | 95.3 | 52.7 | 403.0 | 2,073.6 |
| E | 144.8 | 151.8 | −778.0 | 10.9 | 17.1 | 3.5 | 2.0 | 9.3 | 47.8 |
| F | 117.0 | 96.0 | −648.9 | 2.3 | 14.8 | 3.0 | 1.7 | 0.9 | 4.7 |
| G | 35.0 | 60.0 | −512.5 | 3.7 | 9.9 | 2.0 | 1.1 | 2.8 | 14.2 |
| I | 237.5 | 1,400.0 | −1,146.6 | 300.3 | 316.2 | 65.2 | 36.1 | 271.2 | 1,395.3 |

Each going-concern value adds $490.3185 million of excess assets to the two present-value columns, divides by 146.656668 million shares and applies the equity floor. H uses its separate recovery waterfall.

## 3. Material assumptions

All forward inputs are judgments unless a contractual or filed figure is identified. Screened ranges vary one input at a time. Multipliers apply to the specified path or cost curve, with clinical outcome probabilities held at the research weights. The complete ranges and unrounded recalculations are in the [screening results](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/02-model-screen.csv).

| Assumption and outcomes | Model value | Basis |
|---|---|---|
| HAE starts and timing, A/B/C/F/I | A/B/C paid starts in P1–P10 are **125, 430, 795, 1,040, 1,000, 905, 805, 705, 585, 600**. F starts at 35 and ends at 160. I first doses in P3 and ends at 800 after rights clearance. Screened volume factors 0.69–1.32 and timing 0.15 years earlier to 0.65 years later. | HAE has a prevalent backlog and real clinical differentiation, with proof of approval-to-paid-start friction from adjacent launches and payer rules. [Intellia HAELO publication, Results](https://pubmed.ncbi.nlm.nih.gov/42294842/), [Centene Dawnzera policy, Section I](https://www.ambetterhealth.com/content/dam/centene/policies/pharmacy-policies/phar/CP.PHAR.717.pdf) |
| HAE net price, A/B/C/F/I | A/B/C $0.92m initially, $0.95m in P5, $0.85m in P10. F $0.65m/$0.60m in P5/P10. I $0.75m/$0.80m. Screened at 0.70–1.22×. | Replaced prophylaxis costs support a substantial one-time payment. Persistent rescue prescribing, contracting and territory mix reduce realizable proceeds. [KalVista claims analysis, Table 3](https://www.kalvista.com/wp-content/uploads/2025/03/AMCP_2025_LTP-Claims-HRU-Cost_FINAL_14Mar2025.pdf#page=1) |
| Cardiac starts and timing, A/D/I | A begins in P4 and reaches **1,600/4,800** starts in P5/P10. D starts more slowly and reaches **1,100/4,200**. I reaches **0/2,000** with the first cardiac sales in P7. Screened at 0.61–1.32× volume and 0.5 years earlier to one year later. | Clinical readout and label gate the launch. Growth in prescribers and uptake of new cardiac drugs support the middle conditional ramp after a usable label. [Intellia September 2026 Form 10-Q, MAGNITUDE](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [BridgeBio FY2025 results, Commercial Progress](https://investor.bridgebio.com/news/news-details/2026/BridgeBio-Reports-Fourth-Quarter-and-Full-Year-2025-Financial-Results-and-Commercial-Updates/default.aspx) |
| Cardiac net price, A/D/I | A/D **$0.500m/$0.425m** at P5/P10. I $0.380m in P10. Screened at 0.68–1.18×. | Annual reimbursement of the more expensive chronic alternative supports a higher one-time price, with cheaper alternatives and access conditions limiting the blended realized price. [WV Bureau for Medical Services, October 2026 ASP file, J0225](https://bms.wv.gov/media/41447/download?inline=#page=3), [ICER ATTR-CM report, pricing and value discussion](https://icer.org/news-insights/press-releases/icer-publishes-final-evidence-report-attr-cm/) |
| PN starts, timing and price, A/B/D/E | A/B/D begin in P3, with **350/380** starts in P5/P10. E reaches **260/330**. P5/P10 net price **$0.55m/$0.46m**. Screened at 0.62–1.30× starts, 0.76–1.23× price and 0.5 years earlier to one year later. | Enrollment finished ahead of the cardiac outcome, with an 18-month functional endpoint. Existing commercial therapies anchor price and adoption. [Intellia MAGNITUDE-2 enrollment release, November 4, 2026](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-completes-enrollment-phase-3-magnitude-2), [Alnylam Q3 2026 release, Amvuttra and Onpattro indications](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000074/alny2026q3earningsrelease.htm) |
| Qualified ATTR development and partner revenue, all going concerns | Recognize 25% of modeled qualified ATTR trial cost as reimbursement. G ramps other contracted revenue to **$35m/$60m** in P5/P10. Other partner revenue screened at 0.55–1.30×. | Contract terms and actual reimbursements support the accounting and the opening amounts. G requires funded replacement contracts after expiry of the original technology term. [Intellia September 2026 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia FY2025 Form 10-K, collaboration note](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm) |
| Regeneron profit settlement and product costs, product paths | Pay **25%** of modeled positive ATTR commercial profit after direct supply, distribution, assigned field costs and applicable program costs. Product costs at base prices fall from 19% to 14% for HAE and from 21% to 16% for ATTR. Manufacturing cost tracks doses, with a 4.5%-of-sales royalty allowance and an added six points for I. Non-infringing product costs screened at 0.80–1.32×. | The contract specifies profit sharing, with detailed commercial cost allocations undisclosed. Alnylam FY2025 product COGS was 22.7% including royalties. BridgeBio reports much lower costs on a different oral product. The model assumes outsourced biological supply and some scale efficiency, without assuming small-molecule cost economics. [Intellia FY2025 Form 10-K, ATTR Co/Co and license terms](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [Alnylam FY2025 Form 10-K, COGS](https://www.sec.gov/Archives/edgar/data/1178670/000162828026007497/alny-20251231.htm), [BridgeBio FY2025 Form 10-K, Cost of Goods Sold](https://www.sec.gov/Archives/edgar/data/1743881/000174388126000009/bbio-20251231.htm) |
| Cash R&D, all going concerns | P10 A/B/C/D/E/F/G/I **$294m/$127m/$96m/$245m/$22m/$17m/$25m/$187m**. Screened continuing research at 0.80–1.26×, with qualified trial cost and its reimbursement isolated. | Pivotal spending falls when indications end or succeed, while follow-up and replacement research continue. E/F/G require aggressive staffing and portfolio reductions. [Intellia September 2026 Form 10-Q, R&D expense detail](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [BridgeBio FY2025 Form 10-K, R&D variance](https://www.sec.gov/Archives/edgar/data/1743881/000174388126000009/bbio-20251231.htm) |
| Field, corporate expense and SBC, all going concerns | Field expense combines fixed budgets and 4.5% of product sales. At P10 fixed field budgets are $160m in A, $73m in C, $132m in D and $110m in I. Corporate costs range from $14m in G to $130m in A. P10 SBC ranges from $6m in G to $125m in A. Each cost curve was screened separately at 0.80–1.25×, 0.82–1.22× and 0.75–1.24×, respectively. | Intellia’s Q3 launch preparations increased overhead, and BridgeBio reported substantial first-year commercial spending. Program exits allow smaller costs, with a retained floor for medical, field and corporate support. SBC stays expensed in every period. [Intellia September 2026 Form 10-Q, G&A and SBC](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [BridgeBio FY2025 results, Operating Costs and Expenses](https://investor.bridgebio.com/news/news-details/2026/BridgeBio-Reports-Fourth-Quarter-and-Full-Year-2025-Financial-Results-and-Commercial-Updates/default.aspx) |
| Capex, D&A, working capital and leases, all going concerns | P10 capex **$39m A, $12m B, $9m C, $28m D, $4m E, $3m F, $2m G, $20m I**. After P1, D&A is 18% of opening PP&E plus 9% of current capex. Receivables run at 12.5% of product sales and 22% of collaboration sales. Inventory is 35% of product costs. Prepaids and payables rise with spending. Screened capex at 0.65–1.45× and receivables and inventory at 0.67–1.45×. | $2.902m historical TTM capex starts the forecast. The build requires tooling, inventory and credit to customers, with major manufacturing remaining outsourced. An operating lease roll-down reconciles cash rent and expense. The more focused operations assume partial footprint exit. [Intellia September 2026 Form 10-Q, balance sheet, lease schedule and manufacturing risks](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) |
| Tax, all going concerns | Historical operating losses yield no modeled immediate tax benefit. Federal statutory 21%, state blend 5%, terminal combined 24.95% after state deductibility. Start with FY2025 federal NOLs of $1,671.3m and credits of $175.5m, and state NOLs of $1,678.0m and credits of $86.4m. Apply federal loss and credit limits, model prospective loss creation and conservatively remove expiring credit pools at the first disclosed expiry year. Screened legacy availability at 50%–100%. | The company recorded a full valuation allowance. Future Section 382 status, state apportionment and expiration vintages remain uncertain. The model includes no separately estimated FY2026 tax return benefit before opening and assumes the full tax rate in the terminal year. Credit expiration and NOL consumption account for the large P8 step in A. [Intellia FY2025 Form 10-K, income-tax note, F-18–F-19](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [IRS Form 1120 instructions](https://www.irs.gov/instructions/i1120), [IRS General Business Credit instructions](https://www.irs.gov/instructions/i3800) |
| Cash, debt and long-run growth, all paths | Opening operating cash $75m, September-to-valuation draw estimated at $61.0m and screened at about $54m–$76m. Refinance cost 11.1%, screened at 9.0%–14.5%. The HAE draw screened at zero or $75m where eligible. Long-run growth 2.0%, screened at 0.5%–3.0%. H’s remaining cash screened at $75m–$160m. | The filing establishes the debt’s current rate and the restricted loan tests. Subsequent cash, refinancing terms and distress proceeds require judgments. The Fed inflation anchor supports 2% nominal growth for flat real mature volume. [Intellia September 2026 Form 10-Q, Notes 8–10](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Federal Reserve September 2026 projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) |

## 4. Follow-up research on the five key assumptions

I recorded the two-sided tests before opening the follow-up sources. The final independent reruns ranked cardiac starts, HAE starts, HAE price, cardiac price and cash R&D highest by weighted-value spread. Cardiac launch timing also matters, with **$22.39** at six months earlier versus **$18.78** at one year later. Its spread was smaller than those of the five selected inputs. [Prior evidence plan](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/02-model-evidence-plan.md), [Final one-input-at-a-time runs](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/02-model-screen.csv)

**N1. Cardiac paid starts.** BridgeBio reported **7,804 unique patient prescriptions from 1,856 prescribers** by February 20, 2026, about 15 months after Attruby’s approval. That supports the ability of a new specialist entrant to reach thousands of eligible patients. The prescriptions were written for an oral drug. They overstate what the same network could immediately convert into one-time infusions requiring patient consent, center availability and follow-up. HELIOS-B randomized 655 patients and demonstrated a hazard ratio of **0.72** for all-cause death and recurrent cardiovascular events with vutrisiran versus placebo. Blue Cross Blue Shield of Michigan’s Amvuttra policy further illustrates the role of preferred therapies and restrictions on combinations. I kept A’s **4,800** P10 cardiac starts. The observed prescriber reach supports that scale over several years, while incumbent outcomes and payer rules support keeping the earlier ramp below the oral analogue. [BridgeBio FY2025 results, Attruby Commercial Progress](https://investor.bridgebio.com/news/news-details/2026/BridgeBio-Reports-Fourth-Quarter-and-Full-Year-2025-Financial-Results-and-Commercial-Updates/default.aspx), [Fontana et al., HELIOS-B, *NEJM* Results](https://www.nejm.org/doi/full/10.1056/NEJMoa2409134), [BCBS Michigan Amvuttra policy, coverage criteria](https://www.bcbsm.com/amslibs/content/dam/public/mpr/mprsearch/pdf/2164723.pdf)

**N2. HAE paid starts.** Ionis reported **$79 million** of U.S. Dawnzera net product sales in the first nine months of 2026, including **$37 million** in Q3. That supports real switching and uptake among HAE specialists. Centene’s policy requires failure of a preferred prophylaxis option in applicable plans, with stated exceptions. The CRISPR Therapeutics filing provides a conversion example from a different one-time therapy: **147** Casgevy patients had first cell collections during 2025 and **64** patients received infusions that year. Those are different milestone cohorts, so the ratio cannot be taken as a conversion rate. They still show why patient interest and early milestones can run ahead of paid infusions. I reduced early HAE starts in A/B/C from **160 to 125** in P1 and **475 to 430** in P2. The less demanding outpatient setting and clear HAE efficacy support retaining backlog and long-run conversion. The change took weighted value from **$21.51 to $21.27**, with A moving from $42.69 to $42.37, B from $12.85 to $12.52 and C from $11.98 to $11.65. [Ionis Q3 2026 results, DAWNZERA](https://ir.ionispharma.com/news-releases/news-release-details/ionis-reports-third-quarter-2026-financial-results-and), [Centene Dawnzera policy, Section I](https://www.ambetterhealth.com/content/dam/centene/policies/pharmacy-policies/phar/CP.PHAR.717.pdf), [CRISPR Therapeutics FY2025 Form 8-K Exhibit 99.1, Hemoglobinopathies](https://www.sec.gov/Archives/edgar/data/1674416/000119312526048873/crsp-ex99_1.htm)

**N3. HAE net price.** A U.S. claims analysis put mean annual HAE costs at **$515,333** after long-term prophylaxis initiation, including **$395,845** for prophylaxis. Across its refill-pattern cohorts, mean annual prophylaxis cost ranged from roughly **$219,900 to $524,191**. Rescue use persisted, and the claims totals do not establish manufacturer revenue net of rebates. The range means the value of avoiding two to three years of chronic treatment depends heavily on which patients switch. I kept **$950,000** at P5 and **$850,000** at P10 for broad HAE because the new data support significant displaced spending and also justify a wide range. They do not establish how much of that spending a payer would commit upfront. [KalVista AMCP 2025 claims analysis, study design and Table 3](https://www.kalvista.com/wp-content/uploads/2025/03/AMCP_2025_LTP-Claims-HRU-Cost_FINAL_14Mar2025.pdf#page=1), [Oklahoma Health Care Authority February 2026 DUR packet, HAE cost comparisons and rebate limitation](https://oklahoma.gov/content/dam/ok/en/okhca/docs/about/boards-and-committees/dur/2026/february/02112026%20DUR%20Packet.pdf#page=119)

**N4. Cardiac ATTR net price.** West Virginia’s Q4 2026 public schedule lists **$5,008.939 per milligram** for vutrisiran. At the labeled 25 mg every three months, that is **$500,894 annualized** at the published payment limit. It is a payment benchmark on a newer chronic alternative. Older stabilizer economics and payer preferences can make the avoided spending substantially smaller. Public payment limits also differ from confidential global net manufacturer proceeds. I kept the **$500,000 P5 and $425,000 P10** blend in A and D, and **$380,000 in I**. Higher prices need a durable comparative benefit and coverage that displaces costly existing treatment. [WV Bureau for Medical Services, October 2026 payment limit file, J0225](https://bms.wv.gov/media/41447/download?inline=#page=3), [FDA Amvuttra label, §2](https://www.accessdata.fda.gov/drugsatfda_docs/label/2025/215515s005lbl.pdf), [BCBS Michigan Amvuttra policy, preferred drug and combination rules](https://www.bcbsm.com/amslibs/content/dam/public/mpr/mprsearch/pdf/2164723.pdf)

**N5. Continuing cash R&D.** BridgeBio cut reported R&D by **$54.5 million** in FY2025, including **$32.4 million** of external reductions, after approval and portfolio reprioritization. That supports taking named trial costs out when a program reaches launch or closes. Alnylam increased trial spending after becoming profitable and launching in cardiac ATTR, including the next generation of ATTR trials. That supports continuing investment to defend a franchise. I kept A’s **$294 million** P10 cash R&D, C’s **$96 million**, and the narrower path budgets. The filings support the direction of the fade and the need for ongoing spending. They cannot settle the scale of Intellia’s eventual portfolio or postmarketing obligations. [BridgeBio FY2025 Form 10-K, R&D variance](https://www.sec.gov/Archives/edgar/data/1743881/000174388126000009/bbio-20251231.htm), [Alnylam FY2025 Form 10-K, R&D and Liquidity](https://www.sec.gov/Archives/edgar/data/1178670/000162828026007497/alny-20251231.htm)

## 5. Persistence, evidence, sensitivities and outcomes

### Persistence

| ID | Last period and its operating margin | What the margin rests on | Moat beyond it | Return on new capital R | Benchmark or peer for R |
|---|---|---|---|---:|---|
| A | P10, **38.0%** | Large cardiac franchise, mature contract supply and spread field overhead, offset by profit sharing and $294m of cash R&D. | No qualifying moat on new investment. Product-specific rights are finite. | 9.70% | None at `r` |
| B | P10, **22.9%** | Smaller permanent organization covering HAE and PN, with lower HAE backlog revenue and PN profit sharing. | No qualifying moat on new investment. | 9.70% | None at `r` |
| C | P10, **26.1%** | HAE supports dedicated field coverage and a small replacement portfolio after ATTR exit. | No qualifying moat on new investment. | 9.70% | None at `r` |
| D | P10, **30.8%** | Cardiac scale finances continued clinical and commercial spending, with concentrated exposure to ATTR competition and profit sharing. | No qualifying moat on new investment. | 9.70% | None at `r` |
| E | P10, **14.7%** | Small partner-assisted PN organization after steep cost reductions. | No qualifying moat on new investment. | 9.70% | None at `r` |
| F | P10, **20.1%** | Restricted HAE sales support outsourced field and supply costs. Debt service leaves little residual income. | No qualifying moat on new investment. | 9.70% | None at `r` |
| G | P10, **21.6%** | Funded research, license and milestone recognition covering a reduced laboratory footprint. | Scoped existing licenses carry no modeled premium return on new capital. | 9.70% | None at `r` |
| I | P10, **29.5%** | Foreign and late U.S. uptake spreads costs, with persistent royalties and Regeneron profit sharing. | No qualifying moat on new investment. | 9.70% | None at `r` |

### Evidence

Range prices are in USD millions per infusion. The weighted values vary the whole relevant price, starts or cost curve. They use the final model for all other inputs.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence | Figure after and why |
|---|---|---|---|---|---|---|
| N1 | Cardiac ATTR starts, A/D/I | A P10 **4,800**, range **2,928–6,336** | **$13.60 / $27.56** | More verified paid starts and accessible sites raise it. Preferred-drug requirements, limited eligible patients or better competing efficacy lower it. | [BridgeBio FY2025 Commercial Progress](https://investor.bridgebio.com/news/news-details/2026/BridgeBio-Reports-Fourth-Quarter-and-Full-Year-2025-Financial-Results-and-Commercial-Updates/default.aspx), [HELIOS-B Results](https://www.nejm.org/doi/full/10.1056/NEJMoa2409134), [BCBS Michigan coverage criteria](https://www.bcbsm.com/amslibs/content/dam/public/mpr/mprsearch/pdf/2164723.pdf) | **Kept.** Prescription breadth supports the eventual scale. It leaves infusion conversion unsettled. |
| N2 | HAE paid starts, A/B/C/F/I | A/B/C P10 **600**, range **414–792**. Final P1/P2 **125/430**, screened at about **86–165 / 297–568**. | **$14.45 / $28.09** | Fast funded HAE conversions raise it. Prior-treatment gates or slower progression to infusion lower it. | [Ionis Q3 2026 launch data](https://ir.ionispharma.com/news-releases/news-release-details/ionis-reports-third-quarter-2026-financial-results-and), [Centene Dawnzera policy](https://www.ambetterhealth.com/content/dam/centene/policies/pharmacy-policies/phar/CP.PHAR.717.pdf), [CRISPR Therapeutics FY2025 Casgevy experience](https://www.sec.gov/Archives/edgar/data/1674416/000119312526048873/crsp-ex99_1.htm) | **Reduced P1/P2.** Administrative gates change the early paid ramp. Kept later starts. |
| N3 | HAE realized net price, A/B/C/F/I | A/B/C P10 **$0.850m**, range **$0.595m–$1.037m** | **$13.82 / $26.57** | Sustained avoidance of expensive prevention raises it. Low pre-treatment spend, rebates or persistent rescue use lower it. | [KalVista claims analysis, Table 3](https://www.kalvista.com/wp-content/uploads/2025/03/AMCP_2025_LTP-Claims-HRU-Cost_FINAL_14Mar2025.pdf#page=1), [Oklahoma DUR HAE comparisons](https://oklahoma.gov/content/dam/ok/en/okhca/docs/about/boards-and-committees/dur/2026/february/02112026%20DUR%20Packet.pdf#page=119) | **Kept.** Observed costs support a substantial price. Actual net contracts and durability still determine the ceiling. |
| N4 | Cardiac realized net price, A/D/I | A/D P10 **$0.425m**, range **$0.289m–$0.502m** | **$13.97 / $25.36** | Replacing higher-priced silencing for several years raises it. Preferred lower-cost alternatives, rebates and limited substitution lower it. | [WV Q4 2026 ASP schedule, J0225](https://bms.wv.gov/media/41447/download?inline=#page=3), [FDA Amvuttra label, dosage](https://www.accessdata.fda.gov/drugsatfda_docs/label/2025/215515s005lbl.pdf), [BCBS Michigan coverage criteria](https://www.bcbsm.com/amslibs/content/dam/public/mpr/mprsearch/pdf/2164723.pdf) | **Kept.** The reimbursement benchmark supports the order of magnitude. Payer-specific displacement remains unsettled. |
| N5 | Continuing cash R&D, all going concerns | A P10 **$294m**, range **$235m–$370m**. Other paths use the same 0.80–1.26× test. | **$23.29 / $18.65** | Multiple required trials and sustained safety obligations raise cost. Verified postapproval closeouts and partner-funded research lower it. | [BridgeBio FY2025 Form 10-K, R&D variance](https://www.sec.gov/Archives/edgar/data/1743881/000174388126000009/bbio-20251231.htm), [Alnylam FY2025 Form 10-K, R&D](https://www.sec.gov/Archives/edgar/data/1178670/000162828026007497/alny-20251231.htm) | **Kept.** The analogues justify trial-specific reductions and ongoing replacement research, with different budgets by portfolio size. |

### Sensitivities

In the ratios-held case, the operating margin, capex, D&A and working-capital ratios stay at the listed mature or pre-fade year through period 10. Terminal investment in each rerun follows the same `g/R` rule. The no-new-borrowing test removes incremental draws and retains refinancing of the existing debt. H is floored at zero in each rerun.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $49.50 | $36.81 | $39.23 | $44.02, P8 |
| B | $13.81 | $11.46 | $12.07 | $17.20, P5 |
| C | $12.76 | $10.74 | $11.28 | $15.75, P4 |
| D | $18.69 | $12.07 | $13.12 | $14.03, P8 |
| E | $0.00 | $0.00 | $0.00 | $0.00, P6 |
| F | $0.00 | $0.00 | $0.00 | $0.00, P6 |
| G | $0.00 | $0.00 | $0.00 | $0.00, P7 |
| H | $0.00 | $0.00 | $0.00 | $0.00 |
| I | $7.31 | $3.35 | $3.80 | $4.80, P9 |
| **Probability-weighted** | **$24.68** | **$18.60** | **$19.79** | **$23.47** |

### Outcome table

| ID | Name | Probability | Unfloored per share | Per-share value |
|---|---|---:|---:|---:|
| A | Dual Franchise | 0.35 | $42.37 | $42.37 |
| B | HAE and Neuropathy | 0.15 | $12.52 | $12.52 |
| C | HAE Franchise | 0.25 | $11.65 | $11.65 |
| D | Cardiac Rescue | 0.10 | $14.94 | $14.94 |
| E | Neuropathy Rescue | 0.02 | −$1.64 | $0.00 |
| F | Restricted HAE | 0.03 | −$1.05 | $0.00 |
| G | Partner Pivot | 0.02 | −$0.05 | $0.00 |
| H | Capital Failure | 0.05 | −$0.36 | $0.00 |
| I | Patent Interruption | 0.03 | $5.04 | $5.04 |
| **Total** | **Probability-weighted value** | **1.00** |  | **$21.27** |