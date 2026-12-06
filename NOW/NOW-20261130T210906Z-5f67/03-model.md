**Constants** | **r = 0.0934 = 0.0493 + 0.0441** | U.S. Treasury nominal 10-year par yield, November 30, 2026 | Damodaran implied U.S. ERP, trailing 12 months with adjusted payout, November 1, 2026 | Valuation date November 30, 2026 | **1,045.986 million diluted NOW shares** | **$8.895607 billion excess assets** | **L = 7,600 / 12,071.93 = 0.6295596478773485…** | Schedules in USD billions, values in USD per share. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [ServiceNow, September 2026 Form 10-Q, balance sheet and Notes 11 and 16](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

## Outcome schedules and values

Sources were retrieved November 30, 2026. Forecast inputs are judgments unless identified as filed or guidance. The schedule figures are derived. P1 ends November 30, 2027, and P10 ends November 30, 2036. Figures are rounded for display. The [PowerShell model](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261130T210906Z-5f67/workings/03-model-dcf.ps1) uses decimal arithmetic, checks the November opening balance and every annual balance sheet, and prints the detailed schedules with `-Full`.

### A — Core Retention

**$69.35 per share**, also $69.35 unfloored. PV of explicit owner cash flow is **$27.22 billion**, PV of terminal value is **$36.43 billion**, and equity value including excess assets is **$72.54 billion**. Core renewals and module sales support growth while adjacent spending remains contested. Margin rises through P6 as the acquisition amortization runs off and sales expense grows more slowly than revenue. It then falls to **21.32%** as competition and ongoing product investment absorb some of that leverage.

| A income and owner cash flow | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Subscription revenue | 18.42 | 21.18 | 23.94 | 26.62 | 29.15 | 31.42 | 33.46 | 35.20 | 36.68 | 37.96 |
| Services and other revenue | 0.48 | 0.52 | 0.56 | 0.59 | 0.62 | 0.65 | 0.68 | 0.70 | 0.73 | 0.75 |
| **Revenue** | **18.90** | **21.70** | **24.49** | **27.21** | **29.77** | **32.07** | **34.14** | **35.91** | **37.41** | **38.71** |
| Revenue growth | 18.39% | 14.82% | 12.86% | 11.08% | 9.40% | 7.74% | 6.45% | 5.18% | 4.19% | 3.49% |
| Gross profit before purchased amortization | 14.41 | 16.74 | 19.09 | 21.33 | 23.39 | 25.18 | 26.71 | 27.93 | 28.91 | 29.77 |
| Sales and marketing | 5.79 | 6.40 | 6.98 | 7.48 | 7.98 | 8.53 | 9.08 | 9.59 | 10.06 | 10.49 |
| R&D | 4.14 | 4.58 | 5.05 | 5.50 | 5.92 | 6.41 | 6.90 | 7.32 | 7.71 | 8.01 |
| G&A | 1.49 | 1.63 | 1.79 | 1.93 | 2.08 | 2.24 | 2.39 | 2.51 | 2.66 | 2.75 |
| Purchased intangible amortization | 0.78 | 0.75 | 0.73 | 0.70 | 0.41 | 0.30 | 0.20 | 0.18 | 0.22 | 0.26 |
| **Normalized EBIT** | **2.22** | **3.39** | **4.54** | **5.71** | **7.00** | **7.70** | **8.15** | **8.33** | **8.27** | **8.25** |
| EBIT margin | 11.74% | 15.60% | 18.53% | 20.99% | 23.51% | 24.00% | 23.86% | 23.19% | 22.10% | 21.32% |
| Interest expense | 0.34 | 0.31 | 0.27 | 0.23 | 0.27 | 0.26 | 0.26 | 0.27 | 0.30 | 0.32 |
| Tax provision | 0.47 | 0.77 | 1.07 | 1.37 | 1.68 | 1.86 | 1.97 | 2.01 | 1.99 | 1.98 |
| **Net income to common** | **1.41** | **2.31** | **3.20** | **4.11** | **5.05** | **5.58** | **5.91** | **6.04** | **5.98** | **5.95** |
| D&A | 1.66 | 1.75 | 1.86 | 1.96 | 1.80 | 1.83 | 1.84 | 1.94 | 2.05 | 2.16 |
| Capex | 0.85 | 1.04 | 1.22 | 1.41 | 1.61 | 1.73 | 1.84 | 1.94 | 2.02 | 2.09 |
| Working-capital investment | -0.52 | -0.82 | -0.85 | -0.83 | -0.75 | -0.62 | -0.56 | -0.41 | -0.40 | -0.27 |
| Other reinvestment, net | 0.20 | 0.29 | 0.40 | 0.52 | 0.64 | 0.74 | 0.85 | 1.01 | 1.12 | 1.20 |
| Net borrowing | -0.71 | -0.78 | -0.68 | -0.53 | -0.19 | 0.01 | 0.19 | 0.38 | 0.43 | 0.54 |
| **Owner cash flow** | **1.82** | **2.77** | **3.60** | **4.42** | **5.16** | **5.57** | **5.80** | **5.82** | **5.72** | **5.63** |

| A closing operating balance sheet | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Working-capital assets | 6.84 | 7.83 | 8.79 | 9.74 | 10.63 | 11.45 | 12.15 | 12.78 | 13.28 | 13.74 |
| Net PP&E | 2.26 | 2.47 | 2.77 | 3.15 | 3.60 | 4.04 | 4.52 | 4.99 | 5.48 | 5.98 |
| Net intangibles | 2.75 | 2.09 | 1.49 | 0.97 | 0.79 | 0.75 | 0.87 | 1.09 | 1.32 | 1.55 |
| Goodwill | 10.07 | 10.15 | 10.26 | 10.40 | 10.58 | 10.80 | 11.06 | 11.38 | 11.75 | 12.15 |
| **Total operating assets** | **23.88** | **24.45** | **25.18** | **26.10** | **27.43** | **28.89** | **30.45** | **32.08** | **33.67** | **35.27** |
| Working-capital liabilities | 11.64 | 13.46 | 15.26 | 17.03 | 18.66 | 20.11 | 21.37 | 22.41 | 23.31 | 24.04 |
| Financing debt | 6.89 | 6.11 | 5.43 | 4.90 | 4.71 | 4.72 | 4.90 | 5.28 | 5.72 | 6.25 |
| Total liabilities | 20.02 | 21.05 | 22.18 | 23.42 | 24.86 | 26.31 | 27.76 | 29.17 | 30.51 | 31.78 |
| **Operating common equity** | **3.86** | **3.40** | **3.00** | **2.69** | **2.57** | **2.58** | **2.69** | **2.91** | **3.17** | **3.48** |

### B — Workflow Consolidation

**$126.85 per share**, also $126.85 unfloored. PV of explicit owner cash flow is **$43.83 billion**, PV of terminal value is **$79.96 billion**, and equity value including excess assets is **$132.68 billion**. Paid execution and broader deployments keep growth elevated in P2–P3. Reuse of integrations and account relationships reduces selling and implementation costs relative to sales. Gross margin eases after P6 as cloud delivery and pricing competition continue, leaving **27.13%** EBIT margin in P10.

| B income and owner cash flow | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Subscription revenue | 19.00 | 23.08 | 27.77 | 32.77 | 37.94 | 42.95 | 47.68 | 51.87 | 55.45 | 58.34 |
| Services and other revenue | 0.50 | 0.56 | 0.63 | 0.69 | 0.75 | 0.80 | 0.85 | 0.89 | 0.93 | 0.96 |
| **Revenue** | **19.50** | **23.65** | **28.40** | **33.46** | **38.69** | **43.76** | **48.53** | **52.77** | **56.38** | **59.30** |
| Revenue growth | 22.12% | 21.28% | 20.10% | 17.82% | 15.64% | 13.08% | 10.91% | 8.73% | 6.85% | 5.17% |
| Gross profit before purchased amortization | 14.86 | 18.30 | 22.34 | 26.73 | 31.18 | 35.31 | 39.10 | 42.33 | 44.97 | 47.08 |
| Sales and marketing | 6.06 | 6.98 | 7.95 | 8.87 | 9.87 | 10.94 | 12.04 | 13.09 | 14.04 | 14.82 |
| R&D | 4.34 | 5.01 | 5.79 | 6.56 | 7.35 | 8.31 | 9.32 | 10.29 | 11.11 | 11.80 |
| G&A | 1.52 | 1.75 | 1.99 | 2.24 | 2.44 | 2.76 | 3.06 | 3.38 | 3.66 | 3.85 |
| Purchased intangible amortization | 0.78 | 0.76 | 0.76 | 0.74 | 0.46 | 0.38 | 0.32 | 0.34 | 0.42 | 0.51 |
| **Normalized EBIT** | **2.16** | **3.80** | **5.85** | **8.32** | **11.06** | **12.92** | **14.36** | **15.24** | **15.74** | **16.09** |
| EBIT margin | 11.09% | 16.06% | 20.60% | 24.87% | 28.57% | 29.52% | 29.60% | 28.87% | 27.92% | 27.13% |
| Interest expense | 0.34 | 0.30 | 0.26 | 0.21 | 0.23 | 0.22 | 0.22 | 0.24 | 0.27 | 0.31 |
| Tax provision | 0.46 | 0.88 | 1.40 | 2.03 | 2.71 | 3.17 | 3.54 | 3.75 | 3.87 | 3.94 |
| **Net income to common** | **1.37** | **2.63** | **4.19** | **6.08** | **8.12** | **9.52** | **10.61** | **11.25** | **11.60** | **11.83** |
| D&A | 1.69 | 1.85 | 2.06 | 2.31 | 2.32 | 2.53 | 2.75 | 2.98 | 3.24 | 3.48 |
| Capex | 0.93 | 1.23 | 1.56 | 1.91 | 2.28 | 2.63 | 2.91 | 3.11 | 3.27 | 3.38 |
| Working-capital investment | -0.82 | -1.18 | -1.46 | -1.58 | -1.58 | -1.38 | -1.24 | -0.97 | -0.77 | -0.49 |
| Other reinvestment, net | 0.30 | 0.44 | 0.60 | 0.81 | 1.08 | 1.31 | 1.55 | 1.82 | 2.03 | 2.25 |
| Net borrowing | -0.81 | -0.86 | -0.86 | -0.74 | -0.33 | 0.02 | 0.30 | 0.62 | 0.81 | 1.05 |
| **Owner cash flow** | **1.84** | **3.13** | **4.70** | **6.52** | **8.31** | **9.51** | **10.43** | **10.89** | **11.12** | **11.22** |

| B closing operating balance sheet | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Working-capital assets | 7.10 | 8.63 | 10.37 | 12.21 | 14.08 | 15.97 | 17.71 | 19.31 | 20.64 | 21.76 |
| Net PP&E | 2.32 | 2.65 | 3.13 | 3.73 | 4.47 | 5.30 | 6.17 | 7.07 | 7.97 | 8.86 |
| Net intangibles | 2.80 | 2.21 | 1.68 | 1.25 | 1.21 | 1.36 | 1.68 | 2.11 | 2.56 | 3.02 |
| Goodwill | 10.11 | 10.25 | 10.43 | 10.69 | 11.04 | 11.47 | 11.99 | 12.62 | 13.33 | 14.13 |
| **Total operating assets** | **24.29** | **25.64** | **27.47** | **29.72** | **32.64** | **35.94** | **39.40** | **42.96** | **46.34** | **49.62** |
| Working-capital liabilities | 12.21 | 14.92 | 18.12 | 21.55 | 25.00 | 28.27 | 31.25 | 33.82 | 35.92 | 37.54 |
| Financing debt | 6.79 | 5.94 | 5.08 | 4.34 | 4.00 | 4.02 | 4.32 | 4.94 | 5.75 | 6.80 |
| Total liabilities | 20.48 | 22.34 | 24.68 | 27.37 | 30.48 | 33.77 | 37.06 | 40.25 | 43.15 | 45.82 |
| **Operating common equity** | **3.80** | **3.30** | **2.79** | **2.35** | **2.16** | **2.17** | **2.34** | **2.71** | **3.19** | **3.80** |

### C — Core Replacement

**$21.77 per share**, also $21.77 unfloored. PV of explicit owner cash flow is **$6.18 billion**, PV of terminal value is **$7.70 billion**, and equity value including excess assets is **$22.77 billion**. Backlog and contract terms initially cushion the revenue effect. Renewal downsells and completed migrations produce contraction in P5–P7 and weaker advance-billing support. Cost reductions and the expiry of acquisition amortization rebuild margin to **11.16%** on a smaller base. Recovery in earnings does not require recovery of the switching barrier.

| C income and owner cash flow | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Subscription revenue | 17.91 | 19.53 | 20.79 | 21.42 | 21.42 | 20.99 | 20.67 | 20.67 | 21.05 | 21.57 |
| Services and other revenue | 0.47 | 0.48 | 0.49 | 0.49 | 0.48 | 0.47 | 0.46 | 0.46 | 0.46 | 0.47 |
| **Revenue** | **18.38** | **20.01** | **21.29** | **21.91** | **21.90** | **21.46** | **21.14** | **21.14** | **21.51** | **22.05** |
| Revenue growth | 15.14% | 8.85% | 6.39% | 2.93% | -0.05% | -2.02% | -1.51% | 0.00% | 1.78% | 2.49% |
| Gross profit before purchased amortization | 13.74 | 14.73 | 15.46 | 15.76 | 15.66 | 15.37 | 15.21 | 15.30 | 15.66 | 16.12 |
| Sales and marketing | 5.86 | 6.50 | 6.98 | 7.14 | 7.12 | 6.95 | 6.81 | 6.70 | 6.75 | 6.86 |
| R&D | 4.14 | 4.50 | 4.70 | 4.78 | 4.77 | 4.72 | 4.67 | 4.71 | 4.82 | 4.96 |
| G&A | 1.52 | 1.70 | 1.85 | 1.93 | 1.95 | 1.91 | 1.86 | 1.82 | 1.81 | 1.81 |
| Purchased intangible amortization | 0.78 | 0.74 | 0.72 | 0.67 | 0.35 | 0.21 | 0.09 | 0.03 | 0.03 | 0.04 |
| **Normalized EBIT** | **1.44** | **1.28** | **1.20** | **1.24** | **1.47** | **1.57** | **1.78** | **2.04** | **2.24** | **2.46** |
| EBIT margin | 7.81% | 6.40% | 5.62% | 5.66% | 6.72% | 7.31% | 8.43% | 9.65% | 10.43% | 11.16% |
| Interest expense | 0.37 | 0.34 | 0.33 | 0.30 | 0.37 | 0.38 | 0.40 | 0.42 | 0.43 | 0.45 |
| Tax provision | 0.27 | 0.23 | 0.22 | 0.23 | 0.28 | 0.30 | 0.35 | 0.40 | 0.45 | 0.50 |
| **Net income to common** | **0.80** | **0.70** | **0.65** | **0.70** | **0.83** | **0.89** | **1.04** | **1.21** | **1.36** | **1.51** |
| D&A | 1.64 | 1.68 | 1.72 | 1.70 | 1.37 | 1.20 | 1.06 | 1.01 | 1.02 | 1.05 |
| Capex | 0.77 | 0.86 | 0.89 | 0.90 | 0.88 | 0.88 | 0.89 | 0.93 | 0.99 | 1.04 |
| Working-capital investment | 0.09 | -0.11 | 0.02 | 0.18 | 0.35 | 0.38 | 0.30 | 0.08 | 0.03 | -0.10 |
| Other reinvestment, net | 0.14 | 0.18 | 0.19 | 0.22 | 0.23 | 0.24 | 0.24 | 0.25 | 0.28 | 0.29 |
| Net borrowing | -0.40 | -0.47 | -0.38 | -0.26 | 0.06 | 0.18 | 0.24 | 0.17 | 0.18 | 0.11 |
| **Owner cash flow** | **1.03** | **0.98** | **0.88** | **0.85** | **0.80** | **0.78** | **0.90** | **1.12** | **1.25** | **1.45** |

| C closing operating balance sheet | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Working-capital assets | 6.73 | 7.42 | 7.98 | 8.30 | 8.43 | 8.35 | 8.26 | 8.24 | 8.37 | 8.55 |
| Net PP&E | 2.19 | 2.27 | 2.34 | 2.38 | 2.41 | 2.48 | 2.56 | 2.69 | 2.86 | 3.06 |
| Net intangibles | 2.72 | 2.02 | 1.33 | 0.70 | 0.38 | 0.20 | 0.15 | 0.16 | 0.19 | 0.21 |
| Goodwill | 10.04 | 10.08 | 10.11 | 10.14 | 10.16 | 10.19 | 10.22 | 10.26 | 10.31 | 10.36 |
| **Total operating assets** | **23.65** | **23.70** | **23.63** | **23.36** | **23.23** | **23.06** | **23.04** | **23.20** | **23.57** | **24.03** |
| Working-capital liabilities | 10.92 | 11.73 | 12.26 | 12.40 | 12.18 | 11.72 | 11.33 | 11.22 | 11.32 | 11.60 |
| Financing debt | 7.20 | 6.73 | 6.34 | 6.09 | 6.14 | 6.33 | 6.56 | 6.73 | 6.90 | 7.01 |
| Total liabilities | 19.61 | 19.94 | 20.09 | 19.98 | 19.81 | 19.53 | 19.44 | 19.70 | 20.10 | 20.10 |
| **Operating common equity** | **4.04** | **3.76** | **3.54** | **3.39** | **3.42** | **3.53** | **3.66** | **3.76** | **3.87** | **3.93** |

In all three balance sheets, other operating assets are **1.965, 1.905, 1.865 and 1.840** in P1–P4 and **1.840** thereafter. Other operating liabilities are **1.486** throughout. Both are included in the totals. Positive owner cash flow is distributed and negative owner cash flow is contributed by existing owners. Operating common equity rolls forward by net income minus that distribution. The model holds the share count fixed.

### D — Financial Restructuring

**$0.00 per share**, with an unfloored discounted claim deficit of **$4.11 per share**. The middle case assumes a forced resolution by P2, the first annual period containing a fixed-note maturity. Proceeds would have to rise by about **$5.14 billion** before the modeled claims leave value for the existing common shares.

| Recovery at P2 | USD bn |
|---|---:|
| Cash and marketable securities remaining | 1.959 |
| Receivables recovered | 1.555 |
| PP&E proceeds | 0.853 |
| Transferable technology and customer intangibles | 1.731 |
| Private investments | 0.513 |
| **Gross recoverable assets** | **6.611** |
| Financing debt principal | 7.600 |
| Trade payables and accruals | 1.991 |
| Other operating priority and settlement claims | 0.743 |
| Deferred-revenue fulfillment reserve | 1.170 |
| Case and disposition costs | 0.250 |
| **Total modeled claims** | **11.754** |
| **Unfloored residual** | **-5.143** |
| **Common recovery** | **0.000** |

### Terminal cash flow

| USD bn except rates | A | B | C |
|---|---:|---:|---:|
| Discount rate \(r\) | 9.34% | 9.34% | 9.34% |
| Perpetual growth \(g\) | 3.00% | 3.50% | 2.00% |
| Return on new capital \(R\) | 15.00% | 20.00% | 9.34% |
| NOPAT reinvested \(g/R\) | 20.00% | 17.50% | 21.41% |
| P11 revenue | 39.876 | 61.373 | 22.488 |
| P11 EBIT | 8.500 | 16.650 | 2.509 |
| P11 NOPAT | 6.375 | 12.488 | 1.881 |
| P11 interest on opening debt | 0.350 | 0.365 | 0.470 |
| P11 net income to common | 6.112 | 12.214 | 1.529 |
| P11 capex at P10 ratio | 2.153 | 3.498 | 1.057 |
| P11 D&A at P10 ratio | 2.227 | 3.598 | 1.073 |
| P11 working-capital investment at P10 balance ratio | -0.309 | -0.552 | -0.061 |
| P11 other investment implied by \(g/R\) | 1.657 | 2.837 | 0.480 |
| **P11 net reinvestment** | **1.275** | **2.185** | **0.403** |
| P11 net borrowing | 0.803 | 1.376 | 0.254 |
| **P11 owner cash flow** | **5.640** | **11.405** | **1.380** |
| Terminal value at P10 | 88.961 | 195.283 | 18.797 |
| **PV of terminal value** | **36.426** | **79.960** | **7.696** |

ServiceNow’s historical ROIC on average operating invested capital was **96.53% in FY2024, 63.06% in FY2025 and 15.93% TTM**, using filed EBIT at the model’s 25% normalized tax rate. The relevant operating-capital balances were **$1.037 billion at FY2023**, **$1.083 billion at FY2024**, **$1.987 billion at September 2025**, **$3.256 billion at FY2025** and **$12.072 billion at September 2026**. Early returns reflect small book capital after advance collections and expensed R&D. The TTM figure reflects the acquired assets and associated goodwill. The sector benchmark is **22.95% ten-year normalized ROIC** and **29.32% after-tax ROIC adjusted for leases and R&D**. The model uses lower incremental returns in A and B, with B earning more because the scenario assumes reuse across multiple revenue lines. C earns \(r\) on new investment. [ServiceNow, FY2024 Form 10-K, balance sheets and private equity investments disclosure](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000010/now-20241231.htm) · [ServiceNow, FY2025 Form 10-K, balance sheets and statements of comprehensive income](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) · [ServiceNow, September 2025 Form 10-Q, balance sheet and income statement](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000309/now-20250930.htm) · [ServiceNow, September 2026 Form 10-Q, balance sheet and income statement](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) · [Damodaran, Return on Capital by Sector, U.S., January 2026, Software (System & Application) row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

## Material assumptions and evidence

### Opening cash, period 1 and financing

- **September operating capital and liability classification, A–C.** September operating assets were **$23.282 billion**, including **$0.463 billion** of minimum cash. Operating liabilities were **$11.210 billion**, yielding invested capital of **$12.072 billion**. The reconciliation uses filed equity and carrying debt, less excess cash and private investments at book. \(L\) uses **$7.600 billion face principal** because lenders are owed principal. Operating liabilities include payables, accruals, deferred revenue, operating leases, tax contingencies and other long-term operating obligations. The **$18 million** supplier-finance balance remains in trade payables because suppliers elect participation, and ServiceNow’s payment obligation retains trade terms. The disclosed international defined-benefit plan remains in operating balances. The filing identifies it in OCI and provides insufficient detail to price a separate funding deficit. Commercial paper and unsecured notes are financing. Cloud and equipment commitments affect future operating costs or capex as delivered. [ServiceNow, September 2026 Form 10-Q, balance sheet and Notes 9, 11, 12 and 18](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- **November cash, A–C.** Applying the company’s rounded FY2026 GAAP operating cash and cash PP&E guidance of **37% and 3%** to estimated FY2026 revenue, then subtracting filed nine-month amounts, implies **$2.910 billion** of Q4 operating cash flow and **$0.141 billion** of Q4 capex. I assign **one-third** of Q4 operating cash and **two-thirds** of Q4 capex to October–November, allowing for year-end billing concentration. This adds **$0.876 billion** to September cash and marketable securities of **$6.961 billion**. The November cash estimate assumes unchanged borrowing, security marks and private holdings, with no separately modeled purchase, repurchase or equity issuance. October–November GAAP operating income is estimated at the Q4 guidance margin, with **$65 million** of Q4 interest income, **14%** SBC and **25%** tax. The cash reconciliation gives a **$0.069 billion** release in noncash working capital, booked to deferred revenue as an allocation judgment. The resulting November opening balances are **negative $4.286 billion** operating working capital, **$2.132 billion** PP&E, **$3.463 billion** intangibles, **$10.012 billion** goodwill, **$2.040 billion** other operating assets, **$1.486 billion** other operating liabilities, **$7.600 billion** debt and **$4.275 billion** operating common equity. November balances and actual transaction timing remain unverified. [ServiceNow, Q3 2026 results, amended Form 8-K Exhibit 99.1, financial guidance reconciliation](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm) · [ServiceNow, September 2026 Form 10-Q, cash flows and MD&A seasonality](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- **Excess assets and denominator, A–C.** Minimum cash is **3% of trailing or projected annual revenue**, approximately two weeks of operating outflows, or **$0.479 billion** at modeled November 30. From **$7.837 billion** of modeled cash and marketable securities, subtract that minimum and add **$1.5375 billion** for private strategic investments, equal to **75%** of their $2.050 billion carrying value. The haircut allows for illiquidity and private marks. The **$12 million** of disclosed restricted cash is outside the unrestricted starting amount. Further trapped cash could not be quantified. Forecast interest income and investment gains are zero. The denominator is Research’s **1,037.917 million** September basic shares plus **8.069 million** of Q3 weighted-average incremental dilution. It remains a proxy for the valuation date. [ServiceNow, September 2026 Form 10-Q, balance sheet, cash-flow restricted-cash disclosures, and Notes 3, 14 and 16](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- **Period 1, A–C.** The FY2026 estimate combines nine months of actuals with Q4 subscription guidance midpoint **$4.250 billion** and **$0.120 billion** of services, close to Q3’s **$0.118 billion**. This gives FY2026 subscription and services revenue of **$15.786 billion** and **$0.447 billion**. December contributes one-third of Q4, or **$1.417 billion** and **$0.040 billion**. The remaining eleven months use eleven-twelfths of scenario CY2027 subscription and services estimates of **$18.549 billion and $0.483 billion in A**, **$19.180 billion and $0.501 billion in B**, and **$17.996 billion and $0.469 billion in C**. CY2027 subscription growth of **17.5%, 21.5% and 14.0%** reflects the Q4 **18.5%** cRPO growth guide, current conversion and each outcome’s buying behavior. B assumes incremental paid adoption above the cRPO growth signal. C assumes early downsells cushioned by contracted revenue. Each contains **one point** of prior acquisition carry-in once, with full-year acquired revenue unsegmented in the filing. Removing that point gives **$68.79, $125.87 and $21.59** in A, B and C. December operating income uses Q4’s **12% GAAP** guide plus **one point** of identified severance, retaining deal costs, purchased amortization and SBC. For December cost allocation, subscription gross margin before purchased amortization is **79.2%**, services gross margin is **-25%**, S&M is **30.7%** of total revenue, R&D is **21.6%**, and G&A reconciles to the guided profit bridge. December PP&E and other D&A use one-third of **$160 million** and **$32 million** quarterly estimates. The Q3 PP&E depreciation actual was **$162 million**. [ServiceNow, Q3 2026 results, amended Form 8-K Exhibit 99.1, Q4 guidance and GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm) · [ServiceNow, September 2026 Form 10-Q, income statement, Notes 5–7 and MD&A RPO](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- **Financing, A–C.** Net borrowing is \(L \times\) net investment, with repayments capped at opening debt. Opening debt earns its contractual coupons on remaining fixed notes, from **1.40% to 6.30%**. The paper and refinanced or incremental debt carry **5.50% in A**, **5.25% in B** and **6.75% in C**. These judgments are anchored to September paper at **4.05%** and the May note issuance at **4.68%–6.57% effective rates**. Principal rolls at maturity within the model. Maximum gross debt to EBITDA excluding the lease D&A proxy is **1.85×, 1.84× and 2.46×**, and minimum EBIT interest coverage is **6.45×, 6.38× and 3.62×** in A, B and C. The ratios support ordinary refinancing in these paths, with wider pricing in C. Future lender terms remain uncommitted. Debt cash flows are already in the equity valuation. [ServiceNow, September 2026 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

### Operating inputs

The company reports one segment. The revenue drivers below build its subscription and services streams. Subscription contributions are percentage points of prior subscription revenue. Core includes renewals, existing customer pricing, seat changes and ordinary module expansion. Attachment comprises incremental AI, security and other adjacent revenue above that core. The first input in each series is for CY2027, used for the eleven-month portion of P1. The rest are P2–P10.

| Forecast input | A | B | C |
|---|---|---|---|
| Core subscription contribution | 9, 7.5, 6.5, 5.5, 4.5, 3.5, 3, 2.4, 2, 1.8 | 10, 9.5, 9, 8, 7, 6, 5, 4, 3.3, 2.6 | 8, 5, 3, 1, -1, -2, -2, -1, 0, 0.5 |
| New-customer contribution | 4.5, 4, 3.5, 3, 2.7, 2.3, 1.8, 1.5, 1.2, 1 | 5.5, 5, 4.8, 4.5, 4, 3.5, 3, 2.3, 1.8, 1.4 | 4, 3.5, 3, 2, 1.5, 1.2, 1, 1, 1.3, 1.4 |
| Incremental attachment contribution | 3, 3.5, 3, 2.7, 2.3, 2, 1.7, 1.3, 1, 0.7 | 5, 7, 6.5, 5.5, 4.8, 3.7, 3, 2.5, 1.8, 1.2 | 1, 0.5, 0.5, 0, -0.5, -1.2, -0.5, 0, 0.5, 0.6 |
| Services growth % | 8, 8, 7, 6, 5, 5, 4, 4, 3.5, 3 | 12, 13, 12, 10, 8, 7, 6, 5, 4, 3.5 | 5, 3, 2, 0, -2, -3, -2, 0, 1, 2 |
| Subscription gross margin before purchased amortization % | 78.7, 79.4, 80, 80.3, 80.4, 80.3, 80, 79.5, 79, 78.6 | 78.8, 79.7, 80.7, 81.7, 82.2, 82.2, 82, 81.6, 81.1, 80.7 | 77.2, 76, 74.8, 74, 73.5, 73.5, 73.8, 74.2, 74.5, 74.8 |
| Services gross margin % | -18, -14.5, -11, -8, -7, -7, -8, -8, -9, -9 | -23, -18, -11, -6, -2, 0, 0, 0, 0, 0 | -25, -23, -20, -18, -16, -13, -11, -8, -5, -3 |
| S&M / revenue % | 30.6, 29.5, 28.5, 27.5, 26.8, 26.6, 26.6, 26.7, 26.9, 27.1 | 31.1, 29.5, 28, 26.5, 25.5, 25, 24.8, 24.8, 24.9, 25 | 32, 32.5, 32.8, 32.6, 32.5, 32.4, 32.2, 31.7, 31.4, 31.1 |
| R&D / revenue % | 21.9, 21.1, 20.6, 20.2, 19.9, 20, 20.2, 20.4, 20.6, 20.7 | 22.3, 21.2, 20.4, 19.6, 19, 19, 19.2, 19.5, 19.7, 19.9 | 22.6, 22.5, 22.1, 21.8, 21.8, 22, 22.1, 22.3, 22.4, 22.5 |
| G&A / revenue % | 8, 7.5, 7.3, 7.1, 7, 7, 7, 7, 7.1, 7.1 | 7.9, 7.4, 7, 6.7, 6.3, 6.3, 6.3, 6.4, 6.5, 6.5 | 8.4, 8.5, 8.7, 8.8, 8.9, 8.9, 8.8, 8.6, 8.4, 8.2 |
| SBC / revenue %, included in costs | 14.5, 14, 13.5, 13, 12.6, 12.4, 12.3, 12.2, 12.2, 12.2 | 15, 14.4, 13.8, 13.1, 12.5, 12, 11.7, 11.4, 11.2, 11.2 | 15.4, 15.7, 16, 16, 15.7, 15.4, 15, 14.6, 14.3, 14 |
| Capex / revenue % | 4.6, 4.8, 5, 5.2, 5.4, 5.4, 5.4, 5.4, 5.4, 5.4 | 4.9, 5.2, 5.5, 5.7, 5.9, 6, 6, 5.9, 5.8, 5.7 | 4.3, 4.3, 4.2, 4.1, 4, 4.1, 4.2, 4.4, 4.6, 4.7 |
| PP&E depreciation / revenue % | 3.85, 3.8, 3.8, 3.8, 3.9, 4, 4, 4.1, 4.1, 4.1 | 3.85, 3.8, 3.8, 3.9, 4, 4.1, 4.2, 4.2, 4.2, 4.2 | 3.9, 3.9, 3.9, 3.9, 3.85, 3.8, 3.8, 3.8, 3.8, 3.8 |
| Closing receivables / revenue % | 15.2, 15.1, 15, 15, 15, 15, 15, 15, 15, 15 | 15.2, 15.1, 15, 15, 15, 15.2, 15.3, 15.5, 15.6, 15.7 | 15.3, 15.6, 15.8, 16, 16.4, 16.7, 17, 17, 17, 17 |
| Closing deferred commissions / revenue % | 11.5, 11.5, 11.4, 11.3, 11.2, 11.2, 11.1, 11.1, 11, 11 | 11.7, 11.9, 12, 12, 11.9, 11.8, 11.7, 11.6, 11.5, 11.5 | 11.8, 12, 12.2, 12.4, 12.6, 12.7, 12.6, 12.5, 12.4, 12.3 |
| Closing deferred revenue / revenue % | 49, 49.4, 49.7, 50, 50.1, 50.1, 50, 49.8, 49.7, 49.5 | 50, 50.5, 51.2, 51.8, 52, 52, 51.8, 51.5, 51.1, 50.7 | 46.8, 46, 45, 44, 43, 42, 41, 40.5, 40, 40 |
| Purchased technology and routine acquisitions / revenue % | 0.7, 0.8, 1, 1.2, 1.35, 1.5, 1.7, 2, 2.2, 2.3 | 1.2, 1.3, 1.45, 1.7, 2, 2.2, 2.4, 2.65, 2.8, 3 | 0.4, 0.4, 0.3, 0.3, 0.25, 0.3, 0.35, 0.4, 0.5, 0.5 |

- **Demand and competitive limits, A–C.** Subscription retention and the large-account count support the initial core and new-customer contributions. The renewal statistic misses most within-account reductions. A assumes moderate expansion and declining new-logo contribution as the base grows. B assumes attachment peaks early as production deployments convert to paid use and reuse reduces implementation effort. C’s contraction starts after several renewal cycles, followed by modest growth in the retained business. ServiceNow’s Stagwell selection supports the consolidation mechanism, while Axpo’s migration supports the replacement mechanism and indicates that transitions take time. The product and usage splits needed to measure these drivers directly remain undisclosed. Federal timing and competitive effects are embedded in the core and attachment rates. [ServiceNow, September 2026 Form 10-Q, MD&A renewal rate, customer count and federal seasonality](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) · [ServiceNow, Stagwell selection, deployment scope](https://newsroom.servicenow.com/press-releases/details/2026/Stagwell-STGW-unifies-the-employee-experience-across-global-network-of-70-agencies-on-the-ServiceNow-AI-Platform/default.aspx) · [Atlassian, Axpo migration, evaluation and go-live](https://www.atlassian.com/blog/jira-service-management/axpo-jira-service-management-migration)
- **Operating margins, A–C.** The starting points are ServiceNow’s own **13.74% FY2025** and **9.68% TTM GAAP operating margins**, **80.06% and 75.86%** subscription gross margins, and **-4.81% and -24.24%** services gross margins. TTM S&M, R&D and G&A were approximately **32.5%, 22.5% and 8.5%** of revenue. Purchased amortization is shown separately in every period. A and B let the workforce program and integration reuse improve delivery and overhead through the middle years, with B also requiring selling more per account. SIC-sensitive hosting, inference and partner costs continue, and competitive pricing limits late-period gross margins. C carries higher selling and R&D intensity until the smaller business can resize. The disclosed workforce plan was expected to be substantially completed in 2026. The forecast embeds its effect in function costs. SBC remains in earnings and cash flow throughout. Atlassian also expenses customer inference within hosting costs, a check against assuming incremental AI revenue has negligible delivery cost. [ServiceNow, FY2025 Form 10-K, income statement and MD&A](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) · [ServiceNow, September 2026 Form 10-Q, Note 15 and MD&A subscription, services and functional expenses](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) · [Atlassian, FY2026 Form 10-K, MD&A cost of revenue](https://www.sec.gov/Archives/edgar/data/1650372/000165037226000036/team-20260630.htm)
- **Capex, D&A and purchased technology, A–C.** Research’s FY2024, FY2025 and TTM cash PP&E spending was **$0.852 billion, $0.868 billion and $0.584 billion**. PP&E depreciation was **$0.371 billion, $0.508 billion and $0.608 billion**. Capex returns above the low recent cash rate and settles between that rate and FY2025’s. B needs the most capacity. C still replaces infrastructure. The **0.8% of revenue** other-D&A proxy is offset by the same amount in operating lease and other asset reinvestment, leaving lease costs in operating cash economics. Its size is anchored to **$0.124 billion** of unallocated TTM D&A. The disclosed acquired-amortization schedule is **$197 million** for the rest of 2026, then **$783 million, $730 million, $702 million and $649 million** for 2027–2030. I allocate the **$533 million** thereafter **$300 million, $180 million and $53 million** to 2031–2033 based on useful lives. Routine purchased technology and acquisitions are smaller relative to sales than the recent large deals. They are split **55% amortizing assets and 45% goodwill**, with **20% of opening new intangibles** amortized annually. The high amortizing share is a judgment for a mix that includes outright technology purchases. Internal R&D remains expensed. Cash cloud charges stay in functional costs. [ServiceNow, FY2025 Form 10-K, cash flows and software development accounting policy](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) · [ServiceNow, September 2026 Form 10-Q, Notes 5–7 and 18](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- **Working capital, A–C.** Prepaids, trade payables and other accruals are **6.5%, 1.5% and 11.1%** of annual revenue. Operating cash uses the minimum cash ratio above. Receivables, deferred commissions and deferred revenue use the case ratios in the table. The September starting proportions were approximately **14.4%, 11.4% and 50.1%** of TTM revenue. Advance collections provide cash as A and B grow. B’s deferred-revenue ratio eases late as consumption billing grows. C assumes more concessions, delayed cash conversion and shorter agreements, so cash released by growth gives way to working-capital investment. Commission amortization remains in earnings. The change in the commission asset supplies the corresponding cash adjustment. [ServiceNow, September 2026 Form 10-Q, balance sheet, cash-flow statement and MD&A deferred commissions and revenue](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- **Tax, A–C.** The normalized provision is **25%** of positive pretax income. The U.S. federal statutory rate is **21%**. GAAP effective rates were **18.01%, 22.69% and 28.54%** in FY2024, FY2025 and TTM. Cash paid divided by pretax income was **13.23%, 12.52% and 14.84%**. Geography, equity compensation, discrete items and timing explain why the cash and accrual series differ. The FY2025 filing reports **$578 million** federal NOLs and **$341 million** federal tax credits, approximately **$1.0 billion** state NOLs and **$354 million** state credits, and additional Canadian and U.K. carryforwards. I use only **$200 million** of cash benefits in P1–P4, allocated **$75 million, $60 million, $40 million and $25 million**. Eligibility and utilization after the deals remain uncertain. The benefit reduces operating deferred-tax assets and other reinvestment, so cash tax equals the provision less the benefit. The terminal period uses the normalized rate with no further draw. [IRS, Form 1120 instructions, Schedule J line 1a](https://www.irs.gov/instructions/i1120) · [ServiceNow, FY2025 Form 10-K, Note 17 and cash flows](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) · [ServiceNow, September 2026 Form 10-Q, cash flows and Note 17](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- **Terminal growth and capital, A–C.** The terminal growth rates in the valuation table are below the September FOMC’s longer-run median combination of **2% real growth and 2% PCE inflation**. Mature customer growth and pricing support A. A wider scope supports B. C retains roughly inflationary growth. P10 growth is within two percentage points of perpetual growth in every case. The terminal calculation carries forward the P10 operating margin, capex, D&A and working-capital balance ratios. The prescribed \(g/R\) rule sets total investment. Its residual is additional funded product and infrastructure spending in the terminal owner cash flow. This lifts net investment from **$0.856 billion to $1.275 billion in A**, **$1.663 billion to $2.185 billion in B**, and **$0.175 billion to $0.403 billion in C** across the P10–P11 transition. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1, longer-run medians](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)
- **Recovery, D.** The P2 waterfall realizes **25%** of modeled November liquid assets, **70%** of September receivables, **40%** of modeled November PP&E, **50%** of modeled November identifiable intangibles and **25%** of September private holdings. It assigns zero independent proceeds to goodwill. Claims include face debt, filed payables and accruals, **50%** of other operating liabilities, **15%** of deferred revenue for fulfillment and **$250 million** for disposition costs. These are illustrative distressed realization and settlement judgments, with no competing bid or negotiated plan available. Avaya’s filing illustrates that a creditor-funded software business can continue serving customers through a restructuring. [ServiceNow, September 2026 Form 10-Q, balance sheet and Notes 11 and 18](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) · [Avaya, February 2023 Form 8-K Exhibit 99.1, restructuring support and operating financing](https://www.sec.gov/Archives/edgar/data/1418100/000119312523039349/d811637dex991.htm)

**Table clarification.** C’s P9 total liabilities are **$19.70 billion**. Its P9 operating assets of $23.57 billion less total liabilities give $3.87 billion of operating common equity. The full-precision script balances every period.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 21.32% | Subscription gross margin before purchased amortization of 78.6%, selective selling leverage, continuing hosting costs and loss-making services | Embedded IT workflow switching costs. The installed IT base supports the return judgment even though its standalone revenue is undisclosed. | 15.00% | ServiceNow TTM ROIC 15.93%, below Damodaran U.S. system and application software normalized ROIC of 22.95%. [Damodaran, January 2026 sector ROIC](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) |
| B | 27.13% | Subscription gross margin before purchased amortization of 80.7%, services at breakeven and lower selling cost per added workflow, with continued R&D at 19.9% of sales | Embedded IT workflows plus shared configuration and controls across multiple departments | 20.00% | Below the sector’s 22.95% ten-year normalized and 29.32% lease- and R&D-adjusted after-tax ROIC. [Damodaran, January 2026 sector ROIC](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) |
| C | 11.16% | Subscription gross margin before purchased amortization of 74.8%, sustained selling and R&D costs, and partial operating recovery after resizing | None sufficient to sustain excess returns across the company | 9.34% | None |

## Sensitivities

The rate shocks use **8.34%** and **10.34%** throughout. C’s \(R\) moves with \(r\). The borrowing sensitivity permits maturities to refinance and keeps repayments funded by capital releases. The ratio sensitivity holds P5 EBIT margin, capex and D&A as shares of revenue, and working-capital balances as shares of revenue through the remaining periods and terminal calculation. P5 is the common transition point before the later competitive fade in A and B and the margin recovery in C.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $81.25 | $60.69 | $64.15 | $73.86 |
| B | $153.96 | $107.73 | $117.21 | $131.52 |
| C | $23.91 | $20.13 | $20.26 | $18.08 |
| D | $0.00 | $0.00 | $0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Retention | 0.50 | $69.35 |
| B | Workflow Consolidation | 0.25 | $126.85 |
| C | Core Replacement | 0.20 | $21.77 |
| D | Financial Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$70.74** |