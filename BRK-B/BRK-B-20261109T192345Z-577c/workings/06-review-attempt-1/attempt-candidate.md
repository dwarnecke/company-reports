# Berkshire Hathaway Inc. — Review stage

The final corrected value remains **$358.57 per Class B-equivalent share** as of **November 9, 2026**. Independent reconstruction found no cent-level arithmetic, transcription, formula, schedule, balance-sheet, probability, or JSON error. Accordingly, no outcome, probability, or valuation was changed.

One non-numeric problem remains unapplied: the compare stage classified the Tokio Marine quota-share agreement as contractual lock-in, although Berkshire’s filing establishes a ten-year risks-attaching term but does not disclose cancellation rights or costs sufficient to establish customer captivity.

All sources below were reopened through **November 9, 2026, 15:10 CST**. Reproducible decimal calculations are in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261109T192345Z-577c/workings/06-review-final.ps1).

## Baseline and constants check

The source figures below reproduce from Berkshire’s [2025 Form 10-K, consolidated statements and notes](https://www.sec.gov/Archives/edgar/data/1067983/000119312526083899/brka-20251231.htm) and [September 2026 Form 10-Q, consolidated statements, pp. 2–7](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm). Figures are USD millions and are sourced facts except the derived TTM column.

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 371,444 | 301,130 | 277,212 | **395,362** |
| Net income attributable | 66,968 | 57,885 | 47,769 | **77,084** |
| D&A | 13,476 | 10,693 | 9,927 | **14,242** |
| Capex | 20,927 | 16,137 | 14,725 | **22,339** |
| Working-capital investment | (1,355) | 3,604 | 719 | **1,530** |
| Net borrowing | 3,026 | (96) | 452 | **2,478** |

Derived unnormalized owner cash:

\[
77{,}084+14{,}242-22{,}339-1{,}530+2{,}478
=\mathbf{69{,}935}
\]

Derived normalized net income:

\[
77{,}084-34{,}345+4{,}500+1{,}555-849
=\mathbf{47{,}945}
\]

Derived normalized owner cash:

\[
47{,}945+14{,}242-22{,}339-1{,}530+2{,}478
=\mathbf{40{,}796}
\]

**Constants:** \(r=4.86\%+4.41\%=9.27\%\); valuation date November 9, 2026; diluted Class B-equivalent shares **2,124.519594 million**; excess assets **$206.935 billion**; financial debt **$130.783 billion**; invested capital \(=761.368+130.783-206.935=\mathbf{\$685.216\ billion}\); \(L=130.783/685.216=\mathbf{19.086390\%}\).

The 4.86% term is the November 6, 2026 nominal ten-year par yield in the [Treasury Daily Treasury Par Yield Curve Rates, November 6 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.41% term is Damodaran’s November 1, 2026 trailing-12-month implied ERP with adjusted payout in [Damodaran, “Implied Equity Risk Premiums,” November 2026 row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

## Change and source verification

The sequential reconstruction reproduced every prior applied change:

| ID | Original model | After R1 rate | After R2 financing | After R3 margins | Final after R4 |
|---|---:|---:|---:|---:|---:|
| O0 | $0.00 | $0.00 | $0.00 | $0.00 | **$0.00** |
| O1 | $247.97 | $243.83 | $242.07 | $242.07 | **$241.15** |
| O2 | $296.49 | $290.74 | $287.95 | $287.95 | **$286.85** |
| O3 | $295.18 | $287.59 | $282.78 | $282.78 | **$276.21** |
| O4 | $588.27 | $567.14 | $561.08 | $409.15 | **$395.04** |
| O5 | $475.70 | $461.62 | $457.51 | $377.70 | **$376.90** |
| O6 | $611.53 | $590.35 | $585.54 | $419.59 | **$418.89** |
| O7 | $362.75 | $353.93 | $350.61 | $350.61 | **$349.91** |
| O8 | $483.88 | $469.46 | $465.16 | $389.08 | **$387.81** |

The evidence checks support:

- **R1:** Damodaran’s 4.41% November ERP replaced the stale 4.20% observation.
- **R2:** BHFC’s notes are senior unsecured obligations fully and unconditionally guaranteed by Berkshire, supporting their treatment as financial debt. See [Berkshire September 2026 Form 10-Q, Note 16, pp. 18–19](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).
- **R3:** the exact margin ceilings remain labeled judgments, but the primary operating evidence does not support the former group-wide margin expansion. See the [10-Q, MD&A, pp. 34 and 39–44](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).
- **R4:** capping identified no-moat businesses at terminal growth from P6 correctly implements the earlier moat classification.
- **C6:** BHE’s approximately 11 GW of contracted data-center load and MidAmerican’s binding ramp and ten-year minimum-charge provisions are supported by [BHE’s 2026 Fixed-Income Investor Conference presentation, “Large Customer Driven Load Growth” and “MidAmerican Electric Retail Sales”](https://www.brkenergy.com/assets/pdf/fiic-presentations/2026-fiic-presentation.pdf).
- **C7:** the $1.12 billion commutation, immaterial earnings effect, and absence of further obligations are supported by [Berkshire’s 10-Q, Note 14, pp. 16–17](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).

The priority partition was tested over all \(2^8=256\) possible truth patterns. Each pattern maps to the first satisfied condition in O0–O7; O8 receives the residual. Thus every pair remains exclusive and the set remains exhaustive.

The final probability sum is exactly **1.000000000000**. All operating-balance-sheet roll-forwards have zero balance error. The maximum difference between the independently reconstructed values and the prior corrected values was less than \(4\times10^{-9}\) per share.

## Recomputed changed schedules

Only O1–O8 are reprinted because those were changed by the refute stage. Figures are USD millions except per-share values. DF is the cumulative discount factor, and PV is discounted owner cash.

### O1 — Insurance contraction

| Period | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 410,629.9 | 37,894.8 | 14,372.0 | 20,531.5 | (197.2) | (396.7) | 1,062.3 | 33,391.5 | 1.0927 | 30,558.7 |
| P2 | 2028-11-09 | 407,868.3 | 34,206.6 | 14,275.4 | 20,393.4 | (165.7) | (333.2) | 1,072.5 | 29,659.9 | 1.1940 | 24,841.0 |
| P3 | 2029-11-09 | 407,388.0 | 30,508.0 | 14,258.6 | 20,369.4 | (28.8) | (58.0) | 1,149.8 | 25,633.7 | 1.3047 | 19,647.6 |
| P4 | 2030-11-09 | 411,234.6 | 27,355.5 | 14,393.2 | 20,973.0 | 230.8 | 464.1 | 1,388.5 | 21,469.3 | 1.4256 | 15,059.6 |
| P5 | 2031-11-09 | 416,785.2 | 27,623.4 | 14,587.5 | 21,672.8 | 333.0 | 669.7 | 1,543.7 | 21,079.0 | 1.5578 | 13,531.5 |
| P6 | 2032-11-09 | 423,099.4 | 28,970.2 | 14,808.5 | 22,424.3 | 378.9 | 761.9 | 1,671.3 | 21,885.0 | 1.7022 | 12,857.0 |
| P7 | 2033-11-09 | 430,391.6 | 30,071.7 | 15,063.7 | 23,241.1 | 437.5 | 879.9 | 1,812.2 | 22,389.1 | 1.8600 | 12,037.3 |
| P8 | 2034-11-09 | 438,505.2 | 31,256.5 | 15,347.7 | 24,117.8 | 486.8 | 979.0 | 1,953.7 | 22,974.2 | 2.0324 | 11,304.0 |
| P9 | 2035-11-09 | 447,241.1 | 32,626.8 | 15,653.4 | 24,598.3 | 524.2 | 1,054.1 | 2,008.5 | 24,112.2 | 2.2208 | 10,857.5 |
| P10 | 2036-11-09 | 455,715.0 | 33,631.7 | 15,950.0 | 25,064.3 | 508.4 | 1,022.5 | 2,031.8 | 25,018.3 | 2.4267 | 10,309.7 |

Terminal revenue **$464,829.3m**; terminal owner cash **$25,473.3m**; terminal value **$350,389.9m**; explicit-period PV **$161,003.9m**; terminal PV **$144,391.7m**; equity value including excess assets **$512,330.6m**; value **$241.15 per share**.

### O2 — Utility retrenchment

| Period | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 420,557.6 | 40,545.2 | 14,719.5 | 21,027.9 | 398.4 | 801.2 | 1,433.0 | 34,470.2 | 1.0927 | 31,545.9 |
| P2 | 2028-11-09 | 427,539.0 | 38,794.6 | 14,963.9 | 19,239.3 | 418.9 | 842.4 | 1,056.7 | 34,314.7 | 1.1940 | 28,739.4 |
| P3 | 2029-11-09 | 435,779.8 | 36,804.7 | 15,252.3 | 17,431.2 | 494.4 | 994.3 | 700.0 | 33,837.0 | 1.3047 | 25,935.2 |
| P4 | 2030-11-09 | 444,879.1 | 34,480.2 | 15,570.8 | 15,570.8 | 546.0 | 1,097.9 | 313.8 | 33,150.1 | 1.4256 | 23,253.1 |
| P5 | 2031-11-09 | 455,023.4 | 34,525.8 | 15,925.8 | 15,470.8 | 608.7 | 1,224.0 | 262.9 | 33,411.1 | 1.5578 | 21,448.0 |
| P6 | 2032-11-09 | 465,702.1 | 36,057.1 | 16,299.6 | 18,628.1 | 640.7 | 1,288.5 | 812.6 | 32,612.0 | 1.7022 | 19,158.9 |
| P7 | 2033-11-09 | 477,149.7 | 37,669.3 | 16,700.2 | 21,471.7 | 686.9 | 1,381.3 | 1,305.4 | 32,135.1 | 1.8600 | 17,277.2 |
| P8 | 2034-11-09 | 489,677.1 | 39,395.0 | 17,138.7 | 24,483.9 | 751.6 | 1,511.5 | 1,833.9 | 31,620.5 | 2.0324 | 15,558.3 |
| P9 | 2035-11-09 | 502,747.5 | 40,899.7 | 17,596.2 | 27,651.1 | 784.2 | 1,577.1 | 2,369.8 | 30,853.3 | 2.2208 | 13,892.9 |
| P10 | 2036-11-09 | 514,886.2 | 42,319.4 | 18,021.0 | 29,863.4 | 728.3 | 1,464.7 | 2,678.8 | 30,962.9 | 2.4267 | 12,759.5 |

Terminal revenue **$527,758.4m**; terminal owner cash **$31,694.2m**; terminal value **$468,156.0m**; explicit-period PV **$209,568.4m**; terminal PV **$192,921.7m**; equity value **$609,425.1m**; value **$286.85 per share**.

### O3 — Acquisition overreach

| Period | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 433,989.2 | 43,005.2 | 15,623.6 | 26,039.4 | 1,204.3 | 24,421.9 | 6,879.1 | 13,842.4 | 1.0927 | 12,668.0 |
| P2 | 2028-11-09 | 461,008.5 | 43,802.6 | 16,596.3 | 28,582.5 | 1,621.2 | 25,260.1 | 7,418.4 | 12,353.5 | 1.1940 | 10,346.3 |
| P3 | 2029-11-09 | 489,127.1 | 42,448.6 | 17,608.6 | 29,347.6 | 1,687.1 | 25,392.8 | 7,409.1 | 11,038.8 | 1.3047 | 8,460.9 |
| P4 | 2030-11-09 | 518,261.2 | 39,893.3 | 18,657.4 | 26,949.6 | 1,748.0 | 23,515.3 | 6,404.5 | 12,742.3 | 1.4256 | 8,938.0 |
| P5 | 2031-11-09 | 547,644.2 | 38,574.5 | 19,167.5 | 24,644.0 | 1,763.0 | 21,545.3 | 5,494.0 | 15,283.7 | 1.5578 | 9,811.2 |
| P6 | 2032-11-09 | 568,429.4 | 37,634.3 | 19,895.0 | 23,874.0 | 1,247.1 | 2,507.9 | 1,476.2 | 31,376.4 | 1.7022 | 18,433.0 |
| P7 | 2033-11-09 | 589,592.3 | 40,470.7 | 20,635.7 | 26,531.7 | 1,269.8 | 2,553.5 | 1,855.0 | 32,606.5 | 1.8600 | 17,530.6 |
| P8 | 2034-11-09 | 610,881.5 | 43,890.6 | 21,380.9 | 30,544.1 | 1,277.4 | 2,568.7 | 2,483.0 | 33,364.3 | 2.0324 | 16,416.3 |
| P9 | 2035-11-09 | 632,230.3 | 48,066.3 | 22,128.1 | 34,772.7 | 1,280.9 | 2,575.9 | 3,149.5 | 34,714.3 | 2.2208 | 15,631.5 |
| P10 | 2036-11-09 | 653,807.6 | 51,361.5 | 22,883.3 | 37,920.8 | 1,294.6 | 2,603.5 | 3,614.1 | 36,039.9 | 2.4267 | 14,851.6 |

Terminal revenue **$673,421.8m**; terminal owner cash **$37,549.1m**; terminal value **$598,869.4m**; explicit-period PV **$133,087.7m**; terminal PV **$246,787.2m**; equity value **$586,809.9m**; value **$276.21 per share**.

### O4 — Acquisition expansion

| Period | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 439,296.4 | 47,774.8 | 15,814.7 | 26,357.8 | 1,522.7 | 25,062.2 | 7,086.4 | 17,733.2 | 1.0927 | 16,228.8 |
| P2 | 2028-11-09 | 471,036.8 | 51,258.0 | 16,957.3 | 29,204.3 | 1,904.4 | 25,829.8 | 7,631.0 | 18,907.9 | 1.1940 | 15,835.8 |
| P3 | 2029-11-09 | 504,473.1 | 54,851.5 | 18,161.0 | 32,286.3 | 2,006.2 | 26,034.4 | 8,047.9 | 20,733.6 | 1.3047 | 15,891.8 |
| P4 | 2030-11-09 | 539,560.5 | 58,613.7 | 19,424.2 | 34,531.9 | 2,105.2 | 24,233.6 | 7,910.7 | 25,077.8 | 1.4256 | 17,590.8 |
| P5 | 2031-11-09 | 575,541.2 | 62,474.0 | 20,719.5 | 36,259.1 | 2,158.8 | 22,341.4 | 7,642.2 | 30,076.3 | 1.5578 | 19,307.2 |
| P6 | 2032-11-09 | 602,403.4 | 65,247.3 | 21,686.5 | 40,963.4 | 1,611.7 | 3,241.2 | 4,605.5 | 45,723.0 | 1.7022 | 26,861.4 |
| P7 | 2033-11-09 | 630,532.4 | 68,275.6 | 22,699.2 | 44,137.3 | 1,687.7 | 3,394.0 | 5,061.7 | 46,817.5 | 1.8600 | 25,171.0 |
| P8 | 2034-11-09 | 659,521.0 | 71,380.7 | 23,742.8 | 46,166.5 | 1,739.3 | 3,497.7 | 5,279.4 | 48,999.4 | 2.0324 | 24,109.2 |
| P9 | 2035-11-09 | 689,099.1 | 74,689.8 | 24,807.6 | 48,236.9 | 1,774.7 | 3,568.9 | 5,491.7 | 51,408.5 | 2.2208 | 23,148.7 |
| P10 | 2036-11-09 | 719,198.0 | 78,052.4 | 25,891.1 | 50,343.9 | 1,805.9 | 3,631.7 | 5,705.0 | 53,867.0 | 2.4267 | 22,198.0 |

Terminal revenue **$746,527.5m**; terminal owner cash **$56,544.9m**; terminal value **$1,033,727.3m**; explicit-period PV **$206,342.7m**; terminal PV **$425,987.2m**; equity value **$839,265.0m**; value **$395.04 per share**.

### O5 — Share retirement

| Period | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 425,939.8 | 45,488.2 | 15,333.8 | 23,852.6 | 721.3 | 1,450.6 | 2,040.5 | 36,837.9 | 1.0927 | 33,712.7 |
| P2 | 2028-11-09 | 442,604.5 | 47,325.4 | 15,933.8 | 25,228.5 | 999.9 | 2,010.8 | 2,348.6 | 37,368.7 | 1.1940 | 31,297.2 |
| P3 | 2029-11-09 | 459,982.1 | 49,171.3 | 16,559.4 | 26,679.0 | 1,042.7 | 2,096.8 | 2,530.7 | 38,443.0 | 1.3047 | 29,465.5 |
| P4 | 2030-11-09 | 477,177.4 | 50,985.5 | 17,178.4 | 27,676.3 | 1,031.7 | 2,074.8 | 2,596.6 | 39,977.7 | 1.4256 | 28,042.3 |
| P5 | 2031-11-09 | 494,111.5 | 52,762.5 | 17,788.0 | 28,658.5 | 1,016.0 | 2,043.3 | 2,658.7 | 41,491.4 | 1.5578 | 26,635.0 |
| P6 | 2032-11-09 | 510,634.2 | 54,484.6 | 18,382.8 | 31,659.3 | 991.4 | 1,993.6 | 3,103.7 | 41,326.8 | 1.7022 | 24,278.8 |
| P7 | 2033-11-09 | 527,825.4 | 56,263.6 | 19,001.7 | 33,780.8 | 1,031.5 | 2,074.3 | 3,413.6 | 41,792.3 | 1.8600 | 22,469.3 |
| P8 | 2034-11-09 | 545,711.1 | 58,106.7 | 19,645.6 | 35,471.2 | 1,073.1 | 2,158.1 | 3,637.3 | 42,687.2 | 2.0324 | 21,003.4 |
| P9 | 2035-11-09 | 564,318.7 | 60,145.5 | 20,315.5 | 36,680.7 | 1,116.5 | 2,245.2 | 3,765.1 | 44,183.8 | 2.2208 | 19,895.5 |
| P10 | 2036-11-09 | 583,677.3 | 62,267.3 | 21,012.4 | 37,939.0 | 1,161.5 | 2,335.8 | 3,898.2 | 45,741.5 | 2.4267 | 18,849.6 |

Terminal revenue **$604,106.0m**; terminal owner cash **$47,347.8m**; terminal value **$820,585.5m**; explicit-period PV **$255,649.4m**; terminal PV **$338,153.9m**; equity value **$800,738.3m**; value **$376.90 per share**.

### O6 — Operating modernization

| Period | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 430,473.8 | 49,583.3 | 15,497.1 | 24,967.5 | 993.4 | 1,997.7 | 2,378.4 | 39,500.3 | 1.0927 | 36,149.3 |
| P2 | 2028-11-09 | 452,749.1 | 52,382.9 | 16,299.0 | 27,164.9 | 1,336.5 | 2,687.7 | 2,842.0 | 40,334.7 | 1.1940 | 33,781.3 |
| P3 | 2029-11-09 | 476,150.0 | 55,118.3 | 17,141.4 | 29,045.2 | 1,404.1 | 2,823.5 | 3,078.9 | 42,065.9 | 1.3047 | 32,242.4 |
| P4 | 2030-11-09 | 499,767.7 | 57,867.7 | 17,991.6 | 30,485.8 | 1,417.1 | 2,849.7 | 3,199.1 | 44,305.8 | 1.4256 | 31,078.3 |
| P5 | 2031-11-09 | 523,003.7 | 60,559.4 | 18,828.1 | 31,380.2 | 1,394.2 | 2,803.6 | 3,196.9 | 47,006.5 | 1.5578 | 30,175.4 |
| P6 | 2032-11-09 | 544,718.3 | 63,054.3 | 19,609.9 | 38,130.3 | 1,302.9 | 2,620.1 | 4,283.6 | 44,894.5 | 1.7022 | 26,374.7 |
| P7 | 2033-11-09 | 566,638.4 | 65,527.3 | 20,399.0 | 40,798.0 | 1,315.2 | 2,644.9 | 4,649.3 | 45,817.5 | 1.8600 | 24,633.4 |
| P8 | 2034-11-09 | 588,683.5 | 67,994.4 | 21,192.6 | 43,562.6 | 1,322.7 | 2,659.9 | 5,029.8 | 46,671.6 | 2.0324 | 22,963.9 |
| P9 | 2035-11-09 | 610,395.3 | 70,528.7 | 21,974.2 | 45,779.6 | 1,302.7 | 2,619.7 | 5,292.2 | 48,093.1 | 2.2208 | 21,655.8 |
| P10 | 2036-11-09 | 632,185.0 | 73,062.3 | 22,758.7 | 47,413.9 | 1,307.4 | 2,629.1 | 5,457.1 | 49,927.7 | 2.4267 | 20,574.6 |

Terminal revenue **$657,472.4m**; terminal owner cash **$51,586.0m**; terminal value **$978,862.3m**; explicit-period PV **$279,629.1m**; terminal PV **$403,378.0m**; equity value **$889,942.0m**; value **$418.89 per share**.

### O7 — Liquidity reserve

| Period | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 420,632.6 | 43,636.5 | 14,722.1 | 21,872.9 | 402.9 | 810.2 | 1,596.4 | 36,868.9 | 1.0927 | 33,741.1 |
| P2 | 2028-11-09 | 430,780.5 | 43,976.7 | 15,077.3 | 22,400.6 | 608.9 | 1,224.4 | 1,747.7 | 36,567.8 | 1.1940 | 30,626.4 |
| P3 | 2029-11-09 | 441,232.8 | 44,610.4 | 15,443.1 | 23,385.3 | 627.1 | 1,261.2 | 1,876.3 | 36,656.1 | 1.3047 | 28,096.0 |
| P4 | 2030-11-09 | 452,874.7 | 45,350.1 | 15,850.6 | 24,455.2 | 698.5 | 1,404.7 | 2,043.7 | 36,686.0 | 1.4256 | 25,733.3 |
| P5 | 2031-11-09 | 465,324.4 | 46,531.1 | 16,286.4 | 25,592.8 | 747.0 | 1,502.2 | 2,205.6 | 37,181.0 | 1.5578 | 23,868.0 |
| P6 | 2032-11-09 | 478,558.8 | 48,181.3 | 16,749.6 | 26,799.3 | 794.1 | 1,596.9 | 2,374.5 | 38,115.2 | 1.7022 | 22,392.0 |
| P7 | 2033-11-09 | 492,278.2 | 49,897.2 | 17,229.7 | 28,059.9 | 823.2 | 1,655.4 | 2,540.1 | 39,128.7 | 1.8600 | 21,037.2 |
| P8 | 2034-11-09 | 506,498.7 | 51,681.5 | 17,727.5 | 29,376.9 | 853.2 | 1,715.8 | 2,713.8 | 40,176.8 | 2.0324 | 19,768.2 |
| P9 | 2035-11-09 | 521,237.4 | 53,657.8 | 18,243.3 | 30,231.8 | 884.3 | 1,778.4 | 2,796.4 | 41,803.1 | 2.2208 | 18,823.5 |
| P10 | 2036-11-09 | 536,512.5 | 55,716.2 | 18,777.9 | 31,117.7 | 916.5 | 1,843.1 | 2,881.9 | 43,498.8 | 2.4267 | 17,925.4 |

Terminal revenue **$552,607.9m**; terminal owner cash **$44,800.5m**; terminal value **$714,520.9m**; explicit-period PV **$242,011.1m**; terminal PV **$294,445.9m**; equity value **$743,392.0m**; value **$349.91 per share**.

### O8 — Decentralized continuity

| Period | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 425,939.8 | 46,186.7 | 15,333.8 | 23,852.6 | 721.3 | 1,450.6 | 2,040.5 | 37,536.5 | 1.0927 | 34,352.0 |
| P2 | 2028-11-09 | 444,734.2 | 48,304.5 | 16,010.4 | 25,349.8 | 1,127.7 | 2,267.7 | 2,430.6 | 38,000.3 | 1.1940 | 31,826.2 |
| P3 | 2029-11-09 | 464,418.9 | 50,450.3 | 16,719.1 | 26,936.3 | 1,181.1 | 2,375.1 | 2,628.9 | 39,305.8 | 1.3047 | 30,126.8 |
| P4 | 2030-11-09 | 483,637.6 | 52,529.7 | 17,411.0 | 28,051.0 | 1,153.1 | 2,318.9 | 2,693.5 | 41,111.1 | 1.4256 | 28,837.4 |
| P5 | 2031-11-09 | 502,735.2 | 54,587.9 | 18,098.5 | 29,158.6 | 1,145.9 | 2,304.3 | 2,769.5 | 42,847.1 | 1.5578 | 27,505.3 |
| P6 | 2032-11-09 | 520,506.0 | 56,481.2 | 18,738.2 | 32,271.4 | 1,066.2 | 2,144.2 | 3,195.8 | 42,933.3 | 1.7022 | 25,222.5 |
| P7 | 2033-11-09 | 538,691.3 | 58,402.7 | 19,392.9 | 34,476.2 | 1,091.1 | 2,194.2 | 3,505.9 | 43,539.9 | 1.8600 | 23,408.9 |
| P8 | 2034-11-09 | 557,286.8 | 60,355.5 | 20,062.3 | 36,223.6 | 1,115.7 | 2,243.7 | 3,725.8 | 44,560.6 | 2.0324 | 21,925.2 |
| P9 | 2035-11-09 | 576,287.7 | 62,468.1 | 20,746.4 | 37,458.7 | 1,140.1 | 2,292.6 | 3,845.0 | 46,168.0 | 2.2208 | 20,789.0 |
| P10 | 2036-11-09 | 596,055.9 | 64,667.2 | 21,458.0 | 38,743.6 | 1,186.1 | 2,385.2 | 3,980.8 | 47,791.1 | 2.4267 | 19,694.2 |

Terminal revenue **$616,917.9m**; terminal owner cash **$49,465.5m**; terminal value **$857,287.5m**; explicit-period PV **$263,687.4m**; terminal PV **$353,278.4m**; equity value **$823,900.8m**; value **$387.81 per share**.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O0 | Group fracture | 0.5% | $0.00 |
| O1 | Insurance contraction | 6.5% | $241.15 |
| O2 | Utility retrenchment | 7.5% | $286.85 |
| O3 | Acquisition overreach | 6.0% | $276.21 |
| O4 | Acquisition expansion | 11.0% | $395.04 |
| O5 | Share retirement | 11.0% | $376.90 |
| O6 | Operating modernization | 12.0% | $418.89 |
| O7 | Liquidity reserve | 18.0% | $349.91 |
| O8 | Decentralized continuity | 27.5% | $387.81 |

**Weighted fair value: $358.57 per Class B-equivalent share.**

The unrounded schedules produce **$358.57219166**. Weighting the displayed two-decimal outcome values produces **$358.57285**; both round to **$358.57**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Assumption | Compare finding C5 called the Tokio Marine quota-share agreement a time-boxed contractual lock-in. Berkshire’s [September 2026 Form 10-Q, MD&A, BHRG Property/Casualty, pp. 35–36](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm) establishes that the arrangement covers risks attaching over ten years and that approximately $700m of premiums had been written, but it does not disclose non-cancellability, termination costs, guaranteed premium volume, or profitability. The agreement is evidence for an O1/O8 condition, not sufficient evidence of customer captivity. | Partly confirmed | No; this is a larger classification issue, and Review rules leave it unapplied | O0–O8: **$0.00 direct**; weighted: **$0.00 direct**, because C5 made no schedule change. Any indirect growth or margin effect is not computable without the missing contract terms. |

```json
[
  {"id":"O0","name":"Group fracture","description":"A compound insurance, market, utility, or liquidity shock impairs Berkshire common claims and forces formal intervention.","probability":0.005,"fair_value":0.00},
  {"id":"O1","name":"Insurance contraction","description":"Repeated inadequate pricing, reserve losses, capital restrictions, or contract losses cause structural insurance withdrawal and shrinking float.","probability":0.065,"fair_value":241.15},
  {"id":"O2","name":"Utility retrenchment","description":"Wildfire, regulatory, legal, or credit pressure causes another core utility disposal, ring-fencing, restructuring, or sustained investment retreat.","probability":0.075,"fair_value":286.85},
  {"id":"O3","name":"Acquisition overreach","description":"Transformative controlled acquisitions consume liquidity but produce persistent negative owner cash or major impairments and disposition losses.","probability":0.060,"fair_value":276.21},
  {"id":"O4","name":"Acquisition expansion","description":"Cash-funded transformative acquisitions materially expand Berkshire's operating mix and generate a meaningful positive share of owner cash.","probability":0.110,"fair_value":395.04},
  {"id":"O5","name":"Share retirement","description":"Repurchases become the principal transformative capital outlet and materially retire Class B-equivalent shares.","probability":0.110,"fair_value":376.90},
  {"id":"O6","name":"Operating modernization","description":"Measured process and technology improvements restore profitable GEICO growth and materially narrow BNSF's efficiency gap.","probability":0.120,"fair_value":418.89},
  {"id":"O7","name":"Liquidity reserve","description":"A scarcity of acceptable investments leaves most excess liquidity in Treasury bills through both the P5 and P10 tests.","probability":0.180,"fair_value":349.91},
  {"id":"O8","name":"Decentralized continuity","description":"Existing moats and decentralized operations continue without any higher-priority fracture, contraction, retrenchment, transformative deployment, or verified modernization condition.","probability":0.275,"fair_value":387.81}
]
```