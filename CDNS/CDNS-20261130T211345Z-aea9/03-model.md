**Constants** · \(r=0.0493+0.0441=0.0934\) exactly · Valuation date **November 30, 2026** · **275.909 million** diluted common shares · **$1,291.874 million** in estimated excess assets for going concerns · \(L=2,650.000/8,126.8478=32.607969\%\) displayed · USD millions except per-share values, percentages, and ratios. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30, 2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, NYU Stern, November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Outcome schedules and values

The model gives a **probability-weighted value of $127.85 per share** using the weigh-stage probabilities. The [PowerShell model](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261130T211345Z-aea9/workings/03-model-owner-cash-flow.ps1) uses decimal arithmetic, builds discount factors by repeated multiplication, and checks the opening reconciliation, every forecast balance sheet, and the base terminal reinvestment. External sources were retrieved November 30, 2026.

Periods end November 30 each year from 2027 through 2036. Growth in period 1 is measured against estimated FY2026 revenue. Subsequent growth compares consecutive modeled periods. Core EDA, semiconductor IP, and System Design and Analysis are product categories within Cadence’s single reportable operating segment. **Other** in the cash schedules is cash reinvestment net of modeled tax-asset realization. **Operating liabilities** exclude funded debt. **Book equity** is the equity of the modeled operating balance sheet after owner cash distributions. All schedule figures are derived from the inputs below. [Cadence, Q3 2026 Form 10-Q, Notes 3 and 17](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)

### A · Qualified Workflows · $132.57 per share

Core EDA stays embedded as design work expands. The operating margin rises through period 5 as acquired amortization declines relative to sales and technical support scales. It then settles at 33.22% as competition and continuing engineering expense limit further gains.

| Period | Core EDA | IP | SD&A | Revenue | Growth | Gross margin | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,957.39 | 1,107.93 | 1,163.15 | 7,228.46 | 12.91% | 86.02% | 30.27% | 2,187.90 | 118.43 | 527.71 | 1,541.76 |
| 2 | 5,579.96 | 1,279.93 | 1,328.04 | 8,187.92 | 13.27% | 86.72% | 31.86% | 2,608.94 | 127.37 | 632.80 | 1,848.77 |
| 3 | 6,209.49 | 1,455.17 | 1,501.74 | 9,166.40 | 11.95% | 87.44% | 33.57% | 3,077.09 | 128.03 | 752.01 | 2,197.05 |
| 4 | 6,813.31 | 1,623.94 | 1,669.35 | 10,106.60 | 10.26% | 87.80% | 34.08% | 3,444.18 | 145.76 | 841.10 | 2,457.32 |
| 5 | 7,367.36 | 1,777.66 | 1,822.32 | 10,967.35 | 8.52% | 87.97% | 34.28% | 3,760.12 | 148.31 | 921.01 | 2,690.80 |
| 6 | 7,901.48 | 1,925.89 | 1,971.30 | 11,798.67 | 7.58% | 87.85% | 34.14% | 4,028.02 | 151.92 | 988.41 | 2,887.70 |
| 7 | 8,409.67 | 2,066.43 | 2,114.72 | 12,590.82 | 6.71% | 87.70% | 33.94% | 4,273.66 | 157.90 | 1,049.52 | 3,066.24 |
| 8 | 8,881.72 | 2,195.69 | 2,249.55 | 13,326.96 | 5.85% | 87.57% | 33.80% | 4,504.36 | 166.52 | 1,106.15 | 3,231.69 |
| 9 | 9,307.60 | 2,310.12 | 2,372.75 | 13,990.47 | 4.98% | 87.41% | 33.59% | 4,699.26 | 188.44 | 1,150.26 | 3,360.56 |
| 10 | 9,677.77 | 2,406.39 | 2,481.36 | 14,565.51 | 4.11% | 87.16% | 33.22% | 4,838.16 | 202.58 | 1,182.07 | 3,453.51 |

| Period | D&A | Capex | WC investment | Other | Net borrowing | Owner cash flow | Operating assets | Operating liabilities | Debt | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 469.42 | 265.29 | 190.96 | 76.54 | 20.66 | 1,499.06 | 10,870.35 | 2,671.50 | 2,670.66 | 5,528.19 |
| 2 | 492.23 | 294.77 | 119.17 | 113.29 | 11.41 | 1,825.19 | 11,109.05 | 2,875.20 | 2,682.07 | 5,551.77 |
| 3 | 502.39 | 329.99 | 132.30 | 149.16 | 35.56 | 2,123.55 | 11,415.09 | 3,072.18 | 2,717.63 | 5,625.27 |
| 4 | 494.86 | 358.78 | 79.92 | 192.19 | 44.35 | 2,365.65 | 11,787.59 | 3,308.66 | 2,761.99 | 5,716.94 |
| 5 | 506.18 | 383.86 | 73.16 | 241.28 | 62.65 | 2,561.32 | 12,196.20 | 3,525.16 | 2,824.63 | 5,846.41 |
| 6 | 519.18 | 405.87 | 58.86 | 373.66 | 104.09 | 2,672.58 | 12,736.31 | 3,746.05 | 2,928.72 | 6,061.54 |
| 7 | 533.51 | 425.57 | 53.95 | 513.63 | 149.88 | 2,756.48 | 13,408.57 | 3,958.67 | 3,078.60 | 6,371.30 |
| 8 | 535.89 | 442.46 | 47.77 | 654.53 | 198.54 | 2,821.37 | 14,217.39 | 4,158.63 | 3,277.14 | 6,781.62 |
| 9 | 541.57 | 456.09 | 40.42 | 799.48 | 246.00 | 2,852.15 | 15,154.66 | 4,341.49 | 3,523.14 | 7,290.03 |
| 10 | 565.64 | 466.10 | 32.01 | 961.25 | 291.42 | 2,851.22 | 16,209.88 | 4,502.99 | 3,814.56 | 7,892.33 |

### B · Integrated Systems · $186.03 per share

Integration and delivery absorb cash early even as revenue grows faster than in A. Cross-category renewals and shared engineering improve operating leverage in periods 3–5. By period 10, SD&A contributes $5.27 billion of revenue and the consolidated operating margin settles at 36.23%, with continued spending on compute, customer support, and product development.

| Period | Core EDA | IP | SD&A | Revenue | Growth | Gross margin | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,004.82 | 1,126.50 | 1,237.72 | 7,369.04 | 15.11% | 85.79% | 29.05% | 2,140.93 | 118.43 | 515.74 | 1,506.76 |
| 2 | 5,720.04 | 1,335.84 | 1,546.54 | 8,602.42 | 16.74% | 86.65% | 30.84% | 2,653.33 | 131.99 | 642.94 | 1,878.40 |
| 3 | 6,498.85 | 1,573.04 | 1,961.84 | 10,033.73 | 16.64% | 87.54% | 32.84% | 3,294.78 | 136.31 | 805.41 | 2,353.06 |
| 4 | 7,285.96 | 1,821.77 | 2,436.93 | 11,544.67 | 15.06% | 88.23% | 34.98% | 4,037.82 | 161.71 | 988.41 | 2,887.70 |
| 5 | 8,052.71 | 2,072.49 | 2,954.09 | 13,079.29 | 13.29% | 88.75% | 36.81% | 4,814.66 | 170.01 | 1,184.39 | 3,460.27 |
| 6 | 8,806.22 | 2,322.42 | 3,493.61 | 14,622.25 | 11.80% | 88.78% | 36.81% | 5,381.86 | 179.99 | 1,326.48 | 3,875.39 |
| 7 | 9,530.45 | 2,563.49 | 4,028.44 | 16,122.39 | 10.26% | 88.77% | 36.73% | 5,921.19 | 193.35 | 1,460.60 | 4,267.24 |
| 8 | 10,205.99 | 2,786.39 | 4,526.13 | 17,518.51 | 8.66% | 88.76% | 36.65% | 6,421.31 | 210.51 | 1,583.75 | 4,627.05 |
| 9 | 10,813.35 | 2,981.57 | 4,951.58 | 18,746.50 | 7.01% | 88.72% | 36.52% | 6,845.29 | 244.30 | 1,683.25 | 4,917.73 |
| 10 | 11,333.92 | 3,139.90 | 5,270.75 | 19,744.58 | 5.32% | 88.59% | 36.23% | 7,152.84 | 269.79 | 1,755.18 | 5,127.88 |

| Period | D&A | Capex | WC investment | Other | Net borrowing | Owner cash flow | Operating assets | Operating liabilities | Debt | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 479.59 | 297.54 | 289.65 | 139.98 | 80.73 | 1,339.92 | 11,003.18 | 2,620.11 | 2,730.73 | 5,652.34 |
| 2 | 518.81 | 357.00 | 169.36 | 215.17 | 72.62 | 1,728.31 | 11,471.60 | 2,865.81 | 2,803.35 | 5,802.43 |
| 3 | 553.16 | 431.45 | 207.65 | 296.08 | 124.57 | 2,095.61 | 12,127.63 | 3,139.83 | 2,927.92 | 6,059.88 |
| 4 | 580.05 | 484.88 | 151.09 | 371.75 | 139.45 | 2,599.49 | 12,912.67 | 3,497.19 | 3,067.38 | 6,348.10 |
| 5 | 632.86 | 536.25 | 153.46 | 457.78 | 167.81 | 3,113.45 | 13,790.26 | 3,860.16 | 3,235.19 | 6,694.92 |
| 6 | 680.53 | 581.97 | 139.67 | 647.11 | 224.42 | 3,411.58 | 14,858.05 | 4,239.72 | 3,459.60 | 7,158.73 |
| 7 | 732.52 | 622.32 | 132.39 | 862.49 | 288.48 | 3,671.04 | 16,115.17 | 4,612.16 | 3,748.08 | 7,754.93 |
| 8 | 775.29 | 655.19 | 119.30 | 1,098.20 | 357.84 | 3,887.49 | 17,563.09 | 4,962.68 | 4,105.92 | 8,494.49 |
| 9 | 820.16 | 678.62 | 100.37 | 1,354.73 | 428.33 | 4,032.49 | 19,189.53 | 5,275.55 | 4,534.25 | 9,379.73 |
| 10 | 883.20 | 691.06 | 76.07 | 1,642.53 | 497.75 | 4,099.16 | 20,975.80 | 5,535.35 | 5,032.00 | 10,408.45 |

### C · Workflow Displacement · $54.36 per share

Contracted business cushions period 1. Losses in new programs and renewal scope bring revenue close to flat by periods 3–5, while qualification and engineering costs remain high. A narrower product base and declining legacy amortization restore part of the margin by period 10. New capital earns the discount rate in perpetuity.

| Period | Core EDA | IP | SD&A | Revenue | Growth | Gross margin | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,782.12 | 1,063.14 | 1,107.22 | 6,952.49 | 8.60% | 85.10% | 27.63% | 1,920.92 | 118.43 | 468.65 | 1,333.84 |
| 2 | 5,012.42 | 1,140.72 | 1,187.63 | 7,340.77 | 5.58% | 83.70% | 24.34% | 1,786.93 | 131.66 | 430.37 | 1,224.91 |
| 3 | 5,006.45 | 1,164.95 | 1,249.02 | 7,420.42 | 1.09% | 82.39% | 21.37% | 1,585.50 | 128.69 | 378.77 | 1,078.04 |
| 4 | 4,969.25 | 1,177.36 | 1,300.05 | 7,446.67 | 0.35% | 82.11% | 21.57% | 1,606.07 | 152.74 | 377.87 | 1,075.47 |
| 5 | 4,920.63 | 1,181.60 | 1,340.18 | 7,442.41 | −0.06% | 81.68% | 21.51% | 1,600.67 | 148.64 | 377.53 | 1,074.50 |
| 6 | 4,899.43 | 1,188.97 | 1,379.66 | 7,468.06 | 0.34% | 81.81% | 21.96% | 1,640.02 | 145.04 | 388.69 | 1,106.28 |
| 7 | 4,909.02 | 1,200.65 | 1,419.46 | 7,529.14 | 0.82% | 81.96% | 22.44% | 1,689.60 | 143.94 | 401.87 | 1,143.79 |
| 8 | 4,949.39 | 1,216.73 | 1,459.57 | 7,625.68 | 1.28% | 82.22% | 23.12% | 1,763.14 | 144.84 | 420.76 | 1,197.54 |
| 9 | 5,021.10 | 1,237.33 | 1,499.93 | 7,758.36 | 1.74% | 82.45% | 23.75% | 1,842.82 | 168.31 | 435.37 | 1,239.14 |
| 10 | 5,125.31 | 1,262.66 | 1,540.50 | 7,928.48 | 2.19% | 82.55% | 24.16% | 1,915.50 | 173.13 | 453.02 | 1,289.36 |

| Period | D&A | Capex | WC investment | Other | Net borrowing | Owner cash flow | Operating assets | Operating liabilities | Debt | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 462.79 | 229.82 | 233.38 | 21.06 | 7.00 | 1,319.37 | 10,693.16 | 2,536.20 | 2,657.00 | 5,499.96 |
| 2 | 466.68 | 227.56 | 79.55 | 25.06 | −43.86 | 1,315.55 | 10,609.76 | 2,587.31 | 2,613.14 | 5,409.31 |
| 3 | 447.69 | 222.61 | 55.28 | 26.94 | −46.58 | 1,174.31 | 10,438.43 | 2,558.83 | 2,566.56 | 5,313.04 |
| 4 | 406.39 | 212.23 | −27.29 | 35.27 | −60.71 | 1,200.94 | 10,288.37 | 2,594.96 | 2,505.85 | 5,187.57 |
| 5 | 382.73 | 200.95 | −30.16 | 48.38 | −53.34 | 1,184.73 | 10,153.53 | 2,623.68 | 2,452.51 | 5,077.33 |
| 6 | 361.42 | 198.65 | −8.22 | 120.86 | −16.35 | 1,140.07 | 10,120.24 | 2,640.54 | 2,436.16 | 5,043.54 |
| 7 | 339.50 | 197.26 | −5.31 | 188.38 | 13.31 | 1,116.27 | 10,186.93 | 2,666.40 | 2,449.47 | 5,071.06 |
| 8 | 303.42 | 196.74 | −2.55 | 244.04 | 43.96 | 1,106.69 | 10,356.78 | 2,701.44 | 2,493.43 | 5,161.91 |
| 9 | 271.33 | 197.06 | 0.12 | 293.20 | 71.43 | 1,091.51 | 10,620.36 | 2,745.96 | 2,564.86 | 5,309.54 |
| 10 | 256.90 | 198.21 | 2.75 | 349.78 | 95.81 | 1,091.33 | 10,968.70 | 2,800.46 | 2,660.68 | 5,507.56 |

### D · China Access Loss · $106.47 per share

The loss is phased through the first three fiscal years. Revenue growth recovers as the incremental loss diminishes and the accessible business continues to expand. Compliance expense, higher working capital during the transition, and a smaller revenue base lower cash generation. Redeployment of resources and declining amortization lift the margin from the initial trough.

| Period | Core EDA | IP | SD&A | Revenue | Growth | Gross margin | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,561.86 | 1,017.55 | 1,121.88 | 6,701.29 | 4.68% | 84.92% | 26.75% | 1,792.49 | 118.43 | 443.62 | 1,230.43 |
| 2 | 4,934.25 | 1,129.26 | 1,259.80 | 7,323.31 | 9.28% | 84.83% | 26.46% | 1,937.46 | 132.06 | 478.43 | 1,326.97 |
| 3 | 5,447.76 | 1,274.08 | 1,420.00 | 8,141.85 | 11.18% | 84.95% | 26.73% | 2,176.39 | 129.79 | 542.35 | 1,504.25 |
| 4 | 5,974.67 | 1,421.52 | 1,578.20 | 8,974.40 | 10.23% | 86.01% | 29.05% | 2,607.11 | 152.38 | 650.50 | 1,804.22 |
| 5 | 6,460.51 | 1,556.32 | 1,722.83 | 9,739.65 | 8.53% | 86.89% | 31.03% | 3,022.66 | 152.43 | 760.61 | 2,109.62 |
| 6 | 6,928.93 | 1,686.30 | 1,863.66 | 10,478.89 | 7.59% | 86.90% | 31.30% | 3,280.21 | 153.26 | 828.64 | 2,298.31 |
| 7 | 7,374.65 | 1,809.55 | 1,999.25 | 11,183.45 | 6.72% | 86.90% | 31.52% | 3,525.30 | 156.95 | 892.61 | 2,475.73 |
| 8 | 7,788.76 | 1,922.90 | 2,126.73 | 11,838.38 | 5.86% | 86.93% | 31.81% | 3,766.05 | 163.17 | 954.76 | 2,648.12 |
| 9 | 8,162.45 | 2,023.24 | 2,243.20 | 12,428.88 | 4.99% | 86.92% | 32.03% | 3,981.02 | 189.57 | 1,004.74 | 2,786.72 |
| 10 | 8,487.35 | 2,107.64 | 2,345.87 | 12,940.86 | 4.12% | 86.80% | 32.07% | 4,150.37 | 201.02 | 1,046.58 | 2,902.78 |

| Period | D&A | Capex | WC investment | Other | Net borrowing | Owner cash flow | Operating assets | Operating liabilities | Debt | Book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 456.77 | 234.05 | 279.80 | 55.84 | 36.82 | 1,154.33 | 10,653.66 | 2,405.25 | 2,686.82 | 5,561.59 |
| 2 | 468.25 | 245.33 | 42.58 | 72.53 | −35.16 | 1,399.63 | 10,712.59 | 2,571.99 | 2,651.66 | 5,488.93 |
| 3 | 469.71 | 268.68 | 57.38 | 88.99 | −17.82 | 1,541.09 | 10,876.00 | 2,790.06 | 2,633.84 | 5,452.10 |
| 4 | 455.40 | 291.67 | 50.83 | 115.13 | 0.72 | 1,802.73 | 11,107.56 | 3,019.40 | 2,634.57 | 5,453.59 |
| 5 | 459.26 | 311.67 | 41.08 | 146.09 | 12.91 | 2,082.95 | 11,363.58 | 3,235.85 | 2,647.47 | 5,480.27 |
| 6 | 462.84 | 333.23 | 55.07 | 249.97 | 57.20 | 2,180.09 | 11,732.70 | 3,429.54 | 2,704.67 | 5,598.49 |
| 7 | 466.08 | 353.40 | 51.35 | 357.16 | 96.46 | 2,276.37 | 12,214.28 | 3,615.30 | 2,801.13 | 5,797.85 |
| 8 | 455.51 | 371.73 | 46.47 | 460.40 | 137.96 | 2,363.00 | 12,811.29 | 3,789.22 | 2,939.09 | 6,082.97 |
| 9 | 447.39 | 387.78 | 40.49 | 563.24 | 177.43 | 2,420.02 | 13,513.63 | 3,947.45 | 3,116.52 | 6,449.67 |
| 10 | 456.58 | 401.17 | 33.50 | 678.94 | 214.24 | 2,459.99 | 14,309.45 | 4,086.24 | 3,330.76 | 6,892.45 |

### E · Financial Restructuring · $0.00 per share

The middle case assumes a severe enforcement or operating interruption exhausts most available cash and brings a distressed sale around the first note maturity. I date the recovery at the end of period 1. Sourced asset bases come from the September balance sheet and receivables note. Recovery rates and costs are judgments. Avaya provides a precedent for existing common equity receiving zero in a technology-company restructuring, with asset realization specific to Cadence left uncertain. [Cadence, Q3 2026 Form 10-Q, balance sheet and Notes 4, 5, 12 and 15](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Avaya, December 2022 Form 10-Q, Explanatory Note and Chapter 11 plan](https://www.sec.gov/Archives/edgar/data/1418100/000141810023000042/avya-20221231.htm)

| Recovery item | Input or treatment | Amount |
|---|---|---:|
| Available cash | Estimated cash remaining after disruption | 150.00 |
| Receivables | 65% of $1,171.491 million current and long-term | 761.47 |
| Inventory | 30% of $448.824 million | 134.65 |
| PP&E | 45% of $603.189 million | 271.44 |
| Intangible assets | 35% of $1,792.006 million | 627.20 |
| Investments | $91.193 million marketable plus 35% of $145.037 million private | 141.96 |
| Goodwill, deferred taxes, and other assets | Zero separate realization in this distressed sale | 0.00 |
| **Estate proceeds** | | **2,086.71** |
| Estate costs and other creditor claims | $150 million of costs and $600 million of claims | −750.00 |
| Funded debt principal | Notes and revolver | −2,650.00 |
| **Raw common residual** | Before the zero floor | **−1,313.29** |
| **Present value per share** | Raw creditor deficiency per share / common recovery after floor | **−$4.35 / $0.00** |

### Terminal calculation and equity bridge

Period-11 net investment is \((g/R)\times\text{NOPAT}\). Owner cash flow is net income less that investment plus \(L\) times the investment. The terminal value is period-11 owner cash flow divided by \(r-g\), discounted from the end of period 10.

| ID | \(g\) | \(R\) | NOPAT reinvested | Revenue | EBIT | Interest | Net income | NOPAT | Net investment | Net borrowing | Owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.50% | 14.00% | 25.00% | 15,075.30 | 5,007.50 | 219.34 | 3,567.18 | 3,730.59 | 932.65 | 304.12 | 2,938.65 |
| B | 4.00% | 14.00% | 28.57% | 20,534.36 | 7,438.96 | 299.40 | 5,318.97 | 5,542.02 | 1,583.44 | 516.33 | 4,251.86 |
| C | 2.00% | 9.34% | 21.41% | 8,087.05 | 1,953.81 | 179.60 | 1,312.92 | 1,445.82 | 309.60 | 100.95 | 1,104.28 |
| D | 3.00% | 14.00% | 21.43% | 13,329.09 | 4,274.88 | 214.83 | 2,984.13 | 3,142.04 | 673.29 | 219.55 | 2,530.39 |

| ID | Period-11 capex | Period-11 D&A | Period-11 WC investment | Period-11 other reinvestment | Terminal value at period 10 | PV of periods 1–10 | PV of terminal | Equity PV incl. excess assets | Raw / floored $ per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 482.41 | 585.44 | 40.78 | 994.89 | 50,319.36 | 14,681.23 | 20,603.66 | 36,576.76 | 132.57 / 132.57 |
| B | 718.70 | 918.53 | 75.03 | 1,708.23 | 79,622.82 | 17,433.47 | 32,602.20 | 51,327.54 | 186.03 / 186.03 |
| C | 202.18 | 262.04 | 12.69 | 356.77 | 15,044.64 | 7,545.70 | 6,160.15 | 14,997.72 | 54.36 / 54.36 |
| D | 413.20 | 470.27 | 31.06 | 699.31 | 39,911.49 | 11,741.21 | 16,342.08 | 29,375.16 | 106.47 / 106.47 |

## Material assumptions and evidence

### Opening position and funding

- **Date bridge and period 1, A–D.** October’s guidance puts Q4 revenue at $1,695–$1,725 million, EBIT margin at 30%–31%, and diluted EPS at $1.23–$1.29. I use those midpoints. FY2026 revenue is $4,691.982 million reported through September plus $1,710 million guided for Q4, giving **$6,401.982 million**. December contributes one-third of Q4, or **$570 million** at a **30.5%** margin, to every case. I then take **91%** of modeled FY2027, followed in later periods by **9%** of the previous fiscal year and **91%** of the current one. The 9% December share approximates one-third of a fourth quarter with seasonal deliveries. Estimated FY2027 revenue is **$7,316.99 million, $7,471.47 million, $7,013.72 million, and $6,737.68 million** for A through D. Q3 annualizes to **$6,533.244 million**. The difference in A and B rests on contracted revenue conversion plus new design activity and, in B, paid cross-selling. C retains some near-term momentum from contracts already in place. D’s lost sales offset much of the growth. Cadence reported about **$4.2 billion** expected within 12 months from remaining performance obligations. That supports visibility and leaves considerable revenue to be earned from additional contracts, deliveries, and royalties. [Cadence, October 26, 2026 CFO commentary, Exhibit 99.02, Key Takeaways and Financial Outlook](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm) · [Cadence, Q3 2026 Form 10-Q, income statement and Note 3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)
- **Cash from September 30 to November 30, A–D.** Guided FY operating cash flow of about $2,000 million less $1,414.436 million reported gives **$585.564 million** implied Q4 operating cash flow. The same bridge from FY capex of about $240 million and $163.254 million reported gives **$76.746 million**. The model allocates two-thirds of both, and two-thirds of the **$400 million** guided Q4 repurchases, to October–November. It estimates **−$12.563 million** of net employee equity cash flows from two-ninths of reported nine-month proceeds less award-related withholding. Estimated November 30 cash is **$1,512.002 million** against September’s $1,452.020 million. I assume no material interim acquisition, net debt movement, change to the September investment balances, or incremental FX cash effect. Actual cash movements and repurchase timing are unavailable. Holding the research share proxy fixed while estimating cash spent on buybacks creates a timing mismatch between the numerator and denominator. The assumption that two-thirds of expected Q4 buybacks occurred before valuation reduces the cash bridge by **$266.667 million**. [Cadence, Q3 2026 Form 10-Q, balance sheet and cash-flow statement](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, October 26, 2026 CFO commentary, Q4 and FY2026 outlooks](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm)
- **Excess assets and shares, A–D.** The operating cash floor is **5% of annual revenue**, a judgment that keeps cash inside the business for ordinary operations. At valuation it is **$320.099 million**. I reserve **$100 million** of estimated cash for potentially inaccessible balances and associated transfer friction. Cadence reports that about **85%** of September cash was held by foreign subsidiaries. The company does not quantify trapped cash, so the reserve is a judgment. Add **$80.663 million** of marketable debt securities, **$10.530 million** of quoted equity, and **75%** of **$145.037 million** in nonmarketable investments. Carrying value provides a starting point for the latter, with no observed exit price. Excess assets therefore equal **$1,291.874 million** and their income is excluded from forecast earnings. The fixed denominator is September basic shares of **274.379 million** plus **1.530 million** of incremental Q3 diluted shares from research. Actual November dilution remains unknown. [Cadence, Q3 2026 Form 10-Q, cover, Notes 11–14 and Item 2, Liquidity](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)
- **Invested capital and liability treatment, A–D.** September invested capital is book equity **$6,875.251 million** plus carrying debt **$2,633.242 million**, less cash **$1,452.020 million**, plus the September cash floor of **5% of $6,132.096 million** trailing revenue, less **$91.193 million** in marketable investments and **$145.037 million** in nonmarketable investments. The denominator includes goodwill and operating leases. Funded debt uses **$2,650 million** face value for \(L\), interest, and recovery. I classify the face-to-book difference against opening operating equity. Vendor payables, accrued compensation, customer deferred revenue, deferred taxes, other operating accruals, and pension obligations are operating. Cadence’s lessee leases remain operating, with rental expense in costs. The **$179.275 million** long-term lease liability stays in operating liabilities. Cadence’s customer hardware lease receivables stay in operating assets. I pair the **$131.956 million** deferred-compensation trust securities with the related compensation obligation at the same amount as a modeling approximation. Only notes and the revolver are funded financing. [Cadence, Q3 2026 Form 10-Q, balance sheet and Notes 4, 5, 12–14 and 16](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, FY2025 Form 10-K, Notes 1, 17 and 19](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm)
- **Operating balance sheet, A–D.** September noncash current operating assets are receivables plus inventory plus prepaids after removing marketable investments. Current operating liabilities are payables and accruals plus current deferred revenue. For the interim stub, I estimate a **$35.427 million** Q4 timing use from guided net income of **$347.645 million** plus estimated depreciation, filed acquired amortization, and estimated SBC, less implied operating cash flow. I assign two-thirds to opening noncash current assets. This residual can include tax timing and other noncash items. Opening PP&E receives the elapsed share of capex less depreciation, and opening legacy intangibles decline by elapsed amortization. At November 30, the resulting model has **$10,719.819 million** of operating assets, **$2,584.325 million** of operating liabilities, **$2,650.000 million** of funded debt, and **$5,485.494 million** of book equity. In each period, noncash current assets scale with revenue at the opening ratio and operating current liabilities follow the assumed net working-capital balance. The model rolls PP&E, intangible cohorts, goodwill, and realizable tax assets. Remaining long-term operating balances are held in aggregate. Book equity rolls by net income less owner cash flow. The detailed script prints the grouped accounts and verifies the balance for each case and sensitivity. [Cadence, Q3 2026 Form 10-Q, balance sheet, cash-flow statement and Notes 4, 6 and 14](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, October 26, 2026 CFO commentary, guidance](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm)
- **Interest and net borrowing, A–D.** Interest uses each period’s opening principal. Legacy coupons are **4.20%** on $500 million due in 2027, **4.30%** on $1,000 million due in 2029, and **4.70%** on $1,000 million due in 2034. I use **4.955%** on the opening $150 million revolver, using November 27 SOFR of **3.98%** plus the midpoint contractual spread of **0.875%** and the **0.10%** adjustment. Calendar-year maturities roll at their model period ends. Replacement debt and incremental borrowing cost **5.75% A, 5.95% B, 6.75% C, and 6.45% D**. These are judgments referenced to **5.68%** for the ICE single-A index on November 27 and widened for higher investment or weaker cash generation. Net borrowing equals \(L\) times net investment, with negative amounts repaid. Maximum funded debt to unadjusted EBITDA is **1.01x, 1.04x, 1.26x, and 1.19x** respectively. Minimum EBIT interest coverage is **18.47x, 18.08x, 10.51x, and 14.67x**. Those are capacity checks against the disclosed **3.5x** ordinary funded-debt covenant and committed credit, with lender definitions and future refinancing terms still uncertain. A forecast shortfall would enter owner cash flow as a contribution at the same discount rate. All base going-concern cash flows are positive. [Cadence, Q3 2026 Form 10-Q, Note 5, revolver and senior notes](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [New York Fed, SOFR via FRED, November 27 row](https://fred.stlouisfed.org/data/SOFR) · [ICE Data Indices, Single-A Corporate Effective Yield via FRED, November 27 row](https://fred.stlouisfed.org/data/BAMLC0A3CAEY)

### Revenue and margin drivers

The common starting split applies filed nine-month category mix of **69% Core EDA, 15% IP, and 16% SD&A** to estimated FY2026. Hardware is assumed to be **18% of Core EDA**, reflecting its meaningful but undisclosed size. Volume-linked royalties are **12.5% of IP**, consistent with the **$86.2 million** of royalties on previously satisfied obligations during nine months against the rounded IP mix. Core software growth reflects design starts, intensity, and account economics. Hardware reflects units installed and leased or cloud capacity. IP license growth reflects new design-ins and delivery, while royalties reflect production volumes. SD&A reflects existing tools and, in B, incremental joint purchasing. Separate realized price, installed unit, and seat series are undisclosed. [Cadence, Q3 2026 Form 10-Q, Notes 3–4 and Item 2, product revenue](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, October 26, 2026 results, Business Highlights](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cdns10262026ex9901.htm)

**Fiscal revenue-growth inputs, judgments in percent.** Each list gives the inputs at periods **1 / 3 / 5 / 10**, with linear interpolation between points. B’s attach adds growth on prior fiscal SD&A revenue and peaks as customers shift procurement. Other cases have zero incremental attach in this definition.

| ID | Core software | Core hardware | IP licensing | IP royalties | Standalone SD&A | Incremental SD&A attach |
|---|---|---|---|---|---|---|
| A | 13 / 11 / 8 / 4 | 16 / 12 / 8 / 3.5 | 16 / 13 / 9 / 4 | 24 / 17 / 11 / 4.5 | 15 / 13 / 9 / 4.5 | 0 / 0 / 0 / 0 |
| B | 14 / 13 / 10 / 4.9 | 18 / 16 / 12 / 4 | 18 / 17 / 13 / 5 | 27 / 22 / 17 / 6 | 16 / 15 / 12 / 5.2 | 7 / 12 / 9 / 1 |
| C | 9 / 0 / −1 / 2.2 | 10 / −3 / −1 / 1.8 | 11 / 1 / 0 / 2 | 18 / 6 / 2 / 2.5 | 9 / 5 / 3 / 2.7 | 0 / 0 / 0 / 0 |
| D, before access loss | As A | As A | As A | As A | As A | 0 / 0 / 0 / 0 |

A’s early growth draws on growing qualified flows, reported hardware expansions, and the existing contract book. B adds successful cross-category contracts, with Nokia illustrating deployment and the Synopsys–Amazon agreement demonstrating a similar buying mechanism. C reduces growth in core design wins more sharply than existing IP royalty streams because older designs and contracts continue through the transition. In D, the assumed China exposures for the five streams in table order are **14.8%, 20%, 17%, 10%, and 7%** of their unrestricted revenue. The model removes **55%** of those amounts in FY2027, **75%** in FY2028, and **78%** thereafter. These are scenario judgments around Cadence’s **$855.573 million** trailing China revenue. Restricted revenue by customer and product is undisclosed. Restoration after the modeled loss would require both market access and customer requalification. [Cadence, Q3 2026 Form 10-Q, Notes 3 and 17 and export-control risk factors](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, Nokia deployment, customer statement and workflow](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-ai-super-agents-enable-nokia-to-accelerate-electronic.html) · [Synopsys and Amazon, September 30, 2026, agreement terms and scope](https://news.synopsys.com/2026-09-30-Synopsys-and-Amazon-Announce-Strategic,-Multi-year-IP-Agreement-for-Custom-Silicon-Collaboration-Also-Extends-to-Cloud-and-AI-Powered-Engineering) · [TSMC, EDA Alliance, certification matrices](https://www.tsmc.com/english/dedicatedFoundry/oip/eda_alliance) · [BIS, affiliates-rule stay, 91 FR 70789–70790](https://www.govinfo.gov/content/pkg/FR-2026-11-09/html/2026-22793.htm)

**Cost and reinvestment inputs, judgments in percent of sales.** Intermediate years interpolate linearly. Gross margin here precedes acquired amortization. R&D, selling, G&A, and gross costs include their allocated SBC. The SBC column is a memo. Other operating costs cover recurring restructuring and related operating work outside those expense ratios. The initial other capital rate transitions to the mature investment requirement after period 5.

| ID | Period | Gross margin before acquired amort. | R&D | Selling | G&A | Other op. costs | SBC | Capex | Other D&A | Closing noncash WC | Initial other capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 88.4 | 32.8 | 14.7 | 5.7 | 0.9 | 8.9 | 3.6 | 2.4 | 2.3 | 1.6 |
| A | 3 | 89.2 | 32.5 | 14.2 | 5.2 | 0.7 | 8.5 | 3.6 | 2.45 | 3.5 | 1.9 |
| A | 5 | 89.2 | 32.7 | 14.2 | 5.2 | 0.7 | 8.3 | 3.5 | 2.5 | 3.5 | 2.2 |
| A | 10 | 87.9 | 32.8 | 14.5 | 5.3 | 0.8 | 8.0 | 3.2 | 2.6 | 3.0 | 2.2 |
| B | 1 | 88.1 | 33.3 | 15.1 | 5.7 | 1.1 | 9.2 | 4.0 | 2.5 | 3.5 | 2.5 |
| B | 3 | 89.2 | 32.7 | 14.6 | 5.2 | 1.0 | 8.9 | 4.3 | 2.65 | 5.0 | 3.2 |
| B | 5 | 89.9 | 31.5 | 13.8 | 4.9 | 0.9 | 8.6 | 4.1 | 2.85 | 5.0 | 3.5 |
| B | 10 | 89.5 | 31.8 | 14.1 | 5.0 | 0.8 | 8.3 | 3.5 | 2.9 | 4.5 | 3.5 |
| C | 1 | 87.5 | 33.6 | 15.3 | 5.9 | 1.1 | 9.0 | 3.2 | 2.4 | 3.2 | 0.8 |
| C | 3 | 84.5 | 35.4 | 16.2 | 6.3 | 1.6 | 9.4 | 3.0 | 2.4 | 4.5 | 0.7 |
| C | 5 | 83.3 | 35.3 | 15.9 | 6.3 | 1.5 | 9.2 | 2.7 | 2.35 | 3.7 | 0.65 |
| C | 10 | 83.1 | 34.9 | 15.7 | 6.2 | 1.2 | 8.8 | 2.5 | 2.3 | 3.0 | 0.65 |
| D | 1 | 87.4 | 34.3 | 15.0 | 6.2 | 1.1 | 9.0 | 3.4 | 2.4 | 4.2 | 1.4 |
| D | 3 | 86.9 | 34.5 | 15.1 | 6.1 | 1.1 | 8.8 | 3.3 | 2.4 | 3.8 | 1.4 |
| D | 5 | 88.2 | 33.6 | 14.7 | 5.7 | 0.9 | 8.5 | 3.2 | 2.45 | 3.3 | 1.5 |
| D | 10 | 87.4 | 33.4 | 14.5 | 5.5 | 0.9 | 8.1 | 3.1 | 2.5 | 3.0 | 1.5 |

- **Cost bridge and durability, A–D.** Research gives **85.68%** trailing gross margin, **33.30%** R&D, and **8.86%** SBC. FY2025 EBIT margin was **30.60%** after adding back the export settlement charge. For the December stub I use gross margin before acquired amortization of **88.3%**, R&D **32.3%**, selling **14.7%**, G&A **5.4%**, SBC **9.0%** as a memo, and other D&A **2.4%**. Residual operating cost reconciles to guidance. The FY2026 restructuring plan supports some overhead relief. Its disclosed liability and payment horizon give no verified savings target, so the forecast retains recurring restructuring and support expense. A scales selling and administration, B spreads engineering across more paid deployments, C retains the cost of technical competition on a smaller revenue base, and D funds compliance and product development through the geographic loss. The historic export fine, gains on invested assets, and cash interest income are excluded from normalized earnings. [Cadence, FY2025 Form 10-K, Item 7, Cost of Revenue and Operating Expenses, and Item 8](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm) · [Cadence, Q3 2026 Form 10-Q, income statement, Notes 6–7 and 9–10 and Item 2, Operating Margin](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)
- **Capex, working capital, and technology investment, A–D.** Trailing capex was **$204.295 million**, other D&A **$143.748 million**, and research’s five-line working-capital investment **$254.683 million**. The cash schedule includes both changes in noncash working capital and additions to the minimum operating cash balance. The early noncash working-capital buildup in B and D reflects installation, inventory, and collection timing. C subsequently releases some working capital. B keeps the highest capex burden given compute infrastructure and systems deployment. I model cash technology purchases and smaller acquisitions within other reinvestment, with **40%** recognized as new identifiable intangible assets amortized over **seven years** beginning the next period, and **60%** as goodwill. The split and life are judgments informed by Hexagon’s purchase allocation. Legacy acquired amortization comes from Note 6 through FY2031. I spread its filed **$460.077 million** thereafter balance over FY2032–FY2036 at **$170 million, $140 million, $90 million, $45 million, and $15.077 million**. It is phased by months into November-end periods. **58%** of acquired amortization goes to cost of revenue, based on the nine-month split. The company disclosed a forthcoming internal-use software accounting change. The model keeps historical classifications until a material change in capitalization can be quantified. [Cadence, Q3 2026 Form 10-Q, Notes 1–2, 4, 6 and 14](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, FY2025 Form 10-K, cash-flow statement and Note 6](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm)
- **Tax, A–D.** The U.S. federal statutory rate is **21%**. Cadence reported effective rates of **24.4% in FY2024**, **27.1% in FY2025**, and **26.3%** for the first nine months of 2026. Cash taxes were about **$510.0 million**, **$247.367 million**, and **$497.202 million** for FY2024, FY2025, and the latest trailing period. I use normalized tax on income before tax of **25.5%** for A and B, **26.0%** for C, and **26.5%** for D. State and foreign tax and income mix explain the increment over federal statutory tax. The scenario premiums in C and D are judgments about weaker credit and geographic mix. Finite tax savings of **$30 million, $30 million, $25 million, and $15 million** in periods 1–4 reduce the opening deferred tax asset and reduce other net reinvestment. The filing reports **$125.267 million** of tax-credit carryforwards, **$12.801 million** of tax-effected operating-loss carryforwards, a **$305.835 million** asset from prior R&D capitalization, and a **$104.782 million** valuation allowance. I use partial credit and prior R&D recovery without a separate assumed NOL benefit. Utilization by jurisdiction and timing are uncertain. Ordinary ongoing R&D credits are reflected in the normalized rate. [Cadence, FY2025 Form 10-K, Item 7, cash tax payments, and Note 8, tax reconciliation and deferred tax assets](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm) · [Cadence, Q3 2026 Form 10-Q, cash-flow statement and Item 2, Income Taxes](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)
- **Mature investment and returns, A–D.** Terminal growth of **3.5% A, 4.0% B, 2.0% C, and 3.0% D** reflects the scale of the remaining product opportunity. B retains the broadest sustained expansion, while C’s mature revenue grows around long-run inflation. The Federal Reserve’s September 2026 longer-run medians of **2.0% real GDP growth** and **2.0% PCE inflation** provide a nominal growth reference. Starting after period 5, cash technology investment moves toward the amount needed to reconcile the period-10 capex, D&A, and operating working-capital ratios to the prescribed terminal \(g/R\) rule. This implies more continuing technology spending than the early selective-investment budgets. It makes the cost of growth explicit as legacy amortization rolls off. Cadence’s historical acquisition outlays, and ANSYS’s uneven acquisition spending, show that such spending can be substantial and lumpy. The model costs the recurring cash need in aggregate, so its allocation between purchases of technology and small acquisitions remains uncertain. [Federal Reserve, September 16, 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) · [Cadence, FY2025 Form 10-K, cash-flow statement and Note 6](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm) · [ANSYS, FY2024 Form 10-K, cash-flow statement and Note 5, Acquisitions](https://www.sec.gov/Archives/edgar/data/1013462/000101346225000009/anss-20241231.htm)

**Historical return benchmark.** Cadence’s historical NOPAT uses EBIT plus the filed contingent-liability charge, with normalized tax at **25.5%**. Invested capital averages beginning and ending goodwill-inclusive book capital, net of nonoperating cash and investments under the same operating cash convention. The latest trailing result uses ending capital because the Hexagon purchase significantly changed the asset base. ANSYS is a mature software and simulation comparator with a different mix and purchase history. I use **14.0%** incremental return for A, B, and D, between the ANSYS book comparison and Cadence’s latest ending-capital return. The judgment discounts Cadence’s historical returns for competition and the higher capital needed to replace technology at scale. C’s residual specialist advantages do not support a company-wide excess return. [Cadence, FY2024 Form 10-K, Item 8, financial statements and Note 16](https://www.sec.gov/Archives/edgar/data/813672/000081367225000024/cdns-20241231.htm) · [Cadence, FY2025 Form 10-K, Item 8, financial statements and balance sheet components](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm) · [ANSYS, FY2024 Form 10-K, balance sheets, income statements and tax provision](https://www.sec.gov/Archives/edgar/data/1013462/000101346225000009/anss-20241231.htm)

| Benchmark | Beginning capital | Ending capital | NOPAT | Derived ROIC |
|---|---:|---:|---:|---:|
| Cadence FY2024 | 2,980.99 | 4,473.08 | 1,012.52 | 27.17% |
| Cadence FY2025 | 4,473.08 | 4,996.12 | 1,207.34 | 25.50% |
| Cadence trailing to September 2026, ending capital | — | 8,126.85 | $1,773.695 million EBIT × 74.5% | 16.26% |
| ANSYS FY2024 | 5,397.36 | 5,470.37 | 575.75 | 10.60% |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 33.22% | Software reuse and support scale, with R&D at 32.8% of sales and capex at 3.2% | Embedded qualified Core EDA workflows and scale in reused engines | 14.00% | Cadence trailing ending-capital ROIC 16.26% and ANSYS FY2024 10.60% |
| B | 36.23% | Paid cross-category renewals and shared engineering, with R&D at 31.8% and capex at 3.5% | Core workflow captivity and scale, extended to repeatedly used chip-to-system workflows | 14.00% | Same book benchmarks. The upside is carried mainly by operating growth and reuse. |
| C | 24.16% | Price and mix erosion, narrower scope, R&D at 34.9%, and capex at 2.5% | No company-wide moat qualifies | 9.34% | — |
| D | 32.07% | Remaining geographic scale, persistent compliance costs, R&D at 33.4%, and capex at 3.1% | Qualified Core EDA workflows and scale in accessible markets | 14.00% | Same book benchmarks applied to the accessible business |

## Sensitivities

Rate runs retain periods 1–10 operating inputs and change C’s terminal \(R\) with \(r\). The no-new-borrowing run sets incremental net borrowing to zero while scheduled debt rolls. The pre-fade run applies period-5 EBIT margin, capex, D&A, and noncash working-capital ratios in periods 6–10 and in the terminal calculation. All figures are floored dollars per share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 159.35 | 113.60 | 124.15 | 135.82 |
| B | 230.69 | 155.53 | 170.48 | 188.11 |
| C | 60.91 | 49.19 | 52.41 | 51.35 |
| D | 126.52 | 91.90 | 101.00 | 104.52 |
| E | 0.00 | 0.00 | 0.00 | 0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Qualified Workflows | 0.55 | $132.57 |
| B | Integrated Systems | 0.20 | $186.03 |
| C | Workflow Displacement | 0.15 | $54.36 |
| D | China Access Loss | 0.09 | $106.47 |
| E | Financial Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted, using unrounded outcome values** | **1.00** | **$127.85** |