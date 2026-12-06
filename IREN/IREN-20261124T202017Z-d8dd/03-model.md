**Constants —** `r = 9.3300% (D) = 4.9200%` nominal 10-year Treasury par yield dated 23 November 2026 plus `4.4100%` implied U.S. equity premium dated 1 November 2026, trailing 12 months with adjusted payout ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 23 November 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, Equity Risk Premiums, 1 November 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), both retrieved 24 November 2026); valuation date `24 November 2026`; diluted shares `464.564 million (J)`; excess assets `$4,202 million (D/J)`; debt share `L = 66.61446098% (D)`; units are USD millions except percentages and per-share values.

# IREN Limited — model stage

`S` denotes sourced, `D` derived and `J` judgment. Every schedule figure is derived from the cited inputs and judgments below. Displayed figures are rounded, while the model uses decimal arithmetic without rounding. The calculations, including a check that `$100 / 1.10 = $90.9090909`, repeated-multiplication discount factors and exact balance checks, are in [03-model-valuation.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261124T202017Z-d8dd/workings/03-model-valuation.ps1).

Periods 1–10 end on 24 November 2027 through 24 November 2036. Cash flow occurs at each period end. No stock price, analyst estimate, target price or reverse DCF is used.

## Forecast construction and classifications

- Owner cash flow is `normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`. There are no preferred or non-controlling claims in the forecast, so consolidated net income is net income to common.
- SBC is included in operating expense and is never added back.
- Finance leases are debt. Operating leases, accounts payable and customer prepayments/deferred revenue are operating. No pension liability was disclosed.
- Customer prepayments are therefore included in working capital rather than financing. Their use to fund a specific deployment does not make them shareholder debt.
- Opening carrying debt is `$10,596 million (D)`: September carrying debt `$9,897 million`, finance leases `$311 million`, and the October `$388 million` delayed-draw borrowing. `L` uses the latest balance sheet, as instructed: `$10,208 / ($10,208 + $5,116) = 66.61446098%`. [IREN, Q1 FY2027 Form 10-Q, Note 19 debt tables](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R50.htm) and [balance sheet](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R2.htm), retrieved 24 November 2026.
- Net borrowing is `L × net investment` in the base cases. Existing debt is refinanced. Interest is charged on opening debt at the outcome-specific rate.
- Owners fund negative owner cash flow at `r` without additional shares, as required. This is especially consequential in O2–O4: the fixed-share convention does not allow the equity issuance contemplated qualitatively in Funding reset.
- Excess assets are `$3,722 million` excess cash plus `$410 million` derivative assets and `$70 million` held-for-sale assets. Excess cash is the September `$3,522 million` cash balance plus approximately `$700 million` gross ATM proceeds after quarter-end, less a `$500 million (J)` minimum operating balance. No interest income or derivative fair-value income is included in forecast earnings.
- Restricted/project cash of `$2,644 million`—September restricted cash of `$2,256 million` plus the October `$388 million` draw—is excluded from excess assets. The `$525 million` October escrow release is treated as a reclassification within project-bound cash, not new value. Unknown ATM fees and October–November construction spending make the `$4,202 million` excess-assets estimate potentially high. [IREN Q1 balance sheet](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R2.htm); [Q1 Form 10-Q, Note 19 and MD&A pp. 49–50](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/iren-20260930.htm), retrieved 24 November 2026.
- The opening operating balance sheet is operating cash `$500 million`, net working capital `$(4,757) million`, net PP&E `$12,344 million`, and other operating assets `$1,521 million`. Each period satisfies `operating cash + NWC + PP&E + other operating assets = debt + owner capital`; exact balance error is zero.
- The normalized trailing ROIC proxy is `−4.36% (D)`: normalized TTM operating loss of `$515.001 million` divided by `$11,822 million` invested capital, comprising September debt plus equity less September excess assets. It is a spot—not average-capital—measure distorted by construction assets not yet producing revenue.

## O1 — Platform compounding, probability 0.25

The current program is accepted, and IREN converts its power, deployment and software capabilities into repeat customer wins. Period-1 AI revenue is near management’s contracted run-rate target; later growth represents selective expansion to roughly 1 GW equivalent at the recently disclosed approximately `$22 million per MW` contract rate, not the entire claimed pipeline.

### Income and owner-cash-flow schedule

| P | AI rev. | Mining | Revenue | SBC included | EBIT margin | EBIT | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,300 | 25 | 4,325 | 300 | 4.0% | 173 | 477 | 0 | (304) | 1,500 | 13,500 | 3,460 | 600 | 10,698 | (5,665) | (5,182) |
| 2 | 7,000 | 0 | 7,000 | 300 | 10.0% | 700 | 1,065 | 0 | (365) | 2,400 | 7,000 | 248 | 400 | 3,496 | (2,117) | (1,771) |
| 3 | 9,450 | 0 | 9,450 | 300 | 16.0% | 1,512 | 1,363 | 0 | 149 | 2,700 | 4,725 | 578 | 189 | 1,860 | (783) | (599) |
| 4 | 11,813 | 0 | 11,813 | 300 | 20.0% | 2,363 | 1,599 | 0 | 764 | 2,800 | 3,544 | 473 | 236 | 968 | 279 | 195 |
| 5 | 14,175 | 0 | 14,175 | 300 | 23.0% | 3,260 | 1,657 | 29 | 1,574 | 2,835 | 2,835 | 142 | 284 | 283 | 1,432 | 917 |
| 6 | 16,301 | 0 | 16,301 | 300 | 25.0% | 4,075 | 1,674 | 600 | 1,801 | 2,608 | 2,608 | 103 | 326 | 286 | 1,658 | 971 |
| 7 | 18,257 | 0 | 18,257 | 320 | 25.0% | 4,564 | 1,691 | 718 | 2,155 | 2,556 | 2,739 | 121 | 365 | 445 | 1,932 | 1,035 |
| 8 | 19,901 | 0 | 19,901 | 350 | 25.0% | 4,975 | 1,718 | 814 | 2,443 | 2,587 | 2,985 | 33 | 299 | 486 | 2,199 | 1,077 |
| 9 | 21,095 | 0 | 21,095 | 370 | 25.0% | 5,274 | 1,747 | 882 | 2,645 | 2,637 | 3,164 | 24 | 316 | 578 | 2,355 | 1,055 |
| 10 | 22,044 | 0 | 22,044 | 400 | 25.0% | 5,511 | 1,782 | 932 | 2,797 | 2,645 | 3,307 | 19 | 331 | 673 | 2,459 | 1,008 |

### Operating balance-sheet roll-forward

| P | Operating cash | NWC | Net PP&E | Other operating assets | Net operating assets | Debt | Owner capital | Exact check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 500 | (1,298) | 24,344 | 2,121 | 25,668 | 21,294 | 4,374 | 0 |
| 2 | 500 | (1,050) | 28,944 | 2,521 | 30,915 | 24,790 | 6,125 | 0 |
| 3 | 500 | (473) | 30,969 | 2,710 | 33,707 | 26,649 | 7,057 | 0 |
| 4 | 500 | 0 | 31,713 | 2,946 | 35,159 | 27,617 | 7,542 | 0 |
| 5 | 500 | 142 | 31,713 | 3,230 | 35,584 | 27,900 | 7,684 | 0 |
| 6 | 500 | 245 | 31,713 | 3,556 | 36,013 | 28,186 | 7,827 | 0 |
| 7 | 500 | 365 | 31,895 | 3,921 | 36,681 | 28,631 | 8,051 | 0 |
| 8 | 500 | 398 | 32,293 | 4,219 | 37,411 | 29,117 | 8,294 | 0 |
| 9 | 500 | 422 | 32,821 | 4,536 | 38,278 | 29,695 | 8,584 | 0 |
| 10 | 500 | 441 | 33,482 | 4,867 | 39,289 | 30,368 | 8,921 | 0 |

Period 11 revenue is `$22,815 million`, EBIT `$5,704 million`, interest `$1,822 million`, normal tax `$970 million`, net income `$2,911 million`, and NOPAT `$4,278 million`. With `R = 15.00%`, reinvestment is `23.33%` of NOPAT, or `$998 million`; related borrowing is `$665 million`. Period-11 owner cash flow is `$2,578 million`.

Terminal value is `$44,221 million`, with present value `$18,123 million`. Adding the `$(1,294) million` PV of periods 1–10 and `$4,202 million` excess assets produces equity value of `$21,031 million`, or **$45.27 per share**, unfloored and floored.

## O2 — Contract harvest, probability 0.40

The first five periods contain `$21.3 billion` of revenue, close to the disclosed `$20.3 billion` backlog, but post-contract renewal pricing and returns do not support a durable moat. This branch remains operationally going-concern as specified by the weigh stage; nevertheless, under the required fixed-share and refinancing conventions, its operating income never covers terminal interest.

### Income and owner-cash-flow schedule

| P | AI rev. | Mining | Revenue | SBC included | EBIT margin | EBIT | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,000 | 25 | 4,025 | 300 | 2.0% | 81 | 530 | 0 | (449) | 1,400 | 11,500 | 3,348 | 400 | 9,225 | (5,073) | (4,640) |
| 2 | 4,400 | 0 | 4,400 | 280 | 8.0% | 352 | 1,090 | 0 | (738) | 2,000 | 4,000 | 529 | 250 | 1,851 | (1,666) | (1,394) |
| 3 | 4,500 | 0 | 4,500 | 250 | 14.0% | 630 | 1,300 | 0 | (670) | 1,800 | 1,575 | 655 | 90 | 346 | (844) | (646) |
| 4 | 4,400 | 0 | 4,400 | 230 | 16.0% | 704 | 1,431 | 0 | (727) | 1,144 | 880 | 225 | 66 | 18 | (736) | (515) |
| 5 | 4,000 | 0 | 4,000 | 220 | 15.0% | 600 | 1,432 | 0 | (832) | 880 | 600 | 80 | 60 | (93) | (786) | (503) |
| 6 | 3,700 | 0 | 3,700 | 210 | 14.0% | 518 | 1,426 | 0 | (908) | 666 | 518 | (6) | 56 | (66) | (875) | (513) |
| 7 | 3,600 | 0 | 3,600 | 200 | 14.0% | 504 | 1,422 | 0 | (918) | 540 | 504 | (2) | 54 | 11 | (923) | (495) |
| 8 | 3,636 | 0 | 3,636 | 200 | 15.0% | 545 | 1,423 | 0 | (877) | 436 | 509 | 1 | 55 | 85 | (920) | (451) |
| 9 | 3,691 | 0 | 3,691 | 200 | 15.0% | 554 | 1,428 | 0 | (875) | 406 | 517 | 1 | 55 | 111 | (930) | (417) |
| 10 | 3,764 | 0 | 3,764 | 200 | 15.0% | 565 | 1,436 | 0 | (871) | 376 | 527 | 1 | 56 | 139 | (940) | (385) |

### Operating balance-sheet roll-forward

| P | Operating cash | NWC | Net PP&E | Other operating assets | Net operating assets | Debt | Owner capital | Exact check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 500 | (1,409) | 22,444 | 1,921 | 23,456 | 19,821 | 3,635 | 0 |
| 2 | 500 | (880) | 24,444 | 2,171 | 26,235 | 21,672 | 4,563 | 0 |
| 3 | 500 | (225) | 24,219 | 2,261 | 26,755 | 22,018 | 4,737 | 0 |
| 4 | 500 | 0 | 23,955 | 2,327 | 26,782 | 22,036 | 4,746 | 0 |
| 5 | 500 | 80 | 23,675 | 2,387 | 26,642 | 21,943 | 4,699 | 0 |
| 6 | 500 | 74 | 23,527 | 2,443 | 26,544 | 21,877 | 4,666 | 0 |
| 7 | 500 | 72 | 23,491 | 2,497 | 26,560 | 21,888 | 4,671 | 0 |
| 8 | 500 | 73 | 23,564 | 2,551 | 26,687 | 21,973 | 4,714 | 0 |
| 9 | 500 | 74 | 23,674 | 2,606 | 26,855 | 22,085 | 4,770 | 0 |
| 10 | 500 | 75 | 23,825 | 2,663 | 27,063 | 22,224 | 4,839 | 0 |

Period 11 revenue is `$3,896 million`, EBIT `$584 million`, interest `$1,445 million`, net income `$(860) million`, and NOPAT `$438 million`. With no enduring moat, `R = r = 9.33%`; `37.51%` of NOPAT is reinvested. Period-11 net investment is `$164 million`, net borrowing `$110 million`, and owner cash flow `$(915) million`.

PV of periods 1–10 is `$(9,958) million`; terminal value is `$(15,695) million`, with PV `$(6,432) million`. After excess assets, unfloored equity is `$(12,188) million`, or `$(26.24)` per share. **Floored value: $0.00 per share.**

## O3 — Funding reset, probability 0.20

Funded or nearly funded customer commitments proceed, while expansion is curtailed. The model reflects this through lower period-1 capex, a smaller revenue base and higher refinancing costs. It does not issue shares; owner shortfalls remain negative cash flows under the required convention.

### Income and owner-cash-flow schedule

| P | AI rev. | Mining | Revenue | SBC included | EBIT margin | EBIT | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,200 | 25 | 3,225 | 280 | (3.0%) | (97) | 636 | 0 | (733) | 1,200 | 7,000 | 3,467 | 200 | 6,306 | (3,893) | (3,561) |
| 2 | 4,000 | 0 | 4,000 | 220 | 2.0% | 80 | 1,183 | 0 | (1,103) | 1,500 | 1,500 | 290 | 100 | 260 | (1,233) | (1,032) |
| 3 | 4,200 | 0 | 4,200 | 180 | 7.0% | 294 | 1,373 | 0 | (1,079) | 1,260 | 840 | 580 | 84 | 163 | (1,160) | (888) |
| 4 | 4,000 | 0 | 4,000 | 150 | 8.0% | 320 | 1,386 | 0 | (1,066) | 800 | 600 | 420 | 60 | 187 | (1,159) | (812) |
| 5 | 3,800 | 0 | 3,800 | 130 | 8.0% | 304 | 1,401 | 0 | (1,097) | 570 | 494 | 76 | 38 | 25 | (1,110) | (710) |
| 6 | 3,700 | 0 | 3,700 | 120 | 8.0% | 296 | 1,403 | 0 | (1,107) | 444 | 444 | (2) | 37 | 23 | (1,119) | (655) |
| 7 | 3,700 | 0 | 3,700 | 110 | 8.0% | 296 | 1,405 | 0 | (1,109) | 407 | 444 | 0 | 37 | 49 | (1,133) | (607) |
| 8 | 3,737 | 0 | 3,737 | 110 | 8.0% | 299 | 1,409 | 0 | (1,110) | 374 | 448 | 1 | 37 | 75 | (1,147) | (562) |
| 9 | 3,793 | 0 | 3,793 | 110 | 8.0% | 303 | 1,415 | 0 | (1,111) | 379 | 455 | 1 | 38 | 77 | (1,150) | (515) |
| 10 | 3,869 | 0 | 3,869 | 110 | 8.0% | 310 | 1,421 | 0 | (1,111) | 387 | 464 | 2 | 39 | 78 | (1,151) | (472) |

### Operating balance-sheet roll-forward

| P | Operating cash | NWC | Net PP&E | Other operating assets | Net operating assets | Debt | Owner capital | Exact check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 500 | (1,290) | 18,144 | 1,721 | 19,075 | 16,902 | 2,173 | 0 |
| 2 | 500 | (1,000) | 18,144 | 1,821 | 19,465 | 17,162 | 2,303 | 0 |
| 3 | 500 | (420) | 17,724 | 1,905 | 19,709 | 17,325 | 2,384 | 0 |
| 4 | 500 | 0 | 17,524 | 1,965 | 19,989 | 17,511 | 2,478 | 0 |
| 5 | 500 | 76 | 17,448 | 2,003 | 20,027 | 17,537 | 2,490 | 0 |
| 6 | 500 | 74 | 17,448 | 2,040 | 20,062 | 17,560 | 2,502 | 0 |
| 7 | 500 | 74 | 17,485 | 2,077 | 20,136 | 17,609 | 2,527 | 0 |
| 8 | 500 | 75 | 17,560 | 2,114 | 20,249 | 17,684 | 2,565 | 0 |
| 9 | 500 | 76 | 17,636 | 2,152 | 20,364 | 17,761 | 2,603 | 0 |
| 10 | 500 | 77 | 17,713 | 2,191 | 20,481 | 17,839 | 2,642 | 0 |

Period 11 revenue is `$4,004 million`, EBIT `$320 million`, interest `$1,427 million`, net income `$(1,107) million`, and NOPAT `$240 million`. `R = r`; period-11 net investment is `$90 million`, borrowing `$60 million`, and owner cash flow `$(1,137) million`.

PV of periods 1–10 is `$(9,813) million`; terminal value is `$(19,501) million`, with PV `$(7,992) million`. After excess assets, unfloored equity is `$(13,603) million`, or `$(29.28)` per share. **Floored value: $0.00 per share.**

## O4 — Customer unwind, probability 0.10

Only part of backlog converts. Idle or remarketed hardware, resizing costs and high refinancing rates prevent the smaller platform from covering its debt burden.

### Income and owner-cash-flow schedule

| P | AI rev. | Mining | Revenue | SBC included | EBIT margin | EBIT | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,800 | 25 | 1,825 | 250 | (20.0%) | (365) | 742 | 0 | (1,107) | 1,000 | 3,000 | 3,845 | 100 | 3,960 | (3,091) | (2,828) |
| 2 | 1,500 | 0 | 1,500 | 150 | (10.0%) | (150) | 1,310 | 0 | (1,460) | 500 | 400 | 613 | 50 | 375 | (1,648) | (1,379) |
| 3 | 1,400 | 0 | 1,400 | 100 | (2.0%) | (28) | 1,493 | 0 | (1,521) | 280 | 196 | 230 | 28 | 116 | (1,579) | (1,208) |
| 4 | 1,300 | 0 | 1,300 | 70 | 2.0% | 26 | 1,505 | 0 | (1,479) | 182 | 130 | 70 | 13 | 21 | (1,489) | (1,042) |
| 5 | 1,250 | 0 | 1,250 | 60 | 4.0% | 50 | 1,507 | 0 | (1,457) | 150 | 113 | 13 | 13 | (8) | (1,453) | (930) |
| 6 | 1,250 | 0 | 1,250 | 50 | 5.0% | 63 | 1,506 | 0 | (1,443) | 125 | 100 | 0 | 13 | (8) | (1,439) | (843) |
| 7 | 1,269 | 0 | 1,269 | 50 | 5.5% | 70 | 1,505 | 0 | (1,435) | 102 | 102 | 0 | 13 | 9 | (1,440) | (771) |
| 8 | 1,288 | 0 | 1,288 | 50 | 6.0% | 77 | 1,506 | 0 | (1,429) | 90 | 103 | 0 | 13 | 17 | (1,437) | (704) |
| 9 | 1,314 | 0 | 1,314 | 50 | 6.0% | 79 | 1,508 | 0 | (1,429) | 92 | 105 | 0 | 13 | 18 | (1,438) | (644) |
| 10 | 1,346 | 0 | 1,346 | 50 | 6.0% | 81 | 1,509 | 0 | (1,429) | 94 | 108 | 0 | 13 | 18 | (1,438) | (589) |

### Operating balance-sheet roll-forward

| P | Operating cash | NWC | Net PP&E | Other operating assets | Net operating assets | Debt | Owner capital | Exact check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 500 | (913) | 14,344 | 1,621 | 15,553 | 14,556 | 997 | 0 |
| 2 | 500 | (300) | 14,244 | 1,671 | 16,115 | 14,931 | 1,184 | 0 |
| 3 | 500 | (70) | 14,160 | 1,699 | 16,289 | 15,047 | 1,242 | 0 |
| 4 | 500 | 0 | 14,108 | 1,712 | 16,320 | 15,067 | 1,253 | 0 |
| 5 | 500 | 13 | 14,071 | 1,725 | 16,308 | 15,059 | 1,249 | 0 |
| 6 | 500 | 13 | 14,046 | 1,737 | 16,295 | 15,051 | 1,244 | 0 |
| 7 | 500 | 13 | 14,046 | 1,750 | 16,308 | 15,059 | 1,249 | 0 |
| 8 | 500 | 13 | 14,058 | 1,763 | 16,334 | 15,076 | 1,257 | 0 |
| 9 | 500 | 13 | 14,072 | 1,776 | 16,360 | 15,094 | 1,266 | 0 |
| 10 | 500 | 13 | 14,085 | 1,789 | 16,388 | 15,112 | 1,275 | 0 |

Period 11 revenue is `$1,393 million`, EBIT `$84 million`, interest `$1,511 million`, net income `$(1,428) million`, and NOPAT `$63 million`. `R = r`; period-11 net investment is `$24 million`, borrowing `$16 million`, and owner cash flow `$(1,435) million`.

PV of periods 1–10 is `$(10,938) million`; terminal value is `$(24,622) million`, with PV `$(10,091) million`. After excess assets, unfloored equity is `$(16,827) million`, or `$(36.22)` per share. **Floored value: $0.00 per share.**

## O5 — Restructuring, probability 0.05

This branch values common-shareholder recovery rather than forecast owner cash flow.

| Recovery item | Amount | Treatment |
|---|---:|---|
| Unrestricted cash proxy | 4,222 | 100% recovery; before minimum-cash deduction |
| Restricted/project cash | 2,644 | 100%, but available first to project and creditor claims |
| PP&E | 6,172 | 50% of September carrying amount (J) |
| Accounts receivable | 134 | 70% recovery (J) |
| Assets held for sale | 70 | Carrying amount |
| Intangibles and goodwill | 91 | 10% of carrying amount (J) |
| Derivative assets | 410 | Carrying amount |
| **Gross recovery** | **13,743** |  |
| Contractual debt principal and finance leases | (10,740) | September principal, leases and October draw |
| Accounts payable and accrued expenses | (2,583) | Carrying amount |
| Customer/deferred-revenue claims | (2,544) | Carrying amount; recovery priority may differ |
| Other liabilities | (112) | Carrying amount |
| Tax liabilities | (43) | Carrying amount |
| Restructuring costs | (500) | Judgment |
| **Unfloored common recovery** | **(2,779)** | **$(5.98) per share** |
| **Floored common recovery** | **0** | **$0.00 per share** |

The PP&E and intangible haircuts are judgments, not quoted market bids. They are informed by the distinction observed in Core Scientific’s restructuring between continuing powered-site value and pre-restructuring shareholder recovery. [Core Scientific, FY2024 Form 10-K, Notes 1 and 3](https://www.sec.gov/Archives/edgar/data/1839341/000119312525065654/d932629dars.pdf), retrieved 24 November 2026. The schedule omits possible rejection damages, parent guarantees and cross-default claims, so it is not a conservative creditor-claims ceiling.

## Material assumptions

| Assumption | Value and outcomes | Evidence and rationale |
|---|---|---|
| Period-1 revenue | O1 `$4,325m`; O2 `$4,025m`; O3 `$3,225m`; O4 `$1,825m` (J) | Management reported `$200m` quarterly AI revenue, more than `$4bn` contracted ARR targeted for January 2027, possibly February, and `$20.3bn` backlog. O1 is near that run rate; O2 assumes substantial delivery; O3 and O4 depart because their causal outcomes are funding restriction and customer failure. [IREN, Q1 FY2027 results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), retrieved 24 November 2026. |
| Mining revenue | `$25m` in P1 and zero thereafter in every outcome (J) | Latest-quarter mining revenue was `$28m`, and IREN expected to substantially complete the transition away from mining by December 2026. [IREN FY2026 Form 10-K, Business, p. 18](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm), retrieved 24 November 2026. |
| Long-run revenue paths | O1 reaches `$22,044m`; O2 peaks at `$4,500m` and ends at `$3,764m`; O3 ends at `$3,869m`; O4 ends at `$1,346m` (J) | O1 equates to roughly 1 GW at the approximately `$22m/MW` five-year price disclosed after quarter-end, below the stated 5 GW secured-power portfolio. O2’s first five periods total about `$21.3bn`, close to current backlog. O3 preserves only the funded core; O4 assumes a major contract failure. [IREN Q1 results, contracting and development updates](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm). |
| Operating margins | Paths shown in schedules; P10 margins are O1 `25%`, O2 `15%`, O3 `8%`, O4 `6%` (J) | CoreWeave’s Q3 2026 operating margin was `207/3,661 = 5.65% (D)`; Equinix’s was `600/2,571 = 23.34% (D)`; AWS disclosed `38.7%`. O1 is modestly above Equinix but below integrated hyperscale cloud; O2 is between specialist and mature colocation economics; O3–O4 remain near specialist-cloud experience. [CoreWeave Q3 2026 Form 10-Q, statements of operations p. 6](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); [Equinix Q3 2026 Form 10-Q, statements of operations](https://www.sec.gov/Archives/edgar/data/1101239/000110123926000180/eqix-20260930.htm); [Amazon Q3 2026 earnings release, AWS supplemental table](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm), retrieved 24 November 2026. |
| SBC | Outcome paths shown in schedules; P1 `$300m/$300m/$280m/$250m` for O1–O4 (J), always expensed | Q1 SBC was `$106m`; unrecognized service-RSU, market-RSU and option costs were approximately `$594m`, `$47m` and `$22m`. [IREN Q1 Form 10-Q, Note 21](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R27.htm), retrieved 24 November 2026. |
| Period-1 capex | O1 `$13,500m`; O2 `$11,500m`; O3 `$7,000m`; O4 `$3,000m` (J) | Management estimated `$15bn` remaining FY2027 capex at 30 September: `$9bn` from cash, committed finance and prepayments, and `$6bn` from target sources still subject to market conditions. Values are lower because P1 begins 24 November and because O3/O4 curtail deployment. No filing quantifies October–November spend. [IREN Q1 results, “Balance sheet and funding,” p. 2](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm). |
| Later capex and D&A | Full annual values shown in schedules (J) | PP&E was `$12,344m` at September. IREN depreciates buildings over 20 years, HPC hardware over five years, and other PPE over three to ten years. Forecast D&A rises as construction enters service, then capex and D&A converge or fade as each outcome matures. [IREN Q1 balance sheet](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R2.htm); [FY2026 Form 10-K, Note 13, pp. F-17–F-18](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm). |
| Opening and forecast NWC | Opening `$(4,757)m (D)`; ratios fade from O1 `−30%` to `2%`, O2 `−35%` to `2%`, O3 `−40%` to `2%`, O4 `−50%` to `1%` of revenue (J) | Opening NWC is receivables, current deposits and other current assets less AP/accruals, deferred revenue, other operating liabilities and operating leases. The large negative balance reflects construction creditors and customer prepayments. It reverses as service is delivered, creating substantial early owner funding requirements. [IREN Q1 balance sheet](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R2.htm). |
| Other reinvestment | Annual schedules; generally fades toward `1%–1.5%` of revenue after larger P1 software, land, connection-right and integration spending (J) | This line covers capitalized software, purchased intangibles, land and power rights and acquisitions not captured in PP&E. IREN recorded material connection rights, software licenses and the Mirantis acquisition in FY2026/Q1. [IREN FY2026 10-K, Notes 14–15](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [Q1 Form 10-Q, business-combination note](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R9.htm). |
| Debt interest | O1 `4.5%, 5.0%, 5.5%, then 6.0%`; O2 `5.0%, 5.5%, 6.0%, then 6.5%`; O3 `6%, 7%, then 8%`; O4 `7%, 9%, then 10%` (J) | September debt ranged from `0.37%–4.22%` convertibles to `7.09%–7.22%` project debt and `10.38%–10.70%` GPU finance. Outcome rates blend existing coupons and progressively higher refinancing rates. [IREN Q1 Form 10-Q, Note 19 debt table](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R50.htm). |
| Tax | Opening gross NOL `$1,731.7m (S)`; normalized book and cash tax rate `25% (J)`; losses first shelter positive pretax income | IREN reported `$418.3m` tax-loss deferred assets, a `$209.4m` valuation allowance and `$1,731.7m` gross loss carryforwards. U.S. and Australian losses can be carried indefinitely; Canadian losses expire in 2043–46. The model assumes losses are fungible across forecast earnings, which may overstate shelter because the actual losses are jurisdiction-specific. [IREN FY2026 Form 10-K, Note 28, pp. F-58–F-60](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm). |
| Terminal tax and residual NOL | Normal `25%` tax applies to terminal pretax income; no separate terminal asset is added for unused losses (J) | O1 exhausts its modeled NOL. O2–O4 retain large losses but have negative terminal pretax income; assigning separate value would require jurisdiction-specific expiry and utilization evidence that is unavailable. |
| Terminal growth | `g = 3.50% (J)` for all outcomes | CBO projects 2027–36 real GDP growth averaging `1.8%` and long-run PCE inflation around `2%`, implying nominal growth near `3.8%`. The model uses `3.5%`, below the current 10-year yield and below that rough nominal sum. [CBO, *The Budget and Economic Outlook: 2026 to 2036*, economic outlook](https://www.cbo.gov/publication/62105), retrieved 24 November 2026. |
| Return on new capital | O1 `R = 15.00% (J)`; O2–O4 `R = r = 9.33%` | Only O1 carries the weigh-stage structural moat beyond period 10. The 15% assumption is above `r` but below Damodaran’s January 2026 U.S. Computer Services return on capital of `36.37%`; that benchmark also reported `7.01%` after-tax operating margin and `5.19×` sales/invested capital. [Damodaran, “Margins and ROC,” January 2026](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html), retrieved 24 November 2026. |
| Terminal reinvestment | O1 `g/R = 23.33%` of P11 NOPAT; O2–O4 `g/r = 37.51%` | Direct application of the prescribed terminal formula. This compares with IREN’s negative `−4.36%` normalized trailing ROIC proxy; O1 therefore requires a fundamental improvement, not extrapolation of history. |
| Pre-fade sensitivity | Ratios fixed from P4 onward: O1 margin `20%`, capex/revenue `30%`, D&A/revenue `23.70%`, NWC/revenue `0%`; O2 `16%/20%/26%/0%`; O3 `8%/15%/20%/0%`; O4 `2%/10%/14%/0%`. Other-reinvestment ratios are also fixed at P4 | Revenue paths and the prescribed terminal reinvestment formula remain unchanged. This isolates the value effect of preventing the forecast operating and capital ratios from fading toward their steady-state levels. |
| Restructuring recovery | PP&E `50%`, receivables `70%`, intangibles/goodwill `10%`, restructuring cost `$500m` (all J) | No current market bids exist. The schedule deliberately values common only after debt, operating and customer claims; undisclosed rejection and guarantee claims could make recovery worse. |

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 25.0% | Equinix Q3 2026 23.34%; AWS 38.7% | Structural outcome-dependent power, deployment, operating and software barrier | 15.00% | Damodaran U.S. Computer Services ROC 36.37%; 15% is a lower judgment |
| O2 | 15.0% | Between CoreWeave Q3 2026 5.65% and Equinix 23.34% | None; present customer captivity is time-boxed | 9.33% | None at `r` |
| O3 | 8.0% | Near scaled specialist-cloud economics; CoreWeave Q3 2026 5.65% | None | 9.33% | None at `r` |
| O4 | 6.0% | CoreWeave Q3 2026 5.65% | None | 9.33% | None at `r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $58.63 | $35.98 | $22.12 | $24.42 |
| O2 | $0.00 | $0.00 | $0.00 | $0.00 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 0.25 | $45.27 |
| O2 | Contract harvest | 0.40 | $0.00 |
| O3 | Funding reset | 0.20 | $0.00 |
| O4 | Customer unwind | 0.10 | $0.00 |
| O5 | Restructuring | 0.05 | $0.00 |
|  | **Probability-weighted fair value** | **1.00** | **$11.32** |