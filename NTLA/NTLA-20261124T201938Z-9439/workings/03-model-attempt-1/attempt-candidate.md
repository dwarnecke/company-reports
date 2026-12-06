# NTLA — Stage 3: Model

**Constants —** `r = 9.32% = 4.91%` nominal 10-year Treasury par yield dated November 24, 2026 [S1] `+ 4.41%` November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP [S2], added as unrounded decimals `0.0491 + 0.0441 = 0.0932`; valuation date `2026-11-24`; diluted shares `146.656668m [D]`; excess assets `$459.489m [D/J]`; `L = 10.89975279% [D]`; units are USD millions except patients, rates and per-share amounts.

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Displayed schedules are rounded to one decimal; valuation uses full decimal precision. Calculations, inputs, the repeated-multiplication discount factors, and the known `100 / 1.10 = 90.9090909091` check are in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261124T201938Z-9439/workings/03-model-dcf.ps1>).

## Conventions and opening adjustments

The share count is 140.358512 million shares outstanding on October 30 plus 6.298156 million unvested RSUs at September 30. Options are excluded, consistently with research’s diluted-count convention. SBC remains an expense and is never added back; the share count is held constant as instructed. [S3]

Excess assets are:

`$614.807m September 30 cash and marketable securities − $63.300m estimated October 1–November 24 owner burn + $7.982m liquid Kyverna investment − $100.000m minimum operating cash = $459.489m.`

The `$63.300m` burn is an estimate, not a reported subsequent cash balance. It is based on the third-quarter expense and noncash run rate over 55 of 92 days. Restricted cash of `$15.404m`, private investments of `$3.515m`, and prepaid assets are excluded. The `$100m` operating reserve is a judgment: twice the preapproval debt covenant minimum and less than one current quarter’s cash operating cost. [S3]

`L` uses principal debt divided by book debt plus book equity:

`$75.000 / ($75.000 + $613.089) = 10.89975279%`.

Cash is not netted from invested capital because doing so would leave a nearly zero denominator and an economically unusable debt share above 100%.

Periods P1–P10 end November 24, 2027–2036. P1 therefore combines the final 37 days of fiscal 2026 and the first 328 days of fiscal 2027. The third-quarter annualized run rates were `$28.7m` collaboration revenue, `$333.4m` R&D and `$184.6m` G&A. P1 collaboration revenue of `$35m` and O1/O2 spending of `$325m` R&D and `$190m` G&A are close to those run rates, with lonvo revenue beginning only after the March 10, 2027 PDUFA date. [S3][S6]

“Net income” below is normalized net income to common after debt interest and modeled cash tax. Income from excess cash and investments is excluded. There are no preferred or minority claims.

Owner cash flow is:

`normalized net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

The operating balance sheet uses `$100m` operating cash, working-capital assets equal to 15% of revenue, working-capital liabilities equal to 7%, rolled PP&E, and separately rolled operating-lease assets and liabilities. “Owner capital” is the balancing claim representing retained and contributed owner funding without new shares. Every check equals zero before rounding.

## O1 — Dual franchise

Lonvo treatments are `40, 220, 450, 650, 650, 580, 500, 430, 380, 388`; starting net revenue is `$1.50m` per treatment, growing 2% annually. Nex treatments are `0, 0, 0, 100, 550, 1,300, 2,300, 3,300, 3,850, 3,925`; economic net revenue starts at `$0.75m` per treatment in P4 and grows 2%. That `$0.75m` is 75% of a `$1.00m` end-customer net-price judgment, reflecting Regeneron’s approximately 25% cost/profit participation. [J; supporting evidence S5–S7]

### Income schedule

| Period | Lonvo rev. | Nex rev. | Collaboration | Total revenue | COGS | R&D | G&A | EBIT | Interest | Cash tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 60.0 | 0.0 | 35.0 | 95.0 | 9.0 | 325.0 | 190.0 | -429.0 | 8.3 | 0.0 | -437.3 |
| P2 | 336.6 | 0.0 | 32.0 | 368.6 | 50.5 | 350.0 | 230.0 | -261.9 | 8.7 | 0.0 | -270.6 |
| P3 | 702.3 | 0.0 | 28.0 | 730.3 | 105.3 | 380.0 | 280.0 | -35.1 | 9.0 | 0.0 | -44.1 |
| P4 | 1,034.7 | 75.0 | 25.0 | 1,134.7 | 166.5 | 420.0 | 360.0 | 188.2 | 9.4 | 8.9 | 169.9 |
| P5 | 1,055.4 | 420.8 | 20.0 | 1,496.1 | 221.4 | 500.0 | 460.0 | 314.7 | 10.0 | 15.2 | 289.5 |
| P6 | 960.6 | 1,014.4 | 18.0 | 1,992.9 | 296.2 | 620.0 | 650.0 | 426.7 | 10.5 | 20.8 | 395.4 |
| P7 | 844.6 | 1,830.6 | 16.0 | 2,691.2 | 401.3 | 780.0 | 850.0 | 659.9 | 11.2 | 32.4 | 616.3 |
| P8 | 740.9 | 2,679.0 | 15.0 | 3,434.9 | 513.0 | 900.0 | 1,020.0 | 1,001.9 | 12.1 | 49.5 | 940.3 |
| P9 | 667.8 | 3,188.0 | 15.0 | 3,870.9 | 578.4 | 1,000.0 | 1,120.0 | 1,172.5 | 13.1 | 191.7 | 967.7 |
| P10 | 695.5 | 3,315.1 | 15.0 | 4,025.7 | 601.6 | 1,040.0 | 1,170.0 | 1,214.1 | 13.7 | 300.1 | 900.3 |

### Owner cash flow and operating balance sheet

| Period | Net income | D&A | Capex | Δ working capital | Other reinvest. | Net borrowing | Owner cash flow | Ending debt | Operating assets | Operating liabilities | Owner capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | -437.3 | 8.0 | 3.0 | 34.7 | 0.0 | 3.2 | -463.8 | 78.2 | 321.2 | 154.7 | 88.3 |
| P2 | -270.6 | 8.0 | 11.1 | 21.9 | 0.0 | 2.7 | -292.8 | 81.0 | 351.3 | 164.8 | 105.5 |
| P3 | -44.1 | 14.6 | 21.9 | 28.9 | 0.0 | 3.9 | -76.3 | 84.9 | 398.8 | 181.1 | 132.8 |
| P4 | 169.9 | 22.7 | 34.0 | 32.4 | 0.0 | 4.8 | 130.9 | 89.7 | 456.8 | 200.4 | 166.7 |
| P5 | 289.5 | 29.9 | 44.9 | 28.9 | 0.0 | 4.8 | 250.4 | 94.5 | 512.0 | 216.7 | 200.8 |
| P6 | 395.4 | 39.9 | 59.8 | 39.7 | 0.0 | 6.5 | 342.2 | 101.0 | 592.5 | 242.5 | 249.0 |
| P7 | 616.3 | 53.8 | 75.4 | 55.9 | 0.0 | 8.4 | 547.3 | 109.4 | 704.7 | 282.4 | 313.0 |
| P8 | 940.3 | 68.7 | 89.3 | 59.5 | 0.0 | 8.7 | 868.9 | 118.1 | 822.9 | 325.4 | 379.3 |
| P9 | 967.7 | 77.4 | 89.0 | 34.9 | 0.0 | 5.1 | 926.3 | 123.2 | 885.9 | 347.0 | 415.8 |
| P10 | 900.3 | 80.5 | 80.5 | 12.4 | 0.0 | 1.3 | 889.3 | 124.5 | 895.1 | 348.8 | 421.8 |

P10 revenue growth is approximately 4.0% and operating margin is 30.16%. P11 revenue is `$4,188.3m`, EBIT `$1,263.1m`, NOPAT `$947.3m`, normalized net income `$937.0m`, net investment `$225.8m`, new borrowing `$24.6m`, and owner cash flow `$735.8m`. Terminal value is `$13,935.5m`; its present value is `$5,716.439m`.

`PV(P1–P10) $1,224.352m + PV(terminal) $5,716.439m + excess assets $459.489m = equity value $7,400.279m`, or **$50.46 per share**, unfloored and floored.

## O2 — HAE franchise

Lonvo treatments are `40, 200, 400, 550, 560, 500, 440, 390, 350, 357`, at the same `$1.50m` starting net price and 2% price growth. Nex has no commercial revenue. The unit curve consumes 3,787 treatments over ten periods—about half of the current 7,500 treated U.S.-adult estimate—then moves toward an incident, newly diagnosed and geographically expanded pool. That transition is a judgment, not established epidemiology. [S5]

### Income schedule

| Period | Lonvo rev. | Nex rev. | Collaboration | Total revenue | COGS | R&D | G&A | EBIT | Interest | Cash tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 60.0 | 0.0 | 35.0 | 95.0 | 9.0 | 325.0 | 190.0 | -429.0 | 8.3 | 0.0 | -437.3 |
| P2 | 306.0 | 0.0 | 32.0 | 338.0 | 45.9 | 300.0 | 220.0 | -227.9 | 8.7 | 0.0 | -236.6 |
| P3 | 624.2 | 0.0 | 28.0 | 652.2 | 93.6 | 260.0 | 260.0 | 38.6 | 8.9 | 1.5 | 28.2 |
| P4 | 875.5 | 0.0 | 25.0 | 900.5 | 131.3 | 220.0 | 310.0 | 239.2 | 9.3 | 11.5 | 218.4 |
| P5 | 909.2 | 0.0 | 20.0 | 929.2 | 136.4 | 180.0 | 350.0 | 262.9 | 9.7 | 12.7 | 240.5 |
| P6 | 828.1 | 0.0 | 18.0 | 846.1 | 124.2 | 160.0 | 330.0 | 231.9 | 9.8 | 11.1 | 210.9 |
| P7 | 743.3 | 0.0 | 16.0 | 759.3 | 111.5 | 150.0 | 300.0 | 197.8 | 9.8 | 9.4 | 178.5 |
| P8 | 672.0 | 0.0 | 15.0 | 687.0 | 100.8 | 145.0 | 280.0 | 161.2 | 9.8 | 7.6 | 143.8 |
| P9 | 615.1 | 0.0 | 15.0 | 630.1 | 92.3 | 140.0 | 260.0 | 137.9 | 9.8 | 6.4 | 121.6 |
| P10 | 640.0 | 0.0 | 15.0 | 655.0 | 96.0 | 140.0 | 255.0 | 164.0 | 9.8 | 7.7 | 146.5 |

### Owner cash flow and operating balance sheet

| Period | Net income | D&A | Capex | Δ working capital | Other reinvest. | Net borrowing | Owner cash flow | Ending debt | Operating assets | Operating liabilities | Owner capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | -437.3 | 8.0 | 3.0 | 34.7 | 0.0 | 3.2 | -463.8 | 78.2 | 321.2 | 154.7 | 88.3 |
| P2 | -236.6 | 8.0 | 10.1 | 19.4 | 0.0 | 2.4 | -255.8 | 80.6 | 345.8 | 162.7 | 102.5 |
| P3 | 28.2 | 13.0 | 19.6 | 25.1 | 0.0 | 3.5 | 0.0 | 84.0 | 385.4 | 175.7 | 125.7 |
| P4 | 218.4 | 18.0 | 27.0 | 19.9 | 0.0 | 3.1 | 192.6 | 87.2 | 417.7 | 184.0 | 146.4 |
| P5 | 240.5 | 18.6 | 27.9 | 2.3 | 0.0 | 1.3 | 230.2 | 88.4 | 417.3 | 177.0 | 151.8 |
| P6 | 210.9 | 16.9 | 25.4 | -6.7 | 0.0 | 0.2 | 209.3 | 88.6 | 399.2 | 162.2 | 148.4 |
| P7 | 178.5 | 15.2 | 21.3 | -6.9 | 0.0 | -0.1 | 179.3 | 88.6 | 378.3 | 147.1 | 142.6 |
| P8 | 143.8 | 13.7 | 17.9 | -5.8 | 0.0 | -0.2 | 145.3 | 88.4 | 357.6 | 133.1 | 136.1 |
| P9 | 121.6 | 12.6 | 14.5 | -4.5 | 0.0 | -0.3 | 124.0 | 88.1 | 336.9 | 120.1 | 128.8 |
| P10 | 146.5 | 13.1 | 13.1 | 2.0 | 0.0 | 0.2 | 144.7 | 88.3 | 326.7 | 112.8 | 125.5 |

P10 revenue growth is approximately 4.0% and operating margin is 25.04%. P11 revenue is `$681.4m`, EBIT `$170.6m`, NOPAT `$128.0m`, normalized net income `$120.6m`, net investment `$30.5m`, borrowing `$3.3m`, and owner cash flow `$93.4m`. Terminal value is `$1,769.5m`; present value is `$725.844m`.

`PV(P1–P10) $48.915m + PV(terminal) $725.844m + excess assets $459.489m = equity value $1,234.248m`, or **$8.42 per share**, unfloored and floored.

## O3 — Unprotected niche

Lonvo treatments are `15, 50, 90, 120, 125, 120, 110, 105, 100, 102`. Starting net revenue is only `$1.00m` per treatment, growing 2%, and COGS is 25% because adverse access, royalties or low-volume manufacturing absorb the formal exclusivity’s benefit. Nex has no commercial revenue. [J]

### Income schedule

| Period | Lonvo rev. | Nex rev. | Collaboration | Total revenue | COGS | R&D | G&A | EBIT | Interest | Cash tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 15.0 | 0.0 | 35.0 | 50.0 | 3.8 | 300.0 | 170.0 | -423.8 | 8.3 | 0.0 | -432.1 |
| P2 | 51.0 | 0.0 | 32.0 | 83.0 | 12.8 | 220.0 | 135.0 | -284.8 | 8.6 | 0.0 | -293.4 |
| P3 | 93.6 | 0.0 | 28.0 | 121.6 | 23.4 | 150.0 | 110.0 | -161.8 | 8.6 | 0.0 | -170.4 |
| P4 | 127.3 | 0.0 | 25.0 | 152.3 | 31.8 | 100.0 | 90.0 | -69.5 | 8.6 | 0.0 | -78.1 |
| P5 | 135.3 | 0.0 | 20.0 | 155.3 | 33.8 | 70.0 | 78.0 | -26.5 | 8.6 | 0.0 | -35.1 |
| P6 | 132.5 | 0.0 | 18.0 | 150.5 | 33.1 | 50.0 | 72.0 | -4.6 | 8.5 | 0.0 | -13.2 |
| P7 | 123.9 | 0.0 | 16.0 | 139.9 | 31.0 | 40.0 | 68.0 | 0.9 | 8.5 | 0.0 | -7.6 |
| P8 | 120.6 | 0.0 | 15.0 | 135.6 | 30.2 | 32.0 | 66.0 | 7.5 | 8.4 | 0.0 | -1.0 |
| P9 | 117.2 | 0.0 | 15.0 | 132.2 | 29.3 | 27.0 | 65.0 | 10.9 | 8.4 | 0.1 | 2.4 |
| P10 | 121.9 | 0.0 | 15.0 | 136.9 | 30.5 | 25.0 | 65.0 | 16.4 | 8.3 | 0.4 | 7.7 |

### Owner cash flow and operating balance sheet

| Period | Net income | D&A | Capex | Δ working capital | Other reinvest. | Net borrowing | Owner cash flow | Ending debt | Operating assets | Operating liabilities | Owner capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | -432.1 | 8.0 | 3.0 | 31.1 | 0.0 | 2.8 | -455.3 | 77.8 | 314.4 | 151.5 | 85.1 |
| P2 | -293.4 | 8.0 | 3.0 | 2.6 | 0.0 | -0.3 | -291.3 | 77.6 | 300.4 | 144.8 | 78.0 |
| P3 | -170.4 | 8.0 | 3.6 | 3.1 | 0.0 | -0.1 | -169.3 | 77.4 | 288.2 | 138.5 | 72.3 |
| P4 | -78.1 | 8.0 | 4.6 | 2.5 | 0.0 | -0.1 | -77.2 | 77.3 | 278.9 | 131.7 | 69.8 |
| P5 | -35.1 | 8.0 | 4.7 | 0.2 | 0.0 | -0.3 | -32.3 | 77.0 | 265.3 | 122.9 | 65.4 |
| P6 | -13.2 | 8.0 | 4.5 | -0.4 | 0.0 | -0.4 | -9.7 | 76.6 | 250.6 | 113.5 | 60.5 |
| P7 | -7.6 | 8.0 | 3.9 | -0.8 | 0.0 | -0.5 | -3.2 | 76.0 | 235.0 | 103.8 | 55.1 |
| P8 | -1.0 | 8.0 | 3.5 | -0.3 | 0.0 | -0.5 | 3.3 | 75.5 | 220.3 | 94.5 | 50.3 |
| P9 | 2.4 | 8.0 | 3.0 | -0.3 | 0.0 | -0.6 | 7.0 | 74.9 | 205.8 | 85.3 | 45.6 |
| P10 | 7.7 | 8.0 | 3.0 | 0.4 | 0.0 | -0.5 | 11.8 | 74.4 | 192.5 | 76.6 | 41.5 |

P10 growth is 3.6% and operating margin is 12.00%. With no surviving moat, `R = r = 9.32%`. P11 revenue is `$142.4m`, EBIT `$17.1m`, NOPAT `$12.8m`, normalized net income `$6.6m`, net investment `$5.6m`, borrowing `$0.6m`, and owner cash flow `$1.7m`. Terminal value is only `$31.6m`; present value is `$12.963m`.

`PV(P1–P10) -$862.369m + PV(terminal) $12.963m + excess assets $459.489m = -$389.917m`, or **-$2.66 per share unfloored and $0.00 floored**. Although the outcome remains an operating going concern, its middle case does not repay the capital owners must contribute during the restructuring period.

## O4 — ATTR pivot

Lonvo has no durable revenue. Nex treatments are `0, 0, 0, 0, 200, 750, 1,600, 2,600, 3,300, 3,365`. Economic revenue starts in P5 at `$0.75m` per treatment, growing 2%. This assumes later launch than O1 and that Regeneron retains its approximate 25% economic participation. [J; S6][S7]

### Income schedule

| Period | Lonvo rev. | Nex rev. | Collaboration | Total revenue | COGS | R&D | G&A | EBIT | Interest | Cash tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 0.0 | 0.0 | 35.0 | 35.0 | 0.0 | 340.0 | 180.0 | -485.0 | 8.3 | 0.0 | -493.3 |
| P2 | 0.0 | 0.0 | 32.0 | 32.0 | 0.0 | 320.0 | 120.0 | -408.0 | 8.3 | 0.0 | -416.3 |
| P3 | 0.0 | 0.0 | 28.0 | 28.0 | 0.0 | 300.0 | 100.0 | -372.0 | 8.3 | 0.0 | -380.3 |
| P4 | 0.0 | 0.0 | 25.0 | 25.0 | 0.0 | 300.0 | 110.0 | -385.0 | 8.3 | 0.0 | -393.3 |
| P5 | 0.0 | 150.0 | 20.0 | 170.0 | 25.5 | 330.0 | 180.0 | -365.5 | 8.3 | 0.0 | -373.8 |
| P6 | 0.0 | 573.8 | 18.0 | 591.8 | 97.5 | 420.0 | 300.0 | -225.8 | 8.4 | 0.0 | -234.2 |
| P7 | 0.0 | 1,248.5 | 16.0 | 1,264.5 | 212.2 | 520.0 | 480.0 | 52.2 | 8.9 | 2.2 | 41.2 |
| P8 | 0.0 | 2,069.4 | 15.0 | 2,084.4 | 351.8 | 650.0 | 650.0 | 432.6 | 9.7 | 21.1 | 401.7 |
| P9 | 0.0 | 2,679.0 | 15.0 | 2,694.0 | 455.4 | 720.0 | 720.0 | 798.6 | 10.6 | 39.4 | 748.6 |
| P10 | 0.0 | 2,786.4 | 15.0 | 2,801.4 | 473.7 | 750.0 | 730.0 | 847.7 | 11.3 | 41.8 | 794.6 |

### Owner cash flow and operating balance sheet

| Period | Net income | D&A | Capex | Δ working capital | Other reinvest. | Net borrowing | Owner cash flow | Ending debt | Operating assets | Operating liabilities | Owner capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | -493.3 | 8.0 | 3.0 | 29.9 | 0.0 | 0.0 | -518.2 | 75.0 | 312.2 | 150.5 | 86.7 |
| P2 | -416.3 | 8.0 | 3.0 | -0.2 | 0.0 | 0.0 | -411.1 | 75.0 | 292.7 | 141.2 | 76.5 |
| P3 | -380.3 | 8.0 | 3.0 | -0.3 | 0.0 | 0.0 | -375.0 | 75.0 | 274.2 | 132.0 | 67.2 |
| P4 | -393.3 | 8.0 | 3.0 | -0.2 | 0.0 | 0.0 | -388.1 | 75.0 | 259.8 | 122.8 | 62.0 |
| P5 | -373.8 | 8.0 | 5.1 | 11.6 | 0.0 | 0.9 | -381.6 | 75.9 | 267.5 | 123.9 | 67.7 |
| P6 | -234.2 | 11.8 | 17.8 | 33.7 | 0.0 | 4.3 | -269.6 | 80.3 | 322.7 | 144.4 | 98.0 |
| P7 | 41.2 | 25.3 | 35.4 | 53.8 | 0.0 | 7.0 | -15.8 | 87.2 | 419.7 | 182.5 | 150.0 |
| P8 | 401.7 | 41.7 | 54.2 | 65.6 | 0.0 | 8.5 | 332.2 | 95.8 | 541.2 | 230.9 | 214.5 |
| P9 | 748.6 | 53.9 | 62.0 | 48.8 | 0.0 | 6.2 | 697.9 | 101.9 | 626.7 | 264.6 | 260.2 |
| P10 | 794.6 | 56.0 | 56.0 | 8.6 | 0.0 | 0.9 | 786.9 | 102.9 | 628.8 | 263.1 | 262.9 |

P10 growth is approximately 4.0% and operating margin is 30.26%. P11 revenue is `$2,914.6m`, EBIT `$882.0m`, NOPAT `$661.5m`, normalized net income `$652.9m`, net investment `$157.7m`, borrowing `$17.2m`, and owner cash flow `$512.4m`. Terminal value is `$9,705.3m`; present value is `$3,981.199m`.

`PV(P1–P10) -$988.948m + PV(terminal) $3,981.199m + excess assets $459.489m = equity value $3,451.740m`, or **$23.54 per share**, unfloored and floored. The terminal value exceeds total equity value because the first ten periods require almost `$1.0bn` of present-value owner funding.

## O5 — Restructuring exit

This is valued as a distressed recovery at the end of P2, when the weigh stage says financing could fail during 2028. It is not assigned a going-concern terminal value.

| Recovery item | Amount | Provenance |
|---|---:|---|
| Cash remaining at exit | 50.000 | Judgment; equal to the preapproval liquidity covenant |
| Receivable recovery | 2.000 | Judgment |
| PP&E recovery | 2.800 | Judgment; approximately 20% of September carrying value |
| IP/program sale proceeds | 100.000 | Judgment; no verified bid or process |
| Total recoverable assets | 154.800 | Derived |
| Debt principal | -75.000 | Sourced |
| Contractual debt exit fee | -3.563 | Sourced |
| Accounts payable and accrued claims | -59.327 | Sourced |
| Lease settlement | -78.207 | Judgment; 50% of recorded operating-lease liability |
| Wind-down, severance and required follow-up | -75.000 | Judgment |
| Unfloored end-P2 common recovery | -136.297 | Derived |
| Present value at 9.32% | -114.048 | Derived |
| Unfloored value per share | -0.78 | Derived |
| Floored value per share | **0.00** | Derived |

The security interest covers substantially all assets, including intellectual property, so any IP proceeds first support creditor claims. [S3]

## Material assumptions

| Assumption | Value and outcomes | Evidence and classification |
|---|---|---|
| Period-one construction | P1 ends November 24, 2027; collaboration revenue `$35m` in every going concern. O1/O2 P1 R&D/G&A are `$325m/$190m`; O3 `$300m/$170m`; O4 `$340m/$180m`. | Q3 annualized collaboration, R&D and G&A were `$28.7m`, `$333.4m` and `$184.6m`; commercial infrastructure was deployed for a planned Q1 2027 launch. Values are judgments anchored to the latest run rate. [S3][S6] |
| Collaboration revenue | `$35, 32, 28, 25, 20, 18, 16, 15, 15, 15m`, all going concerns. | Nine-month 2026 collaboration revenue was `$29.870m`, predominantly Regeneron. No perpetual growth is attributed to present collaboration work. [S3] |
| Lonvo net price | `$1.50m` in O1/O2; `$1.00m` in O3; 2% annual growth. | Intellia has disclosed no price. The values are judgments against its own estimate of `$641,000` annual LTP cost and more than `$6m` of ten-year cost. `$1.50m` equals about 2.3 years of cited LTP cost, not a company price forecast. [S5] |
| Lonvo adoption | O1 4,288; O2 3,787; O3 937 cumulative treatments in P1–P10. | Intellia estimates about 7,500 treated U.S. adults, approximately 65% on LTP. HAELO showed strong efficacy and rapid recruitment, but management acknowledges payer and treatment-site friction. Unit curves are judgments. [S5][S6] |
| Nex economic price and share | `$1.00m` end-customer net-price judgment; 75% Intellia economic share gives `$0.75m` modeled revenue at launch. | Regeneron bears approximately 25% of worldwide development costs and commercial profits. No nex price is disclosed. [S6] |
| Nex adoption | O1 launch P4 and 3,925 P10 treatments; O4 launch P5 and 3,365 P10 treatments. | MAGNITUDE targets about 1,200 ATTR-CM patients; MAGNITUDE-2 enrollment exceeded 60. Alnylam’s TTR franchise generated `$2.487bn` in 2025 and Attruby generated `$362.4m` in its first full calendar year, demonstrating commercial demand but not nex uptake. [S6][S7] |
| Product COGS | 15% O1/O2, 25% O3, 17% O4. | No Intellia commercial COGS or manufacturing yield is disclosed. Ratios are judgments; O3 carries explicit royalty/access and low-volume penalties. |
| R&D, G&A and SBC | Expense paths are shown in the schedules. SBC remains embedded in R&D/G&A and is not added back. | Q3 SBC was `$14.396m`; nine-month SBC was `$45.950m`. Intellia already includes SBC within R&D and G&A. [S3] |
| Working capital | Assets 15% and operating liabilities 7% of revenue; opening NWC `-$27.087m`; therefore steady NWC is 8% of revenue. | Opening amount is derived from September receivables, prepaid current assets, accounts payable and accruals. Product-era ratios are judgments because Intellia has no commercial history. [S3] |
| Capex and D&A | Capex is the greater of `$3m` or 3% of revenue, fading to 2%; D&A is the greater of `$8m` or 2% of revenue. | TTM capex was only `$2.902m`, reflecting outsourced manufacturing and leased facilities. January 2026 U.S. pharmaceuticals had 1.12% net capex/sales. The higher launch-period ratio is a judgment. [S3][S8] |
| Other reinvestment | Zero in every going concern. | Intellia had no material capitalized software/R&D or acquisition program. The possible `$100m` Rewrite regulatory milestone was described as uncertain and not probable at September 30; excluding it is conservative only if the milestone is never triggered by a successful modeled program. [S3] |
| Taxes | 25% mature blended rate; opening federal NOL `$1,671.3m`; losses add to NOLs, and post-2017 NOL use is limited to 80% of positive taxable income. Terminal income uses the full 25% rate. | Federal statutory rate is 21%; Intellia reported state-tax effects, federal NOLs of `$1,671.3m`, state NOLs of `$1,678.0m`, and a full valuation allowance. Tax credits are excluded. The 25% blend is a judgment. [S4] |
| Residual NOLs | P10 balances are zero O1, `$1,260.2m` O2, `$2,693.6m` O3 and `$2,290.2m` O4. No post-P10 finite tax-shield asset is added. | This is deliberately conservative because ownership changes may limit tax attributes and the required terminal formula needs a sustainable tax rate. It understates O2–O4 if those NOLs remain usable. [S4] |
| Debt cost and capacity | 11.1% interest on opening debt. O1/O2 total debt capped at `$270m`; O3 at `$150m`; O4 receives no new borrowing until P5 and is then capped at `$150m`. | The existing loan’s effective rate was 11.1%. The facility includes `$75m` initial debt, a `$75m` approval tranche and three `$40m` revenue tranches; the equity-conditioned and uncommitted tranches are excluded. O4 financing after P4 is judgmental outside capital. [S3] |
| Leases and other liabilities | Operating leases are operating, not financing. Recorded ROU assets and lease liabilities run down through the operating balance sheet. No pension liability was reported. | September ROU asset was `$212.489m`; operating-lease liability was `$156.413m`; undiscounted payments were `$270.753m`. [S3] |
| Terminal growth | `g = (1.02 × 1.02) − 1 = 4.04%`. | Derived from the Federal Reserve September 2026 longer-run medians of 2.0% real GDP growth and 2.0% PCE inflation. [S9] |
| Terminal margin | O1 30.16%, O2 25.04%, O3 12.00%, O4 30.26%. | January 2026 U.S. pharmaceutical unadjusted operating margin was 29.54%; biotechnology was 8.97%. O1/O4 converge near pharmaceuticals; O2 is discounted for single-product scale; O3 lies closer to biotechnology. [S8] |
| Return on new capital | O1/O2/O4 `R = 16.95%`; O3 `R = r = 9.32%`. | Weigh assigns surviving outcome-dependent moats only to O1/O2/O4. The moat-case benchmark is January 2026 U.S. pharmaceuticals’ 16.95% lease-and-R&D-adjusted after-tax ROIC. [S8] |
| Historical ROIC | `-$439.692m` normalized TTM EBIT divided by `$679.7415m` average book debt plus equity = **-64.69%**. | Derived from research’s normalized TTM EBIT and the December 2025/September 2026 balance sheets. It is not evidence of mature economics. [S3] |
| Ratio-hold sensitivity | O1/O2/O3 hold P7 margin, capex/revenue, D&A/revenue and working-capital ratios through P10 and the terminal; O4 holds P8 ratios. | Judgment identifying the last pre-fade year after commercial scale first appears. |
| Owner funding | All negative owner cash flows are charged at `r`; no shares are issued. | Required modeling convention. In reality, O3/O4 would probably issue equity or surrender partner economics, so the constant-share presentation is not a financing forecast. |

### Limitations

- Lonvo price, gross-to-net deductions, manufacturing cost, payer contracts, treatment capacity and completed commercial doses are undisclosed. The lonvo price and unit paths are therefore central judgments.
- Nex pivotal clinical outcomes, approval timing, HLA risk mitigation and price are unresolved. O1 and O4 values should not be interpreted as asset-specific success probabilities; those probabilities remain in the weigh stage.
- One-time treatments deplete prevalent pools. The P9–P10 stabilization assumes newly diagnosed patients, geographic expansion and label expansion can replace the declining backlog.
- Terminal value supplies 77% of O1 equity value and 59% of O2 equity value. In O4 it exceeds total equity value because the explicit forecast has negative present value. O4 is consequently especially sensitive to timing and terminal economics.
- The balance sheet is an operating-capital roll, not a forecast of every GAAP account. Owner capital is a balancing claim consistent with the instruction that owners fund shortfalls without issuing shares.
- September financial assets are adjusted by estimated rather than reported post-quarter burn. The Kyverna stake remains at its September carrying value.
- The model excludes residual post-P10 NOL tax shields, private-investment recoveries, unproven pipeline programs, acquisitions and contingent Rewrite payments.
- All outcome probabilities are retained unchanged from the weigh stage.

### Sources

All sources were retrieved November 24, 2026.

- **[S1] U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates, 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Exact location: November 24, 2026 row, 10-year column, 4.91%.
- **[S2] Aswath Damodaran, NYU Stern, [Damodaran Online Home Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Exact location: “Equity Risk Premiums,” November 1, 2026 trailing-12-month adjusted-payout ERP, 4.41%.
- **[S3] Intellia Therapeutics, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), SEC EDGAR.** Exact locations: balance sheet p.3; statements of operations p.4; cash flow p.6; Notes 8–11, investments, leases, debt and SBC; Item 2, lonvo and nex clinical programs; debt covenants and tranche terms.
- **[S4] Intellia Therapeutics, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), SEC EDGAR.** Exact location: Note 13, Income Taxes, pp. F-17–F-19; statutory rate, NOLs, credits, valuation allowance, 80% limitation and Section 382 risk.
- **[S5] Intellia Therapeutics, [“Readying Lonvo-z for Patients with HAE,” Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1652130/000119312526460948/ntla-ex99_1.htm), November 12, 2026.** Exact locations: slides 29–33, exposure and durability; slides 45–60, patient population, cost and preference research; slides 62–70, payer and treatment-site execution.
- **[S6] Intellia Therapeutics, 2026 Form 10-Q,** exact locations: Item 2, HAELO results and PDUFA date, pp.23–24; MAGNITUDE/MAGNITUDE-2 design, hepatic event, HLA analysis and Regeneron economics, pp.24–25.
- **[S7] Peer filings:** Alnylam Pharmaceuticals, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1178670/000162828026007497/alny-20251231.htm), Item 7 pp.82–83, `$2.487bn` TTR revenue; BridgeBio Pharma, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1743881/000174388126000009/bbio-20251231.htm), Business p.11 and Item 7 p.128, `$362.4m` Attruby revenue; BioCryst Pharmaceuticals, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/882796/000162828026012240/bcrx-20251231.htm), Item 7 revenue table, `$601.839m` Orladeyo revenue.
- **[S8] Aswath Damodaran, NYU Stern, January 2026 U.S. sector datasets:** [Operating and Net Margins](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html), Drugs (Biotechnology) and Drugs (Pharmaceutical) rows; [Return on Capital](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), same rows; [Capital Expenditures](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/capex.html), same rows.
- **[S9] Federal Reserve, [September 16, 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).** Exact location: Table 1, longer-run median real GDP growth and PCE inflation, both 2.0%.

## Persistence

`r = 9.32%`; historical normalized book ROIC is `-64.69%`. The percentage in parentheses after `R` is the period-11 share of NOPAT reinvested, `g/R`.

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 30.16% | U.S. pharmaceuticals 29.54% unadjusted operating margin | Outcome-dependent lonvo/nex regulatory, product-IP, CMC and commercial-network protection | 16.95% (23.83% reinvested) | U.S. pharmaceuticals 16.95% lease-and-R&D-adjusted after-tax ROIC |
| O2 | 25.04% | U.S. pharmaceuticals 29.54%, discounted for single-product scale | Narrow, outcome-dependent lonvo-specific regulatory/IP and know-how protection | 16.95% (23.83%) | U.S. pharmaceuticals 16.95% adjusted after-tax ROIC |
| O3 | 12.00% | Between U.S. biotechnology 8.97% and pharmaceuticals 29.54% | None | 9.32% (43.35%) | None; `R = r` |
| O4 | 30.26% | U.S. pharmaceuticals 29.54% | Outcome-dependent nex-specific regulatory/IP, safety-selection and CMC protection | 16.95% (23.83%) | U.S. pharmaceuticals 16.95% adjusted after-tax ROIC |

## Sensitivities

Values are floored at zero. O3’s unfloored values are respectively `-$2.77`, `-$2.56`, `-$2.69` and `-$3.25`. “Ratios held” means P7 ratios for O1–O3 and P8 ratios for O4.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $65.12 | $40.56 | $49.23 | $41.49 |
| O2 | $10.39 | $7.06 | $8.27 | $8.75 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $33.24 | $17.12 | $22.67 | $13.38 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 0.20 | $50.46 |
| O2 | HAE franchise | 0.35 | $8.42 |
| O3 | Unprotected niche | 0.20 | $0.00 |
| O4 | ATTR pivot | 0.15 | $23.54 |
| O5 | Restructuring exit | 0.10 | $0.00 |
| PW | Probability-weighted value | 1.00 | **$16.57** |