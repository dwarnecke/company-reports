**Constants — November 30, 2026 | `r = 0.0493 + 0.0441 = 0.0934` exactly | 90.3749970304 million diluted Class A shares | $295.2867227 million of excess assets | `L = 5,539 / 6,315 = 0.8771179730799683…` | USD millions except volume in USD billions, yields in basis points, percentages, and per-share values in USD.** [U.S. Treasury, Daily Treasury Par Yield Curve, November 30, 2026, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) · [Aswath Damodaran, November 1, 2026 implied U.S. equity risk premium, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

## Outcome schedules

**Probability-weighted value is $48.37 per Class A share.** The five outcomes and probabilities are those from Weigh. The PowerShell model uses decimal arithmetic, discounts period-end cash by repeated multiplication, and verifies the opening and annual balance sheets. The displayed schedules round dollar amounts to the nearest million. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261130T211346Z-f41f/workings/03-model-dcf.ps1)

P1 runs from December 1, 2026 through November 30, 2027. P10 ends November 30, 2036. Product revenue columns show **payments retained after network fees / tax-free shopping / subscription and other / Paramount**. Gross revenue adds estimated network fees. Growth and operating margin use revenue after network fees. Gross profit includes production D&A. The P&L deducts SBC, and the owner cash flow calculation leaves it expensed.

In the balance-sheet schedules, **operating assets** are closing net working capital, core productive assets, amortizable acquired intangibles and goodwill, in that order. Add $250m of operating cash and $171m of other net operating assets to get invested capital. The **funding** column shows debt, TRA and earnout claims, preferred book capital and common book capital, in that order. Add $127m of subsidiary minority book capital to get the same total. Common book capital rolls with net income to common less owner distributions, plus the preferred book transfer at conversion. Negative owner flow is an owner contribution at `r`. The model prices one constant share count throughout.

| Opening position, November 30, 2026 | Cash before earmark and operating reserve | Net WC / core / acquired intangibles / goodwill | Invested capital | Debt / TRA and earnouts / preferred / common |
|---|---:|---:|---:|---:|
| All going concerns | 1,170.29 | −11.67 / 616.00 / 2,613.90 / 2,888.10 | 6,527.33 | 4,906.00 / 312.00 / 988.00 / 194.33 |

### A · Embedded Continuity · 0.45

**$57.07 per share**, unfloored and floored. Existing relationships support the initial volume gain. Enterprise mix steadily lowers yield, and volume growth slows as incremental wins become smaller against the installed base. Net operating margin rises from 19.9% to 26.0% by P5 as acquired amortization falls relative to sales and overhead grows more slowly than revenue. From P6, replacement spending and its amortization absorb further scale benefits. P10 growth of 2.9% is close to the 2.8% perpetuity rate.

| P | Volume @ bps | Product revenue | Gross / net revenue | Growth % | Gross profit / EBIT / margin % | G&A / selling and professional / R&D / SBC | Interest / tax / NCI / preferred dividends | Net income to common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 269.4 @ 64.0 | 1,724 / 481 / 414 / 44 | 5,545 / 2,662 | 8.8 | 1,829 / 531 / 19.9 | 851 / 121 / 8 / 99 | 309 / 91 / 8 / 62 | 61 |
| 2 | 291.7 @ 64.0 | 1,867 / 511 / 422 / 49 | 5,970 / 2,849 | 7.0 | 1,970 / 626 / 22.0 | 886 / 125 / 9 / 105 | 308 / 113 / 8 / 31 | 165 |
| 3 | 315.3 @ 63.5 | 2,003 / 536 / 433 / 55 | 6,402 / 3,028 | 6.3 | 2,104 / 719 / 23.8 | 912 / 127 / 12 / 112 | 308 / 136 / 8 / 0 | 268 |
| 4 | 339.1 @ 63.0 | 2,137 / 561 / 446 / 61 | 6,833 / 3,205 | 5.8 | 2,231 / 804 / 25.1 | 939 / 131 / 13 / 115 | 308 / 157 / 9 / 0 | 331 |
| 5 | 362.9 @ 62.5 | 2,270 / 583 / 459 / 66 | 7,262 / 3,378 | 5.4 | 2,351 / 879 / 26.0 | 963 / 135 / 14 / 122 | 309 / 181 / 9 / 0 | 381 |
| 6 | 385.8 @ 62.3 | 2,404 / 605 / 472 / 72 | 7,681 / 3,553 | 5.2 | 2,469 / 932 / 26.2 | 1,007 / 141 / 14 / 127 | 310 / 196 / 9 / 0 | 418 |
| 7 | 407.2 @ 62.1 | 2,529 / 627 / 486 / 77 | 8,075 / 3,719 | 4.7 | 2,578 / 977 / 26.3 | 1,048 / 147 / 15 / 132 | 313 / 205 / 9 / 0 | 449 |
| 8 | 426.6 @ 61.9 | 2,642 / 648 / 500 / 81 | 8,435 / 3,870 | 4.1 | 2,675 / 1,012 / 26.1 | 1,084 / 152 / 15 / 137 | 317 / 212 / 9 / 0 | 473 |
| 9 | 443.8 @ 61.7 | 2,739 / 667 / 515 / 85 | 8,755 / 4,006 | 3.5 | 2,763 / 1,049 / 26.2 | 1,116 / 157 / 16 / 141 | 324 / 220 / 10 / 0 | 496 |
| 10 | 458.3 @ 61.5 | 2,819 / 686 / 531 / 88 | 9,027 / 4,123 | 2.9 | 2,833 / 1,067 / 25.9 | 1,142 / 161 / 16 / 144 | 332 / 221 / 10 / 0 | 504 |

| P | D&A / capex / WC investment / other reinvestment | Debt change / total net borrowing | Owner flow / PV | Operating assets | Invested capital | Funding |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 482 / 304 / 33 / 125 | −17 / −37 | 44 / 40 | 21 / 752 / 2,426 / 2,888 | 6,508 | 4,889 / 292 / 988 / 212 |
| 2 | 491 / 322 / 22 / 140 | −6 / −35 | 137 / 115 | 43 / 894 / 2,254 / 2,888 | 6,500 | 4,882 / 263 / 0 / 1,228 |
| 3 | 507 / 339 / 22 / 151 | 4 / −88 | 175 / 134 | 65 / 1,040 / 2,092 / 2,888 | 6,505 | 4,887 / 171 / 0 / 1,321 |
| 4 | 529 / 359 / 21 / 163 | 13 / −11 | 306 / 214 | 86 / 1,190 / 1,935 / 2,888 | 6,520 | 4,900 / 147 / 0 / 1,346 |
| 5 | 557 / 378 / 21 / 176 | 16 / −9 | 354 / 226 | 107 / 1,346 / 1,777 / 2,888 | 6,538 | 4,916 / 122 / 0 / 1,374 |
| 6 | 582 / 398 / 21 / 216 | 47 / 22 | 386 / 226 | 128 / 1,506 / 1,649 / 2,888 | 6,592 | 4,962 / 97 / 0 / 1,405 |
| 7 | 611 / 416 / 20 / 260 | 75 / 50 | 414 / 222 | 148 / 1,671 / 1,549 / 2,888 | 6,677 | 5,037 / 72 / 0 / 1,441 |
| 8 | 645 / 433 / 18 / 310 | 102 / 77 | 433 / 212 | 166 / 1,840 / 1,478 / 2,888 | 6,793 | 5,139 / 47 / 0 / 1,480 |
| 9 | 670 / 449 / 16 / 360 | 136 / 112 | 453 / 203 | 182 / 2,012 / 1,445 / 2,888 | 6,948 | 5,275 / 23 / 0 / 1,523 |
| 10 | 706 / 462 / 14 / 423 | 170 / 147 | 457 / 187 | 196 / 2,185 / 1,451 / 2,888 | 7,141 | 5,445 / 0 / 0 / 1,570 |

### B · Retail Distribution · 0.20

**$88.80 per share**, unfloored and floored. Acquiring attachment accelerates through P2–P3 as successive retailer cohorts convert. The first year has the lowest margin of the two upside cases because deployments, commercial staffing and integration lead the revenue. Shared selling and servicing improve contribution through P5. Competitor bundles limit retained yield, and replacement amortization absorbs further overhead leverage after P6. P10 growth and terminal growth are both approximately 3.2%.

| P | Volume @ bps | Product revenue | Gross / net revenue | Growth % | Gross profit / EBIT / margin % | G&A / selling and professional / R&D / SBC | Interest / tax / NCI / preferred dividends | Net income to common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 273.9 @ 64.5 | 1,765 / 483 / 415 / 44 | 5,638 / 2,707 | 10.6 | 1,852 / 511 / 18.9 | 875 / 130 / 11 / 103 | 309 / 86 / 8 / 62 | 47 |
| 2 | 310.9 @ 65.4 | 2,034 / 518 / 427 / 52 | 6,356 / 3,030 | 11.9 | 2,080 / 616 / 20.3 | 961 / 148 / 15 / 115 | 309 / 110 / 8 / 31 | 157 |
| 3 | 354.5 @ 66.0 | 2,338 / 551 / 443 / 61 | 7,187 / 3,393 | 12.0 | 2,348 / 797 / 23.5 | 1,018 / 153 / 17 / 129 | 310 / 155 / 9 / 0 | 323 |
| 4 | 399.2 @ 66.5 | 2,653 / 585 / 461 / 70 | 8,041 / 3,770 | 11.1 | 2,623 / 986 / 26.2 | 1,071 / 158 / 19 / 139 | 316 / 202 / 9 / 0 | 459 |
| 5 | 443.6 @ 66.0 | 2,929 / 615 / 480 / 80 | 8,849 / 4,103 | 8.8 | 2,864 / 1,148 / 28.0 | 1,112 / 164 / 21 / 152 | 322 / 247 / 9 / 0 | 570 |
| 6 | 486.3 @ 65.6 | 3,192 / 643 / 498 / 89 | 9,625 / 4,421 | 7.8 | 3,086 / 1,250 / 28.3 | 1,194 / 175 / 22 / 163 | 316 / 277 / 10 / 0 | 648 |
| 7 | 526.0 @ 65.2 | 3,431 / 672 / 516 / 97 | 10,343 / 4,715 | 6.7 | 3,288 / 1,339 / 28.4 | 1,268 / 185 / 24 / 173 | 323 / 297 / 10 / 0 | 709 |
| 8 | 561.1 @ 64.8 | 3,637 / 699 / 534 / 104 | 10,978 / 4,975 | 5.5 | 3,463 / 1,409 / 28.3 | 1,333 / 193 / 25 / 181 | 332 / 312 / 10 / 0 | 755 |
| 9 | 590.2 @ 64.4 | 3,803 / 725 / 552 / 111 | 11,506 / 5,191 | 4.3 | 3,609 / 1,471 / 28.3 | 1,386 / 199 / 26 / 188 | 343 / 324 / 11 / 0 | 793 |
| 10 | 612.2 @ 64.0 | 3,920 / 750 / 571 / 115 | 11,906 / 5,355 | 3.2 | 3,712 / 1,499 / 28.0 | 1,425 / 204 / 27 / 193 | 357 / 327 / 11 / 0 | 804 |

| P | D&A / capex / WC investment / other reinvestment | Debt change / total net borrowing | Owner flow / PV | Operating assets | Invested capital | Funding |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 486 / 339 / 48 / 137 | 0 / −20 | −12 / −11 | 37 / 792 / 2,429 / 2,888 | 6,566 | 4,906 / 292 / 988 / 253 |
| 2 | 515 / 391 / 55 / 164 | 14 / −15 | 47 / 40 | 92 / 998 / 2,263 / 2,933 | 6,706 | 4,920 / 308 / 0 / 1,351 |
| 3 | 553 / 424 / 58 / 180 | 96 / −41 | 173 / 132 | 150 / 1,201 / 2,110 / 2,933 | 6,815 | 5,016 / 171 / 0 / 1,501 |
| 4 | 605 / 452 / 56 / 200 | 91 / 67 | 423 / 296 | 206 / 1,390 / 1,969 / 2,933 | 6,919 | 5,107 / 147 / 0 / 1,538 |
| 5 | 657 / 480 / 47 / 217 | 76 / 51 | 534 / 342 | 253 / 1,570 / 1,829 / 2,933 | 7,006 | 5,183 / 122 / 0 / 1,574 |
| 6 | 700 / 516 / 44 / 269 | 112 / 87 | 607 / 355 | 297 / 1,761 / 1,722 / 2,933 | 7,134 | 5,296 / 97 / 0 / 1,614 |
| 7 | 747 / 548 / 40 / 327 | 147 / 122 | 663 / 355 | 337 / 1,961 / 1,650 / 2,933 | 7,302 | 5,443 / 72 / 0 / 1,660 |
| 8 | 798 / 576 / 35 / 396 | 184 / 159 | 704 / 345 | 371 / 2,168 / 1,618 / 2,933 | 7,512 | 5,627 / 47 / 0 / 1,711 |
| 9 | 838 / 599 / 29 / 471 | 229 / 205 | 737 / 330 | 400 / 2,380 / 1,638 / 2,933 | 7,772 | 5,856 / 23 / 0 / 1,767 |
| 10 | 889 / 616 / 21 / 566 | 275 / 252 | 743 / 304 | 421 / 2,594 / 1,717 / 2,933 | 8,086 | 6,131 / 0 / 0 / 1,828 |

### C · Processor Substitution · 0.20

**$6.45 per share**, unfloored and floored. Repricing and routing losses compress payments yield to about 52 bps. Refund growth cushions the loss. Net revenue contracts in P2–P4, while overhead and servicing adjust gradually. Later growth resumes from a smaller payments base, and a narrower cost structure lifts operating margin to 19.5%. Opening debt keeps interest high, and this path has no capacity for incremental borrowing under the modeled credit limit. P10 has 2.2% growth against 2.0% long-term.

| P | Volume @ bps | Product revenue | Gross / net revenue | Growth % | Gross profit / EBIT / margin % | G&A / selling and professional / R&D / SBC | Interest / tax / NCI / preferred dividends | Net income to common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 258.1 @ 62.2 | 1,605 / 481 / 409 / 44 | 5,300 / 2,538 | 3.7 | 1,713 / 416 / 16.4 | 858 / 120 / 8 / 94 | 309 / 61 / 8 / 62 | −24 |
| 2 | 263.1 @ 59.2 | 1,559 / 508 / 406 / 48 | 5,336 / 2,521 | −0.7 | 1,680 / 396 / 15.7 | 849 / 124 / 8 / 93 | 307 / 54 / 8 / 31 | −3 |
| 3 | 267.3 @ 57.2 | 1,528 / 532 / 402 / 51 | 5,373 / 2,513 | −0.3 | 1,654 / 404 / 16.1 | 829 / 118 / 8 / 90 | 303 / 55 / 8 / 0 | 38 |
| 4 | 270.1 @ 54.7 | 1,478 / 553 / 400 / 55 | 5,375 / 2,485 | −1.1 | 1,621 / 405 / 16.3 | 805 / 112 / 10 / 87 | 299 / 55 / 8 / 0 | 42 |
| 5 | 274.8 @ 53.1 | 1,460 / 573 / 401 / 58 | 5,431 / 2,491 | 0.2 | 1,624 / 431 / 17.3 | 787 / 107 / 10 / 85 | 294 / 68 / 9 / 0 | 60 |
| 6 | 280.1 @ 52.8 | 1,479 / 592 / 403 / 61 | 5,531 / 2,534 | 1.7 | 1,656 / 455 / 17.9 | 793 / 107 / 10 / 86 | 334 / 65 / 9 / 0 | 47 |
| 7 | 285.9 @ 52.6 | 1,504 / 610 / 406 / 63 | 5,642 / 2,584 | 1.9 | 1,691 / 477 / 18.4 | 800 / 107 / 10 / 88 | 331 / 71 / 9 / 0 | 66 |
| 8 | 292.2 @ 52.4 | 1,531 / 628 / 411 / 66 | 5,763 / 2,636 | 2.0 | 1,727 / 495 / 18.8 | 808 / 107 / 11 / 90 | 330 / 75 / 9 / 0 | 81 |
| 9 | 299.0 @ 52.2 | 1,561 / 646 / 417 / 68 | 5,892 / 2,692 | 2.1 | 1,768 / 522 / 19.4 | 816 / 107 / 11 / 92 | 330 / 81 / 9 / 0 | 102 |
| 10 | 306.5 @ 52.0 | 1,594 / 663 / 424 / 70 | 6,031 / 2,751 | 2.2 | 1,806 / 538 / 19.5 | 825 / 107 / 11 / 94 | 330 / 84 / 9 / 0 | 114 |

| P | D&A / capex / WC investment / other reinvestment | Debt change / total net borrowing | Owner flow / PV | Operating assets | Invested capital | Funding |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 470 / 283 / 30 / 112 | −39 / −59 | −38 / −35 | 19 / 743 / 2,412 / 2,888 | 6,483 | 4,867 / 292 / 988 / 209 |
| 2 | 458 / 272 / 7 / 113 | −57 / −86 | −24 / −20 | 26 / 864 / 2,218 / 2,863 | 6,393 | 4,810 / 238 / 0 / 1,218 |
| 3 | 450 / 264 / −1 / 113 | −65 / −132 | −20 / −15 | 25 / 977 / 2,032 / 2,863 | 6,318 | 4,745 / 171 / 0 / 1,276 |
| 4 | 445 / 256 / −4 / 112 | −71 / −95 | 28 / 20 | 21 / 1,082 / 1,850 / 2,863 | 6,237 | 4,674 / 147 / 0 / 1,290 |
| 5 | 448 / 254 / 1 / 112 | −72 / −97 | 45 / 29 | 22 / 1,181 / 1,668 / 2,863 | 6,156 | 4,602 / 122 / 0 / 1,305 |
| 6 | 453 / 258 / 6 / 144 | −40 / −65 | 28 / 16 | 28 / 1,281 / 1,517 / 2,863 | 6,110 | 4,562 / 97 / 0 / 1,324 |
| 7 | 462 / 264 / 6 / 177 | −14 / −39 | 43 / 23 | 34 / 1,381 / 1,395 / 2,863 | 6,095 | 4,548 / 72 / 0 / 1,347 |
| 8 | 477 / 269 / 7 / 213 | 0 / −25 | 44 / 21 | 41 / 1,482 / 1,300 / 2,863 | 6,107 | 4,548 / 47 / 0 / 1,385 |
| 9 | 484 / 275 / 7 / 249 | 0 / −24 | 32 / 14 | 48 / 1,583 / 1,238 / 2,863 | 6,154 | 4,548 / 23 / 0 / 1,455 |
| 10 | 505 / 281 / 8 / 296 | 0 / −23 | 13 / 5 | 56 / 1,685 / 1,207 / 2,863 | 6,232 | 4,548 / 0 / 0 / 1,557 |

### D · Refund Bypass · 0.10

**$36.44 per share**, unfloored and floored. Both served refund volumes and commission capture deteriorate early. Refund revenue settles at about $280m, compared with the $463m fiscal 2026 base. The payments business retains the existing switching barrier. Country servicing and related overhead resize from P3 onward, bringing margin up from 17.5% to 24.4%. P10 growth and long-term growth are both approximately 2.4%.

| P | Volume @ bps | Product revenue | Gross / net revenue | Growth % | Gross profit / EBIT / margin % | G&A / selling and professional / R&D / SBC | Interest / tax / NCI / preferred dividends | Net income to common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 268.3 @ 63.8 | 1,712 / 410 / 410 / 44 | 5,446 / 2,576 | 5.3 | 1,739 / 452 / 17.5 | 847 / 119 / 8 / 96 | 309 / 70 / 8 / 62 | 3 |
| 2 | 289.2 @ 63.5 | 1,837 / 350 / 414 / 48 | 5,744 / 2,649 | 2.9 | 1,777 / 475 / 17.9 | 861 / 122 / 8 / 98 | 307 / 74 / 8 / 31 | 54 |
| 3 | 311.1 @ 63.0 | 1,961 / 310 / 422 / 53 | 6,075 / 2,746 | 3.7 | 1,845 / 536 / 19.5 | 862 / 121 / 11 / 102 | 306 / 89 / 8 / 0 | 134 |
| 4 | 332.1 @ 62.5 | 2,077 / 291 / 430 / 57 | 6,408 / 2,855 | 4.0 | 1,927 / 617 / 21.6 | 859 / 120 / 11 / 103 | 304 / 109 / 7 / 0 | 197 |
| 5 | 352.2 @ 62.0 | 2,185 / 284 / 440 / 61 | 6,739 / 2,970 | 4.0 | 2,015 / 695 / 23.4 | 861 / 119 / 12 / 104 | 302 / 135 / 7 / 0 | 251 |
| 6 | 371.4 @ 61.7 | 2,292 / 280 / 451 / 65 | 7,062 / 3,088 | 4.0 | 2,099 / 735 / 23.8 | 890 / 123 / 12 / 108 | 323 / 141 / 7 / 0 | 265 |
| 7 | 389.2 @ 61.4 | 2,391 / 278 / 462 / 69 | 7,364 / 3,199 | 3.6 | 2,177 / 771 / 24.1 | 916 / 127 / 13 / 112 | 323 / 149 / 7 / 0 | 292 |
| 8 | 405.5 @ 61.1 | 2,479 / 278 / 473 / 72 | 7,641 / 3,302 | 3.2 | 2,248 / 799 / 24.2 | 940 / 130 / 13 / 116 | 325 / 155 / 7 / 0 | 312 |
| 9 | 420.0 @ 60.8 | 2,555 / 280 / 485 / 75 | 7,889 / 3,395 | 2.8 | 2,314 / 832 / 24.5 | 960 / 133 / 14 / 119 | 329 / 162 / 6 / 0 | 335 |
| 10 | 432.4 @ 60.5 | 2,617 / 284 / 497 / 77 | 8,102 / 3,475 | 2.4 | 2,368 / 849 / 24.4 | 977 / 136 / 14 / 122 | 335 / 164 / 6 / 0 | 345 |

| P | D&A / capex / WC investment / other reinvestment | Debt change / total net borrowing | Owner flow / PV | Operating assets | Invested capital | Funding |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 474 / 287 / 44 / 114 | −25 / −45 | −14 / −13 | 32 / 740 / 2,417 / 2,888 | 6,499 | 4,881 / 292 / 988 / 211 |
| 2 | 471 / 289 / 29 / 122 | −28 / −57 | 29 / 25 | 60 / 862 / 2,235 / 2,863 | 6,442 | 4,853 / 238 / 0 / 1,224 |
| 3 | 477 / 297 / 14 / 132 | −31 / −98 | 71 / 55 | 74 / 983 / 2,065 / 2,863 | 6,406 | 4,822 / 171 / 0 / 1,287 |
| 4 | 491 / 308 / 14 / 143 | −22 / −46 | 176 / 123 | 88 / 1,106 / 1,903 / 2,863 | 6,381 | 4,799 / 147 / 0 / 1,307 |
| 5 | 511 / 324 / 14 / 151 | −19 / −44 | 228 / 146 | 102 / 1,234 / 1,739 / 2,863 | 6,359 | 4,780 / 122 / 0 / 1,330 |
| 6 | 528 / 337 / 14 / 185 | 7 / −18 | 239 / 140 | 116 / 1,365 / 1,601 / 2,863 | 6,367 | 4,787 / 97 / 0 / 1,356 |
| 7 | 549 / 350 / 13 / 221 | 31 / 6 | 262 / 140 | 129 / 1,500 / 1,489 / 2,863 | 6,403 | 4,818 / 72 / 0 / 1,385 |
| 8 | 573 / 362 / 12 / 262 | 56 / 31 | 279 / 137 | 142 / 1,638 / 1,402 / 2,863 | 6,466 | 4,874 / 47 / 0 / 1,418 |
| 9 | 590 / 373 / 11 / 303 | 85 / 61 | 299 / 134 | 153 / 1,779 / 1,347 / 2,863 | 6,563 | 4,959 / 23 / 0 / 1,454 |
| 10 | 617 / 382 / 10 / 356 | 115 / 92 | 306 / 125 | 163 / 1,921 / 1,326 / 2,863 | 6,694 | 5,074 / 0 / 0 / 1,493 |

### E · Capital Restructuring · 0.05

**$0.00 per share after the floor.** The middle case is a negotiated restructuring at the end of P1, before the mandatory preferred conversion. The operating estate uses the values below. The $633m earmarked cash and corresponding note cancel at par in this economic schedule. Recovery marks are judgments. The Worldline comparison supports the form of the restructuring through business sales and capital repair. It supplies no Shift4 recovery rate. [Worldline, H1 2026 results, completed capital increase and divestitures](https://investors.worldline.com/en/home/news-events/financial-press-releases/2026/pr-2026_07_30_01) · [Shift4 Payments, Q3 2026 Form 10-Q, balance sheet, Notes 5–7 and Cash Requirements](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm)

| Recovery item | Treatment | Amount |
|---|---|---:|
| Goodwill and other acquired intangibles | 72% of $5,502m as a bundled franchise transfer | 3,961.44 |
| Core productive assets | 60% of $616m | 369.60 |
| Operating cash | Face amount | 250.00 |
| Receivables and other operating assets | 90% of $740m receivables and 50% of $127m prepaids and $70m other noncurrent operating assets | 764.50 |
| Net merchant settlements, ordinary payables, accruals and net lease obligations | Net settlement asset of $10m, less $902m ordinary cash liabilities and $2m net lease liability | −894.00 |
| **Recoverable operating estate** | | **4,451.54** |
| Excess assets | Opening balance after earmarked cash and operating reserve | 295.29 |
| Debt, TRA and earnouts | $4,906m core principal and $312m other financing claims | −5,218.00 |
| Preferred, subsidiary minorities and restructuring costs | $1,025.33m preferred face, $61.52m dividend claim, $127m minorities and $125m costs | −1,338.85 |
| **Unfloored residual at resolution** | Discounted one period at 9.34% for the per-share value | **−1,810.02** |
| **Unfloored / floored value per share** | | **−$18.32 / $0.00** |

### Terminal calculations

P11 keeps the P10 operating margin. The terminal reinvestment budget is `(g / R) × NOPAT`. Capex and D&A grow at `g`, and the P10 marginal working-capital rate applies to the additional revenue. The remaining investment goes to customer acquisition and replacement rights or capabilities. P6–P10 progressively fund that requirement, so P11 does not begin with a large unmodeled spending increase. Interest in P11 uses P10 closing debt.

| ID | `g` | `R` | NOPAT reinvested | P11 capex / D&A / WC / other | P11 NOPAT | P11 net income to common | P11 net investment | P11 net borrowing | P11 owner flow | Terminal value | PV P1–10 | PV terminal | Unfloored / floored per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2.80% | 11.00% | 25.45% | 474.76 / 725.65 / 13.85 / 435.81 | 780.89 | 516.98 | 198.77 | 174.35 | 492.56 | 7,531.46 | 1,778.22 | 3,083.81 | $57.07 / $57.07 |
| B | 3.20% | 11.00% | 29.09% | 635.59 / 917.61 / 22.28 / 583.81 | 1,113.99 | 826.00 | 324.07 | 284.25 | 786.18 | 12,804.26 | 2,487.41 | 5,242.81 | $88.80 / $88.80 |
| C | 2.00% | 9.34% | 21.41% | 286.26 / 515.24 / 7.15 / 302.15 | 375.11 | 121.46 | 80.32 | 0.00 | 41.14 | 560.48 | 57.79 | 229.49 | $6.45 / $6.45 |
| D | 2.40% | 11.00% | 21.82% | 391.46 / 631.98 / 10.01 / 364.22 | 612.83 | 353.04 | 133.71 | 117.28 | 336.61 | 4,850.33 | 1,011.53 | 1,986.01 | $36.44 / $36.44 |

The model divides P11 owner flow by `r − g`, then adds the two discounted cash-flow amounts and excess assets. In **C**, applying `L` mechanically at the terminal would increase value to **$10.79**. The base uses the credit constraint because estimated terminal opening net leverage is 3.71× against the case's 3.25× advance limit. That limit is a modeling judgment. The prescribed perpetuity also grows P11 cash flow at a single rate. If debt instead rolls indefinitely with incremental borrowing growing at `g` and the inherited debt difference held at par, the after-tax interest diagnostic changes per-share values by **−$0.76, −$3.14, +$3.23 and +$0.16** for A through D. The table uses the prescribed perpetuity.

## Material assumptions and evidence

Figures described as filed or reported come from the named primary sources. Forecast inputs, transaction allocations, tax availability, credit limits and recovery marks are judgments. All public sources were retrieved November 30, 2026.

[FOUR-Q3]: https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm
[FOUR-K]: https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm
[FOUR-L]: https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm
[FOUR-CLOSE]: https://investors.shift4.com/news-events/press-releases/detail/312/shift4-completes-acquisition-of-paramount-commerce
[FOUR-ONE]: https://investors.shift4.com/news-events/press-releases/detail/304/shift4-and-global-blue-launch-shift4-one-an-all-in-one-payment-tax-free-shopping-solution
[GB-20F]: https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm
[TOAST-K]: https://www.sec.gov/Archives/edgar/data/1650164/000165016426000057/tost-20251231.htm
[ORACLE]: https://docs.oracle.com/en/industries/hospitality/ochti/interface.pdf
[SHOP-Q3]: https://www.sec.gov/Archives/edgar/data/1594805/000159480526000068/shop-20260930.htm

| Assumption | Outcomes | Value and evidence |
|---|---|---|
| Calendar bridge and Q4 guidance | A–D | P1 takes one-third of estimated Q4 2026 and eleven-twelfths of FY2027, with Paramount timed separately. P2–P10 use one-twelfth of the prior fiscal year and eleven-twelfths of the current one. Q4 core volume is $67bn, retained payments $428.8m at 64 bps, refunds $105m and subscription $99m. The resulting $632.8m is inside filed Q4 guidance of $625–640m. FY2026 volume is $245bn and network-net revenue before Paramount is $2,453.8m, both inside guidance. Q4 EBIT is $122.8m versus the filed $130m in Q3. Q4 cost inputs are cash production $135m, G&A $203m, selling and professional $25m, R&D $2m, SBC $25m, ongoing D&A $63m and acquired D&A $57m. Adding all D&A, SBC and $29m estimated integration adjustments to EBIT gives comparable adjusted EBITDA of $296.8m, within the $285–300m guidance range. The softer refund quarter and higher investment explain the departure from Q3 run rates. December contributes $214.43m of network-net revenue to each P1 including Paramount. FY2027 full-year volume and network-net revenue are A $269.50bn/$2,670.35m, B $274.40bn/$2,719.39m, C $257.25bn/$2,535.11m, D $268.28bn/$2,576.17m. FY2027 is scenario judgment. C and D embed losses in their respective channels. [Shift4 Q3 2026 Shareholder Letter, Q4 and FY guidance and appendices][FOUR-L] · [Shift4 Q3 10-Q, statements of operations and Item 2][FOUR-Q3] |
| Opening cash, operating reserve and November timing | All | Start with filed cash $1,242m. Add $86.67m, two-thirds of a $130m Q4 cash-flow estimate, deduct $15.38m for the November preferred payment and $143m initial Paramount cash. The $130m estimate is $160m at the center of adjusted cash guidance less $30m of assumed adjustments. This timing proxy uses guidance and historical cash adjustments. Actual October and November receipts, factoring, working capital and undisclosed buybacks could change it. The result is $1,170.29m. Deduct the modeled $633m earmark and $250m minimum operating cash, then add $8m of securities. Merchant settlement cash of $396m stays in operating settlement accounts against the associated liabilities. The $250m reserve covers corporate and local liquidity. Additional restrictions within reported cash are unquantified. Investment income from the excess assets is excluded. [Shift4 Q3 10-Q, balance sheet, Notes 1, 5 and 15 and Liquidity][FOUR-Q3] · [Shift4 Q3 letter, free cash flow guidance and reconciliations][FOUR-L] · [Shift4, October 2 preferred dividend announcement, payment terms](https://d1io3yog0oux5.cloudfront.net/_91758df1d499f8354a690facd8fbd131/shift4/news/2026-10-02_Shift4_Announces_Fifth_Dividend_Date_for_308.pdf) · [Shift4, Paramount closing announcement][FOUR-CLOSE] |
| Operating capital and liability classification | All | Latest invested capital is $9,470m of assets less $1,242m cash and $8m investments, plus the $250m operating cash reserve, less $2,155m operating liabilities. The latter equals $7,890m total liabilities less $5,483m carrying debt, $227m TRA, $15m legacy cash earnouts and $10m accrued preferred dividend. `L` uses $5,539m face principal. Net merchant settlement and the offset Citizens funding are operating. Leases are operating with lease costs in expenses and the $55m right-of-use asset netted against the $57m lease liability. Ordinary payables and accruals, card collateral, deferred taxes and other operating balances stay operating. No separate material pension financing adjustment was identified. TRA and cash earnouts are modeled as financing claims. Preferred and minority interests are separate capital claims. The $171m fixed net other operating balance is −$2m net leases, $70m operating noncurrent assets, −$28m operating noncurrent liabilities and $131m net deferred taxes. The latter has no separate cash realization or excess-asset value. [Shift4 Q3 10-Q, balance sheet and Notes 1, 5, 7, 15 and 16][FOUR-Q3] |
| Operating opening adjustments | A–D | Start with September net WC of −$25m after preferred and earnout reclassification. Add two-thirds of the $20m Q4 operating WC estimate. Start with $594m core assets and add two-thirds of Q4 capex $76m plus customer acquisition $20m less core D&A $63m. Start with $2,586m acquired intangibles, add two-thirds of $3m rights spend less $57m legacy amortization, and put 30% of assumed $213m Paramount consideration in amortizable assets. Put 70% in goodwill. The opening $213m is $143m upfront plus a $70m earnout estimate pending purchase accounting. These are economic operating-account estimates. The separate liquidity bridge reflects estimated cash timing and does not establish a filed November accounting balance. [Shift4 Q3 10-Q, balance sheet, Notes 3 and 8–12, and Paramount signing terms][FOUR-Q3] · [Shift4 Paramount closing announcement][FOUR-CLOSE] |
| Shares and priority distributions | All | The fixed denominator is 74.943944m October Class A shares plus 2.897424m September gross awards plus 10.253296m preferred shares at 1.2224 Class A shares each. This chooses the upper contractual conversion endpoint from Research, without a price input. P1 and P2 pay $61.52m and $30.76m of preferred dividends before the May 2028 conversion. The $988m preferred book balance transfers in P2. Minority earnings start at $8m after the Up-C collapse and change linearly by 2.5%, 4.0%, 2.0% and −2.5% of that opening amount per year in A, B, C and D. Minority cash economics are deducted in net income to common. Its book equity stays $127m in the operating balance sheet. [Shift4 Q3 10-Q, cover and Notes 6–7 and 13–14][FOUR-Q3] · [Shift4 FY2025 10-K, Item 1A, preferred conversion][FOUR-K] |
| Paramount contribution and contingent payments | A–D | Paramount contributes $0.75m in the November closing week, $3.50m in December and $44m in FY2027. December cash production costs are 60% of its revenue. These estimates lack disclosed standalone sales. The issuer's stated upfront multiple of less than 8× implies standalone EBITDA above about $18m on the $143m initial payment, which anchors $44m revenue at roughly a 40% contribution margin. The model amortizes acquired Paramount intangibles at $8m per year for roughly eight years. Earnouts remeasure in P2 and are paid in P3 at A $70m, B $115m, C $45m and D $45m, compared with a filed cap of $174m. Remeasurement changes modeled goodwill and the liability together. [Shift4 Q3 10-Q, Item 2, Paramount terms][FOUR-Q3] · [Shift4 Q3 letter, Paramount transaction and earnout slide][FOUR-L] · [Payments Canada, Real-Time Rail launch and initial participants](https://www.payments.ca/canada-launches-real-time-rail-bringing-247-payment-infrastructure-national-economy) |
| Debt, TRA and legacy earnouts | A–D | The model pairs the $633m reserve with the August 2027 note at par, recognizing the economic effect of the July prefunding in opening capital. The remaining $4,906m accrues at 6.30% on opening debt through P5. Rates from the 2032 refinancing period are A 6.30%, B 6.10%, C 7.25%, D 6.75%. These are effective refinancing judgments anchored to the filed note coupons and floating loan rate. Ordinary principal rollovers are neutral to net borrowing. Negative `L × net investment` repays debt. Positive advances are the lesser of the policy amount, the $550m published revolver capacity and headroom to net leverage of 3.75× A/B, 3.25× C or 3.50× D, on projected EBITDA before SBC. The ceilings are underwriting proxies, with continuation of comparable capacity after refinancing assumed. C refinances existing debt at a higher cost but has no incremental headroom. TRA payments in P1–P10 are $14m, $20m, $22m, $24m, $25m, $25m, $25m, $25m, $24m and $23m. Legacy earnouts use $6m in P1 and $9m in P2. These payments and the Paramount earnout reduce total net borrowing. [Shift4 Q3 10-Q, Note 5, Note 16 and Liquidity][FOUR-Q3] · [Shift4 Q3 earnings call, CFO capital-structure remarks and earmark](https://www.fool.com/earnings/call-transcripts/2026/11/05/shift4-payments-four-q3-2026-earnings-call-transcript/) |
| Tax | A–D | The federal statutory rate is 21%. FY2025 filed cash taxes were $63m on $195m pretax income, or 32.31%. Book tax was $48m, or 24.62%. Management's normalized guidance used 26%. Apply 26% to positive pretax income plus 70% of scheduled legacy acquisition amortization as a book-to-cash adjustment for limited assumed tax basis. Assume $150m of the filed $276m federal NOLs remain usable at November, at up to $35m per year and 80% of an assumed 65% domestic share of taxable income. Benefit is at 21%. The filed state NOL balance was $328m. Separate state NOL, credit, entity-level interest-limitation and deferred-tax schedules are unavailable at useful precision. The model uses the disclosed mix and does not assign a second cash benefit for those balances. [Shift4 FY2025 10-K, income-tax note including rate, cash taxes and carryforwards][FOUR-K] · [Shift4 Q3 10-Q, income-tax note and acquisition tax treatment][FOUR-Q3] · [Shift4 Q3 letter, guidance tax assumption][FOUR-L] · [IRS, Form 1120 instructions, Schedule J and NOL deduction](https://www.irs.gov/instructions/i1120) |

### Revenue inputs

Each list gives FY2027–FY2031 and then the FY2036 endpoint. Intermediate FY2032–FY2035 inputs interpolate between FY2031 and FY2036. Paramount's growth sequence starts in FY2028 because FY2027 is a dollar input. Merchant fees are on network-net revenue and include gateway income. The model uses 107 bps of gross network fees for GAAP-style gross revenue. This is anchored to $1,914m of filed nine-month network fees on $178bn of payment volume. Network fees pass through revenue and cost at the same amount.

| ID | Payments volume growth % | Retained yield, bps | Refund volume growth % / change in net fee % | Subscription units growth % / price change % | Paramount growth % from FY2028 | Evidence for the path |
|---|---|---|---|---|---|---|
| A | 10, 9, 8, 7.5, 7 → 3.2 | 64, 64, 63.5, 63, 62.5 → 61.5 | 5, 5.5, 5, 4.5, 4 → 3 / 0, 0, 0, 0, 0 → −0.2 | 7, 6.5, 6, 5.5, 5 → 3.5 / −6, −4.5, −3, −2.5, −2 → −0.5 | 13, 12, 10, 9 → 3.5 | Organic payments grew in Q3 and larger merchants lowered unit pricing in FY2025. The early growth rates allow for merchant conversions and less incremental acquiring from the refund channel than B. Filed subscription revenue fell year over year, supporting continued rebundling pressure. [Shift4 FY2025 10-K, Items 1 and 7][FOUR-K] · [Shift4 Q3 letter, growth and merchant wins][FOUR-L] |
| B | 12, 14.5, 14, 12.5, 11 → 3.6 | 64.5, 65.5, 66, 66.5, 66 → 64 | 5.5, 6.5, 6, 5.5, 5 → 3.5 / 0, 0, 0.5, 0.5, 0 → −0.1 | 8, 8, 7.5, 7, 6 → 3.8 / −6.5, −5, −3.5, −2.5, −2 → −0.5 | 19, 18, 15, 13 → 4 | Shift4 One supplies the product and Global Blue supplies retailer access. Shopify is evidence of rising payment attachment through a distribution platform. Shift4 has not disclosed conversion cohorts, so the stronger early ramp is conditional on the Weigh outcome. Rival bundles and a finite eligible retailer base drive the fade. [Shift4 One launch][FOUR-ONE] · [Shopify Q3 2026 10-Q, Merchant Solutions][SHOP-Q3] · [Global Blue FY2025 20-F, competition and merchant terms][GB-20F] |
| C | 5, 2.5, 1.5, 1, 1.8 → 2.5 | 62, 59, 57, 54.5, 53 → 52 | 5, 5, 4.5, 4, 3.5 → 2.8 / 0, 0, 0, 0, 0 → −0.2 | 4.5, 3.5, 3, 2.5, 2.2 → 2.5 / −5, −4.5, −3.8, −2.8, −2 → −0.6 | 9, 7.5, 6.5, 5.5 → 2.8 | Oracle lists alternative integrations and offers its own acquiring. The volume and yield paths model renewal losses over several cycles. Nominal spending and a viable refund business allow stabilization once repricing runs through the book. [Oracle, Hospitality OPERA, electronic funds transfer interfaces][ORACLE] · [Shift4 FY2025 10-K, Item 1A, partner and merchant attrition][FOUR-K] |
| D | 9.5, 8.5, 7.5, 6.7, 6 → 2.9 | 63.8, 63.5, 63, 62.5, 62 → 60.5 | −7, −10, −7, −4, −1 → 1.5 / −5, −6.5, −4, −2, −1 → 0 | 6, 5.5, 5, 4.5, 4.2 → 3 / −6, −4.5, −3, −2.5, −1.7 → −0.5 | 11, 9.5, 8, 7 → 3 | Japan changed the workflow, Planet entered that market, and French Customs offers a direct route for merchants. These establish a mechanism for persistent deterioration in refund fees and served purchases. The modeled contraction is a case judgment. Comparable-country exposures remain undisclosed. [Japan Tourism Agency, tax-free refund method, transition and refund steps](https://www.mlit.go.jp/kankocho/tax-free/page01_000001_00028.html) · [French Customs, PABLO-Indépendants](https://www.douane.gouv.fr/demarche/adherer-pablo-independants-pablo-i) · [Planet, Japan Tax Free investment announcement](https://www.weareplanet.com/news/planet-becomes-major-investor-japan-tax-free) |

### Margin and reinvestment inputs

The sequences below are P1–P5 model rates before applying the Q4 December override to P1, followed by P10. P6–P9 interpolate. Ratios are percentages of revenue after network fees, except WC, which applies to the **change** in that revenue.

| ID | Cash production cost % | Cash G&A % | Selling and professional / R&D / SBC % | Cash capex / core D&A % | Customer acquisition / initial replacement rights % | Marginal WC % |
|---|---|---|---|---|---|---|
| A | 21.4, 21.3, 21.1, 21.0, 21.0 → 21.5 | 32.0, 31.1, 30.1, 29.3, 28.5 → 27.7 | 4.6, 4.4, 4.2, 4.1, 4.0 → 3.9 / 0.3, 0.3, 0.4, 0.4, 0.4 → 0.4 / 3.7, 3.7, 3.7, 3.6, 3.6 → 3.5 | 11.4, 11.3, 11.2, 11.2, 11.2 → 11.2 / 9.4, 9.4, 9.5, 9.6, 9.7 → 10.1 | 3.1 throughout / 1.7, 1.8, 1.9, 2.0, 2.1 → 2.5 | 12 throughout |
| B | 21.8, 21.8, 21.4, 21.0, 20.7 → 20.9 | 32.4, 31.7, 30.0, 28.4, 27.1 → 26.6 | 4.9, 4.9, 4.5, 4.2, 4.0 → 3.8 / 0.4, 0.5, 0.5, 0.5, 0.5 → 0.5 / 3.8, 3.8, 3.8, 3.7, 3.7 → 3.6 | 12.6, 12.9, 12.5, 12.0, 11.7 → 11.5 / 9.4, 9.6, 9.8, 10.1, 10.3 → 10.5 | 3.4, 3.5, 3.3, 3.1, 3.0 → 3.0 / 1.8, 1.9, 2.0, 2.2, 2.3 → 2.5 | 16, 17, 16, 15, 14 → 13 |
| C | 22.6, 23.5, 24.4, 25.0, 25.0 → 24.4 | 34.0, 33.7, 33.0, 32.4, 31.6 → 30.0 | 4.8, 4.9, 4.7, 4.5, 4.3 → 3.9 / 0.3, 0.3, 0.3, 0.4, 0.4 → 0.4 / 3.7, 3.7, 3.6, 3.5, 3.4 → 3.4 | 11.1, 10.8, 10.5, 10.3, 10.2 → 10.2 / 9.4, 9.4, 9.4, 9.4, 9.4 → 9.5 | 3.3, 3.4, 3.4, 3.3, 3.2 → 3.0 / 1.2, 1.1, 1.1, 1.2, 1.3 → 1.9 | 15, 15, 14, 13, 13 → 13 |
| D | 22.6, 23.2, 23.2, 22.9, 22.5 → 21.9 | 33.0, 32.5, 31.4, 30.1, 29.0 → 28.1 | 4.7, 4.6, 4.4, 4.2, 4.0 → 3.9 / 0.3, 0.3, 0.4, 0.4, 0.4 → 0.4 / 3.7, 3.7, 3.7, 3.6, 3.5 → 3.5 | 11.1, 10.9, 10.8, 10.8, 10.9 → 11.0 / 9.4, 9.4, 9.5, 9.6, 9.7 → 10.0 | 3.1 throughout / 1.4, 1.5, 1.7, 1.9, 2.0 → 2.3 | 15, 15, 14, 13, 12 → 12 |

- **Margin basis.** Research's operating margins on network-net revenue were 12.2%, 18.2%, 17.7% and 16.6% for FY2023, FY2024, FY2025 and the trailing period. Trailing cash production cost is approximately $509m on $2,431m net revenue after removing D&A embedded in cost of sales. Trailing G&A excluding SBC and related payroll taxes was approximately $778m, or 32%. FY2023–24 overhead was lighter before the Global Blue integration. A and D regain some of that scale as head-office functions spread over more volume. B gets additional reuse of sales and onboarding, with rollout costs first. The company cited nearly $50m of expected year-end run-rate synergies and a $70m 2027 target. The model reflects cost changes through the ratios. It applies no separate synergy addback. C pays more to keep merchants and spreads service costs over less retained revenue. Gross profit allocates 74% of core D&A and 33% of acquired D&A to production, anchored to the filed split. [Shift4 FY2025 10-K, operations and D&A note][FOUR-K] · [Shift4 Q3 10-Q, operations, Note 12 and Item 2][FOUR-Q3] · [Shift4 Q3 letter, opening letter and platform investments][FOUR-L]
- **Reinvestment and working capital.** Trailing cash capex was $271m and trailing capitalized customer acquisition was $76m, equal to about 11.1% and 3.1% of net revenue. Capitalized customer acquisition and purchased rights are in other reinvestment. Historical residual buyouts were $11m trailing, and acquisition cash net of the Bambora settlement-cash effect was $320m trailing. The budgets allow ordinary replacement rights and capabilities, with no new transformative acquisition or separately purchased growth assumed. Existing assets' acquired amortization uses the filed $57m remaining in FY2026 and $223m, $208m, $197m and $191m in FY2027–2030. Calendar estimates thereafter are $190m, $185m, $180m, $175m, $170m and $165m. The filing discloses $1,710m of acquired amortization after 2030 in aggregate. New rights amortize over seven years beginning the following period. From P6, rights spending fills a rising share of the gap between ordinary net investment and that required by `g/R × NOPAT`, reaching the full requirement in P10. The P10 implied maintenance and growth budgets carry into P11. WC is marginal because opening net WC is near zero and settlement balances offset. C and D add $20m and $35m, respectively, over P1–P2 for transition friction, and P1 includes $6.67m of the common Q4 WC timing estimate. The filing gives no maintenance-growth capex split or unfactored working-capital roll. [Shift4 FY2025 10-K, cash flow statement and acquisition note][FOUR-K] · [Shift4 Q3 10-Q, cash flows, factoring, Notes 8–12 and Liquidity][FOUR-Q3] · [Global Blue FY2025 20-F, Item 5, working capital and refund timing][GB-20F]
- **Terminal growth and return.** Long-run nominal growth is A 2.8%, B 3.2%, C 2.0% and D 2.4%. The range is below the longer-run nominal growth context implied by the September Fed projections. It reflects slowing share gains in A/B, an inflation-like mature path in C and a smaller refund base in D. Shift4's own historical after-tax operating return was **5.61%** for FY2024 on $3,259m closing capital, **5.52%** for FY2025 on the average of $3,259m and $6,153m, and **4.72%** trailing on $6,315m September capital, using 26% normalized tax. Those historical returns include acquisition capital. For A/B/D, **11.00%** is a judgment on new capital in the large retained payments business. Toast earned an **11.78%** conservative benchmark using $292m FY2025 EBIT at 26% normalized tax divided by average total book equity of $1,545m and $2,124m, before removing any financial assets. Toast's balance sheet and acquisition history differ from Shift4's. The size of Shift4's deeply integrated merchant subset is undisclosed, which makes application of the benchmark to consolidated incremental capital a material judgment. C uses `R = r` because no surviving moat sufficiently carries the consolidated result. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1, longer run](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) · [Shift4 FY2025 10-K, audited balance sheets and income statements][FOUR-K] · [Shift4 Q3 10-Q, balance sheet][FOUR-Q3] · [Toast FY2025 Form 10-K, Item 8, statements of operations and balance sheets][TOAST-K]
- **Sensitivity definitions.** The discount-only cases use 8.34% and 10.34%, keeping the 11% benchmark fixed in A/B/D and applying the changed `r` to C's terminal `R`. The no-new-borrowing case removes positive advances, including P11, and retains repayments and neutral refinancing. The ratio case holds P5 ratios from P6 through terminal. In order, P5 operating margin, cash capex/net revenue, total D&A/net revenue and marginal WC are **26.02%, 11.20%, 16.48%, 12%** in A, **27.99%, 11.70%, 16.01%, 14%** in B, **17.29%, 10.20%, 18.01%, 13%** in C and **23.39%, 10.90%, 17.21%, 12%** in D. The forecast revenue drivers continue to fade.

## Persistence

| ID | Period-10 operating margin on network-net revenue | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 25.9% | Support and overhead spread across more volume, partly offset by enterprise pricing and recurring equipment and intangible replacement | Installed-workflow captivity in deeply integrated payments | 11.00% | Toast 11.78% after-tax EBIT/average book equity proxy |
| B | 28.0% | Repeatable retailer attachment supports shared sales and service. Rival bundles limit yield, and continued deployment and rights investment support the installed base | Installed-workflow captivity in payments, with outcome-dependent Global Blue access. No distinct moat for the terminal itself | 11.00% | Toast 11.78% proxy. Shopify supports the attachment mechanism |
| C | 19.5% | Lower payment yield and higher variable servicing costs, with a smaller overhead footprint and a viable refund business | No consolidated moat premium. The surviving refund network is insufficient to support it | 9.34% | None |
| D | 24.4% | Core integrated payments retain scale. The smaller refund network is resized and carries less shared overhead | Installed-workflow captivity in core payments. Refund bypass removes the affected TFS protection | 11.00% | Toast 11.78% after-tax EBIT/average book equity proxy |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $68.25 | $48.90 | $44.03 | $57.28 |
| B | $108.52 | $74.71 | $65.53 | $88.52 |
| C | $6.45 | $6.26 | $6.45 | $3.53 |
| D | $43.32 | $31.33 | $28.34 | $34.22 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Embedded Continuity | 0.45 | $57.07 |
| B | Retail Distribution | 0.20 | $88.80 |
| C | Processor Substitution | 0.20 | $6.45 |
| D | Refund Bypass | 0.10 | $36.44 |
| E | Capital Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted** | **1.00** | **$48.37** |