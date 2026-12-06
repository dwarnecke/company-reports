**Constants —** `r = 9.32% = 4.91%` nominal 10-year Treasury par yield dated November 24, 2026 ([U.S. Treasury, Daily Treasury Rates, 11/24/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` trailing-12-month adjusted-payout implied U.S. equity premium dated November 1, 2026 ([Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-24`; diluted shares `24,186 million`; excess-asset pool `$152,928 million`; debt share `L = 22.1554%`; units are USD millions except per-share values and ratios. All sources were retrieved November 24, 2026.

`S` means sourced, `D` derived, and `J` judgment. The auditable calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261124T201942Z-d181/workings/03-model-dcf.ps1). It uses `[decimal]` arithmetic, repeated multiplication for discount factors, and verifies `100 / 1.10 = 90.909091`.

## Valuation mechanics

Owner cash flow is:

`normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`

SBC remains an operating expense and is never added back. Interest is charged on opening debt; excess-asset interest and investment gains are excluded from forecast income. Existing debt is refinanced. Except for O4, new borrowing equals `L × net investment`; O4 receives no new borrowing because its cause is a capital-market and customer-financing reset. Shares remain fixed and owners fund shortfalls without modeled issuance.

The October 25 balance sheet is the last available balance sheet. No reliable November 24 stub balance sheet exists, so no invented cash adjustment is made for the intervening four weeks. Period 1 begins with the remaining ten weeks of the 14-week guided fourth quarter, `$92,857 million`, plus 42 weeks of outcome-specific FY2028 activity. The pending Hugging Face transaction is not removed from valuation-date cash because it had not closed; applicable period-1 other reinvestment includes its potential `$11.9 billion` cash purchase price and other ecosystem investment. The up-to-`$1 billion` retention program is equity-based and already represented through compensation expense rather than a cash acquisition outflow. [NVIDIA Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm).

## O1 — Platform standard

Period 1 comprises `$92,857 million` of remaining Q4 guidance and `$467,143 million` over the following 42 weeks. Independent AI demand, continued architecture adoption and durable CUDA captivity produce the strongest path, but margins still fade materially from current levels.

### Income schedule

| P | End | Compute & Networking revenue | Graphics revenue | Total revenue | Gross margin | Gross profit | Operating expense | Operating margin | EBIT | SBC in expense | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 515,000 | 45,000 | 560,000 | 72% | 403,200 | 56,000 | 62% | 347,200 | 11,200 | 1,619 | 17% | 286,833 |
| 2 | 2028-11-24 | 618,000 | 48,600 | 666,600 | 70% | 466,620 | 66,660 | 60% | 399,960 | 13,332 | 2,374 | 18% | 326,020 |
| 3 | 2029-11-24 | 716,880 | 52,002 | 768,882 | 68% | 522,840 | 76,888 | 58% | 445,952 | 14,609 | 2,963 | 19% | 358,820 |
| 4 | 2030-11-24 | 810,074 | 55,122 | 865,197 | 66% | 571,030 | 86,520 | 56% | 484,510 | 16,439 | 3,553 | 20% | 384,765 |
| 5 | 2031-11-24 | 891,082 | 57,878 | 948,960 | 65% | 616,824 | 104,386 | 54% | 512,438 | 17,081 | 4,137 | 21% | 401,558 |
| 6 | 2032-11-24 | 962,368 | 60,483 | 1,022,851 | 64% | 654,625 | 122,742 | 52% | 531,883 | 18,411 | 4,690 | 21% | 416,482 |
| 7 | 2033-11-24 | 1,029,734 | 62,902 | 1,092,636 | 63% | 688,361 | 142,043 | 50% | 546,318 | 18,575 | 5,195 | 21% | 427,487 |
| 8 | 2034-11-24 | 1,091,518 | 65,418 | 1,156,936 | 62% | 717,301 | 161,971 | 48% | 555,329 | 19,668 | 5,654 | 21% | 434,244 |
| 9 | 2035-11-24 | 1,146,094 | 67,708 | 1,213,802 | 61% | 740,419 | 182,070 | 46% | 558,349 | 19,421 | 6,081 | 21% | 436,292 |
| 10 | 2036-11-24 | 1,197,668 | 70,078 | 1,267,746 | 60% | 760,648 | 190,162 | 45% | 570,486 | 19,016 | 6,414 | 21% | 445,616 |

### Owner cash flow

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | PV owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,280 | 19,600 | 30,898 | 25,000 | 68,218 | 15,114 | 233,729 | 0.91 | 213,802 |
| 2 | 9,332 | 23,331 | 15,855 | 23,331 | 53,185 | 11,783 | 284,619 | 0.84 | 238,158 |
| 3 | 11,533 | 26,142 | 14,055 | 24,604 | 53,268 | 11,802 | 317,354 | 0.77 | 242,910 |
| 4 | 13,843 | 28,551 | 12,047 | 25,956 | 52,712 | 11,678 | 343,732 | 0.70 | 240,670 |
| 5 | 16,132 | 30,367 | 9,076 | 26,571 | 49,881 | 11,051 | 362,728 | 0.64 | 232,318 |
| 6 | 18,411 | 31,708 | 6,708 | 25,571 | 45,577 | 10,098 | 381,003 | 0.59 | 223,219 |
| 7 | 20,760 | 32,779 | 5,354 | 24,038 | 41,411 | 9,175 | 395,252 | 0.54 | 211,824 |
| 8 | 23,139 | 34,708 | 3,860 | 23,139 | 38,568 | 8,545 | 404,220 | 0.49 | 198,162 |
| 9 | 24,276 | 36,414 | (3,893) | 21,848 | 30,094 | 6,667 | 412,865 | 0.45 | 185,145 |
| 10 | 25,355 | 38,032 | 944 | 19,016 | 32,637 | 7,231 | 420,210 | 0.41 | 172,373 |

### Operating balance sheet

Operating assets include `$15 billion` minimum cash and other current operating assets equal to 1% of revenue.

| P | Receivables | Inventory | Long-lived operating assets | Operating assets | Operating liabilities | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100,800 | 50,400 | 117,317 | 289,117 | 74,790 | 47,485 | 166,842 | 0 |
| 2 | 116,655 | 57,994 | 154,647 | 350,962 | 83,450 | 59,268 | 208,243 | 0 |
| 3 | 130,710 | 64,586 | 193,860 | 411,844 | 91,065 | 71,070 | 249,710 | 0 |
| 4 | 142,757 | 70,081 | 234,524 | 471,014 | 97,523 | 82,748 | 290,743 | 0 |
| 5 | 151,834 | 74,019 | 275,329 | 525,671 | 102,298 | 93,800 | 329,573 | 0 |
| 6 | 158,542 | 76,714 | 314,197 | 574,682 | 105,732 | 103,898 | 365,052 | 0 |
| 7 | 163,895 | 78,670 | 350,254 | 618,746 | 108,386 | 113,072 | 397,288 | 0 |
| 8 | 167,756 | 79,829 | 384,963 | 659,116 | 110,188 | 121,617 | 427,311 | 0 |
| 9 | 169,932 | 78,897 | 418,949 | 694,916 | 115,894 | 128,285 | 450,738 | 0 |
| 10 | 177,484 | 76,065 | 450,643 | 731,869 | 120,210 | 135,515 | 476,144 | 0 |

Period-11 NOPAT is `$466,458 million`; `R=20.53%` requires reinvestment equal to 17.05% of NOPAT. Period-11 owner cash flow is `$399,201 million`; terminal value is `$6,859,116 million`, with PV of `$2,813,662 million`.

PV of periods 1–10 is `$2,158,582 million`; recovered excess assets are `$152,928 million`. Unfloored and floored equity value are both `$5,125,172 million`, or **$211.91 per share**.

## O2 — Workload bifurcation

Period 1 is `$531,000 million`, comprising `$92,857 million` of remaining guidance and `$438,143 million` for the following 42 weeks. Custom accelerators absorb predictable hyperscale workloads, while NVIDIA remains the merchant standard for heterogeneous, frontier and enterprise workloads.

### Income schedule

| P | End | Compute & Networking | Graphics | Revenue | GM | Gross profit | OpEx | OM | EBIT | SBC | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 487,000 | 44,000 | 531,000 | 70% | 371,700 | 58,410 | 59% | 313,290 | 11,151 | 1,619 | 17% | 258,687 |
| 2 | 2028-11-24 | 545,440 | 46,640 | 592,080 | 66% | 390,773 | 71,050 | 54% | 319,723 | 12,434 | 2,248 | 18% | 260,330 |
| 3 | 2029-11-24 | 594,530 | 48,972 | 643,502 | 62% | 398,971 | 83,655 | 49% | 315,316 | 12,870 | 2,691 | 19% | 253,226 |
| 4 | 2030-11-24 | 636,147 | 51,421 | 687,567 | 59% | 405,665 | 96,259 | 45% | 309,405 | 13,751 | 3,079 | 20% | 245,061 |
| 5 | 2031-11-24 | 674,315 | 53,735 | 728,050 | 57% | 414,988 | 116,488 | 41% | 298,500 | 13,833 | 3,423 | 21% | 233,111 |
| 6 | 2032-11-24 | 708,031 | 55,884 | 763,915 | 55% | 420,153 | 129,866 | 38% | 290,288 | 13,750 | 3,733 | 21% | 226,378 |
| 7 | 2033-11-24 | 739,893 | 58,119 | 798,012 | 54% | 430,926 | 151,622 | 35% | 279,304 | 14,364 | 4,011 | 21% | 217,482 |
| 8 | 2034-11-24 | 769,488 | 60,270 | 829,758 | 53% | 439,772 | 165,952 | 33% | 273,820 | 14,106 | 4,257 | 21% | 212,955 |
| 9 | 2035-11-24 | 798,729 | 62,379 | 861,108 | 52% | 447,776 | 180,833 | 31% | 266,943 | 13,778 | 4,458 | 21% | 207,363 |
| 10 | 2036-11-24 | 826,684 | 64,562 | 891,247 | 52% | 463,448 | 196,074 | 30% | 267,374 | 13,369 | 4,672 | 21% | 207,534 |

### Owner cash flow

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,903 | 18,054 | 25,678 | 20,000 | 56,829 | 12,591 | 214,449 | 0.91 | 196,166 |
| 2 | 8,289 | 19,539 | 10,994 | 17,762 | 40,006 | 8,864 | 229,187 | 0.84 | 191,774 |
| 3 | 9,653 | 20,592 | 6,038 | 18,018 | 34,996 | 7,753 | 225,983 | 0.77 | 172,973 |
| 4 | 11,001 | 20,627 | 4,274 | 17,189 | 31,089 | 6,888 | 220,860 | 0.70 | 154,639 |
| 5 | 12,377 | 21,113 | 3,242 | 16,017 | 27,996 | 6,203 | 211,318 | 0.64 | 135,344 |
| 6 | 13,750 | 21,390 | 2,098 | 15,278 | 25,016 | 5,542 | 206,905 | 0.59 | 121,219 |
| 7 | 15,162 | 21,546 | 1,465 | 14,364 | 22,214 | 4,922 | 200,190 | 0.54 | 107,286 |
| 8 | 16,595 | 21,574 | 772 | 12,446 | 18,197 | 4,032 | 198,790 | 0.49 | 97,454 |
| 9 | 17,222 | 21,528 | 4,702 | 10,333 | 19,341 | 4,285 | 192,307 | 0.45 | 86,238 |
| 10 | 17,825 | 22,281 | 4,521 | 8,912 | 17,890 | 3,963 | 193,608 | 0.41 | 79,420 |

### Operating balance sheet

| P | Receivables | Inventory | Long-lived assets | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 95,580 | 47,790 | 111,148 | 274,828 | 71,890 | 44,962 | 157,976 | 0 |
| 2 | 106,574 | 53,287 | 140,160 | 320,942 | 77,998 | 53,825 | 189,119 | 0 |
| 3 | 112,613 | 55,985 | 169,117 | 359,150 | 81,210 | 61,579 | 216,362 | 0 |
| 4 | 116,886 | 57,756 | 195,933 | 392,450 | 83,421 | 68,467 | 240,562 | 0 |
| 5 | 120,128 | 58,972 | 220,686 | 422,067 | 85,043 | 74,669 | 262,356 | 0 |
| 6 | 122,226 | 59,585 | 243,604 | 448,055 | 86,015 | 80,211 | 281,829 | 0 |
| 7 | 123,692 | 59,851 | 264,352 | 470,875 | 86,621 | 85,133 | 299,121 | 0 |
| 8 | 124,464 | 59,743 | 281,777 | 489,281 | 86,830 | 89,164 | 313,286 | 0 |
| 9 | 129,166 | 60,278 | 296,416 | 509,471 | 87,679 | 93,450 | 328,342 | 0 |
| 10 | 133,687 | 62,387 | 309,785 | 529,771 | 90,090 | 97,413 | 342,268 | 0 |

Period-11 NOPAT is `$218,618 million`. `R=15%` requires 23.33% reinvestment. Period-11 owner cash flow is `$175,061 million`; terminal value is `$3,007,926 million`, PV `$1,233,874 million`.

PV of periods 1–10 is `$1,342,513 million`; recovered excess assets are `$147,207 million`. Equity value is `$2,723,594 million`, or **$112.61 per share**, unfloored and floored.

## O3 — Open-stack displacement

Period 1 is `$482,000 million`; revenue contracts as multi-accelerator frameworks and rival systems erode customer captivity. No moat is credited beyond period 10.

### Income schedule

| P | End | Compute & Networking | Graphics | Revenue | GM | Gross profit | OpEx | OM | EBIT | SBC | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 438,000 | 44,000 | 482,000 | 68% | 327,760 | 62,660 | 55% | 265,100 | 11,086 | 1,619 | 17% | 218,690 |
| 2 | 2028-11-24 | 402,960 | 44,880 | 447,840 | 60% | 268,704 | 67,176 | 45% | 201,528 | 10,748 | 2,073 | 18% | 163,553 |
| 3 | 2029-11-24 | 390,871 | 45,778 | 436,649 | 55% | 240,157 | 78,597 | 37% | 161,560 | 10,916 | 2,258 | 19% | 129,035 |
| 4 | 2030-11-24 | 394,780 | 47,151 | 441,931 | 51% | 225,385 | 88,386 | 31% | 136,999 | 11,048 | 2,346 | 20% | 107,722 |
| 5 | 2031-11-24 | 406,623 | 48,801 | 455,425 | 48% | 218,604 | 95,639 | 27% | 122,965 | 10,930 | 2,429 | 21% | 95,223 |
| 6 | 2032-11-24 | 422,888 | 50,509 | 473,397 | 46% | 217,763 | 108,881 | 23% | 108,881 | 10,888 | 2,500 | 21% | 84,041 |
| 7 | 2033-11-24 | 439,804 | 52,277 | 492,081 | 45% | 221,436 | 118,099 | 21% | 103,337 | 10,826 | 2,553 | 21% | 79,619 |
| 8 | 2034-11-24 | 456,516 | 54,107 | 510,623 | 44% | 224,674 | 127,656 | 19% | 97,018 | 10,723 | 2,611 | 21% | 74,582 |
| 9 | 2035-11-24 | 472,951 | 56,001 | 528,951 | 43% | 227,449 | 132,238 | 18% | 95,211 | 10,579 | 2,647 | 21% | 73,126 |
| 10 | 2036-11-24 | 489,504 | 57,961 | 547,465 | 43% | 235,410 | 142,341 | 17% | 93,069 | 10,949 | 2,705 | 21% | 71,388 |

### Owner cash flow

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,266 | 15,424 | 16,858 | 15,000 | 41,016 | 9,087 | 186,761 | 0.91 | 170,839 |
| 2 | 6,270 | 13,435 | (1,670) | 11,196 | 16,691 | 3,698 | 150,560 | 0.84 | 125,983 |
| 3 | 6,550 | 12,226 | (6,493) | 8,733 | 7,917 | 1,754 | 122,872 | 0.77 | 94,049 |
| 4 | 7,071 | 11,490 | (3,469) | 6,629 | 7,580 | 1,679 | 101,822 | 0.70 | 71,292 |
| 5 | 7,742 | 10,930 | (2,260) | 5,465 | 6,393 | 1,416 | 90,246 | 0.64 | 57,800 |
| 6 | 8,521 | 10,415 | (1,858) | 4,734 | 4,769 | 1,057 | 80,328 | 0.59 | 47,062 |
| 7 | 9,350 | 10,334 | 342 | 3,937 | 5,263 | 1,166 | 75,522 | 0.54 | 40,474 |
| 8 | 10,212 | 10,212 | 136 | 3,064 | 3,199 | 709 | 72,091 | 0.49 | 35,341 |
| 9 | 10,579 | 10,579 | 2,566 | 2,645 | 5,211 | 1,154 | 69,070 | 0.45 | 30,974 |
| 10 | 10,949 | 10,949 | 2,592 | 2,737 | 5,329 | 1,181 | 67,239 | 0.41 | 27,582 |

### Operating balance sheet

| P | Receivables | Inventory | Long-lived assets | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 86,760 | 43,380 | 104,155 | 254,115 | 66,990 | 41,458 | 145,667 | 0 |
| 2 | 85,090 | 44,784 | 122,516 | 271,868 | 68,052 | 45,156 | 158,660 | 0 |
| 3 | 78,597 | 39,298 | 136,926 | 274,188 | 62,455 | 46,910 | 164,822 | 0 |
| 4 | 75,128 | 35,354 | 147,974 | 277,876 | 58,564 | 48,589 | 170,723 | 0 |
| 5 | 72,868 | 34,157 | 156,627 | 283,206 | 57,501 | 50,006 | 175,699 | 0 |
| 6 | 71,010 | 33,138 | 163,255 | 287,136 | 56,662 | 51,062 | 179,412 | 0 |
| 7 | 71,352 | 31,985 | 168,176 | 291,433 | 55,696 | 52,228 | 183,509 | 0 |
| 8 | 71,487 | 30,637 | 171,239 | 293,470 | 54,534 | 52,937 | 185,999 | 0 |
| 9 | 74,053 | 31,737 | 173,884 | 299,964 | 55,817 | 54,092 | 190,056 | 0 |
| 10 | 76,645 | 32,848 | 176,621 | 306,589 | 57,113 | 55,272 | 194,204 | 0 |

Period-11 NOPAT is `$76,098 million`; with no terminal moat, `R=r=9.32%`, requiring 37.55% reinvestment. Period-11 owner cash flow is `$51,669 million`; terminal value is `$887,776 million`, PV `$364,172 million`.

PV of periods 1–10 is `$701,397 million`; recovered excess assets are `$124,324 million`. Equity value is `$1,189,893 million`, or **$49.20 per share**, unfloored and floored.

## O4 — Capital-cycle reset

Period 1 is `$409,000 million`, followed by a 35% Compute & Networking decline in period 2. The model includes `$60 billion` and `$30 billion` of other reinvestment/settlement cash use in periods 2 and 3 and assumes lenders provide no incremental borrowing.

### Income schedule

| P | End | Compute & Networking | Graphics | Revenue | GM | Gross profit | OpEx | OM | EBIT | SBC | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 366,000 | 43,000 | 409,000 | 62% | 253,580 | 89,980 | 40% | 163,600 | 10,225 | 1,619 | 17% | 134,445 |
| 2 | 2028-11-24 | 237,900 | 34,400 | 272,300 | 40% | 108,920 | 95,305 | 5% | 13,615 | 8,169 | 1,619 | 18% | 9,837 |
| 3 | 2029-11-24 | 202,215 | 32,680 | 234,895 | 45% | 105,703 | 77,515 | 12% | 28,187 | 7,047 | 1,619 | 19% | 21,521 |
| 4 | 2030-11-24 | 222,437 | 34,314 | 256,751 | 50% | 128,375 | 71,890 | 22% | 56,485 | 7,189 | 1,619 | 20% | 43,893 |
| 5 | 2031-11-24 | 240,231 | 36,030 | 276,261 | 53% | 146,418 | 71,828 | 27% | 74,591 | 7,183 | 1,619 | 21% | 57,648 |
| 6 | 2032-11-24 | 257,048 | 37,471 | 294,519 | 55% | 161,985 | 73,630 | 30% | 88,356 | 7,068 | 1,619 | 21% | 68,522 |
| 7 | 2033-11-24 | 272,470 | 38,970 | 311,440 | 56% | 174,407 | 77,860 | 31% | 96,546 | 6,852 | 1,619 | 21% | 74,993 |
| 8 | 2034-11-24 | 286,094 | 40,334 | 326,428 | 57% | 186,064 | 81,607 | 32% | 104,457 | 6,855 | 1,619 | 21% | 81,242 |
| 9 | 2035-11-24 | 298,968 | 41,745 | 340,714 | 57% | 194,207 | 81,771 | 33% | 112,435 | 6,814 | 1,619 | 21% | 87,545 |
| 10 | 2036-11-24 | 309,432 | 43,206 | 352,639 | 57% | 201,004 | 84,633 | 33% | 116,371 | 7,053 | 1,619 | 21% | 90,654 |

### Owner cash flow

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,135 | 16,360 | 24,168 | 20,000 | 54,393 | 0 | 80,052 | 0.91 | 73,227 |
| 2 | 5,446 | 13,615 | (17,826) | 60,000 | 50,343 | 0 | (40,506) | 0.84 | (33,894) |
| 3 | 5,872 | 9,396 | (17,520) | 30,000 | 16,003 | 0 | 5,518 | 0.77 | 4,223 |
| 4 | 6,419 | 7,703 | (2,239) | 5,135 | 4,180 | 0 | 39,713 | 0.70 | 27,806 |
| 5 | 6,630 | 7,735 | (3,995) | 4,144 | 1,253 | 0 | 56,394 | 0.64 | 36,119 |
| 6 | 6,774 | 7,657 | (2,421) | 3,534 | 1,996 | 0 | 66,526 | 0.59 | 38,976 |
| 7 | 6,852 | 7,786 | (238) | 3,114 | 3,811 | 0 | 71,182 | 0.54 | 38,148 |
| 8 | 6,855 | 8,161 | (866) | 2,611 | 3,051 | 0 | 78,191 | 0.49 | 38,332 |
| 9 | 6,814 | 8,518 | 2,143 | 2,044 | 5,891 | 0 | 81,655 | 0.45 | 36,617 |
| 10 | 7,053 | 8,816 | 1,789 | 1,763 | 5,315 | 0 | 85,339 | 0.41 | 35,007 |

### Operating balance sheet

| P | Receivables | Inventory | Long-lived assets | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 81,800 | 53,170 | 110,222 | 264,282 | 63,780 | 32,371 | 168,131 | 0 |
| 2 | 59,906 | 40,845 | 178,391 | 296,865 | 46,020 | 32,371 | 218,474 | 0 |
| 3 | 46,979 | 30,536 | 211,914 | 306,779 | 39,931 | 32,371 | 234,477 | 0 |
| 4 | 46,215 | 28,243 | 218,333 | 310,358 | 39,330 | 32,371 | 238,657 | 0 |
| 5 | 46,964 | 26,245 | 223,582 | 314,554 | 42,272 | 32,371 | 239,911 | 0 |
| 6 | 47,123 | 25,034 | 228,000 | 318,102 | 43,824 | 32,371 | 241,907 | 0 |
| 7 | 48,273 | 24,915 | 232,049 | 323,351 | 45,262 | 32,371 | 245,718 | 0 |
| 8 | 48,964 | 24,482 | 235,966 | 327,676 | 46,536 | 32,371 | 248,769 | 0 |
| 9 | 51,107 | 23,850 | 239,714 | 333,078 | 46,047 | 32,371 | 254,660 | 0 |
| 10 | 52,896 | 24,685 | 243,240 | 339,347 | 47,001 | 32,371 | 259,975 | 0 |

Period-11 NOPAT is `$95,151 million`; with no terminal moat credited, `R=9.32%` and required reinvestment is 37.55%. No terminal borrowing is permitted. Period-11 owner cash flow is `$58,139 million`; terminal value is `$998,958 million`, PV `$409,780 million`.

PV of periods 1–10 is `$294,561 million`; recovered excess assets are `$84,278 million`. Equity value is `$788,620 million`, or **$32.61 per share**, unfloored and floored.

## O5 — Regulatory fragmentation

Period 1 is `$463,000 million`. Export controls and regional fragmentation reduce the addressable market and create duplicated product, compliance and infrastructure costs. CUDA remains valuable in permitted markets.

### Income schedule

| P | End | Compute & Networking | Graphics | Revenue | GM | Gross profit | OpEx | OM | EBIT | SBC | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 420,000 | 43,000 | 463,000 | 68% | 314,840 | 60,190 | 55% | 254,650 | 10,649 | 1,619 | 17% | 210,016 |
| 2 | 2028-11-24 | 386,400 | 40,850 | 427,250 | 62% | 264,895 | 64,088 | 47% | 200,808 | 10,681 | 2,204 | 18% | 162,855 |
| 3 | 2029-11-24 | 390,264 | 41,667 | 431,931 | 59% | 254,839 | 69,109 | 43% | 185,730 | 10,798 | 2,713 | 19% | 148,244 |
| 4 | 2030-11-24 | 405,875 | 42,917 | 448,792 | 57% | 255,811 | 71,807 | 41% | 184,005 | 10,771 | 2,994 | 20% | 144,808 |
| 5 | 2031-11-24 | 426,168 | 44,634 | 470,802 | 56% | 263,649 | 75,328 | 40% | 188,321 | 10,828 | 3,140 | 21% | 146,293 |
| 6 | 2032-11-24 | 445,346 | 46,419 | 491,765 | 55% | 270,471 | 78,682 | 39% | 191,788 | 10,819 | 3,319 | 21% | 148,891 |
| 7 | 2033-11-24 | 463,160 | 48,183 | 511,343 | 55% | 281,238 | 86,928 | 38% | 194,310 | 10,738 | 3,483 | 21% | 150,753 |
| 8 | 2034-11-24 | 480,760 | 49,918 | 530,677 | 55% | 291,873 | 95,522 | 37% | 196,351 | 10,614 | 3,630 | 21% | 152,250 |
| 9 | 2035-11-24 | 498,067 | 51,665 | 549,732 | 55% | 302,352 | 104,449 | 36% | 197,903 | 10,995 | 3,754 | 21% | 153,378 |
| 10 | 2036-11-24 | 515,499 | 53,473 | 568,972 | 55% | 312,935 | 108,105 | 36% | 204,830 | 11,379 | 3,922 | 21% | 158,717 |

### Owner cash flow

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,482 | 16,668 | 22,698 | 20,000 | 52,884 | 11,717 | 168,849 | 0.91 | 154,454 |
| 2 | 6,836 | 17,090 | 5,668 | 30,000 | 45,922 | 10,174 | 127,107 | 0.84 | 106,358 |
| 3 | 7,775 | 16,413 | (3,243) | 20,000 | 25,396 | 5,627 | 128,475 | 0.77 | 98,337 |
| 4 | 8,527 | 15,708 | (5,267) | 11,220 | 13,134 | 2,910 | 134,584 | 0.70 | 94,231 |
| 5 | 9,416 | 15,536 | (306) | 10,358 | 16,172 | 3,583 | 133,704 | 0.64 | 85,634 |
| 6 | 9,835 | 15,736 | (935) | 9,835 | 14,802 | 3,279 | 137,368 | 0.59 | 80,480 |
| 7 | 10,227 | 15,852 | (1,589) | 9,204 | 13,240 | 2,933 | 140,447 | 0.54 | 75,269 |
| 8 | 10,614 | 15,920 | (2,020) | 7,960 | 11,247 | 2,492 | 143,494 | 0.49 | 70,346 |
| 9 | 10,995 | 16,492 | 3,049 | 6,597 | 15,143 | 3,355 | 141,590 | 0.45 | 63,494 |
| 10 | 11,379 | 17,069 | 3,078 | 5,690 | 14,458 | 3,203 | 147,463 | 0.41 | 60,490 |

### Operating balance sheet

| P | Receivables | Inventory | Long-lived assets | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 87,970 | 46,300 | 110,183 | 264,083 | 65,090 | 44,088 | 154,905 | 0 |
| 2 | 89,723 | 51,270 | 150,437 | 310,702 | 65,788 | 54,262 | 190,653 | 0 |
| 3 | 86,386 | 47,512 | 179,076 | 332,294 | 61,983 | 59,888 | 210,422 | 0 |
| 4 | 83,026 | 44,879 | 197,476 | 344,870 | 61,425 | 62,798 | 220,646 | 0 |
| 5 | 82,390 | 42,372 | 213,954 | 358,425 | 58,808 | 66,381 | 233,235 | 0 |
| 6 | 83,600 | 41,800 | 229,691 | 375,008 | 60,590 | 69,661 | 244,758 | 0 |
| 7 | 84,372 | 40,907 | 244,520 | 389,912 | 62,254 | 72,594 | 255,064 | 0 |
| 8 | 84,908 | 39,801 | 257,786 | 402,802 | 63,898 | 75,086 | 263,819 | 0 |
| 9 | 87,957 | 38,481 | 269,881 | 416,816 | 62,769 | 78,441 | 275,607 | 0 |
| 10 | 91,036 | 39,828 | 281,260 | 432,813 | 64,308 | 81,644 | 286,862 | 0 |

Period-11 NOPAT is `$167,479 million`. `R=15%` requires 23.33% reinvestment. Period-11 owner cash flow is `$133,834 million`; terminal value is `$2,299,551 million`, PV `$943,293 million`.

PV of periods 1–10 is `$889,094 million`; recovered excess assets are `$124,324 million`. Equity value is `$1,956,711 million`, or **$80.90 per share**, unfloored and floored.

## O6 — Commitment restructuring

This is valued as a creditor recovery rather than a going concern. The 20% activation of gross commitments and guarantees is a middle-case restructuring judgment, not an assertion that all disclosed maximum exposure is a liability.

### Recovery waterfall

| Item | Carrying/exposure amount | Recovery or activation | Recovery/claim |
|---|---:|---:|---:|
| Cash and marketable debt securities | 53,512 | 100% | 53,512 |
| Public equity securities | 48,888 | 50% | 24,444 |
| Non-marketable securities | 65,528 | 10% | 6,553 |
| Accounts receivable | 81,033 | 50% | 40,517 |
| Inventory | 39,724 | 25% | 9,931 |
| Long-lived operating assets | 79,997 | 20% | 15,999 |
| **Total asset recovery** |  |  | **150,956** |
| Existing operating liabilities |  |  | (73,151) |
| Existing debt |  |  | (32,371) |
| 20% of `$668,000 million` commitments/guarantees | 668,000 | 20% | (133,600) |
| Restructuring costs |  | J | (10,000) |
| **Unfloored common equity** |  |  | **(98,166)** |
| **Unfloored per share** |  |  | **$(4.06)** |
| **Floored common value per share** |  |  | **$0.00** |

## Material assumptions

| Assumption | Value and outcomes | Evidence and classification |
|---|---|---|
| Period-1 bridge | All outcomes use `$92,857 million` for the remaining ten weeks of Q4 FY2027. Following-42-week revenue is O1 `$467,143m`, O2 `$438,143m`, O3 `$389,143m`, O4 `$316,143m`, O5 `$370,143m`. | Q4 guidance is `$130bn ±3%`, 71–72% gross margin, `$11bn` GAAP operating expense, with no China Data Center compute assumed. `S/D/J`. [NVIDIA Q3 FY2027 CFO Commentary, Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) |
| Segment growth after P1 | Compute growth P2–P10: O1 `20,16,13,10,8,7,6,5,4.5%`; O2 `12,9,7,6,5,4.5,4,3.8,3.5%`; O3 `−8,−3,1,3,4,4,3.8,3.6,3.5%`; O4 `−35,−15,10,8,7,6,5,4.5,3.5%`; O5 `−8,1,4,5,4.5,4,3.8,3.6,3.5%`. Graphics paths are respectively `8,7,6,5,4.5,4,4,3.5,3.5%`; `6,5,5,4.5,4,4,3.7,3.5,3.5%`; `2,2,3,3.5,3.5,3.5,3.5,3.5,3.5%`; `−20,−5,5,5,4,4,3.5,3.5,3.5%`; and `−5,2,3,4,4,3.8,3.6,3.5,3.5%`. | `J`, translating the weigh-stage causes. Current evidence supports both NVIDIA demand and custom substitution: [NVIDIA Q3 platform results](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm), [Microsoft 2026 Annual Report](https://www.microsoft.com/investor/reports/ar26/), [Amazon shareholder letter, item 4](https://www.sec.gov/Archives/edgar/data/1018724/000110465926041034/tm263815d3_ex99-1.htm), [Alphabet Q3 2026 earnings call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx), and [AMD Q3 2026 Form 10-Q, Note 13/MD&A](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Gross-margin paths | O1 `72→60%`; O2 `70,66,62,59,57,55,54,53,52,52%`; O3 `68,60,55,51,48,46,45,44,43,43%`; O4 `62,40,45,50,53,55,56,57,57,57%`; O5 `68,62,59,57,56,55,55,55,55,55%`. | `J`. Q3 actual was 74.8%; Q4 guide is 71–72%. Historical/current mix and export charges show margins can move materially. [NVIDIA Q3 commentary, Gross Margin and Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm); [AMD Q3 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Operating-margin paths | O1 `62,60,58,56,54,52,50,48,46,45%`; O2 `59,54,49,45,41,38,35,33,31,30%`; O3 `55,45,37,31,27,23,21,19,18,17%`; O4 `40,5,12,22,27,30,31,32,33,33%`; O5 `55,47,43,41,40,39,38,37,36,36%`. | `J`. FY2026 Compute & Networking segment margin was 67.26%, Graphics 40.77%, before unallocated costs. AMD’s Q3 2026 Data Center margin was 33.72% and consolidated margin 21.17%, both `D`. [NVIDIA FY2026 Form 10-K, Note 17, pp. 77–78](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [AMD Form 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| SBC | Shown at 1.5–3.0% of revenue depending on outcome and period, included in operating expense, never added back. | TTM SBC was `$7,675m`; FY2026 SBC was `$6,386m`. `S/J`. [NVIDIA FY2026 Form 10-K, cash-flow statement and Note 3](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm). |
| Tax | `17,18,19,20,21,21,21,21,21,21%` in P1–P10; no NOL is generated in the modeled going concerns. | Q3 GAAP tax was 17.4%, FY2027 guidance 16–18%, FY2026 effective tax 15.1%, and the U.S. statutory rate is 21%. The fade to 21% is `J`. [NVIDIA Q3 commentary, Income Tax and Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm); [FY2026 Form 10-K, MD&A and Note 13](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm). |
| Capex ratios | O1 `3.5,3.5,3.4,3.3,3.2,3.1,3,3,3,3%`; O2 `3.4,3.3,3.2,3,2.9,2.8,2.7,2.6,2.5,2.5%`; O3 `3.2,3,2.8,2.6,2.4,2.2,2.1,2,2,2%`; O4 `4,5,4,3,2.8,2.6,2.5,2.5,2.5,2.5%`; O5 `3.6,4,3.8,3.5,3.3,3.2,3.1,3,3,3%`. | `J`, anchored to TTM cash capex/purchased intangibles of `$10,291m`, 2.84% of revenue, and management’s substantial infrastructure commitments. [NVIDIA FY2026 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [Q3 commentary, Commitments](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm). |
| D&A ratios | O1/O2 `1.3→2%`; O3 `1.3→2%`; O4 `1.5,2,2.5,2.5,2.4,2.3,2.2,2.1,2,2%`; O5 `1.4,1.6,1.8,1.9,2,2,2,2,2,2%`. | `J`, anchored to TTM D&A of `$4,190m`, 1.16% of revenue, and asset lives of two to seven years for equipment/compute hardware/software. [NVIDIA FY2026 Form 10-K, Note 1 and Note 4](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm). |
| Net working-capital ratios | O1 `18,17.5,17,16.5,16,15.5,15,14.5,13.5,13%`; O2 `18,18,17.5,17,16.5,16,15.5,15,15,15%`; O3 `18,19,18,17,16,15,14.5,14,14,14%`; O4 `23,28,25,22,19,17,16,15,15,15%`; O5 `20,23,22,20,19,18,17,16,16,16%`. | `J`. Opening current operating working capital is `$69,902m`, 19.32% of TTM revenue. Q3 DSO was 64 days; extended terms can reach one year for some investment-grade builds. [NVIDIA Q3 commentary, Balance Sheet and Cash Flow](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm); [Q2 FY2027 Form 10-Q, revenue-recognition policy and liquidity](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm). |
| Other reinvestment | O1: `$25bn`, then `3.5,3.2,3,2.8,2.5,2.2,2,1.8,1.5%` of revenue. O2: `$20bn`, then `3,2.8,2.5,2.2,2,1.8,1.5,1.2,1%`. O3: `$15bn`, then `2.5,2,1.5,1.2,1,0.8,0.6,0.5,0.5%`. O4: `$20bn,$60bn,$30bn`, then `2,1.5,1.2,1,0.8,0.6,0.5%`. O5: `$20bn,$30bn,$20bn`, then `2.5,2.2,2,1.8,1.5,1.2,1%`. | `J`, covering acquisitions, purchased intangibles, ecosystem support and cash settlements. NVIDIA disclosed `$20bn` of equity commitments, `$32bn` of contingent neocloud commitments, and the pending `$11.9bn` Hugging Face acquisition. [NVIDIA Q3 commentary, Commitments](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm); [Hugging Face 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm). |
| Operating balance sheet | Opening assets `$219,260m`, operating liabilities `$73,151m`, invested capital `$146,109m`. Long-lived assets roll as opening assets plus capex and other reinvestment less D&A. Long-term operating liabilities remain `$18,790m`; current liabilities are the plug needed to produce the stated working-capital ratio. | Latest balance-sheet amounts are `S`; aggregation and roll are `D/J`. [NVIDIA Q3 Supplemental Financial Information, balance sheet pp. 1–2](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm). |
| Liability classification | Notes are financing. Operating leases, A/P, accruals, deferred revenue and tax liabilities are operating. Guarantees are contingent rather than debt until called. Supplier commitments are operating and reflected through cost, capex or other reinvestment. No separately material pension, deposit funding or warehouse financing was disclosed. | `S/J`. [NVIDIA Q2 Form 10-Q, Notes 9–10](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm); [Q3 commentary, Guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm). |
| Debt and borrowing | Opening debt `$32,371m`; `L=32,371/146,109=22.1554%`. Interest is 5% on opening debt each period. O1/O2/O3/O5 borrow `L×net investment`; O4 borrows zero. Existing debt is refinanced. | Debt and coupons of 1.55–5.625% are sourced; 5% refinancing cost and outcome availability are `J`. [NVIDIA Q2 Form 10-Q, Note 9, lines 775–807](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm). |
| Minimum cash and excess assets | Minimum operating cash `$15bn`, `J`. Safe excess assets are `$38,512m`; risky public/private securities are `$114,416m`; total `$152,928m`. Risky-security recovery is O1 100%, O2 95%, O3 75%, O4 40%, O5 75%. | Balance-sheet values are `S`; minimum cash and recovery rates are `J`. Non-marketable securities are not continuously marked to fair value, and Q3 included a `$1.8bn` impairment. [NVIDIA Q3 supplemental, balance sheet and securities notes](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm). |
| Terminal growth | `g=3.5%` for every outcome. | `J`, below the midpoint of CBO’s 2.7–5.1% two-thirds range for average annual nominal GDP growth through 2036. [CBO, Budget and Economic Outlook: 2026–2036, Figure 2-8](https://www.cbo.gov/publication/62105). |
| Return on new capital | O1 `20.53%`; O2/O5 `15%`; O3/O4 `r=9.32%`. | O1 uses Damodaran’s January 2026 normalized semiconductor ROIC of 20.53%. O2/O5 use a lower `J` return because their moats protect only part of the business. No-moat outcomes must use `r`. [Damodaran, Return on Capital by Sector](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html). |
| Historical ROIC | TTM endpoint ROIC `=239,090×(1−17%)/146,109=135.82%`. | `D`; this uses endpoint rather than average capital and therefore overstates a conventional average-capital ROIC during rapid growth. It is shown as context, not a terminal assumption. |
| O6 recovery | Asset recoveries of `$150,956m`; 20% activation of `$668bn` gross commitments/guarantees, or `$133,600m`; `$10bn` restructuring costs; unfloored common equity `−$98,166m`. | Exposures are `S`; recoveries and activation are `J`. NVIDIA disclosed `$518bn` contractual commitments, `$32bn` additional contingent commitments, and `$118bn` maximum guarantees, with no guarantee payments to date. [NVIDIA Q3 CFO Commentary, Commitments and Guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm). |

## Limitations and evidence disagreements

- The Q3 FY2027 Form 10-Q was not filed by the valuation date. The latest balance sheet and cash-flow data are unaudited SEC-furnished supplemental information.
- NVIDIA discloses neither accelerators shipped nor ASPs, bill-of-material costs, utilization, software revenue, customer returns, or revenue attributable to supported counterparties. Segment revenue therefore cannot be built from physical units and price.
- Strong current growth and cash flow conflict with the scale of customer support, extended terms, commitments and guarantees. The model places that disagreement in separate outcomes and recovery assumptions rather than alleging unsupported revenue recognition.
- Portability evidence from [PyTorch compiler and backend documentation](https://docs.pytorch.org/docs/stable/torch.compiler.html) supports O3’s possibility but does not establish production performance or cost parity.
- The O4 commitment cash outflows are much smaller than maximum exposure and materially larger than ordinary reinvestment. Counterparty performance, collateral, lease reassignment and guarantee activation are not disclosed sufficiently to estimate them precisely.
- The `$15bn` minimum cash balance and risky-security recovery rates are judgments. The financial investments are closely connected to the AI ecosystem and cannot safely be treated as riskless cash.
- Long-term operating liabilities are held constant to keep the operating balance-sheet reconciliation transparent. Actual leases, deferred revenue and tax liabilities will vary.
- Cash tax and book tax are treated alike. NVIDIA has credits and deferred tax assets, but their outcome-specific utilization cannot be established.
- Share repurchases, SBC issuance and potential acquisition shares are ignored because the stage rule requires the diluted share count to remain constant.
- The terminal margin and return benchmarks are broad sector/peer references, not identical business models. Terminal values remain highly sensitive to those persistence judgments.
- No stock price, analyst target, estimate or consensus forecast was used.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 45% | January 2026 U.S. semiconductor after-tax operating margin 34.66%; NVIDIA’s margin is judged higher because its software/networking stack remains differentiated | Structural CUDA customer captivity and full-stack know-how | 20.53% | Damodaran January 2026 normalized U.S. semiconductor ROIC, 20.53% |
| O2 | 30% | AMD Q3 2026 Data Center operating margin 33.72%, derived from `$2,882m/$8,546m` | CUDA for heterogeneous and merchant workloads, not closed custom workloads | 15.00% | Judgment below the 20.53% normalized semiconductor benchmark |
| O3 | 17% | AMD Q3 2026 consolidated margin 21.17%, derived from `$2,832m/$13,377m` | None company-wide | 9.32% | None; set equal to `r` |
| O4 | 33% | AMD Q3 2026 Data Center margin 33.72%; a smaller recovered NVIDIA platform is judged capable of comparable economics | None credited; CUDA survival is insufficiently certain after the reset | 9.32% | None; set equal to `r` |
| O5 | 36% | AMD Q3 2026 Data Center margin 33.72%, with a modest premium for NVIDIA in permitted markets | CUDA/full stack in permitted markets; globally weakened | 15.00% | Judgment below the 20.53% normalized semiconductor benchmark |

## Sensitivities

“Ratios held” keeps operating margin, capex, D&A and working-capital ratios at P1 for O1/O2/O3/O5 and at the post-reset P3 level for O4. No-borrowing keeps existing debt refinanced but sets all incremental and terminal borrowing to zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $254.01 | $182.07 | $205.58 | $270.10 |
| O2 | $131.56 | $99.06 | $108.53 | $185.26 |
| O3 | $54.09 | $45.38 | $47.04 | $105.44 |
| O4 | $37.14 | $29.00 | $32.61 | $10.84 |
| O5 | $95.18 | $70.75 | $77.75 | $113.60 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform standard | 35% | $211.91 |
| O2 | Workload bifurcation | 30% | $112.61 |
| O3 | Open-stack displacement | 15% | $49.20 |
| O4 | Capital-cycle reset | 10% | $32.61 |
| O5 | Regulatory fragmentation | 9% | $80.90 |
| O6 | Commitment restructuring | 1% | $0.00 |
| **Total / probability-weighted fair value** |  | **100%** | **$125.87** |