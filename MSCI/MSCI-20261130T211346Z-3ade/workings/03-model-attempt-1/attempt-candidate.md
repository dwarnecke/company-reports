**Constants | Valuation date November 30, 2026 | `r = 0.0493 + 0.0441 = 0.0934` exactly | 10-year nominal Treasury par yield 4.93% on November 30, 2026 | Damodaran trailing-12-month adjusted-payout implied U.S. equity risk premium 4.41% on November 1, 2026 | 71.7 million diluted common shares | estimated excess assets $136.058 million | book `L = 6,716.9 / 3,731.8 = 179.9909%` displayed | USD millions except rates and USD per share.** [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [MSCI, Q3 2026 Form 10-Q, cover, balance sheet and Notes 4–8](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)

## Outcome schedules

**Probability-weighted value is $378.81 per share.** Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. All cash flows are at period end. The schedules show derived forecast outputs rounded to the nearest million. The [PowerShell model](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261130T211346Z-3ade/workings/03-model-dcf.ps1) prints the individual expense lines, balance-sheet components and valuation calculations. It passed the known-result discount test, each annual balance-sheet check and each terminal growth convergence check.

In the schedules, **Index** is subscription / asset-based / other revenue. **A / C / P** is Analytics / Sustainability and Climate / Private Assets. **Interest / tax / NI** ends with normalized net income to common. **Investment** is D&A / capex / change in operating net working capital / other reinvestment. Net borrowing includes settlement of seller financing. **Owner / PV** is owner cash flow / its present value. **NWC / productive** is closing operating net working capital / property, intangibles and goodwill. **Funding** is closing bank and bond principal / seller claims / normalized book equity.

### W1 · Benchmark Continuity · $395.40 per share

Contract renewals, custom-index sales and growth in linked assets offset fee-yield pressure. Margin rises gradually as the Index franchise spreads production costs over a larger revenue base and sales and overhead grow more slowly than revenue. Period-10 revenue grows **3.56%**, approaching a **3.00%** terminal rate. Equity value before the floor is **$395.40** per share.

| Period | Index | A / C / P | Revenue | EBIT / margin | SBC | Interest / tax / NI |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1166 / 993 / 69 | 819 / 388 / 321 | 3755 | 2131 / 56.7% | 146 | 298 / 351 / 1482 |
| 2 | 1276 / 1049 / 70 | 877 / 405 / 346 | 4024 | 2297 / 57.1% | 157 | 300 / 388 / 1609 |
| 3 | 1385 / 1108 / 72 | 936 / 424 / 372 | 4297 | 2468 / 57.4% | 168 | 297 / 426 / 1746 |
| 4 | 1489 / 1170 / 73 | 997 / 443 / 400 | 4571 | 2641 / 57.8% | 178 | 312 / 461 / 1869 |
| 5 | 1591 / 1231 / 75 | 1057 / 461 / 427 | 4842 | 2814 / 58.1% | 187 | 329 / 494 / 1991 |
| 6 | 1691 / 1291 / 77 | 1115 / 480 / 453 | 5106 | 2985 / 58.5% | 196 | 361 / 529 / 2095 |
| 7 | 1786 / 1348 / 80 | 1171 / 498 / 479 | 5361 | 3151 / 58.8% | 204 | 360 / 565 / 2226 |
| 8 | 1876 / 1404 / 82 | 1223 / 515 / 503 | 5603 | 3312 / 59.1% | 211 | 379 / 597 / 2337 |
| 9 | 1959 / 1456 / 84 | 1272 / 532 / 526 | 5829 | 3465 / 59.4% | 218 | 390 / 628 / 2447 |
| 10 | 2034 / 1505 / 87 | 1317 / 548 / 547 | 6036 | 3608 / 59.8% | 223 | 421 / 653 / 2534 |

| Period | Investment | Net borrowing | Owner / PV | NWC / productive | Assets | Funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 208 / 176 / −16 / 35 | −45 | 1452 / 1328 | −623 / 4042 | 5668 | 6734 / 20 / −3128 |
| 2 | 217 / 189 / −50 / 43 | −84 | 1560 / 1305 | −673 / 4056 | 5751 | 6669 / 0 / −3084 |
| 3 | 226 / 201 / −51 / 49 | −50 | 1724 / 1319 | −725 / 4080 | 5845 | 6620 / 0 / −3067 |
| 4 | 233 / 213 / −52 / 55 | −33 | 1854 / 1297 | −777 / 4114 | 5950 | 6587 / 0 / −3058 |
| 5 | 241 / 223 / −46 / 56 | −15 | 1984 / 1270 | −823 / 4152 | 6058 | 6572 / 0 / −3056 |
| 6 | 247 / 232 / −45 / 56 | −6 | 2092 / 1224 | −868 / 4193 | 6172 | 6567 / 0 / −3054 |
| 7 | 252 / 241 / −43 / 56 | 4 | 2228 / 1192 | −911 / 4239 | 6288 | 6571 / 0 / −3055 |
| 8 | 256 / 249 / −41 / 159 | 200 | 2426 / 1188 | −952 / 4391 | 6507 | 6771 / 0 / −3144 |
| 9 | 258 / 257 / −38 / 269 | 411 | 2630 / 1177 | −991 / 4658 | 6836 | 7182 / 0 / −3327 |
| 10 | 260 / 263 / −35 / 385 | 368 | 2549 / 1044 | −1026 / 5046 | 7282 | 7550 / 0 / −3342 |

### W2 · Total Portfolio Adoption · $471.19 per share

Private Assets and Analytics accelerate through period 4 as implementations convert into recurring contracts. Development, servicing and sales spending absorb early gains. Margin recovers after period 4 as deployments become more repeatable. The higher share of service-intensive businesses keeps the terminal margin below W1. Period-10 growth is **4.78%**, approaching **3.50%**. Equity value before the floor is **$471.19** per share.

| Period | Index | A / C / P | Revenue | EBIT / margin | SBC | Interest / tax / NI |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1173 / 1000 / 71 | 831 / 391 / 330 | 3797 | 2122 / 55.9% | 148 | 298 / 350 / 1475 |
| 2 | 1299 / 1069 / 75 | 913 / 416 / 371 | 4141 | 2301 / 55.6% | 163 | 303 / 388 / 1610 |
| 3 | 1430 / 1142 / 79 | 1010 / 445 / 423 | 4529 | 2503 / 55.3% | 180 | 303 / 431 / 1768 |
| 4 | 1566 / 1222 / 83 | 1126 / 481 / 488 | 4966 | 2727 / 54.9% | 199 | 323 / 476 / 1929 |
| 5 | 1702 / 1302 / 87 | 1244 / 516 / 556 | 5406 | 2994 / 55.4% | 215 | 346 / 527 / 2122 |
| 6 | 1835 / 1382 / 92 | 1361 / 550 / 625 | 5844 | 3265 / 55.9% | 230 | 382 / 581 / 2301 |
| 7 | 1963 / 1460 / 96 | 1475 / 584 / 692 | 6269 | 3534 / 56.4% | 245 | 389 / 637 / 2508 |
| 8 | 2085 / 1537 / 100 | 1582 / 616 / 755 | 6674 | 3796 / 56.9% | 258 | 414 / 688 / 2695 |
| 9 | 2196 / 1611 / 103 | 1681 / 646 / 812 | 7049 | 4047 / 57.4% | 270 | 427 / 739 / 2882 |
| 10 | 2295 / 1681 / 107 | 1768 / 674 / 861 | 7386 | 4282 / 58.0% | 281 | 432 / 789 / 3061 |

| Period | Investment | Net borrowing | Owner / PV | NWC / productive | Assets | Funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 213 / 190 / −31 / 73 | 17 | 1472 / 1347 | −638 / 4091 | 5728 | 6796 / 20 / −3156 |
| 2 | 226 / 214 / −74 / 95 | −5 | 1597 / 1336 | −712 / 4174 | 5901 | 6811 / 0 / −3147 |
| 3 | 242 / 239 / −85 / 113 | 47 | 1789 / 1369 | −797 / 4285 | 6114 | 6858 / 0 / −3173 |
| 4 | 258 / 268 / −97 / 134 | 85 | 1967 / 1376 | −894 / 4429 | 6374 | 6943 / 0 / −3216 |
| 5 | 277 / 288 / −84 / 138 | 118 | 2174 / 1391 | −978 / 4578 | 6640 | 7062 / 0 / −3274 |
| 6 | 294 / 308 / −84 / 140 | 126 | 2357 / 1379 | −1062 / 4732 | 6914 | 7188 / 0 / −3330 |
| 7 | 310 / 326 / −82 / 141 | 134 | 2567 / 1374 | −1144 / 4889 | 7188 | 7321 / 0 / −3389 |
| 8 | 325 / 343 / −79 / 248 | 229 | 2737 / 1340 | −1223 / 5155 | 7566 | 7550 / 0 / −3431 |
| 9 | 337 / 357 / −75 / 375 | 0 | 2561 / 1147 | −1298 / 5550 | 8065 | 7550 / 0 / −3111 |
| 10 | 347 / 369 / −68 / 520 | 0 | 2586 / 1059 | −1366 / 6092 | 8700 | 7550 / 0 / −2636 |

### W3 · Benchmark Mandate Migration · $218.19 per share

Early competitive losses and lower renewal pricing reduce the return on maintaining broad index coverage. Period 9, ending November 2035, includes a larger mandate loss at the first covered BlackRock term-end window. Period-10 growth recovers to **2.56%** on the smaller base and approaches **2.00%**. Remaining franchises still earn cash. Their protection is insufficient to award a company-wide premium on new capital after period 10. Equity value before the floor is **$218.19** per share.

| Period | Index | A / C / P | Revenue | EBIT / margin | SBC | Interest / tax / NI |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1144 / 968 / 69 | 813 / 384 / 319 | 3697 | 2057 / 55.7% | 147 | 298 / 347 / 1413 |
| 2 | 1221 / 980 / 68 | 862 / 397 / 340 | 3867 | 2092 / 54.1% | 157 | 311 / 356 / 1424 |
| 3 | 1282 / 974 / 67 | 910 / 409 / 361 | 4003 | 2106 / 52.6% | 166 | 313 / 362 / 1431 |
| 4 | 1326 / 950 / 66 | 957 / 421 / 383 | 4103 | 2094 / 51.0% | 172 | 343 / 356 / 1395 |
| 5 | 1368 / 934 / 65 | 1004 / 433 / 404 | 4208 | 2140 / 50.9% | 177 | 375 / 360 / 1405 |
| 6 | 1410 / 925 / 65 | 1049 / 444 / 425 | 4318 | 2190 / 50.7% | 183 | 423 / 365 / 1401 |
| 7 | 1451 / 923 / 65 | 1092 / 455 / 446 | 4431 | 2241 / 50.6% | 188 | 424 / 377 / 1440 |
| 8 | 1491 / 927 / 65 | 1134 / 465 / 465 | 4546 | 2295 / 50.5% | 194 | 450 / 384 / 1461 |
| 9 | 1431 / 820 / 66 | 1173 / 474 / 483 | 4447 | 2222 / 50.0% | 191 | 467 / 367 / 1388 |
| 10 | 1466 / 836 / 67 | 1209 / 483 / 500 | 4561 | 2276 / 49.9% | 196 | 509 / 371 / 1396 |

| Period | Investment | Net borrowing | Owner / PV | NWC / productive | Assets | Funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 207 / 177 / 15 / 31 | 9 | 1406 / 1286 | −591 / 4040 | 5652 | 6788 / 20 / −3150 |
| 2 | 215 / 188 / 5 / 34 | 1 | 1414 / 1182 | −586 / 4046 | 5702 | 6809 / 0 / −3142 |
| 3 | 222 / 198 / 13 / 33 | 40 | 1449 / 1109 | −574 / 4056 | 5746 | 6848 / 0 / −3163 |
| 4 | 226 / 205 / 20 / 33 | 58 | 1421 / 994 | −554 / 4068 | 5783 | 6907 / 0 / −3192 |
| 5 | 226 / 208 / −7 / 32 | 12 | 1411 / 903 | −561 / 4082 | 5823 | 6919 / 0 / −3200 |
| 6 | 226 / 210 / −7 / 32 | 15 | 1408 / 824 | −568 / 4098 | 5869 | 6934 / 0 / −3207 |
| 7 | 226 / 213 / −7 / 31 | 18 | 1448 / 775 | −576 / 4116 | 5918 | 6952 / 0 / −3215 |
| 8 | 226 / 215 / −7 / 157 | 251 | 1572 / 769 | −583 / 4262 | 6097 | 7203 / 0 / −3326 |
| 9 | 215 / 208 / 20 / 273 | 347 | 1450 / 649 | −563 / 4527 | 6334 | 7550 / 0 / −3388 |
| 10 | 214 / 210 / −7 / 401 | 0 | 1007 / 412 | −570 / 4924 | 6762 | 7550 / 0 / −2999 |

### W4 · Workflow Displacement · $318.96 per share

Index follows W1. Analytics, Climate and Private Assets slow or contract as customers transfer workflow spending. Early costs reflect retaining data capabilities and restructuring delivery. The later recovery in consolidated margin comes from a greater Index weight and lower application development spending. Period-10 growth is **3.15%**, approaching **2.75%**. Equity value before the floor is **$318.96** per share.

| Period | Index | A / C / P | Revenue | EBIT / margin | SBC | Interest / tax / NI |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1166 / 993 / 69 | 795 / 379 / 315 | 3715 | 2083 / 56.1% | 145 | 298 / 352 / 1433 |
| 2 | 1276 / 1049 / 70 | 808 / 381 / 326 | 3910 | 2166 / 55.4% | 155 | 307 / 372 / 1487 |
| 3 | 1385 / 1108 / 72 | 805 / 379 / 329 | 4078 | 2238 / 54.9% | 165 | 308 / 390 / 1541 |
| 4 | 1489 / 1170 / 73 | 785 / 372 / 325 | 4214 | 2294 / 54.4% | 173 | 333 / 399 / 1562 |
| 5 | 1591 / 1231 / 75 | 771 / 367 / 324 | 4359 | 2406 / 55.2% | 178 | 361 / 418 / 1627 |
| 6 | 1691 / 1291 / 77 | 762 / 366 / 324 | 4511 | 2522 / 55.9% | 183 | 403 / 438 / 1681 |
| 7 | 1786 / 1348 / 80 | 760 / 366 / 327 | 4667 | 2640 / 56.6% | 189 | 404 / 464 / 1772 |
| 8 | 1876 / 1404 / 82 | 763 / 369 / 332 | 4825 | 2759 / 57.2% | 195 | 427 / 486 / 1846 |
| 9 | 1959 / 1456 / 84 | 771 / 374 / 339 | 4983 | 2877 / 57.7% | 200 | 438 / 510 / 1929 |
| 10 | 2034 / 1505 / 87 | 785 / 381 / 349 | 5140 | 2995 / 58.3% | 206 | 472 / 530 / 1994 |

| Period | Investment | Net borrowing | Owner / PV | NWC / productive | Assets | Funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 208 / 178 / 5 / 34 | −3 | 1422 / 1300 | −602 / 4043 | 5660 | 6776 / 20 / −3144 |
| 2 | 216 / 192 / −8 / 39 | −9 | 1472 / 1232 | −610 / 4058 | 5726 | 6787 / 0 / −3133 |
| 3 | 223 / 204 / −2 / 41 | 36 | 1557 / 1191 | −612 / 4080 | 5790 | 6823 / 0 / −3152 |
| 4 | 228 / 215 / 5 / 42 | 62 | 1589 / 1112 | −607 / 4109 | 5855 | 6885 / 0 / −3182 |
| 5 | 228 / 218 / −18 / 41 | 24 | 1638 / 1048 | −625 / 4140 | 5923 | 6909 / 0 / −3196 |
| 6 | 229 / 221 / −19 / 41 | 26 | 1693 / 991 | −643 / 4173 | 5998 | 6935 / 0 / −3207 |
| 7 | 229 / 224 / −19 / 40 | 29 | 1784 / 955 | −663 / 4208 | 6076 | 6963 / 0 / −3220 |
| 8 | 228 / 227 / −19 / 116 | 171 | 1921 / 941 | −682 / 4323 | 6234 | 7134 / 0 / −3296 |
| 9 | 228 / 229 / −19 / 198 | 325 | 2073 / 928 | −701 / 4522 | 6477 | 7459 / 0 / −3440 |
| 10 | 226 / 231 / −19 / 285 | 92 | 1813 / 743 | −720 / 4812 | 6810 | 7550 / 0 / −3260 |

### W5 · Debt Restructuring · $0.00 per share

The modeled event is at the end of period 4, when the 2030 revolver and note maturities test refinancing. The recovery inputs are judgments conditional on distress. Retain **60%** of trailing Index revenue and **75%** of trailing other revenue, yielding **$2,271.4 million** in retained sales. A **26%** stressed operating margin and **21%** tax produce **$466.5 million** of annual debt-free cash after replacement investment equal to D&A. Capitalizing flat cash at `r` gives **$4,995.2 million** of enterprise proceeds. After **$175.0 million** of restructuring costs and **$6,798.7 million** of principal and seller claims, the residual is **−$1,978.5 million**. The model assumes cash is conserved or consumed in the workout and common receives no interim distributions. The discounted unfloored residual is **−$19.31 per share**, floored to **$0.00**. The actual recovery, claim mix and distressed operating costs are unverified. [MSCI, Q3 2026 Form 10-Q, Notes 5 and 7 and Part I Item 2, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)

### Terminal and present-value bridge

The same discount rate applies to every base outcome. Period-11 interest is charged on period-10 closing principal at the fully refinanced rate. `g / R` is the reinvested share of period-11 NOPAT. The separate gross-reinvestment bridge below preserves period-10 capex, D&A and working-capital ratios. Dollar figures are derived.

| ID | Period-10 growth / `g` | `r` / `R` / NOPAT reinvested | P11 revenue | P11 EBIT / NOPAT | P11 interest / NI | P11 net investment / new debt | P11 owner cash | Terminal value | PV periods 1–10 / PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 3.56% / 3.00% | 9.34% / 24.00% / 12.50% | 6217.49 | 3716.06 / 2954.27 | 445.40 / 2600.18 | 369.28 / 226.50 | 2457.39 | 38760.16 | 12343.43 / 15870.65 |
| W2 | 4.78% / 3.50% | 9.34% / 24.00% / 14.58% | 7644.26 | 4431.45 / 3523.00 | 434.08 / 3177.91 | 513.77 / 264.25 | 2928.39 | 50143.72 | 13116.76 / 20531.74 |
| W3 | 2.56% / 2.00% | 9.34% / 9.34% / 21.41% | 4652.05 | 2321.81 / 1834.23 | 517.13 / 1425.70 | 392.77 / 151.00 | 1183.93 | 16129.88 | 8903.67 / 6604.51 |
| W4 | 3.15% / 2.75% | 9.34% / 24.00% / 11.46% | 5281.26 | 3077.59 / 2431.30 | 483.15 / 2049.61 | 278.59 / 207.63 | 1978.65 | 30024.99 | 10439.46 / 12293.97 |

| ID | P11 D&A | P11 capex | P11 working-capital investment | P11 other reinvestment | Effective P11 funding share |
|---|---:|---:|---:|---:|---:|
| W1 | 267.35 | 270.46 | −30.79 | 396.96 | 61.33% |
| W2 | 359.28 | 382.21 | −47.82 | 538.66 | 51.43% |
| W3 | 218.65 | 213.99 | −11.40 | 408.82 | 38.45% |
| W4 | 232.38 | 237.66 | −19.79 | 293.09 | 74.53% |

## Material assumptions and evidence

All linked sources were retrieved November 30, 2026. Forecast inputs are judgments unless identified as filed, guided or derived.

### Opening cash, financing and balance sheet

- **Period 1 and cash cutoff · W1–W4.** Q4 2026 revenue is estimated at **$910.0 million**, with Index subscription / asset-based / other revenue of **276 / 244 / 21** and Analytics / Climate / Private Assets of **197 / 95 / 77**. The Q3 comparison is **269.5 / 246.6 / 16.5** and **191.0 / 93.7 / 74.7**. Subscription contracts support the sequential increase. Asset fees ease slightly from Q3, consistent with the October linked-ETF AUM decline and the September asset-based Run Rate. The Q4 expense, D&A, capex, interest and CFO estimates are **391.7 / 50.5 / 41.1 / 74.6 / 566.3**, each derived from FY2026 guidance midpoints less the filed nine months. The Q4 tax proxy is **18.75%** from the adjusted guidance midpoint, and the Q4 SBC estimate is **35.0**. Full-calendar 2027 revenue is derived at **3,783.56 / 3,829.01 / 3,719.39 / 3,739.77** in W1–W4. Period 1 includes one-third of forecast Q4 2026 plus January–November 2027. December 2027 is removed using one-third of each revenue stream’s FY2025 Q4 share. The forecast carries higher January 2027 BlackRock repricing pressure in the fee-yield assumptions. [MSCI, Q3 2026 earnings release, Full-Year Guidance and Tables 11–12](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm), [MSCI, Q3 2026 Form 10-Q, Item 2, Segment Results and Run Rate](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), [MSCI, October 2026 linked ETF AUM row](https://ir.msci.com/aum-etfs-linked-msci-indexes), [MSCI, January 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm)
- **Excess assets · W1–W4.** September cash of **261.0** plus estimated October–November CFO of **377.533**, less capex of **27.4**, disclosed incremental October repurchases of **74.9** and estimated November dividends of **146.575**, gives **389.658** at November 30. The first two operating amounts use two-thirds of Q4. Dividend cash uses **$2.05 × 71.5 million** basic shares as a record-date proxy. The model holds **250.0** of operating cash, the midpoint of MSCI’s disclosed global range, plus **3.6** of restricted cash. The **160.3** of reported September foreign cash is allocated inside the operating reserve. Actual domiciles at November 30, further restricted or trapped balances, post-October 19 purchases and unreported borrowings are unverified. Each additional **$71.7 million** net cash use would reduce value by **$1 per share**. Cash interest income is excluded from normalized profit. [MSCI, Q3 2026 Form 10-Q, balance sheet, Part I Item 2 Cash Flows and Note 12](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), [MSCI, Q3 2026 earnings release, Share Count and Share Repurchases](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm)
- **Operating capital and liability classification · W1–W4.** September invested capital comprises **253.6** operating and restricted cash, **−526.7** core NWC, **4,046.0** productive assets and goodwill, **341.2** other operating assets, less **382.3** other operating liabilities. Trade liabilities, deferred revenue, taxes, leases and employee pension and retirement obligations are operating. Lease assets and liabilities stay in those balances, and lease cost stays in operating expense. Operating lease amortization is excluded from the D&A add-back. Bank and note principal is financing. The disclosed **38.7** seller claim is financing, paid as **18.8** in P1 and **19.9** in P2. Working capital removes the separately identified current lease and seller balances. The latest-quarter **6,716.9** carrying value supplies `L`. The debt roll and coupon calculations use **6,760.0** principal. [MSCI, Q3 2026 Form 10-Q, balance sheet and Notes 5, 7 and 8](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), [MSCI, FY2025 Form 10-K, Notes 1 and 10, leases and retirement plans](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm)
- **Balance-sheet roll · W1–W4.** Estimated November opening balances are **253.6** operating cash, **−606.896** NWC, **4,039.733** productive assets, **341.2** other operating assets, **382.3** other operating liabilities, **6,760.0** principal debt, **38.7** seller claims and **−3,153.363** equity. The Q4 implied working-capital release of **120.294** reconciles normalized net income plus D&A and SBC to guided CFO. It absorbs unquantified timing and other CFO adjustments. Two-thirds enter the November opening NWC. December takes the remaining one-third before January–November moves NWC to the P1 target. Gross current operating assets follow the September-to-trailing-revenue ratio `947.1 / 3,432.359`. Current operating liabilities are those assets less signed NWC. Productive assets roll by capex plus new other reinvestment less D&A. Other operating assets fall as tax credits are used. Equity rolls by net income less that deferred-tax drawdown and owner distributions. The diluted count stays fixed, and SBC is expensed as an economic cash cost. [MSCI, Q3 2026 Form 10-Q, balance sheet, cash flows and Note 4](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)
- **Borrowing and interest · W1–W4.** Forecast bank net borrowing starts at `L × net investment`. Positive draws are capped by the **790.0** of disclosed incremental revolver capacity and a conservative principal ceiling of **4.25×** modeled EBITDA. The latter is a proxy for the defined covenant. The revolver commitment expires in **2030**. Preserving this funding envelope afterward is a refinancing assumption. Existing notes accrue their filed coupons on opening principal while outstanding. The opening revolver rate is **5.30%** in P1. From P2, variable and refinanced principal costs **5.80% / 5.65% / 6.75% / 6.30%** in W1–W4, with **7.5** per year in financing-fee amortization. In P11 I apply the lender-capacity exception and cap draws at `g × P10 principal`, subject to the covenant ceiling, to preserve period-10 leverage. Mechanical P11 borrowing at book `L` would be **664.68 / 924.74 / 706.95 / 501.43**, versus modeled **226.50 / 264.25 / 151.00 / 207.63**. Applying the literal uncapped book `L` in the terminal formula would give **$434.87 / $535.78 / $261.44 / $344.42** per share. Those figures isolate the financing judgment. [MSCI, Q3 2026 Form 10-Q, Note 7 and Part I Item 2, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)

### Revenue, expenses and reinvestment

Each triplet gives the **P1 / P4 / P10** percentage assumptions. Intermediate periods interpolate linearly. The P1 rates build fiscal 2027 before the calendar splice. Index asset-based fees compound billable volume and effective yield, so volume growth and pricing contribute separately. The subscription or segment growth rates are net of modeled churn and include renewals, upsells, pricing and new adoption. Fund-level fee schedules, cohort prices and the ETF/non-ETF/derivative split in dollar fees are unavailable.

| Revenue driver | W1 | W2 | W3 | W4 |
|---|---|---|---|---|
| Index subscriptions | 10.5 / 7.5 / 3.8 | 11.3 / 9.5 / 4.5 | 8.3 / 3.4 / 2.4 | 10.5 / 7.5 / 3.8 |
| Index billable volume | 9.5 / 7.5 / 4.3 | 10.0 / 8.5 / 5.0 | 7.5 / 2.5 / 3.2 | 9.5 / 7.5 / 4.3 |
| Index effective fee yield | −3.4 / −1.8 / −0.9 | −3.0 / −1.4 / −0.6 | −4.2 / −4.8 / −1.2 | −3.4 / −1.8 / −0.9 |
| Index non-recurring | 1.0 / 2.5 / 3.0 | 4.5 / 5.5 / 3.5 | 0.0 / −2.0 / 2.0 | 1.0 / 2.5 / 3.0 |
| Analytics | 7.3 / 6.5 / 3.5 | 9.0 / 11.5 / 5.2 | 6.4 / 5.2 / 3.1 | 3.8 / −2.5 / 1.8 |
| Sustainability and Climate | 4.5 / 4.5 / 3.0 | 5.5 / 7.9 / 4.3 | 3.5 / 2.9 / 1.9 | 1.8 / −1.8 / 2.0 |
| Private Assets | 8.0 / 7.3 / 4.0 | 11.0 / 15.5 / 6.0 | 7.0 / 6.0 / 3.5 | 5.7 / −1.2 / 2.9 |

W1 uses lower billable volume growth than the recent market-driven AUM growth and retains the demonstrated fee compression. W2’s acceleration is concentrated in Analytics and Private Assets, consistent with reported net new sales and Sampension’s implementation. Contract economics remain unverified. W3’s P9 Index subscription and billable volume growth are overridden to **−4%** and **−10%**. The term-end window and Vanguard’s migration establish the mechanism. The size of the shock is a judgment. W4’s contraction is concentrated in non-Index workflows, supported by competing integrated offerings and weaker ratings retention. The recoveries after P4 reflect smaller installed bases and continuing need for underlying data and risk tools. [MSCI, Q3 2026 Form 10-Q, Item 2, Sales, Retention and Segment Results](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), [MSCI, Sampension implementation, Solution and Impact](https://www.msci.com/data-and-analytics/private-asset-solutions/sampension-strengthens-private-capital-management), [MSCI, January 2026 BlackRock amendment, Item 1.01](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm), [MSCI, Vanguard benchmark transition](https://ir.msci.com/node/9086), [LSEG, Workspace Private Markets Add-on](https://www.lseg.com/en/data-analytics/products/workspace/updates/private-public-markets-add-on)

**Cost build.** Direct production and service costs use relative cost weights of **9% / 22% / 25% / 30%** for Index / Analytics / Climate / Private Assets. Those are allocation judgments because the filing reports consolidated cost of revenue and segment Adjusted EBITDA expense. The weights are scaled to Q4 non-SBC production costs and then multiplied by the scenario’s direct-cost factor. The Q4 expense allocation follows Q3 functional expenses of **152.2 / 90.2 / 47.6 / 47.2** for cost of revenue / sales / R&D / G&A, with the identified acquisition adjustment removed from G&A. I allocate Q4 SBC **34% / 30% / 19% / 17%** across those functions, then show SBC once as a separate expense. Every EBIT margin is derived from the resulting revenue mix, direct costs, separately modeled sales, R&D, overhead, SBC and D&A. Near-term efficiency savings are reinvested, consistent with management’s Q3 remarks. W1 earns later scale from reuse and lower selling and overhead intensity. W2’s support burden rises ahead of slower, more repeatable deployment. W3’s decline reflects fixed data and governance costs on a weaker fee base. W4’s rebound reflects Index mix and reduced spending on displaced applications. [MSCI, FY2025 Form 10-K, Item 7 operating expenses and Note 13](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), [MSCI, Q3 2026 Form 10-Q, income statement and Item 2 operating expenses](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), [MSCI, October 20 earnings call, Wiechmann and Fernandez on reinvesting efficiency gains](https://www.fool.com/earnings/call-transcripts/2026/10/20/msci-msci-q3-2026-earnings-call-transcript/)

| Cost or capital driver, P1 / P4 / P10 | W1 | W2 | W3 | W4 |
|---|---|---|---|---|
| Direct-cost factor, multiplier | 1.000 / 0.990 / 0.980 | 1.015 / 1.035 / 0.990 | 1.025 / 1.160 / 1.200 | 1.025 / 1.100 / 1.080 |
| Sales expense before SBC, % revenue | 8.9 / 8.7 / 8.3 | 9.1 / 9.3 / 8.5 | 9.2 / 10.1 / 10.6 | 9.1 / 9.6 / 9.1 |
| Expensed R&D before SBC, % revenue | 4.7 / 4.6 / 4.4 | 5.1 / 5.6 / 4.7 | 4.8 / 5.2 / 4.9 | 4.8 / 5.3 / 4.5 |
| G&A before SBC, % revenue | 4.6 / 4.5 / 4.3 | 4.6 / 4.5 / 4.1 | 4.8 / 5.4 / 5.4 | 4.7 / 4.9 / 4.7 |
| SBC, % revenue | 3.9 / 3.9 / 3.7 | 3.9 / 4.0 / 3.8 | 4.0 / 4.2 / 4.3 | 3.9 / 4.1 / 4.0 |
| Organic capex, % revenue | 4.70 / 4.65 / 4.35 | 5.05 / 5.40 / 5.00 | 4.80 / 5.00 / 4.60 | 4.80 / 5.10 / 4.50 |
| Operating D&A, % revenue | 5.55 / 5.10 / 4.30 | 5.60 / 5.20 / 4.70 | 5.60 / 5.50 / 4.70 | 5.60 / 5.40 / 4.40 |
| Signed NWC, % revenue | −16.6 / −17.0 / −17.0 | −16.8 / −18.0 / −18.5 | −16.0 / −13.5 / −12.5 | −16.2 / −14.4 / −14.0 |
| Other reinvestment before economic fade, % revenue | 1.0 / 1.2 / 0.9 | 2.1 / 2.7 / 1.8 | 0.9 / 0.8 / 0.6 | 1.0 / 1.0 / 0.7 |
| Tax before carryforward use, % pretax income | 19.5 / 20.0 / 20.5 | 19.5 / 20.0 / 20.5 | 20.0 / 20.5 / 21.0 | 20.0 / 20.5 / 21.0 |

- **Organic and other reinvestment · W1–W4.** Research derived **160.2** trailing organic capex, of which **120.5** was capitalized software, and **197.9** operating D&A. The filed amortization schedule on September 2026 intangibles declines from **165.3** in 2027 to **78.8** in 2030, as future software investment begins to replenish the asset base. Working capital reflects annual advance billing. W3 and W4 lose some of that funding advantage as contracts migrate or mix changes. For P8–P10 the other reinvestment budget fades from the historical-spending path to the residual required by `g / R × NOPAT` at steady growth, preserving the named capex, D&A and NWC ratios. This is an economic provision for acquired content, data rights and other productive investment. Historical acquisition cash was lumpy, from **12.145** in FY2025 including deferred payments to **727.342** in FY2023. The modeled steady recurring spend, especially W3’s **408.82** in P11, is a material judgment. [MSCI, FY2025 Form 10-K, cash flows and Notes 1, 5 and 9](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), [MSCI, Q3 2026 Form 10-Q, cash flows and Note 6, amortization schedule](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)
- **Taxes · W1–W4.** Research derived **17.8%** trailing book tax after removing the restructuring effects. Trailing cash tax of **308.8** on **1,623.3** pretax income is about **19.0%**. The U.S. statutory rate is **21%**. The modeled rates converge toward statutory as the benefit from jurisdiction mix becomes less certain. FY2025 disclosed **41.770** of tax-credit assets and **8.176** of loss-carryforward tax value. The model realizes **5.0 per year** in W1 and W2 and **3.0 per year** in W3 and W4 for periods 1–5, subject to the judgment that the relevant taxable income and credits coincide. The exact remaining eligible balance at the valuation date is unavailable. No incremental carryforward benefit enters terminal cash. [MSCI, FY2025 Form 10-K, Note 12, tax-rate reconciliation and deferred tax table](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), [MSCI, Q3 2026 earnings release, guidance and adjusted income bridge](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm), [IRS, Form 1120 instructions, Schedule J line 1a](https://www.irs.gov/instructions/i1120)
- **Terminal growth and return · W1–W4.** The chosen `g` rates range from inflation-like growth after benchmark migration to inflation plus continued real adoption in W2. They sit below the September FOMC longer-run medians of **2.0% real GDP growth** and **2.0% PCE inflation** taken together. MSCI’s derived FY2025 ROIC is **42.18%**, calculated from **1,713.567** EBIT at **16.99%** normalized tax divided by average operating capital of **3,443.612** and **3,300.681** at FY2024 and FY2025 year-end. Negative operating working capital helps explain that high historical return. I use **24%** on new capital in W1, W2 and W4, below both the historical company return and Damodaran’s **31.06%** January 2026 U.S. Business & Consumer Services aggregate. The benchmark is broad. The support within MSCI is the size and proven reuse economics of its Index franchise. W3 earns **`r`** on new capital because its flagship standard loses reach, while narrower surviving protections carry less of the marginal investment. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Aswath Damodaran, January 2026 U.S. Margins and ROC, Business & Consumer Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html), [MSCI, FY2025 Form 10-K, consolidated statements and Notes 5, 12 and 13](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| W1 | 59.77% | Index production reuse, slower selling and overhead growth, and continued software and data reinvestment | Flagship benchmark adoption and Index scale, with embedded Analytics support | 24.00% | Damodaran U.S. Business & Consumer Services 31.06%, checked against MSCI FY2025 ROIC of 42.18% |
| W2 | 57.97% | Repeatable deployments absorb support and development costs, with a larger share of service-intensive operations | Flagship Index adoption and scale, plus conditional captivity in implemented workflows | 24.00% | Same benchmark and historical check |
| W3 | 49.91% | Reduced fee realization, core governance costs and higher selling intensity | No company-wide terminal premium. Narrower workflow and scale protections survive | 9.34% | — |
| W4 | 58.27% | Higher Index weight, continued data servicing and lower application development intensity | Flagship Index adoption and reusable production | 24.00% | Same benchmark and historical check |

## Sensitivities

The rate cases hold the explicit operating forecast fixed and reset `R` with `r` in W3. The borrowing case holds net new bank and bond borrowing at zero, refinances scheduled principal and settles seller claims. The ratio case holds period-4 operating margin, capex, operating D&A and NWC ratios from period 5 onward, preserving the same revenue path. All values are floored USD per share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | 470.82 | 340.52 | 374.05 | 386.15 |
| W2 | 572.88 | 399.42 | 443.22 | 451.93 |
| W3 | 243.87 | 197.29 | 204.64 | 222.29 |
| W4 | 376.08 | 276.89 | 299.32 | 303.51 |
| W5 | 0.00 | 0.00 | 0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Benchmark Continuity | 0.60 | $395.40 |
| W2 | Total Portfolio Adoption | 0.20 | $471.19 |
| W3 | Benchmark Mandate Migration | 0.10 | $218.19 |
| W4 | Workflow Displacement | 0.08 | $318.96 |
| W5 | Debt Restructuring | 0.02 | $0.00 |
| **Total** | **Probability-weighted equity value** | **1.00** | **$378.81** |