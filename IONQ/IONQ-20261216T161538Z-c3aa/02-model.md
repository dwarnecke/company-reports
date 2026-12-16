**Constants** | Valuation date **December 16, 2026** | \(r=0.0484+0.0462=\mathbf{0.0946}\) exactly | Treasury 10-year nominal par yield dated December 15, 2026 | Damodaran trailing-12-month adjusted-payout U.S. equity premium dated December 1, 2026 | **531.286892 million diluted shares** | **$3,459.263435 million net excess assets** | \(L=95.506/5,447.665\), or **1.753154792%** | USD millions except per-share amounts, percentages and unit prices. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 15 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?%3Bfield_tdr_date_value=2025&page=29&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, December 1 reading](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text)

## 1. Outcome schedules and valuation

**Probability-weighted value is $2.20 per share.** The two Platform Leader outcomes contribute about $1.50 of that value at a combined 20% probability. The specialist outcomes produce positive operating margins eventually, but most of that value is consumed by the cash required to reach them. The model retains the research probabilities.

All external sources were retrieved December 16, 2026. Filed figures are identified as such. Forecast inputs, estimated asset realizations and operating assumptions are judgments. Schedule outputs and comparisons are derived. The [PowerShell model](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261216T161538Z-c3aa/workings/02-model-dcf.ps1) contains the inputs and calculations. The [annual schedules](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261216T161538Z-c3aa/workings/02-model-final-schedules.csv) include each revenue driver, operating expense, tax line, investment line and balance-sheet account. All 100 annual balance sheets and owner cash-flow calculations reconcile before rounding.

### Opening bridge and common first period

- **Revenue.** The $510 million FY2026 guidance midpoint less $318.549 million reported through September implies $191.451 million for Q4. The model assigns $55 million to computing, $21.451 million to adjacent products and $115 million to foundry. It takes the final 15 of 92 days of that quarter and adds FY2027 revenue of $945 million, less the final 15 of 92 days of an estimated $270 million Q4 2027. That gives **$932.193 million** for P1, ending December 16, 2027. The FY2027 judgment comprises $300 million of compute, $165 million of adjacent products and $480 million of external foundry. It allows for a full foundry year, Elisity and system milestones. The $1.168 billion September backlog contains unfunded orders, and its expected twelve-month release of $584 million begins before the valuation date. The gap between that release and the P1 forecast requires additional orders and current-period sales. Foundry revenue of $480 million is below the approximately $501 million annualized external Q3 contribution. The forecast allows for government program stops, the exclusion of internal sales and a less favorable mix. Quarterly product splits and the daily stub allocation are estimates. [IonQ November 5 results, financial guidance](https://www.ionq.com/news/ionq-announces-record-3q26-revenues-and-raises-fy2026-guidance-to-505---515-million-as-backlog-grows-to-1-2-billion) · [IonQ Q3 Form 10-Q, Notes 16, 22 and 23](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) · [SkyWater June 2026 Form 10-Q, MD&A, segment results and stop-work orders](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000031/skyt-20260628.htm)
- **Cash and financing.** The opening bridge is $1,662.394 million of September liquid assets plus $1,990 million of October net issuance proceeds, less $200.870 million of estimated pre-valuation cash use and a $120 million operating reserve. It adds $124.866 million for half the filed strategic-investment balance and $14.126 million of accrued investment interest. It deducts $7.269 million for the pension obligation and $3.984 million of prior acquisition liabilities. The cash-use estimate is 77/92 of a $240 million Q4 net outflow. It includes operating and investment cash use and estimated scheduled payments before the valuation date. The exact December cash balance was unavailable. The Elisity closing was stock-funded. I estimate its opening purchase accounting at $230 million of acquired intangibles and $900 million of goodwill as a placeholder for the pending allocation. Restricted cash and the intragroup facility financing receivable receive no excess-asset credit. [IonQ Q3 Form 10-Q, balance sheet, strategic investments, accrued liabilities, and Notes 13, 20 and 23](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) · [IonQ November acquisition Form 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449779/ionq-20261103.htm)
- **Capital claims.** September financing debt consists of $67.114 million principal and $28.392 million of finance leases. Operating leases stay in operating costs, with the net right-of-use asset and liability in operating capital. Customer advances, trade balances and the acquisition-related contract liability stay operating. The pension and prior purchase consideration are deducted in excess assets. Existing financing begins at an estimated $93.834 million after scheduled pre-date principal. I charge interest on opening debt and refinance existing debt at 6.84% from P5, after using 7.0% on opening financing in P1–4. Net borrowing is \(L\) times net investment, including repayment when net investment is negative. Existing financing is carried through the forecast and terminal interest charge. The no-new-borrowing test holds existing financing in place. Owners supply operating shortfalls and receive surpluses with the share count fixed. The count carries over research’s options, restricted awards, expected PSUs, prefunded warrants and customer warrants. Series A, B and C warrants and the Elisity earnout are outside that fixed count. The model assigns no separate option time value to the high-strike private warrants. Potential dilution from those instruments remains a limitation. [IonQ Q3 Form 10-Q, Notes 13–14 and 17–20](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) · [IonQ October financing Form 8-K, warrant terms](https://www.sec.gov/Archives/edgar/data/1824920/000119312526424230/ionq-20261014.htm) · [IonQ November 13 Form 424B7, shares outstanding](https://www.sec.gov/Archives/edgar/data/1824920/000119312526461012/ionq-20261113.htm)
- **P1 earnings.** On $932.2 million revenue, modeled cash direct costs are $194.1 million compute, $107.0 million adjacent and $363.0 million foundry. Engineering is $361.8 million before SBC, cash selling and administration are $300 million, SBC is $445 million, and D&A is about $502 million. That produces **−$1,341 million EBIT**, **−$1,352 million net income to common** and **−$990 million owner cash flow**. The quarterly comparison is $173.831 million revenue, $433.075 million operating loss and $127.642 million D&A in Q3. A full foundry year and more systems improve absorption, while acquired depreciation and amortization persist. The model excludes warrant marks, investment income and close-specific gains and expenses. It keeps recurring staffing costs, including SBC, and includes cash needed for the planned operating transitions. [IonQ Q3 Form 10-Q, statements of operations, Notes 3, 17 and 22 and MD&A](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

### Reading the schedules

`NI` is normalized income to common after interest, cash taxes and minority income. Working-capital investment, other investment and net borrowing are in that order in the combined column. `IC / debt / equity` is the closing operating balance sheet condensed to net invested capital, financing debt and balancing owner equity. The balance-sheet roll holds operating cash at its minimum and treats positive owner cash flow as a distribution and negative owner cash flow as a contribution. Minority income is charged at 0.75% of external foundry revenue as a proxy for minority distributions.

A and B run **20 years**. The compute revenue still growing beyond P10 merits an explicit transition to mature spending and replacement economics. C runs **10 years**, with research-oriented computing and security or foundry growth already approaching mature rates. P5 includes the **13.6%** industry-depth foundry trough, with partial weakness in P4 and P6. The 20-year cases include a second trough in P14. The last three years move toward a full-cycle foundry load with a 2.32% adjustment to an otherwise unshocked year. The year immediately after the forecast uses the final operating margin, fully taxed income and \(g=3.0\%\). It resets total net investment to the required \(g/R\) formula. That implies terminal gross capex of about **$2.35bn, $2.25bn, $0.59bn, $0.51bn, $0.14bn and $0.09bn** for A1 through C2, respectively, if final D&A intensity and working-capital relationships persist. In the A cases this is above explicit final-year capex because the perpetual reinvestment rule requires more recurring capital for the earnings base they reach. [TrendForce 2023 full-year top-ten foundry revenue, annual decline](https://www.trendforce.com/presscenter/news/20240312-12072.html) · [Federal Reserve December 2026 projections, longer-run real growth and PCE inflation](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm)

### A1 | Platform Leader

P5 revenue is **$2.700bn** and P10 is **$8.003bn**, against research’s $2.70bn and $8.00bn. Qualified foundry programs continue. Hosted compute grows from 85 billed QPU equivalents at P5 to 460 at P10 as more buyers move from system development into production usage. Higher utilization and support revenue improve absorption, while the case still funds successive machine generations and third-party fab capacity. Owner cash flow first turns positive in P11.

| P | Compute / adjacent / fab | EBIT % | NI | D&A | Capex | WC / other / borrow | Owner CF | PV CF | End IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 293 / 161 / 478 | -143.9 | -1,352 | 502 | 112 | -23 / 45 / -6 | -990 | -904 | 6,138 / 87 / 6,051 |
| 2 | 470 / 215 / 521 | -90.5 | -1,101 | 423 | 203 | 55 / 33 / -2 | -972 | -811 | 6,006 / 85 / 5,921 |
| 3 | 703 / 288 / 575 | -57.4 | -910 | 372 | 262 | 28 / 24 / -1 | -853 | -651 | 5,948 / 84 / 5,864 |
| 4 | 1,030 / 394 / 626 | -38.2 | -794 | 340 | 346 | -2 / 17 / 0 | -815 | -568 | 5,969 / 84 / 5,885 |
| 5 | 1,500 / 551 / 649 | -29.8 | -816 | 353 | 465 | -35 / 10 / 2 | -901 | -574 | 6,056 / 86 / 5,970 |
| 6 | 1,978 / 591 / 788 | -22.1 | -753 | 387 | 527 | -26 / 5 / 2 | -871 | -506 | 6,175 / 88 / 6,087 |
| 7 | 2,684 / 649 / 921 | -14.4 | -626 | 432 | 696 | -40 / 0 / 4 | -846 | -449 | 6,399 / 92 / 6,307 |
| 8 | 3,603 / 722 / 995 | -7.5 | -416 | 491 | 873 | 8 / 0 / 7 | -800 | -388 | 6,790 / 99 / 6,691 |
| 9 | 4,766 / 810 / 1,057 | -0.8 | -67 | 554 | 1,084 | 18 / 0 / 10 | -604 | -268 | 7,337 / 108 / 7,228 |
| 10 | 6,002 / 900 / 1,101 | 5.5 | 400 | 612 | 1,235 | 32 / 0 / 11 | -244 | -99 | 7,992 / 120 / 7,872 |
| 11 | 6,962 / 968 / 1,158 | 7.4 | 612 | 724 | 1,242 | 8 / 0 / 9 | 95 | 35 | 8,518 / 129 / 8,389 |
| 12 | 7,980 / 1,036 / 1,216 | 9.5 | 886 | 829 | 1,373 | 10 / 0 / 10 | 342 | 115 | 9,072 / 139 / 8,933 |
| 13 | 9,037 / 1,105 / 1,218 | 11.6 | 1,205 | 937 | 1,494 | 11 / 0 / 10 | 647 | 200 | 9,640 / 149 / 9,491 |
| 14 | 10,110 / 1,173 / 1,153 | 12.0 | 1,376 | 1,047 | 1,601 | 10 / 0 / 10 | 823 | 232 | 10,204 / 159 / 10,045 |
| 15 | 11,170 / 1,241 / 1,311 | 12.6 | 1,453 | 1,157 | 1,720 | 15 / 0 / 10 | 886 | 228 | 10,781 / 169 / 10,612 |
| 16 | 12,188 / 1,307 / 1,454 | 13.1 | 1,465 | 1,268 | 1,821 | 16 / 0 / 10 | 905 | 213 | 11,350 / 179 / 11,171 |
| 17 | 13,130 / 1,371 / 1,515 | 13.5 | 1,624 | 1,374 | 1,895 | 16 / 0 / 9 | 1,097 | 236 | 11,887 / 188 / 11,698 |
| 18 | 13,965 / 1,432 / 1,562 | 13.9 | 1,775 | 1,473 | 1,944 | 17 / 0 / 9 | 1,296 | 255 | 12,374 / 197 / 12,177 |
| 19 | 14,660 / 1,490 / 1,609 | 14.4 | 1,915 | 1,561 | 1,967 | 17 / 0 / 7 | 1,498 | 269 | 12,798 / 204 / 12,594 |
| 20 | 15,188 / 1,544 / 1,654 | 14.7 | 2,037 | 1,635 | 1,964 | 17 / 0 / 6 | 1,697 | 278 | 13,144 / 210 / 12,934 |

### A2 | Leader Retrenches

P5 is **$2.251bn** and P10 is **$7.252bn**, against $2.25bn and $7.25bn. Compute and adjacent sales follow A1. Foundry migration is concentrated in P3–5. Fixed costs and exit expense compress margins through P6, followed by a smaller retained footprint. A2’s value is modestly higher because the modeled savings in merchant fab investment and central costs exceed the forgone contribution. This comparison is sensitive to the renewals’ incremental margins and the ability to remove fixed costs.

| P | Compute / adjacent / fab | EBIT % | NI | D&A | Capex | WC / other / borrow | Owner CF | PV CF | End IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 293 / 161 / 478 | -143.9 | -1,352 | 502 | 112 | -23 / 45 / -6 | -990 | -904 | 6,138 / 87 / 6,051 |
| 2 | 470 / 215 / 460 | -96.3 | -1,112 | 422 | 185 | 49 / 33 / -3 | -960 | -802 | 5,984 / 85 / 5,899 |
| 3 | 703 / 288 / 419 | -65.1 | -928 | 366 | 231 | 22 / 24 / -2 | -841 | -641 | 5,895 / 83 / 5,811 |
| 4 | 1,030 / 394 / 309 | -47.4 | -831 | 329 | 295 | -11 / 17 / 0 | -804 | -560 | 5,867 / 83 / 5,784 |
| 5 | 1,500 / 551 / 200 | -36.5 | -831 | 333 | 394 | -31 / 10 / 1 | -869 | -553 | 5,907 / 83 / 5,823 |
| 6 | 1,978 / 591 / 245 | -27.2 | -775 | 359 | 456 | -22 / 5 / 1 | -853 | -496 | 5,986 / 85 / 5,901 |
| 7 | 2,684 / 649 / 289 | -17.4 | -638 | 396 | 617 | -31 / 0 / 3 | -824 | -438 | 6,175 / 88 / 6,087 |
| 8 | 3,603 / 722 / 314 | -9.2 | -435 | 448 | 790 | 6 / 0 / 6 | -778 | -377 | 6,524 / 94 / 6,430 |
| 9 | 4,766 / 810 / 335 | -1.4 | -93 | 504 | 999 | 16 / 0 / 9 | -594 | -263 | 7,034 / 103 / 6,931 |
| 10 | 6,002 / 900 / 350 | 5.5 | 368 | 556 | 1,150 | 30 / 0 / 11 | -244 | -99 | 7,658 / 114 / 7,544 |
| 11 | 6,962 / 968 / 368 | 7.6 | 580 | 662 | 1,148 | 7 / 0 / 9 | 96 | 36 | 8,150 / 123 / 8,027 |
| 12 | 7,980 / 1,036 / 387 | 9.9 | 855 | 761 | 1,274 | 9 / 0 / 9 | 342 | 116 | 8,672 / 132 / 8,540 |
| 13 | 9,037 / 1,105 / 387 | 12.1 | 1,180 | 865 | 1,395 | 11 / 0 / 9 | 649 | 200 | 9,213 / 141 / 9,072 |
| 14 | 10,110 / 1,173 / 367 | 12.7 | 1,366 | 971 | 1,506 | 10 / 0 / 10 | 829 | 234 | 9,759 / 151 / 9,608 |
| 15 | 11,170 / 1,241 / 417 | 13.2 | 1,494 | 1,077 | 1,614 | 13 / 0 / 10 | 954 | 246 | 10,308 / 160 / 10,148 |
| 16 | 12,188 / 1,307 / 463 | 13.8 | 1,449 | 1,182 | 1,705 | 14 / 0 / 9 | 921 | 217 | 10,845 / 170 / 10,675 |
| 17 | 13,130 / 1,371 / 482 | 14.3 | 1,614 | 1,283 | 1,774 | 15 / 0 / 9 | 1,117 | 240 | 11,351 / 179 / 11,172 |
| 18 | 13,965 / 1,432 / 497 | 14.8 | 1,773 | 1,377 | 1,820 | 16 / 0 / 8 | 1,322 | 260 | 11,810 / 187 / 11,623 |
| 19 | 14,660 / 1,490 / 512 | 15.3 | 1,921 | 1,460 | 1,840 | 16 / 0 / 7 | 1,531 | 275 | 12,207 / 194 / 12,013 |
| 20 | 15,188 / 1,544 / 526 | 15.8 | 2,052 | 1,529 | 1,834 | 16 / 0 / 6 | 1,737 | 285 | 12,527 / 199 / 12,328 |

### B1 | Specialist Supplier

P5 is **$1.649bn** and P10 is **$3.200bn**, against $1.65bn and $3.20bn. Another supplier leads on broad utility, while IonQ grows selected installations, service and hosted access. Fewer applications and lower usage keep the hosted cost ratio above A. Positive operating income arrives in P12. Owner cash flow turns positive in P15 after continued fleet and fab investment.

| P | Compute / adjacent / fab | EBIT % | NI | D&A | Capex | WC / other / borrow | Owner CF | PV CF | End IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 293 / 161 / 478 | -143.9 | -1,352 | 502 | 112 | -23 / 45 / -6 | -990 | -904 | 6,138 / 87 / 6,051 |
| 2 | 358 / 192 / 504 | -102.8 | -1,094 | 418 | 141 | 41 / 33 / -4 | -894 | -746 | 5,935 / 84 / 5,851 |
| 3 | 442 / 234 / 536 | -70.8 | -869 | 353 | 164 | 20 / 24 / -3 | -727 | -554 | 5,789 / 81 / 5,708 |
| 4 | 557 / 293 / 558 | -47.7 | -683 | 304 | 196 | 1 / 17 / -2 | -595 | -415 | 5,700 / 80 / 5,620 |
| 5 | 720 / 378 / 550 | -34.1 | -574 | 290 | 238 | -13 / 10 / -1 | -520 | -331 | 5,645 / 79 / 5,567 |
| 6 | 839 / 409 / 649 | -26.6 | -516 | 290 | 245 | -15 / 5 / -1 | -462 | -268 | 5,590 / 78 / 5,512 |
| 7 | 1,007 / 454 / 741 | -19.6 | -443 | 292 | 291 | -20 / 0 / 0 | -422 | -224 | 5,569 / 77 / 5,492 |
| 8 | 1,214 / 510 / 786 | -13.7 | -355 | 293 | 333 | 6 / 0 / 1 | -400 | -194 | 5,615 / 78 / 5,537 |
| 9 | 1,458 / 579 / 823 | -7.5 | -228 | 281 | 378 | 8 / 0 / 2 | -331 | -147 | 5,720 / 80 / 5,640 |
| 10 | 1,701 / 650 / 850 | -1.4 | -59 | 252 | 406 | 12 / 0 / 3 | -222 | -90 | 5,886 / 83 / 5,803 |
| 11 | 1,860 / 689 / 894 | -0.3 | -23 | 279 | 406 | 3 / 0 / 2 | -151 | -56 | 6,016 / 85 / 5,931 |
| 12 | 2,023 / 729 / 939 | 1.0 | 23 | 304 | 431 | 4 / 0 / 2 | -105 | -36 | 6,147 / 88 / 6,059 |
| 13 | 2,187 / 768 / 940 | 2.2 | 70 | 329 | 451 | 4 / 0 / 2 | -54 | -17 | 6,273 / 90 / 6,183 |
| 14 | 2,351 / 808 / 890 | 2.5 | 85 | 352 | 465 | 3 / 0 / 2 | -29 | -8 | 6,389 / 92 / 6,297 |
| 15 | 2,511 / 848 / 1,012 | 3.3 | 127 | 375 | 496 | 6 / 0 / 2 | 3 | 1 | 6,515 / 94 / 6,421 |
| 16 | 2,666 / 888 / 1,123 | 4.1 | 169 | 399 | 524 | 6 / 0 / 2 | 40 | 9 | 6,647 / 96 / 6,550 |
| 17 | 2,814 / 927 / 1,169 | 4.7 | 203 | 423 | 544 | 5 / 0 / 2 | 79 | 17 | 6,773 / 98 / 6,674 |
| 18 | 2,951 / 965 / 1,206 | 5.2 | 234 | 446 | 560 | 6 / 0 / 2 | 116 | 23 | 6,893 / 101 / 6,792 |
| 19 | 3,076 / 1,002 / 1,242 | 5.8 | 269 | 467 | 575 | 6 / 0 / 2 | 158 | 28 | 7,006 / 103 / 6,903 |
| 20 | 3,187 / 1,039 / 1,276 | 6.3 | 307 | 488 | 587 | 6 / 0 / 2 | 203 | 33 | 7,111 / 104 / 7,006 |

### B2 | Specialist Retrenches

P5 is **$1.298bn** and P10 is **$2.651bn**, against $1.30bn and $2.65bn. The B1 compute path survives the merchant transfer. Per-unit foundry overhead rises while capacity adjusts. Post-transition capex and fixed costs are lower, while specialist computing remains profitable only after the installed base becomes large enough to earn back ongoing development and distribution costs.

| P | Compute / adjacent / fab | EBIT % | NI | D&A | Capex | WC / other / borrow | Owner CF | PV CF | End IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 293 / 161 / 478 | -143.9 | -1,352 | 502 | 112 | -23 / 45 / -6 | -990 | -904 | 6,138 / 87 / 6,051 |
| 2 | 358 / 192 / 460 | -108.0 | -1,101 | 417 | 131 | 36 / 33 / -4 | -888 | -741 | 5,921 / 84 / 5,837 |
| 3 | 442 / 234 / 419 | -79.6 | -882 | 350 | 145 | 15 / 24 / -3 | -719 | -548 | 5,755 / 81 / 5,674 |
| 4 | 557 / 293 / 309 | -60.9 | -716 | 297 | 162 | -7 / 17 / -2 | -593 | -413 | 5,630 / 78 / 5,551 |
| 5 | 720 / 378 / 200 | -44.7 | -589 | 277 | 190 | -11 / 10 / -2 | -503 | -320 | 5,542 / 77 / 5,466 |
| 6 | 839 / 409 / 234 | -35.6 | -536 | 272 | 194 | -12 / 5 / -1 | -453 | -263 | 5,458 / 75 / 5,382 |
| 7 | 1,007 / 454 / 265 | -25.6 | -449 | 268 | 234 | -12 / 0 / -1 | -405 | -215 | 5,412 / 75 / 5,338 |
| 8 | 1,214 / 510 / 280 | -17.8 | -366 | 263 | 274 | 5 / 0 / 0 | -381 | -185 | 5,428 / 75 / 5,353 |
| 9 | 1,458 / 579 / 292 | -10.1 | -243 | 246 | 317 | 7 / 0 / 1 | -319 | -142 | 5,506 / 76 / 5,430 |
| 10 | 1,701 / 650 / 300 | -2.6 | -79 | 212 | 345 | 10 / 0 / 3 | -219 | -89 | 5,649 / 79 / 5,570 |
| 11 | 1,860 / 689 / 316 | -1.1 | -41 | 236 | 337 | 3 / 0 / 2 | -144 | -53 | 5,753 / 81 / 5,672 |
| 12 | 2,023 / 729 / 332 | 0.5 | 6 | 256 | 359 | 3 / 0 / 2 | -98 | -33 | 5,859 / 82 / 5,776 |
| 13 | 2,187 / 768 / 332 | 2.1 | 59 | 277 | 379 | 3 / 0 / 2 | -45 | -14 | 5,964 / 84 / 5,880 |
| 14 | 2,351 / 808 / 315 | 2.8 | 85 | 297 | 396 | 3 / 0 / 2 | -15 | -4 | 6,066 / 86 / 5,980 |
| 15 | 2,511 / 848 / 358 | 3.6 | 121 | 317 | 418 | 4 / 0 / 2 | 17 | 5 | 6,172 / 88 / 6,084 |
| 16 | 2,666 / 888 / 397 | 4.4 | 159 | 337 | 439 | 5 / 0 / 2 | 54 | 13 | 6,278 / 90 / 6,189 |
| 17 | 2,814 / 927 / 413 | 5.2 | 195 | 357 | 455 | 5 / 0 / 2 | 94 | 20 | 6,381 / 92 / 6,290 |
| 18 | 2,951 / 965 / 426 | 5.9 | 232 | 376 | 470 | 5 / 0 / 2 | 135 | 27 | 6,480 / 93 / 6,386 |
| 19 | 3,076 / 1,002 / 439 | 6.6 | 269 | 394 | 482 | 5 / 0 / 2 | 178 | 32 | 6,572 / 95 / 6,477 |
| 20 | 3,187 / 1,039 / 451 | 7.4 | 311 | 411 | 491 | 5 / 0 / 2 | 227 | 37 | 6,658 / 96 / 6,562 |

### C1 | Programs Persist

P5 is **$1.099bn** and P10 is **$1.481bn**, against $1.10bn and $1.50bn. The small P10 gap comes from normalizing foundry loading across the cycle. Sponsored computing remains near $250 million a year while the retained foundry and adjacent products grow. The operating recovery requires ending broad platform commercialization spending, reducing administration and SBC, and renewing qualified foundry programs. Acquisition amortization runs off by P10, while sustaining capex and ordinary depreciation continue.

| P | Compute / adjacent / fab | EBIT % | NI | D&A | Capex | WC / other / borrow | Owner CF | PV CF | End IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 293 / 161 / 478 | -143.9 | -1,352 | 502 | 112 | -23 / 45 / -6 | -990 | -904 | 6,138 / 87 / 6,051 |
| 2 | 289 / 183 / 504 | -110.1 | -1,085 | 415 | 109 | 32 / 33 / -4 | -848 | -708 | 5,897 / 83 / 5,814 |
| 3 | 281 / 212 / 536 | -79.9 | -832 | 344 | 115 | 16 / 24 / -3 | -646 | -493 | 5,707 / 80 / 5,628 |
| 4 | 266 / 252 / 558 | -54.2 | -594 | 285 | 120 | 3 / 17 / -3 | -451 | -314 | 5,563 / 77 / 5,485 |
| 5 | 239 / 310 / 550 | -34.5 | -390 | 257 | 123 | -1 / 10 / -2 | -268 | -170 | 5,438 / 75 / 5,363 |
| 6 | 241 / 346 / 638 | -24.7 | -313 | 244 | 130 | -7 / 5 / -2 | -201 | -117 | 5,323 / 73 / 5,250 |
| 7 | 244 / 379 / 717 | -16.5 | -232 | 230 | 141 | -9 / 0 / -2 | -136 | -72 | 5,225 / 71 / 5,154 |
| 8 | 246 / 409 / 746 | -10.1 | -153 | 212 | 145 | 7 / 0 / -1 | -95 | -46 | 5,166 / 70 / 5,096 |
| 9 | 248 / 433 / 768 | -3.1 | -57 | 178 | 148 | 8 / 0 / 0 | -35 | -16 | 5,145 / 70 / 5,075 |
| 10 | 249 / 451 / 781 | 4.7 | 58 | 123 | 150 | 8 / 0 / 1 | 24 | 10 | 5,179 / 71 / 5,109 |

### C2 | Security Pivot

P5 is **$0.751bn** and P10 is **$1.048bn**, against $0.75bn and $1.05bn. P10 includes roughly $600 million of security from 2,000 equivalent accounts at $0.30 million annually. This is an account-equivalent revenue build. Elisity has not disclosed starting customer economics. The model cuts compute engineering and merchant fab overhead while continuing to fund security engineering and distribution. Owner cash flow turns positive in P10 as the new mix and reduced overhead take hold.

| P | Compute / adjacent / fab | EBIT % | NI | D&A | Capex | WC / other / borrow | Owner CF | PV CF | End IC / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 293 / 161 / 478 | -143.9 | -1,352 | 502 | 112 | -23 / 45 / -6 | -990 | -904 | 6,138 / 87 / 6,051 |
| 2 | 273 / 201 / 455 | -117.6 | -1,102 | 414 | 97 | 25 / 33 / -5 | -847 | -707 | 5,878 / 83 / 5,796 |
| 3 | 245 / 255 / 404 | -94.2 | -861 | 340 | 91 | 8 / 24 / -4 | -648 | -494 | 5,662 / 79 / 5,583 |
| 4 | 206 / 334 / 272 | -78.1 | -642 | 276 | 78 | -8 / 17 / -3 | -456 | -317 | 5,472 / 76 / 5,396 |
| 5 | 151 / 450 / 150 | -53.9 | -412 | 242 | 65 | 0 / 10 / -3 | -248 | -158 | 5,305 / 73 / 5,232 |
| 6 | 151 / 523 / 158 | -40.6 | -345 | 221 | 69 | -6 / 5 / -3 | -195 | -113 | 5,152 / 70 / 5,082 |
| 7 | 151 / 594 / 162 | -27.1 | -253 | 201 | 73 | -4 / 0 / -2 | -124 | -66 | 5,021 / 68 / 4,953 |
| 8 | 151 / 658 / 156 | -17.5 | -176 | 176 | 76 | 4 / 0 / -2 | -81 | -39 | 4,925 / 66 / 4,859 |
| 9 | 151 / 711 / 151 | -7.4 | -81 | 137 | 78 | 5 / 0 / -1 | -28 | -13 | 4,871 / 65 / 4,806 |
| 10 | 151 / 750 / 147 | 3.8 | 33 | 78 | 80 | 5 / 0 / 0 | 26 | 10 | 4,878 / 65 / 4,813 |

### D | Financial Restructuring

The recovery judgment is a P5 disposition. Recoverable assets are **$318 million**, comprising $105 million remaining cash, $45 million receivables, $18 million inventory, $130 million fabs and equipment, and $20 million other assets. Claims and wind-down costs are **$380 million**, comprising $110 million secured and lease claims, $112 million employee, tax and trade claims, $80 million customer claims and $78 million wind-down costs. This gives a **$62 million** residual deficit at disposition, roughly **−$39 million today** and **−$0.07 per share before the floor**. Common recovery is **$0.00**. Restricted asset transfers, IP and facility sale prices cannot be measured today. The opening excess cash has been consumed over the distress path except for the cash in the recovery schedule. [IonQ Q3 Form 10-Q, Notes 12, 13 and 20, obligations and security](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) · [Rackable/Silicon Graphics International FY2010 Form 10-K, acquisition of Legacy SGI assets in Chapter 11](https://www.sec.gov/Archives/edgar/data/1316625/000119312510206734/d10k.htm)

### Terminal and present-value bridge

Terminal income uses cash tax at the normalized statutory mix and interest on closing debt. At \(R=r=9.46\%\), terminal reinvestment is **31.712474% of NOPAT**. For comparison, acquisition-inclusive book ROIC was approximately **−41.8% in FY2025** and **−30.4% trailing September 2026**, derived using EBIT with no loss-year tax benefit and average net operating capital of $1,517 million and $4,181 million, respectively. Acquisitions make those historical averages timing-sensitive. [IonQ FY2025 Form 10-K, balance sheets and statements of operations](https://www.sec.gov/Archives/edgar/data/1824920/000119312526071562/ionq-20251231.htm) · [IonQ Q3 Form 10-Q, balance sheet and statements of operations](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

| ID | Terminal revenue | Terminal NOPAT | Terminal NI | Net investment / net borrowing | Terminal owner CF | Terminal value | PV explicit cash flows | PV terminal | Unfloored equity | Unfloored / floored per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A1 | 18,936 | 2,122 | 2,098 | 673 / 12 | 1,437 | 22,244 | -3,156 | 3,648 | 3,952 | $7.44 / $7.44 |
| A2 | 17,775 | 2,128 | 2,114 | 675 / 12 | 1,451 | 22,456 | -3,025 | 3,683 | 4,117 | $7.75 / $7.75 |
| B1 | 5,667 | 272 | 257 | 86 / 2 | 172 | 2,664 | -3,878 | 437 | 18 | $0.03 / $0.03 |
| B2 | 4,817 | 270 | 262 | 86 / 2 | 178 | 2,750 | -3,791 | 451 | 119 | $0.22 / $0.22 |
| C1 | 1,526 | 55 | 45 | 17 / 0 | 28 | 436 | -2,830 | 177 | 805 | $1.52 / $1.52 |
| C2 | 1,079 | 31 | 26 | 10 / 0 | 17 | 259 | -2,802 | 105 | 762 | $1.44 / $1.44 |
| D | — | — | — | — | — | — | — | — | -39 | -$0.07 / $0.00 |

## 2. Material assumptions

| Assumption | Figure and outcomes covered | Evidence and limitation |
|---|---|---|
| Systems, support and program volume | All survivors. A P5/P10 recognizes 30/72 system equivalents at $19m/$22m, B 17/37 at $18m/$17.5m, C1 5/5 at $20m and C2 3/3 at $18m. Support is installed accounts times annual service price. Funded engineering is active programs times earned consideration. | Horizon’s $35m initial contract covers a system and related rights and services. D-Wave disclosed a $20m Advantage2 example. Equivalent deliveries allow multi-year progress recognition. The contracts do not disclose a clean common hardware price. [Horizon Form F-1, IonQ Agreement](https://www.sec.gov/Archives/edgar/data/2088256/000121390026044735/ea0285766-f1_horizon.htm) · [D-Wave Investor Day, slide 77](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000078/d-waveinvestorday_fullda.htm) |
| Hosted volume and realized price | A P10 460 billed equivalents at $7m each, B 105 at $6m, C1 six at $4.5m, C2 four at $4m. | AWS Forte reservations list $7,000/hour against $2,500–4,800/hour for several alternatives. At that list rate, $7m requires 1,000 paid hours. Realized provider fees, partner shares, negotiated rates and actual occupancies remain undisclosed. [AWS Braket Pricing, Braket Direct reservations](https://aws.amazon.com/braket/pricing/?sc_campaign=Demo_2022_vid&sc_channel=EL&sc_content=7TrfEoVrCfw&sc_country=US&sc_detail=QUANTUM_TECH&sc_medium=YouTube) |
| Hosted direct cost and product delivery | A steady hosted cost 33% of revenue, B 43%, C1 51%, C2 53%, before D&A and SBC. Steady system delivery cost is 56%, 61%, 66% and 69% respectively. | Utilization spreads facility and service labor costs and scale improves procurement. Present disclosures allocate costs jointly with projects and R&D. The path is constrained by N1 and IonQ’s reported Q3 cost of revenue. [Quantinuum Q3 Form 10-Q, MD&A, revenue and cost of revenue](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [IonQ Q3 Form 10-Q, statements and MD&A](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) |
| Adjacent platform | Three builds separate security account equivalents, sensor and network programs, and space and data contracts. P10 totals $900m A, $650m B, $451m C1 and $750m C2. Steady direct cash costs are 32%, 62% and 66% of the three streams. | IonQ owns existing saleable products across these lines. The figures are estimates because Elisity revenue and segment-level gross margins are undisclosed. C2 pairs a larger security business with reduced fab and compute investment. [IonQ Q3 Form 10-Q, Notes 2–3, 16 and 23](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) |
| Merchant foundry revenue and costs | All survivors. Capacity × utilization × saleable yield × price, plus contract development and tools. P10 rated capacity equivalents are 1.75m wafers for A1, 1.35m B1 and 1.25m C1, versus 0.52m, 0.45m and 0.21m for A2/B2/C2. Mature wafer cash variable cost $275, plus capacity overhead, 62% direct cost on program sales and 94% on tools. | These are blended capacity and cost proxies. SkyWater does not disclose comparable wafer starts, yield or fixed costs at the two sites. I use the standalone Texas and legacy results, Tower and X-FAB to bound the aggregate burden. Merchant reductions reflect the end of the Infineon take-or-pay window and new qualification. [SkyWater June 2026 Form 10-Q, segment results](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000031/skyt-20260628.htm) · [SkyWater FY2025 Form 10-K, supply agreement](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000009/skyt-20251228.htm) |
| Engineering, selling and administration | All survivors. P1 compute/adjacent/fab engineering $255m/$72m/$35m before SBC. At horizon A compute engineering 12% of compute revenue, B 13%, C1 18% and C2 16%. Central cash selling and admin begin at $300m and settle near 15% of A sales, 13% of B, 11% of C1 and 20% of C2. | Compute costs reflect parallel development and prototype intensity. The lower C1 selling burden assumes a concentrated contract base and major reductions in platform commercialization. C2 retains a larger security sales function. N3 tests the recurring engineering commitment. [IonQ Q3 Form 10-Q, MD&A, expenses and segment reconciliation](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) · [Teradyne FY2025 Form 10-K, engineering and selling expense](https://www.sec.gov/Archives/edgar/data/97210/000119312526059002/ter-20251231.htm) |
| SBC | $445m P1. Post-opening schedule rises 8% above the initial curve by P5. Final intensity about 5.9% A, 5.4% B, 3.9% C1 and 5.0% C2. | SBC remains a labor cost throughout. The C paths require a smaller employee base. IonQ’s grants and technology comparables support a gradual decline as sales scale. The fixed-share convention treats the expense as an economic cash equivalent. [IonQ Q3 Form 10-Q, Note 17](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) · [IonQ November CFO appointment Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1824920/000119312526461016/ionq-20261110.htm) |
| Capex and purchased-intangible run-off | Compute PP&E at 7.7% of compute sales plus 37.4% of positive incremental sales. Fab PP&E at 10.5% of fab sales plus expansion capex. Adjacent capex varies from 2.5% of security to 19% of space sales. Capitalized software at 1.8% of Platform revenue. Extra fab depreciation declines over P1–4, and acquisition amortization falls from $190m to approximately zero by P10. | Customer-owned systems, provider fleet, test equipment, sustaining tools and satellites have different asset needs. Quantinuum reported $64.7m of nine-month capex for systems and leasehold improvements. The historical IonQ capex line captures just two months of SkyWater. The estimated useful-life mix and Elisity allocation remain provisional. [Quantinuum Q3 Form 10-Q, cash flows and capital resources](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [IonQ Q3 Form 10-Q, Notes 3, 7–8 and 23](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) |
| Working capital and other investment | At maturity, receivables 13% of sales, contract assets 5.3%, materials 17% of direct costs, prepaids 5% of sales, customer advances 17% of sales and trade liabilities 18.5% of pre-SBC cash operating costs. Opening noncash contract liability $60m, released $25m/$25m/$10m in P1–3. Other reinvestment $45m in P1, fading to zero after P6. | Starting balances use September reporting. The noncash contract liability and its timing are estimates informed by standalone Fab 25 disclosures. Release increases working-capital investment, offsetting the noncash contribution to revenue. Other investment represents prepaid development and qualifying program assets. Migration setup and closure costs are charged to administration. [IonQ Q3 Form 10-Q, contract assets, liabilities and Note 16](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) · [SkyWater June 2026 Form 10-Q, Texas revenue](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000031/skyt-20260628.htm) |
| Tax | 21% federal plus 3% blended local and foreign tax, with a $1m profitable-jurisdiction minimum in loss periods. Opening usable federal NOL $450m, older-pool use capped at $100m a year for modeling, 65% conversion of new losses into usable NOLs, 80% federal taxable-income limit and $25m usable credits at up to $5m a year. Terminal tax uses 24%. | FY2025 current tax expense was $0.296m and its consolidated $44.572m benefit largely reflected deferred tax. Filed federal NOLs were $653.8m and U.S. federal and state credits were $64.2m. Ownership changes, vesting deductions and jurisdiction constrain use. The $100m annual limit is a model allowance under uncertainty, not a company-specific Section 382 determination. [IonQ FY2025 Form 10-K, Income Taxes note](https://www.sec.gov/Archives/edgar/data/1824920/000119312526071562/ionq-20251231.htm) · [26 USC §§11](https://uscode.house.gov/us/usc/119-124/t26/s11/), [172](https://uscode.house.gov/us/usc/119-154/t26/s172/) and [382](https://uscode.house.gov/us/usc/119-124/t26/s382/) |
| Long-run growth and incremental return | \(g=3.0\%\) and \(R=9.46\%\) for all survivors. Final growth 3.5%, 3.6%, 3.4%, 3.5%, 2.2% and 3.4% in scenario order. | The Fed’s December longer-run median was 2.2% real GDP growth and 2.0% inflation. The model gives a mature provider room to grow nominally while allowing for price compression and lost share. M1 protects renewals in the retained cases. Renewal economics beyond the horizon on new invested capital remain unproven. [Federal Reserve December 9, 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm) |

## 3. Research on the five key assumptions

I screened twenty input ranges one at a time. Before the follow-up search, I recorded what evidence would move each assumption up or down. The five below moved weighted value most in the initial screening. I reran them around the final model, using the same endpoints. The [initial screening](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261216T161538Z-c3aa/workings/02-model-initial-ranges.csv) and [final key ranges](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261216T161538Z-c3aa/workings/02-model-final-ranges.csv) preserve the results.

**N1. Hosted direct cost.** Quantinuum’s Q3 2026 cost of revenue was $3.194 million on $9.050 million revenue, with $0.746 million of cost in SBC. Removing that SBC gives about 27%. The same calculation for nine months gives about 34%. Those figures support operating leverage, but allocated machine costs, chargeable research, project mix and license amortization complicate the comparison. D-Wave’s plan for 65–75% QCaaS gross margins is a second point of comparison, with annealing hardware and a different depreciation base. The evidence supports keeping **33%** in A. It cannot settle an actual IonQ mature cloud cash margin. [Quantinuum Q3 Form 10-Q, MD&A, three- and nine-month results and SBC by function](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [D-Wave 2026 Investor Day, slide 78](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000078/d-waveinvestorday_fullda.htm)

**N2. Owned compute capital.** Horizon disclosed a **$35 million** initial IonQ statement of work. That supports customer funding for some installations, with IonQ’s investment relationship with Horizon limiting the strength of that pricing evidence. D-Wave reported $13.0 million in nine-month PP&E purchases and targeted $15–25 million annual recurring capex at its envisioned annealing scale. Quantinuum disclosed **$64.7 million** in nine-month capital spending, mainly systems and leasehold improvements. The capital required before widespread revenue is the stronger read-through for IonQ’s funded technology roadmap and planned hosted capacity. I moved the owned-compute capex multiplier from **1.00 to 1.10**, leaving fab and adjacent capex drivers in place. [Horizon Form F-1, Recent Developments, IonQ Agreement and related arrangements](https://www.sec.gov/Archives/edgar/data/2088256/000121390026044735/ea0285766-f1_horizon.htm) · [D-Wave Q3 Form 10-Q, investing cash flows](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000186/qbts-20260930.htm) · [D-Wave Investor Day, slides 77–78](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000078/d-waveinvestorday_fullda.htm) · [Quantinuum Q3 Form 10-Q, cash flow from investing activities](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm)

**N3. Compute engineering.** Teradyne spent 15.8% of sales on engineering in FY2025, Marvell spent 25.3% on R&D in FY2026, and NVIDIA spent about 8.6% at much greater scale. Those figures include compensation that IonQ’s forecast carries separately as SBC. Quantinuum’s Q3 engineering spending was about **$70.5 million before SBC** despite only $9.1 million of quarter revenue. That supports a sizable near-term dollar commitment. It leaves long-term intensity unsettled. I kept the **1.00×** engineering schedule because it already has high early fixed spending and makes future reductions contingent on product maturity or deliberate narrowing of the program. [Teradyne FY2025 Form 10-K, Engineering and Development](https://www.sec.gov/Archives/edgar/data/97210/000119312526059002/ter-20251231.htm) · [Marvell FY2026 Form 10-K, R&D](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000011/mrvl-20260131.htm) · [NVIDIA FY2026 Form 10-K, operating expense and consolidated income statement](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [Quantinuum Q3 Form 10-Q, R&D and SBC table](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm)

**N4. Stock compensation.** Arista’s FY2025 SBC was **$439.2 million**, roughly 5% of sales. Cisco’s FY2026 figure was **$3.830 billion**, about 6% of sales. Both support falling SBC intensity as sales scale. IonQ’s separate offer to the incoming CFO included $7 million in RSUs, $18 million at target in PSUs and a possible $15 million make-whole award. Its proxy also shows continued reliance on equity incentives. This evidence favors slower normalization in the years after P1. I increased the later SBC schedule by **8%**, phased in through P5. The starting P1 dollars stay fixed. [Arista FY2025 Form 10-K, stock compensation note and cash flows](https://www.sec.gov/Archives/edgar/data/1596532/000159653226000013/anet-20251231.htm) · [Cisco FY2026 Form 10-K, share-based compensation note](https://www.sec.gov/Archives/edgar/data/858877/000085887726000132/csco-20260725.htm) · [IonQ 2026 proxy, executive compensation](https://www.sec.gov/Archives/edgar/data/1824920/000119312526197487/ionq-20260430.htm) · [IonQ November 13 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1824920/000119312526461016/ionq-20261110.htm)

**N5. Foundry cash wafer cost.** SkyWater Texas reported **$173.7 million sales and $36.7 million gross profit** for H1 2026. Excluding its $17.7 million noncash supply-agreement revenue yields about **12% gross margin**, with legacy SkyWater near 21% on its separate mix. X-FAB’s reported 2025 cost of sales was about **79% of sales** and Tower’s **76.8%**. Their figures include costs the model separates into depreciation and overhead. The Texas economics support a higher cash cost than my initial model, especially as anchor volume resets. I raised the variable cost from **$265 to $275 per saleable equivalent wafer**. None of these filings provides a directly measured SkyWater cash cost per wafer. [SkyWater June 2026 Form 10-Q, SkyWater Texas and Legacy SkyWater results](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000031/skyt-20260628.htm) · [X-FAB FY2025 Annual Report, consolidated income statement](https://www.xfab.com/fileadmin/X-FAB/Investor_Relations/Reports/X-FAB_Annual_Report_2025_ENG.pdf#page=27) · [Tower FY2025 results, cost-of-revenue discussion](https://www.sec.gov/Archives/edgar/data/928876/000117891326000671/exhibit_99-2.htm)

## 4. Persistence, evidence and sensitivities

### Persistence

| ID | Last period and its operating margin | What the margin rests on | Moat beyond it, from research’s list | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---|---|---|---:|---|
| A1 | P20, **14.7%** | Hosted scale, system and support mix, recurring engineering and fleet replacement, with foundry loading averaged over the cycle. Last growth 3.5%. | None demonstrated at group scale. M1 is limited to qualified foundry programs. | 9.46% | None |
| A2 | P20, **15.8%** | Same compute economics, with a smaller and less capital-intensive merchant footprint after transition costs. Last growth 3.6%. | None | 9.46% | None |
| B1 | P20, **6.3%** | Specialist usage and service margins, ongoing development and selling costs, and normalized retained fab economics. Last growth 3.4%. | M1 supports renewals. The evidence does not establish protection for marginal group capital beyond P20. | 9.46% | None |
| B2 | P20, **7.4%** | Specialist contribution after resizing capacity, with sustained engineering and ordinary competitive pricing. Last growth 3.5%. | None | 9.46% | None |
| C1 | P10, **4.7%** | Reduced platform overhead, more limited compute R&D and a qualified merchant foundry earning a modest full-cycle margin. Last growth 2.2%. | M1 carries existing program retention through P10. Its applicability to new programs beyond that date is unsettled. | 9.46% | None |
| C2 | P10, **3.8%** | Security subscription margin supports enterprise distribution and engineering, while the resized legacy businesses consume less cash. Last growth 3.4%. | None | 9.46% | None |

### Evidence

Endpoint values are weighted **USD per share**. Each row changes one input at a time around the final model. The pre-search criteria are recorded in the [evidence plan](/C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261216T161538Z-c3aa/workings/02-model-evidence-plan.md).

| ID | Assumption and outcomes | Figure and range | Weighted value at low / high input | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | Steady hosted direct cost, A1/A2 | **33%**, 24–52% of hosted revenue | **$3.03 / $0.69** | Low uptime or higher support and machine allocations raise cost. Measured sustained utilization and lower support cost per paid job lower it. | Quantinuum’s reported cost and D-Wave’s margin plan. [Quantinuum Q3 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [D-Wave slide 78](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000078/d-waveinvestorday_fullda.htm) | **Kept at 33%.** Evidence bounds the ratio but does not identify a mature IonQ cost. |
| N2 | Compute PP&E, all survivors | **1.10×** initial capex, 0.72–1.44×. Range equates to roughly 5.0–10.1% of compute sales plus 24.5–49.0% of incremental sales. | **$3.35 / $1.42** | More provider-owned capacity and faster replacements raise capex. Customer-paid installations and funded capacity lower it. | Contracted customer purchase and peer cash capex. [Horizon Form F-1, IonQ Agreement](https://www.sec.gov/Archives/edgar/data/2088256/000121390026044735/ea0285766-f1_horizon.htm) · [Quantinuum Q3 Form 10-Q, investing cash flows](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) | **Raised 1.00× to 1.10×.** Systems and infrastructure must be built ahead of hosted demand. |
| N3 | Cash compute engineering, all survivors | **1.00×**, 0.83–1.25× curve. In A this is 10.0–15.0% of terminal compute sales. | **$3.06 / $1.28** | More parallel fault-tolerant engineering raises spend. Proven modularity and enough installed-base sales lower the intensity. | Equipment, silicon and quantum peers report widely differing engineering burdens. [Teradyne FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/97210/000119312526059002/ter-20251231.htm) · [Marvell FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000011/mrvl-20260131.htm) · [Quantinuum Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) | **Kept at 1.00×.** The peer gap supports a range and gives limited basis to move the product-specific midpoint. |
| N4 | SBC, all survivors | **1.08×** after the opening phase, 0.75–1.29×. A’s terminal range is about 4.1–7.1% of sales. | **$3.30 / $1.70** | Multi-year grants and continued equity-heavy recruitment raise it. Faster hiring normalization and a mature compensation mix lower it. | IonQ’s new awards and mature infrastructure comparisons. [IonQ Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1824920/000119312526461016/ionq-20261110.htm) · [Arista FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1596532/000159653226000013/anet-20251231.htm) · [Cisco FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/858877/000085887726000132/csco-20260725.htm) | **Raised 1.00× to 1.08×.** Grants support a slower expense fade. |
| N5 | Variable cash wafer cost, all survivors | **$275** per saleable equivalent, **$230–$320** | **$2.86 / $1.75** | Higher mature-node processing costs and weaker yields raise it. Better yields, a richer specialty mix and customer-paid inputs lower it. | SkyWater Texas margin after removing noncash revenue, and X-FAB and Tower gross cost. [SkyWater June 2026 Form 10-Q, SkyWater Texas](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000031/skyt-20260628.htm) · [X-FAB 2025 Annual Report, p. 27](https://www.xfab.com/fileadmin/X-FAB/Investor_Relations/Reports/X-FAB_Annual_Report_2025_ENG.pdf#page=27) · [Tower 2025 Exhibit 99.2, cost](https://www.sec.gov/Archives/edgar/data/928876/000117891326000671/exhibit_99-2.htm) | **Raised $265 to $275.** Standalone Texas results favor a modest increase. Variable cost remains an inference from total costs. |

### Sensitivities

All numbers are floored USD per share. The pre-fade test holds EBIT margin and the capex, D&A and operating working-capital ratios from **P10 for A/B and P7 for C** through the explicit forecast. It then applies the required terminal reinvestment formula. At those ratios the cash needed to sustain the paths consumes the common residual. In C, a higher discount rate reduces the present burden of early funding shortfalls by more than it reduces the modest terminal value.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A1 | $10.04 | $5.58 | $7.36 | $0.00 |
| A2 | $10.40 | $5.86 | $7.68 | $0.00 |
| B1 | $0.07 | $0.06 | $0.03 | $0.00 |
| B2 | $0.29 | $0.23 | $0.22 | $0.00 |
| C1 | $1.45 | $1.59 | $1.52 | $0.00 |
| C2 | $1.35 | $1.53 | $1.44 | $0.00 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A1 | Platform Leader | 0.15 | $7.44 |
| A2 | Leader Retrenches | 0.05 | $7.75 |
| B1 | Specialist Supplier | 0.25 | $0.03 |
| B2 | Specialist Retrenches | 0.05 | $0.22 |
| C1 | Programs Persist | 0.35 | $1.52 |
| C2 | Security Pivot | 0.10 | $1.44 |
| D | Financial Restructuring | 0.05 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$2.20** |