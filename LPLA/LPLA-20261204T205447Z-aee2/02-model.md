**Constants** — `r = 0.0508 + 0.0462 = 0.0970`, using the latest verified Treasury 10-year nominal par yield, **5.08% on December 3, 2026**, and Damodaran’s **4.62% on December 1, 2026**, trailing 12 months with adjusted payout. Valuation date **December 4, 2026**. Diluted shares **78.178413 million**. Excess assets **$239.359 million**. `L = 7,802.917 / 13,352.476 = 58.437978%` as displayed. Schedules are in **USD millions**, except client assets in USD billions, rates, and per-share values. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 3 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) [Damodaran, Implied Equity Risk Premium, December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## 1. Forecasts and valuations

The six outcomes give a **probability-weighted value of $369.49 per share**. The probabilities from research are unchanged. Period 1 ends December 4, 2027, and period 10 ends December 4, 2036. A ten-period forecast is sufficient because period-10 revenue growth is within two percentage points of the **3.50%** perpetual rate in every going concern, including B after its large conversions taper.

All sources were retrieved December 4, 2026. Filed inputs, derived amounts and forecast judgments are distinguished below. The exact decimal model and the expanded annual line items are available in [02-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261204T205447Z-aee2/workings/02-model-dcf.ps1) and [02-model-schedules.md](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261204T205447Z-aee2/workings/02-model-schedules.md).

### Opening balance sheet and period 1

**Opening capital.** September carrying debt of $7,802.917 million plus equity of $5,812.318 million less September excess cash of $262.759 million gives invested capital of $13,352.476 million. September Corporate Cash was $562.759 million. I reserve $200 million, consistent with LPL’s disclosed target, and a further $100 million for the uncertainty in cash transferable from regulated subsidiaries and around the conversion. The November dividend reduces estimated excess cash by $23.4 million, using the $0.30 declared dividend and approximately 78 million record-date shares. I use **$8,253.4 million** of November pro forma principal to open the debt schedule. The prospectus’s adjustment leaves September consolidated cash unchanged. I therefore give no separate cash credit for the intervening draw or note proceeds and use September operating balances as the opening proxy, with funding equity of $5,099.076 million. Actual December 4 cash, deployment of all intervening funds, completed fourth-quarter repurchases and share dilution were unavailable. The model keeps the research share proxy constant. [LPL, FY 2025 Form 10-K, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm) [LPL, September 2026 Form 10-Q, balance sheet, Corporate Cash and Note 13](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) [LPL, November 2026 prospectus supplement, Capitalization and Use of Proceeds](https://investor.lpl.com/static-files/a6d7227c-1350-41b6-a9c8-97a3c0efe330#page=25) [LPL, Q3 2026 results, dividend declaration](https://www.sec.gov/Archives/edgar/data/1397911/000162828026067590/a2026q3earningsrelease.htm)

**Period 1 bridge.** I forecast the December 5–31 stub as 27/92 of a standalone Q4 2026 build, then take 338/365 of the FY 2027 build. Q4 revenue is **$5,499 million**, versus Q3’s **$5,344 million**. The Q4 build includes $2,930 million of advisory, $1,292 million of commission, $490 million of sweep, and $787 million of other revenue. The build assumes modest advisory and sales growth, improved sweep yield, sequentially lower service and fee revenue and slightly higher transaction revenue. It uses management’s indicated 88.38% payout, $565 million midpoint core G&A, $160 million transition-loan amortization, $88 million promotion and $130 million property and software D&A. The incremental 2027 Commonwealth benefit rises with conversion savings and sponsor monetization. Commonwealth assets were already in reported client assets, so no second asset inflow is credited for the transfer. Q4 corporate interest of approximately $117 million is consistent with the opening debt and the P1 modeled interest of **$467 million**. The result is **$22,669 million P1 revenue**, **$2,825 million EBIT** and **$1,757 million net income to common**. All going concerns share this period. [LPL, Q3 2026 results, income statement](https://www.sec.gov/Archives/edgar/data/1397911/000162828026067590/a2026q3earningsrelease.htm) [LPL, Q4 2026 Outlook Summary, p. 1](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b#page=1) [LPL, Q3 2026 prepared remarks, pp. 7–9](https://investor.lpl.com/static-files/4cd249c9-a4ec-400f-8d01-40c4a498a97f#page=8) [LPL, September 2026 Form 10-Q, operating metrics definitions and Note 4](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

**Operating and cash accounting.** Client payables and matching margin, settlement and reserve assets are operating. Contracted third-party sweep deposits earn LPL fees without funding corporate assets. Operating leases and their right-of-use assets are operating, with rent in costs. A finance lease would be financing. The September filing reports zero finance-lease cash payments in 9M 2026 and I found no material separate finance-lease or funded pension claim to add. Employee deferred compensation and its matching assets are operating, as are existing acquisition contingencies in opening liabilities. New deal and earnout cash enters acquisition investment. Excess corporate cash is outside operating capital and its assumed 3.9% income is stripped from the forecast.

The model tracks the adviser-loan balance separately. It expenses forgiveness in income and charges the **net change in the loan asset** in other investment. Together these charge new loan cash, net of collections, once. SBC stays in expenses. Owner cash flow is net income plus D&A less capex, working-capital investment and other investment, plus net borrowing. Existing debt is refinanced, with interest on opening debt. A positive owner cash flow is distributable before shareholder-level tax. A negative amount would be a same-share-count contribution discounted at `r`. [LPL, September 2026 Form 10-Q, cash-flow statement, Notes 4, 6, 8, 9 and 14](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

**Taxes.** The forecast uses a **25.5%** recurring tax rate, reflecting the 21% federal rate, state taxes net of federal benefit, and recurring credits and adjustments. Reported effective rates were 24.0% in FY 2024, 24.9% in FY 2025 and approximately 26.5% in 9M 2026. Derived cash tax rates were 23.0%, 28.6% and 23.0%, respectively, and 18.9% for the TTM. Cash timing and the acceleration of software and R&D deductions make the 18.9% TTM rate a poor perpetuity input. I use **$4.868 million** of credits, the $28.999 million reported carryforward asset less its $24.131 million allowance, realized over the first three years. The reduction in the operating tax asset captures the cash benefit once. The tax note identifies no separate material usable NOL asset. [LPL, FY 2025 Form 10-K, income-tax reconciliation and deferred tax assets](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm) [LPL, September 2026 Form 10-Q, statements of income and supplemental cash-tax disclosure](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

### Schedules

Other revenue includes sponsorship, custody and service, transactions, margin interest and smaller items. Other operating expense includes clearing, promotion, SBC, loan forgiveness, compliance, integration and D&A. Other investment is net adviser-loan investment plus acquisitions. In the operating balance sheets, intangibles include goodwill. Totals use unrounded inputs. The model verifies that assets equal liabilities plus equity every year. P3 ends with a **14% client-asset drawdown** in each going concern. Beginning-of-quarter advisory billing carries some of the lower asset values into P4. The cash-yield decline and softer commission activity also reduce earnings around the trough.

#### A — Platform Compounding · $399.81 per share

P2 flows and the Commonwealth ramp support expansion. Margins fall in P3–4 as billable assets and cash yield weaken while core costs adjust slowly. P5–7 recover with asset marks, positive flows and a higher corporate advisory mix. P8–10 rely on slower organic growth and modest cost absorption. The final **12.97% EBIT margin** and **3.20% capex ratio** reflect a mature platform that continues to fund its technology and recruiting. P5/P10 revenue of **$27.1bn/$38.9bn** is below research’s $31bn/$45bn because asset growth and retained fees compound at a more measured pace after the downturn.

| P | AUA $bn | Advisory / comm. / sweep / other | Revenue | Payout / core / other op. | EBIT % | Net income | D&A / capex / WC / other inv. | Net debt raised | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2799 | 12263/5095/2084/3226 | 22669 | 15312/2300/2232 | 12.5% | 1757 | 818/816/252/293 | 317 | 1531 | 1396 |
| 2 | 3071 | 13748/5366/2019/3519 | 24652 | 16867/2415/2311 | 12.4% | 1918 | 885/877/131/507 | 367 | 1656 | 1376 |
| 3 | 2641 | 13890/4928/1819/3526 | 24163 | 16614/2394/2405 | 11.4% | 1672 | 942/848/−60/9 | −84 | 1732 | 1312 |
| 4 | 3055 | 13606/4846/1769/3420 | 23641 | 16299/2355/2409 | 10.9% | 1547 | 970/820/−61/201 | −6 | 1552 | 1072 |
| 5 | 3465 | 15877/5353/2033/3844 | 27106 | 18762/2590/2494 | 12.0% | 2056 | 990/928/237/754 | 543 | 1670 | 1051 |
| 6 | 3752 | 17966/5730/2218/4213 | 30128 | 20953/2791/2678 | 12.3% | 2366 | 1033/1018/198/606 | 461 | 2038 | 1169 |
| 7 | 4037 | 19646/5982/2395/4502 | 32525 | 22673/2946/2835 | 12.5% | 2618 | 1088/1084/147/631 | 453 | 2296 | 1201 |
| 8 | 4308 | 21245/6236/2565/4782 | 34829 | 24324/3091/2992 | 12.7% | 2861 | 1146/1145/136/641 | 454 | 2538 | 1210 |
| 9 | 4562 | 22705/6487/2727/5047 | 36965 | 25851/3221/3145 | 12.8% | 3084 | 1205/1199/120/649 | 446 | 2767 | 1203 |
| 10 | 4795 | 24037/6717/2876/5291 | 38922 | 27249/3337/3289 | 13.0% | 3288 | 1263/1246/104/651 | 431 | 2982 | 1182 |

| P | Working assets / loans / PPE / intangibles | Operating liabilities / debt / equity | Balanced total |
|---:|---:|---:|---:|
| 1 | 8608/4171/1958/5996 | 6837/8571/5325 | 20732 |
| 2 | 9402/4555/2209/5859 | 7500/8938/5586 | 22024 |
| 3 | 8292/4432/2361/5746 | 6450/8854/5526 | 20830 |
| 4 | 9244/4491/2442/5655 | 7463/8848/5522 | 21832 |
| 5 | 10481/5070/2600/5610 | 8463/9390/5908 | 23761 |
| 6 | 11382/5466/2796/5608 | 9165/9851/6235 | 25252 |
| 7 | 12226/5854/2998/5646 | 9862/10304/6558 | 26724 |
| 8 | 13023/6218/3198/5722 | 10523/10758/6880 | 28161 |
| 9 | 13764/6554/3391/5837 | 11144/11205/7198 | 29546 |
| 10 | 14437/6857/3571/5988 | 11712/11635/7504 | 30852 |

#### B — Consolidation Flywheel · $474.80 per share

B adds large books in P2 and P4–8, based on the scale LPL has demonstrated with Commonwealth and other institutional conversions. These are scenario commitments, with purchase cash charged as each book arrives. P3–4 margins reflect the market trough, lagged billing and integration spend. P5–8 recover with fee-producing assets and fixed-cost absorption. P9–10 new books taper because the pool of similarly sized deals becomes harder to repeat. The **12.98%** final margin retains efficiency gains while absorbing higher D&A, retention and integration costs. P5/P10 revenue is **$32.2bn/$55.3bn**, versus $39bn/$61bn in research. Staged onboardings and billing lags account for the larger P5 gap.

| P | AUA $bn | Advisory / comm. / sweep / other | Revenue | Payout / core / other op. | EBIT % | Net income | D&A / capex / WC / other inv. | Net debt raised | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2799 | 12263/5095/2084/3226 | 22669 | 15312/2300/2232 | 12.5% | 1757 | 818/816/252/293 | 317 | 1531 | 1396 |
| 2 | 3289 | 14235/5487/2094/3616 | 25432 | 17399/2480/2458 | 12.2% | 1943 | 925/907/194/2449 | 1534 | 852 | 708 |
| 3 | 2828 | 15053/5234/1948/3768 | 26003 | 17902/2478/2591 | 11.7% | 1831 | 1025/919/23/11 | −42 | 1861 | 1409 |
| 4 | 3511 | 15316/5253/1968/3763 | 26301 | 18156/2554/2763 | 10.8% | 1679 | 1107/921/2/2315 | 1245 | 793 | 548 |
| 5 | 4224 | 19090/6191/2411/4513 | 32205 | 22320/2966/3062 | 12.0% | 2391 | 1223/1116/422/2928 | 1895 | 1044 | 657 |
| 6 | 4861 | 22931/7048/2793/5245 | 38017 | 26475/3363/3522 | 12.3% | 2905 | 1383/1305/406/3205 | 2064 | 1437 | 825 |
| 7 | 5504 | 26751/7709/3186/5924 | 43570 | 30439/3732/3955 | 12.5% | 3400 | 1571/1481/378/3095 | 1977 | 1994 | 1043 |
| 8 | 6029 | 30269/8339/3545/6548 | 48701 | 34112/4056/4343 | 12.7% | 3870 | 1751/1640/338/2299 | 1477 | 2820 | 1345 |
| 9 | 6381 | 32945/8779/3815/7018 | 52556 | 36874/4277/4635 | 12.9% | 4237 | 1899/1752/239/1293 | 809 | 3662 | 1591 |
| 10 | 6672 | 34949/9035/4013/7334 | 55331 | 38881/4415/4854 | 13.0% | 4506 | 2015/1826/156/954 | 538 | 4123 | 1634 |

| P | Working assets / loans / PPE / intangibles | Operating liabilities / debt / equity | Balanced total |
|---:|---:|---:|---:|
| 1 | 8608/4171/1958/5996 | 6837/8571/5325 | 20732 |
| 2 | 9998/4878/2237/7440 | 8033/10105/6416 | 24553 |
| 3 | 8896/4746/2447/7268 | 6908/10063/6386 | 23357 |
| 4 | 10567/5161/2597/8830 | 8576/11307/7271 | 27155 |
| 5 | 12729/6181/2887/10342 | 10317/13202/8619 | 32139 |
| 6 | 14691/7081/3269/12187 | 11873/15267/10087 | 37227 |
| 7 | 16639/7980/3704/13858 | 13444/17244/11493 | 42181 |
| 8 | 18260/8702/4161/14867 | 14727/18721/12543 | 45991 |
| 9 | 19360/9168/4591/15117 | 15588/19530/13119 | 48236 |
| 10 | 20226/9541/4965/15135 | 16298/20068/13502 | 49868 |

#### C — Adviser Disintermediation · $266.73 per share

P2 recruiting slows. P3–5 bring outflows, a shift toward independent RIA custody, more expensive adviser retention and a lower realized corporate advisory fee. The equity-market recovery and service revenue lift margins after P4. Ongoing payout and support costs hold the mature margin to **11.84%**. Cash placement remains profitable in this outcome, so losing the adviser switching advantage still leaves a viable platform. P5/P10 revenue is **$22.6bn/$27.6bn** versus $23bn/$26bn in research. Brokerage and sweep earnings on assets still serviced explain the modest P10 excess.

| P | AUA $bn | Advisory / comm. / sweep / other | Revenue | Payout / core / other op. | EBIT % | Net income | D&A / capex / WC / other inv. | Net debt raised | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2799 | 12263/5095/2084/3226 | 22669 | 15312/2300/2232 | 12.5% | 1757 | 818/816/252/293 | 317 | 1531 | 1396 |
| 2 | 2967 | 13030/5323/1984/3520 | 23857 | 16234/2379/2300 | 12.3% | 1827 | 884/854/99/343 | 241 | 1656 | 1376 |
| 3 | 2552 | 12405/4868/1758/3483 | 22514 | 15323/2367/2348 | 11.0% | 1464 | 931/801/−99/−7 | −138 | 1562 | 1183 |
| 4 | 2804 | 11215/4876/1663/3346 | 21100 | 14315/2236/2328 | 10.5% | 1274 | 946/746/−104/−5 | −181 | 1403 | 969 |
| 5 | 3045 | 11928/5244/1824/3638 | 22634 | 15322/2368/2338 | 11.5% | 1566 | 945/795/129/414 | 229 | 1403 | 883 |
| 6 | 3198 | 12540/5556/1919/3871 | 23886 | 16192/2481/2422 | 11.7% | 1689 | 956/833/107/339 | 189 | 1554 | 892 |
| 7 | 3361 | 12974/5769/2016/4045 | 24804 | 16819/2573/2492 | 11.8% | 1771 | 972/860/81/364 | 195 | 1633 | 854 |
| 8 | 3525 | 13389/6021/2117/4225 | 25752 | 17468/2668/2568 | 11.8% | 1853 | 989/887/84/376 | 210 | 1704 | 813 |
| 9 | 3684 | 13810/6268/2216/4399 | 26693 | 18119/2764/2646 | 11.9% | 1925 | 1009/913/84/378 | 215 | 1772 | 770 |
| 10 | 3835 | 14187/6500/2311/4565 | 27563 | 18722/2855/2722 | 11.8% | 1985 | 1029/937/79/378 | 214 | 1833 | 726 |

| P | Working assets / loans / PPE / intangibles | Operating liabilities / debt / equity | Balanced total |
|---:|---:|---:|---:|
| 1 | 8608/4171/1958/5996 | 6837/8571/5325 | 20732 |
| 2 | 9117/4401/2187/5849 | 7247/8811/5496 | 21555 |
| 3 | 8004/4282/2301/5717 | 6233/8674/5398 | 20304 |
| 4 | 8517/4167/2330/5598 | 6850/8492/5269 | 20611 |
| 5 | 9234/4456/2396/5506 | 7439/8722/5432 | 21593 |
| 6 | 9714/4658/2480/5437 | 7811/8911/5567 | 22289 |
| 7 | 10193/4873/2564/5390 | 8209/9106/5705 | 23021 |
| 8 | 10680/5088/2649/5364 | 8611/9316/5854 | 23781 |
| 9 | 11152/5293/2734/5358 | 8999/9530/6007 | 24537 |
| 10 | 11601/5484/2816/5370 | 9368/9744/6159 | 25271 |

#### D — Sweep Reset · $242.17 per share

D keeps A’s adviser and asset reach. The cash reset begins in P3, with remediation spending, and reaches its full effect in P5. P3–4 lose high-contribution cash revenue as weaker billed assets weigh on other earnings. Later recovery comes from adviser assets, normalization of finite remediation and shared cost absorption. The mature margin of **8.75%** reflects the permanent cash fee loss and higher continuing compliance costs. P5/P10 revenue is **$25.9bn/$37.2bn**, versus $29bn/$42bn in research.

| P | AUA $bn | Advisory / comm. / sweep / other | Revenue | Payout / core / other op. | EBIT % | Net income | D&A / capex / WC / other inv. | Net debt raised | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2799 | 12263/5095/2084/3226 | 22669 | 15312/2300/2232 | 12.5% | 1757 | 818/816/252/293 | 317 | 1531 | 1396 |
| 2 | 3071 | 13748/5366/2019/3519 | 24652 | 16867/2420/2311 | 12.4% | 1912 | 885/877/136/507 | 371 | 1648 | 1370 |
| 3 | 2641 | 13890/4928/1062/3477 | 23357 | 16614/2442/2560 | 7.5% | 916 | 940/820/−117/5 | −135 | 1012 | 767 |
| 4 | 3055 | 13606/4846/878/3371 | 22701 | 16299/2364/2410 | 7.2% | 837 | 960/787/−65/195 | −25 | 855 | 590 |
| 5 | 3465 | 15877/5353/841/3788 | 25858 | 18762/2597/2488 | 7.8% | 1122 | 972/885/223/746 | 515 | 755 | 475 |
| 6 | 3752 | 17966/5730/918/4150 | 28764 | 20953/2807/2665 | 8.1% | 1342 | 1007/972/200/597 | 444 | 1026 | 589 |
| 7 | 4037 | 19646/5982/991/4434 | 31054 | 22673/2972/2816 | 8.4% | 1510 | 1055/1035/150/621 | 439 | 1198 | 626 |
| 8 | 4308 | 21245/6236/1062/4710 | 33253 | 24324/3127/2968 | 8.5% | 1667 | 1108/1094/141/629 | 441 | 1353 | 645 |
| 9 | 4562 | 22705/6487/1128/4970 | 35290 | 25851/3269/3117 | 8.7% | 1810 | 1162/1145/126/636 | 435 | 1500 | 652 |
| 10 | 4795 | 24037/6717/1190/5210 | 37155 | 27249/3397/3258 | 8.8% | 1936 | 1215/1189/111/636 | 421 | 1637 | 649 |

| P | Working assets / loans / PPE / intangibles | Operating liabilities / debt / equity | Balanced total |
|---:|---:|---:|---:|
| 1 | 8608/4171/1958/5996 | 6837/8571/5325 | 20732 |
| 2 | 9408/4555/2209/5859 | 7500/8941/5588 | 22030 |
| 3 | 8241/4432/2334/5742 | 6450/8806/5492 | 20749 |
| 4 | 9188/4491/2392/5646 | 7463/8781/5474 | 21718 |
| 5 | 10411/5070/2525/5594 | 8463/9296/5841 | 23600 |
| 6 | 11313/5466/2700/5584 | 9165/9741/6157 | 25063 |
| 7 | 12160/5854/2884/5612 | 9862/10179/6469 | 26510 |
| 8 | 12961/6218/3069/5678 | 10523/10621/6783 | 27926 |
| 9 | 13708/6554/3248/5781 | 11144/11056/7092 | 29292 |
| 10 | 14387/6857/3417/5920 | 11712/11477/7392 | 30580 |

#### E — Creditor Restructuring · $0.00 per share

The middle case is a P4 resolution after a severe capital and financing impairment. I estimate net working-asset realizations of **$850 million**, adviser-loan collections of **$800 million**, a transferable platform and book value of **$1,700 million**, and **$150 million** for other realizations. Against the **$3,500 million** estate stand **$750 million** of priority and wind-down costs and **$8,253.4 million** of corporate debt. The recovery estimates and timing are judgments. In particular, LPL disclosed $373 million of repayable adviser loans with $294 million of fair value at September. The additional assumed collections depend on what the estate can enforce or sell. The unfloored shortfall is **$5,503.4 million** at resolution, or **−$48.61 per share** discounted. Equity recovery is zero. Customer reserves stay with customer obligations. [LPL, September 2026 Form 10-Q, fair-value disclosures, Note 9 and regulatory net capital](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) [SEC, *The Collapse of MF Global*, chronology and customer protection](https://www.sec.gov/newsroom/speeches-statements/2012-ts042412rchtm)

#### F — Dual Moat Loss · $142.05 per share

F combines C’s flow and pricing deterioration with D’s permanent sweep repricing. P3–4 are the weakest years as the 14% asset drawdown, declining sweep economics and sticky costs overlap. The recovery from **6.6%** in P4 to **7.12%** at maturity comes from market recovery, absorption of fixed costs and the end of finite remediation. Advisers retain bargaining power and cash fees settle at the reset rate. P5/P10 revenue of **$21.5bn/$26.2bn** compares with research’s $22bn/$24bn. The surviving custody and commission base accounts for the P10 difference.

| P | AUA $bn | Advisory / comm. / sweep / other | Revenue | Payout / core / other op. | EBIT % | Net income | D&A / capex / WC / other inv. | Net debt raised | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2799 | 12263/5095/2084/3226 | 22669 | 15312/2300/2232 | 12.5% | 1757 | 818/816/252/293 | 317 | 1531 | 1396 |
| 2 | 2967 | 13030/5323/1984/3520 | 23857 | 16234/2384/2300 | 12.3% | 1821 | 884/854/104/343 | 244 | 1648 | 1369 |
| 3 | 2552 | 12405/4868/1026/3437 | 21736 | 15323/2410/2502 | 6.9% | 733 | 929/773/−155/−10 | −188 | 867 | 657 |
| 4 | 2804 | 11215/4876/825/3302 | 20218 | 14315/2239/2327 | 6.6% | 612 | 936/714/−109/−9 | −199 | 753 | 520 |
| 5 | 3045 | 11928/5244/755/3590 | 21518 | 15322/2364/2330 | 7.0% | 737 | 928/756/115/408 | 205 | 591 | 372 |
| 6 | 3198 | 12540/5556/794/3821 | 22711 | 16192/2482/2407 | 7.2% | 816 | 932/792/108/332 | 176 | 691 | 397 |
| 7 | 3361 | 12974/5769/834/3993 | 23570 | 16819/2578/2472 | 7.2% | 854 | 942/817/82/357 | 184 | 724 | 379 |
| 8 | 3525 | 13389/6021/876/4171 | 24457 | 17468/2678/2544 | 7.2% | 888 | 956/842/86/369 | 199 | 746 | 356 |
| 9 | 3684 | 13810/6268/917/4343 | 25338 | 18119/2779/2618 | 7.2% | 912 | 971/867/86/370 | 206 | 765 | 333 |
| 10 | 3835 | 14187/6500/956/4507 | 26151 | 18722/2876/2691 | 7.1% | 925 | 988/889/82/369 | 206 | 779 | 308 |

| P | Working assets / loans / PPE / intangibles | Operating liabilities / debt / equity | Balanced total |
|---:|---:|---:|---:|
| 1 | 8608/4171/1958/5996 | 6837/8571/5325 | 20732 |
| 2 | 9122/4401/2187/5849 | 7247/8814/5498 | 21560 |
| 3 | 7952/4282/2275/5714 | 6233/8626/5364 | 20223 |
| 4 | 8460/4167/2282/5590 | 6850/8427/5223 | 20500 |
| 5 | 9165/4456/2326/5493 | 7439/8633/5369 | 21440 |
| 6 | 9645/4658/2392/5418 | 7811/8809/5494 | 22113 |
| 7 | 10126/4873/2461/5365 | 8209/8992/5624 | 22826 |
| 8 | 10614/5088/2534/5332 | 8611/9192/5766 | 23569 |
| 9 | 11088/5293/2609/5319 | 8999/9397/5913 | 24309 |
| 10 | 11538/5484/2683/5324 | 9368/9603/6059 | 25030 |

### Terminal and equity bridge

The valuation uses P10 margin times P11 revenue to obtain terminal EBIT. Interest is charged on opening P11 debt. The terminal investment charge uses `g/R × NOPAT`, with funding at `L`. That charge is explicit even when it exceeds P10 net investment. In this model, the principal sources of that difference are book amortization of past deals and the terminal requirement to replenish relationships and technology as the business grows. `g = 3.50%` for all cases. The nominal rate is below a 1.8% long-run real growth and roughly 2% inflation benchmark. [CBO, *The Budget and Economic Outlook: 2026 to 2036*, economic projections and nominal GDP discussion](https://www.cbo.gov/publication/62105) [Federal Reserve, September 2026 Summary of Economic Projections, longer-run inflation](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)

| ID | P10 growth | P11 revenue | P11 EBIT | Interest | NOPAT | NI | Net investment | Borrowing | Owner CF | Terminal value | PV years 1–10 | PV terminal | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 5.30% | 40285 | 5224 | 657 | 3892 | 3402 | 1090 | 637 | 2949 | 47566 | 12171 | 18846 | 399.81 |
| B | 5.28% | 57267 | 7432 | 1164 | 5537 | 4670 | 1550 | 906 | 4025 | 64925 | 11155 | 25724 | 474.80 |
| C | 3.26% | 28528 | 3379 | 614 | 2517 | 2060 | 908 | 531 | 1682 | 27135 | 9862 | 10752 | 266.73 |
| D | 5.29% | 38456 | 3365 | 677 | 2507 | 2003 | 702 | 410 | 1711 | 27596 | 7759 | 10934 | 242.17 |
| E | — | — | — | — | — | — | — | — | — | — | — | — | −48.61 |
| F | 3.21% | 27066 | 1927 | 634 | 1435 | 963 | 518 | 303 | 748 | 12064 | 6086 | 4780 | 142.05 |

Each going concern adds $239.359 million of opening excess assets after discounting. All five P5 and P10 revenue comparisons fall within the research tolerance. The largest gap is B at P5, approximately **17% below** research’s midpoint. The market denominators and outcome sizes remain as researched.

## 2. Material assumptions

Ranges are judgmental bounds anchored to the cited operating evidence. The model varies one assumption at a time. Additive shifts apply to the entire relevant path subject to the common P3 asset drawdown and the separately anchored P1 stub. Percentages in the model are stored as decimals. The exact ranked runs are in [02-model-ranges.csv](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261204T205447Z-aee2/workings/02-model-ranges.csv).

| Assumption | Final input and tested range | Outcomes | Evidence and application |
|---|---|---|---|
| Net sweep fee yield | P1 FY 2027 basis 3.62%, P2 3.20%, trough P3 2.45%, mature **2.90%**. Tested mature 2.20–3.80%. | A–D, F | Models fee divided by sweep balances. Cash allocation is 2.12% at maturity and 2.60% at P3. LPL’s balance mix, 3.52% Q3 ICA yield, 65% fixed-rate ICA mix and comparable third-party fee yields support the starting level and fade. [LPL Q3 prepared remarks, p. 7](https://investor.lpl.com/static-files/4cd249c9-a4ec-400f-8d01-40c4a498a97f#page=8) [Raymond James FY 2026 Q4 presentation, pp. 9–10](https://www.sec.gov/Archives/edgar/data/720005/000072000526000080/rjf0930q426presentation.htm) |
| Normal asset-market marks | 4.7–5.0% early, 11% and 9% in P4–5 recovery, 3.8% at P10. Tested shift **−1.7 to +1.6 points**. | A–D, F | AUA roll separates net flows from marks. The stressed market marks are solved after organic flow to produce the 14% P3 asset drawdown. Long-run return studies and cash income in the flow measure inform the normal marks. [LPL FY 2022 Form 10-K, operating metrics and flow definitions](https://www.sec.gov/Archives/edgar/data/1397911/000139791123000024/lpla-20221231.htm) [J.P. Morgan 2027 LTCMA, public markets](https://am.jpmorgan.com/us/en/asset-management/institutional/about-us/media/press-releases/jp-morgan-releases-2027-long-term-capital-market-assumptions/) |
| Organic net new assets | 4.6% starting pace. A/D fade from P2 **4.7%** to P10 **1.3%**. B has stronger cohorts then fades to **0.6%** as large wins taper. C/F fall to **−1.1%** in P3–4 and reach **0.3%** at maturity. Tested shift **−1.8 to +1.6 points**. | A–D, F | October 3.3% annualized and Q3 4.5% bracket the near-term pace. Competitive cases reflect departure and channel substitution. [LPL October Monthly Activity, flow table](https://investor.lpl.com/news-releases/news-release-details/lpl-financial-reports-monthly-activity-october-2026) [Fidelity 2026 Advisor Movement Study, findings](https://institutional.fidelity.com/advisors/insights/topics/running-your-business/the-ins-and-outs-of-advisor-movement) |
| Core cost | P1 **$2.30bn**. Unit build uses $950m fixed, $30,000 per adviser and 1.45 bp of average assets, inflated at 2.4%, blended with scenario scale ratios. Effective final core cost is roughly **8–11% of gross revenue**. Tested **0.87–1.16×** forward cost. | A–D, F | Q4 guidance midpoint of $565m and historic deal costs anchor baseline. Only 40% of the modeled P3 cost response tracks that year’s volume immediately. [LPL Q4 Outlook, p. 1](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b#page=1) [Ameriprise Q3 2026, Advice & Wealth Management expenses](https://www.sec.gov/Archives/edgar/data/820027/000082002726000050/q32026er.htm) |
| Adviser payouts | 88.38% Q4 stub, 88.2% initial forward basis. Mature **88.6% A/D, 88.4% B, 90.5% C/F**. Tested shift **−1.0 to +1.5 points**. | A–D, F | Q3 reported 87.98% and Q4 seasonality support the start. Stronger adviser bargaining and a narrower fee mix increase the C/F payout. [LPL Q4 Outlook](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b#page=1) [Ameriprise Independent Advisors, compensation grid range](https://www.ameriprise.com/careers/experienced-financial-advisors/opportunity-value/aia) |
| Advisory fees and mix | Corporate fee starts at **96.4 bp** and fades to **94.0 A/D, 94.8 B, 86.0 C/F**. Corporate share of P10 AUA is **55.0%, 56.8%, 44.1%**, respectively. Tested fee factor **0.88–1.06×**. | A–D, F | September corporate advisory AUA was $1.203tn and corporate fees were around 1%. Independent AUA uses service pricing. The fee range allows sustained pricing concessions and different account mix. [LPL September 2026 Form 10-Q, Advisory and service revenue](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) |
| Commission, sponsor and service yields | Commission sales **30.8→29.3 bp** and trail revenue **19.9→18.7 bp** of brokerage AUA. Sponsor **6.3→6.1 bp** of total AUA. Independent service **11.8 bp** plus services tied to adviser count. | A–D, F | Joint revenue build based on September filed product and fee amounts and their relevant bases. The model reduces sales commission intensity by 10% in P3, consistent with softer client purchases in the studied downturn. Price and mix risk are also tested through the corporate fee and market paths. [LPL Q3 2026 Form 10-Q, revenue categories](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) [LPL FY 2022 Form 10-K, sales-based commission and trading discussion](https://www.sec.gov/Archives/edgar/data/1397911/000139791123000024/lpla-20221231.htm) |
| Capex and D&A | **3.6%** initial FY 2027 capex ratio, **3.2–3.4%** at maturity. Tested shift **−0.4 to +0.9 points**. Physical D&A is 29% of opening net property plus 6.6% of current capex. Acquired-intangible amortization is 7.9% of opening balance plus 2.3% of current purchase cash. | A–D, F | FY 2024, FY 2025 and TTM capex were about 4.5%, 3.4% and 3.8% of sales. Short internal-software lives and the disclosed customer-relationship lives inform the blended D&A assumptions. [LPL FY 2025 Form 10-K, cash flows, software policy and intangible assets](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm) |
| Working capital and adviser advances | Mature net operating WC excluding adviser loans **7.0–8.3% of revenue**. Tested shift **−2.5 to +3.5 points**. Adviser-loan asset trends from **14.9 to 14.3 bp of AUA**, with 16% annual forgiveness on the opening balance. Tested loan balance **0.80–1.25×**. | A–D, F | September net adviser loans were $3.98bn and TTM net loan cash investment was $947m. Limits on annual balance releases prevent a market drawdown from creating instantaneous loan recovery. [LPL Q3 2026 Form 10-Q, cash flows and Note 2](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) |
| Acquisition reinvestment | Succession and small-deal cash rises from **0.45%** of sales to **0.90%** in A/B/D and **0.68%** in C/F. B pays an incremental **85 bp of acquired AUA**, tested **58–114 bp**, and deal volume **0.65–1.30×**. | A–D, F; large-book tests B | Range brackets smaller platform purchases and Commonwealth total cash per retained AUA. The model charges both purchase and integration cash. It assumes $190–240bn of acquired assets in B’s larger years and much smaller wins by P10. [LPL FY 2025 Form 10-K and Q3 2026 Form 10-Q, Notes 4](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) |
| Commonwealth post-conversion contribution | **$245m** steady annual incremental contribution before scaling, **$105–325m** range, with partial realization in P1 and lower contribution after a cash reset. | A–D, F | The high end is management’s $415m full run rate less its $90m acquired baseline. The midpoint allows for weaker retention and slower savings. [LPL Q3 2026 investor presentation, pp. 31–32](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d#page=31) |
| Durable cash reset | **170 bp** off the intact mature yield, tested **120–240 bp**. Phase-in from P3 to P5, with **$145m** in P3 remediation plus continuing compliance costs. | D/F | Magnitude is conditional on the reset, based on differences between default bank economics and higher-yield cash products and the documented compliance mechanisms. [SEC, cash-sweep settlements and orders](https://www.sec.gov/newsroom/press-releases/2025-16) [Altruist, High-Yield Cash terms](https://altruist.com/cash/) |
| Other operating costs | Historical clearing tied to brokerage AUA, promotion tied to adviser count, SBC **0.43% of gross revenue**, and core compliance **0.15%**, with another 0.07% after a reset. | A–D, F | Anchored to Q3 and TTM expense bridges. These costs remain in income at maturity. [LPL Q3 2026 Form 10-Q, core G&A and gross-profit reconciliations](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) |
| Tax, funding and excess assets | Tax **25.5%**, tested **24.0–27.5%**. Opening funding rate **5.66%**, mature **5.65–6.60%** by case, tested shift **−30 to +120 bp**. Opening excess **$239.359m**, tested **$0–339.359m**. | A–D, F | State and federal tax reconciliation, November issue at 5.85%, existing coupon stack and cash transfer assumptions. Baseline debt finances `L` of net investment. [LPL FY 2025 Form 10-K, tax footnote](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm) [LPL November 2026 note supplement, terms and capitalization](https://investor.lpl.com/static-files/a6d7227c-1350-41b6-a9c8-97a3c0efe330#page=25) |
| Terminal growth and new-capital returns | **3.50%** nominal growth, tested **2.70–4.00%**. **12.50% R** in A/B/D, tested **10.40–16.00%**. In C/F, **R = r**. | A–D, F | Historical ROIC including goodwill and acquired assets is **18.15% in FY 2024**, **11.39% in FY 2025**, **16.76% in FY 2025** after removing $732m of disclosed operating acquisition costs, and **13.35% TTM**. The 12.50% terminal return is below TTM and normalized FY 2025. [LPL FY 2024 Form 10-K, consolidated balance sheet and Notes 4 and 11](https://www.sec.gov/Archives/edgar/data/1397911/000139791125000018/lpla-20241231.htm) [LPL FY 2025 Form 10-K, statements and acquisition reconciliation](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm) [LPL Q3 2025 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/1397911/000162828025047934/lpla-20250930.htm) |

## 3. Research on the five key assumptions

I ranked the one-at-a-time range runs by the spread in weighted value and recorded directional tests before reviewing new evidence. The written tests are in [02-model-evidence-plan.md](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261204T205447Z-aee2/workings/02-model-evidence-plan.md).

**N1 · Sweep yield.** Raymond James’s fiscal Q4 2026 presentation directly measures annualized third-party bank deposit fees net of interest paid to customers, divided by average qualifying balances. Its yield was **2.81%**, with the five quarters displayed at **2.70–2.91%**. Ameriprise’s June filing provides evidence of weaker broker-cash revenue as yield or balances fell. The counterweight is LPL’s own ICA economics and contractual capacity. Its program brochure describes fees that vary by bank and rates and an aggregate rate generally up to 6%. That is a contractual ceiling. Against that evidence, **2.90%** better fits an ordinary cycle than **3.10%** as a combined mature yield. The current-period ICA starting point is unchanged. The change reduces weighted value from **$386.46 to $369.49** holding the rest of the final build fixed. The per-share changes are **$416.80→$399.81 A**, **$497.41→$474.80 B**, **$280.51→$266.73 C**, **$259.04→$242.17 D**, and **$155.73→$142.05 F**. [Raymond James, FY 2026 Q4 presentation, slide 10](https://www.sec.gov/Archives/edgar/data/720005/000072000526000080/rjf0930q426presentation.htm) [Ameriprise, Q2 2026 Form 10-Q, Advice & Wealth Management](https://www.sec.gov/Archives/edgar/data/820027/000082002726000043/amp-20260630.htm) [LPL, Optimum Market Portfolios program brochure, sweep compensation](https://www.lpl.com/content/dam/edam/format/disclosure/relationship-summary/ap-omp-lple.pdf#page=50)

**N2 · Market appreciation.** J.P. Morgan’s new ten-to-fifteen-year view puts U.S. large cap equity total return at **7.5%** and intermediate Treasury total return at **4.6%**. PGIM’s Q4 2026 ten-year geometric assumptions put U.S. large-cap stocks at **6.0%** and aggregate bonds at **5.9%**. The models disagree meaningfully on equities. Both include income. LPL’s flow definition includes dividends and interest, and I could not verify a firmwide asset mix detailed enough to convert the two sources into an alternative mark path. The normal **3.8–5.0%** mark assumptions are retained. [J.P. Morgan Asset Management, 2027 LTCMA, public markets assumptions](https://am.jpmorgan.com/us/en/asset-management/institutional/about-us/media/press-releases/jp-morgan-releases-2027-long-term-capital-market-assumptions/) [PGIM, Q4 2026 Capital Market Assumptions, expected-return table](https://www.pgim.com/us/en/institutional/insights/market-portfolio/outlooks/capital-market-assumptions) [LPL, September 2026 Form 10-Q, operating-metric definitions](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

**N3 · Organic flows.** Ameriprise reported quarterly wrap net flows of **$4.85bn** on **$731.5bn** of opening wrap assets. Equitable reported **$2.7bn** of quarterly advisory flows on **$140.4bn** of ending total wealth AUA. These imply different directional rates, and Equitable’s denominator mixes advisory and other assets. Fidelity’s 2026 transition survey also shows that **20%** of sampled advisers changed firms in the prior five years and only **5% of movers** described clients failing to follow as a significant issue. That evidence supports both continuing flow opportunity and downside from portability. The firm-specific 4.6% start and the existing conditional fades are retained. [Ameriprise, Q3 2026 supplement, wrap account flows](https://www.sec.gov/Archives/edgar/data/820027/000082002726000050/q32026er.htm) [Equitable, Q3 2026 earnings release, Wealth Management](https://www.sec.gov/Archives/edgar/data/1333986/000133398626000054/eqh3q2026earningsrelease.htm) [Fidelity, 2026 Advisor Movement Study, key findings](https://institutional.fidelity.com/advisors/insights/topics/running-your-business/the-ins-and-outs-of-advisor-movement)

**N4 · Core costs.** Ameriprise’s Advice & Wealth Management G&A rose from **$439m to $455m** year over year in Q3 2026 while its core business expanded. This supports operating leverage. LPL’s 2021 Waddell comparison shows full-year core G&A rising **14%**, with **8%** growth excluding Waddell-related costs. It shows how much underlying cost can rise even when scale grows. Differences in bank ownership, employee affiliations and segment cost allocation limit a direct ratio comparison. The midpoint remains at the modeled unit build. [Ameriprise, Q3 2026 Advice & Wealth Management results table](https://www.sec.gov/Archives/edgar/data/820027/000082002726000050/q32026er.htm) [LPL, FY 2021 results, core G&A and Waddell comparison](https://www.sec.gov/Archives/edgar/data/1397911/000139791122000003/a2021q4earningsrelease.htm)

**N5 · Adviser payout.** Ameriprise advertises independent payouts of **72–91%** of gross dealer concession, with possible additional compensation. AmeriServ disclosed a **$402,000** one-time transition payment in connection with moving its brokerage business to Ameriprise. LPL’s institutional brochure shows that the account fee can be shared directly with an institution, which then sets the adviser’s compensation. The evidence supports expensive recruiting at the high end and meaningful variation by mix. An advertised maximum and a single transition payment cannot establish a platform-wide average. I retain the 88.4–90.5% mature outcome range. [Ameriprise, Independent Advisors, compensation terms](https://www.ameriprise.com/careers/experienced-financial-advisors/opportunity-value/aia) [AmeriServ, Q3 2026 Form 10-Q, wealth management noninterest income](https://www.sec.gov/Archives/edgar/data/707605/000110465926126836/asrv-20260930x10q.htm) [LPL, Guided Wealth Portfolios brochure, institutional fee sharing](https://www.lpl.com/content/dam/edam/format/disclosure/relationship-summary/ap-gwp-r.pdf#page=59)

## 4. Persistence, evidence and final values

### Persistence

Reported historical ROIC is based on after-tax EBIT divided by average book debt plus common equity less excess Corporate Cash. Its most recent measured value is **13.35% TTM**. The **9.70%** discount rate applies to all cases, and `g = 3.50%` throughout. M2, the scale advantage against smaller platforms, persists in C/F but does not support an excess return on the marginal book competing with scaled providers. The historical calculations are in [02-model-history.ps1](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261204T205447Z-aee2/workings/02-model-history.ps1).

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | R | NOPAT reinvested | Benchmark for R |
|---|---|---|---|---:|---:|---|
| A | P10, **12.97%** | 88.6% adviser payout, normalized 2.90% sweep yield, shared costs and 3.20% capex | M1 adviser switching, M2 scale, M4 sweep placement | **12.50%** | **28.00%** | LPL 13.35% TTM ROIC and 16.76% normalized FY 2025 ROIC |
| B | P10, **12.98%** | Reused infrastructure and an 88.4% payout, with acquired amortization and continuing deal reinvestment | M1, M2 and M4 extend to retained cohorts | **12.50%** | **28.00%** | Same company ROIC benchmark, with full cash charged for new deals |
| C | P10, **11.84%** | Sweep stays profitable. A 90.5% payout, lower fees and defensive software capex limit profit. | M2 against smaller firms, and M4 on remaining cash. Neither carries the marginal growth portfolio. | **9.70%** | **36.08%** | — |
| D | P10, **8.75%** | Mature 1.20% yield on remaining sweep balances, higher compliance and A-like adviser growth | M1 and M2 in the core platform | **12.50%** | **28.00%** | LPL 13.35% TTM and 16.76% normalized FY 2025 ROIC, with the sweep loss already in terminal NOPAT |
| F | P10, **7.12%** | 90.5% adviser payout, lower fee mix, 1.20% sweep yield and continuing technology and compliance costs | M2 against smaller firms. It does not carry marginal returns against scaled rivals. | **9.70%** | **36.08%** | — |

### Evidence

Weighted values at each endpoint use the final model with the named assumption changed in isolation. For expense and payout inputs the low figure produces the higher valuation.

| ID | Assumption and outcomes | Figure and range | Weighted value at low / high | What would raise or lower the input | Evidence | Figure after |
|---|---|---|---:|---|---|---|
| N1 | Sweep fee yield, A–D/F | Initial 3.10% mature, range **2.20–3.80%** | **$310.09 / $445.85** | Higher comparable net bank fees raise it. Higher client crediting rates or weaker comparable net fees lower it. | Raymond James’s latest **2.81%** contrasts with LPL’s higher current ICA yield and program fee capacity. [Raymond James Q4 2026 presentation, slide 10](https://www.sec.gov/Archives/edgar/data/720005/000072000526000080/rjf0930q426presentation.htm) [LPL sweep brochure](https://www.lpl.com/content/dam/edam/format/disclosure/relationship-summary/ap-omp-lple.pdf#page=50) | **2.90%** mature. The comparable realized fee supports a lower cycle midpoint. |
| N2 | Normal market marks, A–D/F | Path unchanged, tested shift **−1.7 / +1.6 points** | **$327.00 / $413.34** | Higher diversified price-return expectations raise marks. Lower expected returns or higher income embedded in total returns lower them. | J.P. Morgan and PGIM give different equity returns and include cash income. [J.P. Morgan 2027 LTCMA](https://am.jpmorgan.com/us/en/asset-management/institutional/about-us/media/press-releases/jp-morgan-releases-2027-long-term-capital-market-assumptions/) [PGIM Q4 2026 assumptions](https://www.pgim.com/us/en/institutional/insights/market-portfolio/outlooks/capital-market-assumptions) | **Kept.** LPL’s investable client mix and income component cannot be mapped precisely. |
| N3 | Organic flows, A–D/F | Case paths unchanged, tested shift **−1.8 / +1.6 points** | **$326.81 / $411.29** | Strong comparable net flows after removing acquisitions raise the pace. Persistent comparable outflows or verified higher portability lower it. | Peer flows differ by channel. Fidelity’s survey confirms mobility in both directions. [Ameriprise Q3 2026 supplement](https://www.sec.gov/Archives/edgar/data/820027/000082002726000050/q32026er.htm) [Equitable Q3 2026 release](https://www.sec.gov/Archives/edgar/data/1333986/000133398626000054/eqh3q2026earningsrelease.htm) [Fidelity movement study](https://institutional.fidelity.com/advisors/insights/topics/running-your-business/the-ins-and-outs-of-advisor-movement) | **Kept.** The peer results support the spread between intact and disintermediation cases. |
| N4 | Core cost, A–D/F | **1.00×**, tested **0.87–1.16×** | **$405.66 / $324.97** | Durable integration overhead and service hiring raise cost. Verified per-account efficiency at comparable service lowers it. | Ameriprise illustrates cost absorption. LPL’s Waddell period illustrates rising costs with scale. [Ameriprise Q3 2026 advice and wealth segment](https://www.sec.gov/Archives/edgar/data/820027/000082002726000050/q32026er.htm) [LPL FY 2021 results](https://www.sec.gov/Archives/edgar/data/1397911/000139791122000003/a2021q4earningsrelease.htm) | **Kept.** Neither comparison establishes a transferable LPL cost curve. |
| N5 | Adviser payout, A–D/F | **88.4–90.5%** mature across cases, tested shift **−1.0 / +1.5 points** | **$397.78 / $327.04** | Higher eligible payouts and recruiting inducements raise it. Lower observed competitor payouts or durable fee retention lower it. | Ameriprise’s upper grid and a documented transition payment establish pressure, with a substantial spread by production and channel. [Ameriprise independent terms](https://www.ameriprise.com/careers/experienced-financial-advisors/opportunity-value/aia) [AmeriServ Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/707605/000110465926126836/asrv-20260930x10q.htm) | **Kept.** Contract observations support the range and the difference between intact and competitive cases. |

### Sensitivities

The first two columns move `r` to **8.70%** and **10.70%**. `R` follows the changed `r` in C and F. The no-new-borrowing run refinances existing debt and sets incremental financing to zero. The final column holds EBIT margin, capex/revenue, D&A/revenue and working-capital/revenue at **P5** levels from P6 onward. Revenue and other investment continue on their scenario paths.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P5 |
|---|---:|---:|---:|---:|
| A | $481.64 | $340.97 | $337.83 | $375.32 |
| B | $583.73 | $397.09 | $365.54 | $436.42 |
| C | $310.06 | $234.21 | $219.44 | $262.13 |
| D | $289.48 | $208.17 | $199.81 | $218.44 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| F | $161.05 | $127.58 | $114.10 | $141.35 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Compounding | 0.60 | $399.81 |
| B | Consolidation Flywheel | 0.15 | $474.80 |
| C | Adviser Disintermediation | 0.15 | $266.73 |
| D | Sweep Reset | 0.07 | $242.17 |
| E | Creditor Restructuring | 0.02 | $0.00 |
| F | Dual Moat Loss | 0.01 | $142.05 |
| | **Probability-weighted** | **1.00** | **$369.49** |