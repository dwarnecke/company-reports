**Alibaba Group Holding Limited (NYSE BABA) | Valuation date November 30, 2026 | `r = 0.0493 + 0.0441 = 0.0934` exactly | 2.437221962875 billion diluted ADS equivalents | $99.152168 billion net excess assets | `L = 38.523290 / 85.068311 = 45.2851233268%` using unrounded balances | USD billions except per-ADS values, percentages and source amounts.** The first rate is the November 30, 2026 nominal 10-year Treasury par yield. The second is Damodaran’s November 1, 2026 implied U.S. equity risk premium using trailing 12-month adjusted payouts. The ADS ratio is eight ordinary shares per ADS. All linked sources were retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, Nov. 30 row, 10-Year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, Implied ERP, November 1 update, Trailing 12 month adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Alibaba, FY2026 Form 20-F, cover and Note 22](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), [Alibaba, September 2026 Form 6-K, Exhibit 99.1, balance sheets and EPS note](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)

## 1. Outcome schedules and values

The probability-weighted value is **$126.99 per ADS**. The four going concerns are worth **$176.96, $112.17, $93.18 and $37.17 per ADS**, respectively. Parent restructuring yields zero common recovery. The probabilities and operating premises carry forward from Weigh.

Periods end each November 30 from **2027 through 2036**, with cash discounted at period end. All schedules below are **derived** from the sourced balances and judgment inputs listed in Section 2. Rounding can affect displayed sums. The rerunnable [03-model-dcf.ps1](<C:/Users/Dylan/projects/company-reports/BABA/BABA-20261130T211029Z-2749/workings/03-model-dcf.ps1>) uses decimal arithmetic and repeated multiplication. Its known-value checks verify that two periods at 10% produce a factor of 1.21 and that $100 due in one period at 25% has a PV of $80. It checks the opening balance, each annual balance in every run, the base period-10 reinvestment transition, and the probability sum.

### Opening bridge and period 1

September 30 is the last reported balance sheet. The modeled October–November bridge uses **$33.667 billion of revenue, $3.286 billion of EBIT, $0.273 billion of interest, $0.753 billion of tax and $2.176 billion of common income**. Capex of $6.013 billion, D&A of $1.509 billion, working-capital use of $0.554 billion and other reinvestment of $0.105 billion produce a **$2.987 billion treasury draw**, with no incremental financing included. The August equity placement is already reflected in September. October and November balances and expenditures are estimates. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, liquidity, placement, capex and consolidated statements](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)

| Opening operating balance sheet | September 30 | November 30 |
|---|---:|---:|
| Minimum operating cash | 5.62 | 5.73 |
| Trade working capital and operating current liabilities, net | −21.25 | −20.80 |
| Net property and equipment | 50.94 | 55.53 |
| Other operating assets less noncurrent operating liabilities | 49.75 | 49.78 |
| **Invested capital** | **85.07** | **90.23** |
| Financial debt | 38.52 | 38.52 |
| Noncontrolling operating capital | 8.43 | 8.43 |
| Common operating equity | 38.11 | 43.27 |

Revenue vectors throughout this document follow the same order: **China customer management (CMR), China direct, quick commerce, international retail, global wholesale, cloud and compute, AI Labs, all other and unallocated**. The eight figures are before intersegment eliminations.

| Period-1 stub | Revenue by business, in order above | Eliminations | Consolidated |
|---|---|---:|---:|
| December 2026–March 2027, W1–W4 | 15.89 / 4.93 / 12.59 / 5.40 / 3.15 / 15.68 / 1.23 / 5.73 | −4.21 | 60.39 |
| April–November 2027, W1 | 37.11 / 11.01 / 27.64 / 11.42 / 6.38 / 32.32 / 2.63 / 11.82 | −9.14 | 131.19 |
| April–November 2027, W2 | 36.93 / 11.07 / 26.95 / 11.33 / 6.32 / 30.67 / 2.28 / 11.76 | −8.94 | 128.37 |
| April–November 2027, W3 | 35.58 / 10.74 / 25.94 / 11.16 / 6.26 / 33.01 / 2.70 / 11.63 | −8.92 | 128.09 |
| April–November 2027, W4 | 34.17 / 10.44 / 24.74 / 10.56 / 6.12 / 29.28 / 2.11 / 11.47 | −8.39 | 120.49 |

In the income schedules, **operating costs** are sales and marketing / R&D / G&A / separately charged amortization. **Below EBIT** is interest / normalized cash tax / noncontrolling income. **Cash drivers** are D&A / capex / working-capital investment / other reinvestment / net borrowing. Negative working-capital investment releases cash. Negative owner cash flow is a contribution by existing owners. In the balance schedules, each row gives the operating asset side as **cash / trade working capital / net PP&E / other operating assets net**, and funding as **financial debt / common operating equity**, plus $8.433 billion of noncontrolling operating capital each year.

### W1 — Dual Franchises

**$176.96 per ADS**, both unfloored and floored. PV of years 1–10 is **$73.71 billion**, and PV of terminal value is **$258.42 billion**. Commerce monetization holds while recurring cloud workloads raise utilization. Delivery economics and narrower overhead ratios lift EBIT margin to 13.38% in period 6. As the mix shifts toward cloud and gross contributions normalize, the margin settles at 13.07%. Owner funding is needed through period 3.

| Period | Revenue by business | Eliminations | Revenue | Growth |
|---:|---|---:|---:|---:|
| 1 | 53.00 / 15.94 / 40.23 / 16.82 / 9.53 / 48.00 / 3.85 / 17.55 | −13.35 | 191.58 | 17.12% |
| 2 | 55.91 / 16.34 / 46.67 / 18.00 / 10.29 / 68.17 / 5.59 / 18.26 | −15.58 | 223.63 | 16.73% |
| 3 | 58.99 / 16.75 / 53.20 / 19.35 / 11.07 / 91.34 / 7.74 / 19.08 | −18.07 | 259.43 | 16.01% |
| 4 | 62.23 / 17.16 / 59.58 / 20.89 / 11.84 / 115.09 / 10.21 / 20.03 | −20.65 | 296.40 | 14.25% |
| 5 | 65.50 / 17.59 / 65.54 / 22.46 / 12.58 / 138.69 / 12.77 / 20.98 | −23.19 | 332.92 | 12.32% |
| 6 | 68.77 / 18.03 / 70.78 / 24.03 / 13.27 / 159.49 / 15.07 / 21.93 | −25.49 | 365.89 | 9.90% |
| 7 | 71.90 / 18.48 / 75.70 / 25.50 / 13.94 / 179.23 / 17.27 / 22.83 | −27.67 | 397.19 | 8.55% |
| 8 | 74.85 / 18.95 / 80.17 / 26.84 / 14.56 / 196.70 / 19.21 / 23.69 | −29.63 | 425.34 | 7.09% |
| 9 | 77.58 / 19.42 / 84.06 / 28.02 / 15.15 / 210.71 / 20.73 / 24.49 | −31.27 | 448.88 | 5.53% |
| 10 | 80.07 / 19.91 / 87.25 / 29.00 / 15.68 / 220.20 / 21.66 / 25.22 | −32.50 | 466.48 | 3.92% |

| P | Gross profit | Operating costs | EBIT | Below EBIT | Common income | Cash drivers | Owner cash flow | PV |
|---:|---:|---|---:|---|---:|---|---:|---:|
| 1 | 64.28 | 29.12 / 16.28 / 6.51 / 0.46 | 11.90 | 1.64 / 2.22 / 0.48 | 7.56 | 11.02 / 39.99 / −3.12 / 0.67 / 5.93 | −13.02 | −11.91 |
| 2 | 76.75 | 32.99 / 19.79 / 7.38 / 0.54 | 16.06 | 1.94 / 3.23 / 0.56 | 10.32 | 15.99 / 45.17 / −3.27 / 0.78 / 5.93 | −10.45 | −8.74 |
| 3 | 91.82 | 37.10 / 23.87 / 8.30 / 0.62 | 21.93 | 2.27 / 4.65 / 0.65 | 14.37 | 21.03 / 47.73 / −3.70 / 0.91 / 5.93 | −3.62 | −2.77 |
| 4 | 106.87 | 40.71 / 26.87 / 9.19 / 0.71 | 29.39 | 2.53 / 6.56 / 0.74 | 19.56 | 25.78 / 48.61 / −4.28 / 0.99 / 5.93 | 5.95 | 4.16 |
| 5 | 122.87 | 43.83 / 29.74 / 9.99 / 0.80 | 38.51 | 2.80 / 8.74 / 0.83 | 26.14 | 29.90 / 46.28 / −4.40 / 1.05 / 5.90 | 19.01 | 12.17 |
| 6 | 138.73 | 46.10 / 32.20 / 10.61 / 0.88 | 48.94 | 3.07 / 11.24 / 0.91 | 33.72 | 33.03 / 42.44 / −4.21 / 1.10 / 2.86 | 30.27 | 17.71 |
| 7 | 149.40 | 49.85 / 34.46 / 11.52 / 0.95 | 52.63 | 3.20 / 12.17 / 0.99 | 36.27 | 35.19 / 46.32 / −3.35 / 1.09 / 4.02 | 31.41 | 16.81 |
| 8 | 158.86 | 53.17 / 36.37 / 12.33 / 1.02 | 55.97 | 3.38 / 13.02 / 1.06 | 38.51 | 37.63 / 49.56 / −3.04 / 1.06 / 4.51 | 33.06 | 16.19 |
| 9 | 166.60 | 55.89 / 37.82 / 13.02 / 1.08 | 58.80 | 3.58 / 13.74 / 1.12 | 40.36 | 40.20 / 52.34 / −2.57 / 1.01 / 4.79 | 34.57 | 15.48 |
| 10 | 172.18 | 57.84 / 38.72 / 13.53 / 1.12 | 60.97 | 3.79 / 14.29 / 1.17 | 41.72 | 42.80 / 54.87 / −1.96 / 0.93 / 5.00 | 35.68 | 14.61 |

| P | Operating asset components | Invested capital | Debt / common operating equity |
|---:|---|---:|---|
| 1 | 6.71 / −24.91 / 84.95 / 49.99 | 116.74 | 44.45 / 63.85 |
| 2 | 7.83 / −29.30 / 114.67 / 50.23 | 143.44 | 50.38 / 84.62 |
| 3 | 9.08 / −34.24 / 142.00 / 50.52 | 167.35 | 56.31 / 102.61 |
| 4 | 10.37 / −39.82 / 165.54 / 50.80 | 186.89 | 62.24 / 116.22 |
| 5 | 11.65 / −45.50 / 182.72 / 51.05 | 199.92 | 68.14 / 123.35 |
| 6 | 12.81 / −50.86 / 193.01 / 51.27 | 206.23 | 71.00 / 126.80 |
| 7 | 13.90 / −55.31 / 205.10 / 51.41 | 215.10 | 75.02 / 131.65 |
| 8 | 14.89 / −59.34 / 218.05 / 51.45 | 225.06 | 79.53 / 137.10 |
| 9 | 15.71 / −62.73 / 231.27 / 51.38 | 235.63 | 84.32 / 142.89 |
| 10 | 16.33 / −65.31 / 244.45 / 51.20 | 246.67 | 89.31 / 148.93 |

### W2 — Commerce Anchor

**$112.17 per ADS**, both unfloored and floored. PV of years 1–10 is **$51.89 billion**, and PV of terminal value is **$122.35 billion**. Marketplace fees and lower delivery and selling costs restore margins through period 6. Selective cloud expansion improves cash conversion, while competitive cloud pricing and mix bring margin from 10.26% in period 6 to 10.04% in period 10. Owner funding is needed through period 2.

| Period | Revenue by business | Eliminations | Revenue | Growth |
|---:|---|---:|---:|---:|
| 1 | 52.82 / 15.99 / 39.54 / 16.72 / 9.47 / 46.35 / 3.51 / 17.50 | −13.15 | 188.75 | 15.39% |
| 2 | 55.46 / 16.39 / 44.67 / 17.56 / 10.14 / 57.01 / 4.39 / 18.11 | −14.57 | 209.16 | 10.81% |
| 3 | 58.10 / 16.80 / 49.59 / 18.44 / 10.80 / 66.99 / 5.26 / 18.74 | −15.94 | 228.78 | 9.38% |
| 4 | 60.71 / 17.22 / 54.05 / 19.36 / 11.44 / 75.03 / 6.05 / 19.40 | −17.15 | 246.12 | 7.58% |
| 5 | 63.29 / 17.64 / 58.24 / 20.28 / 12.04 / 82.35 / 6.78 / 20.03 | −18.28 | 262.37 | 6.60% |
| 6 | 65.82 / 18.04 / 62.03 / 21.19 / 12.59 / 88.52 / 7.39 / 20.63 | −19.29 | 276.92 | 5.55% |
| 7 | 68.29 / 18.47 / 65.59 / 22.08 / 13.11 / 94.28 / 7.95 / 21.24 | −20.26 | 290.75 | 5.00% |
| 8 | 70.68 / 18.91 / 68.87 / 22.94 / 13.62 / 99.46 / 8.45 / 21.85 | −21.15 | 303.63 | 4.43% |
| 9 | 72.98 / 19.37 / 71.80 / 23.77 / 14.10 / 103.94 / 8.86 / 22.48 | −21.97 | 315.32 | 3.85% |
| 10 | 75.17 / 19.86 / 74.31 / 24.55 / 14.55 / 107.57 / 9.17 / 23.11 | −22.68 | 325.61 | 3.26% |

| P | Gross profit | Operating costs | EBIT | Below EBIT | Common income | Cash drivers | Owner cash flow | PV |
|---:|---:|---|---:|---|---:|---|---:|---:|
| 1 | 62.90 | 28.88 / 15.86 / 6.42 / 0.45 | 11.30 | 1.64 / 2.13 / 0.47 | 7.05 | 10.82 / 36.68 / −2.29 / 0.57 / 5.93 | −11.15 | −10.20 |
| 2 | 70.24 | 31.17 / 17.78 / 6.90 / 0.50 | 13.89 | 1.99 / 2.77 / 0.52 | 8.61 | 14.76 / 32.42 / −1.67 / 0.63 / 5.93 | −2.08 | −1.74 |
| 3 | 77.72 | 33.17 / 19.68 / 7.32 / 0.55 | 17.00 | 2.37 / 3.52 / 0.57 | 10.53 | 17.77 / 30.43 / −1.56 / 0.69 / 5.34 | 4.09 | 3.13 |
| 4 | 83.77 | 34.79 / 20.35 / 7.63 / 0.59 | 20.42 | 2.64 / 4.41 / 0.62 | 12.76 | 19.86 / 26.83 / −1.64 / 0.70 / 2.73 | 9.46 | 6.62 |
| 5 | 89.67 | 36.12 / 20.81 / 7.87 / 0.63 | 24.24 | 2.79 / 5.34 / 0.66 | 15.45 | 21.21 / 24.92 / −1.55 / 0.70 / 1.30 | 13.89 | 8.89 |
| 6 | 95.25 | 37.11 / 21.05 / 8.03 / 0.66 | 28.40 | 2.87 / 6.38 / 0.69 | 18.46 | 22.06 / 22.98 / −1.41 / 0.69 / 0.09 | 18.35 | 10.74 |
| 7 | 99.27 | 38.67 / 21.95 / 8.43 / 0.70 | 29.52 | 2.87 / 6.66 / 0.73 | 19.26 | 22.58 / 25.20 / −1.40 / 0.68 / 0.86 | 18.22 | 9.75 |
| 8 | 102.99 | 40.08 / 22.77 / 8.81 / 0.73 | 30.61 | 2.91 / 6.92 / 0.76 | 20.01 | 23.36 / 27.23 / −1.33 / 0.65 / 1.45 | 18.26 | 8.94 |
| 9 | 106.37 | 41.31 / 23.49 / 9.14 / 0.76 | 31.67 | 2.98 / 7.17 / 0.79 | 20.72 | 24.36 / 29.27 / −1.23 / 0.62 / 1.95 | 18.37 | 8.22 |
| 10 | 109.33 | 42.33 / 24.09 / 9.44 / 0.78 | 32.68 | 3.08 / 7.40 / 0.81 | 21.39 | 25.54 / 31.52 / −1.11 / 0.59 / 2.47 | 18.41 | 7.54 |

| P | Operating asset components | Invested capital | Debt / common operating equity |
|---:|---|---:|---|
| 1 | 6.61 / −23.97 / 81.84 / 49.89 | 114.37 | 44.45 / 61.48 |
| 2 | 7.32 / −26.35 / 100.00 / 50.02 | 130.98 | 50.38 / 72.17 |
| 3 | 8.01 / −28.60 / 113.20 / 50.15 | 142.77 | 55.72 / 78.61 |
| 4 | 8.61 / −30.85 / 120.76 / 50.26 | 148.79 | 58.45 / 81.91 |
| 5 | 9.18 / −32.97 / 125.11 / 50.33 | 151.65 | 59.74 / 83.48 |
| 6 | 9.69 / −34.89 / 126.70 / 50.36 | 151.86 | 59.84 / 83.59 |
| 7 | 10.18 / −36.78 / 130.02 / 50.34 | 153.75 | 60.70 / 84.63 |
| 8 | 10.63 / −38.56 / 134.62 / 50.26 | 156.95 | 62.14 / 86.37 |
| 9 | 11.04 / −40.20 / 140.29 / 50.13 | 161.25 | 64.09 / 88.73 |
| 10 | 11.40 / −41.68 / 147.05 / 49.93 | 166.70 | 66.56 / 91.71 |

### W3 — Cloud Pivot

**$93.18 per ADS**, both unfloored and floored. PV of years 1–10 is **−$16.67 billion**, and PV of terminal value is **$144.62 billion**. Lost commerce contribution and the compute build depress margins through period 3. Cloud becomes the largest source of gross profit and supports a 9.18% period-10 group margin. Owner funding is needed through period 4. The latest stable core marketplace operating profit cuts against the assumed merchant-budget migration. The case still values the migration specified in Weigh. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, China E-commerce and AI Cloud and Compute Services](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)

| Period | Revenue by business | Eliminations | Revenue | Growth |
|---:|---|---:|---:|---:|
| 1 | 51.47 / 15.66 / 38.53 / 16.55 / 9.41 / 48.69 / 3.92 / 17.37 | −13.13 | 188.48 | 15.22% |
| 2 | 49.67 / 15.19 / 41.80 / 16.97 / 9.93 / 70.84 / 5.81 / 17.71 | −14.84 | 213.08 | 13.05% |
| 3 | 47.93 / 14.78 / 44.75 / 17.49 / 10.48 / 96.70 / 8.19 / 18.11 | −16.83 | 241.59 | 13.38% |
| 4 | 46.25 / 14.41 / 47.25 / 18.11 / 11.06 / 123.30 / 10.97 / 18.56 | −18.88 | 271.03 | 12.19% |
| 5 | 45.10 / 14.19 / 49.64 / 18.87 / 11.61 / 150.11 / 13.93 / 19.06 | −21.00 | 301.50 | 11.24% |
| 6 | 44.42 / 14.12 / 51.87 / 19.75 / 12.13 / 174.13 / 16.72 / 19.59 | −22.97 | 329.76 | 9.37% |
| 7 | 44.09 / 14.11 / 53.95 / 20.60 / 12.63 / 197.12 / 19.42 / 20.12 | −24.88 | 357.16 | 8.31% |
| 8 | 44.09 / 14.16 / 55.84 / 21.39 / 13.10 / 217.62 / 21.83 / 20.66 | −26.62 | 382.07 | 6.97% |
| 9 | 44.42 / 14.27 / 57.51 / 22.12 / 13.55 / 234.16 / 23.71 / 21.19 | −28.07 | 402.86 | 5.44% |
| 10 | 45.09 / 14.44 / 58.95 / 22.79 / 13.95 / 245.40 / 24.85 / 21.72 | −29.12 | 418.05 | 3.77% |

| P | Gross profit | Operating costs | EBIT | Below EBIT | Common income | Cash drivers | Owner cash flow | PV |
|---:|---:|---|---:|---|---:|---|---:|---:|
| 1 | 62.16 | 29.40 / 16.40 / 6.79 / 0.45 | 9.13 | 1.64 / 1.70 / 0.47 | 5.32 | 11.15 / 40.44 / −1.51 / 0.75 / 4.45 | −18.76 | −17.16 |
| 2 | 69.07 | 32.71 / 19.92 / 7.78 / 0.51 | 8.15 | 1.94 / 1.40 / 0.53 | 4.27 | 16.26 / 46.45 / −1.21 / 0.91 / 4.45 | −21.18 | −17.71 |
| 3 | 78.59 | 36.48 / 24.16 / 8.94 / 0.58 | 8.44 | 2.28 / 1.45 / 0.60 | 4.11 | 21.56 / 50.01 / −1.29 / 1.09 / 4.45 | −19.69 | −15.06 |
| 4 | 89.44 | 39.48 / 26.38 / 9.67 / 0.65 | 13.26 | 2.52 / 2.69 / 0.68 | 7.37 | 26.62 / 50.14 / −1.87 / 1.13 / 4.45 | −10.96 | −7.66 |
| 5 | 101.73 | 42.31 / 28.54 / 10.35 / 0.72 | 19.81 | 2.78 / 4.27 / 0.75 | 12.01 | 30.93 / 47.64 / −1.85 / 1.16 / 4.45 | 0.45 | 0.29 |
| 6 | 114.28 | 44.52 / 30.34 / 10.88 / 0.79 | 27.75 | 3.04 / 6.20 / 0.82 | 17.68 | 34.21 / 43.86 / −1.59 / 1.15 / 4.17 | 12.64 | 7.40 |
| 7 | 123.83 | 47.77 / 32.68 / 11.79 / 0.86 | 30.74 | 3.25 / 6.91 / 0.89 | 19.69 | 36.50 / 46.38 / −2.12 / 1.16 / 4.04 | 14.81 | 7.93 |
| 8 | 132.55 | 50.62 / 34.77 / 12.61 / 0.92 | 33.63 | 3.45 / 7.59 / 0.96 | 21.64 | 38.83 / 48.29 / −1.95 / 1.15 / 3.92 | 16.90 | 8.27 |
| 9 | 139.83 | 52.88 / 36.46 / 13.29 / 0.97 | 36.24 | 3.65 / 8.20 / 1.01 | 23.38 | 41.09 / 49.64 / −1.65 / 1.11 / 3.63 | 18.99 | 8.50 |
| 10 | 145.13 | 54.35 / 37.62 / 13.80 / 1.00 | 38.36 | 3.83 / 8.70 / 1.05 | 24.78 | 43.20 / 50.57 / −1.24 / 1.05 / 3.25 | 20.86 | 8.54 |

| P | Operating asset components | Invested capital | Debt / common operating equity |
|---:|---|---:|---|
| 1 | 6.60 / −23.18 / 85.26 / 50.08 | 118.76 | 42.97 / 67.35 |
| 2 | 7.46 / −25.25 / 115.97 / 50.47 | 148.65 | 47.42 / 92.79 |
| 3 | 8.46 / −27.54 / 145.00 / 50.98 | 176.90 | 51.87 / 116.59 |
| 4 | 9.49 / −30.45 / 169.18 / 51.46 | 199.68 | 56.32 / 134.92 |
| 5 | 10.55 / −33.37 / 186.60 / 51.89 | 215.68 | 60.77 / 146.48 |
| 6 | 11.54 / −35.94 / 197.04 / 52.25 | 224.89 | 64.94 / 151.52 |
| 7 | 12.50 / −39.02 / 207.78 / 52.56 | 233.82 | 68.99 / 156.40 |
| 8 | 13.37 / −41.84 / 218.16 / 52.79 | 242.48 | 72.91 / 161.14 |
| 9 | 14.10 / −44.21 / 227.68 / 52.93 | 250.50 | 76.54 / 165.52 |
| 10 | 14.63 / −45.99 / 236.05 / 52.97 | 257.67 | 79.79 / 169.45 |

### W4 — Competitive Squeeze

**$37.17 per ADS**, both unfloored and floored. PV of years 1–10 is **−$25.34 billion**, and PV of terminal value is **$16.77 billion**. Commerce loses monetizable activity, and cloud buyers retain pricing power. Sales and R&D retrenchment and a less costly mix lift margins from the period-3 trough to 3.74%. The operating DCF has a **negative $8.57 billion** PV before excess assets. Current marketplace profit, cloud profitability and financing access are evidence against joint failure. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, segment results and liquidity](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)

| Period | Revenue by business | Eliminations | Revenue | Growth |
|---:|---|---:|---:|---:|
| 1 | 50.06 / 15.37 / 37.33 / 15.95 / 9.27 / 44.96 / 3.34 / 17.21 | −12.60 | 180.88 | 10.57% |
| 2 | 47.06 / 14.68 / 38.82 / 15.39 / 9.50 / 50.35 / 3.84 / 17.03 | −12.81 | 183.87 | 1.65% |
| 3 | 44.47 / 14.13 / 40.08 / 15.01 / 9.74 / 55.34 / 4.28 / 16.99 | −13.03 | 187.01 | 1.71% |
| 4 | 42.25 / 13.70 / 41.08 / 14.78 / 9.98 / 59.66 / 4.62 / 17.08 | −13.23 | 189.92 | 1.56% |
| 5 | 40.66 / 13.39 / 42.01 / 14.71 / 10.23 / 63.53 / 4.93 / 17.20 | −13.46 | 193.21 | 1.73% |
| 6 | 39.64 / 13.19 / 42.85 / 14.78 / 10.49 / 66.84 / 5.20 / 17.35 | −13.70 | 196.65 | 1.78% |
| 7 | 39.00 / 13.08 / 43.71 / 14.91 / 10.74 / 69.91 / 5.45 / 17.53 | −13.96 | 200.38 | 1.90% |
| 8 | 38.71 / 13.05 / 44.58 / 15.10 / 10.99 / 72.71 / 5.68 / 17.74 | −14.23 | 204.32 | 1.97% |
| 9 | 38.76 / 13.09 / 45.47 / 15.35 / 11.24 / 75.18 / 5.87 / 17.98 | −14.52 | 208.42 | 2.01% |
| 10 | 39.14 / 13.23 / 46.38 / 15.65 / 11.49 / 77.29 / 6.03 / 18.25 | −14.81 | 212.65 | 2.03% |

| P | Gross profit | Operating costs | EBIT | Below EBIT | Common income | Cash drivers | Owner cash flow | PV |
|---:|---:|---|---:|---|---:|---|---:|---:|
| 1 | 57.24 | 28.94 / 15.74 / 6.69 / 0.43 | 5.43 | 1.64 / 0.93 / 0.45 | 2.42 | 10.72 / 34.42 / 0.97 / 0.54 / 2.23 | −20.57 | −18.82 |
| 2 | 55.28 | 29.14 / 15.81 / 6.71 / 0.44 | 3.17 | 1.93 / 0.33 / 0.46 | 0.46 | 13.89 / 22.98 / 1.05 / 0.51 / 2.23 | −7.97 | −6.67 |
| 3 | 53.64 | 29.36 / 15.90 / 6.73 / 0.45 | 1.20 | 2.23 / 0.00 / 0.47 | −1.50 | 15.46 / 19.82 / 1.09 / 0.47 / 0.00 | −7.41 | −5.67 |
| 4 | 53.56 | 29.18 / 15.26 / 6.58 / 0.46 | 2.07 | 2.31 / 0.00 / 0.47 | −0.71 | 16.15 / 16.14 / 0.57 / 0.43 / 0.00 | −1.70 | −1.19 |
| 5 | 53.80 | 29.05 / 14.62 / 6.44 / 0.46 | 3.23 | 2.38 / 0.23 / 0.48 | 0.14 | 16.25 / 13.91 / 0.58 / 0.39 / −0.62 | 0.89 | 0.57 |
| 6 | 54.28 | 28.91 / 13.96 / 6.29 / 0.47 | 4.65 | 2.41 / 0.60 / 0.49 | 1.14 | 16.04 / 12.59 / 0.59 / 0.35 / −1.13 | 2.51 | 1.47 |
| 7 | 55.20 | 29.16 / 13.88 / 6.41 / 0.48 | 5.28 | 2.35 / 0.79 / 0.50 | 1.64 | 15.64 / 13.68 / 0.01 / 0.35 / −0.72 | 2.52 | 1.35 |
| 8 | 56.28 | 29.42 / 13.79 / 6.54 / 0.49 | 6.04 | 2.31 / 1.00 / 0.51 | 2.22 | 15.47 / 14.62 / 0.00 / 0.34 / −0.23 | 2.50 | 1.22 |
| 9 | 57.51 | 29.70 / 13.70 / 6.67 / 0.50 | 6.94 | 2.29 / 1.24 / 0.52 | 2.88 | 15.48 / 15.54 / 0.00 / 0.33 / 0.18 | 2.67 | 1.19 |
| 10 | 58.87 | 29.98 / 13.61 / 6.80 / 0.51 | 7.96 | 2.31 / 1.50 / 0.53 | 3.62 | 15.64 / 16.57 / 0.01 / 0.32 / 0.57 | 2.94 | 1.20 |

| P | Operating asset components | Invested capital | Debt / common operating equity |
|---:|---|---:|---|
| 1 | 6.33 / −20.44 / 79.67 / 49.89 | 115.45 | 40.75 / 66.26 |
| 2 | 6.44 / −19.49 / 89.20 / 49.95 | 126.10 | 42.97 / 74.69 |
| 3 | 6.55 / −18.51 / 94.01 / 49.97 | 132.01 | 42.97 / 80.60 |
| 4 | 6.65 / −18.04 / 94.46 / 49.94 | 133.00 | 42.97 / 81.60 |
| 5 | 6.76 / −17.58 / 92.58 / 49.87 | 131.63 | 42.35 / 80.85 |
| 6 | 6.88 / −17.11 / 89.60 / 49.75 | 129.12 | 41.22 / 79.47 |
| 7 | 7.01 / −17.23 / 88.12 / 49.62 | 127.52 | 40.49 / 78.60 |
| 8 | 7.15 / −17.37 / 87.77 / 49.47 | 127.02 | 40.26 / 78.32 |
| 9 | 7.29 / −17.51 / 88.34 / 49.29 | 127.42 | 40.44 / 78.54 |
| 10 | 7.44 / −17.65 / 89.77 / 49.10 | 128.67 | 41.01 / 79.23 |

### W5 — Parent Restructuring

**$0.00 per ADS**, from an unfloored **−$9.77 per ADS**. The waterfall estimates $123.27 billion of realized assets, $2.47 billion of administration costs and $144.63 billion of liabilities, mezzanine claims and noncontrolling interests. The residual is **−$23.82 billion** before the common floor. The model assumes treasury, other securities and equity-method holdings realize 65%, 40% and 25% of carrying value, respectively. Trade assets and PP&E realize 35% each, other long-term assets 20%, and goodwill and intangibles 5%. Restricted cash is used against related claims at carrying value. Costs are 2% of gross proceeds. These are recovery **judgments** applied to the filed September balance sheet and the estimated November cash and PP&E bridge. The calculation uses consolidated claims as a proxy. Entity-level asset location, encumbrances, local priority and actual restructuring costs remain unverified. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, consolidated balance sheets and liquidity](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm), [Alibaba, FY2026 Form 20-F, Items 3.D and 5.B and Notes 21–22](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)

### Terminal schedules

Period 11 applies period-10 EBIT, tax and noncontrolling income ratios to sales grown at `g`. Interest uses opening period-11 debt and the period-10 borrowing rate. Net investment is `(g/R) × NOPAT`, and incremental debt is `L × net investment`. Owner cash flow is common income less net investment plus incremental borrowing. Its Gordon value is discounted ten periods at **9.34%**. The forecast return on new capital `R` is a **judgment** in W1–W3 and is set to `r` in W4.

| ID | `g` | `R` | NOPAT reinvested | P11 sales / EBIT | P11 NOPAT | P11 interest / tax | P11 common income | P11 net investment / borrowing | P11 owner cash flow | Terminal value at P10 | PV |
|---|---:|---:|---:|---|---:|---|---:|---|---:|---:|---:|
| W1 | 3.50% | 14.50% | 24.14% | 482.80 / 63.11 | 47.33 | 4.02 / 14.77 | 43.11 | 11.42 / 5.17 | 36.86 | 631.14 | 258.42 |
| W2 | 3.00% | 13.50% | 22.22% | 335.37 / 33.66 | 25.25 | 3.19 / 7.62 | 22.01 | 5.61 / 2.54 | 18.94 | 298.80 | 122.35 |
| W3 | 3.25% | 13.00% | 25.00% | 431.64 / 39.61 | 29.63 | 3.99 / 8.98 | 25.56 | 7.41 / 3.35 | 21.51 | 353.20 | 144.62 |
| W4 | 2.00% | 9.34% | 21.41% | 216.90 / 8.12 | 5.97 | 2.34 / 1.53 | 3.71 | 1.28 / 0.58 | 3.01 | 40.96 | 16.77 |

## 2. Material assumptions and evidence

### Revenue, costs and the move from the latest quarter

- **Historical anchors, W1–W4.** Research’s TTM figures are $160.646 billion revenue, $8.128 billion operating income, $7.556 billion narrow D&A, $26.162 billion total capex, $3.946 billion working-capital use by balance-sheet proxy and $2.207 billion SBC. The native RMB millions are 1,068,695 / 54,074 / 50,264 / 174,041 / 26,249 / 14,682. The latest September quarter earned a 10.72% operating margin and 37.95% gross margin. Sales and marketing, R&D and G&A were 15.23%, 8.34% and 3.72% of revenue. These ratios are derived from the filed quarter’s RMB271,519 million revenue, 168,476 million cost of revenue, 41,341 million sales expense, 22,632 million R&D, 10,097 million G&A, 656 million separate amortization and 29,116 million EBIT. Portfolio revaluations, gains on disposals and equity-method earnings are excluded from projected operating and common income. Historical impairment and disposal episodes inform retrenchment and realization judgments. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, pp. 18–21 and 30–38](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm), [Alibaba, FY2026 Form 20-F, Item 5, cash flows and Notes 4 and 17](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)
- **Fiscal stubs, W1–W4.** The estimated December quarter business vector is **$15.89 / $4.36 / $9.40 / $4.28 / $2.41 / $10.72 / $0.83 / $4.30 billion**, native model inputs RMB105,700 / 29,000 / 62,500 / 28,500 / 16,000 / 71,300 / 5,500 / 28,600 million. December alone takes **27 / 31 / 33 / 32 / 32 / 33⅓ / 33⅓ / 33⅓%** of those amounts. The March quarter uses **73 / 82 / 101 / 94 / 99 / 113 / 115 / 100%** of the December quarter vector. December merchant revenue is anchored to the prior December quarter’s $15.432 billion, filed RMB102,664 million, and its promotion season. March assumes the seasonal merchant and direct-sales step-down, with additional compute and AI usage as capacity enters service. The April–September 2027 stub grows each September 2026 half-year business from its filed base. October–November 2027 grows the modeled October–November 2026 component. Consolidated sales deduct **6.5127896%** of gross business revenue throughout, from filed first-half eliminations of $5.660 billion on $86.904 billion gross business revenue, native RMB37,652 million and RMB578,124 million. [Alibaba, December 2025 Form 6-K, Exhibit 99.1, China E-commerce and Cloud revenue](https://www.sec.gov/Archives/edgar/data/1577552/000110465926032060/tm269353d1_ex99-1.htm), [Alibaba, September 2026 Form 6-K, Exhibit 99.1, September quarter and six-month segment tables](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)
- **Revenue drivers.** CMR combines merchant transaction activity and net monetization after incentives. Direct sales combine units and merchandise mix. Quick commerce combines orders and net revenue per order. International retail combines parcel volume, seller services and fulfillment mix. Wholesale follows paid merchant memberships and services. Cloud and compute follows installed capacity, utilization and realized service and equipment revenue. AI Labs follows paid model and application usage, with limited immediate consumer-app monetization. Other follows the residual portfolio. Separate historical prices, volumes and workload retention are unavailable for several lines, so the schedule uses explicit combined net revenue growth by business. W1 and W3 incorporate management’s compute rollout and initial increase in recurring use, then taper as the installed base matures. W2 assumes portable workloads and staged additions. W4 assumes weaker merchant monetization and interchangeable compute, followed by modest mature growth. PDD’s merchant marketing and Meituan’s delivery economics support credible commerce alternatives. Tencent and Huawei support credible domestic cloud alternatives. [Alibaba, FY2026 Form 20-F, Item 4.B and Note 2 revenue recognition](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), [PDD, Q3 2026 results, revenue mix](https://investor.pddholdings.com/news-releases/news-release-details/pdd-holdings-announces-third-quarter-2026-unaudited-financial), [Meituan, Q3 2026 results, Core Local Commerce](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1127/2026112700341.pdf#page=4), [Tencent, Q3 2026 results, Business Services](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800448.pdf#page=7), [Huawei, September 2026 enterprise AI infrastructure launch](https://www.huawei.com/en/news/2026/9/hc-agentic-infra-industry-ai)
- **Departures from run rates and management outlook.** Period-1 EBIT margins of **6.21%, 5.98%, 4.84% and 3.00%** are below September’s 10.72%. The model carries lower marketplace and delivery gross contribution across the holiday and subsidy mix, an expanding share of lower-margin compute and delivery, and continued AI development expense. Management is targeting quick-commerce profitability in FY2029 and expects faster cloud growth as domestic compute ramps. W1 and W3 give credit to that ramp, at **42.0% and 45.5%** period-2 growth for the consolidated cloud and compute business. W2 and W4 fall materially below those paths. The business modeled includes internal and T-Head activity, so the guidance for external cloud revenue and margin has a different scope. Public disclosures also leave the impact of BIS restrictions and the returns after chip replacement unquantified. [Alibaba, November 19 earnings call, pp. 8–13, quick commerce, compute rollout and multiyear outlook](https://data.alibabagroup.com/ecms-files/1508695866/87d58f6a-5e0e-4114-a706-92716642156a/EN%20Sep%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf), [Alibaba, September 2026 Form 6-K, Exhibit 99.1, subsequent events](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm), [BIS, Addressing Remote Access to Advanced Semiconductors, 91 FR 74970, summary and rule text](https://www.govinfo.gov/content/pkg/FR-2026-11-19/html/2026-23529.htm)

The revenue growth anchors are **judgments**, in percent and in the eight-business order above. Intermediate periods interpolate the growth rates. Period 1 uses its fiscal stubs.

| ID | Apr–Sep 2027 | Oct–Nov 2027 | P2 | P4 | P6 | P10 |
|---|---|---|---|---|---|---|
| W1 | 5 / 2 / 20 / 4 / 9 / 37 / 55 / 2 | 5.5 / 2 / 18 / 5 / 8 / 37 / 48 / 3 | 5.5 / 2.5 / 16 / 7 / 8 / 42 / 45 / 4 | 5.5 / 2.5 / 12 / 8 / 7 / 26 / 32 / 5 | 5 / 2.5 / 8 / 7 / 5.5 / 15 / 18 / 4.5 | 3.2 / 2.5 / 3.8 / 3.5 / 3.5 / 4.5 / 4.5 / 3 |
| W2 | 4.5 / 2.5 / 17 / 3 / 8 / 30 / 35 / 1.5 | 5 / 2.5 / 15 / 4.5 / 7 / 30 / 28 / 2.5 | 5 / 2.5 / 13 / 5 / 7 / 23 / 25 / 3.5 | 4.5 / 2.5 / 9 / 5 / 6 / 12 / 15 / 3.5 | 4 / 2.3 / 6.5 / 4.5 / 4.5 / 7.5 / 9 / 3 | 3 / 2.5 / 3.5 / 3.3 / 3.2 / 3.5 / 3.5 / 2.8 |
| W3 | 1.5 / 0 / 12.5 / 1.8 / 7 / 39 / 60 / 0.5 | −0.5 / −2 / 11 / 2 / 6 / 42 / 50 / 1 | −3.5 / −3 / 8.5 / 2.5 / 5.5 / 45.5 / 48 / 2 | −3.5 / −2.5 / 5.6 / 3.6 / 5.5 / 27.5 / 34 / 2.5 | −1.5 / −0.5 / 4.5 / 4.7 / 4.5 / 16 / 20 / 2.8 | 1.5 / 1.2 / 2.5 / 3 / 3 / 4.8 / 4.8 / 2.5 |
| W4 | −2.5 / −3 / 8 / −3.5 / 4.5 / 25 / 25 / −1 | −4.5 / −4 / 4 / −4 / 3.5 / 22 / 18 / 0 | −6 / −4.5 / 4 / −3.5 / 2.5 / 12 / 15 / −1 | −5 / −3 / 2.5 / −1.5 / 2.5 / 7.8 / 8 / 0.5 | −2.5 / −1.5 / 2 / 0.5 / 2.5 / 5.2 / 5.5 / 0.9 | 1 / 1 / 2 / 2 / 2.2 / 2.8 / 2.7 / 1.5 |

The next anchors give gross profit as a percent of each business’s revenue after pro rata eliminations, followed by sales, R&D and G&A as percentages of consolidated revenue. Both sets are **judgments**. Alibaba reports segment adjusted EBITA rather than the gross-margin breakdown needed here. Separate intangible amortization is **0.24% of sales**, in line with the latest quarterly ratio. Employee SBC stays in functional costs, as in the filed statements. Between anchors, each period’s operating margin follows from its revenue mix, interpolated gross margins and interpolated functional cost ratios. W1 assumes delivery density and compute utilization ease unit costs. W2 retains commerce contribution and discounts commodity cloud. W3 incurs peak development and commerce-defense intensity around period 3 before software and utilization improve the cloud mix. W4 reduces discretionary costs after period 3 while price competition persists. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, cost discussion and segment EBITA reconciliations](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm), [Alibaba, November 19 earnings call, pp. 8–13, order mix and capacity economics](https://data.alibabagroup.com/ecms-files/1508695866/87d58f6a-5e0e-4114-a706-92716642156a/EN%20Sep%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf)

| ID | P | Business gross margins, % | Sales / R&D / G&A, % |
|---|---:|---|---|
| W1 | 1 | 65 / 15 / 10 / 23 / 59 / 30 / −10 / 25 | 15.2 / 8.5 / 3.4 |
| W1 | 3 | 67 / 16 / 15 / 25 / 60 / 34 / 7 / 26 | 14.3 / 9.2 / 3.2 |
| W1 | 6 | 69 / 17 / 19 / 27 / 61 / 38 / 22 / 27 | 12.6 / 8.8 / 2.9 |
| W1 | 10 | 68 / 17 / 18 / 26 / 60 / 37 / 25 / 27 | 12.4 / 8.3 / 2.9 |
| W2 | 1 | 65 / 15 / 10 / 23 / 59 / 28.5 / −12 / 25 | 15.3 / 8.4 / 3.4 |
| W2 | 3 | 67 / 16 / 14 / 24 / 60 / 28.5 / −2 / 25 | 14.5 / 8.6 / 3.2 |
| W2 | 6 | 68 / 17 / 17 / 25 / 60 / 28 / 7 / 26 | 13.4 / 7.6 / 2.9 |
| W2 | 10 | 67 / 17 / 16 / 25 / 59 / 27.5 / 11 / 26 | 13.0 / 7.4 / 2.9 |
| W3 | 1 | 63.8 / 14.5 / 8.5 / 22.5 / 58.5 / 30.8 / −10 / 24.6 | 15.6 / 8.7 / 3.6 |
| W3 | 3 | 59.4 / 13.5 / 10 / 23 / 58 / 35 / 8 / 25 | 15.1 / 10.0 / 3.7 |
| W3 | 6 | 56 / 13.5 / 13 / 25 / 58 / 39.2 / 22 / 24.5 | 13.5 / 9.2 / 3.3 |
| W3 | 10 | 55.5 / 14 / 12.5 / 24.5 / 57.5 / 39 / 24.5 / 25 | 13.0 / 9.0 / 3.3 |
| W4 | 1 | 63 / 14 / 7.5 / 21.1 / 58 / 27.5 / −15 / 24 | 16.0 / 8.7 / 3.7 |
| W4 | 3 | 58 / 13 / 8 / 20.5 / 55.3 / 26.3 / −9 / 23 | 15.7 / 8.5 / 3.6 |
| W4 | 6 | 55.8 / 12.8 / 9.5 / 21.5 / 54.8 / 25.6 / 3 / 23 | 14.7 / 7.1 / 3.2 |
| W4 | 10 | 55 / 13 / 11 / 21.8 / 55 / 26 / 8 / 23.6 | 14.1 / 6.4 / 3.2 |

### Reinvestment, taxes and financing

- **Capital spending and depreciation.** December-quarter and March-quarter capex are **$9.02 billion and $9.62 billion**, from model inputs of RMB60,000 million and RMB64,000 million. Period 1 includes one-third of the December-quarter amount, all of March-quarter capex, and April–November amounts of **$27.36 / $24.05 / $27.81 / $21.80 billion** for W1–W4, native model inputs RMB182,000 / 160,000 / 185,000 / 145,000 million. The September quarter and half-year spent $7.59 billion and $17.76 billion, filed RMB50,477 million and RMB118,155 million, and September contracted capital commitments were $9.33 billion, filed RMB62,091 million. This anchors the front-loaded build even where later expansion slows. D&A is the rate below on opening net PP&E plus **6% of current capex** and separate intangible amortization. This allows depreciation to catch up as the new equipment stock enters service. Alibaba reports a three-to-five-year life for computer equipment and longer lives for buildings. The rate on blended opening net PP&E is a judgment and pure interim PP&E depreciation is unavailable. Periods 7–10 blend the period-6 capex ratio into a maintenance-plus-growth amount that solves for `(g/R) × NOPAT` in period 10. W1 and W3 maintain the most equipment-intensive estates. W4 briefly spends below depreciation during retrenchment, then returns to replacement plus modest growth. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, capital expenditure and commitments, pp. 22–25 and 44](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm), [Alibaba, FY2026 Form 20-F, Note 2, property and equipment lives](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)
- **Working capital and other operating investment.** The end working-capital ratios below include minimum operating cash. September’s balance-derived operating working capital was negative, while research’s trailing working-capital proxy recorded a cash use. The forecast rolls the balance instead of extrapolating that cash use. W1 and W2 retain customer advances and settlement float, W3 has more capital tied up per sales dollar as compute gains share, and W4 loses supplier and merchant funding strength. September’s reported cloud prepayments support some customer-funded deployment. Other reinvestment is a judgment for capitalized development and other recurring operating assets, net of items already in capex or working capital. A standalone cash total for capitalized development is unavailable. No program of incremental acquisitions or disposal proceeds is assumed. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, consolidated balance sheets and cash flow discussion](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm), [Alibaba, FY2026 Form 20-F, Note 2, product development policy and consolidated cash flows](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)
- **Normalized taxes.** FY2024–FY2026 effective tax rates were **22.18%, 22.80%, 23.22%**, and cash tax paid as a share of filed pretax income was **31.98%, 21.49%, 26.29%**. The filed inputs, in native RMB millions, were tax expense **22,529 / 35,445 / 30,045**, pretax income **101,596 / 155,455 / 129,387**, and cash taxes paid **32,486 / 33,409 / 34,013**. The PRC statutory rate is **25%**, with qualifying entities eligible for **15%**. Alibaba reports $30.08 billion of eligible PRC loss carryforwards, filed RMB200,082 million, expiring across FY2027–FY2036. Entity-level utilization limits and valuation allowances support recognizing only the modest early-period savings below. Normalized cash tax applies to operating pretax profit, with a zero floor in loss years. The model excludes a portfolio-mark tax benefit or charge from operating income. [Alibaba, FY2026 Form 20-F, Note 7, tax reconciliation, statutory rates and loss carryforwards, and consolidated cash flows](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), [Alibaba, September 2026 Form 6-K, Exhibit 99.1, income tax discussion and note](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)

All anchors below are **judgments**. P1 / P3 / P6 / P10 values interpolate annually unless the column specifies another range. Working capital and other reinvestment are percentages of sales. Depreciation is a percentage of opening PP&E. Cash tax is a percentage of positive pretax income before the early savings. Interest is a percentage of opening financing debt.

| ID | Capex P2–P6, % of sales | Depreciation, % | End working capital, % | Other reinvestment, % | Cash tax, % | Interest, % | Tax savings P1–P3, $bn |
|---|---|---|---|---|---|---|---|
| W1 | 20.2 / 18.4 / 16.4 / 13.9 / 11.6 | 14.7 / 15.3 / 16.2 / 16.6 | −9.5 / −9.7 / −10.4 / −10.5 | 0.35 / 0.35 / 0.30 / 0.20 | 24.6 / 24.4 / 24.5 / 25.0 | 4.25 / 4.50 / 4.50 / 4.50 | 0.301 / 0.225 / 0.150 |
| W2 | 15.5 / 13.3 / 10.9 / 9.5 / 8.3 | 14.7 / 15.4 / 16.0 / 16.3 | −9.2 / −9.0 / −9.1 / −9.3 | 0.30 / 0.30 / 0.25 / 0.18 | 24.9 / 24.7 / 25.0 / 25.0 | 4.25 / 4.70 / 4.80 / 4.80 | 0.271 / 0.180 / 0.090 |
| W3 | 21.8 / 20.7 / 18.5 / 15.8 / 13.3 | 14.9 / 15.5 / 16.5 / 17.2 | −8.8 / −7.9 / −7.4 / −7.5 | 0.40 / 0.45 / 0.35 / 0.25 | 25.1 / 25.0 / 25.1 / 25.2 | 4.25 / 4.80 / 5.00 / 5.00 | 0.180 / 0.150 / 0.090 |
| W4 | 12.5 / 10.6 / 8.5 / 7.2 / 6.4 | 14.8 / 15.5 / 16.0 / 16.0 | −7.8 / −6.4 / −5.2 / −4.8 | 0.30 / 0.25 / 0.18 / 0.15 | 26.0 / 27.0 / 27.0 / 26.5 | 4.25 / 5.20 / 5.70 / 5.70 | 0.060 / 0 / 0 |

- **Financing classification and capacity.** Reported September debt is **$40.167 billion** from bank, senior, convertible and other unsecured borrowings, native RMB267,209 million. Asset-linked invoice financing is netted against trade working capital using the last disclosed **$1.644 billion** March balance, filed RMB10,934 million. This brings opening financial debt to **$38.523 billion**. Operating leases stay in operating costs and net operating assets and liabilities. Pension costs are operating. The plans are primarily defined contribution and a separately measurable funded deficit was unavailable. Customer advances, merchant deposits, buyer-protection assets and obligations, tax payable and operating deferred taxes stay in operating balances. Investment-related deferred taxes attach to excluded investments. Mezzanine claims are deducted from excess assets. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, pp. 32–33 and financing discussion](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm), [Alibaba, FY2026 Form 20-F, Notes 2, 6, 7 and 19–24](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm)
- **Borrowing rule.** Each period first computes `L × (capex − D&A + Δworking capital + other reinvestment)`. Positive draws are capped at **$5.93 billion annually in W1 and W2**, based on two disclosed unused facilities of approximately $2.60 billion and $3.33 billion at March 31. W3 is capped at **$4.45 billion annually through period 6**, twice the latest half-year net bank borrowing of $2.225 billion, filed RMB14,802 million, and then at $5.93 billion. W4 is capped at **$2.225 billion** and gets zero incremental credit when EBIT covers opening interest less than **1.5×**. These limits are underwriting judgments, with the disclosed capacity and actual borrowing as anchors. The coverage test is a model judgment. Existing principal refinances, negative borrowing pays debt down, and interest is charged on opening debt at the rates above. No separate repayment or conversion is inserted in the going-concern cases. This holds the research employee-diluted ADS count constant and treats the notes as debt. Research’s alternative 2.504 billion ADS count includes hypothetical note conversion. The model charges **0.25% of sales** to noncontrolling income and holds noncontrolling invested capital constant. Owners fund shortfalls at `r` without new shares. Common operating equity rolls by common income less owner cash flow. [Alibaba, FY2026 Form 20-F, Notes 21–23, facilities, debt terms, convertible puts and settlement](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), [Alibaba, September 2026 Form 6-K, Exhibit 99.1, financing and EPS note, p. 40](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)

### Opening assets, growth and return on new capital

- **Currency and opening cash estimate.** All RMB figures use Research’s fixed **6.652469249127960345 RMB per USD**, derived from ECB’s November 30 rates of RMB7.2472 and USD1.0894 per euro. The bridge uses the October–November portion of the business forecast, a 38.2% gross margin and sales / R&D / G&A ratios of 16.3% / 8.4% / 3.5%. It uses 25% tax, 4.25% annualized interest, $0.451 billion of trade working-capital use and $0.105 billion of other reinvestment, native model inputs RMB3,000 million and RMB700 million. Capex consumes two-thirds of modeled December-quarter capex. Bridge depreciation uses two months of a 14.7% opening asset rate, 3% of bridge capex and revenue-linked amortization. The opening sales reference used to display period-1 growth is **$163.583 billion**. It rolls September TTM revenue forward with the estimated $33.667 billion current and $30.731 billion prior October–November sales. The prior figure uses the observed December-quarter merchant and cloud revenue anchors, with a scope difference for cloud. This sales reference affects the growth comparison and operating-cash minimum. Period-1 revenue is computed from the fiscal stubs. [ECB, Euro Foreign Exchange Reference Rates, November 30 table, USD and CNY rows](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html), [Alibaba, December 2025 Form 6-K, Exhibit 99.1, segment revenues](https://www.sec.gov/Archives/edgar/data/1577552/000110465926032060/tm269353d1_ex99-1.htm), [Alibaba, September 2026 Form 6-K, Exhibit 99.1, cost and liquidity tables](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)
- **Excess assets and restrictions.** September treasury assets were **$73.346 billion**, filed RMB487,929 million, comprising cash and equivalents, short-term investments and treasury assets held in other securities lines. After the $2.987 billion bridge, the November treasury estimate is **$70.359 billion**. The model holds **3.5% of sales** for operations, $5.725 billion at opening, and excludes **25% of the remaining treasury** as a trapped-cash proxy. This leaves **$48.475 billion** accessible. It takes 75% of other securities and 75% of equity-method carrying value, yielding **$38.620 billion** and **$21.709 billion** from native bases of RMB342,561 million and RMB192,558 million. The other securities base removes the RMB127,769 million already in treasury. The asset bridge deducts **$8.503 billion** of allocated portfolio deferred tax and **$1.149 billion** of mezzanine claims. The tax allocation uses RMB33,386 million of March portfolio deferred tax plus the RMB23,182 million rise in total deferred tax through September. The resulting **$99.152 billion** is a judgment-based add-on. Filed FY2026 restricted net assets of **$51.80 billion** (RMB344,580 million) demonstrate the remittance constraint and provide limited information on the location of cash. Ant is included in equity-method assets. T-Head remains within operations pending any completed transaction. Portfolio income and any related cash distribution are excluded from forecast owner cash flow. [Alibaba, September 2026 Form 6-K, Exhibit 99.1, treasury definition, balance sheets and deferred tax discussion](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm), [Alibaba, FY2026 Form 20-F, Items 3.D and 5.B and Notes 7 and 13](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), [Alibaba, November 10 Form 6-K, Exhibit 99.1, proposed T-Head transaction](https://www.sec.gov/Archives/edgar/data/1577552/000110465926124859/tm2629456d1_ex99-1.htm)
- **Historical capital returns and terminal benchmarks.** Derived FY2024–FY2026 invested capital was **$52.89 / $58.76 / $70.79 billion** and ROIC was **24.16% / 28.45% / 8.73%**, beside **9.34%** for `r`. NOPAT is filed operating income, RMB113,350 / 140,905 / 50,150 million, taxed at 25%. Invested capital is financial debt net of invoice financing plus total equity and mezzanine, less cash, securities and equity-method assets, plus allocated portfolio deferred tax and minimum operating cash. FY2024 uses end capital and FY2025–FY2026 use average capital. AWS FY2025 is a separate benchmark of **16.74%**, derived from $45.606 billion segment operating profit taxed at 25% over average segment assets of $155.953 billion and $252.588 billion. AWS is a segment asset-return proxy. W1’s 14.50% reflects both franchises and sits below AWS and Alibaba’s pre-buildout returns. W2’s 13.50% gives credit to the marketplace network and discounts the group return for cloud capital. W3’s 13.00% discounts the AWS benchmark for chip, replacement and pricing risk. W4 gives up both return advantages. [Alibaba, FY2025 Form 20-F, consolidated balance sheets pp. F-7–F-8 and Note 7](https://www.sec.gov/Archives/edgar/data/1577552/000095017025090161/baba-20250331.htm), [Alibaba, FY2026 Form 20-F, consolidated statements and Notes 7 and 19–24](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), [Amazon, FY2025 Form 10-K, Note 10, AWS segment operating income and assets](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm)
- **Growth and capital at maturity.** The `g` judgments reflect mature merchant activity and recurring cloud usage in W1, commerce-led growth with competitive cloud in W2, recurring cloud growth offset by mature commerce in W3, and limited pricing power with residual unit growth in W4. Period-10 revenue growth is within 0.52 percentage points of `g` in every case. Period-10 capex / D&A / working capital as shares of sales are **11.76% / 9.18% / −10.50%** for W1, **9.68% / 7.84% / −9.30%** for W2, **12.10% / 10.33% / −7.50%** for W3, and **7.79% / 7.35% / −4.80%** for W4. The higher W1 and W3 ratios preserve the greater replacement burden of the installed compute estate. W2 retains a meaningful replacement budget after selective expansion, and W4 resumes positive net investment at low returns once retrenchment runs its course. Workload-level useful lives, replacement costs and realized prices are the largest unresolved inputs to this transition. [Alibaba, FY2026 Form 20-F, Note 2, PP&E useful lives](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), [Alibaba, September 2026 Form 6-K, Exhibit 99.1, capital commitments and cloud segment](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| W1 | 13.07% | Merchant fee contribution, denser delivery, high cloud utilization and ongoing R&D at 8.3% of sales | Taobao–Tmall buyer–merchant network, embedded enterprise workloads and shared cloud infrastructure | 14.50% | AWS 16.74% asset-return proxy and Alibaba’s pre-buildout ROIC |
| W2 | 10.04% | Marketplace fees fund the group and targeted delivery. Competitive compute pricing limits cloud contribution. | Taobao–Tmall buyer–merchant network, reinforced by loyalty | 13.50% | Alibaba FY2024–FY2025 ROIC of 24.16% and 28.45%, reduced for consolidated capital mix |
| W3 | 9.18% | Higher utilization and managed-cloud mix absorb infrastructure and R&D. Commerce retains volume at thinner economics. | Embedded enterprise workloads and shared cloud infrastructure | 13.00% | AWS 16.74% asset-return proxy, reduced for local supply and pricing risks |
| W4 | 3.74% | Lower sales and development costs after retrenchment, with weak merchant fees and competitive compute pricing | None | 9.34% | None |

## Sensitivities

The rate cases rerun each outcome at **8.34%** and **10.34%** throughout. W4’s `R` follows `r`. The no-new-borrowing case sets incremental funding and scheduled modeled paydowns to zero while refinancing opening debt. The held-ratios case freezes EBIT margin, capex/sales, D&A/sales and working capital/sales at period 6 through periods 7–10. Its terminal EBIT margin stays frozen and period 11 uses the specified `g/R` investment formula. The four held inputs are **13.38 / 11.60 / 9.03 / −10.40%**, **10.26 / 8.30 / 7.97 / −9.10%**, **8.41 / 13.30 / 10.37 / −7.40%**, and **2.36 / 6.40 / 8.16 / −5.20%**, respectively. These are derived USD values per ADS.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $213.83 | $151.14 | $155.27 | $180.62 |
| W2 | $128.95 | $100.04 | $101.17 | $115.64 |
| W3 | $112.47 | $79.66 | $78.84 | $84.66 |
| W4 | $38.73 | $35.98 | $35.32 | $33.85 |
| W5 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Dual Franchises | 0.40 | $176.96 |
| W2 | Commerce Anchor | 0.35 | $112.17 |
| W3 | Cloud Pivot | 0.15 | $93.18 |
| W4 | Competitive Squeeze | 0.08 | $37.17 |
| W5 | Parent Restructuring | 0.02 | $0.00 |
| **Total** | **Probability-weighted value per ADS** | **1.00** | **$126.99** |