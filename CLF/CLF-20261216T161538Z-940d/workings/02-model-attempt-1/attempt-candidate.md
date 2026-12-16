**Cleveland-Cliffs Inc. (NYSE: CLF), December 16, 2026** | **`r = 0.0946`** = Treasury nominal 10-year par yield `0.0484` on December 15, 2026 + Damodaran U.S. implied equity risk premium `0.0462` on December 1, 2026, trailing 12 months with adjusted payout | **572.584966 million diluted common shares** | **$16 million excess assets** | **`L = 8,114 / 13,718 = 59.1485639306%`** | USD millions, million net tons, dollars per net ton and dollars per share as indicated. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 15 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=0&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text), [Cleveland-Cliffs, September 2026 Form 10-Q, cover, financial position and Notes 7, 12, 16–17](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cleveland-Cliffs, FY2025 Form 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm).

## Outcome schedules and values

The probability-weighted value is **$8.59 per common share**. The model uses the six research outcomes and their original probabilities. Source retrieval date throughout is December 16, 2026. Filed amounts and published benchmarks are identified in the text. Annual forecasts and recoveries are judgments. Cash flows, balances and values are derived from those inputs. The [PowerShell model](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/02-model-dcf.ps1) and [annual schedules](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/02-model-schedules.csv) retain unrounded figures.

### Opening balance and first period

- **Equity denominator.** The cover gives 570,584,966 common shares outstanding on October 20. Note 17 shows 2 million incremental employee-plan shares in the profitable September quarter. I use their sum as the valuation-date diluted-share estimate and hold it constant. The earlier research cited Note 14 for dilution. Note 17 contains the EPS reconciliation. The $16 million Level 3 MinnTac option is the only excess asset included. Its September mark is the latest filed figure, and the option expires January 31, 2027. The company had $77 million of cash, which I use as the minimum operating balance. I leave cash and option income out of forecast earnings. [Cleveland-Cliffs, September 2026 Form 10-Q, cover, financial position and Notes 12 and 17](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm).
- **September operating capital.** Debt is $7,712 million principal plus a $402 million finance-lease proxy from the latest separate lease disclosure. Adjusted common funding is $5,687 million of filed common equity less the $67 million gap between debt principal and carrying value and the $16 million option. That gives $5,604 million of common funding and $13,718 million of operating capital. The operating asset side reconciles as $77 million cash + $3,682 million working capital + $8,923 million PP&E + $1,041 million intangibles − $5 million net other operating liabilities. I remove SunCoke’s $29 million inventory, $263 million PP&E, $22 million payables and $20 million other net assets against its $290 million minority claim, and exclude its earnings and capex. Cliffs’ coke and power purchases remain operating costs. Pension service costs and operating lease rent remain operating. Non-service pension credits are removed from income, and pension and closure cash in excess of modeled expense enters other reinvestment. Finance leases sit in debt with their assets in PP&E, and replacement capex is modeled on a cash-equivalent basis. The latest separately disclosed operating lease liability is $282 million and stays operating. [Cleveland-Cliffs, September 2026 Form 10-Q, financial position, Notes 7–8 and 16 and MD&A capital expenditures](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cleveland-Cliffs, FY2025 Form 10-K, Notes 12–15](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm).
- **September 30 to December 16.** I model all of Q4 at 4.02 million tons × $1,250, plus $735 million of metallics and other businesses, for $5,760 million revenue and $717 million normalized EBITDA after SBC. Management’s $715 million Q4 adjusted EBITDA outlook uses its own adjustments. My shipments step down from Q3’s 4.2 million on seasonality and maintenance, while price advances from $1,177. I model $239 million Q4 gross capex from the $700 million FY2026 outlook less $461 million reported through September, and a $180 million working-capital release as a collections judgment. The first 77 of 92 quarter days produce a modeled $406 million debt sweep against the $834 million September ABL draw. Valuation-date debt is therefore **$7,708 million**, operating working capital $3,531 million, and operating capital $13,577 million. The actual intervening collections and debt movements are unreported. The bridge includes zero proceeds from an unconfirmed property sale. [Cleveland-Cliffs, Q3 2026 Results, Consolidated Results and Outlook](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm), [Cleveland-Cliffs, Q2 2026 Results, Outlook](https://www.sec.gov/Archives/edgar/data/764065/000076406526000097/clf-202606308xkex991.htm), [Cleveland-Cliffs, September 2026 Form 10-Q, Notes 2 and 7](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm).
- **Period 1.** The December 16, 2027 year-end combines the remaining 15 days of Q4 2026 and 350 days of FY2027. FY2027 on its own assumes 16.55 million tons at $1,260 and about $3.28 billion normalized EBITDA. The resulting P1 revenue is $23.41 billion and normalized EBITDA is $3.26 billion. The FY2027 forecast reflects the signed fixed-price resets and the end of the loss-making slab contract. It assumes slower and less complete pass-through of favorable spot pricing, continued repair costs, and higher incentive pay. That puts it below management’s conditional outlook of more than $4 billion **adjusted** EBITDA at prevailing index forecasts. For P2 onward, fiscal-year operating schedules proxy the years ending December 16. The 15-day difference is a timing approximation. All cash is discounted at period end. [Cleveland-Cliffs, Q3 2026 Results, CEO remarks and Outlook](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm), [Cleveland-Cliffs, September 2026 Form 10-Q, MD&A Steelmaking Results and SG&A](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm).

### Reading the schedules

Canada steel sales are part of tons × blended ASP. U.S. steel sales are the residual. Metallics comprises external scrap, pellets, HBI, coke and other steelmaking revenue. Other Businesses comprises tubular, tool and stamping, and European operations. SG&A includes SBC. Financial columns are rounded to the nearest million. Negative working-capital investment releases cash, negative other investment is a net receipt, and negative borrowing repays debt. The balance columns include the fixed $77 million operating cash in invested capital. PP&E and intangible balances, receivables, inventory and trade liabilities are separately available in the annual schedules. All 50 forecast-year capital balances and owner cash flow reconciliations passed the decimal checks.

### A. Core Renewal — $11.04 per share

P1–2 benefit from the contract resets, the exit from low-margin slabs and recovered furnace loading. In P3, price falls before the integrated footprint can adjust. P4 loses both price and volume, even with cheaper variable inputs. In P5, restocking and resumed production lift tons and spread. P6–7 complete the recovery and absorb the benefits of the furnace, coke and energy work. In P8–10, year-over-year growth slows as shipments approach 17 million tons and the steel spread settles near $483 per ton before fixed site costs. At P10, fixed site cost is about $310 per ton and the EBIT margin is 5.8%. The qualification advantage supports some existing auto programs, with rebids and second sources limiting persistence. [Cleveland-Cliffs, September 2026 Form 10-Q, MD&A Steelmaking Results and Middletown investment](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cleveland-Cliffs, FY2025 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm).

| P | Tons | ASP | Canada steel | Metallics | Other sales | Revenue | Variable $/ton | Fixed sites | SG&A | Other op. | EBIT | EBIT % |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.53 | 1260 | 2471 | 1915 | 679 | 23409 | 764 | 4586 | 552 | 40 | 2290 | 9.8 |
| 2 | 17.00 | 1265 | 2554 | 1970 | 700 | 24175 | 772 | 4675 | 563 | 40 | 2368 | 9.8 |
| 3 | 15.75 | 1139 | 2107 | 1740 | 655 | 20329 | 748 | 4725 | 544 | 50 | 68 | 0.3 |
| 4 | 14.40 | 1042 | 1746 | 1580 | 610 | 17200 | 702 | 4740 | 531 | 75 | -1242 | -7.2 |
| 5 | 16.50 | 1177 | 2221 | 1620 | 680 | 21718 | 744 | 4730 | 572 | 42 | 1000 | 4.6 |
| 6 | 16.65 | 1205 | 2229 | 1725 | 697 | 22485 | 761 | 4840 | 587 | 36 | 1124 | 5.0 |
| 7 | 16.75 | 1230 | 2220 | 1830 | 711 | 23144 | 777 | 4935 | 601 | 30 | 1219 | 5.3 |
| 8 | 16.84 | 1255 | 2206 | 1870 | 721 | 23725 | 791 | 5045 | 614 | 29 | 1308 | 5.5 |
| 9 | 16.92 | 1278 | 2222 | 1910 | 730 | 24264 | 804 | 5155 | 628 | 28 | 1382 | 5.7 |
| 10 | 17.00 | 1300 | 2234 | 1970 | 742 | 24812 | 817 | 5265 | 642 | 28 | 1441 | 5.8 |

| P | Interest | Cash tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Net borrowing | Owner CF | PV of owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 547 | 58 | 1686 | 973 | 979 | 538 | -36 | 301 | 1478 | 1350 |
| 2 | 577 | 68 | 1723 | 1002 | 1120 | 131 | -120 | 76 | 1671 | 1395 |
| 3 | 598 | 0 | -530 | 1005 | 1055 | -461 | -91 | -297 | -325 | -248 |
| 4 | 584 | 0 | -1826 | 1016 | 900 | -708 | 25 | -473 | -1500 | -1045 |
| 5 | 534 | 17 | 449 | 1028 | 865 | 612 | 85 | 316 | 230 | 147 |
| 6 | 549 | 21 | 554 | 1048 | 1035 | 124 | 65 | 104 | 482 | 280 |
| 7 | 549 | 24 | 646 | 1057 | 1055 | 108 | 56 | 96 | 580 | 308 |
| 8 | 556 | 37 | 715 | 1076 | 1078 | 93 | 47 | 84 | 657 | 319 |
| 9 | 562 | 140 | 680 | 1091 | 1100 | 87 | 44 | 83 | 622 | 276 |
| 10 | 568 | 150 | 724 | 1106 | 1127 | 90 | 42 | 91 | 661 | 268 |

| P | Operating W/C | PP&E + intangibles | Net other operating assets | Invested capital | Debt | Common funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4069 | 9965 | -26 | 14085 | 8009 | 6076 |
| 2 | 4200 | 10083 | -146 | 14213 | 8085 | 6129 |
| 3 | 3739 | 10133 | -237 | 13711 | 7788 | 5923 |
| 4 | 3031 | 10017 | -212 | 12912 | 7315 | 5597 |
| 5 | 3643 | 9854 | -127 | 13447 | 7631 | 5815 |
| 6 | 3767 | 9841 | -62 | 13622 | 7735 | 5887 |
| 7 | 3875 | 9839 | -6 | 13784 | 7831 | 5953 |
| 8 | 3968 | 9841 | 41 | 13926 | 7915 | 6011 |
| 9 | 4055 | 9850 | 85 | 14067 | 7998 | 6069 |
| 10 | 4145 | 9871 | 127 | 14220 | 8089 | 6131 |

The two trough years require $1.83 billion of undiscounted owner contributions. Explicit cash flows and terminal value contribute $3,050 million and $3,257 million in present value, respectively, before the $16 million option. The unfloored value is **$11.04**.

### B. Partner Expansion — $24.09 per share

P1–2 carry the same core commercial book. P3–4 absorb qualification, startup and commissioning costs during the sector downturn. From P5, a binding partner and customer program brings 2.5 million incremental tons, with more coated and high-spec sales. P6–7 add qualified programs and improve yield. P8–10 taper toward 20.5 million shipments, including 3.5 million incremental tons, at a $110 blended premium to A. The case needs reopened or reconfigured raw capacity and more finishing capacity. Its finished shipments exceed the 20 million raw tons configured at FY2025, and the filing shows 23 million configured in FY2024. Cliffs pays for the added assets in its schedule and earns the related sales. The assumed commercial partner funds complementary assets on its own balance sheet. The memorandum provides a pathway to this outcome, with binding volumes, capital sharing and achieved yields still judgment inputs. [Cleveland-Cliffs, September 2026 Form 10-Q, MD&A POSCO memorandum](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cleveland-Cliffs, FY2025 Form 10-K, Item 2, raw steel capacity](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Steel Dynamics, FY2025 Form 10-K, Item 1, Sinton flat roll and finishing](https://www.sec.gov/Archives/edgar/data/1022671/000110465926021395/stld-20251231x10k.htm).

| P | Tons | ASP | Canada steel | Metallics | Other sales | Revenue | Variable $/ton | Fixed sites | SG&A | Other op. | EBIT | EBIT % |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.53 | 1260 | 2471 | 1915 | 679 | 23409 | 764 | 4586 | 552 | 40 | 2290 | 9.8 |
| 2 | 17.10 | 1265 | 2569 | 1970 | 700 | 24302 | 772 | 4700 | 564 | 40 | 2392 | 9.8 |
| 3 | 15.95 | 1147 | 2151 | 1765 | 655 | 20709 | 758 | 4825 | 547 | 70 | -26 | -0.1 |
| 4 | 14.60 | 1047 | 1780 | 1610 | 610 | 17511 | 712 | 4925 | 534 | 115 | -1531 | -8.7 |
| 5 | 19.00 | 1247 | 2634 | 1950 | 745 | 26385 | 786 | 5355 | 605 | 77 | 1816 | 6.9 |
| 6 | 19.50 | 1283 | 2604 | 2140 | 782 | 27940 | 809 | 5525 | 625 | 54 | 2103 | 7.5 |
| 7 | 19.95 | 1320 | 2553 | 2315 | 821 | 29470 | 831 | 5650 | 645 | 38 | 2451 | 8.3 |
| 8 | 20.19 | 1353 | 2452 | 2410 | 846 | 30573 | 846 | 5780 | 662 | 33 | 2755 | 9.0 |
| 9 | 20.37 | 1382 | 2428 | 2500 | 870 | 31521 | 861 | 5910 | 679 | 30 | 2967 | 9.4 |
| 10 | 20.50 | 1410 | 2390 | 2620 | 902 | 32427 | 876 | 6045 | 695 | 28 | 3130 | 9.7 |

| P | Interest | Cash tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Net borrowing | Owner CF | PV of owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 547 | 58 | 1686 | 973 | 979 | 538 | -36 | 301 | 1478 | 1350 |
| 2 | 577 | 69 | 1746 | 1002 | 1155 | 152 | -120 | 110 | 1670 | 1394 |
| 3 | 609 | 0 | -635 | 1025 | 1325 | -405 | -91 | -116 | -555 | -423 |
| 4 | 616 | 0 | -2148 | 1076 | 1495 | -715 | 25 | -160 | -2037 | -1419 |
| 5 | 588 | 40 | 1187 | 1173 | 1705 | 1285 | 85 | 1125 | 410 | 261 |
| 6 | 664 | 48 | 1391 | 1228 | 1685 | 248 | 65 | 456 | 1077 | 626 |
| 7 | 688 | 278 | 1485 | 1285 | 1545 | 238 | 56 | 327 | 1259 | 669 |
| 8 | 712 | 448 | 1595 | 1332 | 1486 | 166 | 47 | 217 | 1445 | 701 |
| 9 | 728 | 553 | 1686 | 1364 | 1468 | 147 | 44 | 174 | 1566 | 694 |
| 10 | 740 | 590 | 1799 | 1401 | 1492 | 143 | 42 | 163 | 1686 | 683 |

| P | Operating W/C | PP&E + intangibles | Net other operating assets | Invested capital | Debt | Common funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4069 | 9965 | -26 | 14085 | 8009 | 6076 |
| 2 | 4222 | 10118 | -146 | 14270 | 8118 | 6152 |
| 3 | 3817 | 10418 | -237 | 14074 | 8002 | 6072 |
| 4 | 3102 | 10837 | -212 | 13803 | 7842 | 5961 |
| 5 | 4387 | 11369 | -127 | 15705 | 8967 | 6738 |
| 6 | 4635 | 11826 | -62 | 16475 | 9423 | 7053 |
| 7 | 4873 | 12086 | -6 | 17029 | 9750 | 7279 |
| 8 | 5038 | 12240 | 41 | 17396 | 9967 | 7429 |
| 9 | 5185 | 12344 | 85 | 17691 | 10142 | 7549 |
| 10 | 5328 | 12435 | 127 | 17967 | 10305 | 7662 |

A P4 owner contribution of $2.04 billion precedes a P5 financing need of $1.13 billion of net borrowing under the modeled capital split. The path requires refinancing and lender participation in the capacity ramp. Explicit cash flows and terminal value contribute $4,536 million and $9,242 million before the option. The unfloored value is **$24.09**.

### C. Domestic Displacement — $0.82 per share

Qualified domestic rivals win programs as they come up for award. P2 shows limited loss while current awards run. P3–4 combine the cycle with continued share losses and stranded site costs. In P5, the business runs at 13.5 million tons and loses $130 per ton of blended realization versus A before the common cyclical adjustment. Capacity retirement cuts fixed costs by $1.25 billion versus A and leaves P5 near operating break-even. P6–7 still carry exit payments and lower volumes. In P8–10 those costs fall and pricing improves on the surviving book, with nominal growth from price and mix as tons stabilize near 13 million. P10 fixed cost is about $291 per ton and EBIT is just 1.25× interest. The lower fixed cost requires shutting or consolidating operations at a scale greater than the previously disclosed individual idles. [Cleveland-Cliffs, FY2025 Form 10-K, Items 1–2 and 7, customer qualification and operating footprint](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [U.S. Steel, Forging Our Future, capacity and finishing projects](https://www.ussteel.com/forging-our-future/progress-overview/), [Cleveland-Cliffs, 2026 Proxy Statement, 2025 EMPI Strategic Initiatives](https://www.sec.gov/Archives/edgar/data/764065/000076406526000054/clf-20260402.htm).

| P | Tons | ASP | Canada steel | Metallics | Other sales | Revenue | Variable $/ton | Fixed sites | SG&A | Other op. | EBIT | EBIT % |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.53 | 1260 | 2471 | 1915 | 679 | 23409 | 764 | 4586 | 552 | 40 | 2290 | 9.8 |
| 2 | 16.80 | 1261 | 2515 | 1970 | 700 | 23855 | 767 | 4645 | 560 | 45 | 2314 | 9.7 |
| 3 | 15.10 | 1121 | 1985 | 1715 | 645 | 19282 | 738 | 4610 | 537 | 80 | -193 | -1.0 |
| 4 | 13.80 | 1015 | 1625 | 1545 | 600 | 16157 | 682 | 4530 | 524 | 140 | -1325 | -8.2 |
| 5 | 13.50 | 1047 | 1704 | 1610 | 630 | 16372 | 692 | 3480 | 535 | 132 | 15 | 0.1 |
| 6 | 13.30 | 1081 | 1800 | 1705 | 637 | 16719 | 706 | 3500 | 546 | 91 | 251 | 1.5 |
| 7 | 13.15 | 1111 | 1896 | 1795 | 646 | 17051 | 721 | 3535 | 558 | 65 | 403 | 2.4 |
| 8 | 13.04 | 1143 | 2002 | 1815 | 651 | 17371 | 735 | 3615 | 570 | 49 | 512 | 2.9 |
| 9 | 13.02 | 1172 | 2086 | 1835 | 653 | 17747 | 748 | 3700 | 582 | 43 | 623 | 3.5 |
| 10 | 13.00 | 1200 | 2170 | 1875 | 657 | 18132 | 758 | 3785 | 595 | 38 | 755 | 4.2 |

| P | Interest | Cash tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Net borrowing | Owner CF | PV of owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 547 | 56 | 1687 | 973 | 979 | 538 | -36 | 301 | 1480 | 1352 |
| 2 | 585 | 63 | 1666 | 1002 | 1110 | 75 | -115 | 40 | 1639 | 1368 |
| 3 | 628 | 0 | -821 | 980 | 990 | -581 | -46 | -365 | -568 | -433 |
| 4 | 645 | 0 | -1971 | 946 | 785 | -710 | 105 | -453 | -1658 | -1155 |
| 5 | 615 | 0 | -600 | 853 | 675 | -68 | 180 | -39 | -573 | -365 |
| 6 | 604 | 0 | -353 | 833 | 810 | 46 | 115 | 82 | -409 | -238 |
| 7 | 596 | 2 | -195 | 812 | 810 | 49 | 91 | 82 | -252 | -134 |
| 8 | 603 | 5 | -96 | 821 | 818 | 47 | 67 | 66 | -141 | -69 |
| 9 | 609 | 8 | 6 | 821 | 828 | 57 | 59 | 73 | -44 | -20 |
| 10 | 614 | 12 | 129 | 826 | 837 | 56 | 52 | 70 | 80 | 32 |

| P | Operating W/C | PP&E + intangibles | Net other operating assets | Invested capital | Debt | Common funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4069 | 9965 | -26 | 14085 | 8009 | 6076 |
| 2 | 4144 | 10073 | -141 | 14153 | 8049 | 6104 |
| 3 | 3563 | 10083 | -187 | 13536 | 7684 | 5852 |
| 4 | 2853 | 9922 | -82 | 12769 | 7231 | 5539 |
| 5 | 2785 | 9744 | 98 | 12704 | 7192 | 5512 |
| 6 | 2831 | 9721 | 213 | 12842 | 7273 | 5568 |
| 7 | 2880 | 9719 | 304 | 12980 | 7355 | 5625 |
| 8 | 2928 | 9716 | 371 | 13091 | 7421 | 5670 |
| 9 | 2985 | 9723 | 430 | 13214 | 7494 | 5720 |
| 10 | 3041 | 9734 | 482 | 13333 | 7564 | 5769 |

The P3–9 shortfalls total $3.65 billion before discounting. Explicit cash flows and terminal value contribute $339 million and $113 million before the option. The unfloored value is **$0.82**.

### D. Trade Reset — $0.00 per share, unfloored −$4.40

A lasting shift in trade protection pulls U.S. realizations toward import parity. P2 starts to reprice, and P3–4 combine further repricing with the same industry cycle. Canadian sales recover as cross-border economics improve. P5–6 regain tons, but the reduced U.S. spread and slow site-cost adjustment leave operating losses. In P7–10, procurement relief, Canadian loading and permanent footprint cuts restore a positive operating margin. Relative to A, P10 price is $200 lower, variable cost is $121 lower per ton, and site fixed cost is $610 million lower. The case assumes continuing refinancing and owner funding. Even at positive EBIT, the resulting spread leaves a negative residual for common. [White House, Adjusting Imports of Aluminum and Steel, June 2025, clauses 1–5](https://www.whitehouse.gov/presidential-actions/2025/06/adjusting-imports-of-aluminum-and-steel-into-the-united-states/), [White House, Further Adjusting the Tariff Regimes, June 2026, clauses 1–2](https://www.whitehouse.gov/presidential-actions/2026/06/further-adjusting-the-tariff-regimes-for-imports-of-aluminum-steel-and-copper-into-the-united-states/), [Cleveland-Cliffs, September 2026 Form 10-Q, MD&A trade and Stelco](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm).

| P | Tons | ASP | Canada steel | Metallics | Other sales | Revenue | Variable $/ton | Fixed sites | SG&A | Other op. | EBIT | EBIT % |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.53 | 1260 | 2471 | 1915 | 679 | 23409 | 764 | 4586 | 552 | 40 | 2290 | 9.8 |
| 2 | 16.85 | 1240 | 2476 | 1970 | 700 | 23564 | 757 | 4665 | 558 | 45 | 2135 | 9.1 |
| 3 | 15.30 | 1059 | 1888 | 1675 | 655 | 18528 | 713 | 4685 | 532 | 62 | -752 | -4.1 |
| 4 | 13.85 | 937 | 1491 | 1505 | 610 | 15097 | 655 | 4615 | 517 | 95 | -2086 | -13.8 |
| 5 | 15.50 | 1007 | 1900 | 1595 | 675 | 17876 | 650 | 4420 | 545 | 77 | -237 | -1.3 |
| 6 | 15.65 | 1026 | 2054 | 1660 | 697 | 18414 | 661 | 4485 | 558 | 58 | -96 | -0.5 |
| 7 | 15.80 | 1039 | 2202 | 1735 | 716 | 18867 | 666 | 4510 | 571 | 44 | 77 | 0.4 |
| 8 | 15.94 | 1059 | 2370 | 1740 | 731 | 19351 | 676 | 4550 | 584 | 39 | 235 | 1.2 |
| 9 | 15.97 | 1080 | 2476 | 1745 | 746 | 19739 | 686 | 4600 | 596 | 36 | 362 | 1.8 |
| 10 | 16.00 | 1100 | 2582 | 1774 | 768 | 20142 | 696 | 4655 | 609 | 36 | 467 | 2.3 |

| P | Interest | Cash tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Net borrowing | Owner CF | PV of owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 547 | 55 | 1688 | 973 | 979 | 538 | -36 | 301 | 1481 | 1353 |
| 2 | 585 | 54 | 1497 | 1002 | 1110 | 37 | -115 | 18 | 1485 | 1239 |
| 3 | 618 | 0 | -1370 | 995 | 1025 | -633 | -76 | -402 | -1093 | -833 |
| 4 | 625 | 0 | -2711 | 981 | 815 | -743 | 60 | -502 | -2364 | -1647 |
| 5 | 577 | 0 | -814 | 953 | 715 | 339 | 130 | 137 | -909 | -578 |
| 6 | 581 | 0 | -677 | 943 | 870 | 85 | 100 | 66 | -723 | -420 |
| 7 | 579 | 0 | -502 | 937 | 890 | 67 | 78 | 58 | -542 | -288 |
| 8 | 583 | 0 | -348 | 944 | 913 | 71 | 62 | 61 | -390 | -189 |
| 9 | 588 | 0 | -226 | 947 | 933 | 57 | 54 | 57 | -266 | -118 |
| 10 | 593 | 2 | -127 | 951 | 957 | 61 | 52 | 71 | -176 | -71 |

| P | Operating W/C | PP&E + intangibles | Net other operating assets | Invested capital | Debt | Common funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4069 | 9965 | -26 | 14085 | 8009 | 6076 |
| 2 | 4106 | 10073 | -141 | 14114 | 8026 | 6088 |
| 3 | 3473 | 10103 | -217 | 13435 | 7625 | 5811 |
| 4 | 2730 | 9937 | -157 | 12587 | 7123 | 5464 |
| 5 | 3070 | 9699 | -27 | 12818 | 7259 | 5559 |
| 6 | 3155 | 9626 | 73 | 12930 | 7326 | 5604 |
| 7 | 3222 | 9579 | 151 | 13028 | 7384 | 5644 |
| 8 | 3293 | 9548 | 213 | 13130 | 7444 | 5686 |
| 9 | 3350 | 9534 | 267 | 13228 | 7502 | 5726 |
| 10 | 3412 | 9540 | 319 | 13347 | 7572 | 5775 |

The P3–10 shortfalls total $6.46 billion before discounting. The explicit PV is −$1,553 million and the terminal PV is −$984 million before the option. This produces the **−$4.40** unfloored value.

### E. Creditor Restructuring — $0.00 per share, unfloored −$3.95

The asset-based line matures in 2028 and $1.27 billion of senior principal comes due in 2029. This outcome assumes weakening collateral and a failed refinancing produce a creditor process by P3. The judgment uses September asset and debt balances as reference amounts available before that stress, with the non-owned coke VIE removed. A sale or reorganization can preserve mill operations. The modeled proceeds fall short of debt principal alone. International Steel Group’s Bethlehem acquisition provides a precedent for continued production after a creditor-led sale. Its disclosed payments of $742 million net of cash acquired through June 2003 are a historical transaction figure with a different asset and liability perimeter. [Cleveland-Cliffs, September 2026 Form 10-Q, financial position, Note 7 and Liquidity](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cleveland-Cliffs, amended ABL agreement, §7 and Schedule 1.1](https://www.sec.gov/Archives/edgar/data/764065/000076406524000206/clf-202493010xqex103.htm), [International Steel Group, October 2003 Form S-1/A, MD&A Investing Activities](https://www.sec.gov/Archives/edgar/data/1231868/000095015203009122/l91798csv1za.txt).

| Waterfall item | Gross basis | Recovery or claim | Amount |
|---|---:|---:|---:|
| Operating cash | 77 | 100% | 77 |
| Receivables | 2159 | 77% | 1662 |
| Inventory | 4665 | 48% | 2239 |
| PP&E | 8923 | 34% | 3034 |
| Other realizable assets | 1170 | 15% | 176 |
| **Gross proceeds** | | | **7188** |
| Process and administration | | Judgment | 390 |
| Priority and similar claims | | Judgment | 550 |
| Allowed trade claims | | Judgment | 1100 |
| Funded debt and finance leases | | Face and lease proxy | 8114 |
| **Total claims** | | | **10154** |
| **Residual before floor** | | | **−2966** |

The A/R, inventory and PP&E realization fractions are estimates and there are no asset-level bids in the evidence. With other recoveries held at the table values, PP&E would need approximately 67% recovery for common to receive anything. The $2,966 million deficit discounted three years produces **−$3.95 per share** before the limited-liability floor.

### F. Electrical Substitution — $7.87 per share

P1–3 follow the core path. P4 starts to lose qualified grain-oriented electrical steel demand as buyers shift core material or source finished cores elsewhere. P5–6 show weaker finishing mix, under-absorption at Butler and conversion costs while core sheet recovers. P7–10 gradually remove stranded costs and avoid some subsequent specialized capex. By P10 the path loses 0.25 million tons and $20 of blended realization versus A. Variable cost falls $9 per ton, fixed cost falls $30 million, and EBIT margin settles at 4.8%. The project funding already incurred is retained in the model, with any subsequent grant recapture unquantified. [U.S. DOE, 2024 distribution-transformer final rule announcement](https://www.energy.gov/articles/doe-finalizes-energy-efficiency-standards-distribution-transformers-protect-domestic), [U.S. DOE, 2026 distribution-transformer standards request for information](https://www.energy.gov/cmei/articles/doe-issues-request-information-rfi-energy-conservation-standards-distribution), [Cleveland-Cliffs, Butler Works GOES expansion release, project description](https://www.clevelandcliffs.com/investors/news-events/press-releases/detail/704/cleveland-cliffs-to-host-u-s-secretary-of-energy-chris).

| P | Tons | ASP | Canada steel | Metallics | Other sales | Revenue | Variable $/ton | Fixed sites | SG&A | Other op. | EBIT | EBIT % |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.53 | 1260 | 2471 | 1915 | 679 | 23409 | 764 | 4586 | 552 | 40 | 2290 | 9.8 |
| 2 | 17.00 | 1265 | 2554 | 1970 | 700 | 24175 | 772 | 4675 | 563 | 40 | 2368 | 9.8 |
| 3 | 15.75 | 1139 | 2107 | 1740 | 655 | 20329 | 748 | 4725 | 544 | 50 | 68 | 0.3 |
| 4 | 14.35 | 1038 | 1733 | 1580 | 610 | 17090 | 701 | 4748 | 531 | 87 | -1322 | -7.7 |
| 5 | 16.40 | 1167 | 2187 | 1620 | 680 | 21436 | 740 | 4750 | 570 | 74 | 808 | 3.8 |
| 6 | 16.51 | 1192 | 2184 | 1725 | 697 | 22102 | 756 | 4855 | 584 | 56 | 898 | 4.1 |
| 7 | 16.58 | 1215 | 2168 | 1830 | 711 | 22686 | 771 | 4940 | 597 | 40 | 981 | 4.3 |
| 8 | 16.64 | 1238 | 2147 | 1870 | 721 | 23191 | 784 | 5033 | 611 | 35 | 1059 | 4.6 |
| 9 | 16.70 | 1259 | 2157 | 1910 | 730 | 23665 | 796 | 5133 | 624 | 32 | 1116 | 4.7 |
| 10 | 16.75 | 1280 | 2165 | 1970 | 742 | 24152 | 808 | 5235 | 637 | 30 | 1169 | 4.8 |

| P | Interest | Cash tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Net borrowing | Owner CF | PV of owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 547 | 58 | 1686 | 973 | 979 | 538 | -36 | 301 | 1478 | 1350 |
| 2 | 577 | 68 | 1723 | 1002 | 1120 | 131 | -120 | 76 | 1671 | 1395 |
| 3 | 598 | 0 | -530 | 1005 | 1055 | -461 | -91 | -297 | -325 | -248 |
| 4 | 584 | 0 | -1906 | 1016 | 900 | -722 | 30 | -478 | -1576 | -1098 |
| 5 | 548 | 11 | 249 | 1028 | 850 | 590 | 99 | 302 | 40 | 25 |
| 6 | 563 | 14 | 321 | 1048 | 1016 | 110 | 77 | 91 | 257 | 150 |
| 7 | 562 | 16 | 403 | 1057 | 1035 | 96 | 63 | 81 | 346 | 184 |
| 8 | 568 | 18 | 472 | 1076 | 1058 | 81 | 52 | 68 | 425 | 206 |
| 9 | 573 | 20 | 523 | 1091 | 1080 | 77 | 47 | 67 | 477 | 211 |
| 10 | 578 | 72 | 519 | 1106 | 1107 | 80 | 45 | 75 | 468 | 189 |

| P | Operating W/C | PP&E + intangibles | Net other operating assets | Invested capital | Debt | Common funding |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4069 | 9965 | -26 | 14085 | 8009 | 6076 |
| 2 | 4200 | 10083 | -146 | 14213 | 8085 | 6129 |
| 3 | 3739 | 10133 | -237 | 13711 | 7788 | 5923 |
| 4 | 3017 | 10017 | -207 | 12903 | 7310 | 5593 |
| 5 | 3607 | 9839 | -108 | 13414 | 7612 | 5802 |
| 6 | 3716 | 9807 | -31 | 13569 | 7703 | 5865 |
| 7 | 3813 | 9785 | 32 | 13706 | 7785 | 5921 |
| 8 | 3894 | 9767 | 84 | 13821 | 7853 | 5968 |
| 9 | 3971 | 9756 | 131 | 13935 | 7920 | 6015 |
| 10 | 4051 | 9757 | 176 | 14061 | 7994 | 6066 |

The trough needs $1.90 billion of undiscounted owner contributions. Explicit cash flows and terminal value contribute $2,366 million and $2,125 million before the option. The unfloored value is **$7.87**.

### Revenue checks and terminal schedules

| ID | P5 modeled / research, $B | P10 modeled / research, $B | P4 revenue / P2 | P10 annual revenue growth | P10 capex / sales |
|---|---:|---:|---:|---:|---:|
| A | 21.72 / 21.8 | 24.81 / 24.8 | 71.2% | 2.26% | 4.54% |
| B | 26.38 / 26.5 | 32.43 / 32.0 | 72.1% | 2.87% | 4.60% |
| C | 16.37 / 16.5 | 18.13 / 18.0 | 67.7% | 2.17% | 4.62% |
| D | 17.88 / 18.0 | 20.14 / 20.0 | 64.1% | 2.04% | 4.75% |
| F | 21.44 / 21.5 | 24.15 / 24.1 | 70.7% | 2.06% | 4.58% |

All modeled sizes are within 1.4% of the research figures. B’s slightly higher P10 reflects greater modeled metallics and other sales at the same steel shipment and price endpoints. C and D add company-specific share loss or price pressure to a common cyclical contraction. B has slightly more trough throughput from early project tons. F overlays the first substitution losses. P10 growth is close to `g` in every path and the finish requires ten forecast years. [CLF Research, Size and Cycles tables](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/01-research.md).

I use **`g = 2.50%`** and **`R = r = 9.46%`** in every going concern. Terminal reinvestment is **26.4271% of NOPAT**. The research’s pretax book-capital returns for FY2022–25 were approximately 16.7%, 5.7%, −6.1% and −11.5%. At a common 24.5% tax rate, the corresponding normalized after-tax proxies are 12.6%, 4.3%, −4.6% and −8.7%. They are returns on the historical book capital including the effect of acquisitions. `R` is the assumed incremental return on new capital after P10. The model grows the last year’s revenue and EBIT at `g`, charges interest on closing P10 debt, removes finite tax balances from the perpetuity, and deducts net reinvestment of `g / R × NOPAT`. Funding is `L` times that reinvestment. [Federal Reserve, December 9, 2026 Summary of Economic Projections, Table 1, longer-run PCE](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm), [Cleveland-Cliffs, FY2025 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Cleveland-Cliffs, FY2022 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/764065/000076406523000032/clf-20221231.htm).

| ID | P11 revenue | EBIT | NOPAT | Interest | Cash tax | Common NI | Net investment | Net borrowing | Owner CF | Terminal value at P10 | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 25432 | 1477 | 1112 | 574 | 223 | 680 | 294 | 174 | 560 | 8043 | 3257 |
| B | 33238 | 3208 | 2415 | 752 | 607 | 1849 | 638 | 378 | 1588 | 22820 | 9242 |
| C | 18585 | 774 | 582 | 620 | 71 | 82 | 154 | 91 | 19 | 280 | 113 |
| D | 20646 | 479 | 360 | 598 | 11 | -130 | 95 | 56 | -169 | -2429 | -984 |
| F | 24756 | 1198 | 902 | 584 | 152 | 463 | 238 | 141 | 365 | 5248 | 2125 |

## Material assumptions

Unless identified as sourced, figures in this section are judgments. Ranges are the evidence-based screens used to rank exposures. Each endpoint changes one driver at a time. Shared assumptions are tested across the going concerns together. [Screen inputs and weighted endpoints](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/02-model-screen.csv).

| Assumption | Outcomes | Base, range and evidence |
|---|---|---|
| Blended steel realization and product mix | A, B, C, D, F | P10 ASP **$1,300 / $1,410 / $1,200 / $1,100 / $1,280**. Screen −$85 to +$70 per ton around each path, phased in P5–10. Grade weights use Q3’s 46% hot-rolled, 31% coated, 15% cold-rolled, 4% plate and 4% stainless/electrical. Modeled grade extras are $0/$210/$140/$110/$350 and calibrate an implied HRC base to the blended curve. The U.S. fixed-price proxy starts at 38%, with larger B and smaller C shares as the outcomes develop. Canada starts at 13% of steel tons with a $65 discount to comparable U.S. floating sales. By P10 its modeled ton share is 9% in B, 15% in C and D, and 11% in A and F. D allows a $25 Canadian premium to its depressed U.S. floating price. Product, contract and Stelco splits are estimates. They reconcile to the sales-priced tonnage and carry no independent valuation premium. [Cliffs FY2025 Form 10-K, Item 1, sales by market](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Cliffs Q3 2026 Results, Steelmaking Segment](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm). |
| Variable steelmaking costs | A, B, C, D, F | P10 **$817 / $876 / $758 / $696 / $808 per ton**, screened −$52 to +$62 per ton. The model allocates variable cost to metallics and coke 47%, energy 14%, variable labor 18%, and alloys, finishing and freight 21%. These shares allocate a judgment curve, since Cliffs does not report them separately. A’s P4 variable cost falls to $702 with cheaper inputs and less premium finishing. B retains higher finishing cost, while lower input prices and lower premium output help C and D. For comparison, research derived blended segment cash cost of about $1,147 per steel ton in Q3 2026 and $1,081 a year earlier, including fixed costs and non-steel activities. [Cliffs FY2025 Form 10-K, Item 1, raw material consumption](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Cliffs September 2026 Form 10-Q, MD&A Gross Margin](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm). |
| Steel volumes and plant loading | A, B, C, D, F | P10 **17.00 / 20.50 / 13.00 / 16.00 / 16.75 million tons**. Screen −1.25 to +1.00 million around the schedules. FY2025 shipped 16.23 million and made 18.8 million raw tons. Output grows at a measured pace with renewal in A, through binding incremental orders in B, and at a lower run rate after share loss in C. D retains more physical volume through Canadian recovery. F loses specialty tons. The P10 figures assume the same underlying finished-steel market and share paths as research. [Cliffs FY2025 Form 10-K, Item 2 and MD&A Steelmaking Results](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [CLF Research, Size table](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/01-research.md). |
| Fixed site cost and outage burden | A, B, C, D, F | P10 **$5,265 / $6,045 / $3,785 / $4,655 / $5,235 million**, screened −$350 million to +$480 million. A falls from roughly $277 per ton in P1 to $310 nominal in P10, with better loading after the trough and lower real site cost after upgrades. B reaches $295 per ton at greater scale. C’s and D’s footprint cuts take multiple years and incur cash closure and severance costs. About $239 million and $217 million of 2025 and 2024 idle charges inform the stress range. [Cliffs FY2025 Form 10-K, Item 7, Adjusted EBITDA reconciliation](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Cliffs 2026 Proxy, 2025 EMPI Strategic Initiatives](https://www.sec.gov/Archives/edgar/data/764065/000076406526000054/clf-20260402.htm). |
| Shared cycle and recovery | A, B, C, D, F | Two-year contraction P3–4, partial recovery from P5. P4 benchmark haircut **+1 percentage point** of A’s $1,265 P2 price beyond the starting curve, screened −2 to +4 points. Half the increment applies in P3 and one-quarter in P5. A loses 15.3% of peak tons and 17.6% of blended price. Its total revenue falls 28.8%. [CLF Research, Cycles table](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/01-research.md), [Steel Dynamics, June 2020 Form 10-Q, Item 2, Steel Operations](https://www.sec.gov/Archives/edgar/data/1022671/000155837020010152/stld-20200630x10q.htm). |
| Metallics and downstream activity | A, B, C, D, F | A’s $1.97 billion P10 metallics and other steelmaking revenue is screened −$350 million to +$380 million. B adds raw and recycling throughput. C and D run with lower external metallics. Other Businesses links tube and tooling to industrial and auto production and European distribution to local volumes and mix. P10 Other Businesses revenue is $742/$902/$657/$768/$742 million. The model allocates pooled revenue 40% tube, 35% tooling and stamping and 25% European, with steel substrate, labor, yield and freight embedded in conversion cost. Units, individual prices and cost splits are undisclosed. Both non-steel blocks use a 10% gross cash contribution before group SG&A, tested 7.5%–11.8%. Nine-month 2026 scrap and other non-steel revenue rose about $310 million. FY2025 Other Businesses reported $53 million adjusted EBITDA on $657 million after eliminations. [Cliffs September 2026 Form 10-Q, Notes 3–4 and MD&A Steelmaking Results](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cliffs FY2025 Form 10-K, Notes 4–5](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm). |
| SG&A, SBC and central costs | A, B, C, D, F | SG&A before SBC starts from $385 million fixed, growing at 2.2%, plus 0.4% of sales. SBC of 0.3% of revenue remains an expense and is omitted from cash-flow addbacks. The separate applied SG&A screen is −$55 million to +$90 million by P10. Prior FY2023–25 SG&A inclusive of compensation was $577/$486/$543 million. A’s unallocated operating charges range from $28 million to $75 million. The path adjustments reflect incremental B commissioning, C/D shutdown expenses and F conversion expense. The capex or liability cash payments associated with these events are modeled separately from current operating expense. [Cliffs FY2025 Form 10-K, operations statement, Note 10 and restructuring disclosures](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm). |
| PP&E and D&A | A, B, C, D, F | A sustaining cash-equivalent investment rises from $620 million in FY2027 to $1,045 million in P10. The incremental sustaining screen is −$8 to +$16 per annual shipped ton. The core project block is $360/$460/$330/$170 million in FY2027–30, covering the gross Middletown and Butler projects and smaller linked work, with substantial reline and coke maintenance also in sustaining spend. B adds roughly $2.89 billion of project spending over ten periods, screened at 75%–140% of that addition. C, D and F reduce later spending as their footprints shrink. PP&E wear is screened −$75 million to +$110 million at P10. Intangible amortization follows the filed schedule through 2031 and the remaining lives thereafter. Recent reported cash capex of $561–695 million excluded lease and seller-funded additions of $146–169 million per year, and FY2025 also included accelerated depreciation on idled assets. The forecast uses a higher cycle-average replacement budget supported by the identified relines and maintenance requirements. [Cliffs FY2025 Form 10-K, Note 2 capital reconciliation and Note 6](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Cliffs September 2026 Form 10-Q, Note 6 and MD&A Middletown](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [U.S. Steel, Q2 2026 Earnings Presentation, Gary reline, p. 8](https://www.ussteel.com/documents/40705/29222408/Q2%2B2026%2BEarnings%2BPresentation%2BvPosting.pdf/87f926f1-4ee6-ff7e-bfb7-77f757a74349#page=8). |
| Working capital | A, B, C, D, F | Receivables use 34–35 sales days. Inventory uses 88–96 cash cost days and trade and employment accruals use 57–61 cash cost days. Inventory days peak in P3 when the fall in demand is faster than production cuts. Inventory and receivables release cash in P3–4 and rebuild in recovery. Inventory is screened −9 to +12 days at P10. P10 working capital is 16.4%–16.9% of sales. [Cliffs September 2026 Form 10-Q, financial position and cash flow statements](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cliffs FY2025 Form 10-K, Item 8, inventory and working-capital lines](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm). |
| Grants and other reinvestment | A, B, C, D, F | Net other investment is incremental pension, closure and environmental cash less milestone receipts. The model includes $15 million for Q4 2026 and $115/$200/$175/$70 million in FY2027–30, capped at $575 million including the pre-valuation part of Q4. The award cap is sourced and the cash dates are estimates. Screen grants at 60%–100%. A legacy cash starts at $75 million in FY2027, reaches $95 million at the trough and falls to $42 million in P10. C peaks at $180 million as exits occur. The incremental legacy screen is −$35 million to +$100 million early and tapers. No future acquisition or additional purchased intangible is included. [Cliffs September 2026 Form 10-Q, Notes 8–9 and MD&A Middletown](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cliffs Butler Works release, project and award](https://www.clevelandcliffs.com/investors/news-events/press-releases/detail/704/cleveland-cliffs-to-host-u-s-secretary-of-energy-chris). |
| Cash tax and carryforwards | A, B, C, D, F | Historical net cash tax was −$111/−$30/−$16 million in FY2023–25 and −$1 million in 9M2026. The latter period had a $55 million book tax benefit on a $246 million continuing pretax loss, about 22%. Base rates are **24.5% U.S. and 26.5% Ontario**, screened ±1.5 percentage points. The U.S. combines the 21% federal rate with estimated state incidence. Canada’s tax earnings proxy is 10.5% in A/B/F, 13% in C and 14.5% in D. Opening usable losses are modeled at $2,450 million U.S. and $700 million Canada against filed gross domestic including states of $4,827 million and foreign of $1,673 million. U.S. modeled NOLs are screened $1,350–3,300 million. Opening interest pools are $650/$120 million against filed $789/$141 million. The model uses an 80% U.S. taxable-income loss limit, full Canadian loss offset, and a 30% EBITDA proxy for interest limitation in each jurisdiction. It carries forward 85% of newly modeled losses, assumes no extra credits and conservatively removes residual selected opening federal and foreign losses at the first disclosed expiry years. Published vintage detail and tax depreciation by asset are unavailable. Remaining finite losses after P10 have no separately capitalized tax shield. [Cliffs FY2025 Form 10-K, Notes 2 and 11](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Cliffs September 2026 Form 10-Q, operations statement and Note 2](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [IRS, Form 1120 Instructions, tax and NOL deductions](https://www.irs.gov/instructions/i1120), [IRS, 2026 business interest limitation fact sheet](https://www.irs.gov/pub/irs-drop/fs-2026-14.pdf), [CRA, corporation tax rates](https://www.canada.ca/en/revenue-agency/services/tax/businesses/topics/corporations/corporation-tax-rates.html), [CRA, EIFEL filing guidance, fixed ratio and adjusted taxable income](https://www.canada.ca/en/revenue-agency/programs/about-canada-revenue-agency-cra/compliance/excessive-interest-financing-expenses-limitation-rules/supplemental-instructions-for-filing-eifel-rules.html). |
| Financing and opening bridge | A, B, C, D, F | Interest on opening debt begins near 7.1%. P10 rates are **7.1% / 7.3% / 8.2% / 7.9% / 7.3%**, screened −75 to +125 bp. The 9M2026 cash interest of $411 million annualizes near the opening rate. I refinance existing debt and apply 59.1486% to net investment, including repayments when investment is negative. Equity covers negative owner cash flows at `r`, without new shares. The filed $3.17 billion undrawn ABL capacity depends on eligible collateral and a springing coverage test. It is evidence of opening flexibility. B’s projected peak debt of $10.31 billion and the C/D funding draws require re-underwriting and owner support. The opening sweep screen is $406 million ±$175 million based on collections, capex and possible proceeds. [Cliffs September 2026 Form 10-Q, Notes 2 and 7 and MD&A Liquidity](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cliffs ABL Agreement, §7 and Schedule 1.1](https://www.sec.gov/Archives/edgar/data/764065/000076406524000206/clf-202493010xqex103.htm). |
| Terminal growth, excess option and recovery | All as applicable | Long-run nominal growth **2.50%**, screened **2.0%–3.2%**, uses the 2% longer-run inflation target and modest physical and mix growth in a mature market. The $16 million option is screened $0–16 million because expiry is close and there is no later mark. E’s 34% PP&E recovery is well below the approximately 67% threshold for common even if the other modeled recoveries are delivered. Claims and valuation date are specified in E’s schedule. [Federal Reserve, December 2026 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm), [Cliffs September 2026 Form 10-Q, Notes 7 and 12](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [International Steel Group, Form S-1/A, Bethlehem purchase and Investing Activities](https://www.sec.gov/Archives/edgar/data/1231868/000095015203009122/l91798csv1za.txt). |

## Research on the five largest valuation exposures

I recorded the evidence that would raise or lower each input in the [assumption test](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/02-model-key-assumptions.md) before opening the additional sources. The ranking uses the span between weighted endpoint values. The sixth-largest span was about $1.52 per share for refinancing cost.

**N1. Steel realization.** Cliffs’ FY2022/23 10-K comparison reports $1,360 and $1,171 of all-in realization and domestic HRC benchmarks of $1,011 and $906. The derived premiums are $349 and $265. FY2025 realization of $1,005 against $851 HRC implies $154, with the low-margin slab contract still in the mix. Nucor’s steel-mill segment reached $1,233 per ton in Q3 2026, versus $1,038 the prior-year quarter. The high observation supports price recovery, while the dispersion and one-year comparison show the risk in assuming that recovery persists. A’s P10 $1,300 corresponds to about $1,066 in valuation-date dollars at 2% annual inflation, within the observed range and above weak FY2025. I kept the curve. Published renewals support near-term price improvement, and no public contract establishes an equivalent decade-long spread. [Cleveland-Cliffs, FY2023 Form 10-K, Items 1 and 7, HRC and Steelmaking Results](https://www.sec.gov/Archives/edgar/data/764065/000076406524000038/clf-20231231.htm), [Cleveland-Cliffs, FY2025 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Nucor, Q3 2026 Results, Select Financial and Operational Data](https://investors.nucor.com/news/news-details/2026/Nucor-Reports-Results-for-the-Third-Quarter-of-2026/).

**N2. Variable conversion cost.** Alpha’s committed domestic metallurgical coal was $135.48 per ton for 2027 versus $135.98 for 2026. That is evidence of near-term stability in contracted domestic supply. Nucor’s scrap and substitute cost went from $391 to $421 per gross ton year over year. Cliffs specifies about 5–6 MMBtu of gas per integrated raw steel ton before finishing. September 2026 U.S. industrial gas at $4.18 per thousand cubic feet was near September 2025, while September 2022 reached $9.62. Using an approximate one MMBtu per thousand cubic feet, the latter price gap alone implies roughly $27–33 per raw ton at Cliffs’ consumption rate. The spread in energy and scrap supports a meaningful upper cost case. Stable coal contracts, internal ore and pellets, and cheaper gas support the lower side. Cliffs’ purchased-input mix and delivered prices remain uncertain, and the external benchmarks do not establish a shift in its long-run cost level. I kept the curve. [Alpha Metallurgical Resources, Q3 2026 Results, committed-and-priced table](https://www.sec.gov/Archives/edgar/data/1704715/000170471526000041/pressrelease9302026.htm), [Nucor, Q3 2026 Results, Steel Mills Segment Data](https://investors.nucor.com/news/news-details/2026/Nucor-Reports-Results-for-the-Third-Quarter-of-2026/), [EIA, U.S. Natural Gas Industrial Price, September 2022, 2025 and 2026](https://www.eia.gov/DNAV/NG/hist/n3035us3M.htm), [Cleveland-Cliffs, FY2025 Form 10-K, Item 1, raw material requirements](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm).

**N3. Finished shipments.** U.S. Steel restarted Granite City’s Blast Furnace B in March 2026 after beginning the process in December 2025. Brownfield capacity can return in months when customer demand and the operating conditions support it. That supports B’s physical pathway and illustrates the supply response competing for A and C volumes. Steel Dynamics’ Q3 2026 total steel shipments increased 5% to 3.78 million tons, while shipments to external buyers declined 2% to 3.11 million tons. The difference underscores the need for actual external awards. Cliffs’ FY2023 core already reached 16.43 million tons before Stelco. I retained 17 million in A and left the other endpoints in place. Firm partner offtake and demonstrable rival wins would move the endpoints, and the public evidence leaves those quantities unsettled. [U.S. Steel, Q3 2026 Condensed Consolidated Financial Statements, Idled Operations](https://www.ussteel.com/documents/40705/50318552/Q3%2B2026%2BCondensed%2BConsolidated%2BFinancial%2BStatements%2BvPosting.pdf/f4bd2c86-81d3-6c8d-a162-e121632b9cf7), [Steel Dynamics, September 2026 Form 10-Q, Item 2, Steel Operations Segment Shipments](https://www.sec.gov/Archives/edgar/data/1022671/000110465926118461/stld-20260930x10q.htm), [Cleveland-Cliffs, FY2023 Form 10-K, Item 7, Steelmaking Results](https://www.sec.gov/Archives/edgar/data/764065/000076406524000038/clf-20231231.htm).

**N4. Fixed site costs.** AK Steel estimated more than $40 million of annual savings after Ashland closed. Its later 10-K recorded a $69.3 million closure charge, including take-or-pay and employment obligations. This supports eventual savings with upfront cost and argues against assuming an immediate saving when idling. U.S. Steel’s Gary No. 14 reline had $350 million approved funding and an approximately 100-day planned outage, supporting a continuing allowance for outage and maintenance exposure. Cliffs’ six 2025 operating actions had limited effect on core flat-rolled output according to its proxy. The expected Ashland savings were management’s estimate, and disclosed consolidated figures do not isolate a permanent Cliffs site-cost reduction of the scale tested. I retained fixed costs and the separate exit cash schedule. [AK Steel, January 2019 Investor Presentation, slide 22](https://www.sec.gov/Archives/edgar/data/918160/000091816019000038/exhibit992toform8kinvest.htm), [AK Steel, FY2019 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/918160/000091816020000029/form10-k2019.htm), [U.S. Steel, Q2 2026 Earnings Presentation, p. 8](https://www.ussteel.com/documents/40705/29222408/Q2%2B2026%2BEarnings%2BPresentation%2BvPosting.pdf/87f926f1-4ee6-ff7e-bfb7-77f757a74349#page=8), [Cleveland-Cliffs, 2026 Proxy, 2025 EMPI Strategic Initiatives](https://www.sec.gov/Archives/edgar/data/764065/000076406526000054/clf-20260402.htm).

**N5. Downturn depth.** Steel Dynamics’ Q2 2020 realized price fell 14% with external tons down 10% year over year. Nucor’s FY2020 steel mills saw a milder annual 10% price decline and 3% external ton decline. Reliance reported FY2020 price and volume declines of 9.6% and 10.8%. Those periods and product mixes suggest a shallower case where contracts and mix cushion prices. Cliffs’ FY2023 steel realization fell $189 per ton even as shipments rose 1.7 million tons. That company-specific repricing and the research’s 28.9% peak-to-trough sectoral output contraction support allowing a simultaneous volume and price shock. I added a **1.0 percentage point** haircut to the $1,265 P2 reference, or **$12.65 per ton** in P4, with smaller adjacent-year effects. This gets A’s peak-to-trough revenue drop to 28.8%. On the final model before this change, weighted value was $8.87550. The change lowered it to $8.58807. A moved from $11.39 to $11.04, B from $24.44 to $24.09, C from $1.20 to $0.82, F from $8.24 to $7.87, and D’s unfloored value from −$4.01 to −$4.40. The probability assignments remain those of research. [Steel Dynamics, June 2020 Form 10-Q, Item 2, Steel Operations](https://www.sec.gov/Archives/edgar/data/1022671/000155837020010152/stld-20200630x10q.htm), [Nucor, FY2020 Form 10-K, Item 7, Net Sales](https://www.sec.gov/Archives/edgar/data/73309/000156459021009503/nue-10k_20201231.htm), [Reliance, FY2020 Form 10-K, Item 7, Results of Operations](https://www.sec.gov/Archives/edgar/data/861884/000155837021001836/rs-20201231x10k.htm), [Cleveland-Cliffs, FY2023 Form 10-K, Item 7, Steelmaking Results](https://www.sec.gov/Archives/edgar/data/764065/000076406524000038/clf-20231231.htm), [BLS, Iron and Steel Mills, nominal sectoral output](https://fred.stlouisfed.org/data/IPUEN33111T300000000).

## Persistence

P10 margins are judgments for the post-transition footprint at an ordinary point in a cycle. The ten-period revenue-weighted margins are 4.9%, 6.9%, 3.0%, 1.2% and 4.2% for A/B/C/D/F. They include the near-term book, the downturn and the cost of changing the footprint. The model assigns the ordinary-year margin uplift to documented modernization and the modeled cost or mix changes below. The completed asset productivity and achieved margins remain unproven. P10 investment rates are higher than recent cash-only history and reflect replacement spending on the surviving footprint. [Cliffs FY2025 Form 10-K, Item 7 and Note 2](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Cliffs September 2026 Form 10-Q, MD&A Steelmaking Results and Middletown](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [CLF Research, Moats table](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/01-research.md).

| ID | Last period and operating margin | What the margin rests on | Moat beyond it, from research | R | Benchmark or peer for R |
|---|---|---|---|---:|---|
| A | P10, Dec. 16, 2036, **5.8%** | $483 per ton before fixed site costs, furnace and energy upgrades, loss-making slab contract ended, ordinary loading and $1.13 billion capex | None qualifying at company scale. Program qualification has a finite commercial life and GOES is narrow. | 9.46% | None at `r` |
| B | P10, Dec. 16, 2036, **9.7%** | $534 per ton before fixed site costs, 20.5 million tons and lower fixed cost per ton, with $1.49 billion capex. Contract-heavy higher mix persists at ordinary load after qualification and commissioning. | None qualifying. Incremental product awards and throughput can be competed for at renewal. | 9.46% | None at `r` |
| C | P10, Dec. 16, 2036, **4.2%** | $442 per ton before fixed site costs, $1.48 billion less fixed cost than A after losing 4 million premium tons, with $837 million capex | None. The auto qualification advantage fails on displaced applications. | 9.46% | None at `r` |
| D | P10, Dec. 16, 2036, **2.3%** | $404 per ton before fixed site costs, import-linked U.S. realizations, Canadian recovery and a smaller footprint, with $957 million capex | None qualifying. Policy is shared across affected producers. | 9.46% | None at `r` |
| F | P10, Dec. 16, 2036, **4.8%** | $472 per ton before fixed site costs, lower electrical mix and modest Butler cost removal, with $1.11 billion capex | None qualifying. GOES scarcity loses value in this outcome and the surviving auto advantage is time-boxed. | 9.46% | None at `r` |

## Evidence

The two weighted values in each row correspond to the **lower** and **upper** input endpoints in that order.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | Steel realization, A/B/C/D/F | P10 $1,300/1,410/1,200/1,100/1,280. −$85 to +$70/t. | $1.17 / $18.57 | Higher durable extras or committed fixed-price terms raise it. Weak realizations across a cycle or shorter renewals lower it. | The observed historical mix and index differences span the assumed curve. [Cliffs FY2023 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/764065/000076406524000038/clf-20231231.htm), [Nucor Q3 2026 Results, Steel Mills data](https://investors.nucor.com/news/news-details/2026/Nucor-Reports-Results-for-the-Third-Quarter-of-2026/) | Kept. Public contract evidence runs out before the long-run horizon. |
| N2 | Variable cash cost, A/B/C/D/F | P10 $817/876/758/696/808 per ton. −$52 to +$62/t. | $16.05 / $1.81 | Higher delivered fuel, scrap or coal costs raise it. Achieved energy or yield savings and lower contracted inputs lower it. | Coal commitments are stable near term, with meaningful exposure to gas and ferrous inputs. [Alpha Q3 2026 Results, committed coal](https://www.sec.gov/Archives/edgar/data/1704715/000170471526000041/pressrelease9302026.htm), [EIA industrial gas series](https://www.eia.gov/DNAV/NG/hist/n3035us3M.htm), [Nucor Q3 2026 Results, scrap cost](https://investors.nucor.com/news/news-details/2026/Nucor-Reports-Results-for-the-Third-Quarter-of-2026/) | Kept. Integrated exposure and actual delivered costs remain uncertain. |
| N3 | Finished shipments, A/B/C/D/F | P10 17.00/20.50/13.00/16.00/16.75 million tons. −1.25 to +1.00 million. | $5.15 / $12.00 | Signed orders and commissioned capacity raise it. Rival awards and persistent lost plant load lower it. | Capacity can restart, and rising mill shipments can coincide with flat external volume. [U.S. Steel Q3 2026 Financial Statements, Idled Operations](https://www.ussteel.com/documents/40705/50318552/Q3%2B2026%2BCondensed%2BConsolidated%2BFinancial%2BStatements%2BvPosting.pdf/f4bd2c86-81d3-6c8d-a162-e121632b9cf7), [Steel Dynamics September 2026 Form 10-Q, Steel Operations](https://www.sec.gov/Archives/edgar/data/1022671/000110465926118461/stld-20260930x10q.htm) | Kept. The evidence supports the physical paths and leaves the order quantities unsettled. |
| N4 | Fixed site costs, A/B/C/D/F | P10 $5,265/6,045/3,785/4,655/5,235 million. −$350m to +$480m. | $11.38 / $5.59 | Longer outages, labor commitments and stranded costs raise it. Executed consolidation with durable savings lowers it. | Ashland expected recurring savings and incurred a meaningful closure bill. Gary illustrates capital and outage demands. [AK Steel January 2019 deck, slide 22](https://www.sec.gov/Archives/edgar/data/918160/000091816019000038/exhibit992toform8kinvest.htm), [AK Steel FY2019 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/918160/000091816020000029/form10-k2019.htm), [U.S. Steel Q2 2026 deck, p. 8](https://www.ussteel.com/documents/40705/29222408/Q2%2B2026%2BEarnings%2BPresentation%2BvPosting.pdf/87f926f1-4ee6-ff7e-bfb7-77f757a74349#page=8) | Kept. Closures support the modeled direction and company-wide savings remain uncertain. |
| N5 | Cycle price haircut, A/B/C/D/F | Starting 0, tested −2 to +4 points of the P2 reference. | $9.45 / $7.77 | Severe concurrent volume and price declines raise it. Demonstrated contract protection and milder realized prices at similar load losses lower it. | Producer histories support both sorts of declines. Cliffs’ own realized-price reset and the deeper sector episode support the combined stress. [Steel Dynamics June 2020 Form 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/1022671/000155837020010152/stld-20200630x10q.htm), [Nucor FY2020 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/73309/000156459021009503/nue-10k_20201231.htm), [Cliffs FY2023 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/764065/000076406524000038/clf-20231231.htm) | **+1 point**, or $12.65/t additional P4 haircut, puts A at a 28.8% total revenue decline. |

## Sensitivities

The discount sensitivities use 8.46% and 10.46%, with terminal `R` following `r`. Without new borrowing, post-valuation net borrowing is set to zero and opening principal is refinanced. The ratios sensitivity holds P7 operating margin, capex, D&A and working-capital ratios through P8–10. Values are floored at zero. In C, a lower discount rate puts more weight on substantial later owner contributions, and the offset from its small terminal cash flow is insufficient to reverse that effect.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $12.64 | $9.81 | $9.18 | $9.94 |
| B | $28.64 | $20.65 | $19.50 | $20.15 |
| C | $0.67 | $0.93 | $0.00 | $0.00 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| F | $8.87 | $7.09 | $6.37 | $6.85 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Renewal | 0.40 | $11.04 |
| B | Partner Expansion | 0.15 | $24.09 |
| C | Domestic Displacement | 0.20 | $0.82 |
| D | Trade Reset | 0.15 | $0.00 |
| E | Creditor Restructuring | 0.05 | $0.00 |
| F | Electrical Substitution | 0.05 | $7.87 |
| **Total** | **Probability-weighted value** | **1.00** | **$8.59** |