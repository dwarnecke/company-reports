**Constants — November 30, 2026 | \(r=0.0934=0.0493+0.0441\) | 10-year Treasury par yield 4.93% on November 30, 2026 | Damodaran trailing-12-month adjusted-payout U.S. premium 4.41% on November 1, 2026 | 2.446310266 billion diluted JNJ shares | $11.113831 billion excess assets | \(L=44.651/123.852=36.0519006556\%\) | USD billions except per-share values, share counts and rates.** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 adjusted-payout figure](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Johnson & Johnson, Q3 2026 Form 10-Q, cover, balance sheets and Note 8](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)

## Outcome schedules and values

The probability-weighted value is **$121.84 per share**. The going-concern values range from **$87.83 to $139.46**. Each period ends November 30, from 2027 through 2036. The schedules show normalized income and owner cash flow, with SBC expensed. The same separately forecast legacy payments and DePuy shareholder consideration apply to A–D. All model figures are derived from the assumptions below. Published inputs are identified as sourced, and forecast inputs are judgments. External sources were retrieved November 30, 2026. The PowerShell model prints the full product, expense, cash-flow and balance-sheet schedules and verifies every annual operating balance sheet. [03-model-owner-cash.ps1](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261130T210929Z-9a0f/workings/03-model-owner-cash.ps1)

**Schedule conventions.** Interest and tax are expenses. Capex, working-capital investment and other reinvestment are cash uses. Other reinvestment includes the named deal cash in period 1. Owner cash flow equals net income to common plus D&A less those three uses plus net borrowing. The balance sheets show operating capital. Operating cash is included in net operating working capital. Other net operating assets are $1.704 billion after the DePuy transfer in every case. Amounts in tables are rounded for display.

### A — Protected Renewal

**$139.46 per share**, before and after the equity floor. Marketed drug growth carries the handoff, DARZALEX erosion is staggered, and CARTO retains recurring instrument economics. The firm-wide margin briefly narrows as the mix shifts away from protected legacy drugs, then reaches 31.09%.

| P | Innovative Medicine | MedTech | Sales | EBIT | Interest | Tax | NI to common | D&A | Capex | WC use | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 70.37 | 31.99 | 102.36 | 28.63 | 1.16 | 4.89 | 22.58 | 8.29 | 5.78 | 0.22 | 8.85 | 2.37 | 18.38 |
| 2 | 77.08 | 27.96 | 105.03 | 31.64 | 1.27 | 5.47 | 24.90 | 8.25 | 5.83 | 0.31 | 3.99 | 0.68 | 23.70 |
| 3 | 83.01 | 29.43 | 112.44 | 34.87 | 1.35 | 6.13 | 27.38 | 8.55 | 6.30 | 0.30 | 4.83 | 1.04 | 25.53 |
| 4 | 87.04 | 30.96 | 118.00 | 36.45 | 1.46 | 6.47 | 28.51 | 8.77 | 6.59 | 0.20 | 5.49 | 1.27 | 26.27 |
| 5 | 88.81 | 32.47 | 121.28 | 36.99 | 1.57 | 6.55 | 28.86 | 8.80 | 6.76 | 0.14 | 6.06 | 1.50 | 26.20 |
| 6 | 90.06 | 34.02 | 124.08 | 37.80 | 1.70 | 6.68 | 29.43 | 8.79 | 6.90 | 0.13 | 6.64 | 1.76 | 26.31 |
| 7 | 91.15 | 35.28 | 126.42 | 38.71 | 1.84 | 6.82 | 30.05 | 8.74 | 7.01 | 0.12 | 7.21 | 2.02 | 26.47 |
| 8 | 93.01 | 36.58 | 129.59 | 39.96 | 1.99 | 7.02 | 30.94 | 8.74 | 7.16 | 0.15 | 7.84 | 2.31 | 26.84 |
| 9 | 95.03 | 37.81 | 132.84 | 41.23 | 2.17 | 7.23 | 31.84 | 8.73 | 7.32 | 0.15 | 8.50 | 2.61 | 27.21 |
| 10 | 97.43 | 39.04 | 136.47 | 42.43 | 2.36 | 7.41 | 32.66 | 8.73 | 7.51 | 0.17 | 9.21 | 2.94 | 27.45 |

| P | Operating cash | Net operating WC | PP&E | Intangibles and goodwill | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.84 | 2.42 | 24.98 | 93.76 | 122.86 | 44.32 | 78.55 |
| 2 | 5.25 | 2.73 | 27.35 | 92.97 | 124.75 | 45.00 | 79.75 |
| 3 | 5.62 | 3.04 | 29.93 | 92.97 | 127.64 | 46.04 | 81.60 |
| 4 | 5.90 | 3.24 | 32.63 | 93.59 | 131.16 | 47.31 | 83.85 |
| 5 | 6.06 | 3.38 | 35.39 | 94.85 | 135.32 | 48.81 | 86.51 |
| 6 | 6.20 | 3.51 | 38.19 | 96.79 | 140.19 | 50.56 | 89.63 |
| 7 | 6.32 | 3.63 | 41.02 | 99.43 | 145.78 | 52.58 | 93.20 |
| 8 | 6.48 | 3.78 | 43.91 | 102.81 | 152.20 | 54.89 | 97.30 |
| 9 | 6.64 | 3.93 | 46.85 | 106.96 | 159.45 | 57.51 | 101.94 |
| 10 | 6.82 | 4.09 | 49.85 | 111.94 | 167.60 | 60.44 | 107.15 |

### B — Device Displacement

**$128.30 per share**, before and after the floor. The drug handoff follows A. Rival ablation workflows reduce recurring catheter sales and leave device selling and service costs spread across fewer procedures. The larger pharmaceutical share of consolidated sales cushions the group margin.

| P | Innovative Medicine | MedTech | Sales | EBIT | Interest | Tax | NI to common | D&A | Capex | WC use | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 70.37 | 31.77 | 102.15 | 28.17 | 1.20 | 4.80 | 22.17 | 8.27 | 5.77 | 0.31 | 8.85 | 2.40 | 17.91 |
| 2 | 77.08 | 27.17 | 104.25 | 30.50 | 1.31 | 5.25 | 23.93 | 8.13 | 5.68 | 0.36 | 4.01 | 0.69 | 22.70 |
| 3 | 83.01 | 27.88 | 110.89 | 33.11 | 1.40 | 5.80 | 25.91 | 8.32 | 5.99 | 0.35 | 4.88 | 1.05 | 24.05 |
| 4 | 87.04 | 28.76 | 115.81 | 34.10 | 1.51 | 6.03 | 26.56 | 8.49 | 6.20 | 0.21 | 5.58 | 1.27 | 24.32 |
| 5 | 88.81 | 29.79 | 118.60 | 34.45 | 1.62 | 6.07 | 26.76 | 8.49 | 6.30 | 0.15 | 6.22 | 1.51 | 24.08 |
| 6 | 90.06 | 30.96 | 121.02 | 35.18 | 1.75 | 6.18 | 27.25 | 8.45 | 6.38 | 0.14 | 6.85 | 1.77 | 24.10 |
| 7 | 91.15 | 31.95 | 123.10 | 36.09 | 1.89 | 6.33 | 27.87 | 8.39 | 6.44 | 0.13 | 7.49 | 2.05 | 24.24 |
| 8 | 93.01 | 33.04 | 126.05 | 37.36 | 2.05 | 6.53 | 28.78 | 8.37 | 6.54 | 0.16 | 8.20 | 2.35 | 24.60 |
| 9 | 95.03 | 34.09 | 129.12 | 38.61 | 2.23 | 6.73 | 29.65 | 8.36 | 6.64 | 0.17 | 8.95 | 2.67 | 24.92 |
| 10 | 97.43 | 35.17 | 132.60 | 39.89 | 2.42 | 6.93 | 30.54 | 8.35 | 6.76 | 0.19 | 9.75 | 3.01 | 25.20 |

| P | Operating cash | Net operating WC | PP&E | Intangibles and goodwill | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.83 | 2.51 | 24.98 | 93.76 | 122.95 | 44.35 | 78.60 |
| 2 | 5.21 | 2.87 | 27.22 | 93.08 | 124.88 | 45.04 | 79.83 |
| 3 | 5.54 | 3.22 | 29.55 | 93.31 | 127.77 | 46.09 | 81.69 |
| 4 | 5.79 | 3.42 | 31.93 | 94.22 | 131.28 | 47.35 | 83.93 |
| 5 | 5.93 | 3.57 | 34.32 | 95.87 | 135.47 | 48.86 | 86.61 |
| 6 | 6.05 | 3.72 | 36.71 | 98.26 | 140.39 | 50.64 | 89.75 |
| 7 | 6.15 | 3.85 | 39.08 | 101.43 | 146.06 | 52.68 | 93.38 |
| 8 | 6.30 | 4.02 | 41.46 | 105.42 | 152.59 | 55.04 | 97.56 |
| 9 | 6.46 | 4.19 | 43.84 | 110.27 | 160.00 | 57.70 | 102.29 |
| 10 | 6.63 | 4.38 | 46.22 | 116.03 | 168.34 | 60.71 | 107.63 |

### C — Drug Displacement

**$97.12 per share**, before and after the floor. Branded drug substitution arrives before replacement contribution catches up. CARTO continues to support retained MedTech. Growth and margin recover as the lost drug sales become a smaller part of the comparison and operating costs adjust.

| P | Innovative Medicine | MedTech | Sales | EBIT | Interest | Tax | NI to common | D&A | Capex | WC use | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 68.96 | 31.99 | 100.95 | 27.00 | 1.24 | 4.58 | 21.17 | 8.18 | 5.71 | 0.28 | 8.81 | 2.39 | 16.94 |
| 2 | 73.39 | 27.96 | 101.35 | 28.10 | 1.35 | 4.81 | 21.93 | 7.85 | 5.57 | 0.41 | 3.60 | 0.62 | 20.82 |
| 3 | 75.94 | 29.43 | 105.37 | 28.46 | 1.44 | 4.94 | 22.07 | 7.80 | 5.80 | 0.38 | 4.00 | 0.86 | 20.55 |
| 4 | 74.18 | 30.96 | 105.14 | 26.19 | 1.54 | 4.56 | 20.08 | 7.60 | 5.74 | 0.07 | 4.24 | 0.88 | 18.52 |
| 5 | 72.07 | 32.47 | 104.55 | 24.63 | 1.64 | 4.25 | 18.73 | 7.38 | 5.66 | 0.06 | 4.45 | 1.01 | 16.95 |
| 6 | 70.81 | 34.02 | 104.83 | 24.51 | 1.75 | 4.21 | 18.55 | 7.22 | 5.63 | 0.08 | 4.70 | 1.15 | 16.50 |
| 7 | 70.49 | 35.28 | 105.76 | 25.24 | 1.87 | 4.32 | 19.05 | 7.10 | 5.64 | 0.11 | 4.99 | 1.31 | 16.73 |
| 8 | 71.23 | 36.58 | 107.80 | 26.38 | 2.00 | 4.51 | 19.87 | 7.05 | 5.70 | 0.15 | 5.33 | 1.49 | 17.24 |
| 9 | 72.38 | 37.81 | 110.19 | 27.62 | 2.14 | 4.71 | 20.76 | 7.02 | 5.78 | 0.16 | 5.70 | 1.66 | 17.81 |
| 10 | 74.01 | 39.04 | 113.06 | 28.68 | 2.29 | 4.88 | 21.51 | 7.01 | 5.88 | 0.18 | 6.10 | 1.86 | 18.21 |

| P | Operating cash | Net operating WC | PP&E | Intangibles and goodwill | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.77 | 2.48 | 24.95 | 93.78 | 122.92 | 44.34 | 78.58 |
| 2 | 5.07 | 2.89 | 27.18 | 92.87 | 124.64 | 44.96 | 79.68 |
| 3 | 5.27 | 3.27 | 29.50 | 92.55 | 127.02 | 45.82 | 81.21 |
| 4 | 5.26 | 3.33 | 31.77 | 92.66 | 129.46 | 46.70 | 82.77 |
| 5 | 5.23 | 3.39 | 33.98 | 93.18 | 132.25 | 47.70 | 84.55 |
| 6 | 5.24 | 3.47 | 36.15 | 94.12 | 135.45 | 48.86 | 86.60 |
| 7 | 5.29 | 3.58 | 38.30 | 95.50 | 139.08 | 50.16 | 88.91 |
| 8 | 5.39 | 3.73 | 40.44 | 97.33 | 143.20 | 51.65 | 91.55 |
| 9 | 5.51 | 3.89 | 42.58 | 99.64 | 147.81 | 53.31 | 94.50 |
| 10 | 5.65 | 4.07 | 44.73 | 102.47 | 152.97 | 55.17 | 97.80 |

### D — Dual Displacement

**$87.83 per share**, before and after the floor. Both competitive shifts occur. Cash generation and ordinary refinancing support continued operations. The margin bottoms in period 6 before manufacturing and selling costs adjust and the remaining franchises grow.

| P | Innovative Medicine | MedTech | Sales | EBIT | Interest | Tax | NI to common | D&A | Capex | WC use | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 68.96 | 31.77 | 100.73 | 26.54 | 1.28 | 4.50 | 20.76 | 8.16 | 5.70 | 0.37 | 8.80 | 2.42 | 16.47 |
| 2 | 73.39 | 27.17 | 100.56 | 26.96 | 1.40 | 4.60 | 20.95 | 7.74 | 5.38 | 0.45 | 3.47 | 0.56 | 19.96 |
| 3 | 75.94 | 27.88 | 103.83 | 26.70 | 1.50 | 4.61 | 20.59 | 7.58 | 5.40 | 0.41 | 3.74 | 0.71 | 19.34 |
| 4 | 74.18 | 28.76 | 102.94 | 23.84 | 1.60 | 4.12 | 18.13 | 7.34 | 5.29 | 0.06 | 3.96 | 0.71 | 16.87 |
| 5 | 72.07 | 29.79 | 101.86 | 22.09 | 1.70 | 3.77 | 16.62 | 7.09 | 5.18 | 0.05 | 4.16 | 0.83 | 15.15 |
| 6 | 70.81 | 30.96 | 101.77 | 21.89 | 1.81 | 3.71 | 16.36 | 6.91 | 5.12 | 0.08 | 4.41 | 0.97 | 14.64 |
| 7 | 70.49 | 31.95 | 102.44 | 22.63 | 1.93 | 3.83 | 16.87 | 6.78 | 5.09 | 0.11 | 4.68 | 1.12 | 14.88 |
| 8 | 71.23 | 33.04 | 104.26 | 23.79 | 2.05 | 4.02 | 17.71 | 6.72 | 5.12 | 0.16 | 5.02 | 1.29 | 15.42 |
| 9 | 72.38 | 34.09 | 106.47 | 24.99 | 2.19 | 4.22 | 18.58 | 6.68 | 5.17 | 0.17 | 5.38 | 1.46 | 15.99 |
| 10 | 74.01 | 35.17 | 109.18 | 26.14 | 2.34 | 4.40 | 19.40 | 6.66 | 5.24 | 0.20 | 5.79 | 1.65 | 16.48 |

| P | Operating cash | Net operating WC | PP&E | Intangibles and goodwill | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.76 | 2.57 | 24.95 | 93.78 | 123.00 | 44.37 | 78.63 |
| 2 | 5.03 | 3.02 | 27.01 | 92.83 | 124.56 | 44.93 | 79.63 |
| 3 | 5.19 | 3.43 | 28.98 | 92.41 | 126.52 | 45.64 | 80.89 |
| 4 | 5.15 | 3.49 | 30.88 | 92.43 | 128.50 | 46.35 | 82.15 |
| 5 | 5.09 | 3.54 | 32.70 | 92.86 | 130.80 | 47.18 | 83.62 |
| 6 | 5.09 | 3.62 | 34.46 | 93.72 | 133.50 | 48.15 | 85.35 |
| 7 | 5.12 | 3.73 | 36.17 | 95.01 | 136.61 | 49.28 | 87.34 |
| 8 | 5.21 | 3.89 | 37.85 | 96.75 | 140.20 | 50.57 | 89.63 |
| 9 | 5.32 | 4.06 | 39.51 | 98.97 | 144.25 | 52.03 | 92.22 |
| 10 | 5.46 | 4.26 | 41.15 | 101.70 | 148.81 | 53.67 | 95.14 |

### E — Parent Restructuring

**$0.00 per share**, before and after flooring. The middle case conditional on a parent restructuring assumes enforceable claims and financing costs consume the residual value available to common. Public information supplies neither a parent restructuring plan nor a claims waterfall, so the zero is a recovery judgment. The filed balance sheet and credit access describe the starting position. The prior LTL proceeding concerned a subsidiary. [Johnson & Johnson, Q3 2026 Form 10-Q, Notes 4 and 11 and Liquidity](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [Third Circuit, In re LTL Management, financial distress and funding agreement](https://www2.ca3.uscourts.gov/opinarch/222003p.pdf)

### Terminal cash flow and equity bridge

The model charges interest on opening debt, including in period 11. It takes period-11 net investment as \(g/R\) times NOPAT, finances \(L\) of that investment with debt, and capitalizes the resulting owner cash flow at \(r-g\). Period-10 net investment of **$8.15 billion, $8.34 billion, $5.16 billion and $4.56 billion** across A–D is close to the period-11 requirement. That continuity depends on continuing external innovation spending as acquired assets amortize.

| ID | P10 sales growth | \(g\) | \(r\) | \(R\) | NOPAT reinvested \(g/R\) | P11 NOPAT | P11 NI | P11 net investment | P11 borrowing | P11 owner cash | Terminal value at P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2.74% | 2.50% | 9.34% | 10.75% | 23.26% | 35.45 | 33.43 | 8.24 | 2.97 | 28.16 | 411.63 |
| B | 2.69% | 2.40% | 9.34% | 9.34% | 25.70% | 33.29 | 31.21 | 8.55 | 3.08 | 25.74 | 370.92 |
| C | 2.60% | 2.25% | 9.34% | 10.25% | 21.95% | 23.90 | 21.97 | 5.25 | 1.89 | 18.62 | 262.55 |
| D | 2.55% | 2.00% | 9.34% | 9.34% | 21.41% | 21.73 | 19.76 | 4.65 | 1.68 | 16.79 | 228.72 |

| ID | PV of P1–P10 owner cash | PV of terminal | PV of DePuy equity | Excess assets | PV of legacy claims deducted | Unfloored equity | Unfloored per share | Floored per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 157.43 | 168.55 | 13.17 | 11.11 | 9.10 | 341.15 | $139.46 | $139.46 |
| B | 146.80 | 151.88 | 13.17 | 11.11 | 9.10 | 313.85 | $128.30 | $128.30 |
| C | 114.92 | 107.50 | 13.17 | 11.11 | 9.10 | 237.60 | $97.12 | $97.12 |
| D | 106.03 | 93.65 | 13.17 | 11.11 | 9.10 | 214.86 | $87.83 | $87.83 |
| E | — | — | — | — | — | 0.00 | $0.00 | $0.00 |

## Material assumptions and evidence

### Starting period, balance sheet and obligations

- **Period 1 calendar and sales, A–D.** FY2026 runs through January 3, 2027, and contains 53 weeks. Period 1 includes the final 34 days of its 98-day fourth quarter and 331 days of FY2027. The FY2026 reported guidance midpoint of **$101.200 billion**, less sourced nine-month sales of **$74.771 billion**, gives modeled Q4 sales of **$26.429 billion**, split **$17.340 billion Innovative Medicine and $9.089 billion MedTech**. The disclosed operational midpoint is $100.7 billion and uses a different currency basis. Q3 reported sales of $25.399 billion covered 13 weeks, so guided Q4 sales imply a lower weekly run rate despite higher quarterly revenue. I use uniform daily allocation within the Q4 stub because intra-quarter sales and cash are unavailable. FY2027 growth uses a 52-week comparable FY2026 base. Later November periods combine their overlapping fiscal-year days. The FY2027 DePuy portion is cut off at the assumed close. [Johnson & Johnson, FY2025 Form 10-K, Note 1, fiscal calendar](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [Johnson & Johnson, October 13 CEO and CFO remarks, sales guidance](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks), [Johnson & Johnson, Q3 2026 Form 10-Q, consolidated earnings and Note 9](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)
- **Q4 expense and cash stub, A–D.** Q4 gross margin, selling expense and R&D ratios are **74.0%, 19.0% and 18.5%** for Innovative Medicine and **57.2%, 33.6% and 8.4%** for MedTech. Corporate costs are **1.1% of sales plus $0.25 billion** of separation expense. The model produces **$7.170 billion EBIT** and **$5.678 billion normalized NI**, using a **2.4% annualized gross debt cost** and **17.5% tax**. Q4 D&A is **$2.14 billion**, including **$0.87 billion depreciation**. Capex, working-capital use and recurring external investment are **$1.90 billion, $0.20 billion and $0.80 billion**. Q3 expense included Firefly and Sail and Q3 MedTech included a tariff recovery. The Q4 estimate uses ordinary operating costs and charges acquisition cash separately. Management’s FY2026 adjusted EPS midpoint of $11.10 has different amortization and special-item treatment. [Johnson & Johnson, Q3 2026 Form 10-Q, cash flows, segment expenses and Notes 9–12](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [Johnson & Johnson, October 13 CFO remarks, Notable Items on the P&L](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks)
- **Cash through the valuation date, A–D.** Sourced September cash and current marketable securities were **$16.910 billion and $0.318 billion**. I reserve **$5.000 billion** for operations and assume no separately quantified trapped balance. Estimated owner cash generated during the first 64 days of Q4 adds **$3.212 billion**, less **$1.100 billion** of estimated routine repurchases. The declared **$1.34** dividend went to November 24 holders and is deducted at **$3.226 billion**, using October reported basic shares. This leaves **$11.114 billion** for a November 30 buyer. The bridge assumes flat funded debt before valuation and excludes unsettled deal cash, which enters period 1. The November cash and repurchase amounts could not be verified. Research’s diluted count remains fixed, including through the repurchase estimate. [Johnson & Johnson, Q3 2026 Form 10-Q, cover, balance sheets, cash flows and Liquidity](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [Johnson & Johnson, Q4 dividend announcement, record and payment dates](https://www.jnj.com/media-center/press-releases/johnson-johnson-announces-quarterly-dividend-for-fourth-quarter-2026)
- **Operating capital, liability classification and financing, A–D.** September invested capital is **$81.529 billion book equity + $44.651 billion funded debt − $12.228 billion excess liquid assets + $9.900 billion separately valued legacy obligations**. Operating leases and their right-of-use assets remain operating, with rent in operating costs. Finance leases are financing if material. The annual filing describes their commitments as insignificant. Pension assets, obligations and recurring benefit costs are operating, as are trade accruals, rebates, payroll, deferred taxes and other ordinary liabilities. Talc and opioid claims are separate non-interest-bearing obligations. I allocate **$4.900 billion** of that balance to current liabilities for the operating recast, using the filing’s approximately half-current talc reserve. Strategic investments, including the initial Sail equity interest, remain at book within operating assets. The model assigns no separate investment income or realization proceeds to those holdings. The November operating balance opens at **$2.549 billion net operating WC, $24.777 billion PP&E, $94.819 billion intangibles and goodwill, and $2.204 billion other net operating assets**, funded by **$44.651 billion debt and $79.697 billion operating equity**. Each year equity rolls by net earnings less theoretical owner payouts and any transferred net book equity. A negative payout would be an owner contribution at the same discount rate. [Johnson & Johnson, Q3 2026 Form 10-Q, balance sheets and Notes 4–6, 10 and 11](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [Johnson & Johnson, FY2025 Form 10-K, Note 1, Leases, and Notes 7–10](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm)
- **Debt costs and access, A–D.** Opening debt costs start at **2.70%, 2.80%, 2.90% and 3.00%** for A–D, then move linearly to **4.10%, 4.20%, 4.30% and 4.50%** in period 10. The Q4 stub uses the 2.4% rate above. The older fixed-rate book, current commercial paper at 3.76%, observed interest expense and the maturity ladder support a gradual reset. I assume existing maturities refinance. New debt equals **36.0519006556% of net investment**, including the period-1 deal uses. The filed $12.5 billion facility and access to commercial paper support incremental borrowing at that scale in the going concerns. The carve-out removes the allocated debt, with period-1 interest apportioned across the two businesses. [Johnson & Johnson, Q3 2026 Form 10-Q, Note 4 and Liquidity](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [Johnson & Johnson, FY2025 Form 10-K, Note 7, debt maturity schedule](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm)
- **Legacy cash and named deals, A–D.** The legacy schedule is **$4.40, $2.50, $2.10, $1.00, $0.70 and $0.40 billion** in periods 1–6. It includes ovarian payments of **$3.00, $1.25 and $1.25 billion** in periods 1–3, opioid payments totaling **$0.90 billion** and a **$4.70 billion** nominal allowance for other talc payments and defense. There is no separately modeled tax benefit. The filed ovarian terms cap the first payment and leave later timing conditional. The **$9.10 billion modeled PV** replaces the book reserve in the equity valuation. Period-1 named deal cash is **$5.50 billion**, comprising **$2.20 billion Ollin, $2.60 billion Sail exercise and $0.70 billion Firefly and other deal-related cash**. Ollin signing and the Sail option amount are sourced. Timing, exercise and the $0.70 billion residual are judgments. Management cited **$1.36 per share** of FY2027 adjusted EPS dilution from Firefly and Sail together. That informs the size of the cash allowance, with accounting expense and payment timing still uncertain. The earlier Sail payments and Firefly upfront payment had already occurred by September. The ordinary external investment allowance covers later milestones and development funding in aggregate. [Johnson & Johnson, July 27 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/200406/000020040626000155/jnj-20260727.htm), [Johnson & Johnson, Q3 2026 Form 10-Q, Notes 10–11 and Liquidity](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [Johnson & Johnson, Ollin announcement, Transaction and financial details](https://www.jnj.com/media-center/press-releases/johnson-johnson-to-acquire-ollin-biosciences-and-late-stage-bispecific-antibody-with-best-in-class-potential-in-ophthalmology), [Johnson & Johnson, October 13 CFO remarks, 2027 transaction impact](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks)
- **DePuy, A–D.** Assume a **June 30, 2027 pro rata spin** with no cash proceeds to J&J. Management disclosed that it was leaning toward a spin, while final terms remained open. Parent period-1 MedTech includes **$5.620 billion** of DePuy sales through closing. The assumed transfer is **$8.05 billion of operating capital** and **$2.70 billion of funded debt**. Operating capital comprises **$0.35 billion net WC, $2.20 billion PP&E, $5.00 billion intangibles and goodwill and $0.50 billion other net assets**. The standalone DCF assumes **59.0% gross margin, 36.7% selling expense and 7.3% R&D**, yielding **15.0% EBIT margin**. It uses **19% tax, 5.0% debt cost, 5.0% capex, 5.2% D&A, 2.3% other reinvestment, 3.0% net WC to sales and 2.25% perpetual growth**, with the same discount rate and debt share as J&J. J&J’s own MedTech expense ratios and Zimmer Biomet’s filed **13.3% FY2025 and 16.7% FY2024** operating margins bracket this standalone judgment. Standalone owner cash for periods 1–10 is **$0.43, $0.98, $1.01, $1.04, $1.07, $1.11, $1.14, $1.17, $1.20 and $1.23 billion**. Its PV is **$6.27 billion** and its period-10 terminal value is **$16.85 billion**, together worth **$13.17 billion today**. Final debt, standalone overhead and the distribution terms are unverified and can materially change the equity bridge. [Johnson & Johnson, October 13 CEO remarks, Orthopaedics](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks), [Johnson & Johnson, FY2025 Form 10-K, Note 17, MedTech expenses and assets](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [Zimmer Biomet, FY2025 Form 10-K, Item 7, Results of Operations](https://www.sec.gov/Archives/edgar/data/1136869/000119312526059853/zbh-20251231.htm), [GE HealthCare, FY2023 Form 10-K, Spin-Off and Item 7](https://www.sec.gov/Archives/edgar/data/1932393/000193239324000013/gehc-20231231.htm)

### Revenue drivers

The sourced nine-month amounts for DARZALEX, TREMFYA, STELARA, the growth-drug group, electrophysiology and Orthopaedics are **$12.410, $6.050, $2.112, $7.636, $4.509 and $7.146 billion**, respectively. The growth group is CARVYKTI, CAPLYTA, ERLEADA and SPRAVATO. Estimated Q4 amounts in the same order are **$4.45, $2.50, $0.60, $2.90, $1.57 and $2.45 billion**. Remaining medicine and devices are the residuals to the segment totals. These product estimates allocate the guided consolidated Q4 sales using the latest disclosed mix, individual trends and holiday-quarter timing. [Johnson & Johnson, Q3 2026 Form 10-Q, Part I Item 2, nine-month and third-quarter franchise sales tables](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)

The following are **52-week-equivalent annual sales growth judgments for FY2027–FY2036**, in percent and in chronological order. Product curves combine volume, mix and realized pricing because J&J does not provide a complete product-level net price and volume bridge.

| Driver | Outcomes | Annual growth inputs, FY2027–FY2036 |
|---|---|---|
| DARZALEX | A, B | 12, 8.5, 4.5, −5, −12, −9, −5.5, −3, −2, −1 |
| DARZALEX | C, D | 10, 5, −2.5, −25, −28, −19, −10, −5.5, −2.5, −1 |
| TREMFYA | A, B | 25, 18, 13, 8.5, 3, −4.5, −4.5, −2, −0.5, 1 |
| TREMFYA | C, D | 21, 14.5, 10.5, 6, 1, −9, −7.5, −3.5, −1.5, 0.5 |
| STELARA | A–D | −40, −31, −22, −14, −8, −4, −3, −2, −1.5, −1 |
| Growth-drug group | A, B | 17, 14.5, 12.5, 10.5, 8.5, 7.2, 6, 5, 4.2, 3.5 |
| Growth-drug group | C, D | 11, 9, 6.5, 5, 3.5, 3.5, 3.5, 3, 2.75, 2.5 |
| Other Innovative Medicine | A, B | 5, 6.2, 6.9, 6.8, 6.2, 5.3, 4.6, 4, 3.5, 3.1 |
| Other Innovative Medicine | C, D | 4, 4.4, 4.4, 3.9, 4, 3.9, 3.6, 3.3, 3, 2.8 |
| Electrophysiology | A, C | 6.5, 7, 6.5, 5.7, 5, 4.5, 4, 3.5, 3.1, 2.8 |
| Electrophysiology | B, D | 2.5, −2.5, −5.5, −4, −1.7, 0.2, 1.2, 1.8, 2, 2.1 |
| Other retained MedTech | A–D | 4.5, 5.1, 5.2, 5, 4.8, 4.4, 4, 3.7, 3.4, 3 |
| DePuy before and after spin | A–D | 3.6, 3.5, 3.4, 3.2, 3, 2.9, 2.8, 2.7, 2.6, 2.5 |

- **Medicine timing.** A and B assume existing combination labels, differentiated treatment delivery and growing marketed products sustain the transition. C and D assume greater therapeutic substitution before and around the licensed U.S. DARZALEX patent expiries in 2029. The peak declines then taper as the exposed base shrinks. TREMFYA slows around the projected 2031 U.S. composition patent expiry, with faster competitive erosion in C and D. STELARA declines in every outcome following observed biosimilar substitution. The growth-drug group slows as launch curves mature and ERLEADA faces a negotiated Medicare price in 2028. Other drug growth includes current launches such as ICOTYDE and RYBREVANT and the aggregate contribution from replacement spending. No individual clinical-stage asset needs to reach a contractual or management sales target for the model to work. [Johnson & Johnson, FY2025 Form 10-K, Item 1, Patents](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [Johnson & Johnson, Q3 2026 Form 10-Q, Innovative Medicine sales and operating results](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [FDA, TECVAYLI and DARZALEX combination approval](https://www.fda.gov/drugs/cancer-approvals/fda-approves-teclistamab-combination-daratumumab-hyaluronidase-fihj-relapsed-or-refractory-multiple), [Henlius, July 13 subcutaneous daratumumab study announcement](https://www.henlius.com/en/newsd/0/31458.html), [CMS, 2028 negotiated prices, Table 1, ERLEADA](https://www.cms.gov/files/document/fact-sheet-negotiated-prices-ipay-2028.pdf#page=3)
- **Device timing.** In A and C, new catheters and existing workflow support procedure growth at first, then mature. In B and D, contracts and workflow changes cause several years of lost recurring volume before the remaining business stabilizes. Other retained devices grow through Shockwave, Vision and procedure volume. Their shared curve initially improves as Surgery disruption eases, then slows as adoption matures. The curve assumes gradual OTTAVA deployment. Its first installation provides evidence of commercialization, with recurring attachment still unknown. Period 2 reported growth also absorbs the removal of the remaining parent DePuy sales. [Johnson & Johnson, Q3 2026 Form 10-Q, MedTech franchise commentary](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [Boston Scientific, Q3 2026 Form 10-Q, Item 2, Cardiology](https://www.sec.gov/Archives/edgar/data/885725/000088572526000070/bsx-20260930.htm), [Medtronic, September 30 Affera mapping announcement](https://news.medtronic.com/2026-09-30-Medtronic-announces-regulatory-milestones-for-newest-cardiac-mapping-and-ablation-software), [Johnson & Johnson, November 19 OTTAVA first commercial installation announcement](https://www.jnj.com/media-center/press-releases/johnson-johnson-announces-first-commercial-installation-of-the-ottava-robotic-surgical-system-at-memorial-hermann-health-system)

### Costs, reinvestment and tax

The annual segment ratios below are **percentage inputs for periods 1–10**, with the historic Q4 stub blended separately into period 1. They start from FY2025 segment gross margins of **74.10% and 56.95%**, with selling and R&D ratios taken from the same segment expense table. The company’s supply-chain optimization and Surgery restructuring support some operating leverage. The judgments retain the effects of reimbursement, rebates, royalties, device tenders and the cost of funding replacement products. [Johnson & Johnson, FY2025 Form 10-K, Note 17, segment income and expenses](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [Johnson & Johnson, Q3 2026 Form 10-Q, Note 12 and segment MD&A](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)

| Segment and outcomes | Cost measure | P1–P10 inputs |
|---|---|---|
| Innovative Medicine, A and B | Gross margin | 74.1, 74.4, 74.7, 74.4, 73.8, 73.7, 73.8, 74.0, 74.1, 74.2 |
| Innovative Medicine, A and B | Selling and administration | 18.8, 18.6, 18.4, 18.3, 18.3, 18.2, 18.2, 18.2, 18.1, 18.1 |
| Innovative Medicine, A and B | R&D | 18.5, 18.3, 18.2, 18.5, 18.5, 18.5, 18.4, 18.3, 18.2, 18.2 |
| Innovative Medicine, C and D | Gross margin | 72.8, 72.5, 71.6, 69.4, 68.2, 68.0, 68.1, 68.4, 68.8, 69.0 |
| Innovative Medicine, C and D | Selling and administration | 19.0, 19.0, 19.2, 19.5, 20.0, 20.0, 19.7, 19.5, 19.3, 19.2 |
| Innovative Medicine, C and D | R&D | 18.8, 19.0, 19.3, 19.8, 20.0, 20.0, 19.7, 19.3, 19.0, 18.8 |
| MedTech, A and C | Gross margin | 57.2, 57.7, 58.1, 58.6, 58.8, 58.9, 59.0, 59.1, 59.1, 59.1 |
| MedTech, A and C | Selling and administration | 33.7, 33.7, 33.5, 33.1, 32.7, 32.4, 32.2, 32.1, 32.0, 32.0 |
| MedTech, A and C | R&D | 8.8, 9.0, 9.2, 9.3, 9.4, 9.5, 9.5, 9.5, 9.5, 9.5 |
| MedTech, B and D | Gross margin | 56.5, 55.5, 54.7, 54.0, 53.9, 53.9, 54.1, 54.3, 54.5, 54.8 |
| MedTech, B and D | Selling and administration | 34.2, 34.9, 35.1, 35.1, 34.9, 34.6, 34.3, 34.0, 33.9, 33.7 |
| MedTech, B and D | R&D | 9.1, 9.4, 9.7, 9.7, 9.4, 9.2, 9.0, 8.9, 8.9, 8.9 |
| Corporate, A–D | Costs as % of consolidated sales | 1.20, 1.20, 1.15, 1.10, 1.07, 1.05, 1.03, 1.02, 1.01, 1.00 |

The corporate schedule includes additional separation costs of **$0.65 billion in period 1 and $0.20 billion in period 2**, plus the allocated FY2026 stub cost. The earlier-stage segment reconciliation implies FY2025 ordinary corporate costs of about 1% of sales. The first periods retain duplicate costs while DePuy transitions. SBC is modeled at **1.4% of sales** within operating expenses, consistent with reported FY2025 and trailing expense. The P1–P3 margin changes reflect the carve-out, drug launch mix and early device pressure. P4–P6 capture deeper branded erosion or catheter displacement as applicable, with R&D still funded and fixed costs slow to move. In P7–P10, unprofitable coverage and field spending ease, and the lagging businesses settle at lower gross margins. The retaining device cases preserve their instrument mix while funding a larger recurring R&D budget. [Johnson & Johnson, FY2025 Form 10-K, cash-flow statement and Note 17](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [Johnson & Johnson, Q3 2026 Form 10-Q, Notes 9 and 12](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)

| ID | Operating margin by period, P1–P10 |
|---|---|
| A | 27.97%, 30.12%, 31.01%, 30.89%, 30.49%, 30.47%, 30.62%, 30.83%, 31.04%, 31.09% |
| B | 27.58%, 29.25%, 29.86%, 29.45%, 29.05%, 29.07%, 29.32%, 29.64%, 29.90%, 30.08% |
| C | 26.74%, 27.72%, 27.01%, 24.91%, 23.56%, 23.38%, 23.87%, 24.47%, 25.06%, 25.37% |
| D | 26.34%, 26.81%, 25.72%, 23.16%, 21.69%, 21.50%, 22.09%, 22.81%, 23.47%, 23.94% |

**Reinvestment.** The ratios are percentages of sales with **P1 / P3 / P10** anchors. Period 2 and periods 4–9 use linear interpolation, with the period-1 stub and named transactions treated as above. Net operating WC is applied to the retained revenue base at the period end, with cash of **5%** and other current operating assets of **39%** of that base. Operating liabilities supply the offset. The change in WC accounts for **$0.35 billion** transferred to DePuy. PP&E depreciation is **3.3% of sales** apart from the stub. Aggregate D&A above that amount amortizes intangible assets. Cash external investment goes into the operating intangible and goodwill pool, an economic convention for this forecast. FY2025 and trailing capex were **$4.832 billion and $5.569 billion**, while D&A was **$7.503 billion and $8.091 billion**. The filed amortization schedule supports a decline in legacy amortization. The maintained external allowance is higher than the latest trailing rate by period 10 in A and B and below the acquisition-heavy FY2024–FY2025 levels. It funds the next round of replacement assets as the group compounds. B needs more external investment per dollar of sales at maturity because the surviving drug franchise dominates the cash mix and the model assigns the group no above-hurdle incremental return. [Johnson & Johnson, FY2025 Form 10-K, cash flows and Notes 5, 17 and 18](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [Johnson & Johnson, Q3 2026 Form 10-Q, balance sheet and cash flows](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)

| ID | Capex | D&A | Net operating WC balance | Recurring other reinvestment |
|---|---|---|---|---|
| A | 5.5 / 5.6 / 5.5 | 8.1 / 7.6 / 6.4 | 2.5 / 2.7 / 3.0 | 3.3 / 4.3 / 6.75 |
| B | 5.5 / 5.4 / 5.1 | 8.1 / 7.5 / 6.3 | 2.6 / 2.9 / 3.3 | 3.3 / 4.4 / 7.35 |
| C | 5.5 / 5.5 / 5.2 | 8.1 / 7.4 / 6.2 | 2.6 / 3.1 / 3.6 | 3.3 / 3.8 / 5.4 |
| D | 5.5 / 5.2 / 4.8 | 8.1 / 7.3 / 6.1 | 2.7 / 3.3 / 3.9 | 3.3 / 3.6 / 5.3 |

**Tax, A–D.** Use **17.8%, 18.0%, 18.3% and 18.5% thereafter** on normalized pretax income. The U.S. statutory rate is **21%**, FY2025 and FY2024 reported effective rates were about **17.7% and 15.7%**, and management’s updated FY2026 adjusted range was **17.0%–17.5%**. Cash taxes less the foreign-earnings transition installments, divided by talc-adjusted pretax income, were **21.64% in FY2024 and 15.79% in FY2025**. The forecast allows ordinary geographic and credit benefits while fading unusually favorable items. The FY2025 filing reports a **$3.561 billion gross deferred tax asset for losses and credits**, subject to jurisdiction, expiry and realization constraints. I assign it no separate cash or equity value because the available disclosure does not establish a usable payment schedule. [Johnson & Johnson, FY2025 Form 10-K, consolidated cash flows and Note 8, effective tax reconciliation and carryforwards](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [Johnson & Johnson, October 13 CFO remarks, tax outlook](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks)

**Terminal growth and capital returns.** The perpetual rates of **2.50%, 2.40%, 2.25% and 2.00%** use the Federal Reserve’s 2% long-run inflation objective as a nominal reference. They reflect progressively less real contribution from retained device workflows and drug renewal. Historical J&J ROIC is approximately **20.25% FY2024 and 20.39% FY2025**, using the research operating EBIT proxy, 18.5% normalized tax and average book funded capital after liquid assets above an operating minimum. That historical series retains filed legacy reserves in book equity, so it is a reference for observed returns rather than a restatement on the current model’s legacy-adjusted basis. Intuitive Surgical’s FY2025 operating income of **$2.946 billion**, equity of **$17.942 billion** and cash and investments of **$9.03 billion** imply an illustrative **24.72%** mature operating return using a 21% tax rate and $0.50 billion minimum cash. The A and C incremental returns are low blended premiums relative to that narrow device benchmark. In B, the remaining CARVYKTI access advantage is narrower than the diversified growth-drug portfolio and earns no group-wide premium in the terminal calculation. [Federal Reserve, Statement on Longer-Run Goals, p. 1](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf), [Johnson & Johnson, FY2025 Form 10-K, balance sheets and earnings](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [Johnson & Johnson, FY2024 Form 10-K, comparative balance sheets](https://www.sec.gov/Archives/edgar/data/200406/000020040625000038/jnj-20241229.htm), [Intuitive Surgical, FY2025 Form 10-K, consolidated earnings, balance sheets and Liquidity](https://www.sec.gov/Archives/edgar/data/1035267/000103526726000010/isrg-20251231.htm), [Legend Biotech, FY2025 Form 20-F, Janssen Agreement and manufacturing risks](https://www.sec.gov/Archives/edgar/data/1801198/000180119826000008/legn-20251231.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| A | 31.09% | Medicine mix and selling leverage, continuing R&D, and device instrument attachment. P10 capex is 5.50% of sales. | CARTO workflow retention and differentiated CARVYKTI delivery where it continues to improve access. | 10.75% | Intuitive’s illustrative 24.72% operating return supports a smaller company-wide premium for retained device economics. |
| B | 30.08% | High medicine mix offsets weaker device economics. Commercial and service costs fade gradually. P10 capex is 5.10%. | CARVYKTI delivery advantage in its niche. Its scope is insufficient to carry a group premium. | 9.34% | — |
| C | 25.37% | Lower branded drug gross margin partly offset by stable catheter attachment and adjusted selling costs. P10 capex is 5.20%. | CARTO workflow retention, with a smaller contribution to the group’s incremental return. | 10.25% | Intuitive’s illustrative 24.72% operating return, applied as a smaller blended premium. |
| D | 23.94% | Lower branded drug and recurring device mix, with costs and required investment adjusted to the surviving franchises. P10 capex is 4.80%. | None sufficient to support a premium. | 9.34% | — |

## Sensitivities

USD per share. Rate cases replace \(r\) in discounting and terminal capitalization. Where \(R=r\), it moves with the tested rate. The separately benchmarked operating returns in A and C stay fixed. Without new borrowing, existing debt can refinance and the DePuy debt transfer still occurs. The pre-fade case holds consolidated operating margin, capex, D&A and net operating WC ratios at **period 3** from period 4 onward, with revenue and the other investment paths unchanged.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $162.83 | $122.01 | $129.23 | $140.66 |
| B | $147.27 | $113.57 | $117.89 | $129.25 |
| C | $112.09 | $85.83 | $90.35 | $104.62 |
| D | $99.73 | $78.50 | $81.91 | $95.77 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Renewal | 0.50 | $139.46 |
| B | Device Displacement | 0.20 | $128.30 |
| C | Drug Displacement | 0.20 | $97.12 |
| D | Dual Displacement | 0.08 | $87.83 |
| E | Parent Restructuring | 0.02 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$121.84** |