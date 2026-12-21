**Cleveland-Cliffs Inc. (NYSE CLF), December 16, 2026.** `r = 0.0484 + 0.0462 = 0.0946` exactly, using Treasury’s December 15 nominal 10-year par yield and Damodaran’s December 1 trailing-12-month adjusted-payout U.S. premium. `g = 2.00%`, diluted common shares **572.584966 million**, excess assets **$0**, and `L = 8,066 / 14,016 = 57.54851598%`. Figures are nominal USD millions, millions of short tons, and USD per short ton or common share where indicated. Sources were retrieved December 16, 2026. [U.S. Treasury, December 2026 daily curve, December 15 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?data=daily_treasury_yield_curve&page=20) · [Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Federal Reserve, December 9 FOMC statement, inflation objective](https://www.federalreserve.gov/newsevents/pressreleases/monetary20261209a.htm)

## 1. Outcome schedules

### Opening balance and first period

The September 30 filing gives $7,645 of carrying debt, $7,712 of principal, $19 of supplier financing classified as short-term debt, $5,966 of total book equity, and $77 of cash. I used the latest separately disclosed finance-lease balance of $402, including $67 current, as a September proxy. The finance-lease asset balance moved from $576 to $570 over those nine months. I removed the $16 carrying value of the MinnTac option from operating capital and assigned it no proceeds in the middle cases. The option expires January 31, 2027 and requires $500 to exercise. The $77 cash balance serves as the minimum operating balance. The share count uses the October 20 actual count of 570.584966 million plus 2 million of incremental dilution from the profitable September quarter. [Cliffs September 2026 10-Q, cover, balance sheet and Notes 2, 5, 7, 12 and 17](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm) · [Cliffs FY2025 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm)

P1 ends December 16, 2027. It includes the final 15 of 92 days of Q4 2026 and the first 350 of 365 days of 2027. The Q4 inputs are 4.10 million tons, $1,240 realized steel price, $5,720 revenue, $465 EBIT, $250 D&A and $215 gross capex. The $465 EBIT follows from the company’s $715 adjusted EBITDA outlook less $250 D&A as a stub approximation. I estimate $275 of full-quarter cash available before financing, using $270 common earnings plus $250 D&A less $215 capex and $30 other cash investment, with flat working capital. About $230 accrued through December 16 is assumed to repay the revolver before P1, giving opening financing principal of $7,903. The amount and timing of the paydown are judgments. The bridge assigns zero proceeds to prospective asset sales. [Cliffs Q3 2026 earnings release, Steelmaking Results and Outlook](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm) · [Cliffs September 2026 10-Q, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm)

P1 has 16.97 million tons at $1,287 realized and about $3.80 billion of normalized consolidated EBITDA before subtracting minority EBITDA. Q3 had 4.15 million tons at $1,177, while domestic HRC averaged $1,195. The forecast assumes higher contract realizations as OEM contracts reset, a lower blended benchmark than Q3 spot HRC, and higher production costs as loading and maintenance recover. It includes approximately $97 of sales-hedge losses and $38 of purchase-hedge losses for January through September. Those are prorated from the company’s September estimates of $130 and $51 for the following 12 months. The resulting EBITDA is below management’s conditional calendar-2027 outlook of more than $4 billion, which used signed contracts and prevailing price forecasts. [Cliffs Q3 2026 earnings release, Steelmaking Results and Outlook](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm) · [Cliffs September 2026 10-Q, Note 13 and Item 2 Market Overview](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm)

### How to read the schedules

Every period ends December 16, with all owner cash flow discounted at period end. Steel sales include Steelmaking’s external steel products and third-party feedstock sales. Other sales are the remaining businesses. Other investment includes legacy operating disbursements net of expense, grants and E’s partner contribution. Negative working-capital investment releases cash. Negative borrowing repays debt. The operating balance check is **$77 cash + NWC + plant and intangibles + other net operating assets = debt + book equity**, including $279 of minority equity. Rounding can move a displayed sum by $1–2 million. The scripts checked all 70 annual balances before rounding. [Decimal DCF script](C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T194729Z-d00a/workings/02-model-dcf.ps1) · [Full annual driver schedules](C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T194729Z-d00a/workings/02-model-annual-final.csv)

All survivors take a 2028–30 downturn, with P3 the trough. From P1 to P3, HRC falls 27–32%, Cliffs shipments fall 12–17%, and revenue falls 27–33%. The midpoint decline in A is 27.3% HRC, 14.9% shipments and 28.9% revenue. OEM resets lag the spot decline, while idle capacity and committed maintenance keep costs from falling as fast as revenue. P4 restores throughput before margins recover. P8–P10 include a growing charge for the ordinary cost of weaker utilization so the terminal margin reflects a full-cycle estimate. [Research cycles, FY financials and operating-margin history](C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T194729Z-d00a/01-research.md) · [USITC, Hot-Rolled Steel Flat Products, section on pricing and contracts, pp. 79–80](https://www.usitc.gov/publications/701_731/pub5380.pdf#page=92)

### A — Domestic Replacement

Regional EAF additions limit the price premium. The benchmark recovers from $825 at P3 to $942 at P5 and $1,035 at P10. Shipment recovery and upgraded mills improve fixed-cost absorption in P4–P7. Competition and the full-cycle utilization allowance settle EBIT at 3.37%. **Value $1.13 per share**, with $49 of explicit-period PV and $596 of terminal PV.

| P | Tons | ASP | Steel / other sales | EBIT / margin % | Interest / tax | Common NI | D&A / capex | ΔWC / other | Net borrowing | Owner CF / PV | NWC | Plant + intang. | Other net | Debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.97 | 1287 | 23340 / 665 | 2709 / 11.29 | 545 / 289 | 1830 | 1087 / 802 | 313 / 24 | 30 | 1808 / 1652 | 3618 | 9913 | 523 | 7933 / 6198 |
| 2 | 16.30 | 1144 | 19900 / 620 | 235 / 1.15 | 555 / 0 | -366 | 1088 / 1050 | -113 / -150 | -173 | -238 / -199 | 3505 | 9875 | 374 | 7760 / 6070 |
| 3 | 14.45 | 1067 | 16512 / 555 | -858 / -5.03 | 551 / 0 | -1456 | 1090 / 1070 | -359 / -195 | -330 | -1212 / -924 | 3146 | 9855 | 179 | 7430 / 5827 |
| 4 | 15.55 | 1078 | 18042 / 610 | -593 / -3.18 | 528 / 0 | -1168 | 1092 / 845 | 130 / -143 | -149 | -1058 / -737 | 3276 | 9608 | 36 | 7280 / 5717 |
| 5 | 16.50 | 1116 | 19838 / 655 | 245 / 1.19 | 510 / 0 | -314 | 1089 / 845 | 50 / 20 | -100 | -239 / -152 | 3325 | 9364 | 56 | 7180 / 5642 |
| 6 | 16.62 | 1129 | 20218 / 665 | 338 / 1.62 | 503 / 0 | -214 | 1086 / 860 | 55 / 20 | -87 | -150 / -87 | 3380 | 9137 | 76 | 7093 / 5578 |
| 7 | 17.05 | 1177 | 21622 / 680 | 1122 / 5.03 | 489 / 73 | 508 | 1084 / 875 | 143 / 20 | -27 | 528 / 280 | 3523 | 8928 | 96 | 7066 / 5558 |
| 8 | 17.10 | 1175 | 21607 / 690 | 828 / 3.71 | 488 / 40 | 249 | 1082 / 1025 | 22 / 20 | -9 | 256 / 124 | 3544 | 8872 | 116 | 7057 / 5552 |
| 9 | 17.13 | 1175 | 21652 / 700 | 671 / 3.00 | 487 / 21 | 110 | 966 / 992 | 32 / 20 | 45 | 77 / 34 | 3576 | 8898 | 136 | 7102 / 5585 |
| 10 | 17.25 | 1195 | 22158 / 715 | 771 / 3.37 | 490 / 33 | 195 | 959 / 991 | 68 / 20 | 70 | 144 / 58 | 3645 | 8931 | 156 | 7172 / 5636 |

### B — Import Parity

Broader import access compounds the downturn in P2–P4. HRC recovers only to $845 at P5 and $897 at P10. Retiring high-cost production and concentrating remaining sales in better grades restore positive EBIT late in the forecast. The 8.3% mature financing cost consumes the resulting cash earnings. **Value $0.00 per share**, with an unfloored value of **−$10.38**.

| P | Tons | ASP | Steel / other sales | EBIT / margin % | Interest / tax | Common NI | D&A / capex | ΔWC / other | Net borrowing | Owner CF / PV | NWC | Plant + intang. | Other net | Debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.97 | 1287 | 23340 / 665 | 2709 / 11.29 | 545 / 289 | 1830 | 1087 / 797 | 313 / 24 | 27 | 1810 / 1654 | 3618 | 9908 | 523 | 7930 / 6196 |
| 2 | 15.90 | 1108 | 18801 / 605 | -219 / -1.13 | 603 / 0 | -867 | 1087 / 1035 | -253 / -143 | -258 | -677 / -565 | 3365 | 9855 | 381 | 7672 / 6006 |
| 3 | 14.20 | 1022 | 15547 / 530 | -1247 / -7.76 | 667 / 0 | -1961 | 1089 / 960 | -350 / -130 | -351 | -1703 / -1298 | 3015 | 9726 | 251 | 7322 / 5747 |
| 4 | 14.95 | 1005 | 16194 / 590 | -1122 / -6.69 | 644 / 0 | -1814 | 1089 / 750 | -6 / -78 | -243 | -1635 / -1139 | 3009 | 9387 | 173 | 7078 / 5568 |
| 5 | 15.25 | 1013 | 16697 / 630 | -519 / -2.99 | 609 / 0 | -1176 | 1084 / 730 | -133 / 40 | -257 | -986 / -628 | 2876 | 9033 | 213 | 6821 / 5378 |
| 6 | 15.05 | 1018 | 16580 / 640 | -377 / -2.19 | 580 / 0 | -1007 | 1079 / 740 | -38 / 25 | -202 | -858 / -499 | 2838 | 8695 | 238 | 6619 / 5229 |
| 7 | 15.05 | 1032 | 16807 / 645 | -101 / -0.58 | 556 / 0 | -707 | 1073 / 755 | 3 / 20 | -170 | -582 / -309 | 2841 | 8376 | 258 | 6449 / 5103 |
| 8 | 14.98 | 1039 | 16860 / 660 | -18 / -0.10 | 535 / 0 | -605 | 1069 / 974 | -15 / 20 | -51 | -567 / -275 | 2826 | 8282 | 278 | 6398 / 5065 |
| 9 | 14.95 | 1047 | 16968 / 665 | 96 / 0.55 | 531 / 0 | -487 | 952 / 941 | 6 / 20 | 9 | -494 / -219 | 2832 | 8271 | 298 | 6407 / 5072 |
| 10 | 15.00 | 1059 | 17221 / 680 | 140 / 0.78 | 532 / 0 | -445 | 944 / 944 | 32 / 20 | 30 | -467 / -189 | 2864 | 8271 | 318 | 6437 / 5094 |

### C — Constrained Supply

High-cost delivered supply sets the price after the downturn. HRC rises to $1,180 in P5 and $1,280 in P10. Good loading and stronger prices outweigh higher metallics, wages and brownfield spending. P10 EBIT of 11.57% relies on that scarcity persisting after announced furnaces ramp. **Value $29.50 per share**, with $7,218 of explicit-period PV and $9,673 of terminal PV.

| P | Tons | ASP | Steel / other sales | EBIT / margin % | Interest / tax | Common NI | D&A / capex | ΔWC / other | Net borrowing | Owner CF / PV | NWC | Plant + intang. | Other net | Debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.97 | 1287 | 23340 / 665 | 2709 / 11.29 | 545 / 289 | 1830 | 1087 / 845 | 313 / 24 | 55 | 1790 / 1635 | 3618 | 9956 | 523 | 7958 / 6216 |
| 2 | 16.90 | 1263 | 22737 / 650 | 1811 / 7.74 | 557 / 324 | 884 | 1089 / 1135 | 190 / -150 | 50 | 847 / 707 | 3808 | 10002 | 374 | 8008 / 6253 |
| 3 | 14.90 | 1063 | 16962 / 565 | -1097 / -6.26 | 569 / 0 | -1712 | 1093 / 1160 | -540 / -195 | -384 | -1428 / -1089 | 3268 | 10069 | 179 | 7624 / 5970 |
| 4 | 16.25 | 1192 | 20778 / 635 | 662 / 3.09 | 526 / 16 | 72 | 1097 / 970 | 336 / -146 | 36 | 46 / 32 | 3604 | 9942 | 33 | 7660 / 5997 |
| 5 | 17.25 | 1338 | 24589 / 685 | 3109 / 12.30 | 513 / 489 | 2057 | 1097 / 1055 | 175 / 23 | 90 | 1991 / 1267 | 3780 | 9900 | 56 | 7750 / 6063 |
| 6 | 17.50 | 1351 | 25181 / 695 | 3142 / 12.14 | 511 / 679 | 1902 | 1099 / 1080 | 99 / 23 | 59 | 1858 / 1080 | 3879 | 9880 | 79 | 7809 / 6106 |
| 7 | 17.80 | 1384 | 26213 / 710 | 3442 / 12.78 | 515 / 756 | 2120 | 1102 / 1095 | 141 / 23 | 91 | 2053 / 1091 | 4020 | 9874 | 102 | 7899 / 6173 |
| 8 | 17.92 | 1401 | 26724 / 720 | 3352 / 12.21 | 521 / 731 | 2048 | 1105 / 1201 | 86 / 23 | 118 | 1961 / 952 | 4105 | 9970 | 125 | 8017 / 6260 |
| 9 | 17.99 | 1418 | 27168 / 730 | 3369 / 12.08 | 529 / 733 | 2054 | 992 / 1293 | 78 / 23 | 231 | 1884 / 835 | 4183 | 10271 | 148 | 8249 / 6431 |
| 10 | 18.00 | 1434 | 27510 / 745 | 3270 / 11.57 | 544 / 704 | 1968 | 992 / 1417 | 65 / 23 | 296 | 1750 / 709 | 4248 | 10696 | 171 | 8544 / 6649 |

### D — Qualification Erodes

The HRC benchmark follows A. The model’s auto shipment share falls from 29% in P1 to 22% in P5 and 14% in P10 as new platforms qualify other mills. This weakens mix and loading despite the general price recovery. Closure costs peak in P4–P6. The retained mills approach breakeven EBIT after rationalization. **Value $0.00 per share**, with an unfloored value of **−$9.93**.

| P | Tons | ASP | Steel / other sales | EBIT / margin % | Interest / tax | Common NI | D&A / capex | ΔWC / other | Net borrowing | Owner CF / PV | NWC | Plant + intang. | Other net | Debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.97 | 1287 | 23340 / 665 | 2709 / 11.29 | 545 / 289 | 1830 | 1087 / 802 | 313 / 24 | 30 | 1808 / 1652 | 3618 | 9913 | 523 | 7933 / 6198 |
| 2 | 16.15 | 1137 | 19610 / 615 | 36 / 0.18 | 587 / 0 | -597 | 1088 / 975 | -139 / -148 | -230 | -428 / -357 | 3479 | 9800 | 376 | 7703 / 6028 |
| 3 | 14.15 | 1050 | 15890 / 535 | -1210 / -7.37 | 616 / 0 | -1873 | 1088 / 1000 | -403 / -140 | -363 | -1606 / -1224 | 3076 | 9712 | 236 | 7340 / 5761 |
| 4 | 14.60 | 1056 | 16570 / 580 | -880 / -5.13 | 602 / 0 | -1529 | 1089 / 785 | -34 / -48 | -222 | -1366 / -951 | 3042 | 9408 | 188 | 7118 / 5597 |
| 5 | 14.40 | 1083 | 16832 / 610 | -390 / -2.24 | 584 / 0 | -1022 | 1085 / 750 | -163 / 125 | -214 | -864 / -550 | 2878 | 9074 | 313 | 6904 / 5439 |
| 6 | 14.05 | 1086 | 16455 / 600 | -298 / -1.75 | 566 / 0 | -913 | 1080 / 735 | -80 / 115 | -178 | -782 / -455 | 2798 | 8729 | 428 | 6726 / 5307 |
| 7 | 13.75 | 1121 | 16609 / 595 | 194 / 1.13 | 545 / 0 | -402 | 1074 / 725 | -39 / 95 | -169 | -277 / -147 | 2759 | 8380 | 523 | 6557 / 5183 |
| 8 | 13.48 | 1114 | 16201 / 605 | -44 / -0.26 | 531 / 0 | -627 | 1069 / 974 | -54 / 75 | -42 | -596 / -289 | 2705 | 8286 | 598 | 6515 / 5152 |
| 9 | 13.28 | 1116 | 15986 / 615 | -48 / -0.29 | 528 / 0 | -628 | 952 / 941 | -34 / 45 | 0 | -628 / -278 | 2672 | 8275 | 643 | 6515 / 5152 |
| 10 | 13.30 | 1134 | 16263 / 625 | 60 / 0.35 | 528 / 0 | -521 | 944 / 944 | 27 / 29 | 32 | -545 / -221 | 2698 | 8275 | 672 | 6547 / 5176 |

### E — Commercial Alliance

A signed, funded offtake agreement at A’s HRC benchmark raises qualified mill volumes after P3. Cliffs books its own delivered sales and receives $250 in modeled project reimbursements in P2–P5. The partner’s actual terms remain undisclosed. P5–P7 gains reflect qualification and better loading. By P10 growth has slowed to 1.86% and EBIT to 7.95%. **Value $15.00 per share**, with $3,299 of explicit-period PV and $5,289 of terminal PV. [POSCO September 30, 2026 Form 6-K, accession 0001193125-26-408211](https://www.sec.gov/Archives/edgar/data/889132/000119312526408211/0001193125-26-408211-index.htm) · [Cliffs September 2026 10-Q, Item 2, POSCO memorandum](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm)

| P | Tons | ASP | Steel / other sales | EBIT / margin % | Interest / tax | Common NI | D&A / capex | ΔWC / other | Net borrowing | Owner CF / PV | NWC | Plant + intang. | Other net | Debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.97 | 1287 | 23340 / 665 | 2709 / 11.29 | 545 / 289 | 1830 | 1087 / 826 | 313 / 24 | 44 | 1798 / 1642 | 3618 | 9937 | 523 | 7947 / 6208 |
| 2 | 16.55 | 1147 | 20240 / 622 | 266 / 1.27 | 564 / 0 | -344 | 1088 / 1090 | -55 / -205 | -148 | -235 / -196 | 3563 | 9938 | 319 | 7798 / 6099 |
| 3 | 14.65 | 1076 | 16858 / 575 | -683 / -3.92 | 554 / 0 | -1283 | 1091 / 1150 | -374 / -280 | -342 | -1031 / -786 | 3189 | 9997 | 39 | 7456 / 5846 |
| 4 | 16.30 | 1106 | 19362 / 665 | 96 / 0.48 | 522 / 0 | -474 | 1096 / 965 | 241 / -208 | -56 | -433 / -301 | 3430 | 9867 | -169 | 7400 / 5805 |
| 5 | 17.40 | 1152 | 21539 / 695 | 1195 / 5.37 | 511 / 79 | 556 | 1096 / 925 | 72 / -16 | -66 | 604 / 385 | 3503 | 9696 | -185 | 7335 / 5756 |
| 6 | 17.95 | 1166 | 22485 / 710 | 1539 / 6.64 | 499 / 131 | 860 | 1094 / 925 | 121 / 22 | -15 | 872 / 507 | 3623 | 9527 | -163 | 7319 / 5745 |
| 7 | 18.45 | 1210 | 23928 / 730 | 2304 / 9.34 | 498 / 466 | 1289 | 1093 / 905 | 153 / 22 | -8 | 1295 / 688 | 3776 | 9338 | -141 | 7311 / 5739 |
| 8 | 18.72 | 1211 | 24313 / 750 | 2122 / 8.47 | 497 / 420 | 1154 | 1092 / 1103 | 78 / 22 | 64 | 1107 / 537 | 3854 | 9349 | -119 | 7375 / 5786 |
| 9 | 18.89 | 1214 | 24616 / 765 | 2042 / 8.04 | 502 / 398 | 1090 | 977 / 1134 | 67 / 22 | 142 | 986 / 437 | 3921 | 9506 | -97 | 7517 / 5891 |
| 10 | 19.00 | 1230 | 25073 / 780 | 2056 / 7.95 | 511 / 399 | 1092 | 973 / 1203 | 71 / 22 | 186 | 955 / 387 | 3992 | 9736 | -75 | 7703 / 6028 |

### F — Creditor Restructuring

The ABL renewal fails around the P3 trough, with declining eligible collateral and higher cash use. The modeled estate has $85 cash, $1,200 collected receivables, $1,900 realizable inventory, $4,000 recoverable plant, mineral and operating value, and $200 other recoveries. The $7,385 total faces $8,700 of funded and secured financing claims, $620 of priority and administrative claims, and $740 of other allowed claims. The waterfall pays secured claims from applicable collateral and leaves insufficient value to satisfy the remaining claims. The $2,675 shortfall at P3 is **−$3.56 per current share** discounted to the valuation date. Common recovery is **$0.00**. These are stress marks, based on the filed asset mix, debt terms and Bethlehem’s transfer of operating mills out of its Chapter 11 estate. The marks are estimates of realizable proceeds. [Cliffs September 2026 10-Q, balance sheet, Note 7 and guarantor disclosures](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm) · [Bethlehem Steel December 2003 Form 8-K exhibit, sale and pro forma liquidation, notes a–c](https://www.sec.gov/Archives/edgar/data/11860/000090951803000984/mv12-19ex99_1.txt)

### G — Canadian Curtailment

A Canadian primary capacity withdrawal takes modeled Canadian shipment share from 16% in P1 to 8% by P5. The first years bear a larger Canada price discount, lower throughput and separation obligations. The remaining U.S. portfolio keeps A’s benchmark while the lower cost base restores margin through P7. The higher mature group margin than A depends on removing the marginal Canadian costs and keeping the better U.S. mix. **Value $3.89 per share**, with −$32 of explicit-period PV and $2,259 of terminal PV. [Cliffs Q3 2026 earnings release, Stelco and galvanizing disclosures](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm) · [Cliffs September 2026 10-Q, Notes 7 and 12, Canadian facility and employee-benefit commitments](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm)

| P | Tons | ASP | Steel / other sales | EBIT / margin % | Interest / tax | Common NI | D&A / capex | ΔWC / other | Net borrowing | Owner CF / PV | NWC | Plant + intang. | Other net | Debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.97 | 1287 | 23340 / 665 | 2709 / 11.29 | 545 / 289 | 1830 | 1087 / 802 | 313 / 24 | 30 | 1808 / 1652 | 3618 | 9913 | 523 | 7933 / 6198 |
| 2 | 15.95 | 1137 | 19328 / 605 | -65 / -0.33 | 595 / 0 | -706 | 1088 / 940 | -178 / -53 | -218 | -545 / -455 | 3439 | 9765 | 471 | 7715 / 6037 |
| 3 | 14.10 | 1062 | 15920 / 545 | -1128 / -6.85 | 625 / 0 | -1799 | 1087 / 950 | -368 / -80 | -337 | -1551 / -1182 | 3071 | 9628 | 391 | 7378 / 5789 |
| 4 | 14.25 | 1069 | 16359 / 580 | -770 / -4.54 | 612 / 0 | -1430 | 1087 / 750 | -83 / -58 | -275 | -1227 / -855 | 2988 | 9291 | 333 | 7103 / 5586 |
| 5 | 14.80 | 1107 | 17577 / 615 | 187 / 1.03 | 575 / 0 | -437 | 1082 / 755 | -54 / 70 | -179 | -304 / -194 | 2933 | 8965 | 403 | 6924 / 5454 |
| 6 | 14.80 | 1120 | 17789 / 635 | 517 / 2.81 | 554 / 0 | -86 | 1077 / 770 | -4 / 52 | -149 | 24 / 14 | 2930 | 8658 | 455 | 6776 / 5344 |
| 7 | 14.90 | 1167 | 18622 / 650 | 1244 / 6.45 | 535 / 74 | 584 | 1073 / 790 | 51 / 40 | -110 | 665 / 353 | 2981 | 8375 | 495 | 6665 / 5263 |
| 8 | 14.95 | 1168 | 18715 / 660 | 1094 / 5.65 | 527 / 59 | 457 | 1069 / 1031 | 22 / 36 | 12 | 448 / 217 | 3003 | 8338 | 531 | 6677 / 5272 |
| 9 | 14.98 | 1178 | 18920 / 675 | 1178 / 6.01 | 527 / 68 | 530 | 953 / 1034 | 29 / 34 | 83 | 469 / 208 | 3031 | 8419 | 565 | 6760 / 5333 |
| 10 | 15.00 | 1198 | 19263 / 690 | 1267 / 6.35 | 534 / 76 | 604 | 947 / 1071 | 41 / 34 | 115 | 519 / 210 | 3073 | 8543 | 599 | 6874 / 5417 |

### H — Domestic Surplus

Import barriers persist. A large domestic project ramps and keeps HRC at $903 in P5 and $941 in P10 as mills compete for merchant tons. Cliffs holds some qualified auto business and cuts marginal capacity. The savings and later modest price recovery support 0.78% mature EBIT. **Value $0.00 per share**, with an unfloored value of **−$7.58**. [Research, Domestic Surplus and the proposed Mesabi capacity](C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T194729Z-d00a/01-research.md)

| P | Tons | ASP | Steel / other sales | EBIT / margin % | Interest / tax | Common NI | D&A / capex | ΔWC / other | Net borrowing | Owner CF / PV | NWC | Plant + intang. | Other net | Debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.97 | 1287 | 23340 / 665 | 2709 / 11.29 | 545 / 289 | 1830 | 1087 / 802 | 313 / 24 | 30 | 1808 / 1652 | 3618 | 9913 | 523 | 7933 / 6198 |
| 2 | 16.20 | 1146 | 19808 / 615 | 286 / 1.40 | 571 / 0 | -331 | 1088 / 1000 | -138 / -150 | -216 | -172 / -144 | 3480 | 9825 | 374 | 7717 / 6039 |
| 3 | 14.40 | 1062 | 16366 / 545 | -873 / -5.16 | 586 / 0 | -1506 | 1088 / 980 | -362 / -192 | -381 | -1225 / -934 | 3118 | 9717 | 182 | 7336 / 5758 |
| 4 | 15.10 | 1055 | 17174 / 600 | -813 / -4.57 | 565 / 0 | -1425 | 1089 / 790 | 28 / -135 | -233 | -1253 / -873 | 3146 | 9418 | 47 | 7103 / 5586 |
| 5 | 15.80 | 1067 | 18192 / 640 | -120 / -0.64 | 554 / 0 | -722 | 1085 / 785 | -62 / 80 | -162 | -603 / -384 | 3085 | 9118 | 127 | 6941 / 5466 |
| 6 | 15.75 | 1061 | 18054 / 650 | -114 / -0.61 | 541 / 0 | -704 | 1081 / 790 | -24 / 70 | -141 | -601 / -349 | 3061 | 8827 | 197 | 6800 / 5362 |
| 7 | 15.55 | 1068 | 17951 / 655 | -6 / -0.03 | 530 / 0 | -587 | 1077 / 795 | -32 / 60 | -146 | -479 / -255 | 3029 | 8546 | 257 | 6654 / 5255 |
| 8 | 15.38 | 1070 | 17795 / 660 | -60 / -0.33 | 519 / 0 | -631 | 1073 / 976 | -35 / 45 | -50 | -594 / -288 | 2994 | 8449 | 302 | 6605 / 5223 |
| 9 | 15.28 | 1078 | 17816 / 675 | 49 / 0.27 | 515 / 0 | -518 | 956 / 944 | -7 / 30 | 7 | -523 / -232 | 2987 | 8438 | 332 | 6611 / 5223 |
| 10 | 15.30 | 1093 | 18077 / 690 | 146 / 0.78 | 516 / 0 | -423 | 948 / 948 | 26 / 25 | 30 | -445 / -180 | 3014 | 8438 | 357 | 6641 / 5245 |

In H, P8 closing book equity is **5,255** in the underlying roll-forward. In B, D and H, the operating assets still have positive modeled value before financing, approximately $989, $1,169 and $2,067 respectively. Their common cash flows remain negative at maturity under the assumed debt load. Continuing on those terms would require ongoing support or a change in financing. The model applies the requested signed owner cash flows and equity floor. F values an actual restructuring during the first downturn. 

### Size and terminal-year schedules

All P5 and P10 revenues are within 7% of their researched middle cases. The largest difference is B’s 6.23% higher P10 revenue, chiefly from its $1,059 realized mix price against research’s $990 at the same 15 million tons. C’s higher realized grade and regional mix price accounts for its 5.51% P10 gap at the same 18 million tons. The other differences primarily reflect realized mix and third-party feedstock revenue. The researched U.S. and Canadian finished-steel market sizes and share paths are retained. All P10 growth rates are within two points of `g`, so each forecast uses ten periods. [Research, Size and Outcomes tables](C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T194729Z-d00a/01-research.md)

| ID | P5 sales | Gap vs research | P10 sales | Gap vs research | P10 YoY growth |
|---|---:|---:|---:|---:|---:|
| A | 20,493 | +0.06% | 22,873 | +3.79% | 2.33% |
| B | 17,327 | +3.80% | 17,901 | +6.23% | 1.52% |
| C | 25,274 | +1.62% | 28,255 | +5.51% | 1.28% |
| D | 17,442 | −0.06% | 16,888 | +2.78% | 1.73% |
| E | 22,234 | −0.22% | 25,853 | +3.58% | 1.86% |
| G | 18,192 | −0.47% | 19,953 | +3.92% | 1.83% |
| H | 18,832 | +1.30% | 18,767 | +3.01% | 1.49% |

Terminal-year operations retain P10’s margin and grow at 2%. Opening debt earns interest at the case’s mature financing rate. New capital earns `R = r = 9.46%`, so **21.14% of terminal NOPAT** is reinvested. Historical ROIC on book debt, finance leases and total equity, with reported EBIT taxed at 25.7%, was **11.52% in 2022**, **4.08% in 2023**, **−4.40% in 2024** and **−8.29% in 2025**. The 2022 denominator uses closing capital. Later years use average beginning and ending capital. The comparison spans a strong price year, normalization and the post-Stelco downturn. [Cliffs FY2022 10-K, financial statements and Note 12](https://www.sec.gov/Archives/edgar/data/764065/000076406523000032/clf-20221231.htm) · [Cliffs FY2023 10-K, balance sheets and Note 12](https://www.sec.gov/Archives/edgar/data/764065/000076406524000038/clf-20231231.htm) · [Cliffs FY2025 10-K, financial statements and Note 12](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm)

| ID | Revenue | EBIT | NOPAT | Interest | Cash tax | Common NI | Net investment | Net borrowing | Owner CF | Terminal value | PV of terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 23,331 | 787 | 585 | 495 | 75 | 162 | 124 | 71 | 110 | 1,471 | 596 |
| B | 18,259 | 143 | 106 | 534 | 0 | −446 | 22 | 13 | −456 | −6,108 | −2,474 |
| C | 28,820 | 3,335 | 2,478 | 564 | 712 | 2,004 | 524 | 301 | 1,782 | 23,885 | 9,673 |
| D | 17,225 | 61 | 45 | 530 | 0 | −524 | 10 | 6 | −528 | −7,078 | −2,867 |
| E | 26,370 | 2,097 | 1,558 | 524 | 404 | 1,114 | 329 | 190 | 974 | 13,059 | 5,289 |
| G | 20,352 | 1,293 | 961 | 543 | 193 | 502 | 203 | 117 | 416 | 5,578 | 2,259 |
| H | 19,142 | 149 | 111 | 518 | 0 | −424 | 23 | 13 | −434 | −5,812 | −2,354 |

## 2. Material assumptions

**Revenue and costs.** The steel build uses separate U.S. automotive, U.S. other and Canadian tons. Ordinary grade and coating extras sit above HRC, with a further auto differential and lagged annual resets. Canada takes a $75/ton ordinary discount, widened to $115 in G during P2–P4. The separate third-party pellet, HBI, scrap and coke lines use volume proxies calibrated to reported external sales, plus a byproduct residual. The filing does not give separate realized prices or volumes for those lines. Other Businesses uses volume and contract-value proxies for tooling/stamping, tubular and European distribution, with a 5.2% ordinary margin and a 3.5% downturn margin. The three businesses share a volume index because disclosure only establishes their combined sales and earnings. Intersegment transfers are eliminated. [Cliffs FY2025 10-K, Items 1–2 and Notes 3 and 5](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm) · [Cliffs September 2026 10-Q, Notes 3 and 4](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm)

The steel cost build weights blast-furnace and EAF input routes, with the blast-furnace share near 91% initially. It adds variable conversion, flat mill costs, separate feedstock production costs, and overhead that includes SBC. Q3 reported $4,762 of Steelmaking cash COGS on 4.15 million tons and $5,447 of net segment sales. That aggregate anchors an extra **$224/ton of conversion cost in the FY2027 component** for finishing, labor, maintenance, freight and other expenditures that the public disclosures do not itemize. The amount falls to $108 in A by P10, $142 in C, and $55–$72 in the smaller-footprint cases. That productivity and footprint improvement remains a material judgment. The model separately charges a cycle allowance rising to $275 by P10. SBC starts at $62 annually and stays in expense. The FY2025 filing reported $57. [Cliffs Q3 2026 release, Steelmaking Segment Results](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm) · [Cliffs FY2025 10-K, stock compensation note](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm) · [U.S. Steel FY2023 Q4 deck, slide 33, BF cost structure](https://www.sec.gov/Archives/edgar/data/1163302/000116330224000006/ex99p2erpres240201.htm)

**Reinvestment.** Gross capex includes comparable additions financed by leases or sellers. FY2025, FY2024 and FY2023 gross additions were $680, $817 and $785, versus $561, $695 and $646 of cash capex including deposits. September 2026 year-to-date gross additions were $523. The P2–P3 bulge covers furnace, reliability and funded modernization spending. The model receives $575 of grant cash over P2–P4 for the $1 billion Middletown project with a $500 million award and the $200 million Butler project with a $75 million award. Project draw timing is a judgment. Physical depreciation starts around $965 annually, including depletion, plus $126 of intangible amortization until the opening balance runs down. Receivables use 39 sales days, stock uses 94 production cost days plus up to six in the trough, and payables use 46 cost days. Other operating accruals are about 6.4% of sales. [Cliffs FY2025 10-K, Note 2 capex reconciliation](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm) · [Cliffs September 2026 10-Q, Notes 2, 5 and 6](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm) · [DOE, Middletown award, August 21, 2026](https://www.energy.gov/articles/energy-department-announces-500-million-award-revitalize-american-steelmaking) · [Cliffs, Butler Works expansion, October 5, 2026](https://www.clevelandcliffs.com/news/news-releases/detail/704/cleveland-cliffs-to-host-u-s-secretary-of-energy-chris)

**Funding and liabilities.** Financial debt includes the general-purpose ABL, notes, finance leases and supplier financing that extends terms. Ordinary trade payables, operating leases, pension and OPEB, environmental retirement obligations and the Stelco employee trust remain operating. Pension non-service credit is excluded from normalized income. Legacy cash contributions and closure requirements are charged through other reinvestment. The model retains the consolidated SunCoke operating assets and deducts minority income, starting near $44 annually, from common earnings. Owners receive or fund the signed cash flow with constant diluted shares. Interest is on opening debt and the cases roll maturing principal. Net borrowing equals `L × (capex − D&A + ΔWC + other investment)`. Annual net repayment can coexist with refinancing gross maturities. The filed September ABL availability was $3,169, the springing fixed-charge covenant was 1.0×, and the current facility matures in June 2028. The model gives stronger paths 6.6–6.9% mature funding, and weaker paths 7.8–8.3%. A collateral-base renewal during the trough is a material assumption. [Cliffs September 2026 10-Q, Notes 2, 7–9, 12 and 16](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm) · [Cliffs FY2025 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm)

**Tax.** The normalized U.S. rate is 25.7% including state tax and the Ontario assumption is 26.5%. Historical effective rates include 25% in 2023 and approximately 29% benefit in 2025. Net tax cash refunds were $111, $30 and $16 in FY2023–25, and about $1 in the first nine months of 2026. The FY2025 filing shows $4,827 of gross domestic losses including state balances, $1,673 foreign, substantial foreign valuation allowances and U.S. interest limitation carryforwards. I use $1,050 of taxable income as an opening usable U.S. loss proxy, with use limited to 65% of modeled positive U.S. pretax earnings and partial loss replenishment during the downturn. The terminal year assumes ordinary cash taxes and assigns zero standalone value to credits, deferred tax assets and unused interest deductions. The filing does not resolve jurisdiction-specific cash use. [Cliffs FY2025 10-K, Note 11 tax reconciliation, cash payments, carryforwards and allowances](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm) · [Cliffs September 2026 10-Q, Note 2 cash payments](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm) · [Canada Revenue Agency, general federal and Ontario corporation rates](https://www.canada.ca/en/revenue-agency/services/tax/businesses/topics/corporations/tax-rates.html)

Here the ranges are judgments drawn from the operating and source evidence above, the research price mechanisms, and the new evidence below. Endpoints were run one at a time. The weighted endpoints use the named input’s low and high figures respectively.

| Input | Final figure and tested range | Outcomes | Weighted value at endpoints |
|---|---|---|---:|
| Domestic HRC shift | $0, −$65 to +$75 per ton around the path | A, D, E, G | $2.99 / $12.24 |
| Import-parity HRC shift | $0, −$70 to +$65 per ton | B | $4.34 / $4.98 |
| Scarcity HRC shift | $0, −$90 to +$100 per ton | C | $2.51 / $6.36 |
| Domestic-surplus HRC shift | $0, −$75 to +$70 per ton | H | $4.34 / $4.69 |
| Integrated material cost | $360, $320–385 per ton | Survivors | $12.40 / $2.56 |
| Variable conversion base | $268, $243–303 per ton, before the reported-cost reconciliation | Survivors | $8.89 / $2.10 |
| Conversion savings | 1.00× scheduled savings, 0.86–1.14× | Survivors | $3.28 / $6.32 |
| Fixed steel conversion | $2,940, $2,650–3,250 before inflation and site changes | Survivors | $7.49 / $2.90 |
| Qualified shipment differential | $235, $195–280 per auto ton | Survivors | $3.26 / $6.49 |
| Recovered shipment volumes | 1.00× case path, 0.94–1.07× | Survivors | $2.92 / $7.33 |
| Downturn severity | 1.00× researched trough changes, 0.83–1.18× | Survivors | $5.74 / $3.43 |
| Mature cycle cost allowance | $275, $175–425 | Survivors | $4.81 / $3.67 |
| Gross maintenance capital | 1.00× the case maintenance component, 0.86–1.18× | Survivors | $4.88 / $3.67 |
| Inventory | 94 days, 85–102 before trough allowance | Survivors | $4.72 / $4.01 |
| Legacy net disbursements | 1.00× scheduled cash, 0.70–1.30× | Survivors | $4.38 / $4.31 |
| Project grants | $575, $75–575 | Survivors | $4.02 / $4.34 |
| Partner funding | $250, $125–375 | E | $4.34 / $4.35 |
| Future refinancing coupon shift | 0, −75 to +125 bp | Survivors | $4.87 / $3.61 |
| Pre-date debt repayment | $230, $80–390 | Survivors | $4.24 / $4.46 |
| Usable opening U.S. NOL | $1,050, $650–1,450 taxable earnings | Survivors | $4.25 / $4.39 |
| Normalized U.S. tax | 25.7%, 24.5–27.5% | Survivors | $4.42 / $4.23 |
| Perpetual growth | 2.00%, 1.50–2.50% | Survivors | $4.32 / $4.38 |

## 3. Research on the five largest sensitivities

**N1 — Domestic HRC.** Census measured 752,373 metric tons of hot-rolled sheet imports through October, against 967,029 in the comparable 2025 period, a 22% decline. AISI’s November tally put all finished-steel import share at 19% for the month and 17% year to date. The product and time definitions differ. Nucor, meanwhile, reported first heat at West Virginia and a second galvanizing line at Berkeley. Its Q3 realized sheet price reached $1,189 from $982 a year earlier as sheet shipments grew from 3.03 to 3.26 million tons. These observations establish support from trade barriers and an active domestic supply response. They leave the recovered $1,035 nominal HRC path plausible, near the lower end of research’s inflation-adjusted A band. I kept it. [Census, October 2026 Steel Imports, year-to-date “Sheets Hot Rolled” row](https://www.census.gov/foreign-trade/Press-Release/steel/steelp_2610.pdf) · [AISI, November SIMA Imports, headline and methodology](https://www.steel.org/2026/12/aisi-releases-november-sima-imports-data-7/) · [Nucor Q3 2026 results, CEO remarks](https://investors.nucor.com/news/news-details/2026/Nucor-Reports-Results-for-the-Third-Quarter-of-2026/) · [Nucor Q3 2026 exhibit 99.2, steel shipments and quarterly sheet prices](https://www.sec.gov/Archives/edgar/data/73309/000119312526432117/d129328dex992.htm)

**N2 — Integrated input cost.** U.S. Steel’s illustrative BF recipe uses 1.3 tons of pellets, 0.3 tons each of coke and scrap, and six MMBtu of gas per raw ton. At judged normalized prices of $80, $380, $365 and $6 respectively, the recipe gives **$363.50 per raw ton** before Cliffs-specific yields and sourcing. Nucor reported $376 per net ton for scrap and substitutes used in Q3. SunCoke’s revenue divided by domestic coke tons was $434, a mix figure including foundry coke and contract fees. The same SunCoke release shows lower coal costs passing through long-term contracts, which supports the lower end. Ohio industrial gas has moved either side of the $6 input. Cliffs’ captive ore cost remains unreported at the level this calculation needs. The new evidence places **$360** closer to the center than $350. The rerun reduced the weighted value from **$6.20 to $4.34**, with operating paths and probabilities retained. [U.S. Steel FY2023 Q4 deck, slide 33](https://www.sec.gov/Archives/edgar/data/1163302/000116330224000006/ex99p2erpres240201.htm) · [Nucor Q3 2026 exhibit 99.2, quarterly scrap cost](https://www.sec.gov/Archives/edgar/data/73309/000119312526432117/d129328dex992.htm) · [SunCoke Q3 2026 exhibit 99.1, Domestic Coke](https://www.sec.gov/Archives/edgar/data/1514705/000151470526000047/sxcearningsrelease2026q3.htm) · [EIA, Ohio Industrial Natural Gas Price, monthly series](https://www.eia.gov/dnav/ng/hist/n3035oh3m.htm)

**N3 — Variable conversion.** U.S. Steel’s example allocates $150–300 per raw ton to other variable inputs before its separate labor line. Cliffs’ FY2026 plan targeted roughly $10/ton of savings inclusive of a richer mix after the slab contract ended. BLS found U.S. steel mill labor productivity up 0.7% in 2025 while unit labor costs rose 1.3%. These support incremental process improvements and continuing cost pressure. They cannot separate Cliffs’ plant-level cost savings from product mix and utilization. I kept $268 plus the reported-cost reconciliation and tested the pace of savings independently. [U.S. Steel FY2023 Q4 deck, slide 33](https://www.sec.gov/Archives/edgar/data/1163302/000116330224000006/ex99p2erpres240201.htm) · [Cliffs FY2025 earnings release, 2026 outlook](https://www.clevelandcliffs.com/investors/sec-filings/all-sec-filings/content/0000764065-26-000022/ex991q420258-k.htm) · [BLS, Productivity and Costs by Industry, 2025, NAICS 3311](https://www.bls.gov/news.release/prin.htm)

**N4 — Fixed conversion.** The March 2026 filing documents permanent exits at Steelton, Conshohocken and Riverdale, alongside idles at Dearborn and the mines. That supports a lower cost base when the company actually removes capacity. Algoma’s EAF transition shows how substantial utilization costs can persist during a physical overhaul even when management reports lower fixed costs. SunCoke’s Haverhill agreement also commits Cliffs to 500,000 tons annually through 2028. I kept the $2,940 common starting fixed-cost base and the outcome-specific retirement schedules. Site-level retained costs and the timing of savings remain uncertain. [Cliffs March 2026 10-Q, Item 2, footprint actions](https://www.clevelandcliffs.com/investors/sec-filings/all-sec-filings/content/0000764065-26-000070/clf-20260331.htm) · [Algoma Q3 2026 exhibit 99.1, results and utilization adjustment](https://www.sec.gov/Archives/edgar/data/1860805/000119312526436551/d154774dex991.htm) · [SunCoke Haverhill contract extension, exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1514705/000151470525000038/suncokeenergyincannouncesh.htm)

**N5 — Recovered shipments.** The Fed’s December 16 G.17 showed motor vehicle and parts output up 7.6% year over year in November and down 1.6% on the month. Cliffs shipped 16.4 million tons in 2023 and annualized at 16.6 million in Q3 2026. Those two observations support A’s 16.5 million at P5. New Nucor melt and coating capacity provides counterevidence for higher share. The public milestones establish production capability ahead of any disclosed Cliffs customer-by-customer awards. I kept the shipment paths and the 0.94–1.07× recovered-volume range. [Federal Reserve, December 16 G.17, Table 1, motor vehicles and parts](https://www.federalreserve.gov/releases/g17/20261216/table1.htm) · [Cliffs FY2023 10-K, MD&A highlights](https://www.sec.gov/Archives/edgar/data/764065/000076406524000038/clf-20231231.htm) · [Cliffs Q3 2026 release, Steelmaking Results](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm) · [Nucor Q3 2026 release, mill milestones](https://investors.nucor.com/news/news-details/2026/Nucor-Reports-Results-for-the-Third-Quarter-of-2026/)

## 4. Persistence, evidence, sensitivities and outcome values

M1 is research’s approved-grades switching advantage on demanding automotive platforms. It supports mix and renewal through P10 in the cases indicated. Product-level retention, the associated premium, and enough persistence after P10 to carry excess returns for the entire company remain unverified. C’s durable price reflects delivered industry supply costs. E’s volume benefit depends on a commercial contract. Both use the same return on incremental capital as the other survivors. [Research, Moats and Outcomes](C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T194729Z-d00a/01-research.md) · [Cliffs FY2025 10-K, Item 1 automotive market](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm)

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | R | Benchmark or peer |
|---|---|---|---|---:|---|
| A | P10, 3.37% | Regional replacement price, recovery in loading and ordinary cycle costs | None established beyond P10. M1 supports mix during the forecast. | 9.46% | None |
| B | P10, 0.78% | Lower import-parity realizations and retirement of high-cost production | None established beyond P10. M1 supports a subset of grades. | 9.46% | None |
| C | P10, 11.57% | Scarce qualified delivered capacity, high loading and higher input costs | None established beyond P10. M1 supports mix during the forecast. | 9.46% | None |
| D | P10, 0.35% | Less qualified mix, smaller footprint and separation savings | None. M1 erodes through platform renewals. | 9.46% | None |
| E | P10, 7.95% | Contracted tons, richer mix and improved utilization | None established beyond P10. M1 supports mix during the forecast. | 9.46% | None |
| G | P10, 6.35% | Smaller Canadian operations, savings on lost capacity, A’s U.S. benchmark | None established beyond P10. M1 supports U.S. mix during the forecast. | 9.46% | None |
| H | P10, 0.78% | Spare domestic capacity, low merchant spread and footprint reductions | None established beyond P10. M1 supports a subset of grades. | 9.46% | None |

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence | Figure after review |
|---|---|---|---:|---|---|---|
| N1 | Recovered benchmark, A/D/E/G | $0 shift, −$65 to +$75/ton | $2.99 / $12.24 | Tighter effective import access and higher replacement cost raise it. More qualified low-cost production lowers it. | Census, October Steel Imports, hot-rolled sheet. Nucor Q3 exhibit 99.2 and capacity milestones. [Census](https://www.census.gov/foreign-trade/Press-Release/steel/steelp_2610.pdf) · [Nucor](https://www.sec.gov/Archives/edgar/data/73309/000119312526432117/d129328dex992.htm) | $0 shift kept. Both mechanisms are observable. |
| N2 | BF-equivalent raw input, all survivors | $350 initially, $320–385/ton | $12.40 / $2.56 | Higher delivered coke, scrap and gas increase cost. Captive pellets and cheaper coal pass-through reduce it. | BF recipe, Nucor scrap, SunCoke pass-through and EIA gas. [U.S. Steel](https://www.sec.gov/Archives/edgar/data/1163302/000116330224000006/ex99p2erpres240201.htm) · [SunCoke](https://www.sec.gov/Archives/edgar/data/1514705/000151470526000047/sxcearningsrelease2026q3.htm) | **$360**. The independently priced recipe centers near $364. |
| N3 | Variable conversion, all survivors | $268, $243–303/ton before residual | $8.89 / $2.10 | Higher wage, energy and finishing cost raise it. Verified yield and site productivity lower it. | BLS NAICS 3311 and Cliffs unit-cost outlook. [BLS](https://www.bls.gov/news.release/prin.htm) · [Cliffs](https://www.clevelandcliffs.com/investors/sec-filings/all-sec-filings/content/0000764065-26-000022/ex991q420258-k.htm) | $268 kept. Evidence leaves the plant-level split unsettled. |
| N4 | Fixed conversion, all survivors | $2,940, $2,650–3,250 | $7.49 / $2.90 | Costs retained at idle plants and take-or-pay commitments raise it. Full exits and permanent staffing changes lower it. | Cliffs March 10-Q and Algoma Q3 utilization disclosure. [Cliffs](https://www.clevelandcliffs.com/investors/sec-filings/all-sec-filings/content/0000764065-26-000070/clf-20260331.htm) · [Algoma](https://www.sec.gov/Archives/edgar/data/1860805/000119312526436551/d154774dex991.htm) | $2,940 kept. Closure savings remain specific to each path. |
| N5 | Recovered tons, all survivors | 1.00× case, 0.94–1.07× | $2.92 / $7.33 | Stronger assembly and actual platform awards raise it. Qualified competitor shipments and sustained idles lower it. | Fed G.17 and Nucor Q3 commissioning disclosures. [Federal Reserve](https://www.federalreserve.gov/releases/g17/20261216/table1.htm) · [Nucor](https://investors.nucor.com/news/news-details/2026/Nucor-Reports-Results-for-the-Third-Quarter-of-2026/) | 1.00× kept. Direct evidence of platform-level transfers remains incomplete. |

The sensitivity values apply the equity floor individually. The ±100 bp tests move `r` and `R` together. The no-new-borrowing test sets incremental financing to zero during the forecast and in the terminal year, with opening debt refinanced. The held-ratios test carries P7 EBIT margin, gross capex/sales, D&A/sales and operating NWC/sales through P8–P10. Its terminal investment still uses `g/R × NOPAT`.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |
|---|---:|---:|---:|---:|
| A | $1.27 | $1.01 | $0.76 | $4.79 |
| B | $0.00 | $0.00 | $0.00 | $0.00 |
| C | $34.27 | $25.78 | $26.50 | $32.65 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |
| E | $17.51 | $13.04 | $13.39 | $18.49 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |
| G | $4.79 | $3.20 | $3.07 | $4.90 |
| H | $0.00 | $0.00 | $0.00 | $0.00 |

| ID | Name | Probability | Unfloored per share | Per-share value |
|---|---|---:|---:|---:|
| A | Domestic Replacement | 0.40 | $1.13 | $1.13 |
| B | Import Parity | 0.20 | −$10.38 | $0.00 |
| C | Constrained Supply | 0.10 | $29.50 | $29.50 |
| D | Qualification Erodes | 0.10 | −$9.93 | $0.00 |
| E | Commercial Alliance | 0.05 | $15.00 | $15.00 |
| F | Creditor Restructuring | 0.05 | −$3.56 | $0.00 |
| G | Canadian Curtailment | 0.05 | $3.89 | $3.89 |
| H | Domestic Surplus | 0.05 | −$7.58 | $0.00 |
| | **Probability-weighted model value** | **1.00** | | **$4.34** |

Constrained Supply contributes about **$2.95 of the $4.34** weighted value. The 40% Domestic Replacement case contributes about **$0.45**. That concentration makes post-ramp U.S. sheet pricing and Cliffs’ ability to reduce delivered cost the two largest dependencies for the next part.