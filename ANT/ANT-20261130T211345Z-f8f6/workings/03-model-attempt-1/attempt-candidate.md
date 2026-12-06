**Anthropic, PBC (Nasdaq: ANT) | Valuation date November 30, 2026 | \(r=0.0493+0.0441=0.0934\) exactly | 17.437746913 billion diluted Class A-equivalent shares | $232.431586 billion estimated excess assets in the going concerns | \(L=1.674/12.393=0.13507625272331154684\ldots\) | USD billions except per-share amounts and percentages.** [U.S. Treasury, November 30 nominal par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, November 1 implied U.S. ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## 2. Outcome schedules and values

Periods end November 30 of 2027 through 2036. Period 1 includes December 2026 and January–November 2027. The forecasts are judgments. The schedules and valuations are derived and rounded for display. **Owner CF** is net income to common plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. SBC is already included in operating expenses. **Other** in the cash-flow schedules is other reinvestment. **PV** discounts the period-end owner cash flow. All sources were retrieved November 30, 2026.

The operating balance sheets show net working capital inclusive of operating cash, equipment inclusive of the pooled capital advances, and other operating assets. Gross operating lease assets are the displayed operating lease liability plus $0.029 billion. Consequently, net operating capital is working capital + equipment + other assets + $0.029 billion, and equals financing debt + common operating equity. The November opening amounts are **$8.399bn working capital, $10.176bn equipment and capital advances, $0.789bn other assets, $0.029bn net operating lease assets, $2.674bn debt and $16.719bn common operating equity**. The script checks the unrounded balance, cash-flow identity and borrowing rule in all 40 base periods. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261130T211345Z-f8f6/workings/03-model-dcf.ps1)

### A — Workflow Platform

**$94.27 per share**, with unfloored equity of **$1,643.87bn**. Periods 1–4 require owner funding as Anthropic commissions equipment and brings customers onto it. Owner cash flow turns positive in period 5. Enterprise retention and direct application adoption sustain a premium on valuable work as inference efficiency improves. The peak cumulative owner funding requirement is **$111.55bn** before discounting.

| Period | Usage | Subscription | Revenue | Growth % | EBIT margin % | EBIT | SBC | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 98.61 | 24.74 | 123.35 | — | −4.00 | −4.93 | 9.25 | 0.18 | 0.19 | −5.30 | 3.08 | 27.14 | 0.24 | 0.74 | 3.38 | −26.94 | −24.64 |
| 2 | 173.55 | 41.57 | 215.12 | 74.40 | 2.00 | 4.30 | 15.06 | 0.40 | 0.32 | 3.58 | 9.68 | 50.55 | 7.50 | 1.18 | 6.69 | −39.28 | −32.86 |
| 3 | 265.67 | 62.68 | 328.35 | 52.64 | 10.00 | 32.84 | 21.34 | 0.84 | 5.99 | 26.00 | 19.04 | 75.52 | 10.13 | 1.64 | 9.22 | −33.03 | −25.27 |
| 4 | 365.82 | 88.66 | 454.49 | 38.41 | 15.50 | 70.45 | 27.27 | 1.45 | 15.76 | 53.23 | 29.54 | 93.17 | 10.09 | 2.05 | 10.23 | −12.30 | −8.60 |
| 5 | 459.40 | 116.89 | 576.29 | 26.80 | 19.50 | 112.38 | 31.70 | 2.13 | 26.01 | 84.24 | 40.34 | 103.73 | 9.74 | 2.31 | 10.19 | 18.99 | 12.15 |
| 6 | 545.22 | 146.89 | 692.10 | 20.10 | 22.50 | 155.72 | 34.61 | 2.80 | 36.65 | 116.27 | 49.83 | 110.74 | 5.80 | 2.42 | 9.34 | 56.48 | 33.05 |
| 7 | 613.53 | 172.30 | 785.83 | 13.54 | 25.50 | 200.39 | 39.29 | 3.41 | 47.27 | 149.70 | 57.37 | 117.87 | 3.10 | 2.36 | 8.91 | 92.64 | 49.59 |
| 8 | 670.29 | 191.42 | 861.71 | 9.66 | 27.50 | 236.97 | 43.09 | 4.00 | 55.91 | 177.06 | 62.90 | 120.64 | 1.00 | 2.15 | 8.23 | 124.39 | 60.89 |
| 9 | 700.45 | 204.94 | 905.39 | 5.07 | 29.00 | 262.56 | 43.46 | 4.55 | 61.92 | 196.09 | 66.09 | 115.89 | −1.69 | 1.81 | 6.74 | 152.92 | 68.46 |
| 10 | 726.23 | 213.13 | 939.36 | 3.75 | 29.50 | 277.11 | 45.09 | 4.99 | 65.31 | 206.81 | 68.57 | 110.86 | 2.04 | 1.88 | 6.24 | 166.85 | 68.32 |

| Period | Operating cash within WC | Net WC | Equipment and advances | Other operating assets | Operating lease liability | Debt | Common operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.93 | 8.63 | 34.23 | 1.53 | 9.87 | 6.05 | 38.37 |
| 2 | 8.60 | 16.13 | 75.10 | 2.71 | 17.21 | 12.75 | 81.23 |
| 3 | 13.13 | 26.27 | 131.58 | 4.35 | 26.27 | 21.97 | 140.26 |
| 4 | 18.18 | 36.36 | 195.21 | 6.40 | 36.36 | 32.20 | 205.79 |
| 5 | 23.05 | 46.10 | 258.60 | 8.70 | 46.10 | 42.39 | 271.04 |
| 6 | 27.68 | 51.91 | 319.50 | 11.13 | 55.37 | 51.73 | 330.84 |
| 7 | 31.43 | 55.01 | 380.01 | 13.48 | 62.87 | 60.64 | 387.89 |
| 8 | 34.47 | 56.01 | 437.75 | 15.64 | 68.94 | 68.87 | 440.56 |
| 9 | 36.22 | 54.32 | 487.54 | 17.45 | 72.43 | 75.61 | 483.74 |
| 10 | 37.57 | 56.36 | 529.83 | 19.33 | 75.15 | 81.85 | 523.70 |

### B — Competitive Inference

**$22.31 per share**, with unfloored equity of **$389.06bn**. Usage grows, but substitution and channel bargaining transfer much of the efficiency gain to buyers. Operating profit starts in period 3 and owner cash flow turns positive in period 6. Peak cumulative owner funding is **$131.71bn**.

| Period | Usage | Subscription | Revenue | Growth % | EBIT margin % | EBIT | SBC | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 92.11 | 21.79 | 113.90 | — | −6.00 | −6.83 | 8.54 | 0.19 | 0.17 | −7.19 | 2.85 | 25.06 | 0.71 | 0.57 | 3.17 | −27.51 | −25.16 |
| 2 | 145.26 | 30.50 | 175.76 | 54.31 | −2.00 | −3.52 | 12.30 | 0.41 | 0.26 | −4.19 | 7.91 | 40.43 | 6.71 | 0.79 | 5.40 | −38.80 | −32.45 |
| 3 | 192.62 | 39.26 | 231.87 | 31.92 | 2.50 | 5.80 | 15.07 | 0.79 | 0.35 | 4.66 | 13.22 | 49.85 | 7.37 | 0.93 | 6.07 | −34.20 | −26.16 |
| 4 | 237.96 | 48.58 | 286.54 | 23.58 | 6.00 | 17.19 | 17.19 | 1.21 | 1.11 | 14.87 | 18.05 | 54.44 | 5.47 | 1.00 | 5.79 | −22.20 | −15.53 |
| 5 | 276.41 | 57.23 | 333.65 | 16.44 | 8.50 | 28.36 | 19.02 | 1.62 | 5.70 | 21.04 | 22.69 | 55.05 | 1.37 | 1.00 | 4.69 | −9.00 | −5.76 |
| 6 | 309.97 | 65.24 | 375.21 | 12.46 | 11.00 | 41.27 | 20.64 | 1.95 | 8.99 | 30.34 | 26.26 | 52.53 | 1.87 | 0.94 | 3.93 | 5.20 | 3.04 |
| 7 | 335.67 | 71.77 | 407.44 | 8.59 | 12.00 | 48.89 | 22.41 | 2.22 | 11.15 | 35.52 | 28.52 | 51.74 | 0.70 | 0.81 | 3.34 | 14.12 | 7.56 |
| 8 | 355.14 | 76.79 | 431.93 | 6.01 | 13.00 | 56.15 | 23.76 | 2.46 | 12.89 | 40.81 | 30.23 | 49.67 | −0.20 | 0.86 | 2.72 | 23.42 | 11.47 |
| 9 | 370.55 | 80.63 | 451.18 | 4.46 | 13.00 | 58.65 | 24.81 | 2.65 | 13.44 | 42.57 | 31.58 | 48.28 | −0.81 | 0.90 | 2.27 | 28.05 | 12.56 |
| 10 | 380.18 | 83.05 | 463.23 | 2.67 | 13.50 | 62.54 | 25.48 | 2.80 | 14.34 | 45.40 | 32.43 | 45.82 | 0.84 | 0.93 | 2.05 | 32.28 | 13.22 |

| Period | Operating cash within WC | Net WC | Equipment and advances | Other operating assets | Operating lease liability | Debt | Common operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.56 | 9.11 | 32.39 | 1.36 | 9.11 | 5.85 | 37.04 |
| 2 | 7.03 | 15.82 | 64.90 | 2.15 | 14.06 | 11.25 | 71.65 |
| 3 | 9.27 | 23.19 | 101.54 | 3.08 | 18.55 | 17.32 | 110.51 |
| 4 | 11.46 | 28.65 | 137.93 | 4.08 | 22.92 | 23.11 | 147.58 |
| 5 | 13.35 | 30.03 | 170.29 | 5.08 | 26.69 | 27.80 | 177.63 |
| 6 | 15.01 | 31.89 | 196.56 | 6.02 | 30.02 | 31.73 | 202.77 |
| 7 | 16.30 | 32.59 | 219.78 | 6.83 | 32.59 | 35.07 | 224.17 |
| 8 | 17.28 | 32.39 | 239.22 | 7.70 | 34.55 | 37.79 | 241.55 |
| 9 | 18.05 | 31.58 | 255.91 | 8.60 | 36.09 | 40.05 | 256.07 |
| 10 | 18.53 | 32.43 | 269.31 | 9.53 | 37.06 | 42.10 | 269.19 |

### C — Restricted Frontier

**$13.20 per share**, with unfloored equity of **$230.11bn**. Restrictions delay usage of expensive capacity, and a narrower release program ultimately reduces the build-out. Compliance and assurance continue to weigh on margin. Peak cumulative owner funding is **$150.05bn**, the highest of the solvent paths.

| Period | Usage | Subscription | Revenue | Growth % | EBIT margin % | EBIT | SBC | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 79.07 | 24.68 | 103.75 | — | −10.00 | −10.38 | 7.78 | 0.20 | 0.16 | −10.73 | 2.59 | 23.86 | −0.10 | 0.52 | 2.93 | −29.49 | −26.97 |
| 2 | 110.30 | 32.90 | 143.21 | 38.03 | −8.00 | −11.46 | 10.45 | 0.42 | 0.21 | −12.09 | 6.44 | 35.80 | 3.87 | 0.64 | 4.58 | −41.39 | −34.62 |
| 3 | 139.52 | 41.54 | 181.06 | 26.43 | −4.00 | −7.24 | 12.67 | 0.76 | 0.27 | −8.28 | 10.32 | 41.64 | 4.12 | 0.72 | 4.89 | −39.56 | −30.27 |
| 4 | 160.45 | 49.93 | 210.38 | 16.19 | 1.00 | 2.10 | 14.31 | 1.13 | 0.32 | 0.66 | 13.25 | 42.08 | 2.64 | 0.74 | 4.35 | −27.19 | −19.02 |
| 5 | 177.57 | 57.42 | 234.99 | 11.70 | 4.00 | 9.40 | 15.27 | 1.46 | 0.35 | 7.59 | 15.74 | 37.13 | 1.04 | 0.70 | 3.12 | −12.41 | −7.94 |
| 6 | 190.28 | 63.16 | 253.44 | 7.85 | 8.00 | 20.28 | 15.71 | 1.69 | 0.91 | 17.68 | 17.23 | 32.95 | 0.30 | 0.63 | 2.25 | 3.28 | 1.92 |
| 7 | 198.84 | 68.21 | 267.06 | 5.37 | 8.00 | 21.36 | 16.02 | 1.86 | 1.29 | 18.21 | 17.89 | 29.38 | −0.25 | 0.53 | 1.59 | 8.03 | 4.30 |
| 8 | 204.01 | 72.31 | 276.32 | 3.47 | 9.00 | 24.87 | 16.58 | 1.98 | 5.20 | 17.70 | 18.24 | 26.80 | −0.69 | 0.55 | 1.14 | 10.40 | 5.09 |
| 9 | 207.61 | 75.20 | 282.80 | 2.35 | 9.50 | 26.87 | 16.97 | 2.06 | 5.95 | 18.85 | 18.38 | 25.17 | 0.45 | 0.57 | 1.05 | 12.10 | 5.42 |
| 10 | 211.45 | 77.45 | 288.90 | 2.16 | 10.00 | 28.89 | 17.33 | 2.14 | 6.42 | 20.33 | 18.49 | 23.30 | 0.43 | 0.58 | 0.78 | 15.30 | 6.27 |

| Period | Operating cash within WC | Net WC | Equipment and advances | Other operating assets | Operating lease liability | Debt | Common operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.15 | 8.30 | 31.44 | 1.31 | 8.30 | 5.60 | 35.48 |
| 2 | 5.73 | 12.17 | 60.80 | 1.95 | 11.46 | 10.18 | 64.78 |
| 3 | 7.24 | 16.30 | 92.13 | 2.68 | 14.48 | 15.07 | 96.06 |
| 4 | 8.42 | 18.93 | 120.95 | 3.41 | 16.83 | 19.41 | 123.91 |
| 5 | 9.40 | 19.97 | 142.33 | 4.12 | 18.80 | 22.54 | 143.91 |
| 6 | 10.14 | 20.28 | 158.04 | 4.75 | 20.28 | 24.79 | 158.31 |
| 7 | 10.68 | 20.03 | 169.53 | 5.29 | 21.36 | 26.38 | 168.49 |
| 8 | 11.05 | 19.34 | 178.09 | 5.84 | 22.11 | 27.52 | 175.79 |
| 9 | 11.31 | 19.80 | 184.88 | 6.40 | 22.62 | 28.57 | 182.54 |
| 10 | 11.56 | 20.22 | 189.69 | 6.98 | 23.11 | 29.36 | 187.57 |

### D — Adoption Plateau

**$9.63 per share**, with unfloored equity of **$167.96bn**. Usage revenue levels off around the middle of the forecast while proven applications support subscription growth. Capex falls as Anthropic rephases capacity and concentrates spending on proven uses. Owner cash flow turns positive in period 7. Peak cumulative owner funding is **$128.96bn**. The result depends on obtaining eligible contract relief during the earlier spending ramp.

| Period | Usage | Subscription | Revenue | Growth % | EBIT margin % | EBIT | SBC | Interest | Tax | Net income | D&A | Capex | ΔWC | Other | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 72.52 | 23.78 | 96.30 | — | −12.00 | −11.56 | 7.22 | 0.21 | 0.14 | −11.91 | 2.41 | 23.11 | 0.27 | 0.43 | 2.89 | −30.43 | −27.83 |
| 2 | 86.43 | 29.97 | 116.40 | 20.87 | −9.00 | −10.48 | 8.38 | 0.45 | 0.17 | −11.10 | 5.24 | 29.10 | 2.97 | 0.47 | 3.69 | −34.71 | −29.03 |
| 3 | 94.32 | 35.01 | 129.32 | 11.10 | −5.00 | −6.47 | 8.79 | 0.74 | 0.19 | −7.40 | 7.11 | 31.04 | 2.59 | 0.45 | 3.64 | −30.72 | −23.50 |
| 4 | 95.92 | 38.12 | 134.04 | 3.65 | −2.00 | −2.68 | 8.71 | 1.03 | 0.20 | −3.91 | 8.04 | 28.15 | 0.52 | 0.40 | 2.84 | −22.10 | −15.46 |
| 5 | 97.07 | 40.38 | 137.45 | 2.55 | 2.00 | 2.75 | 8.38 | 1.26 | 0.21 | 1.28 | 8.80 | 20.62 | −1.00 | 0.34 | 1.51 | −8.37 | −5.36 |
| 6 | 97.63 | 42.40 | 140.04 | 1.88 | 4.00 | 5.60 | 8.12 | 1.38 | 0.21 | 4.01 | 8.96 | 16.80 | −0.44 | 0.28 | 1.04 | −2.63 | −1.54 |
| 7 | 97.39 | 44.10 | 141.49 | 1.04 | 5.00 | 7.07 | 7.78 | 1.46 | 0.21 | 5.40 | 9.20 | 15.00 | −0.57 | 0.28 | 0.74 | 0.63 | 0.34 |
| 8 | 98.25 | 45.42 | 143.67 | 1.54 | 6.00 | 8.62 | 7.90 | 1.52 | 0.24 | 6.86 | 9.19 | 12.93 | −0.52 | 0.29 | 0.47 | 3.83 | 1.88 |
| 9 | 100.13 | 46.78 | 146.92 | 2.26 | 6.00 | 8.81 | 8.08 | 1.56 | 0.52 | 6.73 | 9.11 | 11.75 | −0.46 | 0.29 | 0.33 | 4.59 | 2.05 |
| 10 | 102.05 | 47.72 | 149.77 | 1.95 | 7.00 | 10.48 | 8.24 | 1.59 | 0.64 | 8.26 | 8.99 | 10.16 | 0.23 | 0.30 | 0.23 | 6.79 | 2.78 |

| Period | Operating cash within WC | Net WC | Equipment and advances | Other operating assets | Operating lease liability | Debt | Common operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.85 | 8.67 | 30.88 | 1.22 | 7.70 | 5.57 | 35.23 |
| 2 | 4.66 | 11.64 | 54.74 | 1.69 | 9.31 | 9.25 | 58.85 |
| 3 | 5.17 | 14.23 | 78.67 | 2.14 | 10.35 | 12.90 | 82.17 |
| 4 | 5.36 | 14.74 | 98.77 | 2.54 | 10.72 | 15.74 | 100.35 |
| 5 | 5.50 | 13.75 | 110.59 | 2.89 | 11.00 | 17.24 | 110.01 |
| 6 | 5.60 | 13.30 | 118.44 | 3.17 | 11.20 | 18.28 | 116.65 |
| 7 | 5.66 | 12.73 | 124.24 | 3.45 | 11.32 | 19.03 | 121.42 |
| 8 | 5.75 | 12.21 | 127.97 | 3.74 | 11.49 | 19.50 | 124.45 |
| 9 | 5.88 | 11.75 | 130.62 | 4.03 | 11.75 | 19.83 | 126.60 |
| 10 | 5.99 | 11.98 | 131.79 | 4.33 | 11.98 | 20.06 | 128.07 |

### E — Funding Restructuring

**$0.00 per share**, versus **−$1.27 per share unfloored**. The middle case assumes a distressed restructuring in period 4 after unrestricted liquidity has been substantially consumed. It assumes no prior distributions. The recovery ranges are unobservable today. The waterfall is a judgment about activated claims and saleable assets under distress, and it only needs to establish which side of the common-equity threshold the middle case falls on.

| Recovery waterfall at period 4 | USD bn |
|---|---:|
| Product and IP sale proceeds | 45.00 |
| Separately sold equipment, net of selling costs and before financing claims | 28.00 |
| Remaining cash | 7.00 |
| Total proceeds | **80.00** |
| Drawn secured revolver | 15.00 |
| Financing and accelerated lease claims | 56.00 |
| Supplier and legal claims | 30.00 |
| Administration | 5.00 |
| Unconverted Amazon notes assumed payable in cash | 5.59 |
| Total senior and other prior claims | **111.59** |
| Unfloored residual at event | **−31.59** |
| Unfloored present value at 9.34% | **−22.10** |
| Present value to common, floored | **0.00** |

The event timing reflects the disclosed commitment ramp through 2030. The $15bn is the stated revolver capacity assumed fully used before distress. The lease and supplier estimates represent a portion of the activated commitments. The filing describes parent guarantees, equipment security and cross-default acceleration. Global Crossing’s restructuring illustrates the distinction between continued operations and recovery to the pre-restructuring common shares. Even if the Amazon notes convert, the modeled proceeds leave a deficit. [Anthropic, final prospectus, MD&A Liquidity and Contractual Obligations, and Note 9](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Global Crossing, 2003 results, emergence and reorganization](https://www.sec.gov/Archives/edgar/data/1061322/000119312504038423/dex991.htm)

### Terminal and present-value bridge

Period 11 applies \(g\) to period 10 revenue and retains its operating margin. It charges interest on period 10 closing debt and taxes normalized profit at 24%. New investment is \(g/R\) times period-11 NOPAT. The terminal value is normalized period-11 owner cash flow divided by \(r-g\). D has a remaining finite tax shield at period 10. Its discounted value is included separately in the terminal bridge.

| ID | \(g\) | \(R\) | NOPAT reinvested | P11 revenue | P11 NOPAT | P11 net income | P11 net investment | P11 net borrowing | P11 owner CF | TV at P10 | PV of P1–10 | PV of TV | PV of finite tax shield | Excess assets | Equity before floor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.50% | 16.00% | 21.88% | 972.24 | 217.98 | 213.87 | 47.68 | 6.44 | 172.63 | 2,955.97 | 201.09 | 1,210.35 | 0.00 | 232.43 | 1,643.87 |
| B | 3.00% | 9.34% | 32.12% | 477.13 | 48.95 | 46.71 | 15.72 | 2.12 | 33.11 | 522.30 | −57.23 | 213.86 | 0.00 | 232.43 | 389.06 |
| C | 2.50% | 9.34% | 26.77% | 296.12 | 22.51 | 20.83 | 6.02 | 0.81 | 15.62 | 228.39 | −95.83 | 93.52 | 0.00 | 232.43 | 230.11 |
| D | 2.00% | 9.34% | 21.41% | 152.77 | 8.13 | 6.91 | 1.74 | 0.24 | 5.40 | 73.60 | −95.68 | 30.14 | 1.07 | 232.43 | 167.96 |

At the common **9.34%** discount rate, the modeled **9.34–16.00%** returns on new capital are far above Anthropic’s observed returns. FY2025 operating ROIC was **−195.63%**, or **−159.22%** excluding Bartz, using operating losses of $8.060bn and $6.560bn and mean modeled operating capital of $4.120bn. Trailing operating loss of $4.096bn divided by September 2026 operating capital of $12.393bn gives a **−33.05% ending-capital proxy**. These loss measures assume no immediate tax benefit. Historically, part of the compute used to produce those losses sat in operating contracts and future commitments rather than invested capital. [Anthropic, final prospectus, F-5, F-7 and Notes 5–7 and 13](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)

## 3. Material assumptions and evidence

**Opening cash and shares, A–D.** September cash and short-term investments were $131.845bn. The completed primary offering and placement increase the September pro forma by $112.707bn, including the prospectus’s estimated offering costs and IPO RSU withholding. October and November revenue are modeled at $6.50bn and $7.20bn. The modeled **−$5.564414bn** cash movement comprises −$1.096bn normalized EBIT, +$0.950bn RSU and other noncash employee compensation in the *pre-valuation cash reconciliation*, +$0.350bn D&A, −$0.018414bn financing interest, −$0.050bn cash tax, −$6.000bn gross capital investment, −$1.250bn working capital, −$0.100bn other investment, +$1.000bn net financing, +$1.100bn treasury income and −$0.450bn for the remaining Bartz installment, paid or reserved. Estimated November liquidity is $238.987586bn. It falls to $232.431586bn after $5.000bn of operating cash and $1.556bn of reserves for the September tax accrual and unclassified noncurrent liabilities after finance leases. Filed restricted cash of $2.590bn across two balance-sheet captions is outside the bridge. Further collateral calls remain possible. The cash bridge and financing increase are estimates because the closing filing contains no November balance sheet. I use research’s 17.437746913bn fixed shares, including Amazon as converted, and assign no separate proceeds to the subsidiary-held benefit shares or to conditional financing and lease-incentive derivatives. Future treasury interest and financing marks are outside normalized earnings. [Anthropic, final prospectus, Capitalization, Note 4 fair values, Note 6 restricted cash, and Notes 7, 11 and 13](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic, November 25 Form 8-K, Items 3.02 and 8.01](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm)

**Period 1 revenue, A–D.** December is $7.30bn at 79% usage for all four outcomes. January–November 2027 uses the monthly averages below, weighted by **3, 3, 3 and 2 months**. The resulting FY2026 forecast is $54.242bn, using $33.242bn filed through September and $21.000bn modeled in Q4. Q3 revenue annualizes to $67.824bn, while October’s company run-rate metric was about $81bn. The December estimate reflects that observed acceleration with room for holiday effects. Management’s directional outlook calls for near-term margin pressure as it procures additional short-term compute. All four period-1 margins reflect that pressure. No numerical management target for the modeled period was identified. The $13.8bn September remaining performance obligation, with about 75% expected over 12 months, backs part of the forecast. Consumption above contractual minimums supplies most of the rest. [Anthropic, final prospectus, MD&A pp. 140–150 and Note 3](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic, November 12 issuer FWP, October run-rate disclosure](https://www.sec.gov/Archives/edgar/data/2130357/000162828026073045/anthropicpbc-fwpjapanamend.htm) · [SEC EDGAR, recent filings](https://data.sec.gov/submissions/CIK0002130357.json)

| ID | Jan–Mar monthly | Apr–Jun monthly | Jul–Sep monthly | Oct–Nov monthly | Jan–Nov revenue | Jan–Nov usage mix |
|---|---:|---:|---:|---:|---:|---:|
| A | 8.20 | 9.70 | 11.75 | 13.55 | 116.05 | 80% |
| B | 8.10 | 9.10 | 10.50 | 11.75 | 106.60 | 81% |
| C | 7.95 | 8.50 | 9.20 | 9.75 | 96.45 | 76% |
| D | 7.75 | 8.00 | 8.25 | 8.50 | 89.00 | 75% |

**Revenue after period 1.** Anthropic reports one segment. Usage revenue grows by indexed paid workloads times realized revenue per workload. Subscription revenue grows by paying accounts times revenue per account. The workload yield includes changes in prices, models and task mix. Early A growth assumes continued account expansion and substantial additional use cases, followed by saturation. B assumes broad volume growth and stronger price pressure from routing. C assumes release restrictions reduce available workloads, with permitted subscriptions more resilient. D assumes paid deployment spreads mainly in demonstrated use cases. A’s terminal revenue of $939bn in period 10 requires a much larger market and durable customer capture. Its odds were inherited from Weigh. Customer expansion and routing products support directions, with limited evidence for the exact growth rates. [Anthropic, final prospectus, MD&A revenue model and customer expansion](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Cloudflare, AI Gateway Auto Router](https://developers.cloudflare.com/ai-gateway/features/routing/auto-router/) · [Anthropic, Fable and Mythos 5.2, access and pricing](https://www.anthropic.com/claude-fable-and-mythos-5-2) · [Anthropic, *Working with AI*, Summary and Introduction](https://www.anthropic.com/research/working-with-ai)

All entries below are annual growth percentages in period 2–10 order.

| ID | Paid workload volume | Realized usage yield | Paid accounts | Revenue per paid account |
|---|---|---|---|---|
| A | 100, 72, 53, 38, 29, 21, 15, 10, 8 | −12, −11, −10, −9, −8, −7, −5, −5, −4 | 60, 45, 36, 28, 22, 15, 10, 6, 4 | 5, 4, 4, 3, 3, 2, 1, 1, 0 |
| B | 90, 56, 42, 32, 26, 19, 15, 11, 8 | −17, −15, −13, −12, −11, −9, −8, −6, −5 | 40, 30, 25, 19, 14, 10, 7, 5, 3 | 0, −1, −1, −1, 0, 0, 0, 0, 0 |
| C | 55, 39, 25, 19, 14, 10, 8, 6, 5 | −10, −9, −8, −7, −6, −5, −5, −4, −3 | 32, 25, 19, 15, 10, 8, 6, 4, 3 | 1, 1, 1, 0, 0, 0, 0, 0, 0 |
| D | 37, 24, 13, 10, 7, 5, 4, 4, 4 | −13, −12, −10, −8, −6, −5, −3, −2, −2 | 26, 18, 10, 7, 5, 4, 3, 3, 2 | 0, −1, −1, −1, 0, 0, 0, 0, 0 |

**Operating costs, A–D.** The company’s 9M2026 functional starting point was $4.812bn cost of revenue, $19.240bn R&D, $6.619bn selling and marketing and $3.831bn G&A on $33.242bn sales. The Q3 reversal after expensive short-term compute anchors the early margins. In A, reserved capacity and a larger direct business drive early gross-margin and sales efficiencies. Later gains chiefly come from sharing training and overhead across a much larger revenue base. In B, early R&D leverage improves EBIT while the gross margin erodes as routing and price competition intensify. In C, utilization and assurance costs keep margins weak in periods 1–3. A smaller training program produces the later improvement. In D, underutilization pushes the cost-of-revenue ratio up through period 4, and reduced training and deployment spending gradually restore profitability. Functional costs include SBC and D&A. General and administrative costs include recurring mission-related and compliance costs. The isolated IPO catch-up and finance fair-value losses are outside projected normalized income. [Anthropic, final prospectus, Note 8, quarterly MD&A, and Notes 10 and 17](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Dario Amodei, *We Must Pace the Frontier, Part 2*, voluntary actions](https://darioamodei.com/post/we-must-pace-the-frontier-part-2)

Each entry is a percentage of that period’s sales, in period 1–10 order. Gross margin is 100% less cost of revenue. EBIT margin additionally deducts the other three functions.

| ID | Cost of revenue | R&D | Sales and marketing | G&A |
|---|---|---|---|---|
| A | 18, 17, 16, 15, 15, 15, 15, 15, 15, 15 | 53, 51, 47, 44, 42, 40, 38, 37, 36, 35.5 | 21, 19.5, 18, 17, 16, 15.5, 15, 14.5, 14, 14 | 12, 10.5, 9, 8.5, 7.5, 7, 6.5, 6, 6, 6 |
| B | 19, 19, 19, 20, 21, 22, 22, 22, 22, 22 | 53, 50, 47, 44, 42, 40, 39, 38, 38, 37.5 | 22, 22, 21.5, 21, 20.5, 20, 20, 20, 20, 20 | 12, 11, 10, 9, 8, 7, 7, 7, 7, 7 |
| C | 19, 20, 21, 21, 20, 20, 20, 20, 20, 20 | 56, 55, 52, 48, 46, 44, 44, 43, 42.5, 42 | 21, 20, 19, 18, 18, 17, 17, 17, 17, 17 | 14, 13, 12, 12, 12, 11, 11, 11, 11, 11 |
| D | 21, 23, 24, 24, 23, 22, 22, 22, 22, 22 | 58, 54, 49, 46, 44, 43, 42, 41, 41, 40 | 20, 20, 20, 20, 19, 19, 19, 19, 19, 19 | 13, 12, 12, 12, 12, 12, 12, 12, 12, 12 |

**Reinvestment, A–D.** The baseline is $2.903bn trailing cash capex, $1.759bn of noncash finance-lease additions, $0.266bn D&A and $0.760bn of disclosed acquisition consideration, including equity. Reported cash capex understates the investment associated with Anthropic Direct. Gross forecast capex includes owned equipment, capital advances and financed equipment. Operating lease rent and contracted cloud services flow through operating costs. The three- to five-year property lives support a rising depreciation burden as capacity enters service. CoreWeave’s September filing shows $23.558bn of nine-month property purchases, $11.833bn of liabilities related to equipment additions and approximately $4.4bn of property D&A. That supports a ramp with increasing depreciation and funded equipment additions. CoreWeave owns more infrastructure, so its ratios give context rather than direct inputs. Other reinvestment includes small acquisitions and purchased technology. Internal model R&D remains largely expensed. [Anthropic, final prospectus, F-12 and Notes 2, 6–8 and 15](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [CoreWeave, September 2026 Form 10-Q, cash-flow statement and Property and Equipment](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

The following are percentages of sales, in period 1–10 order. Working capital is an ending balance ratio. The cash-flow schedules use the annual change. Period-10 capex is derived from the steady-state reinvestment requirement, after accounting for D&A, working capital and other reinvestment.

| ID | SBC within costs | D&A | Gross capex | Ending net WC | Other reinvestment |
|---|---|---|---|---|---|
| A | 7.5, 7, 6.5, 6, 5.5, 5, 5, 5, 4.8, 4.8 | 2.5, 4.5, 5.8, 6.5, 7, 7.2, 7.3, 7.3, 7.3, 7.3 | 22, 23.5, 23, 20.5, 18, 16, 15, 14, 12.8, **11.80** | 7, 7.5, 8, 8, 8, 7.5, 7, 6.5, 6, 6 | .60, .55, .50, .45, .40, .35, .30, .25, .20, .20 |
| B | 7.5, 7, 6.5, 6, 5.7, 5.5, 5.5, 5.5, 5.5, 5.5 | 2.5, 4.5, 5.7, 6.3, 6.8, 7, 7, 7, 7, 7 | 22, 23, 21.5, 19, 16.5, 14, 12.7, 11.5, 10.7, **9.89** | 8, 9, 10, 10, 9, 8.5, 8, 7.5, 7, 7 | .50, .45, .40, .35, .30, .25, .20, .20, .20, .20 |
| C | 7.5, 7.3, 7, 6.8, 6.5, 6.2, 6, 6, 6, 6 | 2.5, 4.5, 5.7, 6.3, 6.7, 6.8, 6.7, 6.6, 6.5, 6.4 | 23, 25, 23, 20, 15.8, 13, 11, 9.7, 8.9, **8.06** | 8, 8.5, 9, 9, 8.5, 8, 7.5, 7, 7, 7 | .50, .45, .40, .35, .30, .25, .20, .20, .20, .20 |
| D | 7.5, 7.2, 6.8, 6.5, 6.1, 5.8, 5.5, 5.5, 5.5, 5.5 | 2.5, 4.5, 5.5, 6, 6.4, 6.4, 6.5, 6.4, 6.2, 6 | 24, 25, 24, 21, 15, 12, 10.6, 9, 8, **6.78** | 9, 10, 11, 11, 10, 9.5, 9, 8.5, 8, 8 | .45, .40, .35, .30, .25, .20, .20, .20, .20, .20 |

**Commitment coverage.** The model allocates 90% of cost of revenue, 80% of R&D and 10% of sales expense to an illustrative supplier footprint, subtracts depreciation and adds gross capex. It is a scale check because delivery, payment and financing schedules differ. The gross footprint in period 1 is **$98.93bn, $92.49bn, $87.67bn and $85.51bn** for A through D. For comparison, Anthropic disclosed $70.7bn of commitments expected to be paid in the 12 months following September, a period beginning two months before period 1. Estimated footprints through December 2030 are **$833.31bn, $624.54bn, $533.15bn and $414.04bn**, versus $451.6bn in the filing. **D assumes $38bn of early deferral or cancellation**, against a modeled gap of $37.56bn. The prospectus says the $34.9bn Lambda agreement was terminable at filing and that management then intended to keep it. Some SpaceXAI arrangements also have defined termination windows. The amount of relief that falls before 2031 is unverified. This is a material condition for D’s investment path. Commitments enter through expenses, capex, or working capital according to their economics. The coverage check is separate from the cash-flow calculation. [Anthropic, final prospectus, Contractual Obligations pp. 178–184](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)

**Capital classification and funding.** September invested capital of $12.393bn comprises $7.149bn operating WC, $3.061bn net PP&E, $1.465bn pooled operating advances and other assets, $0.689bn goodwill and identifiable intangibles, and $0.029bn net operating lease assets. The pool is the $4.265bn other noncurrent asset caption less $0.684bn operating prepaids already in WC, $0.094bn intangibles, $1.128bn warrant rights and $0.894bn partner financing assets. Its precise operating composition is unverified. September operating WC includes $5.000bn of cash, $7.892bn receivables, $1.917bn prepaids and other operating assets, less $5.689bn normalized payables and $1.971bn deferred revenue. The payable adjustment removes finance leases, taxes, share-settled matching and holdback, and the separately reserved Bartz payment. Operating leases, supplier liabilities and deferred revenue are operating. Finance leases and any drawn secured or partner debt are financing. Amazon’s convertible financing is accounted for through the diluted share count in A–D. Employee retirement costs sit in operating payroll, with no separate funded pension deficit identified. New borrowing is \(L\) times net investment. The forecast assumes refinancing at blended rates of **6.6% A, 7.0% B, 7.5% C and 8.0% D**, charged on opening debt. The filed finance lease discount rate of 6.6% anchors the range. No conditional facility is assumed fully drawable to cover a shortfall. Owners fund negative owner cash flow at \(r\) with the share count held fixed. [Anthropic, final prospectus, F-5 and Notes 4, 6, 7, 9, 13 and 15](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Amazon, September 2026 Form 10-Q, Note 2, milestone-based Anthropic financing](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/R9.htm)

**Operating balance mechanics.** Forecast operating cash, receivables, operating prepaids and deferred revenue are 4%, 12%, 3% and 4% of revenue, respectively. The 12% receivable ratio is consistent with roughly six weeks of Q3 sales outstanding at September. Operating payables reconcile those components to each path’s WC ratio. The operating lease liability is 8% of sales as a presentation estimate, with a matching asset offset as shown in the operating balances. Equipment rolls forward by capex less D&A. Other assets rise with other reinvestment. Common operating equity rolls forward by net income less owner cash flow. [Anthropic, final prospectus, F-5, quarterly MD&A and Notes 2, 6 and 7](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)

**Tax.** FY2025 had a $20m provision on a $41.945bn pretax loss and $8m of cash taxes. The first nine months of 2026 had a $417m provision on a $103.622bn pretax loss and $46m of cash taxes. The modeled current-tax floor is **0.15% of sales**, near the interim cash taxes of **0.138%** of sales. Normalized tax is **21% federal plus 3 points** for state and foreign taxes. Opening U.S. federal and state losses are **$8.2bn and $4.2bn**, with credits of **$0.656bn federal and $0.343bn California** from the last audited tax note. New federal losses accrue from modeled pretax losses. Federal NOL use is limited to 80% of positive taxable income. Pending an updated ownership-change study, modeled annual use of legacy federal and state losses is capped at **$2.0bn and $1.0bn**, and credits at **$0.25bn and $0.15bn**, respectively. These four caps are judgments. Remaining legacy state losses are conservatively excluded after 2033, when filed expirations begin. The $85m Ireland NOL has no modeled benefit because taxable income by jurisdiction is unavailable. No additional future tax credits are assumed. [Anthropic, final prospectus, F-7, Note 6 cash-tax disclosure and Note 11](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [IRS, Publication 542, Tax Rates](https://www.irs.gov/publications/p542) · [IRS, Form 1120 instructions, line 29a](https://www.irs.gov/instructions/i1120)

**Terminal persistence and sensitivity.** The nominal \(g\) choices of **3.5%, 3.0%, 2.5% and 2.0%** represent progressively less real growth above a 2% inflation anchor. Each is within two percentage points of its period-10 growth. Period-10 capex equals the D&A ratio plus the steady-state net investment ratio, after deducting the steady-state working-capital and other investment ratios. It supports replacement as well as growth. A alone uses **16.00%** on new capital. ServiceNow’s FY2025 GAAP EBIT of $1.824bn at the modeled 24% tax gives $1.386bn NOPAT. Its average capital proxy is $3.298bn, using the average of $1.664bn and $4.931bn of book equity plus debt less cash and marketable securities above 4% of sales. The resulting **42.04%** historic return is a workflow-franchise benchmark. A’s 16% allows for Anthropic’s greater compute and training burden, and the benchmark measures average returns rather than the return on Anthropic’s incremental investment. The rate sensitivities use 8.34% and 10.34%, with \(R\) following \(r\) in B–D. The no-new-borrowing test refinances existing principal and sets incremental borrowing to zero. The ratio test carries period-5 operating margin, capex, D&A and working-capital ratios through period 10, then uses that margin and the prescribed \(g/R\) reinvestment formula in period 11. [Federal Reserve, Longer-Run Goals, inflation objective](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf#page=1) · [ServiceNow, FY2025 Form 10-K, pp. 70–71 and renewal discussion](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm)

## 4. Persistence, sensitivities and outcome table

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 29.50% | 85% functional gross margin, with R&D still 35.5% of sales. High capacity utilization, direct distribution and a larger installed base spread development costs. Period-10 gross capex is 11.80% of sales versus 7.30% D&A. | Customer captivity in material enterprise workflows, conditional on repeat deployment and revalidation costs persisting. | 16.00% | ServiceNow’s 42.04% derived FY2025 operating ROIC proxy, reduced for Anthropic’s compute intensity and competitive exposure. [ServiceNow, FY2025 Form 10-K, pp. 70–71](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) |
| B | 13.50% | 78% functional gross margin. Output efficiency is shared with customers, channel costs persist and R&D remains 37.5% of sales. Gross capex is 9.89% versus 7.00% D&A. | None | 9.34% | — |
| C | 10.00% | 80% functional gross margin with R&D at 42% and G&A at 11%. Selective deployment supports revenue while assurance costs remain high. Gross capex is 8.06% versus 6.40% D&A. | None | 9.34% | — |
| D | 7.00% | 78% functional gross margin and 40% R&D. A smaller set of productive workloads supports a reduced capacity program. Gross capex is 6.78% versus 6.00% D&A. | None | 9.34% | — |

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at period 5 |
|---|---:|---:|---:|---:|
| A | $117.87 | $77.87 | $90.97 | $58.26 |
| B | $25.31 | $20.03 | $21.12 | $12.58 |
| C | $14.39 | $12.30 | $12.65 | $6.02 |
| D | $9.93 | $9.42 | $9.39 | $6.19 |
| E | $0.00 | $0.00 | — | — |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Platform | 0.35 | $94.27 |
| B | Competitive Inference | 0.35 | $22.31 |
| C | Restricted Frontier | 0.15 | $13.20 |
| D | Adoption Plateau | 0.10 | $9.63 |
| E | Funding Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$43.75** |