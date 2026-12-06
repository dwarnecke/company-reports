**Constants — November 30, 2026 | \(r=0.0934\) exactly, from the November 30 U.S. Treasury 10-year nominal par yield of 4.93% plus Damodaran’s November 1 U.S. implied ERP of 4.41%, trailing twelve months with adjusted payout | 12,330,489 diluted common shares | Excess assets $0.000m | \(L=0.000/156.993=0\%\) | USD millions except per-share values, share counts and percentages.** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, November 1 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Build-A-Bear, August 1, 2026 Form 10-Q, cover, balance sheet, EPS note and liquidity](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm)

## Forecast and valuation schedules

The five outcomes and probabilities are unchanged from Weigh. P1 ends November 30, 2027, and P10 ends November 30, 2036. Cash flows occur at each period end. The schedules are derived forecasts, displayed to two decimals. P1’s growth comparison is the FY2026 forecast, since there is no filed November 30 trailing baseline. Funded debt, net borrowing and financing interest are zero in every going-concern period. Sources were retrieved November 30, 2026. The PowerShell model uses decimal arithmetic, checked the discount calculation against a known result, and verified that every forecast balance sheet balances. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261130T210935Z-3ef3/workings/03-model-dcf.ps1)

### Fiscal bridge into P1

The August outlook called for FY2026 sales of $500–525m, approximately flat commercial revenue, $60–68m of reported pre-tax income, $25m of capex and $17m of D&A. The model takes the sales and earnings midpoints and uses the disclosed capex and D&A. Q3 sales of $118.000m are a judgment against the prior-year $122.679m. This implies a smaller decline than the latest reported quarter’s 7.2% decline, consistent with management’s early Halloween commentary, while allowing for continued traffic pressure. Residual Q4 sales of $153.939m are close to the prior-year $154.511m. The December 3 earnings release falls after the valuation cutoff. [Build-A-Bear, August 27 Form 8-K Exhibit 99.1, Second Quarter Results and 2026 Outlook](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/ex_1009466.htm) · [Build-A-Bear, November 1, 2025 Form 10-Q, Statements of Operations](https://www.sec.gov/Archives/edgar/data/1113809/000143774925037492/bbw20251101_10q.htm) · [Build-A-Bear, March 12 Form 8-K Exhibit 99.1, Q4 results and financial tables](https://www.sec.gov/Archives/edgar/data/1113809/000143774926007824/ex_931843.htm) · [Build-A-Bear, August 27 earnings call, Halloween Q&A](https://www.fool.com/earnings/call-transcripts/2026/08/31/build-a-bear-bbw-q2-2026-earnings-call-transcript/) · [Build-A-Bear Investor Relations, November 19 earnings announcement](https://ir.buildabear.com/)

| FY2026 bridge | DTC | Commercial | Franchise | Revenue | Normalized EBIT | D&A | Capex |
|---|---:|---:|---:|---:|---:|---:|---:|
| H1, filed except EBIT adjustment | 220.010 | 19.034 | 1.517 | 240.561 | 21.625 | 8.114 | 15.421 |
| Q3, model | 108.400 | 8.500 | 1.100 | 118.000 | 8.500 | 4.150 | 4.500 |
| Q4, model | 140.840 | 11.216 | 1.883 | 153.939 | 20.233 | 4.736 | 5.079 |
| Full year | 469.250 | 38.750 | 4.500 | 512.500 | 50.358 | 17.000 | 25.000 |

H1 normalized EBIT is filed operating income of $34.825m less the full $13.2m tariff recovery. The FY2026 bridge reconciles to $64m reported pre-tax using H1 reported pre-tax of $35.511m, H2 normalized EBIT of $28.733m, $0.289m of assumed H2 net interest income, and a $0.533m separation charge assumed to be included in guidance. The model reserves the separation cash in the opening bridge. Q4 gross profit, direct SG&A and overhead are $84.402m, $42.794m and $21.375m. The Q4 model keeps tariff and occupancy costs in gross margin. [Build-A-Bear, August 1, 2026 Form 10-Q, financial statements and Note 2 tariff recovery](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [Build-A-Bear, August 27 Form 8-K, Item 5.02 separation terms](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/bbw20260826_8k.htm)

P1 combines **$107.757m of FY2026 December–January sales and $14.163m of EBIT** with the applicable FY2027 stub. The model assigns 30% of Q4 sales to November and 70% after November in both fiscal years, using the FY2026 Q4 share of each stream to estimate the FY2027 stub. It allocates D&A and capex by elapsed time, using 61/91 of FY2026 Q4 and 304/364 of FY2027. The monthly sales split is a judgment because the company discloses quarterly seasonality and does not publish monthly sales. [Build-A-Bear, FY2025 Form 10-K, Item 7, Seasonality and Fiscal Year](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm)

| ID | Full FY2027 sales / EBIT | FY2027 through November 30 sales / EBIT | P1 sales / EBIT |
|---|---:|---:|---:|
| A | 533.53 / 51.58 | 421.33 / 40.81 | 529.09 / 54.97 |
| B | 529.60 / 48.88 | 418.24 / 38.68 | 525.99 / 52.84 |
| C | 486.10 / 34.89 | 383.88 / 27.63 | 491.63 / 41.79 |
| D | 491.54 / 30.81 | 388.21 / 24.40 | 495.97 / 38.57 |

### Opening cash and operating balance sheet

| August 1 to valuation date | USD m |
|---|---:|
| Filed unrestricted cash at August 1 | 13.601 |
| Estimated cash earned through November 30 | +6.777 |
| Disclosed repurchases through September 8 | −4.200 |
| October dividend paid, estimated at $0.23 × 12.319335m issued shares | −2.833 |
| Estimated unrestricted cash before reserves | 13.344 |
| January payment owed to November 25 holders, same estimated amount | −2.833 |
| Executive separation cash paid or reserved | −0.533 |
| Estimated usable cash | **9.977** |
| Minimum operating cash | 12.000 |
| Valuation-date owner funding required, deducted at time zero | **2.023** |
| Excess cash or other distributable assets | **0.000** |

Estimated cash earned uses $14.570m of normalized EBIT at 24% tax, plus $5.711m D&A, less $6.174m capex and $3.834m working-capital investment. The working-capital bridge applies the prior fiscal year’s Q3 investment of $4.822m and 30% of its Q4 release of $3.295m. The underlying six lines are inventory, receivables, prepaids and other assets, payables and accruals, gift cards and deposits, and deferred revenue. Their cash-flow inputs were `−11.240, 2.928, 2.950, 3.657, −1.513, −0.083` at six months, `−12.882, 0.817, 0.903, 4.014, −1.680, 0.705` at nine months, and `−11.317, −5.433, 3.340, 8.021, −0.586, 1.147` at year-end. The November balance and cash floor are estimates. Unreported repurchases and actual holiday cash collection remain open. The opening cash floor includes local operating liquidity, and the $0.403m of filed restricted cash is excluded. The model holds Research’s diluted proxy constant. [Build-A-Bear, August 1, 2026 Form 10-Q, Statements of Cash Flows, Note 8 and Liquidity](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [Build-A-Bear, November 1, 2025 Form 10-Q, Statements of Cash Flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774925037492/bbw20251101_10q.htm) · [Build-A-Bear, FY2025 Form 10-K, Statements of Cash Flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Build-A-Bear, September 9 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029998/bbw20260904_8k.htm) · [Build-A-Bear, November 12 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1113809/000143774926036316/bbw20261110_8k.htm)

The opening operating balance is **$161.290m**, comprising $12.000m operating cash, $64.263m noncash working capital, $79.521m net PP&E, $11.257m other net operating assets, and $119.760m operating right-of-use assets less $125.511m operating lease liabilities. The latest **filed** operating capital denominator for \(L\) is $156.993m, from $158.997m book equity less $1.601m of unrestricted cash above the operating floor and $0.403m restricted cash. The schedules net trade liabilities into working capital and other long-term operating liabilities into other assets. Net operating assets less the lease liability equal funded debt plus operating equity. Operating equity rolls by net income less owner cash flow. Negative owner cash flow is an owner contribution with the same share count. In the cash-flow tables, ΔWC includes changes in minimum operating cash. [Build-A-Bear, August 1, 2026 Form 10-Q, balance sheet and Note 3](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm)

### A — Workshop Core | **$48.15 per share**

Traffic and attachment recover through P3, and lower markdowns and better occupancy absorption lift the margin through P5. Growth then moderates as opening opportunities and the traffic recovery diminish. Direct store costs and corporate overhead absorb more of each sales dollar as growth slows, bringing P10 EBIT margin to 11.62%. The model retains maintenance and selective store investment.

| P | DTC / commercial / franchise | Sales | Growth % | Gross profit / direct SG&A / overhead | EBIT / margin % | Tax / net income | D&A / capex | ΔWC / other investment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 484.15 / 40.15 / 4.79 | 529.09 | 3.24 | 287.57 / 150.22 / 82.38 | 54.97 / 10.39 | 13.19 / 41.78 | 17.97 / 26.58 | −8.92 / 0.37 | 41.73 |
| 2 | 507.30 / 42.54 / 5.18 | 555.02 | 4.90 | 303.88 / 157.76 / 87.14 | 58.98 / 10.63 | 14.16 / 44.82 | 18.65 / 29.42 | 3.40 / 0.39 | 30.27 |
| 3 | 533.01 / 45.18 / 5.54 | 583.74 | 5.17 | 322.24 / 165.25 / 89.90 | 67.10 / 11.49 | 16.10 / 50.99 | 19.96 / 30.94 | 2.58 / 0.41 | 37.03 |
| 4 | 557.50 / 47.70 / 5.88 | 611.08 | 4.68 | 339.00 / 172.31 / 92.88 | 73.80 / 12.08 | 17.71 / 56.09 | 21.27 / 31.78 | 2.91 / 0.43 | 42.25 |
| 5 | 581.01 / 50.13 / 6.17 | 637.31 | 4.29 | 354.12 / 179.01 / 95.60 | 79.51 / 12.48 | 19.08 / 60.43 | 22.50 / 32.50 | 2.71 / 0.45 | 47.27 |
| 6 | 602.16 / 52.39 / 6.42 | 660.97 | 3.71 | 366.66 / 185.55 / 99.15 | 81.97 / 12.40 | 19.67 / 62.30 | 23.46 / 32.72 | 2.34 / 0.46 | 50.24 |
| 7 | 622.11 / 54.45 / 6.61 | 683.17 | 3.36 | 378.37 / 191.71 / 103.16 | 83.51 / 12.22 | 20.04 / 63.46 | 24.32 / 32.79 | 2.09 / 0.48 | 52.42 |
| 8 | 640.11 / 56.07 / 6.81 | 702.99 | 2.90 | 388.71 / 197.89 / 106.50 | 84.31 / 11.99 | 20.24 / 64.08 | 24.96 / 33.04 | 1.72 / 0.49 | 53.78 |
| 9 | 656.67 / 57.42 / 6.95 | 721.04 | 2.57 | 398.05 / 203.01 / 109.60 | 85.45 / 11.85 | 20.51 / 64.94 | 25.38 / 33.17 | 1.44 / 0.50 | 55.21 |
| 10 | 671.06 / 58.57 / 7.09 | 736.72 | 2.17 | 406.04 / 208.12 / 112.35 | 85.57 / 11.62 | 20.54 / 65.03 | 25.79 / 33.52 | 1.86 / 0.52 | 54.92 |

| P | Operating cash | Noncash WC | Net PP&E | Other net assets | ROU / lease liability | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 12.39 | 54.95 | 88.13 | 11.63 | 123.69 / 129.44 | 161.34 |
| 2 | 13.00 | 57.74 | 98.90 | 12.02 | 129.59 / 135.34 | 175.90 |
| 3 | 13.67 | 59.65 | 109.87 | 12.42 | 136.05 / 141.80 | 189.86 |
| 4 | 14.31 | 61.92 | 120.38 | 12.85 | 142.12 / 147.87 | 203.71 |
| 5 | 14.92 | 64.01 | 130.39 | 13.30 | 148.03 / 153.78 | 216.86 |
| 6 | 15.48 | 65.80 | 139.64 | 13.76 | 153.42 / 159.17 | 228.92 |
| 7 | 16.00 | 67.37 | 148.11 | 14.24 | 158.53 / 164.28 | 239.97 |
| 8 | 16.46 | 68.63 | 156.20 | 14.73 | 163.17 / 168.92 | 250.27 |
| 9 | 16.88 | 69.65 | 163.98 | 15.24 | 167.44 / 173.19 | 260.00 |
| 10 | 17.25 | 71.15 | 171.72 | 15.75 | 171.15 / 176.90 | 270.12 |

### B — Partner Expansion | **$49.78 per share**

Program support and replenishment investment weigh on P1–P2. Venue rollout and repeat orders then improve the mix. Of the $78.55m increase in commercial revenue from P1 to P10, about $71.95m comes from partner workshops. Partner and franchise growth slows late in the forecast as the venue base matures. Lower owned-site capital intensity is partly offset by greater inventory and receivables.

| P | DTC / commercial / franchise | Sales | Growth % | Gross profit / direct SG&A / overhead | EBIT / margin % | Tax / net income | D&A / capex | ΔWC / other investment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 478.92 / 42.20 / 4.87 | 525.99 | 2.63 | 285.46 / 149.90 / 82.72 | 52.84 / 10.05 | 12.68 / 40.16 | 17.77 / 25.52 | −8.07 / 0.42 | 40.07 |
| 2 | 490.57 / 49.25 / 5.69 | 545.51 | 3.71 | 295.96 / 155.16 / 87.28 | 53.51 / 9.81 | 12.84 / 40.67 | 18.00 / 27.28 | 4.70 / 0.44 | 26.27 |
| 3 | 502.52 / 58.07 / 6.64 | 567.23 | 3.98 | 308.99 / 159.55 / 89.62 | 59.81 / 10.55 | 14.36 / 45.46 | 18.72 / 27.51 | 4.80 / 0.45 | 31.41 |
| 4 | 515.22 / 67.99 / 7.68 | 590.89 | 4.17 | 322.11 / 164.26 / 91.59 | 66.25 / 11.21 | 15.90 / 50.35 | 19.38 / 27.77 | 4.69 / 0.47 | 36.80 |
| 5 | 528.26 / 78.46 / 8.73 | 615.45 | 4.16 | 336.26 / 169.12 / 93.55 | 73.60 / 11.96 | 17.66 / 55.94 | 20.00 / 28.00 | 4.89 / 0.49 | 42.55 |
| 6 | 541.52 / 89.19 / 9.75 | 640.46 | 4.06 | 349.65 / 174.59 / 96.07 | 78.99 / 12.33 | 18.96 / 60.03 | 20.69 / 28.82 | 4.34 / 0.51 | 47.05 |
| 7 | 553.96 / 99.05 / 10.68 | 663.69 | 3.63 | 362.10 / 179.77 / 98.89 | 83.43 / 12.57 | 20.02 / 63.41 | 21.11 / 29.47 | 3.92 / 0.53 | 50.60 |
| 8 | 566.50 / 108.20 / 11.49 | 686.20 | 3.39 | 373.62 / 184.38 / 101.56 | 87.68 / 12.78 | 21.04 / 66.64 | 21.41 / 30.33 | 3.64 / 0.55 | 53.53 |
| 9 | 578.70 / 115.25 / 12.13 | 706.08 | 2.90 | 383.74 / 188.72 / 104.15 | 90.88 / 12.87 | 21.81 / 69.07 | 21.54 / 31.35 | 2.90 / 0.56 | 55.79 |
| 10 | 590.50 / 120.75 / 12.69 | 723.94 | 2.53 | 392.76 / 192.81 / 106.78 | 93.17 / 12.87 | 22.36 / 70.81 | 21.72 / 32.22 | 2.35 / 0.58 | 57.38 |

| P | Operating cash | Noncash WC | Net PP&E | Other net assets | ROU / lease liability | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 12.32 | 55.87 | 87.27 | 11.68 | 122.24 / 127.99 | 161.39 |
| 2 | 12.77 | 60.11 | 96.54 | 12.11 | 125.06 / 130.81 | 175.79 |
| 3 | 13.28 | 64.40 | 105.34 | 12.57 | 127.96 / 133.71 | 189.84 |
| 4 | 13.84 | 68.54 | 113.73 | 13.04 | 131.04 / 136.80 | 203.39 |
| 5 | 14.41 | 72.86 | 121.73 | 13.53 | 134.21 / 139.96 | 216.78 |
| 6 | 15.00 | 76.61 | 129.86 | 14.05 | 137.45 / 143.20 | 229.76 |
| 7 | 15.54 | 79.99 | 138.22 | 14.58 | 140.49 / 146.24 | 242.57 |
| 8 | 16.07 | 83.10 | 147.14 | 15.13 | 143.60 / 149.35 | 255.68 |
| 9 | 16.53 | 85.53 | 156.96 | 15.69 | 146.63 / 152.38 | 268.96 |
| 10 | 16.95 | 87.47 | 167.46 | 16.27 | 149.57 / 155.32 | 282.39 |

### C — Workshop Erosion | **$11.91 per share**

Store closures and lower traffic compound through P4. Promotions, stranded occupancy and slower overhead reductions drive EBIT margin below 1% in P4. Through P8, lease exits, smaller inventory buys and lower payroll stabilize a smaller retailer. The late margin recovery comes from removing costs and weak locations. The model assumes no perpetual nominal growth.

| P | DTC / commercial / franchise | Sales | Growth % | Gross profit / direct SG&A / overhead | EBIT / margin % | Tax / net income | D&A / capex | ΔWC / other investment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 449.19 / 37.89 / 4.55 | 491.63 | −4.07 | 262.55 / 143.60 / 77.15 | 41.79 / 8.50 | 10.03 / 31.76 | 16.98 / 18.83 | −11.60 / 0.10 | 41.41 |
| 2 | 416.41 / 36.48 / 4.54 | 457.43 | −6.96 | 233.47 / 139.26 / 77.76 | 16.44 / 3.59 | 3.95 / 12.50 | 16.01 / 16.01 | −1.49 / 0.09 | 13.90 |
| 3 | 383.16 / 34.94 / 4.44 | 422.54 | −7.63 | 211.72 / 131.34 / 74.79 | 5.59 / 1.32 | 1.34 / 4.25 | 14.79 / 13.52 | −5.40 / 0.08 | 10.84 |
| 4 | 353.98 / 33.31 / 4.29 | 391.58 | −7.33 | 194.35 / 120.37 / 70.48 | 3.49 / 0.89 | 0.84 / 2.66 | 13.31 / 11.36 | −5.60 / 0.08 | 10.14 |
| 5 | 334.62 / 32.33 / 4.15 | 371.11 | −5.23 | 184.14 / 112.53 / 66.06 | 5.56 / 1.50 | 1.33 / 4.22 | 12.25 / 10.02 | −4.06 / 0.07 | 10.43 |
| 6 | 324.17 / 31.63 / 4.05 | 359.85 | −3.03 | 179.18 / 106.77 / 62.61 | 9.79 / 2.72 | 2.35 / 7.44 | 11.34 / 9.54 | −2.48 / 0.07 | 11.65 |
| 7 | 318.74 / 31.40 / 4.00 | 354.14 | −1.59 | 177.28 / 104.05 / 60.91 | 12.31 / 3.48 | 2.96 / 9.36 | 10.62 / 9.38 | −1.38 / 0.07 | 11.91 |
| 8 | 316.26 / 31.18 / 3.99 | 351.43 | −0.77 | 176.54 / 102.30 / 59.74 | 14.50 / 4.13 | 3.48 / 11.02 | 10.19 / 9.31 | −0.68 / 0.07 | 12.51 |
| 9 | 316.62 / 31.18 / 3.98 | 351.77 | 0.10 | 176.72 / 102.41 / 59.80 | 14.51 / 4.12 | 3.48 / 11.03 | 9.85 / 9.43 | 0.04 / 0.07 | 11.34 |
| 10 | 317.55 / 31.18 / 3.97 | 352.69 | 0.26 | 177.19 / 102.70 / 59.96 | 14.53 / 4.12 | 3.49 / 11.04 | 9.52 / 9.45 | 0.10 / 0.07 | 10.95 |

| P | Operating cash | Noncash WC | Net PP&E | Other net assets | ROU / lease liability | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 11.51 | 53.15 | 81.37 | 11.36 | 114.88 / 120.63 | 151.64 |
| 2 | 10.71 | 52.46 | 81.37 | 11.45 | 106.40 / 112.16 | 150.24 |
| 3 | 9.89 | 47.87 | 80.11 | 11.53 | 97.50 / 103.26 | 143.65 |
| 4 | 9.17 | 42.99 | 78.15 | 11.61 | 89.49 / 95.24 | 136.17 |
| 5 | 8.69 | 39.41 | 75.92 | 11.68 | 84.11 / 89.86 | 129.96 |
| 6 | 8.43 | 37.19 | 74.12 | 11.76 | 81.15 / 86.90 | 125.75 |
| 7 | 8.29 | 35.95 | 72.88 | 11.83 | 79.50 / 85.25 | 123.20 |
| 8 | 8.23 | 35.33 | 72.01 | 11.90 | 78.69 / 84.44 | 121.71 |
| 9 | 8.24 | 35.35 | 71.58 | 11.97 | 78.68 / 84.43 | 121.39 |
| 10 | 8.26 | 35.43 | 71.51 | 12.04 | 78.83 / 84.58 | 121.48 |

### D — Wholesale Pivot | **$14.84 per share**

Commercial sales approach DTC by P10, with packaged and other wholesale rising from $13.55m to $256.24m. This is conditional on repeat retailer orders from a small starting base. The mix shift and duplicate costs keep margins low before the wholesale operation absorbs overhead. Inventory and customer credit cause negative owner cash flow in P3–P6. Owners fund those periods without issuance. Retailer bargaining power and product replacement restrain the mature margin.

| P | DTC / commercial / franchise | Sales | Growth % | Gross profit / direct SG&A / overhead | EBIT / margin % | Tax / net income | D&A / capex | ΔWC / other investment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 449.02 / 42.38 / 4.57 | 495.97 | −3.23 | 263.16 / 144.42 / 80.18 | 38.57 / 7.78 | 9.26 / 29.31 | 17.13 / 23.11 | −8.95 / 0.50 | 31.79 |
| 2 | 414.54 / 52.64 / 4.59 | 471.77 | −4.88 | 239.81 / 140.24 / 83.97 | 15.59 / 3.30 | 3.74 / 11.85 | 16.75 / 21.70 | 3.50 / 0.47 | 2.92 |
| 3 | 377.48 / 71.31 / 4.55 | 453.34 | −3.91 | 223.45 / 132.56 / 84.77 | 6.12 / 1.35 | 1.47 / 4.65 | 16.55 / 19.95 | 5.06 / 0.45 | −4.26 |
| 4 | 344.69 / 99.03 / 4.48 | 448.20 | −1.13 | 216.12 / 125.38 / 85.16 | 5.58 / 1.25 | 1.34 / 4.24 | 16.36 / 19.05 | 8.43 / 0.45 | −7.32 |
| 5 | 318.42 / 137.81 / 4.40 | 460.63 | 2.77 | 218.03 / 120.54 / 86.60 | 10.89 / 2.36 | 2.61 / 8.28 | 16.58 / 18.43 | 13.14 / 0.46 | −7.17 |
| 6 | 301.38 / 181.96 / 4.37 | 487.71 | 5.88 | 227.99 / 119.26 / 89.74 | 18.99 / 3.89 | 4.56 / 14.43 | 17.07 / 18.53 | 15.69 / 0.49 | −3.20 |
| 7 | 291.90 / 221.01 / 4.38 | 517.30 | 6.07 | 239.41 / 120.44 / 92.08 | 26.89 / 5.20 | 6.45 / 20.44 | 17.33 / 19.14 | 13.32 / 0.52 | 4.79 |
| 8 | 285.36 / 250.49 / 4.40 | 540.24 | 4.43 | 248.47 / 121.33 / 93.46 | 33.67 / 6.23 | 8.08 / 25.59 | 17.29 / 19.45 | 9.96 / 0.54 | 12.94 |
| 9 | 282.25 / 268.56 / 4.41 | 555.22 | 2.77 | 254.69 / 122.42 / 93.83 | 38.44 / 6.92 | 9.22 / 29.21 | 16.93 / 19.71 | 5.44 / 0.56 | 20.44 |
| 10 | 280.94 / 280.76 / 4.42 | 566.12 | 1.96 | 259.19 / 123.32 / 94.54 | 41.33 / 7.30 | 9.92 / 31.41 | 16.70 / 20.04 | 3.38 / 0.57 | 24.12 |

| P | Operating cash | Noncash WC | Net PP&E | Other net assets | ROU / lease liability | Operating equity |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 11.61 | 55.70 | 85.50 | 11.75 | 114.60 / 120.36 | 158.81 |
| 2 | 11.05 | 59.76 | 90.45 | 12.22 | 105.25 / 111.00 | 167.73 |
| 3 | 10.61 | 65.25 | 93.85 | 12.68 | 94.87 / 100.62 | 176.64 |
| 4 | 10.49 | 73.80 | 96.54 | 13.13 | 85.45 / 91.20 | 188.21 |
| 5 | 10.79 | 86.65 | 98.38 | 13.59 | 77.75 / 83.50 | 203.66 |
| 6 | 11.42 | 101.70 | 99.85 | 14.07 | 72.66 / 78.42 | 221.29 |
| 7 | 12.11 | 114.33 | 101.66 | 14.59 | 69.72 / 75.47 | 236.94 |
| 8 | 12.65 | 123.75 | 103.82 | 15.13 | 67.60 / 73.35 | 249.60 |
| 9 | 13.00 | 128.84 | 106.59 | 15.69 | 66.43 / 72.18 | 258.38 |
| 10 | 13.26 | 131.97 | 109.93 | 16.25 | 65.74 / 71.49 | 265.66 |

### E — Financial Restructuring | **$0.00 per share**

The middle case realizes the estate at the end of P3. The assumed secured draw of $17.00m follows the initial PNC advance formula on $36m of eligible inventory and $2m of eligible card receivables. At 60% and 90%, respectively, the gross advance is $23.40m. Deducting a $0.50m letter of credit, a $4.00m availability buffer and $1.90m of lender reserves leaves $17.00m. This is a stressed collateral estimate. PNC’s agreement permits discretion over collateral and reserves. The Children’s Place’s disclosed liquidation process and $31m proposed multi-brand IP assignment support separate values for merchandise and IP. BBW’s recovery rates and claim amounts below are judgments because there is no appraisal or creditor schedule. [Build-A-Bear, December 31, 2025 credit amendment, Exhibit 10.1, §2.1 advances and reserves](https://www.sec.gov/Archives/edgar/data/1113809/000143774926000324/ex_903561.htm) · [The Children’s Place, November 9 Form 8-K, liquidation and Chapter 11](https://www.sec.gov/Archives/edgar/data/1041859/000110465926124175/tm2629319d1_8k.htm) · [The Children’s Place, November 23 Form 8-K, proposed IP assignment](https://www.sec.gov/Archives/edgar/data/1041859/000110465926130861/tm2629801d2_8k.htm)

| Estate at end of P3 | USD m |
|---|---:|
| Residual cash | 3.00 |
| Inventory, $55.00m book × 45% | 24.75 |
| Receivables, $12.00m book × 65% | 7.80 |
| PP&E, $55.00m book × 22% | 12.10 |
| Brand and transferable IP | 12.00 |
| **Estate proceeds** | **59.65** |
| Secured revolver claim | 17.00 |
| Administrative and other priority costs | 11.00 |
| Landlord and exit claims | 18.00 |
| Trade and other claims | 22.00 |
| **Total claims** | **68.00** |
| **Unfloored residual** | **−8.35** |
| **Unfloored PV per share / floored value** | **−$0.52 / $0.00** |

The landlord line is an assumed settlement and exit claim. The filed lease liability measures contractual occupancy and is not added again. The estate already includes residual cash. In the no-new-borrowing sensitivity, owners supply the $17m in P2 to hold the estate and recovery timing fixed, and P3 creditor claims fall by $17m. Unfloored value is then −$0.62 and floored value remains zero.

### Terminal and present-value bridge

With no opening funded debt at P11, P11 net income equals NOPAT in A–D. Net investment is \(g/R\) times NOPAT. P11 owner cash is NOPAT less net investment, and its terminal multiple is \(1/(r-g)\). The P10 capex ratios and the implied P11 capex ratios, after holding D&A and working-capital ratios, round to the same values shown below. The $2.023m opening cash adjustment is charged separately from annual cash flows.

| ID | \(r\) | \(g\) | \(R\) | NOPAT reinvested | P11 NOPAT | P11 net investment | P11 owner cash | P10 terminal value | PV terminal | PV P1–P10 | Unfloored / floored per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 9.34% | 2.00% | 13.00% | 15.38% | 66.33 | 10.21 | 56.13 | 764.70 | 313.11 | 282.60 | $48.15 / $48.15 |
| B | 9.34% | 2.50% | 13.00% | 19.23% | 72.58 | 13.96 | 58.62 | 857.02 | 350.91 | 264.91 | $49.78 / $49.78 |
| C | 9.34% | 0.00% | 9.34% | 0.00% | 11.04 | 0.00 | 11.04 | 118.22 | 48.40 | 100.44 | $11.91 / $11.91 |
| D | 9.34% | 2.00% | 9.34% | 21.41% | 32.04 | 6.86 | 25.18 | 343.02 | 140.45 | 44.60 | $14.84 / $14.84 |

BBW’s **historical book ROIC was 55.91%, 46.33% and 39.14%** in FY2023–FY2025. The calculation uses operating income taxed at the actual effective rate and average beginning and ending operating capital. FY2022–FY2025 year-end book capital was $88.919m, $97.335m, $123.324m and $140.273m, calculated as book equity less reported cash including restricted cash, plus $12m of operating cash. FY2023–FY2025 operating incomes were $65.400m, $66.280m and $66.426m. This records returns earned on the existing business. A and B use 13.00% on **new** terminal capital, below both BBW’s historical book returns and Damodaran’s 21.71% lease-adjusted after-tax U.S. specialty retail benchmark. The benchmark includes heterogeneous retailers, so the 13% input is a judgment about mature incremental economics. [Build-A-Bear, FY2023 Form 10-K, balance sheets and Statements of Cash Flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774924012440/bbw20240123_10k.htm) · [Build-A-Bear, FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Aswath Damodaran, Return on Capital by Sector, January 2026, Retail (Special Lines)](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

## Material assumptions and evidence

**Revenue drivers.** At the FY2026 starting point, the modeled split is 90% of DTC in owned stores and 10% digital and other. Commercial is 75% partner workshops and 25% packaged wholesale, licensing and other commercial sales. Both splits are judgments because BBW does not disclose them. Owned-store sales compound active units, transactions per unit and average ticket. Digital applies order growth and the same ticket change. Partner and franchise sales compound active sites and sales or royalties per site. The vectors below are percentages in P1–P10 order. P1 driver rates apply to full FY2027 before the stub calculation. Use of effective units avoids assuming every announced opening produces a full year of sales. [Build-A-Bear, FY2025 Form 10-K, Items 1 and 7 and Note 15, revenue drivers and segment reporting](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Build-A-Bear, August 1, 2026 Form 10-Q, Item 2, footprint and sales bridges](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm)

| Driver, annual % | A | B | C | D |
|---|---|---|---|---|
| Owned-store effective units | 1.5, 1.5, 1.5, 1.4, 1.3, 1.2, 1, 0.8, 0.6, 0.5 | 0.8, 0.8, 0.8, 0.8, 0.7, 0.6, 0.5, 0.5, 0.5, 0.4 | −1.5, −4, −6, −7, −6, −4, −3, −2, −1, −0.8 | −2, −5, −8, −9, −9, −7, −5, −4, −3, −2.5 |
| Transactions per owned unit | 0.8, 1.4, 1.6, 1.3, 1.1, 0.8, 0.7, 0.5, 0.4, 0.2 | 0.3, 0, 0, 0.1, 0.2, 0.3, 0.2, 0.2, 0.1, 0.1 | −4, −4, −3, −2, −1, −0.5, 0, 0, 0, 0 | −4, −4, −3, −2, −1, −0.5, 0, 0, 0.1, 0.2 |
| Ticket | 1.8, 1.8, 1.8, 1.7, 1.7, 1.6, 1.6, 1.6, 1.6, 1.5 | 1.5 throughout | 0.3, 0.5, 0.5, 0.7, 1, 1, 1, 1, 1, 1 | 0.5, 0.7, 1, 1, 1, 1, 1, 1, 1.2, 1.3 |
| Digital orders | 1, 3, 4, 4, 3, 2, 1.5, 1, 0.7, 0.5 | 1, 2, 2, 2, 2, 1.8, 1.5, 1.2, 1, 0.8 | −8, −7, −5, −3, −2, −1, 0, 0, 0, 0 | −6, −4, −2, 0, 1, 1, 1, 1, 1, 1 |
| Partner sites | 5, 5, 5, 4.5, 4, 3.5, 3, 2, 1.5, 1 | 12, 17, 18, 17, 15, 13, 10, 8, 5, 3 | 1, −1, −3, −4, −3, −2, −1, −1, 0, 0 | 1, 0, −1, −2, −3, −2, −1, 0, 0, 0 |
| Sales per partner site | 1, 1.5, 1.5, 1.5, 1.5, 1.4, 1.3, 1.1, 1, 1 | 2 throughout | −3, −3, −2, −2, −1, −1, 0, 0, 0, 0 | −2, −2, −2, −1, −1, −1, 0, 0, 0, 0 |
| Packaged and other commercial sales | 0, 4, 5, 4, 3.5, 3, 2.5, 2.5, 2, 2 | 2, 8, 9, 8, 7, 6, 5, 4, 3, 3 | −5, −3, −2, −1, 0, 0, 0, 0, 0, 0 | 50, 80, 80, 65, 55, 40, 25, 15, 8, 5 |
| Franchise sites | 8, 7, 6, 5, 4, 3, 2, 2, 1, 1 | 10, 15, 15, 14, 12, 10, 8, 6, 4, 3 | 2, 0, −2, −3, −3, −2, −1, 0, 0, 0 | 2, 0, −1, −2, −2, −1, 0, 0, 0, 0 |
| Franchise revenue per site | 1 throughout | 1.5 throughout | −0.3 throughout | 0.3 throughout |

The A repair is anchored to the customizable assortment and FY2025’s transaction-led growth. B’s higher site rates reflect existing operator-funded agreements and further venue access, including Hard Rock. Its peak rates are conditional on repeat economics at new locations. Planet Fitness demonstrates the role of repeat franchise supply economics, with stronger contractual purchasing obligations than BBW has disclosed. C uses a multi-year closure path because the company reports opportunities to exit at natural lease events and possible costs for early exits. D’s high early rates apply to a small segment and require replenishment programs that BBW has yet to demonstrate. Walmart establishes trial access, and Crocs and Funko illustrate the customer and working-capital exposure of a scaled wholesale channel. None of the vectors assumes a disclosed order backlog. [Build-A-Bear, FY2025 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Build-A-Bear, August 1, 2026 Form 10-Q, Item 2, channels and leases](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [Build-A-Bear, Hard Rock workshop announcement](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-becomes-first-brand-partner-open-store) · [Planet Fitness FY2025 Form 10-K, Item 1, franchise equipment requirements](https://www.sec.gov/Archives/edgar/data/1637207/000163720726000011/plnt-20251231.htm) · [Build-A-Bear, Walmart launch, assortment and availability](https://buildabear.gcs-web.com/news-releases/news-release-details/build-bear-workshop-expands-its-paw-print-first-ever-wholesale) · [Crocs Q3 FY2026 Form 10-Q, MD&A, channel mix](https://www.sec.gov/Archives/edgar/data/1334036/000133403626000060/crox-20260930.htm) · [Funko Q2 FY2026 Form 10-Q, balance sheet and liquidity](https://www.sec.gov/Archives/edgar/data/1704711/000170471126000045/fnko-20260630.htm)

**Margin and physical investment.** The rates below are judgments from BBW’s segment statements. FY2025 DTC gross margin was 56.12%, direct retail SG&A was 30.19% of retail sales, commercial gross margin was 55.62%, and unallocated overhead was 15.38% of consolidated sales. Q2 FY2026 retail gross fell to 54.03% with occupancy deleverage and more promotions. DTC gross includes product, tariffs, royalties, occupancy and fulfillment. Direct SG&A covers store labor and related costs. Overhead includes design and product-development expense, technology, support, corporate functions and normalized SBC of about 0.55% of sales. No separate R&D asset or acquisition is modeled. Early C and D overhead rates absorb closure and transition costs. B and D retain higher wholesale support costs as the channel grows. The August guidance included about $3m of longer-term investment and $10–11m of ongoing tariff and related costs. The forecast gives neither a recurring refund nor an incremental saving from the November tariff proposal. [Build-A-Bear, FY2025 Form 10-K, Items 7–8 and Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Build-A-Bear, August 1, 2026 Form 10-Q, Item 2, gross margin and SG&A](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [Build-A-Bear, August 27 Form 8-K Exhibit 99.1, Outlook](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/ex_1009466.htm) · [USTR, November 25 Section 301 proposal, Vietnam and China](https://ustr.gov/about/policy-offices/press-office/press-releases/2026/november/ustr-makes-determinations-and-proposes-actions-14-section-301-investigations-relating-structural)

| Cost or investment rate, % | A | B | C | D |
|---|---|---|---|---|
| DTC gross margin | 54.5, 55.1, 55.6, 55.9, 56, 55.9, 55.8, 55.7, 55.6, 55.5 | 54.5, 54.7, 55, 55.1, 55.3, 55.3, 55.3, 55.2, 55.1, 55 | 53.6, 51.5, 50.5, 50, 50, 50.2, 50.5, 50.7, 50.7, 50.7 | 53.4, 51.8, 50.6, 50.1, 50, 50.3, 50.5, 50.7, 50.9, 51 |
| DTC direct SG&A / DTC sales | 30.7, 30.6, 30.5, 30.4, 30.3, 30.3, 30.3, 30.4, 30.4, 30.5 | 30.8, 30.8, 30.8, 30.8, 30.8, 30.9, 31, 31, 31, 31 | 31.7, 32.7, 33.5, 33.2, 32.8, 32.1, 31.8, 31.5, 31.5, 31.5 | 31.7, 32.5, 33, 33, 32.6, 32.1, 31.8, 31.5, 31.4, 31.3 |
| Partner gross / direct SG&A | 55.5 / 4.5 | 54 / 7 | 51 / 7 | 50 / 7 |
| Packaged gross / direct SG&A | 48 / 7.5 | 47 / 8 | 43 / 9 | 40 / 13 |
| Franchise gross / direct SG&A | 29 / 6 | 31 / 9 | 25 / 8 | 26 / 8 |
| Overhead / sales | 16, 15.7, 15.4, 15.2, 15, 15, 15.1, 15.15, 15.2, 15.25 | 16.2, 16, 15.8, 15.5, 15.2, 15, 14.9, 14.8, 14.75, 14.75 | 16.2, 17, 17.7, 18, 17.8, 17.4, 17.2, 17, 17, 17 | 16.8, 17.8, 18.7, 19, 18.8, 18.4, 17.8, 17.3, 16.9, 16.7 |
| Capex / sales | 5.2, 5.3, 5.3, 5.2, 5.1, 4.95, 4.8, 4.7, 4.6, 4.55 | 5, 5, 4.85, 4.7, 4.55, 4.5, 4.44, 4.42, 4.44, 4.45 | 3.8, 3.5, 3.2, 2.9, 2.7, 2.65, 2.65, 2.65, 2.68, 2.68 | 4.8, 4.6, 4.4, 4.25, 4, 3.8, 3.7, 3.6, 3.55, 3.54 |
| D&A / sales | 3.32, 3.36, 3.42, 3.48, 3.53, 3.55, 3.56, 3.55, 3.52, 3.50 | 3.30, 3.30, 3.30, 3.28, 3.25, 3.23, 3.18, 3.12, 3.05, 3.00 | 3.4, 3.5, 3.5, 3.4, 3.3, 3.15, 3, 2.9, 2.8, 2.7 | 3.4, 3.55, 3.65, 3.65, 3.6, 3.5, 3.35, 3.2, 3.05, 2.95 |

**Working capital and other reinvestment.** Forecast receivables are 1.4% of DTC sales, 19% of partner sales, 16% of franchise sales, and 20% / 23% / 20% / 26% of packaged sales for A / B / C / D. Prepaids, payables, operating accruals and gift cards plus deferred receipts are 1.9%, 3.7%, 3.8% and 3.5% of consolidated sales, respectively. Operating cash scales from $12m at $512.5m of sales. Other reinvestment is 0.07% / 0.08% / 0.02% / 0.10% of sales for A / B / C / D, anchored to the filed net film and advances line and allowing more product and systems investment in D. Capex includes capitalized software. The model allocates consolidated D&A to PP&E and rolls film and other investment separately, an approximation because maintenance capex, software spend and amortization by asset are unavailable. P1 benefits from a release relative to the estimated opening inventory and receivables cycle, which contributes $8.07m to $11.60m to owner cash across cases. That release is sensitive to the estimated November balance. [Build-A-Bear, FY2025 Form 10-K, Statements of Cash Flows and Notes 2, 6 and 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Build-A-Bear, August 1, 2026 Form 10-Q, balance sheet and Capital Resources](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [Funko Q2 FY2026 Form 10-Q, balance sheet and liquidity](https://www.sec.gov/Archives/edgar/data/1704711/000170471126000045/fnko-20260630.htm)

| Inventory / sales, P1–P10 | Rates % |
|---|---|
| A | 16.6, 16.6, 16.4, 16.3, 16.2, 16.1, 16.0, 15.9, 15.8, 15.8 |
| B | 16.7, 16.9, 17.0, 17.0, 17.0, 16.9, 16.8, 16.7, 16.6, 16.5 |
| C | 17.0, 17.6, 17.4, 17.0, 16.6, 16.3, 16.1, 16.0, 16.0, 16.0 |
| D | 17.1, 17.9, 18.5, 19.0, 19.4, 19.6, 19.5, 19.4, 19.2, 19.0 |

**Taxes, liabilities and funding.** A–D use 24% for normalized cash and book tax, in line with FY2026 guidance outside discrete items. Federal statutory tax is 21%, FY2025’s reconciliation included 3.7 points of state and local tax net of federal benefit, and FY2023–FY2025 effective rates were 20.4%, 22.9% and 22.3%. Cash tax divided by filed pre-tax income was 26.18%, 24.86% and 14.71%. The range and the FY2025 discrete benefits support a normalized rate above the latest cash rate. The filed $6.4m gross NOL balance is foreign, with $5.3m in the U.K. and $1.1m in China. The $0.261m carryforward credit asset and the NOLs receive no separate cash benefit because timing and realization are unestablished and the company carries valuation allowances. The existing net deferred tax balance is held constant in the operating balance sheet. [Build-A-Bear, FY2025 Form 10-K, Note 8 tax reconciliation, deferred assets and carryforwards](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Build-A-Bear, August 27 Form 8-K Exhibit 99.1, Outlook](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/ex_1009466.htm)

Operating leases, trade payables, operating accruals, employee deferred compensation, gift cards, deposits and deferred revenues are operating. Rent remains in operating expense. The lease ROU asset scales with modeled owned-store sales as a footprint proxy and the $5.751m net lease liability gap is held constant, approximating offsetting straight-line and cash rent effects across the portfolio. The disclosed balance sheet has no separate funded pension claim. The PNC revolver is financing, and the $0.5m letter of credit reduces availability without creating funded debt. The facility matures December 31, 2030. At \(L=0\), the going-concern model borrows zero times net investment, charges interest on opening funded debt of zero and has zero principal requiring refinance. The modeled proceeds for common are cash available after reinvestment, with SBC expensed and no SBC add-back. [Build-A-Bear, August 1, 2026 Form 10-Q, balance sheet, Note 3 and Liquidity](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [Build-A-Bear, FY2025 Form 10-K, revolving credit and employee benefit disclosures](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm)

**Long-run growth and downside exposures.** The Fed’s long-run 2% inflation objective provides a nominal anchor. A and D spend their remaining pricing and volume gains on maintaining approximately inflationary growth. B adds a modest contribution from venue expansion. C settles at flat nominal sales because higher tickets are offset by a shrinking or flat volume base. There is no assumed litigation award, insurance payment or separate intangible asset added to any value. The accessible Davis docket establishes the complaint, with the outcome and company loss unquantified. [Federal Reserve, July 2026 Monetary Policy Report, Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm) · [E.D. Missouri, Davis v. Build-A-Bear, docket entry 1](https://dockets.justia.com/docket/missouri/moedce/4:2026cv01985/232913)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 11.62% | DTC gross margin of 55.5%, direct DTC SG&A of 30.5% and overhead of 15.25% of sales. P10 growth 2.17%, capex 4.55% of sales. | Established workshop format and related brand protection in the dominant DTC segment. | **13.00%** | 21.71% lease-adjusted after-tax U.S. specialty retail sector ROIC, discounted for mature incremental investment. [Damodaran, January 2026, Retail (Special Lines)](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) |
| B | 12.87% | Partner volume and repeat shipments increase contribution while BBW retains support and logistics costs. P10 growth 2.53%, capex 4.45% of sales. | The same workshop differentiation persists in corporate and partner venues and supports recurring supply and royalty income. | **13.00%** | Same specialty retail benchmark. Partner support and receivables keep the modeled return below the benchmark. [Damodaran, January 2026, Retail (Special Lines)](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) |
| C | 4.12% | Lower occupancy burden and a smaller fleet with 50.7% retail gross margin, 31.5% direct retail SG&A and 17.0% overhead. P10 growth 0.26%, capex 2.68% of sales. | None that earns a company-wide incremental return premium. | **9.34%** | — |
| D | 7.30% | Packaged gross margin of 40% with 13% direct commercial SG&A and 16.7% corporate overhead. P10 growth 1.96%, capex 3.54% of sales. | None that earns a company-wide incremental return premium. | **9.34%** | — |

## Sensitivities

Per-share values are floored. Discount cases use 8.34% and 10.34%, respectively, including \(R=r\) in C and D. The pre-fade case freezes the P5 consolidated EBIT margin and capex, D&A and noncash working-capital ratios from P6 onward. E has no going-concern ratios.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $56.12 | $42.10 | $48.15 | $49.85 |
| B | $58.95 | $42.98 | $49.78 | $47.15 |
| C | $13.09 | $10.95 | $11.91 | $8.39 |
| D | $17.61 | $12.69 | $14.84 | $5.48 |
| E | $0.00 | $0.00 | $0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workshop Core | 0.50 | $48.15 |
| B | Partner Expansion | 0.20 | $49.78 |
| C | Workshop Erosion | 0.25 | $11.91 |
| D | Wholesale Pivot | 0.03 | $14.84 |
| E | Financial Restructuring | 0.02 | $0.00 |
| **Total** | **Probability-weighted model value** | **1.00** | **$37.45** |