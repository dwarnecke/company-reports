**Constants — Valuation date November 30, 2026 | `r = 0.0493 + 0.0441 = 0.0934` exactly | Treasury 10-year nominal par yield 4.93%, November 30, 2026 | Damodaran implied U.S. ERP 4.41%, November 1, 2026, trailing 12 months with adjusted payout | 335.908655 million diluted NYSE common shares | $929.265 million estimated excess assets | `L = 1,602 / 5,527 = 28.9849828117%` | USD millions except per-share values, percentages and store counts.** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Yum China, Q3 2026 Form 10-Q, balance sheet and Notes 5, 9–11](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, November 29 HKEX Next Day Disclosure Return, Section I](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1129/2026112900097.pdf)

## Outcome schedules and values

The probability-weighted value is **$52.17 per diluted common share**. All sources were retrieved November 30, 2026. The schedules are model outputs rounded for display. Periods 1–10 end on November 30 of 2027–2036, with cash discounted at each period end. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261130T211012Z-e097/workings/03-model-dcf.ps1) reproduces the schedules, tests every operating balance sheet, checks terminal growth and verifies that the unchanged Weigh probabilities sum to 1.00.

### Opening bridge and period 1

The FY2026 estimate starts with filed nine-month revenue of **$9,886 million**, EBIT of **$1,246 million** and capex of **$417 million**. It adds a modeled Q4 based on comparable-quarter segment sales, the current mix of openings and the Pizza Hut royalty change. Q4 EBIT uses the prior Q4 group margin of **187 ÷ 2,823**, plus **2.7%** of forecast company-operated Pizza Hut sales for the full-quarter royalty saving. This produces a **7.11% Q4 operating margin**, consistent with management’s expectation of a broadly stable year-over-year margin before the transaction benefit. The seasonal Q4 base is materially below Q3’s **451 ÷ 3,477**, so the model uses the corresponding prior-year quarter. [Yum China, Q3 2026 Form 10-Q, pp. 3–5 and segment MD&A](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, Q4 2025 Results, consolidated and segment schedules](https://ir.yumchina.com/news-releases/news-release-details/yum-china-reports-fourth-quarter-2025-results), [Yum China, Q3 2026 Earnings Call Transcript, pp. 5–6](https://ir.yumchina.com/static-files/6622567f-cc68-4399-8f31-f4e88459b2e8#page=5)

| Period or forecast | Revenue | EBIT | D&A | Capex | Net core openings |
|---|---:|---:|---:|---:|---:|
| Q4 2026 estimate | 3,069.2 | 218.4 | 122.0 | 233.0 | 573 |
| FY2026 estimate | 12,955.2 | 1,464.4 | 480.0 | 650.0 | |
| December 2026 portion of P1 | 1,023.1 | 72.8 | 40.7 | 77.7 | |
| FY2027 forecast used for A and D | 14,166.5 | 1,655.0 | 502.9 | 597.0 | 2,085 |
| FY2027 forecast used for B | 14,226.0 | 1,680.8 | 497.9 | 566.2 | 2,433 |
| FY2027 forecast used for C | 13,788.5 | 1,400.6 | 496.4 | 569.1 | 1,756 |

P1 combines **one-third of projected Q4 2026** with **eleven-twelfths of each FY2027 operating forecast**. Monthly splits are estimates. Working-capital investment uses the November balance-sheet endpoints. The December stub includes a **$30 million** seasonal noncash working-capital use, which subsequently reverses in part. FY2027 same-store sales in A, B and D fall within management’s **0–2%** range. C falls below that range as spending and delivery contribution weaken. B’s capex is below the company’s **$600–700 million** multiyear average guidance because franchisees fund more sites. C’s capex is below it because the company slows expansion. A’s forecast FY2027 EBIT rises faster than the company’s three-year high-single-digit target, helped by a full year of Pizza Hut royalty savings. [Yum China, Q3 2026 Earnings Call Transcript, pp. 5–6 and 10–11](https://ir.yumchina.com/static-files/6622567f-cc68-4399-8f31-f4e88459b2e8#page=6), [Yum China, 2025 Investor Day Release, 2026–2028 Outlook](https://ir.yumchina.com/news-releases/news-release-details/yum-china-unveils-rgm-30-strategy-and-three-year-financial/)

September cash, short-term investments and long-term deposits totaled **$2,337 million**. The estimated October–November operating and investing cash movement was **−$27.1 million**, using the two-month share of Q4 modeled earnings, D&A, capex and working capital. For this historical cash bridge only, the model also uses Q4 gross interest of **$8 million**, pretax investment income of **$15 million**, SBC of **$11 million** and minority distributions of **$14 million**. It deducts **$214.7 million** of estimated repurchases, two-thirds of the remaining Q4 buyback envelope implied by the **$1,500 million** annual return plan, **$1,080 million** returned through September and the declared **$98 million** December dividend. HKEX returns establish buyback activity. The **$214.7 million** figure estimates execution from the envelope. The December dividend remains a distribution within the forecast period. The August Pizza Hut purchase and its funding are already reflected in September balances. [Yum China, Q3 2026 Form 10-Q, pp. 5–6 and Notes 3, 9 and 16](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, Q3 2026 Results, capital returns](https://ir.yumchina.com/news-releases/news-release-details/yum-china-reports-third-quarter-2026-results), [Yum China, November 29 HKEX Next Day Disclosure Return, Sections I–II](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1129/2026112900097.pdf)

Estimated November liquid assets are **$2,095.3 million**. Excess assets equal that balance less the **$535 million** operating cash reserve, **$21 million** legally restricted for stored-value cards and **$649 million** excluded for uncertain deposit access, plus **$39 million** of quoted Meituan securities at filed carrying value. The $649 million equals the remaining long-term deposits and is an access haircut. Their November domicile and remittability are unverified. The **$351 million** of other investment carrying value consists of equity-method holdings and a strategic supplier investment with contingent redemption rights. Their standalone proceeds are unverified and the model gives them no excess-asset credit. The operating forecast excludes investment income, equity-method earnings and marks. [Yum China, Q3 2026 Form 10-Q, Notes 3, 7 and 11, and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, FY2025 Form 10-K, Note 13, Restricted Net Assets, and Schedule I](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm)

### A — Hybrid Expansion

**$56.13 per share, both before and after the equity floor.** Company-operated restaurants remain the main source of profit. Early openings and modest comparable-store growth lift margins through P4. Slower openings, renewed competitive pressure on prices and a maturing store base bring the margin to **11.68%** and revenue growth to **3.52%** in P10. That is within 1.27 percentage points of terminal growth.

`Corp` is corporate and unallocated external revenue, principally franchise procurement. `NI` is normalized income to common. `ΔWC` includes the change in operating cash, and a negative amount is a cash release. `Borrow` is net new borrowing. `FCFE` is owner cash flow.

| P | KFC | Pizza Hut | Other | Corp | Revenue | EBIT · margin | Interest | Tax | NCI | NI | D&A | Capex | ΔWC | Borrow | FCFE |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10338 | 2692 | 248 | 730 | 14009 | 1590 · 11.35% | 44 | 425 | 85 | 1036 | 502 | 625 | 2 | 36 | 947 |
| 2 | 11106 | 2933 | 265 | 919 | 15222 | 1812 · 11.91% | 46 | 486 | 94 | 1186 | 533 | 645 | −11 | 29 | 1115 |
| 3 | 11886 | 3177 | 280 | 1101 | 16444 | 1995 · 12.13% | 49 | 535 | 102 | 1309 | 567 | 699 | −12 | 35 | 1224 |
| 4 | 12716 | 3441 | 296 | 1287 | 17740 | 2192 · 12.36% | 51 | 589 | 110 | 1442 | 603 | 755 | −12 | 41 | 1342 |
| 5 | 13549 | 3710 | 310 | 1462 | 19031 | 2336 · 12.28% | 52 | 628 | 117 | 1539 | 647 | 830 | −6 | 51 | 1413 |
| 6 | 14321 | 3970 | 323 | 1613 | 20228 | 2468 · 12.20% | 54 | 664 | 123 | 1627 | 688 | 900 | −4 | 60 | 1479 |
| 7 | 15008 | 4213 | 334 | 1733 | 21288 | 2581 · 12.12% | 56 | 694 | 128 | 1703 | 724 | 963 | −2 | 69 | 1535 |
| 8 | 15631 | 4431 | 345 | 1834 | 22240 | 2664 · 11.98% | 58 | 717 | 132 | 1757 | 760 | 1032 | −8 | 76 | 1570 |
| 9 | 16224 | 4631 | 354 | 1922 | 23130 | 2736 · 11.83% | 60 | 736 | 136 | 1805 | 794 | 1099 | −8 | 86 | 1594 |
| 10 | 16778 | 4807 | 362 | 1998 | 23945 | 2798 · 11.68% | 63 | 752 | 139 | 1844 | 826 | 1163 | −7 | 96 | 1610 |

### B — Franchise Acceleration

**$65.38 per share, both before and after the equity floor.** Added franchise coverage raises royalties and procurement revenue and limits the company’s near-term build costs. Franchise support and procurement scale lift the margin through P7. Competitive pricing and more mature markets bring it to **12.84%** by P10. P10 revenue growth of **3.93%** is within 1.68 points of terminal growth.

| P | KFC | Pizza Hut | Other | Corp | Revenue | EBIT · margin | Interest | Tax | NCI | NI | D&A | Capex | ΔWC | Borrow | FCFE |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10351 | 2693 | 249 | 770 | 14064 | 1614 · 11.47% | 44 | 432 | 86 | 1052 | 497 | 597 | 1 | 29 | 981 |
| 2 | 11100 | 2924 | 267 | 1056 | 15347 | 1879 · 12.24% | 46 | 504 | 97 | 1233 | 527 | 609 | −17 | 19 | 1187 |
| 3 | 11861 | 3164 | 286 | 1355 | 16666 | 2113 · 12.68% | 47 | 568 | 106 | 1392 | 561 | 659 | −18 | 23 | 1336 |
| 4 | 12681 | 3431 | 304 | 1676 | 18092 | 2375 · 13.13% | 49 | 640 | 117 | 1570 | 597 | 712 | −20 | 27 | 1503 |
| 5 | 13520 | 3709 | 321 | 1995 | 19545 | 2583 · 13.22% | 49 | 697 | 125 | 1712 | 638 | 795 | −22 | 39 | 1616 |
| 6 | 14339 | 3983 | 337 | 2281 | 20941 | 2788 · 13.31% | 50 | 753 | 134 | 1851 | 677 | 876 | −22 | 51 | 1725 |
| 7 | 15117 | 4243 | 350 | 2527 | 22237 | 2983 · 13.41% | 52 | 806 | 141 | 1984 | 712 | 954 | −22 | 64 | 1827 |
| 8 | 15844 | 4483 | 362 | 2735 | 23424 | 3097 · 13.22% | 54 | 837 | 147 | 2060 | 753 | 1029 | −14 | 76 | 1874 |
| 9 | 16524 | 4706 | 373 | 2912 | 24514 | 3195 · 13.03% | 56 | 863 | 151 | 2124 | 793 | 1099 | −12 | 85 | 1915 |
| 10 | 17136 | 4905 | 382 | 3054 | 25477 | 3271 · 12.84% | 58 | 883 | 155 | 2174 | 828 | 1163 | −11 | 94 | 1944 |

### C — Platform Dependence

**$29.50 per share, both before and after the equity floor.** Promotional and fulfillment costs rise as aggregator economics improve. Fewer marginal openings, some direct-channel spending and slower revenue growth stabilize the margin after P4. It reaches **8.06%** at P10. Revenue growth of **2.40%** is within 0.65 points of terminal growth.

| P | KFC | Pizza Hut | Other | Corp | Revenue | EBIT · margin | Interest | Tax | NCI | NI | D&A | Capex | ΔWC | Borrow | FCFE |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10113 | 2597 | 244 | 708 | 13663 | 1357 · 9.93% | 48 | 360 | 75 | 873 | 496 | 599 | 5 | 32 | 796 |
| 2 | 10540 | 2701 | 255 | 844 | 14340 | 1337 · 9.32% | 51 | 354 | 75 | 858 | 516 | 590 | 22 | 28 | 789 |
| 3 | 10862 | 2780 | 265 | 948 | 14855 | 1262 · 8.49% | 54 | 332 | 72 | 804 | 535 | 606 | 26 | 28 | 735 |
| 4 | 11111 | 2846 | 274 | 1029 | 15260 | 1169 · 7.66% | 57 | 306 | 68 | 738 | 549 | 615 | 28 | 27 | 672 |
| 5 | 11326 | 2906 | 282 | 1095 | 15609 | 1218 · 7.80% | 59 | 319 | 70 | 770 | 557 | 642 | 9 | 28 | 703 |
| 6 | 11532 | 2969 | 290 | 1150 | 15941 | 1265 · 7.94% | 60 | 331 | 72 | 801 | 563 | 669 | 10 | 33 | 720 |
| 7 | 11727 | 3034 | 297 | 1195 | 16253 | 1312 · 8.07% | 62 | 344 | 74 | 832 | 569 | 693 | 10 | 39 | 736 |
| 8 | 11941 | 3102 | 303 | 1233 | 16578 | 1337 · 8.07% | 64 | 350 | 75 | 848 | 580 | 714 | 0 | 39 | 753 |
| 9 | 12191 | 3176 | 309 | 1268 | 16944 | 1366 · 8.06% | 65 | 358 | 77 | 866 | 593 | 737 | −1 | 42 | 765 |
| 10 | 12480 | 3258 | 314 | 1299 | 17351 | 1398 · 8.06% | 66 | 366 | 78 | 887 | 607 | 761 | −1 | 44 | 778 |

### D — KFC Exclusivity Loss

**$33.25 per share, both before and after the equity floor.** P1–P2 match A. Sustained KFC underperformance begins in P3. The illustrative contract tests, using rolling November years as fiscal-year proxies, compare five-year sales averages of **$11,724 million against $12,358 million** and **$11,407 million against $12,418 million**. The model assumes both misses are unwaived and the licensor authorizes another operator in P9. Existing Yum China stores continue trading and paying royalties. P10 margins recover to **8.89%** after the initial competition for sites, franchisees and customers. P10 revenue growth of **2.14%** is within 0.64 points of terminal growth. The contract calculations require actual gross brand sales and a licensor determination. The proxy establishes internal consistency for the modeled trigger. [Yum China, Amended and Restated KFC/Taco Bell Master License, definitions and §§ 2.1.3, 3.1 and 15.4.4](https://www.sec.gov/Archives/edgar/data/1673358/000119312526339048/yumc-ex10_1.htm)

| P | KFC | Pizza Hut | Other | Corp | Revenue | EBIT · margin | Interest | Tax | NCI | NI | D&A | Capex | ΔWC | Borrow | FCFE |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 11081 | 3173 | 276 | 1029 | 15560 | 1675 · 10.77% | 52 | 446 | 84 | 1093 | 545 | 577 | 12 | 13 | 1061 |
| 4 | 10761 | 3401 | 288 | 1071 | 15521 | 1631 · 10.51% | 53 | 434 | 80 | 1064 | 543 | 583 | 11 | 15 | 1029 |
| 5 | 10438 | 3635 | 298 | 1106 | 15476 | 1589 · 10.27% | 55 | 422 | 75 | 1037 | 542 | 587 | 11 | 16 | 997 |
| 6 | 10113 | 3873 | 308 | 1131 | 15425 | 1550 · 10.05% | 56 | 411 | 71 | 1012 | 540 | 597 | 11 | 20 | 964 |
| 7 | 9846 | 4107 | 317 | 1154 | 15424 | 1536 · 9.96% | 58 | 406 | 69 | 1003 | 540 | 599 | 8 | 19 | 955 |
| 8 | 9654 | 4330 | 325 | 1178 | 15486 | 1529 · 9.87% | 60 | 404 | 67 | 998 | 542 | 603 | 7 | 20 | 950 |
| 9 | 8965 | 4527 | 332 | 1146 | 14970 | 1184 · 7.91% | 71 | 306 | 48 | 760 | 524 | 570 | 93 | 40 | 661 |
| 10 | 9073 | 4711 | 339 | 1169 | 15291 | 1359 · 8.89% | 72 | 354 | 56 | 877 | 535 | 684 | 0 | 43 | 771 |

### E — Financial Restructuring

**$0.00 per share floored, versus −$1.46 unfloored.** Estimated creditor realization at P1 is **$3,764 million** against **$4,302 million** of prior claims and costs. The middle case is a creditor-led recapitalization valued on assets and businesses the estate can realize, including a conditional recovery on transferring the KFC network. The filed KFC agreement allows the licensor to purchase an affected operating business at fair value less applicable damages after a qualifying default. The **$650 million** allowance is a judgment about net realizable value above separately recovered physical assets. It does not represent a committed purchase. Pizza Hut’s **$1,264 million** recorded brand value provides a transaction anchor for that brand’s recovery. The recovery rates, timing and claim allowances are judgments. The common residual is already negative before subsidiary minority claims. [Yum China, Q3 2026 Form 10-Q, balance sheet and Notes 3, 9–11](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, Master License, §§ 14–16, particularly § 15.4.5](https://www.sec.gov/Archives/edgar/data/1673358/000119312526339048/yumc-ex10_1.htm)

| Recovery item | Basis | Amount |
|---|---|---:|
| Cash and deposits | 65% of estimated November liquid assets, reflecting access and distress costs | 1,361.9 |
| Receivables, inventory and prepaids | 75%, 45% and 10% of filed balances | 322.1 |
| Fixed assets | 30% of opening net fixed assets | 820.2 |
| Pizza Hut brand | 40% of acquired brand carrying value | 505.6 |
| Quoted and other strategic investments | 75% of the quoted balance plus $75 million for other stakes | 104.3 |
| Conditional KFC operating-rights transfer | Estimated premium above recovered fixed assets | 650.0 |
| Bank debt and finance leases | Filed financing balances | −1,602.0 |
| Payables and other current claims | 80% of payables after carving out booked leases | −1,442.4 |
| Tax and other liabilities | Filed income tax payable and non-current other liabilities | −304.0 |
| Operating lease claims | 40% of booked operating lease liabilities | −853.6 |
| Administration | Estate and transaction cost allowance | −100.0 |
| **Residual before the floor** | **Discounted one annual period for the per-share calculation** | **−538.0** |

### Operating balance sheets

In every row, invested capital equals operating cash plus noncash operating working capital plus net fixed assets plus **$3,462 million** of goodwill and intangibles less **$401 million** of other net operating liabilities. Financing equals debt plus **$735 million** of minority book capital plus operating common book capital. D1 and D2 equal A1 and A2. The decimal schedules reconcile before display rounding.

| Case/P | Operating cash | Noncash WC | Net fixed assets | Invested capital | Debt | Common book capital |
|---|---:|---:|---:|---:|---:|---:|
| Opening | 535 | −669 | 2734 | 5661 | 1602 | 3324 |
| A1 | 582 | −714 | 2857 | 5786 | 1638 | 3413 |
| A2 | 633 | −776 | 2969 | 5886 | 1667 | 3484 |
| A3 | 683 | −839 | 3100 | 6006 | 1702 | 3569 |
| A4 | 737 | −905 | 3253 | 6146 | 1743 | 3668 |
| A5 | 791 | −964 | 3436 | 6324 | 1794 | 3795 |
| A6 | 841 | −1018 | 3648 | 6532 | 1854 | 3942 |
| A7 | 885 | −1064 | 3887 | 6769 | 1923 | 4111 |
| A8 | 924 | −1112 | 4159 | 7032 | 1999 | 4298 |
| A9 | 961 | −1157 | 4464 | 7330 | 2086 | 4509 |
| A10 | 995 | −1197 | 4801 | 7660 | 2181 | 4743 |
| B1 | 584 | −717 | 2834 | 5762 | 1631 | 3396 |
| B2 | 638 | −788 | 2916 | 5827 | 1650 | 3442 |
| B3 | 693 | −861 | 3013 | 5906 | 1673 | 3498 |
| B4 | 752 | −941 | 3128 | 6000 | 1700 | 3565 |
| B5 | 812 | −1023 | 3285 | 6135 | 1739 | 3661 |
| B6 | 870 | −1103 | 3484 | 6312 | 1791 | 3786 |
| B7 | 924 | −1179 | 3726 | 6533 | 1855 | 3943 |
| B8 | 973 | −1241 | 4002 | 6795 | 1931 | 4129 |
| B9 | 1019 | −1299 | 4308 | 7089 | 2016 | 4338 |
| B10 | 1059 | −1350 | 4643 | 7413 | 2110 | 4568 |
| C1 | 568 | −697 | 2838 | 5770 | 1634 | 3401 |
| C2 | 596 | −703 | 2911 | 5866 | 1661 | 3469 |
| C3 | 617 | −698 | 2983 | 5963 | 1690 | 3539 |
| C4 | 634 | −687 | 3049 | 6057 | 1717 | 3605 |
| C5 | 649 | −692 | 3134 | 6152 | 1744 | 3673 |
| C6 | 662 | −696 | 3240 | 6267 | 1778 | 3754 |
| C7 | 675 | −699 | 3364 | 6402 | 1817 | 3850 |
| C8 | 689 | −713 | 3498 | 6536 | 1855 | 3945 |
| C9 | 704 | −729 | 3642 | 6679 | 1897 | 4047 |
| C10 | 721 | −746 | 3797 | 6833 | 1942 | 4156 |
| D3 | 647 | −778 | 3001 | 5931 | 1680 | 3516 |
| D4 | 645 | −766 | 3041 | 5981 | 1695 | 3551 |
| D5 | 643 | −753 | 3086 | 6037 | 1711 | 3591 |
| D6 | 641 | −740 | 3143 | 6105 | 1731 | 3639 |
| D7 | 641 | −733 | 3203 | 6172 | 1750 | 3687 |
| D8 | 644 | −728 | 3263 | 6240 | 1770 | 3735 |
| D9 | 622 | −614 | 3309 | 6378 | 1810 | 3833 |
| D10 | 635 | −627 | 3457 | 6527 | 1853 | 3939 |

### Terminal and value schedules

The common discount rate is **9.34%**. Yum China reported adjusted ROIC of **16.9% in FY2024** and **17.3% in FY2025**, after capitalizing operating leases and adjusting for minorities under its own definition. Damodaran’s January 2026 U.S. restaurant/dining sample reports **18.36%** lease- and R&D-adjusted after-tax ROIC. Those are historical returns on the existing capital base. The model uses lower returns on incremental capital in every case. P10 net investment of **$330 million, $324 million, $154 million and $149 million** in A–D, respectively, approximates the P11 investment implied by `g / R`. [Yum China, FY2025 Results Presentation, p. 41, ROIC reconciliation](https://ir.yumchina.com/static-files/e2112f17-4f92-4871-88e5-2e124f794397#page=41), [Damodaran, Return on Capital by Sector, January 2026, Restaurant/Dining row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

| ID | `g` | `R` | NOPAT reinvested | P11 NOPAT | P11 common NI | P11 net investment | P11 net borrowing | P11 FCFE | Terminal value at P10 | PV of terminal | PV of P1–10 FCFE | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2.25% | 14.00% | 16.07% | 2074 | 1885 | 333 | 97 | 1648 | 23243 | 9517 | 8407 | 56.13 |
| B | 2.25% | 16.50% | 13.64% | 2425 | 2222 | 331 | 96 | 1987 | 28027 | 11476 | 9555 | 65.38 |
| C | 1.75% | 11.50% | 15.22% | 1031 | 902 | 157 | 45 | 791 | 10420 | 4267 | 4715 | 29.50 |
| D | 1.50% | 10.50% | 14.29% | 1000 | 890 | 143 | 41 | 788 | 10056 | 4117 | 6121 | 33.25 |

P11 grows P10 revenue, EBIT and minority earnings at `g`, applies the P10 tax and interest assumptions, and charges interest on P10 closing debt. P11 net investment is `g / R × NOPAT`. P11 owner cash flow is common NI less net investment plus `L × net investment`. Dividing by `r − g` gives terminal value. Both components of operating value are discounted by repeated decimal multiplication, then **$929.265 million** of opening excess assets is added in A–D.

## Material assumptions

**Seasonality and opening store counts, A–D.** For Q4, the judgmental growth rates on prior-year **KFC company sales, KFC other sales, Pizza Hut company sales, Pizza Hut other sales, All Other external revenue and corporate external revenue** are **7.5%, 30%, 5.5%, 45%, 20% and 32%**, respectively. Applying them to filed or derived Q4 bases of **2,087 / 38 / 529 / 11 / 53 / 105** produces **2,244 / 49 / 558 / 16 / 64 / 139**. September core stores were **11,749 owned and 2,558 franchised at KFC**, and **4,136 owned and 604 franchised at Pizza Hut**. The model adds **393 KFC and 180 Pizza Hut sites** in Q4 at **45% franchise mix**, using **30%** of those additions by November 30. **930** other stores put estimated year-end total stores at **20,550**. This uses the November milestone and the year-end objective as anchors. Exact November and December ownership splits are unverified. [Yum China, Q4 2025 Results, segment schedules](https://ir.yumchina.com/news-releases/news-release-details/yum-china-reports-fourth-quarter-2025-results), [Yum China, Q3 2026 Form 10-Q, segment results and unit counts](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, Q3 2026 Results, outlook](https://ir.yumchina.com/news-releases/news-release-details/yum-china-reports-third-quarter-2026-results), [Yum China, November 12 Store Milestone Release](https://ir.yumchina.com/news-releases/news-release-details/yum-china-surpasses-20000-stores-and-targets-30000-within-four/)

**Sales from stores, A–D.** Owned sales are average company stores times sales per store. The latter changes with transactions, ticket and the sales mix of newer and smaller units. Segment franchise and other revenue scales with average franchised stores and their recognized yield. Corporate procurement scales with average KFC and Pizza Hut franchise counts and procurement yield. Franchisees’ retail receipts enter the company forecast only through those recognized revenues. For D’s separate license test, franchise retail sales per store are **50%** of owned sales per store, the midpoint of the company’s disclosed one-third to two-thirds range. Exchange translation after the opening base is held constant. All source amounts used in the schedules are filed in USD or already translated in Research. [Yum China, FY2025 Form 10-K, revenue recognition and Note 15](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm), [Yum China, FY2025 Results Presentation, pp. 29–31, franchise economics](https://ir.yumchina.com/static-files/e2112f17-4f92-4871-88e5-2e124f794397#page=30)

These are the sales-driver anchors, in percent. Each brand cell gives **net unit growth / franchise share of net additions / comparable transactions / ticket / owned-store mix effect / recognized franchise yield change**. Intermediate years use linear interpolation. D uses A in P1–P2. Its P3–P8 assumptions represent the deterioration needed to reach the contractual trigger.

| Case/P | KFC drivers | Pizza Hut drivers | Procurement yield change / Other revenue growth |
|---|---|---|---|
| A1 | 10 / 47 / 3 / −1.5 / −1.4 / −2 | 12.5 / 48 / 4.4 / −2.8 / −1.6 / −3 | −1.8 / 7 |
| A4 | 8.4 / 47 / 2.6 / −0.7 / −1.2 / −1.5 | 10 / 49 / 3.2 / −0.9 / −1.3 / −2 | −1.2 / 5.5 |
| A7 | 3.9 / 46 / 1.9 / 0.1 / −0.8 / −0.5 | 5 / 48 / 2.2 / 0.3 / −0.8 / −0.6 | −0.6 / 3.5 |
| A10 | 1.8 / 45 / 1.5 / 0.9 / −0.7 / 0.3 | 2.2 / 46 / 1.6 / 0.7 / −0.6 / 0.2 | 0.5 / 2.3 |
| B1 | 11.7 / 63 / 3.1 / −1.4 / −1 / −3.5 | 14.5 / 65 / 4.4 / −2.6 / −1.2 / −4.5 | −3 / 7.5 |
| B4 | 10.3 / 68 / 2.9 / −0.6 / −0.8 / −2.5 | 13 / 70 / 3.6 / −0.9 / −1 / −3 | −2.1 / 6.5 |
| B7 | 5.5 / 68 / 2 / 0.4 / −0.5 / −1 | 6.5 / 70 / 2.5 / 0.4 / −0.6 / −1.4 | −0.9 / 3.9 |
| B10 | 2 / 65 / 1.6 / 1 / −0.5 / 0.4 | 2.6 / 67 / 1.8 / 0.9 / −0.5 / 0.4 | 0.6 / 2.6 |
| C1 | 8.6 / 45 / 2.2 / −2.5 / −1.6 / −3.8 | 10 / 46 / 3.2 / −4.4 / −2 / −4.1 | −2.6 / 5 |
| C4 | 4.2 / 46 / 1.6 / −1.9 / −0.9 / −3.2 | 5 / 48 / 1.9 / −2.3 / −1.2 / −3.6 | −2 / 3.4 |
| C7 | 2 / 48 / 1 / −0.4 / −0.6 / −1.2 | 2.6 / 49 / 1.3 / −0.6 / −0.6 / −1.5 | −0.9 / 2.3 |
| C10 | 1 / 46 / 1.2 / 0.6 / −0.3 / 0.4 | 1.4 / 47 / 1.4 / 0.4 / −0.4 / 0.2 | 0.2 / 1.7 |
| D3 | 1.2 / 47 / 0.2 / −3 / −1 / −4 | 8.6 / 49 / 3 / −0.5 / −1.2 / −2 | −2 / 4.5 |
| D6 | −0.3 / 50 / 0 / −2.3 / −0.8 / −3 | 6.4 / 50 / 2.5 / 0.1 / −0.9 / −1 | −1.6 / 3.2 |
| D8 | 0 / 48 / 0.6 / −1.8 / −0.7 / −1.8 | 4.4 / 49 / 2.2 / 0.4 / −0.8 / −0.6 | −0.9 / 2.6 |
| D9 | −0.8 / 55 / −2.5 / −3.5 / −1.1 / −5 | 3.5 / 49 / 2 / 0.4 / −0.8 / −0.6 | −4.5 / 2.2 |
| D10 | 1 / 43 / 1.2 / 0.4 / −0.5 / 0.2 | 2.4 / 48 / 1.7 / 0.7 / −0.6 / 0.4 | 0.1 / 2 |

A’s fade reflects fewer unserved trade areas and sales transfer as coverage thickens. B retains more openings until franchise catchments mature, with lower initial recognized revenue per franchise due to smaller locations. C’s spend and unit growth fall as aggregator ordering becomes more important, then stabilize as stores with poor returns receive less investment. D loses KFC traffic and ticket before the contractual remedy, followed by another drop when the competing network enters. The common terminal growth range of **1.50–2.25% nominal USD** reflects mature footprint growth, modest ticket improvement and substantial competition. China catering growth slowed to **2.2%** in January–October 2026 and **0.7%** in October. The model uses that observation as a check on sustainable sales growth. [Yum China, Q3 2026 call, pp. 5–6 and 9–11](https://ir.yumchina.com/static-files/6622567f-cc68-4399-8f31-f4e88459b2e8#page=6), [DPC Dash, H1 2026 Interim Results, pp. 5–7, price and cohort evidence](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0826/2026082600598.pdf#page=5), [Meituan, Q3 2026 Results, p. 4, Core Local Commerce](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1127/2026112700341.pdf#page=4), [China National Bureau of Statistics, October 2026 Retail Sales release, catering rows](https://www.stats.gov.cn/english/PressRelease/202611/t20261117_1965878.html)

**Operating margins, A–D.** FY2025 company-store food, labor and occupancy/other, divided by owned sales, were **30.86%, 26.82%, 24.95% for KFC** and **32.95%, 28.05%, 26.21% for Pizza Hut**. The modeled food line reflects purchasing efficiency and value pricing. Labor includes store productivity and rider costs. Occupancy and other include rent, promotion, depreciation, platform-related costs and the change in Pizza Hut royalty expense. Brand support includes G&A and closures. Separate R&D spending is unquantified in the filings. The model carries ongoing menu and technology work in store or corporate expenses, with qualifying internal-use software in capex. SBC is embedded in those expenses at an indicative **0.34% of sales**, consistent with **$43 million on $12,709 million** of trailing revenue. It remains an expense in FCFE. [Yum China, FY2025 Form 10-K, Item 7 restaurant-profit bridges and Note 2, PP&E and internal-use software](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm), [Yum China, Q3 2026 Form 10-Q, cash-flow statement and segment MD&A](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, Q3 2026 call, pp. 5 and 11, occupancy, labor and input costs](https://ir.yumchina.com/static-files/6622567f-cc68-4399-8f31-f4e88459b2e8#page=11)

Each brand cell gives **food / labor / occupancy and other / brand support / contribution on segment non-company revenue**, in percent. The first three apply to owned sales, the fourth to total brand revenue, and the fifth to segment non-company sales. The last column gives **corporate procurement contribution / group G&A burden / Other margin**. These judgments are interpolated at the same anchors as sales.

| Case/P | KFC cost and contribution | Pizza Hut cost and contribution | Corporate and Other |
|---|---|---|---|
| A1 | 30.7 / 26.8 / 24.8 / 3.2 / 36 | 33.5 / 27.5 / 23.8 / 5 / 30 | 6 / 1.67 / 0 |
| A4 | 31 / 26.7 / 24.3 / 3.1 / 38 | 33.2 / 27.3 / 23.5 / 4.7 / 32 | 6 / 1.57 / 3 |
| A7 | 31.3 / 26.8 / 24.3 / 3.1 / 38 | 33.2 / 27.4 / 23.5 / 4.6 / 33 | 6 / 1.54 / 4 |
| A10 | 31.4 / 26.9 / 24.4 / 3.2 / 37 | 33.4 / 27.6 / 23.6 / 4.7 / 33 | 6 / 1.56 / 4 |
| B1 | 30.65 / 26.7 / 24.8 / 3.2 / 36 | 33.4 / 27.5 / 23.7 / 5 / 30 | 6 / 1.68 / 0 |
| B4 | 30.8 / 26.4 / 24.1 / 3.1 / 40 | 33 / 27.1 / 23.2 / 4.7 / 35 | 7 / 1.56 / 3 |
| B7 | 30.9 / 26.4 / 24 / 3.1 / 42 | 32.9 / 27 / 23.2 / 4.6 / 38 | 7.5 / 1.50 / 4 |
| B10 | 31.2 / 26.5 / 24.1 / 3.2 / 41 | 33.2 / 27.2 / 23.4 / 4.7 / 37 | 7.5 / 1.50 / 4 |
| C1 | 31.3 / 27.1 / 25.2 / 3.3 / 35 | 34.2 / 28.5 / 24.5 / 5.1 / 29 | 6 / 1.70 / 0 |
| C4 | 32 / 27.9 / 26.4 / 3.4 / 34 | 35 / 29 / 25.6 / 5.2 / 27 | 5.5 / 1.70 / 0 |
| C7 | 31.9 / 27.7 / 26.3 / 3.4 / 34 | 34.8 / 28.9 / 25.6 / 5.1 / 28 | 5.5 / 1.67 / 1 |
| C10 | 31.9 / 27.8 / 26.3 / 3.4 / 34 | 34.7 / 28.8 / 25.7 / 5.1 / 28 | 5.5 / 1.65 / 2 |
| D3 | 31.5 / 27.1 / 25.1 / 3.3 / 36 | 33.3 / 27.4 / 23.6 / 4.8 / 31 | 6 / 1.65 / 2 |
| D6 | 31.7 / 27.5 / 25.4 / 3.4 / 35 | 33.2 / 27.4 / 23.5 / 4.7 / 33 | 5.8 / 1.67 / 3 |
| D8 | 31.7 / 27.5 / 25.4 / 3.5 / 34 | 33.3 / 27.5 / 23.5 / 4.6 / 33 | 5.7 / 1.72 / 4 |
| D9 | 32.3 / 28.2 / 26.7 / 3.8 / 30 | 33.4 / 27.5 / 23.6 / 4.7 / 33 | 5.5 / 1.80 / 4 |
| D10 | 32.1 / 27.8 / 26.2 / 3.5 / 33 | 33.4 / 27.5 / 23.6 / 4.7 / 33 | 5.5 / 1.70 / 4 |

**Reinvestment and liability treatment, A–D.** Q4 2026 D&A of **$122 million** compares with prior-year Q4 of **$115 million**. Q4 noncash working-capital investment of **$90 million** compares with **$101 million** in the prior-year quarter. Capex uses the **$650 million** FY2026 guidance midpoint. From FY2027, capex equals maintenance and refresh on owned sales, shared-network capex on group sales and positive net owned builds at **$194,000 per KFC** and **$149,000 per Pizza Hut** initially, inflated **2%** per year. These starting costs translate filed **RMB 1.3 million** and **RMB 1.0 million** at Research’s **RMB 6.7080 per USD**. The replacements and remodel percentages are judgments. They rise as opening cohorts age, while slower builds keep P10 group capex at **4.86%, 4.57%, 4.39% and 4.47%** of revenue in A–D, below **5.31%** in FY2025. B retains more shared capex to serve the larger franchise system. Routine software is within capex. Other reinvestment is **zero** across the operating paths. The disclosed history supports recurring capex, while major acquired IP and strategic investments are episodic. [Yum China, FY2025 Form 10-K, Item 1, new store capex, and Item 8, cash flows and useful lives](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm), [Yum China, Q3 2026 Form 10-Q, cash flows and capex outlook](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [SAFE, RMB Central Parity Rate, November 30 USD column](https://www.safe.gov.cn/AppStructured/hlw/RMBQuery.do?COLLCC=546877760)

| Case | Anchors | Maintenance % of owned sales | Shared capex % of group sales | D&A % of sales | Noncash WC balance % of sales | Gross interest rate |
|---|---|---|---|---|---|---|
| A | P1/4/7/10 | 2.60 / 2.85 / 3.90 / 4.70 | 0.45 / 0.45 / 0.45 / 0.45 | 3.55 / 3.40 / 3.40 / 3.45 | −5.10 / −5.10 / −5.00 / −5.00 | 2.75 / 3.00 / 3.00 / 3.00 |
| B | P1/4/7/10 | 2.60 / 2.80 / 3.70 / 4.30 | 0.50 / 0.55 / 0.65 / 0.80 | 3.50 / 3.30 / 3.20 / 3.25 | −5.10 / −5.20 / −5.30 / −5.30 | 2.75 / 2.90 / 2.90 / 2.90 |
| C | P1/4/7/10 | 2.60 / 3.00 / 3.80 / 4.25 | 0.50 / 0.65 / 0.55 / 0.45 | 3.60 / 3.60 / 3.50 / 3.50 | −5.10 / −4.50 / −4.30 / −4.30 | 3.00 / 3.40 / 3.50 / 3.50 |
| D | P3/6/8/9/10 | 3.20 / 3.60 / 3.70 / 3.70 / 4.35 | 0.45 / 0.45 / 0.45 / 0.40 / 0.40 | 3.50 / 3.50 / 3.50 / 3.50 / 3.50 | −5.00 / −4.80 / −4.70 / −4.10 / −4.10 | 3.10 / 3.30 / 3.40 / 4.00 / 4.00 |

**Capital and working-capital definitions, A–D.** September noncash operating working capital is **117 receivables + 434 inventory + 390 prepaids − 1,670 adjusted payables = −729**. Adjusted payables remove **425 current operating leases, 6 current finance leases and 133 capex payables** from **2,234**. Other net operating liabilities comprise **2,072 operating ROU assets − 2,134 operating lease liabilities + 379 other assets − 169 other liabilities + 166 deferred tax assets − 468 deferred tax liabilities − 133 capex payables − 135 tax payable + 21 restricted card deposits = −401**. Stored-value customer liabilities are operating and their required deposit is recognized as an operating asset. Operating rent remains in EBIT. Finance lease principal and bank borrowings are financing. The filings identify employee benefit contributions within operating costs and disclose no material separate funded-status pension balance. The operating book groups total modeled D&A in the net fixed-asset roll, including small finite-lived amortization. The capex accrual and other long-lived balances are held fixed. [Yum China, Q3 2026 Form 10-Q, balance sheet and Notes 4, 7, 9–11](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, FY2025 Form 10-K, Items 1 and 8, employee benefits and accounting policies](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm)

**Financing, cash tax and common income, A–D.** September invested capital is **5,506 + 21 = 5,527**, where **5,506** is **6,096 total equity + 1,602 financing debt − 2,337 liquid assets − 390 equity investments + 535 operating cash**. November operating capital rises to **5,661** after **$74 million** of net fixed investment and **$60 million** of operating working-capital use. The operating cash reserve then scales at **4.156%** of revenue. Annual net borrowing is `L × (capex − D&A + ΔWC + other reinvestment)`. Existing debt is assumed refinanced and gross interest is charged on opening balances. Peak modeled debt is about **$2,181 million**, compared with reported aggregate facilities of **$2,846 million** across currencies and purposes. Facility disclosure does not establish unused offshore borrowing capacity. The refinancing rates are judgments informed by Yum China’s approximately **1.9%** floating bridge and Meituan’s recent **2.50% and 3.10%** renminbi note coupons. C and D assume wider spreads under weaker operating economics. No additional shares are issued. Owners would fund any shortfall at the common discount rate. [Yum China, Q3 2026 Form 10-Q, balance sheet, Notes 9–11 and Borrowing Capacity](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Meituan, October 27, 2026 Offering Memorandum, The Offering](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1104/2026110400265.pdf#page=25)

Cash and normalized income tax use **27.5%** of EBIT less interest. China’s general statutory rate is **25%**. The trailing effective rate is **27.19%** and trailing cash taxes were **$415 million on $1,475 million** of pretax income, or **28.14%**. FY2023–25 cash tax rates were **26.43%, 29.53% and 27.25%**. The FY2025 filing reports **$157 million** of gross loss carryforwards, chiefly in underperforming entities, with most expiring by 2030. Incremental realizable use by entity is unverified and no separate incremental credit is modeled. The **5.6% of KFC EBIT** minority earnings proxy is anchored to trailing consolidated minority income of **$79 million** and trailing KFC EBIT of **$1,397 million**. It also approximates the smaller minority positions outside KFC. Minority distributions equal those earnings, leaving book minority capital constant. Common book capital rolls forward by normalized common income less FCFE. [Yum China, FY2025 Form 10-K, statements of income and cash flows and Note 14](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm), [Yum China, Q3 2026 Form 10-Q, pp. 3–5, Note 1 and segment MD&A](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 11.68% | Core restaurant contribution, full Pizza Hut royalty saving and overhead scale, with food and labor pressure limiting further gains. | KFC territorial rights, mainland Pizza Hut IP, pooled procurement and a limited delivery-density benefit. | 14.00% | Yum China FY2025 adjusted ROIC 17.3% and U.S. restaurant benchmark 18.36%. The mature company-operated footprint supports a lower incremental return. |
| B | 12.84% | More franchise royalties and procurement contribution per dollar of owned-store capital, with continued shared infrastructure and support costs. | The same core rights and pooled procurement, with broader coverage supporting delivery density in viable markets. | 16.50% | Same benchmarks. Franchisees fund more incremental sites, supporting a return closer to the company’s historical ROIC. |
| C | 8.06% | Structurally higher distribution, rider and promotion costs. Selective openings and the Pizza Hut royalty saving support a viable margin. | Both core IP positions and procurement scale. Delivery density loses its economic benefit. | 11.50% | Same benchmarks, with a substantial haircut for platform capture and persistent margin compression. |
| D | 8.89% | Existing KFC stores retain licensed sales at a lower margin. Pizza Hut reaches about 31% of P10 revenue and contributes a material share of profit. | Pizza Hut mainland IP and residual pooled sourcing. KFC territorial exclusivity fails. | 10.50% | Same benchmarks. Pizza Hut and remaining scale support a modest premium over 9.34% for the combined business. |

## Sensitivities

Each column changes one assumption. The no-new-borrowing case keeps opening debt refinanced and sets net new borrowing to zero, including in P11. The last column holds EBIT margin, capex/sales, D&A/sales and noncash working capital/sales from **A P4, B P7, C P4 and D P9** through P10. D retains its exclusivity-loss event. The terminal reinvestment formula applies in every run. Values are USD per share after the equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 65.19 | 49.31 | 53.76 | 58.93 |
| B | 76.26 | 57.20 | 63.12 | 67.45 |
| C | 33.47 | 26.46 | 28.35 | 28.85 |
| D | 37.17 | 30.18 | 32.30 | 31.68 |
| E | 0.00 | 0.00 | 0.00 | 0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Hybrid Expansion | 0.60 | $56.13 |
| B | Franchise Acceleration | 0.20 | $65.38 |
| C | Platform Dependence | 0.15 | $29.50 |
| D | KFC Exclusivity Loss | 0.03 | $33.25 |
| E | Financial Restructuring | 0.02 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$52.17** |