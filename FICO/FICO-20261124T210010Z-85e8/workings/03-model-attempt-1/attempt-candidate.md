**Constants —** `r = 9.3200% = 4.9100%` nominal 10-year Treasury par yield dated November 24, 2026 + `4.4100%` implied U.S. equity-risk premium dated November 1, 2026, trailing 12 months with adjusted payout ([M1](#m1), [M2](#m2)); valuation date `2026-11-24`; diluted shares `21.559m`; excess assets `$149.829m`; marginal debt share `L = 44.1152%`; units are USD millions except per-share amounts and percentages.

# FICO — Model

`[S]` means sourced, `[D]` derived, and `[J]` judgment. All calculations use decimal arithmetic and repeated multiplication or division for discount factors in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FICO/FICO-20261124T210010Z-85e8/workings/03-model-dcf.ps1). The script checks `100 / 1.10 / 1.10 = 82.644628099174`, verifies probabilities total 1.00, and verifies every operating-balance-sheet check is zero.

## Forecast construction

Each period ends on November 24. Period 1 blends 310 days of FY2027 and 55 days of FY2028; subsequent periods use the same fiscal-year weighting. FICO provided no FY2027 guidance because its bespoke mortgage-pricing negotiations and mortgage-market conditions were unresolved. The latest quarter’s annualized run rate was approximately `$1,655.2m` for Scores and `$972.8m` for Software. [M4]

No balance sheet after September 30, 2026 was available by the valuation date. The model therefore retains the audited balance-sheet assets but:

- reserves `$65.0m` for the accrued settlement;
- treats the `$47.927m` investment-sale receivable as a non-operating asset, whether it remained receivable or converted to cash after year-end;
- excludes `$51.714m` of deferred-compensation securities because they fund corresponding employee obligations; and
- retains minimum operating cash equal to 2% of FY2026 revenue, or `$50.697m`.

Thus excess assets are:

`$217.599 cash − $50.697 operating cash − $65.000 settlement reserve + $47.927 sale receivable = $149.829m`. [D]

Marketable-security income, the investment-sale gain and income on excess cash are excluded from forecast income.

## O1 — Standard Endures

FICO remains the default scoring language, FICO 10T inherits much of Classic FICO’s workflow position, and Platform growth exceeds legacy Software attrition. Period-1 Scores and Software revenue exceed their latest-quarter annualized run rates because this outcome assumes continued positive score-price realization and sustained Platform expansion. This is a judgment, not guidance.

### Income and owner-cash-flow schedule

| Period ending Nov. 24 | Scores revenue | Software revenue | Total revenue | Operating income | Operating margin | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 1,842.1 | 1,005.0 | 2,847.0 | 1,516.4 | 53.3% | 296.6 | 292.8 | 927.1 | 19.9 | 8.5 | 23.6 | 45.6 | (312.0) | 557.3 | 509.8 |
| 2028 | 2,004.9 | 1,113.8 | 3,118.7 | 1,663.3 | 53.3% | 279.0 | 332.2 | 1,052.1 | 21.8 | 9.4 | 19.1 | 49.9 | (275.1) | 720.5 | 602.9 |
| 2029 | 2,162.1 | 1,223.4 | 3,385.5 | 1,808.3 | 53.4% | 263.5 | 370.7 | 1,174.0 | 23.7 | 10.2 | 18.4 | 54.2 | 26.1 | 1,141.0 | 873.4 |
| 2030 | 2,311.7 | 1,331.5 | 3,643.2 | 1,949.5 | 53.5% | 265.0 | 404.3 | 1,280.2 | 25.5 | 11.3 | 17.5 | 57.6 | 26.9 | 1,246.2 | 872.6 |
| 2031 | 2,460.1 | 1,435.9 | 3,896.0 | 2,090.8 | 53.7% | 266.5 | 437.8 | 1,386.5 | 27.3 | 12.1 | 16.9 | 60.8 | 27.6 | 1,351.6 | 865.6 |
| 2032 | 2,605.8 | 1,534.1 | 4,139.9 | 2,227.4 | 53.8% | 268.0 | 470.3 | 1,489.1 | 29.0 | 13.2 | 16.0 | 63.8 | 28.2 | 1,453.4 | 851.5 |
| 2033 | 2,747.0 | 1,623.8 | 4,370.8 | 2,359.3 | 54.0% | 269.6 | 501.5 | 1,588.2 | 30.6 | 14.0 | 14.8 | 66.4 | 28.5 | 1,552.0 | 831.8 |
| 2034 | 2,882.2 | 1,703.7 | 4,585.9 | 2,478.7 | 54.1% | 271.2 | 529.8 | 1,677.7 | 32.1 | 15.1 | 13.4 | 68.8 | 28.8 | 1,641.2 | 804.6 |
| 2035 | 3,009.7 | 1,779.0 | 4,788.7 | 2,590.3 | 54.1% | 272.8 | 556.2 | 1,761.3 | 33.5 | 15.8 | 12.3 | 71.8 | 29.3 | 1,724.2 | 773.2 |
| 2036 | 3,127.7 | 1,848.8 | 4,976.5 | 2,684.7 | 53.9% | 274.5 | 578.4 | 1,831.7 | 34.8 | 16.9 | 3.6 | 74.6 | 26.6 | 1,798.0 | 737.6 |

SBC remains an expense in corporate costs and is never added back.

### Operating balance sheet

This is a net operating-capital schedule: NWC is net of current operating liabilities, and “other net operating assets” nets the ROU asset and other long-term operating assets against operating-lease and deferred-compensation-linked liabilities.

| Period | Operating cash | NWC | Net plant/software | Other net operating assets | Operating capital | Debt | Owner capital | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 56.9 | 216.4 | 131.3 | 959.8 | 1,364.4 | 4,950.0 | (3,585.7) | 0.0 |
| 2 | 62.4 | 235.5 | 168.7 | 959.8 | 1,426.3 | 4,675.0 | (3,248.6) | 0.0 |
| 3 | 67.7 | 253.9 | 209.4 | 959.8 | 1,490.7 | 4,701.0 | (3,210.3) | 0.0 |
| 4 | 72.9 | 271.4 | 252.7 | 959.8 | 1,556.8 | 4,727.9 | (3,171.1) | 0.0 |
| 5 | 77.9 | 288.3 | 298.3 | 959.8 | 1,624.3 | 4,755.4 | (3,131.2) | 0.0 |
| 6 | 82.8 | 304.3 | 346.3 | 959.8 | 1,693.2 | 4,783.7 | (3,090.5) | 0.0 |
| 7 | 87.4 | 319.1 | 396.1 | 959.8 | 1,762.4 | 4,812.2 | (3,049.8) | 0.0 |
| 8 | 91.7 | 332.5 | 448.0 | 959.8 | 1,831.9 | 4,841.0 | (3,009.0) | 0.0 |
| 9 | 95.8 | 344.8 | 502.1 | 959.8 | 1,902.4 | 4,870.3 | (2,967.9) | 0.0 |
| 10 | 99.5 | 348.4 | 558.8 | 959.8 | 1,966.5 | 4,896.9 | (2,930.4) | 0.0 |

### Terminal value and outcome value

Period 11 revenue is `$5,150.670m`; NOPAT is `$2,111.773m`; net income to common is `$1,902.019m`. With `R = 18.00%`, the company reinvests `3.50% / 18.00% = 19.44%` of period-11 NOPAT, or `$410.623m`. After `L × net investment`, period-11 owner cash flow is `$1,672.544m`.

`Terminal value = $1,672.544 / (9.32% − 3.50%) = $28,737.869m`.

| Value bridge | Amount |
|---|---:|
| PV, periods 1–10 | 7,722.878 |
| PV, terminal value | 11,788.494 |
| Excess assets | 149.829 |
| Equity value | **19,661.201** |
| Unfloored value per share | **$911.97** |
| Floored value per share | **$911.97** |

## O2 — Open Duopoly

FICO and VantageScore coexist. Scores loses price and volume initially, but remains one of two durable standards. Software growth offsets part of the Scores pressure. Period-1 Scores revenue falls below the latest-quarter run rate because the competitive cause begins immediately.

### Income and owner-cash-flow schedule

| Period ending Nov. 24 | Scores revenue | Software revenue | Total revenue | Operating income | Operating margin | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 1,508.6 | 984.1 | 2,492.7 | 1,127.0 | 45.2% | 296.6 | 199.3 | 631.1 | 17.4 | 8.7 | (3.4) | 44.9 | (323.0) | 275.3 | 251.8 |
| 2028 | 1,444.0 | 1,071.1 | 2,515.1 | 1,048.7 | 41.7% | 278.4 | 184.9 | 585.4 | 17.6 | 8.8 | 1.7 | 45.3 | (283.2) | 264.1 | 221.0 |
| 2029 | 1,448.4 | 1,155.0 | 2,603.4 | 1,037.5 | 39.9% | 262.4 | 186.0 | 589.1 | 18.2 | 9.1 | 5.4 | 46.9 | 19.0 | 565.0 | 432.4 |
| 2030 | 1,479.6 | 1,234.0 | 2,713.6 | 1,060.2 | 39.1% | 263.5 | 191.2 | 605.5 | 19.0 | 9.5 | 7.0 | 48.3 | 20.2 | 579.9 | 406.1 |
| 2031 | 1,525.1 | 1,306.1 | 2,831.2 | 1,103.7 | 39.0% | 264.6 | 201.4 | 637.7 | 19.8 | 9.9 | 7.4 | 49.5 | 20.8 | 611.4 | 391.6 |
| 2032 | 1,579.7 | 1,370.4 | 2,950.1 | 1,149.8 | 39.0% | 265.8 | 212.2 | 671.8 | 20.7 | 10.3 | 7.4 | 50.7 | 21.1 | 645.1 | 378.0 |
| 2033 | 1,642.9 | 1,431.0 | 3,073.9 | 1,200.9 | 39.1% | 267.0 | 224.2 | 709.8 | 21.5 | 10.8 | 7.6 | 52.3 | 21.7 | 682.4 | 365.7 |
| 2034 | 1,708.1 | 1,487.8 | 3,195.8 | 1,253.9 | 39.2% | 268.2 | 236.6 | 749.1 | 22.4 | 11.2 | 7.4 | 53.7 | 22.0 | 721.3 | 353.6 |
| 2035 | 1,772.4 | 1,543.9 | 3,316.3 | 1,305.5 | 39.4% | 269.4 | 248.6 | 787.4 | 23.2 | 11.6 | 7.1 | 54.7 | 22.2 | 759.3 | 340.5 |
| 2036 | 1,836.0 | 1,599.2 | 3,435.2 | 1,349.9 | 39.3% | 270.7 | 259.0 | 820.2 | 24.0 | 12.0 | 6.9 | 56.7 | 22.7 | 791.4 | 324.6 |

### Operating balance sheet

| Period | Operating cash | NWC | Net plant/software | Other net operating assets | Operating capital | Debt | Owner capital | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 49.9 | 189.4 | 133.3 | 959.8 | 1,332.3 | 4,939.0 | (3,606.7) | 0.0 |
| 2 | 50.3 | 191.1 | 169.8 | 959.8 | 1,371.0 | 4,655.9 | (3,284.9) | 0.0 |
| 3 | 52.1 | 196.6 | 207.5 | 959.8 | 1,415.9 | 4,674.9 | (3,259.0) | 0.0 |
| 4 | 54.3 | 203.5 | 246.3 | 959.8 | 1,463.9 | 4,695.1 | (3,231.2) | 0.0 |
| 5 | 56.6 | 210.9 | 285.9 | 959.8 | 1,513.3 | 4,715.9 | (3,202.6) | 0.0 |
| 6 | 59.0 | 218.3 | 326.4 | 959.8 | 1,563.4 | 4,736.9 | (3,173.5) | 0.0 |
| 7 | 61.5 | 225.9 | 367.9 | 959.8 | 1,615.0 | 4,758.6 | (3,143.6) | 0.0 |
| 8 | 63.9 | 233.3 | 410.4 | 959.8 | 1,667.3 | 4,780.6 | (3,113.3) | 0.0 |
| 9 | 66.3 | 240.4 | 453.5 | 959.8 | 1,720.0 | 4,802.8 | (3,082.8) | 0.0 |
| 10 | 68.7 | 247.3 | 498.1 | 959.8 | 1,773.9 | 4,825.5 | (3,051.6) | 0.0 |

### Terminal value and outcome value

Period 11 revenue is `$3,555.399m`; NOPAT is `$1,061.858m`; net income is `$855.160m`. With `R = 14.00%`, the period-11 reinvestment share is `25.00%`, or `$265.465m`. Period-11 owner cash flow is `$706.806m`.

`Terminal value = $706.806 / (9.32% − 3.50%) = $12,144.434m`.

| Value bridge | Amount |
|---|---:|
| PV, periods 1–10 | 3,465.278 |
| PV, terminal value | 4,981.740 |
| Excess assets | 149.829 |
| Equity value | **8,596.847** |
| Unfloored value per share | **$398.76** |
| Floored value per share | **$398.76** |

## O3 — Score Displacement

VantageScore becomes the default for most eligible mortgages, FICO cuts Scores pricing, and Software cannot offset the initial decline. The cost path is severe but preserves a going concern; a path that could not cover interest for most of the decade would duplicate O4.

### Income and owner-cash-flow schedule

| Period ending Nov. 24 | Scores revenue | Software revenue | Total revenue | Operating income | Operating margin | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 1,192.5 | 941.2 | 2,133.7 | 759.8 | 35.6% | 296.6 | 111.2 | 352.1 | 14.9 | 6.4 | (30.6) | 38.4 | (100.0) | 252.9 | 231.3 |
| 2028 | 908.4 | 976.0 | 1,884.3 | 519.0 | 27.5% | 290.9 | 54.7 | 173.4 | 13.2 | 5.7 | (19.0) | 33.9 | — | 165.9 | 138.8 |
| 2029 | 778.1 | 994.0 | 1,772.1 | 429.0 | 24.2% | 290.9 | 33.1 | 104.9 | 12.4 | 5.3 | (9.4) | 31.9 | — | 89.5 | 68.5 |
| 2030 | 705.6 | 1,005.4 | 1,711.1 | 400.6 | 23.4% | 290.9 | 26.3 | 83.4 | 12.0 | 5.1 | (5.5) | 29.1 | — | 66.6 | 46.6 |
| 2031 | 675.4 | 1,027.1 | 1,702.5 | 405.1 | 23.8% | 290.9 | 27.4 | 86.8 | 11.9 | 5.1 | (1.5) | 27.2 | — | 67.8 | 43.4 |
| 2032 | 677.5 | 1,058.7 | 1,736.2 | 430.8 | 24.8% | 290.9 | 33.6 | 106.3 | 12.2 | 5.2 | 1.6 | 26.0 | — | 85.6 | 50.1 |
| 2033 | 692.0 | 1,095.8 | 1,787.8 | 469.3 | 26.2% | 290.9 | 42.8 | 135.5 | 12.5 | 5.4 | 2.9 | 25.0 | — | 114.7 | 61.5 |
| 2034 | 713.3 | 1,134.1 | 1,847.4 | 512.2 | 27.7% | 290.9 | 53.1 | 168.2 | 12.9 | 5.5 | 3.5 | 24.0 | — | 148.1 | 72.6 |
| 2035 | 738.3 | 1,173.8 | 1,912.1 | 557.0 | 29.1% | 290.9 | 63.9 | 202.2 | 13.4 | 5.7 | 3.8 | 22.9 | — | 183.2 | 82.1 |
| 2036 | 764.1 | 1,214.9 | 1,979.0 | 593.7 | 30.0% | 290.9 | 72.7 | 230.1 | 13.9 | 5.9 | 3.9 | 23.7 | — | 210.4 | 86.3 |

### Operating balance sheet

| Period | Operating cash | NWC | Net plant/software | Other net operating assets | Operating capital | Debt | Owner capital | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 42.7 | 162.2 | 127.0 | 959.8 | 1,291.6 | 5,162.1 | (3,870.5) | 0.0 |
| 2 | 37.7 | 143.2 | 153.4 | 959.8 | 1,294.1 | 5,162.1 | (3,868.0) | 0.0 |
| 3 | 35.4 | 133.8 | 178.2 | 959.8 | 1,307.2 | 5,162.1 | (3,854.9) | 0.0 |
| 4 | 34.2 | 128.3 | 200.4 | 959.8 | 1,322.8 | 5,162.1 | (3,839.3) | 0.0 |
| 5 | 34.1 | 126.8 | 220.9 | 959.8 | 1,341.5 | 5,162.1 | (3,820.5) | 0.0 |
| 6 | 34.7 | 128.5 | 240.0 | 959.8 | 1,362.9 | 5,162.1 | (3,799.1) | 0.0 |
| 7 | 35.8 | 131.4 | 257.9 | 959.8 | 1,384.8 | 5,162.1 | (3,777.3) | 0.0 |
| 8 | 36.9 | 134.9 | 274.5 | 959.8 | 1,406.1 | 5,162.1 | (3,756.0) | 0.0 |
| 9 | 38.2 | 138.6 | 289.8 | 959.8 | 1,426.4 | 5,162.1 | (3,735.7) | 0.0 |
| 10 | 39.6 | 142.5 | 305.6 | 959.8 | 1,447.4 | 5,162.1 | (3,714.6) | 0.0 |

### Terminal value and outcome value

Period 11 revenue is `$2,048.295m`; NOPAT is `$467.021m`; net income is `$245.907m`. With no company-wide moat beyond period 10, `R = r = 9.32%`. The period-11 reinvestment share is `37.55%`, or `$175.384m`, and no lender-funded marginal investment is assumed. Period-11 owner cash flow is `$70.524m`.

`Terminal value = $70.524 / (9.32% − 3.50%) = $1,211.748m`.

| Value bridge | Amount |
|---|---:|
| PV, periods 1–10 | 881.441 |
| PV, terminal value | 497.068 |
| Excess assets | 149.829 |
| Equity value | **1,528.338** |
| Unfloored value per share | **$70.89** |
| Floored value per share | **$70.89** |

## O4 — Leveraged Restructuring

There is no announced restructuring plan, court valuation or creditor recovery schedule. Common recovery therefore cannot be established from a transaction record.

The audited balance sheet supplies a conservative middle-case proxy:

| Recovery schedule | Amount |
|---|---:|
| Reported assets | 2,075.022 |
| Reported liabilities | (5,948.233) |
| Audited book residual | **(3,873.211)** |
| Diluted shares | 21.559 |
| Unfloored residual per share | **$(179.66)** |
| Floored common recovery | **$0.00** |

The zero recovery reflects common equity’s subordination and the large balance-sheet deficit. Unrecorded intellectual-property or customer-relationship value could improve recoveries, but without a plan, bid or creditor valuation, allocating that speculative value to common would not be evidence-based.

# Material assumptions

| Assumption | Value | Outcomes | Evidence and treatment |
|---|---|---|---|
| Discount rate | `9.32%` throughout | O1–O3 | Exact addition of Treasury’s November 24, 2026 nominal ten-year par yield, 4.91%, and Damodaran’s November 1, 2026 adjusted-payout ERP, 4.41%. [M1–M2] |
| Long-term growth | `3.50%` | O1–O3 | Judgment below the current Treasury yield and consistent with CBO’s 1.8% long-run real growth and 2.0% inflation projections. [M6] |
| Share count | `21.559m`, constant | All | Current diluted proxy from 21.381m actual shares plus estimated in-the-money/unvested dilution. No shares are issued to fund shortfalls. [M3] |
| Excess assets | `$149.829m` | O1–O3 | `$217.599 cash − $50.697 minimum cash − $65 settlement + $47.927 receivable`. Marketable securities are excluded because they support deferred compensation. [M3] |
| Opening debt | `$5,262.081m` | O1–O3 | `$5,259.104m` carrying funded debt plus `$2.977m` finance leases. Existing debt is refinanced unless explicitly repaid. [M3] |
| Debt interest rate | `5.6361%` | O1–O3 | Face-value-weighted contractual funded-debt rates plus the finance-lease rate; interest is charged on opening debt. [M3] |
| Marginal debt share `L` | `44.1152%` in O1/O2; zero in O3 | O1–O3 | Adjusted book capital is `$5,262.081 debt − $3,873.211 deficit + $10,539.162 treasury stock = $11,927. …m`; debt divided by that adjusted capital is 44.1152%. Literal debt/(debt+reported equity) is 378.875%, rendered unusable by cumulative buybacks. O3 receives no incremental lender financing because displacement and covenant pressure require deleveraging. [D/J] |
| Planned debt repayment | O1/O2: `$337.5m`, then `$300m`; O3: `$100m` in P1 | O1–O3 | The first amount corresponds to the FY2027 term-loan maturity. The second and O3 amounts are judgments reflecting management’s stated near-term deleveraging priority. Positive borrowing thereafter equals `L × net investment`. [M3, M5] |
| Tax rate | `24.0%` | O1–O3 | FY2026 effective tax rate was 24.1%; federal statutory tax was 21%, state tax added 3.1 points before other items, and cash taxes were `$226.367m`. The `$1.2m` federal NOL and `$6.3m` California research credit are immaterial to the forecast. [M3] |
| O1 fiscal Scores growth, FY2027–FY2037 | `10%, 9%, 8%, 7%, 6.5%, 6%, 5.5%, 5%, 4.5%, 4%, 3.5%` | O1 | Judgment reflecting retained default status, positive but fading pricing, and normal credit-volume growth. FY2026 growth was strongly price-led; FY2027 has no guidance. [M3–M5] |
| O1 fiscal Software growth | `12%, 11%, 10%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.5%` | O1 | Platform ARR grew 72%, total ARR 14%, and Platform growth excluding migration remained strong, while non-Platform ARR contracted. [M4–M5] |
| O2 fiscal Scores growth | `(8%), (5%), 0%, 2%, 3%, 3.5%, 4%, 4%, 3.8%, 3.6%, 3.5%` | O2 | Judgment reflecting initial price/share loss followed by stabilization as one member of a duopoly. Vantage adoption is meaningful at application level but lower in completed-loan use. [M7–M9] |
| O2 fiscal Software growth | `10%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.8%, 3.6%, 3.5%` | O2 | Same Platform evidence as O1, with a slightly weaker conversion path. [M4–M5] |
| O3 fiscal Scores growth | `(25%), (25%), (15%), (10%), (5%), 0%, 2%, 3%, 3.5%, 3.5%, 3.5%` | O3 | Judgment for Vantage becoming the mortgage default and FICO responding with lower/bundled prices. Rocket’s preference, uniform GSE treatment and bureau incentives support the mechanism, but not these exact figures. [M7–M9] |
| O3 fiscal Software growth | `6%, 4%, 2%, 1%, 2%, 3%, then 3.5%` | O3 | Platform survives, while customer uncertainty, cost cuts and legacy attrition impede acceleration. [M3–M5] |
| Segment and corporate margin paths | O1 Scores `93%→88%`, Software `29%→36%`, corporate/SBC `17.2%→15%` of revenue; O2 `86%→72%`, `29%→36%`, `18%→16%`; O3 `75%→60%`, `28%→35%`, `18%→14%` | O1–O3 | FY2026 normalized Scores segment margin was approximately 94%, Software segment margin 28.3%, and normalized corporate/SBC costs about 17.6% of revenue. Exact future paths are judgments. SBC remains an expense. [M3] |
| D&A | `0.70%` of revenue | O1–O3 | FY2026 D&A was 0.66% of revenue. [M3] |
| Physical capex | O1 `0.30%→0.34%`; O2 `0.35%`; O3 `0.30%` | O1–O3 | FY2026 physical capex was only `$2.140m`, but modest normalization is assumed. Capitalized software is classified separately. [M3] |
| Other reinvestment | O1 `1.60%→1.50%`; O2 `1.80%→1.65%`; O3 `1.80%→1.20%` of revenue | O1–O3 | Includes capitalized internal-use software and other investment purchases. FY2026 amounts were `$35.550m` and `$12.810m`, together 1.91% of revenue. No acquisition is forecast. [M3] |
| NWC ratio | Starts at `7.60%`, fades to `7.00%` in O1 and `7.20%` in O2/O3 | O1–O3 | Opening normalized NWC is `$192.812m`, excluding the investment-sale receivable and financing, lease and settlement liabilities. Future ratios are judgments reflecting scale efficiency. |
| Operating cash | `2.0%` of revenue | O1–O3 | Judgment; establishes the minimum operating balance and is rolled forward in the balance sheet. |
| Other net operating assets | `$959.766m`, held constant | O1–O3 | Goodwill, ROU assets, deferred-tax and other assets, net of long-term operating and deferred-compensation-linked liabilities. Holding the balance constant is a simplifying judgment; acquisitions and impairments are not forecast. |
| Lease and liability classification | Operating leases operating; finance leases financing; deferred compensation operating/matched; settlement operating; interest payable financing | O1–O3 | Operating lease liability was `$27.923m`; finance leases `$2.977m`. FICO disclosed no defined-benefit pension obligation; its 401(k) plans are contribution plans. [M3] |
| Past ROIC | `91.70%` | Benchmark only | Normalized FY2026 NOPAT divided by average FY2025–FY2026 operating invested capital. It is distorted upward by asset-light economics, negative book equity and debt-funded repurchases, so it does not set terminal `R`. [D] |
| Terminal `R` | O1 `18%`; O2 `14%`; O3 `9.32%` | O1–O3 | O1’s shared-language and know-how moats and O2’s durable oligopoly position extend beyond period 10. Mastercard’s derived 2025 ROIC was about 94%, making 18% and 14% conservative relative benchmarks. O3 has no company-wide terminal moat, so `R=r`. [M10] |
| Sensitivity “pre-fade” year | Period 3 | O1–O3 | Periods 4–10 and terminal margin, D&A, capex and NWC ratios are held at period-3 levels; revenue and other-reinvestment paths remain unchanged. |
| O4 recovery | Zero; unfloored `(179.66)` per share | O4 | Audited assets were less than liabilities by `$3,873.211m`. No court plan, creditor valuation or sale bid supports a positive allocation to common. [M3] |

The adjusted-capital denominator underlying `L` is `$11,927. …m`; the script retains the full decimal calculation. The presentation rounds component balances, which is why the displayed arithmetic may differ by a few thousand dollars.

## Limitations

- Outcome growth and margin paths are judgments that translate the Weigh stage’s qualitative causes into middle cases; FICO gave no FY2027 guidance.
- FICO does not disclose the price, committed lender volume or economics of bespoke mortgage contracts. Therefore period-1 Scores revenue has unusually wide uncertainty.
- The operating balance sheet is a net operating-capital model, not a line-by-line GAAP forecast. Deferred taxes, goodwill and miscellaneous long-term assets are held constant.
- The 44.1152% marginal financing share is an adjusted book-capital measure. Reported book equity is negative, so no conventional unadjusted book `L` is economically usable.
- The terminal values are material: approximately 60% of O1 equity value and 58% of O2 equity value before excess assets. O3’s terminal value is smaller but particularly sensitive to interest coverage and the no-moat reinvestment rate.
- O4’s book residual is a proxy, not a bankruptcy valuation. Enterprise value could exceed book assets, but common receives value only after debt and other claims.
- No stock price, analyst estimate, target price or reverse DCF was used.

## Primary-source register

<a id="m1"></a>**M1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** Location: November 24, 2026 row, 10-year column, 4.91%; table header identifies nominal daily par yields. Retrieved November 24, 2026. [Treasury daily rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).

<a id="m2"></a>**M2 — Aswath Damodaran, NYU Stern, “Damodaran Online: Equity Risk Premiums.”** Location: homepage ERP update stating November 1, 2026 implied ERP of 4.41%, trailing 12 months with adjusted payout. Retrieved November 24, 2026. [Damodaran homepage](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

<a id="m3"></a>**M3 — Fair Isaac Corporation, Form 10-K for the year ended September 30, 2026**, filed November 6, 2026. Locations: Item 7, pages 40–44, segment revenue, costs, taxes and cash flow; consolidated financial statements, pages 57–60; Note 2, page 65, deferred-compensation securities; Notes 5–7, pages 67–70, goodwill, other-current-assets composition and debt; Note 9, pages 71–75, segment revenue; Note 12, pages 77–79, tax rate, cash taxes, NOL and credits; Note 16, pages 87–89, lease balances; Note 18, page 90, settlement. Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

<a id="m4"></a>**M4 — Fair Isaac Corporation, “FICO Announces Earnings of $8.12 per Share for Fourth Quarter Fiscal 2026,” Exhibit 99.1 to Form 8-K**, November 4, 2026. Locations: quarterly revenue and segment results; Software ARR and DBNRR; Outlook, including the decision not to issue FY2027 guidance. Retrieved November 24, 2026. [FICO release](https://investors.fico.com/news-releases/news-release-details/fico-announces-earnings-812-share-fourth-quarter-fiscal-2026).

<a id="m5"></a>**M5 — Fair Isaac Corporation-hosted LSEG transcript, “Q4 2026 Fair Isaac Corporation Earnings Call,”** November 4, 2026. Locations: pages 3–6, price/volume, Software and financing remarks; pages 8–14, bespoke pricing and score adoption; pages 15–19, Platform migration, leverage and repurchases. Retrieved November 24, 2026. [FICO-hosted transcript](https://investors.fico.com/static-files/bcb60a83-7b36-4f43-948d-d956c377939e).

<a id="m6"></a>**M6 — Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036,”** February 2026. Locations: Chapter 2 and Figures 2-1, 2-3 and 2-6; real GDP averages 1.8% from 2027–2036 and PCE inflation reaches 2.0% in 2030 and remains there. Retrieved November 24, 2026. [CBO report](https://www.cbo.gov/publication/62105).

<a id="m7"></a>**M7 — Fannie Mae and Freddie Mac, Credit Score Models Initiative.** Locations: September 2026 model-eligibility announcements and Fannie Mae’s September application-use statistic. Retrieved November 24, 2026. [Fannie Mae](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models); [Freddie Mac](https://sf.freddiemac.com/general/credit-score-models).

<a id="m8"></a>**M8 — Freddie Mac, Form 10-Q for the quarter ended September 30, 2026.** Location: MD&A, page 34, FICO 10T and VantageScore discussion and acquired-loan usage. Retrieved November 24, 2026. [Freddie Mac filing](https://www.freddiemac.com/investors/financials/pdf/10q_3q26.pdf).

<a id="m9"></a>**M9 — Rocket Companies, “Rocket Companies Announces Third Quarter 2026 Results.”** Location: operating highlights describing VantageScore as the preferred model for eligible loans. Retrieved November 24, 2026. [Rocket investor release](https://ir.rocketcompanies.com/news-and-events/press-releases/press-release-details/2026/Rocket-Companies-Announces-Third-Quarter-2026-Results/default.aspx).

<a id="m10"></a>**M10 — Mastercard Incorporated, Form 10-K for the year ended December 31, 2025.** Locations: Item 7, pages 49–50, `$32.791bn` revenue, `$18.897bn` operating income and 57.6% GAAP margin; balance sheet, page 70, debt, cash and equity. Derived peer ROIC uses 19.4% effective tax and average 2024–2025 debt-plus-equity-less-cash invested capital. Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1141391/000114139126000013/ma-20251231.htm).

<a id="m11"></a>**M11 — Moody’s Corporation, Form 10-K for the year ended December 31, 2025.** Location: Item 7, page 41, `$7.718bn` revenue and `$3.351bn` operating income, implying a 43.42% operating margin. Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1059556/000162828026009136/mco-20251231.htm).

# Required concluding tables

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | **53.9%** | Mastercard’s 2025 GAAP margin was 57.6%; FICO’s own normalized FY2026 margin was 53.6%. [M3, M10] | Shared credit-risk language, model know-how and FICO 10T workflow position | **18.00%** | Mastercard derived 2025 ROIC of about 94%; 18% is a conservative mature-state judgment |
| O2 | **39.3%** | Moody’s 2025 operating margin was 43.42%; FICO’s FY2024 margin before the latest Scores price step-up was 42.7%. [M3, M11] | Scoring know-how, trust and installed workflow position sustain one side of an oligopoly | **14.00%** | Conservative relative to Mastercard’s ROIC and Moody’s durable high-margin information franchise |
| O3 | **30.0%** | FICO Software’s FY2026 segment margin was 28.3% before central costs; residual Scores remains higher margin. [M3] | None at company-wide scale | **9.32%** | None; `R=r` |

Past FICO ROIC is **91.70% [D]**, but it is distorted by negative reported equity, debt-funded repurchases and a very small operating-capital base.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | **$1,108.27** | **$773.23** | **$849.91** | **$903.00** |
| O2 | **$482.16** | **$339.72** | **$358.44** | **$405.65** |
| O3 | **$71.01** | **$68.48** | **$70.89** | **$47.64** |
| O4 | **$0.00** | **$0.00** | **$0.00** | **N/A** |

For O3, `R` moves with `r` because no terminal moat exists, partly offsetting the ordinary discount-rate sensitivity. “Without new borrowing” retains planned debt repayments but sets positive borrowing and terminal `L` to zero.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Standard Endures | 0.35 | **$911.97** |
| O2 | Open Duopoly | 0.45 | **$398.76** |
| O3 | Score Displacement | 0.15 | **$70.89** |
| O4 | Leveraged Restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted fair value** | **1.00** | **$509.27** |