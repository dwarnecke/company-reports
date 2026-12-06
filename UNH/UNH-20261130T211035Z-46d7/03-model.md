**Constants** | `r = 0.0934 = 0.0493 + 0.0441` exactly | [U.S. Treasury nominal 10-year par yield, November 30, 2026, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) | [Aswath Damodaran, November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) | Valuation date **November 30, 2026** | **901.022611 million** diluted UNH shares, research proxy | **$0.000 billion** excess assets | `L = 75.831 / 181.376 = 41.80872883%` displayed, exact quotient used | USD billions except shares, rates and USD per share.

## Outcome schedules

Each period ends November 30, from 2027 through 2036. Cash flows occur at period end. The segment order is **UnitedHealthcare / Optum Health / Optum Insight / Optum Rx**. Group revenue removes intersegment sales. The period-1 growth comparison is against estimated FY2026. Thereafter, growth compares like November-ending periods.

**Schedule key.** GP is gross profit after matching intersegment cost eliminations. OH is remaining overhead before D&A and SBC. The interest, tax and NCI column gives the deductions from operating income to common net income. Investment is **D&A / capex / change in working capital / other reinvestment**, with positive changes in working capital representing uses of cash. The operating balance sheet is **working capital / net PP&E and software / other net operating assets**, funded by the last column’s **debt / total economic equity**, including minority capital. Rounding can make displayed rows differ by $0.01 billion. The decimal model in `workings/03-model-dcf.ps1` verifies the unrounded balance sheet in each period and sensitivity.

### A — Underwriting Repair

**$352.68 per share**, unfloored and floored. Pricing and benefit changes recover underlying underwriting earnings through period 6, with Optum Health improving as it renews or exits contracts. Competitive bids and higher mature service costs fade the group margin from 7.78% in period 6 to 6.92%.

| P | Segment revenue | Group revenue / growth | GP / OH / SBC | EBIT / margin | Interest / tax / NCI | Common NI | Investment | Net borrowing | Owner cash / PV | Operating balances | Debt / equity |
|---:|---|---|---|---|---|---:|---|---:|---|---|---|
| 1 | 352.26 / 92.82 / 22.51 / 161.32 | 459.47 / 3.09% | 90.39 / 58.42 / 1.03 | 26.62 / 5.79% | 3.79 / 4.79 / 0.78 | 17.25 | 4.32 / 3.82 / −0.34 / 4.37 | −0.03 | 13.70 / 12.53 | −34.46 / 12.33 / 208.32 | 75.81 / 110.39 |
| 2 | 368.30 / 95.28 / 23.52 / 168.61 | 479.69 / 4.40% | 96.55 / 60.01 / 1.08 | 31.01 / 6.47% | 3.89 / 5.70 / 0.82 | 20.62 | 4.45 / 4.01 / −1.28 / 4.56 | 1.19 | 18.97 / 15.86 | −35.74 / 13.58 / 211.18 | 76.99 / 112.04 |
| 3 | 387.59 / 100.68 / 24.75 / 176.43 | 504.58 / 5.19% | 103.09 / 62.40 / 1.14 | 34.91 / 6.92% | 3.97 / 6.81 / 0.86 | 23.28 | 4.64 / 4.29 / −1.60 / 4.79 | 1.19 | 21.62 / 16.54 | −37.34 / 14.99 / 214.21 | 78.18 / 113.69 |
| 4 | 407.40 / 106.29 / 26.02 / 184.49 | 530.16 / 5.07% | 109.55 / 65.31 / 1.19 | 38.20 / 7.20% | 4.05 / 7.51 / 0.90 | 25.73 | 4.84 / 4.51 / −1.89 / 4.95 | 1.14 | 24.15 / 16.90 | −39.23 / 16.50 / 217.32 | 79.32 / 115.27 |
| 5 | 427.68 / 112.10 / 27.30 / 192.80 | 556.40 / 4.95% | 116.26 / 68.28 / 1.25 | 41.69 / 7.49% | 4.14 / 8.26 / 0.95 | 28.34 | 5.04 / 4.73 / −1.94 / 5.10 | 1.19 | 26.69 / 17.08 | −41.17 / 18.10 / 220.50 | 80.50 / 116.92 |
| 6 | 448.41 / 118.12 / 28.60 / 201.36 | 583.27 / 4.83% | 123.24 / 71.30 / 1.31 | 45.38 / 7.78% | 4.23 / 9.05 / 0.99 | 31.11 | 5.25 / 4.96 / −1.99 / 5.25 | 1.24 | 29.38 / 17.19 | −43.16 / 19.80 / 223.76 | 81.75 / 118.65 |
| 7 | 468.43 / 123.85 / 29.84 / 209.79 | 609.25 / 4.45% | 127.65 / 74.74 / 1.37 | 46.09 / 7.57% | 4.29 / 9.20 / 1.04 | 31.57 | 5.44 / 5.15 / −1.31 / 7.08 | 2.29 | 28.38 / 15.19 | −44.47 / 21.58 / 228.77 | 84.04 / 121.84 |
| 8 | 487.54 / 129.22 / 31.01 / 218.03 | 634.08 / 4.08% | 131.70 / 78.06 / 1.43 | 46.61 / 7.35% | 4.41 / 9.28 / 1.08 | 31.84 | 5.61 / 5.33 / −1.18 / 8.78 | 3.06 | 27.58 / 13.50 | −45.65 / 23.43 / 235.42 | 87.09 / 126.10 |
| 9 | 505.56 / 134.17 / 32.11 / 226.04 | 657.55 / 3.70% | 135.37 / 81.20 / 1.48 | 46.92 / 7.14% | 4.57 / 9.32 / 1.12 | 31.91 | 5.77 / 5.49 / −1.03 / 10.30 | 3.76 | 26.68 / 11.94 | −46.69 / 25.34 / 243.53 | 90.85 / 131.33 |
| 10 | 522.31 / 138.62 / 33.11 / 233.77 | 679.41 / 3.33% | 138.60 / 84.14 / 1.53 | 47.01 / 6.92% | 4.77 / 9.29 / 1.15 | 31.79 | 5.91 / 5.64 / −0.87 / 11.62 | 4.38 | 25.70 / 10.52 | −47.56 / 27.31 / 252.91 | 95.24 / 137.43 |

### B — Care Delivery Gains

**$428.67 per share**, unfloored and floored. External care-contract growth and lower current-period utilization lift operating profit through period 6. Hiring, clinical delivery costs and competition then fade the group margin from 8.40% to 7.52%, while the larger care book requires more capital.

| P | Segment revenue | Group revenue / growth | GP / OH / SBC | EBIT / margin | Interest / tax / NCI | Common NI | Investment | Net borrowing | Owner cash / PV | Operating balances | Debt / equity |
|---:|---|---|---|---|---|---:|---|---:|---|---|---|
| 1 | 355.54 / 94.59 / 22.51 / 161.76 | 463.60 / 4.02% | 91.48 / 58.99 / 1.04 | 27.07 / 5.84% | 3.79 / 4.89 / 0.79 | 17.60 | 4.38 / 3.98 / −0.65 / 5.05 | 0.17 | 13.77 / 12.59 | −34.77 / 12.46 / 208.97 | 76.00 / 110.66 |
| 2 | 376.36 / 99.85 / 23.61 / 170.25 | 491.17 / 5.95% | 100.08 / 61.61 / 1.11 | 32.72 / 6.66% | 3.90 / 6.05 / 0.83 | 21.94 | 4.64 / 4.40 / −1.82 / 5.77 | 1.55 | 19.78 / 16.55 | −36.59 / 13.98 / 212.98 | 77.55 / 112.82 |
| 3 | 401.96 / 109.25 / 25.05 / 180.08 | 525.93 / 7.08% | 109.82 / 65.41 / 1.18 | 38.24 / 7.27% | 3.99 / 7.53 / 0.89 | 25.82 | 5.00 / 4.94 / −2.33 / 6.57 | 1.75 | 23.37 / 17.88 | −38.92 / 15.82 / 217.66 | 79.31 / 115.26 |
| 4 | 428.34 / 119.34 / 26.49 / 190.30 | 561.71 / 6.80% | 119.15 / 69.59 / 1.26 | 42.94 / 7.64% | 4.10 / 8.55 / 0.95 | 29.34 | 5.35 / 5.32 / −2.46 / 6.93 | 1.85 | 26.77 / 18.73 | −41.38 / 17.82 / 222.55 | 81.16 / 117.83 |
| 5 | 455.43 / 130.15 / 27.94 / 200.90 | 598.78 / 6.60% | 129.02 / 73.90 / 1.35 | 48.04 / 8.02% | 4.21 / 9.64 / 1.02 | 33.17 | 5.73 / 5.71 / −2.53 / 7.29 | 1.98 | 30.42 / 19.46 | −43.91 / 19.98 / 227.66 | 83.14 / 120.59 |
| 6 | 483.15 / 141.71 / 29.39 / 211.88 | 637.09 / 6.40% | 139.42 / 78.33 / 1.43 | 53.55 / 8.40% | 4.32 / 10.83 / 1.08 | 37.31 | 6.12 / 6.12 / −2.60 / 7.65 | 2.11 | 34.37 / 20.12 | −46.51 / 22.30 / 232.98 | 85.25 / 123.53 |
| 7 | 509.69 / 152.57 / 30.79 / 222.54 | 672.92 / 5.62% | 146.05 / 83.04 / 1.51 | 55.10 / 8.19% | 4.43 / 11.15 / 1.14 | 38.37 | 6.39 / 6.36 / −1.94 / 9.86 | 3.30 | 33.78 / 18.08 | −48.45 / 24.70 / 240.41 | 88.55 / 128.12 |
| 8 | 534.68 / 162.42 / 32.15 / 232.77 | 706.57 / 5.00% | 151.98 / 87.45 / 1.59 | 56.30 / 7.97% | 4.60 / 11.37 / 1.20 | 39.12 | 6.64 / 6.57 / −1.72 / 11.95 | 4.25 | 33.21 / 16.26 | −50.17 / 27.15 / 249.84 | 92.79 / 134.03 |
| 9 | 557.74 / 170.93 / 33.44 / 242.45 | 737.51 / 4.38% | 157.10 / 91.45 / 1.66 | 57.12 / 7.75% | 4.83 / 11.51 / 1.25 | 39.54 | 6.86 / 6.75 / −1.46 / 13.82 | 5.12 | 32.41 / 14.51 | −51.63 / 29.65 / 261.05 | 97.92 / 141.16 |
| 10 | 578.52 / 177.82 / 34.65 / 251.49 | 765.19 / 3.75% | 161.30 / 94.99 / 1.72 | 57.55 / 7.52% | 5.09 / 11.54 / 1.30 | 39.62 | 7.04 / 6.89 / −1.17 / 15.43 | 5.90 | 31.41 / 12.86 | −52.80 / 32.17 / 273.81 | 103.81 / 149.37 |

### C — Public Payer Reset

**$186.52 per share**, unfloored and floored. The 2028 bonus year and subsequent bids transmit the payment and coding pressure into periods 2–4. UnitedHealthcare and Optum Health shrink, and reduced claims float consumes working capital. Growth resumes on the smaller book as exits run through and continuing contracts reprice.

| P | Segment revenue | Group revenue / growth | GP / OH / SBC | EBIT / margin | Interest / tax / NCI | Common NI | Investment | Net borrowing | Owner cash / PV | Operating balances | Debt / equity |
|---:|---|---|---|---|---|---:|---|---:|---|---|---|
| 1 | 347.11 / 91.93 / 22.39 / 160.15 | 454.54 / 1.99% | 87.95 / 57.85 / 1.02 | 24.78 / 5.45% | 3.83 / 4.40 / 0.77 | 15.78 | 4.30 / 3.82 / 0.71 / 4.95 | 0.67 | 11.26 / 10.30 | −33.41 / 12.35 / 208.91 | 76.50 / 111.35 |
| 2 | 345.12 / 89.43 / 23.16 / 163.26 | 457.45 / 0.64% | 85.81 / 57.46 / 1.03 | 23.03 / 5.04% | 4.19 / 3.96 / 0.78 | 14.11 | 4.28 / 3.87 / 1.73 / 5.15 | 2.70 | 10.35 / 8.66 | −31.68 / 13.57 / 212.43 | 79.20 / 115.11 |
| 3 | 333.64 / 85.83 / 24.05 / 163.78 | 449.25 / −1.79% | 81.36 / 55.99 / 1.01 | 20.18 / 4.49% | 4.59 / 3.43 / 0.76 | 11.39 | 4.18 / 3.86 / 2.48 / 5.17 | 3.06 | 7.13 / 5.45 | −29.20 / 14.84 / 216.01 | 82.27 / 119.38 |
| 4 | 329.64 / 84.41 / 24.99 / 166.22 | 445.51 / −0.83% | 82.63 / 55.46 / 1.00 | 22.07 / 4.95% | 4.74 / 3.81 / 0.76 | 12.75 | 4.10 / 3.79 / 0.84 / 4.68 | 2.18 | 9.73 / 6.80 | −28.36 / 16.08 / 219.13 | 84.44 / 122.41 |
| 5 | 332.74 / 85.01 / 26.00 / 170.64 | 450.56 / 1.13% | 85.38 / 56.00 / 1.01 | 24.27 / 5.39% | 4.84 / 4.27 / 0.77 | 14.39 | 4.10 / 3.78 / 0.28 / 4.28 | 1.77 | 11.92 / 7.62 | −28.09 / 17.33 / 221.85 | 86.22 / 124.87 |
| 6 | 343.04 / 87.64 / 27.08 / 177.16 | 464.54 / 3.10% | 89.71 / 57.59 / 1.05 | 26.89 / 5.79% | 4.91 / 4.83 / 0.79 | 16.35 | 4.18 / 3.86 / −0.25 / 3.95 | 1.41 | 14.39 / 8.42 | −28.34 / 18.59 / 224.21 | 87.63 / 126.84 |
| 7 | 353.40 / 90.29 / 28.11 / 183.62 | 478.44 / 2.99% | 92.40 / 59.42 / 1.08 | 27.66 / 5.78% | 4.97 / 4.99 / 0.81 | 16.88 | 4.25 / 3.94 / −0.73 / 4.54 | 1.46 | 14.85 / 7.95 | −29.07 / 19.89 / 227.14 | 89.09 / 128.87 |
| 8 | 363.82 / 92.96 / 29.09 / 189.99 | 492.30 / 2.90% | 95.06 / 61.24 / 1.11 | 28.41 / 5.77% | 5.03 / 5.14 / 0.84 | 17.39 | 4.31 / 4.01 / −0.72 / 5.16 | 1.73 | 14.98 / 7.33 | −29.78 / 21.23 / 230.66 | 90.82 / 131.29 |
| 9 | 374.28 / 95.64 / 30.01 / 196.25 | 506.09 / 2.80% | 97.67 / 63.04 / 1.14 | 29.12 / 5.75% | 5.11 / 5.28 / 0.86 | 17.87 | 4.37 / 4.09 / −0.71 / 5.81 | 2.02 | 15.06 / 6.74 | −30.49 / 22.61 / 234.82 | 92.84 / 134.10 |
| 10 | 384.77 / 98.33 / 30.85 / 202.36 | 519.78 / 2.70% | 100.23 / 64.83 / 1.17 | 29.81 / 5.74% | 5.20 / 5.41 / 0.88 | 18.31 | 4.42 / 4.16 / −0.69 / 6.49 | 2.31 | 15.09 / 6.18 | −31.19 / 24.03 / 239.63 | 95.16 / 137.32 |

### D — Pharmacy Unbundling

**$299.18 per share**, unfloored and floored. The Rx revenue decline spans successive client renewals, with less specialty volume and lower retained pricing contribution. Explicit fees and utilization growth stabilize the smaller business. Rx ends at a 2.65% segment margin, compared with 4.10% in A.

| P | Segment revenue | Group revenue / growth | GP / OH / SBC | EBIT / margin | Interest / tax / NCI | Common NI | Investment | Net borrowing | Owner cash / PV | Operating balances | Debt / equity |
|---:|---|---|---|---|---|---:|---|---:|---|---|---|
| 1 | 352.26 / 92.82 / 22.51 / 159.87 | 458.90 / 2.96% | 90.20 / 58.42 / 1.03 | 26.41 / 5.75% | 3.79 / 4.75 / 0.78 | 17.09 | 4.34 / 3.86 / −0.30 / 4.36 | 0.00 | 13.50 / 12.35 | −34.42 / 12.36 / 208.31 | 75.83 / 110.42 |
| 2 | 368.30 / 95.28 / 23.52 / 156.96 | 472.74 / 3.02% | 94.74 / 60.41 / 1.06 | 28.80 / 6.09% | 4.00 / 5.21 / 0.80 | 18.79 | 4.47 / 4.09 / −0.09 / 4.73 | 1.78 | 16.31 / 13.64 | −34.51 / 13.68 / 211.34 | 77.61 / 112.90 |
| 3 | 387.59 / 100.68 / 24.75 / 146.15 | 488.23 / 3.28% | 99.02 / 62.75 / 1.10 | 30.53 / 6.25% | 4.23 / 5.79 / 0.83 | 19.69 | 4.64 / 4.39 / −0.15 / 5.13 | 1.98 | 16.94 / 12.96 | −34.66 / 15.20 / 214.70 | 79.59 / 115.65 |
| 4 | 407.40 / 106.29 / 26.02 / 140.40 | 508.06 / 4.06% | 104.29 / 64.95 / 1.14 | 33.43 / 6.58% | 4.34 / 6.40 / 0.86 | 21.83 | 4.76 / 4.52 / −1.24 / 5.08 | 1.51 | 19.73 / 13.81 | −35.90 / 16.77 / 217.97 | 81.09 / 117.75 |
| 5 | 427.68 / 112.10 / 27.30 / 139.07 | 530.08 / 4.33% | 110.11 / 67.43 / 1.19 | 36.59 / 6.90% | 4.42 / 7.08 / 0.90 | 24.19 | 4.89 / 4.66 / −1.38 / 5.04 | 1.43 | 22.20 / 14.20 | −37.28 / 18.40 / 221.15 | 82.53 / 119.74 |
| 6 | 448.41 / 118.12 / 28.60 / 141.98 | 554.14 / 4.54% | 116.48 / 70.15 / 1.25 | 40.04 / 7.22% | 4.50 / 7.82 / 0.94 | 26.78 | 5.04 / 4.82 / −1.51 / 4.99 | 1.36 | 24.88 / 14.56 | −38.79 / 20.10 / 224.22 | 83.89 / 121.64 |
| 7 | 468.43 / 123.85 / 29.84 / 145.21 | 577.93 / 4.29% | 120.60 / 73.42 / 1.30 | 40.67 / 7.04% | 4.56 / 7.94 / 0.98 | 27.18 | 5.22 / 4.97 / −1.23 / 6.29 | 2.01 | 24.38 / 13.05 | −40.02 / 21.83 / 228.53 | 85.90 / 124.44 |
| 8 | 487.54 / 129.22 / 31.01 / 148.78 | 600.77 / 3.95% | 124.44 / 76.56 / 1.35 | 41.14 / 6.85% | 4.66 / 8.03 / 1.02 | 27.44 | 5.38 / 5.11 / −1.13 / 7.53 | 2.56 | 23.87 / 11.68 | −41.15 / 23.61 / 234.02 | 88.47 / 128.01 |
| 9 | 505.56 / 134.17 / 32.11 / 152.69 | 622.47 / 3.61% | 127.94 / 79.57 / 1.40 | 41.45 / 6.66% | 4.79 / 8.07 / 1.06 | 27.54 | 5.52 / 5.23 / −1.02 / 8.68 | 3.08 | 23.25 / 10.41 | −42.17 / 25.41 / 240.60 | 91.54 / 132.29 |
| 10 | 522.31 / 138.62 / 33.11 / 156.99 | 642.80 / 3.27% | 131.09 / 82.40 / 1.45 | 41.59 / 6.47% | 4.94 / 8.06 / 1.09 | 27.49 | 5.66 / 5.34 / −0.90 / 9.71 | 3.55 | 22.55 / 9.23 | −43.07 / 27.24 / 248.16 | 95.10 / 137.24 |

### E — Claims Network Erosion

**$319.87 per share**, unfloored and floored. Competing routes take external Insight volume after implementation and renewal. Lower throughput weakens fixed-cost absorption. Insight’s remaining software, services and finance businesses support modest later growth and a 16.10% segment margin, compared with 20.90% in A.

| P | Segment revenue | Group revenue / growth | GP / OH / SBC | EBIT / margin | Interest / tax / NCI | Common NI | Investment | Net borrowing | Owner cash / PV | Operating balances | Debt / equity |
|---:|---|---|---|---|---|---:|---|---:|---|---|---|
| 1 | 352.26 / 92.82 / 22.33 / 161.32 | 459.41 / 3.08% | 90.30 / 58.36 / 1.03 | 26.56 / 5.78% | 3.79 / 4.78 / 0.78 | 17.21 | 4.34 / 3.95 / −0.33 / 4.37 | 0.02 | 13.59 / 12.43 | −34.46 / 12.45 / 208.31 | 75.85 / 110.45 |
| 2 | 368.30 / 95.28 / 22.18 / 168.61 | 478.71 / 4.20% | 95.60 / 59.90 / 1.08 | 30.03 / 6.27% | 3.96 / 5.47 / 0.81 | 19.78 | 4.60 / 4.31 / −1.09 / 4.91 | 1.48 | 17.72 / 14.82 | −35.54 / 13.91 / 211.47 | 77.33 / 112.50 |
| 3 | 387.59 / 100.68 / 21.29 / 176.43 | 502.36 / 4.94% | 100.87 / 62.00 / 1.13 | 32.82 / 6.53% | 4.14 / 6.31 / 0.85 | 21.52 | 4.92 / 4.77 / −1.38 / 5.53 | 1.67 | 19.19 / 14.68 | −36.92 / 15.63 / 215.12 | 79.00 / 114.83 |
| 4 | 407.40 / 106.29 / 20.76 / 184.49 | 527.17 / 4.94% | 106.56 / 64.50 / 1.19 | 35.75 / 6.78% | 4.23 / 6.93 / 0.90 | 23.69 | 5.13 / 4.94 / −1.74 / 5.54 | 1.51 | 21.59 / 15.11 | −38.66 / 17.38 / 218.71 | 80.51 / 116.93 |
| 5 | 427.68 / 112.10 / 20.56 / 192.80 | 552.74 / 4.85% | 112.63 / 67.13 / 1.24 | 38.91 / 7.04% | 4.31 / 7.61 / 0.94 | 26.05 | 5.34 / 5.10 / −1.78 / 5.53 | 1.47 | 24.01 / 15.37 | −40.44 / 19.17 / 222.21 | 81.97 / 118.97 |
| 6 | 448.41 / 118.12 / 20.68 / 201.36 | 579.04 / 4.76% | 119.08 / 69.89 / 1.30 | 42.32 / 7.31% | 4.39 / 8.35 / 0.98 | 28.60 | 5.56 / 5.27 / −1.83 / 5.50 | 1.41 | 26.63 / 15.59 | −42.27 / 21.00 / 225.60 | 83.39 / 120.94 |
| 7 | 468.43 / 123.85 / 20.90 / 209.79 | 604.68 / 4.43% | 123.07 / 73.10 / 1.36 | 42.90 / 7.09% | 4.46 / 8.46 / 1.03 | 28.95 | 5.71 / 5.43 / −1.27 / 6.91 | 2.24 | 25.83 / 13.83 | −43.54 / 22.88 / 230.33 | 85.63 / 124.05 |
| 8 | 487.54 / 129.22 / 21.20 / 218.03 | 629.23 / 4.06% | 126.79 / 76.21 / 1.42 | 43.31 / 6.88% | 4.58 / 8.52 / 1.07 | 29.14 | 5.85 / 5.57 / −1.14 / 8.21 | 2.84 | 25.19 / 12.33 | −44.68 / 24.82 / 236.32 | 88.46 / 128.00 |
| 9 | 505.56 / 134.17 / 21.60 / 226.04 | 652.47 / 3.69% | 130.19 / 79.19 / 1.47 | 43.57 / 6.68% | 4.73 / 8.54 / 1.11 | 29.18 | 5.97 / 5.69 / −1.00 / 9.36 | 3.38 | 24.47 / 10.96 | −45.67 / 26.81 / 243.41 | 91.84 / 132.71 |
| 10 | 522.31 / 138.62 / 22.09 / 233.77 | 674.17 / 3.33% | 133.24 / 82.01 / 1.52 | 43.65 / 6.47% | 4.91 / 8.52 / 1.15 | 29.07 | 6.07 / 5.80 / −0.85 / 10.36 | 3.86 | 23.69 / 9.70 | −46.52 / 28.85 / 251.46 | 95.71 / 138.09 |

### F — Capital Distress

**$0.00 per share**, versus **−$20.10 per share unfloored**. The middle case assumes creditor-led resolution at the end of period 3, with no interim common distributions. It uses the latest filed asset and liability balances as a proxy for the estate. The asset realization rates are judgments, and the filing does not provide a legal-entity liquidation schedule. The sale of Cigna’s Medicare businesses to HCSC supports assigning some transfer value to a regulated franchise. Changes in statutory surplus affected that deal’s consideration, reinforcing the importance of the claims ahead of parent equity. [UnitedHealth Group, Q3 2026 Form 10-Q, balance sheet and Note 7][q26], [Cigna, Q1 2025 Form 10-Q, HCSC transaction](https://www.sec.gov/Archives/edgar/data/1739940/000173994025000021/ci-20250331.htm).

| Recovery waterfall | Filed base | Realization assumption | Recovery or claim |
|---|---:|---:|---:|
| Cash and short- and long-term investments | 86.613 | 97% | 84.01 |
| Receivables, prepaids and other assets | 81.868 | 85% | 69.59 |
| Net property, equipment and software | 10.950 | 60% | 6.57 |
| Goodwill and other intangibles, proxy for franchise realization | 133.351 | 25% | 33.34 |
| **Total recovered assets** | **312.782** | | **193.51** |
| Filed liabilities, including seller consideration | 207.237 | 100% | 207.24 |
| Minority interests at subsidiary level | 7.449 | 100% book proxy | 7.45 |
| Resolution costs | | $2.50 billion | 2.50 |
| **Unfloored residual at resolution** | | | **−23.68** |

### Terminal schedules for A–E

Period 11 holds period-10 operating margin and capex, D&A and working-capital ratios. Its interest charge uses opening funded debt and the period-10 blended borrowing rate. The prescribed terminal net investment is `(g / R) × NOPAT₁₁`. Other reinvestment supplies the residual after capex, D&A and the working-capital change. Terminal cash then grows at `g` under the prescribed Gordon calculation. This treats period-11 cash as the base of the perpetuity. A separate post-period-11 debt maturity schedule would imply a different path for interest and cash flow.

| ID | `g` | `g/R` | P11 revenue / EBIT / NOPAT | P11 interest / common NI | P11 D&A / capex / WC change / other | P11 net investment / net borrowing | P11 owner cash | Terminal value | PV P1–10 / PV terminal |
|---|---:|---:|---|---|---|---|---:|---:|---|
| A | 3.00% | 28.57% | 699.79 / 48.42 / 37.77 | 5.00 / 32.68 | 6.09 / 5.81 / −1.43 / 12.50 | 10.79 / 4.51 | 26.40 | 416.42 | 147.26 / 170.51 |
| B | 3.30% | 31.43% | 790.44 / 59.45 / 46.37 | 5.40 / 40.81 | 7.27 / 7.11 / −1.74 / 16.47 | 14.57 / 6.09 | 32.33 | 535.34 | 167.04 / 219.20 |
| C | 2.50% | 23.81% | 532.77 / 30.56 / 23.83 | 5.33 / 18.77 | 4.53 / 4.26 / −0.78 / 6.72 | 5.67 / 2.37 | 15.47 | 226.15 | 75.46 / 92.60 |
| D | 2.75% | 26.19% | 660.48 / 42.73 / 33.33 | 5.14 / 28.20 | 5.81 / 5.48 / −1.18 / 10.24 | 8.73 / 3.65 | 23.12 | 350.88 | 125.90 / 143.67 |
| E | 2.85% | 27.14% | 693.39 / 44.90 / 35.02 | 5.12 / 29.85 | 6.24 / 5.96 / −1.33 / 11.11 | 9.50 / 3.97 | 24.31 | 374.65 | 134.81 / 153.40 |

## Material assumptions and evidence

All external sources were retrieved November 30, 2026. Forecast inputs are judgments unless identified as filed or derived. The model keeps the six weigh-stage outcomes and probabilities.

### Opening period, cash and liability classification

- **Period 1, A–E.** The model adds December 2026 to January–November 2027. The nine months to September are filed. Estimated Q4 segment revenue is **82.50 / 22.80 / 5.70 / 40.50**, with affiliated shares of **0% / 62% / 63.5% / 60.5%**, direct-cost ratios of **88.5% / 83.8% / 58.2% / 91.0%**, and operating margins of **0.55% / 1.00% / 19.00% / 4.60%**. This yields Q4 group revenue of **$109.24 billion** and normalized EBIT of **$3.63 billion**. Estimated FY2026 group revenue is **$445.69 billion**. The Q4 run rate is below Q3’s $112.694 billion of sales and $6.265 billion of adjusted operating earnings. I allow for a smaller insurance book, fourth-quarter benefit-cost seasonality and less favorable claims development. Last year’s adjusted Q4 EBIT was $3.132 billion. The modeled **$1.93 billion** Q4 common income plus reported nine-month income gives **$17.81 billion**, a mixed actual-and-normalized bridge near the October guidance floor of **more than $17.65 billion** of full-year GAAP common income. The modeled Q4 does not carry forward the Q3 portfolio gains. This is an earnings check across different accounting bases. [UnitedHealth Group, Q3 2026 results, pp. 9, 12–13 and 16][er26], [UnitedHealth Group, FY2025 results, pp. 16 and 19][er25], [Humana, Q3 2026 Form 10-Q, MD&A, within-year Medicare benefit-cost pattern][hum].

- **Calendar and opening cash, A–E.** December uses one-third of the Q4 estimate. January–November uses eleven-twelfths of the FY2027 driver estimate because monthly plan economics are unavailable. Estimated Q4 D&A, capex, working-capital investment and other investment are **1.10 / 1.05 / 0.10 / 1.05**. The October–November bridge brings **$0.73 billion** of net investment and **$1.29 billion** of common earnings into the opening balance, leaving approximately **$0.55 billion** of retained operating liquidity. No net parent debt change is estimated for those unreported months. The November dividend announcement specifies a December 7 record date and December 15 payment date. It falls within period 1 and is part of the owner distribution, so it is counted once. At September the company identified **$1.20 billion** of cash available for general use. I retain all of it as minimum liquidity given near-term commitments and limited access to subsidiary cash. The pre-valuation stub liquidity is also retained in operating assets. The resulting **zero excess asset** balance means there is no excess-asset income to remove. Any genuinely distributable November cash above this assumption would increase opening equity value. [UnitedHealth Group, Q3 2026 Form 10-Q, Statements of Cash Flows, Item 2 Liquidity and Note 7][q26], [UnitedHealth Group, November 4, 2026 dividend announcement, issuer release distributed by MarketScreener](https://www.marketscreener.com/news/unitedhealth-group-board-authorizes-payment-of-quarterly-dividend-ce785fdfda89f324).

- **Operating balance sheet, A–E.** September core working capital is **−$34.189 billion**, from receivables of **$20.543 billion** and other receivables of **$27.577 billion**, less medical costs payable of **$39.352 billion**, accounts payable and accruals of **$39.560 billion**, and unearned revenue of **$3.397 billion**. Net PP&E and software are **$10.950 billion**. Other net operating assets of **$204.615 billion** reconcile the balance and include prepaids, goodwill, intangibles, regulatory assets and other operating accounts. I allocate the separately modeled seller payable out of the residual nondebt liability pool because its exact balance-sheet line is undisclosed. The November opening amounts are **−34.12 / 11.20 / 205.59** on the asset side and **75.83 / 106.83** in debt and equity. PP&E rolls by capex less **62% of D&A**, based on approximately $2.7 billion of property depreciation and software amortization within FY2025 D&A of $4.361 billion. Other net assets roll by other investment less remaining amortization. Minority earnings are assumed paid out, leaving minority capital constant in the roll. Economic equity rolls by common income less owner cash, with SBC treated as a compensation cost borne by owners at a fixed share count. [UnitedHealth Group, Q3 2026 Form 10-Q, balance sheet and Note 7][q26], [UnitedHealth Group, FY2025 Form 10-K, Notes 5–6 and 10–11][k25].

- **Operating liabilities, A–E.** Claims, trade accruals, unearned revenue and operating tax balances are operating. Operating lease assets and liabilities remain paired in operating capital and lease expense remains in overhead. Finance leases and other funded financing obligations stay with reported debt where included. Employee retirement and pension-related obligations are operating. Funded deferred compensation stays with its matching investments. Bank deposits, customer funds and any asset-specific facilities are operating and netted against the associated loan or investment assets in the other operating pool. FY2025 HSA and brokered CD deposits were **$13.9 billion and $1.6 billion**. Their September balances are not separately modeled because the quarterly disclosures aggregate them. Redeemable minority interests are minority capital. Contingent repurchase and purchase options affect cash when triggered. No incremental option exercise or quantified standalone legal settlement is assumed. C incorporates recurring reimbursement and compliance effects in its underwriting economics. [UnitedHealth Group, FY2025 Form 10-K, Notes 2, 8 and 10–12][k25], [UnitedHealth Group, Q3 2026 Form 10-Q, balance sheet and Notes 5–7][q26].

### Revenue and margin drivers

The four entries in each cell are percentages for **periods 1, 3, 6 and 10**. The model interpolates each input linearly for the intervening periods. In period 1 the entries describe the annual FY2027 inputs before the calendar bridge. Each subsequent segment revenue is prior-period revenue multiplied by `(1 + volume) × (1 + price/mix)`. Volume means weighted covered lives and administration for UnitedHealthcare, patient and service volume for Optum Health, transaction and contract volume for Optum Insight, and adjusted-script or serviced-volume equivalents for Optum Rx. The price/mix term captures changes in yield, including acuity, drug mix and fee structure.

Direct costs and overhead are expressed as shares of gross segment revenue. Direct costs represent medical care, dispensing or direct service delivery. Overhead includes sales, administration, product and development expense, D&A and SBC. Group GP removes affiliated revenue and corresponding direct cost. The filings give segment total costs but no comparable standalone R&D or direct-cost split, so the split is a modeling judgment. Underlying ordinary development remains in overhead, and qualifying internal software investment remains in capex. Group SBC is **0.225% of revenue**, near the trailing $1.019 billion against $449.662 billion of sales. [UnitedHealth Group, FY2025 Form 10-K, Items 1 and 7, Statements of Operations and Cash Flows, and Notes 2, 11 and 15][k25], [UnitedHealth Group, Q3 2026 Form 10-Q, Notes 4 and 9 and segment MD&A][q26].

| Scope | Segment | Volume | Price/mix | Direct cost | Total overhead |
|---|---|---|---|---|---|
| A and default for B–E | UnitedHealthcare | −0.8 / 0.9 / 1.4 / 0.5 | 4.7 / 4.3 / 3.4 / 2.8 | 85.35 / 85.0 / 84.6 / 85.1 | 10.75 / 10.5 / 10.3 / 10.2 |
| A and default for B–E | Optum Health | −4.0 / 1.8 / 2.0 / 0.6 | 3.8 / 3.8 / 3.3 / 2.7 | 82.0 / 81.0 / 80.0 / 80.8 | 15.0 / 14.5 / 14.4 / 14.9 |
| A and default for B–E | Optum Insight | 1.4 / 2.5 / 2.2 / 0.8 | 2.2 / 2.7 / 2.5 / 2.3 | 58.0 / 57.0 / 56.5 / 57.2 | 22.0 / 21.4 / 21.0 / 21.9 |
| A and default for B–E | Optum Rx | 0.1 / 1.0 / 1.2 / 0.8 | 4.3 / 3.6 / 3.2 / 2.6 | 91.6 / 91.4 / 91.0 / 91.45 | 4.3 / 4.3 / 4.3 / 4.45 |
| B | UnitedHealthcare | 0.2 / 2.3 / 2.4 / 0.9 | 4.7 / 4.4 / 3.6 / 2.8 | 85.3 / 84.7 / 84.1 / 84.7 | As A |
| B | Optum Health | −2.0 / 5.0 / 5.0 / 1.1 | 3.8 / 4.2 / 3.7 / 2.9 | 81.9 / 79.8 / 78.3 / 79.5 | 15.0 / 14.9 / 14.7 / 14.6 |
| B | Optum Insight | 1.4 / 3.2 / 2.6 / 1.2 | 2.2 / 2.8 / 2.5 / 2.4 | As A | As A |
| B | Optum Rx | 0.4 / 2.0 / 2.0 / 1.0 | 4.3 / 3.7 / 3.4 / 2.7 | As A | As A |
| C | UnitedHealthcare | −2.0 / −5.5 / −0.2 / 0.1 | 4.3 / 2.3 / 3.3 / 2.7 | 85.65 / 87.0 / 86.35 / 86.3 | 10.75 / 10.65 / 10.55 / 10.5 |
| C | Optum Health | −5.0 / −6.0 / 0.0 / 0.3 | 3.8 / 2.1 / 3.1 / 2.5 | 82.5 / 84.2 / 82.7 / 82.7 | 15.1 / 15.3 / 14.9 / 14.5 |
| C | Optum Insight | 0.8 / 1.4 / 1.8 / 0.7 | 2.2 / 2.4 / 2.3 / 2.1 | As A | As A |
| C | Optum Rx | −0.6 / −2.6 / 0.8 / 0.6 | 4.2 / 3.0 / 3.0 / 2.5 | As A | 4.35 / 4.5 / 4.45 / 4.45 |
| D | Optum Rx | −0.5 / −4.5 / −0.2 / 0.5 | 3.9 / −2.5 / 2.3 / 2.3 | 91.65 / 92.4 / 92.0 / 92.05 | 4.35 / 5.4 / 5.1 / 5.3 |
| E | Optum Insight | 0.7 / −4.5 / −0.5 / 0.3 | 2.0 / 0.5 / 1.1 / 2.0 | 58.1 / 60.4 / 60.0 / 60.1 | 22.0 / 24.3 / 23.7 / 23.8 |

**Affiliate shares.** The default percentages are **0 / 62 / 63.5 / 60.5**, based on the filed nine-month 2026 affiliate mix. B’s Health share moves **62 / 60 / 58 / 58** as external contracts scale. C’s Health, Insight and Rx shares move **61.6 / 58 / 58 / 59**, **63.5 / 62 / 62 / 62**, and **60 / 57 / 58 / 59**, respectively, with a smaller internal public-plan book. D’s Rx share moves **60.5 / 63.5 / 64.5 / 64.5**, and E’s Insight share moves **63.5 / 68 / 70 / 69**, as the affected segments lose more third-party than affiliated business. These are gross segment mix assumptions. The corresponding internal sales and costs are eliminated in the consolidated schedules. [UnitedHealth Group, Q3 2026 Form 10-Q, Note 9, nine-month unaffiliated and affiliated revenue columns][q26].

**Why the margins and growth paths differ.**

- **A.** FY2025 group margin was 4.24%, versus 8.07% in FY2024, and the trailing margin was 5.32%. A improves as benefits, pricing and current claims realign, with the strongest growth as risk retention and care renewals recover. Operating leverage lowers overhead ratios into period 6. Mature bids, rising service costs and the expense of competing in pharmacy and claims infrastructure limit the retained gains. Period-10 segment margins are **4.70% / 4.30% / 20.90% / 4.10%**, consistent with a repair that leaves room for competitive pressure. [UnitedHealth Group, FY2025 Form 10-K, Item 7 and Note 15][k25], [UnitedHealth Group, Q1 2026 results, p. 14, segment recast][recast], [UnitedHealth Group, Q3 2026 Form 10-Q, Item 2][q26].
- **B.** Clinical net savings and third-party renewals drive the faster Health volume through period 6 and improve the insurer’s direct-cost ratio. Higher clinical and technology spend absorbs part of the savings. Health’s modeled margin peaks at **7.00%** and settles at **5.90%**. Its own recast FY2024 margin was **6.67%**. CMS accountable-care results and Humana’s CenterWell investment support the mechanism, while their contract economics differ from Optum’s. Alignment’s reported medical-cost pressure supports limiting the retained benefit and fading volume as attractive cohorts become harder to add. [UnitedHealth Group, Q1 2026 results, p. 14][recast], [CMS, 2025 Shared Savings results, financial results and method](https://www.cms.gov/newsroom/fact-sheets/medicare-shared-savings-program-accountable-care-organizations-performance-year-2025-financial), [Humana, Q3 2026 Form 10-Q, CenterWell and strategic joint venture][hum], [Alignment Healthcare, Q3 2026 results, operating highlights](https://www.sec.gov/Archives/edgar/data/1832466/000117184326006971/exh_991.htm).
- **C.** Rate and risk restrictions hit receipts while care costs and infrastructure take longer to adjust. Contract exits temporarily raise the medical-cost burden on the remaining mix. Commercial and third-party services support the later recovery. UnitedHealthcare and Health settle at **3.20% and 2.80%** margins. The final rate announcement is a partial offset, while current diagnosis restrictions, targeted audits and the Stars dispute justify a distinct downside. Humana’s disclosed quality-bonus pressure shows the effect can reach underwriting results even with continued volume. [CMS, 2027 MA and Part D Rate Announcement, Net Impact and diagnosis sources](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-rate-announcement), [HHS OIG, UnitedHealthcare Texas H0609 audit, findings and auditee response](https://oig.hhs.gov/reports/all/2026/medicare-advantage-compliance-audit-of-specific-diagnosis-codes-that-unitedhealthcare-benefits-of-texas-inc-contract-h0609-submitted-to-cms/), [UnitedHealth v. CMS, November 19 complaint, ¶¶ 8–11 and requested relief](https://litigationtracker.law.georgetown.edu/wp-content/uploads/2026/11/UHG_2026.11.19_COMPLAINT.pdf), [Humana, Q3 2026 Form 10-Q, Insurance benefit ratio][hum].
- **D and E.** D applies a fall in gross revenue per serviced unit as some specialty volume and pricing authority depart. It keeps administrative expense sticky through renewal and conversion. UnitedHealth’s FY2025 Rx operating margin was about **4.0% adjusted**, a starting reference for the modeled decline. E assumes actual traffic loss and fee competition, with a higher overhead ratio from smaller throughput and continued security expense. Waystar reported faster wins and implementations after a competitor outage. The CMS attachment standard supports the switching mechanism for that part of the workflow. The scale of sustained switching is a judgment. [UnitedHealth Group, FY2025 results, p. 16][er25], [UnitedHealth Group, Q2 2026 results, p. 6, Optum Rx](https://www.sec.gov/Archives/edgar/data/731766/000073176626000191/earningsrelease2q26_7152.htm), [FTC, insulin docket, Optum withdrawal and peer agreements](https://www.ftc.gov/legal-library/browse/cases-proceedings/221-0114-caremark-rx-zinc-health-services-et-al-matter-insulin), [Waystar, Q3 2026 Form 10-Q, MD&A, Net Revenue Retention](https://www.sec.gov/Archives/edgar/data/1990354/000199035426000041/way-20260930.htm), [CMS, claims-attachments final rule, scope and compliance](https://www.cms.gov/newsroom/fact-sheets/administrative-simplification-adoption-standards-health-care-claims-attachments-transactions).

### Reinvestment, taxes, financing and valuation

The table gives percentages for **periods 1 / 3 / 6 / 10**. WC is an ending balance as a percentage of sales. Cash investment is the change in that balance. Capex and D&A use those percentages of revenue, with the period-1 December amounts replaced by their fiscal stub. The “other” percentages are the starting investment allowances. In periods 7–10 the model weights those allowances against the investment required by `g/R`, with weights of **25% / 50% / 75% / 100%** on the latter. That leaves period-10 net investment at `g/R × NOPAT₁₀`. The largest uncertain component is how much of this late reinvestment takes the form of statutory capital, net lending, acquired intangibles or other productive assets.

| ID | Ending WC / revenue | Capex / revenue | D&A / revenue | Other investment allowance / revenue before transition | Opening funded debt interest rate |
|---|---|---|---|---|---|
| A | −7.50 / −7.40 / −7.40 / −7.00 | 0.82 / 0.85 / 0.85 / 0.83 | 0.935 / 0.920 / 0.900 / 0.870 | 0.95 / 0.95 / 0.90 / 0.90 | 5.10 / 5.15 / 5.25 / 5.25 |
| B | −7.50 / −7.40 / −7.30 / −6.90 | 0.85 / 0.94 / 0.96 / 0.90 | 0.940 / 0.950 / 0.960 / 0.920 | 1.10 / 1.25 / 1.20 / 1.15 | 5.10 / 5.15 / 5.20 / 5.20 |
| C | −7.35 / −6.50 / −6.10 / −6.00 | 0.83 / 0.86 / 0.83 / 0.80 | 0.940 / 0.930 / 0.900 / 0.850 | 1.10 / 1.15 / 0.85 / 0.79 | 5.15 / 5.80 / 5.70 / 5.60 |
| D | −7.50 / −7.10 / −7.00 / −6.70 | 0.83 / 0.90 / 0.87 / 0.83 | 0.940 / 0.950 / 0.910 / 0.880 | 0.95 / 1.05 / 0.90 / 0.85 | 5.10 / 5.45 / 5.45 / 5.40 |
| E | −7.50 / −7.35 / −7.30 / −6.90 | 0.85 / 0.95 / 0.91 / 0.86 | 0.940 / 0.980 / 0.960 / 0.900 | 0.95 / 1.10 / 0.95 / 0.90 | 5.10 / 5.35 / 5.35 / 5.35 |

- **Capital spending and operating float, A–E.** FY2023–25 capex was **$3.386 / $3.499 / $3.622 billion**, and trailing capex was **$3.369 billion**. D&A was **$3.972 / $4.099 / $4.361 billion**, and **$4.259 billion** trailing. The period-10 ratios keep capex close to the company’s own history and allow acquisition amortization to fade relative to sales. Reported trailing working-capital investment released **$3.832 billion** of cash under research’s broader cash-flow definition. Government payment timing and receivable sales helped that result. I anchor working capital to the filed operating balances and use a narrower cash release as the book grows. C loses the most float as insured volume contracts. Trailing acquisition cash plus ordinary net loan investment was **$4.370 billion** before associated funding changes. It anchors the pre-transition other-investment allowance. B adds care capacity and regulatory capital, D adds pharmacy conversion costs that qualify for capitalization, and E adds software and security investment. Expensed conversion and security work remain in operating costs. [UnitedHealth Group, FY2025 Form 10-K, cash flows and Notes 5–6][k25], [UnitedHealth Group, Q3 2026 Form 10-Q, cash flows, Note 1 and Liquidity][q26], [Humana, Q3 2026 Form 10-Q, primary-care joint venture][hum].

- **Taxes and minority earnings, A–E.** The forecast charges **21%** in periods 1–2 and **22%** thereafter, including terminal NOPAT. Filed effective rates were **20.5% in FY2023, 24.1% in FY2024, 12.9% in FY2025 and 19.6% in nine months 2026**. Cash taxes divided by reported pretax earnings were **20.88%, 23.02% and 25.27%** for FY2023–25, using **$6.078 / $4.620 / $3.714 billion** paid and **$29.112 / $20.071 / $14.697 billion** pretax. The federal statutory rate is 21%. The forecast allows for net state taxes and foreign mix. The **$566 million** FY2025 deferred tax asset for U.S. loss carryforwards has uncertain timing and utilization. I assign no incremental separately valued tax shield or future credits. Minority earnings are **0.17% of revenue**, anchored to trailing minority earnings of **$785 million**. [UnitedHealth Group, FY2025 Form 10-K, cash-flow supplement and Note 9][k25], [UnitedHealth Group, Q3 2026 Form 10-Q, Statements of Operations][q26], [IRS, Form 1120 instructions, Schedule J line 1a](https://www.irs.gov/instructions/i1120).

- **Financing, A–E.** The latest funded debt is **$74.331 billion**, and financing includes the **$1.500 billion** deferred purchase installment. Invested capital is that **$75.831 billion** of financing plus **$104.129 billion** of equity and **$1.416 billion** of redeemable minority capital. The installment is paid in period 1 at zero modeled interest. Existing funded debt refinances. New net funded borrowing is `L × net investment`, and net borrowing in period 1 also deducts the seller payment. The blended coupons start near the trailing interest expense of **$3.854 billion** on roughly the latest funded debt and move toward the rate on new financing as maturities roll. The 2025 issuance priced the 2035 note at a **5.30% coupon**, **92 basis points over the benchmark Treasury**. C’s wider rate covers the weaker underwriting path. Q3 disclosed investment-grade access and the annual filing shows two **$7 billion** revolvers with maturities beyond November 2026. The model relies on refinancing, calibrated interest and continuing service capacity. It assumes neither a renewed November 2026 facility nor an asset-backed borrowing capacity transferable to the parent. Negative owner cash, if any, is carried at `r` as an owner contribution with the share count fixed. [UnitedHealth Group, Q3 2026 Form 10-Q, Notes 5 and 7 and Liquidity][q26], [UnitedHealth Group, FY2025 Form 10-K, Note 8, debt and bank facilities][k25], [UnitedHealth Group, June 2025 debt pricing term sheet, coupons and benchmark spreads](https://www.sec.gov/Archives/edgar/data/731766/000119312525142149/d883518dfwp.htm).

- **Growth, returns and present value, A–E.** The outcome-specific perpetual growth rates appear in the terminal schedules. They are below the nominal growth implied by the Federal Reserve’s September longer-run medians of **2.0% real GDP growth** and **2.0% PCE inflation**. C grows slowest on the smaller government-risk franchise. B retains more realized care volume. D and E give up growth in the services whose economics erode. All five period-10 growth rates are within two percentage points of `g`. The common **10.50%** return on incremental capital makes a limited allowance for the large UnitedHealthcare network and administrative business that continues in every going concern. Cigna’s comparable FY2025 book ROIC is **9.79%**, from **$7.176 billion** of normalized NOPAT and **$73.276 billion** of average funded capital. The numerator starts with **$7.781 billion** pretax income, adds **$1.408 billion** of interest and other financing expense and **$24 million** of investment losses, removes **$13 million** of sale gains, and applies the model’s 22% tax rate. The modest premium to that comparator is also below UnitedHealth’s trailing normalized return. Equity value adds PV of explicit owner cash to PV of terminal value and excess assets, then divides by the opening diluted proxy. The base rate is identical for all periods and cases. The no-borrowing sensitivity preserves refinancing and the seller repayment. The pre-fade sensitivity holds the period-6 group margin and capex, D&A and WC ratios from period 7 onward and retains the base explicit other-investment dollars. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Cigna, FY2025 Form 10-K, consolidated income statements and balance sheets](https://www.sec.gov/Archives/edgar/data/1739940/000173994026000006/ci-20251231.htm), [MedPAC, March 2026 report, Chapter 12, Table 12-9 and local MA concentration](https://www.medpac.gov/wp-content/uploads/2026/03/Mar26_Ch12_MedPAC_Report_To_Congress_SEC.pdf).

Historical book ROIC below uses operating income after a common **22%** tax rate divided by average book debt, equity and redeemable minority capital. The adjusted column uses research’s operating-income bridge, including removal of the FY2024 operating strategic gains from the issuer-adjusted figure. The trailing observation uses September-to-September capital. September 2026 debt includes the separately identified seller installment. Book ROIC includes acquired goodwill and operating investment assets, so it is a benchmark for judgment about marginal return. [UnitedHealth Group, FY2023 Form 10-K, balance sheets](https://www.sec.gov/Archives/edgar/data/731766/000073176624000081/unh-20231231.htm), [UnitedHealth Group, FY2024 Form 10-K, balance sheets](https://www.sec.gov/Archives/edgar/data/731766/000073176625000063/unh-20241231.htm), [UnitedHealth Group, FY2025 Form 10-K, statements and dispositions][k25], [UnitedHealth Group, Q3 2025 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/731766/000073176625000305/unh-20250930.htm), [UnitedHealth Group, Q3 2026 Form 10-Q, balance sheet and Note 7][q26].

| Historical period | Average capital | Reported EBIT | Operating EBIT after research adjustments | Reported / adjusted ROIC |
|---|---:|---:|---:|---|
| FY2023 | 152.713 | 32.358 | 32.358 | 16.53% / 16.53% |
| FY2024 | 170.476 | 32.287 | 31.074 | 14.77% / 14.22% |
| FY2025 | 179.791 | 18.964 | 21.716 | 8.23% / 9.42% |
| TTM September 2026 | 183.663 | 23.924 | 26.340 | 10.16% / 11.19% |

[q26]: https://financialfilings.com/filings/unitedhealth-group-inc/interim-quarterly-report/2026/75460008/
[k25]: https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm
[er26]: https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/earningsrelease3q26unh.htm
[er25]: https://www.sec.gov/Archives/edgar/data/731766/000073176626000025/a991unherq42025.htm
[recast]: https://www.sec.gov/Archives/edgar/data/731766/000073176626000121/uhgearningsreleaseq12026.htm
[hum]: https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm
[ci]: https://www.sec.gov/Archives/edgar/data/1739940/000173994026000006/ci-20251231.htm

## Persistence

At **`r = 9.34%`** and **`R = 10.50%`**, the shares of period-11 NOPAT reinvested are **28.57% / 31.43% / 23.81% / 26.19% / 27.14%** in A–E. UnitedHealth’s adjusted book ROIC ranged from **9.42% to 16.53%** over FY2023–25 and was **11.19%** trailing.

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 6.92% | Disciplined bids, partial care repair and mature Rx and Insight service economics. | UnitedHealthcare local network and administrative scale, plus embedded Insight workflows. | 10.50% | [Cigna FY2025 Form 10-K, derived book ROIC 9.79%][ci]. UNH’s trailing adjusted ROIC is 11.19%. |
| B | 7.52% | Lower net medical utilization and viable external care contracts, with clinical staffing and competition absorbing part of the gains. | Same structural moats as A. The care model earns operating savings and receives no separate moat premium. | 10.50% | [Cigna FY2025 Form 10-K, derived book ROIC 9.79%][ci]. UNH’s trailing adjusted ROIC is 11.19%. |
| C | 5.74% | Smaller public-risk book and thinner care margins, with continuing commercial administration and Optum services. | UnitedHealthcare network and administrative scale on the retained book, plus Insight workflows. The default-enrollment advantage is lost in affected markets. | 10.50% | [Cigna FY2025 Form 10-K, derived book ROIC 9.79% after its Medicare exit][ci]. UNH’s trailing adjusted ROIC is 11.19%. |
| D | 6.47% | Core insurance repair and lower retained Rx contribution under explicit fees and specialty carve-outs. | UnitedHealthcare local network and administrative scale, plus Insight workflows. No incremental return from the lost Rx bundling protection. | 10.50% | [Cigna FY2025 Form 10-K, derived book ROIC 9.79%][ci]. UNH’s trailing adjusted ROIC is 11.19%. |
| E | 6.47% | Core insurance repair with lower Insight transaction pricing and less fixed-cost absorption. | UnitedHealthcare local network and administrative scale. Rx purchasing and dispensing still contribute. Lost claims-workflow protection receives no incremental return. | 10.50% | [Cigna FY2025 Form 10-K, derived book ROIC 9.79%][ci]. UNH’s trailing adjusted ROIC is 11.19%. |

## Sensitivities

USD per diluted UNH share. Values include the equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $417.91 | $305.05 | $314.99 | $387.49 |
| B | $514.54 | $367.05 | $375.63 | $469.64 |
| C | $219.88 | $161.72 | $164.40 | $188.35 |
| D | $352.77 | $259.62 | $268.30 | $327.23 |
| E | $377.69 | $277.36 | $286.33 | $353.02 |
| F | $0.00 | $0.00 | N/A | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Underwriting Repair | 0.50 | $352.68 |
| B | Care Delivery Gains | 0.20 | $428.67 |
| C | Public Payer Reset | 0.20 | $186.52 |
| D | Pharmacy Unbundling | 0.06 | $299.18 |
| E | Claims Network Erosion | 0.03 | $319.87 |
| F | Capital Distress | 0.01 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$326.92** |