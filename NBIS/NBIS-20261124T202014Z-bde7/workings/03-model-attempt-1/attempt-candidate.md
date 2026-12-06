`r = 9.3200% [D] = 4.9100% nominal 10-year Treasury [S, 2026-11-24, T1] + 4.4100% implied U.S. ERP [S, 2026-11-01, T2]; valuation date = 2026-11-24 [S, shell]; diluted shares = 323.387949 million [D/J, N1/N3]; excess assets = $7,298.9 million [D/J]; L = 74.8108% [D]; units = USD millions except percentages and per-share values.`

# Nebius Group N.V. — Model

`[S]` means sourced, `[D]` derived, and `[J]` judgment. All forecast and valuation tables are derived. Calculations use decimal arithmetic and repeated-multiplication discount factors in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261124T202014Z-bde7/workings/03-model-dcf.ps1:1). Its check discounts $100 for two years at 10% to $82.644628099174.

Customer prepayments and deferred revenue are operating financing included in working capital. Operating leases are operating because their rent is reflected in EBIT; ROU assets and lease liabilities are netted within operating invested capital. Debt and convertible notes are financing. Restricted cash is trapped. Interest income, ClickHouse revaluation gains and other investment income are excluded from forecast net income because the related assets are valued separately.

## O1 — Integrated platform

This path starts almost exactly at the management-guidance bridge: $11,666.4 million period-1 revenue versus $11,650.3 million derived from the low end of FY2026 guidance and midpoint of FY2027 guidance. It assumes software attachment, owned-site economics and workflow captivity eventually produce a 22% operating margin and a durable moat.

### Revenue and income schedule

| P | End date | Nebius AI | Avride | TripleTen | Eliminations | Revenue | Cash operating cost excluding SBC/D&A | SBC | D&A | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 11,650.0 | 25.0 | 50.0 | (58.6) | 11,666.4 | 7,349.8 | 350.0 | 4,199.9 | (2.0%) | (233.3) | 779.0 | — | (1,012.3) |
| 2 | 2028-11-24 | 16,310.0 | 37.5 | 55.0 | (82.0) | 16,320.5 | 10,037.1 | 408.0 | 5,222.6 | 4.0% | 652.8 | 2,174.0 | — | (1,521.2) |
| 3 | 2029-11-24 | 20,876.8 | 52.5 | 60.5 | (104.9) | 20,884.9 | 12,489.1 | 459.5 | 5,847.8 | 10.0% | 2,088.5 | 2,908.2 | — | (819.7) |
| 4 | 2030-11-24 | 25,052.2 | 68.3 | 65.3 | (125.9) | 25,059.8 | 14,785.3 | 501.2 | 6,014.4 | 15.0% | 3,759.0 | 3,463.4 | 38.0 | 257.6 |
| 5 | 2031-11-24 | 28,810.0 | 85.3 | 69.9 | (144.8) | 28,820.4 | 16,773.5 | 518.8 | 6,052.3 | 19.0% | 5,475.9 | 3,910.2 | 201.8 | 1,363.8 |
| 6 | 2032-11-24 | 31,979.1 | 102.4 | 74.1 | (160.8) | 31,994.8 | 18,653.0 | 543.9 | 6,079.0 | 21.0% | 6,718.9 | 4,276.5 | 314.9 | 2,127.4 |
| 7 | 2033-11-24 | 34,537.4 | 117.7 | 77.8 | (173.7) | 34,559.3 | 20,182.6 | 552.9 | 6,220.7 | 22.0% | 7,603.0 | 4,583.6 | 433.2 | 2,586.3 |
| 8 | 2034-11-24 | 36,782.3 | 129.5 | 81.7 | (185.0) | 36,808.6 | 21,901.1 | 552.1 | 6,257.5 | 22.0% | 8,097.9 | 4,803.9 | 849.8 | 2,444.1 |
| 9 | 2035-11-24 | 38,805.4 | 139.9 | 85.0 | (195.2) | 38,835.1 | 23,301.0 | 582.5 | 6,407.8 | 22.0% | 8,543.7 | 4,969.9 | 922.0 | 2,651.8 |
| 10 | 2036-11-24 | 40,745.6 | 148.3 | 88.4 | (204.9) | 40,777.4 | 24,670.3 | 611.7 | 6,524.4 | 22.0% | 8,971.0 | 5,094.9 | 1,000.0 | 2,876.1 |

SBC is expensed in EBIT and is not added back to owner cash flow.

### Reinvestment and owner cash flow

| P | D&A | Capex | NOWC | Working-capital investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | PV owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,199.9 | 42,500.6 | (10,499.7) | (4,629.8) | 233.3 | 33,904.2 | 25,364.0 | (9,552.5) | 0.914746 | (8,738.1) |
| 2 | 5,222.6 | 24,480.7 | (12,240.4) | (1,740.6) | 326.4 | 17,844.0 | 13,349.2 | (6,015.9) | 0.836760 | (5,033.9) |
| 3 | 5,847.8 | 18,796.4 | (12,113.2) | 127.2 | 417.7 | 13,493.5 | 10,094.6 | (4,218.6) | 0.765422 | (3,229.0) |
| 4 | 6,014.4 | 15,035.9 | (10,775.7) | 1,337.5 | 501.2 | 10,860.2 | 8,124.6 | (2,478.0) | 0.700167 | (1,735.0) |
| 5 | 6,052.3 | 12,969.2 | (9,222.5) | 1,553.2 | 432.3 | 8,902.4 | 6,660.0 | (878.6) | 0.640475 | (562.8) |
| 6 | 6,079.0 | 11,198.2 | (7,358.8) | 1,863.7 | 479.9 | 7,462.8 | 5,583.0 | 247.6 | 0.585871 | 145.1 |
| 7 | 6,220.7 | 9,676.6 | (5,875.1) | 1,483.7 | 414.7 | 5,354.4 | 4,005.6 | 1,237.5 | 0.535923 | 663.2 |
| 8 | 6,257.5 | 8,834.1 | (4,785.1) | 1,090.0 | 368.1 | 4,034.7 | 3,018.4 | 1,427.8 | 0.490234 | 700.0 |
| 9 | 6,407.8 | 8,155.4 | (3,883.5) | 901.6 | 388.4 | 3,037.5 | 2,272.4 | 1,886.6 | 0.448439 | 846.0 |
| 10 | 6,524.4 | 7,747.7 | (3,262.2) | 621.3 | 407.8 | 2,252.4 | 1,685.0 | 2,308.7 | 0.410208 | 947.1 |

### Operating balance sheet

“Owners’ capital” is the accumulated equity-financed portion of operating investment. It is not new shares; forecast share count remains fixed.

| P | NOWC | Fixed/intangible/other operating capital | Operating invested capital | Debt | Owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (10,499.7) | 63,566.0 | 53,066.3 | 39,526.8 | 13,539.5 | — |
| 2 | (12,240.4) | 83,150.6 | 70,910.3 | 52,876.0 | 18,034.3 | — |
| 3 | (12,113.2) | 96,516.9 | 84,403.7 | 62,970.5 | 21,433.2 | — |
| 4 | (10,775.7) | 106,039.7 | 95,263.9 | 71,095.2 | 24,168.8 | — |
| 5 | (9,222.5) | 113,388.9 | 104,166.3 | 77,755.1 | 26,411.2 | — |
| 6 | (7,358.8) | 118,987.9 | 111,629.1 | 83,338.1 | 28,291.0 | — |
| 7 | (5,875.1) | 122,858.6 | 116,983.5 | 87,343.7 | 29,639.8 | — |
| 8 | (4,785.1) | 125,803.3 | 121,018.2 | 90,362.1 | 30,656.1 | — |
| 9 | (3,883.5) | 127,939.2 | 124,055.7 | 92,634.5 | 31,421.2 | — |
| 10 | (3,262.2) | 129,570.3 | 126,308.1 | 94,319.5 | 31,988.6 | — |

### O1 value

Period-11 revenue is $42,424.8 million, NOPAT $6,925.4 million, net investment $1,865.2 million, net borrowing $1,395.4 million and owner cash flow $2,606.4 million. With `R = 15.0000%`, period-11 reinvestment is 26.9333% of NOPAT.

- PV of periods 1–10: **$(15,997.4) million [D]**
- Terminal value: **$49,363.6 million [D]**
- PV of terminal value: **$20,249.3 million [D]**
- Excess assets: **$7,298.9 million [D/J]**
- Equity value, floored and unfloored: **$11,550.8 million [D]**
- Value per share: **$35.72 [D]**

The result is low relative to the operating scale because owners fund five consecutive years of negative owner cash flow and period-10 debt reaches $94.3 billion.

## O2 — Capacity supplier

This path substantially delivers present contracts but lacks terminal customer captivity. Revenue grows, yet recurring hardware investment and financing costs absorb the operating economics.

### Revenue and income schedule

| P | End date | Nebius AI | Avride | TripleTen | Eliminations | Revenue | Cash operating cost excluding SBC/D&A | SBC | D&A | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 11,000.0 | 20.0 | 45.0 | (55.3) | 11,009.7 | 7,046.2 | 330.3 | 4,183.7 | (5.0%) | (550.5) | 849.8 | — | (1,400.3) |
| 2 | 2028-11-24 | 14,300.0 | 28.0 | 47.3 | (71.9) | 14,303.4 | 8,768.0 | 386.2 | 5,149.2 | — | — | 2,390.7 | — | (2,390.7) |
| 3 | 2029-11-24 | 17,160.0 | 36.4 | 49.6 | (86.2) | 17,159.8 | 10,381.7 | 429.0 | 5,662.7 | 4.0% | 686.4 | 3,089.1 | — | (2,402.7) |
| 4 | 2030-11-24 | 19,562.4 | 45.5 | 52.1 | (98.3) | 19,561.7 | 11,873.9 | 449.9 | 5,868.5 | 7.0% | 1,369.3 | 3,566.8 | — | (2,197.4) |
| 5 | 2031-11-24 | 21,518.6 | 54.6 | 54.2 | (108.1) | 21,519.3 | 13,083.7 | 473.4 | 6,025.4 | 9.0% | 1,936.7 | 3,899.3 | — | (1,962.6) |
| 6 | 2032-11-24 | 23,240.1 | 62.8 | 56.3 | (116.8) | 23,242.5 | 14,270.9 | 488.1 | 6,275.5 | 9.5% | 2,208.0 | 4,132.0 | — | (1,924.0) |
| 7 | 2033-11-24 | 24,750.7 | 69.1 | 58.6 | (124.4) | 24,754.0 | 15,595.0 | 495.1 | 6,436.0 | 9.0% | 2,227.9 | 4,284.6 | — | (2,056.8) |
| 8 | 2034-11-24 | 26,112.0 | 74.6 | 60.4 | (131.2) | 26,115.7 | 16,714.1 | 522.3 | 6,659.5 | 8.5% | 2,219.8 | 4,369.0 | — | (2,149.2) |
| 9 | 2035-11-24 | 27,365.4 | 79.1 | 62.2 | (137.5) | 27,369.1 | 17,789.9 | 547.4 | 6,842.3 | 8.0% | 2,189.5 | 4,400.3 | — | (2,210.7) |
| 10 | 2036-11-24 | 28,596.9 | 82.2 | 64.0 | (143.7) | 28,599.4 | 18,732.6 | 572.0 | 7,006.9 | 8.0% | 2,288.0 | 4,406.4 | — | (2,118.4) |

### Reinvestment and owner cash flow

| P | D&A | Capex | NOWC | Working-capital investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | PV owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,183.7 | 42,497.3 | (9,908.7) | (4,038.8) | 55.0 | 34,329.9 | 25,682.5 | (10,047.7) | 0.914746 | (9,191.1) |
| 2 | 5,149.2 | 21,455.1 | (10,727.5) | (818.8) | 71.5 | 15,558.5 | 11,639.5 | (6,309.8) | 0.836760 | (5,279.8) |
| 3 | 5,662.7 | 15,443.8 | (9,952.7) | 774.9 | 85.8 | 10,641.7 | 7,961.2 | (5,083.3) | 0.765422 | (3,890.8) |
| 4 | 5,868.5 | 11,737.0 | (8,411.5) | 1,541.1 | — | 7,409.7 | 5,543.2 | (4,063.9) | 0.700167 | (2,845.4) |
| 5 | 6,025.4 | 9,683.7 | (6,886.2) | 1,525.4 | — | 5,183.6 | 3,877.9 | (3,268.3) | 0.640475 | (2,093.3) |
| 6 | 6,275.5 | 8,134.9 | (5,345.8) | 1,540.4 | — | 3,399.8 | 2,543.4 | (2,780.4) | 0.585871 | (1,628.9) |
| 7 | 6,436.0 | 6,931.1 | (3,960.6) | 1,385.1 | — | 1,880.2 | 1,406.6 | (2,530.4) | 0.535923 | (1,356.1) |
| 8 | 6,659.5 | 6,267.8 | (2,872.7) | 1,087.9 | — | 696.2 | 520.8 | (2,324.5) | 0.490234 | (1,139.6) |
| 9 | 6,842.3 | 6,021.2 | (1,915.8) | 956.9 | — | 135.8 | 101.6 | (2,245.0) | 0.448439 | (1,006.7) |
| 10 | 7,006.9 | 6,005.9 | (1,430.0) | 485.9 | — | (515.1) | (385.4) | (1,988.7) | 0.410208 | (815.8) |

### Operating balance sheet

| P | NOWC | Fixed/intangible/other operating capital | Operating invested capital | Debt | Owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (9,908.7) | 63,400.7 | 53,492.0 | 39,845.3 | 13,646.7 | — |
| 2 | (10,727.5) | 79,778.1 | 69,050.6 | 51,484.7 | 17,565.8 | — |
| 3 | (9,952.7) | 89,645.0 | 79,692.3 | 59,445.9 | 20,246.4 | — |
| 4 | (8,411.5) | 95,513.5 | 87,101.9 | 64,989.1 | 22,112.8 | — |
| 5 | (6,886.2) | 99,171.7 | 92,285.6 | 68,867.0 | 23,418.5 | — |
| 6 | (5,345.8) | 101,031.1 | 95,685.4 | 71,410.4 | 24,274.9 | — |
| 7 | (3,960.6) | 101,526.2 | 97,565.6 | 72,817.0 | 24,748.5 | — |
| 8 | (2,872.7) | 101,134.5 | 98,261.8 | 73,337.9 | 24,923.9 | — |
| 9 | (1,915.8) | 100,313.4 | 98,397.6 | 73,439.5 | 24,958.1 | — |
| 10 | (1,430.0) | 99,312.4 | 97,882.5 | 73,054.1 | 24,828.4 | — |

### O2 value

Period-11 revenue is $29,754.8 million and NOPAT is $1,766.2 million. With no terminal moat, `R = r = 9.3200%`, requiring reinvestment equal to 43.3476% of NOPAT. Period-11 net income remains negative because interest on period-10 debt exceeds EBIT.

- PV of periods 1–10: **$(29,247.5) million [D]**
- Terminal value: **$(41,585.5) million [D]**
- PV of terminal value: **$(17,058.7) million [D]**
- Excess assets: **$7,298.9 million [D/J]**
- Unfloored equity value: **$(39,007.3) million [D]**
- Unfloored value per share: **$(120.62) [D]**
- Floored value per share: **$0.00 [D]**

The outcome remains a going concern operationally, but the modeled common equity is exhausted by reinvestment and financing claims.

## O3 — Buildout stumble

This path assumes persistent delivery and financing difficulties. FY2027-equivalent revenue is approximately 44% below the management-guidance bridge, while already committed construction and equipment still require $22.5 billion of period-1 capex.

### Revenue and income schedule

| P | End date | Nebius AI | Avride | TripleTen | Eliminations | Revenue | Cash operating cost excluding SBC/D&A | SBC | D&A | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 6,500.0 | 10.0 | 35.0 | (32.7) | 6,512.3 | 4,623.7 | 260.5 | 3,256.1 | (25.0%) | (1,628.1) | 1,133.0 | — | (2,761.1) |
| 2 | 2028-11-24 | 5,850.0 | 10.0 | 35.0 | (29.5) | 5,865.5 | 4,164.5 | 234.6 | 3,226.0 | (30.0%) | (1,759.7) | 2,441.2 | — | (4,200.8) |
| 3 | 2029-11-24 | 6,142.5 | 10.5 | 35.0 | (30.9) | 6,157.1 | 3,768.1 | 234.0 | 3,078.5 | (15.0%) | (923.6) | 2,618.5 | — | (3,542.0) |
| 4 | 2030-11-24 | 6,633.9 | 11.0 | 35.7 | (33.4) | 6,647.2 | 3,755.7 | 232.7 | 2,991.2 | (5.0%) | (332.4) | 2,668.5 | — | (3,000.9) |
| 5 | 2031-11-24 | 7,098.3 | 11.6 | 36.4 | (35.7) | 7,110.5 | 4,038.8 | 227.5 | 2,844.2 | — | — | 2,672.1 | — | (2,672.1) |
| 6 | 2032-11-24 | 7,524.2 | 12.2 | 37.1 | (37.9) | 7,535.6 | 4,446.0 | 226.1 | 2,712.8 | 2.0% | 150.7 | 2,674.1 | — | (2,523.4) |
| 7 | 2033-11-24 | 7,900.4 | 12.8 | 37.9 | (39.8) | 7,911.3 | 4,825.9 | 237.3 | 2,610.7 | 3.0% | 237.3 | 2,669.1 | — | (2,431.8) |
| 8 | 2034-11-24 | 8,255.9 | 13.3 | 38.6 | (41.5) | 8,266.3 | 5,207.8 | 248.0 | 2,562.5 | 3.0% | 248.0 | 2,664.6 | — | (2,416.6) |
| 9 | 2035-11-24 | 8,586.1 | 13.8 | 39.4 | (43.2) | 8,596.2 | 5,501.5 | 257.9 | 2,578.8 | 3.0% | 257.9 | 2,655.3 | — | (2,397.5) |
| 10 | 2036-11-24 | 8,886.6 | 14.4 | 40.2 | (44.7) | 8,896.5 | 5,782.7 | 266.9 | 2,580.0 | 3.0% | 266.9 | 2,640.7 | — | (2,373.8) |

### Reinvestment and owner cash flow

| P | D&A | Capex | NOWC | Working-capital investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | PV owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,256.1 | 22,499.9 | (3,256.1) | 2,613.8 | — | 21,857.5 | 16,351.8 | (8,266.8) | 0.914746 | (7,562.1) |
| 2 | 3,226.0 | 4,692.4 | (1,759.7) | 1,496.5 | — | 2,962.9 | 2,216.5 | (4,947.1) | 0.836760 | (4,139.6) |
| 3 | 3,078.5 | 3,078.5 | (923.6) | 836.1 | — | 836.1 | 625.5 | (3,752.7) | 0.765422 | (2,872.4) |
| 4 | 2,991.2 | 2,658.9 | (531.8) | 391.8 | — | 59.4 | 44.5 | (3,015.9) | 0.700167 | (2,111.6) |
| 5 | 2,844.2 | 2,488.7 | (142.2) | 389.6 | — | 34.0 | 25.5 | (2,680.7) | 0.640475 | (1,716.9) |
| 6 | 2,712.8 | 2,411.4 | 75.4 | 217.6 | — | (83.9) | (62.7) | (2,502.3) | 0.585871 | (1,466.0) |
| 7 | 2,610.7 | 2,373.4 | 237.3 | 162.0 | — | (75.4) | (56.4) | (2,412.8) | 0.535923 | (1,293.1) |
| 8 | 2,562.5 | 2,314.6 | 330.7 | 93.3 | — | (154.7) | (115.7) | (2,377.6) | 0.490234 | (1,165.6) |
| 9 | 2,578.8 | 2,235.0 | 429.8 | 99.2 | — | (244.7) | (183.1) | (2,335.8) | 0.448439 | (1,047.5) |
| 10 | 2,580.0 | 2,224.1 | 444.8 | 15.0 | — | (340.8) | (255.0) | (2,287.9) | 0.410208 | (938.5) |

### Operating balance sheet

| P | NOWC | Fixed/intangible/other operating capital | Operating invested capital | Debt | Owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,256.1) | 44,275.8 | 41,019.6 | 30,514.6 | 10,505.0 | — |
| 2 | (1,759.7) | 45,742.2 | 43,982.5 | 32,731.1 | 11,251.4 | — |
| 3 | (923.6) | 45,742.2 | 44,818.6 | 33,356.6 | 11,462.0 | — |
| 4 | (531.8) | 45,409.8 | 44,878.0 | 33,401.1 | 11,476.9 | — |
| 5 | (142.2) | 45,054.3 | 44,912.1 | 33,426.5 | 11,485.5 | — |
| 6 | 75.4 | 44,752.8 | 44,828.2 | 33,363.8 | 11,464.4 | — |
| 7 | 237.3 | 44,515.5 | 44,752.8 | 33,307.4 | 11,445.4 | — |
| 8 | 330.7 | 44,267.5 | 44,598.2 | 33,191.7 | 11,406.5 | — |
| 9 | 429.8 | 43,923.7 | 44,353.5 | 33,008.7 | 11,344.8 | — |
| 10 | 444.8 | 43,567.8 | 44,012.6 | 32,753.7 | 11,259.0 | — |

### O3 value

Period-11 revenue is $9,255.9 million and NOPAT $206.0 million. With no terminal moat, `R = r`; net income remains negative after interest.

- PV of periods 1–10: **$(24,313.2) million [D]**
- Terminal value: **$(44,793.8) million [D]**
- PV of terminal value: **$(18,374.8) million [D]**
- Excess assets: **$7,298.9 million [D/J]**
- Unfloored equity value: **$(35,389.1) million [D]**
- Unfloored value per share: **$(109.43) [D]**
- Floored value per share: **$0.00 [D]**

## O4 — Restructuring

This outcome is valued through a recovery waterfall, not a DCF. Recovery percentages and the $1.5 billion wind-down cost are judgments; book balances are sourced from the latest balance sheet and adjusted for the disclosed October construction advance.

### Asset recovery

| Asset | Book value | Recovery rate [J] | Recovery [D] |
|---|---:|---:|---:|
| Unrestricted cash after disclosed October advance | 7,195.0 | 100% | 7,195.0 |
| Restricted cash | 1,215.5 | 80% | 972.4 |
| Accounts receivable | 4,039.9 | 70% | 2,827.9 |
| Other current operating assets | 843.4 | 25% | 210.9 |
| Property and equipment | 19,341.9 | 35% | 6,769.7 |
| ROU assets | 2,134.3 | 0% | — |
| Non-marketable investments | 1,603.9 | 60% | 962.3 |
| Goodwill and intangibles | 687.6 | 0% | — |
| Other non-current assets, including October advance | 1,643.1 | 20% | 328.6 |
| **Gross recovery** |  |  | **19,266.8** |

### Claims

| Claim | Amount |
|---|---:|
| Debt at contractual/accreted principal | 16,478.0 |
| Accounts payable and accrued liabilities | 779.0 |
| Taxes payable | 68.4 |
| Customer deferred-revenue claims | 9,409.2 |
| Lease liabilities | 1,768.8 |
| Other accrued liabilities | 228.7 |
| Restructuring and wind-down cost [J] | 1,500.0 |
| **Total claims** | **30,232.1** |

Unfloored common recovery is **$(10,965.3) million**, or **$(33.91) per share**. Floored common recovery is **$0.00 per share**. Contract priority, cure costs, liens and whether customer prepayments become claims are not fully disclosed, but no reasonable variation around these midpoint haircuts creates a common recovery before creditors are paid.

## Material assumptions

| Assumption | Value | Outcomes | Evidence and treatment |
|---|---|---|---|
| Discount rate | `0.0491 + 0.0441 = 0.0932`, without intermediate rounding [D] | All | Treasury’s November 24 nominal 10-year par yield was 4.91% [T1]; Damodaran’s November 1 trailing-12-month adjusted-payout ERP was 4.41% [T2]. |
| Long-run growth | 4.0400% [D/J] | O1–O3 | Compounds the Federal Reserve’s 2.0% longer-run real GDP and 2.0% PCE inflation medians: `(1.02 × 1.02) − 1` [F1]. |
| Period-1 guidance bridge | $11,650.3 [D] | Reference for O1–O3 | `($3.0bn FY26 guidance − $1.9621bn 9M revenue) × 37/92 + $12.5bn FY27 midpoint × 328/365`. Management’s actual outlook is $12–13 billion of 2027 revenue, $40–45 billion capex and Q4 pretax breakeven; the separate $17–20 billion figure is expected 2027 customer prepayments [N2]. |
| Period-1 revenue | O1 $11,666.4; O2 $11,009.7; O3 $6,512.3 [J/D] | As stated | O1 approximately meets the bridge; O2 discounts it for delivery and non-recurring revenue risk; O3 assumes sustained commissioning failures. Q3 contained $325 million of non-recurring asset-light revenue [N2]. |
| Nebius AI growth after P1 | O1: 40%, 28%, 20%, 15%, 11%, 8%, 6.5%, 5.5%, 5%; O2: 30%, 20%, 14%, 10%, 8%, 6.5%, 5.5%, 4.8%, 4.5%; O3: −10%, 5%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.5% [J] | As stated | O1 reflects multi-product adoption; O2 competitive capacity growth; O3 retrenchment. P10 growth is within two points of `g` in every case. |
| Avride and TripleTen | Explicit segment schedules above [J] | O1–O3 | Kept small because nine-month 2026 revenue was only $3.2 million and $30.6 million, respectively, and neither has demonstrated distributable profitability [N1]. |
| Operating margins | O1 −2% to 22%; O2 −5% to 8%; O3 −25% to 3% [J] | As stated | Q3 GAAP operating margin was about 5.1%, while adjusted EBITDA excluded SBC and other recurring costs. CoreWeave’s Q3 GAAP and adjusted operating margins were 5.65% and 10.35% [C1]. O1’s terminal margin remains well below Microsoft Intelligent Cloud’s 41.35% [M1]. |
| SBC | O1 3.0% fading to 1.5%; O2 3.0% to 2.0%; O3 4.0% to 3.0% of revenue [J] | As stated | Nebius recorded $196.5 million of SBC in 9M26 [N1]. SBC remains an expense and is never added back. |
| D&A | O1 36% to 16%; O2 38% to 24.5%; O3 50% to 29% of revenue [J] | As stated | Q3 D&A was 36% of revenue. Nebius extended server/network lives from four to five years, reducing 9M26 depreciation by $129.2 million, so O2/O3 retain heavier depreciation [N1/N2]. |
| Capex | P1 O1/O2 approximately $42.5 billion; O3 $22.5 billion; subsequent ratios fade as shown in the script [J/D] | O1–O3 | O1/O2 use management’s $40–45 billion 2027 range midpoint. O3 assumes part of the plan is stopped but substantial committed spending remains [N2]. |
| Working capital | Opening NOWC $(5,869.9); P1 NOWC/revenue −90% O1/O2 and −50% O3, fading to −8%, −5% and +5% [D/J] | O1–O3 | Opening NOWC derives from $4,438.3 million operating current assets less $10,308.2 million operating liabilities. Deferred revenue of $9,409.2 million is operating funding. Management expects large prepayments but warns delivery remains necessary [N1/N2]. |
| Other reinvestment | O1 2% of revenue initially, fading to 1%; O2 0.5% in P1–P3; O3 zero [J] | As stated | TTM acquisition consideration was $618.2 million, but this was unusually acquisition-heavy. O1 retains platform acquisitions; O2 and O3 curtail them [N1]. |
| Debt share | 74.8108% of net investment [D] | O1–O3 | `14,162.8 / (14,162.8 + 12,298.2 − 7,529.5)` using the latest balance sheet. Negative net investment repays debt. Existing debt is refinanced [N1]. |
| Interest rate | O1 5.5%; O2 6.0%; O3 8.0% on opening debt [J] | As stated | Current effective rates range from 3.57% to 7.60%; the initial asset-backed facility was SOFR +2.50%. O3 applies a distress premium [N1/N2]. |
| Tax | 25.8% statutory rate; $140.6 million opening parent-company Dutch NOL [S], then forecast losses [D] | O1–O3 | Dutch losses are indefinite but annual use is capped at €1 million plus 50% of profit above €1 million [N3]. Other-group NOLs are excluded because jurisdictional matching is unknown, making the forecast conservative. Terminal tax ignores finite NOLs. |
| Excess assets | $7,298.9 [D/J] | All | `($7,425.6 cash − $230.6 disclosed October operating advance − $1,500 minimum cash) + $1,603.9 non-marketable investments`. The minimum cash approximates one year of TTM cash operating expense before D&A/SBC. Carrying value may overstate realizable investment value [N1]. |
| Post-balance-sheet cash | Reduce cash by the disclosed $230.6 million October 1 construction-VIE advance; no adjustment for Inferize or Citi [D] | All | Inferize consideration was not yet determined, and the filings disclose facility capacity but not a draw amount. The Citi facility therefore is not assumed drawn [N1/N4]. |
| Lease and liability classification | Operating leases, deferred revenue, AP and taxes operating; notes and term debt financing; restricted cash trapped; Avride SAFE/non-operating accrued liabilities excluded from NOWC [J] | All | Consistent with where the expenses and funding arise in the Q3 statements [N1]. No material pension obligation was disclosed. |
| Past ROIC | −4.0871% [D] | Benchmark | TTM reported EBIT of $(503.5) divided by average Dec-2025/Sep-2026 invested capital. Rapidly deployed, not-yet-productive assets make this an immature rather than steady-state return. |
| O1 terminal return `R` | 15.0000%; reinvestment/NOPAT 26.9333% [J/D] | O1 | O1 alone retains the weigh-stage structural platform/customer-captivity moat. The figure is far below Microsoft’s derived FY2026 company-wide ROIC of 38.73%, recognizing Nebius’s hardware intensity [M1]. |
| O2/O3 terminal return `R` | `R = r = 9.3200%`; reinvestment/NOPAT 43.3476% [rule/D] | O2/O3 | Neither outcome has a moat beyond period 10. |
| Recovery rates | Cash 100%, restricted cash 80%, receivables 70%, PPE 35%, investments 60%, other assets 0–25% [J] | O4 | GPU and data-center assets have resale value but are specialized, installed and potentially liened. Exact collateral priority and asset transferability are unavailable [N1/N4]. |
| Sensitivities | `r ±100 bp`; no new borrowing; or P4 margin/capex/D&A/NOWC ratios held through P10 [D] | O1–O3 | For O2/O3, `R` changes with `r`; O1’s evidence-based 15% `R` remains fixed. Existing debt is refinanced in the no-new-borrowing case. |

### Limitations

- The model values all non-marketable investments at carrying value even though ClickHouse is Level 3 and the exact ownership and preference stacks are unavailable.
- Management does not disclose site-level revenue, capex, power cost, utilization, customer refund schedules or hardware-cohort returns. Segment paths and working-capital ratios are therefore judgments.
- Borrowing at the current `L` produces very high future debt. Management says it will choose among prepayments, asset-backed debt, corporate debt and equity; the stage rules prohibit forecast share issuance, so negative owner cash flows are borne by existing owners.
- The $1.5 billion minimum operating cash balance is based on historical cash operating expense and may be inadequate at the forecast scale.
- Period-10 fixed-capital balances are accounting roll-forwards, not appraised asset values.
- O2 and O3 have negative terminal owner cash flow. Their zero values are equity floors, not claims that operations immediately cease.
- The shareholder letter’s graphic can be misread: narrative lines 95–104 establish that $12–13 billion is 2027 revenue guidance, $40–45 billion is capex, and $17–20 billion is expected prepayments [N2].

## Source register

All sources were retrieved November 24, 2026.

- **T1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** November 24, 2026 row, 10-year column; table header lines 562–568 and row line 793. [Source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **T2 — Aswath Damodaran, NYU Stern, “Equity Risk Premiums.”** Homepage line 13: November 1, 2026 implied ERP, trailing 12 months with adjusted payout. [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- **F1 — Federal Reserve, “Summary of Economic Projections,” September 16, 2026.** Table 1, longer-run median real GDP and PCE inflation, lines 15–26. [Source](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)
- **N1 — Nebius Group N.V., unaudited condensed consolidated financial statements for the nine months ended September 30, 2026.** Balance sheet F-2; operations F-3; cash flows F-6–F-8; accounting estimate F-9–F-10; revenue/deferred revenue F-19–F-21; investments F-22–F-25; PPE and leases F-27–F-28; debt F-30–F-34; equity F-35–F-37; segments F-39–F-40; subsequent events F-41. [SEC filing](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm)
- **N2 — Nebius Group N.V., “Q3 2026 Letter to Shareholders,” Exhibit 99.2, November 12, 2026.** Revenue lines 80–85; costs and five-year life lines 86–94; financing and prepayments lines 95–100; 2026–27 guidance lines 101–104. [SEC filing](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)
- **N3 — Nebius Group N.V., 2025 Form 20-F, filed April 30, 2026.** Note 10, Income Tax, pp. F-40–F-43; statutory rate HTML lines 4246–4249 and NOLs/annual limitation lines 4385–4389. [SEC filing](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm)
- **N4 — Nebius Group N.V., Form 6-K, October 22, 2026.** Credit facility lines 63–73: $3.5 billion capacity, SOFR spread, maturity, covenants and collateral. [SEC filing](https://www.sec.gov/Archives/edgar/data/1513845/000110465926117978/tm2628078d1_6k.htm)
- **C1 — CoreWeave, Inc., “Third Quarter 2026 Results,” Exhibit 99.1, November 10, 2026.** Revenue, GAAP operating income and adjusted operating income lines 9–34. [SEC filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm)
- **M1 — Microsoft Corporation, 2026 Annual Report.** Intelligent Cloud and consolidated operating results lines 503–524; balance sheet lines 848–876; debt lines 1487–1497; tax lines 1514–1557. Microsoft ROIC is derived as after-tax operating income divided by average invested capital after cash and investments. [Annual report](https://www.microsoft.com/investor/reports/ar26/index.html)

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | 22.0% | Microsoft Intelligent Cloud FY2026 GAAP operating margin 41.35%; O1 is discounted for Nebius’s hardware intensity | Structural integrated-platform know-how, workflow captivity and financing/scale loop | 15.0000% | Microsoft FY2026 company-wide derived ROIC 38.73% |
| O2 | 8.0% | CoreWeave Q3 2026 GAAP 5.65%; adjusted 10.35% | None | 9.3200% | None; set equal to `r` |
| O3 | 3.0% | Below CoreWeave’s 5.65% GAAP margin, reflecting damaged utilization and pricing [J] | None | 9.3200% | None; set equal to `r` |

## Sensitivities

Floored per-share values:

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $57.52 | $21.47 | $0.00 | $0.00 |
| O2 | $0.00 | $0.00 | $0.00 | $0.00 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated platform | 0.30 | $35.72 |
| O2 | Capacity supplier | 0.45 | $0.00 |
| O3 | Buildout stumble | 0.20 | $0.00 |
| O4 | Restructuring | 0.05 | $0.00 |
| **Probability-weighted model value** |  | **1.00** | **$10.72** |