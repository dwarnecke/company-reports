`r = 9.56% = 5.15% Treasury 10-year nominal par yield (2026-11-13) + 4.41% Damodaran implied U.S. ERP, trailing-12-month adjusted payout (2026-11-01); valuation date = 2026-11-15; diluted shares = 4,079.222444 million; excess assets = $4.153 billion; L = 11.3179365% = $34.250 billion debt ÷ $302.617 billion operating invested capital; schedules are USD millions except per-share values.`

## Important correction to the Weigh stage

The Weigh stage’s owner-cash dollar ranges and owner-cash margin percentages are not mutually consistent at the segment-driven revenue levels. For example, O2’s stated $60–72 billion owner cash at an 18% margin implies only $333–400 billion of revenue, while its operating mechanism produces approximately $510 billion in 2030 revenue.

This is a reproduced calculation inconsistency, not new evidence. I have:

- Preserved all five outcomes and their probabilities.
- Used the outcome-specific segment drivers and the stated owner-cash dollar ranges as the binding economic descriptions.
- Replaced the earlier margin shorthand with the margins reproduced by the complete owner-cash bridges below.
- Made no probability change because a valuation result does not alter a probability.

All scheduled amounts below are derived amounts calculated with full-precision decimal arithmetic in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261115T074405Z-b4ae/workings/03-model-dcf.ps1). Presented amounts are rounded to the nearest $1 million, so displayed rows may differ slightly from exact sums.

## Common model conventions

Period 1 starts on 2026-11-15 and ends 2027-11-15. It comprises:

- 46/365 at the latest-quarter annualized run rate.
- 319/365 at the outcome’s forward annualized rate, covering the balance of the current quarter and the relevant quarters of 2027.

The common discount factors are 1.095600, 1.200339, 1.315092, 1.440815, 1.578556, 1.729466, 1.894803, 2.075947, 2.274407 and 2.491840 for periods 1–10.

The owner-cash bridge in every outcome is:

\[
OCF_t=NI_{\text{common},t}+D\&A_t-Capex_t-\Delta WC_t-OtherReinvestment_t+NetBorrowing_t
\]

Net borrowing is `L × net investment`, where net investment is `capex − D&A + ΔWC + other reinvestment`. Invested capital and debt roll forward by those amounts.

Income on excess cash is not forecast. Acquisitions, dividends and buybacks are not forecast separately, and shares remain fixed. No outcome requires owners to fund a negative owner-cash shortfall, and the common-equity floor does not bind in any outcome.

---

# O1 — Core delivery

Central mechanism: approved Upstream projects, Permian productivity, already-operating Product Solutions projects and structural savings broadly deliver the corporate plan, while Q3 2026’s exceptional refining conditions normalize. Owner cash reaches $48.3 billion in 2030 and $51.9 billion in the terminal year.

Value: **$145.84 per share**; **$144.27 with net borrowing set to zero**.

### Period 1

| Line | O1 outcome | Company guidance | Q3 2026 annualized run rate excluding identified and timing items | Applicable target or contract |
|---|---:|---:|---:|---|
| Revenue | 406,524 | None | 452,656 | No numerical consolidated target; Uaru was expected in 4Q26 and Whiptail in 2027 |
| Common net margin | 9.952% | None | 15.469% adjusted | No numerical P1 margin target |
| Cash capex | 28,000 | 27,000–29,000 for 2026 | 28,008 | 28,000–32,000 annually for 2027–2030 |
| D&A | 29,000 | None | 27,212 | None |
| Effective tax rate | 26.0% | None | 26.0% | None |

Component check: the forward 319-day annualized rates required after the 46-day Q3 run-rate stub are revenue $399,871 million, common NI $36,194 million, a 9.051% margin, capex $27,999 million and D&A $29,258 million.

### Income schedule

| P | End date | Upstream revenue | Energy revenue | Chemical revenue | Specialty revenue | Consolidated revenue | Segment pretax | Corporate operating cost | Interest | Pretax income | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 124,312 | 365,043 | 39,832 | 27,795 | 406,524 | 62,331 | 4,472 | 1,028 | 56,831 | 14,776 | 1,598 | 40,457 |
| 2 | 2028-11-15 | 136,340 | 377,911 | 41,441 | 29,202 | 426,881 | 66,978 | 4,601 | 1,095 | 61,282 | 15,865 | 1,726 | 43,691 |
| 3 | 2029-11-15 | 149,531 | 391,232 | 43,115 | 30,679 | 448,516 | 71,954 | 4,734 | 1,166 | 66,054 | 17,027 | 1,863 | 47,164 |
| 4 | 2030-11-15 | 159,400 | 403,018 | 44,637 | 31,919 | 466,327 | 75,706 | 4,819 | 1,239 | 69,649 | 17,877 | 1,967 | 49,805 |
| 5 | 2031-11-15 | 166,652 | 413,093 | 45,985 | 33,046 | 480,775 | 78,503 | 4,861 | 1,315 | 72,327 | 18,483 | 2,046 | 51,797 |
| 6 | 2032-11-15 | 170,819 | 423,421 | 47,139 | 34,044 | 492,923 | 80,316 | 4,874 | 1,395 | 74,047 | 18,841 | 2,098 | 53,108 |
| 7 | 2033-11-15 | 173,338 | 434,006 | 48,322 | 35,072 | 504,103 | 81,657 | 4,873 | 1,479 | 75,306 | 19,077 | 2,137 | 54,092 |
| 8 | 2034-11-15 | 175,895 | 444,856 | 49,535 | 35,952 | 515,416 | 83,001 | 4,868 | 1,568 | 76,566 | 19,312 | 2,176 | 55,079 |
| 9 | 2035-11-15 | 180,292 | 455,978 | 50,779 | 36,854 | 528,308 | 84,896 | 4,872 | 1,667 | 78,356 | 19,676 | 2,230 | 56,450 |
| 10 | 2036-11-15 | 184,800 | 467,377 | 52,053 | 37,779 | 541,522 | 86,833 | 4,874 | 1,759 | 80,200 | 20,050 | 2,286 | 57,865 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvestment | Net investment | Net borrowing | Owner cash | PV | PP&E | NWC | Other operating net | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29,000 | 28,000 | 377 | 407 | (216) | (24) | 40,649 | 37,102 | 295,955 | 10,163 | (3,717) | 302,401 | 34,226 | 268,175 |
| 2 | 30,152 | 29,695 | 509 | 427 | 480 | 54 | 43,266 | 36,044 | 295,499 | 10,672 | (3,291) | 302,880 | 34,280 | 268,600 |
| 3 | 31,364 | 31,509 | 541 | 449 | 1,134 | 128 | 46,158 | 35,099 | 295,644 | 11,213 | (2,842) | 304,014 | 34,408 | 269,606 |
| 4 | 32,281 | 33,080 | 445 | 466 | 1,711 | 194 | 48,288 | 33,514 | 296,443 | 11,658 | (2,376) | 305,725 | 34,602 | 271,123 |
| 5 | 32,943 | 34,436 | 361 | 481 | 2,335 | 264 | 49,726 | 31,501 | 297,936 | 12,019 | (1,895) | 308,060 | 34,866 | 273,194 |
| 6 | 33,428 | 35,645 | 304 | 493 | 3,013 | 341 | 50,436 | 29,163 | 300,152 | 12,323 | (1,402) | 311,073 | 35,207 | 275,866 |
| 7 | 33,831 | 36,799 | 279 | 504 | 3,752 | 425 | 50,765 | 26,791 | 303,120 | 12,603 | (898) | 314,825 | 35,632 | 279,193 |
| 8 | 34,228 | 38,850 | 283 | 515 | 5,421 | 614 | 50,271 | 24,216 | 307,743 | 12,885 | (383) | 320,246 | 36,245 | 284,000 |
| 9 | 34,712 | 40,767 | 322 | 528 | 6,906 | 782 | 50,326 | 22,127 | 313,798 | 13,208 | 146 | 327,151 | 37,027 | 290,125 |
| 10 | 35,199 | 42,506 | 330 | 542 | 8,179 | 926 | 50,611 | 20,311 | 321,105 | 13,538 | 687 | 335,330 | 37,952 | 297,378 |

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth | 2.50% |
| Revenue | 555,060 |
| Common NI / margin | 59,311 / 10.686% |
| D&A | 36,079 |
| Capex | 43,569 |
| ΔWC | 338 |
| Other reinvestment | 555 |
| Net investment / net borrowing | 8,383 / 949 |
| Owner cash / margin | 51,877 / 9.346% |
| Reinvestment rate on opening terminal NOPAT | 14.1768% |
| `g ÷ reinvestment rate` | 17.6344% |
| Incremental NOPAT ÷ incremental invested capital | 17.6344% |
| PV periods 1–10 | 295,869 |
| Terminal value / PV | 734,798 / 294,882 |
| Excess assets | 4,153 |
| Unfloored equity value | 594,904 |
| Per-share value | **$145.84** |

Sensitivities: pre-fade period-7 ratios held thereafter, $150.69; `r = 8.56%`, $169.25; `r = 10.56%`, $128.20.

---

# O2 — Technology breakout

Central mechanism: core projects deliver while proprietary Permian recovery techniques, high-value products and the installed CCS network translate into materially higher volume, mix and segment returns. Owner cash is $59.7 billion in 2030 and $100.8 billion in the terminal year.

Value: **$245.65 per share**; **$243.22 with net borrowing set to zero**.

### Period 1

| Line | O2 outcome | Company guidance | Q3 2026 annualized run rate excluding identified and timing items | Applicable target or contract |
|---|---:|---:|---:|---|
| Revenue | 421,175 | None | 452,656 | No numerical P1 target; Uaru/Whiptail, CCS contracts and technology deployment inform segment drivers |
| Common net margin | 10.573% | None | 15.469% adjusted | No numerical P1 margin target |
| Cash capex | 30,000 | 27,000–29,000 for 2026 | 28,008 | 28,000–32,000 annually for 2027–2030 |
| D&A | 29,800 | None | 27,212 | None |
| Effective tax rate | 26.0% | None | 26.0% | None |

Forward 319-day annualized rates: revenue $416,636 million, common NI $40,855 million, margin 9.806%, capex $30,287 million and D&A $30,173 million.

### Income schedule

| P | End date | Upstream revenue | Energy revenue | Chemical revenue | Specialty revenue | Consolidated revenue | Segment pretax | Corporate operating cost | Interest | Pretax income | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 129,347 | 377,435 | 41,409 | 28,893 | 421,175 | 68,635 | 5,054 | 1,028 | 62,554 | 16,264 | 1,759 | 44,531 |
| 2 | 2028-11-15 | 145,839 | 394,608 | 44,567 | 31,393 | 449,851 | 77,890 | 5,198 | 1,106 | 71,585 | 18,533 | 2,016 | 51,037 |
| 3 | 2029-11-15 | 162,939 | 412,563 | 47,965 | 34,108 | 479,872 | 87,794 | 5,332 | 1,188 | 81,274 | 20,951 | 2,292 | 58,031 |
| 4 | 2030-11-15 | 180,373 | 431,334 | 51,130 | 36,709 | 510,481 | 98,163 | 5,445 | 1,278 | 91,441 | 23,470 | 2,583 | 65,388 |
| 5 | 2031-11-15 | 197,824 | 450,960 | 54,505 | 39,132 | 541,747 | 108,922 | 5,538 | 1,376 | 102,008 | 26,069 | 2,886 | 73,053 |
| 6 | 2032-11-15 | 212,908 | 469,167 | 57,544 | 41,313 | 569,834 | 119,023 | 5,572 | 1,486 | 111,966 | 28,489 | 3,172 | 80,304 |
| 7 | 2033-11-15 | 226,960 | 485,705 | 60,162 | 43,193 | 595,426 | 128,853 | 5,557 | 1,608 | 121,688 | 30,828 | 3,453 | 87,408 |
| 8 | 2034-11-15 | 239,613 | 502,827 | 62,591 | 44,937 | 620,187 | 138,445 | 5,513 | 1,744 | 131,189 | 33,089 | 3,728 | 94,372 |
| 9 | 2035-11-15 | 250,516 | 517,974 | 64,797 | 46,521 | 641,955 | 147,463 | 5,421 | 1,885 | 140,156 | 35,195 | 3,989 | 100,973 |
| 10 | 2036-11-15 | 259,346 | 533,578 | 66,749 | 47,922 | 662,228 | 155,893 | 5,298 | 2,008 | 148,587 | 37,147 | 4,235 | 107,205 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvestment | Net investment | Net borrowing | Owner cash | PV | PP&E | NWC | Other operating net | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29,800 | 30,000 | 1,586 | 1,053 | 2,839 | 321 | 42,013 | 38,347 | 297,155 | 11,372 | (3,071) | 305,456 | 34,571 | 270,884 |
| 2 | 31,291 | 32,700 | 774 | 1,125 | 3,308 | 374 | 48,103 | 40,075 | 298,564 | 12,146 | (1,946) | 308,763 | 34,946 | 273,818 |
| 3 | 32,806 | 35,584 | 811 | 1,200 | 4,788 | 542 | 53,785 | 40,898 | 301,341 | 12,957 | (747) | 313,551 | 35,488 | 278,064 |
| 4 | 34,289 | 38,600 | 826 | 1,276 | 6,414 | 726 | 59,700 | 41,435 | 305,652 | 13,783 | 529 | 319,965 | 36,213 | 283,751 |
| 5 | 35,742 | 41,756 | 844 | 1,354 | 8,213 | 930 | 65,770 | 41,665 | 311,667 | 14,627 | 1,884 | 328,178 | 37,143 | 291,035 |
| 6 | 36,914 | 44,754 | 758 | 1,425 | 10,023 | 1,134 | 71,416 | 41,294 | 319,507 | 15,386 | 3,308 | 338,201 | 38,277 | 299,923 |
| 7 | 37,860 | 47,634 | 691 | 1,489 | 11,954 | 1,353 | 76,807 | 40,536 | 329,281 | 16,077 | 4,797 | 350,154 | 39,630 | 310,524 |
| 8 | 38,693 | 48,445 | 669 | 1,550 | 11,970 | 1,355 | 83,757 | 40,346 | 339,032 | 16,745 | 6,347 | 362,124 | 40,985 | 321,139 |
| 9 | 39,284 | 48,486 | 588 | 1,605 | 11,394 | 1,290 | 90,869 | 39,953 | 348,233 | 17,333 | 7,952 | 373,518 | 42,275 | 331,244 |
| 10 | 39,734 | 47,802 | 547 | 1,656 | 10,272 | 1,163 | 98,096 | 39,367 | 356,302 | 17,880 | 9,608 | 383,790 | 43,437 | 340,353 |

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth | 2.75% |
| Revenue | 680,439 |
| Common NI / margin | 110,153 / 16.189% |
| D&A / capex | 40,826 / 49,188 |
| ΔWC / other reinvestment | 492 / 1,701 |
| Net investment / net borrowing | 10,554 / 1,195 |
| Owner cash / margin | 100,794 / 14.813% |
| Reinvestment rate | 9.7136% |
| RONIC by both methods | 28.3108% |
| PV periods 1–10 | 403,916 |
| Terminal value / PV | 1,480,085 / 593,972 |
| Excess assets | 4,153 |
| Unfloored equity value | 1,002,041 |
| Per-share value | **$245.65** |

Sensitivities: pre-fade ratios held, $233.96; `r = 8.56%`, $292.26; `r = 10.56%`, $211.18.

---

# O3 — Mature harvest

Central mechanism: approved projects proceed, but performance products and new businesses do not become material new moats; mature integrated assets and advantaged Upstream production are harvested with restrained investment. Owner cash is $35.1 billion in 2030.

Value: **$98.27 per share**; **$97.34 with net borrowing set to zero**.

### Period 1

| Line | O3 outcome | Company guidance | Q3 2026 annualized run rate excluding identified and timing items | Applicable target or contract |
|---|---:|---:|---:|---|
| Revenue | 383,254 | None | 452,656 | Approved project starts remain, without additional technology contribution |
| Common net margin | 8.003% | None | 15.469% adjusted | None |
| Cash capex | 27,000 | 27,000–29,000 for 2026 | 28,008 | 28,000–32,000 annually for 2027–2030 |
| D&A | 28,500 | None | 27,212 | None |
| Effective tax rate | 26.0% | None | 26.0% | None |

Forward 319-day annualized rates: revenue $373,246 million, common NI $24,995 million, margin 6.697%, capex $26,855 million and D&A $28,686 million.

### Income schedule

| P | End date | Upstream revenue | Energy revenue | Chemical revenue | Specialty revenue | Consolidated revenue | Segment pretax | Corporate operating cost | Interest | Pretax income | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 115,801 | 345,035 | 37,504 | 26,716 | 383,254 | 48,709 | 4,599 | 1,028 | 43,083 | 11,201 | 1,211 | 30,670 |
| 2 | 2028-11-15 | 121,660 | 353,695 | 38,637 | 27,795 | 395,460 | 50,776 | 4,702 | 1,088 | 44,986 | 11,646 | 1,267 | 32,073 |
| 3 | 2029-11-15 | 127,816 | 362,573 | 39,804 | 28,918 | 408,098 | 52,912 | 4,806 | 1,154 | 46,951 | 12,103 | 1,324 | 33,524 |
| 4 | 2030-11-15 | 132,980 | 369,825 | 40,803 | 29,792 | 418,523 | 54,647 | 4,883 | 1,219 | 48,545 | 12,460 | 1,371 | 34,714 |
| 5 | 2031-11-15 | 136,996 | 377,221 | 41,619 | 30,691 | 428,104 | 56,059 | 4,947 | 1,285 | 49,827 | 12,734 | 1,410 | 35,684 |
| 6 | 2032-11-15 | 139,736 | 384,766 | 42,451 | 31,462 | 436,780 | 57,110 | 4,999 | 1,351 | 50,760 | 12,916 | 1,438 | 36,406 |
| 7 | 2033-11-15 | 141,105 | 392,461 | 43,300 | 32,251 | 444,594 | 57,818 | 5,039 | 1,418 | 51,362 | 13,012 | 1,457 | 36,893 |
| 8 | 2034-11-15 | 142,488 | 400,310 | 44,166 | 32,896 | 452,437 | 58,520 | 5,077 | 1,485 | 51,957 | 13,105 | 1,476 | 37,376 |
| 9 | 2035-11-15 | 144,611 | 408,316 | 45,049 | 33,554 | 460,956 | 59,420 | 5,122 | 1,564 | 52,735 | 13,242 | 1,501 | 37,992 |
| 10 | 2036-11-15 | 147,503 | 416,483 | 45,950 | 34,225 | 470,175 | 60,518 | 5,172 | 1,637 | 53,709 | 13,427 | 1,531 | 38,751 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvestment | Net investment | Net borrowing | Owner cash | PV | PP&E | NWC | Other operating net | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 28,500 | 27,000 | (971) | 383 | (2,088) | (236) | 32,521 | 29,684 | 295,455 | 8,815 | (3,741) | 300,529 | 34,014 | 266,515 |
| 2 | 29,216 | 27,830 | 281 | 395 | (709) | (80) | 32,702 | 27,244 | 294,069 | 9,096 | (3,345) | 299,820 | 33,933 | 265,886 |
| 3 | 29,952 | 28,689 | 291 | 408 | (564) | (64) | 34,024 | 25,872 | 292,807 | 9,386 | (2,937) | 299,256 | 33,870 | 265,386 |
| 4 | 30,514 | 29,391 | 240 | 419 | (465) | (53) | 35,127 | 24,380 | 291,683 | 9,626 | (2,519) | 298,791 | 33,817 | 264,974 |
| 5 | 31,005 | 30,031 | 220 | 428 | (325) | (37) | 35,973 | 22,788 | 290,710 | 9,846 | (2,091) | 298,465 | 33,780 | 264,685 |
| 6 | 31,422 | 30,607 | 200 | 437 | (178) | (20) | 36,564 | 21,142 | 289,895 | 10,046 | (1,654) | 298,288 | 33,760 | 264,528 |
| 7 | 31,768 | 31,122 | 180 | 445 | (22) | (3) | 36,913 | 19,481 | 289,249 | 10,226 | (1,209) | 298,265 | 33,757 | 264,508 |
| 8 | 32,109 | 33,594 | 180 | 452 | 2,118 | 240 | 35,498 | 17,100 | 290,734 | 10,406 | (757) | 300,383 | 33,997 | 266,386 |
| 9 | 32,490 | 35,983 | 196 | 461 | 4,150 | 470 | 34,312 | 15,086 | 294,226 | 10,602 | (296) | 304,533 | 34,467 | 270,066 |
| 10 | 32,912 | 38,321 | 212 | 470 | 6,091 | 689 | 33,350 | 13,384 | 299,635 | 10,814 | 174 | 310,623 | 35,156 | 275,467 |

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth | 2.00% |
| Revenue | 479,578 |
| Common NI / margin | 39,526 / 8.242% |
| D&A / capex | 33,570 / 39,087 |
| ΔWC / other reinvestment | 216 / 480 |
| Net investment / borrowing | 6,212 / 703 |
| Owner cash / margin | 34,017 / 7.093% |
| Reinvestment rate | 15.5575% |
| RONIC by both methods | 12.8556% |
| PV periods 1–10 | 216,160 |
| Terminal value / PV | 449,958 / 180,572 |
| Excess assets | 4,153 |
| Unfloored equity value | 400,885 |
| Per-share value | **$98.27** |

Sensitivities: pre-fade ratios held, $106.06; `r = 8.56%`, $112.34; `r = 10.56%`, $87.45.

---

# O4 — Execution drag

Central mechanism: project delays, cost overruns, weaker utilization and incomplete structural savings suppress margins while capital commitments continue. It remains an operating-impairment outcome, not default or restructuring.

Value: **$56.54 per share**; **$55.86 with net borrowing set to zero**.

### Period 1

| Line | O4 outcome | Company guidance | Q3 2026 annualized run rate excluding identified and timing items | Applicable target or contract |
|---|---:|---:|---:|---|
| Revenue | 365,024 | None | 452,656 | Approved projects remain but are delayed or operate below plan |
| Common net margin | 5.308% | None | 15.469% adjusted | None |
| Cash capex | 29,000 | 27,000–29,000 for 2026 | 28,008 | 28,000–32,000 annually for 2027–2030 |
| D&A | 29,800 | None | 27,212 | None |
| Effective tax rate | 26.0% | None | 26.0% | None |

Forward 319-day annualized rates: revenue $352,387 million, common NI $12,074 million, margin 3.426%, capex $29,143 million and D&A $30,173 million.

### Income schedule

| P | End date | Upstream revenue | Energy revenue | Chemical revenue | Specialty revenue | Consolidated revenue | Segment pretax | Corporate operating cost | Interest | Pretax income | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 108,921 | 331,094 | 34,894 | 25,134 | 365,024 | 34,452 | 6,205 | 1,028 | 27,219 | 7,077 | 765 | 19,377 |
| 2 | 2028-11-15 | 108,910 | 334,405 | 34,891 | 25,386 | 367,615 | 35,067 | 6,127 | 1,107 | 27,833 | 7,206 | 784 | 19,844 |
| 3 | 2029-11-15 | 107,800 | 334,372 | 34,535 | 25,383 | 366,526 | 35,332 | 5,987 | 1,179 | 28,167 | 7,261 | 794 | 20,112 |
| 4 | 2030-11-15 | 107,789 | 334,338 | 34,531 | 25,637 | 366,682 | 35,880 | 5,867 | 1,252 | 28,761 | 7,382 | 812 | 20,567 |
| 5 | 2031-11-15 | 108,867 | 337,682 | 34,877 | 26,023 | 370,443 | 36,778 | 5,804 | 1,329 | 29,646 | 7,576 | 839 | 21,231 |
| 6 | 2032-11-15 | 109,955 | 341,059 | 35,402 | 26,415 | 374,371 | 37,695 | 5,740 | 1,409 | 30,545 | 7,772 | 865 | 21,908 |
| 7 | 2033-11-15 | 111,610 | 346,192 | 35,934 | 26,812 | 380,003 | 38,796 | 5,700 | 1,494 | 31,603 | 8,006 | 897 | 22,700 |
| 8 | 2034-11-15 | 113,290 | 351,402 | 36,475 | 27,216 | 385,719 | 39,923 | 5,657 | 1,583 | 32,683 | 8,243 | 929 | 23,511 |
| 9 | 2035-11-15 | 114,995 | 356,690 | 37,024 | 27,625 | 391,521 | 41,074 | 5,612 | 1,674 | 33,788 | 8,485 | 962 | 24,342 |
| 10 | 2036-11-15 | 116,726 | 362,058 | 37,581 | 28,041 | 397,410 | 42,251 | 5,564 | 1,747 | 34,940 | 8,735 | 996 | 25,209 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvestment | Net investment | Net borrowing | Owner cash | PV | PP&E | NWC | Other operating net | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29,800 | 29,000 | 2,990 | 913 | 3,102 | 351 | 16,626 | 15,175 | 296,155 | 12,776 | (3,211) | 305,719 | 34,601 | 271,118 |
| 2 | 29,740 | 29,546 | (114) | 878 | 570 | 65 | 19,338 | 16,110 | 295,961 | 12,662 | (2,333) | 306,290 | 34,666 | 271,624 |
| 3 | 29,382 | 29,798 | (241) | 835 | 1,010 | 114 | 19,216 | 14,612 | 296,377 | 12,421 | (1,498) | 307,299 | 34,780 | 272,519 |
| 4 | 29,124 | 30,150 | (198) | 794 | 1,622 | 184 | 19,128 | 13,276 | 297,402 | 12,223 | (704) | 308,921 | 34,964 | 273,958 |
| 5 | 29,149 | 30,802 | (80) | 761 | 2,334 | 264 | 19,161 | 12,139 | 299,055 | 12,142 | 58 | 311,255 | 35,228 | 276,027 |
| 6 | 29,182 | 31,475 | (79) | 728 | 2,941 | 333 | 19,299 | 11,159 | 301,348 | 12,063 | 786 | 314,196 | 35,561 | 278,636 |
| 7 | 29,341 | 32,300 | (30) | 697 | 3,626 | 410 | 19,484 | 10,283 | 304,307 | 12,033 | 1,482 | 317,822 | 35,971 | 281,851 |
| 8 | 29,498 | 32,539 | (33) | 664 | 3,672 | 416 | 20,254 | 9,757 | 307,348 | 12,000 | 2,146 | 321,495 | 36,387 | 285,108 |
| 9 | 29,653 | 32,609 | (37) | 631 | 3,550 | 402 | 21,194 | 9,318 | 310,304 | 11,963 | 2,777 | 325,045 | 36,788 | 288,256 |
| 10 | 29,806 | 32,501 | (41) | 596 | 3,250 | 368 | 22,326 | 8,960 | 312,999 | 11,922 | 3,373 | 328,295 | 37,156 | 291,139 |

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth | 1.00% |
| Revenue | 401,384 |
| Common NI / margin | 25,461 / 6.343% |
| D&A / capex | 30,104 / 32,665 |
| ΔWC / other reinvestment | 119 / 602 |
| Net investment / borrowing | 3,283 / 372 |
| Owner cash / margin | 22,550 / 5.618% |
| Reinvestment rate | 12.4027% |
| RONIC by both methods | 8.0628% |
| PV periods 1–10 | 120,789 |
| Terminal value / PV | 263,430 / 105,717 |
| Excess assets | 4,153 |
| Unfloored equity value | 230,659 |
| Per-share value | **$56.54** |

Sensitivities: pre-fade ratios held, $53.50; `r = 8.56%`, $64.17; `r = 10.56%`, $50.53.

---

# O5 — Demand reset

Central mechanism: a sustained demand and substitution shock contracts fuels and chemical volumes and prevents nominal price recovery. The company harvests assets and releases working capital; it does not default.

Value: **$29.81 per share**; **$30.17 with net borrowing set to zero**. The no-borrowing value is slightly higher because the base case’s capital contraction requires debt repayment, which is negative net borrowing under the policy bridge.

### Period 1

| Line | O5 outcome | Company guidance | Q3 2026 annualized run rate excluding identified and timing items | Applicable target or contract |
|---|---:|---:|---:|---|
| Revenue | 349,109 | None | 452,656 | Existing contracts remain, but market demand and utilization reset |
| Common net margin | 2.849% | None | 15.469% adjusted | None |
| Cash capex | 26,000 | 27,000–29,000 for 2026 | 28,008 | Below the 28,000–32,000 2027–2030 plan because this outcome cuts discretionary investment |
| D&A | 29,800 | None | 27,212 | None |
| Effective tax rate | 26.0% | None | 26.0% | None |

Forward 319-day annualized rates: revenue $334,178 million, common NI $1,284 million, margin 0.384%, capex $25,710 million and D&A $30,173 million.

### Income schedule

| P | End date | Upstream revenue | Energy revenue | Chemical revenue | Specialty revenue | Consolidated revenue | Segment pretax | Corporate operating cost | Interest | Pretax income | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 104,186 | 316,680 | 32,725 | 24,619 | 349,109 | 23,728 | 8,728 | 1,028 | 13,972 | 3,633 | 393 | 9,947 |
| 2 | 2028-11-15 | 101,060 | 300,846 | 31,416 | 24,126 | 333,977 | 22,806 | 7,978 | 1,078 | 13,750 | 3,560 | 387 | 9,803 |
| 3 | 2029-11-15 | 97,018 | 282,795 | 30,160 | 23,644 | 316,607 | 21,705 | 7,212 | 1,135 | 13,358 | 3,443 | 377 | 9,538 |
| 4 | 2030-11-15 | 94,107 | 268,656 | 29,255 | 23,407 | 303,348 | 20,867 | 6,573 | 1,190 | 13,105 | 3,364 | 370 | 9,371 |
| 5 | 2031-11-15 | 92,225 | 257,909 | 28,670 | 23,173 | 293,546 | 20,239 | 6,034 | 1,242 | 12,963 | 3,313 | 367 | 9,284 |
| 6 | 2032-11-15 | 91,303 | 250,172 | 28,383 | 23,173 | 287,026 | 19,825 | 5,581 | 1,292 | 12,952 | 3,296 | 367 | 9,290 |
| 7 | 2033-11-15 | 91,303 | 245,169 | 28,383 | 23,173 | 283,379 | 19,586 | 5,195 | 1,338 | 13,052 | 3,307 | 370 | 9,375 |
| 8 | 2034-11-15 | 91,303 | 242,717 | 28,383 | 23,173 | 281,592 | 19,377 | 4,850 | 1,382 | 13,145 | 3,315 | 374 | 9,456 |
| 9 | 2035-11-15 | 91,303 | 242,717 | 28,383 | 23,173 | 281,592 | 19,201 | 4,537 | 1,432 | 13,232 | 3,323 | 377 | 9,533 |
| 10 | 2036-11-15 | 91,303 | 242,717 | 28,383 | 23,173 | 281,592 | 19,024 | 4,224 | 1,472 | 13,329 | 3,332 | 380 | 9,617 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvestment | Net investment | Net borrowing | Owner cash | PV | PP&E | NWC | Other operating net | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29,800 | 26,000 | (2,804) | 1,746 | (4,858) | (550) | 14,255 | 13,011 | 293,155 | 6,982 | (2,378) | 297,759 | 33,700 | 264,059 |
| 2 | 28,309 | 24,346 | (303) | 1,559 | (2,708) | (306) | 12,204 | 10,167 | 289,191 | 6,680 | (820) | 295,051 | 33,394 | 261,657 |
| 3 | 26,648 | 22,579 | (347) | 1,372 | (3,045) | (345) | 12,238 | 9,306 | 285,122 | 6,332 | 552 | 292,006 | 33,049 | 258,957 |
| 4 | 25,352 | 21,155 | (265) | 1,213 | (3,249) | (368) | 12,252 | 8,504 | 280,925 | 6,067 | 1,765 | 288,757 | 32,681 | 256,076 |
| 5 | 24,358 | 20,008 | (196) | 1,076 | (3,470) | (393) | 12,361 | 7,831 | 276,575 | 5,871 | 2,842 | 285,288 | 32,289 | 252,999 |
| 6 | 23,646 | 19,110 | (130) | 957 | (3,710) | (420) | 12,579 | 7,274 | 272,039 | 5,741 | 3,799 | 281,578 | 31,869 | 249,709 |
| 7 | 23,177 | 18,420 | (73) | 850 | (3,980) | (450) | 12,905 | 6,811 | 267,282 | 5,668 | 4,649 | 277,598 | 31,418 | 246,180 |
| 8 | 22,863 | 19,585 | (36) | 751 | (2,563) | (290) | 11,729 | 5,650 | 264,004 | 5,632 | 5,400 | 275,036 | 31,128 | 243,907 |
| 9 | 22,695 | 20,793 | — | 657 | (1,245) | (141) | 10,637 | 4,677 | 262,102 | 5,632 | 6,057 | 273,791 | 30,987 | 242,803 |
| 10 | 22,527 | 21,964 | — | 563 | — | — | 9,617 | 3,859 | 261,539 | 5,632 | 6,620 | 273,791 | 30,987 | 242,803 |

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth | 0.00% |
| Revenue | 281,592 |
| Common NI / margin | 9,617 / 3.415% |
| D&A / capex | 22,527 / 21,964 |
| ΔWC / other reinvestment | — / 563 |
| Net investment / borrowing | — / — |
| Owner cash / margin | 9,617 / 3.415% |
| Reinvestment rate / RONIC | Not meaningful at zero growth and zero net investment |
| PV periods 1–10 | 77,088 |
| Terminal value / PV | 100,591 / 40,368 |
| Excess assets | 4,153 |
| Unfloored equity value | 121,610 |
| Per-share value | **$29.81** |

Sensitivities: pre-fade ratios held, $33.59; `r = 8.56%`, $32.84; `r = 10.56%`, $27.34.

---

## Assumption register

`SF` means sourced fact, `D` derived amount and `J` judgment.

| ID | Type | Definition, units and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | SF/D | `r = 0.0515 + 0.0441 = 0.0956` | All | Treasury 10-year observed 2026-11-13 and Damodaran ERP dated 2026-11-01. No beta or additional premium is included. |
| A2 | SF/D/J | Shares 4,079.222444m; excess cash $4,153m = $12,153m cash − $8,000m minimum operating cash | All | Latest cover-page shares; filing says basic and diluted EPS counts were identical. Minimum cash is the Research-stage operating-liquidity judgment. |
| A3 | SF/D | Opening debt $34,250m; total equity including NCI $272,520m; operating IC $302,617m; `L=11.3179365%` | All | September 30 balance sheet. IC includes consolidated NCI funding because the model forecasts consolidated operations before deducting NCI. |
| A4 | SF/D | Q3 annual segment revenue bases: Upstream 124,624; Energy 430,272; Chemical 38,664; Specialty 26,716 | All | Q3 segment revenue including intersegment sales, annualized. Consolidated revenue equals gross segment revenue less a 27.114% intersegment elimination rate plus corporate revenue. |
| A5 | J | P1 volume × price/mix factors, U/E/C/S: O1 `1.05×.95 / 1.01×.84 / 1.02×1.01 / 1.02×1.02`; O2 `1.07×.97 / 1.02×.86 / 1.05×1.02 / 1.05×1.03`; O3 `1.01×.92 / .99×.81 / 1×.97 / 1×1`; O4 `.95×.92 / .95×.81 / .95×.95 / .96×.98`; O5 `.95×.88 / .92×.80 / .92×.92 / .95×.97` | By outcome | Central judgments conditioned on each retained mechanism. Q3 refining margins were above the historical range, natural-gas prices above the range, and chemical margins below the range, making a single Q3 annualization unsuitable. |
| A6 | J | P2–P10 volume growth, U/E/C/S: O1 U `7,7,4,2,0,-1,-1,0,0%`, E `1,1,.5,0…%`, C `2,2,1.5,1,.5…%`, S `3,3,2,1.5,1,1,.5,.5,.5%`; O2 U `10,9,8,7,5,4,3,2,1%`, E `2,2,2,2,1.5,1,1,.5,.5%`, C `5,5,4,4,3,2,1.5,1,.5%`, S `6,6,5,4,3,2,1.5,1,.5%`; O3 U `3,3,2,1,0,-1,-1,-.5,0%`, modest or zero Product growth; O4 initial declines followed by 0–0.5%; O5 multiyear declines fading to zero | By outcome | O1/O2 are anchored to the 5.5 million boe/day 2030 production plan, Permian growth, approved Guyana developments and high-value products. O3–O5 vary the causal mechanism, not a uniform sales ladder. |
| A7 | J | Price/mix growth: O1 2.5% Upstream/Energy and 2.0% Chemical/Specialty; O2 2.5%; O3 2.0%; O4 1.0%; O5 0% | By outcome | Management’s constant-price convention assumes 2.5% inflation. Lower figures represent mature, execution-drag and demand-reset mechanisms. |
| A8 | J | Segment pretax margins P1→P10, U/E/C/S: O1 `32→28%, 4→5%, 6→8%, 20→20%`; O2 `33→38%, 4.5→7%, 7→12%, 21→25%`; O3 `28→24%, 3→4%, 3→5%, 18→18%`; O4 `22→22%, 2→3%, 1→4%, 14→15%`; O5 `18→14%, 1→1.5%, −2→1%, 10→10%` | By outcome | Q3 segment pretax results, five-year history and the outcome mechanisms. SBC remains expensed in these margins and is never added back. |
| A9 | J/SF | Tax fades from 26% in P1 to 25% in P10; NCI is 3.8% of positive income after tax | All | Q3 reported effective tax rate was 26%; NCI approximates its Q3 share of consolidated after-tax earnings. |
| A10 | SF/J | P1 D&A $28.5–29.8bn; terminal D&A/revenue 6.0%–8.0% | By outcome | Historical D&A/revenue was 7.21%, 5.81%, 5.99%, 6.71% and 7.82% in 2021–2025; Q3 annualized D&A was $27.212bn. |
| A11 | SF/J | P1 capex $26–30bn; P2–P7 moves toward outcome ratios; P8–P10 fades to the capex that makes terminal invested capital grow at `g` | By outcome | Five-year cash/PPE capex ratios were 4.23%, 4.45%, 6.36%, 6.95% and 8.54%; company guidance is $27–29bn for 2026 and $28–32bn annually in 2027–2030. |
| A12 | SF/D/J | Opening operating NWC $9,786m; target NWC/revenue: O1 2.5%, O2 2.7%, O3 2.3%, O4 3.5% fading to 3.0%, O5 2.0% | By outcome | Opening amount is receivables, inventory and other current assets less accounts payable and income-tax payable. Historical WC investment was volatile, from −1.46% to 2.33% of revenue. |
| A13 | J | Other reinvestment/revenue: O1/O3 0.10%; O2 0.25%; O4 0.25%→0.15%; O5 0.50%→0.20% | By outcome | Captures investments and advances not represented by PP&E or operating WC; uncertain because the filing aggregates several investing flows. |
| A14 | SF/J | Interest rates on opening debt: 3.0%, 3.2%, 3.4%, 3.6%, 3.8%, 4.0%, 4.2%, 4.4%, 4.6%, 4.75% | All | Q3 annualized recorded interest was below 3% of debt, 2025 short-term borrowings averaged 3.8%, and filed long-dated coupons span roughly 0.5%–6.75%. The fade reflects scheduled refinancing. |
| A15 | J | Terminal `g`: O1 2.5%, O2 2.75%, O3 2.0%, O4 1.0%, O5 0% | By outcome | O1 equals management’s long-run inflation convention. O2 includes continuing high-value mix; O3–O5 reflect progressively weaker nominal demand. All are well below `r`. |
| A16 | D/J | Terminal capex is solved as `D&A + g×opening IC − ΔWC − other reinvestment` | All | Makes the terminal balance sheet and reinvestment-rate method internally consistent. Period-7-ratios-held values show the alternative without the P8–P10 fade. |
| A17 | J | No balance-sheet adjustment from 2026-09-30 to the valuation date | All | No later balance sheet was filed. Cash generated after September 30 is assumed offset by normal working-capital movements, distributions and financing through November 15; it is neither included as excess cash nor as a future receipt. |
| A18 | SF/J | Common `L` in all outcomes | All | At Q3 the company reported $7.4bn undrawn short-term and $0.3bn undrawn long-term committed facilities and stated that internally generated funds are supplemented by long- and short-term debt. No filing evidence supports a different lender-provided share for any retained non-default outcome. |

## Period-1 threshold explanations

- Q3 adjusted earnings annualize to $70.020 billion and a 15.469% margin, but the filing says refining margins were above their historical range because of unavailable capacity, international gas prices were above the range, and chemical margins remained below their range. Every outcome therefore moves more than 10% away from the adjusted Q3 margin.
- O1 revenue is 10.2% below the Q3 run rate; O3, O4 and O5 are 15.3%, 19.4% and 22.9% below. These are produced by explicit segment price/mix and volume assumptions rather than a consolidated haircut.
- O2’s $30 billion P1 capex is 7.1% above the $28 billion midpoint of 2026 guidance but equals the midpoint of management’s $28–32 billion 2027–2030 target; the period is mostly 2027.
- O4’s $29 billion capex is 3.6% above the 2026 midpoint because the mechanism assumes committed projects continue despite weaker revenue and margins.
- O5’s $26 billion capex is more than 10% below the $30 billion midpoint of the 2027–2030 target because a persistent demand reset causes management to cut discretionary investment and allow PP&E to decline.

## Financing, terminal returns and moat support

The filing supports one common lender-provided share rather than outcome-specific leverage. The September balance sheet supplied debt of $34.250 billion and total equity including NCI of $272.520 billion. Removing only the separately valued $4.153 billion of excess cash produces $302.617 billion of operating invested capital and `L=11.3179365%`.

O1, O2 and O3 have terminal returns on new capital above `r`:

- O1’s 17.63% and O3’s 12.86% are supported by the Research-stage structural moats that remain beyond period 10: licensed, exclusive participation in the Stabroek resource and the cost and efficient-scale advantages of the installed integrated refining, chemical, logistics and Upstream system. The erosion conditions are resource depletion, fiscal or licence changes, substitution and rival process replication.
- O2’s 28.31% additionally requires the outcome-dependent process-power moat to be realized: proprietary Permian recovery methods, differentiated high-value products and the installed CO₂ transportation/storage network must continue to produce benefits competitors cannot imitate economically. This return is not assumed in the other outcomes.
- O4’s terminal RONIC is only 8.06%, below `r`; no excess-return moat is required.
- O5 has zero growth and zero net investment, so a terminal RONIC is not meaningful.

## Sources

All were retrieved 2026-11-15 between 02:40 and 02:55 CST.

1. U.S. Department of the Treasury, *Daily Treasury Par Yield Curve Rates*, 2026 table, row “11/13/2026,” column “10-year,” 5.15%. [Treasury data](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).

2. Aswath Damodaran, NYU Stern, *Equity Risk Premiums (Data, Updates and Papers)*, “Implied ERP on November 1, 2026,” trailing-12-month adjusted payout, 4.41%. [Damodaran data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

3. ExxonMobil Holdings Corporation, *Form 10-Q for the quarter ended September 30, 2026*, accession 0002115436-26-000020: cover page; pp. 3–6 condensed statements; p. 8 EPS; pp. 9–11 segment note; p. 17 derivatives; pp. 19–34 MD&A, including pp. 20, 34 liquidity, capex and tax tables. [Q3 2026 Form 10-Q](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/0002115436-26-000020.pdf).

4. ExxonMobil, *ExxonMobil Announces Third-Quarter 2026 Results*, Exhibit 99.1 dated October 30, 2026: p. 1 results summary; p. 3 segment earnings and volumes; pp. 7–8 cash capex; pp. 10–11 adjusting-item reconciliations. [Q3 earnings release](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000018/livef8k3q26991.htm).

5. ExxonMobil, *2025 Annual Report*: financial statements and notes, pp. 77–108; Note 12, pp. 99–101, debt coupons, maturities and facilities; supplemental definitions and plan reconciliations, pp. 131–133; corporate-plan summary, p. 139. [2025 Annual Report](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0001193125-26-147617/d46748dars.pdf).

6. ExxonMobil, *ExxonMobil raises its 2030 Plan – transformation delivering higher earnings, stronger cash flow, and greater returns*, December 9, 2025: $25bn earnings growth, $35bn cash-flow growth, 5.5 million boe/day production, 65% advantaged production, Permian target, Product Solutions targets and 2027–2030 capex. [Corporate Plan release](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation).

7. ExxonMobil, *ExxonMobil advances next phase of Guyana development with Longtail*, November 12, 2026: final investment decision, $12.5bn investment, 2030 expected start, 250,000 bpd condensate capacity, Uaru and Whiptail timing. [Longtail release](https://corporate.exxonmobil.com/news/news-releases/2026/1112-exxonmobil-advances-next-phase-of-guyana-development-with-longtail).

8. ExxonMobil, *Annual reports*, filings for fiscal 2021–2025; statements of income, cash flows, PPE additions, SBC notes and operating working-capital disclosures used for the five-year ratios in A10–A12. [Annual-report filing index](https://investor.exxonmobil.com/sec-filings/annual-reports).

## Valuation summary and sensitivities

| ID | Value at 9.56% | No net borrowing | Pre-fade ratios held | Value at 8.56% | Value at 10.56% | Unfloored equity value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $145.84 | $144.27 | $150.69 | $169.25 | $128.20 | $594.904bn |
| O2 | $245.65 | $243.22 | $233.96 | $292.26 | $211.18 | $1,002.041bn |
| O3 | $98.27 | $97.34 | $106.06 | $112.34 | $87.45 | $400.885bn |
| O4 | $56.54 | $55.86 | $53.50 | $64.17 | $50.53 | $230.659bn |
| O5 | $29.81 | $30.17 | $33.59 | $32.84 | $27.34 | $121.610bn |
| Probability-weighted | **$128.72** | **$127.42** | **$131.31** | **$149.53** | **$113.02** | — |

The $128.72 weighted amount is a scenario value, not a statistical expectation or a market-price-derived result.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — Full DCF added; earlier margin shorthand replaced by reproduced owner-cash bridge | O1 | 44% → 44% | N/A → $145.84 |
| M2 — Full DCF added; earlier margin shorthand replaced by reproduced owner-cash bridge | O2 | 12% → 12% | N/A → $245.65 |
| M3 — Full DCF added; earlier margin shorthand replaced by reproduced owner-cash bridge | O3 | 27% → 27% | N/A → $98.27 |
| M4 — Full DCF added; earlier margin shorthand replaced by reproduced owner-cash bridge | O4 | 13% → 13% | N/A → $56.54 |
| M5 — Full DCF added; earlier margin shorthand replaced by reproduced owner-cash bridge | O5 | 4% → 4% | N/A → $29.81 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core delivery | 44% | $145.84 |
| O2 | Technology breakout | 12% | $245.65 |
| O3 | Mature harvest | 27% | $98.27 |
| O4 | Execution drag | 13% | $56.54 |
| O5 | Demand reset | 4% | $29.81 |
|  | **Probability-weighted scenario value** | **100%** | **$128.72** |