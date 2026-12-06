# Veeva Systems Inc. — refute stage

The review found two reproducible errors. Correcting the period-one stub and the double-counting of deferred commissions raises probability-weighted value from **$155.64 to $157.17 per share**. The outcomes, probabilities, discount rate, terminal moats, and other assumptions remain unchanged.

The independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261124T202031Z-5e98/workings/04-refute-recompute.ps1). It uses `[decimal]` arithmetic and repeated division for discount factors. Its control calculation gives `90.909090909091` for $100 discounted one year at 10%.

## Findings

### R1 — period one used the wrong FY2027 stub

Confirmed and applied.

The model said period one contained the remaining 68 days of FY2027, but calculated that component as:

`$3,684.500m × 68 / 365 = $686.427m`

That is 68 days of average full-year revenue, not 68 days of the current quarter. At the valuation date, H1 FY2027 was reported, Q3 had ended, and management had given Q3 guidance of $932m–$935m. Using the midpoint:

- FY2027 midpoint: `$3,684.500m`
- Less reported H1: `$1,810.911m`
- Less Q3 midpoint: `$933.500m`
- Implied Q4: `$940.089m`
- Remaining 68 of Q4’s 92 days: `$940.089m × 68 / 92 = $694.848m`

The corrected stub is therefore `$8.421m` higher. Subscription guidance and H1 service mix allocate implied Q4 revenue as `$416.153m` Commercial and `$523.936m` R&D and Quality. FY2028 assumptions are unchanged.

This uses guidance rather than unavailable Q3 actual results. On November 5, Veeva said it expected Q3 to meet or exceed prior guidance but did not provide complete actuals or revised product-area guidance. Sources: Veeva, [Q2 FY2027 prepared remarks, pp. 5–6](https://s206.q4cdn.com/200001835/files/doc_financials/2027/q2/Veeva-Q2-27-Earnings-Prepared-Remarks.pdf); [Q2 FY2027 Form 10-Q, Note 14, pp. 17–19](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm); and [November 5, 2026 Form 8-K, Item 2.02 and Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000039/veev-20261105.htm), all retrieved November 24, 2026.

Effect on weighted value: **+$0.24 per share**.

### R2 — deferred commissions were subtracted twice

Confirmed and applied.

The model’s working-capital definition explicitly included deferred commissions. Its “other reinvestment” ratios also explicitly included deferred-commission additions. Starting from net income:

- Commission amortization is already an expense.
- Subtracting the change in the deferred-commission asset converts that accounting expense into the cash cost of additions.
- Subtracting gross commission additions again as other reinvestment double-counts the same investment.

Veeva’s H1 FY2027 deferred-cost note demonstrates the relationship: opening deferred costs of `$29.961m`, additions of `$7.679m`, amortization of `$9.805m`, and ending deferred costs of `$27.835m`. TTM additions were `$19.959m`, or `0.5772%` of TTM revenue. Source: Veeva, [Q2 FY2027 Form 10-Q, cash-flow statement p. 7 and Note 4 p. 11](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm), retrieved November 24, 2026.

The correction removes `0.60%` of revenue from forecast other reinvestment, matching the model’s ratio precision. Acquisitions, bought intangibles, and separately capitalized software remain in that line.

| Outcome | Other-reinvestment ratios before, P1/P3/P10 | Corrected ratios, P1/P3/P10 |
|---|---:|---:|
| O1 | 2.0% / 2.5% / 1.0% | 1.4% / 1.9% / 0.4% |
| O2 | 1.2% / 1.2% / 0.8% | 0.6% / 0.6% / 0.2% |
| O3 | 1.5% / 1.5% / 0.8% | 0.9% / 0.9% / 0.2% |
| O4 | 2.5% / 3.0% / 1.2% | 1.9% / 2.4% / 0.6% |
| O5 | 2.0% / 1.5% / 0.6% | 1.4% / 0.9% / 0.0% |

Effect on weighted value: **+$1.28 per share**.

### Other arithmetic checks

No additional calculation error reproduced.

- TTM baseline figures independently reconcile as FY2026 plus H1 FY2027 less H1 FY2026.
- `r = 4.9200% + 4.4100% = 9.3300%`, with no intermediate rounding.
- Probabilities sum to exactly `1.00`.
- The original valuation formulas reproduce the model’s unrounded values: O1 `$199.189115`, O2 `$155.682825`, O3 `$112.311474`, O4 `$166.265228`, and O5 `$56.926176`; weighted value `$155.644982`.
- Discount factors are produced by repeated division and end at `0.409832617` in period 10.
- Period-11 net investment equals `(g/R) × NOPAT` in every outcome.
- All 50 operating balance sheets balance to zero under the model’s equity-plug convention. This proves the arithmetic, not the economic accuracy of the ratios.
- With `L = 0`, debt, interest, and net borrowing are zero; consequently the no-new-borrowing sensitivity equals base value.
- All owner-cash-flow forecasts remain positive, so the owner-funding-shortfall convention is not invoked.
- Every unfloored equity value is positive, so the zero floor has no effect.

The Treasury input is the [U.S. Treasury Daily Treasury Par Yield Curve, November 23, 2026 row, “10 Yr”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved November 24, 2026. The premium is Damodaran’s [Implied Equity Risk Premium, November 1, 2026, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), retrieved November 24, 2026.

### Outcomes and probabilities

The outcome set remains defensible and the probabilities retain stated rationales:

- O1 requires the outcome-dependent integrated clinical/data/network position to become structural.
- O2 assumes only that today’s regulated-workflow, configured-system, common-platform, and domain-knowledge barriers persist.
- O3 is caused by failure of the Commercial CRM migration while R&D and Quality captivity survives.
- O4 is caused by horizontal Aspen product-market fit, which is separate from stronger performance by the life-sciences core.
- O5 requires company-wide moat failure, not merely weaker growth.

Thus O1 and O2 are not merely high and middle numerical versions of the same cause, while O4 is not simply a more optimistic life-sciences forecast. Veeva’s Investor Day identifies the CRM transition separately from Aspen and describes Aspen as an early horizontal platform whose success still requires execution and luck. Sources: Veeva, [2026 Investor Day presentation, Vault CRM p. 18 and Aspen p. 34](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf), retrieved November 24, 2026.

A separate default or liquidation outcome remains unsupported. Veeva disclosed `$7.243bn` of cash and short-term investments, no funded debt, positive cash generation, and no going-concern warning. Source: Veeva, [Q2 FY2027 Form 10-Q, balance sheet p. 4, cash-flow statement p. 7, and liquidity discussion p. 27](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm), retrieved November 24, 2026.

No probability changes are applied.

### Moats and terminal return

The `R` treatment survives review.

- O1 and O2 retain company-wide structural barriers in configured systems, regulated workflows, the common Vault platform, and life-sciences know-how.
- In O3, R&D and Quality represents approximately three-quarters of period-10 revenue, so the surviving moat is large enough to carry terminal economics.
- In O4, the moated life-sciences core represents approximately 93% of period-10 revenue. No terminal moat is credited specifically to Aspen.
- O5 has no terminal moat and correctly uses `R = r`.

Regulation is not an exclusive license, but it increases customer validation and switching work when combined with embedded data, integrations, configuration, training, and organizational change. The 10-K also confirms substantial competitors, so the barriers are not absolute. Source: Veeva, [FY2026 Form 10-K, Item 1 pp. 6–10 and risk factors pp. 18–24](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm), retrieved November 24, 2026.

The `22.95%` return benchmark for O1–O4 is Damodaran’s January 2026 normalized ten-year ROIC for U.S. system and application software. It is a sector benchmark rather than a direct observation of Veeva’s incremental returns, but it meets the model-stage benchmark requirement and is materially below Veeva’s distorted book ROIC. Source: Damodaran, [Return on Capital by Sector, Software (System & Application) row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), retrieved November 24, 2026.

### Margins and fade

The terminal margins remain within the cited benchmarks:

- O1’s 36% is close to Adobe’s derived 35.45% nine-month FY2026 GAAP operating margin. Source: Adobe, [Q3 FY2026 Form 10-Q, p. 4](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), retrieved November 24, 2026.
- O2’s 32% is within Cadence’s 31.75%–32.75% FY2026 GAAP guidance.
- O3’s 28% approximates Cadence’s 28.2% FY2025 result.
- O4’s 34% lies between the Cadence and Adobe benchmarks.
- O5’s 15% remains an explicitly labeled judgment following company-wide commoditization.

Cadence source: Cadence Design Systems, [FY2025 results and FY2026 outlook, Form 8-K Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/813672/000081367226000013/cdns02172026ex9901.htm), retrieved November 24, 2026.

The pre-fade sensitivity is lower than base in O3–O5 because each has a depressed period-three margin that subsequently recovers. That direction is consistent with the stated paths, not a calculation error. The moat test gates only `R`; none of these margins depends on qualifying for a moat.

### Excess assets, shares, and later evidence

The excess-assets estimate remains `$6,956.722m`: reported liquid assets of `$7,242.947m`, less `$184.225m` minimum operating cash and `$102m` of potentially trapped foreign cash. Excluding all `$102m` is conservative because the filing says only an undisclosed portion is indefinitely reinvested. No filing establishes cash generated, repurchases, acquisitions, or exercises between July 31 and November 24, so changing the balance would replace one unsupported estimate with another.

The `170.746m` diluted-share estimate remains a model-policy input held constant. It is based on the latest 161.909m basic count plus unreleased RSUs and treasury-stock-method incremental options. The exact valuation-date diluted count is not reported and cannot be established until a later filing. Sources: Veeva, [Q2 FY2027 Form 10-Q, cover and Notes 8–9, pp. 15–17](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm), retrieved November 24, 2026.

The valuation and retrieval dates are both November 24, 2026, so there is no elapsed post-valuation interval. Veeva’s November 12 announcement only scheduled Q3 results for December 3 and provided no new operating results. Source: Veeva, [“Veeva to Release Fiscal 2027 Third Quarter Results on December 3, 2026”](https://ir.veeva.com/news/news-details/2026/Veeva-to-Release-Fiscal-2027-Third-Quarter-Results-on-December-3-2026/default.aspx), retrieved November 24, 2026.

## Corrections and recomputation

### Trailing baseline

All amounts are USD millions. Negative working-capital investment is a cash release.

| Line | Model baseline | Independent recomputation | Difference |
|---|---:|---:|---:|
| Revenue | 3,458.098 | 3,458.098 | 0.000 |
| Operating income | 1,034.859 | 1,034.859 | 0.000 |
| Net income | 1,014.772 | 1,014.772 | 0.000 |
| D&A | 40.482 | 40.482 | 0.000 |
| Capex | 26.691 | 26.691 | 0.000 |
| Working-capital investment | (50.711) | (50.711) | 0.000 |
| SBC | 494.589 | 494.589 | 0.000 |
| Deferred-commission additions | 19.959 | 19.959 | 0.000 |
| Acquisitions | 81.833 | 81.833 | 0.000 |

Inputs come from the FY2026 statements and H1 FY2027 and FY2026 comparative statements: Veeva [FY2026 Form 10-K, pp. 56–59](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm) and [Q2 FY2027 Form 10-Q, pp. 4–7](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm), retrieved November 24, 2026.

### Corrected owner-cash-flow schedules

All amounts except discount factors are USD millions. Net income is derived from GAAP operating margins, which include SBC, at a 23% tax rate. SBC is not added back.

#### O1 — Integrated Standard

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,192.763 | 1,000.813 | 50.313 | 50.313 | (35.272) | 58.699 | 977.386 | 0.914662032 | 893.978 |
| 2 | 4,850.522 | 1,269.867 | 60.632 | 65.482 | (41.479) | 80.034 | 1,226.462 | 0.836606633 | 1,026.066 |
| 3 | 5,563.894 | 1,585.153 | 72.331 | 83.458 | (46.511) | 105.714 | 1,514.823 | 0.765212324 | 1,159.161 |
| 4 | 6,327.613 | 1,795.777 | 82.259 | 93.106 | (42.005) | 106.665 | 1,720.268 | 0.699910659 | 1,204.034 |
| 5 | 7,084.063 | 2,002.665 | 92.093 | 102.213 | (41.605) | 104.237 | 1,929.912 | 0.640181706 | 1,235.495 |
| 6 | 7,804.842 | 2,197.843 | 101.463 | 110.383 | (39.643) | 98.118 | 2,130.448 | 0.585549900 | 1,247.484 |
| 7 | 8,459.480 | 2,372.884 | 109.973 | 117.224 | (36.005) | 88.220 | 2,313.418 | 0.535580262 | 1,239.021 |
| 8 | 9,017.388 | 2,519.458 | 117.226 | 122.379 | (30.685) | 74.716 | 2,470.275 | 0.489874931 | 1,210.126 |
| 9 | 9,495.190 | 2,642.511 | 123.437 | 126.150 | (26.279) | 58.328 | 2,607.750 | 0.448070000 | 1,168.454 |
| 10 | 9,874.997 | 2,737.349 | 128.375 | 128.375 | (20.889) | 39.500 | 2,718.739 | 0.409832617 | 1,114.228 |

#### O2 — Durable Specialist

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,076.280 | 957.314 | 48.915 | 40.763 | (21.063) | 24.458 | 962.072 | 0.914662032 | 879.971 |
| 2 | 4,567.429 | 1,125.415 | 54.809 | 50.242 | (24.557) | 27.405 | 1,127.135 | 0.836606633 | 942.969 |
| 3 | 5,083.786 | 1,311.363 | 61.005 | 61.005 | (25.818) | 30.503 | 1,306.678 | 0.765212324 | 999.886 |
| 4 | 5,594.592 | 1,433.894 | 67.135 | 67.135 | (25.540) | 30.371 | 1,429.064 | 0.699910659 | 1,000.217 |
| 5 | 6,085.707 | 1,549.725 | 73.028 | 73.028 | (24.556) | 29.559 | 1,544.722 | 0.640181706 | 988.903 |
| 6 | 6,542.052 | 1,655.139 | 78.505 | 78.505 | (22.817) | 28.037 | 1,649.919 | 0.585549900 | 966.110 |
| 7 | 6,948.318 | 1,746.460 | 83.380 | 83.380 | (20.313) | 25.808 | 1,740.965 | 0.535580262 | 932.426 |
| 8 | 7,303.344 | 1,823.645 | 87.640 | 87.640 | (17.751) | 22.953 | 1,818.443 | 0.489874931 | 890.810 |
| 9 | 7,617.819 | 1,889.600 | 91.414 | 91.414 | (15.724) | 19.589 | 1,885.735 | 0.448070000 | 844.941 |
| 10 | 7,884.443 | 1,942.727 | 94.613 | 94.613 | (13.331) | 15.769 | 1,940.289 | 0.409832617 | 795.194 |

#### O3 — Commercial Fracture

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,860.514 | 832.327 | 46.326 | 38.605 | 47.633 | 34.745 | 757.670 | 0.914662032 | 693.012 |
| 2 | 4,033.043 | 807.415 | 48.397 | 40.330 | 14.127 | 36.297 | 765.057 | 0.836606633 | 640.052 |
| 3 | 4,271.730 | 789.416 | 51.261 | 42.717 | 14.198 | 38.446 | 745.315 | 0.765212324 | 570.325 |
| 4 | 4,534.422 | 857.913 | 54.413 | 46.640 | (3.328) | 36.275 | 832.739 | 0.699910659 | 582.843 |
| 5 | 4,789.715 | 927.289 | 57.477 | 50.634 | (2.779) | 33.528 | 903.382 | 0.640181706 | 578.329 |
| 6 | 5,044.399 | 998.791 | 60.533 | 54.768 | (2.400) | 30.266 | 976.690 | 0.585549900 | 571.901 |
| 7 | 5,292.795 | 1,071.262 | 63.514 | 58.977 | (1.897) | 26.464 | 1,051.232 | 0.535580262 | 563.019 |
| 8 | 5,522.840 | 1,142.123 | 66.274 | 63.118 | (1.149) | 22.091 | 1,124.337 | 0.489874931 | 550.784 |
| 9 | 5,729.569 | 1,210.085 | 68.755 | 67.118 | (0.337) | 17.189 | 1,194.871 | 0.448070000 | 535.386 |
| 10 | 5,901.456 | 1,272.354 | 70.817 | 70.817 | 0.655 | 11.803 | 1,259.896 | 0.409832617 | 516.347 |

#### O4 — Horizontal Breakout

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,092.554 | 945.380 | 49.111 | 53.203 | (1.414) | 77.759 | 864.943 | 0.914662032 | 791.130 |
| 2 | 4,608.114 | 1,064.474 | 59.905 | 76.034 | (23.200) | 99.074 | 972.472 | 0.836606633 | 813.576 |
| 3 | 5,165.156 | 1,193.151 | 72.312 | 103.303 | (25.067) | 123.964 | 1,063.263 | 0.765212324 | 813.622 |
| 4 | 5,736.990 | 1,350.487 | 81.137 | 110.642 | (29.830) | 122.935 | 1,227.878 | 0.699910659 | 859.405 |
| 5 | 6,306.423 | 1,512.280 | 90.092 | 117.119 | (30.536) | 118.921 | 1,396.867 | 0.640181706 | 894.249 |
| 6 | 6,851.054 | 1,673.027 | 98.851 | 122.340 | (30.180) | 111.574 | 1,568.144 | 0.585549900 | 918.226 |
| 7 | 7,350.020 | 1,827.215 | 107.100 | 126.000 | (28.773) | 100.800 | 1,736.287 | 0.535580262 | 929.921 |
| 8 | 7,793.422 | 1,971.736 | 114.675 | 128.035 | (26.787) | 86.841 | 1,898.321 | 0.489874931 | 929.940 |
| 9 | 8,186.309 | 2,107.156 | 121.625 | 128.642 | (24.930) | 70.168 | 2,054.901 | 0.448070000 | 920.740 |
| 10 | 8,521.151 | 2,230.837 | 127.817 | 127.817 | (22.589) | 51.127 | 2,202.300 | 0.409832617 | 902.574 |

#### O5 — Suite Commoditized

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,399.994 | 575.959 | 40.800 | 27.200 | 114.751 | 47.600 | 427.208 | 0.914662032 | 390.751 |
| 2 | 2,986.225 | 344.909 | 34.342 | 20.904 | 38.138 | 34.342 | 285.868 | 0.836606633 | 239.159 |
| 3 | 2,697.164 | 166.145 | 29.669 | 16.183 | 29.862 | 24.274 | 125.494 | 0.765212324 | 96.030 |
| 4 | 2,529.198 | 175.273 | 27.460 | 16.620 | 0.000 | 19.511 | 166.602 | 0.699910659 | 116.606 |
| 5 | 2,458.308 | 189.290 | 26.339 | 17.559 | 0.000 | 15.803 | 182.266 | 0.640181706 | 116.683 |
| 6 | 2,458.308 | 208.219 | 25.988 | 18.964 | 0.000 | 12.643 | 202.600 | 0.585549900 | 118.632 |
| 7 | 2,482.891 | 229.419 | 25.893 | 20.573 | 0.000 | 9.577 | 225.163 | 0.535580262 | 120.593 |
| 8 | 2,507.720 | 251.023 | 25.794 | 22.211 | 0.000 | 6.448 | 248.157 | 0.489874931 | 121.566 |
| 9 | 2,532.797 | 273.036 | 25.690 | 23.881 | 0.000 | 3.256 | 271.588 | 0.448070000 | 121.691 |
| 10 | 2,558.125 | 295.463 | 25.581 | 25.581 | 0.000 | 0.000 | 295.463 | 0.409832617 | 121.091 |

### Terminal and valuation recomputation

| ID | g | R | P11 reinvestment / NOPAT | P11 NOPAT | P11 net investment | Terminal value | PV P1–P10 | PV terminal | Excess assets | Unfloored equity | Value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.0% | 22.95% | 13.0719% | 2,819.470 | 368.558 | 38,718.983 | 11,498.047 | 15,868.302 | 6,956.722 | 34,323.071 | $201.02 |
| O2 | 2.5% | 22.95% | 10.8932% | 1,991.295 | 216.917 | 25,979.183 | 9,241.426 | 10,647.117 | 6,956.722 | 26,845.265 | $157.22 |
| O3 | 2.0% | 22.95% | 8.7146% | 1,297.801 | 113.098 | 16,162.385 | 5,801.996 | 6,623.873 | 6,956.722 | 19,382.591 | $113.52 |
| O4 | 3.0% | 22.95% | 13.0719% | 2,297.763 | 300.361 | 31,554.524 | 8,773.384 | 12,932.073 | 6,956.722 | 28,662.179 | $167.86 |
| O5 | 1.0% | 9.33% | 10.7181% | 298.418 | 31.985 | 3,198.479 | 1,562.801 | 1,310.841 | 6,956.722 | 9,830.364 | $57.57 |

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Period one used 68/365 of full-year FY2027 rather than 68/92 of the implied Q4 residual; Veeva Q2 prepared remarks pp. 5–6, Q2 10-Q pp. 17–19, and November 5 Form 8-K Item 2.02 | Confirmed, applied | +$0.24 |
| R2 | Calculation error | Deferred commissions were included in NWC and again in other reinvestment; Veeva Q2 10-Q cash-flow statement p. 7 and deferred-cost Note 4 p. 11 | Confirmed, applied | +$1.28 |
| R3 | Calculation error | Independent decimal recomputation reproduced the remaining baseline, discounting, terminal, balance-sheet, and probability arithmetic | Rejected | $0.00 |
| R4 | Assumption | The outcomes have distinct causes and no sourced default mechanism is missing; Veeva Investor Day pp. 18 and 34 and Q2 10-Q pp. 4, 7, and 27 | Rejected | $0.00 |
| R5 | Assumption | O1–O4 retain a sufficiently large terminal moat and O5 does not; Veeva FY2026 10-K pp. 6–10 and 18–24, Investor Day, and Damodaran sector ROIC | Rejected | $0.00 |
| R6 | Assumption | Period-10 margins remain within the cited Adobe and Cadence benchmarks or are labeled judgments | Rejected | $0.00 |
| R7 | Assumption | No filing supports changing excess assets or the policy-fixed diluted count before the next 10-Q; Veeva Q2 10-Q pp. 1, 4, 15–17, and 27 | Rejected | $0.00 |
| R8 | Assumption | No post-valuation operating evidence exists through retrieval; Veeva’s November 12 release only schedules results for December 3 | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated Standard | $199.19 | $201.02 |
| O2 Durable Specialist | $155.68 | $157.22 |
| O3 Commercial Fracture | $112.31 | $113.52 |
| O4 Horizontal Breakout | $166.27 | $167.86 |
| O5 Suite Commoditized | $56.93 | $57.57 |
| **Probability weighted** | **$155.64** | **$157.17** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $232.69 | $178.00 | $201.02 | $204.18 |
| O2 | $177.71 | $141.96 | $157.22 | $161.10 |
| O3 | $125.67 | $104.30 | $113.52 | $106.25 |
| O4 | $193.49 | $149.28 | $167.86 | $155.58 |
| O5 | $59.71 | $55.86 | $57.57 | $52.56 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Standard | 0.25 | $201.02 |
| O2 | Durable Specialist | 0.50 | $157.22 |
| O3 | Commercial Fracture | 0.15 | $113.52 |
| O4 | Horizontal Breakout | 0.05 | $167.86 |
| O5 | Suite Commoditized | 0.05 | $57.57 |
| **Probability-weighted finding** |  | **1.00** | **$157.17** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.25 → 0.25 | $199.19 → $199.51 |
| R1 | O2 | 0.50 → 0.50 | $155.68 → $155.92 |
| R1 | O3 | 0.15 → 0.15 | $112.31 → $112.47 |
| R1 | O4 | 0.05 → 0.05 | $166.27 → $166.51 |
| R1 | O5 | 0.05 → 0.05 | $56.93 → $56.97 |
| R2 | O1 | 0.25 → 0.25 | $199.51 → $201.02 |
| R2 | O2 | 0.50 → 0.50 | $155.92 → $157.22 |
| R2 | O3 | 0.15 → 0.15 | $112.47 → $113.52 |
| R2 | O4 | 0.05 → 0.05 | $166.51 → $167.86 |
| R2 | O5 | 0.05 → 0.05 | $56.97 → $57.57 |