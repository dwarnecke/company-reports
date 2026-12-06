# FIS model

**Constants —** `r = 0.0932 = 0.0491 + 0.0441` without rounding: 4.91% nominal 10-year Treasury par yield dated November 24, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/24/2026 row, retrieved November 24, 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.41% November 1, 2026 trailing-12-month adjusted-payout U.S. implied ERP ([Aswath Damodaran, Equity Risk Premiums, retrieved November 24, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 24, 2026; diluted shares **517.000 million**; net excess assets **$(110.833) million**; `L = 20,769 / (20,769 + 16,231 − 740) = 57.277992%`; units are USD millions except per-share figures.

Calculations use PowerShell `[decimal]` arithmetic and repeated multiplication for discount factors. The check `1 / 1.1 / 1.1 = 0.826446280992` passed. The reproducible model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261124T210016Z-95f6/workings/03-model-dcf.ps1).

## Outcome schedules

All periods end November 24. Figures are rounded to the nearest $1 million for display; valuation uses unrounded decimals. “EBITDA” is after all SBC. Pre-SBC EBITDA therefore equals displayed EBITDA plus SBC, and SBC is never added back to owner cash flow.

`Owner cash flow = normalized NI to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

### O1 — Integrated Platform

P1 blends 37 days of FY2026 guidance with 328 days of the O1 FY2027 assumptions. Delayed implementations complete, Total Issuing cross-sales gain traction, and exceptional cash costs decline.

| P | Year | Banking revenue | Capital revenue | Corporate revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027 | 10,015 | 3,283 | 237 | 5,583 | 203 | 2,504 | 3,079 | 810 | 522 | 1,747 |
| 2 | 2028 | 10,466 | 3,447 | 119 | 6,050 | 210 | 2,455 | 3,595 | 815 | 639 | 2,140 |
| 3 | 2029 | 10,989 | 3,636 | 59 | 6,507 | 213 | 2,350 | 4,158 | 817 | 768 | 2,572 |
| 4 | 2030 | 11,539 | 3,836 | 30 | 6,841 | 216 | 2,234 | 4,608 | 819 | 877 | 2,912 |
| 5 | 2031 | 12,093 | 4,028 | 15 | 7,093 | 218 | 2,098 | 4,995 | 820 | 972 | 3,203 |
| 6 | 2032 | 12,637 | 4,217 | 11 | 7,332 | 219 | 1,990 | 5,342 | 823 | 1,059 | 3,460 |
| 7 | 2033 | 13,168 | 4,403 | 11 | 7,556 | 220 | 1,899 | 5,657 | 829 | 1,138 | 3,690 |
| 8 | 2034 | 13,694 | 4,584 | 11 | 7,810 | 219 | 1,829 | 5,981 | 819 | 1,224 | 3,938 |
| 9 | 2035 | 14,215 | 4,758 | 11 | 8,031 | 228 | 1,746 | 6,284 | 812 | 1,306 | 4,167 |
| 10 | 2036 | 14,726 | 4,929 | 11 | 8,280 | 236 | 1,691 | 6,589 | 808 | 1,388 | 4,394 |

| P | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,218 | 21 | 598 | (382) | 2,032 | 20,387 |
| 2 | 1,263 | 7 | 400 | (450) | 2,476 | 19,937 |
| 3 | 1,322 | 12 | 236 | (447) | 2,905 | 19,490 |
| 4 | 1,340 | 13 | 140 | (424) | 3,229 | 19,066 |
| 5 | 1,355 | 12 | 88 | (368) | 3,477 | 18,698 |
| 6 | 1,383 | 28 | 85 | (283) | 3,672 | 18,415 |
| 7 | 1,407 | 27 | 81 | (220) | 3,855 | 18,195 |
| 8 | 1,427 | 27 | 114 | (150) | 4,050 | 18,045 |
| 9 | 1,443 | 26 | 113 | (94) | 4,237 | 17,950 |
| 10 | 1,475 | 26 | 111 | (45) | 4,428 | 17,905 |

| P | NWC | Deferred-contract assets | Fixed/intangible assets | Goodwill | Other net operating assets | Invested capital | Debt | Equity financing plug |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 568 | 1,354 | 9,063 | 25,002 | (988) | 35,000 | 20,387 | 14,613 |
| 2 | 575 | 1,403 | 7,870 | 25,002 | (1,024) | 33,827 | 19,937 | 13,890 |
| 3 | 587 | 1,439 | 6,843 | 25,002 | (1,071) | 32,800 | 19,490 | 13,310 |
| 4 | 601 | 1,479 | 5,949 | 25,002 | (1,124) | 31,907 | 19,066 | 12,841 |
| 5 | 613 | 1,517 | 5,207 | 25,002 | (1,177) | 31,161 | 18,698 | 12,463 |
| 6 | 641 | 1,552 | 4,600 | 25,002 | (1,231) | 30,564 | 18,415 | 12,149 |
| 7 | 668 | 1,582 | 4,107 | 25,002 | (1,283) | 30,077 | 18,195 | 11,882 |
| 8 | 695 | 1,646 | 3,705 | 25,002 | (1,334) | 29,714 | 18,045 | 11,669 |
| 9 | 721 | 1,709 | 3,401 | 25,002 | (1,385) | 29,448 | 17,950 | 11,498 |
| 10 | 747 | 1,770 | 3,185 | 25,002 | (1,435) | 29,269 | 17,905 | 11,364 |

Every balance-sheet check is zero. P10 operating margin is 33.5%. With `g=3.5%`, `R=18%` and 19.4444% of P11 NOPAT reinvested, P11 NOPAT is $5,183 million, net investment $1,008 million and owner cash flow $4,140 million. Terminal value is $71,136 million.

PV of P1–P10 cash flow is $20,560 million; PV of terminal value is $29,181 million; adding $(111) million net excess assets gives an unfloored equity value of $49,630 million, or **$96.00 per share**. The floor does not bind.

### O2 — Captive Repair

P1 uses slower FY2027 Banking growth and a slight Capital decline. Existing customer captivity remains, but there is no new enterprise-wide platform moat.

| P | Year | Banking revenue | Capital revenue | Corporate revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027 | 9,949 | 3,253 | 237 | 5,344 | 202 | 2,486 | 2,858 | 810 | 471 | 1,577 |
| 2 | 2028 | 10,247 | 3,367 | 119 | 5,444 | 206 | 2,403 | 3,040 | 837 | 507 | 1,697 |
| 3 | 2029 | 10,637 | 3,519 | 59 | 5,802 | 206 | 2,274 | 3,528 | 841 | 618 | 2,069 |
| 4 | 2030 | 11,062 | 3,677 | 30 | 6,065 | 207 | 2,141 | 3,923 | 847 | 712 | 2,364 |
| 5 | 2031 | 11,482 | 3,831 | 15 | 6,260 | 207 | 2,023 | 4,236 | 853 | 788 | 2,596 |
| 6 | 2032 | 11,896 | 3,985 | 11 | 6,412 | 207 | 1,907 | 4,506 | 858 | 854 | 2,793 |
| 7 | 2033 | 12,312 | 4,136 | 11 | 6,560 | 206 | 1,811 | 4,749 | 866 | 915 | 2,968 |
| 8 | 2034 | 12,731 | 4,285 | 11 | 6,740 | 204 | 1,737 | 5,003 | 856 | 983 | 3,163 |
| 9 | 2035 | 13,138 | 4,431 | 11 | 6,924 | 211 | 1,653 | 5,272 | 849 | 1,055 | 3,368 |
| 10 | 2036 | 13,545 | 4,572 | 11 | 7,113 | 218 | 1,595 | 5,518 | 844 | 1,122 | 3,552 |

| P | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,210 | 17 | 638 | (356) | 1,842 | 20,413 |
| 2 | 1,236 | 12 | 479 | (387) | 1,985 | 20,026 |
| 3 | 1,279 | 20 | 398 | (330) | 2,315 | 19,696 |
| 4 | 1,300 | 9 | 276 | (319) | 2,602 | 19,377 |
| 5 | 1,318 | 8 | 174 | (300) | 2,819 | 19,077 |
| 6 | 1,319 | 23 | 122 | (254) | 2,982 | 18,823 |
| 7 | 1,333 | 23 | 95 | (206) | 3,122 | 18,617 |
| 8 | 1,345 | 23 | 85 | (163) | 3,285 | 18,455 |
| 9 | 1,354 | 22 | 83 | (111) | 3,450 | 18,344 |
| 10 | 1,360 | 22 | 99 | (65) | 3,601 | 18,278 |

| P | NWC | Deferred-contract assets | Fixed/intangible assets | Goodwill | Other net operating assets | Invested capital | Debt | Equity financing plug |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 564 | 1,344 | 9,072 | 25,002 | (981) | 35,002 | 20,413 | 14,589 |
| 2 | 577 | 1,373 | 7,905 | 25,002 | (1,002) | 33,855 | 20,026 | 13,829 |
| 3 | 597 | 1,421 | 6,910 | 25,002 | (1,037) | 32,893 | 19,696 | 13,197 |
| 4 | 606 | 1,447 | 6,068 | 25,002 | (1,078) | 32,045 | 19,377 | 12,669 |
| 5 | 613 | 1,472 | 5,363 | 25,002 | (1,118) | 31,331 | 19,077 | 12,254 |
| 6 | 636 | 1,494 | 4,775 | 25,002 | (1,159) | 30,747 | 18,823 | 11,924 |
| 7 | 658 | 1,514 | 4,298 | 25,002 | (1,201) | 30,271 | 18,617 | 11,654 |
| 8 | 681 | 1,549 | 3,906 | 25,002 | (1,242) | 29,896 | 18,455 | 11,442 |
| 9 | 703 | 1,582 | 3,607 | 25,002 | (1,283) | 29,612 | 18,344 | 11,268 |
| 10 | 725 | 1,632 | 3,372 | 25,002 | (1,323) | 29,408 | 18,278 | 11,129 |

P10 operating margin is 30.4%. With `g=3%`, `R=15%` and 20% reinvestment of P11 NOPAT, P11 NOPAT is $4,320 million, net investment $864 million and owner cash flow $3,311 million. Terminal value is $52,396 million.

PV of P1–P10 cash flow is $16,801 million; PV of terminal value is $21,493 million; adding net excess assets gives an unfloored and floored value of **$73.86 per share**.

### O3 — Modular Erosion

Revenue initially contracts, customer captivity fails, margins fall sharply, and defensive modernization and restructuring spending remain elevated. A $5 billion noncash Banking goodwill impairment is recorded in P2; it lowers the operating-balance-sheet equity plug but not owner cash flow.

| P | Year | Banking revenue | Capital revenue | Corporate revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027 | 9,793 | 3,209 | 237 | 4,873 | 199 | 2,449 | 2,424 | 914 | 347 | 1,163 |
| 2 | 2028 | 9,646 | 3,177 | 119 | 4,358 | 194 | 2,265 | 2,093 | 991 | 254 | 849 |
| 3 | 2029 | 9,550 | 3,161 | 59 | 3,876 | 192 | 2,107 | 1,769 | 1,068 | 161 | 539 |
| 4 | 2030 | 9,550 | 3,177 | 30 | 3,468 | 191 | 1,913 | 1,554 | 1,149 | 94 | 312 |
| 5 | 2031 | 9,598 | 3,209 | 15 | 3,266 | 186 | 1,731 | 1,535 | 1,233 | 70 | 232 |
| 6 | 2032 | 9,694 | 3,247 | 11 | 3,171 | 181 | 1,554 | 1,617 | 1,280 | 79 | 259 |
| 7 | 2033 | 9,810 | 3,289 | 11 | 3,250 | 177 | 1,442 | 1,808 | 1,330 | 113 | 365 |
| 8 | 2034 | 9,938 | 3,336 | 11 | 3,320 | 173 | 1,355 | 1,965 | 1,359 | 144 | 462 |
| 9 | 2035 | 10,077 | 3,386 | 11 | 3,367 | 168 | 1,280 | 2,087 | 1,369 | 171 | 547 |
| 10 | 2036 | 10,228 | 3,436 | 11 | 3,418 | 164 | 1,231 | 2,187 | 1,380 | 194 | 613 |

| P | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,390 | 49 | 794 | (124) | 1,255 | 20,645 |
| 2 | 1,359 | 25 | 708 | (99) | 922 | 20,547 |
| 3 | 1,341 | 43 | 670 | (30) | 562 | 20,516 |
| 4 | 1,314 | 38 | 624 | 36 | 285 | 20,552 |
| 5 | 1,282 | 42 | 557 | 86 | 168 | 20,638 |
| 6 | 1,269 | 33 | 488 | 136 | 157 | 20,774 |
| 7 | 1,246 | 10 | 428 | 138 | 263 | 20,912 |
| 8 | 1,235 | 10 | 378 | 154 | 347 | 21,066 |
| 9 | 1,226 | 11 | 342 | 172 | 419 | 21,238 |
| 10 | 1,231 | 12 | 320 | 190 | 471 | 21,428 |

| P | NWC | Deferred-contract assets | Fixed/intangible assets | Goodwill | Other net operating assets | Invested capital | Debt | Equity financing plug |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 596 | 1,350 | 9,290 | 25,002 | (966) | 35,272 | 20,645 | 14,627 |
| 2 | 621 | 1,359 | 8,384 | 20,002 | (944) | 29,422 | 20,547 | 8,875 |
| 3 | 664 | 1,379 | 7,618 | 20,002 | (932) | 28,731 | 20,516 | 8,215 |
| 4 | 702 | 1,403 | 7,018 | 20,002 | (931) | 28,194 | 20,552 | 7,642 |
| 5 | 744 | 1,410 | 6,569 | 20,002 | (935) | 27,790 | 20,638 | 7,152 |
| 6 | 777 | 1,399 | 6,284 | 20,002 | (945) | 27,517 | 20,774 | 6,744 |
| 7 | 787 | 1,377 | 6,088 | 20,002 | (957) | 27,296 | 20,912 | 6,385 |
| 8 | 797 | 1,355 | 5,968 | 20,002 | (969) | 27,153 | 21,066 | 6,087 |
| 9 | 808 | 1,347 | 5,914 | 20,002 | (983) | 27,089 | 21,238 | 5,851 |
| 10 | 821 | 1,368 | 5,914 | 20,002 | (998) | 27,107 | 21,428 | 5,679 |

P10 operating margin is 16.0%. No moat remains beyond P10, so `R=r=9.32%`. With `g=1.5%`, the reinvestment share is 16.0944%. P11 NOPAT is $1,687 million, net investment $272 million and owner cash flow $512 million. Terminal value is $6,553 million.

PV of P1–P10 cash flow is $3,441 million; PV of terminal value is $2,688 million; after net excess assets, unfloored and floored value is **$11.64 per share**.

### O4 — Strategic Separation

The model chooses the outcome’s Capital Markets sale variant because it is independently calculable without an offer or stock-price-derived multiple. Capital contributes through P1 and is sold at the end of P1. Retained Banking then follows approximately the O2 path.

Capital’s sale enterprise value is a standalone DCF using P1 revenue of $3,253 million, a 39% operating margin, 24% tax, `g=3%`, `R=15%`, and `r=9.32%`. Enterprise value is $12,572 million. After 15% tax, transaction and separation leakage, net proceeds are $10,686 million. Debt is reduced by $9,905 million to 2.8 times retained EBITDA.

| P | Year | Banking revenue | Capital revenue | Corporate revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027 | 9,949 | 3,253 | 237 | 5,344 | 202 | 2,486 | 2,858 | 810 | 471 | 1,577 |
| 2 | 2028 | 10,297 | — | 119 | 3,707 | 156 | 1,771 | 1,936 | 445 | 343 | 1,148 |
| 3 | 2029 | 10,709 | — | 59 | 3,962 | 156 | 1,669 | 2,293 | 445 | 425 | 1,423 |
| 4 | 2030 | 11,137 | — | 30 | 4,199 | 156 | 1,586 | 2,613 | 442 | 502 | 1,668 |
| 5 | 2031 | 11,560 | — | 15 | 4,393 | 156 | 1,505 | 2,888 | 440 | 570 | 1,878 |
| 6 | 2032 | 11,977 | — | 11 | 4,551 | 156 | 1,427 | 3,125 | 438 | 629 | 2,057 |
| 7 | 2033 | 12,396 | — | 11 | 4,710 | 155 | 1,352 | 3,358 | 438 | 688 | 2,232 |
| 8 | 2034 | 12,817 | — | 11 | 4,871 | 154 | 1,296 | 3,575 | 430 | 746 | 2,399 |
| 9 | 2035 | 13,227 | — | 11 | 5,026 | 159 | 1,244 | 3,782 | 425 | 801 | 2,556 |
| 10 | 2036 | 13,637 | — | 11 | 5,182 | 164 | 1,201 | 3,981 | 422 | 854 | 2,705 |

| P | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,210 | 17 | (10,148) | (9,905) | 3,079 | 10,864 |
| 2 | 885 | 41 | 373 | (270) | 1,349 | 10,594 |
| 3 | 915 | 5 | 214 | (306) | 1,652 | 10,288 |
| 4 | 927 | 6 | 142 | (293) | 1,886 | 9,995 |
| 5 | 938 | 6 | 116 | (255) | 2,068 | 9,740 |
| 6 | 959 | 5 | 90 | (213) | 2,216 | 9,527 |
| 7 | 980 | 5 | 64 | (174) | 2,361 | 9,353 |
| 8 | 1,001 | 17 | 88 | (109) | 2,480 | 9,244 |
| 9 | 1,006 | 16 | 87 | (77) | 2,614 | 9,166 |
| 10 | 1,024 | 16 | 87 | (42) | 2,737 | 9,124 |

| P | NWC | Deferred-contract assets | Fixed/intangible assets | Goodwill | Other net operating assets | Invested capital | Debt | Equity financing plug |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 428 | 1,019 | 6,986 | 19,937 | (743) | 27,626 | 10,864 | 16,762 |
| 2 | 469 | 1,042 | 6,100 | 19,937 | (760) | 26,788 | 10,594 | 16,194 |
| 3 | 474 | 1,055 | 5,347 | 19,937 | (786) | 26,027 | 10,288 | 15,739 |
| 4 | 480 | 1,072 | 4,688 | 19,937 | (815) | 25,362 | 9,995 | 15,367 |
| 5 | 486 | 1,088 | 4,121 | 19,937 | (845) | 24,787 | 9,740 | 15,047 |
| 6 | 491 | 1,103 | 3,653 | 19,937 | (875) | 24,310 | 9,527 | 14,783 |
| 7 | 496 | 1,117 | 3,281 | 19,937 | (905) | 23,925 | 9,353 | 14,573 |
| 8 | 513 | 1,155 | 2,986 | 19,937 | (936) | 23,654 | 9,244 | 14,411 |
| 9 | 530 | 1,191 | 2,747 | 19,937 | (966) | 23,440 | 9,166 | 14,273 |
| 10 | 546 | 1,228 | 2,570 | 19,937 | (996) | 23,285 | 9,124 | 14,161 |

The sale removes $5,065 million of Capital goodwill and 23% of the pre-sale fixed/intangible asset pool, the latter based on Capital’s approximate share of historical segment D&A.

P10 operating margin is 29.2%. With `g=3%`, `R=15%` and a 20% reinvestment share, P11 NOPAT is $3,116 million, net investment $623 million and owner cash flow $2,531 million. Terminal value is $40,050 million.

PV of P1–P10 cash flow is $13,930 million; PV of terminal value is $16,429 million; after net excess assets, unfloored and floored value is **$58.51 per share**.

### O5 — Financial Restructuring

This outcome is valued through the claimant waterfall rather than a DCF. Recovery-rate judgments applied to the latest reported assets produce $13,261 million of recoverable assets:

- Cash and settlement assets: 100%.
- Trade receivables: 90%; other receivables: 80%.
- Prepaids: 20%; PP&E: 50%.
- Goodwill: 20%; identifiable intangibles: 25%; software: 40%.
- Deferred-contract assets: 10%; other operating assets: 25%; equity investments: 50%.

Operating claims are $6,232 million. Debt plus the CVR and acquisition-contingent claims are $21,272 million. The unfloored residual is therefore $(14,243) million, or **$(27.55) per share**. Limited liability floors common-stock recovery at **$0.00**. The recovery percentages are judgments; the conclusion is robust to materially higher recovery because claims exceed modeled recoverable assets by a wide margin.

## Material assumptions and evidence

### Primary-source register

All sources were retrieved November 24, 2026.

- **FIS-Q3:** Fidelity National Information Services, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), filed November 4, 2026. Exact locations: cover; financial statements pp. 2–7; Notes 3–11 pp. 11–31; MD&A pp. 32–43. This supplies the balance sheet, debt, share count, effective interest rate, tax rates, acquisition accounting, investments and contingent obligations.
- **FIS-2025:** Fidelity National Information Services, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), filed February 24, 2026. Exact locations: financial statements pp. 51–55; Notes 13, 16, 17 and 22, particularly pp. 78, 84–86 and 92–95. This supplies historical cash flow, taxes, leases, pensions and recurring integration charges.
- **FIS-Q3 release:** FIS, [“FIS Reports Third Quarter 2026 Results,” SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000061/q32026ex991.htm), November 4, 2026. Exact locations: segment information; capital allocation; strategic portfolio review; FY2026 outlook; Exhibits A–G.
- **FIS-Q3 presentation:** FIS, [Third Quarter 2026 Financial Results](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), November 4, 2026. Exact locations: slides 5–10 and 13–19.
- **Fed:** Federal Reserve, [Summary of Economic Projections, September 16, 2026](https://www.federalreserve.gov/monetarypolicy/files/fomcprojtabl20260916.pdf), Table 1, PDF p. 2. Longer-run medians are 2.0% real GDP growth and 2.0% PCE inflation.
- **JKHY-2026:** Jack Henry & Associates, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm), statements pp. 41–44 and Note 8 pp. 56–58.
- **JKHY-Q1:** Jack Henry & Associates, [First Quarter Fiscal 2027 Results, SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/779152/000077915226000095/jkhy-20260930xex99pressrel.htm), November 3, 2026, p. 1 and Operating Results.
- **Fiserv-Q3:** Fiserv, [Third Quarter 2026 Results, SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm), November 3, 2026, pp. 1–3.

“Sourced” below means directly reported; “derived” means arithmetic from sourced figures; “judgment” means a scenario input.

### Forecast construction

The FY2026 revenue base is the $13,445–$13,505 million guidance midpoint, or $13,475 million. Capital Markets is $3,268 million, Corporate $325 million, and Banking is the $9,882 million residual. P1 is `37/365 × FY2026 + 328/365 × FY2027`. [FIS-Q3 release, FY2026 Outlook; FIS-Q3 presentation, slides 13–19]

Scenario growth inputs are:

| Outcome | FY2027 Banking / Capital / Corporate | P2–P10 Banking growth | P2–P10 Capital growth |
|---|---|---|---|
| O1 | +1.50% / +0.50% / −30% | 4.5%, 5.0%, 5.0%, 4.8%, 4.5%, 4.2%, 4.0%, 3.8%, 3.6% | 5.0%, 5.5%, 5.5%, 5.0%, 4.7%, 4.4%, 4.1%, 3.8%, 3.6% |
| O2 | +0.75% / −0.50% / −30% | 3.0%, 3.8%, 4.0%, 3.8%, 3.6%, 3.5%, 3.4%, 3.2%, 3.1% | 3.5%, 4.5%, 4.5%, 4.2%, 4.0%, 3.8%, 3.6%, 3.4%, 3.2% |
| O3 | −1.00% / −2.00% / −30% | −1.5%, −1.0%, 0%, 0.5%, 1.0%, 1.2%, 1.3%, 1.4%, 1.5% | −1.0%, −0.5%, 0.5%, 1.0%, 1.2%, 1.3%, 1.4%, 1.5%, 1.5% |
| O4 | +0.75% / −0.50% / −30% | 3.5%, 4.0%, 4.0%, 3.8%, 3.6%, 3.5%, 3.4%, 3.2%, 3.1% | Sold after P1 |

Corporate revenue falls 50% in each of P2–P5, 25% in P6 and is flat thereafter. All growth paths are judgments implementing the Weigh-stage causes. P10 consolidated growth is 3.6% in O1, 3.1% in O2, 1.5% in O3 and 3.1% in O4, within 0.1 percentage point of each outcome’s `g`.

### Margins, SBC and amortization

Segment EBITDA is modeled after SBC:

`EBITDA after SBC = Banking revenue × Banking margin + Capital revenue × Capital margin − operating-segment revenue × corporate-overhead ratio`.

| Outcome | Banking EBITDA margin P1 / P3 / P10 | Capital margin P1 / P3 / P10 | Corporate overhead P1 / P3 / P10 |
|---|---|---|---|
| O1 | 47.0% / 48.5% / 46.5% | 53.0% / 54.5% / 51.0% | 6.5% / 5.5% / 5.5% |
| O2 | 46.0% / 46.0% / 44.5% | 52.0% / 52.0% / 49.5% | 7.0% / 6.5% / 6.5% |
| O3 | 44.0% / 38.0% / 32.0% | 50.0% / 44.0% / 40.0% | 8.0% / 9.0% / 9.0% |
| O4 | 46.0% / 45.5% / 44.5% | 52.0% in P1 | 7.0% / 8.5% / 6.5% |

These judgments start near Q3 reported adjusted EBITDA margins of 47.4% for Banking and 54.0% for Capital, but charge SBC and corporate overhead. FIS reported a 42.9% consolidated adjusted margin. [FIS-Q3 release, Segment Information]

SBC/revenue is 1.5% in P1–P2 and fades to 1.2% by P8 in O1, O2 and O4. O3 holds 1.5% through P4 before fading to 1.2%. TTM SBC was $191 million, or 1.48% of revenue. SBC remains an expense in net income and owner cash flow. [FIS-Q3; FIS-2025]

D&A/revenue paths reflect the amortization of acquired Total Issuing customer relationships and technology:

| Outcome | D&A/revenue P1–P10 |
|---|---|
| O1 | 18.5%, 17.5%, 16.0%, 14.5%, 13.0%, 11.8%, 10.8%, 10.0%, 9.2%, 8.6% |
| O2 | 18.5%, 17.5%, 16.0%, 14.5%, 13.2%, 12.0%, 11.0%, 10.2%, 9.4%, 8.8% |
| O3 | 18.5%, 17.5%, 16.5%, 15.0%, 13.5%, 12.0%, 11.0%, 10.2%, 9.5%, 9.0% |
| O4 | 18.5%, 17.0%, 15.5%, 14.2%, 13.0%, 11.9%, 10.9%, 10.1%, 9.4%, 8.8% |

TTM D&A was $2,437 million, or 18.84% of revenue. Total Issuing’s acquired customer relationships have a ten-year weighted life and developed technology a seven-year life, supporting a declining but extended amortization path. [FIS-Q3, Note 3]

### Reinvestment and operating balance sheet

Cash capex/revenue is:

| Outcome | Capex/revenue P1–P10 |
|---|---|
| O1 | 9.0%, 9.0%, 9.0%, 8.7%, 8.4%, 8.2%, 8.0%, 7.8%, 7.6%, 7.5% |
| O2 | 9.0%, 9.0%, 9.0%, 8.8%, 8.6%, 8.3%, 8.1%, 7.9%, 7.7%, 7.5% |
| O3 | 10.5%, 10.5%, 10.5%, 10.3%, 10.0%, 9.8%, 9.5%, 9.3%, 9.1%, 9.0% |
| O4 | 9.0%, 8.5%, 8.5%, 8.3%, 8.1%, 8.0%, 7.9%, 7.8%, 7.6%, 7.5% |

TTM cash capex was $1,123 million, or 8.68% of revenue. O3’s higher ratio represents defensive modernization and resilience spending. [FIS-Q3 and FIS-2025, cash-flow statements]

NWC excludes deferred-contract costs. NWC/revenue paths are:

- O1: 4.2%, 4.1%, 4.0%, 3.9%, then 3.8%.
- O2: 4.2% through P3, 4.1% in P4, then 4.0%.
- O3: 4.5%, 4.8%, 5.2%, 5.5%, 5.8%, then 6.0%.
- O4: 4.2%, 4.5%, 4.4%, 4.3%, 4.2%, 4.1%, then 4.0%.

Opening NWC is $547 million. The model does not perpetuate the acquisition-related TTM working-capital outflow of $544 million; instead, it rolls the operating balances as a percentage of revenue. That is a judgment supported by management’s stated working-capital optimization but remains an important uncertainty.

Deferred-contract assets begin at $1,306 million. Their revenue ratio fades from 10.0% to 9.0% in O1/O2/O4. O3 rises to 11.0% before returning to 10.0%. Changes are included in other reinvestment.

Cash transformation, integration and separation spending is:

| Outcome | P1–P10 cash spending |
|---|---|
| O1 | 550, 350, 200, 100, 50, 50, 50, 50, 50, 50 |
| O2 | 600, 450, 350, 250, 150, 100, 75, 50, 50, 50 |
| O3 | 750, 700, 650, 600, 550, 500, 450, 400, 350, 300 |
| O4 | 500, 350, 200, 125, 100, 75, 50, 50, 50, 50 |

These are judgments anchored to $718 million of TTM acquisition, integration and other charges and the repeated $482–$689 million annual charges in 2023–2025. Rather than treating all reported adjustments as costless one-offs, the forecast removes them from normalized NI and deducts the expected cash amount as other reinvestment. [FIS-Q3, Note 11; FIS-2025, Note 22]

The operating balance sheet begins with NWC $547 million, deferred-contract assets $1,306 million, net PP&E/software/identifiable intangibles $10,349 million and goodwill $25,002 million. Other net operating assets are the $(944) million balancing amount, or −7.296% of revenue. Fixed and intangible assets roll as opening assets plus capex less D&A. Invested capital equals the sum of these operating balances, and equity financing is the plug after debt. Cash and non-operating claims are outside this schedule.

### Tax, financing and liability classification

Normalized book and cash tax rates are both 23% through P3, fading to 24% by P10. FIS’s FY2025 effective rate was approximately 23%, Q3 2026 was 20%, nine-month 2026 was 26%, and the U.S. statutory rate is 21%. FY2025 cash taxes were unusually high because of transaction and timing items, so that observed cash rate is not perpetuated. Loss and credit carryforwards with valuation allowances are not credited. [FIS-Q3, MD&A tax discussion; FIS-2025, Note 17]

Interest is charged to opening debt. Rates are:

- O1: 3.9% in P1, rising to 4.5%.
- O2/O4: 3.9% in P1, rising to 4.6%.
- O3: 4.4% in P1, rising to 6.5%.

FIS reported a 3.9% effective weighted-average rate, 3.7-year weighted maturity and concentrated 2028–2029 maturities. Existing debt is refinanced; the scenario rate, not the discount rate, determines interest expense. [FIS-Q3, Note 7 and MD&A pp. 41–43]

Except for O4’s transaction-period debt repayment, net borrowing is `L × net investment`. Negative net investment causes debt repayment. The no-new-borrowing sensitivity sets positive borrowing to zero but preserves repayments.

Liabilities are classified as follows:

| Item | Classification and treatment |
|---|---|
| Commercial paper, notes, financed hardware/software and debt-related hedges | Financing; included in debt and interest. |
| Settlement assets and payables | Operating and netted in working capital because the funding exists with settlement activity. |
| Operating leases | Operating; matched ROU assets and liabilities remain in other net operating assets. FIS reported $249 million at FY2025. |
| Pensions | Operating employee-compensation obligation; included in other net operating assets. FY2025 noncurrent pension liability was $164 million. |
| Deferred taxes | Operating balance; no separate debt deduction. |
| Worldpay CVR and acquisition contingent consideration | Non-operating financing-like claims; $378 million and $125 million deducted from excess assets. |
| Worldpay guarantees | No deduction: no drawings, FIS is indemnified and management assessed loss as remote. |

[FIS-Q3, Notes 1, 7–9; FIS-2025, Notes 13 and 16]

### Excess assets

Minimum operating cash is one month of TTM cash operating cost:

`($12,938 revenue − $5,392 adjusted EBITDA) / 12 = $628.833 million`.

The September cash balance was $740 million. The October prepaid-business sale generated gross proceeds exceeding $100 million; the model recognizes only the $100 million disclosed floor less a 15% leakage judgment, or $85 million. No estimate is made for unreported ordinary cash movements between September 30 and November 24.

Gross excess assets are therefore:

`$740 + $85 − $628.833 + $196 equity investments = $392.167 million`.

After the $378 million CVR and $125 million acquisition-contingent liability, net excess assets are **$(110.833) million**. Income on cash and investments is excluded from forecast earnings. [FIS-Q3, Notes 1 and 8; FIS-Q3 release, Strategic Portfolio Review]

### Terminal economics and past returns

The Fed’s 2% longer-run real GDP and 2% inflation medians provide an approximately 4% nominal economic yardstick. Terminal growth is below that benchmark: 3.5% in O1, 3% in O2 and O4, and 1.5% in O3. [Fed, Table 1]

FIS’s derived TTM reported ROIC is:

`$2,119 EBIT × (1−21%) / average invested capital $31,322.5 = 5.3444%`.

Adding $836 million of charges and impairments gives an explicitly labeled upper-bound pre-charge ROIC of 7.4529%. Neither measure demonstrates that FIS currently earns its 9.32% discount rate.

Jack Henry’s derived FY2026 ROIC is 23.8015%:

`$635.033 operating income × (1−23%) / average invested capital $2,054.386`.

That is the benchmark for assigning O1 an 18% return on new capital and O2/O4 15%, all below the peer’s achieved return. O3 has no post-P10 moat, so `R=r`. [JKHY-2026, statements and Note 8]

For each going concern:

`P11 net investment = (g/R) × P11 NOPAT`  
`P11 owner cash flow = P11 NI − P11 net investment + L × P11 net investment`  
`Terminal value = P11 owner cash flow / (r−g)`.

### Limitations

- FIS provides no customer-level churn, standalone Total Issuing cash flow, maintenance-versus-growth software spending, or realized acquisition-ROIC bridge.
- Detailed FY2027 segment guidance was unavailable. The first-period segment mix and all post-2026 growth paths are judgments constrained by the official FY2026 outlook and Weigh-stage causes.
- Purchase-accounting amortization by future year is not disclosed; the D&A fade uses disclosed useful lives but is still a judgment.
- O4 is not an announced transaction. Asset sold, structure, buyer, tax basis, stranded costs and proceeds are unknown. The modeled Capital sale is a fundamental DCF implementation of the Weigh outcome, not evidence that such a sale will occur.
- Terminal peer comparisons are imperfect: Fiserv and Jack Henry differ in segment mix, capitalization and accounting.
- The O5 recovery rates are judgments, not appraisals. The outcome value is zero because the outcome itself presupposes a creditor-led restructuring and the modeled waterfall has a large claims shortfall.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 33.5% | Between Jack Henry’s 24.7%–24.9% FY2027 GAAP guide and Fiserv Financial Solutions’ 38.1% Q3 2026 margin | Existing core/workflow captivity plus outcome-dependent integrated-platform strategic position | 18.00% | Below Jack Henry’s derived 23.80% FY2026 ROIC |
| O2 | 30.4% | Same peers; below Fiserv Financial Solutions and above Jack Henry | Structural core-system and workflow customer captivity; no new company-wide moat | 15.00% | Below Jack Henry’s derived 23.80% FY2026 ROIC |
| O3 | 16.0% | Deliberately below both peer benchmarks after moat failure | None | 9.32% | None; `R=r` |
| O4 | 29.2% | Retained Banking margin between Jack Henry and Fiserv Financial Solutions | Product-level core captivity follows the retained business; no cross-segment moat | 15.00% | Below Jack Henry’s derived 23.80% FY2026 ROIC |

Margin benchmarks: [JKHY-Q1, p. 1](https://www.sec.gov/Archives/edgar/data/779152/000077915226000095/jkhy-20260930xex99pressrel.htm); [Fiserv-Q3, pp. 1–3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

## Sensitivities

The pre-fade year is P3. The final column holds Banking and Capital EBITDA margins, corporate overhead, D&A/revenue, capex/revenue and NWC/revenue at their P3 levels through P10; revenue growth and other reinvestment remain unchanged.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $116.31 | $81.63 | $88.13 | $86.45 |
| O2 | $88.08 | $63.51 | $67.64 | $64.80 |
| O3 | $13.02 | $10.54 | $9.71 | $12.94 |
| O4 | $72.96 | $48.04 | $54.03 | $47.84 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

For O3’s rate sensitivities, `R` changes with `r` because the outcome has no terminal moat. O1, O2 and O4 retain their peer-benchmarked `R`. O4’s transaction DCF is also revalued at the sensitivity discount rate.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 0.30 | $96.00 |
| O2 | Captive Repair | 0.40 | $73.86 |
| O3 | Modular Erosion | 0.15 | $11.64 |
| O4 | Strategic Separation | 0.10 | $58.51 |
| O5 | Financial Restructuring | 0.05 | $0.00 |

**Finding:** probabilities sum to 1.00 and produce a derived probability-weighted value of **$65.94 per share**.