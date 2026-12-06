# Aurora Innovation, Inc. (NASDAQ: AUR) — Stage 3: Model

**Constants —** `r = 0.0491 + 0.0441 = 0.0932` (**9.3200%**), comprising the U.S. Treasury’s **4.9100%** nominal 10-year par yield dated November 24, 2026 and Damodaran’s **4.4100%** trailing-12-month adjusted-payout implied U.S. equity premium dated November 1, 2026; valuation date **November 24, 2026**; diluted shares **2,211.448 million**; excess assets **$734.543 million**; debt share `L = 0`; units **USD millions except per-share amounts, truck counts, per-truck revenue and percentages**. [Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 11/24/26 row and methodology at web lines 793 and 806–808; [Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), web line 13. Both retrieved November 24, 2026.

The reproducible calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261124T210037Z-9b63/workings/03-model-dcf.ps1). It uses decimal arithmetic and repeated division for every discount factor. The control calculation, `$100/(1.10×1.10) = $82.644628099174`, passed.

## Model conventions

Aurora reports one accounting segment. The following TaaS, DaaS and licensing lines are model revenue streams within that segment, not new reportable segments.

Each period begins November 25 and ends November 24 of the following year. Period 1 therefore contains approximately 37 days of fiscal 2026 and 328 days of fiscal 2027. All cash flows occur at period end.

Operating income includes SBC and D&A as expenses:

`operating income = revenue − cash operating costs excluding SBC/D&A − SBC − D&A`

`owner cash flow = net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`

SBC is never added back. Interest income on excess assets is excluded. There is no funded debt or interest expense, and `L=0`, so net borrowing is zero in every period.

## Outcome A — Scaled moat, probability 0.25

This outcome assumes DaaS conversion, binding customer deployments, route replication and a structural installed-base/know-how/customer-workflow barrier. TaaS is capped and declines as customer-owned DaaS becomes dominant.

### Revenue drivers

All figures are judgments propagated through the model.

| Period ending | Average TaaS trucks | TaaS revenue/truck | TaaS revenue | Average DaaS trucks | DaaS revenue/truck | DaaS revenue | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-24 | 350 | $0.400000m | 140.000 | 350 | $0.212500m | 74.375 | 214.375 |
| 2028-11-24 | 500 | 0.410000 | 205.000 | 1,500 | 0.217813 | 326.719 | 531.719 |
| 2029-11-24 | 500 | 0.420250 | 210.125 | 4,000 | 0.223258 | 893.031 | 1,103.156 |
| 2030-11-24 | 400 | 0.430756 | 172.303 | 8,000 | 0.228839 | 1,830.714 | 2,003.017 |
| 2031-11-24 | 300 | 0.441525 | 132.458 | 14,000 | 0.234560 | 3,283.843 | 3,416.301 |
| 2032-11-24 | 200 | 0.452563 | 90.513 | 21,000 | 0.240424 | 5,048.909 | 5,139.422 |
| 2033-11-24 | 150 | 0.463877 | 69.582 | 29,000 | 0.246435 | 7,146.611 | 7,216.192 |
| 2034-11-24 | 120 | 0.475474 | 57.057 | 36,000 | 0.252596 | 9,093.446 | 9,150.503 |
| 2035-11-24 | 100 | 0.487361 | 48.736 | 40,000 | 0.258911 | 10,356.425 | 10,405.161 |
| 2036-11-24 | 80 | 0.499545 | 39.964 | 41,000 | 0.265383 | 10,880.719 | 10,920.682 |

### Income and owner cash flow

| P | Revenue | Growth | Operating margin | Operating income | SBC expense | D&A | Capex | Δ working capital | Cash tax | Net income | Owner cash flow | Ending NOL | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 214.375 | — | -300.00% | -643.125 | 190 | 45 | 200 | 73.288 | 0 | -643.125 | -871.413 | 3,331.125 | 0.91474570 | -797.121 |
| 2 | 531.719 | 148.03% | -70.00% | -372.203 | 180 | 55 | 180 | 6.347 | 0 | -372.203 | -503.550 | 3,703.328 | 0.83675970 | -421.350 |
| 3 | 1,103.156 | 107.47% | 0.00% | 0 | 170 | 65 | 160 | 11.429 | 0 | 0 | -106.429 | 3,703.328 | 0.76542234 | -81.463 |
| 4 | 2,003.017 | 81.57% | 12.00% | 240.362 | 160 | 80 | 150 | 17.997 | 12.018 | 228.344 | 140.347 | 3,511.039 | 0.70016679 | 98.266 |
| 5 | 3,416.301 | 70.56% | 20.00% | 683.260 | 150 | 100 | 160 | 28.266 | 34.163 | 649.097 | 560.831 | 2,964.430 | 0.64047456 | 359.198 |
| 6 | 5,139.422 | 50.44% | 24.00% | 1,233.461 | 150 | 125 | 180 | 60.160 | 61.673 | 1,171.788 | 1,056.629 | 1,977.661 | 0.58587135 | 619.048 |
| 7 | 7,216.192 | 40.41% | 27.00% | 1,948.372 | 160 | 160 | 220 | 51.919 | 97.419 | 1,850.953 | 1,739.034 | 418.964 | 0.53592330 | 931.989 |
| 8 | 9,150.503 | 26.81% | 29.00% | 2,653.646 | 175 | 200 | 260 | 48.358 | 558.670 | 2,094.975 | 1,986.618 | 0 | 0.49023353 | 973.907 |
| 9 | 10,405.161 | 13.71% | 29.50% | 3,069.522 | 190 | 240 | 300 | 31.366 | 767.381 | 2,302.142 | 2,210.775 | 0 | 0.44843902 | 991.398 |
| 10 | 10,920.682 | 4.95% | 30.00% | 3,276.205 | 210 | 280 | 340 | 12.888 | 819.051 | 2,457.154 | 2,384.265 | 0 | 0.41020766 | 978.044 |

### Operating balance sheet

“Other assets” combines the $81 million operating-lease ROU asset and $55 million of other operating assets. “Other liabilities” combines $80 million of operating-lease liabilities and $8 million of other liabilities.

| P | Operating cash | Operating current assets | Fixed assets | Other assets | Total assets | Operating current liabilities | Other liabilities | Debt | Operating equity/funding | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150 | 31.000 | 961 | 136 | 1,278.000 | 26.713 | 88 | 0 | 1,163.288 | 0 |
| 2 | 150 | 31.000 | 1,086 | 136 | 1,403.000 | 20.366 | 88 | 0 | 1,294.634 | 0 |
| 3 | 150 | 55.158 | 1,181 | 136 | 1,522.158 | 33.095 | 88 | 0 | 1,401.063 | 0 |
| 4 | 150 | 100.151 | 1,251 | 136 | 1,637.151 | 60.090 | 88 | 0 | 1,489.060 | 0 |
| 5 | 150 | 170.815 | 1,311 | 136 | 1,767.815 | 102.489 | 88 | 0 | 1,577.326 | 0 |
| 6 | 150 | 256.971 | 1,366 | 136 | 1,908.971 | 128.486 | 88 | 0 | 1,692.486 | 0 |
| 7 | 150 | 360.810 | 1,426 | 136 | 2,072.810 | 180.405 | 88 | 0 | 1,804.405 | 0 |
| 8 | 150 | 457.525 | 1,486 | 136 | 2,229.525 | 228.763 | 88 | 0 | 1,912.763 | 0 |
| 9 | 150 | 520.258 | 1,546 | 136 | 2,352.258 | 260.129 | 88 | 0 | 2,004.129 | 0 |
| 10 | 150 | 546.034 | 1,606 | 136 | 2,438.034 | 273.017 | 88 | 0 | 2,077.017 | 0 |

Period-11 revenue is $11,302.906 million. At the period-10 30% margin and full 25% normalized tax, period-11 NOPAT is $2,543.154 million. With `R=15%`, 23.3333% of NOPAT is reinvested: net investment is $593.403 million and owner cash flow is $1,949.751 million. Terminal value is $33,500.882 million and its present value is $13,742.318 million.

**Value:** PV of periods 1–10 $3,651.916 million + PV of terminal value $13,742.318 million + excess assets $734.543 million = **$18,128.778 million**, or **$8.1977 per share**, unfloored and floored.

## Outcome B — Open competition, probability 0.35

Aurora commercializes DaaS, but customers and OEMs multi-source. Pricing increases more slowly, continuous integration and validation spending remains necessary, and Aurora does not retain a post-period-10 excess return.

### Revenue drivers

| Period ending | Average TaaS trucks | TaaS revenue/truck | TaaS revenue | Average DaaS trucks | DaaS revenue/truck | DaaS revenue | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-24 | 300 | $0.400000m | 120.000 | 250 | $0.212500m | 53.125 | 173.125 |
| 2028-11-24 | 450 | 0.406000 | 182.700 | 900 | 0.214625 | 193.163 | 375.863 |
| 2029-11-24 | 450 | 0.412090 | 185.441 | 2,200 | 0.216771 | 476.897 | 662.337 |
| 2030-11-24 | 400 | 0.418271 | 167.309 | 4,000 | 0.218939 | 875.756 | 1,043.064 |
| 2031-11-24 | 300 | 0.424545 | 127.364 | 6,500 | 0.221128 | 1,437.334 | 1,564.698 |
| 2032-11-24 | 220 | 0.430914 | 94.801 | 9,000 | 0.223340 | 2,010.057 | 2,104.858 |
| 2033-11-24 | 160 | 0.437377 | 69.980 | 11,500 | 0.225573 | 2,594.090 | 2,664.070 |
| 2034-11-24 | 120 | 0.443938 | 53.273 | 13,500 | 0.227829 | 3,075.688 | 3,128.961 |
| 2035-11-24 | 90 | 0.450597 | 40.554 | 14,500 | 0.230107 | 3,336.552 | 3,377.106 |
| 2036-11-24 | 70 | 0.457356 | 32.015 | 14,800 | 0.232408 | 3,439.640 | 3,471.655 |

### Income and owner cash flow

| P | Revenue | Growth | Operating margin | Operating income | SBC expense | D&A | Capex | Δ working capital | Cash tax | Net income | Owner cash flow | Ending NOL | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 173.125 | — | -400.00% | -692.500 | 190 | 45 | 180 | 72.463 | 0 | -692.500 | -899.963 | 3,380.500 | 0.91474570 | -823.237 |
| 2 | 375.863 | 117.10% | -150.00% | -563.794 | 180 | 50 | 150 | 4.055 | 0 | -563.794 | -667.849 | 3,944.294 | 0.83675970 | -558.829 |
| 3 | 662.337 | 76.22% | -40.00% | -264.935 | 160 | 55 | 110 | 5.729 | 0 | -264.935 | -325.664 | 4,209.229 | 0.76542234 | -249.271 |
| 4 | 1,043.064 | 57.48% | -5.00% | -52.153 | 145 | 65 | 90 | 7.615 | 0 | -52.153 | -84.768 | 4,261.382 | 0.70016679 | -59.352 |
| 5 | 1,564.698 | 50.01% | 5.00% | 78.235 | 130 | 75 | 85 | 10.433 | 3.912 | 74.323 | 53.890 | 4,198.794 | 0.64047456 | 34.515 |
| 6 | 2,104.858 | 34.52% | 10.00% | 210.486 | 120 | 85 | 90 | 10.803 | 10.524 | 199.961 | 184.158 | 4,030.405 | 0.58587135 | 107.893 |
| 7 | 2,664.070 | 26.57% | 14.00% | 372.970 | 115 | 95 | 95 | 11.184 | 18.648 | 354.321 | 343.137 | 3,732.029 | 0.53592330 | 183.895 |
| 8 | 3,128.961 | 17.45% | 16.00% | 500.634 | 110 | 105 | 100 | 9.298 | 25.032 | 475.602 | 471.304 | 3,331.522 | 0.49023353 | 231.049 |
| 9 | 3,377.106 | 7.93% | 17.00% | 574.108 | 105 | 115 | 105 | 4.963 | 28.705 | 545.403 | 550.440 | 2,872.236 | 0.44843902 | 246.839 |
| 10 | 3,471.655 | 2.80% | 18.00% | 624.898 | 100 | 120 | 110 | 1.891 | 31.245 | 593.653 | 601.762 | 2,372.318 | 0.41020766 | 246.847 |

### Operating balance sheet

| P | Operating cash | Operating current assets | Fixed assets | Other assets | Total assets | Operating current liabilities | Other liabilities | Debt | Operating equity/funding | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150 | 31.000 | 941 | 136 | 1,258.000 | 27.538 | 88 | 0 | 1,142.463 | 0 |
| 2 | 150 | 31.000 | 1,041 | 136 | 1,358.000 | 23.483 | 88 | 0 | 1,246.517 | 0 |
| 3 | 150 | 33.117 | 1,096 | 136 | 1,415.117 | 19.870 | 88 | 0 | 1,307.247 | 0 |
| 4 | 150 | 52.153 | 1,121 | 136 | 1,459.153 | 31.292 | 88 | 0 | 1,339.861 | 0 |
| 5 | 150 | 78.235 | 1,131 | 136 | 1,495.235 | 46.941 | 88 | 0 | 1,360.294 | 0 |
| 6 | 150 | 105.243 | 1,136 | 136 | 1,527.243 | 63.146 | 88 | 0 | 1,376.097 | 0 |
| 7 | 150 | 133.204 | 1,136 | 136 | 1,555.204 | 79.922 | 88 | 0 | 1,387.281 | 0 |
| 8 | 150 | 156.448 | 1,131 | 136 | 1,573.448 | 93.869 | 88 | 0 | 1,391.579 | 0 |
| 9 | 150 | 168.855 | 1,121 | 136 | 1,575.855 | 101.313 | 88 | 0 | 1,386.542 | 0 |
| 10 | 150 | 173.583 | 1,111 | 136 | 1,570.583 | 104.150 | 88 | 0 | 1,378.433 | 0 |

Period-11 revenue is $3,593.163 million. Period-11 NOPAT is $485.077 million. With no post-period-10 moat, `R=r=9.32%`; 37.5536% of NOPAT is reinvested. Net investment is $182.164 million, owner cash flow $302.913 million, terminal value $5,204.689 million and PV of terminal value $2,135.003 million.

**Value:** PV of periods 1–10 **-$639.649 million** + PV of terminal value $2,135.003 million + excess assets $734.543 million = **$2,229.898 million**, or **$1.0083 per share**, unfloored and floored.

## Outcome C — Industrial reset, probability 0.20

Broad DaaS deployment fails on production or economics. Aurora reduces owned operations and becomes a smaller licensor or selected-application supplier. Licensing programs and their annual revenue are model judgments, not signed contracts.

### Revenue drivers

| Period ending | TaaS trucks | TaaS revenue | DaaS trucks | DaaS revenue | License programs | Licensing revenue | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-24 | 160 | 64.000 | 60 | 12.750 | 0 | 0 | 76.750 |
| 2028-11-24 | 180 | 72.720 | 150 | 32.194 | 1 | 20.000 | 124.914 |
| 2029-11-24 | 150 | 61.206 | 250 | 54.193 | 2 | 70.000 | 185.399 |
| 2030-11-24 | 100 | 41.212 | 300 | 65.682 | 3 | 150.000 | 256.894 |
| 2031-11-24 | 60 | 24.974 | 300 | 66.339 | 5 | 250.000 | 341.313 |
| 2032-11-24 | 30 | 12.612 | 280 | 62.535 | 6 | 330.000 | 405.147 |
| 2033-11-24 | 20 | 8.492 | 250 | 56.393 | 7 | 385.000 | 449.885 |
| 2034-11-24 | 15 | 6.433 | 220 | 50.122 | 8 | 420.000 | 476.555 |
| 2035-11-24 | 10 | 4.331 | 200 | 46.021 | 8 | 450.000 | 500.353 |
| 2036-11-24 | 5 | 2.187 | 180 | 41.833 | 8 | 467.200 | 511.221 |

TaaS and DaaS start at $0.4000 million and $0.2125 million per truck and rise 1% annually.

### Income and owner cash flow

| P | Revenue | Growth | Operating margin | Operating income | SBC | D&A | Capex | Δ working capital | Tax | Net income | Owner cash flow | Ending NOL | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 76.750 | — | -900% | -690.750 | 180 | 40 | 100 | 71.303 | 0 | -690.750 | -822.053 | 3,378.750 | -751.969 |
| 2 | 124.914 | 62.75% | -400% | -499.655 | 140 | 42 | 50 | 1.445 | 0 | -499.655 | -509.100 | 3,878.405 | -425.994 |
| 3 | 185.399 | 48.42% | -150% | -278.098 | 90 | 40 | 30 | 1.815 | 0 | -278.098 | -269.913 | 4,156.503 | -206.597 |
| 4 | 256.894 | 38.56% | -50% | -128.447 | 60 | 35 | 25 | 2.145 | 0 | -128.447 | -120.592 | 4,284.950 | -84.434 |
| 5 | 341.313 | 32.86% | -10% | -34.131 | 45 | 30 | 20 | 2.533 | 0 | -34.131 | -26.664 | 4,319.081 | -17.078 |
| 6 | 405.147 | 18.70% | 0% | 0 | 35 | 27 | 18 | 1.915 | 0 | 0 | 7.085 | 4,319.081 | 4.151 |
| 7 | 449.885 | 11.04% | 4% | 17.995 | 30 | 25 | 16 | 1.342 | 0.900 | 17.096 | 24.753 | 4,304.685 | 13.266 |
| 8 | 476.555 | 5.93% | 7% | 33.359 | 25 | 23 | 15 | 0.800 | 1.668 | 31.691 | 38.891 | 4,277.998 | 19.066 |
| 9 | 500.353 | 4.99% | 9% | 45.032 | 20 | 22 | 15 | 0.714 | 2.252 | 42.780 | 49.066 | 4,241.973 | 22.003 |
| 10 | 511.221 | 2.17% | 10% | 51.122 | 18 | 21 | 15 | 0.326 | 2.556 | 48.566 | 54.240 | 4,201.075 | 22.250 |

### Operating balance sheet

| P | Cash | Operating current assets | Fixed assets | Other assets | Total assets | Operating current liabilities | Other liabilities | Debt | Operating equity/funding | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150 | 31 | 866 | 136 | 1,183 | 28.698 | 88 | 0 | 1,066.303 | 0 |
| 2 | 150 | 31 | 874 | 136 | 1,191 | 27.253 | 88 | 0 | 1,075.747 | 0 |
| 3 | 150 | 31 | 864 | 136 | 1,181 | 25.438 | 88 | 0 | 1,067.562 | 0 |
| 4 | 150 | 31 | 854 | 136 | 1,171 | 23.293 | 88 | 0 | 1,059.707 | 0 |
| 5 | 150 | 31 | 844 | 136 | 1,161 | 20.761 | 88 | 0 | 1,052.239 | 0 |
| 6 | 150 | 31 | 835 | 136 | 1,152 | 18.846 | 88 | 0 | 1,045.154 | 0 |
| 7 | 150 | 31 | 826 | 136 | 1,143 | 17.503 | 88 | 0 | 1,037.497 | 0 |
| 8 | 150 | 31 | 818 | 136 | 1,135 | 16.703 | 88 | 0 | 1,030.297 | 0 |
| 9 | 150 | 31 | 811 | 136 | 1,128 | 15.989 | 88 | 0 | 1,024.011 | 0 |
| 10 | 150 | 31 | 805 | 136 | 1,122 | 15.663 | 88 | 0 | 1,018.337 | 0 |

Period-11 NOPAT is $39.684 million; net investment is $14.903 million and owner cash flow $24.781 million. Terminal value is $425.789 million and PV of terminal value $174.662 million.

**Value:** PV of periods 1–10 **-$1,405.337 million** + PV terminal value $174.662 million + excess assets $734.543 million = **-$496.132 million**, or **-$0.2243 per share unfloored** and **$0 after flooring**. The smaller business survives, but the capital required before stabilization consumes more than the value left for current common holders.

## Outcome D — Safety reversal, probability 0.10

A severe event or safety-case failure causes an operating pause, remediation, customer loss and a restricted restart. The outcome remains a going concern, as specified by the weigh stage, but its continuation value does not compensate current holders for the remediation-period cash shortfall.

### Revenue drivers

| Period ending | TaaS trucks | TaaS revenue | DaaS trucks | DaaS revenue | License programs | Licensing revenue | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-24 | 100 | 38.000 | 20 | 3.600 | 0 | 0 | 41.600 |
| 2028-11-24 | 30 | 11.514 | 10 | 1.818 | 1 | 10.000 | 23.332 |
| 2029-11-24 | 40 | 15.506 | 30 | 5.509 | 2 | 20.000 | 41.014 |
| 2030-11-24 | 60 | 23.491 | 80 | 14.836 | 3 | 30.000 | 68.327 |
| 2031-11-24 | 80 | 31.634 | 180 | 33.716 | 3 | 45.000 | 110.350 |
| 2032-11-24 | 80 | 31.951 | 350 | 66.214 | 4 | 60.000 | 158.164 |
| 2033-11-24 | 70 | 28.236 | 550 | 105.090 | 5 | 75.000 | 208.327 |
| 2034-11-24 | 60 | 24.445 | 700 | 135.089 | 6 | 90.000 | 249.534 |
| 2035-11-24 | 50 | 20.574 | 760 | 148.135 | 6 | 96.000 | 264.709 |
| 2036-11-24 | 40 | 16.624 | 775 | 152.569 | 6 | 99.360 | 268.553 |

TaaS and DaaS start at the impaired prices of $0.3800 million and $0.1800 million per truck and rise 1% annually.

### Income and owner cash flow

| P | Revenue | Growth | Operating margin | Operating income | SBC | D&A | Capex | Δ working capital | Tax | Net income | Owner cash flow | Ending NOL | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 41.600 | — | -1,800% | -748.800 | 170 | 35 | 60 | 70.248 | 0 | -748.800 | -844.048 | 3,436.800 | -772.089 |
| 2 | 23.332 | -43.91% | -1,000% | -233.320 | 100 | 32 | 25 | -0.548 | 0 | -233.320 | -225.772 | 3,670.120 | -188.917 |
| 3 | 41.014 | 75.78% | -500% | -205.070 | 60 | 28 | 15 | 0.530 | 0 | -205.070 | -192.601 | 3,875.190 | -147.421 |
| 4 | 68.327 | 66.59% | -200% | -136.654 | 40 | 24 | 12 | 0.819 | 0 | -136.654 | -125.474 | 4,011.845 | -87.853 |
| 5 | 110.350 | 61.50% | -80% | -88.280 | 30 | 22 | 10 | 1.261 | 0 | -88.280 | -77.541 | 4,100.125 | -49.663 |
| 6 | 158.164 | 43.33% | -30% | -47.449 | 25 | 20 | 10 | 1.434 | 0 | -47.449 | -38.884 | 4,147.574 | -22.781 |
| 7 | 208.327 | 31.72% | -5% | -10.416 | 20 | 19 | 10 | 1.505 | 0 | -10.416 | -2.921 | 4,157.990 | -1.566 |
| 8 | 249.534 | 19.78% | 2% | 4.991 | 18 | 18 | 10 | 1.236 | 0.250 | 4.741 | 11.505 | 4,153.998 | 5.640 |
| 9 | 264.709 | 6.08% | 4% | 10.588 | 16 | 18 | 10 | 0.455 | 0.529 | 10.059 | 17.604 | 4,145.527 | 7.894 |
| 10 | 268.553 | 1.45% | 5% | 13.428 | 15 | 18 | 10 | 0.115 | 0.671 | 12.756 | 20.641 | 4,134.785 | 8.467 |

### Operating balance sheet

| P | Cash | Operating current assets | Fixed assets | Other assets | Total assets | Operating current liabilities | Other liabilities | Debt | Operating equity/funding | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150 | 31 | 831 | 136 | 1,148 | 29.752 | 88 | 0 | 1,030.248 | 0 |
| 2 | 150 | 31 | 824 | 136 | 1,141 | 30.300 | 88 | 0 | 1,022.700 | 0 |
| 3 | 150 | 31 | 811 | 136 | 1,128 | 29.770 | 88 | 0 | 1,010.230 | 0 |
| 4 | 150 | 31 | 799 | 136 | 1,116 | 28.950 | 88 | 0 | 999.050 | 0 |
| 5 | 150 | 31 | 787 | 136 | 1,104 | 27.690 | 88 | 0 | 988.310 | 0 |
| 6 | 150 | 31 | 777 | 136 | 1,094 | 26.255 | 88 | 0 | 979.745 | 0 |
| 7 | 150 | 31 | 768 | 136 | 1,085 | 24.750 | 88 | 0 | 972.250 | 0 |
| 8 | 150 | 31 | 760 | 136 | 1,077 | 23.514 | 88 | 0 | 965.486 | 0 |
| 9 | 150 | 31 | 752 | 136 | 1,069 | 23.059 | 88 | 0 | 957.941 | 0 |
| 10 | 150 | 31 | 744 | 136 | 1,061 | 22.943 | 88 | 0 | 950.057 | 0 |

Period-11 NOPAT is $10.423 million, net investment $3.914 million and owner cash flow $6.509 million. Terminal value is $111.837 million and PV of terminal value $45.876 million.

**Value:** PV of periods 1–10 **-$1,248.288 million** + PV terminal value $45.876 million + excess assets $734.543 million = **-$467.868 million**, or **-$0.2116 per share unfloored** and **$0 floored**.

## Outcome E — Funding failure, probability 0.10

This is a recovery valuation rather than a going-concern DCF. It assumes failure occurs around the end of period 1 after the present excess liquidity has been consumed.

| Recovery item at failure | Amount | Basis |
|---|---:|---|
| Minimum cash | 150.000 | Judgment |
| Restricted cash | 17.000 | Sourced balance; assumed released in wind-down |
| PP&E recovery | 75.600 | 40% × sourced $189 million PP&E; judgment |
| Other-current and other-asset recovery | 43.000 | 50% × ($31m + $55m); judgment |
| Intangible and ROU recovery | 0 | Judgment; no observable distressed market |
| **Gross recovery** | **285.600** | Derived |
| Reported liabilities | (211.000) | Sourced |
| Employee, contract, legal and wind-down claims | (250.000) | Judgment |
| **Unfloored recovery at failure** | **(175.400)** | Derived |
| Present value at 9.32% | **(160.446)** | Derived |
| Unfloored per share | **-$0.0726** | Derived |
| Floored common value | **$0** | Derived |

The $734.543 million otherwise classified as excess assets is not added again in E because the cause of this outcome is that commercialization consumes the available capital before replacement financing is obtained. Recovery is highly uncertain: a strategic buyer could pay for IP, but there is no primary-source basis for a specific distressed IP value.

## Material assumptions and evidence

1. **Discount rate — all outcomes.** The Treasury’s November 24, 2026 nominal par-yield row reports 4.91% at ten years. Damodaran reports a 4.41% implied U.S. premium on November 1, 2026 using trailing-12-month adjusted payout. The unrounded decimal sum is 9.32%. Both are sourced.

2. **Excess assets — all going-concern outcomes.** September 30 liquidity was $141 million cash plus $893 million short-term investments, excluding $17 million restricted cash. Management guided to approximately $250 million of fourth-quarter cash use. Estimated valuation-date liquidity is therefore `1,034 − 250×55/92 = $884.543 million`; after a judgmental $150 million operating minimum, excess assets are $734.543 million. This is an estimate, not a reported November 24 balance. Actual spending cadence and any post-quarter ATM sales are unknown. [Aurora 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), balance sheet lines 163–197 and liquidity lines 837–844; [Q3 shareholder letter](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/db/956/10062/shareholder_letter/26Q3_Shareholder_Letter.pdf), p.12/web lines 123–130. Retrieved November 24, 2026.

3. **Diluted shares — all outcomes.** The derived gross count is 2,020.448 million legal Class A and B shares on October 21 plus 109 million unvested RSUs, 77 million options and five million earnout shares, or 2,211.448 million. Exercise proceeds are ignored, making this conservative. The 21 million public/private warrants are excluded because unexercised warrants expired November 3. Award counts are from September 30 and may overlap modestly with shares issued by October 21, another conservative limitation. [Aurora 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), cover line 68; equity notes lines 547–617 and 685–696; expiration lines 941–954. Retrieved November 24, 2026.

4. **Period-1 run rate — A through D.** Q3 revenue was $3 million, operating loss $257 million including $54 million SBC, operating cash use $170 million and capex $36 million. Management subsequently reduced 2026 revenue guidance to approximately $9 million, moved the 200-truck milestone to February 2027 and retained a target of more than 1,000 trucks at year-end 2027. Period 1 is mostly fiscal 2027, so its revenue is not extrapolated from the $3 million quarter. A’s average 700 deployed trucks and B’s 550 reflect successful but incomplete ramping; C and D depart from guidance because their defining causes prevent that ramp. [Q3 shareholder letter](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/db/956/10062/shareholder_letter/26Q3_Shareholder_Letter.pdf), pp.10 and 12/web lines 85 and 123–139. Retrieved November 24, 2026.

5. **Revenue per truck — A through D.** Management’s illustrative operating assumptions are about 200,000 annual TaaS miles at approximately $2/mile and 250,000 DaaS miles at $0.85+/mile. These derive $0.400 million TaaS revenue and $0.2125 million DaaS revenue per truck. A escalates both 2.5% annually; B uses 1.5% TaaS and 1% DaaS because competition limits pricing; C uses 1%; D begins at impaired prices and uses 1%. Utilization, price and truck counts are judgments, not contracted volumes. [Aurora 2026 Analyst and Investor Day, Exhibit 99.2](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm), slides 40–44/web lines 319–347. Retrieved November 24, 2026.

6. **Margins — A through D.** Margin paths are judgments. A’s 30% terminal margin is slightly below the January 2026 U.S. system/application-software sector’s 32.98% unadjusted pre-tax margin. B’s 18% is between software and trucking’s 6.89%, reflecting a contested hybrid software/operations model. C’s 10% sits between transportation’s 7.57% and the nonfinancial market’s 13.14%. D’s 5% remains below trucking’s 6.89%. Management’s approximately 60% gross-margin objective is not adopted as an operating-margin forecast. [Damodaran, Margins by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html), January 2026 data, headings at lines 15–16 and sector rows 98–112; [Aurora Investor Day](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm), slides 43–45/web lines 339–354. Retrieved November 24, 2026.

7. **SBC — A through D.** SBC remains an expense. The starting $170–$190 million schedules are near the current run rate: nine-month 2026 SBC was $160 million, and $524 million of unrecognized RSU expense remained over 2.9 years. Later amounts are outcome judgments. No amount is added back to owner cash flow. [Aurora 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), lines 529–562 and 783–827. Retrieved November 24, 2026.

8. **Capex, D&A, working capital and other reinvestment — A through D.** Capex is outcome-specific and includes the near-term owned fleet before DaaS becomes asset-light. Fixed assets roll as prior fixed assets plus capex less D&A. Operating NWC moves from the sourced opening `31−100 = -$69 million` to 2% of revenue in A/B and 3% in C/D. The large period-1 investment reflects the release of accrued liabilities and establishment of positive working capital. No acquisition, purchased-intangible or capitalized-software spending is assumed because no such program is committed; GAAP R&D remains expensed. This may understate future reinvestment if Aurora purchases technology or capitalizes software. Balance-sheet inputs come from [Aurora 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), lines 163–197 and 653–679. Retrieved November 24, 2026.

9. **Taxes — A through D.** Aurora’s 2025 effective tax rate and cash taxes were effectively zero, versus a 21% federal statutory rate. It disclosed $2,688 million of federal NOLs and $3,142 million of state NOLs, with post-2017 federal NOLs limited to offsetting 80% of taxable income. The model conservatively starts with only the disclosed federal NOL, ignores 2026 tax losses and $248 million of federal R&D credits, and uses a judgmental 25% normalized combined rate. While NOLs remain, the 80% limitation creates a 5% modeled cash-tax rate on positive pretax income. Terminal NOPAT uses the full 25% rate, so unused NOLs after period 10 are not capitalized perpetually. [Aurora 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), Note 11, lines 2389–2431 and risk disclosure lines 933–939. Retrieved November 24, 2026.

10. **Financing liabilities — all outcomes.** Aurora reports no funded debt; `L=0`, interest expense is zero and the no-new-borrowing sensitivity equals base. The $80 million lease liability is operating because the underlying facilities are used in operations and rent is included in operating costs. The $23 million derivative liability relates to five million earnout shares and is represented through the diluted denominator rather than debt. No material pension, deposit financing or asset-backed warehouse line is disclosed. [Aurora 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), balance sheet lines 180–197; derivative note lines 600–638; lease note lines 640–643. Retrieved November 24, 2026.

11. **Operating balance sheet — A through D.** Opening fixed assets are $189 million PP&E plus $617 million acquired intangibles. The model retains $150 million minimum cash, $81 million ROU assets, $55 million other operating assets, $80 million lease liabilities and $8 million other liabilities. Current assets are the greater of $31 million or 5% of revenue; current liabilities are the plug required to produce the assumed NWC. The equity/funding line absorbs owner contributions and distributions while the share count remains fixed. Holding ROU assets and lease liabilities flat assumes expiring leases are replaced; undisclosed future lease commitments are a limitation.

12. **Terminal growth — A through D.** `g=3.5%`, matching CBO’s projected average nominal GDP growth for 2045–2054. Period-10 growth is 4.95% in A, 2.80% in B, 2.17% in C and 1.45% in D, each within two percentage points of `g`. [Congressional Budget Office, The Long-Term Budget Outlook: 2025 to 2055](https://www.cbo.gov/publication/61270), lines 959–961. Retrieved November 24, 2026.

13. **Return on new capital.** Aurora’s rough TTM ROIC is derived as `-$1,005m NOPAT / (($681m + $762m)/2) = -139.2931%`, where invested capital is book equity plus debt less cash and investments. This is distorted by Aurora’s pre-scale losses and cash-funded development. A uses `R=15%`, above `r` but well below the software-system sector’s 50.17% ROC and above trucking’s 9.36%, reflecting a successful software/physical-operations hybrid. B–D have no post-period-10 moat, so `R=r`. Damodaran defines ROC as after-tax operating income divided by book invested capital. [Damodaran, Margins and ROC](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html), January 2026 rows 99 and 107; [variable definitions](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/variable.htm), lines 52 and 60–65. Retrieved November 24, 2026.

14. **Ratio persistence sensitivity.** Period 5 is the pre-fade year. The sensitivity holds period 6–10 operating margin, capex/revenue, D&A/revenue and NWC/revenue at period-5 levels while leaving revenue drivers unchanged. Terminal margin is then the held period-5 margin.

15. **Limitations.** Aurora does not disclose realized DaaS pricing, customer-owned DaaS contribution margins, remote-support cost, hardware payments to AUMOVIO, route-validation cost, insurance cost or customer cancellations. Revenue volumes, cost fade, licensing economics, minimum cash and liquidation haircuts are therefore explicit judgments. The A and B values are particularly terminal-dependent; the negative pre-scale owner cash flows make B’s terminal value larger than its total equity value.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 30.0% | System/application software 32.98% unadjusted pre-tax margin | Structural installed-base, safety evidence, workflow and scale barrier | 15.0000% | Judgment between software ROC 50.17% and trucking ROC 9.36% |
| B | 18.0% | Judgment between software 32.98% and trucking 6.89% | None | 9.3200% | None; equals `r` |
| C | 10.0% | Transportation 7.57%; nonfinancial market 13.14% | None | 9.3200% | None; equals `r` |
| D | 5.0% | Below trucking 6.89% after damaged economics | None | 9.3200% | None; equals `r` |

## Sensitivities

Values are per share after flooring equity at zero. Base-minus-100 bp uses `r=8.32%`; base-plus-100 bp uses `r=10.32%`. In A the 5.68-point moat spread is retained, making sensitivity `R` 14% and 16%; in B–D, `R` continues to equal the sensitivity discount rate.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | $10.1904 | $6.7703 | $8.1977 | $5.4666 |
| B | 1.2536 | 0.8166 | 1.0083 | 0.0000 |
| C | 0.0000 | 0.0000 | 0.0000 | 0.0000 |
| D | 0.0000 | 0.0000 | 0.0000 | 0.0000 |
| E | 0.0000 | 0.0000 | 0.0000 | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Scaled moat | 0.25 | $8.1977 |
| B | Open competition | 0.35 | 1.0083 |
| C | Industrial reset | 0.20 | 0.0000 |
| D | Safety reversal | 0.10 | 0.0000 |
| E | Funding failure | 0.10 | 0.0000 |
|  | **Total / probability-weighted value** | **1.00** | **$2.4023** |