**Constants.** `r = 0.0493 + 0.0441 = 0.0934` (9.34%), using the November 30, 2026 nominal 10-year Treasury par yield and Damodaran’s November 1, 2026 implied U.S. equity risk premium, trailing 12 months with adjusted payout. Valuation date **November 30, 2026**. Diluted shares **264.469358 million**. Estimated excess assets at valuation **$4,664.39 million**, before the pending Mailchimp proceeds. `L = 6,000 / 19,412 = 30.908716%` of invested capital. Amounts are USD millions except per-share values, rates and share counts. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column][treasury], [Aswath Damodaran, Equity Risk Premiums, November 1 update][erp], [Intuit, October 2026 Form 10-Q, balance sheet and Notes 6–7][q], [Intuit, 2027 Proxy Statement, November 23 record-date count][proxy]

[treasury]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611
[erp]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[q]: https://www.sec.gov/Archives/edgar/data/896878/000089687826000045/intu-20261031.htm
[k]: https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm
[proxy]: https://www.sec.gov/Archives/edgar/data/896878/000089687826000053/intu-20261125.htm
[guide]: https://investors.intuit.com/news-events/press-releases/detail/1331/intuit-reports-first-quarter-results-and-enters-agreement-to-sell-mailchimp-to-bending-spoons
[fact]: https://investors.intuit.com/_assets/_945d8c0e660907b8173cd2f2ddae7eff/intuit/db/946/10425/fact_sheet/Q1_FY27_Fact_Sheet_External_vShared.pdf
[remarks]: https://investors.intuit.com/_assets/_7a9f62942b3b9f5151594b96c12aa9df/intuit/db/946/10425/webcast_transcript/Q1_FY27_Earnings_Script.pdf
[deal]: https://www.sec.gov/Archives/edgar/data/896878/000119312526468834/d182669d8k.htm
[old]: https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-22-000028/intu-20220731.htm
[xero]: https://announcements.asx.com.au/asxpdf/20261112/pdf/076hqdzy5xhp2z.pdf
[hrb]: https://www.sec.gov/Archives/edgar/data/12659/000001265926000026/hrb-20260630.htm
[roc]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html
[fed]: https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm

## 2. Outcome schedules

The forecasts retain all five weigh-stage outcomes and probabilities. Period 1 runs from December 1, 2026 to November 30, 2027. Period 10 ends November 30, 2036. All forecast amounts are derived from the assumptions below and rounded independently in the schedules. The [reproducible PowerShell model](C:/Users/Dylan/projects/company-reports/INTU/INTU-20261130T211026Z-aec5/workings/03-model-dcf.ps1) checks the operating balance sheet, debt roll and invested-capital roll in every period and sensitivity. The decimal discount check confirmed that $121 discounted for two periods at 10% equals $100. All linked sources were retrieved November 30, 2026.

### Period 1 fiscal bridge

The first eight months start from the November FY2027 guidance midpoints and strip out actual August–October, estimated November, and post-close Mailchimp. The last four months apply scenario-specific drivers to comparable August–November FY2027 activity. The estimated November revenue is $1,472.26 million. The $22.4–$22.8 billion period-1 revenue range also reflects the different fiscal window and Mailchimp’s removal after the assumed January 31 close. The tax businesses’ filing season falls inside the first eight months, so annualizing October-quarter results would miss the largest source of operating profit. [Intuit, FY2027 Q1 results, Full Year and Second Quarter Guidance][guide], [Intuit, November Fact Sheet, pp. 2–3, quarterly product revenue][fact], [Intuit, October 10-Q, pp. 30–31 and 39][q]

| Period 1 component | A | B | C | D |
|---|---:|---:|---:|---:|
| December–July FY2027 revenue, including pre-close Mailchimp | 16,764.25 | 16,764.25 | 16,764.25 | 16,764.25 |
| August–November FY2028 revenue | 5,953.46 | 6,015.39 | 5,795.74 | 5,669.02 |
| December–July normalized EBIT | 6,206.76 | 6,206.76 | 6,206.76 | 6,206.76 |
| August–November EBIT | 1,369.29 | 1,353.46 | 1,246.08 | 1,162.15 |
| Period 1 fixed capex including internal-use software | 253.75 | 268.75 | 248.75 | 258.75 |

**Operating schedule key.** Business revenue lists QuickBooks Online Accounting / Online Services / Desktop. Consumer revenue lists TurboTax / Credit Karma / ProTax. `Cost lines` lists cost of revenue / sales and marketing / R&D / G&A. Cost of revenue includes acquired-technology amortization. Other acquired amortization, included in EBIT, is the balance of the separate amortization schedule in Section 3. `Income` lists EBIT / corporate interest / normalized income tax / net income to common. `Investment` lists D&A / capex / working-capital investment / other reinvestment. Negative investment releases cash. Borrowing is net of repayments, and owner cash flow excludes the separate sale consideration.

**Operating balance-sheet key.** `Current` lists minimum operating cash / other operating current assets / operating current liabilities. `Long assets` lists net PP&E / goodwill / acquired intangibles / loans net of warehouse funding. Total operating assets and liabilities also include constant lease assets of $652 million, other long operating assets of $940 million, lease liabilities of $789 million and other long operating liabilities of $362.57 million after the period-1 tax timing adjustment. Financing and adjusted book common equity equal invested capital before display rounding.

### A. Embedded Workflows

Ordinary online growth and service adoption raise earnings through period 8. Pricing and sales efficiency fade as the platform matures. Period-10 revenue growth is **3.35%**, approaching **2.50%** terminal growth. Equity value is **$409.84 per share**, both before and after the floor.

| P | Business revenue | Consumer revenue | Mailchimp | Revenue | EBIT margin | Cost lines | Income | Investment | Borrowing | Owner cash flow |
|---|---|---|---:|---:|---:|---|---|---|---:|---:|
| 1 | 6109 / 4449 / 3035 | 5421 / 2829 / 664 | 211 | 22718 | 33.35% | 4829 / 5271 / 3340 / 1383 | 7576 / 279 / 1785 / 5512 | 630 / 254 / 201 / 98 | −24 | 5566 |
| 2 | 6895 / 5111 / 3081 | 5695 / 3032 / 687 | 0 | 24500 | 32.10% | 5138 / 5660 / 3626 / 1960 | 7865 / 299 / 1854 / 5712 | 556 / 282 / −91 / 161 | −63 | 5854 |
| 3 | 7716 / 5808 / 3111 | 5982 / 3260 / 711 | 0 | 26588 | 32.59% | 5589 / 6089 / 3908 / 2100 | 8665 / 298 / 2050 / 6317 | 556 / 314 / −80 / 169 | −48 | 6423 |
| 4 | 8554 / 6520 / 3127 | 6266 / 3497 / 736 | 0 | 28701 | 33.25% | 6049 / 6458 / 4190 / 2239 | 9542 / 295 / 2265 / 6981 | 557 / 350 / −77 / 175 | −34 | 7057 |
| 5 | 9376 / 7232 / 3127 | 6550 / 3738 / 761 | 0 | 30785 | 34.02% | 6475 / 6803 / 4464 / 2370 | 10472 / 313 / 2489 / 7670 | 549 / 388 / −72 / 179 | −17 | 7708 |
| 6 | 10151 / 7909 / 3111 | 6821 / 3972 / 785 | 0 | 32750 | 34.52% | 6903 / 7139 / 4749 / 2489 | 11306 / 316 / 2693 / 8297 | 517 / 422 / −62 / 179 | 7 | 8282 |
| 7 | 10852 / 8527 / 3080 | 7076 / 4189 / 810 | 0 | 34534 | 34.82% | 7296 / 7459 / 5007 / 2625 | 12023 / 316 / 2868 / 8839 | 481 / 456 / −50 / 176 | 31 | 8769 |
| 8 | 11479 / 9080 / 3049 | 7311 / 4383 / 834 | 0 | 36137 | 34.83% | 7660 / 7769 / 5276 / 2746 | 12588 / 322 / 3005 / 9261 | 464 / 488 / −38 / 517 | 155 | 8914 |
| 9 | 12036 / 9567 / 3019 | 7532 / 4555 / 857 | 0 | 37566 | 34.53% | 7990 / 8114 / 5522 / 2893 | 12973 / 330 / 3097 / 9545 | 449 / 515 / −27 / 848 | 274 | 8933 |
| 10 | 12522 / 9991 / 2989 | 7736 / 4706 / 880 | 0 | 38824 | 34.18% | 8292 / 8425 / 5746 / 3028 | 13271 / 345 / 3167 / 9758 | 450 / 544 / −17 / 1176 | 387 | 8893 |

| P | Current | Long assets | Operating assets / liabilities | Invested capital / debt / book common equity |
|---|---|---|---|---|
| 1 | 881 / 1409 / 3453 | 1118 / 13472 / 1673 / 707 | 20851 / 4605 | 16246 / 5976 / 10270 |
| 2 | 950 / 1519 / 3724 | 1186 / 13516 / 1384 / 769 | 20917 / 4876 | 16041 / 5913 / 10128 |
| 3 | 1031 / 1649 / 4015 | 1266 / 13564 / 1120 / 832 | 21053 / 5167 | 15887 / 5865 / 10022 |
| 4 | 1113 / 1780 / 4305 | 1361 / 13615 / 881 / 892 | 21234 / 5457 | 15777 / 5831 / 9946 |
| 5 | 1194 / 1909 / 4587 | 1472 / 13671 / 677 / 947 | 21461 / 5739 | 15723 / 5814 / 9908 |
| 6 | 1270 / 2031 / 4847 | 1599 / 13730 / 527 / 995 | 21744 / 5999 | 15745 / 5821 / 9924 |
| 7 | 1339 / 2141 / 5077 | 1741 / 13792 / 436 / 1033 | 22075 / 6228 | 15846 / 5853 / 9994 |
| 8 | 1401 / 2241 / 5276 | 1896 / 14114 / 469 / 1062 | 22776 / 6428 | 16348 / 6008 / 10341 |
| 9 | 1457 / 2329 / 5447 | 2062 / 14689 / 621 / 1083 | 23833 / 6599 | 17234 / 6282 / 10953 |
| 10 | 1506 / 2407 / 5591 | 2240 / 15514 / 873 / 1097 | 25229 / 6743 | 18487 / 6669 / 11818 |

### B. Expert Conversion

Training, acquisition and delivery costs weigh on periods 2–3. Returns accepted per expert and repeat filing improve through period 8. Competitor response and continued quality spending narrow the advantage thereafter. Period-10 revenue growth is **3.97%**, approaching **2.75%** terminal growth. Equity value is **$482.45 per share**, both before and after the floor.

| P | Business revenue | Consumer revenue | Mailchimp | Revenue | EBIT margin | Cost lines | Income | Investment | Borrowing | Owner cash flow |
|---|---|---|---:|---:|---:|---|---|---|---:|---:|
| 1 | 6128 / 4462 / 3036 | 5436 / 2842 / 664 | 211 | 22780 | 33.19% | 4842 / 5285 / 3349 / 1424 | 7560 / 279 / 1781 / 5500 | 631 / 269 / 198 / 114 | −16 | 5535 |
| 2 | 6943 / 5169 / 3084 | 5896 / 3088 / 690 | 0 | 24870 | 30.22% | 5462 / 5894 / 3755 / 1990 | 7516 / 299 / 1768 / 5449 | 559 / 336 / −82 / 183 | −38 | 5534 |
| 3 | 7843 / 5956 / 3125 | 6637 / 3373 / 717 | 0 | 27651 | 30.04% | 6168 / 6553 / 4203 / 2184 | 8305 / 300 / 1961 / 6044 | 565 / 401 / −112 / 185 | −28 | 6107 |
| 4 | 8811 / 6818 / 3150 | 7667 / 3692 / 746 | 0 | 30883 | 30.82% | 6843 / 7227 / 4694 / 2378 | 9519 / 298 / 2259 / 6962 | 577 / 479 / −128 / 201 | −8 | 6979 |
| 5 | 9796 / 7712 / 3162 | 8822 / 4014 / 775 | 0 | 34281 | 32.31% | 7442 / 7850 / 5142 / 2571 | 11075 / 317 / 2636 / 8122 | 581 / 531 / −130 / 213 | 11 | 8098 |
| 6 | 10747 / 8579 / 3162 | 9916 / 4323 / 804 | 0 | 37531 | 34.11% | 7903 / 8369 / 5555 / 2740 | 12801 / 322 / 3057 / 9422 | 560 / 563 / −153 / 219 | 21 | 9375 |
| 7 | 11623 / 9383 / 3146 | 10867 / 4607 / 832 | 0 | 40457 | 35.49% | 8338 / 8820 / 5907 / 2913 | 14357 / 323 / 3438 / 10596 | 535 / 591 / −98 / 219 | 55 | 10473 |
| 8 | 12414 / 10107 / 3121 | 11639 / 4863 / 859 | 0 | 43002 | 35.79% | 8850 / 9289 / 6278 / 3096 | 15392 / 330 / 3690 / 11372 | 528 / 619 / −118 / 669 | 199 | 10927 |
| 9 | 13118 / 10751 / 3090 | 12251 / 5083 / 885 | 0 | 45179 | 35.68% | 9333 / 9713 / 6641 / 3298 | 16119 / 341 / 3866 / 11913 | 520 / 651 / −55 / 1128 | 372 | 11082 |
| 10 | 13715 / 11294 / 3059 | 12734 / 5262 / 910 | 0 | 46973 | 34.92% | 9793 / 10193 / 6999 / 3523 | 16403 / 361 / 3930 / 12111 | 527 / 681 / −34 / 1582 | 526 | 10935 |

| P | Current | Long assets | Operating assets / liabilities | Invested capital / debt / book common equity |
|---|---|---|---|---|
| 1 | 883 / 1412 / 3463 | 1132 / 13472 / 1673 / 722 | 20887 / 4614 | 16273 / 5984 / 10288 |
| 2 | 965 / 1542 / 3755 | 1251 / 13517 / 1385 / 805 | 21057 / 4907 | 16150 / 5946 / 10203 |
| 3 | 1072 / 1715 / 4148 | 1409 / 13566 / 1123 / 880 | 21358 / 5299 | 16058 / 5918 / 10140 |
| 4 | 1198 / 1915 / 4602 | 1613 / 13622 / 889 / 958 | 21787 / 5753 | 16033 / 5910 / 10123 |
| 5 | 1330 / 2126 / 5074 | 1836 / 13684 / 693 / 1034 | 22293 / 6225 | 16067 / 5921 / 10147 |
| 6 | 1456 / 2327 / 5555 | 2061 / 13751 / 553 / 1102 | 22842 / 6706 | 16136 / 5942 / 10194 |
| 7 | 1569 / 2509 / 5948 | 2283 / 13824 / 475 / 1159 | 23412 / 7099 | 16313 / 5997 / 10316 |
| 8 | 1668 / 2666 / 6322 | 2507 / 14259 / 557 / 1180 | 24429 / 7473 | 16956 / 6196 / 10761 |
| 9 | 1752 / 2801 / 6596 | 2737 / 15046 / 792 / 1186 | 25907 / 7748 | 18159 / 6567 / 11592 |
| 10 | 1822 / 2913 / 6811 | 2977 / 16161 / 1154 / 1207 | 27825 / 7963 | 19862 / 7094 / 12768 |

### C. Consumer Bypass

Direct consumer acquisition and yield deteriorate through the middle periods. QuickBooks keeps growing and becomes a larger share of consolidated revenue. Cost adjustment and lower acquired amortization support a recovery in margin even though consumer economics remain impaired. Period-10 revenue growth is **2.91%**, approaching **2.25%** terminal growth. Equity value is **$297.27 per share**, both before and after the floor.

| P | Business revenue | Consumer revenue | Mailchimp | Revenue | EBIT margin | Cost lines | Income | Investment | Borrowing | Owner cash flow |
|---|---|---|---:|---:|---:|---|---|---|---:|---:|
| 1 | 6090 / 4422 / 3029 | 5403 / 2742 / 663 | 211 | 22560 | 33.04% | 4796 / 5234 / 3316 / 1441 | 7453 / 279 / 1755 / 5419 | 629 / 249 / 232 / 68 | −25 | 5475 |
| 2 | 6822 / 5038 / 3059 | 5031 / 2567 / 683 | 0 | 23200 | 29.72% | 5102 / 5591 / 3480 / 1879 | 6895 / 301 / 1616 / 4979 | 545 / 274 / 37 / 117 | −36 | 5059 |
| 3 | 7592 / 5693 / 3074 | 4563 / 2338 / 702 | 0 | 23963 | 28.16% | 5477 / 5895 / 3642 / 1965 | 6747 / 305 / 1578 / 4863 | 533 / 288 / 36 / 114 | −29 | 4929 |
| 4 | 8377 / 6362 / 3074 | 4165 / 2173 / 721 | 0 | 24871 | 27.19% | 5825 / 6193 / 3805 / 2064 | 6761 / 304 / 1582 / 4876 | 523 / 301 / 34 / 128 | −19 | 4917 |
| 5 | 9147 / 7023 / 3059 | 3877 / 2072 / 740 | 0 | 25918 | 27.15% | 6137 / 6428 / 3965 / 2151 | 7037 / 324 / 1645 / 5068 | 505 / 314 / 9 / 125 | −18 | 5108 |
| 6 | 9864 / 7651 / 3035 | 3708 / 2027 / 759 | 0 | 27044 | 27.78% | 6441 / 6599 / 4111 / 2218 | 7513 / 331 / 1759 / 5422 | 465 / 327 / −17 / 120 | −11 | 5446 |
| 7 | 10525 / 8225 / 3004 | 3623 / 2021 / 778 | 0 | 28177 | 28.51% | 6722 / 6762 / 4255 / 2282 | 8032 / 330 / 1887 / 5815 | 423 / 344 / −15 / 137 | 13 | 5786 |
| 8 | 11122 / 8733 / 2974 | 3612 / 2041 / 797 | 0 | 29280 | 29.05% | 6974 / 6939 / 4421 / 2342 | 8506 / 341 / 2000 / 6164 | 401 / 366 / −12 / 346 | 92 | 5958 |
| 9 | 11628 / 9165 / 2944 | 3652 / 2076 / 815 | 0 | 30281 | 29.67% | 7173 / 7086 / 4572 / 2392 | 8984 / 347 / 2116 / 6521 | 382 / 385 / −6 / 562 | 173 | 6135 |
| 10 | 12062 / 9525 / 2915 | 3707 / 2117 / 834 | 0 | 31161 | 30.03% | 7345 / 7229 / 4705 / 2462 | 9357 / 357 / 2205 / 6795 | 378 / 405 / 0 / 767 | 246 | 6246 |

| P | Current | Long assets | Operating assets / liabilities | Invested capital / debt / book common equity |
|---|---|---|---|---|
| 1 | 875 / 1399 / 3407 | 1114 / 13472 / 1672 / 677 | 20801 / 4558 | 16242 / 5975 / 10267 |
| 2 | 900 / 1439 / 3434 | 1186 / 13513 / 1380 / 701 | 20711 / 4585 | 16126 / 5939 / 10187 |
| 3 | 929 / 1486 / 3475 | 1263 / 13556 / 1111 / 720 | 20657 / 4626 | 16031 / 5910 / 10121 |
| 4 | 965 / 1542 / 3532 | 1342 / 13601 / 864 / 748 | 20654 / 4683 | 15971 / 5891 / 10080 |
| 5 | 1005 / 1607 / 3629 | 1423 / 13648 / 649 / 769 | 20693 / 4780 | 15912 / 5873 / 10039 |
| 6 | 1049 / 1677 / 3759 | 1506 / 13697 / 486 / 781 | 20788 / 4911 | 15877 / 5862 / 10015 |
| 7 | 1093 / 1747 / 3889 | 1594 / 13747 / 381 / 805 | 20959 / 5040 | 15919 / 5875 / 10044 |
| 8 | 1136 / 1816 / 4012 | 1690 / 13959 / 367 / 822 | 21381 / 5163 | 16218 / 5967 / 10250 |
| 9 | 1174 / 1878 / 4118 | 1793 / 14319 / 435 / 855 | 22047 / 5270 | 16777 / 6140 / 10637 |
| 10 | 1208 / 1932 / 4207 | 1905 / 14837 / 573 / 882 | 22930 / 5358 | 17572 / 6386 / 11186 |

### D. Ledger Displacement

Accounting and connected services contract from period 3 as retention discounts and competitive spending raise cost intensity. Consumer’s separate tax and credit businesses keep the company cash-generative. The cost base adjusts after the revenue trough, leaving period-10 revenue growth at **1.24%**, near **1.25%** terminal growth. Equity value is **$167.51 per share**, both before and after the floor.

| P | Business revenue | Consumer revenue | Mailchimp | Revenue | EBIT margin | Cost lines | Income | Investment | Borrowing | Owner cash flow |
|---|---|---|---:|---:|---:|---|---|---|---:|---:|
| 1 | 5994 / 4355 / 2989 | 5420 / 2801 / 663 | 211 | 22433 | 32.85% | 4770 / 5204 / 3298 / 1472 | 7369 / 279 / 1734 / 5356 | 628 / 259 / 283 / 17 | −21 | 5403 |
| 2 | 6217 / 4574 / 2840 | 5567 / 2914 / 681 | 0 | 22794 | 27.10% | 5219 / 5607 / 3601 / 1937 | 6176 / 308 / 1438 / 4430 | 541 / 296 / 142 / 50 | −16 | 4466 |
| 3 | 5867 / 4277 / 2613 | 5718 / 3020 / 699 | 0 | 22193 | 23.55% | 5434 / 5659 / 3662 / 1975 | 5226 / 325 / 1201 / 3700 | 517 / 300 / 202 / 0 | −5 | 3711 |
| 4 | 5181 / 3729 / 2351 | 5867 / 3117 / 715 | 0 | 20960 | 20.26% | 5446 / 5533 / 3584 / 1928 | 4246 / 325 / 961 / 2961 | 489 / 293 / 167 / −31 | −18 | 3002 |
| 5 | 4623 / 3246 / 2116 | 6014 / 3208 / 732 | 0 | 19940 | 18.84% | 5436 / 5324 / 3390 / 1834 | 3756 / 353 / 834 / 2569 | 451 / 279 / 147 / −4 | −9 | 2589 |
| 6 | 4259 / 2956 / 1947 | 6153 / 3292 / 748 | 0 | 19355 | 19.05% | 5401 / 5168 / 3194 / 1742 | 3688 / 371 / 813 / 2504 | 396 / 261 / 90 / 25 | −6 | 2518 |
| 7 | 4048 / 2801 / 1820 | 6289 / 3372 / 764 | 0 | 19093 | 20.03% | 5371 / 5041 / 3055 / 1680 | 3823 / 371 / 846 / 2607 | 341 / 248 / 62 / 37 | 2 | 2603 |
| 8 | 3959 / 2731 / 1729 | 6421 / 3446 / 779 | 0 | 19065 | 21.61% | 5297 / 4957 / 2955 / 1640 | 4120 / 399 / 911 / 2809 | 307 / 244 / 39 / 177 | 47 | 2704 |
| 9 | 3951 / 2739 / 1669 | 6550 / 3515 / 794 | 0 | 19218 | 22.98% | 5273 / 4939 / 2902 / 1614 | 4416 / 403 / 983 / 3030 | 279 / 244 / 17 / 331 | 97 | 2813 |
| 10 | 3986 / 2778 / 1627 | 6675 / 3582 / 808 | 0 | 19457 | 24.16% | 5276 / 4923 / 2880 / 1615 | 4701 / 410 / 1051 / 3240 | 268 / 243 / −3 / 502 | 147 | 2912 |

| P | Current | Long assets | Operating assets / liabilities | Invested capital / debt / book common equity |
|---|---|---|---|---|
| 1 | 870 / 1391 / 3343 | 1125 / 13471 / 1672 / 627 | 20748 / 4494 | 16254 / 5979 / 10276 |
| 2 | 884 / 1413 / 3237 | 1223 / 13512 / 1379 / 586 | 20590 / 4388 | 16202 / 5962 / 10239 |
| 3 | 861 / 1376 / 2974 | 1327 / 13552 / 1106 / 498 | 20312 / 4126 | 16187 / 5958 / 10229 |
| 4 | 813 / 1300 / 2683 | 1434 / 13590 / 850 / 383 | 19962 / 3835 | 16127 / 5939 / 10188 |
| 5 | 773 / 1236 / 2433 | 1534 / 13626 / 622 / 300 | 19683 / 3584 | 16099 / 5931 / 10168 |
| 6 | 751 / 1200 / 2284 | 1621 / 13661 / 443 / 247 | 19515 / 3436 | 16079 / 5925 / 10155 |
| 7 | 740 / 1184 / 2196 | 1696 / 13695 / 318 / 208 | 19433 / 3347 | 16085 / 5926 / 10159 |
| 8 | 739 / 1182 / 2155 | 1764 / 13828 / 261 / 177 | 19544 / 3306 | 16238 / 5974 / 10264 |
| 9 | 745 / 1192 / 2153 | 1830 / 14061 / 269 / 167 | 19856 / 3304 | 16552 / 6071 / 10481 |
| 10 | 755 / 1206 / 2179 | 1890 / 14414 / 333 / 168 | 20358 / 3331 | 17027 / 6217 / 10809 |

### E. Financial Restructuring

| Recovery waterfall at end of period 2 | Amount |
|---|---:|
| Transferable operations, $725 of stressed operating cash earnings at 4× | 2,900 |
| Free liquid assets remaining after the disruption, including any retained sale proceeds | 2,200 |
| Total realizations | 5,100 |
| Priority claims and workout costs | −850 |
| Senior corporate principal | −6,000 |
| Unfloored residual | −1,750 |
| Unfloored present value per share at 9.34% | −$5.53 |
| **Common recovery per share** | **$0.00** |

The $725 earnings proxy, 4× multiple, $2,200 liquid recovery and $850 priority leakage are middle-case stress judgments. The signed Mailchimp transaction is a rough going-concern yardstick at about 6.1× its FY2026 recast segment operating income before remaining shared costs. A distressed sale of impaired operations justifies a lower multiple, with limited comparability between the two measures. The warehouse collateral and its related claims are treated together. A direct estimate of bankruptcy claims and auction proceeds is unavailable. The assumed realization is insufficient to pay senior corporate principal even before priority leakage. [Intuit, October 10-Q, Notes 6 and 11 and Item 1A, service and financing risks][q], [Intuit, November 19 Form 8-K, Item 1.01][deal], [Intuit, November Fact Sheet, p. 3, Mailchimp segment income][fact]

### Terminal cash flows and equity bridge

FY2026 Intuit book ROIC was **22.35%**, or **23.46%** before that year’s restructuring charge. This is derived from $5,884 million reported EBIT or $6,177 million before restructuring, taxed at the filed 24.1% effective rate and divided by the average of $20,873 million and $19,093 million of July 2025 and July 2026 invested capital. Those capital figures include acquisition goodwill, exclude financial investments and net warehouse funding against loans. They use the same $850 million operating cash allowance and omit the small accrued-interest adjustment used for the October opening. [Intuit, FY2026 Form 10-K, statements of operations and balance sheets, Notes 7, 10 and 15][k]

`R` is the return on new capital and `g/R` is the share of NOPAT reinvested. The period-11 owner flow equals net income less net investment plus borrowing. The terminal value is that flow divided by `r − g` and discounted ten periods. Each A–D valuation adds the same $4,664.39 million of opening excess assets and $2,900.75 million present value of net Mailchimp proceeds. Neither figure contributes portfolio income to forecast operating earnings.

| ID | r | Historical ROIC | g | R | NOPAT reinvested | P11 NOPAT / net income | P11 net investment / borrowing / owner cash flow | Terminal value at P10 | PV P1–P10 | PV terminal | Unfloored equity |
|---|---:|---:|---:|---:|---:|---|---|---:|---:|---:|---:|
| A | 9.34% | 22.35% | 2.50% | 20.00% | 12.500% | 10269.8 / 9992.9 | 1283.7 / 396.8 / 9105.9 | 133127.7 | 46314.5 | 54510.2 | 108389.9 |
| B | 9.34% | 22.35% | 2.75% | 20.00% | 13.750% | 12724.6 / 12430.0 | 1749.6 / 540.8 / 11221.2 | 170275.7 | 50307.2 | 69720.7 | 127593.1 |
| C | 9.34% | 22.35% | 2.25% | 20.00% | 11.250% | 7223.3 / 6938.7 | 812.6 / 251.2 / 6377.3 | 89947.3 | 34223.2 | 36829.7 | 78618.0 |
| D | 9.34% | 22.35% | 1.25% | 9.34% | 13.383% | 3593.9 / 3260.7 | 481.0 / 148.7 / 2928.4 | 36197.2 | 21914.6 | 14821.2 | 44300.9 |

| ID | P11 capex | P11 D&A | P11 working-capital investment | P11 other reinvestment |
|---|---:|---:|---:|---:|
| A | 557.1 | 461.2 | −41.9 | 1229.7 |
| B | 699.8 | 541.0 | −57.1 | 1647.9 |
| C | 414.2 | 386.4 | −24.0 | 808.8 |
| D | 246.2 | 271.2 | −2.7 | 508.7 |

## 3. Material assumptions and evidence

| Assumption | Outcomes | Value and evidence |
|---|---|---|
| Fiscal-year and November revenue anchors | A–D | In business / consumer / Mailchimp component order from the schedules, FY2027 revenue inputs are **5,859 / 4,234 / 3,020 / 5,415 / 2,774 / 661 / 1,261**. The business mix is a judgment within the $13,113 million segment midpoint. Product midpoints sum to $23,224 million, $1 million above the company midpoint from rounding. October-quarter actuals are **1,434 / 999 / 650 / 199 / 708 / 51 / 313**. The January-quarter allocation is **1,485 / 1,040 / 700 / 500 / 620 / 283 / 314.5**, summing to the $4,942.5 million company midpoint. November weights are **33% / 33% / 33% / 12% / 33% / 14% / 33%**, reflecting thin November tax activity and the company’s January-quarter tax timing commentary. Exact monthly actuals remain undisclosed. [Intuit, FY2027 Q1 earnings release, guidance tables][guide], [Intuit, November Fact Sheet, p. 2][fact], [Intuit, November prepared remarks, pp. 24–25][remarks] |
| FY2028 opening stub | A–D | Apply Aug–Nov year-over-year growth in the same six continuing product lines. A **13 / 16 / 1.7 / 2.5 / 6 / 3.2%**. B **14 / 17 / 1.8 / 8 / 7.5 / 3.7%**. C **12 / 14 / 1 / −4.5 / −3.5 / 2.5%**. D **7 / 9 / −3.5 / 2 / 3 / 2.2%**. Stub EBIT margins are **23.0% / 22.5% / 21.5% / 20.5%**, showing different levels of early delivery or competitive spending. These are judgments with October EBIT margin as a seasonal reference. [Intuit, October 10-Q, pp. 4 and 37–39][q] |
| Period-1 earnings and capex | A–D | Start FY2027 EBIT at the **$7,449** guidance midpoint, less **$868** actual Q1 EBIT, **$244.875** estimated November EBIT, and **$139.37** of guided post-close Mailchimp earnings. The last uses a judgment of **22% fully loaded EBIT margin** on $633.5 million of February–July Mailchimp revenue. Add **$10** of remaining restructuring expense for normalization. The cost allocation uses **20.75%** direct cost before acquired amortization, **23.2%** sales and **14.7%** R&D, with G&A reconciled to the EBIT bridge. FY2027 capex starts at company guidance of **$255**, less estimated **$85** Q1 and **$21.25** November, plus **$105 / $120 / $100 / $110** for the FY2028 stub. The $85 includes filed Q1 PP&E of $75 and estimated software of $10. [Intuit, November guidance, FY2027 EBIT and Q2 EBIT][guide], [Intuit, November Fact Sheet, pp. 2–4, capex and segment allocations][fact], [Intuit, October 10-Q, cash flows and Note 13][q] |
| Excess assets, November cash and shares | A–D | Opening October excess is **$4,775**, from cash $4,042, current investments $1,279 and long investments $371, less the **$850** minimum cash judgment and $67 accrued financing interest. The reserve scales with revenue at **850 / 21,917**. November net income is estimated at **$167.31** after opening note interest and a normal tax charge. Actual cash movement is estimated using November D&A of **$69**, noncash SBC of **$165**, capex of **$21.25**, and cash repurchases of **$490.67** at the Q1 monthly cash pace. No November change in borrowing, net lending assets, working capital or tax timing is assumed. Estimated November cash movement is **−$110.61**. The SBC entry estimates cash already moved before valuation. Forecast owner cash never adds back SBC. The fixed share count is the November 23 basic count plus the rounded Q1 dilution increment. The month’s actual cash, repurchases and weighted dilution remain unobserved. [Intuit, October 10-Q, pp. 6 and 8–12, Notes 6–7 and Liquidity][q], [Intuit, 2027 Proxy Statement, record-date paragraph][proxy] |
| October invested capital and liability classification | A–D | Opening current operating assets **$1,359**, current operating liabilities **$3,330**, minimum cash **$850**, PP&E **$1,054**, goodwill **$14,077**, intangibles **$4,517**, net loan assets **$688**, and other net operating assets **$197** sum on a net basis to **$19,412**. Customer balances of **$5,749** on each side are removed together. Warehouse principal of **$970** is netted against $1,658 of loan notes. Lease assets/liabilities, tax balances and uncertainties, trade liabilities and matched deferred compensation assets/liabilities are operating. Lease expense remains in costs. The disclosed retirement plans are defined contribution and their cost remains operating. Corporate notes and accrued note interest are financing. The excess cash calculation settles the opening accrued interest. The operating balance sheet excludes excess assets and uses principal-basis corporate debt. [Intuit, October 10-Q, balance sheet, Notes 4 and 6–7][q], [Intuit, FY2026 Form 10-K, Notes 8 and 12, leases and benefit plans][k] |
| Mailchimp sale and basis | A–D | **January 31, 2027** is a closing judgment inside management’s early-calendar-year window. Filed $3,680 base cash less $368 equity purchase gives **$3,312** net cash before adjustments. Use **15%** haircut on the restricted $368 investment, **$55** fees and **$2,000** assumed tax basis. Sale tax is **$398.125**, calculated at 24.5% on base consideration less basis and fees. Net proceeds are **$3,171.675**, valued at the end of period 1 under the annual cash convention. Remove **$641** of filed segment goodwill and **$2,400** of estimated disposed finite intangibles from book capital. The estimate references the original $4,340 intangible allocation and elapsed amortization. Actual net assets sold, tax basis, closing adjustments and retained costs remain undisclosed. Sale consideration is credited once. The modeled share count stays fixed despite management’s repurchase intent. [Intuit, November 19 Form 8-K, Item 1.01][deal], [Intuit, October 10-Q, Notes 5 and 14][q], [Intuit, FY2022 Form 10-K, Note 7, Mailchimp purchase allocation][old] |
| Taxes | A–D | **24.5%** normalized cash and book tax rate, supported by the **21%** federal rate, state tax, recurring R&D credits and compensation deductions. The filed FY2026 effective rate was **24.1%**, and FY2025 was approximately **24%** before selected SBC tax benefits. Cash tax of **$281 / $1,408 / $1,881** in FY2026/25/24 shows why the FY2026 cash rate is a poor normal rate after the R&D tax transition. Apply a **$243.43** period-1 cash timing use in working capital, derived from approximate FY2027 cash taxes of $2,000 less normal tax on FY2027 guided operating profit net of opening coupon. Assume **$3** of one-time benefit in period-1 book and cash taxes from the limited $35 federal loss carryforward. Give zero separate value to reserved state and foreign losses and California research credits. Actual federal loss utilization and the cash timing reconciliation are judgments. [Intuit, FY2026 Form 10-K, Note 10, tax reconciliation, cash taxes and carryforwards][k], [Intuit, October 10-Q, Liquidity, tax cash guidance][q] |
| D&A and capital purchases | A–D | PP&E depreciation rises from **0.86% to 0.94%** of sales versus $190 million trailing. Acquired amortization by forecast period is **435 / 343 / 322 / 302 / 272 / 222 / 167 / 132 / 100 / 85**, modeled from the filed schedule after estimated Mailchimp removal. Allocate **174 / 659** of acquisition amortization to cost of revenue, using the FY2026 split. Ordinary acquisitions are **0.35%** of sales in P1 and **0.40%** thereafter, against cash acquisitions of **$0 / $184 / $83** in FY2026/25/24. Book **55%** of ordinary acquisitions and **25%** of incremental terminal-alignment investment as finite intangibles, with the balance in goodwill. This allocation is a bookkeeping judgment, with expense and cash investment modeled separately. Historical total capex including internal software was **$221 / $124 / $250**. Period-10 capex rates are **1.40 / 1.45 / 1.30 / 1.25%** of sales. B peaks at **1.55%** to build assisted capacity and D peaks at **1.40%** in its response. [Intuit, FY2026 Form 10-K, pp. 55 and 59–60][k], [Intuit, October 10-Q, Note 5, acquired-amortization schedule][q], [Intuit, November Fact Sheet, p. 2][fact] |
| Working capital and loan investment | A–D | Other current operating assets scale from **$1,359 / $21,917**. Noncash operating working capital as a percent of sales starts at **−9.0 / −9.0 / −8.9 / −8.7%** in A/B/C/D and ends at **−8.2 / −8.3 / −7.3 / −5.0%**. C and D lose more customer funding as competitive economics deteriorate. Retained net lending assets fall as shares of Global Business Solutions revenue from **5.2 / 5.3 / 5.0 / 4.7%** in P1 to **4.3 / 4.3 / 3.6 / 2.0%** in P10. This anchors the early balance to the $688 October net asset, with more loan sales or runoff as the paths mature. Credit-loss expense remains in direct costs. [Intuit, October 10-Q, balance sheet, cash flows and Notes 4 and 6][q], [Intuit, FY2026 Form 10-K, pp. 59–60 and Note 4][k] |
| Corporate debt and cash distribution | A–D | Opening senior note coupons sum to **$279.3125** in annual interest. Existing principal of **$500 / $750 / $500 / $750 / $1,250 / $1,000** matures in P1/P2/P4/P5/P7/P10, with **$1,250** remaining thereafter. Interest is on opening balances. End-of-period refinancing and net draws cost **5.50 / 5.50 / 6.00 / 7.50%** in A/B/C/D, anchored to the 2026 fixed-note coupons, with assumed business-risk spreads in C and D. Positive or negative net investment changes corporate borrowing by `L × net investment`. Loan-linked financing has already been netted. Any owner cash deficit would be a contribution discounted at `r`, with shares fixed. [Intuit, October 10-Q, Note 6 and Liquidity, note coupons, covenants and credit facilities][q] |
| Terminal growth, return and capital catch-up | A–D | `g` is **2.50 / 2.75 / 2.25 / 1.25%** in A/B/C/D. This assumes modest real growth for the intact systems and continued real share or price pressure in D, with the Fed’s **2%** longer-run inflation projection as a nominal reference. The modeled **20.00%** return on new capital in A/B/C is below Intuit’s historical book ROIC and below Damodaran’s **50.17%** U.S. System & Application Software aggregate return. The aggregate is a benchmark for a scalable software franchise. It measures existing capital across companies and has limited comparability to Intuit’s marginal opportunities. D uses `R = r`. In P8/P9/P10, the model funds **one-third / two-thirds / all** of any gap between ordinary net investment and the amount implied by `g/R`. P10 incremental deployment is **$1,007 / $1,374 / $615 / $424**, respectively, for additional commercial assets such as purchased technology and client books. These are required capital allowances, with a larger burden than recent routine acquisitions, particularly in B. The named investment opportunities and returns are unverified. They prevent the low historical capex base alone from financing perpetual growth. [Federal Reserve, September 2026 SEP, longer-run PCE inflation][fed], [Damodaran, January 2026 Margins and ROC, Software (System & Application)][roc], [Intuit, FY2026 Form 10-K, cash-flow statements][k], [Intuit, FY2022 Form 10-K, Note 7, purchased technology and customer relationships][old] |

### Revenue and margin assumptions by operating path

For P2–P10, accounting revenue uses customer growth times effective price and mix. Online Services uses activity and attachment times yield. TurboTax uses volumes times realized price and mix. Credit Karma uses monetizable actions times yield. Each is multiplicative. Desktop and ProTax use net growth after customer and mix effects. The rates below show the pivots that distinguish the paths. The operating schedules show the resulting product and expense values each year, and the script contains the full input vectors.

| ID | Revenue drivers after period 1 | What the year-by-year margins depend on |
|---|---|---|
| A | Online accounting customer growth fades from **8.0% to 2.5%** and effective price/mix from **4.5% to 1.5%**. Services activity fades from **11.0% to 3.2%** and yield from **3.5% to 1.2%**. Desktop moves from **1.5% growth to 1.0% declines**. TurboTax unit growth holds around **1%** with price/mix dropping from **4.0% to 1.8%**. Credit Karma action growth moves from **5.4% to 2.5%**, yield from **1.7% to 0.8%**. ProTax moves from **3.5% to 2.6%**. The October filings support the drivers and current direction. The pace of fade is judgment under continuing competition. [Intuit, October 10-Q, pp. 37–39][q], [Xero, H1 FY2027 results, U.S. discussion][xero] | P2 absorbs a full year of stand-alone costs after the favorable guidance-based stub. P3–P8 gain from installed-base sales and overhead leverage, along with lower acquired amortization. By P9–P10, customer acquisition and product investment rise as shares of sales from their lows. P10 direct costs before acquired amortization / S&M / R&D / G&A are **21.3 / 21.7 / 14.8 / 7.8%**. The higher direct cost share than FY2026 reflects payments, hosting and assisted labor. [Intuit, FY2026 Form 10-K, Item 7 Cost of Revenue and operating expenses][k], [Intuit, October 10-Q, pp. 38–43][q] |
| B | Accounting customer growth moves from **8.2% to 2.8%** and price/mix from **4.7% to 1.7%**. Services activity moves from **11.5% to 3.6%**, yield from **3.9% to 1.4%**. TurboTax unit growth accelerates from **3.5% in P2 to 10.0% in P5** before fading to **2.4%**. Realized price/mix peaks at **5.5% in P4** and falls to **1.5%**. Credit Karma action growth peaks at **7.2% in P4**, falling to **2.7%**, with yield falling from a **2.1%** peak to **0.8%**. Desktop growth ends at **−1.0%**, ProTax at **2.8%**. Live growth and the Sign and File pilot support a route to this outcome. They leave conversion from traditional preparers and its cost unproven. [Intuit, November prepared remarks, pp. 13–16][remarks], [H&R Block, FY2026 Form 10-K, Item 1, assisted channels][hrb] | P2–P3 direct costs peak at **22.0%** before acquired amortization and S&M at **23.7%** as expert capacity and acquisition spending lead revenue. P4–P8 throughput and repeat cohorts improve absorption. P9–P10 competition returns part of the benefit through price, service and marketing. P10 cost rates are **20.8 / 21.7 / 14.9 / 7.5%**. The outcome rests on more completed returns per expert and fewer repeat acquisition costs. [Intuit, November prepared remarks, Sign and File and operating-income outlook][remarks], [Intuit, October 10-Q, service costs and segment allocation, pp. 26–28 and 41][q] |
| C | Accounting customer growth moves from **7.3% to 2.3%**, price/mix from **4.4% to 1.4%**. Services activity falls from **10.3% to 2.9%**, yield from **3.3% to 1.0%**. TurboTax units and price/mix reach **−6.5% and −3.0% in P3**, then recover to **0.5% and 1.0%**. Credit Karma actions and yield reach **−4.8% and −4.3% in P3** before stabilizing at **1.5% and 0.5%**. Desktop ends at **−1.0%**, ProTax at **2.3%**. Management sees changing discovery and lower card activity. The length of the bypass period and eventual partner yield are judgments. [Intuit, November prepared remarks, pp. 13 and 20–21][remarks], [Intuit, October 10-Q, p. 39][q] | P2–P5 pay for distribution and lose fixed-cost absorption. S&M peaks at **24.9%** of revenue. From P6, lower acquisition intensity and the stronger business-software mix offset part of the loss. P10 cost rates are **23.5 / 23.2 / 15.1 / 7.9%**. Continued distribution expense and lower consumer yields limit the recovery. [Intuit, October 10-Q, Consumer results and cost of revenue][q], [Intuit, FY2026 Form 10-K, Item 1A, competitive and distribution risks][k] |
| D | Accounting customers fall **8.5%** and price/mix **3.5%** at the P4 trough for those drivers. Services activity falls as much as **9.5%** and yield **4.2%** in the displacement years. Desktop declines **10.0%** in P4–P5. By P10, accounting users are flat, price/mix is **0.9%**, services activity and yield are **0.6% and 0.8%**, and desktop is **−2.5%**. TurboTax and Credit Karma retain low growth, with P10 units/actions of **0.6% / 1.4%** and price/yield of **1.3% / 0.5%**. ProTax ends at **1.8%**. The migration path is supported by Xero’s U.S. offering and its scale-up. The timing and magnitude of Intuit attrition are judgments. [Xero, H1 FY2027 results, U.S. business][xero], [Intuit, October 10-Q, pp. 37–39][q] | P2–P5 discounts and retention spending run ahead of shared-cost reductions. By P6–P10 cloud, staffing and development adjust to a smaller customer base, with lower acquired amortization. P10 cost rates are **27.0 / 25.3 / 14.8 / 8.3%**. The surviving business has lower gross margins and carries more sales effort per dollar than A. [Intuit, FY2026 Form 10-K, Note 8, cloud purchase obligations][k], [Intuit, October 10-Q, Notes 12–13][q] |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 34.18% | Rising service mix and renewal economics absorb shared costs, with ongoing sales and R&D spending | QuickBooks live ledger and connected workflows, plus ProTax switching costs | 20.00% | Intuit FY2026 book ROIC 22.35%. U.S. system and application software aggregate 50.17%. [Damodaran, January 2026, Margins and ROC][roc] |
| B | 34.92% | More completed returns per expert and repeat filing, with competitive pricing and ongoing support | QuickBooks and ProTax switching costs. Reusable tax compliance supports the assisted scale benefit | 20.00% | Same book and software anchors. The extra assisted upside is reflected in cash earnings and growth. [Damodaran, January 2026, Margins and ROC][roc] |
| C | 30.03% | Surviving business-software margins offset part of the lasting consumer distribution cost | QuickBooks workflow captivity carries the residual franchise, with ProTax contributing | 20.00% | Intuit FY2026 book ROIC 22.35% and U.S. system and application software aggregate 50.17%. The business segment still supplies most period-10 revenue. [Damodaran, January 2026, Margins and ROC][roc] |
| D | 24.16% | Cost reductions and surviving tax earnings offset some lost business pricing and attachment | No moat large enough to carry the company-wide return. Remaining ProTax switching costs are confined to that business | 9.34% | — |

## Sensitivities

Each column varies one assumption from base. The rate shocks also change `R` in D, where `R = r`. The no-borrowing test keeps like-for-like refinancing of existing maturities and sets incremental net borrowing to zero. The pre-fade test holds each case’s period-7 margin and capex, D&A and working-capital ratios from period 8 onward. Period 7 is the last period before the final capital alignment.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $477.18 | $359.68 | $400.54 | $414.32 |
| B | $569.60 | $418.42 | $469.10 | $486.94 |
| C | $341.90 | $263.68 | $291.63 | $288.91 |
| D | $183.75 | $154.50 | $164.59 | $155.04 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Embedded Workflows | 0.50 | $409.84 |
| B | Expert Conversion | 0.20 | $482.45 |
| C | Consumer Bypass | 0.20 | $297.27 |
| D | Ledger Displacement | 0.09 | $167.51 |
| E | Financial Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$375.94** |