# Molina Healthcare — Model

## 1. Constants

**`r = 9.320% = 4.910% nominal 10-year Treasury par yield (November 24, 2026, Treasury daily curve) + 4.410% U.S. implied ERP (November 1, 2026, trailing 12 months, adjusted payout); valuation date November 24, 2026; diluted shares 52.5 million; excess assets $311 million; L = 48.892989%; units are USD millions except per-share figures and ratios.`** Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 24, 2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Aswath Damodaran, Equity Risk Premiums, November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), both retrieved November 24, 2026. The share count follows research’s fully diluted count and is held constant.

## 2. Outcome schedules

### Model construction

All cash flows occur at period end. P1 runs from November 24, 2026 to November 24, 2027. Segment premium revenue equals 37/365 of the modeled FY2026 run rate plus 328/365 of the outcome’s FY2027 run rate. The FY2026 total is management’s approximately $42.0 billion guidance, allocated as Medicaid $33.50 billion, Medicare $6.10 billion, Marketplace $2.39 billion and Other $0.01 billion. Management’s guidance, Q3 segment results, the planned 2027 MAPD exit and Florida startup are in [Molina’s Q3 2026 earnings release, pp. 1–7](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm), retrieved November 24, 2026.

GAAP total revenue includes premium tax revenue, operating investment income and other revenue. Premium tax expense equals premium tax revenue. Investment income on excess parent assets is excluded. SBC remains inside G&A and is never added back.

`Owner cash flow = normalized NI to common + D&A − capex − ΔNWC − other reinvestment + net borrowing`.

Negative owner cash flow is a contribution by owners, discounted at `r`, without issuing shares. The calculation uses `[decimal]` arithmetic and repeated division for discount factors; its known check is `1 / 1.10 / 1.10 = 0.826446280992`. The complete reproducible calculation is [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/MOH/MOH-20261124T202006Z-de18/workings/03-model-dcf.ps1>).

Amounts below are rounded for display; the valuation uses unrounded decimals.

### O1 — Rate Reset, probability 0.40

The FY2027 premium run rate is Medicaid $39.5 billion, Medicare $4.3 billion and Marketplace $1.2 billion. The Medicaid increase includes Florida and other awarded business plus rates; Medicare falls because of the MAPD exit. Thereafter Medicaid growth fades from 5.5% to 4.1%, Medicare from 6.0% to 4.1%, and Marketplace from 2.0% to 4.0%. P1’s 92.23% MCR is below Q3’s 92.9% because this outcome assumes recent rate action catches medical trend and MAPD exits; it is above Molina’s historical normalized level because recovery is gradual. This implements, rather than independently endorses, the weigh-stage cause. The latest filing still showed elevated outpatient and high-cost-drug pressure, partly offset by rates. [Molina Q3 2026 Form 10-Q, pp. 24–30](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), retrieved November 24, 2026.

| P | End date | Medicaid | Medicare | Marketplace | Premium | Total revenue | MCR | Operating income | Op. margin | Interest | Cash tax | NI common | SBC memo | D&A | Capex | ΔNWC | Other reinv. | Net borrowing | Owner CF | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 38,892 | 4,482 | 1,321 | 44,696 | 47,400 | 92.23% | 706 | 1.49% | 215 | 125 | 366 | 123 | 171 | 137 | (295) | 0 | (160) | 534 | 0.914746 | 488 |
| 2 | 2028-11-24 | 41,031 | 4,751 | 1,347 | 47,130 | 49,982 | 91.66% | 1,063 | 2.13% | 206 | 219 | 638 | 130 | 180 | 145 | (203) | 0 | (116) | 760 | 0.836760 | 636 |
| 3 | 2029-11-24 | 43,164 | 5,036 | 1,381 | 49,583 | 52,582 | 91.32% | 1,345 | 2.56% | 200 | 292 | 853 | 137 | 184 | 152 | (205) | 0 | (115) | 974 | 0.765422 | 746 |
| 4 | 2030-11-24 | 45,323 | 5,314 | 1,422 | 52,059 | 55,209 | 91.11% | 1,551 | 2.81% | 193 | 346 | 1,012 | 144 | 193 | 160 | (207) | 0 | (117) | 1,134 | 0.700167 | 794 |
| 5 | 2031-11-24 | 47,498 | 5,590 | 1,472 | 54,561 | 57,862 | 91.01% | 1,716 | 2.97% | 187 | 390 | 1,139 | 150 | 197 | 168 | (209) | 0 | (116) | 1,260 | 0.640475 | 807 |
| 6 | 2032-11-24 | 49,683 | 5,869 | 1,531 | 57,084 | 60,538 | 90.92% | 1,844 | 3.05% | 181 | 424 | 1,239 | 157 | 206 | 176 | (210) | 0 | (118) | 1,362 | 0.585871 | 798 |
| 7 | 2033-11-24 | 51,869 | 6,145 | 1,592 | 59,607 | 63,214 | 90.92% | 1,932 | 3.06% | 175 | 448 | 1,309 | 164 | 209 | 183 | (210) | 0 | (115) | 1,430 | 0.535923 | 766 |
| 8 | 2034-11-24 | 54,099 | 6,422 | 1,656 | 62,178 | 65,940 | 90.92% | 2,015 | 3.06% | 168 | 471 | 1,376 | 171 | 218 | 191 | (214) | 0 | (118) | 1,499 | 0.490234 | 735 |
| 9 | 2035-11-24 | 56,372 | 6,698 | 1,722 | 64,792 | 68,712 | 90.92% | 2,107 | 3.07% | 162 | 496 | 1,449 | 179 | 220 | 199 | (218) | 0 | (117) | 1,571 | 0.448439 | 704 |
| 10 | 2036-11-24 | 58,683 | 6,972 | 1,791 | 67,447 | 71,528 | 90.92% | 2,193 | 3.07% | 156 | 519 | 1,518 | 186 | 229 | 207 | (221) | 0 | (119) | 1,642 | 0.410208 | 674 |

Operating balance sheet:

| P | Operating cash/investments | Current op. assets | Fixed/intangible | Other op. assets | Total op. assets | Current op. liabilities | Other op. liabilities | Financing debt | Common equity plug | Total L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,352 | 4,273 | 2,364 | 430 | 16,418 | 8,001 | 166 | 3,815 | 4,436 | 16,418 | 0 |
| 2 | 9,861 | 4,505 | 2,329 | 453 | 17,149 | 8,437 | 175 | 3,698 | 4,838 | 17,149 | 0 |
| 3 | 10,374 | 4,740 | 2,297 | 477 | 17,889 | 8,876 | 184 | 3,583 | 5,245 | 17,889 | 0 |
| 4 | 10,893 | 4,977 | 2,264 | 501 | 18,634 | 9,319 | 193 | 3,466 | 5,656 | 18,634 | 0 |
| 5 | 11,416 | 5,216 | 2,235 | 525 | 19,392 | 9,767 | 203 | 3,349 | 6,072 | 19,392 | 0 |
| 6 | 11,944 | 5,457 | 2,205 | 549 | 20,155 | 10,219 | 212 | 3,232 | 6,492 | 20,155 | 0 |
| 7 | 12,472 | 5,698 | 2,180 | 573 | 20,923 | 10,671 | 222 | 3,116 | 6,914 | 20,923 | 0 |
| 8 | 13,010 | 5,944 | 2,153 | 598 | 21,705 | 11,131 | 231 | 2,999 | 7,344 | 21,705 | 0 |
| 9 | 13,557 | 6,194 | 2,133 | 623 | 22,507 | 11,599 | 241 | 2,882 | 7,785 | 22,507 | 0 |
| 10 | 14,112 | 6,447 | 2,111 | 649 | 23,320 | 12,074 | 251 | 2,763 | 8,232 | 23,320 | 0 |

P10 premium growth is 4.10% and operating margin 3.07%. With no terminal moat, `R = r = 9.32%`; P11 reinvestment is 42.92% of NOPAT. P11 NOPAT is $1,699 million, net investment $729 million, NI $1,588 million, owner cash flow $1,215 million, terminal value $22,842 million and PV of terminal value $9,370 million.

**Value:** P1–P10 PV $7,148 million + terminal PV $9,370 million + excess assets $311 million = $16,829 million, or **$320.55 per share**, both unfloored and floored.

### O2 — Dual Flywheel, probability 0.15

The FY2027 run rate is Medicaid $39.5 billion, Medicare $4.65 billion and Marketplace $1.2 billion. Medicaid growth fades from 7.0% to 4.1%; Medicare aligned-dual growth fades from 15.0% to 4.5%. The volume component depends on control of overlapping Medicaid and D-SNP contracts, while ordinary rate yield is approximately 4%–5%. CMS rules make an affiliated Medicaid MCO relevant to specified new D-SNP enrollment beginning in 2027, but do not grant Molina exclusivity. [CMS, “D-SNPs: Integration & Unified Appeals & Grievance Requirements,” Integrated D-SNPs and §422.514(h) enrollment scenarios](https://www.cms.gov/medicare/medicaid-coordination/about/dsnps), retrieved November 24, 2026.

| P | End date | Medicaid | Medicare | Marketplace | Premium | Total revenue | MCR | Operating income | Op. margin | Interest | Cash tax | NI common | SBC memo | D&A | Capex | ΔNWC | Other reinv. | Net borrowing | Owner CF | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 38,892 | 4,797 | 1,321 | 45,010 | 47,734 | 92.14% | 696 | 1.46% | 215 | 123 | 359 | 124 | 181 | 167 | (167) | 143 | (19) | 378 | 0.914746 | 346 |
| 2 | 2028-11-24 | 41,614 | 5,517 | 1,360 | 48,492 | 51,426 | 91.51% | 1,157 | 2.25% | 214 | 241 | 703 | 134 | 195 | 180 | (279) | 154 | (68) | 774 | 0.836760 | 648 |
| 3 | 2029-11-24 | 44,444 | 6,289 | 1,408 | 52,142 | 55,296 | 91.02% | 1,614 | 2.92% | 210 | 358 | 1,046 | 144 | 205 | 194 | (292) | 166 | (67) | 1,116 | 0.765422 | 854 |
| 4 | 2030-11-24 | 47,288 | 7,106 | 1,464 | 55,860 | 59,239 | 90.67% | 2,019 | 3.41% | 206 | 462 | 1,351 | 154 | 213 | 201 | (297) | 148 | (79) | 1,433 | 0.700167 | 1,003 |
| 5 | 2031-11-24 | 50,126 | 7,888 | 1,523 | 59,538 | 63,140 | 90.49% | 2,331 | 3.69% | 202 | 543 | 1,586 | 164 | 221 | 208 | (294) | 126 | (88) | 1,678 | 0.640475 | 1,075 |
| 6 | 2032-11-24 | 52,933 | 8,598 | 1,584 | 63,115 | 66,934 | 90.48% | 2,508 | 3.75% | 197 | 589 | 1,722 | 174 | 234 | 214 | (286) | 100 | (101) | 1,827 | 0.585871 | 1,070 |
| 7 | 2033-11-24 | 55,685 | 9,243 | 1,647 | 66,576 | 70,604 | 90.48% | 2,655 | 3.76% | 192 | 628 | 1,835 | 184 | 240 | 219 | (277) | 71 | (111) | 1,952 | 0.535923 | 1,046 |
| 8 | 2034-11-24 | 58,358 | 9,844 | 1,713 | 69,916 | 74,146 | 90.48% | 2,791 | 3.76% | 186 | 664 | 1,941 | 193 | 252 | 222 | (267) | 74 | (109) | 2,055 | 0.490234 | 1,007 |
| 9 | 2035-11-24 | 60,984 | 10,385 | 1,781 | 73,152 | 77,577 | 90.47% | 2,929 | 3.78% | 180 | 701 | 2,048 | 202 | 256 | 233 | (259) | 78 | (100) | 2,153 | 0.448439 | 965 |
| 10 | 2036-11-24 | 63,485 | 10,852 | 1,853 | 76,191 | 80,800 | 90.47% | 3,052 | 3.78% | 175 | 734 | 2,143 | 210 | 267 | 242 | (243) | 81 | (91) | 2,239 | 0.410208 | 918 |

Operating balance sheet:

| P | Operating cash/investments | Current op. assets | Fixed/intangible | Other op. assets | Total op. assets | Current op. liabilities | Other op. liabilities | Financing debt | Common equity plug | Total L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,418 | 4,303 | 2,526 | 433 | 16,679 | 7,904 | 167 | 3,956 | 4,652 | 16,679 | 0 |
| 2 | 10,146 | 4,636 | 2,665 | 466 | 17,913 | 8,515 | 180 | 3,888 | 5,330 | 17,913 | 0 |
| 3 | 10,910 | 4,984 | 2,820 | 502 | 19,215 | 9,156 | 194 | 3,821 | 6,045 | 19,215 | 0 |
| 4 | 11,688 | 5,340 | 2,956 | 537 | 20,521 | 9,809 | 208 | 3,742 | 6,762 | 20,521 | 0 |
| 5 | 12,457 | 5,691 | 3,069 | 573 | 21,791 | 10,454 | 221 | 3,654 | 7,461 | 21,791 | 0 |
| 6 | 13,206 | 6,033 | 3,150 | 607 | 22,996 | 11,083 | 235 | 3,553 | 8,126 | 22,996 | 0 |
| 7 | 13,930 | 6,364 | 3,199 | 640 | 24,134 | 11,690 | 247 | 3,442 | 8,754 | 24,134 | 0 |
| 8 | 14,629 | 6,683 | 3,244 | 673 | 25,229 | 12,277 | 260 | 3,333 | 9,359 | 25,229 | 0 |
| 9 | 15,306 | 6,993 | 3,298 | 704 | 26,301 | 12,845 | 272 | 3,233 | 9,950 | 26,301 | 0 |
| 10 | 15,942 | 7,283 | 3,355 | 733 | 27,313 | 13,379 | 283 | 3,142 | 10,509 | 27,313 | 0 |

P10 growth is 4.15% and operating margin 3.78%. The outcome-dependent integrated-duals strategic moat is assumed to persist. It affects the paired $63.5 billion Medicaid and $10.9 billion Medicare books, so it is large enough to support `R = 12.0%`. That is above `r` but materially below Damodaran’s January 2026 healthcare-support-services 31.68% lease-adjusted after-tax ROIC benchmark. [Damodaran, “Return on Capital by Sector (US),” Healthcare Support Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), retrieved November 24, 2026. The broad industry classification is an imperfect comparable.

P11 reinvestment is 33.33% of NOPAT. P11 NOPAT is $2,364 million, net investment $788 million, NI $2,238 million, owner cash flow $1,835 million, terminal value $34,496 million and terminal PV $14,150 million.

**Value:** P1–P10 PV $8,933 million + terminal PV $14,150 million + excess assets $311 million = $23,395 million, or **$445.61 per share**, both unfloored and floored.

### O3 — Policy Retreat, probability 0.15

The FY2027 run rate is Medicaid $38.3 billion, Medicare $4.3 billion and Marketplace $1.0 billion. Medicaid subsequently contracts 4% and 3%, is flat in P4 and only later returns to 4% nominal growth. This represents roughly 5% rate yield overwhelmed initially by eligibility-driven volume losses and adverse mix. The model assumes orderly resizing rather than default. CMS’s rules and optional hold-harmless period support uncertainty over timing rather than eliminating the cause. [CMS community-engagement interim final rule](https://www.cms.gov/newsroom/fact-sheets/medicaid-community-engagement-requirement-certain-individuals-interim-final-rule-comment-period-cms) and [CMS November 13, 2026 hold-harmless announcement](https://www.cms.gov/newsroom/press-releases/cms-announces-hold-harmless-period-strengthen-medicaid-work-requirement-systems-and-improve-beneficiary), retrieved November 24, 2026.

| P | End date | Medicaid | Medicare | Marketplace | Premium | Total revenue | MCR | Operating income | Op. margin | Interest | Cash tax | NI common | SBC memo | D&A | Capex | ΔNWC | Other reinv. | Net borrowing | Owner CF | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 37,813 | 4,482 | 1,141 | 43,438 | 46,066 | 92.54% | 275 | 0.60% | 215 | 15 | 45 | 120 | 166 | 129 | 176 | 46 | 91 | (50) | 0.914746 | (45) |
| 2 | 2028-11-24 | 36,301 | 4,662 | 1,050 | 42,013 | 44,555 | 92.64% | 182 | 0.41% | 220 | 0 | (38) | 116 | 160 | 125 | 107 | 45 | 57 | (97) | 0.836760 | (81) |
| 3 | 2029-11-24 | 35,212 | 4,848 | 1,018 | 41,079 | 43,565 | 92.31% | 358 | 0.82% | 223 | 25 | 111 | 113 | 152 | 122 | 70 | 44 | 41 | 68 | 0.765422 | 52 |
| 4 | 2030-11-24 | 35,212 | 5,042 | 1,018 | 41,273 | 43,770 | 92.01% | 533 | 1.22% | 225 | 79 | 230 | 114 | 149 | 123 | (15) | 35 | (3) | 232 | 0.700167 | 163 |
| 5 | 2031-11-24 | 35,916 | 5,244 | 1,039 | 42,199 | 44,753 | 91.82% | 669 | 1.49% | 225 | 113 | 331 | 116 | 152 | 125 | (69) | 22 | (36) | 369 | 0.640475 | 236 |
| 6 | 2032-11-24 | 36,994 | 5,454 | 1,070 | 43,518 | 46,151 | 91.74% | 778 | 1.69% | 223 | 142 | 414 | 120 | 152 | 129 | (99) | 23 | (48) | 464 | 0.585871 | 272 |
| 7 | 2033-11-24 | 38,288 | 5,672 | 1,112 | 45,074 | 47,801 | 91.65% | 869 | 1.82% | 220 | 165 | 483 | 124 | 158 | 134 | (117) | 24 | (57) | 543 | 0.535923 | 291 |
| 8 | 2034-11-24 | 39,743 | 5,899 | 1,157 | 46,800 | 49,631 | 91.65% | 932 | 1.88% | 217 | 182 | 533 | 129 | 159 | 139 | (129) | 25 | (61) | 597 | 0.490234 | 292 |
| 9 | 2035-11-24 | 41,333 | 6,135 | 1,203 | 48,672 | 51,616 | 91.65% | 970 | 1.88% | 214 | 193 | 563 | 134 | 165 | 145 | (140) | 26 | (66) | 632 | 0.448439 | 284 |
| 10 | 2036-11-24 | 42,986 | 6,380 | 1,251 | 50,619 | 53,681 | 91.65% | 1,008 | 1.88% | 210 | 204 | 595 | 140 | 172 | 150 | (146) | 27 | (69) | 667 | 0.410208 | 273 |

Operating balance sheet:

| P | Operating cash/investments | Current op. assets | Fixed/intangible | Other op. assets | Total op. assets | Current op. liabilities | Other op. liabilities | Financing debt | Common equity plug | Total L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,089 | 4,152 | 2,406 | 418 | 16,065 | 7,410 | 161 | 4,066 | 4,428 | 16,065 | 0 |
| 2 | 8,791 | 4,016 | 2,415 | 404 | 15,626 | 7,167 | 156 | 4,122 | 4,181 | 15,626 | 0 |
| 3 | 8,595 | 3,927 | 2,428 | 395 | 15,346 | 7,008 | 153 | 4,163 | 4,022 | 15,346 | 0 |
| 4 | 8,636 | 3,945 | 2,437 | 397 | 15,415 | 7,041 | 153 | 4,160 | 4,061 | 15,415 | 0 |
| 5 | 8,830 | 4,034 | 2,432 | 406 | 15,702 | 7,199 | 157 | 4,124 | 4,222 | 15,702 | 0 |
| 6 | 9,106 | 4,160 | 2,432 | 419 | 16,117 | 7,424 | 162 | 4,076 | 4,456 | 16,117 | 0 |
| 7 | 9,431 | 4,309 | 2,432 | 434 | 16,606 | 7,689 | 168 | 4,018 | 4,731 | 16,606 | 0 |
| 8 | 9,792 | 4,474 | 2,437 | 450 | 17,154 | 7,984 | 174 | 3,958 | 5,038 | 17,154 | 0 |
| 9 | 10,184 | 4,653 | 2,443 | 468 | 17,747 | 8,303 | 181 | 3,891 | 5,372 | 17,747 | 0 |
| 10 | 10,591 | 4,839 | 2,448 | 487 | 18,365 | 8,635 | 188 | 3,823 | 5,719 | 18,365 | 0 |

P10 growth is 4.00%, margin 1.88%, `R = r = 9.32%`, and P11 reinvestment is 42.92% of NOPAT. P11 NOPAT is $781 million, net investment $335 million, NI $627 million and owner cash flow $456 million. Terminal value is $8,574 million; terminal PV is $3,517 million.

**Value:** P1–P10 PV $1,737 million + terminal PV $3,517 million + excess assets $311 million = $5,565 million, or **$106.00 per share**, unfloored and floored.

### O4 — Contract Erosion, probability 0.10

The FY2027 run rate is Medicaid $39.0 billion, Medicare $4.3 billion and Marketplace $1.1 billion. A major Medicaid rebid loss causes a 10% P2 Medicaid decline; retained contracts then return toward 4% nominal growth. P2 G&A rises to 7.3% from stranded readiness and local overhead before resizing. Washington’s concentration and scheduled reprocurement, and the finite nature of state contracts, are disclosed in [Molina’s 2025 Form 10-K, Item 1, pp. 7–8 and Item 1A](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), retrieved November 24, 2026.

| P | End date | Medicaid | Medicare | Marketplace | Premium | Total revenue | MCR | Operating income | Op. margin | Interest | Cash tax | NI common | SBC memo | D&A | Capex | ΔNWC | Other reinv. | Net borrowing | Owner CF | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 38,442 | 4,482 | 1,231 | 44,157 | 46,828 | 92.25% | 549 | 1.17% | 215 | 85 | 249 | 122 | 169 | 136 | (250) | 70 | (104) | 357 | 0.914746 | 327 |
| 2 | 2028-11-24 | 34,598 | 4,662 | 1,255 | 40,516 | 42,968 | 91.70% | 467 | 1.09% | 209 | 66 | 192 | 112 | 155 | 125 | 304 | 64 | 165 | 19 | 0.836760 | 16 |
| 3 | 2029-11-24 | 34,944 | 4,848 | 1,287 | 41,080 | 43,566 | 91.46% | 665 | 1.53% | 218 | 114 | 333 | 113 | 152 | 126 | (47) | 44 | (14) | 348 | 0.765422 | 266 |
| 4 | 2030-11-24 | 36,167 | 5,042 | 1,325 | 42,536 | 45,109 | 91.34% | 881 | 1.95% | 217 | 169 | 495 | 117 | 153 | 131 | (121) | 36 | (53) | 550 | 0.700167 | 385 |
| 5 | 2031-11-24 | 37,614 | 5,244 | 1,372 | 44,231 | 46,907 | 91.24% | 1,054 | 2.25% | 214 | 214 | 626 | 122 | 159 | 136 | (141) | 23 | (69) | 698 | 0.640475 | 447 |
| 6 | 2032-11-24 | 39,118 | 5,454 | 1,427 | 46,000 | 48,783 | 91.15% | 1,189 | 2.44% | 211 | 250 | 729 | 127 | 161 | 141 | (148) | 24 | (70) | 802 | 0.585871 | 470 |
| 7 | 2033-11-24 | 40,683 | 5,672 | 1,484 | 47,840 | 50,734 | 91.15% | 1,262 | 2.49% | 207 | 269 | 786 | 132 | 167 | 147 | (153) | 25 | (73) | 862 | 0.535923 | 462 |
| 8 | 2034-11-24 | 42,311 | 5,899 | 1,543 | 49,753 | 52,763 | 91.15% | 1,344 | 2.55% | 203 | 291 | 850 | 137 | 169 | 153 | (160) | 26 | (73) | 926 | 0.490234 | 454 |
| 9 | 2035-11-24 | 44,003 | 6,135 | 1,605 | 51,743 | 54,874 | 91.15% | 1,398 | 2.55% | 199 | 306 | 893 | 143 | 176 | 159 | (166) | 27 | (76) | 972 | 0.448439 | 436 |
| 10 | 2036-11-24 | 45,763 | 6,380 | 1,669 | 53,813 | 57,069 | 91.15% | 1,454 | 2.55% | 195 | 321 | 938 | 148 | 183 | 165 | (173) | 29 | (79) | 1,020 | 0.410208 | 419 |

Operating balance sheet:

| P | Operating cash/investments | Current op. assets | Fixed/intangible | Other op. assets | Total op. assets | Current op. liabilities | Other op. liabilities | Financing debt | Common equity plug | Total L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,239 | 4,221 | 2,434 | 425 | 16,320 | 7,905 | 164 | 3,871 | 4,379 | 16,320 | 0 |
| 2 | 8,477 | 3,873 | 2,469 | 390 | 15,209 | 7,253 | 151 | 4,037 | 3,769 | 15,209 | 0 |
| 3 | 8,595 | 3,927 | 2,486 | 395 | 15,404 | 7,354 | 153 | 4,022 | 3,875 | 15,404 | 0 |
| 4 | 8,900 | 4,066 | 2,500 | 409 | 15,875 | 7,615 | 158 | 3,969 | 4,133 | 15,875 | 0 |
| 5 | 9,255 | 4,228 | 2,500 | 426 | 16,408 | 7,918 | 164 | 3,900 | 4,426 | 16,408 | 0 |
| 6 | 9,625 | 4,397 | 2,505 | 443 | 16,969 | 8,235 | 171 | 3,830 | 4,733 | 16,969 | 0 |
| 7 | 10,010 | 4,573 | 2,510 | 460 | 17,553 | 8,564 | 178 | 3,758 | 5,053 | 17,553 | 0 |
| 8 | 10,410 | 4,756 | 2,520 | 479 | 18,165 | 8,907 | 185 | 3,685 | 5,389 | 18,165 | 0 |
| 9 | 10,827 | 4,946 | 2,531 | 498 | 18,802 | 9,263 | 192 | 3,609 | 5,738 | 18,802 | 0 |
| 10 | 11,260 | 5,144 | 2,543 | 518 | 19,464 | 9,633 | 200 | 3,530 | 6,100 | 19,464 | 0 |

P10 growth is 4.00%, margin 2.55%, `R = r = 9.32%`, and P11 reinvestment is 42.92% of NOPAT. P11 NOPAT is $1,126 million, net investment $483 million, NI $984 million and owner cash flow $737 million. Terminal value is $13,859 million; terminal PV is $5,685 million.

**Value:** P1–P10 PV $3,682 million + terminal PV $5,685 million + excess assets $311 million = $9,678 million, or **$184.34 per share**, unfloored and floored.

### O5 — Cost Trap, probability 0.15

The revenue path resembles O1 because contracts and nominal rates survive: FY2027 Medicaid $39.5 billion, Medicare $4.3 billion and Marketplace $1.2 billion. Medical costs do not catch up. Weighted MCR is 93.42% in P1 and only reaches 92.82% by P10, leaving a 0.86% terminal operating margin. The latest filing identified outpatient care, high-cost drugs, program changes and member mix as continuing Medicaid pressure, while favorable reserve development was partly absorbed by MLR and corridor provisions. [Molina Q3 2026 Form 10-Q, pp. 24 and 28–30](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), retrieved November 24, 2026.

| P | End date | Medicaid | Medicare | Marketplace | Premium | Total revenue | MCR | Operating income | Op. margin | Interest | Cash tax | NI common | SBC memo | D&A | Capex | ΔNWC | Other reinv. | Net borrowing | Owner CF | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 38,892 | 4,482 | 1,321 | 44,696 | 47,400 | 93.42% | (25) | (0.05%) | 215 | 0 | (239) | 123 | 180 | 152 | 529 | 71 | 279 | (531) | 0.914746 | (486) |
| 2 | 2028-11-24 | 41,031 | 4,707 | 1,347 | 47,085 | 49,934 | 93.49% | (61) | (0.12%) | 230 | 0 | (290) | 130 | 190 | 160 | (108) | 75 | (31) | (258) | 0.836760 | (216) |
| 3 | 2029-11-24 | 43,164 | 4,942 | 1,381 | 49,488 | 52,482 | 93.37% | 27 | 0.05% | 228 | 0 | (201) | 136 | 194 | 168 | (104) | 79 | (25) | (175) | 0.765422 | (134) |
| 4 | 2030-11-24 | 45,323 | 5,179 | 1,422 | 51,925 | 55,066 | 93.24% | 129 | 0.23% | 227 | 0 | (98) | 143 | 198 | 176 | (102) | 83 | (20) | (77) | 0.700167 | (54) |
| 5 | 2031-11-24 | 47,498 | 5,417 | 1,472 | 54,388 | 57,679 | 93.12% | 235 | 0.41% | 226 | 0 | 9 | 150 | 202 | 185 | (98) | 69 | (23) | 33 | 0.640475 | 21 |
| 6 | 2032-11-24 | 49,683 | 5,656 | 1,531 | 56,871 | 60,311 | 93.01% | 338 | 0.56% | 224 | 0 | 114 | 157 | 211 | 193 | (95) | 60 | (26) | 141 | 0.585871 | 82 |
| 7 | 2033-11-24 | 51,869 | 5,899 | 1,592 | 59,361 | 62,952 | 92.92% | 448 | 0.71% | 223 | 0 | 225 | 164 | 214 | 201 | (149) | 63 | (48) | 276 | 0.535923 | 148 |
| 8 | 2034-11-24 | 54,099 | 6,147 | 1,656 | 61,903 | 65,648 | 92.82% | 561 | 0.85% | 220 | 0 | 340 | 171 | 223 | 210 | (153) | 66 | (49) | 391 | 0.490234 | 192 |
| 9 | 2035-11-24 | 56,372 | 6,399 | 1,722 | 64,493 | 68,395 | 92.82% | 591 | 0.86% | 218 | 59 | 313 | 178 | 226 | 219 | (155) | 68 | (46) | 361 | 0.448439 | 162 |
| 10 | 2036-11-24 | 58,683 | 6,655 | 1,791 | 67,129 | 71,191 | 92.82% | 615 | 0.86% | 215 | 102 | 298 | 185 | 235 | 228 | (158) | 71 | (46) | 346 | 0.410208 | 142 |

Operating balance sheet:

| P | Operating cash/investments | Current op. assets | Fixed/intangible | Other op. assets | Total op. assets | Current op. liabilities | Other op. liabilities | Financing debt | Common equity plug | Total L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,352 | 4,273 | 2,440 | 430 | 16,494 | 7,178 | 166 | 4,254 | 4,896 | 16,494 | 0 |
| 2 | 9,852 | 4,501 | 2,485 | 453 | 17,291 | 7,515 | 175 | 4,223 | 5,378 | 17,291 | 0 |
| 3 | 10,355 | 4,731 | 2,537 | 476 | 18,099 | 7,848 | 184 | 4,198 | 5,868 | 18,099 | 0 |
| 4 | 10,865 | 4,964 | 2,598 | 500 | 18,925 | 8,183 | 193 | 4,178 | 6,371 | 18,925 | 0 |
| 5 | 11,380 | 5,199 | 2,650 | 523 | 19,752 | 8,517 | 202 | 4,155 | 6,878 | 19,752 | 0 |
| 6 | 11,899 | 5,436 | 2,692 | 547 | 20,575 | 8,849 | 211 | 4,130 | 7,385 | 20,575 | 0 |
| 7 | 12,420 | 5,675 | 2,742 | 571 | 21,408 | 9,236 | 221 | 4,081 | 7,870 | 21,408 | 0 |
| 8 | 12,952 | 5,917 | 2,795 | 596 | 22,260 | 9,632 | 230 | 4,032 | 8,366 | 22,260 | 0 |
| 9 | 13,494 | 6,165 | 2,856 | 620 | 23,136 | 10,035 | 240 | 3,987 | 8,875 | 23,136 | 0 |
| 10 | 14,046 | 6,417 | 2,920 | 646 | 24,029 | 10,445 | 250 | 3,941 | 9,394 | 24,029 | 0 |

Losses create modeled tax carryforwards, so no cash tax is paid until P9. P10 growth is 4.09%, margin 0.86%, `R = r = 9.32%`, and P11 reinvestment is 42.92% of NOPAT. P11 NOPAT is $476 million, net investment $204 million, NI $318 million and owner cash flow $213 million. Terminal value is $4,009 million; terminal PV is $1,645 million.

**Value:** P1–P10 PV negative $142 million + terminal PV $1,645 million + excess assets $311 million = $1,813 million, or **$34.54 per share**, unfloored and floored.

### O6 — Capital Break, probability 0.05

This is a recovery valuation rather than a going-concern DCF. Starting common equity is $4,155 million. The waterfall writes off all $2,073 million of goodwill and intangibles, applies a 15% forced-sale/reserve haircut to the remaining $13,579 million of assets ($2,037 million), and deducts $500 million of restructuring, adviser and runoff costs. These haircuts are judgments: the filing does not disclose a state-by-state distressed recovery.

| Recovery item | Amount |
|---|---:|
| September 30, 2026 common equity | 4,155 |
| Goodwill and intangible write-off | (2,073) |
| 15% haircut on other assets | (2,037) |
| Restructuring and runoff cost | (500) |
| Unfloored common recovery | **(455)** |
| Unfloored per share | **($8.66)** |
| Floored per share | **$0.00** |

The outcome is supported as a tail, not a current condition: the company had $3.0 billion of required subsidiary capital, restricted dividends, below-investment-grade debt and stepped-up covenant tests, but was covenant-compliant with an undrawn $1.25 billion revolver. [Molina Q3 2026 Form 10-Q, Note 7 and pp. 30–33](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), retrieved November 24, 2026.

## 3. Material assumptions

### Evidence key

- **Sourced:** directly reported or published.
- **Derived:** arithmetic from sourced figures.
- **Judgment:** model choice required because no directly observable figure exists.

The principal company source is [Molina’s September 30, 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm): financial statements pp. 3–5; investments pp. 10–12; claims pp. 13–14; debt pp. 14–15; results and segments pp. 24–30; liquidity, capital and covenants pp. 30–34. Historical inputs come from [Molina’s 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm): results pp. 41–47; financial statements pp. 56–59; leases pp. 72–74; taxes pp. 78–80; segment data p. 84. Both were retrieved November 24, 2026.

| Assumption | Value | Outcomes | Evidence and classification |
|---|---|---|---|
| P1 construction | 37/365 of modeled FY2026 plus 328/365 of outcome FY2027; first cash date November 24, 2027 | O1–O5 | **Derived.** Avoids treating TTM as the first forecast year. FY2026 total premium guidance is $42.0bn; segment allocation and FY2027 run rates are **judgments** tied to reported segment results, Florida startup, MAPD exit and each outcome’s cause. |
| O1 revenue drivers | FY2027 Medicaid/Medicare/Marketplace $39.5bn/$4.3bn/$1.2bn; later growth 5.5%→4.1%, 6.0%→4.1%, and 2.0%→4.0% | O1 | **Judgment.** Florida and disclosed awards add volume; ordinary state rates and largely stable enrollment support later growth. Q3 filing pp. 26–30. |
| O2 revenue drivers | FY2027 $39.5bn/$4.65bn/$1.2bn; later Medicaid 7.0%→4.1%, Medicare 15.0%→4.5% | O2 | **Judgment** implementing aligned-dual enrollment. CMS §422.514(h) is **sourced**; profitability and repeated contract renewal are not established. |
| O3 revenue drivers | FY2027 $38.3bn/$4.3bn/$1.0bn; Medicaid −4%, −3%, 0%, then 2%–4% | O3 | **Judgment** implementing statutory eligibility contraction. Work requirements and the temporary hold-harmless option are **sourced** from CMS. |
| O4 revenue drivers | FY2027 $39.0bn/$4.3bn/$1.1bn; Medicaid −10% in P2, then 1%–4% | O4 | **Judgment** representing a material contract loss. Washington concentration and finite contract terms are **sourced** from the 2025 Form 10-K, pp. 7–8. |
| O5 revenue drivers | FY2027 $39.5bn/$4.3bn/$1.2bn; nominal growth approximately 4%–5.5% despite poor economics | O5 | **Judgment.** This outcome retains contracts and rates but assumes costs remain ahead of them. |
| MCR and G&A | O1 weighted MCR 92.23%→90.92%, G&A 6.40%→6.10%; O2 92.14%→90.47%, G&A 6.50%→5.80%; O3 92.54%→91.65%, G&A 7.00%→6.60%; O4 92.25%→91.15%, including P2 G&A 7.30%; O5 93.42%→92.82%, G&A 6.80%→6.50% | As stated | Future ratios are **judgments**. Starting evidence is Q3 2026 MCR 92.9%, nine-month MCR 92.1%, Q3 G&A 6.4%, and nine-month G&A 6.8%; 2025 Form 10-K and Q3 filing provide historical ranges. |
| Premium tax revenue and expense | 4.89% of premium, equal revenue and expense | O1–O5 | **Derived** from nine-month 2026 $1,509m / $30,873m. It has no modeled margin. |
| Operating investment income | 0.94% of premium | O1–O5 | **Derived/judgment.** Nine-month reported investment income was $301m. The ratio is reduced to remove estimated income on excess parent assets; subsidiary investment assets remain operating because they support claims and regulatory capital. |
| Other revenue and expense | Other revenue 0.22% of premium; other operating expense 0.17% of total revenue | O1–O5 | **Derived** from nine-month 2026 $69m other revenue and $57m other expense. |
| SBC | 0.26% of total revenue, included in G&A; no addback | O1–O5 | **Derived** from nine-month 2026 SBC of $85m and revenue of $32,752m. The high 2026 level is retained rather than normalized downward. |
| D&A and capex | D&A generally 0.36%–0.38% initially, fading to 0.32%–0.33%; capex 0.28%–0.35% | O1–O5 | **Judgment anchored to history.** Nine-month 2026 D&A was $117m and capex $94m; FY2025 was $195m and $101m. |
| Working capital | Current normalized NWC ratio −8.28% of premium; O1/O4 retain it, O2 −8.0%, O3 −7.5%, O5 −6.5% fading to −6.0% | O1–O5 | Current ratio is **derived** from receivables plus prepaid assets less operating current liabilities. Outcome adjustments are **judgments**. Claims, government balances, payables and deferred revenue are operating funding and are netted against operating assets. Historical annual changes are volatile, so this is a major limitation. |
| Other reinvestment | O1 zero; O2 0.30% of revenue fading to 0.10%; O3 0.10%→0.05%; O4 0.15%→0.05%; O5 0.15%→0.10% | O1–O5 | **Judgment.** O2 includes selective aligned-footprint acquisitions and product investment. Others cover resizing, bids, compliance or care-management spending. No unidentified transaction is assumed in O1. |
| Tax | 25.5% cash tax after modeled NOL use; no tax benefit paid on losses | O1–O5 | **Judgment anchored to sourced rates.** Molina’s effective rate was 25.5% in 2023 and 25.8% in 2024; the 19.8% 2025 rate included credits. Federal statutory tax is 21%, with state taxes producing the normalized rate. Existing state and foreign NOLs are not credited because their jurisdictional usability is undisclosed. |
| Financing debt and `L` | $3,975m financing debt; invested capital $8,130m; `L=3,975/8,130=48.892989%` | O1–O5 | **Derived.** Debt is $3,771m carrying debt + $179m noncurrent finance leases + $25m estimated current finance-lease portion. Equity is $4,155m. The interim filing does not separately present the current lease portion; $25m is carried from December 2025 and is a minor **judgment**. |
| Liability classification | Finance leases financing; operating leases, claims, government balances, compensation and other operating liabilities operating; no material pension debt identified | O1–O5 | **Sourced/derived** from the balance sheets and lease footnote. Finance-lease interest is financing; operating-lease expense remains in operations. |
| Interest and refinancing | 5.40% on opening debt; existing notes refinance; each period net borrowing equals `L × net investment` | O1–O5 | 5.40% is **derived** from annualized nine-month interest of $161m against opening financing debt. Refinancing and constant pricing are **judgments**. Negative net investment produces proportionate debt repayment. |
| Excess assets | $311m | O1–O5 | **Derived/judgment.** September 30 parent cash and investments were $608m. The model reserves $250m for parent operations and $47m for the elapsed 55/92 of the disclosed $1.50-per-share Florida Q4 startup loss (`$1.50 × 52.5m × 55/92`). No credit is given for undisclosed or trapped subsidiary surplus. No post-September balance sheet was available. |
| Operating balance sheet | Opening asset and liability ratios from September 30; fixed assets roll as opening balance + capex + other reinvestment − D&A; common equity is the balancing owner-capital account | O1–O5 | **Derived.** Every period balances to zero. The equity plug is an operating-capital account after notional owner distributions/contributions, not a prediction of GAAP retained earnings. |
| Long-term growth `g` | 4.00% | O1–O5 | **Judgment.** CMS projects 2025–2034 GDP growth of 4.1%, Medicaid spending growth of 5.0%, Medicare 7.7% and NHE 5.4%. A 4.0% perpetuity avoids assuming that Molina permanently outgrows nominal GDP. [CMS, NHE Fact Sheet, “Projected NHE, 2025–2034”](https://www.cms.gov/data-research/statistics-trends-and-reports/national-health-expenditure-data/nhe-fact-sheet), retrieved November 24, 2026. |
| Terminal return `R` | 9.32% for O1/O3/O4/O5; 12.0% for O2 | As stated | No-moat outcomes use `R=r`, as required. O2’s 12% is a **judgment** supported by the aligned-duals barrier and set far below the broad 31.68% lease-adjusted after-tax industry benchmark. |
| Historical ROIC | 17.77% in 2024; 7.99% reported in 2025 | All | **Derived.** 2024: `1,707 × (1−25.8%) / average[(2,180+226+4,215),(2,923+218+4,496)]`. 2025: `781 × (1−19.8%) / average[(2,923+218+4,496),(3,766+209+4,069)]`. 2025 includes depressed underwriting and one-offs. |
| O6 recovery | Write off $2,073m goodwill/intangibles, haircut other assets 15%, deduct $500m restructuring | O6 | **Judgment.** The exact state-level statutory surplus, reserve shortfall and sale value are undisclosed. The resulting negative recovery is floored at zero. |

### Limitations and disagreements

- The newest balance sheet predates the valuation date by 55 days. The $47 million elapsed Florida adjustment is an earnings-to-cash approximation; actual parent dividends, contributions, taxes and investment activity are unknown.
- Subsidiary excess capital is undisclosed state by state. Treating it as trapped prevents double-counting but could understate recoverable assets in O1–O5.
- Medical claims and government settlements make historical working capital exceptionally volatile. Normalized ratios are more stable for valuation but may miss large settlement years.
- The model’s O1 recovery is contradicted by still-worsening nine-month Medicaid margins; its support is rate updates and Q3 stabilization, not demonstrated normalized earnings.
- O2’s moat is conditional on repeated control of paired state contracts, enrollment alignment, product quality and acceptable underwriting. The CMS rule creates a gateway, not exclusivity.
- The Damodaran healthcare-support-services benchmark contains businesses other than Medicaid-focused insurers. It supports direction, not a precise 12% return.
- Future state rates, enrollment and procurement results are not separately disclosed. Segment driver paths are therefore judgments, not management guidance or analyst estimates.
- No stock price, analyst target, consensus estimate or reverse DCF was used.

## 4. Required tables

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 3.07% | Below Molina’s 4.20% reported 2024 operating margin and above its 1.72% 2025 margin | None | 9.32% | None; set equal to `r` |
| O2 | 3.78% | Near, but below, Molina’s 4.20% 2024 reported margin | Outcome-dependent integrated Medicaid/D-SNP strategic position | 12.00% | Damodaran January 2026 healthcare-support-services lease-adjusted after-tax ROIC 31.68%; 12% is deliberately lower |
| O3 | 1.88% | Near Molina’s 1.72% 2025 margin, reflecting prolonged deleverage | None | 9.32% | None; set equal to `r` |
| O4 | 2.55% | Between Molina’s 2025 1.72% and 2024 4.20% reported margins | None; procurement barriers have failed | 9.32% | None; set equal to `r` |
| O5 | 0.86% | Below the 1.02% nine-month 2026 reported operating margin | None | 9.32% | None; set equal to `r` |

### Sensitivities

The rate cases use 8.32% and 10.32%. For no-moat outcomes, `R` moves with the tested rate; O2 retains 12%. “Without new borrowing” holds existing debt constant, contributes no incremental debt to annual owner cash flow and uses zero debt funding in P11. “Ratios held” freezes P3 operating margin, capex, D&A and NWC ratios for P4–P10.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $381.43 | $276.54 | $273.54 | $273.95 |
| O2 | $549.59 | $374.27 | $392.23 | $350.74 |
| O3 | $127.74 | $90.18 | $81.65 | $34.43 |
| O4 | $220.47 | $158.16 | $151.00 | $110.09 |
| O5 | $43.84 | $27.68 | $19.02 | $0.00 |
| O6 | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Rate Reset | 0.40 | $320.55 |
| O2 | Dual Flywheel | 0.15 | $445.61 |
| O3 | Policy Retreat | 0.15 | $106.00 |
| O4 | Contract Erosion | 0.10 | $184.34 |
| O5 | Cost Trap | 0.15 | $34.54 |
| O6 | Capital Break | 0.05 | $0.00 |
| **Probability-weighted finding** | **All outcomes** | **1.00** | **$234.58** |