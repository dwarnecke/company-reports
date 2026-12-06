Constants — `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield (2026-11-13, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 11/13/2026 row, 10 Year column) `+ 4.41%` Damodaran implied U.S. ERP, trailing-12-month adjusted payout (2026-11-01, [Damodaran Online, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-15`; diluted shares `392.746774m`; excess assets `$1,511.7m`; `L = 42.3267% = $2,928.5m debt / ($5,502.0m book equity + $2,928.5m debt − $1,511.7m excess assets) = $2,928.5m / $6,918.8m pro-forma operating invested capital`; schedules are USD millions except per-share values and rates.

# VRT forward DCF

The six Weigh outcomes and their probabilities remain unchanged. Their probability-weighted scenario value is **$108.65 per share**. This is a scenario value, not a statistical expectation, and the market quote was not used.

| Outcome | Probability | Value/share | Net borrowing = zero | `r − 100 bp` | `r + 100 bp` | Hold year-5 ratios thereafter |
|---|---:|---:|---:|---:|---:|---:|
| O1 Systems leader | 31% | $154.49 | $135.60 | $184.89 | $132.69 | $172.97 |
| O2 Competitive parity | 38% | $105.94 | $93.75 | $124.02 | $92.61 | $119.56 |
| O3 Power bottleneck | 11% | $91.41 | $78.24 | $108.36 | $78.96 | $104.55 |
| O4 Buyer control | 8% | $60.99 | $54.29 | $69.99 | $54.21 | $63.04 |
| O5 Demand reset | 6% | $51.48 | $46.72 | $59.10 | $45.65 | $51.55 |
| O6 Execution fracture | 6% | $41.36 | $35.53 | $48.44 | $35.99 | $36.16 |
| Probability-weighted | 100% | **$108.65** | — | — | — | — |

No equity floor binds. O6 includes a negative `$385.1m` owner-cash flow in period 2, funded by owners at `r` with no change in the share count.

## Construction and accounting

Period 1 covers 2026-11-16 through 2027-11-15. Revenue equals:

`46/92 × Q4 2026 guidance midpoint + 319/365 × outcome FY2027 revenue`

Thus no operating receipt earned before the valuation date is included. The `$1.45bn` UIG purchase completed on October 27 is reflected by reducing excess cash and increasing operating invested capital. Other operating cash generated from October 1 through November 15 is treated as absorbed in the `$750m` minimum operating-cash balance and current operating accounts; it is neither forecast as a future receipt nor added again to excess assets.

The model is a direct equity DCF:

`owner cash = normalized net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`

SBC remains an expense in EBIT and net income. No SBC addback, buyback accretion, dividends, or separate acquisition line is used.

Every period rolls forward:

- `IC ending = IC opening + capex − D&A + WC investment + other reinvestment`
- `net borrowing = L × net investment`
- `debt ending = debt opening + net borrowing`
- interest is charged on opening debt
- terminal value at period 10 is `owner cash period 11 / (r − g)`.

The zero-net-borrowing values hold debt constant, retain interest on that debt and require owners to fund all incremental investment.

## Period-1 checks

The latest-quarter comparators are sourced or derived from Q3 2026: revenue `$4,312.8m × 4 = $17,251.2m`; GAAP/adjusted operating margins `22.81%/25.20%`; capex plus software `($139.1m + $2.7m) × 4 = $567.2m`; D&A `($39.8m + $68.1m) × 4 = $431.6m`; and effective tax `23.15%`. Q4 guidance annualizes to `$17,652.0m`, with implied GAAP/adjusted margins of `24.33%/25.78%` and tax of `22.74%`. Full-year guidance implies GAAP/adjusted margins of `21.40%/23.99%`, tax of `20.61%`, and capex of approximately `$586m` at 4% of revenue. These are derived from the [Q3 release, result and guidance tables and GAAP reconciliations](https://investors.vertiv.com/news/news-details/2026/Vertiv-Reports-Strong-Third-Quarter-2026-with-Net-Sales-Growth-of-61-Organic-Orders-Growth-over-100-and-Diluted-EPS-Growth-of-91-Adjusted-Diluted-EPS-Growth-of-78-Raises-Full-Year-2026-Guidance-Across-All-Key-Metrics/).

| Outcome / line | Outcome period 1 | Guidance comparator | Latest-quarter annualized, excluding identified one-offs | Management target or signed contract |
|---|---:|---:|---:|---|
| O1 Revenue | 17,570.9 | Q4 annualized 17,652.0; FY2026 14,650.0 | 17,251.2 | 20%–22% organic CAGR through 2030; no signed revenue amount disclosed |
| O1 EBIT margin | 23.0% GAAP | Q4 24.33% GAAP / 25.78% adjusted | 22.81% GAAP / 25.20% adjusted | Approximately 27%+ adjusted in 2030 |
| O1 Capex | 702.8 / 4.0% | FY2026 approximately 586 / 4.0% | 567.2 / 3.29% | No later numeric target |
| O1 D&A | 562.3 / 3.2% | Q4 intangible amortization 63.9; total D&A not guided | 431.6 / 2.50% | No target |
| O1 Tax | 23.5% | Q4 22.74%; FY2026 20.61% | 23.15% | No target |
| O2 Revenue | 16,802.7 | Same | 17,251.2 | Same long-term target; no contract amount |
| O2 EBIT margin | 22.0% | Same | Same | Approximately 27%+ adjusted in 2030 |
| O2 Capex | 638.5 / 3.8% | 586 / 4.0% | 567.2 / 3.29% | No later target |
| O2 D&A | 537.7 / 3.2% | Total D&A not guided | 431.6 / 2.50% | No target |
| O2 Tax | 23.5% | 22.74% / 20.61% | 23.15% | No target |
| O3 Revenue | 13,985.9 | Same | 17,251.2 | Same target, conditional on power and project availability |
| O3 EBIT margin | 15.0% | Same | Same | Same 2030 target |
| O3 Capex | 629.4 / 4.5% | 586 / 4.0% | 567.2 / 3.29% | No later target |
| O3 D&A | 489.5 / 3.5% | Total D&A not guided | 431.6 / 2.50% | No target |
| O3 Tax | 23.5% | 22.74% / 20.61% | 23.15% | No target |
| O4 Revenue | 16,034.5 | Same | 17,251.2 | Same target; buyer-control mechanism prevents achievement |
| O4 EBIT margin | 19.0% | Same | Same | Same 2030 target |
| O4 Capex | 561.2 / 3.5% | 586 / 4.0% | 567.2 / 3.29% | No later target |
| O4 D&A | 513.1 / 3.2% | Total D&A not guided | 431.6 / 2.50% | No target |
| O4 Tax | 23.5% | 22.74% / 20.61% | 23.15% | No target |
| O5 Revenue | 15,650.4 | Same | 17,251.2 | Same target; demand-reset mechanism prevents achievement |
| O5 EBIT margin | 18.0% | Same | Same | Same 2030 target |
| O5 Capex | 469.5 / 3.0% | 586 / 4.0% | 567.2 / 3.29% | No later target |
| O5 D&A | 532.1 / 3.4% | Total D&A not guided | 431.6 / 2.50% | No target |
| O5 Tax | 23.5% | 22.74% / 20.61% | 23.15% | No target |
| O6 Revenue | 13,089.6 | Same | 17,251.2 | Same target; execution failure prevents achievement |
| O6 EBIT margin | 12.0% | Same | Same | Same 2030 target |
| O6 Capex | 589.0 / 4.5% | 586 / 4.0% | 567.2 / 3.29% | No later target |
| O6 D&A | 523.6 / 4.0% | Total D&A not guided | 431.6 / 2.50% | No target |
| O6 Tax | 23.5% | 22.74% / 20.61% | 23.15% | No target |

The management comparators come from Vertiv’s 2026 investor conference: `20%–22%` 2025–2030 organic CAGR, approximately `$26bn` 2030 revenue, `27%+` adjusted operating margin, and `95%–100%` adjusted FCF conversion ([company presentation, pages 39, 44–45](https://s205.q4cdn.com/554782763/files/doc_presentations/2026/05/22/Vertiv-2026-Investor-Conference_May-19-2026.pdf)).

Material deviations are intentional:

- O3 revenue is 18.9% below the Q3 annualized rate because grid, permitting and construction delays defer shipments. Its 15% margin reflects factory under-absorption, and 7% WC investment captures inventory and project-account buildup.
- O5 revenue is 9.3% below the run rate in period 1 and falls another 10.3% in period 2; the 18%/12% margins represent broad demand deleveraging.
- O6 revenue is 24.1% below the run rate and margin is 12%, falling to 5% in period 2, because this is a company-specific factory, project, product or integration failure.
- O3 and O6 use 4.5% capex, above the 4% guidance rate, because committed expansion cannot be stopped immediately and remediation adds spending.
- O1–O4 D&A exceeds the latest-quarter rate because the model includes the newly acquired operating asset base. O5–O6 add stress-period amortization and underutilized capacity.
- The 23.5% normalized tax rate is FY2025 tax expense `$409.1m / $1,741.9m` pretax income. The lower FY2026 guidance rate is not extrapolated.

## O1 — Systems leader

Integrated systems and service attachment produce share gains, with the Americas leading. GAAP EBIT margin peaks at 24.5% and fades to 22%. Value is `$154.49`; setting net borrowing to zero gives `$135.60`.

| P / end | Americas | APAC | EMEA | Revenue | Growth | EBIT margin | EBIT |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 12,176.8 | 3,175.0 | 2,219.2 | 17,570.9 | 1.9% | 23.0% | 4,041.3 |
| 2 / 2028-11-15 | 14,368.6 | 3,683.0 | 2,529.9 | 20,581.4 | 17.1% | 23.5% | 4,836.6 |
| 3 / 2029-11-15 | 16,523.9 | 4,198.6 | 2,833.5 | 23,555.9 | 14.5% | 24.0% | 5,653.4 |
| 4 / 2030-11-15 | 18,672.0 | 4,702.4 | 3,116.8 | 26,491.2 | 12.5% | 24.5% | 6,490.3 |
| 5 / 2031-11-15 | 20,725.9 | 5,172.7 | 3,366.1 | 29,264.7 | 10.5% | 24.5% | 7,169.9 |
| 6 / 2032-11-15 | 22,487.6 | 5,586.5 | 3,601.8 | 31,675.9 | 8.2% | 24.0% | 7,602.2 |
| 7 / 2033-11-15 | 24,061.8 | 5,949.6 | 3,799.9 | 33,811.2 | 6.7% | 23.5% | 7,945.6 |
| 8 / 2034-11-15 | 25,505.5 | 6,276.8 | 3,982.3 | 35,764.5 | 5.8% | 23.0% | 8,225.8 |
| 9 / 2035-11-15 | 26,729.7 | 6,559.3 | 4,141.6 | 37,430.6 | 4.7% | 22.5% | 8,421.9 |
| 10 / 2036-11-15 | 27,798.9 | 6,821.6 | 4,298.9 | 38,919.5 | 4.0% | 22.0% | 8,562.3 |

| P | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150.2 | 914.4 | 2,976.7 | 562.3 | 702.8 | 351.4 | 351.4 | 357.0 | 2,490.3 | 7,762.2 | 3,285.5 | 2,273.0 |
| 2 | 168.5 | 1,097.0 | 3,571.1 | 642.6 | 800.4 | 370.5 | 465.5 | 420.6 | 2,998.0 | 8,755.9 | 3,706.1 | 2,497.6 |
| 3 | 204.6 | 1,280.5 | 4,168.4 | 717.1 | 889.9 | 353.3 | 594.4 | 474.3 | 3,522.2 | 9,876.4 | 4,180.4 | 2,678.3 |
| 4 | 230.8 | 1,471.0 | 4,788.6 | 785.9 | 971.3 | 317.9 | 737.8 | 525.3 | 4,072.8 | 11,117.5 | 4,705.7 | 2,826.7 |
| 5 | 259.8 | 1,623.9 | 5,286.2 | 845.4 | 1,040.5 | 292.6 | 891.6 | 583.8 | 4,490.7 | 12,496.9 | 5,289.5 | 2,844.8 |
| 6 | 292.0 | 1,717.9 | 5,592.3 | 890.4 | 1,091.1 | 253.4 | 1,047.9 | 635.7 | 4,726.1 | 13,998.8 | 5,925.2 | 2,732.7 |
| 7 | 327.1 | 1,790.4 | 5,828.2 | 924.2 | 1,127.0 | 236.7 | 1,207.1 | 697.0 | 4,878.5 | 15,645.4 | 6,622.2 | 2,574.7 |
| 8 | 365.5 | 1,847.2 | 6,013.1 | 949.7 | 1,152.4 | 214.6 | 1,370.4 | 756.6 | 4,982.1 | 17,433.1 | 7,378.8 | 2,399.9 |
| 9 | 407.3 | 1,883.4 | 6,131.1 | 964.9 | 1,164.5 | 187.2 | 1,532.2 | 812.2 | 5,024.4 | 19,352.0 | 8,191.1 | 2,209.1 |
| 10 | 452.1 | 1,905.9 | 6,204.3 | 973.0 | 1,167.6 | 194.6 | 1,694.9 | 882.1 | 5,002.3 | 21,436.2 | 9,073.2 | 2,007.5 |

## O2 — Competitive parity

Open standards and multi-vendor sourcing preserve competition. Vertiv grows with the served market but terminal returns fade to `r`. Value is `$105.94`; with no net borrowing, `$93.75`.

| P / end | Americas | APAC | EMEA | Revenue | Growth | EBIT margin | EBIT |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 11,644.4 | 3,036.2 | 2,122.2 | 16,802.7 | -2.6% | 22.0% | 3,696.6 |
| 2 / 2028-11-15 | 13,041.7 | 3,370.1 | 2,334.4 | 18,746.2 | 11.6% | 22.5% | 4,217.9 |
| 3 / 2029-11-15 | 14,345.9 | 3,673.5 | 2,521.1 | 20,540.5 | 9.6% | 22.5% | 4,621.6 |
| 4 / 2030-11-15 | 15,493.6 | 3,967.3 | 2,697.6 | 22,158.5 | 7.9% | 22.2% | 4,919.2 |
| 5 / 2031-11-15 | 16,578.1 | 4,245.0 | 2,859.5 | 23,682.6 | 6.9% | 22.0% | 5,210.2 |
| 6 / 2032-11-15 | 17,572.8 | 4,499.7 | 3,002.4 | 25,075.0 | 5.9% | 21.5% | 5,391.1 |
| 7 / 2033-11-15 | 18,539.3 | 4,724.7 | 3,137.5 | 26,401.6 | 5.3% | 21.0% | 5,544.3 |
| 8 / 2034-11-15 | 19,429.2 | 4,937.3 | 3,263.0 | 27,629.6 | 4.7% | 20.5% | 5,664.1 |
| 9 / 2035-11-15 | 20,245.2 | 5,134.8 | 3,383.8 | 28,763.8 | 4.1% | 20.0% | 5,752.8 |
| 10 / 2036-11-15 | 21,014.5 | 5,324.8 | 3,502.2 | 29,841.6 | 3.7% | 19.5% | 5,819.1 |

| P | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150.2 | 833.4 | 2,713.0 | 537.7 | 638.5 | 336.1 | 252.0 | 291.6 | 2,315.7 | 7,607.7 | 3,220.1 | 2,113.6 |
| 2 | 165.2 | 952.4 | 3,100.3 | 587.4 | 695.7 | 337.4 | 324.5 | 326.0 | 2,656.1 | 8,378.0 | 3,546.1 | 2,212.8 |
| 3 | 195.7 | 1,040.1 | 3,385.8 | 629.9 | 744.0 | 308.1 | 403.1 | 349.3 | 2,909.8 | 9,203.3 | 3,895.5 | 2,212.6 |
| 4 | 215.0 | 1,105.5 | 3,598.7 | 664.8 | 782.9 | 265.9 | 486.1 | 368.3 | 3,096.8 | 10,073.5 | 4,263.8 | 2,149.4 |
| 5 | 235.4 | 1,169.1 | 3,805.7 | 694.7 | 815.7 | 236.8 | 574.3 | 394.6 | 3,268.1 | 11,005.7 | 4,658.3 | 2,070.3 |
| 6 | 257.1 | 1,206.5 | 3,927.5 | 718.8 | 841.4 | 225.7 | 666.1 | 429.3 | 3,342.5 | 12,020.0 | 5,087.7 | 1,932.7 |
| 7 | 280.8 | 1,236.9 | 4,026.6 | 739.2 | 862.5 | 211.2 | 762.3 | 464.2 | 3,394.0 | 13,116.8 | 5,551.9 | 1,791.2 |
| 8 | 306.5 | 1,259.0 | 4,098.6 | 755.2 | 878.0 | 193.4 | 861.7 | 498.6 | 3,419.2 | 14,294.7 | 6,050.5 | 1,647.1 |
| 9 | 334.0 | 1,273.4 | 4,145.4 | 767.0 | 888.5 | 201.3 | 963.6 | 544.5 | 3,403.5 | 15,581.0 | 6,594.9 | 1,496.4 |
| 10 | 364.0 | 1,281.9 | 4,173.1 | 775.9 | 895.2 | 208.9 | 1,068.7 | 591.3 | 3,367.5 | 16,978.0 | 7,186.2 | 1,351.4 |

## O3 — Power bottleneck

Grid, permit and construction constraints delay shipments, generate a working-capital build and then a catch-up cycle. Value is `$91.41`; with no net borrowing, `$78.24`.

| P / end | Americas | APAC | EMEA | Revenue | Growth | EBIT margin | EBIT |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 9,692.3 | 2,527.2 | 1,766.4 | 13,985.9 | -18.9% | 15.0% | 2,097.9 |
| 2 / 2028-11-15 | 10,080.0 | 2,603.0 | 1,801.7 | 14,484.7 | 3.6% | 14.0% | 2,027.9 |
| 3 / 2029-11-15 | 11,995.2 | 3,045.5 | 2,072.0 | 17,112.7 | 18.1% | 18.0% | 3,080.3 |
| 4 / 2030-11-15 | 13,914.5 | 3,502.3 | 2,341.3 | 19,758.1 | 15.5% | 20.0% | 3,951.6 |
| 5 / 2031-11-15 | 15,723.3 | 3,922.6 | 2,575.5 | 22,221.4 | 12.5% | 21.0% | 4,666.5 |
| 6 / 2032-11-15 | 17,295.7 | 4,275.6 | 2,781.5 | 24,352.8 | 9.6% | 21.0% | 5,114.1 |
| 7 / 2033-11-15 | 18,592.8 | 4,574.9 | 2,948.4 | 26,116.2 | 7.2% | 20.5% | 5,353.8 |
| 8 / 2034-11-15 | 19,671.2 | 4,817.4 | 3,089.9 | 27,578.6 | 5.6% | 20.0% | 5,515.7 |
| 9 / 2035-11-15 | 20,595.8 | 5,029.4 | 3,213.5 | 28,838.7 | 4.6% | 19.5% | 5,623.5 |
| 10 / 2036-11-15 | 21,399.0 | 5,220.5 | 3,326.0 | 29,945.5 | 3.8% | 19.0% | 5,689.6 |

| P | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150.2 | 457.7 | 1,490.0 | 489.5 | 629.4 | 979.0 | 139.9 | 532.8 | 764.0 | 8,177.5 | 3,461.3 | 697.3 |
| 2 | 177.6 | 434.8 | 1,415.5 | 521.5 | 579.4 | 579.4 | 203.3 | 355.8 | 930.7 | 9,018.1 | 3,817.1 | 775.3 |
| 3 | 210.7 | 674.4 | 2,195.2 | 598.9 | 650.3 | -171.1 | 309.2 | 80.2 | 2,086.0 | 9,207.5 | 3,897.2 | 1,586.2 |
| 4 | 215.1 | 878.1 | 2,858.4 | 652.0 | 711.3 | 296.4 | 436.7 | 335.4 | 2,401.5 | 9,999.8 | 4,232.6 | 1,666.7 |
| 5 | 233.6 | 1,041.7 | 3,391.1 | 711.1 | 755.5 | 222.2 | 580.7 | 358.7 | 2,902.4 | 10,847.2 | 4,591.3 | 1,838.7 |
| 6 | 253.4 | 1,142.3 | 3,718.4 | 754.9 | 779.3 | 194.8 | 734.6 | 403.7 | 3,168.3 | 11,801.0 | 4,995.0 | 1,832.0 |
| 7 | 275.7 | 1,193.4 | 3,884.7 | 783.5 | 809.6 | 182.8 | 893.2 | 466.5 | 3,249.1 | 12,903.1 | 5,461.5 | 1,714.8 |
| 8 | 301.5 | 1,225.3 | 3,988.9 | 827.4 | 827.4 | 165.5 | 1,054.4 | 516.3 | 3,285.3 | 14,123.0 | 5,977.8 | 1,582.6 |
| 9 | 330.0 | 1,244.0 | 4,049.6 | 865.2 | 865.2 | 144.2 | 1,218.9 | 577.0 | 3,263.4 | 15,486.1 | 6,554.8 | 1,434.8 |
| 10 | 361.8 | 1,252.0 | 4,075.8 | 898.4 | 898.4 | 149.7 | 1,386.5 | 650.2 | 3,189.8 | 17,022.3 | 7,205.0 | 1,280.1 |

## O4 — Buyer control

Large buyers multi-source and internalize design, reducing pricing and content growth. Value is `$60.99`; with no net borrowing, `$54.29`.

| P / end | Americas | APAC | EMEA | Revenue | Growth | EBIT margin | EBIT |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 11,112.0 | 2,897.3 | 2,025.1 | 16,034.5 | -7.1% | 19.0% | 3,046.6 |
| 2 / 2028-11-15 | 11,723.2 | 3,085.7 | 2,146.6 | 16,955.5 | 5.7% | 18.0% | 3,052.0 |
| 3 / 2029-11-15 | 12,016.3 | 3,193.7 | 2,211.0 | 17,421.0 | 2.7% | 17.0% | 2,961.6 |
| 4 / 2030-11-15 | 12,076.3 | 3,241.6 | 2,233.1 | 17,551.1 | 0.7% | 16.5% | 2,895.9 |
| 5 / 2031-11-15 | 12,257.5 | 3,322.6 | 2,277.8 | 17,857.9 | 1.7% | 16.0% | 2,857.3 |
| 6 / 2032-11-15 | 12,563.9 | 3,422.3 | 2,346.1 | 18,332.4 | 2.7% | 16.0% | 2,933.2 |
| 7 / 2033-11-15 | 12,940.8 | 3,542.1 | 2,428.3 | 18,911.2 | 3.2% | 16.0% | 3,025.8 |
| 8 / 2034-11-15 | 13,354.9 | 3,666.1 | 2,513.3 | 19,534.2 | 3.3% | 16.0% | 3,125.5 |
| 9 / 2035-11-15 | 13,795.7 | 3,794.4 | 2,601.2 | 20,191.2 | 3.4% | 16.0% | 3,230.6 |
| 10 / 2036-11-15 | 14,250.9 | 3,927.2 | 2,692.3 | 20,870.3 | 3.4% | 16.0% | 3,339.3 |

| P | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150.2 | 680.6 | 2,215.7 | 513.1 | 561.2 | 320.7 | 80.2 | 190.0 | 1,956.8 | 7,367.8 | 3,118.5 | 1,786.0 |
| 2 | 160.0 | 679.6 | 2,212.4 | 538.8 | 574.6 | 305.2 | 147.4 | 206.7 | 1,930.7 | 7,856.2 | 3,325.3 | 1,608.5 |
| 3 | 183.6 | 652.8 | 2,125.2 | 549.7 | 571.0 | 261.3 | 215.8 | 211.0 | 1,837.7 | 8,354.6 | 3,536.2 | 1,397.4 |
| 4 | 195.2 | 634.7 | 2,066.1 | 549.9 | 555.8 | 210.6 | 282.3 | 211.1 | 1,778.4 | 8,853.4 | 3,747.3 | 1,234.3 |
| 5 | 206.9 | 622.8 | 2,027.6 | 555.6 | 545.7 | 178.6 | 353.2 | 220.9 | 1,726.6 | 9,375.2 | 3,968.2 | 1,093.8 |
| 6 | 219.0 | 637.8 | 2,076.3 | 566.3 | 539.8 | 146.7 | 430.3 | 233.0 | 1,758.8 | 9,925.7 | 4,201.2 | 1,017.0 |
| 7 | 231.9 | 656.6 | 2,137.3 | 579.9 | 535.8 | 132.4 | 513.8 | 254.8 | 1,790.1 | 10,527.7 | 4,456.0 | 944.8 |
| 8 | 246.0 | 676.7 | 2,202.8 | 594.7 | 531.8 | 117.2 | 602.8 | 278.1 | 1,823.8 | 11,184.8 | 4,734.2 | 878.6 |
| 9 | 261.3 | 697.8 | 2,271.5 | 610.2 | 527.2 | 101.0 | 697.7 | 302.9 | 1,858.7 | 11,900.5 | 5,037.1 | 817.2 |
| 10 | 278.0 | 719.4 | 2,341.8 | 626.1 | 521.8 | 104.4 | 798.3 | 337.9 | 1,881.4 | 12,698.8 | 5,375.0 | 755.0 |

## O5 — Demand reset

AI infrastructure spending resets broadly, followed by a lower-growth recovery. Value is `$51.48`; with no net borrowing, `$46.72`.

| P / end | Americas | APAC | EMEA | Revenue | Growth | EBIT margin | EBIT |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 10,845.8 | 2,827.9 | 1,976.6 | 15,650.4 | -9.3% | 18.0% | 2,817.1 |
| 2 / 2028-11-15 | 9,652.8 | 2,573.4 | 1,818.5 | 14,044.7 | -10.3% | 12.0% | 1,685.4 |
| 3 / 2029-11-15 | 9,266.7 | 2,522.0 | 1,800.3 | 13,588.9 | -3.2% | 10.0% | 1,358.9 |
| 4 / 2030-11-15 | 9,730.0 | 2,673.3 | 1,890.3 | 14,293.6 | 5.2% | 13.0% | 1,858.2 |
| 5 / 2031-11-15 | 10,362.5 | 2,833.7 | 1,994.3 | 15,190.4 | 6.3% | 15.0% | 2,278.6 |
| 6 / 2032-11-15 | 10,932.4 | 2,975.4 | 2,088.0 | 15,995.8 | 5.3% | 16.0% | 2,559.3 |
| 7 / 2033-11-15 | 11,446.2 | 3,103.3 | 2,171.5 | 16,721.0 | 4.5% | 16.5% | 2,759.0 |
| 8 / 2034-11-15 | 11,904.1 | 3,221.2 | 2,247.5 | 17,372.8 | 3.9% | 16.5% | 2,866.5 |
| 9 / 2035-11-15 | 12,308.8 | 3,327.5 | 2,315.0 | 17,951.3 | 3.3% | 16.5% | 2,962.0 |
| 10 / 2036-11-15 | 12,678.1 | 3,427.3 | 2,379.8 | 18,485.2 | 3.0% | 16.5% | 3,050.1 |

| P | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150.2 | 626.7 | 2,040.1 | 532.1 | 469.5 | 626.0 | 0.0 | 238.5 | 1,715.2 | 7,482.2 | 3,167.0 | 1,565.5 |
| 2 | 162.5 | 357.9 | 1,165.0 | 533.7 | 351.1 | 1,123.6 | 55.6 | 421.8 | 590.2 | 8,478.9 | 3,588.8 | 491.7 |
| 3 | 198.1 | 272.8 | 888.0 | 530.0 | 271.8 | -407.7 | 107.7 | -236.3 | 1,209.9 | 7,920.7 | 3,352.6 | 920.0 |
| 4 | 185.1 | 393.2 | 1,279.9 | 528.9 | 314.5 | 142.9 | 169.9 | 41.7 | 1,223.2 | 8,019.1 | 3,394.2 | 848.9 |
| 5 | 187.4 | 491.4 | 1,599.8 | 531.7 | 364.6 | 121.5 | 240.8 | 82.6 | 1,487.2 | 8,214.3 | 3,476.8 | 942.1 |
| 6 | 191.9 | 556.3 | 1,811.1 | 543.9 | 399.9 | 112.0 | 316.9 | 120.6 | 1,646.7 | 8,499.2 | 3,597.4 | 952.2 |
| 7 | 198.6 | 601.7 | 1,958.7 | 551.8 | 418.0 | 100.3 | 397.5 | 154.1 | 1,748.7 | 8,863.3 | 3,751.5 | 922.9 |
| 8 | 207.1 | 625.0 | 2,034.5 | 555.9 | 434.3 | 86.9 | 481.8 | 189.2 | 1,776.6 | 9,310.4 | 3,940.8 | 855.8 |
| 9 | 217.5 | 644.9 | 2,099.5 | 574.4 | 448.8 | 89.8 | 569.0 | 225.6 | 1,792.0 | 9,843.5 | 4,166.4 | 787.9 |
| 10 | 230.0 | 662.7 | 2,157.4 | 591.5 | 462.1 | 92.4 | 659.2 | 263.4 | 1,798.5 | 10,465.7 | 4,429.8 | 721.8 |

## O6 — Execution fracture

Company-specific factory, project, product or acquisition-integration failures create losses before a solvent repair. Value is `$41.36`; with no net borrowing, `$35.53`.

| P / end | Americas | APAC | EMEA | Revenue | Growth | EBIT margin | EBIT |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 9,071.2 | 2,365.2 | 1,653.2 | 13,089.6 | -24.1% | 12.0% | 1,570.8 |
| 2 / 2028-11-15 | 8,073.4 | 2,152.4 | 1,520.9 | 11,746.7 | -10.3% | 5.0% | 587.3 |
| 3 / 2029-11-15 | 8,800.0 | 2,324.5 | 1,627.4 | 12,751.9 | 8.6% | 9.0% | 1,147.7 |
| 4 / 2030-11-15 | 9,592.0 | 2,510.5 | 1,741.3 | 13,843.8 | 8.6% | 12.0% | 1,661.3 |
| 5 / 2031-11-15 | 10,311.4 | 2,686.2 | 1,845.8 | 14,843.4 | 7.2% | 14.0% | 2,078.1 |
| 6 / 2032-11-15 | 10,981.6 | 2,847.4 | 1,947.3 | 15,776.4 | 6.3% | 15.0% | 2,366.5 |
| 7 / 2033-11-15 | 11,585.6 | 2,989.8 | 2,040.8 | 16,616.2 | 5.3% | 15.5% | 2,575.5 |
| 8 / 2034-11-15 | 12,141.7 | 3,124.3 | 2,126.5 | 17,392.6 | 4.7% | 16.0% | 2,782.8 |
| 9 / 2035-11-15 | 12,651.7 | 3,249.3 | 2,207.3 | 18,108.3 | 4.1% | 16.0% | 2,897.3 |
| 10 / 2036-11-15 | 13,107.1 | 3,363.0 | 2,282.4 | 18,752.5 | 3.6% | 16.0% | 3,000.4 |

| P | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 150.2 | 333.8 | 1,086.7 | 523.6 | 589.0 | 785.4 | 196.3 | 443.2 | 482.8 | 7,966.0 | 3,371.7 | 440.6 |
| 2 | 173.0 | 97.4 | 317.0 | 505.1 | 587.3 | 939.7 | 195.3 | 515.2 | -385.1 | 9,183.2 | 3,887.0 | -320.8 |
| 3 | 214.6 | 219.3 | 713.8 | 535.6 | 573.8 | 255.0 | 232.8 | 222.7 | 410.4 | 9,709.3 | 4,109.6 | 312.1 |
| 4 | 226.9 | 337.1 | 1,097.3 | 553.8 | 553.8 | 207.7 | 275.2 | 204.4 | 818.8 | 10,192.2 | 4,314.0 | 568.3 |
| 5 | 238.1 | 432.4 | 1,407.6 | 564.1 | 534.4 | 178.1 | 319.2 | 197.9 | 1,137.8 | 10,659.8 | 4,512.0 | 720.8 |
| 6 | 249.1 | 497.6 | 1,619.8 | 567.9 | 520.6 | 157.8 | 365.0 | 201.2 | 1,345.6 | 11,135.2 | 4,713.2 | 778.1 |
| 7 | 260.2 | 544.1 | 1,771.2 | 565.0 | 515.1 | 132.9 | 411.4 | 209.3 | 1,486.0 | 11,629.7 | 4,922.5 | 784.3 |
| 8 | 271.7 | 590.1 | 1,921.0 | 574.0 | 521.8 | 121.7 | 458.9 | 223.7 | 1,616.2 | 12,158.2 | 5,146.2 | 778.5 |
| 9 | 284.1 | 614.1 | 1,999.1 | 579.5 | 543.2 | 108.6 | 507.3 | 245.4 | 1,664.8 | 12,737.9 | 5,391.6 | 732.0 |
| 10 | 297.6 | 635.2 | 2,067.6 | 600.1 | 562.6 | 93.8 | 555.8 | 259.1 | 1,714.6 | 13,350.0 | 5,650.6 | 688.1 |

## Owner-cash bridge

This period-1 bridge states the policy calculation once for each outcome. Every later period uses the same identity.

| Outcome | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2,976.7 | 562.3 | 702.8 | 351.4 | 351.4 | 357.0 | 2,490.3 |
| O2 | 2,713.0 | 537.7 | 638.5 | 336.1 | 252.0 | 291.6 | 2,315.7 |
| O3 | 1,490.0 | 489.5 | 629.4 | 979.0 | 139.9 | 532.8 | 764.0 |
| O4 | 2,215.7 | 513.1 | 561.2 | 320.7 | 80.2 | 190.0 | 1,956.8 |
| O5 | 2,040.1 | 532.1 | 469.5 | 626.0 | 0.0 | 238.5 | 1,715.2 |
| O6 | 1,086.7 | 523.6 | 589.0 | 785.4 | 196.3 | 443.2 | 482.8 |

## Terminal economics

The terminal cash flow is period 10 grown once at `g`. Period-10 growth is within two percentage points of `g` in every outcome. “Year-5 ratios held” replaces periods 6–10 and terminal margins and reinvestment ratios with their period-5 levels while preserving the revenue paths.

| Outcome | `g` | Terminal revenue | EBIT margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Reinvestment/NOPAT | `g / reinvestment` | Balance-sheet incremental return | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.5% | 40,281.7 | 22.0% | 1,007.0 | 1,208.5 | 201.4 | 1,754.3 | 2,157.1 | 31.8% | 11.0% | 10.6% | 34,119.3 |
| O2 | 3.0% | 30,736.8 | 19.5% | 799.2 | 922.1 | 215.2 | 1,100.8 | 1,438.9 | 31.4% | 9.6% | 9.3% | 21,116.9 |
| O3 | 3.0% | 30,843.9 | 19.0% | 925.3 | 925.3 | 154.2 | 1,428.1 | 1,582.3 | 35.3% | 8.5% | 8.3% | 19,982.0 |
| O4 | 2.5% | 21,392.1 | 16.0% | 641.8 | 534.8 | 107.0 | 818.2 | 818.2 | 31.3% | 8.0% | 7.8% | 10,911.0 |
| O5 | 2.0% | 18,854.9 | 16.5% | 603.4 | 471.4 | 94.3 | 672.4 | 634.7 | 26.7% | 7.5% | 7.4% | 9,697.6 |
| O6 | 2.0% | 19,127.6 | 16.0% | 612.1 | 573.8 | 95.6 | 566.9 | 624.3 | 26.7% | 7.5% | 7.4% | 9,249.9 |

O2’s terminal return equals `r` before the small timing difference in the balance-sheet calculation. O3–O6 earn less than `r`. O1 alone earns more: its 11% terminal return is assigned only to the outcome in which Research’s structural field-service/distribution access and global project-execution efficient scale continue beyond period 10. It ends if customers internalize service, multi-source systems on equal terms, or rivals build comparable global commissioning and service coverage.

For comparison, FY2025 NOPAT divided by year-end invested capital was a derived `27.85%`:

`$1,829.7m EBIT × (1 − $409.1m / $1,741.9m tax rate) / ($3,941.3m equity + $2,913.0m debt − $1,728.4m cash − $99.5m investments)`

That historical snapshot is not treated as sustainable because customer advances made working capital unusually favorable and the denominator precedes UIG.

## Assumption register

| Assumption | Type | Units / period | Value and outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Equity hurdle | Sourced/derived | Annual decimal | 9.56%, all outcomes | Treasury 5.15% plus Damodaran ERP 4.41%; no beta, debt spread or company adjustment |
| Regional starting mix | Sourced/derived | Q3 annualized | Americas 11,955.2; APAC 3,117.2; EMEA 2,178.8 | Q3 sales by geographic segment in the Q3 release, lines 934–1014 |
| Period-1 revenue | Derived/judgment | USDm | 17,570.9 / 16,802.7 / 13,985.9 / 16,034.5 / 15,650.4 / 13,089.6 | Exact date-weighting of Q4 guidance and each Weigh FY2027 path |
| EBIT margins | Judgment anchored to filings | % revenue, periods 1–10 | Shown in schedules | Anchored to five-year GAAP operating margins and Q3 GAAP/adjusted margins; outcome mechanisms determine divergence |
| Tax | Derived/judgment | % pretax | 23.5%, all outcomes | FY2025 effective tax rate; uncertainty from geographic mix and tax attributes |
| D&A | Judgment anchored to history | % revenue | 2.5%–4.3% | 2021–25 range 3.02%–5.31%; Q3 run rate 2.50%; UIG and acquisitions lift period-1 amounts |
| Capex and software | Judgment anchored to history/guidance | % revenue | 2.0%–5.0% | 2021–25 range 1.69%–2.30%; FY2026 guidance approximately 4%; stress paths retain committed/remediation spending |
| Working capital | Judgment anchored to cash-flow history | % revenue | Outcome paths shown | Historical ratio ranged from 7.89% investment to 3.32% contribution; customer advances make mechanical extrapolation inappropriate |
| Deferred revenue | Sourced classification | Operating liability | `$4,120.5m` at 2026-09-30; all outcomes | Treated within working capital, not debt; [Q3 10-Q balance sheet](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), lines 442–470 |
| Other reinvestment | Judgment/derived | % revenue | Fades to amount required by each `g`/RONC pair | Includes residual organic capacity, integration and replacement of acquired capabilities; no separate acquisitions |
| Net borrowing share | Derived | % net investment | `L = 42.3267%`, all outcomes and terminal | Current debt divided by pro-forma operating IC; no evidence supports a different lender share by outcome |
| Debt rate | Derived/judgment | % opening debt | 5.13% periods 1–2; 5.52% thereafter | Current coupon-weighted stack; the 4.125% 2028 notes and 4.85% 2036 notes are refinanced sustainably near the newer long-dated coupon range |
| Shares | Sourced/derived | Millions | 392.746774, constant | 385.060421m October cover shares plus 7.686353m Q3 dilutive awards; no buyback accretion |
| Excess assets | Derived/judgment | USDm | 1,511.7 | Cash 3,512.9 + investments 198.8 − UIG upfront 1,450.0 − 750.0 minimum operating cash |
| SBC | Sourced classification | % revenue | Embedded in EBIT and net income | Historical 0.36%–0.46%; no addback |
| Terminal growth | Judgment | Annual | 3.5%, 3.0%, 3.0%, 2.5%, 2.0%, 2.0% | Below management’s 2030 served-market growth and within mature nominal infrastructure growth; not inferred from price |
| Terminal RONC | Judgment tied to moat | Annual | 11.0%, 9.56%, 8.5%, 8.0%, 7.5%, 7.5% | Only O1 exceeds `r`, supported by Research’s structural service/distribution and execution-scale moats |
| Equity floor | Policy | Per share | Zero | All unfloored values remain positive |

Historical ratios used to anchor the register are derived from the filed statements:

| Fiscal year | GAAP operating margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 5.20% | 4.54% | 1.69% | 2.66% | 0.46% |
| 2022 | 3.93% | 5.31% | 1.95% | 7.89% | 0.43% |
| 2023 | 12.71% | 3.95% | 1.96% | -0.97% | 0.36% |
| 2024 | 17.07% | 3.46% | 2.30% | -1.42% | 0.43% |
| 2025 | 17.89% | 3.02% | 2.21% | -3.32% | 0.45% |

Sources are Vertiv’s [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1674101/000162828024006498/vrt-20231231.htm), Item 8 statements and segment D&A/capex tables, and [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), Item 8 cash-flow statement and segment tables, including lines 1821–1881 and 2979–2994.

## Financing and unresolved items

The filed debt stack is `$850m` of 4.125% notes due 2028, `$600m` at 4.85% due 2036, and three `$500m` tranches at 5.65%, 5.80% and 5.95% due 2046–2066. Vertiv also had a `$2.5bn` revolving facility maturing in 2031 and a maximum consolidated net-debt/EBITDA covenant of `4.0×`, temporarily `4.5×` after a qualifying acquisition ([Q3 10-Q, Note 6, lines 612–654](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm)).

Maximum model gross debt divided by EBIT plus D&A is:

| Outcome | Maximum | Period |
|---|---:|---:|
| O1 | 0.95× | 10 |
| O2 | 1.09× | 10 |
| O3 | 1.50× | 2 |
| O4 | 1.36× | 10 |
| O5 | 1.77× | 3 |
| O6 | 3.56× | 2 |

This simpler, more conservative gross-debt measure remains below the 4.0× covenant even in O6, so no separate restructuring outcome or lender-share override is supported.

UIG’s maximum `$1.15bn` contingent consideration is unresolved because payment depends on EBITDA targets over 12- and 24-month periods. It is not deducted from excess assets as if already owed. If the entire amount were paid at period 1, its derived present-value cost would be `$1.54/share` with `L` funding or `$2.67/share` with no net borrowing. Vertiv disclosed the amount, conditions and approximately `$1.45bn` upfront payment in its [UIG completion announcement, lines 182–217](https://investors.vertiv.com/news/news-details/2026/Vertiv-Completes-Acquisition-of-UtilityInnovation-Group/).

All sources were retrieved 2026-11-15 at approximately 02:31 CST. The reproducible decimal-arithmetic model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/VRT/VRT-20261115T074405Z-432e/workings/03-model-dcf.ps1), SHA-256 `A0DC4781B98A387F257CBDE409300099B20CB6A36E1BAD82CE9B36BB0CA02EBB`.

Change log: no outcome or probability changed. Per-share values are first established in this stage, so there is no prior model value to revise.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Systems leader | 31% | $154.49 |
| O2 | Competitive parity | 38% | $105.94 |
| O3 | Power bottleneck | 11% | $91.41 |
| O4 | Buyer control | 8% | $60.99 |
| O5 | Demand reset | 6% | $51.48 |
| O6 | Execution fracture | 6% | $41.36 |
| **Weighted** | **Scenario value** | **100%** | **$108.65** |