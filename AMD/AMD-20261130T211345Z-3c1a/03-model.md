**Constants** — Valuation date **November 30, 2026**. **\(r=0.0493+0.0441=0.0934\)**, using the November 30 Treasury 10-year nominal par yield and Damodaran’s November 1 implied U.S. equity risk premium, trailing 12 months with adjusted payout. Diluted shares **1,681.783776 million**. Net excess assets **$12.148608 billion**. **\(L=7{,}125/61{,}596=0.1156730956555620494837327099\)**. Schedules use USD billions except per-share values and percentages. External sources were retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column][TSY] · [Aswath Damodaran, Equity Risk Premiums, November 1 observation][ERP] · [AMD Q3 2026 Form 10-Q, balance sheet and Notes 7–11, 14–15][Q] · [AMD November 23 Form S-3ASR, Selling Stockholders][S]

## Outcome schedules

The **probability-weighted fair value is $426.96 per share**. The model carries forward all six Weigh outcomes and their probabilities. The assumptions and calculations are reproducible in [03-model-inputs.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261130T211345Z-3c1a/workings/03-model-inputs.ps1) and [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261130T211345Z-3c1a/workings/03-model-dcf.ps1). The run checked the discount arithmetic, the opening capital reconciliation, the annual balance sheets, terminal growth convergence, and the probability total.

P1 ends November 30, 2027. P2 through P10 end November 30 of each successive year through 2036. CPU and AI together form Data Center. AI includes Instinct and associated AMD networking and platform content. Client and Gaming are shown separately within their reportable segment. Gross margin in the schedules is after customer warrant concessions and idle-capacity costs and before employee SBC and acquired-intangible amortization. R&D and SG&A exclude those separately shown charges. Closing operating equity is the book financing residual of the modeled operating assets. Goodwill is **$32.97 billion** in every going-concern year and is included in invested capital. Figures are rounded for display.

### A | Qualified Platform

**$854.37 per share**, with unfloored equity of **$1,436.87 billion**. Paid deployments turn into successor orders, AMD supplies more components per deployment, and repeat qualification reduces engineering and support cost per dollar of sales. Revenue growth slows as the first deployment waves mature. Competitive pricing and continued R&D reduce operating margin from 43.35% in P5 to 40.99% in P10. That terminal margin requires durable economics on a much larger AI business than AMD has demonstrated to date. [Oracle, Helios portfolio and prior Instinct availability][OCI] · [AMD, Meta partnership release, production workloads and optimization][META] · [AMD November 2025 Financial Analyst Day release, Long-Term Growth Targets][FAD]

| P | CPU | AI | Client | Gaming | Embedded | Revenue | Gross % | R&D | SG&A | SBC | Acq. amort. | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 33.99 | 55.04 | 12.03 | 3.41 | 5.77 | 110.24 | 57.23 | 15.00 | 7.93 | 3.79 | 2.33 | 34.05 | 0.33 | 6.20 | 27.52 |
| 2 | 48.67 | 92.31 | 13.51 | 3.71 | 6.96 | 165.16 | 59.23 | 20.58 | 10.58 | 5.42 | 2.20 | 59.03 | 0.47 | 10.83 | 47.73 |
| 3 | 64.34 | 135.37 | 15.13 | 4.58 | 8.39 | 227.82 | 61.06 | 25.87 | 12.82 | 7.10 | 1.97 | 91.36 | 0.60 | 17.06 | 73.69 |
| 4 | 79.56 | 179.51 | 16.54 | 5.35 | 9.73 | 290.69 | 61.72 | 32.04 | 15.44 | 8.59 | 1.73 | 121.61 | 0.76 | 23.22 | 97.62 |
| 5 | 93.44 | 220.69 | 17.73 | 5.61 | 11.01 | 348.48 | 62.32 | 37.30 | 17.43 | 9.76 | 1.63 | 151.06 | 0.95 | 28.77 | 121.34 |
| 6 | 105.28 | 255.69 | 18.86 | 5.77 | 12.17 | 397.78 | 62.00 | 42.80 | 20.21 | 11.30 | 1.49 | 170.82 | 1.12 | 33.32 | 136.37 |
| 7 | 112.19 | 277.65 | 19.42 | 5.72 | 12.90 | 427.88 | 61.65 | 46.30 | 22.08 | 12.32 | 1.34 | 181.73 | 1.30 | 35.39 | 145.04 |
| 8 | 120.95 | 303.58 | 20.58 | 5.95 | 13.90 | 464.95 | 61.28 | 50.59 | 24.36 | 13.58 | 1.19 | 195.19 | 1.45 | 38.94 | 154.80 |
| 9 | 126.74 | 320.72 | 21.40 | 6.13 | 14.63 | 489.63 | 60.90 | 53.57 | 26.05 | 14.49 | 0.78 | 203.30 | 1.63 | 40.46 | 161.22 |
| 10 | 131.89 | 335.42 | 22.20 | 6.33 | 15.30 | 511.15 | 60.52 | 56.23 | 27.60 | 15.33 | 0.65 | 209.54 | 1.79 | 41.65 | 166.10 |

| P | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner CF | PV | Closing WC | PP&E | Intangibles | Other op. net | Invested capital | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.86 | 6.11 | 17.54 | 3.39 | 2.57 | 7.91 | 7.23 | 32.43 | 7.92 | 14.60 | 7.59 | 95.51 | 9.69 | 85.82 |
| 2 | 6.45 | 8.92 | 12.94 | 4.76 | 2.33 | 29.90 | 25.01 | 45.37 | 12.59 | 12.39 | 12.35 | 115.67 | 12.02 | 103.65 |
| 3 | 8.38 | 11.90 | 14.12 | 5.82 | 2.71 | 52.95 | 40.51 | 59.49 | 18.08 | 10.42 | 18.17 | 139.13 | 14.74 | 124.39 |
| 4 | 10.03 | 13.98 | 13.45 | 8.04 | 2.94 | 75.12 | 52.56 | 72.94 | 23.76 | 8.69 | 26.21 | 164.57 | 17.68 | 146.89 |
| 5 | 11.73 | 15.34 | 11.06 | 10.81 | 2.95 | 98.82 | 63.23 | 84.00 | 28.99 | 7.06 | 37.02 | 190.05 | 20.63 | 169.42 |
| 6 | 12.78 | 17.02 | 10.43 | 12.57 | 3.15 | 112.29 | 65.71 | 94.43 | 34.72 | 5.58 | 49.59 | 217.29 | 23.78 | 193.51 |
| 7 | 13.23 | 17.80 | 5.61 | 13.78 | 2.77 | 123.86 | 66.29 | 100.04 | 40.62 | 4.24 | 63.37 | 241.24 | 26.55 | 214.69 |
| 8 | 13.83 | 18.78 | 6.99 | 15.25 | 3.15 | 130.75 | 64.00 | 107.03 | 46.76 | 3.06 | 78.62 | 268.44 | 29.69 | 238.74 |
| 9 | 13.80 | 19.19 | 3.92 | 16.35 | 2.97 | 138.52 | 62.01 | 110.95 | 52.93 | 2.28 | 94.97 | 294.10 | 32.66 | 261.44 |
| 10 | 13.94 | 19.42 | 3.03 | 17.38 | 3.00 | 143.19 | 58.63 | 113.99 | 59.06 | 1.63 | 112.35 | 320.00 | 35.66 | 284.34 |

### B | Merchant Supplier

**$393.28 per share**, with unfloored equity of **$661.40 billion**. AMD wins meaningful repeat business across CPUs and accelerators. Buyers retain qualified alternatives and reopen pricing and allocation as workloads change. Gross margin peaks as Data Center scales, then falls as accelerator bidding and reperformance of qualification work constrain the benefit. Diverse customers and healthier inventory turns support cash conversion. [Microsoft Azure, silicon portfolio and MI300X availability][AZ] · [Anthropic Form 424B4, Compute Infrastructure][ANT] · [Google Cloud, TPU 8tx host configuration][GOOG]

| P | CPU | AI | Client | Gaming | Embedded | Revenue | Gross % | R&D | SG&A | SBC | Acq. amort. | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 28.87 | 47.52 | 10.82 | 3.13 | 5.40 | 95.74 | 55.57 | 13.65 | 7.42 | 3.55 | 2.33 | 26.25 | 0.33 | 4.84 | 21.09 |
| 2 | 39.84 | 69.12 | 11.77 | 3.31 | 6.28 | 130.32 | 56.92 | 17.13 | 9.19 | 4.66 | 2.20 | 41.00 | 0.43 | 7.59 | 32.97 |
| 3 | 50.89 | 91.19 | 12.94 | 3.95 | 7.34 | 166.31 | 58.06 | 20.05 | 10.52 | 5.68 | 1.97 | 58.34 | 0.51 | 10.97 | 46.86 |
| 4 | 60.17 | 110.27 | 13.89 | 4.51 | 8.28 | 197.12 | 58.09 | 23.10 | 12.14 | 6.52 | 1.73 | 71.00 | 0.61 | 13.64 | 56.76 |
| 5 | 67.64 | 125.94 | 14.73 | 4.66 | 9.13 | 222.09 | 58.01 | 25.33 | 13.33 | 7.11 | 1.63 | 81.44 | 0.71 | 15.59 | 65.15 |
| 6 | 73.77 | 138.77 | 15.52 | 4.74 | 9.92 | 242.72 | 57.41 | 27.91 | 14.76 | 7.86 | 1.49 | 87.34 | 0.79 | 17.11 | 69.44 |
| 7 | 77.09 | 145.11 | 15.87 | 4.68 | 10.36 | 253.12 | 56.80 | 29.36 | 15.59 | 8.30 | 1.34 | 89.17 | 0.88 | 17.43 | 70.87 |
| 8 | 82.28 | 154.75 | 16.71 | 4.83 | 11.11 | 269.68 | 56.17 | 31.55 | 16.83 | 8.95 | 1.19 | 92.96 | 0.96 | 18.59 | 73.42 |
| 9 | 85.63 | 161.32 | 17.28 | 4.95 | 11.62 | 280.80 | 55.53 | 33.13 | 17.75 | 9.43 | 0.78 | 94.83 | 1.04 | 18.88 | 74.91 |
| 10 | 88.66 | 167.05 | 17.84 | 5.09 | 12.09 | 290.73 | 54.88 | 34.60 | 18.61 | 9.88 | 0.65 | 95.82 | 1.13 | 19.04 | 75.65 |

| P | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner CF | PV | Closing WC | PP&E | Intangibles | Other op. net | Invested capital | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.51 | 4.83 | 12.96 | 2.47 | 1.82 | 7.16 | 6.55 | 27.86 | 6.99 | 14.60 | 6.67 | 89.08 | 8.95 | 80.14 |
| 2 | 5.49 | 6.30 | 6.66 | 3.38 | 1.26 | 23.37 | 19.55 | 34.52 | 10.01 | 12.39 | 10.05 | 99.94 | 10.20 | 89.74 |
| 3 | 6.48 | 7.68 | 6.89 | 3.69 | 1.36 | 36.44 | 27.87 | 41.41 | 13.18 | 10.42 | 13.74 | 111.72 | 11.57 | 100.16 |
| 4 | 7.06 | 8.59 | 5.38 | 4.72 | 1.34 | 46.48 | 32.52 | 46.79 | 16.44 | 8.69 | 18.46 | 123.35 | 12.91 | 110.44 |
| 5 | 7.62 | 9.11 | 3.42 | 6.00 | 1.26 | 55.50 | 35.52 | 50.21 | 19.55 | 7.06 | 24.46 | 134.26 | 14.17 | 120.09 |
| 6 | 7.89 | 9.66 | 3.82 | 6.75 | 1.43 | 58.53 | 34.26 | 54.03 | 22.80 | 5.58 | 31.21 | 146.59 | 15.60 | 130.99 |
| 7 | 7.87 | 9.77 | 1.45 | 7.24 | 1.23 | 61.49 | 32.91 | 55.48 | 26.04 | 4.24 | 38.45 | 157.19 | 16.82 | 140.36 |
| 8 | 7.98 | 10.09 | 2.71 | 7.93 | 1.47 | 62.14 | 30.42 | 58.20 | 29.33 | 3.06 | 46.38 | 169.94 | 18.30 | 151.64 |
| 9 | 7.68 | 10.16 | 1.44 | 8.48 | 1.44 | 63.93 | 28.62 | 59.64 | 32.59 | 2.28 | 54.86 | 182.34 | 19.73 | 162.61 |
| 10 | 7.63 | 10.18 | 1.12 | 9.01 | 1.47 | 64.44 | 26.38 | 60.76 | 35.79 | 1.63 | 63.87 | 195.02 | 21.20 | 173.82 |

### C | Financing Bottleneck

**$178.56 per share**, with unfloored equity of **$300.31 billion**. Purchases and prepayments run ahead of projects that clear financing or placement conditions. P1 owner cash flow is **negative $2.74 billion after borrowing**, so existing common funds the shortfall. AI sales fall in P2, followed by partial redeployment and a release of working capital. Margin recovers as utilization improves, while the opportunity set and pricing stay weaker than in B. [AMD Q3 Form 10-Q, Notes 8, 10 and 11 and Cash Flows][Q] · [Anthropic Form 424B4, AMD Hardware Supply Agreement][ANT] · [Broadcom Q3 FY2026 Form 10-Q, AI XPV Platform][AV]

| P | CPU | AI | Client | Gaming | Embedded | Revenue | Gross % | R&D | SG&A | SBC | Acq. amort. | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25.14 | 32.50 | 10.45 | 3.04 | 5.12 | 76.25 | 51.15 | 12.29 | 6.76 | 3.40 | 2.33 | 14.24 | 0.33 | 2.74 | 11.18 |
| 2 | 26.99 | 29.20 | 11.00 | 3.13 | 5.69 | 76.02 | 50.70 | 12.16 | 6.48 | 3.28 | 2.20 | 14.42 | 0.45 | 2.81 | 11.16 |
| 3 | 31.08 | 34.32 | 12.05 | 3.65 | 6.65 | 87.75 | 52.05 | 13.92 | 7.14 | 3.61 | 1.97 | 19.04 | 0.45 | 3.71 | 14.88 |
| 4 | 36.36 | 43.12 | 12.93 | 4.07 | 7.55 | 104.03 | 54.14 | 15.37 | 7.92 | 4.01 | 1.73 | 27.30 | 0.48 | 5.36 | 21.46 |
| 5 | 40.35 | 50.06 | 13.62 | 4.18 | 8.30 | 116.50 | 55.80 | 15.96 | 8.27 | 4.19 | 1.63 | 34.96 | 0.53 | 6.79 | 27.64 |
| 6 | 43.62 | 55.64 | 14.27 | 4.20 | 9.00 | 126.72 | 55.51 | 17.28 | 9.00 | 4.56 | 1.49 | 38.02 | 0.57 | 7.53 | 29.91 |
| 7 | 45.28 | 58.57 | 14.50 | 4.11 | 9.40 | 131.87 | 55.13 | 17.91 | 9.36 | 4.75 | 1.34 | 39.34 | 0.62 | 7.76 | 30.97 |
| 8 | 48.01 | 62.55 | 15.21 | 4.24 | 10.03 | 140.04 | 54.73 | 18.93 | 9.94 | 5.04 | 1.19 | 41.54 | 0.66 | 8.37 | 32.51 |
| 9 | 49.85 | 65.15 | 15.68 | 4.33 | 10.46 | 145.47 | 54.32 | 19.58 | 10.33 | 5.24 | 0.78 | 43.10 | 0.69 | 8.60 | 33.80 |
| 10 | 51.47 | 67.28 | 16.14 | 4.45 | 10.84 | 150.17 | 53.90 | 20.12 | 10.66 | 5.41 | 0.65 | 44.11 | 0.73 | 8.78 | 34.60 |

| P | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner CF | PV | Closing WC | PP&E | Intangibles | Other op. net | Invested capital | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.49 | 3.55 | 15.28 | 1.40 | 1.82 | -2.74 | -2.51 | 30.17 | 5.73 | 14.60 | 5.60 | 89.07 | 8.95 | 80.13 |
| 2 | 4.49 | 2.97 | -2.81 | 1.46 | -0.33 | 13.70 | 11.46 | 27.36 | 6.42 | 12.39 | 7.06 | 86.21 | 8.61 | 77.59 |
| 3 | 4.70 | 2.82 | 0.60 | 1.31 | 0.00 | 14.86 | 11.37 | 27.96 | 6.51 | 10.42 | 8.37 | 86.23 | 8.62 | 77.61 |
| 4 | 4.75 | 3.44 | 1.25 | 1.97 | 0.22 | 19.78 | 13.84 | 29.21 | 6.92 | 8.69 | 10.34 | 88.13 | 8.84 | 79.29 |
| 5 | 4.77 | 3.96 | -0.51 | 2.80 | 0.17 | 26.34 | 16.85 | 28.70 | 7.74 | 7.06 | 13.13 | 89.60 | 9.01 | 80.60 |
| 6 | 4.83 | 4.28 | 1.25 | 3.12 | 0.44 | 26.53 | 15.53 | 29.95 | 8.68 | 5.58 | 16.25 | 93.43 | 9.45 | 83.98 |
| 7 | 4.74 | 4.43 | 0.10 | 3.32 | 0.36 | 28.21 | 15.10 | 30.06 | 9.70 | 4.24 | 19.57 | 96.55 | 9.81 | 86.74 |
| 8 | 4.71 | 4.68 | 0.81 | 3.61 | 0.51 | 28.64 | 14.02 | 30.86 | 10.85 | 3.06 | 23.19 | 100.93 | 10.32 | 90.61 |
| 9 | 4.35 | 4.83 | 0.15 | 3.84 | 0.52 | 29.85 | 13.36 | 31.01 | 12.10 | 2.28 | 27.03 | 105.40 | 10.83 | 94.56 |
| 10 | 4.25 | 4.96 | -0.08 | 4.05 | 0.54 | 30.46 | 12.47 | 30.94 | 13.45 | 1.63 | 31.08 | 110.08 | 11.38 | 98.70 |

### D | Accelerator Displacement

**$205.48 per share**, with unfloored equity of **$345.58 billion**. Funded projects continue while rivals take more accelerator workloads. AMD first fulfills existing programs, then AI sales decline during P4–P5 as allocation shifts. EPYC growth and its larger share of the mix keep consolidated gross margin steadier than the accelerator result alone would imply. Sustained defensive R&D absorbs much of the CPU mix benefit. [NVIDIA FY2027 Q3 release, Data Center highlights][NV] · [OpenAI, Jalapeño test methodology and results][OA] · [Google Cloud, TPU 8tx host configuration][GOOG]

| P | CPU | AI | Client | Gaming | Embedded | Revenue | Gross % | R&D | SG&A | SBC | Acq. amort. | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 29.61 | 33.24 | 10.73 | 3.13 | 5.35 | 82.06 | 54.49 | 13.41 | 6.75 | 3.43 | 2.33 | 18.79 | 0.33 | 3.53 | 14.94 |
| 2 | 39.85 | 40.51 | 11.56 | 3.28 | 6.12 | 101.31 | 54.97 | 16.40 | 8.00 | 4.13 | 2.20 | 24.96 | 0.41 | 4.71 | 19.84 |
| 3 | 49.88 | 44.21 | 12.59 | 3.85 | 7.07 | 117.61 | 55.71 | 18.74 | 8.84 | 4.60 | 1.97 | 31.37 | 0.45 | 5.99 | 24.93 |
| 4 | 58.19 | 41.76 | 13.38 | 4.34 | 7.91 | 125.57 | 56.17 | 19.73 | 9.11 | 4.71 | 1.73 | 35.25 | 0.48 | 6.87 | 27.90 |
| 5 | 64.81 | 40.26 | 14.06 | 4.45 | 8.64 | 132.23 | 56.44 | 20.50 | 9.26 | 4.76 | 1.63 | 38.49 | 0.52 | 7.46 | 30.51 |
| 6 | 70.16 | 41.01 | 14.71 | 4.52 | 9.30 | 139.70 | 56.27 | 21.37 | 9.75 | 5.03 | 1.49 | 40.97 | 0.55 | 8.11 | 32.31 |
| 7 | 72.96 | 41.54 | 14.96 | 4.45 | 9.67 | 143.58 | 55.91 | 21.68 | 9.99 | 5.17 | 1.34 | 42.10 | 0.58 | 8.30 | 33.21 |
| 8 | 77.37 | 43.68 | 15.66 | 4.59 | 10.29 | 151.58 | 55.47 | 22.59 | 10.52 | 5.46 | 1.19 | 44.34 | 0.61 | 8.93 | 34.79 |
| 9 | 80.33 | 45.08 | 16.12 | 4.69 | 10.72 | 156.94 | 55.01 | 23.07 | 10.86 | 5.65 | 0.78 | 45.97 | 0.64 | 9.19 | 36.14 |
| 10 | 83.02 | 46.44 | 16.59 | 4.82 | 11.12 | 161.98 | 54.52 | 23.49 | 11.18 | 5.83 | 0.65 | 47.17 | 0.67 | 9.40 | 37.09 |

| P | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner CF | PV | Closing WC | PP&E | Intangibles | Other op. net | Invested capital | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.35 | 3.83 | 10.62 | 1.81 | 1.38 | 4.41 | 4.03 | 25.52 | 6.15 | 14.60 | 6.01 | 85.24 | 8.50 | 76.74 |
| 2 | 4.80 | 4.13 | 2.37 | 2.15 | 0.44 | 16.45 | 13.76 | 27.89 | 7.67 | 12.39 | 8.16 | 89.08 | 8.95 | 80.13 |
| 3 | 5.04 | 4.12 | 0.75 | 2.43 | 0.26 | 22.93 | 17.54 | 28.63 | 8.73 | 10.42 | 10.59 | 91.35 | 9.21 | 82.14 |
| 4 | 4.94 | 4.21 | 0.00 | 2.58 | 0.21 | 26.26 | 18.37 | 28.63 | 9.74 | 8.69 | 13.17 | 93.20 | 9.42 | 83.78 |
| 5 | 4.93 | 4.23 | -0.43 | 2.91 | 0.21 | 28.94 | 18.52 | 28.20 | 10.66 | 7.06 | 16.08 | 94.98 | 9.63 | 85.35 |
| 6 | 4.92 | 4.44 | 0.94 | 3.13 | 0.42 | 29.13 | 17.05 | 29.14 | 11.67 | 5.58 | 19.21 | 98.57 | 10.04 | 88.53 |
| 7 | 4.81 | 4.54 | 0.18 | 3.27 | 0.37 | 30.40 | 16.27 | 29.32 | 12.73 | 4.24 | 22.48 | 101.75 | 10.41 | 91.34 |
| 8 | 4.79 | 4.76 | 0.97 | 3.52 | 0.51 | 30.85 | 15.10 | 30.29 | 13.88 | 3.06 | 26.00 | 106.20 | 10.93 | 95.27 |
| 9 | 4.45 | 4.90 | 0.38 | 3.70 | 0.52 | 32.13 | 14.38 | 30.67 | 15.11 | 2.28 | 29.70 | 110.74 | 11.45 | 99.28 |
| 10 | 4.38 | 5.02 | 0.27 | 3.89 | 0.56 | 32.85 | 13.45 | 30.94 | 16.40 | 1.63 | 33.59 | 115.54 | 12.01 | 103.53 |

### E | Host Migration

**$226.41 per share**, with unfloored equity of **$380.77 billion**. EPYC participates in the initial build, then loses incremental sockets and pricing power as other hosts qualify. AI content continues growing on funded projects, which gives this path more cash value than D even with weaker CPU economics and a lower terminal return on capital. The recurring cost of CPU compatibility and accelerator development limits the margin recovery. [AWS Graviton, instance portfolio][AWS] · [Microsoft Azure, Cobalt and merchant accelerator offerings][AZ] · [NVIDIA FY2027 Q3 release, Vera deployment highlights][NV]

| P | CPU | AI | Client | Gaming | Embedded | Revenue | Gross % | R&D | SG&A | SBC | Acq. amort. | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27.00 | 46.87 | 10.92 | 3.13 | 5.40 | 93.32 | 54.88 | 13.93 | 7.50 | 3.73 | 2.33 | 23.72 | 0.33 | 4.39 | 19.00 |
| 2 | 32.63 | 65.97 | 11.73 | 3.28 | 6.23 | 119.83 | 55.24 | 17.62 | 9.17 | 4.65 | 2.20 | 32.55 | 0.43 | 6.07 | 26.04 |
| 3 | 36.29 | 84.06 | 12.71 | 3.85 | 7.26 | 144.18 | 55.59 | 20.85 | 10.42 | 5.36 | 1.97 | 41.55 | 0.50 | 7.86 | 33.18 |
| 4 | 34.57 | 100.54 | 13.45 | 4.34 | 8.19 | 161.09 | 54.90 | 23.40 | 11.46 | 5.89 | 1.73 | 45.95 | 0.58 | 8.88 | 36.49 |
| 5 | 31.22 | 113.32 | 14.03 | 4.45 | 9.00 | 172.03 | 54.31 | 25.13 | 12.05 | 6.20 | 1.63 | 48.42 | 0.65 | 9.32 | 38.45 |
| 6 | 29.75 | 123.70 | 14.59 | 4.52 | 9.72 | 182.28 | 53.61 | 26.43 | 12.69 | 6.56 | 1.49 | 50.56 | 0.70 | 9.95 | 39.91 |
| 7 | 29.05 | 128.82 | 14.75 | 4.46 | 10.11 | 187.18 | 52.85 | 26.95 | 12.95 | 6.74 | 1.34 | 50.95 | 0.76 | 10.00 | 40.20 |
| 8 | 30.14 | 136.86 | 15.41 | 4.60 | 10.77 | 197.78 | 52.08 | 28.28 | 13.61 | 7.12 | 1.19 | 52.82 | 0.81 | 10.59 | 41.42 |
| 9 | 30.97 | 141.99 | 15.83 | 4.70 | 11.23 | 204.72 | 51.31 | 29.07 | 14.00 | 7.37 | 0.78 | 53.81 | 0.86 | 10.71 | 42.24 |
| 10 | 31.83 | 146.46 | 16.25 | 4.83 | 11.66 | 211.03 | 50.52 | 29.76 | 14.35 | 7.60 | 0.65 | 54.27 | 0.92 | 10.77 | 42.58 |

| P | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner CF | PV | Closing WC | PP&E | Intangibles | Other op. net | Invested capital | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.55 | 4.71 | 12.46 | 2.38 | 1.73 | 5.74 | 5.25 | 27.35 | 6.83 | 14.60 | 6.58 | 88.33 | 8.86 | 79.47 |
| 2 | 5.28 | 5.61 | 4.70 | 2.95 | 0.92 | 18.98 | 15.88 | 32.06 | 9.37 | 12.39 | 9.53 | 96.32 | 9.78 | 86.53 |
| 3 | 5.88 | 6.23 | 3.68 | 3.07 | 0.82 | 26.90 | 20.58 | 35.74 | 11.68 | 10.42 | 12.60 | 103.41 | 10.60 | 92.81 |
| 4 | 6.09 | 6.46 | 2.18 | 3.52 | 0.70 | 31.13 | 21.78 | 37.92 | 13.78 | 8.69 | 16.12 | 109.48 | 11.31 | 98.17 |
| 5 | 6.27 | 6.37 | 0.46 | 3.96 | 0.52 | 34.45 | 22.05 | 38.38 | 15.50 | 7.06 | 20.08 | 113.99 | 11.83 | 102.17 |
| 6 | 6.30 | 6.60 | 1.65 | 4.41 | 0.74 | 34.28 | 20.06 | 40.03 | 17.29 | 5.58 | 24.49 | 120.35 | 12.56 | 107.79 |
| 7 | 6.16 | 6.63 | 0.44 | 4.75 | 0.65 | 35.20 | 18.84 | 40.47 | 19.08 | 4.24 | 29.24 | 126.01 | 13.22 | 112.79 |
| 8 | 6.17 | 6.84 | 1.62 | 5.26 | 0.87 | 34.74 | 17.00 | 42.09 | 20.94 | 3.06 | 34.50 | 133.56 | 14.09 | 119.47 |
| 9 | 5.81 | 6.92 | 0.78 | 5.69 | 0.88 | 35.53 | 15.91 | 42.87 | 22.83 | 2.28 | 40.20 | 141.14 | 14.97 | 126.18 |
| 10 | 5.71 | 6.96 | 0.60 | 6.12 | 0.92 | 35.53 | 14.55 | 43.47 | 24.73 | 1.63 | 46.31 | 149.12 | 15.89 | 133.23 |

### F | Credit Restructuring

**$0.00 per share**, with an unfloored present value of **negative $2.18 billion, or negative $1.30 per share**. The middle distress case assumes a creditor-led realization at the end of P3 after failed refinancing and overlapping cash calls. All recovery amounts below are judgments. The timing is anchored by AMD’s first principal maturities in 2028 and 2029. Lease, guarantee, and supplier claims reflect modeled enforceable amounts after offsets where available. Sale proceeds allow for business-line IP and personnel assembled into viable operations, while equipment and contracts are recovered separately. The terms of the Intel cross-license and contract assignment limit what a buyer can assume transfers. The recovery pool contains the remaining cash and investments. [AMD Q3 2026 Form 10-Q, Notes 8–11][Q] · [Intel–AMD Patent Cross License, §§5 and 7][X86] · [Core Scientific FY2023 Form 10-K, Notes 3 and 17, restructuring mechanism comparison][CORZ]

| P3 proceeds | Amount | P3 senior claims and costs | Amount |
|---|---:|---|---:|
| Cash | 3.50 | Funded debt | 12.00 |
| Receivables and inventory recoveries | 4.80 | Lease and guarantee claims | 6.30 |
| PP&E and assignable contract recoveries | 2.50 | Suppliers and other claims | 4.70 |
| Strategic stakes | 2.10 | Taxes, fees, and administration | 1.75 |
| Product-line sales | 9.00 | | |
| **Total** | **21.90** | **Total** | **24.75** |

### Terminal and valuation bridge

P11 revenue and EBIT grow at \(g\) from P10, preserving the P10 margin. Interest uses P10 closing funded debt. P11 NOPAT is EBIT after the operating cash-tax calculation. P11 net investment is \(g/R\) times NOPAT, and net borrowing funds \(L\) of that amount. P11 owner cash flow is capitalized at \(r-g\), and all present values use the same 9.34% rate. Net excess assets are added once to each going-concern value. The return-based formula raises reinvestment above the detailed P10 cash schedule in every case. For example, B moves from **$12.68 billion** of P10 net investment to **$19.66 billion** in P11. This makes the terminal value depend on the assumed return on new capital even where the explicit working-capital build has slowed.

| ID | P10 growth | \(g\) | \(R\) | NOPAT reinvested | P11 revenue | P11 EBIT | P11 NOPAT | P11 net income | P11 net investment | P11 borrowing | P11 owner CF | Terminal value | PV terminal | PV P1–10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 4.394% | 3.00% | 16.00% | 18.750% | 526.48 | 215.83 | 172.55 | 170.99 | 32.35 | 3.74 | 142.38 | 2,245.72 | 919.53 | 505.20 |
| B | 3.537% | 2.75% | 11.00% | 25.000% | 298.72 | 98.46 | 78.66 | 77.69 | 19.66 | 2.27 | 60.30 | 915.00 | 374.65 | 274.60 |
| C | 3.233% | 2.50% | 10.50% | 23.810% | 153.93 | 45.21 | 36.06 | 35.44 | 8.59 | 0.99 | 27.84 | 407.06 | 166.67 | 121.48 |
| D | 3.208% | 2.50% | 12.00% | 20.833% | 166.03 | 48.35 | 38.57 | 38.00 | 8.04 | 0.93 | 30.90 | 451.72 | 184.96 | 148.47 |
| E | 3.085% | 2.25% | 9.34% | 24.090% | 215.78 | 55.49 | 44.29 | 43.50 | 10.67 | 1.23 | 34.07 | 480.47 | 196.73 | 171.89 |

## Material assumptions and evidence

### Opening cash, invested capital, and financing

| Assumption | Value and treatment | Outcomes and evidence |
|---|---|---|
| Latest invested capital | **$61.596 billion**. Operating WC excluding minimum cash $9.109 billion, minimum cash $4.000 billion, PP&E $3.929 billion, goodwill $25.470 billion, acquired intangibles $15.101 billion, and net other operating assets $3.987 billion. WC excludes a $0.100 billion loan to an investee. Other operating assets net operating lease and other liabilities and exclude financial holdings, deferred taxes, the legacy tax reserve, and the warrant liability. The funding bridge reconciles to $68.389 billion of book equity and $7.079 billion of carrying debt after those adjustments. | A–E. Financial amounts are sourced or derived. The cash floor and classifications are judgments. [AMD Q3 Form 10-Q, balance sheet and Notes 7–11 and 14–15][Q] |
| Post-balance-sheet cash | September liquidity **$15.776 billion**, plus **$0.600 billion** estimated ordinary cash generation through November 30, less the **$1.000 billion** October equity purchase, **$2.500 billion** Anthropic placement and **$1.350 billion** estimated Taalas closing cash, gives **$11.526 billion** of estimated valuation-date liquidity. The Meta identification is the inference documented in Weigh. The ordinary cash estimate uses 65/91 of forecast Q4 cash after cash taxes, capex, working capital, routine investment and $0.450 billion of modeled employee withholding for the full quarter. SBC is added back solely in this physical-cash bridge. | A–E. Closed deals and investment amounts other than Taalas cash are sourced. AMD’s November cash balance, Taalas closing cash and ordinary cash movement are unreported. [AMD Q3 Form 10-Q, Note 5 and MD&A, Liquidity][Q] · [AMD October 27 Meta release, investment paragraph][META] · [Anthropic Form 424B4, Liquidity, and November 20 closing release][ANT] [Anthropic closing release][AC] · [AMD November 23 Form S-3ASR, Selling Stockholders][S] |
| Excess assets | From estimated liquidity, reserve **$4.000 billion** for operations. No additional trapped cash is assumed given the lack of a quantified trapped balance. Add **$5.528 billion** of separate investment recovery value and subtract the **$0.905 billion** legacy tax reserve at carrying amount. Investment recovery assumptions are 100% of $0.248 billion unrestricted marketable holdings, 85% of $1.100 billion sale-restricted marketable holdings, 55% of $1.900 billion private stakes, 85% of $0.306 billion equity-method stakes, 90% of the $0.100 billion related loan, 95% of the $1.000 billion October stake, and 80% of the $2.500 billion Anthropic Class N position. The percentages are realization judgments against filed balances or transaction cost. | A–E. Investment income, gains, and related interest are excluded from forecast earnings. Realization and timing can differ materially from the asset marks used here. [AMD Q3 Form 10-Q, Notes 7–8 and 15][Q] · [Anthropic Form 424B4, private placement and share restrictions][ANT] |
| Acquisition capital and November opening balance | Use the announced **$8.200 billion** World Labs stock consideration and **$1.500 billion** Taalas upfront proxy. Allocate the combined amount to **$2.200 billion** of finite intangibles and **$7.500 billion** of goodwill. The closing cash estimate assigns $0.150 billion of Taalas upfront consideration to stock equivalents. Estimated November opening balances are WC **14.89**, PP&E **4.34**, goodwill **32.97**, intangibles **16.92**, and other net operating assets **4.20**, totaling **73.33**. Funded debt **7.13** and operating equity **66.21** finance it. | A–E. The deal bases are sourced. Purchase-price allocation and the cash/stock split are provisional model judgments. World Labs and Taalas contribute through product economics in their respective cases. Their stand-alone cash flows remain unverified. [AMD Q3 Form 10-Q, Note 5][Q] · [AMD November 16 Form 8-K/A, World Labs closing][WL] · [AMD November 23 Form S-3ASR, Taalas and World Labs closing shares][S] |
| Operating versus financing liabilities | Funded senior-note principal **$7.125 billion** is financing. Trade credit, accruals, subleases, operating lease liabilities and matched right-of-use assets, cloud capacity arrangements, and net supplier prepayments are operating. Contractual partner guarantees enter as modeled net operating cash costs when called. Finance leases fall in financing in principle and AMD describes them as immaterial, so there is no separate modeled balance. Deferred compensation is paired with its trust assets. The filings provide no separate material pension or asset-linked warehouse funding balance for this model. | A–E. Legacy tax reserve is treated separately in excess assets. Customer warrants are treated through forecast customer cost, with the historical warrant liability removed from operating capital. [AMD Q3 Form 10-Q, Notes 8–11 and 14–15][Q] |
| Incremental borrowing and interest | Net borrowing is **\(L\) times net investment**, including repayment when net investment is released, bounded by outstanding debt. Existing notes retain their opening coupons through the maturity year. Refinanced and incremental opening debt costs **5.50% A, 5.75% B, 7.00% C, 6.00% D, and 6.25% E**. The August fixed-rate issue ranged from 4.60% to 5.50%. The widest spread is in C, where first-year net borrowing of $1.82 billion is within the filed $5.0 billion undrawn revolver. The new borrowing assumptions depend on continued market access and operating coverage. | A–E. No new owner financing shares are issued. A negative owner cash flow is discounted as an existing-owner contribution at \(r\). [AMD Q3 Form 10-Q, Note 9 and MD&A, Liquidity][Q] |
| Distress proceeds and claims | F uses the P3 proceeds and claim schedule above. Product-line proceeds exclude the equipment, contracts, and stakes shown separately. The $6.30 billion lease and guarantee claim is below the sum of filed gross categories, reflecting the separately modeled enforceability, placement, and recoveries. | F. All recovery values are judgments. Common recovery turns positive only if net proceeds rise above claims. [AMD Q3 Form 10-Q, Notes 8–11][Q] · [Core Scientific FY2023 Form 10-K, Notes 3 and 17][CORZ] |

### Period 1 and revenue drivers

**Fiscal stub.** AMD uses a last-Saturday fiscal calendar. P1 takes **26/91** of Q4 FY2026 and **339/364** of FY2027. Subsequent annual periods blend the overlapping fiscal years by day count. The within-year timing convention approximates the quarterly shipping pattern and creates a small calendar effect in longer fiscal years. The Q4 revenue midpoint is **$17.000 billion**, using $6.500 billion CPU, $6.319 billion AI, $2.350 billion Client, $0.533 billion Gaming, and $1.298 billion Embedded. The mix matches management’s approximate Data Center step-up, Client and Gaming decline, and Embedded growth. The internal CPU and AI split is a judgment because AMD files Data Center as one segment. The $17.000 billion midpoint plus reported nine-month sales gives a **$52.166 billion** FY2026 reference. [AMD FY2025 Form 10-K, Note 2, Fiscal Year][K] · [AMD Q3 2026 Form 10-Q, Note 4][Q] · [AMD Q3 2026 Prepared Remarks, pp. 5–6 and 9][R]

**Q4 costs and cash assumptions.** Use management’s **55%** adjusted gross margin and **$3.750 billion** adjusted operating expenses, split **$2.500 billion** R&D and **$1.250 billion** overhead. Add **$0.560 billion** of SBC and the filed **$0.527 billion** acquired-amortization estimate. This gives **$4.513 billion** of modeled Q4 operating income. Q4 organic D&A is **$0.270 billion**, cash capex **$0.850 billion**, operating working-capital investment **$2.500 billion**, and routine other reinvestment **$0.300 billion**. These cash assumptions reflect the recent capex and inventory build and the disclosed ramp. Q4 normalized tax and interest are estimated at **$0.849 billion** and **$0.081 billion** respectively. The model uses normalized taxable earnings instead of the 13% non-GAAP convention and excludes the investment income that factors into management’s net-interest-and-other guidance. [AMD Q3 Prepared Remarks, pp. 8–9][R] · [AMD Q3 Form 10-Q, cash flows, Notes 6, 9 and 15][Q]

| ID | FY2027 CPU | FY2027 AI before warrant costs | Client | Gaming | Embedded | Total before warrant costs | What changes versus AMD’s November outlook |
|---|---:|---:|---:|---:|---:|---:|---|
| A | 34.50 | 58.50 | 12.20 | 3.50 | 5.80 | 114.50 | Repeat funded deployments put sales above the threshold implied by management’s greater-than-80% consolidated growth outlook. |
| B | 29.00 | 50.00 | 10.90 | 3.20 | 5.40 | 98.50 | Broadly consistent with consolidated growth guidance. The mix allows for a slower CPU ramp and continued contestability of accelerator orders. |
| C | 25.00 | 33.50 | 10.50 | 3.10 | 5.10 | 77.20 | Financing and acceptance delays push a material share of the expected AI step-up out of FY2027. |
| D | 29.80 | 34.50 | 10.80 | 3.20 | 5.35 | 83.65 | Funded projects go ahead, with less AMD accelerator content. EPYC retains much of the early ramp. |
| E | 27.00 | 49.30 | 11.00 | 3.20 | 5.40 | 95.90 | Early AI remains close to management’s consolidated growth outlook. Host migration changes the CPU path as competing platforms reach later refreshes. |

The FY2027 starting amounts and the annual changes below are judgments. Near-term CPU growth reflects EPYC deployments and product mix. AI growth reflects customer allocation, AMD content per deployment, and paid delivery. By mid-forecast, replacement cycles and competition matter more than the initial installation wave. Client assumes a difficult PC market with AMD’s product and channel gains offsetting some of the weakness. Gaming’s temporary pickup reflects a new console cycle. Embedded growth rolls from design-win conversion toward repeat production and mature end-market growth. [AMD Q3 Prepared Remarks, pp. 1–6][R] · [AMD Q3 Form 10-Q, MD&A by segment][Q] · [HPE FY2026 Q4 transcript, Helios orders and input costs][HPE] · [Gartner Q3 2026 PC shipments release, Table 1][G] · [Xbox Wire, Project Helix section][XB]

**Annual fiscal revenue growth inputs, FY2028 through FY2036, in percent**

| ID | CPU | AI | Client | Gaming | Embedded |
|---|---|---|---|---|---|
| A | 46 / 30 / 23 / 17 / 12 / 8.5 / 6 / 4.5 / 3.7 | 67 / 43 / 31 / 22 / 15 / 10.5 / 7.5 / 5.3 / 4.2 | 13 / 10.5 / 9 / 7 / 6 / 5 / 4.3 / 3.8 / 3.4 | 8 / 23 / 16 / 4 / 2.5 / 1 / 2.5 / 3 / 3 | 23 / 19 / 15.5 / 13 / 10 / 8 / 6 / 5 / 4.2 |
| B | 42 / 25.5 / 17.5 / 12 / 8.5 / 6.5 / 5 / 3.8 / 3.2 | 45 / 29 / 19.5 / 13.5 / 9.5 / 6.5 / 4.9 / 4 / 3.2 | 10 / 8.5 / 7 / 6 / 5 / 4.3 / 3.6 / 3.2 / 2.9 | 5 / 19 / 13.5 / 2.5 / 1.4 / 0.8 / 1.5 / 2.5 / 2.5 | 19 / 15.3 / 12.5 / 10 / 8.2 / 6.5 / 5.5 / 4.3 / 3.7 |
| C | 10 / 14 / 17 / 10.5 / 7.6 / 5.8 / 4.3 / 3.6 / 2.9 | -12 / 19 / 25 / 15 / 10.5 / 7.2 / 5 / 3.9 / 2.9 | 6.5 / 8.3 / 7 / 5.2 / 4.4 / 3.7 / 3.2 / 2.9 / 2.6 | 2.5 / 16 / 11 / 2 / 0 / 0 / 1.5 / 2.2 / 2.4 | 14 / 15.5 / 13.2 / 9.6 / 8 / 6.5 / 5 / 4 / 3.3 |
| D | 38 / 23 / 16 / 11 / 7.7 / 6 / 4.3 / 3.6 / 3 | 22 / 6 / -7 / -3.5 / 2 / 3.5 / 3.5 / 3 / 2.7 | 9 / 7.4 / 6 / 5 / 4.3 / 3.7 / 3 / 2.8 / 2.6 | 4 / 17 / 12 / 2 / 1.2 / 0.4 / 1.5 / 2.2 / 2.4 | 17 / 14 / 11.5 / 9 / 7.2 / 6 / 4.7 / 3.9 / 3.4 |
| E | 24 / 9 / -6 / -10 / -4.5 / 0 / 2.3 / 2.6 / 2.5 | 40 / 24.5 / 18.5 / 12 / 8.5 / 6.1 / 4.5 / 3.5 / 2.8 | 8.5 / 6.9 / 5.6 / 4.2 / 3.6 / 3.2 / 2.8 / 2.5 / 2.4 | 4 / 17 / 12 / 2 / 1.2 / 0.5 / 1.6 / 2.2 / 2.4 | 18 / 15 / 12.5 / 9.6 / 7.6 / 6 / 4.8 / 4 / 3.5 |

### Margins, reinvestment, and tax

The historical starting points are AMD’s **49.52% FY2025 GAAP gross margin**, **53.72% trailing gross margin**, and **17.72% trailing operating margin**. Q3 2026 adjusted gross margin was **56%** and adjusted operating expenses were approximately **$3.6 billion**. CPU and Embedded lead the assumed product margins because volume spreads reusable design costs and because qualified Embedded programs retain repeat sales. Gaming carries a lower margin due to semi-custom economics. Accelerator gross margins account for HBM, advanced packaging, competitive pricing, and the amount of platform content supplied by AMD. HPE’s costs and vendor pricing illustrate system-ramp pressure. Its own margin earns on a different portion of the sale. AMD’s Financial Analyst Day target was above 35% **non-GAAP** operating margin over three to five years. A requires stronger economics and is the main exposure to that assumption. [AMD FY2025 Form 10-K, Items 7–8][K] · [AMD Q3 Form 10-Q, segment MD&A][Q] · [AMD Q3 Prepared Remarks, pp. 7–9][R] · [AMD Financial Analyst Day release, Long-Term Growth Targets][FAD] · [HPE FY2026 Q4 transcript, CFO outlook and analyst Q&A][HPE]

The following judgments are input anchors at **P1 / P3 / P5 / P10**, in percent. Intermediate years interpolate linearly. For P1 the anchors apply to the FY2027 slice, with Q4 on its own guidance basis. Product margin inputs precede warrant and idle costs and the separately shown SBC and acquired amortization.

| ID | CPU gross | AI gross | Client gross | Gaming gross | Embedded gross |
|---|---|---|---|---|---|
| A | 65.0 / 67.0 / 67.7 / 65.8 | 56.0 / 60.1 / 61.2 / 59.2 | 49.0 / 50.3 / 51.0 / 50.0 | 35.0 / 36.5 / 37.2 / 36.5 | 67.5 / 69.5 / 70.5 / 69.2 |
| B | 63.8 / 65.1 / 65.0 / 62.5 | 54.0 / 56.0 / 55.3 / 51.3 | 47.5 / 49.0 / 49.5 / 47.7 | 33.8 / 35.3 / 35.8 / 34.5 | 66.6 / 68.6 / 69.2 / 67.7 |
| C | 60.5 / 61.4 / 63.0 / 61.1 | 47.8 / 47.4 / 52.0 / 49.3 | 45.9 / 47.3 / 48.4 / 47.1 | 31.8 / 33.4 / 34.5 / 33.8 | 64.8 / 66.8 / 67.9 / 66.7 |
| D | 64.0 / 65.4 / 65.0 / 60.5 | 50.5 / 47.8 / 45.0 / 45.4 | 47.4 / 48.2 / 48.9 / 47.2 | 33.6 / 34.8 / 35.3 / 34.3 | 66.3 / 68.1 / 69.3 / 67.7 |
| E | 62.8 / 60.1 / 55.3 / 52.7 | 53.5 / 55.2 / 54.6 / 49.8 | 47.4 / 48.0 / 47.1 / 45.4 | 33.6 / 34.5 / 35.0 / 34.2 | 66.2 / 68.2 / 69.0 / 67.6 |

Operating expense and reinvestment anchors below use sales before modeled warrant costs. R&D and overhead scale with the needed engineering and commercial footprint, with less leverage in C–E. Closing core WC excludes the operating cash reserve. That reserve is the greater of **$4.000 billion or 3% of revenue**. C’s working-capital peak reflects commitments made before financing clears. The subsequent WC declines reflect inventory, receivables and supplier prepayments releasing faster than they are replaced. Depreciation is capped at 50% of opening PP&E plus half current capex, and acquired amortization follows the separate schedule below. Routine other reinvestment pays for technology, capacity rights and necessary ecosystem investment, net of assumed recoveries. It builds net other operating assets in the roll. AMD’s trailing cash capex of **$2.067 billion**, cash-flow working-capital investment of **$4.164 billion**, and purchases of long-term investments of **$1.152 billion** anchor the starting magnitude. Higher sales, systems requirements, and partner support cause the forecast to exceed these historical dollars. The economic split between recurring operating rights and financial stakes is a model judgment. [AMD FY2025 Form 10-K, cash flows and Technology License Purchases risk][K] · [AMD Q3 Form 10-Q, cash flows, Notes 6 and 11, and MD&A][Q] · [Broadcom Q3 FY2026 Form 10-Q, AI XPV Platform][AV]

| ID | R&D ex SBC | SG&A ex SBC | SBC | Capex | Organic D&A | Core WC stock | Routine other reinv. |
|---|---|---|---|---|---|---|---|
| A | 13.4 / 11.3 / 10.7 / 11.0 | 7.1 / 5.6 / 5.0 / 5.4 | 3.4 / 3.1 / 2.8 / 3.0 | 5.5 / 5.2 / 4.4 / 3.8 | 2.3 / 2.8 / 2.9 / 2.6 | 25.5 / 23.0 / 21.1 / 19.3 | 1.6 / 2.3 / 3.1 / 3.4 |
| B | 14.1 / 12.0 / 11.4 / 11.9 | 7.7 / 6.3 / 6.0 / 6.4 | 3.7 / 3.4 / 3.2 / 3.4 | 5.0 / 4.6 / 4.1 / 3.5 | 2.3 / 2.7 / 2.7 / 2.4 | 24.7 / 21.8 / 19.6 / 17.9 | 1.4 / 2.0 / 2.7 / 3.1 |
| C | 16.1 / 15.8 / 13.7 / 13.4 | 8.9 / 8.1 / 7.1 / 7.1 | 4.5 / 4.1 / 3.6 / 3.6 | 4.6 / 3.2 / 3.4 / 3.3 | 2.9 / 3.1 / 2.7 / 2.4 | 34.1 / 27.2 / 21.2 / 17.6 | 1.2 / 1.2 / 2.4 / 2.7 |
| D | 16.3 / 15.9 / 15.5 / 14.5 | 8.2 / 7.5 / 7.0 / 6.9 | 4.2 / 3.9 / 3.6 / 3.6 | 4.6 / 3.5 / 3.2 / 3.1 | 2.5 / 2.6 / 2.5 / 2.3 | 26.0 / 20.9 / 18.3 / 16.1 | 1.4 / 1.8 / 2.2 / 2.4 |
| E | 14.8 / 14.4 / 14.6 / 14.1 | 8.0 / 7.2 / 7.0 / 6.8 | 4.0 / 3.7 / 3.6 / 3.6 | 5.0 / 4.3 / 3.7 / 3.3 | 2.4 / 2.7 / 2.7 / 2.4 | 24.8 / 21.7 / 19.3 / 17.6 | 1.5 / 1.9 / 2.3 / 2.9 |

| ID | Warrant contra-revenue, P1–P5 | Net idle and guarantee costs, P1–P5 | Additional cash reinvestment, P1–P5 |
|---|---|---|---|
| A | 1.250 / 1.500 / 1.100 / 0.550 / 0.100 | 0.075 / 0.060 / 0.030 / 0 / 0 | 1.600 / 1.510 / 0.550 / 0.180 / 0 |
| B | 0.850 / 0.950 / 0.750 / 0.350 / 0.100 | 0.175 / 0.150 / 0.075 / 0 / 0 | 1.100 / 1.150 / 0.350 / 0.080 / 0 |
| C | 0.500 / 0.200 / 0.350 / 0.150 / 0 | 0.650 / 1.600 / 0.850 / 0.300 / 0.110 | 0.450 / 0.550 / 0.250 / 0.090 / 0 |
| D | 0.700 / 0.550 / 0.250 / 0.100 / 0 | 0.320 / 0.480 / 0.330 / 0.180 / 0.055 | 0.630 / 0.520 / 0.310 / 0.070 / 0 |
| E | 0.850 / 0.850 / 0.600 / 0.300 / 0.100 | 0.150 / 0.220 / 0.180 / 0.100 / 0.050 | 0.950 / 0.900 / 0.320 / 0.130 / 0 |

These three schedules are judgments, with zero in P6–P10. The warrant schedule uses the filed **$4.500 billion** unrecognized grant-date customer cost as its ceiling. Additional cash reinvestment covers net milestone-dependent customer support and deal payments, including potential Taalas consideration, with no separately credited residual value for those expenditures. The idle-cost schedule captures incremental operating losses after partner offsets. Regular supplier purchases are reflected in cost of sales, inventory and prepayments. **The fixed diluted count leaves actual future share issuance from the OpenAI and Meta warrants and Taalas earn-outs outside the denominator.** Grant-date customer cost is the proxy used here. The fully vested equity claim could be materially larger, especially in A. [AMD Q3 Form 10-Q, Notes 2, 5, 11 and 14][Q] · [AMD November 23 Form S-3ASR, warrant and Taalas sections][S] · [Anthropic Form 424B4, AMD equity commitment][ANT]

- **Amortization, A–E.** Use AMD’s existing intangible schedule of $0.527 billion for the rest of FY2026 and $2.042 / $1.929 / $1.697 / $1.457 billion for FY2027–2030. Allocate $1.350 / $1.210 / $1.060 / $0.910 / $0.775 / $0.650 billion to the six following modeled years from AMD’s filed longer tail. The estimated $2.200 billion of new finite intangibles amortizes over eight years. Both kinds enter D&A and are added back in owner cash flow. Employee SBC stays in earnings. [AMD Q3 Form 10-Q, Note 6, Future Annual Amortization][Q]
- **Cash tax, A–E.** The P1–P10 normalized tax-rate inputs are **17.5%, 18%, 18.5%, 19%, 19%, 19.5%, 19.5%, 20%, 20%, and 20%**. Taxable income adds back **80%** of acquired-intangible amortization, a judgment given the tax basis of the acquired assets. Incremental usable legacy credits and losses reduce modeled cash tax by **$25 million, $25 million, and $20 million** in P1–P3. The anchor is the 21% U.S. federal statutory rate, $884 million of FY2025 cash taxes and $833 million for 9M2026, with recurring research and foreign-derived deductions and a smaller assumed benefit as earnings grow. The model removes large discrete GAAP benefits. FY2025 disclosed $94 million federal and $367 million state NOLs, $6 million federal credits, $848 million state credits and $678 million in Canadian carryforwards, alongside a substantial valuation allowance. Jurisdictional utilization and the November remaining balances are unverified. [AMD FY2025 Form 10-K, Note 17, rate reconciliation, carryforwards and cash taxes][K] · [AMD Q3 Form 10-Q, cash-flow supplemental information and Note 15][Q]
- **Owner cash and balance check, A–E.** Net investment is cash capex less D&A plus the change in operating WC plus other reinvestment. Owner cash flow subtracts net investment from normalized net income and adds net borrowing. Closing PP&E adds capex and subtracts organic D&A. Intangibles decline by amortization. Other operating assets add modeled other reinvestment. Closing operating equity adds net income and subtracts owner cash flow, including the implied owner contribution in a deficit year. The model reconciles closing invested capital to closing debt plus operating equity in each year.
- **Terminal growth and return.** The \(g\) values are long-run nominal growth judgments, allowing modest real growth above or around the Federal Reserve’s 2% inflation objective. A earns an incremental return premium on retained AI workloads. B and C earn smaller premiums on the remaining x86, Zen and Embedded economics. D has the largest relative exposure to retained CPU economics among B–D. E’s remaining qualified Embedded business is too small to lift the consolidated \(R\) above \(r\). Using normalized EBIT after a common 18% tax and closing book equity plus face debt less liquid assets, AMD’s derived historical ROIC is **0.62% FY2023, 3.16% FY2024, 6.09% FY2025, and 10.56% trailing September 2026**. The corresponding normalized EBIT inputs are **$0.401 / $2.086 / $4.134 / $7.690 billion** and capital is **$52.619 / $54.186 / $55.697 / $59.738 billion**. Broadcom’s **27.53%** derived comparison annualizes nine-month EBIT of $35.306 billion and uses a 20% tax against $99.690 billion equity plus $61.079 billion debt less $23.975 billion cash. It includes infrastructure software and captures a strong cycle. Its return is a scale benchmark, with AMD’s own capital record anchoring the smaller premiums. [AMD FY2023 and FY2025 Forms 10-K, statements and MD&A][K23] [AMD FY2025 Form 10-K][K] · [AMD Q3 Form 10-Q, balance sheet and operations][Q] · [Broadcom Q3 FY2026 Form 10-Q, balance sheet and MD&A, Total Operating Income and Liquidity][AV] · [Federal Reserve July 2026 Monetary Policy Report, policy objective][FED]
- **Sensitivity convention.** Discount-rate cases change \(r\) throughout and also change \(R\) for E. The no-new-borrowing case keeps refinancing of existing obligations and permits repayments when investment is released. The ratio-hold case freezes P5 operating margin, capex/revenue, total D&A/revenue, and closing operating WC/revenue for P6–P10. P5 anchors in that order are **43.349% / 4.401% / 3.367% / 24.106% A**, **36.671% / 4.102% / 3.433% / 22.609% B**, **30.004% / 3.400% / 4.095% / 24.633% C**, **29.109% / 3.200% / 3.729% / 21.325% D**, and **28.146% / 3.702% / 3.646% / 22.311% E**. The terminal formula continues to determine net investment.

[TSY]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[ERP]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[Q]: https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm
[K]: https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm
[K23]: https://www.sec.gov/Archives/edgar/data/2488/000000248824000012/amd-20231230.htm
[S]: https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-472370/d171551ds3asr.htm
[WL]: https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-462340/d105780d8ka.htm
[R]: https://newsroom.amd.com/documents/2026/11/84f4476b-f064-4f0f-957c-fe484853e178.pdf?download=1
[OCI]: https://blogs.oracle.com/cloud-infrastructure/amd-helios-oci-ai-infrastructure
[META]: https://ir.amd.com/news-events/press-releases/detail/1302/amd-and-meta-advance-strategic-partnership-to-power-metas-superintelligence-infrastructure
[FAD]: https://ir.amd.com/news-events/press-releases/detail/1266/amd-unveils-strategy-to-lead-the-1-trillion-compute-market-and-accelerate-next-phase-of-growth
[AZ]: https://azure.microsoft.com/en-us/blog/unleashing-innovation-the-new-era-of-compute-powering-azure-ai-solutions/
[ANT]: https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm
[AC]: https://www.anthropic.com/news/ipo-close
[GOOG]: https://cloud.google.com/blog/topics/ai-infrastructure/tpu-8tx-and-tpu-8i-max?hl=en
[AV]: https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm
[NV]: https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx
[OA]: https://openai.com/index/jalapeno-first-results/
[AWS]: https://aws.amazon.com/ec2/graviton/
[X86]: https://www.sec.gov/Archives/edgar/data/2488/000119312509236705/dex102.htm
[CORZ]: https://www.sec.gov/Archives/edgar/data/1839341/000162828024010682/core-20231231.htm
[HPE]: https://investors.hpe.com/~/media/Files/H/HP-Enterprise-IR/documents/q4-2026/q4-2026-earnings-transcript.pdf
[G]: https://www.gartner.com/en/newsroom/press-releases/2026-10-12-gartner-says-worldwide-pc-shipments-declined-22-point-4-percent-in-third-quarter-of-2026-as-component-cost-inflation-raised-asps
[XB]: https://news.xbox.com/en-us/2026/03/11/project-helix-building-next-generation-of-xbox/
[FED]: https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-summary.htm

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 40.994% | Retained AI workloads and AMD component content support gross margin even after competition and recurring platform expense. | Outcome-dependent qualification across successive AI generations, plus x86, Zen and structural Embedded design retention. | **16.00%** | AMD trailing 10.56% and Broadcom 27.53%. Stronger platform retention supports a premium to AMD’s current result, with durable economics well below the peer comparison. [AMD Q3 Form 10-Q][Q] · [Broadcom Q3 Form 10-Q][AV] |
| B | 32.959% | CPU and Embedded mix plus recurring AI sales spread fixed costs. Competitive bids and recurring support limit the margin retained. | x86 and Zen across material CPU sales and structural Embedded design retention. | **11.00%** | Close to AMD’s trailing 10.56% operating return. The business retains selective CPU and Embedded protection. [AMD FY2025 Form 10-K, business and segment results][K] · [AMD Q3 Form 10-Q, MD&A][Q] |
| C | 29.372% | Recovered utilization and resized operating costs yield a viable margin, with weaker accelerator economics and more overhead per sale. | Surviving x86 and Embedded protection on a smaller business. | **10.50%** | AMD trailing 10.56%, with a smaller premium over \(r\) to reflect continuing financing and deployment friction. [AMD Q3 Form 10-Q, segment MD&A and Note 11][Q] |
| D | 29.122% | Greater EPYC weight supports gross margin. Lower accelerator scale and defensive R&D absorb much of that improvement. | x86 and Zen protect a relatively larger part of revenue, alongside structural Embedded programs. | **12.00%** | AMD trailing 10.56% and a low premium relative to Broadcom’s 27.53% comparison. Google TPU with EPYC supports the independence of the CPU opportunity. [Broadcom Q3 Form 10-Q][AV] · [Google Cloud, TPU 8tx][GOOG] |
| E | 25.717% | Lower CPU pricing and lost host volume leave more fixed engineering cost per sale. Competitive accelerators retain volume. | Embedded qualification persists. Its scope is too narrow to support a consolidated return premium after host migration. | **9.34%** | None at \(r\). |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $1,037.43 | $721.92 | $835.98 | $890.99 |
| B | $467.64 | $338.50 | $382.88 | $424.53 |
| C | $210.94 | $154.47 | $174.54 | $180.86 |
| D | $241.51 | $178.64 | $201.46 | $205.28 |
| E | $259.25 | $200.43 | $220.94 | $240.71 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Qualified Platform | 0.25 | $854.37 |
| B | Merchant Supplier | 0.35 | $393.28 |
| C | Financing Bottleneck | 0.15 | $178.56 |
| D | Accelerator Displacement | 0.15 | $205.48 |
| E | Host Migration | 0.08 | $226.41 |
| F | Credit Restructuring | 0.02 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$426.96** |