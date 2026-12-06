# Review

One small error required correction. The five independently rebuilt outcome values match the compare stage within $0.000001 per share, but weighting the published, cent-rounded values produces **$166.98**, not $166.97. Probabilities and individual outcome values are unchanged.

Figures labeled **SF** are sourced facts, **DA** derived amounts and **J** judgments. Schedule amounts are USD millions except per-share values.

## Constants and baseline

**Constants:** `r = 5.10% Treasury + 4.41% implied ERP = 9.51%`; valuation date **November 12, 2026**; security **Alphabet Inc. Class A common stock (Nasdaq: GOOGL)**; diluted shares **12,478.751 million**; excess assets **$340,046.470 million**; `L = $126,118.000m debt ÷ $463,620.530m invested capital = 27.202851%`. Opening invested capital is **$475,235.887 million** and opening debt is **$137,733.357 million** after the Waymo loan and November euro-note issuance. [DA]

The Treasury observation is the November 12, 2026 ten-year par yield; the ERP is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout measure. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran/NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

### Touched baseline recheck

| Line | FY2025 | 2026 YTD | 2025 YTD | TTM |
|---|---:|---:|---:|---:|
| Revenue | 402,836 | 357,269 | 289,007 | **471,098** |
| Net income available to common | 132,170 | 200,855 | 97,715 | **235,310** |
| Property-and-equipment depreciation | 21,136 | 21,955 | 15,096 | **27,995** |
| Capital expenditures | 91,447 | 131,953 | 63,596 | **159,804** |
| Operating working-capital investment | (3,844) | 35,132 | 797 | **30,491** |

Each TTM amount is `FY2025 + 2026 YTD − 2025 YTD`. [DA] Source: Alphabet’s [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), consolidated statements and cash-flow note; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), consolidated statements and cash flows, including Note 2 revenue table. [SF]

## Independent schedule reconstruction

All schedules use:

`Owner cash = net income + D&A − capex − working-capital investment + net borrowing`

`Net borrowing = L × (capex − D&A + working-capital investment)`

`Closing invested capital = opening invested capital + capex − D&A + working-capital investment`

Interest is charged on opening debt. The documented November 5 financing is included in opening balances; ordinary post-September operating receipts are captured in forward cash flows and not added separately to excess assets.

All five schedules are reprinted because C1 changed every outcome.

### O1 — Platform Flywheel

| End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Closing IC | Closing debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 608,200.000 | 143,509.076 | 45,615.000 | 225,034.000 | 18,246.000 | 53,770.515 | (385.410) | 672,900.887 | 191,503.872 | (351.940) |
| 2028-11-12 | 712,610.000 | 179,082.227 | 60,571.850 | 242,287.400 | 17,815.250 | 54,278.065 | 33,829.492 | 872,431.687 | 245,781.937 | 28,209.015 |
| 2029-11-12 | 819,922.200 | 219,176.703 | 77,892.609 | 245,976.660 | 16,398.444 | 50,184.497 | 84,878.705 | 1,056,914.182 | 295,966.434 | 64,630.484 |
| 2030-11-12 | 927,475.194 | 260,409.794 | 92,747.519 | 241,143.550 | 14,839.603 | 44,404.746 | 141,578.906 | 1,220,149.816 | 340,371.180 | 98,442.682 |
| 2031-11-12 | 1,032,204.832 | 303,511.419 | 108,381.507 | 237,407.111 | 13,418.663 | 38,748.901 | 199,816.054 | 1,362,594.083 | 379,120.081 | 126,870.743 |
| 2032-11-12 | 1,131,999.924 | 339,731.215 | 118,859.992 | 226,399.985 | 12,451.999 | 32,641.242 | 252,380.465 | 1,482,586.075 | 411,761.323 | 146,329.896 |
| 2033-11-12 | 1,222,290.590 | 367,532.259 | 122,229.059 | 220,012.306 | 12,222.906 | 29,924.809 | 287,450.915 | 1,592,592.228 | 441,686.133 | 152,190.394 |
| 2034-11-12 | 1,303,098.620 | 387,700.065 | 123,794.369 | 221,526.765 | 11,727.888 | 29,776.318 | 308,016.098 | 1,702,052.512 | 471,462.450 | 148,916.625 |
| 2035-11-12 | 1,373,788.587 | 401,691.635 | 123,640.973 | 219,806.174 | 10,990.309 | 29,149.353 | 323,685.479 | 1,809,208.022 | 500,611.804 | 142,902.296 |
| 2036-11-12 | 1,438,092.371 | 413,059.273 | 129,428.313 | 215,713.856 | 11,504.739 | 26,601.744 | 341,870.736 | 1,906,998.303 | 527,213.548 | 137,823.774 |

### O2 — Managed Migration

| End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Closing IC | Closing debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 577,000.000 | 123,267.986 | 43,275.000 | 225,030.000 | 20,195.000 | 54,936.157 | (23,745.858) | 677,185.887 | 192,669.514 | (21,683.735) |
| 2028-11-12 | 648,050.000 | 142,493.070 | 58,324.500 | 233,298.000 | 19,441.500 | 52,886.422 | 964.492 | 871,600.887 | 245,555.936 | 804.250 |
| 2029-11-12 | 722,332.600 | 163,635.068 | 75,844.923 | 231,146.432 | 18,058.315 | 47,158.814 | 37,434.058 | 1,044,960.711 | 292,714.750 | 28,503.985 |
| 2030-11-12 | 796,306.476 | 182,536.518 | 91,575.245 | 230,928.878 | 15,926.130 | 42,240.522 | 69,497.277 | 1,200,240.474 | 334,955.271 | 48,322.865 |
| 2031-11-12 | 868,871.114 | 200,495.230 | 104,264.534 | 225,906.490 | 14,770.809 | 37,108.161 | 101,190.626 | 1,336,653.239 | 372,063.432 | 64,249.742 |
| 2032-11-12 | 937,794.614 | 214,235.823 | 107,846.381 | 215,692.761 | 14,066.919 | 33,163.893 | 125,486.416 | 1,458,566.539 | 405,227.325 | 72,756.876 |
| 2033-11-12 | 1,003,023.382 | 226,286.434 | 110,332.572 | 210,634.910 | 13,039.304 | 30,832.158 | 143,776.950 | 1,571,908.181 | 436,059.482 | 76,122.460 |
| 2034-11-12 | 1,062,998.293 | 237,027.521 | 111,614.821 | 201,969.676 | 12,755.980 | 28,049.086 | 161,965.773 | 1,675,019.015 | 464,108.569 | 78,305.635 |
| 2035-11-12 | 1,116,081.453 | 244,601.226 | 111,608.145 | 200,894.662 | 12,276.896 | 27,628.143 | 170,665.957 | 1,776,582.427 | 491,736.712 | 75,346.467 |
| 2036-11-12 | 1,165,359.138 | 251,007.687 | 110,709.118 | 198,111.053 | 11,653.591 | 26,945.927 | 178,898.088 | 1,875,637.954 | 518,682.639 | 72,122.024 |

### O3 — Cloud Offset

| End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Closing IC | Closing debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 557,000.000 | 97,765.136 | 44,560.000 | 211,660.000 | 22,280.000 | 51,516.758 | (40,098.106) | 664,615.887 | 189,250.115 | (36,615.931) |
| 2028-11-12 | 604,810.000 | 109,406.141 | 57,456.950 | 211,683.500 | 21,168.350 | 47,712.413 | (18,276.346) | 840,010.787 | 236,962.528 | (15,239.890) |
| 2029-11-12 | 661,061.300 | 123,714.983 | 72,716.743 | 211,539.616 | 19,831.839 | 43,158.604 | 8,218.876 | 998,665.499 | 280,121.132 | 6,258.223 |
| 2030-11-12 | 723,096.941 | 140,534.100 | 86,771.633 | 209,698.113 | 18,077.424 | 38,357.081 | 37,887.278 | 1,139,669.402 | 318,478.213 | 26,343.792 |
| 2031-11-12 | 789,861.469 | 156,068.106 | 98,732.684 | 205,363.982 | 15,797.229 | 33,304.049 | 66,943.628 | 1,262,097.930 | 351,782.263 | 42,505.032 |
| 2032-11-12 | 858,214.139 | 175,121.188 | 107,276.767 | 197,389.252 | 15,447.855 | 28,715.421 | 98,276.271 | 1,367,658.269 | 380,497.684 | 56,980.466 |
| 2033-11-12 | 924,223.439 | 190,807.475 | 110,906.813 | 194,086.922 | 14,787.575 | 26,650.003 | 119,489.793 | 1,465,625.954 | 407,147.687 | 63,263.666 |
| 2034-11-12 | 982,142.445 | 200,418.179 | 112,946.381 | 196,428.489 | 14,732.137 | 26,717.074 | 128,921.009 | 1,563,840.198 | 433,864.761 | 62,329.474 |
| 2035-11-12 | 1,033,710.361 | 208,717.234 | 108,539.588 | 196,404.969 | 15,505.655 | 28,119.868 | 133,466.066 | 1,667,211.234 | 461,984.630 | 58,923.271 |
| 2036-11-12 | 1,076,611.322 | 216,251.691 | 107,661.132 | 193,790.038 | 16,149.170 | 27,822.552 | 141,796.168 | 1,769,489.310 | 489,807.182 | 57,164.539 |

### O4 — Search Subsidy

| End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Closing IC | Closing debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 565,800.000 | 115,282.196 | 45,264.000 | 237,636.000 | 28,290.000 | 60,026.354 | (45,353.450) | 695,897.887 | 197,759.711 | (41,414.894) |
| 2028-11-12 | 624,010.000 | 126,787.195 | 62,401.000 | 249,604.000 | 28,080.450 | 58,563.235 | (29,933.020) | 911,181.337 | 256,322.946 | (24,959.908) |
| 2029-11-12 | 680,577.400 | 136,114.595 | 81,669.288 | 251,813.638 | 27,223.096 | 53,689.571 | (7,563.280) | 1,108,548.783 | 310,012.518 | (5,759.023) |
| 2030-11-12 | 733,033.806 | 144,887.716 | 98,959.564 | 249,231.494 | 25,656.183 | 47,857.462 | 16,817.064 | 1,284,476.896 | 357,869.980 | 11,693.245 |
| 2031-11-12 | 781,152.319 | 153,547.092 | 113,267.086 | 242,157.219 | 23,434.570 | 41,436.661 | 42,659.050 | 1,436,801.599 | 399,306.641 | 27,085.839 |
| 2032-11-12 | 825,225.261 | 161,085.099 | 123,783.789 | 231,063.073 | 20,630.632 | 34,795.143 | 67,970.327 | 1,564,711.514 | 434,101.784 | 39,409.115 |
| 2033-11-12 | 866,676.889 | 169,717.840 | 121,334.764 | 225,335.991 | 17,333.538 | 33,006.515 | 81,389.590 | 1,686,046.279 | 467,108.299 | 43,091.579 |
| 2034-11-12 | 904,744.994 | 177,258.414 | 117,616.849 | 217,138.799 | 16,285.410 | 31,502.903 | 92,953.957 | 1,801,853.638 | 498,611.201 | 44,940.474 |
| 2035-11-12 | 939,626.958 | 183,897.811 | 108,057.100 | 216,114.200 | 14,094.404 | 33,228.691 | 94,974.998 | 1,924,005.142 | 531,839.893 | 41,930.041 |
| 2036-11-12 | 971,149.589 | 189,977.069 | 97,114.959 | 213,652.910 | 11,653.795 | 34,871.809 | 96,657.132 | 2,052,196.888 | 566,711.702 | 38,966.923 |

### O5 — Dual Erosion

| End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Closing IC | Closing debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 482,300.000 | 44,203.076 | 40,995.500 | 192,920.000 | 28,938.000 | 49,199.756 | (87,459.669) | 656,098.387 | 186,933.113 | (79,864.550) |
| 2028-11-12 | 441,040.000 | 17,727.237 | 46,309.200 | 158,774.400 | 22,052.000 | 36,592.513 | (80,197.451) | 790,615.587 | 223,525.626 | (66,873.338) |
| 2029-11-12 | 420,848.500 | 15,666.721 | 52,606.063 | 134,671.520 | 16,833.940 | 26,903.455 | (56,329.221) | 889,514.985 | 250,429.081 | (42,891.616) |
| 2030-11-12 | 416,525.105 | 20,665.447 | 58,313.515 | 116,627.029 | 12,495.753 | 19,262.139 | (30,881.682) | 960,324.252 | 269,691.220 | (21,472.659) |
| 2031-11-12 | 424,503.640 | 29,651.785 | 63,675.546 | 106,125.910 | 10,612.591 | 14,434.636 | (8,976.534) | 1,013,387.207 | 284,125.857 | (5,699.540) |
| 2032-11-12 | 438,123.363 | 38,693.079 | 65,718.504 | 100,768.374 | 8,762.467 | 11,918.204 | 6,798.947 | 1,057,199.544 | 296,044.061 | 3,942.021 |
| 2033-11-12 | 453,575.741 | 46,116.277 | 63,500.604 | 95,250.906 | 8,164.363 | 10,857.927 | 17,059.539 | 1,097,114.209 | 306,901.988 | 9,032.143 |
| 2034-11-12 | 469,218.765 | 53,847.335 | 60,998.439 | 93,843.753 | 7,507.500 | 10,977.116 | 24,471.636 | 1,137,467.023 | 317,879.103 | 11,831.308 |
| 2035-11-12 | 483,039.697 | 60,629.236 | 57,964.764 | 91,777.543 | 7,245.595 | 11,169.048 | 30,739.910 | 1,178,525.397 | 329,048.151 | 13,571.210 |
| 2036-11-12 | 495,444.292 | 65,522.366 | 54,498.872 | 94,134.415 | 7,431.664 | 12,803.622 | 31,258.780 | 1,225,592.605 | 341,851.774 | 12,601.848 |

## Terminal and valuation reconstruction

Terminal value equals terminal owner cash divided by `r − g`, plus the separately modeled after-tax level perpetuity from operating-cash interest.

| Outcome | Terminal growth | Terminal revenue | Terminal net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Terminal value | PV terminal | PV explicit | Equity value | Exact value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.50% | 1,488,425.604 | 426,621.553 | 133,958.304 | 223,263.841 | 11,907.405 | 27,532.805 | 352,941.417 | 5,877,527.206 | 2,369,500.793 | 1,045,963.967 | 3,755,511.230 | **300.952494** |
| O2 | 3.00% | 1,200,319.912 | 257,505.997 | 114,030.392 | 204,054.385 | 12,003.199 | 27,754.305 | 183,233.109 | 2,819,598.557 | 1,136,709.501 | 494,850.569 | 1,971,606.540 | **157.997106** |
| O3 | 3.00% | 1,108,909.662 | 221,635.006 | 110,890.966 | 199,603.739 | 16,633.645 | 28,657.229 | 144,945.817 | 2,231,437.126 | 899,594.652 | 321,912.643 | 1,561,553.765 | **125.137024** |
| O4 | 2.50% | 995,428.329 | 193,276.619 | 99,542.833 | 218,994.232 | 11,945.140 | 35,743.604 | 97,623.684 | 1,397,592.442 | 563,433.615 | 174,983.391 | 1,078,463.476 | **86.423992** |
| O5 | 2.00% | 505,353.177 | 66,073.115 | 55,588.850 | 96,017.104 | 7,580.298 | 13,059.695 | 31,124.258 | 419,395.386 | 169,077.516 | (165,823.172) | 343,300.814 | **27.510831** |

Each independently calculated value matched the compare-stage exact value within **$0.000001 per share**.

The calculation is reproducible in [06-review-final-recompute.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261113T000700Z-e10b/workings/06-review-final-recompute.ps1:24), SHA-256 `946A261EE0A7BD58460DE992B78ED327520E6FAE1963DAF279FA21AC55A89DD1`, run November 12, 2026 at 19:30:39 CST. The script uses decimal arithmetic, repeated decimal discount factors, schedule identity assertions, probability and JSON assertions. [DA]

## Applied-change source check

| Finding | Reopened primary evidence and reproduced calculation | Review result |
|---|---|---|
| R1 | The Q3 10-Q, Note 13, reports **$3,886m** of payables to brokers for unsettled investment trades. Removing it from excess assets and operating liabilities remains supported. [SF] | Confirmed |
| R2 | The Q3 10-Q reports nine-month unrealized equity gains of `$116,316m + $9,377m = $125,693m` and states they created deferred tax liabilities at statutory rates. The applied federal estimate is `$125,693m × 21% = $26,395.530m`. [DA/J] | Confirmed as an estimate |
| R3 | The Q3 10-Q, Note 3, reports **$15,695m** of plain cash. Against the retained $30,000m operating balance, at least `$30,000m − $15,695m = $14,305m` is interest-bearing. Treasury’s November 12 one-month yield is **4.12%**, reproducing `$14,305m × 4.12% = $589.366m` pre-tax interest. [DA/J] | Confirmed |
| R6 | The 2025 10-K places Android and Google Play in Google Services and describes platform revenues and the regulatory erosion channels affecting Play’s billing and fee model. The one-bucket reclassification remains consistent; it has no valuation effect. [SF/J] | Confirmed |
| C1 | Alphabet’s 8-K confirms the November 5 closing of **€6.0bn** of notes; the prospectus estimates **€5.97bn** net proceeds. At the November 12 ECB rate of **$1.1081 per euro**, estimated carrying debt and operating cash are `€5,970m × 1.1081 = $6,615.357m`. [DA/J] | Confirmed; every previously stated scenario effect reproduced |

Sources and precise locators, all retrieved November 12, 2026 at approximately 19:30 CST:

- SEC/Alphabet, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm): Note 3 cash and investment tables; unrealized gains table; Note 13 accrued-liability table; effective-tax-rate discussion.
- SEC/Alphabet, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm): Item 1, Google Services and competition; Note 10 Google Play proceedings; Note 15 segment description.
- SEC/Alphabet, [November 5, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm): Item 8.01, lines 115–120.
- SEC/Alphabet, [Euro-note prospectus supplement](https://www.sec.gov/Archives/edgar/data/1652044/000119312526447343/d125079d424b2.htm): “Use of Proceeds,” p. S-4 and p. S-14.
- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): November 12, 2026 row, one-month and ten-year columns.
- European Central Bank, [Euro Foreign Exchange Reference Rates](https://www.ecb.europa.eu/stats/shared/pdf/eurofxref.pdf): November 12, 2026, USD row.

No applied change lacked its stated evidence. The previously disclosed limitation remains: the filing does not establish how much of the euro-note proceeds was spent or used to repay other debt during the seven days before valuation. Treating net proceeds as operating cash is therefore still a labeled judgment, not a sourced fact.

## JSON and weighting checks

- Probability sum: `0.25 + 0.35 + 0.17 + 0.15 + 0.08 = 1.000000000`.
- The JSON parses as five rows.
- Every JSON object contains exactly `name`, `probability` and `fair_value`.
- Names, probabilities, ordering and cent-rounded values match the final table.
- Weighting the exact unrounded scenario calculations gives `$166.974870`, which rounds to $166.97.
- However, the required published outcome table and JSON contain cent-rounded fair values. Those values give:

`0.25×300.95 + 0.35×158.00 + 0.17×125.14 + 0.15×86.42 + 0.08×27.51 = 166.975100`, which rounds to **$166.98**. [DA]

Because the policy requires the weighted value to reproduce from the final table, $166.98 is the corrected published value.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O1–O5 | Unchanged | Individual values unchanged |
| V1 | Weighted | 1.00 → 1.00 | **$166.97 → $166.98** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 0.25 | **$300.95** |
| O2 | Managed Migration | 0.35 | **$158.00** |
| O3 | Cloud Offset | 0.17 | **$125.14** |
| O4 | Search Subsidy | 0.15 | **$86.42** |
| O5 | Dual Erosion | 0.08 | **$27.51** |

**Weighted fair value: $166.98 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | Compare reported $166.97 by weighting hidden unrounded values. The final cent-rounded table and required JSON instead reproduce `$166.975100`, which rounds to $166.98. Correct the published weighted value; individual scenario calculations and values remain unchanged. | Confirmed | Yes | O1–O5 **$0.00**; weighted **+$0.01**, exact displayed-table calculation |

```json
[
  {"name": "Platform Flywheel", "probability": 0.25, "fair_value": 300.95},
  {"name": "Managed Migration", "probability": 0.35, "fair_value": 158.00},
  {"name": "Cloud Offset", "probability": 0.17, "fair_value": 125.14},
  {"name": "Search Subsidy", "probability": 0.15, "fair_value": 86.42},
  {"name": "Dual Erosion", "probability": 0.08, "fair_value": 27.51}
]
```