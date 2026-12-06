# Cadence Design Systems, Inc. — model stage

**Constants —** `r = 0.0492 + 0.0441 = 0.0933` exactly: 4.92% nominal 10-year Treasury par yield on November 23, 2026 ([U.S. Treasury, 10-year column, November 23 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.41% November 1, 2026 trailing-12-month adjusted-payout U.S. implied ERP ([Damodaran/NYU Stern](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 24, 2026 [shell-sourced]; diluted shares 275.278 million [S]; excess assets $1,290.452 million [D]; `L = 32.042211%` [D]; units are USD millions except per-share values and percentages.

Labels: **S** sourced, **D** derived, **J** judgment. All sources were retrieved November 24, 2026.

## Modeling conventions

Period 1 runs from November 24, 2026 through November 24, 2027. It combines 37/92 of implied Q4 2026 and 328/365 of each outcome's FY2027 forecast. FY2026 guidance midpoint is $6,402.000 million revenue and 28.7% GAAP operating margin. Subtracting reported nine-month results gives implied Q4 revenue of $1,710.018 million and a 30.8192% GAAP operating margin. This uses guidance rather than annualizing Q3. IDs 3 and 4 deliberately depart downward from the current run rate because their defining causes begin in FY2027. [S4, S3; D]

“Core,” “IP” and “SD&A” are Cadence product categories, not reportable segments. Cadence reports one operating segment and no category profit. The category forecasts therefore use separate revenue paths but one consolidated GAAP-like operating margin. [S3]

Normalized net income equals `(operating income − interest on opening debt) × (1 − tax rate)`. Forecast other income is zero, removing cash interest, divestiture and investment gains. Operating margins include SBC and acquired-intangible amortization. SBC is shown but never added back. [S3; D]

Owner cash flow is:

`net income common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

Each year's net borrowing is `L × net investment`; a negative amount is debt repayment. Existing debt is assumed refinanced. All middle cases produce positive owner cash flow, so no owner shortfall or share issuance is required. The share count remains fixed as instructed.

The common period-end discount-factor sequence is 0.914662, 0.836607, 0.765212, 0.699911, 0.640182, 0.585550, 0.535580, 0.489875, 0.448070 and 0.409833. It was built by repeated decimal division, not a floating-point power function. The reproducible calculation is in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261124T202029Z-45fa/workings/03-model-dcf.ps1>).

## Outcome 1 — Platform convergence

Cadence sustains cross-category growth, absorbs acquisition costs and converts the integrated silicon-to-systems workflow into a durable barrier. Period-10 total growth is 4.77%, within 1.27 points of terminal `g = 3.5%`; the operating margin fades from its integration-period peak to 31.0%.

### Operating and owner-cash-flow schedule

| P | End | Core | IP | SD&A | Revenue | Op. margin | Op. income | Interest | Tax | NI common | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner CF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 4,920 | 1,096 | 1,196 | 7,212 | 31.0% | 2,235 | 126 | 569 | 1,539 | 649 | 447 | 238 | 114 | 144 | 16 | 1,506 | 1,377 |
| 2 | 2028-11-24 | 5,462 | 1,249 | 1,388 | 8,098 | 32.0% | 2,591 | 127 | 653 | 1,811 | 729 | 470 | 267 | 62 | 162 | 7 | 1,797 | 1,503 |
| 3 | 2029-11-24 | 6,008 | 1,411 | 1,582 | 9,001 | 33.0% | 2,970 | 127 | 739 | 2,104 | 792 | 486 | 288 | 63 | 180 | 14 | 2,073 | 1,586 |
| 4 | 2030-11-24 | 6,549 | 1,567 | 1,772 | 9,887 | 33.0% | 3,263 | 128 | 799 | 2,335 | 840 | 494 | 316 | 52 | 178 | 17 | 2,300 | 1,610 |
| 5 | 2031-11-24 | 7,072 | 1,708 | 1,949 | 10,729 | 32.8% | 3,519 | 129 | 848 | 2,543 | 880 | 494 | 333 | 47 | 172 | 19 | 2,503 | 1,602 |
| 6 | 2032-11-24 | 7,568 | 1,844 | 2,124 | 11,536 | 32.5% | 3,749 | 130 | 896 | 2,724 | 923 | 485 | 358 | 43 | 162 | 25 | 2,671 | 1,564 |
| 7 | 2033-11-24 | 8,022 | 1,973 | 2,294 | 12,289 | 32.0% | 3,932 | 131 | 931 | 2,870 | 959 | 467 | 369 | 38 | 147 | 28 | 2,811 | 1,505 |
| 8 | 2034-11-24 | 8,463 | 2,092 | 2,455 | 13,009 | 31.7% | 4,124 | 132 | 968 | 3,024 | 976 | 455 | 390 | 35 | 130 | 32 | 2,956 | 1,448 |
| 9 | 2035-11-24 | 8,886 | 2,207 | 2,602 | 13,695 | 31.3% | 4,286 | 134 | 997 | 3,156 | 993 | 452 | 411 | 45 | 110 | 36 | 3,079 | 1,380 |
| 10 | 2036-11-24 | 9,286 | 2,317 | 2,745 | 14,348 | 31.0% | 4,448 | 136 | 1,035 | 3,277 | 1,004 | 459 | 430 | 42 | 108 | 39 | 3,195 | 1,309 |

### Operating balance sheet

“Long-lived operating assets, net” includes PP&E, goodwill, acquired intangibles, deferred-tax and other operating assets, net of long-term operating liabilities. It rolls as opening balance plus capex and other reinvestment less D&A.

| P | Minimum cash | Current op. assets | Current op. liabilities | Long-lived op. assets, net | Invested capital | Debt | Operating equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 361 | 2,237 | 2,093 | 7,762 | 8,267 | 2,649 | 5,618 | 0.000000 |
| 2 | 405 | 2,512 | 2,350 | 7,722 | 8,289 | 2,656 | 5,633 | 0.000000 |
| 3 | 450 | 2,792 | 2,612 | 7,704 | 8,334 | 2,670 | 5,664 | 0.000000 |
| 4 | 494 | 3,066 | 2,879 | 7,704 | 8,386 | 2,687 | 5,699 | 0.000000 |
| 5 | 536 | 3,328 | 3,134 | 7,715 | 8,444 | 2,706 | 5,738 | 0.000000 |
| 6 | 577 | 3,578 | 3,382 | 7,749 | 8,522 | 2,731 | 5,791 | 0.000000 |
| 7 | 614 | 3,811 | 3,615 | 7,798 | 8,609 | 2,759 | 5,851 | 0.000000 |
| 8 | 650 | 4,035 | 3,840 | 7,863 | 8,709 | 2,791 | 5,918 | 0.000000 |
| 9 | 685 | 4,247 | 4,042 | 7,932 | 8,822 | 2,827 | 5,995 | 0.000000 |
| 10 | 717 | 4,450 | 4,235 | 8,011 | 8,943 | 2,866 | 6,078 | 0.000000 |

Period-11 NOPAT is $3,499 million. With `R = 18.0%`, 19.44% of NOPAT, or $680 million, is reinvested; $218 million is financed with borrowing. Period-11 owner cash flow is $2,932 million and terminal value is $50,289 million.

PV of periods 1–10 is $14,885 million; PV of terminal value is $20,610 million; excess assets are $1,290 million. Unfloored and floored equity value are both $36,785 million, or **$133.63 per share**.

## Outcome 2 — Core fortress

Core EDA and IP remain durable, while SD&A grows as an adjacency without forming a new barrier. Period-10 total growth is 3.86%, within 0.86 point of `g = 3.0%`; the operating margin settles at 30.0%.

### Operating and owner-cash-flow schedule

| P | End | Core | IP | SD&A | Revenue | Op. margin | Op. income | Interest | Tax | NI common | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner CF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 4,841 | 1,070 | 1,104 | 7,015 | 29.6% | 2,078 | 126 | 527 | 1,425 | 631 | 435 | 224 | 100 | 70 | -13 | 1,452 | 1,328 |
| 2 | 2028-11-24 | 5,277 | 1,177 | 1,181 | 7,635 | 30.0% | 2,290 | 126 | 574 | 1,591 | 687 | 443 | 237 | 43 | 76 | -28 | 1,650 | 1,380 |
| 3 | 2029-11-24 | 5,699 | 1,283 | 1,252 | 8,234 | 30.5% | 2,511 | 124 | 621 | 1,766 | 725 | 445 | 247 | 42 | 82 | -24 | 1,816 | 1,390 |
| 4 | 2030-11-24 | 6,098 | 1,385 | 1,315 | 8,798 | 30.5% | 2,683 | 123 | 653 | 1,907 | 765 | 440 | 264 | 22 | 79 | -24 | 1,958 | 1,371 |
| 5 | 2031-11-24 | 6,494 | 1,482 | 1,374 | 9,350 | 30.3% | 2,833 | 122 | 678 | 2,033 | 795 | 430 | 271 | 19 | 75 | -21 | 2,078 | 1,330 |
| 6 | 2032-11-24 | 6,884 | 1,571 | 1,429 | 9,884 | 30.2% | 2,985 | 121 | 709 | 2,155 | 830 | 415 | 287 | 15 | 69 | -14 | 2,185 | 1,279 |
| 7 | 2033-11-24 | 7,262 | 1,657 | 1,479 | 10,399 | 30.0% | 3,120 | 120 | 735 | 2,264 | 853 | 395 | 291 | 12 | 62 | -9 | 2,284 | 1,223 |
| 8 | 2034-11-24 | 7,626 | 1,740 | 1,523 | 10,889 | 30.0% | 3,267 | 120 | 763 | 2,384 | 871 | 381 | 305 | 9 | 54 | -4 | 2,393 | 1,172 |
| 9 | 2035-11-24 | 7,969 | 1,819 | 1,569 | 11,357 | 30.0% | 3,407 | 120 | 789 | 2,498 | 886 | 375 | 318 | 28 | 57 | 9 | 2,479 | 1,111 |
| 10 | 2036-11-24 | 8,287 | 1,891 | 1,616 | 11,795 | 30.0% | 3,539 | 120 | 820 | 2,598 | 885 | 377 | 330 | 26 | 59 | 12 | 2,572 | 1,054 |

### Operating balance sheet

| P | Minimum cash | Current op. assets | Current op. liabilities | Long-lived op. assets, net | Invested capital | Debt | Operating equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 351 | 2,176 | 2,035 | 7,687 | 8,178 | 2,620 | 5,558 | 0.000000 |
| 2 | 382 | 2,368 | 2,215 | 7,557 | 8,092 | 2,593 | 5,499 | 0.000000 |
| 3 | 412 | 2,554 | 2,389 | 7,442 | 8,018 | 2,569 | 5,449 | 0.000000 |
| 4 | 440 | 2,729 | 2,570 | 7,345 | 7,943 | 2,545 | 5,398 | 0.000000 |
| 5 | 468 | 2,900 | 2,750 | 7,261 | 7,878 | 2,524 | 5,354 | 0.000000 |
| 6 | 494 | 3,066 | 2,927 | 7,202 | 7,834 | 2,510 | 5,324 | 0.000000 |
| 7 | 520 | 3,225 | 3,100 | 7,160 | 7,805 | 2,501 | 5,304 | 0.000000 |
| 8 | 544 | 3,377 | 3,268 | 7,138 | 7,792 | 2,497 | 5,295 | 0.000000 |
| 9 | 568 | 3,522 | 3,409 | 7,138 | 7,820 | 2,506 | 5,314 | 0.000000 |
| 10 | 590 | 3,658 | 3,540 | 7,150 | 7,858 | 2,518 | 5,340 | 0.000000 |

Period-11 NOPAT is $2,770 million. With `R = 15.0%`, 20.0%, or $554 million, is reinvested; borrowing supplies $178 million. Period-11 owner cash flow is $2,302 million and terminal value is $36,361 million.

PV of periods 1–10 is $12,639 million; PV of terminal value is $14,902 million; excess assets are $1,290 million. Unfloored and floored equity value are both $28,831 million, or **$104.73 per share**.

## Outcome 3 — Workflow erosion

The core workflow moat fails, pricing and renewals weaken, and defensive spending delays margin adjustment. Revenue contracts in periods 4–5 before stabilizing. Period-10 growth equals `g = 2.0%`; the margin settles at 21.0%.

### Operating and owner-cash-flow schedule

| P | End | Core | IP | SD&A | Revenue | Op. margin | Op. income | Interest | Tax | NI common | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner CF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 4,603 | 1,009 | 1,077 | 6,689 | 26.5% | 1,772 | 126 | 444 | 1,201 | 602 | 435 | 201 | 178 | 100 | 14 | 1,172 | 1,072 |
| 2 | 2028-11-24 | 4,695 | 1,040 | 1,109 | 6,843 | 24.0% | 1,642 | 127 | 402 | 1,114 | 630 | 431 | 205 | 47 | 103 | -24 | 1,165 | 975 |
| 3 | 2029-11-24 | 4,695 | 1,050 | 1,120 | 6,865 | 21.0% | 1,442 | 126 | 342 | 974 | 652 | 412 | 192 | 2 | 103 | -37 | 1,052 | 805 |
| 4 | 2030-11-24 | 4,601 | 1,039 | 1,109 | 6,749 | 19.0% | 1,282 | 124 | 295 | 863 | 641 | 371 | 182 | -24 | 88 | -40 | 948 | 663 |
| 5 | 2031-11-24 | 4,555 | 1,039 | 1,109 | 6,703 | 19.0% | 1,274 | 122 | 288 | 864 | 623 | 335 | 174 | -24 | 74 | -36 | 939 | 601 |
| 6 | 2032-11-24 | 4,555 | 1,050 | 1,120 | 6,725 | 19.5% | 1,311 | 121 | 295 | 896 | 619 | 303 | 168 | -18 | 61 | -30 | 959 | 561 |
| 7 | 2033-11-24 | 4,601 | 1,066 | 1,137 | 6,803 | 20.0% | 1,361 | 119 | 304 | 937 | 612 | 272 | 170 | -7 | 48 | -20 | 979 | 524 |
| 8 | 2034-11-24 | 4,670 | 1,087 | 1,159 | 6,916 | 20.5% | 1,418 | 118 | 315 | 984 | 609 | 249 | 173 | -26 | 35 | -21 | 1,030 | 505 |
| 9 | 2035-11-24 | 4,763 | 1,109 | 1,183 | 7,054 | 21.0% | 1,481 | 117 | 327 | 1,037 | 607 | 233 | 176 | -25 | 35 | -15 | 1,068 | 479 |
| 10 | 2036-11-24 | 4,858 | 1,131 | 1,206 | 7,195 | 21.0% | 1,511 | 116 | 335 | 1,060 | 612 | 216 | 180 | 10 | 36 | 3 | 1,053 | 432 |

### Operating balance sheet

| P | Minimum cash | Current op. assets | Current op. liabilities | Long-lived op. assets, net | Invested capital | Debt | Operating equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 334 | 2,075 | 1,840 | 7,693 | 8,262 | 2,647 | 5,615 | 0.000000 |
| 2 | 342 | 2,122 | 1,849 | 7,570 | 8,186 | 2,623 | 5,563 | 0.000000 |
| 3 | 343 | 2,129 | 1,855 | 7,454 | 8,071 | 2,586 | 5,485 | 0.000000 |
| 4 | 337 | 2,093 | 1,837 | 7,352 | 7,946 | 2,546 | 5,400 | 0.000000 |
| 5 | 335 | 2,079 | 1,844 | 7,265 | 7,835 | 2,510 | 5,324 | 0.000000 |
| 6 | 336 | 2,086 | 1,870 | 7,191 | 7,743 | 2,481 | 5,262 | 0.000000 |
| 7 | 340 | 2,110 | 1,906 | 7,137 | 7,681 | 2,461 | 5,220 | 0.000000 |
| 8 | 346 | 2,145 | 1,972 | 7,095 | 7,614 | 2,440 | 5,174 | 0.000000 |
| 9 | 353 | 2,188 | 2,047 | 7,074 | 7,568 | 2,425 | 5,143 | 0.000000 |
| 10 | 360 | 2,232 | 2,088 | 7,074 | 7,578 | 2,428 | 5,150 | 0.000000 |

There is no qualifying moat beyond period 10, so `R = r = 9.33%`. Period-11 NOPAT is $1,171 million; 21.44%, or $251 million, is reinvested, with $80 million borrowing. Period-11 owner cash flow is $912 million and terminal value is $12,444 million.

PV of periods 1–10 is $6,617 million; PV of terminal value is $5,100 million; excess assets are $1,290 million. Unfloored and floored equity value are both $13,007 million, or **$47.25 per share**.

## Outcome 4 — Regulatory retreat

FY2027 IP revenue falls as China-linked access contracts, while the core moat survives in accessible markets. Compliance and geographic-remix costs depress the early margin. Period-10 growth is 3.0%, 0.5 point above `g = 2.5%`; the margin settles at 29.0%.

### Operating and owner-cash-flow schedule

| P | End | Core | IP | SD&A | Revenue | Op. margin | Op. income | Interest | Tax | NI common | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner CF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 4,444 | 897 | 1,067 | 6,409 | 25.6% | 1,642 | 126 | 424 | 1,091 | 577 | 417 | 205 | 122 | 77 | -4 | 1,100 | 1,006 |
| 2 | 2028-11-24 | 4,711 | 960 | 1,142 | 6,813 | 26.0% | 1,771 | 126 | 461 | 1,184 | 627 | 422 | 211 | 66 | 82 | -20 | 1,227 | 1,027 |
| 3 | 2029-11-24 | 5,041 | 1,037 | 1,233 | 7,311 | 27.0% | 1,974 | 125 | 499 | 1,350 | 673 | 424 | 219 | 42 | 88 | -24 | 1,400 | 1,071 |
| 4 | 2030-11-24 | 5,343 | 1,109 | 1,320 | 7,772 | 28.0% | 2,176 | 124 | 544 | 1,508 | 699 | 412 | 225 | 16 | 78 | -30 | 1,571 | 1,100 |
| 5 | 2031-11-24 | 5,664 | 1,176 | 1,399 | 8,238 | 28.0% | 2,307 | 123 | 568 | 1,616 | 725 | 395 | 231 | 22 | 74 | -22 | 1,663 | 1,065 |
| 6 | 2032-11-24 | 5,975 | 1,240 | 1,476 | 8,691 | 28.5% | 2,477 | 122 | 601 | 1,755 | 747 | 382 | 243 | 10 | 70 | -19 | 1,795 | 1,051 |
| 7 | 2033-11-24 | 6,274 | 1,302 | 1,550 | 9,126 | 29.0% | 2,647 | 121 | 631 | 1,894 | 767 | 365 | 246 | 6 | 64 | -16 | 1,927 | 1,032 |
| 8 | 2034-11-24 | 6,556 | 1,361 | 1,619 | 9,537 | 29.0% | 2,766 | 120 | 661 | 1,984 | 782 | 343 | 257 | -8 | 57 | -12 | 2,009 | 984 |
| 9 | 2035-11-24 | 6,786 | 1,409 | 1,676 | 9,870 | 29.0% | 2,862 | 119 | 686 | 2,057 | 800 | 326 | 267 | -6 | 49 | -5 | 2,068 | 927 |
| 10 | 2036-11-24 | 6,989 | 1,451 | 1,726 | 10,166 | 29.0% | 2,948 | 119 | 707 | 2,122 | 813 | 325 | 274 | 0 | 51 | 0 | 2,122 | 870 |

### Operating balance sheet

| P | Minimum cash | Current op. assets | Current op. liabilities | Long-lived op. assets, net | Invested capital | Debt | Operating equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 320 | 1,988 | 1,795 | 7,693 | 8,205 | 2,629 | 5,576 | 0.000000 |
| 2 | 341 | 2,113 | 1,875 | 7,563 | 8,142 | 2,609 | 5,533 | 0.000000 |
| 3 | 366 | 2,267 | 2,012 | 7,446 | 8,068 | 2,585 | 5,483 | 0.000000 |
| 4 | 389 | 2,410 | 2,162 | 7,337 | 7,975 | 2,555 | 5,419 | 0.000000 |
| 5 | 412 | 2,555 | 2,308 | 7,247 | 7,906 | 2,533 | 5,373 | 0.000000 |
| 6 | 435 | 2,696 | 2,461 | 7,177 | 7,847 | 2,514 | 5,332 | 0.000000 |
| 7 | 456 | 2,830 | 2,611 | 7,123 | 7,798 | 2,499 | 5,299 | 0.000000 |
| 8 | 477 | 2,958 | 2,767 | 7,094 | 7,761 | 2,487 | 5,275 | 0.000000 |
| 9 | 494 | 3,061 | 2,893 | 7,084 | 7,745 | 2,482 | 5,264 | 0.000000 |
| 10 | 508 | 3,153 | 3,001 | 7,084 | 7,745 | 2,482 | 5,263 | 0.000000 |

Period-11 NOPAT is $2,266 million. With `R = 14.0%`, 17.86%, or $405 million, is reinvested; borrowing supplies $130 million. Period-11 owner cash flow is $1,902 million and terminal value is $27,849 million.

PV of periods 1–10 is $10,133 million; PV of terminal value is $11,414 million; excess assets are $1,290 million. Unfloored and floored equity value are both $22,837 million, or **$82.96 per share**. It exceeds ID 3 because regulation removes regional business but does not destroy the core moat in accessible markets.

## Material assumptions

### Evidence register

- **S1 — U.S. Department of the Treasury:** [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), table header and November 23, 2026 row, 10-year column. Retrieved November 24, 2026.
- **S2 — Aswath Damodaran, NYU Stern:** [“Equity Risk Premiums” on Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 implied ERP line, trailing 12 months with adjusted payout. Retrieved November 24, 2026.
- **S3 — U.S. SEC/Cadence:** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), filed October 28, 2026. Locations: balance sheets, pp. 1–2; cash flows, p. 6; Note 3 product-category mix, pp. 9–10; Note 5 debt, pp. 12–13; Note 6 intangible amortization, pp. 13–14; Note 7 SBC, pp. 14–15; Note 10 other income, p. 16; Note 12 investments, pp. 18–19; Note 14 balance-sheet components, p. 20; Note 17 segment reporting, pp. 21–22; MD&A product mix and geography, pp. 28–29; tax and liquidity, pp. 34–35; Item 1A trade controls, pp. 40–44. Retrieved November 24, 2026.
- **S4 — U.S. SEC/Cadence:** [“Cadence Reports Third Quarter 2026 Financial Results,” Exhibit 99.01](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cdns10262026ex9901.htm), filed October 26, 2026. Locations: Q3 results and FY2026 outlook, lines 10–46; category highlights, lines 50–59; GAAP reconciliation, lines 87–138. Retrieved November 24, 2026.
- **S5 — U.S. SEC/Cadence:** [Form 10-K for fiscal 2025](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), dated February 18, 2026. Locations: consolidated income statements, p. 59; operating margin, p. 44; liquidity, pp. 46–47; income taxes, Note 8, pp. 82–85. Retrieved November 24, 2026.
- **S6 — Congressional Budget Office:** [“The Budget and Economic Outlook: 2026 to 2036”](https://www.cbo.gov/publication/62105), February 2026, Chapter 2, “Potential Output and Productivity”: real potential GDP growth of about 1.8% during 2031–2036. Retrieved November 24, 2026.
- **S7 — Federal Reserve Board:** [“Statement on Longer-Run Goals and Monetary Policy Strategy”](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm), reaffirmed January 27, 2026, longer-run 2% PCE inflation objective. Retrieved November 24, 2026.
- **S8 — U.S. SEC/Synopsys:** [Form 10-K for fiscal 2024](https://www.sec.gov/Archives/edgar/data/883241/000088324124000024/snps-20241031.htm), consolidated financial information: $6,127.4 million revenue and $1,355.7 million operating income, a 22.12% GAAP margin. Retrieved November 24, 2026.

| Assumption | Value and outcomes | Evidence and classification |
|---|---|---|
| Discount rate | 9.33% in every period and outcome; downside/upside sensitivities use 8.33% and 10.33%. | 4.92% + 4.41%, without intermediate rounding. **S1, S2; D** |
| Shares | 275.278 million, held constant. | Q3 diluted weighted-average shares. Latest basic shares were 274.379 million, but the policy requires diluted shares. SBC remains an expense despite the fixed denominator. **S3; S/D** |
| Excess assets | Cash $1,452.020 less 5% of TTM revenue minimum cash $306.605, plus $145.037 long-term investments = $1,290.452. | Cash and investments sourced from S3; 5% minimum is a judgment. Cadence says 85% of cash was foreign but discusses repatriation and does not identify a legally trapped amount. No post-September balance sheet exists, so no hypothetical October–November cash generation is added. The October repurchase authorization is not treated as cash spent. **S3; D/J** |
| Capital structure | Debt carrying value $2,633.242; operating invested capital $8,218.041; `L = 32.042211%`. | Debt is $150.000 revolver plus $2,483.242 carrying value of notes. Invested capital is debt plus $6,875.251 book equity less excess assets. **S3; D** |
| Interest | 4.8% on opening debt each year; existing maturities are refinanced. | Anchored to 4.2%, 4.3% and 4.7% notes and the SOFR-based revolver; nine-month interest expense was $97.124 million. Constant 4.8% is a judgment. **S3; J** |
| Liability classification | Senior notes and revolver are financing. Operating leases, deferred revenue, deferred taxes, employee/pension amounts and other accruals are operating. NQDC trust assets are netted against their matched employee obligation. | Cadence identifies $179.275 million long-term operating-lease liabilities and $221.483 million ROU assets. The defined-benefit AOCI balance is only $10.571 million. **S3; S/J** |
| FY2026/category base | FY2026 revenue $6,402.000; Core/IP/SD&A mix 69%/15%/16%. | Revenue guidance midpoint and reported category mix. Cadence warns that category allocation is estimated for remix contracts. **S3, S4; D** |
| ID 1 revenue growth | FY2027 Core/IP/SD&A: 12%/15%/18%. P2–P10: Core 11, 10, 9, 8, 7, 6, 5.5, 5, 4.5%; IP 14, 13, 11, 9, 8, 7, 6, 5.5, 5%; SD&A 16, 14, 12, 10, 9, 8, 7, 6, 5.5%. | Middle case of the weigh-stage platform-convergence cause. Q3 category growth was 20%/24%/30%, but those are management-reported quarterly comparisons and are faded materially. **S4; J** |
| ID 2 revenue growth | FY2027: 10%/12%/8%. P2–P10 Core 9, 8, 7, 6.5, 6, 5.5, 5, 4.5, 4%; IP 10, 9, 8, 7, 6, 5.5, 5, 4.5, 4%; SD&A 7, 6, 5, 4.5, 4, 3.5, 3, 3, 3%. | Core participation continues while acquired SD&A does not create exceptional cross-selling economics. **S3, S4; J** |
| ID 3 revenue growth | FY2027: 4%/5%/5%. P2–P10 Core 2, 0, -2, -1, 0, 1, 1.5, 2, 2%; IP and SD&A 3, 1, -1, 0, 1, 1.5, 2, 2, 2%. | Represents moat failure rather than a cyclical tail. The filing identifies combined competitors, foreign/open-source alternatives and customer-developed tools as risks. **S3; J** |
| ID 4 revenue growth | FY2027: Core 0%, IP -8%, SD&A 4%. P2–P10: Core 6, 7, 6, 6, 5.5, 5, 4.5, 3.5, 3%; IP and SD&A 7, 8, 7, 6, 5.5, 5, 4.5, 3.5, 3%. | China was 15% of nine-month revenue, and recent China growth was driven particularly by IP and hardware. The path represents partial regional loss offset by accessible-market growth. **S3; J** |
| Operating margins | P1–P10: ID1 30.98, 32, 33, 33, 32.8, 32.5, 32, 31.7, 31.3, 31%; ID2 29.63, 30, 30.5, 30.5, 30.3, 30.2, 30, 30, 30, 30%; ID3 26.50, 24, 21, 19, 19, 19.5, 20, 20.5, 21, 21%; ID4 25.62, 26, 27, 28, 28, 28.5, 29, 29, 29, 29%. | P1 is derived from implied Q4 plus each FY2027 margin. Cadence achieved 30.59% in FY2023; Synopsys achieved 22.12% in FY2024. Margins include SBC and amortization. **S4, S5, S8; D/J** |
| Tax | IDs 1–3: 27, 26.5, 26, 25.5, 25, 24.75, 24.5, 24.25, 24, 24%. ID4: 28, 28, 27, 26.5, 26, 25.5, 25, 25, 25, 25%. | FY2026 guidance is approximately 27%; FY2025 and FY2024 effective rates were 27.1% and 24.4%; federal statutory rate is 21%. Nine-month cash taxes of $448.605 million exceeded the $354.189 million provision, but this is treated as timing that normalizes through working capital rather than a permanent cash rate. Small NOLs do not support a material shield. **S3, S5; S/D/J** |
| ID 1 reinvestment ratios | P1–P10 SBC: 9, 9, 8.8, 8.5, 8.2, 8, 7.8, 7.5, 7.25, 7%; D&A: 6.2, 5.8, 5.4, 5, 4.6, 4.2, 3.8, 3.5, 3.3, 3.2%; capex: 3.3, 3.3, 3.2, 3.2, 3.1, 3.1, 3, 3, 3, 3%; operating WC: 7, 7, 7, 6.9, 6.8, 6.7, 6.6, 6.5, 6.5, 6.5%; other reinvestment: 2, 2, 2, 1.8, 1.6, 1.4, 1.2, 1, 0.8, 0.75%. | Ratios are judgments anchored to TTM SBC 8.86%, D&A 6.27%, capex 3.33% and volatile historical working-capital investment. Elevated D&A reflects the filed intangible-amortization schedule. Other reinvestment normalizes acquisitions and bought intangibles; it does not repeat Hexagon's $2.1 billion cash outlay. **S3, S5; J** |
| ID 2 reinvestment ratios | SBC: 9, 9, 8.8, 8.7, 8.5, 8.4, 8.2, 8, 7.8, 7.5%; D&A: same as ID1; capex: 3.2, 3.1, 3, 3, 2.9, 2.9, 2.8, 2.8, 2.8, 2.8%; WC: 7, 7, 7, 6.8, 6.6, 6.4, 6.2, 6, 6, 6%; other: 1, 1, 1, 0.9, 0.8, 0.7, 0.6, 0.5, 0.5, 0.5%. | Same historical anchors, with fewer successful platform acquisitions than ID1. **S3, S5; J** |
| ID 3 reinvestment ratios | SBC: 9, 9.2, 9.5, 9.5, 9.3, 9.2, 9, 8.8, 8.6, 8.5%; D&A: 6.5, 6.3, 6, 5.5, 5, 4.5, 4, 3.6, 3.3, 3%; capex: 3, 3, 2.8, 2.7, 2.6, 2.5, 2.5, 2.5, 2.5, 2.5%; WC: 8.5, 9, 9, 8.8, 8.5, 8.2, 8, 7.5, 7, 7%; other: 1.5, 1.5, 1.5, 1.3, 1.1, 0.9, 0.7, 0.5, 0.5, 0.5%. | Higher SBC and WC reflect talent-retention and weaker customer terms; other reinvestment represents defensive acquisitions. These are judgments, not disclosed plans. **S3; J** |
| ID 4 reinvestment ratios | SBC: 9, 9.2, 9.2, 9, 8.8, 8.6, 8.4, 8.2, 8.1, 8%; D&A: 6.5, 6.2, 5.8, 5.3, 4.8, 4.4, 4, 3.6, 3.3, 3.2%; capex: 3.2, 3.1, 3, 2.9, 2.8, 2.8, 2.7, 2.7, 2.7, 2.7%; WC: 8, 8.5, 8.5, 8.2, 8, 7.7, 7.4, 7, 6.7, 6.5%; other: 1.2, 1.2, 1.2, 1, 0.9, 0.8, 0.7, 0.6, 0.5, 0.5%. | Initial compliance, customer-diligence and geographic-redeployment burden, followed by normalization. **S3; J** |
| Operating balance sheet | Opening operating WC $390.802; opening long-lived net operating assets $7,827.239. Minimum cash is 5% of revenue; noncash current operating assets remain 31.014958% of revenue; operating liabilities are the plug needed to reach each outcome's net operating-WC ratio. | Opening amounts use September receivables, inventories, prepaids, AP/accruals and deferred revenue. Negative WC investment in some fade years is release of modeled working capital, not liquidation below the displayed balance. **S3; D/J** |
| Other reinvestment/R&D | R&D remains expensed inside operating margin. “Other reinvestment” is future acquisitions, purchased intangibles and similar cash investment. | Cadence reported $2,143.429 million acquisition cash spending and $6.975 million purchased intangibles in nine months 2026; these are episodic and not extrapolated. **S3; S/J** |
| One-offs | Investment/divestiture gains and cash interest income are excluded. The 2025 settlement loss is not repeated. The 2026 restructuring and acquisition burden remain reflected in the P1 guidance bridge, then normalize. | Cadence reported $88.611 million nine-month investment/divestiture gains, $41.802 million restructuring and $133.436 million other income. **S3, S5; S/J** |
| Terminal growth | ID1 3.5%; ID2 3.0%; ID3 2.0%; ID4 2.5%. | Reference nominal economic growth is about 3.8% from 1.8% real potential growth plus the 2% inflation objective. Outcome rates are at or below that reference. **S6, S7; J** |
| Terminal return on new capital | ID1 18%; ID2 15%; ID3 `r = 9.33%`; ID4 14%. | Cadence TTM NOPAT of $1,294.797 divided by average operating invested capital of $6,684.188 gives 19.371% historical ROIC. IDs 1, 2 and 4 retain a sufficiently large structural core moat but use haircuts to current ROIC; ID3 has no qualifying moat and therefore uses `R = r`. **S3, S5; D/J** |
| Cash since last balance sheet | September 30 cash and investments are carried to the valuation date. | No later balance sheet was public. The October 23 additional buyback authorization did not itself move cash, and assuming unreported Q4 cash generation would mix a forecast into excess assets. **S3, S4; J** |
| Key limitations | Segment economics, organic SD&A growth, renewal cohorts, price/volume, cash location restrictions and post-quarter cash are undisclosed. The aggregate balance-sheet roll cannot separately forecast every tax, lease or acquisition-accounting balance. | These omissions matter most to IDs 1 versus 2 and to the excess-asset estimate. A further 1% of revenue retained as minimum cash would reduce value directly by about $0.22 per share before small capital-structure effects. **S3; D/J** |

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---:|---:|---|---|---:|---|
| 1 | 31.0% | Cadence FY2023 GAAP margin 30.59%; 31% is a modest scale judgment | Structural core workflow, foundry, know-how and scale moats plus integrated silicon-to-systems strategic position | 18.0% | Cadence TTM ROIC 19.37%, haircut for maturity |
| 2 | 30.0% | Cadence FY2023 GAAP margin 30.59% | Structural Core EDA customer captivity, foundry position, know-how and scale; no new SD&A moat | 15.0% | Cadence TTM ROIC 19.37%, larger haircut because only the core earns excess returns |
| 3 | 21.0% | Synopsys FY2024 pre-Ansys GAAP margin 22.12% at similar revenue scale | None | 9.33% | None; `R = r` |
| 4 | 29.0% | Cadence FY2024 GAAP margin 29.10% | Core moat persists only in legally accessible markets; no regulatory moat | 14.0% | Cadence TTM ROIC 19.37%, haircut for geographic segmentation and compliance cost |

## Sensitivities

The rate sensitivities change only `r`; ID3's `R` changes with `r` because it has no moat, while the benchmark-backed `R` figures for IDs 1, 2 and 4 remain fixed. “Without new borrowing” holds opening debt constant and sets explicit and terminal new borrowing to zero. “Ratios held” fixes margin, D&A, capex and operating-WC ratios at period 3 from period 4 onward; other reinvestment follows the base path.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---:|---:|---:|---:|---:|
| 1 | $160.60 | $114.52 | $127.85 | $141.50 |
| 2 | $123.37 | $91.15 | $100.72 | $107.36 |
| 3 | $52.77 | $42.89 | $45.87 | $48.99 |
| 4 | $96.62 | $72.77 | $80.33 | $79.62 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---:|---|---:|---:|
| 1 | Platform convergence | 0.40 | $133.63 |
| 2 | Core fortress | 0.40 | $104.73 |
| 3 | Workflow erosion | 0.15 | $47.25 |
| 4 | Regulatory retreat | 0.05 | $82.96 |
| **Weighted** | **Probability-weighted fair value** | **1.00** | **$106.58** |