`r = 9.33% = 4.92%` nominal 10-year Treasury on November 23, 2026 [S] + `4.41%` November 1, 2026 U.S. implied ERP, trailing 12 months with adjusted payout [S], added as decimals without rounding; valuation date `November 24, 2026` [S]; diluted shares `389.0 million` [J]; excess assets `$4,766.98 million` [D]; debt share `L = 47.627174%` [D]; units are USD millions except per-share amounts. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/23/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Aswath Damodaran, Equity Risk Premium update, 11/1/2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 24, 2026.

# Adobe Inc. — Model Stage

`[S]` means sourced, `[D]` derived, and `[J]` judgment. All linked sources were retrieved November 24, 2026. Forecast calculations retain decimal precision; displayed figures are rounded. The reproducible PowerShell model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261124T201946Z-3ff8/workings/03-model-dcf.ps1).

## Forecast construction

Adobe’s FY2026 year ends three days after the valuation date. Period 1, ending November 24, 2027, is consequently almost all FY2027. I use management’s FY2026 guidance midpoints—total revenue `$26,601`, Creative & Marketing Professionals subscription revenue `$18,257`, Business Professionals & Consumers subscription revenue `$7,480`, and residual revenue `$864`—as the launch base, then apply each outcome’s first-year assumptions. This avoids treating the TTM period, which lacks most of the Semrush contribution, as a FY2027 base. [Adobe, Q3 FY2026 earnings release, Financial Targets, FY2026 table](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).

Adobe now reports one operating segment. The two customer groups are therefore modeling revenue lines, not GAAP segments. “Other” comprises product and services revenue and subscription revenue outside those two disclosed customer groups.

The latest balance sheet is August 28, 2026. I adjust only for the known post-quarter Topaz transaction: Adobe completed the acquisition September 23 and had agreed to pay approximately `$340`, primarily in cash. No public filing establishes subsequent operating cash generation, repurchases, final Topaz consideration, or other Q4 cash movements, so none is guessed. [Adobe Q3 Form 10-Q, Part I Item 1, balance sheet and Note 13](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [Adobe, “Adobe completes acquisition of Topaz Labs,” September 23, 2026](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs).

Cash and short-term investments of `$5,639` less `$340` Topaz consideration and a minimum operating balance of 2% of launch revenue, `$532.02` [J], produces `$4,766.98` of excess assets. No trapped-cash adjustment is made because Adobe does not disclose a trapped balance. Operating cash remains 2% of revenue during the explicit forecast; changes are included in working-capital investment.

Opening invested capital is:

`$6,363 debt + $11,764 book equity − $4,766.98 excess assets = $13,360.02`.

Thus `L = $6,363 / $13,360.02 = 47.627174%`. Debt and equity come from the [Adobe Q3 Form 10-Q, Part I Item 1, Condensed Consolidated Balance Sheets](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

Owner cash flow is:

`normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

SBC remains an operating expense within GAAP operating income and is never added back. Its separate schedule line is informational. There is no preferred stock or non-controlling interest, so modeled net income is net income to common.

Net investment is:

`capex − D&A + working-capital investment + other reinvestment`.

Base-case net borrowing is `L × net investment`. Negative net borrowing is debt repayment. Interest is charged on opening debt each period. Existing debt is assumed refinanced; shares remain fixed and any owner shortfall would be a negative cash flow discounted at `r`, without share issuance. No outcome produces a negative middle-case owner cash flow.

Operating leases, accounts payable, accrued operating liabilities, deferred revenue, income-tax balances and other non-interest-bearing liabilities are operating. Operating lease assets and liabilities are netted in long-term net operating assets. Senior notes and commercial paper are financing. Adobe discloses no material pension balance. Derivatives embedded in operating balance-sheet captions remain operating except for debt-related interest-rate swaps, whose economics are reflected in the debt interest rate.

The operating balance sheet uses:

- Operating working capital excluding cash: receivables plus prepaid/current operating assets less payables, accrued liabilities and current and long-term deferred revenue.
- Working-capital assets at 13.5503% of revenue [D], the latest balance-sheet ratio; operating liabilities are the balancing residual needed to obtain each outcome’s OWC.
- Long-term net operating assets rolled by `capex − D&A + other reinvestment`.
- `NOA = minimum operating cash + OWC + long-term net operating assets`.
- Modeled operating equity `= NOA − debt`; excess assets remain outside this balance sheet and are added once in valuation.

## Outcome A — Content Platform

The current 13% Creative & Marketing Professionals and 16% Business Professionals & Consumers growth rates persist initially as AI usage, freemium conversion, cross-model routing and content-orchestration demand become incremental. Growth and margin fade after period 5 toward a mature platform result.

### Operating schedule

| P / ending | C&M | BPC | Other | Revenue | Growth | Op. margin | Op. income | Interest | Tax | Net income | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 20,630.4 | 8,676.8 | 881.3 | 30,188.5 | 13.49% | 36.50% | 11,018.8 | 267.2 | 22.50% | 8,332.5 | 2,415.1 |
| 2 / 2028-11-24 | 23,518.7 | 10,065.1 | 898.9 | 34,482.7 | 14.22% | 37.50% | 12,931.0 | 255.4 | 22.00% | 9,887.0 | 2,689.6 |
| 3 / 2029-11-24 | 26,811.3 | 11,574.9 | 916.9 | 39,303.0 | 13.98% | 38.50% | 15,131.7 | 246.2 | 22.00% | 11,610.7 | 2,947.7 |
| 4 / 2030-11-24 | 30,296.7 | 13,195.3 | 935.2 | 44,427.3 | 13.04% | 39.50% | 17,548.8 | 234.2 | 22.00% | 13,505.3 | 3,198.8 |
| 5 / 2031-11-24 | 33,932.4 | 14,778.8 | 953.9 | 49,665.1 | 11.79% | 40.00% | 19,866.0 | 221.8 | 22.00% | 15,322.5 | 3,476.6 |
| 6 / 2032-11-24 | 37,325.6 | 16,256.6 | 973.0 | 54,555.2 | 9.85% | 39.80% | 21,713.0 | 210.7 | 22.00% | 16,771.8 | 3,709.8 |
| 7 / 2033-11-24 | 40,311.6 | 17,557.2 | 992.5 | 58,861.3 | 7.89% | 39.40% | 23,191.3 | 202.8 | 22.00% | 17,931.1 | 3,884.8 |
| 8 / 2034-11-24 | 43,133.5 | 18,786.2 | 1,012.3 | 62,931.9 | 6.92% | 39.00% | 24,543.5 | 197.6 | 22.00% | 18,989.7 | 4,027.6 |
| 9 / 2035-11-24 | 45,721.5 | 19,913.4 | 1,032.6 | 66,667.4 | 5.94% | 38.50% | 25,666.9 | 193.5 | 22.00% | 19,869.2 | 4,133.4 |
| 10 / 2036-11-24 | 48,007.5 | 20,909.0 | 1,053.2 | 69,969.8 | 4.95% | 38.00% | 26,588.5 | 190.6 | 22.00% | 20,590.4 | 4,198.2 |

### Owner cash flow and operating balance sheet

Positive WC investment is a cash use; negative amounts are cash sources.

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | OWC | LT net op. assets | Min. cash | NOA | Debt | Operating equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 905.7 | 301.9 | (896.3) | 905.7 | (283.1) | 8,643.8 | (7,698.1) | 19,859.9 | 603.8 | 12,765.6 | 6,079.9 | 6,685.7 | 0.0 |
| 2 | 1,034.5 | 379.3 | (836.7) | 1,034.5 | (217.9) | 10,126.6 | (8,620.7) | 20,239.2 | 689.7 | 12,308.2 | 5,862.0 | 6,446.1 | 0.0 |
| 3 | 1,139.8 | 471.6 | (912.2) | 982.6 | (284.7) | 11,923.7 | (9,629.2) | 20,553.6 | 786.1 | 11,710.4 | 5,577.4 | 6,133.1 | 0.0 |
| 4 | 1,244.0 | 577.6 | (930.8) | 977.4 | (295.2) | 13,830.0 | (10,662.6) | 20,864.6 | 888.5 | 11,090.6 | 5,282.1 | 5,808.5 | 0.0 |
| 5 | 1,341.0 | 695.3 | (904.0) | 993.3 | (265.0) | 15,613.8 | (11,671.3) | 21,212.3 | 993.3 | 10,534.3 | 5,017.2 | 5,517.1 | 0.0 |
| 6 | 1,418.4 | 818.3 | (778.6) | 982.0 | (189.0) | 16,979.5 | (12,547.7) | 21,594.2 | 1,091.1 | 10,137.6 | 4,828.2 | 5,309.3 | 0.0 |
| 7 | 1,471.5 | 882.9 | (610.0) | 941.8 | (122.3) | 18,065.6 | (13,243.8) | 21,947.3 | 1,177.2 | 9,880.8 | 4,705.9 | 5,174.8 | 0.0 |
| 8 | 1,510.4 | 944.0 | (519.8) | 881.0 | (97.7) | 19,097.2 | (13,845.0) | 22,262.0 | 1,258.6 | 9,675.6 | 4,608.2 | 5,067.4 | 0.0 |
| 9 | 1,533.3 | 1,000.0 | (413.7) | 800.0 | (70.0) | 19,946.3 | (14,333.5) | 22,528.6 | 1,333.3 | 9,528.5 | 4,538.2 | 4,990.4 | 0.0 |
| 10 | 1,539.3 | 1,049.5 | (294.1) | 699.7 | (40.1) | 20,634.5 | (14,693.7) | 22,738.6 | 1,399.4 | 9,444.3 | 4,498.1 | 4,946.2 | 0.0 |

Period-11 NOPAT is `$21,464.9`; `R = 22.95%` requires `$3,273.5` of net investment, or 15.25% of NOPAT. Period-11 owner cash flow is `$19,603.1` and terminal value `$336,245.6`. The PV of periods 1–10 is `$91,544.8`, PV of terminal value `$137,804.4`, and equity value including excess assets `$234,116.2`, or **$601.84 per share**. The unfloored value is also `$601.84`.

## Outcome B — Professional Stronghold

AI is primarily a retention and feature response. Professional creative and Acrobat captivity persist, but Adobe does not create a separate AI profit pool. Growth moderates toward 4%, while AI costs and competitive pricing pull GAAP operating margin toward the mature system-software benchmark.

### Operating schedule

| P / ending | C&M | BPC | Other | Revenue | Growth | Op. margin | Op. income | Interest | Tax | Net income | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 19,717.6 | 8,228.0 | 864.0 | 28,809.6 | 8.30% | 36.00% | 10,371.4 | 267.2 | 22.50% | 7,830.8 | 2,304.8 |
| 2 / 2028-11-24 | 21,097.8 | 8,968.5 | 864.0 | 30,930.3 | 7.36% | 36.00% | 11,134.9 | 248.9 | 22.00% | 8,491.1 | 2,443.5 |
| 3 / 2029-11-24 | 22,574.6 | 9,686.0 | 864.0 | 33,124.6 | 7.09% | 35.50% | 11,759.2 | 235.2 | 22.00% | 8,988.8 | 2,583.7 |
| 4 / 2030-11-24 | 23,929.1 | 10,364.0 | 864.0 | 35,157.1 | 6.14% | 35.00% | 12,305.0 | 221.8 | 22.00% | 9,424.9 | 2,707.1 |
| 5 / 2031-11-24 | 25,364.9 | 10,985.9 | 864.0 | 37,214.7 | 5.85% | 34.50% | 12,839.1 | 209.8 | 22.00% | 9,850.8 | 2,828.3 |
| 6 / 2032-11-24 | 26,633.1 | 11,590.1 | 864.0 | 39,087.2 | 5.03% | 34.20% | 13,367.8 | 198.5 | 22.00% | 10,272.0 | 2,931.5 |
| 7 / 2033-11-24 | 27,964.8 | 12,169.6 | 864.0 | 40,998.3 | 4.89% | 34.00% | 13,939.4 | 188.9 | 22.00% | 10,725.4 | 3,033.9 |
| 8 / 2034-11-24 | 29,223.2 | 12,717.2 | 864.0 | 42,804.4 | 4.41% | 34.00% | 14,553.5 | 180.1 | 22.00% | 11,211.3 | 3,124.7 |
| 9 / 2035-11-24 | 30,450.5 | 13,251.3 | 864.0 | 44,565.9 | 4.12% | 34.00% | 15,152.4 | 172.7 | 22.00% | 11,684.2 | 3,208.7 |
| 10 / 2036-11-24 | 31,668.6 | 13,781.4 | 864.0 | 46,314.0 | 3.92% | 34.00% | 15,746.7 | 162.1 | 22.00% | 12,156.1 | 3,242.0 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | OWC | LT net op. assets | Min. cash | NOA | Debt | Operating equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 835.5 | 259.3 | (572.3) | 230.5 | (437.2) | 8,311.5 | (7,346.4) | 19,212.3 | 576.2 | 12,442.0 | 5,925.8 | 6,516.2 | 0.0 |
| 2 | 866.0 | 278.4 | (343.7) | 247.4 | (325.7) | 8,849.3 | (7,732.6) | 18,872.1 | 618.6 | 11,758.1 | 5,600.0 | 6,158.0 | 0.0 |
| 3 | 894.4 | 331.2 | (339.1) | 231.9 | (319.3) | 9,339.8 | (8,115.5) | 18,540.8 | 662.5 | 11,087.8 | 5,280.8 | 5,807.0 | 0.0 |
| 4 | 914.1 | 351.6 | (281.5) | 246.1 | (284.8) | 9,738.1 | (8,437.7) | 18,224.4 | 703.1 | 10,489.8 | 4,996.0 | 5,493.8 | 0.0 |
| 5 | 930.4 | 409.4 | (266.6) | 223.3 | (268.8) | 10,146.4 | (8,745.5) | 17,926.7 | 744.3 | 9,925.5 | 4,727.2 | 5,198.3 | 0.0 |
| 6 | 938.1 | 430.0 | (207.1) | 234.5 | (229.0) | 10,523.8 | (8,990.1) | 17,653.1 | 781.7 | 9,444.8 | 4,498.3 | 4,946.5 | 0.0 |
| 7 | 943.0 | 492.0 | (196.4) | 205.0 | (210.7) | 10,957.1 | (9,224.6) | 17,407.1 | 820.0 | 9,002.4 | 4,287.6 | 4,714.8 | 0.0 |
| 8 | 941.7 | 513.7 | (156.2) | 214.0 | (176.3) | 11,405.2 | (9,417.0) | 17,193.1 | 856.1 | 8,632.2 | 4,111.3 | 4,520.9 | 0.0 |
| 9 | 935.9 | 534.8 | (352.3) | 222.8 | (252.7) | 11,962.1 | (9,804.5) | 17,014.8 | 891.3 | 8,101.6 | 3,858.6 | 4,243.0 | 0.0 |
| 10 | 926.3 | 555.8 | (349.6) | 231.6 | (232.7) | 12,411.9 | (10,189.1) | 16,875.8 | 926.3 | 7,613.1 | 3,625.9 | 3,987.2 | 0.0 |

Period-11 NOPAT is `$12,712.3`; `R = 15.00%` requires `$2,966.2` of net investment, or 23.33% of NOPAT. Period-11 owner cash flow is `$11,040.1` and terminal value `$189,366.6`. The PV of periods 1–10 is `$63,528.2`, PV of terminal value `$77,608.6`, and equity value `$145,903.8`, or **$375.07 per share**. The unfloored value is also `$375.07`.

## Outcome C — Enterprise Pivot

Creative and consumer pricing power weakens relative to the launch base, while customer-experience orchestration and enterprise implementations become Adobe’s incremental center. Acquisition and implementation investment initially rise, and the mix shift reduces margins below the current company level.

### Operating schedule

| P / ending | C&M | BPC | Other | Revenue | Growth | Op. margin | Op. income | Interest | Tax | Net income | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 19,717.6 | 7,779.2 | 864.0 | 28,360.8 | 6.62% | 32.00% | 9,075.4 | 267.2 | 22.50% | 6,826.4 | 2,552.5 |
| 2 / 2028-11-24 | 21,097.8 | 7,934.8 | 864.0 | 29,896.6 | 5.42% | 30.00% | 8,969.0 | 276.1 | 22.00% | 6,780.5 | 2,750.5 |
| 3 / 2029-11-24 | 22,785.6 | 8,014.1 | 864.0 | 31,663.7 | 5.91% | 28.00% | 8,865.8 | 289.9 | 22.00% | 6,689.2 | 2,944.7 |
| 4 / 2030-11-24 | 24,836.3 | 8,014.1 | 864.0 | 33,714.4 | 6.48% | 27.00% | 9,102.9 | 300.5 | 22.00% | 6,865.9 | 3,101.7 |
| 5 / 2031-11-24 | 27,319.9 | 8,014.1 | 864.0 | 36,198.1 | 7.37% | 27.00% | 9,773.5 | 308.8 | 22.00% | 7,382.5 | 3,257.8 |
| 6 / 2032-11-24 | 29,778.7 | 8,094.3 | 864.0 | 38,737.0 | 7.01% | 27.50% | 10,652.7 | 315.5 | 22.00% | 8,063.0 | 3,370.1 |
| 7 / 2033-11-24 | 32,161.0 | 8,256.2 | 864.0 | 41,281.2 | 6.57% | 28.00% | 11,558.7 | 322.1 | 22.00% | 8,764.6 | 3,467.6 |
| 8 / 2034-11-24 | 34,412.3 | 8,503.8 | 864.0 | 43,780.2 | 6.05% | 28.00% | 12,258.4 | 324.5 | 22.00% | 9,308.5 | 3,590.0 |
| 9 / 2035-11-24 | 36,477.1 | 8,801.5 | 864.0 | 46,142.5 | 5.40% | 28.00% | 12,919.9 | 327.1 | 22.00% | 9,822.4 | 3,691.4 |
| 10 / 2036-11-24 | 38,118.5 | 9,109.5 | 864.0 | 48,092.1 | 4.22% | 28.00% | 13,465.8 | 329.3 | 22.00% | 10,246.5 | 3,847.4 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | OWC | LT net op. assets | Min. cash | NOA | Debt | Operating equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 992.6 | 340.3 | (325.0) | 1,418.0 | 209.9 | 6,595.5 | (7,090.2) | 20,323.7 | 567.2 | 13,800.8 | 6,572.9 | 7,227.9 | 0.0 |
| 2 | 1,136.1 | 388.7 | (54.3) | 1,494.8 | 330.1 | 6,417.5 | (7,175.2) | 21,071.2 | 597.9 | 14,493.9 | 6,903.0 | 7,590.9 | 0.0 |
| 3 | 1,266.5 | 443.3 | (72.1) | 1,424.9 | 252.2 | 6,411.9 | (7,282.7) | 21,672.8 | 633.3 | 15,023.4 | 7,155.2 | 7,868.2 | 0.0 |
| 4 | 1,348.6 | 505.7 | (93.5) | 1,348.6 | 196.3 | 6,650.0 | (7,417.2) | 22,178.5 | 674.3 | 15,435.6 | 7,351.5 | 8,084.1 | 0.0 |
| 5 | 1,375.5 | 579.2 | (134.7) | 1,266.9 | 159.9 | 7,206.6 | (7,601.6) | 22,649.1 | 724.0 | 15,771.4 | 7,511.5 | 8,259.9 | 0.0 |
| 6 | 1,394.5 | 658.5 | (95.0) | 1,162.1 | 157.7 | 7,889.6 | (7,747.4) | 23,075.2 | 774.7 | 16,102.5 | 7,669.2 | 8,433.3 | 0.0 |
| 7 | 1,403.6 | 743.1 | (251.5) | 1,032.0 | 57.1 | 8,701.7 | (8,049.8) | 23,446.7 | 825.6 | 16,222.5 | 7,726.3 | 8,496.2 | 0.0 |
| 8 | 1,401.0 | 788.0 | (218.4) | 963.2 | 62.8 | 9,239.4 | (8,318.2) | 23,796.9 | 875.6 | 16,354.3 | 7,789.1 | 8,565.2 | 0.0 |
| 9 | 1,384.3 | 830.6 | (170.9) | 830.6 | 50.5 | 9,766.9 | (8,536.4) | 24,073.8 | 922.9 | 16,460.3 | 7,839.6 | 8,620.7 | 0.0 |
| 10 | 1,346.6 | 865.7 | (81.2) | 721.4 | 75.8 | 10,163.1 | (8,656.6) | 24,314.3 | 961.8 | 16,619.5 | 7,915.4 | 8,704.1 | 0.0 |

Period-11 NOPAT is `$10,870.9`; `R = 12.00%` requires `$3,170.7` of net investment, or 29.17% of NOPAT. Period-11 owner cash flow is `$8,951.0` and terminal value `$153,534.0`. The PV of periods 1–10 is `$47,923.8`, PV of terminal value `$62,923.3`, and equity value `$115,614.0`, or **$297.21 per share**. The unfloored value is also `$297.21`.

## Outcome D — Workflow Unbundling

Creative seats and pricing contract first, followed by weaker enterprise and other revenue. Margin falls to 14% before restructuring and product rationalization restore an 18% period-10 margin. Deferred-revenue funding unwinds as the business shrinks, producing material working-capital cash uses.

### Operating schedule

| P / ending | C&M | BPC | Other | Revenue | Growth | Op. margin | Op. income | Interest | Tax | Net income | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 17,344.2 | 7,629.6 | 820.8 | 25,794.6 | (3.03%) | 30.00% | 7,738.4 | 267.2 | 22.50% | 5,790.1 | 2,579.5 |
| 2 / 2028-11-24 | 15,956.6 | 7,629.6 | 779.8 | 24,366.0 | (5.54%) | 25.00% | 6,091.5 | 274.1 | 22.00% | 4,537.6 | 2,436.6 |
| 3 / 2029-11-24 | 14,680.1 | 7,477.0 | 740.8 | 22,897.9 | (6.03%) | 20.00% | 4,579.6 | 291.9 | 22.00% | 3,344.4 | 2,175.3 |
| 4 / 2030-11-24 | 13,799.3 | 7,327.5 | 711.1 | 21,837.9 | (4.63%) | 16.00% | 3,494.1 | 305.8 | 22.00% | 2,486.8 | 1,965.4 |
| 5 / 2031-11-24 | 13,247.3 | 7,254.2 | 682.7 | 21,184.2 | (2.99%) | 14.00% | 2,965.8 | 315.5 | 22.00% | 2,067.2 | 1,800.7 |
| 6 / 2032-11-24 | 12,982.4 | 7,254.2 | 662.2 | 20,898.8 | (1.35%) | 15.00% | 3,134.8 | 322.0 | 22.00% | 2,194.0 | 1,671.9 |
| 7 / 2033-11-24 | 12,982.4 | 7,326.7 | 642.3 | 20,951.4 | 0.25% | 16.00% | 3,352.2 | 322.9 | 22.00% | 2,362.9 | 1,571.4 |
| 8 / 2034-11-24 | 13,112.2 | 7,436.6 | 629.5 | 21,178.3 | 1.08% | 17.00% | 3,600.3 | 323.1 | 22.00% | 2,556.2 | 1,524.8 |
| 9 / 2035-11-24 | 13,308.9 | 7,585.4 | 616.9 | 21,511.2 | 1.57% | 17.50% | 3,764.5 | 323.4 | 22.00% | 2,684.0 | 1,505.8 |
| 10 / 2036-11-24 | 13,575.0 | 7,737.1 | 604.6 | 21,916.7 | 1.89% | 18.00% | 3,945.0 | 323.9 | 22.00% | 2,824.5 | 1,534.2 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | OWC | LT net op. assets | Min. cash | NOA | Debt | Operating equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 773.8 | 206.4 | 265.2 | 644.9 | 163.2 | 5,610.7 | (6,448.6) | 19,635.4 | 515.9 | 13,702.6 | 6,526.2 | 7,176.5 | 0.0 |
| 2 | 731.0 | 194.9 | 815.9 | 609.1 | 423.4 | 4,072.0 | (5,604.2) | 19,708.5 | 487.3 | 14,591.6 | 6,949.6 | 7,642.0 | 0.0 |
| 3 | 686.9 | 160.3 | 766.3 | 458.0 | 332.2 | 2,979.1 | (4,808.6) | 19,639.8 | 458.0 | 15,289.2 | 7,281.8 | 8,007.4 | 0.0 |
| 4 | 611.5 | 131.0 | 638.2 | 327.6 | 231.1 | 2,232.7 | (4,149.2) | 19,486.9 | 436.8 | 15,774.5 | 7,512.9 | 8,261.5 | 0.0 |
| 5 | 550.8 | 127.1 | 534.8 | 211.8 | 153.8 | 1,898.0 | (3,601.3) | 19,275.1 | 423.7 | 16,097.5 | 7,666.8 | 8,430.7 | 0.0 |
| 6 | 522.5 | 146.3 | 251.8 | 167.2 | 20.4 | 2,171.6 | (3,343.8) | 19,066.1 | 418.0 | 16,140.3 | 7,687.2 | 8,453.1 | 0.0 |
| 7 | 502.8 | 167.6 | 202.1 | 146.7 | 6.5 | 2,355.8 | (3,142.7) | 18,877.5 | 419.0 | 16,153.8 | 7,693.6 | 8,460.2 | 0.0 |
| 8 | 487.1 | 190.6 | 182.3 | 127.1 | 6.1 | 2,549.5 | (2,965.0) | 18,708.1 | 423.6 | 16,166.7 | 7,699.7 | 8,467.0 | 0.0 |
| 9 | 473.2 | 215.1 | 175.2 | 107.6 | 11.7 | 2,671.1 | (2,796.4) | 18,557.5 | 430.2 | 16,191.3 | 7,711.5 | 8,479.8 | 0.0 |
| 10 | 438.3 | 219.2 | 174.6 | 109.6 | 30.9 | 2,790.4 | (2,630.0) | 18,447.9 | 438.3 | 16,256.3 | 7,742.4 | 8,513.9 | 0.0 |

Period-11 NOPAT is `$3,184.8`; with no period-10 moat, `R = r = 9.33%`, requiring `$1,194.7` of net investment, or 37.51% of NOPAT. Period-11 owner cash flow is `$2,305.4` and terminal value `$39,544.6`. The PV of periods 1–10 is `$19,718.6`, PV of terminal value `$16,206.7`, and equity value `$40,692.2`, or **$104.61 per share**. The unfloored value is also `$104.61`.

## Material assumption register

### Common assumptions

| Assumption | Value and outcomes | Evidence |
|---|---|---|
| Launch revenue | FY2026 midpoint: C&M `$18,257`; BPC `$7,480`; other `$864`; total `$26,601`. All outcomes. [S/D] | [Adobe Q3 FY2026 earnings release, Financial Targets](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm). Q3 C&M and BPC subscription growth was 13% and 16%, respectively; total revenue grew 13%. |
| Normalized starting profitability | TTM normalized operating income `$9,458`, 36.42% margin [D], removing `$92` loss contingency, `$70` goodwill impairment and `$25` acquisition expense. No SBC adjustment. All outcomes. | [Adobe Q3 Form 10-Q, Note 16 and MD&A](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). The forecast assumes those charges do not recur systematically; that is a judgment. |
| Tax | 22.5% in P1 and 22.0% thereafter; book and cash taxes are treated alike. All outcomes. [J] | TTM provision ETR is 21.5171% [D]. FY2025 current provision divided by pretax income was 24.25% [D], cash taxes paid divided by pretax income 25.41% [D], and the federal statutory rate 21% [S]. Adobe had `$477` of credit carryforwards, `$306` of NOL/capital-loss carryforwards and an `$806` valuation allowance. The 2025 U.S. Tax Act restored immediate domestic R&D expensing, which Adobe expects to reduce cash taxes. [FY2025 10-K, Note 10, Income Taxes](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [Q3 10-Q, MD&A, Income Taxes](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). |
| Debt rate | 4.20% of opening debt each period; existing debt refinanced. All outcomes. [D/J] | TTM interest expense was approximately `$260` [D] from FY2025 plus 9M FY2026 less 9M FY2025, close to 4.2% of average gross debt. Debt coupons range from 2.15% to 5.30%; commercial paper was 3.77%. [Adobe Q3 10-Q, Statement of Income and Note 14, Debt](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). Future refinancing rates are unknowable. |
| Financing | `L = 47.627174%`; net borrowing equals `L × net investment`. All outcomes. | Latest invested capital is `$13,360.02` [D]. Adobe had an undrawn `$1.5 billion` revolver, no senior-note financial covenants and strong positive cash flow, supporting refinancing in all middle cases. [Adobe Q3 10-Q, Note 14 and Liquidity](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). |
| Share count | 389.0 million, fixed in every period and outcome. [J] | Adobe reported 389.2 million shares outstanding September 18; its Q4 target assumes approximately 389 million diluted shares. The latest quarterly diluted average was 395.5 million. [Q3 10-Q, cover and Note 12](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [Q3 release, Q4 target assumptions](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm). Fixed shares follow the stage instruction and give no credit for future repurchases. |
| Excess assets | `$4,766.98 = $4,359 cash + $1,280 short-term investments − $340 Topaz − $532.02 minimum cash`. All outcomes. [D/J] | [Adobe Q3 10-Q, balance sheet and Note 13](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). The 2% minimum cash ratio and use of approximate signed Topaz consideration are judgments. |
| Historical reinvestment anchors | TTM D&A 2.95%, capex 0.82%, other reinvestment 6.00%, SBC 7.98% of revenue; opening OWC excluding cash `(25.91%)` of TTM revenue. [D] | [Adobe FY2025 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) and [Q3 FY2026 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). TTM other reinvestment is unusually high because it includes Semrush. |
| SBC | Forecast separately at the scenario percentages below but already included in GAAP operating expenses. It is never added to owner cash flow. | TTM SBC was `$2,073`, 7.98% of revenue, and unrecognized compensation cost was `$4.03 billion` over a weighted 2.50 years. [Adobe Q3 10-Q, Note 9/Stock-Based Compensation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). |
| Terminal growth | `g = 3.50%` for all outcomes. [J] | The Federal Reserve’s September 2026 long-run medians were 2.0% real GDP growth and 2.0% PCE inflation; the compound nominal cross-check is 4.04% [D]. The 3.5% assumption allows for Adobe’s maturity. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). |
| Historical ROIC | Normalized TTM NOPAT `$7,422.91 / $13,360.02` invested capital = 55.5607% [D]. | Based on normalized TTM operating income and the TTM tax rate. Expensed R&D and deferred-revenue financing make this accounting ROIC higher than an R&D-adjusted economic return, so it is not carried directly into terminal value. |
| Margin benchmarks | System/application software GAAP unadjusted operating margin 32.98%; Microsoft FY2026 46.78% [D]; Salesforce FY2026 20.06% [D]. | [Damodaran, U.S. Margins by Sector, January 2026, Software (System & Application) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html); [Microsoft FY2026 Form 10-K, Item 7, revenue `$331,839` and operating income `$155,237`](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [Salesforce FY2026 Form 10-K, Item 7 and Consolidated Statements, revenue `$41,525` and operating income `$8,331`](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm). |
| Terminal return benchmark | U.S. system/application software normalized 10-year ROIC 22.95%; lease-and-R&D-adjusted after-tax ROIC 29.32%. | [Damodaran, U.S. Return on Capital by Sector, January 2026, Software (System & Application) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html). A uses 22.95%; B and C use lower judgments; D has no moat and therefore uses `r`. |

### Outcome-specific paths

All sequences run from periods 1 through 10. Revenue entries are annual growth; other entries are percentages of total revenue unless identified as operating margins.

| ID | Material path assumptions | Evidence and interpretation |
|---|---|---|
| A | C&M growth `13, 14, 14, 13, 12, 10, 8, 7, 6, 5%`; BPC `16, 16, 15, 14, 12, 10, 8, 7, 6, 5%`; other `2%` annually. Operating margin `36.5, 37.5, 38.5, 39.5, 40.0, 39.8, 39.4, 39.0, 38.5, 38.0%`. D&A `3.0→2.2%`; capex `1.0→1.5%`; OWC `(25.5)→(21.0)%`; other reinvestment `3.0→1.0%`; SBC `8.0→6.0%`. [J] | The launch matches current customer-group growth. Management reports AI-first ARR above `$650 million`, rising credit consumption, more than 100 million creative freemium users, model choice and enterprise adoption, but does not disclose AI margins or paid conversion. [Adobe Q3 FY2026 prepared remarks, pp. 4 and 9–18](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/c6yetrerew.pdf). Period-10 margin sits above the software-sector benchmark but below Microsoft. |
| B | C&M growth `8, 7, 7, 6, 6, 5, 5, 4.5, 4.2, 4.0%`; BPC `10, 9, 8, 7, 6, 5.5, 5, 4.5, 4.2, 4.0%`; other `0%`. Operating margin `36, 36, 35.5, 35, 34.5, 34.2, 34, 34, 34, 34%`. D&A `2.9→2.0%`; capex `0.9→1.2%`; OWC `(25.5)→(22.0)%`; other reinvestment `0.8→0.5%`; SBC `8.0→7.0%`. [J] | Adobe reports continuing Creative Cloud Teams/Enterprise and Acrobat growth, but provides no churn, cohort or conversion evidence. The 34% terminal margin is close to the 32.98% system/application-software benchmark. [Adobe Q3 release, Customer Group Highlights](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm); [Q3 prepared remarks, pp. 15–18](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/c6yetrerew.pdf). |
| C | C&M growth `8, 7, 8, 9, 10, 9, 8, 7, 6, 4.5%`; BPC `4, 2, 1, 0, 0, 1, 2, 3, 3.5, 3.5%`; other `0%`. Operating margin `32, 30, 28, 27, 27, 27.5, 28, 28, 28, 28%`. D&A `3.5, 3.8, 4.0, 4.0, 3.8, 3.6, 3.4, 3.2, 3.0, 2.8%`; capex `1.2→1.8%`; OWC `(25.0)→(18.0)%`; other reinvestment `5.0→1.5%`; SBC `9.0→8.0%`. [J] | Adobe’s incoming CEO previously led Digital Experience, and management emphasizes AEM, GenStudio, Experience Platform, Semrush and forward-deployed enterprise engagements. The higher reinvestment and lower margins recognize enterprise sales, implementation and acquisition intensity. The 28% terminal margin remains above Salesforce’s 20.06% but below the system-software benchmark because legacy creative revenue remains material. [Adobe CEO transition Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/796343/000079634326000144/adbe-20260902.htm); [Adobe Q3 remarks, pp. 11–17](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/c6yetrerew.pdf); [Salesforce FY2026 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm). |
| D | C&M growth `(5), (8), (8), (6), (4), (2), 0, 1, 1.5, 2%`; BPC `2, 0, (2), (2), (1), 0, 1, 1.5, 2, 2%`; other `(5), (5), (5), (4), (4), (3), (3), (2), (2), (2)%`. Operating margin `30, 25, 20, 16, 14, 15, 16, 17, 17.5, 18%`. D&A `3.0→2.0%`; capex `0.8→1.0%`; OWC `(25.0)→(12.0)%`; other reinvestment `2.5→0.5%`; SBC `10.0→7.0%`. [J] | This deliberately departs from the current positive run rate because the outcome’s cause is loss of workflow captivity. Adobe warns of limited entry barriers, rapid product cycles, bundling and aggressive pricing. Figma warns that AI interoperability and file conversion can reduce switching costs and that AI infrastructure raises costs. [Adobe FY2025 10-K, Item 1A, Competition](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm); [Figma Q3 2026 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm). The 18% terminal margin is below Salesforce and far below the software benchmark. |

## Terminal mechanics and limitations

For each outcome:

- Period-11 revenue grows 3.5% with period-10 operating margin.
- `period-11 net investment = (g / R) × period-11 NOPAT`.
- `period-11 owner cash flow = period-11 net income − net investment + L × net investment`.
- `terminal value = period-11 owner cash flow / (r − g)`.
- All explicit and terminal cash flows use `r = 9.33%` and end-period discounting constructed through repeated decimal division.
- Interest and cash/investment income on excess assets are excluded from net income; the assets are added once to equity value.

No new evidence found during modeling contradicts the Weigh-stage outcomes, so their identities and probabilities are unchanged. The model does not use Adobe’s stock price, analyst estimates, targets or a reverse DCF.

The largest limitations are the absence of FY2026 final results; lack of product-level profit, churn, price/volume, AI conversion and inference-cost disclosure; unknown post-Q3 repurchases and operating cash flow; approximate Topaz consideration; and the need to treat book and cash tax rates alike. Contract-acquisition-cost additions and internally developed software are not separately disclosed and are therefore embedded in the scenario reinvestment ratios. Terminal values remain sensitive to both moat persistence and the selected return on new capital.

| ID | `r` | Past normalized Adobe ROIC | Terminal `R` | P11 NOPAT reinvested (`g/R`) | P11 NOPAT | P11 net investment | P11 owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 9.33% | 55.56% | 22.95% | 15.25% | 21,464.9 | 3,273.5 | 19,603.1 |
| B | 9.33% | 55.56% | 15.00% | 23.33% | 12,712.3 | 2,966.2 | 11,040.1 |
| C | 9.33% | 55.56% | 12.00% | 29.17% | 10,870.9 | 3,170.7 | 8,951.0 |
| D | 9.33% | 55.56% | 9.33% | 37.51% | 3,184.8 | 1,194.7 | 2,305.4 |

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| A | 38.00% | System/application software 32.98%; Microsoft FY2026 46.78% | End-to-end create/manage/measure strategic position plus professional workflow and Acrobat captivity | 22.95% | System/application software normalized 10-year ROIC 22.95% |
| B | 34.00% | System/application software 32.98% | Professional creative workflow captivity and structural Acrobat/PDF strategic position; no separate AI moat | 15.00% | Judgment below the 22.95% normalized software benchmark because AI is defensive and competition captures part of the return |
| C | 28.00% | Salesforce FY2026 20.06%; system/application software 32.98% | Enterprise implementation and integrated-data customer captivity | 12.00% | Judgment above `r` but far below the 22.95% software benchmark because enterprise competition and implementation intensity weaken returns |
| D | 18.00% | Salesforce FY2026 20.06%; system/application software 32.98% | None | 9.33% | None; `R = r` |

## Sensitivities

The rate cases change `r` to 8.33% and 10.33%. “Without new borrowing” sets every period’s and terminal-period net borrowing to zero. “Ratios held” freezes period-5 operating margin, capex/revenue, D&A/revenue and OWC/revenue through periods 6–10; revenue, SBC and other-reinvestment paths remain unchanged.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $728.73 | $512.13 | $575.43 | $626.70 |
| B | $447.49 | $323.65 | $351.99 | $380.50 |
| C | $355.60 | $255.82 | $268.41 | $292.42 |
| D | $118.22 | $94.45 | $92.87 | $93.28 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Content Platform | 0.30 | $601.84 |
| B | Professional Stronghold | 0.35 | $375.07 |
| C | Enterprise Pivot | 0.15 | $297.21 |
| D | Workflow Unbundling | 0.20 | $104.61 |
| — | Probability-weighted fair value | 1.00 | **$377.33** |