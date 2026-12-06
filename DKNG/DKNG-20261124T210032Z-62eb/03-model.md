`r = 9.3200% D = 4.9100% S` ([U.S. Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), nominal 10-year par yield, November 24, 2026 row) `+ 4.4100% S` ([Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), implied U.S. ERP on November 1, 2026, trailing 12 months with adjusted payout); valuation date `2026-11-24 S`; diluted shares `545.378090m D`; excess assets `$863.679m D`; `L = 92.563615% D`; units are USD millions except per-share amounts.

# DraftKings Inc. — model stage

**Conventions:** S = sourced; D = derived; J = judgment. Forecasts and valuations are derived from stated judgments. Figures in schedules are rounded to one decimal; the model retains decimal precision. No stock price, analyst estimate, target, or reverse DCF was used.

The auditable calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261124T210032Z-62eb/workings/03-model-dcf.ps1:1). It uses `[decimal]` arithmetic, builds discount factors by repeated division, verifies `100 / 1.10 = 90.909090909091`, and checks that every operating balance sheet and invested-capital roll balances.

## Shared model construction

Period 1 ends November 24, 2027. It comprises 37/365 of FY2026 and 328/365 of FY2027. The FY2026 starting point is management’s $6.35–$6.55 billion revenue guidance; the FY2027 core midpoint is $6.85 billion and Predictions midpoint is $700 million. Outcome-specific departures are stated below. Management’s figures are forward-looking, unaudited and non-GAAP where applicable. [DraftKings, Q3 2026 Business Update, pp. 1–3](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf).

Normalized net income to common is modeled as EBIT, less interest on opening debt and cash taxes. Excess-cash interest, equity-method gains, investment remeasurement, warrant remeasurement and the 2026 debt-repurchase gain are excluded. SBC remains an operating expense and is never added back.

Owner cash flow is:

`normalized net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`

The operating balance sheet contains operating NWC, long-lived operating assets and other net operating assets. User cash is netted against user liabilities. Operating leases are operating: lease expense remains in EBIT and the ROU asset/liability is included in operating invested capital. Convertible notes and term loans are financing debt. Tax, contingent-consideration and other operating liabilities remain operating. No material pension obligation was disclosed.

At September 30, 2026:

- Opening operating NWC was `$(1,136.548)m D`.
- Long-lived operating assets were `$2,497.884m D`, comprising PPE, intangibles and goodwill.
- Other net operating assets were `$190.621m D`.
- Operating invested capital, after separating excess assets, was `$1,551.957m D`.

Management stated on November 5 that cash had remained approximately $1.1 billion, so no unsupported cash movement is imposed between September 30 and November 24. Excess assets equal `$1,100.921m` unrestricted cash less a `$300m J` minimum operating balance, plus `$46.572m` equity-method investments and `$16.186m` other equity/derivative investments. Restricted cash and cash reserved for users are excluded. [DraftKings Q3 update, p. 2](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf); [2026 Q3 Form 10-Q, balance sheet and Notes 5–6](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

Book leverage is distorted by cumulative losses and treasury-stock purchases. Principal debt of `$2,236.000m` divided by principal debt plus `$179.636m` book equity produces `L = 92.563615%`. The model nevertheless applies the prescribed `L × net investment`; the no-new-borrowing sensitivity shows the effect of not extending that capital structure.

### Terminal economics

DraftKings’ FY2025 historical GAAP ROIC was `−1.0634% D`: `$(15.817)m` operating income divided by opening invested capital of `$1,265.000m` debt plus `$1,010.626m` equity less `$788.287m` cash.

| ID | `r` | Historical ROIC | Terminal `R` | Period-11 NOPAT reinvested, `g/R` |
|---|---:|---:|---:|---:|
| A | 9.3200% | −1.0634% | 15.8400% | 18.9394% |
| B | 9.3200% | −1.0634% | 20.0000% | 15.0000% |
| C | 9.3200% | −1.0634% | 9.3200% | 32.1888% |
| D | 9.3200% | −1.0634% | 14.2700% | 21.0231% |

`g = 3.00% J`. This is below the approximately 4% nominal combination of the Federal Reserve participants’ 2% longer-run real-GDP and 2% PCE-inflation medians. [Federal Reserve, September 2026 Summary of Economic Projections, Figure 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).

## A — Core compounding

Period-1 core revenue uses management’s `$6.85bn` FY2027 midpoint, but FY2027 Predictions revenue is reduced from `$700m` guidance to `$250m J`, consistent with this outcome’s smaller-adjunct cause. The resulting period-1 revenue is `$7,034.1m`. The 6% EBIT margin corresponds to approximately `$1.07bn` of EBITDA before SBC and D&A, below management’s `$1.2bn` core adjusted-EBITDA midpoint after allowing for Predictions costs and central items.

### Revenue and normalized income schedule

| P | End | Sports | iGaming | Other | Predictions | Revenue | Cash op. expense | SBC | D&A | EBIT | Interest | Cash tax | Normalized NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 4,379.7 | 2,129.7 | 300.0 | 224.7 | 7,034.1 | 5,964.9 | 316.5 | 330.6 | 422.0 | 75.1 | 0.0 | 346.9 |
| 2 | 2028-11-24 | 4,686.3 | 2,342.7 | 306.0 | 269.6 | 7,604.6 | 6,197.7 | 304.2 | 342.2 | 760.5 | 143.6 | 19.6 | 597.3 |
| 3 | 2029-11-24 | 4,967.5 | 2,553.5 | 312.1 | 310.0 | 8,143.2 | 6,449.4 | 285.0 | 350.2 | 1,058.6 | 140.2 | 49.6 | 868.8 |
| 4 | 2030-11-24 | 5,215.9 | 2,757.8 | 319.9 | 341.0 | 8,634.6 | 6,778.2 | 284.9 | 362.7 | 1,208.8 | 137.7 | 57.8 | 1,013.3 |
| 5 | 2031-11-24 | 5,450.6 | 2,950.9 | 329.5 | 368.3 | 9,099.3 | 7,079.2 | 282.1 | 373.1 | 1,364.9 | 135.6 | 66.4 | 1,162.9 |
| 6 | 2032-11-24 | 5,668.6 | 3,127.9 | 339.4 | 390.4 | 9,526.3 | 7,344.8 | 276.3 | 381.1 | 1,524.2 | 134.0 | 150.2 | 1,240.0 |
| 7 | 2033-11-24 | 5,884.0 | 3,284.3 | 349.6 | 409.9 | 9,927.8 | 7,624.6 | 278.0 | 387.2 | 1,638.1 | 132.6 | 406.5 | 1,099.0 |
| 8 | 2034-11-24 | 6,095.8 | 3,432.1 | 360.1 | 426.3 | 10,314.3 | 7,890.5 | 278.5 | 391.9 | 1,753.4 | 132.1 | 437.8 | 1,183.6 |
| 9 | 2035-11-24 | 6,303.1 | 3,569.4 | 370.9 | 441.3 | 10,684.6 | 8,152.4 | 277.8 | 384.6 | 1,869.8 | 132.4 | 469.1 | 1,268.3 |
| 10 | 2036-11-24 | 6,504.8 | 3,694.3 | 382.0 | 454.5 | 11,035.6 | 8,387.1 | 275.9 | 386.2 | 1,986.4 | 134.0 | 500.1 | 1,352.3 |

### Owner cash flow and operating balance sheet

| P | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | PV | Operating IC | Debt | Owner operating capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 70.3 | 433.1 | 175.9 | 348.7 | 322.8 | 321.0 | 293.6 | 1,900.7 | 2,558.8 | −658.1 |
| 2 | 76.0 | 19.0 | 182.5 | −64.7 | −59.8 | 602.1 | 503.8 | 1,836.0 | 2,499.0 | −662.9 |
| 3 | 81.4 | 33.0 | 187.3 | −48.5 | −44.9 | 872.4 | 667.8 | 1,787.6 | 2,454.1 | −666.5 |
| 4 | 86.3 | 47.0 | 190.0 | −39.3 | −36.4 | 1,016.2 | 711.5 | 1,748.2 | 2,417.7 | −669.4 |
| 5 | 91.0 | 58.5 | 191.1 | −32.5 | −30.1 | 1,165.3 | 746.3 | 1,715.7 | 2,387.6 | −671.9 |
| 6 | 95.3 | 69.6 | 190.5 | −25.6 | −23.7 | 1,241.9 | 727.6 | 1,690.1 | 2,363.9 | −673.8 |
| 7 | 99.3 | 79.2 | 198.6 | −10.1 | −9.4 | 1,099.7 | 589.4 | 1,679.9 | 2,354.5 | −674.5 |
| 8 | 103.1 | 87.7 | 206.3 | 5.2 | 4.8 | 1,183.2 | 580.0 | 1,685.1 | 2,359.3 | −674.1 |
| 9 | 106.8 | 95.7 | 213.7 | 31.6 | 29.3 | 1,266.0 | 567.7 | 1,716.7 | 2,388.5 | −671.8 |
| 10 | 110.4 | 103.3 | 220.7 | 48.2 | 44.6 | 1,348.7 | 553.2 | 1,764.9 | 2,433.1 | −668.2 |

Period-10 revenue growth is 3.29% and EBIT margin is 18%. Period 11 has `$1,493.581m` NOPAT, `$1,393.929m` normalized NI, `$282.875m` net investment and `$261.839m` net borrowing. Owner cash flow is `$1,372.893m`, producing a `$21,722.997m` terminal value.

`$5,941.037m` explicit PV + `$8,910.940m` terminal PV + `$863.679m` excess assets = `$15,715.656m`, or **$28.816 per share**. The unfloored and floored values are identical.

## B — Exchange breakout

Period 1 uses management’s full FY2027 midpoint: `$6.85bn` core revenue and `$700m` Predictions revenue. Its 3% EBIT margin is close to the conversion of management’s `$900m` consolidated adjusted-EBITDA midpoint after forecast SBC and D&A. Predictions’ faster growth and margin expansion depend on the outcome-specific DKeX liquidity moat.

### Revenue and normalized income schedule

| P | End | Sports | iGaming | Other | Predictions | Revenue | Cash op. expense | SBC | D&A | EBIT | Interest | Cash tax | Normalized NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 4,379.7 | 2,129.7 | 300.0 | 629.0 | 7,438.5 | 6,493.8 | 349.6 | 371.9 | 223.2 | 75.1 | 0.0 | 148.0 |
| 2 | 2028-11-24 | 4,686.3 | 2,342.7 | 309.0 | 880.7 | 8,218.7 | 6,805.1 | 353.4 | 402.7 | 657.5 | 142.8 | 3.4 | 511.4 |
| 3 | 2029-11-24 | 4,967.5 | 2,553.5 | 318.3 | 1,144.9 | 8,984.2 | 7,043.6 | 341.4 | 431.2 | 1,167.9 | 143.8 | 55.3 | 968.8 |
| 4 | 2030-11-24 | 5,215.9 | 2,757.8 | 327.8 | 1,396.7 | 9,698.2 | 7,448.2 | 339.4 | 455.8 | 1,454.7 | 146.4 | 70.6 | 1,237.7 |
| 5 | 2031-11-24 | 5,450.6 | 2,950.9 | 337.7 | 1,620.2 | 10,359.3 | 7,800.6 | 331.5 | 466.2 | 1,761.1 | 149.4 | 87.0 | 1,524.7 |
| 6 | 2032-11-24 | 5,668.6 | 3,127.9 | 347.8 | 1,814.6 | 10,958.9 | 8,131.5 | 328.8 | 471.2 | 2,027.4 | 152.5 | 372.7 | 1,502.2 |
| 7 | 2033-11-24 | 5,884.0 | 3,284.3 | 358.2 | 1,977.9 | 11,504.5 | 8,455.8 | 322.1 | 483.2 | 2,243.4 | 155.8 | 563.7 | 1,524.0 |
| 8 | 2034-11-24 | 6,089.9 | 3,432.1 | 369.0 | 2,116.4 | 12,007.4 | 8,789.4 | 324.2 | 492.3 | 2,401.5 | 158.8 | 605.5 | 1,637.1 |
| 9 | 2035-11-24 | 6,290.9 | 3,569.4 | 380.0 | 2,222.2 | 12,462.6 | 9,097.7 | 324.0 | 486.0 | 2,554.8 | 161.9 | 646.1 | 1,746.8 |
| 10 | 2036-11-24 | 6,479.6 | 3,694.3 | 391.4 | 2,300.0 | 12,865.4 | 9,353.1 | 321.6 | 488.9 | 2,701.7 | 164.8 | 685.0 | 1,851.9 |

### Owner cash flow and operating balance sheet

| P | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | PV | Operating IC | Debt | Owner operating capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 89.3 | 318.3 | 297.5 | 333.2 | 308.4 | 123.2 | 112.7 | 1,885.1 | 2,544.4 | −659.3 |
| 2 | 98.6 | −3.6 | 328.7 | 21.0 | 19.5 | 509.8 | 426.6 | 1,906.2 | 2,563.9 | −657.7 |
| 3 | 107.8 | 13.3 | 359.4 | 49.2 | 45.6 | 965.1 | 738.7 | 1,955.4 | 2,609.4 | −654.0 |
| 4 | 111.5 | 32.7 | 368.5 | 57.0 | 52.7 | 1,233.4 | 863.6 | 2,012.4 | 2,662.2 | −649.8 |
| 5 | 114.0 | 50.7 | 362.6 | 61.1 | 56.5 | 1,520.1 | 973.6 | 2,073.4 | 2,718.7 | −645.3 |
| 6 | 115.1 | 67.6 | 350.7 | 62.1 | 57.5 | 1,497.5 | 877.4 | 2,135.6 | 2,776.2 | −640.6 |
| 7 | 115.0 | 82.3 | 345.1 | 59.3 | 54.9 | 1,519.5 | 814.4 | 2,194.9 | 2,831.1 | −636.2 |
| 8 | 120.1 | 94.9 | 336.2 | 58.9 | 54.5 | 1,632.8 | 800.4 | 2,253.8 | 2,885.6 | −631.9 |
| 9 | 124.6 | 106.4 | 311.6 | 56.6 | 52.4 | 1,742.6 | 781.5 | 2,310.3 | 2,938.0 | −627.6 |
| 10 | 128.7 | 116.6 | 295.9 | 52.2 | 48.4 | 1,848.1 | 758.1 | 2,362.6 | 2,986.3 | −623.8 |

Period-10 revenue growth is 3.23% and EBIT margin is 21%. Period 11 has `$2,031.432m` NOPAT, `$1,909.122m` normalized NI, `$304.715m` net investment and `$282.055m` net borrowing. Owner cash flow is `$1,886.462m`, producing a `$29,849.084m` terminal value.

`$7,146.978m` explicit PV + `$12,244.323m` terminal PV + `$863.679m` excess assets = `$20,254.980m`, or **$37.139 per share**. The unfloored and floored values are identical.

## C — Promotional treadmill

FY2027 core revenue is reduced to `$6.5bn J` and Predictions to `$500m J`, below management’s ranges because promotions and multi-homing reduce net revenue. Period-1 EBIT margin is −3%, with continued SBC, acquisition spending and supplier/market-maker economics absorbing gross growth.

### Revenue and normalized income schedule

| P | End | Sports | iGaming | Other | Predictions | Revenue | Cash op. expense | SBC | D&A | EBIT | Interest | Cash tax | Normalized NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 4,200.0 | 1,994.9 | 300.0 | 449.3 | 6,944.2 | 6,479.0 | 347.2 | 326.4 | −208.3 | 75.1 | 0.0 | −283.5 |
| 2 | 2028-11-24 | 4,368.0 | 2,114.6 | 307.5 | 516.7 | 7,306.8 | 6,620.0 | 350.7 | 336.1 | 0.0 | 152.4 | 0.0 | −152.4 |
| 3 | 2029-11-24 | 4,520.9 | 2,220.4 | 315.2 | 568.4 | 7,624.8 | 6,709.8 | 343.1 | 343.1 | 228.7 | 151.6 | 0.0 | 77.1 |
| 4 | 2030-11-24 | 4,656.5 | 2,320.3 | 323.1 | 613.9 | 7,913.7 | 6,908.7 | 340.3 | 348.2 | 316.5 | 151.7 | 0.0 | 164.9 |
| 5 | 2031-11-24 | 4,796.2 | 2,413.1 | 332.8 | 650.7 | 8,192.7 | 7,094.9 | 335.9 | 352.3 | 409.6 | 151.8 | 0.0 | 257.8 |
| 6 | 2032-11-24 | 4,930.5 | 2,497.5 | 342.7 | 683.2 | 8,454.0 | 7,253.5 | 338.2 | 355.1 | 507.2 | 151.9 | 13.8 | 341.5 |
| 7 | 2033-11-24 | 5,068.5 | 2,572.5 | 353.0 | 710.5 | 8,704.6 | 7,442.4 | 339.5 | 356.9 | 565.8 | 152.0 | 22.3 | 391.4 |
| 8 | 2034-11-24 | 5,210.5 | 2,649.6 | 363.6 | 735.4 | 8,959.1 | 7,633.2 | 340.4 | 358.4 | 627.1 | 152.5 | 25.6 | 449.0 |
| 9 | 2035-11-24 | 5,356.4 | 2,729.1 | 374.5 | 757.5 | 9,217.5 | 7,825.7 | 331.8 | 368.7 | 691.3 | 153.2 | 29.1 | 509.0 |
| 10 | 2036-11-24 | 5,506.3 | 2,811.0 | 385.8 | 780.2 | 9,483.3 | 8,013.4 | 331.9 | 379.3 | 758.7 | 154.0 | 32.7 | 572.0 |

### Owner cash flow and operating balance sheet

| P | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | PV | Operating IC | Debt | Owner operating capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 55.6 | 581.0 | 208.3 | 518.5 | 480.0 | −322.0 | −294.6 | 2,070.5 | 2,716.0 | −645.5 |
| 2 | 58.5 | 44.1 | 219.2 | −14.4 | −13.3 | −151.3 | −126.6 | 2,056.1 | 2,702.6 | −646.6 |
| 3 | 61.0 | 54.0 | 228.7 | 0.6 | 0.6 | 77.1 | 59.0 | 2,056.7 | 2,703.2 | −646.5 |
| 4 | 67.3 | 61.8 | 221.6 | 2.5 | 2.3 | 164.7 | 115.3 | 2,059.1 | 2,705.5 | −646.3 |
| 5 | 73.7 | 68.0 | 213.0 | 2.4 | 2.3 | 257.7 | 165.0 | 2,061.6 | 2,707.7 | −646.1 |
| 6 | 80.3 | 74.1 | 202.9 | 2.2 | 2.1 | 341.4 | 200.0 | 2,063.8 | 2,709.8 | −646.0 |
| 7 | 87.0 | 79.5 | 200.2 | 9.9 | 9.2 | 390.7 | 209.4 | 2,073.7 | 2,718.9 | −645.2 |
| 8 | 89.6 | 84.5 | 197.1 | 12.8 | 11.9 | 448.0 | 219.6 | 2,086.5 | 2,730.8 | −644.3 |
| 9 | 92.2 | 89.6 | 202.8 | 15.9 | 14.7 | 507.9 | 227.7 | 2,102.4 | 2,745.5 | −643.1 |
| 10 | 94.8 | 94.8 | 208.6 | 19.0 | 17.6 | 570.6 | 234.1 | 2,121.3 | 2,763.0 | −641.7 |

Period-10 revenue growth is 2.88% and EBIT margin is 8%. With no moat protecting excess returns, `R = r`. Period 11 has `$570.440m` NOPAT, `$457.275m` normalized NI, `$183.618m` net investment and `$169.964m` net borrowing. Owner cash flow is `$443.621m`, producing a `$7,019.317m` terminal value.

`$1,008.977m` explicit PV + `$2,879.378m` terminal PV + `$863.679m` excess assets = `$4,752.033m`, or **$8.713 per share**. The unfloored and floored values are identical.

## D — Regulatory reset

FY2027 core revenue is `$6.75bn J` and Predictions revenue `$350m J`. Sports Predictions falls 70% in period 2 and another 20% in period 3. Part of the activity returns to licensed sportsbook/iGaming, but legal, advocacy and impairment-related costs delay margin recovery.

### Revenue and normalized income schedule

| P | End | Sports | iGaming | Other | Predictions | Revenue | Cash op. expense | SBC | D&A | EBIT | Interest | Cash tax | Normalized NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 4,334.8 | 2,084.8 | 300.0 | 314.5 | 7,034.1 | 6,372.9 | 330.6 | 330.6 | 0.0 | 75.1 | 0.0 | −75.1 |
| 2 | 2028-11-24 | 4,681.6 | 2,230.7 | 306.0 | 94.4 | 7,312.7 | 6,369.3 | 314.4 | 336.4 | 292.5 | 154.5 | 0.0 | 138.0 |
| 3 | 2029-11-24 | 4,915.7 | 2,364.6 | 312.1 | 75.5 | 7,667.8 | 6,479.3 | 306.7 | 345.1 | 536.7 | 154.9 | 0.0 | 381.9 |
| 4 | 2030-11-24 | 5,112.3 | 2,482.8 | 319.9 | 79.3 | 7,994.3 | 6,659.2 | 303.8 | 351.7 | 679.5 | 153.6 | 24.1 | 501.9 |
| 5 | 2031-11-24 | 5,291.2 | 2,594.5 | 329.5 | 82.4 | 8,297.7 | 6,812.4 | 298.7 | 356.8 | 829.8 | 152.2 | 36.6 | 641.0 |
| 6 | 2032-11-24 | 5,460.5 | 2,698.3 | 339.4 | 85.7 | 8,584.0 | 6,987.4 | 291.9 | 360.5 | 944.2 | 150.9 | 42.8 | 750.5 |
| 7 | 2033-11-24 | 5,624.3 | 2,792.8 | 349.6 | 88.3 | 8,855.0 | 7,137.1 | 292.2 | 363.1 | 1,062.6 | 149.9 | 49.3 | 863.4 |
| 8 | 2034-11-24 | 5,793.1 | 2,882.1 | 360.1 | 90.9 | 9,126.2 | 7,310.1 | 292.0 | 365.0 | 1,159.0 | 149.0 | 54.5 | 955.5 |
| 9 | 2035-11-24 | 5,966.9 | 2,968.6 | 370.9 | 93.7 | 9,400.0 | 7,482.4 | 291.4 | 366.6 | 1,259.6 | 148.7 | 110.0 | 1,000.9 |
| 10 | 2036-11-24 | 6,145.9 | 3,057.6 | 382.0 | 96.5 | 9,682.0 | 7,668.1 | 290.5 | 367.9 | 1,355.5 | 149.1 | 325.7 | 880.7 |

### Owner cash flow and operating balance sheet

| P | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | PV | Operating IC | Debt | Owner operating capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 70.3 | 573.8 | 246.2 | 559.8 | 518.1 | −116.8 | −106.8 | 2,111.7 | 2,754.1 | −642.4 |
| 2 | 73.1 | 50.8 | 219.4 | 7.0 | 6.4 | 137.5 | 115.0 | 2,118.7 | 2,760.6 | −641.9 |
| 3 | 76.7 | 51.8 | 191.7 | −24.9 | −23.0 | 383.7 | 293.7 | 2,093.8 | 2,737.6 | −643.7 |
| 4 | 79.9 | 60.4 | 183.9 | −27.6 | −25.5 | 503.9 | 352.8 | 2,066.2 | 2,712.0 | −645.8 |
| 5 | 83.0 | 67.8 | 182.5 | −23.5 | −21.7 | 642.8 | 411.7 | 2,042.8 | 2,690.3 | −647.5 |
| 6 | 85.8 | 74.4 | 180.3 | −20.0 | −18.5 | 752.0 | 440.5 | 2,022.7 | 2,671.8 | −649.0 |
| 7 | 88.5 | 80.4 | 177.1 | −17.0 | −15.7 | 864.7 | 463.4 | 2,005.7 | 2,656.0 | −650.3 |
| 8 | 91.3 | 85.8 | 182.5 | −5.4 | −5.0 | 955.9 | 468.6 | 2,000.3 | 2,651.0 | −650.7 |
| 9 | 94.0 | 91.3 | 188.0 | 6.7 | 6.2 | 1,000.4 | 448.6 | 2,007.0 | 2,657.2 | −650.2 |
| 10 | 96.8 | 96.8 | 193.6 | 19.4 | 17.9 | 879.2 | 360.7 | 2,026.3 | 2,675.1 | −648.8 |

Period-10 revenue growth is 3.00% and EBIT margin is 14%. Period 11 has `$1,019.186m` NOPAT, `$909.623m` normalized NI, `$214.265m` net investment and `$198.331m` net borrowing. Owner cash flow is `$893.689m`, producing a `$14,140.654m` terminal value.

`$3,248.260m` explicit PV + `$5,800.605m` terminal PV + `$863.679m` excess assets = `$9,912.544m`, or **$18.176 per share**. The unfloored and floored values are identical.

## E — Balance-sheet restructuring

This is valued through recovery rather than a going-concern DCF. The recovery test gives cash, reserved/restricted cash, receivables, PPE, intangibles, goodwill and investments recovery rates of 100%, 100%, 80%, 40%, 20%, 5% and 70%, respectively; prepaid and other assets receive 10%–30%. All debt, user liabilities, trade claims, leases, tax liabilities and other recorded liabilities are taken at 100%.

| Recovery item | Amount |
|---|---:|
| Haircut asset recovery | $2,102.183 D/J |
| Recorded claims | $4,474.280 S/D |
| Unfloored common recovery | $(2,372.097) D |
| Unfloored value per share | $(4.349) D |
| Floored value per share | **$0.000 D** |

This is favorable to equity because it excludes professional fees, administrative claims and business deterioration before recovery. The asset haircuts are judgments, but the claims exceed recovery by enough that reasonable changes do not reach common equity.

# Material assumptions

| Assumption | Value and outcomes | Evidence |
|---|---|---|
| Period-1 time bridge | 37/365 FY2026 plus 328/365 FY2027; all A–D. | Valuation date and December fiscal year-end; FY2026/27 guidance in DraftKings Q3 update pp. 1–3. D |
| FY2026 vertical starting point | Sportsbook `$4.20bn`, iGaming `$1.95bn`, Other `$0.30bn`, Predictions immaterial; all A–D. J | Totals `$6.45bn`, management’s guidance midpoint. Nine-month filed revenue was Sports `$2.770bn`, iGaming `$1.384bn`, Other `$0.264bn`; Predictions is blended into Sports. [10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). |
| FY2027 outcome starting points | A: core `$6.85bn`, Predictions `$0.25bn`; B: `$6.85bn/$0.70bn`; C: `$6.50bn/$0.50bn`; D: `$6.75bn/$0.35bn`. J | Management guidance: core `$6.7–7.0bn`, Predictions `$0.65–0.75bn`. A, C and D departures implement the weigh-stage outcome causes rather than a different forecast source. |
| Revenue growth paths | By P10, total growth is A 3.29%, B 3.23%, C 2.88%, D 3.00%. Predictions grows fastest in B, remains ancillary in A, remains promotion-dependent in C and contracts 70% then 20% in D. J | Q3 update pp. 1–3: early Predictions volume/customer evidence, core growth, non-sports participation and management’s July 2028 downside case. |
| EBIT margins | A: 6%→18%; B: 3%→21%; C: −3%→8%; D: 0%→14%. J | FY2027 core adjusted-EBITDA guidance is about 18% before D&A and SBC. The January 2026 Damodaran benchmark reports 15.23% after-tax operating margin for Hotel/Gaming and 10.26% for Entertainment, equivalent to approximately 20.86% and 14.05% pre-tax at the model’s 27% tax rate. [Margin/ROIC dataset](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html). |
| SBC | P1 ratios: A 4.5%, B/D 4.7%, C 5.0%; P10: A/B 2.5%, C 3.5%, D 3.0%. It is always expensed and never added back. J | TTM SBC was `$337.085m`, or 5.26% of TTM revenue; `$587.1m` of unrecognized award expense remained. [10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). |
| D&A | P1 4.7%–5.0% of revenue, fading to 3.5%–4.0%. J | TTM D&A was `$303.385m`, or 4.74% of revenue; FY2025 was 4.55%. |
| PPE capex | 0.8%–1.2% of revenue, converging to 1.0%. J | TTM PPE capex was 0.93% of revenue, but FY2025 was 0.25%; the range avoids extrapolating either extreme. |
| Other reinvestment | A 2.5%→2.0%; B 4.0%→2.3%; C 3.0%→2.2%; D 3.5%→2.0%. Includes cash software, licenses and acquisitions. J | TTM other reinvestment was `$173.244m`, 2.70% of revenue. B requires additional DKeX liquidity, surveillance and content investment; D carries early legal/repositioning costs. |
| Working capital | Opening `−$1,136.548m`. Target NWC/revenue moves from −10% to −1% in A, −11% to −2% in B, and −8% to +1% in C/D. J | The balance sheet has substantial user and accrued liabilities; prior cash releases are not treated as a permanent source. User cash is netted against its associated liability. |
| Debt and interest | P1 rate 3.360081%; P2 onward 5.610488%; existing principal refinanced. | P1 rate combines current term-loan coupons and convertible issuance-cost amortization. Thereafter the zero-coupon convertible is refinanced at the weighted 5.54%/5.67% term-loan rate. [10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). D |
| New borrowing | Base uses `L × net investment`, `L = 92.563615%`; all A–D. J/D | Required by the stage, but book leverage is distorted and may exceed lender willingness. The credit facility’s first-lien covenant is 4.5× when tested; the no-borrowing sensitivity is therefore important. |
| Taxes | 27% normalized combined rate; `$0.6bn` pre-2018 and `$3.7bn` post-2017 federal NOL pools. Pre-2018 NOL offsets income fully; post-2017 NOL offsets no more than 80%. Period 11 uses the full 27% rate. D/J | DraftKings disclosed `$4.3bn` federal and `$4.4bn` state NOLs; `$0.6bn` federal expires in 2032–37 and `$3.7bn` does not expire. The company’s Q3 non-GAAP effective rate was 27%. [2025 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); [IRS Form 1120 instructions, NOL deduction](https://www.irs.gov/instructions/i1120). State NOL expiry and Section 382 limitations are not modeled. |
| Long-term growth | `g = 3.00%` in A–D. J | Below the Federal Reserve’s approximately 4% combined longer-run real-growth and inflation medians. |
| Terminal return on new capital | A 15.84%; B 20%; C 9.32%; D 14.27%. J/D | Damodaran January 2026 current ROIC: Hotel/Gaming 15.84%, Entertainment 14.27%, Software (Entertainment) 46.02%. A uses Hotel/Gaming; D uses Entertainment; B’s 20% is an outcome-specific judgment below the software benchmark; C has no qualifying moat and therefore uses `r`. |
| Share count | `498.291090m` current Class A shares plus `47.087m` gross awards = `545.378090m`; held constant. D | [10-Q cover and Note 11](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). The 9.963m convertible shares are excluded because the notes remain debt. This gross-award approach is conservative but does not capture future grants beyond current awards. |
| Minimum operating cash | `$300m`; excess cash `$800.921m`. J/D | Management maintained approximately `$1.1bn` cash through November 5. The company does not disclose cash by jurisdiction, so any trapped foreign cash would reduce value dollar for dollar. |
| Ratio sensitivity | Period 3 is the pre-fade year. The sensitivity holds P3 EBIT margin, SBC, D&A, capex and NWC/revenue ratios through P10; revenue growth and other-reinvestment paths remain unchanged. J | Separates value created by assumed mature-state fade from value already reached by P3. |

## Normalization and limitations

- The forecast excludes the 2026 debt-repurchase gain, investment and warrant remeasurements and equity-method income. It does not automatically add back advocacy or legal spending; those costs remain inside forecast EBIT, especially in D.
- DraftKings reports one segment. Predictions is blended with sportsbook in filed Sports revenue, and no vertical operating income is disclosed. All vertical margins and the Predictions/core split are therefore judgments constrained by consolidated filings.
- The NOL calculation does not model state-by-state expirations, Section 382 annual limits, interest-deduction limits, tax-credit utilization or a future valuation-allowance release. Remaining NOLs after P10 receive no terminal value.
- The book-based 92.56% debt share materially increases base owner cash flow when investment is positive. It is not evidence that lenders will provide that proportion; values without new borrowing are lower.
- Operating-capital equity is negative throughout because debt exceeds separated operating invested capital. It is an accounting financing residual, not the market value of common equity.
- Terminal value supplies approximately 57%–61% of total enterprise-to-equity value before excess assets, making margin, `R`, `L` and `g` central uncertainties.
- The `$300m` operating-cash minimum and classification of investment assets are judgments. No location schedule is available for unrestricted cash.
- Outcome E recovery haircuts have no third-party liquidation appraisal. They are deliberately favorable to common because professional fees are omitted, yet still produce no recovery.

## Source register

All sources were retrieved November 24, 2026.

- **M1 — U.S. Department of the Treasury,** [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). Exact location: November 24, 2026 row, 10-year column, 4.91%.
- **M2 — Aswath Damodaran / NYU Stern,** [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Exact location: “Equity Risk Premiums,” November 1, 2026, trailing 12-month adjusted-payout ERP, 4.41%.
- **M3 — SEC / DraftKings Inc.,** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm), filed November 6, 2026. Exact locations: cover; financial statements pp. 2–6; Notes 5–11 and 13; MD&A pp. 38–50.
- **M4 — DraftKings Inc.,** [Q3 2026 Business Update](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf), November 5, 2026. Exact locations: pp. 1–3, Predictions economics, cash, core performance and FY2026/FY2027 guidance; pp. 6–10, financial statements and non-GAAP reconciliation.
- **M5 — SEC / DraftKings Inc.,** [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm), filed February 13, 2026. Exact locations: financial statements F-1–F-5; debt Note 10; income-tax Note 12, F-34–F-35.
- **M6 — Aswath Damodaran / NYU Stern,** [Margin/ROIC by U.S. sector](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html), data as of January 2026. Exact locations: Entertainment, Hotel/Gaming and Software (Entertainment) rows. This is a broad benchmark based on multiple data services, not a directly comparable digital-gaming peer filing.
- **M7 — Federal Reserve,** [September 16, 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). Exact location: Figure 1, longer-run real-GDP and PCE-inflation medians.
- **M8 — Internal Revenue Service,** [2025 Instructions for Form 1120](https://www.irs.gov/instructions/i1120). Exact location: Net Operating Loss Deduction, pre-2018 NOL and post-2017 80%-of-taxable-income limitation.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 18.0% | Below Hotel/Gaming’s approximately 20.86% pre-tax-equivalent benchmark | National cost/scale, licenses, integrated wallet/data and know-how | 15.84% | Damodaran Hotel/Gaming current ROIC |
| B | 21.0% | Approximately Hotel/Gaming’s 20.86% benchmark; requires higher-margin exchange mix | Core moats plus outcome-dependent DKeX liquidity/market-depth network | 20.00% | Judgment above Hotel/Gaming 15.84% but far below Software (Entertainment) 46.02% |
| C | 8.0% | Below Entertainment’s approximately 14.05% pre-tax-equivalent benchmark | None that protects terminal excess returns | 9.32% | None; `R = r` |
| D | 14.0% | Approximately Entertainment’s 14.05% pre-tax-equivalent benchmark | Core national scale and sportsbook/iGaming licenses; no DKeX moat | 14.27% | Damodaran Entertainment current ROIC |

## Sensitivities

Per-share values; the first two columns change only `r`. “Without new borrowing” sets every forecast and terminal net-borrowing amount to zero. “Ratios held” freezes the stated P3 ratios through P10.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $34.341 | $24.811 | $25.548 | $27.884 |
| B | $44.684 | $31.682 | $33.350 | $34.656 |
| C | $10.480 | $7.439 | $6.364 | $7.549 |
| D | $21.770 | $15.572 | $15.470 | $16.426 |
| E | $0.000 | $0.000 | $0.000 | $0.000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core compounding | 0.35 J | $28.816 D |
| B | Exchange breakout | 0.20 J | $37.139 D |
| C | Promotional treadmill | 0.20 J | $8.713 D |
| D | Regulatory reset | 0.20 J | $18.176 D |
| E | Balance-sheet restructuring | 0.05 J | $0.000 D |
| — | **Probability-weighted fair value before refutation** | **1.00** | **$22.891 D** |