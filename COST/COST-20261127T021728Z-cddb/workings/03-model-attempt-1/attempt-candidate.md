# COST model — valuation date November 26, 2026

**Constants — `r = 9.2600% = 4.8500%` nominal 10-year Treasury on November 25, 2026 ([U.S. Treasury daily par curve, November 25 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.4100%` trailing-12-month adjusted-payout U.S. ERP on November 1, 2026 ([Damodaran ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 26, 2026; diluted shares `443.603349 million`; excess assets `$1 million`; `L = 25.1854%`; units are USD millions except per-share amounts.**

The share count is the September 29 basic count of 443.129349 million plus fiscal 2026 treasury-method dilution of 0.474 million `[D]`. Excess assets equal `$21,301 cash and investments − $13,300 declared special dividend − $8,000 minimum operating cash = $1` `[D/J]`. Debt for `L` is `$6,162` carrying-value notes plus `$1,413` finance-lease liabilities. Invested capital is `$7,575 debt + $35,803 equity − $13,301 excess cash = $30,077`; therefore `L = 7,575 / 30,077` `[D]`. [Costco FY2026 Form 10-K, cover, pp. 37–41 and Notes 4–5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm); [Costco special-dividend release, paragraph 1](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Declares-30-Special-Cash-Dividend-and-Reauthorizes-Stock-Repurchase-Program/default.aspx), retrieved November 26, 2026.

`[S]` denotes sourced, `[D]` derived, and `[J]` judgment. P1–P10 end each November 26 from 2027 through 2036. Cash is discounted at each period end. Common discount factors are `0.915248, 0.837679, 0.766684, 0.701706, 0.642235, 0.587804, 0.537987, 0.492391, 0.450660, 0.412466`, built by repeated multiplication in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/COST/COST-20261127T021728Z-cddb/workings/03-model-dcf.ps1).

“Residual” growth below is existing-unit sales, pricing, frequency, membership-fee and mix growth after removing the footprint assumption. Merchandise gross profit and fees are percentages of total revenue. Negative working-capital investment is a cash source. SBC remains an expense inside SG&A and is never added back.

## O1 — Flywheel Extension

This outcome values at **$406.15 per share**, unfloored and floored. International and digital-member cohorts reproduce mature-club economics; footprint expansion and existing-unit growth both remain productive. Period-10 growth is approximately 4.1%, within one point of terminal `g = 3.50%`.

### Revenue schedule

| P | Footprint | US residual | US revenue | Canada residual | Canada revenue | Intl residual | Intl revenue | Total revenue |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.50% | 6.93% | 243,278 | 6.93% | 44,889 | 8.80% | 48,164 | 336,331 |
| 2 | 3.50% | 4.35% | 262,740 | 4.83% | 48,704 | 6.28% | 52,981 | 364,426 |
| 3 | 3.25% | 4.12% | 282,446 | 4.60% | 52,601 | 6.05% | 58,014 | 393,061 |
| 4 | 3.00% | 3.88% | 302,217 | 4.37% | 56,546 | 5.83% | 63,235 | 421,998 |
| 5 | 2.75% | 3.65% | 321,861 | 4.14% | 60,504 | 5.60% | 68,610 | 450,975 |
| 6 | 2.50% | 3.41% | 341,173 | 3.90% | 64,437 | 4.88% | 73,756 | 479,366 |
| 7 | 2.25% | 3.18% | 359,937 | 3.67% | 68,303 | 4.16% | 78,550 | 506,791 |
| 8 | 2.00% | 2.94% | 377,934 | 3.43% | 72,060 | 3.92% | 83,263 | 533,257 |
| 9 | 1.75% | 2.70% | 394,941 | 3.19% | 75,663 | 3.44% | 87,634 | 558,238 |
| 10 | 1.50% | 2.46% | 410,739 | 2.71% | 78,878 | 2.96% | 91,578 | 581,195 |

### Income and owner-cash-flow schedule

| P | Merch. GP | Fees | SG&A | Op. margin | EBIT | SBC | Cash income | Interest | Tax | Net income | D&A | Capex | WC investment | Other | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.88% | 1.96% | 8.98% | 3.86% | 12,982 | 1,026 | 320 | 265 | 3,259 | 9,778 | 3,027 | 7,668 | -2,009 | 0 | 663 | 7,809 | 7,147 |
| 2 | 10.89% | 1.97% | 8.96% | 3.90% | 14,213 | 1,111 | 320 | 391 | 3,535 | 10,606 | 3,389 | 8,382 | -1,771 | 0 | 811 | 8,196 | 6,865 |
| 3 | 10.90% | 1.98% | 8.94% | 3.94% | 15,487 | 1,199 | 320 | 475 | 3,833 | 11,499 | 3,773 | 8,962 | -1,840 | 0 | 843 | 8,994 | 6,895 |
| 4 | 10.91% | 1.99% | 8.92% | 3.98% | 16,796 | 1,287 | 320 | 519 | 4,149 | 12,447 | 4,178 | 9,495 | -1,897 | 0 | 861 | 9,888 | 6,939 |
| 5 | 10.92% | 2.00% | 8.90% | 4.02% | 18,129 | 1,375 | 320 | 565 | 4,471 | 13,413 | 4,600 | 9,921 | -1,940 | 0 | 852 | 10,884 | 6,990 |
| 6 | 10.93% | 2.01% | 8.89% | 4.05% | 19,414 | 1,462 | 320 | 609 | 4,781 | 14,344 | 5,033 | 10,163 | -1,947 | 0 | 802 | 11,963 | 7,032 |
| 7 | 10.94% | 2.02% | 8.88% | 4.08% | 20,677 | 1,546 | 320 | 651 | 5,086 | 15,259 | 5,473 | 10,288 | -1,930 | 0 | 726 | 13,102 | 7,048 |
| 8 | 10.95% | 2.03% | 8.88% | 4.10% | 21,864 | 1,626 | 320 | 690 | 5,374 | 16,121 | 5,866 | 10,345 | -1,912 | 0 | 646 | 14,200 | 6,992 |
| 9 | 10.95% | 2.03% | 8.88% | 4.10% | 22,888 | 1,703 | 320 | 723 | 5,621 | 16,863 | 6,252 | 10,327 | -1,861 | 0 | 558 | 15,207 | 6,853 |
| 10 | 10.95% | 2.03% | 8.88% | 4.10% | 23,829 | 1,773 | 320 | 753 | 5,849 | 17,547 | 6,626 | 10,345 | -1,890 | 0 | 461 | 16,179 | 6,673 |

### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | Equity | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 83,818 | 50,826 | 8,238 | 24,754 | 0 |
| 2 | 91,597 | 55,145 | 9,049 | 27,403 | 0 |
| 3 | 99,601 | 59,556 | 9,893 | 30,152 | 0 |
| 4 | 107,736 | 64,025 | 10,754 | 32,957 | 0 |
| 5 | 115,851 | 68,512 | 11,606 | 35,734 | 0 |
| 6 | 123,684 | 72,921 | 12,407 | 38,356 | 0 |
| 7 | 131,075 | 77,194 | 13,133 | 40,747 | 0 |
| 8 | 138,005 | 81,332 | 13,780 | 42,893 | 0 |
| 9 | 144,354 | 85,254 | 14,338 | 44,762 | 0 |
| 10 | 150,117 | 88,992 | 14,798 | 46,326 | 0 |

P11 revenue is `$601,537`; NOPAT `$18,497`; normalized net income to common `$18,155`; net investment `$3,597`; borrowing `$906`; and owner cash flow `$15,464`. With `R = 18.00%`, `g/R = 19.44%` of P11 NOPAT. Terminal value is `$268,468`, whose present value is `$110,734`. Adding `$69,435` of forecast-period PV and `$1` excess asset produces equity value of `$180,169`, or **$406.15 per share**. Terminal value supplies 61.46% of equity value.

## O2 — Durable Maturity

This outcome values at **$322.42 per share**, unfloored and floored. The installed membership, scale and site network remain productive, but footprint growth slows and savings continue to be returned through price investment. P10 consolidated revenue growth is approximately 3.5%, close to `g = 3.25%`.

### Revenue schedule

| P | Footprint | US residual | US revenue | Canada residual | Canada revenue | Intl residual | Intl revenue | Total revenue |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.25% | 5.73% | 239,973 | 5.81% | 44,312 | 7.06% | 47,276 | 331,560 |
| 2 | 3.00% | 3.11% | 254,851 | 3.40% | 47,192 | 4.37% | 50,821 | 352,864 |
| 3 | 2.75% | 2.97% | 269,632 | 3.26% | 50,071 | 4.23% | 54,430 | 374,132 |
| 4 | 2.50% | 2.83% | 284,192 | 3.12% | 52,925 | 4.10% | 58,076 | 395,193 |
| 5 | 2.25% | 2.69% | 298,402 | 2.98% | 55,730 | 3.96% | 61,735 | 415,867 |
| 6 | 2.00% | 2.65% | 312,427 | 2.94% | 58,516 | 3.82% | 65,377 | 436,320 |
| 7 | 1.80% | 2.55% | 326,174 | 2.85% | 61,266 | 3.63% | 68,973 | 456,413 |
| 8 | 1.60% | 2.46% | 339,547 | 2.76% | 63,962 | 3.35% | 72,422 | 475,931 |
| 9 | 1.50% | 2.27% | 352,449 | 2.46% | 66,521 | 2.86% | 75,608 | 494,579 |
| 10 | 1.50% | 1.97% | 364,785 | 1.97% | 68,849 | 2.17% | 78,406 | 512,040 |

### Income and owner-cash-flow schedule

| P | Merch. GP | Fees | SG&A | Op. margin | EBIT | SBC | Cash income | Interest | Tax | Net income | D&A | Capex | WC investment | Other | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.87% | 1.95% | 8.99% | 3.83% | 12,699 | 1,011 | 320 | 265 | 3,188 | 9,565 | 2,984 | 7,560 | -1,520 | 0 | 770 | 7,279 | 6,662 |
| 2 | 10.87% | 1.95% | 8.98% | 3.84% | 13,550 | 1,076 | 320 | 396 | 3,368 | 10,105 | 3,282 | 7,939 | -1,240 | 0 | 861 | 7,548 | 6,323 |
| 3 | 10.87% | 1.95% | 8.98% | 3.84% | 14,367 | 1,141 | 320 | 483 | 3,551 | 10,653 | 3,592 | 8,156 | -1,251 | 0 | 834 | 8,174 | 6,267 |
| 4 | 10.87% | 1.95% | 8.99% | 3.83% | 15,136 | 1,205 | 320 | 527 | 3,732 | 11,197 | 3,912 | 8,299 | -1,253 | 0 | 789 | 8,852 | 6,212 |
| 5 | 10.87% | 1.95% | 9.00% | 3.82% | 15,886 | 1,268 | 320 | 569 | 3,909 | 11,728 | 4,242 | 8,401 | -1,244 | 0 | 734 | 9,548 | 6,132 |
| 6 | 10.87% | 1.94% | 9.00% | 3.81% | 16,624 | 1,331 | 320 | 607 | 4,084 | 12,253 | 4,538 | 8,465 | -1,245 | 0 | 676 | 10,246 | 6,023 |
| 7 | 10.87% | 1.94% | 9.01% | 3.80% | 17,344 | 1,392 | 320 | 643 | 4,255 | 12,766 | 4,838 | 8,489 | -1,237 | 0 | 608 | 10,960 | 5,896 |
| 8 | 10.87% | 1.94% | 9.02% | 3.79% | 18,038 | 1,452 | 320 | 674 | 4,421 | 13,262 | 5,140 | 8,472 | -1,217 | 0 | 532 | 11,681 | 5,751 |
| 9 | 10.87% | 1.93% | 9.02% | 3.78% | 18,695 | 1,508 | 320 | 702 | 4,578 | 13,735 | 5,440 | 8,408 | -1,181 | 0 | 450 | 12,398 | 5,587 |
| 10 | 10.87% | 1.93% | 9.02% | 3.78% | 19,355 | 1,562 | 320 | 726 | 4,737 | 14,212 | 5,684 | 8,397 | -1,125 | 0 | 400 | 13,023 | 5,372 |

### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | Equity | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 83,314 | 49,939 | 8,345 | 25,030 | 0 |
| 2 | 90,157 | 53,184 | 9,205 | 27,768 | 0 |
| 3 | 96,894 | 56,427 | 10,040 | 30,428 | 0 |
| 4 | 103,423 | 59,642 | 10,829 | 32,952 | 0 |
| 5 | 109,675 | 62,804 | 11,563 | 35,308 | 0 |
| 6 | 115,664 | 65,937 | 12,239 | 37,489 | 0 |
| 7 | 121,332 | 69,019 | 12,847 | 39,466 | 0 |
| 8 | 126,611 | 72,018 | 13,379 | 41,214 | 0 |
| 9 | 131,428 | 74,889 | 13,829 | 42,710 | 0 |
| 10 | 135,911 | 77,635 | 14,229 | 44,047 | 0 |

P11 revenue is `$528,681`; NOPAT `$14,988`; net income to common `$14,668`; net investment `$3,479`; borrowing `$876`; and owner cash flow `$12,065`. With `R = 14.00%`, `g/R = 23.21%`. Terminal value is `$200,745`, whose PV is `$82,800`. Adding `$60,225` of forecast-period PV and `$1` excess asset produces equity value of `$143,026`, or **$322.42 per share**. Terminal value supplies 57.89% of equity value.

## O3 — Moat Erosion

This outcome values at **$128.79 per share**, unfloored and floored. Existing-unit growth turns negative, selected sites close, merchandise economics and fee contribution weaken, and supplier-funded working capital temporarily reverses. Revenue stabilizes late in the forecast; P10 growth is about 2.1%, close to `g = 2.50%`.

### Revenue schedule

| P | Footprint | US residual | US revenue | Canada residual | Canada revenue | Intl residual | Intl revenue | Total revenue |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.00% | 3.20% | 233,653 | 3.32% | 43,166 | 3.94% | 45,790 | 322,608 |
| 2 | 2.00% | 0.98% | 240,662 | 1.47% | 44,677 | 1.96% | 47,621 | 332,960 |
| 3 | 1.00% | 0.00% | 243,069 | 0.50% | 45,347 | 0.99% | 48,574 | 336,990 |
| 4 | 0.00% | -1.00% | 240,638 | -0.50% | 45,121 | 0.00% | 48,574 | 334,332 |
| 5 | -0.50% | -1.51% | 235,825 | -1.01% | 44,444 | -0.50% | 48,088 | 328,357 |
| 6 | -0.50% | -0.50% | 233,467 | 0.00% | 44,221 | 0.00% | 47,847 | 325,536 |
| 7 | 0.00% | 0.00% | 233,467 | 0.50% | 44,443 | 0.50% | 48,087 | 325,996 |
| 8 | 0.50% | 0.50% | 235,802 | 0.70% | 44,976 | 1.00% | 48,808 | 329,586 |
| 9 | 0.75% | 0.74% | 239,339 | 1.04% | 45,785 | 1.24% | 49,784 | 334,908 |
| 10 | 1.00% | 0.99% | 244,126 | 1.19% | 46,793 | 1.49% | 51,029 | 341,947 |

### Income and owner-cash-flow schedule

| P | Merch. GP | Fees | SG&A | Op. margin | EBIT | SBC | Cash income | Interest | Tax | Net income | D&A | Capex | WC investment | Other | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.80% | 1.94% | 9.04% | 3.70% | 11,937 | 984 | 320 | 303 | 2,988 | 8,965 | 2,903 | 7,501 | -301 | 0 | 1,082 | 5,751 | 5,264 |
| 2 | 10.70% | 1.90% | 9.10% | 3.50% | 11,654 | 1,016 | 320 | 476 | 2,874 | 8,623 | 3,097 | 7,492 | 471 | 0 | 1,226 | 4,982 | 4,174 |
| 3 | 10.55% | 1.85% | 9.30% | 3.10% | 10,447 | 1,028 | 320 | 618 | 2,537 | 7,612 | 3,269 | 7,245 | 818 | 0 | 1,207 | 4,025 | 3,086 |
| 4 | 10.35% | 1.80% | 9.45% | 2.70% | 9,027 | 1,020 | 320 | 749 | 2,150 | 6,449 | 3,410 | 7,021 | 1,457 | 0 | 1,276 | 2,658 | 1,865 |
| 5 | 10.20% | 1.75% | 9.45% | 2.50% | 8,209 | 1,001 | 320 | 835 | 1,924 | 5,771 | 3,513 | 6,731 | 1,066 | 0 | 1,079 | 2,566 | 1,648 |
| 6 | 10.15% | 1.70% | 9.40% | 2.45% | 7,976 | 993 | 320 | 908 | 1,847 | 5,541 | 3,613 | 6,348 | 434 | 0 | 798 | 3,171 | 1,864 |
| 7 | 10.15% | 1.67% | 9.37% | 2.45% | 7,987 | 994 | 320 | 961 | 1,836 | 5,509 | 3,716 | 6,031 | -17 | 0 | 579 | 3,790 | 2,039 |
| 8 | 10.20% | 1.66% | 9.36% | 2.50% | 8,240 | 1,005 | 320 | 1,000 | 1,890 | 5,669 | 3,823 | 5,603 | -398 | 0 | 348 | 4,636 | 2,283 |
| 9 | 10.25% | 1.65% | 9.35% | 2.55% | 8,540 | 1,021 | 320 | 1,024 | 1,959 | 5,877 | 3,918 | 5,191 | -672 | 0 | 151 | 5,428 | 2,446 |
| 10 | 10.30% | 1.65% | 9.35% | 2.60% | 8,891 | 1,043 | 320 | 1,034 | 2,044 | 6,132 | 4,035 | 4,958 | -724 | 0 | 50 | 5,983 | 2,468 |

### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | Equity | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 82,807 | 48,269 | 8,657 | 25,882 | 0 |
| 2 | 88,978 | 49,484 | 9,883 | 29,611 | 0 |
| 3 | 94,068 | 49,746 | 11,090 | 33,232 | 0 |
| 4 | 98,052 | 48,685 | 12,366 | 37,000 | 0 |
| 5 | 100,922 | 47,323 | 13,445 | 40,154 | 0 |
| 6 | 103,497 | 46,753 | 14,243 | 42,501 | 0 |
| 7 | 105,865 | 46,820 | 14,822 | 44,223 | 0 |
| 8 | 107,891 | 47,434 | 15,170 | 45,288 | 0 |
| 9 | 109,437 | 48,334 | 15,321 | 45,782 | 0 |
| 10 | 110,815 | 49,452 | 15,371 | 45,991 | 0 |

P11 revenue is `$350,496`; NOPAT `$6,835`; net income to common `$6,296`; net investment `$1,845`; borrowing `$465`; and owner cash flow `$4,916`. With no terminal moat, `R = r = 9.2600%`; `g/R = 27.00%`. Terminal value is `$72,722`, whose PV is `$29,995`. Adding `$27,135` of forecast-period PV and `$1` excess asset produces equity value of `$57,132`, or **$128.79 per share**. Terminal value supplies 52.50% of equity value.

## O4 — Franchise Shock

O4 is the weigh stage’s restructuring/default branch, so it is valued as common-share recovery rather than as a ten-period going concern. The smaller enterprise may survive, but this waterfall assumes the pre-restructuring common stock is cancelled if realizable assets do not cover claims.

| Recovery item | Filed amount | Recovery assumption `[J]` | Recovery |
|---|---:|---:|---:|
| Cash and investments after declared dividend | 8,001 | 100% | 8,001 |
| Receivables | 3,959 | 90% | 3,563 |
| Inventory | 19,324 | 65% | 12,561 |
| Other current assets | 1,998 | 25% | 500 |
| Property and equipment | 35,633 | 60% | 21,380 |
| Operating-lease ROU assets | 2,697 | 0% | 0 |
| Other long-term assets | 4,133 | 20% | 827 |
| Gross recovery |  |  | 46,831 |
| Administration, closures and disposition costs |  | 10% of gross recovery | (4,683) |
| Filed liabilities and claims | 53,242 | 100% | (53,242) |
| Common recovery, unfloored |  |  | **(11,095)** |
| Unfloored per share |  |  | **$(25.01)** |
| Floored per share |  |  | **$0.00** |

The haircuts are judgments, not observed bids. The principal counterevidence is Costco’s predominantly owned site base and currently strong cash generation; the outcome itself, however, requires a trust shock severe enough to force financial restructuring. [Costco FY2026 Form 10-K, balance sheet p. 39, properties p. 20 and Notes 4–5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm).

## Material assumptions

| Assumption | Value and outcomes | Evidence |
|---|---|---|
| Period-one construction | P1 is `75% FY2027 + 25% FY2028`, implemented as `FY2026 × (1 + FY27 growth) × (1 + 0.25 × FY28 growth)`. O1 FY27/FY28 rates are US 8.5%/8.0%, Canada 8.5%/8.0%, International 10.0%/9.5%; O2 7.5%/6.2%, 7.5%/6.5%, 8.5%/7.5%; O3 5.5%/3.0%, 5.5%/3.5%, 6.0%/4.0% `[J]`. | First-nine-week reported sales grew 12.8%, adjusted comparable sales 7.5%, and digital sales 20.5%; geographical adjusted comps were 8.1%, 4.3%, and 7.4% `[S]`. P1 is not a mechanical annualization because it includes nine months of FY2027 and three months of FY2028. [Costco October sales release, lines 35–73](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Reports-October-Sales-Results/default.aspx). |
| Revenue drivers after P1 | Footprint and residual existing-unit/member/price assumptions are shown explicitly in each revenue schedule `[J]`. O1 assumes international and newer-member productivity persists; O2 fades to ordinary footprint and comparable growth; O3 assumes member loss and closures before stabilization. | FY2026 revenue was `$219,823/$40,561/$42,770` by geography. Costco planned up to 33 fiscal 2027 openings and operated 945 warehouses by November 10 `[S]`. [Form 10-K, Note 11 pp. 62–64 and capital plans p. 29](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm); [special-dividend release, paragraph 3](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Declares-30-Special-Cash-Dividend-and-Reauthorizes-Stock-Repurchase-Program/default.aspx). |
| Margins | O1 operating margin rises from 3.86% to 4.10%; O2 moves from 3.83% to 3.78%; O3 falls from 3.70% to 2.45% before recovering to 2.60% `[J]`. Merchandise GP, fees and SG&A are separately shown so margin is not an unexplained plug. | Normalized FY2026 operating income is `$11,595.826`, after removing the estimated `$89.174` tariff-refund benefit; normalized operating margin is 3.825% `[D]`. Costco reported gross-margin mix pressure, one-basis-point underlying SG&A deleverage and deliberate member-price investment `[S]`. [Form 10-K, MD&A pp. 24–27](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). Costco has no separately disclosed R&D expense or formal multi-year cost-reduction plan. |
| SBC | 0.305% of revenue in every going-concern outcome; included in SG&A and never added back `[J/D]`. | FY2026 SBC was `$924`, or 0.3048% of total revenue `[S/D]`. [Form 10-K, cash-flow statement p. 41 and Note 7 p. 55](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Capex and D&A | O1 capex/revenue fades 2.28%→1.78% and D&A rises 0.90%→1.14%; O2 2.28%→1.64% and 0.90%→1.11%; O3 2.325%→1.45% and 0.90%→1.18% `[J]`. O3 P1 capex is `$7,501`, rather than assuming immediate cancellation of already-planned projects. | FY2026 capex was `$6,435`, D&A `$2,674`, and management intended approximately `$7,500` of fiscal 2027 capex for warehouses, systems and distribution facilities `[S]`. [Form 10-K, cash flows p. 41 and capital expenditure plans pp. 28–29](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Working capital | Inventory/AP ratios move from 6.35%/7.50% to 5.90%/7.70% in O1; 6.37%/7.45% to 6.20%/7.55% in O2; and 6.50%/7.35% through a 7.25%/6.75% stress point to 7.00%/6.85% in O3 `[J]`. Other current operating ratios remain at FY2026 levels. | FY2026 working-capital investment was a `$2,320` cash source. Costco attributed reduced inventory investment to faster turns and better supplier terms, but the improvement is not assumed unchanged `[S/D]`. [Form 10-K, MD&A pp. 28–29 and cash-flow statement p. 41](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Other reinvestment | Zero in O1–O3. Internally developed software remains inside capex; no separate acquisitions, purchased intangibles or capitalized R&D are forecast `[J]`. | Costco disclosed no material acquisition program; definite-lived intangibles were immaterial and technology spending is included in PP&E or operating expense `[S]`. [Form 10-K, Note 1 pp. 44–46](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Operating balance sheet | Receivables 1.31%, other current assets 0.66%, salaries 1.86%, rewards 1.00%, deferred fees 0.99%, other current operating liabilities 2.36%, operating-lease assets 0.89%, operating-lease liabilities 0.86%, other long-term assets 1.36%, and other long-term operating liabilities 0.54% of revenue `[D/J]`. PP&E rolls as opening PP&E plus capex less D&A. Equity is the balancing financing account. | Ratios derive from the August 30 balance sheet `[S/D]`. All 30 annual balance sheets balance exactly. [Form 10-K, balance sheet p. 39](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Tax | 25.00% in all going-concern periods `[J]`. No loss or tax-credit asset is separately consumed. | FY2026 effective tax was 24.7%, cash taxes were `$2,839` against `$12,251` pretax income, and the federal statutory rate was 21%; foreign-credit carryforwards are substantially offset by a valuation allowance `[S]`. [Form 10-K, Note 8 pp. 56–59](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Cash and interest income | Minimum operating cash is fixed at `$8,000` `[J]`, earning 4.00%, or `$320` annually. Excess cash income is removed. No undisclosed August–November cash generation is added. | Latest cash and investments were `$21,301`; the declared dividend commits `$13,300`. The 4.00% yield is below the November 25 three-month Treasury par yield of 4.34% `[S/J]`. [Treasury curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Costco dividend release](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Declares-30-Special-Cash-Dividend-and-Reauthorizes-Stock-Repurchase-Program/default.aspx). |
| Debt and borrowing | Opening financing debt is `$7,575`. Each period borrows `25.1854% × net investment`. O1/O2 interest rates are 3.50%, 4.75%, then 5.25%; O3 uses 4.00%, 5.50%, 6.25%, then 6.75% `[J]`. Interest is charged on opening debt. | `$2,250` principal matures in fiscal 2027; major existing notes carry 1.375%–3.0% coupons, requiring refinancing at materially higher current rates. Costco had `$2,118` of bank capacity and no year-end short-term borrowing `[S]`. [Form 10-K, Note 4 pp. 51–52](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Liability classification | Finance leases are financing debt. Operating leases, AP, supplier terms, accrued compensation, rewards, deferred fees, self-insurance, deferred taxes and other operating liabilities are operating. Costco has no separately material funded pension liability. | Finance leases had `$1,413` present value and separate interest; operating leases had `$2,606` present value and their costs are embedded in merchandise cost/SG&A `[S]`. [Form 10-K, Note 5 pp. 52–54](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Terminal growth | O1 3.50%, O2 3.25%, O3 2.50% `[J]`. | CBO’s September 2026 extended baseline has average nominal GDP growth of 3.8% over 2026–2056. Every terminal growth rate is below that benchmark. [CBO, “Projections of Deficits and Debt Under Alternative Scenarios,” summary](https://www.cbo.gov/publication/62758). |
| Terminal return `R` | O1 18.00%, O2 14.00%, O3 9.2600%=`r` `[J]`. Resulting P11 NOPAT reinvestment is 19.44%, 23.21%, and 27.00%. | O1/O2 retain research’s company-wide scale, membership and site moats. The January 2026 U.S. general-retail benchmark ROIC was 20.60%; both assumed returns are below it. O3 has no surviving moat, so `R=r`. [Damodaran, “Margin/ROIC by Sector,” Retail (General) row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html). |
| Historical ROIC | Normalized FY2026 ROIC is 29.49% `[D]`: `$8,732.601 normalized NOPAT / $29,612 average invested capital`. | Invested capital is `$29,147` in 2025 and `$30,077` in 2026 after retaining `$8,000` operating cash. This is a model definition, not a company-reported ROIC. |
| Currency | Forecasts are in reported USD. No separate FX gain or loss is forecast; geographical growth rates include an assumed neutral long-run translation effect `[J]`. | Costco reports in USD but has meaningful Canadian and international translation exposure. FY2026 currency increased sales and gross margin and also increased SG&A `[S]`. [Form 10-K, MD&A pp. 25–27](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| Share count | 443.603349 million, held constant; shortfalls would be funded at `r` without share issuance `[D/J]`. | September 29 basic shares were 443.129349 million; FY2026 diluted minus basic weighted-average shares were 0.474 million `[S/D]`. [Form 10-K, cover and income statement p. 37](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm). |
| O4 recovery | Asset haircuts and 10% administration cost as shown in the recovery schedule `[J]`. Existing liabilities are taken at 100% of book. | Costco discloses book values but not forced-sale values, site appraisals or creditor priorities. Recovery is therefore particularly uncertain. |
| Sensitivity construction | Rate sensitivities change only `r`; independently benchmarked O1/O2 `R` stays 18%/14%, while O3 `R` stays equal to the sensitized `r`. “No borrowing” sets all new borrowing, including P11 borrowing, to zero. “Pre-fade” holds P5 operating margin, capex, D&A, merchandise margin, fee and working-capital ratios through P10 and terminal. | `[J]`, implemented directly in the calculation script. |

## Limitations and evidence disagreements

- No fiscal 2027 first-quarter financial statements were available on November 26. P1 therefore uses nine-week sales, the warehouse plan and a fiscal-year bridge; it cannot incorporate a current margin or balance-sheet run rate.
- The `$8 billion` minimum cash balance is a judgment. The December payment and undisclosed August–November cash generation will make the first-quarter balance sheet materially different from the August balance sheet.
- Costco does not disclose warehouse-cohort returns, maintenance capex, cannibalization, Kirkland penetration, digital contribution margin or retention by acquisition channel. The distinctions among O1–O3 remain judgments constrained by observable segment growth and cost history.
- The operating-balance-sheet ratios outside inventory and AP are held constant because no outcome-specific evidence supports more detailed paths. Lease additions and deferred-tax movements may differ.
- O3 permits borrowing at `L` because the weigh outcome assumes financing remains available, but charges higher interest. The no-borrowing sensitivity shows the effect if lenders or management provide none.
- O4’s zero common recovery does not say the operating business disappears. It says that under the specified restructuring haircuts, the old common is out of the money. Owned real estate could produce a higher recovery; undisclosed environmental, lease, employee and legal claims could produce a lower one.
- Terminal value represents 61.46%, 57.89% and 52.50% of O1–O3 equity value. The `r`, `g`, margin and `R` assumptions therefore remain material even with ten explicit periods.
- No stock price, analyst target, consensus estimate or reverse DCF was used.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 4.10% | Merchandise GP 10.95%, fee contribution 2.03%, SG&A 8.88%; greater scale and fee mix offset wages, digital fulfillment and price investment. | Structural purchasing/distribution scale, membership captivity and productive site network extended geographically. | 18.00% versus `r=9.2600%`; FY2026 normalized ROIC 29.49% | Damodaran January 2026 U.S. Retail (General) ROIC 20.60% |
| O2 | 3.78% | Merchandise GP stays 10.87%; fees ease to 1.93%; SG&A rises to 9.02% as savings are returned to members and digital remains necessary overhead. | Existing structural scale, membership habit and site network; no new moat. | 14.00% versus `r=9.2600%`; FY2026 normalized ROIC 29.49% | Damodaran January 2026 U.S. Retail (General) ROIC 20.60%, haircut for maturity |
| O3 | 2.60% | Merchandise GP only partly recovers to 10.30%, fee contribution falls to 1.65%, and SG&A remains 9.35%. | None; physical scale remains but no longer protects excess economics. | 9.2600% | None; `R=r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $495.82 | $343.14 | $387.16 | $388.83 |
| O2 | $388.11 | $275.46 | $304.52 | $317.40 |
| O3 | $147.97 | $113.85 | $118.14 | $118.08 |
| O4 | N/A—recovery | N/A—recovery | N/A—recovery | N/A—recovery |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Flywheel Extension | 0.30 | $406.15 |
| O2 | Durable Maturity | 0.50 | $322.42 |
| O3 | Moat Erosion | 0.15 | $128.79 |
| O4 | Franchise Shock | 0.05 | $0.00 |
| PW | **Probability-weighted model value** | **1.00** | **$302.37** |