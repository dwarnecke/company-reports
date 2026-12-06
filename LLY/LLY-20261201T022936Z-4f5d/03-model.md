**Constants — November 30, 2026 | `r = 0.0955 = 0.0493 + 0.0462` exactly | Treasury 10-year nominal par yield, November 30, 2026 | Damodaran trailing-12-month implied U.S. ERP with adjusted payout, December 1, 2026 posting | diluted shares 892.245031 million | excess assets $4.397553 billion | `L = 49.503 / 86.200 = 0.5742807424593967517401392111` | schedules in USD billions except rates and per-share values.** [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, current and previous month](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

## Outcome schedules

The model produces **$680.18 per share probability-weighted**, using all seven probabilities from Weigh. Damodaran’s newest posting was available on the valuation evening and carries a December 1 label. Using his November observation of 4.41% instead produces a 9.34% discount rate and **$700.61 per share**. Both runs use Treasury’s November 30 par yield. External sources were retrieved November 30, 2026, U.S. Central time. [DCF calculation and balance checks](C:/Users/Dylan/projects/company-reports/LLY/LLY-20261201T022936Z-4f5d/workings/03-model-dcf.ps1), [Editable inputs](C:/Users/Dylan/projects/company-reports/LLY/LLY-20261201T022936Z-4f5d/workings/03-model-inputs.ps1).

### Opening bridge and shared sales

The $91.50 billion FY2026 revenue midpoint less filed nine-month revenue of $67.17 billion gives **$24.33 billion for Q4**. Q3 reported $24.397 billion, including approximately $0.900 billion of milestones and other revenue benefits. The Q4 estimate implies modest growth from Q3 after those benefits. Removing $0.910 billion of nine-month Jardiance milestones and $0.490 billion of other identified Q3 benefits yields a **$90.10 billion recurring FY2026 sales base**. The Q4 cost build implies $12.53 billion of normalized EBIT and $9.77 billion of normalized net income. Combined with nine-month reported gross profit less internal R&D and selling expense, it implies a 52.30% FY2026 performance margin within management’s 52.0%–52.5% range. Management’s $35–$36 non-GAAP EPS guidance includes acquired IPR&D through September. The model puts external development payments in reinvestment and uses normalized earnings for the forecast. [Lilly September 2026 Form 10-Q, statement of operations and Item 2](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly Q3 2026 results, Financial Highlights and 2026 Financial Guidance](https://investor.lilly.com/news-releases/news-release-details/lilly-reports-third-quarter-2026-financial-results-raises-full).

Period 1 comprises **December 2026 plus January–November 2027**, using 31/92 of Q4 and 334/365 of calendar 2027 sales. Later periods combine the preceding December with January–November of the following calendar year, with leap days included. Cash is valued at each November 30 period end. Period 1 growth in the schedules uses the recurring FY2026 base as its comparison. It is a measure of the opening sales step-up. Later growth compares consecutive model periods.

| Opening cash bridge | USD bn |
|---|---:|
| September 30 cash and equivalents, filed | 4.885 |
| October–November normalized net income, including $0.265 interest | +6.475 |
| D&A | +0.398 |
| PP&E and software expenditure | −2.055 |
| Working-capital investment | −0.900 |
| Merida upfront cash, estimated | −1.000 |
| Other business-development cash, estimated | −0.300 |
| Repurchases, estimated | −0.250 |
| Dividend reserved for November 13 holders of record | −1.544 |
| November 30 cash after reserving the dividend | **5.709** |
| Minimum operating cash | −2.500 |
| Selected marketable investments | +1.189 |
| Excess assets | **4.398** |

The bridge allocates 61/92 of modeled Q4 operations to the elapsed months. Merida closed in October for up to $2.9 billion inclusive of contingent payments. Its upfront amount and the November balance sheet are undisclosed. I assumed no intervening net debt issuance. The November 13 record date precedes valuation even though the $1.73 dividend is payable December 10. The reserve removes that entitlement from opening equity once. [Lilly September 2026 Form 10-Q, balance sheet, Note 4 subsequent events and Note 8](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly October 26 dividend declaration, record and payment dates](https://investor.lilly.com/news-releases/news-release-details/lilly-declares-fourth-quarter-2026-dividend).

Lilly reports one operating segment. The schedules project that segment using product and therapeutic-area drivers. The following revenue is shared by A–F. The three cardiometabolic lines in this table join the four incretin lines in each outcome to form total cardiometabolic revenue. The common assumptions preserve a separate expiry and pricing path for Jardiance, Trulicity and Verzenio.

| Year | Jardiance | Trulicity | Other cardiometabolic | Verzenio | Other oncology | Immunology | Neuroscience | Other |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 3.96 | 3.58 | 3.80 | 6.06 | 5.03 | 6.08 | 2.09 | 0.79 |
| 2028 | 3.85 | 2.76 | 4.02 | 5.80 | 5.82 | 6.67 | 2.50 | 0.78 |
| 2029 | 2.60 | 2.19 | 4.22 | 6.03 | 6.64 | 7.21 | 2.88 | 0.80 |
| 2030 | 1.99 | 1.91 | 4.39 | 6.28 | 7.45 | 7.39 | 3.24 | 0.82 |
| 2031 | 1.71 | 1.75 | 4.57 | 5.26 | 8.20 | 7.54 | 3.56 | 0.83 |
| 2032 | 1.58 | 1.66 | 4.75 | 4.13 | 8.88 | 7.83 | 3.86 | 0.85 |
| 2033 | 1.53 | 1.62 | 4.90 | 3.70 | 9.42 | 8.21 | 4.13 | 0.86 |
| 2034 | 1.53 | 1.62 | 5.05 | 3.53 | 9.90 | 8.55 | 4.38 | 0.88 |
| 2035 | 1.54 | 1.63 | 5.20 | 3.52 | 10.30 | 8.89 | 4.60 | 0.90 |
| 2036 | 1.57 | 1.67 | 5.35 | 3.55 | 10.72 | 9.25 | 4.79 | 0.92 |

In the schedules, **NI** is normalized net income to common after interest, tax and SBC. **Other investment** includes new external investment and settlements of opening acquisition liabilities. The balance sheet column presents ending operating assets, operating liabilities, debt and book operating equity in that order. The building blocks and checks use unrounded amounts.

### A — Protected Franchise · $704.72 per share

Paid volume and utilization support early margins. Lower net prices, rising replacement spending and scheduled U.S. tirzepatide erosion reduce later growth and margin. Partial successor uptake helps offset the erosion. The present value of periods 1–10 is $310.66 billion and the present value of terminal cash flows is $313.73 billion.

| November end | Tirzepatide US / ex-US | Foundayo / successors | Sales / growth % | EBIT / margin % | Interest / tax / NI | D&A / capex / ΔWC / other investment | Net borrowing / owner cash | Assets / op. liabilities / debt / equity |
|---|---|---|---|---|---|---|---|---|
| 2027 | 45.59 / 28.21 | 2.13 / 0.00 | 107.33 / 19.1 | 56.76 / 52.9 | 1.58 / 11.04 / 44.14 | 3.37 / 13.73 / 1.92 / 6.40 | 10.73 / 36.19 | 172.76 / 64.02 / 60.23 / 48.51 |
| 2028 | 50.81 / 33.68 | 3.59 / 0.46 | 120.74 / 12.5 | 65.20 / 54.0 | 2.05 / 12.63 / 50.52 | 4.59 / 14.85 / 1.96 / 6.25 | 10.61 / 42.66 | 197.43 / 70.22 / 70.84 / 56.37 |
| 2029 | 55.68 / 38.53 | 5.06 / 1.41 | 133.27 / 10.4 | 71.97 / 54.0 | 2.55 / 14.02 / 55.40 | 5.60 / 15.59 / 1.81 / 6.36 | 10.44 / 47.66 | 221.39 / 76.01 / 81.27 / 64.11 |
| 2030 | 59.20 / 42.41 | 6.42 / 3.33 | 144.83 / 8.7 | 77.63 / 53.6 | 3.09 / 15.21 / 59.34 | 6.66 / 15.93 / 1.65 / 6.63 | 10.08 / 51.86 | 244.25 / 81.32 / 91.35 / 71.58 |
| 2031 | 61.33 / 45.90 | 7.60 / 4.87 | 153.15 / 5.7 | 80.56 / 52.6 | 3.65 / 15.84 / 61.06 | 7.50 / 15.16 / 0.92 / 7.16 | 9.04 / 54.36 | 263.90 / 85.23 / 100.39 / 78.28 |
| 2032 | 62.45 / 48.91 | 8.64 / 6.37 | 159.91 / 4.4 | 82.35 / 51.5 | 4.17 / 16.26 / 61.93 | 8.16 / 13.91 / 0.62 / 7.36 | 7.89 / 56.08 | 281.41 / 89.01 / 108.28 / 84.12 |
| 2033 | 62.96 / 51.17 | 9.48 / 7.87 | 165.85 / 3.7 | 83.25 / 50.2 | 4.60 / 16.52 / 62.14 | 8.62 / 13.77 / 0.45 / 8.62 | 8.16 / 56.08 | 299.03 / 92.41 / 116.44 / 90.18 |
| 2034 | 63.53 / 53.10 | 10.22 / 10.29 | 172.56 / 4.1 | 84.56 / 49.0 | 5.07 / 16.69 / 62.80 | 8.97 / 13.72 / 0.71 / 10.01 | 8.88 / 56.21 | 318.15 / 96.07 / 125.32 / 96.76 |
| 2035 | 63.52 / 54.63 | 10.82 / 12.79 | 178.35 / 3.4 | 84.89 / 47.6 | 5.58 / 16.66 / 62.66 | 9.27 / 13.29 / 0.54 / 11.95 | 9.48 / 55.63 | 337.87 / 99.29 / 134.80 / 103.79 |
| 2036 | 58.97 / 55.70 | 11.25 / 16.21 | 179.94 / 0.9 | 83.67 / 46.5 | 6.07 / 16.30 / 61.31 | 9.18 / 12.60 / 0.24 / 13.32 | 9.75 / 54.08 | 355.64 / 100.08 / 144.55 / 111.01 |

### B — Successor Franchise · $965.01 per share

The scenario assumes a commercially meaningful 2028 launch after regulatory and payer milestones. Later successor growth reflects both new cohorts and displacement of Lilly’s older products. Launch and development costs come first, then protected mix and utilization raise margin before competition tempers it. Successors reach $72.34 billion of period-10 sales, about one-third of the company total. The present values of periods 1–10 and terminal cash flows are $362.36 billion and $494.27 billion.

| November end | Tirzepatide US / ex-US | Foundayo / successors | Sales / growth % | EBIT / margin % | Interest / tax / NI | D&A / capex / ΔWC / other investment | Net borrowing / owner cash | Assets / op. liabilities / debt / equity |
|---|---|---|---|---|---|---|---|---|
| 2027 | 45.59 / 28.21 | 2.13 / 0.00 | 107.33 / 19.1 | 55.97 / 52.1 | 1.58 / 10.77 / 43.62 | 3.37 / 14.13 / 2.13 / 7.26 | 11.57 / 35.04 | 174.01 / 63.81 / 61.07 / 49.13 |
| 2028 | 50.81 / 33.68 | 3.74 / 2.20 | 122.63 / 14.3 | 64.50 / 52.6 | 2.08 / 12.36 / 50.07 | 4.66 / 16.68 / 2.68 / 7.32 | 12.65 / 40.69 | 202.74 / 70.52 / 73.72 / 58.51 |
| 2029 | 55.25 / 38.53 | 5.61 / 6.61 | 138.58 / 13.0 | 73.59 / 53.1 | 2.65 / 14.19 / 56.75 | 5.96 / 18.15 / 2.74 / 7.71 | 13.00 / 47.11 | 232.46 / 77.59 / 86.72 / 68.14 |
| 2030 | 57.75 / 41.75 | 7.51 / 14.32 | 154.81 / 11.7 | 83.44 / 53.9 | 3.30 / 16.03 / 64.12 | 7.43 / 19.20 / 2.37 / 7.98 | 12.70 / 54.70 | 262.20 / 85.22 / 99.42 / 77.56 |
| 2031 | 58.26 / 44.40 | 9.21 / 25.98 | 171.29 / 10.6 | 93.87 / 54.8 | 3.98 / 18.16 / 71.73 | 8.91 / 19.36 / 2.49 / 8.45 | 12.28 / 62.63 | 291.24 / 92.87 / 111.71 / 86.67 |
| 2032 | 57.66 / 46.47 | 10.66 / 37.99 | 186.32 / 8.8 | 102.85 / 55.2 | 4.64 / 20.04 / 78.18 | 10.06 / 19.00 / 2.18 / 8.94 | 11.52 / 69.63 | 318.90 / 100.45 / 123.23 / 95.21 |
| 2033 | 56.48 / 47.33 | 12.01 / 49.06 | 199.24 / 6.9 | 109.58 / 55.0 | 5.24 / 21.39 / 82.95 | 11.16 / 19.33 / 1.57 / 10.16 | 11.43 / 74.48 | 345.63 / 107.28 / 134.66 / 103.68 |
| 2034 | 54.32 / 47.75 | 13.09 / 57.32 | 207.91 / 4.4 | 113.73 / 54.7 | 5.86 / 22.11 / 85.76 | 11.85 / 19.13 / 0.81 / 11.85 | 11.45 / 77.27 | 370.39 / 112.11 / 146.11 / 112.17 |
| 2035 | 51.20 / 47.74 | 13.98 / 64.41 | 213.92 / 2.9 | 115.94 / 54.2 | 6.43 / 22.45 / 87.06 | 12.19 / 18.40 / 0.54 / 13.26 | 11.49 / 78.55 | 393.76 / 115.47 / 157.60 / 120.69 |
| 2036 | 45.51 / 47.29 | 14.67 / 72.34 | 217.63 / 1.7 | 116.43 / 53.5 | 7.09 / 22.41 / 86.93 | 12.40 / 17.41 / 0.59 / 14.15 | 11.34 / 78.52 | 415.33 / 117.29 / 168.94 / 129.10 |

### C — Durable Coverage · $790.22 per share

A continuing payer benefit from 2028 raises incremental paid demand and requires capacity. The payer mix reduces gross margin despite higher throughput. Growth moderates as enrollment matures and the first tirzepatide protection window closes. The present values of periods 1–10 and terminal cash flows are $329.44 billion and $371.23 billion.

| November end | Tirzepatide US / ex-US | Foundayo / successors | Sales / growth % | EBIT / margin % | Interest / tax / NI | D&A / capex / ΔWC / other investment | Net borrowing / owner cash | Assets / op. liabilities / debt / equity |
|---|---|---|---|---|---|---|---|---|
| 2027 | 45.59 / 28.21 | 2.13 / 0.00 | 107.33 / 19.1 | 56.37 / 52.5 | 1.58 / 10.96 / 43.83 | 3.37 / 13.93 / 2.24 / 6.51 | 11.09 / 35.61 | 173.06 / 63.70 / 60.59 / 48.77 |
| 2028 | 55.53 / 34.34 | 3.91 / 0.46 | 126.44 / 17.8 | 64.86 / 51.3 | 2.09 / 12.62 / 50.16 | 4.68 / 17.20 / 3.62 / 6.65 | 13.09 / 40.46 | 204.10 / 71.95 / 73.67 / 58.47 |
| 2029 | 65.65 / 40.28 | 6.10 / 1.19 | 145.79 / 15.3 | 74.06 / 50.8 | 2.73 / 14.55 / 56.78 | 5.98 / 19.54 / 3.54 / 7.06 | 13.87 / 46.50 | 236.74 / 80.44 / 87.55 / 68.76 |
| 2030 | 74.33 / 45.24 | 8.42 / 2.39 | 163.86 / 12.4 | 83.57 / 51.0 | 3.41 / 16.51 / 63.64 | 7.54 / 20.48 / 2.74 / 7.43 | 13.28 / 53.80 | 268.31 / 88.89 / 100.82 / 78.60 |
| 2031 | 79.83 / 49.73 | 10.37 / 3.87 | 177.24 / 8.2 | 89.68 / 50.6 | 4.13 / 17.79 / 67.75 | 8.86 / 20.20 / 1.82 / 8.19 | 12.26 / 58.66 | 295.97 / 95.19 / 113.09 / 87.69 |
| 2032 | 82.90 / 53.40 | 11.95 / 5.28 | 187.07 / 5.5 | 93.91 / 50.2 | 4.75 / 18.72 / 70.43 | 9.91 / 18.89 / 1.14 / 8.79 | 10.86 / 62.38 | 320.13 / 100.44 / 123.95 / 95.74 |
| 2033 | 84.44 / 56.36 | 13.43 / 6.86 | 195.47 / 4.5 | 96.56 / 49.4 | 5.39 / 19.33 / 71.84 | 10.56 / 18.57 / 0.84 / 10.16 | 10.92 / 63.74 | 343.77 / 105.06 / 134.87 / 103.84 |
| 2034 | 84.46 / 58.52 | 14.62 / 8.83 | 201.87 / 3.3 | 98.11 / 48.6 | 6.00 / 19.62 / 72.49 | 11.10 / 18.37 / 0.46 / 11.91 | 11.28 / 64.13 | 367.11 / 108.76 / 146.15 / 112.20 |
| 2035 | 84.38 / 59.65 | 15.60 / 10.83 | 207.04 / 2.6 | 98.76 / 47.7 | 6.65 / 19.80 / 72.31 | 11.39 / 18.43 / 0.23 / 13.66 | 12.02 / 63.40 | 391.18 / 111.89 / 158.17 / 121.11 |
| 2036 | 80.54 / 60.18 | 16.51 / 13.75 | 208.79 / 0.8 | 97.51 / 46.7 | 7.28 / 19.40 / 70.83 | 11.48 / 18.16 / 0.07 / 14.82 | 12.39 / 61.64 | 413.82 / 112.96 / 170.56 / 130.30 |

### D — Branded Displacement · $371.52 per share

Rival launches and formulary shifts slow 2028 growth and produce contraction in 2029–2033. Rebates and idle capacity compress gross margin while Lilly maintains core research and commercial support. Capacity and expense adjustments stabilize margins late. The present values of periods 1–10 and terminal cash flows are $186.65 billion and $140.44 billion.

| November end | Tirzepatide US / ex-US | Foundayo / successors | Sales / growth % | EBIT / margin % | Interest / tax / NI | D&A / capex / ΔWC / other investment | Net borrowing / owner cash | Assets / op. liabilities / debt / equity |
|---|---|---|---|---|---|---|---|---|
| 2027 | 44.19 / 27.24 | 1.95 / 0.00 | 104.77 / 16.3 | 53.96 / 51.5 | 1.61 / 10.57 / 41.77 | 3.49 / 13.31 / 1.48 / 6.06 | 9.97 / 34.38 | 170.21 / 62.80 / 59.47 / 47.94 |
| 2028 | 43.81 / 30.65 | 2.84 / 0.27 | 109.78 / 4.8 | 54.34 / 49.5 | 2.14 / 10.65 / 41.55 | 4.50 / 12.95 / 0.87 / 5.28 | 8.39 / 35.33 | 186.65 / 64.63 / 67.86 / 54.16 |
| 2029 | 39.29 / 31.84 | 3.51 / 0.76 | 107.98 / −1.6 | 49.99 / 46.3 | 2.71 / 9.79 / 37.49 | 5.40 / 11.23 / −0.26 / 4.39 | 5.72 / 33.25 | 195.15 / 63.17 / 73.58 / 58.40 |
| 2030 | 32.44 / 31.43 | 3.92 / 1.35 | 102.61 / −5.0 | 44.33 / 43.2 | 3.24 / 8.63 / 32.46 | 5.64 / 9.03 / −1.04 / 3.63 | 3.43 / 29.92 | 198.13 / 60.17 / 77.01 / 60.95 |
| 2031 | 28.18 / 30.44 | 4.21 / 1.95 | 98.22 / −4.3 | 39.78 / 40.5 | 3.62 / 7.67 / 28.49 | 5.79 / 7.27 / −1.25 / 3.22 | 1.98 / 27.03 | 199.39 / 57.99 / 78.99 / 62.41 |
| 2032 | 25.85 / 29.48 | 4.36 / 2.55 | 95.77 / −2.5 | 38.12 / 39.8 | 3.87 / 7.33 / 26.92 | 5.75 / 6.03 / −0.89 / 2.59 | 1.14 / 26.07 | 200.68 / 57.29 / 80.13 / 63.26 |
| 2033 | 24.71 / 28.80 | 4.51 / 3.24 | 95.64 / −0.1 | 37.97 / 39.7 | 4.09 / 7.28 / 26.60 | 5.64 / 5.45 / −0.50 / 3.25 | 1.47 / 25.51 | 203.65 / 57.70 / 81.60 / 64.35 |
| 2034 | 24.39 / 28.46 | 4.64 / 3.85 | 96.78 / 1.2 | 38.81 / 40.1 | 4.24 / 7.43 / 27.13 | 5.32 / 5.32 / −0.21 / 4.06 | 2.22 / 25.49 | 208.45 / 58.65 / 83.81 / 65.99 |
| 2035 | 24.36 / 28.66 | 4.73 / 4.36 | 98.69 / 2.0 | 40.17 / 40.7 | 4.36 / 7.70 / 28.11 | 5.13 / 5.43 / 0.10 / 5.03 | 3.12 / 25.80 | 215.03 / 59.80 / 86.93 / 68.30 |
| 2036 | 24.35 / 28.92 | 4.81 / 4.77 | 100.67 / 2.0 | 41.28 / 41.0 | 4.52 / 7.90 / 28.85 | 4.93 / 5.54 / 0.10 / 6.04 | 3.87 / 25.98 | 222.96 / 60.99 / 90.80 / 71.17 |

### E — Early Generics · $392.36 per share

This middle case places material U.S. copy entry in 2030. U.S. originator economics contract sharply. The international franchise retains more of its volume, while U.S. capacity adjustment and working-capital release cushion cash flow. E has higher present value than D because it retains more early cash flow and more international economics, despite its sharper U.S. loss. The present values of periods 1–10 and terminal cash flows are $205.49 billion and $140.19 billion.

| November end | Tirzepatide US / ex-US | Foundayo / successors | Sales / growth % | EBIT / margin % | Interest / tax / NI | D&A / capex / ΔWC / other investment | Net borrowing / owner cash | Assets / op. liabilities / debt / equity |
|---|---|---|---|---|---|---|---|---|
| 2027 | 45.59 / 28.21 | 2.13 / 0.00 | 107.33 / 19.1 | 56.76 / 52.9 | 1.58 / 11.04 / 44.14 | 3.37 / 13.73 / 1.92 / 6.40 | 10.73 / 36.19 | 172.76 / 64.02 / 60.23 / 48.51 |
| 2028 | 50.81 / 33.68 | 3.59 / 0.46 | 120.74 / 12.5 | 65.20 / 54.0 | 2.05 / 12.63 / 50.52 | 4.59 / 14.85 / 1.96 / 6.25 | 10.61 / 42.66 | 197.43 / 70.22 / 70.84 / 56.37 |
| 2029 | 55.68 / 38.53 | 5.06 / 1.41 | 133.27 / 10.4 | 71.97 / 54.0 | 2.55 / 14.02 / 55.40 | 5.60 / 15.59 / 1.81 / 6.36 | 10.44 / 47.66 | 221.39 / 76.01 / 81.27 / 64.11 |
| 2030 | 27.79 / 40.28 | 6.04 / 2.69 | 110.26 / −17.3 | 46.86 / 42.5 | 3.66 / 8.90 / 34.30 | 6.28 / 10.03 / −2.54 / 3.97 | 2.97 / 32.10 | 213.59 / 63.04 / 84.24 / 66.31 |
| 2031 | 16.85 / 40.84 | 6.70 / 3.53 | 101.36 / −8.1 | 38.62 / 38.1 | 4.13 / 7.24 / 27.25 | 6.39 / 7.60 / −2.11 / 3.31 | 1.39 / 26.22 | 211.76 / 58.80 / 85.63 / 67.34 |
| 2032 | 13.15 / 41.06 | 7.19 / 4.24 | 99.18 / −2.2 | 37.09 / 37.4 | 4.41 / 7.03 / 25.66 | 6.35 / 6.05 / −1.28 / 2.58 | 0.58 / 25.23 | 212.62 / 58.65 / 86.21 / 67.76 |
| 2033 | 11.61 / 41.27 | 7.57 / 5.03 | 99.86 / 0.7 | 37.75 / 37.8 | 4.57 / 7.13 / 26.04 | 6.19 / 5.59 / −0.59 / 3.30 | 1.21 / 25.15 | 215.76 / 59.68 / 87.42 / 68.66 |
| 2034 | 10.98 / 41.57 | 7.92 / 5.74 | 101.64 / 1.8 | 38.93 / 38.3 | 4.72 / 7.35 / 26.85 | 5.79 / 5.49 / −0.23 / 4.17 | 2.09 / 25.30 | 220.78 / 61.06 / 89.51 / 70.21 |
| 2035 | 10.73 / 41.90 | 8.22 / 6.35 | 103.78 / 2.1 | 40.47 / 39.0 | 4.83 / 7.66 / 27.98 | 5.40 / 5.60 / 0.02 / 5.19 | 3.11 / 25.67 | 227.57 / 62.43 / 92.62 / 72.52 |
| 2036 | 10.61 / 41.87 | 8.45 / 6.95 | 105.70 / 1.9 | 41.75 / 39.5 | 5.00 / 7.90 / 28.85 | 5.07 / 5.71 / 0.18 / 6.24 | 4.05 / 25.84 | 235.69 / 63.50 / 96.67 / 75.52 |

### F — Safety Fracture · $249.68 per share

A material 2029 restriction affects both injectable and oral demand, with a greater U.S. response. Claims, surveillance and low utilization depress 2029–2031 margins. The remaining portfolio and a smaller cost base support a recovery. The present values of periods 1–10 and terminal cash flows are $134.40 billion and $83.98 billion.

| November end | Tirzepatide US / ex-US | Foundayo / successors | Sales / growth % | EBIT / margin % | Interest / tax / NI | D&A / capex / ΔWC / other investment | Net borrowing / owner cash | Assets / op. liabilities / debt / equity |
|---|---|---|---|---|---|---|---|---|
| 2027 | 45.59 / 28.21 | 2.13 / 0.00 | 107.33 / 19.1 | 56.76 / 52.9 | 1.58 / 11.04 / 44.14 | 3.47 / 13.73 / 1.92 / 6.40 | 10.67 / 36.23 | 172.66 / 64.02 / 60.17 / 48.46 |
| 2028 | 49.29 / 32.98 | 3.37 / 0.27 | 118.12 / 10.1 | 62.72 / 53.1 | 2.08 / 12.31 / 48.33 | 4.72 / 14.53 / 1.87 / 6.12 | 10.22 / 40.76 | 195.04 / 68.61 / 70.39 / 56.04 |
| 2029 | 24.73 / 21.04 | 2.20 / 0.39 | 80.94 / −31.5 | 27.19 / 33.6 | 3.27 / 5.02 / 18.90 | 4.61 / 7.37 / −5.11 / 3.09 | 0.42 / 18.58 | 176.17 / 49.00 / 70.81 / 56.35 |
| 2030 | 17.41 / 15.93 | 1.75 / 0.58 | 69.15 / −14.6 | 20.39 / 29.5 | 3.68 / 3.59 / 13.11 | 4.49 / 4.98 / −2.66 / 2.35 | 0.10 / 13.04 | 170.78 / 43.44 / 70.91 / 56.43 |
| 2031 | 14.85 / 14.17 | 1.66 / 0.87 | 64.99 / −6.0 | 20.58 / 31.7 | 3.97 / 3.65 / 12.96 | 4.42 / 4.09 / −1.54 / 2.13 | 0.15 / 12.85 | 169.32 / 41.71 / 71.06 / 56.54 |
| 2032 | 13.99 / 13.65 | 1.66 / 1.36 | 64.19 / −1.2 | 21.81 / 34.0 | 4.12 / 3.89 / 13.80 | 4.11 / 3.59 / −0.84 / 1.60 | 0.14 / 13.69 | 169.89 / 42.04 / 71.21 / 56.64 |
| 2033 | 13.66 / 13.46 | 1.68 / 1.95 | 65.12 / 1.5 | 23.31 / 35.8 | 4.20 / 4.20 / 14.90 | 3.84 / 3.39 / −0.31 / 1.95 | 0.68 / 14.40 | 171.99 / 42.95 / 71.89 / 57.15 |
| 2034 | 13.62 / 13.44 | 1.73 / 2.55 | 66.77 / 2.5 | 24.70 / 37.0 | 4.24 / 4.50 / 15.96 | 3.61 / 3.41 / −0.01 / 2.40 | 1.26 / 15.03 | 175.26 / 44.03 / 73.15 / 58.08 |
| 2035 | 13.61 / 13.54 | 1.76 / 3.15 | 68.65 / 2.8 | 25.88 / 37.7 | 4.24 / 4.76 / 16.88 | 3.43 / 3.50 / 0.14 / 2.95 | 1.82 / 15.53 | 179.51 / 45.11 / 74.97 / 59.43 |
| 2036 | 13.60 / 13.66 | 1.79 / 3.75 | 70.63 / 2.9 | 26.98 / 38.2 | 4.27 / 5.00 / 17.71 | 3.32 / 3.60 / 0.22 / 3.46 | 2.28 / 16.02 | 184.54 / 46.17 / 77.24 / 61.12 |

### G — Balance Sheet Restructuring · $0.00 per share

The middle case is a creditor-led recapitalization in period 3. I used the filed balance sheet as a reference for the assets available to a distressed buyer. The modeled $58.28 billion of realizable assets falls below $103.31 billion of priority claims and costs. That leaves a **$45.03 billion shortfall** before common equity and an **unfloored present value of −$38.39 per share**. Common recovery is zero after the floor. Cash in the waterfall already includes the residual liquidity available to creditors. [Lilly September 2026 Form 10-Q, balance sheet and Notes 4, 8 and 9](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Mallinckrodt FY2024 Form 10-K, Note 2, Emergence from Bankruptcy and Plan of Reorganization](https://www.sec.gov/Archives/edgar/data/1567892/000156789225000010/mnk-20241227.htm).

### Terminal schedules and equity reconciliation

For A–F, period-11 revenue grows at `g`. Period-10 margin and tax persist, and period-11 interest is charged on period-10 closing debt. `g/R` determines net investment from NOPAT. P11 capex and D&A keep their period-10 revenue ratios. The increase in trade working capital keeps its period-10 ratio. The remaining required reinvestment goes to external product and development assets. That allocation is close to the late forecast schedule and keeps replacement spending in the perpetuity. Aggregate terminal growth assumes ongoing portfolio turnover as individual medicines expire.

| ID | `g` | P11 sales | EBIT / interest | Net income / NOPAT | Capex / D&A / ΔWC / external | Net investment / borrowing | Owner cash | Terminal value at P10 | PV P1–10 / PV terminal | Unfloored and floored $/share |
|---|---:|---:|---|---|---|---|---:|---:|---|---:|
| A | 2.50% | 184.44 | 85.76 / 6.50 | 62.62 / 67.75 | 12.91 / 9.41 / 0.69 / 13.54 | 17.74 / 10.19 | 55.06 | 781.05 | 310.66 / 313.73 | 704.72 |
| B | 3.00% | 224.16 | 119.93 / 7.60 | 89.30 / 95.34 | 17.93 / 12.78 / 1.04 / 14.23 | 20.43 / 11.73 | 80.60 | 1,230.52 | 362.36 / 494.27 | 965.01 |
| C | 2.75% | 214.53 | 100.19 / 7.85 | 72.49 / 78.65 | 18.66 / 11.80 / 0.92 / 14.86 | 22.65 / 13.01 | 62.85 | 924.21 | 329.44 / 371.23 | 790.22 |
| D | 2.00% | 102.69 | 42.10 / 4.72 | 29.34 / 33.05 | 5.65 / 5.03 / 0.30 / 6.00 | 6.92 / 3.97 | 26.40 | 349.63 | 186.65 / 140.44 | 371.52 |
| E | 2.00% | 107.81 | 42.59 / 5.22 | 29.33 / 33.43 | 5.82 / 5.17 / 0.32 / 6.04 | 7.00 / 4.02 | 26.35 | 349.02 | 205.49 / 140.19 | 392.36 |
| F | 1.75% | 71.86 | 27.45 / 4.40 | 17.98 / 21.41 | 3.66 / 3.38 / 0.18 / 3.45 | 3.92 / 2.25 | 16.31 | 209.07 | 134.40 / 83.98 | 249.68 |

For A–F, equity is the two present values plus $4.397553 billion of excess assets, divided by diluted shares. Each annual owner cash flow is NI plus D&A, less capex, working-capital investment and other investment, plus net borrowing. The discount factor starts at one and is multiplied by `1 + r` for each period. The script balances each annual operating balance sheet and reruns it under each sensitivity.

## Material assumptions

**A–F opening sales, costs and normalization.** The Q4 revenue inputs in product order are U.S. tirzepatide 10.60, international tirzepatide 6.00, Foundayo 0.30, Jardiance 0.90, Trulicity 0.90, other cardiometabolic 0.85, Verzenio 1.50, other oncology 1.15, immunology 1.45, neuroscience 0.45 and other 0.23. For the $0.490 billion other favorable Q3 benefit, I allocated $0.390 billion against U.S. tirzepatide and $0.050 billion each against Trulicity and other cardiometabolic. The split is a judgment because Lilly reports the approximate combined effect. Q4 gross margin, internal R&D and selling expense are 83.5%, 18.0% and 14.0% of revenue. Q4 D&A is $0.60 billion and broad capex is $3.10 billion, based on the Q3 production, launch-spending and investment run rates. The input schedule retains the filing’s individual nine-month amounts and the rounding residual. [Lilly September 2026 Form 10-Q, statements of operations and cash flows, Notes 2, 3 and 11, Item 2 product and expense tables](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly Q2 and Q3 2026 results, “Selected Products,” Foundayo rows](https://investor.lilly.com/news-releases/news-release-details/lilly-reports-second-quarter-2026-financial-results-raises-full), [Lilly Q3 results](https://investor.lilly.com/news-releases/news-release-details/lilly-reports-third-quarter-2026-financial-results-raises-full).

**A–F shared product growth.** Calendar-year net-sales growth from 2027 through 2036, in percent, is shown below. Jardiance takes the major post-collaboration reset in 2029. Trulicity and Verzenio reflect 2028 Medicare pricing and scheduled patent erosion, with the latter retaining new-use and channel support before the larger expiry effect. Other oncology, immunology and neuroscience compound from current product revenue, then slow as launch cohorts mature. The product schedules are judgments anchored to reported sales and known policy dates. The post-2028 Jardiance contract economics are undisclosed. [Lilly FY2025 Form 10-K, Item 1 IP tables and Notes 2–3](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Lilly September 2026 Form 10-Q, Notes 2–3 and Item 2 product tables](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [CMS negotiated prices for 2028, Table 1](https://www.cms.gov/files/document/fact-sheet-negotiated-prices-ipay-2028.pdf).

| Product | Calendar-year growth inputs, 2027 through 2036 |
|---|---|
| Jardiance | 2, −4, −35, −22, −13, −7, −3, 0, 1, 2 |
| Trulicity | −8, −25, −20, −12, −8, −5, −2, 0, 1, 2 |
| Other cardiometabolic | 5, 5, 5, 4, 4, 4, 3, 3, 3, 3 |
| Verzenio | 5, −5, 5, 4, −18, −22, −9, −4, 0, 1 |
| Other oncology | 18, 16, 14, 12, 10, 8, 6, 5, 4, 4 |
| Immunology | 11, 10, 8, 2, 2, 4, 5, 4, 4, 4 |
| Neuroscience | 24, 20, 15, 12, 10, 8, 7, 6, 5, 4 |
| Other | 0, 1, 2, 2, 2, 2, 2, 2, 2, 2 |

**A–F differentiated sales assumptions.** Calendar-year net sales equal prior sales times the paid-volume factor times the net-price factor. Volume includes demand, access and share. Successor sales are separately modeled dollar amounts. Lower legacy volume in B incorporates internal switching. The key changes in pace and their evidence are as follows.

| ID | Price, volume and timing assumptions | Evidence |
|---|---|---|
| A | 2027 U.S. tirzepatide volume +34%, price −11%. International volume +55%, price −14%. Foundayo volume +315% off a partial launch year, price −8%. By 2036 the respective volume/price changes are −3%/−5%, +5%/−3% and +7%/−3%. Successor calendar sales rise from $0.5 billion in 2028 to $16.5 billion in 2036. | Recent filing confirms strongly positive volume with falling realization, including China reimbursement. U.S. scheduled entry begins to affect the 2036 mix. The pace of subsequent U.S. erosion is a material uncertainty. [Lilly 10-Q, Item 2 revenue](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [FDA Zepbound Orange Book, substance patent](https://www.accessdata.fda.gov/scripts/cder/ob/patent_info.cfm?Appl_No=217806&Appl_type=N&Product_No=001). |
| B | Same initial core growth as A. Successor calendar sales are $2.4 billion in 2028, $27 billion in 2031 and $73 billion in 2036. U.S. legacy volume/price growth fall to −6%/−6% in 2036 and international to +2%/−3%. | The launch scale and timing are conditional judgments. Pivotal results establish a credible clinical route and show a tolerability trade-off. AbbVie demonstrates the replacement mechanism. [Lilly TRANSCEND-T2D-2, results and discontinuation](https://investor.lilly.com/news-releases/news-release-details/lillys-retatrutide-delivered-greater-a1c-reduction-and-more), [AbbVie FY2025 Form 10-K, Item 7, Humira, Skyrizi and Rinvoq](https://www.sec.gov/Archives/edgar/data/1551152/000155115226000008/abbv-20251231.htm). |
| C | Same initial core growth as A. 2028 U.S. tirzepatide volume +48%, price −17%, and Foundayo volume +115%, price −15%. Gains slow with mature enrollment. Late U.S. tirzepatide volume is flat and price falls 5% in 2036. | The current demonstration is funded through December 2027. The permanent extension, the additional patient cohort and the net realization are conditional. Repatha is a precedent for higher volume offsetting access concessions. [CMS Bridge status update, p. 1](https://www.cms.gov/files/document/status-update-bridge-demo-balance-model-part-d-cy2027-g-pdf.pdf), [Amgen FY2020 Form 10-K, Item 7, Repatha](https://www.sec.gov/Archives/edgar/data/318154/000031815421000010/amgn-20201231.htm). |
| D | 2027 U.S. volume +31%, price −12%. The U.S. volume/price pair reaches −9%/−10% in 2030 after sustained switches, then settles at +2%/−2% by 2036. International demand stabilizes sooner. | Caremark provides evidence of buyer discretion in both directions. Novo’s oral launch and Amgen’s switching study support a route to durable pressure. [CVS Caremark, weight-management formulary example](https://business.caremark.com/insights/2026/formulary-strategy.html), [Novo Q3 2026 financial report, U.S. obesity](https://www.sec.gov/Archives/edgar/data/353278/000162828026069805/caq32026.htm), [Amgen Q3 2026 results, MARITIME-SWITCH](https://www.amgen.com/newsroom/press-releases/2026/11/amgen-reports-third-quarter-2026-financial-results). |
| E | A through 2029. U.S. volume/price changes are −41%/−24% in 2030 and −23%/−17% in 2031. International concessions rise while the market retains local compound protection. | The copy date is an assumption. Paragraph IV applications and filed suits establish the route. Canadian semaglutide and Humira after entry support substantial originator erosion. [Lilly 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Health Canada, generic semaglutide approvals](https://www.canada.ca/en/health-canada/news/2026/05/canada-approves-second-generic-semaglutide-the-first-g7-country-to-do-so.html), [AbbVie FY2025 Form 10-K, Humira](https://www.sec.gov/Archives/edgar/data/1551152/000155115226000008/abbv-20251231.htm). |
| F | 2029 U.S. tirzepatide volume/price −48%/−13%, international −33%/−11% and Foundayo −32%/−12%. The path includes cash safety costs of $3.0, $1.6, $0.8, $0.4 and $0.2 billion over 2029–2033, charged once in EBIT. | The current FDA action is a warning about a potential rare risk. A later restriction, the demand losses and the claims amounts are scenario judgments. The Belviq action illustrates the regulatory mechanism for a different product and risk. [FDA November 9 safety communication, required labels and data summary](https://www.fda.gov/drugs/drug-safety-communications/fda-requires-safety-labeling-changes-glucagon-like-peptide-1-receptor-agonists-due-potential), [FDA Belviq withdrawal communication](https://www.fda.gov/drugs/drug-safety-communications/fda-requests-withdrawal-weight-loss-drug-belviq-belviq-xr-lorcaserin-market). |

**A–F gross margin, R&D and selling costs.** Each sequence is a percentage of sales for periods 1–10. Period 1 blends December’s Q4 assumptions with the first listed ratios on January–November sales. F’s cash safety costs are incremental. SBC is included in operating costs at a modeled 0.8% of sales, close to trailing $0.698 billion on $86.462 billion, and is never added back. Lilly attributed Q3 gross-margin gains to mix and improved production costs. I let utilization and launch leverage persist in A and B, lower-price mix dominate in C, and weaker utilization and defensive selling dominate in D–F. Even the stronger terminal cases retain material R&D and selling costs. Reported trailing EBIT margin of 40.3% includes acquired IPR&D and special charges. The forward margins place external asset purchases on the cash-investment schedule. [Lilly September 2026 Form 10-Q, Item 2 gross margin and expenses and Note 11](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly FY2025 Form 10-K, operating and investing cash flows](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm).

| ID | Gross margin | Internal R&D | Selling and administration |
|---|---|---|---|
| A | 84, 84.3, 84.2, 83.8, 83.1, 82.4, 81.6, 80.8, 80, 79.3 | 17.5, 17, 17, 17, 17.1, 17.3, 17.5, 17.7, 18, 18 | 13.5, 13.3, 13.2, 13.2, 13.4, 13.6, 13.9, 14.1, 14.4, 14.8 |
| B | 84, 84.6, 85.1, 85.5, 85.8, 85.8, 85.5, 85.1, 84.7, 84.2 | 18, 18, 18, 17.8, 17.6, 17.5, 17.5, 17.4, 17.4, 17.4 | 13.8, 14, 14, 13.8, 13.4, 13.1, 13, 13, 13.1, 13.3 |
| C | 83.8, 82.8, 82, 81.8, 81.3, 80.8, 80.1, 79.6, 79.1, 78.5 | 17.7, 17.5, 17.2, 17, 17, 17, 17.1, 17.2, 17.4, 17.5 | 13.5, 14, 14, 13.8, 13.7, 13.6, 13.6, 13.8, 14, 14.3 |
| D | 83.5, 82, 80, 78, 76, 75, 74.4, 74.3, 74.4, 74.5 | 18, 18.2, 18.7, 19.1, 19.3, 19.2, 19, 18.8, 18.6, 18.5 | 14, 14.3, 15, 15.7, 16.2, 16, 15.7, 15.4, 15.1, 15 |
| E | 84, 84.3, 84.2, 77, 74, 73, 72.6, 72.4, 72.6, 72.8 | 17.5, 17, 17, 18.6, 19.2, 19.2, 18.8, 18.5, 18.3, 18.1 | 13.5, 13.3, 13.2, 15.9, 16.7, 16.4, 16, 15.6, 15.3, 15.2 |
| F | 84, 84, 75.5, 72, 71.5, 71.6, 72, 72.2, 72.3, 72.5 | 17.5, 17.4, 19.8, 20.7, 20.3, 19.9, 19.4, 19.1, 18.9, 18.8 | 13.5, 13.5, 18.4, 19.5, 18.3, 17.1, 16.5, 16.1, 15.7, 15.5 |

**A–F reinvestment and operating balance sheet.** The trailing broad capex, D&A and external cash spending were $11.834 billion, $2.174 billion and $18.776 billion. The first forecast years carry broad capex around 13% of revenue. D&A rises as commissioned capacity enters service, with 76% allocated to PP&E and software and 24% to acquired intangibles, consistent with the relative size of FY2025 finite-lived intangible amortization. Period-10 capex/D&A ratios are A **7.0%/5.1%**, B **8.0%/5.7%**, C **8.7%/5.5%**, D **5.5%/4.9%**, E **5.4%/4.8%** and F **5.1%/4.7%**. The higher B/C ratios support successor and covered volumes. Lower D/E/F ratios reflect slower demand, deferred projects and more maintenance-oriented spending. External investment initially runs around 5%–6% of sales, below the unusually acquisitive trailing period. Late replacement needs raise expense-equivalent cash investment, with period-10 new external spending of **7.4%, 6.5%, 7.1%, 6.0%, 5.9% and 4.9%** respectively. FY2025 and FY2024 external cash spending was approximately 5.6% and 9.5% of revenue. The model treats new external purchases as economic development assets on the operating balance sheet even when GAAP expenses acquired IPR&D. Internal R&D stays in EBIT. [Lilly FY2025 Form 10-K, cash flows and Notes 4, 8 and 17](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Lilly September 2026 Form 10-Q, cash flows, acquisition and segment notes](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly Lehigh Valley groundbreaking, scope and expected operating date](https://investor.lilly.com/news-releases/news-release-details/lilly-breaks-ground-pennsylvanias-lehigh-valley-35-billion-site).

Operating assets open at $148.356 billion after the November bridge and carve-out of excess assets. They comprise $2.500 billion operating cash, $61.204 billion trade and other operating current assets, $33.941 billion PP&E and software, $29.163 billion goodwill and intangibles, $10.955 billion deferred-tax assets and $10.593 billion other operating assets. Opening operating liabilities are $58.298 billion, including $43.661 billion current operating liabilities excluding earnouts, $6.070 billion long-term income taxes payable, $2.888 billion acquisition earnouts and $5.679 billion remaining operating liabilities. Debt is $49.503 billion and operating equity is $40.555 billion. Operating current assets are projected at 65% of annual sales, with operating current liabilities derived from the target trade working capital. Starting trade WC targets are 17.2%–17.5% of sales. Period-10 targets are A **15.3%**, B/C **16.0%**, D/E **15.0%** and F **14.7%**. Peaks rise to 18.0% in E and 19.0% in F as inventory and rebates lag demand. The model releases that capital as balances adjust. Acquisition earnout settlements of **$0.818, $0.450, $0.500, $0.550 and $0.570 billion** reduce operating liabilities and enter other reinvestment once. Operating equity rolls forward by NI less owner cash distributed. If owner cash were negative, owners would supply the difference at `r` with shares constant. [Lilly September 2026 Form 10-Q, balance sheet, Note 8 “Contingent Consideration,” and cash flows](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm).

**A–F liability classification, cash and financing.** Borrowings are financing. Any embedded finance lease obligation stays within reported financing debt. Operating leases, pension and postretirement balances, income taxes, trade payables, rebates, accrued compensation, acquisition earnouts and ordinary contingencies are operating. The model holds opening operating lease and pension balance components flat within other operating balances and retains ordinary service and rental costs in EBIT. Actual future funding and renewal timing can differ. Of September investments, I included $0.074 billion short-term securities, $0.355 billion longer-term available-for-sale debt securities and $0.760 billion quoted equities as excess. I retained less liquid and strategic positions in operating assets and assigned no separate income stream. I reserved $2.500 billion of operating cash. The filing leaves a quantified trapped balance unestablished. FY2025 Note 14 reports immaterial accrued repatriation taxes on earnings available for distribution, so I made no separate trapped-cash deduction. [Lilly September 2026 Form 10-Q, balance sheet and Note 8 investments and debt](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly FY2025 Form 10-K, Notes 10, 11, 14 and 15](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm).

`L` uses September gross debt divided by operating invested capital of $49.503 billion debt plus $40.271 billion equity less $3.574 billion September excess assets. A–F borrow `L × net investment` and refinance maturing principal. Expensed opening-debt rates migrate from **3.20%–3.25%** in period 1 to A/B **4.50%**, C **4.60%**, D **5.20%**, E **5.40%** and F **5.70%** in period 10. This blends the low-cost existing book with newer debt where May 2026 fixed coupons reached 5.70%, and applies higher refinancing costs in stress. The modeled annual draw peaks at about $13.9 billion, compared with roughly $13.2 billion of FY2025 long-term issuance. Undrawn facilities were $10.1 billion and backstop liquidity. The lowest EBIT/interest within A–F is **5.18×** in F, which has the highest closing debt/EBITDA at **2.85×**. Cumulative debt remains material even with these coverage ratios. Actual covenant terms and future market access are unverified, making the no-new-borrowing sensitivity important. [Lilly FY2025 Form 10-K, financing cash flows and Note 11](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Lilly September 2026 Form 10-Q, Note 8 and liquidity](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly Debt Securities, ratings and maturities](https://investor.lilly.com/financial-information/debt-securities).

**A–F taxes.** Period-1 effective rates are A **20.0%**, B **19.8%**, C **20.0%**, D **20.2%**, E **20.0%**, F **20.0%**, rising to **21.0%, 20.5%, 21.5%, 21.5%, 21.5% and 22.0%** respectively. These judgments reflect the 21% U.S. statutory rate, 19.8% FY2025 effective rate, 21.0% nine-month 2026 effective rate and foreign earnings mix. FY2025 cash taxes of $10.814 billion exceeded expense of $5.091 billion, in part from Irish tax timing. I included a $1.100 billion payment of already-accrued taxes in period 1 and $0.100, $0.100 and $0.053 billion of cash credit use in periods 1–3. The credits reduce deferred-tax assets and working-capital cash use. They do not recur in terminal tax expense. The $0.253 billion usage is a judgment based on disclosed expiring credits. Jurisdiction-specific utilization remains uncertain. Gross NOLs receive no incremental modeled benefit given reserves and uncertainty about where losses can be used. [Lilly FY2025 Form 10-K, Note 14 cash tax, statutory reconciliation, deferred taxes and carryforwards](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Lilly September 2026 Form 10-Q, Item 2 effective tax rates](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm).

**A–F terminal economics.** The 1.75%–3.00% terminal growth rates are nominal judgments anchored to the Federal Reserve’s September projections of 2.0% longer-run real growth and 2.0% inflation, discounted for mature pricing and recurring expiry. Period-10 growth is within two percentage points of `g` in each case using unrounded results. Lilly’s historical simple book ROIC was **27.65% FY2024, 39.65% FY2025 and 39.11% trailing**, versus the model’s **9.55%** hurdle. Those averages reflect expensed development, acquisitions, book equity and the unusually profitable tirzepatide ramp. They provide context for the lower return assigned to new capital. B uses **14.00%** only because the outcome requires commercially demonstrated, protected successor products at meaningful scale. The derived AbbVie benchmark is **15.60%** in FY2025. It uses $15.075 billion operating earnings, effective tax of $2.364 billion on $6.597 billion pretax earnings, and average book invested capital from 2024 and 2025 of $64.984 billion and $59.039 billion. Buybacks and purchase accounting affect the comparison. The terminal premium is conditional on B’s successful replacement economics. No new operating evidence changed a Weigh outcome or probability. [Federal Reserve September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Research baseline and historical ROIC](C:/Users/Dylan/projects/company-reports/LLY/LLY-20261201T022936Z-4f5d/01-research.md), [AbbVie FY2025 Form 10-K, Item 8 statements of earnings and balance sheets](https://www.sec.gov/Archives/edgar/data/1551152/000155115226000008/abbv-20251231.htm).

**G recovery inputs.** Applied recoveries are cash **50%**, receivables **75%**, inventory **40%**, prepaids **25%**, PP&E **45%**, goodwill **0%**, other intangibles **35%**, investments **75%**, deferred-tax assets **0%** and remaining other assets **20%**. Priority uses include filed debt of **$49.503 billion**, **70%** of filed operating liabilities of $58.298 billion, **$10 billion** of additional stress claims and **$3 billion** of process and priority costs. These are scenario judgments. Mallinckrodt supports the senior-claim and fresh-start mechanism. Lilly’s distressed proceeds and product-specific saleability cannot be observed today. [Lilly September 2026 Form 10-Q, balance sheet and Notes 8–9](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Mallinckrodt FY2024 Form 10-K, Note 2 and fresh-start accounting](https://www.sec.gov/Archives/edgar/data/1567892/000156789225000010/mnk-20241227.htm).

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | NOPAT reinvested `g/R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---:|---|
| A | 46.5% | 79.3% gross less 18.0% R&D and 14.8% selling and administration. Ongoing rebates and maturity reduce product economics. | Dated Foundayo and selected foreign patents protect specific sales. By themselves their remaining lives support no consolidated return premium. | 9.55% | 26.18% | None at `r` |
| B | 53.5% | 84.2% gross less 17.4% R&D and 13.3% selling and administration. Protected successors make up roughly one-third of sales. | Commercially proven successor compound protection is a condition of B. It applies to a material share of company economics. | 14.00% | 21.43% | AbbVie FY2025 derived book ROIC of 15.60% |
| C | 46.7% | 78.5% gross less 17.5% R&D and 14.3% selling and administration. Throughput supports costs and payer mix limits realization. | Remaining local and product patents. Broad coverage is available to competitors. | 9.55% | 28.80% | None at `r` |
| D | 41.0% | 74.5% gross less 18.5% R&D and 15.0% selling and administration. A smaller plant footprint and recurring rebates determine the cost base. | Residual molecule rights provide limited protection against therapeutic switching. | 9.55% | 20.94% | None at `r` |
| E | 39.5% | 72.8% gross less 18.1% R&D and 15.2% selling and administration. Lower U.S. originator pricing and a repurposed footprint persist. | Unaffected product and local patent lives. The core U.S. barrier ends early. | 9.55% | 20.94% | None at `r` |
| F | 38.2% | 72.5% gross less 18.8% R&D and 15.5% selling and administration. Unaffected medicines and resized capacity anchor earnings after the incident costs end. | Product-specific IP remains useful only for commercially viable indications. | 9.55% | 18.32% | None at `r` |

## Sensitivities

Amounts are USD per share. Rate shocks use 8.55% and 10.55% throughout, with `R` moving with `r` in cases at the hurdle. The no-new-borrowing run refinances opening principal and removes incremental issuance and its future interest. The last column freezes gross margin, R&D, selling expense, capex, D&A and working-capital ratios after the identified pre-fade year. It preserves the case’s sales path and explicit safety costs. The terminal `g/R` rule still determines total P11 investment.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 811.79 | 622.28 | 602.07 | 766.89 · 2030 |
| B | 1,148.83 | 830.16 | 839.91 | 969.51 · 2031 |
| C | 917.65 | 693.00 | 658.47 | 825.84 · 2031 |
| D | 419.10 | 334.21 | 330.49 | 398.37 · 2029 |
| E | 440.29 | 354.67 | 348.67 | 487.97 · 2029 |
| F | 277.81 | 227.47 | 224.78 | 321.68 · 2028 |
| G | 0.00 | 0.00 | 0.00 | 0.00 · recovery waterfall |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Franchise | 0.40 | $704.72 |
| B | Successor Franchise | 0.20 | $965.01 |
| C | Durable Coverage | 0.15 | $790.22 |
| D | Branded Displacement | 0.15 | $371.52 |
| E | Early Generics | 0.06 | $392.36 |
| F | Safety Fracture | 0.03 | $249.68 |
| G | Balance Sheet Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$680.18** |