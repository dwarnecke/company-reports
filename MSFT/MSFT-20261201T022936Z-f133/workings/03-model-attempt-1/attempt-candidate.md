**Constants** — Valuation date **November 30, 2026** · **r = 0.0493 + 0.0441 = 0.0934**, using the November 30 Treasury nominal 10-year par yield and Damodaran’s November 1 implied U.S. equity risk premium, trailing 12 months with adjusted payout · **7.446194552 billion diluted common shares** · Excess assets **$127.501 billion for A, B and D**, **$70.963 billion for C** · **L = $106.454 billion / $538.760 billion = 19.7590763977%**, applied at full precision · USD billions except per-share values, share counts and rates. [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, November reading shown as previous month in the December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Microsoft, September 2026 Form 10-Q, cover, balance sheet and Notes 2, 4, 9 and 12](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

## Outcome schedules

Period 1 ends November 30, 2027. Periods 2–10 end November 30 of the following years, through 2036. Cash flows occur at period end. Sources in this document were retrieved November 30, 2026, Chicago time. Damodaran’s 4.62% observation is dated December 1. The model uses the latest observation dated on or before the valuation date. The [PowerShell model](<C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261201T022936Z-f133/workings/03-model-dcf.ps1>) prints the unrounded calculation inputs and checks the balance sheets, terminal reinvestment and probability sum.

### Period 1 bridge

The December 2026 quarter starts from management’s guidance midpoint of **$80.40 billion Agents and Infra revenue, $16.15 billion Devices and Consumer revenue, $32.80 billion cost of revenue and $18.55 billion operating expense**. That gives **$45.20 billion EBIT**, a **46.82% margin**, versus **49.76%** in September. The forecast retains the voluntary-exit costs embedded in guidance because management did not separately quantify them. The **$52.00 billion** capex estimate uses management’s guidance of more than $50 billion as its anchor. Period 1 includes **one-third** of the December 2026 quarter, all of March, June and September 2027, and **two-thirds** of the December 2027 quarter. The October–November 2026 estimate belongs to the opening balance sheet. [Microsoft, FY2027 Q1 earnings call, Amy Hood’s FY2027 Q2 outlook](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) · [Microsoft, September 2026 Form 10-Q, Income Statement and Note 16](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

Each cell below shows **Agents and Infra / Devices and Consumer** for the full quarter before weighting. A assumes deferred capacity comes online and premium Microsoft 365 adoption continues. B retains healthy demand but assumes more rival workload placements. C assumes the anchor-customer reset starts in the March quarter. D phases in weaker licensing and enterprise software sales as renewals come up. Those differences are judgments. Management had supplied guidance for the December 2026 quarter. [Microsoft, September 2 Form 8-K, Exhibit 99.1, quarterly restated segment and product revenue](https://www.sec.gov/Archives/edgar/data/789019/000119312526380280/d291965dex991.htm) · [Microsoft, FY2027 Q1 earnings call, quarterly outlook and capacity timing](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1)

| Full quarter | A | B | C | D |
|---|---:|---:|---:|---:|
| FY2027 Q2 | 80.40 / 16.15 | 80.40 / 16.15 | 80.40 / 16.15 | 80.40 / 16.15 |
| FY2027 Q3 | 85.50 / 15.26 | 84.04 / 15.26 | 80.24 / 15.26 | 83.72 / 15.26 |
| FY2027 Q4 | 94.51 / 15.64 | 92.05 / 15.64 | 85.99 / 15.64 | 91.02 / 15.64 |
| FY2028 Q1 | 96.62 / 16.44 | 93.05 / 16.44 | 86.41 / 16.44 | 91.97 / 16.44 |
| FY2028 Q2 | 100.25 / 17.33 | 95.89 / 17.33 | 87.80 / 17.33 | 93.59 / 17.33 |

Devices and Consumer uses the same product revenues across A–D. Search growth fades with traffic and ad-rate growth, Xbox normalizes as launch timing washes out, and Windows first recovers from the weak replacement and channel comparison. These are common assumptions because none of A–D hinges on a distinct consumer-market outcome. [Microsoft, FY2027 Q1 call, Devices and Consumer results and outlook](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) · [Microsoft, September 2 Form 8-K, Exhibit 99.1, restated product revenue](https://www.sec.gov/Archives/edgar/data/789019/000119312526380280/d291965dex991.htm)

| P | Search and advertising | Xbox | Windows OEM and devices | Devices and Consumer |
|---|---:|---:|---:|---:|
| 1 | 28.61 | 22.43 | 13.24 | 64.28 |
| 2 | 31.04 | 23.33 | 13.84 | 68.20 |
| 3 | 33.37 | 24.49 | 14.39 | 72.25 |
| 4 | 35.53 | 25.59 | 14.90 | 76.02 |
| 5 | 37.67 | 26.62 | 15.37 | 79.66 |
| 6 | 39.74 | 27.68 | 15.83 | 83.26 |
| 7 | 41.73 | 28.68 | 16.31 | 86.71 |
| 8 | 43.60 | 29.66 | 16.77 | 90.02 |
| 9 | 45.35 | 30.60 | 17.23 | 93.19 |
| 10 | 46.93 | 31.52 | 17.68 | 96.14 |

In the income schedules, **Other Agents** comprises productivity and server licensing, industry solutions, and Frontier and support. Gross profit is shown in segment order. Net income is normalized income to common after interest and tax, with SBC included in costs. Period 1 growth uses the **$356.630 billion** November trailing revenue bridge for comparison only. In the cash-flow and balance-sheet schedules, positive working-capital or supplier investment uses cash. Plant includes finance-leased assets and acquired intangibles, net of asset-backed capex payables. All years also carry **$160.685 billion** of other operating assets and **$6.217 billion** of other operating liabilities. The final column is each side of the reconciled operating balance sheet. Figures are rounded for display. [Microsoft, September 2026 Form 10-Q, balance sheet, cash flows and Notes 1, 6, 8, 12 and 16](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

### A — Platform Capture

**$485.00 per share**, both unfloored and floored. Gross margin initially absorbs Azure mix and the cost of commissioning capacity. Utilization, monetized inference and paid software mix subsequently lift gross profit faster than selling and overhead costs. Growth falls toward **3.50%** as the installed base compounds from a larger revenue base. Period 10 capex of **26.29% of revenue** still exceeds D&A of **16.00%**. The case requires a durable return on both distribution and fleet efficiency.

| P | Azure | M365 Cloud | Other Agents | Agents revenue | Total revenue (growth) | Gross profit A/D | R&D / Sales / G&A | EBIT (margin) | Interest / tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 174.52 | 127.32 | 68.42 | 370.26 | 434.54 (21.85%) | 249.46 / 39.50 | 44.37 / 27.45 / 9.60 | 207.54 (47.76%) | 5.63 / 40.38 | 161.53 |
| 2 | 225.13 | 147.69 | 72.18 | 445.01 | 513.21 (18.10%) | 298.60 / 41.88 | 55.94 / 31.82 / 11.29 | 241.43 (47.04%) | 7.74 / 46.74 | 186.95 |
| 3 | 276.92 | 168.37 | 75.79 | 521.07 | 593.32 (15.61%) | 354.33 / 44.22 | 65.27 / 35.60 / 13.05 | 284.63 (47.97%) | 9.85 / 56.33 | 218.45 |
| 4 | 326.76 | 188.57 | 79.58 | 594.91 | 670.94 (13.08%) | 410.49 / 46.38 | 72.46 / 39.59 / 14.09 | 330.73 (49.29%) | 11.46 / 67.05 | 252.22 |
| 5 | 372.51 | 208.37 | 83.40 | 664.28 | 743.94 (10.88%) | 466.32 / 48.51 | 77.37 / 43.15 / 14.88 | 379.44 (51.00%) | 12.51 / 77.05 | 289.87 |
| 6 | 413.48 | 227.12 | 87.32 | 727.93 | 811.18 (9.04%) | 517.56 / 50.70 | 81.93 / 46.24 / 15.41 | 424.68 (52.35%) | 13.35 / 86.38 | 324.95 |
| 7 | 448.63 | 244.16 | 91.25 | 784.04 | 870.75 (7.34%) | 559.80 / 52.81 | 86.20 / 48.76 / 16.54 | 461.10 (52.95%) | 14.25 / 93.84 | 353.01 |
| 8 | 477.79 | 258.81 | 95.17 | 831.77 | 921.79 (5.86%) | 593.05 / 54.73 | 89.41 / 51.62 / 17.51 | 489.24 (53.07%) | 15.28 / 99.53 | 374.43 |
| 9 | 501.68 | 271.23 | 98.98 | 871.89 | 965.07 (4.70%) | 619.91 / 56.66 | 93.61 / 54.04 / 18.34 | 510.58 (52.91%) | 16.48 / 103.76 | 390.33 |
| 10 | 521.75 | 281.54 | 102.54 | 905.83 | 1,001.97 (3.82%) | 642.23 / 58.45 | 97.19 / 56.11 / 19.04 | 528.35 (52.73%) | 17.49 / 107.28 | 403.57 |

| P | D&A / capex | WC / other investment | Net investment / borrowing | Owner CF / PV | Cash / core assets / supplier | Plant / lease asset | Core / lease liabilities | Debt / operating equity | Assets = liabilities + equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 62.51 / 242.65 | −5.45 / 20.73 | 195.43 / 38.62 | 4.71 / 4.31 | 18.25 / 108.63 / 71.70 | 544.57 / 41.81 | 132.97 / 39.11 | 175.95 / 591.41 | 945.65 |
| 2 | 100.08 / 256.60 | −2.64 / 16.57 | 170.46 / 33.68 | 50.17 / 41.96 | 21.55 / 128.30 / 88.27 | 701.10 / 54.02 | 158.58 / 51.32 | 209.63 / 728.19 | 1,153.94 |
| 3 | 130.53 / 249.20 | −2.55 / 6.66 | 122.78 / 24.26 | 119.93 / 91.75 | 24.92 / 148.33 / 94.93 | 819.77 / 67.97 | 184.52 / 65.27 | 233.89 / 826.71 | 1,316.60 |
| 4 | 148.95 / 234.83 | −2.15 / −1.00 | 82.73 / 16.35 | 185.84 / 130.02 | 28.18 / 167.73 / 93.93 | 905.65 / 83.21 | 209.33 / 80.51 | 250.23 / 893.09 | 1,439.39 |
| 5 | 153.99 / 223.18 | −2.20 / −8.38 | 58.60 / 11.58 | 242.85 / 155.40 | 31.25 / 185.98 / 85.55 | 974.83 / 91.97 | 232.85 / 89.27 | 261.81 / 940.12 | 1,530.27 |
| 6 | 155.75 / 227.13 | −1.41 / −8.49 | 61.48 / 12.15 | 275.61 / 161.30 | 34.07 / 202.80 / 77.06 | 1,046.22 / 95.99 | 253.90 / 93.29 | 273.96 / 989.45 | 1,616.81 |
| 7 | 156.73 / 238.59 | −2.12 / −7.40 | 72.33 / 14.29 | 294.98 / 157.88 | 36.57 / 217.69 / 69.66 | 1,128.07 / 98.48 | 273.42 / 95.78 | 288.25 / 1,047.49 | 1,711.15 |
| 8 | 156.70 / 248.88 | −1.12 / −5.13 | 85.92 / 16.98 | 305.48 / 149.54 | 38.72 / 230.45 / 64.53 | 1,220.25 / 99.49 | 289.44 / 96.79 | 305.23 / 1,116.43 | 1,814.11 |
| 9 | 159.24 / 256.71 | −0.95 / −1.80 | 94.72 / 18.72 | 314.33 / 140.72 | 40.53 / 241.27 / 62.73 | 1,317.72 / 99.21 | 303.03 / 96.51 | 323.95 / 1,192.44 | 1,922.14 |
| 10 | 160.31 / 263.38 | −0.81 / −2.61 | 99.64 / 19.69 | 323.62 / 132.51 | 42.08 / 250.49 / 60.12 | 1,420.78 / 102.90 | 314.62 / 100.20 | 343.63 / 1,272.39 | 2,037.05 |

### B — Competitive Compute

**$330.80 per share**, both unfloored and floored. Azure volumes and existing software renewals hold up. Rival model distribution and workload bidding limit realized pricing and paid AI attach. Operating margin troughs in period 3 as replacement and selling costs arrive. It recovers to **46.42%** as utilization improves and operating expenses scale. Period 10 capex and D&A settle at **24.01% and 15.00%** of revenue.

| P | Azure | M365 Cloud | Other Agents | Agents revenue | Total revenue (growth) | Gross profit A/D | R&D / Sales / G&A | EBIT (margin) | Interest / tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 168.10 | 124.38 | 67.39 | 359.87 | 424.15 (18.93%) | 238.79 / 39.39 | 44.49 / 27.58 / 9.37 | 196.74 (46.38%) | 5.63 / 38.22 | 152.89 |
| 2 | 204.24 | 138.68 | 69.96 | 412.88 | 481.08 (13.42%) | 268.78 / 41.88 | 51.96 / 31.27 / 10.58 | 216.85 (45.08%) | 7.67 / 41.84 | 167.34 |
| 3 | 238.96 | 152.55 | 72.47 | 463.98 | 536.23 (11.46%) | 300.20 / 44.22 | 57.91 / 34.86 / 12.33 | 239.31 (44.63%) | 9.53 / 47.11 | 182.68 |
| 4 | 270.02 | 165.52 | 75.01 | 510.55 | 586.58 (9.39%) | 330.84 / 46.38 | 62.76 / 38.13 / 13.49 | 262.83 (44.81%) | 10.85 / 52.92 | 199.06 |
| 5 | 298.38 | 177.10 | 77.56 | 553.04 | 632.70 (7.86%) | 359.48 / 48.51 | 66.43 / 41.13 / 13.92 | 286.51 (45.28%) | 11.97 / 57.65 | 216.88 |
| 6 | 323.74 | 187.73 | 80.04 | 591.51 | 674.77 (6.65%) | 386.26 / 50.70 | 69.50 / 43.19 / 14.84 | 309.43 (45.86%) | 13.01 / 62.25 | 234.17 |
| 7 | 346.08 | 197.12 | 82.52 | 625.72 | 712.43 (5.58%) | 409.84 / 52.81 | 71.96 / 45.60 / 15.67 | 329.43 (46.24%) | 13.85 / 66.27 | 249.31 |
| 8 | 365.11 | 205.59 | 85.08 | 655.79 | 745.81 (4.69%) | 430.20 / 54.73 | 74.58 / 47.73 / 16.41 | 346.21 (46.42%) | 14.44 / 69.67 | 262.10 |
| 9 | 381.18 | 213.20 | 87.64 | 682.01 | 775.20 (3.94%) | 447.40 / 56.66 | 77.52 / 49.61 / 17.05 | 359.87 (46.42%) | 15.06 / 72.41 | 272.40 |
| 10 | 394.52 | 220.23 | 90.26 | 705.02 | 801.15 (3.35%) | 462.49 / 58.45 | 80.12 / 51.27 / 17.63 | 371.93 (46.42%) | 15.72 / 74.80 | 281.40 |

| P | D&A / capex | WC / other investment | Net investment / borrowing | Owner CF / PV | Cash / core assets / supplier | Plant / lease asset | Core / lease liabilities | Debt / operating equity | Assets = liabilities + equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 61.00 / 232.91 | −3.60 / 19.02 | 187.33 / 37.01 | 2.57 / 2.35 | 17.81 / 106.04 / 69.98 | 536.34 / 40.87 | 128.09 / 38.17 | 174.35 / 584.91 | 931.74 |
| 2 | 93.81 / 226.11 | −1.05 / 12.76 | 144.01 / 28.45 | 51.79 / 43.32 | 20.21 / 120.27 / 82.75 | 668.64 / 50.81 | 145.77 / 48.11 | 202.80 / 700.46 | 1,103.35 |
| 3 | 115.29 / 209.13 | −1.14 / 1.98 | 94.68 / 18.71 | 106.71 / 81.63 | 22.52 / 134.06 / 84.73 | 762.48 / 61.69 | 163.02 / 58.99 | 221.51 / 776.43 | 1,226.16 |
| 4 | 126.70 / 199.44 | −0.60 / −4.95 | 67.18 / 13.27 | 145.15 / 101.56 | 24.64 / 146.64 / 79.77 | 835.21 / 73.09 | 178.32 / 70.39 | 234.78 / 830.34 | 1,320.04 |
| 5 | 127.81 / 189.81 | −0.55 / −7.01 | 54.44 / 10.76 | 173.20 / 110.83 | 26.57 / 158.17 / 72.76 | 897.22 / 78.62 | 192.34 / 75.92 | 245.54 / 874.02 | 1,394.04 |
| 6 | 128.21 / 188.93 | −0.50 / −5.28 | 54.94 / 10.86 | 190.08 / 111.24 | 28.34 / 168.69 / 67.48 | 957.95 / 80.30 | 205.13 / 77.60 | 256.39 / 918.10 | 1,463.44 |
| 7 | 126.81 / 188.79 | −0.45 / −6.21 | 55.32 / 10.93 | 204.92 / 109.68 | 29.92 / 178.11 / 61.27 | 1,019.93 / 81.07 | 216.58 / 78.37 | 267.32 / 962.49 | 1,530.98 |
| 8 | 123.80 / 187.94 | −0.40 / −5.33 | 58.41 / 11.54 | 215.24 / 105.36 | 31.32 / 186.45 / 55.94 | 1,084.07 / 81.01 | 226.73 / 78.31 | 278.86 / 1,009.36 | 1,599.48 |
| 9 | 121.71 / 187.60 | −0.35 / −3.22 | 62.32 / 12.31 | 222.40 / 99.57 | 32.56 / 193.80 / 52.71 | 1,149.96 / 80.22 | 235.66 / 77.52 | 291.18 / 1,059.36 | 1,669.94 |
| 10 | 120.17 / 192.39 | −0.31 / −0.64 | 71.27 / 14.08 | 224.21 / 91.81 | 33.65 / 200.29 / 52.08 | 1,222.18 / 82.82 | 243.55 / 80.12 | 305.26 / 1,116.55 | 1,751.69 |

### C — Contract Reset

**$287.04 per share**, both unfloored and floored. The middle case uses OpenAI as the affected anchor customer. Microsoft retains a large enterprise software business and some capacity can be reassigned. Depreciation, rent and credit costs press margins first. Azure growth slows to **2.5% in period 2**, reaccelerates to **13% in period 4** as replacement workloads arrive, then fades. Period 1 has a **$4.89 billion** owner contribution at the fixed share count. Period 10 capex and D&A are **21.81% and 14.00%** of revenue.

| P | Azure | M365 Cloud | Other Agents | Agents revenue | Total revenue (growth) | Gross profit A/D | R&D / Sales / G&A | EBIT (margin) | Interest / tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 146.65 | 124.38 | 66.95 | 337.98 | 402.25 (12.79%) | 217.43 / 39.39 | 42.93 / 26.15 / 9.63 | 178.10 (44.28%) | 5.63 / 34.49 | 137.97 |
| 2 | 150.32 | 138.68 | 68.62 | 357.62 | 425.82 (5.86%) | 212.07 / 41.88 | 47.69 / 29.81 / 11.50 | 164.95 (38.74%) | 8.45 / 31.30 | 125.20 |
| 3 | 160.84 | 152.55 | 70.34 | 383.73 | 455.98 (7.08%) | 232.15 / 44.22 | 50.61 / 31.92 / 12.31 | 181.53 (39.81%) | 10.41 / 35.08 | 136.04 |
| 4 | 181.75 | 166.28 | 72.59 | 420.61 | 496.64 (8.92%) | 264.99 / 46.38 | 52.64 / 33.27 / 12.42 | 213.03 (42.89%) | 11.58 / 42.30 | 159.14 |
| 5 | 202.65 | 179.58 | 75.13 | 457.36 | 537.02 (8.13%) | 297.28 / 48.51 | 55.31 / 34.37 / 12.35 | 243.76 (45.39%) | 11.91 / 48.69 | 183.16 |
| 6 | 220.89 | 192.15 | 77.76 | 490.80 | 574.05 (6.90%) | 323.93 / 50.70 | 57.41 / 35.59 / 12.63 | 269.00 (46.86%) | 12.05 / 53.96 | 202.99 |
| 7 | 236.35 | 203.49 | 80.40 | 520.24 | 606.95 (5.73%) | 345.96 / 52.81 | 59.48 / 37.02 / 13.35 | 288.91 (47.60%) | 12.23 / 58.10 | 218.58 |
| 8 | 249.11 | 213.46 | 82.97 | 545.55 | 635.57 (4.71%) | 365.52 / 54.73 | 61.65 / 38.13 / 13.35 | 307.12 (48.32%) | 12.43 / 61.89 | 232.81 |
| 9 | 259.33 | 221.79 | 85.46 | 566.57 | 659.76 (3.81%) | 380.74 / 56.66 | 64.00 / 39.59 / 13.85 | 319.96 (48.50%) | 12.90 / 64.48 | 242.58 |
| 10 | 267.62 | 228.44 | 87.86 | 583.92 | 680.06 (3.08%) | 392.39 / 58.45 | 65.97 / 40.80 / 14.28 | 329.80 (48.50%) | 13.42 / 66.44 | 249.94 |

| P | D&A / capex | WC / other investment | Net investment / borrowing | Owner CF / PV | Cash / core assets / supplier | Plant / lease asset | Core / lease liabilities | Debt / operating equity | Assets = liabilities + equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 57.83 / 209.77 | 4.66 / 21.44 | 178.04 / 35.18 | −4.89 / −4.47 | 16.89 / 100.56 / 72.41 | 516.37 / 38.90 | 113.44 / 36.20 | 172.51 / 577.46 | 905.82 |
| 2 | 87.29 / 155.43 | 7.90 / 8.50 | 84.53 / 16.70 | 57.37 / 47.98 | 17.88 / 106.46 / 80.91 | 584.50 / 45.28 | 112.42 / 42.58 | 189.21 / 645.29 | 995.72 |
| 3 | 97.58 / 134.51 | −0.07 / −1.11 | 35.76 / 7.07 | 107.35 / 82.12 | 19.15 / 113.99 / 79.80 | 621.44 / 52.86 | 121.29 / 50.16 | 196.28 / 673.98 | 1,047.92 |
| 4 | 103.80 / 141.54 | −3.91 / −5.30 | 28.54 / 5.64 | 136.25 / 95.33 | 20.86 / 124.16 / 74.50 | 659.18 / 62.30 | 137.07 / 59.60 | 201.92 / 696.88 | 1,101.68 |
| 5 | 103.64 / 143.38 | −4.72 / −5.22 | 29.79 / 5.89 | 159.25 / 101.90 | 22.55 / 134.25 / 69.28 | 698.92 / 67.14 | 153.59 / 64.44 | 207.80 / 720.78 | 1,152.83 |
| 6 | 101.03 / 143.51 | −3.22 / −4.98 | 34.28 / 6.77 | 175.49 / 102.70 | 24.11 / 143.51 / 64.29 | 741.40 / 68.72 | 166.02 / 155.19 | 214.58 / 748.29 | 1,202.86 |
| 7 | 100.15 / 145.06 | −3.03 / −4.81 | 37.07 / 7.32 | 188.83 / 101.07 | 25.49 / 151.74 / 59.48 | 786.32 / 69.47 | 180.27 / 66.76 | 221.90 / 778.03 | 1,253.18 |
| 8 | 97.88 / 144.91 | −2.05 / −2.28 | 42.70 / 8.44 | 198.54 / 97.19 | 26.69 / 158.89 / 57.20 | 833.35 / 69.44 | 190.67 / 66.73 | 230.34 / 826.26 | 1,306.26 |
| 9 | 96.98 / 146.47 | −0.85 / −1.78 | 46.85 / 9.26 | 204.99 / 91.77 | 27.71 / 164.94 / 55.42 | 882.83 / 68.68 | 198.59 / 65.98 | 239.59 / 849.89 | 1,360.26 |
| 10 | 95.21 / 148.33 | −0.86 / −1.02 | 51.24 / 10.12 | 208.82 / 85.50 | 28.56 / 170.01 / 54.40 | 935.95 / 70.71 | 205.38 / 68.01 | 249.72 / 891.00 | 1,420.32 |

### D — Workflow Unbundling

**$229.48 per share**, both unfloored and floored. Customers unbundle when ordinary renewals and migrations make it practical. Microsoft 365 cloud revenue contracts in periods 4–6 and legacy licensing and industry products take longer to stabilize. R&D, selling and compliance costs rise relative to sales through the transition. Azure still grows from usage and can earn a modest fleet return. Period 10 capex and D&A are **19.35% and 13.00%** of revenue.

| P | Azure | M365 Cloud | Other Agents | Agents revenue | Total revenue (growth) | Gross profit A/D | R&D / Sales / G&A | EBIT (margin) | Interest / tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 167.56 | 123.52 | 64.83 | 355.91 | 420.19 (17.82%) | 235.84 / 39.39 | 44.46 / 28.10 / 9.67 | 192.99 (45.93%) | 5.63 / 37.47 | 149.89 |
| 2 | 201.08 | 129.08 | 62.56 | 392.72 | 460.92 (9.69%) | 254.48 / 41.88 | 50.70 / 32.26 / 11.52 | 201.87 (43.80%) | 7.74 / 38.83 | 155.30 |
| 3 | 231.24 | 131.02 | 60.06 | 422.31 | 494.56 (7.30%) | 265.63 / 44.22 | 56.87 / 36.60 / 13.85 | 202.53 (40.95%) | 9.72 / 39.53 | 153.28 |
| 4 | 258.99 | 129.05 | 57.35 | 445.39 | 521.42 (5.43%) | 271.69 / 46.38 | 62.05 / 40.15 / 16.16 | 199.70 (38.30%) | 11.19 / 39.59 | 148.92 |
| 5 | 282.29 | 125.82 | 55.35 | 463.47 | 543.12 (4.16%) | 278.08 / 48.51 | 64.63 / 42.36 / 17.38 | 202.22 (37.23%) | 12.18 / 39.91 | 150.13 |
| 6 | 303.47 | 125.19 | 54.46 | 483.12 | 566.38 (4.28%) | 287.46 / 50.70 | 65.70 / 43.61 / 17.56 | 211.29 (37.31%) | 12.83 / 41.68 | 156.78 |
| 7 | 322.28 | 126.70 | 54.46 | 503.44 | 590.15 (4.20%) | 301.06 / 52.81 | 66.10 / 44.26 / 17.70 | 225.80 (38.26%) | 13.49 / 44.59 | 167.72 |
| 8 | 338.40 | 129.48 | 55.12 | 523.00 | 613.02 (3.87%) | 315.37 / 54.73 | 66.82 / 44.75 / 17.78 | 240.75 (39.27%) | 13.90 / 47.64 | 179.21 |
| 9 | 352.27 | 132.98 | 56.22 | 541.47 | 634.65 (3.53%) | 329.21 / 56.66 | 68.54 / 45.70 / 17.77 | 253.86 (40.00%) | 14.34 / 50.30 | 189.22 |
| 10 | 363.90 | 136.44 | 57.51 | 557.84 | 653.98 (3.05%) | 340.28 / 58.45 | 69.98 / 47.09 / 17.66 | 264.02 (40.37%) | 14.79 / 52.34 | 196.89 |

| P | D&A / capex | WC / other investment | Net investment / borrowing | Owner CF / PV | Cash / core assets / supplier | Plant / lease asset | Core / lease liabilities | Debt / operating equity | Assets = liabilities + equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 60.43 / 222.98 | −3.14 / 16.26 | 175.67 / 34.71 | 8.93 / 8.17 | 17.65 / 105.05 / 67.23 | 526.98 / 40.52 | 126.48 / 37.82 | 172.04 / 575.55 | 918.11 |
| 2 | 89.88 / 214.33 | 2.40 / 6.52 | 133.36 / 26.35 | 48.29 / 40.39 | 19.36 / 115.23 / 73.75 | 651.43 / 48.79 | 135.97 / 46.09 | 198.39 / 682.57 | 1,069.24 |
| 3 | 105.84 / 187.93 | 4.35 / −1.05 | 85.40 / 16.87 | 84.76 / 64.84 | 20.77 / 123.64 / 72.70 | 733.52 / 57.10 | 141.44 / 54.40 | 215.27 / 751.09 | 1,168.42 |
| 4 | 111.06 / 166.85 | 3.81 / −7.52 | 52.08 / 10.29 | 107.13 / 74.96 | 21.90 / 130.35 / 65.18 | 789.31 / 65.27 | 145.48 / 62.57 | 225.56 / 792.88 | 1,232.70 |
| 5 | 104.82 / 150.45 | 2.45 / −8.69 | 39.38 / 7.78 | 118.53 / 75.84 | 22.81 / 135.78 / 56.48 | 834.94 / 67.88 | 149.36 / 65.17 | 233.34 / 824.48 | 1,278.57 |
| 6 | 99.12 / 143.29 | 0.96 / −6.64 | 38.50 / 7.61 | 125.89 / 73.68 | 23.79 / 141.59 / 49.84 | 879.11 / 67.83 | 155.19 / 65.13 | 240.95 / 855.37 | 1,322.86 |
| 7 | 93.83 / 135.74 | 0.43 / −5.58 | 36.75 / 7.26 | 138.24 / 73.99 | 24.79 / 147.54 / 44.26 | 921.02 / 67.62 | 161.70 / 64.92 | 248.21 / 884.86 | 1,365.90 |
| 8 | 89.50 / 131.80 | 0.41 / −2.58 | 40.13 / 7.93 | 147.01 / 71.96 | 25.75 / 153.25 / 41.69 | 963.31 / 67.07 | 167.97 / 64.37 | 256.14 / 917.06 | 1,411.75 |
| 9 | 86.95 / 128.20 | 0.39 / −1.70 | 39.94 / 7.89 | 157.17 / 70.37 | 26.66 / 158.66 / 39.98 | 1,004.57 / 66.17 | 173.90 / 63.47 | 264.03 / 949.11 | 1,456.72 |
| 10 | 85.02 / 126.56 | 0.35 / −0.74 | 41.14 / 8.13 | 163.88 / 67.10 | 27.47 / 163.50 / 39.24 | 1,046.11 / 68.10 | 179.19 / 65.40 | 272.16 / 982.13 | 1,505.09 |

### E — Distressed Restructuring

**$0.00 per share**, floored from an **unfloored deficit of $8.08 per share** in present value. The middle case assumes no interim distributions and a creditor-led sale at the end of period 4. Both timing and recoveries are judgments. The stress uses the September balance sheet as its claims and asset reference, adjusted for the November notes. The distressed software sale assumption includes associated IP and goodwill value. Cyxtera’s reorganization supports the mechanism of facility transfers, lease buyouts and claims ahead of common equity. Its asset mix and capitalization are too different to supply Microsoft recovery rates. [Microsoft, September 2026 Form 10-Q, Balance Sheet and Notes 9 and 12](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [Microsoft, November 4 Form 8-K, note issuance](https://www.sec.gov/Archives/edgar/data/789019/000119312526447173/d178557d8k.htm) · [Digital Realty, March 2024 Form 10-Q, Cyxtera-related property transactions](https://www.sec.gov/Archives/edgar/data/1494877/000155837024006671/dlr-20240331x10q.htm)

| Waterfall line | Amount or calculation |
|---|---:|
| Remaining cash | 15.00 |
| Ordinary receivables | 60% × 62.084 |
| Supplier receivables and restricted balances | 25% × 48.300 |
| Inventory | 20% × 1.835 |
| Noncurrent financial investments | 25% × 29.208 |
| Property and equipment | 25% × 346.844 |
| Distressed software franchise proceeds | 105.00 |
| Total recoverable assets | **263.71** |
| Creditor claims and costs | 308.894 filed liabilities − 35.481 carrying debt − 69.563 deferred revenue + 41.269 existing face debt + 25.000 new face debt + 40% × 69.563 deferred-performance claims + 12% × 364.600 uncommenced lease claims + 8.000 administration |
| Total creditor claims and costs | **349.70** |
| Residual before the equity floor, at end of period 4 | **−85.99** |

### Terminal cash flow and equity bridge

The terminal calculation grows period-10 revenue at `g` with its operating margin and tax rate. Period-11 interest uses period-10 ending debt. Reinvestment is `(g / R) × period-11 NOPAT`. Borrowing funds `L` of that reinvestment. The model also solves for period-10 capex so that its steady-state capex, D&A, working-capital and supplier ratios produce the same period-11 investment. The Gordon denominator is `r − g`.

| ID | g | R | NOPAT reinvested | P11 revenue | P11 EBIT | P11 NOPAT | P11 interest | P11 net income | P11 net investment | P11 borrowing | P11 owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.50% | 14.00% | 25.00% | 1,037.03 | 546.84 | 432.00 | 18.56 | 417.34 | 108.00 | 21.34 | 330.68 |
| B | 3.00% | 12.00% | 25.00% | 825.19 | 383.09 | 302.64 | 16.48 | 289.62 | 75.66 | 14.95 | 228.91 |
| C | 2.50% | 12.00% | 20.83% | 697.06 | 338.04 | 267.05 | 13.98 | 256.00 | 55.64 | 10.99 | 211.36 |
| D | 2.25% | 11.00% | 20.45% | 668.70 | 269.96 | 213.27 | 15.24 | 201.23 | 43.62 | 8.62 | 166.22 |

| ID | Terminal value at P10 | PV of P1–P10 | PV of terminal value | Excess assets | Unfloored per share | Floored per share |
|---|---:|---:|---:|---:|---:|---:|
| A | 5,662.36 | 1,165.39 | 2,318.50 | 127.50 | 485.00 | 485.00 |
| B | 3,610.50 | 857.35 | 1,478.35 | 127.50 | 330.80 | 330.80 |
| C | 3,090.09 | 801.10 | 1,265.26 | 70.96 | 287.04 | 287.04 |
| D | 2,344.47 | 621.29 | 959.96 | 127.50 | 229.48 | 229.48 |
| E | — | — | — | Included in recovery | −8.08 | 0.00 |

## Material assumptions and evidence

**Opening capital and liability classification, A–D.** September financing debt is **$35.481 billion** of notes at carrying value plus **$70.973 billion** of finance leases. Invested capital is book equity **$470.509 billion** plus financing debt **$106.454 billion**, less liquid excess **$45.509 billion** and unrestricted noncurrent investments **$29.208 billion**, plus the **$29.235 billion** long-term tax claim and **$7.279 billion** declared dividend reclassified out of operating liabilities. This gives **$538.760 billion**. Operating leases stay in operations, with rent in EBIT and right-of-use assets matched to lease liabilities plus the original **$2.701 billion** wedge. Finance leases stay in debt, with their new assets in capex and financing cost in interest. The **$26.500 billion** capex payable is asset-specific funding and is netted against plant. Supplier-restricted investments of **$12.600 billion** remain with operating supplier assets. Customer deferrals, trade and employee payables, ordinary current taxes and deferred tax are operating liabilities. No material separate pension liability was identified in the reviewed disclosures. Any amounts embedded in other liabilities remain operating. Uncommenced leases enter the forecast through future investment, rent and financing as applicable. [Microsoft, September 2026 Form 10-Q, Balance Sheet and Notes 1, 6, 9, 10, 11, 12 and 14](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

**Cash from September 30 to November 30, A–D.** The completed notes add **$24.877215 billion** cash after fees and **$24.877 billion** book debt. The estimated two-month operating bridge uses **$23.564 billion** normalized earnings, **$33.167 billion** net operating investment, **$6.000 billion** net finance-lease funding and **$1.950 billion** of estimated program buybacks, for **−$5.552 billion** cash movement apart from the note issue. The bridge uses two-thirds of a quarter with **$52.00 billion capex, $12.50 billion D&A, $6.25 billion core working-capital investment, $4.00 billion supplier investment, $10.00 billion gross finance-lease additions and $1.00 billion lease principal paid**. The working-capital estimate reflects the prior December quarter’s seasonal use of cash. Stub interest is **$0.678 billion**, using two-thirds of September’s **$0.870 billion** booked interest and 26 days of the new coupon at an illustrative **4.10% SOFR** on floating principal. Opening forecast debt is **$137.331 billion**, operating capital **$571.927 billion** and operating equity **$434.596 billion**. Opening plant, core net working capital and supplier assets are **$364.428 billion**, **−$0.637 billion** and **$50.967 billion**, respectively. The October–November operating movements are estimates. Filed quarter-end balances and actual buyback timing could differ. [Microsoft, October 29 424B2, cover, Capitalization and Underwriting](https://www.sec.gov/Archives/edgar/data/789019/000119312526442618/d150456d424b2.htm) · [Microsoft, November 4 Form 8-K](https://www.sec.gov/Archives/edgar/data/789019/000119312526447173/d178557d8k.htm) · [Microsoft, December 2025 Form 10-Q, quarterly Cash Flows Statement](https://www.sec.gov/Archives/edgar/data/789019/000119312526027207/msft-20251231.htm) · [Microsoft, FY2027 Q1 call, Q2 guidance](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1)

**Excess assets and claims, A–D.** A **$15.00 billion** opening minimum cash balance is approximately one-third of September quarterly operating costs. Starting excess liquidity is **$64.834 billion** after the restricted cash exclusion, minimum cash and stub. The common nonoperating bridge adds **$16.808 billion** of other unrestricted investments after removing the **$12.400 billion** aggregate equity-method pool. It deducts the **$29.235 billion** long-term tax balance at book as a conservative cash claim, the **$7.279 billion** dividend already attached to the November 19 record date, and **$1.00 billion** for the remaining OpenAI funding commitment. The resulting common bridge is **$44.128 billion**. The exact tax settlement and timing are unresolved. This reserves the booked long-term balance once. [Microsoft, September 2026 Form 10-Q, Balance Sheet and Notes 1, 4, 10 and 14](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

The OpenAI investment uses the **$852 billion** March private-round post-money mark and Microsoft’s **24%** approximate September as-converted interest. I value that proxy at **50% of headline for A, B and D** and **15% for C**, then apply **21%** tax to value above the **$12.4 billion** aggregate equity-method carrying amount used as a basis proxy. The results are **$83.374 billion** for A, B and D, and **$26.835 billion** for C. The haircuts are judgments about preferential rights, illiquidity, the age of the round, and the effect of a reset in C. Microsoft reports neither its standalone cost basis nor enough information about the liquidation waterfall to establish what common shareholders could realize. Replacing the entire equity-method pool avoids double counting OpenAI and gives up any separate value in the other holdings in that pool. Interest, dividends, investment gains and losses on excess assets are excluded from normalized income. Commercial payments remain in operating revenue, with the capped OpenAI revenue share tapering into the Azure trajectory through its announced 2030 end. [OpenAI, March 2026 financing announcement, opening terms](https://openai.com/index/accelerating-the-next-phase-ai/) · [Microsoft, September 2026 Form 10-Q, Notes 1 and 4](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [Microsoft and OpenAI, April 2026 amended agreement, revenue-share terms](https://blogs.microsoft.com/blog/2026/04/27/the-next-phase-of-the-microsoft-openai-partnership/)

**Revenue and operating costs, A–D.** The December midpoint uses Azure growth of **49.5%**, Microsoft 365 cloud growth of **18.5%** for the combined commercial and consumer line, search growth of **11%**, and a **35%** Windows OEM and Devices decline. Other Agents and Xbox reconcile to their respective guidance midpoints. The quarter’s Devices gross margin is **61%**, with Agents gross profit as the residual to guidance. R&D, selling and G&A are estimated at **$10.00 billion, $6.30 billion and $2.25 billion**. Thereafter the annual schedules show gross profit by segment and operating expense by function. FY2026 anchors are **$155.237 billion EBIT** on **$331.839 billion revenue**, with **$35.562 billion R&D**, **$26.710 billion sales and marketing** and **$7.956 billion G&A**. SBC remains in those operating costs and cost of revenue throughout. The modeled SBC memo allocation is **3.5% of revenue**, close to the trailing **$12.556 billion** on **$346.445 billion**. Forecast owner cash treats the expense as a cash-equivalent cost of keeping the diluted count constant. [Microsoft, FY2026 Form 10-K, Income and Cash Flows Statements and stock compensation note](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) · [Microsoft, September 2026 Form 10-Q, Income and Cash Flows Statements](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [Microsoft, FY2027 Q1 call, guidance and costs](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1)

| ID | Material revenue and margin assumptions | Evidence |
|---|---|---|
| A | Azure growth is **29% in P2, 18% in P4 and 4% in P10**. Microsoft 365 cloud growth is **16%, 12% and 3.8%**. Agents gross margin rises from **67.1% in P2** to **70.9% in P10** as utilization and premium software mix improve. R&D / sales / G&A settle at **9.7% / 5.6% / 1.9%** of consolidated revenue. | Microsoft reported improving fleet monetization and paid premium mix. Reported margin also shows pressure from Azure mix. [Microsoft, FY2027 Q1 call, Azure, Microsoft 365 and gross margin](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) |
| B | Azure growth is **21.5% in P2, 13% in P4 and 3.5% in P10**. Microsoft 365 cloud growth is **11.5%, 8.5% and 3.3%**. Agents gross margin troughs at **64.7% in P3** and ends at **65.6%** as competition shares efficiency gains with buyers. R&D / sales / G&A settle at **10.0% / 6.4% / 2.2%**. | OpenAI’s cloud distribution widened, and AWS reports competing model availability and efficiency tools. [OpenAI, AWS Marketplace availability](https://openai.com/index/chatgpt-enterprise-aws-marketplace/) · [OpenAI, Google Cloud integration](https://openai.com/index/openai-models-google-cloud/) · [Amazon, Q3 2026 AWS highlights](https://ir.aboutamazon.com/news-release/news-release-details/2026/Amazon-com-Announces-Third-Quarter-Results/) |
| C | Microsoft 365 cloud grows **11.5% in P2, 9% in P4 and 3% in P10**. Agents gross margin falls to **59.3% in P2**, then reaches **67.2% in P10** as some capacity is reused. Temporary operating and collection costs are captured in gross margin and expenses. R&D / sales / G&A settle at **9.7% / 6.0% / 2.1%**. | The related-party receivable, customer concentration and lease commitments establish exposure. CoreWeave illustrates concentration and contractual credit protections, with a narrower customer base. [Microsoft, September 2026 Form 10-Q, Notes 1, 11 and 12](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [CoreWeave, September 2026 Form 10-Q, Significant Customers and Credit Risk](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm) |
| D | Azure grows **20% in P2, 12% in P4 and 3.3% in P10**. Microsoft 365 cloud growth moves from **4.5% in P2** to **−1.5% in P4**, troughs at **−2.5% in P5**, then reaches **2.6% in P10**. Agents gross margin troughs at **59.5% in P5** and ends at **61.0%**. R&D / sales / G&A settle at **10.7% / 7.2% / 2.7%** after elevated integration and retention spending. | UK and EU records identify licensing, interoperability and procurement mechanisms. The size and timing of realized churn are judgments. [CMA, business software and cloud actions](https://www.gov.uk/government/publications/business-software-and-cloud-services) · [European Commission, binding Teams commitments, pp. 1–2](https://ec.europa.eu/commission/presscorner/api/files/document/print/es/ip_25_2048/IP_25_2048_EN.pdf) |

**Reinvestment and operating balances, A–D.** The capex forecasts include cash and new finance-lease assets and use capex net of the movement in associated payables. Research’s like-for-like cash plus finance-lease additions were **$56.110 billion in FY2024**, **$85.062 billion in FY2025**, **$140.556 billion in FY2026** and **$156.574 billion trailing**. The first two model periods retain the elevated build and its replacement burden. After the guided December quarter, P1 capex is **56% / 55% / 52% / 53%** of remaining revenue for A/B/C/D, with D&A **14.5%** in each. P2 capex is **50% / 47% / 36.5% / 46.5%**. C cuts discretionary starts fastest while existing equipment and lease obligations continue. As the build matures, longer-lived facilities are reused and gross capex remains above D&A in all cases. The base forecast assumes organic operations and replacement investment, with goodwill and the fixed other balances carried forward. It assigns no standalone acquisition program. [Microsoft, FY2026 Form 10-K, cash flows and Notes 6 and 13](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) · [Microsoft, September 2026 Form 10-Q, cash flows and Note 12](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [Microsoft, FY2027 Q1 call, capex and short-lived asset mix](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1)

Forecast minimum cash is **4.2% of revenue** and gross core working-capital assets are **25%**, anchored to September. Ending net core working capital starts at **−1.4% / −1.0% / +1.0% / −0.9%** for A/B/C/D and ends at **−2.2% / −1.2% / −1.0% / +1.8%**. Upfront billing supports A and B, C initially ties up cash in collections, and less bundling and prepayment make D more working-capital intensive. The supplier asset pool starts P1 at **16.5% / 16.5% / 18.0% / 16.0%** and ends at **6.0% / 6.5% / 8.0% / 6.0%** as procurement advances are recovered or used. Those future recovery rates are judgments. The filed receivables and investing cash flows establish the buildup, with no public schedule of settlement. Operating lease liabilities rise from **9% of revenue in P1** to **12% in P4–P5**, then settle at **10%**. The equal movement in operating lease assets and liabilities preserves the opening wedge and leaves cash rent in operating costs. [Microsoft, September 2026 Form 10-Q, Note 1, Contract Balances and Other Receivables, Note 11, Unearned Revenue, and Note 12, Leases](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

**Taxes and financing, A–D.** The tax rate is **20.0% in P1–P2**, **20.5% in P3**, and **21.0% in P4–P11**. The rate reflects September’s **20.29%**, management’s approximately **20%** December outlook, FY2026’s **19.40% effective rate**, **$21.188 billion** cash taxes, and the **21%** federal statutory rate. The filed federal, state and foreign operating-loss carryforwards were **$0.369 billion, $0.715 billion and $2.9 billion**. The company also had **$0.613 billion** of U.S. federal capital-loss carryforwards and benefited from foreign and U.S. R&D credits. Their realizability varies by jurisdiction and the reported deferred benefits already reflect some of them. The early tax rates allow for recurring tax benefits. There is no separate carryforward asset in excess assets or discrete tax windfall in cash flow. [Microsoft, FY2026 Form 10-K, Note 11, tax reconciliation, carryforwards and cash taxes](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) · [Microsoft, FY2027 Q1 call, Q2 tax outlook](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1)

Existing debt refinances and each year draws **L × net investment**. Opening-debt interest begins at **4.10%** for all cases. It rises to **5.40%** in A and B and **5.60%** in C and D by P10. C peaks at **5.90% in P4–P5** to reflect stressed financing during redeployment. These are blended borrowing-cost judgments between the lower booked costs on existing debt and the newer note and lease terms. Current credit and maturity disclosures support using the same incremental debt share for all solvent cases. The borrowing is limited to net investment and does not increase to close an owner cash shortfall. Negative owner cash flow is funded by the existing owners at `r`, with shares fixed. [Microsoft, September 2026 Form 10-Q, Notes 5, 9 and 12 and MD&A Liquidity](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [Microsoft, October 29 424B2, note terms and capitalization](https://www.sec.gov/Archives/edgar/data/789019/000119312526442618/d150456d424b2.htm)

**Long-run growth and sensitivities.** Period-10 growth rates of **3.82% / 3.35% / 3.08% / 3.05%** converge to the `g` values in the terminal table. A retains more growth through cloud usage and premium attach. B surrenders some pricing power. C carries a smaller installed capacity base after redeployment. D grows from usage and remaining products after losing suite renewal economics. The growth assumptions are below or toward the low end of the CBO’s long-run nominal U.S. GDP range. Microsoft’s illustrative historical ROIC was **34.71% in FY2025** and **30.87% in FY2026** under research’s book-capital convention. The modeled **11–14%** returns on new capital are after-tax judgments above **r = 9.34%**, with **20.45–25.00% of terminal NOPAT** reinvested. These returns are below historical portfolio returns because the future mix includes more infrastructure and mature software. [CBO, The Budget and Economic Outlook: 2026 to 2036, Chapter 2 and nominal growth uncertainty](https://www.cbo.gov/publication/61882) · [Microsoft, FY2026 Form 10-K, income statement, balance sheets and lease note](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) · [Damodaran, January 2026 U.S. Margins and Return on Capital, industry rows](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html)

The rate sensitivities change `r` across every explicit and terminal cash flow. The borrowing sensitivity sets incremental debt funding to zero and retains refinancing and interest on existing debt. The ratios sensitivity holds the **P4** operating margin, capex, D&A and core working-capital ratios from P5 onward. Those four ratios are **49.29% / 35.00% / 22.20% / −2.00%** in A, **44.81% / 34.00% / 21.60% / −1.20%** in B, **42.89% / 28.50% / 20.90% / +1.60%** in C and **38.30% / 32.00% / 21.30% / +1.30%** in D. In that sensitivity, terminal investment follows the held ratios, implying new-capital returns of **10.54% / 8.46% / 10.81% / 6.27%**. This keeps the ratios in force into perpetuity. E has a recovery waterfall, so operating ratio and borrowing sensitivities do not apply.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| A | 52.73% | Agents gross margin of 70.9%, recurring paid software mix, fleet utilization and slower growth in selling and overhead | Enterprise workflow captivity and Azure fleet scale and engineering. Windows compatibility and LinkedIn support smaller lines. | 14.00% | Damodaran’s January U.S. Information Services after-tax ROC was **25.65%**. The forecast discounts it for heavier AI replacement and hyperscaler competition. [Damodaran, Information Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html) |
| B | 46.42% | Agents gross margin of 65.6% as lower unit costs are partly passed to customers, with stable base-suite margins | Enterprise workflow captivity supports portfolio excess return. Azure’s differential return is competed away. | 12.00% | The same **25.65%** Information Services benchmark supports the premium attached to durable software distribution. The competitive compute mix warrants a lower blended return. [Damodaran, Information Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html) |
| C | 48.50% | Agents gross margin of 67.2% after redeployment and normalized collection costs, with a smaller fleet and intact software economics | Enterprise workflow captivity and fleet reuse in diversified workloads | 12.00% | The **25.65%** Information Services benchmark and Microsoft’s higher historic aggregate ROIC support a residual premium. The reset and credit experience warrant a substantial discount. [Damodaran, Information Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html) |
| D | 40.37% | Agents gross margin of 61.0%, weaker suite attach and sustained product integration and selling costs | Azure shared-fleet efficiency is the material remaining barrier in this case. Azure accounts for about 56% of P10 revenue. Windows and LinkedIn retain narrower benefits. | 11.00% | Damodaran’s **25.65%** Information Services return is an upper comparison. Microsoft’s reported reuse of existing fleet capacity supports a modest premium in this case even as legacy suite pricing power erodes. [Damodaran, Information Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html) · [Microsoft, FY2027 Q1 call, Azure fleet utilization](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $595.08 | $407.44 | $457.58 | $418.60 |
| B | $397.53 | $282.45 | $311.15 | $289.67 |
| C | $341.68 | $246.53 | $273.66 | $252.25 |
| D | $269.94 | $199.21 | $216.88 | $194.63 |
| E | $0.00 | $0.00 | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Capture | 0.40 | $485.00 |
| B | Competitive Compute | 0.35 | $330.80 |
| C | Contract Reset | 0.15 | $287.04 |
| D | Workflow Unbundling | 0.09 | $229.48 |
| E | Distressed Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$373.49** |