**Constants | November 30, 2026 | \(r=0.0934=0.0493+0.0441\)**, using the November 30 nominal 10-year Treasury par yield and Damodaran’s November 1 U.S. implied equity risk premium, trailing 12 months with adjusted payout. **164,814,320 diluted Class A equivalents**, **$94 million excess assets**, and **\(L=109{,}495/140{,}653=0.7784761078683\ldots\)**. Schedules are in USD millions, subscriber and line counts in millions, and equity values in USD per Class A share. Sources were retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Charter, 3Q26 Debt Schedule & Share Count, pp. 5–9](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318)

## Outcome schedules and values

Period 1 ends November 30, 2027. Each following period ends November 30, through period 10 in 2036. Cash flows are discounted at period end. The model reproduces the $100 present value of $121 discounted twice at 10%. All 30 annual balance sheets reconcile before rounding, and period-10 revenue growth is within two percentage points of terminal growth in all three operating cases. [PowerShell valuation](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261130T210927Z-f8c0/workings/03-model-dcf.ps1), [PowerShell inputs](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261130T210927Z-f8c0/workings/03-model-inputs.ps1)

**Reading the schedules.** Charter has one reportable segment. The sales vector shows residential Internet / residential mobile service / residential video / residential voice / legacy Charter small business / legacy Charter enterprise / legacy Cox business / advertising / other. The cash schedule shows strategic reinvestment and the deferred tax increase separately. Other reinvestment in the owner-cash formula is strategic reinvestment less that increase. The balance sheet includes $550 of operating cash and $97,663 of franchises and goodwill in every period. Net operating assets equal cash plus plant, customer intangibles, net working capital, franchises and goodwill, and other net operating assets, less deferred tax. Funded debt, $8,022 of separately tracked financing claims, and common book equity fund those assets. Visible totals may differ due to rounding.

### A | Convergence Takes Hold

**$624.16 per share**, also the unfloored value. Internet revenue starts recovering in period 2 and paid mobile attachment increases the contribution earned from the network. Realized integration and operating savings carry more of the margin improvement in periods 2–4. Later improvement comes from paid service mix, lower programming volume and shared costs spread across a growing base. Operating margin ends at **26.4%**, with capex at **18.7% of revenue**. Positive borrowing resumes as investment rises, after an initial reduction in debt.

| P | Sales by product | Revenue | Growth | EBIT / margin | SBC | D&A | Interest | Book / cash tax | Net income to common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27771 / 5160 / 13759 / 1328 / 4361 / 3121 / 3429 / 1853 / 4719 | 65501 | −1.3% | 13193 / 20.1% | 786 | 11596 | 5805 | 1736 / 1201 | 5227 |
| 2 | 27847 / 5791 / 13344 / 1177 / 4400 / 3217 / 3516 / 2041 / 5041 | 66374 | 1.3% | 13911 / 21.0% | 796 | 11786 | 5653 | 1941 / 1442 | 5893 |
| 3 | 28423 / 6467 / 13036 / 1049 / 4476 / 3329 / 3624 / 1872 / 5383 | 67659 | 1.9% | 15060 / 22.3% | 781 | 11808 | 5669 | 2207 / 1749 | 6759 |
| 4 | 29263 / 7128 / 12742 / 946 / 4573 / 3446 / 3737 / 2037 / 5707 | 69577 | 2.8% | 16423 / 23.6% | 768 | 11676 | 5544 | 2556 / 2205 | 7897 |
| 5 | 30134 / 7788 / 12424 / 862 / 4678 / 3560 / 3846 / 1905 / 6020 | 71217 | 2.4% | 17469 / 24.5% | 783 | 11496 | 5660 | 2775 / 2524 | 8609 |
| 6 | 31029 / 8440 / 12111 / 795 / 4784 / 3668 / 3947 / 2079 / 6283 | 73135 | 2.7% | 18622 / 25.5% | 791 | 11345 | 5685 | 3040 / 2911 | 9471 |
| 7 | 31922 / 9061 / 11860 / 741 / 4885 / 3771 / 4042 / 1944 / 6512 | 74737 | 2.2% | 19405 / 26.0% | 787 | 11339 | 5720 | 3216 / 3148 | 10044 |
| 8 | 32793 / 9636 / 11620 / 698 / 4983 / 3870 / 4131 / 2126 / 6653 | 76510 | 2.4% | 20161 / 26.4% | 803 | 11466 | 5828 | 3368 / 3368 | 10539 |
| 9 | 33638 / 10172 / 11436 / 665 / 5078 / 3963 / 4215 / 1983 / 6707 | 77857 | 1.8% | 20555 / 26.4% | 818 | 11640 | 5970 | 3428 / 3428 | 10733 |
| 10 | 34470 / 10685 / 11313 / 640 / 5170 / 4051 / 4291 / 2175 / 6754 | 79548 | 2.2% | 21015 / 26.4% | 835 | 11982 | 6124 | 3499 / 3499 | 10967 |

| P | Capex | Δ working capital | Strategic / Δ deferred tax | Net borrowing | Owner cash | PV | Plant / customer intangibles | Working capital | Other net / deferred tax | Net operating assets | Funded debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12717 | 208 | 254 / 535 | −2764 | 1414 | 1293 | 65681 / 4441 | −3400 | −3633 / 19421 | 141882 | 105767 | 28094 |
| 2 | 12058 | 78 | 227 / 499 | −913 | 4901 | 4100 | 67099 / 3295 | −3321 | −3406 / 19920 | 141961 | 104853 | 29085 |
| 3 | 11267 | 38 | 202 / 458 | −3201 | 4317 | 3302 | 67496 / 2358 | −3284 | −3204 / 20377 | 141202 | 101652 | 31527 |
| 4 | 10833 | −12 | 177 / 351 | −801 | 8125 | 5684 | 67395 / 1616 | −3296 | −3027 / 20729 | 140173 | 100852 | 31299 |
| 5 | 10800 | 1 | 152 / 251 | −618 | 8785 | 5622 | 67277 / 1038 | −3295 | −2874 / 20980 | 139379 | 100233 | 31123 |
| 6 | 11640 | −28 | 127 / 129 | 207 | 9412 | 5508 | 68019 / 592 | −3323 | −2747 / 21109 | 139644 | 100440 | 31182 |
| 7 | 12462 | −18 | 111 / 68 | 893 | 9790 | 5240 | 69461 / 272 | −3341 | −2636 / 21178 | 140791 | 101333 | 31436 |
| 8 | 13287 | −45 | 101 / 0 | 1461 | 10124 | 4956 | 71496 / 58 | −3386 | −2535 / 21178 | 142668 | 102794 | 31852 |
| 9 | 14051 | −23 | 100 / 0 | 1937 | 10181 | 4558 | 73965 / 0 | −3409 | −2435 / 21178 | 145156 | 104731 | 32403 |
| 10 | 14906 | −55 | 100 / 0 | 2311 | 10309 | 4221 | 76888 / 0 | −3464 | −2335 / 21178 | 148124 | 107041 | 33061 |

### B | Local Scale Holds

**$383.61 per share**, also the unfloored value. The local network protects enough penetration for the business to earn through the upgrade cycle. Internet revenue bottoms in period 3. Mobile and business services cushion the video decline. Margin reaches a low in period 2, as savings still have to absorb customer losses and transition costs. As duplicate costs fall, Internet revenue stabilizes and acquired-intangible amortization runs off, operating margin reaches **22.1%**, close to the combined trailing operating proxy. Capex settles at **18.0% of revenue**.

| P | Sales by product | Revenue | Growth | EBIT / margin | SBC | D&A | Interest | Book / cash tax | Net income to common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27592 / 5152 / 13759 / 1325 / 4329 / 3084 / 3389 / 1853 / 4708 | 65191 | −1.8% | 12716 / 19.5% | 782 | 11596 | 5807 | 1624 / 1120 | 4860 |
| 2 | 27020 / 5708 / 13216 / 1168 / 4313 / 3130 / 3420 / 2041 / 4989 | 65005 | −0.3% | 12437 / 19.1% | 780 | 11786 | 5637 | 1598 / 1179 | 4777 |
| 3 | 26858 / 6266 / 12803 / 1035 / 4328 / 3191 / 3474 / 1872 / 5282 | 65109 | 0.2% | 12603 / 19.4% | 751 | 11778 | 5473 | 1676 / 1320 | 5029 |
| 4 | 26956 / 6805 / 12470 / 927 / 4359 / 3261 / 3536 / 2037 / 5558 | 65908 | 1.2% | 13282 / 20.2% | 728 | 11574 | 5249 | 1888 / 1622 | 5721 |
| 5 | 27223 / 7312 / 12151 / 843 / 4402 / 3333 / 3599 / 1905 / 5809 | 66577 | 1.0% | 13751 / 20.7% | 732 | 11315 | 5370 | 1970 / 1787 | 5986 |
| 6 | 27608 / 7789 / 11868 / 777 / 4458 / 3403 / 3661 / 2079 / 6004 | 67646 | 1.6% | 14430 / 21.3% | 732 | 11073 | 5404 | 2121 / 2031 | 6480 |
| 7 | 28072 / 8238 / 11621 / 724 / 4520 / 3471 / 3720 / 1944 / 6165 | 68475 | 1.2% | 14789 / 21.6% | 721 | 10957 | 5469 | 2190 / 2144 | 6705 |
| 8 | 28562 / 8658 / 11409 / 682 / 4587 / 3538 / 3776 / 2126 / 6316 | 69655 | 1.7% | 15259 / 21.9% | 731 | 10954 | 5566 | 2278 / 2278 | 6990 |
| 9 | 29109 / 9052 / 11231 / 648 / 4656 / 3602 / 3829 / 1983 / 6484 | 70594 | 1.3% | 15523 / 22.0% | 741 | 10980 | 5692 | 2310 / 2310 | 7095 |
| 10 | 29683 / 9432 / 11057 / 620 / 4726 / 3666 / 3882 / 2175 / 6643 | 71885 | 1.8% | 15890 / 22.1% | 755 | 11156 | 5817 | 2367 / 2367 | 7281 |

| P | Capex | Δ working capital | Strategic / Δ deferred tax | Net borrowing | Owner cash | PV | Plant / customer intangibles | Working capital | Other net / deferred tax | Net operating assets | Funded debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12717 | 220 | 254 / 504 | −3015 | 754 | 689 | 65681 / 4441 | −3388 | −3633 / 19389 | 141925 | 105516 | 28388 |
| 2 | 11875 | 128 | 227 / 419 | −3802 | 951 | 795 | 66916 / 3295 | −3260 | −3406 / 19808 | 141950 | 101714 | 32215 |
| 3 | 10792 | 103 | 202 / 356 | −4853 | 1213 | 928 | 66867 / 2358 | −3157 | −3204 / 20164 | 140913 | 96861 | 36031 |
| 4 | 10242 | 41 | 177 / 266 | −1488 | 5612 | 3927 | 66276 / 1616 | −3115 | −3027 / 20430 | 139534 | 95373 | 36139 |
| 5 | 10063 | 41 | 152 / 183 | −967 | 6262 | 4007 | 65602 / 1038 | −3075 | −2874 / 20613 | 138291 | 94405 | 35864 |
| 6 | 10686 | 0 | 127 / 90 | −273 | 6558 | 3838 | 65660 / 592 | −3074 | −2747 / 20703 | 137941 | 94132 | 35786 |
| 7 | 11278 | 8 | 111 / 47 | 306 | 6618 | 3542 | 66301 / 272 | −3066 | −2636 / 20750 | 138334 | 94439 | 35873 |
| 8 | 11861 | −25 | 101 / 0 | 765 | 6772 | 3315 | 67421 / 58 | −3091 | −2535 / 20750 | 139316 | 95203 | 36091 |
| 9 | 12367 | −15 | 100 / 0 | 1146 | 6769 | 3030 | 68866 / 0 | −3105 | −2435 / 20750 | 140789 | 96350 | 36417 |
| 10 | 12959 | −43 | 100 / 0 | 1448 | 6869 | 2812 | 70669 / 0 | −3148 | −2335 / 20750 | 142648 | 97797 | 36829 |

### C | Access Commoditizes

**$0.00 per share**, versus **−$74.73 unfloored**. Broadband rate and volume erode together early. Slower losses and modest price recovery stabilize nominal revenue late. Fixed network costs, wholesale mobile expense and defense spending absorb the benefit of integration savings and lower programming costs. Operating margin ends at **8.9%**, and continuing network defense holds capex at **19.8% of revenue**. Existing debt rolls under the weigh stage’s going-concern premise. The model assumes no incremental borrowing in periods 8–10. Negative owner cash from period 5 represents owner contributions, and the forecast produces a negative terminal common cash stream. Access to conventional refinancing at that point is a material condition of C.

| P | Sales by product | Revenue | Growth | EBIT / margin | SBC | D&A | Interest | Book / cash tax | Net income to common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27326 / 5035 / 13616 / 1321 / 4289 / 3051 / 3352 / 1853 / 4678 | 64521 | −2.8% | 11979 / 18.6% | 774 | 11596 | 5811 | 1450 / 994 | 4294 |
| 2 | 26050 / 5383 / 12759 / 1158 / 4219 / 3054 / 3336 / 2041 / 4900 | 62900 | −2.5% | 10387 / 16.5% | 755 | 11801 | 5681 | 1106 / 802 | 3175 |
| 3 | 24708 / 5735 / 11988 / 1020 / 4167 / 3067 / 3337 / 1872 / 5128 | 61022 | −3.0% | 8887 / 14.6% | 704 | 11881 | 5688 | 752 / 573 | 2022 |
| 4 | 23578 / 6065 / 11334 / 909 / 4124 / 3082 / 3341 / 2037 / 5338 | 59807 | −2.0% | 7817 / 13.1% | 660 | 11846 | 5762 | 483 / 396 | 1146 |
| 5 | 22735 / 6363 / 10784 / 820 / 4093 / 3100 / 3347 / 1905 / 5524 | 58670 | −1.9% | 6760 / 11.5% | 645 | 11768 | 6101 | 282 / 243 | −48 |
| 6 | 22116 / 6635 / 10318 / 747 / 4075 / 3124 / 3360 / 2079 / 5656 | 58110 | −1.0% | 6162 / 10.6% | 629 | 11657 | 6285 | 192 / 184 | −739 |
| 7 | 21734 / 6881 / 9921 / 689 / 4074 / 3155 / 3379 / 1944 / 5757 | 57534 | −1.0% | 5568 / 9.7% | 606 | 11532 | 6382 | 103 / 101 | −1342 |
| 8 | 21522 / 7112 / 9611 / 642 / 4085 / 3190 / 3403 / 2126 / 5851 | 57541 | 0.0% | 5337 / 9.3% | 604 | 11425 | 6465 | 72 / 72 | −1626 |
| 9 | 21503 / 7328 / 9383 / 605 / 4108 / 3228 / 3430 / 1983 / 5968 | 57537 | 0.0% | 5119 / 8.9% | 604 | 11284 | 6595 | 47 / 47 | −1947 |
| 10 | 21659 / 7536 / 9210 / 577 / 4140 / 3268 / 3459 / 2175 / 6083 | 58106 | 1.0% | 5175 / 8.9% | 610 | 11252 | 6679 | 58 / 58 | −1987 |

| P | Capex | Δ working capital | Strategic / Δ deferred tax | Net borrowing | Owner cash | PV | Plant / customer intangibles | Working capital | Other net / deferred tax | Net operating assets | Funded debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12809 | 241 | 254 / 456 | −2433 | 608 | 556 | 65773 / 4441 | −3367 | −3633 / 19341 | 142086 | 106098 | 27966 |
| 2 | 12433 | 203 | 227 / 304 | −1934 | 483 | 404 | 67551 / 3295 | −3164 | −3406 / 19645 | 142845 | 104165 | 30658 |
| 3 | 11942 | 213 | 202 / 179 | −1380 | 345 | 264 | 68550 / 2358 | −2951 | −3204 / 19824 | 143142 | 102785 | 32335 |
| 4 | 11625 | 156 | 177 / 87 | −897 | 224 | 157 | 69070 / 1616 | −2795 | −3027 / 19911 | 143167 | 101888 | 33257 |
| 5 | 11325 | 139 | 152 / 39 | −148 | −6 | −4 | 69205 / 1038 | −2656 | −2874 / 19950 | 142977 | 101739 | 33215 |
| 6 | 11211 | 89 | 127 / 8 | −185 | −686 | −402 | 69205 / 592 | −2566 | −2747 / 19958 | 142739 | 101554 | 33163 |
| 7 | 11212 | 81 | 111 / 2 | −101 | −1314 | −703 | 69206 / 272 | −2485 | −2636 / 19960 | 142609 | 101454 | 33134 |
| 8 | 11299 | 34 | 101 / 0 | 0 | −1635 | −800 | 69294 / 58 | −2451 | −2535 / 19960 | 142619 | 101454 | 33143 |
| 9 | 11389 | 32 | 100 / 0 | 0 | −2184 | −978 | 69457 / 0 | −2419 | −2435 / 19960 | 142856 | 101454 | 33380 |
| 10 | 11511 | −12 | 100 / 0 | 0 | −2334 | −956 | 69716 / 0 | −2431 | −2335 / 19960 | 143203 | 101454 | 33727 |

### D | Debt Restructuring

**$0.00 per share**, versus **−$66.18 unfloored** on a present-value basis. The middle case is a 2030 reorganization or going-concern sale during the maturity concentration. Estimated distressed EBITDA of $15,448 is period-4 C adjusted EBITDA reduced by a judgmental 25% disruption haircut. The 6.1773× recovery benchmark divides Charter’s historical $15,400 reorganization midpoint by its $2,493 2009 pro forma EBITDA. The 2009 capital structure and product mix limit the precision of the benchmark. The old common was canceled in that proceeding. [Charter, FY2011 Form 10-K, Note 3, Fresh Start Accounting](https://www.sec.gov/Archives/edgar/data/1091667/000109166712000026/chtr12312011-10k.htm), [Charter, FY2009 results, pro forma adjusted EBITDA](https://ir.charter.com/news-releases/news-release-details/charter-reports-fourth-quarter-and-annual-2009-financial-and/), [Charter, 2009 restructuring filing, Plan and Confirmation Order](https://www.sec.gov/Archives/edgar/data/1091667/000109166709000206/exhibit99_3.htm)

| Recovery waterfall in period 4 | USD millions |
|---|---:|
| Enterprise recovery | 95,426 |
| Excess assets | 94 |
| Reorganization and sale costs, judgment | −1,200 |
| Funded debt, period-4 proxy | −101,888 |
| Accrued interest, swap and both preferred claims | −8,022 |
| Unfloored residual to existing common | −15,589 |
| Residual distributed to existing common | 0 |

### Terminal and valuation bridge

The terminal calculation uses period-10 operating margin, with period-11 revenue, D&A and other ratios advanced at \(g\). Net investment is \(g/R\) times normalized NOPAT. Borrowing is \(L\) times net investment in the base terminal. Interest uses closing period-10 debt. Period-11 common owner cash is the common income equivalent less net investment plus borrowing. Terminal value is that cash flow divided by \(r-g\), as of period 10. This assumes continued access to terminal growth borrowing in C even though the explicit forecast ends with incremental borrowing constrained. That prescribed terminal funding treatment improves C’s raw value and leaves its equity floor unchanged.

| Item | A | B | C |
|---|---:|---:|---:|
| Period-10 growth | 2.17% | 1.83% | 0.99% |
| Terminal \(g\) | 2.20% | 1.60% | 0.80% |
| \(r\) | 9.34% | 9.34% | 9.34% |
| Return on new capital \(R\) | 12.00% | 10.50% | 9.34% |
| Period-11 NOPAT reinvested, \(g/R\) | 18.33% | 15.24% | 8.57% |
| Period-11 revenue | 81,298 | 73,035 | 58,571 |
| Period-11 EBIT / interest / tax | 21,478 / 6,288 / 3,569 | 16,145 / 5,944 / 2,397 | 5,216 / 6,732 / 58 |
| Period-11 NOPAT | 16,430 | 12,351 | 3,990 |
| Implied period-11 capex | 15,232 | 13,166 | 11,603 |
| Period-11 common income equivalent | 10,832 | 7,269 | −1,999 |
| Period-11 net investment / borrowing | 3,012 / 2,345 | 1,882 / 1,465 | 342 / 266 |
| Period-11 owner cash | 10,165 | 6,852 | −2,075 |
| Terminal value at period 10 | 142,364 | 88,523 | −24,297 |
| PV of periods 1–10 | 44,485 | 26,884 | −2,461 |
| PV of terminal value | 58,292 | 36,246 | −9,949 |
| Excess assets | 94 | 94 | 94 |
| Unfloored USD per share | **624.16** | **383.61** | **−74.73** |

Charter’s derived FY2025 ROIC was **8.67%**, using $12,908 of EBIT, a 23.5% normalized tax rate, and average invested capital of $113,872. The capital inputs were debt plus total book equity less unrestricted cash and standalone investments. Those were \(93{,}933+19{,}707-459-142=113{,}039\) for FY2024 and \(94{,}756+20{,}519-477-94=114{,}704\) for FY2025. A combined trailing proxy is **7.94%**, using $27,299 of EBITDA less $12,035 of D&A and $661 of SBC, taxed at 23.5% over September operating capital. The proxy uses endpoint capital and an EBITDA-based numerator. The terminal \(R\) measures returns on **new** investment. It differs from the historical return on the entire acquired asset base. [Charter, FY2025 Form 10-K, pp. F-4–F-5 and Note 6](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [Charter, 3Q26 Trending Schedule, pp. 4 and 8](https://ir.charter.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c)

## Material inputs and evidence

**Opening balance and date bridge, all outcomes.** September’s $109,495 borrowing numerator uses $107,052 debt at carrying value, $1,180 of short-term vendor financing, a $717 finance lease proxy, the $387 sterling swap liability and $159 carrying value of CHTRP. The $140,653 operating capital denominator adds $29,820 of equity and $1,455 accrued interest, and excludes $23 of cash above the $550 minimum and $94 of standalone investments. The $717 is the latest separately disclosed Cox finance lease figure available, split $38 current and $679 long-term at June 30, and carried forward as a September estimate. The $550 operating minimum is a judgment anchored to $573 at September and the recent sub-$500 balances. The $94 is the FY2025 carrying amount of other investments, used as a realizable-value proxy because a current balance and sale value were unavailable. Strategic equity-method investments, primarily Xumo, remain in operations. No investment income is forecast on the standalone amount. [Charter, Q3 2026 Form 10-Q, balance sheet and Notes 5–7, 10](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm), [Charter August 3 Form 8-K, Cox debt and finance leases, PDF p. 14](https://ir.charter.com/static-files/f3cadba0-1cee-42f5-8b4f-a52b198c1cd7#page=14), [Charter FY2025 Form 10-K, pp. F-4 and F-14, Note 6](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm)

The November tender accepted $2,719 face for $1,500.461 before interest and fees. The November bridge assumes settlement, adds a $25 fee and accrued-interest allowance, and estimates $724 of October–November owner cash before borrowing as two-thirds of projected Q4 cash. The implied revolver draw is $779, within the September reported $2,400 availability. This is a funding estimate. The offer described primarily cash funding with potential revolver use, and the actual cash split and subsequent company-wide debt movements were unavailable. Estimated opening face-funded debt is $108,531, including vendor financing and finance leases. At November 30 estimated operating cash is $550, plant $63,203, customer intangibles $5,798, NWC −$3,608, other net operating assets −$3,887, and deferred tax $18,885. Net operating assets are $140,834 and common book equity is $24,281. [Charter, November 18 tender results, prices and accepted amounts](https://ir.charter.com/news-releases/news-release-details/charter-announces-expiration-and-results-tender-offers-eight/), [Charter Operating and CCO Capital, Offer to Purchase, p. 20, Source and Amount of Funds](https://www.dfking.com/charter/OTP.pdf#page=20), [Charter Q3 2026 Form 10-Q, Item 2, Liquidity](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm)

**Operating and financing classification, A–C.** The equipment installment facility is tied to receivables. The $1,696 facility offsets $2,700 of current and noncurrent receivables and $43 of restricted cash within net device working capital. Its opening 4.86% funding cost moves with the device balance and is charged in operating earnings. Operating leases and ordinary vendor payables, including the $608 supplier early-payment program, stay in operations. Finance leases and the distinct vendor deferred-payment borrowing are financing. Cash capex is charged as paid, with opening capex payables held in other net operating balances. Pension service and ordinary employee-benefit costs are operating. The legacy Charter unfunded pension balance stays in other net operating liabilities with ordinary funding embedded in operating costs. The pro forma Cox accounts remove the seller’s allocated non-service pension benefit. Deferred taxes are operating financing from timing and are rolled separately. The swap, accrued interest and mandatory CHTRP claim are financing. Any future tax receivables agreement payments or associated basis benefits depend on exchanges, and the forecast assumes no qualifying future exchange cash flows. [Charter Q3 2026 Form 10-Q, Notes 3, 5–7, 10–11 and 15](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm), [Charter FY2025 Form 10-K, Notes 8, 17 and 21](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [Charter August 3 Form 8-K Exhibit 99.2, pro forma adjustment (f)](https://www.sec.gov/Archives/edgar/data/1271834/000110465926089522/tm2621789d1_ex99-2.htm)

**Period 1 construction, A–C.** Period 1 combines modeled December 2026 with January–November 2027. December is one-third of estimated Q4. Later periods blend the preceding fiscal December and the following 11 months. Q4 residential exit counts are 32.04 Internet, 13.48 mobile, 13.19 video and 4.78 voice, starting at September counts of 32.289, 12.992, 13.298 and 4.952. Each Q3 product price proxy equals Q3 product revenue divided by three months and average Q2/Q3 subscribers. Those prices move by 0%, 0%, −1% and +0.5% in Q4. Quarterly business and other product estimates are $1,092 small business, $770 enterprise, $865 Cox business, $560 ads and $1,180 other. The Q4 advertising and equipment uplift reflects election and holiday timing. Combined Q4 modeled revenue is $16,618, versus $16,505 in Q3 and $16,744 in prior-year Q4. Modeled Q4 adjusted EBITDA is $6,638 versus $6,587 in Q3, including $125 transition costs. Q4 capex of $3,226 reconciles to the $13,000 FY2026 guidance excluding transition after deducting $9,924 of combined nine-month capex less $70 of transition capex, then adding $80 of Q4 transition. Q4 D&A is $3,040, including $440 of customer amortization, and cash taxes are $350. Working-capital investment of $110 and strategic spend of $75 complete the Q4 bridge. These are estimates, including monthly weights, and December has no reported balance or income statement at the valuation date. [Charter, 3Q26 Trending Schedule, pp. 1, 4, 6 and 8](https://ir.charter.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c), [Charter, November 6 Form 8-K Exhibit 99.1, Capital Expenditures and pro forma operating results](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm)

**Volume and price, A–C.** The following annual fiscal assumptions are judgments in basis points for FY2027–36. Residential revenue uses average units times monthly realized price. The commercial starting values are Q3 annualized. Cox business grows 40 bp below legacy enterprise growth. Voice realized price increases 200 bp annually. Core advertising starts at $1,800 and grows 100 bp annually, with election-year additions of $225, $180, $185, $195 and $205 in FY2028, 2030, 2032, 2034 and 2036. Other revenue starts from annualized Q3, with 55% linked to mobile line growth, capped at 1.85× Q3 lines for the handset sales proxy. The balance grows 200 bp annually, with rural subsidy runoff of $35, $80 and then $114 in periods 6, 7 and 8 onward. Historical losses, newer mobile uptake, the timing of the Cox offer and the competition observed at AT&T and Verizon anchor the paths. The evidence supports differing rates of erosion and maturation. Customer-level response to price remains unavailable. [Charter, 3Q26 Trending Schedule, pp. 1, 4 and 7](https://ir.charter.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c), [AT&T, Q3 2026 release, Advanced Connectivity](https://www.sec.gov/Archives/edgar/data/732717/000073271726000370/t-3q2026exhibit991.htm), [Verizon, Q3 2026 release, Broadband](https://www.sec.gov/Archives/edgar/data/732712/000073271226000049/a2026q3exhibit99.htm)

| Driver | A | B | C |
|---|---|---|---|
| Internet unit growth | −100, 50, 150, 150, 140, 130, 120, 100, 90, 80 | −240, −170, −100, −60, −30, 0, 0, 10, 15, 20 | −310, −340, −350, −320, −280, −250, −175, −125, −75, −25 |
| Internet price growth | −70, 70, 120, 150, 150, 160, 160, 160, 160, 160 | −70, 0, 90, 125, 150, 160, 170, 170, 180, 180 | −140, −160, −180, −120, −50, 0, 50, 60, 100, 130 |
| Mobile line growth | 1200, 1100, 900, 800, 700, 600, 500, 400, 350, 300 | 1100, 900, 800, 650, 550, 450, 380, 320, 275, 250 | 850, 700, 600, 490, 390, 320, 250, 210, 190, 170 |
| Mobile price growth | 0, 100, 150, 150, 160, 170, 170, 170, 170, 170 | 30, 100, 110, 120, 130, 140, 150, 150, 150, 150 | −100, −60, 0, 25, 45, 65, 80, 100, 100, 100 |
| Video unit growth | −200, −200, −250, −300, −300, −300, −300, −300, −250, −250 | −400, −400, −400, −400, −400, −350, −350, −300, −300, −300 | −525, −600, −600, −575, −525, −500, −450, −400, −350, −300 |
| Video price growth | −200, −100, 0, 50, 50, 50, 100, 100, 125, 150 | −100, 0, 100, 150, 150, 150, 150, 150, 150, 150 | −150, −90, 0, 50, 75, 90, 100, 125, 150, 150 |
| Voice unit growth | −1400, −1300, −1200, −1100, −1000, −900, −800, −700, −600, −500 | −1450, −1350, −1250, −1150, −1000, −900, −800, −700, −650, −600 | −1500, −1400, −1300, −1200, −1100, −1000, −900, −800, −700, −600 |
| Enterprise revenue growth | 250, 325, 350, 350, 330, 300, 280, 260, 240, 220 | 120, 160, 200, 220, 220, 210, 200, 190, 180, 180 | 0, 20, 45, 50, 60, 80, 100, 110, 120, 125 |
| Small-business revenue growth | 0, 100, 180, 220, 230, 225, 210, 200, 190, 180 | −80, −30, 40, 75, 100, 130, 140, 150, 150, 150 | −180, −160, −120, −100, −75, −40, 0, 30, 60, 80 |

**Costs and margin, A–C.** The Q4 estimated costs are $2,360 programming, $2,300 other direct, $1,670 field and technology, $875 customer care, $1,100 marketing and sales, $1,550 overhead, $125 transition and $200 SBC. Forecast expenses start from Charter’s Q3 combined annualized costs. Programming starts at $9,384 and moves with video volume and annual cost per unit of +2.4% in A, +2.6% in B and +2.7% in C. The $9,072 annualized other direct cost splits into $1,800 Internet, $3,400 mobile, $2,100 video and $1,772 advertising and ancillary. This allocation is a judgment because Charter publishes the pool. Internet and video direct unit costs rise 1.8% and 1.5% annually. The ancillary pool tracks advertising and other revenue. Field, care, selling and overhead start at $6,720 / $3,528 / $4,512 / $6,152. Their Internet-volume-sensitive shares are 33% / 65% / 46% / 20%, and their annual cost escalators are 1.6% / 1.9% / 1.4% / 1.8%. Ordinary technology and R&D expense is embedded in those filed categories. Savings reduce overhead, transition costs are expensed, and defense spend adds to sales. SBC stays an expense, at 1.20%, 1.20%, 1.15%, 1.10%, 1.10%, 1.08%, and 1.05% from fiscal year 7 onward. This is an economic cost under constant shares. [Charter, 3Q26 Trending Schedule, pp. 4 and 8](https://ir.charter.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c), [Charter, Q3 2026 Form 10-Q, Notes 12–13](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm), [Charter, November 6 Form 8-K Exhibit 99.1, operating redesign and expense drivers](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm)

| Fiscal-year input, FY2027–36 | A | B | C |
|---|---|---|---|
| Mobile direct unit cost, bp | −150, −150, −100, −75, −50, 0, 50, 75, 100, 100 | −25, 0, 50, 75, 100, 110, 125, 125, 125, 125 | 50, 75, 110, 130, 145, 155, 160, 160, 160, 160 |
| Gross savings, USDm | 900, 1800, 2400, 2500 thereafter | 650, 1250, 1650, 1800 thereafter | 550, 1050, 1450, 1600, 1650 thereafter |
| Transition expense, USDm | 500, 350, 180, 75, then 0 | 520, 400, 235, 110, 25, then 0 | 520, 450, 300, 160, 75, then 0 |
| Competitive defense, USDm | 220, 300, 320, 290, 270, 250, 240, 235, 230, 230 | 275, 350, 425, 450 thereafter | 380, 535, 685, 825, 900, 925, 900, 875, 850, 825 |

**Reinvestment and tax, A–C.** Pre-fade annual fiscal capex for FY2027–31 is $12,700 / $12,000 / $11,200 / $10,800 / $10,800 in A, $12,700 / $11,800 / $10,700 / $10,200 / $10,050 in B, and $12,800 / $12,400 / $11,900 / $11,600 / $11,300 in C. The starting paths reflect recent combined capex and lower rural extension spend alongside continuing upgrades. The unfaded FY2032–36 cash capex budgets are $11,100 / $11,450 / $11,850 / $12,300 / $12,750 for A, $10,200 / $10,400 / $10,650 / $10,900 / $11,150 for B, and $11,000 / $10,800 / $10,700 / $10,800 / $11,000 for C. Periods 6–10 blend those budgets toward steady-state capex in 20-point steps, using D&A plus the reinvestment required by growth, less working-capital and strategic reinvestment. The period-10 capex levels remain below the percentage spent during combined FY2025, with C closest to that level because it continues to defend its network. Tangible depreciation is 16.2% of opening plant. Customer amortization follows $1,320 / $1,130 / $920 / $725 / $565 / $435 / $310 / $205 / $125 / $60 in the fiscal input, capped by the remaining asset. The signed trade working-capital response is −7.1% of incremental sales. Net device assets move with ending mobile lines. Annual strategic contributions of $250 / $225 / $200 / $175 / $150 / $125 / $110 / $100 / $100 / $100 represent a judgmental run-off of net investment in operating ventures. Software and routine internal capitalized costs remain in capex. [Charter 3Q26 Trending Schedule, pp. 6–7](https://ir.charter.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c), [Charter FY2025 Form 10-K, pp. F-7 and F-11–F-14, PP&E and investments](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [Charter Q3 2026 Form 10-Q, Notes 2, 4, 7 and 11](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm)

The normalized tax rate is 23.5%, reflecting the 21% federal rate plus a net state allowance on the pooled common-equivalent economics. Charter reported effective rates of 22.7%, 22.0% and 23.2% in FY2025–23 and cash taxes of $893, $1,562 and $1,424. The cash rate starts below the book rate at 17%, then rises to 18%, 19%, 20.5%, 21.5%, 22.5%, 23% and 23.5% from period 8. Additional cash benefits of $55 / $45 / $35 / $25 / $15 and zero thereafter represent partial use of the $397 tax-effected carryforward balance last disclosed. Restrictions and limited realization in C constrain utilization. The model applies the 30% interest-deduction limit to EBIT plus D&A as an adjusted taxable income proxy, and gives zero value to new disallowed interest carryforwards in the downside. Differences between booked and paid tax roll into deferred tax. Actual partnership tax allocations, post-acquisition cash tax basis and current carryforward use are unresolved. [Charter FY2025 Form 10-K, Note 17, tax reconciliation, Cash Taxes Paid and Carryforwards](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [IRS, Instructions for Form 8990, business interest limitation and Line 11](https://www.irs.gov/instructions/i8990)

**Financing and preferred claims, A–C.** The September retained debt coupon starts from Charter’s reported 5.3% weighted cost adjusted for the $104.81 annual coupons removed by the tender. The November revolver draw is estimated at 5.75% for the opening bridge. Replacement funding after that uses 6.5% in A through period 4, then 6.4%, 6.3% and 6.2% from period 7. B uses 6.8% through period 4, then 6.7% and 6.6% from period 6. C uses 7.3%, 7.5%, 7.7%, 7.8%, 7.8%, 7.7%, 7.6% and 7.5% from period 8. These are blended refinancing judgments given the August secured issuance at 6.05%–7.85%, existing high-yield and secured tiers, and the weaker cases’ cash coverage. Vendor borrowing and finance leases use 5.5%. Existing maturities roll into the replacement sleeve. Interest is on opening balances. [Charter, 3Q26 Debt Schedule, pp. 5–8](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318), [Charter Q3 Form 10-Q, Note 6, August issuance](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm), [Charter, November 18 tender results, accepted series](https://ir.charter.com/news-releases/news-release-details/charter-announces-expiration-and-results-tender-offers-eight/)

Net borrowing starts from \(L\) times net investment. Positive draws are limited by net funded-debt headroom to adjusted EBITDA. The ceilings are 3.95×, 3.80×, 3.55× and 3.50× thereafter in A, 4.00×, 3.85×, 3.70× and 3.60× thereafter in B, and 4.10×, 4.15×, 4.20× and 4.25× thereafter in C. Above the ceiling, the model allows no positive draw and uses up to 80% of positive pre-borrowing owner cash to move toward the ceiling. Reinvestment-based repayments also apply where larger. The ceilings are underwriting and capital-allocation judgments informed by actual issuance and the issuer’s stated leverage objective. They are neither committed lines for future years nor contractual covenants. In C the constraint stays binding even when there is too little cash to cure it. A refinance on ordinary terms at that point remains an unverified operating-case premise. [Charter Q3 Form 10-Q, Item 2, Liquidity, and Part II Item 1A](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm), [Optimum Q3 2026 Form 10-Q, Going Concern](https://investors.optimum.com/sec-filings/all-sec-filings/content/0001702780-26-000074/optu-20260930.htm)

Income to common deducts the Cox preferred’s $412.5 annual distribution and CHTRP’s estimated $12.6 annual distribution. CHTRP uses approximately 7.2 million shares at $25 and 7%. The model assumes equivalent replacement financing for its March 2039 redemption. In the terminal calculation, the Cox holder’s conversion fraction is 12.567840 million units divided by the full post-conversion count. When the value of that fraction exceeds both the modeled continuing preferred value and $6,000 face, its common claim is charged to terminal cash as an equivalent annual allocation. That is $775 in A and $522 in B. C retains the $412.5 distribution. The same common denominator applies throughout. This approximates conversion at the terminal boundary. Actual timing and behavior may differ. [Charter Q3 Form 10-Q, Notes 2–3 and 9](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm), [Charter Debt Schedule & Share Count, p. 9](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318), [Charter September 15 Form 8-K Exhibit 99.1, CHTRP terms](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000055/chtr0915268kexh991.htm)

**Persistence and sensitivity method.** The terminal growth judgments reflect slowing mobile attachment, a mature installed footprint and lower steady-state pricing in C. For A and B, Damodaran’s U.S. Cable TV return on capital of 12.10% is an external benchmark. It is an observed sector average across nine firms. A’s incremental return of 12.00% requires both network density and commercially productive offload. B’s 10.50% gives less credit because the protection is limited to attractive local networks. C uses \(R=r\). In the no-new-borrowing sensitivity, repayments and refinancing of outstanding principal continue, with positive incremental funding set to zero. The pre-fade sensitivity holds period-5 operating margin, capex, D&A and working-capital ratios relative to sales through period 10. The period-11 reinvestment formula still applies. [Aswath Damodaran, Margins and ROC, U.S. data as of January 2026, Cable TV row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html), [Charter FY2025 Form 10-K, Network Technology and Competition](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 26.4% | Paid attachment, lower mobile unit costs, scale savings and lower video programming volume. Period-10 capex is 18.7% of sales. | Installed local network plus productive Wi-Fi and CBRS offload | 12.00% | Damodaran U.S. Cable TV, 12.10% |
| B | 22.1% | Surviving local penetration and savings from shared operations, with continued retention spending and a shrinking video base. Capex is 18.0% of sales. | Installed-network cost advantage in economically defensible areas | 10.50% | Damodaran U.S. Cable TV, 12.10%, with a haircut for narrower protection |
| C | 8.9% | Lower broadband yield and density leave less contribution over a largely fixed network. Capex is 19.8% of sales. | None material at enterprise scale | 9.34% | None |

## Sensitivities

USD per share after the equity floor. Parentheses show unfloored values where the floor applies.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 736.48 | 539.65 | 540.86 | 598.82 |
| B | 450.37 | 335.23 | 336.55 | 372.54 |
| C | 0.00 (−91.34) | 0.00 (−61.97) | 0.00 (−82.47) | 0.00 (−18.13) |
| D | 0.00 (−68.66) | 0.00 (−63.81) | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Convergence Takes Hold | 0.20 | $624.16 |
| B | Local Scale Holds | 0.45 | $383.61 |
| C | Access Commoditizes | 0.30 | $0.00 |
| D | Debt Restructuring | 0.05 | $0.00 |
| | **Probability-weighted model value** | **1.00** | **$297.46** |