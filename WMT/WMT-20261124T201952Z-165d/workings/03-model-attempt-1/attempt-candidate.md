`r = 0.0933 = 0.0492` U.S. 10-year nominal par yield dated November 23, 2026 + `0.0441` Damodaran trailing-12-month adjusted-payout U.S. ERP dated November 1, 2026, added as decimals without rounding; valuation date `2026-11-24`; diluted shares `7,952m`; excess assets `$7,929.315m`; debt share `L = 0.4231302381`; units are USD millions except per-share values and rates. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, table heading lines 562–568, November 23 row line 792, methodology lines 805–806; retrieved November 24, 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026); [Aswath Damodaran, ERP update, line 13; retrieved November 24, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); [Walmart, Q3 FY2027 release, diluted shares lines 257–259 and balance sheet lines 273–323; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

# Walmart Inc. — Model stage

The four weigh-stage outcomes and probabilities are unchanged. No new evidence contradicted an outcome strongly enough to refuse to model it.

All forecast cash is treated as received at the annual period end. Positive working-capital investment is a use of cash; negative amounts are releases. Forecast operating income is after SBC. The SBC column is a memorandum disclosure and is not added back.

Owner cash flow is:

`normalized NI to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`

The calculation uses `[decimal]` arithmetic and repeated multiplication of `(1+r)` in [03-model-owner-cash-flow.ps1](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261124T201952Z-165d/workings/03-model-owner-cash-flow.ps1). The known calculation `2 + 3 = 5` passed.

## O1 — Integrated Flywheel

Period 1 combines 68/365 of the FY2027 anchor with 297/365 of FY2028 under O1’s segment drivers. Store-led digital fulfillment, membership, marketplace, advertising and automation improve both growth and margins. The fade ends with 3.25% segment growth and a 5.23% consolidated operating margin.

### Earnings and owner cash flow

| P / end date | WMT U.S. rev. | Intl. rev. | Sam’s rev. | Total rev. | Operating income / margin | SBC, embedded | Interest | Tax | NCI | NI common | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner CF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 522,867 | 155,864 | 108,414 | 787,228 | 35,627 / 4.53% | 3,180 | 2,715 | 7,899 | 625 | 24,388 | 16,925 | 33,064 | -645 | 1,574 | 7,222 | 14,542 | 13,301 |
| 2 / 2028-11-24 | 546,396 | 165,996 | 114,376 | 826,851 | 38,519 / 4.66% | 3,340 | 3,019 | 8,520 | 674 | 26,305 | 18,191 | 35,555 | -711 | 1,654 | 7,746 | 15,744 | 13,172 |
| 3 / 2029-11-24 | 569,618 | 175,955 | 120,095 | 865,752 | 41,488 / 4.79% | 3,497 | 3,347 | 9,154 | 725 | 28,263 | 19,479 | 37,227 | -744 | 1,558 | 7,854 | 17,555 | 13,433 |
| 4 / 2030-11-24 | 592,403 | 185,633 | 125,499 | 903,618 | 44,221 / 4.89% | 3,650 | 3,678 | 9,730 | 770 | 30,042 | 20,783 | 37,048 | -774 | 1,355 | 7,128 | 20,324 | 14,225 |
| 5 / 2031-11-24 | 614,914 | 194,915 | 130,519 | 940,431 | 46,991 / 5.00% | 3,799 | 3,979 | 10,323 | 817 | 31,872 | 22,100 | 36,677 | -802 | 1,129 | 6,306 | 23,274 | 14,900 |
| 6 / 2032-11-24 | 637,051 | 203,686 | 135,414 | 976,234 | 49,302 / 5.05% | 3,944 | 4,245 | 10,813 | 856 | 33,387 | 23,430 | 36,121 | -828 | 976 | 5,433 | 25,980 | 15,213 |
| 7 / 2033-11-24 | 659,348 | 211,833 | 140,153 | 1,011,417 | 51,629 / 5.10% | 4,086 | 4,475 | 11,317 | 896 | 34,941 | 24,577 | 35,400 | -352 | 1,011 | 4,858 | 28,317 | 15,166 |
| 8 / 2034-11-24 | 681,766 | 219,777 | 144,919 | 1,046,544 | 53,993 / 5.16% | 4,228 | 4,680 | 11,835 | 937 | 36,541 | 25,640 | 35,059 | -351 | 1,047 | 4,280 | 30,706 | 15,042 |
| 9 / 2035-11-24 | 704,264 | 227,469 | 149,701 | 1,081,517 | 56,219 / 5.20% | 4,369 | 4,861 | 12,326 | 976 | 38,056 | 26,713 | 35,149 | -350 | 1,082 | 3,879 | 32,768 | 14,682 |
| 10 / 2036-11-24 | 727,153 | 234,862 | 154,566 | 1,116,664 | 58,395 / 5.23% | 4,511 | 5,024 | 12,809 | 1,014 | 39,548 | 27,693 | 35,733 | -351 | 1,117 | 3,726 | 34,468 | 14,126 |

Total revenue includes an immaterial $83 million of corporate and other revenue.

### Operating balance sheet

| P | Operating NWC | Net PPE | Other net operating assets | Invested capital | Debt | Owner capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | -5,904 | 162,832 | 12,086 | 169,014 | 71,514 | 97,500 |
| 2 | -6,615 | 180,196 | 13,739 | 187,321 | 79,260 | 108,061 |
| 3 | -7,359 | 197,944 | 15,298 | 205,883 | 87,114 | 118,769 |
| 4 | -8,133 | 214,209 | 16,653 | 222,730 | 94,242 | 128,487 |
| 5 | -8,934 | 228,786 | 17,782 | 237,633 | 100,548 | 137,085 |
| 6 | -9,762 | 241,477 | 18,758 | 250,472 | 105,981 | 144,492 |
| 7 | -10,114 | 252,299 | 19,769 | 261,954 | 110,839 | 151,115 |
| 8 | -10,465 | 261,718 | 20,816 | 272,068 | 115,119 | 156,950 |
| 9 | -10,815 | 270,154 | 21,897 | 281,236 | 118,998 | 162,238 |
| 10 | -11,167 | 278,194 | 23,014 | 290,041 | 122,723 | 167,318 |

Every row balances as `invested capital = debt + owner capital`.

### O1 value

Period-11 NOPAT is $45,823 million. With `g=3.25%`, `R=12.50%`, and reinvestment of 26.00% of NOPAT, period-11 net investment is $11,914 million. Period-11 borrowing is $5,041 million and owner cash flow is $33,965 million.

| Component | Value |
|---|---:|
| PV, periods 1–10 | 143,260 |
| Terminal value at period 10 | 558,632 |
| PV of terminal value | 228,946 |
| Excess assets | 7,929 |
| Equity value, unfloored | 380,135 |
| Unfloored and floored value per share | **$47.80** |

## O2 — Scale Retailer

Core purchasing and store-density advantages persist, but newer services do not earn exceptional margins. Period-10 growth is 3.00% and operating margin is 4.30%.

### Earnings and owner cash flow

| P / end date | WMT U.S. rev. | Intl. rev. | Sam’s rev. | Total rev. | Operating income / margin | SBC, embedded | Interest | Tax | NCI | NI common | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner CF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 518,763 | 152,865 | 106,731 | 778,442 | 34,249 / 4.40% | 3,145 | 2,715 | 7,568 | 599 | 23,367 | 16,737 | 31,138 | -190 | 778 | 6,343 | 14,720 | 13,463 |
| 2 / 2028-11-24 | 535,623 | 158,979 | 110,734 | 805,419 | 35,720 / 4.43% | 3,254 | 2,982 | 7,857 | 622 | 24,259 | 17,719 | 32,217 | -189 | 805 | 6,395 | 15,540 | 13,001 |
| 3 / 2029-11-24 | 551,691 | 164,544 | 114,609 | 830,927 | 37,076 / 4.46% | 3,357 | 3,252 | 8,118 | 643 | 25,063 | 18,696 | 32,406 | -179 | 831 | 6,077 | 16,778 | 12,839 |
| 4 / 2030-11-24 | 568,242 | 169,891 | 118,334 | 856,551 | 38,039 / 4.44% | 3,460 | 3,509 | 8,287 | 656 | 25,587 | 19,701 | 31,692 | -179 | 685 | 5,288 | 18,377 | 12,863 |
| 5 / 2031-11-24 | 584,721 | 174,988 | 121,884 | 881,676 | 38,887 / 4.41% | 3,562 | 3,732 | 8,437 | 668 | 26,050 | 20,631 | 30,859 | -617 | 617 | 4,328 | 20,149 | 12,899 |
| 6 / 2032-11-24 | 601,678 | 180,238 | 125,541 | 907,540 | 39,842 / 4.39% | 3,666 | 3,915 | 8,623 | 683 | 26,622 | 21,509 | 30,403 | -194 | 454 | 3,873 | 21,342 | 12,497 |
| 7 / 2033-11-24 | 619,127 | 185,645 | 129,307 | 934,162 | 40,727 / 4.36% | 3,774 | 4,079 | 8,796 | 696 | 27,157 | 22,326 | 30,360 | -200 | 467 | 3,512 | 22,368 | 11,980 |
| 8 / 2034-11-24 | 637,701 | 191,214 | 133,186 | 962,184 | 41,783 / 4.34% | 3,887 | 4,227 | 9,014 | 714 | 27,829 | 23,092 | 30,309 | -210 | 481 | 3,168 | 23,510 | 11,517 |
| 9 / 2035-11-24 | 656,832 | 196,950 | 137,182 | 991,047 | 42,781 / 4.32% | 4,004 | 4,361 | 9,221 | 730 | 28,469 | 23,785 | 30,227 | -216 | 496 | 2,844 | 24,592 | 11,019 |
| 10 / 2036-11-24 | 676,537 | 202,859 | 141,297 | 1,020,776 | 43,888 / 4.30% | 4,124 | 4,481 | 9,458 | 749 | 29,201 | 24,499 | 30,623 | -223 | 510 | 2,713 | 25,502 | 10,452 |

### Operating balance sheet

| P | Operating NWC | Net PPE | Other net operating assets | Invested capital | Debt | Owner capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | -5,449 | 161,095 | 11,290 | 166,936 | 70,635 | 96,301 |
| 2 | -5,638 | 175,593 | 12,095 | 182,050 | 77,030 | 105,020 |
| 3 | -5,816 | 189,303 | 12,926 | 196,413 | 83,107 | 113,306 |
| 4 | -5,996 | 201,295 | 13,611 | 208,910 | 88,395 | 120,515 |
| 5 | -6,613 | 211,522 | 14,229 | 219,138 | 92,723 | 126,416 |
| 6 | -6,807 | 220,416 | 14,682 | 228,292 | 96,596 | 131,696 |
| 7 | -7,006 | 228,450 | 15,149 | 236,593 | 100,108 | 136,485 |
| 8 | -7,216 | 235,666 | 15,630 | 244,080 | 103,276 | 140,804 |
| 9 | -7,433 | 242,108 | 16,126 | 250,801 | 106,120 | 144,681 |
| 10 | -7,656 | 248,233 | 16,636 | 257,213 | 108,833 | 148,380 |

### O2 value

Period-11 NOPAT is $34,356 million. With `g=3.00%`, `R=10.50%`, and reinvestment of 28.57% of NOPAT, period-11 net investment is $9,816 million. Period-11 borrowing is $4,153 million and owner cash flow is $24,429 million.

| Component | Value |
|---|---:|
| PV, periods 1–10 | 122,529 |
| Terminal value at period 10 | 385,926 |
| PV of terminal value | 158,165 |
| Excess assets | 7,929 |
| Equity value, unfloored | 288,623 |
| Unfloored and floored value per share | **$36.30** |

## O3 — Channel Erosion

Owned traffic, delivery density and bargaining strength deteriorate. Working capital becomes less favorable before partially normalizing, and the period-10 margin settles at 2.70%. No moat is carried beyond period 10.

### Earnings and owner cash flow

| P / end date | WMT U.S. rev. | Intl. rev. | Sam’s rev. | Total rev. | Operating income / margin | SBC, embedded | Interest | Tax | NCI | NI common | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner CF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 512,607 | 149,265 | 105,470 | 767,424 | 31,785 / 4.14% | 3,100 | 2,715 | 6,977 | 552 | 21,541 | 16,116 | 29,162 | 655 | 384 | 5,960 | 13,416 | 12,271 |
| 2 / 2028-11-24 | 517,733 | 149,265 | 107,052 | 774,132 | 28,947 / 3.74% | 3,127 | 2,966 | 6,235 | 494 | 19,252 | 16,644 | 27,095 | 1,508 | 387 | 5,224 | 12,130 | 10,148 |
| 3 / 2029-11-24 | 517,733 | 146,280 | 107,052 | 771,147 | 25,608 / 3.32% | 3,115 | 3,187 | 5,381 | 426 | 16,614 | 16,580 | 24,677 | 1,554 | 154 | 4,149 | 10,958 | 8,385 |
| 4 / 2030-11-24 | 512,555 | 141,891 | 105,981 | 760,511 | 22,915 / 3.01% | 3,072 | 3,362 | 4,693 | 372 | 14,489 | 15,971 | 21,294 | 1,542 | — | 2,905 | 10,528 | 7,369 |
| 5 / 2031-11-24 | 507,430 | 139,053 | 104,921 | 751,488 | 21,160 / 2.82% | 3,036 | 3,485 | 4,242 | 336 | 13,098 | 15,405 | 18,787 | 1,503 | — | 2,067 | 10,280 | 6,581 |
| 6 / 2032-11-24 | 507,430 | 137,663 | 104,921 | 750,097 | 20,414 / 2.72% | 3,030 | 3,572 | 4,042 | 320 | 12,480 | 15,002 | 18,002 | 747 | — | 1,586 | 10,318 | 6,042 |
| 7 / 2033-11-24 | 509,967 | 137,663 | 105,446 | 753,159 | 20,302 / 2.70% | 3,043 | 3,639 | 3,999 | 317 | 12,347 | 14,913 | 18,076 | 9 | — | 1,342 | 10,517 | 5,633 |
| 8 / 2034-11-24 | 515,067 | 139,039 | 106,501 | 760,690 | 20,446 / 2.69% | 3,073 | 3,695 | 4,020 | 318 | 12,412 | 15,062 | 18,637 | -738 | — | 1,200 | 10,775 | 5,279 |
| 9 / 2035-11-24 | 522,793 | 141,125 | 108,098 | 772,099 | 20,850 / 2.70% | 3,119 | 3,746 | 4,105 | 325 | 12,674 | 15,288 | 19,302 | -749 | — | 1,382 | 10,790 | 4,835 |
| 10 / 2036-11-24 | 533,248 | 143,948 | 110,260 | 787,539 | 21,258 / 2.70% | 3,181 | 3,805 | 4,189 | 332 | 12,933 | 15,751 | 19,688 | -772 | — | 1,339 | 11,107 | 4,552 |

### Operating balance sheet

| P | Operating NWC | Net PPE | Other net operating assets | Invested capital | Debt | Owner capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | -4,605 | 159,740 | 10,895 | 166,031 | 70,252 | 95,779 |
| 2 | -3,097 | 170,191 | 11,282 | 178,377 | 75,475 | 102,901 |
| 3 | -1,542 | 178,288 | 11,436 | 188,182 | 79,624 | 108,558 |
| 4 | — | 183,612 | 11,436 | 195,048 | 82,529 | 112,518 |
| 5 | 1,503 | 186,993 | 11,436 | 199,933 | 84,596 | 115,336 |
| 6 | 2,250 | 189,994 | 11,436 | 203,680 | 86,182 | 117,498 |
| 7 | 2,259 | 193,157 | 11,436 | 206,853 | 87,524 | 119,328 |
| 8 | 1,521 | 196,732 | 11,436 | 209,690 | 88,725 | 120,965 |
| 9 | 772 | 200,747 | 11,436 | 212,956 | 90,107 | 122,849 |
| 10 | — | 204,685 | 11,436 | 216,121 | 91,446 | 124,675 |

### O3 value

Period-11 NOPAT is $16,479 million. With no terminal moat, `R=r=9.33%`; `g=2.00%` requires reinvestment of 21.44% of NOPAT. Period-11 net investment is $3,532 million, borrowing is $1,495 million and owner cash flow is $11,168 million.

| Component | Value |
|---|---:|
| PV, periods 1–10 | 71,093 |
| Terminal value at period 10 | 152,363 |
| PV of terminal value | 62,443 |
| Excess assets | 7,929 |
| Equity value, unfloored | 141,466 |
| Unfloored and floored value per share | **$17.79** |

## O4 — Forced Reset

This remains a solvent going concern. International revenue contracts sharply and the model charges $5.0 billion, $3.0 billion and $1.0 billion of explicit reset expenditure in periods 1–3. Core U.S. scale survives and the operating margin recovers to 4.18%.

### Earnings and owner cash flow

| P / end date | WMT U.S. rev. | Intl. rev. | Sam’s rev. | Total rev. | Operating income / margin | SBC, embedded | Interest | Tax | NCI | NI common | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner CF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 512,607 | 141,465 | 105,470 | 759,625 | 26,487 / 3.49% | 3,069 | 2,715 | 5,705 | 452 | 17,616 | 15,952 | 24,308 | 1,461 | 5,380 | 6,430 | 8,849 | 8,094 |
| 2 / 2028-11-24 | 507,480 | 127,319 | 105,470 | 740,352 | 21,665 / 2.93% | 2,991 | 2,986 | 4,483 | 355 | 13,841 | 15,918 | 18,509 | 2,317 | 3,370 | 3,503 | 9,065 | 7,584 |
| 3 / 2029-11-24 | 507,480 | 120,953 | 105,997 | 734,513 | 23,524 / 3.20% | 2,967 | 3,134 | 4,894 | 387 | 15,109 | 15,792 | 20,566 | 1,481 | 1,367 | 3,225 | 10,712 | 8,197 |
| 4 / 2030-11-24 | 512,555 | 120,953 | 107,057 | 740,648 | 25,978 / 3.51% | 2,992 | 3,270 | 5,450 | 431 | 16,827 | 15,924 | 23,701 | 741 | 370 | 3,761 | 11,700 | 8,189 |
| 5 / 2031-11-24 | 520,244 | 122,162 | 108,663 | 751,152 | 28,170 / 3.75% | 3,034 | 3,429 | 5,938 | 470 | 18,333 | 16,525 | 24,788 | 11 | 376 | 3,659 | 13,344 | 8,543 |
| 6 / 2032-11-24 | 530,649 | 124,606 | 110,836 | 766,173 | 29,778 / 3.89% | 3,095 | 3,583 | 6,287 | 498 | 19,410 | 17,239 | 25,284 | -368 | 383 | 3,410 | 14,760 | 8,643 |
| 7 / 2033-11-24 | 542,588 | 127,409 | 113,330 | 783,410 | 31,253 / 3.99% | 3,165 | 3,727 | 6,606 | 523 | 20,396 | 18,018 | 25,461 | -383 | 392 | 3,153 | 16,098 | 8,622 |
| 8 / 2034-11-24 | 555,068 | 130,340 | 115,937 | 801,427 | 32,517 / 4.06% | 3,238 | 3,861 | 6,878 | 544 | 21,235 | 18,673 | 25,646 | -801 | 401 | 2,781 | 17,444 | 8,545 |
| 9 / 2035-11-24 | 568,389 | 133,468 | 118,719 | 820,659 | 33,790 / 4.12% | 3,315 | 3,978 | 7,155 | 566 | 22,091 | 19,285 | 25,851 | -840 | 410 | 2,596 | 18,551 | 8,312 |
| 10 / 2036-11-24 | 582,599 | 136,805 | 121,687 | 841,174 | 35,140 / 4.18% | 3,398 | 4,088 | 7,452 | 590 | 23,010 | 19,936 | 26,076 | -882 | 421 | 2,403 | 19,733 | 8,087 |

### Operating balance sheet

| P | Operating NWC | Net PPE | Other net operating assets | Invested capital | Debt | Owner capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | -3,798 | 155,050 | 15,891 | 167,143 | 70,722 | 96,421 |
| 2 | -1,481 | 157,641 | 19,261 | 175,422 | 74,225 | 101,197 |
| 3 | — | 162,415 | 20,629 | 183,044 | 77,450 | 105,594 |
| 4 | 741 | 170,192 | 20,999 | 191,932 | 81,211 | 110,721 |
| 5 | 751 | 178,455 | 21,374 | 200,581 | 84,870 | 115,710 |
| 6 | 383 | 186,500 | 21,758 | 208,640 | 88,281 | 120,360 |
| 7 | — | 193,942 | 22,149 | 216,091 | 91,433 | 124,658 |
| 8 | -801 | 200,915 | 22,550 | 222,663 | 94,214 | 128,449 |
| 9 | -1,641 | 207,480 | 22,960 | 228,799 | 96,810 | 131,989 |
| 10 | -2,524 | 213,620 | 23,381 | 234,478 | 99,213 | 135,265 |

### O4 value

Period-11 NOPAT is $27,374 million. With `g=2.50%`, `R=10.50%`, and reinvestment of 23.81% of NOPAT, period-11 net investment is $6,518 million. Period-11 borrowing is $2,758 million and owner cash flow is $19,826 million.

| Component | Value |
|---|---:|
| PV, periods 1–10 | 82,816 |
| Terminal value at period 10 | 290,271 |
| PV of terminal value | 118,962 |
| Excess assets | 7,929 |
| Equity value, unfloored | 209,708 |
| Unfloored and floored value per share | **$26.37** |

# Material assumptions

“Sourced” denotes reported information, “derived” a calculation from reported figures, and “judgment” a forecast choice.

## Period-1 anchor

The FY2027 revenue anchor is reported nine-month segment revenue plus a Q4 estimate. Q4 estimates use the corresponding FY2026 Q4 amounts and current segment trends. Walmart’s full-year guidance calls for 4.9%–5.2% constant-currency net-sales growth, 8.0%–8.6% adjusted operating-income growth and capex near 4% of net sales. Current nine-month total revenue was $554,523 million. [Walmart Q3 FY2027 release, guidance lines 175–191; income statement lines 228–250; segment data lines 393–433; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

| Segment | Nine months FY2027, sourced | Q4 estimate, judgment | FY2027 anchor, derived |
|---|---:|---:|---:|
| Walmart U.S. | 369,954 | 134,444 | 504,398 |
| International | 107,490 | 39,975 | 147,465 |
| Sam’s Club U.S. | 77,016 | 26,351 | 103,367 |
| Corporate/other | 63 | 20 | 83 |
| Total | 554,523 | 200,790 | 755,313 |

Period 1 is then:

`FY2027 anchor × [68/365 + 297/365 × (1 + FY2028 outcome growth)]`

This is a judgmental day-weighted approximation. It avoids mechanically growing the TTM baseline, but quarterly seasonality and the one-month reporting lag in much of International prevent exact calendar-period reconstruction.

O1’s 4.53% period-1 operating margin is modestly above the approximately 4.44% FY2027 guided midpoint implied by `$31.0bn × 1.083 ÷ $755.3bn`, because most of period 1 falls in FY2028 and O1 assumes flywheel improvement. O2 remains near guidance; O3 and O4 depart downward because their causal failures begin during period 1.

## Segment revenue-growth assumptions

The following are annual P1–P10 rates. In P1, the rate applies only to the 297/365 FY2028 portion.

| ID | Segment growth path, P1 through P10 | Classification and evidence |
|---|---|---|
| O1 | **U.S.:** 4.50%, 4.50%, 4.25%, 4.00%, 3.80%, 3.60%, 3.50%, 3.40%, 3.30%, 3.25%. **International:** 7.00%, 6.50%, 6.00%, 5.50%, 5.00%, 4.50%, 4.00%, 3.75%, 3.50%, 3.25%. **Sam’s:** 6.00%, 5.50%, 5.00%, 4.50%, 4.00%, 3.75%, 3.50%, 3.40%, 3.30%, 3.25%. | Judgment. Walmart reported Q3 U.S. eCommerce growth of 23%, U.S. advertising growth of 37%, global membership-fee growth of 17% and International unit and transaction growth. These do not establish the forecast rates but support the causal direction. [Q3 release, lines 14–16, 60–108 and 123–145](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm). |
| O2 | **U.S.:** 3.50%, 3.25%, 3.00%, 3.00%, 2.90%, 2.90%, 2.90%, 3.00%, 3.00%, 3.00%. **International:** 4.50%, 4.00%, 3.50%, 3.25%, then 3.00%. **Sam’s:** 4.00%, 3.75%, 3.50%, 3.25%, then 3.00%. | Judgment. Core scale persists, while digital and services mostly defend share. |
| O3 | **U.S.:** 2.00%, 1.00%, 0%, -1.00%, -1.00%, 0%, 0.50%, 1.00%, 1.50%, 2.00%. **International:** 1.50%, 0%, -2.00%, -3.00%, -2.00%, -1.00%, 0%, 1.00%, 1.50%, 2.00%. **Sam’s:** 2.50%, 1.50%, 0%, -1.00%, -1.00%, 0%, 0.50%, 1.00%, 1.50%, 2.00%. | Judgment. Walmart’s risk factor says AI-enabled discovery and eCommerce concentration could reduce store traffic and cross-shopping. [Walmart FY2026 Form 10-K, Item 1A, lines 397–410; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm). |
| O4 | **U.S.:** 2.00%, -1.00%, 0%, 1.00%, 1.50%, 2.00%, 2.25%, 2.30%, 2.40%, 2.50%. **International:** -5.00%, -10.00%, -5.00%, 0%, 1.00%, 2.00%, 2.25%, 2.30%, 2.40%, 2.50%. **Sam’s:** 2.50%, 0%, 0.50%, 1.00%, 1.50%, 2.00%, 2.25%, 2.30%, 2.40%, 2.50%. | Judgment conditional on the weigh-stage compulsory restructuring. Disclosed proceedings do not quantify losses, making these model values—not sourced estimates. [Walmart July 2026 Form 10-Q, Note 5, lines 580–629; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm). |

## Segment operating-margin assumptions

Margins are after recurring SBC. Corporate figures are costs as a percentage of consolidated revenue.

| ID | Segment margin path, P1 through P10 |
|---|---|
| O1 | **U.S.:** 5.55%, 5.70%, 5.85%, 5.95%, 6.05%, 6.10%, 6.15%, 6.20%, 6.23%, 6.25%. **International:** 4.35%, 4.45%, 4.55%, 4.65%, 4.75%, 4.80%, 4.85%, 4.90%, 4.95%, 5.00%. **Sam’s:** 2.60%, 2.70%, 2.80%, 2.90%, 3.00%, 3.05%, 3.10%, 3.15%, 3.18%, 3.20%. **Corporate cost:** 0.380% fading to 0.335%. |
| O2 | **U.S.:** 5.45%, 5.48%, 5.50%, 5.48%, 5.45%, 5.43%, 5.40%, 5.38%, 5.35%, 5.33%. **International:** 4.15%, 4.18%, 4.20%, 4.18%, 4.15%, 4.13%, 4.10%, 4.08%, 4.05%, 4.03%. **Sam’s:** 2.50%, 2.55%, 2.60%, 2.58%, 2.55%, 2.53%, then 2.50%. **Corporate cost:** 0.390%, 0.385%, then 0.380%. |
| O3 | **U.S.:** 5.20%, 4.80%, 4.40%, 4.10%, 3.90%, 3.80%, 3.75%, 3.70%, 3.68%, 3.65%. **International:** 3.90%, 3.50%, 3.00%, 2.60%, 2.40%, 2.30%, 2.30%, 2.35%, 2.40%, 2.45%. **Sam’s:** 2.40%, 2.20%, 2.00%, 1.90%, 1.85%, 1.85%, 1.90%, 1.95%, 2.00%, 2.00%. **Corporate cost:** 0.420%, 0.450%, 0.480%, 0.500%, 0.520%, 0.530%, 0.530%, 0.520%, 0.510%, 0.500%. |
| O4 | **U.S.:** 4.70%, 4.30%, 4.40%, 4.60%, 4.80%, 4.90%, 5.00%, 5.05%, 5.10%, 5.15%. **International:** 3.20%, 2.00%, 2.40%, 2.80%, 3.10%, 3.30%, 3.40%, 3.50%, 3.55%, 3.60%. **Sam’s:** 2.30%, 2.00%, 2.20%, 2.40%, 2.50%, 2.60%, 2.65%, 2.70%, 2.75%, 2.80%. **Corporate cost:** 0.600%, 0.650%, 0.550%, 0.480%, 0.440%, 0.420%, 0.410%, 0.400%, 0.390%, 0.380%. |

These are judgments anchored to current segment margins: nine-month FY2027 Walmart U.S. 5.5%, International 4.4% reported but 4.0% adjusted, Sam’s 2.5%, and corporate cost 0.4% of sales. [Walmart Q3 FY2027 release, lines 393–433](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

For comparison, Costco’s FY2026 operating margin was a derived 3.85% (`$11,685m ÷ $303,154m`). Target’s Q3 margin was 6.2%, but 1.1 points came from tariff refunds, giving a derived 5.1% excluding that benefit. [Costco FY2026 Form 10-K, income statement lines 995–1020; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm); [Target Q3 2026 release, lines 45–72; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/27419/000002741926000051/a2026q3ex-99.htm).

## Reinvestment paths

Ratios are percentages of consolidated revenue.

| ID | Capex ratio P1–P10 | D&A ratio P1–P10 | Ending operating-NWC ratio P1–P10 | Other reinvestment |
|---|---|---|---|---|
| O1 | 4.20%, 4.30%, 4.30%, 4.10%, 3.90%, 3.70%, 3.50%, 3.35%, 3.25%, 3.20% | 2.15%, 2.20%, 2.25%, 2.30%, 2.35%, 2.40%, 2.43%, 2.45%, 2.47%, 2.48% | -0.75%, -0.80%, -0.85%, -0.90%, -0.95%, then -1.00% | 0.20%, 0.20%, 0.18%, 0.15%, 0.12%, then 0.10% |
| O2 | 4.00%, 4.00%, 3.90%, 3.70%, 3.50%, 3.35%, 3.25%, 3.15%, 3.05%, 3.00% | 2.15%, 2.20%, 2.25%, 2.30%, 2.34%, 2.37%, 2.39%, then 2.40% | -0.70% through P4, then -0.75% | 0.10%, 0.10%, 0.10%, 0.08%, 0.07%, then 0.05% |
| O3 | 3.80%, 3.50%, 3.20%, 2.80%, 2.50%, 2.40%, 2.40%, 2.45%, 2.50%, 2.50% | 2.10%, 2.15%, 2.15%, 2.10%, 2.05%, 2.00%, 1.98%, 1.98%, 1.98%, 2.00% | -0.60%, -0.40%, -0.20%, 0%, 0.20%, 0.30%, 0.30%, 0.20%, 0.10%, 0% | 0.05%, 0.05%, 0.02%, then zero |
| O4 | 3.20%, 2.50%, 2.80%, 3.20%, 3.30%, 3.30%, 3.25%, 3.20%, 3.15%, 3.10% | 2.10%, 2.15%, 2.15%, 2.15%, 2.20%, 2.25%, 2.30%, 2.33%, 2.35%, 2.37% | -0.50%, -0.20%, 0%, 0.10%, 0.10%, 0.05%, 0%, -0.10%, -0.20%, -0.30% | 0.05% throughout, plus $5,000m, $3,000m and $1,000m reset outflows in P1–P3 |

Walmart’s TTM capex was $30,636 million, or 4.11% of TTM revenue; D&A was $15,504 million, or 2.08%. Management guides FY2027 capex to approximately 4% of net sales. TTM acquisition spending was $1,007 million, or 0.14% of revenue. The forecast ratios and fade are judgments based on that history. [Walmart FY2026 Form 10-K, cash-flow statement and segment asset data, lines 1522–1596 and 2522–2537](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Q3 FY2027 release, cash-flow statement lines 333–376 and guidance lines 175–191](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

## Financing, tax and accounting assumptions

| Assumption | Value and outcomes | Evidence and treatment |
|---|---|---|
| Debt share `L` | 42.3130%, all outcomes | Derived as `64,292 ÷ (64,292 debt + 106,468 total equity + 293 redeemable NCI − 13,432 cash − 5,675 investments)`. Each period borrows `L × net investment`; existing debt is refinanced. |
| Effective debt rate | 4.2222%, all outcomes | TTM gross interest is `$2,799 − $2,090 + $1,736 = $2,445m`; average debt is `($51,523 + $64,292)/2 = $57,907.5m`. Interest is charged on opening debt. [FY2026 10-K, lines 1483–1497](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Q3 release, lines 239–251](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm). Maintaining one borrowing cost in O3/O4 is a limitation; adverse outcomes could refinance more expensively. |
| Tax | 24.0%, all periods and outcomes | Judgment within current 23.5%–24.5% guidance and close to adjusted nine-month 24.2%. FY2026 effective tax was 24.4%, U.S. statutory tax was 21%, and cash taxes were $5,364m, or 18.2% of pretax income. Loss and credit carryforwards were $4,615m but had a $4,421m valuation allowance, so no separate terminal benefit is recognized. [Q3 release, lines 175–190 and 639–655](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm); [FY2026 10-K, tax note lines 2228–2340](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm). |
| NCI | 2.5% of consolidated after-tax income | Judgment between FY2026’s 1.7% and current nine-month 2.8%. It is deducted to reach net income to Walmart common. |
| SBC | 0.404% of revenue, embedded in operating income | Derived from normalized FY2026 SBC of `$3,603m − $722m PhonePe charge = $2,881m`, divided by FY2026 revenue. It is expensed and never added back. Total interim SBC is undisclosed. [FY2026 10-K, Note 3 lines 1940–1972](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm). |
| Share count | 7,952m constant | Latest diluted Q3 weighted average, used as the current proxy. Repurchases and future SBC settlement do not change shares, as required. |
| Investment income | Zero | Interest income and investment gains/losses are excluded because excess cash and investments are added separately. Walmart explicitly treats investment fair-value movements as non-operating adjustments. [Q3 release, lines 612–655](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm). |
| Normalization | All outcomes | TTM operating income is normalized to $33,535m by adding back $181m of identified reorganization charges. Investment fair-value changes are removed. O4’s $9bn conditional cash reset is not normalized away. |

## Excess assets and operating balance sheet

Minimum operating cash is a judgmental 1.5% of TTM revenue, or $11,177.685 million. This matches Walmart’s FY2026 cash-to-revenue ratio closely. Excess cash is therefore `$13,432 − $11,177.685 = $2,254.315m`.

The latest separately disclosed investment fair value is $5,675 million at January 31, 2026. Adding that to excess cash gives $7,929.315 million. Walmart did not disclose an updated October investment balance, so using the January fair value is a material limitation. No unsupported adjustment was made for cash or investment movements between October 31 and November 24. [Walmart FY2026 Form 10-K, Note 7 lines 2175–2183](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Q3 release, balance sheet lines 273–323](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

Opening operating NWC is derived as:

`$11,177.685 minimum cash + $12,769 receivables + $70,630 inventory + $4,611 prepaids − $71,410 AP − $32,550 accrued liabilities − $487 accrued taxes = -$5,259.315m`

Opening other net operating assets are the $10,511.315 million amount required to reconcile net PPE and NWC to $151,946 million of invested capital.

Liability classifications are:

- Operating leases are operating; ROU assets and lease obligations are netted in other net operating assets.
- Finance-lease obligations are financing debt; their ROU assets remain operating assets.
- Supplier-financing balances are operating accounts payable because funding exists only with the inventory purchase.
- Deferred tax, accrued compensation, claims, pensions and similar liabilities are operating.
- Dividends payable are an equity distribution, not operating funding.
- Redeemable and nonredeemable NCI are equity financing.

The aggregation of goodwill, leases, deferred taxes and other liabilities into one net-operating-asset line is a simplification. It balances every year but does not forecast each GAAP caption separately.

## Terminal growth, returns and historical ROIC

The Federal Reserve’s September 2026 longer-run medians were 2.0% real GDP growth and 2.0% PCE inflation, implying approximately 4.04% nominal growth when compounded. Every terminal growth assumption is below that benchmark. [Federal Reserve, *September 2026 Summary of Economic Projections*, lines 15–35; retrieved November 24, 2026](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).

Model-consistent TTM Walmart ROIC is 17.38%, derived as:

- Normalized NOPAT: `$33,535m × (1−24%) = $25,486.6m`.
- FY2026 invested capital: `$51,523 debt + $105,887 equity + $293 redeemable NCI − $10,727 cash − $5,675 investments = $141,301m`.
- Latest invested capital: $151,946m.
- Average invested capital: $146,623.5m.
- ROIC: `$25,486.6m ÷ $146,623.5m = 17.38%`.

Walmart’s separately reported management ROI is 15.4%, but it uses a materially different numerator and denominator. [Q3 release, ROI definition and calculation lines 702–758](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

Costco’s similarly derived FY2026 ROIC is 40.69%, based on $11,685 million operating income, a 24.69% tax rate and average invested capital of $21,627 million. Its negative working-capital model makes that result unusually high and not directly transferable to Walmart. Costco nevertheless supports returns above `r` where membership and scale barriers persist. [Costco FY2026 Form 10-K, income statement lines 995–1020, balance sheet lines 1061–1105 and lease data lines 1565–1581](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). Target independently reported 16.5% TTM ROIC. [Target Q3 2026 release, lines 83–92](https://www.sec.gov/Archives/edgar/data/27419/000002741926000051/a2026q3ex-99.htm).

Terminal assumptions are judgments:

- O1: `g=3.25%`, `R=12.50%`.
- O2: `g=3.00%`, `R=10.50%`.
- O3: `g=2.00%`, no moat, so `R=r=9.33%`.
- O4: `g=2.50%`, `R=10.50%` because the core U.S. scale network survives.

## Sensitivity construction and limitations

The discount-rate sensitivities change `r` only. O1, O2 and O4 retain peer-backed `R`; O3’s no-moat `R` changes with `r`. The no-new-borrowing sensitivity sets all forecast and terminal net borrowing to zero while allowing existing debt to be refinanced. The pre-fade sensitivity uses each outcome’s period-3 segment margins, corporate cost, capex, D&A and NWC ratios for periods 4–10 and the terminal calculation; revenue growth and explicitly modeled O4 reset cash remain unchanged.

Material limitations are:

- Q3 statements were furnished rather than filed in a Form 10-Q and lack full notes.
- Service revenue, eCommerce contribution profit, membership retention and automation project returns remain undisclosed.
- Calendar-period revenue uses a day-weighted fiscal-year approximation.
- The January investment fair value may differ materially from value at the valuation date.
- Tax timing, deferred taxes and individual loss jurisdictions are not separately forecast.
- The model holds shares constant and does not value future repurchases.
- O4’s $9 billion reset cost is a judgment because disclosed litigation and regulatory proceedings do not provide a loss range.
- Terminal values are material: approximately 60% of O1 equity value, 55% of O2, 44% of O3 and 57% of O4 before excess assets.
- No stock price, analyst target, consensus forecast or reverse DCF was used.

# Required tables

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 5.23% | Target Q3 normalized margin approximately 5.1%; Costco FY2026 3.85%; higher Walmart margin requires service-mix success | Procurement scale, dense network and integrated membership/data/marketplace flywheel | 12.50% | Below Walmart model ROIC 17.38%, reported ROI 15.4%, Target ROIC 16.5% and Costco derived ROIC 40.69% |
| O2 | 4.30% | Costco 3.85%; consistent with mature scale retail but below successful Target service mix | Structural procurement and store/distribution scale only | 10.50% | Modest premium to `r`, below Walmart and Target observed returns |
| O3 | 2.70% | Deliberately below Costco and Target because density and purchasing moats fail | None | 9.33% | None; `R=r` |
| O4 | 4.18% | Near Costco 3.85% after a multi-year reset | Core U.S. purchasing and network scale; affected international/data barriers do not survive | 10.50% | Same conservative core-scale benchmark as O2 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $57.75 | $40.70 | $40.79 | $40.76 |
| O2 | $43.07 | $31.37 | $30.74 | $34.99 |
| O3 | $20.08 | $15.99 | $15.22 | $20.21 |
| O4 | $31.17 | $22.82 | $22.55 | $21.19 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Flywheel | 0.50 | $47.80 |
| O2 | Scale Retailer | 0.30 | $36.30 |
| O3 | Channel Erosion | 0.15 | $17.79 |
| O4 | Forced Reset | 0.05 | $26.37 |
| **Probability-weighted finding** | **Fair value per share** | **1.00** | **$38.78** |