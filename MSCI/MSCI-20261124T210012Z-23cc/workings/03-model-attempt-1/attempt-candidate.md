**Constants —** `r = 0.0492 + 0.0441 = 0.0933` (9.3300%): 4.9200% nominal 10-year par yield on November 23, 2026 from the [U.S. Treasury daily yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 23 row, 10-year column; plus 4.4100% implied US equity premium on November 1, 2026, trailing 12 months with adjusted payout, from [Aswath Damodaran’s ERP page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026”; both retrieved November 24, 2026, added as decimals without intermediate rounding [S/D]. Valuation date: November 24, 2026 [shell]. Diluted shares: 72.3 million [S]. Excess assets: $0 [D/J]. Debt share `L`: 46.6526% [D]. Units: USD millions except percentages and per-share values.

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Forecast schedules are derived from sourced starting figures and the judgment assumptions disclosed below. The complete rerunnable calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261124T210012Z-23cc/workings/03-model-dcf.ps1). It uses decimal arithmetic, repeated discount-factor division, verifies that $100 discounted one year at 10% is $90.909090909, confirms probabilities sum to 1.00, and checks every projected balance sheet to zero.

## Forecast construction and valuation-date adjustments

Period 1 is November 25, 2026 through November 24, 2027. Period 10 ends November 24, 2036. Cash flows occur at period end.

MSCI does not guide revenue. Period 1 therefore uses 37 days at the September 2026 annualized segment run rates and 328 days at each outcome’s next-year path. September run rates were Index $2,082.7 million, Analytics $793.5 million, Sustainability and Climate $384.8 million, and Private Assets $310.9 million. MSCI defines run rate as the annualized recurring value expected from current contracts, with asset-linked fees based on point-in-time assets or volumes. ([MSCI, “Financial Results for Third Quarter and Nine Months 2026,”](https://ir.msci.com/static-files/fc5d70a6-e877-44e2-8774-61c68e0230ab) pp. 1–4 and run-rate definition pp. 7–8; retrieved November 24, 2026.)

The September 30 balance sheet is adjusted to the valuation date as follows:

- Reported cash was $261.0 million, including $3.6 million restricted cash. MSCI’s stated minimum global operating balance is $225–$275 million; the model uses the $250 million midpoint. Reported excess was therefore only $7.4 million. ([MSCI Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), balance sheet p. 4 and liquidity p. 40; retrieved November 24, 2026.) [S/D/J]
- MSCI disclosed $627.2 million of repurchases during Q3 and through October 19, versus $552.3 million in Q3, implying $74.9 million after September 30. It also declared a $2.05 dividend payable November 27 to November 13 holders. Using 71.5 million actual shares gives a $146.575 million payable. A November 24 buyer is not entitled to that dividend. ([MSCI Q3 earnings release](https://ir.msci.com/static-files/fc5d70a6-e877-44e2-8774-61c68e0230ab), pp. 1 and 4; [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), Note 12 p. 23; retrieved November 24, 2026.) [S/D]
- Because post-quarter operating cash and borrowing were not disclosed, the model conservatively applies the $7.4 million excess first and treats the remaining $214.075 million of known capital actions as added debt. Opening forecast debt is consequently $6,930.975 million and forecast cash is $253.6 million. This deliberately gives no credit for undisclosed October-November operating cash. [J]
- Excess assets are zero, and interest income is removed from the forecast. [D/J]
- The required 72.3 million diluted Q3 weighted-average shares remain constant. Known repurchases reduce cash but not modeled shares, making the treatment conservative and complying with the instruction to hold research’s diluted count constant. [J]

GAAP equity is negative because of cumulative repurchases. Unadjusted book invested capital is only $3,439.5 million, making debt/invested capital 195.29%, which is not an economically usable financing share. The model restores treasury shares at cost:

`adjusted invested capital = 6,716.9 debt − 3,016.4 equity deficit + 10,958.2 treasury shares at cost − 261.0 cash = 14,397.7`

Thus `L = 6,716.9 / 14,397.7 = 46.6526%`. All components come from MSCI’s September 30 balance sheet. ([MSCI Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), pp. 4 and 15–16; retrieved November 24, 2026.) [S/D]

Owner cash flow is:

`normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`

SBC remains an operating expense and is never added back.

## O1 — Durable core, probability 0.55

### Segment, income and owner-cash-flow schedule

| Period | Index | Analytics | S&C | Private | Revenue | EBIT | EBIT margin | Interest | Tax | Net income | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,232.4 | 843.4 | 395.2 | 333.3 | 3,804.3 | 2,103.1 | 55.3% | 311.9 | 335.8 | 1,455.3 | 1,488.2 |
| 2 | 2,422.2 | 902.5 | 411.0 | 359.9 | 4,095.5 | 2,273.8 | 55.5% | 327.9 | 364.9 | 1,581.1 | 1,619.8 |
| 3 | 2,616.0 | 961.1 | 427.4 | 386.9 | 4,391.4 | 2,448.0 | 55.7% | 343.4 | 394.6 | 1,710.0 | 1,748.6 |
| 4 | 2,812.2 | 1,018.8 | 444.5 | 414.0 | 4,689.4 | 2,626.0 | 56.0% | 347.6 | 427.2 | 1,851.2 | 1,884.1 |
| 5 | 3,009.0 | 1,074.8 | 461.4 | 440.9 | 4,986.1 | 2,804.3 | 56.2% | 352.0 | 459.8 | 1,992.5 | 2,025.6 |
| 6 | 3,204.6 | 1,128.6 | 478.9 | 467.4 | 5,279.4 | 2,981.5 | 56.5% | 356.3 | 492.2 | 2,133.0 | 2,166.2 |
| 7 | 3,396.9 | 1,182.7 | 497.1 | 493.1 | 5,569.8 | 3,157.2 | 56.7% | 360.5 | 524.4 | 2,272.3 | 2,305.8 |
| 8 | 3,583.7 | 1,235.9 | 516.0 | 517.7 | 5,853.4 | 3,329.2 | 56.9% | 364.7 | 555.8 | 2,408.6 | 2,442.1 |
| 9 | 3,762.9 | 1,287.9 | 535.6 | 541.0 | 6,127.4 | 3,495.8 | 57.1% | 368.9 | 586.3 | 2,540.6 | 2,573.8 |
| 10 | 3,932.2 | 1,339.4 | 556.0 | 563.7 | 6,391.3 | 3,655.8 | 57.2% | 373.0 | 615.5 | 2,667.3 | 2,700.3 |

### Reinvestment and financing schedule

Positive working-capital investment is a cash use; negative net borrowing is debt repayment.

| Period | SBC included in expense | D&A | PP&E capex | Working-capital investment | Other reinvestment | Net borrowing | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 137.0 | 213.0 | 45.7 | (46.5) | 152.2 | (28.8) | 6,902.2 |
| 2 | 145.4 | 227.3 | 49.1 | (58.3) | 163.8 | (33.9) | 6,868.3 |
| 3 | 153.7 | 241.5 | 52.7 | (59.2) | 175.7 | (33.8) | 6,834.6 |
| 4 | 160.8 | 251.2 | 54.9 | (46.2) | 180.9 | (28.7) | 6,805.8 |
| 5 | 167.4 | 260.0 | 57.0 | (44.2) | 185.2 | (28.9) | 6,776.9 |
| 6 | 173.5 | 267.7 | 58.8 | (41.9) | 188.6 | (29.0) | 6,747.8 |
| 7 | 179.0 | 274.5 | 60.5 | (39.7) | 191.0 | (29.3) | 6,718.6 |
| 8 | 184.0 | 280.1 | 61.9 | (36.8) | 192.3 | (29.2) | 6,689.3 |
| 9 | 188.2 | 284.5 | 63.0 | (33.4) | 192.6 | (29.0) | 6,660.3 |
| 10 | 191.7 | 287.6 | 63.9 | (30.0) | 191.7 | (28.9) | 6,631.4 |

### Operating balance sheet

“Other net” combines operating lease right-of-use assets and liabilities, deferred taxes and other non-current operating items. `Check = net operating assets + cash − debt − equity`.

| Period | NWC | PP&E | Intangibles and goodwill | Other net | Net operating assets | Cash | Debt | Equity plug | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (760.9) | 116.2 | 3,914.6 | (69.5) | 3,200.4 | 253.6 | 6,902.2 | (3,448.2) | 0.0 |
| 2 | (819.1) | 134.6 | 3,881.8 | (69.5) | 3,127.8 | 253.6 | 6,868.3 | (3,486.9) | 0.0 |
| 3 | (878.3) | 154.4 | 3,848.9 | (69.5) | 3,055.5 | 253.6 | 6,834.6 | (3,525.5) | 0.0 |
| 4 | (924.5) | 174.2 | 3,813.7 | (69.5) | 2,993.9 | 253.6 | 6,805.8 | (3,558.4) | 0.0 |
| 5 | (968.7) | 193.8 | 3,776.3 | (69.5) | 2,931.8 | 253.6 | 6,776.9 | (3,591.5) | 0.0 |
| 6 | (1,010.6) | 213.0 | 3,736.7 | (69.5) | 2,869.6 | 253.6 | 6,747.8 | (3,624.7) | 0.0 |
| 7 | (1,050.3) | 231.7 | 3,694.9 | (69.5) | 2,806.8 | 253.6 | 6,718.6 | (3,658.1) | 0.0 |
| 8 | (1,087.1) | 249.7 | 3,651.0 | (69.5) | 2,744.1 | 253.6 | 6,689.3 | (3,691.6) | 0.0 |
| 9 | (1,120.4) | 266.7 | 3,605.1 | (69.5) | 2,681.9 | 253.6 | 6,660.3 | (3,724.8) | 0.0 |
| 10 | (1,150.4) | 282.7 | 3,557.1 | (69.5) | 2,619.9 | 253.6 | 6,631.4 | (3,757.9) | 0.0 |

### O1 terminal bridge and value

Period 11 revenue is $6,634.170 million; EBIT $3,794.716 million; NOPAT $3,083.207 million; and net income to common $2,781.479 million. With `R=15.00%`, period-11 reinvestment is `3.8% / 15.0% = 25.33%` of NOPAT, or $781.079 million. Terminal owner cash flow is $2,364.794 million.

| Component | Value |
|---|---:|
| PV of periods 1–10 | 12,629.457 |
| Terminal value | 42,762.999 |
| PV of terminal value | 17,525.672 |
| Excess assets | 0 |
| Equity value | 30,155.129 |
| Unfloored value/share | $417.08 |
| Floored value/share | **$417.08** |

The value is supported by continued Index and Analytics barriers but assumes management reinvests rather than pursuing material near-term margin expansion.

## O2 — Data platform, probability 0.20

### Segment, income and owner-cash-flow schedule

| Period | Index | Analytics | S&C | Private | Revenue | EBIT | EBIT margin | Interest | Tax | Net income | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,251.1 | 850.5 | 405.5 | 352.8 | 3,860.0 | 2,116.9 | 54.8% | 311.9 | 338.4 | 1,466.5 | 1,445.8 |
| 2 | 2,465.0 | 927.1 | 433.9 | 409.3 | 4,235.3 | 2,330.6 | 55.0% | 330.1 | 375.1 | 1,625.4 | 1,625.9 |
| 3 | 2,686.9 | 1,005.9 | 462.1 | 470.6 | 4,625.5 | 2,554.5 | 55.2% | 347.4 | 413.8 | 1,793.2 | 1,798.9 |
| 4 | 2,915.2 | 1,086.4 | 489.9 | 531.8 | 5,023.3 | 2,788.4 | 55.5% | 353.1 | 456.6 | 1,978.7 | 1,970.4 |
| 5 | 3,148.5 | 1,167.8 | 516.8 | 590.3 | 5,423.4 | 3,029.3 | 55.9% | 359.5 | 500.6 | 2,169.2 | 2,161.7 |
| 6 | 3,368.8 | 1,243.8 | 542.7 | 643.5 | 5,798.7 | 3,260.8 | 56.2% | 365.8 | 542.8 | 2,352.2 | 2,343.3 |
| 7 | 3,587.8 | 1,318.4 | 568.7 | 691.7 | 6,166.6 | 3,493.1 | 56.6% | 372.1 | 585.2 | 2,535.8 | 2,528.2 |
| 8 | 3,803.1 | 1,390.9 | 594.3 | 736.7 | 6,525.0 | 3,723.9 | 57.1% | 378.5 | 627.3 | 2,718.2 | 2,712.5 |
| 9 | 4,012.3 | 1,460.4 | 619.3 | 777.2 | 6,869.1 | 3,950.7 | 57.5% | 384.7 | 668.6 | 2,897.3 | 2,893.7 |
| 10 | 4,204.8 | 1,526.2 | 644.0 | 816.1 | 7,191.1 | 4,166.0 | 57.9% | 390.9 | 707.8 | 3,067.3 | 3,065.7 |

### Reinvestment and financing schedule

| Period | SBC included in expense | D&A | PP&E capex | Working-capital investment | Other reinvestment | Net borrowing | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 146.7 | 223.9 | 50.2 | (57.6) | 270.2 | 18.1 | 6,949.1 |
| 2 | 160.9 | 245.6 | 55.1 | (96.2) | 285.9 | (0.4) | 6,948.7 |
| 3 | 175.8 | 268.3 | 60.1 | (103.1) | 300.7 | (5.0) | 6,943.7 |
| 4 | 186.6 | 284.2 | 63.9 | (76.4) | 312.2 | 7.2 | 6,951.0 |
| 5 | 196.8 | 299.1 | 67.4 | (75.7) | 321.5 | 6.6 | 6,957.6 |
| 6 | 205.4 | 311.5 | 70.4 | (69.5) | 327.2 | 7.8 | 6,965.4 |
| 7 | 213.2 | 322.4 | 73.1 | (66.9) | 330.4 | 6.6 | 6,972.0 |
| 8 | 220.0 | 331.8 | 75.5 | (63.9) | 330.9 | 5.0 | 6,977.0 |
| 9 | 225.7 | 339.5 | 77.5 | (60.0) | 328.7 | 3.1 | 6,980.1 |
| 10 | 230.1 | 345.2 | 79.1 | (54.6) | 323.6 | 1.4 | 6,981.5 |

### Operating balance sheet

| Period | NWC | PP&E | Intangibles and goodwill | Other net | Net operating assets | Cash | Debt | Equity plug | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (772.0) | 120.3 | 4,022.2 | (69.5) | 3,301.0 | 253.6 | 6,949.1 | (3,394.5) | 0.0 |
| 2 | (868.2) | 143.6 | 4,094.2 | (69.5) | 3,300.1 | 253.6 | 6,948.7 | (3,395.0) | 0.0 |
| 3 | (971.4) | 169.1 | 4,161.2 | (69.5) | 3,289.4 | 253.6 | 6,943.7 | (3,400.7) | 0.0 |
| 4 | (1,047.7) | 195.3 | 4,226.9 | (69.5) | 3,304.9 | 253.6 | 6,951.0 | (3,392.4) | 0.0 |
| 5 | (1,123.4) | 222.0 | 4,290.0 | (69.5) | 3,319.1 | 253.6 | 6,957.6 | (3,384.9) | 0.0 |
| 6 | (1,192.9) | 248.9 | 4,349.3 | (69.5) | 3,335.8 | 253.6 | 6,965.4 | (3,375.9) | 0.0 |
| 7 | (1,259.8) | 275.8 | 4,403.5 | (69.5) | 3,350.0 | 253.6 | 6,972.0 | (3,368.4) | 0.0 |
| 8 | (1,323.6) | 302.3 | 4,451.5 | (69.5) | 3,360.7 | 253.6 | 6,977.0 | (3,362.7) | 0.0 |
| 9 | (1,383.6) | 328.3 | 4,492.2 | (69.5) | 3,367.4 | 253.6 | 6,980.1 | (3,359.1) | 0.0 |
| 10 | (1,438.2) | 353.5 | 4,524.5 | (69.5) | 3,370.3 | 253.6 | 6,981.5 | (3,357.5) | 0.0 |

### O2 terminal bridge and value

Period 11 revenue is $7,464.345 million; EBIT $4,324.269 million; NOPAT $3,513.469 million; and net income $3,195.812 million. With `R=18.00%`, period-11 reinvestment is 21.11% of NOPAT, or $741.732 million. Terminal owner cash flow is $2,800.117 million.

| Component | Value |
|---|---:|
| PV of periods 1–10 | 13,430.136 |
| Terminal value | 50,635.031 |
| PV of terminal value | 20,751.887 |
| Excess assets | 0 |
| Equity value | 34,182.024 |
| Unfloored value/share | $472.78 |
| Floored value/share | **$472.78** |

The upside over O1 comes from Private Assets becoming a scalable data standard, not merely from using higher growth assumptions for the same core business.

## O3 — Moat erosion, probability 0.20

### Segment, income and owner-cash-flow schedule

| Period | Index | Analytics | S&C | Private | Revenue | EBIT | EBIT margin | Interest | Tax | Net income | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,120.1 | 800.6 | 371.0 | 316.5 | 3,608.2 | 1,802.6 | 50.0% | 346.5 | 273.0 | 1,183.0 | 932.0 |
| 2 | 2,120.1 | 784.6 | 352.4 | 316.5 | 3,573.7 | 1,694.0 | 47.4% | 351.6 | 251.7 | 1,090.7 | 880.4 |
| 3 | 2,141.3 | 784.6 | 341.8 | 319.7 | 3,587.5 | 1,606.4 | 44.8% | 356.3 | 234.4 | 1,015.7 | 831.7 |
| 4 | 2,184.2 | 792.5 | 338.4 | 326.0 | 3,641.1 | 1,634.8 | 44.9% | 349.3 | 241.0 | 1,044.4 | 882.8 |
| 5 | 2,249.7 | 808.3 | 341.8 | 335.8 | 3,735.6 | 1,680.7 | 45.0% | 341.4 | 251.1 | 1,088.2 | 921.8 |
| 6 | 2,328.4 | 832.6 | 348.6 | 347.6 | 3,857.2 | 1,737.7 | 45.1% | 332.5 | 263.5 | 1,141.7 | 967.0 |
| 7 | 2,416.9 | 861.7 | 357.4 | 360.8 | 3,996.8 | 1,802.6 | 45.1% | 322.7 | 277.5 | 1,202.4 | 1,016.8 |
| 8 | 2,513.6 | 894.4 | 368.1 | 375.2 | 4,151.3 | 1,873.9 | 45.1% | 311.8 | 292.9 | 1,269.2 | 1,071.0 |
| 9 | 2,614.1 | 928.4 | 379.9 | 390.2 | 4,312.7 | 1,948.1 | 45.2% | 299.7 | 309.1 | 1,339.4 | 1,126.7 |
| 10 | 2,718.7 | 963.7 | 393.2 | 405.8 | 4,481.4 | 2,025.6 | 45.2% | 286.4 | 326.1 | 1,413.1 | 1,185.2 |

### Reinvestment and financing schedule

| Period | SBC included in expense | D&A | PP&E capex | Working-capital investment | Other reinvestment | Net borrowing | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 126.3 | 209.3 | 36.1 | 64.9 | 126.3 | (233.0) | 6,698.0 |
| 2 | 121.5 | 201.9 | 33.9 | 42.0 | 116.1 | (220.1) | 6,477.9 |
| 3 | 118.4 | 197.3 | 32.3 | 33.5 | 107.6 | (207.9) | 6,270.0 |
| 4 | 118.6 | 195.1 | 32.8 | (3.4) | 106.6 | (220.7) | 6,049.3 |
| 5 | 120.1 | 194.8 | 33.6 | (9.7) | 106.7 | (230.5) | 5,818.8 |
| 6 | 122.3 | 195.6 | 34.7 | (13.6) | 107.5 | (241.8) | 5,577.1 |
| 7 | 125.0 | 197.0 | 36.0 | (16.0) | 108.5 | (254.2) | 5,322.9 |
| 8 | 128.1 | 198.7 | 37.4 | (17.9) | 109.7 | (267.7) | 5,055.1 |
| 9 | 131.2 | 200.2 | 38.8 | (18.5) | 110.9 | (281.7) | 4,773.4 |
| 10 | 134.4 | 201.7 | 40.3 | (19.2) | 112.0 | (296.3) | 4,477.1 |

### Operating balance sheet

| Period | NWC | PP&E | Intangibles and goodwill | Other net | Net operating assets | Cash | Debt | Equity plug | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (649.5) | 108.1 | 3,891.0 | (69.5) | 3,280.1 | 253.6 | 6,698.0 | (3,164.3) | 0.0 |
| 2 | (607.5) | 115.3 | 3,832.0 | (69.5) | 3,270.3 | 253.6 | 6,477.9 | (2,954.0) | 0.0 |
| 3 | (574.0) | 120.6 | 3,769.2 | (69.5) | 3,246.4 | 253.6 | 6,270.0 | (2,770.0) | 0.0 |
| 4 | (577.4) | 126.1 | 3,708.1 | (69.5) | 3,187.3 | 253.6 | 6,049.3 | (2,608.3) | 0.0 |
| 5 | (587.0) | 131.7 | 3,648.1 | (69.5) | 3,123.3 | 253.6 | 5,818.8 | (2,442.0) | 0.0 |
| 6 | (600.6) | 137.5 | 3,588.8 | (69.5) | 3,056.2 | 253.6 | 5,577.1 | (2,267.2) | 0.0 |
| 7 | (616.6) | 143.5 | 3,530.3 | (69.5) | 2,987.7 | 253.6 | 5,322.9 | (2,081.6) | 0.0 |
| 8 | (634.6) | 149.7 | 3,472.5 | (69.5) | 2,918.2 | 253.6 | 5,055.1 | (1,883.4) | 0.0 |
| 9 | (653.1) | 156.2 | 3,415.5 | (69.5) | 2,849.1 | 253.6 | 4,773.4 | (1,670.7) | 0.0 |
| 10 | (672.2) | 162.9 | 3,359.5 | (69.5) | 2,780.7 | 253.6 | 4,477.1 | (1,442.8) | 0.0 |

### O3 terminal bridge and value

Period 11 revenue is $4,651.697 million; EBIT $2,102.527 million; NOPAT $1,708.303 million; and net income $1,490.043 million. With no moat beyond period 10, `R=r=9.33%`. Reinvestment is therefore 40.73% of NOPAT, or $695.772 million. Terminal owner cash flow is $1,118.867 million.

| Component | Value |
|---|---:|
| PV of periods 1–10 | 6,059.451 |
| Terminal value | 20,232.672 |
| PV of terminal value | 8,292.009 |
| Excess assets | 0 |
| Equity value | 14,351.460 |
| Unfloored value/share | $198.50 |
| Floored value/share | **$198.50** |

O3 still has positive value because entrenched products and recurring revenue do not disappear. The loss of a terminal moat instead increases the required reinvestment for growth and sharply reduces the sustainable margin.

## O4 — Trust fracture, probability 0.04

### Segment, income and owner-cash-flow schedule

| Period | Index | Analytics | S&C | Private | Revenue | EBIT | EBIT margin | Interest | Tax | Net income | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,708.4 | 722.2 | 357.1 | 296.9 | 3,084.6 | 855.2 | 27.7% | 415.9 | 82.4 | 357.0 | 158.3 |
| 2 | 1,623.0 | 700.5 | 346.4 | 296.9 | 2,966.8 | 775.6 | 26.1% | 447.9 | 61.4 | 266.2 | 205.0 |
| 3 | 1,623.0 | 700.5 | 346.4 | 299.9 | 2,969.8 | 736.9 | 24.8% | 478.8 | 48.4 | 209.7 | 182.4 |
| 4 | 1,655.4 | 714.5 | 349.9 | 305.9 | 3,025.7 | 821.1 | 27.1% | 480.5 | 63.9 | 276.8 | 286.3 |
| 5 | 1,705.1 | 736.0 | 356.9 | 315.1 | 3,113.0 | 917.1 | 29.5% | 480.2 | 81.9 | 355.0 | 350.0 |
| 6 | 1,764.8 | 761.7 | 367.6 | 326.1 | 3,220.2 | 1,023.1 | 31.8% | 478.7 | 102.1 | 442.3 | 420.1 |
| 7 | 1,831.8 | 790.7 | 380.5 | 338.5 | 3,341.5 | 1,138.6 | 34.1% | 475.8 | 124.3 | 538.5 | 496.7 |
| 8 | 1,905.1 | 822.3 | 394.9 | 352.0 | 3,474.4 | 1,263.9 | 36.4% | 471.3 | 148.6 | 643.9 | 580.3 |
| 9 | 1,981.3 | 855.2 | 409.9 | 366.1 | 3,612.5 | 1,397.3 | 38.7% | 465.1 | 174.8 | 757.4 | 669.5 |
| 10 | 2,060.6 | 889.4 | 425.5 | 380.8 | 3,756.2 | 1,539.3 | 41.0% | 457.0 | 202.9 | 879.3 | 765.3 |

### Reinvestment and financing schedule

| Period | SBC included in expense | D&A | PP&E capex | Working-capital investment | Other reinvestment | Net borrowing | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 108.0 | 185.1 | 30.8 | 220.8 | 92.5 | (39.6) | 6,891.4 |
| 2 | 96.4 | 178.0 | 28.2 | 78.2 | 81.6 | (51.3) | 6,840.2 |
| 3 | 89.1 | 178.2 | 26.7 | 59.0 | 74.2 | (45.6) | 6,794.6 |
| 4 | 89.9 | 177.2 | 27.2 | (6.7) | 75.6 | (71.6) | 6,723.0 |
| 5 | 91.6 | 177.9 | 28.0 | (10.5) | 77.8 | (87.5) | 6,635.5 |
| 6 | 93.8 | 179.4 | 29.0 | (12.9) | 80.5 | (105.0) | 6,530.5 |
| 7 | 96.4 | 181.4 | 30.1 | (14.6) | 83.5 | (124.2) | 6,406.3 |
| 8 | 99.3 | 183.6 | 31.3 | (15.9) | 86.9 | (145.1) | 6,261.2 |
| 9 | 102.2 | 185.8 | 32.5 | (16.6) | 90.3 | (167.4) | 6,093.8 |
| 10 | 105.2 | 187.8 | 33.8 | (17.2) | 93.9 | (191.3) | 5,902.5 |

### Operating balance sheet

| Period | NWC | PP&E | Intangibles and goodwill | Other net | Net operating assets | Cash | Debt | Equity plug | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (493.5) | 106.8 | 3,877.5 | (69.5) | 3,421.3 | 253.6 | 6,891.4 | (3,216.5) | 0.0 |
| 2 | (415.4) | 112.7 | 3,803.3 | (69.5) | 3,431.2 | 253.6 | 6,840.2 | (3,155.3) | 0.0 |
| 3 | (356.4) | 117.2 | 3,721.7 | (69.5) | 3,413.0 | 253.6 | 6,794.6 | (3,128.0) | 0.0 |
| 4 | (363.1) | 121.7 | 3,642.8 | (69.5) | 3,331.9 | 253.6 | 6,723.0 | (3,137.5) | 0.0 |
| 5 | (373.6) | 126.4 | 3,566.1 | (69.5) | 3,249.4 | 253.6 | 6,635.5 | (3,132.5) | 0.0 |
| 6 | (386.4) | 131.2 | 3,491.3 | (69.5) | 3,166.6 | 253.6 | 6,530.5 | (3,110.3) | 0.0 |
| 7 | (401.0) | 136.3 | 3,418.5 | (69.5) | 3,084.3 | 253.6 | 6,406.3 | (3,068.4) | 0.0 |
| 8 | (416.9) | 141.5 | 3,347.8 | (69.5) | 3,002.8 | 253.6 | 6,261.2 | (3,004.8) | 0.0 |
| 9 | (433.5) | 146.9 | 3,279.4 | (69.5) | 2,923.3 | 253.6 | 6,093.8 | (2,917.0) | 0.0 |
| 10 | (450.7) | 152.5 | 3,213.7 | (69.5) | 2,845.9 | 253.6 | 5,902.5 | (2,803.0) | 0.0 |

### O4 terminal bridge and value

Period 11 revenue is $3,898.957 million; EBIT $1,597.801 million; NOPAT $1,298.214 million; and net income $938.530 million. With no terminal moat, `R=r=9.33%`; reinvestment is 40.73% of NOPAT, or $528.747 million. Terminal owner cash flow is $656.457 million.

| Component | Value |
|---|---:|
| PV of periods 1–10 | 2,290.212 |
| Terminal value | 11,870.837 |
| PV of terminal value | 4,865.056 |
| Excess assets | 0 |
| Equity value | 7,155.268 |
| Unfloored value/share | $98.97 |
| Floored value/share | **$98.97** |

The business survives because some contracts, histories and embedded products remain, but remediation costs, lost advance billing, higher refinancing cost and the loss of the trust barrier make the existing debt load much more burdensome.

## O5 — Financial restructuring, probability 0.01

O5 is valued as recovery to the current common claim, not as a DCF owned indefinitely by present shareholders.

The middle-case liquidation cross-check gives no recovery to goodwill, acquired and internally developed intangibles, or lease right-of-use assets. Recoverable reported assets are therefore:

`$5,595.3 assets − $3,047.8 goodwill − $899.1 intangibles − $151.4 ROU assets = $1,497.0`

Against $8,611.7 million of recorded liabilities, unfloored common equity is negative $7,114.7 million, or negative $98.41 per share. The common recovery is floored at **$0**. This is severe: a reorganization might preserve substantial franchise value, but O5 occurs only when that value is transferred to creditors or new money rather than retained by the existing common claim. ([MSCI Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), balance sheet p. 4, goodwill and intangibles Note 6 pp. 14–15, and debt Note 7 pp. 15–16; retrieved November 24, 2026.) [S/D/J]

## Material assumptions

### Revenue paths

Period-1 factors below apply to the September segment run rate for the 328-day next-year portion. Subsequent entries are period 2 through period 10 annual growth rates.

| Outcome | Segment | Period-1 factor | Periods 2–10 growth |
|---|---|---:|---|
| O1 | Index | 1.08 | 8.5%, 8.0%, 7.5%, 7.0%, 6.5%, 6.0%, 5.5%, 5.0%, 4.5% |
| O1 | Analytics | 1.07 | 7.0%, 6.5%, 6.0%, 5.5%, 5.0%, 4.8%, 4.5%, 4.2%, 4.0% |
| O1 | S&C | 1.03 | 4.0%, 4.0%, 4.0%, 3.8%, 3.8%, 3.8%, 3.8%, 3.8%, 3.8% |
| O1 | Private | 1.08 | 8.0%, 7.5%, 7.0%, 6.5%, 6.0%, 5.5%, 5.0%, 4.5%, 4.2% |
| O2 | Index | 1.09 | 9.5%, 9.0%, 8.5%, 8.0%, 7.0%, 6.5%, 6.0%, 5.5%, 4.8% |
| O2 | Analytics | 1.08 | 9.0%, 8.5%, 8.0%, 7.5%, 6.5%, 6.0%, 5.5%, 5.0%, 4.5% |
| O2 | S&C | 1.06 | 7.0%, 6.5%, 6.0%, 5.5%, 5.0%, 4.8%, 4.5%, 4.2%, 4.0% |
| O2 | Private | 1.15 | 16.0%, 15.0%, 13.0%, 11.0%, 9.0%, 7.5%, 6.5%, 5.5%, 5.0% |
| O3 | Index | 1.02 | 0.0%, 1.0%, 2.0%, 3.0%, 3.5%, 3.8%, 4.0%, 4.0%, 4.0% |
| O3 | Analytics | 1.01 | (2.0)%, 0.0%, 1.0%, 2.0%, 3.0%, 3.5%, 3.8%, 3.8%, 3.8% |
| O3 | S&C | 0.96 | (5.0)%, (3.0)%, (1.0)%, 1.0%, 2.0%, 2.5%, 3.0%, 3.2%, 3.5% |
| O3 | Private | 1.02 | 0.0%, 1.0%, 2.0%, 3.0%, 3.5%, 3.8%, 4.0%, 4.0%, 4.0% |
| O4 | Index | 0.80 | (5.0)%, 0.0%, 2.0%, 3.0%, 3.5%, 3.8%, 4.0%, 4.0%, 4.0% |
| O4 | Analytics | 0.90 | (3.0)%, 0.0%, 2.0%, 3.0%, 3.5%, 3.8%, 4.0%, 4.0%, 4.0% |
| O4 | S&C | 0.92 | (3.0)%, 0.0%, 1.0%, 2.0%, 3.0%, 3.5%, 3.8%, 3.8%, 3.8% |
| O4 | Private | 0.95 | 0.0%, 1.0%, 2.0%, 3.0%, 3.5%, 3.8%, 4.0%, 4.0%, 4.0% |

These are judgments implementing the weigh stage’s causal outcomes. Current evidence supporting the starting point is MSCI’s 95.0% total retention, Index organic subscription run-rate growth of 11.7%, Analytics 7.5%, Sustainability 2.4%, and Private Assets 9.2%. ([MSCI Q3 earnings release](https://ir.msci.com/static-files/fc5d70a6-e877-44e2-8774-61c68e0230ab), pp. 1–4; retrieved November 24, 2026.) [S/J]

O2 requires the UBS early-adopter partnership to develop into broad third-party adoption rather than remain a single-client product. ([UBS, “MSCI and UBS announce strategic partnership to bring greater transparency to private markets,”](https://www.ubs.com/global/en/media/display-page-ndp/en-20260709-msci.html) July 9, 2026; retrieved November 24, 2026.) [S/J]

By period 10, consolidated revenue growth is 4.3% in O1, 4.7% in O2, 3.9% in O3 and 4.0% in O4, all within one percentage point of `g`.

### Margins, costs and SBC

The model forecasts segment adjusted-EBITDA margins, then deducts D&A and exceptional costs to reach GAAP operating income. Values are period 1 / period 3, the pre-fade year / period 10.

| Outcome | Index EBITDA margin | Analytics | S&C | Private | D&A/revenue | Exceptional costs/revenue | SBC/revenue |
|---|---|---|---|---|---|---|---|
| O1 | 77.0% / 77.0% / 76.0% | 44.5% / 44.5% / 45.0% | 38.0% / 38.0% / 38.0% | 21.5% / 22.0% / 25.0% | 5.6% / 5.5% / 4.5% | 0% | 3.6% / 3.5% / 3.0% |
| O2 | 77.5% / 78.0% / 77.0% | 44.5% / 45.0% / 47.0% | 38.0% / 39.0% / 42.0% | 18.0% / 20.0% / 35.0% | 5.8% / 5.8% / 4.8% | 0% | 3.8% / 3.8% / 3.2% |
| O3 | 74.0% / 68.0% / 65.0% | 40.0% / 35.0% / 32.0% | 30.0% / 24.0% / 20.0% | 15.0% / 14.0% / 18.0% | 5.8% / 5.5% / 4.5% | 1.0% / 1.5% / 0% | 3.5% / 3.3% / 3.0% |
| O4 | 60.0% / 52.0% / 63.0% | 30.0% / 22.0% / 30.0% | 20.0% / 12.0% / 22.0% | 12.0% / 8.0% / 18.0% | 6.0% / 6.0% / 5.0% | 10.0% / 5.0% / 0% | 3.5% / 3.0% / 2.8% |

MSCI’s Q3 2026 segment adjusted-EBITDA margins were 77.4% Index, 44.9% Analytics, 40.8% Sustainability and 24.8% Private Assets. Consolidated GAAP operating margin was 56.3%. ([MSCI Q3 earnings release](https://ir.msci.com/static-files/fc5d70a6-e877-44e2-8774-61c68e0230ab), pp. 1–4; retrieved November 24, 2026.) [S]

S&P Global’s Indices segment reported a 70% operating margin for both Q3 and nine-month 2026, demonstrating that a high-margin benchmark business can remain durable at comparable scale. ([S&P Global Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/64040/000006404026000058/spgi-20260930.htm), Indices table and discussion pp. 49–50; retrieved November 24, 2026.) [S]

SBC is embedded in the segment margins and is not added to owner cash flow. Its ratio fades only as scale grows; no forecast assumes that employees work without equity compensation. [J]

### Reinvestment and operating balance sheet

| Outcome | PP&E capex/revenue, P1 / P3 / P10 | Other reinvestment/revenue, P1 / P3 / P10 | NWC/revenue, P1 / P3 / P10 |
|---|---|---|---|
| O1 | 1.2% / 1.2% / 1.0% | 4.0% / 4.0% / 3.0% | (20.0)% / (20.0)% / (18.0)% |
| O2 | 1.3% / 1.3% / 1.1% | 7.0% / 6.5% / 4.5% | (20.0)% / (21.0)% / (20.0)% |
| O3 | 1.0% / 0.9% / 0.9% | 3.5% / 3.0% / 2.5% | (18.0)% / (16.0)% / (15.0)% |
| O4 | 1.0% / 0.9% / 0.9% | 3.0% / 2.5% / 2.5% | (16.0)% / (12.0)% / (12.0)% |

Other reinvestment comprises capitalized software, acquisitions and purchased intangible or data assets. PP&E depreciation is 0.75% of revenue; the balance of D&A is applied against intangibles. [J]

MSCI’s TTM PP&E capex was $39.619 million, capitalized software $120.542 million, and acquisitions $174.7 million. Full-year 2026 guidance was $160–$170 million for combined capital expenditures, $195–$205 million D&A, and $1,655–$1,705 million operating cash flow. ([MSCI Q3 earnings release](https://ir.msci.com/static-files/fc5d70a6-e877-44e2-8774-61c68e0230ab), guidance p. 5; [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), cash-flow statement p. 67; retrieved November 24, 2026.) [S]

The period-1 O1 total of $197.9 million for PP&E and other reinvestment exceeds 2026 guidance because the period is mostly 2027 and includes selective acquisitions. O2’s $320.4 million explicitly funds the new data-platform path. O3 is near the current run rate, while O4 stops acquisitions. [D/J]

Reported NWC is highly seasonal because annual billing produces deferred revenue. The model uses a normalized valuation-date opening NWC of `−20% × $3,571.9 million = −$714.38 million`, between September’s less-negative position and the more-negative December balance. This prevents a September quarter-end balance from creating a 14-month working-capital distortion in a November-to-November forecast. The ratio remains a judgment and is a material source of value. [D/J]

### Tax

The model uses an 18.75% normalized tax rate in every going-concern outcome. MSCI’s Q3 effective rate was 18.0%, and 2026 guidance excluding the $88 million entity-restructuring benefit was 18.0%–19.5%. The US federal statutory rate is 21%. MSCI paid $222.268 million of cash tax in 2025 versus $291.951 million of provision, while nine-month 2026 cash tax was $242.7 million. Differences between cash and provision are captured through operating tax balances in working capital rather than a separate tax benefit. ([MSCI Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), Note 10 p. 20 and cash-flow supplement p. 9; [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), Note 12 pp. 88–89 and cash-flow statement p. 67; retrieved November 24, 2026.) [S/J]

Reported loss carryforwards were only $8.176 million of deferred tax assets at December 2025 and do not materially alter the forecast. [S/J]

### Financing and interest

MSCI had $6.760 billion principal debt at September 30: $5.950 billion fixed-rate notes and $810 million under the revolver. Principal maturities are zero through 2028, $1.0 billion in 2029, $1.710 billion in 2030 and $4.050 billion thereafter. The revolver cost 5.3% at September 30. ([MSCI Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), Note 7 pp. 15–16; retrieved November 24, 2026.) [S]

Interest-rate assumptions are period 1 / period 3 / period 10:

- O1 and O2: 4.5% / 5.0% / 5.6%.
- O3: 5.0% / 5.5% / 6.0%.
- O4: 6.0% / 7.0% / 7.5%.

Existing maturities are refinanced. The rising base path reflects replacement of 3.25%–4.00% notes with debt nearer the company’s recent 5.15%–5.25% issuance coupons and 5.3% revolver cost. The O3/O4 increments are judgments for weaker ratings and reduced lender appetite. [S/J]

O1 and O2 borrow or repay `L × net investment`. O3 and O4 borrow no incremental amount and direct 20% of positive pre-financing owner cash flow to debt reduction, implementing the weigh stage’s financing assumptions. In the terminal period, stabilized going concerns return to the fixed `L` capital mix. [J]

### Liability classification

- Senior notes and the revolver are financing liabilities. Interest is charged on opening debt. [S/D]
- Operating leases are operating. Lease expense remains in segment cost, and ROU assets and lease liabilities are netted in “other net”; no lease debt is included in `L`. MSCI reported $173.6 million present-value lease liabilities and $27.3 million nine-month operating lease cash outflow. ([MSCI Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), Note 8 pp. 17–18; retrieved November 24, 2026.) [S]
- Deferred revenue, accounts payable, compensation accruals, tax balances and other operating liabilities are operating and included in NWC or other net assets.
- Pension and other post-retirement amounts are operating; the reported nine-month adjustment was only $0.1 million, so no separate financing liability is modeled. [S/J]
- Contingent acquisition consideration and purchased data or software are other reinvestment when paid. [J]

### Terminal growth, returns and reinvestment

Terminal `g=3.80%` is a judgment based on CBO’s February 2026 projection that real GDP averages 1.8% from 2027–2036 and PCE inflation settles at 2.0%. ([Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036,”](https://www.cbo.gov/publication/62105) Chapter 2, Figures 2-1 and 2-6; retrieved November 24, 2026.) [S/J]

MSCI’s repurchase-adjusted historical ROIC is:

`TTM EBIT $1,910.167 × (1 − 18%) / average adjusted invested capital $13,632.3 = 11.490%`

Unadjusted ROIC is 48.403%, but that result is distorted by negative equity caused by buybacks. [D]

FactSet’s FY2026 GAAP peer ROIC is 18.226%, derived as FY2026 operating income of $699.957 million after its 17.9% tax rate, divided by average 2025–2026 debt-plus-equity-less-cash-and-investments. ([FactSet 2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1013237/000162828026066391/fds-20260831.htm), MD&A “Operating Income and Operating Margin” and “Income Taxes,” and consolidated balance sheets; retrieved November 24, 2026.) [S/D]

| ID | `r` | Past MSCI adjusted ROIC | Terminal `R` | Period-11 NOPAT reinvested `g/R` |
|---|---:|---:|---:|---:|
| O1 | 9.33% | 11.49% | 15.00% | 25.33% |
| O2 | 9.33% | 11.49% | 18.00% | 21.11% |
| O3 | 9.33% | 11.49% | 9.33% | 40.73% |
| O4 | 9.33% | 11.49% | 9.33% | 40.73% |

O1’s 15% is a judgment between MSCI’s repurchase-adjusted historical return and FactSet’s 18.23% peer return. O2 uses 18% only because that outcome establishes an additional private-data network moat. O3 and O4 have no qualifying terminal moat, so `R=r` as required.

## Limitations and evidence disagreements

- MSCI provides segment revenue and adjusted EBITDA, not GAAP segment operating income. The schedules therefore deduct consolidated D&A and event costs after the segment EBITDA build.
- No 2027 guidance exists. Period-1 segment factors are outcome judgments anchored to September run rates, not management forecasts or analyst estimates.
- Current Index results are boosted by high market levels and fund assets. Run rate is not guaranteed revenue because asset-linked fees and renewals can change.
- The post-quarter funding mix is unknown. Assuming no undisclosed operating cash and adding known repurchases and the dividend payable to debt is conservative.
- Holding 72.3 million shares while recognizing post-quarter repurchase cash is also conservative but required by the constant-share rule.
- Working-capital value depends materially on advance billing and the normalized opening ratio.
- Interest-rate paths beyond reported coupons and the revolver rate are judgments.
- O2 does not have direct evidence of mature private-platform margins; the assumed margin emergence is conditional on the outcome occurring.
- FactSet’s 18.23% ROIC is a total-company GAAP peer return, not a directly observed return on MSCI’s future projects.
- Terminal values contribute 58.1% of O1 equity value, 60.7% of O2, 57.8% of O3 and 68.0% of O4, making terminal margin, `R` and `g` material.
- The O5 tangible-liquidation cross-check assigns no value to the data franchise or software. It is useful for common recovery in a failed restructuring, not an estimate of operating asset value.
- No stock price, analyst target, consensus estimate or reverse DCF is used.

## Required end tables

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | 57.20% | MSCI TTM GAAP margin 55.65%; S&P Global Indices 70% in nine-month 2026 | Structural Index coordination and Analytics workflow captivity | 15.00% | Judgment between MSCI adjusted historical ROIC of 11.49% and FactSet GAAP ROIC of 18.23% |
| O2 | 57.93% | Same core benchmarks; mix includes a maturing private-data platform but remains below S&P Indices | Existing moats plus an outcome-dependent private-data network and strategic standard | 18.00% | FactSet FY2026 GAAP ROIC 18.23% |
| O3 | 45.20% | Judgment near S&P Global’s 2025 consolidated 42% margin, with a residual high-margin index franchise | None | 9.33% | None; `R=r` |
| O4 | 40.98% | Judgment near S&P Global’s 2025 consolidated 42% and above FactSet’s FY2026 adjusted 34.5% margin because embedded indexes survive | None | 9.33% | None; `R=r` |

### Sensitivities

The rate sensitivities change only `r`; for outcomes without a terminal moat, `R` also remains equal to the changed `r`. “Without new borrowing” sets explicit-period net borrowing and terminal borrowing to zero while refinancing existing debt. “Ratios held” keeps period-3 segment margins, D&A, capex and NWC ratios through period 10 and the terminal period; other reinvestment follows its base path.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $507.88 | $353.90 | $380.54 | $414.45 |
| O2 | $579.47 | $398.74 | $437.16 | $454.99 |
| O3 | $235.17 | $171.61 | $170.38 | $199.73 |
| O4 | $118.96 | $84.13 | $73.85 | $46.63 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable core | 0.55 | $417.08 |
| O2 | Data platform | 0.20 | $472.78 |
| O3 | Moat erosion | 0.20 | $198.50 |
| O4 | Trust fracture | 0.04 | $98.97 |
| O5 | Financial restructuring | 0.01 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$367.61** |