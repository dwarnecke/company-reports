**Constants** | `r = 0.0934 = 0.0493 + 0.0441` exactly | 10-year nominal Treasury par yield **4.93%**, November 30, 2026 | Damodaran implied U.S. equity risk premium **4.41%**, November 1, 2026, trailing 12 months with adjusted payout | Valuation date **November 30, 2026** | **389.0 million** diluted common shares | Estimated excess assets **$5,039.575 million** in A–D | `L = 6,363 / 13,488 = 0.4717526690391459074733096085` | Schedules in **USD billions**, except percentages and USD per share. [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, November 1 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Adobe, Q3 FY2026 earnings release, Q4 diluted-share assumption](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm) · [Adobe, Q3 FY2026 Form 10-Q, balance sheet and Note 14](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

## Outcome schedules and values

**Probability-weighted value is $374.34 per diluted common share.** Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. All cash flows occur at period end. The scenario names and probabilities carry forward from weigh. Public sources were retrieved November 30, 2026. The schedules are derived from the filed inputs and judgments below. The [decimal PowerShell model](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/03-model-dcf.ps1) checks the opening filed balance, every forecast balance sheet and the probability total.

Adobe reports one segment. The revenue schedule uses its **Creative & Marketing Professionals** and **Business Professionals & Consumers** subscription disclosures, with **Other** as the residual to total segment revenue. **Admin** includes G&A and separately presented operating-expense amortization. Net income to common includes SBC expense. In the cash-flow schedules, a negative working-capital investment releases cash and a negative net borrowing figure repays debt. **Other reinvestment** is the sum of capitalized commissions and cash acquisitions. [Adobe, Q3 FY2026 Form 10-Q, pp. 4 and 8, Notes 2 and 15, and Item 2, Revenue](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

The operating balance sheets present net working capital and net other operating assets. In each row, invested capital equals the displayed operating asset balances plus **$1.000 billion of operating cash** and **$1.720 billion of other net operating assets**. Debt plus operating book equity equals invested capital. The script also checks gross assets against gross claims. It holds other operating assets at **$3.435 billion**, other operating liabilities at **$1.715 billion**, and sets non-commission current operating assets to `3,229 / 25,970 × revenue`. Current operating liabilities are those assets less net working capital. Rounding can cause small differences in displayed sums.

| Common opening operating balance sheet, November 30, 2026 estimate | Net WC | PP&E | Intangibles | Commissions | Goodwill | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A–D | −7.535 | 1.865 | 1.008 | 0.830 | 14.258 | 13.146 | 6.363 | 6.783 |

### A · Workflow Retention · 0.55

**$385.02 per share, both unfloored and floored.** The PV of explicit owner cash flow is **$66.629 billion**, terminal PV is **$78.106 billion**, and excess assets bring equity value to **$149.774 billion**. Core renewals and tier upgrades drive growth. As seat and price contributions mature, revenue growth falls from 9.75% to 3.12%. Subscription delivery costs ease after period 3, and R&D, sales and overhead grow more slowly than revenue.

| P | Creative | Business | Other | Revenue | Growth % | Gross profit | R&D | Sales | Admin | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.955 | 8.401 | 0.840 | 29.196 | 9.75 | 25.827 | 5.430 | 8.000 | 2.102 | 10.295 | 35.26 | 0.286 | 2.202 | 7.807 |
| 2 | 21.442 | 9.236 | 0.813 | 31.492 | 7.86 | 27.862 | 5.810 | 8.566 | 2.275 | 11.210 | 35.60 | 0.288 | 2.403 | 8.519 |
| 3 | 22.836 | 10.021 | 0.797 | 33.654 | 6.87 | 29.766 | 6.159 | 9.087 | 2.440 | 12.081 | 35.90 | 0.290 | 2.594 | 9.197 |
| 4 | 24.092 | 10.773 | 0.781 | 35.646 | 5.92 | 31.590 | 6.470 | 9.535 | 2.575 | 13.010 | 36.50 | 0.288 | 2.799 | 9.923 |
| 5 | 25.176 | 11.473 | 0.773 | 37.422 | 4.98 | 33.222 | 6.736 | 9.917 | 2.694 | 13.875 | 37.08 | 0.286 | 2.990 | 10.600 |
| 6 | 26.234 | 12.150 | 0.773 | 39.157 | 4.63 | 34.801 | 7.001 | 10.337 | 2.811 | 14.651 | 37.42 | 0.280 | 3.162 | 11.210 |
| 7 | 27.257 | 12.794 | 0.781 | 40.832 | 4.28 | 36.325 | 7.252 | 10.739 | 2.924 | 15.411 | 37.74 | 0.273 | 3.330 | 11.807 |
| 8 | 28.238 | 13.395 | 0.788 | 42.422 | 3.89 | 37.775 | 7.483 | 11.115 | 3.029 | 16.148 | 38.07 | 0.267 | 3.494 | 12.387 |
| 9 | 29.170 | 13.945 | 0.796 | 43.911 | 3.51 | 39.136 | 7.693 | 11.461 | 3.126 | 16.855 | 38.38 | 0.262 | 3.650 | 12.942 |
| 10 | 30.045 | 14.433 | 0.804 | 45.282 | 3.12 | 40.392 | 7.879 | 11.773 | 3.215 | 17.524 | 38.70 | 0.259 | 3.798 | 13.467 |

| P | D&A | Capex | WC investment | Commissions | Acquisitions | Net investment | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.815 | 0.277 | −0.581 | 0.350 | 0.146 | −0.623 | −0.294 | 8.136 | 7.441 |
| 2 | 0.811 | 0.304 | −0.591 | 0.378 | 0.150 | −0.570 | −0.269 | 8.821 | 7.378 |
| 3 | 0.848 | 0.330 | −0.547 | 0.404 | 0.151 | −0.510 | −0.241 | 9.466 | 7.242 |
| 4 | 0.887 | 0.353 | −0.503 | 0.428 | 0.151 | −0.458 | −0.216 | 10.166 | 7.112 |
| 5 | 0.840 | 0.374 | −0.440 | 0.449 | 0.150 | −0.307 | −0.145 | 10.762 | 6.886 |
| 6 | 0.876 | 0.392 | −0.453 | 0.470 | 0.157 | −0.311 | −0.147 | 11.374 | 6.656 |
| 7 | 0.911 | 0.408 | −0.435 | 0.490 | 0.163 | −0.285 | −0.134 | 11.958 | 6.400 |
| 8 | 0.943 | 0.424 | −0.411 | 0.509 | 0.170 | −0.251 | −0.118 | 12.520 | 6.129 |
| 9 | 0.949 | 0.439 | −0.382 | 0.527 | 0.176 | −0.189 | −0.089 | 13.042 | 5.839 |
| 10 | 0.973 | 0.453 | −0.348 | 0.543 | 0.181 | −0.144 | −0.068 | 13.543 | 5.545 |

| P | Net WC | PP&E | Intangibles | Commissions | Goodwill | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −8.116 | 1.885 | 0.830 | 0.850 | 14.353 | 12.523 | 6.069 | 6.454 |
| 2 | −8.707 | 1.915 | 0.702 | 0.872 | 14.450 | 11.952 | 5.800 | 6.152 |
| 3 | −9.255 | 1.956 | 0.577 | 0.896 | 14.549 | 11.442 | 5.559 | 5.883 |
| 4 | −9.758 | 2.004 | 0.450 | 0.921 | 14.647 | 10.984 | 5.343 | 5.641 |
| 5 | −10.198 | 2.060 | 0.403 | 0.947 | 14.744 | 10.677 | 5.198 | 5.479 |
| 6 | −10.651 | 2.119 | 0.357 | 0.975 | 14.846 | 10.366 | 5.051 | 5.314 |
| 7 | −11.086 | 2.180 | 0.311 | 1.003 | 14.952 | 10.081 | 4.917 | 5.164 |
| 8 | −11.496 | 2.244 | 0.267 | 1.033 | 15.063 | 9.830 | 4.799 | 5.031 |
| 9 | −11.878 | 2.309 | 0.249 | 1.064 | 15.177 | 9.641 | 4.709 | 4.931 |
| 10 | −12.226 | 2.377 | 0.236 | 1.095 | 15.294 | 9.497 | 4.642 | 4.855 |

### B · Paid AI Platform · 0.20

**$547.57 per share, both unfloored and floored.** Explicit cash-flow PV is **$81.317 billion**, terminal PV is **$126.647 billion**, and equity value including excess assets is **$213.003 billion**. Repeatable paid production deployments lift growth through period 3. Implementation and inference initially absorb much of the additional revenue. Reusable deployments, paid usage and a larger revenue base then improve margins as growth fades.

| P | Creative | Business | Other | Revenue | Growth % | Gross profit | R&D | Sales | Admin | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20.229 | 8.476 | 0.840 | 29.545 | 11.07 | 26.026 | 5.658 | 8.155 | 2.142 | 10.072 | 34.09 | 0.286 | 2.153 | 7.633 |
| 2 | 22.544 | 9.678 | 0.813 | 33.035 | 11.81 | 29.020 | 6.359 | 9.085 | 2.403 | 11.172 | 33.82 | 0.299 | 2.392 | 8.481 |
| 3 | 25.475 | 11.226 | 0.797 | 37.498 | 13.51 | 32.839 | 7.256 | 10.275 | 2.737 | 12.572 | 33.53 | 0.304 | 2.699 | 9.568 |
| 4 | 28.532 | 12.854 | 0.781 | 42.167 | 12.45 | 37.113 | 8.043 | 11.385 | 3.036 | 14.648 | 34.74 | 0.303 | 3.156 | 11.190 |
| 5 | 31.671 | 14.525 | 0.773 | 46.969 | 11.39 | 41.532 | 8.830 | 12.494 | 3.335 | 16.873 | 35.92 | 0.298 | 3.646 | 12.928 |
| 6 | 34.711 | 16.167 | 0.773 | 51.651 | 9.97 | 45.751 | 9.586 | 13.605 | 3.636 | 18.924 | 36.64 | 0.288 | 4.100 | 14.536 |
| 7 | 37.557 | 17.719 | 0.781 | 56.057 | 8.53 | 49.730 | 10.270 | 14.620 | 3.913 | 20.928 | 37.33 | 0.274 | 4.544 | 16.110 |
| 8 | 40.111 | 19.119 | 0.788 | 60.018 | 7.07 | 53.318 | 10.851 | 15.497 | 4.153 | 22.817 | 38.02 | 0.262 | 4.962 | 17.593 |
| 9 | 42.277 | 20.304 | 0.796 | 63.378 | 5.60 | 56.375 | 11.307 | 16.199 | 4.348 | 24.521 | 38.69 | 0.252 | 5.339 | 18.930 |
| 10 | 43.969 | 21.218 | 0.804 | 65.990 | 4.12 | 58.769 | 11.614 | 16.696 | 4.487 | 25.971 | 39.36 | 0.246 | 5.660 | 20.066 |

| P | D&A | Capex | WC investment | Commissions | Acquisitions | Net investment | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.830 | 0.325 | −0.295 | 0.399 | 0.236 | −0.165 | −0.078 | 7.719 | 7.060 |
| 2 | 0.867 | 0.388 | −0.677 | 0.454 | 0.281 | −0.421 | −0.198 | 8.704 | 7.280 |
| 3 | 0.972 | 0.469 | −0.868 | 0.525 | 0.337 | −0.509 | −0.240 | 9.837 | 7.525 |
| 4 | 1.090 | 0.527 | −0.956 | 0.580 | 0.358 | −0.581 | −0.274 | 11.496 | 8.044 |
| 5 | 1.132 | 0.587 | −0.942 | 0.634 | 0.376 | −0.476 | −0.225 | 13.180 | 8.434 |
| 6 | 1.238 | 0.630 | −1.072 | 0.687 | 0.393 | −0.600 | −0.283 | 14.853 | 8.693 |
| 7 | 1.338 | 0.667 | −0.997 | 0.734 | 0.404 | −0.530 | −0.250 | 16.390 | 8.772 |
| 8 | 1.427 | 0.696 | −0.883 | 0.774 | 0.408 | −0.431 | −0.203 | 17.820 | 8.723 |
| 9 | 1.475 | 0.716 | −0.733 | 0.805 | 0.406 | −0.282 | −0.133 | 19.079 | 8.541 |
| 10 | 1.525 | 0.726 | −0.551 | 0.825 | 0.396 | −0.129 | −0.061 | 20.134 | 8.244 |

| P | Net WC | PP&E | Intangibles | Commissions | Goodwill | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −7.830 | 1.924 | 0.860 | 0.895 | 14.412 | 12.981 | 6.285 | 6.696 |
| 2 | −8.507 | 2.010 | 0.771 | 0.973 | 14.594 | 12.561 | 6.087 | 6.474 |
| 3 | −9.375 | 2.130 | 0.697 | 1.066 | 14.814 | 12.052 | 5.847 | 6.205 |
| 4 | −10.331 | 2.261 | 0.620 | 1.155 | 15.046 | 11.471 | 5.573 | 5.898 |
| 5 | −11.273 | 2.402 | 0.621 | 1.235 | 15.291 | 10.995 | 5.348 | 5.647 |
| 6 | −12.345 | 2.546 | 0.615 | 1.312 | 15.546 | 10.395 | 5.065 | 5.330 |
| 7 | −13.342 | 2.692 | 0.601 | 1.385 | 15.808 | 9.865 | 4.815 | 5.050 |
| 8 | −14.224 | 2.836 | 0.578 | 1.451 | 16.074 | 9.434 | 4.612 | 4.822 |
| 9 | −14.957 | 2.975 | 0.569 | 1.508 | 16.337 | 9.152 | 4.479 | 4.673 |
| 10 | −15.508 | 3.107 | 0.555 | 1.554 | 16.595 | 9.024 | 4.418 | 4.605 |

### C · Workflow Displacement · 0.20

**$205.64 per share, both unfloored and floored.** Explicit cash-flow PV is **$40.673 billion**, terminal PV is **$34.281 billion**, and equity value including excess assets is **$79.994 billion**. Existing commitments support early growth. Migration and downgrades subsequently shrink the Creative group, weaken advance-billing finance and compress margins. The remaining specialist, document and enterprise businesses eventually stabilize, with spending adjusted to the smaller revenue base.

| P | Creative | Business | Other | Revenue | Growth % | Gross profit | R&D | Sales | Admin | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.223 | 8.251 | 0.840 | 28.314 | 6.44 | 24.967 | 5.309 | 7.928 | 2.067 | 9.663 | 34.13 | 0.286 | 2.063 | 7.314 |
| 2 | 19.362 | 8.804 | 0.813 | 28.978 | 2.35 | 25.335 | 5.542 | 8.317 | 2.217 | 9.259 | 31.95 | 0.312 | 1.991 | 6.956 |
| 3 | 18.781 | 9.156 | 0.797 | 28.733 | −0.85 | 24.887 | 5.603 | 8.448 | 2.299 | 8.538 | 29.71 | 0.339 | 1.845 | 6.354 |
| 4 | 18.123 | 9.431 | 0.781 | 28.335 | −1.39 | 24.406 | 5.454 | 8.415 | 2.267 | 8.269 | 29.18 | 0.366 | 1.778 | 6.125 |
| 5 | 17.398 | 9.619 | 0.773 | 27.791 | −1.92 | 23.799 | 5.280 | 8.337 | 2.223 | 7.959 | 28.64 | 0.392 | 1.702 | 5.864 |
| 6 | 16.911 | 9.812 | 0.773 | 27.496 | −1.06 | 23.581 | 5.169 | 8.166 | 2.167 | 8.079 | 29.38 | 0.407 | 1.726 | 5.946 |
| 7 | 16.641 | 10.008 | 0.781 | 27.429 | −0.24 | 23.557 | 5.102 | 8.064 | 2.129 | 8.262 | 30.12 | 0.411 | 1.767 | 6.085 |
| 8 | 16.574 | 10.208 | 0.788 | 27.571 | 0.52 | 23.714 | 5.073 | 8.023 | 2.106 | 8.512 | 30.87 | 0.414 | 1.822 | 6.276 |
| 9 | 16.707 | 10.412 | 0.796 | 27.915 | 1.25 | 24.050 | 5.081 | 8.040 | 2.099 | 8.830 | 31.63 | 0.416 | 1.893 | 6.521 |
| 10 | 17.041 | 10.621 | 0.804 | 28.466 | 1.97 | 24.566 | 5.124 | 8.113 | 2.106 | 9.223 | 32.40 | 0.417 | 1.981 | 6.824 |

| P | D&A | Capex | WC investment | Commissions | Acquisitions | Net investment | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.802 | 0.269 | 0.173 | 0.297 | 0.071 | 0.009 | 0.004 | 7.309 | 6.685 |
| 2 | 0.760 | 0.272 | 0.189 | 0.294 | 0.070 | 0.066 | 0.031 | 6.921 | 5.789 |
| 3 | 0.744 | 0.267 | 0.420 | 0.282 | 0.066 | 0.291 | 0.137 | 6.200 | 4.743 |
| 4 | 0.725 | 0.259 | 0.377 | 0.273 | 0.061 | 0.245 | 0.116 | 5.996 | 4.195 |
| 5 | 0.622 | 0.250 | 0.400 | 0.264 | 0.056 | 0.348 | 0.164 | 5.680 | 3.634 |
| 6 | 0.613 | 0.254 | 0.008 | 0.266 | 0.055 | −0.030 | −0.014 | 5.961 | 3.489 |
| 7 | 0.609 | 0.260 | −0.040 | 0.269 | 0.055 | −0.065 | −0.031 | 6.119 | 3.275 |
| 8 | 0.606 | 0.268 | −0.086 | 0.275 | 0.055 | −0.094 | −0.044 | 6.326 | 3.097 |
| 9 | 0.585 | 0.278 | −0.132 | 0.283 | 0.056 | −0.100 | −0.047 | 6.574 | 2.943 |
| 10 | 0.590 | 0.290 | −0.180 | 0.293 | 0.057 | −0.129 | −0.061 | 6.892 | 2.822 |

| P | Net WC | PP&E | Intangibles | Commissions | Goodwill | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −7.362 | 1.879 | 0.806 | 0.807 | 14.304 | 13.155 | 6.367 | 6.788 |
| 2 | −7.172 | 1.894 | 0.654 | 0.775 | 14.349 | 13.220 | 6.398 | 6.822 |
| 3 | −6.752 | 1.908 | 0.508 | 0.735 | 14.392 | 13.511 | 6.535 | 6.976 |
| 4 | −6.375 | 1.922 | 0.362 | 0.696 | 14.432 | 13.756 | 6.651 | 7.105 |
| 5 | −5.975 | 1.936 | 0.299 | 0.657 | 14.468 | 14.104 | 6.815 | 7.289 |
| 6 | −5.967 | 1.954 | 0.238 | 0.626 | 14.504 | 14.074 | 6.801 | 7.273 |
| 7 | −6.007 | 1.975 | 0.179 | 0.603 | 14.539 | 14.009 | 6.770 | 7.239 |
| 8 | −6.093 | 2.000 | 0.126 | 0.587 | 14.575 | 13.915 | 6.726 | 7.189 |
| 9 | −6.225 | 2.030 | 0.099 | 0.580 | 14.611 | 13.815 | 6.679 | 7.136 |
| 10 | −6.405 | 2.064 | 0.079 | 0.580 | 14.648 | 13.686 | 6.618 | 7.068 |

### D · Supplier Squeeze · 0.04

**$298.39 per share, both unfloored and floored.** Explicit cash-flow PV is **$53.570 billion**, terminal PV is **$57.463 billion**, and equity value including excess assets is **$116.073 billion**. Customers continue renewing, but third-party compute and model costs rise faster than Adobe can pass them through. Margin bottoms in period 5. On-device delivery and better routing recover part of the loss, with supplier costs still elevated at period 10.

| P | Creative | Business | Other | Revenue | Growth % | Gross profit | R&D | Sales | Admin | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.863 | 8.363 | 0.840 | 29.067 | 9.27 | 25.443 | 5.639 | 7.964 | 2.122 | 9.718 | 33.43 | 0.286 | 2.075 | 7.357 |
| 2 | 21.295 | 9.174 | 0.813 | 31.282 | 7.62 | 26.935 | 6.162 | 8.571 | 2.299 | 9.902 | 31.65 | 0.296 | 2.113 | 7.493 |
| 3 | 22.679 | 9.954 | 0.797 | 33.429 | 6.87 | 28.292 | 6.686 | 9.160 | 2.474 | 9.973 | 29.83 | 0.305 | 2.127 | 7.541 |
| 4 | 23.926 | 10.676 | 0.781 | 35.382 | 5.84 | 29.694 | 7.165 | 9.624 | 2.609 | 10.295 | 29.10 | 0.310 | 2.197 | 7.788 |
| 5 | 25.003 | 11.316 | 0.773 | 37.092 | 4.83 | 30.856 | 7.604 | 10.015 | 2.726 | 10.511 | 28.34 | 0.316 | 2.243 | 7.952 |
| 6 | 26.053 | 11.932 | 0.773 | 38.758 | 4.49 | 32.293 | 7.845 | 10.426 | 2.829 | 11.193 | 28.88 | 0.315 | 2.393 | 8.485 |
| 7 | 27.069 | 12.514 | 0.781 | 40.364 | 4.14 | 33.680 | 8.065 | 10.817 | 2.926 | 11.872 | 29.41 | 0.313 | 2.543 | 9.016 |
| 8 | 28.043 | 13.055 | 0.788 | 41.886 | 3.77 | 35.000 | 8.260 | 11.184 | 3.016 | 12.541 | 29.94 | 0.311 | 2.691 | 9.539 |
| 9 | 28.969 | 13.546 | 0.796 | 43.311 | 3.40 | 36.240 | 8.428 | 11.521 | 3.097 | 13.195 | 30.47 | 0.310 | 2.835 | 10.050 |
| 10 | 29.838 | 13.979 | 0.804 | 44.621 | 3.03 | 37.387 | 8.567 | 11.825 | 3.168 | 13.827 | 30.99 | 0.310 | 2.974 | 10.544 |

| P | D&A | Capex | WC investment | Commissions | Acquisitions | Net investment | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.819 | 0.305 | −0.487 | 0.349 | 0.160 | −0.493 | −0.232 | 7.617 | 6.966 |
| 2 | 0.822 | 0.352 | −0.517 | 0.375 | 0.172 | −0.440 | −0.208 | 7.725 | 6.462 |
| 3 | 0.869 | 0.401 | −0.486 | 0.401 | 0.184 | −0.369 | −0.174 | 7.736 | 5.918 |
| 4 | 0.919 | 0.433 | −0.457 | 0.425 | 0.186 | −0.332 | −0.157 | 7.964 | 5.572 |
| 5 | 0.884 | 0.464 | −0.384 | 0.445 | 0.185 | −0.173 | −0.082 | 8.044 | 5.147 |
| 6 | 0.919 | 0.473 | −0.428 | 0.465 | 0.190 | −0.218 | −0.103 | 8.600 | 5.033 |
| 7 | 0.952 | 0.480 | −0.410 | 0.484 | 0.194 | −0.204 | −0.096 | 9.124 | 4.883 |
| 8 | 0.982 | 0.486 | −0.387 | 0.503 | 0.197 | −0.184 | −0.087 | 9.636 | 4.717 |
| 9 | 0.986 | 0.489 | −0.360 | 0.520 | 0.199 | −0.137 | −0.065 | 10.123 | 4.532 |
| 10 | 1.006 | 0.491 | −0.329 | 0.535 | 0.201 | −0.107 | −0.051 | 10.600 | 4.340 |

| P | Net WC | PP&E | Intangibles | Commissions | Goodwill | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −8.022 | 1.909 | 0.835 | 0.850 | 14.362 | 12.653 | 6.131 | 6.523 |
| 2 | −8.540 | 1.974 | 0.713 | 0.872 | 14.474 | 12.214 | 5.923 | 6.290 |
| 3 | −9.026 | 2.065 | 0.597 | 0.896 | 14.593 | 11.845 | 5.749 | 6.096 |
| 4 | −9.482 | 2.162 | 0.479 | 0.920 | 14.714 | 11.512 | 5.592 | 5.920 |
| 5 | −9.866 | 2.266 | 0.439 | 0.946 | 14.835 | 11.339 | 5.511 | 5.829 |
| 6 | −10.294 | 2.366 | 0.398 | 0.974 | 14.958 | 11.121 | 5.408 | 5.713 |
| 7 | −10.704 | 2.461 | 0.354 | 1.002 | 15.084 | 10.916 | 5.311 | 5.605 |
| 8 | −11.092 | 2.551 | 0.310 | 1.031 | 15.212 | 10.732 | 5.224 | 5.508 |
| 9 | −11.451 | 2.634 | 0.290 | 1.061 | 15.341 | 10.595 | 5.160 | 5.436 |
| 10 | −11.780 | 2.710 | 0.274 | 1.093 | 15.472 | 10.488 | 5.109 | 5.379 |

### E · Creditor Restructuring · 0.01

**$0.00 per share floored, versus an unfloored present-value deficit of $6.24 per share.** The recovery schedule models a failed refinancing after cash has been consumed. Even allowing **$3.000 billion** for remaining franchise and IP proceeds and excluding unquantified additional creditor claims, asset proceeds fall short of modeled senior claims. The exhibit below shows the allocation before limited liability. E has no going-concern terminal value.

| Recovery at end of period 1 | USD billions |
|---|---:|
| Remaining cash | 0.000 |
| Receivables proceeds | 1.457 |
| PP&E proceeds | 0.748 |
| Franchise and IP proceeds | 3.000 |
| **Total proceeds** | **5.205** |
| Debt principal | 6.400 |
| Trade payables and tax claims | 1.159 |
| Process costs | 0.300 |
| **Modeled senior claims** | **7.859** |
| **Unfloored residual at recovery date** | **−2.654** |
| Unfloored PV at 9.34% | −2.428 |
| **Common recovery after floor** | **0.000** |

### Terminal schedules for A–D

Period-11 revenue and EBIT grow at `g` from period 10. NOPAT is EBIT after operating tax. Net income also deducts after-tax interest on period-10 closing debt. Net investment is `g / R × NOPAT`, borrowing is `L × net investment`, and the undiscounted terminal value is `owner cash / (r − g)`.

| ID | `g` | Period-11 revenue | EBIT | NOPAT | Interest | Net income | Net investment | Net borrowing | Owner cash | Terminal value | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2.75% | 46.527 | 18.006 | 14.045 | 0.255 | 13.846 | 2.414 | 1.139 | 12.571 | 190.754 | 78.106 |
| B | 3.25% | 68.135 | 26.816 | 20.916 | 0.243 | 20.727 | 3.578 | 1.688 | 18.837 | 309.304 | 126.647 |
| C | 2.00% | 29.035 | 9.407 | 7.291 | 0.414 | 6.970 | 1.561 | 0.736 | 6.145 | 83.724 | 34.281 |
| D | 2.50% | 45.737 | 14.173 | 11.055 | 0.307 | 10.816 | 2.303 | 1.086 | 9.599 | 140.338 | 57.463 |

## Material assumptions and evidence

### Opening year, cash and liabilities

- **Fiscal bridge, A–D.** Adobe’s year ends on the Friday closest to November 30. FY2026 ended November 27, 2026, so Q4 belongs entirely in the opening bridge. The published Q4 management midpoints are **$6,825 million revenue**, **$4,680 million Creative subscription revenue**, **$1,940 million Business subscription revenue**, **34.0% GAAP EBIT margin** and **$4.675 GAAP EPS**. The revenue midpoint is just above the latest actual quarter’s $6,760 million. Adding the filed nine-month amounts gives estimated FY2026 revenue of **$26,601 million**, split **$18,257 million Creative**, **$7,480 million Business** and **$864 million Other**. FY2027 runs 53 weeks through December 3, 2027. Period 1 contains 365 of those 371 days. I apply the scenario’s activity and yield growth to the FY2026 52-week base, then multiply by `365/364`. The implied full 53-week revenues are **$29.676 billion A**, **$30.031 billion B**, **$28.779 billion C** and **$29.545 billion D**. Later periods use annualized anniversary growth without extra-week jumps. FY2027 guidance was unavailable at the cutoff. The first-period revenue growth assumptions range from **6.44%** as new sales soften in C to **11.07%** as paid adoption starts to build in B. [Adobe, FY2025 Form 10-K, Note 1, Fiscal Year](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, p. 4 and Item 2, Revenue](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Adobe, Q3 FY2026 earnings release, Q4 targets and GAAP operating-margin reconciliation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm)
- **Opening cash, A–D.** August cash and short-term investments were **$5,639 million**. Estimated Q4 net income is `$4.675 × 389 = $1,818.575 million`. The bank-cash bridge adds **$197 million D&A**, **$540 million noncash SBC** and a **$625 million** release of working capital excluding capitalized commissions, then deducts **$85 million** of new capitalized commissions. That gives **$3,095.575 million** of estimated operating cash flow versus **$3,160 million** derived for prior Q4. The estimates reflect the previous year-end billing release, current RPO growth and the latest quarterly expense pace. The bridge deducts **$55 million capex**, **$340 million Topaz cash**, **$2,200 million buybacks** and **$100 million equity-award tax settlement**, with zero net issuance, other financing and November 28–30 cash movement assumed. Buyback and withholding estimates are anchored to filed cash activity, including about **$2,474 million** and **$94 million**, respectively, in prior Q4. Estimated opening liquidity is **$6,039.575 million**. Actual Q4 cash, cash taxes, transaction price adjustments and repurchase settlements were unavailable. SBC affects the starting bank-cash estimate and remains an expense in all projected owner cash flows. [Adobe, FY2025 Form 10-K, p. 51](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, p. 8, Notes 11 and 13, and Item 2, Liquidity](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Adobe, Topaz close announcement, September 23](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs)
- **Excess assets and capital classification, A–D.** I retain **$1,000 million** of liquidity, about **26 days** of trailing operating costs after removing D&A and SBC, and assume **zero material trapped cash**. Adobe reports that foreign distributions are generally exempt from U.S. federal income tax and that the permanently reinvested amount with unprovided taxes was immaterial at FY2025 close. The opening excess estimate is **$5,039.575 million**. Forecast non-operating investment income is zero. Adobe discloses direct private investments without a usable separate carrying value in the latest filing. Their incremental value is unquantified. Deferred compensation assets and the associated employee claims remain operating, together with ordinary retirement contributions, leases, trade and deferred-revenue balances, tax balances and other operating accruals. The filed August operating lease liability is **$399 million** and its right-of-use asset is **$286 million**. Lease expense stays in operating costs. Adobe describes a defined-contribution retirement plan and an unfunded deferred compensation arrangement. I identify no separately measured defined-benefit financing claim. Notes and commercial paper constitute **$6,363 million** of financing debt at carrying value. August invested capital is `11,764 equity + 6,363 debt − 4,639 excess = 13,488`. Opening operating capital includes the Q4 bridge, while the lending fraction stays tied to the last filed balance sheet. [Adobe, FY2025 Form 10-K, Notes 11–12, Income Taxes and Benefit Plans](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, balance sheet, Note 14, and Item 2, Investment Gains and Losses](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)
- **Debt, shares and tax, A–D.** Opening reported debt is refinanced as it comes due, and annual interest uses the opening debt balance. The **389 million** share proxy remains constant. The model distributes owner cash and rolls equity by net income less that distribution. Any negative distribution would represent shareholder funding. Net borrowing is `L × net investment`. The largest positive annual borrowing in the explicit schedules is **$164 million** in C, against the filed **$1.5 billion undrawn revolver** and a still-profitable business. Terminal borrowing is larger and relies on the prescribed capital-share rule and continued cash generation. Debt costs are judgments anchored to FY2025 and Q3 interest expense, senior coupons of up to **5.30%**, floating exposure, and the current Treasury yield. GAAP effective tax was **18.37% in FY2025**, **21.52% trailing** and about **23% in 9M FY2026**. Cash paid divided by pretax income was **25.41%, 22.01% and 21.79%**, respectively. I use **22%** normalized tax except for C’s increase to **22.5%** as weaker profitability reduces the relative benefit of tax preferences. The U.S. federal statutory rate is **21%**. The rate judgments absorb ordinary research credits, foreign mix and expected cash timing. FY2025 disclosed **$146 million federal credits**, **$412 million state credits**, **$410 million state NOL carryforwards** and **$1.13 billion capital-loss carryforwards**. The August valuation allowance was **$799 million**. Tax attributes already reflected in the rate or operating balances receive no separate equity credit. Realized use and the cash effects of restored domestic R&D expensing remain uncertain. [Adobe, FY2025 Form 10-K, pp. 48 and 51, Income Taxes note](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, pp. 4 and 8, Notes 6, 12 and 14, and Item 2, Provision for Income Taxes](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

### Operating forecast inputs

The four-point sequences below are **periods 1 / 3 / 5 / 10**, linearly interpolated in between. Revenue activity and yield are additive percentage-point contributions. Activity covers net paid seats or accounts and new paid deployments. Yield covers realized prices, tiers and paid usage. The group disclosures do not quantify those contributions separately, so their splits are judgments. Other revenue growth by period is **−3 / −3 / −2 / −2 / −1 / 0 / 1 / 1 / 1 / 1%**, with **45% gross margin**, based on FY2025’s mix of legacy subscription, product and services revenue and their relative costs. Adobe’s **$22.16 billion** RPO and expected 12-month recognition of approximately **67%** of qualifying RPO support first-year continuity. They leave renewal volumes and incremental AI demand to be estimated. [Adobe, FY2025 Form 10-K, Item 7 and Note 2, Segment and Revenue Information](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, Note 2 and Item 2, Revenue and Cost of Revenue](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

| ID | Creative activity / yield | Business activity / yield | Evidence and interpretation |
|---|---|---|---|
| A | `5.5/4/2.9/1.8` / `3.5/2.5/1.6/1.2` | `9/6.4/4.8/2.3` / `3/2.1/1.7/1.2` | Existing Creative and Acrobat growth supports the near-term base. Paid conversion and upgrades fade as the installed base matures. [Adobe, Q3 10-Q, Item 2, Subscription Revenue](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) |
| B | `6/7/6/2` / `4.5/6/5/2` | `9.5/10.5/8.5/2.8` / `3.5/5.5/4.5/1.7` | Production rollouts and usage expand through period 3, then mature. Disney establishes actual use. Figma’s metered credits establish a payment mechanism. Adobe’s cohort conversion and gross profit on incremental usage remain unreported. [Adobe and Disney, November alliance, Foundry deployment](https://news.adobe.com/news/2026/11/adobe-and-the-walt-disney-company-alliance) · [Figma, Q3 2026 Form 10-Q, Item 2, AI credit billing](https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm) |
| C | `4/−2/−3/1.2` / `1/−1/−1/0.8` | `8/3.2/1.5/1.2` / `2/0.8/0.5/0.8` | Migration impairs creative seats and pricing as contracts renew. Document demand softens less. The later recovery is in the retained specialist base. [Canva, ProSuite announcement, Affinity interoperability](https://www.canva.com/newsroom/news/canva-prosuite-launch/) · [UK CMA, Adobe/Figma provisional findings, paragraphs 5–7 and 24–29](https://assets.publishing.service.gov.uk/media/6565c3e262180b000dce82c1/Summary_of_provisional_findings_pdfa.pdf) |
| D | `5.25/4/3/1.8` / `3.25/2.5/1.5/1.2` | `8.5/6.3/4.5/2.1` / `3/2.2/1.5/1.1` | Retention stays close to A, with modestly less pricing and usage realization. Billed AI usage can grow while vendor costs absorb the benefit. [Adobe, Q3 10-Q, Item 2, Subscription Cost, and Part II Item 1A, Third-Party Relationships](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Snowflake, July 2026 Form 10-Q, cloud and AI commitments](https://www.sec.gov/Archives/edgar/data/1640147/000164014726000037/snow-20260731.htm) |

**Operating costs.** Subscription cost is a percentage of the two customer groups’ subscription revenue. The other columns are percentages of total revenue. Adobe’s subscription cost rose to **9.62%** in Q3 from **8.81%** a year earlier, with hosting and data centers the main contributor. The adjusted trailing operating margin was **36.42%** after the three identified FY2026 exceptions, versus **34.0%** in Q4 GAAP guidance. Adobe guided to **44.0% non-GAAP** for Q4 including the disclosed GAAP bridge. The forecast uses the GAAP cost structure. The unified sales and product organization can lower duplicated effort, but Adobe had published no quantified FY2027 savings plan by the cutoff. The cost ratios retain SBC and embed D&A. They allow operating leverage where the company retains pricing or increases paid production, and retain elevated sales and serving costs where those mechanisms fail. [Adobe, Q3 FY2026 Form 10-Q, p. 4, Note 15, and Item 2, Cost of Revenue and Operating Expenses](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Adobe, Q3 earnings release, Q4 GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm)

| ID | Subscription cost | R&D | Sales | Admin | Why costs change |
|---|---|---|---|---|---|
| A | `10.25/10.50/10.30/10.00` | `18.6/18.3/18.0/17.4` | `27.4/27.0/26.5/26.0` | `7.20/7.25/7.20/7.10` | Metering helps contain compute costs. Retained renewals permit sales and development leverage. |
| B | `10.65/11.50/10.85/10.40` | `19.15/19.35/18.80/17.60` | `27.6/27.4/26.6/25.3` | `7.25/7.30/7.10/6.80` | Inference and deployments pressure early margins. Reusable integrations and paid usage support later leverage. |
| C | `10.50/12.20/13.20/12.50` | `18.75/19.50/19.00/18.00` | `28.0/29.4/30.0/28.5` | `7.30/8.00/8.00/7.40` | Discounting and included AI usage raise cost per realized sales dollar. Retention spending peaks before the cost base resets. |
| D | `11.20/14.40/16.00/15.50` | `19.4/20.0/20.5/19.2` | `27.4/27.4/27.0/26.5` | `7.30/7.40/7.35/7.10` | Vendor costs and engineering to reduce dependency drive the early deterioration. Improved routing and on-device delivery recover only part of it. |

**Reinvestment and debt costs.** The ratios below are percentages of total revenue, except the debt cost, which is a percentage of opening debt. Filed FY2025 capex was **$179 million**, PP&E depreciation **$236 million**, total D&A and accretion **$818 million** and commission amortization **$282 million**. Trailing capex was **$214 million**. Period-10 capex exceeds physical depreciation by **0.12–0.20 percentage points of revenue**, allowing the physical asset base to grow modestly. Adobe’s hosted business and vendor commitments allow capital-light delivery. The model treats model training as a current operating expense. Capitalized commission amortization is modeled separately, with new commissions in other reinvestment. The FY2025 commission asset change plus amortization implies roughly **$286 million** of additions before other adjustments. I estimate **$290 million** of the August **$815 million** commission asset was current, based on the latest disclosed annual current balance of **$257 million**. Moving both portions to a separate asset avoids counting them in working capital. A and D retain more advance-billing finance. B’s usage mix reduces it, and C releases less customer funding as bookings and commitment terms weaken. [Adobe, FY2025 Form 10-K, p. 51 and Notes 2, 6 and 16](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe, Q3 FY2026 Form 10-Q, p. 8, Notes 2 and 14, and Item 2, Revenue and Contractual Obligations](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

| ID | Capex / PP&E depreciation | Net WC / revenue | Commission additions / amortization | Acquisitions | Opening debt cost | Tax rate |
|---|---|---|---|---|---|---|
| A | `0.95/0.98/1.00/1.00` / `0.88/0.86/0.85/0.85` | `−27.8/−27.5/−27.25/−27.0` | `1.20/1.20/1.20/1.20` / `1.13/1.13/1.13/1.13` | `0.50/0.45/0.40/0.40` | `4.50/5.00/5.35/5.50` | `22/22/22/22` |
| B | `1.10/1.25/1.25/1.10` / `0.90/0.93/0.95/0.90` | `−26.5/−25.0/−24.0/−23.5` | `1.35/1.40/1.35/1.25` / `1.13/1.15/1.18/1.18` | `0.80/0.90/0.80/0.60` | `4.50/5.00/5.35/5.50` | `22/22/22/22` |
| C | `0.95/0.93/0.90/1.02` / `0.90/0.88/0.85/0.90` | `−26.0/−23.5/−21.5/−22.5` | `1.05/0.98/0.95/1.03` / `1.13/1.12/1.09/1.03` | `0.25/0.23/0.20/0.20` | `4.50/5.30/5.90/6.25` | `22/22.5/22.5/22.5` |
| D | `1.05/1.20/1.25/1.10` / `0.90/0.93/0.97/0.93` | `−27.6/−27.0/−26.6/−26.4` | `1.20/1.20/1.20/1.20` / `1.13/1.13/1.13/1.13` | `0.55/0.55/0.50/0.45` | `4.50/5.15/5.65/6.00` | `22/22/22/22` |

- **Acquired assets, A–D.** I allocate **35%** of Topaz and modeled future purchase cash to amortizable intangibles and **65%** to goodwill. Topaz’s actual allocation was unavailable. The split approximates Semrush’s **$582 million** of identifiable intangibles on **$1,874 million** of consideration, with adjustments for the absence of a modeled tangible acquisition balance. New intangibles amortize over **eight years**, with a half-year convention for future purchases. The Q4 bridge uses **$60 million** physical depreciation, **$67 million** filed estimated acquired-intangible amortization and **$70 million** estimated commission amortization. After Q4 the filed existing-intangible amortization is **$214 / $153 / $147 / $142 million** in FY2027–2030 and **$233 million** thereafter. The first two valuation periods share the FY2027 amount using the calendar stub. I allocate the thereafter amount **$55 / $50 / $45 / $38 / $25 / $20 million** over periods 5–10. Future acquisition spending is an expected annual allowance given Adobe’s lumpy historical cash acquisitions. Revenue growth includes its assumed contribution. There is no second acquisition uplift. [Adobe, Q3 FY2026 Form 10-Q, Notes 3 and 7](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)
- **Creditor recovery, E.** Recovery occurs at the end of period 1 for discounting. I use **70% of $2,081 million filed receivables**, **40% of $1,870 million PP&E**, **$3,000 million** for all remaining franchise and IP value, and **zero available cash**. These are judgmental forced-sale assumptions for the specified failure. Claims include **$6,400 million** of debt principal, **$529 million** trade payables, **$630 million** tax payables and **$300 million** process cost. Excluding lease, deferred-revenue and other claims favors common in the displayed bridge. A creditor event could produce different asset sales and claims. No recovery range from Adobe is available. [Adobe, Q3 FY2026 Form 10-Q, balance sheet and Note 14](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Avaya, February 2023 Form 8-K Exhibit 99.1, restructuring and Chapter 11 mechanics](https://www.sec.gov/Archives/edgar/data/1418100/000119312523039349/d811637dex991.htm)
- **Terminal growth and reinvestment, A–D.** The growth rates in the terminal schedule are nominal judgments below a broad economic reference of the Fed’s **2% inflation goal** and the CBO’s **1.8% average real growth** projection for 2027–2036. A and D retain mature workflow pricing and volume. B retains a larger paid production opportunity. C approximates inflation after material market-share loss. All period-10 growth rates are within one point of `g`. Using the same operating-capital definition as `L`, Adobe’s FY2025 invested capital averaged **$12,542.5 million** from opening **$12,847 million** and closing **$12,238 million**. FY2025 EBIT of **$8,706 million** taxed at the filed effective rate gives **56.66%** historical ROIC. That book return reflects expensed development and customer-funded working capital. New capital earns less in the terminal assumptions. Applying `g/R` creates a deliberate step from the explicit working-capital releases to positive economic investment. Holding period-10 capex, D&A and working-capital ratios in period 11 implies residual other economic reinvestment of **$3.284 billion A**, **$4.907 billion B**, **$1.995 billion C** and **$3.125 billion D**, already included in the terminal charge. The residual is an economic allowance, with no filed spending plan corresponding to it. The Gordon calculation uses first terminal-year interest on actual closing modeled debt and treats subsequent owner cash growth as steady. It does not separately model the transition of the debt stock to a steady-state leverage ratio. [Federal Reserve, July 2026 Monetary Policy Report, Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm) · [CBO, *The Budget and Economic Outlook: 2026 to 2036*, Economic Outlook summary](https://www.cbo.gov/publication/62105) · [Adobe, FY2025 Form 10-K, pp. 47–48](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm)
- **Sensitivity conventions, A–E.** Rates are **8.34%** and **10.34%** in the two discount sensitivities. C’s `R` moves with `r`, while A, B and D retain their benchmarked returns. The zero-new-borrowing run holds debt principal constant through refinancing and sets all net debt changes, including terminal borrowing, to zero. The pre-fade run holds period-5 EBIT margin, capex/revenue, D&A/revenue and net WC/revenue from period 6 onward, including the resulting terminal margin. In that order, the held ratios are **37.08% / 1.00% / 2.25% / −27.25%** for A, **35.92% / 1.25% / 2.41% / −24.00%** for B, **28.64% / 0.90% / 2.24% / −21.50%** for C and **28.34% / 1.25% / 2.38% / −26.60%** for D. All runs apply the equity floor. [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/03-model-dcf.ps1)

## Persistence

The common discount rate is **9.34%** and Adobe’s derived FY2025 historical ROIC is **56.66%**. The benchmark is Damodaran’s January 2026 U.S. system and application software group, with **22.95% ten-year normalized ROIC** and **29.32% lease- and R&D-adjusted after-tax ROIC**. These are checks on the returns assigned to new capital. Adobe’s own cost and revenue schedules determine its margins. [Damodaran, January 2026 *Return on Capital by Industry*, Software System & Application row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---|---|
| A | **38.70%** | Renewals, measured tier lift and stable delivery cost. Sales and R&D take a smaller share of a larger base. | Professional workflow captivity in the material Creative business. | **16.00%**, with **17.19%** of NOPAT reinvested | Software benchmark, discounted for mature products and contestable entry-level work. |
| B | **39.36%** | Paid usage covers inference and deployment costs. Reusable models and enterprise integrations support sales leverage. | Professional captivity extends to material production, approval and distribution workflows. | **19.00%**, with **17.11%** reinvested | Software benchmark, discounted for model competition and servicing costs. |
| C | **32.40%** | Costs reset after paid-seat losses. Discounting and a smaller bundle constrain the recovery. | None sufficient to carry company-wide excess returns. | **9.34%**, with **21.41%** reinvested | None. |
| D | **30.99%** | Retention supports revenue, with ongoing supplier costs and engineering to manage workloads. | Material professional customer captivity survives. Model-intensive delivery loses the cost advantage. | **12.00%**, with **20.83%** reinvested | Software benchmark, discounted further for supplier bargaining power. |

## Sensitivities

USD per diluted share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 452.22 | 335.49 | 368.18 | 374.70 |
| B | 660.27 | 466.86 | 519.63 | 513.15 |
| C | 232.20 | 184.91 | 194.83 | 191.88 |
| D | 346.96 | 262.16 | 282.59 | 282.30 |
| E | 0.00 | 0.00 | 0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Retention | 0.55 | $385.02 |
| B | Paid AI Platform | 0.20 | $547.57 |
| C | Workflow Displacement | 0.20 | $205.64 |
| D | Supplier Squeeze | 0.04 | $298.39 |
| E | Creditor Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$374.34** |