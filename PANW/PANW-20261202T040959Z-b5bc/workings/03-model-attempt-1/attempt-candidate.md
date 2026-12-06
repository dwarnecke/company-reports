**Valuation date December 1, 2026 | `r = 0.0506 + 0.0462 = 0.0968` exactly | 838 million diluted PANW shares | $8.304 billion excess assets | `L = 1.930 / 22.291 = 8.658203%` displayed, with the unrounded quotient used | USD billions except percentages and USD per share.** [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 1, 2026, 10-year column](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block), [Aswath Damodaran, December 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Palo Alto Networks, Q1 FY2027 Form 10-Q, cover, balance sheet and Notes 9 and 16](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm)

## Outcome schedules

P1 ends December 1, 2027. Each subsequent period ends on that anniversary. Cash flows are discounted at period end. Sales by business are **Network & AI Security / Cortex / Idira / Corporate & Other / Applied Compute**. **GP** is gross profit. **Operating costs** are sales and marketing / R&D / G&A. **SBC** is already included in GP and operating costs. **Below EBIT** shows interest / normalized tax expense / net income to common. **Reinvestment** shows D&A / capex / working-capital investment / other reinvestment. **Funding and cash flow** shows net borrowing / owner cash flow / its present value. Negative borrowing is debt repayment. **Operating balance** shows operating cash / noncash working capital / productive fixed assets / goodwill and acquired intangibles / other net operating assets. **Capital** shows invested capital / debt / operating equity. Independently rounded cells can differ by $0.01 billion.

The December 1 opening operating balance is **1.00 / −10.49 / 0.87 / 29.34 / 1.48**, with invested capital **22.20**, debt **1.93** and operating equity **20.27**. The October 31 filed capital used for `L` is **22.291**. The difference is modeled November acquired-intangible amortization. The schedules were calculated at full decimal precision. The script checked opening and annual balance-sheet equality, reconciled changes in invested capital to net investment and tied the base terminal investment to its operating ratios. Its known calculation was \(121/(1.10\times1.10)=100\). [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/PANW/PANW-20261202T040959Z-b5bc/workings/03-model-dcf.ps1)

### A | Suite consolidation | 40%

**$95.42 per share, floored and unfloored.** P5 revenue is $25.806 billion against Weigh’s $25 billion, a **3.22%** difference. P10 is $40.124 billion against $39 billion, a **2.88%** difference. Paid attachment and software and cloud migration support **7.97%** growth at P10, so the schedule extends to P20. Sales growth slows to **3.91%** as the installed-base opportunity matures. Acquired amortization runs off, while sales, R&D and SBC take a smaller share of revenue as the same customer relationships support more products.

| P | Sales by business | Sales | GP | Operating costs | SBC | EBIT | EBIT % | Below EBIT |
|--:|---|--:|--:|---|--:|--:|--:|---|
| 1 | 10.31 / 2.70 / 1.59 / 0.70 / 0.16 | 15.46 | 10.56 | 5.04 / 3.64 / 1.28 | 2.41 | 0.60 | 3.86 | 0.00 / 0.14 / 0.45 |
| 2 | 11.75 / 3.32 / 1.93 / 0.77 / 0.24 | 18.01 | 12.53 | 5.65 / 4.12 / 1.38 | 2.71 | 1.37 | 7.63 | 0.11 / 0.30 / 0.96 |
| 3 | 13.16 / 4.02 / 2.30 / 0.83 / 0.29 | 20.60 | 14.61 | 6.22 / 4.57 / 1.48 | 2.99 | 2.33 | 11.33 | 0.11 / 0.53 / 1.69 |
| 4 | 14.48 / 4.79 / 2.69 / 0.89 / 0.34 | 23.17 | 16.75 | 6.74 / 5.00 / 1.62 | 3.25 | 3.39 | 14.62 | 0.10 / 0.79 / 2.50 |
| 5 | 15.78 / 5.60 / 3.09 / 0.94 / 0.40 | 25.81 | 19.00 | 7.20 / 5.40 / 1.75 | 3.48 | 4.65 | 18.03 | 0.10 / 1.09 / 3.46 |
| 6 | 17.12 / 6.44 / 3.52 / 1.00 / 0.45 | 28.53 | 21.18 | 7.79 / 5.90 / 1.91 | 3.76 | 5.59 | 19.59 | 0.10 / 1.32 / 4.17 |
| 7 | 18.49 / 7.34 / 3.98 / 1.05 / 0.47 | 31.33 | 23.50 | 8.35 / 6.41 / 2.07 | 4.03 | 6.67 | 21.30 | 0.10 / 1.58 / 5.00 |
| 8 | 19.88 / 8.29 / 4.46 / 1.10 / 0.49 | 34.22 | 25.91 | 8.91 / 6.92 / 2.22 | 4.30 | 7.86 | 22.98 | 0.10 / 1.86 / 5.90 |
| 9 | 21.27 / 9.29 / 4.95 / 1.16 / 0.50 | 37.16 | 28.33 | 9.48 / 7.43 / 2.37 | 4.55 | 9.05 | 24.35 | 0.10 / 2.15 / 6.80 |
| 10 | 22.65 / 10.31 / 5.44 / 1.21 / 0.51 | 40.12 | 30.80 | 10.03 / 7.93 / 2.52 | 4.79 | 10.32 | 25.71 | 0.10 / 2.45 / 7.77 |
| 11 | 24.06 / 11.38 / 5.95 / 1.26 / 0.53 | 43.18 | 33.24 | 10.73 / 8.52 / 2.72 | 5.14 | 11.28 | 26.12 | 0.10 / 2.68 / 8.49 |
| 12 | 25.48 / 12.48 / 6.48 / 1.32 / 0.55 | 46.30 | 35.73 | 11.44 / 9.11 / 2.92 | 5.50 | 12.26 | 26.48 | 0.11 / 2.92 / 9.24 |
| 13 | 26.91 / 13.61 / 7.02 / 1.37 / 0.57 | 49.47 | 38.16 | 12.20 / 9.72 / 3.12 | 5.86 | 13.12 | 26.52 | 0.11 / 3.12 / 9.89 |
| 14 | 28.35 / 14.74 / 7.56 / 1.42 / 0.59 | 52.66 | 40.60 | 12.97 / 10.32 / 3.32 | 6.23 | 13.99 | 26.56 | 0.12 / 3.33 / 10.54 |
| 15 | 29.78 / 15.88 / 8.09 / 1.48 / 0.61 | 55.83 | 43.03 | 13.73 / 10.92 / 3.52 | 6.59 | 14.85 | 26.60 | 0.12 / 3.53 / 11.19 |
| 16 | 31.20 / 17.00 / 8.62 / 1.53 / 0.63 | 58.97 | 45.43 | 14.49 / 11.51 / 3.72 | 6.94 | 15.70 | 26.63 | 0.13 / 3.74 / 11.84 |
| 17 | 32.59 / 18.08 / 9.13 / 1.58 / 0.65 | 62.04 | 47.76 | 15.22 / 12.09 / 3.92 | 7.28 | 16.54 | 26.66 | 0.14 / 3.94 / 12.46 |
| 18 | 33.96 / 19.11 / 9.62 / 1.63 / 0.67 | 65.00 | 50.01 | 15.92 / 12.64 / 4.11 | 7.61 | 17.34 | 26.68 | 0.15 / 4.13 / 13.07 |
| 19 | 35.28 / 20.08 / 10.08 / 1.69 / 0.70 | 67.82 | 52.15 | 16.59 / 13.16 / 4.29 | 7.92 | 18.11 | 26.71 | 0.16 / 4.31 / 13.65 |
| 20 | 36.55 / 20.97 / 10.50 / 1.74 / 0.72 | 70.47 | 54.15 | 17.21 / 13.64 / 4.46 | 8.21 | 18.84 | 26.73 | 0.17 / 4.48 / 14.19 |

| P | Reinvestment | Funding and cash flow | Operating balance | Capital |
|--:|---|---|---|---|
| 1 | 1.43 / 0.70 / −0.44 / 4.71 | −0.08 / −3.17 / −2.89 | 1.09 / −11.02 / 1.28 / 32.70 / 1.69 | 25.75 / 1.85 / 23.90 |
| 2 | 1.50 / 0.73 / −0.40 / 0.21 | −0.08 / 1.84 / 1.53 | 1.17 / −11.50 / 1.64 / 31.57 / 1.91 | 24.79 / 1.76 / 23.02 |
| 3 | 1.52 / 0.87 / −0.44 / 0.38 | −0.06 / 2.34 / 1.77 | 1.24 / −12.01 / 2.06 / 30.50 / 2.29 | 24.08 / 1.70 / 22.37 |
| 4 | 1.51 / 1.00 / −0.46 / 0.29 | −0.06 / 3.12 / 2.15 | 1.32 / −12.55 / 2.52 / 29.52 / 2.58 | 23.40 / 1.64 / 21.75 |
| 5 | 1.44 / 1.15 / −0.48 / 0.35 | −0.04 / 3.85 / 2.42 | 1.40 / −13.11 / 3.04 / 28.72 / 2.93 | 22.98 / 1.61 / 21.37 |
| 6 | 1.45 / 1.27 / −0.48 / 0.43 | −0.02 / 4.39 / 2.52 | 1.48 / −13.67 / 3.59 / 27.98 / 3.35 | 22.74 / 1.59 / 21.15 |
| 7 | 1.40 / 1.38 / −0.48 / 0.47 | 0.00 / 5.03 / 2.63 | 1.57 / −14.24 / 4.18 / 27.38 / 3.82 | 22.71 / 1.58 / 21.13 |
| 8 | 1.33 / 1.50 / −0.47 / 0.51 | 0.02 / 5.71 / 2.73 | 1.65 / −14.80 / 4.80 / 26.93 / 4.34 | 22.92 / 1.60 / 21.32 |
| 9 | 1.34 / 1.62 / −0.46 / 0.56 | 0.03 / 6.46 / 2.81 | 1.74 / −15.35 / 5.45 / 26.57 / 4.89 | 23.30 / 1.64 / 21.67 |
| 10 | 1.33 / 1.74 / −0.44 / 0.60 | 0.05 / 7.25 / 2.88 | 1.83 / −15.88 / 6.13 / 26.30 / 5.50 | 23.87 / 1.69 / 22.19 |
| 11 | 1.29 / 1.88 / −0.45 / 0.65 | 0.07 / 7.77 / 2.81 | 1.92 / −16.42 / 6.86 / 26.16 / 6.14 | 24.67 / 1.75 / 22.92 |
| 12 | 1.24 / 2.03 / −0.45 / 0.69 | 0.09 / 8.29 / 2.74 | 2.02 / −16.96 / 7.66 / 26.16 / 6.84 | 25.71 / 1.84 / 23.86 |
| 13 | 1.33 / 2.18 / −0.45 / 0.74 | 0.10 / 8.84 / 2.66 | 2.11 / −17.51 / 8.51 / 26.16 / 7.58 | 26.85 / 1.94 / 24.91 |
| 14 | 1.42 / 2.33 / −0.45 / 0.79 | 0.11 / 9.40 / 2.58 | 2.21 / −18.05 / 9.42 / 26.16 / 8.37 | 28.10 / 2.05 / 26.05 |
| 15 | 1.51 / 2.48 / −0.44 / 0.84 | 0.12 / 9.94 / 2.49 | 2.30 / −18.59 / 10.39 / 26.16 / 9.21 | 29.47 / 2.17 / 27.30 |
| 16 | 1.60 / 2.63 / −0.43 / 0.88 | 0.13 / 10.48 / 2.39 | 2.40 / −19.11 / 11.42 / 26.16 / 10.09 | 30.96 / 2.30 / 28.66 |
| 17 | 1.69 / 2.78 / −0.41 / 0.93 | 0.14 / 10.99 / 2.29 | 2.49 / −19.61 / 12.52 / 26.16 / 11.02 | 32.57 / 2.44 / 30.13 |
| 18 | 1.77 / 2.92 / −0.39 / 1.38 | 0.19 / 11.11 / 2.11 | 2.58 / −20.09 / 13.67 / 26.16 / 12.41 | 34.71 / 2.62 / 32.09 |
| 19 | 1.86 / 3.06 / −0.37 / 1.87 | 0.23 / 11.17 / 1.93 | 2.66 / −20.54 / 14.87 / 26.16 / 14.27 | 37.42 / 2.86 / 34.56 |
| 20 | 1.93 / 3.20 / −0.34 / 2.38 | 0.29 / 11.17 / 1.76 | 2.74 / −20.96 / 16.14 / 26.16 / 16.66 | 40.73 / 3.14 / 37.58 |

### B | Core retention | 35%

**$40.29 per share, floored and unfloored.** P5 revenue is $20.809 billion against $20 billion, a **4.05%** difference. P10 is $27.169 billion against $27 billion, a **0.63%** difference. Growth reaches **4.76%** by P10. Network and privileged-access renewals support the business, while customers continue to buy adjacent products separately. Sales and engineering costs therefore stay higher relative to revenue than in A.

| P | Sales by business | Sales | GP | Operating costs | SBC | EBIT | EBIT % | Below EBIT |
|--:|---|--:|--:|---|--:|--:|--:|---|
| 1 | 10.18 / 2.64 / 1.57 / 0.69 / 0.14 | 15.23 | 10.39 | 5.01 / 3.60 / 1.26 | 2.38 | 0.53 | 3.45 | 0.00 / 0.13 / 0.40 |
| 2 | 11.05 / 3.04 / 1.79 / 0.74 / 0.20 | 16.82 | 11.57 | 5.39 / 3.90 / 1.31 | 2.56 | 0.97 | 5.78 | 0.11 / 0.21 / 0.65 |
| 3 | 11.88 / 3.37 / 1.99 / 0.79 / 0.24 | 18.26 | 12.70 | 5.70 / 4.16 / 1.34 | 2.70 | 1.50 | 8.21 | 0.11 / 0.33 / 1.06 |
| 4 | 12.62 / 3.67 / 2.17 / 0.83 / 0.27 | 19.55 | 13.74 | 5.95 / 4.37 / 1.41 | 2.81 | 2.02 | 10.31 | 0.11 / 0.46 / 1.45 |
| 5 | 13.33 / 3.97 / 2.35 / 0.87 / 0.29 | 20.81 | 14.82 | 6.14 / 4.56 / 1.48 | 2.91 | 2.64 | 12.69 | 0.10 / 0.61 / 1.93 |
| 6 | 14.07 / 4.28 / 2.54 / 0.91 / 0.30 | 22.10 | 15.80 | 6.45 / 4.79 / 1.55 | 3.05 | 3.00 | 13.59 | 0.10 / 0.70 / 2.21 |
| 7 | 14.80 / 4.61 / 2.73 / 0.96 / 0.31 | 23.40 | 16.83 | 6.73 / 5.02 / 1.63 | 3.18 | 3.44 | 14.72 | 0.10 / 0.80 / 2.54 |
| 8 | 15.51 / 4.93 / 2.92 / 1.00 / 0.32 | 24.68 | 17.86 | 6.99 / 5.24 / 1.70 | 3.30 | 3.92 | 15.87 | 0.10 / 0.92 / 2.90 |
| 9 | 16.21 / 5.25 / 3.11 / 1.04 / 0.33 | 25.94 | 18.82 | 7.27 / 5.45 / 1.78 | 3.41 | 4.32 | 16.65 | 0.10 / 1.01 / 3.20 |
| 10 | 16.89 / 5.56 / 3.30 / 1.08 / 0.34 | 27.17 | 19.77 | 7.54 / 5.65 / 1.84 | 3.51 | 4.74 | 17.45 | 0.10 / 1.11 / 3.52 |

| P | Reinvestment | Funding and cash flow | Operating balance | Capital |
|--:|---|---|---|---|
| 1 | 1.42 / 0.69 / −0.33 / 4.66 | −0.08 / −3.28 / −2.99 | 1.08 / −10.90 / 1.27 / 32.70 / 1.65 | 25.80 / 1.85 / 23.95 |
| 2 | 1.48 / 0.68 / −0.19 / 0.15 | −0.07 / 1.43 / 1.19 | 1.13 / −11.14 / 1.60 / 31.57 / 1.79 | 24.95 / 1.78 / 23.17 |
| 3 | 1.47 / 0.75 / −0.18 / 0.29 | −0.05 / 1.61 / 1.22 | 1.17 / −11.36 / 1.95 / 30.50 / 2.08 | 24.35 / 1.73 / 22.62 |
| 4 | 1.43 / 0.82 / −0.16 / 0.17 | −0.05 / 2.00 / 1.38 | 1.21 / −11.56 / 2.31 / 29.52 / 2.26 | 23.74 / 1.67 / 22.07 |
| 5 | 1.32 / 0.89 / −0.16 / 0.21 | −0.03 / 2.27 / 1.43 | 1.25 / −11.76 / 2.68 / 28.72 / 2.47 | 23.37 / 1.64 / 21.72 |
| 6 | 1.30 / 0.94 / −0.16 / 0.27 | −0.02 / 2.44 / 1.40 | 1.29 / −11.95 / 3.06 / 27.98 / 2.73 | 23.11 / 1.62 / 21.49 |
| 7 | 1.21 / 0.99 / −0.15 / 0.28 | −0.01 / 2.63 / 1.38 | 1.33 / −12.14 / 3.44 / 27.38 / 3.01 | 23.02 / 1.61 / 21.41 |
| 8 | 1.10 / 1.03 / −0.14 / 0.51 | 0.03 / 2.62 / 1.25 | 1.37 / −12.32 / 3.82 / 26.93 / 3.52 | 23.32 / 1.64 / 21.68 |
| 9 | 1.07 / 1.08 / −0.13 / 0.76 | 0.06 / 2.62 / 1.14 | 1.40 / −12.49 / 4.20 / 26.57 / 4.28 | 23.97 / 1.69 / 22.27 |
| 10 | 1.02 / 1.13 / −0.12 / 1.03 | 0.09 / 2.59 / 1.03 | 1.44 / −12.65 / 4.58 / 26.30 / 5.32 | 24.98 / 1.78 / 23.20 |

### C | Rival migration | 15%

**$12.76 per share, floored and unfloored.** P5 revenue is $14.256 billion against $15 billion, a **4.96%** shortfall. P10 is $16.375 billion against $17 billion, a **3.68%** shortfall. Network migrations drive revenue declines in P3 and P4. Growth then recovers to **3.17%** from a smaller installed base. Renewal discounts and lost subscription attachment lower gross margin. A narrower portfolio and the run-off of acquired amortization restore operating profit as the business stabilizes.

| P | Sales by business | Sales | GP | Operating costs | SBC | EBIT | EBIT % | Below EBIT |
|--:|---|--:|--:|---|--:|--:|--:|---|
| 1 | 9.87 / 2.51 / 1.52 / 0.68 / 0.12 | 14.69 | 9.88 | 4.94 / 3.50 / 1.25 | 2.31 | 0.20 | 1.33 | 0.00 / 0.05 / 0.15 |
| 2 | 9.97 / 2.64 / 1.65 / 0.71 / 0.12 | 15.08 | 9.99 | 5.04 / 3.52 / 1.24 | 2.31 | 0.20 | 1.30 | 0.14 / 0.01 / 0.04 |
| 3 | 9.37 / 2.61 / 1.72 / 0.73 / 0.13 | 14.55 | 9.46 | 4.83 / 3.33 / 1.15 | 2.17 | 0.14 | 0.99 | 0.14 / 0.00 / 0.01 |
| 4 | 8.99 / 2.61 / 1.74 / 0.74 / 0.14 | 14.22 | 9.09 | 4.68 / 3.19 / 1.12 | 2.07 | 0.10 | 0.71 | 0.14 / 0.00 / −0.03 |
| 5 | 8.90 / 2.68 / 1.77 / 0.76 / 0.15 | 14.26 | 9.05 | 4.60 / 3.14 / 1.13 | 2.01 | 0.18 | 1.28 | 0.13 / 0.01 / 0.04 |
| 6 | 9.04 / 2.78 / 1.84 / 0.77 / 0.16 | 14.59 | 9.30 | 4.64 / 3.18 / 1.15 | 2.03 | 0.33 | 2.27 | 0.13 / 0.05 / 0.15 |
| 7 | 9.22 / 2.89 / 1.92 / 0.79 / 0.17 | 14.98 | 9.63 | 4.67 / 3.23 / 1.17 | 2.06 | 0.56 | 3.73 | 0.13 / 0.10 / 0.33 |
| 8 | 9.40 / 3.02 / 1.99 / 0.80 / 0.18 | 15.40 | 9.99 | 4.69 / 3.29 / 1.19 | 2.08 | 0.82 | 5.31 | 0.13 / 0.17 / 0.52 |
| 9 | 9.64 / 3.16 / 2.07 / 0.82 / 0.18 | 15.87 | 10.34 | 4.75 / 3.36 / 1.22 | 2.12 | 1.01 | 6.35 | 0.13 / 0.21 / 0.67 |
| 10 | 9.90 / 3.29 / 2.16 / 0.84 / 0.18 | 16.37 | 10.73 | 4.82 / 3.43 / 1.25 | 2.15 | 1.22 | 7.47 | 0.13 / 0.26 / 0.83 |

| P | Reinvestment | Funding and cash flow | Operating balance | Capital |
|--:|---|---|---|---|
| 1 | 1.41 / 0.63 / −0.11 / 4.70 | −0.06 / −3.72 / −3.39 | 1.07 / −10.67 / 1.23 / 32.70 / 1.68 | 26.01 / 1.87 / 24.14 |
| 2 | 1.44 / 0.58 / 0.18 / 0.18 | −0.04 / 0.50 / 0.42 | 1.08 / −10.50 / 1.50 / 31.57 / 1.86 | 25.50 / 1.83 / 23.68 |
| 3 | 1.39 / 0.56 / 0.32 / 0.29 | −0.02 / 0.21 / 0.16 | 1.06 / −10.16 / 1.74 / 30.50 / 2.15 | 25.28 / 1.81 / 23.48 |
| 4 | 1.31 / 0.55 / 0.31 / 0.13 | −0.03 / 0.26 / 0.18 | 1.05 / −9.84 / 1.95 / 29.52 / 2.28 | 24.96 / 1.78 / 23.18 |
| 5 | 1.15 / 0.55 / 0.20 / 0.12 | −0.02 / 0.30 / 0.19 | 1.05 / −9.65 / 2.15 / 28.72 / 2.40 | 24.67 / 1.75 / 22.92 |
| 6 | 1.10 / 0.56 / 0.00 / 0.13 | −0.04 / 0.53 / 0.31 | 1.06 / −9.66 / 2.34 / 27.98 / 2.53 | 24.26 / 1.72 / 22.54 |
| 7 | 0.99 / 0.56 / 0.00 / 0.13 | −0.02 / 0.59 / 0.31 | 1.08 / −9.67 / 2.52 / 27.38 / 2.66 | 23.97 / 1.69 / 22.28 |
| 8 | 0.84 / 0.57 / 0.00 / 0.23 | 0.00 / 0.56 / 0.27 | 1.09 / −9.68 / 2.70 / 26.93 / 2.89 | 23.93 / 1.69 / 22.24 |
| 9 | 0.78 / 0.59 / 0.00 / 0.33 | 0.01 / 0.54 / 0.24 | 1.10 / −9.69 / 2.87 / 26.57 / 3.22 | 24.07 / 1.70 / 22.37 |
| 10 | 0.70 / 0.60 / 0.01 / 0.44 | 0.03 / 0.53 / 0.21 | 1.12 / −9.70 / 3.03 / 26.30 / 3.66 | 24.40 / 1.73 / 22.67 |

### D | Secure compute | 9%

**$83.31 per share, floored and unfloored.** P5 revenue is $27.916 billion against $27 billion, a **3.39%** difference. P10 is $50.583 billion against $50 billion, a **1.17%** difference. Compute contributes $3.85 billion and $14.80 billion, respectively. Contracted usage still drives **12.06%** group growth at P10. The model extends to P20, when growth is **3.99%**. Compute depresses the blended gross margin as its share rises. Its lower selling costs partly offset that mix effect, while capacity and replacement spending absorb more cash than in A.

| P | Sales by business | Sales | GP | Operating costs | SBC | EBIT | EBIT % | Below EBIT |
|--:|---|--:|--:|---|--:|--:|--:|---|
| 1 | 10.28 / 2.68 / 1.59 / 0.69 / 0.23 | 15.47 | 10.53 | 5.05 / 3.65 / 1.28 | 2.41 | 0.56 | 3.61 | 0.00 / 0.13 / 0.42 |
| 2 | 11.56 / 3.25 / 1.89 / 0.75 / 0.70 | 18.14 | 12.40 | 5.66 / 4.15 / 1.40 | 2.72 | 1.19 | 6.57 | 0.13 / 0.25 / 0.81 |
| 3 | 12.83 / 3.87 / 2.21 / 0.80 / 1.45 | 21.15 | 14.49 | 6.27 / 4.67 / 1.53 | 3.05 | 2.01 | 9.48 | 0.13 / 0.45 / 1.43 |
| 4 | 13.99 / 4.52 / 2.54 / 0.85 / 2.45 | 24.35 | 16.69 | 6.86 / 5.19 / 1.72 | 3.36 | 2.92 | 12.00 | 0.13 / 0.67 / 2.12 |
| 5 | 15.11 / 5.20 / 2.87 / 0.89 / 3.85 | 27.92 | 19.17 | 7.42 / 5.73 / 1.93 | 3.69 | 4.09 | 14.65 | 0.13 / 0.95 / 3.01 |
| 6 | 16.16 / 5.93 / 3.23 / 0.94 / 5.15 | 31.40 | 21.48 | 8.06 / 6.31 / 2.13 | 4.02 | 4.98 | 15.86 | 0.13 / 1.16 / 3.68 |
| 7 | 17.26 / 6.70 / 3.61 / 0.98 / 7.00 | 35.56 | 24.18 | 8.76 / 6.96 / 2.36 | 4.39 | 6.10 | 17.14 | 0.14 / 1.43 / 4.53 |
| 8 | 18.38 / 7.50 / 4.01 / 1.03 / 9.20 | 40.13 | 27.13 | 9.49 / 7.66 / 2.62 | 4.78 | 7.37 | 18.37 | 0.14 / 1.73 / 5.49 |
| 9 | 19.52 / 8.33 / 4.41 / 1.07 / 11.80 | 45.14 | 30.28 | 10.28 / 8.40 / 2.89 | 5.19 | 8.71 | 19.30 | 0.15 / 2.05 / 6.51 |
| 10 | 20.70 / 9.16 / 4.81 / 1.12 / 14.80 | 50.58 | 33.70 | 11.10 / 9.19 / 3.18 | 5.62 | 10.23 | 20.22 | 0.17 / 2.42 / 7.65 |
| 11 | 21.89 / 10.02 / 5.22 / 1.16 / 17.32 | 55.60 | 36.77 | 11.96 / 9.98 / 3.48 | 6.09 | 11.34 | 20.40 | 0.18 / 2.68 / 8.49 |
| 12 | 23.09 / 10.91 / 5.64 / 1.20 / 19.91 | 60.75 | 39.90 | 12.84 / 10.79 / 3.78 | 6.56 | 12.49 | 20.55 | 0.20 / 2.95 / 9.34 |
| 13 | 24.30 / 11.81 / 6.06 / 1.25 / 22.60 | 66.02 | 43.00 | 13.78 / 11.61 / 4.09 | 7.05 | 13.51 | 20.46 | 0.21 / 3.19 / 10.11 |
| 14 | 25.52 / 12.71 / 6.48 / 1.29 / 25.31 | 71.31 | 46.10 | 14.73 / 12.43 / 4.40 | 7.53 | 14.53 | 20.38 | 0.23 / 3.43 / 10.87 |
| 15 | 26.73 / 13.60 / 6.90 / 1.34 / 27.85 | 76.42 | 49.10 | 15.64 / 13.23 / 4.70 | 8.00 | 15.53 | 20.32 | 0.25 / 3.67 / 11.61 |
| 16 | 27.93 / 14.48 / 7.32 / 1.38 / 30.21 | 81.33 | 52.00 | 16.53 / 14.00 / 4.99 | 8.44 | 16.48 | 20.27 | 0.27 / 3.89 / 12.32 |
| 17 | 29.12 / 15.33 / 7.72 / 1.43 / 32.33 | 85.93 | 54.74 | 17.37 / 14.72 / 5.26 | 8.86 | 17.39 | 20.23 | 0.29 / 4.10 / 12.99 |
| 18 | 30.28 / 16.14 / 8.11 / 1.47 / 34.27 | 90.27 | 57.33 | 18.17 / 15.40 / 5.52 | 9.25 | 18.24 | 20.21 | 0.31 / 4.30 / 13.63 |
| 19 | 31.42 / 16.90 / 8.47 / 1.52 / 35.98 | 94.29 | 59.74 | 18.92 / 16.03 / 5.75 | 9.61 | 19.04 | 20.19 | 0.33 / 4.49 / 14.22 |
| 20 | 32.52 / 17.59 / 8.81 / 1.57 / 37.56 | 98.05 | 61.98 | 19.62 / 16.61 / 5.97 | 9.95 | 19.79 | 20.18 | 0.36 / 4.66 / 14.77 |

| P | Reinvestment | Funding and cash flow | Operating balance | Capital |
|--:|---|---|---|---|
| 1 | 1.47 / 1.06 / −0.36 / 4.71 | −0.05 / −3.56 / −3.25 | 1.09 / −10.94 / 1.60 / 32.70 / 1.70 | 26.14 / 1.88 / 24.26 |
| 2 | 1.62 / 1.12 / −0.26 / 0.22 | −0.05 / 1.31 / 1.09 | 1.17 / −11.29 / 2.23 / 31.57 / 1.91 | 25.59 / 1.83 / 23.76 |
| 3 | 1.74 / 1.52 / −0.25 / 0.39 | −0.01 / 1.49 / 1.13 | 1.26 / −11.62 / 3.08 / 30.50 / 2.30 | 25.52 / 1.83 / 23.69 |
| 4 | 1.88 / 1.92 / −0.21 / 0.31 | 0.01 / 2.00 / 1.38 | 1.36 / −11.93 / 4.10 / 29.52 / 2.61 | 25.65 / 1.84 / 23.81 |
| 5 | 1.99 / 2.37 / −0.17 / 0.38 | 0.05 / 2.47 / 1.56 | 1.46 / −12.21 / 5.28 / 28.72 / 2.99 | 26.24 / 1.89 / 24.35 |
| 6 | 2.20 / 2.62 / −0.17 / 0.47 | 0.06 / 3.03 / 1.74 | 1.57 / −12.49 / 6.43 / 27.98 / 3.46 | 26.96 / 1.95 / 25.00 |
| 7 | 2.37 / 3.12 / −0.11 / 0.53 | 0.10 / 3.46 / 1.81 | 1.69 / −12.73 / 7.79 / 27.38 / 3.99 | 28.13 / 2.05 / 26.07 |
| 8 | 2.56 / 3.64 / −0.07 / 0.60 | 0.14 / 4.02 / 1.92 | 1.83 / −12.93 / 9.31 / 26.93 / 4.59 | 29.74 / 2.19 / 27.54 |
| 9 | 2.88 / 4.17 / −0.02 / 0.68 | 0.17 / 4.72 / 2.05 | 1.98 / −13.10 / 10.98 / 26.57 / 5.27 | 31.69 / 2.36 / 29.33 |
| 10 | 3.20 / 4.69 / 0.04 / 0.76 | 0.20 / 5.57 / 2.21 | 2.14 / −13.23 / 12.73 / 26.30 / 6.03 | 33.97 / 2.56 / 31.41 |
| 11 | 3.52 / 5.35 / −0.02 / 0.83 | 0.23 / 6.07 / 2.20 | 2.29 / −13.40 / 14.70 / 26.16 / 6.86 | 36.62 / 2.79 / 33.83 |
| 12 | 3.86 / 5.84 / −0.01 / 0.91 | 0.25 / 6.71 / 2.21 | 2.45 / −13.56 / 16.68 / 26.16 / 7.77 | 39.50 / 3.04 / 36.46 |
| 13 | 4.35 / 6.52 / 0.00 / 0.99 | 0.27 / 7.21 / 2.17 | 2.61 / −13.72 / 18.86 / 26.16 / 8.76 | 42.67 / 3.31 / 39.36 |
| 14 | 4.85 / 6.96 / 0.01 / 1.07 | 0.28 / 7.96 / 2.18 | 2.77 / −13.87 / 20.97 / 26.16 / 9.83 | 45.86 / 3.59 / 42.27 |
| 15 | 5.34 / 7.58 / 0.00 / 1.15 | 0.29 / 8.52 / 2.13 | 2.92 / −14.03 / 23.21 / 26.16 / 10.98 | 49.25 / 3.88 / 45.36 |
| 16 | 5.81 / 7.88 / −0.01 / 1.22 | 0.28 / 9.33 / 2.13 | 3.07 / −14.19 / 25.28 / 26.16 / 12.20 | 52.52 / 4.17 / 48.35 |
| 17 | 6.26 / 8.40 / −0.03 / 1.29 | 0.29 / 9.89 / 2.06 | 3.20 / −14.36 / 27.42 / 26.16 / 13.49 | 55.92 / 4.46 / 51.46 |
| 18 | 6.66 / 8.54 / −0.04 / 1.56 | 0.29 / 10.52 / 1.99 | 3.33 / −14.52 / 29.31 / 26.16 / 15.04 | 59.32 / 4.75 / 54.56 |
| 19 | 7.02 / 8.97 / −0.05 / 1.83 | 0.32 / 10.80 / 1.87 | 3.46 / −14.69 / 31.25 / 26.16 / 16.88 | 63.06 / 5.08 / 57.98 |
| 20 | 7.37 / 9.36 / −0.04 / 2.13 | 0.35 / 11.05 / 1.74 | 3.57 / −14.85 / 33.24 / 26.16 / 19.00 | 67.13 / 5.43 / 61.70 |

### Terminal-year schedules and present values

`g = 3.50%` in A–D. Terminal borrowing uses `L × net investment`. Interest uses opening terminal-year debt. The same **$8.304 billion** of excess assets is added once to each going-concern present value. All four revenue schedules are within 5% of both Weigh anchors. The differences reflect the modeled timing of attachment, migration and deployment within the same market assumptions.

| ID | Terminal period | Revenue | EBIT | NOPAT | Interest | Net income | R | NOPAT reinvested | Net investment | Borrowing | Owner CF | Terminal value | PV of terminal value | PV of explicit CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 21 | 72.940 | 19.499 | 14.819 | 0.189 | 14.675 | 15.00% | 23.3333% | 3.458 | 0.299 | 11.517 | 186.361 | 29.363 | 42.294 |
| B | 11 | 28.120 | 4.907 | 3.729 | 0.110 | 3.645 | 12.00% | 29.1667% | 1.088 | 0.094 | 2.652 | 42.911 | 17.033 | 8.427 |
| C | 11 | 16.948 | 1.266 | 0.962 | 0.130 | 0.864 | 9.68% | 36.1570% | 0.348 | 0.030 | 0.546 | 8.833 | 3.506 | −1.121 |
| D | 21 | 101.482 | 20.479 | 15.564 | 0.380 | 15.275 | 13.00% | 26.9231% | 4.190 | 0.363 | 11.448 | 185.235 | 29.186 | 32.323 |

### E | Financial restructuring | 1%

**$0.00 per share floored.** The conditional estate closes in P4. Estimated proceeds are **$7.110 billion** and senior claims are **$10.650 billion**. The **−$3.540 billion** residual discounts to **−$2.92 per share unfloored**. Common receives zero. The estate includes surviving cash and investments, so there is no separate excess-asset addition.

| Estate proceeds | USD bn | Claims ahead of common | USD bn |
|---|---:|---|---:|
| Cash and investments after pre-estate use | 2.100 | Convertible principal or replacement debt | 1.100 |
| Trade receivable recovery | 1.230 | Trade, payroll and other accrued obligations | 1.650 |
| Customer financing receivable recovery | 0.980 | Cloud and supplier termination claims | 2.500 |
| Equipment and other realizable assets | 0.300 | Lease claims | 0.500 |
| Transferable technology and customer contracts | 2.500 | Refunds and uneconomic unassigned customer obligations | 4.000 |
| | | Other litigation and statutory claims | 0.500 |
| | | Administration and sale costs | 0.400 |
| **Total** | **7.110** | **Total** | **10.650** |

## Material assumptions and evidence

All forecast rates, allocations and estate recoveries are judgments unless identified as sourced or derived. Source retrieval date is December 1, 2026.

**Opening excess assets, capital and debt.** A–D start from the October 31 filing. Excess assets are $9.135 billion of cash and investments less a **$1.000 billion** minimum operating balance, plus the **$0.169 billion** capped-call asset. The operating balance approximates one month of the trailing cost base. It thereafter increases by **3% of incremental revenue**, inside working-capital investment. Restricted cash is separate from the added liquidity. The filing does not quantify trapped cash within the $9.135 billion, so there is no further trapped-cash deduction. Each unavailable $1 billion of excess assets would reduce the going-concern values by about **$1.19 per share**. Invested capital is reported equity of $28.665 billion plus $1.930 billion of note fair value less $8.304 billion of excess assets. The **838 million** denominator uses research’s November basic share snapshot plus the latest quarter’s incremental employee equity dilution. The note’s $1.930 billion fair value is modeled as a separate financing claim, capturing the conversion premium once. No note shares are added to the denominator. [Palo Alto Networks, Q1 FY2027 Form 10-Q, cover, balance sheet, cash-flow reconciliation and Notes 3, 9 and 16](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [01-research.md](</C:/Users/Dylan/projects/company-reports/PANW/PANW-20261202T040959Z-b5bc/01-research.md>)

**Balance-sheet classification.** For A–D, October noncash operating working capital starts at **−$10.488 billion**. Its inputs are trade receivables 2.045, customer financing receivables 1.397, deferred commissions 1.161 and prepaids and other current assets 1.031, less trade payables 0.306, accrued compensation 0.590, remaining current accruals 0.637 and current plus long-term deferred revenue 14.589. Prepaids exclude the capped call. Current accruals exclude 0.071 of operating leases and 0.092 of the QRadar earnout. Revenue-related financing receivables are operating assets. Nonrecourse receivable sales are operating cash flow and no separately disclosed warehouse debt is assigned against them. Operating lease right-of-use assets of 0.688 and liabilities of 0.782 are netted in other operating assets, and lease expense remains in the operating cost base. No material defined-benefit pension liability was separately disclosed. Income-tax balances, trade and employee accruals, and customer contract obligations are operating. Funded notes are financing. Undrawn lines and unperformed cloud purchases are commitments. Hosting expense enters costs as services are used. [Palo Alto Networks, Q1 FY2027 Form 10-Q, balance sheet and Notes 3, 5, 9 and 10](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [FY2026 Form 10-K, cash-flow classification of financing receivable sales and leases](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm)

**Capital roll and cash timing.** Productive capital starts at **$0.868 billion**, comprising October PP&E of 0.602 plus the latest separately disclosed internal-use software proxy of 0.266 moved from other assets. October goodwill and purchased intangibles start at **22.559 and 6.869**. Other operating capital starts at **1.483**, comprising net deferred taxes of 2.509, less separately tracked claims of 0.297, plus remaining other assets and liabilities net of leases and the software reclassification of −0.729. November filing-quality cash and collections data were unavailable. I assumed neutral net cash movement during the one-month gap and rolled November purchased amortization of **0.817 / 9** through opening intangibles and equity. No forecast cash flow accrues for November 2026. Each year capital changes by net investment, and ending equity equals opening equity plus normalized net income less owner cash flow. A negative owner distribution is an equity contribution at the discount rate. The forecast holds the common share count constant. [Palo Alto Networks, FY2026 Form 10-K, Note 1, Software Development Costs](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm), [Q1 FY2027 Form 10-Q, balance sheet and Notes 3, 8 and 10](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm)

**P1 calendar bridge.** Sourced Q1 FY2027 segment revenue was **2.282 / 0.647 / 0.353 / 0.163** for Network, Cortex, Idira and Corporate. Modeled Q2 is **2.290 / 0.710 / 0.360 / 0.180**, or **$3.540 billion**, the midpoint of the issuer’s $3.530–$3.550 billion range. The FY2027 core estimates are **9.880 / 2.490 / 1.500 / 0.675** in A, B and D, totaling **$14.545 billion**, the midpoint of $14.52–$14.57 billion. C uses **9.760 / 2.440 / 1.470 / 0.670**, or **$14.340 billion**, reflecting earlier concessions and slower conversion of demand into orders. For each segment, P1 equals the FY2027 full-year estimate less actual Q1 less one-third of Q2, plus FY2028 Q1 and one-third Q2. November is approximated as one-third of the relevant fiscal Q2. The FY2028 stub grows off the corresponding FY2027 months at **14/24/20/10%** in A, **10/17/15/8%** in B, **3.5/8/10/4%** in C, and **13/22/18/8%** in D. Add Applied Compute P1 revenue of **0.16, 0.14, 0.12 and 0.23**, respectively, after the assumed close. The volume already under contract supports the bridge. October RPO was $21.0 billion, with $9.4 billion expected to be recognized over 12 months. The forecast uses a seasonal fiscal bridge and starts EBIT from the reported expense structure, including acquired amortization and SBC. The issuer’s 29.5% FY2027 operating-margin guidance is non-GAAP and excludes Applied Compute. The P1 table includes both economic equity pay and acquired amortization and covers a later mix of fiscal months. [Palo Alto Networks, Q1 FY2027 Form 10-Q, Notes 2, 18 and 19](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [Q1 FY2027 results, Financial Outlook and GAAP reconciliation](https://www.paloaltonetworks.com/company/press/2026/palo-alto-networks-reports-fiscal-first-quarter-2027-financial-results), [Q1 FY2027 call, CFO guidance and acquisition perimeter, pp. 9–10](https://investors.paloaltonetworks.com/static-files/ba371128-3ec5-4f39-be80-d2ec1fc99254#page=10)

**Segment demand after P1.** In A, attached subscriptions and software firewalls sustain Network growth while Cortex and Idira outgrow it through new deployments, cross-selling and protected workloads. B retains the base with smaller paid attach. C assumes a wave of core substitutions followed by residual maintenance, software and selected cloud wins. D gives the security portfolio lower growth than A as capacity and management resources are shared, with compute driven by independently paid contracts. The rates below are judgments that combine price, volume and mix. Public disclosures do not reliably separate these drivers. Dell’Oro’s differing forecasts for physical versus virtual firewalls support the mix direction. PANW’s platformized cohort data support the A attach mechanism, with the disclosed cohort narrower than the customer population. GSA discounts and competing suites limit realized pricing. [Palo Alto Networks, Q1 FY2027 Form 10-Q, Revenue by Segment](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [Q1 FY2027 earnings presentation, platformized customer definition, p. 6](https://investors.paloaltonetworks.com/static-files/633a3ac1-9b2a-4ab6-b12e-ae2ad9e74006#page=6), [Dell’Oro Group, February 2026 Network Security Forecast, forecast highlights](https://www.delloro.com/newsroom/network-security-spending-to-increase-over-150-percent-to-41-b-by-2030/), [GSA, Palo Alto Networks OneGov announcement, pricing terms](https://www.gsa.gov/about-gsa/newsroom/news-releases/gsa-fortifies-federal-cybersecurity-with-palo-alto-networks-onegov-12042025)

| ID | Network growth P2–P10, % | Cortex growth | Idira growth | Corporate growth |
|---|---|---|---|---|
| A | 14 / 12 / 10 / 9 / 8.5 / 8 / 7.5 / 7 / 6.5 | 23 / 21 / 19 / 17 / 15 / 14 / 13 / 12 / 11 | 21 / 19 / 17 / 15 / 14 / 13 / 12 / 11 / 10 | 10 / 8 / 7 / 6 / 6 / 5.5 / 5 / 5 / 4.5 |
| B | 8.5 / 7.5 / 6.2 / 5.7 / 5.5 / 5.2 / 4.8 / 4.5 / 4.2 | 15 / 11 / 9 / 8 / 8 / 7.5 / 7 / 6.5 / 6 | 14 / 11 / 9 / 8.5 / 8 / 7.5 / 7 / 6.5 / 6 | 7 / 6 / 5 / 5 / 5 / 5 / 4.5 / 4 / 4 |
| C | 1 / −6 / −4 / −1 / 1.5 / 2 / 2 / 2.5 / 2.75 | 5 / −1 / 0 / 2.5 / 4 / 4 / 4.5 / 4.5 / 4.25 | 9 / 4 / 1 / 2 / 4 / 4 / 4 / 4 / 4 | 4 / 3 / 2 / 2 / 2 / 2 / 2 / 2.5 / 2.5 |
| D | 12.5 / 11 / 9 / 8 / 7 / 6.8 / 6.5 / 6.2 / 6 | 21 / 19 / 17 / 15 / 14 / 13 / 12 / 11 / 10 | 19 / 17 / 15 / 13 / 12.5 / 12 / 11 / 10 / 9 | 8 / 7 / 6 / 5 / 5 / 5 / 4.5 / 4.5 / 4 |

A and D linearly fade each core segment’s growth between its P10 rate and its P20 rate. P20 rates are **3.6/4.4/4.2/3.0%** in A and **3.5/4.1/4.0/3.0%** in D. A’s small compute line grows at **3.5%** from P11. D’s compute growth from P11 through P20 is **17/15/13.5/12/10/8.5/7/6/5/4.4%**. That path assumes more production usage as reserved contracts ramp, followed by slower deployment and falling unit prices as competing capacity expands. The target reported **$100 million of annualized run-rate revenue**. That supports the early scale, with acquired profitability, unit prices and firm capacity reservations still undisclosed. The full period-1 to period-10 compute sales judgments are in the schedules. [Applied Compute, November 2 funding and usage disclosure](https://www.appliedcompute.com/company/100m-run-rate-fundraise), [AWS, Bedrock Custom Model Import documentation](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html), [Gartner, AI-optimized IaaS forecast, training and inference, Table 1](https://www.gartner.com/en/newsroom/press-releases/2026-08-10-gartner-forecasts-worldwide-artificial-intelligence-optimized-iaas-spending-to-grow-96-percent-in-2026)

**Margins and expense inputs.** Q1 FY2027 reported 68.0% consolidated gross margin. Adding back the filed acquired amortization and SBC assigned to cost of sales gives approximately **74.8%** on the comparable starting basis. The reported segment gross margins of approximately **80% Network, 68% Cortex and 90% Idira** inform the opening gross profit assumptions before central SBC and acquired amortization. Corporate includes services and other work with a higher cost of delivery. Gross margins below include productive depreciation and operating rent. S&M, R&D and G&A ratios reflect costs before the specified SBC and acquired amortization allocations. The model allocates aggregate SBC **10/27/43/20%** to cost of revenue, S&M, R&D and G&A, approximately the latest disclosed mix. It allocates purchased amortization **65%** to cost of revenue and **35%** to S&M. Compute uses **9% S&M, 9% R&D, 4% G&A and 7% SBC** of compute revenue. Group G&A includes **$0.10 billion in P1 and $0.05 billion in P2** for closing and integration execution. The forecast starts from FY2026 and Q1 cost ratios with the unusual tax, grant, note marks and litigation effects identified in Research stripped from recurring operations. In particular, recurring R&D receives no extrapolation of Q1’s $71 million Israeli credit. Benchmark checks are Fortinet’s FY2025 **30.7%** reported EBIT margin for successful integrated security and Juniper’s FY2024 **5.8%** reported margin with merger costs for a mature competitive network vendor. CoreWeave’s Q3 operating margin of about **6%** cautions against extrapolating software margins to compute. D’s own compute economics assume a positive managed-service premium and funded utilization. [Palo Alto Networks, Q1 FY2027 Form 10-Q, Notes 8, 12, 15 and 18 and MD&A, Cost of Revenue and Operating Expenses](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [Fortinet, FY2025 Form 10-K, consolidated statements of operations](https://www.sec.gov/Archives/edgar/data/1262039/000126203926000007/ftnt-20251231.htm), [Juniper, FY2024 Form 10-K, operating margin discussion and consolidated statements](https://www.sec.gov/Archives/edgar/data/1043604/000104360425000025/jnpr-20241231.htm), [CoreWeave, Q3 2026 financial results, GAAP operating income and net interest](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx)

Core cost ratios, gross margins, capex and working-capital inputs interpolate linearly between the following milestones. All entries are percentages. **Gross** is ordered Network / Cortex / Idira / Corporate / Compute. **Core expenses** are S&M / R&D / G&A / SBC. **Core investment** is capex / productive D&A as a percentage of core revenue / noncash operating working capital as a percentage of incremental core revenue / routine net growth investment as a percentage of core plus compute revenue, before the terminal transition.

| ID and period | Gross | Core expenses | Core investment |
|---|---|---|---|
| A P1 | 79.5 / 67.8 / 88 / 8 / 32 | 26.0 / 16.9 / 4.5 / 15.7 | 3.9 / 1.8 / −19 / 1.5 |
| A P5 | 81.2 / 72.2 / 88.2 / 16 / 36 | 23.4 / 15.2 / 4.1 / 13.6 | 4.4 / 2.4 / −22 / 1.5 |
| A P10 | 81.8 / 74.5 / 88.2 / 21 / 37 | 21.7 / 14.7 / 3.9 / 12.0 | 4.3 / 2.6 / −18 / 1.5 |
| A P20 | 81.2 / 74.0 / 87.0 / 22 / 36 | 21.4 / 14.4 / 4.0 / 11.7 | 4.5 / 2.7 / −16 / 1.5 |
| B P1 | 79.5 / 67.8 / 88 / 8 / 32 | 26.2 / 17.0 / 4.5 / 15.7 | 3.9 / 1.8 / −16 / 1.2 |
| B P5 | 80 / 69 / 86 / 13 / 32 | 24.6 / 16.0 / 4.3 / 14.1 | 4.2 / 2.4 / −16 / 1.2 |
| B P10 | 79.4 / 68.5 / 85 / 15 / 32 | 24.1 / 15.3 / 4.2 / 13.0 | 4.1 / 2.7 / −13 / 1.2 |
| C P1 | 78.8 / 66.8 / 87 / 7 / 28 | 26.8 / 17.1 / 4.7 / 15.8 | 3.8 / 1.8 / −9 / 1.0 |
| C P5 | 74 / 62 / 81 / 7 / 25 | 26.7 / 16.0 / 5.1 / 14.2 | 3.8 / 2.4 / −4 / 0.9 |
| C P10 | 73 / 62 / 80 / 9 / 25 | 25.5 / 15.4 / 5.0 / 13.2 | 3.6 / 2.6 / −2 / 0.9 |
| D P1 | 79.5 / 67.8 / 88 / 8 / 30 | 26.1 / 17.0 / 4.5 / 15.7 | 4.0 / 1.8 / −17 / 1.5 |
| D P5 | 80.5 / 71 / 87 / 15 / 41 | 24.1 / 15.8 / 4.3 / 14.2 | 4.1 / 2.4 / −18 / 1.5 |
| D P10 | 81 / 72.6 / 86.5 / 18 / 45 | 22.8 / 15.2 / 4.1 / 12.8 | 4.0 / 2.6 / −15 / 1.5 |
| D P20 | 80 / 71.5 / 86 / 18 / 44 | 22.4 / 14.8 / 4.1 / 12.1 | 4.3 / 2.7 / −13 / 1.5 |

**Capital spending, acquisitions and working capital.** Research’s TTM capex of **$0.443 billion** was **3.56%** of $12.451 billion of sales. The P1 core assumptions add capacity and software investment above that rate. TTM D&A was **$1.113 billion**, including **$0.883 billion** of purchased amortization. The October filing schedules legacy purchased amortization of **0.817 / 1.009 / 0.928 / 0.902 / 0.676** from remaining FY2027 to FY2031, then **2.537** thereafter. I allocate the last amount **0.600 / 0.560 / 0.470 / 0.400 / 0.300 / 0.207** over FY2032–37. Fiscal amortization is converted to December years using eight and four months. Internal software is included in productive capex and D&A. Expensed R&D remains in EBIT. Research found that working capital provided **$0.203 billion TTM** and **$0.579 billion in FY2026**. Advance billing supports the negative marginal investment rates. C additionally invests **0.20 / 0.30 / 0.30 / 0.20** in P2–P5 as favorable prepayments unwind. All compute revenue requires working capital of **8% of incremental sales**. Cash settlement of modeled existing QRadar and Centripetal claims is **0.100 / 0.044 / 0.153** in P1–P3, through other reinvestment. The settlement amount and timing are judgments anchored to the filed balances. [Palo Alto Networks, FY2026 Form 10-K, statements of cash flows and Note 1](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm), [Q1 FY2027 Form 10-Q, cash flows and Notes 3, 8 and 10](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm)

**Applied Compute financing and capex.** In A–D, the signed stock acquisition closes in P1. I treat its **$4.500 billion** consideration as owner-funded economic reinvestment to preserve the constant denominator. It is a model equivalent for the stock transferred, with zero borrowing against that investment. The deal therefore appears once in P1 other reinvestment. The assumed allocation is **0.900** to intangibles amortized over **six years** with half years at the ends, and **3.600** to goodwill. Closing, pricing adjustments and the allocation remain unverified. A–C model limited owned capacity with P1 capex of **0.10 / 0.10 / 0.08** respectively and **8% of compute sales** thereafter. D starts at **0.45** in P1. For P2–P20 its compute capex as a percentage of compute sales is **60/50/42/36/30/28/26/24/22/22/21/21/20/20/19/19/18/18/18**. The derived **$2.624 billion** through P4 is consistent in scale with management’s indication of less than $3 billion through FY2030, with a different year end. Compute D&A is **25% of opening compute fixed assets plus 12.5% of current compute capex**. Productive depreciation and operating cloud costs capture distinct owned and contracted capacity. The target’s hardware mix and replacement schedule remain undisclosed. [Palo Alto Networks, November Form 8-K, Item 3.02, stock consideration](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000030/panw-20261117.htm), [FY2026 Form 10-K, Note 8, Chronosphere purchase allocation](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm), [Q1 FY2027 call, staged infrastructure costs, pp. 9–10](https://investors.paloaltonetworks.com/static-files/ba371128-3ec5-4f39-be80-d2ec1fc99254#page=10), [CoreWeave, FY2025 Form 10-K, depreciation, commitments and liquidity](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm)

**Tax and financing costs.** The federal statutory rate is **21%**. FY2025 GAAP tax was **$462 million on $1.596 billion pretax**, or **28.9%**, with $505 million cash tax paid. FY2026 GAAP tax was **$229 million on $536 million pretax**, or **42.7%**, with $199 million cash paid and large note and discrete tax effects. The model uses a **24%** normalized tax charge on positive pretax income and no new loss benefit. Sourced FY2026 carryforwards include **$474 million federal, $746 million state and $3.0 billion foreign NOLs**, plus **$7 million federal and $382 million state R&D credits** and **$46 million foreign tax credits**. Usability depends on local profits, limits and expiries. The model reduces cash taxes through net deferred tax asset realization of up to **0.120 / 0.100 / 0.080 / 0.060 / 0.040** in P1–P5, capped at that year’s tax charge. The realization is a reduction in other reinvestment and appears once in owner cash flow. Cash taxes equal the tax column less the applicable release. The unusual Q1 tax recognition and excess-asset interest generate no recurring earnings. A–D charge the existing zero coupon on P1 opening debt, then assume refinancing of the economic debt balance at P1 end. Opening debt costs from P2 are **6.00% A, 6.20% B, 7.50% C and 7.00% D**. The **6.12% BBB** and **6.92% BB** corporate effective yields on November 30 are benchmarks and do not imply a PANW rating or financing commitment. Incremental debt uses `L × net investment` excluding the stock-funded purchase. The formula allows repayments while debt is outstanding. D’s positive net borrowing is modest relative to its investment, with operating cash and owner funding carrying the balance. [Palo Alto Networks, FY2026 Form 10-K, cash flows and Note 16](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm), [Q1 FY2027 Form 10-Q, Notes 9 and 14](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [ICE Data Indices via FRED, BBB effective yield, November 30 observation](https://fred.stlouisfed.org/series/BAMLC0A4CBBBEY), [ICE Data Indices via FRED, BB effective yield, November 30 observation](https://fred.stlouisfed.org/series/BAMLH0A1HYBBEY)

**Terminal persistence and capital.** I use **3.50% nominal growth** for A–D against the Federal Reserve’s September longer-run median projections of **2.0% real GDP growth** and **2.0% PCE inflation**. Modeling incremental returns gives the business an explicit cost of sustaining that growth. Routine net growth investment, such as net spend on bolt-ons and product capital beyond the expensed R&D and productive capex lines, blends from its operating ratio over the last three periods to the amount required to reconcile the terminal investment identity. As a share of terminal revenue that residual is **3.3814% A, 3.7961% B, 2.6672% C and 2.1677% D**. It reconciles terminal capex less D&A, the marginal working-capital investment and `g/R × NOPAT`. Final explicit capex is approximately **4.54%, 4.16%, 3.66% and 9.55%** of revenue in A–D. D retains both cloud delivery cost and recurring equipment replacement. The exact split between future bolt-ons and other growth assets is a material judgment. The sensitivity uses P10 for A and D and P5 for B and C as the pre-fade year. Beyond that point it holds operating margin, capex and D&A as shares of revenue and working capital as a share of incremental revenue. The no-new-borrowing case sets net debt flows, including terminal borrowing, to zero while refinancing outstanding debt. When changing `r` for C, terminal `R` follows the changed rate. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/PANW/PANW-20261202T040959Z-b5bc/workings/03-model-dcf.ps1)

**Historical return benchmark.** PANW earned **4.68% FY2026 cash-adjusted ROIC**, using $0.695 billion of EBIT at 24% normalized tax divided by average invested capital of **$11.286 billion**. FY2025 and FY2026 returns on average gross financing capital were **13.54% and 2.85%**, respectively, using FY2024–26 equity plus debt of **6.133 / 7.824 / 29.266**. FY2025 adjusted capital was only **$0.365 billion** after excess liquidity and customer-funded operating balances, which makes the older cash-adjusted percentage unstable. FY2026 includes most of the acquisition capital at year end and only partial operating results. For a conservative peer check, Fortinet’s FY2025 **$2.0847 billion** EBIT taxed at 24%, divided by its **$10.076 billion** average *total assets*, gives **15.72%**. This denominator includes liquidity and makes the figure a gross-asset return, useful as a benchmark rather than a like-for-like incremental ROIC. A’s 15% reflects repeat attachment across several products. B’s 12% is supported by narrower installed barriers. D’s 13% gives credit to the durable security business, which supplies **$58.92 billion** of P20 sales across its three security segments, and reflects compute’s weaker competitive protection and higher capital needs. [Palo Alto Networks, FY2026 Form 10-K, balance sheets and statements of operations](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm), [FY2025 Form 10-K, comparative FY2024 balance sheet](https://www.sec.gov/Archives/edgar/data/1327567/000132756725000027/panw-20250731.htm), [Fortinet, FY2025 Form 10-K, consolidated balance sheets and statements of operations](https://www.sec.gov/Archives/edgar/data/1262039/000126203926000007/ftnt-20251231.htm)

**Distressed recovery.** E assumes **$7.035 billion** of October liquidity is consumed by the time the estate is administered, leaving **$2.100 billion** in proceeds. Trade and financing receivable proceeds approximate **60% and 70%** of October balances. Equipment proceeds are **$0.300 billion** and transferable IP and contract proceeds are **$2.500 billion**, with collection rights valued separately. The latter is a distressed-sale judgment given that marketable software can retain value after the loss of an independent platform. Claims are approximate and overlap has been excluded. The **$1.100 billion** note claim uses remaining principal, as the equity option has negligible value in this case. The **$1.650 billion** trade and accrued claim is near the October current operating accruals excluding leases. The **$2.500 billion** cloud and supplier claim is a settlement judgment against more than $8 billion of commitments. Lease claims of **$0.500 billion** are below the $0.782 billion carrying liability. Customer claims of **$4.000 billion** capture only uneconomic or refundable obligations from the $14.589 billion deferred revenue balance. Other claims of **$0.500 billion** and sale costs of **$0.400 billion** are estimates. The cash burn, contract assignments, claim priority and distressed bid remain unverified. A $3.540 billion improvement in net estate proceeds would be needed before common participates. [Palo Alto Networks, Q1 FY2027 Form 10-Q, balance sheet, Notes 9–10 and Contractual Obligations](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [Broadcom, completed Symantec enterprise assets acquisition, November 2019 Form 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1730168/000119312519282605/d808250d8k.htm), [BlackBerry, Cylance assets sale, December 2024 transaction terms](https://www.sec.gov/Archives/edgar/data/1070235/000107023524000149/a2024definitiveagreementpr.htm)

## Persistence

| ID | Last period and its operating margin | What the margin rests on | Moat beyond it (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---|---|---|---:|---|
| A | P20, **26.73%** | Installed network and identity renewals, repeat paid attach, reduced duplication of selling, and recurring SBC and engineering costs through maturity. | Installed network policy and privileged-access workflows. Paid platform attachment extends the benefit in this outcome. | **15.00%** | Fortinet FY2025 **15.72%** normalized NOPAT on average total assets. |
| B | P10, **17.45%** | Stable service and support gross profit, with ongoing commissions, discounts and separate product selling costs. | Structural switching costs in deeply installed network and privileged-access deployments. | **12.00%** | Fortinet gross-asset benchmark, with a deduction for narrower attachment and lower sales leverage. |
| C | P10, **7.47%** | The remaining installed business earns positive gross profit after competitive repricing, with a smaller cost base following migration losses. | None at group scale. | **9.68%** | — |
| D | P20, **20.18%** | Durable security profits and a lower-margin compute business that covers hosting, hardware replacement, support and operating costs. | Network and privileged access carry returns in the majority security business. Compute receives no independent moat premium. | **13.00%** | Fortinet gross-asset benchmark and CoreWeave’s experience with compute capital and financing intensity. |

## Sensitivities

USD per share, floored. The first two columns use `r = 8.68%` and `r = 10.68%`, respectively.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 116.34 | 80.49 | 94.51 | 94.00, P10 |
| B | 47.27 | 35.27 | 39.66 | 33.76, P5 |
| C | 13.79 | 11.94 | 12.57 | 8.08, P5 |
| D | 103.18 | 69.30 | 81.90 | 83.77, P10 |
| E | 0.00 | 0.00 | 0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Suite consolidation | 0.40 | $95.42 |
| B | Core retention | 0.35 | $40.29 |
| C | Rival migration | 0.15 | $12.76 |
| D | Secure compute | 0.09 | $83.31 |
| E | Financial restructuring | 0.01 | $0.00 |
| | **Probability-weighted model value** | **1.00** | **$61.68** |