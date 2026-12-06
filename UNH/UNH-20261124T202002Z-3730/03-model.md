# UnitedHealth Group — Model Stage

**Constants:** `r = 9.32% [D] = 4.91% [S]` nominal 10-year Treasury par yield on 24 November 2026 ([U.S. Treasury, Daily Treasury Rates, 11/24/2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41% [S]` implied U.S. equity premium on 1 November 2026, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `24 November 2026`; diluted shares `902 million [J]`; excess assets `$0 [J]`; debt share `L = 41.651350% [D]`; terminal growth `g = 4.04% [D]`; units are USD millions except per-share amounts. Sources retrieved 24 November 2026.

`[S]` means sourced, `[D]` derived from sourced or judgmental inputs, and `[J]` judgment. Forecast figures are `[D/J]`.

The calculations are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261124T202002Z-3730/workings/03-model-dcf.ps1). It uses decimal arithmetic, validates a known 1.10 × 1.10 calculation, builds discount factors through repeated multiplication, verifies probabilities sum to one and asserts a balanced operating balance sheet in every period.

## Outcome schedules

P1 ends 24 November 2027 and P10 ends 24 November 2036. P1 approximates the stub as one-twelfth of FY2026 plus eleven-twelfths of FY2027. Subsequent periods are annual.

### Starting FY2026 bridge

Q4 revenue is held at Q3’s run rate. Q4 operating income is reduced to $3.600 billion, versus $6.563 billion in Q3, for claims seasonality and to reconcile with management’s reported common-income guidance.

| FY2026 bridge | Revenue | Operating income |
|---|---:|---:|
| UnitedHealthcare | 344,942 | 13,467 |
| Optum Health | 93,401 | 3,366 |
| Optum Insight | 21,475 | 4,611 |
| Optum Rx | 153,882 | 5,700 |
| Eliminations | (164,559) | — |
| Consolidated | 449,141 | 27,144 |

The bridge deducts $3,840 interest, $279 modeled non-operating loss, tax at 19.60% and $770 attributable to noncontrolling interests, producing $17,742 common net income. That is close to and above management’s “greater than $17,650 million” 2026 floor. The source is the [SEC Q3 2026 earnings release, pp. 9–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/earningsrelease3q26unh.htm), especially the operations, segment and guidance-reconciliation schedules.

### ID 1 — Integrated Recovery

Risk-member contraction ends, underwriting and care delivery recover, external Optum demand holds, and the vertical/data moats remain economically productive.

| Operations | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| UHC revenue | 360,752 | 382,397 | 405,341 | 427,635 | 449,016 | 470,569 | 492,215 | 513,873 | 535,455 | 557,088 |
| Optum Health revenue | 99,394 | 107,346 | 114,860 | 121,752 | 128,448 | 134,870 | 141,209 | 147,422 | 153,614 | 159,820 |
| Optum Insight revenue | 23,050 | 25,124 | 27,134 | 29,034 | 30,776 | 32,468 | 34,092 | 35,694 | 37,229 | 38,733 |
| Optum Rx revenue | 162,346 | 172,086 | 181,551 | 190,992 | 200,541 | 209,967 | 219,415 | 228,850 | 238,233 | 247,857 |
| Eliminations | (173,097) | (184,201) | (195,445) | (206,312) | (216,869) | (227,351) | (237,824) | (248,257) | (258,632) | (269,080) |
| Consolidated revenue | 472,444 | 502,752 | 533,441 | 563,100 | 591,913 | 620,523 | 649,107 | 677,582 | 705,900 | 734,418 |
| Operating income | 31,419 | 37,242 | 43,325 | 45,367 | 46,985 | 48,441 | 50,165 | 52,049 | 53,921 | 55,852 |
| Operating margin | 6.65% | 7.41% | 8.12% | 8.06% | 7.94% | 7.81% | 7.73% | 7.68% | 7.64% | 7.60% |
| Interest | 3,738 | 3,766 | 3,773 | 3,786 | 3,799 | 3,815 | 3,832 | 3,851 | 3,871 | 3,892 |
| Tax | 5,536 | 6,695 | 7,910 | 8,316 | 8,637 | 8,925 | 9,267 | 9,640 | 10,010 | 10,392 |
| NCI earnings | 803 | 855 | 907 | 957 | 1,006 | 1,055 | 1,103 | 1,152 | 1,200 | 1,249 |
| Net income to common | 21,341 | 25,926 | 30,735 | 32,307 | 33,542 | 34,646 | 35,963 | 37,406 | 38,840 | 40,319 |
| SBC expense, memo | 1,071 | 1,139 | 1,209 | 1,276 | 1,341 | 1,406 | 1,471 | 1,536 | 1,600 | 1,664 |

SBC is contained in operating expense and is not added back.

| Owner cash flow | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Net income to common | 21,341 | 25,926 | 30,735 | 32,307 | 33,542 | 34,646 | 35,963 | 37,406 | 38,840 | 40,319 |
| D&A | 4,488 | 4,726 | 4,961 | 5,181 | 5,327 | 5,461 | 5,582 | 5,692 | 5,788 | 5,875 |
| Capex | (3,874) | (4,273) | (4,534) | (4,730) | (4,913) | (5,026) | (5,193) | (5,285) | (5,365) | (5,508) |
| Working-capital investment | 1,181 | 1,006 | 800 | 732 | 592 | 496 | 389 | 271 | 141 | — |
| Other reinvestment | (3,154) | (1,760) | (1,867) | (1,802) | (1,776) | (1,737) | (1,688) | (1,626) | (1,553) | (1,469) |
| Net investment | 1,358 | 302 | 640 | 619 | 769 | 807 | 909 | 949 | 988 | 1,102 |
| Net borrowing | 566 | 126 | 267 | 258 | 321 | 336 | 379 | 395 | 412 | 459 |
| Owner cash flow | 20,549 | 25,750 | 30,361 | 31,946 | 33,093 | 34,175 | 35,433 | 36,853 | 38,263 | 39,677 |
| Present value | 18,797 | 21,546 | 23,239 | 22,368 | 21,195 | 20,022 | 18,989 | 18,066 | 17,159 | 16,276 |
| Closing debt | 74,897 | 75,022 | 75,289 | 75,547 | 75,867 | 76,203 | 76,582 | 76,977 | 77,389 | 77,848 |

| Operating balance-sheet checkpoint | P1 | P5 | P10 |
|---|---:|---:|---:|
| Operating assets | 321,109 | 359,169 | 406,541 |
| Operating liabilities | 141,291 | 177,020 | 219,638 |
| Financing debt | 74,897 | 75,867 | 77,848 |
| Owners’ invested capital | 104,922 | 106,281 | 109,055 |
| Balance check | 0 | 0 | 0 |

Period 11 has revenue of $764,088, operating income of $58,108, NOPAT of $46,486 and common net income of $42,056. With `R = 10.7241%`, 37.6723% of NOPAT is reinvested: net investment is $17,512, net borrowing $7,294 and owner cash flow $31,837. Terminal value is $602,979; explicit-period PV is $197,658 and terminal PV $247,346. Equity value is $445,004, or **$493.35 per share**. The unfloored value is also $493.35.

### ID 2 — Regulated Utility

Core insurance and services remain viable, but MA, quality, PBM and purchaser rules make pricing more transparent and returns more contestable.

| Operations | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| UHC revenue | 357,590 | 371,893 | 386,769 | 401,466 | 416,722 | 432,974 | 450,293 | 468,305 | 487,225 | 506,908 |
| Optum Health revenue | 95,970 | 99,328 | 103,302 | 107,434 | 111,731 | 116,200 | 120,848 | 125,682 | 130,760 | 136,042 |
| Optum Insight revenue | 22,459 | 23,695 | 24,879 | 25,999 | 27,091 | 28,174 | 29,301 | 30,473 | 31,705 | 32,985 |
| Optum Rx revenue | 158,819 | 164,378 | 170,131 | 176,086 | 182,425 | 189,357 | 196,931 | 204,808 | 213,082 | 221,691 |
| Eliminations | (170,227) | (176,785) | (183,699) | (190,645) | (197,881) | (205,586) | (213,810) | (222,362) | (231,346) | (240,692) |
| Consolidated revenue | 464,611 | 482,509 | 501,382 | 520,339 | 540,088 | 561,119 | 583,564 | 606,907 | 631,426 | 656,935 |
| Operating income | 28,507 | 29,429 | 29,695 | 30,312 | 30,925 | 31,558 | 32,475 | 33,508 | 34,862 | 36,270 |
| Operating margin | 6.14% | 6.10% | 5.92% | 5.83% | 5.73% | 5.62% | 5.56% | 5.52% | 5.52% | 5.52% |
| Interest | 3,924 | 3,987 | 4,021 | 4,060 | 4,097 | 4,131 | 4,162 | 4,190 | 4,215 | 4,238 |
| Tax | 4,917 | 5,088 | 5,135 | 5,250 | 5,366 | 5,485 | 5,663 | 5,864 | 6,129 | 6,406 |
| NCI earnings | 790 | 820 | 852 | 885 | 918 | 954 | 992 | 1,032 | 1,073 | 1,117 |
| Net income to common | 18,877 | 19,533 | 19,687 | 20,117 | 20,545 | 20,987 | 21,658 | 22,423 | 23,444 | 24,509 |
| SBC expense, memo | 1,053 | 1,093 | 1,136 | 1,179 | 1,224 | 1,272 | 1,322 | 1,375 | 1,431 | 1,489 |

| Owner cash flow | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Net income to common | 18,877 | 19,533 | 19,687 | 20,117 | 20,545 | 20,987 | 21,658 | 22,423 | 23,444 | 24,509 |
| D&A | 4,414 | 4,487 | 4,512 | 4,579 | 4,645 | 4,770 | 4,902 | 5,037 | 5,178 | 5,255 |
| Capex | (4,181) | (4,343) | (4,512) | (4,579) | (4,645) | (4,713) | (4,785) | (4,855) | (4,925) | (4,927) |
| Working-capital investment | (465) | (483) | (501) | (468) | (432) | (393) | (350) | (303) | (253) | (197) |
| Other reinvestment | (2,662) | (1,206) | (1,253) | (1,197) | (1,134) | (1,066) | (1,050) | (1,032) | (1,010) | (985) |
| Net investment | 2,894 | 1,544 | 1,755 | 1,665 | 1,566 | 1,403 | 1,284 | 1,153 | 1,010 | 854 |
| Net borrowing | 1,205 | 643 | 731 | 694 | 652 | 584 | 535 | 480 | 421 | 356 |
| Owner cash flow | 17,188 | 18,632 | 18,663 | 19,146 | 19,631 | 20,169 | 20,909 | 21,750 | 22,854 | 24,011 |
| Present value | 15,723 | 15,590 | 14,285 | 13,405 | 12,573 | 11,816 | 11,206 | 10,662 | 10,249 | 9,849 |
| Closing debt | 75,536 | 76,179 | 76,910 | 77,604 | 78,256 | 78,841 | 79,375 | 79,856 | 80,276 | 80,632 |

| Operating balance-sheet checkpoint | P1 | P5 | P10 |
|---|---:|---:|---:|
| Operating assets | 320,302 | 349,405 | 390,054 |
| Operating liabilities | 138,948 | 161,521 | 196,466 |
| Financing debt | 75,536 | 78,256 | 80,632 |
| Owners’ invested capital | 105,818 | 109,628 | 112,956 |
| Balance check | 0 | 0 | 0 |

Period 11 has revenue of $683,476, operating income of $37,735, NOPAT of $30,188 and common net income of $25,621. With `R = 10.00%`, 40.40% of NOPAT is reinvested: net investment is $12,196, net borrowing $5,080 and owner cash flow $18,505. Terminal value is $350,473; explicit-period PV is $125,359 and terminal PV $143,767. Equity value is $269,126, or **$298.37 per share**, also the unfloored value.

### ID 3 — Execution Relapse

Underwriting, reserve, care-delivery or control failures recur. Risk business contracts, financing becomes more expensive and working-capital demands reverse part of the recent cash release.

| Operations | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| UHC revenue | 335,456 | 335,456 | 342,165 | 352,430 | 364,765 | 378,626 | 393,771 | 409,522 | 426,067 | 443,280 |
| Optum Health revenue | 84,839 | 80,597 | 80,597 | 82,209 | 84,676 | 87,639 | 91,145 | 94,790 | 98,620 | 102,604 |
| Optum Insight revenue | 21,869 | 22,306 | 22,975 | 23,779 | 24,731 | 25,720 | 26,749 | 27,819 | 28,942 | 30,112 |
| Optum Rx revenue | 153,882 | 155,421 | 158,529 | 163,285 | 169,000 | 175,422 | 182,439 | 189,737 | 197,402 | 205,377 |
| Eliminations | (159,825) | (159,218) | (162,030) | (166,705) | (172,462) | (178,960) | (186,119) | (193,563) | (201,383) | (209,519) |
| Consolidated revenue | 436,221 | 434,563 | 442,237 | 454,999 | 470,710 | 488,447 | 507,985 | 528,304 | 549,648 | 571,854 |
| Operating income | 18,539 | 18,207 | 19,553 | 20,385 | 21,522 | 22,898 | 23,996 | 25,050 | 26,161 | 27,218 |
| Operating margin | 4.25% | 4.19% | 4.42% | 4.48% | 4.57% | 4.69% | 4.72% | 4.74% | 4.76% | 4.76% |
| Interest | 4,481 | 4,574 | 4,630 | 4,680 | 4,730 | 4,776 | 4,820 | 4,863 | 4,906 | 4,946 |
| Tax | 2,811 | 2,727 | 2,985 | 3,141 | 3,359 | 3,624 | 3,835 | 4,037 | 4,251 | 4,454 |
| NCI earnings | 742 | 739 | 752 | 773 | 800 | 830 | 864 | 898 | 934 | 972 |
| Net income to common | 10,504 | 10,168 | 11,186 | 11,790 | 12,634 | 13,667 | 14,477 | 15,252 | 16,070 | 16,846 |
| SBC expense, memo | 989 | 985 | 1,002 | 1,031 | 1,067 | 1,107 | 1,151 | 1,197 | 1,246 | 1,296 |

| Owner cash flow | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Net income to common | 10,504 | 10,168 | 11,186 | 11,790 | 12,634 | 13,667 | 14,477 | 15,252 | 16,070 | 16,846 |
| D&A | 4,144 | 4,041 | 3,980 | 4,004 | 4,048 | 4,103 | 4,165 | 4,226 | 4,287 | 4,289 |
| Capex | (3,708) | (3,694) | (3,759) | (3,776) | (3,766) | (3,810) | (3,861) | (3,909) | (3,957) | (4,003) |
| Working-capital investment | (2,181) | (2,173) | (1,769) | (1,729) | (1,647) | (1,563) | (1,524) | (1,479) | (1,374) | (1,144) |
| Other reinvestment | (1,936) | (435) | (442) | (455) | (471) | (488) | (508) | (528) | (550) | (572) |
| Net investment | 3,681 | 2,260 | 1,990 | 1,956 | 1,836 | 1,758 | 1,727 | 1,691 | 1,594 | 1,430 |
| Net borrowing | 1,533 | 941 | 829 | 815 | 765 | 732 | 719 | 704 | 664 | 595 |
| Owner cash flow | 8,357 | 8,850 | 10,025 | 10,648 | 11,563 | 12,641 | 13,470 | 14,265 | 15,140 | 16,012 |
| Present value | 7,644 | 7,405 | 7,673 | 7,456 | 7,406 | 7,406 | 7,219 | 6,993 | 6,789 | 6,568 |
| Closing debt | 75,864 | 76,805 | 77,634 | 78,449 | 79,214 | 79,946 | 80,666 | 81,370 | 82,034 | 82,629 |

| Operating balance-sheet checkpoint | P1 | P5 | P10 |
|---|---:|---:|---:|
| Operating assets | 312,599 | 330,956 | 369,404 |
| Operating liabilities | 130,458 | 140,772 | 171,021 |
| Financing debt | 75,864 | 79,214 | 82,629 |
| Owners’ invested capital | 106,277 | 110,969 | 115,754 |
| Balance check | 0 | 0 | 0 |

Period 11 has revenue of $594,957, operating income of $28,318, NOPAT of $22,654 and common net income of $17,657. There is no terminal moat capable of sustaining superior returns, so `R = r = 9.32%`; 43.3476% of NOPAT is reinvested. Net investment is $9,820, net borrowing $4,090 and owner cash flow $11,928. Terminal value is $225,902; explicit-period PV is $72,559 and terminal PV $92,667. Equity value is $165,226, or **$183.18 per share**, also the unfloored value.

### ID 4 — Structural Separation

The current shareholders retain the economic value of the separated units, but integration benefits end and systems, capital and contracts must be disentangled. Intercompany revenue remains eliminated in this aggregate schedule so payments between the separated units are not mistaken for incremental owner value.

| Operations | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| UHC revenue | 344,942 | 348,391 | 358,843 | 371,403 | 385,516 | 400,937 | 416,974 | 433,653 | 451,173 | 469,400 |
| Optum Health revenue | 89,120 | 87,338 | 89,084 | 91,757 | 94,969 | 98,767 | 102,718 | 106,827 | 111,142 | 115,633 |
| Optum Insight revenue | 22,262 | 23,376 | 24,544 | 25,649 | 26,726 | 27,795 | 28,907 | 30,063 | 31,278 | 32,541 |
| Optum Rx revenue | 149,650 | 149,650 | 152,643 | 157,223 | 162,725 | 168,909 | 175,665 | 182,692 | 190,073 | 197,752 |
| Eliminations | (162,488) | (163,233) | (167,620) | (173,228) | (179,638) | (186,736) | (194,206) | (201,974) | (210,134) | (218,623) |
| Consolidated revenue | 443,487 | 445,522 | 457,495 | 472,803 | 490,298 | 509,671 | 530,058 | 551,261 | 573,531 | 596,702 |
| Operating income | 24,579 | 24,816 | 26,046 | 27,196 | 28,491 | 29,953 | 31,151 | 32,397 | 33,706 | 35,068 |
| Operating margin | 5.54% | 5.57% | 5.69% | 5.75% | 5.81% | 5.88% | 5.88% | 5.88% | 5.88% | 5.88% |
| Interest | 4,110 | 4,349 | 4,507 | 4,605 | 4,673 | 4,723 | 4,764 | 4,800 | 4,834 | 4,866 |
| Tax | 4,094 | 4,094 | 4,308 | 4,518 | 4,764 | 5,046 | 5,278 | 5,519 | 5,774 | 6,040 |
| NCI earnings | 754 | 757 | 778 | 804 | 834 | 866 | 901 | 937 | 975 | 1,014 |
| Net income to common | 15,622 | 15,617 | 16,453 | 17,269 | 18,221 | 19,318 | 20,209 | 21,140 | 22,122 | 23,147 |
| SBC expense, memo | 1,005 | 1,010 | 1,037 | 1,071 | 1,111 | 1,155 | 1,201 | 1,249 | 1,300 | 1,352 |

| Owner cash flow | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Net income to common | 15,622 | 15,617 | 16,453 | 17,269 | 18,221 | 19,318 | 20,209 | 21,140 | 22,122 | 23,147 |
| D&A | 4,213 | 4,143 | 4,117 | 4,161 | 4,217 | 4,332 | 4,452 | 4,575 | 4,703 | 4,774 |
| Capex | (5,322) | (4,901) | (4,575) | (4,492) | (4,413) | (4,332) | (4,346) | (4,410) | (4,474) | (4,475) |
| Working-capital investment | (3,326) | (2,673) | (1,830) | (1,655) | (1,471) | (1,274) | (1,166) | (1,103) | (1,032) | (895) |
| Other reinvestment | (5,943) | (3,446) | (1,957) | (973) | (490) | (510) | (530) | (551) | (574) | (597) |
| Net investment | 10,378 | 6,876 | 4,245 | 2,959 | 2,157 | 1,784 | 1,590 | 1,488 | 1,376 | 1,193 |
| Net borrowing | 4,323 | 2,864 | 1,768 | 1,232 | 899 | 743 | 662 | 620 | 573 | 497 |
| Owner cash flow | 9,566 | 11,605 | 13,977 | 15,543 | 16,962 | 18,277 | 19,281 | 20,272 | 21,319 | 22,451 |
| Present value | 8,751 | 9,710 | 10,698 | 10,883 | 10,864 | 10,708 | 10,333 | 9,938 | 9,560 | 9,209 |
| Closing debt | 78,654 | 81,518 | 83,286 | 84,518 | 85,417 | 86,160 | 86,822 | 87,442 | 88,015 | 88,512 |

| Operating balance-sheet checkpoint | P1 | P5 | P10 |
|---|---:|---:|---:|
| Operating assets | 321,470 | 351,706 | 390,960 |
| Operating liabilities | 132,631 | 146,630 | 178,452 |
| Financing debt | 78,654 | 85,417 | 88,512 |
| Owners’ invested capital | 110,185 | 119,659 | 123,995 |
| Balance check | 0 | 0 | 0 |

Period 11 has revenue of $620,809, operating income of $36,485, NOPAT of $29,188 and common net income of $24,217. With `R = 10.00%`, 40.40% of NOPAT is reinvested: net investment is $11,792, net borrowing $4,911 and owner cash flow $17,337. Terminal value is $328,351; explicit-period PV is $100,654 and terminal PV $134,692. Equity value is $235,347, or **$260.92 per share**, also the unfloored value.

## Material assumptions and evidence

All sources below were retrieved 24 November 2026.

- **F25:** SEC, [UnitedHealth Group 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), financial statements pp. 42–45 and Notes 5, 8, 10 and 15.
- **Q326:** SEC, [UnitedHealth Group Form 10-Q for the quarter ended 30 September 2026](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm), balance sheet p. 1, operations p. 2, cash flows p. 6, Notes 4, 7 and 9 and MD&A pp. 17–23.
- **E326:** SEC Exhibit 99.1, [UnitedHealth Group third-quarter 2026 results](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/earningsrelease3q26unh.htm), pp. 3–16.
- **CMS rules:** CMS, [CRUSH proposed-rule fact sheet](https://www.cms.gov/newsroom/fact-sheets/comprehensive-regulations-uncover-suspicious-healthcare-crush-proposed-rule-cms-6098-p), “Medicare Advantage and Part D Program Integrity” and “RADV Program Reforms”; [Contract Year 2028 proposed-rule fact sheet](https://www.cms.gov/newsroom/fact-sheets/contract-year-2028-policy-technical-changes-medicare-advantage-program-medicare-prescription-drug), Star-rating provisions; and [PBM transparency proposal](https://www.cms.gov/newsroom/press-releases/cms-proposes-reforms-strengthen-transparency-affordability-medicare-advantage-part-d), compensation, cost-performance and fair-market-value reporting sections.
- **Structural sources:** GPO, [S.4509, Patients Before Monopolies Act](https://www.govinfo.gov/app/details/BILLS-119s4509is), ownership prohibition; GPO, [S.3822, Break Up Big Medicine Act](https://www.govinfo.gov/app/details/BILLS-119s3822is), insurer/PBM/provider ownership provisions; and CVS Health, [planned separation announcement](https://www.cvshealth.com/news/company-news/cvs-health-announces-intent-to-create-two-distinct-leaders-in-healthcare.html), structure and transaction sections.
- **Macro:** Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1, longer-run real GDP and PCE inflation rows.

| Assumption | Value and outcomes | Evidence and classification |
|---|---|---|
| P1 construction | One-twelfth FY2026 plus eleven-twelfths FY2027; all outcomes. | Calendar approximation `[J]`. FY2026 uses 9M actuals plus a Q4 bridge. E326 pp. 9–16 is `[S]`; the Q4 revenue run rate and seasonal operating-income reduction are `[J]`. |
| FY2027 segment growth | ID1: UHC 5%, Health 7%, Insight 8%, Rx 6%. ID2: 4%, 3%, 5%, 3.5%. ID3: −3%, −10%, 2%, 0%. ID4: 0%, −5%, 4%, −3%. All reach 4.04% in P10. | `[J]`, constrained by E326’s membership, segment revenue, scripts and patient disclosures and by the weigh-stage causes. ID2 reflects CMS rules; ID4 reflects the proposed ownership changes. |
| Segment-margin path | ID1 P1/P3/P10 input margins: UHC 4.5%/5.5%/5.5%; Health 4.0%/6.0%/5.5%; Insight 21.5%/22.0%/20.0%; Rx 4.0%/4.5%/3.5%. ID2: 4.2%/4.3%/4.3%; 3.5%/3.7%/3.5%; 20.5%/18.0%/16.0%; 3.5%/2.8%/2.0%. ID3: 3.0%/3.2%/3.5%; −1.0%/1.0%/2.0%; 18.0%/16.0%/15.0%; 3.0%/2.6%/2.5%. ID4: 3.8%/4.2%/4.5%; 2.5%/2.7%/3.0%; 19.0%/17.5%/17.0%; 3.2%/2.8%/2.5%. | `[J]`, anchored to F25 segment history and E326 pp. 12–13. ID1 normalizes below the pre-crisis consolidated margin; ID2 reflects regulatory compression; ID3 remains near the 2025 stress result; ID4 includes lost vertical synergies. |
| Revenue eliminations | 26.8142% of gross segment revenue in every period and outcome. | `[D]` from the FY2026 segment bridge. Holding the ratio avoids creating value merely by changing whether a formerly affiliated transaction is legally intercompany. |
| Tax | 20.0% of positive pretax income in all outcomes; no tax benefit booked on losses. | `[J]` around the 9M2026 effective rate of 19.57% `[D]` from $4,004 tax on $20,455 pretax income in E326 p. 9. The statutory federal rate is 21%; no usable incremental NOL or credit was established. |
| Noncontrolling interests | 0.17% of revenue. | `[J]`, anchored to $577 NCI earnings on $336,447 9M2026 revenue in E326 p. 9. |
| SBC | 0.226615% of revenue, included in margins and never added back. | `[D]` from $1,019 TTM SBC and $449,662 TTM revenue in the research baseline. |
| Capex/D&A/WC ratios, P1/P3/P10 | ID1 capex 0.82%/0.85%/0.75%, D&A 0.95%/0.93%/0.80%, WC investment −0.25%/−0.15%/0%. ID2 0.90%/0.90%/0.75%, 0.95%/0.90%/0.80%, 0.10%/0.10%/0.03%. ID3 0.85%/0.85%/0.70%, 0.95%/0.90%/0.75%, 0.50%/0.40%/0.20%. ID4 1.20%/1.00%/0.75%, 0.95%/0.90%/0.80%, 0.75%/0.40%/0.15%. | `[J]`, anchored to TTM ratios of approximately 0.75% capex, 0.95% D&A and −0.85% working-capital investment `[D]` from F25 and Q326 cash-flow statements. The model does not perpetuate the unusually large recent working-capital release. |
| Other reinvestment | ID1 0.35% of revenue in P1–P3, fading to 0.20%. ID2 0.25% to 0.15%. ID3 0.10%. ID4 0.10% plus separation cash costs of $4,000/$3,000/$1,500/$500 in P1–P4. Every P1 also includes the $1,500 acquisition consideration payable within one year. | Ratios and separation costs `[J]`; the $1,500 obligation is `[S]` from Q326’s acquisition disclosure. Historical acquisition cash was $1,611 TTM, $4,509 in 2025, $13,408 in 2024 and $10,136 in 2023. No company estimate exists for a UnitedHealth separation, making ID4 particularly uncertain. |
| Debt cost | ID1 5.028811%; ID2 5.278811%; ID3 6.028811%; ID4 5.528811%. Interest is charged on opening debt. | ID1 `[D]`: annualized 9M interest of $3,840 divided by average 31 December 2025/30 September 2026 debt of $76,360. Scenario spreads are `[J]`, reflecting negative parent debt outlooks and outcome-specific refinancing pressure described in Q326 MD&A. |
| New borrowing | `L × net investment`, with `L = 74,331 / (74,331 + 104,129) = 41.651350%`. | Latest debt and equity are `[S]` from E326 p. 10; `L` and borrowing are `[D]`. Existing debt is refinanced. The no-borrowing sensitivity sets net borrowing to zero and holds debt constant. |
| Liability classification | Current and long-term borrowings are financing. Medical costs payable, trade/accrual liabilities, deferred taxes, lease liabilities, employee/postretirement obligations and redeemable NCI are operating. The $1.5 billion deferred acquisition consideration is financing-related acquisition consideration and is paid through P1 other reinvestment rather than included in reported debt. | `[J]` based on the nature and presentation of the liabilities in Q326 p. 1 and F25 notes. Lease expense remains in operating costs, paired with its operating right-of-use asset. No material separately disclosed pension deficit justified debt treatment. |
| Opening operating balance sheet | Operating assets $312,782; operating liabilities $134,322; debt $74,331; owners’ capital $104,129. Operating liabilities are initially 29.9064% of FY2026 revenue. | `[D]` from E326 p. 10. Each period increases net operating assets by net investment, debt by net borrowing, and owners’ invested capital by the residual; the resulting balance check is zero in all 40 forecast years. |
| Excess assets and post-balance-sheet cash | $0. All $28,549 cash/short-term investments and $58,064 long-term investments are treated as operating, regulatory or otherwise unavailable; the approximately $1.2 billion parent cash is treated as the minimum operating balance. | Cash and investments `[S]` from E326 p. 10 and parent-liquidity disclosure in Q326. The classification is `[J]`. No unfiled cash movement between 30 September and 24 November is added to value; it is absorbed in P1 cash flow. |
| Terminal growth | `g = (1.02 × 1.02) − 1 = 4.04%`. | `[D]` from the FOMC’s 2.0% longer-run real GDP and 2.0% PCE inflation medians. All P10 segment growth rates equal 4.04%. |
| Historical ROIC | 10.7241% normalized TTM. | `[D]`: $23,924 TTM operating income × 80% divided by $178,469.5 average debt plus equity. It is a benchmark rather than a claim that current GAAP ROIC is clean. |
| Terminal return on new capital | ID1 10.7241%; ID2 and ID4 10.00%; ID3 9.32%. | ID1–2 and ID4 are `[J/D]` benchmarks above `r` because the weigh stage preserves large structural moats. ID3 equals `r` because remaining licenses do not protect superior economics after repeated control and forecasting failures. |

Owner cash flow is:

`common net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

The terminal calculation uses period-11 NOPAT and `net investment = (g/R) × NOPAT`. The 902 million share count is held constant, so owner shortfalls are funded without modeled share issuance.

No separate cash charge is assigned to unresolved coding, tax, cyber or other litigation because the company has not supplied estimable loss ranges. Recurring compliance cost is reflected in margins and reinvestment, but an eventual material settlement would reduce value. This is a significant unmodeled downside, especially in IDs 2 and 3.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| 1 | 7.60% | UnitedHealth’s FY2024 8.07% and FY2023 8.71% margins; terminal is below both. | Licensed/capitalized platform, network and pharmacy scale, Insight workflow switching costs, and outcome-dependent vertical/data moat all hold. | 10.7241% | Normalized TTM UNH ROIC of 10.7241%. |
| 2 | 5.52% | Q3 2026 consolidated margin was 5.8% at current scale; modeled margin is lower under regulatory compression. | Licenses, operating scale and Insight switching costs survive; vertical/data strategic advantage does not. | 10.00% | Below normalized TTM UNH ROIC but above `r`, reflecting surviving large-scale structural barriers. |
| 3 | 4.76% | UNH’s stressed FY2025 margin was 4.24%. | None that protects an above-market return; licenses preserve going-concern status only. | 9.32% | None; `R = r`. |
| 4 | 5.88% | Near Q3 2026’s 5.8%; judgment because no separated UNH peer set exists. | UHC licenses/network scale and Insight workflow captivity remain; the vertical strategic moat ends. | 10.00% | Below normalized TTM UNH ROIC; reflects remaining stand-alone scale and switching barriers. |

## Sensitivities

The minus/plus 100-basis-point cases change `r` for every period and terminal value. Where no moat exists, `R` continues to equal the changed `r`. “Ratios held” freezes segment margins and capex, D&A and working-capital ratios at P3 from P4 onward; growth and other reinvestment remain unchanged.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| 1 | $600.93 | $419.42 | $429.68 | $526.08 |
| 2 | $361.17 | $255.13 | $253.00 | $317.92 |
| 3 | $215.46 | $159.15 | $146.45 | $167.26 |
| 4 | $319.35 | $220.81 | $214.72 | $247.82 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Integrated Recovery | 0.40 | $493.35 |
| 2 | Regulated Utility | 0.35 | $298.37 |
| 3 | Execution Relapse | 0.20 | $183.18 |
| 4 | Structural Separation | 0.05 | $260.92 |
|  | **Probability-weighted fair value** | **1.00** | **$351.45** |

None of the equity floors binds. The principal valuation limitations are the terminal-value dependence, unknown legal and regulatory cash payments, no filed 24 November balance sheet, uncertain statutory-capital extractability, and the absence of a reliable public estimate for separation costs.