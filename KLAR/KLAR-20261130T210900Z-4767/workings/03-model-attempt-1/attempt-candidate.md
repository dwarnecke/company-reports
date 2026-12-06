**Constants** · `r = 0.0493 + 0.0441 = 0.0934` exactly. The U.S. Treasury nominal 10-year par yield is **4.93% on November 30, 2026** and Damodaran’s monthly U.S. implied equity risk premium, trailing 12 months with adjusted payout, is **4.41% on November 1, 2026**. Valuation date **November 30, 2026**. Diluted shares **384.045881 million NYSE ordinary shares**. Excess assets **$0**. `L = 868 / 3,462`, or **25.07221%** displayed, with the full decimal used in the model. Units are USD millions except per share, percentages and share counts. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026), [Aswath Damodaran, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Klarna Group plc, Q3 2026 interim statements, balance sheet and Notes 9 and 14–15](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

## Outcome schedules

P1 ends November 30, 2027, and each subsequent period ends November 30 through P10 in 2036. Cash is discounted at period end. Klarna has one reportable segment. The revenue breakdown below shows its four modeled sources, in order **transaction and service fees / loan interest / loan-sale and valuation gains / operating liquidity interest**. `ΔWC` includes net investment in loans, operating liquidity and the operating liabilities that fund them. Parentheses indicate a negative amount. The balance sheets reconcile at full precision. Display rounding may affect row sums. The PowerShell script prints each schedule, the terminal bridge and the sensitivities. Its two-period discount check passed. [Klarna Group plc, Q3 2026 interim statements, Notes 3 and 6–13](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), [03-model-owner-cash-flow.ps1](<C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261130T210900Z-4767/workings/03-model-owner-cash-flow.ps1>)

### A · Integrated Network · $25.64 per share

Fair Financing and repeat use lift the revenue yield as distribution expenses spread over more transactions. The gain in operating margin through P4 requires both better credit economics and productive merchant placement. After P4, partner bargaining, rewards and a higher funding burden give back part of that gain. Loan growth consumes owner cash in the first three periods.

| P | GMV / Fair Financing GMV | Revenue breakdown | Revenue | EBIT / margin | Interest / tax | Net income to common | D&A / capex | ΔWC | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 174,033 / 27,700 | 3,189 / 1,117 / 272 / 213 | 4,791 | 169 / 3.52% | 52 / 57 | 36 | 77 / 43 | 421 | 97 | (254) |
| 2 | 201,879 / 36,675 | 3,795 / 1,473 / 313 / 242 | 5,823 | 498 / 8.56% | 58 / 94 | 324 | 87 / 60 | 852 | 207 | (294) |
| 3 | 232,160 / 47,206 | 4,434 / 1,873 / 360 / 272 | 6,939 | 946 / 13.63% | 70 / 198 | 654 | 97 / 81 | 992 | 245 | (77) |
| 4 | 262,341 / 59,027 | 5,089 / 2,325 / 407 / 302 | 8,123 | 1,510 / 18.59% | 85 / 330 | 1,072 | 106 / 106 | 1,130 | 283 | 226 |
| 5 | 289,887 / 66,432 | 5,609 / 2,595 / 442 / 333 | 8,980 | 1,646 / 18.33% | 102 / 367 | 1,154 | 115 / 118 | 808 | 203 | 546 |
| 6 | 314,528 / 73,390 | 6,070 / 2,843 / 472 / 362 | 9,747 | 1,761 / 18.06% | 114 / 395 | 1,228 | 123 / 130 | 777 | 196 | 642 |
| 7 | 335,915 / 79,780 | 6,466 / 3,065 / 495 / 386 | 10,413 | 1,853 / 17.80% | 126 / 415 | 1,290 | 130 / 141 | 730 | 186 | 735 |
| 8 | 354,391 / 85,644 | 6,804 / 3,264 / 514 / 408 | 10,990 | 1,926 / 17.53% | 137 / 429 | 1,337 | 136 / 150 | 686 | 176 | 812 |
| 9 | 370,338 / 91,042 | 7,092 / 3,442 / 528 / 426 | 11,487 | 1,982 / 17.25% | 148 / 440 | 1,371 | 140 / 159 | 646 | 167 | 873 |
| 10 | 383,671 / 95,918 | 7,328 / 3,597 / 537 / 441 | 11,903 | 2,021 / 16.98% | 158 / 447 | 1,393 | 143 / 167 | 598 | 156 | 927 |

| P | Loans / liquidity / other assets | Total assets | Deposits / other operating liabilities | Financing debt / common equity | Closing WC |
|---:|---:|---:|---:|---:|---:|
| 1 | 12,009 / 7,527 / 2,833 | 22,369 | 15,282 / 3,221 | 965 / 2,670 | 2,875 |
| 2 | 14,086 / 8,270 / 3,167 | 25,523 | 16,952 / 3,880 | 1,172 / 3,288 | 3,727 |
| 3 | 16,531 / 9,168 / 3,541 | 29,240 | 18,978 / 4,597 | 1,416 / 4,019 | 4,719 |
| 4 | 19,232 / 10,119 / 3,948 | 33,299 | 21,153 / 5,350 | 1,700 / 4,865 | 5,848 |
| 5 | 21,662 / 11,141 / 4,265 | 37,068 | 23,522 / 5,939 | 1,903 / 5,473 | 6,657 |
| 6 | 23,990 / 12,077 / 4,552 | 40,619 | 25,755 / 6,473 | 2,099 / 6,060 | 7,433 |
| 7 | 26,184 / 12,920 / 4,806 | 43,910 | 27,834 / 6,945 | 2,285 / 6,615 | 8,164 |
| 8 | 28,264 / 13,687 / 5,030 | 46,980 | 29,790 / 7,359 | 2,461 / 7,140 | 8,850 |
| 9 | 30,252 / 14,394 / 5,229 | 49,875 | 31,654 / 7,724 | 2,628 / 7,638 | 9,495 |
| 10 | 32,132 / 15,039 / 5,403 | 52,574 | 33,419 / 8,037 | 2,783 / 8,104 | 10,093 |

### B · Checkout Services · $11.68 per share

Service attachment and merchant retention lift fee revenue. More long-duration credit is placed with external funders, and income from loans retained by Klarna grows more slowly. From P4 onward, servicing, rewards and partner costs absorb most of the benefit of a higher fee yield. The modeled deposit balance peaks in P5 as the business shifts toward services and requires less retained credit per dollar of GMV.

| P | GMV / Fair Financing GMV | Revenue breakdown | Revenue | EBIT / margin | Interest / tax | Net income to common | D&A / capex | ΔWC | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 168,533 / 25,742 | 3,103 / 978 / 271 / 206 | 4,559 | 143 / 3.14% | 54 / 55 | 11 | 73 / 41 | (129) | (40) | 132 |
| 2 | 187,915 / 29,315 | 3,558 / 1,102 / 313 / 225 | 5,198 | 301 / 5.80% | 52 / 62 | 164 | 76 / 50 | 309 | 71 | (48) |
| 3 | 206,706 / 32,866 | 3,983 / 1,206 / 358 / 243 | 5,789 | 497 / 8.59% | 56 / 94 | 324 | 77 / 60 | 280 | 66 | 127 |
| 4 | 224,276 / 36,333 | 4,396 / 1,301 / 404 / 258 | 6,359 | 722 / 11.35% | 60 / 147 | 492 | 76 / 70 | 265 | 65 | 298 |
| 5 | 239,527 / 38,324 | 4,707 / 1,362 / 427 / 275 | 6,771 | 765 / 11.30% | 64 / 157 | 521 | 80 / 76 | 418 | 104 | 211 |
| 6 | 253,180 / 40,002 | 4,988 / 1,410 / 447 / 291 | 7,137 | 804 / 11.26% | 71 / 176 | 534 | 83 / 81 | 417 | 104 | 223 |
| 7 | 265,333 / 41,392 | 5,240 / 1,448 / 464 / 305 | 7,458 | 837 / 11.22% | 77 / 182 | 554 | 86 / 86 | 414 | 104 | 244 |
| 8 | 275,946 / 42,496 | 5,464 / 1,476 / 478 / 317 | 7,735 | 865 / 11.19% | 84 / 188 | 571 | 88 / 90 | 406 | 103 | 265 |
| 9 | 285,880 / 43,454 | 5,675 / 1,497 / 491 / 329 | 7,992 | 891 / 11.15% | 90 / 192 | 586 | 89 / 95 | 410 | 104 | 274 |
| 10 | 295,028 / 44,254 | 5,871 / 1,513 / 502 / 339 | 8,225 | 915 / 11.13% | 97 / 196 | 599 | 90 / 99 | 411 | 105 | 285 |

| P | Loans / liquidity / other assets | Total assets | Deposits / other operating liabilities | Financing debt / common equity | Closing WC |
|---:|---:|---:|---:|---:|---:|
| 1 | 11,418 / 7,560 / 2,764 | 21,742 | 15,349 / 3,076 | 828 / 2,259 | 2,325 |
| 2 | 12,520 / 8,005 / 2,979 | 23,504 | 16,409 / 3,495 | 898 / 2,471 | 2,634 |
| 3 | 13,550 / 8,399 / 3,190 | 25,140 | 17,386 / 3,890 | 964 / 2,668 | 2,914 |
| 4 | 14,473 / 8,697 / 3,404 | 26,574 | 18,181 / 4,270 | 1,029 / 2,862 | 3,179 |
| 5 | 15,173 / 8,678 / 3,572 | 27,422 | 18,322 / 4,565 | 1,133 / 3,172 | 3,597 |
| 6 | 15,729 / 8,541 / 3,725 | 27,994 | 18,214 / 4,830 | 1,237 / 3,483 | 4,015 |
| 7 | 16,151 / 8,303 / 3,865 | 28,318 | 17,886 / 5,067 | 1,341 / 3,793 | 4,429 |
| 8 | 16,441 / 7,975 / 3,991 | 28,408 | 17,358 / 5,276 | 1,443 / 4,099 | 4,835 |
| 9 | 16,655 / 7,595 / 4,113 | 28,362 | 16,701 / 5,472 | 1,548 / 4,411 | 5,245 |
| 10 | 16,787 / 7,163 / 4,230 | 28,180 | 15,919 / 5,654 | 1,653 / 4,724 | 5,656 |

### C · Selective Credit · $13.09 per share

Seasoned repeat-user lending and a more selective allocation of capital improve margin through P4. Fee yield then falls as processors and merchants capture more of the economics. Higher interest yield on selected loans and smaller sales and overhead budgets preserve more contribution than in B.

| P | GMV / Fair Financing GMV | Revenue breakdown | Revenue | EBIT / margin | Interest / tax | Net income to common | D&A / capex | ΔWC | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 165,783 / 26,380 | 3,037 / 1,079 / 237 / 203 | 4,556 | 151 / 3.31% | 56 / 55 | 17 | 73 / 39 | 52 | 4 | 3 |
| 2 | 181,533 / 30,437 | 3,358 / 1,280 / 251 / 217 | 5,107 | 343 / 6.72% | 57 / 66 | 197 | 75 / 48 | 405 | 95 | (86) |
| 3 | 196,963 / 34,534 | 3,644 / 1,467 / 269 / 231 | 5,611 | 578 / 10.30% | 63 / 112 | 381 | 75 / 57 | 399 | 96 | 95 |
| 4 | 211,735 / 38,748 | 3,917 / 1,663 / 286 / 243 | 6,110 | 848 / 13.89% | 69 / 175 | 581 | 73 / 67 | 417 | 103 | 274 |
| 5 | 225,498 / 41,529 | 4,149 / 1,773 / 299 / 259 | 6,480 | 886 / 13.67% | 76 / 186 | 601 | 76 / 71 | 340 | 84 | 349 |
| 6 | 237,900 / 44,091 | 4,354 / 1,872 / 309 / 274 | 6,808 | 915 / 13.44% | 81 / 200 | 611 | 77 / 75 | 326 | 81 | 368 |
| 7 | 249,082 / 46,454 | 4,533 / 1,961 / 318 / 286 | 7,099 | 938 / 13.22% | 87 / 204 | 624 | 78 / 78 | 312 | 78 | 390 |
| 8 | 259,045 / 48,614 | 4,689 / 2,041 / 324 / 298 | 7,352 | 955 / 12.99% | 92 / 207 | 633 | 78 / 81 | 297 | 75 | 409 |
| 9 | 268,112 / 50,628 | 4,826 / 2,114 / 328 / 308 | 7,577 | 967 / 12.76% | 96 / 209 | 638 | 78 / 83 | 287 | 73 | 420 |
| 10 | 276,423 / 52,520 | 4,948 / 2,181 / 332 / 318 | 7,779 | 974 / 12.52% | 101 / 209 | 640 | 78 / 86 | 278 | 72 | 426 |

| P | Loans / liquidity / other assets | Total assets | Deposits / other operating liabilities | Financing debt / common equity | Closing WC |
|---:|---:|---:|---:|---:|---:|
| 1 | 11,427 / 7,345 / 2,735 | 21,507 | 14,943 / 3,068 | 872 / 2,393 | 2,506 |
| 2 | 12,557 / 7,692 / 2,893 | 23,142 | 15,833 / 3,435 | 967 / 2,676 | 2,911 |
| 3 | 13,714 / 8,055 / 3,046 | 24,814 | 16,777 / 3,781 | 1,063 / 2,962 | 3,310 |
| 4 | 14,885 / 8,392 / 3,205 | 26,482 | 17,691 / 4,124 | 1,166 / 3,270 | 3,727 |
| 5 | 15,948 / 8,706 / 3,328 | 27,982 | 18,576 / 4,404 | 1,250 / 3,521 | 4,067 |
| 6 | 16,935 / 8,953 / 3,437 | 29,325 | 19,340 / 4,658 | 1,331 / 3,764 | 4,393 |
| 7 | 17,854 / 9,145 / 3,533 | 30,532 | 20,003 / 4,890 | 1,409 / 3,998 | 4,705 |
| 8 | 18,704 / 9,287 / 3,617 | 31,608 | 20,571 / 5,099 | 1,485 / 4,222 | 5,003 |
| 9 | 19,509 / 9,393 / 3,692 | 32,595 | 21,074 / 5,291 | 1,558 / 4,441 | 5,289 |
| 10 | 20,278 / 9,472 / 3,761 | 33,511 | 21,526 / 5,469 | 1,629 / 4,655 | 5,567 |

### D · Payment Utility · $3.64 per share

Fee yield and Fair Financing mix decline. Klarna still improves EBIT by exiting lower-return origination and reducing growth spending. The capital guardrail delays much of the cash release from the contracting book. Late-period earnings improve enough to support a modest distribution, with a much thinner margin than in the other going concerns.

| P | GMV / Fair Financing GMV | Revenue breakdown | Revenue | EBIT / margin | Interest / tax | Net income to common | D&A / capex | ΔWC | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 158,908 / 23,114 | 2,910 / 922 / 198 / 194 | 4,225 | (27) / −0.65% | 61 / 51 | (162) | 68 / 32 | (334) | (93) | 116 |
| 2 | 165,265 / 23,027 | 3,024 / 933 / 183 / 198 | 4,338 | 20 / 0.45% | 54 / 52 | (110) | 61 / 33 | 19 | (2) | (104) |
| 3 | 168,900 / 22,576 | 3,057 / 912 / 171 / 198 | 4,338 | 90 / 2.06% | 54 / 52 | (40) | 52 / 34 | (8) | (6) | (20) |
| 4 | 169,745 / 21,727 | 3,038 / 875 / 156 / 195 | 4,265 | 155 / 3.64% | 54 / 51 | 27 | 43 / 34 | (34) | (11) | 59 |
| 5 | 169,745 / 21,360 | 3,019 / 859 / 153 / 195 | 4,226 | 175 / 4.14% | 53 / 51 | 48 | 41 / 35 | (40) | (12) | 83 |
| 6 | 171,442 / 21,202 | 3,029 / 852 / 151 / 197 | 4,229 | 196 / 4.64% | 52 / 51 | 70 | 40 / 35 | (26) | (8) | 93 |
| 7 | 174,186 / 21,164 | 3,057 / 850 / 150 / 200 | 4,257 | 219 / 5.14% | 52 / 51 | 93 | 39 / 36 | (19) | (5) | 109 |
| 8 | 177,669 / 21,202 | 3,097 / 851 / 149 / 204 | 4,302 | 242 / 5.63% | 51 / 52 | 117 | 39 / 37 | (15) | (4) | 128 |
| 9 | 181,578 / 21,275 | 3,144 / 853 / 149 / 209 | 4,355 | 267 / 6.13% | 51 / 52 | 141 | 38 / 38 | (13) | (3) | 151 |
| 10 | 185,573 / 21,341 | 3,192 / 855 / 148 / 213 | 4,409 | 292 / 6.62% | 51 / 56 | 162 | 37 / 40 | 60 | 15 | 116 |

| P | Loans / liquidity / other assets | Total assets | Deposits / other operating liabilities | Financing debt / common equity | Closing WC |
|---:|---:|---:|---:|---:|---:|
| 1 | 10,733 / 7,217 / 2,609 | 20,559 | 14,592 / 2,858 | 775 / 2,102 | 2,119 |
| 2 | 10,918 / 7,236 / 2,606 | 20,759 | 14,712 / 2,947 | 773 / 2,096 | 2,139 |
| 3 | 10,894 / 7,108 / 2,573 | 20,575 | 14,532 / 2,968 | 767 / 2,077 | 2,131 |
| 4 | 10,668 / 6,836 / 2,522 | 20,026 | 14,054 / 2,939 | 756 / 2,045 | 2,097 |
| 5 | 10,396 / 6,526 / 2,479 | 19,401 | 13,493 / 2,922 | 744 / 2,010 | 2,057 |
| 6 | 10,220 / 6,285 / 2,452 | 18,957 | 13,068 / 2,934 | 737 / 1,987 | 2,031 |
| 7 | 10,093 / 6,078 / 2,436 | 18,607 | 12,710 / 2,964 | 731 / 1,971 | 2,012 |
| 8 | 9,992 / 5,889 / 2,427 | 18,308 | 12,386 / 3,005 | 727 / 1,959 | 1,998 |
| 9 | 9,897 / 5,703 / 2,421 | 18,022 | 12,065 / 3,054 | 724 / 1,949 | 1,985 |
| 10 | 9,787 / 5,441 / 2,417 | 17,645 | 11,578 / 3,102 | 739 / 1,995 | 2,044 |

### E · Forced Restructuring · $0.00 per share

The P2 resolution assumes ordinary holders recover the residual after asset haircuts, costs and senior claims. Opening common book already sits below reported liabilities and non-controlling interests in the waterfall. The case uses opening carrying values as its reference exposure and assumes no interim distribution. The conditional litigation receipt goes into the estate at its modeled payment date. Both legal branches leave a creditor shortfall. The weighted, unfloored ordinary residual is **−$1.19 per share**. [Klarna Group plc, FY2025 Form 20-F, Item 3.D, resolution and funding risks](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna Group plc, Q3 2026 interim statements, balance sheet and Notes 6–13](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

| E waterfall | USDm |
|---|---:|
| Valuation-date common book proxy | 2,379.77 |
| Asset haircuts | (2,980.23) |
| Resolution and wind-down costs | (275.00) |
| Unfloored P2 residual | (875.45) |
| Present value of shortfall before litigation | (732.28) |
| Probability-weighted present value of estate litigation receipt | 274.99 |
| Unfloored equity value | (457.29) |
| Floored common recovery | 0.00 |

### Terminal and equity value bridges

`NOPAT11 = EBIT11 × (1 − 24%)`. `Investment11 = g / R × NOPAT11`, `borrowing11 = L × investment11`, and `owner cash flow11 = net income to common11 − investment11 + borrowing11`. Terminal value at P10 is owner cash flow11 divided by `r − g`. The base-case P10 working-capital ratio makes the forward change in capital, including capex less D&A, match that required investment. Historical operating ROIC on this capital definition was approximately **−6.34% in FY2025** and **0.62% LTM**. The latter uses FY2025 and September 2026 book capital as the average-capital proxy. The benchmarked returns on *new* terminal capital require a substantial improvement from both readings. [Klarna Group plc, FY2025 Form 20-F, F-5, F-7 and Notes 14 and 17](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna Group plc, Q3 2026 interim statements, pp. 3 and 5 and Notes 9 and 12](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

| ID | `g` | P11 EBIT / NOPAT | P11 interest / tax | P11 net income to common | P11 investment / borrowing | NOPAT reinvested | P11 owner cash flow | P10 terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.00% | 2,081.61 / 1,582.03 | 167.00 / 459.51 | 1,432.10 | 327.32 / 82.07 | 20.69% | 1,186.85 | 18,720.10 |
| B | 2.80% | 940.72 / 714.95 | 103.28 / 200.98 | 613.45 | 166.82 / 41.83 | 23.33% | 488.45 | 7,468.71 |
| C | 2.80% | 1,001.14 / 760.87 | 105.91 / 214.86 | 657.38 | 163.88 / 41.09 | 21.54% | 534.59 | 8,174.12 |
| D | 2.00% | 297.94 / 226.44 | 51.75 / 59.09 | 164.11 | 43.13 / 10.81 | 19.05% | 131.79 | 1,795.51 |

| ID | PV of P1–10 owner cash flows | PV of terminal value | PV of PriceRunner | Unfloored equity value | Unfloored / floored per share |
|---|---:|---:|---:|---:|---:|
| A | 1,907.39 | 7,665.09 | 274.99 | 9,847.47 | $25.6414 / $25.6414 |
| B | 1,152.00 | 3,058.12 | 274.99 | 4,485.11 | $11.6786 / $11.6786 |
| C | 1,405.65 | 3,346.96 | 274.99 | 5,027.59 | $13.0911 / $13.0911 |
| D | 388.92 | 735.19 | 274.99 | 1,399.09 | $3.6430 / $3.6430 |
| E | (732.28) resolution residual | — | 274.99 in estate | (457.29) | −$1.1907 / $0.0000 |

## Material assumptions and inputs

**Starting quarter, A–D.** The Q4 2026 guidance midpoints are $43,600 GMV, $1,057 revenue, $429 transaction contribution and $110 adjusted operating income. The model allocates revenue to $716 fees and services, $211 loan interest, $75 gains and $55 liquidity interest. The $75 judgment exceeds Q3’s $53, consistent with management’s expectation for higher Q4 net gains. The lower guided revenue yield and higher contribution versus Q3 require lower aggregate transaction costs. The model allocates $257 to processing, $218 to provisions and $153 to reported funding, including $13.02 of separately modeled financing interest. The implied $319 of adjusted operating costs is below Q3’s $350 and follows the guidance bridge. The $319 allocation to technology, sales, service and overhead is $108/$94/$49/$68. Judgments of $42 SBC, $24 D&A including $6 of lease depreciation, and $3 restructuring yield **$41 estimated reported EBIT**. Excluding that restructuring and moving financing interest below EBIT yields **$57.02 normalized EBIT**. The quarter has $9 estimated cash capex, $9.84 tax and $6 of non-controlling income in the opening-date bridge. [Klarna Group plc, Q3 2026 earnings release, pp. 6, 8–10 and 13](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm), [Klarna Group plc, Q3 2026 interim statements, Notes 12 and 15](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

**Valuation-date bridge, A–E.** P1 uses one third of estimated Q4 flow and eleven twelfths of FY2027 flow. The monthly allocation is a judgment given unpublished October and November balances and holiday seasonality. For the two months already elapsed, estimated common earnings were **$16.77**, and non-lease D&A exceeded cash capex by **$6.00**. I treated those amounts as **$22.77** of retained operating liquidity, without a shareholder distribution. Opening common book is therefore **$2,379.77**, operating WC **$2,453.77**, non-lease fixed and software assets **$341.00**, and liquidity **$6,354.77**. Other opening balances use the September closing amounts. The October device warehouse draw and corresponding pledged balances are unquantified. I treat matched draws and receivables as offsetting operating balances. The projected first-period balance sheets incorporate the growth of both books. [Klarna Group plc, Q3 2026 interim statements, pp. 5 and 8 and Note 19](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

**Operating and financing classifications, A–E.** September financing debt comprises $457 senior bonds, $177 subordinated debt, $100 commercial paper and the $134 financial-institution balance remaining after identifying credit-linked notes. The filing describes mixed bank arrangements and does not quantify the standalone and asset-backed portions of that $134. Treating it as financing is a judgment. Operating liabilities include $12,733 deposits, $569 warehouse debt and $218 credit-linked notes against loan exposure, $73 operating hedges, $1,491 trade liabilities, $58 leases and $335 other liabilities. Right-of-use assets and lease liabilities remain in operating balances. Lease cost is treated as cash occupancy expense, with non-lease D&A eligible for addback. Defined-contribution pensions remain in personnel costs. Subsidiary AT1 and other non-controlling claims are represented by **$231 NCI** on all going-concern balance sheets and **$23 annual non-controlling income** before arriving at net income to common. The $23 is a judgment anchored to $17 of 9M26 attribution and the new AT1 capital. Reported invested capital is $18,939 less operating liabilities, or $3,462, also equal to $868 financing debt plus $2,594 total equity. [Klarna Group plc, FY2025 Form 20-F, Note 2, employee benefits, and Note 14](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna Group plc, Q3 2026 interim statements, pp. 5–6 and Notes 8–13](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

**Liquidity, funding and owner cash, A–D.** All identified cash and treasury securities serve modeled operating liquidity. Consolidated liquidity includes mandatory and pledged balances, and distributable surplus at the parent remains unverified. Retained-liquidity income remains operating. The model refinances opening debt at **6.00% / 6.25% / 6.50% / 7.00%** in A/B/C/D respectively, charges interest on opening debt, and borrows `L × net investment`. Negative net investment triggers a pro rata repayment. The blended rates reflect the mix of short paper, floating senior debt and more expensive subordinated debt, with a higher refinancing cost as franchise strength falls. The largest modeled draw in a year is **$283 million** in A, against about $300 million of senior issuance in the first nine months of 2026. Forecast deposits are the balancing customer-funding requirement at the stated operating liquidity ratio, so success in raising them at modeled cost is a valuation dependency. No acquisitions or incremental non-capex reinvestment are assumed. SBC remains in operating cost, and shareholders fund negative owner cash flow with the fixed share count. [Klarna Group plc, FY2025 Form 20-F, Item 5.B, Notes currently outstanding](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna Group plc, Q3 2026 interim statements, Notes 4–5 and 9–12](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)

**Operating balance-sheet ratios and capital, A–D.** Opening WC is operating liquidity, net loans, other financial assets, trade receivables and other operating assets less operating liabilities. Non-lease fixed assets roll by capex less D&A. Goodwill of $659 and net deferred tax assets of $25 stay as book balances, with tax benefit recognized only through modeled cash taxes. Other operating assets, trade balances and derivative and lease balances scale with revenue. Portfolio and funding ratios move linearly from September anchors to the following P10 judgments. The portfolio durations and sale programs support a larger retained book in A and C and a lighter retained book in B and D. The model uses a **14.00% CET1 proxy floor**, above the supervisory comparison level of 13.53% including guidance. It scales September tangible common book capital, calibrated to the reported 17.96% CET1 ratio, by the retained loan balance and adds back book deductions to estimate the minimum common equity to hold. It binds only in D’s base case in P1–9, raising P4 working balances by **$434 million** over the unconstrained ratio. This is a cash-retention proxy. Entity-level risk weights, liquidity transfers and permissions would be needed for a regulatory capital forecast. [Klarna Group plc, FY2025 Form 20-F, Items 4.B and 5.B, Regulatory Capital Requirements](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna Group plc, Q3 2026 interim statements, Notes 4–13](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), [Finansinspektionen, Q3 2026 Swedish bank capital requirements, Klarna rows in charts 2 and 4](https://fi.se/contentassets/b231b6d9e83146ff9129812c2a997a16/svenska-bankers-kapitalkrav-kv3-2026.pdf)

| P10 balance driver | A | B | C | D |
|---|---:|---:|---:|---:|
| Retained short-product loans / own GMV | 4.50% | 4.40% | 4.60% | 4.40% |
| Retained Fair Financing loans / own GMV | 20.00% | 13.00% | 19.00% | 12.00% |
| Other operating financial assets / GMV | 0.35% | 0.40% | 0.30% | 0.20% |
| Warehouse and credit-linked operating funding / GMV | 0.63% | 0.60% | 0.65% | 0.55% |
| Operating liquidity / deposits | 45% | 45% | 44% | 47% |
| Net operating WC / revenue, derived to reconcile terminal investment | 84.79% | 68.76% | 71.57% | 46.36% |

**Growth and margin, A–D.** The FY2027 GMV starting rates use FY2026 guidance midpoint GMV of $150,000. P2–10 rates apply to the previous November-ending forecast. A holds its initial pace as recently enabled merchants ramp and card use compounds, then decelerates as those cohorts mature and finite contracts reprice. B gains from service attachment with less expansion of financed purchases. C grows more selectively as credit cohorts season and merchant fees become more competitive. D slows toward a standstill as riskier credit is cut and resumes modest nominal growth on the remaining network. P10 revenue growth is approximately **3.6% / 2.9% / 2.7% / 1.2%**, each within two percentage points of its `g`. The assumed terminal growth rates are below the roughly 4% nominal U.S. benchmark implied by the Fed’s longer-run real GDP and inflation medians. The U.S. bank application adds no benefit to the modeled funding rates pending evidence of approval and operating economics. [Klarna Group plc, Q3 2026 earnings release, pp. 3–10](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm), [Klarna Group plc, SEC correspondence, OnePay response to Comment 2](https://www.sec.gov/Archives/edgar/data/2003292/000162828025014476/filename1.htm), [Klarna Group plc, July 6 Form 6-K exhibit, U.S. charter application](https://www.sec.gov/Archives/edgar/data/2003292/000162828026047131/exhibit991ilcapplication.htm), [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)

| GMV growth input, % | FY2027 | P2–P4 | P5–P7 | P8–P10 |
|---|---:|---:|---:|---:|
| A | 16.0 | 16.0 / 15.0 / 13.0 | 10.5 / 8.5 / 6.8 | 5.5 / 4.5 / 3.6 |
| B | 12.0 | 11.5 / 10.0 / 8.5 | 6.8 / 5.7 / 4.8 | 4.0 / 3.6 / 3.2 |
| C | 10.0 | 9.5 / 8.5 / 7.5 | 6.5 / 5.5 / 4.7 | 4.0 / 3.5 / 3.1 |
| D | 5.0 | 4.0 / 2.2 / 0.5 | 0.0 / 1.0 / 1.6 | 2.0 / 2.2 / 2.2 |

The next table contains **FY2027 / P4 / P10** anchors in percent, with linear interpolation between them. P1 combines the FY2027 anchor with the Q4 stub. Transaction and service revenue captures merchant fees, interchange, subscriptions and advertising. Interest on each loan product uses that product’s GMV. A higher Fair Financing mix therefore raises the revenue yield in A and C as long as losses and funding stay within the modeled bands. Loan-sale gains and residual operating funding include the economics of recurring sales, with lower retained-loan intensity where sales are higher. The model uses historical processing, loan-loss and funding disclosures to anchor the rates. It uses judgment for product-level yields, as held-versus-sold vintage data are unavailable. Technology, sales, servicing and overhead start near the reported adjusted expense mix, with SBC separately expensed. Each annual margin follows from these drivers. A benefits most from scale, B relies more on fees, C on selective lending, and D requires substantial cost reductions to offset the lowest transaction margin. Cash capex starts near historical intensity. Non-lease D&A starts higher as existing intangibles amortize, then settles at levels supportable by ongoing software investment. [Klarna Group plc, FY2025 Form 20-F, F-5, F-8 and Notes 4 and 12](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna Group plc, Q3 2026 interim statements, cash-flow statement and Notes 7 and 12](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), [Klarna Group plc, Q3 2026 earnings release, pp. 6–8 and 13](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm)

| Driver, % | A | B | C | D |
|---|---:|---:|---:|---:|
| Fair Financing share of GMV | 16 / 22.5 / 25 | 15.3 / 16.2 / 15 | 16 / 18.3 / 19 | 14.5 / 12.8 / 11.5 |
| Transaction and service fees / GMV | 1.85 / 1.94 / 1.91 | 1.86 / 1.96 / 1.99 | 1.85 / 1.85 / 1.79 | 1.85 / 1.79 / 1.72 |
| Fair Financing interest / own GMV | 3.05 / 3.25 / 3.15 | 2.80 / 2.65 / 2.40 | 3.12 / 3.40 / 3.30 | 2.95 / 2.80 / 2.70 |
| Other loan interest / non-Fair GMV | 0.20 / 0.20 / 0.20 | 0.19 / 0.18 / 0.18 | 0.20 / 0.20 / 0.20 | 0.19 / 0.18 / 0.17 |
| Loan gains / GMV | 0.155 / 0.155 / 0.140 | 0.160 / 0.180 / 0.170 | 0.140 / 0.135 / 0.120 | 0.120 / 0.092 / 0.080 |
| Operating liquidity income / GMV | 0.122 / 0.115 / 0.115 | 0.122 / 0.115 / 0.115 | 0.122 / 0.115 / 0.115 | 0.122 / 0.115 / 0.115 |
| Processing / GMV | 0.680 / 0.655 / 0.655 | 0.680 / 0.680 / 0.680 | 0.680 / 0.670 / 0.675 | 0.690 / 0.695 / 0.685 |
| Provision / GMV | 0.560 / 0.560 / 0.555 | 0.550 / 0.520 / 0.505 | 0.570 / 0.555 / 0.560 | 0.600 / 0.585 / 0.545 |
| Operating funding / GMV | 0.425 / 0.420 / 0.435 | 0.410 / 0.375 / 0.370 | 0.425 / 0.400 / 0.405 | 0.440 / 0.430 / 0.410 |
| Technology and product / revenue | 10.1 / 8.3 / 8.7 | 10.2 / 9.5 / 9.2 | 10.0 / 8.4 / 8.3 | 10.1 / 8.0 / 7.0 |
| Sales and marketing / revenue | 9.1 / 7.5 / 8.1 | 9.3 / 8.7 / 8.9 | 8.9 / 7.6 / 7.5 | 8.8 / 6.6 / 6.0 |
| Customer service / revenue | 5.2 / 3.9 / 4.3 | 5.2 / 4.7 / 4.9 | 5.3 / 4.3 / 4.4 | 5.3 / 4.7 / 4.1 |
| Overhead including occupancy / revenue | 7.4 / 4.8 / 5.0 | 7.3 / 5.9 / 6.1 | 7.4 / 5.4 / 5.4 | 7.5 / 5.5 / 4.3 |
| SBC / revenue | 3.4 / 2.8 / 2.7 | 3.4 / 3.1 / 2.9 | 3.4 / 2.9 / 2.6 | 3.4 / 2.5 / 2.1 |
| Non-lease D&A / revenue | 1.6 / 1.3 / 1.2 | 1.6 / 1.2 / 1.1 | 1.6 / 1.2 / 1.0 | 1.6 / 1.0 / 0.85 |
| Cash capex / revenue | 0.9 / 1.3 / 1.4 | 0.9 / 1.1 / 1.2 | 0.85 / 1.1 / 1.1 | 0.75 / 0.8 / 0.9 |
| Net operating WC / revenue before capital guardrail | 60 / 72 / 84.79 | 51 / 50 / 68.76 | 55 / 61 / 71.57 | 49 / 39 / 46.36 |

**Taxes and historical ROIC, A–D.** Blended statutory tax is **24%**, informed by Sweden at 20.6%, the U.K. at 25% and U.S. federal tax at 21% before state tax, with profitable legal entities taxed even when consolidated earnings are weak. Cash taxes paid were $11/$15/$53 in FY2023/24/25 and $38 in 9M26. FY2024’s $12 expense and $15 cash tax on $33 pretax profit show that actual tax can exceed the blended rate. FY2025 and 9M26 incurred both cash taxes and reported expense despite consolidated pretax losses. The model applies the greater of 24% of pretax profit or **1.2% of revenue**, before carryforward use. September’s $59 loss-related deferred-tax component and FY2025’s $2.1 billion gross unrecognized losses, mainly Sweden and Germany, support some relief. Tax benefit budgets are **$40/$35/$35/$20** across A–D, capped at $12 a year and 35% of calculated tax above the jurisdiction floor. The D case uses only **$1.76**. The model assigns no additional value to unused or unrecognized losses. Historical FY2025 ROIC uses reported EBIT of −$230 plus a $35 financing-interest allocation on average invested capital of $3,075, with no assumed loss benefit. The LTM uses reported EBIT of −$21 plus a $49 allocation, taxed at 24%, on average-capital proxy $3,451.5. The two interest allocations are judgments based on the funding-cost breakdown. [Klarna Group plc, FY2025 Form 20-F, F-5, F-8 and Notes 14, 17 and 24](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Klarna Group plc, Q3 2026 interim statements, pp. 3, 5 and 8 and Notes 12 and 17](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), [Swedish Government business portal, corporate tax](https://verksamt.se/en/taxes-contributions/limited-companies), [HMRC, Corporation Tax rates](https://www.gov.uk/corporation-tax-rates/rates), [IRS, Form 1120 instructions, Schedule J](https://www.irs.gov/instructions/i1120)

**PriceRunner, A–E.** The material-recovery branch has a **0.60** conditional weight and a **$1,500** gross judgment or settlement in P4, below research’s approximately $1,900 equivalent of the court’s rounded principal and initial interest. The assumed Klarna retention is **55%** after sharing, with **20.6%** tax on its portion, giving **$655.05 net**. The **0.40** branch uses zero net cash. The expected discounted receipt is **$274.99** at `r`, included separately from recurring operating results. Amount, retention and timing are judgments given both parties’ appeals and unpublished sharing terms. Original award currencies are SEK, DKK and GBP. The gross reference uses research’s November 30 ECB cross-rates of $0.09699074/SEK, $0.14576643/DKK and $1.30482693/GBP, displayed rounded. [Stockholm Patent and Market Court, July 1 PriceRunner judgment summary, award paragraphs](https://www.domstol.se/nyheter/2026/07/google-ska-betala-skadestand-till-pricerunner/), [Klarna Group plc, Q2 2026 interim statements, Note 18](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), [Alphabet, Q3 2026 Form 10-Q, Commitments and Contingencies](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [ECB, November 30 exchange-rate table](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html)

**Resolution haircuts, E.** The P2 middle case uses an **18%** haircut on net loans, **70%** on software and other intangibles, **20%** on each of other financial assets and other operating assets, **1%** on liquidity, full write-downs of goodwill and deferred tax assets, and **$275** in resolution costs. Those judgments represent a forced sale following credit and funding stress. The loan haircut is a stress sale discount inclusive of deterioration and illiquidity. September loan carrying values already include recognized expected losses. The process starts with common book, so deposits, debt and NCI are already deducted. The loss estimates and timing are model judgments. [Klarna Group plc, Q3 2026 interim statements, pp. 5 and 13–24](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), [Klarna Group plc, FY2025 Form 20-F, Item 3.D, resolution risks](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm)

**Sensitivity conventions.** The rate tests use **8.34%** and **10.34%** for all present values and terminal denominators, with the benchmarked `R` fixed. The no-new-borrowing test refinances the existing $868 at opening principal and uses zero incremental net borrowing. The pre-fade test holds P4 margin, capex/revenue, D&A/revenue and actual WC/revenue from P5 through P10, retaining the capital floor and base revenue. Both tests use the specified `g/R` terminal investment rule. In the held-ratio case, a mechanical extension of the held working-capital stock could imply a different return, so the terminal working-capital addition follows the prescribed rule. Legal and operating calculations use December-to-November annual cash-flow periods. Source retrieval date for this model is **November 30, 2026**.

## Persistence

The 9.34% discount rate applies across outcomes. The FY2025 and LTM historical ROIC references are **−6.34% and 0.62%**. The benchmarks below are observable equity returns of mature lenders or digital banks with different leverage, product mix and accounting bases. They bound the judgments on incremental operating capital. The model does not import the benchmark returns as Klarna margins.

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | **16.98%** | Highest Fair Financing mix and productive repeat use, with rewards, funding and partner concessions containing the margin below P4. | European deposits, checkout integration and proprietary underwriting | **14.50%** | Nu reported 32% equity ROE with deposit-funded digital credit and service attachment. Klarna’s incremental operating return assumes a substantial discount for funding, processor and credit execution. [Nu Holdings, Q3 2026 earnings release, Results Snapshot](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005273/nupr3q26_6k.htm) |
| B | **11.13%** | Service and fee monetization offset a smaller retained credit contribution and ongoing partner costs. | European deposits and checkout integration | **12.00%** | Synchrony reported 21.0% equity ROE in a mature merchant-linked lending model. B retains less credit economics and assumes materially lower incremental operating returns. [Synchrony, Q3 2026 earnings release, profitability highlights](https://www.sec.gov/Archives/edgar/data/1601712/000160171226000040/earningsrelease3q26.htm) |
| C | **12.52%** | Selected retained borrowers produce a better interest spread, while merchant and processor competition erodes fee yield. | European deposits and repeat-borrower underwriting | **13.00%** | NOBA reported 25.9% tangible equity ROE for 9M26 on established consumer lending. Its mature book and tangible-equity denominator support a much lower operating-return assumption for C. [NOBA, January–September 2026 interim report release, nine-month highlights](https://www.noba.bank/investor-relations/press-releases/noba-bank-group-ab-publ-interim-report-january-september-2026) |
| D | **6.62%** | A leaner cost base supports a modest margin despite the lowest fee yield and credit mix. | European bank license and deposit access | **10.50%** | NOBA demonstrates that a Nordic deposit-funded consumer lender can earn higher returns. D receives only a 1.16-point premium to `r`, reflecting competitive deposit rates and the loss of the other advantages. [NOBA, January–September 2026 interim report release, nine-month highlights](https://www.noba.bank/investor-relations/press-releases/noba-bank-group-ab-publ-interim-report-january-september-2026) |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $32.11 | $21.01 | $23.11 | $30.30 |
| B | $14.22 | $9.84 | $10.61 | $13.88 |
| C | $15.92 | $11.03 | $12.03 | $15.63 |
| D | $4.25 | $3.18 | $3.33 | $1.29 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Network | 0.30 | $25.64 |
| B | Checkout Services | 0.10 | $11.68 |
| C | Selective Credit | 0.35 | $13.09 |
| D | Payment Utility | 0.20 | $3.64 |
| E | Forced Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$14.17** |
|  | Probability-weighted value excluding PriceRunner |  | $13.49 |