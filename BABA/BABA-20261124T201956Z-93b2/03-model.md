Constants — `r = 0.0492 + 0.0441 = 0.0933` exactly: 4.92% nominal 10-year par yield on 23 November 2026 from the [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/23/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), plus 4.41% implied U.S. ERP on 1 November 2026, trailing 12 months with adjusted payout, from [Aswath Damodaran, “Equity Risk Premiums,” homepage](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); valuation date 24 November 2026 `[S:shell]`; diluted shares held constant at 2,515.205947875 million ADS-equivalents; excess assets RMB491,434.8 million; `L = 267,209 / (267,209 + 1,174,971) = 0.185281310238666463270881582`; units are RMB millions except percentages and USD per ADS. All sources were retrieved 24 November 2026.

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Period 1 ends 24 November 2027 and period 10 ends 24 November 2036. Cash is at period end. The common discount factors for periods 1–10 are 0.914662, 0.836607, 0.765212, 0.699911, 0.640182, 0.585550, 0.535580, 0.489875, 0.448070, and 0.409833 `[D]`.

The reproducible decimal-arithmetic model, including the `0.9² = 0.81` repeated-multiplication check, is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261124T201956Z-93b2/workings/03-model-dcf.ps1).

## O1 — Integrated AI

This outcome assumes commerce, cloud, Qwen, and T-Head reinforce one another. Revenue reaches RMB2,896.2 billion and the operating margin 21.0% in period 10. The owner cash-flow deficit ends in period 3 as AI infrastructure investment fades and margins rise.

### Revenue schedule

| P | E-commerce | AI Cloud | AI Labs | All other | Unallocated | Eliminations | Revenue |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 862,632 | 317,289 | 22,542 | 115,295 | 2,756 | (85,833) | 1,234,680 |
| 2 | 931,642 | 437,859 | 31,558 | 119,906 | 2,866 | (97,525) | 1,426,307 |
| 3 | 1,006,174 | 577,974 | 41,657 | 124,703 | 2,981 | (110,470) | 1,643,018 |
| 4 | 1,076,606 | 728,247 | 52,071 | 129,691 | 3,100 | (123,362) | 1,866,353 |
| 5 | 1,141,202 | 881,179 | 61,444 | 134,878 | 3,224 | (135,538) | 2,086,390 |
| 6 | 1,203,968 | 1,022,167 | 70,046 | 140,274 | 3,353 | (146,389) | 2,293,420 |
| 7 | 1,264,167 | 1,144,827 | 77,051 | 145,885 | 3,487 | (158,125) | 2,477,292 |
| 8 | 1,321,054 | 1,247,862 | 83,215 | 151,720 | 3,627 | (168,449) | 2,639,029 |
| 9 | 1,376,539 | 1,322,733 | 88,208 | 157,789 | 3,772 | (176,942) | 2,772,098 |
| 10 | 1,431,600 | 1,388,870 | 92,618 | 164,100 | 3,923 | (184,867) | 2,896,245 |

### Earnings, owner cash flow, and operating balance sheet

SBC is included in operating expense and is not added back.

| P | Op. margin | Op. income | SBC | Interest | Tax | NI common | D&A | Capex | WC invest. | Other reinv. | Net borrow | Owner CF | PV owner CF | Debt | Net op. assets | Owner op. capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.0% | 111,121 | 18,520 | 10,182 | 22,207 | 77,945 | 74,081 | 246,936 | 57,074 | 12,347 | 44,889 | (119,442) | (109,249) | 312,098 | 825,544 | 513,446 |
| 2 | 11.0% | 156,894 | 21,395 | 11,893 | 31,900 | 111,970 | 106,973 | 256,735 | 59,502 | 14,263 | 41,415 | (70,142) | (58,681) | 353,514 | 1,049,072 | 695,558 |
| 3 | 13.0% | 213,592 | 23,002 | 13,471 | 44,027 | 154,534 | 147,872 | 262,883 | 60,126 | 14,787 | 35,189 | (201) | (154) | 388,703 | 1,238,996 | 850,293 |
| 4 | 15.0% | 279,953 | 26,129 | 14,812 | 59,657 | 203,430 | 186,635 | 261,289 | 57,826 | 14,931 | 27,312 | 83,332 | 58,325 | 416,016 | 1,386,407 | 970,391 |
| 5 | 17.0% | 354,686 | 28,166 | 15,852 | 76,238 | 259,970 | 208,639 | 250,367 | 52,730 | 14,605 | 20,207 | 171,115 | 109,545 | 436,223 | 1,495,469 | 1,059,246 |
| 6 | 18.5% | 424,283 | 29,814 | 16,622 | 93,762 | 310,760 | 217,875 | 229,342 | 51,633 | 13,761 | 14,241 | 248,140 | 145,298 | 450,464 | 1,572,330 | 1,121,866 |
| 7 | 19.5% | 483,072 | 32,205 | 17,165 | 107,159 | 355,161 | 210,570 | 222,956 | 48,830 | 14,864 | 14,096 | 293,177 | 157,020 | 464,560 | 1,648,410 | 1,183,850 |
| 8 | 20.2% | 533,084 | 32,988 | 17,702 | 118,538 | 392,876 | 197,927 | 211,122 | 47,672 | 13,195 | 13,722 | 332,535 | 162,901 | 478,282 | 1,722,473 | 1,244,190 |
| 9 | 20.7% | 573,824 | 33,265 | 18,225 | 127,788 | 423,533 | 194,047 | 207,907 | 48,235 | 13,860 | 14,073 | 361,651 | 162,045 | 492,355 | 1,798,428 | 1,306,073 |
| 10 | 21.0% | 608,211 | 34,755 | 18,761 | 135,574 | 449,338 | 188,256 | 202,737 | 49,651 | 14,481 | 14,566 | 385,290 | 157,904 | 506,921 | 1,877,042 | 1,370,121 |

Period-10 revenue growth is 4.48%, within 0.48 percentage points of `g`. Period-11 NOPAT is RMB487,056 million; with `R=15%`, reinvestment is 26.67% of NOPAT, or RMB129,882 million. Period-11 owner cash flow is RMB361,643 million and terminal value RMB6,785,056 million.

Value bridge: `784,954 explicit PV + 2,780,737 terminal PV + 491,434.8 excess assets = RMB4,057,125.8 million`. Unfloored and floored values are both **$241.58 per ADS** `[D]`.

## O2 — Durable Engines

Commerce remains the cash engine while cloud becomes independently profitable; no new cross-segment AI moat is credited. Period-10 revenue is RMB2,119.1 billion and the margin is 15.0%.

### Revenue schedule

| P | E-commerce | AI Cloud | AI Labs | All other | Unallocated | Eliminations | Revenue |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 838,446 | 295,407 | 18,655 | 113,034 | 2,756 | (82,439) | 1,185,859 |
| 2 | 880,368 | 378,121 | 21,453 | 115,295 | 2,866 | (89,479) | 1,308,625 |
| 3 | 924,387 | 461,308 | 23,599 | 118,754 | 2,981 | (96,455) | 1,434,573 |
| 4 | 965,984 | 539,730 | 25,487 | 123,504 | 3,100 | (102,784) | 1,555,021 |
| 5 | 1,004,623 | 609,895 | 27,016 | 128,444 | 3,224 | (108,165) | 1,665,037 |
| 6 | 1,044,808 | 670,884 | 28,367 | 133,582 | 3,353 | (112,860) | 1,768,134 |
| 7 | 1,086,601 | 724,555 | 29,501 | 138,925 | 3,487 | (118,984) | 1,864,085 |
| 8 | 1,130,065 | 768,028 | 30,681 | 144,482 | 3,627 | (124,613) | 1,952,270 |
| 9 | 1,175,267 | 806,430 | 31,909 | 150,261 | 3,772 | (130,058) | 2,037,580 |
| 10 | 1,222,278 | 838,687 | 33,185 | 156,272 | 3,923 | (135,261) | 2,119,083 |

### Earnings, owner cash flow, and operating balance sheet

| P | Op. margin | Op. income | SBC | Interest | Tax | NI common | D&A | Capex | WC invest. | Other reinv. | Net borrow | Owner CF | PV owner CF | Debt | Net op. assets | Owner op. capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.0% | 106,727 | 16,602 | 10,182 | 21,240 | 74,552 | 71,152 | 213,455 | 46,751 | 7,115 | 36,346 | (85,270) | (77,993) | 303,555 | 779,437 | 475,882 |
| 2 | 10.0% | 130,862 | 18,321 | 11,567 | 26,245 | 92,120 | 91,604 | 196,294 | 45,397 | 7,852 | 29,263 | (36,556) | (30,583) | 332,819 | 937,376 | 604,557 |
| 3 | 11.0% | 157,803 | 19,367 | 12,682 | 31,927 | 112,062 | 107,593 | 172,149 | 42,162 | 7,173 | 21,102 | 19,274 | 14,749 | 353,920 | 1,051,266 | 697,346 |
| 4 | 12.0% | 186,602 | 20,215 | 13,486 | 38,951 | 132,824 | 116,627 | 155,502 | 37,123 | 7,775 | 15,522 | 64,572 | 45,194 | 369,442 | 1,135,040 | 765,598 |
| 5 | 13.0% | 216,455 | 20,813 | 14,078 | 45,535 | 155,274 | 116,553 | 141,528 | 35,471 | 8,325 | 12,742 | 99,244 | 63,534 | 382,184 | 1,203,812 | 821,628 |
| 6 | 14.0% | 247,539 | 21,218 | 14,563 | 53,584 | 177,597 | 114,929 | 132,610 | 33,445 | 8,841 | 11,111 | 128,741 | 75,384 | 393,295 | 1,263,779 | 870,484 |
| 7 | 14.5% | 270,292 | 22,369 | 14,987 | 58,720 | 194,620 | 111,845 | 130,486 | 32,759 | 9,320 | 11,250 | 145,150 | 77,739 | 404,545 | 1,324,499 | 919,954 |
| 8 | 14.7% | 286,984 | 22,451 | 15,415 | 62,461 | 207,017 | 107,375 | 126,898 | 33,693 | 9,761 | 11,669 | 155,708 | 76,277 | 416,214 | 1,387,476 | 971,263 |
| 9 | 14.9% | 303,599 | 22,413 | 15,860 | 66,180 | 219,344 | 112,067 | 122,255 | 34,829 | 10,188 | 10,228 | 174,367 | 78,129 | 426,442 | 1,442,681 | 1,016,239 |
| 10 | 15.0% | 317,863 | 23,310 | 16,250 | 69,371 | 229,920 | 116,550 | 127,145 | 35,861 | 10,595 | 10,571 | 183,438 | 75,179 | 437,013 | 1,499,734 | 1,062,721 |

Period-10 revenue growth is 4.00%. Period-11 NOPAT is RMB254,544 million; `R=13%` requires 30.77% reinvestment, or RMB78,321 million. Period-11 owner cash flow is RMB175,495 million and terminal value RMB3,292,587 million.

Value bridge: `397,610 explicit PV + 1,349,410 terminal PV + 491,434.8 excess assets = RMB2,238,454.8 million`. Unfloored and floored values are both **$133.29 per ADS** `[D]`.

## O3 — Commerce Displacement

Commerce revenue initially contracts and never regains its former economics. Cloud remains viable but no terminal excess return is credited because the weigh stage did not establish that cloud scale survives as a dependable shareholder moat in this outcome.

### Revenue schedule

| P | E-commerce | AI Cloud | AI Labs | All other | Unallocated | Eliminations | Revenue |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 782,012 | 284,466 | 17,101 | 110,773 | 2,756 | (77,812) | 1,119,296 |
| 2 | 750,732 | 352,738 | 18,469 | 109,666 | 2,866 | (80,241) | 1,154,229 |
| 3 | 728,210 | 416,231 | 19,577 | 110,762 | 2,981 | (81,777) | 1,195,984 |
| 4 | 713,645 | 474,503 | 20,556 | 112,977 | 3,100 | (83,461) | 1,241,320 |
| 5 | 713,645 | 526,698 | 21,378 | 116,367 | 3,224 | (85,641) | 1,295,671 |
| 6 | 720,782 | 568,834 | 22,233 | 120,440 | 3,353 | (87,574) | 1,348,068 |
| 7 | 735,198 | 602,964 | 23,122 | 125,257 | 3,487 | (89,402) | 1,400,627 |
| 8 | 753,577 | 633,112 | 24,047 | 130,268 | 3,627 | (92,678) | 1,451,953 |
| 9 | 776,185 | 658,437 | 25,009 | 135,478 | 3,772 | (95,933) | 1,502,948 |
| 10 | 803,351 | 684,774 | 26,009 | 140,897 | 3,923 | (99,537) | 1,559,418 |

### Earnings, owner cash flow, and operating balance sheet

| P | Op. margin | Op. income | SBC | Interest | Tax | NI common | D&A | Capex | WC invest. | Other reinv. | Net borrow | Owner CF | PV owner CF | Debt | Net op. assets | Owner op. capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.0% | 78,351 | 15,670 | 10,182 | 13,634 | 53,990 | 61,561 | 134,316 | 35,496 | 5,596 | 21,094 | (38,764) | (35,456) | 288,303 | 697,115 | 408,813 |
| 2 | 6.0% | 69,254 | 16,159 | 10,986 | 11,654 | 46,148 | 69,254 | 115,423 | 34,065 | 5,771 | 15,935 | (23,922) | (20,013) | 304,238 | 783,121 | 478,883 |
| 3 | 5.0% | 59,799 | 16,744 | 11,593 | 9,641 | 38,179 | 71,759 | 95,679 | 31,987 | 5,980 | 11,466 | (12,241) | (9,367) | 315,704 | 845,008 | 529,303 |
| 4 | 4.0% | 49,653 | 16,758 | 12,030 | 7,901 | 29,425 | 74,479 | 86,892 | 29,576 | 4,965 | 8,700 | (8,830) | (6,180) | 324,404 | 891,962 | 567,558 |
| 5 | 4.0% | 51,827 | 16,844 | 12,361 | 8,288 | 30,866 | 71,262 | 77,740 | 28,631 | 5,183 | 7,465 | (1,961) | (1,255) | 331,870 | 932,254 | 600,385 |
| 6 | 4.5% | 60,663 | 17,525 | 12,646 | 10,564 | 37,079 | 67,403 | 74,144 | 26,885 | 5,392 | 7,229 | 5,290 | 3,098 | 339,099 | 971,272 | 632,173 |
| 7 | 5.0% | 70,031 | 17,508 | 12,921 | 12,564 | 44,100 | 66,530 | 70,031 | 25,038 | 5,603 | 6,326 | 16,284 | 8,721 | 345,425 | 1,005,414 | 659,989 |
| 8 | 5.5% | 79,857 | 17,423 | 13,162 | 14,673 | 51,502 | 65,338 | 72,598 | 24,346 | 5,808 | 6,932 | 21,021 | 10,297 | 352,357 | 1,042,827 | 690,470 |
| 9 | 5.8% | 87,171 | 18,035 | 13,427 | 16,224 | 56,945 | 67,633 | 75,147 | 25,094 | 6,012 | 7,156 | 25,481 | 11,417 | 359,512 | 1,081,447 | 721,935 |
| 10 | 6.0% | 93,565 | 18,713 | 13,699 | 17,570 | 61,672 | 70,174 | 77,971 | 26,215 | 6,238 | 7,457 | 28,880 | 11,836 | 366,970 | 1,121,697 | 754,727 |

Period-10 revenue growth is 3.76%. With no credited terminal moat, `R=r=9.33%`; period-11 reinvestment is 42.87% of NOPAT, or RMB32,540 million. Period-11 owner cash flow is RMB37,832 million and terminal value RMB709,792 million.

Value bridge: `(26,901) explicit PV + 290,896 terminal PV + 491,434.8 excess assets = RMB755,429.8 million`. Unfloored and floored values are both **$44.98 per ADS** `[D]`.

## O4 — AI Capital Trap

Commerce persists, but AI and cloud capital produce poor returns. Owner cash flow remains negative through period 6, and the cumulative present value of periods 1–10 is negative RMB239.3 billion.

### Revenue schedule

| P | E-commerce | AI Cloud | AI Labs | All other | Unallocated | Eliminations | Revenue |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 838,446 | 262,584 | 17,101 | 113,034 | 2,756 | (80,205) | 1,153,716 |
| 2 | 880,368 | 294,094 | 17,956 | 115,295 | 2,866 | (83,877) | 1,226,702 |
| 3 | 924,387 | 317,622 | 18,315 | 118,754 | 2,981 | (87,070) | 1,294,988 |
| 4 | 965,984 | 333,503 | 18,315 | 123,504 | 3,100 | (89,553) | 1,354,852 |
| 5 | 1,004,623 | 343,508 | 18,315 | 128,444 | 3,224 | (91,385) | 1,406,729 |
| 6 | 1,044,808 | 353,813 | 18,498 | 133,582 | 3,353 | (93,243) | 1,460,811 |
| 7 | 1,086,601 | 366,196 | 18,868 | 138,925 | 3,487 | (96,845) | 1,517,232 |
| 8 | 1,130,065 | 380,844 | 19,434 | 144,482 | 3,627 | (100,707) | 1,577,744 |
| 9 | 1,175,267 | 396,078 | 20,211 | 150,261 | 3,772 | (104,735) | 1,640,854 |
| 10 | 1,222,278 | 411,921 | 21,020 | 156,272 | 3,923 | (108,925) | 1,706,488 |

### Earnings, owner cash flow, and operating balance sheet

| P | Op. margin | Op. income | SBC | Interest | Tax | NI common | D&A | Capex | WC invest. | Other reinv. | Net borrow | Owner CF | PV owner CF | Debt | Net op. assets | Owner op. capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.0% | 80,760 | 17,306 | 10,182 | 12,704 | 57,295 | 80,760 | 230,743 | 44,019 | 9,230 | 37,655 | (108,281) | (99,041) | 304,864 | 786,500 | 481,636 |
| 2 | 5.0% | 61,335 | 18,401 | 11,617 | 8,949 | 40,361 | 110,403 | 220,806 | 40,450 | 9,814 | 29,769 | (90,537) | (75,744) | 334,633 | 947,167 | 612,534 |
| 3 | 3.0% | 38,850 | 19,425 | 12,751 | 4,698 | 21,187 | 135,974 | 194,248 | 35,789 | 9,065 | 19,108 | (62,834) | (48,081) | 353,740 | 1,050,295 | 696,555 |
| 4 | 2.0% | 27,097 | 19,645 | 13,479 | 2,724 | 10,785 | 142,259 | 162,582 | 30,090 | 8,129 | 10,847 | (36,910) | (25,834) | 364,587 | 1,108,837 | 744,250 |
| 5 | 2.0% | 28,135 | 19,694 | 13,893 | 2,848 | 11,280 | 133,639 | 140,673 | 27,915 | 7,034 | 7,779 | (22,924) | (14,676) | 372,366 | 1,150,819 | 778,454 |
| 6 | 3.0% | 43,824 | 19,721 | 14,189 | 6,223 | 23,178 | 116,865 | 124,169 | 26,077 | 7,304 | 7,538 | (9,969) | (5,837) | 379,904 | 1,191,505 | 811,601 |
| 7 | 4.0% | 60,689 | 19,724 | 14,476 | 10,167 | 35,686 | 106,206 | 113,792 | 25,580 | 7,586 | 7,551 | 2,484 | 1,331 | 387,454 | 1,232,257 | 844,802 |
| 8 | 5.0% | 78,887 | 19,722 | 14,764 | 14,107 | 49,516 | 94,665 | 110,442 | 26,692 | 7,889 | 9,330 | 8,488 | 4,158 | 396,785 | 1,282,614 | 885,830 |
| 9 | 6.0% | 98,451 | 19,690 | 15,119 | 18,333 | 64,349 | 90,247 | 106,656 | 27,768 | 8,204 | 9,705 | 21,673 | 9,711 | 406,490 | 1,334,996 | 928,506 |
| 10 | 7.0% | 119,454 | 20,478 | 15,489 | 22,872 | 80,282 | 85,324 | 102,389 | 28,879 | 8,532 | 10,093 | 35,899 | 14,712 | 416,583 | 1,389,472 | 972,888 |

Period-10 revenue growth is 4.00%. Commerce customer captivity supports `R=11%`; period-11 reinvestment is 36.36% of NOPAT, or RMB35,237 million. Period-11 owner cash flow is RMB54,966 million and terminal value RMB1,031,262 million.

Value bridge: `(239,300) explicit PV + 422,645 terminal PV + 491,434.8 excess assets = RMB674,779.8 million`. Unfloored and floored values are both **$40.18 per ADS** `[D]`.

## O5 — Claim Fracture

This is valued as a restructuring recovery rather than a going concern.

| Item | Value | Basis |
|---|---:|---|
| Identifiable recovery assignable to BABA common | RMB0 | `[J]` No parent-level jurisdictional asset schedule, intervention terms, creditor waterfall, or evidence of continued cash-transfer rights exists for the hypothesized fracture |
| Unfloored equity value | RMB0 | `[J]` |
| Floored equity value | RMB0 | `[D]` |
| Value per ADS | **$0.00** | `[D]` |

Zero is conservative. Alibaba says most economics reside in directly owned subsidiaries, which argues that some recovery is possible, but that does not establish what BABA holders would retain after the binding state or legal action that defines O5. The missing evidence is a parent-company asset map and the terms of an actual intervention. See [Alibaba FY2026 Form 20-F, Item 3, pp. 11 and 57–60; Item 4, pp. 112–114](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

## Material assumptions and evidence

### Period-1 construction and revenue drivers

The launch point is twice H1 FY2027, not TTM: E-commerce RMB806,198 million, cloud RMB218,820 million, AI Labs RMB15,546 million, All Other RMB113,034 million, unallocated RMB2,650 million, and eliminations RMB75,304 million, producing RMB1,080,944 million consolidated revenue `[D]`. H1 reported growth was 3%, 49%, 34%, and negative 2% respectively. September-quarter external cloud revenue grew 64%, but Alibaba provides no numerical consolidated guidance, GMV, orders, take rates, cloud utilization, or price/volume split. Consequently, segment growth is a scenario judgment rather than a unit forecast. [Alibaba, September Quarter 2026 Results, pp. 2–3 and 17–21](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm).

The research narrative cited H1 inputs of RMB495,480 million and RMB540,505 million; the filing shows RMB495,447 million and RMB540,472 million. The two 33-million corrections offset, so the earlier TTM revenue of RMB1,068,695 million remains correct.

Exact segment growth inputs, P1 through P10:

| ID | Segment | Annual growth sequence |
|---|---|---|
| O1 | E-commerce | 7%, 8%, 8%, 7%, 6%, 5.5%, 5%, 4.5%, 4.2%, 4% `[J]` |
| O1 | Cloud | 45%, 38%, 32%, 26%, 21%, 16%, 12%, 9%, 6%, 5% `[J]` |
| O1 | AI Labs | 45%, 40%, 32%, 25%, 18%, 14%, 10%, 8%, 6%, 5% `[J]` |
| O1 | All Other | 2%, then 4% annually `[J]` |
| O2 | E-commerce | 4%, 5%, 5%, 4.5%, then 4% annually `[J]` |
| O2 | Cloud | 35%, 28%, 22%, 17%, 13%, 10%, 8%, 6%, 5%, 4% `[J]` |
| O2 | AI Labs | 20%, 15%, 10%, 8%, 6%, 5%, then 4% annually `[J]` |
| O2 | All Other | 0%, 2%, 3%, then 4% annually `[J]` |
| O3 | E-commerce | (3%), (4%), (3%), (2%), 0%, 1%, 2%, 2.5%, 3%, 3.5% `[J]` |
| O3 | Cloud | 30%, 24%, 18%, 14%, 11%, 8%, 6%, 5%, 4%, 4% `[J]` |
| O3 | AI Labs | 10%, 8%, 6%, 5%, then 4% annually `[J]` |
| O3 | All Other | (2%), (1%), 1%, 2%, 3%, 3.5%, then 4% annually `[J]` |
| O4 | E-commerce | Same as O2 `[J]` |
| O4 | Cloud | 20%, 12%, 8%, 5%, 3%, 3%, 3.5%, then 4% annually `[J]` |
| O4 | AI Labs | 10%, 5%, 2%, 0%, 0%, 1%, 2%, 3%, 4%, 4% `[J]` |
| O4 | All Other | Same as O2 `[J]` |

Unallocated revenue grows 4% in every outcome. Elimination ratios fade from 6.5% to 6.0% of gross segment revenue: O1/O2/O4 use 6.5%, 6.4%, 6.3%, 6.2%, 6.1%, then 6.0%; O3 holds 6.5% through P2 before the same fade `[J]`.

P1 consolidated growth from the annualized H1 anchor is 14.2% in O1, 9.7% in O2, 3.5% in O3, and 6.7% in O4 `[D]`. Those differences represent the four causal outcomes, not bull and bear overlays.

### Costs, tax, and reinvestment

Exact ratios, P1 through P10:

| ID | Operating margin after SBC | SBC/revenue | Capex/revenue | D&A/revenue | Core WC investment/revenue | Other reinvestment/revenue | Tax rate |
|---|---|---|---|---|---|---|---|
| O1 | 9, 11, 13, 15, 17, 18.5, 19.5, 20.2, 20.7, 21% | 1.5, 1.5, 1.4, 1.4, 1.35, 1.3, 1.3, 1.25, 1.2, 1.2% | 20, 18, 16, 14, 12, 10, 9, 8, 7.5, 7% | 6, 7.5, 9, 10, 10, 9.5, 8.5, 7.5, 7, 6.5% | 4, 3.5, 3, 2.5, 2, 1.8, 1.6, 1.5, 1.5, 1.5% | 1, 1, 0.9, 0.8, 0.7, 0.6, 0.6, 0.5, 0.5, 0.5% | 22, 22, 22, 22.5, 22.5, then 23% |
| O2 | 9, 10, 11, 12, 13, 14, 14.5, 14.7, 14.9, 15% | 1.4, 1.4, 1.35, 1.3, 1.25, 1.2, 1.2, 1.15, 1.1, 1.1% | 18, 15, 12, 10, 8.5, 7.5, 7, 6.5, 6, 6% | 6, 7, 7.5, 7.5, 7, 6.5, 6, 5.5, 5.5, 5.5% | 3.5, 3, 2.5, 2, 1.8, 1.6, then 1.5% | 0.6, 0.6, then 0.5% | Same as O1 |
| O3 | 7, 6, 5, 4, 4, 4.5, 5, 5.5, 5.8, 6% | 1.4, 1.4, 1.4, 1.35, 1.3, 1.3, 1.25, then 1.2% | 12, 10, 8, 7, 6, 5.5, then 5% | 5.5, 6, 6, 6, 5.5, 5, 4.75, then 4.5% | 3, 2.8, 2.5, 2.2, 2, 1.8, 1.6, then 1.5% | 0.5, 0.5, 0.5, then 0.4% | 20, 20, 20, 21, 21, then 22% |
| O4 | 7, 5, 3, 2, 2, 3, 4, 5, 6, 7% | 1.5, 1.5, 1.5, 1.45, 1.4, 1.35, 1.3, 1.25, 1.2, 1.2% | 20, 18, 15, 12, 10, 8.5, 7.5, 7, 6.5, 6% | 7, 9, 10.5, 10.5, 9.5, 8, 7, 6, 5.5, 5% | Same as O2 | 0.8, 0.8, 0.7, 0.6, then 0.5% | 18, 18, 18, 20, 20, 21, then 22% |

These are judgments anchored to:

- H1 FY2027 GAAP operating margin of 8.19% and September-quarter margin of approximately 10.7% `[D]`. H1 operating income was RMB44,277 million on RMB540,472 million revenue. [September results, income statement pp. 29–30](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm).
- TTM capex/revenue of 16.29%, D&A-like/revenue of 4.87%, broad working-capital investment/revenue of 4.56%, and SBC/revenue of 1.37% `[D]`. H1 capex alone was RMB118,155 million and caused negative RMB79,142 million free cash flow. [September results, pp. 25–26 and cash-flow reconciliation pp. 37–38](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm).
- FY2026 business combinations, purchased intangibles, and equity-method acquisitions totaled RMB5,809 million, or about 0.57% of revenue `[D]`; capitalized software is not separately disclosed. [Alibaba FY2026 Form 20-F, cash-flow statement p. F-12 and Notes 2 and 5](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).
- Microsoft FY2026 consolidated operating margin was 46.78%, while Amazon reported a 13.9% Q3 2026 consolidated operating margin and JD Retail reported 5.8%. These are boundary benchmarks, not direct Alibaba forecasts. [Microsoft FY2026 Annual Report, Summary Results and segment statements](https://www.microsoft.com/investor/reports/ar26/); [Amazon Q3 2026 Form 10-Q, pp. 28 and 31–33](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm); [JD.com Q3 2026 Results, segment information](https://ir.jd.com/news-releases/news-release-details/jdcom-announces-third-quarter-2026-results).

FY2026 reported effective tax was `30,045 / 129,387 = 23.22%`; cash tax was `34,013 / 129,387 = 26.29%` `[D]`. The PRC statutory rate is 25%, with disclosed 15% high-technology and 10% key-software preferences. The model uses 18%–23% depending on outcome and period, reflecting mix and preferences but fading toward the reported rate. It credits no beginning tax-loss shield because utilization by forecast entity cannot be established; future losses would create and consume an NOL in the script, although none arises in the base schedules. [Form 20-F, Note 7, pp. F-41–F-46](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

### Owner cash flow, financing, and balance-sheet roll-forward

- `owner CF = NI common + D&A − capex − WC investment − other reinvestment + net borrowing`.
- `net investment = capex − D&A + WC investment + other reinvestment`.
- Each period borrows `L × net investment`. No outcome has evidence of a different lending commitment, so the same 18.528131% share is used. Existing debt is refinanced.
- Opening debt is RMB267,209 million: RMB23,250 million current bank borrowings, RMB66,241 million non-current bank borrowings, RMB114,577 million senior notes, RMB54,298 million convertible notes, and RMB8,843 million exchangeable bonds `[S/D]`.
- Interest is charged on opening debt at `10,182 / 267,209 = 3.8105003948%`, using twice H1 interest expense of RMB5,091 million `[D]`.
- A 1% noncontrolling-interest allocation is deducted from positive after-tax income `[J]`. Investment income, interest income, and equity-method income are zero in the operating forecast because the related assets are separately included in excess assets.
- Owners fund negative cash flow without share issuance. The fixed share denominator and expensing of SBC prevent an SBC addback.

At 30 September 2026, common book equity was RMB1,174,971 million and debt RMB267,209 million. [September results, balance sheets pp. 31–33](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm).

The opening operating balance sheet is:

| Item | RMBm | Classification |
|---|---:|---|
| Minimum operating cash | 54,047.2 | 5% of annualized H1 revenue `[J]` |
| Core net working capital | (67,974) | Receivables/prepayments less AP, other operating liabilities, merchant deposits, and deferred revenue `[D]` |
| Net PPE and intangibles | 354,780 | `[S]` |
| Goodwill | 242,415 | Held constant; future impairments are normalized from owner cash flow `[J]` |
| Net operating assets | 583,268.2 | Sum `[D]` |
| Financing debt | 267,209 | `[S/D]` |
| Owners’ operating capital | 316,059.2 | Balancing amount `[D]` |

Each period:

- Minimum cash becomes 5% of revenue, with the increase included in working-capital investment.
- Core NWC rises by the stated core WC investment.
- Net fixed assets rise by capex plus other reinvestment less D&A.
- `owners’ operating capital = net operating assets − debt`; every displayed year balances to zero.
- Other reinvestment represents acquisitions, purchased intangibles, and capitalized development not already in capex.
- Merchant deposits, deferred revenue, operating leases, land-use rights, and employee benefit obligations are operating. Bank debt, senior notes, convertibles, and exchangeable bonds are financing. No material separate funded pension asset or liability was identified. [Form 20-F, Notes 2, 10, and 21–26](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

### Shares, excess assets, currency, and cash movement

The model refines research’s share alternatives:

`(19,901,959,514 issued ordinary shares + 27,424,000 options + 192,264,069 RSUs) / 8 = 2,515.205947875 million ADS-equivalents` `[D]`.

This is above the latest quarterly weighted-average denominator of 2,472.125 million ADSs but below the 2,601.813 million maximum disclosed overhang. Convertible shares are excluded because the notes remain debt; including both their debt and possible shares would double-count the claim. The count is then held constant as required. [Alibaba/HKEX October 2026 Monthly Return, pp. 2–6](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501539.pdf); [September results, p. 30](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm).

Excess assets:

| Input | RMBm | Treatment |
|---|---:|---|
| Unrestricted cash and liquid investments | 487,929 | Add `[S]` |
| Minimum operating cash | (54,047.2) | Deduct `[J]` |
| Restricted-net-asset reserve | (344,580) | Deduct `[J]` |
| Non-treasury equity and other investments | 342,561 | Add at carrying value `[D]` |
| Equity-method investments | 192,558 | Add at carrying value `[S]` |
| Deferred tax liabilities | (69,242) | Deduct in full `[J]` |
| Mezzanine equity | (7,643) | Deduct `[S]` |
| Noncontrolling interests | (56,101) | Deduct `[S]` |
| **Excess assets** | **491,434.8** | `[D]` |

Non-treasury investments equal RMB67,081 million current plus RMB403,249 million non-current investments, less RMB127,769 million of treasury investments already included in the RMB487,929 million liquidity figure. [September results, pp. 2–3 and 31–33](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm).

The RMB344,580 million reserve is the 31 March 2026 amount of subsidiary net assets restricted from transfer, not a disclosed trapped-cash figure. Deducting it in full is conservative and can understate value; failing to reserve anything would treat consolidated liquidity as freely distributable without evidence. [Form 20-F, Note 32, p. F-93](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

The September balance sheet already includes the HK$80 billion placement, dividend, buybacks, and H1 capex. No later balance sheet exists. No cash proceeds are assigned to the proposed T-Head listing because terms are unset. [September results, financing discussion p. 26](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm); [Alibaba, Proposed T-Head Spin-off, pp. 1–3](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1110/2026111001061.pdf).

RMB values are converted at 6.6770 RMB/USD, the newest observation available on the valuation date: 20 November 2026 in the Federal Reserve’s 23 November H.10 release. [Federal Reserve, H.10 Weekly, China row and Nov. 20 column](https://www.federalreserve.gov/releases/h10/current/). Constant currency is a limitation: future RMB/USD changes are not separately forecast.

### Terminal growth, returns, and peer calculations

`g=4.00%` is a nominal long-term judgment. Every P10 consolidated growth rate is within 0.48 percentage points of it. Period-11 reinvestment uses `(g/R) × NOPAT`; terminal owner cash flow uses NI common after interest, less net investment, plus `L × net investment`.

Alibaba FY2026 book ROIC is estimated as:

`50,150 × (1 − 30,045 / 129,387) / average[(196,852 + 1,009,858), (214,142 + 1,060,886)] = 3.1030%` `[D]`.

This is a coarse book-capital measure and is depressed by current investment and unallocated capital; it is not an incremental project return.

Peer return benchmarks, using operating leases as operating:

- Microsoft FY2026: NOPAT divided by average debt plus equity less cash/investments gives **35.8579%** `[D]`. [Microsoft FY2026 Annual Report, income statements and balance sheets](https://www.microsoft.com/investor/reports/ar26/).
- Amazon FY2025: `79,975 × (1 − 19,087 / 97,311)` divided by average debt plus equity less cash and marketable securities gives **21.4710%** `[D]`. [Amazon FY2025 Form 10-K, pp. 38–39 and 64](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm).

The model’s 11%–15% moat returns are deliberately below those peer returns. They remain judgments because Alibaba does not disclose incremental segment invested capital.

For ±100 bp discount-rate sensitivities, `R` moves by the same 100 bp so that the outcome’s moat spread to `r` is preserved. `g` is unchanged. The ratio-hold sensitivity fixes operating margin, capex, D&A, and core working-capital ratios at period 3 for periods 4–10. Other reinvestment and revenue growth remain on their base paths.

## Limitations and disagreements

- Segment price, volume, customer, take-rate, utilization, and capital data are absent. Segment revenue growth and consolidated margins therefore carry more judgment than a unit-based forecast would.
- Alibaba does not disclose GAAP segment operating income under the new structure. Consolidated margins are modeled rather than summing segment profit schedules.
- The excess-asset bridge values investments at carrying value, deducts the full DTL, and uses a broad restricted-net-asset reserve. Realizable value could be materially different in either direction.
- Operating goodwill is held constant. Impairments would change the balance-sheet schedule but not normalized owner cash flow unless they reveal economics not already reflected in the outcome’s margin.
- Constant FX is used even though the discount rate is a U.S.-dollar rate.
- Initial debt is assumed refinanced. The March 2026 maturity schedule is stale relative to September debt, and no complete September maturity schedule exists.
- The fixed diluted denominator follows the prompt but does not capture future award grants or eventual note conversion.
- Terminal value contributes materially to every going-concern result. O3 and O4 are nevertheless supported substantially by existing excess assets; without those assets their values would be much lower.
- No analyst target, consensus estimate, stock price, or reverse DCF was used.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 21.0% | Between Amazon Q3 2026 consolidated 13.9% and Microsoft FY2026 46.78% `[S/D]` | Integrated commerce/cloud/Qwen/T-Head strategic-position moat plus commerce captivity and cloud scale | 15.00% | Microsoft derived 35.86%; Amazon derived 21.47% |
| O2 | 15.0% | Amazon Q3 2026 13.9%; Alibaba FY2025 GAAP margin 14.14% `[S/D]` | China marketplace customer captivity and cloud cost-and-scale survive independently | 13.00% | Amazon derived 21.47%, discounted for Alibaba disclosure and execution risk |
| O3 | 6.0% | JD Retail Q3 2026 5.8% `[S]` | None credited; commerce moat fails and cloud survival is not established as a terminal excess-return moat | 9.33% | None; equals `r` |
| O4 | 7.0% | JD Retail 5.8% lower bound; Alibaba September-quarter approximately 10.7% upper reference `[S/D]` | Commerce customer captivity survives; cloud/Qwen moat fails | 11.00% | Alibaba historical 3.10% and Amazon 21.47% bound the judgment |

## Sensitivities

USD per ADS:

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | 298.67 | 202.03 | 224.98 | 118.04 |
| O2 | 160.05 | 114.50 | 122.69 | 85.43 |
| O3 | 49.21 | 41.75 | 39.97 | 35.28 |
| O4 | 47.02 | 35.38 | 33.66 | 6.18 |
| O5 | 0.00 | 0.00 | 0.00 | 0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated AI | 0.20 | $241.58 |
| O2 | Durable Engines | 0.40 | $133.29 |
| O3 | Commerce Displacement | 0.15 | $44.98 |
| O4 | AI Capital Trap | 0.20 | $40.18 |
| O5 | Claim Fracture | 0.05 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$116.42 per ADS** |