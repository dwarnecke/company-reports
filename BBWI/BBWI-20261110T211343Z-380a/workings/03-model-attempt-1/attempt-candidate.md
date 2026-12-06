Constants — `r = 0.0488 Treasury 10-year (4.88%, 2026-11-09) + 0.0441 Damodaran implied U.S. ERP (4.41%, 2026-11-01, trailing-12-month adjusted payout) = 0.0929 (9.29%)`; valuation date `2026-11-10`; diluted shares `202.645m`; excess assets `$225.671m`; `L = $3,366m pro-forma carrying debt / $4,597m gross operating invested capital = 73.221666%`; schedules are USD millions except per-share amounts and percentages.

# Bath & Body Works — Model

## Conclusion

The five-outcome DCF produces a probability-weighted scenario value of **$23.19 per share**. This is a scenario value, not a statistical expectation or market-price recommendation.

| Outcome | Probability | Per-share value | Value with net borrowing set to zero |
|---|---:|---:|---:|
| O1 Brand Renewal | 27% | **$38.30** | $33.66 |
| O2 Channel Migration | 18% | **$27.78** | $25.77 |
| O3 Managed Plateau | 36% | **$20.52** | $19.57 |
| O4 Brand Impairment | 16% | **$2.88** | $3.00 |
| O5 Financial Restructuring | 3% | **$0.00** | $0.00 |

No new evidence contradicts the weigh-stage outcomes or probabilities. The probabilities remain unchanged. No modeled path is assigned to another outcome under the ordered partition rule.

`S` means sourced fact, `D` derived amount, and `J` judgment. The calculations used decimal arithmetic; the control calculation `10 / 4 = 2.5` passed. The complete calculation is reproducible in [03-model-bbwi-dcf.ps1](C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261110T211343Z-380a/workings/03-model-bbwi-dcf.ps1).

## Evidence register

| ID | Publisher, title and URL | Precise locator | Retrieved |
|---|---|---|---|
| M1 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | November 2026 table, row 11/09/2026, 10-year column: 4.88% | 2026-11-10 16:05 CST |
| M2 | Aswath Damodaran/NYU Stern, [Damodaran Online—Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444) | “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout value: 4.41% | 2026-11-10 16:05 CST |
| M3 | SEC/Bath & Body Works, [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) | Cover; statements pp. 3–7; Notes 1, 2 and 7; debt/ABL pp. 12–13 and 23–24; MD&A pp. 15–25 | 2026-11-10 16:05 CST |
| M4 | SEC/Bath & Body Works, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) | Items 7–8; five-year operating, cash-flow, debt, channel and one-off inputs | 2026-11-10 15:31 CST |
| M5 | SEC/Bath & Body Works, [Q1 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000014/bbwi-20260502.htm) | Statements and cash flows; Q1 D&A and capex used to derive Q2 stand-alone amounts | 2026-11-10 16:05 CST |
| M6 | Bath & Body Works, [Q2 FY2026 results and guidance](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-reports-second-quarter-results-exceeding/) | Q2 results; “2026 Guidance”; forecast reconciliation; cash-flow statement | 2026-11-10 16:05 CST |
| M7 | Bath & Body Works, [Q2 FY2026 investor presentation](https://investors.bbwinc.com/static-files/2e9eb954-0ae8-4834-b926-b6c53bebe271) | Strategic priorities, category/channel information and management guidance | 2026-11-10 15:31 CST |
| M8 | Bath & Body Works, [November 6 dividend release](https://bbwinc.gcs-web.com/news-releases/news-release-details/bath-body-works-declares-cash-dividend-17) | $0.20 dividend, record and payment dates | 2026-11-10 15:31 CST |

## Rate, timing and valuation mechanics

The common equity hurdle is exactly:

\[
r=0.0488+0.0441=0.0929
\]

No beta, company-specific premium, debt spread or market quotation enters `r`. The same 9.29% rate discounts every outcome. Rate sensitivities use 8.29% and 10.29%.

Period `t` is the twelve months ending `t` years after November 10, 2026:

| Period | End date | Period | End date |
|---|---|---|---|
| P1 | 2027-11-10 | P6 | 2032-11-10 |
| P2 | 2028-11-10 | P7 | 2033-11-10 |
| P3 | 2029-11-10 | P8 | 2034-11-10 |
| P4 | 2030-11-10 | P9 | 2035-11-10 |
| P5 | 2031-11-10 | P10 | 2036-11-10 |

P1 excludes every receipt before the valuation date. Its seasonal bridge allocates 34% to the unelapsed portion of the current holiday quarter, 19%, 21% and 22% to the next three complete fiscal quarters, and 4% to the opening days of the following holiday quarter. These are timing judgments based on BBWI’s disclosed holiday concentration, not company guidance.

| Outcome | P1 component | Weight | Revenue | Operating income | Owner cash |
|---|---|---:|---:|---:|---:|
| O1 | Remainder FY2026 Q4 | 34% | 2,408.3 | 301.0 | 161.6 |
|  | FY2027 Q1 | 19% | 1,345.8 | 168.2 | 90.3 |
|  | FY2027 Q2 | 21% | 1,487.5 | 185.9 | 99.8 |
|  | FY2027 Q3 | 22% | 1,558.3 | 194.8 | 104.6 |
|  | Opening FY2027 Q4 | 4% | 283.3 | 35.4 | 19.0 |
| O2 | Remainder FY2026 Q4 | 34% | 2,402.8 | 276.3 | 145.2 |
|  | FY2027 Q1 | 19% | 1,342.7 | 154.4 | 81.1 |
|  | FY2027 Q2 | 21% | 1,484.1 | 170.7 | 89.7 |
|  | FY2027 Q3 | 22% | 1,554.8 | 178.8 | 93.9 |
|  | Opening FY2027 Q4 | 4% | 282.7 | 32.5 | 17.1 |
| O3 | Remainder FY2026 Q4 | 34% | 2,358.4 | 259.4 | 133.0 |
|  | FY2027 Q1 | 19% | 1,317.9 | 145.0 | 74.3 |
|  | FY2027 Q2 | 21% | 1,456.6 | 160.2 | 82.2 |
|  | FY2027 Q3 | 22% | 1,526.0 | 167.9 | 86.1 |
|  | Opening FY2027 Q4 | 4% | 277.5 | 30.5 | 15.7 |
| O4 | Remainder FY2026 Q4 | 34% | 2,239.1 | 179.1 | 64.8 |
|  | FY2027 Q1 | 19% | 1,251.3 | 100.1 | 36.2 |
|  | FY2027 Q2 | 21% | 1,383.0 | 110.6 | 40.0 |
|  | FY2027 Q3 | 22% | 1,448.8 | 115.9 | 41.9 |
|  | Opening FY2027 Q4 | 4% | 263.4 | 21.1 | 7.6 |
| O5 | Remainder FY2026 Q4 | 34% | 2,059.3 | 41.2 | (120.4) |
|  | FY2027 Q1 | 19% | 1,150.8 | 23.0 | (67.3) |
|  | FY2027 Q2 | 21% | 1,271.9 | 25.4 | (74.4) |
|  | FY2027 Q3 | 22% | 1,332.5 | 26.6 | (77.9) |
|  | Opening FY2027 Q4 | 4% | 242.3 | 4.8 | (14.2) |

Because owner cash is after interest and includes net borrowing, debt is not subtracted again from equity value. Excess assets are added once. Dividends and acquisitions are not separate forecast flows; owners fund any shortfall at `r`, without changing the share count.

## Period-1 comparison

Company FY2026 guidance is not coextensive with P1, but it is the nearest disclosed annual benchmark. Q2 annualized revenue is `$1,514m × 4 = $6,056m`; normalized Q2 operating margin is `(reported $216m + $9m transformation cost − $80m tariff refund) / $1,514m = 9.577%`; Q2 stand-alone capex is `$98m YTD − $49m Q1 = $49m`, or `$196m` annualized; D&A is `$59m × 4 = $236m`; Q2’s effective tax rate is `$46m / $164m = 28.0%`. [M3, M5, M6]

| Outcome | Metric | P1 forecast | Company guidance | Latest-quarter annualized/run rate | Management target or signed contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 7,083.4 | FY2026: 6,999.4–7,108.7 | 6,056.0 | 2027 growth is a “North Star,” not numeric guidance |
|  | Operating margin | 12.5% | No current numeric guide | 9.577% normalized | $250m two-year gross savings program; not a margin target |
|  | Capex | 247.9 | Approximately 240 | 196.0 | 240 FY2026 |
|  | D&A | 244.4 | None | 236.0 | None |
|  | Tax rate | 26.8% | 26.8% underlying target | 28.0% | 26.8% |
| O2 | Revenue | 7,067.1 | 6,999.4–7,108.7 | 6,056.0 | Same nonnumeric growth aspiration |
|  | Operating margin | 11.5% | None | 9.577% | No channel-margin contract disclosed |
|  | Capex | 226.1 | Approximately 240 | 196.0 | 240 FY2026 |
|  | D&A | 240.3 | None | 236.0 | None |
|  | Tax rate | 26.8% | 26.8% | 28.0% | 26.8% |
| O3 | Revenue | 6,936.3 | 6,999.4–7,108.7 | 6,056.0 | No numeric FY2027 target |
|  | Operating margin | 11.0% | None | 9.577% | No numeric long-term target |
|  | Capex | 222.0 | Approximately 240 | 196.0 | 240 FY2026 |
|  | D&A | 235.8 | None | 236.0 | None |
|  | Tax rate | 26.8% | 26.8% | 28.0% | 26.8% |
| O4 | Revenue | 6,585.6 | 6,999.4–7,108.7 | 6,056.0 | No impairment-path target |
|  | Operating margin | 8.0% | None | 9.577% | None |
|  | Capex | 184.4 | Approximately 240 | 196.0 | Maintenance/closure response is a judgment |
|  | D&A | 223.9 | None | 236.0 | None |
|  | Tax rate | 26.8% | 26.8% | 28.0% | 26.8% |
| O5 | Revenue | 6,056.7 | 6,999.4–7,108.7 | 6,056.0 | None |
|  | Operating margin | 2.0% | None | 9.577% | None |
|  | Capex | 121.1 | Approximately 240 | 196.0 | Distress maintenance level, J |
|  | D&A | 181.7 | None | 236.0 | None |
|  | Tax rate | 0.0% | 26.8% underlying | 28.0% | Tax is zero because pretax income is negative |

The O1–O3 revenue amounts exceed the annualized Q2 run rate by more than 10% because Q2 excludes BBWI’s disproportionate holiday quarter. O1–O3 margins also exceed the normalized Q2 margin by more than 10% because their rolling year includes holiday mix, savings and varying degrees of recovery. O4 and O5 margins instead represent fixed-cost deleverage.

Every capex forecast differs from the `$240m` FY2026 target by more than 2%: O1 reinvests in renewal; O2 and O3 reduce owned-store investment; O4 cuts to impairment-path maintenance; O5 preserves only essential capital. O1–O3 capex is more than 10% from the Q2 annualized rate because the quarter’s `$49m` is seasonally and strategically incomplete. O5 D&A is more than 10% below the Q2 rate because its asset base is assumed to shrink.

Cash after August 1 is handled as follows: the known `$253m` August redemption, `$40m` September dividend and `$40.329m` declared November dividend reduce the excess-cash bridge. Unknown Q3 operating cash and seasonal working capital are not fabricated or added. P1 begins on November 10, so no operating receipt between August 1 and the valuation date is counted.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Revenue baseline | TTM stores `$5,469m`, direct `$1,399m`, international/other `$341m`; total `$7,209m` | O1–O5 | D from FY2025 + YTD FY2026 − prior YTD, M3–M4 |
| Channel drivers | Store/direct/other price and volume paths shown below; P10 consolidated growth approximately 2.04%, 1.29%, 0.30% and −2.33% for O1–O4 | O1–O4 | J based on disclosed store weakness, Q2 direct growth and international/other growth; channel contribution margins remain undisclosed |
| Operating margins | O1 12.5%→15.8%→13.5%; O2 11.5%→12.3%→11.5%; O3 11.0%→10.5%; O4 8.0%→5.0%→7.0% | O1–O4 | J bounded by FY2021–FY2025 history: 25.49%, 18.20%, 17.30%, 17.33%, 15.44%; M4 |
| D&A and capex | Outcome-specific revenue ratios; terminal D&A/capex respectively 3.0%/5.1%, 2.8%/4.15%, 3.0%/3.85%, 2.5%/2.5% | O1–O4 | FY2021–FY2025 D&A 2.60%–3.86% and capex 2.60%–4.34%; values outside the historical capex range occur only to fund terminal growth or distress maintenance |
| Working capital | Underlying NWC `$151m`, or 2.094604% of revenue; reported NWC is `$151m − $208m supplier finance = −$57m` | O1–O3 | D from M3. Supplier finance is an operating liability because terms are unchanged and BBWI gives no guarantee |
| Impairment working capital | Underlying NWC ratio rises from 2.5% to 4.0%; supplier-finance balance declines from `$190m` to `$70m` | O4 | J reflecting weaker terms and supplier participation; exact stressed terms are unavailable |
| Other reinvestment | Zero separately identified reinvestment beyond capex and working capital | O1–O4 | No separate recurring item was identified; acquisitions are excluded |
| Gross operating capital and `L` | `$4,597m` gross operating assets; `$3,366m / $4,597m = 73.221666%` | O1–O4 | D from M3. Gross capital is used because conventional net capital is depressed by BBWI’s negative book equity |
| Net borrowing | `L × (capex − D&A + ΔNWC + other reinvestment)` each year and terminal year | O1–O4 | Required common policy convention. Zero-borrowing values are also reported |
| Interest | Opening debt × outcome rate: O1 7.0%→6.5%; O2 7.0%→7.5%; O3 7.0%→8.0%; O4 8.0%→10.0% then 9.0% | O1–O4 | J anchored in fixed coupons of 5.25%–7.60%, below-investment-grade ratings, ABL terms and refinancing risk in M3 |
| Tax | 26.8% on positive pretax income; zero tax benefit on modeled losses | O1–O4 | Company underlying tax-rate guidance; conservative loss treatment |
| SBC | 0.45%, 0.40%, 0.35% and 0.30% of revenue in O1–O4 | O1–O4 | FY2021–FY2025 history 0.39%–0.58%. SBC remains in operating expense and is never added back |
| Other income | Zero | O1–O4 | Income from separately valued assets is removed; nonrecurring gains/refunds do not recur |
| Terminal growth | 2.0%, 1.5%, 1.0%, 0.0% for O1–O4 | O1–O4 | J; no structural moat was established beyond P10 |
| Excess assets | `$110.671m` provisional excess cash + `$115m` Easton carrying amount = `$225.671m` | All | D/S from M3 and M8. Easton carrying amount is not demonstrated fair value; this is a material limitation |
| Shares | `202.645m`, constant | All | 201.645313m cover shares plus approximately 1.0m dilutive awards; no buyback accretion |
| Distress recovery | Liquid assets at stated haircuts; debt and lease claims paid first; common recovery zero | O5 | J. Excluding AP and accrued liabilities makes the calculated negative residual an optimistic bound |

Normalized TTM operating income is `$1,206m − $88m settlement − $80m tariff refund + $32m transformation expense = $1,070m`. After 26.8% tax, normalized NOPAT is `$783.240m`; divided by `$4,597m` gross operating capital, the historical gross-capital return anchor is **17.038% D**. This is higher than every terminal marginal return, but it is not treated as evidence of a permanent moat.

## O1 — Brand Renewal

The representative path combines improved product/customer response with store stabilization, direct growth and international/other expansion. Price/volume endpoints are:

| Channel | P1 price | P1 volume | P10 price | P10 volume |
|---|---:|---:|---:|---:|
| Store | 2.00% | −5.88% | 2.00% | 0.00% |
| Direct | 1.50% | 1.48% | 1.50% | 0.69% |
| International/other | 2.00% | 12.75% | 2.00% | 0.00% |

### Income schedule

| P | End | Store | Direct | Other | Revenue | GM | Gross profit | Opex | Operating income | OM | Interest | Pretax | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 5,250.2 | 1,441.0 | 392.1 | 7,083.4 | 42.0% | 2,975.0 | 2,089.6 | 885.4 | 12.5% | 235.6 | 649.8 | 174.1 | 475.7 |
| 2 | 2028-11-10 | 5,197.7 | 1,513.0 | 439.2 | 7,150.0 | 42.5% | 3,038.7 | 2,073.5 | 965.2 | 13.5% | 232.3 | 732.9 | 196.4 | 536.5 |
| 3 | 2029-11-10 | 5,249.7 | 1,588.7 | 483.1 | 7,321.5 | 43.0% | 3,148.3 | 2,101.3 | 1,047.0 | 14.3% | 230.4 | 816.5 | 218.8 | 597.7 |
| 4 | 2030-11-10 | 5,354.7 | 1,652.2 | 521.8 | 7,528.7 | 43.5% | 3,275.0 | 2,145.7 | 1,129.3 | 15.0% | 229.5 | 899.8 | 241.1 | 658.6 |
| 5 | 2031-11-10 | 5,488.6 | 1,718.3 | 553.1 | 7,760.0 | 44.0% | 3,414.4 | 2,211.6 | 1,202.8 | 15.5% | 229.6 | 973.2 | 260.8 | 712.4 |
| 6 | 2032-11-10 | 5,625.8 | 1,778.4 | 580.7 | 7,985.0 | 44.0% | 3,513.4 | 2,251.8 | 1,261.6 | 15.8% | 230.6 | 1,031.0 | 276.3 | 754.7 |
| 7 | 2033-11-10 | 5,766.4 | 1,831.8 | 604.0 | 8,202.2 | 44.0% | 3,609.0 | 2,337.6 | 1,271.3 | 15.5% | 235.8 | 1,035.6 | 277.5 | 758.0 |
| 8 | 2034-11-10 | 5,899.1 | 1,883.1 | 622.1 | 8,404.2 | 43.5% | 3,655.8 | 2,395.2 | 1,260.6 | 15.0% | 241.6 | 1,019.0 | 273.1 | 745.9 |
| 9 | 2035-11-10 | 6,028.8 | 1,930.2 | 637.6 | 8,596.7 | 43.0% | 3,696.6 | 2,475.8 | 1,220.7 | 14.2% | 248.6 | 972.1 | 260.5 | 711.6 |
| 10 | 2036-11-10 | 6,149.4 | 1,972.6 | 650.4 | 8,772.4 | 42.5% | 3,728.3 | 2,544.0 | 1,184.3 | 13.5% | 256.8 | 927.5 | 248.6 | 678.9 |

### Owner cash and operating balance sheet

| P | D&A | Capex | NWC | ΔNWC | Net investment | Net borrowing | Owner cash | OCF margin | Debt | Net PPE | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 244.4 | 247.9 | (59.6) | (2.6) | 0.9 | 0.7 | 475.4 | 6.7% | 3,366.7 | 1,109.5 | 2,001.9 |
| 2 | 243.1 | 271.7 | (58.2) | 1.4 | 30.0 | 22.0 | 528.5 | 7.4% | 3,388.6 | 1,138.1 | 2,031.9 |
| 3 | 245.3 | 292.9 | (54.6) | 3.6 | 51.2 | 37.5 | 584.0 | 8.0% | 3,426.1 | 1,185.7 | 2,083.1 |
| 4 | 248.4 | 316.2 | (50.3) | 4.3 | 72.1 | 52.8 | 639.3 | 8.5% | 3,478.9 | 1,253.5 | 2,155.2 |
| 5 | 252.2 | 341.4 | (45.5) | 4.8 | 94.1 | 68.9 | 687.2 | 8.9% | 3,547.8 | 1,342.7 | 2,249.3 |
| 6 | 255.5 | 359.3 | (40.7) | 4.7 | 108.5 | 79.5 | 725.6 | 9.1% | 3,627.2 | 1,446.5 | 2,357.8 |
| 7 | 258.4 | 377.3 | (36.2) | 4.6 | 123.5 | 90.4 | 725.0 | 8.8% | 3,717.7 | 1,565.5 | 2,481.3 |
| 8 | 260.5 | 403.4 | (32.0) | 4.2 | 147.1 | 107.7 | 706.5 | 8.4% | 3,825.4 | 1,708.3 | 2,628.4 |
| 9 | 262.2 | 429.8 | (27.9) | 4.0 | 171.7 | 125.7 | 665.6 | 7.7% | 3,951.1 | 1,876.0 | 2,800.0 |
| 10 | 263.2 | 447.4 | (24.3) | 3.7 | 187.9 | 137.6 | 628.6 | 7.2% | 4,088.7 | 2,060.2 | 2,987.9 |

P1 owner-cash bridge, using unrounded inputs:

\[
475.7+244.4-247.9-(-2.6)-0+0.7=\mathbf{475.4}
\]

### Partition tests

| Test | Threshold | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Pass |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Distress event | None | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Revenue growth | Positive at ≥4 endpoints incl. P9/P10 | −1.74% | 0.94% | 2.40% | 2.83% | 3.07% | 2.90% | 2.72% | 2.46% | 2.29% | 2.04% | 1 |
| Store productivity | Positive at ≥4 endpoints incl. P9/P10 | −4.95% | −1.49% | 0.50% | 1.49% | 1.99% | 1.99% | 2.19% | 2.10% | 2.00% | 2.00% | 1 |
| Store + direct revenue | P10 > P1 | 6,691.2 | 6,710.8 | 6,838.4 | 7,006.9 | 7,206.9 | 7,404.2 | 7,598.2 | 7,782.2 | 7,959.0 | 8,122.1 | 1 |
| Customer/product evidence | At least two disclosures | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| Pre-financing owner cash | Positive at P10 | 474.7 | 506.5 | 546.5 | 586.5 | 618.3 | 646.1 | 634.6 | 598.8 | 539.9 | 491.0 | 1 |
| Assigned outcome | O5 false; all O1 tests pass |  |  |  |  |  |  |  |  |  |  | **1** |

The policy formula mechanically assigns `$137.6m` of P10 investment to debt. That borrowing is not required to cover an operating shortfall: owner cash before financing is approximately `$491m`, so the partition’s “does not require net new borrowing” condition passes.

### Terminal and valuation

| Item | Value |
|---|---:|
| Terminal revenue | 8,947.9 |
| Terminal operating margin / income | 13.5% / 1,208.0 |
| Terminal D&A | 268.4 |
| Terminal capex | 456.3 |
| Terminal working-capital investment | 3.7 |
| Terminal net investment | 191.6 |
| Terminal net borrowing | 140.3 |
| Terminal owner cash | 638.4 |
| Terminal growth | 2.0% |
| Terminal reinvestment rate | 21.666% |
| Implied marginal return, `g/reinvestment` | 9.231% |
| Balance-sheet marginal return | 9.050% |
| Terminal value at P10 | 8,757.1 |
| PV of P1–P10 cash | 3,933.7 |
| PV of terminal value | 3,602.1 |
| Plus excess assets | 225.7 |
| Equity value | 7,761.4 |
| **Per-share value** | **$38.30** |
| Net borrowing set to zero | $33.66 |
| `r − 100 bp` / `r + 100 bp` | $44.05 / $33.92 |
| P5 ratios held in terminal | $42.50 |

Both terminal marginal-return measures are below `r`; no structural post-P10 moat is required.

## O2 — Channel Migration

Store weakness is offset by direct, international, Amazon, Ulta and wholesale growth. The model does not treat third-party distribution as a moat.

| Channel | P1 price | P1 volume | P10 price | P10 volume |
|---|---:|---:|---:|---:|
| Store | 2.00% | −7.84% | 2.00% | −1.47% |
| Direct | 1.50% | 4.43% | 1.50% | 0.49% |
| International/other | 2.00% | 27.45% | 2.00% | 0.98% |

### Income schedule

| P | End | Store | Direct | Other | Revenue | GM | Gross profit | Opex | Operating income | OM | Interest | Pretax | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 5,140.9 | 1,482.9 | 443.3 | 7,067.1 | 41.5% | 2,932.8 | 2,120.1 | 812.7 | 11.5% | 235.6 | 577.1 | 154.7 | 422.4 |
| 2 | 2028-11-10 | 4,883.8 | 1,601.6 | 554.1 | 7,039.5 | 41.4% | 2,914.4 | 2,083.7 | 830.7 | 11.8% | 238.1 | 592.6 | 158.8 | 433.8 |
| 3 | 2029-11-10 | 4,688.5 | 1,729.7 | 665.0 | 7,083.1 | 41.2% | 2,918.2 | 2,068.3 | 850.0 | 12.0% | 239.8 | 610.2 | 163.5 | 446.7 |
| 4 | 2030-11-10 | 4,547.8 | 1,850.8 | 764.7 | 7,163.3 | 41.0% | 2,936.9 | 2,063.0 | 873.9 | 12.2% | 240.9 | 633.0 | 169.7 | 463.4 |
| 5 | 2031-11-10 | 4,456.9 | 1,961.8 | 856.5 | 7,275.1 | 40.8% | 2,968.3 | 2,073.4 | 894.8 | 12.3% | 241.7 | 653.1 | 175.0 | 478.1 |
| 6 | 2032-11-10 | 4,412.3 | 2,059.9 | 942.1 | 7,414.3 | 40.5% | 3,002.8 | 2,098.2 | 904.5 | 12.2% | 242.7 | 661.8 | 177.4 | 484.5 |
| 7 | 2033-11-10 | 4,412.3 | 2,142.3 | 1,017.5 | 7,572.1 | 40.3% | 3,051.5 | 2,142.9 | 908.6 | 12.0% | 241.2 | 667.4 | 178.9 | 488.6 |
| 8 | 2034-11-10 | 4,434.3 | 2,206.6 | 1,078.5 | 7,719.4 | 40.0% | 3,087.8 | 2,176.9 | 910.9 | 11.8% | 240.7 | 670.2 | 179.6 | 490.6 |
| 9 | 2035-11-10 | 4,456.5 | 2,261.7 | 1,121.7 | 7,839.9 | 39.8% | 3,120.3 | 2,210.9 | 909.4 | 11.6% | 242.1 | 667.3 | 178.8 | 488.5 |
| 10 | 2036-11-10 | 4,478.8 | 2,307.0 | 1,155.3 | 7,941.1 | 39.5% | 3,136.7 | 2,223.5 | 913.2 | 11.5% | 245.5 | 667.8 | 179.0 | 488.8 |

### Owner cash and operating balance sheet

| P | D&A | Capex | NWC | ΔNWC | Net investment | Net borrowing | Owner cash | OCF margin | Debt | Net PPE | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 240.3 | 226.1 | (60.0) | (3.0) | (17.1) | (12.5) | 427.0 | 6.0% | 3,353.5 | 1,091.9 | 1,983.9 |
| 2 | 235.8 | 211.2 | (67.2) | (7.2) | (31.9) | (23.3) | 442.3 | 6.3% | 3,330.1 | 1,067.2 | 1,952.0 |
| 3 | 233.7 | 198.3 | (73.4) | (6.2) | (41.6) | (30.5) | 457.8 | 6.5% | 3,299.7 | 1,031.8 | 1,910.4 |
| 4 | 232.8 | 193.4 | (79.1) | (5.6) | (45.0) | (33.0) | 475.4 | 6.6% | 3,266.7 | 992.4 | 1,865.4 |
| 5 | 232.8 | 196.4 | (84.3) | (5.3) | (41.6) | (30.5) | 489.2 | 6.7% | 3,236.2 | 956.0 | 1,823.7 |
| 6 | 233.6 | 207.6 | (85.7) | (1.3) | (27.3) | (20.0) | 491.8 | 6.6% | 3,216.2 | 930.1 | 1,796.4 |
| 7 | 234.7 | 227.2 | (86.8) | (1.2) | (8.8) | (6.4) | 490.9 | 6.5% | 3,209.8 | 922.5 | 1,787.7 |
| 8 | 235.4 | 262.5 | (88.3) | (1.5) | 25.5 | 18.7 | 483.7 | 6.3% | 3,228.5 | 949.5 | 1,813.2 |
| 9 | 235.2 | 297.9 | (90.4) | (2.1) | 60.7 | 44.4 | 472.2 | 6.0% | 3,272.9 | 1,012.3 | 1,873.9 |
| 10 | 222.4 | 329.6 | (88.9) | 1.5 | 108.7 | 79.6 | 459.7 | 5.8% | 3,352.5 | 1,119.5 | 1,982.6 |

P1 bridge:

\[
422.4+240.3-226.1-(-3.0)+0-12.5=\mathbf{427.0}
\]

### Partition tests

| Test | Threshold | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Pass |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Distress event | None | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Customer/product evidence for O1 | At least two disclosures | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Consolidated revenue | P10 ≥ P1 | 7,067.1 | 7,039.5 | 7,083.1 | 7,163.3 | 7,275.1 | 7,414.3 | 7,572.1 | 7,719.4 | 7,839.9 | 7,941.1 | 1 |
| Store revenue | Measure cumulative decline | 5,140.9 | 4,883.8 | 4,688.5 | 4,547.8 | 4,456.9 | 4,412.3 | 4,412.3 | 4,434.3 | 4,456.5 | 4,478.8 | 1 |
| Direct + other | Increase ≥ store decline | 1,926.2 | 2,155.7 | 2,394.7 | 2,615.5 | 2,818.3 | 3,002.0 | 3,159.8 | 3,285.1 | 3,383.4 | 3,462.3 | 1 |
| Store productivity | O1 overall must remain false | −5.05% | −3.55% | −2.54% | −2.02% | −1.01% | −0.50% | 0.50% | 1.01% | 1.01% | 1.01% | 1 |
| Pre-financing owner cash | Positive at P10 | 439.5 | 465.6 | 488.3 | 508.4 | 519.7 | 511.8 | 497.3 | 465.0 | 427.8 | 380.1 | 1 |
| Assigned outcome | O5/O1 false; O2 tests pass |  |  |  |  |  |  |  |  |  |  | **1** |

Non-store revenue increases by approximately `$1,536m` from P1 to P10, exceeding the approximately `$662m` store decline. The modeled path fails O1 because it contains no disclosed customer/product recovery evidence; it therefore belongs to O2.

### Terminal and valuation

| Item | Value |
|---|---:|
| Terminal revenue | 8,060.2 |
| Terminal operating margin / income | 11.5% / 926.9 |
| Terminal D&A / capex | 225.7 / 334.5 |
| Terminal working-capital investment | 1.8 |
| Terminal net investment / borrowing | 110.6 / 81.0 |
| Terminal owner cash | 464.8 |
| Terminal growth | 1.5% |
| Reinvestment rate | 16.300% |
| Flow / balance-sheet marginal return | 9.202% / 9.066% |
| Terminal value | 5,967.1 |
| PV explicit / terminal | 2,950.0 / 2,454.5 |
| Plus excess assets | 225.7 |
| Equity value | 5,630.1 |
| **Per-share value** | **$27.78** |
| Net borrowing set to zero | $25.77 |
| `r − 100 bp` / `r + 100 bp` | $31.58 / $24.84 |
| P5 ratios held in terminal | $30.12 |

## O3 — Managed Plateau

The core retains demand but neither renewal nor channel replacement becomes dominant.

| Channel | P1 price | P1 volume | P10 price | P10 volume |
|---|---:|---:|---:|---:|
| Store | 2.00% | −8.82% | 2.00% | −1.96% |
| Direct | 1.50% | 1.48% | 1.50% | −0.49% |
| International/other | 2.00% | 17.65% | 2.00% | −0.98% |

### Income schedule

| P | End | Store | Direct | Other | Revenue | GM | Gross profit | Opex | Operating income | OM | Interest | Pretax | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 5,086.2 | 1,441.0 | 409.2 | 6,936.3 | 41.5% | 2,878.6 | 2,115.6 | 763.0 | 11.0% | 235.6 | 527.4 | 141.3 | 386.0 |
| 2 | 2028-11-10 | 4,984.4 | 1,455.4 | 429.7 | 6,869.5 | 41.5% | 2,850.8 | 2,081.5 | 769.4 | 11.2% | 241.3 | 528.1 | 141.5 | 386.5 |
| 3 | 2029-11-10 | 4,934.6 | 1,469.9 | 446.8 | 6,851.4 | 41.4% | 2,836.5 | 2,062.3 | 774.2 | 11.3% | 246.5 | 527.7 | 141.4 | 386.3 |
| 4 | 2030-11-10 | 4,885.3 | 1,484.6 | 460.3 | 6,830.1 | 41.2% | 2,814.0 | 2,042.2 | 771.8 | 11.3% | 251.0 | 520.8 | 139.6 | 381.2 |
| 5 | 2031-11-10 | 4,836.4 | 1,499.5 | 469.5 | 6,805.3 | 41.0% | 2,790.2 | 2,028.0 | 762.2 | 11.2% | 255.2 | 507.0 | 135.9 | 371.1 |
| 6 | 2032-11-10 | 4,788.0 | 1,514.5 | 478.8 | 6,781.4 | 40.8% | 2,766.8 | 2,020.8 | 745.9 | 11.0% | 259.6 | 486.4 | 130.4 | 356.0 |
| 7 | 2033-11-10 | 4,740.2 | 1,529.6 | 483.6 | 6,753.4 | 40.5% | 2,735.1 | 2,005.8 | 729.4 | 10.8% | 257.9 | 471.4 | 126.3 | 345.1 |
| 8 | 2034-11-10 | 4,716.5 | 1,544.9 | 488.5 | 6,749.8 | 40.3% | 2,720.2 | 1,998.0 | 722.2 | 10.7% | 257.3 | 464.9 | 124.6 | 340.3 |
| 9 | 2035-11-10 | 4,716.5 | 1,560.4 | 493.4 | 6,770.2 | 40.0% | 2,708.1 | 1,990.4 | 717.6 | 10.6% | 258.1 | 459.5 | 123.2 | 336.4 |
| 10 | 2036-11-10 | 4,716.5 | 1,576.0 | 498.3 | 6,790.7 | 39.8% | 2,702.7 | 1,989.7 | 713.0 | 10.5% | 260.3 | 452.7 | 121.3 | 331.4 |

### Owner cash and operating balance sheet

| P | D&A | Capex | NWC | ΔNWC | Net investment | Net borrowing | Owner cash | OCF margin | Debt | Net PPE | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 235.8 | 222.0 | (62.7) | (5.7) | (19.6) | (14.3) | 391.3 | 5.6% | 3,351.7 | 1,092.1 | 1,981.4 |
| 2 | 233.6 | 206.1 | (64.1) | (1.4) | (28.9) | (21.1) | 394.3 | 5.7% | 3,330.5 | 1,064.6 | 1,952.5 |
| 3 | 229.5 | 191.8 | (64.5) | (0.4) | (38.1) | (27.9) | 396.5 | 5.8% | 3,302.6 | 1,027.0 | 1,914.5 |
| 4 | 225.4 | 184.4 | (64.9) | (0.4) | (41.4) | (30.3) | 392.3 | 5.7% | 3,272.3 | 986.0 | 1,873.1 |
| 5 | 221.2 | 183.7 | (65.5) | (0.5) | (37.9) | (27.8) | 381.3 | 5.6% | 3,244.5 | 948.6 | 1,835.1 |
| 6 | 217.0 | 189.9 | (66.0) | (0.5) | (27.6) | (20.2) | 363.4 | 5.4% | 3,224.3 | 921.4 | 1,807.5 |
| 7 | 212.7 | 202.6 | (66.5) | (0.6) | (10.7) | (7.8) | 348.0 | 5.2% | 3,216.5 | 911.3 | 1,796.8 |
| 8 | 209.2 | 222.7 | (66.6) | (0.1) | 13.4 | 9.8 | 336.7 | 5.0% | 3,226.3 | 924.8 | 1,810.2 |
| 9 | 206.5 | 243.7 | (66.2) | 0.4 | 37.7 | 27.6 | 326.3 | 4.8% | 3,253.9 | 962.0 | 1,847.8 |
| 10 | 203.7 | 261.4 | (65.8) | 0.4 | 58.2 | 42.6 | 315.8 | 4.7% | 3,296.4 | 1,019.8 | 1,906.0 |

P1 bridge:

\[
386.0+235.8-222.0-(-5.7)-14.3=\mathbf{391.3}
\]

### Partition tests

| Test | Threshold | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Pass |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Distress | None | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Revenue growth | O1 persistence | −3.78% | −0.96% | −0.26% | −0.31% | −0.36% | −0.35% | −0.41% | −0.05% | 0.30% | 0.30% | 0 |
| Store productivity | O1 persistence | −5.10% | −0.51% | 0.00% | −0.50% | −1.00% | −1.00% | −0.50% | −0.50% | 0.00% | 0.00% | 0 |
| Consolidated revenue | O2 requires P10 ≥ P1 | 6,936.3 | 6,869.5 | 6,851.4 | 6,830.1 | 6,805.3 | 6,781.4 | 6,753.4 | 6,749.8 | 6,770.2 | 6,790.7 | 0 |
| Store + direct | O4 indicator: ≥6 declines and P10 < P1 | 6,527.1 | 6,439.8 | 6,404.5 | 6,369.9 | 6,335.9 | 6,302.5 | 6,269.8 | 6,261.4 | 6,276.8 | 6,292.4 | 1 |
| Operating margin | O4: <10% twice in P6–P10 | 11.0% | 11.2% | 11.3% | 11.3% | 11.2% | 11.0% | 10.8% | 10.7% | 10.6% | 10.5% | 0 |
| Owner-cash margin | O4: ≤3% twice | 5.64% | 5.74% | 5.79% | 5.74% | 5.60% | 5.36% | 5.15% | 4.99% | 4.82% | 4.65% | 0 |
| Impairment/accelerated exits | O4 fourth indicator | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Assigned outcome | Only one O4 indicator; residual |  |  |  |  |  |  |  |  |  |  | **1** |

### Terminal and valuation

| Item | Value |
|---|---:|
| Terminal revenue | 6,858.6 |
| Terminal operating margin / income | 10.5% / 720.2 |
| Terminal D&A / capex | 205.8 / 264.1 |
| Terminal working-capital investment | 1.4 |
| Terminal net investment / borrowing | 59.7 / 43.7 |
| Terminal owner cash | 318.1 |
| Terminal growth | 1.0% |
| Reinvestment rate | 11.329% |
| Flow / balance-sheet marginal return | 8.827% / 8.740% |
| Terminal value | 3,837.4 |
| PV explicit / terminal | 2,353.5 / 1,578.5 |
| Plus excess assets | 225.7 |
| Equity value | 4,157.6 |
| **Per-share value** | **$20.52** |
| Net borrowing set to zero | $19.57 |
| `r − 100 bp` / `r + 100 bp` | $22.94 / $18.60 |
| P5 ratios held in terminal | $22.13 |

## O4 — Brand Impairment

Demand and promotional credibility deteriorate, supplier-finance support contracts, refinancing costs rise, and operating margin reaches a 5% trough before stabilizing at 7%. The path remains solvent and therefore separate from O5.

| Channel | P1 price | P1 volume | P10 price | P10 volume |
|---|---:|---:|---:|---:|
| Store | 1.00% | −11.88% | 1.00% | −3.96% |
| Direct | 1.00% | −4.95% | 1.00% | −1.98% |
| International/other | 1.50% | 8.37% | 1.50% | −2.46% |

### Income schedule

| P | End | Store | Direct | Other | Revenue | GM | Gross profit | Opex | Operating income | OM | Interest | Pretax | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 4,867.4 | 1,343.0 | 375.1 | 6,585.6 | 39.0% | 2,568.4 | 2,041.5 | 526.8 | 8.0% | 269.3 | 257.6 | 69.0 | 188.5 |
| 2 | 2028-11-10 | 4,478.0 | 1,302.7 | 393.9 | 6,174.6 | 38.0% | 2,346.4 | 1,914.1 | 432.2 | 7.0% | 285.6 | 146.6 | 39.3 | 107.3 |
| 3 | 2029-11-10 | 4,164.6 | 1,276.7 | 405.7 | 5,846.9 | 37.0% | 2,163.4 | 1,812.5 | 350.8 | 6.0% | 300.3 | 50.5 | 13.5 | 37.0 |
| 4 | 2030-11-10 | 3,914.7 | 1,251.2 | 413.8 | 5,579.6 | 36.5% | 2,036.6 | 1,729.7 | 306.9 | 5.5% | 314.1 | (7.3) | 0.0 | (7.3) |
| 5 | 2031-11-10 | 3,718.9 | 1,226.1 | 417.9 | 5,363.0 | 36.0% | 1,930.7 | 1,662.5 | 268.2 | 5.0% | 327.5 | (59.4) | 0.0 | (59.4) |
| 6 | 2032-11-10 | 3,533.0 | 1,213.9 | 417.9 | 5,164.8 | 35.5% | 1,833.5 | 1,575.3 | 258.2 | 5.0% | 324.2 | (66.0) | 0.0 | (66.0) |
| 7 | 2033-11-10 | 3,391.7 | 1,201.7 | 417.9 | 5,011.3 | 35.0% | 1,754.0 | 1,478.3 | 275.6 | 5.5% | 321.4 | (45.8) | 0.0 | (45.8) |
| 8 | 2034-11-10 | 3,256.0 | 1,189.7 | 413.7 | 4,859.5 | 35.0% | 1,700.8 | 1,409.2 | 291.6 | 6.0% | 303.9 | (12.4) | 0.0 | (12.4) |
| 9 | 2035-11-10 | 3,158.3 | 1,177.8 | 409.6 | 4,745.8 | 35.0% | 1,661.0 | 1,352.5 | 308.5 | 6.5% | 287.3 | 21.2 | 5.7 | 15.5 |
| 10 | 2036-11-10 | 3,063.6 | 1,166.0 | 405.5 | 4,635.1 | 35.0% | 1,622.3 | 1,297.8 | 324.5 | 7.0% | 287.3 | 37.1 | 10.0 | 27.2 |

### Owner cash and operating balance sheet

| P | D&A | Capex | NWC | ΔNWC | Net investment | Net borrowing | Owner cash | OCF margin | Debt | Net PPE | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 223.9 | 184.4 | (25.4) | 31.6 | (7.9) | (5.8) | 190.6 | 2.9% | 3,360.2 | 1,066.5 | 1,993.1 |
| 2 | 203.8 | 154.4 | (8.3) | 17.1 | (32.3) | (23.7) | 116.0 | 1.9% | 3,336.6 | 1,017.1 | 1,960.8 |
| 3 | 187.1 | 128.6 | 9.6 | 17.8 | (40.6) | (29.7) | 47.9 | 0.8% | 3,306.8 | 958.6 | 1,920.2 |
| 4 | 173.0 | 111.6 | 28.0 | 18.4 | (43.0) | (31.5) | 4.2 | 0.1% | 3,275.4 | 897.2 | 1,877.2 |
| 5 | 160.9 | 96.5 | 47.0 | 19.0 | (45.3) | (33.2) | (47.2) | −0.9% | 3,242.2 | 832.9 | 1,831.9 |
| 6 | 149.8 | 93.0 | 65.8 | 18.8 | (38.0) | (27.8) | (55.8) | −1.1% | 3,214.3 | 776.1 | 1,793.8 |
| 7 | 140.3 | 100.2 | 85.4 | 19.7 | (20.4) | (15.0) | (40.3) | −0.8% | 3,199.4 | 736.0 | 1,773.4 |
| 8 | 131.2 | 106.9 | 99.5 | 14.1 | (10.2) | (7.5) | (9.6) | −0.2% | 3,191.9 | 711.7 | 1,763.2 |
| 9 | 123.4 | 113.9 | 109.8 | 10.3 | 0.8 | 0.6 | 15.3 | 0.3% | 3,192.5 | 702.2 | 1,764.0 |
| 10 | 115.9 | 115.9 | 115.4 | 5.6 | 5.6 | 4.1 | 25.7 | 0.6% | 3,196.6 | 702.2 | 1,769.6 |

P1 bridge:

\[
188.5+223.9-184.4-31.6-5.8=\mathbf{190.6}
\]

### Partition tests

| Test | Threshold | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Pass |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Distress | None | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Revenue growth | O1 persistence | −8.65% | −6.24% | −5.31% | −4.57% | −3.88% | −3.70% | −2.97% | −3.03% | −2.34% | −2.33% | 0 |
| Consolidated revenue | O2 requires P10 ≥ P1 | 6,585.6 | 6,174.6 | 5,846.9 | 5,579.6 | 5,363.0 | 5,164.8 | 5,011.3 | 4,859.5 | 4,745.8 | 4,635.1 | 0 |
| Store + direct | ≥6 declines; P10 < P1 | 6,210.5 | 5,780.8 | 5,441.2 | 5,165.8 | 4,945.1 | 4,746.9 | 4,593.4 | 4,445.7 | 4,336.2 | 4,229.6 | 1 |
| Operating margin | <10% twice during P6–P10 | 8.0% | 7.0% | 6.0% | 5.5% | 5.0% | 5.0% | 5.5% | 6.0% | 6.5% | 7.0% | 1 |
| Owner-cash margin | ≤3% twice | 2.89% | 1.88% | 0.82% | 0.08% | −0.88% | −1.08% | −0.80% | −0.20% | 0.32% | 0.55% | 1 |
| Impairment/closures flag | Material event | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| Assigned outcome | ≥2 impairment indicators |  |  |  |  |  |  |  |  |  |  | **1** |

### Terminal and valuation

| Item | Value |
|---|---:|
| Terminal revenue | 4,635.1 |
| Terminal operating margin / income | 7.0% / 324.5 |
| Terminal D&A / capex | 115.9 / 115.9 |
| Terminal working-capital investment | 0.0 |
| Terminal net investment / borrowing | 0.0 / 0.0 |
| Terminal owner cash | 26.9 |
| Terminal growth / reinvestment rate | 0.0% / 0.0% |
| Terminal value | 289.7 |
| PV explicit / terminal | 239.2 / 119.2 |
| Plus excess assets | 225.7 |
| Equity value | 584.0 |
| **Per-share value** | **$2.88** |
| Net borrowing set to zero | $3.00 |
| `r − 100 bp` / `r + 100 bp` | $3.02 / $2.77 |
| P5 ratios held in terminal | $0.70 |

Holding P5 ratios reduces value because P5 is the trough; the reported value assumes survival and partial operating stabilization without returning to historical margins.

## O5 — Financial Restructuring

This path is valued by pre-event owner funding and common recovery rather than a going-concern terminal value. Ordinary unsecured refinancing is unavailable; no ordinary net borrowing is credited.

### Pre-event bridge

| P1 item | Amount |
|---|---:|
| Revenue | 6,056.7 |
| Operating income, 2.0% margin | 121.1 |
| Interest, 10% on opening debt | (336.6) |
| Pretax and net income | (215.5) |
| D&A | 181.7 |
| Capex | (121.1) |
| Working-capital investment | (199.3) |
| Other reinvestment | — |
| Net borrowing | — |
| **Owner cash/common receipt** | **(354.2)** |

### Recovery

| P2 liquidation input | Amount |
|---|---:|
| Minimum operating cash | 350.0 |
| Provisional excess cash | 110.7 |
| Easton assets | 115.0 |
| Accounts receivable at 80% | 123.2 |
| Inventory at 50% | 441.5 |
| Other current operating assets at 25% | 34.5 |
| PPE at 25% | 276.5 |
| Other operating assets at 25% | 13.3 |
| **Optimistic liquidation assets** | **1,464.6** |
| Pro-forma debt | (3,366.0) |
| Lease liabilities | (1,130.0) |
| **Common residual before AP/accruals** | **(3,031.4)** |

The residual excludes accounts payable, accrued expenses, transaction costs and other senior claims, so it is already an optimistic bound.

| Test | P1 | P2 | P3–P10 | Pass |
|---|---:|---:|---:|---:|
| Defined restructuring/default event | 0 | 1 | Absorbing | **1** |
| Ordinary refinancing available | 0 | 0 | — | 1 |
| Assigned outcome | 0 | 1 | Permanent | **1** |

Discounting the P1 shortfall and P2 residual produces an unfloored value of **−$14.12 per share**. The common-equity floor binds, so reported value is **$0.00**. The zero-net-borrowing value is also zero.

## Financing and terminal findings

- The opening balance sheet contains `$4,597m` of gross operating assets, `$2,001m` of net operating capital and `$3,366m` of pro-forma carrying debt. The gross-capital definition prevents BBWI’s negative accounting equity from producing a nonsensical financing share above 100%.
- Supplier finance remains an operating liability. O1–O3 hold the `$208m` balance flat; O4 reduces it, forcing cash back into working capital.
- All operating outcomes use the same `L` because the filing shows `$623m` ABL availability, no ABL borrowing, staggered fixed-rate notes and no outcome-specific lender commitment that supports a different share. [M3]
- Owners fund any negative owner cash at `r`; no additional shares are issued. O4 therefore includes negative P5–P8 owner cash without artificially increasing its diluted denominator.
- No terminal marginal return exceeds the 9.29% hurdle. O1’s highest measure is 9.231%, so even the upside does not capitalize the outcome-dependent brand/data advantages as a permanent structural moat.
- P10 growth is within approximately two percentage points of terminal growth in every outcome. O4’s −2.33% P10 decline is the widest residual gap and is followed by a zero-growth terminal stabilization judgment.
- The pre-fade sensitivity holds P5 operating margin, D&A, capex and working-capital ratios in the terminal calculation while leaving P1–P10 cash flows unchanged.

## Limitations

- Q3 FY2026 results were unavailable on the valuation date. Consequently, valuation-date cash and seasonal working capital cannot be established precisely.
- The `$110.671m` excess-cash amount is a known-outflow proxy, not a contemporaneous bank balance.
- Easton’s `$115m` is carrying value, not an appraised or contracted sale value. Its dollar-for-dollar inclusion follows the model-stage instruction but may overstate or understate realizable proceeds.
- BBWI does not disclose channel contribution margins, wholesale contract duration, customer overlap, four-wall store economics or controlled loyalty incrementality. Outcome-specific paths therefore remain judgments bounded by disclosed consolidated results.
- The operating balance sheet necessarily aggregates leases, goodwill, intangibles, deferred taxes and related operating liabilities into other net operating capital because BBWI does not supply outcome-level balance-sheet drivers for those items.
- O5 recovery cannot be estimated precisely without collateral priority, inventory liquidation experience, restructuring costs and complete claim balances. Zero common recovery is the supported judgment.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 27% → 27% | Not modeled → **$38.30** |
| M2 | O2 | 18% → 18% | Not modeled → **$27.78** |
| M3 | O3 | 36% → 36% | Not modeled → **$20.52** |
| M4 | O4 | 16% → 16% | Not modeled → **$2.88** |
| M5 | O5 | 3% → 3% | Not modeled → **$0.00** |
| M6 | Weighted scenario value | 100% → 100% | Not modeled → **$23.19** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand Renewal | 27% | **$38.30** |
| O2 | Channel Migration | 18% | **$27.78** |
| O3 | Managed Plateau | 36% | **$20.52** |
| O4 | Brand Impairment | 16% | **$2.88** |
| O5 | Financial Restructuring | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$23.19** |