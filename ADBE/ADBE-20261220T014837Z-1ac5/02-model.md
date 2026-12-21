# 02 Model — Adobe Inc. (ADBE)

**Constants — December 19, 2026 · `r = 0.0498 + 0.0462 = 0.0960` · 385 million diluted common shares · $4.847bn excess assets · `L = 6.092 / 13.406 = 45.4423392511%` · `g = 3.50%` · USD billions except per-share amounts, shares and rates.** The Treasury input is the December 18 nominal 10-year par yield. The ERP is Damodaran’s December 1 U.S. implied premium using trailing-12-month adjusted payout. The calculation uses the unrounded debt fraction. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, Dec. 18 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_=&type=daily_treasury_yield_curve) · [Damodaran, Equity Risk Premiums, Dec. 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Forecast and valuation schedules

Period 1 ends December 19, 2027. It takes projected FY2027 revenue, subtracts the first 22 regular-rate days of Q1 FY2027, and adds the first 16 days of Q1 FY2028. The full $0.520bn estimated extra-week benefit sits inside period 1. The model uses annual paid-volume, realized-price and paid-usage estimates from period 2. Each outcome reaches 4.1%–5.4% growth by period 10, with no evidence that growth remains more than two percentage points above `g` after that. The forecasts run ten periods, with each cash flow at period end. [Adobe Q4 FY2026 release, Financial Targets](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) · [Adobe FY2025 Form 10-K, Note 1, fiscal calendar](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm)

| ID | FY2027 forecast | Q1 FY2027 forecast | Less pre-valuation stub | Plus early FY2028 stub | Period 1 revenue | Difference from Adobe’s FY2027 revenue outlook |
|---|---:|---:|---:|---:|---:|---|
| A | 27.958 | 7.323 | 1.645 | 1.268 | 27.58 | Within $27.90–28.10bn. The quarter is also within $7.30–7.35bn. |
| B | 28.574 | 7.475 | 1.682 | 1.346 | 28.24 | Faster paid creative adoption and enterprise usage. |
| C | 27.449 | 7.195 | 1.614 | 1.180 | 27.02 | Faster loss of creative seats and weaker realized creative pricing. |
| D | 27.620 | 7.240 | 1.625 | 1.197 | 27.19 | Weaker enterprise renewals, expansion and document attachment. |
| E | 27.843 | 7.294 | 1.638 | 1.196 | 27.40 | Slower paid conversion ahead of the modeled rights constraint in period 2. |

Adobe’s latest quarter was $6.866bn. A straight annualization is $27.464bn, close to A’s $27.438bn regular-calendar FY2027 forecast. The fiscal bridge captures the extra week and the change in sales mix between quarters. Opening cash and debt use the November 27 release. I assume zero net movement in those balances through December 19 because Adobe gave no updated cash, debt or repurchase totals for the stub. The $4.847bn equity addition is $4.726bn cash plus $1.221bn short-term investments less $1.100bn minimum operating cash. The minimum represents roughly four weeks of FY2026 cash operating costs. No material trapped balance could be quantified. Interest earned on the liquid portfolio is excluded from forecast income. [Adobe Q4 FY2026 release, Financial Targets and financial statements](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) · [Adobe FY2025 Form 10-K, income-tax note, foreign earnings](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm)

The schedules use **C / P / X / O** for Creativity, Productivity, CXO and other sales. **Costs** are direct costs / R&D / sales and marketing / G&A / SBC / temporary rights costs. Direct costs are built separately for each revenue group, then combined below. Income and expense figures are modeled estimates or their calculated results. SBC remains an expense throughout. Adobe reports a single segment, so cost allocation, realized prices and group-level working capital are modeled from historical cost, billing and usage evidence. [Adobe Q3 FY2026 Form 10-Q, Notes 2 and 15](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm)

**Investment** shows capex / D&A / change in working capital / other reinvestment. **Operating assets** shows net operating working capital / PP&E / acquired intangibles and commissions / other modeled growth assets. To reconcile these operating assets to invested capital, add $14.781bn fixed net operating assets and the net operating tax asset of $1.144bn, $1.114bn and $1.099bn in periods 1–3, then $1.089bn. The tax-asset release is included in the change in working capital. Opening invested capital is $13.406bn, funded by $6.092bn of debt and $7.314bn of operating equity. All 50 closing balance sheets reconcile at full precision. Displayed figures are rounded.

### A · Workflow Renewal — $412.59 per share

Creative growth resumes as renewal and tier mix improve. Productivity and CXO drive much of the increase. Additional compute and product-development costs drive the margin trough in period 3. Measured usage and lower selling costs per dollar of retained revenue support the subsequent recovery.

| P | Sales C/P/X/O | Revenue | Growth % | Costs | EBIT | Margin % | Interest / tax / net income |
|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 11.72/8.03/7.02/0.82 | 27.58 | 3.5 | 3.29/4.28/6.56/1.38/2.36/0.00 | 9.71 | 35.2 | 0.26/1.94/7.51 |
| 2 | 11.97/8.69/7.68/0.77 | 29.11 | 5.5 | 3.55/4.57/6.96/1.44/2.48/0.00 | 10.11 | 34.7 | 0.27/2.04/7.80 |
| 3 | 12.45/9.48/8.45/0.73 | 31.11 | 6.9 | 3.87/4.95/7.47/1.52/2.64/0.00 | 10.66 | 34.3 | 0.27/2.18/8.20 |
| 4 | 13.13/10.33/9.30/0.70 | 33.46 | 7.6 | 4.11/5.24/7.90/1.61/2.79/0.00 | 11.82 | 35.3 | 0.27/2.45/9.09 |
| 5 | 14.05/11.26/10.24/0.67 | 36.21 | 8.2 | 4.39/5.58/8.40/1.70/2.97/0.00 | 13.17 | 36.4 | 0.30/2.77/10.11 |
| 6 | 14.98/12.21/11.17/0.65 | 39.01 | 7.7 | 4.67/5.94/8.96/1.82/3.16/0.00 | 14.47 | 37.1 | 0.30/3.06/11.11 |
| 7 | 15.91/13.17/12.10/0.63 | 41.81 | 7.2 | 4.94/6.29/9.50/1.93/3.34/0.00 | 15.81 | 37.8 | 0.30/3.36/12.14 |
| 8 | 16.83/14.13/13.01/0.62 | 44.59 | 6.6 | 5.20/6.63/10.02/2.04/3.52/0.00 | 17.17 | 38.5 | 0.33/3.67/13.17 |
| 9 | 17.72/15.03/13.84/0.61 | 47.20 | 5.9 | 5.45/6.93/10.50/2.14/3.68/0.00 | 18.50 | 39.2 | 0.37/3.97/14.16 |
| 10 | 18.57/15.84/14.56/0.62 | 49.59 | 5.1 | 5.67/7.19/10.91/2.23/3.82/0.00 | 19.78 | 39.9 | 0.43/4.26/15.09 |

| P | Investment | Net investment | Net borrowing | Owner cash | PV | Operating assets | Invested capital | Debt / operating equity |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 0.26/0.74/-0.18/0.32 | -0.33 | -0.15 | 7.69 | 7.02 | -6.36/1.89/1.63/0.00 | 13.08 | 5.94/7.13 |
| 2 | 0.28/0.71/-0.33/0.35 | -0.41 | -0.18 | 8.02 | 6.68 | -6.66/1.93/1.51/0.00 | 12.67 | 5.76/6.91 |
| 3 | 0.31/0.69/-0.42/0.47 | -0.32 | -0.15 | 8.38 | 6.37 | -7.07/1.99/1.44/0.10 | 12.35 | 5.61/6.74 |
| 4 | 0.34/0.71/-0.55/0.63 | -0.28 | -0.13 | 9.24 | 6.41 | -7.60/2.08/1.41/0.31 | 12.06 | 5.48/6.58 |
| 5 | 0.38/0.74/-0.63/0.93 | -0.06 | -0.03 | 10.14 | 6.41 | -8.23/2.19/1.41/0.76 | 12.01 | 5.46/6.55 |
| 6 | 0.41/0.82/-0.65/1.42 | 0.35 | 0.16 | 10.92 | 6.30 | -8.88/2.32/1.44/1.61 | 12.36 | 5.61/6.74 |
| 7 | 0.43/0.96/-0.65/1.99 | 0.81 | 0.37 | 11.70 | 6.16 | -9.53/2.45/1.48/2.89 | 13.16 | 5.98/7.18 |
| 8 | 0.45/1.15/-0.64/2.67 | 1.33 | 0.60 | 12.45 | 5.98 | -10.17/2.59/1.54/4.66 | 14.50 | 6.59/7.91 |
| 9 | 0.48/1.41/-0.60/3.55 | 2.01 | 0.91 | 13.06 | 5.72 | -10.77/2.74/1.61/7.06 | 16.51 | 7.50/9.01 |
| 10 | 0.50/1.75/-0.55/4.64 | 2.84 | 1.29 | 13.54 | 5.41 | -11.32/2.88/1.68/10.24 | 19.35 | 8.79/10.56 |

### B · Agentic Expansion — $534.45 per share

Conversion of pilots and paid usage lift growth through period 5. Upfront model integration, inference and R&D take the margin to 31.3% in period 3. Paid utilization, routing and selling efficiencies then lift margin to 37.4%. B carries higher direct costs than A because more revenue comes from metered production.

| P | Sales C/P/X/O | Revenue | Growth % | Costs | EBIT | Margin % | Interest / tax / net income |
|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 12.07/8.20/7.15/0.83 | 28.24 | 6.0 | 3.56/4.49/6.69/1.41/2.43/0.00 | 9.66 | 34.2 | 0.26/1.93/7.47 |
| 2 | 13.03/9.02/8.06/0.79 | 30.90 | 9.4 | 4.24/5.08/7.29/1.52/2.64/0.00 | 10.12 | 32.7 | 0.27/2.04/7.80 |
| 3 | 14.38/10.06/9.26/0.75 | 34.44 | 11.5 | 5.13/5.86/8.09/1.67/2.93/0.00 | 10.76 | 31.3 | 0.27/2.20/8.29 |
| 4 | 16.11/11.28/10.72/0.73 | 38.83 | 12.7 | 5.82/6.48/8.97/1.83/3.24/0.00 | 12.48 | 32.1 | 0.27/2.59/9.61 |
| 5 | 18.33/12.72/12.52/0.70 | 44.28 | 14.0 | 6.68/7.26/10.05/2.04/3.63/0.00 | 14.61 | 33.0 | 0.29/3.08/11.24 |
| 6 | 20.69/14.25/14.46/0.69 | 50.09 | 13.1 | 7.37/8.08/11.30/2.28/4.08/0.00 | 16.98 | 33.9 | 0.29/3.61/13.09 |
| 7 | 23.16/15.85/16.52/0.68 | 56.21 | 12.2 | 8.07/8.90/12.60/2.54/4.54/0.00 | 19.56 | 34.8 | 0.29/4.18/15.08 |
| 8 | 25.71/17.52/18.65/0.68 | 62.56 | 11.3 | 8.75/9.73/13.94/2.80/5.02/0.00 | 22.31 | 35.7 | 0.31/4.80/17.21 |
| 9 | 27.82/18.91/20.35/0.69 | 67.77 | 8.3 | 9.24/10.36/15.01/3.01/5.39/0.00 | 24.77 | 36.5 | 0.35/5.35/19.08 |
| 10 | 29.32/19.93/21.45/0.71 | 71.41 | 5.4 | 9.47/10.71/15.71/3.14/5.64/0.00 | 26.73 | 37.4 | 0.40/5.79/20.54 |

| P | Investment | Net investment | Net borrowing | Owner cash | PV | Operating assets | Invested capital | Debt / operating equity |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 0.31/0.74/-0.23/0.33 | -0.32 | -0.15 | 7.65 | 6.98 | -6.41/1.93/1.64/0.00 | 13.08 | 5.95/7.14 |
| 2 | 0.39/0.72/-0.43/0.37 | -0.39 | -0.18 | 8.01 | 6.67 | -6.81/2.08/1.54/0.00 | 12.70 | 5.77/6.93 |
| 3 | 0.50/0.72/-0.57/0.49 | -0.30 | -0.13 | 8.45 | 6.42 | -7.37/2.31/1.49/0.08 | 12.40 | 5.64/6.77 |
| 4 | 0.58/0.76/-0.74/0.65 | -0.27 | -0.12 | 9.76 | 6.76 | -8.10/2.60/1.51/0.25 | 12.13 | 5.51/6.62 |
| 5 | 0.69/0.84/-0.90/0.96 | -0.08 | -0.04 | 11.29 | 7.14 | -8.99/2.95/1.57/0.64 | 12.05 | 5.47/6.57 |
| 6 | 0.75/0.96/-1.28/1.58 | 0.08 | 0.04 | 13.04 | 7.53 | -10.27/3.32/1.68/1.53 | 12.13 | 5.51/6.62 |
| 7 | 0.80/1.16/-1.36/2.28 | 0.56 | 0.26 | 14.78 | 7.78 | -11.63/3.70/1.82/2.93 | 12.69 | 5.77/6.92 |
| 8 | 0.86/1.44/-1.42/3.16 | 1.16 | 0.53 | 16.58 | 7.96 | -13.05/4.08/1.99/4.96 | 13.85 | 6.29/7.56 |
| 9 | 0.89/1.79/-1.19/4.09 | 2.00 | 0.91 | 17.99 | 7.88 | -14.24/4.45/2.16/7.61 | 15.84 | 7.20/8.64 |
| 10 | 0.89/2.22/-0.87/5.11 | 2.92 | 1.33 | 18.94 | 7.57 | -15.11/4.77/2.31/10.92 | 18.76 | 8.53/10.24 |

### C · Creative Substitution — $246.25 per share

Price and seat losses take Creativity from $11.89bn in FY2026 to $8.59bn in period 5. Lower creative sales initially leave selling and compute costs high relative to revenue. Adobe then limits costly free usage and concentrates on specialist paid work. Productivity and CXO offset the creative declines, while acquisition costs keep period-10 margin below the opening level.

| P | Sales C/P/X/O | Revenue | Growth % | Costs | EBIT | Margin % | Interest / tax / net income |
|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 11.24/7.99/6.99/0.80 | 27.02 | 1.4 | 3.36/4.24/6.56/1.38/2.34/0.00 | 9.13 | 33.8 | 0.26/1.82/7.06 |
| 2 | 10.24/8.57/7.56/0.73 | 27.10 | 0.3 | 3.69/4.48/7.00/1.53/2.43/0.00 | 7.96 | 29.4 | 0.29/1.59/6.08 |
| 3 | 9.49/9.24/8.21/0.67 | 27.61 | 1.9 | 4.05/4.80/7.57/1.71/2.57/0.00 | 6.92 | 25.0 | 0.31/1.39/5.21 |
| 4 | 8.95/9.96/8.89/0.62 | 28.42 | 2.9 | 4.12/4.86/7.66/1.72/2.61/0.00 | 7.45 | 26.2 | 0.34/1.51/5.60 |
| 5 | 8.59/10.74/9.58/0.57 | 29.49 | 3.8 | 4.23/4.95/7.81/1.74/2.68/0.00 | 8.06 | 27.3 | 0.39/1.65/6.03 |
| 6 | 8.40/11.51/10.29/0.54 | 30.74 | 4.3 | 4.34/5.10/8.05/1.78/2.77/0.00 | 8.70 | 28.3 | 0.39/1.80/6.52 |
| 7 | 8.37/12.27/11.00/0.51 | 32.16 | 4.6 | 4.47/5.26/8.33/1.82/2.86/0.00 | 9.41 | 29.3 | 0.40/1.95/7.05 |
| 8 | 8.48/13.01/11.72/0.49 | 33.70 | 4.8 | 4.62/5.44/8.63/1.87/2.97/0.00 | 10.18 | 30.2 | 0.43/2.13/7.63 |
| 9 | 8.68/13.71/12.39/0.48 | 35.26 | 4.6 | 4.77/5.61/8.92/1.91/3.07/0.00 | 10.97 | 31.1 | 0.48/2.30/8.20 |
| 10 | 8.94/14.37/13.01/0.48 | 36.81 | 4.4 | 4.92/5.78/9.20/1.95/3.17/0.00 | 11.79 | 32.0 | 0.54/2.48/8.78 |

| P | Investment | Net investment | Net borrowing | Owner cash | PV | Operating assets | Invested capital | Debt / operating equity |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 0.25/0.74/0.16/0.32 | -0.01 | -0.01 | 7.06 | 6.44 | -6.03/1.87/1.63/0.00 | 13.39 | 6.09/7.31 |
| 2 | 0.24/0.70/0.37/0.33 | 0.24 | 0.11 | 5.94 | 4.95 | -5.63/1.88/1.49/0.00 | 13.64 | 6.20/7.44 |
| 3 | 0.24/0.68/0.32/0.40 | 0.28 | 0.13 | 5.06 | 3.84 | -5.30/1.88/1.40/0.06 | 13.92 | 6.33/7.59 |
| 4 | 0.25/0.67/-0.05/0.52 | 0.05 | 0.02 | 5.57 | 3.86 | -5.34/1.89/1.34/0.22 | 13.97 | 6.35/7.62 |
| 5 | 0.27/0.68/-0.08/0.73 | 0.23 | 0.11 | 5.90 | 3.73 | -5.42/1.91/1.30/0.54 | 14.21 | 6.46/7.75 |
| 6 | 0.28/0.72/-0.30/1.14 | 0.40 | 0.18 | 6.30 | 3.63 | -5.72/1.95/1.29/1.21 | 14.61 | 6.64/7.97 |
| 7 | 0.30/0.81/-0.34/1.59 | 0.74 | 0.34 | 6.65 | 3.50 | -6.06/2.00/1.30/2.24 | 15.35 | 6.97/8.37 |
| 8 | 0.32/0.95/-0.37/2.15 | 1.15 | 0.52 | 7.00 | 3.36 | -6.43/2.07/1.32/3.67 | 16.50 | 7.50/9.00 |
| 9 | 0.35/1.15/-0.38/2.88 | 1.69 | 0.77 | 7.27 | 3.19 | -6.82/2.15/1.35/5.64 | 18.19 | 8.27/9.92 |
| 10 | 0.37/1.41/-0.39/3.81 | 2.38 | 1.08 | 7.48 | 2.99 | -7.21/2.24/1.39/8.28 | 20.57 | 9.35/11.22 |

### D · Suite Consolidation — $260.37 per share

CXO revenue contracts through period 7 as customers consolidate spend with another provider. The initial loss of expansion and renewal pricing leaves enterprise selling and implementation costs high against revenue. Adobe redirects spending to products it can profitably sell into competing platforms. Creative renewals and the smaller CXO footprint support recovery to a 33.1% margin.

| P | Sales C/P/X/O | Revenue | Growth % | Costs | EBIT | Margin % | Interest / tax / net income |
|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 11.73/7.89/6.75/0.82 | 27.19 | 2.1 | 3.32/4.21/6.58/1.39/2.35/0.00 | 9.33 | 34.3 | 0.26/1.86/7.21 |
| 2 | 12.06/8.14/6.48/0.76 | 27.44 | 0.9 | 3.73/4.32/7.00/1.50/2.42/0.00 | 8.48 | 30.9 | 0.29/1.70/6.49 |
| 3 | 12.57/8.43/6.24/0.71 | 27.96 | 1.9 | 4.15/4.47/7.49/1.62/2.52/0.00 | 7.71 | 27.6 | 0.31/1.55/5.84 |
| 4 | 13.25/8.74/6.02/0.67 | 28.68 | 2.6 | 4.13/4.55/7.57/1.64/2.57/0.00 | 8.23 | 28.7 | 0.33/1.68/6.22 |
| 5 | 14.11/9.06/5.81/0.64 | 29.62 | 3.3 | 4.13/4.65/7.70/1.66/2.64/0.00 | 8.84 | 29.8 | 0.37/1.82/6.65 |
| 6 | 14.99/9.41/5.70/0.62 | 30.72 | 3.7 | 4.13/4.78/7.99/1.70/2.72/0.00 | 9.41 | 30.6 | 0.38/1.95/7.08 |
| 7 | 15.87/9.80/5.68/0.60 | 31.96 | 4.0 | 4.16/4.93/8.31/1.74/2.81/0.00 | 10.01 | 31.3 | 0.39/2.09/7.54 |
| 8 | 16.76/10.24/5.75/0.60 | 33.35 | 4.3 | 4.23/5.10/8.67/1.79/2.91/0.00 | 10.66 | 32.0 | 0.41/2.24/8.02 |
| 9 | 17.63/10.66/5.87/0.60 | 34.76 | 4.2 | 4.30/5.26/9.04/1.84/3.01/0.00 | 11.32 | 32.6 | 0.45/2.38/8.49 |
| 10 | 18.45/11.09/6.03/0.60 | 36.18 | 4.1 | 4.38/5.43/9.41/1.88/3.11/0.00 | 11.98 | 33.1 | 0.50/2.52/8.95 |

| P | Investment | Net investment | Net borrowing | Owner cash | PV | Operating assets | Invested capital | Debt / operating equity |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 0.26/0.74/0.12/0.32 | -0.04 | -0.02 | 7.24 | 6.60 | -6.07/1.88/1.62/0.00 | 13.36 | 6.07/7.29 |
| 2 | 0.26/0.70/0.38/0.32 | 0.26 | 0.12 | 6.35 | 5.29 | -5.65/1.90/1.48/0.00 | 13.62 | 6.19/7.43 |
| 3 | 0.27/0.68/0.34/0.37 | 0.31 | 0.14 | 5.67 | 4.31 | -5.29/1.93/1.36/0.05 | 13.93 | 6.33/7.60 |
| 4 | 0.28/0.66/-0.02/0.47 | 0.06 | 0.03 | 6.19 | 4.29 | -5.31/1.96/1.27/0.20 | 13.99 | 6.36/7.63 |
| 5 | 0.29/0.67/-0.05/0.65 | 0.22 | 0.10 | 6.53 | 4.13 | -5.36/2.00/1.20/0.50 | 14.21 | 6.46/7.76 |
| 6 | 0.30/0.70/-0.25/1.01 | 0.36 | 0.17 | 6.88 | 3.97 | -5.61/2.05/1.16/1.11 | 14.58 | 6.63/7.95 |
| 7 | 0.32/0.77/-0.27/1.39 | 0.67 | 0.30 | 7.17 | 3.78 | -5.88/2.10/1.13/2.03 | 15.25 | 6.93/8.32 |
| 8 | 0.33/0.88/-0.30/1.86 | 1.01 | 0.46 | 7.47 | 3.59 | -6.18/2.16/1.11/3.29 | 16.26 | 7.39/8.87 |
| 9 | 0.35/1.04/-0.31/2.47 | 1.47 | 0.67 | 7.68 | 3.37 | -6.49/2.23/1.11/5.00 | 17.73 | 8.06/9.67 |
| 10 | 0.36/1.26/-0.31/3.25 | 2.04 | 0.93 | 7.84 | 3.13 | -6.80/2.31/1.12/7.27 | 19.77 | 8.98/10.79 |

### E · Rights Constraint — $301.89 per share

A binding restriction interrupts paid deployment in periods 2–3. Temporary remediation plus higher rights and compute costs drive the margin to 26.0% in period 3. Rights-cleared products recover most of the operating margin after the temporary costs end. The model retains a lasting unit-cost premium and slower sales than in A.

| P | Sales C/P/X/O | Revenue | Growth % | Costs | EBIT | Margin % | Interest / tax / net income |
|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 11.65/7.98/6.95/0.82 | 27.40 | 2.9 | 3.36/4.27/6.55/1.37/2.36/0.00 | 9.49 | 34.6 | 0.26/1.89/7.34 |
| 2 | 11.15/8.40/7.14/0.76 | 27.45 | 0.2 | 3.84/4.54/6.66/1.43/2.40/0.36 | 8.22 | 29.9 | 0.28/1.65/6.29 |
| 3 | 10.99/8.92/7.47/0.71 | 28.09 | 2.4 | 4.40/4.92/6.91/1.52/2.50/0.55 | 7.30 | 26.0 | 0.30/1.47/5.52 |
| 4 | 11.17/9.51/7.91/0.67 | 29.26 | 4.2 | 4.41/4.96/7.13/1.54/2.55/0.25 | 8.44 | 28.8 | 0.33/1.72/6.39 |
| 5 | 11.67/10.20/8.48/0.64 | 30.99 | 5.9 | 4.48/5.08/7.47/1.58/2.63/0.12 | 9.62 | 31.1 | 0.36/1.99/7.27 |
| 6 | 12.22/10.92/9.10/0.61 | 32.85 | 6.0 | 4.63/5.35/7.86/1.66/2.77/0.00 | 10.60 | 32.3 | 0.36/2.21/8.02 |
| 7 | 12.83/11.67/9.76/0.60 | 34.85 | 6.1 | 4.79/5.63/8.27/1.74/2.91/0.00 | 11.52 | 33.1 | 0.37/2.42/8.73 |
| 8 | 13.49/12.45/10.49/0.58 | 37.01 | 6.2 | 4.96/5.94/8.72/1.82/3.06/0.00 | 12.52 | 33.8 | 0.39/2.64/9.48 |
| 9 | 14.14/13.19/11.14/0.58 | 39.05 | 5.5 | 5.11/6.22/9.13/1.90/3.19/0.00 | 13.51 | 34.6 | 0.44/2.86/10.21 |
| 10 | 14.76/13.87/11.71/0.59 | 40.94 | 4.8 | 5.22/6.47/9.50/1.96/3.32/0.00 | 14.47 | 35.3 | 0.50/3.07/10.90 |

| P | Investment | Net investment | Net borrowing | Owner cash | PV | Operating assets | Invested capital | Debt / operating equity |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 0.27/0.74/-0.03/0.32 | -0.18 | -0.08 | 7.44 | 6.79 | -6.22/1.89/1.63/0.00 | 13.22 | 6.01/7.21 |
| 2 | 0.29/0.71/0.26/0.33 | 0.17 | 0.08 | 6.20 | 5.16 | -5.93/1.94/1.49/0.00 | 13.39 | 6.08/7.31 |
| 3 | 0.32/0.69/0.15/0.39 | 0.17 | 0.08 | 5.43 | 4.13 | -5.77/2.01/1.39/0.05 | 13.56 | 6.16/7.40 |
| 4 | 0.33/0.68/-0.31/0.52 | -0.15 | -0.07 | 6.47 | 4.48 | -6.07/2.08/1.32/0.22 | 13.41 | 6.10/7.32 |
| 5 | 0.34/0.70/-0.43/0.77 | -0.02 | -0.01 | 7.28 | 4.60 | -6.50/2.15/1.29/0.58 | 13.40 | 6.09/7.31 |
| 6 | 0.36/0.75/-0.46/1.16 | 0.30 | 0.14 | 7.86 | 4.53 | -6.96/2.24/1.28/1.27 | 13.70 | 6.22/7.47 |
| 7 | 0.37/0.85/-0.50/1.63 | 0.65 | 0.30 | 8.37 | 4.41 | -7.46/2.32/1.29/2.33 | 14.35 | 6.52/7.83 |
| 8 | 0.39/1.00/-0.54/2.22 | 1.07 | 0.48 | 8.90 | 4.28 | -8.00/2.42/1.32/3.81 | 15.41 | 7.00/8.41 |
| 9 | 0.41/1.21/-0.52/2.95 | 1.63 | 0.74 | 9.32 | 4.08 | -8.52/2.52/1.36/5.82 | 17.04 | 7.74/9.30 |
| 10 | 0.42/1.48/-0.49/3.87 | 2.32 | 1.06 | 9.63 | 3.85 | -9.02/2.62/1.41/8.49 | 19.37 | 8.80/10.57 |

### F · Forced Restructuring — $0.00 per share

A severe operating loss combined with enforceable claims on contracted spending exhausts liquidity in period 5 despite suspended repurchases and spending cuts. Sale proceeds reflect viable product lines, with allowances for transfer costs, claim settlements and a creditor-led timetable. Avid’s orderly $1.4bn sale on $81.6m in prior-year adjusted EBITDA is a sector reference. Adobe’s assumed distressed multiple is materially lower. The claims and EBITDA amounts are conditional judgments. Common receives the residual after creditor and process costs. [Avid sale announcement, transaction terms](https://www.sec.gov/Archives/edgar/data/896841/000138713123009509/ex99-1.htm) · [Avid FY2022 results, adjusted EBITDA reconciliation](https://www.sec.gov/Archives/edgar/data/896841/000089684123000017/a03-01x2023exhibit991.htm) · [Adobe FY2025 Form 10-K, Note 16, purchase obligations](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [11 U.S.C. §1129(b), confirmation and priority](https://www.govinfo.gov/content/pkg/USCODE-2024-title11/html/USCODE-2024-title11-chap11-subchapII-sec1129.htm)

| Period-5 recovery bridge | $bn unless stated |
|---|---:|
| Viable operations, $1.40bn EBITDA × 6.0 | 8.40 |
| Transferable cash at the event | 0.50 |
| Existing notes at par | (6.15) |
| Allowed contract and other claims | (4.70) |
| Process costs | (0.65) |
| **Unfloored equity at the event** | **(2.60)** |
| **Unfloored present value per share** | **$(4.27)** |
| **Floored present value per share** | **$0.00** |

### Period-5 and period-10 size checks

Research market sizes are unchanged. The differences below arise from taking the paid-volume, price and usage assumptions through the schedules. Each result stays within 7% of the corresponding research size.

| ID | P5 model / research | P10 model / research | Main source of difference |
|---|---:|---:|---|
| A | 36.21 / 37 | 49.59 / 51 | More gradual creative repricing and conversion. |
| B | 44.28 / 45 | 71.41 / 73 | Moderated paid usage growth as penetration increases. |
| C | 29.49 / 29 | 36.81 / 36 | Somewhat stronger paid document and CXO adoption. |
| D | 29.62 / 31 | 36.18 / 38 | Enterprise renewal price and attachment stay under pressure longer. |
| E | 30.99 / 33 | 40.94 / 44 | Slower conversion and usage during the replacement of restricted models. |

### Terminal and equity bridge

The terminal year grows the last-period revenue base by 3.50% at the last-period operating margin. Capex, D&A and recurring working-capital balances follow the last-period ratios. Other reinvestment supplies the difference between those components and the prescribed `(g / R) × NOPAT`. Terminal debt funding is `L × net investment`, with interest on opening debt. The terminal value divides terminal owner cash by `0.0960 − 0.0350`. Each equity value adds the two present values and the $4.847bn excess asset balance.

| ID | P11 revenue | EBIT | NOPAT | Interest | Net income | Capex / D&A / ΔWC / other | Net investment | Net borrowing | Owner cash | Terminal value | PV of P1–10 | PV of terminal | Equity PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 51.329 | 20.468 | 15.965 | 0.506 | 15.571 | 0.513/1.807/-0.396/4.631 | 2.941 | 1.336 | 13.966 | 228.956 | 62.453 | 91.547 | 158.848 |
| B | 73.913 | 27.669 | 21.582 | 0.477 | 21.209 | 0.924/2.299/-0.529/4.925 | 3.021 | 1.373 | 19.561 | 320.667 | 72.699 | 128.218 | 205.764 |
| C | 38.097 | 12.203 | 9.519 | 0.608 | 9.045 | 0.381/1.457/-0.252/3.796 | 2.468 | 1.121 | 7.698 | 126.200 | 39.499 | 50.461 | 94.807 |
| D | 37.449 | 12.397 | 9.670 | 0.562 | 9.232 | 0.374/1.304/-0.238/3.283 | 2.115 | 0.961 | 8.078 | 132.422 | 42.448 | 52.949 | 100.243 |
| E | 42.369 | 14.972 | 11.678 | 0.563 | 11.239 | 0.436/1.532/-0.316/3.816 | 2.404 | 1.093 | 9.927 | 162.743 | 46.310 | 65.072 | 116.229 |

## Assumptions

**Sources retrieved December 19, 2026.** Filed and vendor figures are labeled as reported where relevant. Scenario rates are judgments. Derived results use the inputs shown here and in the annual schedules.

| Assumption and outcomes | Number used | Evidence |
|---|---|---|
| Opening diluted count | 385m held constant. The estimate uses 413m FY2025 closing basic shares, a rounded 7% FY2026 reduction, and 1m of Q4 incremental dilution. | The exact December count is unavailable. Adobe reported Q4 basic and diluted weighted averages of 387m and 388m. [Adobe FY2025 Form 10-K, balance sheet](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe FY2026 results, income statement](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) · [Adobe Q4 FY2026 call, p. 9](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/adbe-q4fy26-transcript.pdf) |
| Operating classification and funding, A–E | Opening gross book debt $6.092bn. Existing maturities refinance. New funding equals `L × net investment`; negative amounts repay debt. Existing note interest starts at $260m ÷ $6.092bn. Replacement rates A–E are 5.75%, 5.60%, 6.50%, 6.25%, 6.40%. | Revolver and notes are financing. Operating leases, deferred revenue, payroll and its deferred compensation, taxes and supplier commitments remain operating. The model includes no separately disclosed material pension deficit or finance-lease financing. Interest uses opening debt, with refinanced amounts taking the new rate from the following opening balance. [Adobe FY2026 results, balance sheet and income statement](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) · [Adobe Q3 FY2026 Form 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) |
| Revenue build and Semrush, A–E | Separate estimates for paid volume, realized price and incremental paid use. Common FY2027 acquisition-comparison addition of $0.160bn to CXO. | Adobe publishes subscription groups and enterprise retention, with incomplete seat counts, churn and credit redemption. The partial-year Semrush estimate uses its Apr. 28 close and $443.6m reported calendar 2025 sales as anchors. [Adobe Q3 FY2026 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Semrush FY2025 Form 10-K, geographic revenue table](https://www.sec.gov/Archives/edgar/data/1831840/000162828026013259/semr-20251231.htm) |
| A commercial path | FY2027 52-week growth for C/P/organic X/O is −1.8% / +6.5% / +6.5% / −6%. Later group growth reaches roughly 7% / 9% / 10% at period 5 for the three subscription groups. | Weaker individual conversion and more scrutinized enterprise renewals support a slow start. Acrobat’s $4.99 launched AI add-on and AEP contracts metered on profile and data entitlements provide ways to grow realized revenue. [Adobe Q4 FY2026 call, pp. 7–10](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/adbe-q4fy26-transcript.pdf) · [Adobe Acrobat AI release, Availability](https://www.adobe.com/content/dam/cc/in/about-adobe/newsroom/pdfs/2025/Press%20Release-%20Adobe%20Acrobat%20AI%20Assistant%20Introduces%20New%20Generative%20AI%20Features%20to%20Make%20Understanding%20Contracts%20Easier%20for%20Everyone.pdf#page=3) · [Adobe Experience Platform, license entitlement definitions](https://experienceleague.adobe.com/en/docs/experience-platform/landing/license/data-management-best-practices) |
| B commercial path | FY2027 52-week growth +0.9% / +8.7% / +8.4% / −5%. Paid usage alone contributes 4.9, 3.9 and 5.2 percentage points to the three group growth rates in period 5. | Adobe reported more than $450m in FY2026 AI-first revenue. Disney reports a deployed custom-model workflow. Firefly Standard launched at $9.99 for 2,000 monthly credits and up to twenty five-second video generations. Monthly reset terms limit rollover, while Adobe’s realized usage costs and partner shares are private. [Adobe FY2026 release, AI-first results](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) · [Disney, Imagineering and Adobe](https://thewaltdisneycompany.com/news/tech-companies-collaborate-storytelling-innovation/) · [Adobe Firefly launch, Pricing](https://news.adobe.com/news/2025/02/firefly-web-app-commercially-safe) · [Adobe Generative AI Terms, §§5–7](https://www.adobe.com/cc-shared/assets/pdf/legal/servicetou/adobe-generative-ai-product-specific-terms-en-us-20260423.pdf) |
| C commercial path | FY2027 52-week growth −5.4% / +6.0% / +6.1% / −8%. In P2 Creativity loses 7.5 points to paid volume and 1.6 to price/mix, with 0.1 from paid usage. | Canva offers free core Affinity and Figma lists a $16 monthly Professional Full seat with annual billing. Figma’s nine-month FY2026 revenue grew 46%. Complex paid Adobe work retains a viable niche, supporting a later 3.1% Creative growth rate. [Canva ProSuite product description](https://www.canva.com/business/pro-suite/) · [Figma pricing, Professional](https://www.figma.com/pricing/) · [Figma Q3 2026 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm) |
| D commercial path | FY2027 52-week growth −1.75% / +4.9% / +3.0% / −6%. P2 CXO loses 2.6 points to volume and 1.6 to price/mix, with 0.35 from paid usage. | Salesforce offers metered actions and shared credits across its data and agent products. Adobe has already reported greater renewal scrutiny. A continuing components business and positive creative volumes limit the loss. [Salesforce Agentforce Flex Credits rate card, Nov. 30](https://www.salesforce.com/en-us/wp-content/uploads/sites/4/assets/pdf/agentforce/Flex-Credits-Rate-Card-11.30.26.pdf#page=1) · [Adobe Q4 FY2026 call, pp. 7–10](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/adbe-q4fy26-transcript.pdf) |
| E commercial path and rights charges | FY2027 52-week growth −2.05% / +6.05% / +5.7% / −6%. Temporary charges $0.36bn / $0.55bn / $0.25bn / $0.12bn in periods 2–5. Higher ongoing rights costs sit in direct cost. | The court record establishes the mechanism, with no reliable basis for an award estimate. The charges represent modeled switching, retraining and customer remediation. Adobe’s terms restrict indemnity to eligible outputs and permit it to withdraw partner models. [N.D. Cal., *Tanzer* order, pp. 2–6](https://docs.justia.com/cases/federal/district-courts/california/candce/3%3A2026cv04712/470369/41) · [Adobe Generative AI Terms, §§7–8](https://www.adobe.com/cc-shared/assets/pdf/legal/servicetou/adobe-generative-ai-product-specific-terms-en-us-20260423.pdf) |
| Direct costs and operating leverage, A–E | P1 direct costs excluding SBC are 11.9%–12.6% of revenue. P10 R&D excluding SBC is 14.5%, 15.0%, 15.7%, 15.0%, 15.8% in A–E. P10 sales and marketing excluding SBC is 22.0%, 22.0%, 25.0%, 26.0%, 23.2%. | Former Digital Media and Digital Experience gross margins were 95% and 72% in FY2025, useful starting points with different segment boundaries. FY2026 reported cost of revenue was $2.955bn and cash-flow SBC $2.102bn. Adobe’s 45% FY2027 non-GAAP margin target excludes costs the model retains. Google’s Veo rate card illustrates variable supplier pricing, and Figma’s nine-month cost of revenue grew 57% as it expanded AI. Autodesk’s and Intuit’s FY2026 GAAP operating margins were 21.9% and 27.4% derived. That comparison checks the downside cases while allowing for Adobe’s different cost and product mix. [Adobe FY2025 Form 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe FY2026 results, statements and reconciliation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) · [Google Cloud, Veo pricing](https://cloud.google.com/model-garden/pricing) · [Figma Q3 2026 10-Q, Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm) · [Autodesk FY2026 Form 10-K, GAAP results](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm) · [Intuit FY2026 Form 10-K, income statement](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm) |
| Operating working capital, A–E | P10 deferred-revenue multipliers of 98%, 93%, 89%, 86%, 96% of the mix-adjusted baseline. Receivable multipliers 104%, 109%, 108%, 110%, 105%. Commission outlays approximately 1.15% of weighted revenue. | CXO carries heavier receivable, advance-billing and sales-commission weights. Shorter terms and more usage reduce advance funding, most visibly in D. Capitalized contract costs increased from $0.721bn at FY2025 year-end to $0.815bn in August 2026. [Adobe Q3 FY2026 Form 10-Q, Note 2, contract balances](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Adobe Q4 FY2026 call, pp. 8–10](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/adbe-q4fy26-transcript.pdf) |
| Capex, amortization and other reinvestment, A–E | P10 tangible capex is 1.00%, 1.25%, 1.00%, 1.00%, 1.03% of revenue. Opening net-book amortization rates are 12.8% for PP&E, 21% for acquired intangibles and 35% for commissions. The modeled growth assets amortize at 12%. | Other investment includes new commissions and a staged allowance for longer-lived technology rights, integration and workflow assets. It brings P10 net investment toward the continuing return assumption. The allowance is a material judgment. Adobe spent $1.856bn on net acquisitions in FY2026, a year with two meaningful deals. The model treats recurring hosting as operating expense and avoids counting the $6.821bn FY2025 supplier commitments again as capital. [Adobe FY2025 Form 10-K, PP&E, contract costs and Note 16](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe Q3 FY2026 Form 10-Q, cash flows and Note 3](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [Adobe FY2026 results, Q4 cash flows](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) |
| Tax, A–E | 20.5% of pretax income in P1, 21.5% in P5, and 22.0% in P10 and the terminal year. Cash tax benefits of $45m / $30m / $15m / $10m in periods 1–4 from release of the operating tax asset. | Federal statutory rate is 21%. FY2026 book effective tax was 22.36% derived. FY2024 and FY2025 cash tax divided by pretax income was 24.92% and 25.41%, respectively, including timing. FY2025 disclosures included $146m federal and $412m state credits, $410m state NOLs, $1.13bn capital-loss carryforwards and an $806m valuation allowance. The model assumes limited ordinary credit use and gives no separate value to capital losses. [Adobe FY2025 Form 10-K, income-tax note and cash-flow disclosures](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe FY2026 results, income statement and FY2027 tax target](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) |
| Long-run growth, A–E | 3.50% nominal. | The December FOMC median longer-run projections were 2.2% real growth and 2.0% PCE inflation. Adobe’s mature market penetration and pricing pressure support a lower nominal rate. [Federal Reserve, December 9, 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm) |
| Distress, F | P5 sale at 6.0× $1.40bn impaired EBITDA, plus $0.50bn cash, with $11.50bn total claims and costs. | This conditional workout assumes supplier and other obligations crystallize while assets lose earning power. The multiple reflects a forced sale of a smaller viable business. The lower and higher discount rates leave the residual floored at zero. [Avid sale and FY2022 EBITDA](https://www.sec.gov/Archives/edgar/data/896841/000138713123009509/ex99-1.htm) · [Avid FY2022 earnings reconciliation](https://www.sec.gov/Archives/edgar/data/896841/000089684123000017/a03-01x2023exhibit991.htm) · [Adobe Q3 FY2026 Form 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) |

## Persistence

Adobe’s historical book ROIC was 61.6% in FY2025 and 62.2% in FY2026. The persistence assumptions apply to **new** capital. For comparison, Intuit’s FY2026 book ROIC is about 22.0% derived from $4.465bn of NOPAT and $20.296bn of average equity plus debt less cash and short-term investments. Damodaran’s January 2026 U.S. system and application software industry figure was 50.17% on its own methodology. These are benchmarks for the range, with lower incremental returns where fewer Adobe workflows retain pricing and renewal protection. [Adobe FY2025 Form 10-K, statements](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) · [Adobe FY2026 results, statements](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) · [Intuit FY2026 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm) · [Damodaran, January 2026 U.S. Margin/ROIC by Sector](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html)

| ID | Last period and operating margin | What the margin rests on | Moat beyond period 10 | `R` / `r` | Terminal NOPAT reinvested | Benchmark for `R` |
|---|---|---|---|---:|---:|---|
| A | 10 · 39.9% | Routine paid use, reusable professional workflows and lower selling costs per dollar of revenue. | M1 editable files and production workflows, and M2 customer-specific CXO implementations. | 19.0% / 9.60% | 18.4% | Below Intuit’s 22.0% book return to allow for exposed consumer workflows and ongoing model costs. |
| B | 10 · 37.4% | Paid enterprise throughput and model routing outweigh heavier inference and integration costs. | M1 and M2, reinforced by paid production workflows. | 25.0% / 9.60% | 14.0% | Above Intuit’s book return for sustained multi-product paid adoption, well below Adobe’s and the sector’s observed average returns. |
| C | 10 · 32.0% | Smaller specialist creative footprint, continued customer-acquisition costs, and functioning Productivity and CXO businesses. | M2. CXO is $13.01bn of period-10 revenue, enough for the protected installed accounts to matter to the consolidated return. | 13.5% / 9.60% | 25.9% | Intuit’s 22.0% discounted for loss of M1 and less protected creative revenue. |
| D | 10 · 33.1% | Creative renewals and profitable components offset persistent enterprise concessions and integration costs. | M1. Creativity is $18.45bn of period-10 revenue. | 16.0% / 9.60% | 21.9% | Below Intuit’s 22.0% for the loss of M2, with a larger surviving protected business than in C. |
| E | 10 · 35.3% | Temporary remediation ends. Rights clearance and product-development costs remain higher than in A. | M1 and M2 for incumbent workflows. | 17.0% / 9.60% | 20.6% | Below Intuit’s 22.0% and A’s return to account for permanent rights costs and narrower paid usage. |

## Sensitivities

Dollar values per common share. The lower and higher discount rates are 8.60% and 10.60%. The borrowing sensitivity rolls existing debt and allows modeled repayments while suppressing positive net borrowing. The peak sensitivity carries forward the first peak year’s margin, capex, D&A and operating working-capital ratios. The separate growth investment allowance follows the base path during the explicit forecast. The peak occurs in period 1 for C and D and period 10 for A, B and E.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
| A | $494.66 | $353.78 | $388.70 | $412.59 |
| B | $648.13 | $453.28 | $510.01 | $534.45 |
| C | $291.76 | $213.58 | $226.25 | $273.42 |
| D | $308.25 | $225.97 | $243.06 | $281.10 |
| E | $360.29 | $260.04 | $282.51 | $301.89 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Renewal | 0.45 | $412.59 |
| B | Agentic Expansion | 0.20 | $534.45 |
| C | Creative Substitution | 0.20 | $246.25 |
| D | Suite Consolidation | 0.10 | $260.37 |
| E | Rights Constraint | 0.04 | $301.89 |
| F | Forced Restructuring | 0.01 | $0.00 |
|  | **Probability-weighted model value** | **1.00** | **$379.92** |

The terminal value contributes roughly 53%–62% of modeled equity value across the going concerns. The main estimates to challenge are paid AI conversion after partner and inference costs, the margin Adobe can retain after customer migration, and the long-lived investment required to sustain growth. The model retains the research probabilities. The workings contain the [rerunnable DCF](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261220T014837Z-1ac5/workings/02-model-dcf.ps1) and the [account-level forecast schedules](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261220T014837Z-1ac5/workings/02-model-schedules.csv).