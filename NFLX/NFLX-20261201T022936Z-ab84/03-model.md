**Constants.** `r = 0.0493 + 0.0462 = 0.0955` exactly. Valuation date **November 30, 2026**. Diluted shares **4.147835440 billion**, held constant. Estimated excess assets **$2.947157333 billion** for A–C. `L = 15.132394 / 39.339729 = 0.384659335096…`. Schedules use **USD billions** and values use **USD per diluted share**. Treasury’s 10-year par yield is dated November 30. Damodaran’s newest visible monthly U.S. implied premium, trailing 12 months with adjusted payout, is labeled December 1. Both were retrieved November 30 local time. [U.S. Treasury, November 2026 daily par curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Netflix Q3 2026 Form 10-Q, balance sheet and Notes 7–8](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm).

## Outcome schedules and values

Period 1 ends November 30, 2027. Each subsequent period ends November 30, through 2036. Cash is discounted at period end. Period 1 growth is measured against the estimated FY2026 revenue run rate of $51.126 billion, since a matching November 2026 trailing revenue figure is unavailable. Later growth rates compare consecutive model periods. Amounts are rounded for display. The [PowerShell model](/C:/Users/Dylan/projects/company-reports/NFLX/NFLX-20261201T022936Z-ab84/workings/03-model-dcf.ps1) prints the schedules and sensitivities from editable decimal inputs.

In the balance sheets, **content** is the carrying asset after amortization, with its payable shown separately. **Other operating assets** are net of corresponding operating liabilities and exclude the separately displayed deferred tax asset and leases. Net operating assets equal debt plus the **$0.144 billion net financing-swap liability** plus common equity. In the cash-flow schedules, **other investment** is non-content investment after deferred-tax realization and includes the period-1 severance payment. Net investment includes cash content spending and deducts total D&A. SBC remains an expense in every outcome.

### A | Global Scale | $66.53 per share

Subscriptions rise from $53.14 billion in period 1 to $90.12 billion in period 10. Advertising grows faster initially and then slows as fill and market expansion mature. Content amortization falls as a share of sales, while the cash needed to fund programming remains substantial. The operating margin reaches **37.60%** on revenue growth of **3.63%** in period 10.

| Period | Subscription / ads | Sales and growth | Content amort. / other cost of revenue | Sales expense / tech / G&A | EBIT and margin | Interest | Book tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 53.14 / 3.62 | 56.76 / 11.0% | 19.20 / 7.90 | 4.30 / 4.38 / 2.19 | 18.79 / 33.1% | 0.70 | 3.07 | 15.01 |
| 2 | 58.08 / 4.64 | 62.72 / 10.5% | 20.64 / 8.75 | 4.64 / 4.74 / 2.38 | 21.58 / 34.4% | 0.80 | 3.64 | 17.14 |
| 3 | 63.06 / 5.66 | 68.72 / 9.6% | 22.27 / 9.62 | 5.02 / 5.09 / 2.54 | 24.19 / 35.2% | 0.91 | 4.19 | 19.09 |
| 4 | 67.88 / 6.62 | 74.50 / 8.4% | 23.94 / 10.43 | 5.39 / 5.44 / 2.71 | 26.60 / 35.7% | 1.04 | 4.73 | 20.83 |
| 5 | 72.43 / 7.48 | 79.92 / 7.3% | 25.47 / 11.19 | 5.73 / 5.75 / 2.85 | 28.93 / 36.2% | 1.16 | 5.28 | 22.49 |
| 6 | 76.55 / 8.23 | 84.78 / 6.1% | 26.79 / 11.87 | 6.02 / 6.02 / 2.97 | 31.11 / 36.7% | 1.27 | 5.73 | 24.11 |
| 7 | 80.34 / 8.89 | 89.23 / 5.3% | 28.11 / 12.45 | 6.31 / 6.31 / 3.10 | 32.95 / 36.9% | 1.38 | 6.16 | 25.41 |
| 8 | 83.83 / 9.47 | 93.30 / 4.6% | 29.30 / 12.97 | 6.58 / 6.58 / 3.22 | 34.66 / 37.1% | 1.50 | 6.57 | 26.59 |
| 9 | 87.05 / 9.99 | 97.04 / 4.0% | 30.37 / 13.44 | 6.82 / 6.82 / 3.32 | 36.27 / 37.4% | 1.63 | 6.93 | 27.71 |
| 10 | 90.12 / 10.44 | 100.56 / 3.6% | 31.37 / 13.88 | 7.04 / 7.04 / 3.42 | 37.81 / 37.6% | 1.77 | 7.21 | 28.83 |

| Period | Total D&A | Capex | Working-capital use | Content cash | Other investment | Cash tax | Net investment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.66 | 1.48 | 0.36 | 21.26 | 0.36 | 2.90 | 3.80 | 1.46 | 12.67 |
| 2 | 21.17 | 1.14 | 0.29 | 23.32 | 0.33 | 3.46 | 3.92 | 1.51 | 14.73 |
| 3 | 22.87 | 1.24 | 0.29 | 25.16 | 0.36 | 4.03 | 4.17 | 1.61 | 16.52 |
| 4 | 24.61 | 1.33 | 0.28 | 27.19 | 0.36 | 4.59 | 4.54 | 1.75 | 18.03 |
| 5 | 26.21 | 1.41 | 0.26 | 29.07 | 0.34 | 5.16 | 4.89 | 1.88 | 19.49 |
| 6 | 27.60 | 1.48 | 0.24 | 30.74 | 0.34 | 5.65 | 5.20 | 2.00 | 20.91 |
| 7 | 28.97 | 1.56 | 0.22 | 32.42 | 0.33 | 6.11 | 5.55 | 2.14 | 21.99 |
| 8 | 30.22 | 1.63 | 0.20 | 33.96 | 0.35 | 6.57 | 5.92 | 2.28 | 22.95 |
| 9 | 31.35 | 1.70 | 0.18 | 35.38 | 0.32 | 6.93 | 6.23 | 2.40 | 23.87 |
| 10 | 32.40 | 1.76 | 0.17 | 36.73 | 0.30 | 7.21 | 6.56 | 2.52 | 24.80 |

| Period | Operating cash / trade WC | Content / content payables | Net PP&E | Other operating assets / deferred tax asset | Lease assets / liabilities | Net operating assets | Debt / common equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.33 / −0.57 | 37.22 / 6.23 | 3.74 | 5.19 / 0.73 | 2.19 / 2.50 | 43.10 | 15.60 / 27.36 |
| 2 | 3.68 / −0.63 | 40.56 / 6.88 | 4.36 | 5.73 / 0.55 | 2.42 / 2.76 | 47.02 | 17.10 / 29.77 |
| 3 | 4.03 / −0.69 | 44.11 / 7.54 | 4.99 | 6.28 / 0.39 | 2.65 / 3.03 | 51.19 | 18.71 / 32.34 |
| 4 | 4.37 / −0.75 | 47.99 / 8.17 | 5.64 | 6.81 / 0.25 | 2.87 / 3.28 | 55.73 | 20.46 / 35.14 |
| 5 | 4.69 / −0.80 | 52.19 / 8.77 | 6.31 | 7.30 / 0.13 | 3.08 / 3.52 | 60.62 | 22.33 / 38.14 |
| 6 | 4.97 / −0.85 | 56.68 / 9.30 | 6.99 | 7.75 / 0.05 | 3.27 / 3.73 | 65.82 | 24.34 / 41.34 |
| 7 | 5.24 / −0.89 | 61.47 / 9.79 | 7.69 | 8.15 / 0.00 | 3.44 / 3.93 | 71.38 | 26.47 / 44.76 |
| 8 | 5.47 / −0.93 | 66.58 / 10.23 | 8.40 | 8.52 / 0.00 | 3.59 / 4.11 | 77.30 | 28.75 / 48.40 |
| 9 | 5.69 / −0.97 | 71.99 / 10.64 | 9.13 | 8.87 / 0.00 | 3.74 / 4.27 | 83.53 | 31.15 / 52.24 |
| 10 | 5.90 / −1.01 | 77.73 / 11.03 | 9.86 | 9.19 / 0.00 | 3.87 / 4.43 | 90.09 | 33.67 / 56.28 |

### B | Partner Distribution | $70.10 per share

Core subscriptions and ads follow A. Net partner revenue starts in period 2 and reaches **$4.176 billion** in period 10. Partners fund the programming supplied through this channel. Netflix incurs billing, integration, selling and support costs. The incremental business lifts consolidated period-10 margin to **38.57%**, with revenue growth of **3.97%**.

| Period | Subscription / ads / partner | Sales and growth | Content amort. / other cost of revenue | Sales expense / tech / G&A | EBIT and margin | Interest | Book tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 53.14 / 3.62 / 0.00 | 56.76 / 11.0% | 19.20 / 7.90 | 4.30 / 4.38 / 2.19 | 18.79 / 33.1% | 0.70 | 3.07 | 15.01 |
| 2 | 58.08 / 4.64 / 0.12 | 62.84 / 10.7% | 20.64 / 8.78 | 4.65 / 4.74 / 2.39 | 21.65 / 34.5% | 0.80 | 3.65 | 17.20 |
| 3 | 63.06 / 5.66 / 0.36 | 69.08 / 9.9% | 22.27 / 9.70 | 5.04 / 5.11 / 2.55 | 24.41 / 35.3% | 0.92 | 4.23 | 19.27 |
| 4 | 67.88 / 6.62 / 0.76 | 75.26 / 8.9% | 23.94 / 10.60 | 5.43 / 5.49 / 2.73 | 27.07 / 36.0% | 1.04 | 4.81 | 21.21 |
| 5 | 72.43 / 7.48 / 1.33 | 81.25 / 8.0% | 25.47 / 11.49 | 5.80 / 5.85 / 2.89 | 29.76 / 36.6% | 1.17 | 5.43 | 23.16 |
| 6 | 76.55 / 8.23 / 1.96 | 86.74 / 6.8% | 26.79 / 12.31 | 6.13 / 6.16 / 3.03 | 32.33 / 37.3% | 1.28 | 5.96 | 25.09 |
| 7 | 80.34 / 8.89 / 2.60 | 91.83 / 5.9% | 28.11 / 13.03 | 6.46 / 6.50 / 3.18 | 34.56 / 37.6% | 1.40 | 6.47 | 26.70 |
| 8 | 83.83 / 9.47 / 3.19 | 96.49 / 5.1% | 29.30 / 13.69 | 6.75 / 6.80 / 3.31 | 36.64 / 38.0% | 1.53 | 6.95 | 28.16 |
| 9 | 87.05 / 9.99 / 3.70 | 100.73 / 4.4% | 30.37 / 14.27 | 7.02 / 7.08 / 3.43 | 38.56 / 38.3% | 1.67 | 7.38 | 29.52 |
| 10 | 90.12 / 10.44 / 4.18 | 104.74 / 4.0% | 31.37 / 14.82 | 7.27 / 7.33 / 3.54 | 40.40 / 38.6% | 1.81 | 7.72 | 30.87 |

| Period | Total D&A | Capex | Working-capital use | Content cash | Other investment | Cash tax | Net investment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.66 | 1.48 | 0.36 | 21.26 | 0.36 | 2.90 | 3.80 | 1.46 | 12.67 |
| 2 | 21.17 | 1.15 | 0.30 | 23.32 | 0.34 | 3.47 | 3.94 | 1.52 | 14.77 |
| 3 | 22.88 | 1.25 | 0.32 | 25.16 | 0.38 | 4.07 | 4.23 | 1.63 | 16.67 |
| 4 | 24.64 | 1.36 | 0.33 | 27.23 | 0.39 | 4.67 | 4.68 | 1.80 | 18.33 |
| 5 | 26.25 | 1.47 | 0.33 | 29.16 | 0.40 | 5.31 | 5.11 | 1.96 | 20.01 |
| 6 | 27.65 | 1.56 | 0.31 | 30.88 | 0.39 | 5.88 | 5.49 | 2.11 | 21.71 |
| 7 | 29.05 | 1.67 | 0.29 | 32.61 | 0.39 | 6.42 | 5.91 | 2.27 | 23.06 |
| 8 | 30.31 | 1.76 | 0.27 | 34.21 | 0.40 | 6.95 | 6.33 | 2.43 | 24.27 |
| 9 | 31.46 | 1.85 | 0.24 | 35.69 | 0.37 | 7.38 | 6.69 | 2.57 | 25.40 |
| 10 | 32.53 | 1.93 | 0.23 | 37.10 | 0.35 | 7.72 | 7.08 | 2.72 | 26.51 |

| Period | Operating cash / trade WC | Content / content payables | Net PP&E | Other operating assets / deferred tax asset | Lease assets / liabilities | Net operating assets | Debt / common equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.33 / −0.57 | 37.22 / 6.23 | 3.74 | 5.19 / 0.73 | 2.19 / 2.50 | 43.10 | 15.60 / 27.36 |
| 2 | 3.69 / −0.62 | 40.56 / 6.88 | 4.36 | 5.74 / 0.55 | 2.42 / 2.76 | 47.04 | 17.11 / 29.79 |
| 3 | 4.05 / −0.67 | 44.11 / 7.54 | 4.99 | 6.31 / 0.39 | 2.65 / 3.03 | 51.27 | 18.74 / 32.39 |
| 4 | 4.42 / −0.70 | 48.03 / 8.17 | 5.66 | 6.88 / 0.25 | 2.87 / 3.28 | 55.95 | 20.54 / 35.27 |
| 5 | 4.77 / −0.72 | 52.32 / 8.77 | 6.34 | 7.42 / 0.13 | 3.08 / 3.52 | 61.06 | 22.50 / 38.41 |
| 6 | 5.09 / −0.73 | 56.94 / 9.30 | 7.04 | 7.92 / 0.05 | 3.27 / 3.73 | 66.55 | 24.61 / 41.79 |
| 7 | 5.39 / −0.74 | 61.93 / 9.79 | 7.76 | 8.39 / 0.00 | 3.44 / 3.93 | 72.45 | 26.89 / 45.42 |
| 8 | 5.66 / −0.74 | 67.29 / 10.23 | 8.51 | 8.81 / 0.00 | 3.59 / 4.11 | 78.78 | 29.32 / 49.32 |
| 9 | 5.91 / −0.75 | 73.02 / 10.64 | 9.27 | 9.20 / 0.00 | 3.74 / 4.27 | 85.47 | 31.89 / 53.43 |
| 10 | 6.15 / −0.76 | 79.13 / 11.03 | 10.05 | 9.57 / 0.00 | 3.87 / 4.43 | 92.55 | 34.62 / 57.79 |

### C | Content Fragmentation | $30.04 per share

Subscription growth falls as retention and pricing weaken. Ads and modest price realization keep total sales rising. Programming and local selling costs absorb more of each revenue dollar. Netflix remains solvent, with period-10 operating margin of **23.20%**, revenue growth of **2.56%** and EBIT interest coverage of **9.5×**.

| Period | Subscription / ads | Sales and growth | Content amort. / other cost of revenue | Sales expense / tech / G&A | EBIT and margin | Interest | Book tax | Net income to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 51.89 / 3.50 | 55.39 / 8.3% | 19.35 / 8.07 | 4.35 / 4.38 / 2.19 | 17.05 / 30.8% | 0.70 | 2.78 | 13.57 |
| 2 | 54.51 / 4.20 | 58.71 / 6.0% | 20.73 / 8.66 | 4.58 / 4.55 / 2.35 | 17.85 / 30.4% | 0.82 | 2.98 | 14.05 |
| 3 | 56.27 / 4.79 | 61.06 / 4.0% | 21.98 / 9.10 | 4.76 / 4.64 / 2.44 | 18.13 / 29.7% | 0.94 | 3.10 | 14.10 |
| 4 | 57.45 / 5.27 | 62.72 / 2.7% | 23.27 / 9.43 | 5.00 / 4.72 / 2.57 | 17.73 / 28.3% | 1.11 | 3.07 | 13.55 |
| 5 | 58.25 / 5.64 | 63.89 / 1.9% | 24.41 / 9.69 | 5.20 / 4.77 / 2.68 | 17.14 / 26.8% | 1.29 | 3.01 | 12.84 |
| 6 | 58.94 / 5.92 | 64.86 / 1.5% | 25.49 / 9.92 | 5.38 / 4.80 / 2.79 | 16.48 / 25.4% | 1.39 | 2.90 | 12.19 |
| 7 | 59.77 / 6.16 | 65.92 / 1.6% | 26.22 / 10.12 | 5.47 / 4.88 / 2.85 | 16.38 / 24.9% | 1.48 | 2.91 | 12.00 |
| 8 | 60.90 / 6.34 | 67.24 / 2.0% | 27.06 / 10.36 | 5.58 / 4.98 / 2.92 | 16.34 / 24.3% | 1.56 | 2.93 | 11.85 |
| 9 | 62.24 / 6.53 | 68.77 / 2.3% | 28.01 / 10.63 | 5.71 / 5.09 / 3.01 | 16.33 / 23.8% | 1.64 | 2.94 | 11.76 |
| 10 | 63.81 / 6.73 | 70.53 / 2.6% | 29.06 / 10.93 | 5.85 / 5.22 / 3.10 | 16.36 / 23.2% | 1.71 | 2.93 | 11.72 |

| Period | Total D&A | Capex | Working-capital use | Content cash | Other investment | Cash tax | Net investment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.80 | 1.43 | 0.46 | 21.43 | 0.24 | 2.61 | 3.76 | 1.45 | 11.26 |
| 2 | 21.23 | 1.04 | 0.26 | 23.63 | 0.11 | 2.80 | 3.81 | 1.47 | 11.70 |
| 3 | 22.52 | 1.07 | 0.22 | 25.28 | 0.04 | 2.94 | 4.09 | 1.57 | 11.59 |
| 4 | 23.83 | 1.08 | 0.17 | 26.50 | 0.00 | 2.93 | 3.92 | 1.51 | 11.13 |
| 5 | 24.99 | 1.08 | 0.15 | 27.52 | −0.02 | 2.89 | 3.74 | 1.44 | 10.54 |
| 6 | 26.10 | 1.07 | 0.14 | 28.47 | 0.00 | 2.82 | 3.58 | 1.38 | 9.99 |
| 7 | 26.85 | 1.08 | 0.11 | 28.99 | 0.04 | 2.86 | 3.37 | 1.30 | 9.92 |
| 8 | 27.71 | 1.09 | 0.13 | 29.62 | 0.11 | 2.93 | 3.25 | 1.25 | 9.86 |
| 9 | 28.68 | 1.11 | 0.14 | 30.34 | 0.13 | 2.94 | 3.05 | 1.17 | 9.88 |
| 10 | 29.75 | 1.13 | 0.16 | 31.16 | 0.15 | 2.93 | 2.85 | 1.10 | 9.97 |

| Period | Operating cash / trade WC | Content / content payables | Net PP&E | Other operating assets / deferred tax asset | Lease assets / liabilities | Net operating assets | Debt / common equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.25 / −0.39 | 37.09 / 6.08 | 3.70 | 5.06 / 0.73 | 2.13 / 2.44 | 43.06 | 15.58 / 27.34 |
| 2 | 3.45 / −0.32 | 40.35 / 6.44 | 4.25 | 5.36 / 0.55 | 2.26 / 2.59 | 46.87 | 17.05 / 29.68 |
| 3 | 3.58 / −0.24 | 43.91 / 6.70 | 4.78 | 5.58 / 0.39 | 2.35 / 2.69 | 50.96 | 18.62 / 32.20 |
| 4 | 3.68 / −0.17 | 47.32 / 6.88 | 5.29 | 5.73 / 0.25 | 2.42 / 2.76 | 54.88 | 20.13 / 34.61 |
| 5 | 3.75 / −0.09 | 50.57 / 7.01 | 5.78 | 5.84 / 0.13 | 2.46 / 2.81 | 58.62 | 21.56 / 36.91 |
| 6 | 3.81 / 0.00 | 53.65 / 7.11 | 6.24 | 5.93 / 0.05 | 2.50 / 2.86 | 62.20 | 22.94 / 39.11 |
| 7 | 3.87 / 0.05 | 56.53 / 7.23 | 6.69 | 6.02 / 0.00 | 2.54 / 2.90 | 65.57 | 24.24 / 41.19 |
| 8 | 3.95 / 0.10 | 59.24 / 7.38 | 7.14 | 6.14 / 0.00 | 2.59 / 2.96 | 68.82 | 25.49 / 43.19 |
| 9 | 4.04 / 0.15 | 61.74 / 7.54 | 7.58 | 6.28 / 0.00 | 2.65 / 3.03 | 71.87 | 26.66 / 45.06 |
| 10 | 4.14 / 0.21 | 64.03 / 7.74 | 8.02 | 6.44 / 0.00 | 2.72 / 3.11 | 74.72 | 27.76 / 46.82 |

### D | Financial Restructuring | $0.00 per share

The middle case assumes a funding shortfall and creditor-led recovery in period 5. It assigns **$1.50 billion** to cash available at resolution, **$1.50 billion** to other recoveries and **$7.00 billion** to the platform and transferable rights. Deducting **$2.50 billion** of priority claims and costs leaves **$7.50 billion** for funded debt. The **$14.337 billion** debt comparator is September filed par principal less the scheduled November maturity. The **negative $6.837 billion** residual discounts to an unfloored **−$1.04 per share**. Common recovery is **zero**. Cash belongs to the recovery pool in this outcome.

Those recoveries are judgments, with the funded debt comparator as the sourced starting point. Asset transferability and senior claims would determine the actual waterfall. Net content book value is a cost-based measure, and distressed buyers can reprice rights and contracts. Blockbuster’s court-led restructuring is evidence of the process, with limited comparability to Netflix’s subscriber base and rights. [Netflix Q3 Form 10-Q, Notes 5, 7 and 9](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm), [Blockbuster Q3 2010 Form 10-Q, liquidity and restructuring risks](https://www.sec.gov/Archives/edgar/data/1085734/000119312510258743/d10q.htm).

### Terminal and present-value bridge

Research’s historical funded-capital ROIC proxy was **19.3% in FY2023, 28.0% in FY2024 and 33.6% in FY2025**, using average funded capital and a 21% illustrative tax rate. New capital in A and B earns **14.00%** against **`r = 9.55%`**, below that history and close to Damodaran’s **14.27%** observed U.S. entertainment sector return. C earns **`r`** as required when the moat erodes. The sector figure is an average historical benchmark. The modeled `R` is a judgment about incremental capital after period 10. [Netflix FY2023 Form 10-K, balance sheets](https://www.sec.gov/Archives/edgar/data/1065280/000106528024000030/nflx-20231231.htm), [Netflix FY2025 Form 10-K, operating results and balance sheets](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm), [Damodaran, U.S. Margins and ROC, January 2026, Entertainment row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html).

| Metric | A | B | C |
|---|---:|---:|---:|
| Period-10 revenue growth | 3.63% | 3.97% | 2.56% |
| Terminal growth `g` | 3.00% | 3.00% | 2.00% |
| Return on new capital `R` | 14.00% | 14.00% | 9.55% |
| Share of period-11 NOPAT reinvested `g / R` | 21.43% | 21.43% | 20.94% |
| Period-11 revenue | 103.58 | 107.88 | 71.94 |
| Period-11 EBIT | 38.94 | 41.61 | 16.69 |
| Period-11 interest | 1.91 | 1.97 | 1.78 |
| Period-11 net income | 29.63 | 31.72 | 11.92 |
| Period-11 NOPAT | 31.16 | 33.29 | 13.35 |
| Period-11 net investment | 6.68 | 7.13 | 2.80 |
| Period-11 net borrowing | 2.57 | 2.74 | 1.08 |
| Period-11 owner cash flow | 25.52 | 27.33 | 10.20 |
| Terminal value at end of period 10 | 389.58 | 417.20 | 135.15 |
| PV of periods 1–10 | 116.51 | 120.23 | 67.37 |
| PV of terminal value | 156.49 | 167.58 | 54.29 |
| Excess assets | 2.95 | 2.95 | 2.95 |
| Unfloored value per share | **66.53** | **70.10** | **30.04** |
| Floored value per share | **66.53** | **70.10** | **30.04** |

The model grows period-10 revenue at `g`, uses period-10 operating and tax ratios, and charges interest on opening period-11 debt. It then applies the prescribed perpetuity to period-11 owner cash flow, including `L × net investment`. A separately rolled debt balance could grow at a different rate from revenue under that marginal borrowing rule. The no-new-borrowing sensitivity shows the value without that funding contribution.

## Material assumptions and evidence

All forecast inputs below are judgments except where marked sourced or derived. All external sources were retrieved November 30, 2026. The outcomes and odds from Weigh are unchanged. TF1 partnership economics, the Radford closing amount and November cash and shares remain unverified.

| Assumption | Outcomes | Value and evidence |
|---|---|---|
| Rate date and share basis | All | I used the newest premium visible when retrieved, as requested, even though Damodaran labels it the day after the local valuation date. Using his **November 1 premium of 4.41%** limits both dated inputs to November 30 and gives **`r = 9.34%`** and **$58.23 weighted value** on the same explicit forecasts. The fixed share count is research’s September-based dilution estimate. Actual November dilution and repurchases are unavailable. [Damodaran, Equity Risk Premiums, current and prior monthly figures](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Netflix Q3 Form 10-Q, cover and Note 10](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm) |
| Period 1 and Q4 bridge | A–C | Sourced Q4 guidance was **$13.442 billion revenue and $3.500 billion EBIT**, following Q3’s 34.6% margin. I take one-third of Q4 for December and eleven-twelfths of the modeled FY2027 run rate for January–November. FY2026 revenue starts from nine-month actuals plus Q4 guidance. FY2026 ads use management’s **$2.700 billion** outlook. Q4 ad revenue of **$0.850 billion** and the uniform monthly allocation are judgments. Q4 component inputs are **$5.20 billion content amortization, $5.10 billion cash content, $0.105 billion ordinary D&A, $1.15 billion selling, $1.06 billion technology and $0.62 billion G&A**. Other cost of revenue is the residual to EBIT guidance. Q4 content amortization and cash spending are consistent with an annual cash-to-amortization ratio near the guided **1.1×**. The 120 bp Q4 headcount impact is added back to normalized December EBIT and retained as **$0.0446 billion of estimated December after-tax cash**. $0.400 billion of December property capex is reserved for Radford, informed by management’s roughly $0.5 billion FCF-guidance reduction primarily for real estate. [Netflix Q3 shareholder letter, Q3 Results and Forecast and Cash Flow](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm), [Netflix, November 24 Radford announcement](https://about.netflix.com/en/news/netflix-purchases-radford-studio-center) |
| Cash and capital at the valuation date | A–C | September liquid assets of **$8.222953 billion** plus **$1.924204 billion** estimated October–November FCF, less **$1.000 billion** scheduled principal and **$3.200 billion** estimated repurchases, gives liquid assets of **$5.947157 billion**. Q4 implied FCF is **$2.497244 billion**, from $12.000 billion FY guidance less $9.502756 billion actual 9M FCF. The pre-date allocation uses two-thirds of Q4 FCF before the modeled December studio purchase and assigns the full November coupon to the elapsed period. Buybacks use two-thirds of Q3’s disclosed $4.8 billion. I assume November note settlement. A **$3.000 billion** minimum balance approximates one month of trailing cash operating costs. Restricted cash is excluded from the starting liquid assets, and the model assumes zero additional trapped unrestricted cash because a quantified restriction was unverified. [Netflix Q3 Form 10-Q, balance sheet and cash flows](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm), [Netflix Q3 letter, Cash Flow and Capital Structure](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm), [Netflix 2016 indenture, 4.375% note](https://www.sec.gov/Archives/edgar/data/1065280/000119312516749686/d277764dex41.htm) |
| Single segment and core growth | A–C | Subscriptions are projected from changes in paid-account volume and blended realized subscription yield, applied multiplicatively to the FY2026 subscription base of **$48.425871 billion**. Current average paid accounts are undisclosed, so the model uses growth indices. For **A/B**, period 1–10 volume growth inputs are **5.5, 5.0, 4.6, 4.1, 3.4, 2.8, 2.3, 1.9, 1.6, 1.4%**, yield growth **4.5, 4.1, 3.8, 3.4, 3.2, 2.8, 2.6, 2.4, 2.2, 2.1%**, and ad growth **35, 28, 22, 17, 13, 10, 8, 6.5, 5.5, 4.5%**. India’s local slate and distribution, the staggered Sony rights rollout and new ad markets sustain early growth. Later rates fade as adoption and fill mature. For **C**, the corresponding inputs are **3.5, 2.2, 1.0, 0.1, −0.5, −0.6, −0.4, 0, 0.3, 0.5%** for volume, **3.8, 2.8, 2.2, 2.0, 1.9, 1.8, 1.8, 1.9, 1.9, 2.0%** for yield, and **30, 20, 14, 10, 7, 5, 4, 3, 3, 3%** for ads. Rival bundles and rights competition bite through periods 3–7, then modest volume and inflation-like yield increases restore low growth. [Netflix FY2025 Form 10-K, Notes 2 and 13](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm), [Netflix Q3 shareholder letter, Our Focus](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm), [Netflix and Sony, Pay-1 rollout](https://about.netflix.com/en/news/netflix-and-sony-pictures-entertainment-enter-new-global-pay-1-deal), [Skydance Q3 2026 letter, Direct-to-Consumer](https://www.sec.gov/Archives/edgar/data/2041610/000204161026000062/ex99_q326.htm) |
| Core gross margin and operating expenses | A–C | FY2025 cost ratios for content amortization, other cost of revenue, sales, technology and G&A were approximately **36.3%, 15.2%, 7.3%, 7.5%, 4.2%**, respectively. Forecast anchor ratios in that order, as percentages of core sales, are **A/B** period 1 FY27 run rate **33.4 / 13.9 / 7.5 / 7.7 / 3.9**, period 3 **32.4 / 14.0 / 7.3 / 7.4 / 3.7**, period 6 **31.6 / 14.0 / 7.1 / 7.1 / 3.5**, and period 10 **31.2 / 13.8 / 7.0 / 7.0 / 3.4**. **C** uses **34.6 / 14.6 / 7.8 / 7.9 / 4.0**, **36.0 / 14.9 / 7.8 / 7.6 / 4.0**, **39.3 / 15.3 / 8.3 / 7.4 / 4.3**, and **41.2 / 15.5 / 8.3 / 7.4 / 4.4**. Intermediate years interpolate between anchors. A/B leverage globally reusable titles and shared technology, with ad investment and live rights limiting early savings. C absorbs more expensive rights, localized programming and marketing as revenue slows. Netflix disclosed headcount actions, with recurring savings unavailable. Each expense line includes its associated SBC, and the model makes no SBC add-back. [Netflix FY2025 Form 10-K, Item 7 and Note 13](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm), [Netflix Q3 Form 10-Q, segment cost schedule](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm), [Netflix Q3 letter, Q4 headcount effect and programming strategy](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm) |
| Partner distribution | B | Period 1–10 paid-equivalent relationships in millions are **0, 4, 10, 18, 29, 40, 50, 59, 66, 72**, at annual revenue retained per relationship of **$0, $30, $36, $42, $46, $49, $52, $54, $56, $58**. Retained revenue is net of partner payments and modeled substitution. On that net revenue, **22.5%** goes to direct operating costs, **5.5%** sales, **7.0%** technology and **3.0%** G&A. Incremental capex is **4%**, D&A **3%**, and closing trade working capital **6%**. These are judgments for a multiterritory rollout. TF1 validates partner engagement and advertising benefits. Roku and Amazon validate partner billing and distribution. Roku’s disclosed **40.9% subscriptions gross margin** is on its reported revenue and covers a different mix. The Netflix model’s **62% operating contribution on retained fees** is on a narrower denominator. Netflix’s net fee, take rate and incremental costs remain private. [TF1 9M 2026 results, pp. 1 and 3](https://groupe-tf1.fr/sites/default/files/communiques/TF1%209M%202026%20results%20-%20Press%20release.pdf), [Roku Q3 2026 shareholder letter, Subscriptions](https://www.sec.gov/Archives/edgar/data/1428439/000162828026068877/a04fy2026q3exhibit991.htm), [Amazon, Prime Video add-on subscriptions](https://www.aboutamazon.com/news/entertainment/what-are-prime-video-channels) |
| Operating capital and reinvestment | A–C | The opening operating balance sheet after the elapsed Q4 estimate has **$3.000 billion cash, −$0.600 billion net trade working capital, $34.539 billion content assets, $5.608 billion content liabilities, $2.724 billion net PP&E, $4.671 billion other net operating assets and $0.900 billion modeled realizable deferred tax assets**. Lease assets and liabilities are **$1.969 billion** and **$2.252 billion**. Ordinary capex/D&A ratios at periods 1, 3, 6 and 10 are **A/B 1.85/0.82%, 1.80/0.88%, 1.75/0.95%, 1.75/1.02%** and **C 1.80/0.82%, 1.75/0.88%, 1.65/0.94%, 1.60/0.98%** of core sales, before the December stub and its studio purchase. Filed trailing ratios were **1.88% and 0.79%**. Trade working-capital balances are **−1.0%** of core sales in A/B and move from **−0.7% to +0.3%** in C as prepayments increase and subscriber funding weakens. Operating cash and other net operating assets scale at **5.8679% and 9.1359%** of total sales. Content payables and lease assets and liabilities scale at **10.9692%, 3.8514% and 4.4053%** of core sales. These ratios retain the opening capital footprint. Content cash/amortization starts at **1.12×** for the FY27 portion and reaches **1.13× A/B and 1.15× C** by period 3. From period 4 the ratios converge to **1.171× A, 1.183× B and 1.072× C**, derived by reconciling the continuing reinvestment formula to all other period-10 capital ratios. C still spends **44.2% of sales** on content cash in period 10, versus **36.5% A and 35.4% B**. The lower C cash-to-amortization ratio reflects slower investment growth against a higher amortization burden. Future acquisitions are modeled at zero beyond the identified studio outlay. [Netflix FY2025 Form 10-K, cash-flow statement and Note 5](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm), [Netflix Q3 Form 10-Q, balance sheet, cash flows and Material Cash Requirements](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm) |
| Liability and financing treatment | A–C | Content liabilities, trade payables, deferred revenue, operating leases, tax liabilities and ordinary accruals are operating. Netflix’s disclosed multiemployer pension contributions are operating expense. A separate funded pension debt amount was unverified. Interest-bearing notes and net interest-rate swaps are financing, with the financing swap carried at **$0.144035 billion**. Content and lease commitments are served in operating cash flows. `L` uses **$15.132394 billion** carrying debt divided by debt plus **$29.286253 billion** book equity plus the net financing swap less **$5.222953 billion** of September excess liquidity. The valuation-date debt estimate is **$14.132394 billion**. Interest on opening debt assumes refinancing at maturity. A/B use **4.95%, 5.15%, 5.35%, 5.55%, then 5.68%**. C uses **4.95%, 5.26%, 5.50%, 5.95%, then 6.43%**. The starting rate approximates recent interest run rate. The mature A/B rate adds Netflix’s sourced **75 bp** July issue spread to the latest Treasury rate. C adds a judgmental **150 bp** spread to Treasury. The staggered maturities, undrawn revolver and projected interest coverage support applying `L` as the financing share in C as well as A/B. No revolver draw or new equity issuance is assumed. Excess-cash income, the Warner termination fee and nonrecurring financing charges are excluded from forecast income. Distributions and any owner contributions keep funded equity and cash consistent at the fixed share count. [Netflix Q3 Form 10-Q, balance sheet, Notes 7–8 and Material Cash Requirements](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm), [Netflix July 20 note term sheet, yield and issue spread](https://www.sec.gov/Archives/edgar/data/1065280/000119312526309014/d159566dfwp.htm), [Netflix FY2025 Form 10-K, Note 12, pension plans](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm) |
| Normalized book tax and cash tax | A–C | FY2023–25 GAAP effective rates were about **12.9%, 12.6% and 13.7%**. Cash taxes divided by pretax income were about **18.6%, 16.5% and 17.5%**, with timing effects. The 9M 2026 GAAP rate was **17.3%** and the U.S. federal statutory rate is **21%**. Normalized book tax rises through **17.0, 17.5, 18.0, 18.5, 19.0, 19.2, 19.5, 19.8, 20.0 and 20.0%**. A **$0.900 billion** net cash shield is modeled from deferred deductions and realizable credits, released in periods 1–7 at **$0.17, $0.18, $0.16, $0.14, $0.12, $0.08 and $0.05 billion**. FY2025 net deferred tax assets were **$1.955 billion** after valuation allowances, including **$0.969 billion** gross related to capitalized research for tax purposes. Netflix disclosed a **$0.618 billion** valuation allowance, principally on certain credits and state losses. The model gives no separate value to those face amounts or to surplus NOL capacity. Exact post-September realizability and payout timing remain estimates. [Netflix FY2025 Form 10-K, Note 11, tax reconciliation, deferred tax and carryforwards](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm), [Netflix Q3 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm) |
| Continuation and sensitivity conventions | A–C | **A/B `g = 3.00%`** allows nominal pricing and modest global volume growth. **C `g = 2.00%`** allows inflation-like growth after fragmentation. Both are below the combination of the Fed’s longer-run real GDP and inflation projections. The period-10 growth gaps to terminal are **0.63, 0.97 and 0.56 percentage points**. Period-11 capex and D&A retain mature ratios, and working capital grows with sales. The pre-fade sensitivity holds period-3 consolidated operating costs, capex, D&A and trade-working-capital ratios through maturity, with the terminal investment formula reapplied. The borrowing sensitivity refinances opening debt at its modeled rates and sets incremental borrowing to zero in all periods, including terminal. Rate shocks keep explicit cash flows fixed. C’s `R` follows the shocked discount rate. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1, longer-run medians](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | **37.60%** | Content amortization at 31.2% of sales and shared sales, technology and overhead costs. Cash content remains 36.5% of sales. | Global reuse of programming and shared infrastructure in the core segment | **14.00%** | U.S. entertainment sector ROC **14.27%**, with Netflix’s historical book ROIC higher. [Damodaran, January 2026, Entertainment row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html) |
| B | **38.57%** | A’s core economics plus $4.176 billion of retained partner fees and related operating costs | Same global reuse moat in the dominant core segment | **14.00%** | Same entertainment benchmark. Partner distribution receives no separate increase in `R`. [Damodaran, January 2026, Entertainment row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html) |
| C | **23.20%** | Content amortization at 41.2% of sales, relatively high local selling costs, and room to slow new investment as growth settles | None carrying company-wide excess returns | **9.55%** | None. `R = r`. |

## Sensitivities

Values are floored USD per diluted share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 79.02 | 57.37 | 61.67 | 63.12 |
| B | 83.44 | 60.32 | 64.94 | 65.39 |
| C | 33.87 | 27.02 | 27.87 | 36.06 |
| D | 0.00 | 0.00 | 0.00 | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Global Scale | 0.65 | **$66.53** |
| B | Partner Distribution | 0.08 | **$70.10** |
| C | Content Fragmentation | 0.25 | **$30.04** |
| D | Financial Restructuring | 0.02 | **$0.00** |
| | **Probability-weighted model value** | **1.00** | **$56.36** |