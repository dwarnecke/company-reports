**December 4, 2026 | CHTR Class A | \(r=0.0970=0.0508+0.0462\) | \(g=2.00\%\) | 164.783045 million diluted common-equivalent shares | Excess assets $0 | \(L=77.440395\%\) | USD billions except per-share amounts, customer counts and rates.** The Treasury input is the December 3 nominal 10-year par yield, the latest published Treasury row I could verify. The premium is Damodaran’s December 1 implied U.S. equity risk premium using trailing-12-month adjusted payout. Sources were retrieved December 4, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 3 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?os=vbkn42...&page=2) [Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## 1. Forecasts and valuation

The probability-weighted value is **$378.81 per Class A share**. Bundle Recovery is worth **$726.05** and Footprint Stabilization **$394.59**. Access Displacement remains a going concern but requires enough capital from common owners to produce a negative unfloored value. In Balance-Sheet Restructuring, the estimated estate falls short of senior claims.

### Opening period and capital structure

Period 1 covers December 5, 2026 through December 4, 2027. I modeled the remaining **27 days of Q4 2026** from the combined Q3 product trends, weighted by **27/92** of projected Q4. The next **338 days** use **338/365** of FY2027. Projected combined Q4 revenue is **$16.411 billion**, versus Q3’s **$16.505 billion**, as broadband and video losses offset mobile gains. Q4 normalized EBIT is **$3.251 billion** after SBC and before separately modeled integration cash costs. Q4 capex of **$3.150 billion** brings the combined FY2026 estimate to **$13.074 billion**, close to management’s **$13.0 billion** pro forma guidance excluding transition capex. FY2027 capex remains near that level as network upgrades continue. [Charter, Q3 2026 results, combined product results, adjusted EBITDA reconciliation and capital expenditure addendum](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm)

The September cash level of **$573 million** is the assumed minimum operating balance. The **$43 million** of restricted cash is tied to handset receivables. I estimated **$624 million** of owner cash after claims from September 30 through the valuation date and applied it to debt. The estimate uses 65 days of projected Q4 cash generation and follows management’s stated near-term deleveraging direction. This cash is already reflected in estimated opening principal of **$110.130 billion**. The December debt balance and payment dates are estimates. [Charter, Q3 2026 Form 10-Q, balance sheet, Notes 5–7 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) [Charter, 3Q26 Debt Schedules, leverage target and maturities](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318)

The debt share uses **$109.232 billion** of September financing debt at carrying value over **$141.053 billion** of invested capital. Financing debt includes **$107.052 billion** of reported debt, **$1.180 billion** of deferred vendor-payment borrowing and an estimated **$1.000 billion** of finance leases. Accrued interest and debt-related currency hedges remain separate financing liabilities. Invested capital includes those liabilities, the separately recorded Series A preferred and total reported equity. The handset receivables and their **$1.696 billion** dedicated financing facility are netted in operating capital. Operating leases and ordinary trade and capex accruals remain operating. The residual pension obligation is operating, with the nonservice pension benefit excluded from recurring income. Deferred taxes are operating liabilities. No distinct incremental pension contribution or contingent exchange-related tax benefit is forecast. [Charter, Q3 2026 Form 10-Q, balance sheet and Notes 3, 5–7 and 10](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) [Charter, FY2025 Form 10-K, lease, tax and pension notes](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm)

The diluted denominator combines **114.454 million** Class A shares, the **1.218 million** employee-plan dilution proxy and **49.111 million** common-equivalent Cox and Advance/Newhouse units. It stays constant. The annual schedules deduct Cox’s **$412.5 million** preferred dividend and include interest on the separate mandatory-redeemable Series A preferred. At valuation, I replace the Cox coupon’s implied growing perpetuity with a fixed coupon, adjust for Series A’s 2039 redemption, and value the Cox conversion transfer using the modeled common value at each annual exercise date. Cox can elect conversion subject to the governing agreements. Its **$6 billion** preference and initial **$477.41** conversion price imply **12.568 million** additional equivalents on exercise. The modeled option transfers **$4.924 billion** of present value in A and **$1.033 billion** in B. This is an annual-date, conditional-path estimate of the contractual claim. It omits volatility-based option value and unverified exchange-related tax benefits. [Charter, Q3 2026 Form 10-Q, cover and Notes 2–3, 8–9 and 14–15](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) [Charter Holdings LLC agreement, Sections 3.3–3.4](https://www.sec.gov/Archives/edgar/data/1091667/000114036126033909/ef20080687_ex10-4.htm) [Charter Series A certificate of designations](https://www.sec.gov/Archives/edgar/data/1091667/000114036126033909/ef20080687_ex3-3.htm)

The tables show normalized earnings and owner cash before the separate conversion allocation. SBC is expensed throughout. Other investment includes recurring other operating capital, integration cash costs and the cash benefit of deferred taxes. Each operating balance sheet includes **$97.663 billion** of franchise rights and goodwill in net operating capital. The other financing and preferred balance is **$7.853 billion** throughout the explicit schedules. The PowerShell model checks the asset and funding sides in each year.

### A. Bundle Recovery | 25% | $726.05 per share

Organic broadband growth resumes as the Cox footprint adopts Spectrum offers and paid mobile attachment improves retention. The model moves toward **38 million** home internet accounts on **74.7 million** residential passings. Growth is strongest while mobile adds and broadband penetration improve, then reaches **2.68%** in P10. Margin rises from **19.6% to 30.4%** as recovered access revenue spreads network and service costs, retained savings reach **$2.0 billion**, and acquired amortization runs off. Marketing, network and care costs still grow in the later years. Capex falls as the current build wave ends and rises again with the larger installed base.

| P | Home internet | Mobile service | Video/voice | SMB | Enterprise | Ads/devices/other | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 28.30 | 5.39 | 14.39 | 6.70 | 4.37 | 6.28 | 65.43 |
| 2 | 29.37 | 6.26 | 13.27 | 6.93 | 4.64 | 6.87 | 67.34 |
| 3 | 30.74 | 7.07 | 12.27 | 7.18 | 4.89 | 6.99 | 69.14 |
| 4 | 31.94 | 7.81 | 11.14 | 7.41 | 4.90 | 6.99 | 70.19 |
| 5 | 33.18 | 8.56 | 10.00 | 7.65 | 4.89 | 6.99 | 71.27 |
| 6 | 34.73 | 9.31 | 9.27 | 7.96 | 5.06 | 7.26 | 73.59 |
| 7 | 36.32 | 10.09 | 8.53 | 8.27 | 5.23 | 7.54 | 75.98 |
| 8 | 37.56 | 10.78 | 7.99 | 8.54 | 5.46 | 7.70 | 78.03 |
| 9 | 38.84 | 11.50 | 7.45 | 8.81 | 5.69 | 7.85 | 80.13 |
| 10 | 40.13 | 12.24 | 6.90 | 9.08 | 5.93 | 8.00 | 82.28 |

| P | EBIT | Margin | Interest | Book tax | Cash tax | Common NI | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12.85 | 19.6% | 5.90 | 1.67 | 1.23 | 4.86 | 12.61 | 12.97 | 0.27 | 0.23 | 0.67 | 4.67 |
| 2 | 14.95 | 22.2% | 5.96 | 2.16 | 1.66 | 6.42 | 12.69 | 12.03 | 0.47 | 0.00 | -0.15 | 6.46 |
| 3 | 16.99 | 24.6% | 6.00 | 2.64 | 2.14 | 7.94 | 12.38 | 11.18 | 0.44 | -0.17 | -0.72 | 8.15 |
| 4 | 18.17 | 25.9% | 6.01 | 2.92 | 2.49 | 8.83 | 12.05 | 11.13 | 0.35 | -0.16 | -0.56 | 8.99 |
| 5 | 19.37 | 27.2% | 6.10 | 3.18 | 2.85 | 9.67 | 11.72 | 11.08 | 0.35 | -0.11 | -0.31 | 9.76 |
| 6 | 20.42 | 27.7% | 6.15 | 3.42 | 3.21 | 10.43 | 11.62 | 11.24 | 0.40 | 0.02 | 0.03 | 10.42 |
| 7 | 22.17 | 29.2% | 6.20 | 3.83 | 3.70 | 11.72 | 10.88 | 11.40 | 0.41 | 0.11 | 0.80 | 11.49 |
| 8 | 23.23 | 29.8% | 6.30 | 4.06 | 4.03 | 12.46 | 10.73 | 11.66 | 0.35 | 0.21 | 1.15 | 12.12 |
| 9 | 24.10 | 30.1% | 6.41 | 4.25 | 4.25 | 13.03 | 10.82 | 11.91 | 0.35 | 0.25 | 1.31 | 12.65 |
| 10 | 25.01 | 30.4% | 6.52 | 4.44 | 4.44 | 13.64 | 10.90 | 12.17 | 0.35 | 0.25 | 1.45 | 13.22 |

| P | Net PPE | Customer assets | Net WC | Other operating net of DTL | Net operating capital | Debt | Common book equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 64.38 | 4.94 | -5.94 | -19.44 | 141.61 | 110.80 | 22.96 |
| 2 | 64.71 | 3.95 | -5.47 | -19.73 | 141.13 | 110.65 | 22.63 |
| 3 | 64.48 | 2.98 | -5.02 | -20.03 | 140.08 | 109.93 | 22.30 |
| 4 | 64.51 | 2.04 | -4.68 | -20.24 | 139.29 | 109.37 | 22.07 |
| 5 | 64.79 | 1.13 | -4.33 | -20.36 | 138.89 | 109.06 | 21.98 |
| 6 | 65.30 | 0.23 | -3.93 | -20.34 | 138.93 | 109.09 | 21.99 |
| 7 | 66.05 | 0.00 | -3.52 | -20.23 | 139.97 | 109.89 | 22.23 |
| 8 | 66.98 | 0.00 | -3.17 | -20.02 | 141.45 | 111.04 | 22.56 |
| 9 | 68.07 | 0.00 | -2.82 | -19.77 | 143.14 | 112.35 | 22.94 |
| 10 | 69.34 | 0.00 | -2.47 | -19.52 | 145.02 | 113.80 | 23.36 |

### B. Footprint Stabilization | 50% | $394.59 per share

Residential internet accounts settle around **30 million** on **72.3 million** passings. Mobile and selected commercial growth offset ongoing video and voice attrition. Revenue bottoms near P5 and grows **0.32%** in P10. EBIT margin bottoms at **17.9%** in P2 as promotions and weaker access revenue absorb savings. It increases to **25.3%** as net access pricing recovers gradually, retained savings reach **$1.2 billion**, expensive rebuild cohorts pass through depreciation, and acquired amortization ends. Customer service and marketing cost per subscriber remain above A.

| P | Home internet | Mobile service | Video/voice | SMB | Enterprise | Ads/devices/other | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27.36 | 5.31 | 14.33 | 6.61 | 4.32 | 6.21 | 64.12 |
| 2 | 27.04 | 5.90 | 13.17 | 6.67 | 4.43 | 6.55 | 63.77 |
| 3 | 27.17 | 6.37 | 12.19 | 6.83 | 4.57 | 6.57 | 63.70 |
| 4 | 27.72 | 6.79 | 11.10 | 6.97 | 4.49 | 6.54 | 63.60 |
| 5 | 28.27 | 7.20 | 10.01 | 7.11 | 4.40 | 6.50 | 63.50 |
| 6 | 28.72 | 7.67 | 9.11 | 7.33 | 4.43 | 6.68 | 63.96 |
| 7 | 29.17 | 8.16 | 8.22 | 7.55 | 4.47 | 6.86 | 64.42 |
| 8 | 29.42 | 8.50 | 7.65 | 7.70 | 4.47 | 6.90 | 64.66 |
| 9 | 29.65 | 8.86 | 7.08 | 7.85 | 4.48 | 6.95 | 64.88 |
| 10 | 29.88 | 9.22 | 6.50 | 8.01 | 4.49 | 7.00 | 65.09 |

| P | EBIT | Margin | Interest | Book tax | Cash tax | Common NI | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11.51 | 18.0% | 5.90 | 1.35 | 0.99 | 3.85 | 12.56 | 12.66 | 0.15 | 0.30 | 0.43 | 3.72 |
| 2 | 11.42 | 17.9% | 5.96 | 1.31 | 1.01 | 3.74 | 12.47 | 11.41 | 0.20 | 0.15 | -0.55 | 3.90 |
| 3 | 11.65 | 18.3% | 6.01 | 1.35 | 1.10 | 3.87 | 12.12 | 10.30 | 0.18 | 0.05 | -1.24 | 4.23 |
| 4 | 12.35 | 19.4% | 6.02 | 1.52 | 1.30 | 4.41 | 11.40 | 9.84 | 0.15 | 0.02 | -1.07 | 4.72 |
| 5 | 13.05 | 20.6% | 6.15 | 1.66 | 1.48 | 4.83 | 10.68 | 9.38 | 0.15 | 0.01 | -0.88 | 5.09 |
| 6 | 13.91 | 21.7% | 6.21 | 1.85 | 1.73 | 5.44 | 10.09 | 9.31 | 0.18 | 0.06 | -0.42 | 5.56 |
| 7 | 15.41 | 23.9% | 6.27 | 2.19 | 2.12 | 6.54 | 8.86 | 9.24 | 0.18 | 0.11 | 0.51 | 6.39 |
| 8 | 15.91 | 24.6% | 6.38 | 2.29 | 2.27 | 6.83 | 8.43 | 9.30 | 0.11 | 0.16 | 0.89 | 6.58 |
| 9 | 16.18 | 24.9% | 6.51 | 2.32 | 2.32 | 6.94 | 8.24 | 9.37 | 0.11 | 0.18 | 1.10 | 6.62 |
| 10 | 16.44 | 25.3% | 6.63 | 2.35 | 2.35 | 7.04 | 8.04 | 9.43 | 0.11 | 0.18 | 1.30 | 6.66 |

| P | Net PPE | Customer assets | Net WC | Other operating net of DTL | Net operating capital | Debt | Common book equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 64.11 | 4.94 | -6.06 | -19.36 | 141.30 | 110.56 | 22.89 |
| 2 | 64.04 | 3.95 | -5.85 | -19.48 | 140.32 | 110.01 | 22.46 |
| 3 | 63.19 | 2.98 | -5.68 | -19.56 | 138.60 | 108.77 | 21.98 |
| 4 | 62.58 | 2.04 | -5.52 | -19.60 | 137.16 | 107.70 | 21.61 |
| 5 | 62.20 | 1.13 | -5.37 | -19.59 | 136.03 | 106.82 | 21.35 |
| 6 | 62.31 | 0.23 | -5.19 | -19.53 | 135.49 | 106.41 | 21.23 |
| 7 | 62.92 | 0.00 | -5.02 | -19.42 | 136.15 | 106.92 | 21.38 |
| 8 | 63.79 | 0.00 | -4.90 | -19.26 | 137.29 | 107.80 | 21.64 |
| 9 | 64.92 | 0.00 | -4.79 | -19.08 | 138.71 | 108.90 | 21.96 |
| 10 | 66.31 | 0.00 | -4.68 | -18.90 | 140.39 | 110.20 | 22.34 |

### C. Access Displacement | 20% | $0 per share, unfloored −$10.62

Competitive entry reduces home internet to **22 million** accounts on **70.5 million** passings, with P10 realized yield only **$72 per month**. Promotions and fixed-cost absorption depress EBIT margin to **10.3%** in P5. Reduced field and overhead capacity, lower rebuild spending and the runoff of acquired and upgrade depreciation lift EBIT margin to **16.8%** by P10. EBITDA still falls from **$15.71 billion** in P5 to **$13.68 billion** in P10. This is a smaller operating business with lower capital needs. Attrition slows on the remaining footprint, bringing P10 revenue growth to **0.36%**. To preserve refinancing, the path requires debt to fall to **$77.63 billion** by P10 and requires common owners to fund cash shortfalls, including **$7.27 billion** in P3 under the specified funding convention. That requirement consumes the present value of the positive terminal cash flow.

| P | Home internet | Mobile service | Video/voice | SMB | Enterprise | Ads/devices/other | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26.75 | 5.12 | 14.04 | 6.43 | 4.25 | 6.08 | 62.67 |
| 2 | 25.24 | 5.36 | 12.63 | 6.28 | 4.24 | 6.35 | 60.10 |
| 3 | 23.84 | 5.51 | 11.25 | 6.09 | 4.25 | 6.15 | 57.08 |
| 4 | 22.89 | 5.61 | 10.11 | 6.02 | 4.37 | 6.08 | 55.08 |
| 5 | 21.94 | 5.71 | 8.97 | 5.95 | 4.49 | 6.00 | 53.07 |
| 6 | 20.96 | 5.69 | 8.11 | 5.91 | 4.49 | 5.99 | 51.16 |
| 7 | 19.94 | 5.67 | 7.27 | 5.87 | 4.49 | 5.97 | 49.22 |
| 8 | 19.39 | 5.62 | 6.45 | 5.83 | 4.54 | 5.97 | 47.80 |
| 9 | 18.82 | 5.56 | 5.63 | 5.80 | 4.58 | 5.97 | 46.37 |
| 10 | 19.01 | 5.57 | 5.47 | 5.81 | 4.68 | 6.00 | 46.53 |

| P | EBIT | Margin | Interest | Book tax | Cash tax | Common NI | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.16 | 16.2% | 5.90 | 1.02 | 0.75 | 2.82 | 12.47 | 12.39 | -0.01 | 0.38 | 0.22 | 2.76 |
| 2 | 8.23 | 13.7% | 5.97 | 0.54 | 0.42 | 1.31 | 12.19 | 11.19 | -0.07 | 0.36 | -2.19 | -0.16 |
| 3 | 6.20 | 10.9% | 5.94 | 0.06 | 0.05 | -0.21 | 11.95 | 9.98 | -0.14 | 0.32 | -8.85 | -7.27 |
| 4 | 5.83 | 10.6% | 5.47 | 0.09 | 0.07 | -0.14 | 11.09 | 9.06 | -0.09 | 0.23 | -4.81 | -3.06 |
| 5 | 5.47 | 10.3% | 5.45 | 0.00 | 0.00 | -0.40 | 10.24 | 8.14 | -0.09 | 0.16 | -4.75 | -3.12 |
| 6 | 5.76 | 11.3% | 5.29 | 0.11 | 0.11 | -0.06 | 9.25 | 7.65 | -0.18 | 0.11 | -3.46 | -1.86 |
| 7 | 6.69 | 13.6% | 5.17 | 0.37 | 0.35 | 0.75 | 7.61 | 7.16 | -0.18 | 0.07 | -4.03 | -2.72 |
| 8 | 6.97 | 14.6% | 5.00 | 0.47 | 0.47 | 1.09 | 6.87 | 7.02 | -0.15 | 0.07 | -2.68 | -1.67 |
| 9 | 7.01 | 15.1% | 4.92 | 0.50 | 0.50 | 1.18 | 6.36 | 6.88 | -0.15 | 0.07 | -2.69 | -1.95 |
| 10 | 7.83 | 16.8% | 4.80 | 0.73 | 0.73 | 1.89 | 5.85 | 6.74 | 0.00 | 0.07 | 0.74 | 1.68 |

| P | Net PPE | Customer assets | Net WC | Other operating net of DTL | Net operating capital | Debt | Common book equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 63.94 | 4.94 | -6.22 | -19.31 | 141.02 | 110.35 | 22.81 |
| 2 | 63.93 | 3.95 | -6.29 | -19.29 | 139.96 | 108.16 | 23.94 |
| 3 | 62.93 | 2.98 | -6.44 | -19.17 | 137.96 | 99.31 | 30.80 |
| 4 | 61.84 | 2.04 | -6.53 | -19.07 | 135.94 | 94.50 | 33.59 |
| 5 | 60.66 | 1.13 | -6.62 | -18.97 | 133.85 | 89.75 | 36.25 |
| 6 | 59.96 | 0.23 | -6.80 | -18.89 | 132.16 | 86.28 | 38.03 |
| 7 | 59.74 | 0.00 | -6.98 | -18.82 | 131.60 | 82.25 | 41.49 |
| 8 | 59.89 | 0.00 | -7.13 | -18.75 | 131.67 | 79.57 | 44.24 |
| 9 | 60.41 | 0.00 | -7.29 | -18.67 | 132.11 | 76.88 | 47.37 |
| 10 | 61.30 | 0.00 | -7.29 | -18.60 | 133.07 | 77.63 | 47.59 |

### D. Balance-Sheet Restructuring | 5% | $0 per share, unfloored −$201.09

The midpoint uses a creditor-led reorganization at P4. The reorganized network earns **$16 billion** of EBITDA after SBC and requires **$7 billion** of annual capex and **$2 billion** of cash tax. Capitalizing the resulting **$7 billion** of flat unlevered cash flow at **9.70%** gives **$72.165 billion** of estate value. Modeled debt, other financing claims, preferred face amounts and **$2 billion** of restructuring friction total **$120.152 billion**. Secured and unsecured claims consume the estate ahead of the common. The raw deficit is discounted four years at \(r\). Annual unlevered cash of **$5.5–$8.5 billion** also gives zero common recovery. Charter’s 2009 plan canceled the old common stock while the business continued, a precedent for the recovery mechanism. [Charter, FY2009 Form 10-K, Chapter 11 plan and Note 2](https://www.sec.gov/Archives/edgar/data/1091667/000109166710000019/body.htm) [Charter, Q3 2026 Form 10-Q, debt and preferred claims](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm)

### Revenue and terminal checks

Model P5/P10 revenues are **$71.27/$82.28 billion** for A, **$63.50/$65.09 billion** for B, and **$53.07/$46.53 billion** for C. All are within **0.3%** of the research size anchors. Small differences come from modeling video, voice, commercial and device revenue separately. The same U.S. residential fixed-internet market and P10 account-share assumptions underlie the forecasts.

Ten periods suffice for all three going concerns. Each P10 growth rate is within two percentage points of **2.00%**. The terminal year grows each P10 revenue base by that rate and preserves its operating margin. Terminal net investment rises to the amount required by \(g/R\), including where the final explicit year spends less. Charter’s FY2025 historical book ROIC was **8.49%** on the research basis. For comparison, derived FY2024 Comcast consolidated after-tax operating return is **10.06%** on average book debt plus equity less cash, or **10.61%** excluding investments as well, at the model’s 24% tax rate. The peer includes businesses other than cable. It brackets the incremental return judgment for the durable cost advantages in A and B. [Federal Reserve, Statement on Longer-Run Goals, inflation objective](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals_202508.pdf#page=2) [Comcast, FY2024 Form 10-K, statements of income and balance sheets](https://www.sec.gov/Archives/edgar/data/1166691/000116669125000011/cmcsa-20241231.htm)

| Terminal or present-value measure | A | B | C |
|---|---:|---:|---:|
| P11 revenue | 83.928 | 66.390 | 47.463 |
| P11 EBIT | 25.513 | 16.768 | 7.990 |
| P11 net income to common before conversion allocation | 13.938 | 7.204 | 1.931 |
| P11 NOPAT | 19.390 | 12.743 | 6.073 |
| \(R\) | 10.60% | 10.10% | 9.70% |
| \(g/R\), share of NOPAT reinvested | 18.87% | 19.80% | 20.62% |
| P11 net investment | 3.658 | 2.523 | 1.252 |
| P11 net borrowing | 2.833 | 1.954 | 0.970 |
| P11 owner cash flow | 13.113 | 6.634 | 1.649 |
| Terminal value at P10 | 170.293 | 86.159 | 21.412 |
| PV of explicit periods | 56.656 | 31.481 | -10.670 |
| PV of terminal value before preferred adjustments | 67.473 | 34.138 | 8.484 |
| Net PV adjustment for preferred terms and conversion | -4.488 | -0.597 | 0.436 |
| Unfloored USD per share | **726.05** | **394.59** | **-10.62** |

## 2. Material assumptions

**Revenue and direct costs.** Home internet is residential passings × paid penetration × realized yield. Mobile is average lines × realized service yield, with devices modeled using shipments and selling price. Video and voice use connections and yields, with video revenue and programming costs on the same net streaming basis. SMB uses relationships and yield, and enterprise uses billable-site equivalents and yield. The post-Cox disclosures do not supply a uniform combined SMB account series or facility-level enterprise cost series. I calibrated equivalents against the combined commercial revenue and modeled ads separately from devices and ancillary fees. [Charter, Q3 2026 results, combined revenue, operating statistics and footnotes](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm)

**Operating cost construction.** Combined Q3 starting expense anchors were **$2.346 billion** programming, **$2.268 billion** other direct costs, **$1.680 billion** field and technology, **$0.882 billion** customer operations, **$1.128 billion** marketing and sales and **$1.538 billion** other expense before SBC. Programming starts at **65%** of modeled net video sales and reaches **69% / 71% / 72%** in A/B/C. The direct-cost allocation uses mobile cost per line, **70% of device revenue**, **25% of commercial revenue**, **54% of ads and other ancillary revenue**, and **$2.40 per internet account per month**. These allocations calibrate to the combined reported cost pool. They are estimates because Charter does not disclose the product splits. Field and technology starts from the annualized **$6.72 billion** Q3 base and changes with the serviced footprint and wage and platform needs. Care and marketing scale with relationships and retention pressure. The model expenses SBC at **1.08% of revenue**. Retained savings are applied after these costs. [Charter, Q3 2026 results, combined operating costs and SBC reconciliation](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm)

**Reinvestment and tax.** Capex is built from CPE and installs, scalable infrastructure, rebuilds, support and extensions. P10 spending across those five categories is **$3.43/$1.79/$1.82/$2.48/$2.65 billion** in A, **$2.50/$1.37/$1.42/$2.04/$2.10 billion** in B, and **$1.82/$1.02/$1.18/$1.57/$1.15 billion** in C. Normalized working-capital investment follows **$0.08 per incremental dollar of revenue** and **$140 per incremental mobile line** after dedicated financing. Recurring other operating investment is small, and qualifying software is in capex. I modeled the acquired Cox customer assets from the filed **$6.1 billion** balance and **seven-year** life, with straight-line runoff as a forecast approximation. The federal statutory rate is **21%**. Charter’s FY2025 effective rate was **22.7%**, and **$893 million** of cash taxes was about **12%** of pretax income. The FY2025 tax-effect carryforward asset was **$397 million**, with use subject to timing, ownership and taxable-income restrictions. The model uses **24%** normalized book tax, and cash tax moves from **17.7%** to **24%** as bonus depreciation and other timing benefits cease growing. The model gives no separate credit to the carryforward asset and no immediate cash refund for losses in C. [Charter, Q3 2026 results, capex addendum](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm) [Charter, Q3 2026 Form 10-Q, Notes 2 and 7](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) [Charter, FY2025 Form 10-K, Note 17, tax reconciliation, taxes paid and carryforwards](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm)

**Financing.** Opening debt costs **5.35%** in the model. Refinanced maturities and incremental debt enter at **6.10% / 6.60% / 7.40%** in A/B/C, using the filed maturity schedule and the spread between recent secured and higher-cost funding as anchors. A and B use \(L\) times net investment. C reduces net borrowing when necessary to meet lender-capacity proxies of **5.75× total debt** and **3.90× first-lien debt** to EBITDA after SBC. These are modeling limits informed by the filing’s separate incurrence and first-lien tests. They approximate stressed consolidated funding capacity because the contractual tests apply to individual borrower groups with different EBITDA definitions. Negative owner cash in C is funded at \(r\), with a constant diluted denominator. [Charter, Q3 2026 Form 10-Q, debt pricing and liquidity](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) [Charter, FY2025 Form 10-K, Note 9, credit facility and indenture covenants](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm) [Charter, 3Q26 Debt Schedules, maturity ladder](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318)

I also swept the assumptions below one at a time. The five larger effects appear in the evidence table. The ranges use observed transaction coupons, operating results, tax history, customer additions and technical cost categories. An input adjustment applies to all indicated outcomes with their probabilities held fixed.

| Other assumption tested | Outcomes | Range tested | Weighted value at the two ends |
|---|---|---|---:|
| Refinancing coupon | A–C | −90 to +120 bp from base | $393.91 / $361.10 |
| Mobile attachment | A–C | −3.1m to +3.6m P10 lines | $365.06 / $395.94 |
| Commercial realized yield | A–C | −5.5% to +6.5% in P10 | $366.06 / $396.12 |
| Tangible depreciation | A–C | −$0.63bn to +$0.70bn in P10 | $389.92 / $367.13 |
| Terminal growth | A–C | 1.5%–2.5% | $368.82 / $390.53 |
| Book and cash tax rates | A–C | −1.8 to +2.5 percentage points | $387.88 / $366.34 |
| Video account retention | A–C | −1.5m to +1.2m P10 accounts | $368.04 / $388.05 |
| Programming cost share | A–C | −5 to +6 percentage points of video revenue in P10 | $387.56 / $368.77 |
| Handset working capital | A–C | $75–$255 per incremental line | $380.40 / $375.99 |
| Return on incremental capital with a persistent moat | A–B | −30 to +130 bp, with \(r\) as the lower bound | $378.38 / $380.41 |
| Reorganized unlevered cash flow | D | $5.5bn–$8.5bn annually | $378.81 / $378.81 |

## 3. Research on the five most influential assumptions

**Broadband yield was the only operating assumption I revised after the targeted research.** Comcast offers **$70 for 500 Mbps** and **$85 for 1 Gbps** on five-year pricing, versus everyday prices of **$85** and **$100**. Spectrum’s 500 Mbps disclosure lists **$100** before discounts. Those prices leave room for realized revenue to rise when promotions end. Cable One’s booked residential data ARPU fell from **$82.17 to $78.48**, and its filing attributes the decrease to competitive pricing and promotions. I gave that realized-price evidence more weight for the next three years in B. FY2027/P2/P3 yield moved from **$72.80/$73.50/$74.20** to **$72.40/$72.80/$73.50**. The offer and cohort evidence does not pin down a different P10 midpoint. [Comcast, national Xfinity packages, price table](https://corporate.comcast.com/press/releases/comcast-new-national-xfinity-internet-packages-unlimited-data-advanced-wifi-gateway) [Spectrum, Broadband Facts, Internet 500](https://labels.dev.bcl.spectrum.net/RESI-SIF-A-NAT-EN.html) [Cable One, Q3 2026 Form 10-Q, residential data ARPU and revenue](https://www.sec.gov/Archives/edgar/data/1632127/000163212726000038/cabo-20260930.htm)

**Account retention and cost savings remain contingent on execution.** Charter added **1.3 million internet accounts including SMB** in 2018 following the prior cable consolidation. Frontier’s mature fiber footprint reached **46.2%** penetration in FY2024, versus **19.6%** in its newer expansion footprint, and Cable One’s Q3 2026 residential data accounts fell **5.3%** year over year. The combination supports both a recovery and sustained displacement, depending on where competing networks can fill. For costs, Frontier disclosed **$597 million** of gross annualized savings by FY2024. T-Mobile’s Sprint integration illustrates the cash and timing cost, with **$2.0 billion** in merger-related net payments in 2023 and **$767 million** in 2024. Neither comparison establishes what Charter can retain after competitive spending. The account and savings midpoints are unchanged. [Charter, FY2018 results, customer statistics](https://www.sec.gov/Archives/edgar/data/1091667/000109166719000027/chtrexhibit991earningsrele.htm) [Frontier, FY2024 Form 10-K, fiber penetration and operational efficiency](https://www.sec.gov/Archives/edgar/data/20520/000156276225000028/fybr-20241231x10k.htm) [Cable One, Q3 2026 Form 10-Q, operating statistics](https://www.sec.gov/Archives/edgar/data/1632127/000163212726000038/cabo-20260930.htm) [T-Mobile, FY2024 Form 10-K, merger cash payments](https://www.sec.gov/Archives/edgar/data/1283699/000128369925000012/tmus-20241231.htm)

**Mobile offload and physical capital have observable drivers but limited unit-cost disclosure.** Charter says nearly **90%** of Spectrum Mobile traffic uses Wi-Fi. The disclosure measures traffic, and the wholesale rates and minimum commitments remain unavailable. Comcast places third-party access costs and handset costs in the same expense category, limiting a clean cost-per-line comparison. On capex, Comcast’s Connectivity & Platforms spent **$8.7 billion** in FY2025 and increased customer equipment, scalable infrastructure and support spending despite losing domestic broadband customers. Smaller Cable One spent **$285 million**, including **$90 million** of support capital and **$68 million** of extensions. These disclosures support recurring network capital even with falling subscriptions and leave a substantial range for Charter’s post-upgrade needs. I kept the mobile direct-cost and capital midpoints. [Charter, *Inside Spectrum’s Reliable Connectivity*, Q&A 1 and 3](https://corporate.charter.com/newsroom/inside-spectrum-reliability-five-questions-with-danny-bowman) [Comcast, FY2025 Form 10-K, direct product costs and connectivity capital expenditures](https://www.sec.gov/Archives/edgar/data/1166691/000162828026004994/cmcsa-20251231.htm) [Cable One, FY2025 Form 10-K, capital expenditures by category](https://www.sec.gov/Archives/edgar/data/1632127/000163212726000005/cabo-20251231.htm)

## 4. Persistence, evidence, sensitivities and outcomes

### Persistence

| ID | Last period and its operating margin | What the margin rests on | Moat beyond it | Return on new capital \(R\) | Benchmark or peer |
|---|---|---|---|---:|---|
| A | P10, 2036, **30.4%** | More paying internet and mobile users per route, removal of duplicate costs, growing care and field budget, and amortization runoff | Reusable local access plant and mobile distribution/offload at scale | **10.60%** | Comcast FY2024 derived ROIC **10.61%** after cash and investments, versus Charter FY2025 **8.49%** |
| B | P10, 2036, **25.3%** | Stable residential access yield, partial savings, lower video programming expense and a mature equipment and rebuild cycle | Reusable plant and selective local access scarcity | **10.10%** | Comcast FY2024 derived ROIC **10.06%** after cash, versus Charter FY2025 **8.49%** |
| C | P10, 2036, **16.8%** | Smaller route service and overhead burden, materially lower depreciation, and continued promotion and wholesale costs | Reusable plant survives in pockets. The remaining advantage does not support an above-\(r\) return on consolidated incremental capital | **9.70%** | \(R=r\) |

### Evidence

Each row changes one assumption at a time along its stated path, with no probability changes. Dollar entries in the weighted-value column are per Class A share.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | Residential internet yield, A–C | P10 **$88/$83/$72** per month. Test **−$7.50/+ $6.50** with a gradual phase-in | **$307.76 / $452.80** | Higher paid tiers and realized promotion rolloff raise yield. Durable multi-year discounts and booked ARPU compression lower it | [Comcast, national pricing table](https://corporate.comcast.com/press/releases/comcast-new-national-xfinity-internet-packages-unlimited-data-advanced-wifi-gateway) [Spectrum, Internet 500 broadband label](https://labels.dev.bcl.spectrum.net/RESI-SIF-A-NAT-EN.html) [Cable One, Q3 2026 Form 10-Q, ARPU](https://www.sec.gov/Archives/edgar/data/1632127/000163212726000038/cabo-20260930.htm) | **B’s near-term yield reduced.** P10 unchanged because the disclosures establish price pressure and offer levels without settling future mix |
| N2 | Paid residential internet accounts, A–C | P10 **38m/30m/22m**. Test **−3.4m/+2.7m** | **$322.68 / $433.12** | Measured retention among paid bundled cohorts and new-zone take rates raise accounts. Persistent losses after matched pricing or network upgrades lower them | [Charter, FY2018 results, account growth](https://www.sec.gov/Archives/edgar/data/1091667/000109166719000027/chtrexhibit991earningsrele.htm) [Frontier, FY2024 Form 10-K, mature and expansion fiber take rates](https://www.sec.gov/Archives/edgar/data/20520/000156276225000028/fybr-20241231x10k.htm) [Cable One, Q3 2026 Form 10-Q, residential PSUs](https://www.sec.gov/Archives/edgar/data/1632127/000163212726000038/cabo-20260930.htm) | **Kept.** Cable’s own history supports a recovery path, while mature fiber uptake and current peer losses support the downside |
| N3 | Annual savings retained after competitive spending, A–C | P10 **$2.00bn/$1.20bn/$0.64bn**. Test **−$1.05bn/+ $1.10bn** | **$354.85 / $412.92** | Verified removal of duplicate cost with stable service raises retained savings. Higher cost to achieve or additional retention spending lowers them | [Frontier, FY2024 Form 10-K, efficiency program](https://www.sec.gov/Archives/edgar/data/20520/000156276225000028/fybr-20241231x10k.htm) [T-Mobile, FY2023 Form 10-K, Sprint network integration](https://www.sec.gov/Archives/edgar/data/1283699/000128369924000008/tmus-20231231.htm) [T-Mobile, FY2024 Form 10-K, integration cash payments](https://www.sec.gov/Archives/edgar/data/1283699/000128369925000012/tmus-20241231.htm) | **Kept.** Large gross savings are feasible. Geographic overlap and future competitive outlays limit the transferability of peer results |
| N4 | Direct mobile cost per active line, A–C | P10 **$14.20/$16.80/$19.50** per month. Test **−$2/+ $4** | **$394.62 / $351.20** | More chargeable cellular usage or a higher wholesale rate raises cost. Strong offload and a higher paid share lower cost per paying line | [Charter, Spectrum reliability Q&A, Wi-Fi traffic share](https://corporate.charter.com/newsroom/inside-spectrum-reliability-five-questions-with-danny-bowman) [Comcast, FY2025 Form 10-K, direct cost definition](https://www.sec.gov/Archives/edgar/data/1166691/000162828026004994/cmcsa-20251231.htm) | **Kept.** Wholesale contract economics remain unsettled. Traffic offload supports the direction of the cost advantage |
| N5 | Physical capex, A–C | P10 **$12.17bn/$9.43bn/$6.74bn**. Test **−$1.35bn/+ $1.65bn** annually from P5 | **$399.73 / $358.85** | Continuing rebuilds, fiber defense and faster CPE replacement raise capex. Durable node reuse and a completed build cycle lower it | [Comcast, FY2025 Form 10-K, connectivity capex](https://www.sec.gov/Archives/edgar/data/1166691/000162828026004994/cmcsa-20251231.htm) [Cable One, FY2025 Form 10-K, capital expenditure categories](https://www.sec.gov/Archives/edgar/data/1632127/000163212726000005/cabo-20251231.htm) | **Kept.** Peer spending brackets the judgments. The peers’ footprint mix and cycle differ, and Charter’s combined maintenance-only requirement is undisclosed |

### Sensitivities

The no-new-borrowing case sets discretionary net borrowing to zero, permits rollover of existing debt and retains C’s modeled lender-required paydowns. The pre-fade case holds P6 operating margin, capex, D&A and operating-working-capital ratios from P7 onward, including the terminal year, while allowing each revenue path to continue. The reported sensitivities apply the equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | $845.37 | $634.74 | $640.24 | $702.52 |
| B | $457.24 | $352.21 | $342.31 | $367.33 |
| C | $0.00 | $0.00 | $0.00 | $0.00 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

The [PowerShell DCF](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261204T205443Z-3c9e/workings/02-model-dcf.ps1), [annual drivers](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261204T205443Z-3c9e/workings/02-model-drivers.csv), [schedules](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261204T205443Z-3c9e/workings/02-model-schedules.md), and [valuation and sweep output](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261204T205443Z-3c9e/workings/02-model-valuation.txt) contain the rerunnable inputs and results. The decimal sanity check passed, and all 30 forecast balance sheets reconciled.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Bundle Recovery | 0.25 | $726.05 |
| B | Footprint Stabilization | 0.50 | $394.59 |
| C | Access Displacement | 0.20 | $0.00 |
| D | Balance-Sheet Restructuring | 0.05 | $0.00 |
| **Weighted** | **CHTR Class A** | **1.00** | **$378.81** |