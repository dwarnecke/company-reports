**Constants** — Valuation date **November 30, 2026** U.S. Central time · **`r = 0.0934 = 0.0493 + 0.0441`**, using the November 30 Treasury nominal 10-year par yield and Damodaran’s November 2026 implied U.S. equity risk premium, trailing 12 months with adjusted payout · **7.939469898 billion diluted WMT shares** · **$6.918 billion excess assets** · **`L = 64.292 / 167.501 = 38.38305443%`** · All amounts are nominal USD billions unless stated per share or as a percentage. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column][TREAS] · [Aswath Damodaran, NYU Stern, Equity Risk Premiums, prior-month adjusted-payout observation][ERP] · [Walmart Q3 FY27 Form 10-Q, cover, balance sheet and Notes 2–4][WQ]

## Outcome schedules and values

**Probability-weighted value is $41.32 per share.** The five going concerns range from **$22.86 to $54.98**. The restructuring case returns **$0.00** to common. The [PowerShell model](<C:/Users/Dylan/projects/company-reports/WMT/WMT-20261201T022936Z-aabd/workings/03-model-dcf.ps1>) reproduces the schedules, equity floors, sensitivities and weighted value. It passed the decimal discount check and reconciled the balance sheets in every run.

### Period 1 bridge

Period 1 runs from **December 1, 2026 through November 30, 2027**. Each subsequent period ends November 30, with period 10 ending November 30, 2036. Cash flow is discounted at each period end.

The common Q4 FY27 forecast is **$200.184 billion total revenue**, comprising **$136.002 billion Walmart U.S., $38.740 billion International, $25.424 billion Sam’s Club U.S. and $0.019 billion corporate**. The base is FY26 segment revenue less its first nine months. Forecast Q4 net sales of **$198.356 billion** imply **5.00%** growth against $188.913 billion. Q4 EBIT of **$9.143 billion** implies **5.00%** growth against $8.708 billion. Both are within management’s implied Q4 constant-currency ranges. Management expected approximately neutral Q4 currency effects. The International forecast includes the timing benefit of Flipkart’s sales event. Q4 capex is **$7.255 billion**, calculated from full-year capex at 4.0% of forecast net sales less nine-month actual capex. Q4 D&A is **$4.150 billion**, a judgment anchored to Q3’s $4.017 billion and the higher fixed-asset base. [Walmart FY26 Form 10-K, Note 11][WK] · [Walmart Q4 FY26 results, income statement][W26] · [Walmart Q3 FY27 Form 10-Q, pp. 8 and 16–18][WQ] · [Walmart Q3 FY27 presentation, guidance slide][WP] · [Walmart Q3 FY27 earnings call, PDF p. 8][WC]

The valuation starts after November 2026, so **65% of Q4 FY27**, or **$130.120 billion of revenue and $5.943 billion of EBIT**, enters period 1. The rest of period 1 consists of February–October FY28 and November FY28. The first nine months of FY28 grow from actual 9M FY27 segment revenue of **$369.954 billion U.S., $107.490 billion International, $77.016 billion Sam’s and $0.063 billion corporate**. November FY28 grows from the estimated November FY27 segment amounts. The **35%** November allocation is a seasonality judgment. Walmart does not disclose a monthly segment P&L. The FY28 stub uses normalized margins after the refund comparison, with early differences by case. [Walmart Q3 FY27 Form 10-Q, Note 6 and MD&A Overview][WQ]

| ID | Dec.–Jan. FY27 revenue | Feb.–Oct. FY28 revenue | Nov. FY28 revenue | Period 1 total | Period 1 EBIT |
|---|---:|---:|---:|---:|---:|
| A | 130.120 | 584.057 | 73.787 | 787.964 | 34.89 |
| B | 130.120 | 587.553 | 74.233 | 791.906 | 35.53 |
| C | 130.120 | 587.370 | 74.195 | 791.685 | 35.05 |
| D | 130.120 | 580.452 | 73.334 | 783.905 | 34.12 |
| E | 130.120 | 581.933 | 73.518 | 785.572 | 34.59 |

The October 31 balance sheet is the opening proxy. Actual November movements in cash, debt and working capital were unavailable. I carry the reported stocks to November 30 and exclude estimated November operating cash flows from the forecast and excess-asset bridge. This avoids counting that month as future cash flow. Any unreported change in November net liquidity remains an opening-value uncertainty. The declared dividend was still payable to the common class and is included in the opening common claim. [Walmart Q3 FY27 Form 10-Q, balance sheet and MD&A, Dividends][WQ]

### Annual operating and cash-flow schedules

`US / Intl / Sam` are segment revenues. Corporate other revenue adds **$0.07535 billion** each period. `GP / SG&A` are percentages of consolidated revenue. SG&A includes SBC. `I / T / NCI` are gross interest, normalized tax and minority earnings. `WC / Other` are investment outflows, so a negative amount is a release. `Debt +` is net borrowing. Owner cash flow is normalized common income plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing.

#### A — Retail Scale

**$40.8160 per share**, before and after the floor. Store traffic and services mix lift margins into the middle years. Competitive pricing keeps the mature operating margin near the recent business’s range. Owner cash flow improves as the current investment program matures.

| P | US / Intl / Sam | GP / SG&A % | EBIT | I / T / NCI | Common NI | D&A / Capex | WC / Other | Debt + | Owner cash flow |
|---:|---|---|---:|---|---:|---|---|---:|---:|
| 1 | 526.00 / 154.46 / 107.42 | 25.33 / 20.91 | 34.89 | 3.02 / 7.49 / 0.70 | 23.68 | 16.51 / 31.69 | 0.19 / 1.08 | 6.31 | 13.55 |
| 2 | 550.19 / 164.19 / 113.44 | 25.48 / 21.00 | 37.09 | 3.32 / 8.11 / 0.74 | 24.93 | 17.55 / 33.53 | −0.80 / 1.10 | 6.25 | 14.90 |
| 3 | 574.40 / 173.88 / 119.39 | 25.57 / 21.00 | 39.66 | 3.61 / 8.65 / 0.78 | 26.61 | 18.83 / 34.62 | −1.01 / 1.14 | 6.11 | 16.81 |
| 4 | 598.53 / 183.44 / 125.24 | 25.65 / 20.99 | 42.28 | 3.90 / 9.21 / 0.83 | 28.34 | 20.14 / 35.66 | −1.03 / 1.17 | 6.01 | 18.69 |
| 5 | 622.27 / 192.80 / 131.05 | 25.66 / 21.00 | 44.12 | 4.18 / 9.59 / 0.87 | 29.49 | 21.16 / 35.64 | −0.89 / 1.21 | 5.68 | 20.37 |
| 6 | 645.50 / 201.86 / 136.77 | 25.67 / 21.00 | 45.93 | 4.45 / 9.96 / 0.91 | 30.62 | 22.18 / 35.46 | −0.88 / 1.24 | 5.24 | 22.21 |
| 7 | 668.09 / 210.54 / 142.38 | 25.68 / 21.01 | 47.69 | 4.69 / 10.32 / 0.95 | 31.73 | 23.18 / 35.13 | −0.87 / 1.27 | 4.74 | 24.12 |
| 8 | 690.70 / 219.00 / 147.91 | 25.66 / 21.02 | 49.15 | 4.92 / 10.62 / 0.99 | 32.63 | 23.87 / 35.01 | −0.83 / 1.30 | 4.46 | 25.47 |
| 9 | 713.26 / 227.17 / 153.33 | 25.65 / 21.02 | 50.57 | 5.13 / 10.91 / 1.02 | 33.52 | 24.54 / 34.78 | −0.83 / 1.34 | 4.13 | 26.89 |
| 10 | 735.73 / 235.01 / 158.62 | 25.63 / 21.03 | 51.95 | 5.32 / 11.19 / 1.06 | 34.38 | 25.19 / 34.45 | −0.82 / 1.37 | 3.77 | 28.34 |

#### B — Merchant Platform

**$54.9770 per share**, before and after the floor. Seller services add assortment and higher-contribution revenue. The early fulfillment and software build consumes more cash. Later periods assume repeat merchant activity carries more sales per dollar of Walmart-owned inventory and fixed investment.

| P | US / Intl / Sam | GP / SG&A % | EBIT | I / T / NCI | Common NI | D&A / Capex | WC / Other | Debt + | Owner cash flow |
|---:|---|---|---:|---|---:|---|---|---:|---:|
| 1 | 528.92 / 155.31 / 107.59 | 25.39 / 20.91 | 35.53 | 3.02 / 7.64 / 0.70 | 24.17 | 16.73 / 32.84 | −0.28 / 1.74 | 6.74 | 13.34 |
| 2 | 557.48 / 165.87 / 113.84 | 25.65 / 21.06 | 38.43 | 3.34 / 8.42 / 0.75 | 25.92 | 18.00 / 36.00 | −0.93 / 1.81 | 7.25 | 14.29 |
| 3 | 588.01 / 176.73 / 120.12 | 25.90 / 21.05 | 42.96 | 3.68 / 9.43 / 0.80 | 29.06 | 19.60 / 38.27 | −1.42 / 1.91 | 7.36 | 17.25 |
| 4 | 620.64 / 187.87 / 126.43 | 26.15 / 21.03 | 47.87 | 4.03 / 10.52 / 0.85 | 32.48 | 21.32 / 40.67 | −1.52 / 2.02 | 7.62 | 20.25 |
| 5 | 653.12 / 198.86 / 132.69 | 26.28 / 21.02 | 51.86 | 4.38 / 11.40 / 0.89 | 35.19 | 22.65 / 40.77 | −1.56 / 2.01 | 7.13 | 23.75 |
| 6 | 685.23 / 209.60 / 138.86 | 26.42 / 21.00 | 55.96 | 4.72 / 12.30 / 0.94 | 38.00 | 23.98 / 40.63 | −1.60 / 1.98 | 6.54 | 27.51 |
| 7 | 716.75 / 219.97 / 144.90 | 26.55 / 20.99 | 60.14 | 5.03 / 13.23 / 0.99 | 40.90 | 25.31 / 40.24 | −1.62 / 1.94 | 5.85 | 31.50 |
| 8 | 747.81 / 230.05 / 150.84 | 26.57 / 21.00 | 62.91 | 5.30 / 13.83 / 1.04 | 42.75 | 26.30 / 39.77 | −1.27 / 1.90 | 5.41 | 34.06 |
| 9 | 778.22 / 239.75 / 156.65 | 26.60 / 21.01 | 65.63 | 5.55 / 14.42 / 1.08 | 44.58 | 27.25 / 39.08 | −1.26 / 1.84 | 4.76 | 36.93 |
| 10 | 807.80 / 248.98 / 162.29 | 26.62 / 21.02 | 68.27 | 5.78 / 15.00 / 1.12 | 46.37 | 28.16 / 38.16 | −1.24 / 1.76 | 4.04 | 39.89 |

#### C — Membership Economics

**$47.2672 per share**, before and after the floor. Renewals and additional shopping lift Sam’s sales and provide a smaller U.S. store benefit. The case carries additional capacity, rewards and delivery costs. The margin advantage stabilizes once the offer reaches a mature share of households.

| P | US / Intl / Sam | GP / SG&A % | EBIT | I / T / NCI | Common NI | D&A / Capex | WC / Other | Debt + | Owner cash flow |
|---:|---|---|---:|---|---:|---|---|---:|---:|
| 1 | 528.09 / 154.46 / 109.06 | 25.36 / 20.93 | 35.05 | 3.02 / 7.53 / 0.70 | 23.81 | 16.66 / 32.50 | −0.36 / 1.10 | 6.37 | 13.59 |
| 2 | 554.23 / 164.19 / 117.13 | 25.54 / 21.06 | 37.44 | 3.32 / 8.19 / 0.74 | 25.19 | 17.88 / 35.35 | −0.91 / 1.13 | 6.79 | 14.29 |
| 3 | 581.38 / 174.00 / 125.79 | 25.70 / 21.05 | 40.98 | 3.64 / 8.96 / 0.78 | 27.59 | 19.26 / 37.10 | −1.56 / 1.23 | 6.72 | 16.80 |
| 4 | 609.58 / 183.83 / 135.10 | 25.85 / 21.03 | 44.76 | 3.96 / 9.79 / 0.83 | 30.18 | 20.71 / 38.91 | −1.66 / 1.34 | 6.86 | 19.16 |
| 5 | 637.72 / 193.47 / 144.38 | 25.91 / 21.03 | 47.58 | 4.28 / 10.39 / 0.87 | 32.04 | 22.02 / 38.96 | −1.52 / 1.36 | 6.44 | 21.70 |
| 6 | 665.68 / 202.81 / 153.52 | 25.97 / 21.04 | 50.42 | 4.58 / 11.00 / 0.91 | 33.93 | 23.34 / 38.81 | −1.56 / 1.37 | 5.86 | 24.51 |
| 7 | 693.30 / 211.77 / 162.43 | 26.03 / 21.04 | 53.27 | 4.86 / 11.62 / 0.95 | 35.84 | 24.66 / 38.43 | −1.58 / 1.37 | 5.21 | 27.48 |
| 8 | 720.57 / 220.49 / 171.01 | 26.03 / 21.03 | 55.53 | 5.10 / 12.10 / 0.99 | 37.34 | 25.58 / 38.37 | −1.23 / 1.41 | 4.98 | 29.35 |
| 9 | 747.35 / 228.88 / 179.16 | 26.02 / 21.03 | 57.74 | 5.34 / 12.58 / 1.03 | 38.79 | 26.46 / 38.13 | −1.22 / 1.45 | 4.57 | 31.46 |
| 10 | 773.51 / 236.89 / 186.77 | 26.02 / 21.02 | 59.86 | 5.55 / 13.03 / 1.07 | 40.21 | 27.30 / 37.71 | −1.20 / 1.48 | 4.11 | 33.62 |

#### D — Delivery Convergence

**$28.4854 per share**, before and after the floor. Rivals’ shared delivery networks weaken trip growth and reduce the margin on serving delivered orders. Walmart defends the offer early, then reduces spending on projects with weak utilization. Purchasing scale preserves earnings on the retained retail base.

| P | US / Intl / Sam | GP / SG&A % | EBIT | I / T / NCI | Common NI | D&A / Capex | WC / Other | Debt + | Owner cash flow |
|---:|---|---|---:|---|---:|---|---|---:|---:|
| 1 | 523.08 / 154.10 / 106.65 | 25.30 / 20.95 | 34.12 | 3.02 / 7.31 / 0.69 | 23.10 | 16.56 / 32.37 | 0.59 / 0.97 | 6.66 | 12.40 |
| 2 | 543.74 / 163.11 / 111.88 | 25.26 / 21.12 | 33.90 | 3.48 / 7.30 / 0.73 | 22.39 | 17.60 / 34.55 | −0.68 / 0.97 | 6.62 | 11.77 |
| 3 | 561.68 / 171.84 / 116.77 | 25.13 / 21.16 | 33.76 | 3.80 / 7.19 / 0.77 | 22.00 | 18.67 / 33.89 | 0.70 / 0.93 | 6.47 | 11.61 |
| 4 | 576.57 / 180.17 / 121.27 | 25.00 / 21.20 | 33.37 | 4.12 / 7.02 / 0.81 | 21.42 | 19.67 / 32.93 | 0.86 / 0.89 | 5.76 | 12.17 |
| 5 | 591.46 / 188.31 / 125.71 | 24.98 / 21.19 | 34.35 | 4.40 / 7.19 / 0.85 | 21.92 | 20.10 / 31.79 | −0.76 / 0.88 | 4.53 | 14.64 |
| 6 | 606.34 / 196.19 / 130.09 | 24.97 / 21.18 | 35.32 | 4.62 / 7.37 / 0.88 | 22.45 | 20.52 / 30.50 | −0.77 / 0.87 | 3.87 | 16.24 |
| 7 | 621.20 / 203.74 / 134.38 | 24.95 / 21.17 | 36.27 | 4.81 / 7.55 / 0.92 | 22.99 | 20.92 / 29.07 | −0.78 / 0.85 | 3.16 | 17.92 |
| 8 | 636.52 / 211.11 / 138.68 | 24.93 / 21.18 | 37.02 | 4.97 / 7.69 / 0.95 | 23.41 | 21.24 / 28.77 | −0.64 / 0.84 | 2.97 | 18.65 |
| 9 | 652.33 / 218.25 / 142.98 | 24.92 / 21.19 | 37.78 | 5.11 / 7.84 / 0.98 | 23.84 | 21.56 / 28.42 | −0.65 / 0.82 | 2.70 | 19.51 |
| 10 | 668.64 / 225.13 / 147.27 | 24.90 / 21.20 | 38.52 | 5.24 / 7.99 / 1.01 | 24.28 | 21.86 / 28.01 | −0.66 / 0.81 | 2.41 | 20.40 |

#### E — Supplier Reset

**$22.8561 per share**, before and after the floor. The procurement shock compresses gross margin and consumes working capital through periods 3–4. Private label, sourcing changes and lower expansion spending support recovery in cash flow at a lower margin than A.

| P | US / Intl / Sam | GP / SG&A % | EBIT | I / T / NCI | Common NI | D&A / Capex | WC / Other | Debt + | Owner cash flow |
|---:|---|---|---:|---|---:|---|---|---:|---:|
| 1 | 524.75 / 153.49 / 107.25 | 25.33 / 20.92 | 34.59 | 3.02 / 7.42 / 0.69 | 23.46 | 16.46 / 31.26 | 0.63 / 0.98 | 6.30 | 13.35 |
| 2 | 546.79 / 162.09 / 112.77 | 25.14 / 21.10 | 33.20 | 3.56 / 7.26 / 0.73 | 21.64 | 17.42 / 32.46 | −0.71 / 0.98 | 5.88 | 12.21 |
| 3 | 563.74 / 170.03 / 117.62 | 24.67 / 21.13 | 30.18 | 3.86 / 6.45 / 0.77 | 19.11 | 18.22 / 31.72 | 3.46 / 0.92 | 6.86 | 8.09 |
| 4 | 575.01 / 177.17 / 121.68 | 24.20 / 21.15 | 26.66 | 4.21 / 5.50 / 0.80 | 16.15 | 18.88 / 30.59 | 3.82 / 0.85 | 6.29 | 6.06 |
| 5 | 586.61 / 184.11 / 125.74 | 24.23 / 21.10 | 28.00 | 4.53 / 5.75 / 0.83 | 16.90 | 19.28 / 29.74 | −0.58 / 0.84 | 4.11 | 10.29 |
| 6 | 598.53 / 190.80 / 129.78 | 24.25 / 21.06 | 29.38 | 4.73 / 6.04 / 0.86 | 17.75 | 19.67 / 28.80 | −0.60 / 0.83 | 3.59 | 11.99 |
| 7 | 610.80 / 197.19 / 133.81 | 24.28 / 21.01 | 30.80 | 4.91 / 6.34 / 0.89 | 18.66 | 20.06 / 27.79 | −0.62 / 0.81 | 3.04 | 13.78 |
| 8 | 623.73 / 203.50 / 137.82 | 24.27 / 21.01 | 31.50 | 5.05 / 6.47 / 0.92 | 19.04 | 20.36 / 27.25 | −0.36 / 0.80 | 2.81 | 14.52 |
| 9 | 637.35 / 209.71 / 141.82 | 24.26 / 21.00 | 32.21 | 5.19 / 6.62 / 0.94 | 19.44 | 20.67 / 26.67 | −0.37 / 0.79 | 2.46 | 15.48 |
| 10 | 651.69 / 215.79 / 145.79 | 24.25 / 21.00 | 32.93 | 5.33 / 6.76 / 0.97 | 19.87 | 20.98 / 26.04 | −0.38 / 0.77 | 2.10 | 16.50 |

### End-period operating balance sheets

Each cell shows **total operating assets / interest-bearing debt / parent book equity**. Minority equity is **$6.538 billion** and financing hedge liabilities are **$1.382 billion** in every row. The account formulas below give the gross operating balances behind the table.

| Period | A | B | C | D | E |
|---:|---|---|---|---|---|
| Opening | 304.70 / 64.29 / 95.29 | 304.70 / 64.29 / 95.29 | 304.70 / 64.29 / 95.29 | 304.70 / 64.29 / 95.29 | 304.70 / 64.29 / 95.29 |
| 1 | 326.92 / 70.60 / 105.42 | 329.07 / 71.04 / 106.11 | 328.14 / 70.66 / 105.51 | 326.88 / 70.96 / 105.99 | 326.11 / 70.59 / 105.40 |
| 2 | 349.57 / 76.85 / 115.45 | 355.22 / 78.28 / 117.75 | 352.87 / 77.45 / 116.41 | 349.67 / 77.57 / 116.61 | 347.18 / 76.47 / 114.84 |
| 3 | 372.06 / 82.96 / 125.25 | 382.46 / 85.64 / 129.56 | 378.31 / 84.17 / 127.21 | 370.23 / 84.04 / 126.99 | 365.75 / 83.33 / 125.86 |
| 4 | 394.27 / 88.97 / 134.90 | 410.82 / 93.26 / 141.79 | 404.46 / 91.04 / 138.22 | 388.25 / 89.80 / 136.24 | 381.45 / 89.62 / 135.95 |
| 5 | 415.38 / 94.65 / 144.02 | 437.89 / 100.39 / 153.23 | 429.33 / 97.48 / 148.56 | 404.65 / 94.33 / 143.52 | 395.90 / 93.73 / 142.55 |
| 6 | 435.21 / 99.88 / 152.42 | 463.36 / 106.92 / 163.73 | 452.64 / 103.34 / 157.98 | 419.28 / 98.20 / 149.73 | 409.02 / 97.32 / 148.31 |
| 7 | 453.57 / 104.62 / 160.03 | 486.92 / 112.78 / 173.12 | 474.14 / 108.55 / 166.33 | 432.01 / 101.36 / 154.80 | 420.72 / 100.36 / 153.19 |
| 8 | 471.13 / 109.08 / 167.19 | 508.86 / 118.19 / 181.81 | 494.56 / 113.53 / 174.33 | 444.15 / 104.33 / 159.56 | 431.65 / 103.17 / 157.70 |
| 9 | 487.76 / 113.21 / 173.82 | 528.93 / 122.95 / 189.45 | 513.72 / 118.09 / 181.66 | 455.64 / 107.03 / 163.89 | 441.76 / 105.64 / 161.66 |
| 10 | 503.35 / 116.97 / 179.86 | 546.89 / 126.99 / 195.93 | 531.45 / 122.20 / 188.25 | 466.42 / 109.44 / 167.77 | 451.00 / 107.73 / 165.02 |

The opening operating assets are **$11.000 cash, $88.010 working-capital assets, $152.871 net fixed assets including finance-lease assets, $16.001 operating lease assets, and $36.815 goodwill and other operating assets**. The opening claims are **$103.960 working-capital liabilities, $16.860 operating lease liabilities, $16.376 other operating liabilities including income taxes, $64.292 interest-bearing debt, $1.382 financing hedges, $6.538 minority equity, and $95.289 parent equity**. Both sides total **$304.697 billion** after the excess assets leave the operating balance sheet. [Walmart Q3 FY27 Form 10-Q, balance sheet and Note 4][WQ]

For each forecast period, gross working-capital assets equal **$88.010 × revenue / $745.179**. Working-capital liabilities equal those assets less ending net working capital, which rolls from **−$15.950** by the investment shown above. Fixed assets roll by capex less D&A. Operating right-of-use assets and liabilities increase by the same amount, **$16.001 × (revenue / $745.179 − 1)** relative to opening. Other operating assets roll by other reinvestment less the change in operating cash. Other operating liabilities, financing hedge liabilities and minority equity are held at their opening amounts. Interest-bearing debt rolls by net borrowing, and parent equity rolls by common income less owner cash flow. Minority earnings are treated as distributed to minority holders. The displayed balances are rounded, and the reconciliation uses full-precision values.

### Terminal and present-value bridge

The model grows period-10 revenue, EBIT and minority earnings at `g`. Period-11 interest uses period-10 closing debt. Period-11 reinvestment is `g/R × NOPAT`. The Gordon value then grows period-11 owner cash flow at `g`. This imposes a steady overall cash-flow ratio after period 11. The immediate debt growth from modeled period-11 borrowing is **1.98% to 3.39%** across cases, so the Gordon assumption approximates the subsequent path of interest as a share of revenue. The implied period-11 capex ratios below check that the mandated terminal reinvestment is consistent with the period-10 cost and asset base.

| ID | P10 growth | `g` | `r` | `R` | NOPAT reinvested | P11 EBIT / Interest / NCI | P11 NOPAT / Common NI | P11 net investment / borrowing | P11 owner cash flow | Capex as % of revenue, P10 → implied P11 |
|---|---:|---:|---:|---:|---:|---|---|---|---:|---|
| A | 3.254% | 3.00% | 9.34% | 13.00% | 23.077% | 53.513 / 5.498 / 1.089 | 40.670 / 35.402 | 9.385 / 3.602 | 29.619 | 3.050% → 2.978% |
| B | 3.783% | 3.35% | 9.34% | 16.00% | 20.938% | 70.559 / 5.968 / 1.158 | 53.625 / 47.931 | 11.228 / 4.310 | 41.013 | 3.130% → 3.136% |
| C | 3.616% | 3.20% | 9.34% | 14.00% | 22.857% | 61.778 / 5.743 / 1.100 | 46.952 / 41.487 | 10.732 / 4.119 | 34.874 | 3.150% → 3.102% |
| D | 2.710% | 2.60% | 9.34% | 11.50% | 22.609% | 39.523 / 5.363 / 1.039 | 30.038 / 24.923 | 6.791 / 2.607 | 20.738 | 2.690% → 2.704% |
| E | 2.467% | 2.40% | 9.34% | 11.00% | 21.818% | 33.724 / 5.440 / 0.994 | 25.462 / 20.360 | 5.555 / 2.132 | 16.937 | 2.570% → 2.557% |

Walmart’s own historical ROI was **15.0% FY24, 15.5% FY25, 15.1% FY26 and 15.4% trailing October 2026**. Its numerator adds back D&A and rent and its denominator uses a grossed-up asset base. The scenario `R` values are judgments about after-tax returns on **new** capital. Target’s reported after-tax ROIC was **13.4%** in the prior trailing year and **16.5%** in the latest one, which included tariff refunds. Costco’s FY26 after-tax operating income divided by average gross book debt and equity is **22.879%**, derived from **$11.685 billion EBIT**, a **24.7%** tax rate and average gross book capital of **$38.4585 billion**. The Costco denominator includes current and long-term reported debt and equity, retains cash, and excludes operating lease liabilities. These measures anchor the judgments without equating the businesses’ accounting returns. [Walmart FY24 Form 10-K, MD&A Returns][W24] · [Walmart FY26 Form 10-K, MD&A Returns][WK] · [Walmart Q3 FY27 Form 10-Q, pp. 22–23][WQ] · [Target Q3 2026 Form 10-Q, After-Tax Return on Invested Capital and Note 3][TQ] · [Costco FY26 Form 10-K, effective tax rate, income statement and balance sheets][COST]

| ID | PV of periods 1–10 | Terminal value at P10 | PV of terminal value | Excess assets | Unfloored value/share | Floored value/share |
|---|---:|---:|---:|---:|---:|---:|
| A | 125.849 | 467.180 | 191.291 | 6.918 | $40.8160 | $40.8160 |
| B | 149.217 | 684.693 | 280.353 | 6.918 | $54.9770 | $54.9770 |
| C | 135.795 | 567.979 | 232.564 | 6.918 | $47.2672 | $47.2672 |
| D | 93.256 | 307.686 | 125.985 | 6.918 | $28.4854 | $28.4854 |
| E | 74.620 | 244.049 | 99.928 | 6.918 | $22.8561 | $22.8561 |

### F — Financial Restructuring

**$0.00 per share.** The middle case assumes a compulsory restructuring at period 3. The recovery test uses the filed balance sheet as a scale proxy for stressed realizations and claims. The recovery assumptions are judgments. Applying them gives **$147.113 billion realizable assets** against **$185.281 billion of senior and operating claims and costs**, a **$38.168 billion** shortfall before common. Its discounted unfloored residual is **−$3.6777 per share**. That negative amount measures the shortfall, and common recovery floors at zero. Cash and investment recoveries already enter the waterfall. [Walmart Q3 FY27 Form 10-Q, balance sheet and Notes 3–4][WQ]

| Recovery item | Base and recovery assumption | Realizable assets or claims |
|---|---|---:|
| Available cash | $13.432 less $6.000 potentially unavailable for transfer | 7.432 |
| Receivables | 80% of $12.769 | 10.215 |
| Inventory | 70% of $70.630 | 49.441 |
| Fixed assets and finance-lease rights | 50% of $152.871 | 76.436 |
| Fair-value investments | 80% of $4.486 | 3.589 |
| Remaining assets | No separately realizable amount assumed | 0.000 |
| **Total realizable assets** | | **147.113** |
| Debt and finance leases, financing hedges, trade and accrued liabilities, income tax payable | $64.292 + $1.382 + $71.410 + $32.550 + $0.487 | 170.121 |
| Operating lease claims | 25% of $16.860 | 4.215 |
| Other operating claims | 50% of $15.889 | 7.945 |
| Restructuring costs | Judgment | 3.000 |
| **Total claims and costs** | | **185.281** |

## Material assumptions and evidence

All sources were retrieved on **November 30, 2026** in U.S. local time. Forecast rates and recovery assumptions are judgments. The November equity premium is the latest observation dated within the local valuation date. The NYU page also displayed a **4.62%** observation explicitly dated December 1. Its associated Treasury input is not the official November 30 par-curve observation. [Damodaran, NYU Stern, Equity Risk Premiums][ERP] · [U.S. Treasury, November par curve][TREAS]

### Common assumptions for A–E

| Assumption | Value and application | Evidence |
|---|---|---|
| Opening excess assets and invested capital | Cash of **$13.432** less **$6.000** potentially trapped and **$5.000** minimum domestic operating cash leaves **$2.432**. Add **$4.486** investments at reported fair value. The $5.000 minimum is a judgment for settlement and seasonal requirements. Its domestic component grows with revenue from the **$745.179** trailing base. The local cash reserve stays at $6.000. Investment income and fair-value movements are excluded from forecast earnings. Asset tax bases and repatriation costs were unavailable, so there is no separate realization-tax adjustment. | [Walmart Q3 FY27 10-Q, balance sheet, Note 4 and Liquidity][WQ] · [Walmart FY26 10-K, Note 1, cash equivalents][WK] |
| Debt, leases and other liabilities | Gross debt is **$12.277 short-term + $3.221 current long debt + $41.962 noncurrent debt + $6.832 finance leases**. Invested capital adds financing hedge liabilities and book common and minority claims, including the **$1.984** declared common dividend, then subtracts excess assets. The **$1.382** hedges relate to debt and enter invested capital as financing claims outside interest-bearing principal. The effective coupon models their running effects. Operating leases remain operating, with rent in costs. Trade and supplier-finance balances, accrued taxes, self-insurance, benefit and pension balances, and the remaining deferred tax and operating liabilities are operating. The filings do not supply a separate material loan warehouse or deposit financing balance for the consolidated model. | [Walmart Q3 FY27 10-Q, balance sheet and Notes 3–4][WQ] · [Walmart FY26 10-K, Notes 1, 4–6 and 10][WK] |
| Financing and payouts | Borrow **`L × net investment`** each year. Refinance scheduled principal and charge interest on opening debt. Effective rates are **4.70% in P1**, then **4.70% A–C, 4.90% D and 5.05% E**. The mix reflects existing coupons, commercial paper, finance leases and newer issues. Peak annual net borrowing is **$6.31 / $7.62 / $6.86 / $6.66 / $6.86 billion** for A–E. Minimum EBIT to gross interest is **9.76× / 11.51× / 10.79× / 7.35× / 6.17×**. The amounts assume continued access to term refinancing and cash generation. The **$15 billion** undrawn facilities support commercial paper, while recent term issuance shows capacity to raise longer funding. Parent owners receive or supply modeled owner cash at `r`. Share count stays constant, with no separate buyback gain, share issue or SBC addback. | [Walmart Q3 FY27 10-Q, Note 3, April and October debt issues and Capital Resources][WQ] |
| Tax, minority interests and SBC | Use **23.5%** normalized cash and income tax in P1, **24.0%** thereafter in A–D and **24.5%** in E, where lower U.S. profit shifts the mix. The U.S. statutory rate is **21.0%** before state and foreign effects. FY24–FY26 effective rates were **25.5%, 23.4%, 24.4%** and cash taxes were **$5.879, $5.884 and $5.364 billion**. Cash payments are affected by bonus depreciation and timing. Filed loss carryforwards were **$19.6 billion** and the loss and tax-credit DTA was **$4.615 billion**, with **$4.4 billion** of valuation allowances primarily related to NOLs. The P1 rate allows a modest realization and timing benefit. The model assumes a single normalized cash and book tax rate with fixed deferred balances. It assigns no further standalone value to carryforwards with undisclosed utilization. Minority earnings are **0.45% of International revenue**, anchored to trailing group minority earnings of **$0.628 billion**. SBC embedded in SG&A is **0.40% of revenue**, or **0.45% in B** for technology and seller-service labor. FY26 SBC excluding the discrete PhonePe charge was **$2.881 billion**. | [Walmart FY26 10-K, MD&A tax changes, income and cash-flow statements, Notes 3 and 8][WK] · [Walmart Q3 FY27 10-Q, pp. 3 and 25–26][WQ] · [Walmart Q3 FY27 presentation, FY27 effective-tax guidance][WP] |
| Forecast treatment of refund and discrete items | Q4 FY27 gross margin is **25.00%** of revenue and EBIT is **$9.143 billion**. The FY28 stub has no new tariff refund benefit. It retains competitive price investment through the gross margin assumptions. Investment marks, the incremental PhonePe SBC event and disclosed one-time charges are excluded from future operating earnings. Ongoing claims, compensation and operating costs remain in SG&A. Walmart’s FY26 reported gross margin and SG&A on total revenue were about **24.93% and 20.74%**, compared with Q3 FY27 about **25.33% and 21.22%**. The filed **$3.0 billion** gross refund and the CFO’s account that most went into pricing support a normalized margin between a gross-credit extrapolation and a full refund subtraction with all price spending retained. | [Walmart FY26 Form 10-K, p. 52][WK] · [Walmart Q3 FY27 10-Q, Note 5 and MD&A][WQ] · [Walmart November 20 buy-side call, pp. 7–9][WB] |
| Revenues after P1 | P2/P4/P7/P10 **price and mix** are **2.0/2.0/1.9/1.9% U.S., 2.3/2.2/2.0/1.95% International and 1.7/1.8/1.8/1.8% Sam’s**. Base **transactions, units, footprint and ordinary fee contribution** are **2.6/2.2/1.6/1.25 pp U.S., 4.0/3.3/2.3/1.50 pp International and 3.9/3.1/2.3/1.65 pp Sam’s**. Each series is interpolated linearly between the stated periods. Case changes below add to the corresponding growth rate. These are segment-level estimates on total revenue. They include steady-state net sales and fee growth, with no separate FX tailwind beyond the FY28 stub. | Walmart U.S. Q3 ex-fuel transactions grew 1.5%, average ticket 1.4% and like-for-like inflation 1.2%. The base allows continued share and service gains as those contributions moderate with scale. International and Sam’s had stronger latest growth but significant currency, event and fuel effects. [Walmart Q3 FY27 presentation, segment slides][WP] · [Walmart FY26 10-K, segment MD&A][WK] |
| Net operating reinvestment | Capex and D&A run through net fixed assets. `Other` includes acquisition and operating-asset investment plus funding the domestic cash minimum. The opening operating WC deficit retains existing supplier terms. Period changes are modeled from the ratios below. One-off financing purchases of minorities are excluded. No future PhonePe sale or unusual cash remittance is included. | FY24–FY26 cash capex was **$20.606/$23.783/$26.642 billion** and trailing capex **$30.636 billion**, versus **$15.504 billion** trailing D&A. FY24–FY26 operating WC investment was **−$2.411/$0.254/−$0.639 billion**, versus **+$0.809 billion** trailing. Acquisitions varied widely. Technology capex is bundled in filed allocations, and operating R&D and software expense remain in operating costs. [Walmart FY26 10-K, p. 56 and Notes 1 and 11][WK] · [Walmart Q3 10-Q, pp. 8 and 23][WQ] |
| Terminal growth | The `g` values in the terminal bridge represent nominal growth at mature penetration. A–C preserve some store, fee or membership share gains. D–E retain smaller gains after the loss of a cost advantage. All P10 growth rates are within half a percentage point of `g`. | The September Fed projections had longer-run real GDP growth and PCE inflation each at **2.0%**. Mature Walmart growth is set below that broad nominal reference given retail maturity, regional mix and continuing competition. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1][FED] |

### Case inputs and margin progression

P1 growth inputs apply to the FY28 stub for **U.S. / International / Sam’s**. The four entries in a subsequent series are **P2 / P4 / P7 / P10**, interpolated linearly. Gross margins are before SG&A. For periods 1, 2, 4, 7 and 10, the five-entry investment series are ending **net WC / revenue** and the other operating-asset investment rate excluding the domestic cash reserve.

| ID | P1 FY28 stub inputs | Segment growth adjustments after P1, percentage points | Evidence for the pace |
|---|---|---|---|
| A | Growth **4.8 / 6.8 / 5.8%**. Gross/SG&A **25.40 / 21.00%**. Capex/D&A **4.10 / 2.10%**. | Base drivers only. | Grocery trips, pickup and delivery support the initial pace. Larger bases and normalizing currency, pharmacy and fuel effects reduce later growth. [Walmart Q3 presentation, slides 11–21][WP] |
| B | Growth **5.5 / 7.5 / 6.0%**. Gross/SG&A **25.47 / 21.00%**. Capex/D&A **4.25 / 2.12%**. | U.S. **+0.80/+1.35/+1.10/+0.65**. International **+0.50/+0.80/+0.65/+0.40**. Sam’s **+0.20/+0.35/+0.25/+0.15**. | Repeat seller use and broader assortment accelerate the fee contribution through P4. Merchant overlap, pricing competition and the growing base slow it after P4. Reported service growth includes fee changes. [Walmart November 20 buy-side call, pp. 11–12][WB] · [Amazon Q3 2026 10-Q, net sales by product and service group][AMZ] |
| C | Growth **5.3 / 6.8 / 7.7%**. Gross/SG&A **25.43 / 21.03%**. Capex/D&A **4.20 / 2.11%**. | U.S. **+0.35/+0.65/+0.65/+0.35**. International **0/+0.15/+0.12/+0.05**. Sam’s **+1.80/+2.50/+1.70/+0.80**. | Renewing cohorts and additional trips build through P4. The discount, competing clubs and household penetration constrain further acceleration. [Walmart bundle announcement, terms][BUNDLE] · [Costco FY26 10-K, Membership Fees and Renewal][COST] |
| D | Growth **4.1 / 6.5 / 4.9%**. Gross/SG&A **25.36 / 21.05%**. Capex/D&A **4.23 / 2.12%**. | U.S. **−0.65/−1.55/−1.05/−0.65**. International **−0.45/−0.65/−0.45/−0.30**. Sam’s **−0.70/−1.05/−0.80/−0.45**. | The largest share loss follows rival rollout, with some stabilization as Walmart redirects spending and retains essential trips. DoorDash’s proposed acquisition is a possible route to shared density and depends on approvals and execution. [DoorDash/Instacart Form 425, closing conditions][DASH] · [Target Q3 10-Q, Merchandise Sales by Fulfillment Channel][TQ] |
| E | Growth **4.5 / 6.0 / 5.6%**. Gross/SG&A **25.39 / 21.02%**. Capex/D&A **4.05 / 2.10%**. | U.S. **−0.40/−2.20/−1.45/−0.90**. International **−0.70/−1.30/−0.95/−0.55**. Sam’s **−0.45/−1.45/−1.00/−0.65**. | A broad terms change feeds through buying cycles and shelf prices, with the largest effect around P4. Sourcing adaptation reduces subsequent trip losses. Evidence shows narrower precedents, so the breadth and timing are scenario assumptions. [Walmart Q3 10-Q, Note 5, Walmex][WQ] · [FTC, Robinson–Patman guidance, cost justification and allowances][FTC] |

| ID | Gross margin / SG&A, P2/P4/P7/P10 | Capex / D&A, P2/P4/P7/P10 | WC / other asset investment, P1/P2/P4/P7/P10 | What drives the progression |
|---|---|---|---|---|
| A | **25.48/25.65/25.68/25.63%** / **21.00/20.99/21.01/21.03%** | **4.05/3.93/3.44/3.05%** / **2.12/2.22/2.27/2.23%** | **−2.00/−2.00/−2.05/−2.08/−2.10%** / **0.10%** throughout | Better mix and procurement support gross gains in P2–P4. Depreciation, claims and delivery absorb much of the gain in P5–P7. By P10 ongoing price competition and reinvestment limit retention. A mature capex ratio near 3% still exceeds D&A. [Walmart FY26 10-K, segment MD&A][WK] · [Walmart Q3 FY27 10-Q, Capital Allocation and Results of Operations][WQ] |
| B | **25.65/26.15/26.55/26.62%** / **21.06/21.03/20.99/21.02%** | **4.30/4.35/3.72/3.13%** / **2.15/2.28/2.34/2.31%** | **−2.05/−2.05/−2.15/−2.30/−2.35%** / **0.18/0.18/0.18/0.15/0.12%** | Seller and ad mix add almost one point of gross margin over A by P10. Support, fulfillment, wage and SBC costs keep SG&A near A through the build. Shipments for third parties limit owned-inventory needs, while ongoing software and fulfillment costs remain in the model. [Walmart Q3 results, Walmart Connect and marketplace][WR] · [Walmart buy-side call, seller services][WB] · [Amazon Q3 10-Q, Fulfillment and Operating Expenses][AMZ] |
| C | **25.54/25.85/26.03/26.02%** / **21.06/21.03/21.04/21.02%** | **4.23/4.19/3.60/3.15%** / **2.14/2.23/2.31/2.28%** | **−2.06/−2.06/−2.20/−2.35/−2.40%** / **0.10/0.10/0.11/0.10/0.10%** | Fees and trips contribute as renewals accumulate. Rewards, fulfillment and added capacity limit the gain to about four-tenths of an EBIT margin point versus A by P10. Deferred fees and turnover slightly improve net WC. The bundle’s intersegment allocation has no consolidated margin benefit in this schedule. [Walmart Q3 10-Q, Note 6 and Sam’s MD&A][WQ] · [Costco FY26 10-K, Membership and capital expenditures][COST] |
| D | **25.26/25.00/24.95/24.90%** / **21.12/21.20/21.17/21.20%** | **4.22/3.75/3.03/2.69%** / **2.15/2.24/2.18/2.10%** | **−1.96/−1.96/−1.65/−1.75/−1.80%** / **0.09/0.09/0.08/0.07/0.06%** | Defensive spend and reduced contribution per trip hurt P2–P4. Less new capacity helps cash conversion after P4 while costs already installed continue to depreciate. The P10 margin retains a buying-scale benefit while allowing for competitive delivery. [Walmart Q3 10-Q, Sam’s MD&A][WQ] · [Kroger FY25 10-K, eCommerce review and Note 19][KR] |
| E | **25.14/24.20/24.28/24.25%** / **21.10/21.15/21.01/21.00%** | **3.95/3.50/2.95/2.57%** / **2.12/2.16/2.13/2.07%** | **−1.95/−1.95/−1.00/−1.12/−1.15%** / **0.09/0.09/0.08/0.07/0.06%** | Loss of allowances and shorter effective trade financing reduce gross margin and consume WC through P4. Assortment and cost changes improve SG&A and releases thereafter. Store proximity survives and justifies continuing maintenance investment. [Walmart Q3 10-Q, Note 5][WQ] · [Walmart FY26 10-K, supplier programs and sourcing][WK] · [FTC guidance on allowances and cost justification][FTC] |

Rate sensitivities use **8.34%** and **10.34%** with the operating assumptions and benchmark `R` held fixed. The financing sensitivity sets incremental borrowing to zero in periods 1–11 and refinances opening debt at the assumed coupons. The ratio sensitivity holds period-4 gross margin, SG&A, capex, D&A and ending working-capital ratios through period 10. It then applies the required `g/R` reinvestment formula at period 11 with the held operating margin. In the base case, all changes in earnings and capital are discounted using the same 9.34%.

[TREAS]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611
[ERP]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
[WQ]: https://www.sec.gov/Archives/edgar/data/104169/000010416926000174/wmt-20261031.htm
[WK]: https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm
[W24]: https://www.sec.gov/Archives/edgar/data/104169/000010416924000056/wmt-20240131.htm
[W26]: https://www.sec.gov/Archives/edgar/data/104169/000010416926000032/earningsreleasefy26q4.htm
[WP]: https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningspresentationfy27.htm
[WR]: https://corporate.walmart.com/news/2026/11/walmart-releases-q3-fy27-earnings
[WC]: https://stock.walmart.com/_assets/_6eff40d47b6de9e4a6d86158aa985c07/walmart/db/938/10001/transcript_management_call/Earnings_Transcript_%28FY27_Q3%29.pdf
[WB]: https://stock.walmart.com/_assets/_a429a6fd7bf3707385113782a959bcea/walmart/db/938/10001/transcript_buy_side_follow_up_call/Transcript_-_Buy_Side_Follow_Up_Call.pdf
[TQ]: https://www.sec.gov/Archives/edgar/data/27419/000002741926000053/tgt-20261031.htm
[COST]: https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm
[AMZ]: https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm
[KR]: https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm
[DASH]: https://www.sec.gov/Archives/edgar/data/1579091/000114036126041119/ef20084547_425.htm
[BUNDLE]: https://corporate.walmart.com/news/2026/10/meet-your-120-life-hack
[FTC]: https://search.ftc.gov/advice-guidance/competition-guidance/guide-antitrust-laws/price-discrimination-robinson-patman-violations
[FED]: https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 4.60% | Maintain lower merchandise and local service costs while sharing much of the benefit through price. Ordinary services mix partly offsets wage, claims and depreciation. | Purchasing scale and local fulfillment across the large U.S. retail base. | **13.00%** | Near Target’s prior **13.4%** after-tax ROIC and below Walmart’s own recently reported ROI measures. [Target Q3 10-Q, ROIC][TQ] · [Walmart Q3 10-Q, Returns][WQ] |
| B | 5.60% | Merchant fees and measured ads support gross margin after ongoing fulfillment, seller support and software spending. | Both retail moats plus differentiated merchant access, measurement and fulfillment at meaningful scale. | **16.00%** | Within Target’s two reported trailing returns and below Costco’s derived **22.879%** gross-capital return. Amazon’s filing supports the service mechanism. [Target Q3 10-Q, ROIC][TQ] · [Costco FY26 10-K, financial statements][COST] · [Amazon Q3 10-Q, seller services and fulfillment][AMZ] |
| C | 5.00% | Retained fees and cross-format shopping exceed benefit costs and the loss of some standalone fees. | Both retail moats plus paid household membership spanning Walmart U.S. and Sam’s. | **14.00%** | Modest uplift over Target’s prior return, well below the Costco membership comparator’s gross-capital return. [Target Q3 10-Q, ROIC][TQ] · [Costco FY26 10-K, Membership and financial statements][COST] |
| D | 3.70% | Shared delivery makes local service pricing competitive. Buying scale supports the retained retail base. | Purchasing scale across the large U.S. retail base. | **11.50%** | Discount to Target’s **13.4%** prior after-tax return for the loss of Walmart’s delivery advantage. [Target Q3 10-Q, ROIC and fulfillment channels][TQ] |
| E | 3.25% | Sourcing changes and lower overhead cushion a permanent reduction in favorable supplier economics. | Store proximity and integrated local fulfillment across the U.S. network. | **11.00%** | Further discount to Target’s prior return for weaker merchandise economics. Target’s store-fulfillment disclosure supports the remaining mechanism. [Target Q3 10-Q, ROIC and fulfillment channels][TQ] |

## Sensitivities

USD per share, after the equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $48.90 | $34.96 | $35.68 | $39.39 |
| B | $67.17 | $46.33 | $48.76 | $47.57 |
| C | $57.25 | $40.12 | $41.45 | $43.11 |
| D | $33.64 | $24.68 | $24.49 | $27.15 |
| E | $26.85 | $19.89 | $19.35 | $19.72 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Retail Scale | 0.50 | $40.82 |
| B | Merchant Platform | 0.20 | $54.98 |
| C | Membership Economics | 0.10 | $47.27 |
| D | Delivery Convergence | 0.15 | $28.49 |
| E | Supplier Reset | 0.04 | $22.86 |
| F | Financial Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$41.32** |