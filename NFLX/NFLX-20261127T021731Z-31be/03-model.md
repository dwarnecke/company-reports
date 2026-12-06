# Netflix, Inc. (NFLX) — Model stage

**Constants — `r = 0.0485` Treasury nominal 10-year par yield (4.85%, November 25, 2026, U.S. Treasury) `+ 0.0441` implied U.S. equity premium (4.41%, trailing-12-month adjusted payout, November 1, 2026, Damodaran) `= 0.0926` exactly; valuation date = November 26, 2026; diluted shares = 4,195.127 million; excess assets = $4,667.953 million; debt share `L = 0.3647004102687812507306320759`; units = USD millions except per-share values and rates.** [U.S. Treasury daily curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

All annual periods end November 26, beginning with November 26, 2027. Cash flow is paid at each period end. Calculations use decimal arithmetic and repeated-multiplication discount factors in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/NFLX/NFLX-20261127T021731Z-31be/workings/03-model-dcf.ps1>).

## Model construction

Netflix reports one operating segment, so revenue is forecast by its four disclosed geographic revenue categories. Each geography’s modeled growth combines memberships, price/plan mix and advertising; Netflix does not disclose enough information to model those components independently.

Period 1 contains:

- The final 35 days of 2026, using management’s Q4 revenue guidance and Q3 geographic mix.
- The first 330 days of scenario-specific 2027 revenue.
- A period-specific cost structure rather than the Q4 margin alone. Q4 includes seasonal cost timing and restructuring charges and represents only a small part of period 1 [M2, pp. 1–2].

SBC remains an operating expense and is never added back. Interest is charged on opening debt. Interest income on excess cash is removed.

“Other reinvestment” consists of cash content spending plus the change in net non-current operating assets. Content assets and content liabilities roll separately:

- Content additions = cash content spending + increase in content liabilities.
- Ending content assets = opening content assets + additions − content amortization.

Working-capital investment includes the change in minimum operating cash plus other current assets less accounts payable, accrued liabilities and deferred revenue. Owner cash flow therefore equals:

`normalized net income + total D&A − capex − working-capital investment − other reinvestment + net borrowing`

Operating leases are operating assets and liabilities because lease expense is included in operating costs. Netflix’s multiemployer pension contributions are also treated as operating expenses; no separately material financing liability is disclosed [M3, lease note; M4, employee-benefit-plan note].

## O1 — Core Compounds

Period 1 begins above management’s 2026 margin guidance because it is predominantly a 2027 period, the disclosed Q4 restructuring charge does not recur, and content, marketing and overhead grow more slowly than revenue. Margin subsequently rises through operating leverage, but content amortization remains the largest cost.

**Value:** explicit owner cash flow PV $121,655.819 million + terminal-value PV $186,696.778 million + excess assets $4,667.953 million = **$313,020.550 million**, or **$74.62 per share**. Unfloored and floored values are identical.

**Terminal economics:** `r = 9.26%`; normalized 2025 ROIC benchmark = 33.74%; `R = 18.00%`; `g = 3.50%`; period-11 reinvestment = 19.44% of NOPAT.

### Revenue and income schedule — O1

SBC is a memorandum amount already included in expenses.

| P | UCAN | EMEA | LATAM | APAC | Revenue | Op. margin | EBIT | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23,895 | 17,967 | 7,074 | 6,905 | 55,840 | 32.8% | 18,316 | 742 | 2,988 | 14,586 | 614 |
| 2 | 25,687 | 19,584 | 7,781 | 7,664 | 60,717 | 33.6% | 20,401 | 796 | 3,431 | 16,174 | 668 |
| 3 | 27,485 | 21,249 | 8,521 | 8,469 | 65,723 | 34.3% | 22,543 | 844 | 3,906 | 17,793 | 723 |
| 4 | 29,271 | 22,949 | 9,287 | 9,316 | 70,823 | 35.0% | 24,788 | 893 | 4,421 | 19,474 | 779 |
| 5 | 31,028 | 24,555 | 10,030 | 10,154 | 75,768 | 35.7% | 27,049 | 941 | 4,961 | 21,148 | 833 |
| 6 | 32,734 | 26,152 | 10,783 | 11,017 | 80,686 | 36.2% | 29,208 | 988 | 5,362 | 22,858 | 888 |
| 7 | 34,371 | 27,721 | 11,537 | 11,899 | 85,528 | 36.6% | 31,303 | 1,030 | 5,752 | 24,521 | 941 |
| 8 | 35,917 | 29,245 | 12,287 | 12,791 | 90,241 | 36.8% | 33,209 | 1,078 | 6,105 | 26,026 | 993 |
| 9 | 37,354 | 30,708 | 13,025 | 13,686 | 94,773 | 36.9% | 34,971 | 1,121 | 6,432 | 27,419 | 1,043 |
| 10 | 38,662 | 32,089 | 13,676 | 14,508 | 98,934 | 37.2% | 36,804 | 1,163 | 6,772 | 28,869 | 1,088 |

Period-10 revenue growth is approximately 4.4%, within one percentage point of terminal growth.

### Cash flow and operating balance sheet — O1

| P | Minimum cash | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Operating assets | Operating liabilities | Debt | Equity | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,792 | 19,432 | 1,061 | (67) | 21,280 | 1,036 | 12,781 | 57,300 | 15,708 | 15,169 | 26,424 | 0 |
| 2 | 3,036 | 20,947 | 1,123 | 20 | 22,278 | 902 | 14,602 | 60,897 | 16,831 | 16,071 | 27,995 | 0 |
| 3 | 3,286 | 22,477 | 1,183 | 70 | 23,812 | 944 | 16,150 | 64,603 | 17,949 | 17,015 | 29,639 | 0 |
| 4 | 3,541 | 24,009 | 1,239 | 63 | 25,197 | 908 | 17,892 | 68,267 | 19,122 | 17,923 | 31,221 | 0 |
| 5 | 3,788 | 25,458 | 1,288 | 43 | 26,588 | 898 | 19,584 | 71,835 | 20,230 | 18,821 | 32,785 | 0 |
| 6 | 4,034 | 26,949 | 1,331 | 32 | 27,788 | 803 | 21,459 | 75,271 | 21,462 | 19,624 | 34,184 | 0 |
| 7 | 4,276 | 28,395 | 1,368 | 107 | 29,407 | 907 | 22,941 | 78,789 | 22,494 | 20,531 | 35,764 | 0 |
| 8 | 4,512 | 29,780 | 1,399 | 13 | 30,626 | 824 | 24,591 | 82,197 | 23,643 | 21,355 | 37,199 | 0 |
| 9 | 4,739 | 31,180 | 1,422 | — | 31,927 | 791 | 26,041 | 85,553 | 24,830 | 22,146 | 38,577 | 0 |
| 10 | 4,947 | 32,450 | 1,484 | (115) | 32,970 | 689 | 27,669 | 88,532 | 25,921 | 22,834 | 39,777 | 0 |

## O2 — Ad Flywheel

This outcome initially carries higher advertising sales, technology and content costs. Its eventual margin advantage comes from more revenue per unit of premium viewing inventory, wider distribution of fixed ad technology and lower marketing intensity. It does not assume YouTube’s economics; Netflix remains a professionally produced, closed-content service.

**Value:** explicit owner cash flow PV $131,612.873 million + terminal-value PV $266,204.318 million + excess assets $4,667.953 million = **$402,485.144 million**, or **$95.94 per share**. Unfloored and floored values are identical.

**Terminal economics:** `r = 9.26%`; normalized 2025 ROIC benchmark = 33.74%; `R = 20.00%`; `g = 4.00%`; period-11 reinvestment = 20.00% of NOPAT.

### Revenue and income schedule — O2

| P | UCAN | EMEA | LATAM | APAC | Revenue | Op. margin | EBIT | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24,296 | 18,413 | 7,246 | 7,072 | 57,027 | 32.2% | 18,363 | 742 | 2,996 | 14,625 | 627 |
| 2 | 26,968 | 20,807 | 8,261 | 8,132 | 64,168 | 33.2% | 21,304 | 827 | 3,583 | 16,893 | 706 |
| 3 | 29,665 | 23,303 | 9,335 | 9,271 | 71,574 | 34.4% | 24,622 | 914 | 4,267 | 19,440 | 787 |
| 4 | 32,335 | 25,867 | 10,455 | 10,476 | 79,133 | 35.4% | 28,013 | 1,011 | 4,995 | 22,006 | 870 |
| 5 | 34,922 | 28,453 | 11,605 | 11,733 | 86,713 | 36.5% | 31,650 | 1,113 | 5,802 | 24,735 | 954 |
| 6 | 37,366 | 31,014 | 12,765 | 13,024 | 94,170 | 37.5% | 35,314 | 1,225 | 6,477 | 27,612 | 1,036 |
| 7 | 39,608 | 33,495 | 13,914 | 14,326 | 101,344 | 38.3% | 38,815 | 1,339 | 7,120 | 30,355 | 1,115 |
| 8 | 41,787 | 35,840 | 15,028 | 15,616 | 108,270 | 38.9% | 42,117 | 1,463 | 7,724 | 32,930 | 1,191 |
| 9 | 43,876 | 37,990 | 16,079 | 16,787 | 114,733 | 39.5% | 45,319 | 1,589 | 8,309 | 35,422 | 1,262 |
| 10 | 45,850 | 39,890 | 16,964 | 17,794 | 120,498 | 40.0% | 48,199 | 1,719 | 8,831 | 37,649 | 1,325 |

Period-10 revenue growth is approximately 5.0%, about one percentage point above terminal growth.

### Cash flow and operating balance sheet — O2

| P | Minimum cash | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Operating assets | Operating liabilities | Debt | Equity | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,851 | 19,589 | 1,198 | 137 | 22,706 | 1,624 | 11,797 | 59,244 | 16,042 | 15,756 | 27,447 | 0 |
| 2 | 3,208 | 21,721 | 1,348 | 155 | 24,763 | 1,657 | 14,006 | 65,734 | 17,986 | 17,414 | 30,334 | 0 |
| 3 | 3,579 | 23,870 | 1,467 | 220 | 27,255 | 1,850 | 16,217 | 72,668 | 19,848 | 19,263 | 33,557 | 0 |
| 4 | 3,957 | 25,995 | 1,583 | 145 | 29,579 | 1,937 | 18,632 | 79,997 | 21,864 | 21,201 | 36,931 | 0 |
| 5 | 4,336 | 28,052 | 1,691 | 218 | 31,972 | 2,126 | 21,033 | 87,659 | 23,699 | 23,326 | 40,634 | 0 |
| 6 | 4,708 | 29,993 | 1,789 | 120 | 34,062 | 2,180 | 23,814 | 95,581 | 25,642 | 25,507 | 44,432 | 0 |
| 7 | 5,067 | 31,771 | 1,875 | 199 | 36,144 | 2,351 | 26,260 | 103,677 | 27,292 | 27,858 | 48,527 | 0 |
| 8 | 5,413 | 33,510 | 1,949 | 84 | 38,094 | 2,413 | 28,726 | 112,051 | 29,049 | 30,271 | 52,731 | 0 |
| 9 | 5,737 | 35,166 | 1,950 | 173 | 39,802 | 2,465 | 31,127 | 120,200 | 30,439 | 32,736 | 57,026 | 0 |
| 10 | 6,025 | 36,571 | 1,928 | 154 | 41,202 | 2,448 | 33,385 | 128,442 | 31,968 | 35,184 | 61,290 | 0 |

## O3 — Attention Ceiling

The cost-and-scale moat survives, but revenue growth is increasingly international and price-led rather than engagement-led. Content savings are limited because Netflix must retain broad utility value; the modest mid-period margin gain fades as competition and mature-market saturation offset scale.

**Value:** explicit owner cash flow PV $94,318.323 million + terminal-value PV $99,810.430 million + excess assets $4,667.953 million = **$198,796.706 million**, or **$47.39 per share**. Unfloored and floored values are identical.

**Terminal economics:** `r = 9.26%`; normalized 2025 ROIC benchmark = 33.74%; `R = 14.00%`; `g = 2.50%`; period-11 reinvestment = 17.86% of NOPAT.

### Revenue and income schedule — O3

| P | UCAN | EMEA | LATAM | APAC | Revenue | Op. margin | EBIT | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23,092 | 17,373 | 6,787 | 6,626 | 53,878 | 31.5% | 16,972 | 742 | 2,759 | 13,471 | 593 |
| 2 | 24,016 | 18,329 | 7,194 | 7,090 | 56,629 | 32.1% | 18,178 | 783 | 3,044 | 14,350 | 623 |
| 3 | 24,857 | 19,245 | 7,589 | 7,551 | 59,242 | 32.5% | 19,254 | 822 | 3,318 | 15,114 | 652 |
| 4 | 25,652 | 20,111 | 7,969 | 8,004 | 61,736 | 32.8% | 20,249 | 857 | 3,588 | 15,805 | 679 |
| 5 | 26,422 | 20,916 | 8,327 | 8,444 | 64,109 | 32.9% | 21,092 | 889 | 3,839 | 16,365 | 705 |
| 6 | 27,161 | 21,669 | 8,661 | 8,866 | 66,357 | 32.9% | 21,831 | 922 | 3,973 | 16,937 | 730 |
| 7 | 27,840 | 22,384 | 8,981 | 9,265 | 68,471 | 32.5% | 22,253 | 951 | 4,047 | 17,255 | 753 |
| 8 | 28,481 | 23,055 | 9,286 | 9,654 | 70,477 | 32.2% | 22,694 | 977 | 4,126 | 17,591 | 775 |
| 9 | 29,079 | 23,678 | 9,584 | 10,021 | 72,361 | 31.7% | 22,939 | 1,000 | 4,168 | 17,770 | 796 |
| 10 | 29,661 | 24,270 | 9,871 | 10,372 | 74,173 | 31.5% | 23,365 | 1,018 | 4,246 | 18,101 | 816 |

Period-10 revenue growth is approximately 2.5%, equal to terminal growth.

### Cash flow and operating balance sheet — O3

| P | Minimum cash | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Operating assets | Operating liabilities | Debt | Equity | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,694 | 19,288 | 970 | (121) | 20,606 | 790 | 12,095 | 56,073 | 15,156 | 14,922 | 25,994 | 0 |
| 2 | 2,831 | 20,160 | 991 | 20 | 21,145 | 728 | 13,083 | 58,672 | 15,760 | 15,650 | 27,262 | 0 |
| 3 | 2,962 | 21,031 | 1,007 | 11 | 21,849 | 669 | 13,948 | 61,057 | 16,309 | 16,320 | 28,428 | 0 |
| 4 | 3,087 | 21,855 | 1,019 | 2 | 22,494 | 606 | 14,750 | 63,343 | 16,934 | 16,925 | 29,483 | 0 |
| 5 | 3,205 | 22,630 | 1,026 | 59 | 23,267 | 627 | 15,272 | 65,586 | 17,457 | 17,553 | 30,576 | 0 |
| 6 | 3,318 | 23,424 | 1,029 | (11) | 23,925 | 554 | 15,972 | 67,651 | 18,003 | 18,107 | 31,541 | 0 |
| 7 | 3,424 | 24,239 | 1,027 | (18) | 24,595 | 498 | 16,387 | 69,521 | 18,508 | 18,605 | 32,409 | 0 |
| 8 | 3,524 | 25,019 | 1,022 | (25) | 25,226 | 439 | 16,826 | 71,197 | 18,979 | 19,044 | 33,174 | 0 |
| 9 | 3,618 | 25,833 | 1,013 | (31) | 25,808 | 349 | 17,163 | 72,589 | 19,415 | 19,393 | 33,781 | 0 |
| 10 | 3,709 | 26,554 | 1,038 | 38 | 26,440 | 351 | 17,489 | 74,037 | 19,901 | 19,744 | 34,393 | 0 |

## O4 — Moat Erosion

Revenue contracts initially as engagement and pricing weaken. Content spending is cut below amortization, releasing cash but shrinking the content asset. Spending must later be rebuilt to prevent further deterioration, while marketing, technology and overhead remain elevated relative to revenue. The cost-and-scale moat is absent in the terminal period, so `R = r`.

**Value:** explicit owner cash flow PV $68,012.671 million + terminal-value PV $45,817.320 million + excess assets $4,667.953 million = **$118,497.944 million**, or **$28.25 per share**. Unfloored and floored values are identical.

**Terminal economics:** `r = R = 9.26%`; normalized 2025 ROIC benchmark = 33.74%; `g = 1.50%`; period-11 reinvestment = 16.20% of NOPAT.

### Revenue and income schedule — O4

| P | UCAN | EMEA | LATAM | APAC | Revenue | Op. margin | EBIT | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21,889 | 16,482 | 6,442 | 6,292 | 51,105 | 30.0% | 15,331 | 919 | 2,450 | 11,963 | 562 |
| 2 | 21,232 | 16,153 | 6,377 | 6,292 | 50,054 | 27.0% | 13,515 | 929 | 2,203 | 10,383 | 551 |
| 3 | 20,808 | 15,991 | 6,377 | 6,323 | 49,500 | 24.6% | 12,177 | 868 | 2,036 | 9,273 | 544 |
| 4 | 20,600 | 15,991 | 6,409 | 6,387 | 49,387 | 22.5% | 11,112 | 771 | 1,913 | 8,428 | 543 |
| 5 | 20,600 | 16,071 | 6,473 | 6,482 | 49,626 | 21.5% | 10,670 | 666 | 1,901 | 8,103 | 546 |
| 6 | 20,703 | 16,232 | 6,570 | 6,599 | 50,104 | 21.0% | 10,522 | 573 | 1,890 | 8,058 | 551 |
| 7 | 20,868 | 16,427 | 6,682 | 6,731 | 50,708 | 21.0% | 10,649 | 501 | 1,928 | 8,220 | 558 |
| 8 | 21,077 | 16,657 | 6,802 | 6,879 | 51,415 | 22.0% | 11,311 | 452 | 2,063 | 8,796 | 566 |
| 9 | 21,288 | 16,906 | 6,938 | 7,051 | 52,184 | 22.6% | 11,794 | 434 | 2,158 | 9,201 | 574 |
| 10 | 21,501 | 17,160 | 7,077 | 7,227 | 52,965 | 23.0% | 12,182 | 435 | 2,232 | 9,515 | 583 |

Period-10 revenue growth is approximately 1.5%, equal to terminal growth.

### Cash flow and operating balance sheet — O4

Negative net borrowing represents debt repayment under the fixed debt-share rule.

| P | Minimum cash | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Operating assets | Operating liabilities | Debt | Equity | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,811 | 18,807 | 767 | 22 | 18,440 | 154 | 11,695 | 54,657 | 15,485 | 14,286 | 24,886 | 0 |
| 2 | 2,753 | 18,921 | 701 | (134) | 15,802 | (931) | 12,005 | 52,238 | 15,617 | 13,356 | 23,265 | 0 |
| 3 | 2,722 | 19,206 | 643 | (116) | 14,592 | (1,490) | 11,869 | 48,424 | 15,889 | 11,865 | 20,669 | 0 |
| 4 | 2,716 | 19,656 | 593 | (3) | 14,607 | (1,626) | 11,261 | 43,978 | 15,902 | 10,239 | 17,836 | 0 |
| 5 | 2,729 | 20,248 | 546 | 56 | 15,756 | (1,419) | 10,575 | 39,867 | 15,682 | 8,820 | 15,365 | 0 |
| 6 | 2,756 | 20,693 | 551 | 64 | 17,032 | (1,111) | 9,994 | 36,621 | 15,482 | 7,709 | 13,430 | 0 |
| 7 | 2,789 | 20,942 | 558 | 69 | 18,262 | (749) | 9,524 | 34,399 | 15,314 | 6,960 | 12,125 | 0 |
| 8 | 2,828 | 20,977 | 591 | 73 | 19,553 | (277) | 9,278 | 33,494 | 15,167 | 6,684 | 11,643 | 0 |
| 9 | 2,870 | 21,291 | 626 | 77 | 20,633 | 16 | 9,172 | 33,556 | 15,185 | 6,700 | 11,671 | 0 |
| 10 | 2,913 | 21,610 | 636 | 132 | 21,471 | 229 | 9,116 | 34,094 | 15,095 | 6,929 | 12,070 | 0 |

## O5 — Funding Break

This is valued as a liquidation-style common recovery rather than a going concern.

| Recovery item | Book amount or base | Recovery assumption | Recovery |
|---|---:|---:|---:|
| Post-maturity cash and investments | 7,222.953 | 100% | 7,222.953 |
| Trade receivables | 2,060.374 | 85% | 1,751.318 |
| Other current operating assets | 2,939.010 | 40% | 1,175.604 |
| Content assets | 34,605.477 | 25% | 8,651.369 |
| PP&E | 2,560.619 | 50% | 1,280.310 |
| Other non-current assets | 8,293.521 | 30% | 2,488.056 |
| **Gross recovery assets** |  |  | **22,569.610** |
| Restructuring and realization costs |  | 10% of gross recovery | **(2,256.961)** |
| Adjusted debt |  |  | **(14,132.394)** |
| Recognized operating claims |  |  | **(14,263.307)** |
| **Unfloored common residual** |  |  | **(8,083.052)** |

Unfloored common value is **−$1.93 per share**; the equity floor produces **$0.00**. The recovery does not assign a claim for approximately $19.6 billion of off-balance-sheet content commitments because executory-contract treatment and rejection damages are unknowable. Including any such claim would reduce recovery further.

## Material assumptions

| Assumption | Value | Outcomes | Evidence and treatment |
|---|---|---|---|
| Discount rate | 9.26% for every explicit period and terminal value | All | Exact addition of Treasury’s 4.85% November 25 nominal 10-year par yield and Damodaran’s 4.41% November 1 adjusted-payout implied ERP [M1; M6]. |
| Period-1 bridge | 35/92 of guided Q4 2026 plus 330/365 of scenario 2027 | O1–O4 | Management guided Q4 revenue to $13.442bn; Q3 regional mix allocates the Q4 amount [M2, pp. 1–2; M3, regional revenue table]. |
| Post-balance-sheet debt payment | Cash and debt each reduced by $1.000bn | All | The 4.375% notes matured November 15, and the July issuance was intended to repay them. No later balance sheet is available [M3, Note 7; M7]. Ordinary post-September cash flows are not guessed. |
| Excess assets | $4,667.953m | All | Adjusted cash plus investments less minimum operating cash. Income on this balance is excluded from forecast income. |
| Minimum operating cash | 5.0% of revenue in O1–O3; 5.5% in O4 | O1–O4 | Judgment. It retains roughly three weeks of annual revenue as global operating liquidity; O4 requires a larger buffer. Growth in the balance is included in working capital. |
| Share count | 4,195.127m, constant | All | Q3 2026 diluted weighted-average shares [M3, statement of operations]. No share issuance offsets owner shortfalls; SBC is expensed. |
| Debt share `L` | 36.470041% | O1–O4 | Adjusted debt divided by invested capital after removing excess assets. Each period’s base-case borrowing is `L × net investment`; negative investment repays debt. |
| O1 geographic revenue entry path | FY2027 UCAN 8%, EMEA 10%, LATAM 12%, APAC 13%; period-10 consolidated growth about 4.4%; `g=3.5%` | O1 | Judgment translating improved churn, pricing, international growth and continued ad contribution, with gradual saturation [M2; M3]. |
| O2 geographic revenue entry path | FY2027 UCAN 10%, EMEA 13%, LATAM 15%, APAC 16%; period-10 growth about 5.0%; `g=4.0%` | O2 | Judgment requiring successful ad-market expansion and platform reinforcement. The disclosed ad-product delay prevents a higher probability, not the modeled middle case [M2]. Alphabet is the platform comparable [M8]. |
| O3 geographic revenue entry path | FY2027 UCAN 4%, EMEA 6%, LATAM 7%, APAC 8%; period-10 growth about 2.5%; `g=2.5%` | O3 | Judgment reflecting weak viewing growth and mature UCAN while preserving international membership and pricing contribution [M2; M5]. |
| O4 geographic revenue entry path | FY2027 UCAN −2%, EMEA flat, LATAM 1%, APAC 2%; an initial contraction followed by period-10 growth near 1.5%; `g=1.5%` | O4 | Judgment translating moat failure into churn, weaker price acceptance and later nominal stabilization. |
| Operating cost baseline | TTM ratios: content amortization 35.25%, other cost of revenue 14.07%, marketing 7.27%, technology 7.82%, G&A 4.29% | O1–O4 | Derived from FY2025 plus 9M 2026 less 9M 2025 [M3; M4]. |
| O1 cost path | Period-1 to period-10: content amortization 34.0%→32.0%; other COR 14.0%→13.8%; marketing 7.1%→6.5%; technology 8.0%→7.0%; G&A 4.1%→3.5% | O1 | Judgment consistent with management’s policy of growing spending below revenue, but retaining content and technology intensity [M9]. |
| O2 cost path | Content amortization 33.5%→29.5%; other COR 14.2%→14.0%; marketing 7.5%→6.0%; technology 8.5%→7.0%; G&A 4.1%→3.5% | O2 | Advertising initially requires sales and technology spending; later fixed-platform leverage and monetization lower cost ratios. Disney and YouTube demonstrate both the opportunity and competition [M8; M10]. |
| O3 cost path | Period-1 and period-10 margin both 31.5%, with a temporary peak of 32.9% | O3 | Content and technology savings are offset by competition and the need to preserve utility value. This broadly holds management’s 2026 margin rather than extrapolating Q3 timing benefits [M2]. |
| O4 cost path | Margin falls from 30.0% to a 21.0% trough and recovers to 23.0% | O4 | Content amortization remains sticky after cash spending is cut; marketing and overhead deleverage. Recovery assumes stabilization, not restoration of the moat. |
| Cash content spending | O1 37.0%→33.0% of revenue; O2 38.0%→34.0%; O3 37.5%→35.5%; O4 36.0%, falling to 30.0% before rebuilding to 40.5% | O1–O4 | TTM cash content spending was approximately 40.3% of revenue and 1.14 times content amortization. Management described approximately 1.1 times as its near-term relationship [M3; M9]. |
| Capex and non-content D&A | Capex fades from 1.9%→1.5% O1, 2.1%→1.6% O2, 1.8%→1.4% O3 and 1.5%→1.2% O4. Other D&A is 0.8%, or 0.85% in O2. | O1–O4 | TTM capex was 1.88% and other D&A 0.79% of revenue. O2 includes additional platform and infrastructure investment [M3]. |
| Operating-balance-sheet ratios | Other current assets generally normalize from 9.5%–9.8% toward 8%–9% of revenue; content liabilities decline toward roughly 10%; AP approximately 1.7%; accrued liabilities roughly 6%; deferred revenue 3.5% | O1–O3 | Starting ratios come from September 2026. Other current assets contain Brazil deposits and derivatives, so the forecast normalizes rather than perpetuates the full reported ratio [M3, balance sheet and Note 6]. O4 carries higher liquidity and liability ratios. |
| SBC | 1.1% of revenue, expensed and not added back | O1–O4 | TTM SBC was about 1.09% of revenue [M3; M4]. Constant shares follow the required model convention. |
| Taxes | 17.0% in period 1, fading to 19.0% by period 5 and thereafter | O1–O4 | Netflix reported a 13.7% effective rate in 2025, 17% in 9M 2026 and a 21% federal statutory rate. Cash income taxes in 2025 were approximately 17.5% of pretax income. The terminal assumption retains recurring R&D, foreign-income and SBC benefits without perpetuating the lowest historical rate [M3; M4, Note 11]. |
| Debt interest | 5.25% in O1–O3; 6.50% in O4 | O1–O4 | The 5.25% rate matches Netflix’s newest long-dated issuance and approximates normalized current interest cost. O4 adds refinancing stress [M3, Note 7; M7]. Interest is charged on opening debt and debt is assumed refinanced. |
| Terminal return on new capital | O1 18%; O2 20%; O3 14%; O4 `R=r=9.26%` | O1–O4 | Netflix’s normalized 2025 ROIC is 33.74%, derived using normalized EBIT, a 19% tax rate and average invested capital excluding excess cash. O1–O3 apply substantial haircuts. O2 also requires the advertiser-viewer platform mechanism demonstrated qualitatively by YouTube [M8]. O4 has no period-10 moat, so `R=r`. |
| O5 recovery | Cash 100%, receivables 85%, other current assets 40%, content 25%, PP&E 50%, other non-current assets 30%; realization cost 10% | O5 | Judgmental middle liquidation case. Content is specialized and its realizable value depends on rights, popularity and contractual transferability. Recognized debt and operating claims are taken at face amount [M3]. |

## Primary-source register

All sources were retrieved on November 26, 2026.

- **M1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates,” 2026 table, November 25 row, 10-year column.** [Source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **M2 — U.S. SEC, Netflix, Inc., Q3 2026 Shareholder Letter, Exhibit 99.1, accession 0001065280-26-000290.** Results and guidance pp. 1–2; strategy, advertising, pricing and engagement pp. 2–7. [Source](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm)
- **M3 — U.S. SEC, Netflix, Inc., Form 10-Q for September 30, 2026, accession 0001065280-26-000291.** Statements pp. 3–6; content Note 5; debt Note 7; commitments Note 9; tax Note 11; segment Note 12; MD&A. [Source](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm)
- **M4 — U.S. SEC, Netflix, Inc., 2025 Form 10-K, accession 0001065280-26-000034.** MD&A pp. 20–28; statements pp. 39–43; cash, debt, tax, employee benefits and segment notes. [Source](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm)
- **M5 — Nielsen, August 2026 Gauge release, Gauge and distributor-share sections.** Used only to support the attention constraint, not as a financial forecast. [Source](https://www.nielsen.com/news-center/2026/tv-viewing-cools-off-in-nielsens-august-gauge-reports-as-sports-take-a-breather-and-school-resumes/)
- **M6 — Aswath Damodaran, Damodaran Online, “Equity Risk Premiums,” November 1, 2026 update.** Trailing-12-month adjusted-payout implied premium of 4.41%. [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- **M7 — U.S. SEC, Netflix, Inc., 2026 Form 424B5.** New 5.25% notes and intended repayment of November 2026 notes. [Source](https://www.sec.gov/Archives/edgar/data/1065280/000119312526310568/d171956d424b5.htm)
- **M8 — Alphabet Investor Relations, “2026 Q3 Earnings Call,” YouTube section.** Creator-viewer-advertiser flywheel, connected-TV advertising and complementary subscriptions. [Source](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/)
- **M9 — Netflix Investor Relations, CFO presentation at Morgan Stanley Technology, Media & Telecom Conference, March 4, 2026.** Content cash spending, amortization relationship and spending-below-revenue framework. [Source](https://s22.q4cdn.com/959853165/files/doc_events/2026/Mar/04/Netflix-Inc-_Company-Conference-Presentation_2026-03-04_English.pdf)
- **M10 — The Walt Disney Company, “Scaling Viewer-First Premium Advertising on Disney+,” June 4, 2026.** Proprietary streaming advertising formats and measurement. [Source](https://thewaltdisneycompany.com/news/viewer-first-premium-advertising/)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 37.2% | Content amortization and overhead grow more slowly than global subscription, pricing and incremental ad revenue; no assumption that advertising becomes a separate platform. | Structural cost-and-scale moat from research | 18.00% | Netflix normalized 2025 ROIC of 33.74%, heavily haircut for maturity and competition |
| O2 | 40.0% | Advertising raises monetization per unit of premium inventory after absorbing sales, technology and measurement costs. | Existing cost/scale moat plus new outcome-dependent strategic advertising-platform moat | 20.00% | Netflix normalized ROIC; Alphabet/YouTube as qualitative hybrid-platform benchmark, not a copied margin |
| O3 | 31.5% | Scale offsets mature-market attention limits, but continuing content, technology and marketing intensity prevents sustained margin expansion. | Structural cost-and-scale moat only; no stronger customer captivity | 14.00% | Netflix normalized ROIC, with a larger maturity and attention haircut |
| O4 | 23.0% | Stabilized revenue and rebuilt content spending after severe deleveraging; no recovery to historical competitive strength. | None | 9.26% | None; `R=r` |

## Sensitivities

Per-share values. Rate sensitivities change `r` only; O4 continues to set `R=r`. “Without new borrowing” holds existing debt for refinancing but sets explicit and terminal new borrowing to zero. “Pre-fade” holds margin, capex, D&A and working-capital ratios at period 5 from periods 6–10.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $90.66 | $63.33 | $70.39 | $72.45 |
| O2 | $120.08 | $79.58 | $89.47 | $89.59 |
| O3 | $55.30 | $41.50 | $45.16 | $48.57 |
| O4 | $31.56 | $25.61 | $27.93 | $27.41 |
| O5 | $0.00 | $0.00 | $0.00 | Not applicable |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core Compounds | 0.45 | $74.62 |
| O2 | Ad Flywheel | 0.15 | $95.94 |
| O3 | Attention Ceiling | 0.25 | $47.39 |
| O4 | Moat Erosion | 0.10 | $28.25 |
| O5 | Funding Break | 0.05 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$62.64** |