# CHTR final review

The corrected model passes the final review without further changes. All four outcome schedules, prior signed effects, probabilities, weighted value, partition assignments, and JSON output reproduce.

Valuation date: **November 9, 2026**. Monetary amounts are USD millions except per-share amounts and share counts.

## Review result

| Outcome | Earlier corrected value | Independently recomputed | Rounded value | Difference |
|---|---:|---:|---:|---:|
| O1 Converged Revival | $543.46 | $543.463677 | $543.46 | $0.00 |
| O2 Cash Harvest | $361.55 | $361.552379 | $361.55 | $0.00 |
| O3 Access Erosion | $66.54 | $66.544091 | $66.54 | $0.00 |
| O4 Credit Break | $0.00 | $0.000000 | $0.00 | $0.00 |

Using unrounded outcome values gives **$316.331483 per share**. Using the displayed two-decimal values gives **$316.328500**. Both round to **$316.33**.

The reproducible calculation is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261109T192347Z-09ef/workings/06-review-final.ps1).

## Constants and baseline check

The common hurdle remains:

`r = 4.86% Treasury yield + 4.41% implied ERP = 9.27%`

The observation dates remain November 6, 2026 for the Treasury yield and November 1, 2026 for the ERP. Debt is $108,391 million, invested capital is $138,138 million, and therefore `L = 78.4657371614%`. Excess assets are $73 million.

### TTM baseline

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 54,774 | 42,045 | 41,173 | **55,646** |
| Net income attributable to common | 4,987 | 58 | 3,655 | **1,390** |
| D&A | 8,711 | 7,029 | 6,517 | **9,223** |
| Capex | 11,659 | 8,753 | 8,324 | **12,088** |
| SBC | 673 | 518 | 530 | **661** |
| Working-capital investment | 653 | (206) | 243 | **204** |
| Net borrowing | 1,063 | 4,108 | 1,390 | **3,781** |

Derived owner cash before Cox acquisition reinvestment:

`1,390 + 9,223 − 12,088 − 204 + 3,781 = $2,102 million`

Subtracting the separately identified $4,158 million Cox cash acquisition reinvestment produces the previously reported diagnostic of **negative $2,056 million**.

These figures reproduce from Charter’s [2025 Form 10-K, financial statements pp. F-5–F-7](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm) and [2026 Q3 Form 10-Q, financial statements pp. 1–5](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). Sources retrieved November 9, 2026 at 15:00 CST.

## Applied-finding source and calculation checks

- **R1—period-one timing:** Charter reported pro-forma Q3 revenue of $16,505 million, adjusted EBITDA of $6,587 million, D&A of $3,044 million, SBC of $177 million, and approximately $13.0 billion of full-year pro-forma capex guidance. These support the 52/365 observed-quarter and 313/365 forward-driver blend. [Charter, “Third Quarter 2026 Results,” pp. 5–8 and financial addendum p. 1](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm). The effects reproduce as O1 **−$1.08**, O2 **−$0.82**, O3 **−$0.08**, O4 **$0.00**, weighted **−$0.68**.

- **R2—Cox preferred:** The capitalization schedule includes 12.567840 million preferred conversion shares in 177.382160 million fully diluted claims. The 10-Q records the $6 billion preferred as permanent equity, paying a cumulative 6.875% annual distribution and initially convertible at $477.41; antidilutive preferred units are excluded from diluted EPS. [Charter, 3Q26 Debt Schedules, p. 9](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318); [2026 Q3 Form 10-Q, Note 9 pp. 14–15 and Note 14 p. 19](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm); [Charter Holdings LLC Agreement, Convertible Preferred Yield and conversion provisions](https://www.sec.gov/Archives/edgar/data/1091667/000114036126033909/ef20080687_ex10-4.htm). The effects reproduce as O1 **$0.00**, O2 **+$0.53**, O3 **−$20.37**, O4 **$0.00**, weighted **−$4.22**.

- **R3—O1 terminal margin:** Charter labels its $2 billion savings program and more than $1 billion of Cox synergies as targets, while Q3 pro-forma margin was 39.9% and pro-forma LTM adjusted EBITDA was $27,299 million. [Charter, Q3 release, pp. 1 and 5, addendum p. 1](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm). The fade to the derived 41.073363% terminal margin reproduces O1 **−$73.96** and weighted **−$17.75**.

- **R4—frozen-ratio sensitivity:** Replacing P10 terminal SBC, D&A, capex, and working-capital ratios with P5 ratios while the explicit P6–P10 schedule is frozen reproduces O1 **−$24.69**, O2 **−$6.16**, O3 **−$2.14**, and weighted **−$9.42**. This affects only the sensitivity, not the base valuations.

- **C2—Starlink mechanism:** Qualcomm’s November 4 announcement confirms a contracted nationwide terrestrial 5G deployment beginning in 2027 with tens of thousands of sites. [Qualcomm, “SpaceX Selects Qualcomm to Accelerate Starlink Mobile’s Nationwide 5G Network,” Highlights](https://www.qualcomm.com/news/releases/2026/11/spacex-selects-qualcomm-to-accelerate-starlink-mobile-s-nationwi). SpaceX reported 10.3 million broadband subscribers, 7.4 million monthly Starlink Mobile devices, and agreements to acquire 65 MHz of U.S. spectrum. [SpaceX EU Prospectus, pp. 65 and 95](https://content.spacex.com/cms-assets/FINAL_Documents%20and%20Updates/SpaceX%20-%20EU%20Prospectus%20%28Approved%20by%20Bafin%29%20-%20June%205%2C%202026.pdf). This supports the omitted competitive mechanism; the two-point probability reassignment remains a disclosed judgment. Its effect reproduces as `2% × ($66.54 − $361.55) = −$5.90`.

All sources above were re-opened on November 9, 2026 at approximately 15:00 CST.

## Recomputed schedules

Owner cash in each schedule is:

`net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`

Discount factors are built by repeated multiplication by `1.0927`. All figures below are derived amounts.

### O1 — Converged Revival

| P / end date | Revenue | Adj. EBITDA / margin | SBC | D&A | Interest | Tax | Net income | Capex | WC | Other | Net borrow | Owner cash | Debt | Invested capital | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 64,972.771 | 26,702.934 / 41.300% | 656.538 | 11,903.457 | 5,798.919 | 2,086.005 | 6,258.015 | 11,409.610 | 302.910 | 1,083.735 | 700.540 | 6,065.758 | 109,091.540 | 139,030.797 | 1.092700 | 5,551.165 |
| 2 / 2028-11-09 | 63,767.078 | 27,419.844 / 43.000% | 624.917 | 11,478.074 | 5,890.943 | 2,356.477 | 7,069.432 | 10,585.335 | 318.835 | 678.501 | 82.073 | 7,046.907 | 109,173.613 | 139,135.395 | 1.193993 | 5,901.966 |
| 3 / 2029-11-09 | 63,410.276 | 28,090.752 / 44.300% | 602.398 | 11,160.209 | 6,004.549 | 2,580.899 | 7,742.698 | 10,272.465 | 317.051 | 318.034 | (198.250) | 7,797.106 | 108,975.363 | 138,882.737 | 1.304676 | 5,976.275 |
| 4 / 2030-11-09 | 63,599.555 | 28,746.999 / 45.200% | 591.476 | 10,875.524 | 6,102.620 | 2,794.345 | 8,383.034 | 10,175.929 | 305.278 | 157.568 | (185.767) | 8,434.016 | 108,789.596 | 138,645.987 | 1.425620 | 5,916.034 |
| 5 / 2031-11-09 | 64,131.664 | 29,179.907 / 45.500% | 577.185 | 10,645.856 | 6,201.007 | 2,938.965 | 8,816.894 | 10,196.935 | 288.592 | 97.101 | (49.613) | 8,830.510 | 108,739.984 | 138,582.759 | 1.557775 | 5,668.669 |
| 6 / 2032-11-09 | 64,899.655 | 28,954.769 / 44.615% | 571.117 | 10,513.744 | 6,306.919 | 2,890.747 | 8,672.241 | 10,383.945 | 272.579 | 39.251 | 142.831 | 8,633.043 | 108,882.815 | 138,764.789 | 1.702181 | 5,071.755 |
| 7 / 2033-11-09 | 65,864.978 | 28,802.324 / 43.729% | 566.439 | 10,406.667 | 6,369.645 | 2,864.893 | 8,594.680 | 10,604.261 | 263.460 | 31.401 | 386.409 | 8,488.634 | 109,269.223 | 139,257.244 | 1.859973 | 4,563.848 |
| 8 / 2034-11-09 | 66,928.031 | 28,674.657 / 42.844% | 562.195 | 10,239.989 | 6,446.884 | 2,856.397 | 8,569.192 | 10,842.341 | 254.327 | 26.167 | 692.732 | 8,379.077 | 109,961.955 | 140,140.090 | 2.032392 | 4,122.766 |
| 9 / 2035-11-09 | 67,999.921 | 28,531.876 / 41.959% | 557.599 | 10,131.988 | 6,542.736 | 2,824.888 | 8,474.664 | 11,151.987 | 238.000 | 20.934 | 1,003.524 | 8,199.256 | 110,965.479 | 141,419.023 | 2.220795 | 3,692.036 |
| 10 / 2036-11-09 | 69,088.763 | 28,377.079 / 41.073% | 552.710 | 10,017.871 | 6,657.929 | 2,787.142 | 8,361.427 | 11,399.646 | 221.084 | 15.700 | 1,270.015 | 8,012.882 | 112,235.493 | 143,037.582 | 2.426663 | 3,302.017 |

Terminal revenue is $70,470.539 million, terminal owner cash is $8,214.257 million, terminal value is $112,988.405 million, and terminal PV is $46,561.230 million.

Explicit PV of $49,766.531 million plus terminal PV and $73 million of excess assets gives $96,400.761 million of equity, or **$543.463677 per 177.382160 million shares**.

### O2 — Cash Harvest

| P / end date | Revenue | Adj. EBITDA / margin | SBC | D&A | Interest | Tax | Net income | Capex | WC | Other | Net borrow | Owner cash | Debt | Invested capital | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 64,587.791 | 26,268.026 / 40.800% | 652.688 | 11,833.006 | 5,798.919 | 1,995.853 | 5,575.060 | 11,398.576 | 273.394 | 1,268.034 | 868.614 | 5,336.676 | 109,259.614 | 139,244.998 | 1.092700 | 4,883.936 |
| 2 / 2028-11-09 | 62,506.920 | 26,252.906 / 42.000% | 612.568 | 11,251.246 | 6,009.279 | 2,094.954 | 5,872.361 | 10,376.149 | 281.281 | 860.184 | 209.008 | 5,815.000 | 109,468.622 | 139,511.367 | 1.193993 | 4,870.212 |
| 3 / 2029-11-09 | 61,080.102 | 26,142.284 / 42.800% | 586.369 | 10,811.178 | 6,239.711 | 2,126.256 | 5,966.269 | 9,894.976 | 262.644 | 452.334 | (157.891) | 6,009.601 | 109,310.731 | 139,310.144 | 1.304676 | 4,606.200 |
| 4 / 2030-11-09 | 59,983.256 | 25,792.800 / 43.000% | 569.841 | 10,437.086 | 6,449.333 | 2,084.135 | 5,839.905 | 9,657.304 | 251.930 | 244.484 | (222.347) | 5,900.926 | 109,088.384 | 139,026.775 | 1.425620 | 4,139.200 |
| 5 / 2031-11-09 | 59,118.590 | 25,302.757 / 42.800% | 555.715 | 10,109.279 | 6,545.303 | 2,023.115 | 5,656.845 | 9,518.093 | 236.474 | 136.634 | (171.116) | 5,703.806 | 108,917.268 | 138,808.698 | 1.557775 | 3,661.509 |
| 6 / 2032-11-09 | 58,386.697 | 24,814.346 / 42.500% | 542.996 | 9,867.352 | 6,643.953 | 1,940.011 | 5,407.534 | 9,458.645 | 233.547 | 78.784 | (75.622) | 5,428.287 | 108,841.646 | 138,712.321 | 1.702181 | 3,189.020 |
| 7 / 2033-11-09 | 57,796.880 | 24,390.283 / 42.200% | 531.731 | 9,652.079 | 6,693.761 | 1,878.178 | 5,222.034 | 9,478.688 | 231.188 | 23.550 | 63.830 | 5,204.516 | 108,905.475 | 138,793.669 | 1.859973 | 2,798.168 |
| 8 / 2034-11-09 | 57,364.464 | 24,093.075 / 42.000% | 522.017 | 9,465.137 | 6,752.139 | 1,838.446 | 5,102.837 | 9,522.501 | 229.458 | 18.317 | 239.430 | 5,037.127 | 109,144.905 | 139,098.808 | 2.032392 | 2,478.423 |
| 9 / 2035-11-09 | 57,068.385 | 23,854.585 / 41.800% | 513.615 | 9,302.147 | 6,766.984 | 1,817.960 | 5,041.379 | 9,644.557 | 228.274 | 13.084 | 458.057 | 4,915.669 | 109,602.963 | 139,682.575 | 2.220795 | 2,213.473 |
| 10 / 2036-11-09 | 56,930.412 | 23,683.051 / 41.600% | 512.374 | 9,108.866 | 6,795.384 | 1,816.607 | 5,037.321 | 9,792.031 | 227.722 | 10.467 | 722.947 | 4,838.914 | 110,325.909 | 140,603.929 | 2.426663 | 1,994.061 |

Terminal revenue is $57,499.716 million, terminal owner cash after the fixed preferred distribution is $4,908.771 million, terminal value is $59,894.430 million, and terminal PV is $24,681.810 million.

Explicit PV of $34,834.200 million plus terminal PV and excess assets gives $59,589.009 million of equity, or **$361.552379 per 164.814320 million shares**.

### O3 — Access Erosion

| P / end date | Revenue | Adj. EBITDA / margin | SBC | D&A | Interest | Tax | Net income | Capex | WC | Other | Net borrow | Owner cash | Debt | Invested capital | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 63,924.502 | 25,288.658 / 39.500% | 646.055 | 11,820.662 | 5,961.505 | 1,715.109 | 4,732.827 | 11,665.459 | 188.631 | 1,441.867 | 1,157.601 | 4,415.133 | 109,548.601 | 139,613.295 | 1.092700 | 4,040.572 |
| 2 / 2028-11-09 | 60,227.543 | 23,789.879 / 39.500% | 602.275 | 11,262.551 | 6,244.270 | 1,420.196 | 3,848.087 | 10,901.185 | 150.569 | 1,034.017 | 645.946 | 3,670.813 | 110,194.548 | 140,436.516 | 1.193993 | 3,074.400 |
| 3 / 2029-11-09 | 56,996.156 | 22,228.501 / 39.000% | 569.962 | 10,772.273 | 6,501.478 | 1,096.197 | 2,876.091 | 10,430.297 | 113.992 | 726.167 | 390.903 | 2,768.811 | 110,585.450 | 140,934.699 | 1.304676 | 2,122.220 |
| 4 / 2030-11-09 | 53,967.388 | 20,939.347 / 38.800% | 539.674 | 10,307.771 | 6,745.712 | 836.547 | 2,097.142 | 9,983.967 | 80.951 | 518.317 | 216.145 | 2,037.823 | 110,801.595 | 141,210.162 | 1.425620 | 1,429.429 |
| 5 / 2031-11-09 | 51,112.152 | 19,678.179 / 38.500% | 511.122 | 9,864.645 | 6,869.699 | 608.178 | 1,412.035 | 9,557.972 | 51.112 | 310.467 | 43.082 | 1,400.211 | 110,844.677 | 141,265.068 | 1.557775 | 898.853 |
| 6 / 2032-11-09 | 48,415.496 | 18,639.966 / 38.500% | 484.155 | 9,441.022 | 6,983.215 | 432.894 | 886.181 | 9,150.529 | 24.208 | 205.233 | (47.905) | 899.328 | 110,796.773 | 141,204.017 | 1.702181 | 528.339 |
| 7 / 2033-11-09 | 46,021.683 | 17,672.326 / 38.400% | 460.217 | 9,020.250 | 7,090.993 | 275.217 | 413.150 | 8,744.120 | — | 102.617 | (136.149) | 450.514 | 110,660.624 | 141,030.503 | 1.859973 | 242.216 |
| 8 / 2034-11-09 | 43,960.597 | 16,836.909 / 38.300% | 439.606 | 8,616.277 | 7,192.941 | 147.021 | 28.564 | 8,352.513 | (21.980) | 50.000 | (184.978) | 79.330 | 110,475.646 | 140,794.759 | 2.032392 | 39.033 |
| 9 / 2035-11-09 | 42,246.054 | 16,137.992 / 38.200% | 422.461 | 8,237.980 | 7,180.917 | 74.159 | (190.024) | 7,942.258 | (42.246) | (2.617) | (267.243) | (116.682) | 110,208.403 | 140,454.174 | 2.220795 | (52.540) |
| 10 / 2036-11-09 | 40,889.222 | 15,537.904 / 38.000% | 408.892 | 7,768.952 | 7,163.546 | 49.128 | (265.115) | 7,564.506 | (40.889) | (2.617) | (194.557) | (211.720) | 110,013.846 | 140,206.222 | 2.426663 | (87.247) |

Terminal revenue is $40,275.884 million and terminal owner cash is negative $283.687 million. Terminal value is negative $3,253.802 million and terminal PV is negative $1,340.855 million.

Explicit PV of $12,235.274 million plus terminal PV and excess assets gives $10,967.419 million of equity, or **$66.544091 per 164.814320 million shares**.

### O4 — Credit Break

| P / end date | Revenue | Adj. EBITDA / margin | SBC | D&A | Interest | Tax | Net income | Capex | WC | Other | Net borrow | Owner cash | Debt | Invested capital | DF | Valued receipt PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 63,630.794 | 24,359.266 / 38.000% | 643.118 | 11,766.326 | 5,961.505 | 1,497.079 | 4,078.738 | 11,883.718 | 187.750 | 1,631.401 | 1,519.522 | 3,661.718 | 109,910.522 | 140,074.542 | 1.092700 | — |
| 2 / 2028-11-09 | 59,033.726 | 20,661.804 / 35.000% | 590.337 | 11,216.408 | 7,144.184 | 427.719 | 870.656 | 11,216.408 | 118.067 | 1,218.317 | 1,048.604 | 582.876 | 110,959.126 | 141,410.926 | 1.193993 | — |
| 3 / 2029-11-09 | 54,506.715 | 16,352.015 / 30.000% | 545.067 | 10,901.343 | 10,541.117 | — | (6,048.013) | 10,901.343 | 54.507 | 905.233 | 753.067 | (6,254.686) | 111,712.193 | 142,370.666 | 1.304676 | (4,794.051) |
| 4 / 2030-11-09 | 49,777.483 | 11,946.596 / 24.000% | 497.775 | 10,453.271 | 13,405.463 | — | (12,822.413) | 10,951.046 | — | 2,994.767 | 2,740.448 | (13,574.507) | 114,452.641 | 145,863.208 | 1.425620 | (9,521.827) |
| 5 / 2031-11-09 | 45,421.525 | 9,084.305 / 20.000% | 454.215 | 9,992.736 | 13,734.317 | — | (15,509.463) | 9,992.736 | — | (10.467) | (8.213) | (15,507.209) | 114,444.428 | 145,852.741 | 1.557775 | — |
| 6 / 2032-11-09 | 41,516.127 | 7,472.903 / 18.000% | 415.161 | 9,548.709 | 13,733.331 | — | (16,636.799) | 9,133.548 | — | (15.700) | (338.079) | (16,544.016) | 114,106.350 | 145,421.879 | 1.702181 | — |
| 7 / 2033-11-09 | 38,006.087 | 6,080.974 / 16.000% | 380.061 | 9,121.461 | 13,692.762 | — | (17,525.810) | 8,361.339 | — | (15.700) | (608.754) | (17,358.742) | 113,497.595 | 144,646.057 | 1.859973 | — |
| 8 / 2034-11-09 | 34,839.999 | 4,877.600 / 14.000% | 348.400 | 8,710.000 | 13,619.711 | — | (18,213.011) | 7,664.800 | — | (15.700) | (832.443) | (17,984.554) | 112,665.152 | 143,585.157 | 2.032392 | — |
| 9 / 2035-11-09 | 31,998.215 | 3,839.786 / 12.000% | 319.982 | 8,319.536 | 13,519.818 | — | (18,732.051) | 7,039.607 | — | (15.700) | (1,016.625) | (18,453.046) | 111,648.527 | 142,289.528 | 2.220795 | — |
| 10 / 2036-11-09 | 29,461.968 | 2,946.197 / 10.000% | 294.620 | 7,954.731 | 13,397.823 | — | (19,113.477) | 6,481.633 | — | (15.700) | (1,168.197) | (18,792.876) | 110,480.331 | 140,800.730 | 2.426663 | — |

Positive pre-event owner cash is unavailable to common owners under the restructuring mechanism. Negative receipts through the event have an explicit PV of negative $14,315.878 million, and post-event common recovery is zero. The common-equity floor therefore binds at **$0.00**.

## Balance-sheet, timing and terminal checks

- Maximum operating-balance-sheet roll-forward error was less than `9 × 10^-24` million in every outcome.
- P1 uses exactly 52 days of annualized Q3 evidence and 313 days of the outcome driver forecast.
- Period ends are successive anniversaries of November 9, 2026.
- O1–O3 terminal values are calculated from P10 owner cash; O4 has no terminal common recovery.
- The fixed $412.5 million preferred distribution is valued as a level claim at `r`, not as a growing perpetuity.
- Shares are held constant: 177.382160 million in O1 and 164.814320 million in O2–O4.
- No excess-asset income or buyback accretion was added.

## Partition check

The unchanged assignment order is:

1. Assign O4 if default, restructuring or creditor-control conditions occur.
2. Otherwise assign O1 if the revival tests are met.
3. Otherwise assign O3 if the erosion tests are met.
4. Assign every residual future to O2.

| Pair | Exclusivity result |
|---|---|
| O1 / O2 | O1 is tested first; O2 receives only the residual |
| O1 / O3 | O1 has priority if both raw condition sets appear satisfied |
| O1 / O4 | O4 has priority |
| O2 / O3 | O3 is tested before residual O2 |
| O2 / O4 | O4 has priority |
| O3 / O4 | O4 has priority |

The recomputed O1, O2, O3 and O4 schedules assign to their named outcomes. O2’s residual rule covers every future not previously assigned, so the set remains exhaustive.

## Prior change-log coverage

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 24% → 24% | $618.50 → $617.42 |
| R1 | O2 | 49% → 49% | $361.84 → $361.02 |
| R1 | O3 | 22% → 22% | $86.99 → $86.92 |
| R1 | O4 | 5% → 5% | $0.00 → $0.00 |
| R2 | O2 | 49% → 49% | $361.02 → $361.55 |
| R2 | O3 | 22% → 22% | $86.92 → $66.54 |
| R3 | O1 | 24% → 24% | $617.42 → $543.46 |
| R4 | O1–O4 | Unchanged | Base values unchanged; frozen-ratio sensitivity corrected |
| C2 | O2 | 49% → 47% | $361.55 → $361.55 |
| C2 | O3 | 22% → 24% | $66.54 → $66.54 |

No review-stage value or probability changed, so there is no new change log.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged Revival | 24% | **$543.46** |
| O2 | Cash Harvest | 47% | **$361.55** |
| O3 | Access Erosion | 24% | **$66.54** |
| O4 | Credit Break | 5% | **$0.00** |

**Weighted fair value: $316.33 per share**

**Ledger:** No V rows. The final review found no calculation, transcription, formula, evidence-support, partition, table or JSON error requiring correction, and no larger unsupported problem requiring an unapplied finding.

```json
[
  {
    "id": "O1",
    "name": "Converged Revival",
    "description": "Cox integration, converged products and cost execution restore durable internet growth and owner-cash margins while leverage declines.",
    "probability": 0.24,
    "fair_value": 543.46
  },
  {
    "id": "O2",
    "name": "Cash Harvest",
    "description": "Moderate internet erosion is offset by mobile, pricing, cost savings and lower capital spending, preserving material owner cash without a durable customer revival.",
    "probability": 0.47,
    "fair_value": 361.55
  },
  {
    "id": "O3",
    "name": "Access Erosion",
    "description": "Fiber, fixed-wireless, satellite or integration pressure erodes access economics faster than Charter can reduce costs while refinancing remains available.",
    "probability": 0.24,
    "fair_value": 66.54
  },
  {
    "id": "O4",
    "name": "Credit Break",
    "description": "Operating deterioration or a severe shock closes ordinary refinancing and triggers default, restructuring or creditor control of the common claim.",
    "probability": 0.05,
    "fair_value": 0.00
  }
]
```