**Constants —** `r = 9.32% = 4.91%` nominal 10-year Treasury par yield on November 24, 2026 ([U.S. Treasury, daily par-yield table, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` implied U.S. ERP on November 1, 2026, trailing-12-month adjusted payout ([Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 24, 2026; diluted shares `839.658m`; excess assets `$8,815m`; incremental debt share `L = 40.90%`; units are USD millions except per-share amounts, percentages and share count.

**Evidence labels:** **S** sourced; **D** derived; **J** judgment. Forecast calculations retain decimal precision; displayed financials are rounded. The model and its passed `1.10 × 1.10 = 1.21` decimal check are in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/PYPL/PYPL-20261124T210034Z-cbe9/workings/03-model-dcf.ps1).

Periods end every November 24: P1 is November 24, 2027 and P10 is November 24, 2036. “Checkout,” “Consumer” and “Payment services” are analytical businesses, not GAAP reportable segments.

## Outcome A — Integrated renewal

### Income schedule

SBC is included in operating expense and EBIT and is shown only as a memo; it is not added back.

| P | Checkout revenue | Consumer revenue | Payment-services revenue | Total revenue | Operating margin | EBIT | Interest | Tax | Net income common | SBC memo |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,174 | 6,879 | 15,532 | 36,585 | 18.00% | 6,585 | 520 | 1,274 | 4,792 | 988 |
| 2 | 14,882 | 7,705 | 16,930 | 39,517 | 19.00% | 7,508 | 572 | 1,457 | 5,479 | 1,027 |
| 3 | 15,775 | 8,552 | 18,454 | 42,781 | 20.00% | 8,556 | 629 | 1,665 | 6,262 | 1,070 |
| 4 | 16,722 | 9,408 | 19,930 | 46,059 | 21.00% | 9,672 | 691 | 1,886 | 7,095 | 1,105 |
| 5 | 17,642 | 10,254 | 21,325 | 49,221 | 22.00% | 10,829 | 722 | 2,122 | 7,984 | 1,132 |
| 6 | 18,524 | 11,075 | 22,604 | 52,203 | 22.25% | 11,615 | 754 | 2,281 | 8,580 | 1,148 |
| 7 | 19,357 | 11,850 | 23,735 | 54,942 | 22.50% | 12,362 | 785 | 2,431 | 9,145 | 1,154 |
| 8 | 20,131 | 12,561 | 24,684 | 57,376 | 22.75% | 13,053 | 816 | 2,570 | 9,668 | 1,148 |
| 9 | 20,836 | 13,189 | 25,548 | 59,573 | 23.00% | 13,702 | 844 | 2,700 | 10,157 | 1,191 |
| 10 | 21,461 | 13,716 | 26,314 | 61,492 | 23.00% | 14,143 | 871 | 2,787 | 10,485 | 1,230 |

### Owner-cash-flow schedule

Working-capital investment is negative when working capital releases cash.

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,024 | 1,098 | 22 | 1,098 | 1,193 | 488 | 4,087 | 1.0932 | 3,739 |
| 2 | 1,106 | 1,186 | 29 | 1,186 | 1,294 | 529 | 4,715 | 1.1951 | 3,945 |
| 3 | 1,198 | 1,283 | 33 | 1,283 | 1,402 | 573 | 5,434 | 1.3065 | 4,159 |
| 4 | 1,267 | 1,382 | 33 | 1,382 | 1,530 | 626 | 6,191 | 1.4282 | 4,335 |
| 5 | 1,329 | 1,378 | 32 | 1,477 | 1,558 | 637 | 7,063 | 1.5613 | 4,524 |
| 6 | 1,399 | 1,436 | 27 | 1,462 | 1,525 | 624 | 7,679 | 1.7069 | 4,499 |
| 7 | 1,461 | 1,483 | 22 | 1,428 | 1,472 | 602 | 8,275 | 1.8659 | 4,435 |
| 8 | 1,515 | 1,520 | 17 | 1,377 | 1,400 | 573 | 8,840 | 2.0398 | 4,334 |
| 9 | 1,561 | 1,549 | 13 | 1,311 | 1,312 | 537 | 9,382 | 2.2300 | 4,207 |
| 10 | 1,599 | 1,599 | 10 | 1,230 | 1,239 | 507 | 9,752 | 2.4378 | 4,001 |

### Net operating balance-sheet roll

Operating cash is fixed at `$5,000m`; goodwill is fixed at `$10,968m`. Customer settlement assets and liabilities are netted. Owner operating capital is the balancing financing claim and is not consolidated book equity because excess assets are separated.

| P | Net working capital | Net credit assets | Net PPE/intangibles/ROU | Net operating assets | Financing debt | Owner operating capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,720) | 10,403 | 2,554 | 27,204 | 12,721 | 14,484 | 0 |
| 2 | (1,691) | 11,588 | 2,633 | 28,498 | 13,250 | 15,248 | 0 |
| 3 | (1,658) | 12,872 | 2,719 | 29,900 | 13,823 | 16,077 | 0 |
| 4 | (1,626) | 14,253 | 2,834 | 31,430 | 14,449 | 16,981 | 0 |
| 5 | (1,594) | 15,730 | 2,883 | 32,987 | 15,086 | 17,901 | 0 |
| 6 | (1,567) | 17,192 | 2,920 | 34,512 | 15,710 | 18,803 | 0 |
| 7 | (1,545) | 18,620 | 2,942 | 35,984 | 16,312 | 19,673 | 0 |
| 8 | (1,528) | 19,997 | 2,947 | 37,384 | 16,884 | 20,500 | 0 |
| 9 | (1,515) | 21,308 | 2,935 | 38,696 | 17,421 | 21,275 | 0 |
| 10 | (1,505) | 22,538 | 2,935 | 39,936 | 17,928 | 22,008 | 0 |

### Terminal value and conclusion

| Item | Amount |
|---|---:|
| P11 revenue | 63,337 |
| P11 EBIT / NOPAT | 14,567 / 11,508 |
| P11 net income common | 10,800 |
| P11 net investment / borrowing | 2,302 / 941 |
| P11 owner cash flow | 9,440 |
| Terminal value / present value | 149,365 / 61,271 |
| PV of P1–P10 owner cash flow | 42,177 |
| Excess assets | 8,815 |
| Equity value, unfloored and floored | 112,263 |
| **Value per share** | **$133.70** |

This outcome requires broad checkout improvement, profitable financial-services and Venmo deepening, higher-value PSP services, and successful conversion of gross cost savings into net operating leverage. Its 23% terminal margin remains below Fiserv’s 28.7% Q3 2026 Merchant Solutions margin. **J/S**

## Outcome B — Infrastructure pivot

### Income schedule

| P | Checkout revenue | Consumer revenue | Payment-services revenue | Total revenue | Operating margin | EBIT | Interest | Tax | Net income common | SBC memo |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,679 | 6,768 | 15,402 | 35,849 | 17.00% | 6,094 | 520 | 1,171 | 4,404 | 1,004 |
| 2 | 13,679 | 7,377 | 16,480 | 37,536 | 17.50% | 6,569 | 563 | 1,261 | 4,744 | 1,013 |
| 3 | 13,679 | 7,967 | 17,551 | 39,197 | 18.00% | 7,056 | 608 | 1,354 | 5,093 | 1,019 |
| 4 | 13,747 | 8,525 | 18,605 | 40,877 | 18.50% | 7,562 | 656 | 1,450 | 5,456 | 1,022 |
| 5 | 13,885 | 9,036 | 19,535 | 42,456 | 19.00% | 8,067 | 673 | 1,553 | 5,841 | 1,019 |
| 6 | 14,093 | 9,488 | 20,414 | 43,995 | 19.20% | 8,447 | 690 | 1,629 | 6,128 | 1,012 |
| 7 | 14,375 | 9,915 | 21,230 | 45,520 | 19.40% | 8,831 | 707 | 1,706 | 6,418 | 1,001 |
| 8 | 14,691 | 10,312 | 21,973 | 46,976 | 19.60% | 9,207 | 723 | 1,782 | 6,702 | 1,033 |
| 9 | 15,044 | 10,673 | 22,633 | 48,349 | 19.80% | 9,573 | 739 | 1,855 | 6,979 | 1,064 |
| 10 | 15,420 | 10,993 | 23,312 | 49,724 | 20.00% | 9,945 | 755 | 1,930 | 7,260 | 1,094 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,004 | 968 | 7 | 717 | 688 | 281 | 3,997 | 1.0932 | 3,656 |
| 2 | 1,051 | 1,013 | 8 | 751 | 722 | 295 | 4,318 | 1.1951 | 3,613 |
| 3 | 1,078 | 1,058 | 8 | 784 | 773 | 316 | 4,637 | 1.3065 | 3,549 |
| 4 | 1,104 | 1,104 | 8 | 818 | 826 | 338 | 4,968 | 1.4282 | 3,478 |
| 5 | 1,125 | 1,104 | 8 | 849 | 836 | 342 | 5,347 | 1.5613 | 3,425 |
| 6 | 1,144 | 1,122 | 7 | 836 | 821 | 336 | 5,643 | 1.7069 | 3,306 |
| 7 | 1,161 | 1,138 | 6 | 819 | 803 | 328 | 5,943 | 1.8659 | 3,185 |
| 8 | 1,174 | 1,151 | 5 | 799 | 780 | 319 | 6,241 | 2.0398 | 3,060 |
| 9 | 1,185 | 1,160 | 4 | 774 | 754 | 308 | 6,533 | 2.2300 | 2,930 |
| 10 | 1,193 | 1,193 | 3 | 746 | 749 | 306 | 6,817 | 2.4378 | 2,797 |

### Net operating balance-sheet roll

| P | Net working capital | Net credit assets | Net PPE/intangibles/ROU | Net operating assets | Financing debt | Owner operating capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,735) | 10,022 | 2,445 | 26,700 | 12,514 | 14,186 | 0 |
| 2 | (1,726) | 10,773 | 2,408 | 27,422 | 12,810 | 14,612 | 0 |
| 3 | (1,718) | 11,557 | 2,388 | 28,195 | 13,126 | 15,069 | 0 |
| 4 | (1,710) | 12,374 | 2,388 | 29,020 | 13,463 | 15,557 | 0 |
| 5 | (1,702) | 13,223 | 2,367 | 29,856 | 13,805 | 16,051 | 0 |
| 6 | (1,695) | 14,059 | 2,345 | 30,677 | 14,141 | 16,536 | 0 |
| 7 | (1,689) | 14,879 | 2,322 | 31,480 | 14,469 | 17,010 | 0 |
| 8 | (1,684) | 15,677 | 2,299 | 32,260 | 14,788 | 17,472 | 0 |
| 9 | (1,680) | 16,451 | 2,274 | 33,014 | 15,097 | 17,917 | 0 |
| 10 | (1,676) | 17,197 | 2,274 | 33,763 | 15,403 | 18,360 | 0 |

### Terminal value and conclusion

| Item | Amount |
|---|---:|
| P11 revenue | 50,967 |
| P11 EBIT / NOPAT | 10,193 / 8,053 |
| P11 net income common | 7,444 |
| P11 net investment / borrowing | 1,830 / 749 |
| P11 owner cash flow | 6,363 |
| Terminal value / present value | 93,296 / 38,271 |
| PV of P1–P10 owner cash flow | 32,998 |
| Excess assets | 8,815 |
| Equity value, unfloored and floored | 80,084 |
| **Value per share** | **$95.38** |

This outcome models the weaken-but-persist path selected by the weigh stage: checkout revenue is initially flat, while Consumer and Payment Services produce most growth. The structural license, integration and processing barriers permit `R = 11%`, but the terminal margin stops at 20%, well below infrastructure peers’ disclosed segment margins. **J**

## Outcome C — Ecosystem squeeze

### Income schedule

| P | Checkout revenue | Consumer revenue | Payment-services revenue | Total revenue | Operating margin | EBIT | Interest | Tax | Net income common | SBC memo |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,060 | 6,434 | 14,752 | 34,246 | 15.50% | 5,308 | 520 | 1,006 | 3,783 | 1,027 |
| 2 | 12,407 | 6,627 | 14,900 | 33,934 | 14.50% | 4,920 | 550 | 918 | 3,452 | 1,018 |
| 3 | 11,911 | 6,759 | 14,900 | 33,570 | 13.50% | 4,532 | 581 | 830 | 3,121 | 940 |
| 4 | 11,553 | 6,827 | 14,751 | 33,131 | 12.50% | 4,141 | 612 | 741 | 2,788 | 928 |
| 5 | 11,322 | 6,827 | 14,603 | 32,753 | 11.50% | 3,767 | 612 | 662 | 2,492 | 852 |
| 6 | 11,209 | 6,827 | 14,603 | 32,640 | 11.60% | 3,786 | 610 | 667 | 2,509 | 816 |
| 7 | 11,209 | 6,861 | 14,676 | 32,747 | 11.70% | 3,831 | 609 | 677 | 2,546 | 819 |
| 8 | 11,265 | 6,930 | 14,823 | 33,018 | 11.80% | 3,896 | 608 | 691 | 2,598 | 825 |
| 9 | 11,378 | 7,034 | 15,046 | 33,457 | 11.90% | 3,981 | 607 | 709 | 2,666 | 836 |
| 10 | 11,548 | 7,174 | 15,347 | 34,069 | 12.00% | 4,088 | 606 | 731 | 2,751 | 852 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 959 | 788 | (0) | 171 | (0) | (0) | 3,783 | 1.0932 | 3,460 |
| 2 | 950 | 780 | (1) | 170 | (1) | (0) | 3,453 | 1.1951 | 2,889 |
| 3 | 906 | 772 | (1) | 168 | 33 | 13 | 3,102 | 1.3065 | 2,374 |
| 4 | 861 | 762 | (1) | 83 | (18) | (7) | 2,798 | 1.4282 | 1,959 |
| 5 | 819 | 737 | (1) | — | (83) | (34) | 2,541 | 1.5613 | 1,628 |
| 6 | 800 | 734 | (0) | — | (66) | (27) | 2,548 | 1.7069 | 1,493 |
| 7 | 786 | 720 | 0 | — | (65) | (27) | 2,584 | 1.8659 | 1,385 |
| 8 | 776 | 726 | 0 | — | (49) | (20) | 2,627 | 2.0398 | 1,288 |
| 9 | 770 | 736 | 0 | — | (33) | (14) | 2,686 | 2.2300 | 1,204 |
| 10 | 784 | 750 | — | — | (34) | (14) | 2,771 | 2.4378 | 1,137 |

### Net operating balance-sheet roll

| P | Net working capital | Net credit assets | Net PPE/intangibles/ROU | Net operating assets | Financing debt | Owner operating capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,742) | 9,476 | 2,310 | 26,012 | 12,233 | 13,779 | 0 |
| 2 | (1,743) | 9,646 | 2,140 | 26,011 | 12,233 | 13,778 | 0 |
| 3 | (1,744) | 9,814 | 2,006 | 26,043 | 12,246 | 13,798 | 0 |
| 4 | (1,745) | 9,897 | 1,906 | 26,026 | 12,239 | 13,787 | 0 |
| 5 | (1,746) | 9,897 | 1,825 | 25,943 | 12,205 | 13,738 | 0 |
| 6 | (1,746) | 9,897 | 1,759 | 25,877 | 12,178 | 13,699 | 0 |
| 7 | (1,746) | 9,897 | 1,694 | 25,812 | 12,151 | 13,661 | 0 |
| 8 | (1,746) | 9,897 | 1,644 | 25,763 | 12,131 | 13,632 | 0 |
| 9 | (1,746) | 9,897 | 1,611 | 25,730 | 12,118 | 13,612 | 0 |
| 10 | (1,746) | 9,897 | 1,577 | 25,696 | 12,104 | 13,592 | 0 |

### Terminal value and conclusion

| Item | Amount |
|---|---:|
| P11 revenue | 34,751 |
| P11 EBIT / NOPAT | 4,170 / 3,294 |
| P11 net income common | 2,816 |
| P11 net investment / borrowing | 707 / 289 |
| P11 owner cash flow | 2,398 |
| Terminal value / present value | 32,766 / 13,441 |
| PV of P1–P10 owner cash flow | 18,818 |
| Excess assets | 8,815 |
| Equity value, unfloored and floored | 41,073 |
| **Value per share** | **$48.92** |

This outcome allows the operating business to survive but removes any terminal excess return: `R = r`. Checkout contracts through P6, consolidated revenue bottoms in P6, and the terminal margin is a judgmental 12%, materially below PayPal’s recent 17%–18% range. **J**

## Outcome D — Strategic sale

The weigh stage says pre-closing operations most closely resemble B but supplies no buyer, definitive agreement, consideration, financing or synergy estimate. No primary-source transaction terms have appeared. Using the reported abandoned approach, the stock price or an assumed takeover premium would violate the modeling rules.

D therefore uses B’s standalone schedule and value with no premium or transaction-cost adjustment:

| Item | Amount |
|---|---:|
| Standalone operating value | Outcome B |
| Assumed buyer synergy transferred to seller | — |
| Assumed takeover premium | — |
| Unfloored/floored equity value per share | **$95.38** |

This is not a claim that eventual consideration would equal $95.38; it is the evidence-constrained value of D until filed merger terms establish a recovery mechanism. **J**

## Outcome E — Distress restructuring

A correlated trust, cyber, regulatory, credit and funding break would reserve operating cash for customers and regulators and sharply discount illiquid assets. The recovery is a judgment because no present default or restructuring plan exists.

| Recovery item | Assumption | Common value |
|---|---:|---:|
| Excess assets | 50% recovery | 4,408 |
| Net credit assets | 60% recovery | 5,583 |
| PPE/intangibles/ROU | 10% recovery | 248 |
| Net working-capital obligation | 100% | (1,742) |
| Financing debt after October maturity | 100% | (12,233) |
| Administration, remediation and regulatory claims | Judgment | (3,000) |
| Goodwill and minimum operating cash | No common recovery | — |
| **Unfloored common equity** |  | **(6,736)** |
| **Unfloored value per share** |  | **$(8.02)** |
| **Floored value per share** |  | **$0.00** |

## Material assumptions

| Assumption | Value | Outcomes | Evidence and treatment |
|---|---|---|---|
| Q4 2026 revenue | `$8,806m`; FY2026 `$34,425m` | A–C | Nine-month revenue of `$25,619m` plus 1.5% growth on Q4 2025 revenue of `$8,676m`. The 1.5% is the midpoint of management’s 1%–2% Q4 revenue indication. **S/D** [M3, M5] |
| P1 construction | 37 days at annualized Q4 2026 revenue plus 328 days of outcome-specific FY2027 revenue | A–C | P1 is a forward year from the valuation date, not a TTM extrapolation. PayPal had not issued detailed 2027 guidance; management described 2027 as an investment year. **D/J** [M5] |
| Analytical starting revenue mix | Checkout 40%; Consumer Financial Services/Venmo 18%; Payment Services/Crypto 42% | A–C | Judgment using management’s new three-business structure and disclosed overlapping TPV mix. PayPal reports one GAAP segment and does not disclose business revenue, so these allocations are especially uncertain. **J/S** [M3–M5] |
| Revenue path A | Checkout improves; Consumer and Payment Services grow fastest; total revenue reaches `$61,492m` in P10 | A | Reflects the outcome’s restored checkout captivity, double-digit early consumer growth and PSP value-added attachment. **J** |
| Revenue path B | Checkout initially flat; diversified businesses drive total revenue to `$49,724m` | B, D | Consistent with management’s claim that its medium-term algorithm does not require a full branded-checkout recovery. **J/S** [M5] |
| Revenue path C | Checkout contracts through P6; total revenue bottoms near `$32.6bn` and recovers to `$34.1bn` | C | Reflects ecosystem disintermediation while licenses and scale preserve operation. **J** |
| Operating margins | A 18%→23%; B 17%→20%; C 15.5%→12% | A–C | TTM reported margin was about 17%; FY2025 was 18.3%. A and B remain below Fiserv Merchant Solutions’ 28.7% Q3 2026 margin. C is a stressed judgment without a directly comparable public segment. **D/J/S** [M3, M6, M7] |
| SBC | 2.7%→2.0% of revenue in A; 2.8%→2.2% in B; 3.0%→2.5% in C | A–C | TTM SBC was `$977m`, about 2.85% of TTM revenue. Forecast SBC remains an expense within the operating margin and is never added to cash flow. **D/J** [M3, M6] |
| Tax | 21% of positive pre-tax income | A–C | Q3 2026 effective rate was 22% and nine-month rate 19%; 21% is the federal statutory rate and a normalized midpoint. No separately modeled NOL or credit was established. **S/J** [M3] |
| Interest rate on opening debt | 4.25%, 4.50%, 4.75%, then 5.00% | A–C | Nine-month interest expense was `$375m`; Q3 was `$138m`. Rates rise as existing maturities refinance. Interest is charged on opening financing debt. **S/D/J** [M3] |
| Capex and D&A | A capex 3.0%→2.6%, D&A 2.8%→2.6%; B capex 2.7%→2.4%, D&A 2.8%→2.4%; C capex 2.3%→2.2%, D&A 2.8%→2.3% | A–C | Historical capex was 2.1%–2.6% of revenue and D&A 2.8%–3.6%. A requires more product and infrastructure investment; C initially runs below depreciation. Capitalized software is included in capex. **D/J/S** [M3, M6] |
| Working-capital investment | Percentage of incremental revenue: A 1.0%→0.5%; B 0.5%→0.25%; C 0.25%→0% | A–C | Historical reported changes were volatile and included timing effects. The model uses normalized incremental-revenue ratios rather than repeating the TTM `$951m` release. **J** |
| Other reinvestment | Credit-asset investment: A 3.0%→2.0% of revenue; B 2.0%→1.5%; C 0.5%→0% | A–C | TTM gross credit-receivable investment was `$2,507m`, but the company is also selling receivables and using partner funding. No acquisition spending is assumed. **D/J/S** [M3, M6] |
| Debt classification | Balance-sheet debt plus `$11m` finance lease is financing; operating leases are operating; customer balances are operating and netted | All | September 2026 operating-lease liability was `$768m`; finance-lease liability was `$11m`. The Paidy facility remains financing debt because the filing does not establish that it is nonrecourse warehouse funding. No material pension liability was separately disclosed. **S/J** [M3] |
| Opening financing debt | `$12,233m` | A–E | `$13,472m` reported debt + `$11m` finance lease − `$1,250m` notes that matured October 1, 2026. The maturity reduces cash and debt together and does not change excess assets. **D/S** [M3] |
| Debt share `L` | `13,483 / (13,483 + 19,483) = 40.90%` | A–C | Uses latest balance-sheet financing debt and equity as required. Each period borrows `L × net investment`; negative investment repays debt. **D** [M3] |
| Operating cash | `$5,000m` | All | Judgmental minimum for global operations, customer protection, regulated entities and credit products. Customer funds are excluded. Each `$1bn` change alters value by about `$1.19/share`. **J/S** [M3] |
| Excess assets | `$8,815m` | All | `$13,337m` cash/non-strategic investments − `$1,250m` October maturity − `$5,000m` operating reserve + `$1,728m` strategic investments. Strategic investments are included at carrying value despite illiquidity. Interest and strategic-investment gains/losses are excluded from forecast net income. **D/J/S** [M3] |
| Current shares | `839.658m`, constant | All | October 21 basic shares of `830.658m` plus the latest quarter’s approximately `9m` treasury-stock-method dilution. No forecast issuance or repurchase is permitted. **D/S** [M3] |
| Long-run growth `g` | A 3.0%; B 2.5%; C 2.0% | A–C | Nominal mature-growth judgments. P10 segment growth is within two percentage points of the applicable `g`. **J** |
| Return on new capital `R` | A 15%; B 11%; C 9.32% | A–C | A retains broad structural and outcome-dependent moats; B retains only structural infrastructure barriers; C has no return-protecting moat and therefore uses `R=r`. PayPal’s normalized TTM ending-capital ROIC is 20.94%; Damodaran’s January 2026 normalized ex-financial total-market ROIC benchmark was 14.92%. **D/J** [M3, M8] |
| Past ROIC | 20.94% | Reference | Normalized TTM EBIT of `$6,069m × (1−21%)`, divided by financing debt plus book equity less excess financial assets at September 30. Ending rather than average capital is used because comparable interim opening classifications are unavailable. **D** [M3, M6] |
| Terminal reinvestment | A 20.00%; B 22.73%; C 21.46% of P11 NOPAT | A–C | Direct application of `g/R`. Terminal owner cash flow then subtracts investment and adds `L × investment`. **D** |
| Strategic sale | B standalone value; no premium | D | No definitive agreement, filed consideration or synergy plan exists. **J** |
| Distress recovery | Zero after floor; unfloored `$(8.02)/share` | E | Recovery haircuts and `$3bn` remediation/administration claim are judgments representing the outcome’s correlated trust and funding failure. **J** |

## Operating and valuation mechanics

Owner cash flow is:

`net income common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

Net income contains operating SBC expense and financing interest but excludes income from excess cash and strategic investments. There are no owner funding shortfalls in A–C; if one occurred, the fixed-share model would treat it as owner funding at `r`, not new shares.

The condensed operating balance sheet begins with:

- Operating cash `$5,000m`.
- Net working capital `$(1,742)m`.
- Credit assets `$9,305m`.
- PPE, intangibles and lease assets `$2,481m`.
- Goodwill `$10,968m`.

Working-capital investment, other reinvestment and capex less D&A roll those balances. Financing debt rolls by net borrowing; owner operating capital balances the schedule exactly.

For P11:

- `net investment = (g/R) × NOPAT`
- `owner cash flow = net income − net investment + L × net investment`
- `terminal value = owner cash flow / (r−g)`

Discount factors were constructed through repeated decimal multiplication rather than `[math]::Pow`.

## Limitations and evidence disagreements

- Product revenue and profit are not disclosed. The three-business revenue split is a modeling judgment and could be materially wrong even if total revenue is right.
- Management’s Q4 revenue guidance is currency-neutral; applying its midpoint to reported Q4 2025 revenue implicitly assumes no material translation difference.
- There was no detailed FY2027 guidance. P1 therefore contains more judgment than a conventional calendar-year forecast.
- The latest liquidity balance is September 30, while the diluted-share estimate uses the October 21 basic count. Undisclosed post-quarter repurchase cash may make `$8,815m` of excess assets too high.
- `$1,728m` of strategic investments includes `$1,602m` of non-marketable securities. Carrying value may not be realizable promptly.
- The `$5bn` operating-cash reserve is not disclosed by PayPal. Regulatory, foreign-subsidiary and customer-protection constraints could require more or less.
- The net operating balance sheet is a valuation roll, not a forecast GAAP balance sheet. Goodwill is held constant; any impairment would be noncash and would not create value.
- The model assumes existing debt is refinanced. It does not assume lenders fund operating shortfalls.
- A and B use returns on new capital below PayPal’s recent derived ROIC. Nevertheless, whether infrastructure barriers can sustain even 11% after period 10 is the central terminal-value disagreement.
- D has no transaction premium because evidence is missing, not because a sale necessarily occurs at standalone value.
- E’s unfloored recovery is highly judgmental; the common-equity floor is the robust part.
- No stock price, analyst target, consensus forecast or reverse DCF was used.

## Source register

**M1.** U.S. Department of the Treasury, [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Exact location: November 24, 2026 row, 10-year column, 4.91%. Retrieved November 24, 2026.

**M2.** Aswath Damodaran, [“Damodaran Online—Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Exact location: homepage ERP update, “Implied ERP on November 1, 2026 = 4.41% (Trailing 12 month, with adjusted payout).” Retrieved November 24, 2026.

**M3.** PayPal Holdings, Inc., [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm), filed October 27, 2026. Exact locations: cover; financial statements pp. 3–10; Note 6 leases p. 15; Note 7 interest income, interest expense and strategic-investment results p. 18; Note 8 investments pp. 19–23; Note 12 debt pp. 36–38; MD&A pp. 48–61. Retrieved November 24, 2026.

**M4.** PayPal Holdings, Inc., [“3Q’26 Performance”](https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Presentation.pdf), October 27, 2026. Exact locations: strategy and business drivers slides 3–6; guidance slides 8–9; TPV mix slides 11–12; transaction economics and credit slides 13–18. Retrieved November 24, 2026.

**M5.** PayPal Holdings, Inc., [“Q3 2026 Earnings Call—Corrected Transcript”](https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Transcript.pdf), October 27, 2026. Exact locations: operating-path discussion pp. 3–6; Q4 guidance pp. 7–8; 2027 investment and medium-term discussion pp. 14–17. Retrieved November 24, 2026.

**M6.** PayPal Holdings, Inc., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm), filed February 3, 2026. Exact locations: financial statements pp. 57–63; Notes 1–5, 12, 17 and 18, pp. 64–119. Retrieved November 24, 2026.

**M7.** Fiserv, Inc., [“Q3 2026 Earnings Release”](https://investors.fiserv.com/static-files/b2a63543-3dbd-4b80-bce8-dbfe00f5fa28), November 4, 2026. Exact location: p. 1, GAAP Merchant Solutions operating margin of 28.7% for Q3 and 28.4% for the first nine months of 2026. Retrieved November 24, 2026.

**M8.** Aswath Damodaran, [“Return on Capital by Industry”](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.htm), January 2026 update. Exact locations: column definitions and “Total Market (without financials)” normalized ROIC of 14.92%; “Business & Consumer Services” normalized ROIC of 30.96%. Retrieved November 24, 2026.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 23.00% | Between PayPal FY2025’s 18.3% and Fiserv Merchant Solutions’ 28.7% Q3 2026 margin | Regulatory footprint, scale, checkout/customer captivity, Venmo engagement and data/risk know-how hold | 15.00% | Damodaran ex-financial normalized market ROIC 14.92%; below PayPal derived 20.94% |
| B | 20.00% | Modestly above PayPal FY2025 and below Fiserv Merchant Solutions | Structural licenses, integrations and processing scale; customer captivity fails | 11.00% | Above `r` but materially below PayPal’s 20.94% and broad-market 14.92% |
| C | 12.00% | Stressed judgment below PayPal history; no close public product-level peer | None that protects excess returns; licenses only permit operation | 9.32% | None; set equal to `r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $158.41 | $115.78 | $124.52 | $129.27 |
| B | $110.31 | $84.26 | $88.88 | $92.26 |
| C | $53.75 | $45.10 | $47.03 | $47.97 |

The ratios-held sensitivity keeps P5 operating margin, capex/revenue, D&A/revenue and working-capital ratio through P10; segment growth and other reinvestment remain on their base paths.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated renewal | 0.25 | $133.70 |
| B | Infrastructure pivot | 0.45 | $95.38 |
| C | Ecosystem squeeze | 0.25 | $48.92 |
| D | Strategic sale | 0.04 | $95.38 |
| E | Distress restructuring | 0.01 | $0.00 |
| **Σ** | **Probability-weighted fair value** | **1.00** | **$92.39** |