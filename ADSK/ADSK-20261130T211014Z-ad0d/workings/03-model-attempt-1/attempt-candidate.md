**Constants** | Valuation date **November 30, 2026** | **r = 0.0934**, exactly **0.0493** Treasury nominal 10-year par yield on November 30, 2026 + **0.0441** Damodaran implied U.S. equity risk premium on November 1, 2026, trailing 12 months with adjusted payout | **209 million** estimated diluted ADSK common shares | **$1,956.10 million** estimated excess assets | **L = 4,500 / 6,295 = 71.4853057983%**, calculated from the latest filed balance sheet and debt note | USD millions except rates and per-share values. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, November 1 monthly entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Autodesk, Q3 FY27 Form 10-Q, cover, balance sheet, Notes 11 and 17](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm)

## Outcomes and schedules

**The probability-weighted model value is $190.41 per share.** The five outcomes and probabilities are carried over from Weigh. The model uses ten November 30 year-ends from 2027 through 2036, with cash flows at period-end. The PowerShell model reconciles the opening balance sheet and each forecast balance sheet, checks the terminal reinvestment bridge and runs the sensitivities using decimal arithmetic. All external sources were retrieved November 30, 2026. [Rerunnable PowerShell model](C:/Users/Dylan/projects/company-reports/ADSK/ADSK-20261130T211014Z-ad0d/workings/03-model-dcf.ps1)

**Schedule notation.** Revenue families are AEC, AutoCAD and AutoCAD LT, Manufacturing, Other excluding MaintainX, and MaintainX. Autodesk files one reportable segment. The income schedules show gross profit, sales and marketing, R&D and overhead in that order. Overhead includes G&A and operating amortization of purchased intangibles. SBC is a memo amount already charged in operating costs. `Interest / taxes` shows interest, normalized income-tax expense and cash tax, in that order. `WC` in the cash schedule is investment after tax-asset realization. `WC balance` is commercial working capital before tax assets. Balance-sheet equity is operating book equity after distributing owner cash flows. Numbers are independently rounded to the nearest million.

### A | Design Franchise

**$197.39 per share**, unfloored and floored. Renewals and ordinary user, pricing and product expansion drive growth. Sales and overhead scale as channel changes mature, while R&D remains close to its recent share of revenue. Growth slows from 9.45% in P2 to 3.59% in P10 as the installed base matures.

| P | Family revenue, in order | Total revenue | Gross profit / sales / R&D / overhead | SBC | EBIT / margin | Interest / taxes | Net income |
|---:|---|---:|---|---:|---|---|---:|
| 1 | 4,627 / 2,188 / 1,720 / 436 / 136 | 9,106 | 8,284 / 2,874 / 2,056 / 855 | 785 | 2,498 / 27.43% | 179 / 510 / 465 | 1,809 |
| 2 | 5,090 / 2,341 / 1,909 / 457 / 169 | 9,967 | 9,070 / 3,090 / 2,213 / 907 | 832 | 2,861 / 28.70% | 198 / 586 / 541 | 2,077 |
| 3 | 5,548 / 2,481 / 2,100 / 480 / 208 | 10,818 | 9,845 / 3,278 / 2,380 / 963 | 876 | 3,224 / 29.80% | 194 / 667 / 632 | 2,363 |
| 4 | 5,992 / 2,605 / 2,289 / 502 / 250 | 11,639 | 10,568 / 3,445 / 2,549 / 1,024 | 919 | 3,550 / 30.50% | 195 / 738 / 708 | 2,617 |
| 5 | 6,411 / 2,723 / 2,472 / 525 / 293 | 12,424 | 11,268 / 3,615 / 2,708 / 1,068 | 957 | 3,876 / 31.20% | 210 / 807 / 787 | 2,860 |
| 6 | 6,796 / 2,832 / 2,645 / 546 / 333 | 13,152 | 11,916 / 3,775 / 2,867 / 1,131 | 986 | 4,143 / 31.50% | 214 / 864 / 864 | 3,064 |
| 7 | 7,136 / 2,939 / 2,804 / 566 / 370 | 13,816 | 12,503 / 3,924 / 3,012 / 1,174 | 1,009 | 4,393 / 31.80% | 256 / 910 / 910 | 3,228 |
| 8 | 7,457 / 3,042 / 2,944 / 586 / 403 | 14,433 | 13,062 / 4,070 / 3,161 / 1,227 | 1,039 | 4,604 / 31.90% | 270 / 954 / 954 | 3,381 |
| 9 | 7,755 / 3,139 / 3,077 / 605 / 432 | 15,008 | 13,582 / 4,202 / 3,302 / 1,276 | 1,066 | 4,803 / 32.00% | 291 / 993 / 993 | 3,519 |
| 10 | 8,034 / 3,237 / 3,200 / 623 / 453 | 15,547 | 14,070 / 4,353 / 3,420 / 1,322 | 1,088 | 4,975 / 32.00% | 317 / 1,025 / 1,025 | 3,633 |

| P | D&A / capex / WC / other investment | Net investment / net borrowing | Owner cash flow / PV | WC balance / PP&E / intangibles / DTA | Operating assets / operating liabilities / debt / equity |
|---:|---|---|---|---|---|
| 1 | 311 / 82 / 60 / 100 | −70 / −50 | 1,829 / 1,672 | −3,346 / 164 / 782 / 807 | 12,592 / 6,317 / 4,450 / 1,825 |
| 2 | 314 / 85 / 10 / 120 | −100 / −71 | 2,105 / 1,761 | −3,291 / 194 / 642 / 762 | 12,632 / 6,457 / 4,379 / 1,796 |
| 3 | 292 / 92 / 22 / 146 | −32 / −23 | 2,372 / 1,815 | −3,233 / 226 / 556 / 727 | 12,737 / 6,593 / 4,356 / 1,787 |
| 4 | 268 / 105 / 28 / 175 | 40 / 28 | 2,605 / 1,823 | −3,175 / 267 / 527 / 697 | 12,904 / 6,721 / 4,385 / 1,799 |
| 5 | 248 / 112 / 36 / 217 | 117 / 83 | 2,826 / 1,809 | −3,119 / 310 / 564 / 677 | 13,143 / 6,843 / 4,468 / 1,832 |
| 6 | 243 / 118 / 55 / 325 | 256 / 183 | 2,991 / 1,751 | −3,064 / 356 / 718 / 677 | 13,509 / 6,954 / 4,651 / 1,905 |
| 7 | 235 / 124 / 55 / 442 | 386 / 276 | 3,117 / 1,669 | −3,009 / 405 / 1,001 / 677 | 13,991 / 7,049 / 4,927 / 2,015 |
| 8 | 231 / 130 / 58 / 566 | 522 / 373 | 3,232 / 1,582 | −2,951 / 455 / 1,415 / 677 | 14,595 / 7,131 / 5,300 / 2,164 |
| 9 | 233 / 135 / 60 / 697 | 659 / 471 | 3,332 / 1,492 | −2,891 / 508 / 1,961 / 677 | 15,325 / 7,202 / 5,771 / 2,352 |
| 10 | 233 / 140 / 62 / 834 | 803 / 574 | 3,404 / 1,394 | −2,829 / 562 / 2,648 / 677 | 16,188 / 7,262 / 6,345 / 2,581 |

### B | Lifecycle Platform

**$263.75 per share**, unfloored and floored. Repeat paid deployment across projects and operations accelerates growth through P4. Implementation, support and R&D depress early margins. Reusable integrations and shared sales coverage improve margins as adoption scales. P10 growth is 5.15% against 3.50% perpetual growth. This case has the highest dependence on late-period execution and funding.

| P | Family revenue, in order | Total revenue | Gross profit / sales / R&D / overhead | SBC | EBIT / margin | Interest / taxes | Net income |
|---:|---|---:|---|---:|---|---|---:|
| 1 | 4,767 / 2,231 / 1,759 / 449 / 148 | 9,354 | 8,462 / 2,992 / 2,175 / 894 | 822 | 2,401 / 25.67% | 179 / 489 / 444 | 1,733 |
| 2 | 5,482 / 2,431 / 2,005 / 494 / 213 | 10,626 | 9,574 / 3,432 / 2,550 / 1,041 | 935 | 2,550 / 24.00% | 206 / 516 / 471 | 1,829 |
| 3 | 6,359 / 2,650 / 2,306 / 549 / 305 | 12,169 | 10,903 / 3,918 / 3,018 / 1,253 | 1,059 | 2,714 / 22.30% | 207 / 551 / 516 | 1,955 |
| 4 | 7,376 / 2,875 / 2,652 / 609 / 424 | 13,936 | 12,445 / 4,404 / 3,470 / 1,394 | 1,199 | 3,178 / 22.80% | 219 / 651 / 621 | 2,308 |
| 5 | 8,482 / 3,105 / 3,023 / 670 / 568 | 15,849 | 14,106 / 4,866 / 3,915 / 1,506 | 1,347 | 3,820 / 24.10% | 246 / 786 / 766 | 2,787 |
| 6 | 9,585 / 3,323 / 3,386 / 730 / 727 | 17,751 | 15,799 / 5,308 / 4,296 / 1,580 | 1,491 | 4,615 / 26.00% | 264 / 957 / 957 | 3,394 |
| 7 | 10,640 / 3,522 / 3,725 / 789 / 886 | 19,562 | 17,449 / 5,732 / 4,656 / 1,643 | 1,604 | 5,419 / 27.70% | 324 / 1,121 / 1,121 | 3,974 |
| 8 | 11,597 / 3,698 / 4,023 / 844 / 1,037 | 21,199 | 18,931 / 6,127 / 4,939 / 1,760 | 1,696 | 6,105 / 28.80% | 358 / 1,264 / 1,264 | 4,483 |
| 9 | 12,409 / 3,865 / 4,284 / 895 / 1,172 | 22,625 | 20,226 / 6,448 / 5,204 / 1,855 | 1,787 | 6,720 / 29.70% | 399 / 1,390 / 1,390 | 4,930 |
| 10 | 13,054 / 4,019 / 4,499 / 939 / 1,277 | 23,789 | 21,291 / 6,708 / 5,424 / 1,927 | 1,856 | 7,232 / 30.40% | 450 / 1,492 / 1,492 | 5,290 |

| P | D&A / capex / WC / other investment | Net investment / net borrowing | Owner cash flow / PV | WC balance / PP&E / intangibles / DTA | Operating assets / operating liabilities / debt / equity |
|---:|---|---|---|---|---|
| 1 | 335 / 96 / 117 / 134 | 11 / 8 | 1,730 / 1,582 | −3,288 / 176 / 793 / 807 | 12,672 / 6,316 / 4,508 / 1,848 |
| 2 | 361 / 117 / 72 / 213 | 40 / 29 | 1,817 / 1,520 | −3,172 / 235 / 703 / 762 | 12,884 / 6,488 / 4,537 / 1,859 |
| 3 | 371 / 146 / 111 / 292 | 178 / 127 | 1,904 / 1,457 | −3,026 / 314 / 691 / 727 | 13,266 / 6,692 / 4,664 / 1,910 |
| 4 | 383 / 181 / 130 / 383 | 311 / 223 | 2,219 / 1,553 | −2,865 / 418 / 767 / 697 | 13,818 / 6,933 / 4,887 / 1,999 |
| 5 | 396 / 214 / 138 / 475 | 432 / 309 | 2,664 / 1,705 | −2,707 / 545 / 934 / 677 | 14,526 / 7,208 / 5,195 / 2,122 |
| 6 | 399 / 231 / 160 / 636 | 627 / 449 | 3,215 / 1,882 | −2,547 / 678 / 1,268 / 677 | 15,425 / 7,480 / 5,644 / 2,301 |
| 7 | 411 / 245 / 157 / 816 | 806 / 576 | 3,744 / 2,004 | −2,390 / 815 / 1,781 / 677 | 16,485 / 7,735 / 6,220 / 2,531 |
| 8 | 435 / 265 / 148 / 1,008 | 987 / 705 | 4,201 / 2,057 | −2,242 / 963 / 2,471 / 677 | 17,695 / 7,958 / 6,925 / 2,812 |
| 9 | 452 / 272 / 147 / 1,208 | 1,174 / 839 | 4,595 / 2,057 | −2,095 / 1,111 / 3,351 / 677 | 19,046 / 8,135 / 7,764 / 3,147 |
| 10 | 476 / 285 / 143 / 1,409 | 1,362 / 973 | 4,901 / 2,007 | −1,952 / 1,265 / 4,415 / 677 | 20,529 / 8,256 / 8,738 / 3,535 |

### C | Seat Compression

**$107.54 per share**, unfloored and floored. The installed workflow remains in use, but automation cuts paid authoring demand and usage fees only partly offset it. AutoCAD contracts from P3 through P6. More resilient manufacturing and operations sales keep consolidated revenue growing. EBIT margin bottoms at 21.40% in P4, then recovers as selling costs and compute delivery become more efficient. P10 growth is 2.75%.

| P | Family revenue, in order | Total revenue | Gross profit / sales / R&D / overhead | SBC | EBIT / margin | Interest / taxes | Net income |
|---:|---|---:|---|---:|---|---|---:|
| 1 | 4,558 / 2,136 / 1,681 / 429 / 131 | 8,934 | 8,075 / 2,843 / 2,077 / 862 | 785 | 2,293 / 25.67% | 179 / 483 / 443 | 1,632 |
| 2 | 4,831 / 2,158 / 1,799 / 442 / 161 | 9,390 | 8,413 / 3,014 / 2,235 / 920 | 822 | 2,244 / 23.90% | 212 / 467 / 432 | 1,565 |
| 3 | 5,024 / 2,115 / 1,889 / 451 / 193 | 9,671 | 8,578 / 3,143 / 2,321 / 957 | 841 | 2,157 / 22.30% | 211 / 447 / 417 | 1,498 |
| 4 | 5,125 / 2,051 / 1,964 / 460 / 225 | 9,825 | 8,636 / 3,193 / 2,368 / 973 | 845 | 2,103 / 21.40% | 220 / 433 / 408 | 1,449 |
| 5 | 5,176 / 1,990 / 2,023 / 469 / 257 | 9,914 | 8,675 / 3,173 / 2,379 / 962 | 843 | 2,161 / 21.80% | 244 / 441 / 426 | 1,476 |
| 6 | 5,228 / 1,950 / 2,084 / 478 / 288 | 10,027 | 8,744 / 3,169 / 2,336 / 943 | 832 | 2,296 / 22.90% | 252 / 470 / 465 | 1,574 |
| 7 | 5,332 / 1,930 / 2,151 / 490 / 314 | 10,217 | 8,889 / 3,177 / 2,340 / 940 | 828 | 2,432 / 23.80% | 301 / 490 / 490 | 1,641 |
| 8 | 5,466 / 1,930 / 2,226 / 502 / 336 | 10,460 | 9,110 / 3,222 / 2,374 / 952 | 826 | 2,563 / 24.50% | 315 / 517 / 517 | 1,731 |
| 9 | 5,619 / 1,950 / 2,304 / 515 / 356 | 10,743 | 9,368 / 3,277 / 2,428 / 967 | 838 | 2,696 / 25.10% | 327 / 545 / 545 | 1,824 |
| 10 | 5,776 / 1,979 / 2,382 / 528 / 374 | 11,038 | 9,636 / 3,345 / 2,495 / 982 | 850 | 2,815 / 25.50% | 346 / 568 / 568 | 1,901 |

| P | D&A / capex / WC / other investment | Net investment / net borrowing | Owner cash flow / PV | WC balance / PP&E / intangibles / DTA | Operating assets / operating liabilities / debt / equity |
|---:|---|---|---|---|---|
| 1 | 305 / 84 / 95 / 105 | −21 / −15 | 1,638 / 1,498 | −3,315 / 167 / 792 / 812 | 12,571 / 6,247 / 4,485 / 1,839 |
| 2 | 296 / 89 / 59 / 131 | −16 / −12 | 1,570 / 1,313 | −3,221 / 204 / 680 / 777 | 12,565 / 6,257 / 4,474 / 1,834 |
| 3 | 266 / 97 / 76 / 160 | 67 / 48 | 1,479 / 1,131 | −3,115 / 248 / 627 / 747 | 12,589 / 6,214 / 4,521 / 1,853 |
| 4 | 236 / 103 / 93 / 182 | 142 / 102 | 1,409 / 986 | −2,997 / 297 / 627 / 722 | 12,648 / 6,131 / 4,623 / 1,894 |
| 5 | 203 / 104 / 94 / 188 | 183 / 131 | 1,424 / 911 | −2,888 / 347 / 666 / 707 | 12,742 / 6,042 / 4,754 / 1,946 |
| 6 | 186 / 100 / 80 / 216 | 211 / 150 | 1,514 / 886 | −2,803 / 392 / 751 / 702 | 12,893 / 5,983 / 4,904 / 2,006 |
| 7 | 174 / 102 / 72 / 245 | 245 / 175 | 1,571 / 841 | −2,731 / 438 / 879 / 702 | 13,110 / 5,954 / 5,080 / 2,076 |
| 8 | 162 / 99 / 58 / 277 | 272 / 194 | 1,653 / 809 | −2,674 / 480 / 1,051 / 702 | 13,379 / 5,952 / 5,274 / 2,153 |
| 9 | 156 / 97 / 48 / 311 | 301 / 215 | 1,739 / 778 | −2,625 / 517 / 1,266 / 702 | 13,696 / 5,968 / 5,489 / 2,239 |
| 10 | 155 / 99 / 44 / 347 | 336 / 240 | 1,805 / 739 | −2,581 / 556 / 1,519 / 702 | 14,055 / 5,991 / 5,729 / 2,335 |

### D | Workflow Displacement

**$57.21 per share**, unfloored and floored. Competitive migrations produce contraction in P3–P8. Discounting, lower fixed-cost absorption and spending to defend the remaining base take the operating margin to 12.20% in P5. A smaller portfolio and lower overhead support a later recovery. P10 growth of 1.80% and a 19.10% margin assume the remaining products can compete without a broad franchise premium.

| P | Family revenue, in order | Total revenue | Gross profit / sales / R&D / overhead | SBC | EBIT / margin | Interest / taxes | Net income |
|---:|---|---:|---|---:|---|---|---:|
| 1 | 4,523 / 2,119 / 1,668 / 425 / 128 | 8,864 | 8,004 / 2,813 / 2,061 / 855 | 779 | 2,275 / 25.67% | 179 / 496 / 466 | 1,600 |
| 2 | 4,658 / 2,098 / 1,735 / 434 / 154 | 9,079 | 8,126 / 2,969 / 2,179 / 890 | 808 | 2,088 / 23.00% | 227 / 447 / 422 | 1,415 |
| 3 | 4,612 / 1,993 / 1,752 / 443 / 180 | 8,979 | 7,947 / 3,098 / 2,227 / 916 | 808 | 1,706 / 19.00% | 226 / 355 / 335 | 1,125 |
| 4 | 4,381 / 1,834 / 1,717 / 447 / 205 | 8,584 | 7,468 / 3,082 / 2,146 / 918 | 781 | 1,322 / 15.40% | 242 / 259 / 244 | 821 |
| 5 | 4,118 / 1,669 / 1,666 / 451 / 227 | 8,132 | 6,944 / 3,033 / 2,041 / 878 | 732 | 992 / 12.20% | 272 / 173 / 163 | 547 |
| 6 | 3,912 / 1,535 / 1,616 / 456 / 248 | 7,767 | 6,563 / 2,882 / 1,880 / 816 | 680 | 986 / 12.70% | 282 / 169 / 169 | 535 |
| 7 | 3,795 / 1,458 / 1,583 / 463 / 265 | 7,565 | 6,370 / 2,746 / 1,778 / 756 | 643 | 1,089 / 14.40% | 341 / 179 / 179 | 568 |
| 8 | 3,757 / 1,415 / 1,583 / 472 / 281 | 7,508 | 6,330 / 2,665 / 1,719 / 713 | 619 | 1,231 / 16.40% | 360 / 209 / 209 | 662 |
| 9 | 3,795 / 1,408 / 1,599 / 482 / 295 | 7,578 | 6,404 / 2,637 / 1,698 / 697 | 606 | 1,372 / 18.10% | 370 / 240 / 240 | 761 |
| 10 | 3,871 / 1,415 / 1,631 / 491 / 307 | 7,715 | 6,527 / 2,662 / 1,697 / 694 | 602 | 1,473 / 19.10% | 390 / 260 / 260 | 824 |

| P | D&A / capex / WC / other investment | Net investment / net borrowing | Owner cash flow / PV | WC balance / PP&E / intangibles / DTA | Operating assets / operating liabilities / debt / equity |
|---:|---|---|---|---|---|
| 1 | 295 / 80 / 124 / 90 | −2 / −1 | 1,601 / 1,464 | −3,296 / 163 / 786 / 822 | 12,555 / 6,212 / 4,499 / 1,844 |
| 2 | 272 / 77 / 84 / 100 | −11 / −8 | 1,418 / 1,186 | −3,187 / 190 / 664 / 797 | 12,484 / 6,152 / 4,491 / 1,841 |
| 3 | 233 / 81 / 133 / 108 | 88 / 63 | 1,100 / 841 | −3,035 / 222 / 587 / 777 | 12,396 / 5,977 / 4,553 / 1,866 |
| 4 | 193 / 77 / 161 / 116 | 161 / 115 | 775 / 542 | −2,859 / 252 / 557 / 762 | 12,291 / 5,711 / 4,668 / 1,912 |
| 5 | 155 / 73 / 161 / 114 | 193 / 138 | 492 / 315 | −2,688 / 280 / 561 / 752 | 12,211 / 5,438 / 4,807 / 1,967 |
| 6 | 128 / 66 / 144 / 126 | 208 / 148 | 476 / 279 | −2,544 / 303 / 602 / 752 | 12,192 / 5,211 / 4,955 / 2,026 |
| 7 | 110 / 64 / 106 / 140 | 200 / 143 | 511 / 274 | −2,438 / 326 / 674 / 752 | 12,241 / 5,060 / 5,098 / 2,083 |
| 8 | 101 / 60 / 79 / 156 | 193 / 138 | 607 / 297 | −2,359 / 345 / 769 / 752 | 12,342 / 4,968 / 5,236 / 2,138 |
| 9 | 95 / 61 / 57 / 174 | 197 / 141 | 705 / 316 | −2,303 / 364 / 890 / 752 | 12,498 / 4,927 / 5,377 / 2,194 |
| 10 | 93 / 62 / 46 / 194 | 210 / 150 | 764 / 313 | −2,256 / 383 / 1,034 / 752 | 12,693 / 4,912 / 5,527 / 2,254 |

### E | Creditor Restructuring

**$0.00 per share after the floor**, with an unfloored value of **−$6.53 per share**. The recovery schedule uses an end-P2 resolution. Sale proceeds and asset recoveries total **5,379.08**, against **7,010.25** of debt, other claims and administrative costs. The shortfall before the common equity floor is **1,631.17**. This is a stressed restructuring estimate. The proceeds and claims have no quoted market or agreed plan. The opening assets are included in the recovery pool.

### Terminal and equity reconciliation

P11 uses P10 operating margins and a full year's interest on P10 closing debt. The terminal investment rate is `g / R`. Period-10 net investment already reaches the corresponding share of after-tax operating profit, so the base case has no discontinuity in the reinvestment ratio at P11.

| ID | g | R | NOPAT reinvested | P11 revenue / EBIT / NOPAT | P11 interest / net income | P11 investment / borrowing / owner cash flow | Terminal value / PV of terminal | PV of P1–P10 | Unfloored equity | Unfloored per share |
|---|---:|---:|---:|---|---|---|---|---:|---:|---:|
| A | 3.00% | 14.50% | 20.69% | 16,014 / 5,124 / 3,997 | 349 / 3,725 | 827 / 591 / 3,489 | 55,032 / 22,533 | 16,766 | 41,255 | $197.39 |
| B | 3.50% | 14.50% | 24.14% | 24,622 / 7,485 / 5,838 | 507 / 5,443 | 1,409 / 1,007 / 5,041 | 86,321 / 35,345 | 17,823 | 55,124 | $263.75 |
| C | 2.25% | 14.50% | 15.52% | 11,287 / 2,878 / 2,216 | 361 / 1,938 | 344 / 246 / 1,840 | 25,954 / 10,627 | 9,892 | 22,476 | $107.54 |
| D | 1.75% | 9.34% | 18.74% | 7,850 / 1,499 / 1,139 | 401 / 835 | 213 / 153 / 774 | 10,198 / 4,176 | 5,826 | 11,958 | $57.21 |

## Material assumptions and evidence

**Period one and opening cash, A–D.** The remainder of FY27 is December 2026 and January 2027. The first ten months of FY28 are February through November 2027. The company guides to Q4 revenue of 2,220–2,235 and FY27 operating margin of approximately 27%. The model uses a Q4 revenue midpoint of **2,227.50** and EBIT of **568.23**, derived from `8,367.50 × 27% − 1,691`. Q4 EBIT margin of **25.51%** is close to the filed Q3 run rate. The modeled Q4 family split is **1,140 / 535 / 414 / 111.5 / 27**. MaintainX's 27 uses the difference between management's roughly 60 second-half expectation and its nearly 33 first consolidated quarter. The other allocations are judgments based on Q3 and prior Q4 mix. Two-thirds of the Q4 sales and operating expense base falls after the valuation date, giving **1,485** of December–January revenue in every case. The model removes both announced discrete tax benefits from normalized earnings. [Autodesk, Q3 FY27 Earnings Release, Business Outlook and Statements of Operations](https://www.sec.gov/Archives/edgar/data/769397/000076939726000069/q327pressrelease.htm) · [Autodesk, Q3 FY27 Earnings Presentation, slides 8 and 12](https://investors.autodesk.com/static-files/e278ccaf-fea6-4de9-8706-036ed5b6b333) · [Autodesk News, Q3 FY27 Results, MaintainX contribution](https://adsknews.autodesk.com/en/news/5-things-to-know-autodesk-q3fy27-results/)

- Full-year FY28 family growth inputs versus FY27, in schedule order, are **11% / 7% / 11% / 5% / 135%** in A, **15% / 9.5% / 14% / 9% / 160%** in B, **9% / 4% / 8% / 3% / 125%** in C and **8% / 3% / 7% / 2% / 120%** in D. MaintainX grows from a partially consolidated FY27 base. The model applies each growth rate to the prior year's comparable ten-month family revenue, estimated from filed nine-month sales and one month of guided Q4 sales. It uses ten-twelfths of annual FY28 MaintainX revenue. This yields February–November revenue of **7,621 / 7,869 / 7,449 / 7,379** in A/B/C/D. There is no filed FY28 guidance in the sources used, and monthly sales seasonality is undisclosed. [Autodesk, Q3 FY27 Form 10-Q, Notes 2 and 7, product families and MaintainX closing](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm)
- Opening liquid assets rise an estimated **61.10** from the October 31 filing's **1,901**. FY27 FCF guidance midpoint of **2,737.50** less nine-month reported CFO less capex of **1,942** gives **795.50** of implied Q4 reported FCF. November takes **20%**, or **159.10**, reflecting the importance of late-quarter billing and collections. The bridge deducts **83** buybacks, **21** award withholding and **8** purchased intangibles and adds **14** share-plan proceeds. It assumes no net debt or other material cash movement in November. These are estimates based on the quarter and nine-month cash records. At the valuation date, the model retains **300** of minimum operating cash, credits **75%** of the **392** private investment carrying value and deducts **zero** identified trapped cash. Autodesk says foreign earnings are generally available with little or no incremental U.S. tax, but does not quantify restrictions by cash balance. The 25% private haircut reflects transfer restrictions and illiquidity. No holding income from the excess assets enters forecast earnings. Reported FCF, which includes the SBC cash-flow reconciliation, is used solely to estimate actual opening liquidity. The valuation forecasts never add SBC back. [Autodesk, Q3 FY27 Form 10-Q, cash-flow statement, Note 4 and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [Autodesk, Q3 FY27 Earnings Release, Business Outlook](https://www.sec.gov/Archives/edgar/data/769397/000076939726000069/q327pressrelease.htm)

**Revenue paths and cost drivers, A–D.** After P1, the sales schedules show the results of the separate family growth assumptions in the script. AEC and manufacturing lead A's growth, then slow as the paid base matures. In B they accelerate in P2–P4 as paid rollouts repeat, while the acquired operations base compounds from a small starting point. C models recurring seat pressure through the middle years. The Fusion token and API pricing mechanisms support partial recovery, but no disclosed cohort establishes the amount. D models migration after existing renewals roll through, with contraction deepest in design before a smaller base stabilizes. Current RPO growth, existing-customer demand and the filed Q3 results support continuity at the front of all four curves. The rate changes after P1 are judgments tied to those distinct causes. [Autodesk, Q3 FY27 Form 10-Q, Item 2, Revenue Analysis and RPO](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [GHD, November 2026 Autodesk Partnership, Forma rollout](https://www.ghd.com/en-gb/about-ghd/news/press-releases/4-11-2026-ghd-and-autodesk-deepen-partnership-to-advance-ai-enabled-design) · [Autodesk Fusion, Assistant allowances and paid usage](https://www.autodesk.com/products/fusion-360/blog/changes-to-autodesk-assistant-in-autodesk-fusion-beginning-october-6th/) · [Graphisoft, Revit Evaluation and Transition Guide](https://www.graphisoft.com/en-us/campaigns/archicad-for-revit-users-evaluation-90-day-transition-kit/)

- FY26 gross margin was **90.98%**, sales and marketing **32.93%** of revenue, R&D **22.80%**, and G&A plus purchased operating amortization about **10.35%**. Restructuring reduced filed EBIT separately. Across P1–P5, sales and channel optimization help A most. B spends more on selling, development and implementation before realizing scale. C bears compute and implementation costs as seat revenue weakens. D retains substantial selling and engineering cost during its sharper contraction. Across P6–P10, A gains modest further commercial leverage, B spreads shared development and overhead across larger deployments, C adjusts selling and cloud costs to its new revenue mix, and D cuts costs after customer losses. P10 gross / sales / R&D / overhead as percentages of revenue are **90.5 / 28.0 / 22.0 / 8.5** for A, **89.5 / 28.2 / 22.8 / 8.1** for B, **87.3 / 30.3 / 22.6 / 8.9** for C and **84.6 / 34.5 / 22.0 / 9.0** for D. B retains a mix cost despite scale, and D retains enough engineering and selling spend to compete. P10 SBC is embedded at **7.0%, 7.8%, 7.7% and 7.8%** of revenue, respectively. PTC’s disclosed gap between license and cloud-and-support gross margins corroborates the direction of the mix effect. [Autodesk, FY26 Form 10-K, Item 7, Costs and Operating Expenses, and Item 8, Statements of Operations](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm) · [Autodesk, Q3 FY27 Form 10-Q, Item 2, Operating Expenses and Note 13, Restructuring](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [PTC, FY26 Form 10-K, Item 7, Gross Margin](https://www.sec.gov/Archives/edgar/data/857005/000119312526470217/ptc-20260930.htm)

**Operating balance sheet and reinvestment, A–D.** The October invested capital calculation is **4,469** debt carrying amount + **3,819** book equity − **1,601** excess liquid assets − **392** private investments = **6,295**. Goodwill stays in operating capital. The model uses **4,500** face debt for `L`, interest and repayment, with the **31** carrying-to-face difference in opening equity. The November roll produces operating invested capital of **6,344.62** and operating book equity of **1,844.62**. The opening commercial WC balance is **−3,450.06**, PP&E **131.58**, capitalized intangibles **943.10**, and deferred tax assets **852**. Fixed operating assets total **8,772**, comprising minimum cash, goodwill, lease right-of-use assets and other long-term operating assets. Fixed operating liabilities total **904**, comprising current and long-term tax items, lease obligations and other long-term operating liabilities. The recorded operating leases and the pension obligations embedded in other liabilities are operating. The latest separately disclosed pension funding liability was **10** at FY26 year-end. Deferred compensation funding and its matched liability stay paired in the operating balances. Borrowings are financing. Customer deferred revenue remains operating funding. Commercial assets scale with sales, and commercial liabilities roll against the forecast WC investment. Equity rolls by normalized earnings less owner distributions. Negative cash flow, if any, is an owner contribution discounted at `r`, with shares held constant. [Autodesk, Q3 FY27 Form 10-Q, balance sheet and Notes 4, 8–9 and 11](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [Autodesk, FY26 Form 10-K, Financial Instruments and Employee Benefit Plans](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm)

- The filed FY24–FY26 physical capex range was **31–43**, and trailing capex was **61**. Guided FY27 capex of approximately **70**, less nine months of **44**, implies **26** in Q4. Q4 purchase and implementation investment of **24** and D&A of **3.5%** of revenue are judgments. Physical depreciation is **0.55% of sales** thereafter. The balance of D&A is operating amortization, with acquisition amortization fading over time. P10 capex and D&A ratios are **0.90% / 1.50%** in A, **1.20% / 2.00%** in B, **0.90% / 1.40%** in C and **0.80% / 1.20%** in D. The acquired MaintainX technology and customer relationships have disclosed useful lives of five and ten years, respectively. [Autodesk, FY26 Form 10-K, Statement of Cash Flows](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm) · [Autodesk, Q3 FY27 Form 10-Q, Statement of Cash Flows and Note 7](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [Autodesk, Q3 FY27 Earnings Release, cash-flow outlook footnote](https://www.sec.gov/Archives/edgar/data/769397/000076939726000069/q327pressrelease.htm)
- Commercial WC tracks the economics of receivables, customer prepayments, commissions and other operating balances. Historical WC investment excluding accrued tax, less commission amortization already included in EBIT, was **319, 304, −64 and −235** in FY24, FY25, FY26 and the trailing year. This volatility supports a separate seasonal stub and modest recurring investment in A. The reported FCF bridge implies about **141** of Q4 commercial WC release, including **59** of November investment and therefore about **200** of release in December–January. The FY28 ten-month periods use commercial WC investment of **4.0%, 4.6%, 4.5% and 4.8%** of sales in A–D. C and D allow less favorable advance funding. P10 annual commercial WC investment settles at **0.4%, 0.6%, 0.4% and 0.6%**. The schedule includes the remaining tax-asset draws within total WC investment. [Autodesk, FY26 Form 10-K, Item 7, Billing Transition and Liquidity, and Statement of Cash Flows](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm) · [Autodesk, Q3 FY27 Form 10-Q, Statement of Cash Flows and Note 9, Contract Costs](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm)
- Other reinvestment initially follows purchased intangible and implementation history. From P6 it moves from the P5 allocation to **834, 1,409, 347 and 194** at P10, respectively. The late-period amounts are an explicit economic charge for purchased products, capitalized implementation and other incremental assets required to earn the modeled marginal return. They exclude R&D already expensed and cash already paid for MaintainX. The terminal return formula determines the amount needed after capex, D&A and WC. It implies more other reinvestment than Autodesk's ordinary purchased-intangible line, particularly in A and B. The filed cash for acquisitions has varied markedly, and Bentley and PTC have bought assets to extend engineering platforms into operations. The history supports the existence of that investment channel. Its recurring amount is an important model judgment. [Autodesk, FY26 Form 10-K, Statement of Cash Flows](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm) · [Autodesk, Q3 FY27 Form 10-Q, Notes 7–8](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [Bentley Systems, Talon and Pointivo acquisitions, Asset Analytics](https://investors.bentley.com/news-releases/news-release-details/bentley-systems-acquires-talon-aerolytics-and-pointivo) · [PTC, ServiceMax Acquisition, closing and rationale](https://www.ptc.com/en/news/2023/ptc-acquires-servicemax)

**Taxes and debt, A–D.** Filed effective tax rates for FY24–FY26 were **20.25%, 19.65% and 29.88%**. Cash tax paid divided by pretax income was **28.26%, 20.30% and 16.09%**, respectively. With the **21%** U.S. federal statute as an anchor, normalized rates are **22%** in A and B, **23%** in C and **24%** in D. The last two allow for less favorable income mix and credit realization. A/B realize tax assets of **45 / 45 / 35 / 30 / 20** in P1–P5, C **40 / 35 / 30 / 25 / 15 / 5** in P1–P6 and D **30 / 25 / 20 / 15 / 10** in P1–P5. These partial draws are judgments within the filed stock of U.S. federal loss and credit carryforwards. Autodesk reported **1,330** of federal losses, **38** of federal research credits and **52** of federal foreign tax credits at FY26 year-end. The modeled cash benefit reduces deferred tax assets once. Jurisdictional use and remaining balances after the latest quarter are uncertain. [Autodesk, FY26 Form 10-K, Statement of Cash Flows and Note 5, Income Taxes](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm) · [Autodesk, Q3 FY27 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm)

- Opening scheduled coupons and commercial paper imply **178.75** of first-period interest. The interest schedule retains surviving original coupons, then uses assumed refinancing rates of **5.50%, 5.80%, 6.30% and 7.25%** in A–D for funding that rolls over or is added. The September 2026 bonds at **5.05%** and **5.65%**, and commercial paper at **4.30%** at quarter end, anchor those judgments. The commercial paper is assumed to roll before P2. No gross maturity principal is deducted because existing debt is refinanced. Positive borrowing is limited to `L × net investment` and checked against the disclosed **3.50×** ordinary revolver covenant ceiling with a simplified EBITDA proxy. The agreement permits eligible SBC and adjusts for deferred revenue. The proxy includes SBC only for this credit check and counts modeled gross decreases in deferred revenue while excluding increases and other discretionary addbacks. D peaks at **3.06×** on that measure versus **4.45×** debt to EBIT plus D&A. This supports modeled capacity under the existing covenant definition. Refinancing availability and renewal of comparable terms after the current facility expires remain judgments. The commercial-paper balance also reduces available revolver capacity. [Autodesk, Q3 FY27 Form 10-Q, Note 11, Borrowing Arrangements](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [Autodesk, May 2025 Revolving Credit Agreement, §§1.01 and 5.03](https://www.sec.gov/Archives/edgar/data/769397/000076939725000071/autodesk-revolvingcreditag.htm)

**Terminal growth and capital returns, A–D.** Perpetual growth of **3.00%, 3.50%, 2.25% and 1.75%** reflects the relative ability to retain pricing and win additional work. The Federal Reserve's September longer-run projections of **2.0% real growth** and **2.0% PCE inflation** provide a nominal-economy reference point. Autodesk’s historical tax-normalized book ROIC was **45.62%** in FY26, using `1,578 × 78%` and average invested capital of **2,698**, based on **2,887** at FY25 and **2,509** at FY26. Trailing EBIT of **2,122** at the same tax rate on **6,295** closing invested capital gives **26.29%** after the acquisition increased the capital base. That second measure uses ending capital and only partial-period MaintainX earnings. For comparison, Bentley and PTC yield **12.24%** and **14.70%**, using filed operating income, a standardized 21% tax rate and average book debt plus equity less cash. These are historical book measures. The lower marginal **14.50%** assumption for A–C recognizes the size of the still-protected design franchise and the cost of future growth. D uses **9.34%**, equal to `r`. The terminal formula capitalizes P11 owner cash flow growing at `g`. It approximates the long-run interest burden even though the modeled book debt stock need not grow at exactly `g` from its P10 starting point. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1, longer-run medians](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) · [Autodesk, FY26 Form 10-K and Q3 FY27 Form 10-Q, balance sheets and operating statements](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm) · [Autodesk, Q3 FY27 Form 10-Q](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [Bentley Systems, FY2025 Form 10-K, balance sheets and statements of operations](https://www.sec.gov/Archives/edgar/data/1031308/000103130826000007/bsy-20251231.htm) · [PTC, FY26 Form 10-K, balance sheets and statements of operations](https://www.sec.gov/Archives/edgar/data/857005/000119312526470217/ptc-20260930.htm)

**Recovery, E.** The **5,379.08** pool comprises **2,750** for software and the operating franchise, plus **80%** of opening liquid assets, **75%** of filed receivables, **15%** of prepaids, **50%** of PP&E and **40%** of private investments. The **7,010.25** in claims comprises **4,500** face debt, **1,116** combined trade, payroll and other current accruals, **283** tax payables, **50%** of operating lease liabilities, **15%** of deferred revenue as customer claims, **40%** of long-term other operating liabilities and **230** in process costs. Franchise proceeds, recovery rates, settlement claims and timing are judgments. Avaya provides a precedent for operating assets continuing through a creditor-led reorganization. Its asset recoveries do not determine Autodesk's. [Autodesk, Q3 FY27 Form 10-Q, balance sheet and Note 11](https://www.sec.gov/Archives/edgar/data/769397/000076939726000071/adsk-20261031.htm) · [Avaya, February 2023 Form 8-K, Items 1.01 and 1.03](https://www.sec.gov/Archives/edgar/data/1418100/000119312523039349/d811637d8k.htm)

The no-new-borrowing sensitivity sets incremental financing to zero and refinances existing maturities. The pre-fade test freezes P5 operating margin, capex, D&A and commercial WC ratios through the later forecast. In A–D these P5 ratios are **31.20 / 0.90 / 2.00 / 0.45%**, **24.10 / 1.35 / 2.50 / 1.00%**, **21.80 / 1.05 / 2.05 / 1.10%** and **12.20 / 0.90 / 1.90 / 2.10%**, respectively. It retains the separate other-investment schedule in the explicit years and recomputes terminal reinvestment on the resulting NOPAT. In the discount-rate sensitivities, D's `R` follows the changed `r`, while A–C retain their benchmark return.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| A | 32.00% | Mature design revenue supports sales and overhead leverage, with R&D at 22.0% of sales. | Complex installed Revit and AutoCAD workflows. | 14.50% | PTC 14.70%, Bentley 12.24%, with Autodesk at 26.29% on closing post-deal capital. |
| B | 30.40% | Shared development and distribution offset part of the higher cloud and implementation burden. | Core workflow captivity plus repeat cross-project coordination where owners adopt shared asset histories. | 14.50% | PTC and Bentley book ROIC, with the incremental cost of lifecycle delivery reflected in margin and reinvestment. |
| C | 25.50% | Lower selling and implementation intensity partly offsets fewer high-margin seats and ongoing compute costs. | Complex workflow captivity survives even as spend per retained account falls. | 14.50% | PTC and Bentley engineering-software returns. The reduced seat economics appear in growth and margins. |
| D | 19.10% | A reduced cost base supports the remaining products alongside persistent price competition. | None at a scale that supports a company-wide return premium. | 9.34% | None |

## Sensitivities

USD per diluted share, after each equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $233.95 | $170.83 | $177.75 | $194.05 |
| B | $323.06 | $222.07 | $227.01 | $217.66 |
| C | $123.76 | $95.34 | $99.67 | $96.56 |
| D | $63.22 | $52.54 | $52.44 | $44.16 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Design Franchise | 0.55 | $197.39 |
| B | Lifecycle Platform | 0.25 | $263.75 |
| C | Seat Compression | 0.10 | $107.54 |
| D | Workflow Displacement | 0.09 | $57.21 |
| E | Creditor Restructuring | 0.01 | $0.00 |
| | **Probability-weighted model value** | **1.00** | **$190.41** |