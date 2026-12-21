# 02 Model — Triumph Financial

**Constants:** `r = 0.0484 + 0.0462 = 0.0946` exactly. The U.S. Treasury’s latest published nominal 10-year par yield at the valuation cutoff was **4.84% on December 15, 2026**. Damodaran’s monthly implied U.S. equity risk premium, trailing 12 months with adjusted payout, was **4.62% on December 1, 2026**. Valuation date **December 16, 2026**. Diluted shares **24,154,951**. Excess assets **$0.0m**. `L = 113.491 / 1,092.051 = 0.1039246335564914092839986411`. Perpetual growth `g = 0.0325`. Dollar schedules are in **USD millions**, except per-share amounts and unit prices. [U.S. Treasury, Daily Treasury Par Yield Curve Rates and latest 10-year observation][Treasury] [Damodaran, Equity Risk Premiums, December update][ERP] [Triumph, September 2026 Form 10-Q, cover, balance sheet and Note 14][Q3].

## 1. Outcome schedules

**The probability-weighted value is $62.55 per common share.** All three going concerns use ten annual periods ending December 16, 2027 through December 16, 2036. Period-10 revenue growth is 4.14% in A, 3.23% in B and 2.66% in C. Each is within two percentage points of 3.25%, and the model assumes growth converges to 3.25% from period 11.

### Opening balance and period 1

The September balance sheet supplies $933.560m of common equity, $45.000m of preferred and $113.491m of carrying-value parent debt. The estimated diluted denominator adds the latest quarterly diluted increment of 233,441 shares to the October 19 count of 23,921,510. Bank liquidity, pledged securities, strategic holdings and parent cash reserved for obligations stay in operations. No freely distributable surplus was established from the bank and parent disclosures. The last separately disclosed parent cash was $10.75m at December 2025. [Triumph, September 2026 Form 10-Q, balance sheet, Notes 3 and 14 and Item 2 Liquidity][Q3] [Triumph, FY 2025 Form 10-K, Note 20 Parent Company Only][K25].

The September-to-valuation-date bridge uses 77 of 92 fourth-quarter days. It starts from Q3 segment results and estimates Q4 operating revenue of $129.1m, including $55.5m Banking, $46.5m Factoring, $24.5m Payments and $2.6m Intelligence, before parent interest. It uses management’s roughly $100m core noninterest expense expectation and a $5.6m provision estimate. The bridge estimates **$12.91m** of pre-valuation common earnings, **$4.91m** of cash retained after modeled reinvestment and financing, and **$1,105.89m** of invested capital at valuation. Opening common equity is **$946.47m** and opening debt is **$114.42m**. The retained cash is in opening operations. The September-to-December earnings are outside the discounted cash flows. No interim balance sheet was available to establish the actual cash movements. The December 30 preferred payment falls inside period 1. [Triumph, Q3 2026 shareholder letter, Enterprise Financial Results and Expense Forecast][L3] [Triumph, September 2026 Form 10-Q, Item 1 and Note 17][Q3] [Triumph, November 30, 2026 Form 8-K, Item 8.01][Pref].

Period 1 takes **15/92 of modeled Q4 2026 and 350/365 of modeled FY 2027**. The comparable full FY 2027 model has $541.9m of operating revenue, $313.8m of transportation revenue, $401.9m of expense and $84.2m of common earnings, or **$3.49 per diluted share**. Management’s illustrative $3.50 depended on low-double-digit transportation growth, normalized credit costs and expenses below $400m. The model gives transportation growth of **19.1%** from its comparable FY 2026 estimate of $263.6m. Factoring starts close to its latest annualized net-revenue pace and adds funded invoices. Payments grows faster as paid invoices, fee capture and funded services rise. The higher provision and expense forecast absorb much of the incremental revenue. Q3 Payments revenue of $23.5m annualizes to about $94m, versus $112.6m in the period-1 schedule. This ramp is an assumption that the recently connected business produces recurring activity. [Triumph, Q3 2026 shareholder letter, 2027 earnings framework, Payments and Factoring][L3] [Triumph, September 2026 Form 10-Q, Note 17, nine-month segment tables][Q3].

### How the schedules work

- **Income.** Operating revenue includes deposit and other operating funding costs. Operating profit deducts noninterest expense and credit provision, before interest on discretionary parent debt. The forecast allocates deposit costs and internal float and funding credits once, so internal transfers cancel on consolidation. Noninterest expense includes D&A and SBC. The preferred dividend is $3.20625m per full period. SBC remains an owner cost, with the share count fixed as required.
- **Balance sheet.** Gross loans comprise core bank, warehouse, factoring and payment advances. ACL is a contra-asset. Liquid assets include cash and marketable operating securities. Operating liabilities include deposits, matched settlement and asset-backed funding, lease liabilities and ordinary accruals. Operating rent remains in expense. No material defined-benefit pension obligation required a separate financing classification. Preferred is **$45.0m in every balance-sheet row**. Forecast assets equal deposits, other operating liabilities, parent debt, preferred and common equity. CET1 is an estimate based on the filed capital-to-book bridge and modeled exposures, rather than a forecast of regulatory filings. [Triumph, September 2026 Form 10-Q, balance sheet, Notes 8, 11 and 17, and Liquidity][Q3] [Triumph, FY 2025 Form 10-K, employee benefit and cash-flow disclosures][K25].
- **Owner cash.** Common net income plus D&A, less capex, working-capital investment and net funded financial investment, plus parent borrowing. Net funded financial investment measures the change in loans net of ACL plus liquid assets less operating deposits. Provision includes expected net charge-offs plus reserve movements, so the change in ACL reconciles cash and book earnings. Parent borrowing is `L × total net investment`, including repayment when net investment is negative. Interest is charged on opening debt, and maturing claims are refinanced. Cash flows are discounted at period end. The calculation uses repeated decimal multiplication, and all 30 annual balance and cash reconciliations passed.
- **Cycle.** From the P2 peak to P4 trough, the underlying freight spending index falls about **14%** after allowing for trend growth. Both invoice volume and face value fall. Credit provision and liquidity retention rise in P3–4. Recovering volume and reserve releases lift income in P5–6, so P6’s provision is temporarily low. Late-period charge-offs return to through-cycle levels. A can grow group revenue through the trough because new fee and partner revenue offsets the contraction. B flattens, and C loses customers during the downturn. [U.S. Census, Quarterly Services Survey, truck transportation, 2020 and 2022–24 cycle observations][QSS] [Triumph, FY 2024 Form 10-K, Factoring losses and revenue history][K24].

### A — Partner Network

**$91.97 per share, unfloored and floored.** Broker and partner fees, paid settlement and external data expand while funding stays concentrated in short-duration receivables. P5 revenue is **$719.3m**, 8.16% above research size. P10 revenue is **$1,051.5m**, 1.11% above. A’s P10 Payments and Intelligence revenues total $400.3m. The higher late margin depends on paid distribution and repeated data use across counterparties. P10 pretax Payments margin is 45.0%, and pretax factoring margin on gross factoring revenue is 50.7%. The latter sits below Triumph’s FY 2022 reported peak of about 57%, but above management’s 40% long-term threshold. [Triumph, November 2026 Transfix agreement][Transfix] [Triumph, Q3 2026 shareholder letter, segment targets and actual margins][L3] [Triumph, FY 2022 Form 10-K, Factoring metrics][K22].

| P | Bank | Factor | Pay | Data | Revenue | Opex | Credit | Operating profit / margin | Parent interest | Tax | Net to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 227.8 | 186.2 | 112.6 | 14.1 | 540.7 | 401.7 | 18.5 | 120.5 / 22.28% | 7.9 | 26.2 | 83.3 |
| 2 | 233.6 | 209.8 | 129.8 | 21.7 | 594.9 | 421.9 | 21.8 | 151.2 / 25.42% | 8.0 | 33.8 | 106.2 |
| 3 | 237.0 | 206.9 | 136.4 | 29.3 | 609.6 | 436.9 | 46.2 | 126.5 / 20.75% | 7.8 | 28.8 | 86.7 |
| 4 | 236.6 | 199.5 | 141.6 | 36.9 | 614.6 | 450.7 | 51.1 | 112.7 / 18.34% | 7.5 | 25.9 | 76.1 |
| 5 | 240.5 | 259.4 | 174.7 | 44.7 | 719.3 | 481.1 | 17.8 | 220.4 / 30.64% | 7.4 | 52.9 | 157.0 |
| 6 | 246.7 | 292.0 | 209.7 | 57.2 | 805.6 | 511.4 | 10.3 | 283.8 / 35.23% | 7.8 | 68.7 | 204.2 |
| 7 | 252.9 | 313.7 | 239.7 | 69.8 | 876.1 | 540.3 | 22.5 | 313.3 / 35.76% | 8.0 | 76.0 | 226.1 |
| 8 | 259.0 | 335.0 | 270.1 | 82.7 | 946.7 | 570.4 | 30.3 | 345.9 / 36.54% | 8.3 | 84.4 | 250.0 |
| 9 | 268.0 | 359.7 | 287.8 | 94.2 | 1,009.7 | 599.5 | 35.4 | 374.8 / 37.12% | 8.6 | 91.5 | 271.4 |
| 10 | 277.7 | 373.6 | 298.8 | 101.5 | 1,051.5 | 619.0 | 33.3 | 399.3 / 37.97% | 9.0 | 97.6 | 289.5 |

| P | Gross loans | ACL | Liquid assets | PP&E + software | Goodwill + intangibles | Other assets | Assets | Deposits | Other op. liabilities | Debt | Common equity | CET1 proxy |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,810.4 | 41.8 | 1,236.9 | 147.0 | 385.0 | 267.1 | 7,804.6 | 6,575.7 | 122.3 | 114.5 | 947.2 | 9.31% |
| 2 | 6,053.0 | 46.6 | 1,225.1 | 155.8 | 377.0 | 273.0 | 8,037.2 | 6,773.8 | 125.9 | 117.7 | 974.8 | 9.50% |
| 3 | 6,050.1 | 63.5 | 1,187.2 | 164.8 | 370.0 | 271.8 | 7,980.4 | 6,687.0 | 124.3 | 121.0 | 1,003.1 | 10.03% |
| 4 | 5,991.2 | 71.9 | 1,143.9 | 174.1 | 364.3 | 269.8 | 7,871.4 | 6,583.8 | 122.4 | 120.6 | 999.6 | 10.15% |
| 5 | 6,615.4 | 61.5 | 1,175.5 | 183.5 | 360.2 | 285.4 | 8,558.5 | 7,192.3 | 133.7 | 127.6 | 1,059.9 | 10.16% |
| 6 | 7,097.8 | 52.5 | 1,230.4 | 193.6 | 357.7 | 297.8 | 9,124.8 | 7,697.8 | 143.1 | 132.9 | 1,105.9 | 10.15% |
| 7 | 7,449.3 | 53.6 | 1,271.6 | 204.3 | 356.4 | 306.5 | 9,534.4 | 8,049.0 | 149.7 | 138.3 | 1,152.4 | 10.29% |
| 8 | 7,784.2 | 58.4 | 1,311.6 | 215.5 | 355.8 | 314.6 | 9,923.3 | 8,380.8 | 155.8 | 143.6 | 1,198.2 | 10.43% |
| 9 | 8,225.6 | 64.2 | 1,361.2 | 226.4 | 355.8 | 324.1 | 10,428.9 | 8,815.9 | 163.9 | 150.1 | 1,254.0 | 10.55% |
| 10 | 8,500.1 | 66.3 | 1,392.0 | 236.5 | 355.8 | 330.0 | 10,748.1 | 9,087.8 | 169.0 | 154.5 | 1,291.8 | 10.64% |

| P | D&A | Capex | Working-capital investment | Net funded financial investment | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35.6 | 34.9 | 2.8 | −1.3 | 0.1 | 82.6 | 75.4 |
| 2 | 36.4 | 37.1 | 2.2 | 27.9 | 3.2 | 78.5 | 65.5 |
| 3 | 37.2 | 39.2 | 0.4 | 29.2 | 3.3 | 58.4 | 44.5 |
| 4 | 37.8 | 41.4 | −0.1 | −7.4 | −0.4 | 79.6 | 55.5 |
| 5 | 38.2 | 43.5 | 4.3 | 57.7 | 7.0 | 96.7 | 61.5 |
| 6 | 38.7 | 46.3 | 3.0 | 40.7 | 5.3 | 158.2 | 91.9 |
| 7 | 39.8 | 49.2 | 2.2 | 40.4 | 5.4 | 179.6 | 95.4 |
| 8 | 41.5 | 52.0 | 2.0 | 38.5 | 5.3 | 204.3 | 99.1 |
| 9 | 43.2 | 54.2 | 1.3 | 50.1 | 6.5 | 215.5 | 95.6 |
| 10 | 45.4 | 55.5 | 0.9 | 31.2 | 4.4 | 251.7 | 102.0 |

### B — Embedded Workflow

**$62.16 per share, unfloored and floored.** Existing customers buy more services and renew at higher realized revenue per invoice, with limited third-party platform revenue. P5 revenue is **$655.7m**, 7.50% above research size. P10 revenue is **$847.9m**, 1.54% above. P10 Payments pretax margin reaches 37.4% and gross Factoring pretax margin 47.7%. The modeled improvement after the downturn comes from invoice recovery, lower manual servicing cost, and utilization of existing integrations. The long-run return assumption allows competing platforms and customer renegotiation to erode the incremental premium after P10. [Triumph, Q3 2026 shareholder letter, broker revenue per invoice and automation][L3] [Cass, March 2026 investor presentation, processing and funding metrics][CassDeck].

| P | Bank | Factor | Pay | Data | Revenue | Opex | Credit | Operating profit / margin | Parent interest | Tax | Net to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 227.8 | 186.2 | 112.6 | 14.1 | 540.7 | 401.7 | 18.5 | 120.5 / 22.28% | 7.9 | 26.2 | 83.3 |
| 2 | 233.3 | 205.4 | 124.0 | 17.5 | 580.3 | 416.0 | 21.4 | 143.0 / 24.63% | 8.0 | 31.7 | 100.0 |
| 3 | 236.3 | 199.1 | 124.5 | 20.8 | 580.7 | 424.8 | 45.4 | 110.4 / 19.02% | 7.7 | 24.8 | 74.7 |
| 4 | 235.3 | 188.9 | 124.1 | 24.1 | 572.3 | 432.4 | 49.9 | 90.0 / 15.72% | 7.4 | 20.2 | 59.1 |
| 5 | 238.8 | 242.2 | 147.4 | 27.4 | 655.7 | 454.5 | 17.0 | 184.3 / 28.10% | 7.3 | 43.9 | 130.0 |
| 6 | 244.2 | 267.0 | 166.6 | 31.3 | 709.2 | 474.1 | 9.4 | 225.6 / 31.81% | 7.6 | 54.2 | 160.6 |
| 7 | 249.4 | 281.6 | 180.3 | 35.3 | 746.6 | 492.0 | 21.1 | 233.5 / 31.27% | 7.7 | 56.1 | 166.4 |
| 8 | 254.4 | 295.6 | 193.5 | 39.3 | 782.9 | 510.5 | 28.3 | 244.0 / 31.17% | 8.0 | 59.0 | 173.8 |
| 9 | 262.1 | 313.6 | 202.0 | 43.6 | 821.3 | 531.4 | 32.8 | 257.1 / 31.31% | 8.2 | 62.2 | 183.5 |
| 10 | 270.4 | 323.6 | 207.6 | 46.3 | 847.9 | 545.4 | 30.7 | 271.7 / 32.05% | 8.5 | 65.8 | 194.2 |

| P | Gross loans | ACL | Liquid assets | PP&E + software | Goodwill + intangibles | Other assets | Assets | Deposits | Other op. liabilities | Debt | Common equity | CET1 proxy |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,810.4 | 41.8 | 1,236.9 | 147.0 | 385.0 | 267.1 | 7,804.6 | 6,575.7 | 122.3 | 114.5 | 947.2 | 9.31% |
| 2 | 6,013.8 | 46.3 | 1,213.2 | 155.1 | 377.0 | 271.6 | 7,984.4 | 6,727.4 | 125.1 | 117.1 | 969.8 | 9.48% |
| 3 | 5,977.0 | 62.8 | 1,164.2 | 162.9 | 370.0 | 269.1 | 7,880.5 | 6,599.9 | 122.7 | 119.8 | 993.1 | 9.99% |
| 4 | 5,890.3 | 70.7 | 1,110.6 | 170.5 | 364.3 | 266.0 | 7,731.1 | 6,462.1 | 120.1 | 118.9 | 984.9 | 10.08% |
| 5 | 6,463.1 | 60.1 | 1,128.6 | 178.0 | 360.2 | 279.9 | 8,349.6 | 7,011.7 | 130.4 | 125.0 | 1,037.6 | 10.06% |
| 6 | 6,862.4 | 50.8 | 1,171.6 | 185.5 | 357.7 | 289.4 | 8,815.8 | 7,432.1 | 138.2 | 128.9 | 1,071.5 | 10.01% |
| 7 | 7,134.1 | 51.4 | 1,201.5 | 193.1 | 356.4 | 295.3 | 9,129.0 | 7,701.9 | 143.2 | 132.9 | 1,105.9 | 10.11% |
| 8 | 7,388.8 | 55.4 | 1,230.2 | 200.7 | 355.8 | 300.7 | 9,420.8 | 7,952.1 | 147.9 | 136.8 | 1,139.1 | 10.21% |
| 9 | 7,747.6 | 60.4 | 1,276.0 | 208.5 | 355.8 | 308.5 | 9,835.9 | 8,310.8 | 154.5 | 141.9 | 1,183.7 | 10.31% |
| 10 | 7,970.4 | 62.2 | 1,304.2 | 216.0 | 355.8 | 313.4 | 10,097.6 | 8,534.8 | 158.7 | 145.4 | 1,213.7 | 10.39% |

| P | D&A | Capex | Working-capital investment | Net funded financial investment | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35.6 | 34.9 | 2.8 | −1.3 | 0.1 | 82.6 | 75.4 |
| 2 | 36.2 | 36.3 | 1.7 | 23.4 | 2.6 | 77.4 | 64.6 |
| 3 | 36.8 | 37.6 | −0.1 | 25.4 | 2.7 | 51.4 | 39.2 |
| 4 | 37.0 | 38.9 | −0.5 | −10.5 | −0.9 | 67.3 | 46.9 |
| 5 | 36.9 | 40.2 | 3.6 | 51.8 | 6.1 | 77.3 | 49.2 |
| 6 | 36.8 | 41.8 | 1.7 | 31.2 | 3.9 | 126.6 | 73.6 |
| 7 | 37.2 | 43.4 | 0.9 | 31.2 | 4.0 | 132.0 | 70.1 |
| 8 | 38.0 | 45.0 | 0.8 | 29.3 | 3.9 | 140.6 | 68.2 |
| 9 | 39.0 | 46.9 | 1.1 | 40.8 | 5.2 | 138.9 | 61.6 |
| 10 | 40.6 | 48.0 | 0.8 | 25.3 | 3.5 | 164.1 | 66.5 |

### C — Broker Control

**$35.80 per share, unfloored and floored.** Paid routing declines from 42m annualized invoices in P1 to 30m in P10. Retrenchment reduces spending on distribution and standalone Intelligence. A smaller Payments operation remains profitable at a **22.1% P10 pretax margin**. The retained Factoring book earns a **41.5% pretax margin on gross factoring revenue** with lower realized fees and narrower scale economics than A or B. P5 revenue is **$521.0m**, 6.34% above research size. P10 revenue is **$589.1m**, 6.15% above. The bank and factoring recovery after P4 supplies most residual cash generation. [Triumph, Q3 2026 shareholder letter, unit economics][L3] [Truckstop, first-year Financial volumes and broker QuickPay terms][Truckstop] [OTR Solutions, Epay Manager and competitor expansion][OTR].

| P | Bank | Factor | Pay | Data | Revenue | Opex | Credit | Operating profit / margin | Parent interest | Tax | Net to common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 227.8 | 186.2 | 112.6 | 14.1 | 540.7 | 401.7 | 18.5 | 120.5 / 22.28% | 7.9 | 26.2 | 83.3 |
| 2 | 231.9 | 191.1 | 110.2 | 13.9 | 547.1 | 400.5 | 19.8 | 126.8 / 23.18% | 8.0 | 27.7 | 87.9 |
| 3 | 231.7 | 174.3 | 97.3 | 13.6 | 517.0 | 393.8 | 42.1 | 81.1 / 15.69% | 7.6 | 17.5 | 52.8 |
| 4 | 227.8 | 156.4 | 85.4 | 13.2 | 482.8 | 386.1 | 45.0 | 51.7 / 10.71% | 7.1 | 10.7 | 30.6 |
| 5 | 228.5 | 190.8 | 88.9 | 12.9 | 521.0 | 389.6 | 13.4 | 118.0 / 22.66% | 6.8 | 27.4 | 80.6 |
| 6 | 231.5 | 201.7 | 93.1 | 13.3 | 539.6 | 395.5 | 7.2 | 136.9 / 25.37% | 7.0 | 32.1 | 94.6 |
| 7 | 234.9 | 204.5 | 94.1 | 13.7 | 547.2 | 400.2 | 17.3 | 129.7 / 23.70% | 7.0 | 30.4 | 89.1 |
| 8 | 238.2 | 206.7 | 94.5 | 14.2 | 553.6 | 405.4 | 23.0 | 125.2 / 22.62% | 7.1 | 29.5 | 85.4 |
| 9 | 244.2 | 217.4 | 97.2 | 15.0 | 573.8 | 418.0 | 26.7 | 129.2 / 22.51% | 7.2 | 30.5 | 88.3 |
| 10 | 251.3 | 223.0 | 99.2 | 15.6 | 589.1 | 426.7 | 24.8 | 137.7 / 23.37% | 7.4 | 32.6 | 94.5 |

| P | Gross loans | ACL | Liquid assets | PP&E + software | Goodwill + intangibles | Other assets | Assets | Deposits | Other op. liabilities | Debt | Common equity | CET1 proxy |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,810.4 | 41.8 | 1,236.9 | 147.0 | 385.0 | 267.1 | 7,804.6 | 6,575.7 | 122.3 | 114.5 | 947.2 | 9.31% |
| 2 | 5,845.3 | 45.0 | 1,173.3 | 153.1 | 377.0 | 266.3 | 7,770.2 | 6,539.4 | 121.6 | 114.8 | 949.4 | 9.40% |
| 3 | 5,661.3 | 59.4 | 1,087.1 | 157.4 | 370.0 | 259.1 | 7,475.4 | 6,245.8 | 116.1 | 115.2 | 953.3 | 9.85% |
| 4 | 5,451.4 | 65.4 | 999.0 | 160.0 | 364.3 | 252.0 | 7,161.4 | 5,966.0 | 110.9 | 112.2 | 927.3 | 9.84% |
| 5 | 5,807.0 | 54.0 | 971.4 | 161.4 | 360.2 | 259.1 | 7,505.2 | 6,278.2 | 116.7 | 114.9 | 950.4 | 9.71% |
| 6 | 6,050.4 | 44.8 | 1,001.5 | 163.1 | 357.7 | 264.6 | 7,792.5 | 6,548.0 | 121.7 | 116.2 | 961.6 | 9.56% |
| 7 | 6,183.7 | 44.5 | 1,020.7 | 164.9 | 356.4 | 267.1 | 7,948.3 | 6,685.7 | 124.3 | 117.8 | 975.6 | 9.60% |
| 8 | 6,300.8 | 47.3 | 1,038.7 | 167.0 | 355.8 | 269.2 | 8,084.2 | 6,804.8 | 126.5 | 119.3 | 988.6 | 9.64% |
| 9 | 6,553.6 | 51.1 | 1,080.2 | 169.8 | 355.8 | 274.6 | 8,382.8 | 7,066.8 | 131.4 | 122.6 | 1,017.0 | 9.71% |
| 10 | 6,709.8 | 52.3 | 1,105.8 | 172.8 | 355.8 | 278.0 | 8,569.8 | 7,229.8 | 134.4 | 124.8 | 1,035.8 | 9.76% |

| P | D&A | Capex | Working-capital investment | Net funded financial investment | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35.6 | 34.9 | 2.8 | −1.3 | 0.1 | 82.6 | 75.4 |
| 2 | 35.7 | 33.8 | −0.1 | 4.5 | 0.3 | 85.6 | 71.5 |
| 3 | 35.5 | 32.7 | −1.8 | 8.9 | 0.5 | 48.9 | 37.3 |
| 4 | 34.6 | 31.6 | −1.9 | −24.1 | −3.0 | 56.6 | 39.5 |
| 5 | 33.1 | 30.4 | 1.3 | 27.1 | 2.7 | 57.6 | 36.6 |
| 6 | 31.8 | 30.9 | 0.4 | 13.0 | 1.3 | 83.3 | 48.4 |
| 7 | 30.9 | 31.5 | 0.0 | 15.1 | 1.6 | 75.2 | 39.9 |
| 8 | 30.5 | 32.0 | −0.1 | 13.2 | 1.5 | 72.4 | 35.1 |
| 9 | 30.5 | 33.2 | 0.5 | 28.4 | 3.3 | 59.9 | 26.6 |
| 10 | 31.0 | 34.0 | 0.4 | 17.6 | 2.2 | 75.7 | 30.7 |

### D — Capital Restructuring

**Unfloored present value of −$12.61 per share, floored to $0.00.** The conditional mid-case is a forced sale or bank resolution at the end of P4, during the credit and liquidity trough. The workout uses the September asset mix as a starting exposure proxy and applies haircuts to gross loans, before allowances, so the ACL is not deducted a second time. It assumes no common distributions before resolution. The FDIC’s 2023 Signature and Silicon Valley Bridge Bank transactions show substantial discounts can occur in resolution, although their asset mixes and loss-sharing arrangements differ. These are disposal judgments rather than marked loan prices. [Triumph, September 2026 Form 10-Q, Items 1–2, balance sheet, loan fair values and liquidity][Q3] [FDIC, 2023 Annual Report, Receivership Management, Signature and Silicon Valley Bridge Bank transactions][FDIC].

| Waterfall at end of P4 | Recovery assumption | Proceeds or claims |
|---|---:|---:|
| Operating liquidity and securities | 98.5% | 1,220.0 |
| Core bank loans | 90% | 2,128.9 |
| Warehouse loans | 97% | 1,048.6 |
| Factoring receivables | 80% | 1,468.1 |
| Payments advances | 90% | 362.6 |
| Physical and other assets | 55% of PP&E and 50% of other assets | 178.8 |
| Standalone goodwill, software, acquired intangibles and franchise bid | 0 | 0.0 |
| **Total asset proceeds** |  | **6,407.0** |
| Deposits and other operating liabilities | Filed claims | (6,588.2) |
| Resolution and runoff costs | Estimate | (90.0) |
| Parent and trust debt | Face amount | (121.0) |
| Preferred | Liquidation preference | (45.0) |
| **Unfloored common residual** |  | **(437.3)** |
| **Common recovery** |  | **0.0** |

### Segment expense and terminal schedules

The expense entries below are in **Banking / Factoring / Payments / Intelligence / Corporate** order. P2 benefits from higher invoices against a partly fixed cost base. In P3–4 staffing, control and development costs adjust more slowly than credit and freight. P5–6 restores throughput and releases part of the reserve buildup. In P7–10, A incurs more partner servicing and platform cost, B spends mostly to retain and cross-sell its installed base, and C carries lower absolute software and corporate costs. These are operating cost paths. The credit provision is presented separately above.

| P | A expense by segment | B expense by segment | C expense by segment |
|---:|---|---|---|
| 1 | 115.5 / 75.6 / 79.4 / 24.4 / 106.8 | 115.5 / 75.6 / 79.4 / 24.4 / 106.8 | 115.5 / 75.6 / 79.4 / 24.4 / 106.8 |
| 2 | 118.3 / 79.5 / 86.5 / 27.3 / 110.5 | 117.9 / 78.8 / 84.3 / 25.2 / 109.7 | 116.9 / 76.4 / 77.7 / 22.6 / 106.8 |
| 3 | 121.3 / 80.4 / 91.6 / 30.5 / 113.1 | 120.6 / 79.2 / 87.1 / 26.4 / 111.5 | 118.4 / 74.6 / 73.9 / 21.1 / 105.7 |
| 4 | 124.4 / 80.7 / 96.3 / 33.7 / 115.7 | 123.3 / 78.9 / 89.4 / 27.5 / 113.3 | 119.8 / 72.4 / 69.9 / 19.5 / 104.5 |
| 5 | 127.4 / 89.1 / 109.5 / 36.7 / 118.4 | 125.9 / 86.7 / 98.5 / 28.4 / 115.1 | 121.1 / 77.5 / 70.1 / 17.7 / 103.2 |
| 6 | 130.4 / 94.7 / 121.8 / 42.1 / 122.5 | 128.4 / 91.3 / 105.9 / 29.8 / 118.7 | 123.1 / 80.2 / 71.3 / 16.8 / 104.2 |
| 7 | 133.6 / 98.8 / 133.6 / 47.7 / 126.6 | 131.0 / 94.6 / 112.5 / 31.6 / 122.3 | 125.3 / 81.7 / 71.9 / 16.2 / 105.2 |
| 8 | 136.9 / 102.9 / 146.3 / 53.6 / 130.8 | 133.6 / 97.9 / 119.5 / 33.5 / 126.0 | 127.5 / 83.2 / 72.6 / 15.8 / 106.2 |
| 9 | 140.6 / 108.0 / 156.2 / 59.0 / 135.7 | 137.6 / 102.8 / 125.0 / 35.3 / 130.7 | 131.2 / 86.0 / 74.8 / 16.0 / 110.0 |
| 10 | 143.3 / 111.2 / 162.9 / 62.6 / 138.9 | 140.6 / 105.8 / 128.7 / 36.6 / 133.7 | 133.8 / 87.8 / 76.3 / 16.3 / 112.4 |

Terminal revenue grows at 3.25% with P10 operating margins. NOPAT is after tax and before discretionary parent interest and preferred dividends, with deposit expense and credit costs included in operating profit. Net investment is `g / R × NOPAT`. Terminal owner cash deducts that investment from common income and adds `L × net investment`. The terminal requirement is higher than the P10 modeled investment of $42.2m, $33.6m and $21.0m in A, B and C. That step-up replaces the explicit-period benefits of existing infrastructure and deposit capacity with the specified mature return on new capital. It lowers the terminal cash conversion in all three cases.

| ID | Terminal revenue | Operating profit | NOPAT | Common income | Net investment | New borrowing | Owner cash | Terminal value at P10 | PV of interim | PV of terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1,085.7 | 412.3 | 309.2 | 299.1 | 88.2 | 9.2 | 220.1 | 3,543.7 | 786.4 | 1,435.2 |
| B | 875.4 | 280.5 | 210.4 | 200.7 | 72.3 | 7.5 | 135.9 | 2,188.2 | 615.3 | 886.2 |
| C | 608.3 | 142.1 | 106.6 | 97.8 | 36.6 | 3.8 | 65.0 | 1,046.1 | 441.0 | 423.7 |

## 2. Material assumptions and ranges

Every forecast input below is a judgment or a judgment calibrated to filed data. The ranges are economically distinct bounds used for one-at-a-time reruns. A shared input moves all affected cases together. N1–N5 identify the five largest weighted-value effects. The scripts preserve the exact decimal inputs and outputs.

| Driver and scope | Final model input | Evidence and range tested |
|---|---|---|
| **Bank loan yields and balances, A–C** | Warehouse yield 5.12% after rebates classified against loan yields. Other bank yields 6.35–6.80% across the cycle, steady at 6.55%. P10 core loans $2.78bn / $2.74bn / $2.62bn and warehouse loans $1.37bn / $1.31bn / $1.19bn. | September balances were $2.365bn and $1.081bn, with Q3 banking loan income roughly $52.6m. Test mature core yields from 6.00% to 6.90%, covering weaker secured repricing and stronger commercial mix. [Q3 Form 10-Q, loan and yield tables][Q3] |
| **Operating funding and liquidity, A–C** | Forecast warehouse servicing balances, ordinary noninterest demand and payment float separately. Pay 1.80–2.00% base on interest-bearing funds plus a wholesale tier premium. Charge excess warehouse rebates on servicing balances above linked loans. Use a liquid reserve linked to gross loans, warehouse surplus and float. | Q3 interest-bearing deposits cost 1.73% after removing excess warehouse rebates, and warehouse excess rebates alone were $15.7m. Mature funding sensitivity is −20 to +30 bp on base rates, consistent with cheaper ordinary balances or greater replacement at wholesale rates. [Q3 Form 10-Q, September deposit mix, pp. 59–61 and 102–105][Q3] |
| **Factoring fee, A–C, N1** | P1 1.27% of face. P10 **1.240% / 1.195% / 1.135%** plus $0.83 per invoice of ancillary revenue. | Q3 actual was 1.26%, Q2 1.29%. Test mature rates −9.5 to +8.5 bp around each path. The low end reflects large-client negotiation and the high end retention of more bundled economics. [Q2 and Q3 shareholder letters, Factoring tables][L2] [Q3][L3] |
| **Factoring volume and duration, A–C, N2** | P1 8.55m invoices × $2,160. P10 **15.25m / 13.85m / 10.20m** invoices × $2,460, yielding **$37.52bn / $34.07bn / $25.09bn** of annual purchases. Effective funded duration is 36 days, calibrated to the relationship between Q3 purchases and closing balances. | The P10 count range is A 13.42–16.93m, B 12.19–15.37m, C 8.98–11.32m. It captures credible competition and distribution outcomes for the financed book. The SFNet survey’s 86.1% average advance rate and 44 days outstanding imply about 38 advance-weighted days (D). [Triumph, Q3 Factoring metrics][L3] [SFNet, H1 2026, portfolio composition and terms][SFNet] |
| **Payments price, A–C, N3** | P1 paid fee $1.31 and audit-only $0.47. After evidence review P10 paid fees are **$2.74 / $2.21 / $1.34** and audit-only fees **$0.62 / $0.56 / $0.41**. Multiply the original mature prices by 0.93 and phase the adjustment in. QuickPay, float and LoadPay are separate. | Test 0.78–1.17 times the original mature fee schedules, equivalent to A paid fees of $2.30–$3.45, B $1.86–$2.78, and C $1.12–$1.68. These bounds reflect basic payment competition through to paid multi-product workflows. [Triumph, Q3 letter, definitions and Payments pricing][L3] [Cass, fee and invoice metrics][CassDeck] [Corpay, FY 2025 pricing per transaction][Corpay] |
| **Payments volumes and adoption, A–C** | P1 42m paid and 12m audit-only invoices. P10 paid/audit-only volumes are **64m/27m**, **51.5m/23m**, and **30m/17m**. At illustrative paid invoice faces of about $1,800/$1,750/$1,750, P10 routing is approximately $115bn/$90bn/$53bn, consistent with research. QuickPay finance books end at $650m/$565m/$425m. Float ends at $940m/$790m/$570m. Active wallet equivalents grow from 7,900 to 48,000/28,400/11,600, at $665 rising to $805 annually. | September actual was 9.467m paid invoices, roughly $570m average float, $403m Payments receivables, and 4,788 active wallet accounts at $669 annualized revenue per active account. Test mature paid volume at 0.84–1.13 times base, spanning migration versus additional broker conversions. [Triumph, Q3 shareholder letter, Payments and LoadPay][L3] [Q3 Form 10-Q, Payments balance][Q3] |
| **Intelligence and external adoption, A–C** | P1 340 equivalent paid subscriptions at $39,000 plus $1m partner data. P10 equivalents **1,490 / 955 / 420**, at about **$44,600 / $41,100 / $34,200**, with partner/API revenue **$35m / $7m / $1.2m**. | Equivalent contracts express revenue at a blended price. Actual customer counts and contract ACVs are undisclosed. The investor presentation’s earlier tiered ACV was $43,000 and Q3 2026 revenue was $2.4m. Test A external revenue at 0.55–1.60 times base, reflecting one limited channel versus multiple paying distributors. [Triumph, Q3 2025 investor deck, p. 6][Deck] [Q3 2026 Intelligence][L3] [Transfix agreement][Transfix] |
| **Direct and fixed noninterest expense, A–C** | Banking fixed costs $88m in P1 plus 0.55% of bank loans and D&A. Factoring starts at $36m fixed plus $4.15 per invoice before assigned D&A and credit. P10 unit costs are $3.73/$3.91/$4.36. Payments pays $0.44 per paid-equivalent invoice before support, implementation, wallet and partner costs. P10 variable payment expense tied to segment revenue is 16.5%/13.0%/7.9%, in addition to per-item and fixed costs. Intelligence incurs 32% variable cost plus platform overhead and D&A. | Q3 2026 expenses annualized to roughly $121m Banking, $77m Factoring, $73m Payments and $20m Intelligence. Triumph reported direct Factoring invoice service cost down 20.1% YoY in Q3. Absolute servicing costs and external data royalties are unpublished, so the split into variable and fixed cost is calibrated to filed segment expenses. [Triumph, Q3 Form 10-Q, Note 17][Q3] [Q3 shareholder letter, Factoring and Intelligence][L3] |
| **Corporate expense, A–C, N4** | Cash-like fixed corporate cost **$101m P1** and **$128m / $124m / $105m P10**, before allocated D&A. Total P10 corporate Opex is $138.9m/$133.7m/$112.4m. | Test −$15m to +$28m at maturity, phased after P1. The lower endpoint allows material shared-service savings. The upper captures compensation and technology costs absorbing a large part of the targeted efficiency. [Triumph Q2 and Q3 expense commentaries][L2] [Q3][L3] [Cass Q3 2026 Item 2 expenses][CassQ] |
| **Credit losses and ACL, A–C, N5** | P1 normal net losses **23/40/16 bp** of Banking/Factoring/QuickPay average balances, rising to **60/98/40 bp** in P4. Late steady late-period rates are **26/53/20 bp**. ACL is 0.72% of gross loans in P1, 1.20% in P4, and 0.78% at maturity. | Test 0.74–1.55 times modeled charge-offs, with the reserve path unchanged. Mature Factoring bounds are roughly 39–82 bp. The range spans recent benign performance and a repeat of materially higher secured-credit losses. [Triumph Q3 2026 Form 10-Q, asset quality and credit][Q3] [FY 2024 Form 10-K, historical Factoring charge-off rate][K24] [U.S. Bancorp, FY 2025, net charge-offs by category][USB] |
| **Capex, D&A and working capital, A–C** | P1 capex $34.9m, including about $19m software. Mature capex **$55.5m / $48.0m / $34.0m**, with software $35.5m/$29.0m/$17.8m. Physical/IT depreciation follows the installed asset balances and spending. Acquired-intangible amortization runs down over the forecast. Other net operating assets start with $120m of structural assets net of related liabilities plus transactional working capital, at 4.6% of revenue in P1 and 3.9%/4.1%/4.0% in P10. The model includes no future acquisition consideration. | LTM physical and software capex were $16.75m and $19.47m, and D&A $35.90m. Test mature software investment at 0.85–1.30 times central inputs and working capital at 0.88–1.18 times transactional ratios. Strategic assets, operating leases and timing balances remain inside the balance sheet. [FY 2025 Form 10-K, cash flow statements and intangible assets][K25] [Q3 2026 Form 10-Q, cash flow statements][Q3] |
| **Required capital and debt, A–C** | Marginal funded financial capital uses 10.5% of incremental modeled risk exposure before `L` gross-up. Add $30m of stress retention in P3–4 and $15m in P5. The resulting consolidated CET1 proxy bottoms at 9.31% after the valuation date. Parent coupons range from 6.0% to 7.0% on opening debt and include continued refinancing. | Filed CET1 was 9.09%, with a larger cushion at TBK. Bank asset collateral and risk weights constrain growth. Test 8.5–13.2% marginal capital and −75 to +125 bp parent rate shifts, consistent with covenant-safe funding at lower spreads or materially more expensive subordinated refinancing. [Triumph, Q3 Form 10-Q, Note 11 and Other Borrowings][Q3] [2031 subordinated notes prospectus, Description of Notes][Debt] |
| **Cash taxes, A–C** | 25% normalized combined tax, less federal NOL benefits at 21%, using roughly $30.1m of estimated surviving specified December 2026 pools subject to the disclosed §382 caps. No additional state NOL benefit modeled. Test 23–27%. | FY 2023–25 effective tax was 22.2%, 21.4% and 23.1% (D), and nine-month 2026 was 26.7% (D). Cash taxes were $14.141m, $0.001m and a $0.046m refund in FY 2023–25, and $4.577m in nine-month 2026. The 2025 filing disclosed $50.288m federal NOLs. I model the pools whose annual limits were identified, after an estimated year of use. The exact December balances are unknown. [Triumph, FY 2025 Form 10-K, statements and Note 12 Income Taxes][K25] [September 2026 Form 10-Q, statements][Q3] [IRS, Publication 542, corporate tax rate][IRS] |
| **Long-run growth and return, A–C** | `g = 3.25%`, tested at 2.50–3.80%. `R = 11.40%` in A, tested from `r` to 13.70%. B and C earn `r = 9.46%` on new capital. | DOT’s truck tonnage forecast and the Fed’s longer-run 2% inflation and 2.2% real GDP medians support moderate nominal growth. ACI’s FY 2025 operating ROIC proxy was 11.41% (D), from $329.914m EBIT taxed at the filed effective rate over average debt plus equity less corporate cash. A is the only case with sustained partner adoption and a workflow/data benefit large enough to support an above-cost terminal return. ACI’s software mix limits the comparison. [DOT, 2026 National Freight Strategic Plan, truck tonnage table][DOT] [Federal Reserve, December 9, 2026 SEP, table 1][Fed] [ACI Worldwide, FY 2025 Form 10-K, Item 8 and segment results][ACI] |
| **Resolution, D** | Asset proceeds and priority waterfall as scheduled above. Default timing P4, $90m runoff costs and no franchise bid accrued to common. | No live auction terms or reorganization plan were available. The case tests recovery after severe correlated credit and funding stress. [Triumph, Q3 Form 10-Q, liquidity, contingencies and loan fair values][Q3] [FDIC, 2023 receivership transactions][FDIC] |

## 3. Research on the five key assumptions

I recorded the evidence that would move each candidate in either direction before the targeted search. The initial screening and final reruns selected the same five assumptions. The final reruns hold the revised values of all other inputs constant. In order of weighted-value span, the priorities are **factoring fee, factoring volume, payment price, corporate cost, and credit losses**.

**N1 — Factoring fee.** The provider eCapital illustrates a 3% freight fee and explains how advance rate, risk and other charges change its economic meaning. The Gateway transportation agreement itemizes the factoring, setup, termination and buyout fees while leaving the rate to a signed schedule. A filed U.S. receivables contract discloses a 0.20% invoice charge plus a 0.0388% daily usage charge, with repurchase obligations. It gives a transaction-based check that rates near Triumph’s can be competitive over a short collection period, but serves a different receivables pool. Larger mandated volumes and buyer-funded programs support the lower endpoint. Full service, difficult obligors and credit protection support the upper endpoint. The independent sources do not establish settled prices for large TFIN carrier cohorts, so I kept the three mature fee paths anchored to Triumph’s realized 1.26–1.29% recent experience and allowed bargaining erosion in each. [eCapital, *Freight Factoring Rates & Costs Explained*, cost components][eCapital] [Gateway, transportation non-recourse factoring agreement, §3][Gateway] [SEC, LS Receivables Financing Agreement, filed payment terms][LS] [Triumph, Q2 and Q3 2026 shareholder letters][L2] [Q3][L3].

**N2 — Funded invoice volume.** SFNet’s first-half 2026 long-term large respondents increased total factoring volume 26.3%, while reported U.S. client counts across all respondents rose just 0.9%. Transportation accounted for 15.9% of large-factor volume and 33.4% of small-factor volume. Those figures measure respondents across industries, so they provide neither a national freight denominator nor a same-account growth rate. OTR disclosed on December 15 that its factored invoice volume had reached 3.5 times its 2020 level, partly alongside acquisitions and a broader offering. That demonstrates competitor growth potential and competitive pressure. Triumph’s Q2 disclosure shows why count matters separately from face value. Small-carrier invoices were down 2.49% even as its small-carrier client count rose, and larger carriers supplied 75% of invoice volume. The Supreme Court’s *Montgomery* opinion preserves the negligent-selection claim against federal preemption under the safety exception. It strengthens the commercial incentive to verify carriers and may favor more established carriers. The evidence supports both better verified-network conversion and harder competition for funded accounts. I kept the central volumes, with C retaining much less funded growth than A and B. [SFNet, H1 2026 survey, Volume and Client Composition][SFNet] [OTR Solutions, December 15, 2026 TJC transaction announcement][OTR] [Triumph, Q2 2026 shareholder letter, *Carrier Health and the Effects of Size*][L2] [U.S. Supreme Court, *Montgomery v. Caribe Transport II*, opinion pp. 4–8][Montgomery].

**N3 — Payment price.** Cass’s March 2026 investor materials show about $106m trailing fees and 51m annual invoices, approximately $2.08 per invoice (D) for a mixed freight and facilities, processing and finance offering. Corpay’s Vehicle Payments reported $2.43 of net revenue per transaction in FY 2025 versus $2.45 in FY 2024. Its broader payment mix also shows how volume growth can coincide with yield dilution. These are useful ceilings on expecting continuing transaction repricing without greater service attachment. Triumph’s Q3 commercial repricing and Transfix’s external distribution product support a premium where the buyer pays for extra services. That evidence points to less fee extraction in the central paths than my first pass. I lowered mature paid and audit prices by **7% relative to the initial schedules**, preserving the difference among A, B and C and leaving the evidenced P1 price unchanged. [Cass, March 2026 investor presentation, p. 5][CassDeck] [Corpay, FY 2025 Form 10-K, revenues per KPI, p. 40][Corpay] [Triumph, Q3 2026 Payments commentary][L3] [Triumph, Transfix agreement][Transfix].

**N4 — Corporate cost.** C.H. Robinson’s proxy documents improved operating income and lower cost to serve amid lower adjusted gross profit, supporting real productivity gains. Cass illustrates the other side. Nine-month 2026 FTEs were down 7.8%, but equipment expense increased $0.8m and other operating expense increased $2.3m, including higher development and technology costs. Triumph’s Q2 letter had already moved its projected cost exit rate from $96.5m to $98m, with a further $3m per quarter of potential above-target incentive accrual. I kept the central corporate path. It takes some near-term shared-service savings, leaves room for incentives and systems, and supports greater absolute spending in A than C. The new evidence does not isolate how much of Triumph’s cost savings accrue in Corporate rather than the segments. The Q4 bridge adopts the later $100m core expense guide. [C.H. Robinson, 2026 DEF 14A, 2025 operating-performance discussion][CHR] [Cass, September 2026 Form 10-Q, Item 2 Operating Expense][CassQ] [Triumph, Q2 and Q3 2026 shareholder letters, Expense Forecast][L2] [Q3][L3].

**N5 — Credit loss.** Triumph reported factoring charge-offs of 0.32%, 0.97% and 0.60% in 2022–24. The 2023 over-formula advance contributed about 32 bp. U.S. Bancorp’s FY 2025 commercial net charge-offs were 0.38% and its commercial mortgage net charge-offs 0.40%, with different portfolio mix and bank size. SFNet’s 0.11% write-offs as a share of half-year purchased volume use a flow denominator. At roughly ten turns this corresponds to approximately 1.1% of average funded balances before comparability adjustments. Short-duration verified receivables and recent benign realization support the lower end, while collateral disputes, concentration and the 2023–24 experience support higher normalized losses. I raised the late Factoring charge-off assumption **from 47 to 53 bp**, retained the other segment curves and kept the joint range. This changes the cash model through actual expected loss, independent of the mechanical addition and release of reserves. [Triumph, FY 2024 Form 10-K, Factoring charge-off table and footnote][K24] [U.S. Bancorp, FY 2025 Annual Report, table 17][USB] [SFNet, H1 2026 write-offs and asset duration][SFNet] [Triumph, September 2026 Form 10-Q, Asset Quality][Q3].

The initial operating case produced **$64.49** weighted. After the expense and opening-cash reconciliation, pricing and credit updates, and rounding the A benchmark return to 11.40%, the rerun produces **$62.55**. The cause and probability of each outcome remain as set in research. Each forecast size is within 25% of its corresponding research size.

## 4. Final tables

### Persistence

Triumph’s historical operating ROIC proxy, using after-tax pretax earnings before parent debt interest over average equity plus parent debt, was **10.58% in FY 2022**, **4.84% in FY 2023**, **2.30% in FY 2024** and **2.96% in FY 2025** (D). The historical series includes reported one-offs. It is comparable in financing classification to the model. The stronger A terminal return depends on a repeatable fee and data business of materially larger scale than Triumph’s historical base. [Triumph, FY 2023, FY 2024 and FY 2025 Forms 10-K, income, equity and parent debt disclosures][K23] [K24] [K25].

| ID | Last period and operating margin | What the margin rests on | Moat beyond it, from research | Return on new capital `R` | Benchmark and share of NOPAT reinvested |
|---|---|---|---|---:|---|
| A | P10, **37.97%** | Paid third-party distribution, 45.0% pretax Payments margin, reuse of verified records, and lower invoice servicing cost, after partner shares and normalized credit. | Embedded broker/factor workflows and linked, verified settlement history. Recurring unaffiliated use in A supports persistence beyond P10. | **11.40%** | ACI FY 2025 operating ROIC proxy **11.41%**. At `g = 3.25%`, reinvest **28.51%** of NOPAT. [ACI FY 2025 Form 10-K, Items 7–8][ACI] |
| B | P10, **32.05%** | Installed-base repricing and settlement efficiency, with continued support, sales, capital and compliance costs. | No modeled excess return beyond P10. Renewal competition limits the long-run premium despite the installed workflow benefit during the forecast. | **9.46%** | Reinvest **34.36%** of NOPAT. |
| C | P10, **23.37%** | Profitable conventional lending and factoring, payments at competitive pricing, and lower product and corporate costs. | None. | **9.46%** | Reinvest **34.36%** of NOPAT. |

### Evidence

Values at the ends are probability-weighted dollars per common share, with each input changed on its own from the final central model.

| ID | Assumption and outcomes | Figure and range | Weighted value at low / high input | What would raise or lower it | Evidence | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | Factoring fee, A–C | P10 1.240% / 1.195% / 1.135%. Shift −9.5 to +8.5 bp | **$56.07 / $68.36** | Higher realized prices at similar advance, term and credit coverage would raise it. Larger low-fee customers or broker-funded advances would lower it. | [eCapital terms][eCapital] [Gateway contract][Gateway] [Filed LS contract][LS] | **Kept.** Actual Triumph pricing is the closest match. Posted and example rates have materially different terms. |
| N2 | Funded invoice count, A–C | P10 15.25m / 13.85m / 10.20m. Test 0.88–1.11 times each | **$56.73 / $67.89** | Funded client wins and sustained repeat invoices would raise it. Attrition of small carriers and rival distribution would lower it. | [SFNet H1 survey][SFNet] [OTR expansion][OTR] [Triumph carrier cohorts][L2] | **Kept.** The evidence supports expansion and confirms active competitors. It does not establish a durable shift in Triumph’s funded share. |
| N3 | Payment and audit prices, A–C | Original P10 paid fees $2.95 / $2.38 / $1.44. Test 0.78–1.17 times original mature fees | **$58.83 / $68.50** | Renewals with demonstrably paid extra services would raise it. Flat realized fees or shifts toward lower-yield large accounts would lower it. | [Cass fee and volume metrics][CassDeck] [Corpay Vehicle Payments and spend yield][Corpay] [Triumph billing metrics][L3] | **Lowered to 0.93 times original prices.** The resulting P10 paid fees are **$2.74 / $2.21 / $1.34**. Related high-scale businesses show less late repricing. |
| N4 | Corporate cost, A–C | P10 fixed cash-like costs $128m / $124m / $105m. Test −$15m to +$28m | **$65.82 / $56.45** | Higher recurring tech, compliance and incentive costs would raise it. Realized shared-service and vendor savings would lower it. | [Triumph Q2 expense commentary][L2] [Cass Q3 expense detail][CassQ] [C.H. Robinson 2026 proxy][CHR] | **Kept.** Headcount improvement, recurring technology spending and incentives can coexist. Q4 separately uses the latest $100m core guide. |
| N5 | Charge-offs, A–C | Mature Banking / Factoring / QuickPay 26/53/20 bp. Test 0.74–1.55 times paths | **$64.78 / $57.84** | More realized losses after recoveries on comparable exposures would raise it. Low through-cycle losses on verified, secured receivables would lower it. | [Triumph 2022–24 factor losses][K24] [U.S. Bancorp losses by category][USB] [SFNet write-offs and duration][SFNet] | **Raised late Factoring losses from 47 to 53 bp.** Older loss experience and independent data indicate that the latest low losses are a weak guide to maturity. |

### Sensitivities

The rate tests use **8.46%** and **10.46%**. In B and C the terminal return on new capital equals the tested discount rate. A retains its benchmark return. The no-new-borrowing test refinances the existing debt without adding principal. The ratio test holds P7 group operating margin, capex/revenue, D&A/revenue and the transactional working-capital balance/revenue ratio through the fade. D remains below zero before flooring in each test.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | $112.06 | $77.55 | $89.18 | $87.71 |
| B | $72.06 | $54.38 | $59.88 | $61.14 |
| C | $40.62 | $31.96 | $34.71 | $36.37 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Partner Network | 0.25 | $91.97 |
| B | Embedded Workflow | 0.55 | $62.16 |
| C | Broker Control | 0.15 | $35.80 |
| D | Capital Restructuring | 0.05 | $0.00 |
|  | **Probability-weighted value** | **1.00** | **$62.55** |

[Treasury]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612
[ERP]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
[Q3]: https://www.sec.gov/Archives/edgar/data/1539638/000153963826000037/tbk-20260930.htm
[K25]: https://ir.triumph.io/sec-filings/all-sec-filings/content/0001539638-26-000007/tfin-20251231.htm
[K24]: https://www.sec.gov/Archives/edgar/data/1539638/000162828025004879/tfin-20241231.htm
[K23]: https://www.sec.gov/Archives/edgar/data/1539638/000162828024004458/tfin-20231231.htm
[K22]: https://ir.triumph.io/sec-filings/all-sec-filings/content/0001628280-23-003699/tfin-20221231.htm
[L3]: https://www.sec.gov/Archives/edgar/data/1539638/000153963826000036/tfin-shareholderletterx3q26.htm
[L2]: https://www.sec.gov/Archives/edgar/data/1539638/000153963826000028/tfin-shareholderletterx2q26.htm
[Pref]: https://www.sec.gov/Archives/edgar/data/1539638/000153963826000040/tfin-20261130.htm
[Debt]: https://ir.triumph.io/sec-filings/all-sec-filings/content/0001193125-21-361299/d449107d424b3.htm
[QSS]: https://fred.stlouisfed.org/data/REV484TMSA
[Transfix]: https://triumph.io/blog/triumph/triumph-expands-intelligence-as-a-platform-with-transfix-as-inaugural-partner/
[Truckstop]: https://truckstop.com/press-releases/truckstop-financial-milestone-2026/
[CassDeck]: https://www.sec.gov/Archives/edgar/data/708781/000070878126000020/investorpresentation2026.htm
[CassQ]: https://www.sec.gov/Archives/edgar/data/708781/000070878126000038/cass-20260930.htm
[Deck]: https://d1io3yog0oux5.cloudfront.net/_4662adfc23e8fe15ec3210a8af8171c5/tfin/db/3734/35175/presentation/TFIN-Investor_Presentation-3Q25-Final.pdf
[FDIC]: https://www.fdic.gov/about/financial-reports/reports/2023annualreport/2023-arfinal.pdf#page=83
[SFNet]: https://www.sfnet.com/home/industry-data-publications/the-secured-lender/magazine/tsl-article-detail/factoring-finds-its-footing--volume--confidence-and-working-capital-demand-rise-in-h1-2026
[Corpay]: https://www.sec.gov/Archives/edgar/data/1175454/000117545426000025/cpay_10-kx12312025final.pdf#page=40
[OTR]: https://otrsolutions.com/blog/tjc-acquires-majority-stake-in-otr-solutions-from-summit-partners
[Montgomery]: https://www.supremecourt.gov/opinions/25pdf/24-1238_1b7d.pdf
[USB]: https://www.sec.gov/Archives/edgar/data/36104/000003610426000014/a2025annualreport.pdf#page=42
[eCapital]: https://ecapital.com/blog/cost-per-dollar-the-real-cost-of-factoring/
[Gateway]: https://gatewaycfs.com/downloads/factoring-agreement-transportation-nonrecourse.pdf#page=1
[LS]: https://www.sec.gov/Archives/edgar/data/1178697/000149315226016659/R25.htm
[CHR]: https://www.sec.gov/Archives/edgar/data/1043277/000104327726000011/chrw-20260323.htm
[DOT]: https://www.transportation.gov/sites/dot.gov/files/2026NationalFreightStrategicPlan_FINAL_508.pdf#page=12
[Fed]: https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm
[ACI]: https://www.sec.gov/Archives/edgar/data/935036/000093503626000011/aciw-20251231.htm
[IRS]: https://www.irs.gov/publications/p542