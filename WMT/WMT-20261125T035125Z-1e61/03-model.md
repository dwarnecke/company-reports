# Walmart Inc. (Nasdaq: WMT) — model stage

**Constants:** `r = 0.0932 = 0.0491` nominal 10-year Treasury par yield on November 24, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/24/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) `+ 0.0441` November 1, 2026 trailing-12-month adjusted-payout implied U.S. equity-risk premium ([Aswath Damodaran, NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 24, 2026; diluted shares **7,952 million**; excess assets **$4,445 million**; `L = 37.5860%`; units below are **USD millions except per-share amounts and percentages**.

All sources were retrieved November 24, 2026. Forecast figures are judgments or derived calculations unless expressly identified as sourced. The calculation record is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/workings/03-model-dcf.ps1). It uses `[decimal]` arithmetic, begins with a successful `2 + 2 = 4` check, builds discount factors by repeated division, confirms that probabilities total 1.00, and verifies a zero balance-sheet difference in every period.

## Outcome schedules

### Period 1 construction

Period 1 runs from November 24, 2026 to November 24, 2027. It contains 68/92 of estimated Q4 FY2027, the first nine months of FY2028, and 24/92 of Q4 FY2028. This avoids projecting from the TTM baseline.

The common FY2027 bridge uses reported nine-month segment revenue plus judgmental Q4 growth of 4.0% for Walmart U.S., 8.0% for International and 6.3% for Sam’s. It produces FY2027 revenue of $754,819 million: Walmart U.S. $505,047 million, International $146,738 million, Sam’s $102,952 million and corporate/other $82 million. Estimated Q4 revenue growth is about 5.1%, consistent with management’s 4.9%–5.2% constant-currency full-year net-sales guidance after allowing for the favorable reported-currency effect already present in nine-month results. Management also guided to 8.0%–8.6% adjusted operating-income growth, a 23.5%–24.5% tax rate and capex near 4% of net sales. ([Walmart, Q3 FY2027 earnings release, p. 5](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).)

No balance sheet later than October 31, 2026 was available. Undisclosed cash movements between October 31 and November 24 are therefore not invented: the model starts from the October 31 balances, includes the ensuing 24 days in period 1, and normalizes seasonal working capital through each outcome’s operating ratios.

### O1 — Flywheel compounds, probability 0.30

Digital delivery density, marketplace, advertising and membership reinforce retail traffic. Gross margin rises from 24.70% to 25.40%; segment operating leverage raises consolidated margin from 4.51% to 5.10%.

The period-specific margin rationale is:

- P1–P2: current e-commerce economics, advertising and membership mix offset depreciation and delivery investment.
- P3–P4: automation and order density begin lowering unit cost while service revenue continues gaining mix.
- P5–P7: rollout spending moderates and corporate cost falls from 0.40% to 0.35% of revenue.
- P8–P10: margin stops at 5.10%; no further expansion is assumed after the flywheel matures.

Management’s statement that U.S. e-commerce excluding advertising is approaching breakeven supports the direction, but its refusal to annualize the latest gross-margin improvement prevents a faster margin step-up. ([Walmart-hosted Q3 FY2027 transcript, pp. 8–12](https://stock.walmart.com/_assets/_6eff40d47b6de9e4a6d86158aa985c07/walmart/db/938/10001/transcript_management_call/Earnings_Transcript_%28FY27_Q3%29.pdf).)

#### Revenue and margins

| P | Date | Walmart U.S. | International | Sam’s | Corporate | Revenue | Gross margin | Operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 527,333 | 154,979 | 108,398 | 83 | 790,793 | 24.70% | 4.51% |
| 2 | 2028-11-24 | 557,918 | 166,603 | 115,986 | 85 | 840,592 | 24.80% | 4.60% |
| 3 | 2029-11-24 | 590,277 | 178,265 | 123,873 | 87 | 892,502 | 24.90% | 4.71% |
| 4 | 2030-11-24 | 622,742 | 189,852 | 131,925 | 88 | 944,608 | 25.00% | 4.81% |
| 5 | 2031-11-24 | 653,880 | 200,864 | 139,576 | 90 | 994,410 | 25.10% | 4.92% |
| 6 | 2032-11-24 | 683,958 | 210,907 | 146,555 | 92 | 1,041,512 | 25.20% | 5.02% |
| 7 | 2033-11-24 | 712,684 | 220,398 | 153,150 | 94 | 1,086,326 | 25.30% | 5.07% |
| 8 | 2034-11-24 | 739,766 | 229,213 | 159,276 | 96 | 1,128,351 | 25.40% | 5.10% |
| 9 | 2035-11-24 | 766,398 | 237,924 | 165,169 | 98 | 1,169,588 | 25.40% | 5.10% |
| 10 | 2036-11-24 | 793,222 | 246,251 | 170,950 | 100 | 1,210,522 | 25.40% | 5.10% |

#### Income to common

SG&A includes SBC; SBC is not added back to owner cash flow.

| P | Net sales | Member/other | Cost of sales | SG&A incl. SBC | SBC within SG&A | Operating income | Interest | Pretax | Tax | Consolidated NI | NCI | NI to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 781,304 | 9,490 | 588,322 | 166,839 | 3,954 | 35,633 | 2,893 | 32,739 | 7,857 | 24,882 | 746 | 24,135 |
| 2 | 829,832 | 10,760 | 624,034 | 177,882 | 4,203 | 38,676 | 3,142 | 35,534 | 8,528 | 27,006 | 810 | 26,196 |
| 3 | 880,453 | 12,049 | 661,220 | 189,270 | 4,463 | 42,012 | 3,410 | 38,602 | 9,264 | 29,337 | 880 | 28,457 |
| 4 | 931,194 | 13,413 | 698,396 | 200,744 | 4,723 | 45,468 | 3,675 | 41,794 | 10,031 | 31,763 | 953 | 30,810 |
| 5 | 979,493 | 14,916 | 733,641 | 211,840 | 4,972 | 48,929 | 3,927 | 45,003 | 10,801 | 34,202 | 1,026 | 33,176 |
| 6 | 1,025,056 | 16,456 | 766,742 | 222,467 | 5,208 | 52,303 | 4,139 | 48,164 | 11,559 | 36,605 | 1,098 | 35,507 |
| 7 | 1,068,510 | 17,816 | 798,177 | 233,066 | 5,432 | 55,083 | 4,325 | 50,758 | 12,182 | 38,576 | 1,157 | 37,419 |
| 8 | 1,109,169 | 19,182 | 827,440 | 243,336 | 5,642 | 57,575 | 4,482 | 53,093 | 12,742 | 40,351 | 1,211 | 39,140 |
| 9 | 1,149,120 | 20,468 | 857,244 | 252,671 | 5,848 | 59,673 | 4,634 | 55,039 | 13,209 | 41,830 | 1,255 | 40,575 |
| 10 | 1,188,733 | 21,789 | 886,795 | 261,966 | 6,053 | 61,762 | 4,782 | 56,979 | 13,675 | 43,304 | 1,299 | 42,005 |

#### Owner cash flow

Negative working-capital investment is a cash release.

| P | D&A | Capex | WC investment | Operating-cash investment | Other-asset investment | Total other reinvestment | Net borrowing | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16,607 | 31,236 | (1,885) | 802 | 1,186 | 1,988 | 5,538 | 14,940 | 13,666 |
| 2 | 18,493 | 34,464 | (2,285) | 896 | 1,261 | 2,157 | 5,955 | 16,307 | 13,645 |
| 3 | 20,528 | 36,593 | (2,450) | 934 | 1,071 | 2,005 | 5,871 | 18,708 | 14,319 |
| 4 | 22,671 | 37,784 | (2,088) | 938 | 945 | 1,883 | 5,604 | 21,505 | 15,057 |
| 5 | 24,860 | 37,788 | (2,066) | 896 | 796 | 1,692 | 4,718 | 25,341 | 16,230 |
| 6 | 26,559 | 37,494 | (1,507) | 848 | 729 | 1,577 | 4,137 | 28,638 | 16,778 |
| 7 | 27,701 | 36,935 | (1,434) | 807 | 652 | 1,458 | 3,480 | 31,640 | 16,957 |
| 8 | 28,209 | 37,236 | (1,345) | 756 | 564 | 1,321 | 3,384 | 33,521 | 16,433 |
| 9 | 28,655 | 37,427 | (1,320) | 742 | 585 | 1,327 | 3,300 | 35,095 | 15,738 |
| 10 | 29,053 | 38,737 | (1,310) | 737 | 605 | 1,342 | 3,652 | 35,941 | 14,743 |

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | NCI capital | Common equity/residual | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 329,815 | 149,167 | 69,830 | 6,935 | 103,883 | 0 |
| 2 | 354,321 | 158,561 | 75,785 | 7,372 | 112,604 | 0 |
| 3 | 379,093 | 168,353 | 81,656 | 7,827 | 121,258 | 0 |
| 4 | 403,253 | 178,181 | 87,259 | 8,284 | 129,528 | 0 |
| 5 | 424,702 | 187,575 | 91,978 | 8,721 | 136,428 | 0 |
| 6 | 444,133 | 196,460 | 96,114 | 9,134 | 142,424 | 0 |
| 7 | 461,428 | 204,914 | 99,594 | 9,527 | 147,393 | 0 |
| 8 | 477,991 | 212,841 | 102,978 | 9,896 | 152,277 | 0 |
| 9 | 494,173 | 220,619 | 106,278 | 10,257 | 157,019 | 0 |
| 10 | 511,225 | 228,341 | 109,930 | 10,616 | 162,339 | 0 |

**Value:** `g = 3.50%`, `R = 15.40%`; period-11 NOPAT $48,582 million; reinvestment $11,041 million, or 22.727% of NOPAT; period-11 owner cash flow $36,586 million; terminal value $628,628 million; PV of periods 1–10 $153,567 million; PV of terminal value $257,868 million; excess assets $4,445 million. Unfloored and floored values are both **$52.30 per share**.

---

### O2 — Scale endures, probability 0.45

Core procurement, distribution and Sam’s membership moats persist, but the ecosystem remains supporting rather than transformational. Gross margin stabilizes around 24.70%; consolidated margin declines gently from 4.44% to 4.30% as productivity broadly offsets wages, depreciation, delivery and continued price investment.

- P1: current operating momentum produces 4.44%.
- P2–P4: continuing automation and depreciation absorb most digital and mix benefits, taking margin to 4.35%.
- P5–P7: growth fades while scale keeps margin near 4.32%–4.33%.
- P8–P10: a sustainable 4.30% reflects no platform-margin step-change.

#### Revenue and margins

| P | Date | Walmart U.S. | International | Sam’s | Corporate | Revenue | Gross margin | Operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 521,255 | 152,625 | 107,141 | 83 | 781,104 | 24.60% | 4.44% |
| 2 | 2028-11-24 | 543,147 | 160,714 | 113,034 | 85 | 816,980 | 24.60% | 4.38% |
| 3 | 2029-11-24 | 564,873 | 168,750 | 118,912 | 87 | 852,621 | 24.70% | 4.38% |
| 4 | 2030-11-24 | 586,338 | 176,343 | 124,620 | 88 | 887,390 | 24.70% | 4.35% |
| 5 | 2031-11-24 | 607,447 | 183,397 | 129,978 | 90 | 920,912 | 24.70% | 4.33% |
| 6 | 2032-11-24 | 628,100 | 189,999 | 134,917 | 92 | 953,109 | 24.70% | 4.33% |
| 7 | 2033-11-24 | 648,199 | 196,269 | 139,505 | 94 | 984,067 | 24.70% | 4.32% |
| 8 | 2034-11-24 | 668,293 | 202,354 | 143,969 | 96 | 1,014,711 | 24.70% | 4.31% |
| 9 | 2035-11-24 | 688,342 | 208,424 | 148,288 | 98 | 1,045,152 | 24.70% | 4.30% |
| 10 | 2036-11-24 | 708,992 | 214,677 | 152,736 | 100 | 1,076,505 | 24.70% | 4.30% |

#### Income to common

| P | Net sales | Member/other | Cost of sales | SG&A incl. SBC | SBC within SG&A | Operating income | Interest | Pretax | Tax | Consolidated NI | NCI | NI to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 772,121 | 8,983 | 582,179 | 164,247 | 3,906 | 34,678 | 2,893 | 31,785 | 7,628 | 24,156 | 725 | 23,432 |
| 2 | 807,176 | 9,804 | 608,611 | 172,571 | 4,085 | 35,799 | 3,145 | 32,654 | 7,837 | 24,817 | 745 | 24,072 |
| 3 | 841,964 | 10,658 | 633,999 | 181,242 | 4,263 | 37,381 | 3,398 | 33,983 | 8,156 | 25,827 | 775 | 25,052 |
| 4 | 876,031 | 11,359 | 659,651 | 189,159 | 4,437 | 38,580 | 3,632 | 34,948 | 8,388 | 26,561 | 797 | 25,764 |
| 5 | 908,940 | 11,972 | 684,432 | 196,583 | 4,605 | 39,897 | 3,843 | 36,054 | 8,653 | 27,401 | 822 | 26,579 |
| 6 | 940,527 | 12,581 | 708,217 | 203,613 | 4,766 | 41,279 | 4,038 | 37,241 | 8,938 | 28,303 | 849 | 27,454 |
| 7 | 970,979 | 13,088 | 731,147 | 210,437 | 4,920 | 42,483 | 4,225 | 38,258 | 9,182 | 29,076 | 872 | 28,204 |
| 8 | 1,001,114 | 13,597 | 753,839 | 217,136 | 5,074 | 43,736 | 4,403 | 39,334 | 9,440 | 29,894 | 897 | 28,997 |
| 9 | 1,031,042 | 14,110 | 776,375 | 223,866 | 5,226 | 44,911 | 4,577 | 40,334 | 9,680 | 30,654 | 920 | 29,734 |
| 10 | 1,061,972 | 14,533 | 799,665 | 230,582 | 5,383 | 46,258 | 4,748 | 41,510 | 9,962 | 31,548 | 946 | 30,601 |

#### Owner cash flow

| P | D&A | Capex | WC investment | Operating-cash investment | Other-asset investment | Total other reinvestment | Net borrowing | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16,403 | 30,854 | (979) | 628 | 781 | 1,409 | 5,593 | 14,144 | 12,939 |
| 2 | 17,974 | 32,679 | (1,175) | 646 | 817 | 1,463 | 5,635 | 14,714 | 12,312 |
| 3 | 19,610 | 33,252 | (1,183) | 642 | 682 | 1,324 | 5,180 | 16,450 | 12,591 |
| 4 | 21,297 | 33,721 | (1,172) | 626 | 621 | 1,247 | 4,698 | 17,963 | 12,577 |
| 5 | 22,562 | 34,074 | (1,150) | 603 | 553 | 1,156 | 4,329 | 19,390 | 12,419 |
| 6 | 23,351 | 34,312 | (934) | 580 | 477 | 1,056 | 4,166 | 20,537 | 12,032 |
| 7 | 24,110 | 34,442 | (898) | 557 | 492 | 1,049 | 3,941 | 21,660 | 11,608 |
| 8 | 24,353 | 34,500 | (889) | 552 | 507 | 1,059 | 3,878 | 22,557 | 11,058 |
| 9 | 24,561 | 34,490 | (883) | 548 | 523 | 1,071 | 3,802 | 23,420 | 10,502 |
| 10 | 24,760 | 35,525 | (909) | 564 | 538 | 1,103 | 4,119 | 23,762 | 9,747 |

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | NCI capital | Common equity/residual | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 328,357 | 147,340 | 69,885 | 6,850 | 104,282 | 0 |
| 2 | 349,636 | 154,107 | 75,520 | 7,165 | 112,844 | 0 |
| 3 | 369,729 | 160,830 | 80,701 | 7,477 | 120,721 | 0 |
| 4 | 388,405 | 167,388 | 85,398 | 7,782 | 127,836 | 0 |
| 5 | 405,902 | 173,712 | 89,727 | 8,076 | 134,387 | 0 |
| 6 | 422,755 | 179,785 | 93,893 | 8,359 | 140,718 | 0 |
| 7 | 438,771 | 185,625 | 97,834 | 8,630 | 146,682 | 0 |
| 8 | 454,553 | 191,405 | 101,712 | 8,899 | 152,537 | 0 |
| 9 | 470,089 | 197,147 | 105,514 | 9,166 | 158,262 | 0 |
| 10 | 486,629 | 203,061 | 109,633 | 9,441 | 164,494 | 0 |

**Value:** `g = 3.00%`, `R = 12.00%`; period-11 NOPAT $36,211 million; reinvestment $9,053 million, or 25.000% of NOPAT; period-11 owner cash flow $25,837 million; terminal value $408,820 million; PV of periods 1–10 $117,786 million; PV of terminal value $167,701 million; excess assets $4,445 million. Unfloored and floored values are both **$36.46 per share**.

---

### O3 — Ecosystem stalls, probability 0.20

Digital activity cannibalizes rather than expands customer economics, automation under-earns, and fixed-network costs absorb scale benefits. Margin falls to 2.88% in P4 before corrective investment and capacity reductions restore it to 3.43%.

- P1: slower growth and reduced mix benefit lower margin to 4.13%.
- P2–P4: underutilized automation, depreciation, fulfillment capacity and price investment lower gross and operating margins.
- P5–P7: capex is curtailed, impaired or redirected; working capital begins releasing cash and margin partially recovers.
- P8–P10: the business stabilizes without a protected consolidated return, at 3.43% operating margin.

Kroger’s approximately $2.5 billion of automated-fulfillment charges demonstrates that grocery automation can miss operational and financial expectations, but Walmart’s scale and store density make Kroger an adverse bound rather than a direct forecast. ([Kroger FY2025 Form 10-K, MD&A and Note 19](https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm).)

#### Revenue and margins

| P | Date | Walmart U.S. | International | Sam’s | Corporate | Revenue | Gross margin | Operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 513,151 | 149,681 | 105,466 | 83 | 768,381 | 24.30% | 4.13% |
| 2 | 2028-11-24 | 518,282 | 151,927 | 107,575 | 85 | 777,869 | 24.00% | 3.69% |
| 3 | 2029-11-24 | 518,282 | 152,686 | 109,189 | 87 | 780,244 | 23.70% | 3.17% |
| 4 | 2030-11-24 | 515,691 | 152,686 | 110,280 | 88 | 778,746 | 23.50% | 2.88% |
| 5 | 2031-11-24 | 518,269 | 153,908 | 111,935 | 90 | 784,202 | 23.60% | 3.02% |
| 6 | 2032-11-24 | 523,452 | 155,755 | 113,949 | 92 | 793,248 | 23.70% | 3.16% |
| 7 | 2033-11-24 | 531,304 | 158,091 | 116,228 | 94 | 805,717 | 23.80% | 3.27% |
| 8 | 2034-11-24 | 540,867 | 160,937 | 118,553 | 96 | 820,453 | 23.90% | 3.36% |
| 9 | 2035-11-24 | 551,685 | 164,155 | 120,924 | 98 | 836,862 | 24.00% | 3.43% |
| 10 | 2036-11-24 | 562,718 | 167,439 | 123,343 | 100 | 853,599 | 24.00% | 3.43% |

#### Income to common

| P | Net sales | Member/other | Cost of sales | SG&A incl. SBC | SBC within SG&A | Operating income | Interest | Pretax | Tax | Consolidated NI | NCI | NI to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 759,929 | 8,452 | 575,266 | 161,370 | 3,842 | 31,745 | 3,536 | 28,208 | 6,770 | 21,438 | 643 | 20,795 |
| 2 | 769,468 | 8,401 | 584,796 | 164,401 | 3,889 | 28,672 | 3,884 | 24,788 | 5,949 | 18,839 | 565 | 18,274 |
| 3 | 772,051 | 8,193 | 589,075 | 166,410 | 3,901 | 24,759 | 4,285 | 20,474 | 4,914 | 15,561 | 467 | 15,094 |
| 4 | 770,959 | 7,787 | 589,783 | 166,527 | 3,894 | 22,436 | 4,672 | 17,764 | 4,263 | 13,501 | 405 | 13,096 |
| 5 | 776,517 | 7,685 | 593,259 | 167,275 | 3,921 | 23,669 | 4,937 | 18,731 | 4,495 | 14,236 | 427 | 13,809 |
| 6 | 785,712 | 7,536 | 599,499 | 168,716 | 3,966 | 25,034 | 5,073 | 19,961 | 4,791 | 15,171 | 455 | 14,715 |
| 7 | 798,224 | 7,493 | 608,247 | 171,085 | 4,029 | 26,385 | 5,175 | 21,210 | 5,090 | 16,120 | 484 | 15,636 |
| 8 | 812,905 | 7,548 | 618,620 | 174,254 | 4,102 | 27,578 | 5,261 | 22,317 | 5,356 | 16,961 | 509 | 16,452 |
| 9 | 829,330 | 7,532 | 630,291 | 177,834 | 4,184 | 28,737 | 5,347 | 23,391 | 5,614 | 17,777 | 533 | 17,244 |
| 10 | 845,917 | 7,682 | 642,897 | 181,390 | 4,268 | 29,312 | 5,434 | 23,878 | 5,731 | 18,147 | 544 | 17,603 |

#### Owner cash flow

| P | D&A | Capex | WC investment | Operating-cash investment | Other-asset investment | Total other reinvestment | Net borrowing | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16,136 | 30,351 | 1,838 | 399 | 384 | 783 | 6,328 | 10,287 | 9,410 |
| 2 | 17,891 | 32,670 | 3,652 | 171 | 778 | 949 | 7,284 | 6,178 | 5,169 |
| 3 | 19,506 | 33,550 | 3,854 | 43 | 780 | 823 | 7,037 | 3,409 | 2,609 |
| 4 | 21,026 | 31,150 | 2,359 | (27) | 389 | 362 | 4,828 | 5,079 | 3,556 |
| 5 | 21,958 | 29,015 | (850) | 98 | 235 | 333 | 2,459 | 9,726 | 6,229 |
| 6 | 22,211 | 27,764 | (911) | 163 | 159 | 321 | 1,866 | 11,618 | 6,806 |
| 7 | 21,754 | 26,589 | (980) | 224 | 81 | 305 | 1,563 | 13,040 | 6,989 |
| 8 | 21,332 | 26,254 | (1,041) | 265 | — | 265 | 1,558 | 13,864 | 6,797 |
| 9 | 20,922 | 25,943 | (1,099) | 295 | — | 295 | 1,585 | 14,611 | 6,552 |
| 10 | 21,340 | 26,462 | (1,138) | 301 | — | 301 | 1,610 | 14,929 | 6,124 |

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | NCI capital | Common equity/residual | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 328,137 | 144,940 | 70,620 | 6,739 | 105,838 | 0 |
| 2 | 348,899 | 146,729 | 77,904 | 6,822 | 117,443 | 0 |
| 3 | 367,673 | 147,177 | 84,941 | 6,843 | 128,712 | 0 |
| 4 | 380,044 | 146,895 | 89,769 | 6,830 | 136,550 | 0 |
| 5 | 387,486 | 147,924 | 92,228 | 6,877 | 140,457 | 0 |
| 6 | 394,058 | 149,630 | 94,093 | 6,957 | 143,378 | 0 |
| 7 | 400,504 | 151,982 | 95,656 | 7,066 | 145,799 | 0 |
| 8 | 407,400 | 154,762 | 97,215 | 7,195 | 148,228 | 0 |
| 9 | 414,679 | 157,857 | 98,800 | 7,339 | 150,683 | 0 |
| 10 | 422,087 | 161,014 | 100,410 | 7,486 | 153,176 | 0 |

**Value:** `g = 2.00%`, `R = r = 9.32%`; period-11 NOPAT $22,723 million; reinvestment $4,876 million, or 21.459% of NOPAT; period-11 owner cash flow $14,926 million; terminal value $203,914 million; PV of periods 1–10 $60,242 million; PV of terminal value $83,647 million; excess assets $4,445 million. Unfloored and floored values are both **$18.65 per share**.

---

### O4 — Regulatory fracture, probability 0.04

A binding remedy forces a material retreat or separation in a regulated or data-dependent activity. Revenue falls in P2, separation and remediation spending drives negative owner cash flow, and the surviving core then stabilizes.

- P1: pre-remedy caution and compliance expense reduce margin to 3.99%.
- P2: portfolio contraction, duplicated functions and separation spending reduce revenue 3.3% and margin to 2.70%.
- P3–P4: restructuring continues while affected assets and working capital are removed.
- P5–P7: core retail, scale and Sam’s membership recover part of the loss.
- P8–P10: margin stabilizes at 3.52%, below the current business because higher-return services and data monetization remain impaired.

Existing pharmacy price regulation and Walmart’s disclosed licensing, marketplace, data, antitrust and foreign-ownership risks support the mechanism, but no group-transforming order existed on the valuation date. ([Walmart FY2026 Form 10-K, Item 1A, pp. 12–25](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).)

#### Revenue and margins

| P | Date | Walmart U.S. | International | Sam’s | Corporate | Revenue | Gross margin | Operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 511,125 | 147,916 | 105,466 | 83 | 764,589 | 24.00% | 3.99% |
| 2 | 2028-11-24 | 495,791 | 136,082 | 107,575 | 85 | 739,533 | 23.50% | 2.70% |
| 3 | 2029-11-24 | 498,270 | 134,721 | 110,264 | 87 | 743,343 | 23.40% | 2.73% |
| 4 | 2030-11-24 | 505,744 | 136,069 | 113,021 | 88 | 754,922 | 23.50% | 3.01% |
| 5 | 2031-11-24 | 515,859 | 138,110 | 115,281 | 90 | 769,340 | 23.60% | 3.22% |
| 6 | 2032-11-24 | 526,176 | 140,872 | 117,587 | 92 | 784,727 | 23.70% | 3.37% |
| 7 | 2033-11-24 | 536,700 | 143,689 | 119,939 | 94 | 800,422 | 23.80% | 3.47% |
| 8 | 2034-11-24 | 547,434 | 146,563 | 122,337 | 96 | 816,430 | 23.80% | 3.52% |
| 9 | 2035-11-24 | 558,382 | 149,494 | 124,784 | 98 | 832,759 | 23.80% | 3.52% |
| 10 | 2036-11-24 | 569,550 | 152,484 | 127,280 | 100 | 849,414 | 23.80% | 3.52% |

#### Income to common

| P | Net sales | Member/other | Cost of sales | SG&A incl. SBC | SBC within SG&A | Operating income | Interest | Pretax | Tax | Consolidated NI | NCI | NI to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 756,561 | 8,028 | 574,986 | 159,059 | 3,823 | 30,544 | 3,215 | 27,330 | 6,559 | 20,771 | 623 | 20,147 |
| 2 | 732,878 | 6,656 | 560,651 | 158,897 | 3,698 | 19,985 | 3,516 | 16,469 | 3,953 | 12,516 | 375 | 12,141 |
| 3 | 737,024 | 6,318 | 564,560 | 158,490 | 3,717 | 20,292 | 3,964 | 16,328 | 3,919 | 12,409 | 372 | 12,037 |
| 4 | 748,505 | 6,417 | 572,607 | 159,564 | 3,775 | 22,751 | 4,244 | 18,508 | 4,442 | 14,066 | 422 | 13,644 |
| 5 | 762,801 | 6,539 | 582,780 | 161,751 | 3,847 | 24,810 | 4,414 | 20,396 | 4,895 | 15,501 | 465 | 15,036 |
| 6 | 778,057 | 6,670 | 593,657 | 164,645 | 3,924 | 26,424 | 4,551 | 21,873 | 5,250 | 16,624 | 499 | 16,125 |
| 7 | 793,618 | 6,804 | 604,737 | 167,920 | 4,002 | 27,765 | 4,676 | 23,089 | 5,541 | 17,548 | 526 | 17,021 |
| 8 | 809,490 | 6,940 | 616,832 | 170,858 | 4,082 | 28,741 | 4,803 | 23,938 | 5,745 | 18,193 | 546 | 17,647 |
| 9 | 825,680 | 7,078 | 629,168 | 174,275 | 4,164 | 29,315 | 4,932 | 24,383 | 5,852 | 18,531 | 556 | 17,976 |
| 10 | 842,194 | 7,220 | 641,752 | 177,761 | 4,247 | 29,902 | 5,064 | 24,838 | 5,961 | 18,877 | 566 | 18,311 |

#### Owner cash flow

| P | D&A | Capex | WC investment | Operating-cash investment | Other-asset investment | Total other reinvestment | Net borrowing | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16,056 | 30,201 | 1,169 | 331 | 382 | 713 | 6,024 | 10,145 | 9,280 |
| 2 | 17,749 | 33,279 | 5,089 | (451) | 3,698 | 3,247 | 8,970 | **(2,755)** | **(2,305)** |
| 3 | 19,327 | 31,220 | 1,411 | 69 | 1,487 | 1,555 | 5,585 | 2,763 | 2,115 |
| 4 | 19,628 | 28,687 | (963) | 208 | 755 | 963 | 3,405 | 7,990 | 5,594 |
| 5 | 19,234 | 26,927 | (1,043) | 260 | 385 | 644 | 2,742 | 10,483 | 6,714 |
| 6 | 18,833 | 25,896 | (1,092) | 277 | 392 | 669 | 2,495 | 11,981 | 7,019 |
| 7 | 18,410 | 25,613 | (1,130) | 283 | 400 | 683 | 2,539 | 12,804 | 6,862 |
| 8 | 18,778 | 25,309 | (352) | 288 | 408 | 696 | 2,584 | 13,356 | 6,547 |
| 9 | 18,321 | 24,983 | (359) | 294 | 416 | 710 | 2,636 | 13,598 | 6,098 |
| 10 | 18,687 | 25,482 | (366) | 300 | 425 | 724 | 2,689 | 13,846 | 5,680 |

The P2 shortfall is borne by owners and discounted at `r`; it does not cause a share issuance. Borrowing remains limited to `L × net investment`.

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | NCI capital | Common equity/residual | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 326,620 | 144,224 | 70,316 | 6,705 | 105,375 | 0 |
| 2 | 343,961 | 139,498 | 79,286 | 6,486 | 118,692 | 0 |
| 3 | 358,788 | 140,217 | 84,871 | 6,519 | 127,181 | 0 |
| 4 | 369,631 | 142,401 | 88,276 | 6,621 | 132,333 | 0 |
| 5 | 379,423 | 145,121 | 91,017 | 6,747 | 136,538 | 0 |
| 6 | 388,738 | 148,023 | 93,513 | 6,882 | 140,320 | 0 |
| 7 | 398,223 | 150,984 | 96,052 | 7,020 | 144,167 | 0 |
| 8 | 407,882 | 154,003 | 98,637 | 7,160 | 148,082 | 0 |
| 9 | 417,734 | 157,083 | 101,273 | 7,303 | 152,074 | 0 |
| 10 | 427,783 | 160,225 | 103,961 | 7,449 | 156,147 | 0 |

**Value:** `g = 2.00%`, `R = 10.50%`; period-11 NOPAT $23,180 million; reinvestment $4,415 million, or 19.048% of NOPAT; period-11 owner cash flow $15,897 million; terminal value $217,167 million; PV of periods 1–10 $53,605 million; PV of terminal value $89,084 million; excess assets $4,445 million. Unfloored and floored values are both **$18.50 per share**.

---

### O5 — Balance restructuring, probability 0.01

The weigh-stage middle case assumes a creditor restructuring in which existing common equity receives no material recovery. It is therefore valued directly at **$0.00 per share**, both unfloored and floored. The operating assets might continue under creditor ownership, but that does not preserve the current equity claim. Rite Aid’s restructuring is evidence for the recovery mechanism, not a close operating comparable to Walmart. ([Rite Aid Form 8-K, Items 1.03 and 2.04](https://www.sec.gov/Archives/edgar/data/84129/000110465923109236/tm2328505d1_8k.htm).)

## Material assumptions and evidence

### Primary-source register

All were retrieved November 24, 2026.

- **S1:** [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 24 row and yield-curve methodology.
- **S2:** [Aswath Damodaran, NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 adjusted-payout implied ERP.
- **S3:** [SEC, Walmart Q3 FY2027 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm), guidance p. 5; statements pp. 7–10; segment data pp. 11–12; ROI pp. 18–19.
- **S4:** [SEC, Walmart FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm), Item 1A pp. 12–25; capital allocation p. 36; liquidity pp. 43–44; statements pp. 53–55; Notes 3, 5 and 11.
- **S5:** [SEC, Walmart Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm), cover; debt and fair-value investments pp. 9–10; liquidity and trapped cash pp. 24–26.
- **S6:** [Walmart-hosted Q3 FY2027 corrected transcript](https://stock.walmart.com/_assets/_6eff40d47b6de9e4a6d86158aa985c07/walmart/db/938/10001/transcript_management_call/Earnings_Transcript_%28FY27_Q3%29.pdf), November 19, 2026, pp. 3, 6, 8–12 and 17–18.
- **S7:** [SEC, Symbotic Form 8-K](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210d8k.htm), October 29, 2026, Item 1.01.
- **S8:** [SEC, Costco FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), Item 1 and MD&A p. 26.
- **S9:** [SEC, Amazon Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), product and service revenue p. 24 and fulfillment-cost MD&A.
- **S10:** [SEC, Kroger FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm), Item 1A p. 10, MD&A and Note 19.
- **S11:** [SEC, Target FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/27419/000002741926000016/tgt-20260131.htm), MD&A p. 26.
- **S12:** [SEC, CVS Health Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/64803/000006480326000108/cvs-20260930.htm), Pharmacy & Consumer Wellness analysis p. 50.
- **S13:** [SEC, Rite Aid Form 8-K](https://www.sec.gov/Archives/edgar/data/84129/000110465923109236/tm2328505d1_8k.htm), Items 1.03 and 2.04.

### Assumption table

Slash-separated numbers are P1 through P10.

| Assumption | Value and outcomes | Classification and evidence |
|---|---|---|
| Discount rate | All outcomes: `r = 4.91% + 4.41% = 9.32%` | Sourced from S1 and S2; exact addition at disclosed precision, no intermediate rounding. |
| Shares | 7,952 million, held constant | Sourced current-quarter diluted weighted average from S3 p. 8. Exact November diluted shares were unavailable; the latest basic cover count and continuing repurchases make this a limitation. No future issuance or repurchase is modeled. |
| Opening debt and `L` | Debt and finance leases $64,292; book financing capital $171,053 = debt $64,292 + Walmart equity $100,223 + nonredeemable NCI $6,245 + redeemable NCI $293; `L = 37.5860%` | Sourced/derived from S3 pp. 8–9. Operating leases are operating liabilities; finance leases are financing debt. Existing debt is refinanced. |
| Excess assets | $4,445; excess cash zero | Derived proxy: July fair-value investments $4,867 less Q3 investment loss $349 and strategic-sale proceeds $73. S5 Note 4 and S3 cash flow/reconciliation. This proxy can miss purchases, non-cash changes or proceeds after July. |
| Minimum operating cash | 1.80% of revenue; all opening cash treated as operating or trapped | Judgment anchored to $13,432 October cash and $745,179 TTM revenue. S5 p. 24 says $5.0 billion of July cash might not be freely transferable to the U.S. Since total cash is not above the operating/trapped requirement, excess cash is zero. |
| Investment income | Interest income and investment gains/losses excluded from every forecast | Derived treatment because the related excess investments are valued separately. S3 pp. 7 and 10. |
| Tax | 24.0% of positive pretax income and NOPAT in all outcomes | Judgment within management’s 23.5%–24.5% FY2027 guidance in S3 p. 5 and near recent effective rates in S4. FY2026 cash taxes were lower because of timing; no tax-loss carryforwards are needed in profitable going-concern cases. |
| NCI income | 3.0% of positive consolidated NI | Judgment based on recent attribution between consolidated and Walmart net income in S3/S4. |
| SBC | 0.50% of revenue, included in SG&A and never added back | Judgment anchored to FY2026 SBC of $3,603 million, approximately 0.51% of revenue, in S4 Note 3. The Q3 release does not disclose regular TTM SBC separately. |
| Interest | O1/O2 4.50%; O3 5.50%; O4 5.00%, charged on opening debt | O1/O2 judgment consistent with Walmart’s recent 4.00%–4.75% note issuance and AA/Aa2/AA ratings in S5 pp. 9 and 26. O3/O4 add outcome-specific refinancing spreads. |
| Financing | Each period borrows `L × net investment`; no borrowing beyond that. Sensitivity sets borrowing to zero | Required model treatment. Walmart’s ratings and capital-market access support normal refinancing in O1/O2; S4 pp. 43–44 and S5 p. 26. |
| Leases and other liabilities | Operating leases, deferred taxes, pensions and other deferred liabilities are operating; finance leases are debt | Judgment consistent with Walmart’s balance-sheet presentation in S3 pp. 8–9. Walmart has no material deposit or warehouse funding requiring asset/liability netting. |
| O1 segment growth | U.S.: 5.5/5.8/5.8/5.5/5.0/4.6/4.2/3.8/3.6/3.5%; International: 7.0/7.5/7.0/6.5/5.8/5.0/4.5/4.0/3.8/3.5%; Sam’s: 6.5/7.0/6.8/6.5/5.8/5.0/4.5/4.0/3.7/3.5% | Judgment based on current e-commerce, advertising, marketplace and membership growth in S3 and S6. Amazon S9 demonstrates the mechanism but does not set Walmart’s rates. |
| O2 segment growth | U.S.: 4.0/4.2/4.0/3.8/3.6/3.4/3.2/3.1/3.0/3.0%; International: 5.0/5.3/5.0/4.5/4.0/3.6/3.3/3.1/3.0/3.0%; Sam’s: 5.0/5.5/5.2/4.8/4.3/3.8/3.4/3.2/3.0/3.0% | Judgment: nominal category participation plus current share gains, without a new platform moat. S3 pp. 1–4 and S6. |
| O3 segment growth | U.S.: 2.0/1.0/0.0/(0.5)/0.5/1.0/1.5/1.8/2.0/2.0%; International: 2.5/1.5/0.5/0.0/0.8/1.2/1.5/1.8/2.0/2.0%; Sam’s: 3.0/2.0/1.5/1.0/1.5/1.8/2.0/2.0/2.0/2.0% | Judgment reflecting cannibalization, network constraints and slowing marketplace/member activity. S6 pp. 17–18; adverse automation evidence S7 and S10. |
| O4 segment growth | U.S.: 1.5/(3.0)/0.5/1.5/2.0 thereafter; International: 1.0/(8.0)/(1.0)/1.0/1.5 then 2.0%; Sam’s: 3.0/2.0/2.5/2.5 then 2.0% | Judgment conditional on a structural remedy affecting U.S. or international adjacencies while Sam’s remains intact. S4 Item 1A; S12 provides a pharmacy-pressure boundary. |
| Segment operating margins | O1 U.S. 5.50%→6.10%, International 4.50%→5.00%, Sam’s 2.60%→3.10%; O2 U.S. 5.45%→5.30%, International 4.40%→4.20%, Sam’s 2.50%→2.60%; O3 U.S. 5.20%→4.00% trough→4.40%, International 4.00%→2.80%→3.50%, Sam’s 2.40%→2.00%→2.40%; O4 U.S. 5.20%→4.00%→4.50%, International 4.00%→2.80%→3.50%, Sam’s 2.50%→2.30%→2.50% | Judgments anchored to FY2026 and FY2027 segment history in S3 pp. 11–12 and S4. Corporate expense is 0.35%–0.40% of revenue in O1/O2, 0.45%–0.60% in O3 and 0.50%–1.00% in O4. |
| Gross margin | O1 24.70%→25.40%; O2 24.60%→24.70%; O3 24.30%→23.50%→24.00%; O4 24.00%→23.40%→23.80% | Judgment from Walmart’s recent gross-margin mix and management’s warning not to annualize one quarter. S3 segment data and S6 p. 8. |
| Membership/other income share | O1 1.20%→1.80%; O2 1.15%→1.35%; O3 1.10%→0.90%; O4 1.05%→0.85% | Judgment. Walmart reports current membership-fee growth but not full cohort economics. Costco’s renewal rates in S8 benchmark proven membership captivity. |
| Capex/revenue | O1 3.95/4.10/4.10/4.00/3.80/3.60/3.40/3.30/3.20/3.20%; O2 3.95/4.00/3.90/3.80/3.70/3.60/3.50/3.40/3.30/3.30%; O3 3.95/4.20/4.30/4.00/3.70/3.50/3.30/3.20/3.10/3.10%; O4 3.95/4.50/4.20/3.80/3.50/3.30/3.20/3.10/3.00/3.00% | Judgment anchored to management’s approximately 4% FY2027 guide, TTM capex of $30,636 million, and the multi-year Symbotic commitment in S7. O3 recognizes corrective spending before curtailment; O4 includes separation expenditure. |
| D&A/revenue | O1 2.10/2.20/2.30/2.40/2.50/2.55/2.55/2.50/2.45/2.40%; O2 2.10/2.20/2.30/2.40/2.45/2.45/2.45/2.40/2.35/2.30%; O3 2.10/2.30/2.50/2.70/2.80/2.80/2.70/2.60/2.50/2.50%; O4 2.10/2.40/2.60/2.60/2.50/2.40/2.30/2.30/2.20/2.20% | Judgment reflecting the lag between elevated capex and depreciation. TTM D&A was $15,504 million versus $30,636 million capex; S3 ROI table and cash flow. |
| Operating NWC/revenue | O1 −2.90%→−3.20%; O2 −2.82%→−2.90%; O3 −2.50/−2.00/−1.50/−1.20% then −1.80%; O4 −2.60/−2.00/−1.80/−1.90% then −2.20% | Judgment anchored to Walmart’s structurally negative working capital and October balances. S3 pp. 8–9 and S5 p. 24. Investment equals the year-to-year change, not the ratio itself. |
| Other reinvestment | Operating cash is maintained at 1.80% of revenue. Additional asset/acquisition investment rates: O1 0.15%→0.05%; O2 0.10%→0.05%; O3 0.05/0.10/0.10/0.05/0.03/0.02/0.01% then zero; O4 0.05/0.50/0.20/0.10% then 0.05% | Judgment informed by historical acquisitions and the incomplete classification of current automation commitments. O4’s P2 rate represents remediation/separation assets. |
| Operating balance sheet | Receivables 1.713%, AP 9.583%, accrued liabilities 4.368%, accrued tax 0.065%, prepaids 0.619%, operating-lease ROU 2.147%, finance-lease ROU 0.829%, dividends payable 0.266%, operating-lease liabilities 2.263%, deferred/other liabilities 2.318%, other long-term assets 1.050%, NCI capital 0.877% of revenue | Derived principally from S3’s October 31 balance sheet. Inventory is solved to each outcome’s NWC target; PPE rolls as opening PPE plus capex less D&A; goodwill receives half of additional other-asset investment. Common equity is the residual after modeled owner distributions or contributions. |
| Terminal growth | O1 3.50%; O2 3.00%; O3/O4 2.00% | Judgment. All P10 segment growth rates are at the terminal rate and therefore within two points of `g`. |
| Return on new capital `R` | O1 15.40%; O2 12.00%; O3 9.32%; O4 10.50% | O1 equals Walmart’s current disclosed TTM ROI benchmark. O2 and O4 apply progressively larger haircuts. O3 sets `R = r` because failed strategic moats and a relatively small surviving membership moat do not carry consolidated returns. Walmart’s ROI was 15.4%, up from 14.8%, but is non-GAAP and uses Walmart’s own invested-capital definition. S3 pp. 18–19. |
| Normalization | No investment gains/losses, interest income, PhonePe award charge or assumed legal windfall in recurring profit | Investment items are removed because the assets are valued separately. Forecast operating margins normalize past one-offs but retain ordinary claims and compliance costs. S3/S4. |
| Sensitivity “pre-fade” year | P4 for every going concern | Judgment. P4 is the last build, trough or post-event transition year before explicit convergence. The sensitivity holds segment operating margins, corporate cost, capex, D&A and NWC ratios at P4 thereafter; gross/member mix and other-asset rates continue their base paths. |

### Limitations

- Walmart does not disclose contribution profit or invested capital separately for e-commerce, advertising, marketplace, fulfillment or Walmart+. Their effects are embedded in segment margins.
- The $4,445 million investment value is a proxy because no October 31 fair-value table was furnished. It may omit Q3 purchases or non-cash changes.
- The diluted denominator is a weighted-average count, not an exact November 24 fully diluted count.
- Constant-currency guidance cannot be converted exactly to reported dollars because management did not supply a forecast exchange-rate bridge.
- The balance sheet uses stable operating ratios where outcome-specific disclosures do not exist. Common equity is the balancing residual after owner cash flow, not an independent retained-earnings forecast.
- Walmart’s reported 15.4% ROI is not a standardized GAAP ROIC and is not directly comparable with every peer’s return measure.
- International digital assets such as Flipkart and PhonePe are not separately valued because audited stand-alone cash flow, ownership changes and remittance capacity remain unavailable. Their operating effects remain in International revenue and margins.
- No stock price, analyst estimate, target price, consensus valuation or reverse DCF was used.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | 5.10% | Mature delivery density, automation, membership and commerce-media mix; capex has declined to 3.20% of revenue while service mix offsets retail price investment | Structural purchasing/distribution and Sam’s membership; outcome-dependent store-network and commerce-media positions mature and persist | 15.40% | Walmart’s 15.4% disclosed TTM ROI; Amazon and Costco support the mechanisms but do not set the number |
| O2 | 4.30% | Procurement and distribution productivity broadly offset wages, depreciation, fulfillment and price investment; no platform-margin step-up | Structural purchasing/distribution and Sam’s membership only | 12.00% | Judgmental haircut from Walmart’s 15.4% ROI |
| O3 | 3.43% | Corrective capex and capacity reductions restore viability, but digital and network investments do not earn protected returns | None large enough to carry consolidated NOPAT; Sam’s remains but strategic ecosystem moats fail | 9.32% | None; `R = r` |
| O4 | 3.52% | Core retail and Sam’s recover after separation, but higher-return regulated/data activities remain impaired | Purchasing/distribution scale and Sam’s membership survive outside the affected activity | 10.50% | Conservative spread above `r`, benchmarked below Walmart’s 15.4% current ROI |

## Sensitivities

Per-share values; `r − 100 bp = 8.32%`, `r + 100 bp = 10.32%`.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $63.83 | $44.18 | $46.66 | $47.10 |
| O2 | $43.58 | $31.30 | $31.67 | $35.76 |
| O3 | $21.57 | $16.38 | $15.72 | $13.67 |
| O4 | $21.91 | $15.94 | $15.44 | $14.58 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Flywheel compounds | 0.30 | $52.30 |
| O2 | Scale endures | 0.45 | $36.46 |
| O3 | Ecosystem stalls | 0.20 | $18.65 |
| O4 | Regulatory fracture | 0.04 | $18.50 |
| O5 | Balance restructuring | 0.01 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$36.57** |

## Findings

The unchanged weigh-stage outcomes produce a probability-weighted fair value of **$36.57 per WMT share**. The result depends most on whether commerce and fulfillment investments lift sustainable operating margin and returns, not merely on headline sales growth. Terminal value represents roughly 63% of O1 equity value, 58% of O2, and 56%–61% of the two operating downside cases, making durable margins, reinvestment returns and the 9.32% discount rate the principal valuation uncertainties.