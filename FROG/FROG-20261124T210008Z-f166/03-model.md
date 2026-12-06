# JFrog Ltd. (NASDAQ: FROG) — model stage

**Constants —** `r = 9.3200% = 4.9100%` nominal 10-year Treasury par yield dated 2026-11-24 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/24/2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved 2026-11-24) `+ 4.4100%` implied U.S. equity-risk premium dated 2026-11-01, trailing 12 months with adjusted payout ([Aswath Damodaran, “Equity Risk Premiums,” homepage update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved 2026-11-24); valuation date `2026-11-24`; diluted shares `129.461337 million`; excess assets `$810.788 million`; debt share `L = 0.0000%`; units are USD millions except rates, ratios and per-share values.

`S` = sourced; `D` = derived; `J` = judgment. All forecast schedule figures are derived from the sourced opening balance sheet and the judgments listed below. Values are displayed to three decimals, but the PowerShell model uses `[decimal]` inputs without rounding and repeated division to build discount factors.

Period 1 runs from November 25, 2026 through November 24, 2027; period 10 ends November 24, 2036. COGS equals revenue less gross profit. SBC is included within COGS and operating expenses and is never added back. “Other reinvestment” is the change in deferred contract-acquisition costs. Net borrowing and interest expense are zero in every going-concern period because `L = 0`.

## Outcome 1 — Platform Control Plane

Probability: **0.40 J**. Artifactory’s customer captivity broadens into a security, governance and AI-asset control-plane moat. Period-1 revenue of $820.600 million is 14.50% above the annualized Q3 run rate, reflecting this outcome’s expansion cause rather than management guidance beyond FY2026.

### Income and owner-cash-flow schedule

| Period | Revenue | Growth driver | Gross profit | R&D | S&M | G&A | SBC included | Operating income | Cash tax | Normalized NI common | D&A | Capex | WC investment | Other reinvestment | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 820.600 | 22.00% | 660.583 | 251.227 | 276.993 | 115.951 | 180.532 | 16.412 | 6.154 | 10.257 | 18.053 | 10.668 | (81.071) | 22.573 | 76.141 | 69.650 |
| 2 | 984.720 | 20.00% | 800.085 | 288.991 | 318.631 | 133.380 | 196.944 | 59.083 | 7.385 | 51.698 | 18.217 | 12.801 | (56.457) | 19.202 | 94.369 | 78.964 |
| 3 | 1,161.969 | 18.00% | 952.815 | 326.281 | 359.746 | 150.591 | 209.155 | 116.197 | 8.715 | 107.482 | 17.430 | 15.106 | (56.011) | 20.325 | 145.492 | 111.363 |
| 4 | 1,347.885 | 16.00% | 1,115.374 | 361.402 | 398.468 | 166.801 | 215.662 | 188.704 | 26.993 | 161.711 | 15.501 | 17.522 | (53.079) | 20.846 | 191.922 | 134.378 |
| 5 | 1,536.588 | 14.00% | 1,283.051 | 392.522 | 432.780 | 181.164 | 215.122 | 276.586 | 44.715 | 231.871 | 12.293 | 19.976 | (47.446) | 20.623 | 251.011 | 160.766 |
| 6 | 1,720.979 | 12.00% | 1,440.459 | 427.543 | 471.393 | 197.327 | 220.285 | 344.196 | 54.211 | 289.985 | 15.489 | 23.061 | (28.765) | 15.243 | 295.935 | 173.380 |
| 7 | 1,893.077 | 10.00% | 1,588.292 | 457.008 | 503.880 | 210.927 | 219.597 | 416.477 | 64.175 | 352.302 | 18.931 | 26.124 | (15.833) | 12.391 | 348.550 | 186.796 |
| 8 | 2,044.523 | 8.00% | 1,719.444 | 479.216 | 528.366 | 221.177 | 212.630 | 490.686 | 74.216 | 416.469 | 22.490 | 29.032 | (1.212) | 8.784 | 402.355 | 197.248 |
| 9 | 2,167.194 | 6.00% | 1,826.945 | 492.755 | 543.294 | 227.425 | 199.382 | 563.471 | 83.870 | 479.600 | 26.006 | 31.641 | 14.230 | 4.580 | 455.156 | 204.110 |
| 10 | 2,253.882 | 4.00% | 1,904.530 | 496.643 | 547.581 | 229.220 | 180.311 | 631.087 | 92.635 | 538.452 | 29.300 | 33.808 | 29.474 | 0.000 | 504.471 | 206.938 |

### Operating balance sheet

| Period | Operating cash | AR | Prepaids/other | Contract costs | Fixed/intangibles | Goodwill | ROU asset | Total assets | AP | Accrued | Deferred revenue | Other liabilities | Lease liability | Debt | Operating equity | L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 82.060 | 172.326 | 53.339 | 103.396 | 30.103 | 371.512 | 123.090 | 935.825 | 19.694 | 113.243 | 533.390 | 12.309 | 127.193 | 0.000 | 129.996 | 935.825 | 0.000 |
| 2 | 98.472 | 204.329 | 62.776 | 122.598 | 24.687 | 371.512 | 140.323 | 1,024.696 | 23.879 | 131.460 | 622.835 | 14.771 | 145.246 | 0.000 | 86.504 | 1,024.696 | 0.000 |
| 3 | 116.197 | 238.204 | 72.623 | 142.922 | 22.363 | 371.512 | 156.866 | 1,120.687 | 28.468 | 149.894 | 714.611 | 17.430 | 162.676 | 0.000 | 47.608 | 1,120.687 | 0.000 |
| 4 | 134.788 | 272.947 | 82.558 | 163.768 | 24.385 | 371.512 | 171.855 | 1,221.813 | 33.360 | 167.812 | 805.361 | 20.218 | 178.595 | 0.000 | 16.467 | 1,221.813 | 0.000 |
| 5 | 153.659 | 307.318 | 92.195 | 184.391 | 32.067 | 371.512 | 184.391 | 1,325.533 | 38.415 | 184.391 | 891.221 | 23.049 | 192.074 | 0.000 | (3.616) | 1,325.533 | 0.000 |
| 6 | 172.098 | 337.312 | 99.817 | 199.634 | 39.640 | 371.512 | 192.750 | 1,412.762 | 43.024 | 199.634 | 953.422 | 25.815 | 200.322 | 0.000 | (9.455) | 1,412.762 | 0.000 |
| 7 | 189.308 | 363.471 | 106.012 | 212.025 | 46.833 | 371.512 | 196.880 | 1,486.041 | 47.327 | 212.025 | 999.545 | 28.396 | 204.074 | 0.000 | (5.325) | 1,486.041 | 0.000 |
| 8 | 204.452 | 384.370 | 110.404 | 220.808 | 53.376 | 371.512 | 196.274 | 1,541.198 | 51.113 | 220.808 | 1,026.351 | 30.668 | 202.817 | 0.000 | 9.441 | 1,541.198 | 0.000 |
| 9 | 216.719 | 398.764 | 112.694 | 225.388 | 59.011 | 371.512 | 190.713 | 1,574.801 | 54.180 | 225.388 | 1,031.585 | 32.508 | 196.348 | 0.000 | 34.793 | 1,574.801 | 0.000 |
| 10 | 225.388 | 405.699 | 112.694 | 225.388 | 63.518 | 371.512 | 180.311 | 1,584.510 | 56.347 | 225.388 | 1,014.247 | 33.808 | 184.818 | 0.000 | 69.901 | 1,584.510 | 0.000 |

Period-11 NOPAT is $552.517 million. At `R = 18.00%`, 16.67% of NOPAT is reinvested, producing $92.086 million of net investment and $460.431 million of owner cash flow. Terminal value is $7,285.294 million.

| Valuation bridge | Value |
|---|---:|
| PV periods 1–10 | $1,523.592 |
| PV terminal value | $2,988.483 |
| Excess assets | $810.788 |
| Equity value | $5,322.863 |
| Unfloored/floored value per share | **$41.12 / $41.12 D** |

## Outcome 2 — Durable Specialist

Probability: **0.30 J**. Artifactory remains a sticky, neutral repository, while adjacent products do not create a broader control-plane moat. Period-1 revenue is 9.38% above the annualized Q3 run rate.

### Income and owner-cash-flow schedule

| Period | Revenue | Growth driver | Gross profit | R&D | S&M | G&A | SBC included | Operating income | Cash tax | Normalized NI common | D&A | Capex | WC investment | Other reinvestment | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 783.882 | 16.00% | 627.105 | 244.571 | 269.655 | 112.879 | 172.454 | 0.000 | 5.879 | (5.879) | 17.245 | 9.407 | (64.475) | 17.946 | 48.488 | 44.354 |
| 2 | 893.625 | 14.00% | 719.368 | 270.098 | 297.801 | 124.661 | 185.427 | 26.809 | 6.702 | 20.107 | 16.532 | 10.724 | (33.295) | 11.370 | 47.840 | 40.031 |
| 3 | 1,000.860 | 12.00% | 810.697 | 292.752 | 322.777 | 135.116 | 195.168 | 60.052 | 7.506 | 52.545 | 15.013 | 12.010 | (28.247) | 10.464 | 73.331 | 56.129 |
| 4 | 1,100.946 | 10.00% | 897.271 | 311.293 | 343.220 | 143.674 | 200.923 | 99.085 | 8.257 | 90.828 | 12.661 | 13.211 | (21.493) | 9.033 | 102.738 | 71.934 |
| 5 | 1,189.022 | 8.00% | 974.998 | 324.603 | 357.896 | 149.817 | 202.134 | 142.683 | 19.589 | 123.094 | 9.512 | 14.268 | (13.288) | 7.101 | 124.525 | 79.755 |
| 6 | 1,272.254 | 7.00% | 1,045.793 | 338.394 | 373.101 | 156.182 | 198.472 | 178.116 | 30.916 | 147.200 | 11.196 | 15.267 | (11.189) | 5.755 | 148.562 | 87.038 |
| 7 | 1,348.589 | 6.00% | 1,111.237 | 349.231 | 385.049 | 161.183 | 191.500 | 215.774 | 36.007 | 179.767 | 12.946 | 16.183 | (6.132) | 4.504 | 178.159 | 95.479 |
| 8 | 1,416.018 | 5.00% | 1,169.631 | 356.752 | 393.342 | 164.655 | 181.250 | 254.883 | 41.206 | 213.677 | 14.727 | 16.992 | (0.742) | 3.102 | 209.052 | 102.484 |
| 9 | 1,472.659 | 4.00% | 1,219.362 | 360.684 | 397.677 | 166.469 | 167.883 | 294.532 | 46.389 | 248.143 | 16.494 | 17.672 | 4.814 | 1.586 | 240.565 | 107.879 |
| 10 | 1,524.202 | 3.50% | 1,265.088 | 362.608 | 399.798 | 167.357 | 152.420 | 335.324 | 51.670 | 283.654 | 18.290 | 18.290 | 8.151 | 0.736 | 274.767 | 112.711 |

### Operating balance sheet

| Period | Operating cash | AR | Prepaids/other | Contract costs | Fixed/intangibles | Goodwill | ROU asset | Total assets | AP | Accrued | Deferred revenue | Other liabilities | Lease liability | Debt | Operating equity | L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 78.388 | 164.615 | 50.952 | 98.769 | 29.649 | 371.512 | 117.582 | 911.468 | 18.813 | 108.176 | 509.523 | 11.758 | 121.502 | 0.000 | 141.696 | 911.468 | 0.000 |
| 2 | 89.363 | 186.544 | 56.969 | 110.139 | 23.841 | 371.512 | 127.342 | 965.709 | 21.447 | 120.416 | 565.218 | 13.404 | 131.810 | 0.000 | 113.414 | 965.709 | 0.000 |
| 3 | 100.086 | 207.679 | 62.554 | 120.604 | 20.838 | 371.512 | 135.116 | 1,018.388 | 24.021 | 131.613 | 615.529 | 15.013 | 140.120 | 0.000 | 92.092 | 1,018.388 | 0.000 |
| 4 | 110.095 | 227.070 | 67.433 | 129.636 | 21.389 | 371.512 | 140.371 | 1,067.505 | 26.423 | 141.196 | 657.815 | 16.514 | 145.875 | 0.000 | 79.681 | 1,067.505 | 0.000 |
| 5 | 118.902 | 243.750 | 71.341 | 136.738 | 26.145 | 371.512 | 142.683 | 1,111.070 | 28.537 | 148.628 | 689.633 | 17.835 | 148.628 | 0.000 | 77.810 | 1,111.070 | 0.000 |
| 6 | 127.225 | 259.540 | 73.791 | 142.492 | 30.216 | 371.512 | 142.492 | 1,147.268 | 30.534 | 155.215 | 717.551 | 19.084 | 148.090 | 0.000 | 76.794 | 1,147.268 | 0.000 |
| 7 | 134.859 | 273.764 | 75.521 | 146.996 | 33.452 | 371.512 | 140.253 | 1,176.357 | 32.366 | 160.482 | 739.027 | 20.229 | 145.378 | 0.000 | 78.876 | 1,176.357 | 0.000 |
| 8 | 141.602 | 286.036 | 76.465 | 150.098 | 35.718 | 371.512 | 135.938 | 1,197.368 | 33.984 | 164.258 | 753.322 | 21.240 | 140.469 | 0.000 | 84.095 | 1,197.368 | 0.000 |
| 9 | 147.266 | 296.004 | 76.578 | 151.684 | 36.896 | 371.512 | 129.594 | 1,209.535 | 35.344 | 166.410 | 759.892 | 22.090 | 133.423 | 0.000 | 92.376 | 1,209.535 | 0.000 |
| 10 | 152.420 | 304.840 | 76.210 | 152.420 | 36.896 | 371.512 | 121.936 | 1,216.235 | 36.581 | 167.662 | 762.101 | 22.863 | 124.985 | 0.000 | 102.044 | 1,216.235 | 0.000 |

Period-11 NOPAT is $293.577 million. At `R = 14.00%`, 21.43% is reinvested, producing $62.909 million of net investment and $230.667 million of owner cash flow. Terminal value is $3,649.799 million.

| Valuation bridge | Value |
|---|---:|
| PV periods 1–10 | $797.795 |
| PV terminal value | $1,497.176 |
| Excess assets | $810.788 |
| Equity value | $3,105.759 |
| Unfloored/floored value per share | **$23.99 / $23.99 D** |

## Outcome 3 — Suite Displacement

Probability: **0.15 J**. Integrated source-code and cloud suites remove Artifactory’s customer captivity. Period-1 revenue is essentially equal to the annualized Q3 run rate, but subsequent contraction and pricing pressure reduce deferred-revenue funding before costs can fully resize.

### Income and owner-cash-flow schedule

| Period | Revenue | Growth driver | Gross profit | R&D | S&M | G&A | SBC included | Operating income | Cash tax | Normalized NI common | D&A | Capex | WC investment | Other reinvestment | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 716.565 | 5.00% | 566.087 | 231.952 | 255.742 | 107.055 | 157.644 | (28.663) | 5.374 | (34.037) | 15.764 | 8.599 | (5.385) | 5.165 | (26.651) | (24.379) |
| 2 | 716.565 | 0.00% | 558.921 | 224.966 | 248.039 | 103.830 | 146.896 | (17.914) | 5.374 | (23.288) | 13.256 | 8.241 | 33.858 | (5.374) | (46.756) | (39.123) |
| 3 | 695.069 | (3.00%) | 535.203 | 211.440 | 233.126 | 97.588 | 132.063 | (6.951) | 5.213 | (12.164) | 10.426 | 7.646 | 40.683 | (7.631) | (42.435) | (32.481) |
| 4 | 681.167 | (2.00%) | 517.687 | 200.570 | 221.141 | 92.571 | 119.204 | 3.406 | 5.109 | (1.703) | 7.833 | 7.152 | 36.599 | (6.568) | (31.052) | (21.742) |
| 5 | 681.167 | 0.00% | 510.875 | 193.928 | 213.818 | 89.505 | 108.987 | 13.623 | 5.109 | 8.515 | 5.449 | 6.812 | 32.185 | (5.109) | (19.924) | (12.761) |
| 6 | 687.979 | 1.00% | 515.984 | 190.501 | 210.040 | 87.924 | 99.069 | 27.519 | 5.160 | 22.359 | 5.779 | 6.880 | 14.442 | (2.139) | 8.955 | 5.247 |
| 7 | 698.298 | 1.50% | 523.724 | 187.912 | 207.185 | 86.729 | 89.382 | 41.898 | 5.237 | 36.661 | 6.145 | 6.983 | 14.139 | (1.906) | 23.590 | 12.642 |
| 8 | 712.264 | 2.00% | 534.198 | 186.115 | 205.203 | 85.899 | 79.774 | 56.981 | 5.342 | 51.639 | 6.553 | 7.123 | 14.058 | (1.704) | 38.715 | 18.979 |
| 9 | 726.510 | 2.00% | 544.882 | 184.170 | 203.059 | 85.002 | 69.745 | 72.651 | 5.449 | 67.202 | 6.974 | 7.265 | 14.670 | (1.795) | 54.037 | 24.232 |
| 10 | 741.040 | 2.00% | 555.780 | 182.074 | 200.748 | 84.034 | 59.283 | 88.925 | 13.394 | 75.531 | 7.410 | 7.410 | 15.300 | (1.889) | 62.119 | 25.482 |

### Operating balance sheet

| Period | Operating cash | AR | Prepaids/other | Contract costs | Fixed/intangibles | Goodwill | ROU asset | Total assets | AP | Accrued | Deferred revenue | Other liabilities | Lease liability | Debt | Operating equity | L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 71.657 | 157.644 | 46.577 | 85.988 | 30.322 | 371.512 | 107.485 | 871.185 | 17.198 | 98.886 | 444.271 | 10.748 | 111.068 | 0.000 | 189.014 | 871.185 | 0.000 |
| 2 | 71.657 | 159.436 | 44.785 | 80.614 | 25.306 | 371.512 | 100.319 | 853.629 | 17.018 | 95.661 | 413.817 | 10.748 | 103.902 | 0.000 | 212.482 | 853.629 | 0.000 |
| 3 | 69.507 | 156.390 | 41.704 | 72.982 | 22.526 | 371.512 | 90.359 | 824.981 | 16.334 | 89.664 | 371.862 | 10.426 | 93.834 | 0.000 | 242.861 | 824.981 | 0.000 |
| 4 | 68.117 | 154.966 | 39.167 | 66.414 | 21.845 | 371.512 | 81.740 | 803.760 | 15.837 | 84.805 | 335.475 | 10.218 | 85.146 | 0.000 | 272.279 | 803.760 | 0.000 |
| 5 | 68.117 | 156.668 | 37.464 | 61.305 | 23.207 | 371.512 | 74.928 | 793.202 | 15.667 | 81.740 | 306.525 | 10.218 | 78.334 | 0.000 | 300.718 | 793.202 | 0.000 |
| 6 | 68.798 | 158.235 | 37.151 | 59.166 | 24.308 | 371.512 | 70.174 | 789.344 | 15.686 | 79.806 | 295.831 | 10.320 | 73.201 | 0.000 | 314.501 | 789.344 | 0.000 |
| 7 | 69.830 | 160.609 | 37.010 | 57.260 | 25.146 | 371.512 | 65.640 | 787.007 | 15.782 | 78.209 | 286.302 | 10.474 | 68.294 | 0.000 | 327.945 | 787.007 | 0.000 |
| 8 | 71.226 | 163.821 | 37.038 | 55.557 | 25.716 | 371.512 | 61.255 | 786.124 | 15.955 | 76.925 | 277.783 | 10.684 | 63.534 | 0.000 | 341.244 | 786.124 | 0.000 |
| 9 | 72.651 | 167.097 | 37.052 | 53.762 | 26.006 | 371.512 | 56.668 | 784.748 | 16.129 | 75.557 | 268.809 | 10.898 | 58.557 | 0.000 | 354.800 | 784.748 | 0.000 |
| 10 | 74.104 | 170.439 | 37.052 | 51.873 | 26.006 | 371.512 | 51.873 | 782.859 | 16.303 | 74.104 | 259.364 | 11.116 | 53.355 | 0.000 | 368.618 | 782.859 | 0.000 |

Period-11 NOPAT is $77.854 million. With no terminal moat, `R = r = 9.32%`; 32.19% is reinvested, producing $25.060 million of net investment and $52.793 million of owner cash flow. Terminal value is $835.340 million.

| Valuation bridge | Value |
|---|---:|
| PV periods 1–10 | $(43.903) |
| PV terminal value | $342.663 |
| Excess assets | $810.788 |
| Equity value | $1,109.548 |
| Unfloored/floored value per share | **$8.57 / $8.57 D** |

## Outcome 4 — Trust Fracture

Probability: **0.10 J**. A material security or reliability failure breaks trust in Artifactory as a system of record. Period-1 revenue is 12.82% below the annualized Q3 run rate, followed by another contraction before a slow recovery without a terminal moat.

### Income and owner-cash-flow schedule

| Period | Revenue | Growth driver | Gross profit | R&D | S&M | G&A | SBC included | Operating income | Cash tax | Normalized NI common | D&A | Capex | WC investment | Other reinvestment | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 624.770 | (10.00%) | 474.826 | 214.421 | 236.413 | 98.964 | 137.449 | (74.972) | 4.686 | (79.658) | 13.745 | 8.747 | 59.300 | (5.851) | (128.109) | (117.187) |
| 2 | 562.293 | (10.00%) | 425.937 | 186.948 | 206.123 | 86.284 | 116.676 | (53.418) | 4.217 | (57.635) | 10.402 | 7.591 | 48.498 | (11.714) | (91.607) | (76.653) |
| 3 | 534.179 | (5.00%) | 403.305 | 171.872 | 189.500 | 79.326 | 104.165 | (37.393) | 4.006 | (41.399) | 8.013 | 6.944 | 33.274 | (7.169) | (66.435) | (50.851) |
| 4 | 534.179 | 0.00% | 401.969 | 166.143 | 183.183 | 76.681 | 97.488 | (24.038) | 4.006 | (28.044) | 6.143 | 6.677 | 24.172 | (4.006) | (48.744) | (34.129) |
| 5 | 550.204 | 3.00% | 412.653 | 165.226 | 182.173 | 76.258 | 93.535 | (11.004) | 4.127 | (15.131) | 4.402 | 6.602 | 21.159 | (2.564) | (35.926) | (23.010) |
| 6 | 572.212 | 4.00% | 433.737 | 168.265 | 185.523 | 77.661 | 88.121 | 2.289 | 4.292 | (2.003) | 4.807 | 6.638 | 11.999 | (0.308) | (15.525) | (9.095) |
| 7 | 595.101 | 4.00% | 455.847 | 171.282 | 188.849 | 79.053 | 82.124 | 16.663 | 4.463 | 12.200 | 5.237 | 6.665 | 13.124 | (0.412) | (1.941) | (1.040) |
| 8 | 615.929 | 3.50% | 476.729 | 173.433 | 191.221 | 80.046 | 75.143 | 32.028 | 4.619 | 27.409 | 5.667 | 6.652 | 14.628 | (0.756) | 12.551 | 6.153 |
| 9 | 634.407 | 3.00% | 496.106 | 174.678 | 192.593 | 80.620 | 67.247 | 48.215 | 4.758 | 43.457 | 6.090 | 6.598 | 15.980 | (1.096) | 28.066 | 12.586 |
| 10 | 650.267 | 2.50% | 513.711 | 174.987 | 192.934 | 80.763 | 58.524 | 65.027 | 4.877 | 60.150 | 6.503 | 6.503 | 17.145 | (1.427) | 44.432 | 18.226 |

### Operating balance sheet

| Period | Operating cash | AR | Prepaids/other | Contract costs | Fixed/intangibles | Goodwill | ROU asset | Total assets | AP | Accrued | Deferred revenue | Other liabilities | Lease liability | Debt | Operating equity | L+E | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 62.477 | 143.697 | 43.734 | 74.972 | 32.490 | 371.512 | 99.963 | 828.846 | 14.994 | 93.716 | 362.367 | 9.372 | 103.087 | 0.000 | 245.310 | 828.846 | 0.000 |
| 2 | 56.229 | 130.733 | 37.955 | 63.258 | 29.678 | 371.512 | 84.344 | 773.710 | 13.354 | 81.533 | 303.638 | 8.434 | 87.155 | 0.000 | 279.594 | 773.710 | 0.000 |
| 3 | 53.418 | 125.532 | 34.722 | 56.089 | 28.610 | 371.512 | 74.785 | 744.667 | 12.553 | 74.785 | 267.089 | 8.013 | 77.456 | 0.000 | 304.771 | 744.667 | 0.000 |
| 4 | 53.418 | 126.867 | 33.386 | 52.082 | 29.144 | 371.512 | 69.443 | 735.853 | 12.420 | 72.114 | 245.722 | 8.013 | 72.114 | 0.000 | 325.471 | 735.853 | 0.000 |
| 5 | 55.020 | 132.049 | 33.012 | 49.518 | 31.345 | 371.512 | 66.024 | 738.481 | 12.655 | 71.527 | 231.086 | 8.253 | 68.776 | 0.000 | 346.186 | 738.481 | 0.000 |
| 6 | 57.221 | 138.475 | 33.188 | 49.210 | 33.176 | 371.512 | 64.088 | 746.871 | 13.046 | 72.099 | 226.596 | 8.583 | 66.606 | 0.000 | 359.941 | 746.871 | 0.000 |
| 7 | 59.510 | 145.205 | 33.326 | 48.798 | 34.604 | 371.512 | 61.890 | 754.845 | 13.449 | 72.602 | 221.377 | 8.927 | 64.152 | 0.000 | 374.338 | 754.845 | 0.000 |
| 8 | 61.593 | 151.519 | 33.260 | 48.042 | 35.590 | 371.512 | 59.129 | 760.645 | 13.797 | 72.680 | 214.343 | 9.239 | 61.100 | 0.000 | 389.486 | 760.645 | 0.000 |
| 9 | 63.441 | 157.333 | 32.989 | 46.946 | 36.097 | 371.512 | 55.828 | 764.146 | 14.084 | 72.322 | 205.548 | 9.516 | 57.477 | 0.000 | 405.199 | 764.146 | 0.000 |
| 10 | 65.027 | 162.567 | 32.513 | 45.519 | 36.097 | 371.512 | 52.021 | 765.256 | 14.306 | 71.529 | 195.080 | 9.754 | 53.322 | 0.000 | 421.265 | 765.256 | 0.000 |

Period-11 NOPAT is $56.931 million. With no terminal moat, `R = r = 9.32%`; 32.19% is reinvested, producing $18.325 million of net investment and $38.606 million of owner cash flow. Terminal value is $610.847 million.

| Valuation bridge | Value |
|---|---:|
| PV periods 1–10 | $(275.000) |
| PV terminal value | $250.574 |
| Excess assets | $810.788 |
| Equity value | $786.362 |
| Unfloored/floored value per share | **$6.07 / $6.07 D** |

## Outcome 5 — Capital Reset

Probability: **0.05 J**. This is a restructuring, distressed sale or liquidation outcome rather than a going concern. No defensible liquidation appraisal exists, and the outcome’s cause requires operating and capital-allocation failure severe enough to exhaust the current protection.

| Valuation-date-equivalent recovery bridge | Value | Status |
|---|---:|---|
| Starting excess assets | $810.788 | D |
| Cumulative operating losses, failed acquisitions or repurchases before resolution | $(750.000) | J |
| Contract exits, severance, legal, advisory and other resolution claims | $(160.788) | J |
| Unfloored common-equity recovery | $(100.000) | D |
| Unfloored per share | $(0.77) | D |
| Floored common-equity recovery per share | **$0.00** | D |

The bridge is not an asset appraisal. It only makes the zero floor explicit. Because common recovery is zero, the unknown event date does not alter the floored present value.

# Material assumptions

## Model-wide assumptions

| Assumption | Value and outcomes | Status | Evidence and treatment |
|---|---|---:|---|
| Period-1 construction | All going concerns: `37/92 × $184.0m Q4 2026 revenue + 328/365 × scenario FY2027 revenue` | D | Management’s Q4 revenue guidance was $183–185 million and FY2026 guidance was $680–682 million; midpoints are used without adjustment. [JFrog, “Third Quarter 2026 Results,” outlook section](https://investors.jfrog.com/news/news-details/2026/JFrog-Announces-Third-Quarter-2026-Results/default.aspx), lines headed “Fourth Quarter and Fiscal Year 2026 Outlook,” retrieved 2026-11-24. |
| FY2026 revenue anchor | $681.000 million | S/D | Midpoint of management’s $680–682 million guidance. Same source and location as above. |
| Latest-quarter run rate | $179.170m × 4 = $716.680m | S/D | Q3 revenue is from JFrog’s 10-Q, Note 3, p. 11, and earnings release financial highlights. [SEC filing](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), retrieved 2026-11-24. |
| Cash after latest balance sheet | No unreported change is added from September 30 through November 24 | J | No later balance sheet or cash-flow statement was public. The model holds September 30 liquidity constant rather than inventing Q4 cash generation. This may overstate or understate excess assets. |
| Excess assets | `$880.888m liquidity − $68.100m operating cash − $2.000m repatriation reserve = $810.788m` | S/D/J | Cash and investments were $75.187m and $805.701m on September 30, 2026. Minimum operating cash is 10% of FY2026 revenue, a judgment. The $2m reserve equals the company’s estimate of tax on $25.9m of indefinitely reinvested foreign earnings. [Q3 10-Q, balance sheet p. 3](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm); [2025 10-K, Note 14 pp. 94–96](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm); retrieved 2026-11-24. No amount is asserted to be legally trapped beyond this reserve. |
| Share count | 129.461337 million, constant | S/J | Latest reported Q3 diluted weighted-average count, 10-Q Note 11, pp. 18–20. It is held constant as instructed. SBC remains an expense, so the model does not both expense SBC and increase shares. |
| Debt and `L` | Debt $0; invested capital $197.260m; `L = 0%` | D | No interest-bearing debt appears on the September 30 balance sheet. Invested capital is `$1,010.048m equity − ($880.888m liquidity − $68.100m operating cash)`. Q3 10-Q, balance sheet p. 3. |
| Interest | Zero in all going-concern periods | D | Opening debt and modeled borrowing are zero. Interest income on excess cash and investments is removed because those assets are added separately. |
| Owner cash flow | `normalized NI common + D&A − capex − WC investment − other reinvestment + net borrowing` | D | Applied directly. SBC is not added back. |
| Operating leases | Operating, not financing | J | Rent remains in operating expenses; ROU assets and lease liabilities are rolled as operating balances. The filing classifies the arrangements as operating leases and reports $112.014m of lease liabilities. Q3 10-Q, balance sheet p. 3 and Note 9 pp. 16–17. |
| Purchase commitments | Operating | J | Hosting, software and service commitments support operations and are not debt. The $245.044m disclosed obligation informs downside rigidity but is not added as financing debt. Q3 10-Q, Note 10 p. 17. |
| Pension | None modeled | D | No material pension obligation was disclosed in the reviewed filings. |
| Other liabilities | Operating | J | Accrued and other liabilities arise from operations and are included in working capital. |
| Opex allocation | R&D 39%, S&M 43%, G&A 18% of forecast opex | D/J | Rounded Q3 mix derived from R&D $56.353m, S&M $62.632m and G&A $25.516m. Q3 10-Q, statement of operations p. 4. Operating margin, not the allocation, controls total opex. |
| Normalization | Excludes acquisition transaction costs and unusual refundable R&D credits; retains SBC and recurring amortization | J | Research identified both items as non-recurring or uncertain. SBC and D&A remain economic costs. |
| Acquisitions | No acquisition spending in IDs 1–4 | J | No acquisition is necessary to the middle case. A future acquisition would reduce value unless its return exceeded the modeled return on capital. |
| Long-term growth `g` | 3.00% | J | Nominal perpetual-growth judgment. Period-10 growth is 4.0%, 3.5%, 2.0% and 2.5% in IDs 1–4, respectively. |
| Terminal cash tax | 15.00% | J | Blends the 12% Israeli PTE rate with foreign taxes and possible benefit erosion. The ordinary Israeli rate is 23%; JFrog reports PTE eligibility and a 12% rate. [2025 10-K, Note 14 pp. 94–96](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), retrieved 2026-11-24. |
| Forecast cash tax | 0.75% of revenue foreign-tax floor plus 12% of positive operating income after Israeli NOL use | J | JFrog reported $4.639m current foreign tax expense in 2025 and no current Israeli tax, while foreign subsidiaries remain separately taxed. The 0.75% floor is a simplifying judgment. |
| NOL | Opening Israeli NOL $239.700m; used against positive operating income | S/J | The NOL was disclosed at December 31, 2025 and carries forward indefinitely. No benefit is assigned to the U.S. state NOL. 2025 10-K, Note 14 pp. 95–96. Ending modeled Israeli NOL is zero in IDs 1–3 and $75.478m in ID 4; the remaining ID 4 benefit is not separately added to terminal value. |
| Historical ROIC | `(TTM operating loss $49.351m) / average invested capital $216.739m = −22.77%` | D | Average invested capital uses FY2025 $236.217m and September 2026 $197.260m after deducting excess liquidity. Leases are treated as operating. This is a loss-period GAAP measure, not a normalized return. |
| Terminal-margin benchmark | U.S. system/application software: 32.98% pre-tax unadjusted operating margin; 7.83% SBC/revenue | S | Damodaran, “Margins by Sector (US),” January 2026 data, Software (System & Application), 309 firms. [Dataset](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html), retrieved 2026-11-24. |
| Terminal-return benchmark | U.S. system/application software normalized ten-year ROIC 22.95% | S | Damodaran, “Return on Capital by Sector (US),” January 2026 data, Software (System & Application), 309 firms. [Dataset](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), retrieved 2026-11-24. |

## Revenue paths

Period-1 “growth” is the FY2027 growth assumption used in the calendar blend; periods 2–10 are period-over-period growth.

| ID | FY2027 driver | Periods 2–10 growth | Evidence and rationale |
|---|---:|---|---|
| 1 | 22.0% | 20%, 18%, 16%, 14%, 12%, 10%, 8%, 6%, 4% | JFrog’s Q3 revenue grew 31%, cloud grew 60%, NDR was 124%, Enterprise+ was 61% of revenue, and RPO grew 60%. These establish current momentum, not the forecast. The path is a judgment that broader platform adoption succeeds but fades toward 3% terminal growth. [JFrog Q3 results, financial and operating highlights](https://investors.jfrog.com/news/news-details/2026/JFrog-Announces-Third-Quarter-2026-Results/default.aspx), retrieved 2026-11-24. |
| 2 | 16.0% | 14%, 12%, 10%, 8%, 7%, 6%, 5%, 4%, 3.5% | Current 97% gross retention and repository migration costs support persistence, while absent product-level security or AI economics support slower growth. Gross retention is from JFrog’s Q3 call, prepared remarks pp. 7–9. [Transcript](https://s21.q4cdn.com/528621000/files/content_files/JFrog-Third-Quarter-2026-Financial-Results-Conference-Call_Transcript_Corrected.pdf), retrieved 2026-11-24. |
| 3 | 5.0% | 0%, (3%), (2%), 0%, 1%, 1.5%, 2%, 2%, 2% | JFrog identifies GitHub, GitLab, hyperscalers, bundling and free products as competitive risks. GitLab’s July 2026 quarter grew 21% with 117% dollar-based retention, demonstrating an active consolidation competitor, not proving JFrog displacement. [JFrog 2025 10-K, Item 1 and Item 1A pp. 15–27](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm); [GitLab Q2 FY2027 10-Q, MD&A pp. 31–40](https://www.sec.gov/Archives/edgar/data/1653482/000162828026059943/gtlb-20260731.htm); retrieved 2026-11-24. |
| 4 | (10.0%) | (10%), (5%), 0%, 3%, 4%, 4%, 3.5%, 3%, 2.5% | JFrog disclosed previously exploited vulnerabilities in self-managed and hybrid environments. OpenAI documented an administrator-level Artifactory compromise and outage, but also described an unusually permissive configuration. The financial magnitude is therefore judgmental. [JFrog Q3 10-Q, Item 1A pp. 46–48](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm); [OpenAI, “OpenAI–Hugging Face Incident Technical Report,” pp. 6–12 and 31–36](https://cdn.openai.com/pdf/67869394-cb91-4c12-888c-5cbd85c7814c/OpenAI-Hugging-Face%20Incident-Technical-Report.pdf); retrieved 2026-11-24. |

## Operating ratios

All entries below are judgments. Values between periods 1, 5 and 10 are linearly interpolated.

| ID | Gross margin P1 / P5 / P10 | Operating margin P1 / P5 / P10 | SBC/revenue P1 / P5 / P10 | Capex/revenue P1 / P5 / P10 | D&A/revenue P1 / P5 / P10 |
|---|---|---|---|---|---|
| 1 | 80.5% / 83.5% / 84.5% | 2.0% / 18.0% / 28.0% | 22.0% / 14.0% / 8.0% | 1.3% / 1.3% / 1.5% | 2.2% / 0.8% / 1.3% |
| 2 | 80.0% / 82.0% / 83.0% | 0.0% / 12.0% / 22.0% | 22.0% / 17.0% / 10.0% | 1.2% / 1.2% / 1.2% | 2.2% / 0.8% / 1.2% |
| 3 | 79.0% / 75.0% / 75.0% | (4.0%) / 2.0% / 12.0% | 22.0% / 16.0% / 8.0% | 1.2% / 1.0% / 1.0% | 2.2% / 0.8% / 1.0% |
| 4 | 76.0% / 75.0% / 79.0% | (12.0%) / (2.0%) / 10.0% | 22.0% / 17.0% / 9.0% | 1.4% / 1.2% / 1.0% | 2.2% / 0.8% / 1.0% |

JFrog’s Q3 GAAP gross margin was 79.6%, GAAP operating margin was negative 1.0%, and non-GAAP operating margin was 22.7%. TTM SBC was 25.2% of revenue, with $351.9 million unrecognized at September 30. These sourced points anchor but do not determine the paths. [JFrog Q3 earnings release, financial highlights](https://investors.jfrog.com/news/news-details/2026/JFrog-Announces-Third-Quarter-2026-Results/default.aspx); [Q3 10-Q, Note 11 pp. 18–20](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm); retrieved 2026-11-24.

## Operating-balance-sheet ratios

Each cell gives period 1 / period 5 / period 10 as a percentage of revenue. Intermediate ratios are linearly interpolated.

| ID | Contract costs | Operating cash | AR | Prepaids/other | AP | Accrued | Deferred revenue | Other liabilities | ROU asset | Lease liability |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 12.6% / 12.0% / 10.0% | 10% / 10% / 10% | 21% / 20% / 18% | 6.5% / 6.0% / 5.0% | 2.4% / 2.5% / 2.5% | 13.8% / 12.0% / 10.0% | 65% / 58% / 45% | 1.5% / 1.5% / 1.5% | 15% / 12% / 8% | 15.5% / 12.5% / 8.2% |
| 2 | 12.6% / 11.5% / 10.0% | 10% / 10% / 10% | 21% / 20.5% / 20% | 6.5% / 6.0% / 5.0% | 2.4% / 2.4% / 2.4% | 13.8% / 12.5% / 11.0% | 65% / 58% / 50% | 1.5% / 1.5% / 1.5% | 15% / 12% / 8% | 15.5% / 12.5% / 8.2% |
| 3 | 12.0% / 9.0% / 7.0% | 10% / 10% / 10% | 22% / 23% / 23% | 6.5% / 5.5% / 5.0% | 2.4% / 2.3% / 2.2% | 13.8% / 12.0% / 10.0% | 62% / 45% / 35% | 1.5% / 1.5% / 1.5% | 15% / 11% / 7% | 15.5% / 11.5% / 7.2% |
| 4 | 12.0% / 9.0% / 7.0% | 10% / 10% / 10% | 23% / 24% / 25% | 7.0% / 6.0% / 5.0% | 2.4% / 2.3% / 2.2% | 15.0% / 13.0% / 11.0% | 58% / 42% / 30% | 1.5% / 1.5% / 1.5% | 16% / 12% / 8% | 16.5% / 12.5% / 8.2% |

The opening balances are the September 30, 2026 filing amounts: AR $136.951m, prepaid and other assets $41.803m, contract costs $80.823m, fixed and intangible assets $37.488m, goodwill $371.512m, ROU assets $109.291m, AP $15.478m, accrued liabilities $88.780m, deferred revenue $422.626m, other liabilities $9.810m and lease liabilities $112.014m. [JFrog Q3 10-Q, balance sheet p. 3](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), retrieved 2026-11-24.

Deferred contract costs are handled as a separate reinvestment asset. Because commission amortization is already in net income, subtracting the change in the asset is equivalent to adding back amortization and subtracting gross additions. Negative other reinvestment in the downside outcomes is therefore an asset unwind, not a cash acquisition.

“Operating equity” is the balancing residual after excess cash is removed. It is not forecast GAAP retained earnings; negative values in ID 1 do not signify insolvency because customer advance billings create negative operating working capital.

## Terminal economics and return comparison

| Measure | Value | Status |
|---|---:|---:|
| Discount rate `r` | 9.32% | D |
| JFrog TTM GAAP ROIC | (22.77%) | D |
| ID 1 `R`; period-11 NOPAT reinvested | 18.00%; 16.67% | J/D |
| ID 2 `R`; period-11 NOPAT reinvested | 14.00%; 21.43% | J/D |
| IDs 3–4 `R`; period-11 NOPAT reinvested | 9.32%; 32.19% | D |

IDs 1 and 2 use returns below the sector’s 22.95% normalized ten-year ROIC benchmark. ID 1 receives the larger excess return because the weighed outcome includes a broader structural control-plane moat. ID 2 receives a smaller excess return because only the embedded artifact-system customer captivity persists. IDs 3 and 4 have no terminal moat, so `R = r`.

## Sensitivity construction

- `r − 100 bp` and `r + 100 bp` rerun the complete valuation. For IDs 3–4, `R` changes with `r` because their terminal return equals the discount rate.
- “Without new borrowing” sets `L = 0`; it equals the base case because current debt and base `L` are already zero.
- “Ratios held at the pre-fade year” holds period-5 operating margin, capex/revenue, D&A/revenue and all working-capital ratios through periods 6–10 and terminal value. Revenue growth is unchanged.
- Existing debt refinancing is immaterial because there is no debt.
- Negative owner cash flow is borne by owners and discounted at `r`; no shares are issued.

## Limitations

- JFrog reports one segment and no product revenue, attach rate, cohort margin or product-level reinvestment. Every outcome-level revenue and margin split is therefore a judgment.
- Period-1 operating balances begin from September 30 because no November balance sheet exists. Holding those balances unchanged to the valuation date introduces a two-month timing limitation.
- Excess assets use a 10%-of-revenue operating cash reserve. A different liquidity requirement changes every outcome dollar-for-dollar.
- Forecast deferred revenue is especially important because advance billing makes current reported cash flow unusually strong. Contract duration or billing-cadence changes could make the ratio paths wrong even if revenue is correct.
- The tax model does not allocate income by jurisdiction and does not separately value the remaining ID 4 NOL in terminal value.
- Goodwill is held constant in the going-concern balance sheets. An impairment would reduce book equity but would not itself be a cash outflow; any associated operating deterioration belongs in the outcomes.
- No acquisition spending is assumed in IDs 1–4. Acquisitions or repurchases after September 30 would reduce excess assets unless offset by incremental cash flow.
- The Capital Reset recovery is a judgmental zero floor, not a liquidation valuation based on bids for intellectual property or customer contracts.
- Terminal value remains material: 66% of ID 1 operating value, 65% of ID 2, and more than all operating value in IDs 3–4 because their explicit-period cash flow is negative or small.
- No stock price, analyst target, consensus forecast or reverse DCF was used.

| Persistence: ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| 1 | 28.0% J | Damodaran U.S. system/application software unadjusted operating margin 32.98%; JFrog is modeled below it | Structural artifact-policy, security and governance control-plane customer captivity and strategic position | 18.00% J | Damodaran system/application software normalized ten-year ROIC 22.95%; judgmental haircut |
| 2 | 22.0% J | Same 32.98% sector benchmark, with a larger haircut for narrower scope | Structural embedded artifact-system customer captivity; no broader control-plane moat | 14.00% J | Same 22.95% normalized sector ROIC; larger judgmental haircut |
| 3 | 12.0% J | Sector benchmark is 32.98%; competitive impairment supports a much lower judgmental margin | None | 9.32% D | None; set equal to `r` |
| 4 | 10.0% J | Sector benchmark is 32.98%; remediation and lost trust support a much lower judgmental margin | None | 9.32% D | None; set equal to `r` |

| Sensitivities: ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| 1 | $48.81 | $35.57 | $41.12 | $31.84 |
| 2 | $27.86 | $21.20 | $23.99 | $17.77 |
| 3 | $9.20 | $8.08 | $8.57 | $5.92 |
| 4 | $6.49 | $5.76 | $6.07 | $3.26 |
| 5 | $0.00 | $0.00 | $0.00 | $0.00 |

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Platform Control Plane | 0.40 J | $41.12 D |
| 2 | Durable Specialist | 0.30 J | $23.99 D |
| 3 | Suite Displacement | 0.15 J | $8.57 D |
| 4 | Trust Fracture | 0.10 J | $6.07 D |
| 5 | Capital Reset | 0.05 J | $0.00 D |
|  | **Probability-weighted fair value per share** | **1.00** | **$25.54 D** |