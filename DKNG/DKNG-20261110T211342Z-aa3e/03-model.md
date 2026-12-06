# DraftKings Inc. — Model stage

**Constants —** `r = 9.39% = 4.98%` U.S. Treasury nominal 10-year par yield observed November 10, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) `+ 4.41%` Damodaran implied U.S. ERP, trailing 12-month adjusted payout, November 1, 2026 ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026”); valuation date **November 10, 2026**; diluted shares **545.37809 million**; excess assets **$563.679 million**; `L = $2,236.000m debt / $2,460.899m operating invested capital = 90.861104%`; schedules are **USD millions except per-share amounts, ratios, and operating-driver units**.

The newest Treasury table became available during this stage and superseded the November 9 rate of 4.88%. All calculations below use 4.98% and therefore `r=9.39%`.

All schedule figures are derived amounts calculated with decimal arithmetic in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261110T211342Z-aa3e/workings/03-model-dcf.ps1). The period-one bridge is reproduced in [03-model-period1.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261110T211342Z-aa3e/workings/03-model-period1.ps1). No market quote, consensus estimate, analyst price target, or reverse DCF enters the model.

## Common model construction

Period 1 ends November 10, 2027; periods 2–10 end on the same date in 2028–2036. Cash flows occur at period end. Revenue drivers are:

- Sports revenue = sports consumer volume in billions × sportsbook net-revenue margin × 1,000.
- iGaming and Other revenue = activity index × revenue per index point.
- Predictions revenue = active customers in millions × net revenue per customer.
- Normalized net income attributable to common = adjusted EBITDA − SBC − D&A − interest − normalized tax. SBC remains an expense and is never added back.
- Owner cash = net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing.

Operating invested capital at the latest balance sheet is:

| Component | Amount |
|---|---:|
| Minimum operating cash | $600.000 |
| PPE and intangible assets | 900.237 |
| Goodwill | 1,597.647 |
| Core NWC: receivables + prepaids − payables/accruals | (636.985) |
| **Operating invested capital** | **$2,460.899** |

The $600 million minimum operating balance is the Research-stage judgment. User-reserved and restricted cash and matching user liabilities are excluded. Operating invested capital rolls by exactly `capex − D&A + working-capital investment + other reinvestment`.

## O1 — Exchange Flywheel

Representative mechanism: broad federal access, verified cohort payback, continued Predictions adoption, and scale-driven margin expansion. The 29% period-10 adjusted-EBITDA margin remains below management’s 30%+ long-term target.

### Period-one comparison

| Line | Outcome | Guidance applicable to P1 | Latest-quarter annualized run rate, excluding identified one-offs | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $7,708.0 | $7,621.3 period-aligned midpoint | $5,316.3 | FY2027 total $7.35–$7.75bn; core $6.7–$7.0bn; Predictions $0.65–$0.75bn |
| Adjusted-EBITDA margin | 12.00% | 12.046% period-aligned midpoint | (23.844%) | FY2027 10.6%–13.6%; long-term 30%+ |
| Capex | $215.8 | Not guided | $328.6 | None quantified |
| D&A | $308.3 | Not guided | $309.5 | None quantified |
| Normalized tax | $11.1 | Not guided | $29.1 provision | 27% non-GAAP rate before NOL effects |

The period-aligned guidance midpoint is the remaining 51/92 of implied Q4 2026 plus 314/365 of FY2027 guidance. Revenue is 1.14% above that midpoint.

### Product-driver schedule

| P | End date | Sports volume, $bn | NRM | Sports | iGaming | Other | Predictions customers, m | Revenue/customer | Predictions | Total revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 64.0 | 7.20% | 4,608.0 | 2,035.0 | 415.0 | 2.0 | $325 | 650.0 | 7,708.0 | — |
| 2 | 2028-11-10 | 69.0 | 7.40% | 5,106.0 | 2,238.5 | 435.8 | 2.8 | 400 | 1,120.0 | 8,900.3 | 15.47% |
| 3 | 2029-11-10 | 74.0 | 7.60% | 5,624.0 | 2,440.0 | 457.5 | 3.7 | 475 | 1,757.5 | 10,279.0 | 15.49% |
| 4 | 2030-11-10 | 79.0 | 7.80% | 6,162.0 | 2,635.2 | 475.8 | 4.6 | 550 | 2,530.0 | 11,803.0 | 14.83% |
| 5 | 2031-11-10 | 84.0 | 8.00% | 6,720.0 | 2,819.6 | 494.9 | 5.4 | 620 | 3,348.0 | 13,382.5 | 13.38% |
| 6 | 2032-11-10 | 89.0 | 8.10% | 7,209.0 | 2,988.8 | 509.7 | 6.1 | 675 | 4,117.5 | 14,825.0 | 10.78% |
| 7 | 2033-11-10 | 94.0 | 8.20% | 7,708.0 | 3,138.2 | 525.0 | 6.7 | 720 | 4,824.0 | 16,195.3 | 9.24% |
| 8 | 2034-11-10 | 99.0 | 8.30% | 8,217.0 | 3,279.5 | 538.1 | 7.2 | 750 | 5,400.0 | 17,434.6 | 7.65% |
| 9 | 2035-11-10 | 104.0 | 8.40% | 8,736.0 | 3,410.6 | 551.6 | 7.6 | 775 | 5,890.0 | 18,588.2 | 6.62% |
| 10 | 2036-11-10 | 109.0 | 8.50% | 9,265.0 | 3,530.0 | 562.6 | 8.0 | 780 | 6,240.0 | 19,597.6 | 5.43% |

### Income, owner cash, and operating balance sheet

| P | Adj. EBITDA / margin | SBC | D&A | EBIT | Interest | Tax | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Sustainable owner cash | Invested capital | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 925.0 / 12.00% | 339.2 | 308.3 | 277.5 | 72.4 | 11.1 | 194.0 | 215.8 | (18.2) | 61.7 | (44.5) | 198.4 | 243.0 | 2,411.9 | 2,191.5 |
| 2 | 1,201.5 / 13.50% | 364.9 | 347.1 | 489.5 | 107.4 | 20.6 | 361.5 | 284.8 | (83.5) | 80.1 | (59.7) | 367.5 | 427.2 | 2,346.1 | 2,131.7 |
| 3 | 2,055.8 / 20.00% | 390.6 | 380.3 | 1,284.9 | 122.6 | 62.8 | 1,099.5 | 359.8 | (104.2) | 102.8 | (19.9) | 1,101.5 | 1,121.5 | 2,324.2 | 2,111.8 |
| 4 | 2,714.7 / 23.00% | 413.1 | 413.1 | 1,888.5 | 121.4 | 95.4 | 1,671.6 | 436.7 | (113.2) | 118.0 | 25.9 | 1,669.0 | 1,643.2 | 2,352.7 | 2,137.7 |
| 5 | 3,278.7 / 24.50% | 441.6 | 455.0 | 2,382.1 | 122.9 | 208.5 | 2,050.6 | 521.9 | (114.6) | 133.8 | 78.3 | 2,042.7 | 1,964.4 | 2,438.9 | 2,216.0 |
| 6 | 3,928.6 / 26.50% | 459.6 | 481.8 | 2,987.2 | 127.4 | 772.2 | 2,087.7 | 607.8 | (115.4) | 148.3 | 144.3 | 2,073.2 | 1,928.8 | 2,597.7 | 2,360.3 |
| 7 | 4,453.7 / 27.50% | 485.9 | 502.1 | 3,465.8 | 135.7 | 899.1 | 2,430.9 | 688.3 | (109.6) | 162.0 | 216.8 | 2,409.1 | 2,192.4 | 2,836.3 | 2,577.1 |
| 8 | 4,925.3 / 28.25% | 505.6 | 523.0 | 3,896.6 | 148.2 | 1,012.1 | 2,736.4 | 758.4 | (99.1) | 174.3 | 282.2 | 2,708.0 | 2,425.8 | 3,146.9 | 2,859.3 |
| 9 | 5,344.1 / 28.75% | 520.5 | 539.1 | 4,284.6 | 164.4 | 1,112.4 | 3,007.7 | 827.2 | (92.3) | 185.9 | 346.8 | 2,972.8 | 2,626.0 | 3,528.6 | 3,206.1 |
| 10 | 5,683.3 / 29.00% | 548.7 | 548.7 | 4,585.8 | 184.4 | 1,188.4 | 3,213.1 | 881.9 | (80.8) | 196.0 | 407.4 | 3,172.1 | 2,764.7 | 3,977.0 | 3,613.5 |

Period-one owner-cash bridge:

> $194.0 NI + $308.3 D&A − $215.8 capex − $(18.2) WC investment − $61.7 other reinvestment + $(44.5) net borrowing = **$198.4 million**.

### Partition-rule tests

Each cell is `forecast value/pass flag`. Access tests use the valuation-date non-sportsbook population; “2/3” means at least two of P8–P10 have positive sustainable owner cash.

| P | Distress | Access ≥60% | Cohort payback ≥100% | Predictions OCF >0 | Access ≤25% | Spend ceased 4Q | Core share >50% | Predictions active | Sustainable OCF >0 | 2/3 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0/0 | 45/0 | 20/0 | (300)/0 | 45/0 | 0/0 | 91.6%/1 | 1/1 | 243/1 | 0 |
| 2 | 0/0 | 52/0 | 42/0 | (100)/0 | 52/0 | 0/0 | 87.4%/1 | 1/1 | 427/1 | 0 |
| 3 | 0/0 | 58/0 | 68/0 | 75/1 | 58/0 | 0/0 | 82.9%/1 | 1/1 | 1,122/1 | 0 |
| 4 | 0/0 | 62/1 | 88/0 | 300/1 | 62/0 | 0/0 | 78.6%/1 | 1/1 | 1,643/1 | 0 |
| 5 | 0/0 | 65/1 | 100/1 | 600/1 | 65/0 | 0/0 | 75.0%/1 | 1/1 | 1,964/1 | 0 |
| 6 | 0/0 | 68/1 | 100/1 | 850/1 | 68/0 | 0/0 | 72.2%/1 | 1/1 | 1,929/1 | 0 |
| 7 | 0/0 | 70/1 | 100/1 | 1,050/1 | 70/0 | 0/0 | 70.2%/1 | 1/1 | 2,192/1 | 0 |
| 8 | 0/0 | 72/1 | 100/1 | 1,200/1 | 72/0 | 0/0 | 69.0%/1 | 1/1 | 2,426/1 | 0 |
| 9 | 0/0 | 74/1 | 100/1 | 1,300/1 | 74/0 | 0/0 | 68.3%/1 | 1/1 | 2,626/1 | 1 |
| 10 | 0/0 | 75/1 | 100/1 | 1,400/1 | 75/0 | 0/0 | 68.2%/1 | 1/1 | 2,765/1 | 1 |

The path satisfies O1 at P5 and does not satisfy another higher-precedence outcome.

### Terminal economics and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue / growth | $20,283.6 / 3.50% |
| Adjusted-EBITDA margin | 29.00% |
| D&A / capex | $567.9 / $912.8 |
| NWC / WC investment | $(1,622.7) / $(54.9) |
| Other reinvestment | $202.8 |
| Net investment / net borrowing | $492.8 / $447.7 |
| Owner cash / sustainable owner cash | $3,268.1 / $2,820.4 |
| Terminal reinvestment rate | 14.22% |
| `g / reinvestment rate` | 24.61% |
| Balance-sheet incremental return | 23.78% |
| Terminal value / PV | $55,486.0 / $22,615.5 |
| PV explicit cash | $10,234.3 |
| Excess assets | $563.7 |
| **Per-share value** | **$61.27** |

The period-10 growth rate is 5.43%, 1.93 points above terminal growth. Holding period-5 operating and capital ratios through the terminal year gives **$51.03/share**. Rate sensitivity is **$75.70 at 8.39%** and **$51.10 at 10.39%**. Setting net borrowing to zero gives **$54.45/share**.

## O2 — Core Harvest

Representative mechanism: sports Predictions is curtailed by P3, acquisition spending stops, and the licensed core absorbs some customers while continuing to improve monetization.

### Period-one comparison

| Line | Outcome | Guidance applicable to P1 | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $7,468.5 | $7,621.3 | $5,316.3 | FY2027 total $7.35–$7.75bn |
| Adjusted-EBITDA margin | 12.00% | 12.046% | (23.844%) | FY2027 core EBITDA $1.15–$1.25bn |
| Capex | $209.1 | Not guided | $328.6 | None quantified |
| D&A | $298.7 | Not guided | $309.5 | None quantified |
| Normalized tax | $10.6 | Not guided | $29.1 provision | 27% before NOL effects |

### Product-driver schedule

| P | End date | Sports volume, $bn | NRM | Sports | iGaming | Other | Predictions | Total revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 63.5 | 7.10% | 4,508.5 | 2,000.0 | 410.0 | 550.0 | 7,468.5 | — |
| 2 | 2028-11-10 | 68.0 | 7.30% | 4,964.0 | 2,160.0 | 422.3 | 350.0 | 7,896.3 | 5.73% |
| 3 | 2029-11-10 | 72.5 | 7.50% | 5,437.5 | 2,311.2 | 435.0 | 100.0 | 8,283.7 | 4.91% |
| 4 | 2030-11-10 | 77.0 | 7.70% | 5,929.0 | 2,449.9 | 448.0 | — | 8,826.9 | 6.56% |
| 5 | 2031-11-10 | 81.5 | 7.80% | 6,357.0 | 2,572.4 | 461.5 | — | 9,390.8 | 6.39% |
| 6 | 2032-11-10 | 86.0 | 7.90% | 6,794.0 | 2,688.1 | 475.3 | — | 9,957.4 | 6.03% |
| 7 | 2033-11-10 | 90.5 | 8.00% | 7,240.0 | 2,795.6 | 489.6 | — | 10,525.2 | 5.70% |
| 8 | 2034-11-10 | 95.0 | 8.10% | 7,695.0 | 2,893.5 | 501.8 | — | 11,090.3 | 5.37% |
| 9 | 2035-11-10 | 99.5 | 8.20% | 8,159.0 | 2,980.3 | 514.3 | — | 11,653.6 | 5.08% |
| 10 | 2036-11-10 | 104.0 | 8.30% | 8,632.0 | 3,054.8 | 524.6 | — | 12,211.4 | 4.79% |

### Income, owner cash, and operating balance sheet

| P | Adj. EBITDA / margin | SBC | D&A | EBIT | Interest | Tax | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Sustainable owner cash | Invested capital | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 896.2 / 12.00% | 328.6 | 298.7 | 268.9 | 72.4 | 10.6 | 185.8 | 209.1 | 2.2 | 44.8 | (38.8) | 189.7 | 228.5 | 2,418.3 | 2,197.2 |
| 2 | 1,184.4 / 15.00% | 315.9 | 300.1 | 568.5 | 107.7 | 24.9 | 436.0 | 229.0 | (20.6) | 47.4 | (40.2) | 440.0 | 480.2 | 2,374.0 | 2,157.0 |
| 3 | 1,739.6 / 21.00% | 298.2 | 298.2 | 1,143.1 | 124.0 | 55.0 | 964.1 | 248.5 | (23.9) | 49.7 | (21.7) | 966.3 | 988.0 | 2,350.1 | 2,135.3 |
| 4 | 1,853.6 / 21.00% | 291.3 | 300.1 | 1,262.2 | 122.8 | 61.5 | 1,077.9 | 282.5 | (35.7) | 53.0 | (0.4) | 1,078.0 | 1,078.3 | 2,349.7 | 2,135.0 |
| 5 | 2,000.2 / 21.30% | 291.1 | 309.9 | 1,399.2 | 122.8 | 68.9 | 1,207.5 | 319.3 | (36.3) | 65.7 | 35.3 | 1,204.0 | 1,168.7 | 2,388.6 | 2,170.3 |
| 6 | 2,240.4 / 22.50% | 298.7 | 318.6 | 1,623.1 | 124.8 | 127.5 | 1,370.8 | 358.5 | (45.3) | 79.7 | 67.4 | 1,364.0 | 1,296.6 | 2,462.7 | 2,237.6 |
| 7 | 2,420.8 / 23.00% | 305.2 | 331.5 | 1,784.0 | 128.7 | 446.9 | 1,208.4 | 389.4 | (45.4) | 94.7 | 97.4 | 1,198.6 | 1,101.2 | 2,569.9 | 2,335.0 |
| 8 | 2,606.2 / 23.50% | 310.5 | 343.8 | 1,951.9 | 134.3 | 490.8 | 1,326.9 | 421.4 | (45.2) | 110.9 | 130.2 | 1,313.8 | 1,183.5 | 2,713.2 | 2,465.3 |
| 9 | 2,796.9 / 24.00% | 320.5 | 355.4 | 2,121.0 | 141.8 | 534.4 | 1,444.8 | 454.5 | (45.1) | 116.5 | 154.9 | 1,429.2 | 1,274.3 | 2,883.8 | 2,620.2 |
| 10 | 2,991.8 / 24.50% | 329.7 | 366.3 | 2,295.8 | 150.7 | 579.2 | 1,565.9 | 488.5 | (44.6) | 122.1 | 181.4 | 1,547.7 | 1,366.3 | 3,083.4 | 2,801.6 |

Period-one bridge:

> $185.8 + $298.7 − $209.1 − $2.2 − $44.8 + $(38.8) = **$189.7 million**.

### Partition-rule tests

| P | Distress | Access ≥60% | Payback ≥100% | Predictions OCF >0 | Access ≤25% | Spend ceased 4Q | Core share >50% | Predictions active | Sustainable OCF >0 | 2/3 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0/0 | 40/0 | 20/0 | (250)/0 | 40/0 | 0/0 | 92.6%/1 | 1/1 | 229/1 | 0 |
| 2 | 0/0 | 30/0 | 40/0 | (100)/0 | 30/0 | 0/0 | 95.6%/1 | 1/1 | 480/1 | 0 |
| 3 | 0/0 | 22/0 | 55/0 | (25)/0 | 22/1 | 1/1 | 98.8%/1 | 0/0 | 988/1 | 0 |
| 4 | 0/0 | 18/0 | 65/0 | 0/0 | 18/1 | 1/1 | 100%/1 | 0/0 | 1,078/1 | 0 |
| 5 | 0/0 | 15/0 | 70/0 | 0/0 | 15/1 | 1/1 | 100%/1 | 0/0 | 1,169/1 | 0 |
| 6 | 0/0 | 12/0 | 70/0 | 0/0 | 12/1 | 1/1 | 100%/1 | 0/0 | 1,297/1 | 0 |
| 7 | 0/0 | 10/0 | 70/0 | 0/0 | 10/1 | 1/1 | 100%/1 | 0/0 | 1,101/1 | 0 |
| 8 | 0/0 | 10/0 | 70/0 | 0/0 | 10/1 | 1/1 | 100%/1 | 0/0 | 1,184/1 | 0 |
| 9 | 0/0 | 10/0 | 70/0 | 0/0 | 10/1 | 1/1 | 100%/1 | 0/0 | 1,274/1 | 1 |
| 10 | 0/0 | 10/0 | 70/0 | 0/0 | 10/1 | 1/1 | 100%/1 | 0/0 | 1,366/1 | 1 |

O1 fails; O2 passes through both curtailment and four-quarter spending cessation.

### Terminal economics and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue / growth | $12,577.8 / 3.00% |
| Adjusted-EBITDA margin | 24.50% |
| D&A / capex | $377.3 / $503.1 |
| NWC / WC investment | $(1,006.2) / $(29.3) |
| Other reinvestment | $125.8 |
| Net investment / net borrowing | $222.2 / $201.9 |
| Owner cash / sustainable owner cash | $1,588.3 / $1,386.3 |
| Terminal reinvestment rate | 12.88% |
| `g / reinvestment rate` | 23.30% |
| Balance-sheet incremental return | 22.62% |
| Terminal value / PV | $24,855.5 / $10,130.9 |
| PV explicit cash | $6,145.2 |
| **Per-share value** | **$30.88** |

Period-10 growth is 4.79%, 1.79 points above `g`. Period-5 ratios held into the terminal year produce **$26.85/share**. Rate sensitivity is **$37.08 at 8.39%** and **$26.38 at 10.39%**. Net borrowing set to zero produces **$28.09/share**.

## O3 — Costly Coexistence

Representative mechanism: Predictions remains active under a patchwork legal regime, but access stays below O1’s threshold and cohorts fail the P5 payback test.

### Period-one comparison

| Line | Outcome | Guidance applicable to P1 | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $7,522.0 | $7,621.3 | $5,316.3 | FY2027 total $7.35–$7.75bn |
| Adjusted-EBITDA margin | 11.00% | 12.046% | (23.844%) | FY2027 adjusted EBITDA $0.8–$1.0bn |
| Capex | $218.1 | Not guided | $328.6 | None quantified |
| D&A | $300.9 | Not guided | $309.5 | None quantified |
| Normalized tax | $6.2 | Not guided | $29.1 provision | 27% before NOL effects |

### Product-driver schedule

| P | End date | Sports volume, $bn | NRM | Sports | iGaming | Other | Predictions | Total revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 64 | 7.05% | 4,512.0 | 2,000.0 | 410.0 | 600.0 | 7,522.0 | — |
| 2 | 2028-11-10 | 68 | 7.10% | 4,828.0 | 2,140.0 | 418.2 | 850.0 | 8,236.2 | 9.49% |
| 3 | 2029-11-10 | 72 | 7.15% | 5,148.0 | 2,268.4 | 426.6 | 1,073.0 | 8,916.0 | 8.25% |
| 4 | 2030-11-10 | 75 | 7.20% | 5,400.0 | 2,381.8 | 435.1 | 1,248.0 | 9,464.9 | 6.16% |
| 5 | 2031-11-10 | 78 | 7.25% | 5,655.0 | 2,489.0 | 443.8 | 1,377.0 | 9,964.8 | 5.28% |
| 6 | 2032-11-10 | 81 | 7.30% | 5,913.0 | 2,588.6 | 452.7 | 1,512.0 | 10,466.2 | 5.03% |
| 7 | 2033-11-10 | 84 | 7.35% | 6,174.0 | 2,679.2 | 461.7 | 1,653.0 | 10,967.9 | 4.79% |
| 8 | 2034-11-10 | 87 | 7.40% | 6,438.0 | 2,759.5 | 471.0 | 1,800.0 | 11,468.5 | 4.56% |
| 9 | 2035-11-10 | 90 | 7.45% | 6,705.0 | 2,828.5 | 480.4 | 1,953.0 | 11,966.9 | 4.35% |
| 10 | 2036-11-10 | 93 | 7.50% | 6,975.0 | 2,899.2 | 490.0 | 2,112.0 | 12,476.2 | 4.26% |

### Income, owner cash, and operating balance sheet

| P | Adj. EBITDA / margin | SBC | D&A | EBIT | Interest | Tax | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Sustainable owner cash | Invested capital | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 827.4 / 11.00% | 338.5 | 300.9 | 188.1 | 72.4 | 6.2 | 109.4 | 218.1 | (2.4) | 60.2 | (22.7) | 111.6 | 134.3 | 2,435.9 | 2,213.3 |
| 2 | 1,111.9 / 13.50% | 354.2 | 321.2 | 436.5 | 108.5 | 17.7 | 310.3 | 255.3 | (36.0) | 74.1 | (25.2) | 312.9 | 338.1 | 2,408.2 | 2,188.1 |
| 3 | 1,337.4 / 15.00% | 356.6 | 338.8 | 641.9 | 125.8 | 27.9 | 488.3 | 285.3 | (37.9) | 80.2 | (10.1) | 489.3 | 499.4 | 2,397.0 | 2,178.0 |
| 4 | 1,514.4 / 16.00% | 359.7 | 350.2 | 804.5 | 125.2 | 36.7 | 642.6 | 312.3 | (25.0) | 85.2 | 20.3 | 640.6 | 620.3 | 2,419.4 | 2,198.3 |
| 5 | 1,694.0 / 17.00% | 358.7 | 358.7 | 976.6 | 126.4 | 45.9 | 804.2 | 338.8 | (29.0) | 89.7 | 37.0 | 800.5 | 763.5 | 2,460.1 | 2,235.3 |
| 6 | 1,831.6 / 17.50% | 366.3 | 366.3 | 1,099.0 | 128.5 | 52.4 | 918.0 | 366.3 | (28.1) | 94.2 | 60.0 | 912.0 | 852.0 | 2,526.1 | 2,295.3 |
| 7 | 1,974.2 / 18.00% | 372.9 | 372.9 | 1,228.4 | 132.0 | 59.2 | 1,037.2 | 389.4 | (27.2) | 98.7 | 80.0 | 1,029.2 | 949.2 | 2,614.1 | 2,375.2 |
| 8 | 2,093.0 / 18.25% | 378.5 | 378.5 | 1,336.1 | 136.6 | 147.0 | 1,052.5 | 412.9 | (37.5) | 114.7 | 101.4 | 1,042.3 | 941.0 | 2,725.7 | 2,476.6 |
| 9 | 2,213.9 / 18.50% | 382.9 | 388.9 | 1,442.0 | 142.4 | 350.9 | 948.7 | 430.8 | (37.4) | 119.7 | 112.8 | 937.4 | 824.5 | 2,849.9 | 2,589.4 |
| 10 | 2,308.1 / 18.50% | 399.2 | 399.2 | 1,509.6 | 148.9 | 367.4 | 993.3 | 449.1 | (38.2) | 124.8 | 124.0 | 980.9 | 856.9 | 2,986.3 | 2,713.4 |

Period-one bridge:

> $109.4 + $300.9 − $218.1 − $(2.4) − $60.2 + $(22.7) = **$111.6 million**.

### Partition-rule tests

| P | Distress | Access ≥60% | Payback ≥100% | Predictions OCF >0 | Access ≤25% | Spend ceased 4Q | Core share >50% | Predictions active | Sustainable OCF >0 | 2/3 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0/0 | 38/0 | 18/0 | (300)/0 | 38/0 | 0/0 | 92.0%/1 | 1/1 | 134/1 | 0 |
| 2 | 0/0 | 40/0 | 35/0 | (175)/0 | 40/0 | 0/0 | 89.7%/1 | 1/1 | 338/1 | 0 |
| 3 | 0/0 | 42/0 | 55/0 | (75)/0 | 42/0 | 0/0 | 88.0%/1 | 1/1 | 499/1 | 0 |
| 4 | 0/0 | 44/0 | 72/0 | 0/0 | 44/0 | 0/0 | 86.8%/1 | 1/1 | 620/1 | 0 |
| 5 | 0/0 | 45/0 | 88/0 | 50/1 | 45/0 | 0/0 | 86.2%/1 | 1/1 | 764/1 | 0 |
| 6 | 0/0 | 45/0 | 95/0 | 75/1 | 45/0 | 0/0 | 85.6%/1 | 1/1 | 852/1 | 0 |
| 7 | 0/0 | 45/0 | 100/1 | 100/1 | 45/0 | 0/0 | 84.9%/1 | 1/1 | 949/1 | 0 |
| 8 | 0/0 | 45/0 | 100/1 | 125/1 | 45/0 | 0/0 | 84.3%/1 | 1/1 | 941/1 | 0 |
| 9 | 0/0 | 45/0 | 100/1 | 150/1 | 45/0 | 0/0 | 83.7%/1 | 1/1 | 825/1 | 1 |
| 10 | 0/0 | 45/0 | 100/1 | 175/1 | 45/0 | 0/0 | 83.1%/1 | 1/1 | 857/1 | 1 |

The path fails O1 access and P5 cohort payback, fails O2 withdrawal, and passes O3.

### Terminal economics and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue / growth | $12,788.1 / 2.50% |
| Adjusted-EBITDA margin | 18.50% |
| D&A / capex | $409.2 / $460.4 |
| NWC / WC investment | $(959.1) / $(23.4) |
| Other reinvestment | $127.9 |
| Net investment / net borrowing | $155.6 / $141.4 |
| Owner cash / sustainable owner cash | $1,001.5 / $860.0 |
| Terminal reinvestment rate | 13.78% |
| `g / reinvestment rate` | 18.14% |
| Balance-sheet incremental return | 17.70% |
| Terminal value / PV | $14,534.9 / $5,924.3 |
| PV explicit cash | $4,103.2 |
| **Per-share value** | **$19.42** |

Period-10 growth is 4.26%, 1.76 points above `g`. Period-5 ratios produce **$17.21/share**. Rate sensitivity is **$22.92 at 8.39%** and **$16.81 at 10.39%**. Net borrowing set to zero produces **$17.49/share**.

## O4 — Platform Erosion

Representative mechanism: core monetization and volume decline, Predictions fails to repay acquisition spending, and cost reductions only stabilize the business near the end of the explicit period. Sustainable owner cash remains negative in P8–P10.

### Period-one comparison

| Line | Outcome | Guidance applicable to P1 | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $6,803.0 | $7,621.3 | $5,316.3 | FY2027 total $7.35–$7.75bn |
| Adjusted-EBITDA margin | 6.00% | 12.046% | (23.844%) | FY2027 adjusted EBITDA $0.8–$1.0bn |
| Capex | $170.1 | Not guided | $328.6 | None quantified |
| D&A | $272.1 | Not guided | $309.5 | None quantified |
| Normalized tax | $0 | Not guided | $29.1 provision | NOLs shelter losses |

Revenue is 10.74% below period-aligned guidance, as required by the erosion mechanism, but remains 27.97% above the annualized Q3 seasonal run rate.

### Product-driver schedule

| P | End date | Sports volume, $bn | NRM | Sports | iGaming | Other | Predictions | Total revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 61 | 6.80% | 4,148.0 | 1,875.0 | 380.0 | 400.0 | 6,803.0 | — |
| 2 | 2028-11-10 | 60 | 6.70% | 4,020.0 | 1,912.5 | 372.4 | 450.0 | 6,754.9 | (0.71%) |
| 3 | 2029-11-10 | 59 | 6.60% | 3,894.0 | 1,931.6 | 365.0 | 400.0 | 6,590.6 | (2.43%) |
| 4 | 2030-11-10 | 58 | 6.50% | 3,770.0 | 1,931.6 | 357.7 | 300.0 | 6,359.3 | (3.51%) |
| 5 | 2031-11-10 | 57 | 6.40% | 3,648.0 | 1,912.3 | 350.5 | 200.0 | 6,110.8 | (3.91%) |
| 6 | 2032-11-10 | 56 | 6.30% | 3,528.0 | 1,893.2 | 343.5 | 100.0 | 5,864.7 | (4.03%) |
| 7 | 2033-11-10 | 55 | 6.20% | 3,410.0 | 1,874.3 | 340.1 | 50.0 | 5,674.3 | (3.25%) |
| 8 | 2034-11-10 | 55 | 6.15% | 3,382.5 | 1,874.3 | 340.1 | — | 5,596.8 | (1.37%) |
| 9 | 2035-11-10 | 55 | 6.10% | 3,355.0 | 1,893.0 | 340.1 | — | 5,588.1 | (0.16%) |
| 10 | 2036-11-10 | 55 | 6.10% | 3,355.0 | 1,911.9 | 340.1 | — | 5,607.0 | 0.34% |

### Income, owner cash, and operating balance sheet

| P | Adj. EBITDA / margin | SBC | D&A | EBIT | Interest | Tax | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Sustainable owner cash | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 408.2 / 6.0% | 340.2 | 272.1 | (204.1) | 72.4 | — | (276.5) | 170.1 | 92.7 | 40.8 | 28.6 | (279.4) | (308.1) | 2,492.4 | 2,264.6 |
| 2 | 472.8 / 7.0% | 337.7 | 270.2 | (135.1) | 111.0 | — | (246.1) | 168.9 | 37.6 | 40.5 | (21.1) | (243.9) | (222.9) | 2,469.2 | 2,243.6 |
| 3 | 527.2 / 8.0% | 322.9 | 257.0 | (52.7) | 129.0 | — | (181.7) | 171.4 | 45.3 | 39.5 | (0.8) | (181.7) | (180.9) | 2,468.4 | 2,242.8 |
| 4 | 508.7 / 8.0% | 311.6 | 248.0 | (50.9) | 129.0 | — | (179.8) | 171.7 | 48.0 | 38.2 | 8.9 | (180.7) | (189.7) | 2,478.2 | 2,251.7 |
| 5 | 488.9 / 8.0% | 293.3 | 232.2 | (36.7) | 129.5 | — | (166.1) | 171.1 | 46.7 | 36.7 | 20.2 | (168.2) | (188.4) | 2,500.5 | 2,272.0 |
| 6 | 439.9 / 7.5% | 281.5 | 222.9 | (64.5) | 130.6 | — | (195.1) | 170.1 | 26.5 | 35.2 | 8.1 | (196.0) | (204.1) | 2,509.4 | 2,280.1 |
| 7 | 425.6 / 7.5% | 266.7 | 209.9 | (51.1) | 131.1 | — | (182.2) | 170.2 | 22.4 | 34.0 | 15.2 | (183.7) | (198.9) | 2,526.1 | 2,295.2 |
| 8 | 447.7 / 8.0% | 263.1 | 207.1 | (22.4) | 132.0 | — | (154.4) | 173.5 | 15.5 | 33.6 | 14.1 | (155.8) | (169.9) | 2,541.6 | 2,309.4 |
| 9 | 475.0 / 8.5% | 257.1 | 201.2 | 16.8 | 132.8 | — | (116.0) | 178.8 | 11.6 | 33.5 | 20.7 | (118.1) | (138.8) | 2,564.5 | 2,330.1 |
| 10 | 560.7 / 10.0% | 252.3 | 196.2 | 112.1 | 134.0 | — | (21.8) | 185.0 | 10.2 | 33.6 | 29.7 | (24.8) | (54.5) | 2,597.1 | 2,359.8 |

Period-one bridge:

> $(276.5) + $272.1 − $170.1 − $92.7 − $40.8 + $28.6 = **$(279.4) million**.

### Partition-rule tests

| P | Distress | Access ≥60% | Payback ≥100% | Predictions OCF >0 | Access ≤25% | Spend ceased 4Q | Core share >50% | Predictions active | Sustainable OCF >0 | 2/3 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0/0 | 35/0 | 15/0 | (350)/0 | 35/0 | 0/0 | 94.1%/1 | 1/1 | (308)/0 | 0 |
| 2 | 0/0 | 34/0 | 28/0 | (300)/0 | 34/0 | 0/0 | 93.3%/1 | 1/1 | (223)/0 | 0 |
| 3 | 0/0 | 32/0 | 40/0 | (250)/0 | 32/0 | 0/0 | 93.9%/1 | 1/1 | (181)/0 | 0 |
| 4 | 0/0 | 30/0 | 50/0 | (225)/0 | 30/0 | 0/0 | 95.3%/1 | 1/1 | (190)/0 | 0 |
| 5 | 0/0 | 28/0 | 58/0 | (175)/0 | 28/0 | 0/0 | 96.7%/1 | 1/1 | (188)/0 | 0 |
| 6 | 0/0 | 26/0 | 62/0 | (125)/0 | 26/0 | 0/0 | 98.3%/1 | 1/1 | (204)/0 | 0 |
| 7 | 0/0 | 24/0 | 65/0 | (75)/0 | 24/1 | 0/0 | 99.1%/1 | 1/1 | (199)/0 | 0 |
| 8 | 0/0 | 20/0 | 65/0 | 0/0 | 20/1 | 1/1 | 100%/1 | 0/0 | (170)/0 | 0 |
| 9 | 0/0 | 18/0 | 65/0 | 0/0 | 18/1 | 1/1 | 100%/1 | 0/0 | (139)/0 | 0 |
| 10 | 0/0 | 15/0 | 65/0 | 0/0 | 15/1 | 1/1 | 100%/1 | 0/0 | (55)/0 | 0 |

The path would satisfy O2’s withdrawal condition but not its terminal owner-cash test; it therefore falls into O4’s solvent residual.

### Terminal economics and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue / growth | $5,663.1 / 1.00% |
| Adjusted-EBITDA margin | 10.00% |
| D&A / capex | $198.2 / $186.9 |
| NWC / WC investment | $(283.2) / $(2.8) |
| Other reinvestment | $34.0 |
| Net investment / net borrowing | $19.8 / $18.0 |
| Owner cash / sustainable owner cash | $(24.2) / $(42.3) |
| Terminal reinvestment rate | 24.01% |
| `g / reinvestment rate` | 4.17% |
| Balance-sheet incremental return | 4.12% |
| Terminal value / PV | $(288.9) / $(117.8) |
| PV explicit cash | $(1,182.8) |
| Equity value before floor | $(736.9), or $(1.35)/share |
| **Reported per-share value** | **$0.00** |

The equity floor binds at all three rates and with period-5 ratios. Net borrowing set to zero also gives $0.

## O5 — Financial Restructuring

Representative mechanism: negative owner cash continues and ordinary refinancing of the March 2028 convertible maturity becomes unavailable. The model assumes a restructuring on March 15, 2028, 125 days into period 2. Common recovery is zero, a judgment reflecting creditor priority and the mechanism required to trigger O5.

### Period-one comparison

| Line | Outcome | Guidance applicable to P1 | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $6,510.0 | $7,621.3 | $5,316.3 | FY2027 total $7.35–$7.75bn |
| Adjusted-EBITDA margin | (2.00%) | 12.046% | (23.844%) | FY2027 adjusted EBITDA $0.8–$1.0bn |
| Capex | $195.3 | Not guided | $328.6 | None quantified |
| D&A | $293.0 | Not guided | $309.5 | None quantified |
| Normalized tax | $0 | Not guided | $29.1 provision | NOLs shelter losses |

Revenue is 14.58% below period-aligned guidance, reflecting the severe operating and financing failure required for O5.

### Restructuring schedule

| P | End date | Revenue | Adj. EBITDA | SBC | D&A | Interest | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Distress trigger |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 6,510.0 | (130.2) | 358.1 | 293.0 | 72.4 | (853.6) | 195.3 | 311.5 | 65.1 | 253.4 | (879.1) | 0 |
| 2 stub | 2028-03-15 event | 2,223.4 | (44.5) | 122.3 | 100.1 | 24.7 | (291.5) | 66.7 | 106.4 | 22.2 | — | (307.4) | 1 |
| 3–10 | After restructuring | — | — | — | — | — | — | — | — | — | — | — | O5 already assigned |

Period-one bridge:

> $(853.6) + $293.0 − $195.3 − $311.5 − $65.1 + $253.4 = **$(879.1) million**.

### Partition-rule tests

| P | Distress trigger/pass | Other operating tests |
|---:|---:|---|
| 1 | 0/0 | Access 30%; payback 10%; Predictions OCF $(400)m; sustainable owner cash negative |
| 2 | 1/1 | Missed refinancing/distressed exchange at the convertible maturity |
| 3–10 | 1/1 | O5 retains precedence after the event |

PV of pre-event owner funding is **$(1,060.5) million**. Adding the required $563.679 million excess assets once produces unfloored equity of **$(496.9) million**, or **$(0.91)/share**. Common recovery is zero; the reported value is therefore **$0.00/share**. The floor also binds with zero net borrowing and at ±100 basis points.

## Period-one and timing justifications

The guidance bridge is:

- Implied Q4 2026 revenue: `$6,450.000 − $4,418.374 = $2,031.626 million`.
- Implied Q4 adjusted EBITDA: `$225.000 − $(34.449) = $259.449 million`.
- P1 guidance revenue: `$2,031.626 × 51/92 + $7,550 × 314/365 = $7,621.296 million`.
- P1 adjusted EBITDA: `$259.449 × 51/92 + $900 × 314/365 = $918.072 million`, or 12.046%.

The Q3 annualized run rates are derived from the latest 10-Q:

- Revenue: `$1,329.063 × 4 = $5,316.252 million`.
- Adjusted EBITDA: `$(316.899) × 4 = $(1,267.596) million`.
- Capex: `[(55.431−11.671)+(113.460−75.064)]×4 = $328.624 million`.
- D&A: `$77.380×4 = $309.520 million`.
- Tax provision: `$7.274×4 = $29.096 million`.

O1–O3 revenue is more than 10% above the Q3 run rate because Q3 is seasonally weaker than Q4, the forecast includes almost eleven months of management’s higher FY2027 guidance, and management expects 2027 Predictions revenue near $700 million. O4 and O5 remain above the Q3 annualized rate because the modeled paths retain Q4 sports seasonality and an existing large customer base despite being materially below guidance.

All capex forecasts are more than 10% below the Q3 annualized rate. Q3 included $43.760 million of PPE purchases versus only $11.671 million in the first six months and therefore contains a lumpy physical-investment step-up. Period-one ratios of 2.5%–3.0% remain above or near the 2.42% FY2025 total-capex ratio.

O4 D&A is 12.1% below the Q3 annualized amount because its asset base contracts. Tax differs materially from the Q3 provision because forecast tax is based on taxable income and available NOLs rather than annualizing a negative-quarter effective rate.

The latest balance sheet is September 30, 2026, while valuation is November 10. Only receipts after November 10 enter P1. No audited November 10 balance sheet exists. Management said on November 5 that cash remained approximately $1.1 billion; therefore September 30 debt, operating balances, and excess assets are retained as the opening balance, and no separate October 1–November 10 cash flow is added. This is a judgment and a limitation.

## Financing

The common interest path is 3.24% in P1, 4.90% in P2 as the zero-coupon convertible is refinanced partway through the period, and 5.75% thereafter. This is anchored to the current 5.54% and 5.67% Term B rates and SOFR-plus-1.75%–2.25% facilities. Existing principal is refinanced without recording gross repayment and reissuance; only changes in debt are net borrowing.

`L=90.861104%` is used in O1–O4 because no primary evidence supports a different lender-provided share in a particular solvent outcome:

> Net borrowing each period = `90.861104% × (capex − D&A + WC investment + other reinvestment)`.

O5 departs only after ordinary refinancing fails, which is its defining mechanism. Acquisitions and dividends are not separate forecast items. There is no assumed buyback accretion. Owners fund every residual shortfall at `r` without changing the share count.

The September 2026 filing reported a $750 million revolver, no borrowings, $738.1 million availability, a 4.50× springing first-lien leverage covenant, and first-lien term maturities in 2032 and 2033. The $945 million zero-coupon convertible matures March 15, 2028. These facts support ordinary refinancing in O1–O4 but not the distressed mechanism in O5.

## Terminal economics and moats

| Outcome | P10 growth | `g` | Difference | Terminal reinvestment rate | Formula return | Balance-sheet return | Relation to `r` |
|---|---:|---:|---:|---:|---:|---:|---|
| O1 | 5.43% | 3.50% | 1.93 pts | 14.22% | 24.61% | 23.78% | Above |
| O2 | 4.79% | 3.00% | 1.79 pts | 12.88% | 23.30% | 22.62% | Above |
| O3 | 4.26% | 2.50% | 1.76 pts | 13.78% | 18.14% | 17.70% | Above |
| O4 | 0.34% | 1.00% | 0.66 pts | 24.01% | 4.17% | 4.12% | Below |

DraftKings’ historical return was not positive: FY2025 operating income was approximately break-even and TTM operating income was negative. Terminal returns above `r` therefore are not extrapolated historical returns.

O1–O3 rely on the Research-stage **structural efficient-scale and entry-deterrence moat**: national technology, compliance, data, trading, and marketing costs are spread across a large customer and wagering base in an industry concentrated in two national leaders. Management’s capital-light evidence—$473 million of 2025 adjusted EBITDA less PPE and capitalized software—and declining capex/SBC ratios support a high incremental return if scale persists. O3 receives the smallest excess return because legal fragmentation and rival promotion capture more of the economics.

The terminal model does not capitalize ESPN exclusivity or individual state licenses as permanent moats. Those are time-boxed and must be renewed. O1’s DKeX standing is outcome-dependent and only operates after the outcome’s access test is satisfied. O4 loses sufficient scale for the structural moat to earn its hurdle.

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence | Classification and uncertainty |
|---|---|---|---|---|---|
| Equity hurdle | Treasury 10-year + adjusted-payout ERP | 4.98% + 4.41% = 9.39% | All | Treasury 11/10/26 row; Damodaran 11/1/26 | Sourced facts and derived sum |
| P1 guidance bridge | Future portion of implied Q4 2026 plus 314/365 of FY2027 | Revenue $7,621.296m; EBITDA $918.072m | All | Q3 Business Update pp. 1–3; Q3 10-Q | Derived; seasonality is not uniform |
| Sports starting point | Consumer volume × NRM | P1 volume $61–64bn; NRM 6.6%–7.2% | All | FY2025 handle $53.554bn, NRM 7.1%; Q3 2026 6.4% NRM and 12% handle growth | Judgment by mechanism |
| iGaming | Activity index and revenue/index | P1 $1.8–$2.035bn | All | 2025 $1.805bn; 9M26 $1.384bn; Q3 net revenue +2% with acquisition +76% | Judgment; no disclosed wagering table |
| Predictions P1 | Customers × revenue/customer | $400–$650m except O5 $400m | All | >1.6m customers; 2027 guidance $650–$750m | Judgment; net revenue is promotion-sensitive |
| Adj. EBITDA margins | Before SBC, D&A, interest, tax | O1 12%→29%; O2 12%→24.5%; O3 11%→18.5%; O4 6%→10% | O1–O4 | 2025 10.24%; 2027 guidance; 30%+ long-term target | Judgment constrained by outcome economics |
| SBC | Expense inside net income | P1 4.4%–5.0%; terminal 2.8%–4.5% | O1–O4 | 2025 5.60%; TTM 5.26%; $587.1m unrecognized over 2.7 years | Judgment; no add-back |
| D&A | Revenue ratio | About 4% P1, 2.8%–3.5% P10 | O1–O4 | 2025 4.55%; TTM 4.73%; intangible lives 2.2–6.5 years | Judgment |
| Capex | PPE plus capitalized software | 2.5%–3.0% P1; 3.3%–4.5% terminal | O1–O4 | 2025 2.42%; TTM 3.29%; Investor Day capital-light evidence | Judgment; terminal raised to fund growth |
| Core NWC | AR + prepaids − AP/accruals | Opening $(636.985)m; terminal ratios (5%) to (8%) | O1–O4 | Q3 10-Q balance sheet; TTM release included vendor timing | Judgment; user liabilities excluded |
| Other reinvestment | Access, licenses and identified non-capex reinvestment | 0.5%–1.0% revenue | O1–O4 | 2025 license/access cash $7.956m; DKeX and state-access requirements | Conservative judgment |
| Tax | Cash-normalized provision after NOL use | 27%; NOL can shelter 80% of positive pretax income | All | $4.3bn federal NOL; Q3 non-GAAP rate 27% | Judgment; Section 382 and valuation-allowance reversals uncertain |
| Interest | Opening debt × supported rate path | 3.24%, 4.90%, then 5.75% | All solvent outcomes | Current term rates 5.54% and 5.67%; convert zero coupon | Derived/judgment |
| Debt share `L` | Opening debt / operating invested capital | 90.861104% | O1–O4 | Q3 balance sheet and required policy | Derived |
| Terminal growth | Perpetual nominal revenue/cash growth | 3.5%, 3.0%, 2.5%, 1.0% | O1–O4 | Explicit fade, structural scale only | Judgment |
| Shares | Constant diluted Class A-equivalent count | 545.37809m | All | 498.291m cover shares + 47.087m securities; convert treated as debt | Derived; intentionally conservative |
| Excess assets | Cash/investments above $600m operating cash | $563.679m | All | Q3 balance sheet | Derived from Research judgment |
| O5 recovery | Recovery to existing common after distress | $0 | O5 | Debt priority, first-liens, cash burn | Judgment; loss severity unquantified |

## Evidence and source register

All sources were retrieved or rechecked November 10, 2026 between 15:45 and 15:55 CST.

1. **U.S. Department of the Treasury**, “Daily Treasury Par Yield Curve Rates,” November 2026 table, row November 10, 2026, 10-year column, 4.98%. [Source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).

2. **Aswath Damodaran, NYU Stern**, “Equity Risk Premiums,” homepage line “Implied ERP on November 1, 2026,” 4.41% trailing 12-month adjusted payout. [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

3. **DraftKings Inc.**, Q3 2026 Form 10-Q, filed November 6, 2026:

   - cover page for security and shares;
   - pp. 2–5 for balance sheet, operations, and cash flows;
   - Note 4, pp. 9–10, for intangible assets and amortization;
   - Note 5, pp. 10–12, for revolver, term-loan rates, collateral, covenant, and convertible maturity;
   - Note 8, pp. 15–16, for equity awards and SBC;
   - Note 9, p. 17, for income tax;
   - MD&A pp. 44–50 for adjusted EBITDA, Q3 results, and cash flow.

   [SEC filing](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

4. **DraftKings Inc.**, “Q3 2026 Business Update,” November 5, 2026:

   - pp. 1–2 for Predictions customers, take rate, payback, cash balance, Q3 sportsbook and iGaming trends;
   - p. 3 for 2026 and 2027 revenue, adjusted-EBITDA, core, and Predictions guidance.

   [Business Update](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf).

5. **DraftKings Inc.**, FY2025 Form 10-K:

   - MD&A KPI table, pp. 50–51, for sportsbook handle, NRM and product revenue;
   - non-GAAP reconciliation, pp. 51–52, for adjusted EBITDA and SBC;
   - consolidated cash-flow statement for PPE, capitalized software and access/licenses;
   - income-tax footnote for $4.3 billion federal and $4.4 billion state NOLs.

   [SEC filing](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm).

6. **DraftKings Inc.**, Q2 2026 Form 10-Q, cash-flow statement, p. 6: six-month PPE purchases $11.671 million, software $75.064 million and D&A $152.003 million; subtracted from nine-month figures to derive Q3. [SEC filing](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000029/dkng-20260630.htm).

7. **DraftKings Inc.**, “2026 Investor Day,” March 2, 2026:

   - slide 24 for prospective Predictions gross margins;
   - slide 63 for 30%+ long-term adjusted-EBITDA margin;
   - slides 64–65 for capital-light economics and capital allocation;
   - slide 73 for historical reconciliation and capex.

   [Presentation](https://s21.q4cdn.com/869500724/files/doc_presentations/2026/03/DraftKings-2026-Investor-Day-Final.pdf).

8. **ESPN**, “ESPN and DraftKings Enter Multi-Year Agreement,” November 6, 2025, paragraphs 1–5: exclusive official sportsbook and odds-provider status, effective December 1, 2025; economics and expiry undisclosed. [Source](https://espnpressroom.com/press-release/espn-and-draftkings-enter-multi-year-agreement/).

## Limitations

- DraftKings reports one segment and does not disclose product-level profit, CAC, capital employed, audited Predictions payback, or iGaming handle. Product margins and capital allocation are therefore judgments constrained by disclosed revenue and consolidated history.
- The tax schedules normalize to cash taxes and do not forecast a potentially large noncash GAAP valuation-allowance reversal.
- Working-capital ratios exclude player funds and liabilities but remain sensitive to vendor-payment timing.
- `L` is unusually high because DraftKings’ operating capital includes negative working capital. It mechanically results in substantial debt funding of later investment. The zero-net-borrowing values isolate this effect.
- Excess investments are included at carrying amount without a recovery haircut. O5 nevertheless floors common equity at zero because forecast funding needs exceed those assets.
- No acquisition is modeled. If maintaining the product path requires acquisitions rather than organic reinvestment, the values are overstated.
- No new primary evidence contradicted the Weigh-stage outcome definitions or probabilities; all five are retained unchanged.

## Valuation sensitivities

| Outcome | Main value | Net borrowing = 0 | `r−100 bp` | `r+100 bp` | P5 ratios held in terminal |
|---|---:|---:|---:|---:|---:|
| O1 Exchange Flywheel | $61.27 | $54.45 | $75.70 | $51.10 | $51.03 |
| O2 Core Harvest | 30.88 | 28.09 | 37.08 | 26.38 | 26.85 |
| O3 Costly Coexistence | 19.42 | 17.49 | 22.92 | 16.81 | 17.21 |
| O4 Platform Erosion | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| O5 Financial Restructuring | 0.00 | 0.00 | 0.00 | 0.00 | N/A |
| **Probability-weighted scenario value** | **$29.83** | **$26.79** | **$36.21** | **$25.26** | **$25.51** |

The $29.83 total is a probability-weighted scenario value, not a statistical expectation.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — first model-stage valuation of retained path | O1 | 23% → 23% | Not previously set → $61.27 |
| M2 — first model-stage valuation of retained path | O2 | 34% → 34% | Not previously set → $30.88 |
| M3 — first model-stage valuation of retained path | O3 | 27% → 27% | Not previously set → $19.42 |
| M4 — common-equity floor binds | O4 | 13% → 13% | Not previously set → $0.00 |
| M5 — restructuring recovery and equity floor bind | O5 | 3% → 3% | Not previously set → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Exchange Flywheel | 23% | **$61.27** |
| O2 | Core Harvest | 34% | **$30.88** |
| O3 | Costly Coexistence | 27% | **$19.42** |
| O4 | Platform Erosion | 13% | **$0.00** |
| O5 | Financial Restructuring | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$29.83** |