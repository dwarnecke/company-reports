**CPB model constants** | Valuation date **November 30, 2026** | `r = 0.0493 + 0.0441 = 0.0934` exactly | **299.956460 million** diluted shares | **$24.06 million** estimated excess assets | `L = 7,137 / 11,554 = 0.6177081530205989267786048122` | USD millions except per share, percentages and stated ratios. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30, 2026, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, NYU Stern, November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Campbell, FY2026 Form 10-K, balance sheets and Notes 10 and 14](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [Campbell, 2026 proxy, Item 4, October 1 outstanding shares](https://www.sec.gov/Archives/edgar/data/16732/000001673226000031/cpb-20261007.htm)

## 1. Outcome schedules and values

The six Weigh probabilities produce **$23.18 per share**. The cash, income and balance-sheet schedules below are derived forecasts, rounded for presentation. Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. All cash flows are discounted at period end. The [PowerShell model](C:/Users/Dylan/projects/company-reports/CPB/CPB-20261130T210939Z-0f9d/workings/03-model-dcf.ps1) prints full annual income and balance-sheet components, validates every roll-forward, and reproduces the sensitivities. All external sources were retrieved November 30, 2026.

**Reading the schedules.** M is Meals & Beverages and S is Snacks. NI is normalized net income to common after interest, tax, SBC and minority earnings. Gross profit is the sum of the two modeled segments. Capex includes cash plant spending and replacement finance-lease assets. WC is the change in noncash operating working capital plus the change in required operating cash. Other investment is recurring route and similar operating investment, plus any case-specific replacement-supply investment. The minority buyout appears separately. Net borrowing includes the $135 seller principal payment in period 1. Owner cash is `NI + D&A − capex − WC − other investment − minority buyout + net borrowing`.

Closing operating capital equals operating cash, noncash working capital, net PP&E and net other operating assets. Its financing equals debt, common book equity, $110 of accrued financing interest, $2 of permanent noncontrolling interest and the $304 redeemable interest until purchase. The August $135 seller balance clears in period 1. Net other operating assets are the difference between operating capital and the three separately displayed operating balances. The script rolls common equity independently from income, owner distributions or contributions, and the difference between the minority purchase price and its book claim. Rounding can create small differences in the displayed totals.

### A — Shelf Recovery · **$34.78 per share**

Snack units and route density recover while cooking products retain demand. Margin peaks in period 5 as utilization and cost savings come through, then eases as trade spending, advertising and overhead absorb part of the gain.

| P | M / S sales | Gross profit | EBIT / margin | Interest / tax / NCI | NI | D&A / capex | WC / other / buyout | Net borrowing | Owner cash | Op cash / noncash WC / PP&E | Operating capital | Debt / common book |
|---|---|---:|---|---|---:|---|---|---:|---:|---|---:|---|
| 1 | 5942 / 3683 | 2715 | 1050 / 10.91% | 352 / 169 / 17 | 512 | 402 / 353 | 28 / 7 / 0 | −143 | 382 | 292 / 539 / 2884 | 11626 | 7133 / 4077 |
| 2 | 6073 / 3793 | 2844 | 1142 / 11.58% | 350 / 188 / 19 | 585 | 409 / 380 | 19 / 7 / 0 | −2 | 587 | 297 / 552 / 2894 | 11623 | 7131 / 4076 |
| 3 | 6243 / 3945 | 3060 | 1352 / 13.27% | 353 / 240 / 19 | 740 | 418 / 493 | 25 / 7 / 0 | 66 | 699 | 304 / 571 / 3006 | 11730 | 7197 / 4117 |
| 4 | 6427 / 4091 | 3256 | 1534 / 14.59% | 360 / 282 / 19 | 873 | 426 / 548 | 25 / 7 / 357 | 95 | 457 | 311 / 589 / 3164 | 11884 | 7292 / 4480 |
| 5 | 6626 / 4230 | 3461 | 1726 / 15.90% | 368 / 326 / 0 | 1032 | 434 / 605 | 26 / 6 / 0 | 125 | 955 | 318 / 608 / 3368 | 12086 | 7417 / 4557 |
| 6 | 6812 / 4357 | 3537 | 1749 / 15.66% | 374 / 330 / 0 | 1045 | 447 / 619 | 24 / 6 / 0 | 124 | 968 | 324 / 625 / 3573 | 12288 | 7541 / 4634 |
| 7 | 6982 / 4470 | 3603 | 1765 / 15.41% | 380 / 332 / 0 | 1052 | 458 / 631 | 22 / 5 / 0 | 123 | 976 | 330 / 641 / 3776 | 12487 | 7664 / 4710 |
| 8 | 7145 / 4578 | 3672 | 1787 / 15.24% | 386 / 336 / 0 | 1064 | 469 / 645 | 21 / 5 / 0 | 124 | 987 | 336 / 656 / 3981 | 12688 | 7789 / 4787 |
| 9 | 7300 / 4678 | 3735 | 1805 / 15.07% | 392 / 339 / 0 | 1074 | 479 / 658 | 20 / 5 / 0 | 126 | 996 | 341 / 671 / 4188 | 12892 | 7914 / 4865 |
| 10 | 7446 / 4772 | 3793 | 1821 / 14.90% | 399 / 341 / 0 | 1081 | 489 / 670 | 18 / 5 / 0 | 127 | 1002 | 346 / 684 / 4396 | 13097 | 8041 / 4944 |

### B — Cooking Resilience · **$24.24 per share**

Cooking gains carry the recovery. Snacks volume falls for several years before stabilizing, and its plant and route economics recover little. The period-5 margin improvement comes mainly from Meals & Beverages mix, overhead savings and lower transition costs.

| P | M / S sales | Gross profit | EBIT / margin | Interest / tax / NCI | NI | D&A / capex | WC / other / buyout | Net borrowing | Owner cash | Op cash / noncash WC / PP&E | Operating capital | Debt / common book |
|---|---|---:|---|---|---:|---|---|---:|---:|---|---:|---|
| 1 | 5927 / 3611 | 2666 | 1016 / 10.66% | 352 / 161 / 17 | 487 | 399 / 345 | 14 / 5 / 0 | −156 | 365 | 292 / 525 / 2880 | 11605 | 7120 / 4069 |
| 2 | 6016 / 3510 | 2680 | 1037 / 10.89% | 360 / 161 / 18 | 499 | 395 / 359 | −1 / 5 / 0 | −20 | 511 | 292 / 524 / 2882 | 11573 | 7100 / 4057 |
| 3 | 6142 / 3457 | 2756 | 1140 / 11.88% | 365 / 186 / 18 | 571 | 394 / 409 | −4 / 5 / 0 | 10 | 564 | 293 / 518 / 2935 | 11590 | 7110 / 4063 |
| 4 | 6280 / 3431 | 2837 | 1229 / 12.66% | 373 / 206 / 18 | 633 | 393 / 443 | 4 / 5 / 357 | 36 | 254 | 296 / 520 / 3020 | 11647 | 7146 / 4389 |
| 5 | 6431 / 3431 | 2929 | 1325 / 13.44% | 375 / 228 / 0 | 722 | 394 / 479 | 6 / 4 / 0 | 58 | 686 | 299 / 523 / 3138 | 11742 | 7204 / 4426 |
| 6 | 6576 / 3443 | 2964 | 1334 / 13.31% | 378 / 229 / 0 | 727 | 398 / 496 | 12 / 4 / 0 | 70 | 684 | 302 / 531 / 3268 | 11854 | 7274 / 4469 |
| 7 | 6714 / 3467 | 2998 | 1342 / 13.18% | 381 / 231 / 0 | 730 | 402 / 513 | 12 / 3 / 0 | 78 | 682 | 305 / 540 / 3410 | 11981 | 7352 / 4517 |
| 8 | 6852 / 3493 | 3043 | 1358 / 13.13% | 385 / 234 / 0 | 740 | 407 / 521 | 12 / 3 / 0 | 80 | 690 | 309 / 548 / 3554 | 12110 | 7432 / 4567 |
| 9 | 6992 / 3519 | 3088 | 1375 / 13.08% | 389 / 237 / 0 | 749 | 412 / 529 | 12 / 3 / 0 | 82 | 698 | 312 / 557 / 3700 | 12243 | 7514 / 4617 |
| 10 | 7132 / 3547 | 3133 | 1391 / 13.03% | 393 / 239 / 0 | 758 | 416 / 537 | 12 / 3 / 0 | 84 | 706 | 316 / 566 / 3847 | 12379 | 7598 / 4669 |

### C — Retailer Substitution · **$11.08 per share**

Both segments lose unit volume and shelf productivity. The margin bottoms in period 3, then improves modestly as smaller capacity, overhead and transition spending catch up with sales. Period-5 owner cash is negative because of the minority buyout. The modeled coverage proxy falls below the revolver threshold from periods 4 through 10 and remains below it in period 11. The valuation assumes lenders permit refinancing of outstanding principal or grant relief. That is the principal challenge to C remaining a going concern. [Campbell, FY2026 Form 10-K, Note 14, revolver covenant](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)

| P | M / S sales | Gross profit | EBIT / margin | Interest / tax / NCI | NI | D&A / capex | WC / other / buyout | Net borrowing | Owner cash | Op cash / noncash WC / PP&E | Operating capital | Debt / common book |
|---|---|---:|---|---|---:|---|---|---:|---:|---|---:|---|
| 1 | 5850 / 3597 | 2607 | 959 / 10.15% | 352 / 147 / 17 | 443 | 395 / 334 | 28 / 9 / 0 | −150 | 318 | 292 / 539 / 2871 | 11615 | 7126 / 4073 |
| 2 | 5733 / 3457 | 2494 | 864 / 9.40% | 370 / 117 / 14 | 363 | 381 / 329 | −20 / 9 / 0 | −39 | 388 | 287 / 524 / 2857 | 11551 | 7086 / 4049 |
| 3 | 5613 / 3350 | 2391 | 826 / 9.21% | 382 / 107 / 14 | 323 | 367 / 322 | −9 / 10 / 0 | −27 | 340 | 282 / 520 / 2849 | 11507 | 7059 / 4032 |
| 4 | 5526 / 3269 | 2341 | 829 / 9.42% | 390 / 105 / 14 | 319 | 356 / 334 | −18 / 9 / 0 | −19 | 331 | 278 / 506 / 2862 | 11475 | 7040 / 4020 |
| 5 | 5471 / 3214 | 2306 | 837 / 9.64% | 396 / 106 / 14 | 321 | 347 / 348 | −13 / 7 / 357 | −4 | −34 | 276 / 495 / 2896 | 11470 | 7036 / 4322 |
| 6 | 5441 / 3173 | 2285 | 837 / 9.72% | 396 / 106 / 0 | 335 | 340 / 358 | −10 / 6 / 0 | 0 | 321 | 274 / 487 / 2947 | 11484 | 7036 / 4336 |
| 7 | 5435 / 3148 | 2274 | 841 / 9.80% | 396 / 107 / 0 | 339 | 335 / 370 | −7 / 5 / 0 | 0 | 305 | 274 / 481 / 3013 | 11517 | 7036 / 4369 |
| 8 | 5442 / 3134 | 2272 | 842 / 9.82% | 396 / 107 / 0 | 339 | 334 / 369 | −3 / 5 / 0 | 0 | 303 | 274 / 477 / 3077 | 11553 | 7036 / 4405 |
| 9 | 5462 / 3132 | 2276 | 845 / 9.83% | 396 / 108 / 0 | 341 | 335 / 370 | −1 / 4 / 0 | 0 | 304 | 274 / 476 / 3140 | 11591 | 7036 / 4443 |
| 10 | 5495 / 3142 | 2286 | 851 / 9.85% | 396 / 109 / 0 | 346 | 337 / 372 | 0 / 4 / 0 | 0 | 306 | 275 / 475 / 3202 | 11630 | 7036 / 4482 |

### D — Snacks Pivot · **$21.37 per share**

Capital shifts toward selected Snacks brands and routes. Snacks grows to 46% of period-10 sales, enough to support a portfolio-level return premium. Product rationalization and better service improve margins through period 7. Spending to defend the remaining shelf space holds the period-10 margin below the peak.

| P | M / S sales | Gross profit | EBIT / margin | Interest / tax / NCI | NI | D&A / capex | WC / other / buyout | Net borrowing | Owner cash | Op cash / noncash WC / PP&E | Operating capital | Debt / common book |
|---|---|---:|---|---|---:|---|---|---:|---:|---|---:|---|
| 1 | 5857 / 3667 | 2649 | 991 / 10.40% | 352 / 154 / 17 | 467 | 398 / 362 | 22 / 10 / 0 | −137 | 334 | 292 / 533 / 2896 | 11636 | 7139 / 4081 |
| 2 | 5757 / 3729 | 2635 | 962 / 10.14% | 367 / 141 / 14 | 440 | 394 / 395 | −3 / 10 / 0 | 6 | 436 | 291 / 531 / 2937 | 11644 | 7144 / 4084 |
| 3 | 5642 / 3848 | 2680 | 1036 / 10.91% | 378 / 158 / 14 | 486 | 389 / 443 | 10 / 11 / 0 | 46 | 457 | 291 / 541 / 3028 | 11719 | 7190 / 4113 |
| 4 | 5560 / 3977 | 2738 | 1116 / 11.70% | 387 / 175 / 14 | 539 | 386 / 474 | 4 / 10 / 0 | 62 | 501 | 292 / 544 / 3151 | 11820 | 7252 / 4151 |
| 5 | 5510 / 4116 | 2811 | 1203 / 12.50% | 397 / 193 / 14 | 599 | 385 / 507 | 7 / 8 / 357 | 84 | 189 | 294 / 549 / 3306 | 11957 | 7337 / 4508 |
| 6 | 5488 / 4267 | 2856 | 1238 / 12.69% | 402 / 201 / 0 | 636 | 390 / 506 | 5 / 7 / 0 | 79 | 587 | 297 / 551 / 3454 | 12084 | 7416 / 4556 |
| 7 | 5494 / 4429 | 2912 | 1278 / 12.88% | 406 / 209 / 0 | 663 | 397 / 506 | 8 / 6 / 0 | 76 | 616 | 300 / 556 / 3595 | 12208 | 7492 / 4604 |
| 8 | 5510 / 4578 | 2958 | 1295 / 12.83% | 410 / 212 / 0 | 672 | 400 / 513 | 13 / 6 / 0 | 81 | 622 | 304 / 565 / 3737 | 12338 | 7573 / 4654 |
| 9 | 5538 / 4712 | 3001 | 1310 / 12.78% | 415 / 215 / 0 | 681 | 403 / 518 | 12 / 5 / 0 | 82 | 630 | 307 / 574 / 3880 | 12471 | 7655 / 4705 |
| 10 | 5577 / 4830 | 3043 | 1324 / 12.72% | 419 / 217 / 0 | 688 | 406 / 524 | 12 / 5 / 0 | 84 | 636 | 311 / 583 / 4025 | 12607 | 7738 / 4756 |

### E — Financial Restructuring · **$0.00 per share**

A period-1 creditor-led asset sale is the middle case. Estimated realizations apply 100% to modeled consolidated cash, 85% to FY2026 receivables, 55% to inventory, 25% to other current assets, 55% to modeled PP&E, 40% to the combined carrying value of goodwill and identified intangibles as a proxy for the realizable brands and operating businesses, and 20% to other assets after removing the matched grant receivable. These recovery rates are judgments. The Fresh Del Monte court-approved purchase establishes that a branded canned-food business, trademarks and plants can sell together in bankruptcy. Campbell’s own brand impairments support discounting carrying values. The cited transaction does not establish a Campbell recovery rate. [Fresh Del Monte Produce, February 2026 Form 8-K, Item 1.01, court-approved asset purchase](https://www.sec.gov/Archives/edgar/data/1047340/000104734026000009/fdp-20260206.htm), [Campbell, FY2026 Form 10-K, balance sheets and Note 7](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)

| Recovery item | USD millions |
|---|---:|
| Gross asset proceeds | 7,230.84 |
| Debt / accrued interest / seller principal | 7,141 / 110 / 135 |
| Trade payables / administration and wind-down costs | 1,377 / 350 |
| Claims and costs shown | 9,113.00 |
| Unfloored period-1 residual | −1,882.16 |
| Discounted unfloored value per share | −$5.7388 |
| **Common recovery per share** | **$0.00** |

The claim stack shown is sufficient to exhaust proceeds before additional tax, lease, employee and minority-claim analysis. Recoverable trapped cash is included for creditors in this consolidated recovery estimate. Actual legal priority and separate entity recoveries would depend on the restructuring documents.

### F — Sauce Supply Break · **$14.42 per share**

The supply break hits in period 3. Lower shipments, emergency costs and inventory required for replacement supply bear most heavily on that year. Requalified production supports a partial recovery from period 5, with a lasting loss of shelf economics. The coverage proxy blocks incremental borrowing in periods 3 and 4. The going-concern value assumes a refinancing or waiver bridge during that interval. The period-5 owner contribution includes the minority purchase. [Sovos Brands, FY2023 Form 10-K, Item 1A, La Regina and co-packer risks](https://www.sec.gov/Archives/edgar/data/1856608/000155837024002020/sovos-20231230x10k.htm), [Campbell, FY2026 Form 10-K, Notes 3, 5 and 14](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)

| P | M / S sales | Gross profit | EBIT / margin | Interest / tax / NCI | NI | D&A / capex | WC / other / buyout | Net borrowing | Owner cash | Op cash / noncash WC / PP&E | Operating capital | Debt / common book |
|---|---|---:|---|---|---:|---|---|---:|---:|---|---:|---|
| 1 | 5925 / 3618 | 2665 | 1013 / 10.62% | 352 / 160 / 17 | 484 | 399 / 350 | 24 / 5 / 0 | −148 | 357 | 292 / 534 / 2884 | 11619 | 7128 / 4075 |
| 2 | 6007 / 3539 | 2679 | 1029 / 10.78% | 364 / 158 / 16 | 491 | 396 / 369 | 0 / 5 / 0 | −13 | 500 | 292 / 535 / 2895 | 11597 | 7115 / 4066 |
| 3 | 5653 / 3496 | 2401 | 762 / 8.33% | 387 / 90 / 0 | 285 | 375 / 438 | 79 / 30 / 0 | 0 | 114 | 284 / 622 / 2995 | 11769 | 7115 / 4238 |
| 4 | 5495 / 3475 | 2392 | 824 / 9.18% | 397 / 102 / 0 | 324 | 363 / 466 | −29 / 23 / 0 | 0 | 229 | 280 / 596 / 3133 | 11865 | 7115 / 4334 |
| 5 | 5511 / 3475 | 2436 | 905 / 10.07% | 397 / 122 / 0 | 386 | 359 / 502 | −12 / 16 / 357 | 91 | −27 | 280 / 584 / 3309 | 12012 | 7206 / 4694 |
| 6 | 5561 / 3486 | 2475 | 950 / 10.51% | 402 / 132 / 0 | 417 | 360 / 483 | −22 / 12 / 0 | 70 | 374 | 282 / 561 / 3465 | 12124 | 7275 / 4737 |
| 7 | 5644 / 3506 | 2527 | 1001 / 10.94% | 406 / 143 / 0 | 453 | 361 / 465 | −19 / 7 / 0 | 57 | 418 | 284 / 540 / 3600 | 12216 | 7332 / 4772 |
| 8 | 5729 / 3530 | 2561 | 1021 / 11.02% | 409 / 147 / 0 | 465 | 364 / 467 | 2 / 6 / 0 | 69 | 422 | 286 / 540 / 3732 | 12328 | 7401 / 4815 |
| 9 | 5815 / 3556 | 2597 | 1041 / 11.10% | 412 / 151 / 0 | 477 | 367 / 469 | 3 / 5 / 0 | 68 | 435 | 288 / 540 / 3862 | 12437 | 7469 / 4857 |
| 10 | 5902 / 3584 | 2634 | 1061 / 11.19% | 416 / 155 / 0 | 490 | 370 / 471 | 3 / 4 / 0 | 67 | 449 | 291 / 541 / 3990 | 12546 | 7535 / 4898 |

### Terminal and present-value schedule

Period-11 EBIT keeps period 10’s margin and grows at `g`. NOPAT applies the normalized 24% tax rate. Period-11 net income charges interest on period-10 closing debt. Net investment is `(g/R) × NOPAT`. Terminal owner cash is net income less that investment plus permitted debt financing. Terminal value capitalizes period-11 owner cash at `r − g`. The terminal calculation holds the resulting owner-cash economics at that growth rate. It does not separately forecast the later composition of the debt book.

| ID | P10 growth | `g` | `R` | NOPAT reinvested | P11 NOPAT | P11 NI | P11 net investment / borrowing | P11 owner cash | Terminal value | PV years 1–10 | PV terminal | Unfloored / floored per share |
|---|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---|
| A | 2.00% | 2.00% | 12.50% | 16.00% | 1,411.39 | 1,103.74 | 225.82 / 139.49 | 1,017.41 | 13,861.11 | 4,734.12 | 5,675.54 | $34.7841 / $34.7841 |
| B | 1.60% | 1.50% | 11.00% | 13.64% | 1,073.15 | 770.92 | 146.34 / 90.39 | 714.97 | 9,119.57 | 3,514.07 | 3,734.08 | $24.2442 / $24.2442 |
| C | 0.49% | 0.50% | 9.34% | 5.35% | 649.75 | 348.80 | 34.78 / 0.00 | 314.02 | 3,552.25 | 1,845.84 | 1,454.50 | $11.0829 / $11.0829 |
| D | 1.53% | 1.50% | 11.00% | 13.64% | 1,021.49 | 699.67 | 139.29 / 86.04 | 646.42 | 8,245.10 | 3,011.28 | 3,376.02 | $21.3743 / $21.3743 |
| F | 1.23% | 1.20% | 9.34% | 12.85% | 816.07 | 497.00 | 104.85 / 64.77 | 456.91 | 5,613.21 | 2,001.85 | 2,298.37 | $14.4163 / $14.4163 |

Each going-concern value adds $24.06 of excess cash. For reference, **Campbell’s adjusted historical ROIC was 10.13% in FY2025 and 8.03% in FY2026**, versus **7.66% and 5.79%** on GAAP EBIT. These are derived from EBIT after the filed effective tax rate and average modeled invested capital. FY2024, FY2025 and FY2026 closing capital was $11,198, $10,990 and $11,554. The denominator includes acquired goodwill and intangibles and removes only unrestricted cash above the operating requirement. The same 9.34% discount rate applies to all base cases. [Campbell, FY2026 Form 10-K, balance sheets and Note 13](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [Campbell, FY2025 Form 10-K, comparative balance sheets and accrued-liability detail](https://www.sec.gov/Archives/edgar/data/16732/000001673225000112/cpb-20250803.htm), [Campbell, FY2025 and FY2026 earnings releases, EBIT reconciliations](https://www.sec.gov/Archives/edgar/data/16732/000001673225000105/exhibit991-q42025.htm), [FY2026 release](https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm)

## 2. Material assumptions and evidence

**Period 1 fiscal bridge, all going concerns.** FY2027 uses FY2026 segment sales of $5,928 and $3,816. Meals volume/mix is −2.6%, net price is +1.1%, and incremental external La Regina revenue is $12. Snacks volume/mix is −7.0% and net price is +1.7%. Sales are $9,464.83, down 2.9%, and EBIT before $70 of modeled transition expense is $1,048.62, down 11.2% from adjusted FY2026 EBIT. Both fall within management’s September ranges. FY2027 gross-margin assumptions are 29.3% and 25.5% for Meals and Snacks. Selling expense is 9.4% of sales, admin excluding SBC 5.575%, and R&D 1.05%. Fiscal capex and D&A are $300 and $400. The segment series keeps the FY2026 product perimeter because the dollar amount of the FY2027 Pepperidge Farm frozen reclassification was unavailable. The consolidated forecast is unaffected by that presentation choice. [Campbell, FY2026 Form 10-K, Items 1 and 7 and Note 8](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [Campbell, FY2026 results, FY2027 outlook and cost reconciliations](https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm)

**Elapsed and forward stubs.** Period 1 is whole FY2027 less the 120 days through November 30, 2026, plus the 121-day opening FY2028 stub through November 30, 2027. FY2026 Q1 segment sales were $1,665/$1,012, and Q2 was $1,650/$914. For estimated FY2027 Q1, Meals falls 2.8% and Snacks 7.5%, giving $2,554.48 of sales, down 4.6%, at about 10% adjusted EBIT margin. These are judgments anchored to management’s explicit Q1 phasing and approximately 10% margin expectation. They are below the latest actual Q4 adjusted EBIT margin of 11.3% because management flagged elevated brand investment and inflation. The elapsed Q2 portion uses 29/91 of the comparable Q2 sales pattern and a 10% adjusted margin. The elapsed FY2027 stub removes $3,349.32 sales and $311.85 normalized EBIT. The remaining FY2027 contributes about $6,115.51 sales and $666.77 EBIT. The FY2028 stub uses historical segment seasonality, 30/91 of Q2 and an adjusted margin 0.7 points below its fiscal-year margin to reflect early selling spend. Those forward stubs add sales/EBIT of **$3,509/$383 A, $3,422/$350 B, $3,332/$292 C, $3,408/$324 D and $3,427/$347 F**. The first-quarter release was scheduled for December 9, so the elapsed results are estimates. [Campbell, FY2026 Q1 release, segment and EBIT tables](https://www.sec.gov/Archives/edgar/data/16732/000001673225000125/exhibit991-q12026.htm), [Campbell, FY2026 Q2 Form 10-Q, Item 2, quarterly segment sales](https://www.sec.gov/Archives/edgar/data/16732/000001673226000006/cpb-20260201.htm), [Campbell, FY2026 Q4 prepared remarks, pp. 12–13, FY2027 phasing](https://investor.thecampbellscompany.com/static-files/a16fcf63-c781-48b6-b360-21d519970027#page=12), [Campbell, November 18 reporting announcement](https://investor.thecampbellscompany.com/news-releases/news-release-details/campbells-company-report-first-quarter-fiscal-2027-results)

**Cash and debt through the valuation date, all outcomes.** August cash was $394. The comparable elapsed operating cash flow is estimated at `$224 + ($740 − $224) × 29/91 = $388.44`. The model reduces it by the after-tax change in elapsed adjusted EBIT from $472.87 to $334.93, a $7 incremental interest allowance and a $15 cash-tax timing reserve. Estimated stub OCF is $261.61. It is used only for the opening cash bridge. From August cash, add that OCF and subtract $132.02 plant capex, $11.54 finance-lease principal, $3 net route purchases and $192.99 of August and November dividends. Assume the $296 of net October junior-note proceeds repay $296 of commercial paper. The proceeds allocation is unverified. It raises modeled principal by $4 and leaves no proceeds in cash. Estimated November cash is **$316.06**, of which **$200** is the parent operating minimum and **$92** is La Regina cash excluded from excess assets. The operating minimum is a judgment near 2% of annual sales. Modeled opening debt is **$7,141**. Opening operating capital is **$11,639.54**, including $510.85 noncash WC, $2,892.88 net PP&E, $7,943.81 other net operating assets and $292 operating cash. The FY2026 Q1 and half-year cash-flow lines imply a $70.85 increase in elapsed WC after the same seasonal interpolation. [Campbell, FY2026 Q1 and Q2 Forms 10-Q, cash-flow statements](https://www.sec.gov/Archives/edgar/data/16732/000001673225000126/cpb-20251102.htm), [Q2 filing](https://www.sec.gov/Archives/edgar/data/16732/000001673226000006/cpb-20260201.htm), [Campbell, dividend history, August 3 and November 2 payments](https://investor.thecampbellscompany.com/stock-info/dividends-and-splits), [Campbell, October note prospectus, “Use of Proceeds”](https://www.sec.gov/Archives/edgar/data/16732/000119312526412539/d120599d424b2.htm), [Campbell, FY2026 Form 10-K, balance-sheet VIE footnote and Note 5](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)

**Balance-sheet classification and reinvestment, all going concerns.** August operating capital is $292 operating cash + $440 noncash WC + $2,868 net PP&E + $7,954 other net operating assets. WC includes inventory, receivables and other operating current assets, less payables and operating accruals. Supplier finance remains with trade payables. Operating leases and their right-of-use assets are operating, with rent in costs. Finance leases are debt, and the related asset is in PP&E. Replacement finance leases add $35 per year to capex, with replacement principal assumed to refinance at a stable balance. Pension, postretirement, deferred compensation, operating derivatives, tax balances and routine operating or legal accruals are operating. Pension plan assets stay with their benefit obligations. Interest accruals and interest-rate hedge effects are financing. Declared August distributions and the seller payable are financing claims. The $20 contingent grant payable is paired with its grant receivable and netted. Route guarantees remain contingent, and recurring transition costs capture expected execution and compliance spending. Net PP&E rolls by capex less D&A excluding intangible amortization. Intangible amortization starts at $40 and steps down $1.5 per year. Other operating assets absorb that amortization and incremental other operating investment. The model holds the remaining net long-term operating balances constant and grows the parent cash floor in proportion to revenue. [Campbell, FY2026 Form 10-K, balance sheets and Notes 3, 7, 11–14 and 19–21](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)

**Normalized tax and operating costs, all going concerns.** Tax is 24% of positive taxable earnings, anchored to the 21% federal rate, state and foreign effects, and GAAP effective rates of 23.4%, 24.4% and 25.1% in FY2026–FY2024. Cash taxes of $93, $268 and $252 show the size of timing movements. I use a one-time $2 tax benefit in period 2, the net recognized value of loss carryforwards, and assign zero to the fully reserved capital losses and carryforward credits. The year of use is a judgment. The $5 period-1 seller accretion receives zero modeled tax shield. SBC is 0.575% of sales, close to FY2026’s $56, and is charged as an economic expense. Forecast admin is shown excluding SBC to make the charge visible. Other recurring operating expense is 0.17% of sales. The historical anchors are FY2026 adjusted gross profit $2,778, selling $882, admin $604, R&D $95 and residual adjusted expense $16. Transition expense is charged in EBIT. That captures recurring implementation cash costs that Campbell often excludes from its adjusted EBIT. [Campbell, FY2026 Form 10-K, Notes 13 and 18 and statements of earnings and cash flows](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [Campbell, FY2026 Q4 release, full-year gross-profit and operating-expense reconciliation](https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm)

**Financing and minority interests, all going concerns.** Ordinary net debt financing equals `L × operating net investment`. Net disinvestment reduces debt. Incremental funding is zero in a period when estimated adjusted EBITDA over ordinary interest is below 3.25×. This proxy uses EBIT before modeled transition costs plus D&A and is an underwriting judgment, since the contract’s precise future calculation and waivers are unavailable. Outstanding debt otherwise refinances. The $300 junior notes carry 8.50%, modeled at their initial-rate floor through reset, and the rest of opening debt uses these effective rates:

| ID | Ordinary opening-debt rates, P1 through P5 | P6–P10 and terminal |
|---|---|---:|
| A | 4.70%, 4.75%, 4.80%, 4.85%, 4.90% | 4.90% |
| B | 4.70%, 4.90%, 5.00%, 5.10%, 5.10% | 5.10% |
| C | 4.70%, 5.05%, 5.25%, 5.40%, 5.50% | 5.50% |
| D | 4.70%, 5.00%, 5.15%, 5.25%, 5.35% | 5.35% |
| F | 4.70%, 4.95%, 5.30%, 5.45%, 5.45% | 5.45% |

These are weighted rates on the existing and refinanced book, anchored to the FY2026 interest bill, filed coupons and the current revolver and note terms. In A and B, stronger earnings improve coverage while the specified financing rule increases nominal debt after early paydowns. That differs from Weigh’s expectation of continued nominal debt reduction. An additional discretionary debt sweep would reduce early owner cash and later interest. C and F retain the Weigh going-concern condition despite the covenant tension identified above. [Campbell, FY2026 Form 10-K, earnings statement and Note 14](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [Campbell, September revolver extension, Item 1.01](https://www.sec.gov/Archives/edgar/data/16732/000001673226000023/cpb-20260916.htm), [Campbell, October prospectus supplement, “Description of the Notes”](https://www.sec.gov/Archives/edgar/data/16732/000119312526412539/d120599d424b2.htm), [Fitch, September 8 rating action, key rating drivers](https://www.fitchratings.com/research/corporate-finance/fitch-affirms-the-campbell-company-at-bbb-f3-outlook-negative-08-09-2026)

The **$140 May 2027 seller payment** uses $135 of principal and $5 of accretion. Although Weigh contemplated cash and shares, the fixed-share instruction makes this a cash-equivalent payment in all cases. The P1 minority deduction of **$17** is within management’s $15–$20 FY2027 range. Thereafter yearly deductions through the buyout are $19 A, $18 B, $14 C and D, and $16 in F’s period 2 before going to zero at disruption. The buyout of the outside 51% is modeled at **$357.41**, derived from `$584 × 51% × 1.20`. It occurs in period 4 in A and B, and period 5 in C, D and F. Both timing and the use of the full premium are judgments. The fixed price remains in F because applicability of an adverse-change adjustment is unverified. The owner-funded transfer purchases an existing minority interest and adds no operating capacity or lender commitment. Consequently it is excluded from debt-funded operating reinvestment. The model removes the $304 book minority claim upon settlement and deducts outside earnings only through purchase. [Campbell, FY2026 Form 10-K, Notes 3, 5, 10 and 21](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [Campbell, La Regina purchase Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/16732/000119312525311905/d23938d8k.htm), [Campbell, FY2026 Q4 prepared remarks, p. 12, FY2027 minority guidance](https://investor.thecampbellscompany.com/static-files/a16fcf63-c781-48b6-b360-21d519970027#page=12)

### Operating driver values

The entries are percentages except the final column. Volume/mix and net price add to segment revenue growth. Selling, admin excluding SBC, R&D, cash plant capex, D&A and closing noncash WC use consolidated sales as denominator. The script interpolates between the listed periods. Period 2 inputs also set the FY2028 fiscal projection that supplies the P1 opening stub. The segment gross-margin anchors derived from Note 8 are Meals **32.91%, 31.62%, 29.77%** and Snacks **29.85%, 29.19%, 26.76%** for FY2024–FY2026. Historical plant capex was $517, $426 and $361. Historical annual WC investment of $129, $235 and $161 included large accrued-liability and inventory swings. The forecast therefore sets the closing balance from a sales ratio after the seasonal opening bridge. [Campbell, FY2026 Form 10-K, statement of cash flows and Note 8 segment costs](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)

| ID / P | Meals volume / price | Snacks volume / price | Gross margin M / S | Selling / admin / R&D | Cash capex / D&A / WC | Transition / other investment, $m |
|---|---|---|---|---|---|---|
| A / 2 | 0.8 / 1.4 | 1.8 / 1.2 | 30.1 / 26.8 | 9.6 / 5.3 / 1.05 | 3.5 / 4.15 / 5.6 | 55 / 7 |
| A / 3 | 1.4 / 1.4 | 2.8 / 1.2 | 31.2 / 28.2 | 9.6 / 5.0 / 1.05 | 4.5 / 4.10 / 5.6 | 38 / 7 |
| A / 5 | 1.7 / 1.4 | 2.2 / 1.2 | 32.7 / 30.6 | 9.4 / 4.7 / 1.00 | 5.25 / 4.00 / 5.6 | 15 / 6 |
| A / 7 | 1.2 / 1.3 | 1.4 / 1.2 | 32.4 / 30.0 | 9.4 / 4.8 / 1.00 | 5.2 / 4.00 / 5.6 | 12 / 5 |
| A / 10 | 0.8 / 1.2 | 0.8 / 1.2 | 32.1 / 29.4 | 9.4 / 4.9 / 1.00 | 5.2 / 4.00 / 5.6 | 12 / 5 |
| B / 2 | 0.3 / 1.2 | −4.0 / 1.2 | 29.9 / 25.1 | 9.4 / 5.45 / 1.02 | 3.4 / 4.15 / 5.5 | 60 / 5 |
| B / 3 | 0.9 / 1.2 | −2.5 / 1.0 | 30.8 / 25.0 | 9.4 / 5.2 / 1.02 | 3.9 / 4.10 / 5.4 | 45 / 5 |
| B / 5 | 1.2 / 1.2 | −1.0 / 1.0 | 32.0 / 25.4 | 9.3 / 5.0 / 1.00 | 4.5 / 4.00 / 5.3 | 22 / 4 |
| B / 7 | 0.9 / 1.2 | −0.3 / 1.0 | 31.7 / 25.1 | 9.3 / 5.05 / 1.00 | 4.7 / 3.95 / 5.3 | 18 / 3 |
| B / 10 | 0.8 / 1.2 | 0.0 / 0.8 | 31.5 / 25.0 | 9.3 / 5.1 / 1.00 | 4.7 / 3.90 / 5.3 | 18 / 3 |
| C / 2 | −2.9 / 0.9 | −4.9 / 1.0 | 28.6 / 24.7 | 9.4 / 5.8 / 0.97 | 3.2 / 4.15 / 5.7 | 75 / 9 |
| C / 3 | −2.9 / 0.8 | −3.9 / 0.8 | 28.1 / 24.3 | 9.3 / 5.7 / 0.94 | 3.2 / 4.10 / 5.8 | 70 / 10 |
| C / 5 | −1.8 / 0.8 | −2.4 / 0.7 | 28.0 / 24.1 | 9.1 / 5.6 / 0.92 | 3.6 / 4.00 / 5.7 | 48 / 7 |
| C / 7 | −0.9 / 0.8 | −1.5 / 0.7 | 28.0 / 23.9 | 9.2 / 5.5 / 0.91 | 3.9 / 3.90 / 5.6 | 29 / 5 |
| C / 10 | −0.3 / 0.9 | −0.5 / 0.8 | 28.0 / 23.8 | 9.2 / 5.5 / 0.90 | 3.9 / 3.90 / 5.5 | 24 / 4 |
| D / 2 | −2.6 / 0.9 | 0.4 / 1.3 | 28.6 / 26.5 | 9.5 / 5.6 / 1.03 | 3.8 / 4.15 / 5.6 | 72 / 10 |
| D / 3 | −2.8 / 0.8 | 2.0 / 1.2 | 28.2 / 28.3 | 9.6 / 5.3 / 1.03 | 4.3 / 4.10 / 5.7 | 62 / 11 |
| D / 5 | −1.8 / 0.9 | 2.2 / 1.3 | 28.3 / 30.4 | 9.6 / 5.0 / 1.02 | 4.9 / 4.00 / 5.7 | 32 / 8 |
| D / 7 | −0.9 / 1.0 | 2.5 / 1.3 | 28.5 / 30.4 | 9.5 / 5.0 / 1.00 | 4.75 / 4.00 / 5.6 | 22 / 6 |
| D / 10 | −0.3 / 1.0 | 1.3 / 1.2 | 28.5 / 30.1 | 9.5 / 5.1 / 1.00 | 4.7 / 3.90 / 5.6 | 18 / 5 |
| F / 2 | 0.3 / 1.1 | −3.3 / 1.1 | 29.7 / 25.3 | 9.4 / 5.5 / 1.02 | 3.5 / 4.15 / 5.6 | 60 / 5 |
| F / 3 | −6.4 / 0.5 | −2.2 / 1.0 | 27.2 / 24.7 | 9.4 / 5.7 / 1.02 | 4.4 / 4.10 / 6.8 | 96 / 30 |
| F / 5 | −0.7 / 1.0 | −0.9 / 0.9 | 28.5 / 24.9 | 9.4 / 5.4 / 1.01 | 5.2 / 4.00 / 6.5 | 43 / 16 |
| F / 7 | 0.4 / 1.1 | −0.3 / 0.9 | 29.3 / 24.9 | 9.3 / 5.3 / 1.00 | 4.7 / 3.95 / 5.9 | 30 / 7 |
| F / 10 | 0.4 / 1.1 | 0.0 / 0.8 | 29.5 / 24.9 | 9.3 / 5.3 / 1.00 | 4.6 / 3.90 / 5.7 | 22 / 4 |

- **A and B.** Current broth and Rao’s sell-through supports rising cooking volumes. Goldfish’s early gains and PepsiCo’s realized affordability-led volume recovery support faster Snacks growth only in A. A therefore recovers most of the company’s prior product margins and uses cash capex near the FY2024 capacity-expansion intensity. B retains the meal margin recovery but makes only a modest utilization recovery in Snacks. Both reflect Campbell’s savings program through product cost and overhead ratios after marketing, implementation and competitive leakage. [Campbell, FY2026 Q4 presentation, slides 9–16 and 28](https://investor.thecampbellscompany.com/static-files/696e0071-dbef-40a4-85ec-5630006e8a0d#page=9), [Campbell, FY2026 Form 10-K, Items 1 and 7, savings and capital projects](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [PepsiCo, Q3 2026 results, North America convenience foods](https://www.sec.gov/Archives/edgar/data/77476/000007747626000050/q320268-kxexhibit991.htm)
- **C and D.** Conagra’s recent grocery-and-snack results show volume loss following inflation-driven pricing and weaker fixed-cost absorption. Walmart’s private-brand expansion supports a persistent shelf mechanism. C uses a shrinking footprint and higher transition spend while delaying an inventory release. D makes targeted route and capacity investments as selected Snacks units accelerate. The case assumes rationalization within the portfolio, with zero proceeds from speculative disposals. Retained products still require brand support, compliance and maintenance spending. [Conagra, FY2027 Q1 Form 10-Q, Grocery & Snacks](https://www.sec.gov/Archives/edgar/data/23217/000110465926112354/tmb-20260830x10q.htm), [Walmart, bettergoods launch, assortment and positioning](https://corporate.walmart.com/news/2024/04/30/walmart-launches-bettergoods-a-new-private-brand-making-elevated-culinary-experiences-accessible-for-all), [Campbell, FY2026 Form 10-K, Item 7 route optimization and Note 9](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)
- **F.** The period-3 Meals volume/mix loss reflects a prolonged outage affecting one major brand within the segment. Working capital rises as replacement stock is built. Other investment covers co-packer qualification and tooling, separate from inventory and plant capex. The larger capex program persists through period 5, then eases as alternate production comes online. Sovos previously disclosed ramp-up trouble with a different Rao’s co-packer, customer service penalties, and possible delays replacing La Regina’s capacity. The timing, magnitude and persistence are model judgments. [Sovos Brands, FY2023 Form 10-K, Item 1A, co-packer and La Regina risks](https://www.sec.gov/Archives/edgar/data/1856608/000155837024002020/sovos-20231230x10k.htm), [Campbell, FY2026 Form 10-K, Notes 3 and 5](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)

**Long-run investment and growth.** The Federal Reserve’s 2% inflation objective is a nominal anchor. A reaches it with modest unit growth and retained pricing. B and D grow more slowly because part of the portfolio remains under pressure. C and F retain less pricing and unit growth. The explicit annual paths taper toward these rates. Period-10 net operating investment is **$205 A, $136 B, $39 C, $135 D and $108 F**, compared with the respective period-11 requirements of **$226, $146, $35, $139 and $105**. This checks that the terminal reinvestment is close to the capacity and working capital already in the year-10 economics. The benchmark for a positive return spread is Damodaran’s **17.00% U.S. food-processing unadjusted after-tax ROIC** in January 2026. I haircut it to 12.50% for A and 11.00% for B and D, given Campbell’s lower recent returns and the narrower barriers in B and D. [Federal Reserve, July 2026 Monetary Policy Report, longer-run goals statement](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm), [Aswath Damodaran, NYU Stern, January 2026 *Return on Capital by Sector*, Food Processing row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 14.90% | Meals gross margin near its historical range and Snacks near its FY2025 gross margin. Better utilization supports earnings after ongoing marketing and maintenance. | Repeat use in cooking and service economics on dense Snacks routes. Renewable marks protect identity. | 12.50% | [NYU Stern, January 2026 U.S. Food Processing after-tax ROIC of 17.00%](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), reduced for Campbell’s lower historical returns and retailer leverage. |
| B | 13.03% | Cooking volumes and product mix carry consolidated margin. Snacks product margin remains depressed. Meals supplies about two-thirds of period-10 sales. | Repeat use in selected cooking products and renewable marks. Broad Snacks route advantage has eroded. | 11.00% | [NYU Stern, January 2026 U.S. Food Processing after-tax ROIC of 17.00%](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), reduced for a one-segment advantage. |
| C | 9.85% | Maintenance of a smaller network and overhead savings offset some volume loss. Promotions and lower utilization limit gross margin. | None that supports excess returns across the surviving business. Trademarks retain legal protection. | 9.34% | — |
| D | 12.72% | Selected Snacks markets earn stronger plant and delivery economics. Meal plants carry lower utilization and retained Snacks require brand spending. | Local route and replenishment economics in a segment with about 46% of sales. Renewable marks protect identity. | 11.00% | [NYU Stern, January 2026 U.S. Food Processing after-tax ROIC of 17.00%](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), reduced for a localized route advantage and pressure in Meals. |
| F | 11.19% | Replacement supply recovers some output and reduces emergency costs. Foregone shelf space and weaker Snacks still depress margin. | None of sufficient scale to carry a premium after losing protected sauce supply. | 9.34% | — |

## Sensitivities

All values are floored USD per share. The rate tests use 8.34% and 10.34% throughout, and change `R` with `r` where the base case has no moat premium. No-new-borrowing removes positive incremental funding while retaining repayments. The pre-fade test freezes the period-5 EBIT margin, cash plant capex, D&A and noncash WC ratios through period 10, with the same revenue path and terminal reinvestment methodology. E has zero common recovery under all four tests.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $40.71 | $30.29 | $31.31 | $36.85 |
| B | $28.03 | $21.32 | $22.21 | $25.12 |
| C | $12.42 | $10.00 | $11.08 | $11.01 |
| D | $24.77 | $18.76 | $19.31 | $20.82 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| F | $16.55 | $12.74 | $12.96 | $12.32 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Shelf Recovery | 0.25 | $34.78 |
| B | Cooking Resilience | 0.45 | $24.24 |
| C | Retailer Substitution | 0.20 | $11.08 |
| D | Snacks Pivot | 0.05 | $21.37 |
| E | Financial Restructuring | 0.03 | $0.00 |
| F | Sauce Supply Break | 0.02 | $14.42 |
| **Total** | **Probability-weighted value** | **1.00** | **$23.18** |