`r = 9.26% = 4.85% nominal 10-year Treasury (November 25, 2026, [Treasury daily par-yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) + 4.41% implied U.S. ERP (November 1, 2026, trailing 12 months, adjusted payout, [Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date November 26, 2026; 669.504 million CTVA shares; net excess assets $(44.6) million; L = 7.6501%; all schedules USD millions except per-share values.`

# CTVA — Model

The outcome-weighted model value is **$13.38 per share**. No stock price, analyst target, consensus estimate or reverse DCF was used.

## Evidence and calculation convention

- **S:** sourced.
- **D:** derived from sourced amounts.
- **J:** modeling judgment.
- Forecast schedule values are D from J assumptions.
- All sources were retrieved November 26, 2026.
- The auditable calculation is in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261127T021720Z-cda6/workings/03-model-dcf.ps1>). It uses `[decimal]` arithmetic, verifies that repeated multiplication of 1.10 twice equals 1.21, builds discount factors by repeated division, and prints every schedule and sensitivity.

### Primary sources

- **M1 — U.S. Treasury, “Daily Treasury Par Yield Curve Rates”:** table heading and November 25, 2026 row, 10-year column; methodology paragraphs below the table. [Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)
- **M2 — Aswath Damodaran, “Equity Risk Premiums”:** November 1, 2026 implied ERP, trailing 12 months with adjusted payout. [NYU](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)
- **M3 — SEC/Corteva, “New Corteva Unaudited Pro Forma Combined Financial Statements as of September 30, 2026”:** balance sheet, page 3; nine-month operations, pages 6–7; Notes 1–6. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm)
- **M4 — SEC/Corteva, “Corteva Reports Third-Quarter 2026 Results; Updates FY 2026 Outlook”:** pages 1–3, nine-month regional revenue, price and volume, Brazil conditions and revised EBITDA guidance. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm)
- **M5 — Corteva, “Q3 2026 Earnings Call, Corrected Transcript,” November 12, 2026:** pages 4 and 15 for cash, capex and working capital; pages 17–18 for approximately $2 billion fourth-quarter revenue and price pressure. [Company transcript](https://investors.corteva.com/static-files/bcc3844c-597f-40a0-836f-b915a3b1dbd3)
- **M6 — SEC/Corteva, “New Corteva Combined Financial Statements, 2023–2025”:** operations and cash flows, pages 5 and 8; Note 7, pages 22–24, for statutory, effective and cash taxes and tax attributes. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000028/newcorteva-fy23xfy25carvex.htm)
- **M7 — SEC/Corteva, “New Corteva Unaudited Interim Combined Financial Statements”:** cash flow, page 6; Note 5 for restructuring; Notes 11–12 for debt, litigation, environmental claims and indemnification. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm)
- **M8 — SEC/Corteva, September 30, 2026 Form 10-Q:** cover and Note 7 for issued and excluded potential shares; Notes 11–12 for debt and claims. [SEC filing](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000035/ctva-20260930.htm)
- **M9 — Corteva, “2026 Investor Day”:** slides 21–25 for research capabilities and launch history; slides 54–61 for standalone strategy, productivity and management’s financial framework. [Company presentation](https://investors.corteva.com/static-files/08b09a88-af5b-4c5e-9c0a-0b77dd6f45d1)
- **M10 — Aswath Damodaran, “Margin/ROIC by Sector (US)”:** January 2026 date and Chemical (Specialty) row: 10.76% after-tax operating margin and 11.89% return on capital. [NYU](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html)
- **M11 — SEC/Corteva Form 8-K and U.S. District Court, *State of Indiana et al. v. EIDP, Corteva and Vylor*:** Item 8.01 and Document 106, pages 2–11, for separation-related litigation and stayed restraints. [SEC filing](https://www.sec.gov/Archives/edgar/data/30554/000119312526419637/d405395d8k.htm), [court order](https://www.govinfo.gov/content/pkg/USCOURTS-insd-1_26-cv-02122/pdf/USCOURTS-insd-1_26-cv-02122-2.pdf)

## Common model construction

### Period 1 and current cash

Periods end on November 26. P1 therefore ends November 26, 2027; P10 ends November 26, 2036.

The 2026 bridge starts with reported pro forma nine-month revenue of $5,357 million and management’s approximately $2 billion fourth-quarter indication. The modeled FY2026 regional base is:

| Region | 9M 2026, S | Q4 bridge, J | FY2026 bridge, D |
|---|---:|---:|---:|
| North America | 1,826 | 920 | 2,746 |
| EMEA | 1,438 | 220 | 1,658 |
| Latin America | 1,403 | 650 | 2,053 |
| Asia-Pacific | 690 | 210 | 900 |
| **Total** | **5,357** | **2,000** | **7,357** |

P1 is not simply FY2026 grown once. For each region:

`P1 = estimated FY2027 − 35/92 × (estimated Q4 2027 − Q4 2026)`

This combines the remaining 35 days of FY2026 with the first 330 days of the FY2027 run rate. [M4][M5]

September 30 pro forma cash was $1,798 million. Management expected approximately $1,500 million at year-end and identified lower North American prepayments, higher receivables, capex and dividends as fourth-quarter uses. The valuation-date estimate is therefore:

`$1,798 − ($298 × 57/92) = $1,613.4 million D`

This linear interpolation is a timing judgment; actual seasonal cash movement need not be linear. The remaining 35-day movement is captured in P1 working capital rather than separately changing equity value. [M3][M5]

### Excess assets and liability classification

| Item | Classification and treatment |
|---|---|
| Financial debt, $1,004m | Financing. Interest is charged on opening debt, existing debt is assumed refinanced, and marginal borrowing follows L. Principal is not separately deducted because debt is carried through the equity cash-flow model. |
| Operating leases | Operating. Lease economics remain in operating costs and operating assets/liabilities; no separate debt adjustment is made because standalone lease balances were not sufficiently disaggregated. |
| Pension/OPEB, $789m | Financing/debt-like. Deducted from excess assets; no marginal borrowing credit is assigned. |
| EIDP preferred NCI, $239m | Financing/senior equity. Its recurring approximately $10m annual income allocation is deducted in arriving at common income. Principal remains outstanding rather than being called. |
| Environmental accrual/indemnity | Nonoperating claim. Net $185m, equal to $548m less $363m, is deducted. |
| Current litigation accrual/indemnity | Nonoperating claim. Net $185m, equal to $261m less $76m, is deducted. |
| AP, deferred revenue and ordinary operating accruals | Operating; included in working capital or the operating balance sheet. |
| Remaining other noncurrent obligations | Retained in the operating balance sheet. Claims identified as environmental or separation-related are treated separately above. |

Minimum operating cash is $500 million J. No trapped-cash amount is disclosed; the model assumes the remaining cash is accessible. Thus:

`Excess assets = $1,613.4 cash + $1 marketable securities − $500 minimum cash − $789 pension − $185 net environmental − $185 net litigation = $(44.6)m D`

Debt share:

`L = $1,004 debt / ($1,004 debt + $11,881 common equity + $239 preferred NCI) = 7.6501% D`

[M3][M7]

### Common discount factors

| Period | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Discount factor at 9.26% | 0.9152 | 0.8377 | 0.7667 | 0.7017 | 0.6422 | 0.5878 | 0.5380 | 0.4924 | 0.4507 | 0.4125 |

## A — Innovation compounds

### Revenue and income schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| North America revenue | 2,817.9 | 2,930.6 | 3,062.5 | 3,200.3 | 3,328.3 | 3,454.8 | 3,575.7 | 3,693.7 | 3,808.2 | 3,922.4 |
| EMEA revenue | 1,721.0 | 1,798.4 | 1,888.3 | 1,982.8 | 2,072.0 | 2,154.9 | 2,232.4 | 2,308.3 | 2,382.2 | 2,453.7 |
| Latin America revenue | 2,197.5 | 2,351.3 | 2,492.4 | 2,617.0 | 2,734.7 | 2,844.1 | 2,946.5 | 3,046.7 | 3,144.2 | 3,238.5 |
| Asia-Pacific revenue | 941.0 | 988.1 | 1,042.4 | 1,094.5 | 1,143.8 | 1,189.5 | 1,232.3 | 1,274.2 | 1,315.0 | 1,354.5 |
| **Total revenue** | **7,677.3** | **8,068.3** | **8,485.6** | **8,894.5** | **9,278.8** | **9,643.3** | **9,987.0** | **10,323.0** | **10,649.6** | **10,969.1** |
| Gross margin | 39.50% | 40.30% | 41.10% | 41.80% | 42.20% | 42.60% | 42.80% | 43.00% | 43.00% | 43.00% |
| R&D | 522.1 | 556.7 | 594.0 | 622.6 | 649.5 | 675.0 | 699.1 | 722.6 | 745.5 | 767.8 |
| SG&A | 1,451.0 | 1,508.8 | 1,569.8 | 1,627.7 | 1,688.7 | 1,745.4 | 1,797.7 | 1,858.1 | 1,916.9 | 1,974.4 |
| SBC, included in SG&A | 42.2 | 44.4 | 46.7 | 48.9 | 51.0 | 53.0 | 54.9 | 56.8 | 58.6 | 60.3 |
| Operating margin | 11.50% | 12.50% | 13.50% | 14.50% | 15.00% | 15.50% | 15.80% | 16.00% | 16.00% | 16.00% |
| EBIT | 882.9 | 1,008.5 | 1,145.6 | 1,289.7 | 1,391.8 | 1,494.7 | 1,577.9 | 1,651.7 | 1,703.9 | 1,755.1 |

Margin basis by period:

- P1’s 11.5% assumes Brazil begins clearing and new products offset the weak FY2026 exit rate, but the full cost program has not matured.
- P2’s 12.5% and P3’s 13.5% require successive differentiated-product cohorts and early manufacturing savings.
- P4’s 14.5% reflects broader mix benefits and manufacturing-network simplification.
- P5’s 15.0% and P6’s 15.5% assume productivity survives without impairing registrations, service or supply.
- P7’s 15.8% and P8’s 16.0% are the final scale-and-mix gains.
- P9 and P10 remain at 16.0%; competition, generics and continuing R&D prevent further expansion.

### Owner cash-flow schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Interest | 60.2 | 58.7 | 59.3 | 59.6 | 59.9 | 60.1 | 60.4 | 60.7 | 60.9 | 61.1 |
| Cash tax | 205.7 | 237.5 | 271.6 | 307.5 | 333.0 | 358.7 | 379.4 | 397.7 | 410.8 | 423.5 |
| Net income to common | 607.0 | 702.4 | 804.7 | 912.6 | 989.0 | 1,066.0 | 1,128.1 | 1,183.2 | 1,222.3 | 1,260.5 |
| D&A | 422.3 | 435.7 | 449.7 | 462.5 | 473.2 | 482.2 | 499.3 | 516.1 | 532.5 | 548.5 |
| Capex | 291.7 | 306.6 | 314.0 | 329.1 | 334.0 | 347.2 | 349.5 | 361.3 | 372.7 | 383.9 |
| Working-capital investment | (347.3) | 114.8 | 119.6 | 107.4 | 87.8 | 119.5 | 106.5 | 99.6 | 92.1 | 140.6 |
| Other reinvestment | 151.8 | 129.3 | 84.9 | 88.9 | 92.8 | 96.4 | 99.9 | 103.2 | 106.5 | 109.7 |
| Net borrowing | (24.9) | 8.8 | 5.3 | 4.8 | 3.2 | 6.2 | 4.3 | 3.7 | 3.0 | 6.6 |
| **Owner cash flow** | **908.1** | **596.1** | **741.3** | **854.5** | **950.7** | **991.3** | **1,075.9** | **1,138.9** | **1,186.4** | **1,181.3** |
| Present value | 831.2 | 499.4 | 568.3 | 599.6 | 610.6 | 582.7 | 578.8 | 560.8 | 534.7 | 487.2 |

### Operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Accounts receivable | 3,838.7 | 3,993.8 | 4,157.9 | 4,313.8 | 4,453.8 | 4,580.6 | 4,693.9 | 4,851.8 | 5,005.3 | 5,155.5 |
| Inventory | 2,533.5 | 2,622.2 | 2,715.4 | 2,801.8 | 2,876.4 | 2,941.2 | 2,996.1 | 3,096.9 | 3,194.9 | 3,290.7 |
| Accounts payable | 2,456.7 | 2,581.9 | 2,715.4 | 2,846.2 | 2,969.2 | 3,037.6 | 3,096.0 | 3,251.7 | 3,407.9 | 3,510.1 |
| Deferred revenue | 76.8 | 80.7 | 84.9 | 88.9 | 92.8 | 96.4 | 99.9 | 103.2 | 106.5 | 109.7 |
| Net operating working capital | 3,838.7 | 3,953.5 | 4,073.1 | 4,180.4 | 4,268.2 | 4,387.7 | 4,494.1 | 4,593.7 | 4,685.8 | 4,826.4 |
| Net PPE | 1,775.1 | 1,823.5 | 1,865.9 | 1,910.4 | 1,956.8 | 2,014.6 | 2,064.6 | 2,116.2 | 2,169.4 | 2,224.3 |
| Other intangibles | 878.2 | 781.4 | 688.0 | 599.1 | 506.3 | 409.9 | 310.0 | 206.8 | 100.3 | — |
| Financial debt | 979.1 | 987.9 | 993.1 | 997.9 | 1,001.1 | 1,007.3 | 1,011.6 | 1,015.3 | 1,018.2 | 1,024.8 |
| Common equity, balancing residual | 10,266.7 | 10,377.8 | 10,498.4 | 10,612.5 | 10,703.4 | 10,828.0 | 10,927.3 | 11,017.6 | 11,098.3 | 11,230.6 |
| Total assets | 17,897.2 | 18,217.8 | 18,557.6 | 18,886.3 | 19,177.5 | 19,447.1 | 19,675.4 | 19,990.0 | 20,292.8 | 20,595.6 |
| Balance check | — | — | — | — | — | — | — | — | — | — |

Terminal assumptions and value:

- `g = 3.00% J`
- `R = 11.89%`, supported by the January 2026 U.S. specialty-chemicals return on capital. [M10]
- Period-11 NOPAT reinvested: `g/R = 25.23%`.
- Period-11 NOPAT: $1,355.8m; net investment: $342.1m; owner cash flow: $983.8m.
- Terminal value: $15,714.9m.
- PV explicit periods: $5,853.3m; PV terminal: $6,481.9m; excess assets: $(44.6)m.
- Equity value: $12,290.5m; **$18.36 per share**, both floored and unfloored.

## B — Scale replacement

### Revenue and income schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| North America revenue | 2,770.0 | 2,825.4 | 2,896.0 | 2,968.4 | 3,042.6 | 3,118.7 | 3,196.6 | 3,276.6 | 3,358.5 | 3,442.4 |
| EMEA revenue | 1,689.5 | 1,731.7 | 1,783.7 | 1,828.3 | 1,874.0 | 1,920.8 | 1,968.8 | 2,018.1 | 2,068.5 | 2,120.2 |
| Latin America revenue | 2,089.1 | 2,172.7 | 2,237.9 | 2,293.8 | 2,351.2 | 2,409.9 | 2,470.2 | 2,531.9 | 2,595.2 | 2,660.1 |
| Asia-Pacific revenue | 924.6 | 952.3 | 980.9 | 1,005.4 | 1,030.6 | 1,056.3 | 1,082.7 | 1,109.8 | 1,137.6 | 1,166.0 |
| **Total revenue** | **7,473.2** | **7,682.1** | **7,898.4** | **8,095.9** | **8,298.3** | **8,505.8** | **8,718.4** | **8,936.4** | **9,159.8** | **9,388.8** |
| Gross margin | 38.80% | 39.20% | 39.50% | 39.50% | 39.60% | 39.50% | 39.50% | 39.50% | 39.50% | 39.50% |
| R&D | 500.7 | 514.7 | 521.3 | 526.2 | 539.4 | 552.9 | 566.7 | 580.9 | 595.4 | 610.3 |
| SG&A | 1,479.7 | 1,498.0 | 1,524.4 | 1,538.2 | 1,560.1 | 1,573.6 | 1,612.9 | 1,653.2 | 1,694.6 | 1,736.9 |
| SBC, included in SG&A | 41.1 | 42.3 | 43.4 | 44.5 | 45.6 | 46.8 | 48.0 | 49.1 | 50.4 | 51.6 |
| Operating margin | 10.00% | 10.80% | 11.50% | 12.00% | 12.30% | 12.50% | 12.50% | 12.50% | 12.50% | 12.50% |
| EBIT | 747.3 | 829.7 | 908.3 | 971.5 | 1,020.7 | 1,063.2 | 1,089.8 | 1,117.0 | 1,145.0 | 1,173.6 |

Margin basis by period:

- P1’s 10.0% is only a partial recovery from the implied weak FY2026 margin.
- P2’s 10.8% and P3’s 11.5% reflect Brazil normalization and early cost actions, while new products mostly replace mature-product attrition.
- P4’s 12.0%, P5’s 12.3% and P6’s 12.5% require manufacturing and overhead productivity to offset standalone costs, FTC effects and generic pricing.
- P7–P10 stay at 12.5%; scale protects viability, but the innovation capability does not produce increasing excess margins.

### Owner cash-flow schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Interest | 60.2 | 58.6 | 58.6 | 58.4 | 58.1 | 57.8 | 57.7 | 57.6 | 57.5 | 57.4 |
| Cash tax | 171.8 | 192.8 | 212.4 | 228.3 | 240.7 | 251.4 | 258.0 | 264.9 | 271.9 | 279.1 |
| Net income to common | 505.3 | 568.3 | 627.3 | 674.9 | 712.0 | 744.1 | 764.1 | 784.6 | 805.6 | 827.2 |
| D&A | 411.0 | 414.8 | 418.6 | 421.0 | 423.2 | 425.3 | 435.9 | 446.8 | 458.0 | 469.4 |
| Capex | 246.6 | 253.5 | 252.8 | 259.1 | 257.2 | 263.7 | 261.6 | 268.1 | 274.8 | 281.7 |
| Working-capital investment | (300.0) | 70.2 | 71.9 | 60.2 | 60.7 | 103.7 | 106.3 | 109.0 | 111.7 | 114.5 |
| Other reinvestment | 112.4 | 87.0 | 39.5 | 40.5 | 41.5 | 42.5 | 43.6 | 44.7 | 45.8 | 46.9 |
| Net borrowing | (26.9) | (0.3) | (4.2) | (4.7) | (4.9) | (1.2) | (1.9) | (1.9) | (2.0) | (2.0) |
| **Owner cash flow** | **830.4** | **572.0** | **677.6** | **731.4** | **770.8** | **758.3** | **786.6** | **807.7** | **829.3** | **851.5** |
| Present value | 760.0 | 479.2 | 519.5 | 513.2 | 495.1 | 445.7 | 423.2 | 397.7 | 373.8 | 351.2 |

### Operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Accounts receivable | 3,811.3 | 3,879.5 | 3,949.2 | 4,007.5 | 4,066.2 | 4,167.8 | 4,272.0 | 4,378.8 | 4,488.3 | 4,600.5 |
| Inventory | 2,540.9 | 2,596.6 | 2,653.9 | 2,704.0 | 2,755.0 | 2,806.9 | 2,877.1 | 2,949.0 | 3,022.7 | 3,098.3 |
| Accounts payable | 2,391.4 | 2,442.9 | 2,495.9 | 2,542.1 | 2,589.1 | 2,636.8 | 2,702.7 | 2,770.3 | 2,839.5 | 2,910.5 |
| Deferred revenue | 74.7 | 76.8 | 79.0 | 81.0 | 83.0 | 85.1 | 87.2 | 89.4 | 91.6 | 93.9 |
| Net operating working capital | 3,886.0 | 3,956.3 | 4,028.2 | 4,088.4 | 4,149.1 | 4,252.9 | 4,359.2 | 4,468.2 | 4,579.9 | 4,694.4 |
| Net PPE | 1,736.5 | 1,744.2 | 1,744.2 | 1,744.2 | 1,744.2 | 1,752.7 | 1,752.7 | 1,752.7 | 1,752.7 | 1,752.7 |
| Other intangibles | 843.5 | 712.9 | 586.5 | 465.1 | 340.6 | 213.0 | 82.2 | — | — | — |
| Financial debt | 977.1 | 976.8 | 972.6 | 967.9 | 963.0 | 961.9 | 960.0 | 958.1 | 956.1 | 954.1 |
| Common equity, balancing residual | 10,214.8 | 10,191.0 | 10,170.4 | 10,140.9 | 10,109.7 | 10,124.0 | 10,130.5 | 10,189.1 | 10,333.3 | 10,481.2 |
| Total assets | 17,738.6 | 17,806.3 | 17,876.3 | 17,926.4 | 17,976.4 | 18,077.2 | 18,188.9 | 18,355.1 | 18,609.8 | 18,870.8 |
| Balance check | — | — | — | — | — | — | — | — | — | — |

Terminal assumptions and value:

- `g = 2.50% J`
- `R = 11.89%`; global registration, sourcing and manufacturing scale persists beyond P10. [M9][M10]
- NOPAT reinvested: 21.03%.
- Period-11 NOPAT: $902.2m; net investment: $189.7m; owner cash flow: $674.1m.
- Terminal value: $9,971.6m.
- PV explicit periods: $4,758.6m; PV terminal: $4,113.0m; excess assets: $(44.6)m.
- Equity value: $8,826.9m; **$13.18 per share**, both floored and unfloored.

## C — Commercial erosion

### Revenue and income schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| North America revenue | 2,698.1 | 2,644.1 | 2,617.7 | 2,617.7 | 2,630.8 | 2,651.8 | 2,678.3 | 2,710.5 | 2,748.4 | 2,789.6 |
| EMEA revenue | 1,658.0 | 1,641.4 | 1,641.4 | 1,649.6 | 1,666.1 | 1,682.8 | 1,703.0 | 1,726.8 | 1,751.0 | 1,777.3 |
| Latin America revenue | 1,908.5 | 1,794.0 | 1,740.2 | 1,722.8 | 1,722.8 | 1,731.4 | 1,748.7 | 1,769.7 | 1,794.5 | 1,821.4 |
| Asia-Pacific revenue | 900.0 | 900.0 | 904.5 | 913.5 | 922.7 | 933.8 | 945.0 | 958.2 | 971.6 | 986.2 |
| **Total revenue** | **7,164.6** | **6,979.6** | **6,903.8** | **6,903.7** | **6,942.4** | **6,999.8** | **7,075.0** | **7,165.2** | **7,265.5** | **7,374.5** |
| Gross margin | 35.00% | 35.00% | 34.80% | 35.10% | 35.40% | 35.70% | 36.00% | 36.50% | 36.50% | 36.50% |
| R&D | 501.5 | 488.6 | 476.4 | 469.4 | 465.1 | 462.0 | 459.9 | 465.7 | 472.3 | 479.3 |
| SG&A | 1,361.3 | 1,395.9 | 1,415.3 | 1,415.2 | 1,423.2 | 1,435.0 | 1,450.4 | 1,468.9 | 1,489.4 | 1,511.8 |
| SBC, included in SG&A | 39.4 | 38.4 | 38.0 | 38.0 | 38.2 | 38.5 | 38.9 | 39.4 | 40.0 | 40.6 |
| Operating margin | 6.50% | 5.50% | 5.00% | 5.50% | 6.00% | 6.50% | 7.00% | 7.50% | 7.50% | 7.50% |
| EBIT | 465.7 | 383.9 | 345.2 | 379.7 | 416.5 | 455.0 | 495.3 | 537.4 | 544.9 | 553.1 |

Margin basis by period:

- P1’s 6.5% assumes the Brazil and mature-product pressure becomes broader before costs can adjust.
- P2’s 5.5% and P3’s 5.0% are the fixed-cost and channel-credit trough.
- P4’s 5.5%, P5’s 6.0% and P6’s 6.5% require product and country exits plus restructuring, not renewed pricing power.
- P7’s 7.0% and P8’s 7.5% reflect a smaller, stabilized cost base.
- P9 and P10 stay at 7.5%, a commodity-like level without a moat or further scale recovery.

### Owner cash-flow schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Interest | 60.2 | 59.6 | 58.6 | 57.6 | 56.8 | 55.9 | 55.2 | 54.4 | 53.7 | 53.3 |
| Cash tax | 101.4 | 81.1 | 71.7 | 80.5 | 89.9 | 99.8 | 110.0 | 120.7 | 122.8 | 125.0 |
| Net income to common | 294.1 | 233.2 | 205.0 | 231.6 | 259.8 | 289.3 | 320.0 | 352.2 | 358.4 | 364.9 |
| D&A | 415.5 | 418.8 | 421.1 | 414.2 | 409.6 | 406.0 | 403.3 | 401.3 | 399.6 | 405.6 |
| Capex | 200.6 | 174.5 | 158.8 | 158.8 | 173.6 | 189.0 | 198.1 | 215.0 | 218.0 | 221.2 |
| Working-capital investment | (30.5) | (37.5) | 24.3 | 68.9 | 23.6 | 35.0 | 10.5 | 18.7 | 60.2 | 65.4 |
| Other reinvestment | 96.5 | 69.5 | 20.7 | 20.7 | 20.8 | 21.0 | 21.2 | 21.5 | 21.8 | 22.1 |
| Net borrowing | (11.4) | (16.2) | (16.6) | (12.7) | (14.7) | (12.3) | (13.3) | (11.2) | (7.6) | (7.4) |
| **Owner cash flow** | **431.7** | **429.3** | **405.6** | **384.7** | **436.7** | **437.9** | **480.2** | **487.1** | **450.4** | **454.3** |
| Present value | 395.1 | 359.6 | 311.0 | 269.9 | 280.5 | 257.4 | 258.3 | 239.9 | 203.0 | 187.4 |

### Operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Accounts receivable | 3,868.9 | 3,838.8 | 3,831.6 | 3,866.0 | 3,887.7 | 3,919.9 | 3,926.6 | 3,940.9 | 3,996.0 | 4,056.0 |
| Inventory | 2,579.3 | 2,547.5 | 2,554.4 | 2,554.4 | 2,568.7 | 2,589.9 | 2,617.8 | 2,651.1 | 2,688.2 | 2,728.6 |
| Accounts payable | 2,221.0 | 2,198.6 | 2,174.7 | 2,140.1 | 2,152.1 | 2,169.9 | 2,193.3 | 2,221.2 | 2,252.3 | 2,286.1 |
| Deferred revenue | 71.6 | 69.8 | 69.0 | 69.0 | 69.4 | 70.0 | 70.8 | 71.7 | 72.7 | 73.7 |
| Net operating working capital | 4,155.5 | 4,117.9 | 4,142.3 | 4,211.2 | 4,234.8 | 4,269.9 | 4,280.4 | 4,299.1 | 4,359.3 | 4,424.7 |
| Net PPE | 1,693.2 | 1,623.4 | 1,526.7 | 1,430.1 | 1,346.8 | 1,276.8 | 1,213.1 | 1,170.1 | 1,133.8 | 1,096.9 |
| Other intangibles | 820.4 | 666.8 | 521.8 | 383.8 | 251.9 | 125.9 | 5.6 | — | — | — |
| Financial debt | 992.6 | 976.4 | 959.7 | 947.1 | 932.4 | 920.1 | 906.8 | 895.6 | 888.0 | 880.6 |
| Common equity, balancing residual | 10,360.0 | 10,090.0 | 9,878.9 | 9,725.8 | 9,554.2 | 9,413.4 | 9,263.5 | 9,257.2 | 9,302.4 | 9,353.3 |
| Total assets | 17,669.4 | 17,325.0 | 17,058.8 | 16,858.4 | 16,691.6 | 16,567.4 | 16,442.1 | 16,469.9 | 16,558.0 | 16,656.3 |
| Balance check | — | — | — | — | — | — | — | — | — | — |

Terminal assumptions and value:

- `g = 1.50% J`
- No period-10 moat; therefore `R = r = 9.26%`.
- NOPAT reinvested: 16.20%.
- Period-11 NOPAT: $421.0m; net investment: $68.2m; owner cash flow: $308.4m.
- Terminal value: $3,974.5m.
- PV explicit periods: $2,762.1m; PV terminal: $1,639.4m; excess assets: $(44.6)m.
- Equity value: $4,356.8m; **$6.51 per share**, both floored and unfloored.

## D — Legacy overhang

D uses B’s regional revenue, gross margin, R&D, SG&A, operating margin, capex and operating balance-sheet assumptions. Its distinct cause is an additional **$1.2 billion after-tax, net-of-recovery legal and remediation cash burden above the recorded net claims**, paid as $75m, $100m, $175m, $200m, $175m, $150m, $125m, $100m, $75m and $25m in P1–P10. This is J, not an estimate supplied by Corteva or a court.

The operating margins are B’s 10.0%, 10.8%, 11.5%, 12.0%, 12.3%, and 12.5% from P6 through P10. Legal payments are excluded from operating margin and charged as other reinvestment/nonoperating equity cash outflow.

### Owner cash-flow schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue | 7,473.2 | 7,682.1 | 7,898.4 | 8,095.9 | 8,298.3 | 8,505.8 | 8,718.4 | 8,936.4 | 9,159.8 | 9,388.8 |
| EBIT | 747.3 | 829.7 | 908.3 | 971.5 | 1,020.7 | 1,063.2 | 1,089.8 | 1,117.0 | 1,145.0 | 1,173.6 |
| Interest | 60.2 | 59.0 | 59.4 | 60.0 | 60.6 | 61.1 | 61.7 | 62.2 | 62.5 | 62.8 |
| Cash tax | 171.8 | 192.7 | 212.2 | 227.9 | 240.0 | 250.5 | 257.0 | 263.7 | 270.6 | 277.7 |
| Net income to common | 505.3 | 568.0 | 626.7 | 673.7 | 710.1 | 741.6 | 761.1 | 781.1 | 801.8 | 823.1 |
| D&A | 411.0 | 414.8 | 418.6 | 421.0 | 423.2 | 425.3 | 435.9 | 446.8 | 458.0 | 469.4 |
| Capex | 246.6 | 253.5 | 252.8 | 259.1 | 257.2 | 263.7 | 261.6 | 268.1 | 274.8 | 281.7 |
| Working-capital investment | (300.0) | 70.2 | 71.9 | 60.2 | 60.7 | 103.7 | 106.3 | 109.0 | 111.7 | 114.5 |
| Other reinvestment, including claims | 187.4 | 187.0 | 214.5 | 240.5 | 216.5 | 192.5 | 168.6 | 144.7 | 120.8 | 71.9 |
| Net borrowing | (21.2) | 7.3 | 9.2 | 10.6 | 8.5 | 10.3 | 7.7 | 5.7 | 3.8 | (0.1) |
| **Owner cash flow** | **761.1** | **479.4** | **515.4** | **545.5** | **607.3** | **617.2** | **668.2** | **711.9** | **756.3** | **824.4** |
| Present value | 696.6 | 401.6 | 395.1 | 382.8 | 390.1 | 362.8 | 359.5 | 350.6 | 340.8 | 340.0 |

### Balance-sheet differences from B

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Financial debt | 982.8 | 990.1 | 999.4 | 1,010.0 | 1,018.5 | 1,028.8 | 1,036.5 | 1,042.2 | 1,046.0 | 1,045.9 |
| Common equity, balancing residual | 10,209.0 | 10,177.6 | 10,143.6 | 10,098.8 | 10,054.3 | 10,057.0 | 10,054.0 | 10,104.9 | 10,243.4 | 10,389.4 |
| Total assets | 17,738.6 | 17,806.3 | 17,876.3 | 17,926.4 | 17,976.4 | 18,077.2 | 18,188.9 | 18,355.1 | 18,609.8 | 18,870.8 |
| Balance check | — | — | — | — | — | — | — | — | — | — |

Terminal assumptions and value:

- `g = 2.50% J`, `R = 11.89%`; B’s operational scale moat survives, while part of equity value is transferred to claimants.
- NOPAT reinvested: 21.03%.
- Period-11 NOPAT: $902.2m; net investment: $189.7m; owner cash flow: $670.0m.
- Terminal value: $9,910.5m.
- PV explicit periods: $4,019.9m; PV terminal: $4,087.7m; excess assets: $(44.6)m.
- Equity value: $8,063.0m; **$12.04 per share**, both floored and unfloored.

## E — Distress

This is valued as a recovery rather than a going concern. Recovery percentages and the $500 million administration/contingency reserve are J.

| Asset or claim | Book amount | Recovery or claim treatment | Recovery/claim |
|---|---:|---:|---:|
| Valuation-date cash and securities | 1,614.4 | 100% | 1,614.4 |
| Accounts receivable | 4,106 | 75% | 3,079.5 |
| Inventory | 2,661 | 50% | 1,330.5 |
| Other current assets | 756 | 25% | 189.0 |
| Affiliate investments | 69 | 50% | 34.5 |
| Net PPE | 1,729 | 50% | 864.5 |
| Other assets | 1,645 | 25% | 411.3 |
| Goodwill, intangibles and deferred tax assets | 6,824 | 0% | — |
| **Recoverable assets** |  |  | **7,523.6** |
| Current liabilities | 4,051 | 100% claim | 4,051.0 |
| Long-term debt | 944 | 100% claim | 944.0 |
| Pension/OPEB | 789 | 100% claim | 789.0 |
| Other noncurrent obligations | 1,628 | 100% claim | 1,628.0 |
| Deferred tax liabilities | 57 | 100% claim | 57.0 |
| Preferred NCI | 239 | Senior claim | 239.0 |
| Administration and contingent-claim reserve | — | J | 500.0 |
| **Claims and administration** |  |  | **8,208.0** |

Unfloored common recovery is $(684.4) million, or **$(1.02) per share**. Equity is floored at **$0.00 per share**.

## Material assumptions

| Assumption | Value and outcomes | Evidence and rationale |
|---|---|---|
| Current revenue boundary | FY2026 bridge revenue $7,357m; all outcomes | Reported pro forma 9M revenue was $5,357m and management indicated approximately $2bn for Q4. [M3][M4][M5] |
| P1 construction | Regional FY2027 run rate adjusted for the final 35 days of FY2026; all going concerns | Prevents the model from treating FY2026 or the TTM baseline as a full forward year. Regional Q4 allocation is J because management gave total rather than regional Q4 guidance. |
| Revenue growth | A reaches 3%; B/D 2.5%; C reaches 1.5% by P10 | A assumes differentiated products and biologicals outgrow mature-product losses. B/D track management’s 1%–3% conventional-market framework and replacement economics. C assumes persistent Brazil/generic impairment. [M4][M9] |
| FY2026 earnings starting point | Implied normalized EBIT margin about 9.3% D | EBITDA guidance midpoint of $1,112.5m less approximately $425m historical D&A, divided by $7,357m revenue. This is below research’s 10.5% TTM reported operating margin because the TTM includes stronger earlier quarters and a different timing mix. [M4][M6] |
| Operating margins | A 11.5%→16%; B/D 10%→12.5%; C 6.5%→5% trough→7.5% | Historical margins, current price pressure, standalone costs and restructuring anchor the paths. Product-level margins are not disclosed, so the mix effect is J. [M3][M4][M5][M6] |
| R&D | A 6.8%→7.0%; B/D 6.7%→6.5%; C 7.0%→6.5% of revenue | TTM R&D was approximately 6.6% of revenue. A preserves higher innovation spending; C cannot cut registration/research as quickly as revenue. [M3][M6][M9] |
| SG&A | A 18.9%→18.0%; B/D 19.8%→18.5%; C 19.0%→20.5% | TTM company costs and autonomous-entity adjustments are the starting point. C loses scale; A realizes the most productivity. [M3][M5] |
| SBC | 0.55% of revenue, included in SG&A; all going concerns | Historical TTM SBC was $44m, approximately 0.56% of historical revenue. It is expensed and never added back. [M6][M7] |
| D&A | A/B/D 5.5%→5.0%; C 5.8%→5.5% | Historical TTM D&A was $425m, approximately 5.4% of revenue. The acquired-intangible component makes the distant ratio uncertain. [M6][M7] |
| Capex | A 3.8%→3.5%; B/D 3.3%→3.0%; C 2.8%→2.3% trough→3.0% | Historical capex was $236m TTM and $245m in FY2025; management described an approximately $200m maintenance run rate plus some separation capex. A includes expansion, while C initially defers capital. [M5][M6][M7] |
| Working capital | NWC/revenue declines to 44% in A, 50% in B/D; rises and stabilizes at 60% in C | Opening operating NWC is $4,186m. A assumes channel and inventory efficiency; B retains seasonality; C retains slower collections and channel inventory. [M3][M5] |
| Other recurring reinvestment | 1.0% revenue A; 0.5% B/D; 0.3% C | Covers acquisitions, bought technology, affiliate investment and capitalized software not already in capex. Historical acquisition and affiliate spending is lumpy and no standalone capitalized-software amount is disclosed. [M6][M7] |
| Remaining restructuring cash | $75m P1 and $48.6m P2 | At September 30, operations-program cash remaining was approximately $150.5m at midpoint and 2026 actions had approximately $28m remaining at midpoint. An estimated $54.9m is treated as paid by the valuation date and incorporated in the cash bridge. [M7, Note 5] |
| Tax | 25% of positive pretax income; no loss benefit | FY2025 statutory rate was 21%, effective rate 24.7%, and cash taxes were $492m versus $888m pretax because of timing and jurisdiction effects. The $561m loss/tax-credit DTA was accompanied by a $592m total valuation allowance, so no separate forecast windfall is recognized. [M6, Note 7] |
| Interest | 6.0% on opening financial debt | J reflecting the existing 6% 2036 notes, lower-rate legacy notes and future refinancing. Actual principal is assumed refinanced. [M7, Note 11] |
| Marginal borrowing | 7.6501% of net investment | Latest debt divided by financial debt plus common equity plus preferred NCI. Negative net investment repays debt; no debt balance is allowed below zero. |
| Minimum cash | $500m; all outcomes | J operating buffer for a seasonal multinational business. No disclosed trapped-cash amount was available. |
| NCI income | $10m annually | The historical statements allocated approximately $10m annually to the preferred NCI. [M6] |
| A/B/D terminal R | 11.89% | The weigh stage names structural innovation/scale in A and structural scale in B/D. The January 2026 U.S. specialty-chemicals return on capital provides the benchmark. [M9][M10] |
| C terminal R | Equal to r | No period-10 moat. R therefore also changes with r in discount-rate sensitivities. |
| Terminal growth | A 3.0%; B/D 2.5%; C 1.5% | Each equals P10 growth and is within management’s broad market framework; A requires sustained differentiated-product participation. [M9] |
| Legal overhang | Additional $1.2bn after-tax/net-recovery payments in D | J representing an adverse but solvent resolution above the recorded net claims. Current filings say additional litigation losses can be material but are not estimable; the court record had not resolved the merits. [M7][M11] |
| Distress recoveries | Cash 100%, AR 75%, inventory/PPE 50%, other current/other assets 25%, goodwill/intangibles/DTA zero | J liquidation haircuts. Claims use the pro forma balance sheet plus a $500m administration and unrecorded-contingency reserve. [M3] |
| Operating balance sheet | Cash $500m; other current assets 10% of revenue; other assets 22%; tax payable 1.3%; ordinary accrued current liabilities 17%; goodwill $5,152m and DTA $694m held constant | J analytical roll-forward anchored to the September 30 pro forma balance sheet. PPE rolls by capex less depreciation; intangibles roll by recurring other reinvestment less amortization; common equity balances the schedule. [M3] |
| Pre-fade sensitivity year | P5 | P6–P10 hold P5 operating margin, capex, D&A and NWC ratios, with component expense ratios held consistently. Revenue growth and outcome-specific legal payments remain unchanged. |

## Past return on invested capital

Using pro forma debt, equity and cash:

`Invested capital = $11,881 common equity + $239 NCI + $1,004 debt − $1,798 cash − $1 securities = $11,325m D`

- Reported TTM ROIC proxy: `$791 EBIT × 75% / $11,325 = 5.24% D`.
- Normalized proxy excluding $145m TTM restructuring: `($791 + $145) × 75% / $11,325 = 6.20% D`.

These book proxies are below both r and the specialty-chemicals benchmark. They are not clean through-cycle returns because goodwill, acquired intangibles, separation adjustments and restructuring remain in the capital base.

## Limitations

- Corteva had less than two months of standalone operating history. Article 11 statements are unaudited and expressly not predictions. [M3]
- The cash bridge is an interpolation between September 30 cash and management’s year-end objective. Seasonal cash movement can be nonlinear.
- The regional Q4 split, minimum cash and all future regional growth rates are judgments.
- Product-level gross margin, patent life, registration cost and launch economics are not disclosed.
- Working capital is highly seasonal. A full post-spin cash-flow year was unavailable.
- D&A includes amortization of acquired assets; the timing of future acquisition and intangible amortization is uncertain.
- The operating balance sheet is analytical. Common equity is the balancing residual after assuming excess owner cash is distributable.
- The 669.504m share count is a point-in-time dilution proxy; some excluded awards may not vest and future awards may dilute holders.
- The environmental and litigation deductions use recorded net claims, while D’s additional $1.2bn is a scenario judgment. Actual timing, tax deductibility and indemnitor recovery remain unknown.
- The 11.89% terminal return benchmark is an industry aggregate, not a demonstrated CTVA marginal return.
- No new evidence contradicted the weigh stage strongly enough to change its outcomes or probabilities.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 16.0% | Repeated differentiated launches, 43% gross margin, R&D maintained at 7% of sales, manufacturing productivity and global scale | Structural discovery/formulation know-how plus global scale | 11.89%; 25.23% of P11 NOPAT reinvested | Damodaran January 2026 U.S. Chemical (Specialty) ROC, 11.89% |
| B | 12.5% | Replacement innovation, 39.5% gross margin, continuing R&D and cost savings sufficient to offset generic and standalone pressure | Structural registration, sourcing, manufacturing and commercial scale | 11.89%; 21.03% reinvested | Same specialty-chemicals benchmark |
| C | 7.5% | Smaller stabilized business, continuing registration/R&D expense and commodity-like pricing | None | 9.26% = r; 16.20% reinvested | None at r |
| D | 12.5% | B operating economics; legal payments sit outside operating margin | Structural scale survives operationally, although cash value is transferred to claimants | 11.89%; 21.03% reinvested | Same specialty-chemicals benchmark |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $21.74 | $15.89 | $18.10 | $17.32 |
| B | $15.28 | $11.62 | $13.08 | $13.04 |
| C | $7.26 | $5.90 | $6.52 | $5.82 |
| D | $14.08 | $10.53 | $11.90 | $11.89 |
| E | Not meaningful | Not meaningful | Not meaningful | Not meaningful |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Innovation compounds | 0.30 | $18.36 |
| B | Scale replacement | 0.45 | $13.18 |
| C | Commercial erosion | 0.15 | $6.51 |
| D | Legacy overhang | 0.08 | $12.04 |
| E | Distress | 0.02 | $0.00 |
| **Weighted** | **Probability-weighted fair value** | **1.00** | **$13.38** |