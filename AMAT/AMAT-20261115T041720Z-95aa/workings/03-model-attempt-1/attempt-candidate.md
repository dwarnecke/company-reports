**Constants —** `r = 0.0515` (5.15%, U.S. Treasury nominal 10-year par yield, observed 2026-11-13, [Daily Treasury Par Yield Curve Rates, 11/13/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 0.0441` (4.41%, Damodaran monthly implied U.S. ERP, trailing 12 months with adjusted payout, dated 2026-11-01, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)) `= 0.0956` or **9.56%** without intermediate rounding; valuation date **2026-11-14**; diluted shares **798 million**; excess assets **$11,095 million**; `L = $6,532 million debt / $21,543 million operating invested capital = 30.321682216961426%`; schedules are **USD millions except per-share amounts and percentages**.

# Applied Materials — Model stage

The probability-weighted scenario value is **$247.22 per share**. With net borrowing set to zero in every outcome, it is **$241.84**. The five representative-path values range from **$79.58 to $379.54**.

A financing reconciliation is important: the Weigh paths assumed no net borrowing. This stage expressly requires the latest debt-to-invested-capital share unless outcome-specific lender evidence supports another share. No such evidence establishes a different share, so the primary schedules use `L = 30.32%`; the zero-net-borrowing column preserves the earlier financing convention. Outcome IDs and probabilities are unchanged.

Calculations are reproducible in [03-model-amat.ps1](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261115T041720Z-95aa/workings/03-model-amat.ps1:1). The script passes the required decimal test, verifies probabilities total exactly 1.00, rolls the operating balance sheet, and discounts by repeated decimal multiplication.

## Valuation summary

| ID | Outcome | Probability | Per-share value | Zero-net-borrowing value | `r − 100 bp` | `r + 100 bp` | Period-5 ratios and growth held from P6 onward |
|---|---|---:|---:|---:|---:|---:|---:|
| W1 | Co-innovation leadership | 28% | **$379.54** | $371.71 | $455.77 | $325.02 | $2,140.53 |
| W2 | Durable incumbency | 47% | **$231.06** | $225.95 | $270.39 | $202.13 | $714.45 |
| W3 | China localization | 16% | **$144.35** | $140.98 | $167.47 | $127.36 | $105.64 |
| W4 | Global displacement | 7% | **$109.53** | $106.63 | $123.97 | $98.65 | $84.18 |
| W5 | Compliance exclusion | 2% | **$79.58** | $77.18 | $90.39 | $71.48 | $88.54 |
| **Probability-weighted** |  | **100%** | **$247.22** | **$241.84** | **$291.98** | **$214.72** | — |

The W1 and W2 no-fade sensitivities are deliberately mechanical, not alternative forecasts. Period-5 growth of 8.72% and 7.81%, respectively, sits close to the 9.56% hurdle, making their perpetual values extremely sensitive. This is why growth and capital ratios are faded during the explicit forecast.

## W1 — Co-innovation leadership

The representative path assumes EPIC-enabled design wins, advanced packaging, process-control share gains, and faster AGS growth. Revenue rises 30.7% in period 1, operating margin reaches 40% in periods 5–6, then fades to 38% as growth converges toward 3.5%. Owner-cash margin is 25.58% in period 1 and 29.18% in the terminal year.

**Value:** $379.54 per share; **$371.71 with net borrowing set to zero**.

### Income and owner-cash schedule

| P | End | Semi | AGS | Other | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 35,036 | 8,600 | 1,378 | 45,014 | 30.7% | 36.5% | 16,430 | 274 | 13.0% | 14,056 | 945 | 765 | 3,601 | 675 | 135 | 1,106 | 11,515 |
| 2 | 2028-11-14 | 39,241 | 9,890 | 1,447 | 50,577 | 12.4% | 38.0% | 19,219 | 348 | 13.5% | 16,324 | 1,012 | 1,012 | 4,046 | 759 | 152 | 1,196 | 13,575 |
| 3 | 2029-11-14 | 43,165 | 11,274 | 1,505 | 55,944 | 10.6% | 39.0% | 21,818 | 415 | 14.0% | 18,407 | 1,063 | 1,231 | 3,916 | 783 | 168 | 1,103 | 15,873 |
| 4 | 2030-11-14 | 47,050 | 12,740 | 1,565 | 61,354 | 9.7% | 39.5% | 24,235 | 497 | 15.0% | 20,177 | 1,166 | 1,473 | 3,681 | 798 | 184 | 967 | 17,954 |
| 5 | 2031-11-14 | 50,814 | 14,269 | 1,620 | 66,702 | 8.7% | 40.0% | 26,681 | 567 | 16.0% | 21,936 | 1,201 | 1,668 | 3,335 | 800 | 200 | 809 | 20,077 |
| 6 | 2032-11-14 | 54,371 | 15,695 | 1,676 | 71,743 | 7.6% | 40.0% | 28,697 | 621 | 16.5% | 23,444 | 1,291 | 1,794 | 3,228 | 789 | 215 | 740 | 21,744 |
| 7 | 2033-11-14 | 57,633 | 16,951 | 1,735 | 76,319 | 6.4% | 39.5% | 30,146 | 666 | 17.0% | 24,468 | 1,374 | 1,908 | 3,205 | 763 | 229 | 694 | 22,873 |
| 8 | 2034-11-14 | 60,515 | 18,138 | 1,787 | 80,439 | 5.4% | 39.0% | 31,371 | 710 | 17.0% | 25,449 | 1,448 | 2,011 | 3,218 | 724 | 241 | 659 | 23,936 |
| 9 | 2035-11-14 | 63,238 | 19,135 | 1,841 | 84,214 | 4.7% | 38.5% | 32,422 | 752 | 17.0% | 26,286 | 1,432 | 2,105 | 3,200 | 674 | 253 | 613 | 24,878 |
| 10 | 2036-11-14 | 65,767 | 19,996 | 1,896 | 87,659 | 4.1% | 38.0% | 33,311 | 793 | 17.0% | 26,990 | 1,490 | 2,191 | 3,243 | 701 | 263 | 611 | 25,585 |

### Operating balance sheet and discounting

| P | Operating cash | NWC | PP&E | Other net operating assets | Invested capital | Debt | Operating equity | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,000 | 8,194 | 8,690 | 5,305 | 25,189 | 7,638 | 17,552 | 0.91 | 10,510 |
| 2 | 3,000 | 8,953 | 11,725 | 5,457 | 29,134 | 8,834 | 20,300 | 0.83 | 11,310 |
| 3 | 3,000 | 9,736 | 14,410 | 5,625 | 32,771 | 9,936 | 22,834 | 0.76 | 12,070 |
| 4 | 3,000 | 10,534 | 16,619 | 5,809 | 35,961 | 10,904 | 25,057 | 0.69 | 12,461 |
| 5 | 3,000 | 11,334 | 18,286 | 6,009 | 38,629 | 11,713 | 26,916 | 0.63 | 12,718 |
| 6 | 3,000 | 12,123 | 19,721 | 6,224 | 41,068 | 12,452 | 28,616 | 0.58 | 12,573 |
| 7 | 3,000 | 12,886 | 21,018 | 6,453 | 43,358 | 13,146 | 30,211 | 0.53 | 12,071 |
| 8 | 3,000 | 13,610 | 22,225 | 6,694 | 45,530 | 13,805 | 31,725 | 0.48 | 11,530 |
| 9 | 3,000 | 14,284 | 23,320 | 6,947 | 47,551 | 14,418 | 33,133 | 0.44 | 10,938 |
| 10 | 3,000 | 14,985 | 24,372 | 7,210 | 49,567 | 15,029 | 34,538 | 0.40 | 10,267 |

### Terminal and value

| Terminal item | Amount |
|---|---:|
| Growth / revenue / operating margin | 3.50% / 90,728 / 38.0% |
| EBIT / net income | 34,476 / 27,929 |
| D&A / capex / WC / other reinvestment | 2,268 / 3,357 / 726 / 272 |
| Net investment / net borrowing / owner cash | 2,087 / 633 / 26,475 |
| Terminal invested capital / debt | 51,654 / 15,662 |
| Terminal value / PV of terminal value | 436,887 / 175,327 |
| Explicit owner-cash PV | 116,449 |
| Operating equity value including terminal value | 291,776 |
| Excess assets / total equity value | 11,095 / **302,871** |
| Per-share value | **$379.54** |

## W2 — Durable incumbency

Current qualifications, protected process knowledge, and AGS access preserve present positions, but the full 2030 share and margin targets are not reached. A modeled cyclical down year occurs in period 4. Period-10 growth is 3.3%, close to terminal growth of 3.0%.

**Value:** $231.06 per share; **$225.95 with net borrowing set to zero**.

### Income and owner-cash schedule

| P | End | Semi | AGS | Other | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 32,519 | 8,220 | 1,377 | 42,116 | 22.3% | 34.0% | 14,319 | 274 | 13.0% | 12,219 | 884 | 716 | 2,948 | 632 | 126 | 907 | 10,136 |
| 2 | 2028-11-14 | 34,795 | 8,960 | 1,418 | 45,174 | 7.3% | 34.5% | 15,585 | 338 | 13.5% | 13,188 | 949 | 858 | 2,936 | 542 | 136 | 836 | 11,268 |
| 3 | 2029-11-14 | 36,535 | 9,677 | 1,447 | 47,659 | 5.5% | 34.0% | 16,204 | 389 | 14.0% | 13,601 | 1,001 | 1,001 | 2,621 | 381 | 143 | 650 | 12,107 |
| 4 | 2030-11-14 | 35,804 | 10,257 | 1,476 | 47,537 | (0.3%) | 33.0% | 15,687 | 446 | 15.0% | 12,955 | 998 | 1,046 | 2,139 | (95) | 143 | 346 | 12,160 |
| 5 | 2031-11-14 | 38,669 | 11,078 | 1,505 | 51,252 | 7.8% | 34.0% | 17,426 | 482 | 16.0% | 14,233 | 1,025 | 1,128 | 2,050 | 513 | 154 | 482 | 13,126 |
| 6 | 2032-11-14 | 40,602 | 11,853 | 1,535 | 53,991 | 5.3% | 33.5% | 18,087 | 517 | 16.5% | 14,671 | 1,080 | 1,188 | 2,052 | 432 | 162 | 442 | 13,655 |
| 7 | 2033-11-14 | 42,226 | 12,565 | 1,566 | 56,357 | 4.4% | 33.0% | 18,598 | 545 | 17.0% | 14,983 | 1,127 | 1,240 | 2,085 | 451 | 169 | 444 | 13,962 |
| 8 | 2034-11-14 | 43,831 | 13,193 | 1,597 | 58,621 | 4.0% | 32.5% | 19,052 | 574 | 17.0% | 15,336 | 1,172 | 1,290 | 2,110 | 410 | 176 | 427 | 14,356 |
| 9 | 2035-11-14 | 45,365 | 13,787 | 1,629 | 60,781 | 3.7% | 32.0% | 19,450 | 603 | 17.0% | 15,643 | 1,216 | 1,337 | 2,127 | 365 | 182 | 405 | 14,711 |
| 10 | 2036-11-14 | 46,817 | 14,311 | 1,662 | 62,789 | 3.3% | 31.5% | 19,778 | 631 | 17.0% | 15,893 | 1,256 | 1,381 | 2,198 | 377 | 188 | 419 | 14,930 |

### Operating balance sheet and discounting

| P | Operating cash | NWC | PP&E | Other net operating assets | Invested capital | Debt | Operating equity | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,000 | 8,151 | 8,086 | 5,296 | 24,533 | 7,439 | 17,095 | 0.91 | 9,251 |
| 2 | 3,000 | 8,693 | 10,164 | 5,432 | 27,289 | 8,274 | 19,015 | 0.83 | 9,387 |
| 3 | 3,000 | 9,074 | 11,785 | 5,575 | 29,433 | 8,924 | 20,509 | 0.76 | 9,206 |
| 4 | 3,000 | 8,979 | 12,878 | 5,717 | 30,574 | 9,270 | 21,304 | 0.69 | 8,440 |
| 5 | 3,000 | 9,492 | 13,800 | 5,871 | 32,163 | 9,752 | 22,411 | 0.63 | 8,315 |
| 6 | 3,000 | 9,923 | 14,664 | 6,033 | 33,621 | 10,194 | 23,427 | 0.58 | 7,896 |
| 7 | 3,000 | 10,374 | 15,510 | 6,202 | 35,086 | 10,638 | 24,448 | 0.53 | 7,369 |
| 8 | 3,000 | 10,785 | 16,330 | 6,378 | 36,493 | 11,065 | 25,428 | 0.48 | 6,915 |
| 9 | 3,000 | 11,149 | 17,120 | 6,560 | 37,830 | 11,470 | 26,360 | 0.44 | 6,468 |
| 10 | 3,000 | 11,526 | 17,937 | 6,749 | 39,212 | 11,889 | 27,322 | 0.40 | 5,992 |

### Terminal and value

| Terminal item | Amount |
|---|---:|
| Growth / revenue / operating margin | 3.00% / 64,672 / 31.5% |
| EBIT / net income | 20,372 / 16,366 |
| D&A / capex / WC / other reinvestment | 1,423 / 2,264 / 388 / 194 |
| Net investment / net borrowing / owner cash | 1,423 / 431 / 15,374 |
| Terminal invested capital / debt | 40,634 / 12,321 |
| Terminal value / PV of terminal value | 234,367 / 94,054 |
| Explicit owner-cash PV | 79,239 |
| Operating equity value including terminal value | 173,292 |
| Excess assets / total equity value | 11,095 / **184,387** |
| Per-share value | **$231.06** |

## W3 — China localization

The near-term non-China build allows period-1 growth, but Chinese substitution and export restrictions then reduce Semiconductor Systems revenue for four periods. AGS and permitted non-China positions subsequently stabilize the business. The early transition margins and reinvestment were sized to keep zero-borrowing owner-cash economics near the Weigh-stage transition range.

**Value:** $144.35 per share; **$140.98 with net borrowing set to zero**.

### Income and owner-cash schedule

| P | End | Semi | AGS | Other | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 31,332 | 8,064 | 1,376 | 40,772 | 18.4% | 31.0% | 12,639 | 274 | 13.5% | 10,696 | 897 | 693 | 2,446 | — | 408 | 655 | 9,190 |
| 2 | 2028-11-14 | 31,019 | 8,467 | 1,404 | 40,890 | 0.3% | 24.0% | 9,814 | 327 | 14.0% | 8,158 | 940 | 777 | 2,044 | — | 409 | 508 | 6,990 |
| 3 | 2029-11-14 | 29,778 | 8,636 | 1,418 | 39,832 | (2.6%) | 23.5% | 9,361 | 362 | 14.5% | 7,694 | 916 | 797 | 1,792 | (199) | 319 | 338 | 6,917 |
| 4 | 2030-11-14 | 28,885 | 8,636 | 1,432 | 38,953 | (2.2%) | 24.0% | 9,349 | 402 | 15.0% | 7,605 | 896 | 818 | 1,558 | — | 195 | 283 | 6,954 |
| 5 | 2031-11-14 | 28,596 | 8,723 | 1,446 | 38,765 | (0.5%) | 25.0% | 9,691 | 432 | 16.0% | 7,777 | 853 | 814 | 1,473 | 116 | 116 | 270 | 7,156 |
| 6 | 2032-11-14 | 28,882 | 8,897 | 1,461 | 39,240 | 1.2% | 26.0% | 10,202 | 455 | 16.5% | 8,139 | 863 | 824 | 1,413 | 196 | 118 | 274 | 7,510 |
| 7 | 2033-11-14 | 29,459 | 9,164 | 1,490 | 40,114 | 2.2% | 27.0% | 10,831 | 474 | 17.0% | 8,596 | 883 | 842 | 1,404 | 241 | 120 | 280 | 7,953 |
| 8 | 2034-11-14 | 30,343 | 9,531 | 1,520 | 41,394 | 3.2% | 27.5% | 11,383 | 494 | 17.0% | 9,038 | 911 | 869 | 1,407 | 248 | 124 | 276 | 8,404 |
| 9 | 2035-11-14 | 31,254 | 9,912 | 1,550 | 42,716 | 3.2% | 27.5% | 11,747 | 513 | 17.0% | 9,324 | 940 | 897 | 1,452 | 214 | 128 | 272 | 8,699 |
| 10 | 2036-11-14 | 32,191 | 10,259 | 1,581 | 44,031 | 3.1% | 27.0% | 11,888 | 533 | 17.0% | 9,425 | 969 | 925 | 1,497 | 220 | 132 | 280 | 8,781 |

### Operating balance sheet and discounting

| P | Operating cash | NWC | PP&E | Other net operating assets | Invested capital | Debt | Operating equity | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,000 | 7,519 | 7,607 | 5,578 | 23,704 | 7,187 | 16,517 | 0.91 | 8,388 |
| 2 | 3,000 | 7,519 | 8,875 | 5,987 | 25,380 | 7,696 | 17,685 | 0.83 | 5,824 |
| 3 | 3,000 | 7,320 | 9,871 | 6,305 | 26,496 | 8,034 | 18,462 | 0.76 | 5,260 |
| 4 | 3,000 | 7,320 | 10,611 | 6,500 | 27,431 | 8,317 | 19,113 | 0.69 | 4,826 |
| 5 | 3,000 | 7,436 | 11,270 | 6,616 | 28,322 | 8,588 | 19,735 | 0.63 | 4,533 |
| 6 | 3,000 | 7,632 | 11,858 | 6,734 | 29,225 | 8,861 | 20,364 | 0.58 | 4,342 |
| 7 | 3,000 | 7,873 | 12,420 | 6,854 | 30,147 | 9,141 | 21,006 | 0.53 | 4,197 |
| 8 | 3,000 | 8,121 | 12,958 | 6,979 | 31,058 | 9,417 | 21,641 | 0.48 | 4,048 |
| 9 | 3,000 | 8,335 | 13,513 | 7,107 | 31,955 | 9,689 | 22,266 | 0.44 | 3,825 |
| 10 | 3,000 | 8,555 | 14,086 | 7,239 | 32,880 | 9,969 | 22,910 | 0.40 | 3,524 |

### Terminal and value

| Terminal item | Amount |
|---|---:|
| Growth / revenue / operating margin | 3.00% / 45,352 / 27.0% |
| EBIT / net income | 12,245 / 9,708 |
| D&A / capex / WC / other reinvestment | 952 / 1,542 / 227 / 136 |
| Net investment / net borrowing / owner cash | 952 / 289 / 9,045 |
| Terminal invested capital / debt | 33,832 / 10,258 |
| Terminal value / PV of terminal value | 137,877 / 55,331 |
| Explicit owner-cash PV | 48,767 |
| Operating equity value including terminal value | 104,099 |
| Excess assets / total equity value | 11,095 / **115,194** |
| Per-share value | **$144.35** |

## W4 — Global displacement

Current orders support period 1, but rival process wins cause a multi-year Semiconductor Systems contraction and weaken AGS growth. The recovery settles at a 22.5% operating margin and a 16.09% terminal owner-cash margin.

**Value:** $109.53 per share; **$106.63 with net borrowing set to zero**.

### Income and owner-cash schedule

| P | End | Semi | AGS | Other | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 32,354 | 7,911 | 1,375 | 41,641 | 20.9% | 33.0% | 13,741 | 274 | 13.5% | 11,649 | 916 | 708 | 2,915 | 416 | 208 | 859 | 9,676 |
| 2 | 2028-11-14 | 30,413 | 8,069 | 1,375 | 39,858 | (4.3%) | 25.0% | 9,964 | 336 | 14.0% | 8,280 | 957 | 757 | 2,391 | (797) | 399 | 375 | 7,419 |
| 3 | 2029-11-14 | 27,980 | 7,827 | 1,348 | 37,155 | (6.8%) | 22.0% | 8,174 | 365 | 14.5% | 6,677 | 929 | 743 | 1,672 | (372) | 372 | 282 | 6,030 |
| 4 | 2030-11-14 | 26,581 | 7,592 | 1,321 | 35,494 | (4.5%) | 21.0% | 7,454 | 402 | 15.0% | 5,994 | 887 | 710 | 1,242 | (177) | 284 | 194 | 5,549 |
| 5 | 2031-11-14 | 26,049 | 7,516 | 1,321 | 34,887 | (1.7%) | 21.0% | 7,326 | 429 | 16.0% | 5,794 | 837 | 698 | 1,116 | — | 174 | 180 | 5,381 |
| 6 | 2032-11-14 | 26,049 | 7,516 | 1,334 | 34,900 | — | 21.5% | 7,503 | 446 | 16.5% | 5,893 | 838 | 698 | 1,117 | 70 | 140 | 190 | 5,455 |
| 7 | 2033-11-14 | 26,310 | 7,592 | 1,347 | 35,249 | 1.0% | 22.0% | 7,755 | 461 | 17.0% | 6,054 | 811 | 705 | 1,163 | 106 | 106 | 203 | 5,587 |
| 8 | 2034-11-14 | 26,836 | 7,743 | 1,374 | 35,954 | 2.0% | 22.0% | 7,910 | 476 | 17.0% | 6,170 | 827 | 719 | 1,222 | 144 | 108 | 229 | 5,644 |
| 9 | 2035-11-14 | 27,507 | 7,937 | 1,402 | 36,846 | 2.5% | 22.5% | 8,290 | 493 | 17.0% | 6,472 | 847 | 737 | 1,253 | 147 | 111 | 235 | 5,933 |
| 10 | 2036-11-14 | 28,332 | 8,175 | 1,430 | 37,937 | 3.0% | 22.5% | 8,536 | 510 | 17.0% | 6,661 | 873 | 759 | 1,290 | 152 | 114 | 242 | 6,106 |

### Operating balance sheet and discounting

| P | Operating cash | NWC | PP&E | Other net operating assets | Invested capital | Debt | Operating equity | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,000 | 7,935 | 8,061 | 5,378 | 24,375 | 7,391 | 16,984 | 0.91 | 8,832 |
| 2 | 3,000 | 7,138 | 9,695 | 5,777 | 25,610 | 7,765 | 17,845 | 0.83 | 6,181 |
| 3 | 3,000 | 6,767 | 10,624 | 6,148 | 26,539 | 8,047 | 18,492 | 0.76 | 4,585 |
| 4 | 3,000 | 6,589 | 11,156 | 6,432 | 27,178 | 8,241 | 18,937 | 0.69 | 3,851 |
| 5 | 3,000 | 6,589 | 11,575 | 6,607 | 27,771 | 8,420 | 19,351 | 0.63 | 3,409 |
| 6 | 3,000 | 6,659 | 11,994 | 6,746 | 28,399 | 8,611 | 19,788 | 0.58 | 3,154 |
| 7 | 3,000 | 6,765 | 12,452 | 6,852 | 29,069 | 8,814 | 20,255 | 0.53 | 2,949 |
| 8 | 3,000 | 6,909 | 12,955 | 6,960 | 29,824 | 9,043 | 20,781 | 0.48 | 2,719 |
| 9 | 3,000 | 7,056 | 13,471 | 7,070 | 30,598 | 9,277 | 21,320 | 0.44 | 2,608 |
| 10 | 3,000 | 7,208 | 14,002 | 7,184 | 31,394 | 9,519 | 21,875 | 0.40 | 2,450 |

### Terminal and value

| Terminal item | Amount |
|---|---:|
| Growth / revenue / operating margin | 2.50% / 38,886 / 22.5% |
| EBIT / net income | 8,749 / 6,827 |
| D&A / capex / WC / other reinvestment | 778 / 1,322 / 156 / 117 |
| Net investment / net borrowing / owner cash | 817 / 248 / 6,258 |
| Terminal invested capital / debt | 32,211 / 9,767 |
| Terminal value / PV of terminal value | 88,645 / 35,574 |
| Explicit owner-cash PV | 40,738 |
| Operating equity value including terminal value | 76,312 |
| Excess assets / total equity value | 11,095 / **87,407** |
| Per-share value | **$109.53** |

## W5 — Compliance exclusion

The model assumes the suspended denial order is activated around the first BIS audit date. Period 1 therefore retains much of the guided early-year strength; period 2 contains the full restricted run rate. Revenue subsequently recovers only within permitted markets. Existing liquidity and debt capacity prevent default, so the common-equity floor does not bind.

**Value:** $79.58 per share; **$77.18 with net borrowing set to zero**.

### Income and owner-cash schedule

| P | End | Semi | AGS | Other | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 29,190 | 7,574 | 1,300 | 38,063 | 10.5% | 24.0% | 9,135 | 274 | 15.0% | 7,532 | 914 | 647 | 1,903 | (381) | 381 | 381 | 6,656 |
| 2 | 2028-11-14 | 22,768 | 6,438 | 1,235 | 30,440 | (20.0%) | 15.0% | 4,566 | 315 | 15.0% | 3,614 | 913 | 578 | 1,218 | (1,218) | 609 | 9 | 3,593 |
| 3 | 2029-11-14 | 21,630 | 6,244 | 1,210 | 29,084 | (4.5%) | 12.0% | 3,490 | 325 | 15.0% | 2,690 | 931 | 582 | 873 | (582) | 582 | 88 | 2,487 |
| 4 | 2030-11-14 | 22,062 | 6,307 | 1,210 | 29,579 | 1.7% | 14.0% | 4,141 | 351 | 15.5% | 3,203 | 887 | 592 | 828 | (296) | 444 | 117 | 2,935 |
| 5 | 2031-11-14 | 23,165 | 6,559 | 1,222 | 30,947 | 4.6% | 16.0% | 4,951 | 371 | 16.0% | 3,848 | 867 | 619 | 928 | 155 | 309 | 235 | 3,309 |
| 6 | 2032-11-14 | 24,324 | 6,887 | 1,247 | 32,457 | 4.9% | 17.0% | 5,518 | 390 | 16.5% | 4,282 | 876 | 649 | 1,039 | 260 | 260 | 276 | 3,648 |
| 7 | 2033-11-14 | 25,296 | 7,232 | 1,272 | 33,800 | 4.1% | 17.5% | 5,915 | 409 | 17.0% | 4,570 | 879 | 676 | 1,115 | 203 | 169 | 246 | 4,005 |
| 8 | 2034-11-14 | 26,308 | 7,521 | 1,297 | 35,126 | 3.9% | 18.0% | 6,323 | 426 | 17.0% | 4,895 | 878 | 703 | 1,194 | 176 | 141 | 245 | 4,332 |
| 9 | 2035-11-14 | 27,229 | 7,784 | 1,323 | 36,336 | 3.4% | 18.0% | 6,541 | 443 | 17.0% | 5,061 | 872 | 727 | 1,235 | 145 | 109 | 231 | 4,529 |
| 10 | 2036-11-14 | 28,046 | 8,018 | 1,350 | 37,413 | 3.0% | 18.0% | 6,734 | 460 | 17.0% | 5,208 | 898 | 748 | 1,272 | 150 | 112 | 238 | 4,660 |

### Operating balance sheet and discounting

| P | Operating cash | NWC | PP&E | Other net operating assets | Invested capital | Debt | Operating equity | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,000 | 7,138 | 7,110 | 5,551 | 22,799 | 6,913 | 15,886 | 0.91 | 6,076 |
| 2 | 3,000 | 5,921 | 7,749 | 6,159 | 22,830 | 6,922 | 15,907 | 0.83 | 2,993 |
| 3 | 3,000 | 5,339 | 8,040 | 6,741 | 23,120 | 7,010 | 16,110 | 0.76 | 1,891 |
| 4 | 3,000 | 5,043 | 8,277 | 7,185 | 23,505 | 7,127 | 16,378 | 0.69 | 2,037 |
| 5 | 3,000 | 5,198 | 8,586 | 7,494 | 24,279 | 7,361 | 16,917 | 0.63 | 2,096 |
| 6 | 3,000 | 5,458 | 8,976 | 7,754 | 25,187 | 7,637 | 17,550 | 0.58 | 2,109 |
| 7 | 3,000 | 5,660 | 9,415 | 7,923 | 25,999 | 7,883 | 18,116 | 0.53 | 2,114 |
| 8 | 3,000 | 5,836 | 9,907 | 8,063 | 26,806 | 8,128 | 18,679 | 0.48 | 2,087 |
| 9 | 3,000 | 5,981 | 10,416 | 8,172 | 27,570 | 8,359 | 19,210 | 0.44 | 1,991 |
| 10 | 3,000 | 6,131 | 10,939 | 8,285 | 28,355 | 8,598 | 19,758 | 0.40 | 1,870 |

### Terminal and value

| Terminal item | Amount |
|---|---:|
| Growth / revenue / operating margin | 2.50% / 38,348 / 18.0% |
| EBIT / net income | 6,903 / 5,337 |
| D&A / capex / WC / other reinvestment | 767 / 1,304 / 153 / 115 |
| Net investment / net borrowing / owner cash | 805 / 244 / 4,776 |
| Terminal invested capital / debt | 29,161 / 8,842 |
| Terminal value / PV of terminal value | 67,644 / 27,146 |
| Explicit owner-cash PV | 25,265 |
| Operating equity value including terminal value | 52,411 |
| Excess assets / total equity value | 11,095 / **63,506** |
| Unfloored and reported per-share value | **$79.58** |

# Period-1 construction and tests

Period 1 runs from November 14, 2026 through November 14, 2027. Because FY2026 ended October 25 and Q1 FY2027 is a 14-week quarter, each segment’s period-1 revenue is:

\[
(78/98 \times Q1\ guidance)
+ (FY2027\ outcome\ revenue-Q1\ guidance)
+ (14/91 \times estimated\ Q1\ FY2028).
\]

Thus only future receipts are included. Cash generated or spent from October 26 through November 14 is not added separately: no balance sheet or cash-flow statement exists for those 20 days. The October 25 debt, invested capital, and excess assets are therefore held as valuation-date proxies. Actual net cash generated during that stub would change excess assets dollar-for-dollar.

The Q4 annualized benchmarks exclude the $4 million restructuring reversal from operating income. The 10.97% tax benchmark is the company’s Q4 non-GAAP provision divided by non-GAAP pretax income. Sourced inputs are in the [FY2026 results, pp. 8–15](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm) and [prepared remarks, pp. 5–6](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6).

| Outcome | Line | Selected period 1 | Company guidance | Latest quarter annualized, excluding one-offs | Period-1 target or signed commitment |
|---|---|---:|---|---:|---|
| W1 | Revenue | 45,014 | Q1: 11,100 ± 500; simple ×4 = 44,400 | 41,636 | Record FY2027; WFE expected >30% and Applied expects to outperform; no company-revenue number |
| W1 | Operating margin | 36.5% | 50.8% gross margin and 1,700 opex imply 35.48% | 35.10% | Meaningful FY2027 progress toward 40% in 2030; no FY2027 margin number |
| W1 | Capex | 3,601 | None | 2,736 | Approximately $5bn EPIC investment over time; double systems output by 2028 |
| W1 | D&A | 765 | None | 632 | None |
| W1 | Tax rate | 13.0% | 13.0% | 10.97% | None |
| W2 | Revenue | 42,116 | Same | 41,636 | Same company topics; target not assumed achieved |
| W2 | Operating margin | 34.0% | 35.48% derived | 35.10% | Partial, not full, progress toward 2030 target |
| W2 | Capex | 2,948 | None | 2,736 | Capacity investment continues but below W1 |
| W2 | D&A | 716 | None | 632 | None |
| W2 | Tax rate | 13.0% | 13.0% | 10.97% | None |
| W3 | Revenue | 40,772 | Same | 41,636 | No separate target; China expected below 25% of FY2027 mix |
| W3 | Operating margin | 31.0% | 35.48% derived | 35.10% | No numerical outcome-specific target |
| W3 | Capex | 2,446 | None | 2,736 | Capacity resized as localization takes effect |
| W3 | D&A | 693 | None | 632 | None |
| W3 | Tax rate | 13.5% | 13.0% | 10.97% | None |
| W4 | Revenue | 41,641 | Same | 41,636 | Current commitments support period 1; losses begin later |
| W4 | Operating margin | 33.0% | 35.48% derived | 35.10% | No outcome-specific target |
| W4 | Capex | 2,915 | None | 2,736 | Near-term capacity projects continue before resizing |
| W4 | D&A | 708 | None | 632 | None |
| W4 | Tax rate | 13.5% | 13.0% | 10.97% | None |
| W5 | Revenue | 38,063 | Same | 41,636 | BIS audit report due July 1, 2027; modeled activation follows that trigger |
| W5 | Operating margin | 24.0% | 35.48% derived | 35.10% | No company target under an activated denial order |
| W5 | Capex | 1,903 | None | 2,736 | Expansion curtailed after the modeled legal trigger |
| W5 | D&A | 647 | None | 632 | None |
| W5 | Tax rate | 15.0% | 13.0% | 10.97% | None |

Material threshold explanations:

- W1 operating margin is 2.9% above the derived guidance midpoint. Q1 guidance is not a full-year ceiling, and W1 assumes further price/mix leverage as the company progresses toward its announced margin target. W1 capex is 31.6% and D&A 21.1% above the Q4 annualized run rate because this outcome uses the planned EPIC/manufacturing expansion.
- W2 D&A is 13.3% above the Q4 run rate because two years of roughly 8% capex/revenue begin entering depreciation.
- W3 operating margin is 11.7% below the normalized Q4 run rate, and capex is 10.6% lower. The outcome’s mechanism is China substitution after the guided opening quarter, with capacity subsequently resized.
- W4 D&A is 12.0% above the Q4 run rate because already-built assets continue depreciating even as competitive losses begin.
- W5 revenue is 14.3% below the simple annualized Q1 guidance comparison, operating margin is 31.6% below the Q4 run rate, and capex is 30.4% lower. This is caused by the modeled denial-order activation after the July 2027 audit date, not by ignoring the initial guidance.
- Every selected tax rate is more than 10% above the Q4 10.97% benchmark. W1 and W2 use management’s 13% Q1 guide; W3 and W4 add geographic-mix uncertainty; W5 adds restricted-market and remediation effects. Rates subsequently rise toward 17% because Pillar Two already raised foreign taxes and Singapore incentives begin expiring in FY2030.

## Owner-cash bridges, period 1

Net income is after interest, tax, minority claims, and SBC expense. SBC is not added back.

| Outcome | Period-1 bridge |
|---|---|
| W1 | 14,055.6 + 765.2 − 3,601.1 − 675.2 − 135.0 + 1,105.5 = **11,514.9** |
| W2 | 12,219.3 + 716.0 − 2,948.1 − 631.7 − 126.3 + 906.7 = **10,135.7** |
| W3 | 10,695.8 + 693.1 − 2,446.3 − 0.0 − 407.7 + 655.2 = **9,190.1** |
| W4 | 11,649.0 + 707.9 − 2,914.8 − 416.4 − 208.2 + 858.6 = **9,676.0** |
| W5 | 7,531.7 + 647.1 − 1,903.2 − (−380.6) − 380.6 + 380.9 = **6,656.5** |

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and status | Uncertainty |
|---|---|---|---|---|
| Starting revenue | FY2026 Semi 26,142; AGS 6,901; Other 1,403 | All | Sourced FY2026 results, segment tables, pp. 11 and 15 | FY2026 10-K was not yet filed |
| Operating balance sheet | Operating cash 3,000; NWC 7,519; PP&E 5,854; other net operating assets 5,170; invested capital 21,543 | All | Derived from FY2026 balance sheet: operating assets less non-debt operating liabilities | The $3,000 operating cash minimum is a judgment |
| Segment growth | Period-1 total growth: W1 30.7%, W2 22.3%, W3 18.4%, W4 20.9%, W5 10.5%; period-10 growth 4.1%, 3.3%, 3.1%, 3.0%, 3.0% | By outcome | Judgments based on current customer forecasts, WFE/AGS/packaging disclosures, China vendor filings, rival process investment, and BIS mechanism | Public disclosures do not separate shipments, ASP, price, or share precisely |
| Operating margins | W1 36.5%→40.0%→38.0%; W2 34.0%→31.5%; W3 31.0%→23.5%→27.0%; W4 33.0%→21.0%→22.5%; W5 24.0%→12.0%→18.0% | By outcome | Judgments anchored to FY2021–FY2026 reported margins of 28.9%–32.2%, Q4 normalized 35.1%, and announced 2030 40% target | Product mix, pricing, utilization, and unallocated costs are not separately forecastable |
| D&A | 1.7% of revenue initially, rising to terminal 2.0%–2.5% | All | FY2021–FY2026 history was 1.44%–1.94%; increase reflects recent elevated capex | Useful lives and EPIC commissioning dates are undisclosed |
| Capex | W1 begins at 8.0% and fades to 3.7%; W2 7.0%→3.5%; W3 6.0%→3.4%; W4 7.0%→3.4%; W5 5.0%→3.4% | By outcome | History: 2.9%–4.4% in FY2021–FY2024 and about 8% in FY2025–FY2026; EPIC approximately $5bn over time | Gross capex is reduced by government incentives in reported PP&E; timing remains uncertain |
| Working-capital investment | Outcome-specific annual ratios from −4.0% to +1.5% of revenue, fading to 0.4%–0.8% | By outcome | History ranged from a 4.11% release to 6.95% investment | Customer deposits, acceptance timing, inventory builds, and receivable timing are volatile |
| Other reinvestment | 0.3% for stable paths; up to 2.0% during localization, restructuring, or compliance transitions | By outcome | Judgment anchored to recurring small acquisitions and identified transition costs | Besi purchase consideration is undisclosed and not modeled as operating reinvestment |
| SBC | 1.7%–3.2% of revenue, embedded in operating margin | By outcome | FY2021–FY2026 proxy range 1.5%–2.33% | Higher ratios in adverse outcomes reflect denominator shrinkage and retention needs |
| Tax | 13% initially in W1/W2, 13.5% W3/W4, 15% W5; fades to 17% | By outcome | Q1 guide 13%; Pillar Two increases foreign taxes; Singapore rates begin expiring in FY2030 | FY2025–FY2026 include material discrete tax items |
| Debt share | 30.321682216961426% of net investment; terminal year uses the same share | All | Derived from 6,532 debt / 21,543 invested capital; no outcome-specific lender evidence warrants another share | It is a policy assumption, not management guidance |
| Interest | Opening-debt rates: 4.20%, 4.55%, 4.70%, 5.00%, 5.20%, 5.30%, 5.35%, 5.40%, 5.45%, 5.50% | All | FY2026 interest/debt supports 4.2%; note effective rates span 1.792%–5.879%; refinancing judgment approaches 6% | Future spreads and maturities may differ |
| Terminal growth | W1 3.5%; W2/W3 3.0%; W4/W5 2.5% | By outcome | Judgment; period-10 growth is within 0.6 percentage points of terminal growth | Nominal long-term growth is not company guidance |
| Shares | 798 million, constant; no buyback accretion | All | Sourced Q4 weighted-average diluted shares | Valuation-date option-by-option dilution was unavailable |
| Excess assets | 11,095 = 14,095 cash/investments − 3,000 operating minimum | All | Derived from FY2026 balance sheet | Besi’s incremental purchase price and fair value remain undisclosed |
| Acquisitions/dividends | No separate forecast lines | All | Required modeling treatment | Necessary future acquisitions would reduce owner cash if not captured in other reinvestment |
| Equity floor | Zero; not binding in any schedule | All | Derived | A more extensive denial order than W5 assumes could change this |

The debt evidence is in Applied’s [July 2026 Form 10-Q, Note 9, pp. 19–21 and liquidity discussion pp. 40–42](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm): $6.5bn senior notes, effective rates of 1.792%–5.879%, an undrawn $2bn five-year revolver, a commercial-paper program, and compliance with the disclosed facility covenants. The 364-day facility expired before the valuation date and is excluded from committed liquidity.

## Terminal economics and moat test

| ID | Terminal growth | Reinvestment rate | `g / reinvestment rate` | Incremental NOPAT / ΔIC | NOPAT / average IC | Terminal owner-cash margin | Comparison with `r` |
|---|---:|---:|---:|---:|---:|---:|---|
| W1 | 3.50% | 7.29% | 48.00% | 46.37% | 56.54% | 29.18% | Above 9.56% |
| W2 | 3.00% | 8.41% | 35.65% | 34.61% | 42.35% | 23.77% | Above 9.56% |
| W3 | 3.00% | 9.37% | 32.01% | 31.08% | 30.47% | 19.94% | Above 9.56% |
| W4 | 2.50% | 11.24% | 22.23% | 21.69% | 22.83% | 16.09% | Above 9.56% |
| W5 | 2.50% | 14.06% | 17.79% | 17.35% | 19.92% | 12.45% | Above 9.56% |

Reported, unnormalized ROIC was 46.22% in FY2025 and 59.45% in FY2026, so the terminal returns are below or near recent reported experience, but the historical measures benefit from tax items and unusual current utilization.

Returns above `r` are supported only by the Research-stage moats that persist beyond period 10:

- Semiconductor Systems’ **structural protected-IP portfolio and trade-secret process knowledge**, conditional on continued replenishment;
- AGS’s **structural proprietary installed-base service ecosystem**, while the installed base remains active and accessible.

The time-boxed tool-of-record switching cost is not used by itself to support perpetual excess returns; each qualification ends at the relevant node transition, second-source qualification, export substitution, or displacement. W4 and W5 retain lower terminal returns because only residual protected positions and permitted installed-base service remain. If those structural mechanisms erode as well, the terminal return assumptions are too high.

## Source register and evidence status

Sources were retrieved or rechecked November 14, 2026, 22:17–23:02 CST.

- **U.S. Department of the Treasury**, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 11/13/2026 row, 10-year column: 5.15%. **Sourced fact.**
- **Aswath Damodaran, NYU Stern**, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026”: 4.41%, trailing 12 months with adjusted payout. **Sourced fact.**
- **Applied Materials**, [FY2026 fourth-quarter and full-year results, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm), pp. 5–15: FY2026 statements, balance sheet, cash flow, segment results, shares, Q1 guidance, and reconciliations. **Sourced facts; model calculations derived.**
- **Applied Materials**, [Q4 FY2026 prepared remarks](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6), pp. 2–7: category growth, customer forecasts, capacity, Q4 run rate, Q1 guidance, tax, and AGS. **Sourced facts and management forward statements.**
- **Applied Materials**, [Form 10-Q for July 26, 2026](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm), Note 9 pp. 19–21, Note 12 p. 26, segment note pp. 28–31, liquidity pp. 40–42, and risk factors pp. 47–58: debt, facilities, tax, segments, export and refinancing risks. **Sourced facts.**
- **Applied Materials**, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm), statements pp. 47–52 and segment Note 15 pp. 80–83; together with FY2021–FY2024 filed annual statements: historical margins and reinvestment ratios. **Sourced facts and derived ratios.**
- **Applied Materials**, [2026 Investor Breakfast announcement](https://ir.appliedmaterials.com/node/29776/pdf), 2030 target paragraphs: approximately 54% gross margin, 40% operating margin, more than two WFE share points, and AGS above $12bn. **Management target, not sourced fact about future achievement.**
- **Applied Materials**, [EPIC Center announcement](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-unveils-5-billion-epic-center-silicon-valley/), “Purpose-Built to Accelerate Innovation”: approximately $5bn planned investment. **Management commitment; return remains a judgment.**
- **U.S. Bureau of Industry and Security**, [Applied Materials settlement documents](https://www.bis.gov/media/documents/2026.02.11-amat-settlement-documents-combined.pdf), pp. 2, 15–17, 33–35: 56 violations, July 2027/2028 audit reports, and suspended denial order. **Sourced regulatory facts.**
- **TSMC**, [Q3 2026 earnings-call transcript](https://investor.tsmc.com/schinese/encrypt/files/encrypt_file/reports/2026-10/eba4fac72873bf546b669bd2b5d973df5c93215d/TSMC%203Q26%20Transcript.pdf), capital-expenditure discussion: customer investment and tool availability. **Sourced customer evidence.**
- **Lam Research**, [FY2026 Annual Report](https://www.sec.gov/Archives/edgar/data/707549/000114036126037568/ef20082688_ars.pdf), pp. 5–7; **Tokyo Electron**, [Integrated Report 2026](https://www.tel.com/ir/library/ar/g4alje00000000pq-att/ir2026_all_en.pdf), pp. 19–20: rival products and process-of-record activity. **Sourced competitor evidence.**
- **NAURA Technology**, [2025 Annual Report](https://static.cninfo.com.cn/finalpage/2026-04-18/1225122918.PDF), pp. 10–11 and operating review; **Piotech**, [2025 Annual Report](https://static.cninfo.com.cn/finalpage/2026-04-28/1225222226.PDF), pp. 10, 44–51, 146: Chinese equipment growth and product qualification. **Sourced issuer evidence.**

No analyst target, consensus estimate, market quote, desired valuation, or reverse DCF entered an outcome, probability, or forecast assumption.

## Limitations and unresolved matters

- FY2026 figures are unaudited because the FY2026 Form 10-K was not filed by the valuation date.
- Applied does not disclose system shipments, ASPs, service attachment, renewal cohorts, or category profit. Segment growth therefore combines volume, price, and mix as an explicit judgment.
- The consideration for increasing the Besi stake to approximately 20% is undisclosed. The model includes the reported $11,095 million of excess financial assets without a speculative deduction. Cash exchanged for another investment need not destroy asset value, but any premium, transaction cost, or impairment would reduce equity value by that amount divided by 798 million shares.
- Operating cash is held at $3,000 million rather than scaled with revenue. A larger permanent liquidity requirement would reduce excess assets and raise operating invested capital.
- The zero-net-borrowing values retain opening debt and related interest but set every forecast borrowing flow, including terminal borrowing, to zero.
- None of the schedules generates an owner funding shortfall. If one arose, it would be funded at `r` without increasing the share count, as required.

No outcome or probability changed from Weigh, so there is no change log; this stage establishes the first per-share values.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **W1** | **Co-innovation leadership** | **28%** | **$379.54** |
| **W2** | **Durable incumbency** | **47%** | **$231.06** |
| **W3** | **China localization** | **16%** | **$144.35** |
| **W4** | **Global displacement** | **7%** | **$109.53** |
| **W5** | **Compliance exclusion** | **2%** | **$79.58** |
|  | **Probability-weighted scenario value** | **100%** | **$247.22** |