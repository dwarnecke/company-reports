# UBER model

**Constants —** `r = 0.0485 + 0.0441 = 0.0926` (**9.260000%**): newest nominal ten-year Treasury par yield **4.8500% on November 25, 2026**, [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026 table, November 25 row, ten-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), plus **4.4100%** implied U.S. equity premium on **November 1, 2026**, trailing twelve months and adjusted payout, [Aswath Damodaran/NYU, “Data Update 5,” November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444); valuation date **November 26, 2026**; diluted shares **2,050.324 million**; excess assets **$15,169 million**; debt share `L = $15,664 / $28,154 = 55.636854%`; units are **USD millions except rates and per-share values**. Sources retrieved November 26, 2026.

Periods 1–10 end each November 26 from 2027 through 2036. Cash occurs at period end. Forecast amounts are judgments derived from the sourced inputs. Expense abbreviations are cost of revenue (“CoR”), operations and support (“Ops”), sales and marketing (“S&M”), research and development (“R&D”), and general and administrative (“G&A”). Negative working-capital investment supplies cash. Rounded balance-sheet columns can differ by $1; the unrounded schedules balance exactly.

## O1 — Platform Orchestrator

### Operating schedule

| P | Mobility | Delivery | Freight | Revenue | CoR | Ops | S&M | R&D | G&A | D&A | EBIT | Margin | Interest | Tax expense | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35,035 | 27,028 | 7,860 | 69,923 | 38,807 | 3,846 | 6,643 | 5,594 | 3,916 | 979 | 10,139 | 14.5% | 666 | 2,274 | 7,056 |
| 2 | 40,290 | 48,623 | 8,646 | 97,559 | 56,584 | 5,073 | 8,780 | 7,610 | 4,390 | 1,951 | 13,170 | 13.5% | 1,064 | 2,905 | 9,017 |
| 3 | 45,931 | 55,430 | 9,424 | 110,785 | 63,701 | 5,539 | 9,417 | 8,309 | 4,985 | 2,216 | 16,618 | 15.0% | 1,123 | 3,719 | 11,540 |
| 4 | 51,902 | 62,636 | 10,178 | 124,716 | 71,088 | 5,986 | 9,977 | 8,980 | 5,113 | 2,370 | 21,202 | 17.0% | 1,184 | 4,804 | 14,909 |
| 5 | 58,130 | 70,152 | 10,891 | 139,173 | 78,633 | 6,402 | 10,438 | 9,742 | 5,706 | 2,505 | 25,747 | 18.5% | 1,241 | 5,881 | 18,252 |
| 6 | 63,943 | 77,167 | 11,544 | 152,654 | 85,486 | 6,869 | 10,991 | 10,381 | 6,564 | 2,595 | 29,768 | 19.5% | 1,216 | 6,852 | 21,265 |
| 7 | 69,059 | 83,341 | 12,121 | 164,521 | 91,802 | 7,239 | 11,516 | 10,858 | 6,745 | 2,632 | 33,727 | 20.5% | 1,216 | 7,803 | 24,214 |
| 8 | 73,202 | 88,341 | 12,606 | 174,149 | 96,827 | 7,488 | 11,842 | 11,320 | 7,488 | 2,612 | 36,571 | 21.0% | 1,257 | 8,475 | 26,302 |
| 9 | 76,496 | 92,317 | 13,047 | 181,860 | 100,750 | 7,638 | 12,185 | 11,639 | 8,002 | 2,546 | 39,100 | 21.5% | 1,303 | 9,071 | 28,151 |
| 10 | 79,174 | 95,548 | 13,439 | 188,160 | 103,864 | 7,715 | 12,230 | 11,854 | 8,467 | 2,634 | 41,395 | 22.0% | 1,351 | 9,611 | 29,825 |

### Owner cash and balance sheet

| P | Cash tax | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Operating assets | Operating liabilities | Debt | Equity | DTA |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 853 | 979 | 559 | (1,606) | 12,300 | 7,986 | 4,767 | 64,954 | 24,823 | 23,650 | 16,482 | 8,697 |
| 2 | 1,271 | 1,951 | 1,561 | (2,114) | 2,500 | (2) | 9,019 | 74,273 | 34,146 | 23,647 | 16,480 | 7,063 |
| 3 | 1,859 | 2,216 | 1,994 | (1,702) | 2,000 | 42 | 11,506 | 77,870 | 37,667 | 23,690 | 16,514 | 5,203 |
| 4 | 2,802 | 2,370 | 2,494 | (1,726) | 1,500 | (57) | 14,954 | 81,258 | 41,156 | 23,633 | 16,468 | 3,202 |
| 5 | 3,921 | 2,505 | 2,783 | (2,250) | 1,113 | (477) | 18,633 | 84,475 | 45,231 | 23,156 | 16,088 | 1,241 |
| 6 | 5,139 | 2,595 | 2,900 | (1,511) | 1,221 | 9 | 21,258 | 88,109 | 48,849 | 23,165 | 16,095 | — |
| 7 | 6,502 | 2,632 | 2,961 | (237) | 1,316 | 783 | 23,589 | 93,314 | 52,647 | 23,948 | 16,719 | — |
| 8 | 7,769 | 2,612 | 2,961 | (193) | 1,393 | 862 | 25,615 | 97,944 | 55,728 | 24,810 | 17,407 | — |
| 9 | 8,882 | 2,546 | 2,910 | (154) | 1,455 | 926 | 27,413 | 102,076 | 58,195 | 25,736 | 18,145 | — |
| 10 | 9,611 | 2,634 | 3,011 | (126) | 1,505 | 977 | 29,046 | 105,847 | 60,211 | 26,713 | 18,924 | — |

Period-11 NOPAT is **$32,561.4 million**. At `g=3.5%`, `R=15.0%`, the required reinvestment is **$7,597.7 million**, or **23.33% of NOPAT**. Period-11 owner cash is **$27,495.1 million**, giving a period-10 terminal value of **$477,346.0 million**.

Explicit cash-flow PV is **$105,332.9 million**, terminal-value PV is **$196,888.9 million**, and excess assets are **$15,169.0 million**. Unfloored and floored equity value are both **$317,390.8 million**, or **$154.80 per share**.

## O2 — Hybrid Marketplace

### Operating schedule

| P | Mobility | Delivery | Freight | Revenue | CoR | Ops | S&M | R&D | G&A | D&A | EBIT | Margin | Interest | Tax expense | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34,753 | 26,603 | 7,728 | 69,083 | 38,341 | 3,800 | 6,563 | 5,527 | 4,007 | 967 | 9,879 | 14.3% | 666 | 2,211 | 6,862 |
| 2 | 39,271 | 46,295 | 8,269 | 93,834 | 54,893 | 4,973 | 8,633 | 7,413 | 4,035 | 1,877 | 12,011 | 12.8% | 1,039 | 2,633 | 8,172 |
| 3 | 43,983 | 51,387 | 8,765 | 104,136 | 60,399 | 5,415 | 9,372 | 8,018 | 4,270 | 2,083 | 14,579 | 14.0% | 1,080 | 3,240 | 10,054 |
| 4 | 48,381 | 56,526 | 9,203 | 114,111 | 65,614 | 5,820 | 9,928 | 8,558 | 4,679 | 2,168 | 17,345 | 15.2% | 1,111 | 3,896 | 12,091 |
| 5 | 52,736 | 61,614 | 9,571 | 123,921 | 70,635 | 6,196 | 10,409 | 9,046 | 5,329 | 2,231 | 20,075 | 16.2% | 1,132 | 4,546 | 14,109 |
| 6 | 56,954 | 66,543 | 9,954 | 133,451 | 75,400 | 6,539 | 10,943 | 9,475 | 6,139 | 2,269 | 22,687 | 17.0% | 1,086 | 5,184 | 16,089 |
| 7 | 60,941 | 71,201 | 10,303 | 142,445 | 79,769 | 6,837 | 11,396 | 9,829 | 7,407 | 2,279 | 24,928 | 17.5% | 1,046 | 5,732 | 17,787 |
| 8 | 64,293 | 75,117 | 10,612 | 150,021 | 83,712 | 7,051 | 11,702 | 10,051 | 8,251 | 2,250 | 27,004 | 18.0% | 1,017 | 6,237 | 19,355 |
| 9 | 66,865 | 78,121 | 10,930 | 155,916 | 86,534 | 7,172 | 11,850 | 10,290 | 9,355 | 2,339 | 28,377 | 18.2% | 1,010 | 6,568 | 20,383 |
| 10 | 68,871 | 80,465 | 11,258 | 160,594 | 88,327 | 7,227 | 12,045 | 10,439 | 10,439 | 2,409 | 29,710 | 18.5% | 1,011 | 6,888 | 21,375 |

### Owner cash and balance sheet

| P | Cash tax | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Operating assets | Operating liabilities | Debt | Equity | DTA |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 829 | 967 | 484 | (1,538) | 11,300 | 7,432 | 5,015 | 63,660 | 24,525 | 23,096 | 16,040 | 8,736 |
| 2 | 1,152 | 1,877 | 1,314 | (1,878) | 1,800 | (357) | 8,456 | 71,336 | 32,842 | 22,739 | 15,755 | 7,255 |
| 3 | 1,620 | 2,083 | 1,562 | (1,408) | 1,000 | (517) | 10,466 | 72,971 | 35,406 | 22,222 | 15,343 | 5,635 |
| 4 | 2,273 | 2,168 | 1,712 | (1,302) | 571 | (661) | 12,618 | 74,034 | 37,657 | 21,561 | 14,816 | 4,012 |
| 5 | 3,031 | 2,231 | 1,735 | (1,712) | 620 | (883) | 14,813 | 75,064 | 40,274 | 20,678 | 14,112 | 2,496 |
| 6 | 3,888 | 2,269 | 1,735 | (1,487) | 667 | (753) | 16,689 | 76,141 | 42,704 | 19,925 | 13,511 | 1,200 |
| 7 | 4,776 | 2,279 | 1,709 | (1,135) | 712 | (552) | 18,228 | 78,026 | 45,582 | 19,373 | 13,071 | 245 |
| 8 | 5,717 | 2,250 | 1,650 | (396) | 750 | (137) | 19,464 | 80,204 | 48,007 | 19,235 | 12,962 | — |
| 9 | 6,431 | 2,339 | 1,715 | (118) | 780 | 21 | 20,366 | 82,128 | 49,893 | 19,257 | 12,979 | — |
| 10 | 6,888 | 2,409 | 1,767 | (94) | 803 | 37 | 21,345 | 83,692 | 51,390 | 19,294 | 13,008 | — |

Period-11 NOPAT is **$23,256.9 million**. At `g=3.0%`, `R=13.0%`, reinvestment is **$5,367.0 million**, or **23.08% of NOPAT**. Period-11 owner cash is **$19,656.3 million**, and terminal value is **$313,999.0 million**.

Explicit PV is **$85,247.7 million**, terminal PV **$129,513.9 million**, and equity value including excess assets **$229,930.6 million**, or **$112.14 per share**, unfloored and floored.

## O3 — Regulated Network

### Operating schedule

| P | Mobility | Delivery | Freight | Revenue | CoR | Ops | S&M | R&D | G&A | D&A | EBIT | Margin | Interest | Tax expense | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 33,623 | 25,965 | 7,530 | 67,118 | 38,257 | 4,027 | 6,376 | 5,235 | 3,893 | 940 | 8,390 | 12.5% | 666 | 1,854 | 5,753 |
| 2 | 36,313 | 44,042 | 7,831 | 88,186 | 52,912 | 5,468 | 7,937 | 6,614 | 4,233 | 1,764 | 9,260 | 10.5% | 1,067 | 1,966 | 6,102 |
| 3 | 38,129 | 46,684 | 8,066 | 92,879 | 55,728 | 5,851 | 8,359 | 6,687 | 5,108 | 1,858 | 9,288 | 10.0% | 1,163 | 1,950 | 6,051 |
| 4 | 39,273 | 49,019 | 8,308 | 96,599 | 57,477 | 6,086 | 8,694 | 6,762 | 5,506 | 1,932 | 10,143 | 10.5% | 1,260 | 2,132 | 6,616 |
| 5 | 40,451 | 50,979 | 8,557 | 99,988 | 58,993 | 6,199 | 8,799 | 6,799 | 6,299 | 1,900 | 10,999 | 11.0% | 1,331 | 2,320 | 7,201 |
| 6 | 41,664 | 52,509 | 8,814 | 102,987 | 60,248 | 6,282 | 8,960 | 6,900 | 6,900 | 1,854 | 11,844 | 11.5% | 1,329 | 2,524 | 7,831 |
| 7 | 42,914 | 54,084 | 9,079 | 106,077 | 61,525 | 6,365 | 9,123 | 7,001 | 7,425 | 1,909 | 12,729 | 12.0% | 1,332 | 2,735 | 8,489 |
| 8 | 44,202 | 55,706 | 9,351 | 109,259 | 63,370 | 6,556 | 9,287 | 7,102 | 7,867 | 1,967 | 13,111 | 12.0% | 1,338 | 2,826 | 8,769 |
| 9 | 45,528 | 57,378 | 9,585 | 112,490 | 65,244 | 6,749 | 9,562 | 7,312 | 8,099 | 2,025 | 13,499 | 12.0% | 1,350 | 2,916 | 9,049 |
| 10 | 46,666 | 58,812 | 9,824 | 115,302 | 66,875 | 6,918 | 9,801 | 7,495 | 8,302 | 2,075 | 13,836 | 12.0% | 1,363 | 2,994 | 9,290 |

### Owner cash and balance sheet

| P | Cash tax | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Operating assets | Operating liabilities | Debt | Equity | DTA |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 772 | 940 | 537 | (497) | 11,300 | 8,056 | 3,409 | 63,413 | 23,156 | 23,720 | 16,537 | 9,037 |
| 2 | 983 | 1,764 | 1,323 | (187) | 2,000 | 763 | 5,493 | 70,731 | 29,101 | 24,483 | 17,146 | 8,054 |
| 3 | 1,137 | 1,858 | 1,579 | 69 | 1,500 | 718 | 5,479 | 72,177 | 29,257 | 25,201 | 17,719 | 7,241 |
| 4 | 1,421 | 1,932 | 1,642 | (228) | 773 | 142 | 6,503 | 72,638 | 29,463 | 25,343 | 17,832 | 6,530 |
| 5 | 1,740 | 1,900 | 1,600 | (563) | 800 | (35) | 7,229 | 73,108 | 29,996 | 25,308 | 17,804 | 5,950 |
| 6 | 2,103 | 1,854 | 1,545 | (406) | 824 | 61 | 7,783 | 73,603 | 30,381 | 25,369 | 17,852 | 5,530 |
| 7 | 2,507 | 1,909 | 1,485 | (212) | 849 | 118 | 8,395 | 74,726 | 31,293 | 25,487 | 17,946 | 5,302 |
| 8 | 2,767 | 1,967 | 1,530 | (43) | 874 | 219 | 8,594 | 76,059 | 32,231 | 25,706 | 18,121 | 5,243 |
| 9 | 2,916 | 2,025 | 1,575 | 16 | 900 | 259 | 8,842 | 77,478 | 33,185 | 25,965 | 18,328 | 5,243 |
| 10 | 2,994 | 2,075 | 1,614 | 14 | 922 | 264 | 9,079 | 78,783 | 34,014 | 26,230 | 18,539 | 5,243 |

Period-11 NOPAT is **$10,778.5 million**. At `g=2.5%`, `R=11.0%`, reinvestment is **$2,449.7 million**, or **22.73% of NOPAT**. Period-11 owner cash is **$8,450.5 million**, and terminal value is **$125,007.7 million**.

Explicit PV is **$42,179.2 million**, terminal PV **$51,561.4 million**, and equity value **$108,909.6 million**, or **$53.12 per share**, unfloored and floored.

## O4 — Autonomy Bypass

### Operating schedule

| P | Mobility | Delivery | Freight | Revenue | CoR | Ops | S&M | R&D | G&A | D&A | EBIT | Margin | Interest | Tax expense | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34,470 | 26,603 | 7,728 | 68,801 | 38,391 | 3,784 | 6,536 | 5,642 | 3,853 | 963 | 9,632 | 14.0% | 666 | 2,152 | 6,678 |
| 2 | 37,917 | 45,263 | 8,192 | 91,372 | 53,909 | 5,117 | 8,680 | 7,310 | 3,472 | 1,919 | 10,965 | 12.0% | 1,083 | 2,372 | 7,360 |
| 3 | 39,813 | 49,789 | 8,601 | 98,204 | 58,922 | 5,598 | 9,035 | 7,660 | 3,928 | 2,259 | 10,802 | 11.0% | 1,176 | 2,310 | 7,170 |
| 4 | 39,813 | 53,772 | 8,945 | 102,531 | 62,544 | 5,947 | 9,228 | 7,690 | 4,306 | 2,563 | 10,253 | 10.0% | 1,317 | 2,145 | 6,656 |
| 5 | 37,823 | 56,999 | 9,214 | 104,035 | 64,502 | 6,242 | 9,155 | 7,595 | 4,369 | 2,809 | 9,363 | 9.0% | 1,486 | 1,890 | 5,867 |
| 6 | 34,797 | 59,849 | 9,490 | 104,135 | 65,605 | 6,456 | 8,852 | 7,498 | 4,478 | 2,916 | 8,331 | 8.0% | 1,568 | 1,623 | 5,037 |
| 7 | 32,709 | 62,243 | 9,727 | 104,679 | 65,948 | 6,490 | 8,688 | 7,432 | 4,815 | 2,931 | 8,374 | 8.0% | 1,623 | 1,620 | 5,029 |
| 8 | 31,728 | 64,110 | 9,971 | 105,808 | 66,130 | 6,454 | 8,676 | 7,407 | 5,290 | 2,857 | 8,994 | 8.5% | 1,676 | 1,756 | 5,450 |
| 9 | 31,728 | 65,713 | 10,170 | 107,610 | 66,718 | 6,457 | 8,609 | 7,533 | 5,811 | 2,798 | 9,685 | 9.0% | 1,727 | 1,910 | 5,927 |
| 10 | 32,362 | 67,027 | 10,373 | 109,762 | 68,053 | 6,586 | 8,781 | 7,683 | 6,037 | 2,744 | 9,879 | 9.0% | 1,777 | 1,944 | 6,034 |

### Owner cash and balance sheet

| P | Cash tax | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Operating assets | Operating liabilities | Debt | Equity | DTA |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 807 | 963 | 688 | (1,491) | 12,800 | 8,408 | 4,053 | 65,315 | 24,424 | 24,072 | 16,819 | 8,773 |
| 2 | 1,038 | 1,919 | 1,827 | (1,667) | 3,000 | 691 | 6,809 | 74,113 | 31,980 | 24,763 | 17,369 | 7,439 |
| 3 | 1,155 | 2,259 | 2,455 | (378) | 3,000 | 1,568 | 5,919 | 77,849 | 32,898 | 26,331 | 18,620 | 6,284 |
| 4 | 1,251 | 2,563 | 3,076 | 45 | 3,000 | 1,979 | 5,078 | 81,318 | 32,810 | 28,310 | 20,198 | 5,390 |
| 5 | 1,260 | 2,809 | 3,121 | 395 | 2,081 | 1,551 | 4,630 | 83,027 | 31,731 | 29,862 | 21,435 | 4,760 |
| 6 | 1,217 | 2,916 | 3,124 | (406) | 2,083 | 1,049 | 4,201 | 84,422 | 31,241 | 30,910 | 22,271 | 4,354 |
| 7 | 1,350 | 2,931 | 2,931 | (270) | 2,094 | 1,015 | 4,220 | 86,409 | 31,404 | 31,925 | 23,080 | 4,084 |
| 8 | 1,610 | 2,857 | 2,645 | (146) | 2,116 | 978 | 4,670 | 88,506 | 31,742 | 32,903 | 23,860 | 3,938 |
| 9 | 1,870 | 2,798 | 2,367 | (40) | 2,152 | 936 | 5,181 | 90,728 | 32,283 | 33,839 | 24,606 | 3,898 |
| 10 | 1,944 | 2,744 | 2,195 | — | 2,195 | 916 | 5,304 | 93,020 | 32,929 | 34,755 | 25,337 | 3,898 |

Period-11 NOPAT is **$7,657.9 million**. Because this outcome has no company-wide moat beyond period 10, `R=r=9.26%`; at `g=2.0%`, reinvestment is **$1,654.0 million**, or **21.60% of NOPAT**. Period-11 owner cash is **$5,412.0 million**, and terminal value is **$74,545.5 million**.

Explicit PV is **$32,048.8 million**, terminal PV **$30,747.5 million**, and equity value **$77,965.2 million**, or **$38.03 per share**, unfloored and floored.

## O5 — Acquisition Repair

### Operating schedule

| P | Mobility | Delivery | Freight | Revenue | CoR | Ops | S&M | R&D | G&A | D&A | EBIT | Margin | Interest | Tax expense | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34,470 | 26,390 | 7,728 | 68,588 | 38,409 | 3,841 | 6,516 | 5,487 | 4,047 | 1,029 | 9,259 | 13.5% | 666 | 2,062 | 6,401 |
| 2 | 37,917 | 43,210 | 8,114 | 89,241 | 54,437 | 5,354 | 8,924 | 7,139 | 4,194 | 2,053 | 7,139 | 8.0% | 1,119 | 1,445 | 4,484 |
| 3 | 40,572 | 42,345 | 8,277 | 91,194 | 56,540 | 5,928 | 9,575 | 7,295 | 4,104 | 2,280 | 5,472 | 6.0% | 1,335 | 993 | 3,081 |
| 4 | 42,600 | 42,345 | 8,442 | 93,388 | 57,433 | 6,070 | 9,339 | 7,284 | 4,389 | 2,335 | 6,537 | 7.0% | 1,624 | 1,179 | 3,659 |
| 5 | 44,730 | 43,616 | 8,695 | 97,041 | 59,195 | 6,114 | 9,219 | 7,375 | 4,561 | 2,329 | 8,249 | 8.5% | 1,805 | 1,546 | 4,799 |
| 6 | 46,967 | 45,360 | 8,956 | 101,283 | 61,276 | 6,077 | 9,115 | 7,495 | 4,862 | 2,330 | 10,128 | 10.0% | 1,852 | 1,986 | 6,165 |
| 7 | 48,845 | 47,175 | 9,225 | 105,245 | 63,147 | 6,104 | 9,156 | 7,578 | 5,367 | 2,315 | 11,577 | 11.0% | 1,785 | 2,350 | 7,293 |
| 8 | 50,555 | 48,826 | 9,502 | 108,883 | 65,112 | 6,097 | 9,146 | 7,731 | 5,444 | 2,287 | 13,066 | 12.0% | 1,719 | 2,723 | 8,451 |
| 9 | 52,072 | 50,291 | 9,739 | 112,102 | 66,925 | 6,166 | 9,192 | 7,847 | 5,717 | 2,242 | 14,013 | 12.5% | 1,653 | 2,966 | 9,206 |
| 10 | 53,373 | 51,548 | 9,983 | 114,904 | 68,368 | 6,320 | 9,192 | 8,043 | 5,745 | 2,298 | 14,938 | 13.0% | 1,670 | 3,184 | 9,881 |

### Owner cash and balance sheet

| P | Cash tax | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Operating assets | Operating liabilities | Debt | Equity | DTA |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 773 | 1,029 | 549 | (1,428) | 12,000 | 7,884 | 4,193 | 64,298 | 24,349 | 23,548 | 16,401 | 8,829 |
| 2 | 662 | 2,053 | 1,606 | (167) | 4,000 | 1,884 | 2,982 | 74,571 | 31,234 | 25,433 | 17,903 | 8,046 |
| 3 | 538 | 2,280 | 2,006 | 1,330 | 4,000 | 2,813 | 838 | 79,398 | 31,006 | 28,246 | 20,146 | 7,591 |
| 4 | 737 | 2,335 | 2,148 | 492 | 3,000 | 1,839 | 2,193 | 82,515 | 30,818 | 30,085 | 21,613 | 7,149 |
| 5 | 1,095 | 2,329 | 2,135 | (415) | 2,000 | 774 | 4,182 | 84,142 | 31,053 | 30,859 | 22,230 | 6,698 |
| 6 | 1,573 | 2,330 | 2,026 | (371) | 1,013 | 188 | 6,015 | 84,824 | 31,398 | 31,047 | 22,380 | 6,284 |
| 7 | 2,056 | 2,315 | 1,894 | (254) | 1,052 | 210 | 7,126 | 85,377 | 31,574 | 31,257 | 22,547 | 5,990 |
| 8 | 2,553 | 2,287 | 1,742 | (134) | 1,089 | 228 | 8,269 | 85,790 | 31,576 | 31,485 | 22,729 | 5,820 |
| 9 | 2,966 | 2,242 | 1,682 | 32 | 1,121 | 330 | 8,943 | 87,316 | 32,509 | 31,815 | 22,992 | 5,820 |
| 10 | 3,184 | 2,298 | 1,724 | 28 | 1,149 | 335 | 9,614 | 88,732 | 33,322 | 32,150 | 23,259 | 5,820 |

Period-11 NOPAT is **$11,636.3 million**. At `g=2.5%`, `R=11.0%`, reinvestment is **$2,644.6 million**, or **22.73% of NOPAT**. Period-11 owner cash is **$8,973.2 million**, and terminal value is **$132,740.3 million**.

Explicit PV is **$30,638.1 million**, terminal PV **$54,750.8 million**, and equity value **$100,557.9 million**, or **$49.04 per share**, unfloored and floored.

## Material assumptions and evidence

“**S**” means sourced, “**D**” derived from sourced inputs, and “**J**” judgment. All cited sources were retrieved November 26, 2026.

### Forecast foundation and valuation mechanics

- **Period 1 construction — all outcomes, D/J.** Period 1 is one month at the Q4 2026 run rate plus eleven months at the applicable FY2027 run rate, not the TTM baseline. Q4 annualized segment revenue is **Mobility $30,800 million, Delivery $23,200 million, and Freight $7,200 million**, derived as judgments from Q3 revenue of $7,520 million, $5,488 million and $1,758 million and management’s Q4 Gross Bookings guidance of $63.25–$65.25 billion. Source: Uber, [“Uber Announces Results for Third Quarter 2026,” guidance and segment tables](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-Announces-Results-for-Third-Quarter-2026/), Financial and Operational Highlights and segment results.

- **Latest balance sheet — all outcomes, S/D.** Opening debt is **$15,664 million** carrying value; unrestricted cash and short-term investments are **$10,068 million**; investments are **$7,975 million**; Uber stockholders’ equity is **$27,659 million**; deferred tax assets are **$10,118 million**; restricted insurance-related assets and insurance reserves remain operating. Source: Uber, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000041/uber-20260930.htm), Consolidated Balance Sheet, HTML lines 170–217, and Notes 2, 3 and 5.

- **Cash movements after September 30 — all outcomes, J.** No primary source available by November 26 established a material post-quarter cash settlement. The September 30 balance is therefore used. Tender acceptances are not treated as cash settlement. Announced acquisition payments and financing are included in period 1.

- **Excess assets — all outcomes, D/J.** Excess assets are `(unrestricted cash and short investments $10,068 − minimum operating cash $3,000) + investments $7,975 + non-Delivery-Hero equity-method investments $126 = $15,169 million`. The $3,000 million minimum is a judgment. Restricted cash and investments are excluded. The **$3,372 million Delivery Hero direct stake** and **$1,477 million derivative position** are committed to the proposed transaction and are not added again. Full book-value recovery and no tax leakage are favorable assumptions.

- **Invested capital and borrowing — all outcomes, D/J.** Adjusted invested capital is `$15,664 debt + $27,659 equity − $15,169 excess assets = $28,154 million`; hence `L=55.636854%`. Each period borrows `L × net investment`, except period 1, where announced acquisition funding is modeled separately. Debt is never allowed below zero.

- **Acquisition funding — all outcomes, J based on S.** Period 1 includes **$8,000 million borrowing**, within the arranged €14.2 billion bridge and €4.0 billion term facilities. The modeled **$10,300 million net Delivery Hero/ezCater cash economics** reflects the offer, existing direct and derivative holdings, expected disposal proceeds, and the $2.3 billion ezCater cash price. This is uncertain because final acceptances, disposal timing, the SSW purchaser loan and transaction costs were not settled. Sources: Uber, [Delivery Hero transaction Form 8-K exhibit](https://www.sec.gov/Archives/edgar/data/1543151/000155278126000382/e26302_ex99-2.htm), transaction value, synergy and financing sections, HTML lines 56, 99 and 105–106; Uber, [“Uber to Acquire ezCater,” transaction overview](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-to-Acquire-ezCater-as-it-Brings-Catering-to-Uber-Eats/default.aspx).

- **Delivery Hero consolidation — all outcomes, D/J.** Closing is assumed late enough that period 1 contains no target revenue and period 2 contains a full year. Period-2 acquired Delivery revenue is **$17,000 million O1; $16,500 million O2; $16,000 million O3/O4; and $15,500 million O5**. The range is derived from Delivery Hero’s €4.348 billion Q3 revenue, 2026 growth guidance and the retained/acquired share of bookings, translated at **$1.0975 per euro on November 26, 2026**. Sources: Delivery Hero, [Q3 2026 trading update, revenue and outlook tables](https://ir.deliveryhero.com/news/delivery-hero-erreicht-in-q3-eine-milliarde-bestellungen-wachstum-beschleunigt-sich-weiter-jahresprognose-angehoben/570346a6-5fee-4330-b7e1-b5a40b8b9d4c), lines 159–200; [ECB euro reference rates, November 26, 2026](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html). Principal-versus-agent presentation makes this less reliable than Gross Bookings.

- **Net income — all outcomes, J/D.** `EBIT − interest − 24% book tax`, followed by a **2% noncontrolling-interest allocation** of positive post-tax earnings. Investment income, interest income, investment marks and valuation-allowance releases are excluded. The 24% tax rate combines the 21% U.S. federal rate with state and foreign taxes. Source: Uber, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000015/uber-20251231.htm), Note 12, Income Taxes, HTML lines 3505–3600.

- **Cash tax and DTA — all outcomes, J based on S.** O1/O2/O4 cash-tax rates are **9%, 10.5%, 12%, 14%, 16%, 18%, 20%, 22%, 23.5%, 24%**. O3 uses **10%, 12%, 14%, 16%, 18%, 20%, 22%, 23.5%, 24%, 24%**; O5 uses **9%, 11%, 13%, 15%, 17%, 19%, 21%, 22.5%, 24%, 24%**. The difference from book tax consumes the opening DTA; it cannot create benefits after the DTA is exhausted. Evidence includes $10.118 billion of DTAs, $345 million of 2025 cash taxes, and substantial federal, state and foreign NOLs in the 2025 10-K, Note 12.

- **Interest — all outcomes, J based on S.** Interest is charged on opening debt. O1–O4 refinancing rates are **4.25%, 4.50%, 4.75%, 5.00%, then 5.25%**; O5 uses **4.25%, 4.75%, 5.25%, 5.75%, 6.00%, 6.00%, 5.75%, 5.50%, 5.25%, 5.25%**. Existing debt is refinanced. These rates bracket Uber’s filed coupons and penalize the repair outcome. Source: Q3 2026 10-Q, Note 5, Long-Term Debt.

- **Liability classification — all outcomes, J based on S.** Notes, converts and acquisition facilities are financing. Operating leases, insurance reserves, legal accruals and associated restricted assets are operating. Funding tied directly to an insurance or operating asset is netted within operations. No separately material pension liability was disclosed.

- **Owner cash — all outcomes, D.** `Normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`. SBC remains an expense inside the cost ratios and is never added back. Diluted shares remain **2,050.324 million**, so owner shortfalls are borne without share issuance. The share input is sourced from the Q3 2026 10-Q, Notes 7 and 9.

- **Operating balance sheet — all outcomes, J/D.** Opening normalized operating working capital is **negative $2,262 million**, and opening net fixed operating assets are **$22,001 million**. Gross operating assets are 32% of revenue initially, fading to 30%; O5 temporarily rises to 34%. Operating liabilities are the residual required to reach each outcome’s working-capital ratio. Net fixed assets roll as `opening net fixed assets + capex + other reinvestment − D&A`; the DTA rolls down by cash-tax benefits; equity is the balancing amount. This is an arithmetic operating-balance-sheet control, not an independent forecast of retained earnings.

- **Terminal value — all outcomes, D/J.** Period-11 investment is `(g/R) × period-11 NOPAT`; owner cash is `period-11 net income − investment + L × investment`; terminal value is `owner cash/(r−g)`. The no-moat O4 uses `R=r`, including under discount-rate sensitivities. The other outcomes’ R values are fixed benchmarks above r.

- **Reproducibility.** All arithmetic is `[decimal]`; discount factors use repeated multiplication, with `1.05²=1.1025` checked before valuation. The complete rerunnable calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/UBER/UBER-20261127T021737Z-8af1/workings/03-model-dcf.ps1).

### Segment growth assumptions

Arrays are periods 1–10. Period-1 growth is applied to the FY2027 run rate; later entries are year-over-year.

| Outcome | Mobility growth | Delivery growth | Freight growth | Evidence and interpretation |
|---|---|---|---|---|
| O1 | 15%, 15%, 14%, 13%, 12%, 10%, 8%, 6%, 4.5%, 3.5% | 18%, 17%, 14%, 13%, 12%, 10%, 8%, 6%, 4.5%, 3.5% | 10%, 10%, 9%, 8%, 7%, 6%, 5%, 4%, 3.5%, 3% | **J.** AV participation, membership, advertising and successful Delivery Hero integration broaden demand. Uber’s Q3 results show 18% Mobility and 22% Delivery Gross Bookings growth. Uber’s [Autonomous Solutions announcement](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-Unveils-Uber-Autonomous-Solutions-to-Accelerate-Autonomous-Mobility--Delivery-Worldwide/) identifies demand, fleet and commercialization services. |
| O2 | 14%, 13%, 12%, 10%, 9%, 8%, 7%, 5.5%, 4%, 3% | 16%, 12%, 11%, 10%, 9%, 8%, 7%, 5.5%, 4%, 3% | 8%, 7%, 6%, 5%, 4%, 4%, 3.5%, 3%, 3%, 3% | **J.** Human-driver supply remains primary and AVs supplement it; engagement continues but no new AV moat is assumed. |
| O3 | 10%, 8%, 5%, 3%, 3%, 3%, 3%, 3%, 3%, 2.5% | 13%, 8%, 6%, 5%, 4%, 3%, 3%, 3%, 3%, 2.5% | 5%, 4%, 3%, 3%, 3%, 3%, 3%, 3%, 2.5%, 2.5% | **J.** Higher labor, insurance, VAT and compliance costs are partly passed through and reduce demand. Evidence: Q3 2026 10-Q, Note 11; [EU Platform Work Directive 2024/2831](https://eur-lex.europa.eu/eli/dir/2024/2831/oj/eng), Articles 4–6 and 29. |
| O4 | 13%, 10%, 5%, 0%, (5%), (8%), (6%), (3%), 0%, 2% | 16%, 10%, 10%, 8%, 6%, 5%, 4%, 3%, 2.5%, 2% | 8%, 6%, 5%, 4%, 3%, 3%, 2.5%, 2.5%, 2%, 2% | **J.** Direct AV networks take high-density Mobility demand after an initial transition; Delivery remains a counterweight. Waymo’s direct service and deployment plans establish that this channel exists: [Waymo 2026 growth update](https://waymo.com/blog/2026/02/waymo-raises-usd16-billion-investment-round/). |
| O5 | 13%, 10%, 7%, 5%, 5%, 5%, 4%, 3.5%, 3%, 2.5% | 15%, 5%, (2%), 0%, 3%, 4%, 4%, 3.5%, 3%, 2.5% | 8%, 5%, 2%, 2%, 3%, 3%, 3%, 3%, 2.5%, 2.5% | **J.** Delivery integration disruption drives the distinct contraction and recovery; core Mobility remains viable. The transaction exhibit’s retention, remedy and integration risks support the path, not its exact figures. |

### Operating margins and costs

The starting references are TTM revenue of **$56,526 million**, reported operating income of **$7,034 million**, and company-defined operating income before selected items of **$8,248 million**, giving reported and adjusted margins of **12.44% and 14.59%**. Sources: Q3 2026 10-Q, Statements of Operations and Note 10, Segment Information. Forecast expense ratios include SBC and recurring legal, insurance and support costs.

| Outcome | Operating-margin path | What each phase rests on |
|---|---|---|
| O1 | 14.5%, 13.5%, 15.0%, 17.0%, 18.5%, 19.5%, 20.5%, 21.0%, 21.5%, 22.0% | P1 starts near adjusted TTM profitability; P2 absorbs Delivery Hero’s lower margin and consolidation costs; P3–P5 capture integration and the announced synergy plan; P6–P10 require advertising mix, platform scale and third-party AV capital to lower sales, support and R&D ratios. Uber’s transaction materials target more than $1.2 billion of synergies within 18 months, but this remains management’s estimate. |
| O2 | 14.3%, 12.8%, 14.0%, 15.2%, 16.2%, 17.0%, 17.5%, 18.0%, 18.2%, 18.5% | P2 consolidation dilution is followed by ordinary scale benefits. Competition and multi-homing prevent O1’s margin, while shared technology and membership allow overhead to grow slower than revenue. |
| O3 | 12.5%, 10.5%, 10.0%, 10.5%, 11.0%, 11.5%, 12.0%, 12.0%, 12.0%, 12.0% | P1–P3 reflect driver compensation, payroll tax, insurance and compliance pressure; later recovery assumes partial pass-through and scale but no restoration of unrestricted marketplace rent. |
| O4 | 14.0%, 12.0%, 11.0%, 10.0%, 9.0%, 8.0%, 8.0%, 8.5%, 9.0%, 9.0% | Mobility share loss forces lower platform economics while support and technology costs remain. P8–P10 stabilize only because Delivery grows and defensive AV spending fades. |
| O5 | 13.5%, 8.0%, 6.0%, 7.0%, 8.5%, 10.0%, 11.0%, 12.0%, 12.5%, 13.0% | P2–P4 contain duplication, retention, restructuring and technology-migration costs. P5–P10 require asset sales, closures and eventual integration repair; the margin never reaches O2. |

Detailed cost ratios underlying those margins are:

| ID | CoR, periods 1–10 | Ops, periods 1–10 | S&M, periods 1–10 | R&D, periods 1–10 |
|---|---|---|---|---|
| O1 | 55.5%, 58.0%, 57.5%, 57.0%, 56.5%, 56.0%, 55.8%, 55.6%, 55.4%, 55.2% | 5.5%, 5.2%, 5.0%, 4.8%, 4.6%, 4.5%, 4.4%, 4.3%, 4.2%, 4.1% | 9.5%, 9.0%, 8.5%, 8.0%, 7.5%, 7.2%, 7.0%, 6.8%, 6.7%, 6.5% | 8.0%, 7.8%, 7.5%, 7.2%, 7.0%, 6.8%, 6.6%, 6.5%, 6.4%, 6.3% |
| O2 | 55.5%, 58.5%, 58.0%, 57.5%, 57.0%, 56.5%, 56.0%, 55.8%, 55.5%, 55.0% | 5.5%, 5.3%, 5.2%, 5.1%, 5.0%, 4.9%, 4.8%, 4.7%, 4.6%, 4.5% | 9.5%, 9.2%, 9.0%, 8.7%, 8.4%, 8.2%, 8.0%, 7.8%, 7.6%, 7.5% | 8.0%, 7.9%, 7.7%, 7.5%, 7.3%, 7.1%, 6.9%, 6.7%, 6.6%, 6.5% |
| O3 | 57.0%, 60.0%, 60.0%, 59.5%, 59.0%, 58.5%, 58.0%, 58.0%, 58.0%, 58.0% | 6.0%, 6.2%, 6.3%, 6.3%, 6.2%, 6.1%, 6.0%, 6.0%, 6.0%, 6.0% | 9.5%, 9.0%, 9.0%, 9.0%, 8.8%, 8.7%, 8.6%, 8.5%, 8.5%, 8.5% | 7.8%, 7.5%, 7.2%, 7.0%, 6.8%, 6.7%, 6.6%, 6.5%, 6.5%, 6.5% |
| O4 | 55.8%, 59.0%, 60.0%, 61.0%, 62.0%, 63.0%, 63.0%, 62.5%, 62.0%, 62.0% | 5.5%, 5.6%, 5.7%, 5.8%, 6.0%, 6.2%, 6.2%, 6.1%, 6.0%, 6.0% | 9.5%, 9.5%, 9.2%, 9.0%, 8.8%, 8.5%, 8.3%, 8.2%, 8.0%, 8.0% | 8.2%, 8.0%, 7.8%, 7.5%, 7.3%, 7.2%, 7.1%, 7.0%, 7.0%, 7.0% |
| O5 | 56.0%, 61.0%, 62.0%, 61.5%, 61.0%, 60.5%, 60.0%, 59.8%, 59.7%, 59.5% | 5.6%, 6.0%, 6.5%, 6.5%, 6.3%, 6.0%, 5.8%, 5.6%, 5.5%, 5.5% | 9.5%, 10.0%, 10.5%, 10.0%, 9.5%, 9.0%, 8.7%, 8.4%, 8.2%, 8.0% | 8.0%, 8.0%, 8.0%, 7.8%, 7.6%, 7.4%, 7.2%, 7.1%, 7.0%, 7.0% |

G&A is the residual after these costs, D&A and EBIT. Revenue accounting can move CoR materially when a jurisdiction changes between principal and agent presentation without changing marketplace economics; this is a central limitation.

### Reinvestment assumptions

| ID | D&A/revenue | Capex/revenue | Target operating NWC/revenue | Other reinvestment |
|---|---|---|---|---|
| O1 | 1.4%, 2.0%, 2.0%, 1.9%, 1.8%, 1.7%, 1.6%, 1.5%, 1.4%, 1.4% | 0.8%, 1.6%, 1.8%, 2.0%, 2.0%, 1.9%, 1.8%, 1.7%, 1.6%, 1.6% | (3.5%), (3.0%), (2.5%), then (2.0%) | Fixed $12,300m, $2,500m, $2,000m and $1,500m in P1–P4; 0.8% of revenue thereafter. |
| O2 | 1.4%, 2.0%, 2.0%, 1.9%, 1.8%, 1.7%, 1.6%, 1.5%, 1.5%, 1.5% | 0.7%, 1.4%, 1.5%, 1.5%, 1.4%, 1.3%, 1.2%, then 1.1% | (3.5%), (3.0%), (2.5%), then (2.0%) | Fixed $11,300m, $1,800m and $1,000m in P1–P3; 0.5% of revenue from P4. |
| O3 | 1.4%, 2.0%, 2.0%, 2.0%, 1.9%, then 1.8% | 0.8%, 1.5%, 1.7%, 1.7%, 1.6%, 1.5%, then 1.4% | (2.5%), (1.0%), 0%, then 0.5% | Fixed $11,300m, $2,000m and $1,500m in P1–P3; 0.8% of revenue from P4 for compliance and safety. |
| O4 | 1.4%, 2.1%, 2.3%, 2.5%, 2.7%, 2.8%, 2.8%, 2.7%, 2.6%, 2.5% | 1.0%, 2.0%, 2.5%, 3.0%, 3.0%, 3.0%, 2.8%, 2.5%, 2.2%, 2.0% | (3.5%), (3.0%), (2.0%), (1.0%), then 0% | Fixed $12,800m and $3,000m in P2–P4; 2.0% of revenue thereafter for defensive AV investment. |
| O5 | 1.5%, 2.3%, 2.5%, 2.5%, 2.4%, 2.3%, 2.2%, 2.1%, 2.0%, 2.0% | 0.8%, 1.8%, 2.2%, 2.3%, 2.2%, 2.0%, 1.8%, 1.6%, 1.5%, 1.5% | (3.5%), (2.0%), 0%, then 1.0% | Fixed $12,000m, $4,000m, $4,000m, $3,000m and $2,000m in P1–P5; 1.0% of revenue thereafter. |

These ratios are judgments anchored to Uber’s historical capex, D&A, acquisition spending and operating-asset movements in the 2025 10-K cash-flow statement and the Q3 2026 10-Q cash-flow statement. Uber does not disclose AV unit economics, capitalized internal software additions or customer-level acquisition and lifetime-value data, so outcome differentiation must be expressed through ratios and fixed reinvestment.

### Historical return benchmark and limitations

Normalized past ROIC is approximately **24.2241%**, derived as:

`$8,248 TTM normalized operating income × (1−24%) ÷ (($28,154 latest adjusted invested capital + $23,600 prior adjusted invested capital) ÷ 2)`.

The $23,600 million prior invested-capital estimate and asset classifications are judgments, making this a benchmark rather than a precise observed return. O1–O3 and O5 use returns on new capital well below this historical estimate. O4 receives no premium over `r`.

The most important unresolved limitations are the acquisition’s final cash requirement and settlement timing; Delivery Hero revenue presentation; undisclosed AV unit economics and supplier revenue shares; insurance-reserve and UK VAT cash timing; realization of nonoperating investments at book value; and the durability of negative working capital. Constant diluted shares also abstract from the uncertain interaction among SBC, vesting, convertibles and repurchases. No forecast was calibrated to Uber’s share price, analyst estimates or targets.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 22.0% | Advertising mix, global cross-product scale, successful Delivery Hero integration, third-party AV capital and lower support/marketing ratios | Structural AV aggregation plus local marketplace and cross-product liquidity | 15.00% | Uber normalized historical ROIC of 24.22%; R is materially haircutted for competition and partner bargaining power |
| O2 | 18.5% | Ordinary platform scale and Delivery monetization, with human drivers still supplying most trips | Existing local marketplace and cross-product moats; no new AV moat | 13.00% | Uber normalized historical ROIC of 24.22%, discounted for multi-homing and ordinary competition |
| O3 | 12.0% | Partial price pass-through and compliance scale after labor, insurance and regulatory costs reset economics | Regulatory capability and cost scale protect survival, but regulation limits the rent protected | 11.00% | Uber normalized historical ROIC of 24.22%, heavily discounted toward r |
| O4 | 9.0% | Delivery contribution and a reduced Mobility platform after direct AV networks capture high-density demand | None at whole-company level; remaining Delivery protection is insufficient to carry company-wide excess returns | 9.26% | None; R equals r |
| O5 | 13.0% | Core marketplace recovery after restructuring, asset sales and delayed integration | Partial original Mobility and Delivery liquidity moat; global acquisition thesis fails | 11.00% | Uber normalized historical ROIC of 24.22%, heavily discounted for capital-allocation damage |

## Sensitivities

“Ratios held” fixes operating margin, capex/revenue, D&A/revenue and working-capital/revenue at period 5 for periods 6–10. The ±100 bp cases use discount rates of 8.26% and 10.26%; O4’s no-moat R moves with r. “Without new borrowing” retains opening debt and refinances it but permits no incremental borrowing.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $189.15 | $130.70 | $138.14 | $135.32 |
| O2 | $133.71 | $96.55 | $101.47 | $101.85 |
| O3 | $61.40 | $46.97 | $46.87 | $49.81 |
| O4 | $42.48 | $34.57 | $31.95 | $38.14 |
| O5 | $57.57 | $42.78 | $41.60 | $35.20 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Orchestrator | 0.30 | $154.80 |
| O2 | Hybrid Marketplace | 0.35 | $112.14 |
| O3 | Regulated Network | 0.15 | $53.12 |
| O4 | Autonomy Bypass | 0.15 | $38.03 |
| O5 | Acquisition Repair | 0.05 | $49.04 |
| **Total / probability-weighted value** |  | **1.00** | **$101.81** |