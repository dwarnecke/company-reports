**Constants —** `r = 9.560000% = 5.15%` U.S. Treasury nominal 10-year par yield observed November 13, 2026 + `4.41%` Damodaran implied U.S. ERP observed November 1, 2026, trailing 12 months with adjusted payout; valuation date November 15, 2026; security Amazon.com, Inc. Nasdaq common stock (AMZN); diluted shares `10,945.138 million`; excess assets `$342,321 million` at research-stage amounts, except O5’s defining impairment reduces them to `$195,024 million`; `L = $205,488 / $476,768 = 43.100208%`; schedules are USD millions except per-share amounts. [Treasury, Daily Treasury Par Yield Curve Rates, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, November 2026 ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

# Amazon.com, Inc. — Model stage

## Calculation basis

All calculations use unrounded PowerShell `[decimal]` arithmetic. The probability sum is exactly `1.000000000`. The reproducible inputs, annual schedules, discount factors, terminal values and sensitivities are in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261115T074123Z-cb87/workings/03-model-dcf.ps1). Tables below round amounts to the nearest $1 million for presentation.

Period `t` ends on November 15 of the stated year. Cash is received at period end. The terminal value is computed from period 10:

\[
TV_{10}=\frac{OCF_{11}}{r-g},\qquad g=3.50\%.
\]

The common owner-cash bridge is:

\[
OCF=NI_{\text{common}}+D\&A-\text{capex}-\Delta WC-\text{other reinvestment}+\text{net borrowing}.
\]

SBC remains an operating expense and is not added back. Interest income, investment marks and equity-method activity are excluded because the related excess assets are valued separately. Acquisitions and dividends are not separately forecast.

### Opening operating balance sheet

At September 30, 2026:

\[
\begin{aligned}
\text{Operating assets}&=1{,}243{,}390-342{,}321=901{,}069,\\
\text{Operating liabilities}&=(1{,}243{,}390-613{,}601)-205{,}488=424{,}301,\\
\text{Invested capital}&=901{,}069-424{,}301=476{,}768,\\
L&=205{,}488/476{,}768=43.100208\%.
\end{aligned}
\]

These are derived from Amazon’s September 30 balance sheet and the research-stage financial-debt classification. [Amazon Q3 2026 Form 10-Q, balance sheet pp. 6 and debt Note 5 pp. 17–19](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm).

The unreported October 1–November 15 stub has already elapsed and is therefore not discounted as a future receipt. The model uses half the Q4 guidance midpoint, $121,750 revenue; $22,165 capex; $10,475 D&A; zero working-capital change; and $609 other investment. Derived net investment is $12,299 and borrowing at `L` is $5,301, producing November 15 opening invested capital of $489,067 and debt of $210,789. No unreported stub cash is added to excess assets. The zero stub working-capital assumption is a judgment and a limitation.

Period 1 is constructed from the remaining half of Q4 2026 plus 319/365 of calendar 2027. The estimated FY2026 segment bases are North America $475,505, International $176,450 and AWS $175,614. Their $827,569 total equals nine-month reported revenue plus the $243,500 Q4 guidance midpoint.

## O1 — AI platform scale

**Probability 30%; value $342.19 per share; value with net borrowing set to zero $311.31.** AWS meets the company’s greater-than-40% growth target for 2027–2028, custom silicon and Bedrock reinforce workload retention, and later utilization allows capex to converge toward depreciation. Period-1 owner cash is approximately breakeven despite $271.0 billion of capex; owner-cash margin reaches 12.05% in year 5 and 15.08% in year 10.

### Period 1 check

| Metric | O1 outcome | Company guidance | Q3 annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 968,006 | Q4 $240,000–247,000; half the $243,500 midpoint enters period 1 | 807,776 | AWS growth above 40% in 2027 and 2028; $578,000 RPO |
| Operating margin | 14.73% | Q4 range 11.54%–13.96%; midpoint 12.73% | 13.90% | No quantitative margin target |
| Capex | 271,042 | FY2026 approximately 220,000 | 303,600 | Capex expected to increase meaningfully in 2027 |
| D&A | 106,481 | None | 83,796 | None |
| Tax rate | 21.00% | None | 23.00% reported | None |

Segment operating-margin path, years 1–10: North America `8.5%, 9.0%, 9.5%, 10.0%, 10.5%, 10.8%, 11.0%, 11.2%, 11.4%, 11.5%`; International `4.0%, 4.7%, 5.4%, 6.1%, 6.7%, 7.2%, 7.6%, 7.9%, 8.2%, 8.5%`; AWS `37.0%, 36.0%, 36.0%, 36.5%, 37.0%, 37.5%, 37.5%, 37.5%, 37.5%, 37.5%`.

### Operating schedule

| t / end date | North America revenue | International revenue | AWS revenue | Total revenue | Operating income | Margin | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 528,303 | 196,854 | 242,850 | 968,006 | 142,634 | 14.73% | 6,956 | 28,492 | 107,186 |
| 2 / 2028-11-15 | 575,850 | 216,539 | 339,990 | 1,132,379 | 184,400 | 16.28% | 10,225 | 36,577 | 137,598 |
| 3 / 2029-11-15 | 621,918 | 236,028 | 435,187 | 1,293,132 | 228,495 | 17.67% | 13,753 | 45,096 | 169,646 |
| 4 / 2030-11-15 | 671,671 | 254,910 | 530,928 | 1,457,509 | 276,505 | 18.97% | 17,126 | 54,470 | 204,909 |
| 5 / 2031-11-15 | 718,688 | 275,303 | 626,495 | 1,620,486 | 325,711 | 20.10% | 20,194 | 64,159 | 241,358 |
| 6 / 2032-11-15 | 768,997 | 294,574 | 720,469 | 1,784,039 | 374,437 | 20.99% | 22,681 | 73,869 | 277,887 |
| 7 / 2033-11-15 | 815,136 | 313,721 | 806,925 | 1,935,783 | 416,105 | 21.50% | 24,663 | 82,203 | 309,239 |
| 8 / 2034-11-15 | 864,045 | 332,545 | 879,548 | 2,076,138 | 452,875 | 21.81% | 26,613 | 89,515 | 336,747 |
| 9 / 2035-11-15 | 911,567 | 350,835 | 941,117 | 2,203,518 | 485,606 | 22.04% | 28,062 | 96,084 | 361,460 |
| 10 / 2036-11-15 | 957,145 | 368,376 | 992,878 | 2,318,400 | 513,713 | 22.16% | 29,344 | 101,717 | 382,651 |

### Owner-cash bridge

| t | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 107,186 | 106,481 | (271,042) | (19,360) | (4,840) | 81,357 | **(219)** | 1.095600 | (200) |
| 2 | 137,598 | 135,885 | (294,419) | (20,383) | (5,662) | 79,553 | **32,574** | 1.200339 | 27,137 |
| 3 | 169,646 | 168,107 | (297,420) | (20,690) | (6,466) | 67,439 | **80,616** | 1.315092 | 61,300 |
| 4 | 204,909 | 196,764 | (291,502) | (21,863) | (7,288) | 53,396 | **134,417** | 1.440815 | 93,293 |
| 5 | 241,358 | 210,663 | (259,278) | (24,307) | (8,102) | 34,922 | **195,256** | 1.578556 | 123,693 |
| 6 | 277,887 | 223,005 | (267,606) | (23,193) | (8,920) | 33,064 | **234,238** | 1.729466 | 135,439 |
| 7 | 309,239 | 232,294 | (271,010) | (23,229) | (9,679) | 30,870 | **268,485** | 1.894803 | 141,696 |
| 8 | 336,747 | 228,375 | (269,898) | (22,838) | (10,381) | 32,214 | **294,220** | 2.075947 | 141,728 |
| 9 | 361,460 | 231,369 | (264,422) | (22,035) | (11,018) | 28,492 | **323,846** | 2.274407 | 142,387 |
| 10 | 382,651 | 231,840 | (255,024) | (23,184) | (11,592) | 24,981 | **349,672** | 2.491840 | 140,327 |

### Operating balance sheet

| t | Net PP&E | Working capital | Other operating net assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 685,114 | (97,748) | 90,463 | 677,829 | 292,146 | 385,683 |
| 2 | 843,647 | (77,365) | 96,125 | 862,406 | 371,699 | 490,707 |
| 3 | 972,960 | (56,675) | 102,590 | 1,018,875 | 439,137 | 579,738 |
| 4 | 1,067,698 | (34,812) | 109,878 | 1,142,764 | 492,533 | 650,230 |
| 5 | 1,116,313 | (10,505) | 117,980 | 1,223,788 | 527,455 | 696,333 |
| 6 | 1,160,913 | 12,688 | 126,901 | 1,300,501 | 560,519 | 739,983 |
| 7 | 1,199,629 | 35,917 | 136,579 | 1,372,125 | 591,389 | 780,737 |
| 8 | 1,241,152 | 58,754 | 146,960 | 1,446,866 | 623,602 | 823,264 |
| 9 | 1,274,205 | 80,790 | 157,978 | 1,512,972 | 652,094 | 860,878 |
| 10 | 1,297,389 | 103,974 | 169,570 | 1,570,932 | 677,075 | 893,857 |

### Terminal and valuation

| Terminal revenue | Margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2,399,544 | 22.16% | 239,954 | 263,950 | 23,995 | 11,998 | 59,989 | 25,855 | 361,834 |

Terminal reinvestment rate is 14.28%; `g/reinvestment rate = 24.51%`. The balance-sheet check is a 23.68% incremental return: terminal NOPAT increases $14,204 while invested capital rises $59,989.

| Explicit PV | Terminal value at t10 | PV terminal | Excess assets | Unfloored equity value | Per share |
|---:|---:|---:|---:|---:|---:|
| 1,006,799 | 5,970,859 | 2,396,164 | 342,321 | 3,745,284 | **$342.19** |

| Sensitivity | Per share |
|---|---:|
| Net borrowing set to zero | $311.31 |
| `r = 8.56%` | $416.58 |
| `r = 10.56%` | $289.36 |
| Terminal uses year-5 margin/capex/D&A/WC ratios | $297.92 |

## O2 — Capacity digestion

**Probability 35%; value $240.97 per share; no-borrow value $215.85.** Contracted demand performs and capacity is absorbed, but AWS growth and margins normalize below O1. Period-1 owner cash is approximately zero; owner-cash margin reaches 9.92% in year 5 and 12.07% in year 10.

### Period 1 check

| Metric | O2 outcome | Company guidance | Q3 annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 941,262 | Q4 $240,000–247,000 | 807,776 | AWS >40% 2027–2028 target; $578,000 RPO |
| Operating margin | 14.07% | 11.54%–13.96%; midpoint 12.73% | 13.90% | No quantitative margin target |
| Capex | 254,141 | FY2026 approximately 220,000 | 303,600 | Meaningful 2027 increase |
| D&A | 103,539 | None | 83,796 | None |
| Tax rate | 21.00% | None | 23.00% | None |

Segment margin path: North America `8.3%, 8.7%, 9.2%, 9.6%, 10.0%, 10.3%, 10.5%, 10.6%, 10.7%, 10.8%`; International `3.8%, 4.2%, 4.8%, 5.3%, 5.8%, 6.2%, 6.5%, 6.8%, 7.0%, 7.2%`; AWS `36.0%, 35.0%, 34.5%, 34.0%, 33.5%, 33.0%, 33.0%, 33.0%, 33.0%, 33.0%`.

### Operating schedule

| t / end date | North America | International | AWS | Revenue | Operating income | Margin | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 519,991 | 193,770 | 227,502 | 941,262 | 132,423 | 14.07% | 6,956 | 26,348 | 99,119 |
| 2 / 2028-11-15 | 561,590 | 211,209 | 288,927 | 1,061,726 | 158,854 | 14.96% | 10,004 | 31,258 | 117,591 |
| 3 / 2029-11-15 | 600,902 | 228,106 | 352,491 | 1,181,498 | 187,841 | 15.90% | 13,167 | 36,682 | 137,993 |
| 4 / 2030-11-15 | 642,965 | 245,214 | 415,939 | 1,304,118 | 216,140 | 16.57% | 16,162 | 41,995 | 157,983 |
| 5 / 2031-11-15 | 684,758 | 262,378 | 478,330 | 1,425,466 | 243,934 | 17.11% | 18,650 | 47,310 | 177,974 |
| 6 / 2032-11-15 | 725,843 | 279,433 | 535,730 | 1,541,006 | 268,878 | 17.45% | 20,749 | 52,107 | 196,022 |
| 7 / 2033-11-15 | 765,764 | 296,199 | 589,303 | 1,651,266 | 294,128 | 17.81% | 22,547 | 57,032 | 214,549 |
| 8 / 2034-11-15 | 804,053 | 312,490 | 636,447 | 1,752,989 | 316,506 | 18.06% | 24,308 | 61,362 | 230,837 |
| 9 / 2035-11-15 | 842,647 | 328,114 | 674,634 | 1,845,395 | 335,760 | 18.19% | 25,464 | 65,162 | 245,134 |
| 10 / 2036-11-15 | 880,566 | 342,880 | 708,365 | 1,931,811 | 353,549 | 18.30% | 26,466 | 68,687 | 258,396 |

### Owner-cash bridge

| t | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 99,119 | 103,539 | (254,141) | (18,825) | (4,706) | 75,052 | **37** | 1.095600 | 34 |
| 2 | 117,591 | 127,407 | (265,432) | (19,111) | (5,309) | 70,014 | **25,161** | 1.200339 | 20,961 |
| 3 | 137,993 | 147,687 | (259,930) | (17,723) | (5,908) | 58,561 | **60,682** | 1.315092 | 46,143 |
| 4 | 157,983 | 163,015 | (234,741) | (15,649) | (6,521) | 40,470 | **104,556** | 1.440815 | 72,567 |
| 5 | 177,974 | 171,056 | (213,820) | (14,255) | (7,127) | 27,647 | **141,475** | 1.578556 | 89,623 |
| 6 | 196,022 | 169,511 | (215,741) | (15,410) | (7,705) | 29,888 | **156,564** | 1.729466 | 90,528 |
| 7 | 214,549 | 173,383 | (214,665) | (14,861) | (8,256) | 27,756 | **177,906** | 1.894803 | 93,892 |
| 8 | 230,837 | 175,299 | (210,359) | (15,777) | (8,765) | 25,688 | **196,924** | 2.075947 | 94,860 |
| 9 | 245,134 | 175,313 | (202,993) | (14,763) | (9,227) | 22,270 | **215,734** | 2.274407 | 94,853 |
| 10 | 258,396 | 173,863 | (193,181) | (15,454) | (9,659) | 19,150 | **233,114** | 2.491840 | 93,551 |

### Operating balance sheet

| t | Net PP&E | Working capital | Other operating net assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 671,155 | (98,283) | 90,329 | 663,201 | 285,841 | 377,360 |
| 2 | 809,179 | (79,172) | 95,638 | 825,645 | 355,855 | 469,790 |
| 3 | 921,421 | (61,449) | 101,545 | 961,517 | 414,416 | 547,101 |
| 4 | 993,148 | (45,800) | 108,066 | 1,055,414 | 454,886 | 600,528 |
| 5 | 1,035,912 | (31,545) | 115,193 | 1,119,560 | 482,533 | 637,027 |
| 6 | 1,082,142 | (16,135) | 122,898 | 1,188,905 | 512,420 | 676,484 |
| 7 | 1,123,423 | (1,274) | 131,155 | 1,253,304 | 540,177 | 713,128 |
| 8 | 1,158,483 | 14,503 | 139,919 | 1,312,906 | 565,865 | 747,041 |
| 9 | 1,186,164 | 29,266 | 149,146 | 1,364,577 | 588,136 | 776,441 |
| 10 | 1,205,482 | 44,721 | 158,805 | 1,409,009 | 607,286 | 801,723 |

### Terminal and valuation

| Revenue | Margin | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,999,425 | 18.30% | 179,948 | 199,942 | 15,995 | 9,997 | 45,987 | 19,820 | 241,324 |

Terminal reinvestment rate is 15.91%; `g/reinvestment rate = 22.00%`; balance-sheet incremental return is 21.26%.

| Explicit PV | TV at t10 | PV terminal | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|
| 697,011 | 3,982,244 | 1,598,114 | 342,321 | 2,637,445 | **$240.97** |

| Sensitivity | Per share |
|---|---:|
| No net borrowing | $215.85 |
| `r = 8.56%` | $290.67 |
| `r = 10.56%` | $205.66 |
| Year-5 terminal ratios | $214.46 |

## O3 — Cloud commoditization

**Probability 15%; value $141.99 per share; no-borrow value $127.73.** Multicloud procurement, portability and abstraction reduce AWS pricing and margin, while retail, advertising and subscriptions remain profitable. Owner-cash margin is 0.51% in year 1, 7.61% in year 5 and 7.87% in year 10.

### Period 1 check

| Metric | O3 outcome | Guidance | Q3 annualized | Target or contract |
|---|---:|---:|---:|---|
| Revenue | 912,535 | Q4 $240,000–247,000 | 807,776 | Same RPO and contracts; outcome assumes slower conversion and multicloud leakage |
| Operating margin | 12.93% | 11.54%–13.96% | 13.90% | None |
| Capex | 228,134 | FY2026 approximately 220,000 | 303,600 | 2027 increase is cut after committed builds |
| D&A | 100,379 | None | 83,796 | None |
| Tax rate | 21.00% | None | 23.00% | None |

Segment margin path: North America `8.0%, 8.2%, 8.3%, 8.5% thereafter`; International `3.5%, 3.8%, 4.2%, 4.6%, 5.0%, 5.2%, 5.3%, 5.4%, 5.5%, 5.5%`; AWS `34.0%, 32.0%, 30.0%, 28.0%, 27.0%, 26.5%, 26.0% thereafter`.

### Operating schedule

| t / end date | North America | International | AWS | Revenue | Operating income | Margin | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 515,835 | 190,685 | 206,014 | 912,535 | 117,986 | 12.93% | 6,956 | 23,316 | 87,713 |
| 2 / 2028-11-15 | 549,365 | 203,080 | 234,856 | 987,301 | 127,919 | 12.96% | 9,580 | 24,851 | 93,488 |
| 3 / 2029-11-15 | 582,327 | 215,265 | 258,342 | 1,055,933 | 134,877 | 12.77% | 12,048 | 25,794 | 97,034 |
| 4 / 2030-11-15 | 614,355 | 227,104 | 279,009 | 1,120,468 | 140,789 | 12.57% | 14,031 | 26,619 | 100,139 |
| 5 / 2031-11-15 | 645,072 | 238,459 | 298,540 | 1,182,071 | 147,360 | 12.47% | 15,602 | 27,669 | 104,089 |
| 6 / 2032-11-15 | 676,036 | 249,906 | 316,452 | 1,242,393 | 154,318 | 12.42% | 16,823 | 28,874 | 108,621 |
| 7 / 2033-11-15 | 706,457 | 261,151 | 332,275 | 1,299,883 | 160,281 | 12.33% | 17,709 | 29,940 | 112,632 |
| 8 / 2034-11-15 | 736,129 | 272,120 | 347,227 | 1,355,475 | 167,544 | 12.36% | 18,616 | 31,275 | 117,654 |
| 9 / 2035-11-15 | 765,574 | 283,004 | 361,116 | 1,409,694 | 174,529 | 12.38% | 19,141 | 32,631 | 122,756 |
| 10 / 2036-11-15 | 794,665 | 293,759 | 374,838 | 1,463,262 | 181,161 | 12.38% | 19,606 | 33,927 | 127,629 |

### Owner-cash bridge

| t | Net income | D&A | Capex | WC investment | Other | Net borrowing | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 87,713 | 100,379 | (228,134) | (13,688) | (4,563) | 62,929 | **4,637** | 1.095600 | 4,232 |
| 2 | 93,488 | 113,540 | (217,206) | (11,848) | (4,937) | 51,914 | **24,951** | 1.200339 | 20,787 |
| 3 | 97,034 | 126,712 | (190,068) | (10,559) | (5,280) | 34,133 | **51,973** | 1.315092 | 39,520 |
| 4 | 100,139 | 123,251 | (156,865) | (8,964) | (5,602) | 20,766 | **72,725** | 1.440815 | 50,475 |
| 5 | 104,089 | 118,207 | (130,028) | (7,092) | (5,910) | 10,699 | **89,964** | 1.578556 | 56,992 |
| 6 | 108,621 | 111,815 | (124,239) | (7,454) | (6,212) | 11,245 | **93,776** | 1.729466 | 54,222 |
| 7 | 112,632 | 110,490 | (123,489) | (6,499) | (6,499) | 11,205 | **97,840** | 1.894803 | 51,636 |
| 8 | 117,654 | 108,438 | (121,993) | (6,777) | (6,777) | 11,684 | **102,229** | 2.075947 | 49,244 |
| 9 | 122,756 | 112,776 | (122,643) | (7,048) | (7,048) | 10,329 | **109,120** | 2.274407 | 47,978 |
| 10 | 127,629 | 117,061 | (124,377) | (7,316) | (7,316) | 9,460 | **115,140** | 2.491840 | 46,207 |

### Operating balance sheet

| t | Net PP&E | Working capital | Other operating net assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 648,307 | (103,420) | 90,185 | 635,073 | 273,718 | 361,355 |
| 2 | 751,974 | (91,572) | 95,122 | 755,524 | 325,632 | 429,891 |
| 3 | 815,330 | (81,013) | 100,402 | 834,718 | 359,765 | 454,953 |
| 4 | 848,944 | (72,049) | 106,004 | 882,899 | 380,531 | 502,367 |
| 5 | 860,765 | (64,957) | 111,914 | 907,722 | 391,230 | 516,492 |
| 6 | 873,189 | (57,503) | 118,126 | 933,812 | 402,475 | 531,337 |
| 7 | 886,187 | (51,003) | 124,626 | 959,810 | 413,680 | 546,130 |
| 8 | 899,742 | (44,226) | 131,403 | 986,919 | 425,364 | 561,555 |
| 9 | 909,610 | (37,177) | 138,452 | 1,010,884 | 435,693 | 575,191 |
| 10 | 916,926 | (29,861) | 145,768 | 1,032,833 | 445,153 | 587,680 |

### Terminal and valuation

| Revenue | Margin | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,514,477 | 12.38% | 121,158 | 128,731 | 7,572 | 7,572 | 22,717 | 9,791 | 119,375 |

Terminal reinvestment rate is 15.34%; `g/reinvestment rate = 22.82%`; balance-sheet incremental return is 22.05%.

| Explicit PV | TV at t10 | PV terminal | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|
| 421,292 | 1,969,889 | 790,536 | 342,321 | 1,554,149 | **$141.99** |

| Sensitivity | Per share |
|---|---:|
| No net borrowing | $127.73 |
| `r = 8.56%` | $166.85 |
| `r = 10.56%` | $124.27 |
| Year-5 terminal ratios | $139.49 |

## O4 — Regulatory unbundling

**Probability 12%; value $124.96 per share; no-borrow value $112.57.** Final remedies weaken seller/ad monetization, Prime/FBA linkage, data use and cloud switching, but the operating company remains profitable. Owner-cash margin is −0.05% in year 1 and reaches 7.40% in year 10.

### Period 1 check

| Metric | O4 outcome | Guidance | Q3 annualized | Target or contract |
|---|---:|---:|---:|---|
| Revenue | 891,285 | Q4 $240,000–247,000 | 807,776 | RPO remains, but remedy implementation impairs retention and monetization |
| Operating margin | 12.02% | 11.54%–13.96% | 13.90% | None |
| Capex | 213,909 | FY2026 approximately 220,000 | 303,600 | Outcome overrides management’s pre-remedy spending path |
| D&A | 93,585 | None | 83,796 | None |
| Tax rate | 21.00% | None | 23.00% | None |

Segment margin path: North America `6.5%, 6.0%, 5.5%, 5.0% thereafter`; International `2.5% through year 4, then 2.7%, 2.8%, 2.9%, 3.0% thereafter`; AWS `34.0%, 33.0%, 32.0%, 31.0%, 30.0% thereafter`.

### Operating schedule

| t / end date | North America | International | AWS | Revenue | Operating income | Margin | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 499,212 | 186,059 | 206,014 | 891,285 | 107,145 | 12.02% | 6,956 | 21,040 | 79,149 |
| 2 / 2028-11-15 | 514,189 | 193,501 | 236,916 | 944,606 | 113,871 | 12.05% | 9,489 | 21,920 | 82,462 |
| 3 / 2029-11-15 | 529,614 | 200,274 | 265,346 | 995,234 | 119,046 | 11.96% | 11,658 | 22,552 | 84,837 |
| 4 / 2030-11-15 | 545,503 | 207,284 | 289,227 | 1,042,013 | 122,118 | 11.72% | 13,442 | 22,822 | 85,854 |
| 5 / 2031-11-15 | 562,959 | 214,538 | 309,473 | 1,086,970 | 126,782 | 11.66% | 14,702 | 23,537 | 88,543 |
| 6 / 2032-11-15 | 582,662 | 222,047 | 324,947 | 1,129,656 | 132,835 | 11.76% | 15,722 | 24,594 | 92,519 |
| 7 / 2033-11-15 | 603,056 | 229,819 | 337,945 | 1,170,819 | 138,201 | 11.80% | 16,409 | 25,576 | 96,216 |
| 8 / 2034-11-15 | 624,162 | 237,863 | 349,773 | 1,211,798 | 143,276 | 11.82% | 17,167 | 26,483 | 99,626 |
| 9 / 2035-11-15 | 646,008 | 246,188 | 362,015 | 1,254,211 | 148,291 | 11.82% | 17,544 | 27,457 | 103,290 |
| 10 / 2036-11-15 | 668,618 | 254,804 | 374,685 | 1,298,108 | 153,481 | 11.82% | 17,933 | 28,465 | 107,083 |

### Owner-cash bridge

| t | Net income | D&A | Capex | WC investment | Other | Net borrowing | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 79,149 | 93,585 | (213,909) | (10,695) | (8,913) | 60,311 | **(472)** | 1.095600 | (430) |
| 2 | 82,462 | 103,907 | (188,921) | (9,446) | (7,557) | 43,970 | **24,415** | 1.200339 | 20,340 |
| 3 | 84,837 | 104,500 | (159,238) | (7,962) | (5,971) | 29,597 | **45,763** | 1.315092 | 34,799 |
| 4 | 85,854 | 104,201 | (125,042) | (6,252) | (5,210) | 13,922 | **67,474** | 1.440815 | 46,830 |
| 5 | 88,543 | 97,827 | (103,262) | (5,435) | (5,435) | 7,027 | **79,266** | 1.578556 | 50,214 |
| 6 | 92,519 | 96,021 | (101,669) | (5,648) | (5,648) | 7,303 | **82,878** | 1.729466 | 47,921 |
| 7 | 96,216 | 93,666 | (101,861) | (5,854) | (5,854) | 8,579 | **84,891** | 1.894803 | 44,802 |
| 8 | 99,626 | 94,520 | (101,791) | (6,059) | (6,059) | 8,357 | **88,594** | 2.075947 | 42,676 |
| 9 | 103,290 | 95,320 | (102,845) | (6,271) | (6,271) | 8,649 | **91,872** | 2.274407 | 40,394 |
| 10 | 107,083 | 97,358 | (103,849) | (6,491) | (6,491) | 8,392 | **96,004** | 2.491840 | 38,527 |

### Operating balance sheet

| t | Net PP&E | Working capital | Other operating net assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 640,876 | (106,413) | 94,536 | 628,999 | 271,100 | 357,899 |
| 2 | 725,891 | (96,967) | 102,093 | 731,017 | 315,070 | 415,947 |
| 3 | 780,628 | (89,005) | 108,064 | 799,688 | 344,667 | 455,021 |
| 4 | 801,469 | (82,753) | 113,274 | 831,990 | 358,589 | 473,401 |
| 5 | 806,904 | (77,318) | 118,709 | 848,295 | 365,617 | 482,678 |
| 6 | 812,552 | (71,669) | 124,357 | 865,240 | 372,920 | 492,319 |
| 7 | 820,748 | (65,815) | 130,211 | 885,143 | 381,499 | 503,645 |
| 8 | 828,018 | (59,756) | 136,270 | 904,532 | 389,855 | 514,677 |
| 9 | 835,544 | (53,485) | 142,541 | 924,600 | 398,504 | 526,095 |
| 10 | 842,034 | (46,995) | 149,032 | 944,071 | 406,897 | 537,175 |

### Terminal and valuation

| Revenue | Margin | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,343,542 | 11.82% | 100,766 | 107,483 | 6,718 | 6,718 | 20,153 | 8,686 | 99,561 |

Terminal reinvestment rate is 16.06%; `g/reinvestment rate = 21.79%`; balance-sheet incremental return is 21.06%.

| Explicit PV | TV at t10 | PV terminal | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|
| 366,073 | 1,642,924 | 659,321 | 342,321 | 1,367,715 | **$124.96** |

| Sensitivity | Per share |
|---|---:|
| No net borrowing | $112.57 |
| `r = 8.56%` | $145.76 |
| `r = 10.56%` | $110.11 |
| Year-5 terminal ratios | $123.94 |

## O5 — Counterparty rupture

**Probability 8%; value $99.06 per share; no-borrow value $87.41.** A material OpenAI or Anthropic failure leaves dedicated capacity underutilized, compresses AWS margin and triggers private-asset impairments. Retail and unaffected AWS workloads permit recovery without Amazon default. Owner-cash margin is −3.35% in year 1, 5.31% in year 5 and 7.27% in year 10.

The operating DCF uses the common financing share because Amazon’s lenders have not published an outcome-specific limit. Separately, this outcome adds only $195,024 of excess assets: the $47,726 liquid amount plus a **50% recovery judgment** on the $294,595 non-marketable carrying amount. This is not a sourced recovery rate; it operationalizes the outcome’s defining private-investment impairment. Amazon discloses that these Level 3 investments are subject to observable-price adjustments and impairments and that maximum loss exposure is generally their carrying value. [Amazon Q3 2026 10-Q, Note 2 pp. 10–12](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm).

### Period 1 check

| Metric | O5 outcome | Guidance | Q3 annualized | Target or contract |
|---|---:|---:|---:|---|
| Revenue | 848,948 | Q4 $240,000–247,000 | 807,776 | Contracts exist, but counterparty failure is the defining contrary condition |
| Operating margin | 5.23% | 11.54%–13.96% | 13.90% | None |
| Capex | 186,769 | FY2026 approximately 220,000 | 303,600 | Construction cannot stop immediately but later commitments are cut |
| D&A | 101,874 | None | 83,796 | None |
| Tax rate | 21.00% | None | 23.00% | None |

Segment margin path: North America `5.5%, 6.0%, 6.5%, 7.0%, 7.5%, 7.8%, 8.0%, 8.2%, 8.4%, 8.5%`; International `0.5%, 1.5%, 2.5%, 3.5%, 4.0%, 4.3%, 4.5%, 4.7%, 4.9%, 5.0%`; AWS `10.0%, 15.0%, 20.0%, 24.0%, 26.0%, 27.0%, 28.0% thereafter`.

### Operating schedule

| t / end date | North America | International | AWS | Revenue | Operating income | Margin | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 507,524 | 186,059 | 155,365 | 848,948 | 44,381 | 5.23% | 6,956 | 7,859 | 29,565 |
| 2 / 2028-11-15 | 532,900 | 194,432 | 155,365 | 882,697 | 58,195 | 6.59% | 8,914 | 10,349 | 38,932 |
| 3 / 2029-11-15 | 562,209 | 204,153 | 167,794 | 934,157 | 75,206 | 8.05% | 10,691 | 13,548 | 50,967 |
| 4 / 2030-11-15 | 593,131 | 214,361 | 184,574 | 992,066 | 93,320 | 9.41% | 12,321 | 17,010 | 63,989 |
| 5 / 2031-11-15 | 622,788 | 225,079 | 199,340 | 1,047,206 | 107,541 | 10.27% | 13,733 | 19,700 | 74,108 |
| 6 / 2032-11-15 | 652,681 | 235,883 | 213,293 | 1,101,857 | 118,641 | 10.77% | 15,004 | 21,764 | 81,873 |
| 7 / 2033-11-15 | 682,052 | 246,497 | 226,091 | 1,154,640 | 128,962 | 11.17% | 15,896 | 23,744 | 89,322 |
| 8 / 2034-11-15 | 710,698 | 256,850 | 237,396 | 1,204,944 | 136,820 | 11.35% | 16,706 | 25,224 | 94,891 |
| 9 / 2035-11-15 | 739,126 | 267,124 | 248,078 | 1,254,329 | 144,638 | 11.53% | 17,056 | 26,792 | 100,790 |
| 10 / 2036-11-15 | 767,213 | 277,275 | 258,001 | 1,302,489 | 151,317 | 11.62% | 17,421 | 28,118 | 105,778 |

### Owner-cash bridge

| t | Net income | D&A | Capex | WC investment | Other | Net borrowing | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29,565 | 101,874 | (186,769) | — | (16,979) | 43,908 | **(28,401)** | 1.095600 | (25,922) |
| 2 | 38,932 | 114,751 | (176,539) | (4,414) | (13,240) | 34,240 | **(6,271)** | 1.200339 | (5,224) |
| 3 | 50,967 | 121,440 | (168,148) | (6,539) | (9,342) | 26,976 | **15,355** | 1.315092 | 11,676 |
| 4 | 63,989 | 119,048 | (148,810) | (6,944) | (7,440) | 19,027 | **38,870** | 1.440815 | 26,978 |
| 5 | 74,108 | 115,193 | (136,137) | (6,283) | (5,236) | 13,992 | **55,637** | 1.578556 | 35,245 |
| 6 | 81,873 | 115,695 | (132,223) | (6,611) | (5,509) | 12,348 | **65,573** | 1.729466 | 37,915 |
| 7 | 89,322 | 115,464 | (127,010) | (5,773) | (5,773) | 9,953 | **76,182** | 1.894803 | 40,206 |
| 8 | 94,891 | 114,470 | (120,494) | (6,025) | (6,025) | 7,790 | **84,606** | 2.075947 | 40,756 |
| 9 | 100,790 | 112,890 | (119,161) | (6,272) | (6,272) | 8,109 | **90,084** | 2.274407 | 39,608 |
| 10 | 105,778 | 110,712 | (117,224) | (6,512) | (6,512) | 8,421 | **94,661** | 2.491840 | 37,989 |

### Operating balance sheet

| t | Net PP&E | Working capital | Other operating net assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 605,447 | (117,108) | 102,602 | 590,941 | 254,697 | 336,244 |
| 2 | 667,236 | (112,695) | 115,842 | 670,384 | 288,937 | 381,447 |
| 3 | 713,944 | (106,155) | 125,184 | 732,972 | 315,913 | 417,060 |
| 4 | 743,706 | (99,211) | 132,624 | 777,119 | 334,940 | 442,179 |
| 5 | 764,650 | (92,928) | 137,860 | 809,583 | 348,932 | 460,651 |
| 6 | 781,178 | (86,317) | 143,370 | 838,231 | 361,279 | 476,952 |
| 7 | 792,724 | (80,543) | 149,143 | 861,324 | 371,232 | 490,091 |
| 8 | 798,749 | (74,519) | 155,168 | 879,398 | 379,022 | 500,376 |
| 9 | 805,021 | (68,247) | 161,439 | 898,213 | 387,132 | 511,081 |
| 10 | 811,533 | (61,735) | 167,952 | 917,750 | 395,552 | 522,198 |

### Terminal and valuation

| Revenue | Margin | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,348,077 | 11.62% | 114,587 | 121,327 | 6,740 | 6,740 | 20,221 | 8,715 | 98,157 |

Terminal reinvestment rate is 16.34%; `g/reinvestment rate = 21.42%`; balance-sheet incremental return is 20.69%.

| Explicit PV | TV at t10 | PV terminal | O5 excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|
| 239,224 | 1,619,750 | 650,022 | 195,024 | 1,084,270 | **$99.06** |

| Sensitivity | Per share |
|---|---:|
| No net borrowing | $87.41 |
| `r = 8.56%` | $119.24 |
| `r = 10.56%` | $84.74 |
| Year-5 terminal ratios | $82.95 |

## Period-1 and model justifications

Amazon reported Q3 revenue of $201,944, operating income of $28,076, cash capex of $75,900, cash-flow D&A of $20,949, and tax of $6,180 on $26,869 of pretax income. These produce the displayed annualized run rates. Q4 guidance is $240–247 billion revenue, $28.5–33.5 billion operating income and approximately $220 billion FY2026 capex. Management also expects capex to increase meaningfully in 2027. **Sourced facts:** [Amazon Q3 2026 10-Q, statements pp. 3–4, segment Note 8 pp. 23–26, liquidity p. 28 and guidance p. 36](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm).

Amazon reported $578 billion of long-duration performance obligations with a 6.1-year weighted life, including a $138 billion OpenAI commitment and more than $100 billion from Anthropic. The timing still depends on customer usage and Amazon’s performance. [Amazon Q3 2026 10-Q, Note 1 pp. 9–10](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm). Amazon’s release states AWS grew 39.3%, management projects greater than 40% growth in 2027 and 2028, and Bedrock Fortune 500 spending and tokens grew nearly 7x and 17x. [Amazon, “Amazon.com Announces Third Quarter Results,” October 29, 2026](https://ir.aboutamazon.com/news-release/news-release-details/2026/Amazon-com-Announces-Third-Quarter-Results/).

- O1–O4 period-1 revenue is more than 10% above Q3’s annualized revenue because the Q3 run rate does not include holiday seasonality and because the twelve-month forecast includes almost all of calendar 2027. O1’s and O2’s larger increases also reflect the disclosed AWS target and contracts. O3 and O4 retain current signed demand but impose lower conversion or retention.

- O1 and O2 margins exceed the Q4 midpoint by more than 2% because period 1 extends well beyond Q4 and AWS becomes a larger revenue share. O4’s lower margin follows forced fee, placement and switching remedies. O5’s 5.23% margin reflects the defining utilization shock and customer-specific capacity costs.

- All capex forecasts are more than 10% below Q3’s annualized $303.6 billion because Q3 was an unusually concentrated infrastructure quarter. O1–O3 remain above the FY2026 guide; O4 and O5 fall below it because their mechanisms cause projects to be delayed or cancelled after near-term contractual builds.

- D&A is 12%–27% above the Q3 annualized amount because the September balance sheet already contains $508.9 billion of PP&E and the forecast recognizes depreciation from the current construction wave. Amazon’s property-and-equipment additions were $196.9 billion in nine months, concentrated in AWS. [Amazon Q3 2026 10-Q, Note 8 pp. 25–26](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm).

## Assumption register

| ID | Definition and units | Period/value | Outcomes | Evidence and classification | Uncertainty |
|---|---|---|---|---|---|
| A1 | Equity hurdle | 9.56% throughout | All | **Derived:** 5.15% Treasury + 4.41% ERP, no rounding | ERP and Treasury rates change after valuation date |
| A2 | Terminal growth | 3.50% | Terminal | **Judgment:** below `r` and inside CBO’s 2.7%–5.1% two-thirds interval for average nominal GDP growth through 2036. [CBO, Budget and Economic Outlook 2026–2036, Figure 2-8](https://www.cbo.gov/publication/62105) | Amazon could grow below or above nominal GDP |
| A3 | Segment revenue base | FY2026: NA 475,505; International 176,450; AWS 175,614 | All | **Derived/judgment:** reported 9M revenue plus Q4 guidance allocation | Amazon does not provide segment guidance |
| A4 | Tax rate | 21.0% | All years/all outcomes | **Judgment:** U.S. statutory rate; FY2025 effective rate was 19.6%, while Q3 2026 reported rate was 23.0% and contained investment-related effects. [2025 10-K, Note 9 pp. 64–65](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm) | Geographic mix, tax controversies and credits |
| A5 | Capex/revenue | O1 28%→11%; O2 27%→10%; O3 25%→8.5%; O4 24%→8%; O5 22%→9% | Years 1–10 | **Judgment grounded in history:** 2021–2025/TTM ratios were 13.0%, 12.4%, 9.2%, 13.0%, 18.4%, 27.0%; management expects 2027 increase | Maintenance/growth split undisclosed |
| A6 | D&A/revenue | O1 11%→10%; O2 11%→9%; O3 11%→8%; O4 10.5%→7.5%; O5 12%→8.5% | Years 1–10 | **Judgment grounded in history:** 2021–2025/TTM ratios 7.3%, 8.2%, 8.5%, 8.3%, 9.2%, 10.0% | Useful lives and capacity timing |
| A7 | Working-capital investment/revenue | O1 2.0%→1.0%; O2 2.0%→0.8%; O3 1.5%→0.5%; O4 1.2%→0.5%; O5 0%→0.5% | Years 1–10 | **Judgment grounded in history:** reported ratios were 4.17%, 4.06%, 2.01%, 2.44%, 2.79% and 4.14% for 2021–2025/TTM; fade reflects service mix and normalization | Seasonal payables and receivables are volatile |
| A8 | Other operating reinvestment | Normally 0.5% revenue; O4 starts 1.0%; O5 starts 2.0% | Years 1–10 | **Judgment:** remediation, restructuring and capacity-redeployment spending not captured by capex/WC | Filing does not separately quantify these amounts |
| A9 | Financing share | 43.100208% of net investment | All | **Derived:** debt 205,488 / invested capital 476,768. Amazon’s notes and October revolvers have no financial covenants. [10-Q Note 5 and Item 5](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) | Facilities alone do not cover modeled long-run borrowing; continued debt-market access is assumed |
| A10 | Interest on opening debt | 3.3%, 3.5%, 3.7%, 3.9%, 4.1%, 4.3%, 4.4%, then 4.5% | Years 1–10 | **Derived/judgment:** Q3 annualized interest/debt is 3.29%; fixed-rate notes average 13.9 years remaining; revolvers price at benchmark +0.45% | Future benchmark rates and spreads |
| A11 | Shares | 10,945.138 million, constant | All | **Research-derived:** 10,813.138 million cover shares plus Q3’s 132 million treasury-method increment. [10-Q cover and Note 1 p. 7](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) | Actual awards, forfeitures and stock price |
| A12 | Excess assets | 342,321 | O1–O4 | **Research-derived:** 47,726 excess liquid assets plus 294,595 non-marketable carrying value; income removed from forecast | Carrying value is not realizable cash |
| A13 | O5 excess assets | 195,024 | O5 | **Judgment:** liquid excess plus 50% recovery on non-marketable assets | No public recovery rate; largest O5 asset uncertainty |
| A14 | Terminal ratios | Year-10 ratios held into terminal year | All | **Judgment:** year-10 consolidated growth is 3.50%–5.21%, within about two points of `g` | Terminal values remain sensitive to mature capex and margin |

## Terminal returns and moat tests

The TTM after-tax operating-income/end-invested-capital proxy is 17.29%, derived as `$104,366 × (1−21%) / $476,768`. It is not an average-capital ROIC.

All modeled terminal incremental returns exceed `r`; consequently each requires a surviving research-stage moat:

- **O1:** AWS workload-entrenchment switching costs and efficient-scale infrastructure, plus the retail marketplace loop, Prime switching costs, fulfillment distribution and purchase-intent data. Their excess returns end if interoperability, abstraction, rival scale or agentic shopping defeats those barriers.

- **O2:** the same barriers remain, but AWS margins and growth normalize. The outcome ends their excess return if capacity remains persistently underutilized or competitors match Amazon’s unit costs and ecosystem reach.

- **O3:** AWS workload lock-in is not used to justify the terminal return; it is the moat being eroded. Remaining support is the North American/International marketplace loop, Prime bundle, fulfillment distribution and purchase data. AWS’s 26% terminal margin is a competitive-infrastructure judgment, not a claim of continued platform dominance.

- **O4:** regulatory remedies erode customer captivity and data use. The remaining basis is fulfillment density and portions of AWS efficient scale that are not legally unbundled. A remedy that also eliminates those mechanisms would make the modeled 21.06% incremental return too high.

- **O5:** the counterparty rupture impairs utilization and investments but does not itself remove AWS scale or the retail marketplace, Prime and fulfillment mechanisms. The return would fail if the rupture caused persistent capacity obsolescence rather than temporary redeployment.

The year-5-ratio sensitivity provides a direct check on optimistic terminal fading. It lowers O1 and O2 materially, has little effect on O3/O4, and lowers O5 to $82.95.

## Sources and limitations

Sources were retrieved November 15, 2026 by 02:28 CST.

- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 13, 2026 row, 10-year column.
- Aswath Damodaran, [Implied Equity Risk Premium update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 trailing-12-month adjusted-payout ERP.
- Amazon, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), statements pp. 3–6; Notes 1, 2, 5 and 8; liquidity p. 28; guidance p. 36.
- Amazon, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), statements pp. 36–37; tax Note 9 pp. 64–66.
- Amazon, [Q3 2026 results](https://ir.aboutamazon.com/news-release/news-release-details/2026/Amazon-com-Announces-Third-Quarter-Results/), October 29, 2026.
- Amazon/OpenAI, [Strategic partnership](https://press.aboutamazon.com/2026/2/openai-and-amazon-announce-strategic-partnership), February 27, 2026, commercial commitment and Trainium capacity.
- Anthropic, [Amazon compute collaboration](https://www.anthropic.com/news/anthropic-amazon-compute), April 20, 2026, ten-year commitment and multicloud disclosure.
- CBO, [The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/62105), Figure 2-8 and Appendix D.

Material limitations are the undisclosed maintenance/growth capex split, unavailable segment guidance, uncertain private-asset realizability and tax basis, approximate November 15 balance sheet, and lack of lender evidence supporting the absolute debt amounts implied by maintaining `L`. Owners fund every negative owner-cash period at `r`, with no added shares. All unfloored equity values are positive, so the common-equity floor does not bind.

No new primary evidence contradicted the Weigh-stage outcome definitions or probabilities. The model financing rule changed the prior owner-cash checkpoints because borrowing is now `L × net investment` in every year rather than the Weigh stage’s provisional percentage-of-revenue amounts.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — Initial reproduced DCF | O1 | 30% → 30% | Not previously modeled → $342.19 |
| M2 — Initial reproduced DCF | O2 | 35% → 35% | Not previously modeled → $240.97 |
| M3 — Initial reproduced DCF | O3 | 15% → 15% | Not previously modeled → $141.99 |
| M4 — Initial reproduced DCF | O4 | 12% → 12% | Not previously modeled → $124.96 |
| M5 — Initial reproduced DCF, including defining private-asset impairment | O5 | 8% → 8% | Not previously modeled → $99.06 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI platform scale | 30% | **$342.19** |
| O2 | Capacity digestion | 35% | **$240.97** |
| O3 | Cloud commoditization | 15% | **$141.99** |
| O4 | Regulatory unbundling | 12% | **$124.96** |
| O5 | Counterparty rupture | 8% | **$99.06** |
| **Probability-weighted scenario value** |  | **100%** | **$231.22** |